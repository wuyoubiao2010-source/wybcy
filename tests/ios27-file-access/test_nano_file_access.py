#!/usr/bin/env python3
"""No-Terminus file access and last-resort Terminus fallbacks.

Watch Pairing Override's plists are mobile-owned under
/private/var/mobile/Library/Preferences. When hotd0g is usable its file-only
actions run without a kernel session; if hotd0g or worse_query cannot work,
Terminus is offered as the last resort. hotd0g also requires the app's signing
identifier to match the installed bundle, so the readiness check must reject a
re-signed build before asking the Shortcuts service.
"""
import pathlib
import unittest

ROOT = pathlib.Path(__file__).resolve().parents[2]
CY = ROOT / "Cyanide"


def body(text, signature):
    start = text.index("\n" + signature)
    return text[start:text.index("\n}\n", start) + len("\n}\n")]


class NanoNoTerminusTests(unittest.TestCase):
    @classmethod
    def setUpClass(cls):
        cls.nano = (CY / "tweaks/nano_registry.m").read_text()
        cls.settings = (CY / "SettingsViewController.m").read_text()
        cls.file_access = (CY / "utils/file_access.m").read_text()
        cls.file_access_h = (CY / "utils/file_access.h").read_text()
        cls.hotdog = (CY / "utils/WQHotdog.m").read_text()
        cls.hotdog_h = (CY / "utils/WQHotdog.h").read_text()
        cls.tendies = (CY / "tweaks/tendies.m").read_text()
        cls.passcode = (CY / "tweaks/passcode_theme.m").read_text()
        cls.lara = (CY / "LaraViewController.m").read_text()

    def test_prepare_sandbox_tries_hotdog_before_kernel_paths(self):
        fn = body(self.nano, "static bool nano_registry_prepare_sandbox(void)")
        self.assertIn('file_access_ensure_path(@"/private/var/mobile/Library/Preferences")', fn)
        self.assertLess(fn.index("file_access_ensure_path"), fn.index("check_sandbox_var_rw()"))
        self.assertLess(fn.index("file_access_ensure_path"), fn.index("patch_sandbox_ext()"))

    def test_apply_and_clear_allow_a_no_kernel_route(self):
        for signature in ("bool nano_registry_apply(", "bool nano_registry_clear(void)"):
            fn = body(self.nano, signature)
            self.assertIn("!file_access_applies() && !kernel_session_ready()", fn)
            self.assertNotIn("if (!kernel_session_ready())", fn)

    def test_settings_uses_hotdog_then_falls_back_to_terminus(self):
        apply = body(self.settings, "static BOOL settings_apply_nano_registry_internal")
        self.assertNotIn("settings_ensure_kexploit_for_read()", apply)
        self.assertIn("if (!file_access_applies() && !settings_ensure_kexploit())", apply)
        load = body(self.settings, "- (void)performNanoLoadFromPlist")
        self.assertNotIn("kernel_session_ready()", load)
        helper = body(self.settings,
                      "static void settings_nano_ensure_file_access_async(UIViewController *presenter,")
        self.assertIn("file_access_ensure(&message)", helper)
        self.assertIn('settings_ensure_explicit_krw_async(presenter, @"Watch Pairing", completion)', helper)
        # The definition plus Load, Apply and Clear.
        self.assertEqual(self.settings.count("settings_nano_ensure_file_access_async("), 4)

    def test_hotdog_signature_identity_is_checked_before_granting(self):
        self.assertIn("file_access_identity_problem", self.file_access_h)
        self.assertIn("wq_hotdog_signature_problem", self.hotdog_h)
        ensure = body(self.file_access, "BOOL file_access_ensure_path(NSString *path)")
        self.assertIn("file_access_identity_problem()", ensure)
        self.assertLess(ensure.index("file_access_identity_problem()"), ensure.index("wq_hotdog_token("))
        identity = body(self.file_access, "NSString * _Nullable file_access_identity_problem(void)")
        self.assertIn("wq_hotdog_signature_problem()", identity)
        signature = body(self.hotdog, "NSString * _Nullable wq_hotdog_signature_problem(void)")
        self.assertIn("wq_hd_identity_check(NO)", signature)
        # Up front only a mismatch may stop hotd0g; the causes that need a
        # refusal first (no application-identifier, no record) come after it.
        check = body(self.hotdog, "static NSString *wq_hd_identity_check(BOOL refused)")
        gate = check.index("if (!refused) return nil;")
        self.assertLess(check.index("![seen isEqualToString:installed]"), gate)
        self.assertLess(gate, check.index("if (!appID.length)"))
        self.assertLess(gate, check.index("if (record == 0)"))
        self.assertIn("wq_hd_identity_check(YES) : nil", self.hotdog)

    def test_mobile_file_tool_falls_back_to_terminus_when_hotdog_cannot_open(self):
        helper = body(self.settings,
                      "void settings_mobile_file_tool_async(const char *tag, BOOL (^work)(NSString **message),")
        self.assertIn("access = file_access_ensure(&message);", helper)
        attempt = helper.index("access = file_access_ensure(&message);")
        # The older-iOS branch earlier in the helper goes straight to the
        # kernel; the last-resort fallback must come after the hotd0g attempt.
        self.assertLess(attempt, helper.index(
            "settings_kernel_file_tool_async(tag, NO, work, completion);", attempt))
        self.assertIn("trying Terminus as a last resort", helper)

    def test_tendies_and_passcode_keep_a_terminus_last_resort(self):
        td = body(self.tendies, "static BOOL td_prepare_access(void)")
        self.assertIn("file_access_ensure(NULL)", td)
        self.assertIn("darksword_prepare_var_rw()", td)
        self.assertLess(td.index("file_access_ensure(NULL)"), td.index("darksword_prepare_var_rw()"))

        pt = body(self.passcode, "static bool pt_prepare_sandbox(void)")
        self.assertIn("hotd0g file access failed", pt)
        self.assertIn("check_sandbox_var_rw()", pt)
        self.assertLess(pt.index("file_access_ensure"), pt.index("check_sandbox_var_rw()"))

        self.assertIn("[self requestPasscodeThemeApply:apply]", self.settings)
        request = body(self.settings, "- (void)requestPasscodeThemeApply:(BOOL)apply")
        self.assertIn("file_access_ensure(nil)", request)
        self.assertIn('settings_ensure_explicit_krw_async(weakSelf, @"Passcode Style"', request)

        cards = self.lara[self.lara.index("if (self.tool == LaraToolCards && file_access_applies())"):]
        self.assertIn("if (!opened && !terminus_sbx_is_escaped())", cards)
        self.assertIn('settings_tool_needs_exploit(me, me.tableView, @"Wallet Card Art"', cards)


if __name__ == "__main__":
    unittest.main()
