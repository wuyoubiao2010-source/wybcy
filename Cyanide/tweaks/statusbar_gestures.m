//
//  statusbar_gestures.m
//  Cyanide
//
//  Double-tap and long-press shortcuts on the status bar. The implementation
//  follows the same pattern as Double-Tap to Lock: a transparent UIView
//  carrying a UIGestureRecognizer whose target is SpringBoard itself, tracked
//  with associated objects so a second apply or a manual disable can find and
//  remove it. No method is swizzled; a respring clears the state.
//

#import "statusbar_gestures.h"
#import "remote_objc.h"
#import "../LogTextView.h"
#include <string.h>
#include <sys/sysctl.h>

typedef struct {
    double x;
    double y;
    double width;
    double height;
} SBGRect;

static const char * const kSBGCatcherAssoc  = "cyanideStatusBarGestureCatcher";
static const char * const kSBGTapAssoc      = "cyanideStatusBarGestureTap";
static const char * const kSBGLongPressAssoc = "cyanideStatusBarGestureLongPress";

static bool sbg_is_ipad(void)
{
    static int ipad = -1;
    if (ipad < 0) {
        char machine[32] = {0};
        size_t size = sizeof(machine) - 1;
        ipad = sysctlbyname("hw.machine", machine, &size, NULL, 0) == 0 &&
               strncmp(machine, "iPad", 4) == 0;
    }
    return ipad == 1;
}

static bool sbg_class_name(uint64_t obj, char *out, size_t outLen)
{
    if (!r_is_objc_ptr(obj) || !out || outLen < 2) return false;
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

// SpringBoard usually has a dedicated UIStatusBarWindow. Fall back to the
// key window when a beta restructures the window list.
static uint64_t sbg_find_statusbar_window(void)
{
    uint64_t appCls = r_class("UIApplication");
    uint64_t app = r_is_objc_ptr(appCls)
        ? r_msg2_main(appCls, "sharedApplication", 0, 0, 0, 0) : 0;
    if (!r_is_objc_ptr(app)) return 0;

    uint64_t windows = r_msg2_main_retained(app, "windows");
    uint64_t list[64];
    int count = r_array_items_of_class(windows, 0, list, 64);
    uint64_t fallback = 0;
    for (int i = 0; i < count; i++) {
        char cls[96] = {0};
        if (!sbg_class_name(list[i], cls, sizeof(cls))) continue;
        if (strstr(cls, "StatusBar") || strstr(cls, "statusBar")) {
            printf("[SBG] status bar window[%d] class=%s addr=0x%llx\n", i, cls,
                   (unsigned long long)list[i]);
            r_release(windows);
            return list[i];
        }
        if (!fallback && strstr(cls, "Window")) fallback = list[i];
    }
    r_release(windows);
    if (fallback) {
        printf("[SBG] no dedicated status bar window; using 0x%llx\n",
               (unsigned long long)fallback);
        return fallback;
    }
    uint64_t key = r_msg2_main(app, "keyWindow", 0, 0, 0, 0);
    return r_is_objc_ptr(key) ? key : 0;
}

static double sbg_statusbar_height(void)
{
    SBGRect frame = {0};
    uint64_t appCls = r_class("UIApplication");
    uint64_t app = r_is_objc_ptr(appCls)
        ? r_msg2_main(appCls, "sharedApplication", 0, 0, 0, 0) : 0;
    if (r_is_objc_ptr(app) &&
        r_msg2_main_struct_ret(app, "statusBarFrame", &frame, sizeof(frame),
                               NULL, 0, NULL, 0, NULL, 0, NULL, 0) &&
        frame.height >= 20.0 && frame.height <= 120.0) {
        return frame.height;
    }
    return sbg_is_ipad() ? 44.0 : 54.0;
}

// Action selectors are probed before installation; an unsupported action is
// reported and skipped instead of crashing SpringBoard with an unknown selector.
static uint64_t sbg_action_selector(uint64_t sb, int action)
{
    static const char * const lockSels[]  = { "_simulateLockButtonPress", NULL };
    static const char * const homeSels[]  = { "_handleHomeButtonPress",
                                              "handleHomeButtonPress",
                                              "_homeButtonPressed", NULL };
    static const char * const ccSels[]    = { "_toggleControlCenter",
                                              "toggleControlCenter",
                                              "_showControlCenter", NULL };
    const char * const *sels = NULL;
    const char *label = "unknown";
    if (action == StatusBarGestureActionLock) {
        sels = lockSels; label = "Lock";
    } else if (action == StatusBarGestureActionHome) {
        sels = homeSels; label = "Home";
    } else if (action == StatusBarGestureActionControlCenter) {
        sels = ccSels; label = "Control Center";
    }
    if (!sels || !r_is_objc_ptr(sb)) return 0;
    for (int i = 0; sels[i]; i++) {
        if (r_responds(sb, sels[i])) {
            printf("[SBG] %s action -> %s\n", label, sels[i]);
            return r_sel(sels[i]);
        }
    }
    printf("[SBG] no SpringBoard selector for %s on this iOS build\n", label);
    return 0;
}

static uint64_t sbg_get_associated(uint64_t obj, const char *key)
{
    if (!r_is_objc_ptr(obj)) return 0;
    return r_dlsym_call(R_TIMEOUT, "objc_getAssociatedObject",
                        obj, r_sel(key), 0, 0, 0, 0, 0, 0);
}

static void sbg_set_associated(uint64_t obj, const char *key, uint64_t value)
{
    if (!r_is_objc_ptr(obj)) return;
    r_dlsym_call(R_TIMEOUT, "objc_setAssociatedObject",
                 obj, r_sel(key), value, 1, 0, 0, 0, 0);
}

static int sbg_view_has_recognizer(uint64_t view, uint64_t gr)
{
    uint64_t list = r_msg2_main_retained(view, "gestureRecognizers");
    if (!list) return r_last_main_ok() ? 0 : -1;
    uint64_t has = r_msg2(list, "containsObject:", gr, 0, 0, 0);
    bool ok = r_last_call_ok();
    r_release(list);
    return ok ? (has & 0xff ? 1 : 0) : -1;
}

static bool sbg_remove_recognizer(uint64_t catcher, const char *assocKey, const char *tag)
{
    uint64_t gr = sbg_get_associated(catcher, assocKey);
    if (!r_is_objc_ptr(gr)) return true;
    int attached = sbg_view_has_recognizer(catcher, gr);
    if (attached != 0) {
        r_msg2_main(catcher, "removeGestureRecognizer:", gr, 0, 0, 0);
        if (!r_last_main_ok() && sbg_view_has_recognizer(catcher, gr) > 0) {
            printf("[SBG] %s recognizer removal not confirmed\n", tag);
            return false;
        }
    }
    sbg_set_associated(catcher, assocKey, 0);
    return true;
}

static bool sbg_install_tap(uint64_t catcher, uint64_t sb, uint64_t actionSel,
                            const char *assocKey, const char *tag)
{
    uint64_t cls = r_class("UITapGestureRecognizer");
    uint64_t gr = r_is_objc_ptr(cls) ? r_msg2(cls, "alloc", 0, 0, 0, 0) : 0;
    gr = r_is_objc_ptr(gr) ? r_msg2(gr, "initWithTarget:action:", sb, actionSel, 0, 0) : 0;
    if (!r_is_objc_ptr(gr)) {
        printf("[SBG] %s recognizer allocation failed\n", tag);
        return false;
    }
    uint64_t two = 2;
    r_msg2(gr, "setNumberOfTapsRequired:", two, 0, 0, 0);
    r_msg2(gr, "setCancelsTouchesInView:", 0, 0, 0, 0);
    r_msg2(gr, "setDelaysTouchesBegan:", 0, 0, 0, 0);

    r_msg2_main(catcher, "addGestureRecognizer:", gr, 0, 0, 0);
    if (!r_last_main_ok() && sbg_view_has_recognizer(catcher, gr) == 0) {
        printf("[SBG] %s addGestureRecognizer: did not run\n", tag);
        return false;
    }
    sbg_set_associated(catcher, assocKey, gr);
    r_release(gr);
    return true;
}

static bool sbg_install_long_press(uint64_t catcher, uint64_t sb, uint64_t actionSel,
                                   double delaySec)
{
    uint64_t cls = r_class("UILongPressGestureRecognizer");
    uint64_t gr = r_is_objc_ptr(cls) ? r_msg2(cls, "alloc", 0, 0, 0, 0) : 0;
    gr = r_is_objc_ptr(gr) ? r_msg2(gr, "initWithTarget:action:", sb, actionSel, 0, 0) : 0;
    if (!r_is_objc_ptr(gr)) {
        printf("[SBG] long-press recognizer allocation failed\n");
        return false;
    }
    r_msg2_main_raw(gr, "setMinimumPressDuration:", &delaySec, sizeof(delaySec),
                    NULL, 0, NULL, 0, NULL, 0);
    r_msg2(gr, "setCancelsTouchesInView:", 0, 0, 0, 0);
    r_msg2(gr, "setDelaysTouchesBegan:", 0, 0, 0, 0);

    r_msg2_main(catcher, "addGestureRecognizer:", gr, 0, 0, 0);
    if (!r_last_main_ok() && sbg_view_has_recognizer(catcher, gr) == 0) {
        printf("[SBG] long-press addGestureRecognizer: did not run\n");
        return false;
    }
    sbg_set_associated(catcher, kSBGLongPressAssoc, gr);
    r_release(gr);
    return true;
}

bool statusbar_gestures_restore_in_session(void)
{
    uint64_t window = sbg_find_statusbar_window();
    uint64_t catcher = sbg_get_associated(window, kSBGCatcherAssoc);
    if (!r_is_objc_ptr(catcher)) return true;

    bool ok = true;
    ok &= sbg_remove_recognizer(catcher, kSBGTapAssoc, "double tap");
    ok &= sbg_remove_recognizer(catcher, kSBGLongPressAssoc, "long press");
    uint64_t superview = r_msg2_main(catcher, "superview", 0, 0, 0, 0);
    if (r_is_objc_ptr(superview)) {
        r_msg2_main(catcher, "removeFromSuperview", 0, 0, 0, 0);
    }
    sbg_set_associated(window, kSBGCatcherAssoc, 0);
    printf("[SBG] removed existing catcher (ok=%d)\n", ok);
    return ok;
}

bool statusbar_gestures_check_in_session(void)
{
    uint64_t window = sbg_find_statusbar_window();
    uint64_t catcher = sbg_get_associated(window, kSBGCatcherAssoc);
    bool attached = false;
    if (r_is_objc_ptr(catcher)) {
        uint64_t superview = r_msg2_main(catcher, "superview", 0, 0, 0, 0);
        attached = superview == window;
    }
    printf("[SBG] check: catcher=0x%llx attached=%d tap=%d longPress=%d\n",
           (unsigned long long)catcher, attached,
           sbg_get_associated(catcher, kSBGTapAssoc) != 0,
           sbg_get_associated(catcher, kSBGLongPressAssoc) != 0);
    return attached;
}

bool statusbar_gestures_apply_in_session(StatusBarGesturesConfig config)
{
    bool haveDoubleTap = config.doubleTapAction > StatusBarGestureActionNone &&
                         config.doubleTapAction <= StatusBarGestureActionControlCenter;
    bool haveLongPress = config.longPressLock;
    if (!haveDoubleTap && !haveLongPress) {
        printf("[SBG] no actions configured; skipping install\n");
        return statusbar_gestures_restore_in_session();
    }

    uint64_t clsSB = r_class("SpringBoard");
    uint64_t sb = r_is_objc_ptr(clsSB) ? r_msg2(clsSB, "sharedApplication", 0, 0, 0, 0) : 0;
    uint64_t window = sbg_find_statusbar_window();
    if (!r_is_objc_ptr(sb) || !r_is_objc_ptr(window)) {
        printf("[SBG] SpringBoard or status bar window unavailable\n");
        return false;
    }

    uint64_t tapSel = haveDoubleTap ? sbg_action_selector(sb, config.doubleTapAction) : 0;
    uint64_t longSel = haveLongPress ? sbg_action_selector(sb, StatusBarGestureActionLock) : 0;
    if (haveDoubleTap && !tapSel)
        printf("[SBG] double-tap action unavailable on this build; skipping it\n");
    haveDoubleTap = haveDoubleTap && tapSel != 0;
    haveLongPress = haveLongPress && longSel != 0;
    if (!haveDoubleTap && !haveLongPress)
        return statusbar_gestures_restore_in_session();

    // Reinstall cleanly so changing the zone or the action takes effect.
    (void)statusbar_gestures_restore_in_session();

    SBGRect bounds = {0};
    if (!r_msg2_main_struct_ret(window, "bounds", &bounds, sizeof(bounds),
                                NULL, 0, NULL, 0, NULL, 0, NULL, 0)) {
        printf("[SBG] could not read status bar window bounds\n");
        return false;
    }
    double height = sbg_statusbar_height();
    SBGRect frame = { 0.0, 0.0, bounds.width, height };
    if (config.zone == StatusBarGestureZoneLeft) {
        frame.width = bounds.width / 3.0;
    } else if (config.zone == StatusBarGestureZoneRight) {
        frame.x = bounds.width * 2.0 / 3.0;
        frame.width = bounds.width / 3.0;
    }
    if (frame.width < 8.0 || frame.height < 8.0) {
        printf("[SBG] computed hit area too small (%.1fx%.1f)\n", frame.width, frame.height);
        return false;
    }

    uint64_t UIView = r_class("UIView");
    uint64_t catcher = r_is_objc_ptr(UIView) ? r_msg2_main(UIView, "alloc", 0, 0, 0, 0) : 0;
    catcher = r_is_objc_ptr(catcher) ? r_msg2_main(catcher, "init", 0, 0, 0, 0) : 0;
    if (!r_is_objc_ptr(catcher)) {
        printf("[SBG] catcher allocation failed\n");
        return false;
    }
    r_msg2_main_raw(catcher, "setFrame:", &frame, sizeof(frame),
                    NULL, 0, NULL, 0, NULL, 0);
    if (!r_last_main_ok()) {
        printf("[SBG] catcher setFrame: failed\n");
        return false;
    }
    // FlexibleWidth | FlexibleBottomMargin keeps the bar pinned to the top.
    r_msg2_main(catcher, "setAutoresizingMask:", (1u << 1) | (1u << 4), 0, 0, 0);
    r_msg2_main(catcher, "setUserInteractionEnabled:", 1, 0, 0, 0);
    r_msg2_main(window, "addSubview:", catcher, 0, 0, 0);
    if (!r_last_main_ok()) {
        uint64_t superview = r_msg2_main(catcher, "superview", 0, 0, 0, 0);
        if (superview != window) {
            printf("[SBG] catcher addSubview: did not run\n");
            return false;
        }
    }

    bool ok = true;
    if (haveDoubleTap) {
        ok &= sbg_install_tap(catcher, sb, tapSel, kSBGTapAssoc, "double tap");
    }
    if (haveLongPress) {
        int ms = config.longPressDelayMs;
        if (ms < 300) ms = 300;
        if (ms > 1200) ms = 1200;
        ok &= sbg_install_long_press(catcher, sb, longSel, (double)ms / 1000.0);
    }
    if (!ok) {
        (void)statusbar_gestures_restore_in_session();
        return false;
    }

    sbg_set_associated(window, kSBGCatcherAssoc, catcher);
    r_release(catcher);   // the window and the association hold it now
    printf("[SBG] installed zone=%d area=(%.1f, %.1f, %.1f, %.1f) doubleTap=%d longPress=%d\n",
           config.zone, frame.x, frame.y, frame.width, frame.height,
           haveDoubleTap, haveLongPress);
    return true;
}
