#!/usr/bin/env python3
"""iOS 27 file access: grants, which tools are open, and the version limit."""
import pathlib, re, subprocess, sys, tempfile
ROOT = pathlib.Path(__file__).resolve().parents[2] / "Cyanide"
settings = (ROOT / "SettingsViewController.m").read_text()

def body(text, signature):
    start = text.index("\n" + signature); return text[start:text.index("\n}\n", start)]

# Only Terminus targets (27.0 to 27.2.1) are supported.
supported = body(settings, "BOOL settings_device_supported(void)")
assert re.findall(r"return (\w+);", supported) == ["YES", "NO"], supported
may = body(settings, "BOOL settings_unsupported_may_change(void)")
assert '@"27.0"' in may and '@"27.2.1"' in may
# Root file calls stop on iOS 27; the shared launchd session (helper install) doesn't.
for sig in ("NSArray<NSDictionary *> *settings_root_list_directory(", "NSData *settings_root_read_file(",
            "BOOL settings_root_remove_xattr("):
    code = body(settings, sig)
    assert code.index("file_access_applies()") < code.index("pm_with_launchd_session(")
assert "file_access_applies" not in body(settings, "static BOOL pm_with_launchd_session(")
# Tools that still need more than Terminus root tokens stay off.
gates = (ROOT / "ios27_availability.m").read_text()
for tool in ("kernelprocmgr",):
    assert f'@"{tool}":' in gates, tool
# Data-volume file tools using Terminus root tokens (terminus_sbx.m) are on.
for tool in ("callrecording", "mobilegestalt", "filebrowser", "tendies", "sysinfo", "reboot", "cleaner", "daemons"):
    assert f'@"{tool}":' not in gates, tool
# App Switcher Grid is on, and doesn't hold the SpringBoard session open.
assert "kSettingsAppSwitcherGridEnabled" not in gates
assert re.search(r"\{ kSettingsAppSwitcherGridEnabled,.*NULL, NO, NO \},", settings)
# System Info never starts a run by itself there and lists no apps.
battery = body(settings, "void settings_battery_info_async(BOOL allowFullExploit,")
assert "!allowFullExploit && file_access_applies()" in battery
assert "return file_access_applies() ? SISectionApps : SISectionCount;" in (ROOT / "SystemInfoViewController.m").read_text()
# The Home tab has its own File Browser button; it follows the same list.
home = (ROOT / "installer/HomeViewController.m").read_text()
assert 'available:!ios27_unavailable_tool(@"filebrowser")' in home
# So does System Info, which asks before a run instead of starting one.
assert 'available:!ios27_unavailable_tool(@"sysinfo")' in home
sysinfo = (ROOT / "SystemInfoViewController.m").read_text()
assert "settings_ensure_explicit_krw_async(self," in body(sysinfo, "- (void)needsExploit")
assert "AllowingFullExploit:YES" not in sysinfo
# Passcode tries the owned plain chown/chmod first; the inode helper is only a
# fallback for a target whose group the app cannot set itself.
passcode = (ROOT / "tweaks/passcode_theme.m").read_text()
for name in ("pt_chmod", "pt_chown"):
    fn = body(passcode, f"static int {name}(")
    assert fn.index("file_access_applies() ?") < fn.index("vnode_apfs_ch")
    assert "rc != 0 && file_access_applies() && terminus_backend_is_ready()" in fn
assert len(re.findall(r"vnode_apfs_ch(?:mod|own)\(", passcode)) == 4
assert "file_access_applies()) return NO;" in body((ROOT / "tweaks/tendies.m").read_text(), "static BOOL td_restart_posterboard(void)")

HARNESS = r'''
#import <Foundation/Foundation.h>
#import <sys/stat.h>
static NSString *gRoot; static int gAsked; static BOOL gGrant, gRefused, gCarrier = YES;
BOOL wq_hotdog_supports(NSString *p) { return ![p containsString:@"outside"]; }
int64_t wq_hotdog_token(NSString *p) { gAsked++; if (!gGrant) return -4; chmod(p.fileSystemRepresentation, 0700); return 7; }
NSString *wq_hotdog_identity_problem(void) { return nil; }
NSString *wq_hotdog_signature_problem(void) { return nil; }
BOOL wq_hotdog_service_refused(void) { return gRefused; }
BOOL wq_hotdog_has_carrier(void) { return gCarrier; }
#include "file_access_under_test.m"
int main(int argc, char **argv) { @autoreleasepool {
    NSString *root = @(argv[1]), *m = nil; gRoot = root;
    NSString *closed = [root stringByAppendingPathComponent:@"closed"], *outside = [root stringByAppendingPathComponent:@"outside"];
    mkdir(closed.UTF8String, 0); mkdir(outside.UTF8String, 0);
    assert(!file_access_ensure_path([root stringByAppendingPathComponent:@"missing"]) && gAsked == 0);
    assert(!file_access_ensure_path(outside) && gAsked == 0);
    assert(file_access_ensure_path(root) && gAsked == 0);             // already open: nothing asked
    assert(!file_access_ensure_path(closed) && gAsked == 1);          // refused
    gGrant = YES;
    assert(file_access_ensure_path(closed) && gAsked == 2);
    assert(file_access_ensure_path(closed) && gAsked == 2);           // stays open
    gGrant = NO; gCarrier = NO; assert(!file_access_ensure(&m) && [m containsString:@"iCloud Drive"]);
    gRefused = YES; assert(!file_access_ensure(&m) && [m containsString:@"Restart"]);
    // A refused parent still shows the folders inside it that open.
    NSString *app = [root stringByAppendingPathComponent:@"Containers/Data/Application"];
    [NSFileManager.defaultManager createDirectoryAtPath:app withIntermediateDirectories:YES attributes:nil error:nil];
    mkdir([root stringByAppendingPathComponent:@"Library"].UTF8String, 0700);
    gGrant = NO; chmod([root stringByAppendingPathComponent:@"Containers"].UTF8String, 0100);
    assert([file_access_known_children(root) isEqual:(@[ @"Containers", @"Library" ])]);
    assert([file_access_known_children([root stringByAppendingPathComponent:@"Containers"]) isEqual:@[ @"Data" ]]);
    assert(!file_access_known_children(app) && !file_access_known_children(@"/private/etc"));
    chmod([root stringByAppendingPathComponent:@"Containers"].UTF8String, 0700);
    chmod(outside.UTF8String, 0700); puts("file access OK"); return 0;
} }
'''
source = (ROOT / "utils/file_access.m").read_text()
source = source.replace('@"/private/var/mobile"', "gRoot").replace("static NSString * const kFAMobile = gRoot", "#define kFAMobile gRoot\n//")
source = source.replace('#import "../LogTextView.h"\n', "").replace('#import "WQHotdog.h"\n', "").replace("majorVersion >= 27", "majorVersion >= 1")
with tempfile.TemporaryDirectory() as tmp:
    base = pathlib.Path(tmp).resolve(); (base / "data").mkdir()
    (base / "file_access.h").write_text((ROOT / "utils/file_access.h").read_text())
    (base / "file_access_under_test.m").write_text(source); (base / "t.m").write_text(HARNESS)
    subprocess.run(["clang", "-fobjc-arc", "-UNDEBUG", "-framework", "Foundation", str(base / "t.m"), "-o", str(base / "t")], check=True)
    sys.exit(subprocess.run([str(base / "t"), str(base / "data")]).returncode)
