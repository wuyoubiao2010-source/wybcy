#!/usr/bin/env python3
"""Immutable/append flags are cleared and restored around file writes.

The 3-App Limit removal path only widened the bundle's uid/gid/mode before
removexattr; app bundles carrying UF_IMMUTABLE / UF_APPEND therefore still
returned EPERM (issues #142 and #220). Supervision writes the same way.
"""
import pathlib
import subprocess
import tempfile

ROOT = pathlib.Path(__file__).resolve().parents[2]
CY = ROOT / "Cyanide"
HEADER = (CY / "tweaks/file_protection.h").read_text()

start = HEADER.index("// Owner-settable BSD flags")
HARNESS = r'''
#include <assert.h>
#include <fcntl.h>
#include <stdbool.h>
#include <stdint.h>
#include <stdio.h>
#include <string.h>
#include <sys/stat.h>
#include <unistd.h>
''' + HEADER[start:] + r'''
int main(int argc, char **argv) {
    const char *path = argv[1];
    int fd = open(path, O_CREAT | O_RDWR, 0644);
    assert(fd >= 0);
    close(fd);
    assert(chflags(path, UF_IMMUTABLE | UF_APPEND) == 0);
    struct stat st = {0};
    assert(lstat(path, &st) == 0);
    assert((st.st_flags & (UF_IMMUTABLE | UF_APPEND)) ==
           (UF_IMMUTABLE | UF_APPEND));
    assert(open(path, O_WRONLY) == -1);       // the flags really block the write
    unsigned int saved = 0;
    assert(cy_clear_lock_flags(path, &saved));
    assert((saved & (UF_IMMUTABLE | UF_APPEND)) ==
           (UF_IMMUTABLE | UF_APPEND));
    memset(&st, 0, sizeof(st));
    assert(lstat(path, &st) == 0);
    assert((st.st_flags & (UF_IMMUTABLE | UF_APPEND)) == 0);
    fd = open(path, O_WRONLY);                 // the unlock is real
    assert(fd >= 0);
    close(fd);
    assert(cy_restore_lock_flags(path, saved));
    memset(&st, 0, sizeof(st));
    assert(lstat(path, &st) == 0);
    assert((st.st_flags & (UF_IMMUTABLE | UF_APPEND)) ==
           (UF_IMMUTABLE | UF_APPEND));
    assert(cy_clear_lock_flags(path, &saved)); // keep cleanup possible
    assert(cy_clear_lock_flags(path, &saved)); // no flags left: still succeeds
    puts("lock flags ok");
    return 0;
}
'''

with tempfile.TemporaryDirectory() as td:
    td = pathlib.Path(td)
    target = td / "flagged"
    (td / "t.c").write_text(HARNESS)
    subprocess.run(["clang", "-Wall", "-Werror", str(td / "t.c"), "-o", str(td / "t")],
                   check=True)
    try:
        subprocess.run([str(td / "t"), str(target)], check=True)
    finally:
        if target.exists():
            # Do not leave an immutable test file behind after a failure.
            subprocess.run(["chflags", "nouchg,nouappnd", str(target)], check=False)

settings = (CY / "SettingsViewController.m").read_text()
remove = settings[
    settings.index("static BOOL pm_local_root_remove_app_xattr("):
    settings.index("NSArray<NSDictionary *> *settings_root_list_directory(")]
assert "cy_clear_lock_flags(cp, &clearedFlags)" in remove
assert "cy_restore_lock_flags(cp, clearedFlags)" in remove
assert "origLockFlags" in remove

supervision = (CY / "tweaks/supervision.m").read_text()
write = supervision[
    supervision.index("static bool sup_write_plist("):
    supervision.index("static SupervisionState sup_state_of(")]
assert "cy_clear_lock_flags(path.fileSystemRepresentation, &fileLockFlags)" in write
assert "cy_restore_lock_flags(path.fileSystemRepresentation, fileLockFlags)" in write
assert "cy_clear_lock_flags(dir, &dirLockFlags)" in write
assert "cy_restore_lock_flags(dir, dirLockFlags)" in write

print("removexattr lock flags ok")
