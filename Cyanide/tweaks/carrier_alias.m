//
//  carrier_alias.m
//  Cyanide
//
//  See carrier_alias.h.
//
//  How it works, with no code of ours in SpringBoard:
//  STTelephonyStateProvider (SystemStatusServer) runs every operator name it
//  gets from CoreTelephony through the slot context's statusBarImages, the
//  carrier bundle's "StatusBarImages" list of
//
//      { CarrierName = "<name>"; StatusBarCarrierName = "<shown name>"; }
//
//  comparing names without case and spaces; the last match wins. The result is
//  the operatorName every status bar label is made from. We append our rules
//  to that list in BOTH slots. Each slot knows both rules, so whichever
//  carrier lands in a slot gets its own alias, or none if it isn't listed.
//
//  -operatorBundleChange: replaces the list when a slot's carrier changes,
//  which is what happens when eSIMs swap. So -setStatusBarImages: is made a
//  no-op while the tweak is on. The lists of both slots are merged first, so a
//  bundle's own renames keep working after a swap too. What we add is marked
//  with extra keys SpringBoard ignores, so a later apply can tell it apart.
//
//  Checked against SystemStatusServer of iOS 26.5 and 27.0.1 (24A446).
//
//  Limit: turning an eSIM off makes the provider build a new, empty context
//  for that slot. It then shows the carrier's real name until the next apply.
//

#import "carrier_alias.h"
#import "carrier_alias_rules.h"
#import "remote_objc.h"
#import "../LogTextView.h"
#import "../TaskRop/RemoteCall.h"

#import <Foundation/Foundation.h>
#import <stdio.h>
#import <string.h>
#import <sys/sysctl.h>
#import <unistd.h>

#define CA_SLOTS 2
#define CA_MAX_NATIVE 64
#define CA_MAX_RULES 32

NSString * const kCarrierAliasCarrier = @"carrier";
NSString * const kCarrierAliasShown = @"shown";
static NSString *const kCASeenKey = @"CarrierAliasSeen";

// Extra keys in the dictionaries we install.
#define CA_KEY_OURS     "CyanideAlias"      // a rule of the user's
#define CA_KEY_ORIGINAL "CyanideOriginal"   // a bundle rule: its own shown name

// The setter's own IMP, kept across Cyanide launches. Only valid in the same
// SpringBoard (pid) of the same boot.
static NSString *const kCAStateKey = @"CyanideCarrierAliasState";

typedef struct {
    uint64_t provider;
    uint64_t queue;                 // the provider's serial internal queue
    uint64_t context[CA_SLOTS];     // STTelephonySubscriptionContext per slot
    uint64_t setter;                // Method of -setStatusBarImages:
    uint64_t noopImp;
} CATarget;

#pragma mark - User rules

static NSString *ca_trimmed(id value)
{
    if (![value isKindOfClass:NSString.class]) return @"";
    return [value stringByTrimmingCharactersInSet:NSCharacterSet.whitespaceAndNewlineCharacterSet];
}

BOOL carrieralias_same_carrier(NSString *a, NSString *b)
{
    return carrier_alias_same_name(ca_trimmed(a).UTF8String, ca_trimmed(b).UTF8String);
}

NSArray<NSDictionary<NSString *, NSString *> *> *carrieralias_clean_rules(NSArray *rules)
{
    NSMutableArray<NSDictionary<NSString *, NSString *> *> *out = [NSMutableArray array];
    if (![rules isKindOfClass:NSArray.class]) return out;
    for (NSDictionary *rule in rules) {
        if (![rule isKindOfClass:NSDictionary.class]) continue;
        NSString *carrier = ca_trimmed(rule[kCarrierAliasCarrier]);
        NSString *shown = ca_trimmed(rule[kCarrierAliasShown]);
        if (!carrier.length || !shown.length ||
            strlen(carrier.UTF8String) >= CARRIER_ALIAS_NAME_MAX ||
            strlen(shown.UTF8String) >= CARRIER_ALIAS_NAME_MAX) continue;
        NSDictionary *clean = @{ kCarrierAliasCarrier: carrier, kCarrierAliasShown: shown };
        NSUInteger same = [out indexOfObjectPassingTest:^BOOL(NSDictionary *r, NSUInteger i, BOOL *stop) {
            return carrieralias_same_carrier(r[kCarrierAliasCarrier], carrier);
        }];
        if (same != NSNotFound) out[same] = clean;
        else if (out.count < CA_MAX_RULES) [out addObject:clean];
    }
    return out;
}

NSArray<NSString *> *carrieralias_seen_carriers(void)
{
    return [NSUserDefaults.standardUserDefaults stringArrayForKey:kCASeenKey] ?: @[];
}

#pragma mark - Saved state

static NSString *ca_boot_session(void)
{
    char buf[64] = {0};
    size_t size = sizeof(buf) - 1;
    if (sysctlbyname("kern.bootsessionuuid", buf, &size, NULL, 0) != 0 || buf[0] == 0) return @"";
    return [NSString stringWithUTF8String:buf] ?: @"";
}

static uint64_t ca_springboard_pid(void)
{
    return r_dlsym_call(R_TIMEOUT, "getpid", 0, 0, 0, 0, 0, 0, 0, 0);
}

static void ca_save_original_imp(uint64_t pid, uint64_t imp)
{
    [NSUserDefaults.standardUserDefaults setObject:@{
        @"session": ca_boot_session(), @"pid": @(pid), @"imp": @(imp),
    } forKey:kCAStateKey];
}

static uint64_t ca_saved_original_imp(uint64_t pid)
{
    NSDictionary *saved = [NSUserDefaults.standardUserDefaults dictionaryForKey:kCAStateKey];
    if (!saved || ![saved[@"session"] isEqual:ca_boot_session()] ||
        [saved[@"pid"] unsignedLongLongValue] != pid) return 0;
    return [saved[@"imp"] unsignedLongLongValue];
}

static void ca_clear_saved_state(void)
{
    [NSUserDefaults.standardUserDefaults removeObjectForKey:kCAStateKey];
}

bool carrieralias_has_state(void)
{
    // The pid is checked in the session; here a reboot is enough to rule it out.
    NSDictionary *saved = [NSUserDefaults.standardUserDefaults dictionaryForKey:kCAStateKey];
    return saved && [saved[@"session"] isEqual:ca_boot_session()];
}

#pragma mark - Remote lookups

static uint64_t ca_method(uint64_t cls, const char *selName)
{
    uint64_t sel = r_sel(selName);
    if (!r_is_objc_ptr(cls) || !sel) return 0;
    return r_dlsym_call(R_TIMEOUT, "class_getInstanceMethod", cls, sel, 0, 0, 0, 0, 0, 0);
}

static uint64_t ca_method_imp(uint64_t method)
{
    return method ? r_dlsym_call(R_TIMEOUT, "method_getImplementation", method, 0, 0, 0, 0, 0, 0, 0) : 0;
}

static bool ca_find_target(CATarget *t)
{
    memset(t, 0, sizeof(*t));
    uint64_t managerCls = r_class("SBTelephonyManager");
    if (!r_is_objc_ptr(managerCls) || !r_responds(managerCls, "sharedTelephonyManager")) return false;
    uint64_t manager = r_msg2_main(managerCls, "sharedTelephonyManager", 0, 0, 0, 0);
    if (!r_is_objc_ptr(manager) || !r_responds(manager, "telephonyStateProvider")) return false;
    t->provider = r_msg2_main(manager, "telephonyStateProvider", 0, 0, 0, 0);
    if (!r_is_objc_ptr(t->provider) || !r_responds(t->provider, "operatorNameChanged:name:") ||
        !r_responds(t->provider, "operatorBundleChange:")) return false;

    t->queue = r_ivar_value(t->provider, "_internalQueue");
    t->context[0] = r_ivar_value(t->provider, "_slot1SubscriptionContext");
    t->context[1] = r_ivar_value(t->provider, "_slot2SubscriptionContext");
    if (!r_is_objc_ptr(t->queue)) return false;
    bool any = false;
    for (int i = 0; i < CA_SLOTS; i++) {
        if (!r_is_objc_ptr(t->context[i])) { t->context[i] = 0; continue; }
        if (!r_responds(t->context[i], "statusBarImages") ||
            !r_responds(t->context[i], "setStatusBarImages:") ||
            !r_responds(t->context[i], "cachedCTOperatorName")) return false;
        any = true;
    }
    if (!any) return false;

    t->setter = ca_method(r_class("STTelephonySubscriptionContext"), "setStatusBarImages:");
    // -[NSObject isProxy] returns NO and touches nothing, so it does as a
    // setter that ignores its value.
    t->noopImp = ca_method_imp(ca_method(r_class("NSObject"), "isProxy"));
    return t->setter && t->noopImp;
}

#pragma mark - Work on the provider's queue

// Runs [target sel:arg] on the provider's own queue, where it reads and writes
// its contexts, and waits for it. The wait is limited: SpringBoard is held while
// we wait, so a busy provider must not hang it.
static bool ca_run_on_queue(uint64_t opQueue, uint64_t target, const char *selName, uint64_t arg)
{
    uint64_t alloc = r_msg2(r_class("NSInvocationOperation"), "alloc", 0, 0, 0, 0);
    uint64_t sel = r_sel(selName);
    if (!r_is_objc_ptr(alloc) || !sel) return false;
    uint64_t op = r_msg2(alloc, "initWithTarget:selector:object:", target, sel, arg, 0);
    if (!r_last_call_ok() || !r_is_objc_ptr(op)) return false;
    r_msg2(opQueue, "addOperation:", op, 0, 0, 0);
    bool ok = r_last_call_ok();
    if (ok) {
        bool finished = false;
        for (int i = 0; i < 60 && ok && !finished; i++) {
            uint64_t left = r_msg2(opQueue, "operationCount", 0, 0, 0, 0);
            ok = r_last_call_ok();
            finished = ok && left == 0;
            if (ok && !finished) usleep(50000);
        }
        if (!finished) printf("[CARRIER] the carrier name provider is busy; gave up waiting\n");
        ok = finished;
    }
    r_release(op);
    return ok;
}

static uint64_t ca_op_queue_retained(uint64_t dispatchQueue)
{
    uint64_t alloc = r_msg2(r_class("NSOperationQueue"), "alloc", 0, 0, 0, 0);
    uint64_t q = r_is_objc_ptr(alloc) ? r_msg2(alloc, "init", 0, 0, 0, 0) : 0;
    if (!r_is_objc_ptr(q)) return 0;
    r_msg2(q, "setUnderlyingQueue:", dispatchQueue, 0, 0, 0);
    if (!r_last_call_ok()) { r_release(q); return 0; }
    return q;
}

static bool ca_set_images(const CATarget *t, uint64_t images)
{
    uint64_t q = ca_op_queue_retained(t->queue);
    if (!q) return false;
    bool ok = true;
    for (int i = 0; i < CA_SLOTS && ok; i++) {
        if (t->context[i]) ok = ca_run_on_queue(q, t->context[i], "setStatusBarImages:", images);
    }
    r_release(q);
    return ok;
}

// Hands the provider the name it already has for a slot, so it is matched
// against the current rules. With reloadBundle it also reads the bundle's own
// list again. Both are the provider's CoreTelephony delegate callbacks; they
// only update SpringBoard's copy.
static void ca_refresh(const CATarget *t, bool reloadBundle)
{
    uint64_t cls = r_class("CTXPCServiceSubscriptionContext");
    if (!r_is_objc_ptr(cls) || !r_responds(cls, "contextWithSlot:")) return;
    for (int i = 0; i < CA_SLOTS; i++) {
        if (!t->context[i]) continue;
        uint64_t slot = r_msg2(cls, "contextWithSlot:", (uint64_t)i + 1, 0, 0, 0);
        if (!r_is_objc_ptr(slot)) continue;
        uint64_t name = r_msg2(t->context[i], "cachedCTOperatorName", 0, 0, 0, 0);
        if (r_is_objc_ptr(name)) r_msg2(t->provider, "operatorNameChanged:name:", slot, name, 0, 0);
        if (reloadBundle) r_msg2(t->provider, "operatorBundleChange:", slot, 0, 0, 0);
    }
}

#pragma mark - Rules

static bool ca_dict_string(uint64_t dict, const char *key, char *out, size_t size)
{
    uint64_t k = r_nsstr_retained(key);
    uint64_t v = r_is_objc_ptr(k) ? r_msg2(dict, "objectForKey:", k, 0, 0, 0) : 0;
    bool ok = r_is_objc_ptr(v) && r_read_nsstring(v, out, size);
    if (r_is_objc_ptr(k)) r_release(k);
    return ok;
}

static bool ca_add_rule(uint64_t rules, const char *carrier, const char *shown, bool prefix,
                        const char *markKey, const char *markValue)
{
    uint64_t dict = r_msg2(r_class("NSMutableDictionary"), "dictionary", 0, 0, 0, 0);
    if (!r_is_objc_ptr(dict)) return false;
    const char *pairs[][2] = {
        { "CarrierName", carrier },
        { "StatusBarCarrierName", shown },
        { "AllowPrefixMatching", prefix ? "1" : "0" },   // read with -boolValue
        { markKey, markValue },
    };
    bool ok = true;
    for (size_t i = 0; i < sizeof(pairs) / sizeof(pairs[0]) && ok; i++) {
        uint64_t k = r_nsstr_retained(pairs[i][0]);
        uint64_t v = r_nsstr_retained(pairs[i][1]);
        ok = r_is_objc_ptr(k) && r_is_objc_ptr(v);
        if (ok) { r_msg2(dict, "setObject:forKey:", v, k, 0, 0); ok = r_last_call_ok(); }
        if (r_is_objc_ptr(k)) r_release(k);
        if (r_is_objc_ptr(v)) r_release(v);
    }
    if (ok) { r_msg2(rules, "addObject:", dict, 0, 0, 0); ok = r_last_call_ok(); }
    return ok;
}

// Collects the bundles' own rules of both slots, without anything of ours from
// an earlier apply. False when they can't share one list.
static bool ca_read_native(const CATarget *t, const CarrierAliasRule *user, size_t userCount,
                           CarrierAliasNativeRule *native, size_t *count)
{
    *count = 0;
    for (int s = 0; s < CA_SLOTS; s++) {
        uint64_t images = t->context[s] ? r_msg2(t->context[s], "statusBarImages", 0, 0, 0, 0) : 0;
        if (!r_is_objc_ptr(images)) continue;
        uint64_t n = r_msg2(images, "count", 0, 0, 0, 0);
        if (!r_last_call_ok()) return false;
        for (uint64_t i = 0; i < n; i++) {
            uint64_t dict = r_msg2(images, "objectAtIndex:", i, 0, 0, 0);
            if (!r_is_objc_ptr(dict)) continue;
            char mark[8] = {0};
            if (ca_dict_string(dict, CA_KEY_OURS, mark, sizeof(mark))) continue;
            CarrierAliasNativeRule rule = {0};
            if (!ca_dict_string(dict, "CarrierName", rule.carrier, sizeof(rule.carrier))) continue;
            if (!ca_dict_string(dict, CA_KEY_ORIGINAL, rule.original, sizeof(rule.original)) &&
                !ca_dict_string(dict, "StatusBarCarrierName", rule.original, sizeof(rule.original))) continue;
            uint64_t k = r_nsstr_retained("AllowPrefixMatching");
            uint64_t v = r_is_objc_ptr(k) ? r_msg2(dict, "objectForKey:", k, 0, 0, 0) : 0;
            rule.prefix = r_is_objc_ptr(v) && (r_msg2(v, "boolValue", 0, 0, 0, 0) & 0xff);
            if (r_is_objc_ptr(k)) r_release(k);
            switch (carrier_alias_merge_native(user, userCount, native, count, CA_MAX_NATIVE, &rule)) {
                case CARRIER_ALIAS_MERGE_OK: break;
                case CARRIER_ALIAS_MERGE_FULL:
                    printf("[CARRIER] too many bundle rules\n");
                    return false;
                case CARRIER_ALIAS_MERGE_CONFLICT:
                    // Both lines report the same network name and only their
                    // bundles tell them apart. One shared list could mix them up.
                    log_user("[CARRIER] Both lines report the same carrier name (%s), so they can't be told apart safely. Nothing changed.\n",
                             rule.carrier);
                    return false;
            }
        }
    }
    return true;
}

// The bundles' rules, then the user's (the last match wins). Retained, or 0.
static uint64_t ca_build_rules_retained(const CATarget *t, const CarrierAliasNativeRule *native, size_t count,
                                        const CarrierAliasRule *user, size_t userCount)
{
    uint64_t rules = r_msg2(r_class("NSMutableArray"), "alloc", 0, 0, 0, 0);
    rules = r_is_objc_ptr(rules) ? r_msg2(rules, "init", 0, 0, 0, 0) : 0;
    if (!r_is_objc_ptr(rules)) return 0;
    bool ok = true;
    for (size_t i = 0; i < count && ok; i++) {
        ok = ca_add_rule(rules, native[i].carrier, native[i].shown, native[i].prefix,
                         CA_KEY_ORIGINAL, native[i].original);
    }
    for (size_t i = 0; i < userCount && ok; i++) {
        ok = ca_add_rule(rules, user[i].carrier, user[i].shown, false, CA_KEY_OURS, "1");
    }
    // A line whose real name has a line break needs a rule with that exact name.
    size_t extra = 0;
    for (int s = 0; s < CA_SLOTS && ok; s++) {
        char raw[CARRIER_ALIAS_NAME_MAX] = {0};
        uint64_t name = t->context[s] ? r_msg2(t->context[s], "cachedCTOperatorName", 0, 0, 0, 0) : 0;
        if (!r_is_objc_ptr(name) || !r_read_nsstring(name, raw, sizeof(raw))) continue;
        if (carrier_alias_find(user, userCount, raw)) continue;
        const CarrierAliasRule *rule = carrier_alias_find_loose(user, userCount, raw);
        if (!rule) continue;
        ok = ca_add_rule(rules, raw, rule->shown, false, CA_KEY_OURS, "1");
        extra++;
    }
    if (!ok) { r_release(rules); return 0; }
    printf("[CARRIER] %zu bundle rule(s) + %zu alias(es), %zu with a line break\n", count, userCount, extra);
    return rules;
}

// Remembers each line's real name, as stock iOS shows it, for the editor.
static NSArray<NSString *> *ca_remember_seen(const CATarget *t)
{
    CarrierAliasNativeRule native[CA_MAX_NATIVE];
    size_t count = 0;
    if (!ca_read_native(t, NULL, 0, native, &count)) return @[];
    NSMutableArray<NSString *> *names = [NSMutableArray array];
    for (int s = 0; s < CA_SLOTS; s++) {
        char raw[CARRIER_ALIAS_NAME_MAX] = {0};
        uint64_t name = t->context[s] ? r_msg2(t->context[s], "cachedCTOperatorName", 0, 0, 0, 0) : 0;
        if (!r_is_objc_ptr(name) || !r_read_nsstring(name, raw, sizeof(raw))) continue;
        const char *stock = raw;
        for (size_t i = 0; i < count; i++) {
            if (carrier_alias_same_name(native[i].carrier, raw)) stock = native[i].original;
        }
        NSString *seen = ca_trimmed([NSString stringWithUTF8String:stock]);
        if (seen.length && ![names containsObject:seen]) [names addObject:seen];
    }
    if (names.count) [NSUserDefaults.standardUserDefaults setObject:names forKey:kCASeenKey];
    return names;
}

static void ca_log_names(const CATarget *t, const char *when)
{
    for (int i = 0; i < CA_SLOTS; i++) {
        if (!t->context[i]) continue;
        char raw[128] = {0}, shown[128] = {0};
        uint64_t name = r_msg2(t->context[i], "cachedCTOperatorName", 0, 0, 0, 0);
        uint64_t info = r_msg2(t->context[i], "subscriptionInfo", 0, 0, 0, 0);
        uint64_t op = r_is_objc_ptr(info) ? r_msg2(info, "operatorName", 0, 0, 0, 0) : 0;
        if (r_is_objc_ptr(name)) r_read_nsstring(name, raw, sizeof(raw));
        if (r_is_objc_ptr(op)) r_read_nsstring(op, shown, sizeof(shown));
        log_user("[CARRIER] %s: \"%s\" is shown as \"%s\"\n", when, raw, shown);
    }
}

#pragma mark - Apply / stop

// Puts the real setter back if ours is in place. False if it can't be.
static bool ca_unfreeze_setter(const CATarget *t, uint64_t pid)
{
    uint64_t current = ca_method_imp(t->setter);
    if (!current) return false;
    if (current != t->noopImp) return true;
    uint64_t original = ca_saved_original_imp(pid);
    if (!original) return false;
    r_dlsym_call(R_TIMEOUT, "method_setImplementation", t->setter, original, 0, 0, 0, 0, 0, 0);
    return r_last_call_ok();
}

bool carrieralias_apply_in_session(NSArray *ruleList)
{
    CarrierAliasRule user[CA_MAX_RULES];
    size_t userCount = 0;
    for (NSDictionary<NSString *, NSString *> *rule in carrieralias_clean_rules(ruleList)) {
        strlcpy(user[userCount].carrier, rule[kCarrierAliasCarrier].UTF8String, CARRIER_ALIAS_NAME_MAX);
        strlcpy(user[userCount].shown, rule[kCarrierAliasShown].UTF8String, CARRIER_ALIAS_NAME_MAX);
        userCount++;
    }

    CATarget t;
    uint64_t pid = ca_springboard_pid();
    if (!pid || !ca_find_target(&t)) {
        log_user("[CARRIER] SpringBoard's carrier names could not be found on this iOS build. Nothing changed.\n");
        return false;
    }
    NSArray<NSString *> *seen = ca_remember_seen(&t);
    if (userCount == 0) {
        log_user("[CARRIER] No names set yet. Your carriers: %s. Rename them in Carrier Alias's settings.\n",
                 seen.count ? [seen componentsJoinedByString:@", "].UTF8String : "none found");
        return carrieralias_has_state() ? carrieralias_stop_in_session() : true;
    }
    // Read first: a refusal must leave an earlier apply as it is.
    CarrierAliasNativeRule native[CA_MAX_NATIVE];
    size_t nativeCount = 0;
    if (!ca_read_native(&t, user, userCount, native, &nativeCount)) return false;
    if (!ca_unfreeze_setter(&t, pid)) {
        log_user("[CARRIER] An earlier apply can't be updated. Respring, then run again.\n");
        return false;
    }

    uint64_t rules = ca_build_rules_retained(&t, native, nativeCount, user, userCount);
    if (!rules) return false;
    bool ok = ca_set_images(&t, rules);
    r_release(rules);   // the contexts keep their own copies
    if (!ok) {
        printf("[CARRIER] installing the rules was not confirmed\n");
        return false;
    }

    // Save the IMP before the swap: a lost reply must not strand the setter.
    uint64_t original = ca_method_imp(t.setter);
    if (!original || original == t.noopImp) return false;
    ca_save_original_imp(pid, original);
    r_dlsym_call(R_TIMEOUT, "method_setImplementation", t.setter, t.noopImp, 0, 0, 0, 0, 0, 0);
    ok = ca_method_imp(t.setter) == t.noopImp;
    if (!ok) printf("[CARRIER] the rules are in, but won't survive an eSIM change\n");

    ca_refresh(&t, false);
    usleep(300000);   // the provider updates on its own queue
    ca_log_names(&t, "Now");
    return ok;
}

bool carrieralias_stop_in_session(void)
{
    uint64_t pid = ca_springboard_pid();
    CATarget t;
    if (!pid || !ca_find_target(&t)) return false;
    if (ca_method_imp(t.setter) != t.noopImp && !ca_saved_original_imp(pid)) {
        ca_clear_saved_state();   // another SpringBoard: nothing of ours in it
        return true;
    }
    if (!ca_unfreeze_setter(&t, pid)) {
        log_user("[CARRIER] The real carrier names couldn't be restored; a respring brings them back.\n");
        return false;
    }
    // Empty first: a bundle without a list of its own never overwrites ours.
    if (!ca_set_images(&t, 0)) return false;
    ca_refresh(&t, true);
    ca_clear_saved_state();
    usleep(300000);
    ca_log_names(&t, "Restored");
    return true;
}

void carrieralias_forget_remote_state(void)
{
    // Nothing is cached in Cyanide; the saved state checks pid and boot.
}
