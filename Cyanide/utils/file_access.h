//
//  file_access.h
//  Cyanide
//
//  File access under /private/var/mobile on iOS 27, through hotd0g (WQHotdog.h).
//  It needs neither the exploit nor a SpringBoard session. Folders outside
//  /private/var/mobile (app bundles, system groups) stay out of reach.
//

#import <Foundation/Foundation.h>

// Whether file tools use this route: iOS 27 and later.
BOOL file_access_applies(void);
// nil when hotd0g's signing identity looks usable. Otherwise a user-facing
// reason: some signers change the application-identifier so the Siri Shortcuts
// service refuses Cyanide, and hotd0g cannot work until it is signed again.
NSString * _Nullable file_access_identity_problem(void);
// Whether a folder can be opened right now. Cheap; asks for nothing.
BOOL file_access_opens(NSString *path);
// Opens the folders the file tools use. Blocking (XPC): off the main thread.
// Access lasts until Cyanide quits. *message says why it failed.
BOOL file_access_ensure(NSString **message);
// The same for one folder: iOS 27.2.1 refuses some Library folders under the
// grant for Library itself.
BOOL file_access_ensure_path(NSString *path);
// iOS may open folders inside a folder it won't list (/private/var/mobile
// itself, for one). The names of the known ones that open, or nil if this
// isn't such a folder. Blocking.
NSArray<NSString *> *file_access_known_children(NSString *path);

// WQ Files covers app data, caches and backups on iOS 27 without the exploit;
// the File Browser and System Cleanup point there.
#define kWQFilesURL @"https://github.com/kolbicz/WQFiles"
