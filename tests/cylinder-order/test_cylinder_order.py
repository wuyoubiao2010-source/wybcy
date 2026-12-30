#!/usr/bin/env python3
"""Cylinder prepares its effect for where the icons are, so a run has to apply it
after every step that moves them, and again when only the layout changes."""
from pathlib import Path

SRC = (Path(__file__).resolve().parents[2] / "Cyanide/SettingsViewController.m").read_text()

run = SRC[SRC.index('"Opening SpringBoard injection channel"'):]
effects = run.index('"Adding page effects"')
for step in ('"Finalizing Home Screen icon layout"', '"Applying Home Layout Extras to final icon layout"',
             '"Restoring stock Home Layout Extras"', "floatingdock_relayout_in_session()",
             "sbcustomizer_hide_home_labels_in_session()", "sbcustomizer_set_dock_labels_in_session("):
    assert run.index(step) < effects, f"{step} has to come before Cylinder"
assert SRC.count('"Adding page effects"') == 1

refit = SRC[SRC.index("static bool settings_refit_cylinder("):]
refit = refit[:refit.index("\n}\n")]
assert "settings_tweak_is_applied(kSettingsCylinderEnabled)" in refit and "settings_apply_cylinder(d)" in refit
after = run[effects:effects + 900]
assert "(runSBC || runLayoutExtras || restoreLayoutExtras)" in after and "settings_refit_cylinder(d)" in after
live = SRC[SRC.index("live SBC apply result"):]
assert "settings_refit_cylinder(d);" in live[:200]

# A quick flick begins and ends its drag in one event with the page still in
# place, so the end of a scroll may only order a look, not switch the effect off.
CYL = (Path(__file__).resolve().parents[2] / "Cyanide/tweaks/cylinder.m").read_text()
assert 'cyl_add_if(b, over, layer, onPage, "cylStop");' in CYL and CYL.count('"cylStop");') == 1
assert "cyl_add(b, settle, cyl_later(b, *finish, CYL_SETTLE_DELAY));" in CYL
assert "waiting[] = { item[S_FINISH], item[S_TIDY] }" in CYL
print("PASS: Cylinder is applied after the layout, and fitted again when only the layout changes")
