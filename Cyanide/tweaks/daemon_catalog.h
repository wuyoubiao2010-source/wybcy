//
//  daemon_catalog.h
//
//  The launchd daemons Cyanide offers to disable through disabled.plist.
//  Only labels listed here are ever written. The groups follow Nugget's
//  daemon list (leminlimez/Nugget, src/tweaks/daemons_tweak.py), which is
//  widely used on stock iOS 17/18, minus com.apple.homed (HomeKit), which
//  Nugget folds into Screen Time.
//

#import <Foundation/Foundation.h>

@interface CYDaemonGroup : NSObject
@property (nonatomic, readonly, copy) NSString *identifier;
@property (nonatomic, readonly, copy) NSString *title;
@property (nonatomic, readonly, copy) NSString *summary;   // what stops when disabled
@property (nonatomic, readonly, copy) NSString *symbol;    // SF Symbol
@property (nonatomic, readonly, copy) NSArray<NSString *> *labels;
// Set for groups whose loss is easy to notice (Wallet, Siri, Location, …):
// shown in the list and confirmed before disabling.
@property (nonatomic, readonly, copy) NSString *caution;
// Services other parts of iOS rely on: hidden unless the user turns on
// "Show Advanced" (the riskier ones to disable).
@property (nonatomic, readonly) BOOL advanced;
@end

NSArray<CYDaemonGroup *> *daemon_catalog_groups(void);
BOOL daemon_catalog_contains_label(NSString *label);
// Labels that were offered by older Cyanide catalogs but are intentionally not
// part of the current disable catalog. They are recovery-only: an existing
// disabled entry may be removed, but a new disable may never be written.
BOOL daemon_catalog_is_legacy_label(NSString *label);
BOOL daemon_catalog_change_is_allowed(NSString *label, BOOL disable);
// iOS 27 has launchd read a DisableAllowed key from the per-board jetsam
// properties. A job marked DisableAllowed=false is force-enabled: launchd
// loads it even when disabled.plist lists it. Read from this board's file;
// empty where the file or the key is absent (iOS 26 and earlier).
NSArray<NSString *> *daemon_catalog_force_enabled_labels(void);
BOOL daemon_catalog_label_is_force_enabled(NSString *label);
// NO when any Software Update daemon Cyanide's OTA switch relies on is
// force-enabled. The whole update block is then pointless: even the remaining
// labels leaving softwareupdated/OTATaskingAgent running keeps updates
// available, so the switch must not be offered.
BOOL daemon_catalog_ota_disable_supported(void);
CYDaemonGroup *daemon_catalog_legacy_recovery_group(NSDictionary *disabled);
// The executable name a label most likely runs, when launchd's job cache
// can't be read: the label's last component, with known exceptions.
NSString *daemon_catalog_executable_guess(NSString *label);
