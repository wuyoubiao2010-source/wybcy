#!/usr/bin/env python3
"""Regression checks for the small next-release fixes."""
import pathlib
import unittest

ROOT = pathlib.Path(__file__).resolve().parents[2]
CY = ROOT / "Cyanide"


class FastLockXGateTests(unittest.TestCase):
    @classmethod
    def setUpClass(cls):
        cls.settings = (CY / "SettingsViewController.m").read_text()
        cls.lock = (
            CY / "tweaks/experimental/fastlockx_lite.m").read_text()

    def test_screen_timers_are_active_while_awake_and_locked(self):
        self.assertIn("BOOL active = awake && locked;", self.settings)
        self.assertNotIn("BOOL active = !awake && locked;", self.settings)
        self.assertGreaterEqual(
            self.settings.count(
                "BOOL active = settings_screen_awake_cached() && "
                "settings_screen_locked_cached();"), 2)
        self.assertNotIn(
            "BOOL active = !settings_screen_awake_cached() && "
            "settings_screen_locked_cached();", self.settings)

    def test_missing_shared_instance_is_checked(self):
        self.assertIn(
            'if (!r_is_objc_ptr(cls) || !r_responds(cls, "sharedInstance")) '
            'return 0;', self.lock)
        self.assertIn("SBFUserAuthenticationStateDidChangeNotification",
                      self.lock)


class SnowBoardOverlayTests(unittest.TestCase):
    def test_overlay_is_converted_into_icon_view_coordinates(self):
        themer = (CY / "tweaks/themer.m").read_text()
        block = themer[themer.index("static bool themer_pin_dynamic_overlay("):]
        self.assertIn('uint64_t target = iconView;', block)
        self.assertIn('"convertRect:toView:"', block)
        self.assertIn('"frame"', block)   # fallback for older systems


class PasscodeArtTests(unittest.TestCase):
    def test_keypad_art_is_written_in_place(self):
        passcode = (CY / "tweaks/passcode_theme.m").read_text()
        block = passcode[passcode.index("static bool pt_write_data_to_target("):]
        self.assertIn("O_WRONLY | O_TRUNC | O_NOFOLLOW", block)
        self.assertIn("ftruncate(fd, (off_t)data.length)", block)
        self.assertNotIn(".cyanide.tmp", block)


if __name__ == "__main__":
    unittest.main()
