#!/usr/bin/env python3
"""On iPad the tap catcher covers the page in both orientations; on iPhone it still fits the page."""
import pathlib, re, subprocess, tempfile
SRC = (pathlib.Path(__file__).resolve().parents[2] / "Cyanide/tweaks/darksword_tweaks.m").read_text()
rect = re.search(r"static DSTCGRect ds_catcher_rect\(.*?\n}\n", SRC, re.S)[0]
with tempfile.TemporaryDirectory() as tmp:
    c = pathlib.Path(tmp, "t.c")
    c.write_text("#include <math.h>\n#include <stdbool.h>\n#include <assert.h>\n"
                 "typedef struct { double x, y, width, height; } DSTCGRect;\n"
                 "static bool pad; static bool ds_is_ipad(void) { return pad; }\n" + rect +
                 "int main(void) { double s[2][2] = {{954, 1373}, {1373, 954}};\n"
                 "for (int i = 0; i < 2; i++) { DSTCGRect b = {0, 0, s[i][0], s[i][1]}; pad = true;\n"
                 "DSTCGRect r = ds_catcher_rect(b); assert(r.x == 0 && r.y == 0 && r.width == 1373 && r.height == 1373);\n"
                 "pad = false; r = ds_catcher_rect(b); assert(r.width == b.width && r.height == b.height); }\n"
                 "return 0; }")
    subprocess.run(["clang", "-Wall", str(c), "-o", f"{tmp}/t"], check=True)
    subprocess.run([f"{tmp}/t"], check=True)
# The first install, the later refit and the Lock Screen filler use it.
assert SRC.count("bounds = ds_catcher_rect(bounds);") == 3
# Lock Screen: a filler behind the page's content, iPad only, without a second
# recognizer (two would press the lock button twice), and removed on undo.
filler = re.search(r"static bool ds_install_lock_page_filler\(.*?\n}\n", SRC, re.S)[0]
assert "if (!ds_is_ipad()" in filler and "ds_install_double_tap_catcher(page, 0, 0, catcherAssocKey, 0," in filler
assert "gestureAssocKey ?" in SRC
# It keeps a fixed size, set in the last step and confirmed by reading it back.
size = re.search(r"static bool ds_size_lock_page_filler\(.*?\n}\n", SRC, re.S)[0]
assert size.index('"setAutoresizingMask:", 0') < size.index("ds_size_catcher_verified(filler")
assert "ds_catcher_rect(bounds)" in size and "return how != NULL;" in size
refit = re.search(r"bool darksword_tweak_double_tap_refit_in_session\(void\)\n{.*?\n}\n", SRC, re.S)[0]
assert "ds_size_lock_page_filler(catcherAssocKey)" in refit and "return lockOK &&" in refit
undo = re.search(r"static int ds_remove_double_tap_to_lock\(void\)\n{.*?\n}\n", SRC, re.S)[0]
assert "ds_remove_catcher_from_list(lockView, catcherAssocKey" in undo
print("ok  iPad tap catcher covers both orientations")
