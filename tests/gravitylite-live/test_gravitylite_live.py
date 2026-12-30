#!/usr/bin/env python3
"""Gravity Lite throttles motion and keeps the drag poll off the caller's thread.

The motion callbacks used to send every CoreMotion sample straight to
SpringBoard. PR #295 caps that at 5 Hz, skips unchanged samples, adds
shake-to-restore, and runs the experimental drag poll on the main run loop.
"""
import pathlib
import unittest

ROOT = pathlib.Path(__file__).resolve().parents[2]
CY = ROOT / "Cyanide"
SETTINGS = (CY / "SettingsViewController.m").read_text()
GRAVITY = (CY / "tweaks/gravitylite.m").read_text()
GRAVITY_H = (CY / "tweaks/gravitylite.h").read_text()


def body(text, signature):
    pos = 0
    while True:
        start = text.find(signature, pos)
        if start < 0:
            raise ValueError(signature)
        brace = text.find("\n{", start)
        semicolon = text.find(";", start)
        if brace >= 0 and (semicolon < 0 or brace < semicolon):
            end = text.index("\n}\n", brace) + len("\n}\n")
            return text[start:end]
        pos = start + len(signature)


class GravityLiteLiveTests(unittest.TestCase):
    def test_sample_forwarding_is_throttled_and_skips_unchanged_tilt(self):
        forward = body(SETTINGS, "static void settings_send_gravity_update(")
        self.assertIn("now - last < 200000ULL", forward)
        self.assertIn("g_gravity_has_last_update", forward)
        self.assertIn("fabs(remainder(angle - lastAngle, 2.0 * M_PI)) < 0.02", forward)
        self.assertIn("fabs(magnitude - lastMagnitude) < 0.05", forward)
        self.assertIn("gravitylite_update_gravity_angle_in_session(angle, magnitude)", forward)

        motion = body(SETTINGS, "static void settings_start_gravity_motion(")
        self.assertEqual(motion.count("settings_send_gravity_update("), 2)
        self.assertNotIn("gravitylite_update_gravity_angle_in_session", motion)
        self.assertIn("shake > 2.0", motion)
        self.assertIn("total > 2.0", motion)
        self.assertEqual(motion.count("gravitylite_stop_in_session()"), 2)
        self.assertIn("g_gravity_last_update_us = 0", motion)
        self.assertIn("g_gravity_has_last_update = NO", motion)

    def test_drag_poll_runs_on_the_main_run_loop_and_is_stopped(self):
        motion = body(SETTINGS, "static void settings_start_gravity_motion(")
        self.assertIn("timerWithTimeInterval:0.1", motion)
        self.assertIn("NSRunLoopCommonModes", motion)
        self.assertIn("gravitylite_poll_drag(", motion)
        self.assertIn("gravitylite_apply_drag_in_session(", motion)
        self.assertIn("settings_invalidate_gravity_drag_timer()", motion)

        stop = body(SETTINGS, "static void settings_stop_gravity_motion(")
        self.assertIn("settings_invalidate_gravity_drag_timer()", stop)
        invalidate = body(SETTINGS, "static void settings_invalidate_gravity_drag_timer(")
        self.assertIn("dispatch_async(dispatch_get_main_queue()", invalidate)
        self.assertIn("[timer invalidate]", invalidate)

    def test_drag_api_is_exported_and_lives_with_the_springboard_state(self):
        for declaration in (
            "bool gravitylite_poll_drag(",
            "void gravitylite_apply_drag_in_session(",
        ):
            self.assertIn(declaration, GRAVITY_H)
            self.assertIn(declaration, GRAVITY)
        self.assertIn("gl_drag_reset_local();", body(GRAVITY, "bool gravitylite_stop_in_session("))
        self.assertIn("UIAttachmentBehavior", GRAVITY)
        self.assertIn("UIPanGestureRecognizer", GRAVITY)
        self.assertIn("dragAttachment", GRAVITY)


if __name__ == "__main__":
    unittest.main()
