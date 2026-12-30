#!/usr/bin/env python3
"""The cooperative signer thread sleeps between requests, still answers them, and
really ends, or parks, when asked;
and a break only counts once SpringBoard's main queue has run something."""
import pathlib, platform, re, subprocess, sys, tempfile

ROOT = pathlib.Path(__file__).resolve().parents[2]
text = (ROOT / "Cyanide/terminus/sources/krw/duo_milestone.m").read_text()
region = text.split("// BEGIN cooperative signer stop\n", 1)[1].split("// END cooperative signer stop")[0]

thread = text[text.index("static void *RCDuoCooperativePACThread("):]
wait = thread[:thread.index("uint64_t first =")]
assert "RCDuoCoopCheckStop(context);" in wait, "the signer never looks for a stop request"
loop = thread[:thread.index("\n}\n")]
assert "yield" not in loop and loop.count("RCDuoCoopSleep(RCDuoCoopIdleMs);") == 2, "it spins while idle"
destroy = text[text.index("static void RCDestroyPACSigner(RCDuoPACSigner *signer) {"):]
assert destroy.index("RCDuoCoopStop,") < destroy.index("free(signer->cooperative)")
for quarantined in ("pac_signer_quarantined=1", "PAC_SIGNER_PREFLIGHT quarantined=1"):
    assert "RCDuoParkPACSigner(" in text[text.index(quarantined):][:200], quarantined

release = text[text.index("static BOOL RCDuoGeneralReleaseHold("):]
release = release[:release.index("\n}\n")]
assert release.index('"addOperation:"') < release.index("RCDuoRemotePhasePause(") < release.index('"isFinished"')
assert "release->usable = served || returnedEarly;" in release and "if (served) gRCDuoHeldSinceNs" in release
value = lambda n: int(re.search(rf"{n} = (\d+)", text).group(1))
# Held, then every try unserved, then the limit: all inside the 60 s check-in.
assert value("RCDuoHoldBudgetSeconds") + value("RCDuoHoldReleaseSeconds") * value("RCDuoHoldReleaseTries") \
    < value("RCDuoHoldLimitSeconds") < 60
# The last break may start at the limit itself.
assert value("RCDuoHoldLimitSeconds") + value("RCDuoHoldReleaseSeconds") * value("RCDuoHoldReleaseTries") < 60
print("source order OK")

if platform.machine() != "arm64":
    sys.exit(0)
HARNESS = r'''
#include <assert.h>
#include <mach/mach.h>
#include <pthread.h>
#include <stdatomic.h>
#include <stdio.h>
#include <stdint.h>
#include <unistd.h>
#include <objc/objc.h>
typedef struct { _Atomic int phase; _Atomic uint32_t threadPort; } RCDuoCoopPACContext;
REGION
static void *spin(void *raw) {
    RCDuoCoopPACContext *c = raw;
    atomic_store(&c->threadPort, mach_thread_self());
    atomic_store(&c->phase, RCDuoCoopReady);
    for (;;) {                                                          // the shipped loop, without the signing
        while (atomic_load(&c->phase) != RCDuoCoopRun) { RCDuoCoopCheckStop(c); RCDuoCoopSleep(RCDuoCoopIdleMs); }
        atomic_store(&c->phase, RCDuoCoopDone);
        while (atomic_load(&c->phase) == RCDuoCoopDone) RCDuoCoopSleep(RCDuoCoopIdleMs);
    }
}
static mach_port_t start(RCDuoCoopPACContext *c) {
    pthread_t t; assert(!pthread_create(&t, NULL, spin, c)); pthread_detach(t);
    while (atomic_load(&c->phase) != RCDuoCoopReady) usleep(100);
    return atomic_load(&c->threadPort);
}
static int info(mach_port_t t, thread_basic_info_data_t *i) {
    mach_msg_type_number_t n = THREAD_BASIC_INFO_COUNT;
    return thread_info(t, THREAD_BASIC_INFO, (thread_info_t)i, &n);
}
static long used(thread_basic_info_data_t *i) {
    return (i->user_time.seconds + i->system_time.seconds) * 1000000L + i->user_time.microseconds + i->system_time.microseconds;
}
int main(void) {
    thread_basic_info_data_t a, b;
    static RCDuoCoopPACContext s, p, busy;
    mach_port_t t = start(&s);
    assert(!info(t, &a)); usleep(1000000); assert(!info(t, &b));
    assert(used(&b) - used(&a) < 50000);                                // idle: under 5% of a core
    for (int i = 0; i < 20; i++) {                                      // and every request answered within one 10 ms step
        atomic_store(&s.phase, RCDuoCoopRun);
        int tick = 0; while (atomic_load(&s.phase) != RCDuoCoopDone) { usleep(10000); assert(++tick < 20); }
        atomic_store(&s.phase, RCDuoCoopReady);
    }
    assert(RCDuoCoopRequest(&s, RCDuoCoopStop, RCDuoCoopStopped));
    usleep(100000); assert(info(t, &a) != KERN_SUCCESS);                // gone
    t = start(&p);
    assert(RCDuoCoopRequest(&p, RCDuoCoopPark, RCDuoCoopParked));
    usleep(50000); assert(!info(t, &a)); usleep(500000); assert(!info(t, &b));
    assert(used(&b) - used(&a) < 5000);                                 // alive, asleep
    atomic_store(&busy.phase, RCDuoCoopRun);                            // never answers
    assert(!RCDuoCoopRequest(&busy, RCDuoCoopStop, RCDuoCoopStopped) && atomic_load(&busy.phase) == RCDuoCoopRun);
    assert(!RCDuoCoopRequest(NULL, RCDuoCoopStop, RCDuoCoopStopped));
    puts("signer stop OK"); return 0;
}
'''
with tempfile.TemporaryDirectory() as tmp:
    c = pathlib.Path(tmp) / "t.m"
    c.write_text(HARNESS.replace("REGION", region))
    subprocess.run(["clang", "-Os", "-Wall", "-UNDEBUG", str(c), "-o", tmp + "/t"], check=True)
    sys.exit(subprocess.run([tmp + "/t"], timeout=30).returncode)
