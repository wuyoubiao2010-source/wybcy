#!/usr/bin/env python3
"""The app installs from iOS 17.0 for the Cyanide 1.x referral; the feed stays at 27.0."""
import json
import os
import pathlib
import plistlib
import re
import subprocess
import tempfile
import sys

ROOT = pathlib.Path(__file__).resolve().parents[2]
project = (ROOT / 'Cyanide.xcodeproj/project.pbxproj').read_text()
assert re.findall(r'IPHONEOS_DEPLOYMENT_TARGET = ([\d.]+);', project) == ['17.0'] * 9
assert project.count('INFOPLIST_KEY_CFBundleDisplayName = "Cyanide Terminus";') == 3
assert plistlib.loads((ROOT / 'Cyanide/Info.plist').read_bytes())['CFBundleDisplayName'] == 'Cyanide Terminus'
assert not (ROOT / 'vphone-assets/vphone_springboard_bridge.dylib').exists()
feed = json.loads((ROOT / 'source.json').read_text())
assert all(v['minOSVersion'] == '27.0' for a in feed['apps'] for v in a['versions'])
with tempfile.TemporaryDirectory() as tmp:
    t = pathlib.Path(tmp)
    # The real low-level script rejects invalid targets before changelog generation.
    (t/'scripts').mkdir()
    (t/'scripts/build.sh').write_bytes((ROOT/'scripts/build.sh').read_bytes())
    for target in ['15.0', '16.0', '16.7.1', 'bad', '17.bad', '-1']:
        result = subprocess.run(['bash', str(t/'scripts/build.sh')], env={**os.environ, 'IPHONEOS_DEPLOYMENT_TARGET':target}, capture_output=True, text=True)
        assert result.returncode and 'requires IPHONEOS_DEPLOYMENT_TARGET >= 17.0' in result.stderr, (target,result.stderr)
        assert not (t/'Cyanide/Changelog.plist').exists()
    # The root wrapper exports its default to the subordinate entry point.
    (t/'build.sh').write_bytes((ROOT/'build.sh').read_bytes())
    stub=t/'scripts/build.sh'; stub.write_text('#!/bin/bash\nprintf "%s" "$IPHONEOS_DEPLOYMENT_TARGET"\n'); stub.chmod(0o755)
    env={k:v for k,v in os.environ.items() if k!='IPHONEOS_DEPLOYMENT_TARGET'}
    assert subprocess.check_output(['bash',str(t/'build.sh')],env=env,text=True)=='17.0'
# Execute the production manifest update against actual plist fixtures.
release = (ROOT / 'scripts/release.sh').read_text()
start = release.index('path = "$SOURCE_JSON"')
start = release.rindex('import json', 0, start)
block = release[start:release.index('\nPY', start)]
with tempfile.TemporaryDirectory() as tmp:
    t = pathlib.Path(tmp)
    manifest = t / 'source.json'
    for minimum in ['17.0', '16.0', '18.0', '27.0']:
        original = {'apps':[{'versions':[{}]}]}
        manifest.write_text(json.dumps(original))
        (t / 'Info.plist').write_bytes(plistlib.dumps({'MinimumOSVersion':minimum}))
        replacements = {'SOURCE_JSON':str(manifest), 'APP_PATH':str(t), 'BUNDLE_IDENTIFIER':'test.terminus',
                        'VERSION':'2.0.8', 'BUILD_VERSION':'2000008', 'RELEASE_DATE':'2026-12-29',
                        'IPA_BYTES':'123', 'DOWNLOAD_URL':'https://example.invalid/Cyanide.ipa'}
        code = block
        for key,value in replacements.items():
            code = code.replace('$'+key, value)
        result = subprocess.run([sys.executable,'-c',code],capture_output=True,text=True)
        if minimum != '17.0':
            assert result.returncode and json.loads(manifest.read_text()) == original
        else:
            assert result.returncode == 0, result.stderr
            assert json.loads(manifest.read_text())['apps'][0]['versions'][0]['minOSVersion'] == '27.0'
print('ok app/extension minima, display name, build guard and feed minimum')
