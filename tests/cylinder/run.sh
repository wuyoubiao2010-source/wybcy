#!/usr/bin/env bash
# Cylinder on the Mac, as small Mac Catalyst apps. Set OUT to a folder
# to keep pictures.
#   test_effects    every effect's keyframes, played back, against its script
#   test_cylinder   the tweak against a stand-in home screen (four windows show
#                   for some seconds)
set -euo pipefail
cd "$(dirname "$0")"
TMP="$(mktemp -d)"
trap 'rm -rf "$TMP"' EXIT
export OUT="${OUT:-$TMP}"
SDK="$(xcrun --sdk macosx --show-sdk-path)"
CC=(xcrun --sdk macosx clang -target "$(uname -m)-apple-ios18.0-macabi" -g)
OBJC=(-fobjc-arc -iframework "$SDK/System/iOSSupport/System/Library/Frameworks"
    -Wno-objc-method-access -Wno-nullability-completeness -Wno-deprecated-declarations
    -framework UIKit -framework QuartzCore -framework Foundation -framework CoreGraphics)
T=../../Cyanide/tweaks
mkdir -p "$TMP/lua"
PIDS=()
for f in $T/cylinder_lua/*.c; do
    "${CC[@]}" -O2 -c "$f" -o "$TMP/lua/$(basename "$f").o" & PIDS+=($!)
done
for pid in "${PIDS[@]}"; do wait "$pid"; done

app() {   # name, sources...
    local name="$1" app="$TMP/$1.app/Contents"; shift
    mkdir -p "$app/MacOS" "$app/Resources"
    cp $T/CylinderScripts.json "$app/Resources/"
    "${CC[@]}" -O1 "$@" "$TMP"/lua/*.o "${OBJC[@]}" -o "$app/MacOS/t"
    cat > "$app/Info.plist" <<P
<?xml version="1.0"?><plist version="1.0"><dict><key>CFBundleIdentifier</key><string>local.cylinder.$name</string><key>CFBundleExecutable</key><string>t</string><key>CFBundlePackageType</key><string>APPL</string><key>CFBundleName</key><string>CylinderTest</string><key>UIDeviceFamily</key><array><integer>2</integer><integer>6</integer></array><key>UIApplicationSceneManifest</key><dict><key>UIApplicationSupportsMultipleScenes</key><true/></dict></dict></plist>
P
    codesign -fs - "$TMP/$name.app" 2>/dev/null
}
app effects test_effects.m & A=$!
app tweak test_cylinder.m $T/cylinder.m $T/cylinder_recorder.m & B=$!
wait $A; wait $B

# The parts are independent, so they run at the same time.
PIDS=(); LOGS=()
for part in 0 1 2 3; do
    "$TMP/effects.app/Contents/MacOS/t" $part 4 "$OUT" > "$TMP/e$part.log" 2>&1 & PIDS+=($!); LOGS+=("e$part")
    # Zombies: an object used after it was freed fails here instead of by chance.
    PART=$part NSZombieEnabled=YES "$TMP/tweak.app/Contents/MacOS/t" > "$TMP/t$part.log" 2>&1 & PIDS+=($!); LOGS+=("t$part")
done
FAILED=0
for i in "${!PIDS[@]}"; do
    wait "${PIDS[$i]}" || { FAILED=1; echo "FAILED: part ${LOGS[$i]}"; }
    grep -v "^20[0-9][0-9]-" "$TMP/${LOGS[$i]}.log" || true
done
[ $FAILED = 0 ] && echo "ALL PASSED"
exit $FAILED
