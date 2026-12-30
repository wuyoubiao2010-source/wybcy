#!/usr/bin/env python3
"""Packs Cylinder's effect scripts, unchanged, into Cyanide/tweaks/CylinderScripts.json.

    git clone https://github.com/ryannair05/Cylinder-Reborn
    scripts/update_cylinder_scripts.py Cylinder-Reborn
"""
import json, pathlib, subprocess, sys

source = pathlib.Path(sys.argv[1])
scripts = {p.relative_to(source / "scripts").with_suffix("").as_posix(): p.read_text()
           for p in sorted((source / "scripts").rglob("*.lua")) if p.name != "EXAMPLE.lua"}
commit = subprocess.check_output(["git", "-C", source, "rev-parse", "HEAD"], text=True).strip()
out = pathlib.Path(__file__).parent.parent / "Cyanide/tweaks/CylinderScripts.json"
out.write_text(json.dumps({"source": "https://github.com/ryannair05/Cylinder-Reborn", "commit": commit,
                           "license": (source / "LICENSE").read_text(), "scripts": scripts},
                          indent=1, ensure_ascii=False, sort_keys=True) + "\n")
print(len([s for s in scripts if "/include/" not in s]), "effects,", len(scripts), "files")
