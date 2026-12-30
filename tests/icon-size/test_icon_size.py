#!/usr/bin/env python3
"""Scaled icon sizes must be a whole, even number of screen pixels.

Compiles the real functions out of darksword_layout.m and runs them for every
slider value on each native icon size.
"""
import pathlib, re, subprocess, sys, tempfile

ROOT = pathlib.Path(__file__).resolve().parents[2]
SRC = (ROOT / "Cyanide/tweaks/darksword_layout.m").read_text()


def take(pattern):
    m = re.search(pattern, SRC, re.S | re.M)
    if not m:
        sys.exit(f"FAIL not found in darksword_layout.m: {pattern}")
    return m.group(0)


code = "#include <math.h>\n#include <stdio.h>\n" + "\n".join([
    take(r"^typedef struct \{\n    double width;\n    double height;\n    double scale;.*?\} RC_SBIconImageInfo;"),
    take(r"^static double rc_snap_icon_side\(.*?^\}"),
    take(r"^static RC_SBIconImageInfo rc_scale_icon_info\(.*?^\}"),
]) + r"""
int main(void) {
    RC_SBIconImageInfo n[] = {{68,68,3,17.7},{64,64,3,14.4},{60,60,3,13.5},{60,60,2,13.5},{76,76,2,17.1}};
    int bad = 0;
    for (int i = 0; i < 5; i++) for (int p = 50; p <= 150; p++) {
        RC_SBIconImageInfo r = rc_scale_icon_info(&n[i], p / 100.0);
        double half = r.width * r.scale / 2, off = r.width - n[i].width * p / 100.0;
        if (p == 100 ? (r.width != n[i].width || r.cornerRadius != n[i].cornerRadius)
                     : (fabs(half - round(half)) > 1e-6 || fabs(off) * r.scale > 1.0001)) bad++;
        if (r.width != r.height || fabs(r.cornerRadius / r.width - n[i].cornerRadius / n[i].width) > 1e-9) bad++;
    }
    RC_SBIconImageInfo r = rc_scale_icon_info(&n[0], 0.86);
    printf("68 pt @3x at 86%% -> %.0f px\n", r.width * 3);
    if (lround(r.width * 3) != 176) bad++;
    printf("%s\n", bad ? "FAIL" : "ok"); return bad != 0;
}
"""
with tempfile.TemporaryDirectory() as d:
    c = pathlib.Path(d) / "t.c"
    c.write_text(code)
    subprocess.run(["cc", "-Wall", "-Werror", "-o", f"{d}/t", str(c), "-lm"], check=True)
    sys.exit(subprocess.run([f"{d}/t"]).returncode)
