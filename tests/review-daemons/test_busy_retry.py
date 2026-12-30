#!/usr/bin/env python3
"""Daemon Manager reads that collide with an active action must wait and retry.

A Terminus run (or a queued follow-up run) holds the actions lock for a while.
Daemon Manager used to treat the resulting refusal as a permanent failure: it
cleared the snapshot and showed an OK alert, so the switches stayed disabled
until the user pulled to refresh. The busy path is now transient; any other
read failure keeps the existing invalidation behaviour.
"""
from pathlib import Path
import unittest

ROOT = Path(__file__).resolve().parents[2]
VIEW = ROOT / "Cyanide/DaemonsViewController.m"
SETTINGS = ROOT / "Cyanide/SettingsViewController.m"
SETTINGS_H = ROOT / "Cyanide/SettingsViewController.h"


class BusyRetryTests(unittest.TestCase):
    @classmethod
    def setUpClass(cls):
        cls.view = VIEW.read_text()
        cls.settings = SETTINGS.read_text()
        cls.settings_h = SETTINGS_H.read_text()

    def test_shared_action_check_exists(self):
        self.assertIn("BOOL settings_action_in_flight(void);", self.settings_h)
        start = self.settings.index("BOOL settings_action_in_flight(void)\n{")
        body = self.settings[start:self.settings.index("\n}\n", start)]
        self.assertIn("g_settings_actions_running != kSettingsLockFree", body)
        self.assertIn("settings_cleanup_in_progress()", body)

    def test_busy_read_does_not_invalidate_or_alert(self):
        completion = self.view[self.view.index("- (void)loadAllowingFullExploit:(BOOL)allowFullExploit"):]
        completion = completion[:completion.index("\n- (void)actionsDidComplete:", 1)]
        busy = completion.index("else if ([message isEqualToString:kDaemonsBusyMessage])")
        invalidate = completion.index("daemons_invalidate_snapshot(")
        self.assertLess(busy, invalidate, "busy must be handled before generic invalidation")
        branch = completion[busy:invalidate]
        self.assertIn("return;", branch)
        self.assertIn("[me retryReadWhenActionFinishes];", branch)
        self.assertNotIn("handleFailure", branch)
        self.assertIn("me.snapshotValid = YES;", completion)

    def test_retry_waits_for_lock_without_claiming_it(self):
        start = self.view.index("- (void)retryReadWhenActionFinishes")
        body = self.view[start:self.view.index("\n- (void)setLabels:", start)]
        self.assertIn("if (settings_action_in_flight())", body)
        self.assertIn("[me retryReadWhenActionFinishes];", body)
        self.assertIn("if (!me.viewIfLoaded.window) return;", body)
        self.assertIn("[me loadAllowingFullExploit:NO];", body)
        self.assertNotIn("settings_try_claim", body)

    def test_actions_completion_and_reappearance_resume_the_wait(self):
        self.assertIn("name:kSettingsActionsDidCompleteNotification", self.view)
        self.assertIn("- (void)actionsDidComplete:(NSNotification *)note", self.view)
        appear = self.view[self.view.index("- (void)viewWillAppear:(BOOL)animated"):]
        self.assertIn("if (self.waitingForAction && !self.busy && !self.snapshotValid)", appear)
        self.assertIn("[self retryReadWhenActionFinishes];", appear)


if __name__ == "__main__":
    unittest.main()
