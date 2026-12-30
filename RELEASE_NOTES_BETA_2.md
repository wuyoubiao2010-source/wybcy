# Cyanide Terminus — Beta 2

> ⚠️ **Still an early beta.** On iOS 27, a tweak run can crash or restart your iPhone. Tweaks last until the next respring or reboot. Back up anything important first.

Beta 2 makes long tweak runs safer on iOS 27, fixes Double-Tap to Lock and other Home Screen problems, and opens Cyanide to more iPhones. It also turns off the features that can't work on iOS 27 yet.

The app shows this beta as version 2.0.1. Beta 1 was 2.0.0.

**Before you update:** restart your iPhone, then install Beta 2 over Beta 1.

## Supported iPhones on iOS 27

Both the model and the exact iOS build must match. You can find your build in Settings → General → About by tapping iOS Version.

**Tweaks confirmed**

| iPhone | iOS |
| --- | --- |
| iPhone 17 Pro Max | 27.0.1 (`24A446`) |

**Tweaks enabled, but not confirmed with this build**

| iPhone | iOS |
| --- | --- |
| iPhone 18 Pro, 18 Pro Max | 27.0.1 (`24A446`) |
| iPhone 17 Pro, 17 | 27.0.1 (`24A446`), 27.2.1 (`24B156`) |
| iPhone 17 Pro Max | 27.2.1 (`24B156`) |
| iPhone Air | 27.2.1 (`24B156`) |
| iPhone 16 Pro, 16 Pro Max, 16e | 27.0.1 (`24A446`) |
| iPhone 15 Pro, 15 Pro Max | 27.0.1 (`24A446`) |
| iPhone 13 Pro | 27.0.1 (`24A446`) |
| iPhone Duo | 27.1 (`24A94425`, `24A94232`), 27.2.1 (`24B91034`) |

On the iPhone 16 Pro, the contributor who added it got a tweak working in their own build.

**Tweaks don't work yet, or no full run is confirmed**

Cyanide gets kernel access on these. Only the iPhone 11 Pro can start a tweak run, and we haven't confirmed one that finished.

| iPhone | iOS |
| --- | --- |
| iPhone 16 Pro Max | 27.2.1 (`24B156`) |
| iPhone 14 Pro | 27.2 (`24B119`), 27.2.1 (`24B156`) |
| iPhone 11, 11 Pro | 27.2.1 (`24B156`) |
| iPhone SE (2nd generation) | 27.0.1 (`24A446`), 27.2.1 (`24B156`) |

**Removed for now:** the iPhone 14 Pro Max. Beta 1 accepted it, but its memory layout isn't known yet, so running tweaks could crash it.

## Fixed

- **Restarts during long runs:** Cyanide could keep the Home Screen process (SpringBoard) busy for so long that iOS restarted it, and sometimes the whole iPhone. It now pauses for 4 seconds after every 20 seconds of work. On the iPhone 13 Pro, which can't pause this way, a run stops at 45 seconds instead.
- **If SpringBoard restarts during a run,** Cyanide now stops and tells you, instead of carrying on.
- **Double-Tap to Lock** works on every Home Screen page again, not just on the Lock Screen. If a page can't be set up, the run ends with a warning.
- **Memory faults in SpringBoard:** Cyanide read past the end of some short texts, which newer iPhones report as a memory error.
- **Home Screen icons** are prepared at their new size after a resize, so they should no longer be drawn only as you swipe to a page.
- **Icon size and padding** now also apply to new apps and new pages, until the next respring.
- **The Home Screen grid** now also applies to new pages. Pages with widgets keep the standard grid for now, because changing them could crash SpringBoard.
- **iPhone 15 Pro Max, 18 Pro and Duo** used another iPhone's memory layout, which could crash them. Each now uses its own.
- **iPhone 15 Pro Max:** changed how Cyanide finds SpringBoard, to address "process SpringBoard was absent from allproc" ([#3](https://github.com/kolbicz/Cyanide-terminus/issues/3)).
- **Crashes on iPhone 17 and newer:** changed how protected kernel memory is read, to address the kernel panics reported in [#1](https://github.com/kolbicz/Cyanide-terminus/issues/1). Please report any you still see.
- **Stalled tweak runs** now give up sooner, to stop before iOS restarts the iPhone.

The pauses, Double-Tap to Lock and the memory fix ran cleanly on an iPhone 17 Pro Max with iOS 27.0.1. They haven't been tried on other iPhones, and the stop after a SpringBoard restart hasn't been triggered on a phone yet.

## Turned off on iOS 27 for now

These stay visible but are disabled, and Cyanide shows the reason. Nothing changes on iOS 17, 18 and 26.

- **Live tweaks:** StatBar, NSBar, NiceBar Lite, Axon Lite, App Switcher Grid, Gravity Lite, SnowBoard Lite, LiveWP, Dynamic Stage Lite, FastLockX Lite, QuickLoader and RepoTweaks
- **Tools that need file access:** File Browser, Cache Cleaner, MobileGestalt, Tendies Wallpapers, Call Recording Sound, Hide Home Bar, Passcode Style, OTA Updates, Supervision, Watch Pairing Override, Font Overwrite, Wallet Card Art, App Decrypt, JIT Enabler and 3-App Limit
- **Tools that need other system processes:** Process Viewer, Daemon Manager, System Info, Location Simulator, Powercuff and CarPlay without Siri
- **Not adapted to iOS 27:** Reboot, iPad Dock and SpringBoard Tools

## New for testers

- **Share Device Info:** if your iPhone isn't supported, the Not Supported screen now shows your model and build, and lets you share them.
- **Terminus Offset Probe:** creates a report that helps add or check a device. It can still restart an iPhone whose support is unconfirmed, but it saves a partial report first.

## Help us confirm your iPhone

If your iPhone is in the "not confirmed" table, tell us whether tweaks applied. Open an [issue](https://github.com/kolbicz/Cyanide-terminus/issues/new/choose) with your model, build and Cyanide log, plus the panic log if it restarted. To get a new iPhone or build added, use the device profile request form there.

## Credits

iOS 27 support is built on [Terminus](https://github.com/Revealer-team/Terminus) by the Revealer team. See the [Terminus credits](https://github.com/Revealer-team/Terminus#credits) for the full list. Cyanide's Terminus code is under GPL-3.0 and the rest is under AGPL-3.0. You can read both licenses in the app under Settings → About → Licenses.

Device support in this beta comes from:

- **iPhone 18 Pro Max:** 0xS4D
- **iPhone 17 Pro:** hypercleric (27.0.1), KieranK07 (27.2.1)
- **iPhone 17 Pro Max (27.2.1):** elixss
- **iPhone 17:** Blue7366 (27.0.1), Dolos311 (27.2.1)
- **iPhone Air:** WhiteCat2333
- **iPhone 16 Pro:** Danoninko
- **iPhone 16 Pro Max:** C4rl0sG
- **iPhone 16e:** amania-Jailbreak
- **iPhone 15 Pro:** ethanmoyal
- **iPhone 14 Pro:** WizSoloMaster
- **iPhone 13 Pro:** WuChen33417, based on work by H4CNPE
- **iPhone Duo (27.2.1):** TheAndersMadsen

## Source code

This build was made from commit `6f66810` (tag `beta-2`).
