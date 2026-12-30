#!/usr/bin/env python3
"""The File Browser uses Terminus root tokens, not hotd0g.

The old browser opened mobile folders through hotd0g. That shortcut is gone;
the browser unlocks with root tokens (cached, or from a live/parked session)
and starts at / again. Other tools keep their hotd0g route.
"""
import pathlib

CY = pathlib.Path(__file__).resolve().parents[2] / "Cyanide"
F, S = (CY / "FileBrowserViewController.m").read_text(), (CY / "SettingsViewController.m").read_text()


def body(text, signature):
    start = text.index("\n" + signature)
    return text[start:text.index("\n}\n", start)]


assert '#import "utils/file_access.h"' not in F
for token in ("file_access_applies", "file_access_ensure_path",
              "wq_hotdog", "kWQFilesURL", "addWQFilesNote", "WQ Files"):
    assert token not in F, token
assert "settings_unlock_filesystem_with_root_tokens_async(NO," in F
assert "settings_unlock_filesystem_async(" not in F
assert "fb_ios27_or_later()" in F

assert "settings_file_browser_start_path" not in S
assert S.count('initWithPath:@"/"') >= 2

unlock = body(S, "void settings_unlock_filesystem_with_root_tokens_async(BOOL allowFullExploit,")
assert "pm_local_root_ensure_access(&message)" in unlock
assert "settings_ensure_kexploit()" in unlock
assert "settings_try_claim_actions_lock(" in unlock
assert "file_access_ensure(" not in unlock
assert "settings_unlock_filesystem_async(allowFullExploit, completion)" in unlock

print("file browser tokens ok")
