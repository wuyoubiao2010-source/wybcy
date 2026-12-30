#!/usr/bin/env python3
"""iOS 27 CarPlay without Siri: availability, Duo + A13 Legacy target routing,
main-loop pump, userspace connection probe, and Settings/Shortcuts wiring."""
import pathlib
import unittest

ROOT = pathlib.Path(__file__).resolve().parents[2]
CY = ROOT / "Cyanide"
KRW = CY / "terminus/sources/krw"


def body(text, head, end="\n}\n"):
    start = text.index(head)
    return text[start:text.index(end, start) + len(end)]


class IOS27CarPlaySiriTests(unittest.TestCase):
    @classmethod
    def setUpClass(cls):
        cls.avail = (CY / "ios27_availability.m").read_text()
        cls.kutils = (CY / "kexploit/kutils.m").read_text()
        cls.duo_h = (KRW / "duo_milestone.h").read_text()
        cls.duo = (KRW / "duo_milestone.m").read_text()
        cls.selftest_h = (CY / "kexploit/terminus_duo_selftest.h").read_text()
        cls.selftest = (CY / "kexploit/terminus_duo_selftest.m").read_text()
        cls.a13_h = (CY / "kexploit/terminus_a13_legacy.h").read_text()
        cls.a13 = (CY / "kexploit/terminus_a13_legacy.m").read_text()
        cls.rc = (CY / "TaskRop/RemoteCall.m").read_text()
        cls.cps = (CY / "tweaks/carplay_siri.m").read_text()
        cls.settings = (CY / "SettingsViewController.m").read_text()
        cls.intent = (ROOT / "CyanideControls/PowerActionIntents.swift").read_text()
        cls.loc_intent = (ROOT / "CyanideControls/SetLocationServicesIntent.swift").read_text()

    def test_carplay_is_unblocked_on_ios27(self):
        self.assertNotIn("kSettingsCarPlayWithoutSiriEnabled:", self.avail)
        self.assertIn("case SectionCarPlay:", self.avail)

    def test_kutils_proc_find_by_name_strips_pac_on_terminus(self):
        fn = body(self.kutils, "uint64_t proc_find_by_name(const char* name) {")
        self.assertIn("terminus_backend_is_active()", fn)
        self.assertIn("kread_ptr(proc + off_proc_p_list_le_next)", fn)
        self.assertIn("kread_ptr(proc + off_proc_p_list_le_prev)", fn)

    def test_duo_milestone_supports_named_target_process(self):
        self.assertIn("krw_duo_general_session_start_for_process(", self.duo_h)
        self.assertIn("krw_duo_general_session_start_for_process(", self.duo)
        self.assertIn("RCProcessIdentityIsLiveNamed(", self.duo)
        self.assertIn("gRCDuoHeldProcessName", self.duo)
        self.assertIn("RCDuoTargetTrackBegin(springBoardPID, wantedName)", self.duo)
        self.assertIn("RCDemoPIDForName(wantedName)", self.duo)
        self.assertIn("strcmp(targetName, wantedName) != 0", self.duo)

    def test_duo_selftest_process_helper_isolates_springboard_pid_hint(self):
        self.assertIn("TerminusDuoGeneralSessionStartForProcessWithLogger(", self.selftest_h)
        fn = body(self.selftest, "BOOL TerminusDuoGeneralSessionStartForProcessWithLogger(")
        self.assertIn("terminus_backend_springboard_session_supported()", fn)
        self.assertIn("TerminusDuoSessionUsedUp()", fn)
        self.assertIn("krw_duo_set_target_pid_hint(0);", fn)
        self.assertIn("krw_duo_general_session_start_for_process(", fn)
        self.assertNotIn("kTerminusDuoSpringBoardPIDKey", fn)

    def test_a13_legacy_supports_named_target_process_and_remotecall_routes_carplay(self):
        self.assertIn("TerminusA13LegacySessionStartForProcess(", self.a13_h)
        fn = body(self.a13, "bool TerminusA13LegacySessionStartForProcess(")
        self.assertIn("RCDemoPIDForName(wanted)", fn)
        self.assertIn("uint64_t targetThread = threads[1];", fn)
        self.assertIn("targetThread = threads[0];", fn)
        init_fn = body(self.rc, "int init_remote_call(const char* process, bool useMigFilterBypass) {")
        self.assertIn('strcmp(process, "CarPlay") == 0', init_fn)
        self.assertIn("TerminusA13LegacySessionStartForProcess(", init_fn)
        self.assertIn("RemoteCallInitFailureProcessMissing", init_fn)

    def test_carplay_siri_uses_userspace_probe_duo_lifecycle_and_main_loop_pump(self):
        conn = body(self.cps, "bool carplaysiri_connected(void)")
        self.assertIn("terminus_backend_target_supported()", conn)
        self.assertIn("RCDemoResolveTarget(&layoutError)", conn)
        self.assertIn("RCDemoPIDForName(kCPSProcess)", conn)

        rc_layout = (KRW / "rc_layout.m").read_text()
        pid_fn = body(rc_layout, "pid_t RCDemoPIDForName(const char *name)")
        self.assertIn("gLayout.proc_list_next + 8", pid_fn)
        self.assertIn("RCDemoResolveTaskForProc(prev, &prevTask, NULL)", pid_fn)

        session_fn = body(self.cps, "static CarPlaySiriResult cps_apply_in_session(void)")
        self.assertIn("if (!remote_call_run_main_loop(1500))", session_fn)
        self.assertLess(
            session_fn.index("remote_call_run_main_loop(1500)"),
            session_fn.index("method_setImplementation\", assistantEnabled, originalAssistant"),
        )

        apply_fn = body(self.cps, "CarPlaySiriResult carplaysiri_apply(void)")
        self.assertIn("if (TerminusDuoRemoteCallSupported())", apply_fn)
        self.assertIn("TerminusDuoGeneralSessionStartForProcessWithLogger(@(kCPSProcess)", apply_fn)
        self.assertIn("TerminusDuoGeneralSessionStop();", apply_fn)
        # Ensure Duo teardown is in @finally before returning.
        self.assertLess(
            apply_fn.index("cps_apply_in_session()"),
            apply_fn.index("TerminusDuoGeneralSessionStop();"),
        )

    def test_settings_and_shortcuts_handle_ios27_lifecycle(self):
        unlock = body(self.settings, "void settings_carplay_unlock_async(")
        self.assertIn("settings_springboard_session_blocked()", unlock)
        self.assertIn("terminus_backend_needs_restart()", unlock)
        self.assertIn("terminus_backend_needs_reopen()", unlock)
        self.assertIn("TerminusDuoGeneralSessionActive()", unlock)
        # On iOS 27, acquire KRW before probing CarPlay (sandbox hides CarPlay without KRW).
        self.assertLess(
            unlock.index("settings_ensure_kexploit();"),
            unlock.index("carplaysiri_connected()"),
        )
        self.assertIn("int64_t waitSeconds = terminus ? 90 : 45;", unlock)

        lift = body(self.settings, "- (void)runCarPlayLift\n{")
        self.assertIn("settings_springboard_session_blocked()", lift)
        self.assertNotIn("carplaysiri_connected()", lift)
        self.assertIn('settings_ensure_explicit_krw_async(self, @"CarPlay without Siri"', lift)

        run_fn = body(self.settings,
                      "static void settings_run_actions_internal(BOOL pendingOnly, NSSet<NSString *> *requestedKeys, BOOL freshRequest)\n{")
        self.assertIn("if ((runCarPlaySiri || runPowercuff || resetPowercuff) && settings_springboard_session_blocked())", run_fn)
        self.assertIn("if ((runCarPlaySiri || runPowercuff || resetPowercuff) &&\n                (terminus_backend_needs_reopen()", run_fn)

        self.assertIn("timeout: 120", self.intent)
        self.assertIn("timeout: TimeInterval = Self.timeout", self.loc_intent)

    def test_powercuff_uses_its_own_connection(self):
        pc = body((CY / "tweaks/powercuff.m").read_text(), "bool powercuff_apply(const char *level)")
        self.assertIn('StartForProcessWithLogger(@"thermalmonitord"', pc)
        self.assertIn("if (duo) TerminusDuoGeneralSessionStop();", pc)
        self.assertIn("if (!duo && init_remote_call(", pc)
        run_fn = body(self.settings,
                      "static void settings_run_actions_internal(BOOL pendingOnly, NSSet<NSString *> *requestedKeys, BOOL freshRequest)\n{")
        self.assertIn("if (oneConnection && needsSpringBoard && (runPowercuff || resetPowercuff))", run_fn)
        self.assertLess(run_fn.index("BOOL oneConnection"), run_fn.index("BOOL needsSpringBoardWork"))

    def test_a13_reaches_thermalmonitord_on_its_main_thread(self):
        fn = body(self.a13, "bool TerminusA13LegacySessionStartForProcess(")
        choice = fn[fn.index("uint64_t targetThread = threads[1];"):]
        self.assertLess(choice.index('strcmp(wanted, "thermalmonitord") == 0'), choice.index("targetThread = threads[0];"))
        init_fn = body(self.rc, "int init_remote_call(const char* process, bool useMigFilterBypass) {")
        route = init_fn.index('strcmp(process, "thermalmonitord") == 0')
        self.assertLess(route, init_fn.index("The engine below was written for iOS 26 and older"))
        self.assertIn("BOOL oneConnection = TerminusDuoRemoteCallSupported() || TerminusA13LegacyDevice();", self.settings)

    def test_only_devices_with_a_session_get_the_other_processes(self):
        key_fn = body(self.avail, "NSString *ios27_unavailable_key(NSString *enabledKey)")
        self.assertIn("!TerminusDuoRemoteCallSupported() && !TerminusA13LegacyDevice()) return kProcessA13;", key_fn)

    def test_old_engine_refuses_other_processes_on_terminus(self):
        init_fn = body(self.rc, "int init_remote_call(const char* process, bool useMigFilterBypass) {")
        self.assertLess(init_fn.index("terminus_backend_target_supported()"),
                        init_fn.index('remote_call_inflight_begin("init-hijack")'))


if __name__ == "__main__":
    unittest.main()
