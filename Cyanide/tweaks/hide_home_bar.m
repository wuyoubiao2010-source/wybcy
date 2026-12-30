//
//  hide_home_bar.m
//  Cyanide
//
//  SpringBoard draws the bar on the Lock Screen and over every app. On iOS 27
//  its size comes from MTLumaDodgePillSettings, and MaterialKit's images only tint it: blanking those, as on iOS 17, leaves the
//  bar there. With a height of 0 there is nothing to draw. The swipe up starts
//  at the screen's edge, not at the bar.
//

#import "hide_home_bar.h"
#import "remote_objc.h"
#import "../LogTextView.h"

static NSString * const kHomeBarStockHeights = @"HideHomeBarStockHeights";
static const char * const kGetters[] = { "phoneHeight", "padHeight" };
static const char * const kSetters[] = { "setPhoneHeight:", "setPadHeight:" };
enum { kHeights = 2 };

static uint64_t homebar_settings(void)
{
    uint64_t cls = r_class("MTLumaDodgePillSettings");
    uint64_t settings = r_responds(cls, "sharedInstance") ? r_msg2_main(cls, "sharedInstance", 0, 0, 0, 0) : 0;
    bool usable = r_is_objc_ptr(settings);
    for (int i = 0; usable && i < kHeights; i++)
        usable = r_responds(settings, kGetters[i]) && r_responds(settings, kSetters[i]);
    if (!usable) log_user("[HOME BAR] This iOS version keeps the home bar's size elsewhere. Nothing was changed.\n");
    return usable ? settings : 0;
}

static bool homebar_read(uint64_t settings, double heights[kHeights])
{
    for (int i = 0; i < kHeights; i++)
        if (!r_msg2_main_struct_ret(settings, kGetters[i], &heights[i], sizeof(double),
                                    NULL, 0, NULL, 0, NULL, 0, NULL, 0) ||
            !(heights[i] >= 0 && heights[i] < 100)) return false;
    return true;
}

static bool homebar_write(uint64_t settings, const double heights[kHeights])
{
    for (int i = 0; i < kHeights; i++)
        r_msg2_main_raw(settings, kSetters[i], &heights[i], sizeof(double), NULL, 0, NULL, 0, NULL, 0);
    double now[kHeights] = {0};
    if (!homebar_read(settings, now)) return false;
    printf("[HOME BAR] heights now %.2f / %.2f\n", now[0], now[1]);
    return now[0] == heights[0] && now[1] == heights[1];
}

// The bar over apps watches the settings. The Lock Screen's only reads them when
// it's laid out, and that view is kept while the phone is unlocked.
static bool homebar_update_lock_screen(bool hidden)
{
    uint64_t cls = r_class("SBLockScreenManager");
    uint64_t manager = r_responds(cls, "sharedInstanceIfExists") ? r_msg2_main(cls, "sharedInstanceIfExists", 0, 0, 0, 0) : 0;
    uint64_t sheet = r_is_objc_ptr(manager) && r_responds(manager, "coverSheetViewController") ?
        r_msg2_main(manager, "coverSheetViewController", 0, 0, 0, 0) : 0;
    uint64_t container = r_is_objc_ptr(sheet) ? r_ivar_value(sheet, "_teachableMomentsContainerViewController") : 0;
    uint64_t controller = r_is_objc_ptr(container) && r_responds(container, "homeAffordanceViewController") ?
        r_msg2_main(container, "homeAffordanceViewController", 0, 0, 0, 0) : 0;
    uint64_t bar = r_is_objc_ptr(controller) && r_responds(controller, "_layoutHomeAffordance") &&
        r_responds(controller, "homeAffordanceView") ? r_msg2_main(controller, "homeAffordanceView", 0, 0, 0, 0) : 0;
    double bounds[4] = {0};
    if (r_is_objc_ptr(bar)) {
        r_msg2_main(controller, "_layoutHomeAffordance", 0, 0, 0, 0);
        if (r_msg2_main_struct_ret(bar, "bounds", bounds, sizeof(bounds), NULL, 0, NULL, 0, NULL, 0, NULL, 0)) {
            printf("[HOME BAR] Lock Screen bar now %.2f x %.2f\n", bounds[2], bounds[3]);
            if (hidden ? bounds[3] == 0 : bounds[3] > 0) return true;
        }
    }
    printf("[HOME BAR] manager=0x%llx sheet=0x%llx container=0x%llx controller=0x%llx bar=0x%llx\n",
           manager, sheet, container, controller, bar);
    log_user("[HOME BAR] Apps are done, but the Lock Screen's bar didn't follow.\n");
    return false;
}

bool hide_home_bar_apply_in_session(void)
{
    uint64_t settings = homebar_settings();
    double stock[kHeights] = {0};
    if (!settings) return false;
    if (!homebar_read(settings, stock)) {
        log_user("[HOME BAR] The home bar's size couldn't be read. Nothing was changed.\n");
        return false;
    }
    printf("[HOME BAR] heights were %.2f / %.2f\n", stock[0], stock[1]);
    if (stock[0] > 0 && stock[1] > 0)   // not hidden already
        [NSUserDefaults.standardUserDefaults setObject:@[@(stock[0]), @(stock[1])] forKey:kHomeBarStockHeights];
    const double none[kHeights] = {0};
    if (!homebar_write(settings, none)) {
        log_user("[HOME BAR] SpringBoard didn't take the change. A respring clears it.\n");
        return false;
    }
    if (!homebar_update_lock_screen(true)) return false;
    log_user("[OK] The home bar is hidden until the next respring.\n");
    return true;
}

bool hide_home_bar_restore_in_session(void)
{
    uint64_t settings = homebar_settings();
    double heights[kHeights] = {0};
    if (!settings || !homebar_read(settings, heights)) return false;
    if (heights[0] > 0 && heights[1] > 0) {
        if (!homebar_update_lock_screen(false)) return false;
        log_user("[OK] The home bar isn't hidden.\n");
        return true;
    }
    NSArray *stock = [NSUserDefaults.standardUserDefaults arrayForKey:kHomeBarStockHeights];
    for (int i = 0; i < kHeights; i++)
        heights[i] = stock.count == kHeights && [stock[i] isKindOfClass:NSNumber.class] ? [stock[i] doubleValue] : 0;
    if (!(heights[0] > 0 && heights[1] > 0) || !homebar_write(settings, heights)) {
        log_user("[HOME BAR] The home bar couldn't be restored. A respring brings it back.\n");
        return false;
    }
    if (!homebar_update_lock_screen(false)) return false;
    log_user("[OK] The home bar is back.\n");
    return true;
}
