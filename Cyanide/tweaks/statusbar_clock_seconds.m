//
//  statusbar_clock_seconds.m
//  Directly updates SpringBoard's system status-bar clock label to include
//  seconds. No extra overlay window, no dylib injection, no file writes.
//
//  iOS 26/27 status bar hierarchy (SystemStatusUI):
//    SBSystemApertureWindow / SBStatusBarWindow
//      -> STUIStatusBar_Wrapper -> STUIStatusBar
//      -> STUIStatusBarForegroundView -> STUIStatusBarStringView (clock)
//
//  SAFETY: every lookup has a hard RPC budget and runs at most once per
//  SpringBoard session. A failed lookup never retries and never blocks the
//  main thread again — NiceBar Lite falls back to its normal overlay mode.
//  We only call -setText:, never -setFrame: / -sizeToFit, so we cannot
//  disturb SpringBoard's status-bar layout.
//

#import "statusbar_clock_seconds.h"
#import "remote_objc.h"
#import "../LogTextView.h"

#import <stdio.h>
#import <stdlib.h>
#import <string.h>
#import <time.h>

// Hard cap on remote calls per lookup. Keeps a worst-case lookup well under
// a couple of seconds so SpringBoard's main thread can never be starved.
// The lookup runs once per session; the per-second update only spends a
// tiny fixed budget on -setText:.
enum {
    kSCSLookupBudget = 900,
    kSCSMaxDepth = 9,
    kSCSMaxChildrenPerView = 48,
    kSCSMaxWindows = 24,
    kSCSDescBufSize = 16384,
};

static uint64_t gSCSClockLabel = 0;
static bool gSCS12Hour = false;
static bool gSCSAmPmSuffix = true;   // "3:28 PM" vs "下午3:28"
static bool gSCSAmPmSpace = true;
static char gSCSAmPmText[8] = "PM";
static char gSCSOriginalText[64] = "";
static bool gSCSLookupFailed = false;
static bool gSCSActive = false;
static int gSCSBudget = kSCSLookupBudget;

static bool scs_spend(void)
{
    return --gSCSBudget > 0;
}

// A clock label carries one colon (or two once we wrote seconds), at least two
// digits and is short. Accept any non-control characters around it: iOS 27 may
// use narrow spaces or locale-specific AM/PM markers.
static bool scs_looks_like_clock(const char *s, bool allowSeconds)
{
    if (!s || !s[0]) return false;
    size_t len = strlen(s);
    if (len < 4 || len > 24) return false;
    int colons = 0;
    int digits = 0;
    for (const unsigned char *p = (const unsigned char *)s; *p; p++) {
        unsigned char c = *p;
        if (c < 0x20) return false;
        if (c == ':') colons++;
        else if (c >= '0' && c <= '9') digits++;
    }
    if (colons != 1 && !(allowSeconds && colons == 2)) return false;
    return digits >= 2 && digits <= 6;
}

static bool scs_read_nsstring_text(uint64_t str, char *out, size_t outLen)
{
    out[0] = '\0';
    if (!scs_spend() || !r_is_objc_ptr(str)) return false;
    uint64_t buf = r_dlsym_call(R_TIMEOUT, "malloc", outLen, 0, 0, 0, 0, 0, 0, 0);
    if (!buf) return false;
    r_dlsym_call(R_TIMEOUT, "memset", buf, 0, outLen, 0, 0, 0, 0, 0, 0);
    bool copied = false;
    if (r_responds(str, "getCString:maxLength:encoding:")) {
        uint64_t ok = r_msg2(str, "getCString:maxLength:encoding:",
                             buf, outLen, 4, 0);
        if ((ok & 0xff) && remote_read(buf, out, outLen - 1)) {
            out[outLen - 1] = '\0';
            copied = out[0] != '\0';
        }
    }
    r_free(buf);
    return copied;
}

// -text first; if nil, try -attributedText -> -string (iOS 27 may back the
// clock with an NSAttributedString).
static bool scs_read_label_text(uint64_t label, char *out, size_t outLen)
{
    out[0] = '\0';
    if (!scs_spend() || !r_is_objc_ptr(label)) return false;
    uint64_t str = r_msg2_main_retained(label, "text");
    if (r_is_objc_ptr(str)) {
        bool ok = scs_read_nsstring_text(str, out, outLen);
        r_release(str);
        if (ok) return true;
    }
    if (!scs_spend()) return false;
    uint64_t attr = r_msg2_main_retained(label, "attributedText");
    if (!r_is_objc_ptr(attr)) return false;
    uint64_t inner = scs_spend()
        ? r_msg2_main_retained(attr, "string") : 0;
    r_release(attr);
    if (!r_is_objc_ptr(inner)) return false;
    bool ok = scs_read_nsstring_text(inner, out, outLen);
    r_release(inner);
    return ok;
}

static bool scs_class_name(uint64_t obj, char *out, size_t outLen)
{
    out[0] = '\0';
    if (!scs_spend() || !r_is_objc_ptr(obj)) return false;
    uint64_t remoteName = r_dlsym_call(R_TIMEOUT, "object_getClassName",
                                       obj, 0, 0, 0, 0, 0, 0, 0);
    if (!remoteName) return false;
    uint64_t copy = r_dlsym_call(R_TIMEOUT, "strdup",
                                 remoteName, 0, 0, 0, 0, 0, 0, 0);
    if (!copy) return false;
    bool ok = remote_read_string(copy, out, outLen);
    r_free(copy);
    return ok && out[0] != '\0';
}

// Read an NSString, truncating it on the SpringBoard side when it is longer
// than the local buffer (getCString:maxLength: returns NO for overlong text).
static bool scs_read_nsstring_truncated(uint64_t str, char *out, size_t outLen)
{
    out[0] = '\0';
    if (!r_is_objc_ptr(str) || outLen < 2) return false;
    uint64_t len = r_msg2_main(str, "length", 0, 0, 0, 0);
    if (len >= outLen) {
        if (!scs_spend()) return false;
        uint64_t sub = r_msg2_main_retained(str, "substringToIndex:", outLen - 1, 0, 0, 0);
        if (!r_is_objc_ptr(sub)) return false;
        bool ok = r_read_nsstring(sub, out, outLen);
        r_release(sub);
        return ok;
    }
    return r_read_nsstring(str, out, outLen);
}

static uint64_t scs_nsstring_utf8(const char *cstr)
{
    if (!cstr) cstr = "";
    if (!scs_spend()) return 0;
    uint64_t buf = r_alloc_str(cstr);
    if (!buf) return 0;
    uint64_t cls = r_class("NSString");
    uint64_t allocSel = r_sel("alloc");
    uint64_t initSel = r_sel("initWithUTF8String:");
    if (!r_is_objc_ptr(cls) || !allocSel || !initSel) {
        r_free(buf);
        return 0;
    }
    uint64_t allocated = r_msg(cls, allocSel, 0, 0, 0, 0);
    uint64_t ns = r_is_objc_ptr(allocated)
        ? r_msg(allocated, initSel, buf, 0, 0, 0) : 0;
    r_free(buf);
    return ns;
}

static void scs_release_remote_obj(uint64_t obj)
{
    if (r_is_objc_ptr(obj)) {
        r_dlsym_call(R_TIMEOUT, "CFRelease", obj, 0, 0, 0, 0, 0, 0, 0);
    }
}

static bool scs_set_text(uint64_t label, uint64_t textObj)
{
    if (!scs_spend() || !r_is_objc_ptr(label) || !r_is_objc_ptr(textObj)) return false;
    r_msg2_main(label, "setText:", textObj, 0, 0, 0);
    return r_last_main_ok();
}

static bool scs_class_is_clock_candidate(const char *cls)
{
    if (!cls || !cls[0]) return false;
    if (strstr(cls, "StringView")) return true;
    if (strstr(cls, "Clock")) return true;
    if (strstr(cls, "Time")) return true;
    if (strstr(cls, "Label")) return true;
    if (strstr(cls, "Text")) return true;
    return false;
}

// Parse UIKit's -recursiveDescription output. It prints every view as
// "<ClassName: 0xADDR; frame = ...>", and those addresses are SpringBoard
// pointers we can message directly. This finds the clock in one RPC per
// window instead of walking hundreds of views.
static uint64_t scs_scan_description(const char *desc, char *textOut, size_t textLen)
{
    textOut[0] = '\0';
    if (!desc) return 0;
    const char *p = desc;
    int candidates = 0;
    while ((p = strchr(p, '<')) != NULL && candidates < 40 && gSCSBudget > 30) {
        const char *gt = strchr(p, '>');
        if (!gt) break;
        const char *colon = memchr(p, ':', (size_t)(gt - p));
        if (colon && colon > p && (gt - colon) > 6 &&
            colon[1] == ' ' && colon[2] == '0' && (colon[3] == 'x' || colon[3] == 'X')) {
            size_t clen = (size_t)(colon - p - 1);
            if (clen > 0 && clen < 95) {
                char cls[96];
                memcpy(cls, p + 1, clen);
                cls[clen] = '\0';
                if (scs_class_is_clock_candidate(cls)) {
                    candidates++;
                    uint64_t ptr = strtoull(colon + 2, NULL, 16);
                    if (ptr && r_is_objc_ptr(ptr)) {
                        char txt[64] = {0};
                        if (scs_read_label_text(ptr, txt, sizeof(txt)) &&
                            scs_looks_like_clock(txt, true)) {
                            snprintf(textOut, textLen, "%s", txt);
                            return ptr;
                        }
                    }
                }
            }
        }
        p = gt + 1;
    }
    return 0;
}

static uint64_t scs_scan_window_description(uint64_t win, char *textOut, size_t textLen)
{
    textOut[0] = '\0';
    if (!scs_spend() || !r_is_objc_ptr(win)) return 0;
    if (!r_responds_main(win, "recursiveDescription")) return 0;
    uint64_t desc = r_msg2_main_retained(win, "recursiveDescription");
    if (!r_is_objc_ptr(desc)) return 0;
    char *buf = (char *)malloc(kSCSDescBufSize);
    if (!buf) { r_release(desc); return 0; }
    bool ok = scs_read_nsstring_truncated(desc, buf, kSCSDescBufSize);
    r_release(desc);
    uint64_t hit = 0;
    if (ok) hit = scs_scan_description(buf, textOut, textLen);
    free(buf);
    return hit;
}

static void scs_log_desc_highlights(uint64_t win, const char *cls, int idx)
{
    if (!scs_spend() || !r_is_objc_ptr(win)) return;
    if (!r_responds_main(win, "recursiveDescription")) {
        printf("[CLOCKSEC][DIAG] w[%d] %s recursiveDescription unavailable\n", idx, cls);
        return;
    }
    uint64_t desc = r_msg2_main_retained(win, "recursiveDescription");
    if (!r_is_objc_ptr(desc)) {
        printf("[CLOCKSEC][DIAG] w[%d] %s recursiveDescription=nil\n", idx, cls);
        return;
    }
    char *buf = (char *)malloc(kSCSDescBufSize);
    if (!buf) { r_release(desc); return; }
    bool ok = scs_read_nsstring_truncated(desc, buf, kSCSDescBufSize);
    r_release(desc);
    if (!ok) {
        printf("[CLOCKSEC][DIAG] w[%d] %s recursiveDescription read failed\n", idx, cls);
        free(buf);
        return;
    }
    printf("[CLOCKSEC][DIAG] w[%d] %s desc_len=%zu\n", idx, cls, strlen(buf));
    char *save = NULL;
    int lines = 0;
    for (char *line = strtok_r(buf, "\n", &save);
         line && lines < 12;
         line = strtok_r(NULL, "\n", &save)) {
        if (strstr(line, "StatusBar") || strstr(line, "StringView") ||
            strstr(line, "Portal") || strstr(line, "Clock") ||
            strstr(line, "Time") || strstr(line, "Label")) {
            printf("[CLOCKSEC][DIAG] w[%d] %.170s\n", idx, line);
            lines++;
        }
    }
    free(buf);
}

// Bounded manual walk used only when -recursiveDescription yields nothing.
// Only label-like views pay for a -text read.
static uint64_t scs_walk_for_clock(uint64_t view, int depth, char *textOut, size_t textLen)
{
    if (depth > kSCSMaxDepth || gSCSBudget < 8 || !r_is_objc_ptr(view)) return 0;
    char cls[96] = {0};
    scs_class_name(view, cls, sizeof(cls));
    if (scs_class_is_clock_candidate(cls)) {
        if (scs_read_label_text(view, textOut, textLen) &&
            scs_looks_like_clock(textOut, true)) {
            return view;
        }
    }
    if (strstr(cls, "Portal") && gSCSBudget > 30 && r_responds_main(view, "sourceView")) {
        uint64_t src = r_msg2_main_retained(view, "sourceView");
        if (r_is_objc_ptr(src)) {
            uint64_t hit = scs_walk_for_clock(src, depth + 1, textOut, textLen);
            r_release(src);
            if (hit) return hit;
        }
    }

    uint64_t subs = r_msg2_main_retained(view, "subviews");
    if (!r_is_objc_ptr(subs)) return 0;
    if (!scs_spend()) { r_release(subs); return 0; }
    uint64_t count = r_msg2_main(subs, "count", 0, 0, 0, 0);
    if (count > kSCSMaxChildrenPerView) count = kSCSMaxChildrenPerView;
    for (uint64_t i = 0; i < count && gSCSBudget >= 8; i++) {
        if (!scs_spend()) break;
        uint64_t child = r_msg2_main(subs, "objectAtIndex:", i, 0, 0, 0);
        if (!r_is_objc_ptr(child)) continue;
        uint64_t hit = scs_walk_for_clock(child, depth + 1, textOut, textLen);
        if (hit) {
            r_release(subs);
            return hit;
        }
    }
    r_release(subs);
    return 0;
}

// iOS 27 (iPhone15,3 / 27.0.1) has no SBStatusBarWindow: the live status bar
// and Dynamic Island are hosted by SBSystemApertureWindow, while
// SBStatusBarReusePoolWindow is an inactive view pool.
static int scs_window_priority(const char *cls)
{
    if (strstr(cls, "SBSystemApertureWindow")) return 3;
    if ((strstr(cls, "StatusBar") || strstr(cls, "statusBar")) &&
        !strstr(cls, "ReusePool")) return 3;
    if (strcmp(cls, "SBWindow") == 0) return 2;
    if (strstr(cls, "HomeScreen")) return 1;
    return 0;
}

static uint64_t scs_find_clock_label(char *textOut, size_t textLen)
{
    textOut[0] = '\0';
    if (gSCSBudget < 40) return 0;
    uint64_t appCls = r_class("UIApplication");
    if (!r_is_objc_ptr(appCls) || !scs_spend()) return 0;
    uint64_t app = r_msg2_main(appCls, "sharedApplication", 0, 0, 0, 0);
    if (!r_is_objc_ptr(app)) return 0;

    uint64_t windows = r_msg2_main_retained(app, "windows");
    if (!r_is_objc_ptr(windows)) return 0;
    if (!scs_spend()) { r_release(windows); return 0; }
    uint64_t count = r_msg2_main(windows, "count", 0, 0, 0, 0);
    if (count > kSCSMaxWindows) count = kSCSMaxWindows;
    printf("[CLOCKSEC][DIAG] windows=%llu\n", (unsigned long long)count);

    uint64_t wins[kSCSMaxWindows] = {0};
    int prio[kSCSMaxWindows] = {0};
    char classes[kSCSMaxWindows][96];
    memset(classes, 0, sizeof(classes));
    for (uint64_t i = 0; i < count && gSCSBudget >= 20; i++) {
        if (!scs_spend()) break;
        uint64_t win = r_msg2_main(windows, "objectAtIndex:", i, 0, 0, 0);
        if (!r_is_objc_ptr(win)) continue;
        char cls[96] = {0};
        if (!scs_class_name(win, cls, sizeof(cls))) snprintf(cls, sizeof(cls), "?");
        wins[i] = win;
        snprintf(classes[i], sizeof(classes[i]), "%s", cls);
        prio[i] = scs_window_priority(cls);
        printf("[CLOCKSEC][DIAG] window[%llu] class='%s' prio=%d\n",
               (unsigned long long)i, cls, prio[i]);
    }
    r_release(windows);

    // Pass 1: parse -recursiveDescription (1 RPC per window). It exposes the
    // exact remote pointer of every view, so no deep traversal is needed.
    for (int level = 3; level >= 0; level--) {
        for (uint64_t i = 0; i < count && gSCSBudget >= 30; i++) {
            if (prio[i] != level || !r_is_objc_ptr(wins[i])) continue;
            char txt[64] = {0};
            uint64_t hit = scs_scan_window_description(wins[i], txt, sizeof(txt));
            if (r_is_objc_ptr(hit)) {
                snprintf(textOut, textLen, "%s", txt);
                printf("[CLOCKSEC][DIAG] clock via desc window[%llu] class='%s' text='%s'\n",
                       (unsigned long long)i, classes[i], txt);
                return hit;
            }
        }
    }

    // Pass 2: bounded manual walk fallback.
    for (int level = 3; level >= 0; level--) {
        for (uint64_t i = 0; i < count && gSCSBudget >= 60; i++) {
            if (prio[i] != level || !r_is_objc_ptr(wins[i])) continue;
            uint64_t hit = scs_walk_for_clock(wins[i], 0, textOut, textLen);
            if (r_is_objc_ptr(hit)) {
                printf("[CLOCKSEC][DIAG] clock via walk window[%llu] class='%s' text='%s'\n",
                       (unsigned long long)i, classes[i], textOut);
                return hit;
            }
        }
    }

    // Diagnostics: filtered recursiveDescription highlights for every window.
    printf("[CLOCKSEC][DIAG] lookup failed; window tree highlights follow\n");
    for (uint64_t i = 0; i < count && gSCSBudget >= 20; i++) {
        if (!r_is_objc_ptr(wins[i])) continue;
        scs_log_desc_highlights(wins[i], classes[i], (int)i);
    }
    return 0;
}

static void scs_parse_ampm(const char *text)
{
    const char *am = strstr(text, "AM");
    const char *pm = strstr(text, "PM");
    const char *amLo = strstr(text, "am");
    const char *pmLo = strstr(text, "pm");
    const char *marker = am ? am : (pm ? pm : (amLo ? amLo : pmLo));
    // UTF-8: 上午 = E4 B8 8A E5 8D 88, 下午 = E4 B8 8B E5 8D 88
    const char *cnMorning = strstr(text, "\xe4\xb8\x8a\xe5\x8d\x88");
    const char *cnAfternoon = strstr(text, "\xe4\xb8\x8b\xe5\x8d\x88");
    const char *cn = cnMorning ? cnMorning : cnAfternoon;

    if (!marker && !cn) {
        gSCS12Hour = false;
        return;
    }
    gSCS12Hour = true;
    if (cn) {
        gSCSAmPmSuffix = (cn > text);
        gSCSAmPmSpace = false;
        snprintf(gSCSAmPmText, sizeof(gSCSAmPmText), "%s",
                 cnMorning ? "\xe4\xb8\x8a\xe5\x8d\x88" : "\xe4\xb8\x8b\xe5\x8d\x88");
        return;
    }
    gSCSAmPmSuffix = (marker > text);
    gSCSAmPmSpace = (marker > text + 1 && *(marker - 1) == ' ');
    snprintf(gSCSAmPmText, sizeof(gSCSAmPmText), "%c%c",
             (*marker == 'a' ? 'A' : 'P'), 'M');
}

static void scs_format_clock(char *out, size_t outLen, bool seconds)
{
    time_t now = time(NULL);
    struct tm tmLocal;
    localtime_r(&now, &tmLocal);
    int hour = tmLocal.tm_hour;
    int minute = tmLocal.tm_min;
    int second = tmLocal.tm_sec;
    char marker[8] = "";

    if (gSCS12Hour) {
        snprintf(marker, sizeof(marker), hour >= 12 ? "PM" : "AM");
        if (hour == 0) hour = 12;
        else if (hour > 12) hour -= 12;
    }

    if (gSCS12Hour && !gSCSAmPmSuffix) {
        if (seconds) {
            snprintf(out, outLen, "%s%s%d:%02d:%02d",
                     gSCSAmPmText, gSCSAmPmSpace ? " " : "",
                     hour, minute, second);
        } else {
            snprintf(out, outLen, "%s%s%d:%02d",
                     gSCSAmPmText, gSCSAmPmSpace ? " " : "",
                     hour, minute);
        }
        return;
    }

    snprintf(out, outLen, gSCS12Hour ? "%d:%02d" : "%02d:%02d",
             hour, minute);
    if (seconds) {
        size_t len = strlen(out);
        snprintf(out + len, outLen - len, ":%02d", second);
    }
    if (gSCS12Hour) {
        size_t len = strlen(out);
        snprintf(out + len, outLen - len, "%s%s",
                 gSCSAmPmSpace ? " " : "", marker);
    }
}

bool statusbar_clock_seconds_apply_in_session(bool showSeconds)
{
    if (gSCSLookupFailed) return false;

    if (!gSCSActive) {
        if (!showSeconds) return true;
        gSCSBudget = kSCSLookupBudget;
        char text[64] = {0};
        uint64_t label = scs_find_clock_label(text, sizeof(text));
        if (!r_is_objc_ptr(label)) {
            gSCSLookupFailed = true;
            printf("[CLOCKSEC] system status-bar clock label not found; "
                   "falling back to overlay (no further lookups)\n");
            return false;
        }
        gSCSClockLabel = label;
        snprintf(gSCSOriginalText, sizeof(gSCSOriginalText), "%s", text);
        bool ours = (strchr(text, ':') != strrchr(text, ':'));
        if (!ours) scs_parse_ampm(text);
        gSCSActive = true;
        printf("[CLOCKSEC] found clock label=0x%llx text='%s'\n",
               (unsigned long long)label, text);
    }

    if (!r_is_objc_ptr(gSCSClockLabel)) {
        gSCSLookupFailed = true;
        return false;
    }

    char formatted[64] = {0};
    if (showSeconds) {
        scs_format_clock(formatted, sizeof(formatted), true);
    } else {
        snprintf(formatted, sizeof(formatted), "%s", gSCSOriginalText);
    }

    gSCSBudget = 16; // small, fixed budget for the per-tick setText:
    uint64_t ns = scs_nsstring_utf8(formatted);
    bool ok = scs_set_text(gSCSClockLabel, ns);
    scs_release_remote_obj(ns);
    if (ok) {
        printf("[CLOCKSEC] %s '%s'\n",
               showSeconds ? "seconds" : "restore", formatted);
    }
    return ok;
}

bool statusbar_clock_seconds_stop_in_session(void)
{
    if (!gSCSActive || gSCSLookupFailed) {
        statusbar_clock_seconds_forget_remote_state();
        return true;
    }
    gSCSBudget = 10; // fixed, tiny budget for restoring the stock clock text
    bool ok = statusbar_clock_seconds_apply_in_session(false);
    printf("[CLOCKSEC] stopped ok=%d\n", ok ? 1 : 0);
    statusbar_clock_seconds_forget_remote_state();
    return ok;
}

void statusbar_clock_seconds_forget_remote_state(void)
{
    gSCSClockLabel = 0;
    gSCSOriginalText[0] = '\0';
    gSCSLookupFailed = false;
    gSCSActive = false;
    gSCSBudget = kSCSLookupBudget;
}
