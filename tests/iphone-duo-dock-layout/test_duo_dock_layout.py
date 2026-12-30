#!/usr/bin/env python3
"""iPhone Duo keeps its floating Dock and queue popup usable across both scenes."""
import pathlib
import unittest

ROOT = pathlib.Path(__file__).resolve().parents[2]
SBC = ROOT / "Cyanide/tweaks/sbcustomizer.m"
TABS = ROOT / "Cyanide/installer/MainTabBarController.m"


def body(text, head, end="\n}\n"):
    start = text.index(head)
    return text[start:text.index(end, start) + len(end)]


class DuoDockLayoutTests(unittest.TestCase):
    @classmethod
    def setUpClass(cls):
        cls.sbc = SBC.read_text()
        cls.tabs = TABS.read_text()

    def test_dock_resolution_covers_foldable_and_floating_containers(self):
        resolve = body(self.sbc, "static uint64_t resolve_dock_list_view(")
        for token in ("rootFolderView", "dockView",
                      "floatingDockViewController", "floatingDockView",
                      "userIconListView"):
            self.assertIn(token, resolve)
        self.assertLess(resolve.index("rootFolderView.dockListView"),
                        resolve.index("floatingDockView.userIconListView"))

    def test_both_scenes_and_floating_dock_location_are_patched(self):
        scenes = body(self.sbc, "static bool patch_all_scene_floating_docks(")
        for token in ("connectedScenes", "floatingDockController",
                      "floatingDockViewController", "userIconListView",
                      "listLayoutProvider", "SBIconLocationFloatingDock"):
            self.assertIn(token, scenes)
        patch = body(self.sbc, "static bool patch_dock(")
        self.assertIn("patch_all_scene_floating_docks(dockIcons, fdc)", patch)
        self.assertIn("setAutomaticallyAdjustsLayoutMetricsToFit:", patch)

    def test_popup_bar_is_anchored_within_the_safe_area_and_above_low_tabs(self):
        install = body(
            self.tabs, "- (void)installPopupBarConstraintsIfReady")
        self.assertIn("constraintEqualToAnchor:self.view.bottomAnchor", install)
        self.assertIn("self.view.safeAreaLayoutGuide.leadingAnchor", install)
        self.assertIn("self.view.safeAreaLayoutGuide.trailingAnchor", install)
        self.assertNotIn("bottomAnchor = self.tabBar.topAnchor", install)

        offset = body(self.tabs, "- (void)updatePopupBarBottomOffset")
        self.assertIn("CGRectGetHeight(tabFrame) < viewHeight * 0.5", offset)
        self.assertIn("CGRectGetMinY(tabFrame) > viewHeight * 0.5", offset)
        self.assertIn("(viewHeight - CGRectGetMinY(tabFrame)) + kPopupGap",
                      offset)


if __name__ == "__main__":
    unittest.main()
