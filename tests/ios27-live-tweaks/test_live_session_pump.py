#!/usr/bin/env python3
"""Live tweaks keep the Duo SpringBoard session's main run loop alive.

The Duo session traps SpringBoard's main thread while it waits for commands.
A live tweak is minimized while it calls into SpringBoard, so the session has
to give that thread back in short slices between commands. Without it the
watchdog release is the only time SpringBoard's run loop runs. Only a local
Duo session on a target that can run the loop on request may offer them.
"""
import pathlib
import subprocess
import tempfile
import unittest

ROOT = pathlib.Path(__file__).resolve().parents[2]
CY = ROOT / "Cyanide"


def body(text, signature):
    start = text.index("\n" + signature)
    return text[start:text.index("\n}\n", start) + len("\n}\n")]


class LiveSessionPumpTests(unittest.TestCase):
    @classmethod
    def setUpClass(cls):
        cls.avail = (CY / "ios27_availability.m").read_text()
        cls.avail_h = (CY / "ios27_availability.h").read_text()
        cls.duo = (CY / "terminus/sources/krw/duo_milestone.m").read_text()
        cls.duo_h = (CY / "terminus/sources/krw/duo_milestone.h").read_text()
        cls.rc = (CY / "TaskRop/RemoteCall.m").read_text()
        cls.rc_h = (CY / "TaskRop/RemoteCall.h").read_text()
        cls.selftest = (CY / "kexploit/terminus_duo_selftest.m").read_text()
        cls.selftest_h = (CY / "kexploit/terminus_duo_selftest.h").read_text()
        cls.settings = (CY / "SettingsViewController.m").read_text()
        cls.settings_h = (CY / "SettingsViewController.h").read_text()
        cls.appdelegate = (CY / "AppDelegate.m").read_text()
        cls.scenedelegate = (CY / "SceneDelegate.m").read_text()

    def test_live_keys_are_open_only_with_a_pumpable_local_session(self):
        fn = body(self.avail, "NSString *ios27_unavailable_key(NSString *enabledKey)")
        self.assertIn("if (ios27_live_tweaks_removed() || !TerminusDuoLiveSessionSupported())", fn)
        for key in (
            "kSettingsStatBarEnabled",
            "kSettingsNSBarEnabled",
            "kSettingsNiceBarLiteEnabled",
            "kSettingsAxonLiteEnabled",
            "kSettingsGravityLiteEnabled",
            "kSettingsThemerEnabled",
            "kSettingsSnowBoardLiteEnabled",
            "kSettingsLiveWPEnabled",
            "kSettingsStageStripEnabled",
            "kSettingsQuickLoaderEnabled",
            "kSettingsRepoTweaksEnabled",
        ):
            self.assertIn(key, fn)
        self.assertLess(fn.index("if (ios27_live_tweaks_removed() || !TerminusDuoLiveSessionSupported())"),
                        fn.index("map[key] = kLive"))
        self.assertIn("TerminusDuoLiveSessionSupported", self.avail)

    def test_a13_devices_do_not_list_live_tweaks_or_sources(self):
        fn = body(self.avail, "BOOL ios27_live_tweaks_removed(void)")
        self.assertIn("ios27_applies()", fn)
        self.assertIn("CPUFAMILY_ARM_LIGHTNING_THUNDER", fn)
        # Only live tweaks: what is off for another reason stays listed.
        for name in ("key(NSString *enabledKey)", "section(NSInteger settingsSection)"):
            self.assertIn("isEqualToString:kLive]", body(self.avail, "BOOL ios27_removed_" + name))
        catalog = body((CY / "installer/PackageCatalog.m").read_text(), "+ (NSArray<Package *> *)allPackages\n")
        self.assertIn("ios27_removed_key(p.enabledKey) || ios27_removed_section(p.settingsSection)", catalog)
        settings = (CY / "SettingsViewController.m").read_text()
        self.assertIn("if (ios27_removed_section(sec)) continue;",
                      body(settings, "- (NSArray<NSDictionary *> *)filterBundles:"))
        self.assertIn("if (ios27_live_tweaks_removed()) return false;",
                      body((CY / "tweaks/RepoTweaks.m").read_text(), "bool repotweaks_sources_enabled(void)"))

    def test_capability_requires_a_local_duo_session_that_can_pump(self):
        self.assertIn("BOOL TerminusDuoLiveSessionSupported(void);", self.selftest_h)
        fn = body(self.selftest, "BOOL TerminusDuoLiveSessionSupported(void)")
        self.assertIn("TerminusDuoRemoteCallSupported()", fn)
        self.assertIn("terminus_backend_is_helper_client()", fn)
        self.assertIn("krw_duo_general_pump_supported()", fn)
        pump = body(self.duo, "BOOL krw_duo_general_pump_supported(void)")
        self.assertIn("krw_duo_remotecall_milestone_is_supported()", pump)
        self.assertIn("KRWDuoRemoteCallTarget24A446H18Phone14", pump)
        self.assertIn("CFRunLoopRunInMode", pump)

    def test_pump_runs_between_commands_and_is_off_by_default(self):
        self.assertIn("krw_duo_general_set_live_pump", self.duo_h)
        self.assertIn("krw_duo_general_pump_supported", self.duo_h)
        session = body(self.duo, "static BOOL RCDuoGeneralSessionLoop(")
        self.assertIn("gRCDuoGeneral.livePump && release.usable", session)
        self.assertIn("RCDuoGeneralRunLoop(", session)
        setter = body(self.duo, "void krw_duo_general_set_live_pump(BOOL enabled, unsigned sliceMs)")
        self.assertIn("gRCDuoGeneral.livePump = enabled;", setter)
        start = body(self.duo, "BOOL krw_duo_general_session_start_for_process(const char *processName,")
        self.assertIn("gRCDuoGeneral.livePump = NO;", start)

    def test_remote_call_wrapper_and_background_lifecycle(self):
        self.assertIn("remote_call_set_live_main_loop_pump", self.rc_h)
        wrapper = body(self.rc, "void remote_call_set_live_main_loop_pump(bool enabled, unsigned sliceMs)")
        self.assertIn("krw_duo_general_set_live_pump(enabled, sliceMs)", wrapper)
        self.assertIn("terminus_backend_is_helper_client()", wrapper)

        arm = body(self.settings, "static void settings_arm_terminus_live_duo_session(void)")
        self.assertIn("kSettingsKeepAlive", arm)
        self.assertIn("ds_keepalive_apply_enabled(YES)", arm)
        self.assertIn("settings_terminus_live_pump_refresh();", arm)
        bg = self.settings[self.settings.index("void settings_application_did_enter_background(void)"):]
        self.assertIn("settings_arm_terminus_live_duo_session();", bg)
        # Backgrounding and a run that finishes while already minimized.
        self.assertGreaterEqual(
            self.settings.count("settings_arm_terminus_live_duo_session();"), 2)

    def test_lifecycle_refreshes_the_pump_and_never_forces_it_off(self):
        self.assertIn("void settings_application_will_resign_active(void);", self.settings_h)
        resign = body(self.settings, "void settings_application_will_resign_active(void)")
        self.assertLess(resign.index("g_terminus_app_inactive = 1;"),
                        resign.index("settings_terminus_live_pump_refresh();"))
        active = body(self.settings, "void settings_application_did_become_active(void)")
        self.assertLess(active.index("g_terminus_app_inactive = 0;"),
                        active.index("settings_terminus_live_pump_refresh();"))
        # The rule is the only place that switches the pump.
        self.assertEqual(self.settings.count("remote_call_set_live_main_loop_pump("), 1)
        self.assertIn("settings_application_will_resign_active();", self.appdelegate)
        self.assertIn("settings_application_will_resign_active();", self.scenedelegate)
        opened = body(self.settings, "static BOOL settings_ensure_springboard_remote_call_locked(void)\n{")
        self.assertIn("settings_terminus_live_pump_watch_start();", opened)

    def run_c(self, source):
        with tempfile.TemporaryDirectory() as tmp:
            src, exe = pathlib.Path(tmp, "t.c"), pathlib.Path(tmp, "t")
            src.write_text(source)
            subprocess.run(["clang", "-Wall", "-Werror", "-o", exe, src], check=True)
            return subprocess.run([exe], check=True, capture_output=True, text=True).stdout

    def test_springboard_runs_whenever_a_live_tweak_holds_it(self):
        rule = body(self.settings, "static BOOL settings_terminus_live_pump_needed(void)")
        out = self.run_c("""
#include <stdio.h>
typedef int BOOL;
#define YES 1
#define NO 0
enum { kSettingsLockFree, kSettingsLockAction, kSettingsLockRun };
static int g_springboard_rc_ready, g_settings_actions_running,
           g_app_in_background, g_terminus_app_inactive, loops, persistent,
           g_springboard_tool_needs_run_loop;
static BOOL settings_any_registered_live_loop_running(void) { return loops; }
static BOOL settings_has_persistent_springboard_remote_call_user(void) { return persistent; }
""" + rule + """
static void t(int ready, int loop, int keep, int lock, int bg, int inactive) {
    g_springboard_rc_ready = ready; loops = loop; persistent = keep;
    g_settings_actions_running = lock; g_app_in_background = bg;
    g_terminus_app_inactive = inactive;
    printf("%d", settings_terminus_live_pump_needed());
}
int main(void) {
    t(1,1,0,0,0,0); t(1,0,1,0,0,0); t(1,1,0,1,0,0); /* Cyanide in front */
    t(1,1,0,0,1,1); t(1,1,0,2,1,1); t(1,1,0,2,0,1); /* minimized, also in a run */
    printf(" ");
    t(1,1,0,2,0,0);   /* run with Cyanide in front */
    t(1,0,0,0,0,0);   /* no live tweak */
    t(0,1,1,0,1,1);   /* no SpringBoard session */
    printf(" ");
    g_springboard_tool_needs_run_loop = 1;   /* App Decrypt starts an app */
    t(1,0,0,1,0,0); t(1,0,0,2,0,0); t(0,0,0,1,0,0);
}
""")
        self.assertEqual(out, "111111 000 110")

    def test_slices_grow_while_idle_and_restart_after_a_call(self):
        fn = body(self.duo, "static unsigned RCDuoLivePumpNextSlice(unsigned previous, unsigned base)")
        out = self.run_c("#include <stdio.h>\nenum { RCDuoLivePumpMaxMs = 200 };\n" + fn + """
int main(void) {
    unsigned ms = 0;
    for (int i = 0; i < 6; i++) printf("%u ", ms = RCDuoLivePumpNextSlice(ms, 25));
    printf("%u %u %u", RCDuoLivePumpNextSlice(0, 25), RCDuoLivePumpNextSlice(0, 0),
           RCDuoLivePumpNextSlice(150, 200));
}
""")
        self.assertEqual(out, "25 50 100 200 200 200 25 25 200")
        session = body(self.duo, "static BOOL RCDuoGeneralSessionLoop(")
        self.assertIn("enum { RCDuoLivePumpMaxMs = 200 };", self.duo)
        self.assertLess(session.index("pumpLastMs = 0;\n        kind = "),
                        session.index("switch (kind)"))

    def test_an_early_return_does_not_restart_the_hold_time(self):
        session = body(self.duo, "static BOOL RCDuoGeneralSessionLoop(")
        self.assertIn("""if ((pumpEnd - pumpStart) / 1000000ULL >= pumpMs / 2)
                    gRCDuoHeldSinceNs = pumpEnd;
                else
                    pumpEarly++;""", session)

    def test_js_tweaks_hold_session_only_with_active_timers(self):
        ql_h = (CY / "tweaks/QuickLoader.h").read_text()
        rt_h = (CY / "tweaks/RepoTweaks.h").read_text()
        self.assertIn("bool quickloader_has_active_timers(void);", ql_h)
        self.assertIn("void quickloader_request_stop(void);", ql_h)
        self.assertIn("bool repotweaks_has_active_timers(void);", rt_h)
        self.assertIn("void repotweaks_request_stop(void);", rt_h)

        entries = body(
            self.settings,
            "static void settings_each_springboard_cleanup_entry(",
        )
        self.assertIn(
            '{ kSettingsQuickLoaderEnabled, "QuickLoader", '
            "settings_request_quickloader_stop, settings_stop_quickloader_registered, "
            "NULL, settings_quickloader_running, NO, NO },",
            entries,
        )
        self.assertIn(
            '{ kSettingsRepoTweaksEnabled, "RepoTweaks", '
            "settings_request_repotweaks_stop, settings_stop_repotweaks_registered, "
            "NULL, settings_repotweaks_running, NO, NO },",
            entries,
        )

        bg = body(self.settings, "void settings_application_did_enter_background(void)")
        live_block = bg[bg.index("BOOL anyLiveLoopNeeded"):bg.index("if (anyLiveLoopNeeded)")]
        self.assertIn("settings_quickloader_running()", live_block)
        self.assertIn("settings_repotweaks_running()", live_block)


if __name__ == "__main__":
    unittest.main()
