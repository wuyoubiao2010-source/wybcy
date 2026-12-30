// Runs the tweak's own install code in this process, against Apple's
// SBHomeScreenController and its touch filter. Only the icon manager, the
// scene, the icon and the touch are stand-ins. No ARC.
#import <UIKit/UIKit.h>
#import <objc/message.h>
#import <objc/runtime.h>
#import <dlfcn.h>
#define R_TIMEOUT 0
typedef uint64_t (*Fn8)(uint64_t, uint64_t, uint64_t, uint64_t, uint64_t, uint64_t, uint64_t, uint64_t);
static uint64_t r_dlsym_call(int t, const char *n, uint64_t a, uint64_t b, uint64_t c, uint64_t d,
                             uint64_t e, uint64_t f, uint64_t g, uint64_t h)
{ Fn8 p = (Fn8)dlsym(RTLD_DEFAULT, n); assert(p); return p(a, b, c, d, e, f, g, h); }
static bool r_is_objc_ptr(uint64_t p) { return p > 0x10000; }
static bool r_last_call_ok(void) { return true; }
static bool r_last_main_ok(void) { return true; }
static uint64_t r_sel(const char *n) { return (uint64_t)sel_registerName(n); }
static uint64_t r_class(const char *n) { return (uint64_t)objc_getClass(n); }
static uint64_t r_msg2(uint64_t o, const char *s, uint64_t a, uint64_t b, uint64_t c, uint64_t d)
{ return o ? ((uint64_t (*)(uint64_t, SEL, uint64_t, uint64_t, uint64_t, uint64_t))objc_msgSend)(o, sel_registerName(s), a, b, c, d) : 0; }
#define r_msg2_main r_msg2
static uint64_t r_msg2_main_retained(uint64_t o, const char *s) { return (uint64_t)[(id)r_msg2(o, s, 0, 0, 0, 0) retain]; }
static bool r_responds(uint64_t o, const char *s) { return [(id)o respondsToSelector:sel_registerName(s)]; }
static void r_release(uint64_t o) { [(id)o release]; }
static uint64_t r_alloc_str(const char *s) { return (uint64_t)strdup(s); }
static void r_free(uint64_t p) { free((void *)p); }
static uint64_t r_ivar_value(uint64_t o, const char *n)
{ Ivar i = class_getInstanceVariable(object_getClass((id)o), n); return i ? *(uint64_t *)(o + ivar_getOffset(i)) : 0; }
static uint64_t gScene;
static uint64_t r_main_window_scene(void) { return gScene; }

#include "extracted.h"

@interface TouchStub : NSObject @property CGPoint at; @end   // in the page's coordinates
@implementation TouchStub
- (CGPoint)locationInView:(UIView *)v { return CGPointMake(self.at.x - v.frame.origin.x, self.at.y - v.frame.origin.y); }
@end
@interface ManagerStub : NSObject @property (assign) id folder, icon; @property BOOL isEditing, isShowingIconContextMenu, isFolderPageManagementUIVisible; @end
@implementation ManagerStub
- (id)rootFolderController { return self; }
- (id)contentView { return self.folder; }
- (void)enumerateDisplayedIconViewsUsingBlock:(void (^)(id, BOOL *))block { BOOL stop = NO; block(self.icon, &stop); }
- (BOOL)isDisplayingIconView:(id)v options:(NSUInteger)o { return YES; }
- (BOOL)isDisplayingIconView:(id)v { return YES; }
- (BOOL)isOverlayTodayViewVisible { return NO; }
- (BOOL)isMainDisplayLibraryViewVisible { return NO; }
@end
@interface SceneStub : NSObject @property (assign) id homeScreenController; @property BOOL ccOpen; @end
@implementation SceneStub
- (id)controlCenterController { return self; }
- (BOOL)isPresented { return self.ccOpen; }
@end
@interface ScreenStub : NSObject @property (retain) UIView *view; @end
@implementation ScreenStub @end
static CGRect folderRect(id self, SEL _cmd) { return CGRectMake(0, 60, 440, 760); }

static int gFailed;
static void check(const char *what, BOOL ok) { printf("%s %s\n", ok ? "PASS" : "FAIL", what); if (!ok) gFailed++; }
static BOOL allowed(UIGestureRecognizer *g, double x, double y)
{ TouchStub *t = [TouchStub new]; t.at = CGPointMake(x, y); return [g.delegate gestureRecognizer:g shouldReceiveTouch:(UITouch *)t]; }

int main(void)
{
    @autoreleasepool {
        setvbuf(stdout, NULL, _IONBF, 0);
        dlopen("/System/Library/PrivateFrameworks/SpringBoard.framework/SpringBoard", RTLD_NOW);
        Class cls = objc_getClass("SBHomeScreenController");
        check("Apple's class is there", cls != Nil);
        if (!cls) return 1;
        Class folderCls = objc_allocateClassPair(objc_getClass("SBRootFolderView"), "FolderStub", 0);
        class_addMethod(folderCls, @selector(enterEditingTouchRect), (IMP)folderRect,
                        method_getTypeEncoding(class_getInstanceMethod(UIView.class, @selector(bounds))));
        objc_registerClassPair(folderCls);

        ManagerStub *m = [ManagerStub new];
        m.folder = class_createInstance(folderCls, 0);
        // The folder view is never initialized: give it plain UIView coordinates.
        class_addMethod(folderCls, @selector(frame), imp_implementationWithBlock(^CGRect(id s) { return CGRectZero; }), "{CGRect={CGPoint=dd}{CGSize=dd}}16@0:8");
        m.icon = [[UIView alloc] initWithFrame:CGRectMake(100, 200, 68, 68)];
        SceneStub *scene = [SceneStub new];
        ScreenStub *screen = [ScreenStub new];
        screen.view = [[[UIView alloc] initWithFrame:CGRectMake(0, 0, 440, 956)] autorelease];
        id real = class_createInstance(cls, 0);
        object_setIvar(real, class_getInstanceVariable(cls, "_iconManager"), m);
        object_setIvar(real, class_getInstanceVariable(cls, "_windowScene"), scene);
        object_setIvar(real, class_getInstanceVariable(cls, "_homeScreenViewController"), screen);
        scene.homeScreenController = real;
        gScene = (uint64_t)scene;
        NSObject *sb = [NSObject new];
        uint64_t lock = r_sel("description");

        check("refused without Apple's long press", !ds_install_home_tap((uint64_t)sb, lock) && screen.view.gestureRecognizers.count == 0);
        ((void (*)(id, SEL))objc_msgSend)(real, sel_registerName("_configureEditingGestureRecognizers"));
        NSUInteger before = screen.view.gestureRecognizers.count;
        check("Apple's gestures are on the view", before == 2);
        UIGestureRecognizer *apple = (id)r_ivar_value((uint64_t)real, "_longPressToEditGestureRecognizer");

        check("installed", ds_install_home_tap((uint64_t)sb, lock));
        UITapGestureRecognizer *tap = (id)ds_home_tap(NULL);
        check("one more gesture, two taps", screen.view.gestureRecognizers.count == before + 1 && tap.numberOfTapsRequired == 2);
        check("installing again adds none", ds_install_home_tap((uint64_t)sb, lock) && screen.view.gestureRecognizers.count == before + 1);

        struct { const char *what; double x, y; BOOL want; } spots[] = {
            { "empty spot", 300, 600, YES }, { "icon", 130, 230, NO }, { "above the pages", 200, 20, NO }, { "Dock", 200, 900, NO } };
        for (int i = 0; i < 4; i++) {
            check(spots[i].what, allowed(tap, spots[i].x, spots[i].y) == spots[i].want);
            check("  same as Apple's long press", allowed(apple, spots[i].x, spots[i].y) == spots[i].want);
        }
        m.icon = [[UIView alloc] initWithFrame:CGRectMake(270, 570, 68, 68)];
        check("new icon on that spot", !allowed(tap, 300, 600));
        m.icon = [[UIView alloc] initWithFrame:CGRectMake(100, 200, 68, 68)];
        m.isEditing = YES; check("edit mode", !allowed(tap, 300, 600)); m.isEditing = NO;
        m.isShowingIconContextMenu = YES; check("icon menu", !allowed(tap, 300, 600)); m.isShowingIconContextMenu = NO;
        scene.ccOpen = YES; check("Control Center open", !allowed(tap, 300, 600)); scene.ccOpen = NO;
        check("works again", allowed(tap, 300, 600));
        UITapGestureRecognizer *other = [UITapGestureRecognizer new];
        check("without the filter object an icon would lock", [(id)real gestureRecognizer:other shouldReceiveTouch:(id)[TouchStub new]]);
        check("removed", ds_remove_home_tap() && screen.view.gestureRecognizers.count == before && !ds_home_tap(NULL));
        check("can be installed again", ds_install_home_tap((uint64_t)sb, lock));
        printf("%s\n", gFailed ? "double tap home: FAILED" : "double tap home: all tests passed");
    }
    return gFailed ? 1 : 0;
}
