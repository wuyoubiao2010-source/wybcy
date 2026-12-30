#!/usr/bin/env python3
"""LiveWP keeps running in SpringBoard after Cyanide closes.

The player and its layers are created in SpringBoard. This test checks that the
repair/sleep engine and its state also live there, that Cyanide's old host loop
is gone, and that a second session can still find, swap and remove the state
through the SpringBoard object graph.
"""
import pathlib
import shutil
import subprocess
import sys
import tempfile
import unittest

ROOT = pathlib.Path(__file__).resolve().parents[2]
CY = ROOT / "Cyanide"


def body(text, signature):
    start = text.index("\n" + signature)
    return text[start:text.index("\n}\n", start) + len("\n}\n")]


class LiveWPPersistentSourceTests(unittest.TestCase):
    @classmethod
    def setUpClass(cls):
        cls.settings = (CY / "SettingsViewController.m").read_text()
        cls.livewp = (CY / "tweaks/livewp.m").read_text()
        cls.livewp_h = (CY / "tweaks/livewp.h").read_text()

    def test_livewp_is_not_kept_alive_by_the_cyanide_host_loop(self):
        for symbol in (
            "settings_start_livewp_live_loop",
            "settings_resume_livewp_after_wake_async",
            "settings_pause_livewp_for_sleep_async",
            "settings_livewp_should_play",
            "settings_livewp_running",
            "settings_request_livewp_stop",
            "g_livewp_live_running",
            "g_livewp_live_stop_requested",
            "kLiveWPLiveIntervalUS",
        ):
            self.assertNotIn(symbol, self.settings)

        entry = (
            '{ kSettingsLiveWPEnabled, "LiveWP", NULL, '
            "settings_stop_livewp_registered, livewp_forget_remote_state, "
            "NULL, NO, NO },"
        )
        self.assertIn(entry, self.settings)

        background = body(
            self.settings,
            "void settings_application_did_enter_background(void)",
        )
        live_block = background[
            background.index("BOOL anyLiveLoopNeeded"):
            background.index("if (anyLiveLoopNeeded)")
        ]
        self.assertNotIn("kSettingsLiveWPEnabled", live_block)

        # The settings apply path still starts the springboard-side engine,
        # but it must not start a host-side pump afterwards.
        self.assertIn("livewp_apply_in_session();", self.settings)
        self.assertIn("livewp_stop_in_session();", self.settings)
        self.assertNotIn("livewp_pause_in_session();", self.settings)
        self.assertNotIn("livewp_resume_in_session();", self.settings)
        self.assertNotIn("livewp_repair_in_session();", self.settings)

    def test_state_and_engine_are_cyanide_independent_springboard_data(self):
        self.assertIn('kLiveWPStateKey = "cyanideLiveWPStateV1"', self.livewp)
        self.assertIn("objc_getAssociatedObject", self.livewp)
        self.assertIn("objc_setAssociatedObject", self.livewp)
        self.assertIn("livewp_install_persistent_engine", self.livewp)
        self.assertIn('"livewpTick"', self.livewp)
        self.assertIn("insertSublayer:below:", self.livewp)
        self.assertIn("SBCoverSheetWindow", self.livewp)
        self.assertIn("SBHomeScreenView", self.livewp)
        self.assertIn("screenIsOn", self.livewp)
        self.assertIn("isInScreenOffMode", self.livewp)
        self.assertIn("_protocol_getMethodTypeEncoding", self.livewp)
        self.assertIn("proto + 0x48", self.livewp)
        self.assertIn("livewp_clear_state", self.livewp)

        # Nothing in the engine executes Cyanide code in SpringBoard: no
        # blocks, no IMPs, no remote callbacks. The NSTimer target is the
        # JavaScript function, whose protocol metadata was built in SpringBoard.
        for forbidden in (
            "imp_implementationWithBlock",
            "method_setImplementation",
            "dispatch_async",
            "addObserverForName",
            "usingBlock",
            "^{",
            "__block",
        ):
            self.assertNotIn(forbidden, self.livewp)

    def test_video_swap_uses_the_persisted_springboard_player(self):
        self.assertIn("(void)livewp_load_host_state();", self.livewp)
        self.assertIn('livewp_state_store(state, "playerItem", newItem)', self.livewp)
        self.assertIn('livewp_state_store(state, "looper", newLooper)', self.livewp)
        self.assertIn("livewp_clear_state", self.livewp)


HARNESS_MAIN = r'''
#import <Foundation/Foundation.h>
#import <CoreGraphics/CoreGraphics.h>
#import <QuartzCore/QuartzCore.h>
#import <objc/runtime.h>
#import <objc/message.h>
#import <dlfcn.h>
#include <stdio.h>
#include <string.h>
#include <stdlib.h>
#import "tweaks/livewp.h"

@interface UIWindow : NSObject
@property (nonatomic) CGRect bounds;
@property (nonatomic, strong) CALayer *layer;
@property (nonatomic, copy) NSArray *subviews;
@end
@implementation UIWindow
@end
@interface SBCoverSheetWindow : UIWindow @end
@implementation SBCoverSheetWindow @end
@interface SBHomeScreenView : NSObject @end
@implementation SBHomeScreenView @end
@interface UIApplication : NSObject
@property (nonatomic, copy) NSArray *windows;
@end
@implementation UIApplication
+ (instancetype)sharedApplication {
    static UIApplication *s;
    if (!s) s = [UIApplication new];
    return s;
}
@end
@interface SBBacklightController : NSObject
@property (nonatomic) BOOL screenIsOn;
@end
@implementation SBBacklightController
+ (instancetype)sharedInstance {
    static SBBacklightController *s;
    if (!s) s = [SBBacklightController new];
    return s;
}
@end

uint64_t r_sel(const char *n) { return (uint64_t)sel_registerName(n); }
uint64_t r_class(const char *n) { return (uint64_t)objc_getClass(n); }
uint64_t r_alloc_str(const char *s) { return (uint64_t)strdup(s); }
void r_free(uint64_t p) { free((void *)p); }
uint64_t r_msg2(uint64_t o, const char *n, uint64_t a, uint64_t b,
                uint64_t c, uint64_t d) {
    return ((uint64_t (*)(uint64_t, SEL, uint64_t, uint64_t, uint64_t, uint64_t))
            objc_msgSend)(o, sel_registerName(n), a, b, c, d);
}
uint64_t r_msg2_main(uint64_t o, const char *n, uint64_t a, uint64_t b,
                     uint64_t c, uint64_t d) {
    return r_msg2(o, n, a, b, c, d);
}
uint64_t r_msg2_main_raw(uint64_t o, const char *n,
                         const void *a, size_t as,
                         const void *b, size_t bs,
                         const void *c, size_t cs,
                         const void *d, size_t ds) {
    SEL s = sel_registerName(n);
    NSMethodSignature *m = [(id)o methodSignatureForSelector:s];
    NSInvocation *i = [NSInvocation invocationWithMethodSignature:m];
    i.target = (id)o;
    i.selector = s;
    const void *v[] = { a, b, c, d };
    (void)as; (void)bs; (void)cs; (void)ds;
    for (NSUInteger k = 2; k < m.numberOfArguments; k++) {
        [i setArgument:(void *)v[k - 2] atIndex:k];
    }
    [i invoke];
    uint64_t r = 0;
    if (m.methodReturnLength == 8) [i getReturnValue:&r];
    return r;
}
uint64_t r_msg2_main_struct_ret(uint64_t o, const char *n, void *out,
                                size_t os,
                                const void *a0, size_t s0,
                                const void *a1, size_t s1,
                                const void *a2, size_t s2,
                                const void *a3, size_t s3) {
    (void)os; (void)a0; (void)s0; (void)a1; (void)s1;
    (void)a2; (void)s2; (void)a3; (void)s3;
    SEL s = sel_registerName(n);
    NSMethodSignature *m = [(id)o methodSignatureForSelector:s];
    NSInvocation *i = [NSInvocation invocationWithMethodSignature:m];
    i.target = (id)o;
    i.selector = s;
    [i invoke];
    if (out) [i getReturnValue:out];
    return 1;
}
uint64_t r_nsstr_retained(const char *s) {
    return (uint64_t)[[NSString alloc] initWithUTF8String:s];
}
uint64_t r_settle_us(uint32_t u) { (void)u; return 0; }
bool r_responds(uint64_t o, const char *n) {
    return o && [(id)o respondsToSelector:sel_registerName(n)];
}
bool r_is_objc_ptr(uint64_t p) { return p != 0; }
uint64_t r_dlsym_call(int t, const char *n,
                      uint64_t a, uint64_t b, uint64_t c, uint64_t d,
                      uint64_t e, uint64_t f, uint64_t g, uint64_t h) {
    (void)t;
    void *sym = dlsym(RTLD_DEFAULT, n);
    if (!sym) {
        fprintf(stderr, "missing symbol %s\n", n);
        abort();
    }
    return ((uint64_t (*)(uint64_t, uint64_t, uint64_t, uint64_t,
                          uint64_t, uint64_t, uint64_t, uint64_t))sym)
        (a, b, c, d, e, f, g, h);
}
bool remote_read(uint64_t p, void *b, uint64_t n) {
    memcpy(b, (const void *)p, (size_t)n);
    return true;
}
bool remote_read_string(uint64_t p, char *b, size_t n) {
    if (!p || !b || !n) return false;
    strlcpy(b, (const char *)p, n);
    return true;
}
bool remote_write(uint64_t p, const void *b, uint64_t n) {
    memcpy((void *)p, b, (size_t)n);
    return true;
}
bool remote_write64(uint64_t p, uint64_t v) {
    *(uint64_t *)p = v;
    return true;
}
bool remote_writeStr(uint64_t p, const char *s) {
    strcpy((char *)p, s);
    return true;
}
void log_user(const char *f, ...) {
    va_list ap;
    va_start(ap, f);
    vfprintf(stderr, f, ap);
    va_end(ap);
}

static int failures = 0;
static void check(int cond, const char *what) {
    if (!cond) {
        fprintf(stderr, "FAIL: %s\n", what);
        failures++;
    } else {
        fprintf(stderr, "ok: %s\n", what);
    }
}
static void spin(double seconds) {
    [[NSRunLoop currentRunLoop]
        runUntilDate:[NSDate dateWithTimeIntervalSinceNow:seconds]];
}
static CALayer *namedLayer(CALayer *root, NSString *name) {
    for (CALayer *l in root.sublayers) {
        if ([l.name isEqualToString:name]) return l;
    }
    return nil;
}
static UIWindow *makeWindow(BOOL home) {
    UIWindow *w = home ? [UIWindow new] : [SBCoverSheetWindow new];
    w.bounds = CGRectMake(0, 0, 390, 844);
    w.layer = [CALayer layer];
    w.layer.bounds = w.bounds;
    CALayer *content = [CALayer layer];
    content.name = @"content";
    [w.layer addSublayer:content];
    w.subviews = home ? @[[SBHomeScreenView new]] : @[];
    return w;
}

int main(void) {
    @autoreleasepool {
        setvbuf(stdout, NULL, _IONBF, 0);
        setvbuf(stderr, NULL, _IONBF, 0);
        NSString *video1 = @"/tmp/livewp-persistent-video1.mp4";
        NSString *video2 = @"/tmp/livewp-persistent-video2.mp4";
        [[NSData dataWithBytes:"not-a-real-video" length:16]
            writeToFile:video1 atomically:YES];
        [[NSData dataWithBytes:"another-video" length:13]
            writeToFile:video2 atomically:YES];
        [[NSUserDefaults standardUserDefaults] registerDefaults:@{
            @"LiveWPEnabled": @YES,
            @"LiveWPVideoPath": video1,
        }];

        UIWindow *home = makeWindow(YES);
        UIWindow *lock = makeWindow(NO);
        UIApplication.sharedApplication.windows = @[home, lock];
        SBBacklightController.sharedInstance.screenIsOn = YES;

        check(livewp_apply_in_session(),
              "apply builds the player and SpringBoard engine");
        CALayer *homeVideo = namedLayer(home.layer, @"CyanideLiveWPHomeV1");
        CALayer *lockVideo = namedLayer(lock.layer, @"CyanideLiveWPLockV1");
        check(homeVideo != nil, "home video layer attached");
        check(lockVideo != nil, "lock video layer attached");
        check(homeVideo && [home.layer.sublayers indexOfObject:homeVideo] == 0,
              "home video is at index 0");
        check(lockVideo && [lock.layer.sublayers indexOfObject:lockVideo] == 0,
              "lock video is at index 0");

        spin(2.8);
        check(namedLayer(home.layer, @"CyanideLiveWPHomeV1") != nil,
              "engine timer keeps the home layer attached");

        livewp_forget_remote_state();
        spin(2.8);
        check(namedLayer(home.layer, @"CyanideLiveWPHomeV1") != nil,
              "engine works without Cyanide host globals");

        SBBacklightController.sharedInstance.screenIsOn = NO;
        spin(2.8);
        homeVideo = namedLayer(home.layer, @"CyanideLiveWPHomeV1");
        lockVideo = namedLayer(lock.layer, @"CyanideLiveWPLockV1");
        check(homeVideo.hidden && lockVideo.hidden,
              "screen off pauses and hides both layers");

        SBBacklightController.sharedInstance.screenIsOn = YES;
        spin(2.8);
        homeVideo = namedLayer(home.layer, @"CyanideLiveWPHomeV1");
        lockVideo = namedLayer(lock.layer, @"CyanideLiveWPLockV1");
        check(homeVideo && !homeVideo.hidden,
              "screen on shows the home layer");
        check(lockVideo && !lockVideo.hidden,
              "screen on shows the lock layer");

        UIWindow *home2 = makeWindow(YES);
        UIWindow *lock2 = makeWindow(NO);
        UIApplication.sharedApplication.windows = @[home2, lock2];
        spin(2.8);
        check(namedLayer(home2.layer, @"CyanideLiveWPHomeV1") != nil,
              "new home window is discovered");
        check(namedLayer(lock2.layer, @"CyanideLiveWPLockV1") != nil,
              "new lock window is discovered");
        check(namedLayer(home.layer, @"CyanideLiveWPHomeV1") == nil,
              "home layer left the old window");
        check(namedLayer(lock.layer, @"CyanideLiveWPLockV1") == nil,
              "lock layer left the old window");

        [[NSUserDefaults standardUserDefaults] setObject:video2
                                                   forKey:@"LiveWPVideoPath"];
        livewp_forget_remote_state();
        check(livewp_swap_video_in_session(video2),
              "swap finds the SpringBoard state without host globals");
        spin(2.8);
        check(namedLayer(home2.layer, @"CyanideLiveWPHomeV1") != nil,
              "swap keeps the home layer attached");

        livewp_forget_remote_state();
        check(livewp_stop_in_session(),
              "stop finds and removes the SpringBoard state");
        check(namedLayer(home2.layer, @"CyanideLiveWPHomeV1") == nil,
              "home layer removed on stop");
        check(namedLayer(lock2.layer, @"CyanideLiveWPLockV1") == nil,
              "lock layer removed on stop");
        spin(2.8);
        check(namedLayer(home2.layer, @"CyanideLiveWPHomeV1") == nil,
              "stopped engine does not reattach");

        if (failures) {
            fprintf(stderr, "%d failures\n", failures);
            return 1;
        }
        printf("all LiveWP persistence checks passed\n");
    }
    return 0;
}
'''


class LiveWPCompiledHarnessTests(unittest.TestCase):
    @unittest.skipUnless(sys.platform == "darwin", "needs macOS AVFoundation")
    def test_springboard_engine_survives_cyanide_state_loss(self):
        with tempfile.TemporaryDirectory() as tmp:
            base = pathlib.Path(tmp)
            (base / "tweaks").mkdir()
            (base / "TaskRop").mkdir()
            for name in ("livewp.m", "livewp.h", "remote_objc.h"):
                shutil.copy(CY / "tweaks" / name, base / "tweaks" / name)
            (base / "TaskRop/RemoteCall.h").write_text(
                "#ifndef RemoteCall_h\n"
                "#define RemoteCall_h\n"
                "#import <stdint.h>\n"
                "#import <stdbool.h>\n"
                "#import <stddef.h>\n"
                "#ifdef __OBJC__\n"
                "#import <Foundation/Foundation.h>\n"
                "@class RemoteCallSession;\n"
                "#endif\n"
                "bool remote_read(uint64_t, void *, uint64_t);\n"
                "bool remote_read_string(uint64_t, char *, size_t);\n"
                "bool remote_write(uint64_t, const void *, uint64_t);\n"
                "bool remote_write64(uint64_t, uint64_t);\n"
                "bool remote_writeStr(uint64_t, const char *);\n"
                "#endif\n"
            )
            (base / "main.m").write_text(HARNESS_MAIN)
            exe = base / "livewp-test"
            subprocess.run(
                [
                    "clang", "-fno-objc-arc", "-I", str(base),
                    "-framework", "Foundation",
                    "-framework", "JavaScriptCore",
                    "-framework", "QuartzCore",
                    "-framework", "AVFoundation",
                    str(base / "main.m"),
                    str(base / "tweaks/livewp.m"),
                    "-o", str(exe),
                ],
                check=True,
                capture_output=True,
                text=True,
            )
            run = subprocess.run(
                [str(exe)], capture_output=True, text=True, timeout=60
            )
            self.assertEqual(
                run.returncode, 0,
                run.stdout + "\n" + run.stderr,
            )
            self.assertIn("all LiveWP persistence checks passed", run.stdout)


if __name__ == "__main__":
    unittest.main()
