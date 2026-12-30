# Sourced by build.sh. Names a newer SDK in a finished binary.
#
# iOS 27 sizes an app by the SDK its binary names. On the iPhone Duo's open
# screen an SDK 26 app gets a phone-sized window with black bars, an SDK 27.0
# app leaves a strip for the status bar, and SDK 27.1 fills the screen (found
# by hhh2210 for WQ Files, kolbicz/WQFiles PR 111). Built with an older Xcode,
# the binary is stamped after linking; the code and its minimum iOS stay.
MINIMUM_SDK_STAMP=27.1

# "sdk" or "minos" of every slice, one per line. awk reads to the end: stopping
# early would let vtool die of SIGPIPE, which pipefail reports as a failure.
build_version_field() {
    xcrun vtool -show-build "$2" 2>/dev/null | awk -v field="$1" '$1 == field { print $2 }'
}

# An SDK version as one number, major and minor: 27.1 -> 2701, 27.1.2 -> 2701.
sdk_number() {
    [[ "$1" =~ ^([0-9]+)(\.([0-9]+))?(\.[0-9]+)?$ ]] || return 1
    printf '%d\n' $(( 10#${BASH_REMATCH[1]} * 100 + 10#${BASH_REMATCH[3]:-0} ))
}

# True when every slice names MINIMUM_SDK_STAMP or later; 2 if unreadable.
sdk_is_new_enough() {
    local sdk number
    [ -n "$1" ] || return 2
    for sdk in $1; do
        number="$(sdk_number "$sdk")" || return 2
        [ "$number" -ge "$(sdk_number "$MINIMUM_SDK_STAMP")" ] || return 1
    done
}

stamp_minimum_sdk() {
    local binary="$1" linked minos status=0
    linked="$(build_version_field sdk "$binary" || true)"
    minos="$(build_version_field minos "$binary" | sort -u || true)"
    sdk_is_new_enough "$linked" || status=$?
    if [ "$status" = 0 ]; then
        echo "==> SDK $(echo $linked) (no stamp needed)"
        return 0
    fi
    # One minimum for all slices: the stamp writes the same one to each.
    if [ "$status" = 2 ] || [[ ! "$minos" =~ ^[0-9]+(\.[0-9]+)*$ ]]; then
        echo "error: can't read the SDK and minimum iOS of $binary ('$linked', '$minos')" >&2
        return 1
    fi
    if ! xcrun vtool -set-build-version ios "$minos" "$MINIMUM_SDK_STAMP" -replace \
            -output "$binary" "$binary" >/dev/null; then
        echo "error: vtool could not stamp SDK $MINIMUM_SDK_STAMP" >&2
        return 1
    fi
    if ! sdk_is_new_enough "$(build_version_field sdk "$binary" || true)" ||
            [ "$(build_version_field minos "$binary" | sort -u || true)" != "$minos" ]; then
        echo "error: the SDK stamp did not take: $binary" >&2
        return 1
    fi
    echo "==> linked with SDK $(echo $linked); stamped SDK $MINIMUM_SDK_STAMP (iPhone Duo full screen)"
}
