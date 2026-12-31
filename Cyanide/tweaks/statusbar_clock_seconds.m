//
//  statusbar_clock_seconds.m
//  Directly updates SpringBoard's system status-bar clock label to include
//  seconds. No extra overlay window, no dylib injection, no file writes.
//
//  iOS 27 status bar hierarchy (SystemStatusUI):
//    SBStatusBarWindow -> STUIStatusBar_Wrapper -> STUIStatusBar
//      -> STUIStatusBarForegroundView -> STUIStatusBarStringView (clock)
//
//  The clock is a UILabel subclass whose -text is refreshed once a minute by
//  SBStatusBarStateAggregator. Cyanide's live loop writes HH:mm:ss every tick,
//  so seconds tick continuously without touching system files.
//

#import "statusbar_clock_seconds.h"
#import "remote_objc.h"
#import "../LogTextView.h"

#import <stdio.h>
#import <stdlib.h>
#import <string.h>
#import <time.h>

typedef struct {
    double x;
    double y;
    double w;
    double h;
} SCSRect;

static uint64_t gSCSClockLabel = 0;
static bool gSCS12Hour = false;
static bool gSCSAmPmSuffix = true;   // "3:28 PM" vs "下午3:28"
static bool gSCSAmPmSpace = true;
static char gSCSAmPmText[8] = "PM";
static bool gSCSHasOriginalFrame = false;
static SCSRect gSCSOriginalFrame = {0};
static uint64_t gSCSLastWrittenTick = 0;

// A clock label carries one colon (or two when we already wrote seconds), only
// digits, separators and an optional AM/PM marker, and is short.
static bool scs_looks_like_clock(const char *s, bool allowSeconds)
{
    if (!s || !s[0]) return false;
    size_t len = strlen(s);
    if (len < 4 || len > 18) return false;
    int colons = 0;
    int digits = 0;
    for (const unsigned char *p = (const unsigned char *)s; *p; p++) {
        unsigned char c = *p;
        if (c == ':') {
            colons++;
        } else if (c >= '0' && c <= '9') {
            digits++;
        } else if (c == ' ') {
            // spacing around AM/PM
        } else if (c >= 0x80) {
            // UTF-8 leading/trailing bytes for 上午 / 下午
        } else if (c == 'A' || c == 'P' || c == 'M' ||
                   c == 'a' || c == 'p' || c == 'm') {
            // AM / PM marker
        } else {
            return false;
        }
    }
    if (colons != 1 && !(allowSeconds && colons == 2)) return false;
    return digits >= 3 && digits <= 6;
}

static bool scs_read_label_text(uint64_t label, char *out, size_t outLen)
{
    out[0] = '\0';
    uint64_t str = r_msg2_main_retained(label, "text");
    if (!r_is_objc_ptr(str)) return false;
    bool ok = r_read_nsstring(str, out, outLen);
    r_release(str);
    return ok && out[0] != '\0';
}

static bool scs_class_name(uint64_t obj, char *out, size_t outLen)
{
    out[0] = '\0';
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

static uint64_t scs_nsstring_utf8(const char *cstr)
{
    if (!cstr) cstr = "";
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
    if (!r_is_objc_ptr(label) || !r_is_objc_ptr(textObj)) return false;
    r_msg2_main(label, "setText:", textObj, 0, 0, 0);
    return r_last_main_ok();
}

static bool scs_is_kind(uint64_t obj, uint64_t cls)
{
    if (!r_is_objc_ptr(obj) || !r_is_objc_ptr(cls)) return false;
    return (r_msg2_main(obj, "isKindOfClass:", cls, 0, 0, 0) & 0xff) != 0;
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
        snprintf(out, outLen, "%s%s%d:%02d%s",
                 gSCSAmPmText, gSCSAmPmSpace ? " " : "",
                 hour, minute, seconds ? ":%02d" : "");
        if (seconds) {
            size_t len = strlen(out);
            snprintf(out + len, outLen - len, "%02d", second);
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

static bool scs_match_clock_view(uint64_t view, char *textOut, size_t textLen)
{
    static uint64_t clsST = 0;
    static uint64_t clsLegacy = 0;
    static uint64_t clsUILabel = 0;
    if (!clsST) clsST = r_class("STUIStatusBarStringView");
    if (!clsLegacy) clsLegacy = r_class("_UIStatusBarStringView");
    if (!clsUILabel) clsUILabel = r_class("UILabel");

    bool candidate = scs_is_kind(view, clsST) ||
                     scs_is_kind(view, clsLegacy) ||
                     scs_is_kind(view, clsUILabel);
    if (!candidate) return false;

    textOut[0] = '\0';
    if (!scs_read_label_text(view, textOut, textLen)) return false;
    return scs_looks_like_clock(textOut, true);
}

static uint64_t scs_walk_for_clock(uint64_t view, int depth, char *textOut, size_t textLen)
{
    if (depth > 10 || !r_is_objc_ptr(view)) return 0;
    if (scs_match_clock_view(view, textOut, textLen)) return view;

    uint64_t subs = r_msg2_main_retained(view, "subviews");
    if (!r_is_objc_ptr(subs)) return 0;
    uint64_t children[64];
    int count = r_array_items_of_class(subs, 0, children, 64);
    r_release(subs);
    for (int i = 0; i < count; i++) {
        uint64_t hit = scs_walk_for_clock(children[i], depth + 1, textOut, textLen);
        if (hit) return hit;
    }
    return 0;
}

static uint64_t scs_find_clock_label(char *textOut, size_t textLen)
{
    textOut[0] = '\0';
    uint64_t appCls = r_class("UIApplication");
    if (!r_is_objc_ptr(appCls)) return 0;
    uint64_t app = r_msg2_main(appCls, "sharedApplication", 0, 0, 0, 0);
    if (!r_is_objc_ptr(app)) return 0;

    uint64_t windows = r_msg2_main_retained(app, "windows");
    if (!r_is_objc_ptr(windows)) return 0;
    uint64_t list[32];
    int count = r_array_items_of_class(windows, 0, list, 32);
    uint64_t statusBarWindow = 0;
    uint64_t fallbackWindow = 0;
    for (int i = 0; i < count; i++) {
        char cls[96] = {0};
        if (!scs_class_name(list[i], cls, sizeof(cls))) continue;
        if (strstr(cls, "StatusBar") || strstr(cls, "statusBar")) {
            statusBarWindow = list[i];
            break;
        }
        if (!fallbackWindow) fallbackWindow = list[i];
    }
    r_release(windows);

    uint64_t root = statusBarWindow ? statusBarWindow : fallbackWindow;
    if (root) {
        uint64_t hit = scs_walk_for_clock(root, 0, textOut, textLen);
        if (hit) return hit;
    }
    // Some iOS builds host the status bar inside the key window.
    uint64_t key = r_msg2_main(app, "keyWindow", 0, 0, 0, 0);
    if (r_is_objc_ptr(key) && key != root) {
        return scs_walk_for_clock(key, 0, textOut, textLen);
    }
    return 0;
}

static bool scs_read_frame(uint64_t label, SCSRect *out)
{
    memset(out, 0, sizeof(*out));
    return r_msg2_main_struct_ret(label, "frame", out, sizeof(*out),
                                  NULL, 0, NULL, 0, NULL, 0, NULL, 0);
}

static bool scs_set_frame(uint64_t label, SCSRect rect)
{
    r_msg2_main_raw(label, "setFrame:", &rect, sizeof(rect),
                    NULL, 0, NULL, 0, NULL, 0);
    return r_last_main_ok();
}

// Widen the clock label just enough for ":ss" while staying inside the
// original status-bar slot (never encroaching on the Dynamic Island).
static void scs_fit_label_for_seconds(uint64_t label)
{
    SCSRect frame = {0};
    if (!scs_read_frame(label, &frame) || frame.w <= 0 || frame.h <= 0) return;
    if (!gSCSHasOriginalFrame) {
        gSCSOriginalFrame = frame;
        gSCSHasOriginalFrame = true;
    }
    r_msg2_main(label, "sizeToFit", 0, 0, 0, 0);
    SCSRect fitted = {0};
    if (!scs_read_frame(label, &fitted)) {
        scs_set_frame(label, frame);
        return;
    }
    double maxW = gSCSOriginalFrame.w + 30.0;
    double newW = fitted.w;
    if (newW < gSCSOriginalFrame.w) newW = gSCSOriginalFrame.w;
    if (newW > maxW) newW = maxW;
    // Keep the original origin: the clock grows to the right, into the free
    // space between the stock time and the Dynamic Island.
    scs_set_frame(label, (SCSRect){ gSCSOriginalFrame.x, gSCSOriginalFrame.y,
                                    newW, gSCSOriginalFrame.h });
}

bool statusbar_clock_seconds_apply_in_session(bool showSeconds)
{
    char text[64] = {0};
    uint64_t label = 0;

    if (r_is_objc_ptr(gSCSClockLabel) &&
        scs_read_label_text(gSCSClockLabel, text, sizeof(text)) &&
        scs_looks_like_clock(text, true)) {
        label = gSCSClockLabel;
    } else {
        gSCSClockLabel = 0;
        label = scs_find_clock_label(text, sizeof(text));
        if (!r_is_objc_ptr(label)) {
            printf("[CLOCKSEC] system status-bar clock label not found\n");
            return false;
        }
        gSCSClockLabel = label;
        gSCSHasOriginalFrame = false;
        gSCSLastWrittenTick = 0;
        printf("[CLOCKSEC] found clock label=0x%llx text='%s'\n",
               (unsigned long long)label, text);
    }

    // Detect the 12/24-hour convention whenever we see a stock system text.
    bool ours = (strchr(text, ':') != strrchr(text, ':'));
    if (!ours) scs_parse_ampm(text);

    char formatted[64] = {0};
    scs_format_clock(formatted, sizeof(formatted), showSeconds);
    if (showSeconds && gSCSLastWrittenTick == 0) {
        scs_fit_label_for_seconds(label);
    }

    uint64_t ns = scs_nsstring_utf8(formatted);
    bool ok = scs_set_text(label, ns);
    scs_release_remote_obj(ns);
    if (ok) gSCSLastWrittenTick++;
    printf("[CLOCKSEC] %s '%s' ok=%d writes=%llu\n",
           showSeconds ? "seconds" : "restore", formatted, ok ? 1 : 0,
           (unsigned long long)gSCSLastWrittenTick);
    return ok;
}

bool statusbar_clock_seconds_stop_in_session(void)
{
    bool ok = true;
    if (r_is_objc_ptr(gSCSClockLabel)) {
        ok = statusbar_clock_seconds_apply_in_session(false);
        if (gSCSHasOriginalFrame) {
            scs_set_frame(gSCSClockLabel, gSCSOriginalFrame);
        }
        printf("[CLOCKSEC] stopped ok=%d\n", ok ? 1 : 0);
    }
    statusbar_clock_seconds_forget_remote_state();
    return ok;
}

void statusbar_clock_seconds_forget_remote_state(void)
{
    gSCSClockLabel = 0;
    gSCSHasOriginalFrame = false;
    gSCSOriginalFrame = (SCSRect){0};
    gSCSLastWrittenTick = 0;
}
