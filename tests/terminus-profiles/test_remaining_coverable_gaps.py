#!/usr/bin/env python3
"""The last four coverable non-beta requests from issues/PRs are admitted and wired.

- iPad14,4 24A446 (#311): kernelcache.release.iPad14,3_4_5_6 is byte-identical to
  iPad14,5 24A446 -> KRWDuoRemoteCallTarget24A446iPad14_5, Experimental.
- iPad17,4 24B156 (upstream PR #67): kernelcache.release.iPad17,1_2_3_4 is
  byte-identical to iPad17,1 24B156 -> KRWDuoRemoteCallTarget24B156iPad17_1,
  Experimental.
- iPad13,1 24B119 (#316): derived offline from its exact kernelcache (XPF allproc
  0xfffffff00ae10640) -> KRWDuoRemoteCallTarget24B119iPad13_1, Experimental.
- iPhone12,1 24A435 (#310, #80): com.apple.kernel and ANE driver byte-identical to
  24A446 -> KRWOffsetsBuild aliases to 24A446, admitted via allowlist (not the
  imported plan=2 row).
"""
import json
import pathlib
import subprocess
import sys
import tempfile

ROOT = pathlib.Path(__file__).resolve().parents[2]
KRW = ROOT / "Cyanide/terminus/sources/krw"
PROFILES = ROOT / "tools/terminus/device_profiles"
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
    const KRWDuoRemoteCallOffsets *o = KRWDuoRemoteCallOffsetsForCurrentTarget();
    printf("target=%d\n", (int)KRWDuoRemoteCallCurrentTarget());
    printf("build_alias=%s\n", KRWOffsetsBuild(gMachine, gBuild));
    if (!o) return 1;
    printf("allproc=0x%llx\n", (unsigned long long)o->allproc);
    printf("guard=0x%x\n", o->task_exc_guard);
    return 0;
}
"""


def run():
    manifest = (KRW / "kernel_manifest.h").read_text()
    with tempfile.TemporaryDirectory() as tmp:
        tmp = pathlib.Path(tmp)
        (tmp / "t.c").write_text(HARNESS)
        subprocess.run(["clang", "-w", "-I", str(KRW), str(tmp / "t.c"), "-o", str(tmp / "t")], check=True)
        exe_a = gsm.build_harness(str(tmp))

        for m, b, target_enum, ap, guard in (
            ("iPad14,4", "24A446", "KRWDuoRemoteCallTarget24A446iPad14_5", 0xfffffe000b6bc540, 0x614),
            ("iPad17,4", "24B156", "KRWDuoRemoteCallTarget24B156iPad17_1", 0xfffffe000b96d000, 0x614),
            ("iPad13,1", "24B119", "KRWDuoRemoteCallTarget24B119iPad13_1", 0xfffffff00ae10640, 0x614),
        ):
            p = json.loads((PROFILES / f"{m.lower()}-{b.lower()}.json").read_text())
            assert p["kernel_sha256"] and len(p["kernel_sha256"]) == 64
            assert p["terminus_plan"]["plan_supported"] is True and p["runtime_validated"] is False
            assert f'{{ "{m.lower()}-{b}", "{m}", "{b}", "{p["kernel_sha256"]}", 4' in manifest or \
                   f'{{ "{m.lower()}-{b}", "{m}", "{b}", "{p["kernel_sha256"]}", 5' in manifest or \
                   f'{{ "{m.lower()}-{b}", "{m}", "{b}", "{p["kernel_sha256"]}", 9' in manifest
            out = subprocess.run([str(tmp / "t"), m, b], capture_output=True, text=True, check=True).stdout
            got = dict(l.split("=", 1) for l in out.splitlines())
            # Compare enum value via reference run for shared targets.
            ref_out = subprocess.run([str(tmp / "t"), "iPad14,5", "24A446"], capture_output=True, text=True, check=True).stdout \
                if m == "iPad14,4" else (
                subprocess.run([str(tmp / "t"), "iPad17,1", "24B156"], capture_output=True, text=True, check=True).stdout
                if m == "iPad17,4" else None)
            if ref_out:
                ref_got = dict(l.split("=", 1) for l in ref_out.splitlines())
                assert got["target"] == ref_got["target"], (m, got, ref_got)
                assert int(got["allproc"], 16) == int(ref_got["allproc"], 16) == ap
            else:
                assert int(got["allproc"], 16) == ap
                assert int(got["target"]) != 0
            assert int(got["guard"], 16) == guard
            r = next(x for x in gsm.load() if x["machine"] == m and x["build"] == b)
            ok, _ = gsm.admitted(exe_a, r)
            assert not ok and gsm.classify(exe_a, r) == "Experimental", (m, b)
            print(f"ok   {m} {b} Experimental target wired, allproc {hex(ap)}")

        # iPhone12,1 24A435 aliases to allowlisted 24A446 and the exact A13 RemoteCall target.
        out = subprocess.run([str(tmp / "t"), "iPhone12,1", "24A435"], capture_output=True, text=True, check=True).stdout
        ref = subprocess.run([str(tmp / "t"), "iPhone12,1", "24A446"], capture_output=True, text=True, check=True).stdout
        got = dict(l.split("=", 1) for l in out.splitlines())
        ref_got = dict(l.split("=", 1) for l in ref.splitlines())
        assert got["build_alias"] == "24A446"
        assert got["target"] == ref_got["target"] and int(got["allproc"], 16) == int(ref_got["allproc"], 16)
        r = next(x for x in gsm.load() if x["machine"] == "iPhone12,1" and x["build"] == "24A435")
        ok, _ = gsm.admitted(exe_a, r)
        assert ok, "iPhone12,1 24A435 should be admitted via the 24A446 allowlist"
        print("ok   iPhone12,1 24A435 aliases to allowlisted 24A446 target")


if __name__ == "__main__":
    run()
    print("PASS: remaining coverable gaps wired")
