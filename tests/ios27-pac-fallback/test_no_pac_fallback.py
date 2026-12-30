#!/usr/bin/env python3
"""RemoteCall can use the canonical no-PTRAUTH path when local PACIA is a no-op."""
import pathlib
import unittest

ROOT = pathlib.Path(__file__).resolve().parents[2]
SOURCE = ROOT / "Cyanide/terminus/sources/krw/duo_milestone.m"


def body(text, head, end="\n}\n"):
    start = text.index(head)
    return text[start:text.index(end, start) + len(end)]


class NoPACFallbackTests(unittest.TestCase):
    @classmethod
    def setUpClass(cls):
        cls.remote_call = body(SOURCE.read_text(),
                               "static BOOL RCRunDuoRemoteCall(")

    def test_failed_self_test_is_not_a_hard_stop(self):
        self.assertNotIn("if (!krw_duo_pac_self_test(NULL, error)) return NO;",
                         self.remote_call)
        self.assertIn("BOOL localPACSigning = krw_duo_pac_self_test(",
                      self.remote_call)
        self.assertIn("fallback=no-ptrauth", self.remote_call)

    def test_local_signer_is_prepared_only_when_available(self):
        prepare = self.remote_call.index("RCPreparePACSigner(selfTask")
        decision = self.remote_call.rindex("if (localPACSigning) {", 0, prepare)
        self.assertIn("if (!RCPreparePACSigner(selfTask",
                      self.remote_call[decision:decision + 400])
        self.assertIn(
            "RC DUO PAC_SIGNER prepared=0 local_pac=0 mode=no-ptrauth",
            self.remote_call)
        self.assertIn("localPACSigning ? 1 : 0", self.remote_call)

    def test_worker_preflight_still_requires_a_local_signer(self):
        preflight = self.remote_call.index("--rc-worker-getpid-preflight")
        around = self.remote_call[preflight - 500:preflight + 700]
        self.assertIn("if (!localPACSigning)", around)
        self.assertIn(
            "--rc-worker-getpid-preflight requires local PAC signing",
            around)

    def test_fallback_still_uses_the_canonical_no_ptrauth_target_state(self):
        self.assertIn("RCDuoEnableNoPtrauthThreadState(", self.remote_call)
        self.assertIn("noPtrauthDispatch", self.remote_call)
        self.assertIn("RCArmThreadState64NoPtrauth", self.remote_call)


if __name__ == "__main__":
    unittest.main()
