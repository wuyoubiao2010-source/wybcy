#!/usr/bin/env python3
"""Import Terminus profiles from Ping-2o/ios-offsets-db (MIT) as candidates.

Copies profiles/terminus/device_profiles/<machine>-<build>.json for iPhone
builds of iOS 27.0 to 27.2.1 that Cyanide does not have yet into
tools/terminus/device_profiles/, marked as candidates with their source.
Profiles Cyanide already has are never overwritten. The three iPad targets
listed in Terminus PR #66 (iPad14,5/24A446, iPad16,1/24B156 and iPad17,1/
24B156) are imported too; other iPads and iOS 27.3 are left out.

usage: import_offsets_db.py <path to ios-offsets-db checkout> [--dry-run]
Then run gen_kernel_manifest.py to refresh the identity manifest.
"""
import json, pathlib, re, sys

HERE = pathlib.Path(__file__).resolve().parent
OUT = HERE / "device_profiles"
DB_PROFILES = "profiles/terminus/device_profiles"
DB_LARA = "profiles/lara"

# iOS 27.0 beta 1 (24A5312a) through 27.2.1 (24B156). 27.3 samples (24C…)
# are excluded, as are 26.x builds.
BUILD_RE = re.compile(r"^24(?:A5|B5)\d{3}[a-z]|^24A43[57]$|^24A446$|^24B119$|^24B156$")
MACHINE_RE = re.compile(r"^iPhone(1[2-9]),[1-9]$")

# Exact iPad rows from Revealer-team/Terminus PR #66. Keep this list small:
# other iPad models are still a separate workstream.
IPAD_TARGETS = {
    ("iPad14,5", "24A446"),
    ("iPad16,1", "24B156"),
    ("iPad17,1", "24B156"),
}


def keep(machine, build):
    return bool((MACHINE_RE.match(machine) and BUILD_RE.match(build)) or
                (machine, build) in IPAD_TARGETS)


def lara_plan(root, machine, build):
    """ANE carrier plan from the lara-f2 port profile of the same pair, if any."""
    path = root.parents[2] / DB_LARA / f"{machine.lower()}-{build.lower()}.json"
    if not path.is_file():
        return None
    port = (json.loads(path.read_text()).get("profile") or {}).get("terminus_port")
    if not port:
        return None
    return {k: port.get(k) for k in
            ("geometry_class", "plan_supported", "unsupported_reasons", "carrier")}


def main():
    if len(sys.argv) < 2:
        sys.exit(__doc__)
    root = pathlib.Path(sys.argv[1]) / DB_PROFILES
    if not root.is_dir():
        sys.exit(f"no {DB_PROFILES} under {sys.argv[1]}")
    dry = "--dry-run" in sys.argv
    imported, kept = [], 0
    for src in sorted(root.glob("*.json")):
        data = json.loads(src.read_text())
        machine, build = data.get("machine"), data.get("build")
        if not machine or not build or not keep(machine, build):
            continue
        dst = OUT / f"{machine.lower()}-{build.lower()}.json"
        if dst.exists():
            # Refresh profiles this script wrote earlier, so later runs pick up
            # new fields such as terminus_plan. Cyanide's own stay untouched.
            current = json.loads(dst.read_text())
            if current.get("imported_from") == "Ping-2o/ios-offsets-db":
                plan = lara_plan(root, machine, build)
                if plan and current.get("terminus_plan") != plan:
                    current["terminus_plan"] = plan
                    if not dry:
                        dst.write_text(json.dumps(current, indent=2, sort_keys=True) + "\n")
                    imported.append(dst.name)
                    continue
            kept += 1
            continue
        data["status"] = (
            "candidate imported from Ping-2o/ios-offsets-db (MIT): derived by "
            "its CI pipeline, not run with Cyanide")
        data["source"] = (
            f"{data.get('source', 'unknown source').rstrip('. ')}; imported "
            f"from {DB_PROFILES}/{src.name}")
        data["imported_from"] = "Ping-2o/ios-offsets-db"
        data["runtime_validated"] = False
        plan = lara_plan(root, machine, build)
        if plan:
            data["terminus_plan"] = plan
        if not dry:
            dst.write_text(json.dumps(data, indent=2, sort_keys=True) + "\n")
        imported.append(dst.name)
    print(f"imported {len(imported)}, already present {kept}")
    for name in imported[:20]:
        print("  ", name)
    if len(imported) > 20:
        print(f"   … and {len(imported) - 20} more")


if __name__ == "__main__":
    main()
