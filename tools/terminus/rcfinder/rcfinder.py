#!/usr/bin/env python3
"""Draft Duo RemoteCall offsets for a new kernelcache.

Usage:
  rcfinder.py --ref KERNELCACHE --ref-target 24A446H18 KERNELCACHE
  rcfinder.py --ref KC --ref-target 24A446H18 --expect 24B156A13 KC   (self-test)

Every value is ported from a reference kernelcache whose offsets Cyanide
already ships (see offsets_24a94425.h): the functions that use a field in
the reference are matched in the new kernel and the instruction at the same
place is read. Each result says how many sites agreed. Nothing here is
verified; the probe on a real device is the check.

Only the fields listed in FIELDS are derived so far. Everything else is
printed as "inherit" from the reference block and must be checked by hand.
"""

import argparse
import collections
import os
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))

import reference  # noqa: E402
from analysis import Analysis, Matcher, shape  # noqa: E402
from kc import decode_mem_imm, decode_mem_unscaled, decode_mem_pair, decode_add_imm  # noqa: E402

# Globals: ported through every reference xref.
GLOBALS = ["allproc", "pid_hash_descriptor", "platform_task_policy"]

# Struct fields: ported through the reference instructions that use the
# offset. Small offsets are shared by many structs, so they need more sites
# to agree; `min_votes` is the agreement needed to report a value.
FIELDS = [
    ("proc_ro", 3), ("proc_ro_ucred", 3), ("proc_pid", 3), ("proc_name", 2),
    ("proc_task", 2), ("proc_pid_hash_link", 2), ("proc_uthlist", 2),
    ("proc_sigacts", 2), ("proc_sigmask", 2), ("proc_sigignore", 2),
    ("proc_sigcatch", 2),
    ("task_threads", 3), ("task_map", 3), ("task_itk_space", 2),
    ("task_exc_guard", 2), ("task_map_access_flags", 2),
    ("task_shared_region_slide", 2),
    ("vm_map_pmap", 3),
    ("pmap_ttep", 3), ("pmap_min", 3), ("pmap_max", 3), ("pmap_pt_attr", 3),
    ("thread_task_threads", 2), ("thread_t_tro", 2), ("thread_options", 2),
    ("thread_machine_flags", 2), ("thread_control_port", 2),
    ("thread_machine_user_state", 2), ("thread_machine_kstackptr", 2),
    ("thread_machine_cpu_data", 2), ("thread_rop_pid", 2),
    ("thread_jop_pid", 2), ("thread_mutex_lck_mtx_data", 2),
    ("thread_ctid", 2), ("thread_mach_exc_os_reason", 2),
    ("thread_mach_exc_type", 2), ("thread_mach_exc_code", 2),
    ("thread_mach_exc_subcode", 2), ("thread_ipc_active", 2),
    ("thread_ast", 2),
    ("cpu_active_thread", 3), ("cpu_pending_ast", 3),
    ("uthread_siglist", 2), ("uthread_sigmask", 2), ("uthread_list", 2),
    ("thread_ro_task", 3), ("thread_ro_exc_actions", 3),
    ("arm_kernel_saved_state_sp", 3),
    ("ipc_space_table", 3), ("ipc_port_kobject", 3),
]

# Struct each field belongs to, for the same-struct weighting. Fields of
# one struct are each other's siblings.
def struct_of(name):
    for prefix in ("thread_ro_", "thread_mach_exc_", "thread_machine_",
                   "uthread_", "thread_", "proc_ro_", "proc_", "task_",
                   "pmap_", "vm_map_", "cpu_", "ipc_space_", "ipc_entry_",
                   "ipc_port_", "arm_"):
        if name.startswith(prefix):
            return {"thread_mach_exc_": "thread_", "thread_machine_": "thread_",
                    "proc_ro_": "proc_ro_"}.get(prefix, prefix)
    return name

MAX_SITES = 60
RARE_SITES = 500
MIN_TYPED = 3



def immediate(w):
    d = decode_mem_imm(w) or decode_mem_unscaled(w)
    if d:
        return d[4]
    p = decode_mem_pair(w)
    if p:
        return p[4]
    a = decode_add_imm(w)
    if a:
        return a[2]
    return None


def port_global(m, value):
    votes = collections.Counter()
    evidence = []
    for site in m.ref.xrefs(value):
        r = m.port_site(site)
        if not r:
            continue
        tsite, ratio, how = r
        target = m.tgt.refs.get(tsite)
        if target is None:
            continue
        votes[target] += 1
        evidence.append((site, tsite, how))
    return votes, evidence


def _base_regs(words, offsets):
    """Registers used as the base of an access at one of `offsets`."""
    regs = set()
    for _va, w in words:
        d = decode_mem_imm(w) or decode_mem_unscaled(w)
        if d and d[4] in offsets:
            regs.add(d[3])
            continue
        p = decode_mem_pair(w)
        if p and p[4] in offsets:
            regs.add(p[3])
            continue
        a = decode_add_imm(w)
        if a and a[2] in offsets:
            regs.add(a[1])
    return regs


def _base_reg(w):
    d = decode_mem_imm(w) or decode_mem_unscaled(w)
    if d:
        return d[3]
    p = decode_mem_pair(w)
    if p:
        return p[3]
    a = decode_add_imm(w)
    return a[1] if a else None


def _writes(w, reg):
    """Whether `w` may overwrite `reg` (anything but a store or branch)."""
    if (w & 31) != reg:
        return False
    d = decode_mem_imm(w) or decode_mem_unscaled(w)
    if d and d[0] == "str":
        return False
    p = decode_mem_pair(w)
    if p and p[0] == "stp":
        return False
    return True


def _locally_typed(an, site, siblings, window=12):
    """The site's base register also reaches a sibling field within
    `window` instructions, with no write to it in between."""
    reg = _base_reg(an.kc.insn(site))
    if reg is None:
        return False
    for step in (-1, 1):
        for k in range(1, window + 1):
            va = site + step * 4 * k
            w = an.kc.insn(va)
            if w is None:
                break
            if _base_reg(w) == reg and immediate(w) in siblings:
                return True
            # Walking back, a write ends the range in which reg holds the
            # same pointer; walking forward too.
            if _writes(w, reg):
                break
    return False


MRS_TPIDR_EL1 = 0xD538D080  # mrs xN, tpidr_el1 (| N): current_thread()


def _from_current_thread(an, site, window=24):
    """The site's base register holds current_thread(): walking back, it
    comes from `mrs tpidr_el1`, possibly through `mov` copies."""
    reg = _base_reg(an.kc.insn(site))
    if reg is None:
        return False
    va = site
    for _ in range(window):
        va -= 4
        w = an.kc.insn(va)
        if w is None:
            return False
        if (w & 31) != reg:
            continue
        if (w & 0xFFFFFFE0) == MRS_TPIDR_EL1:
            return True
        if (w & 0xFFE0FFE0) == 0xAA0003E0:  # mov xd, xm
            reg = (w >> 16) & 31
            continue
        if not _writes(w, reg):
            continue
        return False
    return False


def port_field(m, value, siblings, thread=False):
    """Port a struct offset. A reference site counts three times when the
    same base register also reaches another field of the same struct in
    that function: then the offset very likely belongs to this struct."""
    votes = collections.Counter()
    strong = collections.Counter()
    evidence = []
    sites = m.ref.field_sites.get(value, [])
    scored = []
    for site, kind, size in sites:
        f = m.ref.func_of(site)
        if f is None:
            continue
        if thread:
            typed = _from_current_thread(m.ref, site)
        else:
            typed = bool(siblings) and _locally_typed(m.ref, site, siblings)
        scored.append((0 if typed else 1,
                       0 if m.ref.func_strings.get(f) else 1, site, typed))
    scored.sort()
    tried = 0
    for _t, _s, site, typed in scored:
        if tried >= MAX_SITES:
            break
        f = m.ref.func_of(site)
        if not m.match(f):
            continue
        tried += 1
        r = m.port_site(site)
        if not r:
            continue
        tsite, ratio, how = r
        rw = m.ref.kc.insn(site)
        tw = m.tgt.kc.insn(tsite)
        if tw is None or shape(rw) != shape(tw):
            continue
        imm = immediate(tw)
        if imm is None:
            continue
        votes[imm] += 3 if typed else 1
        if typed:
            strong[imm] += 1
        evidence.append((site, tsite, how, typed))
    return votes, strong, evidence


def fmt(v):
    return "0x%x" % v


def main():
    ap = argparse.ArgumentParser(description=__doc__,
                                 formatter_class=argparse.RawDescriptionHelpFormatter)
    ap.add_argument("kernelcache", help="decompressed kernelcache to analyse")
    ap.add_argument("--ref", required=True, help="reference kernelcache")
    ap.add_argument("--ref-target", required=True,
                    help="KRWDuoRemoteCallTarget suffix of the reference, e.g. 24A446H18")
    ap.add_argument("--expect", help="known target for the analysed kernel "
                    "(self-test: compare each result)")
    ap.add_argument("--header", default=reference.HEADER)
    args = ap.parse_args()

    names, targets = reference.load(args.header)
    if args.ref_target not in targets:
        sys.exit("unknown reference target %s; known: %s" %
                 (args.ref_target, ", ".join(sorted(targets))))
    refvals = targets[args.ref_target]
    expect = targets.get(args.expect) if args.expect else None

    log = lambda s: print(s, file=sys.stderr)
    log("reference %s (%s)" % (args.ref, args.ref_target))
    ref = Analysis(args.ref, log)
    log("target %s" % args.kernelcache)
    tgt = Analysis(args.kernelcache, log)
    m = Matcher(ref, tgt, log)

    results = {}
    for name in GLOBALS:
        if not refvals.get(name):
            results[name] = (None, "reference has no value", [], None)
            continue
        votes, ev = port_global(m, refvals[name])
        results[name] = (votes, None, ev, collections.Counter())
    for name, need in FIELDS:
        if not refvals.get(name):
            results[name] = (None, "reference has no value", [], None)
            continue
        # Only rare offsets identify a struct: 0x110 or 0x150 occur in
        # hundreds of unrelated structs, 0x420 in few.
        siblings = {refvals[n] for n, _ in FIELDS
                    if n != name and struct_of(n) == struct_of(name) and
                    refvals.get(n, 0) >= 0x40 and
                    len(ref.field_sites.get(refvals[n], ())) < RARE_SITES
                    } - {refvals[name]}
        votes, strong, ev = port_field(m, refvals[name], siblings,
                                       thread=struct_of(name) == "thread_")
        results[name] = (votes, need, ev, strong)

    ok = bad = 0
    levels = {}
    tally = collections.Counter()
    print("/* Draft RemoteCall offsets ported from %s (%s). Unverified. */" %
          (os.path.basename(args.ref), args.ref_target))
    for name in names:
        refv = refvals.get(name, 0)
        line = "    .%s = " % name
        note = ""
        if name in results:
            votes, need, ev, strong = results[name]
            if votes is None:
                line += "0, /* not derived: %s */" % need
                value = None
            elif not votes:
                line += "%s, /* NOT FOUND: no matched site; inherit from reference */" % fmt(refv)
                value = None
            else:
                # With enough same-struct sites, they alone decide.
                if strong and sum(strong.values()) >= MIN_TYPED:
                    value, n = strong.most_common(1)[0]
                    total = sum(strong.values())
                    votes = strong
                    basis = "typed"
                else:
                    value, n = votes.most_common(1)[0]
                    total = sum(votes.values())
                    basis = "all"
                share = n / total
                if basis == "typed" and n >= MIN_TYPED and share >= 0.75:
                    level = "solid"
                elif (need is None and share >= 0.75) or (
                        basis == "all" and n >= (need or 1) and share >= 0.75 and
                        not (value == refv and refv >= 0x100)):
                    level = "likely"
                else:
                    level = "CHECK BY HAND"
                    if basis == "all" and value == refv and refv >= 0x100:
                        level += " (repeats the reference; untyped sites can't show a move)"
                levels[name] = level
                others = ", ".join("%s x%d" % (fmt(v), c)
                                   for v, c in votes.most_common()[1:4])
                note = "%s: %s sites %d/%d%s" % (
                    level, basis, n, total, "; also " + others if others else "")
                line += "%s, /* %s */" % (fmt(value), note)
        else:
            value = None
            line += "%s, /* inherit from reference, not derived yet */" % fmt(refv)
        if expect is not None and name in results and results[name][0]:
            exp = expect.get(name, 0)
            if exp:
                good = value == exp
                ok += good
                bad += not good
                tally[(levels.get(name, "?").split(" (")[0], good)] += 1
                line += "  [expect OK]" if good else "  [expect %s]" % fmt(exp)
        print(line)
    if expect is not None:
        print("/* self-test against %s: %d match, %d differ */" %
              (args.expect, ok, bad))
        for lvl in ("solid", "likely", "CHECK BY HAND"):
            print("/*   %-14s %d match, %d differ */" %
                  (lvl, tally[(lvl, True)], tally[(lvl, False)]))


if __name__ == "__main__":
    main()
