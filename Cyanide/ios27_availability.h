//
//  ios27_availability.h
//  Cyanide
//
//  What can't run on iOS 27 (Terminus) yet. Terminus gives kernel access, a
//  session inside SpringBoard, CarPlay or thermalmonitord, and (via terminus_sbx.m) root
//  sandbox-extension tokens plus APFS owner/mode writes. File tweaks on the
//  data volume work with that. Live tweaks run where the local Duo SpringBoard
//  session can pump its main run loop between remote calls; launchd sessions,
//  other-process sessions, and live loops on the devices that can't pump stay
//  off. Blocked items stay visible but disabled. To turn one on again, delete
//  its entry in ios27_availability.m. Always nil below iOS 27.
//

#ifndef ios27_availability_h
#define ios27_availability_h

#import <Foundation/Foundation.h>

NS_ASSUME_NONNULL_BEGIN

// Each returns why the item is off, or nil when it may be used.
NSString * _Nullable ios27_unavailable_key(NSString * _Nullable enabledKey);    // kSettings…Enabled
NSString * _Nullable ios27_unavailable_section(NSInteger settingsSection);      // SettingsSection
NSString * _Nullable ios27_unavailable_tool(NSString * _Nullable tool);         // "reboot", "procmgr", "lara.<LaraTool>", …

// A13 devices (iPhone 11 models, SE 2, iPad 9) don't get live tweaks and scripts
// at all: they, the Sources tab and the repo packages aren't even listed there.
// Everything that is applied once stays.
BOOL ios27_live_tweaks_removed(void);
BOOL ios27_removed_key(NSString * _Nullable enabledKey);
BOOL ios27_removed_section(NSInteger settingsSection);

NS_ASSUME_NONNULL_END

#endif /* ios27_availability_h */
