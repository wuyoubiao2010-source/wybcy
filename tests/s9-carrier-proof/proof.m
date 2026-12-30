// Checks the write plan for the iPhone 16 family, and runs its store check
// against a simulated HOST_VM_INFO64 cache.
#define host_statistics64 fake_host_statistics64
#import "krw.m"
#import "target.m"

int krw_kernel_layout_validate(const KRWKernelLayout *l, char *e, size_t n) { return 0; }

@implementation KRWTransport // never loads anything here
@end

static uint8_t gCache[0x1a0];
static BOOL gLands;
static int gRefreshes;        // this many stores are lost to a refresh
static int gStores;
static const uint64_t kRelay = 0xfffffff00b842030ULL;

static void Refresh(void) { for (size_t i = 0; i < sizeof(gCache); i += 8) { uint64_t v = 0x1000 + i; memcpy(gCache + i, &v, 8); } }

kern_return_t fake_host_statistics64(host_t h, host_flavor_t f, host_info64_t out, mach_msg_type_number_t *count) {
    memcpy(out, gCache, *count * sizeof(uint32_t));
    return KERN_SUCCESS;
}

@implementation KRWContext (Test)
- (void)useTarget:(const KRWTarget *)p slide:(uint64_t)slide {
    _target = *p; self.slide = slide; self.ready = YES;
}
@end

@interface FakeS9 : KRWContext { @public BOOL outside; } @end
@implementation FakeS9
- (void)emit:(NSString *)line {}
- (BOOL)zero64AtAddress:(uint64_t)a error:(NSError **)e { abort(); } // needs proven stores
- (BOOL)write64MaxAtAddress:(uint64_t)a value:(uint64_t)v error:(NSError **)e {
    gStores++;
    if (a < kRelay || a + 8 > kRelay + sizeof(gCache)) { outside = YES; return YES; }
    if (gLands) memcpy(gCache + (a - kRelay), &v, 8);
    if (gRefreshes > 0) { --gRefreshes; Refresh(); }
    return YES;
}
@end

static KRWTarget Plan(uint32_t subtype, BOOL redirect) {
    KRWKernelLayout l = {0};
    l.aneGeneration = subtype <= 6 ? KRWANEGenerationH11 : KRWANEGenerationH16;
    l.staticKernelBase = 0xfffffff007004000ULL;
    l.readPostObjectLinkOffset = redirect ? 0x18 : 0;
    l.readSinkLowPlane = redirect ? 237 : 235;
    l.writeLowPlane = redirect ? 93 : 91;
    l.hostVMInfo64DataBase = kRelay; l.hostVMInfo64Size = sizeof(gCache);
    KRWTarget t = {0}; NSString *why = nil;
    if (!KRWTargetConfigure(&l, subtype, &t, &why)) printf("no plan: %s\n", why.UTF8String);
    return t;
}

static int Say(BOOL ok, const char *name) { printf("%s %s\n", ok ? "ok  " : "FAIL", name); return !ok; }

static int Check(const char *name, BOOL lands, int refreshes, BOOL expected, int stores) {
    KRWTarget p = Plan(9, NO);
    gLands = lands; gRefreshes = refreshes; gStores = 0; Refresh();
    FakeS9 *k = class_createInstance([FakeS9 class], 0);
    [k useTarget:&p slide:0];
    NSError *error = nil;
    BOOL ok = [k proveS9StoreWithError:&error];
    return Say(ok == expected && gStores == stores && !k->outside, name);
}

static BOOL Proves(KRWTarget p) {
    FakeS9 *k = class_createInstance([FakeS9 class], 0);
    [k useTarget:&p slide:0];
    return [k needsS9StoreProof];
}

int main(void) { @autoreleasepool {
    KRWTarget old = Plan(9, YES), new = Plan(9, NO), s10 = Plan(10, NO);
    int bad = 0;
    // The plan dr1408 ran on iPhone17,3 / 24B156.
    bad += Say(new.zeroMapCount == 2 && new.transientZeroWrite && new.exactCallerProcedureLowPlane == 163 &&
               !strcmp(new.zeroTemplate, "zero_h18_template") && !strcmp(new.readTemplate, "read_s9_template") &&
               new.writeLowPlane == 91, "iPhone 16 on 27.2.1: two-map zero with its own planes");
    bad += Say(old.zeroMapCount == 2 && old.transientZeroWrite && old.exactCallerProcedureLowPlane == 163 &&
               !strcmp(old.zeroTemplate, "zero_h18_template") && old.writeLowPlane == 93, "iPhone 16 on 27.0.1: unchanged");
    bad += Say(s10.zeroMapCount == 1 && !s10.transientZeroWrite && !strcmp(s10.zeroTemplate, "zero_template"),
               "iPhone 17 on 27.2.1: unchanged");
    bad += Say(Proves(new) && !Proves(old) && !Proves(s10), "only the iPhone 16 on 27.2.1 is checked first");
    bad += Check("the store lands", YES, 0, YES, 1);
    bad += Check("one store lost to a cache refresh", YES, 1, YES, 2);
    bad += Check("the store never lands: stop before the zero graph", NO, 0, NO, 4);
    return bad;
} }
