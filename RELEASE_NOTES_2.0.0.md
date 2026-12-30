> **Supported:** iPhone / iPad on iOS/iPadOS `17.0 – 18.7.1` or `26.0 – 26.0.1` (DarkSword), plus selected iOS 27 builds through the Terminus ANE primitive.
> **iOS 27:** iPhone 11 / 11 Pro / SE (2nd generation) on `27.2.1` (`24B156`), and iPhone 17 Pro Max (`iPhone18,2`) on `27.0.1` (`24A446`) — candidate, awaiting on-device validation.
> **Not supported:** iOS 16.x and earlier, `18.7.2 – 25.x`, `26.1+` on the DarkSword path; any iOS 27 device/build without an exact Terminus profile. [Details](https://github.com/kolbicz/Cyanide-terminus#supported-devices)

# Cyanide 2.0.0

Cyanide 2.0 brings up the Terminus ANE kernel read/write primitive for selected iOS 27 devices.

## New

- **iOS 27 support (Terminus):** Cyanide now runs the vendored [Terminus](https://github.com/Revealer-team/Terminus) ANE primitive on exact machine/build profiles. It resolves KASLR from the exact kernelcache, brings up the ANE/socket carrier, and opens the acknowledged bulk read session for the non-socket targets. The old DarkSword path is still used on iOS 17–18.7.1 and 26.0–26.0.1.
- **iPhone 11 Pro on iOS 27.2.1:** the `iPhone12,3` / `24B156` profile. The Terminus primitive itself was already runtime-validated; Cyanide's integration now reads the kernel header and exposes kernel access on the device.
- **iPhone 17 Pro Max on iOS 27.0.1 (candidate):** the `iPhone18,2` / `24A446` profile was derived from the exact kernelcache and the device's native H18 models. It is a candidate and has not yet been run on hardware.
- **RemoteCall on iOS 27:** the thread layout, disable-user-JOP state conversion and the cross-task `TH_IN_MACH_EXCEPTION` clear were ported from the Terminus RemoteCall example. Cyanide now anchors its own process through the profile's `allproc` list instead of the old socket PCB.
- **Version 2.0:** the iOS 27 primitive is the first new exploit backend since DarkSword, so this build is Cyanide 2.0.

## Notes

- Terminus is tied to exact profiles. On iOS 27 a mismatched machine/build fails before any kernel write instead of guessing addresses.
- The first iOS 27 run needs network access to fetch the exact kernelcache from Apple's firmware CDN. Later runs reuse the cached image and slide.
- Terminus does not persist across app launches. Cyanide re-runs the primitive on each launch on iOS 27; the old launchd-anchored socket recovery is disabled.
- The iPhone 17 Pro Max profile is intentionally marked candidate until an on-device proof records a clean `krw_init`, header read, read/write/restore and deinit.
