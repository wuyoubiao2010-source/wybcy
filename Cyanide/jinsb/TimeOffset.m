//  TimeOffset.m - vertical offset for 2nd's two-line clock (time + date).
//
//  2nd's compiled tweak sets the time string view's attributedText from two places (applyTimeString and the
//  once-a-second tickRefresh); both have been patched (Tweaks/2nd/2nd_Tweak.s) to call
//  jinsb_time_offset_apply() right after setAttributedText:, so the whole label (time and date together) can be
//  moved up or down without touching 2nd's own layout. The offset is the 2nd setting "verticalOffset" (points,
//  positive = down), read here on every call so moving the slider is visible within a second.
#import <Foundation/Foundation.h>
#import "Bridge.h"
#import "Prefs.h"

static id gLastView;     // proxy of the view we last moved (kept so the offset can be cleared)

void jinsb_time_offset_apply(id view) {
    if (!view) return;
    @try {
        double dy = rl_pref_double("2nd", "verticalOffset");
        if (dy != dy || dy < -60 || dy > 60) dy = 0;        // NaN / nonsense guard
        id layer = [view layer];
        if (!layer) return;
        [layer setValue:@(dy) forKeyPath:@"transform.translation.y"];
        if (gLastView != view) gLastView = view;
    } @catch (id e) {
        static int said; if (said < 5) { said++; rl_log(@"[2nd] vertical offset failed: %@", e); }
    }
}

void jinsb_time_offset_clear(void) {
    id v = gLastView; gLastView = nil;
    if (!v) return;
    @try {
        id layer = [v layer];
        [layer setValue:@0 forKeyPath:@"transform.translation.y"];
    } @catch (id e) { }
}
