#!/usr/bin/env python3
"""Kernel access starts on iOS 27.0 to 27.2.1 only, and every way in checks that first."""
import pathlib, subprocess, tempfile
ROOT = pathlib.Path(__file__).resolve().parents[2]
CY = ROOT / "Cyanide"
CASES = [("27.0", "24A437", 1), ("27.0", "24A5390f", 1), ("27.0.1", "24A446", 1), ("27.1", "24A94425", 1),
         ("27.2", "24B119", 1), ("27.2", "24B5099f", 1), ("27.2.1", "24B156", 1), ("27.2.1", "24B91034", 1),
         ("27.3", "24C5037i", 0), ("27.3", "24C101", 0), ("27.3", "24B156", 0), ("27.2.1", "24C101", 0),
         ("27.2.2", "24B200", 0), ("27.2.10", "24B156", 0), ("27.10", "24B156", 0), ("27.4", "24E1", 0),
         ("28.0", "25A100", 0), ("26.9", "23A100", 0), ("26.0.1", "23A355", 0), ("18.7.1", "22H31", 0),
         ("17.0", "21A329", 0), ("127.0", "24A437", 0), ("27", "24A437", 1), ("27.0.1.1", "24A446", 0),
         ("27.", "24A437", 0), ("27.x", "24A437", 0), ("", "24A437", 0), ("27.0", "", 0), ("27.0", "24A", 0),
         ("4294967323.0", "24A437", 0)]
with tempfile.TemporaryDirectory() as tmp:
    src = pathlib.Path(tmp, "t.c")
    src.write_text('#include <stdio.h>\n#include "os_version_gate.h"\nint main(int c, char **v)'
                   '{ if (CyanideOSVersionAllowed(NULL, v[2]) || CyanideOSVersionAllowed(v[1], NULL)) return 1;'
                   ' printf("%d", CyanideOSVersionAllowed(v[1], v[2])); return 0; }')
    subprocess.run(["clang", "-Wall", "-Werror", "-Wno-unused-function", "-I", str(CY / "kexploit"),
                    str(src), "-o", f"{tmp}/t"], check=True)
    for version, build, want in CASES:
        got = subprocess.run([f"{tmp}/t", version, build], check=True, capture_output=True, text=True).stdout
        assert got == str(want), (version, build, got)

gate = (CY / "kexploit/os_version_gate.h").read_text()
assert "#if CYANIDE_VPHONE_DEBUG" not in gate and "UserDefaults" not in gate, "nothing may switch the gate off"

# The check is the first statement of every function that can start kernel access.
for path, heads in {
    "kexploit/terminus_backend.m": ["static const KRWKernelManifestEntry *TerminusExperimentalEntry(void)\n{",
        "int terminus_backend_support_level(void)\n{", "bool terminus_backend_target_supported(void)\n{",
        "bool terminus_backend_file_tools_only(void)\n{", "int terminus_backend_start(void)\n{"],
    "terminus/sources/krw/krw.m": ["- (BOOL)initializeWithError:(NSError **)error {"],
    "kexploit/kernel_session.m": ["int kernel_session_start(void) {", "int kernel_session_recover(void) {"],
    "main.m": ["if (terminus_backend_helper_process_requested(argc, argv)) {"],
}.items():
    text = (CY / path).read_text()
    for head in heads:
        after = text[text.index(head) + len(head):].splitlines()
        first = next(l.strip() for l in after if l.strip() and not l.strip().startswith("//"))
        assert first.startswith("if (!CyanideOSAllowed())"), (path, head, first)

# The chains for iOS 17 to 26 have no other caller.
for chain in ("pe_v1", "pe_v2", "pe_v3"):
    for f in CY.rglob("*.m"):
        if f.name != "kernel_session.m":
            assert f"{chain}()" not in f.read_text(errors="replace"), (chain, f)
# No debug build may bypass the same gate in the UI or offsets.
assert "CYANIDE_VPHONE_DEBUG" not in (CY / "SettingsViewController.m").read_text()
assert "CYANIDE_VPHONE_DEBUG" not in (CY / "kexploit/offsets.m").read_text()
print("ok  kernel access is limited to iOS 27.0 to 27.2.1")
