// Runs the real tweaks on the Mac (Mac Catalyst, so real UIKit, UIUpdateLink
// and Core Animation) against stand-ins for SpringBoard's home screen classes.
// RemoteCall is replaced by direct calls in this process.  Run ./run.sh
#import <UIKit/UIKit.h>
#import <objc/message.h>
#import <objc/runtime.h>
#import <dlfcn.h>
#import "../../Cyanide/tweaks/cylinder.h"
#import "../../Cyanide/tweaks/cylinder_effects.h"
#import "../../Cyanide/tweaks/cylinder_recorder.h"

static int gCalls, gFailures;
#define CHECK(ok, ...) do { if (!(ok)) { gFailures++; printf("FAIL: "); } else printf("ok:   "); printf(__VA_ARGS__); puts(""); } while (0)

#pragma mark - In-process RemoteCall

typedef uint64_t (*Fn8)(uint64_t, uint64_t, uint64_t, uint64_t, uint64_t, uint64_t, uint64_t, uint64_t);
uint64_t r_dlsym_call(int t, const char *fn, uint64_t a, uint64_t b, uint64_t c, uint64_t d, uint64_t e, uint64_t f, uint64_t g, uint64_t h)
{ gCalls++; return ((Fn8)dlsym(RTLD_DEFAULT, fn))(a, b, c, d, e, f, g, h); }
bool r_is_objc_ptr(uint64_t p) { return p >= 0x100000000ULL; }
bool r_last_call_ok(void) { return true; }
bool r_last_main_ok(void) { return true; }
uint64_t r_sel(const char *n) { return (uint64_t)(void *)sel_registerName(n); }
uint64_t r_class(const char *n) { return (uint64_t)(__bridge void *)objc_getClass(n); }
uint64_t r_alloc_str(const char *s) { return (uint64_t)strdup(s); }
void r_free(uint64_t p) { free((void *)p); }
bool remote_write(uint64_t d, const void *s, uint64_t n) { gCalls++; memcpy((void *)d, s, n); return true; }
bool remote_write64(uint64_t d, uint64_t v) { return remote_write(d, &v, 8); }
bool remote_read(uint64_t s, void *d, uint64_t n) { memcpy(d, (void *)s, n); return true; }
uint64_t r_msg2(uint64_t o, const char *s, uint64_t a, uint64_t b, uint64_t c, uint64_t d)
{ gCalls++; return o ? ((uint64_t (*)(uint64_t, SEL, uint64_t, uint64_t, uint64_t, uint64_t))objc_msgSend)(o, sel_registerName(s), a, b, c, d) : 0; }
uint64_t r_msg2_main(uint64_t o, const char *s, uint64_t a, uint64_t b, uint64_t c, uint64_t d) { return r_msg2(o, s, a, b, c, d); }
bool r_msg2_main_struct_ret(uint64_t o, const char *s, void *out, size_t n, const void *a, size_t an, const void *b, size_t bn, const void *c, size_t cn, const void *d, size_t dn)
{
    id obj = (__bridge id)(void *)o; SEL sel = sel_registerName(s);
    NSInvocation *i = [NSInvocation invocationWithMethodSignature:[obj methodSignatureForSelector:sel]];
    const void *args[] = { a, b, c, d };
    for (NSUInteger n = 2; n < i.methodSignature.numberOfArguments && n < 6; n++) if (args[n - 2]) [i setArgument:(void *)args[n - 2] atIndex:n];
    i.target = obj; i.selector = sel; [i invoke]; [i getReturnValue:out];
    return true;
}
uint64_t r_msg2_main_retained(uint64_t o, const char *s) { uint64_t v = r_msg2(o, s, 0, 0, 0, 0); if (v) r_msg2(v, "retain", 0, 0, 0, 0); return v; }
bool r_responds(uint64_t o, const char *s) { return r_msg2(o, "respondsToSelector:", r_sel(s), 0, 0, 0) & 0xff; }
void r_release(uint64_t o) { r_msg2(o, "release", 0, 0, 0, 0); }
uint64_t r_nsstr_retained(const char *s) { return (uint64_t)CFBridgingRetain([[NSString alloc] initWithUTF8String:s]); }
bool r_read_nsstring(uint64_t s, char *out, size_t n) { return s && [(__bridge NSString *)(void *)s getCString:out maxLength:n encoding:NSUTF8StringEncoding]; }
int r_array_items_of_class(uint64_t array, uint64_t cls, uint64_t *out, int cap)
{ int n = 0; for (id o in (__bridge NSArray *)(void *)array) if (n < cap && [o isKindOfClass:(__bridge Class)(void *)cls]) out[n++] = (uint64_t)(__bridge void *)o; return n; }
void log_user(const char *fmt, ...) { va_list ap; va_start(ap, fmt); vprintf(fmt, ap); va_end(ap); }

void log_write(const char *fmt, ...) { }

#pragma mark - SpringBoard stand-ins

@interface SBIconView : UILabel @end
@implementation SBIconView @end
typedef struct SBIconCoordinate { NSUInteger column, row; } SBIconCoordinate;
@interface SBIconListView : UIView @end
@implementation SBIconListView - (void)layoutIconsIfNeeded {}
- (CGPoint)originForIconAtCoordinate:(SBIconCoordinate)c { const CGFloat w = self.bounds.size.width / 5; return CGPointMake(w * (c.column - 1.0) + (w - 56) / 2, 30 + (c.row - 1.0) * 86 + 1 / 3.0); }
- (NSUInteger)iconColumnsForCurrentOrientation { return 5; } - (NSUInteger)iconRowsForCurrentOrientation { return 6; } - (NSUInteger)maximumIconCount { return 30; }
@end
@interface SBFolderView : UIView
@property (nonatomic) UIScrollView *scrollView; @property (nonatomic) NSArray *iconListViews; @property (nonatomic) long long iconVisibilityHandling;
@end
@implementation SBFolderView @end
@interface Root : UIViewController @property (nonatomic) SBFolderView *folderView; @end
@implementation Root @end
@interface Manager : NSObject @property (nonatomic) Root *rootFolderController; @end
@implementation Manager @end
@interface SBIconController : NSObject @property (nonatomic) Manager *iconManager; + (instancetype)sharedInstance; @end
@implementation SBIconController + (instancetype)sharedInstance { static id c; if (!c) c = [self new]; return c; } @end

static UIWindow *gWindow; static SBFolderView *gFolder; static UIScrollView *gScroll; static CGFloat W, H; static NSString *gOut;
static SBIconView *icon(int page, int i)
{
    SBIconView *v = [[SBIconView alloc] initWithFrame:CGRectMake(W / 5 * (i % 5) + (W / 5 - 56) / 2, 30 + (i / 5) * 86.0 + 1 / 3.0, 56, 56)];
    v.text = @(i + 1).stringValue; v.textAlignment = NSTextAlignmentCenter; v.textColor = UIColor.whiteColor; v.font = [UIFont boldSystemFontOfSize:22];
    v.layer.cornerRadius = 13; v.layer.masksToBounds = YES;
    // The picture is some layers down, as in a real icon.
    CALayer *image = [CALayer layer]; [image addSublayer:[CALayer layer]]; [v.layer addSublayer:image];
    v.layer.backgroundColor = [UIColor colorWithHue:fmod(i * .035 + page * .33, 1) saturation:.7 brightness:.95 alpha:1].CGColor;
    return v;
}
static SBIconListView *page(int p, int icons)
{
    SBIconListView *l = [[SBIconListView alloc] initWithFrame:CGRectMake((p + 1) * W, 0, W, H)];   // page 0 of the scroll view is Today
    for (int i = 0; i < icons; i++) [l addSubview:icon(p, i)];
    [gScroll addSubview:l];
    return l;
}
static void post(NSString *n, id o) { [NSNotificationCenter.defaultCenter postNotificationName:n object:o]; }
// Like SpringBoard's run loop, the pool drains after each event.
static void begin(void)
{
    @autoreleasepool { post(@"_UIScrollViewWillBeginDraggingNotification", gScroll); }
    @autoreleasepool { post(@"SBFolderControllerWillBeginScrollingNotification", nil); }
}
static void end(void) { @autoreleasepool { post(@"_UIScrollViewDidEndDeceleratingNotification", gScroll); } }
static void spin(double s) { [NSRunLoop.mainRunLoop runUntilDate:[NSDate dateWithTimeIntervalSinceNow:s]]; }
static void settle(void) { end(); spin(.2); }   // it looks a moment later whether the scroll is over
static CALayer *shown(UIView *v) { [CATransaction flush]; return v.layer.presentationLayer; }
// Whether the middle of a layer is seen from behind.
static BOOL mirrored(CATransform3D t)
{
    double det = t.m11 * (t.m22 * t.m44 - t.m42 * t.m24) - t.m21 * (t.m12 * t.m44 - t.m42 * t.m14) + t.m41 * (t.m12 * t.m24 - t.m22 * t.m14);
    return det / pow(t.m44, 3) < -1e-6;
}
static double difference(CATransform3D a, CATransform3D b)   // m44 is only a scale, and row 3 the depth nothing here has
{ double m = 0; for (int i = 0; i < 15; i++) { ((double *)&a)[i] /= a.m44; ((double *)&b)[i] /= b.m44; } a.m44 = b.m44 = 1; const double *x = (double *)&a, *y = (double *)&b; for (int i = 0; i < 16; i++) m = fmax(m, fabs(x[i] - y[i])); return m; }
static void snap(NSString *name)
{
    UIGraphicsImageRenderer *r = [[UIGraphicsImageRenderer alloc] initWithSize:gWindow.bounds.size];
    [[r PNGDataWithActions:^(id c) { [gWindow drawViewHierarchyInRect:gWindow.bounds afterScreenUpdates:YES]; }] writeToFile:[gOut stringByAppendingPathComponent:name] atomically:YES];
}

static void test_changes(SBIconListView *p0)
{
    printf("--- changes while it runs (Wave)\n");
    cylinder_apply_in_session(@"Wave");
    NSString *key = @"cyanideCylinder";
    // Page 1 is next to the one on screen, page 3 and the new one are not.
    SBIconView *added = icon(3, 12); [gFolder.iconListViews[3] addSubview:added];
    SBIconView *next = icon(1, 12); UIView *p1 = gFolder.iconListViews[1]; [p1.subviews[12] removeFromSuperview]; [p1 addSubview:next];
    SBIconListView *newPage = page(4, 30); gFolder.iconListViews = [gFolder.iconListViews arrayByAddingObject:newPage];
    UIView *moved = p0.subviews[0]; CGPoint home = moved.center; moved.center = p0.subviews[29].center;
    UIView *wiped = p0.subviews[3]; [wiped.layer removeAllAnimations];
    gFolder.iconVisibilityHandling = 1;
    {
        CFTimeInterval t0 = CACurrentMediaTime(); begin(); double first = (CACurrentMediaTime() - t0) * 1e3; end();
        double usual = 0;
        for (int i = 0; i < 20; i++) { t0 = CACurrentMediaTime(); begin(); usual += (CACurrentMediaTime() - t0) * 1e3 / 20; if (i < 19) end(); }
        printf("      swipe start: %.2f ms with changes, %.2f ms without\n", first, usual);
    }
    CHECK(gFolder.iconVisibilityHandling == 2, "asks for every page's icons again");
    CHECK([next.layer animationForKey:key] != nil, "an icon added to the next page gets the effect as a swipe begins");
    CHECK(newPage.layer.speed == 0, "an added page is stopped with the others");
    CHECK([wiped.layer animationForKey:key] != nil, "an icon that lost its animation gets it back");
    CHECK([moved.layer animationForKey:key] != nil && [[moved.layer valueForKey:@"cylKey"] isEqual:[p0.subviews[29].layer valueForKey:@"cylKey"]], "a moved icon gets the one for its new place");
    spin(.5);
    CHECK(![added.layer animationForKey:key], "far pages wait until the swipe is over, however long it takes");
    end(); spin(.5);
    CHECK([added.layer animationForKey:key] != nil && [newPage.subviews[5].layer animationForKey:key] != nil, "and get the effect after it");
    moved.center = home; begin();
    gScroll.contentOffset = CGPointMake(1.5 * W, 0); spin(.05); settle();
    CHECK(p0.layer.speed == 0, "a scroll that stops between pages stays in the effect");
    gScroll.contentOffset = CGPointMake(W, 0); settle();
    CHECK(p0.layer.speed == 1, "and is released once it lands");
    // A quick flick begins and ends its drag in one event, before the page moves.
    begin(); post(@"_UIScrollViewDidEndDraggingNotification", gScroll);
    CHECK(p0.layer.speed == 0, "a quick flick keeps the effect");
    gScroll.contentOffset = CGPointMake(1.5 * W, 0); spin(.2);
    CHECK(p0.layer.speed == 0 && fabs(p0.layer.timeOffset - 1.5 * W) < .01, "while its page turns");
    gScroll.contentOffset = CGPointMake(W, 0); settle();
    CHECK(p0.layer.speed == 1, "and is released after it");

    id state = [gScroll.layer valueForKey:@"cylState"]; NSInvocation *tick = nil;
    for (id o in state[0]) if ([o isKindOfClass:NSInvocation.class] && [o selector] == @selector(makeObjectsPerformSelector:)) { tick = o; break; }
    begin(); CFTimeInterval t0 = CACurrentMediaTime(); for (int i = 0; i < 5000; i++) [tick invoke];
    printf("      per frame: %.4f ms\n", (CACurrentMediaTime() - t0) * 1e3 / 5000); settle();

    gScroll.contentSize = CGSizeMake(6 * W, H); CGRect f = gScroll.frame; gScroll.frame = CGRectMake(0, 0, W - 40, H); begin();
    CHECK(p0.layer.speed == 1, "another screen width leaves it off"); gScroll.frame = f; gScroll.contentOffset = CGPointMake(W, 0);

    state = nil; tick = nil;
    settle(); end(); // still has `tidy` and the look after a scroll waiting: turning off must cancel them
    CHECK(cylinder_stop_in_session(), "turns off"); spin(.5);
    int left = 0; for (UIView *l in gFolder.iconListViews) { left += l.layer.animationKeys.count + (l.layer.speed != 1) + (l.layer.timeOffset != 0); for (UIView *v in l.subviews) left += v.layer.animationKeys.count + ([v.layer valueForKey:@"cylKey"] != nil); }
    CHECK(left == 0 && gFolder.iconVisibilityHandling == 1 && ![gScroll.layer valueForKey:@"cylState"], "leaves nothing behind (%d)", left);
    begin(); gScroll.contentOffset = CGPointMake(1.5 * W, 0); spin(.05); CHECK(CATransform3DIsIdentity(shown(p0.subviews[4]).transform), "swipes are plain again"); gScroll.contentOffset = CGPointMake(W, 0);

    printf("--- edges\n");
    __block int smooth = 0, marked = 0, all = 0;
    void (^count)(void) = ^{
        smooth = marked = all = 0;
        for (UIView *l in gFolder.iconListViews) for (UIView *v in l.subviews)
            for (CALayer *x = v.layer; x; x = x.sublayers.firstObject) { all++; smooth += x.allowsEdgeAntialiasing; marked += [x valueForKey:@"cylSmooth"] != nil; }
    };
    CALayer *own = p0.subviews[2].layer.sublayers[0]; own.allowsEdgeAntialiasing = YES;   // SpringBoard's own choice stays
    cylinder_apply_in_session(@"Wave"); count(); CHECK(smooth == 1, "an effect that keeps icons upright leaves edges alone (%d)", smooth);
    for (NSString *e in @[@"Cube", @"Spin"]) {
        cylinder_apply_in_session(e); count();
        CHECK(smooth == all && all > 250, "%s smooths every layer of every icon (%d of %d)", e.UTF8String, smooth, all);
        SBIconView *late = icon(3, 20); [gFolder.iconListViews[3] addSubview:late]; begin(); end(); spin(.5);
        CHECK(late.layer.allowsEdgeAntialiasing && late.layer.sublayers[0].sublayers[0].allowsEdgeAntialiasing, "and of one that is added");
        [late removeFromSuperview];
        cylinder_stop_in_session(); count();
        CHECK(smooth == 1 && own.allowsEdgeAntialiasing && marked == 0, "and puts them back (%d, %d marks)", smooth, marked);
    }
    own.allowsEdgeAntialiasing = NO;

    // What 2.0.10 left in SpringBoard had two things fewer in its state.
    cylinder_apply_in_session(@"Wave"); spin(.5);
    for (int i = 0; i < 2; i++) [[gScroll.layer valueForKey:@"cylState"] removeLastObject];
    CHECK(cylinder_stop_in_session() && ![gScroll.layer valueForKey:@"cylState"] && p0.layer.speed == 1, "removes the effect an older Cyanide installed");
}

static void test(void)
{
    W = gWindow.bounds.size.width; H = gWindow.bounds.size.height;
    gWindow.backgroundColor = [UIColor colorWithRed:.08 green:.1 blue:.2 alpha:1];
    Root *root = (Root *)gWindow.rootViewController;
    gFolder = [[SBFolderView alloc] initWithFrame:gWindow.bounds]; gFolder.iconVisibilityHandling = 1;
    gScroll = [[UIScrollView alloc] initWithFrame:gWindow.bounds]; gScroll.contentSize = CGSizeMake(6 * W, H); gScroll.pagingEnabled = YES;
    gScroll.contentInsetAdjustmentBehavior = UIScrollViewContentInsetAdjustmentNever; gScroll.showsHorizontalScrollIndicator = NO;
    [root.view addSubview:gFolder]; [gFolder addSubview:gScroll];
    gFolder.scrollView = gScroll; gFolder.iconListViews = @[page(0, 30), page(1, 30), page(2, 7), page(3, 0)];   // the last page is empty
    root.folderView = gFolder; SBIconController.sharedInstance.iconManager = [Manager new]; SBIconController.sharedInstance.iconManager.rootFolderController = root;
    gScroll.contentOffset = CGPointMake(W, 0);
    SBIconListView *p0 = gFolder.iconListViews[0], *p1 = gFolder.iconListViews[1];
    spin(.2);

    // PART: 0-2 test a third of the effects each, 3 the rest; unset tests all.
    const char *part = getenv("PART");
    for (int e = 0; e < CYL_COUNT; e++) {
        if (part && e % 3 != atoi(part)) continue;
        const CylEffect fx = kCylEffects[e];
        printf("--- %s\n", fx.name);
        gCalls = 0;
        CFTimeInterval t0 = CACurrentMediaTime();
        bool ok = cylinder_apply_in_session(@(fx.name));
        printf("      %d remote calls, %.0f ms here\n", gCalls, (CACurrentMediaTime() - t0) * 1e3);
        CHECK(ok && gFolder.iconVisibilityHandling == 2, "applies");
        CHECK(p0.layer.speed == 1 && CATransform3DIsIdentity(shown(p0).transform) && CATransform3DIsIdentity(shown(p0.subviews[7]).transform), "nothing moves at rest");

        double worst = 0, worstAlpha = 0, back = 0;
        begin();
        UIView *view = fx.perIcon ? p1.subviews[8] : p1, *other = fx.perIcon ? p0.subviews[8] : p0;
        for (int i = 0; i <= 40; i++) {
            gScroll.contentOffset = CGPointMake(W + W * i / 40.0, 0);
            spin(.02);
            for (int side = 0; side < 2; side++) {
                UIView *v = side ? other : view; double alpha, d = (side ? 0 : 1) - i / 40.0;
                CATransform3D want = cyl_transform(e, d, fx.perIcon ? v.center.x - W / 2 : 0, fx.perIcon ? v.center.y - H / 2 : 0, W, &alpha);
                CALayer *now = shown(v);
                if (fabs(d) > .999 || (e == CYL_FLIP && fabs(fabs(d) - .5) < .04)) continue;
                if (alpha > .02) worst = fmax(worst, difference(now.transform, want)); worstAlpha = fmax(worstAlpha, fabs(now.opacity - alpha));
                if (mirrored(now.transform)) back = fmax(back, now.opacity);
            }
            if (i == 10 || i == 20 || i == 37) snap([NSString stringWithFormat:@"%d_%d.png", e, i]);
        }
        CHECK(back < .02, "never shows its back (opacity there %.3f)", back);
        CHECK(worst < 2.0 && worstAlpha < .05,   // straight lines between keyframes
              "follows the finger (largest error %.3f, opacity %.4f)", worst, worstAlpha);
        gScroll.contentOffset = CGPointMake(2 * W, 0); settle();
        CHECK(p1.layer.speed == 1 && p1.layer.timeOffset > 1e6 && CATransform3DIsIdentity(shown(p1).transform) && CATransform3DIsIdentity(shown(p1.subviews[8]).transform), "settles");
        gScroll.contentOffset = CGPointMake(W, 0);
    }

    // Cylinder's own scripts: test_effects.m checks how they move, this that
    // they arrive, follow the swipe, let go and leave nothing.
    NSArray<NSString *> *scripts = [cyl_all_effects() subarrayWithRange:NSMakeRange(CYL_COUNT, cyl_all_effects().count - CYL_COUNT)];
    printf("--- %lu scripts\n", (unsigned long)scripts.count);
    CHECK(scripts.count == 62, "all of Cylinder's effects are there");
    for (NSUInteger e = part ? atoi(part) : 0; e < scripts.count; e += part ? 4 : 1) {
        gCalls = 0; CFTimeInterval t0 = CACurrentMediaTime();
        bool ok = cylinder_apply_in_session(scripts[e]); const double ms = (CACurrentMediaTime() - t0) * 1e3; const int calls = gCalls;
        bool still = CATransform3DIsIdentity(shown(p0).transform) && CATransform3DIsIdentity(shown(p0.subviews[7]).transform) && shown(p0.subviews[7]).opacity == 1;
        begin(); gScroll.contentOffset = CGPointMake(1.4 * W, 0); spin(.03);
        int moved = 0;
        for (UIView *v in [@[p0, p1] arrayByAddingObjectsFromArray:[p0.subviews arrayByAddingObjectsFromArray:p1.subviews]])
            moved += !CATransform3DIsIdentity(shown(v).transform) || shown(v).opacity < .99;
        gScroll.contentOffset = CGPointMake(2 * W, 0); settle();
        bool settled = p1.layer.speed == 1 && CATransform3DIsIdentity(shown(p1).transform) && CATransform3DIsIdentity(shown(p1.subviews[8]).transform);
        gScroll.contentOffset = CGPointMake(W, 0);
        CHECK(ok && still && moved && settled, "%s: %d layers move, %d calls, %.0f ms", scripts[e].UTF8String, moved, calls, ms);
    }
    if (!part || atoi(part) == 2) {
        CHECK(cylinder_apply_in_session(@"rweichler/Cube (inside)\nrweichler/Spin\nnobody/Nothing"), "two effects together, and a missing one is skipped");
        CHECK([cylinder_effect_summary(@"rweichler/Cube (inside)\nrweichler/Spin") isEqual:@"Cube (inside) + Spin"], "are named together");
    }

    if (!part || atoi(part) == 3) test_changes(p0);
    printf(gFailures ? "%d FAILED\n" : "all passed\n", gFailures);
    exit(gFailures != 0);
}

@interface Scene : UIResponder <UIWindowSceneDelegate> @end
@implementation Scene
- (void)scene:(UIScene *)s willConnectToSession:(id)a options:(id)o
{
    UIWindowScene *w = (id)s; w.sizeRestrictions.minimumSize = w.sizeRestrictions.maximumSize = CGSizeMake(440, 640);
    gWindow = [[UIWindow alloc] initWithWindowScene:w]; gWindow.rootViewController = [Root new]; [gWindow makeKeyAndVisible];
    [NSTimer scheduledTimerWithTimeInterval:.7 repeats:NO block:^(NSTimer *t) { test(); }];
}
@end
@interface App : UIResponder <UIApplicationDelegate> @end
@implementation App
- (UISceneConfiguration *)application:(id)a configurationForConnectingSceneSession:(UISceneSession *)s options:(id)o
{ UISceneConfiguration *c = [[UISceneConfiguration alloc] initWithName:nil sessionRole:s.role]; c.delegateClass = Scene.class; return c; }
@end
int main(int argc, char **argv) { setvbuf(stdout, 0, _IONBF, 0); gOut = @(getenv("OUT") ?: "/tmp"); @autoreleasepool { return UIApplicationMain(argc, argv, nil, @"App"); } }
