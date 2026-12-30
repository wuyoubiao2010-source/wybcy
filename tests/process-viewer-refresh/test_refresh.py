#!/usr/bin/env python3
"""Userspace Process Viewer keeps Cyanide 1.x's persisted auto-refresh."""

import pathlib
import sys


HERE = pathlib.Path(__file__).resolve().parent
ROOT = HERE.parents[1] / "Cyanide"
viewer = (ROOT / "ProcessTelemetryViewController.m").read_text()


def body(text: str, signature: str) -> str:
    start = text.index("\n" + signature)
    return text[start:text.index("\n}\n", start)]


# Same defaults key and interval choices as the 1.x kernel viewer, so an
# existing 1.x preference carries across and the menu remains familiar.
assert 'NSString * const kProcessViewerAutoRefreshSecondsKey = @"procmgrAutoRefreshSeconds";' in viewer
assert "doubleForKey:kProcessViewerAutoRefreshSecondsKey]" in viewer
assert "setDouble:seconds forKey:kProcessViewerAutoRefreshSecondsKey]" in viewer
assert "NSArray<NSNumber *> *options = @[ @0, @1, @2, @5, @10 ];" in viewer
assert 'alertControllerWithTitle:@"Auto Refresh"' in viewer

# The timer must stop when the viewer or app is hidden and resume on return.
assert "name:UIApplicationDidEnterBackgroundNotification" in viewer
assert "name:UIApplicationDidBecomeActiveNotification" in viewer
assert "[self startAutoRefreshTimerIfNeeded];" in body(
    viewer, "- (void)viewerDidBecomeActive:(NSNotification *)note"
)
assert "[self stopAutoRefreshTimer];" in body(
    viewer, "- (void)viewerDidEnterBackground:(NSNotification *)note"
)
assert "[self startAutoRefreshTimerIfNeeded];" in body(
    viewer, "- (void)viewWillAppear:(BOOL)animated"
)
assert "[self stopAutoRefreshTimer];" in body(
    viewer, "- (void)viewWillDisappear:(BOOL)animated"
)

# The expensive userspace trace must never overlap itself on a short interval.
capture = body(viewer, "- (void)captureSnapshot")
assert capture.index("if (self.capturing) return;") < capture.index(
    "CyanideProcessTelemetry captureSnapshotWithCompletion"
)

# The refresh button stays off during auto refresh instead of flickering.
assert "!self.capturing && [self autoRefreshInterval] <= 0.0" in body(viewer, "- (void)updateRefreshItem")
assert viewer.count("refreshItem.enabled") == 1

# Auto-refresh must stay on the userspace path and never ask for kernel R/W.
auto_refresh = viewer[
    viewer.index("#pragma mark - Auto Refresh"):viewer.index("- (void)updateHeader")
]
assert "settings_make_kernel_process_viewer" not in auto_refresh
assert "Terminus" not in auto_refresh

print("ok  Process Viewer auto-refresh")
sys.exit(0)
