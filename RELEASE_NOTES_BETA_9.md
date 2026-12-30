# Cyanide Terminus — Beta 9

> ⚠️ **Still an early beta.** On iOS 27, a tweak run can crash or restart your device. Most tweaks last until the next respring or reboot, but tools that change files or settings, such as Block Updates, Supervision and MobileGestalt, stay on until you undo them. Back up anything important first.

Beta 9 lets many more iPads try Cyanide in Experimental mode and should bring tweaks to the iPhone 12 models on iOS 27.0. It can also hide the home bar and replace the system font until you restart.

The app shows this beta as version 2.0.11. Beta 8 was 2.0.10.

**Before you update:** turn off live tweaks, close Cyanide, restart your device, then install Beta 9 over Beta 8. Install it normally, not in LiveContainer.

**On iOS 17.0 – 18.7.1 or 26.0 – 26.0.1?** Use [Cyanide 1.x](https://github.com/kolbicz/Cyanide/releases/latest) instead. Don't install Beta 9 there: it replaces Cyanide 1.x and only shows you where to get it.

**Don't update to iOS 27.3 or newer.** Apple patched Terminus in this version. Cyanide only runs on iOS 27.0 to 27.2.1.

## New

- **More iPads and iOS builds:** 30 more combinations of device and iOS build can try Experimental mode, 27 of them iPads. They are listed under [Supported devices](#supported-devices).
- **iPhone 12 models on 27.0** (`24A435`, `24A437`) no longer need Experimental mode, and tweaks should work there ([#296](https://github.com/kolbicz/Cyanide-terminus/issues/296), [#308](https://github.com/kolbicz/Cyanide-terminus/issues/308)). Not confirmed on a device yet.
- **iPhone 11 (base model, `iPhone12,1`) on 27.0 RC (`24A435`)** is now supported ([#310](https://github.com/kolbicz/Cyanide-terminus/issues/310)). iPhone 11 Pro, 11 Pro Max and SE (2nd generation) on `24A435` are not covered. Not confirmed on a device yet.
- **Hide Home Bar** now works on iOS 27. It hides the bar in apps and on the Lock Screen at once, without a respring, and lasts until the next respring. Hiding is confirmed on the iPhone 11 Pro with 27.2.1 and the iPhone 17 Pro Max with 27.0.1. A respring brings the bar back. The Restore Home Bar button isn't confirmed yet.
- **Font Overwrite** is now available on iOS 27, and shows each step while it runs. It replaces the system font, its italic or monospaced version, or the Lock Screen clock. Respring to see the new font. It stays until you restart, which always brings Apple's font back. Replacing the main system font is confirmed on the iPhone 17 Pro Max with 27.0.1. Restore isn't confirmed yet.
- **Home Screen margins** can go below 0, so icons can sit closer to the edges of the screen ([#306](https://github.com/kolbicz/Cyanide-terminus/issues/306)). They stop before they would leave it. Not confirmed on a device yet.
- **Gravity Lite:** you can drag icons with your finger. This is experimental.
- **Powercuff and CarPlay without Siri** can now be used on the iPhone 11 models and iPhone SE (2nd generation). Apply each one on its own. Powercuff is confirmed on the iPhone 11 Pro with 27.2.1. CarPlay without Siri isn't confirmed there yet.

## Changed

- **Titles:** every screen now has the same title bar. On the tabs, the title sits next to the buttons, without an empty row above it ([#192](https://github.com/kolbicz/Cyanide-terminus/pull/192)).
- **iPhone in landscape:** the tabs are now a slim column on the side away from the Dynamic Island, so pages get the full height. Pending changes show as a round button below them ([#194](https://github.com/kolbicz/Cyanide-terminus/pull/194)). Not confirmed on a device yet.
- **Errors and "not supported" messages** look the same on every screen, and you can tap the links in them ([#196](https://github.com/kolbicz/Cyanide-terminus/pull/196)).
- **Chinese:** Cylinder, the reasons for unsupported tweaks and many messages are now translated ([#319](https://github.com/kolbicz/Cyanide-terminus/pull/319)).
- **LiveWP** now runs inside the Home Screen process, so the video should keep playing after you close Cyanide, until you turn it off or respring. Not confirmed on a device yet.
- **Gravity Lite** updates less often, and not at all while the angle stays the same, so it should need less power.
- **iPhone 11 models, iPhone SE (2nd generation) and iPad 9:** live tweaks, QuickLoader, repo tweaks and the Sources tab are no longer shown. Live tweaks were already off on the iPhone 11 models. A jailbreak with real tweaks is expected for these devices soon, so Cyanide won't rebuild them there. Tweaks that are applied once stay.
- **QuickLoader and repo tweaks:** scripts can no longer blank the home bar's image file. Use Hide Home Bar instead.

## Fixed

- **Cylinder with a custom layout:** if you applied Cylinder together with SBCustomizer or Home Layout Extras, for example after a respring, it could do nothing. It now runs after the layout, and adjusts when you change only the layout. Confirmed on the iPhone 17 Pro Max with 27.0.1.
- **Cylinder:** a very fast swipe could turn a page without the effect. This should no longer happen. It was rare, so it's hard to confirm.
- **Cylinder:** effects can be combined without some pairs failing, rows and columns line up around widgets and empty rows, tilted icons have smoother edges, and swipes start faster ([#315](https://github.com/kolbicz/Cyanide-terminus/pull/315)). Not confirmed on a device yet.
- **Cylinder** should now also work on the iPhone Duo's inner screen ([#305](https://github.com/kolbicz/Cyanide-terminus/issues/305)). Not confirmed on a device yet.
- **Powercuff** is remembered after you close Cyanide, so the queue no longer asks you to activate it again.
- **Tools after a finished run:** if a tool needs a new connection to the Home Screen, Cyanide now tells you to close and reopen it. Before, it offered to get kernel access again, which couldn't help.
- **Devices without all the values for tweaks:** a run now stops before it changes anything. Before, it could fall back to an older method made for iOS 26.
- **iPhone 18 Pro models:** `24A435` is no longer listed for Experimental mode. Apple never released that build for them, and its values were copies of the ones for `24A437`.
- **Log:** each kind of line has its own color again.

**Confirmed since Beta 8:** live tweaks no longer heat up or restart the devices of two people who reported it ([#277](https://github.com/kolbicz/Cyanide-terminus/issues/277), [#278](https://github.com/kolbicz/Cyanide-terminus/issues/278)), Carrier Alias works with Mobile Vikings ([#289](https://github.com/kolbicz/Cyanide-terminus/issues/289)), and Remove Limit Marks makes room for another sideloaded app on an iPhone 17 Pro ([#220](https://github.com/kolbicz/Cyanide-terminus/issues/220)).

## Supported devices

Both the model and the exact iOS build must match. The [support matrix](https://github.com/kolbicz/Cyanide-terminus/blob/main/SUPPORT-MATRIX.md) lists every device and build Cyanide supports. These additions cover every model and build pair people requested on GitHub that has a publicly downloadable kernel. They don't cover every cellular or regional iPad variant, or every build (such as the RC builds `24A435` and `24B115` on most iPads). Any combination not shown as Supported or Experimental in the matrix is unsupported.

**New in Experimental mode.** The values come from Apple's own system files, but nobody has run Cyanide on these devices and builds yet. A run may fail or restart the device. On iPads, the identifier in brackets has to match too: the Wi-Fi and cellular versions differ.

| Device | iOS |
| --- | --- |
| iPad 9 Wi-Fi (`iPad12,1`) | 27.0.1 (`24A446`), 27.2.1 (`24B156`) |
| iPad 10 (`iPad13,18`) | 27.0.1 (`24A446`), 27.2.1 (`24B156`) |
| iPad, A16 (`iPad15,7`) | 27.0.1 (`24A446`), 27.2 (`24B119`), 27.2.1 (`24B156`) |
| iPad mini 6 (`iPad14,1`) | 27.0.1 (`24A446`) |
| iPad mini, A17 Pro (`iPad16,1`) | 27.0 (`24A437`) |
| iPad Air 4 (`iPad13,1`) | 27.0 (`24A437`), 27.2 (`24B119`) |
| iPad Air 11-inch, M2 (`iPad14,8`) | 27.0 (`24A435`), 27.0.1 (`24A446`) |
| iPad Air 11-inch, M3 (`iPad15,3`) | 27.0 (`24A437`) |
| iPad Pro 11-inch, M1 (`iPad13,4`, `iPad13,6`) | 27.0.1 (`24A446`) |
| iPad Pro 11-inch, M1 (`iPad13,5`) | 27.0 (`24A437`) |
| iPad Pro 11-inch, M2 (`iPad14,3`) | 27.0 (`24A437`) |
| iPad Pro 11-inch, M2 (`iPad14,4`) | 27.0.1 (`24A446`) |
| iPad Pro 11-inch, M4 (`iPad16,3`) | 27.0.1 (`24A446`), 27.2.1 (`24B156`) |
| iPad Pro 11-inch, M5 (`iPad17,1`) | 27.0 (`24A437`), 27.0.1 (`24A446`) |
| iPad Pro 12.9-inch, M1 (`iPad13,8`) | 27.0.1 (`24A446`) |
| iPad Pro 13-inch, M4 (`iPad16,5`) | 27.0 (`24A437`) |
| iPad Pro 13-inch, M4 (`iPad16,6`) | 27.0.1 (`24A446`) |
| iPad Pro 13-inch, M5 (`iPad17,4`) | 27.2.1 (`24B156`) |
| iPhone 15 Pro Max (`iPhone16,2`) | 27.2 RC (`24B115`) |
| iPhone 16 Pro Max (`iPhone17,2`) | 27.2 RC (`24B115`) |
| iPhone Duo (`iPhone19,4`) | 27.2 (`24B91020`) |

**Tweaks confirmed with Beta 5 to 8**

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

**Only kernel access and file tools:** the iOS 27 betas Cyanide knows. Tweaks stay off there.

**Not supported:** iPads and builds that aren't listed here or in the support matrix, which still includes many iPad models, the iPhone 11 Pro, 11 Pro Max and SE (2nd generation) on `24A435`, and iOS 27.3 or later, including its betas. The builds `24A427` (iPhone 18 Pro models), `24A7427` (iPad mini, A20 Pro) and `24A8428` (iPhone 18 Pro Max) come preinstalled from the factory. Apple doesn't offer them for download, so their values can't be read.

## Known problems

- **One run per launch:** to apply more tweaks, close Cyanide and open it again. Tools that connect to the Home Screen count as a run too.
- **Live tweaks need Cyanide open in the background** and use more battery. LiveWP should no longer need it. Start with a single one, and **turn them off before you close Cyanide.** Otherwise the Home Screen can freeze until iOS restarts it. They are also off on iOS betas and on the iPhone 13 Pro with 27.0.1.
- **Several live tweaks at once** can still restart the device ([#12](https://github.com/kolbicz/Cyanide-terminus/issues/12)).
- **Don't close or leave Cyanide during a run, a respring or while a tool is working.** Wait for the result first. Leaving it while it closes its connection to the Home Screen may have restarted an iPhone 17 Pro Max. In LiveContainer, closing it can restart your iPhone even after a run ([#142](https://github.com/kolbicz/Cyanide-terminus/issues/142)).
- **iPhone 14 Pro and 14 Pro Max:** a run can stop when Cyanide connects to the Home Screen, with "guard exception fields were not monotonic" in the log ([#28](https://github.com/kolbicz/Cyanide-terminus/issues/28), [#317](https://github.com/kolbicz/Cyanide-terminus/issues/317)).
- **iOS 27.0 betas:** some builds stop before getting kernel access, reported on `24A5370h`, `24A5380h` and `24A5390f` ([#133](https://github.com/kolbicz/Cyanide-terminus/issues/133), [#179](https://github.com/kolbicz/Cyanide-terminus/issues/179), [#212](https://github.com/kolbicz/Cyanide-terminus/issues/212), [#229](https://github.com/kolbicz/Cyanide-terminus/issues/229)).
- **iPhone 11 on 27.0.1:** runs stop before getting kernel access ([#53](https://github.com/kolbicz/Cyanide-terminus/issues/53), [#184](https://github.com/kolbicz/Cyanide-terminus/issues/184)). The other iPhone 11 models may have the same problem on 27.0 and 27.0.1.
- **iPhone 14 on 27.2.1:** App Switcher Grid leaves the App Switcher empty ([#123](https://github.com/kolbicz/Cyanide-terminus/issues/123)).
- **Not available on iOS 27 yet:** SpringBoard Tools, Location Simulator, and Force Quit in the Process Viewer.
- **Font Overwrite:** if the Home Screen keeps crashing with a new font, force-restart the device. That brings Apple's font back.
- **Powercuff:** apply it on its own. An earlier version hung on an iPhone 16 Pro. If that happens, restart the iPhone.
- **Drag Coefficient:** after you change the value, deactivate and activate the tweak, then run it again.
- **Icons can move after a restart** if you use a larger Home Screen grid or Dock.

## Help us confirm this beta

Reports from the new devices in Experimental mode matter most. Start with a single tweak from SBCustomizer, before you try anything else. These need testing too: tweaks on the iPhone 12 models with 27.0, the iPhone 11 on `24A435`, CarPlay without Siri on the iPhone 11 models, Font Overwrite on other devices, LiveWP after closing Cyanide, combined Cylinder effects, Cylinder on the iPhone Duo's inner screen, and Home Screen margins below 0. Open an [issue](https://github.com/kolbicz/Cyanide-terminus/issues/new/choose) with your model, build and newest Cyanide log, plus the panic log if it restarted. Check the log for personal details before you post it.

## Credits

Thank you to everyone who sent code or findings for this beta:

- [danperks](https://github.com/danperks): the Gravity Lite changes
- [ryannair05](https://github.com/ryannair05): the Cylinder fixes from [Cylinder-Reborn](https://github.com/ryannair05/Cylinder-Reborn) 1.2.1
- [SamZong233](https://github.com/SamZong233): the new titles, landscape layout and messages, and the Chinese texts
- [Ping-2o](https://github.com/Ping-2o): [ios-offsets-db](https://github.com/Ping-2o/ios-offsets-db), used to check the values for the new devices
- [opa334](https://github.com/opa334): [XPF](https://github.com/opa334/XPF), used to find them

Thank you also to everyone who tested Beta 8 and sent logs.

The kernel access comes from [Terminus](https://github.com/Revealer-team/Terminus) by the Revealer team. Everyone else is credited in the [Beta 8](https://github.com/kolbicz/Cyanide-terminus/releases/tag/beta-8), [Beta 7](https://github.com/kolbicz/Cyanide-terminus/releases/tag/beta-7), [Beta 6](https://github.com/kolbicz/Cyanide-terminus/releases/tag/beta-6) and [Beta 5](https://github.com/kolbicz/Cyanide-terminus/releases/tag/beta-5) notes. Cyanide's Terminus code is under GPL-3.0 and the rest is under AGPL-3.0. You can read both licenses in the app under Settings → About → Licenses.
