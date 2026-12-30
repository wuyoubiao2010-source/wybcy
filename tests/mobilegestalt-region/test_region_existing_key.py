#!/usr/bin/env python3
"""Region changes may only touch a RegionInfo key the cache already has."""
import pathlib
import subprocess
import tempfile

ROOT = pathlib.Path(__file__).resolve().parents[2]
SRC = (ROOT / "Cyanide/tweaks/mobilegestalt.m").read_text(encoding="utf-8")


def body(text, signature):
    start = text.index(signature)
    return text[start:text.index("\n}\n", start) + 3]


CODE = body(SRC, "static void mg_restore_key_from(")
CODE += body(SRC, "static NSString *mg_region_info_key(")
CODE += body(SRC, "static BOOL mg_region_is_on(")
CODE += body(SRC, "static void mg_region_set(")

PROGRAM = r'''
#import <Foundation/Foundation.h>

static NSString *const kMGRegionCodeKey = @"h63QSdBCiT/z0WU6rdQv6Q";
static NSString *const kMGRegionInfoKey = @"zHeENZu+wbg7PUprwNwBWg";
static NSString *const kMGRegionInfoAltKey = @"yK+xavymRGZ3xWc1tb8XDg";

''' + CODE + r'''

#define CHECK(cond, message) do { if (!(cond)) { \
    fprintf(stderr, "FAIL: %s\n", message); return 1; } } while (0)

int main(void) { @autoreleasepool {
    // Primary RegionInfo key: only that key changes, and it alone is restored.
    NSDictionary *originalPrimary = @{
        kMGRegionCodeKey: @"J", kMGRegionInfoKey: @"J/A",
    };
    NSMutableDictionary *extra = [originalPrimary mutableCopy];
    CHECK(!mg_region_is_on(extra), "original region is not on");
    mg_region_set(extra, YES, originalPrimary);
    CHECK([extra[kMGRegionCodeKey] isEqual:@"US"], "region code set to US");
    CHECK([extra[kMGRegionInfoKey] isEqual:@"LL/A"], "existing primary key set");
    CHECK(extra[kMGRegionInfoAltKey] == nil, "missing alternate key was not added");
    CHECK(mg_region_is_on(extra), "primary region reads as on");
    mg_region_set(extra, NO, originalPrimary);
    CHECK([extra[kMGRegionCodeKey] isEqual:@"J"], "region code restored");
    CHECK([extra[kMGRegionInfoKey] isEqual:@"J/A"], "primary key restored");
    CHECK(extra[kMGRegionInfoAltKey] == nil, "alternate key still not added");

    // Alternate RegionInfo key: same rules, never add the primary key.
    NSDictionary *originalAlt = @{
        kMGRegionCodeKey: @"N", kMGRegionInfoAltKey: @"N/A",
    };
    extra = [originalAlt mutableCopy];
    mg_region_set(extra, YES, originalAlt);
    CHECK([extra[kMGRegionCodeKey] isEqual:@"US"], "alt: region code set");
    CHECK([extra[kMGRegionInfoAltKey] isEqual:@"LL/A"], "alt: existing alt key set");
    CHECK(extra[kMGRegionInfoKey] == nil, "alt: missing primary key was not added");
    CHECK(mg_region_is_on(extra), "alt: region reads as on");
    mg_region_set(extra, NO, originalAlt);
    CHECK([extra[kMGRegionCodeKey] isEqual:@"N"], "alt: region code restored");
    CHECK([extra[kMGRegionInfoAltKey] isEqual:@"N/A"], "alt: alt key restored");
    CHECK(extra[kMGRegionInfoKey] == nil, "alt: primary key still not added");

    // Both RegionInfo keys present: enabling changes the first existing key,
    // and disabling puts back every key the backup knows without adding one.
    NSDictionary *originalBoth = @{
        kMGRegionCodeKey: @"X", kMGRegionInfoKey: @"X/A", kMGRegionInfoAltKey: @"X/B",
    };
    extra = [originalBoth mutableCopy];
    mg_region_set(extra, YES, originalBoth);
    CHECK([extra[kMGRegionInfoKey] isEqual:@"LL/A"], "both: primary key set");
    CHECK([extra[kMGRegionInfoAltKey] isEqual:@"X/B"], "both: second key left alone");
    mg_region_set(extra, NO, originalBoth);
    CHECK([extra[kMGRegionInfoKey] isEqual:@"X/A"], "both: primary key restored");
    CHECK([extra[kMGRegionInfoAltKey] isEqual:@"X/B"], "both: second key restored");

    // Neither RegionInfo key: only change the region code.
    NSDictionary *originalNone = @{ kMGRegionCodeKey: @"D" };
    extra = [originalNone mutableCopy];
    mg_region_set(extra, YES, originalNone);
    CHECK([extra[kMGRegionCodeKey] isEqual:@"US"], "none: region code set");
    CHECK(extra[kMGRegionInfoKey] == nil && extra[kMGRegionInfoAltKey] == nil,
          "none: no RegionInfo key was added");
    CHECK(mg_region_is_on(extra), "none: region code alone reads as on");
    mg_region_set(extra, NO, originalNone);
    CHECK([extra[kMGRegionCodeKey] isEqual:@"D"], "none: region code restored");
    CHECK(extra[kMGRegionInfoKey] == nil && extra[kMGRegionInfoAltKey] == nil,
          "none: still no RegionInfo key");

    // A different value under the existing key means the tweak is off.
    extra = [@{ kMGRegionCodeKey: @"US", kMGRegionInfoAltKey: @"J/A" } mutableCopy];
    CHECK(!mg_region_is_on(extra), "alt value J/A is not the US target");
    extra[kMGRegionInfoAltKey] = @"LL/A";
    CHECK(mg_region_is_on(extra), "alt value LL/A is the US target");

    // Do not remove a RegionInfo key the original backup never had: it was
    // not added by us, so leave it for the system or another editor.
    NSDictionary *originalMissingAlt = @{ kMGRegionCodeKey: @"US", kMGRegionInfoKey: @"J/A" };
    extra = [@{ kMGRegionCodeKey: @"US",
                kMGRegionInfoKey: @"J/A",
                kMGRegionInfoAltKey: @"T/A" } mutableCopy];
    mg_region_set(extra, NO, originalMissingAlt);
    CHECK([extra[kMGRegionCodeKey] isEqual:@"US"], "missing-alt: code restored");
    CHECK([extra[kMGRegionInfoKey] isEqual:@"J/A"], "missing-alt: existing primary restored");
    CHECK([extra[kMGRegionInfoAltKey] isEqual:@"T/A"], "missing-alt: unrelated alt left alone");

    puts("region existing-key checks ok");
    return 0;
} }
'''


def main():
    assert "return mg_region_is_on(extra);" in SRC
    assert "mg_region_set(extra, on, mg_original_extra());" in SRC
    assert 'extra[kMGRegionInfoKey] = @"LL/A";' not in SRC
    assert 'extra[kMGRegionInfoAltKey] = @"LL/A";' not in SRC
    with tempfile.TemporaryDirectory() as t:
        t = pathlib.Path(t)
        source = t / "region.m"
        source.write_text(PROGRAM, encoding="utf-8")
        binary = t / "region"
        subprocess.run(
            ["xcrun", "clang", "-Wno-everything", "-fobjc-arc",
             "-framework", "Foundation", source, "-o", binary],
            check=True)
        subprocess.run([str(binary)], check=True)


if __name__ == "__main__":
    main()
