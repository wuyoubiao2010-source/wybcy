#!/usr/bin/env python3
"""iOS 27 force-enabled daemons (DisableAllowed=false) must not be offered.

The per-board jetsam properties mark some launchd jobs as impossible to
disable. launchd loads those even when disabled.plist lists them. The app
reads the same file, stops offering the switches it cannot honour, hides OTA
entirely, and never writes a new disabled entry for a force-enabled label.
"""
from pathlib import Path
import re
import subprocess
import tempfile
import unittest

ROOT = Path(__file__).resolve().parents[2]
CATALOG = ROOT / "Cyanide/tweaks/daemon_catalog.m"
CATALOG_H = ROOT / "Cyanide/tweaks/daemon_catalog.h"
DAEMONS = ROOT / "Cyanide/DaemonsViewController.m"
SETTINGS = ROOT / "Cyanide/SettingsViewController.m"
OTA = ROOT / "Cyanide/tweaks/darksword_ota.m"

# From com.apple.jetsamproperties.D421.plist in iPhone12,3 24B156.
FORCE_ENABLED = {
    "com.apple.DumpPanic", "com.apple.OTATaskingAgent", "com.apple.ReportCrash",
    "com.apple.ReportCrash.Root", "com.apple.ReportCrashService",
    "com.apple.analyticsd", "com.apple.diagnosticextensionsd", "com.apple.logd",
    "com.apple.logd_helper", "com.apple.logd_reporter", "com.apple.mobile.obliteration",
    "com.apple.mobile.softwareupdated", "com.apple.mobileactivationd",
    "com.apple.osanalytics.osanalyticshelper",
    "com.apple.osanalytics.osanalyticshelper.agent", "com.apple.pluginkit.pkd",
    "com.apple.symptomsd-diag", "com.apple.sysdiagnose", "com.apple.sysdiagnose_helper",
}

EXPECTED_AFFECTED = {
    "ota": ["com.apple.mobile.softwareupdated", "com.apple.OTATaskingAgent"],
    "diagnostics": ["com.apple.diagnosticextensionsd", "com.apple.symptomsd-diag",
                    "com.apple.sysdiagnose", "com.apple.sysdiagnose_helper"],
    "crashreports": ["com.apple.ReportCrash", "com.apple.analyticsd", "com.apple.DumpPanic",
                     "com.apple.logd", "com.apple.logd_helper", "com.apple.logd_reporter"],
}


def function_body(text, signature, open_char="{", close_char="}"):
    """Return a C/Objective-C function body, matching braces with a tiny scanner."""
    start = text.index(signature)
    begin = text.index(open_char, start)
    depth = 0
    for index in range(begin, len(text)):
        char = text[index]
        if char == open_char:
            depth += 1
        elif char == close_char:
            depth -= 1
            if depth == 0:
                return text[start:index + 1]
    raise AssertionError(f"unbalanced function: {signature}")


def catalog_groups():
    text = CATALOG.read_text()
    groups = []
    for match in re.finditer(r'\b(group|advanced)\(@"([^"]+)",\s*@"([^"]+)"', text):
        identifier, title = match.group(2), match.group(3)
        call = function_body(text[match.start():], match.group(1) + "(",
                             open_char="(", close_char=")")
        arrays = re.findall(r'@\[(.*?)\]', call, re.S)
        labels = re.findall(r'@"([^"]+)"', arrays[-1]) if arrays else []
        groups.append((identifier, title, labels))
    return groups


class ForceEnabledParserTests(unittest.TestCase):
    def test_parser_reads_daemon_and_xpc_overrides(self):
        source = CATALOG.read_text()
        parser = function_body(source, "static NSSet<NSString *> *daemon_catalog_force_enabled_labels_in_root(id root)")
        fixture = '''<?xml version="1.0" encoding="UTF-8"?>
<!DOCTYPE plist PUBLIC "-//Apple//DTD PLIST 1.0//EN" "http://www.apple.com/DTDs/PropertyList-1.0.dtd">
<plist version="1.0">
<dict>
  <key>Version4</key>
  <dict>
    <key>Daemon</key>
    <dict>
      <key>Override</key>
      <dict>
        <key>com.example.softwareupdated</key><dict><key>DisableAllowed</key><false/></dict>
        <key>com.example.logd</key><dict><key>DisableAllowed</key><false/></dict>
        <key>com.example.allowed</key><dict><key>DisableAllowed</key><true/></dict>
        <key>com.example.unmarked</key><dict><key>Other</key><true/></dict>
        <key>com.example.notdict</key><false/>
      </dict>
    </dict>
    <key>XPCService</key>
    <dict>
      <key>Override</key>
      <dict>
        <key>com.example.xpc</key><dict><key>DisableAllowed</key><false/></dict>
      </dict>
    </dict>
  </dict>
  <key>Version3</key>
  <dict>
    <key>Daemon</key>
    <dict>
      <key>Override</key>
      <dict>
        <key>com.example.old</key><dict><key>DisableAllowed</key><false/></dict>
      </dict>
    </dict>
  </dict>
</dict>
</plist>
'''
        harness = f'''
#import <Foundation/Foundation.h>
{parser}

static void require(BOOL condition, NSString *message)
{{
    if (!condition) {{
        fprintf(stderr, "force-enabled parser test failed: %s\\n", message.UTF8String);
        exit(1);
    }}
}}

int main(int argc, char **argv)
{{
    @autoreleasepool {{
        require(argc == 2, @"fixture path required");
        NSData *data = [NSData dataWithContentsOfFile:[NSString stringWithUTF8String:argv[1]]];
        require(data.length > 0, @"fixture unreadable");
        id root = [NSPropertyListSerialization propertyListWithData:data options:0 format:NULL error:nil];
        NSSet<NSString *> *set = daemon_catalog_force_enabled_labels_in_root(root);
        NSSet<NSString *> *want = [NSSet setWithArray:@[
            @"com.example.softwareupdated", @"com.example.logd", @"com.example.xpc"]];
        require([set isEqualToSet:want], [NSString stringWithFormat:@"got %@", set]);
        require(![set containsObject:@"com.example.allowed"], @"DisableAllowed=true must not be force-enabled");
        require(![set containsObject:@"com.example.unmarked"], @"missing DisableAllowed must not be force-enabled");
        require(![set containsObject:@"com.example.notdict"], @"non-dictionary override must be ignored");
        require(![set containsObject:@"com.example.old"], @"older schema version must not be mixed in");
        require(daemon_catalog_force_enabled_labels_in_root(nil).count == 0, @"nil root must yield empty set");
        puts("force-enabled parser: PASS");
    }}
    return 0;
}}
'''
        with tempfile.TemporaryDirectory(prefix="cyanide-force-enabled-") as temporary:
            base = Path(temporary)
            source_path = base / "parser.m"
            executable = base / "parser"
            fixture_path = base / "fixture.plist"
            source_path.write_text(harness)
            fixture_path.write_text(fixture)
            subprocess.run(
                ["xcrun", "clang", "-fobjc-arc", "-framework", "Foundation",
                 str(source_path), "-o", str(executable)],
                check=True,
            )
            subprocess.run([str(executable), str(fixture_path)], check=True)

    def test_reads_board_jetsam_file(self):
        source = CATALOG.read_text()
        path_function = function_body(source, "static NSString *daemon_catalog_jetsam_properties_path(void)")
        self.assertIn('sysctlbyname("hw.targettype"', path_function)
        self.assertIn('[target hasSuffix:@"AP"]', path_function)
        self.assertIn("com.apple.jetsamproperties.%@.plist", path_function)
        self.assertIn("/System/Library/LaunchDaemons", path_function)
        self.assertIn('@[ @"Daemon", @"XPCService" ]', source)
        self.assertIn('@"DisableAllowed"', source)
        self.assertIn("forceEnabled = daemon_catalog_force_enabled_labels_in_root(root);", source)

    def test_public_helpers_are_declared(self):
        header = CATALOG_H.read_text()
        self.assertIn("NSArray<NSString *> *daemon_catalog_force_enabled_labels(void);", header)
        self.assertIn("BOOL daemon_catalog_label_is_force_enabled(NSString *label);", header)
        self.assertIn("BOOL daemon_catalog_ota_disable_supported(void);", header)

    def test_only_three_catalog_groups_are_affected(self):
        groups = catalog_groups()
        labels = [label for _, _, group_labels in groups for label in group_labels]
        self.assertEqual(len(labels), 60)
        self.assertEqual(len(set(labels)), 60)
        actual = {}
        for identifier, _, group_labels in groups:
            hit = [label for label in group_labels if label in FORCE_ENABLED]
            if hit:
                actual[identifier] = hit
        self.assertEqual(actual, EXPECTED_AFFECTED)
        unaffected = [label for label in labels if label not in FORCE_ENABLED]
        self.assertEqual(len(unaffected), 48)

    def test_force_enabled_labels_cannot_be_disabled(self):
        source = CATALOG.read_text()
        allowed = function_body(source, "BOOL daemon_catalog_change_is_allowed(NSString *label, BOOL disable)")
        self.assertIn("if (disable && daemon_catalog_label_is_force_enabled(label)) return NO;", allowed)
        self.assertIn("return !disable && daemon_catalog_is_legacy_label(label);", allowed)
        support = function_body(source, "BOOL daemon_catalog_ota_disable_supported(void)")
        self.assertIn('if (![g.identifier isEqualToString:@"ota"]) continue;', support)
        self.assertIn("if (daemon_catalog_label_is_force_enabled(label)) return NO;", support)


class ForceEnabledUITests(unittest.TestCase):
    @classmethod
    def setUpClass(cls):
        cls.daemons = DAEMONS.read_text()
        cls.root_impl = cls.daemons[cls.daemons.index("@implementation DaemonsViewController"):]
        cls.settings = SETTINGS.read_text()
        cls.ota = OTA.read_text()

    def test_ota_switch_is_hidden_and_refuses_writes(self):
        rows = function_body(self.settings, "- (NSArray<NSDictionary *> *)otaRows", open_char="{")
        # There only the address block (update_blocker.h) is offered, on iOS 27.
        forced = function_body(rows, "if (!daemon_catalog_ota_disable_supported()) {")
        self.assertIn("if (!file_access_applies()) return @[];", forced)
        self.assertNotIn("Disable OTA Updates", forced)
        self.assertEqual(forced.count('@"action": @"updates-'), forced.count('@"kind"'))
        self.assertLess(rows.index(forced), rows.index("Disable OTA Updates"))
        action = function_body(self.settings, "- (void)runOTAAction:(BOOL)disable", open_char="{")
        self.assertIn("if (!daemon_catalog_ota_disable_supported()) {", action)
        self.assertIn('@"OTA Updates Unavailable"', action)
        status = function_body(self.settings, "- (void)runOTAStatusRead", open_char="{")
        self.assertIn("if (!daemon_catalog_ota_disable_supported()) {", status)
        writer = function_body(self.ota, "bool darksword_ota_set_disabled(bool disabled)")
        guard = writer.index("if (disabled && !daemon_catalog_ota_disable_supported())")
        krw = writer.index("if (!kernel_session_ready())")
        self.assertLess(krw, guard, "refuse before any plist or cleanup work")
        self.assertIn("launchd ignores the disabled entries", writer)

    def test_ota_group_is_not_offered(self):
        section = function_body(self.daemons,
                                "- (NSArray<CYDaemonGroup *> *)groupsInSection:(NSInteger)section",
                                open_char="{")
        self.assertIn("if ([g.identifier isEqualToString:@\"ota\"] && "
                      "!daemon_catalog_ota_disable_supported()) continue;", section)
        self.assertIn("NSArray<NSString *> *offered = daemons_offered_labels(g);", section)
        self.assertIn("for (NSString *label in offered) usable |=", section)

    def test_partial_groups_filter_forced_labels_from_writes(self):
        offered = function_body(self.daemons, "static NSArray<NSString *> *daemons_offered_labels(CYDaemonGroup *group)")
        self.assertIn("if (!daemon_catalog_label_is_force_enabled(label)) [out addObject:label];", offered)
        forced = function_body(self.daemons, "static NSArray<NSString *> *daemons_force_enabled_labels(CYDaemonGroup *group)")
        self.assertIn("if (daemon_catalog_label_is_force_enabled(label)) [out addObject:label];", forced)
        cell = function_body(self.daemons,
                             "- (UITableViewCell *)tableView:(UITableView *)tableView cellForRowAtIndexPath:(NSIndexPath *)indexPath",
                             open_char="{")
        self.assertIn("BOOL forced = daemon_catalog_label_is_force_enabled(label);", cell)
        self.assertIn("cleanupOnly || (!forced &&", cell)
        # Group toggles must not include forced labels in their disable list.
        root_cell = function_body(self.root_impl,
                                  "- (UITableViewCell *)tableView:(UITableView *)tableView cellForRowAtIndexPath:(NSIndexPath *)indexPath",
                                  open_char="{")
        self.assertIn("[me setLabels:toggle.isOn ? allLabels : offered disabled:!toggle.isOn from:me];", root_cell)
        warning = function_body(self.daemons, "- (NSString *)warning", open_char="{")
        self.assertIn("This iOS version force-enables %@", warning)

    def test_status_and_group_row_explain_force_enabled(self):
        wrapper = function_body(self.daemons, "- (NSString *)runningStatusForLabel:(NSString *)label warning:(BOOL *)warning",
                                open_char="{")
        self.assertIn("if (daemon_catalog_label_is_force_enabled(label))", wrapper)
        self.assertIn("force-enabled by this iOS (cannot be disabled)", wrapper)
        row = function_body(self.root_impl,
                            "- (UITableViewCell *)tableView:(UITableView *)tableView cellForRowAtIndexPath:(NSIndexPath *)indexPath")
        self.assertIn("%lu force-enabled by iOS 27", row)
        self.assertIn("NSArray<NSString *> *forced = daemons_force_enabled_labels(g);", row)

    def test_footer_does_not_claim_update_daemons_are_blocked(self):
        marker = self.settings.index("if (s == SectionOTA)")
        method = self.settings.rfind(
            "- (NSString *)tableView:(UITableView *)tableView titleForFooterInSection:(NSInteger)section",
            0, marker)
        self.assertNotEqual(method, -1)
        section = function_body(self.settings[method:],
                                "- (NSString *)tableView:(UITableView *)tableView titleForFooterInSection:(NSInteger)section",
                                open_char="{")
        # Locate the OTA case inside the method.
        start = section.index("if (s == SectionOTA)")
        ota = section[start:]
        self.assertIn("if (!daemon_catalog_ota_disable_supported()) {", ota)
        self.assertIn("Cyanide does not offer this switch on this device.", ota)
        self.assertIn("Read Current Status", ota)


if __name__ == "__main__":
    unittest.main()
