#!/usr/bin/env python3
"""Undo: a change that can't be read or written stays pending; one that something else replaced doesn't.

Runs the real restore loop from darksword_tweaks.m with fake remote calls."""
import pathlib, re, subprocess, tempfile
SRC = (pathlib.Path(__file__).resolve().parents[2] / "Cyanide/tweaks/darksword_tweaks.m").read_text()
isa = re.search(r"static int ds_isa_matches\(.*?\n}\n", SRC, re.S)[0]
unhex = re.search(r"static uint64_t ds_unhex\(.*?\n}\n", SRC, re.S)[0]
undo = re.search(r"bool darksword_tweak_undo_in_session\(DSTweak tweak\)\n{.*?\n}\n", SRC, re.S)[0]
loop = re.search(r"    int restored = 0, kept = 0.*?\n    }\n", undo, re.S)[0]
# A lost change must return before the journal entry is removed.
assert undo.index("if (lost > 0)") < undo.index("removeObjectForKey:me")
with tempfile.TemporaryDirectory() as tmp:
    m = pathlib.Path(tmp, "t.m")
    m.write_text('''#import <Foundation/Foundation.h>
#include <assert.h>
#define R_TIMEOUT 0
static uint64_t mem[4]; static uint64_t failRead, failWrite; static bool callOK = true; static uint64_t imp;
static bool remote_read(uint64_t a, void *d, uint64_t n) { if (a == failRead) return false; memcpy(d, &mem[a / 0x10], n); return true; }
static bool remote_write(uint64_t a, const void *s, uint64_t n) { if (a == failWrite) return false; memcpy(&mem[a / 0x10], s, n); return true; }
static bool r_last_call_ok(void) { return callOK; }
static uint64_t r_dlsym_call(int t, const char *f, uint64_t a, uint64_t b, uint64_t c, uint64_t d, uint64_t e, uint64_t g, uint64_t h, uint64_t i) {
    if (!callOK) return 0; if (strstr(f, "set")) imp = b; return imp; }
static bool ds_journal_shared(NSDictionary *j, NSString *me, NSString *t, NSString *a) { return false; }
''' + unhex + isa + '''
static void run(NSDictionary *entry, int wantRestored, int wantChanged, int wantLost) {
    NSArray *entries = @[entry]; NSDictionary *journal = nil; NSString *me = @"x";
''' + loop + '''
    (void)kept;
    if (restored != wantRestored || changed != wantChanged || lost != wantLost) {
        printf("FAIL restored=%d changed=%d lost=%d, wanted %d %d %d\\n", restored, changed, lost, wantRestored, wantChanged, wantLost); exit(1); }
}
static void reset(void) { mem[1] = 0xc0; mem[2] = 7; failRead = failWrite = 0; callOK = true; imp = 0x99; }
int main(void) { @autoreleasepool {
    // object at 0x10 of class 0xc0; its value at 0x20 was changed from 5 to 7
    NSDictionary *v = @{@"t": @"v", @"a": @"20", @"o": @"5", @"p": @"7", @"n": @8, @"obj": @"10", @"cls": @"c0"};
    NSDictionary *m = @{@"t": @"m", @"a": @"30", @"o": @"88", @"p": @"99"};
    reset(); run(v, 1, 0, 0); assert(mem[2] == 5);
    reset(); mem[1] = 0xd0; run(v, 0, 1, 0); assert(mem[2] == 7);   // another object lives there now
    reset(); mem[2] = 9; run(v, 0, 1, 0);                           // written by something else
    reset(); failRead = 0x10; run(v, 0, 0, 1);                      // object can't be checked
    reset(); failRead = 0x20; run(v, 0, 0, 1);
    reset(); failWrite = 0x20; run(v, 0, 0, 1);
    reset(); run(m, 1, 0, 0); assert(imp == 0x88);
    reset(); callOK = false; run(m, 0, 0, 1);
} puts("ok  undo keeps what it could not put back"); return 0; }
''')
    subprocess.run(["clang", "-w", "-fobjc-arc", "-framework", "Foundation", str(m), "-o", f"{tmp}/t"], check=True)
    subprocess.run([f"{tmp}/t"], check=True)
