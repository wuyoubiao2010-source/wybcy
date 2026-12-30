#!/usr/bin/env python3
"""FastLockX Lite installs and pulses with both names of the screen-on method.

iOS 27.2.1 renamed -[SBUIBiometricResource noteScreenWillTurnOn] to
noteScreenWillTurnOnFromSource:. The tweak's own code runs here against stand-in
SpringBoard classes in this process, with the remote calls made locally.
"""
import pathlib, shutil, subprocess, sys, tempfile
if sys.platform != "darwin":
    print("skip: needs macOS"); sys.exit(0)
ROOT = pathlib.Path(__file__).resolve().parents[2]
HEADER = r'''
#import <Foundation/Foundation.h>
#include <stdbool.h>
#define R_TIMEOUT 5
uint64_t r_sel(const char *); uint64_t r_class(const char *); uint64_t r_alloc_str(const char *); void r_free(uint64_t);
uint64_t r_msg2(uint64_t, const char *, uint64_t, uint64_t, uint64_t, uint64_t);
uint64_t r_msg2_main(uint64_t, const char *, uint64_t, uint64_t, uint64_t, uint64_t);
uint64_t r_msg2_main_raw(uint64_t, const char *, const void *, size_t, const void *, size_t, const void *, size_t, const void *, size_t);
uint64_t r_cfstr(const char *); uint64_t r_nsstr_retained(const char *);
bool r_responds(uint64_t, const char *); bool r_is_objc_ptr(uint64_t); uint64_t r_ivar_value(uint64_t, const char *);
uint64_t r_dlsym_call(int, const char *, uint64_t, uint64_t, uint64_t, uint64_t, uint64_t, uint64_t, uint64_t, uint64_t);
bool remote_read(uint64_t, void *, uint64_t); bool remote_read_string(uint64_t, char *, size_t);
bool remote_write(uint64_t, const void *, size_t); bool remote_write64(uint64_t, uint64_t);
'''
MAIN = r'''
#import "tweaks/remote_objc.h"
#import "tweaks/experimental/fastlockx_lite.h"
#import <objc/runtime.h>
#import <objc/message.h>
#include <dlfcn.h>
uint64_t r_sel(const char *n) { return (uint64_t)sel_registerName(n); }
uint64_t r_class(const char *n) { return (uint64_t)objc_getClass(n); }
uint64_t r_alloc_str(const char *s) { return (uint64_t)strdup(s); }
void r_free(uint64_t p) { free((void *)p); }
uint64_t r_msg2(uint64_t o, const char *n, uint64_t a, uint64_t b, uint64_t c, uint64_t d) {
    return ((uint64_t (*)(uint64_t, SEL, uint64_t, uint64_t, uint64_t, uint64_t))objc_msgSend)(o, sel_registerName(n), a, b, c, d); }
uint64_t r_msg2_main(uint64_t o, const char *n, uint64_t a, uint64_t b, uint64_t c, uint64_t d) { return r_msg2(o, n, a, b, c, d); }
uint64_t r_msg2_main_raw(uint64_t o, const char *n, const void *a, size_t as, const void *b, size_t bs, const void *c, size_t cs, const void *d, size_t ds) {
    SEL s = sel_registerName(n); NSMethodSignature *m = [(id)o methodSignatureForSelector:s];
    NSInvocation *i = [NSInvocation invocationWithMethodSignature:m]; i.target = (id)o; i.selector = s;
    const void *v[] = {a, b, c, d};
    for (NSUInteger k = 2; k < m.numberOfArguments; k++) [i setArgument:(void *)v[k - 2] atIndex:k];
    [i invoke]; uint64_t r = 0; if (m.methodReturnLength == 8) [i getReturnValue:&r]; return r; }
uint64_t r_cfstr(const char *s) { return (uint64_t)[[NSString alloc] initWithUTF8String:s]; }
uint64_t r_nsstr_retained(const char *s) { return r_cfstr(s); }
bool r_responds(uint64_t o, const char *n) { return [(id)o respondsToSelector:sel_registerName(n)]; }
bool r_is_objc_ptr(uint64_t p) { return p != 0; }
uint64_t r_ivar_value(uint64_t o, const char *n) { return 0; }
uint64_t r_dlsym_call(int t, const char *n, uint64_t a, uint64_t b, uint64_t c, uint64_t d, uint64_t e, uint64_t f, uint64_t g, uint64_t h) {
    return ((uint64_t (*)(uint64_t, uint64_t, uint64_t, uint64_t, uint64_t, uint64_t, uint64_t, uint64_t))dlsym(RTLD_DEFAULT, n))(a, b, c, d, e, f, g, h); }
bool remote_read(uint64_t p, void *b, uint64_t n) { memcpy(b, (const void *)p, (size_t)n); return true; }
bool remote_read_string(uint64_t p, char *b, size_t n) { if (!p || !b || !n) return false; strlcpy(b, (const char *)p, n); return true; }
bool remote_write(uint64_t p, const void *b, size_t n) { memcpy((void *)p, b, n); return true; }
bool remote_write64(uint64_t p, uint64_t v) { *(uint64_t *)p = v; return true; }
void log_user(const char *f, ...) {}

static int off, on, unlocks; static bool badSource, badUnlock;
static BOOL gMockAuthed = NO;
static BOOL gMockLocked = YES;
static BOOL gMockPresented = YES;
#define SHARED + (instancetype)sharedInstance { static id s; if (!s) s = [self new]; return s; }
#if defined(JSC_AUTO_SCROLL)
@interface SBFUserAuthenticationController : NSObject @end
@implementation SBFUserAuthenticationController SHARED
- (BOOL)isAuthenticated { return gMockAuthed; }
@end
@interface SBCoverSheetPresentationManager : NSObject @end
@implementation SBCoverSheetPresentationManager SHARED
- (BOOL)isPresented { return gMockPresented; }
- (void)setCoverSheetPresented:(BOOL)p animated:(BOOL)a withCompletion:(id)c { if (!p) { gMockPresented = NO; gMockLocked = NO; } }
@end
#elif defined(JSC_IOS27_LAYOUT)
@interface SBFUserAuthenticationController : NSObject @end
@implementation SBFUserAuthenticationController
// iOS 27 layout: no +sharedInstance on SBFUserAuthenticationController
- (BOOL)isAuthenticated { return gMockAuthed; }
@end
@interface SBLockScreenBiometricAuthenticationCoordinator : NSObject @end
@implementation SBLockScreenBiometricAuthenticationCoordinator SHARED
- (BOOL)isAuthenticated { return gMockAuthed; }
@end
@interface SBCoverSheetPresentationManager : NSObject @end
@implementation SBCoverSheetPresentationManager
+ (instancetype)sharedInstanceForMainDisplayIfExists { static id s; if (!s) s = [self new]; return s; }
- (BOOL)isCoverSheetPresented { return gMockPresented; }
- (void)setCoverSheetPresented:(BOOL)p animated:(BOOL)a withCompletion:(id)c { if (!p) { gMockPresented = NO; gMockLocked = NO; } }
@end
#endif
@interface SBLockScreenManager : NSObject @end
@implementation SBLockScreenManager SHARED
- (BOOL)isUILocked { return gMockLocked; }
- (BOOL)isLockScreenVisible { return gMockLocked; }
- (BOOL)isUIUnlocking { return NO; }
#ifdef JSC_IOS27_LAYOUT
- (id)biometricAuthenticationCoordinator { return [SBLockScreenBiometricAuthenticationCoordinator sharedInstance]; }
- (BOOL)biometricAuthenticationCoordinator:(id)coord requestsUnlockWithIntent:(long long)intent {
    if (!gMockAuthed) { badUnlock = true; return NO; }
    unlocks++; gMockLocked = NO; gMockPresented = NO; return YES;
}
#elif defined(JSC_AUTO_SCROLL)
- (BOOL)unlockUIFromSource:(int)src withOptions:(id)opts {
    if (!gMockAuthed) { badUnlock = true; return NO; }
    unlocks++;
    gMockLocked = NO;
    gMockPresented = NO;
    return YES;
}
#else
- (BOOL)_attemptUnlockWithPasscode:(id)p mesa:(BOOL)m finishUIUnlock:(BOOL)f { unlocks++; badUnlock |= p || !m || !f; return YES; }
#endif
@end
@interface SBUIBiometricResource : NSObject @end
@implementation SBUIBiometricResource SHARED
- (BOOL)isMatchingEnabled { return YES; }
- (BOOL)isMatchingAllowed { return YES; }
- (unsigned long long)biometricLockoutState { return 0; }
- (void)noteScreenDidTurnOff { off++; }
#if defined(OLD_NAME)
- (void)noteScreenWillTurnOn { on++; }
#elif defined(NEW_NAME) || defined(JSC_AUTO_SCROLL) || defined(JSC_IOS27_LAYOUT)
- (void)noteScreenWillTurnOnFromSource:(long long)s { on++; badSource |= s != 0; }
#endif
@end
static void run(double s) { [[NSRunLoop currentRunLoop] runUntilDate:[NSDate dateWithTimeIntervalSinceNow:s]]; }
int main(void) { @autoreleasepool {
    setvbuf(stdout, NULL, _IONBF, 0);
    setvbuf(stderr, NULL, _IONBF, 0);
    FastLockXLiteConfig c = {.pulseBiometricRetry = true, .attemptUnlock = true, .retryIntervalSeconds = 0.3};
    bool ok = fastlockx_lite_enable_always_on_in_session(c);
#if !defined(OLD_NAME) && !defined(NEW_NAME) && !defined(JSC_AUTO_SCROLL) && !defined(JSC_IOS27_LAYOUT)
    return ok ? 1 : 0;
#endif
    if (!ok) return 2;
#if defined(JSC_AUTO_SCROLL) || defined(JSC_IOS27_LAYOUT)
    run(0.5);
    if (unlocks != 0 || badUnlock) { fprintf(stderr, "early unlock while unauthed unlocks=%d\n", unlocks); return 31; }
    gMockAuthed = YES;
    [[NSNotificationCenter defaultCenter] postNotificationName:@"SBFUserAuthenticationStateDidChangeNotification" object:nil];
    run(0.35);
    if (unlocks < 1 || gMockLocked || gMockPresented || badUnlock) {
        fprintf(stderr, "auto-scroll failed unlocks=%d locked=%d presented=%d\n", unlocks, gMockLocked, gMockPresented);
        return 32;
    }
    if (!fastlockx_lite_disable_always_on_in_session()) return 33;
    return 0;
#else
    run(2.8);
    if (off < 2 || on < 2 || unlocks < 1 || badSource || badUnlock) { fprintf(stderr, "off=%d on=%d unlocks=%d\n", off, on, unlocks); return 3; }
    [[NSNotificationCenter defaultCenter] postNotificationName:@"SBLockScreenManagerUnlockAnimationDidFinish" object:nil];
    int o = off, n = on, u = unlocks; run(1.6);
    if (o != off || n != on || u != unlocks) return 4;
    if (!fastlockx_lite_disable_always_on_in_session()) return 5;
    return 0;
#endif
} }
'''
with tempfile.TemporaryDirectory() as tmp:
    t = pathlib.Path(tmp); (t / "tweaks/experimental").mkdir(parents=True)
    for ext in "hm":
        shutil.copy(ROOT / f"Cyanide/tweaks/experimental/fastlockx_lite.{ext}", t / "tweaks/experimental")
    (t / "tweaks/remote_objc.h").write_text("#pragma once\n" + HEADER)
    (t / "LogTextView.h").write_text("void log_user(const char *f, ...);\n")
    (t / "main.m").write_text(MAIN)
    for name in ("OLD_NAME", "NEW_NAME", "NO_NAME", "JSC_AUTO_SCROLL", "JSC_IOS27_LAYOUT"):
        fw = ["-framework", "Foundation"]
        if name in ("JSC_AUTO_SCROLL", "JSC_IOS27_LAYOUT"):
            fw += ["-framework", "JavaScriptCore"]
        subprocess.run(["clang", "-fno-objc-arc", "-w", f"-D{name}", "-I", tmp, str(t / "main.m"),
                        str(t / "tweaks/experimental/fastlockx_lite.m"), *fw, "-o", str(t / name)], check=True)
        r = subprocess.run([str(t / name)], capture_output=True, text=True)
        assert r.returncode == 0, (name, r.returncode, r.stdout, r.stderr)
print("ok FastLockX Lite works with both screen-on names and JSC Face ID auto-scroll")
