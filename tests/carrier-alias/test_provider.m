// Runs the real tweak code against fake_provider.m on the Mac, or against
// Apple's own STTelephonyStateProvider in the iOS Simulator. RemoteCall is
// replaced by direct calls in this process, so "SpringBoard" here is the test
// itself.  Run with ./run.sh [--simulator]
#import <Foundation/Foundation.h>
#import <objc/runtime.h>
#import <objc/message.h>
#import <dlfcn.h>
#import <stdarg.h>
#import <unistd.h>
#import "../../Cyanide/tweaks/carrier_alias.h"

#pragma mark - In-process RemoteCall

typedef uint64_t (*Fn8)(uint64_t, uint64_t, uint64_t, uint64_t, uint64_t, uint64_t, uint64_t, uint64_t);
uint64_t r_dlsym_call(int timeout, const char *fn, uint64_t a, uint64_t b, uint64_t c, uint64_t d,
                      uint64_t e, uint64_t f, uint64_t g, uint64_t h)
{
    Fn8 p = (Fn8)dlsym(RTLD_DEFAULT, fn);
    assert(p);
    return p(a, b, c, d, e, f, g, h);
}
bool r_is_objc_ptr(uint64_t p) { return p >= 0x100000000ULL; }
bool r_last_call_ok(void) { return true; }
uint64_t r_sel(const char *n) { return (uint64_t)sel_registerName(n); }
uint64_t r_class(const char *n) { return (uint64_t)(__bridge void *)objc_getClass(n); }
uint64_t r_msg2(uint64_t o, const char *s, uint64_t a, uint64_t b, uint64_t c, uint64_t d)
{
    if (!o) return 0;
    return ((uint64_t (*)(uint64_t, SEL, uint64_t, uint64_t, uint64_t, uint64_t))objc_msgSend)(o, sel_registerName(s), a, b, c, d);
}
uint64_t r_msg2_main(uint64_t o, const char *s, uint64_t a, uint64_t b, uint64_t c, uint64_t d) { return r_msg2(o, s, a, b, c, d); }
bool r_responds(uint64_t o, const char *s) { return r_msg2(o, "respondsToSelector:", r_sel(s), 0, 0, 0) & 0xff; }
void r_release(uint64_t o) { r_msg2(o, "release", 0, 0, 0, 0); }
uint64_t r_nsstr_retained(const char *s) { return (uint64_t)CFBridgingRetain([[NSString alloc] initWithUTF8String:s]); }
bool r_read_nsstring(uint64_t s, char *out, size_t n) { return [(__bridge NSString *)(void *)s getCString:out maxLength:n encoding:NSUTF8StringEncoding] && out[0]; }
uint64_t r_ivar_value(uint64_t o, const char *n)
{
    Ivar iv = class_getInstanceVariable(object_getClass((__bridge id)(void *)o), n);
    return iv ? *(uint64_t *)(o + ivar_getOffset(iv)) : 0;
}
void log_user(const char *fmt, ...) { va_list ap; va_start(ap, fmt); vprintf(fmt, ap); va_end(ap); }
void log_write(const char *fmt, ...) { }

#pragma mark - SpringBoard stand-in

@interface NSObject (Provider)
- (void)operatorNameChanged:(id)ctx name:(NSString *)name;
- (void)setStatusBarImages:(NSArray *)images;
- (id)subscriptionInfoForSlot:(long long)slot;
- (NSString *)operatorName;
+ (id)contextWithSlot:(long long)slot;
@end

static id gProvider;
@interface SBTelephonyManager : NSObject @end
@implementation SBTelephonyManager
+ (id)sharedTelephonyManager { static id m; if (!m) m = [self new]; return m; }
- (id)telephonyStateProvider { return gProvider; }
@end

static id context(int slot)
{
    return (__bridge id)(void *)r_ivar_value((uint64_t)(__bridge void *)gProvider,
                                            slot == 1 ? "_slot1SubscriptionContext" : "_slot2SubscriptionContext");
}
static void drain(void)
{
    dispatch_queue_t q = (__bridge dispatch_queue_t)(void *)r_ivar_value((uint64_t)(__bridge void *)gProvider, "_internalQueue");
    dispatch_sync(q, ^{});
}
static void name(int slot, NSString *n)
{
    [gProvider operatorNameChanged:[objc_getClass("CTXPCServiceSubscriptionContext") contextWithSlot:slot] name:n];
    drain();
}
// What -operatorBundleChange: does with a new carrier's list.
static void bundle(int slot, NSArray *images)
{
    dispatch_queue_t q = (__bridge dispatch_queue_t)(void *)r_ivar_value((uint64_t)(__bridge void *)gProvider, "_internalQueue");
    dispatch_sync(q, ^{ [context(slot) setStatusBarImages:images]; });
}
static int gFailures;
static void expect(const char *what, NSString *one, NSString *two)
{
    drain();
    NSString *a = [[gProvider subscriptionInfoForSlot:1] operatorName], *b = [[gProvider subscriptionInfoForSlot:2] operatorName];
    bool ok = [a isEqual:one] && [b isEqual:two];
    printf("%s %s: slot1=%s slot2=%s\n", ok ? "PASS" : "FAIL", what, a.UTF8String, b.UTF8String);
    if (!ok) gFailures++;
}

static void check(const char *what, bool ok)
{
    printf("%s %s\n", ok ? "PASS" : "FAIL", what);
    if (!ok) gFailures++;
}
static NSDictionary *rule(NSString *carrier, NSString *shown)
{
    return @{ kCarrierAliasCarrier: carrier, kCarrierAliasShown: shown };
}

int main(void)
{
    @autoreleasepool {
        setvbuf(stdout, NULL, _IONBF, 0);
        dlopen("/System/Library/Frameworks/CoreTelephony.framework/CoreTelephony", RTLD_NOW);
        dlopen("/System/Library/PrivateFrameworks/SystemStatusServer.framework/SystemStatusServer", RTLD_NOW);
        gProvider = [objc_getClass("STTelephonyStateProvider") new];
        assert(gProvider && context(1) && context(2));
        for (NSString *key in @[@"CyanideCarrierAliasState", @"CarrierAliasSeen"])
            [NSUserDefaults.standardUserDefaults removeObjectForKey:key];
        usleep(500000);
        NSArray *pair = @[rule(@"Carrier One", @"Alpha"), rule(@"Carrier Two", @"Beta")];

        // Cleaning
        NSArray *cleaned = carrieralias_clean_rules(@[rule(@" A ", @" one "), rule(@"a", @"two"), rule(@"B", @"  "),
                                                      rule(@"", @"x"), @{}, @"junk",
                                                      rule(@"C", [@"" stringByPaddingToLength:200 withString:@"x" startingAtIndex:0])]);
        check("clean rules", [cleaned isEqual:@[rule(@"a", @"two")]]);
        check("clean rules, not a list", carrieralias_clean_rules((id)@"junk").count == 0);

        // No rules: only look the names up
        name(1, @"Carrier One"); name(2, @"Carrier Two ");
        check("no rules", carrieralias_apply_in_session(@[]) && !carrieralias_has_state());
        expect("no rules change nothing", @"Carrier One", @"Carrier Two ");
        check("carriers found", [carrieralias_seen_carriers() isEqual:(@[@"Carrier One", @"Carrier Two"])]);

        check("apply", carrieralias_apply_in_session(pair));
        expect("applied", @"Alpha", @"Beta");
        bundle(1, @[]); bundle(2, @[]);   // eSIMs swap: each slot gets the other bundle's list
        name(1, @"Carrier Two"); name(2, @"Carrier One");
        expect("swapped", @"Beta", @"Alpha");
        name(1, @"CARRIER ONE"); name(2, @"carrier two");
        expect("swapped back, other case", @"Alpha", @"Beta");
        name(1, @"Carrier Three");
        expect("unlisted carrier", @"Carrier Three", @"Beta");
        name(1, @"Carrier One"); name(2, @"Carrier Two");

        // Editing the list
        check("edit", carrieralias_apply_in_session(@[rule(@"Carrier One", @"🚀 Müller"), rule(@"Carrier Two", @"Beta")]));
        expect("edited name", @"🚀 Müller", @"Beta");
        check("real names still offered", [carrieralias_seen_carriers() isEqual:(@[@"Carrier One", @"Carrier Two"])]);
        check("remove one", carrieralias_apply_in_session(@[rule(@"Carrier Two", @"Beta")]));
        expect("removed rule is gone", @"Carrier One", @"Beta");
        check("exchange two names", carrieralias_apply_in_session(@[rule(@"Carrier One", @"Carrier Two"), rule(@"Carrier Two", @"Carrier One")]));
        expect("exchanged", @"Carrier Two", @"Carrier One");
        check("remove all", carrieralias_apply_in_session(@[]) && !carrieralias_has_state());
        expect("all rules removed", @"Carrier One", @"Carrier Two");

        check("stop", carrieralias_apply_in_session(pair) && carrieralias_stop_in_session() && !carrieralias_has_state());
        usleep(500000);
        expect("restored", @"Carrier One", @"Carrier Two");
        name(1, @"Alpha");
        expect("real Alpha when off", @"Alpha", @"Carrier Two");

        // Renames from the carrier bundles themselves
        bundle(1, @[@{@"CarrierName": @"NetA", @"StatusBarCarrierName": @"Carrier One"}]);
        bundle(2, @[@{@"CarrierName": @"NetB", @"StatusBarCarrierName": @"Brand B", @"AllowPrefixMatching": @YES}]);
        name(1, @"NetA"); name(2, @"NetB 5G");
        expect("bundle renames", @"Carrier One", @"Brand B");
        carrieralias_apply_in_session(pair);
        expect("bundle rename to a renamed carrier", @"Alpha", @"Brand B");
        carrieralias_apply_in_session(@[rule(@"Carrier One", @"Other")]);
        expect("bundle rename follows an edit", @"Other", @"Brand B");
        check("bundle's name offered", [carrieralias_seen_carriers().firstObject isEqual:@"Carrier One"]);
        carrieralias_apply_in_session(@[rule(@"Carrier One", @"Brand B"), rule(@"Brand B", @"Carrier One")]);
        expect("bundle renames exchanged", @"Brand B", @"Carrier One");
        bundle(1, @[]); bundle(2, @[]);
        name(1, @"NetB 5G"); name(2, @"NetA");
        expect("bundle renames after eSIM swap", @"Carrier One", @"Brand B");
        carrieralias_stop_in_session();

        // Issue 289: a carrier name that ends with a line break
        bundle(1, @[]); bundle(2, @[]);
        name(1, @"Mobile Vikings\n"); name(2, @"Mobile Vikings 5G");
        NSArray *vikings = @[rule(@"Mobile Vikings\n", @"123"), rule(@"Carrier Two", @"Beta")];
        check("line break", carrieralias_apply_in_session(vikings));
        expect("line break renamed, longer name kept", @"123", @"Mobile Vikings 5G");
        check("line break not offered", [carrieralias_seen_carriers().firstObject isEqual:@"Mobile Vikings"]);
        name(1, @"Carrier Two"); name(2, @"Mobile Vikings\n");
        expect("line break after eSIM swap", @"Beta", @"123");
        name(1, @"Mobile Vikings");
        expect("same carrier without line break", @"123", @"123");
        name(1, @"Mobile Vikings\n");
        check("line break edited", carrieralias_apply_in_session(@[rule(@"Mobile Vikings", @"456")]));
        expect("line break follows an edit", @"456", @"456");
        carrieralias_stop_in_session();
        expect("line break restored", @"Mobile Vikings\n", @"Mobile Vikings\n");
        bundle(1, @[@{@"CarrierName": @"NetA", @"StatusBarCarrierName": @"Mobile Vikings\n"}]);
        name(1, @"NetA"); name(2, @"Carrier Two");
        carrieralias_apply_in_session(vikings);
        expect("bundle rename with a line break", @"123", @"Beta");
        carrieralias_stop_in_session();

        // Same reported name, two brands: must refuse, not guess.
        bundle(1, @[@{@"CarrierName": @"Net", @"StatusBarCarrierName": @"Carrier One"}]);
        bundle(2, @[@{@"CarrierName": @"Net", @"StatusBarCarrierName": @"Carrier Two"}]);
        name(1, @"Net"); name(2, @"Net");
        check("ambiguous names refused", !carrieralias_apply_in_session(pair));
        expect("ambiguous names unchanged", @"Carrier One", @"Carrier Two");

        printf("%s\n", gFailures ? "carrier alias provider: FAILED" : "carrier alias provider: all tests passed");
    }
    return gFailures ? 1 : 0;
}
