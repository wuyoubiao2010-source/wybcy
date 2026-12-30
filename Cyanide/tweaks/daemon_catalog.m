//
//  daemon_catalog.m
//

#import "daemon_catalog.h"
#import <errno.h>
#import <stdio.h>
#import <sys/sysctl.h>

@interface CYDaemonGroup ()
@property (nonatomic, copy) NSString *identifier;
@property (nonatomic, copy) NSString *title;
@property (nonatomic, copy) NSString *summary;
@property (nonatomic, copy) NSString *symbol;
@property (nonatomic, copy) NSArray<NSString *> *labels;
@property (nonatomic, copy) NSString *caution;
@property (nonatomic) BOOL advanced;
@end

@implementation CYDaemonGroup
@end

static CYDaemonGroup *group(NSString *identifier, NSString *title, NSString *symbol, NSString *summary,
                            NSString *caution, NSArray<NSString *> *labels)
{
    CYDaemonGroup *g = [CYDaemonGroup new];
    g.identifier = identifier;
    g.title = title;
    g.symbol = symbol;
    g.summary = summary;
    g.caution = caution;
    g.labels = labels;
    return g;
}

static CYDaemonGroup *advanced(NSString *identifier, NSString *title, NSString *symbol, NSString *summary,
                               NSString *caution, NSArray<NSString *> *labels)
{
    CYDaemonGroup *g = group(identifier, title, symbol, summary, caution, labels);
    g.advanced = YES;
    return g;
}

// The jetsam properties file launchd reads for this board. The device tree's
// target-type is "<board>AP" (D421AP); the file is named for <board>
// (com.apple.jetsamproperties.D421.plist).
static NSString *daemon_catalog_jetsam_properties_path(void)
{
    char raw[256] = {0};
    size_t rawLength = sizeof(raw) - 1;
    if (sysctlbyname("hw.targettype", raw, &rawLength, NULL, 0) != 0 || raw[0] == 0) {
        printf("[DAEMONS] hw.targettype unavailable (errno=%d); force-enabled jobs not known\n", errno);
        return nil;
    }
    NSString *target = [NSString stringWithUTF8String:raw] ?: @"";
    if (!target.length) return nil;
    NSMutableArray<NSString *> *candidates = [NSMutableArray arrayWithObject:target];
    if ([target hasSuffix:@"AP"] && target.length > 2) {
        [candidates insertObject:[target substringToIndex:target.length - 2] atIndex:0];
    }
    for (NSString *candidate in candidates) {
        NSString *path = [@"/System/Library/LaunchDaemons"
            stringByAppendingPathComponent:[NSString stringWithFormat:
                @"com.apple.jetsamproperties.%@.plist", candidate]];
        if ([NSFileManager.defaultManager isReadableFileAtPath:path]) return path;
    }
    printf("[DAEMONS] no readable jetsam properties for target %s; force-enabled jobs not known\n",
           target.UTF8String);
    return nil;
}

// The pure parser is separate so the tests can exercise it against a fixture.
// launchd reads the Daemon and XPCService Override dictionaries under
// Version4; DisableAllowed=false there means the job cannot be disabled.
static NSSet<NSString *> *daemon_catalog_force_enabled_labels_in_root(id root)
{
    NSMutableSet<NSString *> *set = [NSMutableSet set];
    if (![root isKindOfClass:NSDictionary.class]) return set;
    // The jetsam file can carry several schema versions; launchd uses the
    // newest one. Follow it rather than mixing in old versions' overrides.
    NSDictionary *current = nil;
    NSInteger currentVersion = 0;
    for (id versionKey in (NSDictionary *)root) {
        if (![versionKey isKindOfClass:NSString.class] || ![versionKey hasPrefix:@"Version"]) continue;
        NSInteger number = [[(NSString *)versionKey substringFromIndex:7] integerValue];
        id version = ((NSDictionary *)root)[versionKey];
        if (number > currentVersion && [version isKindOfClass:NSDictionary.class]) {
            currentVersion = number;
            current = version;
        }
    }
    if (!current) return set;
    for (NSString *kind in @[ @"Daemon", @"XPCService" ]) {
        id jobKind = current[kind];
        if (![jobKind isKindOfClass:NSDictionary.class]) continue;
        id override = ((NSDictionary *)jobKind)[@"Override"];
        if (![override isKindOfClass:NSDictionary.class]) continue;
        for (id label in (NSDictionary *)override) {
            if (![label isKindOfClass:NSString.class]) continue;
            id props = ((NSDictionary *)override)[label];
            if (![props isKindOfClass:NSDictionary.class]) continue;
            id allowed = ((NSDictionary *)props)[@"DisableAllowed"];
            if ([allowed isKindOfClass:NSNumber.class] && ![(NSNumber *)allowed boolValue])
                [set addObject:label];
        }
    }
    return [set copy];
}

// The set is fixed for the life of the process: launchd reads the file at
// bootstrap and so do we.
static NSSet<NSString *> *daemon_catalog_force_enabled_set(void)
{
    static NSSet<NSString *> *forceEnabled;
    static BOOL loaded;
    @synchronized (NSNull.null) {
        if (loaded) return forceEnabled;
        NSString *path = daemon_catalog_jetsam_properties_path();
        NSData *data = path ? [NSData dataWithContentsOfFile:path] : nil;
        id root = data ? [NSPropertyListSerialization propertyListWithData:data options:0 format:NULL error:nil] : nil;
        if ([root isKindOfClass:NSDictionary.class]) {
            forceEnabled = daemon_catalog_force_enabled_labels_in_root(root);
            loaded = YES;
            printf("[DAEMONS] %s: %lu force-enabled label(s) (DisableAllowed=false)\n",
                   path.lastPathComponent.UTF8String, (unsigned long)forceEnabled.count);
        } else if (!path) {
            forceEnabled = [NSSet set];
            loaded = YES;
            printf("[DAEMONS] no jetsam properties file; no force-enabled jobs\n");
        } else {
            // The file exists but could not be read. Do not cache that: a
            // later read (after sandbox access is available) may succeed.
            printf("[DAEMONS] jetsam properties %s unreadable; will retry\n", path.UTF8String);
            return [NSSet set];
        }
        return forceEnabled;
    }
}

NSArray<NSString *> *daemon_catalog_force_enabled_labels(void)
{
    return [daemon_catalog_force_enabled_set().allObjects
        sortedArrayUsingSelector:@selector(compare:)];
}

BOOL daemon_catalog_label_is_force_enabled(NSString *label)
{
    return [label isKindOfClass:NSString.class] &&
           [daemon_catalog_force_enabled_set() containsObject:label];
}

BOOL daemon_catalog_ota_disable_supported(void)
{
    for (CYDaemonGroup *g in daemon_catalog_groups()) {
        if (![g.identifier isEqualToString:@"ota"]) continue;
        for (NSString *label in g.labels) {
            if (daemon_catalog_label_is_force_enabled(label)) return NO;
        }
        return YES;
    }
    return NO;
}

NSArray<CYDaemonGroup *> *daemon_catalog_groups(void)
{
    static NSArray<CYDaemonGroup *> *groups;
    static dispatch_once_t once;
    dispatch_once(&once, ^{
        groups = @[
            group(@"ota", @"Software Updates", @"arrow.down.circle",
                  @"iOS stops checking for and downloading updates. Same switch as OTA Updates.", nil,
                  @[ @"com.apple.mobile.softwareupdated", @"com.apple.OTATaskingAgent",
                     @"com.apple.softwareupdateservicesd", @"com.apple.mobile.NRDUpdated" ]),
            group(@"usage", @"Usage Tracking", @"chart.bar",
                  @"Stops collecting app usage statistics.", nil,
                  @[ @"com.apple.UsageTrackingAgent" ]),
            group(@"screentime", @"Screen Time", @"hourglass",
                  @"Screen Time limits, Ask to Buy and Family Sharing requests stop working.", nil,
                  @[ @"com.apple.ScreenTimeAgent", @"com.apple.familycircled",
                     @"com.apple.familynotification", @"com.apple.asktod" ]),
            group(@"gamecenter", @"Game Center", @"gamecontroller",
                  @"Game Center sign-in, achievements and leaderboards stop working.", nil,
                  @[ @"com.apple.gamed" ]),
            group(@"tips", @"Tips", @"lightbulb",
                  @"No more Tips notifications.", nil,
                  @[ @"com.apple.tipsd" ]),
            group(@"followup", @"Setup Suggestions", @"exclamationmark.bubble",
                  @"Removes Settings suggestions such as “Finish setting up your iPhone”.", nil,
                  @[ @"com.apple.followupd" ]),
            group(@"wapi", @"Chinese WLAN (WAPI)", @"wifi",
                  @"WAPI networks, used mainly in China, can no longer be joined.", nil,
                  @[ @"com.apple.wifi.wapic" ]),
            group(@"vpn", @"IPsec VPN", @"lock.shield",
                  @"The built-in IPsec (IKEv1) VPN stops working. VPN apps are not affected.", nil,
                  @[ @"com.apple.racoon" ]),
            group(@"assistivetouch", @"AssistiveTouch", @"circle.circle",
                  @"The AssistiveTouch button stops working.", nil,
                  @[ @"com.apple.assistivetouchd" ]),
            group(@"hotspot", @"Personal Hotspot", @"personalhotspot",
                  @"Sharing your cellular connection stops working.", nil,
                  @[ @"com.apple.MobileInternetSharing" ]),
            group(@"watchface", @"Watch Face Sync", @"applewatch",
                  @"Apple Watch faces no longer sync from this iPhone.", nil,
                  @[ @"com.apple.nanotimekitcompaniond" ]),
            group(@"musiccloud", @"Music Cloud Library", @"music.note",
                  @"Apple Music / iTunes cloud library sync stops.", nil,
                  @[ @"com.apple.itunescloudd" ]),
            advanced(@"diagnostics", @"Diagnostics", @"stethoscope",
                  @"Hardware and performance diagnostics stop, including sysdiagnose.", nil,
                  @[ @"com.apple.diagnosticd", @"com.apple.diagnosticextensionsd",
                     @"com.apple.diagnosticservicesd", @"com.apple.diagnosticspushd",
                     @"com.apple.symptomsd-diag", @"com.apple.sysdiagnose",
                     @"com.apple.sysdiagnose_helper" ]),
            advanced(@"crashreports", @"Logs & Crash Reports", @"doc.text.magnifyingglass",
                  @"System logging and crash reports stop.",
                  @"Panic and crash logs are no longer saved, so a reboot from a failed run can't be diagnosed. Turn this back on before reporting a bug.",
                  @[ @"com.apple.ReportCrash", @"com.apple.ReportMemoryException", @"com.apple.OTACrashCopier",
                     @"com.apple.analyticsd", @"com.apple.wifianalyticsd", @"com.apple.aslmanager",
                     @"com.apple.coresymbolicationd", @"com.apple.crash_mover",
                     @"com.apple.crashreportcopymobile", @"com.apple.DumpBasebandCrash",
                     @"com.apple.DumpPanic", @"com.apple.logd", @"com.apple.logd_helper",
                     @"com.apple.logd_reporter", @"com.apple.hangreporter", @"com.apple.hangtracerd",
                     @"com.apple.spindump", @"com.apple.tailspind", @"com.apple.rtcreportingd",
                     @"com.apple.signpost.signpost_reporter",
                     @"com.apple.pluginkit.pkreporter", @"com.apple.ProxiedCrashCopier.ProxyingDevice", @"com.apple.ReportSystemMemory" ]),
            advanced(@"spotlight", @"Spotlight", @"magnifyingglass",
                  @"Searching from the Home Screen and in apps stops working.",
                  @"Spotlight search, app search and Siri Suggestions stop working.",
                  @[ @"com.apple.searchd", @"com.apple.corespotlightservice",
                     @"com.apple.spotlightknowledged", @"com.apple.spotlightknowledged.updater",
                     @"com.apple.spotlight.IndexAgent" ]),
            advanced(@"siri", @"Siri & Dictation", @"waveform",
                  @"Siri, Voice Control and dictation stop working.",
                  @"Siri, “Hey Siri”, Voice Control and keyboard dictation stop working.",
                  @[ @"com.apple.assistant_service", @"com.apple.assistantd", @"com.apple.voiced" ]),
            advanced(@"health", @"HealthKit", @"heart",
                  @"The Health app and apps that use health data stop getting updates.",
                  @"Health data stops being recorded and synced, including from Apple Watch.",
                  @[ @"com.apple.healthd" ]),
            advanced(@"wallet", @"Wallet", @"wallet.pass",
                  @"Wallet passes and Apple Pay stop working.",
                  @"Apple Pay, transit cards, car keys and all Wallet passes stop working.",
                  @[ @"com.apple.passd" ]),
            advanced(@"location", @"Location Services", @"location",
                  @"GPS and everything that needs your location stops working.",
                  @"Maps, Find My, Weather, location-based reminders and Cyanide's Location Services toggle stop working.",
                  @[ @"com.apple.locationd" ]),
            advanced(@"thermal", @"Thermal Monitor", @"thermometer.medium",
                  @"iOS stops lowering performance when the device gets warm.",
                  @"Without thermalmonitord iOS no longer throttles when hot. The device can get very warm under load; the hardware still shuts down at critical temperatures.",
                  @[ @"com.apple.thermalmonitord" ]),
        ];
    });
    return groups;
}

// These labels were in Cyanide's older catalog, but were removed after the
// iOS 17/18 launchd job audit. syslogd followed after the iOS 27 audit: Apple
// ships its job disabled there, so the switch did nothing. Keep this list explicit and finite: persisted
// entries for these labels can be recovered, while arbitrary plist keys never
// become an in-app write route.
static NSArray<NSString *> *daemon_catalog_legacy_labels(void)
{
    static NSArray<NSString *> *labels;
    static dispatch_once_t once;
    dispatch_once(&once, ^{
        labels = @[
            @"com.apple.atc.atwakeup",
            @"com.apple.wapic",
            @"com.apple.printd",
            @"com.apple.sysdiagnose.darwinos",
            @"com.apple.ReportCrash.Jetsam",
            @"com.apple.logd.admin",
            @"com.apple.logd.events",
            @"com.apple.logd.watchdog",
            @"com.apple.logd_reporter.report_statistics",
            @"com.apple.system.logger",
            @"com.apple.ProxiedCrashCopier",
            @"com.apple.syslogd",
        ];
    });
    return labels;
}

BOOL daemon_catalog_contains_label(NSString *label)
{
    static NSSet<NSString *> *all;
    static dispatch_once_t once;
    dispatch_once(&once, ^{
        NSMutableSet *s = [NSMutableSet set];
        for (CYDaemonGroup *g in daemon_catalog_groups()) [s addObjectsFromArray:g.labels];
        all = s;
    });
    return [label isKindOfClass:NSString.class] && [all containsObject:label];
}

BOOL daemon_catalog_is_legacy_label(NSString *label)
{
    static NSSet<NSString *> *legacy;
    static dispatch_once_t once;
    dispatch_once(&once, ^{ legacy = [NSSet setWithArray:daemon_catalog_legacy_labels()]; });
    return [label isKindOfClass:NSString.class] && [legacy containsObject:label];
}

BOOL daemon_catalog_change_is_allowed(NSString *label, BOOL disable)
{
    // A force-enabled job cannot be disabled through disabled.plist. Never
    // write an entry that launchd will ignore. Enabling stays allowed so an
    // entry saved by an older version can be cleaned up.
    if (disable && daemon_catalog_label_is_force_enabled(label)) return NO;
    if (daemon_catalog_contains_label(label)) return YES;
    // Legacy rows are recovery-only. In particular, do not let an arbitrary
    // persisted key or a fabricated UI request become a new disabled entry.
    return !disable && daemon_catalog_is_legacy_label(label);
}

CYDaemonGroup *daemon_catalog_legacy_recovery_group(NSDictionary *disabled)
{
    if (![disabled isKindOfClass:NSDictionary.class]) return nil;
    NSMutableArray<NSString *> *present = [NSMutableArray array];
    for (NSString *label in daemon_catalog_legacy_labels()) {
        id value = disabled[label];
        if ([value isKindOfClass:NSNumber.class] && [value boolValue]) [present addObject:label];
    }
    if (!present.count) return nil;
    return advanced(@"legacy-recovery", @"Legacy Disabled Services", @"arrow.uturn.backward.circle",
                    @"Older Cyanide versions could disable these labels. Their job presence is not checked on this OS; switch them on to remove the persisted entry.",
                    nil, present);
}

NSString *daemon_catalog_executable_guess(NSString *label)
{
    static NSDictionary<NSString *, NSString *> *known;
    static dispatch_once_t once;
    dispatch_once(&once, ^{
        known = @{
            @"com.apple.ProxiedCrashCopier.ProxyingDevice": @"ProxiedCrashCopier",
            @"com.apple.spotlightknowledged.updater": @"spotlightknowledged",
        };
    });
    return known[label] ?: [label componentsSeparatedByString:@"."].lastObject;
}
