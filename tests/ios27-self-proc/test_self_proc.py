#!/usr/bin/env python3
"""Cyanide finds its own process through the kernel's PID hash (#48, #155).

Runs the real lookup on simulated kernel memory. The descriptor, table, index
and record addresses come from an iPhone 12 Pro log (24A446).
"""
import pathlib
import subprocess
import tempfile

ROOT = pathlib.Path(__file__).resolve().parents[2]
KX = ROOT / "Cyanide/kexploit"

C = r'''
#include <assert.h>
#include <stdio.h>
#include <string.h>
#include "terminus_proc_lookup.h"
#include "xpaci_part.h"
bool gKernelUsesMTE;
static bool wide42;
typedef struct { uint64_t a, v; } W;
static W w[64]; static int n, reads;
static void put(uint64_t a, uint64_t v) { w[n].a = a; w[n++].v = v; }
static bool rd(uint64_t a, void *o, size_t s) {
    reads++;
    for (int i = 0; i < n; i++) if (w[i].a == a) { memcpy(o, &w[i].v, s); return true; }
    return false;
}
static bool valid(uint64_t a) {
    uint64_t v = kptr_untag_for_range_check(a);
    if (wide42) return v >= 0xFFFFFE0000000000ULL && v <= 0xFFFFFEFFFFFFFFFFULL;
    return gKernelUsesMTE ? v >= 0xFFFFFE0000000000ULL && v <= 0xFFFFFEFFFFFFFFFFULL
                          : v >= 0xFFFFFFC000000000ULL && v <= 0xFFFFFFF7FFFFFFFFULL;
}
static const TerminusProcReader R = { rd, kptr_strip, valid };
#define FIND(pid) terminus_proc_in_pid_hash(&R, D, 0x60, pid)
int main(void) {
    uint64_t D = 0xfffffff02ad56f88ULL, T = 0xffffffdfc1ca9000ULL, P = 0xffffffdfc29f1600ULL;
    // Values from the log.
    assert((terminus_pid_hash(41014) & 0x1ff) == 0x1cb);
    assert((terminus_pid_hash(29430) & 0x1ff) == 0x14);
    put(D, 0xff37ffdfc1ca9000ULL); put(T + 0x1cb * 8, P + 0xa0); put(P + 0x60, 41014);
    assert(FIND(41014) == P && reads == 3);
    assert(FIND(29430) == 0 && FIND(0) == 0);                     // bucket unreadable, no PID
    // A collision: another PID first, ours behind it.
    n = 0; uint64_t Q = P + 0x2000;
    put(D, 0xff37ffdfc1ca9000ULL); put(T + 0x1cb * 8, Q + 0xa0);
    put(Q + 0x60, 7); put(Q + 0xa0, P + 0xa0); put(P + 0x60, 41014);
    assert(FIND(41014) == P);
    w[4].v = 8; put(P + 0xa0, 0); assert(FIND(41014) == 0);       // end of chain, not there
    w[5].v = Q + 0xa0; reads = 0;                                 // a looping chain ends
    assert(FIND(41014) == 0 && reads < 200);
    // Bad descriptors and links are never followed.
    n = 0; put(D, 0xff10ffdfc1ca9000ULL); reads = 0; assert(FIND(41014) == 0 && reads == 1);
    n = 0; put(D, 0xff37000000001000ULL); reads = 0; assert(FIND(41014) == 0 && reads == 1);
    n = 0; put(D, 0xff37ffdfc1ca9000ULL); put(T + 0x1cb * 8, 0x4141414141414140ULL);
    reads = 0; assert(FIND(41014) == 0 && reads == 2);
    assert(terminus_proc_in_pid_hash(&R, 0, 0x60, 41014) == 0);
    // MTE kernels: the table's and the record's tags have to be kept.
    n = 0; gKernelUsesMTE = true; D = 0xfffffe002b883948ULL;
    uint64_t MT = 0xf3fffe1000100000ULL, MP = 0xfafffe1000200600ULL;
    put(D, 0xf337fe1000100000ULL | 0x0000fe0000000000ULL); put(MT + 0x1cb * 8, MP + 0xa0); put(MP + 0x60, 41014);
    assert(FIND(41014) == MP);
    // M1 iPad Air 5: 42-bit, no MTE, 0xfffffe... kernel addresses.
    n = 0; gKernelUsesMTE = false; wide42 = true; D = 0xfffffe000b5b3288ULL;
    uint64_t M1T = 0xfffffe1000100000ULL, M1P = 0xfffffe1000200600ULL;
    put(D, 0xff37fe1000100000ULL); put(M1T + 0x1cb * 8, M1P + 0xa0); put(M1P + 0x60, 41014);
    assert(FIND(41014) == M1P);
    puts("lookup ok"); return 0;
}
'''
xp = (KX / "xpaci.h").read_text()
start = xp.index("extern bool gKernelUsesMTE;")
end = xp.index("}", xp.index("static inline uint64_t kptr_untag_for_range_check")) + 1
with tempfile.TemporaryDirectory() as t:
    t = pathlib.Path(t)
    # Match the production XPACI result for the address shapes under test.
    xpaci = (
        "static uint64_t xpaci(uint64_t a) {\n"
        "    if ((a & 0xFFFFFF0000000000ULL) == 0xFFFFFF0000000000ULL) return a;\n"
        "    uint64_t v = a & 0x3FFFFFFFFFFULL;\n"
        "    if (v & (1ULL << 41)) v |= 0xFFFFFC0000000000ULL;\n"
        "    return v;\n"
        "}\n"
    )
    (t / "xpaci_part.h").write_text(xpaci + xp[start:end] + "\n")
    (t / "m.c").write_text(C)
    subprocess.run(["clang", "-Wall", "-Werror", "-fsanitize=address,undefined", "-I", str(KX), "-I", str(t),
                    str(t / "m.c"), "-o", str(t / "m")], check=True)
    subprocess.run([str(t / "m")], check=True)

k = (KX / "kutils.m").read_text()
self_proc = k[k.index("uint64_t proc_self(void) {"):k.index("uint64_t task_self(void)")]
# Hash first, the older list walks only when it finds nothing.
assert self_proc.index("kutils_proc_from_pid_hash(getpid())") < self_proc.index("terminus_backend_kernproc_global()") \
    < self_proc.index("terminus_backend_allproc()")
b = (KX / "terminus_backend.m").read_text()
f = b[b.index("uint64_t terminus_backend_pid_hash_descriptor(void)"):]
assert "gTerminusHelperClient || !terminus_backend_is_active()" in f[:f.index("}")]
# Same hash and link offset as the core.
core = (ROOT / "Cyanide/terminus/sources/krw/rc_layout.m").read_text()
for value in ("0x7feb352d", "0x846ca68b", "RCProcPIDHashLinkOffset = 0xa0"):
    assert value in core

# The real proc_find and name lookup, on a small simulated process list:
# app (41014) <-> SpringBoard (37) <-> launchd (1) <-> kernel (0).
def cut(start, end="\n}\n"):
    i = k.index(start)
    return k[i:k.index(end, i) + len(end)]
L = r"""
#include <assert.h>
#include <stdatomic.h>
#include <stdbool.h>
#include <stdint.h>
#include <stdio.h>
#include <string.h>
#include <sys/types.h>
#include "terminus_proc_lookup.h"
static bool active = true, batched; static uint64_t table = 1, kernprocGlobal; static int reads, walks;
enum { B = 0x1000 };                 // process i lives at B * (i + 1)
static const int pids[] = { 41014, 37, 1, 0 };
static const char *names[] = { "Cyanide", "SpringBoard", "launchd", "kernel_task" };
static uint32_t off_proc_p_pid = 0x60, off_proc_p_list_le_next = 0, off_proc_p_list_le_prev = 8;
static bool kutils_is_kernel_ptr(uint64_t p) { return p >= B && p <= 4 * B; }
static uint64_t kptr_strip(uint64_t p) { return p; }
static uint64_t kread_ptr(uint64_t a) {
    reads++;
    if (a == 0x9000) return 4 * B;
    int i = (int)(a / B) - 1; assert(i >= 0 && i < 4);
    if (a % B == 0) return i < 3 ? (uint64_t)(i + 2) * B : 0;
    assert(a % B == 8); return i > 0 ? (uint64_t)i * B : 0;
}
static uint32_t kread32(uint64_t a) { reads++; assert(a % B == 0x60); return (uint32_t)pids[a / B - 1]; }
static char *proc_get_p_name(uint64_t p) { return (char *)names[p / B - 1]; }
static bool terminus_backend_is_active(void) { return active; }
static int terminus_backend_read(uint64_t a, void *o, size_t s) { (void)a; (void)o; (void)s; return -1; }
static uint64_t terminus_backend_pid_hash_descriptor(void) { return table; }
static uint64_t terminus_backend_kernproc_global(void) { return kernprocGlobal; }
static uint64_t fake_hash(uint64_t d, uint32_t pid) {
    for (int i = 0; d && i < 3; i++) if ((uint32_t)pids[i] == pid) return (uint64_t)(i + 1) * B;
    return 0;
}
#define terminus_proc_in_pid_hash(r, d, o, p) ((void)(r), (void)(o), fake_hash(d, p))
static uint64_t proc_self(void) { walks++; return B; }
static bool krw_batch_begin(void) { return batched = true; }
static void krw_batch_end(void) { batched = false; }
""" + cut("static bool kutils_hash_read(") + cut("static uint64_t kutils_proc_from_pid_hash(") \
    + cut("static void kutils_note_recorded_address(") + cut("uint64_t proc_find(pid_t pid) {") \
    + cut("static uint64_t kutils_proc_find_by_name_from_tail(") + r"""
int main(void) {
    assert(proc_find(37) == 2 * B && proc_find(1) == 3 * B && walks == 0 && reads == 0);
    assert(proc_find(0) == 4 * B && walks == 0 && reads == 2);       // through launchd
    assert(kutils_proc_find_by_name_from_tail("SpringBoard") == 2 * B);
    assert(kutils_proc_find_by_name_from_tail("launchd") == 3 * B);
    assert(kutils_proc_find_by_name_from_tail("nothere") == 0);
    assert(proc_find(999) == 0 && walks == 2 && !batched);           // miss: the old walk decides
    table = 0; walks = 0;                                            // no table: old ways still work
    assert(proc_find(37) == 2 * B && proc_find(0) == 4 * B && walks == 2);
    assert(kutils_proc_find_by_name_from_tail("SpringBoard") == 0);
    kernprocGlobal = 0x9000;
    assert(kutils_proc_find_by_name_from_tail("SpringBoard") == 2 * B);
    table = 1; active = false; walks = 0;                            // iOS 17/18 never use it
    assert(proc_find(37) == 2 * B && walks == 1);
    puts("proc_find ok"); return 0;
}
"""
with tempfile.TemporaryDirectory() as t:
    t = pathlib.Path(t)
    (t / "f.m").write_text(L)
    subprocess.run(["clang", "-Wall", "-Werror", "-Wno-unused-function", "-fsanitize=address,undefined",
                    "-I", str(KX), str(t / "f.m"), "-o", str(t / "f")], check=True)
    subprocess.run([str(t / "f")], check=True)
sbx = (KX / "terminus_sbx.m").read_text()
assert "terminus_backend_allproc" not in sbx
print("self proc lookup ok")
