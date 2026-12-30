#!/usr/bin/env python3
"""27 offline-derived iOS 27 candidate profiles are Experimental and RemoteCall-wired.

All offsets come from exact Apple kernelcaches (IPSWs, OTA zips, or RC IPSWs) via
OffsetFinder2, rcfinder, and XPF kernelSymbol.allproc. None has run on hardware:
each pair stays off TerminusCyanideOffsetsSupported and is admitted only when the
user opts into Experimental mode (TerminusExperimentalEntry: manifest plan == 1,
supported == 1, not allowlisted, not a beta build).
"""
import json
import pathlib
import subprocess
import sys
import tempfile
import unittest

ROOT = pathlib.Path(__file__).resolve().parents[2]
CY = ROOT / "Cyanide"
KRW = CY / "terminus/sources/krw"
PROFILES = ROOT / "tools/terminus/device_profiles"
sys.path.insert(0, str(ROOT / "tools/terminus"))
import gen_support_matrix as gsm  # noqa: E402

CASES = [{'file': 'ipad12,1-24a446', 'machine': 'iPad12,1', 'build': '24A446', 'ident': 'ipad12,1-24A446', 'enum': 'KRWDuoRemoteCallTarget24A446iPad12_1', 'allproc': 18446744005170512192, 'sha': 'b05907a11b644f348d95c1d0bc6698256c12d2b8e587cd61998d45b2038ee37c', 'hwx': 3, 'pid_hash': 18446744005170769800}, {'file': 'ipad12,1-24b156', 'machine': 'iPad12,1', 'build': '24B156', 'ident': 'ipad12,1-24B156', 'enum': 'KRWDuoRemoteCallTarget24B156iPad12_1', 'allproc': 18446744005170790912, 'sha': '19a5fc8c7eed62377995fda89b2f620760e99613aa00c27427240c83df555912', 'hwx': 3, 'pid_hash': 18446744005171048536}, {'file': 'ipad13,1-24a437', 'machine': 'iPad13,1', 'build': '24A437', 'ident': 'ipad13,1-24A437', 'enum': 'KRWDuoRemoteCallTarget24A437iPad13_1', 'allproc': 18446744005172348288, 'sha': '66379122d3dc7d5282ecf481565acfc0f027715a4c4f2f9ced410019ec82e44a', 'hwx': 4, 'pid_hash': 18446744005172605576}, {'file': 'ipad13,18-24a446', 'machine': 'iPad13,18', 'build': '24A446', 'ident': 'ipad13,18-24A446', 'enum': 'KRWDuoRemoteCallTarget24A446iPad13_18', 'allproc': 18446744005173560704, 'sha': '03c2bad04ddbafedc8e3534e74670967012fc122548ea6314976317d32bae1dd', 'hwx': 4, 'pid_hash': 18446744005173817992}, {'file': 'ipad13,18-24b156', 'machine': 'iPad13,18', 'build': '24B156', 'ident': 'ipad13,18-24B156', 'enum': 'KRWDuoRemoteCallTarget24B156iPad13_18', 'allproc': 18446744005173806656, 'sha': '932bb799d9ac84aafbe232586b79eeef9908f6d6d37caa0735e5fc2a9409b6b8', 'hwx': 4, 'pid_hash': 18446744005174068072}, {'file': 'ipad13,4-24a446', 'machine': 'iPad13,4', 'build': '24A446', 'ident': 'ipad13,4-24A446', 'enum': 'KRWDuoRemoteCallTarget24A446iPad13_4', 'allproc': 18446741874877580608, 'sha': 'd6715b5884f85814e9a13420de892903780f9ecc3adc5f4a3f8e7753e42987c2', 'hwx': 4, 'pid_hash': 18446741874877837960}, {'file': 'ipad13,5-24a437', 'machine': 'iPad13,5', 'build': '24A437', 'ident': 'ipad13,5-24A437', 'enum': 'KRWDuoRemoteCallTarget24A437iPad13_5', 'allproc': 18446741874877580608, 'sha': 'd4833e163c6682ef6191673099b13014185a1eb721ca7ab37f03bd2238d4d4ae', 'hwx': 4, 'pid_hash': 18446741874877837960}, {'file': 'ipad13,6-24a446', 'machine': 'iPad13,6', 'build': '24A446', 'ident': 'ipad13,6-24A446', 'enum': 'KRWDuoRemoteCallTarget24A446iPad13_6', 'allproc': 18446741874877580608, 'sha': 'd6715b5884f85814e9a13420de892903780f9ecc3adc5f4a3f8e7753e42987c2', 'hwx': 4, 'pid_hash': 18446741874877837960}, {'file': 'ipad13,8-24a446', 'machine': 'iPad13,8', 'build': '24A446', 'ident': 'ipad13,8-24A446', 'enum': 'KRWDuoRemoteCallTarget24A446iPad13_8', 'allproc': 18446741874877580608, 'sha': 'd6715b5884f85814e9a13420de892903780f9ecc3adc5f4a3f8e7753e42987c2', 'hwx': 4, 'pid_hash': 18446741874877837960}, {'file': 'ipad14,1-24a446', 'machine': 'iPad14,1', 'build': '24A446', 'ident': 'ipad14,1-24A446', 'enum': 'KRWDuoRemoteCallTarget24A446iPad14_1', 'allproc': 18446744005176608128, 'sha': 'c9e989168b75a750dcdd3d5ed07506ea61d7bfe775c548322b79e0fd47898ad8', 'hwx': 5, 'pid_hash': 18446744005176869368}, {'file': 'ipad14,3-24a437', 'machine': 'iPad14,3', 'build': '24A437', 'ident': 'ipad14,3-24A437', 'enum': 'KRWDuoRemoteCallTarget24A437iPad14_3', 'allproc': 18446741874877908288, 'sha': '72894b150e2abee55e2b2bf8a3e9d5631ddfa623fb8a3cfc40d0c6981c776835', 'hwx': 5, 'pid_hash': 18446741874878165496}, {'file': 'ipad14,8-24a435', 'machine': 'iPad14,8', 'build': '24A435', 'ident': 'ipad14,8-24A435', 'enum': 'KRWDuoRemoteCallTarget24A435iPad14_8', 'allproc': 18446741874879071552, 'sha': '65d4323660ed06e149160282592c5a2f1c6bbee10e1b13fb80a485ba755a9d63', 'hwx': 5, 'pid_hash': 0}, {'file': 'ipad14,8-24a446', 'machine': 'iPad14,8', 'build': '24A446', 'ident': 'ipad14,8-24A446', 'enum': 'KRWDuoRemoteCallTarget24A446iPad14_8', 'allproc': 18446741874879071552, 'sha': 'cfedf8026e444914b0b92d6908e904242d6aa21034957a967c7a3da5dd803137', 'hwx': 5, 'pid_hash': 18446741874879328760}, {'file': 'ipad15,3-24a437', 'machine': 'iPad15,3', 'build': '24A437', 'ident': 'ipad15,3-24A437', 'enum': 'KRWDuoRemoteCallTarget24A437iPad15_3', 'allproc': 18446744005182801280, 'sha': '946ff385309a77f1adfa4b00adc6c0b26bfbba7eda7e2a8da73de4b8c2c930c1', 'hwx': 6, 'pid_hash': 18446744005183062536}, {'file': 'ipad15,7-24a446', 'machine': 'iPad15,7', 'build': '24A446', 'ident': 'ipad15,7-24A446', 'enum': 'KRWDuoRemoteCallTarget24A446iPad15_7', 'allproc': 18446744005172806016, 'sha': '1a7a9f4be94cbbe700f43cdb9c52f24b6d10af84a95f08d7e6406340edf9fef5', 'hwx': 6, 'pid_hash': 18446744005173063944}, {'file': 'ipad15,7-24b119', 'machine': 'iPad15,7', 'build': '24B119', 'ident': 'ipad15,7-24B119', 'enum': 'KRWDuoRemoteCallTarget24B119iPad15_7', 'allproc': 18446744005173051968, 'sha': '0ed8204da41f0efaeee1592d92c77218375cf2739d4f7cd977b1058b7b174ae4', 'hwx': 6, 'pid_hash': 18446744005173309928}, {'file': 'ipad15,7-24b156', 'machine': 'iPad15,7', 'build': '24B156', 'ident': 'ipad15,7-24B156', 'enum': 'KRWDuoRemoteCallTarget24B156iPad15_7', 'allproc': 18446744005173051968, 'sha': '348c924b83a0014e8cc9970b9c4cab501143e9adc6499fa0ea6cffd1dddc1e6f', 'hwx': 6, 'pid_hash': 18446744005173309928}, {'file': 'ipad16,1-24a437', 'machine': 'iPad16,1', 'build': '24A437', 'ident': 'ipad16,1-24A437', 'enum': 'KRWDuoRemoteCallTarget24A437iPad16_1', 'allproc': 18446744005179082112, 'sha': 'a2c5610092144b61982a6717669cce2b56ef7e681b1bd69caaf6a036ff1824ef', 'hwx': 7, 'pid_hash': 18446744005179343368}, {'file': 'ipad16,3-24a446', 'machine': 'iPad16,3', 'build': '24A446', 'ident': 'ipad16,3-24A446', 'enum': 'KRWDuoRemoteCallTarget24A446iPad16_3', 'allproc': 18446741874880825664, 'sha': 'c4f690dc136e0599348a95c2d255085bfd5e0fa0bba2a01d164f465498b79534', 'hwx': 7, 'pid_hash': 18446741874881500168}, {'file': 'ipad16,3-24b156', 'machine': 'iPad16,3', 'build': '24B156', 'ident': 'ipad16,3-24B156', 'enum': 'KRWDuoRemoteCallTarget24B156iPad16_3', 'allproc': 18446741874881120832, 'sha': '445772802ed3c7ad1516865114a6fd8f6471554274e72b7f0d8e227458b54c00', 'hwx': 7, 'pid_hash': 18446741874881795560}, {'file': 'ipad16,5-24a437', 'machine': 'iPad16,5', 'build': '24A437', 'ident': 'ipad16,5-24A437', 'enum': 'KRWDuoRemoteCallTarget24A437iPad16_5', 'allproc': 18446741874880825664, 'sha': 'e1518e1d91c66b9974b224d00eedbd8bbb821f259af45060db82ee3fae9896ff', 'hwx': 7, 'pid_hash': 18446741874881500168}, {'file': 'ipad16,6-24a446', 'machine': 'iPad16,6', 'build': '24A446', 'ident': 'ipad16,6-24A446', 'enum': 'KRWDuoRemoteCallTarget24A446iPad16_6', 'allproc': 18446741874880825664, 'sha': 'c4f690dc136e0599348a95c2d255085bfd5e0fa0bba2a01d164f465498b79534', 'hwx': 7, 'pid_hash': 18446741874881500168}, {'file': 'ipad17,1-24a437', 'machine': 'iPad17,1', 'build': '24A437', 'ident': 'ipad17,1-24A437', 'enum': 'KRWDuoRemoteCallTarget24A437iPad17_1', 'allproc': 18446741874880368384, 'sha': '65a477ef6fd8a7a25b2b762211334500eca847ce257306b8d5b8c7624cf7bf2f', 'hwx': 9, 'pid_hash': 18446741874881115928}, {'file': 'ipad17,1-24a446', 'machine': 'iPad17,1', 'build': '24A446', 'ident': 'ipad17,1-24A446', 'enum': 'KRWDuoRemoteCallTarget24A446iPad17_1', 'allproc': 18446741874880368384, 'sha': '38e6d9fa5f789b8228f4617ef4c6d2a3fd8ab564abdc9b62920f1db53fc1780a', 'hwx': 9, 'pid_hash': 18446741874881115928}, {'file': 'iphone16,2-24b115', 'machine': 'iPhone16,2', 'build': '24B115', 'ident': 'iphone16,2-24B115', 'enum': 'KRWDuoRemoteCallTarget24B115iPhone16_2', 'allproc': 18446744005178492480, 'sha': 'acc820aec59f9ae6dd5ee4a215aaddbcee8dceb0cd4fc3d8dcd3f648a0c16a1e', 'hwx': 7, 'pid_hash': 18446744005178753768}, {'file': 'iphone17,2-24b115', 'machine': 'iPhone17,2', 'build': '24B115', 'ident': 'iphone17,2-24B115', 'enum': 'KRWDuoRemoteCallTarget24B115iPhone17_2', 'allproc': 18446744005182866304, 'sha': '56789572f17f5e924709a14e7c333a4477ada7ff5b3986d6f15671922658f8f0', 'hwx': 9, 'pid_hash': 0}, {'file': 'iphone19,4-24b91020', 'machine': 'iPhone19,4', 'build': '24B91020', 'ident': 'iphone19,4-24B91020', 'enum': 'KRWDuoRemoteCallTarget24B91020', 'allproc': 18446741874879367488, 'sha': '13f15d9569a840202293d5c701fd46f5f4ac4cf6c3217d0a09fb205f0fd1439b', 'hwx': 11, 'pid_hash': 18446741874880117288}]

HARNESS = r"""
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
__TARGET_NAMES__
    return "other";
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
    printf("allproc=0x%llx\n", (unsigned long long)o->allproc);
    printf("pid_hash_descriptor=0x%llx\n", (unsigned long long)o->pid_hash_descriptor);
    printf("platform_task_policy=0x%llx\n", (unsigned long long)o->platform_task_policy);
    printf("proc_pid=0x%x\n", o->proc_pid);
    printf("proc_name=0x%x\n", o->proc_name);
    printf("proc_ro=0x%x\n", o->proc_ro);
    printf("thread_t_tro=0x%x\n", o->thread_t_tro);
    printf("thread_tro_task=0x%x\n", o->thread_ro_task);
    printf("task_exc_guard=0x%x\n", o->task_exc_guard);
    printf("osr=0x%x\n", o->thread_mach_exc_os_reason);
    printf("met=0x%x\n", o->thread_mach_exc_type);
    printf("mcode=0x%x\n", o->thread_mach_exc_code);
    printf("msub=0x%x\n", o->thread_mach_exc_subcode);
    return 0;
}
"""

CONTROLS = [
    # Already-supported pairs must keep their pre-existing targets.
    ("iPhone12,1", "24B120", "KRWDuoRemoteCallTarget24B119A13"),
    ("iPad14,5", "24A446", "KRWDuoRemoteCallTarget24A446iPad14_5"),
    ("iPad16,1", "24B156", "KRWDuoRemoteCallTarget24B156iPad16_1"),
    ("iPhone19,4", "24A94425", "KRWDuoRemoteCallTarget24A94425"),
    # A pair we did not derive must stay unsupported by RemoteCall.
    ("iPad12,1", "24B119", "KRWDuoRemoteCallTargetUnsupported"),
]


class Offline27CandidateTests(unittest.TestCase):
    def test_profile_json_manifest_and_identity_rows(self):
        manifest = (KRW / "kernel_manifest.h").read_text()
        identities = (KRW / "target_profile.m").read_text()
        header = (KRW / "offsets_24a94425.h").read_text()
        for c in CASES:
            with self.subTest(pair=c["ident"]):
                p = json.loads((PROFILES / f"{c['file']}.json").read_text())
                self.assertEqual(p["machine"], c["machine"])
                self.assertEqual(p["build"], c["build"])
                self.assertEqual(p["kernel_sha256"], c["sha"])
                self.assertFalse(p["runtime_validated"])
                self.assertIs(p["terminus_plan"]["plan_supported"], True)
                self.assertNotIn("imported_from", p)
                self.assertEqual(p["remotecall"], c["enum"])
                self.assertEqual(int(p["evidence"]["allproc"], 16), c["allproc"])
                self.assertEqual(p["evidence"]["allproc"].lower(),
                                 f"{c['allproc']:#x}")
                row = (f'{{ "{c["ident"]}", "{c["machine"]}", "{c["build"]}", '
                       f'"{c["sha"]}", {c["hwx"]}, 0, 1, 1 }},')
                self.assertIn(row, manifest)
                self.assertIn(f'.identifier = "{c["ident"]}", .machine = "{c["machine"]}", '
                              f'.build = "{c["build"]}"', identities)
                self.assertNotIn("0b31da48",
                                 (PROFILES / f"{c['file']}.json").read_text().lower())
        self.assertNotIn("0b31da48", header.lower())

    def test_allowlist_untouched_and_classified_experimental(self):
        rows = { (r["machine"], r["build"]): r for r in gsm.load() }
        with tempfile.TemporaryDirectory() as tmp:
            exe = gsm.build_harness(tmp)
            for c in CASES:
                with self.subTest(pair=c["ident"]):
                    r = rows[(c["machine"], c["build"])]
                    ok, files_only = gsm.admitted(exe, r)
                    self.assertFalse(ok)
                    self.assertFalse(files_only)
                    self.assertEqual(gsm.classify(exe, r), "Experimental")
        matrix = (ROOT / "SUPPORT-MATRIX.md").read_text()
        for c in CASES:
            self.assertIn(f"| {c['machine']} |", matrix)
        self.assertIn("| iPhone Duo | iPhone19,4 | A20 Pro | Experimental |", matrix)

    def test_generators_are_up_to_date(self):
        for gen in ("gen_kernel_manifest.py", "gen_support_matrix.py"):
            r = subprocess.run([sys.executable, str(ROOT / "tools/terminus" / gen), "--check"],
                               capture_output=True, text=True)
            self.assertEqual(r.returncode, 0, r.stdout + r.stderr)

    def test_remote_call_targets_and_offsets_host_harness(self):
        all_enums = [c["enum"] for c in CASES] + [e for _, _, e in CONTROLS if e not in ("other", "KRWDuoRemoteCallTargetUnsupported")]
        all_enums.append("KRWDuoRemoteCallTargetUnsupported")
        names = "\n".join(f'    if (target == {e}) return "{e}";' for e in dict.fromkeys(all_enums))
        src = HARNESS.replace("__TARGET_NAMES__", names)
        with tempfile.TemporaryDirectory() as tmp:
            tmp = pathlib.Path(tmp)
            (tmp / "t.c").write_text(src)
            subprocess.run(["clang", "-w", "-I", str(KRW), str(tmp / "t.c"),
                            "-o", str(tmp / "t")], check=True)
            for c in CASES:
                with self.subTest(pair=c["ident"]):
                    out = subprocess.run([str(tmp / "t"), c["machine"], c["build"]],
                                         check=True, capture_output=True, text=True).stdout
                    got = dict(line.split("=", 1) for line in out.splitlines())
                    self.assertEqual(got.pop("target"), c["enum"])
                    vals = {k: int(v, 16) for k, v in got.items()}
                    self.assertEqual(vals["allproc"], c["allproc"])
                    self.assertEqual(vals["pid_hash_descriptor"], c["pid_hash"])
                    self.assertEqual(vals["proc_ro"], 0x18)
                    self.assertTrue(0x50 <= vals["proc_pid"] <= 0x80)
                    self.assertTrue(0x500 <= vals["proc_name"] <= 0x700)
                    self.assertGreater(vals["thread_t_tro"], 0)
                    osr = vals["osr"]
                    self.assertEqual(vals["met"], osr + 4)
                    self.assertEqual(vals["mcode"], osr + 8)
                    self.assertEqual(vals["msub"], osr + 0x10)
                    self.assertTrue(0x380 <= osr <= 0x420)
            for machine, build, expected in CONTROLS:
                out = subprocess.run([str(tmp / "t"), machine, build],
                                     check=True, capture_output=True, text=True).stdout
                self.assertTrue(out.startswith(f"target={expected}\n"),
                                (machine, build, out))


if __name__ == "__main__":
    unittest.main()
