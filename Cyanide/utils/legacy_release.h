//  legacy_release.h
//  Which devices belong to Cyanide 1.x, the separate release for older iOS.

#ifndef CYANIDE_LEGACY_RELEASE_H
#define CYANIDE_LEGACY_RELEASE_H

#include <stdbool.h>
#include <stdio.h>

#define CYANIDE_LEGACY_RELEASE_URL "https://github.com/kolbicz/Cyanide/releases/latest"

// iOS and iPadOS 17.0 to 18.7.1 and 26.0 to 26.0.1. The iPhone 17 family
// (iPhone18,x) and M5 iPads (iPad17,x) and newer are refused there: Memory
// Integrity Enforcement blocks its exploit. Same list as the 1.x README.
static inline bool CyanideLegacyReleaseSupports(const char *version, const char *machine)
{
    int major = 0, minor = 0, patch = 0, model = 0;
    if (!version || !machine ||
        sscanf(version, "%d.%d.%d", &major, &minor, &patch) < 1) return false;
    if (sscanf(machine, "iPhone%d,", &model) == 1 && model >= 18) return false;
    if (sscanf(machine, "iPad%d,", &model) == 1 && model >= 17) return false;
    if (major == 17) return true;
    if (major == 18) return minor < 7 || (minor == 7 && patch <= 1);
    return major == 26 && minor == 0 && patch <= 1;
}

#endif
