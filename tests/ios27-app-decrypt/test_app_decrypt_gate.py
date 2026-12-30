#!/usr/bin/env python3
"""App Decrypt on iOS 27: bundle access from Terminus root tokens.

The listing lives under /var/containers/Bundle/Application, outside hotd0g's
mobile-folder roots. JIT and 3-App Limit already ask Terminus for root sandbox
tokens before listing there; App Decrypt now does the same and then runs the
decrypt inside the normal SpringBoard session: Duo, or the Legacy one on A13.
It stays gated where there is neither (the file-tools-only beta builds).
"""
import pathlib
import unittest

ROOT = pathlib.Path(__file__).resolve().parents[2]
CY = ROOT / "Cyanide"


def body(text, signature):
    start = text.index("\n" + signature)
    return text[start:text.index("\n}\n", start) + len("\n}\n")]


class AppDecryptGateTests(unittest.TestCase):
    @classmethod
    def setUpClass(cls):
        cls.avail = (CY / "ios27_availability.m").read_text()
        cls.lara = (CY / "LaraViewController.m").read_text()
        cls.gates = (CY / "ios27_availability.h").read_text()

    def test_gate_is_not_unconditional(self):
        fn = body(self.avail, "NSString *ios27_unavailable_tool(NSString *tool)")
        self.assertNotIn("lara(LaraToolDecrypt):", fn)
        self.assertIn("LaraToolDecrypt", fn)
        self.assertIn("!TerminusDuoRemoteCallSupported() && !TerminusA13LegacyDevice()", fn)
        a13 = (CY / "kexploit/terminus_a13_legacy.m").read_text()
        self.assertIn("!terminus_backend_file_tools_only()", body(a13, "bool TerminusA13LegacyDevice(void)"))
        self.assertIn("return kProcessA13;", fn)

    def test_listing_uses_terminus_root_tokens(self):
        fn = body(self.lara, "- (void)listJITApps")
        branch = fn.index("self.tool == LaraToolDecrypt")
        self.assertLess(branch, fn.index("settings_kernel_file_tool_async"))
        self.assertLess(branch, fn.index("settings_unlock_filesystem_async"))
        self.assertIn("terminus_sbx_escape(&sbxErr)", fn[:fn.index("settings_unlock_filesystem_async")])
        self.assertIn("app_decrypt_store_apps()", fn)
        self.assertIn('isDecrypt ? @"App Decrypt"', fn)
        self.assertIn('@"No App Store apps found."', fn)

    def test_decrypt_still_runs_in_the_springboard_session(self):
        fn = body(self.lara, "- (void)decrypt:(NSDictionary *)app customBundleID:(NSString *)customBundleID")
        self.assertIn('settings_springboard_tool_async("App Decrypt"', fn)
        self.assertIn("app_decrypt_make_ipa(app, YES, customBundleID, progress, &error)", fn)

    def test_ios27_finds_the_app_without_the_kernel_map_snapshot(self):
        # The snapshot-gated process list refuses on iOS 27 ("process N not
        # found" on an iPhone 11 Pro with 27.2.1).
        fn = body((CY / "tweaks/app_decrypt.m").read_text(), "static BOOL ad_process_scan(")
        live = fn.index("if (terminus_backend_is_active()) {")
        self.assertLess(live, fn.index("kproc = proc_find(proc.pid);"))
        self.assertLess(fn.index("kproc = proc_find(proc.pid);"),
                        fn.index("} else if (procmgr_identity_for_pid("))
        self.assertLess(fn.index("if (!kproc) {"), fn.index("proc_task(kproc)"))

    def test_springboard_run_loop_runs_while_the_app_starts(self):
        # The Duo session holds SpringBoard's main thread, and SpringBoard
        # starts the app from there ("didn't start in the background" on an
        # iPhone 17 Pro Max).
        fn = body((CY / "tweaks/app_decrypt.m").read_text(), "static int ad_launch_for_decrypt(")
        on = fn.index("settings_springboard_tool_set_run_loop(YES);")
        self.assertLess(fn.index('"openApplication:options:withResult:"'), on)
        self.assertLess(on, fn.index("for (int i = 0;"))
        settings = (CY / "SettingsViewController.m").read_text()
        # The once-a-second watcher must not switch it off again.
        needed = body(settings, "static BOOL settings_terminus_live_pump_needed(void)\n{")
        self.assertLess(needed.index("if (!g_springboard_rc_ready) return NO;"),
                        needed.index("if (g_springboard_tool_needs_run_loop) return YES;"))
        self.assertLess(needed.index("if (g_springboard_tool_needs_run_loop) return YES;"),
                        needed.index("settings_any_registered_live_loop_running()"))
        tool = body(settings, "void settings_springboard_tool_async(")
        self.assertLess(tool.index("ok = work ? work() : YES;"),
                        tool.index("settings_springboard_tool_set_run_loop(NO);"))
        self.assertLess(tool.index("settings_springboard_tool_set_run_loop(NO);"),
                        tool.index("settings_destroy_springboard_remote_call_locked_internal_ex("))

    def test_mapping_is_checked_before_kernel_writes(self):
        vm = (CY / "TaskRop/VM.m").read_text()
        fn = vm[vm.index("static struct VMShmem vm_create_shmem_with_object_len(struct VMObject *object, uint64_t len, bool capToObject, vm_prot_t prot)\n{"):]
        check = fn.index("if (!TerminusA13LegacyDevice()) {")
        self.assertIn("e27->end - e27->start != roundedSize", fn[check:check + 900])
        self.assertLess(check, fn.index("kadjust32_stable("))
        self.assertLess(check, fn.index("kwrite_zone_element("))
        self.assertIn("&o, len, true, VM_PROT_READ)", body(vm, "struct VMShmem vm_map_object_range("))

    def test_progress_sheet(self):
        fn = body(self.lara, "- (void)decrypt:(NSDictionary *)app customBundleID:(NSString *)customBundleID")
        # Kernel access is asked for before the sheet, and every end reaches it.
        self.assertLess(fn.index("askForAccess(); return;"), fn.index("[self presentViewController:sheet"))
        self.assertIn("[sheet dismissViewControllerAnimated:YES completion:askForAccess];", fn)
        self.assertIn("message:failure];", fn)
        self.assertIn('[sheet finishWithTitle:@"IPA Ready" message:summary', fn)
        self.assertIn("phase == lastPhase", fn)
        sheet = (CY / "ToolProgressViewController.m").read_text()
        self.assertIn("self.modalInPresentation = YES;", sheet)
        # The session is still being closed after the IPA is saved: that is
        # its own step, and 100% isn't shown before it.
        make = body((CY / "tweaks/app_decrypt.m").read_text(), "NSString *app_decrypt_make_ipa(")
        self.assertLess(make.index("moveItemAtPath:partial"), make.index("report(AppDecryptPhaseDisconnect"))
        self.assertIn("0.45 + 0.5 * MIN(1.0,", make)
        self.assertNotIn(", 1.0);", make)
        # A name for every phase, in order.
        self.assertIn('@"Build the IPA", @"Disconnect from the Home Screen" ]\n         measuredFrom:AppDecryptPhaseDecrypt', fn)
        self.assertIn("self.modalInPresentation = NO;", body(sheet, "- (void)endWithTitle:"))
        self.assertIn("[self stopTimers];", body(sheet, "- (void)endWithTitle:"))


if __name__ == "__main__":
    unittest.main()
