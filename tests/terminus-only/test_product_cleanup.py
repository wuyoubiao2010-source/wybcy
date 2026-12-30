#!/usr/bin/env python3
"""Retiring the old acquisition UI preserves the other product defaults."""
import json
import pathlib
import plistlib
import re

ROOT = pathlib.Path(__file__).resolve().parents[2]
CY = ROOT / 'Cyanide'
s = (CY / 'SettingsViewController.m').read_text()
start = s.index('    [defaults registerDefaults:@{')
end = s.index('    }];', start)
pairs = dict(re.findall(r'^\s*(kSettings\w+)\s*:\s*([^\n]+)', s[start:end], re.M))
expected = json.loads((ROOT / 'tests/terminus-only/defaults-before-removal.json').read_text())
for k,v in expected.items():
    assert pairs.get(k) == v, (k, pairs.get(k), v)
for p in CY.rglob('*'):
    if p.suffix not in ['.h', '.m']: continue
    text = p.read_text()
    for retired in ['pe_v1', 'pe_v2', 'pe_v3', 'A18ExploitPath', 'A18Interleave', 'A18MemoryShaping', 'A18BoundedSearch', 'RunPatchSandboxExt', 'borrow_sandbox_ext', 'krw_persistence_consume_launchd_root_file_token', 'physical_oob', 'rwSocketPcb', 'controlSocketPcb', 'off_socket_', 'off_inpcb_', 'research_vnode_apfs_fsnode']:
        assert retired not in text, (p, retired)
# Normal apply-speed and beta offers still exist after retiring the old method offer.
home = (CY / 'installer/HomeViewController.m').read_text()
assert '[self offerFastestApplySpeedIfNeeded];' in home
assert '[self showBetaNoticeIfNeeded]' in home
assert 'offerPeV3' not in home
for p in CY.glob('Localization-*.plist'):
    plistlib.loads(p.read_bytes())
print(f'ok {len(expected)} retained defaults, obsolete acquisition paths absent, controls preserved')
