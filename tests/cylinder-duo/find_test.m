// Tests Cylinder's per-display home-screen discovery without needing a real
// Duo. The real cylinder.m is compiled into this file so the enumeration can
// be called directly; only RemoteCall and SpringBoard objects are stand-ins.
#import <Foundation/Foundation.h>
#import <UIKit/UIKit.h>
#import <CoreGraphics/CoreGraphics.h>
#import <objc/message.h>
#import <objc/runtime.h>
#import <dlfcn.h>
#include <stdio.h>
#include <string.h>
#include <stdlib.h>

#import "../../Cyanide/tweaks/cylinder.m"

#pragma mark - In-process RemoteCall

static int gFailures;
#define CHECK(ok, ...) do { if (!(ok)) { gFailures++; printf("FAIL: "); } else printf("ok:   "); printf(__VA_ARGS__); puts(""); } while (0)

uint64_t r_dlsym_call(int t, const char *fn, uint64_t a, uint64_t b, uint64_t c, uint64_t d, uint64_t e, uint64_t f, uint64_t g, uint64_t h)
{ (void)t; return ((uint64_t (*)(uint64_t, uint64_t, uint64_t, uint64_t, uint64_t, uint64_t, uint64_t, uint64_t))dlsym(RTLD_DEFAULT, fn))(a,b,c,d,e,f,g,h); }
bool r_is_objc_ptr(uint64_t p) { return p >= 0x100000000ULL; }
bool r_last_call_ok(void) { return true; }
bool r_last_main_ok(void) { return true; }
uint64_t r_sel(const char *n) { return (uint64_t)(void *)sel_registerName(n); }
uint64_t r_class(const char *n) { return (uint64_t)(__bridge void *)objc_getClass(n); }
uint64_t r_alloc_str(const char *s) { return (uint64_t)strdup(s); }
void r_free(uint64_t p) { free((void *)p); }
bool remote_write(uint64_t d, const void *s, uint64_t n) { memcpy((void *)d, s, n); return true; }
bool remote_write64(uint64_t d, uint64_t v) { return remote_write(d, &v, 8); }
bool remote_read(uint64_t s, void *d, uint64_t n) { memcpy(d, (void *)s, n); return true; }
uint64_t r_msg2(uint64_t o, const char *s, uint64_t a, uint64_t b, uint64_t c, uint64_t d)
{ return o ? ((uint64_t (*)(uint64_t, SEL, uint64_t, uint64_t, uint64_t, uint64_t))objc_msgSend)(o, sel_registerName(s), a, b, c, d) : 0; }
uint64_t r_msg2_main(uint64_t o, const char *s, uint64_t a, uint64_t b, uint64_t c, uint64_t d) { return r_msg2(o, s, a, b, c, d); }
bool r_msg2_main_struct_ret(uint64_t o, const char *s, void *out, size_t n, const void *a, size_t an, const void *b, size_t bn, const void *c, size_t cn, const void *d, size_t dn)
{
    (void)n; (void)a; (void)an; (void)b; (void)bn; (void)c; (void)cn; (void)d; (void)dn;
    id obj = (__bridge id)(void *)o; SEL sel = sel_registerName(s);
    NSInvocation *i = [NSInvocation invocationWithMethodSignature:[obj methodSignatureForSelector:sel]];
    i.target = obj; i.selector = sel; [i invoke]; [i getReturnValue:out];
    return true;
}
uint64_t r_msg2_main_retained(uint64_t o, const char *s) { uint64_t v = r_msg2(o, s, 0, 0, 0, 0); if (v) r_msg2(v, "retain", 0, 0, 0, 0); return v; }
bool r_responds(uint64_t o, const char *s) { return r_msg2(o, "respondsToSelector:", r_sel(s), 0, 0, 0) & 0xff; }
void r_release(uint64_t o) { r_msg2(o, "release", 0, 0, 0, 0); }
uint64_t r_nsstr_retained(const char *s) { return (uint64_t)CFBridgingRetain([[NSString alloc] initWithUTF8String:s]); }
void log_user(const char *fmt, ...) { va_list ap; va_start(ap, fmt); vprintf(fmt, ap); va_end(ap); }
void log_write(const char *msg) { (void)msg; }

NSArray<NSString *> *cyl_all_effects(void) { return @[@"Cube"]; }
NSString *cyl_effect_title(NSString *effect) { return effect; }
CylRecording *cyl_record(NSArray<NSString *> *effects, CylGeometry geometry,
                                NSArray<NSValue *> *icons, BOOL onIcons, NSString **error)
{ (void)effects; (void)geometry; (void)icons; (void)onIcons; (void)error; return nil; }

#pragma mark - SpringBoard and display stand-ins

@interface DummyLayer : NSObject @end
@implementation DummyLayer @end
@interface DummyScroll : NSObject
@property (nonatomic) DummyLayer *layer;
@end
@implementation DummyScroll
- (instancetype)init { if ((self = [super init])) _layer = [DummyLayer new]; return self; }
@end
@interface SBFolderView : NSObject
@property (nonatomic) DummyScroll *scrollView;
@property (nonatomic) NSArray *iconListViews;
@property (nonatomic) long long iconVisibilityHandling;
@end
@implementation SBFolderView @end
@interface Root : NSObject
@property (nonatomic) SBFolderView *folderView;
@end
@implementation Root @end
@interface Manager : NSObject
@property (nonatomic) Root *rootFolderController;
@end
@implementation Manager @end
@interface SBIconController : NSObject
@property (nonatomic) Manager *iconManager;
+ (instancetype)sharedInstance;
@end
@implementation SBIconController
+ (instancetype)sharedInstance { static id c; if (!c) c = [self new]; return c; }
@end
@interface FakeScreen : NSObject
@property (nonatomic) CGRect bounds;
@end
@implementation FakeScreen @end
@interface FakeHomeController : NSObject
@property (nonatomic) Manager *iconManager;
@end
@implementation FakeHomeController @end
@interface FakeScene : NSObject
@property (nonatomic) FakeHomeController *homeScreenController;
@property (nonatomic) FakeScreen *screen;
@end
@implementation FakeScene @end
@interface FakeApp : NSObject
@property (nonatomic) NSSet *connectedScenes;
@end
@implementation FakeApp @end
static FakeApp *gFakeApp;
static id fakeSharedApplication(id self, SEL _cmd) { (void)self; (void)_cmd; return gFakeApp; }

static Root *root_with_scroll(SBFolderView **folderOut, DummyScroll **scrollOut)
{
    Root *root = [Root new];
    SBFolderView *folder = [SBFolderView new];
    DummyScroll *scroll = [DummyScroll new];
    folder.scrollView = scroll;
    folder.iconListViews = @[];
    folder.iconVisibilityHandling = 1;
    root.folderView = folder;
    if (folderOut) *folderOut = folder;
    if (scrollOut) *scrollOut = scroll;
    return root;
}

int main(void)
{
    @autoreleasepool {
        setvbuf(stdout, NULL, _IONBF, 0);
        SBFolderView *outerFolder = nil, *innerFolder = nil;
        DummyScroll *outerScroll = nil, *innerScroll = nil;
        Root *outerRoot = root_with_scroll(&outerFolder, &outerScroll);
        Root *innerRoot = root_with_scroll(&innerFolder, &innerScroll);
        Manager *outerManager = [Manager new]; outerManager.rootFolderController = outerRoot;
        Manager *innerManager = [Manager new]; innerManager.rootFolderController = innerRoot;
        SBIconController.sharedInstance.iconManager = outerManager;

        gFakeApp = [FakeApp new];
        FakeScreen *outerScreen = [FakeScreen new]; outerScreen.bounds = CGRectMake(0, 0, 400, 700);
        FakeScreen *innerScreen = [FakeScreen new]; innerScreen.bounds = CGRectMake(0, 0, 800, 1000);
        FakeHomeController *outerHome = [FakeHomeController new]; outerHome.iconManager = outerManager;
        FakeHomeController *innerHome = [FakeHomeController new]; innerHome.iconManager = innerManager;
        FakeScene *outerScene = [FakeScene new]; outerScene.homeScreenController = outerHome; outerScene.screen = outerScreen;
        FakeScene *innerScene = [FakeScene new]; innerScene.homeScreenController = innerHome; innerScene.screen = innerScreen;
        gFakeApp.connectedScenes = [NSSet setWithObjects:outerScene, innerScene, nil];

        Method shared = class_getClassMethod([UIApplication class], @selector(sharedApplication));
        IMP oldShared = method_setImplementation(shared, (IMP)fakeSharedApplication);

        CylHome homes[8];
        int count = cyl_find_homes(homes, 8);
        CHECK(count == 2, "found both display home screens (found %d)", count);
        int outerSeen = 0, innerSeen = 0;
        for (int i = 0; i < count; i++) {
            if (homes[i].folderView == (uint64_t)(__bridge void *)outerFolder) outerSeen++;
            if (homes[i].folderView == (uint64_t)(__bridge void *)innerFolder) {
                innerSeen++;
                CHECK(homes[i].screenHeight == 1000, "inner home keeps its own screen height (%.0f)", homes[i].screenHeight);
            }
        }
        CHECK(outerSeen == 1, "outer home is present once");
        CHECK(innerSeen == 1, "inner home is present once");

        gFakeApp.connectedScenes = [NSSet set];
        count = cyl_find_homes(homes, 8);
        CHECK(count == 1 && homes[0].folderView == (uint64_t)(__bridge void *)outerFolder,
              "without scenes the main-controller fallback still works");
        method_setImplementation(shared, oldShared);
        return gFailures ? 1 : 0;
    }
}
