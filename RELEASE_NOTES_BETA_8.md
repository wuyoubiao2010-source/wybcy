# Cyanide Terminus — Beta 8

> ⚠️ **Still an early beta.** On iOS 27, a tweak run can crash or restart your device. Most tweaks last until the next respring or reboot, but tools that change files or settings, such as Block Updates, Supervision and MobileGestalt, stay on until you undo them. Back up anything important first.

Beta 8 should stop the restarts and the heat that live tweaks caused in Beta 7. It adds Cylinder's page effects, makes SnowBoard Lite faster, brings a new Log, Home and queue, and has a complete Simplified Chinese translation.

The app shows this beta as version 2.0.10. Beta 7 was 2.0.9.

**Using live tweaks on Beta 7?** Please update. Beta 7 can restart your device while a live tweak runs in the background.

**Before you update:** turn off live tweaks, close Cyanide, restart your device, then install Beta 8 over Beta 7. Install it normally, not in LiveContainer.

**On iOS 17.0 – 18.7.1 or 26.0 – 26.0.1?** Use [Cyanide 1.x](https://github.com/kolbicz/Cyanide/releases/latest) instead. Don't install Beta 8 there: it replaces Cyanide 1.x and only shows you where to get it.

**Don't update to iOS 27.3.** Apple closed the hole there. Cyanide only runs on iOS 27.0 to 27.2.1.

## New

- **Cylinder:** 3D effects while you swipe between Home Screen pages. It has all 62 original effects and nine more, with search and live previews, and you can combine them. It keeps working after you close Cyanide, until the next respring. Confirmed on the iPhone 17 Pro Max and 18 Pro Max with 27.0.1.
- **Simplified Chinese:** the whole app is now translated, not just parts of it.
- **iPhone Duo:** Cyanide should now fill the whole inner screen, and Hide Dock Background should work on both screens ([#180](https://github.com/kolbicz/Cyanide-terminus/issues/180)). Not confirmed with this build yet.

## Changed

- **Log:** stays where you scrolled, shows warnings and errors in color, and has a share button.
- **Queue:** opens as a sheet from the bar above the tabs, and the run continues in the same sheet. You can hide it and open it again.
- **Home:** Get Started is above the tools and can be hidden. What's New opens by itself the first time you start a new version.
- **Lock Screen Duration** is now called **Lock Screen Timeout**. It does the same as before, and your saved value stays.
- **Call Recording Sound** now makes silent files that match your device's own sounds and checks them after writing. Restoring no longer overwrites a newer sound from an iOS update.
- **MobileGestalt:** the region setting only changes a value that already exists, so iOS shouldn't rebuild its cache because of it.

## Fixed

- **Restarts and heat with live tweaks:** Cyanide used a full CPU core while it waited in the background. iOS then stopped it, and the device restarted ([#204](https://github.com/kolbicz/Cyanide-terminus/issues/204), [#277](https://github.com/kolbicz/Cyanide-terminus/issues/277), [#278](https://github.com/kolbicz/Cyanide-terminus/issues/278), [#280](https://github.com/kolbicz/Cyanide-terminus/issues/280)). It now sleeps between steps. Not confirmed on a device yet.
- **Live tweaks that stopped after 45 seconds:** a short delay on the Home Screen no longer ends the connection. If it does end, live tweaks stop and the log tells you.
- **SnowBoard Lite** checks only the page you see and the Dock, so it should no longer slow down or freeze the Home Screen ([#88](https://github.com/kolbicz/Cyanide-terminus/issues/88), [#269](https://github.com/kolbicz/Cyanide-terminus/issues/269)). Turning it off brings the original icons back. Not confirmed on a device yet.
- **SnowBoard Lite:** the themed Clock and Calendar icons sit in the right place ([#244](https://github.com/kolbicz/Cyanide-terminus/issues/244)).
- **FastLockX Lite** should now unlock by itself after Face ID on iOS 27 ([#238](https://github.com/kolbicz/Cyanide-terminus/issues/238)).
- **Passcode Style** writes its pictures directly into the existing files, which iOS 27 allows. Confirmed by its contributor.
- **Carrier Alias** now also renames carriers whose name ends with a line break, such as Mobile Vikings ([#289](https://github.com/kolbicz/Cyanide-terminus/issues/289)). Not confirmed on a device yet.
- **QuickLoader and repo tweaks:** scripts that run once no longer keep Cyanide busy in the background.

## Supported devices

Both the model and the exact iOS build must match. The [support matrix](https://github.com/kolbicz/Cyanide-terminus/blob/main/SUPPORT-MATRIX.md) lists every device and build.

**Now supported:** iPhone 12 mini and iPhone 12 Pro Max on 27.0.1. They no longer need Experimental mode there.

**New in Experimental mode**, not run on any of these iPads yet:

| Device | iOS |
| --- | --- |
| iPad Air 5 Wi-Fi (`iPad13,16`) | 27.0 (`24A437`), 27.0.1 (`24A446`) |
| iPad Pro 12.9-inch, 6th generation (`iPad14,5`) | 27.0.1 (`24A446`) |
| iPad mini, A17 Pro (`iPad16,1`) | 27.2.1 (`24B156`) |
| iPad Pro 11-inch, M5 (`iPad17,1`) | 27.2.1 (`24B156`) |

**Tweaks confirmed with Beta 5, 6 or 7**

| Device | iOS |
| --- | --- |
| iPhone 11 Pro | 27.2.1 (`24B156`) |
| iPhone 12, 12 mini, 12 Pro, 12 Pro Max | 27.0.1 (`24A446`) |
| iPhone 13 | 27.0 (`24A435`, `24A437`) |
| iPhone 13 Pro Max | 27.0.1 (`24A446`) |
| iPhone 14 | 27.0.1 (`24A446`) |
| iPhone 15 Pro | 27.2.1 (`24B156`) |
| iPhone 15 Pro Max | 27.0.1 (`24A446`), 27.2 (`24B119`), 27.2.1 (`24B156`) |
| iPhone 16, 16 Pro | 27.2.1 (`24B156`) |
| iPhone 16 Pro Max | 27.0.1 (`24A446`), 27.2.1 (`24B156`) |
| iPhone 17 | 27.0 (`24A437`) |
| iPhone 17 Pro | 27.0 (`24A437`), 27.2.1 (`24B156`) |
| iPhone 17 Pro Max | 27.0 (`24A437`), 27.0.1 (`24A446`) |
| iPhone Air | 27.0 (`24A437`), 27.0.1 (`24A446`) |
| iPhone 18 Pro | 27.0.1 (`24A446`), 27.2.1 (`24B156`) |
| iPhone 18 Pro Max | 27.0.1 (`24A446`), 27.2 (`24B119`), 27.2.1 (`24B156`) |
| iPad Air 5 (`iPad13,17`) | 27.0 (`24A437`), 27.0.1 (`24A446`) |

**Only kernel access and file tools:** iPhone 12 Pro on 27.0 (`24A437`, Experimental mode), and the iOS 27 betas Cyanide knows. Tweaks stay off there.

**Not supported:** all other iPads, the iPhone 11 models on `24A435`, and iOS 27.3 or later, including its betas.

## Known problems

- **One run per launch:** to apply more tweaks, close Cyanide and open it again. Tools that connect to the Home Screen count as a run too.
- **Live tweaks need Cyanide open in the background** and use more battery. Start with a single one, and **turn them off before you close Cyanide.** Otherwise the Home Screen can freeze until iOS restarts it. They are off on the iPhone 11 models, on iOS betas and on the iPhone 13 Pro with 27.0.1.
- **Don't close Cyanide during a run or respring.** In LiveContainer, closing it can restart your iPhone even after a run ([#142](https://github.com/kolbicz/Cyanide-terminus/issues/142)).
- **LiveWP** may not continue after the screen was off when other live tweaks run too.
- **iOS 27.0 betas:** some builds stop before getting kernel access, reported on `24A5370h`, `24A5380h` and `24A5390f` ([#133](https://github.com/kolbicz/Cyanide-terminus/issues/133), [#179](https://github.com/kolbicz/Cyanide-terminus/issues/179), [#212](https://github.com/kolbicz/Cyanide-terminus/issues/212), [#229](https://github.com/kolbicz/Cyanide-terminus/issues/229)).
- **iPhone 11 on 27.0.1:** runs stop before getting kernel access ([#53](https://github.com/kolbicz/Cyanide-terminus/issues/53), [#184](https://github.com/kolbicz/Cyanide-terminus/issues/184)). The other iPhone 11 models may have the same problem on 27.0 and 27.0.1.
- **iPhone 14 on 27.2.1:** App Switcher Grid leaves the App Switcher empty ([#123](https://github.com/kolbicz/Cyanide-terminus/issues/123)).
- **Powercuff:** apply it on its own. An earlier version hung on an iPhone 16 Pro. If that happens, restart the iPhone.
- **Drag Coefficient:** after you change the value, deactivate and activate the tweak, then run it again.
- **Icons can move after a restart** if you use a larger Home Screen grid or Dock.

## Help us confirm this beta

Live tweaks matter most. Leave one on for at least 10 minutes with Cyanide in the background, and tell us which one, whether the device got warm and whether it restarted. Reports from the iPads in Experimental mode, the iPhone Duo and SnowBoard Lite on the iPhone 12 models help a lot too. Open an [issue](https://github.com/kolbicz/Cyanide-terminus/issues/new/choose) with your model, build and newest Cyanide log, plus the panic log if it restarted. Check the log for personal details before you post it.

## Credits

Thank you to everyone who sent code or findings for this beta:

- [vishalvinjapuri](https://github.com/vishalvinjapuri): Cylinder for Cyanide, based on [Cylinder](https://github.com/rweichler/cylinder) by Reed Weichler and [Cylinder-Reborn](https://github.com/ryannair05/Cylinder-Reborn) by Ryan Nair
- infamouspbj: found the cause of the live tweak restarts and the slow SnowBoard Lite
- [SamZong233](https://github.com/SamZong233): the Simplified Chinese translation and the new Log, Home and queue
- [dabarry06](https://github.com/dabarry06): Hide Dock Background on the iPhone Duo
- [hhh2210](https://github.com/hhh2210): how to fill the iPhone Duo's inner screen
- [LoveRecompWithAI](https://github.com/LoveRecompWithAI): the FastLockX Lite fix
- [dylldev](https://github.com/dylldev): the Clock and Calendar icons in SnowBoard Lite
- [dr1408](https://github.com/dr1408): the Passcode Style fix
- [Dinervc](https://github.com/Dinervc): the QuickLoader and repo tweaks fix
- [ichitaso](https://github.com/ichitaso): [Regitela](https://github.com/ichitaso/Regitela), the base for the Call Recording Sound and region changes, which credits AirBeep by LinkPass888 and AirliftSilence by YiHoooong
- [Ping-2o](https://github.com/Ping-2o) and [Terminus](https://github.com/Revealer-team/Terminus): values for the new iPads

Thank you also to everyone who tested Beta 7 and sent logs.

The kernel access comes from [Terminus](https://github.com/Revealer-team/Terminus) by the Revealer team. Everyone else is credited in the [Beta 7](https://github.com/kolbicz/Cyanide-terminus/releases/tag/beta-7), [Beta 6](https://github.com/kolbicz/Cyanide-terminus/releases/tag/beta-6) and [Beta 5](https://github.com/kolbicz/Cyanide-terminus/releases/tag/beta-5) notes. Cyanide's Terminus code is under GPL-3.0 and the rest is under AGPL-3.0. You can read both licenses in the app under Settings → About → Licenses.
