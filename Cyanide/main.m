//
//  main.m
//  Cyanide
//
//  Created by seo on 3/24/26.
//

#import <UIKit/UIKit.h>
#import "AppDelegate.h"
#import "SceneDelegate.h"
#import "Localization/CyanideLanguage.h"
#import "SettingsViewController.h"
#import "utils/legacy_release.h"
#import "installer/CYNotice.h"
#import "kexploit/terminus_backend.h"
#import "kexploit/os_version_gate.h"
#import "kexploit/terminus_prober.h"

#pragma mark - Unsupported device / iOS version

// On an unsupported iOS version or device nothing of Cyanide runs: not the
// app delegate (exploit auto-run, kernel setup), not the settings screen.
// Only this screen, with the reason. The app is built for iOS 17 and up so
// people on the versions Cyanide 1.x covers get here and are sent to it. The
// download source still lists iOS 27.0 (scripts/release.sh).

@interface CYUnsupportedViewController : UIViewController
@end

@implementation CYUnsupportedViewController

- (void)viewDidLoad
{
    [super viewDidLoad];
    self.view.backgroundColor = UIColor.systemGroupedBackgroundColor;

    // An untested profile exists: Experimental can be turned on right here.
    // Settings, where its switch lives, can't be reached from this screen.
    const BOOL experimental = terminus_backend_experimental_available();

    UILabel *title = [UILabel new];
    // Older iOS that the separate Cyanide 1.x covers: send people there.
    const BOOL legacy = !experimental && settings_legacy_release_supported();
    title.text = experimental ? @"Not Tested Yet"
        : legacy ? @"You Need Cyanide 1.x" : @"Not Supported";
    title.font = [UIFont preferredFontForTextStyle:UIFontTextStyleTitle2];
    title.adjustsFontForContentSizeCategory = YES;

    // People send screenshots of this screen: show which version refused.
    NSDictionary *info = NSBundle.mainBundle.infoDictionary;
    UILabel *appVersion = [UILabel new];
    appVersion.text = [NSString stringWithFormat:CyanideLocalized(@"Cyanide %@ (%@)"),
                       info[@"CFBundleShortVersionString"] ?: @"?",
                       info[@"CFBundleVersion"] ?: @"?"];
    appVersion.font = [UIFont preferredFontForTextStyle:UIFontTextStyleFootnote];
    appVersion.adjustsFontForContentSizeCategory = YES;
    appVersion.textColor = UIColor.secondaryLabelColor;

    NSString *outcome = settings_unsupported_may_change()
        ? @"\n\nCyanide can't run on this device yet."
        : @"\n\nCyanide can't run here. Please uninstall it.";
    if (legacy) outcome = @"\n\nInstalling it replaces this app.";   // same bundle identifier
    CYNoticeView *message = [[CYNoticeView alloc] initWithText:
        [CyanideLocalized(settings_unsupported_message()) stringByAppendingString:
            experimental ? @"" : CyanideLocalized(outcome)]];
    message.backgroundColor = UIColor.secondarySystemGroupedBackgroundColor;
    message.layer.cornerCurve = kCACornerCurveContinuous;
    message.layer.cornerRadius = 20;

    NSMutableArray<UIView *> *views = [@[ title, appVersion, message ] mutableCopy];
    if (experimental) {
        UIButton *enable = [UIButton buttonWithType:UIButtonTypeSystem];
        UIButtonConfiguration *cfg = [UIButtonConfiguration filledButtonConfiguration];
        cfg.title = @"Enable Experimental Mode";
        enable.configuration = cfg;
        [enable addTarget:self action:@selector(enableExperimental:)
         forControlEvents:UIControlEventTouchUpInside];
        [views addObject:enable];
    }
    if (legacy) {
        UIButton *get = [UIButton buttonWithType:UIButtonTypeSystem];
        UIButtonConfiguration *cfg = [UIButtonConfiguration filledButtonConfiguration];
        cfg.title = @"Get Cyanide 1.x";
        get.configuration = cfg;
        [get addTarget:self action:@selector(openLegacyRelease:)
      forControlEvents:UIControlEventTouchUpInside];
        [views addObject:get];
    }
    if (settings_unsupported_may_change()) {
        // iOS 27: support is added per device/build. Let the owner hand a
        // contributor exactly what is needed to fetch the right kernelcache
        // (model, build, kernel version). Reads sysctls only; no kernel access.
        UIButton *share = [UIButton buttonWithType:UIButtonTypeSystem];
        UIButtonConfiguration *cfg = [UIButtonConfiguration tintedButtonConfiguration];
        cfg.title = CyanideLocalized(@"Share Device Info");
        cfg.image = [UIImage systemImageNamed:@"square.and.arrow.up"];
        cfg.imagePadding = 6;
        share.configuration = cfg;
        [share addTarget:self action:@selector(shareDeviceInfo:)
        forControlEvents:UIControlEventTouchUpInside];

        UILabel *hint = [UILabel new];
        hint.text = @"Attach it to a \"Device profile request\" issue on "
                     "GitHub so offsets for this device can be prepared.";
        hint.font = [UIFont preferredFontForTextStyle:UIFontTextStyleFootnote];
        hint.adjustsFontForContentSizeCategory = YES;
        hint.textColor = UIColor.tertiaryLabelColor;
        hint.textAlignment = NSTextAlignmentCenter;
        hint.numberOfLines = 0;
        [views addObject:share];
        // The hint asks for a profile; with Experimental there already is one.
        if (!experimental) [views addObject:hint];
    }

    UIStackView *stack = [[UIStackView alloc] initWithArrangedSubviews:views];
    stack.axis = UILayoutConstraintAxisVertical;
    stack.alignment = UIStackViewAlignmentCenter;
    stack.spacing = 12;
    stack.translatesAutoresizingMaskIntoConstraints = NO;

    // Centred, and scrolls when large text makes it taller than the screen, so
    // the buttons stay reachable.
    UIScrollView *scroll = [UIScrollView new];
    scroll.alwaysBounceVertical = NO;
    scroll.translatesAutoresizingMaskIntoConstraints = NO;
    [self.view addSubview:scroll];
    UIView *content = [UIView new];
    content.translatesAutoresizingMaskIntoConstraints = NO;
    [scroll addSubview:content];
    [content addSubview:stack];
    UILayoutGuide *safe = self.view.safeAreaLayoutGuide;
    [message.widthAnchor constraintEqualToAnchor:stack.widthAnchor].active = YES;
    UILayoutGuide *g = self.view.readableContentGuide;
    [NSLayoutConstraint activateConstraints:@[
        [scroll.topAnchor constraintEqualToAnchor:safe.topAnchor],
        [scroll.bottomAnchor constraintEqualToAnchor:safe.bottomAnchor],
        [scroll.leadingAnchor constraintEqualToAnchor:self.view.leadingAnchor],
        [scroll.trailingAnchor constraintEqualToAnchor:self.view.trailingAnchor],
        [content.topAnchor constraintEqualToAnchor:scroll.contentLayoutGuide.topAnchor],
        [content.bottomAnchor constraintEqualToAnchor:scroll.contentLayoutGuide.bottomAnchor],
        [content.leadingAnchor constraintEqualToAnchor:scroll.contentLayoutGuide.leadingAnchor],
        [content.trailingAnchor constraintEqualToAnchor:scroll.contentLayoutGuide.trailingAnchor],
        [content.widthAnchor constraintEqualToAnchor:scroll.frameLayoutGuide.widthAnchor],
        [content.heightAnchor constraintGreaterThanOrEqualToAnchor:scroll.frameLayoutGuide.heightAnchor],
        [stack.leadingAnchor constraintEqualToAnchor:g.leadingAnchor],
        [stack.trailingAnchor constraintEqualToAnchor:g.trailingAnchor],
        [stack.centerYAnchor constraintEqualToAnchor:content.centerYAnchor],
        [stack.topAnchor constraintGreaterThanOrEqualToAnchor:content.topAnchor constant:16],
        [stack.bottomAnchor constraintLessThanOrEqualToAnchor:content.bottomAnchor constant:-16],
    ]];
}

// main() picks the app delegate once per launch, so the choice needs a new
// launch. Nothing of Cyanide has run here (no kernel access), so closing the
// app is safe.
- (void)enableExperimental:(UIButton *)sender
{
    UIAlertController *ac = [UIAlertController alertControllerWithTitle:@"Enable Experimental mode?"
        message:@"Cyanide hasn't been tested on this device and iOS build. A run may fail or restart it.\n\n"
                 "Cyanide closes now. Open it again to start. You can turn Experimental off in "
                 "Settings, System Info."
        preferredStyle:UIAlertControllerStyleAlert];
    [ac addAction:[UIAlertAction actionWithTitle:@"Cancel" style:UIAlertActionStyleCancel handler:nil]];
    [ac addAction:[UIAlertAction actionWithTitle:@"Enable and Close" style:UIAlertActionStyleDefault
                                         handler:^(UIAlertAction *a) {
        terminus_backend_set_experimental_enabled(true);
        [NSUserDefaults.standardUserDefaults synchronize];   // the process ends next
        exit(0);
    }]];
    [self presentViewController:ac animated:YES completion:nil];
}

- (void)openLegacyRelease:(UIButton *)sender
{
    [UIApplication.sharedApplication openURL:[NSURL URLWithString:@CYANIDE_LEGACY_RELEASE_URL]
                                     options:@{} completionHandler:nil];
}

- (void)shareDeviceInfo:(UIButton *)sender
{
    NSString *info = TerminusProberGenerateDeviceInfo();
    UIActivityViewController *sheet =
        [[UIActivityViewController alloc] initWithActivityItems:@[ info ]
                                          applicationActivities:nil];
    sheet.popoverPresentationController.sourceView = sender;
    sheet.popoverPresentationController.sourceRect = sender.bounds;
    [self presentViewController:sheet animated:YES completion:nil];
}

@end

@interface CYUnsupportedSceneDelegate : UIResponder <UIWindowSceneDelegate>
@property (nonatomic, strong) UIWindow *window;
@end

@implementation CYUnsupportedSceneDelegate

- (void)scene:(UIScene *)scene willConnectToSession:(UISceneSession *)session options:(UISceneConnectionOptions *)options
{
    if (![scene isKindOfClass:UIWindowScene.class]) return;
    // iOS remembers this delegate with the scene, so it is used again on the
    // next launch even when Cyanide is supported by then (Experimental turned
    // on, or an update that added the device). Hand over to the real one.
    if (settings_device_supported()) {
        SceneDelegate *real = [SceneDelegate new];
        real.window = [[UIWindow alloc] initWithWindowScene:(UIWindowScene *)scene];
        real.window.rootViewController =
            [[UIStoryboard storyboardWithName:@"Main" bundle:nil] instantiateInitialViewController];
        scene.delegate = real;
        [real scene:scene willConnectToSession:session options:options];
        [real.window makeKeyAndVisible];
        return;
    }
    self.window = [[UIWindow alloc] initWithWindowScene:(UIWindowScene *)scene];
    self.window.rootViewController = [CYUnsupportedViewController new];
    [self.window makeKeyAndVisible];
}

@end

@interface CYUnsupportedAppDelegate : UIResponder <UIApplicationDelegate>
@end

@implementation CYUnsupportedAppDelegate

// Replaces the Info.plist scene configuration (Cyanide's SceneDelegate).
- (UISceneConfiguration *)application:(UIApplication *)application
configurationForConnectingSceneSession:(UISceneSession *)session
                              options:(UISceneConnectionOptions *)options
{
    UISceneConfiguration *config = [[UISceneConfiguration alloc] initWithName:nil sessionRole:session.role];
    config.delegateClass = CYUnsupportedSceneDelegate.class;
    return config;
}

@end

int main(int argc, char * argv[]) {
    // Persistent Terminus helper process: the same binary, no UIKit, owns the
    // ANE/KRW and serves the narrow backend interface to the app process.
    if (terminus_backend_helper_process_requested(argc, argv)) {
        if (!CyanideOSAllowed()) return 1;
        int helperStatus = 0;
        @autoreleasepool {
            helperStatus = terminus_backend_helper_process_main(argc, argv);
        }
        return helperStatus;
    }
    @autoreleasepool {
        CyanideLanguageInstall();
    }
    // Round 31: FIRST executable statement — before UIApplicationMain, before
    // any app code. If the black-screen-with-no-headers failure reproduces,
    // this line existing (with a NEW pid) proves a fresh process spawned and
    // the wedge is later; its absence proves SpringBoard never spawned one.
    cyanide_launch_trace("main: entry");
    NSString * appDelegateClassName;
    @autoreleasepool {
        // Setup code that might create autoreleased objects goes here.
        appDelegateClassName = settings_device_supported()
            ? NSStringFromClass([AppDelegate class])
            : NSStringFromClass([CYUnsupportedAppDelegate class]);
    }
    return UIApplicationMain(argc, argv, nil, appDelegateClassName);
}
