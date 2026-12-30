//
//  HomeViewController.m
//  Cyanide
//

#import "HomeViewController.h"
#import "CYIconBadge.h"
#import "../Localization/CyanideLanguage.h"
#import "SourcesViewController.h"
#import "WhatsNewViewController.h"
#import "../SceneDelegate.h"
#import "../SettingsViewController.h"
#import "../ios27_availability.h"
#import "../utils/file_access.h"
#import "../tweaks/RepoTweaks.h"
#import "../tweaks/remote_objc.h"
#import "../LogTextView.h"
#import <sys/sysctl.h>

static NSString *home_sysctl_string(const char *name)
{
    char value[128] = {0};
    size_t size = sizeof(value) - 1;
    if (sysctlbyname(name, value, &size, NULL, 0) != 0 || !value[0]) return nil;
    return [NSString stringWithUTF8String:value];
}

static NSString * const kGitHubIssuesURL = @"https://github.com/kolbicz/Cyanide-terminus/issues";
static NSString * const kGitHubRepoURL   = @"https://github.com/kolbicz/Cyanide-terminus";

NSString * const kHomeShowsGetStarted = @"HomeShowsGetStarted";

// NO: the Tools card also points to Packages. Each tool's own button follows
// ios27_unavailable_tool.
static const BOOL kHomeToolsAvailable = NO;

// Its own layer is the gradient, so it always fills the card.
@interface HomeHeroView : UIView
@end
@implementation HomeHeroView
+ (Class)layerClass { return CAGradientLayer.class; }
@end

@interface HomeViewController ()
@property (nonatomic, strong) UIScrollView *scrollView;
@property (nonatomic, strong) UIStackView *stack;
@property (nonatomic, weak) UIStackView *quickRow;
@property (nonatomic) BOOL showsGetStarted;
@property (nonatomic, weak) UIView *getStartedCard;
@property (nonatomic) CGFloat quickTitleWidth;   // widest title in quickRow
@end

@implementation HomeViewController

- (void)viewDidLoad
{
    [super viewDidLoad];
    self.title = @"Home";
    self.view.backgroundColor = UIColor.systemGroupedBackgroundColor;
    CYUseTabTitle(self);
    self.navigationItem.title = @"Cyanide";

    self.scrollView = [[UIScrollView alloc] init];
    self.scrollView.translatesAutoresizingMaskIntoConstraints = NO;
    self.scrollView.alwaysBounceVertical = YES;
    [self.view addSubview:self.scrollView];

    self.stack = [[UIStackView alloc] init];
    self.stack.translatesAutoresizingMaskIntoConstraints = NO;
    self.stack.axis = UILayoutConstraintAxisVertical;
    self.stack.spacing = 24.0;
    self.stack.alignment = UIStackViewAlignmentFill;
    [self.scrollView addSubview:self.stack];

    [NSLayoutConstraint activateConstraints:@[
        [self.scrollView.topAnchor      constraintEqualToAnchor:self.view.topAnchor],
        [self.scrollView.leadingAnchor  constraintEqualToAnchor:self.view.leadingAnchor],
        [self.scrollView.trailingAnchor constraintEqualToAnchor:self.view.trailingAnchor],
        [self.scrollView.bottomAnchor   constraintEqualToAnchor:self.view.bottomAnchor],
        [self.stack.topAnchor      constraintEqualToAnchor:self.scrollView.contentLayoutGuide.topAnchor constant:4.0],
        // The margins of the lists on the other tabs.
        [self.stack.leadingAnchor  constraintEqualToAnchor:self.view.layoutMarginsGuide.leadingAnchor],
        [self.stack.trailingAnchor constraintEqualToAnchor:self.view.layoutMarginsGuide.trailingAnchor],
        [self.stack.bottomAnchor   constraintEqualToAnchor:self.scrollView.contentLayoutGuide.bottomAnchor constant:-32.0],
        [self.scrollView.contentLayoutGuide.widthAnchor constraintEqualToAnchor:self.scrollView.frameLayoutGuide.widthAnchor],
    ]];

    [self buildContent];

    [[NSNotificationCenter defaultCenter] addObserver:self
                                             selector:@selector(repoSourcesEnabledDidChange:)
                                                 name:RepoSourcesEnabledDidChangeNotification
                                               object:nil];
}

- (void)dealloc { [[NSNotificationCenter defaultCenter] removeObserver:self]; }

- (void)buildContent
{
    for (UIView *v in self.stack.arrangedSubviews) [v removeFromSuperview];
    [self.stack addArrangedSubview:[self buildHero]];
    [self.stack addArrangedSubview:[self buildQuickActions]];
    self.showsGetStarted = [NSUserDefaults.standardUserDefaults boolForKey:kHomeShowsGetStarted];
    // Only what can be used: without QuickLoader and sources there's no card.
    BOOL anythingToStart = !ios27_unavailable_key(kSettingsQuickLoaderEnabled) || repotweaks_sources_enabled();
    if (self.showsGetStarted && anythingToStart) {
        UIView *card = [self buildGetStarted];
        [self.stack addArrangedSubview:card];
        self.getStartedCard = card;
    }
    [self.stack addArrangedSubview:[self buildTools]];
    [self.stack addArrangedSubview:[self buildCommunity]];
}

// The Sources card and "Add a Source" follow the Repo sources switch.
- (void)repoSourcesEnabledDidChange:(NSNotification *)note
{
    if (!self.isViewLoaded) return;
    [self buildContent];
}

- (void)viewWillAppear:(BOOL)animated
{
    [super viewWillAppear:animated];
    // Switched in Settings meanwhile.
    if (self.showsGetStarted != [NSUserDefaults.standardUserDefaults boolForKey:kHomeShowsGetStarted]) [self buildContent];
    // Force the pending layout so the cards already have their final bounds
    // when this appearance's first frame is composited.
    [self.view layoutIfNeeded];
}

- (void)viewDidAppear:(BOOL)animated
{
    [super viewDidAppear:animated];
    // Not over what a shortcut opened Cyanide for.
    if (SceneDelegate.cy_hasRequest) return;
    if (![self showWhatsNewIfNeeded]) [self makeOffers];
}

// The first time this version is opened. The offers follow when it is closed.
- (BOOL)showWhatsNewIfNeeded
{
    UIViewController *host = self.tabBarController ?: self;
    if (host.presentedViewController || settings_run_in_flight()) return NO;
    WhatsNewViewController *whatsNew = [WhatsNewViewController unseenWhatsNew];
    if (!whatsNew) return NO;
    __weak typeof(self) weakSelf = self;
    whatsNew.onClose = ^{ [weakSelf makeOffers]; };
    [host presentViewController:whatsNew animated:YES completion:nil];
    return YES;
}

- (void)makeOffers
{
    if ([self showBetaNoticeIfNeeded]) return;
    [self offerFastestApplySpeedIfNeeded];
}

// Once per iOS build: what works on an iOS 27 beta.
- (BOOL)showBetaNoticeIfNeeded
{
    static NSString * const kShownKey = @"IOSBetaNoticeShownFor";
    NSString *notice = settings_ios_beta_notice();
    if (!notice || self.presentedViewController) return NO;
    NSUserDefaults *d = [NSUserDefaults standardUserDefaults];
    NSString *version = NSProcessInfo.processInfo.operatingSystemVersionString;
    if ([[d stringForKey:kShownKey] isEqualToString:version]) return NO;
    [d setObject:version forKey:kShownKey];
    UIAlertController *ac = [UIAlertController alertControllerWithTitle:@"iOS Beta"
                                                                message:notice
                                                         preferredStyle:UIAlertControllerStyleAlert];
    [ac addAction:[UIAlertAction actionWithTitle:@"OK" style:UIAlertActionStyleDefault handler:nil]];
    [self presentViewController:ac animated:YES completion:nil];
    return YES;
}

// One-time migration: "Fastest" is now the default apply speed, but an existing
// user's saved choice is left untouched on update. If they are not already on
// Fastest, offer to switch — once. The "asked" flag is set before presenting so
// declining (or dismissing) never re-prompts, and users already on Fastest are
// never asked.
- (BOOL)offerFastestApplySpeedIfNeeded
{
    static NSString * const kAskedKey = @"SettleFastestMigrationAsked";
    NSUserDefaults *d = [NSUserDefaults standardUserDefaults];
    if ([d boolForKey:kAskedKey]) return NO;
    if ([d integerForKey:kSettingsRemoteSettleMode] == 2) return NO; // already Fastest

    [d setBool:YES forKey:kAskedKey];

    UIAlertController *ac = [UIAlertController
        alertControllerWithTitle:@"Faster tweak apply"
                         message:@"Cyanide now defaults to the Fastest apply speed, which cuts the wait between remote calls. Switch to Fastest? You can change this any time in Settings → Launch Options."
                  preferredStyle:UIAlertControllerStyleAlert];
    __weak typeof(self) weakSelf = self;
    [ac addAction:[UIAlertAction actionWithTitle:@"Not Now"
                                           style:UIAlertActionStyleCancel
                                         handler:^(UIAlertAction *_) {

    }]];
    [ac addAction:[UIAlertAction actionWithTitle:@"Switch to Fastest"
                                           style:UIAlertActionStyleDefault
                                         handler:^(UIAlertAction *_) {
        [d setInteger:2 forKey:kSettingsRemoteSettleMode];
        r_settle_set_mode(2);

    }]];
    [self presentViewController:ac animated:YES completion:nil];
    return YES;
}

#pragma mark - Hero

- (UIView *)buildHero
{
    UIView *hero = [[HomeHeroView alloc] init];
    hero.layer.cornerRadius = 20.0;
    hero.layer.cornerCurve = kCACornerCurveContinuous;
    hero.clipsToBounds = YES;

    CAGradientLayer *grad = (CAGradientLayer *)hero.layer;
    grad.colors = @[
        (id)[UIColor colorWithRed:0.0 green:0.72 blue:0.84 alpha:1.0].CGColor,
        (id)[UIColor colorWithRed:0.0 green:0.50 blue:0.90 alpha:1.0].CGColor,
    ];
    grad.startPoint = CGPointMake(0.0, 0.0);
    grad.endPoint = CGPointMake(1.0, 1.0);

    UIImageView *icon = [[UIImageView alloc] init];
    icon.translatesAutoresizingMaskIntoConstraints = NO;
    UIImage *appIcon = [UIImage imageNamed:@"AppIcon60x60"];
    if (!appIcon) {
        NSString *f = [[[NSBundle mainBundle] infoDictionary][@"CFBundleIcons"][@"CFBundlePrimaryIcon"][@"CFBundleIconFiles"] lastObject];
        appIcon = f ? [UIImage imageNamed:f] : nil;
    }
    icon.image = appIcon;
    icon.layer.cornerRadius = 14.0;
    icon.layer.cornerCurve = kCACornerCurveContinuous;
    icon.clipsToBounds = YES;
    icon.contentMode = UIViewContentModeScaleAspectFit;
    icon.layer.borderWidth = 1.5;
    icon.layer.borderColor = [UIColor colorWithWhite:1.0 alpha:0.25].CGColor;
    [hero addSubview:icon];

    NSString *ver = [[NSBundle mainBundle] objectForInfoDictionaryKey:@"CFBundleShortVersionString"] ?: @"";

    UILabel *tagline = [[UILabel alloc] init];
    tagline.translatesAutoresizingMaskIntoConstraints = NO;
    tagline.text = @"SpringBoard tweaks for stock iOS";
    tagline.font = [UIFont systemFontOfSize:17.0 weight:UIFontWeightBold];
    tagline.textColor = UIColor.whiteColor;
    tagline.textAlignment = NSTextAlignmentCenter;
    tagline.numberOfLines = 0;   // longer in other languages
    [hero addSubview:tagline];

    UILabel *sub = [[UILabel alloc] init];
    sub.translatesAutoresizingMaskIntoConstraints = NO;
    sub.text = [NSString stringWithFormat:@"No jailbreak required · v%@", ver];
    sub.font = [UIFont systemFontOfSize:13.0 weight:UIFontWeightMedium];
    sub.textColor = [UIColor colorWithWhite:1.0 alpha:0.65];
    sub.textAlignment = NSTextAlignmentCenter;
    sub.numberOfLines = 0;
    [hero addSubview:sub];

    UIDevice *device = UIDevice.currentDevice;
    NSString *model = home_sysctl_string("hw.machine") ?: device.model;
    NSString *os = device.userInterfaceIdiom == UIUserInterfaceIdiomPad ? @"iPadOS" : @"iOS";
    NSString *build = home_sysctl_string("kern.osversion");
    UILabel *deviceInfo = [[UILabel alloc] init];
    deviceInfo.translatesAutoresizingMaskIntoConstraints = NO;
    deviceInfo.text = build.length
        ? [NSString stringWithFormat:@"%@ · %@ %@ (%@)", model, os, device.systemVersion, build]
        : [NSString stringWithFormat:@"%@ · %@ %@", model, os, device.systemVersion];
    deviceInfo.font = [UIFont systemFontOfSize:12.0 weight:UIFontWeightMedium];
    deviceInfo.textColor = [UIColor colorWithWhite:1.0 alpha:0.85];
    deviceInfo.textAlignment = NSTextAlignmentCenter;
    deviceInfo.numberOfLines = 0;
    [hero addSubview:deviceInfo];

    [NSLayoutConstraint activateConstraints:@[
        [icon.centerXAnchor  constraintEqualToAnchor:hero.centerXAnchor],
        [icon.topAnchor      constraintEqualToAnchor:hero.topAnchor constant:20.0],
        [icon.widthAnchor    constraintEqualToConstant:48.0],
        [icon.heightAnchor   constraintEqualToConstant:48.0],

        [tagline.leadingAnchor  constraintEqualToAnchor:hero.leadingAnchor constant:16.0],
        [tagline.trailingAnchor constraintEqualToAnchor:hero.trailingAnchor constant:-16.0],
        [tagline.topAnchor      constraintEqualToAnchor:icon.bottomAnchor constant:10.0],

        [sub.leadingAnchor  constraintEqualToAnchor:hero.leadingAnchor constant:16.0],
        [sub.trailingAnchor constraintEqualToAnchor:hero.trailingAnchor constant:-16.0],
        [sub.topAnchor      constraintEqualToAnchor:tagline.bottomAnchor constant:4.0],
        [deviceInfo.leadingAnchor constraintEqualToAnchor:hero.leadingAnchor constant:16.0],
        [deviceInfo.trailingAnchor constraintEqualToAnchor:hero.trailingAnchor constant:-16.0],
        [deviceInfo.topAnchor constraintEqualToAnchor:sub.bottomAnchor constant:6.0],
        [deviceInfo.bottomAnchor constraintEqualToAnchor:hero.bottomAnchor constant:-18.0],
    ]];

    return hero;
}

- (void)viewDidLayoutSubviews
{
    [super viewDidLayoutSubviews];
    // Stack the two cards when a title wouldn't fit beside the other one, even
    // slightly smaller. 98 is the card's icon, chevron and spacing.
    CGFloat half = (self.view.layoutMarginsGuide.layoutFrame.size.width - self.quickRow.spacing) / 2;
    UILayoutConstraintAxis axis = half < 98.0 + self.quickTitleWidth * 0.8
        ? UILayoutConstraintAxisVertical : UILayoutConstraintAxisHorizontal;
    if (self.quickRow && self.quickRow.axis != axis) {
        self.quickRow.axis = axis;
        [self.view layoutIfNeeded];
    }
}

#pragma mark - Quick Actions

- (UIView *)buildQuickActions
{
    UIStackView *row = [[UIStackView alloc] init];
    row.axis = UILayoutConstraintAxisHorizontal;
    row.spacing = 12.0;
    row.distribution = UIStackViewDistributionFillEqually;
    self.quickRow = row;
    self.quickTitleWidth = 0;

    [row addArrangedSubview:[self actionCard:@"Packages"
                                       icon:@"shippingbox.fill"
                                      color:UIColor.systemBlueColor
                                        sel:@selector(openPackagesTab)]];
    if (repotweaks_sources_enabled()) {
        [row addArrangedSubview:[self actionCard:@"Sources"
                                           icon:@"tray.and.arrow.down.fill"
                                          color:UIColor.systemGreenColor
                                            sel:@selector(openSourcesTab)]];
    } else {
        [row addArrangedSubview:[self actionCard:@"Settings"
                                           icon:@"gear"
                                          color:UIColor.systemGrayColor
                                            sel:@selector(openSettingsTab)]];
    }

    return row;
}

- (UIView *)actionCard:(NSString *)title icon:(NSString *)iconName color:(UIColor *)color sel:(SEL)sel
{
    UIView *card = [[UIView alloc] init];
    card.backgroundColor = UIColor.secondarySystemGroupedBackgroundColor;
    card.layer.cornerRadius = 16.0;
    card.layer.cornerCurve = kCACornerCurveContinuous;

    UIView *iconCircle = [[UIView alloc] init];
    iconCircle.translatesAutoresizingMaskIntoConstraints = NO;
    iconCircle.backgroundColor = [color colorWithAlphaComponent:0.12];
    iconCircle.layer.cornerRadius = 20.0;
    [card addSubview:iconCircle];

    UIImageView *iv = [[UIImageView alloc] initWithImage:
        [UIImage systemImageNamed:iconName
               withConfiguration:[UIImageSymbolConfiguration configurationWithPointSize:18.0 weight:UIImageSymbolWeightSemibold]]];
    iv.translatesAutoresizingMaskIntoConstraints = NO;
    iv.tintColor = color;
    iv.contentMode = UIViewContentModeCenter;
    [iconCircle addSubview:iv];

    UILabel *lbl = [[UILabel alloc] init];
    lbl.translatesAutoresizingMaskIntoConstraints = NO;
    lbl.text = title;
    lbl.font = [UIFont systemFontOfSize:15.0 weight:UIFontWeightSemibold];
    lbl.textColor = UIColor.labelColor;
    self.quickTitleWidth = MAX(self.quickTitleWidth, lbl.intrinsicContentSize.width);
    lbl.adjustsFontSizeToFitWidth = YES;   // one word: smaller reads better than split
    lbl.minimumScaleFactor = 0.7;
    [lbl setContentCompressionResistancePriority:UILayoutPriorityDefaultLow forAxis:UILayoutConstraintAxisHorizontal];
    [card addSubview:lbl];

    UIImageView *chev = [[UIImageView alloc] initWithImage:
        [UIImage systemImageNamed:@"chevron.right"
               withConfiguration:[UIImageSymbolConfiguration configurationWithPointSize:11.0 weight:UIImageSymbolWeightBold]]];
    chev.translatesAutoresizingMaskIntoConstraints = NO;
    chev.tintColor = UIColor.tertiaryLabelColor;
    [chev setContentHuggingPriority:UILayoutPriorityRequired forAxis:UILayoutConstraintAxisHorizontal];
    [chev setContentCompressionResistancePriority:UILayoutPriorityRequired forAxis:UILayoutConstraintAxisHorizontal];
    [card addSubview:chev];

    [NSLayoutConstraint activateConstraints:@[
        [card.heightAnchor constraintEqualToConstant:64.0],
        [iconCircle.leadingAnchor constraintEqualToAnchor:card.leadingAnchor constant:14.0],
        [iconCircle.centerYAnchor constraintEqualToAnchor:card.centerYAnchor],
        [iconCircle.widthAnchor constraintEqualToConstant:40.0],
        [iconCircle.heightAnchor constraintEqualToConstant:40.0],
        [iv.centerXAnchor constraintEqualToAnchor:iconCircle.centerXAnchor],
        [iv.centerYAnchor constraintEqualToAnchor:iconCircle.centerYAnchor],
        [lbl.leadingAnchor constraintEqualToAnchor:iconCircle.trailingAnchor constant:12.0],
        [lbl.centerYAnchor constraintEqualToAnchor:card.centerYAnchor],
        [lbl.trailingAnchor constraintLessThanOrEqualToAnchor:chev.leadingAnchor constant:-6.0],
        [chev.trailingAnchor constraintEqualToAnchor:card.trailingAnchor constant:-14.0],
        [chev.centerYAnchor constraintEqualToAnchor:card.centerYAnchor],
    ]];

    UIButton *tap = [UIButton buttonWithType:UIButtonTypeCustom];
    tap.translatesAutoresizingMaskIntoConstraints = NO;
    [tap addAction:[UIAction actionWithHandler:^(UIAction *_) {
        #pragma clang diagnostic push
        #pragma clang diagnostic ignored "-Warc-performSelector-leaks"
        [self performSelector:sel];
        #pragma clang diagnostic pop
    }] forControlEvents:UIControlEventTouchUpInside];
    [card addSubview:tap];
    [NSLayoutConstraint activateConstraints:@[
        [tap.topAnchor constraintEqualToAnchor:card.topAnchor],
        [tap.leadingAnchor constraintEqualToAnchor:card.leadingAnchor],
        [tap.trailingAnchor constraintEqualToAnchor:card.trailingAnchor],
        [tap.bottomAnchor constraintEqualToAnchor:card.bottomAnchor],
    ]];

    return card;
}

#pragma mark - Tools

- (UIView *)buildTools
{
    UIView *card = [self card];
    UIStackView *s = [self vstackInCard:card spacing:12.0];

    [s addArrangedSubview:[self sectionHeader:@"Tools"]];
    if (!kHomeToolsAvailable) {
        [s addArrangedSubview:[self bigActionButton:@"Packages"
                                              sub:@"Use the tweak packages for now"
                                             icon:@"shippingbox.fill"
                                            color:UIColor.systemBlueColor
                                              sel:@selector(openPackagesTab)]];
    }
    // Needs no kernel access either.
    [s addArrangedSubview:[self button:@"Process Viewer"
                                   sub:@"Inspect processes without kernel access"
                                  icon:@"list.bullet.rectangle.fill"
                                 color:UIColor.systemIndigoColor
                                   sel:@selector(openProcessViewer)
                             available:YES]];
    // Needs no kernel access on iOS 27, so it doesn't wait for the other tools.
    [s addArrangedSubview:[self button:@"File Browser"
                                   sub:@"Browse files and edit plists"
                                  icon:@"folder.fill"
                                 color:UIColor.systemBlueColor
                                   sel:@selector(openFileBrowser)
                             available:!ios27_unavailable_tool(@"filebrowser")]];
    [s addArrangedSubview:[self button:@"Daemon Manager"
                                   sub:@"Turn system services off and on"
                                  icon:@"gearshape.2.fill"
                                 color:UIColor.systemTealColor
                                   sel:@selector(openDaemons)
                             available:!ios27_unavailable_tool(@"daemons")]];
    [s addArrangedSubview:[self button:file_access_applies() ? @"System Cleanup" : @"Cache Cleaner"
                                   sub:file_access_applies() ? @"Delete crash logs" : @"Crash logs and app caches"
                                  icon:@"trash.fill"
                                 color:UIColor.systemCyanColor
                                   sel:@selector(openCleaner)
                             available:!ios27_unavailable_tool(@"cleaner")]];
    [s addArrangedSubview:[self button:@"System Info"
                                   sub:@"Battery, uptime, kernel access, storage"
                                  icon:@"info.circle.fill"
                                 color:UIColor.systemGreenColor
                                   sel:@selector(openSystemInfo)
                             available:!ios27_unavailable_tool(@"sysinfo")]];
    return card;
}

// A Tools row. While the tool is off it is dimmed, says so and ignores taps.
- (UIView *)button:(NSString *)title sub:(NSString *)sub icon:(NSString *)iconName color:(UIColor *)color
               sel:(SEL)sel available:(BOOL)available
{
    UIView *row = [self bigActionButton:title
                                    sub:available ? sub : @"Not yet available"
                                   icon:iconName
                                  color:available ? color : UIColor.systemGrayColor
                                    sel:sel];
    if (!available) {
        row.alpha = 0.55;
        for (UIView *v in row.subviews) {
            if ([v isKindOfClass:UIButton.class]) ((UIButton *)v).enabled = NO;
        }
    }
    return row;
}

#pragma mark - Get Started

- (UIView *)buildGetStarted
{
    UIView *card = [self card];
    UIStackView *s = [self vstackInCard:card spacing:12.0];

    UIButton *hide = [UIButton buttonWithType:UIButtonTypeSystem];
    [hide setTitle:@"Hide" forState:UIControlStateNormal];
    hide.titleLabel.font = [UIFont systemFontOfSize:15.0];
    [hide setContentHuggingPriority:UILayoutPriorityRequired forAxis:UILayoutConstraintAxisHorizontal];
    [hide setContentCompressionResistancePriority:UILayoutPriorityRequired forAxis:UILayoutConstraintAxisHorizontal];
    [hide addTarget:self action:@selector(hideGetStarted) forControlEvents:UIControlEventTouchUpInside];
    UIStackView *header = [[UIStackView alloc] initWithArrangedSubviews:@[ [self sectionHeader:@"Get Started"], hide ]];
    header.alignment = UIStackViewAlignmentFirstBaseline;
    [s addArrangedSubview:header];

    if (!ios27_unavailable_key(kSettingsQuickLoaderEnabled)) {
        [s addArrangedSubview:[self bigActionButton:@"Open QuickLoader"
                                              sub:@"Run a local .js tweak file"
                                             icon:@"bolt.fill"
                                            color:UIColor.systemOrangeColor
                                              sel:@selector(openQuickLoader)]];
    }
    if (repotweaks_sources_enabled()) {
        [s addArrangedSubview:[self bigActionButton:@"Add a Source"
                                              sub:@"Browse and install JS tweaks from repos"
                                             icon:@"plus.circle.fill"
                                            color:UIColor.systemGreenColor
                                              sel:@selector(openSourcesTab)]];
    }
    return card;
}

// Settings → Launch Options brings it back.
- (void)hideGetStarted
{
    [NSUserDefaults.standardUserDefaults setBool:NO forKey:kHomeShowsGetStarted];
    self.showsGetStarted = NO;
    UIView *card = self.getStartedCard;
    if (!card) return;
    // Only the card goes: a picture of it fades while the cards below move up.
    UIView *picture = [card snapshotViewAfterScreenUpdates:NO];
    picture.frame = card.frame;
    if (picture) [self.stack insertSubview:picture atIndex:0];
    [card removeFromSuperview];
    [UIView animateWithDuration:0.4 delay:0 usingSpringWithDamping:1.0 initialSpringVelocity:0
                        options:UIViewAnimationOptionAllowUserInteraction animations:^{
        [self.view layoutIfNeeded];
    } completion:nil];
    [UIView animateWithDuration:0.15 animations:^{ picture.alpha = 0.0; }
                     completion:^(BOOL finished) { [picture removeFromSuperview]; }];
}

- (UIView *)bigActionButton:(NSString *)title sub:(NSString *)sub icon:(NSString *)iconName color:(UIColor *)color sel:(SEL)sel
{
    UIView *btn = [[UIView alloc] init];
    btn.backgroundColor = [color colorWithAlphaComponent:0.08];
    btn.layer.cornerRadius = 14.0;
    btn.layer.cornerCurve = kCACornerCurveContinuous;

    UIView *dot = [[UIView alloc] init];
    dot.translatesAutoresizingMaskIntoConstraints = NO;
    dot.backgroundColor = [color colorWithAlphaComponent:0.18];
    dot.layer.cornerRadius = 18.0;
    [btn addSubview:dot];

    UIImageView *iv = [[UIImageView alloc] initWithImage:
        [UIImage systemImageNamed:iconName
               withConfiguration:[UIImageSymbolConfiguration configurationWithPointSize:16.0 weight:UIImageSymbolWeightSemibold]]];
    iv.translatesAutoresizingMaskIntoConstraints = NO;
    iv.tintColor = color;
    iv.contentMode = UIViewContentModeCenter;
    [dot addSubview:iv];

    UILabel *t = [[UILabel alloc] init];
    t.translatesAutoresizingMaskIntoConstraints = NO;
    t.text = title;
    t.font = [UIFont systemFontOfSize:16.0 weight:UIFontWeightSemibold];
    t.textColor = UIColor.labelColor;
    t.numberOfLines = 0;

    UILabel *d = [[UILabel alloc] init];
    d.translatesAutoresizingMaskIntoConstraints = NO;
    d.text = sub;
    d.font = [UIFont systemFontOfSize:13.0 weight:UIFontWeightRegular];
    d.textColor = UIColor.secondaryLabelColor;
    d.numberOfLines = 0;

    // Long texts wrap before the chevron and make the row taller.
    UIStackView *texts = [[UIStackView alloc] initWithArrangedSubviews:@[ t, d ]];
    texts.translatesAutoresizingMaskIntoConstraints = NO;
    texts.axis = UILayoutConstraintAxisVertical;
    texts.spacing = 2.0;
    [btn addSubview:texts];

    UIImageView *chev = [[UIImageView alloc] initWithImage:
        [UIImage systemImageNamed:@"chevron.right"
               withConfiguration:[UIImageSymbolConfiguration configurationWithPointSize:12.0 weight:UIImageSymbolWeightBold]]];
    chev.translatesAutoresizingMaskIntoConstraints = NO;
    chev.tintColor = [color colorWithAlphaComponent:0.6];
    [chev setContentHuggingPriority:UILayoutPriorityRequired forAxis:UILayoutConstraintAxisHorizontal];
    [chev setContentCompressionResistancePriority:UILayoutPriorityRequired forAxis:UILayoutConstraintAxisHorizontal];
    [btn addSubview:chev];

    [NSLayoutConstraint activateConstraints:@[
        [btn.heightAnchor   constraintGreaterThanOrEqualToConstant:64.0],
        [dot.leadingAnchor  constraintEqualToAnchor:btn.leadingAnchor constant:14.0],
        [dot.centerYAnchor  constraintEqualToAnchor:btn.centerYAnchor],
        [dot.widthAnchor    constraintEqualToConstant:36.0],
        [dot.heightAnchor   constraintEqualToConstant:36.0],
        [iv.centerXAnchor   constraintEqualToAnchor:dot.centerXAnchor],
        [iv.centerYAnchor   constraintEqualToAnchor:dot.centerYAnchor],
        [texts.leadingAnchor  constraintEqualToAnchor:dot.trailingAnchor constant:12.0],
        [texts.trailingAnchor constraintEqualToAnchor:chev.leadingAnchor constant:-8.0],
        [texts.centerYAnchor  constraintEqualToAnchor:btn.centerYAnchor],
        [texts.topAnchor      constraintGreaterThanOrEqualToAnchor:btn.topAnchor constant:10.0],
        [chev.trailingAnchor constraintEqualToAnchor:btn.trailingAnchor constant:-14.0],
        [chev.centerYAnchor  constraintEqualToAnchor:btn.centerYAnchor],
    ]];

    UIButton *tap = [UIButton buttonWithType:UIButtonTypeCustom];
    tap.translatesAutoresizingMaskIntoConstraints = NO;
    [tap addAction:[UIAction actionWithHandler:^(UIAction *_) {
        #pragma clang diagnostic push
        #pragma clang diagnostic ignored "-Warc-performSelector-leaks"
        [self performSelector:sel];
        #pragma clang diagnostic pop
    }] forControlEvents:UIControlEventTouchUpInside];
    [btn addSubview:tap];
    [NSLayoutConstraint activateConstraints:@[
        [tap.topAnchor constraintEqualToAnchor:btn.topAnchor],
        [tap.leadingAnchor constraintEqualToAnchor:btn.leadingAnchor],
        [tap.trailingAnchor constraintEqualToAnchor:btn.trailingAnchor],
        [tap.bottomAnchor constraintEqualToAnchor:btn.bottomAnchor],
    ]];

    return btn;
}

#pragma mark - Community

- (UIView *)buildCommunity
{
    UIView *card = [self card];
    UIStackView *s = [self vstackInCard:card spacing:0.0];

    UILabel *header = [self sectionHeader:@"Community"];
    UIView *headerWrap = [[UIView alloc] init];
    header.translatesAutoresizingMaskIntoConstraints = NO;
    [headerWrap addSubview:header];
    [NSLayoutConstraint activateConstraints:@[
        [header.topAnchor constraintEqualToAnchor:headerWrap.topAnchor],
        [header.leadingAnchor constraintEqualToAnchor:headerWrap.leadingAnchor],
        [header.trailingAnchor constraintEqualToAnchor:headerWrap.trailingAnchor],
        [header.bottomAnchor constraintEqualToAnchor:headerWrap.bottomAnchor constant:-4.0],
    ]];
    [s addArrangedSubview:headerWrap];

    [s addArrangedSubview:[self linkCell:@"Report a Bug" icon:@"exclamationmark.bubble.fill"
                                  color:UIColor.systemRedColor url:kGitHubIssuesURL sep:YES]];
    [s addArrangedSubview:[self linkCell:@"GitHub" icon:@"chevron.left.forwardslash.chevron.right"
                                  color:UIColor.systemGrayColor url:kGitHubRepoURL sep:NO]];
    return card;
}

#pragma mark - Card primitives

- (UIView *)card
{
    UIView *v = [[UIView alloc] init];
    v.backgroundColor = UIColor.secondarySystemGroupedBackgroundColor;
    v.layer.cornerRadius = 16.0;
    v.layer.cornerCurve = kCACornerCurveContinuous;
    return v;
}

- (UIStackView *)vstackInCard:(UIView *)card spacing:(CGFloat)spacing
{
    UIStackView *s = [[UIStackView alloc] init];
    s.translatesAutoresizingMaskIntoConstraints = NO;
    s.axis = UILayoutConstraintAxisVertical;
    s.spacing = spacing;
    s.alignment = UIStackViewAlignmentFill;
    [card addSubview:s];
    [NSLayoutConstraint activateConstraints:@[
        [s.topAnchor constraintEqualToAnchor:card.topAnchor constant:16.0],
        [s.leadingAnchor constraintEqualToAnchor:card.leadingAnchor constant:16.0],
        [s.trailingAnchor constraintEqualToAnchor:card.trailingAnchor constant:-16.0],
        [s.bottomAnchor constraintEqualToAnchor:card.bottomAnchor constant:-16.0],
    ]];
    return s;
}

- (UILabel *)sectionHeader:(NSString *)title
{
    UILabel *h = [[UILabel alloc] init];
    h.text = title;
    h.font = [UIFont systemFontOfSize:20.0 weight:UIFontWeightBold];
    h.textColor = UIColor.labelColor;
    return h;
}

- (UIView *)linkCell:(NSString *)title icon:(NSString *)iconName color:(UIColor *)color url:(NSString *)url sep:(BOOL)sep
{
    UIView *cell = [[UIView alloc] init];

    UIView *dot = [[UIView alloc] init];
    dot.translatesAutoresizingMaskIntoConstraints = NO;
    dot.backgroundColor = [color colorWithAlphaComponent:0.14];
    dot.layer.cornerRadius = 14.0;
    [cell addSubview:dot];

    UIImageView *iv = [[UIImageView alloc] initWithImage:
        [UIImage systemImageNamed:iconName
               withConfiguration:[UIImageSymbolConfiguration configurationWithPointSize:13.0 weight:UIImageSymbolWeightSemibold]]];
    iv.translatesAutoresizingMaskIntoConstraints = NO;
    iv.tintColor = color;
    iv.contentMode = UIViewContentModeCenter;
    [dot addSubview:iv];

    UILabel *lbl = [[UILabel alloc] init];
    lbl.translatesAutoresizingMaskIntoConstraints = NO;
    lbl.text = title;
    lbl.font = [UIFont systemFontOfSize:15.0 weight:UIFontWeightRegular];
    lbl.textColor = UIColor.labelColor;
    [cell addSubview:lbl];

    UIImageView *chev = [[UIImageView alloc] initWithImage:
        [UIImage systemImageNamed:@"chevron.right"
               withConfiguration:[UIImageSymbolConfiguration configurationWithPointSize:11.0 weight:UIImageSymbolWeightBold]]];
    chev.translatesAutoresizingMaskIntoConstraints = NO;
    chev.tintColor = UIColor.tertiaryLabelColor;
    [cell addSubview:chev];

    [NSLayoutConstraint activateConstraints:@[
        [cell.heightAnchor  constraintEqualToConstant:48.0],
        [dot.leadingAnchor  constraintEqualToAnchor:cell.leadingAnchor],
        [dot.centerYAnchor  constraintEqualToAnchor:cell.centerYAnchor],
        [dot.widthAnchor    constraintEqualToConstant:28.0],
        [dot.heightAnchor   constraintEqualToConstant:28.0],
        [iv.centerXAnchor   constraintEqualToAnchor:dot.centerXAnchor],
        [iv.centerYAnchor   constraintEqualToAnchor:dot.centerYAnchor],
        [lbl.leadingAnchor  constraintEqualToAnchor:dot.trailingAnchor constant:12.0],
        [lbl.centerYAnchor  constraintEqualToAnchor:cell.centerYAnchor],
        [chev.trailingAnchor constraintEqualToAnchor:cell.trailingAnchor],
        [chev.centerYAnchor  constraintEqualToAnchor:cell.centerYAnchor],
    ]];

    if (sep) {
        UIView *line = [[UIView alloc] init];
        line.translatesAutoresizingMaskIntoConstraints = NO;
        line.backgroundColor = UIColor.separatorColor;
        [cell addSubview:line];
        [NSLayoutConstraint activateConstraints:@[
            [line.leadingAnchor constraintEqualToAnchor:lbl.leadingAnchor],
            [line.trailingAnchor constraintEqualToAnchor:cell.trailingAnchor],
            [line.bottomAnchor constraintEqualToAnchor:cell.bottomAnchor],
            [line.heightAnchor constraintEqualToConstant:1.0 / UIScreen.mainScreen.scale],
        ]];
    }

    UIButton *tap = [UIButton buttonWithType:UIButtonTypeCustom];
    tap.translatesAutoresizingMaskIntoConstraints = NO;
    __weak typeof(self) ws = self;
    [tap addAction:[UIAction actionWithHandler:^(UIAction *_) { [ws openURLString:url]; }] forControlEvents:UIControlEventTouchUpInside];
    [cell addSubview:tap];
    [NSLayoutConstraint activateConstraints:@[
        [tap.topAnchor constraintEqualToAnchor:cell.topAnchor],
        [tap.leadingAnchor constraintEqualToAnchor:cell.leadingAnchor],
        [tap.trailingAnchor constraintEqualToAnchor:cell.trailingAnchor],
        [tap.bottomAnchor constraintEqualToAnchor:cell.bottomAnchor],
    ]];

    return cell;
}

#pragma mark - Navigation

- (void)openURLString:(NSString *)url
{
    NSURL *u = [NSURL URLWithString:url];
    if (u) [[UIApplication sharedApplication] openURL:u options:@{} completionHandler:nil];
}

- (void)openPackagesTab
{
    UITabBarController *tab = self.tabBarController;
    if (!tab) return;
    for (NSUInteger i = 0; i < tab.viewControllers.count; i++) {
        if (CyanideStringMatchesEnglish(tab.viewControllers[i].tabBarItem.title, @"Packages")) {
            tab.selectedIndex = i;
            return;
        }
    }
}

- (void)openQuickLoader
{
    UITabBarController *tab = self.tabBarController;
    if (!tab) return;
    for (NSUInteger i = 0; i < tab.viewControllers.count; i++) {
        UIViewController *vc = tab.viewControllers[i];
        if (CyanideStringMatchesEnglish(vc.tabBarItem.title, @"Settings")) {
            UINavigationController *nav = [vc isKindOfClass:UINavigationController.class] ? (UINavigationController *)vc : nil;
            if (!nav) return;
            [nav popToRootViewControllerAnimated:NO];
            SettingsViewController *ql = [[SettingsViewController alloc] initWithUnderlyingSection:SectionQuickLoader bundleTitle:@"QuickLoader"];
            ql.quickLoaderStandalone = YES;
            // QuickLoader has no package page to return to. It belongs with the
            // JS-tweak sources flow, so the back button goes to the Sources front
            // page instead of back to Home -- unless Sources is switched off.
            ql.installerReturnTabTitle = repotweaks_sources_enabled() ? @"Sources" : @"Home";
            ql.installerReturnResetsTargetTab = YES;
            [nav pushViewController:ql animated:NO];
            tab.selectedIndex = i;
            return;
        }
    }
}

- (void)openProcessViewer
{
    [self.navigationController pushViewController:settings_make_process_viewer() animated:YES];
}

- (void)openCleaner
{
    [self.navigationController pushViewController:settings_make_cleaner_viewer() animated:YES];
}

- (void)openSystemInfo
{
    [self.navigationController pushViewController:settings_make_system_info_viewer() animated:YES];
}

- (void)openDaemons
{
    [self.navigationController pushViewController:settings_make_daemons_viewer() animated:YES];
}

- (void)openFileBrowser
{
    [self.navigationController pushViewController:settings_make_file_browser() animated:YES];
}

- (void)openSourcesTab
{
    [self openTabNamed:@"Sources"];
}

- (void)openSettingsTab
{
    [self openTabNamed:@"Settings"];
}

- (void)openTabNamed:(NSString *)title
{
    UITabBarController *tab = self.tabBarController;
    if (!tab) return;
    for (NSUInteger i = 0; i < tab.viewControllers.count; i++) {
        if (CyanideStringMatchesEnglish(tab.viewControllers[i].tabBarItem.title, title)) {
            tab.selectedIndex = i;
            return;
        }
    }
}

@end
