#!/usr/bin/env python3
"""Devices that Cyanide 1.x covers are sent there, and only those."""
import pathlib, subprocess, tempfile
ROOT = pathlib.Path(__file__).resolve().parents[2]
CASES = [("17.0", "iPhone12,3", 1), ("17.7.2", "iPhone16,2", 1), ("18.0", "iPhone17,1", 1), ("18.7", "iPhone17,1", 1),
         ("18.7.1", "iPad13,16", 1), ("26.0", "iPhone17,2", 1), ("26.0.1", "iPhone17,2", 1), ("26.0.1", "iPad16,3", 1),
         ("18.7.2", "iPhone17,1", 0), ("18.8", "iPhone17,1", 0), ("26.0.2", "iPhone17,1", 0), ("26.1", "iPhone17,1", 0),
         ("26.0.1", "iPhone18,2", 0), ("26.0", "iPad17,1", 0), ("16.7", "iPhone12,3", 0), ("27.0", "iPhone12,3", 0),
         ("27.2.1", "iPhone17,1", 0), ("27.3", "iPhone17,1", 0), ("", "iPhone12,3", 0)]
with tempfile.TemporaryDirectory() as tmp:
    src = pathlib.Path(tmp, "t.c")
    src.write_text('#include "legacy_release.h"\nint main(int c, char **v) {'
                   ' if (CyanideLegacyReleaseSupports(NULL, v[2]) || CyanideLegacyReleaseSupports(v[1], NULL)) return 2;'
                   ' printf("%d", CyanideLegacyReleaseSupports(v[1], v[2])); return 0; }')
    subprocess.run(["clang", "-Wall", "-Werror", "-I", str(ROOT / "Cyanide/utils"), str(src), "-o", f"{tmp}/t"], check=True)
    for version, machine, want in CASES:
        got = subprocess.run([f"{tmp}/t", version, machine], check=True, capture_output=True, text=True).stdout
        assert got == str(want), (version, machine, got)
main = (ROOT / "Cyanide/main.m").read_text()
assert "settings_legacy_release_supported()" in main and "@CYANIDE_LEGACY_RELEASE_URL" in main
print("ok Cyanide 1.x referral")
