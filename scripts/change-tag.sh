#!/usr/bin/env bash
# Print the sanitized short "change point" tag appended to IPA and Artifact names.
#
# Naming rule: Cyanide-<version>-<change-tag>.ipa
#   version    = CFBundleShortVersionString / MARKETING_VERSION (1.0.0, 1.0.1, ...)
#   change-tag = short summary of what THIS revision changed, read from CHANGE_TAG
#                at the repo root, or overridden by argv[1] / CI input.
#
# Every revision updates CHANGE_TAG so each built IPA is self-describing.
set -euo pipefail

cd "$(dirname "$0")/.."

python3 - "${1:-}" <<'PY'
import os
import re
import sys

raw = sys.argv[1].strip() if len(sys.argv) > 1 else ""
if not raw:
    try:
        with open("CHANGE_TAG", encoding="utf-8") as f:
            raw = f.read().strip()
    except OSError:
        raw = ""

# Strip characters unsafe in filenames and GitHub Actions artifact names.
raw = re.sub(r'[\x00-\x1f<>:"/\\|?*]', '', raw)
raw = re.sub(r'\s+', '-', raw)
raw = raw.strip('-_.')
raw = raw[:48].rstrip('-_.')
print(raw)
PY
