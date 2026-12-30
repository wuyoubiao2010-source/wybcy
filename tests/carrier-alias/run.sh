#!/usr/bin/env bash
# Rule tests, then the tweak against a stand-in provider, both on the Mac.
# --simulator also runs it against Apple's SystemStatusServer in a throwaway
# simulator (needs an installed iOS runtime).
set -euo pipefail
cd "$(dirname "$0")"
OUT="$(mktemp -d)"
UDID=""
trap 'rm -rf "$OUT"; [ -z "$UDID" ] || xcrun simctl delete "$UDID"' EXIT

FLAGS=(-fobjc-arc -g -Wno-objc-method-access -Wno-nullability-completeness -framework Foundation)
SRC=(test_provider.m ../../Cyanide/tweaks/carrier_alias.m)

cc -Wall -Wextra -Werror test_rules.c -o "$OUT/rules"
"$OUT/rules"
xcrun --sdk macosx clang "${FLAGS[@]}" -Imac "${SRC[@]}" fake_provider.m -o "$OUT/mac"
"$OUT/mac"

if [ "${1:-}" = "--simulator" ]; then
    RUNTIME="${RUNTIME:-$(xcrun simctl list runtimes | awk '/^iOS/ {print $NF}' | tail -1)}"
    xcrun --sdk iphonesimulator clang -arch arm64 -mios-simulator-version-min=17.0 \
        "${FLAGS[@]}" "${SRC[@]}" -o "$OUT/sim"
    UDID="$(xcrun simctl create carrier-alias-test "iPhone 17 Pro" "$RUNTIME")"
    xcrun simctl spawn -s "$UDID" "$OUT/sim"
fi
