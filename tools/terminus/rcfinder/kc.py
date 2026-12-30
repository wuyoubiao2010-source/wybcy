"""Kernelcache access for the RemoteCall offset finder.

Plain Python, no third-party modules: Mach-O fileset parsing, a few
AArch64 decoders, string search and code cross-references.
"""

import struct

LC_SEGMENT_64 = 0x19
LC_FILESET_ENTRY = 0x80000035
MH_MAGIC_64 = 0xFEEDFACF

MASK64 = (1 << 64) - 1


def sx(value, bits):
    """Sign-extend a `bits`-wide value."""
    if value & (1 << (bits - 1)):
        value -= 1 << bits
    return value


class Segment:
    def __init__(self, name, vmaddr, vmsize, fileoff, filesize, sections):
        self.name = name
        self.vmaddr = vmaddr
        self.vmsize = vmsize
        self.fileoff = fileoff
        self.filesize = filesize
        self.sections = sections  # name -> (addr, size, offset)


def _parse_segments(data, base):
    magic, _cpu, _sub, _ftype, ncmds, _size, _flags, _res = struct.unpack_from(
        "<IiiIIIII", data, base)
    if magic != MH_MAGIC_64:
        raise ValueError("not a 64-bit Mach-O at 0x%x" % base)
    off = base + 32
    segments, entries = [], []
    for _ in range(ncmds):
        cmd, cmdsize = struct.unpack_from("<II", data, off)
        if cmd == LC_SEGMENT_64:
            name = data[off + 8:off + 24].split(b"\0")[0].decode()
            vmaddr, vmsize, fileoff, filesize = struct.unpack_from(
                "<QQQQ", data, off + 24)
            nsects = struct.unpack_from("<I", data, off + 64)[0]
            sections = {}
            s = off + 72
            for _ in range(nsects):
                sname = data[s:s + 16].split(b"\0")[0].decode()
                addr, size, offset = struct.unpack_from("<QQI", data, s + 32)
                sections[sname] = (addr, size, offset)
                s += 80
            segments.append(Segment(name, vmaddr, vmsize, fileoff, filesize,
                                    sections))
        elif cmd == LC_FILESET_ENTRY:
            vmaddr, fileoff, stroff = struct.unpack_from("<QQI", data, off + 8)
            ident = data[off + stroff:].split(b"\0")[0].decode()
            entries.append((ident, vmaddr, fileoff))
        off += cmdsize
    return segments, entries


class Kernelcache:
    def __init__(self, path):
        with open(path, "rb") as f:
            self.data = f.read()
        top, entries = _parse_segments(self.data, 0)
        self.segments = top
        kernel = [e for e in entries if e[0] == "com.apple.kernel"]
        if not kernel:
            raise ValueError("no com.apple.kernel fileset entry "
                             "(is the kernelcache decompressed?)")
        kseg, _ = _parse_segments(self.data, kernel[0][2])
        self.kernel_segments = kseg
        self.text = self._section(kseg, "__TEXT_EXEC", "__text")
        self.cstrings = [self._section(kseg, "__TEXT", "__cstring")]
        # Kernel panic and log strings also live in the fileset's
        # __PRELINK_TEXT/__TEXT; keep every cstring section we can find.
        for seg in top:
            for sname, sec in seg.sections.items():
                if sname == "__cstring" and sec not in self.cstrings:
                    self.cstrings.append(sec)
        self.base = min(s.vmaddr for s in top if s.vmsize and s.name != "__PAGEZERO")
        self._words = None
        self._xref_index = None

    @staticmethod
    def _section(segments, seg, sect):
        for s in segments:
            if s.name == seg and sect in s.sections:
                return s.sections[sect]
        raise ValueError("missing %s.%s" % (seg, sect))

    # ---- address mapping ------------------------------------------------
    def va_to_off(self, va):
        for s in self.segments:
            if s.vmaddr <= va < s.vmaddr + s.filesize:
                return s.fileoff + (va - s.vmaddr)
        return None

    def read(self, va, size):
        off = self.va_to_off(va)
        if off is None:
            return None
        return self.data[off:off + size]

    def u32(self, va):
        b = self.read(va, 4)
        return struct.unpack("<I", b)[0] if b and len(b) == 4 else None

    def u64(self, va):
        b = self.read(va, 8)
        return struct.unpack("<Q", b)[0] if b and len(b) == 8 else None

    def cstring_at(self, va):
        off = self.va_to_off(va)
        if off is None:
            return None
        end = self.data.find(b"\0", off)
        return self.data[off:end].decode("latin-1")

    # ---- code -----------------------------------------------------------
    @property
    def words(self):
        """All instruction words of the kernel's __TEXT_EXEC.__text."""
        if self._words is None:
            addr, size, offset = self.text
            n = size // 4
            self._words = struct.unpack_from("<%dI" % n, self.data, offset)
        return self._words

    def text_va(self, index):
        return self.text[0] + index * 4

    def text_index(self, va):
        i = (va - self.text[0]) // 4
        return i if 0 <= i < len(self.words) else None

    def insn(self, va):
        i = self.text_index(va)
        return self.words[i] if i is not None else None

    def find_strings(self, needle, exact=False):
        """VAs of C strings containing (or equal to) `needle`."""
        raw = needle.encode() if isinstance(needle, str) else needle
        hits = []
        for addr, size, offset in self.cstrings:
            blob = self.data[offset:offset + size]
            start = 0
            while True:
                i = blob.find(raw, start)
                if i < 0:
                    break
                s = blob.rfind(b"\0", 0, i) + 1
                e = blob.find(b"\0", i)
                if not exact or (s == i and e == i + len(raw)):
                    va = addr + s
                    if va not in hits:
                        hits.append(va)
                start = i + 1
        return hits

    def _build_xref_index(self):
        """Map target VA -> list of instruction VAs that form it with
        adrp + add/ldr/str (the next few instructions)."""
        idx = {}
        words = self.words
        base = self.text[0]
        n = len(words)
        for i in range(n):
            w = words[i]
            if (w & 0x9F000000) != 0x90000000:  # ADRP
                continue
            rd = w & 31
            imm = ((w >> 29) & 3) | (((w >> 5) & 0x7FFFF) << 2)
            page = ((base + i * 4) & ~0xFFF) + (sx(imm, 21) << 12)
            page &= MASK64
            for j in range(i + 1, min(i + 9, n)):
                v = words[j]
                rn = (v >> 5) & 31
                if rn != rd:
                    if (v & 31) == rd and not _reads_reg(v, rd):
                        break  # rd overwritten
                    continue
                target = None
                if (v & 0xFFC00000) == 0x91000000:  # ADD imm (64, no shift)
                    target = page + ((v >> 10) & 0xFFF)
                elif (v & 0x3B000000) == 0x39000000:  # LDR/STR unsigned imm
                    size = v >> 30
                    if (v >> 26) & 1:  # SIMD&FP: scale also by opc bit
                        size |= ((v >> 23) & 1) << 2
                    target = page + (((v >> 10) & 0xFFF) << size)
                if target is not None:
                    idx.setdefault(target & MASK64, []).append(base + j * 4)
                    break
        self._xref_index = idx

    def xrefs(self, target):
        if self._xref_index is None:
            self._build_xref_index()
        return self._xref_index.get(target, [])

    def function_start(self, va, limit=0x4000):
        """Walk back to the PACIBSP / stack setup that opens a function."""
        i = self.text_index(va)
        if i is None:
            return None
        lo = max(0, i - limit // 4)
        for j in range(i, lo - 1, -1):
            w = self.words[j]
            if w == 0xD503237F:  # PACIBSP
                return self.text_va(j)
        return None

    def function_words(self, start, max_len=0x2000):
        """Instruction (va, word) pairs from `start` until the next PACIBSP."""
        i = self.text_index(start)
        out = []
        for j in range(i, min(i + max_len // 4, len(self.words))):
            w = self.words[j]
            if j > i and w == 0xD503237F:
                break
            out.append((self.text_va(j), w))
        return out

    def bl_targets(self, start, max_len=0x2000):
        out = []
        for va, w in self.function_words(start, max_len):
            if (w & 0xFC000000) == 0x94000000:
                out.append((va, (va + (sx(w & 0x3FFFFFF, 26) << 2)) & MASK64))
        return out

    def callers(self, target):
        """VAs of BL instructions that call `target`."""
        base = self.text[0]
        out = []
        words = self.words
        for i in range(len(words)):
            w = words[i]
            if (w & 0xFC000000) == 0x94000000:
                if ((base + i * 4 + (sx(w & 0x3FFFFFF, 26) << 2)) & MASK64) == target:
                    out.append(base + i * 4)
        return out


def _reads_reg(w, r):
    return ((w >> 5) & 31) == r or ((w >> 16) & 31) == r


# ---- decoders used by the rules -----------------------------------------

def decode_mem_imm(w):
    """LDR/STR (unsigned offset) of any size: returns
    (kind, size_bytes, rt, rn, offset) or None. kind is 'ldr' or 'str'."""
    if (w & 0x3B000000) != 0x39000000 or (w >> 26) & 1:
        return None
    size = w >> 30
    opc = (w >> 22) & 3
    kind = "str" if opc == 0 else "ldr"
    return kind, 1 << size, w & 31, (w >> 5) & 31, ((w >> 10) & 0xFFF) << size


def decode_mem_unscaled(w):
    """LDUR/STUR: (kind, size, rt, rn, offset) or None."""
    if (w & 0x3B200C00) != 0x38000000 or (w >> 26) & 1:
        return None
    size = w >> 30
    opc = (w >> 22) & 3
    kind = "str" if opc == 0 else "ldr"
    return kind, 1 << size, w & 31, (w >> 5) & 31, sx((w >> 12) & 0x1FF, 9)


def decode_mem_pair(w):
    """LDP/STP 64-bit signed offset: (kind, rt, rt2, rn, offset) or None."""
    if (w & 0xFFC00000) == 0xA9400000:
        kind = "ldp"
    elif (w & 0xFFC00000) == 0xA9000000:
        kind = "stp"
    else:
        return None
    return (kind, w & 31, (w >> 10) & 31, (w >> 5) & 31,
            sx((w >> 15) & 0x7F, 7) * 8)


def decode_add_imm(w):
    """ADD Xd, Xn, #imm: (rd, rn, imm) or None."""
    if (w & 0xFF800000) == 0x91000000:
        sh = 12 if (w >> 22) & 1 else 0
        return w & 31, (w >> 5) & 31, ((w >> 10) & 0xFFF) << sh
    return None


def decode_mov_imm(w):
    """MOVZ (32/64): (rd, imm) or None."""
    if (w & 0x7F800000) == 0x52800000:
        hw = (w >> 21) & 3
        return w & 31, ((w >> 5) & 0xFFFF) << (16 * hw)
    return None


def mem_accesses(words):
    """Yield (va, kind, size, rt, rn, offset) for every immediate load/store
    and pair in `words` ((va, word) pairs)."""
    for va, w in words:
        d = decode_mem_imm(w) or decode_mem_unscaled(w)
        if d:
            yield (va,) + d
            continue
        p = decode_mem_pair(w)
        if p:
            kind, rt, rt2, rn, off = p
            yield va, kind, 16, rt, rn, off
