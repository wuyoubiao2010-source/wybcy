//  build_alias.h
//  iOS 27.0 devices that use their iOS 27.0.1 profile.

#ifndef KRW_BUILD_ALIAS_H
#define KRW_BUILD_ALIAS_H

#include <stddef.h>
#include <string.h>

// iOS 27.0 (24A437) and its release candidate (24A435) carry the same
// com.apple.kernel and ANE driver as 27.0.1 (24A446), byte for byte and at the
// same addresses. Only unrelated drivers and metadata differ. That was checked
// for exactly these devices, against Apple's kernelcaches, with
// tools/terminus/compare_kernelcaches.py (see VALIDATION.md).
//
// iPhone 11 (iPhone12,1) on 27.2 is 24B119 as IPSW and OTA, and 24B120 as an
// OTA-only build for phones updating from 27.0.x that appledb lists only with
// a prerequisite build. Both carry the same kernelcache.release.iphone12b
// (member sha256 b3704e21..., decoded kernel 8cc8eccc...), so 24B120 reads
// and downloads the 24B119 image (Revealer-team/Terminus #62, run on a
// physical iPhone12,1/24B120).
//
// Returns the build whose profile and offsets apply: 24A446 for those pairs,
// 24B119 for iPhone12,1 on 24B120, otherwise the build passed in. Except for
// 24B120, never use it to download a kernelcache.
static inline const char *KRWOffsetsBuild(const char *machine,
                                          const char *build) {
    static const char *const kPhones[] = {
        // iPhone 12 (iPhone13,1-13,4): 24A435 and 24A437 com.apple.kernel and ANE
        // drivers checked byte-identical to 24A446 via compare_kernelcaches.py
        // (kernelcache.release.iPhone13,1; 2026-12-30).
        "iPhone13,1", "iPhone13,2", "iPhone13,3", "iPhone13,4",
        "iPhone14,2", "iPhone14,3", "iPhone14,4", "iPhone14,5", "iPhone14,6",
        "iPhone14,7", "iPhone14,8", "iPhone15,2", "iPhone15,3", "iPhone15,4",
        "iPhone15,5", "iPhone16,1", "iPhone16,2", "iPhone17,1", "iPhone17,2",
        "iPhone17,3", "iPhone17,4", "iPhone17,5", "iPhone18,1", "iPhone18,2",
        "iPhone18,3", "iPhone18,4", "iPhone18,5",
    };
    // Apple published no 24A435 firmware for the iPhone 18 Pro models or the
    // iPhone 11 Pro / Pro Max / SE 2 (iPhone12,1 24A435 is handled above). Their 24A437
    // kernelcaches match the 24A446 kernel and ANE driver.
    static const char *const kDevices24A437Only[] = {
        "iPhone19,2", "iPhone19,3", "iPhone19,7",
        "iPhone12,1", "iPhone12,3", "iPhone12,5", "iPhone12,8",
        // iPad Air 5 (iPad13,16 and iPad13,17 share the iPad13,16_17
        // kernelcache): 24A437 and 24A446 have byte-identical com.apple.kernel
        // and AppleH11ANEInterface images. Apple published no 24A435 firmware
        // for these iPads.
        "iPad13,16", "iPad13,17",
    };
    if (!machine || !build) return build;
    if (strcmp(machine, "iPhone12,1") == 0 &&
        strcmp(build, "24B120") == 0) return "24B119";
    // iPhone12,1 24A435 IPSW exists on Apple's CDN; its com.apple.kernel and
    // ANE drivers are byte-identical to 24A446 (compare_kernelcaches.py, sha256
    // fdaf5ccc... vs 813be26a...), bypassing the imported plan=2 row.
    if (strcmp(machine, "iPhone12,1") == 0 &&
        strcmp(build, "24A435") == 0) return "24A446";
    const int is437 = strcmp(build, "24A437") == 0;
    if (!is437 && strcmp(build, "24A435") != 0) return build;
    for (size_t i = 0; i < sizeof(kPhones) / sizeof(kPhones[0]); ++i) {
        if (strcmp(machine, kPhones[i]) == 0) return "24A446";
    }
    for (size_t i = 0; is437 && i < sizeof(kDevices24A437Only) /
                                    sizeof(kDevices24A437Only[0]); ++i) {
        if (strcmp(machine, kDevices24A437Only[i]) == 0) return "24A446";
    }
    return build;
}

#endif
