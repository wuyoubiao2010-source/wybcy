#!/usr/bin/env python3
"""iOS 27: the cleaner handles system files only and points to WQ Files."""
from pathlib import Path

APP = Path(__file__).resolve().parents[2] / "Cyanide"
cleaner = (APP / "CleanerViewController.m").read_text()
browser = (APP / "FileBrowserViewController.m").read_text()


def body(text, signature):
    start = text.index("\n" + signature)
    return text[start:text.index("\n}\n", start)]


assert "return file_access_applies();" in body(cleaner, "static BOOL cleaner_system_only(void)")

# No app container is listed and no process list is read there.
scan = body(cleaner, "- (void)reloadData")
assert "uuids = systemOnly ? @[]" in scan
assert "if (!systemOnly) active = settings_active_process_names();" in scan

# Folders can't be added to a cleaner that wouldn't show them.
assert "if (fb_ios27_or_later()) return nil;" in body(browser, "- (NSString *)cleanerRelativePathFor:")

# Accepting the app-cache explanation doesn't count for the system one.
assert cleaner.count("cleaner_intro_key()]") == 2

# The link row is not a cleaner item, so every row lookup handles it first.
for method in ("cellForRowAtIndexPath:", "shouldHighlightRowAtIndexPath:", "didSelectRowAtIndexPath:"):
    code = cleaner[cleaner.index(method):]
    assert code.index("CYCleanerSectionWQFiles") < code.index("itemsInSection:"), method
menu = cleaner[cleaner.index("contextMenuConfigurationForRowAtIndexPath:"):]
assert menu.index("CYCleanerSectionWQFiles") < menu.index("itemsInSection:")

# Both screens link to the project.
assert '"https://github.com/kolbicz/WQFiles"' in (APP / "utils/file_access.h").read_text()
assert "kWQFilesURL" in cleaner
assert "kWQFilesURL" not in browser   # the File Browser no longer uses hotd0g
# The crash logs need root access: ordinary file access must not count as
# ready, or the scan finds nothing and never asks to run Terminus.
assert "cleaner_system_only() ? terminus_sbx_is_escaped() : settings_filesystem_access_available()" in \
    body(cleaner, "static BOOL cleaner_access_open(void)")
assert "!cleaner_access_open()" in scan
assert cleaner.count("settings_filesystem_access_available()") == 1
ask = body(cleaner, "- (void)askToRunTerminusTriesLeft:")
assert "settings_ensure_explicit_krw_async(" in ask and "openSystemAccessThen:" in ask
# It asks once the screen is showing, and not again after a no.
assert "!cleaner_system_only()" in body(cleaner, "- (void)viewWillAppear:")
assert "ensureSystemAccessAsking:self.accessMessage == nil" in body(cleaner, "- (void)viewDidAppear:")
print("ok")
