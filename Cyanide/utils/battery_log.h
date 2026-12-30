//
//  battery_log.h
//  Cyanide
//
//  The newest battery entry of iOS's own power log. Much faster than asking
//  SpringBoard, which some phones can't do at all. Needs file access to /private/var; the log
//  belongs to mobile, so no owner or mode changes are needed.
//

#import <Foundation/Foundation.h>

NS_ASSUME_NONNULL_BEGIN

// AppleSmartBattery's key names and units (Temperature in hundredths of °C).
// nil with a reason when the log can't be found or read. Works on a private
// copy, never on the live database. Blocking: call off the main thread.
NSDictionary<NSString *, NSNumber *> * _Nullable battery_log_read(NSString * _Nullable * _Nullable error);

// The database part, separate for the tests.
NSDictionary<NSString *, NSNumber *> * _Nullable battery_log_read_database(NSString *path,
                                                                           NSString * _Nullable * _Nullable error);

NS_ASSUME_NONNULL_END
