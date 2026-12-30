#!/usr/bin/env python3
"""The drag coefficient is written where SpringBoard has it, not where Cyanide has it.

Compiles the real apply function out of darksword_drag.m against a made-up
SpringBoard whose system libraries are at another address.
"""
import pathlib, re, subprocess, sys, tempfile

ROOT = pathlib.Path(__file__).resolve().parents[2]
SRC = (ROOT / "Cyanide/tweaks/darksword_drag.m").read_text(encoding="utf-8")


def take(pattern):
    m = re.search(pattern, SRC, re.S | re.M)
    if not m:
        sys.exit(f"FAIL not found in darksword_drag.m: {pattern}")
    return m.group(0)


code = r"""
#include <stdbool.h>
#include <stdint.h>
#include <stdio.h>
#include <string.h>
#define R_TIMEOUT 5
enum { DSTweakDragCoefficient };
""" + take(r"^#define DRAG_ADDRESS_MASK.*?\} drag_t;") + r"""
#define SIGNATURE 0x0042000000000000ULL
#define DATA 0x1e7129f80ULL
#define GATE 0x1e714c130ULL
static uint32_t local_code[DRAG_CODE_WORDS + 2];
static uint64_t slide;          // how far SpringBoard's libraries are away
static bool lookup_works, other_code, code_unreadable;
static struct { int32_t rev, pad; double value; int32_t gate; } sb;
static int writes, journaled, stray;

static void *at(uint64_t a, uint64_t n) {
    if (a == DATA + slide && n == 4) return &sb.rev;
    if (a == DATA + slide + 8 && n == 8) return &sb.value;
    if (a == GATE + slide && n == 4) return &sb.gate;
    stray++;
    return NULL;
}
static bool remote_read(uint64_t a, void *out, uint64_t n) {
    if (a == (uint64_t)(local_code + 2) + slide) {
        if (code_unreadable) return false;
        memcpy(out, local_code + 2, n);
        if (other_code) ((uint32_t *)out)[3] ^= 1;
        return true;
    }
    void *p = at(a, n);
    if (p) memcpy(out, p, n);
    return p != NULL;
}
static bool remote_write(uint64_t a, const void *in, uint64_t n) {
    void *p = at(a, n);
    if (p) { memcpy(p, in, n); writes++; }
    return p != NULL;
}
static void darksword_journal_begin(int t) { (void)t; }
static void darksword_journal_write(uint64_t a, const void *v, int n, uint64_t o, uint64_t c) {
    (void)v; (void)o; (void)c;
    if (at(a, (uint64_t)n)) journaled++;
}
static uint64_t r_alloc_str(const char *s) { return (uint64_t)s; }
static void r_free(uint64_t p) { (void)p; }
static bool r_last_call_ok(void) { return true; }
static uint64_t r_dlsym_call(int t, const char *fn, uint64_t a0, uint64_t a1, uint64_t a2,
                             uint64_t a3, uint64_t a4, uint64_t a5, uint64_t a6, uint64_t a7) {
    (void)t; (void)a2; (void)a3; (void)a4; (void)a5; (void)a6; (void)a7;
    if (!lookup_works || strcmp(fn, "dlsym") || a0 != (uint64_t)-2 || strcmp((char *)a1, "setter")) return 0;
    return ((uint64_t)local_code + slide) | SIGNATURE;
}
static bool drag_find(drag_t *d) {
    *d = (drag_t){ .name = "setter", .entry = (uint64_t)local_code, .code = (uint64_t)(local_code + 2),
                   .g = DATA, .revVar = GATE, .revOnce = GATE + 8, .valOff = 8, .gated = true };
    return true;
}
""" + take(r"^static bool drag_move_to_springboard\(.*?^\}") + "\n" + \
    take(r"^bool darksword_drag_coefficient_apply\(.*?^\}") + r"""
static int bad;
static void check(const char *what, bool ok) { printf("%s %s\n", ok ? "ok  " : "FAIL", what); bad += !ok; }
static bool run(uint64_t by, bool lookup, bool other) {
    slide = by; lookup_works = lookup; other_code = other;
    memset(&sb, 0, sizeof sb); sb.value = 1; writes = journaled = stray = 0;
    return darksword_drag_coefficient_apply(0.5);
}
int main(void) {
    for (int i = 0; i < DRAG_CODE_WORDS + 2; i++) local_code[i] = 0xd503201f + (uint32_t)i;
    bool ok = run(0xcb18000, true, false);
    check("libraries elsewhere: written in the right place",
          ok && sb.value == 0.5 && sb.rev == 0x7fffffff && sb.gate == 1 && !stray);
    check("every write can be undone", writes == 3 && journaled == 3);
    ok = run(0, true, false);
    check("libraries at the same address", ok && sb.value == 0.5 && !stray);
    ok = run(0xcb18000, false, false);
    check("setter not found: nothing written", !ok && !writes && !stray);
    ok = run(0xcb18000, true, true);
    check("other code there: nothing written", !ok && !writes && !stray);
    ok = run(0xcb18004, true, false);
    check("distance not in whole pages: nothing written", !ok && !writes && !stray);
    code_unreadable = true;
    ok = run(0, true, false);
    check("same address, code can't be read: written", ok && sb.value == 0.5 && !stray);
    ok = run(0xcb18000, true, false);
    check("elsewhere, code can't be read: nothing written", !ok && !writes && !stray);
    return bad != 0;
}
"""
with tempfile.TemporaryDirectory() as d:
    c = pathlib.Path(d) / "t.c"
    c.write_text(code)
    subprocess.run(["cc", "-Wall", "-Werror", "-o", f"{d}/t", str(c)], check=True)
    sys.exit(subprocess.run([f"{d}/t"]).returncode)
