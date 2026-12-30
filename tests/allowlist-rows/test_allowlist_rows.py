#!/usr/bin/env python3
"""Every device and build the allowlist admits has a profile row; without one the app says Not Supported."""
import pathlib, re, subprocess, tempfile
CY = pathlib.Path(__file__).resolve().parents[2] / "Cyanide"
KRW = CY / "terminus/sources/krw"
backend = (CY / "kexploit/terminus_backend.m").read_text()
part = lambda head: re.search(re.escape(head) + r".*?\n}\n", backend, re.S)[0]
rows = re.findall(r'\.identifier = "([^"]+)", \.machine = "([^"]+)", \.build = "([^"]+)"',
                  (KRW / "target_profile.m").read_text())
pairs = {(m, b) for _, m, b in rows}
gate = part("static bool TerminusCyanideOffsetsSupported(")
machines = sorted(set(re.findall(r'"(i(?:Phone|Pad)\d+,\d+)"', gate)) | {m for m, _ in pairs})
builds = sorted(set(re.findall(r'"(24[^"]+)"', gate)) | {b for _, b in pairs} | {"24A435", "24A437", "24B120"})
with tempfile.TemporaryDirectory() as tmp:
    src = pathlib.Path(tmp, "t.m")
    src.write_text('#import <Foundation/Foundation.h>\n#include "build_alias.h"\n'
                   + part("static bool TerminusIsA13Machine(") + gate +
                   'int main(void) { @autoreleasepool { char m[64], b[64]; while (scanf("%63s %63s", m, b) == 2)'
                   ' if (TerminusCyanideOffsetsSupported(@(m), @(b))) printf("%s %s %s\\n", m, b, KRWOffsetsBuild(m, b)); } }')
    subprocess.run(["clang", "-w", "-fobjc-arc", "-framework", "Foundation", "-I", str(KRW), str(src), "-o", f"{tmp}/t"], check=True)
    out = subprocess.run([f"{tmp}/t"], input="\n".join(f"{m} {b}" for m in machines for b in builds),
                         capture_output=True, text=True, check=True).stdout
admitted = [l.split() for l in out.splitlines()]
missing = [(m, b) for m, b, alias in admitted if (m, alias) not in pairs]
assert not missing, f"allowed, but no profile row: {missing}"
assert ["iPad13,17", "24A446", "24A446"] in admitted and ["iPhone19,4", "24B91034", "24B91034"] in admitted
assert ["iPad13,17", "24A437", "24A446"] in admitted
# Addresses are looked up by identifier, so each name in the code needs its row.
unknown = set(re.findall(r'"((?:iphone|ipad)\d+,\d+-24[^"]+)"', backend)) - {i for i, _, _ in rows}
assert not unknown, f"no row with this identifier: {sorted(unknown)}"
print(f"ok  {len(admitted)} admitted pairs have a profile row")
