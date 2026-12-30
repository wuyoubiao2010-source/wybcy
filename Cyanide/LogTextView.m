//
//  LogTextView.m
//  Cyanide
//
//  Created by seo on 4/7/26.
//

#import "LogTextView.h"
#import "LogLine.h"
#import "LogColors.h"
#import <UIKit/UIKit.h>
#import <unistd.h>
#import <fcntl.h>
#include <errno.h>
#include <pthread.h>
#include <stdarg.h>
#include <stdio.h>
#include <string.h>
#include <sys/time.h>
#include <sys/stat.h>
#include <sys/sysctl.h>
#include <sys/utsname.h>
#include <time.h>
#import "kexploit/machine_info.h"
#include <mach-o/dyld.h>
#include <mach-o/loader.h>

const char *cyanide_build_stamp(void)
{
    static char stamp[128];
    static dispatch_once_t once;
    dispatch_once(&once, ^{
        NSString *date = [NSBundle.mainBundle objectForInfoDictionaryKey:@"CyanideBuildDate"];
        if (![date isKindOfClass:NSString.class] || date.length == 0) date = @"unknown date";

        char uuid[40] = "unknown";
        const struct mach_header_64 *mh = (const struct mach_header_64 *)_dyld_get_image_header(0);
        if (mh && mh->magic == MH_MAGIC_64) {
            const uint8_t *p = (const uint8_t *)(mh + 1);
            for (uint32_t i = 0; i < mh->ncmds; i++) {
                const struct load_command *lc = (const struct load_command *)p;
                if (lc->cmd == LC_UUID) {
                    const uint8_t *u = ((const struct uuid_command *)lc)->uuid;
                    snprintf(uuid, sizeof(uuid),
                             "%02X%02X%02X%02X-%02X%02X-%02X%02X-%02X%02X-%02X%02X%02X%02X%02X%02X",
                             u[0], u[1], u[2], u[3], u[4], u[5], u[6], u[7],
                             u[8], u[9], u[10], u[11], u[12], u[13], u[14], u[15]);
                    break;
                }
                p += lc->cmdsize;
            }
        }
        snprintf(stamp, sizeof(stamp), "%s, binary %s", date.UTF8String, uuid);
    });
    return stamp;
}

// 10000 x 2560 B = ~25 MB of static ring (was 50000 lines = ~128 MB). Full
// history is in the chain-*.log / live.log files; the ring only backs the view.
#define LOG_MAX_LINES   10000
#define LOG_TRIM_TO     6000
#define LOG_LINE_SIZE   2560

static char            log_buf[LOG_MAX_LINES][LOG_LINE_SIZE];
static int             log_count    = 0;
static int             log_dirty    = 0;
static int             log_trim_gen = 0;  // increments each time the buffer is trimmed
static int             log_verbose  = 1;
static pthread_mutex_t log_mutex    = PTHREAD_MUTEX_INITIALIZER;

// Session-log persistence. log_file is non-NULL while a chain run is active;
// every completed line is also written here with a wall-clock timestamp.
// Both fields are guarded by log_mutex.
static FILE *log_file                = NULL;
// 50 ms. The first captured panic log lost the line identifying which search
// mapping was being scanned, because it fell inside a 200 ms window. The whole
// exploit phase is only a couple of seconds, so a tighter interval costs little
// and buys resolution exactly where it matters.
#define LOG_FSYNC_INTERVAL_NS 50000000ULL
static uint64_t log_last_fsync_ns = 0;
// The 50 ms cadence above is for a run in progress, where a panic can land at
// any line. Once the run has finished (log_session_run_finished) the file stays
// open for the background tail, but that tail can last for days with Keep
// Alive on: syncing it every 50 ms is the flash wear the live log's comment
// below describes, and the file had no size limit at all. So the tail syncs at
// the live log's 1 s cadence and is closed after LOG_SESSION_TAIL_MAX_BYTES;
// later lines are still kept, in live.log (capped and rotated).
#define LOG_SESSION_TAIL_FSYNC_INTERVAL_NS 1000000000ULL
#define LOG_SESSION_TAIL_MAX_BYTES         (4 * 1024 * 1024)
static uint64_t log_fsync_interval_ns = LOG_FSYNC_INTERVAL_NS;
static off_t    log_tail_limit_bytes  = 0;   // 0 = a run is in progress: no limit
static char  log_file_path_c[1024]   = {0};

// Always-open "live" log. The chain-session file (log_file) only exists during
// an exploit run, so everything logged OUTSIDE a run -- KRW park/reattach
// churn during scrolling, the errors that precede a surprise re-arm -- went
// only to the in-memory ring buffer and was lost on close or panic. The live
// log captures every line to <Documents>/live.log continuously.
//
// Durability without the disk-writes resource kill (see the F_FULLFSYNC note on
// the session path and the 1 GB diskwrites report): every line is fflush()'d,
// which is enough to survive a normal close / jetsam / resource kill (the bytes
// sit in the OS buffer cache and reach the file even though the process dies).
// F_FULLFSYNC -- the expensive, media-durable, panic-surviving one -- runs only
// when NO chain session is already covering this window (during a run the chain
// file's own 50 ms fsync provides it) and is throttled to 1 s so a burst of
// lines can't amplify into gigabytes of journal writes.
#define LIVE_LOG_MAX_BYTES        (4 * 1024 * 1024)
#define LIVE_LOG_FSYNC_INTERVAL_NS 1000000000ULL
static FILE     *live_log_file        = NULL;
static char      live_log_path_c[1024] = {0};
static uint64_t  live_last_fsync_ns   = 0;

static NSURL *log_session_dir_url(void);   // defined below

// Open (append) the live log, computing its path once and rotating a single
// backup when it grows past the cap. Caller must hold log_mutex.
static void live_log_open_if_needed(void) {
    if (live_log_file) return;
    if (live_log_path_c[0] == '\0') {
        @autoreleasepool {
            NSURL *dir = log_session_dir_url();
            if (!dir) return;
            NSURL *url = [dir URLByAppendingPathComponent:@"live.log"];
            strlcpy(live_log_path_c, url.path.fileSystemRepresentation, sizeof(live_log_path_c));
        }
    }
    if (live_log_path_c[0] == '\0') return;

    struct stat st;
    if (stat(live_log_path_c, &st) == 0 && st.st_size > LIVE_LOG_MAX_BYTES) {
        char bak[1100];
        snprintf(bak, sizeof(bak), "%s.1", live_log_path_c);
        rename(live_log_path_c, bak);   // keep exactly one previous file
    }
    live_log_file = fopen(live_log_path_c, "a");
    if (live_log_file) {
        time_t t = time(NULL); struct tm tm; localtime_r(&t, &tm);
        fprintf(live_log_file,
                "\n# --- Cyanide live log opened %04d-%02d-%02d %02d:%02d:%02d "
                "(built %s, round54) ---\n",
                tm.tm_year + 1900, tm.tm_mon + 1, tm.tm_mday,
                tm.tm_hour, tm.tm_min, tm.tm_sec, cyanide_build_stamp());
        fflush(live_log_file);
    }
}

// Append one already-stamped line to the live log. Caller must hold log_mutex.
// sessionActive == (log_file != NULL): when true we skip F_FULLFSYNC here
// because the chain file is already fsyncing this window.
static void live_log_append(const char *stamped_line, bool sessionActive) {
    live_log_open_if_needed();
    if (!live_log_file) return;
    fprintf(live_log_file, "%s\n", stamped_line);
    fflush(live_log_file);   // survives close / jetsam / resource kill
    if (!sessionActive) {
        uint64_t nowNS = clock_gettime_nsec_np(CLOCK_MONOTONIC_RAW);
        if (nowNS - live_last_fsync_ns >= LIVE_LOG_FSYNC_INTERVAL_NS) {
            fcntl(fileno(live_log_file), F_FULLFSYNC, 0);   // panic-durable
            live_last_fsync_ns = nowNS;
        }
    }
    if (ftello(live_log_file) > LIVE_LOG_MAX_BYTES) {
        fclose(live_log_file);
        live_log_file = NULL;   // reopened (with rotation) on the next line
    }
}

void log_init(void) {
    pthread_mutex_lock(&log_mutex);
    log_count = 0;
    log_dirty = 0;
    pthread_mutex_unlock(&log_mutex);
}

static char line_buf[LOG_LINE_SIZE];
static int  line_pos = 0;

static void log_timestamp_prefix(char *out, size_t outLen) {
    if (!out || outLen == 0) return;
    struct timeval tv;
    gettimeofday(&tv, NULL);
    struct tm tm;
    localtime_r(&tv.tv_sec, &tm);
    int ms = (int)(tv.tv_usec / 1000);
    snprintf(out, outLen, "[%02d:%02d:%02d.%03d] ",
             tm.tm_hour, tm.tm_min, tm.tm_sec, ms);
}

static int log_skip_timestamp = 0;

static void log_write_raw_internal(const char *msg, int skipTimestamp) {
    pthread_mutex_lock(&log_mutex);

    while (*msg) {
        if (*msg == '\n') {
            line_buf[line_pos] = '\0';
            char stamped_line[LOG_LINE_SIZE];
            if (line_pos > 0) {
                if (skipTimestamp) {
                    strlcpy(stamped_line, line_buf, sizeof(stamped_line));
                } else {
                    char prefix[32];
                    log_timestamp_prefix(prefix, sizeof(prefix));
                    snprintf(stamped_line, sizeof(stamped_line), "%s%s", prefix, line_buf);
                }
            } else {
                stamped_line[0] = '\0';
            }

            if (log_count >= LOG_MAX_LINES) {
                memmove(log_buf[0], log_buf[LOG_MAX_LINES - LOG_TRIM_TO], LOG_TRIM_TO * LOG_LINE_SIZE);
                log_count = LOG_TRIM_TO;
                log_trim_gen++;
            }
            strlcpy(log_buf[log_count], stamped_line, LOG_LINE_SIZE);
            log_count++;
            log_dirty = 1;

            if (log_file) {
                fprintf(log_file, "%s\n", stamped_line);
                fflush(log_file);
                // fflush only hands the bytes to the OS; on a kernel panic the
                // filesystem buffers never reach flash, so the run that most
                // needs a log leaves a 0-byte file (see chain-20260829-142508.log
                // and chain-20260830-133739.log, both from panicking runs).
                // F_FULLFSYNC forces them out. Rate-limited so the exploit's timing
                // is not perturbed by a flash write per line -- worst case we
                // lose the last LOG_FSYNC_INTERVAL_NS of output.
                uint64_t nowNS = clock_gettime_nsec_np(CLOCK_MONOTONIC_RAW);
                if (nowNS - log_last_fsync_ns >= log_fsync_interval_ns) {
                    // fsync() is NOT enough on Apple platforms -- it only pushes
                    // to the drive, which is why chain logs were still 0 bytes
                    // after panics. F_FULLFSYNC is the one that reaches media.
                    fcntl(fileno(log_file), F_FULLFSYNC, 0);
                    log_last_fsync_ns = nowNS;
                }
                // After the run: stop the tail at its limit. The path is kept,
                // so View Log and Share Log still find this session's file.
                if (log_tail_limit_bytes > 0 && ftello(log_file) > log_tail_limit_bytes) {
                    fprintf(log_file, "# --- session tail limit reached; later output continues in live.log ---\n");
                    fflush(log_file);
                    fcntl(fileno(log_file), F_FULLFSYNC, 0);
                    fclose(log_file);
                    log_file = NULL;
                }
            }

            // Always mirror to the persistent live log so lines produced outside
            // a chain session (KRW park/reattach during scrolling) survive close
            // and panic, not just the in-memory ring buffer.
            if (stamped_line[0])
                live_log_append(stamped_line, log_file != NULL);

            line_pos  = 0;
        } else {
            if (line_pos < LOG_LINE_SIZE - 1)
                line_buf[line_pos++] = *msg;
        }
        msg++;
    }

    pthread_mutex_unlock(&log_mutex);
}

static void log_write_raw(const char *msg) {
    log_write_raw_internal(msg, log_skip_timestamp);
}

void log_write_raw_no_timestamp(const char *msg) {
    log_write_raw_internal(msg, 1);
}

// Round 43: keep the user log readable. RemoteCall emits ~200 verbose [RC]
// internal lines per session (guard acquire/release, thread walks, tro-dance,
// teardown steps) — useful only when debugging a RemoteCall problem. By default
// they are suppressed from the in-app log + live.log, EXCEPT lines that signal
// a problem (so a real failure is never hidden). The Process Viewer "Verbose
// logging" debug option flips log_rc_filter off to restore the full firehose.
// Only [RC] lines are touched; tweak ([SETTINGS]/[STATBAR]/…), exploit ([KRW]),
// and higher-level [RemoteCall]/[PROCMGR] milestones are unaffected.
static volatile int log_rc_filter = 1;   // 1 = hide routine [RC] lines

void log_set_rc_filter(BOOL hideRoutineRemoteCall) {
    log_rc_filter = hideRoutineRemoteCall ? 1 : 0;
}

static bool log_line_is_routine_remotecall(const char *msg) {
    if (!log_rc_filter || !msg) return false;
    const char *p = msg;
    while (*p == ' ' || *p == '\t') p++;
    // RemoteCall emits several prefixes, not just [RC]: the exploit/arm path logs
    // ~150 function:line debug lines per full run — [init_remote_call_internal:N]
    // and [do_remote_call_*_internal:N] (per-call retValues). Treat all of them
    // as routine RemoteCall chatter. [RemoteCall] milestones and [KRW] exploit
    // progress are NOT filtered (they're the "important" info the user wants).
    if (strncmp(p, "[RC]", 4) != 0 &&
        strncmp(p, "[init_remote_call_internal:", 27) != 0 &&
        strncmp(p, "[do_remote_call_", 16) != 0)
        return false;   // not a routine RemoteCall-internal line
    // Never hide a line that signals a problem — these must always surface.
    static const char *keep[] = {
        "fail", "error", "refus", "wedg", "violation", "critical",
        "unrecoverable", "strand", "abort", "could not", "couldn't",
        "timeout", "panic", "lost", "orphan", "invalid", "mismatch",
        "poison", "underflow", "stale", "corrupt", "no trap", "gave up",
        "landmine", "REPAIR", "zombie", "sabotage",
    };
    for (size_t i = 0; i < sizeof(keep) / sizeof(keep[0]); i++)
        if (strcasestr(msg, keep[i])) return false;   // keep it
    return true;   // routine [RC] success/progress line — suppress
}

void log_write(const char *msg) {
    if (!log_verbose_enabled()) return;
    if (log_line_is_routine_remotecall(msg)) return;
    log_write_raw(msg);
}

void log_set_verbose(BOOL enabled) {
    pthread_mutex_lock(&log_mutex);
    log_verbose = enabled ? 1 : 0;
    pthread_mutex_unlock(&log_mutex);
}

BOOL log_verbose_enabled(void) {
    pthread_mutex_lock(&log_mutex);
    BOOL enabled = log_verbose != 0;
    pthread_mutex_unlock(&log_mutex);
    return enabled;
}

void log_user(const char *fmt, ...) {
    char buf[LOG_LINE_SIZE];
    va_list ap, ap2;
    va_start(ap, fmt);
    va_copy(ap2, ap);
    vfprintf(stdout, fmt, ap2);
    va_end(ap2);
    vsnprintf(buf, sizeof(buf), fmt, ap);
    va_end(ap);
    log_write_raw(buf);
}

// ---------------------------------------------------------------------------
// Session log persistence
//
// log_session_begin opens a timestamped file under <Documents>/logs/. While it
// is open, log_write_raw (above) tees each completed line into it with an
// [HH:MM:SS.mmm] prefix. log_session_end flushes + closes.
// A capped retention policy keeps the newest N session logs and prunes older
// ones each time a session begins, so the directory doesn't grow unbounded.

#define LOG_SESSIONS_KEEP 20

static NSURL *log_session_dir_url(void) {
    // Logs land at the root of the app's Documents, which Info.plist's
    // UIFileSharingEnabled exposes to Files.app under
    // On My iPhone → Cyanide → chain-*.log.
    NSURL *docs = [[[NSFileManager defaultManager]
                    URLsForDirectory:NSDocumentDirectory
                           inDomains:NSUserDomainMask] firstObject];
    return docs;
}

static void log_prune_old_sessions(NSInteger keep) {
    @autoreleasepool {
        NSURL *dir = log_session_dir_url();
        if (!dir) return;
        NSArray<NSURL *> *files = [[NSFileManager defaultManager]
            contentsOfDirectoryAtURL:dir
            includingPropertiesForKeys:@[NSURLContentModificationDateKey]
                             options:0
                               error:nil];
        if (!files) return;
        // Only chain session files: live.log (always newest) and any user .log
        // must not be shared as "the session" nor counted/pruned against keep.
        NSPredicate *isLog = [NSPredicate predicateWithFormat:
            @"pathExtension = 'log' AND lastPathComponent BEGINSWITH 'chain-'"];
        NSArray<NSURL *> *logs = [files filteredArrayUsingPredicate:isLog];
        if (logs.count <= (NSUInteger)keep) return;
        NSArray<NSURL *> *sorted = [logs sortedArrayUsingComparator:^NSComparisonResult(NSURL *a, NSURL *b) {
            NSDate *da = nil, *db = nil;
            [a getResourceValue:&da forKey:NSURLContentModificationDateKey error:nil];
            [b getResourceValue:&db forKey:NSURLContentModificationDateKey error:nil];
            return [db compare:da]; // newest first
        }];
        for (NSUInteger i = (NSUInteger)keep; i < sorted.count; i++) {
            [[NSFileManager defaultManager] removeItemAtURL:sorted[i] error:nil];
        }
    }
}

// Counts the opened session files, so a tool only ever finishes its own.
static unsigned log_session_number = 0;

static unsigned log_session_open(BOOL onlyIfNone) {
    NSURL *dir = nil;
    @autoreleasepool {
        dir = log_session_dir_url();
        if (!dir) return 0;
        [[NSFileManager defaultManager] createDirectoryAtURL:dir
                                 withIntermediateDirectories:YES
                                                  attributes:nil
                                                       error:nil];
    }
    if (!dir) return 0;

    pthread_mutex_lock(&log_mutex);
    if (onlyIfNone && log_file) {
        pthread_mutex_unlock(&log_mutex);
        return 0;
    }
    FILE *newFile = NULL;
    NSString *newPath = nil;
    NSDateFormatter *df = [[NSDateFormatter alloc] init];
    df.dateFormat = @"yyyyMMdd-HHmmss";
    df.locale = [NSLocale localeWithLocaleIdentifier:@"en_US_POSIX"];
    df.timeZone = [NSTimeZone localTimeZone];
    NSString *stamp = [df stringFromDate:[NSDate date]];
    // Keep the familiar chain-YYYYMMDD-HHMMSS.log name; O_EXCL below refuses
    // an existing file, so a second session in the same second gets -2, -3, …
    for (NSUInteger attempt = 0; attempt < 8 && !newFile; attempt++) {
        NSString *name = attempt == 0
            ? [NSString stringWithFormat:@"chain-%@.log", stamp]
            : [NSString stringWithFormat:@"chain-%@-%lu.log", stamp, (unsigned long)(attempt + 1)];
        NSString *candidate = [dir URLByAppendingPathComponent:name].path;
        int fd = open(candidate.fileSystemRepresentation, O_WRONLY | O_CREAT | O_EXCL, 0600);
        if (fd < 0) {
            if (errno == EEXIST) continue;
            break;
        }
        newFile = fdopen(fd, "w");
        if (!newFile) {
            close(fd);
            unlink(candidate.fileSystemRepresentation);
            break;
        }
        newPath = candidate;
    }
    if (!newFile || !newPath.length) {
        pthread_mutex_unlock(&log_mutex);
        return 0;
    }
    if (log_file) fclose(log_file);
    log_file = newFile;
    unsigned session = ++log_session_number;
    strlcpy(log_file_path_c, newPath.fileSystemRepresentation, sizeof(log_file_path_c));
    log_fsync_interval_ns = LOG_FSYNC_INTERVAL_NS;
    log_tail_limit_bytes  = 0;
    {
        time_t t = time(NULL);
        struct tm tm; localtime_r(&t, &tm);
        fprintf(log_file,
                "# Cyanide chain session %04d-%02d-%02d %02d:%02d:%02d\n",
                tm.tm_year + 1900, tm.tm_mon + 1, tm.tm_mday,
                tm.tm_hour, tm.tm_min, tm.tm_sec);

        // Device and build banner. Logs arrive from other people with no idea
        // what they were running on; every question about one of them so far
        // has started with "which device, which iOS, which Cyanide".
        {
            char machine[64] = {0};
            size_t sz = sizeof(machine);
            if (sysctlbyname("hw.machine", machine, &sz, NULL, 0) != 0)
                strlcpy(machine, "unknown", sizeof(machine));

            char osbuild[64] = {0};
            sz = sizeof(osbuild);
            if (sysctlbyname("kern.osversion", osbuild, &sz, NULL, 0) != 0)
                strlcpy(osbuild, "unknown", sizeof(osbuild));

            uint32_t cpuFamily = 0;
            sz = sizeof(cpuFamily);
            if (sysctlbyname("hw.cpufamily", &cpuFamily, &sz, NULL, 0) != 0)
                cpuFamily = 0;

            // Boot time and uptime. Without these, grouping runs by boot has to
            // be reconstructed from panic-log timestamps, which is guesswork --
            // and guessing it wrong is exactly how the "second run in a boot"
            // theory got made up on 2026-08-31.
            struct timeval boottv = {0};
            size_t btsz = sizeof(boottv);
            char bootDesc[64];
            if (sysctlbyname("kern.boottime", &boottv, &btsz, NULL, 0) == 0 && boottv.tv_sec) {
                time_t bt = boottv.tv_sec;
                struct tm btm;
                localtime_r(&bt, &btm);
                char stamp[32];
                strftime(stamp, sizeof(stamp), "%Y-%m-%d %H:%M:%S", &btm);
                long up = (long)(time(NULL) - bt);
                snprintf(bootDesc, sizeof(bootDesc), "%s (up %ldm %lds)",
                         stamp, up / 60, up % 60);
            } else {
                strlcpy(bootDesc, "unknown", sizeof(bootDesc));
            }

            NSString *osVersion = UIDevice.currentDevice.systemVersion ?: @"unknown";
            NSBundle *bundle = [NSBundle mainBundle];
            NSString *appVersion =
                [bundle objectForInfoDictionaryKey:@"CFBundleShortVersionString"] ?: @"unknown";
            NSString *appBuild =
                [bundle objectForInfoDictionaryKey:@"CFBundleVersion"] ?: @"unknown";

            // Keep the raw family alongside the name: the name is what makes
            // a log readable at a glance, the hex is what identifies a chip we
            // have no name for yet.
            const char *cpuName = machine_cpu_name(cpuFamily);
            char cpuDesc[64];
            if (cpuName)
                snprintf(cpuDesc, sizeof(cpuDesc), "%s (0x%08x)", cpuName, cpuFamily);
            else
                snprintf(cpuDesc, sizeof(cpuDesc), "0x%08x", cpuFamily);

            fprintf(log_file,
                    "# device %s  iOS %s (%s)  cpu %s\n"
                    "# booted %s\n"
                    "# Cyanide %s (%s)\n",
                    machine, osVersion.UTF8String, osbuild, cpuDesc,
                    bootDesc,
                    appVersion.UTF8String, appBuild.UTF8String);
        }
        fflush(log_file);
        // Same reason as the write path: without F_FULLFSYNC even the header
        // can be lost, which is how a panicking run left a 0-byte file.
        fcntl(fileno(log_file), F_FULLFSYNC, 0);
        log_last_fsync_ns = clock_gettime_nsec_np(CLOCK_MONOTONIC_RAW);
    }
    pthread_mutex_unlock(&log_mutex);

    log_prune_old_sessions(LOG_SESSIONS_KEEP);
    return session;
}

void log_session_begin(void) {
    (void)log_session_open(NO);
}

// For kernel access and tools started outside the queue run. After a fresh
// launch nothing had opened a session file, so their output reached live.log
// only and Share Log offered the previous run. An open session is kept: its
// tail already takes this output, and rotating would split one run's log.
unsigned log_session_begin_if_none(void) {
    return log_session_open(YES);
}

void log_session_end(void) {
    pthread_mutex_lock(&log_mutex);
    if (log_file) {
        fflush(log_file);
        fclose(log_file);
        log_file = NULL;
        log_file_path_c[0] = '\0';
    }
    pthread_mutex_unlock(&log_mutex);
}

// Make everything so far durable WITHOUT closing the file. A chain run used to
// call log_session_end() at [DONE], which closed the file -- so the idle-park
// worker and live-tweak loops that keep logging in the background had nowhere
// to write, and their output showed only in the in-app view, never the
// shareable chain-*.log. Flushing instead leaves the file open to capture that
// tail; the next log_session_begin() rotates it.
void log_session_flush(void) {
    pthread_mutex_lock(&log_mutex);
    if (log_file) {
        fflush(log_file);
        fcntl(fileno(log_file), F_FULLFSYNC, 0);
        log_last_fsync_ns = clock_gettime_nsec_np(CLOCK_MONOTONIC_RAW);
    }
    pthread_mutex_unlock(&log_mutex);
}

// The run this session file was opened for is over. Everything so far is made
// durable; from here on the file only collects the background tail (idle-park
// worker, live-tweak loops), at the slower cadence and up to the tail limit.
// The next log_session_begin() puts the run cadence back.
static void log_session_run_finished_locked(void) {
    if (log_file) {
        fflush(log_file);
        fcntl(fileno(log_file), F_FULLFSYNC, 0);
        log_last_fsync_ns = clock_gettime_nsec_np(CLOCK_MONOTONIC_RAW);
        off_t size = ftello(log_file);
        if (size < 0) size = 0;
        log_fsync_interval_ns = LOG_SESSION_TAIL_FSYNC_INTERVAL_NS;
        log_tail_limit_bytes  = size + LOG_SESSION_TAIL_MAX_BYTES;
    }
}

void log_session_run_finished(void) {
    pthread_mutex_lock(&log_mutex);
    log_session_run_finished_locked();
    pthread_mutex_unlock(&log_mutex);
}

void log_session_finish(unsigned session) {
    pthread_mutex_lock(&log_mutex);
    if (session != 0 && session == log_session_number) log_session_run_finished_locked();
    pthread_mutex_unlock(&log_mutex);
}

// A full exploit run started outside the main run pipeline (Run Exploit, a
// tool that needs kernel access) while the session file is in its tail mode:
// give that window the run cadence back, since it is exactly where a panic can
// eat the last lines. Returns YES when it switched, for log_session_critical_end.
BOOL log_session_critical_begin(void) {
    BOOL switched = NO;
    pthread_mutex_lock(&log_mutex);
    if (log_file && log_tail_limit_bytes > 0) {
        log_fsync_interval_ns = LOG_FSYNC_INTERVAL_NS;
        log_tail_limit_bytes  = 0;
        switched = YES;
    }
    pthread_mutex_unlock(&log_mutex);
    return switched;
}

void log_session_critical_end(BOOL switched) {
    if (switched) log_session_run_finished();
}

NSString *log_current_session_path(void) {
    pthread_mutex_lock(&log_mutex);
    NSString *path = log_file_path_c[0] ? [NSString stringWithUTF8String:log_file_path_c] : nil;
    pthread_mutex_unlock(&log_mutex);
    return path;
}

// Force the live log all the way to media. fflush already makes each line
// survive a normal close, but a kernel panic loses the buffer cache; call this
// at moments worth a guaranteed flush (app backgrounding, terminal cleanup) so
// the live log is panic-durable up to that point without a per-line F_FULLFSYNC.
void log_live_flush(void) {
    pthread_mutex_lock(&log_mutex);
    if (live_log_file) {
        fflush(live_log_file);
        fcntl(fileno(live_log_file), F_FULLFSYNC, 0);
        live_last_fsync_ns = clock_gettime_nsec_np(CLOCK_MONOTONIC_RAW);
    }
    pthread_mutex_unlock(&log_mutex);
}

NSString *log_inapp_buffer_snapshot(void) {
    pthread_mutex_lock(&log_mutex);
    NSMutableString *out = [NSMutableString stringWithCapacity:log_count * 80];
    for (int i = 0; i < log_count; i++) {
        [out appendFormat:@"%s\n", log_buf[i]];
    }
    // Also flush the in-progress line that hasn't seen its newline yet, so
    // mid-flight chain state isn't dropped from the snapshot.
    if (line_pos > 0) {
        char tail[LOG_LINE_SIZE];
        int n = line_pos < LOG_LINE_SIZE - 1 ? line_pos : LOG_LINE_SIZE - 1;
        memcpy(tail, line_buf, n);
        tail[n] = '\0';
        [out appendFormat:@"%s", tail];
    }
    pthread_mutex_unlock(&log_mutex);
    return out;
}

NSString *log_most_recent_session_path(void) {
    @autoreleasepool {
        NSURL *dir = log_session_dir_url();
        if (!dir) return nil;
        NSArray<NSURL *> *files = [[NSFileManager defaultManager]
            contentsOfDirectoryAtURL:dir
            includingPropertiesForKeys:@[NSURLContentModificationDateKey]
                             options:0
                               error:nil];
        if (!files) return nil;
        // Only chain session files: live.log (always newest) and any user .log
        // must not be shared as "the session" nor counted/pruned against keep.
        NSPredicate *isLog = [NSPredicate predicateWithFormat:
            @"pathExtension = 'log' AND lastPathComponent BEGINSWITH 'chain-'"];
        NSArray<NSURL *> *logs = [files filteredArrayUsingPredicate:isLog];
        if (logs.count == 0) return nil;
        NSArray<NSURL *> *sorted = [logs sortedArrayUsingComparator:^NSComparisonResult(NSURL *a, NSURL *b) {
            NSDate *da = nil, *db = nil;
            [a getResourceValue:&da forKey:NSURLContentModificationDateKey error:nil];
            [b getResourceValue:&db forKey:NSURLContentModificationDateKey error:nil];
            return [db compare:da];
        }];
        return sorted.firstObject.path;
    }
}

// Returns only lines [fromLine, log_count). Outputs current total and trim
// generation so callers can detect full-buffer trims. Returns nil if nothing new.
static NSString *log_snapshot_from(int fromLine, int *outTotal, int *outTrimGen) {
    pthread_mutex_lock(&log_mutex);
    int total   = log_count;
    int trimGen = log_trim_gen;
    if (outTotal)   *outTotal   = total;
    if (outTrimGen) *outTrimGen = trimGen;

    if (fromLine >= total && !log_dirty) {
        pthread_mutex_unlock(&log_mutex);
        return nil;
    }
    log_dirty = 0;

    int start = (fromLine < total) ? fromLine : total;
    if (start >= total) {
        pthread_mutex_unlock(&log_mutex);
        return nil;
    }

    NSMutableString *s = [[NSMutableString alloc] initWithCapacity:(total - start) * 80];
    for (int i = start; i < total; i++) {
        NSString *line = [NSString stringWithUTF8String:log_buf[i]];
        if (!line) line = [[NSString alloc] initWithBytes:log_buf[i]
                                                   length:strlen(log_buf[i])
                                                 encoding:NSISOLatin1StringEncoding];
        if (line) { [s appendString:line]; [s appendString:@"\n"]; }
    }

    pthread_mutex_unlock(&log_mutex);
    return s;
}

// ---------------------------------------------------------------------------
// Colors

static BOOL g_log_plain_text = NO;

UIColor *log_background_color(void) {
    return [UIColor colorWithDynamicProvider:^UIColor *(UITraitCollection *traits) {
        return traits.userInterfaceStyle == UIUserInterfaceStyleDark
            ? [UIColor colorWithRed:0.04 green:0.05 blue:0.07 alpha:1.0]
            : [UIColor.systemGroupedBackgroundColor resolvedColorWithTraitCollection:traits];
    }];
}

UIColor *log_text_color(UIColor *dark) {
    return [UIColor colorWithDynamicProvider:^UIColor *(UITraitCollection *traits) {
        return traits.userInterfaceStyle == UIUserInterfaceStyleDark && !g_log_plain_text
            ? dark : [UIColor.labelColor resolvedColorWithTraitCollection:traits];
    }];
}

static void log_set_plain_text(BOOL plain) {
    g_log_plain_text = plain;
}

UIColor *log_green_color(void) {
    return log_text_color([UIColor colorWithRed:0.40 green:0.82 blue:0.50 alpha:1.0]);
}

// Each source has a color of its own, so the parts of a run can be told apart
// at a glance. A source that isn't listed gets one from its name, always the
// same. None is red or orange-yellow: those are for errors and warnings.
static UIColor *log_source_color(const char *source) {
    static const struct { const char *name; float r, g, b; } known[] = {
        { "CYANIDE",    0.38, 0.90, 0.55 },
        { "RUN",        0.98, 0.90, 0.45 },     // also "RUN 2/5"
        { "PLAN",       0.65, 0.60, 0.95 },
        { "BOOT",       0.55, 0.72, 0.92 },
        { "SESSION",    0.38, 0.68, 0.98 },
        { "CLEANUP",    0.82, 0.72, 0.56 },
        { "LOG",        0.60, 0.62, 0.68 },
        { "LAUNCH",     0.60, 0.62, 0.68 },
        { "TIME",       0.60, 0.62, 0.68 },
        { "BUILD",      0.55, 0.72, 0.92 },
        { "SETTINGS",   0.72, 0.88, 1.00 },
        { "APP",        0.90, 0.82, 0.52 },
        { "INIT",       0.68, 0.52, 0.96 },
        { "AXONLITE",   0.72, 0.98, 0.28 },
        { "THEMER",     0.92, 0.45, 0.88 },
        { "STAGE",      0.78, 0.55, 0.98 },
        { "RSSI",       0.35, 0.66, 0.97 },
        { "INSTALLER",  0.22, 0.78, 0.88 },
        { "UPDATE",     0.28, 0.88, 0.70 },
        { "NANO",       0.22, 0.90, 0.82 },
        { "REMOTECALL", 0.30, 0.80, 1.00 },
        { "RC",         0.30, 0.80, 1.00 },
        { "R_OBJC",     0.30, 0.80, 1.00 },
        { "SBX",        0.95, 0.52, 0.88 },
        { "KUTILS",     0.80, 0.66, 0.54 },
        { "KERNEL",     0.45, 0.82, 0.72 },
        { "KRW",        0.70, 0.56, 1.00 },
        { "TERMINUS",   0.70, 0.56, 1.00 },
        { "SBC",        0.80, 0.58, 0.90 },
        { "STATBAR",    0.56, 0.88, 0.64 },
        { "POWERCUFF",  0.98, 0.62, 0.78 },
        { "DST",        0.40, 0.90, 0.88 },     // also "DST:APPLIB"
        { "OTA",        0.93, 0.93, 0.60 },
        { "RESPRING",   0.96, 0.76, 0.62 },
        { "GRAVITY",    0.60, 0.80, 1.00 },
    };
    static const float others[][3] = {
        { 0.50, 0.95, 0.42 }, { 0.55, 0.80, 0.98 }, { 0.95, 0.70, 0.90 }, { 0.45, 0.92, 0.80 },
        { 0.80, 0.74, 1.00 }, { 0.86, 0.92, 0.50 }, { 0.90, 0.80, 0.70 }, { 0.48, 0.86, 0.98 },
    };
    const float *rgb = NULL;
    for (size_t i = 0; i < sizeof(known) / sizeof(known[0]) && !rgb; i++) {
        size_t length = strlen(known[i].name);
        if (strncmp(source, known[i].name, length) != 0) continue;
        if (source[length] == '\0' || strchr(" :-", source[length])) rgb = &known[i].r;
    }
    if (!rgb) {
        uint32_t hash = 2166136261u;
        for (const char *c = source; *c; c++) hash = (hash ^ (uint8_t)*c) * 16777619u;
        rgb = others[(hash >> 16) % (sizeof(others) / sizeof(others[0]))];
    }
    return [UIColor colorWithRed:rgb[0] green:rgb[1] blue:rgb[2] alpha:1.0];
}

// The color of the source, unless the line reports how something went.
static UIColor *log_line_color(const LogLine *line) {
    switch (line->level) {
        case LogLineOK:      return log_text_color([UIColor colorWithRed:0.38 green:0.90 blue:0.55 alpha:1.0]);
        case LogLineWarning: return log_text_color([UIColor colorWithRed:1.00 green:0.74 blue:0.22 alpha:1.0]);
        case LogLineError:   return log_text_color([UIColor colorWithRed:1.00 green:0.42 blue:0.38 alpha:1.0]);
        default: break;
    }
    if (line->heading) return log_text_color([UIColor colorWithRed:0.60 green:0.62 blue:0.68 alpha:1.0]);
    if (!line->source[0]) return log_text_color([UIColor colorWithWhite:0.86 alpha:1.0]);
    return log_text_color(log_source_color(line->source));
}

// ---------------------------------------------------------------------------

@interface LogTextView ()
@property (nonatomic, strong) CADisplayLink *displayLink;
@property (nonatomic) int renderedLineCount;
@property (nonatomic) int renderedTrimGen;
// Keep showing the newest line. Only a scroll by the user switches it.
@property (nonatomic) BOOL followTail;
@property (nonatomic) BOOL showsFile;
@property (nonatomic) CGFloat laidOutOffsetY;
@property (nonatomic) CGFloat laidOutBottomY;
@end

@implementation LogTextView

// TextKit 1 with contiguous layout. The default TextKit 2 view lays out only
// around the visible area and estimates the rest, so jumping to the tail
// after a burst of lines landed in unlaid-out space: the log stayed black
// until a scroll forced layout.
- (instancetype)initWithFrame:(CGRect)frame {
    NSTextStorage *storage = [[NSTextStorage alloc] init];
    NSLayoutManager *layout = [[NSLayoutManager alloc] init];
    layout.allowsNonContiguousLayout = NO;
    [storage addLayoutManager:layout];
    NSTextContainer *container = [[NSTextContainer alloc] initWithSize:CGSizeMake(frame.size.width, CGFLOAT_MAX)];
    container.widthTracksTextView = YES;
    [layout addTextContainer:container];
    self = [super initWithFrame:frame textContainer:container];
    if (self) [self setup];
    return self;
}

- (instancetype)initWithCoder:(NSCoder *)coder {
    self = [super initWithCoder:coder];
    if (self) [self setup];
    return self;
}

- (void)setup {
    self.editable   = NO;
    self.font       = [UIFont monospacedSystemFontOfSize:11.0 weight:UIFontWeightRegular];
    self.backgroundColor = log_background_color();
    self.textColor  = log_green_color();
    self.textContainerInset = UIEdgeInsetsMake(14, 16, 24, 16);
    self.contentInsetAdjustmentBehavior = UIScrollViewContentInsetAdjustmentAlways;
    _followTail = YES;
}

- (void)didMoveToWindow {
    [super didMoveToWindow];
    // The parent can leave the window without removing this child. A scheduled
    // display link retains its target, so release it at the window boundary.
    if (!self.window) {
        [_displayLink invalidate];
        _displayLink = nil;
        return;
    }
    if (_showsFile || _displayLink) return;
    _displayLink = [CADisplayLink displayLinkWithTarget:self selector:@selector(tick)];
    _displayLink.preferredFramesPerSecond = 60;
    [_displayLink addToRunLoop:[NSRunLoop mainRunLoop] forMode:NSRunLoopCommonModes];
    [self refreshLogTextForced:_followTail];
}

- (void)showFileText:(NSString *)text {
    _showsFile = YES;
    [_displayLink invalidate];
    _displayLink = nil;
    _followTail = NO;
    self.attributedText = [self buildAttrStringForText:text];
}

- (void)setPlainText:(BOOL)plain {
    log_set_plain_text(plain);
    [self.layoutManager invalidateDisplayForCharacterRange:NSMakeRange(0, self.textStorage.length)];
}

- (void)tick {
    [self refreshLogTextForced:NO];
}

// [SETTINGS]  text, in two columns, and a long text goes on below itself. Only
// a problem has a word for how bad it is: [SETTINGS]  [WARN] text.
// Only here: the buffer and the files keep the lines as they were written.
- (NSMutableAttributedString *)buildAttrStringForText:(NSString *)text {
    UIFont *font = self.font;
    UIFont *boldFont = [UIFont monospacedSystemFontOfSize:font.pointSize weight:UIFontWeightBold];
    const int width = LOG_LINE_SOURCE_WIDTH;
    CGFloat step = [@"0" sizeWithAttributes:@{ NSFontAttributeName: font }].width;
    NSMutableParagraphStyle *para = [[NSMutableParagraphStyle alloc] init];
    para.lineSpacing = 2.0;
    para.paragraphSpacing = 3.0;
    NSParagraphStyle *headingPara = [para copy];
    para.headIndent = ceil((width + 3) * step);
    para.tabStops = @[[[NSTextTab alloc] initWithTextAlignment:NSTextAlignmentLeft location:para.headIndent options:@{}]];

    NSArray<NSString *> *lines = [text componentsSeparatedByString:@"\n"];
    NSMutableAttributedString *attr = [[NSMutableAttributedString alloc] init];
    for (NSUInteger i = 0; i < lines.count; i++) {
        // skip the trailing empty element that follows the last \n
        if (i + 1 == lines.count && lines[i].length == 0) break;
        LogLine line;
        log_line_read(lines[i].UTF8String ?: "", &line);
        NSString *rest = @(line.text) ?: @"";
        NSString *start = @"";
        const char *level = log_line_level_name(line.level);
        if (line.source[0]) {
            NSString *source = @(line.source) ?: @"";
            if (source.length > width) source = [[source substringToIndex:width - 1] stringByAppendingString:@"…"];
            start = [NSString stringWithFormat:@"[%@]\t", source];
            // Written to line up with other text than the one here.
            rest = [rest stringByReplacingOccurrencesOfString:@" {2,}" withString:@" "
                                                      options:NSRegularExpressionSearch range:NSMakeRange(0, rest.length)];
        } else if (!line.heading && rest.length) {
            start = @"\t";
        }
        NSRange sourceRange = NSMakeRange(0, line.source[0] ? start.length : 0);
        NSRange levelRange = NSMakeRange(start.length, 0);
        if (level && !line.heading) {
            NSString *word = [NSString stringWithFormat:@"[%s]", level];
            levelRange.length = word.length;
            start = [start stringByAppendingFormat:@"%@ ", word];
        }
        NSMutableAttributedString *shown = [[NSMutableAttributedString alloc]
            initWithString:[NSString stringWithFormat:@"%@%@\n", start, rest]
                attributes:@{
                    NSFontAttributeName:            font,
                    NSForegroundColorAttributeName: log_line_color(&line),
                    NSParagraphStyleAttributeName:  line.heading ? headingPara : para,
                }];
        if (sourceRange.length) [shown addAttribute:NSFontAttributeName value:boldFont range:sourceRange];
        if (levelRange.length) [shown addAttribute:NSFontAttributeName value:boldFont range:levelRange];
        [attr appendAttributedString:shown];
    }
    return attr;
}

- (CGFloat)bottomContentOffsetY {
    CGFloat minY = -self.adjustedContentInset.top;
    CGFloat maxY = self.contentSize.height - self.bounds.size.height + self.adjustedContentInset.bottom;
    return MAX(minY, maxY);
}

- (BOOL)isUserScrolling {
    return self.tracking || self.dragging || self.decelerating;
}

// UITextView learns its height in steps, and each step puts the old offset back,
// even one taken while the new offset is being set: lay out first, then check.
- (void)scrollToBottomNow {
    [self.layoutManager ensureLayoutForTextContainer:self.textContainer];
    for (int i = 0; i < 4; i++) {
        CGFloat y = [self bottomContentOffsetY];
        if (fabs(self.contentOffset.y - y) <= 0.5) break;
        [self setContentOffset:CGPointMake(self.contentOffset.x, y) animated:NO];
    }
}

// Scrolling lands here for every step, new lines or not. The position is
// compared with where the bottom was, so lines arriving under a resting finger
// don't count as scrolling away. A move while the bottom stayed put is the
// user's too, such as a tap on the status bar.
- (void)layoutSubviews {
    [super layoutSubviews];
    BOOL userScrolling = [self isUserScrolling];
    CGFloat bottom = [self bottomContentOffsetY];
    BOOL moved = fabs(self.contentOffset.y - _laidOutOffsetY) > 0.5;
    BOOL sameBottom = fabs(bottom - _laidOutBottomY) < 0.5;
    if (moved && (userScrolling || sameBottom)) {
        _followTail = self.contentOffset.y >= _laidOutBottomY - (userScrolling ? 20.0 : 1.0);
    }
    if (_followTail && !userScrolling) [self scrollToBottomNow];
    _laidOutOffsetY = self.contentOffset.y;
    // Under a finger the bottom to compare with stays the one it was at.
    if (!(_followTail && userScrolling)) _laidOutBottomY = bottom;
}

- (CGFloat)heightOfFirstLines:(int)count {
    NSString *text = self.textStorage.string;
    NSUInteger end = 0;
    for (int i = 0; i < count && end < text.length; i++) {
        end = NSMaxRange([text lineRangeForRange:NSMakeRange(end, 0)]);
    }
    if (end >= text.length) return CGFLOAT_MAX;
    NSUInteger glyph = [self.layoutManager glyphIndexForCharacterAtIndex:end];
    return CGRectGetMinY([self.layoutManager lineFragmentRectForGlyphAtIndex:glyph effectiveRange:NULL]);
}

- (void)refreshLogTextForced:(BOOL)force {
    if (force) _renderedLineCount = 0;

    int totalLines = 0, trimGen = 0;
    NSString *newText = log_snapshot_from(_renderedLineCount, &totalLines, &trimGen);

    // Buffer was trimmed: old rendered content is stale — full rebuild.
    BOOL needsRebuild = (trimGen != _renderedTrimGen);
    CGFloat readingY = 0.0;
    if (needsRebuild) {
        if (!_followTail) {
            int droppedLines = (trimGen - _renderedTrimGen) * (LOG_MAX_LINES - LOG_TRIM_TO);
            readingY = MAX(self.contentOffset.y - [self heightOfFirstLines:droppedLines],
                           -self.adjustedContentInset.top);
        }
        _renderedLineCount = 0;
        _renderedTrimGen   = trimGen;
        newText = log_snapshot_from(0, &totalLines, &trimGen);
    }

    if (!newText) return;

    NSMutableAttributedString *newAttr = [self buildAttrStringForText:newText];
    if (newAttr.length == 0) return;

    BOOL wasEmpty = (_renderedLineCount == 0);

    [self.textStorage beginEditing];
    if (needsRebuild || wasEmpty) {
        [self.textStorage replaceCharactersInRange:NSMakeRange(0, self.textStorage.length)
                               withAttributedString:newAttr];
    } else {
        [self.textStorage appendAttributedString:newAttr];
    }
    [self.textStorage endEditing];

    _renderedLineCount = totalLines;

    if (!_followTail && needsRebuild) {
        // The oldest lines are gone: stay at the lines being read.
        [self.layoutManager ensureLayoutForTextContainer:self.textContainer];
        _laidOutOffsetY = readingY;
        self.contentOffset = CGPointMake(self.contentOffset.x, readingY);
    }

    if (_followTail && ![self isUserScrolling]) {
        [self setNeedsLayout];
        __weak typeof(self) weakSelf = self;
        dispatch_async(dispatch_get_main_queue(), ^{
            __strong typeof(weakSelf) s = weakSelf;
            if (!s) return;
            if (s.followTail && ![s isUserScrolling]) {
                [s layoutIfNeeded];
                [s scrollToBottomNow];
            }
        });
    }
}

@end
