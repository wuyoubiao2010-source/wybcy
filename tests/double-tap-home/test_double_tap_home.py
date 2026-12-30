#!/usr/bin/env python3
"""Double-Tap to Lock on the Home Screen: one gesture that outlives page rebuilds.

Always checks the source. With --simulator UDID (a booted iOS 26 simulator) it
also runs the install code against Apple's SBHomeScreenController there.
"""
import pathlib, re, subprocess, sys, tempfile
HERE = pathlib.Path(__file__).resolve().parent
SRC = (HERE.parents[1] / "Cyanide/tweaks/darksword_tweaks.m").read_text()


def func(name):
    return re.search(r"^[a-z][^\n;]*\b" + name + r"\([^;{]*\)\n{.*?\n}\n", SRC, re.S | re.M)[0]


install = func("ds_install_home_tap")
# The filter is complete and read back before the gesture goes on the view.
assert install.index('"_longPressToEditGestureRecognizer") != gr') < install.index('"setDelegate:"')
assert install.index('"setDelegate:"') < install.index('"addGestureRecognizer:"')
assert "r_release(filter)" not in install, "the filter must never deallocate"
tweak = func("darksword_tweak_double_tap_to_lock_in_session")
assert tweak.index("ds_install_home_tap(") < tweak.index("ds_remove_page_catchers(") < tweak.index("ds_install_home_page_catchers(")
assert "ds_remove_home_tap()" in func("ds_remove_double_tap_to_lock")
assert "if (ds_home_tap(NULL)) return lockOK;" in func("darksword_tweak_double_tap_refit_in_session")
print("ok  Home Screen gesture: source")

if len(sys.argv) == 3 and sys.argv[1] == "--simulator":
    key = re.search(r"static const char \*const kDSHomeTapKey = .*?;\n", SRC)[0]
    names = ["ds_view_has_recognizer", "ds_home_screen_controller", "ds_home_screen_view", "ds_home_tap",
             "ds_set_object_ivar", "ds_install_home_tap", "ds_remove_home_tap"]
    with tempfile.TemporaryDirectory() as tmp:
        pathlib.Path(tmp, "extracted.h").write_text(key + "\n".join(func(n) for n in names))
        subprocess.run(["xcrun", "--sdk", "iphonesimulator", "clang", "-arch", "arm64", "-mios-simulator-version-min=17.0",
                        "-fno-objc-arc", "-w", "-I", tmp, str(HERE / "harness.m"), "-framework", "UIKit",
                        "-framework", "Foundation", "-framework", "CoreGraphics", "-o", f"{tmp}/t"], check=True)
        subprocess.run(["xcrun", "simctl", "spawn", sys.argv[2], f"{tmp}/t"], check=True, timeout=60)
