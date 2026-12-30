#!/usr/bin/env python3
"""A live session survives breaks that SpringBoard's run loop leaves early, still ends at the hold limit, and a lost one is closed once for all live tweaks. Runs the shipped C code."""
import pathlib, re, subprocess, tempfile
ROOT = pathlib.Path(__file__).resolve().parents[2]
D = (ROOT / "Cyanide/terminus/sources/krw/duo_milestone.m").read_text()
S = (ROOT / "Cyanide/SettingsViewController.m").read_text()
def fn(t, sig):
    i = t.index("\n" + sig); return t[i:t.index("\n}\n", i) + 3]
enum = D[D.index("enum {\n    RCDuoHoldBudgetSeconds"):]; enum = enum[:enum.index("};") + 2]
struct = D[D.index("typedef struct {\n    BOOL usable;"):]; struct = struct[:struct.index("} RCDuoGeneralRelease;") + 22]
SRC = r'''
#import <Foundation/Foundation.h>
#include <time.h>
#include <stdatomic.h>
#define RCLog(...) ((void)0)
typedef void (^krw_log_block_t)(NSString *); typedef int RCDuoPACSigner; typedef int RCDuoExceptionMessage;
enum { KRWDuoSessionLossNone, KRWDuoSessionLossHeldTooLong };
static _Atomic int gRCDuoTargetLoss; static BOOL gRCDuoHoldLimitActive; static uint64_t gRCDuoHeldSinceNs, now = 1000000000ULL;
static double part = 3; static BOOL queueRuns = YES; static int breaks;
#define clock_gettime_nsec_np(x) now
static double RCDuoHeldSeconds(void) { return (now - gRCDuoHeldSinceNs) / 1e9; }
static NSError *RCError(int c, NSString *t) { return [NSError errorWithDomain:@"t" code:c userInfo:nil]; }
static BOOL RCDuoTargetCheck(krw_log_block_t l, NSError **e, NSString *n) { return YES; }
static BOOL RCDuoRemoteMessage(RCDuoPACSigner *s, uint64_t t, uint64_t o, mach_port_t p, RCDuoExceptionMessage *m, BOOL *a, uint64_t fn, uint64_t r, const char *sel, int n, uint64_t arg, uint64_t b, uint64_t c, uint64_t d, uint64_t *out, krw_log_block_t l, NSError **e) {
    if (out) *out = !strcmp(sel, "isFinished") ? queueRuns : 7; return YES; }
static BOOL RCDuoRemotePhasePause(RCDuoPACSigner *s, uint64_t t, uint64_t o, mach_port_t p, RCDuoExceptionMessage *m, BOOL *a, double sec, uint64_t f, uint64_t g, uint64_t h, krw_log_block_t l, NSError **e, NSString *n) {
    breaks++; now += (uint64_t)(part * 1e9); return YES; }
''' + enum + "\n" + struct + fn(D, "static BOOL RCDuoGeneralReleaseHold(") + fn(D, "static double RCDuoHoldAllowed(") + r'''
static RCDuoGeneralRelease R;
static BOOL once(void) { now = gRCDuoHeldSinceNs + (uint64_t)(RCDuoHoldAllowed(&R) * 1e9) + 1000; BOOL active = NO; RCDuoExceptionMessage m; NSError *e = nil;
    return RCDuoGeneralReleaseHold(NULL, 0, 0, 0, &m, &active, &R, nil, &e); }
static void reset(void) { R = (RCDuoGeneralRelease){.usable = YES, .msgSendFn = 1, .operationClass = 1, .queueClass = 1}; gRCDuoTargetLoss = 0; gRCDuoHeldSinceNs = now; breaks = 0; part = 3; queueRuns = YES; }
int main(void) { @autoreleasepool {
    reset(); assert(RCDuoHoldAllowed(&R) == 12 && once() && RCDuoHeldSeconds() < 1 && R.usable && RCDuoHoldAllowed(&R) == 12);     // normal
    reset(); part = 0.01;                                              // left early: queued calls get a second, then it tries again
    for (int i = 0; i < 5; i++) { assert(once() && R.usable && RCDuoHeldSeconds() > 12 + i); assert(RCDuoHoldAllowed(&R) > RCDuoHeldSeconds() + 0.9); }
    part = 3; assert(once() && RCDuoHeldSeconds() < 1 && RCDuoHoldAllowed(&R) == 12 && gRCDuoTargetLoss == 0);   // served again: as new
    reset(); part = 0.01; int n = 0; while (once()) { assert(RCDuoHeldSeconds() < 45 && ++n < 60); }                // never served
    assert(gRCDuoTargetLoss == KRWDuoSessionLossHeldTooLong && RCDuoHeldSeconds() < 46 && n > 20);
    reset(); queueRuns = NO; assert(once() && !R.usable && breaks == 3 && RCDuoHoldAllowed(&R) == 45);                  // stuck queue: no more breaks
    assert(!once() && breaks == 3 && gRCDuoTargetLoss == KRWDuoSessionLossHeldTooLong && RCDuoHeldSeconds() < 46);
    puts("release retry ok"); } }
'''
with tempfile.TemporaryDirectory() as t:
    t = pathlib.Path(t); (t / "m.m").write_text(SRC)
    subprocess.run(["xcrun", "clang", "-fobjc-arc", "-Wno-everything", "-include", "assert.h", "-framework", "Foundation", t / "m.m", "-o", t / "t"], check=True)
    print(subprocess.run([t / "t"], check=True, capture_output=True, text=True).stdout.strip())
check = fn(S, "static void settings_live_session_lost_check(void)")
assert check.index("g_settings_actions_running) return;") < check.index("@synchronized (settings_rc_lock())") < check.index("settings_destroy_springboard_remote_call_locked_internal_ex(")
watch = fn(S, "static void settings_terminus_live_pump_watch_tick(uint64_t generation)")
assert watch.index("settings_live_session_lost_check();") < watch.index("settings_terminus_live_pump_refresh();")
print("lost session ok")
