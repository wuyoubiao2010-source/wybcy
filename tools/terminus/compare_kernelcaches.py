#!/usr/bin/env python3
"""Can one build use another build's kernel profile?

usage: compare_kernelcaches.py <known kernelcache> <other kernelcache>

Both files must be decompressed (ipsw extract --kernel does that). Prints which
components differ, and exits 0 only if the load layout matches and
com.apple.kernel and every ANE driver are byte-for-byte the same.
"""
import bisect, collections, hashlib, struct, sys

LC_SEGMENT_64, LC_FILESET_ENTRY = 0x19, 0x80000035


def commands(data, base):
    offset = base + 32
    for _ in range(struct.unpack_from("<I", data, base + 16)[0]):
        cmd, size = struct.unpack_from("<II", data, offset)
        yield cmd, offset
        offset += size


def segments(data, base=0):
    for cmd, o in commands(data, base):
        if cmd == LC_SEGMENT_64:
            yield (data[o + 8:o + 24].rstrip(b"\0").decode(), *struct.unpack_from("<QQQQ", data, o + 24))


def entries(data):
    for cmd, o in commands(data, 0):
        if cmd == LC_FILESET_ENTRY:
            address, offset, name = struct.unpack_from("<QQI", data, o + 8)
            yield data[o + name:data.index(b"\0", o + name)].decode(), address, offset


known, other = (open(p, "rb").read() for p in sys.argv[1:3])
print("known", hashlib.sha256(known).hexdigest())
print("other", hashlib.sha256(other).hexdigest())
if (len(known) != len(other) or list(segments(known)) != list(segments(other)) or
        list(entries(known)) != list(entries(other))):
    sys.exit("DIFFERENT LAYOUT: do not share the profile")
owners = sorted((o, o + size, name) for name, _, base in entries(known)
                for seg, _, _, o, size in segments(known, base) if size and seg != "__LINKEDIT")
starts = [o[0] for o in owners]
changed = collections.Counter()
for page in range(0, len(known), 1024):
    if known[page:page + 1024] == other[page:page + 1024]:
        continue
    for i in range(page, min(page + 1024, len(known))):
        if known[i] != other[i]:
            k = bisect.bisect_right(starts, i) - 1
            changed[owners[k][2] if k >= 0 and i < owners[k][1] else "(metadata)"] += 1
for name, count in changed.most_common():
    print(f"{count:8} bytes  {name}")
core = [n for n in changed if n == "com.apple.kernel" or "ANE" in n]
if core:
    sys.exit("DIFFERENT KERNEL OR ANE DRIVER: do not share the profile: " + ", ".join(core))
print("SAME KERNEL AND ANE DRIVER")
