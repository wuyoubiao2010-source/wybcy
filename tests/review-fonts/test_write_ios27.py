#!/usr/bin/env python3
"""Font Overwrite on iOS 27: the real write and read-back code runs against a
file on the Mac, with the kernel mapping replaced by a shared writable one.
Also checks which devices may use it."""
import pathlib, re, subprocess, tempfile

ROOT = pathlib.Path(__file__).resolve().parents[2]
SRC = (ROOT / "Cyanide/tweaks/font_overwrite.m").read_text()
CACHE = (ROOT / "Cyanide/utils/system_file_cache.m").read_text()
GATE = (ROOT / "Cyanide/ios27_availability.m").read_text()

assert "procmgr_" not in SRC, "no kernel process list on iOS 27"
assert "task_get_vm_map(task)" in CACHE and "task_self()" in CACHE
# The same devices as App Decrypt, which maps files the same way to read them.
assert re.search(r"LaraToolFonts\]\] \|\|\s*\[tool isEqualToString:.*LaraToolDecrypt\]\]\) &&\s*"
                 r"!TerminusDuoRemoteCallSupported\(\) && !TerminusA13LegacyDevice\(\)\) return kProcessA13;", GATE)
assert not re.search(r"lara\(LaraToolFonts\):", GATE)



def function(text, signature):
    start = text.index(signature)
    return text[start:text.index("\n}\n", start) + 3]


header = (ROOT / "Cyanide/utils/system_file_cache.h").read_text()
body = "\n".join([
    header[header.index("typedef NS_ENUM"):header.index("};") + 2],
    function(CACHE, "SystemFileCacheResult system_file_cache_write("),
    function(SRC, "static bool fontow_write_file_cache("),
])
# Scripts can't write system files; the iOS 17 page writer is gone.
for name in ("QuickLoader", "RepoTweaks"):
    assert "zero_system_file_page(path" not in (ROOT / f"Cyanide/tweaks/{name}.m").read_text()
assert "zero_system_file_page(" not in (ROOT / "Cyanide/utils/file.m").read_text()

HARNESS = r'''
#import <Foundation/Foundation.h>
#include <assert.h>
#include <fcntl.h>
#include <sys/mman.h>
#include <sys/stat.h>
#include <unistd.h>
struct VMEntryInfo { uint64_t start, end, object, offset; };
struct VMShmem { uint64_t port, remoteAddress, localAddress; bool used; };
static const char *gPath; static int gMode; static int gMaps;
static uint64_t gStart, gLen;
static uint64_t sfc_own_vm_map(void) { return 1; }
static bool sfc_entry_for(uint64_t m, uint64_t a, struct VMEntryInfo *o)
{ *o = (struct VMEntryInfo){ a, a + gLen, 7, 0 }; return true; }
// gMode 1: whole chunks don't map. 2: fail at the third page. 3: writes are lost.
static struct VMShmem vm_map_file_object_range(uint64_t obj, uint64_t off, uint64_t len)
{
    struct VMShmem s = {0}; size_t page = getpagesize();
    if (gMode && gMode != 3 && len > page) return s;
    if (gMode == 2 && off >= 2 * page) return s;
    int fd = open(gPath, O_RDWR);
    void *p = mmap(NULL, len, PROT_READ | PROT_WRITE, gMode == 3 ? MAP_PRIVATE : MAP_SHARED, fd, off);
    close(fd); assert(p != MAP_FAILED); gMaps++;
    s.localAddress = (uint64_t)p; s.used = true; return s;
}
static void vm_shmem_release(struct VMShmem *s, uint64_t len) { munmap((void *)s->localAddress, len); gMaps--; }
@@BODY@@
static NSData *fill(size_t n, int seed) { NSMutableData *d = [NSMutableData dataWithLength:n]; uint8_t *b = d.mutableBytes;
    for (size_t i = 0; i < n; i++) b[i] = (uint8_t)(i * 31 + i / 997 + seed) | 1; return d; }
int main(int c, char **v) { @autoreleasepool {
    NSString *path = @(v[1]); gPath = v[1];
    size_t page = getpagesize(), size = (1u << 20) * 2 + page * 3 + 123;
    gLen = (size + page - 1) & ~(page - 1);
    NSData *orig = fill(size, 1), *small = fill(700001, 9), *big = fill(size + 1, 3);
    NSString *why = nil; size_t at = 0;
#define RESET(m) do { [orig writeToFile:path atomically:NO]; gMode = m; why = nil; } while (0)
    for (int m = 0; m < 2; m++) {
        RESET(m); assert(fontow_write_file_cache(path, small, &why, &at) && at == 0);
        NSMutableData *want = [small mutableCopy]; want.length = size;
        assert([[NSData dataWithContentsOfFile:path] isEqual:want]);
        assert(fontow_write_file_cache(path, orig, &why, &at));
        assert([[NSData dataWithContentsOfFile:path] isEqual:orig]);
    }
    RESET(0); assert(!fontow_write_file_cache(path, big, &why, &at) && why && [[NSData dataWithContentsOfFile:path] isEqual:orig]);
    RESET(2); assert(!fontow_write_file_cache(path, small, &why, &at) && at == 2 * page);
    gMode = 0; assert(fontow_write_file_cache(path, orig, &why, &at) && [[NSData dataWithContentsOfFile:path] isEqual:orig]);
    RESET(3); assert(!fontow_write_file_cache(path, small, &why, &at) && [why containsString:@"new reader"]);
    assert(gMaps == 0);
} return 0; }
'''
with tempfile.TemporaryDirectory() as d:
    d = pathlib.Path(d)
    (d / "t.m").write_text(HARNESS.replace("@@BODY@@", body))
    subprocess.run(["xcrun", "--sdk", "macosx", "clang", "-fobjc-arc", "-fsanitize=address", "-Wno-unused",
                    str(d / "t.m"), "-framework", "Foundation", "-o", str(d / "t")], check=True)
    subprocess.run([str(d / "t"), str(d / "font.bin")], check=True, stdout=subprocess.DEVNULL)
print("PASS: Font Overwrite write, undo and read-back; same devices as App Decrypt")
