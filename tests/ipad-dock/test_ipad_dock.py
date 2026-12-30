#!/usr/bin/env python3
"""iPad Dock on iOS 27: the window scene and the Dock controller both come from
new places, and an iPad (which has this Dock already) is left alone."""
from pathlib import Path
T = Path(__file__).resolve().parents[2] / "Cyanide/tweaks"
R, F = (T / "remote_objc.m").read_text(), (T / "floatingdock.m").read_text()
def body(src, head):
    i = src.index(head); return src[i:src.index("\n}\n", i)]
scene = body(R, "uint64_t r_main_window_scene(void)\n{")
assert scene.index('"mainWindowScene"') < scene.index('"embeddedDisplayWindowScene"')
users = [p.name for p in T.glob("*.m") if '"mainWindowScene"' in p.read_text()]
assert users == ["remote_objc.m"], users   # everyone else goes through the helper
make = body(F, "static uint64_t floatingdock_create_controller(")
old, init, conf = (make.index(s) for s in ('"createFloatingDockControllerForWindowScene:"',
    'r_msg2_main(controller, "initWithWindowScene:homeScreenContextProvider:applicationController:"',
    'r_msg2_main(homeScreenController, "_configureFloatingDockController:forWindowScene:"'))
assert old < init < conf
# SpringBoard aborts on a nil Home Screen provider.
assert make.index("if (!r_is_objc_ptr(homeScreenController)) return 0;") < init
apply = body(F, "bool floatingdock_apply_in_session(void)\n{")
assert apply.index("UIUserInterfaceIdiomPad") < apply.index("floatingdock_patch_gate(")
print("ipad dock ok")

# Home Screen layout on an iPad: no iPhone Dock to resize, so that part must
# not turn a confirmed grid into "did not apply".
S = (T / "sbcustomizer.m").read_text()
layout = body(S, "bool sbcustomizer_apply_in_session(")
assert "bool dockOK = isPad || patch_dock(" in layout
assert layout.index("if (isPad) {\n            // nothing") < layout.index("auto_add_app_to_dock(")
print("ipad home screen layout ok")

# Separate landscape grid: iPad only, off = the portrait grid turned around.
grid = body(S, "static bool patch_homescreen_grid(")
assert "if (!ownLandscape) { landscapeCols = rows; landscapeRows = cols; }" in grid
assert '"setNumberOfLandscapeColumns:", (uint64_t)landscapeCols' in grid
assert '"setNumberOfLandscapeRows:", (uint64_t)landscapeRows' in grid
assert "(!ownLandscape || landscapeOK)" in grid   # read back before it counts as applied
V = (T.parent / "SettingsViewController.m").read_text()
call = body(V, "static bool settings_apply_sbc_from_defaults_locked(")
assert "settings_home_screen_rotates() && [d boolForKey:kSettingsSBCLandscapeEnabled]" in call
assert call.index("kSettingsSBCLandscapeCols") < call.index("kSettingsSBCLandscapeRows") < call.index("kSettingsSBCHideLabels")
for key in ("Enabled", "Cols", "Rows"):   # both key lists, so a change re-queues the tweak
    assert V.count(f"[key isEqualToString:kSettingsSBCLandscape{key}] ||") == 2, key
print("landscape grid ok")
