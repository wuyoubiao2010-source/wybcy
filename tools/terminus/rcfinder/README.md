# rcfinder: draft RemoteCall offsets from a kernelcache

`rcfinder.py` drafts the `KRWDuoRemoteCallOffsets` block (in
`Cyanide/terminus/sources/krw/offsets_24a94425.h`) for a device and build that
Cyanide doesn't support yet. It needs only the kernelcache, not the device.

It's plain Python 3 with no extra modules. You don't need a disassembler or
symbols.

## How it works

The offsets aren't searched for from scratch. They are **ported from a
kernelcache whose offsets Cyanide already ships**:

1. Both kernels are indexed: functions, the C strings each function uses,
   calls, and every load, store or add with an immediate offset.
2. Functions are paired across the two kernels. First by strings that only
   one function uses in each kernel, then through the calls of functions
   that are already paired.
3. Inside a pair, instructions are aligned by kind. An instruction that
   uses a field in the reference maps to one instruction in the new kernel,
   and its offset is read.
4. Every reference site of a value votes. Some sites are **typed**: the
   finder knows their base register really is that struct.
   - Thread fields: the base register comes from `current_thread()`
     (`mrs tpidr_el1`).
   - Other structs: the same register reaches another rare field of the
     same struct nearby.

   With at least 3 typed sites, only they decide. Globals (`allproc`, the
   PID hash, the task policy) vote through every reference to them.

Reference values come straight from `offsets_24a94425.h`, so the finder
always uses what Cyanide ships.

## Usage

Get the decompressed kernelcache of the new device and of a reference
device (pick the closest chip and build that Cyanide supports):

```bash
ipsw download ipsw --device iPhone17,2 --build 24B156 --kernel
```

Then:

```bash
python3 tools/terminus/rcfinder/rcfinder.py \
    --ref    kernelcache.release.iPhone12,3_5 --ref-target 24B156A13 \
    kernelcache.release.iPhone17,2 > draft.txt
```

`--ref-target` is the `KRWDuoRemoteCallTarget…` suffix of the reference
(`24B156A13`, `24A446H18`, `24A94425`, …). The first run on a kernel takes
about a minute. The index is cached under `~/.cache/cyanide-rcfinder`.

`--expect TARGET` compares each result with an existing block. Use it to
test the finder on two kernels that both have offsets.

## Reading the output

Each field gets a confidence level and its vote:

- **`solid`**: decided by 3 or more typed sites, at least 75% agreeing.
- **`likely`**: untyped sites, at least 75% agreeing, and the value either
  differs from the reference or is a small offset.
- **`CHECK BY HAND`**: anything else. Confirm the value in a disassembler.
  "repeats the reference" means the vote is the reference value with no
  typed sites. Untyped sites are biased that way: unrelated structs with
  the same offset rarely move between kernels, so a field that did move
  can still look unchanged.
- **`inherit from reference, not derived yet`**: not covered:
  `thread_size`, `thread_zone_element_size`, `pmap_tte`, `ipc_entry_*`,
  `thread_ro_owner` and `proc_list_next`. These are sizes or zero offsets,
  not loads.

## What has been tested

iPhone18,2 / 24A446 (H18) and iPhone12,3 / 24B156 (A13), ported in both
directions with `--expect`. Each direction checks 36 fields:

| Level | Match | Differ |
| --- | --- | --- |
| solid | 16 | 1 |
| likely | 27 | 0 |
| CHECK BY HAND | 7 | 21 |

- **The one `solid` difference** is `thread_machine_user_state` on the A13:
  nine `current_thread()` sites read +0x110 at the same code where the H18
  reads +0x110, but the A13 block uses 0x108. In `machine_thread`, the
  saved-state pointer and the context pointer sit side by side and point at
  the same saved state, so both are probably valid. The A13 RemoteCall
  works with 0x108.
- **Hard fields:** `rop_pid`/`jop_pid`, `mach_exc_*`, `t_tro` and
  `task_threads` move between these kernels and are mostly reached through
  function arguments, not `current_thread()`. Expect `CHECK BY HAND` there.
- **`proc_name`:** the finder maps `p_name` to `p_name` and `p_comm` to
  `p_comm`. It reports whichever the reference block uses. Cyanide needs
  `p_comm`, the 17-byte name; `p_name` is 0x11 after it. Note: the 24A94425
  and 24A446 blocks use 0x56d, which is `p_name`. On those kernels `p_comm`
  is 0x55c.

Nothing it prints is verified. The probe on a real device is the test.
