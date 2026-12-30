#!/usr/bin/env python3
"""SnowBoard Lite only touches icons that need it, and turning it off puts the stock icons back before it forgets what it themed."""
import pathlib, re, subprocess, tempfile
CY = pathlib.Path(__file__).resolve().parents[2] / "Cyanide"
T, S = (CY / "tweaks/themer.m").read_text(), (CY / "SettingsViewController.m").read_text()
def fn(t, sig):
    i = t.index("\n" + sig); return t[i:t.index("\n}\n", i) + 3]
SRC = r'''
#import <Foundation/Foundation.h>
enum { VIEW = 1, ICON, INNER, IMG, OTHER };
static uint64_t icon = ICON, over, shown; static const char *known = "a.app"; static bool ok = true;
bool r_is_objc_ptr(uint64_t p) { return p != 0; } bool r_last_main_ok(void) { return ok; }
bool r_responds_main(uint64_t o, const char *s) { return true; }
uint64_t r_msg2_main(uint64_t o, const char *s, uint64_t a, uint64_t b, uint64_t c, uint64_t d) {
    if (!strcmp(s, "icon")) return icon; if (!strcmp(s, "overrideImage")) return over; assert(!strcmp(s, "displayedImage") && o == INNER); return shown; }
bool themer_lookup_icon_bundle(uint64_t i, char *b, size_t n) { if (!known) return false; strlcpy(b, known, n); return true; }
uint64_t themer_lookup_cached(const char *b) { return !strcmp(b, "a.app") ? IMG : 0; }
uint64_t themer_icon_image_view_for_iconview(uint64_t v) { return INNER; }
''' + fn(T, "static bool themer_prefers_view_level_overlay(") + fn(T, "static bool themer_iconview_is_done(") + r'''
int main(void) { @autoreleasepool { NSDictionary *d = @{@"a.app": NSData.data, @"failed.app": NSData.data};
#define DONE themer_iconview_is_done(VIEW, d)
    assert(!DONE); over = IMG; assert(!DONE); shown = IMG; assert(DONE);          // both must show the theme
    over = OTHER; assert(!DONE);                                                 // a view reused for another icon
    over = IMG; ok = false; assert(!DONE); ok = true; icon = 0; assert(!DONE); icon = ICON;
    known = NULL; assert(!DONE); known = "com.apple.mobiletimer"; assert(!DONE);  // Clock redraws itself
    known = "stock.app"; assert(!DONE); over = 0; assert(DONE);                  // not in the theme, nothing left over
    known = "failed.app"; assert(!DONE); puts("done check ok"); } }
'''
with tempfile.TemporaryDirectory() as t:
    t = pathlib.Path(t); (t / "m.m").write_text(SRC)
    subprocess.run(["xcrun", "clang", "-fobjc-arc", "-Wno-everything", "-include", "assert.h", "-framework", "Foundation", t / "m.m", "-o", t / "t"], check=True)
    print(subprocess.run([t / "t"], check=True, capture_output=True, text=True).stdout.strip())
stop = fn(S, "static bool settings_stop_themer_registered(")
assert stop.index("springboardWillDie || themer_restore_stock_in_session()") < stop.index("themer_stop_in_session() && restored")
restore = fn(T, "bool themer_restore_stock_in_session(void)")
assert restore.index("themer_unthem_model_icon(") < restore.index("themer_clear_visible_override(v)")   # views ask their icon
cached = fn(T, "static int themer_repaint_cached_iconviews(")
assert cached.index("overrideRead == image && displayedRead == image") < cached.index("if (!dynamicOverlay) themer_clear_visible_override(v);")
loop = fn(S, "static void settings_start_themer_live_loop(void)\n{")
assert "themer_repaint_page_in_session(token)" in loop and "bool again = token != 0 &&" in loop
print("snowboard lite ok")
