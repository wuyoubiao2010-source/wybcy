#!/usr/bin/env python3
"""Hide Dock Background on the iPhone Duo: both screens' docks lose their glass, never the icons, and the undo brings back the very same views. Runs the shipped code on real Objective-C objects."""
import pathlib, re, subprocess, tempfile
M = (pathlib.Path(__file__).resolve().parents[2] / "Cyanide/tweaks/darksword_tweaks.m").read_text()
a = M.index("// iPhone Duo (and iPad): a floating dock instead"); b = M.index("static bool ds_set_dock_background_hidden(bool hidden)")
code = M[a:b]
body = M[b:M.index("\n}\n", b)]
assert body.index("if (!dock)") < body.index("ds_floating_docks(") < body.index("has no dock background")   # SBDockView first
SRC = r'''
#import <Foundation/Foundation.h>
#import <objc/runtime.h>
#import <objc/message.h>
#include <dlfcn.h>
#define R_TIMEOUT 1
typedef struct { double x, y, w, h; } R4;
static int zeroed; static bool failAnchor, stickIcons;
@interface Anchor : NSObject @end
@implementation Anchor
- (id)constraintEqualToAnchor:(id)o { return failAnchor ? nil : [NSObject new]; }
@end
@interface NSObject (C) - (void)setActive:(BOOL)a; @end
@implementation NSObject (C) - (void)setActive:(BOOL)a {} @end
@interface UIView : NSObject { @public NSMutableArray *subs; UIView *sup; }
@property BOOL hidden; @property long tag; @property R4 frame; @property unsigned long autoresizingMask; @property BOOL translatesAutoresizingMaskIntoConstraints;
@end
@implementation UIView
- (id)init { self = [super init]; subs = [NSMutableArray new]; return self; }
- (NSArray *)subviews { return [[subs copy] autorelease]; }
- (UIView *)superview { return sup; }
- (UIView *)window { return sup ? [sup window] : self; }
- (R4)bounds { return self.frame; }
- (void)removeFromSuperview { UIView *s = sup; if (!s) return; sup = nil; [[self retain] autorelease]; [s->subs removeObject:self]; }
- (void)put:(UIView *)v at:(NSUInteger)i { [v retain]; [v removeFromSuperview]; [subs insertObject:v atIndex:MIN(i, subs.count)]; v->sup = self; [v release]; }
- (void)addSubview:(UIView *)v { if (stickIcons && v.tag == 7) return; [self put:v at:NSUIntegerMax]; }
- (void)insertSubview:(UIView *)v atIndex:(NSInteger)i { [self put:v at:i]; }
- (void)insertSubview:(UIView *)v aboveSubview:(UIView *)o { [v removeFromSuperview]; [self put:v at:[subs indexOfObject:o] + 1]; }
- (id)leadingAnchor { return [[Anchor new] autorelease]; } - (id)topAnchor { return [self leadingAnchor]; }
- (id)widthAnchor { return [self leadingAnchor]; } - (id)heightAnchor { return [self leadingAnchor]; }
- (void)setNeedsLayout {} - (void)layoutIfNeeded {}
@end
@interface Platter : UIView { @public UIView *_shadowView; } @property BOOL hasShadow; @end
@implementation Platter @end
@interface Dock : UIView { @public UIView *_glassContainerView; Platter *platter; UIView *icons; } @end
@implementation Dock
- (UIView *)mainPlatterView { return platter; } - (UIView *)userIconListView { return icons; } - (void)updateMainPlatterMetrics {}
@end
@interface Controller : NSObject { @public Dock *dock; } @end
@implementation Controller - (id)floatingDockViewController { return self; } - (id)dockView { return dock; } @end
@interface Scene : NSObject { @public Controller *c; } @end
@implementation Scene - (id)floatingDockController { return c; } @end
@interface UIApplication : NSObject @end
static NSSet *scenes;
@implementation UIApplication + (id)sharedApplication { static id a; return a ?: (a = [self new]); } - (NSSet *)connectedScenes { return scenes; } @end

#define O(x) ((id)(uintptr_t)(x))
#define P(x) ((uint64_t)(uintptr_t)(x))
void log_user(const char *f, ...) {}
void ds_log_dock_parents(uint64_t i, uint64_t g) {}
bool r_is_objc_ptr(uint64_t p) { return p != 0 && p != UINT64_MAX; }
bool r_last_main_ok(void) { return true; }
uint64_t r_class(const char *n) { return P(objc_getClass(n)); }
uint64_t r_sel(const char *n) { return P(sel_registerName(n)); }
uint64_t ds_ivar_name_ptr(const char *n) { return P(n); }
uint64_t ds_object_class(uint64_t o) { return P(object_getClass(O(o))); }
bool r_responds_main(uint64_t o, const char *s) { return [O(o) respondsToSelector:sel_registerName(s)]; }
uint64_t r_msg2_main(uint64_t o, const char *s, uint64_t a, uint64_t b, uint64_t c, uint64_t d) {
    if (!o) return 0;
    assert(r_responds_main(o, s));                                  // would take SpringBoard down
    return ((uint64_t (*)(id, SEL, uint64_t, uint64_t, uint64_t, uint64_t))objc_msgSend)(O(o), sel_registerName(s), a, b, c, d); }
uint64_t r_msg2_main_retained(uint64_t o, const char *s) { return P([O(r_msg2_main(o, s, 0, 0, 0, 0)) retain]); }
void r_release(uint64_t o) { [O(o) release]; }
int r_array_items_of_class(uint64_t arr, uint64_t cls, uint64_t *out, int cap) { int n = 0; for (id x in (NSArray *)O(arr)) if (n < cap) out[n++] = P(x); return n; }
bool r_msg2_main_struct_ret(uint64_t o, const char *s, void *out, size_t n, const void *a, size_t an, const void *b, size_t bn, const void *c, size_t cn, const void *d, size_t dn) {
    R4 r = !strcmp(s, "frame") ? ((UIView *)O(o)).frame : ((UIView *)O(o)).bounds; assert(n == sizeof r); memcpy(out, &r, n); return true; }
uint64_t r_msg2_main_raw(uint64_t o, const char *s, const void *a, size_t an, const void *b, size_t bn, const void *c, size_t cn, const void *d, size_t dn) {
    assert(!strcmp(s, "setFrame:") && an == sizeof(R4)); ((UIView *)O(o)).frame = *(R4 *)a; return 0; }
uint64_t r_ivar_value(uint64_t o, const char *n) { Ivar i = class_getInstanceVariable(object_getClass(O(o)), n); return i ? P(object_getIvar(O(o), i)) : 0; }
uint64_t r_dlsym_call(int t, const char *f, uint64_t a, uint64_t b, uint64_t c, uint64_t d, uint64_t e, uint64_t g, uint64_t h, uint64_t i) {
    return ((uint64_t (*)(uint64_t, uint64_t, uint64_t, uint64_t))dlsym(RTLD_DEFAULT, f))(a, b, c, d); }
bool ds_force_method_zero(const char *c, const char *s) { assert(!strcmp(c, "UIView") && strstr(s, "sbh_applyDockGlass")); zeroed++; return true; }
'''
MAIN = r'''
static Scene *screen(double w, double h) {
    UIView *win = [UIView new]; win.frame = (R4){0, 0, w, h};
    Dock *d = [Dock new]; d->platter = [Platter new]; d->platter.hasShadow = YES; d->platter->_shadowView = [UIView new];
    d->_glassContainerView = [UIView new]; d->_glassContainerView.frame = (R4){1, 2, 300, 90}; d->icons = [UIView new]; d->icons.tag = 7;
    [win addSubview:d]; [d addSubview:d->platter]; [d->platter addSubview:d->platter->_shadowView]; [d->platter addSubview:d->_glassContainerView];
    [d->platter addSubview:[UIView new]];
    [d->_glassContainerView addSubview:[UIView new]]; [d->_glassContainerView put:d->icons at:1]; [d->_glassContainerView addSubview:[UIView new]];
    Scene *s = [Scene new]; s->c = [Controller new]; s->c->dock = d; return s; }
static Dock *D(Scene *s) { return s->c->dock; }
static bool visible(UIView *v, UIView *top) { for (; v; v = v->sup) { if (v.hidden) return false; if (v == top) return true; } return false; }
static bool ours(Scene *s, UIView *glass) { Dock *d = D(s);         // everything as iOS built it
    return d->_glassContainerView == glass && glass->sup == d->platter && [d->platter->subs indexOfObject:glass] == 1 && d->platter->subs.count == 3 &&
        d->subs.count == 1 && glass->subs.count == 3 && [glass->subs indexOfObject:d->icons] == 1 && visible(d->icons, [d window]) &&
        !d->platter->_shadowView.hidden && d->platter.hasShadow; }
static bool set(bool hidden) { uint64_t docks[4]; int n = ds_floating_docks(docks, 4); assert(n == 2); return ds_set_floating_docks_background_hidden(docks, n, hidden); }
int main(void) { @autoreleasepool {
    assert(ds_floating_docks((uint64_t[4]){0}, 4) == 0);            // no scenes yet
    for (int turned = 0; turned < 2; turned++) {
        Scene *inner = turned ? screen(669, 951) : screen(951, 669), *outer = turned ? screen(678, 466) : screen(466, 678), *none = [Scene new], *same = [Scene new];
        same->c = [Controller new]; same->c->dock = D(inner);       // one dock named by two scenes counts once
        scenes = [[NSSet alloc] initWithObjects:inner, outer, none, same, nil];
        UIView *gi = D(inner)->_glassContainerView, *go = D(outer)->_glassContainerView;
        for (int again = 0; again < 2; again++) {
            for (int twice = 0; twice < 2; twice++) {               // applying again changes nothing
                zeroed = 0; assert(set(true) && zeroed == 2);
                for (int k = 0; k < 2; k++) { Dock *d = D(k ? outer : inner); UIView *g = k ? go : gi;
                    assert(d->_glassContainerView != g && !g->sup && !g->subs.count && visible(d->icons, [d window]));
                    assert(d->_glassContainerView.frame.w == 300 && d->_glassContainerView->subs.count == 3 && [d->_glassContainerView->subs indexOfObject:d->icons] == 1);
                    assert(d->platter->_shadowView.hidden && !d->platter.hasShadow && d->platter.hidden == (k == 1) && d->subs.count == (k ? 2 : 1)); }
            }
            assert(set(false) && ours(inner, gi) && ours(outer, go) && !D(outer)->platter.hidden);
            assert(set(false) && ours(inner, gi) && ours(outer, go));   // nothing left to undo
        }
        failAnchor = true; assert(!set(true)); failAnchor = false;   // the outer one can't move: it is put back whole
        assert(ours(outer, go) && !D(outer)->platter.hidden && visible(D(inner)->icons, [D(inner) window]));
        assert(set(false) && ours(inner, gi));
        stickIcons = true; assert(!set(true)); stickIcons = false;   // the icons don't move: they stay visible
        assert(visible(D(inner)->icons, [D(inner) window]) && visible(D(outer)->icons, [D(outer) window]));
        object_setIvar(D(inner), class_getInstanceVariable([Dock class], "_glassContainerView"), nil);
        uint64_t x = P(D(inner)); assert(!ds_set_floating_dock_background_hidden(x, true) && visible(D(inner)->icons, [D(inner) window]));
    } } puts("floating dock background ok"); }
'''
with tempfile.TemporaryDirectory() as t:
    t = pathlib.Path(t); (t / "m.m").write_text(SRC + code + MAIN)
    subprocess.run(["xcrun", "clang", "-fsanitize=address", "-g", "-fno-objc-arc", "-Wno-everything", "-include", "assert.h", "-framework", "Foundation", t / "m.m", "-o", t / "t"], check=True)
    print(subprocess.run([t / "t"], check=True, stdout=subprocess.PIPE, text=True).stdout.splitlines()[-1])
