#!/usr/bin/env python3
"""Terminus targets without a Duo RemoteCall table must never run the iOS 26 engine.

Issues #308 and #296 (iPhone 12 mini iPhone13,1 / iPhone 12 Pro iPhone13,3 on
24A437 in Experimental mode): KRW came up, CurrentTarget returned Unsupported,
and Settings fell back to init_remote_call. The legacy engine wrote
task_exc_guard at the A13 fallback offset 0x5ec (A14 uses 0x5f4) and used
0x4d8 for thread_ctid (A14 uses 0x4e0). It only failed cleanly because kmax64
refused to write on the socket carrier without a bulk session; the sibling
kwrite64_exact path goes straight to krw_kwritebuf and can land the write.
"""
import json
import pathlib
import re
import subprocess
import sys
import tempfile

ROOT = pathlib.Path(__file__).resolve().parents[2]
CY = ROOT / "Cyanide"
KRW = CY / "terminus/sources/krw"
sys.path.insert(0, str(ROOT / "tools/terminus"))
import gen_support_matrix as gsm  # noqa: E402

HARNESS = r"""
#include <stdint.h>
#include <stdio.h>
#include <string.h>
#include <sys/sysctl.h>
static const char *gMachine;
static const char *gBuild;
static int fake_sysctlbyname(const char *name, void *out, size_t *size, void *newp, size_t newlen) {
    (void)newp; (void)newlen;
    const char *value = strcmp(name, "hw.machine") == 0 ? gMachine : (strcmp(name, "kern.osversion") == 0 ? gBuild : NULL);
    if (!value) return -1;
    size_t need = strlen(value) + 1;
    if (out) { if (*size < need) return -1; memcpy(out, value, need); }
    *size = need; return 0;
}
#define sysctlbyname fake_sysctlbyname
uint64_t TerminusResolvedAllproc = 0, TerminusResolvedPidHashDescriptor = 0, TerminusResolvedPlatformTaskPolicy = 0;
uint32_t TerminusResolvedProcTaskOffset = 0, TerminusResolvedThreadTROOffset = 0, TerminusResolvedThreadROTaskOffset = 0, TerminusResolvedTaskSharedSlideOffset = 0;
#include "offsets_24a94425.h"
int main(int argc, char **argv) {
    gMachine = argv[1]; gBuild = argv[2];
    int has_rc = KRWDuoRemoteCallOffsetsForCurrentTarget() != NULL;
    printf("%d\n", has_rc);
    return 0;
}
"""


def init_fn_source():
    text = (CY / "TaskRop/RemoteCall.m").read_text()
    start = text.index("int init_remote_call(const char* process, bool useMigFilterBypass) {")
    end = text.index("\nstatic int init_remote_call_internal", start)
    return text[start:end]


def test_gate_refuses_springboard_without_duo_table():
    fn = init_fn_source()
    # A13 Legacy routes must stay ahead of the legacy-engine refusal.
    assert fn.index("TerminusA13LegacyDevice()") < fn.index("terminus_backend_target_supported()")
    gate_start = fn.index("if (terminus_backend_target_supported()) {")
    gate_end = fn.index('remote_call_inflight_begin("init-hijack")', gate_start)
    gate = fn[gate_start:gate_end]
    assert 'strcmp(process, "SpringBoard") != 0' not in gate, (
        "SpringBoard must not be exempted from the Terminus legacy-engine refusal")
    assert "RemoteCallInitFailureOther" in gate and "return -1;" in gate
    # The shared comment used by tests/ios27-carplay-siri must remain intact.
    assert "The engine below was written for iOS 26 and older" in fn[:gate_end]


def test_no_allowlisted_pair_lacks_duo_target():
    a13 = ("iPhone12,1", "iPhone12,3", "iPhone12,5", "iPhone12,8")
    prof_dir = ROOT / "tools/terminus/device_profiles"
    rows = [json.loads(p.read_text()) for p in sorted(prof_dir.glob("*.json"))
            if p.name != "allproc-anchors.json"]
    with tempfile.TemporaryDirectory() as tmp:
        exe_a = gsm.build_harness(tmp)
        src = pathlib.Path(tmp, "ct.c")
        src.write_text(HARNESS)
        exe_c = str(pathlib.Path(tmp, "ct"))
        subprocess.run(["clang", "-w", "-I", str(KRW), str(src), "-o", exe_c], check=True)
        seen = set()
        gaps_allow, gaps_exp = [], []
        for r in rows:
            mb = (r["machine"], r["build"])
            if mb in seen:
                continue
            seen.add(mb)
            m, b = mb
            ok, files_only = gsm.admitted(exe_a, {"machine": m, "build": b, "chip": "A14"})
            has_rc = subprocess.run([exe_c, m, b], capture_output=True, text=True, check=True).stdout.strip() == "1"
            if files_only or has_rc or m in a13:
                continue
            plan = (r.get("terminus_plan") or {}).get("plan_supported")
            exp = (not ok) and not re.search(r"[a-z]$", b) and bool(gsm.IOS27_RANGE.match(b)) and plan is True
            if ok:
                gaps_allow.append(mb)
            elif exp:
                gaps_exp.append(mb)
        assert gaps_allow == [], f"allowlisted pairs missing Duo RemoteCall target: {gaps_allow}"
        # No Experimental-admitted profile may lack a Duo/A13 session target
        # (the 3 relabeled iPhone19,* 24A435 profiles were removed). The gate
        # above still refuses cleanly if a future gap ever appears.
        assert gaps_exp == [], gaps_exp


if __name__ == "__main__":
    test_gate_refuses_springboard_without_duo_table()
    test_no_allowlisted_pair_lacks_duo_target()
    print("PASS: legacy RemoteCall gate refuses SpringBoard without a Duo target")
