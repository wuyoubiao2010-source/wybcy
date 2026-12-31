//
//  statusbar_clock_seconds.m
//  Rewrites SpringBoard's system status-bar clock label in place to include
//  seconds. A remote-call port of the method used by jinsb's 2nd tweak
//  (34306/jinsb): the clock is recognised as a whole-string time with one
//  strict regex, the label is remembered, and a one-second loop rewrites it
//  with an NSDateFormatter-built string, skipping views whose text is already
//  what it should be (jinsb's lastPlain check).
//
//  Cyanide cannot install substrate hooks into SpringBoard, so the two hook
//  points jinsb uses are reproduced by the loop instead:
//    * -setText: / -setAttributedText: -> every tick re-reads the tracked
//      label's text and rewrites it when SpringBoard put its own string back;
//    * -didMoveToWindow (a label the status bar rebuilds) -> a track that no
//      longer has a window/superview, a minute edge or a slow safety rescan
//      rediscovers the labels the same way the hook would have caught them.
//  Nothing is swizzled, no overlay window is created and no file is written.
//

#import "statusbar_clock_seconds.h"
#import "remote_objc.h"
#import "../LogTextView.h"

#import <Foundation/Foundation.h>
#import <stdio.h>
#import <stdlib.h>
#import <string.h>
#import <time.h>

enum {
    kSCSMaxViews = 12,
    kSCSMaxWindows = 24,
    kSCSDescBufSize = 16384,
    kSCSSafetyScanMs = 20000,   // slow safety rediscovery
    kSCSMinScanGapMs = 900,     // never scan twice in the same second
};

typedef struct {
    uint64_t ptr;
    bool hasStringValue;
} SCSView;

static SCSView gSCSViews[kSCSMaxViews];
static int gSCSViewCount = 0;
static bool gSCSActive = false;
static bool gSCSLookupFailed = false;
static int gSCSLastMinute = -1;
static uint64_t gSCSLastScanMs = 0;

static uint64_t scs_now_ms(void)
{
    struct timespec ts;
    clock_gettime(CLOCK_MONOTONIC, &ts);
    return (uint64_t)ts.tv_sec * 1000ull + (uint64_t)ts.tv_nsec / 1000000ull;
}

// jinsb 2nd: the short time as the status bar writes it ("17:48", "5:48 PM",
// "17.48"), optionally with seconds, optionally wrapped in a locale prefix or
// suffix. The WHOLE string must be a time, so a speed readout cannot match.
static BOOL scs_is_clock_text(NSString *text)
{
    if (text.length < 4 || text.length > 20) return NO;
    static NSRegularExpression *re;
    static dispatch_once_t once;
    dispatch_once(&once, ^{
        re = [NSRegularExpression regularExpressionWithPattern:
              @"^[\\p{L}.\\p{Z}]{0,8}\\d{1,2}[:.]\\d{2}([:.]\\d{2})?[\\p{L}.\\p{Z}]{0,8}$"
                                                       options:0 error:nil];
    });
    return re && [re numberOfMatchesInString:text options:0
                                       range:NSMakeRange(0, text.length)] > 0;
}

static BOOL scs_is_clock_cstr(const char *s)
{
    if (!s || !s[0]) return NO;
    NSString *text = [NSString stringWithUTF8String:s];
    return text ? scs_is_clock_text(text) : NO;
}

// jinsb 2nd builds its string with NSDateFormatter. Seconds mode uses
// HH:mm:ss; disabling restores the stock HH:mm.
static NSString *scs_formatted_text(bool showSeconds)
{
    static NSDateFormatter *withSeconds;
    static NSDateFormatter *withoutSeconds;
    if (!withSeconds) {
        NSLocale *posix = [NSLocale localeWithLocaleIdentifier:@"en_US_POSIX"];
        withSeconds = [[NSDateFormatter alloc] init];
        withSeconds.locale = posix;
        withSeconds.dateFormat = @"HH:mm:ss";
        withoutSeconds = [[NSDateFormatter alloc] init];
        withoutSeconds.locale = posix;
        withoutSeconds.dateFormat = @"HH:mm";
    }
    return [(showSeconds ? withSeconds : withoutSeconds) stringFromDate:[NSDate date]];
}

static bool scs_read_text(uint64_t view, char *out, size_t outLen)
{
    out[0] = '\0';
    if (!r_is_objc_ptr(view) || outLen < 2) return false;
    uint64_t text = r_msg2_main_retained(view, "text");
    if (r_is_objc_ptr(text)) {
        bool ok = r_read_nsstring(text, out, outLen);
        r_release(text);
        if (ok && out[0]) return true;
    }
    uint64_t attr = r_msg2_main_retained(view, "attributedText");
    if (!r_is_objc_ptr(attr)) return false;
    uint64_t inner = r_msg2_main_retained(attr, "string");
    r_release(attr);
    if (!r_is_objc_ptr(inner)) return false;
    bool ok = r_read_nsstring(inner, out, outLen);
    r_release(inner);
    return ok && out[0] != '\0';
}

// jinsb keeps a weak reference and checks `view.window || view.superview`
// before every refresh; the same test decides whether a remote pointer is
// still a live clock label.
static bool scs_view_alive(uint64_t view)
{
    if (!r_is_objc_ptr(view)) return false;
    uint64_t win = r_msg2_main(view, "window", 0, 0, 0, 0);
    if (r_is_objc_ptr(win)) return true;
    uint64_t sv = r_msg2_main(view, "superview", 0, 0, 0, 0);
    return r_is_objc_ptr(sv);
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

static bool scs_view_known(uint64_t ptr)
{
    for (int i = 0; i < gSCSViewCount; i++) {
        if (gSCSViews[i].ptr == ptr) return true;
    }
    return false;
}

static void scs_add_view(uint64_t ptr)
{
    if (!r_is_objc_ptr(ptr) || gSCSViewCount >= kSCSMaxViews) return;
    if (scs_view_known(ptr)) return;
    gSCSViews[gSCSViewCount].ptr = ptr;
    gSCSViews[gSCSViewCount].hasStringValue = r_responds_main(ptr, "setStringValue:");
    gSCSViewCount++;
}

// Walk UIKit's -recursiveDescription text (one line per view):
//   <STUIStatusBarStringView: 0xADDR; frame = ...>
// Only the class jinsb hooks is considered; every such view whose whole text
// is a clock is tracked, which also covers the rendered and portal copies iOS
// keeps in separate windows.
static void scs_scan_description(const char *desc)
{
    if (!desc) return;
    const char *p = desc;
    while ((p = strchr(p, '<')) != NULL && gSCSViewCount < kSCSMaxViews) {
        const char *gt = strchr(p, '>');
        if (!gt) break;
        const char *colon = memchr(p, ':', (size_t)(gt - p));
        if (colon && colon > p + 1 && colon + 3 < gt &&
            colon[1] == ' ' && colon[2] == '0' &&
            (colon[3] == 'x' || colon[3] == 'X')) {
            size_t clen = (size_t)(colon - p - 1);
            if (clen < 95) {
                char cls[96];
                memcpy(cls, p + 1, clen);
                cls[clen] = '\0';
                if (strstr(cls, "StringView") || strstr(cls, "Clock")) {
                    uint64_t ptr = strtoull(colon + 2, NULL, 16);
                    if (r_is_objc_ptr(ptr) && !scs_view_known(ptr)) {
                        char txt[64] = {0};
                        if (scs_read_text(ptr, txt, sizeof(txt)) &&
                            scs_is_clock_cstr(txt)) {
                            scs_add_view(ptr);
                        }
                    }
                }
            }
        }
        p = gt + 1;
    }
}

static int scs_scan_windows(void)
{
    uint64_t appCls = r_class("UIApplication");
    if (!r_is_objc_ptr(appCls)) return 0;
    uint64_t app = r_msg2_main(appCls, "sharedApplication", 0, 0, 0, 0);
    if (!r_is_objc_ptr(app)) return 0;

    uint64_t windows = r_msg2_main_retained(app, "windows");
    if (!r_is_objc_ptr(windows)) return 0;
    uint64_t list[kSCSMaxWindows];
    int count = r_array_items_of_class(windows, 0, list, kSCSMaxWindows);
    for (int i = 0; i < count && gSCSViewCount < kSCSMaxViews; i++) {
        uint64_t win = list[i];
        if (!r_is_objc_ptr(win)) continue;
        uint64_t desc = r_msg2_main_retained(win, "recursiveDescription");
        if (!r_is_objc_ptr(desc)) continue;
        char *buf = (char *)malloc(kSCSDescBufSize);
        if (buf) {
            if (r_read_nsstring(desc, buf, kSCSDescBufSize)) {
                scs_scan_description(buf);
            }
            free(buf);
        }
        r_release(desc);
    }
    r_release(windows);
    return gSCSViewCount;
}

// Rediscover the clock labels. On a failed scan the previous tracks are kept.
static int scs_discover(void)
{
    SCSView backup[kSCSMaxViews];
    int backupCount = gSCSViewCount;
    memcpy(backup, gSCSViews, sizeof(gSCSViews));

    gSCSViewCount = 0;
    memset(gSCSViews, 0, sizeof(gSCSViews));
    int found = scs_scan_windows();
    gSCSLastScanMs = scs_now_ms();
    if (found <= 0) {
        memcpy(gSCSViews, backup, sizeof(gSCSViews));
        gSCSViewCount = backupCount;
        return backupCount;
    }
    printf("[CLOCKSEC] tracked %d clock view(s)\n", gSCSViewCount);
    return gSCSViewCount;
}

// jinsb's tick: build the string, skip a view that already renders it, write
// the rest. Re-reading the text every tick is what stands in for hooking
// -setText: / -setAttributedText: when SpringBoard paints its own clock again.
static int scs_update(bool showSeconds, bool *missing)
{
    if (missing) *missing = false;
    if (gSCSViewCount <= 0) {
        if (missing) *missing = true;
        return 0;
    }

    NSString *target = scs_formatted_text(showSeconds);
    const char *want = target.UTF8String;
    if (!want) return 0;

    // jinsb's tickRefresh rebuilds and rewrites every tracked view whenever
    // the rendered string changes (once a second with seconds), and skips a
    // view that already holds that string (jinsb's lastPlain check). The text
    // re-read stands in for the hook: SpringBoard repainting its own clock in
    // the same second is caught here and rewritten at once.
    uint64_t wantNS = 0;
    int alive = 0;
    int okCount = 0;
    for (int i = 0; i < gSCSViewCount; i++) {
        uint64_t view = gSCSViews[i].ptr;
        if (!scs_view_alive(view)) continue;
        alive++;

        char cur[64] = {0};
        if (scs_read_text(view, cur, sizeof(cur)) && strcmp(cur, want) == 0) {
            okCount++;
            continue;
        }
        if (!wantNS) {
            wantNS = scs_nsstring_utf8(want);
            if (!wantNS) break;
        }
        bool wrote = false;
        if (gSCSViews[i].hasStringValue) {
            r_msg2_main(view, "setStringValue:", wantNS, 0, 0, 0);
            if (r_last_main_ok()) wrote = true;
        }
        r_msg2_main(view, "setText:", wantNS, 0, 0, 0);
        if (r_last_main_ok()) wrote = true;
        if (wrote) okCount++;
    }
    if (wantNS) r_release(wantNS);
    if (alive == 0) {
        if (missing) *missing = true;
        return 0;
    }
    return okCount;
}

bool statusbar_clock_seconds_apply_in_session(bool showSeconds)
{
    if (gSCSLookupFailed) return false;
    // Remote calls otherwise pay a 50 ms settle; a once-a-second rewrite must not.
    uint32_t oldSettleUS = r_settle_us(0);
    bool result = false;

    if (!gSCSActive) {
        if (!showSeconds) {
            r_settle_us(oldSettleUS);
            return true;
        }
        gSCSActive = true;
        gSCSLastMinute = -1;
        gSCSLastScanMs = 0;
        if (scs_discover() <= 0) {
            gSCSActive = false;
            gSCSLookupFailed = true;
            printf("[CLOCKSEC] system status-bar clock label not found; "
                   "falling back to overlay (no further lookups)\n");
            r_settle_us(oldSettleUS);
            return false;
        }
        gSCSLastMinute = (int)(time(NULL) / 60);
    }

    if (showSeconds) {
        uint64_t nowMs = scs_now_ms();
        int minute = (int)(time(NULL) / 60);
        bool minuteEdge = (minute != gSCSLastMinute);
        bool stale = (nowMs - gSCSLastScanMs >= kSCSSafetyScanMs);
        if ((minuteEdge || stale) && (nowMs - gSCSLastScanMs >= kSCSMinScanGapMs)) {
            scs_discover();
        }
        gSCSLastMinute = minute;
    }

    bool missing = false;
    int okCount = scs_update(showSeconds, &missing);
    if (missing && showSeconds &&
        (scs_now_ms() - gSCSLastScanMs >= kSCSMinScanGapMs)) {
        scs_discover();
        okCount = scs_update(showSeconds, NULL);
    }
    result = okCount > 0;
    if (!result && showSeconds) {
        printf("[CLOCKSEC] clock rewrite failed (tracked=%d)\n", gSCSViewCount);
    }
    r_settle_us(oldSettleUS);
    return result;
}

bool statusbar_clock_seconds_stop_in_session(void)
{
    if (!gSCSActive || gSCSLookupFailed) {
        statusbar_clock_seconds_forget_remote_state();
        return true;
    }
    uint32_t oldSettleUS = r_settle_us(0);
    int okCount = scs_update(false, NULL);
    r_settle_us(oldSettleUS);
    printf("[CLOCKSEC] stopped ok=%d/%d\n", okCount, gSCSViewCount);
    statusbar_clock_seconds_forget_remote_state();
    return okCount > 0;
}

void statusbar_clock_seconds_forget_remote_state(void)
{
    gSCSViewCount = 0;
    memset(gSCSViews, 0, sizeof(gSCSViews));
    gSCSActive = false;
    gSCSLookupFailed = false;
    gSCSLastMinute = -1;
    gSCSLastScanMs = 0;
}
