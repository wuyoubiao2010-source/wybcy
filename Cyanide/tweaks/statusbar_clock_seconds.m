//
//  statusbar_clock_seconds.m
//  Directly updates SpringBoard's system status-bar clock to include seconds.
//  No extra overlay window, no dylib injection, no file writes.
//
//  iOS 26/27 status bar hierarchy (SystemStatusUI):
//    SBStatusBarWindow / SBSystemApertureWindow
//      -> STUIStatusBar_Wrapper -> STUIStatusBar
//      -> STUIStatusBarForegroundView -> STUIStatusBarStringView (clock)
//
//  iOS 27 renders the clock from STStatusBarData entries, whose text lives in
//  -stringValue (setStringValue:) rather than a plain UILabel -text. Writing
//  only -text updates the cached string but not the rendered glyphs, so every
//  candidate gets both -setStringValue: and -setText:. All windows are scanned
//  because iOS 27 keeps a rendered copy in SBStatusBarWindow and a portal copy
//  in SBSystemApertureWindow; whichever one is on screen must be updated.
//
//  SAFETY: every lookup has a hard RPC budget and runs at most once per
//  SpringBoard session. A failed lookup never retries and never blocks the
//  main thread again — NiceBar Lite falls back to its normal overlay mode.
//  We only set text/stringValue, never -setFrame: / -sizeToFit, so we cannot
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
// tiny fixed budget on setting the cached candidates.
enum {
    kSCSLookupBudget = 900,
    kSCSMaxDepth = 9,
    kSCSMaxChildrenPerView = 48,
    kSCSMaxWindows = 24,
    kSCSMaxCandidates = 12,
    kSCSDescBufSize = 16384,
};

typedef struct {
    uint64_t ptr;
    uint64_t win;
    int winIdx;
    char winCls[64];
    char cls[96];
    char orig[64];
    bool hasStringValue;
} SCSCandidate;

static SCSCandidate gSCSCandidates[kSCSMaxCandidates];
static int gSCSCandidateCount = 0;
static bool gSCS12Hour = false;
static bool gSCSAmPmSuffix = true;   // "3:28 PM" vs "下午3:28"
static bool gSCSAmPmSpace = true;
static char gSCSAmPmText[8] = "PM";
static bool gSCSLookupFailed = false;
static bool gSCSActive = false;
static bool gSCSQuiet = false;
static time_t gSCSLastRefreshTime = 0;
static uint64_t gSCSLastRebindMs = 0;
static int gSCSBudget = kSCSLookupBudget;

static bool scs_spend(void)
{
    return --gSCSBudget > 0;
}

static uint64_t scs_now_ms(void)
{
    struct timespec ts;
    clock_gettime(CLOCK_MONOTONIC, &ts);
    return (uint64_t)ts.tv_sec * 1000ull + (uint64_t)ts.tv_nsec / 1000000ull;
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
    r_dlsym_call(R_TIMEOUT, "memset", buf, 0, outLen, 0, 0, 0, 0, 0);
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

// Read an NSString, truncating it locally when it is longer than the buffer
// (getCString:maxLength: returns NO for overlong text, while UTF8String +
// a bounded remote read simply stops at outLen-1).
static bool scs_read_nsstring_truncated(uint64_t str, char *out, size_t outLen)
{
    out[0] = '\0';
    if (!r_is_objc_ptr(str) || outLen < 2) return false;
    if (!scs_spend()) return false;
    uint64_t cstr = r_msg2_main(str, "UTF8String", 0, 0, 0, 0);
    if (cstr && remote_read_string(cstr, out, outLen)) {
        out[outLen - 1] = '\0';
        return out[0] != '\0';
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

static bool scs_candidate_exists(uint64_t ptr)
{
    for (int i = 0; i < gSCSCandidateCount; i++) {
        if (gSCSCandidates[i].ptr == ptr) return true;
    }
    return false;
}

static void scs_collect_candidate(uint64_t ptr, uint64_t win, int winIdx,
                                  const char *winCls, const char *cls,
                                  const char *text)
{
    if (!r_is_objc_ptr(ptr) || gSCSCandidateCount >= kSCSMaxCandidates) return;
    if (scs_candidate_exists(ptr)) return;
    SCSCandidate *c = &gSCSCandidates[gSCSCandidateCount];
    memset(c, 0, sizeof(*c));
    c->ptr = ptr;
    c->win = win;
    c->winIdx = winIdx;
    snprintf(c->winCls, sizeof(c->winCls), "%s", winCls ? winCls : "?");
    snprintf(c->cls, sizeof(c->cls), "%s", cls ? cls : "?");
    snprintf(c->orig, sizeof(c->orig), "%s", text ? text : "");
    c->hasStringValue = (gSCSBudget > 2 && r_responds_main(ptr, "setStringValue:")) ? true : false;
    if (!gSCSQuiet) {
        printf("[CLOCKSEC][DIAG] candidate[%d] win[%d]/%s cls='%s' text='%s' setStringValue=%d\n",
               gSCSCandidateCount, winIdx, c->winCls, c->cls, c->orig,
               c->hasStringValue ? 1 : 0);
    }
    gSCSCandidateCount++;
}

// Parse UIKit's -recursiveDescription output. It prints every view as
// "<ClassName: 0xADDR; frame = ...>", and those addresses are SpringBoard
// pointers we can message directly. Collect every clock-like candidate instead
// of stopping at the first one: iOS 27 can host several copies of the clock
// across SBStatusBarWindow and SBSystemApertureWindow.
static void scs_collect_from_description(const char *desc, uint64_t win,
                                         int winIdx, const char *winCls)
{
    if (!desc) return;
    const char *p = desc;
    int checked = 0;
    while ((p = strchr(p, '<')) != NULL &&
           checked < 80 &&
           gSCSCandidateCount < kSCSMaxCandidates &&
           gSCSBudget > 40) {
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
                    checked++;
                    uint64_t ptr = strtoull(colon + 2, NULL, 16);
                    if (ptr && r_is_objc_ptr(ptr) && !scs_candidate_exists(ptr)) {
                        char txt[64] = {0};
                        if (scs_read_label_text(ptr, txt, sizeof(txt)) &&
                            scs_looks_like_clock(txt, true)) {
                            scs_collect_candidate(ptr, win, winIdx, winCls, cls, txt);
                        }
                    }
                }
            }
        }
        p = gt + 1;
    }
}

static void scs_collect_from_window(uint64_t win, int idx, const char *cls)
{
    if (!r_is_objc_ptr(win) || !scs_spend()) return;
    if (!r_responds_main(win, "recursiveDescription")) return;
    uint64_t desc = r_msg2_main_retained(win, "recursiveDescription");
    if (!r_is_objc_ptr(desc)) return;
    char *buf = (char *)malloc(kSCSDescBufSize);
    if (!buf) { r_release(desc); return; }
    bool ok = scs_read_nsstring_truncated(desc, buf, kSCSDescBufSize);
    r_release(desc);
    if (ok) scs_collect_from_description(buf, win, idx, cls);
    free(buf);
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

// iOS 27 (iPhone15,3 / 27.0.1) may host the live status bar and Dynamic Island
// in SBSystemApertureWindow, while SBStatusBarWindow holds a rendered copy and
// SBStatusBarReusePoolWindow is an inactive view pool. Prefer the live windows
// first but still scan every window so all copies get updated.
static int scs_window_priority(const char *cls)
{
    if (strstr(cls, "SBSystemApertureWindow")) return 3;
    if ((strstr(cls, "StatusBar") || strstr(cls, "statusBar")) &&
        !strstr(cls, "ReusePool")) return 3;
    if (strcmp(cls, "SBWindow") == 0) return 2;
    if (strstr(cls, "HomeScreen")) return 1;
    return 0;
}

static bool scs_find_clock_candidates(void)
{
    gSCSCandidateCount = 0;
    if (gSCSBudget < 40) return false;
    uint64_t appCls = r_class("UIApplication");
    if (!r_is_objc_ptr(appCls) || !scs_spend()) return false;
    uint64_t app = r_msg2_main(appCls, "sharedApplication", 0, 0, 0, 0);
    if (!r_is_objc_ptr(app)) return false;

    uint64_t windows = r_msg2_main_retained(app, "windows");
    if (!r_is_objc_ptr(windows)) return false;
    if (!scs_spend()) { r_release(windows); return false; }
    uint64_t count = r_msg2_main(windows, "count", 0, 0, 0, 0);
    if (count > kSCSMaxWindows) count = kSCSMaxWindows;
    if (!gSCSQuiet) printf("[CLOCKSEC][DIAG] windows=%llu\n", (unsigned long long)count);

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
        if (!gSCSQuiet) {
            printf("[CLOCKSEC][DIAG] window[%llu] class='%s' prio=%d\n",
                   (unsigned long long)i, cls, prio[i]);
        }
    }
    r_release(windows);

    // Pass 1: parse -recursiveDescription (1 RPC per window). It exposes the
    // exact remote pointer of every view, so no deep traversal is needed.
    for (int level = 3; level >= 0; level--) {
        for (uint64_t i = 0; i < count && gSCSBudget >= 40; i++) {
            if (prio[i] != level || !r_is_objc_ptr(wins[i])) continue;
            if (gSCSCandidateCount >= kSCSMaxCandidates) break;
            scs_collect_from_window(wins[i], (int)i, classes[i]);
        }
        if (gSCSCandidateCount >= kSCSMaxCandidates) break;
    }

    // Pass 2: bounded manual walk fallback.
    if (gSCSCandidateCount == 0) {
        for (int level = 3; level >= 0 && gSCSCandidateCount < kSCSMaxCandidates; level--) {
            for (uint64_t i = 0; i < count && gSCSBudget >= 80; i++) {
                if (prio[i] != level || !r_is_objc_ptr(wins[i])) continue;
                char txt[64] = {0};
                uint64_t hit = scs_walk_for_clock(wins[i], 0, txt, sizeof(txt));
                if (r_is_objc_ptr(hit)) {
                    char cls[96] = {0};
                    scs_class_name(hit, cls, sizeof(cls));
                    scs_collect_candidate(hit, wins[i], (int)i, classes[i], cls, txt);
                }
            }
        }
    }

    if (gSCSCandidateCount == 0 && !gSCSQuiet) {
        printf("[CLOCKSEC][DIAG] lookup failed; window tree highlights follow\n");
        for (uint64_t i = 0; i < count && gSCSBudget >= 20; i++) {
            if (!r_is_objc_ptr(wins[i])) continue;
            scs_log_desc_highlights(wins[i], classes[i], (int)i);
        }
    }
    return gSCSCandidateCount > 0;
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

// Update every cached clock candidate. iOS 27 renders STStatusBarData through
// -stringValue, so call -setStringValue: when available and also keep -text
// in sync for plain UILabel copies.
static int scs_update_candidates(bool showSeconds)
{
    if (gSCSCandidateCount <= 0) return 0;
    gSCSBudget = 256;
    char formatted[64] = {0};
    scs_format_clock(formatted, sizeof(formatted), showSeconds);
    uint64_t ns = scs_nsstring_utf8(formatted);
    if (!r_is_objc_ptr(ns)) return 0;
    int okCount = 0;
    for (int i = 0; i < gSCSCandidateCount; i++) {
        SCSCandidate *c = &gSCSCandidates[i];
        if (!r_is_objc_ptr(c->ptr)) continue;
        bool ok = false;
        if (c->hasStringValue && gSCSBudget > 2) {
            if (scs_spend()) {
                r_msg2_main(c->ptr, "setStringValue:", ns, 0, 0, 0);
                if (r_last_main_ok()) ok = true;
            }
        }
        if (scs_spend()) {
            r_msg2_main(c->ptr, "setText:", ns, 0, 0, 0);
            if (r_last_main_ok()) ok = true;
        }
        if (ok) okCount++;
    }
    scs_release_remote_obj(ns);
    return okCount;
}

// Re-scan all windows after the system refreshes its status-bar data (the
// minute rollover rebuilds the clock views, invalidating the cached pointers).
// Keeps the previous candidates when the rescan finds nothing.
static bool scs_refresh_candidates(void)
{
    SCSCandidate backup[kSCSMaxCandidates];
    int backupCount = gSCSCandidateCount;
    memcpy(backup, gSCSCandidates, sizeof(gSCSCandidates));
    gSCSBudget = 400;
    gSCSCandidateCount = 0;
    bool quiet = gSCSQuiet;
    gSCSQuiet = true;
    bool found = scs_find_clock_candidates();
    gSCSQuiet = quiet;
    if (!found) {
        memcpy(gSCSCandidates, backup, sizeof(gSCSCandidates));
        gSCSCandidateCount = backupCount;
    }
    return found;
}

// Cheap per-tick rebind: re-read the recursiveDescription of the windows that
// currently host clock candidates and pick up any rebuilt STUIStatusBarStringView
// (status-bar icon changes, app switches, returning to the Home Screen).
static bool scs_rebind_from_cached_windows(void)
{
    if (gSCSCandidateCount <= 0) return false;
    uint64_t wins[kSCSMaxCandidates];
    int idxs[kSCSMaxCandidates];
    char clss[kSCSMaxCandidates][64];
    int n = 0;
    for (int i = 0; i < gSCSCandidateCount; i++) {
        uint64_t w = gSCSCandidates[i].win;
        if (!r_is_objc_ptr(w)) continue;
        bool dup = false;
        for (int j = 0; j < n; j++) if (wins[j] == w) { dup = true; break; }
        if (dup) continue;
        wins[n] = w;
        idxs[n] = gSCSCandidates[i].winIdx;
        snprintf(clss[n], sizeof(clss[n]), "%s", gSCSCandidates[i].winCls);
        n++;
    }
    if (n == 0) return false;

    SCSCandidate backup[kSCSMaxCandidates];
    int backupCount = gSCSCandidateCount;
    memcpy(backup, gSCSCandidates, sizeof(gSCSCandidates));

    gSCSBudget = 160;
    gSCSCandidateCount = 0;
    bool quiet = gSCSQuiet;
    gSCSQuiet = true;
    for (int i = 0; i < n; i++) {
        scs_collect_from_window(wins[i], idxs[i], clss[i]);
    }
    gSCSQuiet = quiet;
    if (gSCSCandidateCount == 0) {
        memcpy(gSCSCandidates, backup, sizeof(gSCSCandidates));
        gSCSCandidateCount = backupCount;
        return false;
    }
    return true;
}

bool statusbar_clock_seconds_apply_in_session(bool showSeconds)
{
    if (gSCSLookupFailed) return false;

    if (!gSCSActive) {
        if (!showSeconds) return true;
        gSCSBudget = kSCSLookupBudget;
        if (!scs_find_clock_candidates()) {
            gSCSLookupFailed = true;
            printf("[CLOCKSEC] system status-bar clock label not found; "
                   "falling back to overlay (no further lookups)\n");
            return false;
        }
        gSCSActive = true;
        gSCSLastRefreshTime = time(NULL);
        const char *sample = gSCSCandidates[0].orig;
        bool ours = (strchr(sample, ':') != strrchr(sample, ':'));
        if (!ours) scs_parse_ampm(sample);
    }

    time_t now = time(NULL);
    struct tm nowTm;
    localtime_r(&now, &nowTm);
    if (showSeconds && gSCSActive) {
        uint64_t nowMs = scs_now_ms();
        if (nowMs - gSCSLastRebindMs >= 1000) {
            gSCSLastRebindMs = nowMs;
            bool rebound = scs_rebind_from_cached_windows();
            if (!rebound && (gSCSLastRefreshTime == 0 || now - gSCSLastRefreshTime >= 3)) {
                gSCSLastRefreshTime = now;
                scs_refresh_candidates();
            }
        }
    }
    if (showSeconds && gSCSActive) {
        // Periodic full rescan (a few seconds apart) picks up a rebuilt status
        // bar in another window without hammering SpringBoard every tick.
        if (gSCSLastRefreshTime == 0 || now - gSCSLastRefreshTime >= 5) {
            gSCSLastRefreshTime = now;
            bool refreshed = scs_refresh_candidates();
            if (!refreshed) {
                printf("[CLOCKSEC][DIAG] periodic refresh found no candidates\n");
            }
        }
    }

    int okCount = scs_update_candidates(showSeconds);
    if (okCount == 0 && showSeconds && gSCSActive &&
        (gSCSLastRefreshTime == 0 || now - gSCSLastRefreshTime >= 5)) {
        gSCSLastRefreshTime = now;
        bool refreshed = scs_refresh_candidates();
        printf("[CLOCKSEC][DIAG] write failed; rescan ok=%d candidates=%d\n",
               refreshed ? 1 : 0, gSCSCandidateCount);
        if (refreshed) okCount = scs_update_candidates(showSeconds);
    }
    bool ok = okCount > 0;
    if (ok) {
        char formatted[64] = {0};
        if (showSeconds) scs_format_clock(formatted, sizeof(formatted), true);
        printf("[CLOCKSEC] %s '%s' ok=%d/%d\n",
               showSeconds ? "seconds" : "restore", formatted,
               okCount, gSCSCandidateCount);
    }
    return ok;
}

bool statusbar_clock_seconds_stop_in_session(void)
{
    if (!gSCSActive || gSCSLookupFailed) {
        statusbar_clock_seconds_forget_remote_state();
        return true;
    }
    int okCount = scs_update_candidates(false);
    printf("[CLOCKSEC] stopped ok=%d/%d\n", okCount, gSCSCandidateCount);
    statusbar_clock_seconds_forget_remote_state();
    return okCount > 0;
}

void statusbar_clock_seconds_forget_remote_state(void)
{
    gSCSCandidateCount = 0;
    memset(gSCSCandidates, 0, sizeof(gSCSCandidates));
    gSCSLookupFailed = false;
    gSCSActive = false;
    gSCSLastRefreshTime = 0;
    gSCSLastRebindMs = 0;
    gSCSBudget = kSCSLookupBudget;
}
