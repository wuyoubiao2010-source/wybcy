//
//  file_protection.h
//  Cyanide
//
//  Keeps a system file's data-protection class when it is replaced by a temp
//  file plus rename. A temp file this app creates gets the app's default class
//  (C: unreadable until first unlock). Files that daemons read at boot, such
//  as the MobileGestalt cache, are class D, so swapping in a class C copy makes
//  them unreadable before first unlock: MobileGestaltHelper then logged
//  "Operation not permitted", threw the cache away and rebuilt it (issue #28).
//

#pragma once

#include <fcntl.h>
#include <limits.h>
#include <stdbool.h>
#include <stdio.h>
#include <string.h>
#include <errno.h>
#include <unistd.h>
#include <sys/attr.h>
#include <sys/stat.h>

// The data-protection class of `path`, or of its folder when the file doesn't
// exist (a new file would take the folder's class), or -1 if unknown.
static inline int cy_protection_class_of(const char *path)
{
    // The fcntl class is the value open_dprotected_np() and copyfile() use.
    // ATTR_CMN_DATA_PROTECT_FLAGS can return a different flag encoding on
    // newer iOS (observed: 4 from getattrlist, class 3 from fcntl), so it is
    // only the fallback for paths that cannot be opened (directories, missing
    // files whose folder class a new file would inherit).
    int fd = open(path, O_RDONLY);
    if (fd >= 0) {
        int cls = fcntl(fd, F_GETPROTECTIONCLASS);
        close(fd);
        if (cls >= 0) return cls;
    }

    struct attrlist attrs = {0};
    attrs.bitmapcount = ATTR_BIT_MAP_COUNT;
    attrs.commonattr = ATTR_CMN_DATA_PROTECT_FLAGS;
    struct { u_int32_t length; u_int32_t flags; } __attribute__((aligned(4), packed)) buf = {0};

    if (getattrlist(path, &attrs, &buf, sizeof(buf), FSOPT_NOFOLLOW) == 0)
        return (int)buf.flags;
    if (errno != ENOENT)
        return -1;

    char dir[PATH_MAX];
    strlcpy(dir, path, sizeof(dir));
    char *slash = strrchr(dir, '/');
    if (!slash || slash == dir)
        return -1;
    *slash = '\0';
    if (getattrlist(dir, &attrs, &buf, sizeof(buf), 0) == 0 && buf.flags != 0)
        return (int)buf.flags;
    return -1;
}

// Gives the freshly created (still empty) temp file `fd` the class `cls`.
// Call it right after open, before writing. Returns false only if the class
// is known, differs and couldn't be set: the caller should then not install
// the file, since daemons might fail to read it before first unlock.
static inline bool cy_match_protection_class(int fd, int cls, const char *tag)
{
    if (cls <= 0)
        return true;
    int now = fcntl(fd, F_GETPROTECTIONCLASS);
    if (now == cls)
        return true;
    if (fcntl(fd, F_SETPROTECTIONCLASS, cls) != 0 || fcntl(fd, F_GETPROTECTIONCLASS) != cls) {
        printf("[%s] setting protection class %d (temp has %d) failed errno=%d\n", tag, cls, now, errno);
        return false;
    }
    printf("[%s] temp protection class %d -> %d (matches the original)\n", tag, now, cls);
    return true;
}

// Owner-settable BSD flags that make writes, xattr removal, replacement and
// directory changes fail with EPERM even after the owner and mode are widened.
// Root can clear the SF_ permission flags too, but this app only holds sandbox
// root tokens, not uid 0. Keep the original flags so every caller restores them.
static inline unsigned int cy_lock_flags_mask(void)
{
    return (unsigned int)(UF_IMMUTABLE | UF_APPEND);
}

// Saves the lock flags on `path` (without following a symlink) and clears
// them. On success *savedFlags holds the mask the caller must restore.
// Returns false if the path cannot be inspected or a flag is still present.
static inline bool cy_clear_lock_flags(const char *path, unsigned int *savedFlags)
{
    if (savedFlags) *savedFlags = 0;
    if (!path) return false;
    struct stat st = {0};
    if (lstat(path, &st) != 0) return false;
    const unsigned int lock = (unsigned int)(st.st_flags & cy_lock_flags_mask());
    if (savedFlags) *savedFlags = lock;
    if (lock == 0) return true;
    if (lchflags(path, st.st_flags & ~cy_lock_flags_mask()) != 0) return false;
    struct stat now = {0};
    return lstat(path, &now) == 0 &&
        (now.st_flags & cy_lock_flags_mask()) == 0;
}

// Puts back only the flags saved by cy_clear_lock_flags, leaving any other
// flags the filesystem or the process may have added in the meantime alone.
static inline bool cy_restore_lock_flags(const char *path, unsigned int savedFlags)
{
    if (!path) return false;
    const unsigned int lock = savedFlags & cy_lock_flags_mask();
    if (lock == 0) return true;
    struct stat st = {0};
    if (lstat(path, &st) != 0) return false;
    if ((st.st_flags & lock) == lock) return true;
    if (lchflags(path, st.st_flags | lock) != 0) return false;
    struct stat now = {0};
    return lstat(path, &now) == 0 && (now.st_flags & lock) == lock;
}
