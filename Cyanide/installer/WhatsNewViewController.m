//
//  WhatsNewViewController.m
//  Cyanide
//

#import "WhatsNewViewController.h"
#import "../Localization/CyanideLanguage.h"
#import "../SettingsViewController.h"

static NSString * const kSeenKey = @"WhatsNewSeen";

@interface WhatsNewViewController ()
@property (nonatomic, copy) NSString *version;
@property (nonatomic, copy) NSArray<NSString *> *changes;
@property (nonatomic, copy) NSString *text;   // what is remembered as seen
@end

@implementation WhatsNewViewController

+ (instancetype)unseenWhatsNew
{
    NSDictionary *latest = settings_latest_changelog_entry();
    if (!latest) return nil;
    NSMutableArray<NSString *> *changes = [NSMutableArray array];
    for (id change in latest[@"changes"]) {
        if ([change isKindOfClass:NSString.class] && [change length] > 0) [changes addObject:change];
    }
    if (changes.count == 0) return nil;

    // The text, not the version: previews of one version have different ones.
    NSString *text = [NSString stringWithFormat:@"%@\n%@", latest[@"version"], [changes componentsJoinedByString:@"\n"]];
    if ([[NSUserDefaults.standardUserDefaults stringForKey:kSeenKey] isEqualToString:text]) return nil;

    WhatsNewViewController *screen = [[self alloc] init];
    screen.version = latest[@"version"];
    screen.changes = changes;
    screen.text = text;
    return screen;
}

- (void)viewDidLoad
{
    [super viewDidLoad];
    self.view.backgroundColor = UIColor.systemBackgroundColor;

    UILabel *title = [[UILabel alloc] init];
    title.text = @"What's New";
    title.font = [UIFont systemFontOfSize:34.0 weight:UIFontWeightBold];
    title.numberOfLines = 0;

    UILabel *version = [[UILabel alloc] init];
    NSString *number = [self.version hasPrefix:@"v"] ? [self.version substringFromIndex:1] : self.version;
    version.text = [NSString stringWithFormat:@"Cyanide %@", number];
    version.font = [UIFont systemFontOfSize:17.0];
    version.textColor = UIColor.secondaryLabelColor;

    UIStackView *list = [[UIStackView alloc] initWithArrangedSubviews:@[ title, version ]];
    list.translatesAutoresizingMaskIntoConstraints = NO;
    list.axis = UILayoutConstraintAxisVertical;
    list.spacing = 16.0;
    [list setCustomSpacing:4.0 afterView:title];
    [list setCustomSpacing:28.0 afterView:version];
    for (NSString *change in self.changes) [list addArrangedSubview:[self rowForChange:change]];

    UIScrollView *scrollView = [[UIScrollView alloc] init];
    scrollView.translatesAutoresizingMaskIntoConstraints = NO;
    scrollView.alwaysBounceVertical = YES;
    [scrollView addSubview:list];
    [self.view addSubview:scrollView];

    UIButtonConfiguration *cfg = [UIButtonConfiguration filledButtonConfiguration];
    cfg.title = CyanideLocalized(@"Continue");
    cfg.cornerStyle = UIButtonConfigurationCornerStyleCapsule;
    cfg.titleTextAttributesTransformer = ^NSDictionary<NSAttributedStringKey, id> *(NSDictionary<NSAttributedStringKey, id> *incoming) {
        NSMutableDictionary *attrs = [incoming mutableCopy];
        attrs[NSFontAttributeName] = [UIFont systemFontOfSize:17.0 weight:UIFontWeightSemibold];
        return attrs;
    };
    __weak typeof(self) weakSelf = self;
    UIButton *done = [UIButton buttonWithConfiguration:cfg primaryAction:[UIAction actionWithHandler:^(UIAction *_) {
        [weakSelf dismissViewControllerAnimated:YES completion:nil];
    }]];
    done.translatesAutoresizingMaskIntoConstraints = NO;
    [self.view addSubview:done];

    UILayoutGuide *safe = self.view.safeAreaLayoutGuide;
    [NSLayoutConstraint activateConstraints:@[
        [scrollView.topAnchor      constraintEqualToAnchor:self.view.topAnchor],
        [scrollView.leadingAnchor  constraintEqualToAnchor:self.view.leadingAnchor],
        [scrollView.trailingAnchor constraintEqualToAnchor:self.view.trailingAnchor],
        [scrollView.bottomAnchor   constraintEqualToAnchor:done.topAnchor constant:-12.0],

        [list.topAnchor      constraintEqualToAnchor:scrollView.contentLayoutGuide.topAnchor constant:44.0],
        [list.bottomAnchor   constraintEqualToAnchor:scrollView.contentLayoutGuide.bottomAnchor constant:-16.0],
        [list.leadingAnchor  constraintEqualToAnchor:safe.leadingAnchor constant:28.0],
        [list.trailingAnchor constraintEqualToAnchor:safe.trailingAnchor constant:-28.0],

        [done.leadingAnchor  constraintEqualToAnchor:safe.leadingAnchor constant:28.0],
        [done.trailingAnchor constraintEqualToAnchor:safe.trailingAnchor constant:-28.0],
        [done.bottomAnchor   constraintEqualToAnchor:safe.bottomAnchor constant:-12.0],
        [done.heightAnchor   constraintEqualToConstant:50.0],
    ]];
}

- (UIView *)rowForChange:(NSString *)change
{
    UIView *dot = [[UIView alloc] init];
    dot.translatesAutoresizingMaskIntoConstraints = NO;
    dot.backgroundColor = self.view.tintColor;
    dot.layer.cornerRadius = 3.0;

    UILabel *label = [[UILabel alloc] init];
    label.translatesAutoresizingMaskIntoConstraints = NO;
    label.text = change;
    label.font = [UIFont systemFontOfSize:16.0];
    label.numberOfLines = 0;

    UIView *row = [[UIView alloc] init];
    [row addSubview:dot];
    [row addSubview:label];
    [NSLayoutConstraint activateConstraints:@[
        [dot.leadingAnchor  constraintEqualToAnchor:row.leadingAnchor],
        [dot.widthAnchor    constraintEqualToConstant:6.0],
        [dot.heightAnchor   constraintEqualToConstant:6.0],
        [dot.centerYAnchor  constraintEqualToAnchor:label.firstBaselineAnchor constant:-5.5],
        [label.leadingAnchor  constraintEqualToAnchor:dot.trailingAnchor constant:14.0],
        [label.trailingAnchor constraintEqualToAnchor:row.trailingAnchor],
        [label.topAnchor      constraintEqualToAnchor:row.topAnchor],
        [label.bottomAnchor   constraintEqualToAnchor:row.bottomAnchor],
    ]];
    return row;
}

- (void)viewDidDisappear:(BOOL)animated
{
    [super viewDidDisappear:animated];
    if (!self.beingDismissed) return;
    [NSUserDefaults.standardUserDefaults setObject:self.text forKey:kSeenKey];
    if (self.onClose) self.onClose();
    self.onClose = nil;
}

@end
