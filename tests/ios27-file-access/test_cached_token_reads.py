#!/usr/bin/env python3
"""Cached root tokens must be enough for file reads, and file failures must be
reported instead of looking like empty results.

The tools used to demand a live/parked KRW session even for reads that only
need the sandbox lifted. After a Terminus run followed by an app relaunch, this
boot's tokens were cached but the reads refused, so the file screens appeared
unavailable until the chain was run again. Reads are now token-first; writes
still keep their kernel/APFS gates.
"""
from pathlib import Path
import unittest

ROOT = Path(__file__).resolve().parents[2]
CY = ROOT / "Cyanide"


def body(text, signature, end="\n}\n"):
    start = text.index("\n" + signature)
    return text[start:text.index(end, start) + len(end)]


class CachedTokenReadTests(unittest.TestCase):
    @classmethod
    def setUpClass(cls):
        cls.settings = (CY / "SettingsViewController.m").read_text()
        cls.settings_h = (CY / "SettingsViewController.h").read_text()
        cls.ota = (CY / "tweaks/darksword_ota.m").read_text()
        cls.ota_h = (CY / "tweaks/darksword_ota.h").read_text()
        cls.tokens = (CY / "kexploit/terminus_sbx.m").read_text()
        cls.nano = (CY / "tweaks/nano_registry.m").read_text()
        cls.lara = (CY / "LaraViewController.m").read_text()
        cls.lara_tools = (CY / "tweaks/lara_tools.m").read_text()
        cls.lara_h = (CY / "tweaks/lara_tools.h").read_text()
        cls.callrec = (CY / "tweaks/call_recording_sound.m").read_text()

    def test_ota_and_daemon_reads_do_not_require_krw(self):
        ota_read = body(self.ota, "int darksword_ota_read_disabled(void)")
        self.assertNotIn("kernel_session_ready()", ota_read)
        self.assertLess(ota_read.index("ota_prepare_local_root_rw()"),
                        ota_read.index("ota_read_disabled_plist_strict("))
        self.assertIn("return -2;", ota_read)
        daemon_read = body(self.ota, "NSDictionary<NSString *, id> *launchd_disabled_read(void)")
        self.assertNotIn("kernel_session_ready()", daemon_read)
        self.assertIn("ota_prepare_local_root_rw()", daemon_read)
        self.assertIn("cached root tokens", self.ota_h)
        # The Settings status read tries tokens first, then recovers once.
        status = body(self.settings, "static int settings_read_ota_status(void)")
        self.assertLess(status.index("darksword_ota_read_disabled();"),
                        status.index("settings_ensure_kexploit_for_read()"))
        self.assertIn("if (status != -2) return status;", status)
        # OTA's UI no longer pre-prompts for a run before trying a status read.
        run_status = body(self.settings, "- (void)runOTAStatusRead", "\n}\n")
        self.assertNotIn("settings_ensure_explicit_krw_async", run_status)
        self.assertIn("[self performOTAStatusRead];", run_status)

    def test_shared_file_gate_is_token_first_but_never_auto_exploits_ios27(self):
        self.assertIn("BOOL settings_action_in_flight(void);", self.settings_h)
        helper = body(self.settings, "static BOOL settings_root_file_access_ready(BOOL allowFullExploit, NSString **message)")
        self.assertLess(helper.index("terminus_backend_target_supported()"),
                        helper.index("darksword_prepare_var_rw()"))
        self.assertIn("settings_ensure_kexploit_for_read()", helper)
        # The three read callers use the token-first gate; the write gates remain.
        for signature in ("void settings_daemons_read_async(BOOL allowFullExploit,",
                          "void settings_kernel_file_tool_async(const char *tag, BOOL allowFullExploit,"):
            caller = body(self.settings, signature)
            self.assertIn("if (settings_root_file_access_ready(allowFullExploit, &message))", caller)
        supervision = body(self.settings, "static void settings_supervision_async(int op, BOOL allowFullExploit,")
        self.assertIn("(op < 0) ? settings_root_file_access_ready(allowFullExploit, &message)",
                      supervision)
        self.assertIn(": settings_daemons_kernel_ready(allowFullExploit, &message);", supervision)
        # The Terminus branch of the helper contains no fresh-exploit call.
        terminus_branch = helper[:helper.index("if (settings_ensure_kexploit_for_read() && kernel_session_ready()) return YES;")]
        self.assertNotIn("settings_ensure_kexploit()", terminus_branch)

    def test_supervision_read_skips_the_krw_preflight(self):
        method = body(self.settings, "- (void)runSupervisionAction:(NSString *)action")
        self.assertIn('if ([action isEqualToString:@"supervision-read"])', method)
        self.assertLess(method.index('if ([action isEqualToString:@"supervision-read"])'),
                        method.index("settings_ensure_explicit_krw_async("))

    def test_nano_load_lifts_its_sandbox(self):
        load = body(self.nano, "bool nano_registry_load(nano_registry_values *out_values, bool *out_present)")
        self.assertLess(load.index("nano_registry_prepare_sandbox()"),
                        load.index("nano_registry_read_plist("))

    def test_lara_lists_report_access_failures(self):
        for signature in ("NSArray<NSDictionary *> *lara_sideloaded_apps(NSString **errorOut)",
                          "NSArray<NSDictionary *> *lara_wallet_cards(NSString **errorOut)"):
            fn = body(self.lara_tools, signature)
            self.assertIn("NSError *error = nil;", fn)
            self.assertIn("error:&error", fn)
            self.assertIn("return nil;", fn)
        self.assertIn("lara_sideloaded_apps(NSString * _Nullable * _Nullable errorOut);", self.lara_h)
        self.assertIn("lara_wallet_cards(NSString * _Nullable * _Nullable errorOut);", self.lara_h)
        self.assertIn("[LARA] %s listing failed", self.lara)
        self.assertIn("Could not open Wallet cards", self.lara)
        self.assertIn("file_access_ensure_path(@\"/private/var/mobile/Library/Passes/Cards\")",
                      self.lara)

    def test_token_failure_cleanup_and_type_safety(self):
        self.assertIn("TSReleaseAttemptHandles(attemptHandles);", self.tokens)
        self.assertIn("cached tokens did not restore access", self.tokens)
        self.assertIn("removeObjectForKey:kTSTokenCacheKey", self.tokens)
        self.assertIn("TSClearLength(extension, &originalLength)", self.tokens)
        self.assertIn("own handle release failed", self.tokens)
        self.assertIn("if (gKernelUsesMTE) return NO;", self.tokens)
        self.assertIn("requestedType != existingType", self.tokens)

    def test_call_recording_checks_directory_restore(self):
        self.assertIn("static BOOL cr_path_mode_is(const char *path, mode_t mode)", self.callrec)
        self.assertIn("restore after failed widen", self.callrec)
        self.assertIn("target directory mode could not be restored", self.callrec)

    def test_ota_writer_replaces_the_inode_before_falling_back(self):
        write = body(self.ota, "static bool ota_write_plist_prefer_replace(NSMutableDictionary *plist, NSString *plistPath,")
        replace_call = write.index("ota_write_disabled_plist(plist, plistPath, tempPath, dirPath, &replaced)")
        inplace_call = write.index("ota_write_disabled_plist_inplace_terminus(plist, plistPath)")
        self.assertLess(replace_call, inplace_call,
                        "atomic replace must be attempted before the in-place fallback")
        self.assertIn("if (replaced) {", write)
        self.assertIn("not retrying in place", write)
        self.assertIn("in-place fallback used; launchd may restore", write)
        rename_writer = body(self.ota, "static bool ota_write_disabled_plist(NSDictionary *plist, NSString *plistPath, NSString *tempPath, NSString *dirPath,")
        self.assertIn("bool *replacedOut", rename_writer)
        self.assertIn("rename(tempPath.UTF8String, plistPath.UTF8String)", rename_writer)
        self.assertIn("disabled.plist replaced inode", rename_writer)
        self.assertIn("atomic replace readback verification failed", rename_writer)
        self.assertIn("open_dprotected_np(tempPath.UTF8String", rename_writer)
        self.assertIn("temp file protection class %d preserved", rename_writer)
        self.assertIn("O_WRONLY | O_CREAT | O_EXCL", rename_writer)
        self.assertIn("clonefile(plistPath.UTF8String, tempPath.UTF8String, CLONE_NOFOLLOW)", rename_writer)
        self.assertIn("temp is an APFS clone of disabled.plist", rename_writer)
        self.assertIn("ftruncate(fd, (off_t)outData.length)", rename_writer)


if __name__ == "__main__":
    unittest.main()
