#!/usr/bin/env python3
"""Every captured iOS 27 device/build produces the same shared offsets."""
import json
import tempfile
from offset_harness import ROOT, compile_offsets, values

fixture = json.loads((ROOT / 'tests/terminus-only/offsets-before-removal.json').read_text())
with tempfile.TemporaryDirectory() as tmp:
    exe = compile_offsets((ROOT / 'Cyanide/kexploit/offsets.m').read_text(), tmp)
    for machine, build, family, beta, state in fixture['cases']:
        got = values(exe, machine, build, family, beta)
        expected = fixture['states'][state]
        expected = {k:v for k,v in expected.items() if k not in fixture['retired_fields']}
        assert got == expected, (machine, build, family, beta, {k:(v, expected.get(k)) for k,v in got.items() if v != expected.get(k)})
print(f"ok {len(fixture['cases'])} captured iOS 27 offset cases")
