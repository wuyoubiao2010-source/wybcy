//
//  call_recording_sound.m
//  Cyanide
//
//  The audio-matched silence, CAF zeroing, decoded read-back check and
//  restore-only-if-silent guard follow Regitela by ichitaso
//  (https://github.com/ichitaso/Regitela, GPL-3.0). Regitela credits AirBeep
//  by LinkPass888 (GPL-3.0) and AirliftSilence by YiHoooong (MIT) for the
//  call-tone idea, file list and read-back check.
//

#import "call_recording_sound.h"
// Before file_protection.h: its inline helpers print, and only see the printf
// that also writes to the log when LogTextView.h comes first.
#import "../LogTextView.h"
#import "file_protection.h"
#import "../kexploit/kernel_session.h"
#import "../kexploit/vnode.h"
#import "../utils/sandbox.h"

#import <AVFoundation/AVFoundation.h>
#import <Foundation/Foundation.h>
#import <errno.h>
#import <fcntl.h>
#import <math.h>
#import <string.h>
#import <sys/clonefile.h>
#import <sys/stat.h>
#import <unistd.h>

static NSString * const kCRTargetDir =
    @"/var/mobile/Library/CallServices/Greetings/default";
static NSString * const kCRBackupDirName = @"CallRecordingSoundBackups";

typedef struct {
    __unsafe_unretained NSString *fileName;
    bool optional;
} CRSoundPayload;

static const CRSoundPayload kCRPayloads[] = {
    { @"StartDisclosureWithTone.m4a", false },
    { @"StartDisclosure.caf",         true  },
    { @"StopDisclosure.caf",          false },
};

// About two steps of 16-bit audio. AAC of digital silence decodes to exact
// zeros, so a real tone is far above this.
static const float kCRSilentPeakThreshold = 2.0f / 32768.0f;

static bool cr_write_all(int fd, const uint8_t *bytes, NSUInteger length)
{
    NSUInteger total = 0;
    while (total < length) {
        ssize_t written = write(fd, bytes + total, length - total);
        if (written < 0 && errno == EINTR) continue;
        if (written <= 0) {
            printf("[CALLREC] write failed at %lu/%lu errno=%d\n",
                   (unsigned long)total, (unsigned long)length, errno);
            return false;
        }
        total += (NSUInteger)written;
    }
    return true;
}

static bool cr_prepare_sandbox(void)
{
    if (check_sandbox_var_rw() == 0) {
        printf("[CALLREC] app sandbox already allows /private/var read/write\n");
        return true;
    }

    if (patch_sandbox_ext() == 0 && check_sandbox_var_rw() == 0) {
        printf("[CALLREC] sandbox ok via patch_sandbox_ext\n");
        return true;
    }

    printf("[CALLREC] could not unlock /private/var rw access\n");
    log_user("[CALLREC] Failed: /private/var read/write sandbox access is still denied.\n");
    return false;
}

static NSString *cr_backup_dir(void)
{
    NSArray<NSString *> *dirs = NSSearchPathForDirectoriesInDomains(NSApplicationSupportDirectory,
                                                                    NSUserDomainMask,
                                                                    YES);
    NSString *root = dirs.firstObject ?: NSHomeDirectory();
    return [root stringByAppendingPathComponent:kCRBackupDirName];
}

static NSString *cr_backup_path(NSString *fileName)
{
    return [cr_backup_dir() stringByAppendingPathComponent:
            [fileName stringByAppendingString:@".orig"]];
}

static NSString *cr_target_path(NSString *fileName)
{
    return [kCRTargetDir stringByAppendingPathComponent:fileName];
}

static NSString *cr_file_extension(NSString *fileName)
{
    return fileName.pathExtension.lowercaseString;
}

static NSString *cr_tone_temp_path(NSString *fileExtension)
{
    NSString *name = [NSString stringWithFormat:@"calltone-%@.%@",
                      [[NSUUID UUID] UUIDString], fileExtension];
    return [NSTemporaryDirectory() stringByAppendingPathComponent:name];
}

static void cr_remove_tone_temp(NSString *path)
{
    if (path.length) [[NSFileManager defaultManager] removeItemAtPath:path error:nil];
}

// Minimal CAF reader: finds 'desc' and 'data' and zeroes linear PCM samples.
// CAF integer PCM is always signed, so zero bytes are silence for integer and
// float. The container and every other chunk stay byte-for-byte unchanged.
static NSData *cr_caf_zeroed_pcm(NSData *data)
{
    if (data.length < 8) return nil;
    const uint8_t *bytes = data.bytes;
    if (memcmp(bytes, "caff", 4) != 0) return nil;

    bool isPCM = false;
    NSUInteger offset = 8;
    while (offset + 12 <= data.length) {
        const uint8_t *type = bytes + offset;
        uint64_t rawSize = 0;
        for (int i = 0; i < 8; i++)
            rawSize = (rawSize << 8) | bytes[offset + 4 + i];
        if (rawSize > INT64_MAX) return nil;
        int64_t size = (int64_t)rawSize;
        if (size < 0) return nil;

        NSUInteger body = offset + 12;
        if (memcmp(type, "desc", 4) == 0) {
            // mSampleRate (8) then mFormatID
            if (body + 32 > data.length) return nil;
            isPCM = memcmp(bytes + body + 8, "lpcm", 4) == 0;
        } else if (memcmp(type, "data", 4) == 0) {
            if (!isPCM) return nil;
            NSUInteger start = body + 4; // skip mEditCount
            NSUInteger end;
            if (rawSize > (uint64_t)(data.length - body)) end = data.length;
            else end = body + (NSUInteger)rawSize;
            if (start > end) return nil;
            NSMutableData *copy = [data mutableCopy];
            memset((uint8_t *)copy.mutableBytes + start, 0, end - start);
            return copy;
        }

        if (rawSize > (uint64_t)(data.length - body)) return nil;
        offset = body + (NSUInteger)rawSize;
    }
    return nil;
}

// Loudest sample in a file, decoded to float.
static bool cr_audio_peak(NSData *data, NSString *fileExtension,
                          float *outPeak, NSError **errorOut)
{
    if (data.length == 0) return false;
    NSString *path = cr_tone_temp_path(fileExtension);
    if (![data writeToFile:path options:NSDataWritingAtomic error:errorOut]) {
        cr_remove_tone_temp(path);
        return false;
    }
    @try {
        NSError *error = nil;
        AVAudioFile *file = [[AVAudioFile alloc]
            initForReading:[NSURL fileURLWithPath:path] error:&error];
        if (!file) {
            if (errorOut) *errorOut = error;
            return false;
        }
        AVAudioPCMBuffer *buffer = [[AVAudioPCMBuffer alloc]
            initWithPCMFormat:file.processingFormat frameCapacity:4096];
        if (!buffer || !buffer.floatChannelData) {
            if (errorOut) *errorOut = [NSError errorWithDomain:@"CyanideCallTone" code:1
                userInfo:@{ NSLocalizedDescriptionKey: @"Could not allocate an audio buffer." }];
            return false;
        }
        float peak = 0.0f;
        while (file.framePosition < file.length) {
            NSError *readError = nil;
            if (![file readIntoBuffer:buffer error:&readError]) {
                if (errorOut) *errorOut = readError;
                return false;
            }
            if (buffer.frameLength == 0) break;
            float * const *channels = buffer.floatChannelData;
            if (!channels) break;
            AVAudioChannelCount channelCount = buffer.format.channelCount;
            for (AVAudioChannelCount channel = 0; channel < channelCount; channel++) {
                const float *samples = channels[channel];
                for (AVAudioFrameCount index = 0; index < buffer.frameLength; index++) {
                    float value = fabsf(samples[index]);
                    if (value > peak) peak = value;
                }
            }
        }
        if (outPeak) *outPeak = peak;
        return true;
    } @finally {
        cr_remove_tone_temp(path);
    }
}

static bool cr_data_is_silent(NSData *data, NSString *fileExtension)
{
    float peak = 0.0f;
    NSError *error = nil;
    if (!cr_audio_peak(data, fileExtension, &peak, &error)) {
        log_user("[CALLREC] Could not decode %s audio: %s\n",
                 fileExtension.UTF8String,
                 error.localizedDescription.UTF8String ?: "unknown");
        return false;
    }
    return peak <= kCRSilentPeakThreshold;
}

static NSData *cr_render_silence(AVAudioFramePosition frames,
                                 NSDictionary *settings,
                                 NSString *fileExtension,
                                 NSError **errorOut)
{
    NSString *path = cr_tone_temp_path(fileExtension);
    @try {
        NSError *error = nil;
        AVAudioFile *output = [[AVAudioFile alloc]
            initForWriting:[NSURL fileURLWithPath:path]
                  settings:settings
              commonFormat:AVAudioPCMFormatFloat32
                 interleaved:NO
                       error:&error];
        if (!output) {
            if (errorOut) *errorOut = error;
            return nil;
        }
        AVAudioFrameCount chunk = 4096;
        AVAudioPCMBuffer *buffer = [[AVAudioPCMBuffer alloc]
            initWithPCMFormat:output.processingFormat frameCapacity:chunk];
        if (!buffer || !buffer.floatChannelData) {
            if (errorOut) *errorOut = [NSError errorWithDomain:@"CyanideCallTone" code:3
                userInfo:@{ NSLocalizedDescriptionKey: @"Could not allocate a silence buffer." }];
            return nil;
        }

        AVAudioFramePosition remaining = frames;
        while (remaining > 0) {
            AVAudioFrameCount count = (AVAudioFrameCount)
                MIN((AVAudioFramePosition)chunk, remaining);
            buffer.frameLength = count;
            for (AVAudioChannelCount channel = 0;
                 channel < output.processingFormat.channelCount; channel++)
                memset(buffer.floatChannelData[channel], 0, count * sizeof(float));
            if (![output writeFromBuffer:buffer error:&error]) {
                if (errorOut) *errorOut = error;
                return nil;
            }
            remaining -= count;
        }
        // Releasing the file finalises the container before it is read back.
        output = nil;
        NSData *data = [NSData dataWithContentsOfFile:path];
        if (data.length == 0) {
            if (errorOut) *errorOut = [NSError errorWithDomain:@"CyanideCallTone" code:4
                userInfo:@{ NSLocalizedDescriptionKey: @"The silence file was empty." }];
            return nil;
        }
        return data;
    } @finally {
        cr_remove_tone_temp(path);
    }
}

// Silence with the original's container, sample rate, channel count and
// duration. A linear PCM CAF is zeroed in place, so even its byte size stays
// the same. Anything else is re-encoded from silence with the original's
// settings; a CAF whose encoder isn't available here (Opus, for example)
// falls back to 16-bit PCM.
static NSData *cr_silence_matching(NSData *original, NSString *fileExtension,
                                   NSError **errorOut)
{
    if (original.length == 0) return nil;
    if ([fileExtension caseInsensitiveCompare:@"caf"] == NSOrderedSame) {
        NSData *zeroed = cr_caf_zeroed_pcm(original);
        if (zeroed) {
            printf("[CALLREC] Zeroed PCM samples in place (%lu bytes).\n",
                   (unsigned long)zeroed.length);
            return zeroed;
        }
    }

    NSString *path = cr_tone_temp_path(fileExtension);
    AVAudioFramePosition frames = 0;
    AVAudioFormat *format = nil;
    NSDictionary *settings = nil;
    @try {
        if (![original writeToFile:path options:NSDataWritingAtomic error:errorOut]) return nil;
        NSError *error = nil;
        AVAudioFile *file = [[AVAudioFile alloc]
            initForReading:[NSURL fileURLWithPath:path] error:&error];
        if (!file) {
            if (errorOut) *errorOut = error;
            return nil;
        }
        frames = file.length;
        format = file.processingFormat;
        settings = file.fileFormat.settings;
    } @finally {
        cr_remove_tone_temp(path);
    }
    if (frames <= 0 || !format || settings.count == 0) {
        if (errorOut) *errorOut = [NSError errorWithDomain:@"CyanideCallTone" code:5
            userInfo:@{ NSLocalizedDescriptionKey: @"The tone has no audio frames." }];
        return nil;
    }

    NSError *renderError = nil;
    NSData *silence = cr_render_silence(frames, settings, fileExtension, &renderError);
    if (!silence && [fileExtension caseInsensitiveCompare:@"caf"] == NSOrderedSame) {
        printf("[CALLREC] CAF encoder unavailable for this format; using 16-bit PCM.\n");
        NSDictionary *pcm16 = @{
            AVFormatIDKey: @(kAudioFormatLinearPCM),
            AVSampleRateKey: @(format.sampleRate),
            AVNumberOfChannelsKey: @(format.channelCount),
            AVLinearPCMBitDepthKey: @16,
            AVLinearPCMIsFloatKey: @NO,
            AVLinearPCMIsBigEndianKey: @NO,
        };
        silence = cr_render_silence(frames, pcm16, fileExtension, &renderError);
    }
    if (silence.length == 0) {
        if (errorOut) *errorOut = renderError;
        return nil;
    }
    printf("[CALLREC] Built %s silence, %lld frames at %.1f Hz.\n",
           fileExtension.UTF8String, (long long)frames, format.sampleRate);
    return silence;
}

static bool cr_ensure_backup_dir(void)
{
    NSError *error = nil;
    BOOL ok = [[NSFileManager defaultManager] createDirectoryAtPath:cr_backup_dir()
                                        withIntermediateDirectories:YES
                                                         attributes:nil
                                                              error:&error];
    if (!ok) {
        log_user("[CALLREC] Could not create backup dir: %s\n",
                 error.localizedDescription.UTF8String ?: "unknown");
        return false;
    }
    return true;
}

static bool cr_backup_original(NSString *fileName, NSData *original)
{
    if (!cr_ensure_backup_dir()) return false;

    NSString *backupPath = cr_backup_path(fileName);
    NSFileManager *fm = [NSFileManager defaultManager];
    if ([fm fileExistsAtPath:backupPath]) {
        printf("[CALLREC] backup already exists for %s\n", fileName.UTF8String);
        return true;
    }

    if (original.length == 0) {
        log_user("[CALLREC] No original %s to back up.\n", fileName.UTF8String);
        return false;
    }

    // The backup lives in the app's own folder and is gone after a reinstall,
    // while the silenced file stays. Backing that up as "the original" made a
    // later Restore write the silent file back and report success. Never save
    // a silent file as the original; Restore will report that there is none.
    if (cr_data_is_silent(original, cr_file_extension(fileName))) {
        log_user("[CALLREC] %s is already silent; not saving it as the original.\n",
                 fileName.UTF8String);
        return true;
    }

    NSError *error = nil;
    if (![original writeToFile:backupPath options:NSDataWritingAtomic error:&error]) {
        log_user("[CALLREC] Could not write backup for %s: %s\n",
                 fileName.UTF8String,
                 error.localizedDescription.UTF8String ?: "unknown");
        return false;
    }
    chmod(backupPath.UTF8String, 0600);
    log_user("[CALLREC] Backed up original %s (%lu bytes).\n",
             fileName.UTF8String, (unsigned long)original.length);
    return true;
}

static bool cr_vnode_chmod(const char *path, mode_t mode, const char *label)
{
    int ret = vnode_apfs_chmod(path, mode);
    if (ret != 0) {
        printf("[CALLREC] vnode chmod failed for %s path=%s mode=%o ret=%d\n",
               label, path, mode, ret);
        return false;
    }
    return true;
}

static bool cr_vnode_chown(const char *path, uid_t uid, gid_t gid, const char *label)
{
    int ret = vnode_apfs_chown(path, uid, gid);
    if (ret != 0) {
        printf("[CALLREC] vnode chown failed for %s path=%s uid=%u gid=%u ret=%d\n",
               label, path, uid, gid, ret);
        return false;
    }
    return true;
}

static BOOL cr_path_mode_is(const char *path, mode_t mode)
{
    struct stat st = {0};
    return stat(path, &st) == 0 && S_ISDIR(st.st_mode) &&
           (st.st_mode & 07777) == (mode & 07777);
}

// The flags that make a file refuse writing, deleting and replacing (EPERM) and
// that its owner may clear. A clone keeps them.
static const unsigned int kCRLockFlags = UF_IMMUTABLE | UF_APPEND;

static bool cr_clear_lock_flags(const char *path)
{
    struct stat st = {0};
    if (lstat(path, &st) != 0) return false;
    if (!(st.st_flags & kCRLockFlags)) return true;
    return lchflags(path, st.st_flags & ~kCRLockFlags) == 0;
}

static void cr_log_file_state(const char *label, const char *path)
{
    struct stat st = {0};
    if (lstat(path, &st) != 0) {
        log_user("[CALLREC] %s: lstat errno=%d\n", label, errno);
        return;
    }
    log_user("[CALLREC] %s: flags=%#x uid=%u gid=%u mode=%o class=%d\n", label,
             st.st_flags, st.st_uid, st.st_gid, st.st_mode & 07777, cy_protection_class_of(path));
}

// Also removes a locked temp file left behind by an earlier attempt.
static void cr_remove_temp(const char *tmp)
{
    if (unlink(tmp) == 0 || errno == ENOENT) return;
    int first = errno;
    (void)cr_clear_lock_flags(tmp);
    if (unlink(tmp) != 0)
        log_user("[CALLREC] WARNING: could not remove the temp file (errno=%d, then %d).\n", first, errno);
}

// An empty temp file next to `targetPath`, or -1. iOS can refuse to give a file
// this app creates the original's data-protection class; a clone starts with it
// (OTA's writer relies on the same thing), so a new file is only the fallback.
static int cr_open_temp(NSString *targetPath, NSString *tmpPath, bool existed,
                        mode_t finalMode, int wantedClass)
{
    const char *name = targetPath.lastPathComponent.UTF8String;
    const char *tmp = tmpPath.UTF8String;
    cr_remove_temp(tmp);

    if (existed) {
        if (clonefile(targetPath.UTF8String, tmp, CLONE_NOFOLLOW) == 0) {
            // The clone is ours but keeps the original's lock flags and its
            // mode, which may be read-only.
            if (!cr_clear_lock_flags(tmp))
                log_user("[CALLREC] Could not unlock the clone of %s (errno=%d).\n", name, errno);
            (void)fchmodat(AT_FDCWD, tmp, finalMode | S_IRUSR | S_IWUSR, AT_SYMLINK_NOFOLLOW);
            int fd = open(tmp, O_WRONLY | O_CLOEXEC | O_NOFOLLOW);
            if (fd >= 0 && ftruncate(fd, 0) == 0) return fd;
            log_user("[CALLREC] The clone of %s can't be written (errno=%d); creating a new file.\n",
                     name, errno);
            if (fd >= 0) close(fd);
            cr_log_file_state("original", targetPath.UTF8String);
            cr_log_file_state("clone", tmp);
            cr_remove_temp(tmp);
        } else {
            log_user("[CALLREC] Could not clone %s (errno=%d); creating a new file.\n", name, errno);
        }
    }

    if (wantedClass > 0) {
        int fd = open_dprotected_np(tmp, O_WRONLY | O_CREAT | O_EXCL | O_CLOEXEC, wantedClass, 0, 0644);
        if (fd >= 0) return fd;
        printf("[CALLREC] open_dprotected_np(class %d) failed for %s errno=%d; trying plain open\n",
               wantedClass, name, errno);
    }

    int fd = open(tmp, O_WRONLY | O_CREAT | O_EXCL | O_CLOEXEC, 0644);
    if (fd < 0) log_user("[CALLREC] open temp failed for %s errno=%d.\n", name, errno);
    return fd;
}

static bool cr_write_data_to_target(NSData *data, NSString *targetPath)
{
    if (data.length == 0) return false;

    NSFileManager *fm = [NSFileManager defaultManager];
    NSError *mkdirError = nil;
    if (![fm createDirectoryAtPath:kCRTargetDir
       withIntermediateDirectories:YES
                        attributes:nil
                             error:&mkdirError]) {
        log_user("[CALLREC] Could not create target dir: %s\n",
                 mkdirError.localizedDescription.UTF8String ?: "unknown");
        return false;
    }

    struct stat dirStat = {0};
    if (stat(kCRTargetDir.UTF8String, &dirStat) != 0) {
        log_user("[CALLREC] stat target dir failed errno=%d.\n", errno);
        return false;
    }

    struct stat fileStat = {0};
    bool existed = (stat(targetPath.UTF8String, &fileStat) == 0);
    mode_t finalMode = existed ? (fileStat.st_mode & 07777) : 0644;
    uid_t finalUid = existed ? fileStat.st_uid : dirStat.st_uid;
    gid_t finalGid = existed ? fileStat.st_gid : dirStat.st_gid;

    // When the directory is owned by root (or another user), u+w/u+x does
    // nothing for this process: open the directory for other users instead,
    // and restore its exact mode afterwards (as OTA's writer does).
    mode_t writableDirMode = (dirStat.st_uid != getuid())
        ? (dirStat.st_mode | S_IWOTH | S_IXOTH)
        : (dirStat.st_mode | S_IWUSR | S_IXUSR);
    bool dirModeChanged = ((writableDirMode & 07777) != (dirStat.st_mode & 07777));
    if (dirModeChanged) {
        // vnode_apfs_chmod can apply a mode yet report failure. The stat below
        // decides; if the widening did not land, put the old mode back too.
        (void)cr_vnode_chmod(kCRTargetDir.UTF8String, writableDirMode, "CallServices dir writable");
        if (!cr_path_mode_is(kCRTargetDir.UTF8String, writableDirMode)) {
            (void)cr_vnode_chmod(kCRTargetDir.UTF8String, dirStat.st_mode, "CallServices dir restore after failed widen");
            if (!cr_path_mode_is(kCRTargetDir.UTF8String, dirStat.st_mode))
                log_user("[CALLREC] WARNING: target directory mode could not be restored after a failed widen.\n");
            return false;
        }
    }

    NSString *tmpName = [NSString stringWithFormat:@".%@.cyanide.tmp",
                         targetPath.lastPathComponent];
    NSString *tmpPath = [kCRTargetDir stringByAppendingPathComponent:tmpName];

    bool ok = false;
    int fd = -1;
    bool unlocked = false;
    unsigned int lockFlags = 0;
    do {
        int wantedClass = cy_protection_class_of(targetPath.UTF8String);
        fd = cr_open_temp(targetPath, tmpPath, existed, finalMode, wantedClass);
        if (fd < 0) break;
        if (!cy_match_protection_class(fd, wantedClass, "CALLREC")) {
            log_user("[CALLREC] %s left unchanged: iOS gave the new file protection class %d instead of %d.\n",
                     targetPath.lastPathComponent.UTF8String, fcntl(fd, F_GETPROTECTIONCLASS), wantedClass);
            break;
        }

        if (!cr_write_all(fd, data.bytes, data.length)) break;
        if (fsync(fd) != 0) {
            printf("[CALLREC] fsync temp failed errno=%d\n", errno);
            break;
        }
        if (close(fd) != 0) {
            printf("[CALLREC] close temp failed errno=%d\n", errno);
            fd = -1;
            break;
        }
        fd = -1;

        if (!cr_vnode_chown(tmpPath.UTF8String, finalUid, finalGid, "payload temp")) break;
        if (!cr_vnode_chmod(tmpPath.UTF8String, S_IFREG | finalMode, "payload temp")) break;

        // A locked original can't be replaced either. Its lock goes back on
        // whatever ends up there: the new file, or the original on failure.
        struct stat now = {0};
        if (lstat(targetPath.UTF8String, &now) == 0) lockFlags = now.st_flags & kCRLockFlags;
        if (lockFlags) {
            if (lchflags(targetPath.UTF8String, now.st_flags & ~lockFlags) != 0) {
                log_user("[CALLREC] %s is locked (flags=%#x) and could not be unlocked (errno=%d).\n",
                         targetPath.lastPathComponent.UTF8String, now.st_flags, errno);
                break;
            }
            unlocked = true;
            log_user("[CALLREC] %s was locked (flags=%#x); unlocked to replace it.\n",
                     targetPath.lastPathComponent.UTF8String, now.st_flags);
        }
        if (rename(tmpPath.UTF8String, targetPath.UTF8String) != 0) {
            log_user("[CALLREC] rename into place failed for %s errno=%d.\n",
                     targetPath.lastPathComponent.UTF8String, errno);
            cr_log_file_state("original", targetPath.UTF8String);
            break;
        }

        printf("[CALLREC] wrote %lu bytes to %s existed=%d uid=%u gid=%u mode=%o\n",
               (unsigned long)data.length,
               targetPath.UTF8String,
               existed,
               finalUid,
               finalGid,
               finalMode);
        ok = true;
    } while (0);

    if (fd >= 0) close(fd);
    if (!ok) cr_remove_temp(tmpPath.UTF8String);
    if (unlocked) {
        struct stat now = {0};
        if (lstat(targetPath.UTF8String, &now) != 0 ||
            lchflags(targetPath.UTF8String, now.st_flags | lockFlags) != 0)
            log_user("[CALLREC] WARNING: could not lock %s again (errno=%d).\n",
                     targetPath.lastPathComponent.UTF8String, errno);
    }
    if (dirModeChanged) {
        (void)cr_vnode_chmod(kCRTargetDir.UTF8String, dirStat.st_mode, "CallServices dir restore");
        if (!cr_path_mode_is(kCRTargetDir.UTF8String, dirStat.st_mode)) {
            log_user("[CALLREC] WARNING: target directory mode could not be restored; it may stay writable.\n");
            ok = false;
        }
    }
    return ok;
}

// Reads the installed file back: it must be exactly the bytes written, and
// (when silencing) it must decode to silence. Catches a half-written or
// wrongly encoded tone instead of reporting success from the write alone.
static bool cr_verify_written_data(NSData *expected, NSString *targetPath,
                                   NSString *fileName, bool expectSilence)
{
    NSError *error = nil;
    NSData *actual = [NSData dataWithContentsOfFile:targetPath options:0 error:&error];
    if (actual.length == 0) {
        log_user("[CALLREC] Read-back of %s failed: %s\n",
                 fileName.UTF8String,
                 error.localizedDescription.UTF8String ?: "empty file");
        return false;
    }
    if (![actual isEqualToData:expected]) {
        log_user("[CALLREC] Read-back of %s does not match the bytes written.\n",
                 fileName.UTF8String);
        return false;
    }
    if (!expectSilence) return true;

    float peak = 0.0f;
    NSError *audioError = nil;
    if (!cr_audio_peak(actual, cr_file_extension(fileName), &peak, &audioError)) {
        log_user("[CALLREC] Read-back of %s could not be decoded: %s\n",
                 fileName.UTF8String,
                 audioError.localizedDescription.UTF8String ?: "unknown");
        return false;
    }
    if (peak > kCRSilentPeakThreshold) {
        log_user("[CALLREC] Read-back of %s is not silent (peak %.6f).\n",
                 fileName.UTF8String, peak);
        return false;
    }
    printf("[CALLREC] Verified %s: %lu bytes, decoded peak %.6f.\n",
           fileName.UTF8String, (unsigned long)actual.length, peak);
    return true;
}

static bool cr_disable_payloads(void)
{
    bool ok = true;
    NSFileManager *fm = [NSFileManager defaultManager];
    size_t count = sizeof(kCRPayloads) / sizeof(kCRPayloads[0]);
    for (size_t i = 0; i < count; i++) {
        const CRSoundPayload *payload = &kCRPayloads[i];
        NSString *fileName = payload->fileName;
        NSString *targetPath = cr_target_path(fileName);
        if (![fm fileExistsAtPath:targetPath]) {
            if (payload->optional) {
                log_user("[CALLREC] Optional %s is not on this iOS; skipped.\n",
                         fileName.UTF8String);
            } else {
                log_user("[CALLREC] %s is missing; nothing to silence.\n",
                         fileName.UTF8String);
                ok = false;
            }
            continue;
        }

        NSError *readError = nil;
        NSData *current = [NSData dataWithContentsOfFile:targetPath options:0 error:&readError];
        if (current.length == 0) {
            log_user("[CALLREC] Could not read %s: %s\n",
                     fileName.UTF8String,
                     readError.localizedDescription.UTF8String ?: "empty file");
            ok = false;
            continue;
        }

        NSString *extension = cr_file_extension(fileName);
        if (cr_data_is_silent(current, extension)) {
            log_user("[CALLREC] %s is already silent; left as is.\n",
                     fileName.UTF8String);
            continue;
        }

        if (!cr_backup_original(fileName, current)) {
            ok = false;
            continue;
        }

        NSError *silenceError = nil;
        NSData *silent = cr_silence_matching(current, extension, &silenceError);
        if (silent.length == 0) {
            log_user("[CALLREC] Could not build silence for %s: %s\n",
                     fileName.UTF8String,
                     silenceError.localizedDescription.UTF8String ?: "unknown");
            ok = false;
            continue;
        }
        if (!cr_write_data_to_target(silent, targetPath)) {
            ok = false;
            continue;
        }
        if (!cr_verify_written_data(silent, targetPath, fileName, true)) {
            log_user("[CALLREC] Putting the original %s back after the failed check.\n",
                     fileName.UTF8String);
            if (!cr_write_data_to_target(current, targetPath))
                log_user("[CALLREC] WARNING: rollback of %s failed; its backup is kept.\n",
                         fileName.UTF8String);
            ok = false;
            continue;
        }
        log_user("[CALLREC] Silenced %s (%lu bytes).\n",
                 fileName.UTF8String, (unsigned long)silent.length);
    }
    return ok;
}

static bool cr_restore_one(const CRSoundPayload *payload, NSString *backupPath)
{
    NSString *fileName = payload->fileName;
    NSString *targetPath = cr_target_path(fileName);
    NSError *error = nil;
    NSData *current = [NSData dataWithContentsOfFile:targetPath options:0 error:&error];
    if (current.length == 0) {
        if (payload->optional) {
            log_user("[CALLREC] Optional %s is not present; skipped.\n", fileName.UTF8String);
            return true;
        }
        log_user("[CALLREC] Could not read current %s: %s\n",
                 fileName.UTF8String,
                 error.localizedDescription.UTF8String ?: "empty file");
        return false;
    }

    NSString *extension = cr_file_extension(fileName);
    // Only a tone that is still silent is ours to replace. If iOS rebuilt a
    // newer original after an update or a language change, leave it alone.
    if (!cr_data_is_silent(current, extension)) {
        log_user("[CALLREC] %s is not silent (probably a newer original); left unchanged.\n",
                 fileName.UTF8String);
        return true;
    }

    NSData *backup = [NSData dataWithContentsOfFile:backupPath options:0 error:&error];
    if (backup.length == 0) {
        log_user("[CALLREC] No usable original backup for %s; leaving the silenced file unchanged.\n",
                 fileName.UTF8String);
        return false;
    }
    if (cr_data_is_silent(backup, extension)) {
        log_user("[CALLREC] The backup for %s is itself silent; refusing to restore it as the original.\n",
                 fileName.UTF8String);
        return false;
    }
    if (!cr_write_data_to_target(backup, targetPath)) return false;
    if (!cr_verify_written_data(backup, targetPath, fileName, false)) {
        log_user("[CALLREC] Putting the silenced %s back after the failed restore check.\n",
                 fileName.UTF8String);
        if (!cr_write_data_to_target(current, targetPath))
            log_user("[CALLREC] WARNING: rollback of %s failed; its backup is kept.\n",
                     fileName.UTF8String);
        return false;
    }
    log_user("[CALLREC] Restored original %s (%lu bytes).\n",
             fileName.UTF8String, (unsigned long)backup.length);
    return true;
}

static bool cr_restore_payloads(void)
{
    bool ok = true;
    size_t count = sizeof(kCRPayloads) / sizeof(kCRPayloads[0]);
    for (size_t i = 0; i < count; i++) {
        if (!cr_restore_one(&kCRPayloads[i], cr_backup_path(kCRPayloads[i].fileName)))
            ok = false;
    }
    return ok;
}

bool call_recording_sound_set_disabled(bool disabled)
{
    if (!kernel_session_ready()) {
        printf("[CALLREC] refusing file edit: KRW is not active/recovered\n");
        log_user("[CALLREC] Failed: kernel recovery is not active. Run the chain first.\n");
        return false;
    }

    if (!cr_prepare_sandbox()) return false;

    if (disabled) {
        log_user("[CALLREC] WARNING: this modifies CallServices system files under /var/mobile/Library/CallServices/Greetings/default.\n");
        log_user("[CALLREC] Legal note: disclosure sounds may be required by consent, notification, or privacy laws where you live. You are responsible for your use.\n");
    }
    log_user("[CALLREC] %s call-recording disclosure sounds.\n",
             disabled ? "Silencing" : "Restoring");
    bool ok = disabled ? cr_disable_payloads() : cr_restore_payloads();
    log_user("%s Call recording disclosure sound %s.\n",
             ok ? "[OK]" : "[WARN]",
             disabled ? (ok ? "silenced" : "silence incomplete")
                      : (ok ? "restored" : "restore incomplete"));
    return ok;
}
