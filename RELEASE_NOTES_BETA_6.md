# Cyanide Terminus — Beta 6

> ⚠️ **Still an early beta.** On iOS 27, a tweak run can crash or restart your device. Most tweaks last until the next respring or reboot, but tools that change files or settings, such as Block Updates and Lock Screen Duration, stay on until you undo them. Back up anything important first.

Beta 6 brings tweaks to the iPhone 16 family and the iPhone 15 Pro Max on iOS 27.2.1, and to a first iPad, the iPad Air 5. iPad Dock works on iOS 27, the iPad gets its own landscape grid, and an Experimental mode lets you try devices nobody has confirmed yet.

The app shows this beta as version 2.0.8. Beta 5 was 2.0.7.

**Before you update:** close Cyanide, restart your device, then install Beta 6 over Beta 5. Install it normally, not in LiveContainer.

**On iOS 17.0 – 18.7.1 or 26.0 – 26.0.1?** Use [Cyanide 1.x](https://github.com/kolbicz/Cyanide/releases/latest) instead. Beta 6 only runs on iOS 27.0 to 27.2.1.

**Don't update to iOS 27.3.** Apple closed the hole there, so Cyanide can't work on it, and it now refuses to start on any version outside 27.0 to 27.2.1.

## New devices

- **iPhone 16 family on 27.2 and 27.2.1:** Cyanide now uses a write method that works there. Testers confirmed the iPhone 16, 16 Pro and 16 Pro Max on 27.2.1. It also needs less memory while it gets kernel access, which could make Cyanide close on the iPhone 16.
- **iPhone 15 Pro Max on 27.2 and 27.2.1:** Cyanide can reach the Home Screen again. It now finds the value it needs on the phone itself. This should also help the iPhone 15 Pro and iPhone 14 on 27.2.1, which aren't confirmed yet.
- **iPad Air 5 (M1, Wi-Fi + Cellular, `iPad13,17`)** on iPadOS 27.0 and 27.0.1. Other iPads don't work yet.
- **iPhone 11 on 27.2 (`24B120`)**, the build that phones get when they update over the air.
- **iPhone 16 Pro Max on 27.2 beta 2 (`24B5089g`)**, including tweaks.
- **Other iPhone betas of iOS 27.0 to 27.2:** kernel access and tools that change files, such as File Browser and System Cleanup. Tweaks stay off. Not confirmed yet.

## Experimental mode

Some devices have everything Cyanide needs, but nobody has confirmed them. They can now try it. Tap **Run**, then choose **Enable Experimental**. You can turn it off again in System Info.

**A run may fail or restart your iPhone.** Please send us the log either way.

| iPhone | iOS | What you can try |
| --- | --- | --- |
| iPhone 12 mini, 12 Pro Max | 27.0.1, 27.2, 27.2.1 | Tweaks |
| iPhone 12, 12 Pro | 27.2, 27.2.1 | Tweaks |
| iPhone 12 models | 27.0 (`24A435`, `24A437`) | Kernel access only |
| iPhone 18 Pro, 18 Pro Max | 27.0 (`24A435`) | Kernel access only |

## New and changed

- **iPad Dock** works on iOS 27, tested on an iPhone 17 Pro Max with 27.0.1. It is for iPhone only, since iPads already have this Dock.
- **Landscape grid on iPad:** SBCustomizer can use its own number of columns and rows in landscape. Choose at least as many places as in portrait. Otherwise the last icons on a full page only appear in portrait.
- **One-Time Changes** is a new section in Settings. It holds the tweaks that save a change once, such as Automation Banners, Lock Screen Duration and OTA Updates.
- **FastLockX Lite and JIT Enabler** can be used on iOS 27 again. Neither has been confirmed there yet, so try them one at a time.
- **System Cleanup** selects crash logs for you.
- **System Info** shows whether your device is supported.
- **Not Supported** now shows your Cyanide version and tells you when iOS 27.3 is the reason.

## Fixed

**Home Screen and Lock Screen**

- **Empty pages:** a larger grid no longer leaves empty pages at the end.
- **SBCustomizer on iPad** no longer reports that the Home Screen layout did not apply. The Dock settings are for iPhone only and are hidden on iPad.
- **Double-Tap to Lock** works on the whole Lock Screen on iPad, including the corners.
- **Drag Coefficient** now finds the right place in the Home Screen process on the iPhone 18 models.

**Runs and queue**

- **Undoing a tweak:** if Cyanide couldn't reach the Home Screen, it forgot the change. It now keeps it, so you can try again.
- **Queue:** the list stays correct when a run ends or your sources refresh while it is open. An old timer can no longer unlock the queue in the middle of a later run.
- **Finding apps and processes** no longer relies only on recorded addresses. This should fix file access, including Daemon Manager, on the iPhone 13 models with 27.0.1.
- **Kernelcache download** could crash Cyanide when the download list had an unexpected format.

**File Browser and Plist Editor**

- **File, folder and app names** are no longer translated when they match a word in Cyanide's own menus.
- **Copy and move** stop if the file was replaced after you selected it, so you don't paste the wrong one.
- **Subfolder search** tells you when it is incomplete, for example because it couldn't read a folder. It also searches again when the folder reloads.
- **Plist Editor** no longer changes numbers that are too large for it. It tells you the allowed range instead.

**Other**

- **Call Recording Sound** could fail because the original sound files are locked.
- **What's New** lists the beta versions again.
- **Logs:** Share Log also works for tools you use without a tweak run, and the log screens look right in Light Mode.

## Supported devices

Both the model and the exact iOS build must match. The [support matrix](https://github.com/kolbicz/Cyanide-terminus/blob/main/SUPPORT-MATRIX.md) lists every device and build.

**Tweaks confirmed with Beta 5 or a Beta 6 test build**

| Device | iOS |
| --- | --- |
| iPhone 11 Pro | 27.2.1 (`24B156`) |
| iPhone 12, 12 Pro | 27.0.1 (`24A446`) |
| iPhone 13 | 27.0 (`24A435`, `24A437`) |
| iPhone 14 | 27.0.1 (`24A446`) |
| iPhone 15 Pro Max | 27.2 (`24B119`), 27.2.1 (`24B156`) |
| iPhone 16, 16 Pro, 16 Pro Max | 27.2.1 (`24B156`) |
| iPhone 17 | 27.0 (`24A437`) |
| iPhone 17 Pro | 27.0 (`24A437`), 27.2.1 (`24B156`) |
| iPhone 17 Pro Max | 27.0 (`24A437`), 27.0.1 (`24A446`) |
| iPhone Air | 27.0.1 (`24A446`) |
| iPhone 18 Pro | 27.0.1 (`24A446`), 27.2.1 (`24B156`) |
| iPhone 18 Pro Max | 27.2 (`24B119`), 27.2.1 (`24B156`) |
| iPad Air 5 (`iPad13,17`) | 27.0 (`24A437`), 27.0.1 (`24A446`) |

The developer tested the iPhone 11 Pro, the iPhone 17 Pro Max and the iPad with 27.0.1. The rest comes from testers. Thank you!

**Not supported:** all other iPads, the iPhone 11 models on `24A435`, and iOS 27.3 or later, including its betas.

## Known problems

- **One run per launch:** to apply more tweaks, close Cyanide and open it again. Tools that connect to the Home Screen count as a run too.
- **Don't close Cyanide during a run or respring.** In LiveContainer, closing it can restart your iPhone even after a run ([#142](https://github.com/kolbicz/Cyanide-terminus/issues/142)).
- **iPhone 11 on 27.0.1:** runs stop before getting kernel access ([#53](https://github.com/kolbicz/Cyanide-terminus/issues/53), [#184](https://github.com/kolbicz/Cyanide-terminus/issues/184)). The other iPhone 11 models may have the same problem on 27.0 and 27.0.1.
- **iPhone 12 Pro Max:** kernel access failed with Beta 3 ([#88](https://github.com/kolbicz/Cyanide-terminus/issues/88)). Nobody has tried it with the new core yet.
- **iPhone 14 on 27.2.1:** App Switcher Grid leaves the App Switcher empty ([#123](https://github.com/kolbicz/Cyanide-terminus/issues/123)).
- **iPhone 15 Pro on 27.0.1:** one tester's iPhone restarted twice while Cyanide was getting kernel access ([#40](https://github.com/kolbicz/Cyanide-terminus/issues/40)).
- **iPhone 16 models on 27.2.1:** Passcode Style doesn't work on the iPhone 16 ([#156](https://github.com/kolbicz/Cyanide-terminus/pull/156)). One iPhone 16 Pro Max had a respring after a successful run ([#101](https://github.com/kolbicz/Cyanide-terminus/issues/101)).
- **3-App Limit:** Remove Limit Marks can fail for apps other than Cyanide, reported on the iPhone 16 Pro, 17 Pro and 17 Pro Max with 27.0.1 ([#142](https://github.com/kolbicz/Cyanide-terminus/issues/142), [#220](https://github.com/kolbicz/Cyanide-terminus/issues/220)).
- **Zero Backlight Fade** only speeds up the animation when you lock the device, so the effect is easy to miss.
- **Icons can move after a restart** if you use a larger Home Screen grid or Dock.

Apart from FastLockX Lite, the live tweaks that were turned off on iOS 27 are still turned off.

## Help us confirm your device

Start with one simple tweak, such as Disable App Library, and tell us whether it applied. Reports from the iPhone 12 family, iPhone 15 Pro and iPhone 11 help most. Open an [issue](https://github.com/kolbicz/Cyanide-terminus/issues/new/choose) with your model, build and newest Cyanide log, plus the panic log if it restarted. Check the log for personal details before you post it.

## Credits

Thank you to everyone who sent code or values for this beta:

- [dr1408](https://github.com/dr1408): the write method and memory limits for the iPhone 16
- [Jmoati](https://github.com/Jmoati), [RyoKamui](https://github.com/RyoKamui) and [immanuel-lam](https://github.com/immanuel-lam): the Home Screen connection on the iPhone 15 Pro models and iPhone 14
- [trouplei](https://github.com/trouplei): the iPhone 16 Pro Max on 27.2 beta 2
- [SamZong233](https://github.com/SamZong233): Call Recording Sound, Drag Coefficient, undo and the log screens
- [RahilBhavan](https://github.com/RahilBhavan): privacy details in the source and issue forms, and the Czech language check
- [KirillxC](https://github.com/KirillxC) and [Chromitsune](https://github.com/Chromitsune): kernel values for the iPhone 13 and iPhone 17
- [ninondev](https://github.com/ninondev): the iPhone 11 on `24B120`
- [Ping-2o](https://github.com/Ping-2o): many of the device profiles, from [ios-offsets-db](https://github.com/Ping-2o/ios-offsets-db) (MIT)

The kernel access comes from [Terminus](https://github.com/Revealer-team/Terminus) by the Revealer team. Everyone else is credited in the [Beta 5](https://github.com/kolbicz/Cyanide-terminus/releases/tag/beta-5) and [Beta 4](https://github.com/kolbicz/Cyanide-terminus/releases/tag/beta-4) notes. Cyanide's Terminus code is under GPL-3.0 and the rest is under AGPL-3.0. You can read both licenses in the app under Settings → About → Licenses.
