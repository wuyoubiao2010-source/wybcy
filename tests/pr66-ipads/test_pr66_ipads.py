#!/usr/bin/env python3
"""Terminus PR #66's three iPad rows are Experimental and target-wired."""
import json
import pathlib
import re
import subprocess
import tempfile

ROOT = pathlib.Path(__file__).resolve().parents[2]
CY = ROOT / "Cyanide"
KRW = CY / "terminus/sources/krw"
PROFILES = ROOT / "tools/terminus/device_profiles"

# Every target field below is checked against the exact profile/offsets data.
CASES = {
    "ipad14,5-24a446": {
        "machine": "iPad14,5", "build": "24A446", "hwx": 5, "geometry": "redirect",
        "sha": "9bb7bb122e30182d6339e1078d0ebe5a98ac9d1b755e93e8704e868c0d449e5a",
        "target": "KRWDuoRemoteCallTarget24A446iPad14_5", "target_label": "iPad14,5",
        "offsets": {
            "allproc": 0xfffffe000b6bc540, "pid_hash_descriptor": 0xfffffe000b6fb1f8,
            "platform_task_policy": 0, "proc_name": 0x56d, "proc_task": 0x768,
            "task_exc_guard": 0x614, "task_map_access_flags": 0x6c8,
            "task_map": 0x28, "task_itk_space": 0x310, "task_threads": 0x50,
            "task_shared_region_slide": 0x644,
            "thread_task_threads": 0x400, "thread_t_tro": 0x410,
            "thread_control_port": 0x448, "thread_machine_user_state": 0x110,
            "thread_machine_cpu_data": 0x1b8, "thread_rop_pid": 0x1c8,
            "thread_jop_pid": 0x1d0, "thread_mutex_lck_mtx_data": 0x438,
            "thread_ctid": 0x4e8, "thread_mach_exc_os_reason": 0x3b0,
            "thread_mach_exc_type": 0x3b4, "thread_mach_exc_code": 0x3b8,
            "thread_mach_exc_subcode": 0x3c0, "thread_ipc_active": 0x42b,
            "thread_ast": 0x42c, "thread_size": 0x5d0,
            "thread_zone_element_size": 0x7d0,
        },
    },
    "ipad16,1-24b156": {
        "machine": "iPad16,1", "build": "24B156", "hwx": 7, "geometry": "legacy",
        "sha": "a7dc6ed077b1b41edd91a1259fa0a5fa8006f3bfcdf05a4e85d31586b0001fbf",
        "target": "KRWDuoRemoteCallTarget24B156iPad16_1", "target_label": "iPad16,1",
        "offsets": {
            "allproc": 0xfffffff00b424640, "pid_hash_descriptor": 0xfffffff00b4642e8,
            "platform_task_policy": 0, "proc_name": 0x55c, "proc_task": 0,
            "task_exc_guard": 0x614, "task_map_access_flags": 0x6c8,
            "task_map": 0x28, "task_itk_space": 0x310, "task_threads": 0x50,
            "task_shared_region_slide": 0x648,
            "thread_task_threads": 0x400, "thread_t_tro": 0x410,
            "thread_control_port": 0x448, "thread_machine_user_state": 0x110,
            "thread_machine_cpu_data": 0x1b8, "thread_rop_pid": 0x1c8,
            "thread_jop_pid": 0x1d0, "thread_mutex_lck_mtx_data": 0x438,
            "thread_ctid": 0x4e8, "thread_mach_exc_os_reason": 0x3b0,
            "thread_mach_exc_type": 0x3b4, "thread_mach_exc_code": 0x3b8,
            "thread_mach_exc_subcode": 0x3c0, "thread_ipc_active": 0x42b,
            "thread_ast": 0x42c, "thread_size": 0x5d0,
            "thread_zone_element_size": 0x7d0,
        },
    },
    "ipad17,1-24b156": {
        "machine": "iPad17,1", "build": "24B156", "hwx": 9, "geometry": "legacy",
        "sha": "26766ede824116440f25d3f21392e6a2882a02927643b9abdd7bf92215de2da4",
        "target": "KRWDuoRemoteCallTarget24B156iPad17_1", "target_label": "iPad17,1",
        "offsets": {
            "allproc": 0xfffffe000b96d000, "pid_hash_descriptor": 0xfffffe000ba238f8,
            "platform_task_policy": 0, "proc_name": 0x56d, "proc_task": 0x768,
            "task_exc_guard": 0x614, "task_map_access_flags": 0x6c8,
            "task_map": 0x28, "task_itk_space": 0x310, "task_threads": 0x50,
            "task_shared_region_slide": 0x640,
            "thread_task_threads": 0x410, "thread_t_tro": 0x420,
            "thread_control_port": 0x458, "thread_machine_user_state": 0x110,
            "thread_machine_cpu_data": 0x1b8, "thread_rop_pid": 0x1d0,
            "thread_jop_pid": 0x1d8, "thread_mutex_lck_mtx_data": 0x448,
            "thread_ctid": 0x4f8, "thread_mach_exc_os_reason": 0x3c0,
            "thread_mach_exc_type": 0x3c4, "thread_mach_exc_code": 0x3c8,
            "thread_mach_exc_subcode": 0x3d0, "thread_ipc_active": 0x43b,
            "thread_ast": 0x43c, "thread_size": 0x5e0,
            "thread_zone_element_size": 0x7e0,
        },
    },
}


def body(text, head, end="\n}\n"):
    start = text.index(head)
    return text[start:text.index(end, start) + len(end)]


def check_profiles():
    for ident, case in CASES.items():
        profile = json.loads((PROFILES / f"{ident}.json").read_text())
        assert profile["machine"] == case["machine"]
        assert profile["build"] == case["build"]
        assert profile["kernel_sha256"] == case["sha"]
        hwx = profile.get("hwx_cpu_subtype")
        if hwx is None:
            hwx = (profile.get("evidence") or {}).get("hwx_cpu_subtype")
        assert hwx == case["hwx"], (ident, hwx)
        plan = profile["terminus_plan"]
        assert plan["plan_supported"] is True
        assert plan["geometry_class"] == case["geometry"]
        assert profile["runtime_validated"] is False
        assert profile["imported_from"] == "Ping-2o/ios-offsets-db"
        assert profile["remotecall"] == case["target"]

    manifest = (KRW / "kernel_manifest.h").read_text()
    for ident, case in CASES.items():
        row_ident = f'{case["machine"].lower()}-{case["build"]}'
        row = (f'{{ "{row_ident}", "{case["machine"]}", "{case["build"]}", '
               f'"{case["sha"]}", {case["hwx"]}, 1, 1, 1 }},')
        assert row in manifest, row

    gate = body((CY / "kexploit/terminus_backend.m").read_text(),
                "static bool TerminusCyanideOffsetsSupported(")
    for case in CASES.values():
        assert f'@"{case["machine"]}"' not in gate, case["machine"]


TARGET_HARNESS = r'''
#include <stdint.h>
#include <stdio.h>
#include <string.h>
#include <sys/sysctl.h>

static const char *gMachine;
static const char *gBuild;

static int fake_sysctlbyname(const char *name, void *out, size_t *size,
                             void *newp, size_t newlen) {
    (void)newp; (void)newlen;
    const char *value = NULL;
    if (strcmp(name, "hw.machine") == 0) value = gMachine;
    else if (strcmp(name, "kern.osversion") == 0) value = gBuild;
    if (!value) return -1;
    size_t need = strlen(value) + 1;
    if (out) {
        if (*size < need) return -1;
        memcpy(out, value, need);
    }
    *size = need;
    return 0;
}

#define sysctlbyname fake_sysctlbyname
uint64_t TerminusResolvedAllproc = 0;
uint64_t TerminusResolvedPidHashDescriptor = 0;
uint64_t TerminusResolvedPlatformTaskPolicy = 0;
uint32_t TerminusResolvedProcTaskOffset = 0;
uint32_t TerminusResolvedThreadTROOffset = 0;
uint32_t TerminusResolvedThreadROTaskOffset = 0;
uint32_t TerminusResolvedTaskSharedSlideOffset = 0;
#include "offsets_24a94425.h"

static const char *TargetName(KRWDuoRemoteCallTarget target) {
    if (target == KRWDuoRemoteCallTarget24A446iPad14_5) return "iPad14,5";
    if (target == KRWDuoRemoteCallTarget24B156iPad16_1) return "iPad16,1";
    if (target == KRWDuoRemoteCallTarget24B156iPad17_1) return "iPad17,1";
    if (target == KRWDuoRemoteCallTarget24B156A17) return "A17";
    if (target == KRWDuoRemoteCallTarget24A446M1) return "M1";
    return "unsupported";
}

int main(int argc, char **argv) {
    if (argc != 3) return 2;
    gMachine = argv[1];
    gBuild = argv[2];
    KRWDuoRemoteCallTarget target = KRWDuoRemoteCallCurrentTarget();
    printf("target=%s\n", TargetName(target));
    if (target == KRWDuoRemoteCallTargetUnsupported) return 0;
    const KRWDuoRemoteCallOffsets *o = KRWDuoRemoteCallOffsetsForCurrentTarget();
    if (!o) return 1;
#define P(field) printf("%s=0x%llx\n", #field, (unsigned long long)o->field)
    P(allproc); P(pid_hash_descriptor); P(platform_task_policy);
    P(proc_name); P(proc_task); P(task_exc_guard); P(task_map_access_flags);
    P(task_map); P(task_itk_space); P(task_threads);
    P(task_shared_region_slide); P(thread_task_threads); P(thread_t_tro);
    P(thread_control_port); P(thread_machine_user_state);
    P(thread_machine_cpu_data); P(thread_rop_pid); P(thread_jop_pid);
    P(thread_mutex_lck_mtx_data); P(thread_ctid);
    P(thread_mach_exc_os_reason); P(thread_mach_exc_type);
    P(thread_mach_exc_code); P(thread_mach_exc_subcode);
    P(thread_ipc_active); P(thread_ast); P(thread_size);
    P(thread_zone_element_size);
    return 0;
}
'''


MTE_HARNESS = r'''
#include <stdbool.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <sys/sysctl.h>

static const char *gMachine;
static int fake_sysctlbyname(const char *name, void *out, size_t *size,
                             void *newp, size_t newlen) {
    (void)newp; (void)newlen;
    if (strcmp(name, "hw.machine") != 0 || !gMachine) return -1;
    size_t need = strlen(gMachine) + 1;
    if (out) {
        if (*size < need) return -1;
        memcpy(out, gMachine, need);
    }
    *size = need;
    return 0;
}
#define sysctlbyname fake_sysctlbyname
''' + body((CY / "kexploit/offsets.m").read_text(), "bool device_has_mte(void) {") + r'''
int main(int argc, char **argv) {
    if (argc != 2) return 2;
    gMachine = argv[1];
    printf("%d\n", device_has_mte() ? 1 : 0);
    return 0;
}
'''


def compile_and_run():
    with tempfile.TemporaryDirectory() as tmp:
        tmp = pathlib.Path(tmp)
        (tmp / "target.c").write_text(TARGET_HARNESS)
        subprocess.run(["clang", "-w", "-I", str(KRW), tmp / "target.c",
                        "-o", tmp / "target"], check=True)
        for case in CASES.values():
            out = subprocess.run([tmp / "target", case["machine"], case["build"]],
                                 check=True, capture_output=True, text=True).stdout
            got = dict(line.split("=", 1) for line in out.splitlines())
            assert got.pop("target") == case["target_label"], (case["machine"], got)
            for name, expected in case["offsets"].items():
                assert int(got[name], 16) == expected, (case["machine"], name, got[name])

        for machine, build, label in (("iPhone16,1", "24B156", "A17"),
                                      ("iPad13,17", "24A446", "M1")):
            out = subprocess.run([tmp / "target", machine, build], check=True,
                                 capture_output=True, text=True).stdout
            assert out.startswith(f"target={label}\n"), (machine, out)
        for machine, build in (("iPad14,5", "24A437"), ("iPad16,1", "24A5370h"),
                               ("iPad17,1", "24B119")):
            out = subprocess.run([tmp / "target", machine, build], check=True,
                                 capture_output=True, text=True).stdout
            assert out.startswith("target=unsupported\n"), (machine, out)

        (tmp / "mte.c").write_text(MTE_HARNESS)
        subprocess.run(["clang", "-w", tmp / "mte.c", "-o", tmp / "mte"], check=True)
        for machine, expected in (("iPad14,5", 1), ("iPad14,6", 1),
                                  ("iPad13,17", 0), ("iPad16,1", 0),
                                  ("iPad17,1", 1), ("iPhone18,3", 1),
                                  ("iPhone17,3", 0)):
            out = subprocess.run([tmp / "mte", machine], check=True,
                                 capture_output=True, text=True).stdout.strip()
            assert out == str(expected), (machine, out)


def main():
    check_profiles()
    offsets = (CY / "kexploit/offsets.m").read_text()
    assert "CPUFAMILY_ARM_HIDRA" in offsets
    assert 'strcmp(machine, "iPad14,5") == 0' in body(
        offsets, "bool device_has_mte(void) {")
    compile_and_run()
    print("PR #66 iPads ok")


if __name__ == "__main__":
    main()
