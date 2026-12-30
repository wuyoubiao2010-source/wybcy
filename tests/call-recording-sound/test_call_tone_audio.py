#!/usr/bin/env python3
"""Call Recording Sound builds matched silence, verifies it, and restores only its own silence."""
import pathlib
import subprocess
import tempfile

ROOT = pathlib.Path(__file__).resolve().parents[2]
SRC = (ROOT / "Cyanide/tweaks/call_recording_sound.m").read_text(encoding="utf-8")
TARGET = "/var/mobile/Library/CallServices/Greetings/default"

assert "pathForResource" not in SRC and "cr_payload_data" not in SRC
assert '{ @"StartDisclosure.caf",         true  },' in SRC
assert "if (!cr_verify_written_data(silent, targetPath, fileName, true))" in SRC
assert 'if (![actual isEqualToData:expected])' in SRC
assert "if (peak > kCRSilentPeakThreshold)" in SRC
assert "if (!cr_data_is_silent(current, extension))" in SRC

STUBS = r'''
#import <AVFoundation/AVFoundation.h>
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
static ino_t gCloned;
static int t_clone(const char *s, const char *d, int f) {
    int r = clonefile(s, d, f); struct stat st;
    if (r == 0 && lstat(d, &st) == 0) gCloned = st.st_ino;
    return r;
}
static int t_class(int fd) { struct stat st; fstat(fd, &st); return st.st_ino == gCloned ? 4 : 3; }
static int cy_protection_class_of(const char *p) { (void)p; return 4; }
static bool cy_match_protection_class(int fd, int cls, const char *tag) {
    (void)tag; return t_class(fd) == cls;
}
#define clonefile t_clone
#define open_dprotected_np(p, f, c, d, m) open(p, f, m)
'''

MAIN = r'''
#define CHECK(cond, message) do { if (!(cond)) { \
    fprintf(stderr, "FAIL: %s\n", message); return 1; } } while (0)

static NSData *make_tone(NSString *ext, bool aac, double seconds, double frequency,
                         double sampleRate, AVAudioChannelCount channels)
{
    AVAudioFrameCount frames = (AVAudioFrameCount)(sampleRate * seconds);
    NSDictionary *settings;
    if (aac) {
        settings = @{
            AVFormatIDKey: @(kAudioFormatMPEG4AAC),
            AVSampleRateKey: @(sampleRate),
            AVNumberOfChannelsKey: @(channels),
            AVEncoderBitRateKey: @64000,
        };
    } else {
        settings = @{
            AVFormatIDKey: @(kAudioFormatLinearPCM),
            AVSampleRateKey: @(sampleRate),
            AVNumberOfChannelsKey: @(channels),
            AVLinearPCMBitDepthKey: @16,
            AVLinearPCMIsFloatKey: @NO,
            AVLinearPCMIsBigEndianKey: @NO,
        };
    }
    NSString *path = [NSTemporaryDirectory() stringByAppendingPathComponent:
        [NSString stringWithFormat:@"tone-%@.%@", [[NSUUID UUID] UUIDString], ext]];
    NSError *error = nil;
    AVAudioFile *file = [[AVAudioFile alloc] initForWriting:[NSURL fileURLWithPath:path]
        settings:settings commonFormat:AVAudioPCMFormatFloat32 interleaved:NO error:&error];
    if (!file) { fprintf(stderr, "audio create failed: %s\n", error.localizedDescription.UTF8String); exit(2); }
    AVAudioPCMBuffer *buffer = [[AVAudioPCMBuffer alloc]
        initWithPCMFormat:file.processingFormat frameCapacity:frames];
    buffer.frameLength = frames;
    for (AVAudioChannelCount channel = 0; channel < channels; channel++) {
        float *samples = buffer.floatChannelData[channel];
        for (AVAudioFrameCount i = 0; i < frames; i++)
            samples[i] = 0.25f * sinf((float)(2.0 * 3.14159265358979323846 * frequency * i / sampleRate));
    }
    if (![file writeFromBuffer:buffer error:&error]) {
        fprintf(stderr, "audio write failed: %s\n", error.localizedDescription.UTF8String); exit(2);
    }
    file = nil;
    NSData *data = [NSData dataWithContentsOfFile:path];
    [[NSFileManager defaultManager] removeItemAtPath:path error:nil];
    if (data.length == 0) { fprintf(stderr, "empty test tone\n"); exit(2); }
    return data;
}

static bool audio_info(NSData *data, NSString *ext, AVAudioFramePosition *frames,
                       double *rate, AVAudioChannelCount *channels)
{
    NSString *path = [NSTemporaryDirectory() stringByAppendingPathComponent:
        [NSString stringWithFormat:@"info-%@.%@", [[NSUUID UUID] UUIDString], ext]];
    if (![data writeToFile:path atomically:YES]) return false;
    NSError *error = nil;
    AVAudioFile *file = [[AVAudioFile alloc] initForReading:[NSURL fileURLWithPath:path] error:&error];
    if (!file) { [[NSFileManager defaultManager] removeItemAtPath:path error:nil]; return false; }
    if (frames) *frames = file.length;
    if (rate) *rate = file.processingFormat.sampleRate;
    if (channels) *channels = file.processingFormat.channelCount;
    file = nil;
    [[NSFileManager defaultManager] removeItemAtPath:path error:nil];
    return true;
}

static NSData *read_file(NSString *path)
{
    return [NSData dataWithContentsOfFile:path options:0 error:nil];
}

static bool write_file(NSString *path, NSData *data)
{
    return [data writeToFile:path options:NSDataWritingAtomic error:nil];
}

int main(int argc, char **argv) { @autoreleasepool {
    if (argc != 3) return 2;
    NSString *dir = [NSString stringWithUTF8String:argv[1]];
    NSString *backupDir = [NSString stringWithUTF8String:argv[2]];
    NSString *m4aPath = [dir stringByAppendingPathComponent:@"StartDisclosureWithTone.m4a"];
    NSString *optionalPath = [dir stringByAppendingPathComponent:@"StartDisclosure.caf"];
    NSString *stopPath = [dir stringByAppendingPathComponent:@"StopDisclosure.caf"];

    // Distinct sample rates, channel counts and durations: the generated
    // silence must keep all three, not just last a similar time.
    NSData *m4a = make_tone(@"m4a", true, 0.25, 440.0, 44100.0, 2);
    NSData *optionalTone = make_tone(@"caf", false, 0.20, 660.0, 22050.0, 2);
    NSData *stop = make_tone(@"caf", false, 0.30, 880.0, 11025.0, 1);
    NSData *newStop = make_tone(@"caf", false, 0.35, 1100.0, 11025.0, 1);
    CHECK(write_file(m4aPath, m4a) && write_file(optionalPath, optionalTone) &&
          write_file(stopPath, stop), "fixture write");
    CHECK(!cr_data_is_silent(m4a, @"m4a") && !cr_data_is_silent(optionalTone, @"caf") &&
          !cr_data_is_silent(stop, @"caf"), "fixtures are audible");

    AVAudioFramePosition m4aFrames = 0, optionalFrames = 0, stopFrames = 0;
    double m4aRate = 0, optionalRate = 0, stopRate = 0;
    AVAudioChannelCount m4aChannels = 0, optionalChannels = 0, stopChannels = 0;
    CHECK(audio_info(m4a, @"m4a", &m4aFrames, &m4aRate, &m4aChannels), "m4a info");
    CHECK(audio_info(optionalTone, @"caf", &optionalFrames, &optionalRate, &optionalChannels), "caf info");
    CHECK(audio_info(stop, @"caf", &stopFrames, &stopRate, &stopChannels), "stop info");

    CHECK(cr_disable_payloads(), "silence all three tones");
    NSData *silentM4a = read_file(m4aPath), *silentOptional = read_file(optionalPath),
           *silentStop = read_file(stopPath);
    CHECK(cr_data_is_silent(silentM4a, @"m4a") && cr_data_is_silent(silentOptional, @"caf") &&
          cr_data_is_silent(silentStop, @"caf"), "all tones decode silent");

    AVAudioFramePosition f = 0; double r = 0; AVAudioChannelCount c = 0;
    CHECK(audio_info(silentM4a, @"m4a", &f, &r, &c) && f == m4aFrames && r == m4aRate &&
          c == m4aChannels, "m4a silence matches duration, rate and channels");
    CHECK(audio_info(silentOptional, @"caf", &f, &r, &c) && f == optionalFrames &&
          r == optionalRate && c == optionalChannels, "optional CAF silence matches original");
    CHECK(audio_info(silentStop, @"caf", &f, &r, &c) && f == stopFrames && r == stopRate &&
          c == stopChannels, "stop CAF silence matches original");
    CHECK(silentOptional.length == optionalTone.length && silentStop.length == stop.length,
          "linear PCM CAF is zeroed in place without changing its size");

    NSString *m4aBackup = [backupDir stringByAppendingPathComponent:@"StartDisclosureWithTone.m4a.orig"];
    NSString *optionalBackup = [backupDir stringByAppendingPathComponent:@"StartDisclosure.caf.orig"];
    NSString *stopBackup = [backupDir stringByAppendingPathComponent:@"StopDisclosure.caf.orig"];
    CHECK([read_file(m4aBackup) isEqualToData:m4a] &&
          [read_file(optionalBackup) isEqualToData:optionalTone] &&
          [read_file(stopBackup) isEqualToData:stop], "originals are backed up");

    // Already silenced files are not rewritten or backed up again.
    struct stat before = {0}, after = {0};
    CHECK(lstat(m4aPath.UTF8String, &before) == 0, "stat silent m4a");
    CHECK(cr_disable_payloads(), "second silence is a no-op");
    CHECK(lstat(m4aPath.UTF8String, &after) == 0 && before.st_ino == after.st_ino,
          "already silent m4a was not rewritten");

    // A backup that is itself silent must never be written back as the
    // original, even when the file in place is still silent.
    CHECK(write_file(optionalBackup, silentOptional), "make silent backup fixture");
    CHECK(!cr_restore_one(&kCRPayloads[1], optionalBackup), "silent backup refused");
    CHECK([read_file(optionalPath) isEqualToData:silentOptional],
          "silent backup did not change the target");
    CHECK(write_file(optionalBackup, optionalTone), "put the real backup back");

    // Simulate iOS putting a newer original back after an update. Restore must
    // leave that tone alone while restoring the two that are still silent.
    CHECK(write_file(stopPath, newStop), "install newer stop tone");
    CHECK(cr_restore_payloads(), "restore the tones that are still ours");
    CHECK([read_file(m4aPath) isEqualToData:m4a], "m4a original restored");
    CHECK([read_file(optionalPath) isEqualToData:optionalTone], "optional CAF original restored");
    CHECK([read_file(stopPath) isEqualToData:newStop], "newer stop tone left untouched");

    // A missing optional file is skipped; a missing required file is reported.
    CHECK([[NSFileManager defaultManager] removeItemAtPath:optionalPath error:nil],
          "remove optional tone");
    CHECK(cr_disable_payloads(), "optional tone missing is not a failure");
    CHECK(![[NSFileManager defaultManager] fileExistsAtPath:optionalPath],
          "missing optional tone was not created");
    CHECK(cr_data_is_silent(read_file(m4aPath), @"m4a") &&
          cr_data_is_silent(read_file(stopPath), @"caf"), "other tones silenced");
    CHECK([[NSFileManager defaultManager] removeItemAtPath:stopPath error:nil],
          "remove required stop tone");
    CHECK(!cr_disable_payloads(), "missing required tone is reported");

    puts("call tone audio checks ok");
    return 0;
} }
'''


def replace_function(code, signature, replacement):
    start = code.index(signature)
    end = code.index("\n}\n", start) + 3
    return code[:start] + replacement + code[end:]


def main():
    with tempfile.TemporaryDirectory() as temp:
        temp = pathlib.Path(temp).resolve()
        target = temp / "default"
        backups = temp / "CallRecordingSoundBackups"
        target.mkdir()

        code = SRC.replace('"/var/mobile/Library/CallServices/Greetings/default"',
                           '"' + str(target) + '"')
        code = "\n".join(
            line for line in code.split("\n") if not line.startswith('#import "'))
        code = replace_function(
            code, "static NSString *cr_backup_dir(void)",
            'static NSString *cr_backup_dir(void)\n{\n    return @"%s";\n}\n' % backups)
        program = STUBS + code + MAIN
        source = temp / "m.m"
        source.write_text(program, encoding="utf-8")
        binary = temp / "calltone"
        subprocess.run(
            ["xcrun", "clang", "-Wno-everything", "-fobjc-arc",
             "-framework", "Foundation", "-framework", "AVFoundation",
             source, "-o", binary],
            check=True)
        subprocess.run([str(binary), str(target), str(backups)], check=True)


if __name__ == "__main__":
    main()
