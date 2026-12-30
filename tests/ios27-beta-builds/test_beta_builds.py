#!/usr/bin/env python3
"""iOS 27 betas get kernel access and file tools, never a session in another app."""
import pathlib, subprocess, tempfile
ROOT = pathlib.Path(__file__).resolve().parents[2]
CY = ROOT / "Cyanide"
CASES = [("iPhone18,3", "24A5390f", 1), ("iPhone19,3", "24B5099f", 1), ("iPhone12,8", "24A5355q", 1),
         ("iPhone18,3", "24C5037i", 0), ("iPhone18,3", "24A446", 0), ("iPhone19,4", "24A94425", 0),
         ("iPhone19,4", "24B91034", 0), ("iPhone19,2", "24A8428", 0), ("iPhone19,7", "24A427", 0),
         ("iPhone11,8", "24A5390f", 0), ("iPhone20,1", "24A5390f", 0), ("iPad16,1", "24A5390f", 0),
         ("iPhone18,3", "24A5390", 0), ("iPhone18,3", "24A5390ff", 0), ("iPhone18,3", "23A5390f", 0),
         ("iPhone", "24A5390f", 0), ("iPhone18", "24A5390f", 0), ("", "", 0)]
with tempfile.TemporaryDirectory() as tmp:
    src = pathlib.Path(tmp, "t.c")
    src.write_text('#include <stdio.h>\n#include "terminus_beta_build.h"\nint main(int c, char **v)'
                   '{ printf("%d", TerminusIsBetaBuild(v[1], v[2])); return 0; }')
    subprocess.run(["clang", "-Wall", "-Werror", "-I", str(CY / "kexploit"), str(src), "-o", f"{tmp}/t"], check=True)
    for machine, build, want in CASES:
        got = subprocess.run([f"{tmp}/t", machine, build], check=True, capture_output=True, text=True).stdout
        assert got == str(want), (machine, build, got)


def body(path, head):
    s = (CY / path).read_text()
    return s[s.index(head):s.index("\n}\n", s.index(head))]


ONLY = "terminus_backend_file_tools_only()"
backend = "kexploit/terminus_backend.m"
# An exact record always wins; only builds without one can be a beta.
assert "!TerminusCyanideOffsetsSupported(machine, build) &&" in body(backend, "bool terminus_backend_file_tools_only(void)\n{")
# Both kinds of session, and the start every caller goes through.
assert "!" + ONLY in body(backend, "bool terminus_backend_springboard_session_supported(void)\n{")
assert "!" + ONLY in body("kexploit/terminus_a13_legacy.m", "bool TerminusA13LegacyDevice(void) {")
start = body("TaskRop/RemoteCall.m", "int init_remote_call(const char* process, bool useMigFilterBypass) {")
assert start.index(ONLY) < start.index("TerminusA13LegacyDevice()") < start.index("remote_call_inflight_begin")
HOME = "installer/HomeViewController.m"   # after What's New, or right away without it
assert "if ([self showBetaNoticeIfNeeded]) return;" in body(HOME, "- (void)makeOffers\n{")
assert "if (![self showWhatsNewIfNeeded]) [self makeOffers];" in body(HOME, "- (void)viewDidAppear:(BOOL)animated")
assert "whatsNew.onClose = ^{ [weakSelf makeOffers]; };" in body(HOME, "- (BOOL)showWhatsNewIfNeeded\n{")
backend_all = (CY / "kexploit/terminus_backend.m").read_text()
assert "if (terminus_backend_file_tools_only())\n        return TerminusSupportBetaFilesOnly;" in backend_all
assert "beta: files only" in (CY / "kexploit/terminus_prober.m").read_text()
assert "This iOS beta gives kernel access" in (CY / "SystemInfoViewController.m").read_text()
print("ios beta builds ok")
