"""Whole-kernel analysis and reference-guided function matching.

A reference kernelcache with known offsets is matched function by function
against a new kernelcache. Functions are paired by the C strings they
reference (exact, unique matches), then by the call edges of already
paired functions. Inside a pair, instructions are aligned by shape, so a
load or store at a known site in the reference maps to one instruction in
the new kernel, whose immediate is then read.
"""

import bisect
import difflib
import hashlib
import os
import pickle
import time

from kc import (Kernelcache, MASK64, sx, decode_mem_imm, decode_mem_unscaled,
                decode_mem_pair, decode_add_imm, mem_accesses)

CACHE_VERSION = 4
PACIBSP = 0xD503237F


def _cache_path(path):
    st = os.stat(path)
    key = "%s:%d:%d:%d" % (os.path.abspath(path), st.st_size,
                           int(st.st_mtime), CACHE_VERSION)
    digest = hashlib.sha1(key.encode()).hexdigest()[:16]
    root = os.path.join(os.path.expanduser("~"), ".cache", "cyanide-rcfinder")
    os.makedirs(root, exist_ok=True)
    return os.path.join(root, digest + ".pickle")


def shape(w):
    """Instruction class with registers and immediates removed."""
    if (w & 0x9F000000) == 0x90000000:
        return "adrp"
    if (w & 0xFC000000) == 0x94000000:
        return "bl"
    if (w & 0xFC000000) == 0x14000000:
        return "b"
    if (w & 0xFF000010) == 0x54000000:
        return "b.%d" % (w & 15)
    if (w & 0x7E000000) == 0x34000000:
        return "cbz" if not (w >> 24) & 1 else "cbnz"
    if (w & 0x7E000000) == 0x36000000:
        return "tbz"
    d = decode_mem_imm(w) or decode_mem_unscaled(w)
    if d:
        return "%s%d" % (d[0], d[1])
    p = decode_mem_pair(w)
    if p:
        return p[0]
    if decode_add_imm(w):
        return "addi"
    return "%02x" % (w >> 24)


class Analysis:
    def __init__(self, path, log=print):
        self.path = path
        self.log = log
        self.kc = Kernelcache(path)
        cache = _cache_path(path)
        if os.path.exists(cache):
            with open(cache, "rb") as f:
                state = pickle.load(f)
            self.__dict__.update(state)
            self.log("  loaded analysis cache for %s" % os.path.basename(path))
        else:
            t = time.time()
            self._analyse()
            state = {k: getattr(self, k) for k in
                     ("starts", "refs", "calls", "func_strings",
                      "string_funcs", "callers_of", "field_sites")}
            with open(cache, "wb") as f:
                pickle.dump(state, f, protocol=pickle.HIGHEST_PROTOCOL)
            self.log("  analysed %s in %.0f s" %
                     (os.path.basename(path), time.time() - t))
        self._shapes = {}

    # ---- one pass over __text ------------------------------------------
    def _analyse(self):
        kc = self.kc
        words = kc.words
        base = kc.text[0]
        n = len(words)
        starts = []
        refs = {}    # site va -> target va (adrp + add/ldr)
        calls = {}   # site va -> callee va
        for i in range(n):
            w = words[i]
            if w == PACIBSP:
                starts.append(base + i * 4)
            elif (w & 0xFC000000) == 0x94000000:
                calls[base + i * 4] = (base + i * 4 +
                                       (sx(w & 0x3FFFFFF, 26) << 2)) & MASK64
            elif (w & 0x9F000000) == 0x90000000:
                rd = w & 31
                imm = ((w >> 29) & 3) | (((w >> 5) & 0x7FFFF) << 2)
                page = (((base + i * 4) & ~0xFFF) + (sx(imm, 21) << 12)) & MASK64
                for j in range(i + 1, min(i + 9, n)):
                    v = words[j]
                    if ((v >> 5) & 31) != rd:
                        if (v & 31) == rd:
                            break
                        continue
                    if (v & 0xFFC00000) == 0x91000000:
                        refs[base + j * 4] = page + ((v >> 10) & 0xFFF)
                    elif (v & 0x3B000000) == 0x39000000:
                        size = v >> 30
                        if (v >> 26) & 1:
                            size |= ((v >> 23) & 1) << 2
                        refs[base + j * 4] = page + (((v >> 10) & 0xFFF) << size)
                    break
        self.starts = starts
        self.refs = refs
        self.calls = calls

        cstr_ranges = [(a, a + s) for a, s, _ in kc.cstrings]
        func_strings = {}
        string_funcs = {}
        for site, target in refs.items():
            if not any(lo <= target < hi for lo, hi in cstr_ranges):
                continue
            f = self._func_of(site)
            if f is None:
                continue
            s = kc.cstring_at(target)
            if not s or len(s) < 4:
                continue
            func_strings.setdefault(f, set()).add(s)
            string_funcs.setdefault(s, set()).add(f)
        callers_of = {}
        for site, callee in calls.items():
            callers_of.setdefault(callee, []).append(site)
        self.func_strings = func_strings
        self.string_funcs = string_funcs
        self.callers_of = callers_of

        # offset -> [(site, kind, size)] for every load/store/add with an
        # immediate offset off a general register (not sp or the frame).
        field_sites = {}
        for i in range(n):
            w = words[i]
            d = decode_mem_imm(w) or decode_mem_unscaled(w)
            if d:
                kind, size, rt, rn, off = d
            else:
                p = decode_mem_pair(w)
                if p:
                    kind, rt, _rt2, rn, off = p
                    size = 16
                else:
                    a = decode_add_imm(w)
                    if not a:
                        continue
                    rt, rn, off = a
                    kind, size = "add", 0
            if rn in (29, 31) or off <= 0 or off > 0x2000:
                continue
            field_sites.setdefault(off, []).append((base + i * 4, kind, size))
        self.field_sites = field_sites

    # ---- helpers --------------------------------------------------------
    def _func_of(self, va):
        i = bisect.bisect_right(self.starts, va) - 1
        return self.starts[i] if i >= 0 else None

    def func_of(self, va):
        return self._func_of(va)

    def func_end(self, start):
        i = bisect.bisect_right(self.starts, start)
        end = self.starts[i] if i < len(self.starts) else start + 0x2000
        return min(end, start + 0x8000)

    def func_words(self, start):
        kc = self.kc
        i0 = kc.text_index(start)
        i1 = kc.text_index(self.func_end(start) - 4)
        if i0 is None or i1 is None:
            return []
        return [(kc.text_va(i), kc.words[i]) for i in range(i0, i1 + 1)]

    def shapes(self, start):
        s = self._shapes.get(start)
        if s is None:
            s = [shape(w) for _, w in self.func_words(start)]
            self._shapes[start] = s
        return s

    def xrefs(self, target):
        return [s for s, t in self.refs.items() if t == target]

    def func_calls(self, start):
        end = self.func_end(start)
        return [(va, self.calls[va]) for va in range(start, end, 4)
                if va in self.calls]


class Matcher:
    """Pairs functions of a reference analysis with a target analysis."""

    def __init__(self, ref, tgt, log=print):
        self.ref = ref
        self.tgt = tgt
        self.log = log
        self.pairs = {}      # ref func -> (tgt func, how)
        self._failed = set()

    # Strings used by only a few functions identify them across builds.
    def _by_strings(self, f):
        strings = self.ref.func_strings.get(f)
        if not strings:
            return None
        rare = [s for s in strings
                if len(self.ref.string_funcs.get(s, ())) == 1 and
                len(self.tgt.string_funcs.get(s, ())) == 1]
        votes = {}
        for s in rare:
            (g,) = self.tgt.string_funcs[s]
            votes[g] = votes.get(g, 0) + 1
        if not votes:
            # No unique string: accept a target function with the same
            # string set if exactly one exists.
            cands = None
            for s in strings:
                fs = self.tgt.string_funcs.get(s, set())
                cands = set(fs) if cands is None else cands & fs
            cands = [g for g in (cands or ())
                     if self.tgt.func_strings.get(g) == strings]
            return (cands[0], "string-set") if len(cands) == 1 else None
        best = max(votes, key=votes.get)
        if list(votes.values()).count(votes[best]) > 1:
            return None
        return best, "unique-string x%d" % votes[best]

    def align(self, f, g):
        """Map instruction index in ref function f -> index in tgt g."""
        a, b = self.ref.shapes(f), self.tgt.shapes(g)
        sm = difflib.SequenceMatcher(None, a, b, autojunk=False)
        mapping = {}
        for tag, i1, i2, j1, j2 in sm.get_opcodes():
            if tag == "equal" or (tag == "replace" and i2 - i1 == j2 - j1):
                for k in range(i2 - i1):
                    mapping[i1 + k] = j1 + k
        return mapping, sm.ratio()

    def match(self, f, depth=3):
        if f in self.pairs:
            return self.pairs[f]
        if f in self._failed or depth < 0:
            return None
        hit = self._by_strings(f)
        if hit is None and depth > 0:
            hit = self._by_neighbours(f, depth - 1)
        if hit is None:
            self._failed.add(f)
            return None
        self.pairs[f] = hit
        return hit

    def _by_neighbours(self, f, depth):
        """Find f through an already matchable caller or callee."""
        votes = {}
        # Through callers: the aligned BL in the matched caller.
        for site in self.ref.callers_of.get(f, [])[:12]:
            caller = self.ref.func_of(site)
            m = self.match(caller, depth)
            if not m:
                continue
            g_caller = m[0]
            mapping, _ = self.align(caller, g_caller)
            idx = (site - caller) // 4
            j = mapping.get(idx)
            if j is None:
                continue
            tsite = g_caller + j * 4
            callee = self.tgt.calls.get(tsite)
            if callee is not None:
                votes[callee] = votes.get(callee, 0) + 1
        # Through callees: f calls a matched function at an aligned site.
        if not votes:
            for site, callee in self.ref.func_calls(f)[:12]:
                m = self.match(callee, depth)
                if not m:
                    continue
                for tsite in self.tgt.callers_of.get(m[0], [])[:64]:
                    g = self.tgt.func_of(tsite)
                    if g is None:
                        continue
                    _, ratio = self.align(f, g)
                    if ratio > 0.6:
                        votes[g] = votes.get(g, 0) + ratio
        if not votes:
            return None
        best = max(votes, key=votes.get)
        _, ratio = self.align(f, best)
        if ratio < 0.5:
            return None
        return best, "call-graph"

    def port_site(self, site):
        """Map a reference instruction VA to the target instruction VA."""
        f = self.ref.func_of(site)
        if f is None:
            return None
        m = self.match(f)
        if not m:
            return None
        g = m[0]
        mapping, ratio = self.align(f, g)
        j = mapping.get((site - f) // 4)
        if j is None:
            return None
        return g + j * 4, ratio, m[1]
