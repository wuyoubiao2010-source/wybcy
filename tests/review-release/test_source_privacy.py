"""Keep the source's privacy disclosure consistent with the app's usage strings."""
import json
import plistlib
from pathlib import Path

ROOT = Path(__file__).resolve().parents[2]


def test_source_privacy():
    info = plistlib.loads((ROOT / "Cyanide/Info.plist").read_bytes())
    source = json.loads((ROOT / "source.json").read_text(encoding="utf-8"))
    app, = [item for item in source["apps"] if item["name"] == "Cyanide"]
    expected = {k: v for k, v in info.items() if k.endswith("UsageDescription")}
    actual = app["appPermissions"].get("privacy", {})
    assert actual == expected, f"Privacy disclosure differs: {actual!r} vs {expected!r}"


if __name__ == "__main__":
    test_source_privacy()
