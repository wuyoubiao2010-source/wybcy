//
//  AppDelegate.m
//  Cyanide
//
//  Created by seo on 3/24/26.
//

#import "AppDelegate.h"
#import "SceneDelegate.h"
#import "SettingsViewController.h"
#import "TaskRop/Exception.h"   // round 21: excport lifecycle gate
#import "DSKeepAlive.h"
#import "tweaks/darksword_layout.h"
#import "tweaks/daemon_catalog.h"
#import "LogTextView.h"
#import "utils/ProcessTelemetry.h"
#import "installer/PackageQueue.h"
#import <signal.h>
#import <sys/stat.h>
#import <sys/utsname.h>
#import <fcntl.h>
#import <time.h>
#import <unistd.h>

// Round 31: see AppDelegate.h. One self-contained line per call, appended
// with O_APPEND so it interleaves safely with LogTextView's FILE* writer.
// Deliberately shares NOTHING with the log machinery (no log_mutex, no
// live_log_file, no rotation): it must work from main() and from a process
// whose logging state is wedged.
void cyanide_launch_trace(const char *point)
{
    @autoreleasepool {
        NSURL *docs = [[[NSFileManager defaultManager]
                        URLsForDirectory:NSDocumentDirectory
                               inDomains:NSUserDomainMask] firstObject];
        if (!docs) return;
        const char *path = [docs URLByAppendingPathComponent:@"live.log"]
            .path.fileSystemRepresentation;
        if (!path) return;
        int bg = -1, term = -1;
        excport_gate_snapshot(&bg, &term);
        time_t t = time(NULL); struct tm tm; localtime_r(&t, &tm);
        char line[512];
        int n = snprintf(line, sizeof(line),
            "[LAUNCH] %02d:%02d:%02d trace: %s pid=%d gate(bg=%d,term=%d) (round54)\n",
            tm.tm_hour, tm.tm_min, tm.tm_sec,
            point ?: "?", (int)getpid(), bg, term);
        if (n <= 0) return;
        if (n > (int)sizeof(line)) n = (int)sizeof(line);
        int fd = open(path, O_WRONLY | O_APPEND | O_CREAT, 0644);
        if (fd < 0) return;
        (void)write(fd, line, (size_t)n);
        fsync(fd);
        close(fd);
    }
}

@interface AppDelegate ()

@end

static dispatch_source_t g_sigterm_source;

@implementation AppDelegate


- (BOOL)application:(UIApplication *)application didFinishLaunchingWithOptions:(NSDictionary *)launchOptions {
    cyanide_launch_trace("didFinishLaunching: entry");
    [self logBootIdentity];
    settings_register_defaults();
    darksword_layout_prepare_device_info();   // UIKit, so here on main
    log_set_verbose(YES);
    // The switch rows are built lazily with the Settings tab, so read this
    // once at launch: the log records whether this board's jetsam properties
    // force-enable jobs that disabled.plist cannot stop.
    NSArray<NSString *> *forceEnabled = daemon_catalog_force_enabled_labels();
    printf("[DAEMONS] force-enabled by iOS: %lu label(s)%s%s\n",
           (unsigned long)forceEnabled.count,
           forceEnabled.count ? ": " : "",
           forceEnabled.count ? [forceEnabled componentsJoinedByString:@", "].UTF8String : "");
    ds_keepalive_apply_enabled([[NSUserDefaults standardUserDefaults] boolForKey:kSettingsKeepAlive]);
    [self installTerminationHandlers];
    [self installBarAppearances];
    if ([[NSUserDefaults standardUserDefaults] boolForKey:@"ProcessTelemetrySelfTest"]) {
        dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(2 * NSEC_PER_SEC)),
                       dispatch_get_main_queue(), ^{
            log_user("[PROCVIEW] telemetry self-test: starting userspace capture\n");
            [CyanideProcessTelemetry captureSnapshotWithCompletion:^(
                CyanideProcessTrace *trace, NSError *error) {
                if (!trace) {
                    log_user("[PROCVIEW] telemetry self-test: capture FAILED: %s\n",
                             error.localizedDescription.UTF8String ?: "unknown");
                    return;
                }
                log_user("[PROCVIEW] telemetry self-test: capture PASS processes=%lu\n",
                         (unsigned long)trace.processes.count);
                NSUInteger shown = MIN(trace.processes.count, (NSUInteger)5);
                for (NSUInteger i = 0; i < shown; ++i) {
                    CyanideProcessInfo *process = trace.processes[i];
                    log_user("[PROCVIEW] telemetry self-test: pid=%d name=%s threads=%lu footprint=%llu\n",
                             process.pid, process.displayName.UTF8String ?: "?",
                             (unsigned long)process.threadCount,
                             (unsigned long long)process.footprintBytes);
                }
                [CyanideProcessTelemetry sampleLiveMetricsForPID:getpid()
                    completion:^(NSArray<CyanideProcessMetricSection *> *sections,
                                 NSError *metricError) {
                    if (!sections.count) {
                        log_user("[PROCVIEW] telemetry self-test: live metrics FAILED: %s\n",
                                 metricError.localizedDescription.UTF8String ?: "unknown");
                        return;
                    }
                    NSUInteger samples = 0;
                    for (CyanideProcessMetricSection *section in sections) {
                        samples += section.samples.count;
                    }
                    log_user("[PROCVIEW] telemetry self-test: live metrics PASS sections=%lu samples=%lu\n",
                             (unsigned long)sections.count, (unsigned long)samples);
                }];
            }];
        });
    }
    if ([[NSUserDefaults standardUserDefaults] boolForKey:@"TerminusAutoConfirmQueue"]) {
        dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(2 * NSEC_PER_SEC)),
                       dispatch_get_main_queue(), ^{
            PackageQueue *queue = [PackageQueue sharedQueue];
            printf("[INSTALLER] TerminusAutoConfirmQueue pending=%ld installs=%lu uninstalls=%lu\n",
                   (long)queue.pendingCount,
                   (unsigned long)queue.queuedInstalls.count,
                   (unsigned long)queue.queuedUninstalls.count);
            for (Package *package in queue.queuedInstalls) {
                printf("[INSTALLER] TerminusAutoConfirmQueue queued name=%s kind=%ld key=%s\n",
                       package.name.UTF8String, (long)package.kind,
                       package.enabledKey.UTF8String ?: "(none)");
            }
            BOOL started = [queue commit];
            printf("[INSTALLER] TerminusAutoConfirmQueue commit started=%d\n",
                   started);
        });
    }
    if ([[NSUserDefaults standardUserDefaults] boolForKey:@"TerminusAutoRunTweaks"]) {
        dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(2 * NSEC_PER_SEC)),
                       dispatch_get_main_queue(), ^{
            printf("[SETTINGS] TerminusAutoRunTweaks starting settings_run_actions\n");
            settings_run_actions();
        });
    }
    if ([[NSUserDefaults standardUserDefaults] boolForKey:@"TerminusForceStaticTweaks"]) {
        dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(2 * NSEC_PER_SEC)),
                       dispatch_get_main_queue(), ^{
            NSArray<NSString *> *keys = @[
                kSettingsSBCEnabled, kSettingsLayoutExtrasEnabled,
                kSettingsDSDisableAppLibrary, kSettingsDSDisableIconFlyIn,
                kSettingsDSZeroWakeAnimation,
                kSettingsDSZeroBacklightFade, kSettingsDSDoubleTapToLock,
                kSettingsDSDragCoefficientEnabled, kSettingsLockedPreviewsEnabled,
            ];
            NSUserDefaults *defaults = [NSUserDefaults standardUserDefaults];
            for (NSString *key in keys) [defaults setBool:YES forKey:key];
            [defaults synchronize];
            printf("[SETTINGS] TerminusForceStaticTweaks enabled %lu keys\n",
                   (unsigned long)keys.count);
            settings_run_actions();
        });
    }
    cyanide_launch_trace("didFinishLaunching: exit");
    return YES;
}

- (void)logBootIdentity {
    NSBundle *b = [NSBundle mainBundle];
    NSDictionary *info = b.infoDictionary;
    NSString *shortVer = info[@"CFBundleShortVersionString"] ?: @"?";
    NSString *build    = info[@"CFBundleVersion"] ?: @"?";

    struct utsname u = {0};
    const char *machine = "device";
    if (uname(&u) == 0 && u.machine[0])
        machine = u.machine;
    NSString *ios = UIDevice.currentDevice.systemVersion ?: @"?";

    fprintf(stdout,
        "\n"
        "     ╭───────────╮\n"
        "     │ ▄▄▄▄▄▄▄▄▄ │\n"
        "     ├───────────┤\n"
        "     │ ░░░░░░░░░ │   C Y A N I D E\n"
        "     │ ░░░ C ░░░ │   %s (%s)\n"
        "     │ ░░░░░░░░░ │   %s • iOS %s\n"
        "     │ ░░░░░░░░░ │\n"
        "     ╰───────────╯\n"
        "\n",
        shortVer.UTF8String, build.UTF8String,
        machine, ios.UTF8String);

    // Build stamp: every live log must self-identify the exact binary that
    // wrote it (a stale install once produced a "new build" panic report from
    // the previous binary). log_user bypasses the verbose gate — verbose is
    // only enabled after this — and mirrors straight into live.log.
    log_user("[BUILD] Cyanide %s (%s) built %s (round54)\n",
             shortVer.UTF8String, build.UTF8String, cyanide_build_stamp());
}

- (void)installTerminationHandlers {
    static dispatch_once_t onceToken;
    dispatch_once(&onceToken, ^{
        [[NSNotificationCenter defaultCenter] addObserver:self
                                                 selector:@selector(applicationWillTerminateNotification:)
                                                     name:UIApplicationWillTerminateNotification
                                                   object:nil];

        signal(SIGTERM, SIG_IGN);
        g_sigterm_source = dispatch_source_create(DISPATCH_SOURCE_TYPE_SIGNAL,
                                                  SIGTERM,
                                                  0,
                                                  dispatch_get_main_queue());
        dispatch_source_set_event_handler(g_sigterm_source, ^{
            log_user("[CLEANUP] SIGTERM received; starting best-effort termination cleanup.\n");
            dispatch_async(dispatch_get_global_queue(QOS_CLASS_USER_INITIATED, 0), ^{
                settings_best_effort_termination_cleanup("SIGTERM");
                _Exit(0);
            });
        });
        dispatch_resume(g_sigterm_source);
    });
}

- (void)applicationWillTerminateNotification:(NSNotification *)note {
    settings_best_effort_termination_cleanup("UIApplicationWillTerminateNotification");
}

- (void)installBarAppearances {
    // One look for ALL appearance states, so the bar never crossfades between
    // transparent and blurred when content scrolls past the edge.
    UINavigationBarAppearance *nav = [[UINavigationBarAppearance alloc] init];
    [nav configureWithDefaultBackground];
    // On iOS 26 and later, CYNavigationController gives the content a soft edge instead.
    if (@available(iOS 26.0, *)) [nav configureWithTransparentBackground];
    UINavigationBar.appearance.standardAppearance = nav;
    UINavigationBar.appearance.scrollEdgeAppearance = nav;
    UINavigationBar.appearance.compactAppearance = nav;
    UINavigationBar.appearance.compactScrollEdgeAppearance = nav;

    UITabBarAppearance *tab = [[UITabBarAppearance alloc] init];
    [tab configureWithDefaultBackground];
    UITabBar.appearance.standardAppearance = tab;
    UITabBar.appearance.scrollEdgeAppearance = tab;
}


#pragma mark - UISceneSession lifecycle


- (UISceneConfiguration *)application:(UIApplication *)application configurationForConnectingSceneSession:(UISceneSession *)connectingSceneSession options:(UISceneConnectionOptions *)options {
    // Called when a new scene session is being created.
    // Use this method to select a configuration to create the new scene with.
    return [[UISceneConfiguration alloc] initWithName:@"Default Configuration" sessionRole:connectingSceneSession.role];
}


- (void)application:(UIApplication *)application didDiscardSceneSessions:(NSSet<UISceneSession *> *)sceneSessions {
    // Called when the user discards a scene session.
    // If any sessions were discarded while the application was not running, this will be called shortly after application:didFinishLaunchingWithOptions.
    // Use this method to release any resources that were specific to the discarded scenes, as they will not return.
    for (UISceneSession *session in sceneSessions)
        scene_forget_switcher_card(session.persistentIdentifier ?: @"", "scene session discarded");
}

- (void)applicationWillTerminate:(UIApplication *)application {
    cyanide_launch_trace("applicationWillTerminate: entry");
    // Called when the user swipes away a running Cyanide, or Cyanide removes
    // its own card -- the card is gone either way. First, so it lands even if
    // the cleanup below hangs.
    scene_forget_switcher_card(nil, "app terminated");
    settings_best_effort_termination_cleanup("applicationWillTerminate");
    // Round 31: if this line is missing from the log while the entry line is
    // present, the cleanup hung AFTER its own last log line — the wedge that
    // leaves the process un-reaped and every relaunch foregrounding a corpse.
    cyanide_launch_trace("applicationWillTerminate: exit");
}

- (void)applicationWillResignActive:(UIApplication *)application {
    cyanide_launch_trace("applicationWillResignActive");
    settings_application_will_resign_active();
    // Round 30: non-UIScene pair of sceneWillResignActive: — close the
    // exception-port gate at the START of resignation so in-flight traps clear
    // before runningboardd policy-sets this task (184716). Re-opened by
    // didBecomeActive / willEnterForeground.
    excport_gate_set_backgrounded(true);
}

- (void)applicationDidEnterBackground:(UIApplication *)application {
    cyanide_launch_trace("applicationDidEnterBackground: entry");
    // Round 21: refuse new own-process exception-port traps immediately
    // (non-UIScene path; the scene path sets the same gate in
    // settings_application_did_enter_background).
    excport_gate_set_backgrounded(true);
    // iOS frequently kills a backgrounded app without ever calling
    // applicationWillTerminate, so secure the KRW primitive here too. Detach the
    // sockets to launchd's anchored fileports so the primitive survives device
    // sleep (a live session held by a suspended app dies across sleep); this
    // also parks the filter. Falls back to a plain filter park when detach isn't
    // available. Terminus retains ownership of its carrier across foregrounding.
    settings_detach_krw_for_background();
}

@end
