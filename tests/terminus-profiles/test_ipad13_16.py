#!/usr/bin/env python3
"""iPad13,16 shares the validated iPad13,17 kernel but stays Experimental."""
import json
import pathlib
import unittest

ROOT = pathlib.Path(__file__).resolve().parents[2]
CY = ROOT / "Cyanide"
KRW = CY / "terminus/sources/krw"
PROFILES = ROOT / "tools/terminus/device_profiles"


def body(text, head, end="\n}\n"):
    start = text.index(head)
    return text[start:text.index(end, start) + len(end)]


class IPad1316ExperimentalTests(unittest.TestCase):
    def test_profiles_share_the_validated_m1_kernel(self):
        for build in ("24A437", "24A446"):
            with self.subTest(build=build):
                candidate = json.loads(
                    (PROFILES / f"ipad13,16-{build.lower()}.json").read_text())
                validated = json.loads(
                    (PROFILES / f"ipad13,17-{build.lower()}.json").read_text())
                self.assertEqual(candidate["kernel_sha256"],
                                 validated["kernel_sha256"])
                self.assertEqual(candidate["machine"], "iPad13,16")
                self.assertEqual(candidate["hwx_cpu_subtype"], 4)
                self.assertEqual(candidate["terminus_plan"],
                                 validated["terminus_plan"])
                self.assertTrue(candidate["terminus_plan"]["plan_supported"])
                self.assertFalse(candidate["runtime_validated"])

    def test_candidate_is_not_admitted_as_confirmed(self):
        gate = body((CY / "kexploit/terminus_backend.m").read_text(),
                    "static bool TerminusCyanideOffsetsSupported(")
        self.assertNotIn('@"iPad13,16"', gate)
        self.assertIn('@"iPad13,17"', gate)

    def test_m1_target_and_geometry_cover_ipad13_16(self):
        target = body((KRW / "target.m").read_text(),
                      "static BOOL KRWIsIPadAir5M1(void) {")
        self.assertIn('strcmp(machine, "iPad13,16") == 0', target)
        self.assertIn('strcmp(machine, "iPad13,17") == 0', target)
        selection = body((KRW / "offsets_24a94425.h").read_text(),
                         "static inline KRWDuoRemoteCallTarget "
                         "KRWDuoRemoteCallCurrentTarget(void)\n{")
        self.assertIn('KRWDuoSystemValueEquals("hw.machine", "iPad13,16")',
                      selection)
        self.assertIn("KRWDuoRemoteCallTarget24A446M1", selection)

    def test_build_alias_keeps_the_shared_27_0_kernel(self):
        aliases = (KRW / "build_alias.h").read_text()
        block = aliases[aliases.index("kDevices24A437Only"):]
        block = block[:block.index("};")]
        self.assertIn('"iPad13,16"', block)
        self.assertIn('"iPad13,17"', block)


if __name__ == "__main__":
    unittest.main()
