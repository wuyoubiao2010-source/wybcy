//
//  DaemonsViewController.m
//  Cyanide
//

#import "DaemonsViewController.h"
#import "SettingsViewController.h"
#import "Localization/CyanideLanguage.h"
#import "tweaks/daemon_catalog.h"
#import "kexploit/persistence.h"
#import "installer/MainTabBarController.h"

// The pending-changes popup bar is hosted by the tab bar controller above
// pushed content; hide it while this screen is on top, as the Process Viewer
// and File Browser do. Each screen re-asserts it on appear, so a push between
// screens that all hide it keeps it hidden.
static void daemons_suppress_popup_bar(UIViewController *vc, BOOL suppressed)
{
    UITabBarController *tbc = vc.tabBarController;
    if ([tbc isKindOfClass:MainTabBarController.class])
        [(MainTabBarController *)tbc setPopupBarSuppressed:suppressed];
}

// Boot session in which the last change was saved: until the next restart
// the screen reminds the user that changes are pending.
static NSString * const kDaemonsChangedBootKey = @"DaemonsChangedBootUUID";

// The catalog version whose brick warning the user acknowledged. Bump
// kDaemonsWarningVersion when the list gets riskier, to warn again.
static NSString * const kDaemonsWarningAcceptedKey = @"DaemonsWarningAcceptedVersion";
static const NSInteger kDaemonsWarningVersion = 1;
// Shows the advanced groups (services other parts of iOS rely on).
static NSString * const kDaemonsShowAdvancedKey = @"DaemonsShowAdvanced";

static BOOL daemons_restart_pending(void)
{
    NSString *saved = [NSUserDefaults.standardUserDefaults stringForKey:kDaemonsChangedBootKey];
    NSString *boot = krw_persistence_current_boot_uuid();
    return saved.length && boot.length && [saved isEqualToString:boot];
}

// Labels changed during the current boot: for them, a running process is
// expected until the restart; for the others, a disabled daemon that runs
// means the disable didn't take effect.
static NSString * const kDaemonsChangedLabelsKey = @"DaemonsChangedLabels";   // @{ boot, labels }

// The read/write helpers return this when the actions lock is held (for
// example by a Terminus run or a queued follow-up run). It is transient: the
// controller waits for the lock to clear and retries, instead of presenting a
// dead-end error that leaves the switches disabled.
static NSString * const kDaemonsBusyMessage =
    @"Another action is already running. Try again when it has finished.";
// Poll the shared lock check every 0.5 s for up to two minutes. The actions
// completion notification usually retries sooner; this also covers tool
// actions (File Browser unlock, Supervision, and so on) that do not post it.
static const NSUInteger kDaemonsBusyRetryLimit = 240;

static NSSet<NSString *> *daemons_changed_this_boot(void)
{
    NSDictionary *d = [NSUserDefaults.standardUserDefaults dictionaryForKey:kDaemonsChangedLabelsKey];
    NSString *boot = krw_persistence_current_boot_uuid();
    if (!boot.length || ![d[@"boot"] isEqual:boot] || ![d[@"labels"] isKindOfClass:NSArray.class]) return [NSSet set];
    return [NSSet setWithArray:d[@"labels"]];
}

static void daemons_note_change(NSArray<NSString *> *labels)
{
    NSString *boot = krw_persistence_current_boot_uuid();
    if (!boot.length) return;
    [NSUserDefaults.standardUserDefaults setObject:boot forKey:kDaemonsChangedBootKey];
    NSMutableSet *all = [daemons_changed_this_boot() mutableCopy];
    [all addObjectsFromArray:labels];
    [NSUserDefaults.standardUserDefaults setObject:@{ @"boot": boot, @"labels": all.allObjects }
                                            forKey:kDaemonsChangedLabelsKey];
}

// iOS 27 force-enables some jobs (DisableAllowed=false in the per-board
// jetsam properties). They cannot be switched off, so a switch that wrote
// them would only claim success. Keep them visible where a group is still
// useful, but never offer them as disableable.
static NSArray<NSString *> *daemons_offered_labels(CYDaemonGroup *group)
{
    NSMutableArray<NSString *> *out = [NSMutableArray arrayWithCapacity:group.labels.count];
    for (NSString *label in group.labels) {
        if (!daemon_catalog_label_is_force_enabled(label)) [out addObject:label];
    }
    return out;
}

static NSArray<NSString *> *daemons_force_enabled_labels(CYDaemonGroup *group)
{
    NSMutableArray<NSString *> *out = [NSMutableArray array];
    for (NSString *label in group.labels) {
        if (daemon_catalog_label_is_force_enabled(label)) [out addObject:label];
    }
    return out;
}

static void daemons_invalidate_snapshot(NSDictionary * __strong *disabled,
                                         NSDictionary * __strong *running,
                                         NSMutableDictionary *staged,
                                         NSString * __strong *status,
                                         NSString *message)
{
    *disabled = nil;
    *running = nil;
    [staged removeAllObjects];
    *status = message.length ? message : @"The list of disabled daemons could not be read. Check the log.";
}

@class DaemonGroupViewController;

@interface DaemonsViewController ()
@property (nonatomic, copy) NSDictionary *disabled;   // nil until loaded
@property (nonatomic, copy) NSDictionary *running;    // label -> @{ name, pid? }; nil if unknown
// Switch changes not saved yet: label -> @YES (disable) / @NO (enable), only
// where that differs from disabled.plist. Written on Save.
@property (nonatomic, strong) NSMutableDictionary<NSString *, NSNumber *> *staged;
@property (nonatomic, assign) BOOL busy;
@property (nonatomic, assign) BOOL snapshotValid;
// A read collided with another action. Reload automatically when it ends.
@property (nonatomic, assign) BOOL waitingForAction;
@property (nonatomic, assign) NSUInteger actionWaitAttempts;
- (void)setLabels:(NSArray<NSString *> *)labels disabled:(BOOL)disable from:(UIViewController *)presenter;
- (BOOL)isLabelDisabled:(NSString *)label;
- (BOOL)willBeDisabled:(NSString *)label;
- (BOOL)isLabelMissing:(NSString *)label;
- (BOOL)warningAccepted;
- (NSString *)statusForLabel:(NSString *)label warning:(BOOL *)warning;
- (void)actionsDidComplete:(NSNotification *)note;
- (void)retryReadWhenActionFinishes;
@end

#pragma mark - One group

@interface DaemonGroupViewController : UITableViewController
@property (nonatomic, strong) CYDaemonGroup *group;
@property (nonatomic, weak) DaemonsViewController *owner;
@end

@implementation DaemonGroupViewController

- (NSString *)warning
{
    NSMutableArray<NSString *> *parts = [NSMutableArray array];
    if (self.group.caution) [parts addObject:CyanideLocalized(self.group.caution)];
    NSArray<NSString *> *forced = daemons_force_enabled_labels(self.group);
    if (forced.count)
        [parts addObject:[NSString stringWithFormat:
            CyanideLocalized(@"This iOS version force-enables %@: launchd starts them even when disabled.plist lists them. "
            @"They cannot be turned off and are not offered here."),
            [forced componentsJoinedByString:@", "]]];
    return [parts componentsJoinedByString:@"\n"];
}

- (void)viewDidLoad
{
    [super viewDidLoad];
    CYShowNotice(self.tableView, [self warning]);
    self.title = self.group.title;
}

- (void)viewWillAppear:(BOOL)animated
{
    [super viewWillAppear:animated];
    daemons_suppress_popup_bar(self, YES);
}

- (void)viewWillDisappear:(BOOL)animated
{
    [super viewWillDisappear:animated];
    daemons_suppress_popup_bar(self, NO);
}

- (NSInteger)tableView:(UITableView *)tableView numberOfRowsInSection:(NSInteger)section
{
    return (NSInteger)self.group.labels.count;
}

- (NSString *)tableView:(UITableView *)tableView titleForFooterInSection:(NSInteger)section
{
    return [CyanideLocalized(self.group.summary) stringByAppendingString:CyanideLocalized(@"\n\nSwitched on means the daemon may run. Changes are written when you tap Save and take effect after a restart. "
                                      @"Most daemons only run while something needs them, so “not running” doesn't mean disabled. "
                                      @"Pull down on the list to refresh.")];
}

- (UITableViewCell *)tableView:(UITableView *)tableView cellForRowAtIndexPath:(NSIndexPath *)indexPath
{
    UITableViewCell *cell = [tableView dequeueReusableCellWithIdentifier:@"label"];
    if (!cell) cell = [[UITableViewCell alloc] initWithStyle:UITableViewCellStyleSubtitle reuseIdentifier:@"label"];
    NSString *label = self.group.labels[(NSUInteger)indexPath.row];
    UIListContentConfiguration *c = [UIListContentConfiguration subtitleCellConfiguration];
    c.text = label;
    c.textProperties.font = [UIFont monospacedSystemFontOfSize:13 weight:UIFontWeightRegular];
    c.textProperties.adjustsFontSizeToFitWidth = YES;
    c.textProperties.minimumScaleFactor = 0.7;
    c.textProperties.numberOfLines = 1;
    BOOL warning = NO;
    c.secondaryText = [self.owner statusForLabel:label warning:&warning];
    c.secondaryTextProperties.color = warning ? UIColor.systemOrangeColor : UIColor.secondaryLabelColor;
    c.secondaryTextProperties.numberOfLines = 0;
    cell.contentConfiguration = c;
    cell.selectionStyle = UITableViewCellSelectionStyleNone;
    UISwitch *sw = [UISwitch new];
    sw.on = ![self.owner willBeDisabled:label];
    BOOL forced = daemon_catalog_label_is_force_enabled(label);
    // A force-enabled label that an older build saved as disabled can still be
    // switched on, which removes the stale entry (launchd ignored it anyway).
    BOOL cleanupOnly = forced && [self.owner isLabelDisabled:label];
    sw.enabled = self.owner.snapshotValid && self.owner.disabled && !self.owner.busy &&
                 (cleanupOnly || (!forced &&
                  !([self.owner isLabelMissing:label] && ![self.owner isLabelDisabled:label])));
    __weak typeof(self) weakSelf = self;
    [sw addAction:[UIAction actionWithHandler:^(UIAction *a) {
        typeof(self) me = weakSelf;
        BOOL on = ((UISwitch *)a.sender).isOn;
        [me.owner setLabels:@[ label ] disabled:!on from:me];
    }] forControlEvents:UIControlEventValueChanged];
    cell.accessoryView = sw;
    return cell;
}

@end

#pragma mark - All groups

@implementation DaemonsViewController

- (instancetype)init
{
    return [super initWithStyle:UITableViewStyleInsetGrouped];
}

- (void)viewDidLoad
{
    [super viewDidLoad];
    self.title = @"Daemon Manager";
    self.staged = [NSMutableDictionary dictionary];
    self.navigationItem.rightBarButtonItem =
        [[UIBarButtonItem alloc] initWithBarButtonSystemItem:UIBarButtonSystemItemSave
                                                      target:self action:@selector(confirmSave)];
    self.refreshControl = [UIRefreshControl new];
    [self.refreshControl addTarget:self action:@selector(pullToRefresh) forControlEvents:UIControlEventValueChanged];
    self.status = @"Reading disabled daemons…";
    [[NSNotificationCenter defaultCenter] addObserver:self
                                             selector:@selector(actionsDidComplete:)
                                                 name:kSettingsActionsDidCompleteNotification
                                               object:nil];
    [self loadAllowingFullExploit:NO];
}

- (void)viewWillAppear:(BOOL)animated
{
    [super viewWillAppear:animated];
    daemons_suppress_popup_bar(self, YES);
    [self.tableView reloadData];   // a group screen may have changed something
    [self updateInteractivePopGesture];
    // A wait paused while the screen was off-screen; resume it now.
    if (self.waitingForAction && !self.busy && !self.snapshotValid) {
        self.actionWaitAttempts = 0;
        [self retryReadWhenActionFinishes];
    }
}

- (void)viewWillDisappear:(BOOL)animated
{
    [super viewWillDisappear:animated];
    daemons_suppress_popup_bar(self, NO);
    // The recognizer belongs to the shared navigation controller (and may be
    // used by a pushed group screen): never leave it disabled after this VC.
    self.navigationController.interactivePopGestureRecognizer.enabled = YES;
}

// Unsaved daemon changes have no confirmation on the edge-swipe path; the
// Discard/Back substitution only covers the bar button. Disable the shared
// interactive pop only while this controller is the visible one; a pushed
// group screen keeps its own swipe-back (which returns here, changes intact).
- (void)updateInteractivePopGesture
{
    if (self.navigationController.topViewController != self) return;
    UIGestureRecognizer *pop = self.navigationController.interactivePopGestureRecognizer;
    if (pop) pop.enabled = self.staged.count == 0;
}

- (void)viewDidAppear:(BOOL)animated
{
    [super viewDidAppear:animated];
    [self showWarningIfNeeded];
}

// Once, before anything can be changed: a daemon entry applies at every boot,
// and one that stops iOS from booting can't be undone from Cyanide.
- (void)showWarningIfNeeded
{
    if (self.warningAccepted) return;
    if (self.presentedViewController) return;
    UIAlertController *ac = [UIAlertController
        alertControllerWithTitle:@"Disabling Daemons Can Brick Your Device"
                         message:@"Turning off system daemons changes how iOS starts, at every boot. The services listed here are "
                                 @"widely disabled without problems, but that isn't guaranteed for every iOS version and device.\n\n"
                                 @"If iOS can't finish starting, Cyanide can't undo the change. Only a restore fixes it: it "
                                 @"erases the device unless you have a backup, and it installs the newest iOS, which Cyanide "
                                 @"most likely doesn't support.\n\n"
                                 @"Back up first, change one thing at a time and restart to check it before the next."
                  preferredStyle:UIAlertControllerStyleAlert];
    __weak typeof(self) weakSelf = self;
    [ac addAction:[UIAlertAction actionWithTitle:@"Cancel" style:UIAlertActionStyleCancel handler:^(UIAlertAction *a) {
        [weakSelf.navigationController popViewControllerAnimated:YES];
    }]];
    [ac addAction:[UIAlertAction actionWithTitle:@"I Understand" style:UIAlertActionStyleDestructive handler:^(UIAlertAction *a) {
        [NSUserDefaults.standardUserDefaults setInteger:kDaemonsWarningVersion forKey:kDaemonsWarningAcceptedKey];
        [weakSelf refreshUI];
    }]];
    [self presentViewController:ac animated:YES completion:nil];
}

- (BOOL)warningAccepted
{
    return [NSUserDefaults.standardUserDefaults integerForKey:kDaemonsWarningAcceptedKey] >= kDaemonsWarningVersion;
}

// Not a launchd job on this iOS version (only known when the job cache was read).
- (BOOL)isLabelMissing:(NSString *)label
{
    return [self.running[label][@"missing"] boolValue];
}

- (void)pullToRefresh
{
    [self.refreshControl endRefreshing];
    self.actionWaitAttempts = 0;
    [self loadAllowingFullExploit:NO];
}

- (BOOL)isLabelDisabled:(NSString *)label
{
    return [self.disabled[label] boolValue];
}

// What the switch shows: the saved state, or the unsaved change.
- (BOOL)willBeDisabled:(NSString *)label
{
    NSNumber *v = self.staged[label];
    return v != nil ? v.boolValue : [self isLabelDisabled:label];
}

// "tipsd · Running · PID 412", plus what to expect: a daemon disabled in an
// earlier boot that still runs means the disable didn't take effect.
- (NSString *)statusForLabel:(NSString *)label warning:(BOOL *)warning
{
    *warning = NO;
    NSString *status = [self runningStatusForLabel:label warning:warning];
    NSNumber *v = self.staged[label];
    if (v != nil) status = [status stringByAppendingString:CyanideLocalized(v.boolValue ? @" · disabled when you save" : @" · enabled when you save")];
    return status;
}

- (NSString *)runningStatusForLabel:(NSString *)label warning:(BOOL *)warning
{
    NSString *status = [self baseRunningStatusForLabel:label warning:warning];
    if (daemon_catalog_label_is_force_enabled(label))
        status = [status stringByAppendingString:CyanideLocalized(@" · force-enabled by this iOS (cannot be disabled)")];
    return status;
}

- (NSString *)baseRunningStatusForLabel:(NSString *)label warning:(BOOL *)warning
{
    NSDictionary *info = self.running[label];
    NSString *name = info[@"name"] ?: daemon_catalog_executable_guess(label);
    if (!self.running) return [name stringByAppendingString:CyanideLocalized(@" · status unknown")];
    if (daemon_catalog_is_legacy_label(label))
        return [name stringByAppendingString:CyanideLocalized(@" · legacy disabled entry; job presence not checked")];
    if ([info[@"missing"] boolValue]) return [name stringByAppendingString:CyanideLocalized(@" · not a job on this iOS version")];
    if ([info[@"unknown"] boolValue]) return [name stringByAppendingString:CyanideLocalized(@" · status unknown")];
    NSNumber *pid = info[@"pid"];
    NSNumber *shared = info[@"shared"];
    BOOL off = [self isLabelDisabled:label];
    // One process for several jobs: which job runs it is unknown.
    if (shared != nil)
        return pid != nil ? [NSString stringWithFormat:CyanideLocalized(@"%@ · Running · PID %@ · shared by %@ jobs"), name, pid, shared]
                          : [NSString stringWithFormat:CyanideLocalized(@"%@ · Not running · shared by %@ jobs"), name, shared];
    BOOL changed = [daemons_changed_this_boot() containsObject:label];
    if (pid != nil && off && changed)
        return [NSString stringWithFormat:CyanideLocalized(@"%@ · Running · PID %@ · stops after restart"), name, pid];
    if (pid != nil && off) {
        *warning = YES;
        return [NSString stringWithFormat:CyanideLocalized(@"%@ · Running · PID %@ · still running although disabled"), name, pid];
    }
    if (pid != nil) return [NSString stringWithFormat:CyanideLocalized(@"%@ · Running · PID %@"), name, pid];
    if (off) return [name stringByAppendingString:CyanideLocalized(@" · Not running")];
    if (changed) return [name stringByAppendingString:CyanideLocalized(@" · Not running · can start again after restart")];
    return [name stringByAppendingString:CyanideLocalized(@" · Not running (starts when needed)")];
}

- (void)refreshUI
{
    BOOL dirty = self.staged.count > 0;
    self.navigationItem.rightBarButtonItem.enabled = self.snapshotValid && !self.busy && dirty;
    // Unsaved changes: Discard replaces Back, so they aren't lost by accident.
    self.navigationItem.hidesBackButton = dirty;
    self.navigationItem.leftBarButtonItem = dirty
        ? [[UIBarButtonItem alloc] initWithTitle:@"Discard" style:UIBarButtonItemStylePlain
                                          target:self action:@selector(discardChanges)]
        : nil;
    self.navigationItem.leftBarButtonItem.enabled = !self.busy;
    [self updateInteractivePopGesture];
    [self.tableView reloadData];
    for (UIViewController *vc in self.navigationController.viewControllers)
        if ([vc isKindOfClass:DaemonGroupViewController.class]) [((UITableViewController *)vc).tableView reloadData];
}

#pragma mark Loading and saving

- (void)loadAllowingFullExploit:(BOOL)allowFullExploit
{
    if (self.busy) return;
    self.busy = YES;
    [self refreshUI];
    __weak typeof(self) weakSelf = self;
    settings_daemons_read_async(allowFullExploit, ^(NSDictionary *disabled, NSDictionary *running, NSString *message) {
        typeof(self) me = weakSelf;
        if (!me) return;
        me.busy = NO;
        if (disabled) {
            me.disabled = disabled;
            me.running = running;
            me.status = nil;
            me.snapshotValid = YES;
            me.waitingForAction = NO;
            me.actionWaitAttempts = 0;
        } else if ([message isEqualToString:kDaemonsBusyMessage]) {
            // Keep a previously loaded list and any unsaved switches. The
            // read itself is safe to repeat once the other action has ended.
            me.waitingForAction = YES;
            if (!me.snapshotValid) me.status = @"Another action is finishing — reading the list automatically…";
            [me refreshUI];
            [me retryReadWhenActionFinishes];
            return;
        } else {
            me.waitingForAction = NO;
            me.actionWaitAttempts = 0;
            NSDictionary *failedDisabled = me.disabled;
            NSDictionary *failedRunning = me.running;
            NSString *failureStatus = nil;
            daemons_invalidate_snapshot(&failedDisabled, &failedRunning, me.staged, &failureStatus, message);
            me.disabled = failedDisabled;
            me.running = failedRunning;
            me.problem = failureStatus;
            me.snapshotValid = NO;
        }
        [me refreshUI];
        if (!disabled) [me handleFailure:message retry:^{ [weakSelf loadAllowingFullExploit:NO]; } from:me];
    });
}

- (void)actionsDidComplete:(NSNotification *)note
{
    (void)note;
    if (!self.waitingForAction || self.busy || self.snapshotValid) return;
    if (self.viewIfLoaded.window && !settings_action_in_flight()) {
        self.actionWaitAttempts = 0;
        [self loadAllowingFullExploit:NO];
    }
}

- (void)retryReadWhenActionFinishes
{
    if (!self.waitingForAction || self.busy || self.snapshotValid) return;
    if (!self.viewIfLoaded.window) return;   // viewWillAppear resumes the wait
    if (self.actionWaitAttempts >= kDaemonsBusyRetryLimit) {
        self.waitingForAction = NO;
        self.problem = @"Another action is still running. Pull down to refresh when it has finished.";
        [self refreshUI];
        return;
    }
    self.actionWaitAttempts++;
    __weak typeof(self) weakSelf = self;
    dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(0.5 * NSEC_PER_SEC)),
                   dispatch_get_main_queue(), ^{
        typeof(self) me = weakSelf;
        if (!me || !me.waitingForAction || me.busy || me.snapshotValid) return;
        if (!me.viewIfLoaded.window) return;
        if (settings_action_in_flight()) {
            [me retryReadWhenActionFinishes];
            return;
        }
        [me loadAllowingFullExploit:NO];
    });
}

- (void)setLabels:(NSArray<NSString *> *)labels disabled:(BOOL)disable from:(UIViewController *)presenter
{
    if (disable && !self.warningAccepted) { [self refreshUI]; [self showWarningIfNeeded]; return; }
    if (self.busy || !self.snapshotValid || !self.disabled) { [self refreshUI]; return; }
    for (NSString *label in labels) {
        if (disable && [self isLabelMissing:label] && ![self isLabelDisabled:label]) continue;   // nothing to disable
        // Legacy labels are enable-only; one staged disable would make the
        // whole Save fail (launchd_disabled_apply refuses the batch).
        if (!daemon_catalog_change_is_allowed(label, disable)) continue;
        if (disable == [self isLabelDisabled:label]) [self.staged removeObjectForKey:label];
        else self.staged[label] = @(disable);
    }
    [self refreshUI];
}

- (void)discardChanges
{
    [self.staged removeAllObjects];
    [self refreshUI];
}

// One confirmation for everything: what changes, and the warning of every
// group with one that gets disabled.
- (void)confirmSave
{
    if (!self.staged.count || self.busy) return;
    NSUInteger off = 0, on = 0;
    NSMutableArray<NSString *> *cautions = [NSMutableArray array];
    for (NSString *label in self.staged) self.staged[label].boolValue ? off++ : on++;
    for (CYDaemonGroup *g in daemon_catalog_groups()) {
        if (!g.caution) continue;
        for (NSString *label in g.labels) {
            if ([self.staged[label] boolValue]) { [cautions addObject:[NSString stringWithFormat:@"%@: %@", CyanideLocalized(g.title), CyanideLocalized(g.caution)]]; break; }
        }
    }
    NSMutableArray *parts = [NSMutableArray array];
    if (off) [parts addObject:CyanideLocalized([NSString stringWithFormat:@"%lu daemon%@ will be disabled", (unsigned long)off, off == 1 ? @"" : @"s"])];
    if (on) [parts addObject:CyanideLocalized([NSString stringWithFormat:@"%lu will be enabled", (unsigned long)on])];
    NSString *message = [[parts componentsJoinedByString:@", "] stringByAppendingString:CyanideLocalized(@" after the next restart.")];
    if (cautions.count) message = [message stringByAppendingFormat:@"\n\n%@", [cautions componentsJoinedByString:@"\n\n"]];
    UIAlertController *ac = [UIAlertController alertControllerWithTitle:@"Save Changes?" message:message
                                                         preferredStyle:UIAlertControllerStyleAlert];
    [ac addAction:[UIAlertAction actionWithTitle:@"Cancel" style:UIAlertActionStyleCancel handler:nil]];
    [ac addAction:[UIAlertAction actionWithTitle:@"Save" style:off ? UIAlertActionStyleDestructive : UIAlertActionStyleDefault
                                         handler:^(UIAlertAction *a) { [self saveAllowingFullExploit:NO]; }]];
    [self presentViewController:ac animated:YES completion:nil];
}

- (void)saveAllowingFullExploit:(BOOL)allowFullExploit
{
    if (self.busy || !self.snapshotValid || !self.disabled || !self.staged.count) { [self refreshUI]; return; }
    NSDictionary<NSString *, NSNumber *> *changes = [self.staged copy];
    self.busy = YES;
    [self refreshUI];
    __weak typeof(self) weakSelf = self;
    settings_daemons_apply_async(changes, allowFullExploit, ^(BOOL ok, NSString *message) {
        typeof(self) me = weakSelf;
        if (!me) return;
        me.busy = NO;
        if (ok) {
            NSMutableDictionary *d = [me.disabled mutableCopy];
            for (NSString *label in changes) {
                if (changes[label].boolValue) d[label] = @YES;
                else [d removeObjectForKey:label];
            }
            me.disabled = d;
            daemons_note_change(changes.allKeys);
            // Only what was saved; a switch flipped meanwhile stays staged.
            for (NSString *label in changes)
                if ([me.staged[label] isEqual:changes[label]]) [me.staged removeObjectForKey:label];
        }
        [me refreshUI];
        if (!ok) [me handleFailure:message retry:^{ [weakSelf saveAllowingFullExploit:NO]; } from:me];
    });
}

// A failure that only a full exploit run can fix gets the shared Run Exploit
// popup (once per screen); `retry` runs after a successful run. Anything else
// is shown in an alert.
- (void)handleFailure:(NSString *)message retry:(void (^)(void))retry from:(UIViewController *)presenter
{
    if ([message isEqualToString:kSettingsFullExploitRequiredMessage]) {
        if (!self.disabled) self.problem = kSettingsNoKernelAccessHint;
        [self refreshUI];
        UIViewController *owner = presenter ?: self;
        settings_ensure_explicit_krw_async(owner, @"Daemon Manager", ^(BOOL ready) {
            if (ready && retry) retry();
        });
        return;
    }
    if (!presenter.view.window || presenter.presentedViewController) return;
    UIAlertController *ac = [UIAlertController alertControllerWithTitle:@"Daemon Manager" message:message ?: @"Something went wrong."
                                                         preferredStyle:UIAlertControllerStyleAlert];
    [ac addAction:[UIAlertAction actionWithTitle:@"OK" style:UIAlertActionStyleDefault handler:nil]];
    [presenter presentViewController:ac animated:YES completion:nil];
}


#pragma mark Table

// Section 0: everyday groups. Section 1: the "Show Advanced" switch, then the
// advanced groups when it's on -- and always any advanced group that is
// (partly) disabled, so it can be switched back on.
- (BOOL)showAdvanced
{
    return [NSUserDefaults.standardUserDefaults boolForKey:kDaemonsShowAdvancedKey];
}

- (NSArray<CYDaemonGroup *> *)groupsInSection:(NSInteger)section
{
    NSMutableArray *out = [NSMutableArray array];
    for (CYDaemonGroup *g in daemon_catalog_groups()) {
        // iOS 27 force-enables enough of the Software Update jobs that the
        // remaining labels cannot stop updates; writing any of them is a
        // switch with no effect. Don't offer the group there.
        if ([g.identifier isEqualToString:@"ota"] && !daemon_catalog_ota_disable_supported()) continue;
        NSArray<NSString *> *offered = daemons_offered_labels(g);
        // The catalog covers several iOS versions: a group none of whose
        // daemons is a launchd job here can't do anything, so it isn't
        // shown -- unless one of its labels is disabled and could still be
        // switched back on.
        BOOL usable = NO;
        for (NSString *label in offered) usable |= ![self isLabelMissing:label] || [self isLabelDisabled:label];
        if (!usable) continue;
        if (section == 0 && !g.advanced) [out addObject:g];
        if (section == 1 && g.advanced) {
            BOOL anyOff = NO;
            for (NSString *label in g.labels) anyOff |= [self isLabelDisabled:label] || self.staged[label] != nil;
            if (self.showAdvanced || anyOff) [out addObject:g];
        }
    }
    // Never put removed labels back into a normal catalog group. They are
    // shown only when a persisted disabled entry exists, and only offer the
    // enable path that removes that entry.
    CYDaemonGroup *legacy = daemon_catalog_legacy_recovery_group(self.disabled);
    if (section == 1 && legacy) [out addObject:legacy];
    return out;
}

- (CYDaemonGroup *)groupAtIndexPath:(NSIndexPath *)indexPath
{
    NSInteger row = indexPath.row - (indexPath.section == 1 ? 1 : 0);
    NSArray *groups = [self groupsInSection:indexPath.section];
    return row >= 0 && row < (NSInteger)groups.count ? groups[(NSUInteger)row] : nil;
}

- (NSInteger)numberOfSectionsInTableView:(UITableView *)tableView
{
    return 2;
}

- (NSInteger)tableView:(UITableView *)tableView numberOfRowsInSection:(NSInteger)section
{
    return (NSInteger)[self groupsInSection:section].count + (section == 1 ? 2 : 0);   // the switch, and the warning at the end
}

- (NSString *)tableView:(UITableView *)tableView titleForHeaderInSection:(NSInteger)section
{
    if (section == 1) return CyanideLocalized(@"Advanced");
    if (self.status) return CyanideLocalized(self.status);
    if (self.staged.count)
        return CyanideLocalized([NSString stringWithFormat:@"%lu unsaved change%@ — tap Save to apply", (unsigned long)self.staged.count,
                self.staged.count == 1 ? @"" : @"s"]);
    return daemons_restart_pending() ? CyanideLocalized(@"Restart the device to apply your changes") : nil;
}

- (NSString *)tableView:(UITableView *)tableView titleForFooterInSection:(NSInteger)section
{
    if (section == 0)
        return CyanideLocalized(@"Switched on means the service may run. Tap Save to write your changes to launchd's disabled.plist; "
               @"they take effect after the next restart. If something you need stops working, switch it back on, "
               @"save and restart.");
    return CyanideLocalized(@"Services other parts of iOS rely on. Disabling them is more likely to cause problems.");
}

- (UITableViewCell *)advancedSwitchCell
{
    UITableViewCell *cell = [self.tableView dequeueReusableCellWithIdentifier:@"advanced"];
    if (!cell) cell = [[UITableViewCell alloc] initWithStyle:UITableViewCellStyleDefault reuseIdentifier:@"advanced"];
    UIListContentConfiguration *c = cell.defaultContentConfiguration;
    c.text = CyanideLocalized(@"Show Advanced");
    cell.contentConfiguration = c;
    cell.selectionStyle = UITableViewCellSelectionStyleNone;
    UISwitch *sw = [UISwitch new];
    sw.on = self.showAdvanced;
    __weak typeof(self) weakSelf = self;
    [sw addAction:[UIAction actionWithHandler:^(UIAction *a) {
        [weakSelf setShowAdvanced:((UISwitch *)a.sender).isOn];
    }] forControlEvents:UIControlEventValueChanged];
    cell.accessoryView = sw;
    return cell;
}

- (void)setShowAdvanced:(BOOL)show
{
    if (!show) {
        [NSUserDefaults.standardUserDefaults setBool:NO forKey:kDaemonsShowAdvancedKey];
        [self refreshUI];
        return;
    }
    UIAlertController *ac = [UIAlertController
        alertControllerWithTitle:@"Show Advanced Daemons?"
                         message:@"These services are used by other parts of iOS. Disabling them is more likely to break "
                                 @"things or, in the worst case, stop the device from starting. A restore would then "
                                 @"install the newest iOS, which Cyanide most likely doesn't support."
                  preferredStyle:UIAlertControllerStyleAlert];
    [ac addAction:[UIAlertAction actionWithTitle:@"Cancel" style:UIAlertActionStyleCancel handler:^(UIAlertAction *a) {
        [self refreshUI];
    }]];
    [ac addAction:[UIAlertAction actionWithTitle:@"Show" style:UIAlertActionStyleDestructive handler:^(UIAlertAction *a) {
        [NSUserDefaults.standardUserDefaults setBool:YES forKey:kDaemonsShowAdvancedKey];
        [self refreshUI];
    }]];
    [self presentViewController:ac animated:YES completion:nil];
}

- (UITableViewCell *)tableView:(UITableView *)tableView cellForRowAtIndexPath:(NSIndexPath *)indexPath
{
    if (indexPath.section == 1 && indexPath.row == 0) return [self advancedSwitchCell];
    CYDaemonGroup *g = [self groupAtIndexPath:indexPath];
    if (!g)
        return CYNoticeCell(CyanideLocalized(@"Disabling system daemons is at your own risk. If iOS can't finish starting, only a restore "
            @"fixes it: it erases the device unless you have a backup and installs the newest iOS, which Cyanide "
            @"most likely doesn't support. Change one thing at a time."));
    UITableViewCell *cell = [tableView dequeueReusableCellWithIdentifier:@"group"];
    if (!cell) cell = [[UITableViewCell alloc] initWithStyle:UITableViewCellStyleSubtitle reuseIdentifier:@"group"];
    NSArray<NSString *> *offered = daemons_offered_labels(g);
    NSArray<NSString *> *forced = daemons_force_enabled_labels(g);
    NSUInteger off = 0, unsaved = 0;
    for (NSString *label in g.labels) {
        off += [self willBeDisabled:label];
        unsaved += self.staged[label] != nil;
    }

    UIListContentConfiguration *c = [UIListContentConfiguration subtitleCellConfiguration];
    c.image = [UIImage systemImageNamed:g.symbol] ?: [UIImage systemImageNamed:@"gearshape"];
    c.imageProperties.tintColor = (g.caution || g.advanced) ? UIColor.systemOrangeColor : UIColor.systemBlueColor;
    c.text = CyanideLocalized(g.title);
    NSUInteger running = 0;
    BOOL anyWarning = NO;
    for (NSString *label in g.labels) {
        if (self.running[label][@"pid"]) running++;
        BOOL warning = NO;
        [self statusForLabel:label warning:&warning];
        anyWarning |= warning;
    }
    NSMutableArray *facts = [NSMutableArray array];
    if (off > 0 && off < g.labels.count)
        [facts addObject:CyanideLocalized([NSString stringWithFormat:@"%lu of %lu disabled", (unsigned long)off, (unsigned long)g.labels.count])];
    BOOL hasLegacy = NO;
    for (NSString *label in g.labels) hasLegacy |= daemon_catalog_is_legacy_label(label);
    if (hasLegacy) {
        [facts addObject:CyanideLocalized(@"legacy disabled entries; job presence not checked")];
    } else {
        BOOL allMissing = self.running != nil;
        for (NSString *label in g.labels) allMissing &= [self isLabelMissing:label];
        if (allMissing)
            [facts addObject:CyanideLocalized(@"not a job on this iOS version")];
        else if (self.running && ![self.running[g.labels.firstObject][@"unknown"] boolValue])
            [facts addObject:CyanideLocalized(running ? [NSString stringWithFormat:@"%lu running", (unsigned long)running] : @"not running")];
    }
    if (anyWarning) [facts addObject:CyanideLocalized(@"still running although disabled")];
    if (forced.count) {
        [facts addObject:CyanideLocalized([NSString stringWithFormat:@"%lu force-enabled by iOS 27",
                          (unsigned long)forced.count])];
    }
    if (unsaved) [facts insertObject:CyanideLocalized(@"unsaved") atIndex:0];
    [facts addObject:CyanideLocalized(g.summary)];
    c.secondaryText = [facts componentsJoinedByString:@" · "];
    c.secondaryTextProperties.color = anyWarning ? UIColor.systemOrangeColor : UIColor.secondaryLabelColor;
    c.secondaryTextProperties.numberOfLines = 0;
    cell.contentConfiguration = c;

    UISwitch *sw = [UISwitch new];
    sw.on = off == 0;   // partly disabled shows as off
    BOOL anyUsable = NO;
    for (NSString *label in offered) anyUsable |= ![self isLabelMissing:label] || [self isLabelDisabled:label];
    sw.enabled = self.snapshotValid && self.disabled && !self.busy && anyUsable;
    __weak typeof(self) weakSelf = self;
    NSArray<NSString *> *allLabels = g.labels;
    [sw addAction:[UIAction actionWithHandler:^(UIAction *a) {
        typeof(self) me = weakSelf;
        UISwitch *toggle = (UISwitch *)a.sender;
        // Turning a group on also clears stale disabled entries for its
        // force-enabled labels. Turning it off only writes the labels that
        // launchd will actually honour.
        [me setLabels:toggle.isOn ? allLabels : offered disabled:!toggle.isOn from:me];
    }] forControlEvents:UIControlEventValueChanged];
    cell.accessoryView = sw;
    return cell;
}

- (void)tableView:(UITableView *)tableView didSelectRowAtIndexPath:(NSIndexPath *)indexPath
{
    [tableView deselectRowAtIndexPath:indexPath animated:YES];
    CYDaemonGroup *g = [self groupAtIndexPath:indexPath];
    if (!g) return;
    DaemonGroupViewController *vc = [[DaemonGroupViewController alloc] initWithStyle:UITableViewStyleInsetGrouped];
    vc.group = g;
    vc.owner = self;
    [self.navigationController pushViewController:vc animated:YES];
}

@end
