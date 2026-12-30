#!/usr/bin/env python3
"""Every phone Cyanide approves on iOS 27 gets its own kernel layout."""
import pathlib, re, subprocess, sys, tempfile
HERE = pathlib.Path(__file__).resolve().parent
KEX = HERE.parent.parent / "Cyanide" / "kexploit"
A13 = dict(t_tro=0x408, ctid=0x4d8, ast=0x424, threads=0x3f8, code=0x3b0, guard=0x5ec, cpu=0x1b0, name=0x55c, rop=0x1c8, jop=0x1d0, wide=0)
A17 = dict(t_tro=0x410, ctid=0x4e8, ast=0x42c, threads=0x400, code=0x3b8, guard=0x614, cpu=0x1b8, name=0x55c, rop=0x1c8, jop=0x1d0, wide=0)
# PR #70's validated A14/H13 layout (the old rcfinder draft had the A15
# task-thread and exception-code offsets here).
A14 = dict(t_tro=0x408, ctid=0x4e0, ast=0x424, threads=0x3f8, code=0x3b0, guard=0x5f4, cpu=0x1b0, name=0x55c, rop=0x1c8, jop=0x1d0, wide=0)
A15 = A17   # the 13 Pro offsets have the same thread and task fields
A16 = A17   # so do the iPhone 15 offsets
A18 = dict(t_tro=0x418, ctid=0x4f0, ast=0x434, threads=0x408, code=0x3c0, guard=0x614, cpu=0x1b8, name=0x55c, rop=0x1c8, jop=0x1d0, wide=0)
A19 = dict(t_tro=0x420, ctid=0x4f8, ast=0x43c, threads=0x410, code=0x3c8, guard=0x614, cpu=0x1b8, name=0x56d, rop=0x1d0, jop=0x1d8, wide=1)
# iPhone18,3/24B156: +0x56d is p_name, the by-name lookup wants p_comm (PR #103).
A19_PCOMM = dict(A19, name=0x55c)
A20 = dict(t_tro=0x428, ctid=0x500, ast=0x444, threads=0x418, code=0x3d0, guard=0x614, cpu=0x1b8, name=0x56d, rop=0x1d0, jop=0x1d8, wide=1)
LIGHTNING, COLL, NEW = "0x462504D2", "0x2876F5B5", "0x1"
CASES = [("iPhone12,1", "24B156", "27.2.1", LIGHTNING, A13), ("iPhone12,3", "24B156", "27.2.1", LIGHTNING, A13),
         ("iPhone12,5", "24B156", "27.2.1", LIGHTNING, A13),
         # iPhone 11 on 27.2 reports 24B120 (OTA-only) and uses the 24B119
         # kernelcache and rows (Revealer-team/Terminus #62).
         ("iPhone12,1", "24B120", "27.2", LIGHTNING, A13),
         ("iPhone12,8", "24B156", "27.2.1", LIGHTNING, A13), ("iPhone12,8", "24A446", "27.0.1", LIGHTNING, A13),
         ("iPhone16,1", "24A446", "27.0.1", COLL, A17), ("iPhone16,2", "24A446", "27.0.1", COLL, A17),
         ("iPhone17,1", "24A446", "27.0.1", NEW, A18), ("iPhone17,2", "24A446", "27.0.1", NEW, A18),
         ("iPhone17,3", "24A446", "27.0.1", NEW, A18), ("iPhone17,4", "24A446", "27.0.1", NEW, A18),
         ("iPhone12,1", "24A446", "27.0.1", NEW, A13), ("iPhone12,3", "24A446", "27.0.1", NEW, A13),
         ("iPhone12,5", "24A446", "27.0.1", NEW, A13),
         ("iPhone13,1", "24A446", "27.0.1", NEW, A14), ("iPhone13,2", "24A446", "27.0.1", NEW, A14),
         ("iPhone13,3", "24A446", "27.0.1", NEW, A14), ("iPhone13,4", "24A446", "27.0.1", NEW, A14),
         ("iPhone14,2", "24A446", "27.0.1", NEW, A15), ("iPhone14,3", "24A446", "27.0.1", NEW, A15),
         ("iPhone14,4", "24A446", "27.0.1", NEW, A15), ("iPhone14,5", "24A446", "27.0.1", NEW, A15),
         ("iPhone14,6", "24A446", "27.0.1", NEW, A15), ("iPhone14,7", "24A446", "27.0.1", NEW, A15),
         ("iPhone14,8", "24A446", "27.0.1", NEW, A15),
         ("iPhone15,2", "24A446", "27.0.1", NEW, A16), ("iPhone15,3", "24A446", "27.0.1", NEW, A16),
         ("iPhone15,4", "24A446", "27.0.1", NEW, A16),
         ("iPhone15,5", "24A446", "27.0.1", NEW, A16),
         ("iPhone18,1", "24A446", "27.0.1", NEW, A19), ("iPhone18,2", "24A446", "27.0.1", NEW, A19),
         ("iPhone18,3", "24A446", "27.0.1", NEW, A19), ("iPhone18,5", "24A446", "27.0.1", NEW, A19),
         ("iPhone18,4", "24B156", "27.2.1", NEW, A19), ("iPhone18,4", "24A446", "27.0.1", NEW, A19),
         ("iPhone13,1", "24B156", "27.2.1", NEW, None), ("iPhone13,2", "24B156", "27.2.1", NEW, None),
         ("iPhone13,3", "24B156", "27.2.1", NEW, None), ("iPhone13,4", "24B156", "27.2.1", NEW, None),
         ("iPhone13,1", "24B119", "27.2", NEW, None), ("iPhone13,2", "24B119", "27.2", NEW, None),
         ("iPhone13,3", "24B119", "27.2", NEW, None), ("iPhone13,4", "24B119", "27.2", NEW, None),
         ("iPhone14,2", "24B156", "27.2.1", NEW, A15), ("iPhone14,3", "24B156", "27.2.1", NEW, A15),
         ("iPhone14,4", "24B156", "27.2.1", NEW, A15), ("iPhone14,5", "24B156", "27.2.1", NEW, A15),
         ("iPhone14,6", "24B156", "27.2.1", NEW, A15), ("iPhone14,7", "24B156", "27.2.1", NEW, A15),
         ("iPhone14,8", "24B156", "27.2.1", NEW, A15),
         ("iPhone14,2", "24B119", "27.2", NEW, A15), ("iPhone14,3", "24B119", "27.2", NEW, A15),
         ("iPhone14,4", "24B119", "27.2", NEW, A15), ("iPhone14,5", "24B119", "27.2", NEW, A15),
         ("iPhone14,6", "24B119", "27.2", NEW, A15), ("iPhone14,7", "24B119", "27.2", NEW, A15),
         ("iPhone14,8", "24B119", "27.2", NEW, A15),
         ("iPhone19,2", "24A446", "27.0.1", NEW, A20), ("iPhone19,7", "24A446", "27.0.1", NEW, A20),
         ("iPhone19,4", "24A94425", "27.1", NEW, A20),
         ("iPhone19,4", "24A94232", "27.1", NEW, A20),
         ("iPhone15,3", "24B156", "27.2.1", NEW, A16),
         ("iPhone18,1", "24B156", "27.2.1", NEW, A19),
         ("iPhone17,3", "24B156", "27.2.1", NEW, A18),
         ("iPhone12,1", "24B119", "27.2", NEW, A13), ("iPhone12,3", "24B119", "27.2", NEW, A13),
         ("iPhone12,5", "24B119", "27.2", NEW, A13), ("iPhone12,8", "24B119", "27.2", NEW, A13),
         ("iPhone15,2", "24B119", "27.2", NEW, A16), ("iPhone15,3", "24B119", "27.2", NEW, A16),
         ("iPhone15,4", "24B119", "27.2", NEW, A16), ("iPhone15,5", "24B119", "27.2", NEW, A16),
         ("iPhone16,1", "24B119", "27.2", NEW, A17), ("iPhone16,2", "24B119", "27.2", NEW, A17),
         ("iPhone17,1", "24B119", "27.2", NEW, A18), ("iPhone17,2", "24B119", "27.2", NEW, A18),
         ("iPhone17,2", "24B5089g", "27.2", NEW, A18),
         ("iPhone17,3", "24B119", "27.2", NEW, A18), ("iPhone17,4", "24B119", "27.2", NEW, A18),
         ("iPhone17,5", "24B119", "27.2", NEW, A18),
         ("iPhone18,1", "24B119", "27.2", NEW, A19), ("iPhone18,2", "24B119", "27.2", NEW, A19),
         ("iPhone18,3", "24B119", "27.2", NEW, A19), ("iPhone18,4", "24B119", "27.2", NEW, A19),
         ("iPhone18,5", "24B119", "27.2", NEW, A19),
         ("iPhone19,2", "24B119", "27.2", NEW, A20), ("iPhone19,3", "24B119", "27.2", NEW, A20),
         ("iPhone19,7", "24B119", "27.2", NEW, A20),
         ("iPhone15,2", "24B156", "27.2.1", NEW, A16),
         ("iPhone15,4", "24B156", "27.2.1", NEW, A16), ("iPhone15,5", "24B156", "27.2.1", NEW, A16),
         ("iPhone16,1", "24B156", "27.2.1", NEW, A17), ("iPhone16,2", "24B156", "27.2.1", NEW, A17),
         ("iPhone17,1", "24B156", "27.2.1", NEW, A18), ("iPhone17,2", "24B156", "27.2.1", NEW, A18),
         ("iPhone17,3", "24B156", "27.2.1", NEW, A18), ("iPhone17,4", "24B156", "27.2.1", NEW, A18),
         ("iPhone17,5", "24B156", "27.2.1", NEW, A18),
         ("iPhone18,5", "24B156", "27.2.1", NEW, A19),
         ("iPhone18,3", "24B156", "27.2.1", NEW, A19_PCOMM),
         ("iPhone19,2", "24B156", "27.2.1", NEW, A20), ("iPhone19,3", "24B156", "27.2.1", NEW, A20),
         ("iPhone19,7", "24B156", "27.2.1", NEW, A20)]
# iOS 27.0 (24A437) and its RC (24A435) use the 27.0.1 rows, except on phones that are
# blocked there. There was no 24A435 firmware for the iPhone 18 Pro models or the
# A13 iPhones. The A13 24A446 rows are preliminary (not yet run on-device).
# The iPhone 12 models' 24A435 and 24A437 kernels carry byte-identical
# com.apple.kernel and ANE drivers to 24A446 (compare_kernelcaches.py), so they
# alias to 24A446 like the other kPhones rows.
CASES += [(m, b, "27.0", f,
           None if (b == "24A435" and (m.startswith("iPhone19,") or (m.startswith("iPhone12,") and m != "iPhone12,1")))
           else want)
          for m, build, _, f, want in CASES if build == "24A446" for b in ("24A435", "24A437")]
KEYS = dict(t_tro="off_thread_t_tro", ctid="off_thread_ctid", ast="off_thread_ast", threads="off_thread_task_threads_next",
            code="off_thread_mach_exc_info_code", guard="off_task_task_exc_guard", cpu="off_thread_machine_cpu_data", name="off_proc_p_name",
            rop="off_thread_machine_rop_pid", jop="off_thread_machine_jop_pid")
# The iPad Air 5 uses the M1 layout and the new-core Duo session. iPadOS 27.0
# (24A437) shares the same kernel and AppleH11ANEInterface images as 24A446.
IPADS = [
    ("iPad13,17", "24A446", "27.0.1", "0x1B588BB3"),
    ("iPad13,17", "24A437", "27.0", "0x1B588BB3"),
]
bad = 0
with tempfile.TemporaryDirectory() as tmp:
    src = (KEX / "terminus_backend.m").read_text()
    helpers = re.search(r"static bool TerminusIsA13Machine\(.*?\n}\n", src, re.S)
    gate = re.search(r"static bool TerminusCyanideOffsetsSupported\(.*?\n}\n", src, re.S)
    pathlib.Path(tmp, "approval.inc").write_text(helpers[0] + gate[0])
    exe = f"{tmp}/layouts"
    subprocess.run(["clang", "-w", "-fobjc-arc", "-framework", "Foundation", "-I", str(HERE / "stub"), "-I", tmp,
                    "-I", str(KEX), str(HERE / "layouts.m"), "-o", exe], check=True)
    for machine, build, ios, family, want in CASES:
        out = subprocess.run([exe, machine, build, ios, family], check=True, capture_output=True, text=True).stdout
        if want is None or "blocked" in out:
            blocked = out.strip().endswith("blocked")
            ok, why = want is None and blocked, "blocked" if blocked else "should be blocked"
        else:
            got = {k: int(v, 16) for k, v in re.findall(r"^(\w+)=(0x\w+)$", out, re.M)}
            if got["files_only"]: bad += 1; print("FAIL", machine, build, "is a final build")
            wrong = [k for k, name in KEYS.items() if got[name] != want[k]]
            window = (0xFFFFFE0000000000, 0x11) if want["wide"] else (0xFFFFFFDC00000000, 0x19)
            if (got["VM_MIN_KERNEL_ADDRESS"], got["t1sz_boot"]) != window: wrong.append("address range")
            ok, why = not wrong, "own layout" if not wrong else "wrong: " + ", ".join(wrong)
        bad += not ok
        print("ok  " if ok else "FAIL", machine, build, why)
    # iOS betas: kernel access and file tools only, with the right address
    # window and the process fields of iOS 27. 27.3 betas and iPads stay out.
    for machine, build, ios, wide in (("iPhone12,1", "24A5390f", "27.0", 0), ("iPhone15,3", "24B5089g", "27.2", 0),
                                      ("iPhone17,2", "24A5380h", "27.0", 0), ("iPhone18,3", "24A5390f", "27.0", 1),
                                      ("iPhone19,3", "24B5099f", "27.2", 1)):
        out = subprocess.run([exe, machine, build, ios, NEW], check=True, capture_output=True, text=True).stdout
        got = {k: int(v, 16) for k, v in re.findall(r"^(\w+)=(0x\w+)$", out, re.M)}
        window = (0xFFFFFE0000000000, 0x11) if wide else (0xFFFFFFDC00000000, 0x19)
        ok = (got.get("files_only") == 1 and (got["VM_MIN_KERNEL_ADDRESS"], got["t1sz_boot"]) == window and
              (got["off_proc_p_pid"], got["off_proc_ro_p_ucred"]) == (0x60, 0x30))
        bad += not ok
        print("ok  " if ok else "FAIL", machine, build, "beta: files only")
    for machine, build, ios in (("iPhone12,3", "24B120", "27.2"), ("iPhone18,3", "24C5037i", "27.3"), ("iPad13,17", "24A5390f", "27.0"),
                                ("iPhone19,2", "24A8428", "27.0"), ("iPhone19,7", "24A427", "27.0"),
                                ("iPhone11,8", "24A5390f", "27.0")):
        out = subprocess.run([exe, machine, build, ios, NEW], check=True, capture_output=True, text=True).stdout
        ok = out.strip().endswith("blocked")
        bad += not ok
        print("ok  " if ok else "FAIL", machine, build, "stays blocked")
    M1_WANT = {
        "VM_MIN_KERNEL_ADDRESS": 0xFFFFFE0000000000,
        "off_thread_ctid": 0x4e0, "off_thread_machine_rop_pid": 0x1c0,
        "off_thread_machine_jop_pid": 0x1c8, "off_thread_t_tro": 0x408,
        "off_thread_machine_cpu_data": 0x1b0,
        "off_thread_machine_upcb": 0x110,
        "off_proc_p_name": 0x56d, "off_proc_ro_p_ucred": 0x30,
        "off_proc_p_textvp": 0x538, "off_task_task_exc_guard": 0x5f4,
        "off_vm_map_hdr": 0, "off_vm_map_header_nentries": 0x28,
        "off_vm_map_entry_vme_object_or_delta": 0x28,
    }
    for ipad in IPADS:
        for args, label in (([], "normal launch: M1 offsets"),
                            (["-TerminusSelfTest", "YES"],
                             "self-test launch: M1 offsets")):
            out = subprocess.run([exe, *ipad, *args], check=True, capture_output=True, text=True).stdout
            got = {k: int(v, 16) for k, v in re.findall(r"^(\w+)=(0x\w+)$", out, re.M)}
            wrong = [k for k, v in M1_WANT.items() if got.get(k) != v]
            ok = not wrong
            why = label if ok else "wrong: " + ", ".join(wrong)
            bad += not ok
            print("ok  " if ok else "FAIL", f"iPad13,17 {ipad[1]}", why)
sys.exit(bool(bad))
