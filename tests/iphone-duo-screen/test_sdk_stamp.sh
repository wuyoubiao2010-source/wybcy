#!/usr/bin/env bash
# The finished app names SDK 27.1 or later (full screen on the iPhone Duo) and keeps its minimum iOS and code.
set -euo pipefail
ROOT="$(cd "$(dirname "$0")/../.." && pwd)"
T="$(mktemp -d)"; trap 'rm -rf "$T"' EXIT
. "$ROOT/scripts/sdk-stamp.sh"
grep -Fq 'stamp_minimum_sdk "$APP_PATH/Cyanide"' "$ROOT/scripts/build.sh"
# Before the app is copied into the IPA.
[ "$(grep -n '^stamp_minimum_sdk' "$ROOT/scripts/build.sh" | cut -d: -f1)" -lt "$(grep -n 'cp -R "$APP_PATH" "$STAGE' "$ROOT/scripts/build.sh" | cut -d: -f1)" ]
SDK="$(xcrun --sdk iphoneos --show-sdk-path)"
echo 'int main(void){return 0;}' > "$T/m.c"
build() { xcrun clang -arch arm64 -arch arm64e -isysroot "$SDK" -miphoneos-version-min=17.0 "$T/m.c" -o "$T/$1"; }
build a
for v in 26.2 27.0; do
    cp "$T/a" "$T/b"; xcrun vtool -set-build-version ios 17.0 "$v" -replace -output "$T/b" "$T/b" 2>/dev/null
    before="$(xcrun otool -arch all -tV "$T/b" | tail -n +2 | grep -v "^$T")"
    stamp_minimum_sdk "$T/b" 2>/dev/null | grep -q 'stamped SDK 27.1'
    [ "$(build_version_field sdk "$T/b" | tr '\n' ' ')" = '27.1 27.1 ' ]
    [ "$(build_version_field minos "$T/b" | tr '\n' ' ')" = '17.0 17.0 ' ]
    [ "$(xcrun otool -arch all -tV "$T/b" | tail -n +2 | grep -v "^$T")" = "$before" ]
done
for v in 27.1 27.3 28.0; do   # a newer Xcode, or a second run: nothing to do
    cp "$T/a" "$T/b"; xcrun vtool -set-build-version ios 17.0 "$v" -replace -output "$T/b" "$T/b" 2>/dev/null
    sum="$(shasum "$T/b")"; stamp_minimum_sdk "$T/b" | grep -q 'no stamp needed'; [ "$sum" = "$(shasum "$T/b")" ]
done
if stamp_minimum_sdk "$T/m.c" 2>/dev/null; then echo 'unreadable binary accepted'; exit 1; fi
[ "$(sdk_number 27.1.2)" = 2701 ] && [ "$(sdk_number 100)" = 10000 ] && ! sdk_number x
echo 'PASS: SDK stamp'
