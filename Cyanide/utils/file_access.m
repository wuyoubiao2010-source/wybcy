//
//  file_access.m
//  Cyanide
//

#import "file_access.h"
#import "WQHotdog.h"
#import "../LogTextView.h"
#import <dirent.h>
#import <errno.h>

static NSString * const kFAMobile = @"/private/var/mobile";

BOOL file_access_applies(void)
{
    static BOOL applies;
    static dispatch_once_t once;
    dispatch_once(&once, ^{
        applies = NSProcessInfo.processInfo.operatingSystemVersion.majorVersion >= 27;
    });
    return applies;
}

NSString * _Nullable file_access_identity_problem(void)
{
    if (!file_access_applies()) return nil;
    static NSString *problem;
    static dispatch_once_t once;
    dispatch_once(&once, ^{
        problem = wq_hotdog_signature_problem();
    });
    return problem;
}

BOOL file_access_opens(NSString *path)
{
    DIR *dir = path.length ? opendir(path.fileSystemRepresentation) : NULL;
    if (!dir) return NO;
    closedir(dir);
    return YES;
}

BOOL file_access_ensure_path(NSString *path)
{
    if (file_access_opens(path)) return YES;
    int error = errno;
    if (error == ENOENT || error == ENOTDIR || !file_access_applies() || !wq_hotdog_supports(path)) return NO;
    NSString *identity = file_access_identity_problem();
    if (identity) {
        static dispatch_once_t logged;
        dispatch_once(&logged, ^{
            printf("[FILES] hotd0g unavailable: %s\n", identity.UTF8String);
        });
        return NO;
    }
    // One request at a time; a second caller finds the folder open.
    static NSObject *lock;
    static dispatch_once_t once;
    dispatch_once(&once, ^{ lock = [NSObject new]; });
    @synchronized (lock) {
        if (file_access_opens(path)) return YES;
        // The handle is kept for as long as Cyanide runs: releasing it would
        // take the access away again.
        int64_t handle = wq_hotdog_token(path);
        BOOL opens = file_access_opens(path);
        printf("[FILES] hotd0g %s: %s (%lld)\n", path.UTF8String, opens ? "open" : "refused", (long long)handle);
        return opens;
    }
}

BOOL file_access_ensure(NSString **message)
{
    NSArray<NSString *> *folders = @[ [kFAMobile stringByAppendingPathComponent:@"Containers/Data/Application"],
                                      [kFAMobile stringByAppendingPathComponent:@"Library"] ];
    (void)file_access_ensure_path(kFAMobile);   // usually covers the rest
    NSUInteger open = 0;
    for (NSString *folder in folders) if (file_access_ensure_path(folder)) open++;
    if (open == folders.count) return YES;
    if (message) {
        NSString *signature = file_access_identity_problem();
        NSString *identity = wq_hotdog_identity_problem();
        if (signature) *message = signature;
        else if (identity) *message = identity;
        else if (wq_hotdog_service_refused())
            *message = @"The Shortcuts service, which file access goes through, isn't answering. Restart the device, then try again.";
        else if (!wq_hotdog_has_carrier())
            *message = @"File access needs a Files bookmark, and none was found. Turn on iCloud Drive, then try again.";
        else *message = @"iOS refused file access. Check the log.";
    }
    return NO;
}

NSArray<NSString *> *file_access_known_children(NSString *path)
{
    if (!file_access_applies()) return nil;
    static NSDictionary<NSString *, NSArray<NSString *> *> *known;
    static dispatch_once_t once;
    dispatch_once(&once, ^{
        known = @{
            @"": @[ @"Containers", @"Library", @"Media" ],
            @"/Containers": @[ @"Data", @"Shared" ],
            @"/Containers/Data": @[ @"Application", @"InternalDaemon", @"PluginKitPlugin", @"System" ],
            @"/Containers/Shared": @[ @"AppGroup" ],
        };
    });
    if ([path hasPrefix:@"/var/"]) path = [@"/private" stringByAppendingString:path];
    if (![path hasPrefix:kFAMobile]) return nil;
    NSArray<NSString *> *names = known[[path substringFromIndex:kFAMobile.length]];
    if (!names) return nil;
    NSMutableArray<NSString *> *open = [NSMutableArray array];
    for (NSString *name in names) {
        NSString *child = [path stringByAppendingPathComponent:name];
        // A folder that doesn't open itself still leads to those that do.
        if (file_access_ensure_path(child) || file_access_known_children(child).count) [open addObject:name];
    }
    return open;
}
