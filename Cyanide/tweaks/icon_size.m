//
//  icon_size.m
//  Cyanide
//
//  Thin, dedicated frontend for the icon-scaling half of darksword_layout.
//  Calling darksword_layout_apply_in_session with zero extra insets keeps the
//  user's padding untouched and only rewrites the icon scale on every Home
//  Screen page and the Dock, including newly created pages until respring.
//

#import "icon_size.h"
#import "darksword_layout.h"
#import "remote_objc.h"
#import "../LogTextView.h"

static int icon_size_clamp(int percent)
{
    if (percent < kIconSizeMinPct) return kIconSizeMinPct;
    if (percent > kIconSizeMaxPct) return kIconSizeMaxPct;
    return percent;
}

bool icon_size_check_in_session(void)
{
    uint64_t listView = r_class("SBIconListView");
    uint64_t controller = r_class("SBIconController");
    bool ok = r_is_objc_ptr(listView) && r_is_objc_ptr(controller);
    printf("[ICONSIZE] SpringBoard layout classes %s\n", ok ? "available" : "missing");
    return ok;
}

bool icon_size_apply_in_session(int percent)
{
    percent = icon_size_clamp(percent);
    double scale = (double)percent / 100.0;
    printf("[ICONSIZE] applying %d%% (scale=%.3f) to Home Screen and Dock\n", percent, scale);
    bool ok = darksword_layout_apply_in_session(0.0, 0.0, 0.0, 0.0,
                                                0.0, 0.0, scale, scale);
    log_user("[ICONSIZE] %s icon size %d%%.\n", ok ? "[OK]" : "[WARN]", percent);
    return ok;
}

bool icon_size_restore_in_session(void)
{
    // Zero padding deltas + unit scale: restores only the icon size, leaving
    // any padding owned by Home Layout Extras as it is.
    printf("[ICONSIZE] restoring 100%% icon size\n");
    bool ok = darksword_layout_apply_in_session(0.0, 0.0, 0.0, 0.0,
                                                0.0, 0.0, 1.0, 1.0);
    log_user("[ICONSIZE] %s stock icon size.\n", ok ? "[OK]" : "[WARN]");
    return ok;
}
