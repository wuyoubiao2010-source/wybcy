#!/usr/bin/env python3
"""iOS 27 file-based tweaks: unlocked gates, Terminus token routing, and a
simulated-kernel harness for terminus_sbx.m (root tokens, cleanup, cached
reuse without KRW, and APFS owner/mode write safety)."""
import pathlib
import re
import subprocess
import sys
import tempfile

ROOT = pathlib.Path(__file__).resolve().parents[2]
CY = ROOT / "Cyanide"


def body(text, signature):
    start = text.index("\n" + signature)
    return text[start:text.index("\n}\n", start)]


gates = (CY / "ios27_availability.m").read_text()
for section in ("SectionOTA", "SectionSupervision", "SectionNanoRegistry"):
    assert section not in gates, f"{section} should be unlocked on iOS 27"
for tool in ("callrecording", "mobilegestalt", "cleaner", "daemons"):
    assert f'@"{tool}":' not in gates, f"{tool} should be unlocked on iOS 27"
for tool in ("kernelprocmgr",):
    assert f'@"{tool}":' in gates, f"{tool} must stay gated until verified"

# Terminus root-token escape replaces the legacy in-place extension rewrite on
# every Terminus target, and APFS chown/chmod use exact Terminus writes there.
sandbox_m = (CY / "utils/sandbox.m").read_text()
patch_body = body(sandbox_m, "int patch_sandbox_ext(void) {")
assert "proc_get_cred_label(" not in patch_body
assert "kwrite" not in patch_body
assert "terminus_sbx_escape(&error)" in patch_body
assert "return -1;" in patch_body

vnode_m = (CY / "kexploit/vnode.m").read_text()
for sig in ("int vnode_apfs_chown(const char* filename, uid_t uid, gid_t gid) {",
            "int vnode_apfs_chmod(const char* filename, mode_t mode) {"):
    b = body(vnode_m, sig)
    assert "terminus_backend_is_active()" in b
    assert b.index("terminus_apfs_") < b.index("get_vnode_for_path_by_open(")

# OTA, supervision, and MobileGestalt still write data-volume files through
# darksword_prepare_var_rw() and vnode_apfs_*, which now route to Terminus.
ota_m = (CY / "tweaks/darksword_ota.m").read_text()
assert "patch_sandbox_ext() == 0 && check_sandbox_var_rw() == 0" in ota_m
assert "S_IWOTH | S_IXOTH" in ota_m
assert "ota_write_disabled_plist_inplace_terminus" in ota_m
assert "darksword_ota_last_error" in ota_m
assert "log_user" in (CY / "kexploit/terminus_sbx.m").read_text()

cr_m = (CY / "tweaks/call_recording_sound.m").read_text()
assert "dirStat.st_uid != getuid()" in cr_m and "S_IWOTH | S_IXOTH" in cr_m

# OTA Disable/Enable never silently no-ops: checks support, asks before a fresh
# Terminus run, shows the exploit log, and presents write progress + result.
settings_m = (CY / "SettingsViewController.m").read_text()
assert "settings_run_ota_action(" not in settings_m
ota_action = body(settings_m, "- (void)runOTAAction:(BOOL)disable")
assert "settings_device_supported()" in ota_action and "settings_unsupported_message()" in ota_action
assert "settings_ensure_kexploit_for_read()" in ota_action
assert ota_action.index("settings_ensure_kexploit_for_read()") < ota_action.index("UIAlertController")
assert "settings_run_exploit_with_log_confirmed(me," in ota_action
assert "[inner performOTAWrite:disable]" in ota_action
ota_write = body(settings_m, "- (void)performOTAWrite:(BOOL)disable")
assert "presentActivityLogWithCompletion" in ota_write
assert "settings_post_actions_complete_async(ok, message)" in ota_write

# Simulated kernel + libsandbox harness on the real terminus_sbx.m.
sbx_source = (CY / "kexploit/terminus_sbx.m").read_text()
assert "sandbox_extension_release(handle)" in sbx_source
assert "terminus_backend_kwrite64_exact" in sbx_source

with tempfile.TemporaryDirectory() as tmp:
    tmp_path = pathlib.Path(tmp)
    binary = tmp_path / "terminus_sbx_sim"
    sim_source = (pathlib.Path(__file__).resolve().parent / "terminus_sbx_sim.m").read_text()
    # Expose static entry point to test harness? The sim links against public API only.
    (tmp_path / "sim.m").write_text(sim_source)
    cmd = [
        "clang", "-fobjc-arc", "-fblocks", "-O0", "-Wall",
        "-Wno-unused-parameter", "-Wno-unused-variable",
        "-framework", "Foundation",
        "-I", str(CY / "kexploit"),
        "-I", str(CY / "utils"),
        "-I", str(CY / "research"),
        str(CY / "kexploit/terminus_sbx.m"),
        str(tmp_path / "sim.m"),
        "-o", str(binary),
    ]
    subprocess.run(cmd, check=True)
    state = tmp_path / "state.json"
    for mode in ("full", "cached", "cached-fail", "fail-write"):
        # Independent runs: cached must run without state left over in a prior
        # process except through state.json + token cache produced by full.
        if mode == "fail-write":
            state.unlink(missing_ok=True)
        subprocess.run([str(binary), mode, str(state)], check=True)

print("iOS 27 file tweaks tests OK")
