#!/usr/bin/env python3
"""Home Layout Extras below 0: icons move outward, but stay on the screen.

Compiles the real limit code and runs it with stock margins seen on devices.
"""
import re
import subprocess
import tempfile
from pathlib import Path

ROOT = Path(__file__).resolve().parents[2]
SOURCE = (ROOT / "Cyanide/tweaks/darksword_layout.m").read_text()
SETTINGS = (ROOT / "Cyanide/SettingsViewController.m").read_text()

start = SOURCE.index("static double rc_outward_limited(")
end = SOURCE.index("// Stock insets + extra.", start)
main = r"""
#include <math.h>
#include <stdio.h>
#include <stdlib.h>
typedef struct { double top, left, bottom, right; } RC_UIEdgeInsets;
%s
int main(int c, char **v) {
    double n[8]; for (int i = 0; i < 8; i++) n[i] = atof(v[i + 1]);
    RC_UIEdgeInsets a = {n[0], n[1], n[2], n[3]}, e = {n[4], n[5], n[6], n[7]};
    RC_UIEdgeInsets o = rc_insets_with_extra(&a, &e);
    printf("%%f %%f %%f %%f", o.top, o.left, o.bottom, o.right);
}
""" % SOURCE[start:end]

with tempfile.TemporaryDirectory() as d:
    (Path(d) / "t.c").write_text(main)
    subprocess.run(["clang", "-Wall", "-Werror", "-o", f"{d}/t", f"{d}/t.c"], check=True)

    def run(native, extra):
        out = subprocess.run([f"{d}/t", *map(str, (*native, *extra))], check=True, capture_output=True, text=True)
        return [float(x) for x in out.stdout.split()]

    def same(got, want):
        assert all(abs(a - b) < 0.01 for a, b in zip(got, want)), (got, want)

    # top, left, bottom, right; status bar height
    devices = {"large iPhone": ((94, 35, 250.67, 35), 62), "small iPhone": ((61, 24.67, 212, 24.67), 44),
               "pages end above the dock": ((90, 21.33, 0, 21.33), 62), "iPad": ((128.5, 130, 244.5, 130), 24)}
    for name, (native, status_bar) in devices.items():
        same(run(native, (0, 0, 0, 0)), native)                                  # restore
        same(run(native, (40, 10, 100, 5)), [a + b for a, b in zip(native, (40, 10, 100, 5))])
        top, left, bottom, right = run(native, (-400, -400, -400, -400))
        assert top >= status_bar - 1, (name, top)
        assert left == right == 8, (name, left, right)
        assert 0 <= native[2] - bottom <= 36, (name, bottom)
    # Within the limits the number is used as typed, each side on its own.
    same(run((94, 35, 250.67, 35), (-10, -20, -30, 0)), (84, 15, 220.67, 35))
    # A stock margin already under the limit stays as it is.
    same(run((94, 4, 250.67, 4), (0, -10, 0, -10)), (94, 4, 250.67, 4))

# Every way to the setters goes through the limit; the fallback can't move outward.
assert "RC_UIEdgeInsets out = rc_insets_with_extra(&native, extra);" in SOURCE
assert SOURCE.index("exB = fmax(exB, 0.0);") < SOURCE.index("RC_UIEdgeInsets extra = isDock")

rows = SETTINGS[SETTINGS.index("- (NSArray<NSDictionary *> *)layoutExtrasRows"):]
rows = rows[:rows.index("\n}\n")]
mins = dict(re.findall(r'@"title": @"((?:Home|Dock) [^"]+)",\s*@"min": ([^,]+),', rows))
assert all(mins[f"Home extra {s}"] in ("side", "@-40") for s in ("left", "right", "top", "bottom")), mins
assert mins["Dock extra left"] == mins["Dock extra right"] == "@0", mins
# The number pads have no minus key.
assert 'if ([row[@"min"] doubleValue] < 0) field.keyboardType = UIKeyboardTypeNumbersAndPunctuation;' in SETTINGS
print("PASS: Home Layout Extras outward limits")
