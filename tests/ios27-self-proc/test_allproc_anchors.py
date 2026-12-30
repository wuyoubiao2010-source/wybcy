#!/usr/bin/env python3
"""The iPhone 16 A17 process anchors match the exact 24A446 profiles.

The old 0xfffffff00b31da48 anchor made proc_self's allproc fallback follow
a pointer into a per-CPU zone. The kernel's copyout then panicked in
zone_element_bounds_check (issues #40 and #86).
"""
import json
import pathlib
import unittest

ROOT = pathlib.Path(__file__).resolve().parents[2]
CY = ROOT / "Cyanide"
KRW = CY / "terminus/sources/krw"
PROFILES = ROOT / "tools/terminus/device_profiles"

ALLPROC_24A446 = "0xfffffff00b364580"
KERNPROC_24A446 = "0xfffffff007d93358"
ALLPROC_24B119 = "0xfffffff00b3b0640"


def function_body(text, head, end="\n}\n"):
    start = text.index(head)
    return text[start:text.index(end, start) + len(end)]


class IPhone16AllprocAnchorTests(unittest.TestCase):
    @classmethod
    def setUpClass(cls):
        cls.backend = (CY / "kexploit/terminus_backend.m").read_text()
        cls.offsets = (KRW / "offsets_24a94425.h").read_text()
        cls.anchors_text = (PROFILES / "allproc-anchors.json").read_text()
        cls.profile_text = (PROFILES / "iphone16,1-24a446.json").read_text()
        cls.anchors = json.loads(cls.anchors_text)["anchors"]
        cls.profile = json.loads(cls.profile_text)

    def test_backend_has_the_exact_24a446_anchors(self):
        allproc = function_body(
            self.backend, "static uint64_t TerminusAllprocStatic(const char *identifier)")
        kernproc = function_body(
            self.backend, "static uint64_t TerminusKernprocGlobalStatic(const char *identifier)")
        for machine in ("iphone16,1-24A446", "iphone16,2-24A446"):
            self.assertIn(f'strcmp(identifier, "{machine}") == 0', allproc)
            self.assertIn(f'strcmp(identifier, "{machine}") == 0', kernproc)
        self.assertIn('return 0xfffffff00b364580ULL;', allproc)
        self.assertIn('return 0xfffffff007d93358ULL;', kernproc)

    def test_remote_call_targets_agree_with_the_profiles(self):
        a17 = function_body(
            self.offsets, "if (target == KRWDuoRemoteCallTarget24A446H18Phone16) {",
            "return &offsets;")
        self.assertIn(f"offsets.allproc = UINT64_C({ALLPROC_24A446});", a17)
        b119 = function_body(
            self.offsets, "if (target == KRWDuoRemoteCallTarget24B119A17) {",
            "return &offsets;")
        self.assertIn(f"offsets.allproc = UINT64_C({ALLPROC_24B119});", b119)

    def test_profile_and_anchor_store_the_same_value(self):
        self.assertEqual(self.anchors["iphone16,1-24A446"]["allproc"].lower(),
                         ALLPROC_24A446)
        self.assertEqual(self.profile["remotecall"]["allproc"].lower(),
                         ALLPROC_24A446)

    def test_the_old_per_cpu_pointer_anchor_is_gone(self):
        for text in (self.backend, self.offsets, self.anchors_text, self.profile_text):
            self.assertNotIn("0b31da48", text.lower())


if __name__ == "__main__":
    unittest.main()
