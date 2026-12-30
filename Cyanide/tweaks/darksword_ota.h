//
//  darksword_ota.h
//

#ifndef darksword_ota_h
#define darksword_ota_h

#import <stdbool.h>

bool darksword_ota_set_disabled(bool disabled);

// Reads current OTA state from the launchd disabled.plist. Returns:
//   -2 = no filesystem access (sandbox tokens/hotd0g and live/parked KRW all
//        failed); the caller may offer a full exploit run and retry
//   -1 = filesystem access worked, but the plist could not be read or parsed
//    0 = enabled (none of our update daemons are blocked)
//    1 = fully disabled (all of our update daemons are blocked)
//    2 = partially disabled (some but not all)
int darksword_ota_read_disabled(void);

// Retries a launchd plist folder-mode restore left behind by an interrupted
// write. No-op when nothing is pending or kernel access is not ready.
void darksword_ota_retry_pending_dir_restore(void);

// Gives this app read/write access to /private/var (launchd token, sandbox
// patch or a borrowed daemon extension). Uses this boot's cached root tokens
// after a Terminus run, so a read does not need a live kernel session.
bool darksword_prepare_var_rw(void);
// Byte offset of a MobileGestalt key's value inside the cache's CacheData
// blob, found through libMobileGestalt's own key table; -1 if not found.
long ota_find_mobilegestalt_cachedata_offset(const char *mgKey);

#ifdef __OBJC__
#import <Foundation/Foundation.h>
// Human-readable reason for the most recent OTA write failure (also logged
// via log_user so it lands in exported live logs). nil when none recorded.
NSString *darksword_ota_last_error(void);
// launchd's disabled.plist for any Daemons-catalog label (daemon_catalog.h).
// The read needs only sandbox access (cached root tokens suffice); applying a
// change also needs live kernel access for any APFS owner/mode widening.
// Changes take effect after a restart.
// Returns the plist's contents, or nil if it couldn't be read.
NSDictionary<NSString *, id> *launchd_disabled_read(void);
// changes: label -> @YES (disable) / @NO (enable, i.e. remove the entry).
// Current catalog labels support both directions. A fixed set of labels from
// older catalogs supports only @NO recovery; all other labels are refused.
bool launchd_disabled_apply(NSDictionary<NSString *, NSNumber *> *changes);
#endif

#endif
