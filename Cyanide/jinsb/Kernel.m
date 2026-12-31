// Kernel.m - the kernel side of the injector: the calls Inject.m needs, on Cyanide's Terminus backend.
//
// jinsb opened its own Terminus session here (terminus/krw + sandbox_token + kpf). In Cyanide those live in
// kexploit/kernel_session + terminus_backend + terminus_sbx, so this file only wraps them: open a session when
// none is open, take the read-write sandbox extensions for "/" and "/private/var" (the call pumps are files in
// /private/var/tmp), run `hook` with fast kernel I/O open, then close what it opened.
#import "Kernel.h"
#import "../kexploit/kernel_session.h"
#import "../kexploit/terminus_backend.h"
#import "../kexploit/kutils.h"
#import "../kexploit/terminus_sbx.h"
#import "../kexploit/offsets.h"
#import "../kexploit/krw.h"
#import "../terminus/sources/krw/krw.h"
#import "../terminus/sources/krw/krw_private.h"
#import <UIKit/UIKit.h>
#include <unistd.h>

extern void app_log(const char *line);
static void L(NSString *f, ...) { va_list ap; va_start(ap, f); NSString *s = [[NSString alloc] initWithFormat:f arguments:ap]; va_end(ap); app_log(s.UTF8String); }

static uint64_t gBase, gSlide; static uint64_t gProc, gTask; static int gSocket, gBulk, gCloseSession; static uint64_t gHeapAnchor; static double gT0;

uint64_t fc_strip(uint64_t pointer) {
    register uint64_t x0 __asm__("x0") = pointer; __asm__(".long 0xdac147e0" : "+r"(x0));      // xpacd x0
    return x0;
}
// A read of an address that is not kernel memory is a panic ("kaddr not in kernel"), and an address is only as good
// as the structure offset or pointer decoding it came from. On kernels with 39-bit addresses (A13 ... A17: the image
// at 0xfffffff0..., the zone map 24 to 64 GB wide) nothing is read outside the image and 96 GB around this app's
// own proc; a wrongly decoded pointer there is 256 GB off. Kernels with 47-bit addresses spread their heap over
// hundreds of GB, so there only the address range itself is checked.
int fc_kernel_39bit(void) { return (gBase >> 40) == 0xffffff; }
static int addr_ok(uint64_t a) {
    uint64_t v = a | 0xff00000000000000ull, base = gBase | 0xff00000000000000ull, heap = gHeapAnchor | 0xff00000000000000ull;
    if (v >= base - 0x4000000ull && v < base + 0x10000000ull) return 1;
    if (fc_kernel_39bit() && gHeapAnchor) return (v > heap ? v - heap : heap - v) < (96ull << 30);       // (a sum would wrap: the heap is near the top)
    return v >= 0xfffffe0000000000ull && v < 0xfffffffffffff000ull;
}
int fc_kread(uint64_t address, void *out, uint32_t size) {
    if (!gBase) return -1;
    if (!addr_ok(address) || !addr_ok(address + size - 1)) {
        static int said; if (said++ < 4) L(@"[K] read of 0x%llx refused: not an address of kernel memory", address);
        return -1;
    }
    return terminus_backend_read(address, out, size) == 0 ? 0 : -1;
}
static int kptr(uint64_t p) { uint64_t u = p | 0x0f00000000000000ull; return u >= 0xfffffe0000000000ull && u < 0xfffffffffffff000ull; }

int fc_kwrite64(const char *what, uint64_t address, uint64_t value, int live) {
    uint64_t old = 0, now = 0;
    if ((address & 7) || fc_kread(address, &old, 8)) { L(@"[K] %s: cannot read 0x%llx", what, address); return -1; }
    if (old == value) return 0;
    for (int attempt = 0; attempt < 3; attempt++) {
        // socket carrier: one direct eight-byte copy
        int s;
        if (gSocket) s = terminus_backend_write(address, &value, 8);
        else if (!value) s = terminus_backend_kwrite64_exact(address, 0);
        else if (value > old) s = terminus_backend_kmax64(address, value);
        else s = terminus_backend_kwrite64_exact(address, value);
        if (s != 0) { L(@"[K] %s: store at 0x%llx failed (%d)", what, address, s); return -1; }
        if (live) return 0;
        // a store can become visible a little after the call returns
        for (int i = 0; i < 40; i++) { if (fc_kread(address, &now, 8)) return -1; if (now == value) return 0; usleep(5000); }
        L(@"[K] %s: 0x%llx reads 0x%llx, wanted 0x%llx (was 0x%llx), attempt %d", what, address, now, value, old, attempt);
        old = now;
    }
    return -1;
}
uint64_t fc_proc(void) { return gProc; }
uint64_t fc_task(void) { return gTask; }

int kernel_run(void (*hook)(void)) {
    double t0 = CFAbsoluteTimeGetCurrent(); gT0 = t0; int rc = -1;
    // Ask for background time so that leaving the app does not suspend it half-way through the session.
    UIApplication *app = UIApplication.sharedApplication; __block UIBackgroundTaskIdentifier task = UIBackgroundTaskInvalid;
    task = [app beginBackgroundTaskWithName:@"jinsb kernel session" expirationHandler:^{
        app_log("[K] background time is over while the kernel session is open");
        [app endBackgroundTask:task]; task = UIBackgroundTaskInvalid; }];
    gBase = gSlide = 0; gProc = gTask = 0; gHeapAnchor = 0; gSocket = gBulk = 0; gCloseSession = 0;
    do {
        if (!terminus_backend_is_active() || !terminus_backend_is_ready()) {
            if (kernel_session_start() != 0) { L(@"[K] RESULT: kernel read/write not available"); break; }
            gCloseSession = 1;
        }
        uint64_t base = terminus_backend_kernel_base(), slide = terminus_backend_kernel_slide();
        if (!base || !is_kaddr_valid(base)) { L(@"[K] RESULT: invalid kernel base 0x%llx", base); break; }
        gBase = base; gSlide = slide; gSocket = krw_uses_socket_carrier() ? 1 : 0;
        L(@"[K] %.1f s: kernel read/write ready (slide 0x%llx, %s carrier)", CFAbsoluteTimeGetCurrent() - t0, gSlide, gSocket ? "socket" : "ANE");
        if (!gSocket && !krw_kread_bulk_session_active()) {
            if (krw_kread_bulk_session_begin() == 0) gBulk = 1;
            else L(@"[K] note: fast kernel reads are not available (%@)", krw_last_error());
        }
        NSString *why = nil;
        if (!terminus_sbx_escape(&why)) { L(@"[K] RESULT: no sandbox extension for the data volume (%@)", why ?: @"unknown"); break; }
        L(@"[K] %.1f s: read-write sandbox extensions ready", CFAbsoluteTimeGetCurrent() - t0);
        kutils_reset_self_cache();
        uint64_t proc = proc_self(), own = task_self();
        if (!proc || !kptr(proc) || !own || !kptr(own)) { L(@"[K] RESULT: own proc / task not found (proc 0x%llx task 0x%llx)", proc, own); break; }
        gProc = proc; gTask = own; gHeapAnchor = proc;
        L(@"[K] %.1f s: proc 0x%llx task 0x%llx", CFAbsoluteTimeGetCurrent() - t0, gProc, gTask);
        hook(); rc = 0;
    } while (0);
    if (gBulk) { krw_kread_bulk_session_end(); gBulk = 0; }
    if (gCloseSession) { kernel_session_shutdown(); kutils_reset_self_cache(); }
    gBase = gSlide = gProc = gTask = 0; gHeapAnchor = 0; gSocket = 0;
    L(@"[K] %.1f s: kernel session closed", CFAbsoluteTimeGetCurrent() - t0);
    if (task != UIBackgroundTaskInvalid) [app endBackgroundTask:task];
    return rc;
}

static void selftest_hook(void) {
    static uint8_t a[0x400], b[0x400]; double t0 = CFAbsoluteTimeGetCurrent();
    int bad = fc_kread(gTask & ~0xfull, a, sizeof a) || fc_kread(gTask & ~0xfull, b, sizeof b);
    L(@"[K] self test: 2 x 0x400 bytes of the own task in %.0f ms (%d qwords differ between the two reads)", (CFAbsoluteTimeGetCurrent() - t0) * 1e3, ({ int d = 0; for (int i = 0; i < 0x400; i += 8) d += memcmp(a + i, b + i, 8) != 0; d; }));
    L(@"[K] RESULT: kernel self test %s (task - proc = 0x%llx)", bad ? "FAILED" : "passed", gTask - gProc);
}
int kernel_selftest(void) { return kernel_run(selftest_hook); }
