# Cyanide Terminus — Beta 7

> ⚠️ **Still an early beta.** On iOS 27, a tweak run can crash or restart your device. Most tweaks last until the next respring or reboot, but tools that change files or settings, such as Block Updates, Supervision and MobileGestalt, stay on until you undo them. Back up anything important first.

Beta 7 brings live tweaks, CarPlay without Siri, Powercuff and App Decrypt to iOS 27. Carrier Alias is new, Double-Tap to Lock should keep working after you install apps, and Supervision works again. It should also stop the restarts on the iPhone 15 Pro and 15 Pro Max with iOS 27.0.1.

The app shows this beta as version 2.0.9. Beta 6 was 2.0.8. On the Home Screen it is now called **Cyanide Terminus**.

**Before you update:** close Cyanide, restart your device, then install Beta 7 over Beta 6. Install it normally, not in LiveContainer.

**On iOS 17.0 – 18.7.1 or 26.0 – 26.0.1?** Use [Cyanide 1.x](https://github.com/kolbicz/Cyanide/releases/latest) instead. Don't install Beta 7 there: it replaces Cyanide 1.x and only shows you where to get it.

**Don't update to iOS 27.3.** Apple closed the hole there. Cyanide only runs on iOS 27.0 to 27.2.1.

## New on iOS 27

Most of these haven't been confirmed on many devices yet. Try them one at a time and tell us how it went.

- **Live tweaks:** StatBar, NSBar, NiceBar Lite, Axon Lite, Gravity Lite, Themer, SnowBoard Lite, LiveWP, Stage Strip, QuickLoader and repo tweaks can be turned on again. Cyanide has to stay open in the background for them, so it turns Keep Alive back on. **Turn live tweaks off before you close Cyanide.** Otherwise the Home Screen can freeze until iOS restarts it. Start with a single one: so far only Gravity Lite has been confirmed, in a short test on the iPhone 17 Pro Max with 27.0.1.
- **CarPlay without Siri:** use CarPlay while Siri is turned off. Apply it once per connection, while the car is connected.
- **Powercuff:** slows down the CPU and GPU to keep the device cooler. Apply it on its own, not together with other tweaks. It lasts until you restart.
- **App Decrypt:** makes a decrypted copy (IPA) of an App Store app you have installed. It may open the app in the background to do this, so stay in Cyanide until it finishes. A sheet shows each step, the progress and the result. App extensions and Watch apps are left out of the IPA. If the app doesn't start by itself, open it once, go back to Cyanide and try again. Confirmed with small apps on the iPhone 11 Pro with 27.2.1 and the iPhone 17 Pro Max with 27.0.1.
- **Carrier Alias:** shows your own names for your carriers, on one or two lines. The first run finds your carriers. Then set the names and run it again.

None of these work on iOS betas. On the iPhone 11 models, only Carrier Alias and App Decrypt are available. Live tweaks are also off on the iPhone 13 Pro with 27.0.1.

## Changed

- **Experimental mode:** if your device can try it, the button is now right on the screen that used to say Not Supported.
- **File Browser** starts at `/` instead of your user folder. It now needs kernel access and asks for it.
- **Watch Pairing** no longer needs a run. If Tendies, Passcode Style or Wallet Card Art can't open their files, they offer a run.
- **Home** shows your device model, iOS version and build.
- **Sources** shows a refresh on its tab and marks sources that failed in the list.
- **System Cleanup:** the button fills while it cleans, and empty sections are hidden.
- **Language:** the list grows with your text size, shows the system language, and has a Revert button after a change.
- **Older iOS versions** now see a message with a link to Cyanide 1.x.
- **Smaller core:** the code and settings for iOS versions before 27 are gone.

## Fixed

- **iPhone 15 Pro and 15 Pro Max on 27.0.1:** a wrong value could restart the iPhone, usually on the second run after a restart ([#40](https://github.com/kolbicz/Cyanide-terminus/issues/40), [#86](https://github.com/kolbicz/Cyanide-terminus/issues/86)). Not confirmed on these iPhones yet.
- **iOS 27.2 betas:** File Browser and other file tools should no longer stop with `Could not walk Cyanide's sandbox label` ([#61](https://github.com/kolbicz/Cyanide-terminus/issues/61), [#106](https://github.com/kolbicz/Cyanide-terminus/issues/106)).
- **Double-Tap to Lock** could stop working on the Home Screen after you installed apps. It now works on the whole Home Screen instead of page by page.
- **Supervision and MobileGestalt** couldn't write their files ([#168](https://github.com/kolbicz/Cyanide-terminus/issues/168)). Supervision is confirmed on the iPhone 11 Pro with 27.2.1.
- **3-App Limit** now asks for access to each app, so Remove Limit Marks should also work for apps other than Cyanide ([#142](https://github.com/kolbicz/Cyanide-terminus/issues/142), [#220](https://github.com/kolbicz/Cyanide-terminus/issues/220)).
- **Passcode Style** tries a second way when it can't change its files ([#165](https://github.com/kolbicz/Cyanide-terminus/issues/165)), and locked files are unlocked for the change and locked again.
- **FastLockX Lite** should now apply on iOS 27.2.1 ([#236](https://github.com/kolbicz/Cyanide-terminus/issues/236)). Not confirmed on a device yet.
- **Applying a single tweak** from the queue no longer hides the icon labels as well. They stay hidden if your Home Screen layout, with labels hidden, is already active.
- **iPhone Duo:** a five-icon Dock should no longer overlap on the inner screen, and the queue bar should stay visible ([#161](https://github.com/kolbicz/Cyanide-terminus/pull/161)). Not confirmed with this build yet.
- **Runs that stopped with** `PACIA produced no signature in this process` should now continue ([#237](https://github.com/kolbicz/Cyanide-terminus/issues/237)). This also happens in LiveContainer. Not confirmed with this build yet.
- **iPhone 17 on 27.2.1 and iPhone Air on 27.0:** added a missing value that Cyanide uses to find apps and processes.

## Supported devices

Both the model and the exact iOS build must match. The [support matrix](https://github.com/kolbicz/Cyanide-terminus/blob/main/SUPPORT-MATRIX.md) lists every device and build. Beta 7 supports the same devices as Beta 6.

**Tweaks confirmed with Beta 5 or 6**

| Device | iOS |
| --- | --- |
| iPhone 11 Pro | 27.2.1 (`24B156`) |
| iPhone 12, 12 Pro | 27.0.1 (`24A446`) |
| iPhone 13 | 27.0 (`24A435`, `24A437`) |
| iPhone 14 | 27.0.1 (`24A446`) |
| iPhone 15 Pro Max | 27.0.1 (`24A446`), 27.2 (`24B119`), 27.2.1 (`24B156`) |
| iPhone 16, 16 Pro, 16 Pro Max | 27.2.1 (`24B156`) |
| iPhone 17 | 27.0 (`24A437`) |
| iPhone 17 Pro | 27.0 (`24A437`), 27.2.1 (`24B156`) |
| iPhone 17 Pro Max | 27.0 (`24A437`), 27.0.1 (`24A446`) |
| iPhone Air | 27.0.1 (`24A446`) |
| iPhone 18 Pro | 27.0.1 (`24A446`), 27.2.1 (`24B156`) |
| iPhone 18 Pro Max | 27.2 (`24B119`), 27.2.1 (`24B156`) |
| iPad Air 5 (`iPad13,17`) | 27.0 (`24A437`), 27.0.1 (`24A446`) |

**Kernel access confirmed on betas:** iPhone 14 Pro Max and 17 Pro on 27.2 beta 2 (`24B5089g`), and iPhone 18 Pro Max on 27.2 beta 3 (`24B5099f`). Tweaks stay off there.

**Not supported:** all other iPads, the iPhone 11 models on `24A435`, and iOS 27.3 or later, including its betas.

## Known problems

- **One run per launch:** to apply more tweaks, close Cyanide and open it again. Tools that connect to the Home Screen count as a run too.
- **Don't close Cyanide during a run or respring, or while a live tweak is on.** In LiveContainer, closing it can restart your iPhone even after a run ([#142](https://github.com/kolbicz/Cyanide-terminus/issues/142)).
- **Live tweaks use more battery**, because Cyanide keeps running in the background.
- **CarPlay without Siri:** the iOS 27 fix was tested by its contributor on an iPhone 16 Pro Max with 27.0.1, but not in many cars yet.
- **Powercuff:** an earlier version hung on an iPhone 16 Pro. If that happens, restart the iPhone.
- **iOS 27.0 betas:** some builds stop before getting kernel access, reported on `24A5370h`, `24A5380h` and `24A5390f` ([#133](https://github.com/kolbicz/Cyanide-terminus/issues/133), [#179](https://github.com/kolbicz/Cyanide-terminus/issues/179), [#212](https://github.com/kolbicz/Cyanide-terminus/issues/212), [#229](https://github.com/kolbicz/Cyanide-terminus/issues/229)).
- **iPhone 11 on 27.0.1:** runs stop before getting kernel access ([#53](https://github.com/kolbicz/Cyanide-terminus/issues/53), [#184](https://github.com/kolbicz/Cyanide-terminus/issues/184)). The other iPhone 11 models may have the same problem on 27.0 and 27.0.1.
- **FastLockX Lite:** on an iPhone 18 Pro Max with 27.0.1, Beta 6 applied it without an error, but the iPhone didn't unlock by itself ([#238](https://github.com/kolbicz/Cyanide-terminus/issues/238)). We don't know the cause yet.
- **iPhone 12 Pro Max:** kernel access failed with Beta 3 ([#88](https://github.com/kolbicz/Cyanide-terminus/issues/88)). You can try again in Experimental mode.
- **iPhone 14 on 27.2.1:** App Switcher Grid leaves the App Switcher empty ([#123](https://github.com/kolbicz/Cyanide-terminus/issues/123)).
- **iPhone 16 Pro Max on 27.2.1:** one iPhone had a respring after a successful run ([#101](https://github.com/kolbicz/Cyanide-terminus/issues/101)).
- **Drag Coefficient:** after you change the value, deactivate and activate the tweak, then run it again.
- **Zero Backlight Fade** only speeds up the animation when you lock the device, so the effect is easy to miss.
- **Icons can move after a restart** if you use a larger Home Screen grid or Dock.

## Help us confirm your device

Start with one simple tweak, such as Disable App Library, and tell us whether it applied. Reports from the iPhone 12 models in Experimental mode, the iPhone 15 Pro models on 27.0.1 and the iPhone 11 help most. For App Decrypt, larger apps are the most useful tests. If you use a larger Dock, please check that it still looks right, because that code changed for every device. For live tweaks, please also tell us whether the device got warm. Open an [issue](https://github.com/kolbicz/Cyanide-terminus/issues/new/choose) with your model, build and newest Cyanide log, plus the panic log if it restarted. Check the log for personal details before you post it.

## Credits

Thank you to everyone who sent code or values for this beta:

- [LoveRecompWithAI](https://github.com/LoveRecompWithAI): the iOS 27 fixes for CarPlay without Siri (kolbicz's tweak) and Powercuff ([rpetrich](https://github.com/rpetrich)'s tweak)
- [vishalvinjapuri](https://github.com/vishalvinjapuri): Carrier Alias
- [dylldev](https://github.com/dylldev): the 3-App Limit fix
- [SamZong233](https://github.com/SamZong233): Sources and System Cleanup
- [RahilBhavan](https://github.com/RahilBhavan): the language list
- [danperks](https://github.com/danperks): the Dock and queue bar on the iPhone Duo
- [Chromitsune](https://github.com/Chromitsune): values for the iPhone 17 and the fix for runs in LiveContainer
- [Zichao-xu](https://github.com/Zichao-xu): values for the iPhone Air

Thank you also to everyone who tested Beta 6 and sent logs.

The kernel access comes from [Terminus](https://github.com/Revealer-team/Terminus) by the Revealer team. Everyone else is credited in the [Beta 6](https://github.com/kolbicz/Cyanide-terminus/releases/tag/beta-6), [Beta 5](https://github.com/kolbicz/Cyanide-terminus/releases/tag/beta-5) and [Beta 4](https://github.com/kolbicz/Cyanide-terminus/releases/tag/beta-4) notes. Cyanide's Terminus code is under GPL-3.0 and the rest is under AGPL-3.0. You can read both licenses in the app under Settings → About → Licenses.
