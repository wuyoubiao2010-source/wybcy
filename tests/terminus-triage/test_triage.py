#!/usr/bin/env python3
"""Triage uses the generated rows for iPads and the iPhone Duo, not an iPad-only special case."""
import pathlib, sys, tempfile

ROOT = pathlib.Path(__file__).resolve().parents[2]
sys.path.insert(0, str(ROOT / "tools" / "terminus"))
import gen_support_matrix as gsm  # noqa: E402
import triage_issues  # noqa: E402

rows = gsm.load()
by_pair = {(r["machine"], r["build"]): r for r in rows}
for pair in [("iPad13,17", "24A437"), ("iPad13,17", "24A446"),
             ("iPad14,5", "24A446"), ("iPad16,1", "24B156"),
             ("iPad17,1", "24B156"), ("iPhone19,4", "24B91034")]:
    assert pair in by_pair, pair
assert "iPad path isn't ported yet" not in (ROOT / "tools" / "terminus" / "triage_issues.py").read_text()

with tempfile.TemporaryDirectory() as tmp:
    exe = gsm.build_harness(tmp)
    cases = [
        ("iPad13,17", "24A437", "27.0", "supported"),
        ("iPad13,17", "24A446", "27.0.1", "supported"),
        ("iPhone19,4", "24B91034", "27.2.1", "supported"),
        ("iPad14,5", "24A446", "27.0.1", "experimental"),
        ("iPad16,1", "24B156", "27.2.1", "experimental"),
        ("iPad17,1", "24B156", "27.2.1", "experimental"),
    ]
    for machine, build, ios, want in cases:
        issue = {"title": "[Device] test", "body": f"hw.machine : {machine}\nios : {ios} ({build})",
                 "labels": [{"name": "device-profile"}]}
        kind, _label, message, _pair = triage_issues.verdict(issue, by_pair, exe, None)
        assert kind == want, (machine, build, kind, message)
print("ok  triage uses the generated iPad and Duo rows")
