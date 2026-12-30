//
//  battery_log.m
//  Cyanide
//

#import "battery_log.h"
@import SQLite3;

static NSString * const kSystemGroups = @"/private/var/containers/Shared/SystemGroup";
static NSString * const kBatteryTable = @"PLBatteryAgent_EventBackward_Battery";

NSDictionary<NSString *, NSNumber *> *battery_log_read_database(NSString *path, NSString **error)
{
    sqlite3 *db = NULL;
    sqlite3_stmt *stmt = NULL;
    NSMutableDictionary<NSString *, NSNumber *> *out = [NSMutableDictionary dictionary];
    // Read-write, because opening the copy replays its -wal file.
    int rc = sqlite3_open_v2(path.fileSystemRepresentation, &db, SQLITE_OPEN_READWRITE, NULL);
    if (rc == SQLITE_OK) {
        // All columns: their set differs between iOS versions.
        NSString *sql = [NSString stringWithFormat:@"SELECT * FROM %@ ORDER BY timestamp DESC LIMIT 1", kBatteryTable];
        rc = sqlite3_prepare_v2(db, sql.UTF8String, -1, &stmt, NULL);
    }
    if (rc == SQLITE_OK) rc = sqlite3_step(stmt);
    if (rc == SQLITE_ROW) {
        NSSet *wanted = [NSSet setWithArray:@[ @"CycleCount", @"DesignCapacity", @"NominalChargeCapacity",
            @"AppleRawMaxCapacity", @"MaximumCapacityPercent", @"Temperature", @"Voltage",
            @"InstantAmperage", @"Amperage" ]];
        for (int i = 0; i < sqlite3_column_count(stmt); i++) {
            NSString *name = @(sqlite3_column_name(stmt, i) ?: "");
            int type = sqlite3_column_type(stmt, i);
            if (![wanted containsObject:name] || (type != SQLITE_INTEGER && type != SQLITE_FLOAT)) continue;
            out[name] = @(sqlite3_column_double(stmt, i));
        }
        // The log keeps whole degrees, the battery driver hundredths.
        NSNumber *temperature = out[@"Temperature"];
        if (temperature != nil && fabs(temperature.doubleValue) < 150) out[@"Temperature"] = @(temperature.doubleValue * 100.0);
    } else if (error) {
        *error = rc == SQLITE_DONE ? @"The battery log has no entries."
            : [NSString stringWithFormat:@"The battery log could not be read (%s).", db ? sqlite3_errmsg(db) : "no database"];
    }
    sqlite3_finalize(stmt);
    sqlite3_close(db);
    if (rc == SQLITE_ROW && out[@"CycleCount"] == nil) {
        if (error) *error = @"The battery log has no cycle count.";
        return nil;
    }
    return out.count ? out : nil;
}

static NSString *battery_log_find(NSString **error)
{
    NSFileManager *fm = NSFileManager.defaultManager;
    NSError *listError = nil;
    NSArray *groups = [fm contentsOfDirectoryAtPath:kSystemGroups error:&listError];
    for (NSString *group in groups) {
        NSString *path = [[kSystemGroups stringByAppendingPathComponent:group]
            stringByAppendingPathComponent:@"Library/BatteryLife/CurrentPowerlog.PLSQL"];
        if ([fm fileExistsAtPath:path]) return path;
    }
    if (error) *error = groups ? @"iOS's battery log was not found."
        : [NSString stringWithFormat:@"iOS's battery log can't be reached (%@).", listError.localizedDescription];
    return nil;
}

NSDictionary<NSString *, NSNumber *> *battery_log_read(NSString **error)
{
    NSString *live = battery_log_find(error);
    if (!live) return nil;
    NSFileManager *fm = NSFileManager.defaultManager;
    NSString *dir = [NSTemporaryDirectory() stringByAppendingPathComponent:
        [@"battery-log-" stringByAppendingString:NSUUID.UUID.UUIDString]];
    NSString *copy = [dir stringByAppendingPathComponent:@"log.db"];
    NSDictionary *result = nil;
    NSError *copyError = nil;
    if ([fm createDirectoryAtPath:dir withIntermediateDirectories:YES attributes:nil error:&copyError] &&
        [fm copyItemAtPath:live toPath:copy error:&copyError]) {
        // The newest entries may still be in the write-ahead log.
        NSString *wal = [live stringByAppendingString:@"-wal"];
        if ([fm fileExistsAtPath:wal]) [fm copyItemAtPath:wal toPath:[copy stringByAppendingString:@"-wal"] error:NULL];
        result = battery_log_read_database(copy, error);
    } else if (error) {
        *error = [NSString stringWithFormat:@"iOS's battery log could not be copied (%@).", copyError.localizedDescription];
    }
    [fm removeItemAtPath:dir error:NULL];
    return result;
}
