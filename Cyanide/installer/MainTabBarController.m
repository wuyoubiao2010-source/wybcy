//
//  MainTabBarController.m
//  Cyanide
//

#import "MainTabBarController.h"
#import "../Localization/CyanideLanguage.h"
#import "QueuePopupBar.h"
#import "SideTabBar.h"
#import "QueueReviewViewController.h"
#import "InstallProgressViewController.h"
#import "../LogTextView.h"
#import "PackageQueue.h"
#import "HomeViewController.h"
#import "SourcesViewController.h"
#import "CYIconBadge.h"
#import "../SettingsViewController.h"
#import "../tweaks/RepoTweaks.h"

static const CGFloat kPopupHeight  = 56.0;
static const CGFloat kPopupGap     = 8.0;
static const CGFloat kPopupPadding = 2.0;
static const NSTimeInterval kSourcesRefreshInterval = 3 * 60 * 60; // 3 hours
static NSString * const kSourcesLastRefreshKey = @"RepoTweaksLastRefreshTimestamp";

@interface MainTabBarController ()
@property (nonatomic, strong) QueuePopupBar *popupBar;
@property (nonatomic, copy) NSArray<NSLayoutConstraint *> *popupBarConstraints;
@property (nonatomic, strong) NSLayoutConstraint *popupBarBottomConstraint;
// iOS 26 and later: holds popupBar, in the same glass as the tab bar.
@property (nonatomic, strong) UITabAccessory *popupAccessory API_AVAILABLE(ios(26.0));
// iOS 26 and later: replaces the tab bar and popupBar on a phone in landscape.
@property (nonatomic, strong) SideTabBar *sideBar API_AVAILABLE(ios(26.0));
@property (nonatomic, strong) UINavigationController *queueSheet;
@property (nonatomic, strong) NSTimer *sourcesRefreshTimer;
// Kept while the Repo sources switch hides it, so turning it back on restores
// the same tab.
@property (nonatomic, strong) UINavigationController *sourcesNav;
@end

@implementation MainTabBarController

- (void)viewDidLoad
{
    [super viewDidLoad];

    [self installPackagesAndSourcesTabsIfNeeded];

    if (@available(iOS 26.0, *)) {
        self.popupBar = [[QueuePopupBar alloc] initForTabAccessory];
        self.popupAccessory = [[UITabAccessory alloc] initWithContentView:self.popupBar];
    } else {
        self.popupBar = [[QueuePopupBar alloc] initWithFrame:CGRectZero];
        self.popupBar.translatesAutoresizingMaskIntoConstraints = NO;
        [self.view addSubview:self.popupBar];
        [self installPopupBarConstraintsIfReady];
    }
    __weak typeof(self) weakSelf = self;
    self.popupBar.onTap = ^{ [weakSelf showQueueReview]; };

    [[NSNotificationCenter defaultCenter] addObserver:self
                                             selector:@selector(queueDidChange:)
                                                 name:PackageQueueDidChangeNotification
                                               object:nil];
    [[NSNotificationCenter defaultCenter] addObserver:self
                                             selector:@selector(queueDidChange:)
                                                 name:kSettingsActionsDidCompleteNotification
                                               object:nil];
    [[NSNotificationCenter defaultCenter] addObserver:self
                                             selector:@selector(queueDidEnqueue:)
                                                 name:PackageQueueDidEnqueueNotification
                                               object:nil];
    [[NSNotificationCenter defaultCenter] addObserver:self
                                             selector:@selector(sourcesDidRefresh:)
                                                 name:RepoTweaksDidRefreshNotification
                                               object:nil];
    [[NSNotificationCenter defaultCenter] addObserver:self
                                             selector:@selector(repoSourcesEnabledDidChange:)
                                                 name:RepoSourcesEnabledDidChangeNotification
                                               object:nil];

    [self updateSourcesBadge];
    [self refreshSourcesIfNeeded];
    self.sourcesRefreshTimer = [NSTimer scheduledTimerWithTimeInterval:kSourcesRefreshInterval
                                                               target:self
                                                             selector:@selector(refreshSourcesIfNeeded)
                                                             userInfo:nil
                                                              repeats:YES];
}

// Wrap a root view controller in a nav controller the SAME way for every tab, so
// they behave identically (the storyboard vs code-created nav controllers gave
// large titles different leading insets otherwise). CYNavigationBar lines the
// title and search bar up with the app's cards.
- (UINavigationController *)cy_tabNavWithRoot:(UIViewController *)root
                                        title:(NSString *)title
                                       symbol:(NSString *)symbol
{
    UINavigationController *nav = [[CYNavigationController alloc] init];
    if (root) [nav setViewControllers:@[root]];
    nav.tabBarItem = [[UITabBarItem alloc] initWithTitle:title
                                                   image:[UIImage systemImageNamed:symbol]
                                                     tag:0];
    return nav;
}

// "Apply Installer changes right away": with live or parked kernel access, a
// toggle tweak just queued is applied at once (only that tweak), with the
// usual progress screen. Anything else stays in the queue.
- (void)queueDidEnqueue:(NSNotification *)note
{
    (void)note;
    PackageQueue *q = [PackageQueue sharedQueue];
    if (![NSUserDefaults.standardUserDefaults boolForKey:kSettingsInstallRightAway]) return;
    if (q.isCommitting || settings_run_in_flight()) return;
    NSSet<NSString *> *keys = [q rightAwayKeys];
    if (!keys || !settings_kernel_access_available()) return;

    UIViewController *host = self;
    while (host.presentedViewController && !host.presentedViewController.isBeingDismissed)
        host = host.presentedViewController;

    InstallProgressViewController *vc = [[InstallProgressViewController alloc] init];
    UINavigationController *nav = [[CYNavigationController alloc] initWithRootViewController:vc];
    nav.modalPresentationStyle = UIModalPresentationAutomatic;
    NSInteger count = (NSInteger)keys.count;
    [host presentViewController:nav animated:YES completion:^{
        log_user("[INSTALLER] ── Applying %ld change(s) right away ──\n", (long)count);
        if (![q commitOnlyQueuedPackages]) {
            log_user("[INSTALLER] Could not apply right away; the change stays in the queue.\n");
            [nav dismissViewControllerAnimated:YES completion:nil];
        }
    }];
}

- (void)installPackagesAndSourcesTabsIfNeeded
{
    NSArray<UIViewController *> *existing = self.viewControllers;
    if (existing.count == 0) return;
    // Rebuild once: presence of the Home tab means it already ran.
    for (UIViewController *vc in existing) {
        if (CyanideStringMatchesEnglish(vc.tabBarItem.title, @"Home")) return;
    }

    // Reuse the storyboard-instantiated root VCs (they carry their configured
    // table styles etc.), matched by class or tab title.
    UIViewController *pkgRoot = nil, *setRoot = nil, *logRoot = nil;
    for (UIViewController *vc in existing) {
        if (![vc isKindOfClass:UINavigationController.class]) continue;
        UIViewController *root = [(UINavigationController *)vc viewControllers].firstObject;
        if (!root) continue;
        NSString *cls = NSStringFromClass(root.class);
        NSString *t = vc.tabBarItem.title;
        if ([cls isEqualToString:@"PackagesViewController"] || CyanideStringMatchesEnglish(t, @"Packages")) pkgRoot = root;
        else if ([cls isEqualToString:@"SettingsViewController"] || CyanideStringMatchesEnglish(t, @"Settings")) setRoot = root;
        else if ([cls isEqualToString:@"LogViewController"] || CyanideStringMatchesEnglish(t, @"Log")) logRoot = root;
    }

    // Detach the reused roots from their old (storyboard) nav controllers before
    // re-wrapping — a VC can only belong to one nav controller.
    for (UIViewController *vc in existing) {
        if ([vc isKindOfClass:UINavigationController.class]) {
            [(UINavigationController *)vc setViewControllers:@[]];
        }
    }

    if (pkgRoot) { pkgRoot.title = @"Packages"; pkgRoot.navigationItem.title = @"Packages"; }

    HomeViewController *home = [[HomeViewController alloc] init];
    SourcesViewController *sources = [[SourcesViewController alloc] initWithStyle:UITableViewStyleInsetGrouped];
    self.sourcesNav = [self cy_tabNavWithRoot:sources title:@"Sources" symbol:@"tray.and.arrow.down.fill"];

    NSMutableArray<UIViewController *> *tabs = [NSMutableArray array];
    [tabs addObject:[self cy_tabNavWithRoot:home    title:@"Home"     symbol:@"house.fill"]];
    if (pkgRoot) [tabs addObject:[self cy_tabNavWithRoot:pkgRoot title:@"Packages" symbol:@"shippingbox.fill"]];
    if (repotweaks_sources_enabled()) [tabs addObject:self.sourcesNav];
    if (logRoot) [tabs addObject:[self cy_tabNavWithRoot:logRoot title:@"Log"      symbol:@"terminal"]];
    if (setRoot) [tabs addObject:[self cy_tabNavWithRoot:setRoot title:@"Settings" symbol:@"gear"]];

    [self setViewControllers:tabs animated:NO];
    self.selectedIndex = 0;
}

#pragma mark - Landscape

- (BOOL)usesSideBar
{
    if (@available(iOS 26.0, *)) {
        return self.traitCollection.userInterfaceIdiom == UIUserInterfaceIdiomPhone &&
               self.traitCollection.verticalSizeClass == UIUserInterfaceSizeClassCompact;
    }
    return NO;
}

- (void)viewWillLayoutSubviews
{
    [super viewWillLayoutSubviews];
    if (@available(iOS 26.0, *)) [self layoutSideBar];
}

- (void)setSelectedIndex:(NSUInteger)selectedIndex
{
    [super setSelectedIndex:selectedIndex];
    if (@available(iOS 26.0, *)) [self refreshSideBar];
}

- (void)setSelectedViewController:(UIViewController *)selectedViewController
{
    [super setSelectedViewController:selectedViewController];
    if (@available(iOS 26.0, *)) [self refreshSideBar];
}

- (void)layoutSideBar API_AVAILABLE(ios(26.0))
{
    BOOL side = [self usesSideBar];
    if (!side && !self.sideBar) return;
    if (!self.sideBar) {
        self.sideBar = [[SideTabBar alloc] init];
        self.sideBar.hidden = YES;
        __weak typeof(self) weakSelf = self;
        self.sideBar.onSelect = ^(NSUInteger index) { [weakSelf selectFromSideBar:index]; };
        self.sideBar.onQueueTap = ^{ [weakSelf showQueueReview]; };
        [self.view addSubview:self.sideBar];
    }
    BOOL changed = self.sideBar.hidden == side;
    if (changed) {
        self.sideBar.hidden = !side;
        self.tabBarHidden = side;
        [self refreshChildInsetsAnimated:NO];
    }

    UIEdgeInsets insets = UIEdgeInsetsZero;
    if (side) {
        // Landscape left has the camera at the right, landscape right at the left.
        BOOL onLeft = self.view.window.windowScene.effectiveGeometry.interfaceOrientation == UIInterfaceOrientationLandscapeLeft;
        if (changed || CGRectGetHeight(self.sideBar.frame) != CGRectGetHeight(self.view.bounds)) {
            // The phone's turn is an animation, with a layout or two before the
            // last one: be in place first, then fade in.
            [UIView performWithoutAnimation:^{
                [self refreshSideBar];
                [self.sideBar placeInBounds:self.view.bounds onLeft:onLeft];
                [self.sideBar layoutIfNeeded];
                self.sideBar.alpha = 0.0;
            }];
            self.sideBar.alpha = 1.0;
        } else {
            [self.sideBar placeInBounds:self.view.bounds onLeft:onLeft];
        }
        UIEdgeInsets safe = self.view.safeAreaInsets;
        if (onLeft) insets.left = MAX(0.0, SideTabBar.occupiedWidth - safe.left);
        else insets.right = MAX(0.0, SideTabBar.occupiedWidth - safe.right);
    }
    for (UIViewController *tab in self.viewControllers)
        if (!UIEdgeInsetsEqualToEdgeInsets(tab.additionalSafeAreaInsets, insets)) tab.additionalSafeAreaInsets = insets;
}

- (void)refreshSideBar API_AVAILABLE(ios(26.0))
{
    if (!self.sideBar || self.sideBar.hidden) return;
    [self.sideBar showItems:[self.viewControllers valueForKey:@"tabBarItem"] selectedIndex:self.selectedIndex];
}

// Tapping the tab that is open goes back to its first screen, and there to the
// top, as in the tab bar.
- (void)selectFromSideBar:(NSUInteger)index
{
    if (index >= self.viewControllers.count) return;
    if (index != self.selectedIndex) {
        self.selectedIndex = index;
        return;
    }
    UINavigationController *tab = self.viewControllers[index];
    if (![tab isKindOfClass:UINavigationController.class]) return;
    if (tab.viewControllers.count > 1) {
        [tab popToRootViewControllerAnimated:YES];
        return;
    }
    UIScrollView *content = CYMainScrollView(tab.topViewController);
    [content setContentOffset:CGPointMake(content.contentOffset.x, -content.adjustedContentInset.top) animated:YES];
}

- (void)viewDidLayoutSubviews
{
    [super viewDidLayoutSubviews];
    [self installPopupBarConstraintsIfReady];
    [self updatePopupBarBottomOffset];
    if (self.popupBar.superview == self.view) [self.view bringSubviewToFront:self.popupBar];
}

- (void)dealloc
{
    [self.sourcesRefreshTimer invalidate];
    [[NSNotificationCenter defaultCenter] removeObserver:self];
}

- (BOOL)view:(UIView *)view sharesHierarchyWithView:(UIView *)otherView
{
    if (!view || !otherView) return NO;
    for (UIView *ancestor = view; ancestor; ancestor = ancestor.superview) {
        if ([otherView isDescendantOfView:ancestor]) return YES;
    }
    return NO;
}

- (void)installPopupBarConstraintsIfReady
{
    if (@available(iOS 26.0, *)) return;
    if (self.popupBarConstraints.count > 0) return;

    self.popupBarBottomConstraint =
        [self.popupBar.bottomAnchor constraintEqualToAnchor:self.view.bottomAnchor constant:-kPopupGap];

    self.popupBarConstraints = @[
        [self.popupBar.leadingAnchor  constraintEqualToAnchor:self.view.safeAreaLayoutGuide.leadingAnchor  constant:12.0],
        [self.popupBar.trailingAnchor constraintEqualToAnchor:self.view.safeAreaLayoutGuide.trailingAnchor constant:-12.0],
        self.popupBarBottomConstraint,
        [self.popupBar.heightAnchor   constraintEqualToConstant:kPopupHeight],
    ];
    [NSLayoutConstraint activateConstraints:self.popupBarConstraints];
    [self updatePopupBarBottomOffset];
}

// Keep the popup bar visible across both classic bottom-tab layouts and
// foldable/top/floating tab bar layouts (e.g. iPhone Duo on iOS 27), where
// anchoring directly to tabBar.topAnchor can push the bar off the top edge.
- (void)updatePopupBarBottomOffset
{
    if (!self.popupBarBottomConstraint || !self.isViewLoaded) return;

    CGFloat viewHeight = CGRectGetHeight(self.view.bounds);
    CGFloat bottomInset = self.view.safeAreaInsets.bottom;
    CGFloat offset = bottomInset + kPopupGap;

    if (self.tabBar && !self.tabBar.hidden && self.tabBar.alpha > 0.01 &&
        [self view:self.popupBar sharesHierarchyWithView:self.tabBar]) {
        CGRect tabFrame = [self.tabBar convertRect:self.tabBar.bounds toView:self.view];
        if (CGRectGetHeight(tabFrame) > 0 && CGRectGetHeight(tabFrame) < viewHeight * 0.5 &&
            CGRectGetMinY(tabFrame) > viewHeight * 0.5) {
            offset = MAX(offset, (viewHeight - CGRectGetMinY(tabFrame)) + kPopupGap);
        }
    }

    CGFloat targetConstant = -offset;
    if (fabs(self.popupBarBottomConstraint.constant - targetConstant) > 0.5) {
        self.popupBarBottomConstraint.constant = targetConstant;
    }
}

- (void)viewWillAppear:(BOOL)animated
{
    [super viewWillAppear:animated];
    [self.popupBar refreshFromQueueAnimated:NO];
    [self refreshChildInsetsAnimated:NO];
    [self updateSourcesBadge];
}

- (void)setViewControllers:(NSArray<UIViewController *> *)viewControllers animated:(BOOL)animated
{
    [super setViewControllers:viewControllers animated:animated];
    [self refreshChildInsetsAnimated:NO];
    if (@available(iOS 26.0, *)) [self refreshSideBar];
    [self.viewIfLoaded setNeedsLayout];
}

#pragma mark - Popup inset propagation

- (void)setPopupBarSuppressed:(BOOL)suppressed
{
    if (self.popupBar.suppressed == suppressed) return;
    self.popupBar.suppressed = suppressed;
    [self refreshChildInsetsAnimated:YES];
}

- (void)queueDidChange:(NSNotification *)note
{
    [self updatePopupBarBottomOffset];
    if (self.popupBar.superview == self.view) [self.view bringSubviewToFront:self.popupBar];
    if (!self.queueSheet.presentingViewController &&
        (![self queueSheetIsRunning] ||
         ([note.name isEqualToString:kSettingsActionsDidCompleteNotification] && !settings_run_in_flight()))) {
        self.queueSheet = nil;
    }
    [self refreshChildInsetsAnimated:YES];
    if ([note.name isEqualToString:kSettingsActionsDidCompleteNotification]) {
        [self updateSourcesBadge];
        // The bar looks at the queue once more then, too.
        dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(0.5 * NSEC_PER_SEC)), dispatch_get_main_queue(), ^{
            [self refreshChildInsetsAnimated:YES];
        });
    }
}

- (void)refreshChildInsetsAnimated:(BOOL)animated
{
    // A run whose sheet was closed can be opened again from there.
    BOOL running = [self queueSheetIsRunning];
    NSInteger count = [PackageQueue sharedQueue].pendingCount;
    BOOL visible = !self.popupBar.suppressed && (count > 0 || running);
    self.popupBar.running = running;
    if (@available(iOS 26.0, *)) {
        BOOL side = [self usesSideBar];
        [self.sideBar showQueueCount:visible && side ? count : 0 running:visible && side && running animated:animated];
        visible = visible && !side;
        // The system makes room for an accessory itself.
        if (!self.popupAccessory || visible == (self.bottomAccessory != nil)) return;
        [self setBottomAccessory:visible ? self.popupAccessory : nil animated:animated];
        return;
    }
    UIEdgeInsets insets = UIEdgeInsetsZero;
    if (visible) {
        insets.bottom = kPopupHeight + kPopupGap + kPopupPadding;
    }
    void (^apply)(void) = ^{
        for (UIViewController *vc in self.viewControllers) {
            vc.additionalSafeAreaInsets = insets;
        }
    };
    if (animated) {
        [UIView animateWithDuration:0.25 animations:apply];
    } else {
        apply();
    }
}

- (void)sourcesDidRefresh:(NSNotification *)note
{
    [self updateSourcesBadge];
}

- (void)repoSourcesEnabledDidChange:(NSNotification *)note
{
    BOOL enabled = repotweaks_sources_enabled();
    if (!enabled) {
        // Repo packages are no longer listed, so nothing queued for them
        // should be applied either.
        PackageQueue *queue = [PackageQueue sharedQueue];
        NSArray<Package *> *queued = [queue.queuedInstalls arrayByAddingObjectsFromArray:queue.queuedUninstalls];
        for (Package *pkg in queued) {
            if (pkg.kind == PackageInstallKindRepoTweak) [queue removePackage:pkg];
        }
    }
    [self updateSourcesTabVisibility];
    [self updateSourcesBadge];
    if (enabled) [self refreshSourcesIfNeeded];
}

- (void)updateSourcesTabVisibility
{
    if (!self.sourcesNav) return;
    BOOL enabled = repotweaks_sources_enabled();
    NSMutableArray<UIViewController *> *tabs = [self.viewControllers mutableCopy];
    BOOL present = [tabs containsObject:self.sourcesNav];
    if (enabled == present) return;

    UIViewController *selected = self.selectedViewController;
    if (enabled) {
        // Back to its usual place, right after Packages.
        NSUInteger insertAt = 1;
        for (NSUInteger i = 0; i < tabs.count; i++) {
            if (CyanideStringMatchesEnglish(tabs[i].tabBarItem.title, @"Packages")) { insertAt = i + 1; break; }
        }
        [tabs insertObject:self.sourcesNav atIndex:MIN(insertAt, tabs.count)];
    } else {
        [tabs removeObject:self.sourcesNav];
        if (selected == self.sourcesNav) selected = tabs.firstObject;
    }
    [self setViewControllers:tabs animated:NO];
    if (selected) self.selectedViewController = selected;
}

// Runs in the background without a notice. The Sources tab shows its progress
// and marks the sources that failed.
- (void)refreshSourcesIfNeeded
{
    if (!repotweaks_sources_enabled()) return;
    NSUserDefaults *d = [NSUserDefaults standardUserDefaults];
    NSTimeInterval last = [d doubleForKey:kSourcesLastRefreshKey];
    NSTimeInterval now = [[NSDate date] timeIntervalSince1970];
    if (last > 0 && (now - last) < kSourcesRefreshInterval) return;

    repotweaks_refresh_all_sources(^(RepoTweaksRefreshStatus status, NSArray<NSString *> *messages) {
        (void)messages;
        // A partial refresh still counts: retrying at every launch would not
        // help a source that is down for good.
        if (status != RepoTweaksRefreshStatusFailure) {
            NSUserDefaults *dd = [NSUserDefaults standardUserDefaults];
            [dd setDouble:[[NSDate date] timeIntervalSince1970] forKey:kSourcesLastRefreshKey];
            [dd synchronize];
        }
    });
}

- (void)updateSourcesBadge
{
    // These updates belong to tweaks imported from source repos, which are
    // browsed and managed in the Sources tab; the Packages list no longer shows
    // them, so the count rides on Sources instead.
    NSUInteger count = repotweaks_available_update_count();
    NSString *badge = count > 0 ? [NSString stringWithFormat:@"%lu", (unsigned long)count] : nil;
    for (UIViewController *vc in self.viewControllers) {
        if (CyanideStringMatchesEnglish(vc.tabBarItem.title, @"Sources")) {
            vc.tabBarItem.badgeValue = badge;
            break;
        }
    }
    if (@available(iOS 26.0, *)) [self refreshSideBar];
}

// The bar opens into a sheet with the queue, and the run goes on in that sheet.
// Closed during a run, the same sheet comes back.
- (void)showQueueReview
{
    if (self.presentedViewController) return;
    if (![self queueSheetIsRunning]) {
        UINavigationController *sheet =
            [[CYNavigationController alloc] init];
        sheet.viewControllers = @[[[QueueReviewViewController alloc] init]];
        sheet.modalPresentationStyle = UIModalPresentationPageSheet;
        if (@available(iOS 18.0, *)) {
            __weak typeof(self) weakSelf = self;
            sheet.preferredTransition = [UIViewControllerTransition zoomWithOptions:nil
                sourceViewProvider:^UIView *(UIZoomTransitionSourceViewProviderContext *context) {
                    UIView *bar = weakSelf.popupBar;
                    if (@available(iOS 26.0, *)) {
                        if ([weakSelf usesSideBar]) bar = weakSelf.sideBar.queueBubble;
                    }
                    return bar.window && !bar.hidden ? bar : nil;
                }];
        }
        self.queueSheet = sheet;
    }
    [self presentViewController:self.queueSheet animated:YES completion:nil];
}

- (BOOL)queueSheetIsRunning
{
    UIViewController *top = self.queueSheet.topViewController;
    return [top isKindOfClass:InstallProgressViewController.class] &&
           !((InstallProgressViewController *)top).completed;
}

@end
