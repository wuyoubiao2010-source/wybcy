#!/usr/bin/env bash
# Some distributions include a build workflow. The local build tests always run.
set -euo pipefail
ROOT="$(cd "$(dirname "$0")/../.." && pwd)"
workflow="$ROOT/.github/workflows/build.yaml"
if [ ! -f "$workflow" ]; then
    echo 'SKIP: this checkout does not ship a build workflow'
    exit 0
fi
grep -Fq 'fetch-depth: 0' "$workflow"
grep -Fq 'fetch-tags: true' "$workflow"
grep -Fq 'run: ./build.sh' "$workflow"
if grep -Fq 'run: ./scripts/build.sh' "$workflow"; then
    echo 'Use the canonical build wrapper in CI' >&2
    exit 1
fi
echo 'PASS: workflow checks out tags and invokes the build wrapper'
