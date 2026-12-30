# Cyanide Terminus: File-Based Tweaks Plan

Status: **OTA disable verified on iPhone12,3 (A13, iOS 27.2.1 / 24B156) on 2026-12-28 — root tokens + in-place write of disabled.plist succeeded (937 bytes, verified).**
Scope: iOS 27.0–27.2.1 Terminus (ANE kernel R/W) builds of Cyanide-terminus.
Sources studied: [34306/FilzaJailed27](https://github.com/34306/FilzaJailed27) and [Ping-2o/lara-f2](https://github.com/Ping-2o/lara-f2), plus Terminus itself.

## 1. Why file-based tweaks were disabled on iOS 27

Three separate things were missing, not one:

1. **Sandbox MAC (path) checks.** Cyanide's pre-27 root file route (`patch_sandbox_ext()` in `utils/sandbox.m`) rewrites a container extension's path string, class pointer, storage class, device and inode fields in place with 0x20-byte zone writes. On iOS 27 / MTE that is unsafe on small tagged heap records (FilzaJailed27's `sandbox_token.m` explicitly warns that the unsigned-max carrier faults on neighbouring MTE tags). The alternative `hotd0g` route (`utils/file_access.m`) works without KRW but only reaches parts of `/private/var/mobile` and cannot open launchd's directory or SystemGroup containers.
2. **Unix DAC (uid/gid/mode) checks.** Sandbox extensions clear MAC only. `disabled.plist` and its folder `/private/var/db/com.apple.xpc.launchd` are root-owned, and Supervision's configuration-profiles folder and CallServices files can also be root- or daemon-owned. A token alone does not let uid 501 create a temp file or rename into a root-owned folder.
3. **Availability gates and UI entry points.** `ios27_availability.m` returned `kFiles` ("Needs file access, which isn't available on iOS 27 yet") for `SectionOTA`, `SectionSupervision`, `SectionNanoRegistry`, `mobilegestalt` and `callrecording`, which disabled both the Settings controls and the Installer packages (`PackageCatalog.m`).

## 2. What the two reference sources do, and what we chose

| Route | Source | How it works | Trade-offs on Cyanide Terminus |
| --- | --- | --- | --- |
| **Sandbox token issue via temporary own-extension length=0** | FilzaJailed27 `terminus/krw/sandbox_token.m` (`krw_sandbox_issue_tokens`), credits CrazyMind90 | Issue+consume a normal rw extension for own tmp dir; walk `allproc → proc → proc_ro → ucred → cr_label → sandbox → ext_set`; set only that record's `path_len` (`+0x48`) to 0; call `sandbox_extension_issue_file` for `/` and `/private/var`; **release** the own handle (kernel unlinks/frees the modified record); consume the issued tokens | One 8-byte field written temporarily; **zero patched records left behind**; no `proc_ro`/SPTM writes; no VFS/`vm_map` writes. Needs live Terminus KRW once per boot per process (cached token strings work afterwards). |
| In-place sandbox bucket/class relink (`sbx.m` escape) | FilzaJailed27 `sandbox_escape.m`, lara-f2 `pe/sbx.m` | Repoint class node or bucket `type_buckets[0]` at read-write class and rewrite path string / inode fields | Persistent kernel heap mutation for the whole session; pointer/string allocation lifetime hazards on MTE. Avoided. |
| APFS inode uid/gid/mode writes (`apfs_own` / `OwnOne`) | FilzaJailed27 `apfs_own.m` and `sandbox_token.m` `OwnOne`; lara-f2 `pe/apfs.m` | Resolve vnode from an open fd (or parent name cache), read `v_data` → APFS `fsnode`, verify `ino`/`uid`/`gid`/`mode` against `lstat`, write exact bytes at `fsnode+0x80` (uid+gid qword) or `fsnode+0x88` (mode16) | Solves **DAC** without root `ucred` swap (`proc_ro` is SPTM write-protected on modern kernels). Matches Cyanide's existing `vnode_apfs_chown`/`chmod` interface. |
| VFS overwrite (`vm_map_entry` protection patch) | lara-f2 `pe/vfs.m`, `ota.m` `vfs_overwritefile` | Patch `vm_map_entry` max/cur protection so a read-only mapping of `disabled.plist` becomes writable, then overwrite in place padded to original size | More invasive VM structure patching, padded plist format limits, extra offsets. Not needed once root tokens + APFS inode writes work. |
| launchd RemoteCall (`initWithProcess:@"launchd"`) | lara-f2 `ota.m` | Run `open`/`read`/`write` inside PID 1 through RemoteCall | Cyanide Terminus currently supports a SpringBoard session, not a general launchd session (`terminus_backend_launchd_remote_call_supported()` is false). Not available. |
| `disabled.plist` labels + MG cleanup | lara-f2 `ota.m`, Cyanide `tweaks/darksword_ota.m` | Set `com.apple.mobile.softwareupdated`, `OTATaskingAgent`, `softwareupdateservicesd`, `mobile.NRDUpdated` to `YES` in `disabled.plist`; on enable restore `SUQueryCustomerBuilds` prefs and clear MG internal flags | Cyanide's writer is already stronger (temp file + protection class + chown/chmod + rename + folder-mode restore record). Kept as-is; only its sandbox/APFS primitives were swapped on Terminus. |

## 3. What is implemented in this change

### New Terminus module (`Cyanide/kexploit/terminus_sbx.h` / `.m`)

- **`terminus_sbx_escape(NSString **error)`** — serialized with a mutex, blocking (callers invoke it off the main thread), idempotent.
  - If access is already open (`sandbox_check` read `/` and write `/private/var` plus a real `opendir` probe of `/private/var/db/com.apple.xpc.launchd`), returns immediately.
  - Tries **boot-cached tokens** first (`NSUserDefaults` key `TerminusRootFileTokens` = `{boot: kern.bootsessionuuid, tokens: {...}}`). A relaunched Cyanide app in the same boot consumes the token strings **without any kernel R/W at all** (tokens are process-consumable credentials; handles are kept open for the life of the process).
  - Otherwise requires live Terminus KRW (`terminus_backend_is_active()` and `terminus_backend_is_ready()`). All kernel memory reads/writes go through `terminus_backend_read` / `terminus_backend_write` / `terminus_backend_kwrite64_exact`, so they work **both when KRW runs in the app and when the app is a client of the persistent `--terminus-helper`** (helper ops 2, 3 and 5 already proxy).
  - Uses Cyanide's `offsets.h` (`off_proc_p_proc_ro`, `off_proc_ro_p_ucred`, `off_ucred_cr_label`, `off_label_l_perpolicy_sandbox`, etc.) and `kptr_strip` rather than a second KPF run. Verifies the `proc_ro` back-reference before trusting `ucred` and searches for an exact type-0 extension whose path bytes equal our `realpath`'d tmp directory.
  - Clears only `extension + 0x48` (8-byte length) with `kwrite64_exact` (fallback `terminus_backend_write` 8 zero bytes) and polls readback (up to 4 attempts, 900 ms spacing, re-issuing after the 2nd miss) to tolerate ANE store publication delay.
  - Issues tokens for `"/"` and `"/private/var"` and **always** releases the own handle afterwards — even on partial failure — then consumes the issued tokens and verifies access again. Cached on success only.
- **Terminus APFS helpers (`terminus_apfs_chown` / `terminus_apfs_chmod`)**:
  - Refuse symlinks and read-only or non-APFS mounts.
  - Resolve vnode via an open descriptor (`O_RDONLY | O_NOFOLLOW`, verified by `fstat` dev+ino and kept open across the write); if `open` fails (e.g. `0700` root-owned file), fall back to the parent directory's `v_ncchildren` name cache by inode, keeping the parent fd open.
  - Verify kernel `fsnode` `ino` (`+0x08`), `uid` (`+0x80`), `gid` (`+0x84`) and `mode16` (`+0x88`) equal `lstat()` **before any write**. Mismatch → return `-1` with zero writes.
  - `chown` writes a single 8-byte `uid | (gid << 32)` qword at `+0x80` (preserving existing gid when `-1`) and verifies with `lstat()`. `chmod` writes exact 2-byte `mode16` at `+0x88` (preserving inode type bits when given permission-only mode) and verifies with `lstat()`. Writes use `krw_kwritebuf` (`neighbors_restored=1`) rather than Cyanide's 32-byte `early_kwritebuf` read-modify-write window.

### Wiring into existing code

- `utils/sandbox.m` `patch_sandbox_ext()`: on any `terminus_backend_target_supported()` target it calls `terminus_sbx_escape()` and **never** falls back to the legacy in-place extension rewrite. This automatically upgrades `darksword_prepare_var_rw()` (OTA, Supervision, MobileGestalt), `cr_prepare_sandbox()` (Call Recording Sound) and `nano_registry_prepare_sandbox()` (Watch Pairing).
- `kexploit/vnode.m` `vnode_apfs_chown()` / `vnode_apfs_chmod()`: dispatch to the Terminus APFS helpers whenever `terminus_backend_is_active()`, leaving pre-27 DarkSword behaviour unchanged.
- `tweaks/call_recording_sound.m`: when the target folder owner differs from `getuid()`, widen with `S_IWOTH | S_IXOTH` (not just `S_IWUSR | S_IXUSR`) and restore `dirStat.st_mode` afterwards — same rule OTA already uses.
- OTA Disable/Enable UI (`-[SettingsViewController runOTAAction:]`): checks device support with an on-screen reason alert, reuses live/recoverable/helper KRW without prompting, otherwise asks **Run Terminus?** before calling `settings_run_exploit_with_log_confirmed`, and runs the write in `presentActivityLogWithCompletion` with a visible Complete/Failed result (`settings_post_actions_complete_async`). It no longer runs silently into the log buffer only.
- `ios27_availability.m`: removed the iOS 27 blocks for `SectionOTA`, `SectionSupervision`, `SectionNanoRegistry`, `callrecording`, and `mobilegestalt`. `SectionCallRecordingSound` maps to `ios27_unavailable_tool(@"callrecording")` (now `nil`), while `SectionHideHomeBar` maps to `ios27_unavailable_tool(@"homebar")` and stays blocked. Updated `ios27_availability.h` comment. (Note: one-shot tweaks live in Settings → Tweaks, not the Installer package catalog, per the concurrent one-shot refactor.)
- Attribution/licensing: method derived from Terminus's `sandbox_token.m` (GPL-3.0, via FilzaJailed27; original idea CrazyMind90). Documented in `NOTICE-Terminus.txt` and `PROVENANCE.txt`; GPL-3.0 ↔ AGPL-3.0 combination covered by section 13 as for the rest of the vendored Terminus code.

### Now enabled on iOS 27 (untested on device yet)

| Tweak / Tool | Entry point | Target files (data volume) | How it writes |
| --- | --- | --- | --- |
| **OTA Updates** (Settings → Tweaks one-shot section) | `darksword_ota_set_disabled` / `darksword_ota_read_disabled` | `/private/var/db/com.apple.xpc.launchd/disabled.plist` + MG/prefs cleanup on enable | Terminus root tokens + temp file + APFS chown/chmod + rename + folder-mode restore |
| **Supervision** | `settings_supervision_async` → `supervision_set` | `…/systemgroup.com.apple.configurationprofiles/…/CloudConfigurationDetails.plist` | Terminus root tokens + temp/rename + APFS chown/chmod |
| **Watch Pairing Override** | Settings → Tweaks → Watch Pairing (`SectionNanoRegistry`) | `/var/mobile/Library/Preferences/com.apple.NanoRegistry.plist` | Terminus `/private/var` token (dir is mobile-owned) + `notify_post`; respring/reboot for `cfprefsd` |
| **MobileGestalt** | Settings → Lara → MobileGestalt | `…/systemgroup.com.apple.mobilegestaltcache/…/com.apple.MobileGestalt.plist` | Terminus tokens + in-place cache write (inode preserved) + APFS mode widen/restore |
| **Call Recording Sound** | Settings → Tweaks → Call Recording Sound (`SectionCallRecordingSound`, one-shot Silence/Restore with disclosure prompt) | `/var/mobile/Library/CallServices/Greetings/default/*` | Terminus tokens + temp/rename + APFS chown/chmod + fixed non-owner dir widening |

Subsequent pass (hotd0g kept for mobile-owned paths — Passcode Style, Tendies, Wallet Card Art unchanged):

| Root-only feature unlocked on iOS 27 | Where | Why root is required | Notes |
| --- | --- | --- | --- |
| **Daemon Manager** (non-MTE targets only) | Settings → System → Daemon Manager | `disabled.plist` is root-owned in launchd's protected folder | Now routes `launchd_disabled_apply` through the shared `ota_write_plist_prefer_inplace` helper (in-place first on Terminus). Skips `procmgr_list`/`init_xpf` on iOS 27 (rows show `status unknown`; enable/disable + save come from `disabled.plist` + `/System/Library/xpc/launchd.plist`). Failure alerts include `darksword_ota_last_error()`. Still returns `kProcess` when `gKernelUsesMTE`. |
| **3-App Limit** (`LaraToolAppLimit`) | Settings → Lara → 3-App Limit | `/var/containers/Bundle/Application` is outside hotd0g's roots (`mobile`, Containers/Media/Library under mobile); `.app` bundles can be root-owned | Listing uses `settings_kernel_file_tool_async` + `terminus_sbx_escape`. Mark removal goes through `settings_root_remove_xattr` → local `removexattr(XATTR_NOFOLLOW)`, trying directly first, then a scoped (`.app` under `/var/containers/Bundle/Application` only) temporary APFS chown to `getuid()` + mode widen with verified uid/gid/mode restore. |
| **File Browser → Root Access (read-only)** | File Browser → ⋯ → Access | Rootfs and root-only sandbox paths outside `/private/var/mobile` | Menu item enabled via `settings_root_browser_available()`. `hotd0g`/ordinary listing still tried first; `settings_root_list_directory` / `settings_root_read_file` run locally in-process after `terminus_sbx_escape()` (cached tokens → `settings_ensure_kexploit_for_read()` recovery → otherwise asks user to run Terminus; never starts a fresh chain on its own). Sandbox MAC lifted, Unix DAC as uid 501 still applies and is reported honestly on `0700` root folders. |

Still disabled on iOS 27: `homebar` and `Fonts` (rootfs page-cache writes on sealed volume), `cleaner` (needs verified active-process protection), `procmgr`, `daemons` on MTE chips, and `lara` JIT / App Decrypt (cross-process attach / memory copy, reason corrected to `kProcess`) / SpringBoard Tools.

## 4. Remaining work and roadmap

### Phase 1 — On-device bring-up and verification (before advertising as supported)

Test first on the reference device (`iPhone18,2` on `24A446`, MTE, local KRW) and then with the persistence helper running (proxied KRW):

1. **Non-destructive checks first**
   - Run the chain once from Home, then Settings → Tweaks → OTA Updates → **Read Current Status**.
   - Log check: expect `[SBX-T] patched=1 issued=2 own handle release ret=0` (`sandbox_extension_release` returns `0` on success) and `[SBX-T] consume / -> <positive handle>` and `/private/var` positive.
   - Verify no panic/reboot and confirm **Supervision → Read Current Status** and **MobileGestalt** load (do not tap Apply yet).
   - **Cached-token relaunch test:** close Cyanide completely (swipe up) without rebooting, reopen it, and tap OTA **Read Current Status** without running the chain if the helper is not running — or force a fresh process: the log must show `trying cached tokens from this boot` and zero `terminus_backend` reads. Also test after reboot: cached tokens must be ignored because `kern.bootsessionuuid` changed.
2. **Reversible writes with known-good restores**
   - **OTA Disable** → verify log `[OTA] disabled.plist local rename ok` and folder mode restored (`stat` launchd dir matches original mode, no `OTADirModeRestorePending` left true). Tap **Read Current Status** → `1` (fully disabled). Reboot → verify update daemons stay blocked. Then **Enable OTA Updates** → status returns `0`, enable cleanup runs (check `SUQueryCustomerBuilds` and MG internal flag cleanup logs).
   - **Supervision Activate** → check state reads `Supervised by Cyanide`, reopen Settings app; **Deactivate** → original keys restored. Never run on a device already supervised by a real organization (the code refuses this).
   - **MobileGestalt** → toggle one benign key, Apply, verify original cache backup files exist in Documents/Application Support, then Restore original. Watch folder/file mode restore flags in `NSUserDefaults`.
   - **Watch Pairing Override** → Apply preset 99/23/10/6, verify plist written; Remove override. Remember `cfprefsd` cache is not pushed live (by design in `nano_registry.m`), so respring/reboot is required.
   - **Call Recording Sound** → Settings → Tweaks → Call Recording Sound → Silence (accept disclosure prompt) → verify the two target files under CallServices and backups in Application Support → Restore → verify original bytes restored. `runOneShotTweakNamed` runs the work on a background queue and `settings_apply_call_recording_sound_disabled` calls `settings_ensure_kexploit()`, so KRW is acquired even without a prior SpringBoard run.
3. **Helper lifecycle and failure cases**
   - Run with Terminus persistence helper owning ANE/KRW: confirm `terminus_backend_read/write/kwrite64_exact` proxying completes the token walk without ANE state collisions (helper socket already serializes requests).
   - Confirm extension release when `kwrite64_exact` fails: no `/` or `/private/var` token is issued and Cyanide's sandbox stays unchanged.
   - **Coverage gap on profiles without `allproc`:** `terminus_backend_allproc()` returns 0 for profiles not in `TerminusAllprocStatic` (e.g. `iPhone14,2`/`14,3` on `24A446`, some community 27.2 rows), and `kernproc` global is only mapped for `iphone12,3-24B156`. On those targets `TSFindSelfProc()` fails cleanly before touching memory ("Could not find Cyanide's kernel process record"). Fix by resolving `self` via Terminus's **PID-hash lookup** (`TerminusResolvedPidHashDescriptor` / `proc_pid_hash_link` in `offsets_24a94425.h`, already used for PID-hash-only RemoteCall targets) or the `proc_iterate` function symbol. Also audit the `iPhone17,1` `allproc` entry in `TerminusAllprocStatic` (its comment names a `shutdownwait` global, not `allproc`).

### Phase 2 — Widen target/profile coverage and cached UX

- Add the PID-hash self-proc resolver and verify `off_proc_ro_p_ucred` (profile `duo->proc_ro_ucred` vs default `0x28`) on every admitted profile family (A14, A15, A16, A17, A18, A19, M-series iPads).
- Once File Browser's root access is wanted on iOS 27, expose a "Root filesystem access" unlock in File Browser that calls `terminus_sbx_escape()` when KRW is available and falls back to hotd0g otherwise (`settings_unlock_filesystem_async` and `FileBrowserViewController.m:44` are the two touch points).
- Optionally feed cached/consumed root tokens into `file_access_known_children` or File Browser so hotd0g isn't queried once Terminus tokens are already open.
- Evaluate the **PID-hash-only** A13/iPhone 14 note: `TSFindSelfProc` does not use RemoteCall, so unlike RemoteCall-based tools it only needs kernel pointer walking + inode writes — test on A13 once its RemoteCall-free paths are profiled.

### Phase 3 — Remaining disabled file/page tools (separate projects, not simple gate deletions)

- **Daemon Manager UI (`daemons`) and `launchd_disabled_*`:** the plist functions now work via Terminus tokens, but the UI also reads launchd's job cache and was inside `kKernelToolsVerifiedOnMTE = NO` hiding (`procmgr`, `filebrowser`, `daemons`, `sysinfo`, `cleaner` set). Enable only after MTE process-list and `allproc` walks are verified on `iPhone18,x`.
- **Cache Cleaner (`cleaner`):** deletion roots are app caches and CrashReporter under `/private/var` (reachable with Terminus tokens), but Cleaner uses `procmgr_list` for active-app protection and is hidden on MTE until verified. Needs an MTE-verified process-list pass or a safe fallback policy before enabling.
- **Hide Home Bar (`homebar`) and Font Overwrite (`Fonts`):** write `/System/Library/...` on the sealed system volume via memory/page-cache techniques (`zero_system_file_page` clears `MNT_RDONLY` on root mount, sets `FWRITE` on fileglob, bumps `v_writecount`, then dirties pages; `font_overwrite.m` rewrites mapped pages and kills PosterBoard/chronod via RemoteCall). They are **not** ordinary data-volume file writes. Port via lara-f2's dirtyZero/VFS page-cache research only with explicit rootfs/page-table layout offsets and separate device validation.
- **JIT, App Limit, App Decrypt:** require debugger attach / `vm_map_copy` / entitlement work in other processes, not just file access. Keep `kProcess`/`kFiles` gating until those subsystems are ported to Terminus (lara-f2's `pe/rc.m` + `vm_map_copy` decrypt is the reference).

## 5. Risks and invariants to preserve

- **No persistent kernel patches from sandbox escape.** The only extension record ever modified is our own just-consumed tmp extension, and its handle is always released at the end of `terminus_sbx_escape` so the kernel frees it. Tests assert `CountLiveRecords` returns to baseline, zero `length == 0` records remain, and decoy records are byte-identical.
- **MAC ≠ DAC.** Never assume `sandbox_check == 0` implies a write succeeded. Always go through the writers' `stat()`/`lstat()` verification and temp-file rename paths.
- **APFS fsnode writes are real writes.** `fsnode` lives in a writable APFS inode cache and `sync()` can persist owner/mode to disk. We therefore write exact field widths, verify layout against `lstat()` before writing, and always restore folder/file modes via the existing recorded-restore logic (`OTADirModeRestore*`, `SupervisionDirModeRestore`, `MGFileRestore*`).
- **Helper vs local KRW.** Never call `krw_*` directly from `terminus_sbx.m` (in helper-client mode the app process has no local `krw` context). Only `terminus_backend_*` calls, which proxy.
- **Never run from the main thread.** Token issuance/consume are XPC calls and the kernel walk takes hundreds of ANE reads. Current callers (`settings_apply_ota_disabled_body`, `settings_supervision_async`, `settings_kernel_file_tool_async`, `settings_apply_call_recording_sound_disabled`, `PackageQueue` heavy block, `patch_sandbox_ext` from those paths) all run on background queues.

## 6. Automated tests added/updated

- `tests/ios27-file-tweaks/test_ios27_file_tweaks.py` (plus `terminus_sbx_sim.m`): compiles the real `terminus_sbx.m` on macOS arm64 against a simulated 4 MB kernel-memory array and simulated libsandbox extension set / token map / handle refcounts. Verifies:
  - exact path match picks our tmp extension and only its `length` changes;
  - after release, the modified record is unlinked/freed, no `length == 0` record remains, decoy record is untouched, `/` and `/private/var` tokens are consumed and pass `sandbox_check` + `opendir` checks;
  - in-process idempotency (no extra kernel writes on a second call);
  - cached-token reuse in a **fresh process with KRW disabled and zero kernel reads**;
  - write-failure path issues zero root tokens, releases the own handle and leaves no patched record;
  - APFS helpers refuse layout mismatches, symlinks and non-matching inodes with **zero kernel writes**, write exact byte counts at `+0x80` (8 bytes) and `+0x88` (2 bytes), preserve neighbours, and use the parent name cache for a `0000`-mode unopenable file.
- Updated `tests/ios27-file-access/test_file_access.py` for the new open vs gated tool lists.
- Verified unsigned Release build (`xcodebuild -scheme Cyanide -configuration Release -sdk iphoneos ARCHS=arm64e CODE_SIGNING_ALLOWED=NO`) with zero warnings in changed files and symbols present in the app binary.
