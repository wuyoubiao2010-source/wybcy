#!/bin/bash
# Run on macOS. Compile the Foundation-only portion without the UIKit hooks.
set -eu
cd "$(dirname "$0")/../.."
work=$(mktemp -d)
trap 'rm -rf "$work"' EXIT
cp Cyanide/Localization-*.plist "$work/"
sed -e '/^#import <UIKit\/UIKit.h>/d' -e '/^#pragma mark - UIKit hooks/,$d' \
    Cyanide/Localization/CyanideLanguage.m > "$work/Language.m"
xcrun clang -fobjc-arc -framework Foundation -I Cyanide/Localization \
    "$work/Language.m" tests/language-preferences/main.m -o "$work/LanguagePreferenceTest"
"$work/LanguagePreferenceTest"
