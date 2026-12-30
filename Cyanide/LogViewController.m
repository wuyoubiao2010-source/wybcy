//
//  LogViewController.m
//  Cyanide
//

#import "LogViewController.h"
#import "LogTextView.h"
#import "LogColors.h"
#import <sys/utsname.h>

UILabel *log_banner(void)
{
    NSDictionary *info = NSBundle.mainBundle.infoDictionary;
    struct utsname u = {0};
    const char *machine = uname(&u) == 0 && u.machine[0] ? u.machine : "device";
    NSString *text = [NSString stringWithFormat:
        @"     ╭───────────╮\n"
        @"     │ ▄▄▄▄▄▄▄▄▄ │\n"
        @"     ├───────────┤\n"
        @"     │ ░░░░░░░░░ │   C Y A N I D E\n"
        @"     │ ░░░ C ░░░ │   %@ (%@)\n"
        @"     │ ░░░░░░░░░ │   %s • iOS %@\n"
        @"     │ ░░░░░░░░░ │\n"
        @"     ╰───────────╯",
        info[@"CFBundleShortVersionString"] ?: @"?", info[@"CFBundleVersion"] ?: @"?",
        machine, UIDevice.currentDevice.systemVersion ?: @"?"];
    NSMutableParagraphStyle *para = [[NSMutableParagraphStyle alloc] init];
    para.lineSpacing = 2.0;

    UILabel *banner = [[UILabel alloc] init];
    banner.numberOfLines = 0;
    banner.backgroundColor = [UIColor colorWithDynamicProvider:^UIColor *(UITraitCollection *traits) {
        return traits.userInterfaceStyle == UIUserInterfaceStyleDark
            ? [UIColor colorWithRed:0.06 green:0.07 blue:0.10 alpha:1.0]
            : UIColor.whiteColor;
    }];
    banner.attributedText = [[NSAttributedString alloc] initWithString:text attributes:@{
        NSFontAttributeName: [UIFont monospacedSystemFontOfSize:11.5 weight:UIFontWeightRegular],
        NSForegroundColorAttributeName: log_green_color(),
        NSParagraphStyleAttributeName: para,
    }];
    banner.layer.cornerRadius = 10;
    banner.clipsToBounds = YES;
    return banner;
}

@interface LogViewController ()
@property (nonatomic, strong) UILabel *bannerLabel;
@property (nonatomic, strong) LogTextView *logView;
@property (nonatomic, weak) UITabBarController *shownInTabs;
@property (nonatomic, weak) UIView *turningPicture;
@end

@interface LogSheetBottomFill : UIView
@end
@implementation LogSheetBottomFill
@end

static UIView *log_sheet_bottom_fill(UIView *frame)
{
    for (UIView *view in frame.subviews)
        if ([view isKindOfClass:LogSheetBottomFill.class]) return view;
    return nil;
}

void log_restore_sheet(UIViewController *screen)
{
    UIViewController *presented = screen.navigationController ?: screen;
    if (!presented.presentingViewController) return;
    UIPresentationController *sheet = presented.presentationController;
    if (@available(iOS 17.0, *)) {
        [sheet.traitOverrides removeTrait:UITraitUserInterfaceStyle.class];
    } else {
        sheet.overrideTraitCollection = nil;
    }
    [log_sheet_bottom_fill(sheet.presentedView) removeFromSuperview];
}

void log_use_dark_sheet(UIViewController *screen, UIColor *bottomColor)
{
    UIViewController *presented = screen.navigationController ?: screen;
    if (!presented.presentingViewController) return;
    UIPresentationController *sheet = presented.presentationController;
    if (presented.traitCollection.userInterfaceStyle != UIUserInterfaceStyleDark) {
        if (@available(iOS 17.0, *)) {
            sheet.traitOverrides.userInterfaceStyle = UIUserInterfaceStyleDark;
        } else {
            sheet.overrideTraitCollection =
                [UITraitCollection traitCollectionWithUserInterfaceStyle:UIUserInterfaceStyleDark];
        }
    }

    // UIKit's own view around the content. It moves with the sheet, and only
    // the content inside it is cut to the rounded corners.
    UIView *frame = sheet.presentedView;
    if (!frame || frame == presented.view) return;
    UIView *fill = log_sheet_bottom_fill(frame);
    if (!fill) {
        // Taller than the corners, and past the bottom edge for when the sheet
        // is pulled up.
        const CGFloat above = 100.0, below = 60.0;
        fill = [[LogSheetBottomFill alloc] initWithFrame:
            CGRectMake(0, CGRectGetHeight(frame.bounds) - above, CGRectGetWidth(frame.bounds), above + below)];
        fill.autoresizingMask = UIViewAutoresizingFlexibleWidth | UIViewAutoresizingFlexibleTopMargin;
        fill.userInteractionEnabled = NO;
        [frame insertSubview:fill atIndex:0];
    }
    fill.backgroundColor = bottomColor;
    // In a wide window the sheet floats, and its bottom corners belong there.
    fill.hidden = sheet.containerView.traitCollection.horizontalSizeClass != UIUserInterfaceSizeClassCompact;
}

// A copy, so the file doesn't grow while it is sent. It keeps the name of the
// original.
static NSURL *log_copy_for_sharing(void)
{
    log_session_flush();
    NSString *path = log_current_session_path() ?: log_most_recent_session_path();
    if (!path.length) return nil;
    NSURL *log = [NSURL fileURLWithPath:path];
    NSFileManager *fm = NSFileManager.defaultManager;
    NSURL *dir = [[NSURL fileURLWithPath:NSTemporaryDirectory()] URLByAppendingPathComponent:@"chain-log-share"];
    [fm removeItemAtURL:dir error:nil];
    [fm createDirectoryAtURL:dir withIntermediateDirectories:YES attributes:nil error:nil];
    NSURL *copy = [dir URLByAppendingPathComponent:log.lastPathComponent];
    return [fm copyItemAtURL:log toURL:copy error:nil] ? copy : log;
}

void log_share(UIViewController *screen, id<UIPopoverPresentationControllerSourceItem> source)
{
    NSURL *log = log_copy_for_sharing();
    if (!log) {
        UIAlertController *alert = [UIAlertController alertControllerWithTitle:@"No Log Yet"
                                                                       message:@"Run a chain once, then come back to share the latest diagnostic log."
                                                                preferredStyle:UIAlertControllerStyleAlert];
        [alert addAction:[UIAlertAction actionWithTitle:@"OK" style:UIAlertActionStyleDefault handler:nil]];
        [screen presentViewController:alert animated:YES completion:nil];
        return;
    }
    UIActivityViewController *share = [[UIActivityViewController alloc] initWithActivityItems:@[log] applicationActivities:nil];
    share.popoverPresentationController.sourceItem = source ?: screen.view;
    [screen presentViewController:share animated:YES completion:nil];
}

UIBarButtonItem *log_share_button(UIViewController *screen)
{
    __weak UIViewController *weakScreen = screen;
    return [[UIBarButtonItem alloc]
        initWithBarButtonSystemItem:UIBarButtonSystemItemAction
                      primaryAction:[UIAction actionWithHandler:^(UIAction *action) {
        if (weakScreen) log_share(weakScreen, action.sender);
    }]];
}

@implementation LogViewController

- (void)viewWillLayoutSubviews {
    [super viewWillLayoutSubviews];
    log_use_dark_sheet(self, self.view.backgroundColor);
}

// The log is dark in light mode too, so as a tab it makes the bars dark. A
// sheet gets its style from log_use_dark_sheet().
//
// Switching tabs keeps the colors at first: the log opens in those of the page
// before it, and the page after it opens in those of the log. Once it is there,
// the whole page turns into its own colors.
- (void)viewWillAppear:(BOOL)animated {
    [super viewWillAppear:animated];
    UITabBarController *tabs = self.tabBarController;
    if (!tabs || tabs.overrideUserInterfaceStyle == UIUserInterfaceStyleDark) return;
    // In dark mode the text can be read in its own colors from the start, and
    // only the background turns.
    [self showPlainText:tabs.traitCollection.userInterfaceStyle != UIUserInterfaceStyleDark];
}

- (void)viewDidAppear:(BOOL)animated {
    [super viewDidAppear:animated];
    UITabBarController *tabs = self.tabBarController;
    if (!tabs) return;
    self.shownInTabs = tabs;
    if (tabs.overrideUserInterfaceStyle == UIUserInterfaceStyleDark) return;
    [self turnTabs:tabs fromBackground:UIColor.systemGroupedBackgroundColor toStyle:UIUserInterfaceStyleDark];
}

- (void)showPlainText:(BOOL)plain {
    [_logView setPlainText:plain];
    [_bannerLabel setNeedsDisplay];
}

- (void)viewDidDisappear:(BOOL)animated {
    [super viewDidDisappear:animated];
    UITabBarController *tabs = self.shownInTabs;
    // Covered by something on the whole screen, and still the open tab.
    if (!tabs || tabs.selectedViewController == self.navigationController) return;
    self.shownInTabs = nil;
    // From one log to another: Settings can have one open as well.
    UIViewController *next = tabs.selectedViewController;
    if ([next isKindOfClass:UINavigationController.class]) next = ((UINavigationController *)next).topViewController;
    if ([next isKindOfClass:LogViewController.class]) return;
    [self turnTabs:tabs fromBackground:log_background_color() toStyle:UIUserInterfaceStyleUnspecified];
}

- (void)turnTabs:(UITabBarController *)tabs fromBackground:(UIColor *)oldBackground toStyle:(UIUserInterfaceStyle)style {
    UIView *page = tabs.selectedViewController.viewIfLoaded;
    if (!page.window) {
        [self showPlainText:NO];
        tabs.overrideUserInterfaceStyle = style;
        return;
    }
    [self.turningPicture removeFromSuperview];

    // A picture of everything in the old colors, the tab bar too, fades over
    // the page in its own.
    UINavigationController *nav = [tabs.selectedViewController isKindOfClass:UINavigationController.class]
        ? (UINavigationController *)tabs.selectedViewController : nil;
    UIView *content = nav.topViewController.viewIfLoaded ?: page;
    UIColor *background = content.backgroundColor;
    content.backgroundColor = [oldBackground resolvedColorWithTraitCollection:tabs.traitCollection];
    [page layoutIfNeeded];
    UIView *picture = [tabs.view snapshotViewAfterScreenUpdates:YES];
    content.backgroundColor = background;
    [self showPlainText:NO];
    picture.frame = tabs.view.bounds;
    picture.userInteractionEnabled = NO;
    if (picture) [tabs.view addSubview:picture];
    self.turningPicture = picture;

    [UIView animateWithDuration:0.5 delay:0
                        options:UIViewAnimationOptionCurveEaseInOut | UIViewAnimationOptionAllowUserInteraction
                     animations:^{
        picture.alpha = 0.0;
        tabs.overrideUserInterfaceStyle = style;
        if (@available(iOS 17.0, *)) [tabs.tabBar updateTraitsIfNeeded];
    } completion:^(BOOL finished) {
        [picture removeFromSuperview];
    }];
}

// The banner is the top of the log and scrolls with it.
- (void)viewDidLayoutSubviews {
    [super viewDidLayoutSubviews];
    if (!_bannerLabel.superview) return;
    const CGFloat margin = 12.0;
    UIEdgeInsets safe = _logView.adjustedContentInset;
    CGFloat width = CGRectGetWidth(_logView.bounds) - safe.left - safe.right - 2 * margin;
    if (width <= 0) return;
    CGFloat height = ceil([_bannerLabel sizeThatFits:CGSizeMake(width, CGFLOAT_MAX)].height);
    _bannerLabel.frame = CGRectMake(margin, margin, width, height);
    UIEdgeInsets inset = _logView.textContainerInset;
    inset.top = CGRectGetMaxY(_bannerLabel.frame) + margin;
    if (!UIEdgeInsetsEqualToEdgeInsets(inset, _logView.textContainerInset)) _logView.textContainerInset = inset;
}

- (void)viewDidLoad {
    [super viewDidLoad];
    if (!self.title.length) self.title = @"Log";
    if (self.tabBarController && self.navigationController.viewControllers.firstObject == self) {
        self.navigationController.navigationBar.prefersLargeTitles = YES;
        if (@available(iOS 17.0, *)) {
            // In the row of the buttons, which would be empty above the title.
            self.navigationItem.largeTitleDisplayMode = UINavigationItemLargeTitleDisplayModeInline;
        } else {
            self.navigationItem.largeTitleDisplayMode = UINavigationItemLargeTitleDisplayModeAlways;
        }
    }
    // The run sheet has put its Done button there already.
    self.navigationItem.rightBarButtonItems =
        [self.navigationItem.rightBarButtonItems ?: @[] arrayByAddingObject:log_share_button(self)];
    self.view.backgroundColor = log_background_color();

    _bannerLabel = log_banner();

    // Edge to edge, so the bars float over the log and the title shrinks as on
    // the other tabs.
    _logView = [[LogTextView alloc] initWithFrame:CGRectZero];
    _logView.translatesAutoresizingMaskIntoConstraints = NO;
    [self.view addSubview:_logView];
    _logView.backgroundColor = UIColor.clearColor;
    if (self.fileText) [_logView showFileText:self.fileText];
    else [_logView addSubview:_bannerLabel];
    [self setContentScrollView:_logView forEdge:NSDirectionalRectEdgeTop | NSDirectionalRectEdgeBottom];

    [NSLayoutConstraint activateConstraints:@[
        [_logView.topAnchor      constraintEqualToAnchor:self.view.topAnchor],
        [_logView.bottomAnchor   constraintEqualToAnchor:self.view.bottomAnchor],
        // Inside the safe area at the sides, or the log can be dragged sideways
        // by its insets in landscape.
        [_logView.leadingAnchor  constraintEqualToAnchor:self.view.safeAreaLayoutGuide.leadingAnchor],
        [_logView.trailingAnchor constraintEqualToAnchor:self.view.safeAreaLayoutGuide.trailingAnchor],
    ]];
}

@end
