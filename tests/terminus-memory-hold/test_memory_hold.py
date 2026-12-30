#!/usr/bin/env python3
"""How much memory the kernel address search may hold on each phone (issue #92)."""
import pathlib, re, subprocess, tempfile
SRC = (pathlib.Path(__file__).resolve().parents[2] / "Cyanide/terminus/sources/kaslr/kaslr_slide.c").read_text()
defines = "\n".join(re.findall(r"^#define SQ_\w+ .*$", SRC, re.M))
policy = re.search(r"^static void squeeze_policy\(.*?^}\n", SRC, re.M | re.S)[0]
MB = 1 << 20
# machine, RAM and available MB from tester logs; what may be held at most (MB)
CASES = [("iPhone17,3", 7682, 6435, 2560),    # killed at 5801 MB without a cap
         ("iPhone17,3", 7682, 5993, 2560),
         ("iPhone17,4", 7682, 6435, 2560), ("iPhone17,5", 7682, 6435, 2560),
         ("iPhone17,1", 7682, 6435, 2048), ("iPhone17,2", 7682, 6435, 2048), ("iPhone18,3", 7682, 6435, 2048),
         ("iPhone16,1", 7682, 6435, 6435 - 1536),
         ("iPhone16,2", 7682, 6435, 5120), ("iPhone18,5", 7682, 6500, 5120),
         # Working phones: exactly as before.
         ("iPhone12,3", 3769, 1970, 1970 - 384), ("iPad13,17", 7644, 4936, 4936 - 384),
         ("iPhone18,2", 11695, 3219, 3219 - 384), ("iPhone19,7", 11600, 6508, 6508 - 384),
         ("", 0, 6508, 6508 - 384)]
with tempfile.TemporaryDirectory() as tmp:
    c = pathlib.Path(tmp, "t.c")
    c.write_text("#include <stdio.h>\n#include <stdlib.h>\n#include <string.h>\n#include <stdint.h>\n" + defines + "\n" + policy + """
int main(int n, char **v) { (void)n; size_t m, c, a = strtoull(v[3], 0, 10) << 20;
    squeeze_policy(v[1], strtoull(v[2], 0, 10) << 20, a, &m, &c);
    size_t hold = a - m; if (c && c < hold) hold = c; printf("%zu", hold >> 20); return 0; }""")
    subprocess.run(["clang", "-Wall", "-Werror", "-Wno-unused-macros", str(c), "-o", f"{tmp}/t"], check=True)
    for machine, ram, avail, want in CASES:
        got = int(subprocess.run([f"{tmp}/t", machine, str(ram), str(avail)], check=True, capture_output=True, text=True).stdout)
        assert got == want, (machine, avail, got, want)
hold = SRC[SRC.index("static void squeeze_hold(void)\n{"):]
hold = hold[:hold.index("\n}\n")]
assert "released < SQ_EMERGENCY_RELEASE_CHUNKS" in hold and "sq_n > 0 &&" in hold
print("terminus memory hold ok")
