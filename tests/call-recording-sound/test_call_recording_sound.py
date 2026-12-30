#!/usr/bin/env python3
"""Call Recording Sound swaps real files here: through a clone, and never with the wrong protection class."""
import os, pathlib, stat, subprocess, tempfile
ROOT = pathlib.Path(__file__).resolve().parents[2]
SRC = (ROOT / "Cyanide/tweaks/call_recording_sound.m").read_text(encoding="utf-8")
# The helpers in file_protection.h only reach the log when printf is the log's.
assert SRC.index('#import "../LogTextView.h"') < SRC.index('#import "file_protection.h"')

STUBS = r'''
#import <Foundation/Foundation.h>
#include <fcntl.h>
#include <stdbool.h>
#include <sys/clonefile.h>
#include <sys/stat.h>
#include <unistd.h>
void log_user(const char *f, ...) { va_list a; va_start(a, f); vfprintf(stdout, f, a); va_end(a); }
static bool kernel_session_ready(void) { return true; }
static int check_sandbox_var_rw(void) { return 0; }
static int patch_sandbox_ext(void) { return -1; }
static int vnode_apfs_chmod(const char *p, mode_t m) { return chmod(p, m & 07777); }
static int vnode_apfs_chown(const char *p, uid_t u, gid_t g) { return chown(p, u, g); }
// macOS has no data-protection classes. Like the phone: the original is class 4,
// its clone too, and a file this app creates is class 3 whatever it asks for.
static ino_t gCloned;
static int t_clone(const char *s, const char *d, int f) {
    if (getenv("NOCLONE")) { errno = EPERM; return -1; }
    int r = clonefile(s, d, f); struct stat st;
    if (r == 0 && lstat(d, &st) == 0) gCloned = st.st_ino;
    return r;
}
static int t_class(int fd) { struct stat st; fstat(fd, &st); return st.st_ino == gCloned || getenv("ANYCLASS") ? 4 : 3; }
static int cy_protection_class_of(const char *p) { return 4; }
static bool cy_match_protection_class(int fd, int cls, const char *tag) { return t_class(fd) == cls; }
static int t_rename(const char *a, const char *b) { if (getenv("NORENAME")) { errno = EPERM; return -1; } return rename(a, b); }
#define rename t_rename
#define clonefile t_clone
#define open_dprotected_np(p, f, c, d, m) open(p, f, m)
'''
MAIN = r'''
int main(int c, char **v) { @autoreleasepool {
    bool ok = cr_write_data_to_target([@"silent" dataUsingEncoding:NSUTF8StringEncoding], @(v[1]));
    printf("ok=%d\n", ok);
} }'''
with tempfile.TemporaryDirectory() as t:
    t = pathlib.Path(t).resolve()
    folder = t / "default"; folder.mkdir()
    target = folder / "StopDisclosure.caf"
    code = SRC.replace("/var/mobile/Library/CallServices/Greetings/default", str(folder))
    code = "\n".join(l for l in code.split("\n") if not l.startswith('#import "'))
    code = code.replace("fcntl(fd, F_GETPROTECTIONCLASS)", "t_class(fd)")
    (t / "m.m").write_text(STUBS + code + MAIN, encoding="utf-8")
    subprocess.run(["xcrun", "clang", "-Wno-everything", "-fobjc-arc", "-framework", "Foundation", "-framework", "AVFoundation", t / "m.m", "-o", t / "crtest"], check=True)

    def run(**env):
        out = subprocess.run([t / "crtest", target], capture_output=True, text=True, check=True, env=env).stdout
        assert [p.name for p in folder.iterdir()] in ([target.name], []), "temp file left behind"
        return out
    def reset(mode=0o644):
        target.unlink(missing_ok=True); target.write_bytes(b"original, longer than the new sound"); target.chmod(mode)
        return target.stat().st_ino

    for mode in (0o644, 0o444, 0o640):              # also a read-only original
        inode = reset(mode); out = run()
        assert "ok=1" in out, out
        assert target.read_bytes() == b"silent"     # nothing of the longer original left
        assert target.stat().st_mode & 0o7777 == mode and target.stat().st_ino != inode

    inode = reset(); out = run(NOCLONE="1")         # no clone and the wrong class: unchanged, and it says why
    assert "ok=0" in out and target.stat().st_ino == inode and target.read_bytes().startswith(b"original")
    assert "Could not clone StopDisclosure.caf (errno=1)" in out
    assert "left unchanged: iOS gave the new file protection class 3 instead of 4" in out

    reset(); assert "ok=1" in run(NOCLONE="1", ANYCLASS="1"); assert target.read_bytes() == b"silent"
    target.unlink(); assert "ok=1" in run(ANYCLASS="1"); assert target.read_bytes() == b"silent"

    # A locked original (seen on a phone: its clone could not be written or deleted).
    temp = folder / ".StopDisclosure.caf.cyanide.tmp"
    try:
        for leftover in (False, True):              # also with the locked clone an older build left
            inode = reset(); os.chflags(target, stat.UF_IMMUTABLE)
            if leftover: temp.write_bytes(b"old"); os.chflags(temp, stat.UF_IMMUTABLE)
            out = run()
            assert "ok=1" in out and "was locked (flags=0x2)" in out, out
            assert target.read_bytes() == b"silent" and target.stat().st_ino != inode
            assert target.stat().st_flags & stat.UF_IMMUTABLE       # locked again
            os.chflags(target, 0)
        inode = reset(); os.chflags(target, stat.UF_IMMUTABLE)
        assert "ok=0" in run(NOCLONE="1")           # a failure leaves the original and its lock
        assert target.stat().st_ino == inode and target.stat().st_flags & stat.UF_IMMUTABLE
        assert "ok=0" in run(NORENAME="1")
        assert target.stat().st_ino == inode and target.stat().st_flags & stat.UF_IMMUTABLE
    finally:
        for p in (target, temp):
            if p.exists(): os.chflags(p, 0)

    reset(); folder.chmod(0o555)                    # a locked folder is opened, then closed again
    try:
        assert "ok=1" in run(); assert folder.stat().st_mode & 0o7777 == 0o555
    finally:
        folder.chmod(0o755)

    # A link in place of the original: its target must not be touched.
    other = t / "other"; other.write_bytes(b"other"); other.chmod(0o400)
    target.unlink(); target.symlink_to(other)
    assert "ok=1" in run(ANYCLASS="1")
    assert other.read_bytes() == b"other" and other.stat().st_mode & 0o777 == 0o400 and not target.is_symlink()
print("call recording sound ok")
