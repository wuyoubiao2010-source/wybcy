# Terminus · iOS 27-only release audit

**Snapshot** — `beta-6-changes` at `620b70d`, Cyanide 2.0.8 Beta 6. Paths and line numbers are relative to this Terminus checkout. This is a read-only review of product code, with this report as the only project addition. Cyanide 1.x stays separate and unchanged.

**Recommendation** — Give the app, embedded Controls extension and release feed the same **27.0 minimum**. Preserve the narrower runtime support policy for specific devices and builds on **27.0 through 27.2.1**. Keep one link to [Cyanide 1.x for older systems](https://github.com/kolbicz/Cyanide/releases/latest). The clearest feature cuts are the old per-app Cache Cleaner, System Info’s per-app size list, and the iOS 17-only behavior in Hide Labels and Disable App Library.

| Priority | Decision | Evidence |
| --- | --- | --- |
| 1 | Align installation and distribution | All nine Xcode deployment settings are below 27. The release wrapper sets 16.0. The newest local IPA has two 16.0 minima. Three entries in the Terminus feed advertise 17.0. |
| 2 | Retire unreachable user-facing behavior | Four feature areas above, the older layout help and 23 explicit OS availability sites. Two sites are in optional or vendored code. |
| 3 | Choose what to show in the 27 catalog | 14 blocked setting keys, one additional section and five blocked tool identifiers. Some overlap. These are product decisions and may change in later betas. |
| 4 | Clean up the support story | Old product descriptions, Controls and Shortcuts copy, release automation, issue templates, translations and historical documentation. |

[Build and packages](#1-installation-and-packages) · [Feature cuts](#2-feature-level-removal-candidates) · [API guards](#3-explicit-api-availability-inventory) · [Disabled features](#4-currently-unavailable-on-27) · [Distribution and docs](#5-distribution-documentation-and-resources) · [Verification](#6-release-acceptance-checks) · [Coverage](#7-coverage-and-evidence-index)

## 1. Installation and packages

### Every explicit build minimum

All nine project entries are in [project.pbxproj](Cyanide.xcodeproj/project.pbxproj). The app embeds `CyanideControls.appex` at line 39. Lines 51–95 define synchronized folders and membership exceptions. The app also uses the extension's intent sources. Check both targets even when making a Swift-only cleanup.

| Scope | Debug | Release | VPhone Debug | Disposition |
| --- | --- | --- | --- | --- |
| Project | 26.2 · L476 | 26.2 · L535 | 26.2 · L673 | Use 27.0 as the common baseline. |
| Cyanide | 16.0 · L313 | 16.0 · L381 | 16.0 · L577 | Inherit the baseline or explicitly match it in all three. |
| CyanideControls | 18.0 · L694 | 18.0 · L748 | 18.0 · L721 | Match the app. Changing the project alone leaves six target overrides. |

| Additional source | Finding | Disposition |
| --- | --- | --- |
| [build.sh](build.sh) L12, 19–27 | Example and default export specify 16.0. Release and VPhone use the same override. | Retire the 16.0 example and default. Validate any external override so it cannot lower the release floor. |
| [scripts/build.sh](scripts/build.sh) L72–82, 118–119 | Direct entry defaults to Debug for the normal scheme. A supplied target is passed to the whole Xcode build. | Check both entry points and manual archives against the same baseline. |
| [scripts/release.sh](scripts/release.sh) L441–454 | Release uses the root wrapper and documents 16.0. | Update the release instructions and check the packaged result. |
| [scripts/build.sh](scripts/build.sh) L164–194 and `vphone-assets/vphone_springboard_bridge.dylib` | Optional VPhone helper uses 15.0 twice, lines 175 and 183. Both slices of the tracked helper declare 15.0. | Separate debug decision. Exclude the helper from a release-only tree or align its minimum if VPhone stays. Absent from the inspected 2.0.7 release IPA. |
| [App plist](Cyanide/Info.plist) and [Controls plist](CyanideControls/Info.plist) | Neither source plist declares a separate minimum. | Verify the generated plists and executable metadata. Editing a source plist alone would miss build settings. |

**Toolchain check** — The selected local iPhoneOS SDK reports 26.2. Verify a toolchain that accepts deployment target 27.0 before removing fallbacks. SDK version, Xcode creation metadata and deployment target are different fields. An SDK reference such as `Cyanide/terminus/PROVENANCE.txt` L59 records build history.

### Observed packages

Read both embedded Info.plists in each versioned IPA under `build/`. All seven report `DTSDKName = iphoneos26.2`.

| Local files | App MinimumOSVersion | Controls MinimumOSVersion |
| --- | --- | --- |
| 2.0.4 plain and -beta5 | 16.0 | 18.0 |
| 2.0.5 plain and -beta5-preview2 | 16.0 | 18.0 |
| 2.0.6 plain and -beta5-preview3 | 16.0 | 18.0 |
| 2.0.7 plain, also the target of `Cyanide.ipa` | **16.0** | **16.0** |

The local Release product's app and embedded extension also both show Mach-O `minos 16.0` in `vtool`. The 2.0.7 result is consistent with the wrapper overriding both targets. Its feed entry says 27.0. **No 2.0.8 IPA was present in this checkout at inspection time.** Its feed and project version are visible, its packaged minimum remains unverified. The findings above apply to local artifacts only.

### What changes for people on older systems

[main.m](Cyanide/main.m) L18–23 explicitly explains the 16.0 choice. It lets older sideloads reach an unsupported-device screen. A true 27.0 floor gives up that launch guarantee. Provide the 1.x link before installation. Keep the unsupported-device screen, Share Device Info and normal startup checks at L173 and [SettingsViewController.m](Cyanide/SettingsViewController.m) L3040–3109 for unknown devices, unsupported 27.x releases and future versions. A minimum does not enforce a maximum. Preserve the beta notice and restricted feature set on applicable 27 betas, including the documented build-specific exception in [README](README.md) L13.

## 2. Feature-level removal candidates

Paths below start in `Cyanide/` unless stated otherwise. Treat each row as a boundary for review. A single controller can contain both old and current features.

| Area | Retire from the 27 product | Preserve | Source evidence |
| --- | --- | --- | --- |
| Cache Cleaner | Per-app cache list, filtering, app scan, per-app selection, auto-select, custom target editing, cache-specific onboarding, confirmations and results | **System Cleanup**, crash log scanning, consent, deletion results, empty states and WQ Files referral | [CleanerViewController.m](Cyanide/CleanerViewController.m) L753–771, 805, 905–968, 1255, 1421–1465, 1579, 1642–1652, 1738–1752, 1815–1828, 2141, 2187–2196, 2241–2246, 2327–2344, 2400 |
| File Browser integration | Add/remove Cache Cleaner target actions. `CleanerCustomTargets.h` and `.m` are whole-file candidates once no consumers remain. | Normal file browsing, app containers, App Picker, WQ Files link and user data. Do not erase existing preferences as part of removing the UI. | [FileBrowserViewController.m](Cyanide/FileBrowserViewController.m) L2711–2720, 2975–2976, 3671–3701, 3955. Custom target lookup returns nil on 27. See also `FBAppContainers.m` L305, 487. |
| Tool names | Legacy “Cache Cleaner” title and “crash logs and app caches” description | “System Cleanup” and “Delete crash logs” | `installer/HomeViewController.m` L498–499 and `SettingsViewController.m` L17987 |
| System Info | Apps section, per-app size scan, sorting and retry UI. The scan returns early and the table stops before this section on 27. | Device information, overall storage, battery details and tap-to-read behavior | [SystemInfoViewController.m](Cyanide/SystemInfoViewController.m) L33, 231–286, 424, 474–496, 507, 526, 541, 650, 690–692 |
| Hide Labels | iOS 17-only periodic refresh behavior and associated old status text. Both start and resume checks exclude 18 and later. | Hide icon labels, dock label settings, current layout behavior and preference precedence | `SettingsViewController.m` L818, 955–972, 1142–1155, 1361, 6374–6505, 7625, 11781–11831 |
| Disable App Library | The iOS 17-only special case that always reports the package as uninstalled, plus the claim that it works on 17 and later | The package and current installed-state display | [installer/Package.m](Cyanide/installer/Package.m) L166–169, `installer/PackageCatalog.m` L434, `SettingsViewController.m` L5105 |
| Home Layout Extras | The separate pre-26 help string and obsolete 18/26 comparison. The warning says “iOS 26” even on 27 because its condition is ≥26. | Current layout controls. Retain a rotation warning only if reproduced on 27. | [installer/PackageCatalog.m](Cyanide/installer/PackageCatalog.m) L332, 341–346 and `SettingsViewController.m` L18195–18200 |
| Theming | Pre-26-only page-mode condition if keeping this feature family | SnowBoard Lite also selects the shared mode on 26 and later. Decide whether to ship theming separately. | `SettingsViewController.m` L1399–1412, 7017–7027, 11745–11746 |
| Older product options | Legacy A18/M4 method-selection prompt and tuning descriptions in the Terminus UI. The prompt checks hardware, so it can still appear on 27. | Device support for A18/M4, the 27 beta warning, unrelated settings and existing user choices | `installer/HomeViewController.m` L108–116, 156–205 and `SettingsViewController.m` L16872–16905, 21129–21208. The app describes the former 17–26 product path as inactive at L3047–3049. |
| Smaller copy changes | Watch Ultra warning for systems below 26, SpringBoard Tools pre-27 subtitle, old Control Center/Shortcuts version comparisons | Watch pairing settings, protocol numbers, valid Controls and Shortcuts | `SettingsViewController.m` L18292–18300, `installer/PackageCatalog.m` L471, `LocationServicesShortcut.swift` L6 and `../CyanideControls/SetLocationServicesIntent.swift` L5–6, 17–18 |

**Indirect OS checks** — `file_access_applies()` tests only whether the OS major is at least 27. A search for that call in the principal app controllers found 73 matching lines. They break down into Settings (44), File Browser (9), System Info (8), Cleaner (5), Lara (3), Home (2) and FBAppContainers (2). This explains why searching only for “iOS 17” misses substantial UI. Only the older presentation alternatives qualify automatically. Capability checks, access failures, permission prompts and recovery states can still occur on 27. Preserve the one-time migration at `SettingsViewController.m` L10450–10455 and the 27-specific settings at L17903.

## 3. Explicit API availability inventory

There are **23** literal `@available(iOS …)` and `#available(iOS …)` sites in tracked source. These indicate API introduction versions. After the minimum is enforced, the older alternatives become redundant for this product. Preserve the modern behavior and check the resulting build in both targets.

| OS | File and lines | Count | Disposition |
| --- | --- | ---: | --- |
| 9 | `Cyanide/tweaks/nicebarlite.m` 1230 | 1 | Optional NiceBar digit font. The separate nil-font fallback is independent. |
| 13 | `Cyanide/terminus/third_party/libgrabkernel2/src/utils.m` 26 | 1 | Vendored iPadOS display name. Prefer preserving upstream source unchanged. |
| 14 | `Cyanide/NiceBarSettingsSupport.m` 746 | 1 | Obsolete class-level location authorization fallback. Preserve permission handling if weather remains. |
| 15 | `Cyanide/SettingsViewController.m` 3012, 15895 | 2 | Old window/view tint fallback and conditional section-header padding. |
| 15 | `Cyanide/docs/DocsViewController.m` 264 | 1 | Conditional section-header padding. |
| 17 | `Cyanide/LogViewController.m` 26 | 1 | Older dark sheet trait-collection override. Preserve dark sheet appearance. |
| 17 | `Cyanide/SceneDelegate.m` 499, 583, 587, 684, 689, 706, 710, 721, 734 | 9 | Repeated guards around symbol effects in progress covers. |
| 18 | `Cyanide/ControlReloader.swift` 18 | 1 | Control refresh guard. |
| 18 | `CyanideControls/LocationServicesControl.swift` 19, 28 | 2 | Bundle availability branch and type annotation. |
| 18 | `CyanideControls/PowerControls.swift` 14, 29, 44 | 3 | Respring, Reboot and CarPlay type annotations. |
| 18 | `CyanideControls/SetLocationServicesIntent.swift` 96 | 1 | Shared intent annotation. Preserve the Shortcuts action. |

**Additional dynamic compatibility code** — `Cyanide/SceneDelegate.m` L218–230 invokes the iOS 26+ tab bar minimize behavior dynamically to tolerate an older OS or SDK. Check for a typed API in the selected release SDK. Keep the desired scrolling behavior. Other selector checks may be capability checks and need independent evidence.

## 4. Currently unavailable on 27

[The availability table](Cyanide/ios27_availability.m) L16–109 is the primary product inventory. [PackageCatalog.m](Cyanide/installer/PackageCatalog.m) L50–53, 571–597 uses the reasons for disabled installs and warning banners. Some items also depend on experimental build settings. A blocked item can still have a catalog card or a saved setting. **For a lean release, omit unavailable offers and preserve an explanation for existing users.** Whether to retire the feature permanently depends on the roadmap.

| Group | Full list | Keep separate |
| --- | --- | --- |
| 11 blocked live-setting keys | StatBar, NSBar, NiceBar Lite, Axon Lite, Gravity Lite, Themer / Icon Theme Engine, SnowBoard Lite, LiveWP, Dynamic Stage Lite / StageStrip, QuickLoader, RepoTweaks | Shared display settings, imports, existing themes and saved user data |
| 3 other blocked keys | Powercuff, CarPlay without Siri, SpringBoard Tools applied with tweaks | Unrelated power actions, layout options and settings migrations |
| 1 additional section | Location Simulator | The Location Services on/off Control and Shortcut are separate and expressly retained at L70–74. |
| 5 blocked tool identifiers | Kernel process manager / Force Quit, Hide Home Bar, Lara App Decrypt, Lara Font Overwrite, Lara SpringBoard Tools | Userspace Process Viewer, unrelated Lara tools and other home-screen features. SpringBoard Tools appears twice because it has two entry points. |

**CarPlay is the clearest cross-surface mismatch.** The app rejects the action at `Cyanide/SettingsViewController.m` L4912, yet the bundle still registers it. Reconcile all user-visible entry points together.

- Control registration and button in `CyanideControls/LocationServicesControl.swift` L23 and `PowerControls.swift` L44–55.
- Intent and Shortcut in `CyanideControls/PowerActionIntents.swift` L46–60 and `Cyanide/LocationServicesShortcut.swift` L81–87.
- Existing automation links and progress UI in `Cyanide/SceneDelegate.m` L268–269, 696–725, 749–750, 809–840, 904–905. Old links should give a clear unavailable response.
- Catalog, Settings and docs in `Cyanide/installer/PackageCatalog.m` L231–233, `Cyanide/SettingsViewController.m` L18208 and `README.md` L64, 182–186.

**Keep in scope for 27** — File Browser, App Picker, System Cleanup, System Info, userspace Process Viewer, and the 27-facing options for OTA Updates, Watch Pairing, Supervision, Daemon Manager, Call Recording Sound, MobileGestalt, 3-App Limit, Parallax and AirDrop. Availability varies by device, build and permissions. This inventory does not certify any feature as tested on hardware.

## 5. Distribution, documentation and resources

### Release channels

| Location | Current finding | Recommended 27-only policy |
| --- | --- | --- |
| [source.json](source.json) L3–4, 17–18 | Feed and app descriptions promote both generations. | Describe Terminus and its actual range. Use a separate 1.x referral for older systems. |
| `source.json` L21–56 | 2.0.8, 2.0.7, 2.0.3 and 2.0.2 each declare 27.0. | Keep their historical metadata accurate. Validate every new package against its entry. |
| `source.json` L58–84 | **2.0.1, 2.0.0 and 1.42.0** each declare 17.0. The last links to the separate Cyanide repository. | Omit these three listings from a Terminus-only feed. Preserve historical downloads and 1.x distribution. Do not relabel old binaries as 27-only. |
| [scripts/release.sh](scripts/release.sh) L391, 488–520 | Release notes can emit an iOS 17 fallback bullet. The manifest refresh edits the first version object without explicitly setting or checking its minimum. | Remove the obsolete bullet from future generation. Require the 27.0 minimum and a matching version, build, size and actual asset filename. |
| [UpdateChecker.m](Cyanide/UpdateChecker.m) L9, 65–92 | In-app updates read Terminus GitHub releases independently. Selection uses the highest version found in IPA assets without a minimum-OS field. | Keep the repository's current update channel Terminus-only. Test candidate selection separately from the sideload feed. |
| [scripts/gen-changelog.sh](scripts/gen-changelog.sh) L51, 110 and [scripts/build.sh](scripts/build.sh) L29–62, 214–215 | Five entries by default, from both version and beta tags. The tracked `Cyanide/Changelog.plist` starts at 2.0.7. Build-time generation can replace it. | Verify the actual Beta 6 bundle starts at 2.0.8 and contains only intended Terminus history. Keep old tag fixtures where they exercise ordering or deduplication. |

The manifest uses `com.zeroxjf.ios-cyanide1` for both the current app and its historical listings. Splitting the feed does not establish side-by-side installation. Preserve the existing identifier unless migration, user settings, updates and saved automations have been considered separately.

### Documentation and translations

| Files | Action |
| --- | --- |
| [README](README.md) L3–24, [SUPPORT-MATRIX](SUPPORT-MATRIX.md) and [Beta 6 notes](RELEASE_NOTES_BETA_6.md) L11 | Keep the 27.0–27.2.1 scope and one 1.x referral for 17.0–18.7.1 and 26.0–26.0.1. The README heading says selected iPhones while its table includes iPad Air 5. Match the documented iPad exception. |
| `README.md` L30–46, 63–64, 77–106, 109–140, 163–186, 188–206 | Use System Cleanup consistently. Reconcile disabled items, tool availability, Force Quit, old options and CarPlay with the catalog. Remove 17/18 comparisons from controls documentation. Check the older “other file tools” paragraph against current feature states. |
| `README.md` L220–end | This is explicitly archived material inside a disclosure. It includes the old feature list at L278–280, 17/18 and 26 targets at L403–412, old setup/build advice at L466–489 and script documentation at L515. Keep historical material separate from current instructions. Preserve credits and licensing at L431 and L491 onward. |
| [CONTRIBUTING-offsets.md](CONTRIBUTING-offsets.md) L136, [bug form](.github/ISSUE_TEMPLATE/bug_report.yml) L37, [support replies](.github/ISSUE_COMMENT_TEMPLATES.md) L103–115 | Replace the apparent 17–26 support path, older OS examples and “iOS 17 Parked” reply with a 27.x build example and referral. The device request templates already use 27.x. |
| `RELEASE_NOTES.md`, `RELEASE_NOTES_1.*.md`, `release-notes-v1.5*.md`, `RELEASE_NOTES_2.0.0.md`, `RELEASE_NOTES_2.0.1.md`, `RELEASE_NOTES_BETA_2.md` | Historical records in this checkout. Keep accurate history outside the current support description. Later beta notes can legitimately mention older OS versions in referrals. |
| `Cyanide/Localization-*.plist` | All **15** translation files contain “Cache Cleaner”, “Add to Cache Cleaner?”, “System Cleanup”, CarPlay and A18 text. Retire obsolete strings with their last UI consumers. Retain System Cleanup. No literal iOS 17, 18 or 26 labels were found in these plists. |
| `Cyanide/Info.plist` L32–33, localized `InfoPlist.strings`, `CyanideControls/Localizable.xcstrings`, `source.json` L86–89 | If NiceBar weather is retired, review its location purpose text and the feed privacy declaration against remaining permission requests. Keep required notices and the independent Location Services control. |
| `Cyanide/AppDelegate.m` L235, `DSKeepAlive.m` L187, `CleanerViewController.m` L888, `SettingsViewController.m` L8550, 12534, 13619, `vphone-assets/vphone_springboard_bridge.m` L121 | Historical UI, reliability or API notes. A version in a comment alone gives no evidence the behavior can be removed. |

**Packaging check** — The local 2.0.7 app contains README-terminus, PROVENANCE, NOTICE-Terminus and LICENSE-Terminus-GPL-3.0. Its bundled README.md matches the 519-byte `Cyanide/tweaks/experimental/README.md` byte for byte. Check bundled resources separately from the repository README. Keep attribution, notices and required license material. The standalone `darksword-kexploit-fun/` directory, `tools/`, tests and `cyanide-history.bundle` are outside the two synchronized app folders. Removing repository history would not establish a higher installation minimum.

## 6. Release acceptance checks

These are proposed checks for a future cleanup. This audit did not change or run the product or test suite.

- [ ] Inspect effective settings for both targets across Debug, Release and VPhone Debug. Verify root wrapper, direct script and manual archive results. Ensure a lower environment override cannot produce a release.
- [ ] Inspect the final IPA's app and every embedded extension. Assert `MinimumOSVersion = 27.0` and `minos = 27.0` on each first-party executable slice. Check that the VPhone bridge is absent from the release.
- [ ] Require 27.0 on all active Terminus feed entries, verify asset links and check the packaged changelog. Preserve the older product's channel unchanged.
- [ ] Keep [OS rejection tests](tests/os-version-gate/test_os_version_gate.py) L6–13. Cover 16.0 as well as 17.0, 18.7.1, 26.0.1, 26.9, 27.2.2, 27.3 and 28.0. Test supported and unknown 27.x model/build pairs and beta-specific messaging.
- [ ] Check the System Cleanup empty state, crash logs, delete confirmation, results and WQ Files link. Check System Info storage and battery without an Apps section. Preserve `tests/review-cleaner/test_crash_logs.py` and `test_system_cleanup.py`. Review app-cache-only cases in `tests/review-cleaner/` and `tests/review-cleaner-process/` individually.
- [ ] Check app and extension launch, shortcut registration, existing automation links, permission denial, symbol effects, sheet styling and tab bar behavior. Check that the catalog, queue, search, Settings and Shortcuts agree about disabled actions.
- [ ] Test upgrades from an earlier Terminus beta with saved settings. Preserve stable package identifiers and defaults where present. Check that disabled features do not return via restored settings.
- [ ] Keep layout tests that exercise shared behavior even when descriptions mention iOS 26. Keep changelog history tests in `tests/review-release/`, update selection tests in `tests/update-checker/` and older-version rejection fixtures. A negative case is valuable on a 27-only branch.

## 7. Coverage and evidence index

Inventoried **1,165 tracked files** at the snapshot. Scanned 1,099 text files, including tests, scripts, resources, third-party code and documentation. Classified 66 binary or opaque assets separately. Checked the tracked VPhone library and local package metadata as described above. Untracked planning files, repository history inside the bundle and generated intermediates are outside the source count.

The index counts matching **lines**, including comments, comparisons and rejected inputs. It covers explicit iOS and iPadOS labels from 7 through 26, pre-17/18/26/27 labels, selected OS-major comparisons through 27, deployment settings, minimum-version fields and older-version fixtures. The feature review also followed indirect UI checks, which are excluded from these counts. This is a static inventory. It cannot establish every dynamically selected behavior or prove which code a linker removes.

Low-level exploit, kernel, remote-call and research code is covered at aggregate inventory level only. This report excludes implementation-level removal instructions for those components. Counts include historical observations and shared compatibility code. They do not measure removable code size or runtime cost.

| Area | Tracked files | Files with markers | Matching lines |
| --- | ---: | ---: | ---: |
| .github | 6 | 2 | 5 |
| Cyanide app and resources | 174 | 15 | 67 |
| Cyanide.xcodeproj | 4 | 1 | 9 |
| Cyanide/TaskRop | 12 | 2 | 5 |
| Cyanide/kexploit | 29 | 4 | 57 |
| Cyanide/kpf | 2 | 0 | 0 |
| Cyanide/research | 7 | 3 | 28 |
| Cyanide/terminus | 64 | 4 | 4 |
| Cyanide/tweaks | 104 | 34 | 142 |
| Cyanide/utils | 16 | 5 | 35 |
| CyanideControls | 6 | 4 | 12 |
| Other at root | 10 | 5 | 23 |
| Release notes | 45 | 22 | 42 |
| darksword-kexploit-fun | 1 | 1 | 2 |
| scripts | 11 | 2 | 7 |
| tests | 100 | 5 | 7 |
| tools | 572 | 1 | 1 |
| vphone-assets | 2 | 1 | 1 |
| **Total** | **1,165** | **111** | **447** |

### Additional feature references

These are the files in `Cyanide/tweaks/` with explicit markers. Numbers in parentheses count matching lines. The list records the feature scope, including comments, original platform descriptions and support inherited by newer releases. It gives no basis for removing whole modules.

- `app_decrypt.h` (1), `app_decrypt.m` (1), `app_switcher.m` (5), `axonlite.m` (4), `carplay_siri.h` (1)
- `carplay_siri.m` (2), `daemon_catalog.h` (2), `daemon_catalog.m` (1), `darksword_drag.m` (2), `darksword_layout.h` (1)
- `darksword_layout.m` (25), `darksword_tweaks.m` (20), `experimental/fastlockx_lite.m` (2), `experimental/stagestrip.m` (15), `floatingdock.m` (3)
- `gravitylite.m` (2), `killallapps.m` (2), `lara_tools.m` (1), `location_services.h` (1), `location_services.m` (1)
- `location_sim.m` (1), `locked_previews.h` (1), `locked_previews.m` (2), `nicebarlite.m` (1), `nsbar.m` (1)
- `respring.m` (1), `sb_materials.m` (2), `sbcustomizer.h` (6), `sbcustomizer.m` (19), `statbar.m` (1)
- `supervision.m` (1), `switcher_autoclose.m` (2), `tendies.m` (1), `themer.m` (11)

### App, build, test and document references

Line numbers at `620b70d`. The tables above also identify cases with no literal version number, such as the old per-app cache menus.

| File | Lines |
| --- | --- |
| `.github/ISSUE_COMMENT_TEMPLATES.md` | 103, 105, 108, 115 |
| `.github/ISSUE_TEMPLATE/bug_report.yml` | 37 |
| `CONTRIBUTING-offsets.md` | 136 |
| `Cyanide.xcodeproj/project.pbxproj` | 313, 381, 476, 535, 577, 673, 694, 721, 748 |
| `Cyanide/AppDelegate.m` | 235 |
| `Cyanide/CleanerViewController.m` | 888 |
| `Cyanide/ControlReloader.swift` | 18 |
| `Cyanide/DSKeepAlive.m` | 187 |
| `Cyanide/LocationServicesShortcut.swift` | 6 |
| `Cyanide/LogViewController.m` | 26 |
| `Cyanide/NiceBarSettingsSupport.m` | 746 |
| `Cyanide/SceneDelegate.m` | 218, 499, 583, 587, 684, 689, 706, 710, 721, 734 |
| `Cyanide/SettingsViewController.h` | 79 |
| `Cyanide/SettingsViewController.m` | 818, 955, 957, 1142, 1143, 1361, 1399, 1412, 3012, 3048, 5105, 6379, 6380, 6389, 6479, 7018, 7020, 7021, 7625, 8550, 10253, 10452, 11745, 11746, 11781, 11785, 11790, 11791, 11821, 11823, 11831, 12534, 13619, 15895, 18196, 18299 |
| `Cyanide/docs/DocsViewController.m` | 264 |
| `Cyanide/installer/Package.m` | 167 |
| `Cyanide/installer/PackageCatalog.m` | 233, 332, 342, 344, 379, 419, 434, 471 |
| `Cyanide/ios27_availability.m` | 21 |
| `Cyanide/main.m` | 20, 21 |
| `CyanideControls/LocationServicesControl.swift` | 19, 28 |
| `CyanideControls/PowerActionIntents.swift` | 46 |
| `CyanideControls/PowerControls.swift` | 5, 14, 29, 44 |
| `CyanideControls/SetLocationServicesIntent.swift` | 5, 6, 17, 18, 96 |
| `FILE-BASED-TWEAKS-PLAN.md` | 11, 46 |
| `README.md` | 14, 22, 63, 64, 175, 177, 178, 182, 280, 407, 408, 412, 458 |
| `RELEASE_NOTES.md` | 12, 87, 88, 133, 196, 217, 236, 242, 309, 328, 342, 351 |
| `RELEASE_NOTES_1.10.0.md` | 26 |
| `RELEASE_NOTES_1.13.0.md` | 15 |
| `RELEASE_NOTES_1.15.0.md` | 14 |
| `RELEASE_NOTES_1.17.0.md` | 11, 15, 16 |
| `RELEASE_NOTES_1.19.0.md` | 7, 18 |
| `RELEASE_NOTES_1.30.0.md` | 11, 25 |
| `RELEASE_NOTES_1.40.0.md` | 17 |
| `RELEASE_NOTES_1.7.0.md` | 16 |
| `RELEASE_NOTES_1.7.2.md` | 22 |
| `RELEASE_NOTES_1.8.0.md` | 13, 14 |
| `RELEASE_NOTES_2.0.0.md` | 3, 11 |
| `RELEASE_NOTES_2.0.1.md` | 14 |
| `RELEASE_NOTES_BETA_2.md` | 67 |
| `RELEASE_NOTES_BETA_3.md` | 11 |
| `RELEASE_NOTES_BETA_4.md` | 11 |
| `RELEASE_NOTES_BETA_5.md` | 11 |
| `RELEASE_NOTES_BETA_6.md` | 11 |
| `build.sh` | 12, 27 |
| `release-notes-v1.5.3.md` | 5, 6, 9 |
| `release-notes-v1.5.4.md` | 9 |
| `release-notes-v1.5.5.md` | 18, 20 |
| `release-notes-v1.5.md` | 44 |
| `scripts/build.sh` | 10, 118, 119, 175, 183 |
| `scripts/release.sh` | 391, 445 |
| `source.json` | 4, 18, 65, 74, 83 |
| `tests/ios27-file-access/test_file_access.py` | 85 |
| `tests/ios27-self-proc/test_self_proc.py` | 163 |
| `tests/os-version-gate/test_os_version_gate.py` | 10, 11, 43 |
| `tests/review-layout-respring/test_layout_geometry.py` | 2 |
| `tests/review-layout-respring/test_layout_restore.py` | 12 |
| `vphone-assets/vphone_springboard_bridge.m` | 121 |

### False positives to keep out of the deletion list

- iPhone 17/18, machine IDs such as `iPhone17,2`, A13 “Legacy”, A18 and older iPad model numbers describe hardware. The 27 support matrix includes older devices.
- `Themes-iOS6.plist`, the iOS 6 theme picker in `installer/PackageDetailViewController.m` L657–658 and `PackageQueue.m` L47 describe visual styling. Their status follows the theming decision.
- “Since iOS 18” on Locked App Previews and the FastLockX Lite origin story in `installer/PackageCatalog.m` L379 and L419 explain feature history. Keep or revise descriptions based on 27 availability.
- Package identifiers beginning with `com.darksword.`, historic preference keys, Watch pairing generations and names containing “legacy” can serve current users. Verify usage before changing them.
- Icon dimensions in `tests/icon-size/`, release version 1.17.0, screen sizes, asset names and SDK provenance are unrelated to the deployment floor.
