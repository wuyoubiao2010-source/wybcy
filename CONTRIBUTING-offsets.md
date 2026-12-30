# Adding a device on iOS 27 (Terminus offsets)

On iOS 27, Cyanide runs only on exact **device + build** pairs, for example
`iPhone18,2` on `24A446` (iOS 27.0.1). Each pair needs its own kernel
offsets. This page explains how a pair gets added and how you can help, even
if you don't have the device.

There are three roles. You can do one, two or all three.

| Role | Needs the device? | What you do |
| --- | --- | --- |
| **Requester** | Yes | Tell us exactly what your device runs |
| **Deriver** | No, a Mac is enough | Work out the offsets from Apple's kernelcache |
| **Tester** | Yes | Run an unverified build and send the log |

## 1. Requester: report your device

1. Install Cyanide and open it. On an unsupported iOS 27 device it shows
   **Not Supported**.
2. Tap **Share Device Info**. This reads only system information (model,
   build, kernel version, CPU subtype). It does not touch the kernel.
3. Open a [**Device profile request**](https://github.com/kolbicz/Cyanide-terminus/issues/new?template=device_profile_request.yml)
   issue and paste the block.

Search first: if your `hw.machine` and build already have an issue, add a
thumbs-up there instead.

## 2. Deriver: produce the offsets (no device needed)

The offsets are fixed for each kernelcache. Apple publishes the kernelcache
for every device and build in its IPSW firmware files, so you can work them
out on a Mac.

### Get the kernelcache

Download the exact IPSW for the `hw.machine` and build in the request, and
extract and decompress the kernelcache. [`ipsw`](https://github.com/blacktop/ipsw)
can download just the kernelcache. Record the SHA-256 of the decompressed
file: every submission has to name it.

Different devices on the same build usually have **different** kernelcaches.
Never reuse another device's numbers without checking the kernelcache.

### What has to be found

There are two layers. The first one is required. The second is what makes
tweaks work.

**a) Kernel read/write profile.** Read [`tools/terminus/device_profiles/iphone18,2-24a446.json`](tools/terminus/device_profiles/iphone18,2-24a446.json)
as the reference. It contains:

- the static kernel base, image size and `__TEXT_EXEC` base
- the Terminus trace ring, trace counter and scratch window
- the `host_statistics64` control and data windows used for bulk reads
- the ANE driver (`AppleH1xANEInterface`) version, the HWX CPU subtype, and
  the ANE parser geometry
- the kernel virtual-address window (`0xfffffe…` on M-series and A19 and
  later, `0xffffff…` on older A-series)

Fill the `evidence` object with how each value was found (the function, the
instruction, the tool). Unexplained numbers can't be reviewed.

**b) RemoteCall offsets (needed for tweaks).** Start with
[`tools/terminus/rcfinder`](tools/terminus/rcfinder/README.md). It ports the
globals and the `proc_*`/`task_*` fields from a supported kernelcache and
marks which values need checking by hand. The rest of the block still has to
be found by hand, as described here. These are the fields of
`KRWDuoRemoteCallOffsets` in [`Cyanide/terminus/sources/krw/offsets_24a94425.h`](Cyanide/terminus/sources/krw/offsets_24a94425.h):
`allproc`, the PID hash descriptor, and the `proc`, `task`, `thread` and
`ipc` offsets. Use an existing block from a similar kernel as the template.
For example, the iPhone16,2 / 24A446 block documents where each `thread`
field comes from. Points to watch:

- `proc_name` must be `p_comm` (17 bytes, always filled in), not `p_name`.
  Check the offset on your kernel: on the iPhone 15 Pro Max a wrong
  inherited value broke SpringBoard lookup (issue #3).
- Record `allproc` in [`tools/terminus/device_profiles/allproc-anchors.json`](tools/terminus/device_profiles/allproc-anchors.json)
  with its source. XPF's `kernelSymbol.allproc` on the exact kernelcache is
  the usual way.
- The existing offsets were found with OffsetFinder2 and opa334's XPF.
  Write down which tool and which version you used.

### Submit

The preferred way is a pull request that adds:

1. a `kProfiles[]` row in `Cyanide/terminus/sources/krw/target_profile.m`
2. the machine/build pair in `TerminusCyanideOffsetsSupported()` in
   `Cyanide/kexploit/terminus_backend.m`
3. for tweaks: an enum value, the `hw.machine` / `kern.osversion` mapping in
   `KRWDuoRemoteCallCurrentTarget()` and an offsets block in
   `offsets_24a94425.h`
4. the profile JSON in `tools/terminus/device_profiles/`, with
   `"status": "candidate"`

If you would rather not open a pull request, paste the same material into a
[**Device profile submission**](https://github.com/kolbicz/Cyanide-terminus/issues/new?template=device_profile_submission.yml)
issue.

Profiles that come in through upstream
[Terminus](https://github.com/Revealer-team/Terminus) pull requests are
welcome too. Link the pull request in the issue.

## 3. Tester: verify on the device

New profiles are merged as **unverified** and stay so until someone runs
them on the device.

1. Install a build that contains the profile.
2. Turn on **SBCustomizer** only and apply it. This brings up kernel
   read/write first, then the SpringBoard session.
3. Share the log on the issue or pull request (**Settings → Share Log**),
   whether it worked or not.
4. If it worked, try other tweaks one at a time.

**Risk:** a wrong offset usually makes the kernel panic and the device
reboot. That does not damage the device, and SBCustomizer changes nothing that
survives a reboot. You may lose unsaved work in other apps. If the device
panics, attach the panic log (Settings → Privacy & Security → Analytics &
Improvements → Analytics Data → `panic-full-…`) and remove device
identifiers before posting.

## What happens next

| Status | Meaning |
| --- | --- |
| candidate | Offsets derived, not yet run in Cyanide |
| kernel r/w | The log shows kernel read/write coming up |
| tweaks | Tweaks confirmed applying on the device |

The README support table and [`tools/terminus/VALIDATION.md`](tools/terminus/VALIDATION.md)
list each pair's current status.

## Devices that can't be added

- **iOS versions before 27.0** belong to the separate Cyanide 1.x release.
  Terminus contains no acquisition backend for those systems.
- **A device on a newer build than any profile:** each iOS update needs new
  offsets, even for a device that is already supported.
