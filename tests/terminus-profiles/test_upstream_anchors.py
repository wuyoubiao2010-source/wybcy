#!/usr/bin/env python3
"""Profile data imported from open Cyanide-Terminus PRs #13 and #103.

Both rows were already in the shipped 560-profile manifest. The allproc
anchors let their process-list fallback use the exact kernelcache LIST_HEAD.
The two missing Revealer-team/Terminus profiles are iOS 27.3 (24C65), which
Cyanide's hard OS gate refuses, so they deliberately stay out.
"""
import json
import pathlib
import unittest

ROOT = pathlib.Path(__file__).resolve().parents[2]
PROFILES = ROOT / "tools/terminus/device_profiles"

EXPECTED = {
    "iphone18,3-24B156": {
        "allproc": "0xfffffe000b868940",
        "kernel_sha256": "020d4abc0ec98649efa8bf8a1e6ee3226f6bc5292cd0602aadb377d92cd86e8f",
        "profile": "iphone18,3-24b156.json",
    },
    "iphone18,4-24A437": {
        "allproc": "0xfffffe000b7f8840",
        "kernel_sha256": "55e83b2d63dacd10536c62f5d45e9c53489eaf003b7f6df7477b2eb3e9a62037",
        "profile": "iphone18,4-24a437.json",
    },
}


class UpstreamAllprocAnchorTests(unittest.TestCase):
    @classmethod
    def setUpClass(cls):
        cls.anchors = json.loads(
            (PROFILES / "allproc-anchors.json").read_text())["anchors"]

    def test_open_pr_anchors_are_present(self):
        for identifier, expected in EXPECTED.items():
            with self.subTest(identifier=identifier):
                self.assertIn(identifier, self.anchors)
                self.assertEqual(self.anchors[identifier]["allproc"],
                                 expected["allproc"])
                self.assertIn(expected["kernel_sha256"],
                              self.anchors[identifier]["source"])

    def test_anchor_digests_match_the_exact_profiles(self):
        for identifier, expected in EXPECTED.items():
            with self.subTest(identifier=identifier):
                profile = json.loads(
                    (PROFILES / expected["profile"]).read_text())
                self.assertEqual(profile["machine"].lower() + "-" + profile["build"],
                                 identifier)
                self.assertEqual(profile["kernel_sha256"],
                                 expected["kernel_sha256"])

    def test_iphone18_3_offset_source_points_at_terminus(self):
        profile = json.loads(
            (PROFILES / "iphone18,3-24b156.json").read_text())
        self.assertEqual(
            profile["evidence"]["remote_call_offsets"],
            "Cyanide/terminus/sources/krw/offsets_24a94425.h "
            "(KRWDuoRemoteCallTarget24B156H18_3)")

    def test_ios273_profiles_stay_out(self):
        blocked = []
        for path in sorted(PROFILES.glob("*.json")):
            if path.name == "allproc-anchors.json":
                continue
            profile = json.loads(path.read_text())
            if profile["build"].upper().startswith("24C"):
                blocked.append(path.name)
        self.assertEqual(blocked, [])


if __name__ == "__main__":
    unittest.main()
