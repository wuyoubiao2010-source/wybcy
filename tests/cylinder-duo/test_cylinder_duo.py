#!/usr/bin/env python3
"""Cylinder must find the Home Screen of each display scene, not just one.

iPhone Duo has separate outer and inner display scenes. The old lookup used
SBIconController.sharedInstance only and therefore missed the inner Home Screen.
"""
import pathlib
import platform
import subprocess
import sys
import tempfile
import unittest

ROOT = pathlib.Path(__file__).resolve().parents[2]
SRC = (ROOT / "Cyanide/tweaks/cylinder.m").read_text()
SOURCE = pathlib.Path(__file__).with_name("find_test.m")


def body(text, signature):
    start = text.index(signature)
    brace = text.index("\n{", start)
    end = text.index("\n}\n", brace) + len("\n}\n")
    return text[start:end]


class CylinderDuoTests(unittest.TestCase):
    def test_home_enumeration_walks_connected_scenes_and_keeps_the_main_fallback(self):
        fn = body(SRC, "static int cyl_find_homes(")
        self.assertIn('r_class("SBIconController")', fn)
        self.assertIn('"connectedScenes"', fn)
        self.assertIn('"allObjects"', fn)
        self.assertIn('"homeScreenController"', fn)
        self.assertIn('"iconManager"', fn)
        self.assertIn("homes[j].folderView == home.folderView", fn)
        self.assertIn("homes[j].scrollView == home.scrollView", fn)
        self.assertIn("homes[count++] = home", fn)

    def test_each_home_gets_its_own_screen_height_and_apply_loop(self):
        home_end = SRC.index("} CylHome;")
        home_start = SRC.rindex("typedef struct {", 0, home_end)
        home = SRC[home_start:home_end]
        self.assertIn("double screenHeight;", home)
        layout = body(SRC, "static bool cyl_read_layout(")
        self.assertIn("home->screenHeight", layout)
        self.assertIn("UIScreen.mainScreen.bounds.size.height", layout)

        apply = body(SRC, "bool cylinder_apply_in_session(")
        self.assertIn("CylHome homes[8];", apply)
        self.assertIn("cyl_find_homes(homes, 8)", apply)
        self.assertIn("cyl_apply_home(effects, &homes[i])", apply)
        self.assertIn("applied < count", apply)

        stop = body(SRC, "bool cylinder_stop_in_session(")
        self.assertIn("CylHome homes[8];", stop)
        self.assertIn("cyl_find_homes(homes, 8)", stop)
        self.assertIn("cyl_remove(&homes[i])", stop)
        self.assertNotIn("cyl_find_home(", SRC)

    def test_scene_home_comes_from_the_scene_home_screen_controller(self):
        fn = body(SRC, "static bool cyl_home_from_controller(")
        self.assertIn('cyl_main(controller, "iconManager", 0, 0)', fn)
        self.assertIn('cyl_main(controller, "rootFolderController", 0, 0)', fn)
        self.assertIn('cyl_main(controller, "folderView", 0, 0)', fn)
        screen = body(SRC, "static double cyl_scene_screen_height(")
        self.assertIn('cyl_main(scene, "screen", 0, 0)', screen)
        self.assertIn('r_msg2_main_struct_ret(screen, "bounds"', screen)


class CylinderDuoCompiledTests(unittest.TestCase):
    @unittest.skipUnless(sys.platform == "darwin", "needs Mac Catalyst")
    def test_two_display_homes_are_found_without_duplicates(self):
        sdk = subprocess.check_output(
            ["xcrun", "--sdk", "macosx", "--show-sdk-path"], text=True
        ).strip()
        with tempfile.TemporaryDirectory() as tmp:
            exe = pathlib.Path(tmp, "cylinder-find-test")
            subprocess.run(
                [
                    "xcrun", "--sdk", "macosx", "clang",
                    "-target", f"{platform.machine()}-apple-ios18.0-macabi",
                    "-fobjc-arc",
                    "-iframework",
                    f"{sdk}/System/iOSSupport/System/Library/Frameworks",
                    "-Wno-objc-method-access",
                    "-Wno-nullability-completeness",
                    "-Wno-deprecated-declarations",
                    "-framework", "UIKit",
                    "-framework", "QuartzCore",
                    "-framework", "Foundation",
                    "-framework", "CoreGraphics",
                    str(SOURCE), "-o", str(exe),
                ],
                check=True,
                capture_output=True,
                text=True,
            )
            run = subprocess.run([str(exe)], capture_output=True, text=True, timeout=30)
            self.assertEqual(run.returncode, 0, run.stdout + "\n" + run.stderr)
            self.assertIn("found both display home screens", run.stdout)
            self.assertIn("inner home keeps its own screen height", run.stdout)
            self.assertIn("main-controller fallback still works", run.stdout)


if __name__ == "__main__":
    unittest.main()
