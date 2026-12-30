//
//  font_overwrite.m
//  Cyanide
//
//  See font_overwrite.h; the writing itself is in utils/system_file_cache.m.
//

#import "font_overwrite.h"
#import "font_patcher.h"
#import "remote_objc.h"
#import <signal.h>
#import "../LogTextView.h"
#import "../TaskRop/RemoteCall.h"
#import "../kexploit/kernel_session.h"
#import "../utils/ProcessTelemetry.h"
#import "../utils/system_file_cache.h"
#import <sys/stat.h>
#import <sys/sysctl.h>
#import <unistd.h>

#pragma mark - Targets and files

NSString *fontow_target_title(FontOWTarget target)
{
    switch (target) {
        case FontOWTargetSystem: return @"System Font";
        case FontOWTargetItalic: return @"Italic";
        case FontOWTargetMono:   return @"Monospaced";
        case FontOWTargetClock:  return @"Lock Screen Clock";
        default:                 return @"?";
    }
}

NSString *fontow_target_path(FontOWTarget target)
{
    switch (target) {
        case FontOWTargetSystem: return @"/System/Library/Fonts/Core/SFUI.ttf";
        case FontOWTargetItalic: return @"/System/Library/Fonts/Core/SFUIItalic.ttf";
        case FontOWTargetMono:   return @"/System/Library/Fonts/Core/SFUIMono.ttf";
        // Every clock style's font (".SF Soft Numeric" for the default one,
        // Rounded, Stencil, Rail, New York, ...): one collection.
        case FontOWTargetClock:  return @"/System/Library/Fonts/Core/ADTNumeric.ttc";
        default:                 return nil;
    }
}

unsigned long long fontow_target_size(FontOWTarget target)
{
    struct stat st;
    NSString *path = fontow_target_path(target);
    return path && stat(path.fileSystemRepresentation, &st) == 0 ? (unsigned long long)st.st_size : 0;
}

static NSString *fontow_dir(NSString *sub)
{
    NSString *docs = NSSearchPathForDirectoriesInDomains(NSDocumentDirectory, NSUserDomainMask, YES).firstObject;
    NSString *dir = [docs stringByAppendingPathComponent:sub];
    [NSFileManager.defaultManager createDirectoryAtPath:dir withIntermediateDirectories:YES attributes:nil error:nil];
    return dir;
}

static NSString *fontow_backup_path(FontOWTarget target)
{
    return [fontow_dir(@"Fonts/Originals") stringByAppendingPathComponent:fontow_target_path(target).lastPathComponent];
}

NSArray<NSString *> *fontow_imported_fonts(void)
{
    NSString *dir = fontow_dir(@"Fonts");
    NSMutableArray *out = [NSMutableArray array];
    for (NSString *name in [NSFileManager.defaultManager contentsOfDirectoryAtPath:dir error:nil]) {
        NSString *ext = name.pathExtension.lowercaseString;
        if ([@[ @"ttf", @"otf", @"ttc" ] containsObject:ext]) [out addObject:[dir stringByAppendingPathComponent:name]];
    }
    [out sortUsingComparator:^NSComparisonResult(NSString *a, NSString *b) {
        NSDate *da = [NSFileManager.defaultManager attributesOfItemAtPath:a error:nil].fileModificationDate;
        NSDate *db = [NSFileManager.defaultManager attributesOfItemAtPath:b error:nil].fileModificationDate;
        return [db compare:da];
    }];
    return out;
}

NSString *fontow_import(NSURL *url, NSString **errorOut)
{
    NSString *ext = url.pathExtension.lowercaseString;
    if (![@[ @"ttf", @"otf", @"ttc" ] containsObject:ext]) {
        if (errorOut) *errorOut = @"Pick a .ttf, .otf or .ttc font.";
        return nil;
    }
    BOOL scoped = [url startAccessingSecurityScopedResource];
    NSString *dest = [fontow_dir(@"Fonts") stringByAppendingPathComponent:url.lastPathComponent];
    [NSFileManager.defaultManager removeItemAtPath:dest error:nil];
    NSError *err = nil;
    BOOL ok = [NSFileManager.defaultManager copyItemAtURL:url toURL:[NSURL fileURLWithPath:dest] error:&err];
    if (scoped) [url stopAccessingSecurityScopedResource];
    if (!ok && errorOut) *errorOut = err.localizedDescription ?: @"The font couldn't be copied.";
    return ok ? dest : nil;
}

#pragma mark - Replaced since boot

static long long fontow_boot_epoch(void)
{
    struct timeval bt = {0};
    size_t len = sizeof(bt);
    return sysctlbyname("kern.boottime", &bt, &len, NULL, 0) == 0 ? (long long)bt.tv_sec : 0;
}

static NSString *fontow_marker_key(FontOWTarget target)
{
    return [@"FontOverwriteReplacedBoot_" stringByAppendingString:fontow_target_path(target).lastPathComponent];
}

bool fontow_is_replaced(FontOWTarget target)
{
    long long boot = fontow_boot_epoch();
    return boot && [NSUserDefaults.standardUserDefaults integerForKey:fontow_marker_key(target)] == boot;
}

static void fontow_set_replaced(FontOWTarget target, bool replaced)
{
    NSUserDefaults *d = NSUserDefaults.standardUserDefaults;
    if (replaced) [d setInteger:(NSInteger)fontow_boot_epoch() forKey:fontow_marker_key(target)];
    else [d removeObjectForKey:fontow_marker_key(target)];
}

#pragma mark - Writing into the file cache

static bool fontow_write_file_cache(NSString *path, NSData *data, NSString **why, size_t *stoppedAt)
{
    switch (system_file_cache_write(path, data, stoppedAt)) {
        case SystemFileCacheOK: return true;
        case SystemFileCacheUnreadable:
            *why = [NSString stringWithFormat:@"%@ can't be read.", path.lastPathComponent];
            break;
        case SystemFileCacheTooLarge: {
            struct stat st = {0};
            stat(path.fileSystemRepresentation, &st);
            *why = [NSString stringWithFormat:@"The font is %@, larger than the system's %@: it has to fit.",
                    [NSByteCountFormatter stringFromByteCount:(long long)data.length countStyle:NSByteCountFormatterCountStyleFile],
                    [NSByteCountFormatter stringFromByteCount:(long long)st.st_size countStyle:NSByteCountFormatterCountStyleFile]];
            break;
        }
        case SystemFileCacheNotMapped:
            *why = @"The system font couldn't be mapped.";
            break;
        case SystemFileCacheNoObject:
            *why = @"The font file's object wasn't found in Cyanide's memory map.";
            break;
        case SystemFileCachePageNotWritable:
            *why = @"A page of the font couldn't be mapped writable.";
            break;
        case SystemFileCacheNotSeen:
            *why = @"The font was written, but a new reader doesn't see it. Restart the device to be safe.";
            break;
    }
    return false;
}

#pragma mark - Processes holding the old font

// The Lock Screen isn't SpringBoard: PosterBoard draws the clock, chronod
// manages the widgets and each widget is drawn by its own extension process
// (e.g. the clock widget's). A respring leaves them all running with the font
// they already loaded. Ended from inside SpringBoard (Cyanide may not signal
// them; it runs in a SpringBoard session here), launchd and chronod start them
// again and they load the font as it is now. The process list comes from a
// system trace, as in the Process Viewer, not from kernel memory.
static void fontow_restart_font_users(FontOWTarget target)
{
    if (target == FontOWTargetMono) return;   // neither the clock nor the widgets use it
    __block NSArray<CyanideProcessInfo *> *processes = nil;
    dispatch_semaphore_t done = dispatch_semaphore_create(0);
    dispatch_async(dispatch_get_main_queue(), ^{
        [CyanideProcessTelemetry captureSnapshotWithCompletion:^(CyanideProcessTrace *trace, NSError *error) {
            processes = trace.processes;
            dispatch_semaphore_signal(done);
        }];
    });
    if (dispatch_semaphore_wait(done, dispatch_time(DISPATCH_TIME_NOW, 10 * NSEC_PER_SEC)) != 0 || !processes) {
        printf("[FONTOW] no process list; the Lock Screen keeps the old font until a restart\n");
        return;
    }
    for (CyanideProcessInfo *p in processes) {
        bool lockScreen = [p.name isEqualToString:@"PosterBoard"] || [p.name isEqualToString:@"chronod"] ||
                          [p.name containsString:@"Widget"];
        if (!lockScreen || p.pid <= 1) continue;
        uint64_t rc = r_dlsym_call(R_TIMEOUT, "kill", (uint64_t)p.pid, SIGKILL, 0, 0, 0, 0, 0, 0);
        printf("[FONTOW] restarted %s (pid %d): %s\n", p.name.UTF8String, p.pid,
               r_last_call_ok() && rc == 0 ? "ok" : "not allowed or failed");
    }
}

#pragma mark - Apply and restore

// Apple's system fonts: the SF families (".SF UI", "SF Pro", ...) and the
// clock's (".SF Numeric", ".ADT Slab Numeric", ".New York Numeric") -- and
// not adapted by Cyanide, which keeps a collection's names.
static bool fontow_is_apple_font(NSData *font, NSString *family)
{
    NSString *f = [family stringByTrimmingCharactersInSet:[NSCharacterSet characterSetWithCharactersInString:@". "]];
    bool apple = [f hasPrefix:@"SF"] || [f hasPrefix:@"San Francisco"] || [f hasPrefix:@"ADT"] || [f hasPrefix:@"New York"];
    return apple && !fontpatch_is_adapted(font);
}

bool fontow_apply(FontOWTarget target, NSString *fontPath, FontOWProgress progress, NSString **result)
{
    __autoreleasing NSString *dummy = nil;
    if (!result) result = &dummy;
    if (!kernel_session_ready()) { *result = @"Kernel access isn't active."; return false; }
    if (progress) progress(FontOWPhasePrepare, @"Backing up the original and adapting the new font.");
    NSString *path = fontow_target_path(target);
    NSData *font = [NSData dataWithContentsOfFile:fontPath options:NSDataReadingMappedIfSafe error:nil];
    if (!path || !font.length) { *result = @"The font couldn't be read."; return false; }

    // Back the original up while it still is the original -- and only if it
    // looks like Apple's: a replaced font must never become
    // the "original" Restore writes back.
    NSString *backup = fontow_backup_path(target);
    if (!fontow_is_replaced(target)) {
        NSData *current = [NSData dataWithContentsOfFile:path options:NSDataReadingMappedIfSafe error:nil];
        NSString *family = fontpatch_family_name(current);
        printf("[FONTOW] %s is now '%s'\n", path.UTF8String, (family ?: @"?").UTF8String);
        if (!fontow_is_apple_font(current, family)) {
            *result = [NSString stringWithFormat:@"%@ is '%@'%@ right now, not Apple's font, so it isn't backed up as the original. Restart the device, then try again.",
                       path.lastPathComponent, family ?: @"unknown", fontpatch_is_adapted(current) ? @" from Cyanide" : @""];
            log_user("[FONTOW] %s\n", (*result).UTF8String);
            return false;
        }
        [NSFileManager.defaultManager removeItemAtPath:backup error:nil];
        NSError *err = nil;
        if (![NSFileManager.defaultManager copyItemAtPath:path toPath:backup error:&err]) {
            *result = [NSString stringWithFormat:@"The original couldn't be backed up (%@); nothing was changed.",
                       err.localizedDescription];
            return false;
        }
    } else if (![NSFileManager.defaultManager fileExistsAtPath:backup]) {
        *result = @"The original's backup is missing; restart the device before replacing it again.";
        return false;
    }

    // A plain font in place of a variable system font: iOS wouldn't find the
    // weights it asks for and fall back to another font; in place of a
    // collection, it wouldn't find the other faces. Adapt it first,
    // against the original (the file itself may hold a replaced font now).
    NSString *note = nil;
    NSData *originalForPatch = [NSData dataWithContentsOfFile:backup options:NSDataReadingMappedIfSafe error:nil];
    NSString *sourceError = nil;
    if (originalForPatch && !fontpatch_source_usable(originalForPatch, font, &sourceError)) {
        *result = [NSString stringWithFormat:@"%@ can't be used as the %@: %@", fontPath.lastPathComponent,
                   fontow_target_title(target).lowercaseString, sourceError];
        log_user("[FONTOW] %s\n", (*result).UTF8String);
        return false;
    }
    if (originalForPatch && fontpatch_needed(originalForPatch, font)) {
        NSString *patchError = nil;
        NSData *adapted = fontpatch_adapt(originalForPatch, font, &patchError, &note);
        if (!adapted) {
            *result = [NSString stringWithFormat:@"%@ can't be used as the %@: %@", fontPath.lastPathComponent,
                       fontow_target_title(target).lowercaseString, patchError];
            log_user("[FONTOW] %s\n", (*result).UTF8String);
            return false;
        }
        font = adapted;
    }

    NSString *why = nil;
    size_t stopped = 0;
    if (progress) progress(FontOWPhaseWrite, path.lastPathComponent);
    bool ok = fontow_write_file_cache(path, font, &why, &stopped);
    if (ok) {
        fontow_set_replaced(target, true);
        if (progress) progress(FontOWPhaseDisconnect, target == FontOWTargetMono ? @"This takes a few seconds."
                                                                                : @"Restarting the Lock Screen and widgets first.");
        fontow_restart_font_users(target);
    } else if (!fontow_is_replaced(target)) {
        // A failure part-way leaves the new font in the pages before it: put
        // the original back. The failed page and everything after it were
        // never touched, so stopping at the same page again still means the
        // whole file is the original.
        NSData *original = [NSData dataWithContentsOfFile:backup options:NSDataReadingMappedIfSafe error:nil];
        NSString *ignored = nil;
        size_t undoStopped = 0;
        bool undone = stopped == 0 ||   // nothing was written
                      (original.length && (fontow_write_file_cache(path, original, &ignored, &undoStopped) ||
                                           (undoStopped && undoStopped >= stopped)));
        printf("[FONTOW] after the failure, original written back: %s\n", undone ? "yes" : "partly");
        why = [why stringByAppendingString:undone ? @" Nothing was changed."
                                                  : @" Restart the device before respringing, to be safe."];
    }
    *result = ok ? [NSString stringWithFormat:@"%@ replaced with %@%@. Respring to see it; restart or Restore to undo.",
                    fontow_target_title(target), fontPath.lastPathComponent,
                    note ? [NSString stringWithFormat:@" (%@)", note] : @""]
                 : why;
    log_user("[FONTOW] %s\n", (*result).UTF8String);
    return ok;
}

bool fontow_restore(FontOWTarget target, FontOWProgress progress, NSString **result)
{
    __autoreleasing NSString *dummy = nil;
    if (!result) result = &dummy;
    if (!fontow_is_replaced(target)) { *result = @"It's the original already."; return true; }
    if (!kernel_session_ready()) { *result = @"Kernel access isn't active."; return false; }
    if (progress) progress(FontOWPhasePrepare, fontow_target_path(target).lastPathComponent);
    NSData *original = [NSData dataWithContentsOfFile:fontow_backup_path(target) options:NSDataReadingMappedIfSafe error:nil];
    NSString *backupFamily = fontpatch_family_name(original);
    NSString *currentFamily = fontpatch_family_name([NSData dataWithContentsOfFile:fontow_target_path(target)
                                                                          options:NSDataReadingMappedIfSafe error:nil]);
    printf("[FONTOW] restore %s: file is '%s', backup is '%s'\n", fontow_target_path(target).UTF8String,
           (currentFamily ?: @"?").UTF8String, (backupFamily ?: @"?").UTF8String);
    if (!fontow_is_apple_font(original, backupFamily)) {
        *result = [NSString stringWithFormat:@"The backup isn't Apple's font ('%@'). Restart the device: that always brings the original back.",
                   backupFamily ?: @"unknown"];
        return false;
    }
    if (original.length != fontow_target_size(target)) {
        *result = @"The backup doesn't match the system's font; restart the device to restore it.";
        return false;
    }
    NSString *why = nil;
    if (progress) progress(FontOWPhaseWrite, fontow_target_path(target).lastPathComponent);
    bool ok = fontow_write_file_cache(fontow_target_path(target), original, &why, NULL);
    if (ok) {
        fontow_set_replaced(target, false);
        if (progress) progress(FontOWPhaseDisconnect, target == FontOWTargetMono ? @"This takes a few seconds."
                                                                                : @"Restarting the Lock Screen and widgets first.");
        fontow_restart_font_users(target);
    }
    *result = ok ? [NSString stringWithFormat:@"%@ restored. Respring to see it.", fontow_target_title(target)] : why;
    log_user("[FONTOW] %s\n", (*result).UTF8String);
    return ok;
}
