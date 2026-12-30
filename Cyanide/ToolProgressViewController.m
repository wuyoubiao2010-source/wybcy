//
//  ToolProgressViewController.m
//  Cyanide
//

#import "ToolProgressViewController.h"
#import "Localization/CyanideLanguage.h"

@interface ToolProgressViewController ()
@property (nonatomic, copy) NSString *startTitle, *startDetail;
@property (nonatomic, copy) NSArray<NSString *> *stepNames;
@property (nonatomic) NSInteger measured;
@property (nonatomic, strong) UIImage *icon;
@property (nonatomic, strong) UILabel *titleLabel, *percentLabel, *detailLabel, *footerLabel;
@property (nonatomic, strong) UIActivityIndicatorView *waiting;
@property (nonatomic, strong) UIImageView *resultIcon;
@property (nonatomic, strong) UIProgressView *bar;
@property (nonatomic, strong) UIStackView *steps, *buttons, *content;
@property (nonatomic, strong) NSMutableArray<UIImageView *> *stepIcons;
@property (nonatomic, strong) NSMutableArray<UIActivityIndicatorView *> *stepSpinners;
@property (nonatomic, strong) NSMutableArray<UILabel *> *stepLabels;
@property (nonatomic) NSInteger step;
@property (nonatomic) BOOL ended;
@property (nonatomic, strong) NSDate *started;
@property (nonatomic, strong) NSTimer *timer;
@property (nonatomic) BOOL idleTimerWasDisabled;
@property (nonatomic) CGFloat sizedForWidth;
@end

@implementation ToolProgressViewController

- (instancetype)initWithTitle:(NSString *)title icon:(UIImage *)icon steps:(NSArray<NSString *> *)steps
                 measuredFrom:(NSInteger)measured detail:(NSString *)detail
{
    self = [super initWithNibName:nil bundle:nil];
    if (self) {
        _startTitle = [title copy];
        _startDetail = [detail copy];
        _stepNames = [steps copy];
        _measured = measured;
        _icon = icon;
        _started = [NSDate date];
        self.modalPresentationStyle = UIModalPresentationPageSheet;
        self.modalInPresentation = YES;   // no swipe-to-dismiss while it works
        UISheetPresentationController *sheet = self.sheetPresentationController;
        // As tall as the content, so the buttons are in reach on small screens.
        __weak typeof(self) weakSelf = self;
        sheet.detents = @[ [UISheetPresentationControllerDetent customDetentWithIdentifier:@"content"
            resolver:^CGFloat(id<UISheetPresentationControllerDetentResolutionContext> context) {
                CGFloat h = weakSelf.content ? [weakSelf.content systemLayoutSizeFittingSize:CGSizeMake(weakSelf.view.bounds.size.width - 48, 0)
                                                  withHorizontalFittingPriority:UILayoutPriorityRequired
                                                        verticalFittingPriority:UILayoutPriorityFittingSizeLevel].height + 40 : 440;
                return MIN(h, context.maximumDetentValue);
            }] ];
        sheet.preferredCornerRadius = 28;
    }
    return self;
}

static UILabel *adp_label(UIFontTextStyle style, UIFontWeight weight, UIColor *color)
{
    UILabel *l = [[UILabel alloc] init];
    UIFontDescriptor *d = [UIFontDescriptor preferredFontDescriptorWithTextStyle:style];
    l.font = [[UIFontMetrics metricsForTextStyle:style] scaledFontForFont:[UIFont systemFontOfSize:d.pointSize weight:weight]
                                                         maximumPointSize:d.pointSize * 1.6];
    l.adjustsFontForContentSizeCategory = YES;
    l.textColor = color;
    l.numberOfLines = 0;
    l.textAlignment = NSTextAlignmentCenter;
    return l;
}

- (void)viewDidLoad
{
    [super viewDidLoad];
    self.view.backgroundColor = UIColor.systemGroupedBackgroundColor;

    UIImageView *iconView = [[UIImageView alloc] initWithImage:self.icon ?: [UIImage systemImageNamed:@"app.dashed"]];
    iconView.contentMode = UIViewContentModeScaleAspectFit;
    iconView.layer.cornerRadius = 12;
    iconView.layer.cornerCurve = kCACornerCurveContinuous;
    iconView.clipsToBounds = YES;
    [iconView.widthAnchor constraintEqualToConstant:52].active = YES;
    [iconView.heightAnchor constraintEqualToConstant:52].active = YES;

    self.titleLabel = adp_label(UIFontTextStyleHeadline, UIFontWeightSemibold, UIColor.labelColor);
    self.titleLabel.text = self.startTitle;
    self.titleLabel.accessibilityTraits = UIAccessibilityTraitHeader;

    // One place for "waiting", the percentage and the result.
    self.percentLabel = adp_label(UIFontTextStyleLargeTitle, UIFontWeightBold, UIColor.labelColor);
    self.percentLabel.font = [UIFont monospacedDigitSystemFontOfSize:44 weight:UIFontWeightBold];
    self.waiting = [[UIActivityIndicatorView alloc] initWithActivityIndicatorStyle:UIActivityIndicatorViewStyleLarge];
    self.resultIcon = [[UIImageView alloc] init];
    self.resultIcon.preferredSymbolConfiguration = [UIImageSymbolConfiguration configurationWithPointSize:44];
    UIView *hero = [[UIView alloc] init];
    [hero.heightAnchor constraintEqualToConstant:54].active = YES;
    for (UIView *v in @[ self.percentLabel, self.waiting, self.resultIcon ]) {
        v.translatesAutoresizingMaskIntoConstraints = NO;
        [hero addSubview:v];
        [v.centerXAnchor constraintEqualToAnchor:hero.centerXAnchor].active = YES;
        [v.centerYAnchor constraintEqualToAnchor:hero.centerYAnchor].active = YES;
    }
    [hero.widthAnchor constraintGreaterThanOrEqualToConstant:160].active = YES;

    self.bar = [[UIProgressView alloc] initWithProgressViewStyle:UIProgressViewStyleDefault];
    self.bar.layer.cornerRadius = 4;
    self.bar.clipsToBounds = YES;
    [self.bar.heightAnchor constraintEqualToConstant:8].active = YES;

    self.detailLabel = adp_label(UIFontTextStyleSubheadline, UIFontWeightRegular, UIColor.secondaryLabelColor);
    self.detailLabel.lineBreakMode = NSLineBreakByTruncatingMiddle;

    self.stepIcons = [NSMutableArray array];
    self.stepSpinners = [NSMutableArray array];
    self.stepLabels = [NSMutableArray array];
    self.steps = [[UIStackView alloc] init];
    self.steps.axis = UILayoutConstraintAxisVertical;
    self.steps.spacing = 10;
    self.steps.layoutMarginsRelativeArrangement = YES;
    self.steps.directionalLayoutMargins = NSDirectionalEdgeInsetsMake(14, 16, 14, 16);
    self.steps.backgroundColor = UIColor.secondarySystemGroupedBackgroundColor;
    self.steps.layer.cornerRadius = 16;
    for (NSInteger i = 0; i < (NSInteger)self.stepNames.count; i++) {
        UIImageView *mark = [[UIImageView alloc] init];
        mark.contentMode = UIViewContentModeCenter;
        UIActivityIndicatorView *spin = [[UIActivityIndicatorView alloc] initWithActivityIndicatorStyle:UIActivityIndicatorViewStyleMedium];
        spin.translatesAutoresizingMaskIntoConstraints = NO;
        [mark addSubview:spin];
        [NSLayoutConstraint activateConstraints:@[
            [mark.widthAnchor constraintEqualToConstant:24], [mark.heightAnchor constraintGreaterThanOrEqualToConstant:22],
            [spin.centerXAnchor constraintEqualToAnchor:mark.centerXAnchor], [spin.centerYAnchor constraintEqualToAnchor:mark.centerYAnchor],
        ]];
        UILabel *l = adp_label(UIFontTextStyleBody, UIFontWeightRegular, UIColor.labelColor);
        l.textAlignment = NSTextAlignmentNatural;
        l.text = self.stepNames[i];
        UIStackView *row = [[UIStackView alloc] initWithArrangedSubviews:@[ mark, l ]];
        row.spacing = 12;
        row.alignment = UIStackViewAlignmentCenter;
        [self.steps addArrangedSubview:row];
        [self.stepIcons addObject:mark];
        [self.stepSpinners addObject:spin];
        [self.stepLabels addObject:l];
    }

    self.footerLabel = adp_label(UIFontTextStyleFootnote, UIFontWeightRegular, UIColor.secondaryLabelColor);
    self.buttons = [[UIStackView alloc] init];
    self.buttons.axis = UILayoutConstraintAxisVertical;
    self.buttons.spacing = 8;
    self.buttons.hidden = YES;

    UIStackView *head = [[UIStackView alloc] initWithArrangedSubviews:@[ iconView, self.titleLabel ]];
    head.spacing = 12;
    head.alignment = UIStackViewAlignmentCenter;
    self.titleLabel.textAlignment = NSTextAlignmentNatural;
    UIStackView *all = [[UIStackView alloc] initWithArrangedSubviews:@[ head, hero, self.bar, self.detailLabel, self.steps, self.buttons, self.footerLabel ]];
    all.axis = UILayoutConstraintAxisVertical;
    all.alignment = UIStackViewAlignmentCenter;
    all.spacing = 12;
    [all setCustomSpacing:18 afterView:self.detailLabel];
    all.translatesAutoresizingMaskIntoConstraints = NO;
    self.content = all;
    UIScrollView *scroll = [[UIScrollView alloc] init];
    scroll.translatesAutoresizingMaskIntoConstraints = NO;
    scroll.alwaysBounceVertical = NO;
    [self.view addSubview:scroll];
    [scroll addSubview:all];
    UILayoutGuide *safe = self.view.safeAreaLayoutGuide, *content = scroll.contentLayoutGuide, *frame = scroll.frameLayoutGuide;
    [NSLayoutConstraint activateConstraints:@[
        [scroll.topAnchor constraintEqualToAnchor:self.view.topAnchor], [scroll.bottomAnchor constraintEqualToAnchor:safe.bottomAnchor],
        [scroll.leadingAnchor constraintEqualToAnchor:safe.leadingAnchor], [scroll.trailingAnchor constraintEqualToAnchor:safe.trailingAnchor],
        [all.topAnchor constraintEqualToAnchor:content.topAnchor constant:24], [all.bottomAnchor constraintEqualToAnchor:content.bottomAnchor constant:-16],
        [all.leadingAnchor constraintEqualToAnchor:content.leadingAnchor constant:24], [all.trailingAnchor constraintEqualToAnchor:content.trailingAnchor constant:-24],
        [all.widthAnchor constraintEqualToAnchor:frame.widthAnchor constant:-48],
        [self.bar.widthAnchor constraintEqualToAnchor:all.widthAnchor], [self.steps.widthAnchor constraintEqualToAnchor:all.widthAnchor],
        [self.buttons.widthAnchor constraintEqualToAnchor:all.widthAnchor],
    ]];

    __weak typeof(self) weakSelf = self;
    self.timer = [NSTimer scheduledTimerWithTimeInterval:1 repeats:YES block:^(NSTimer *t) { [weakSelf updateFooter]; }];
    [self showStep:self.step detail:self.startDetail fraction:0];
    [self updateFooter];
}

- (void)viewWillAppear:(BOOL)animated
{
    [super viewWillAppear:animated];
    // Auto-Lock would send Cyanide to the background in the middle of it.
    self.idleTimerWasDisabled = UIApplication.sharedApplication.idleTimerDisabled;
    if (!self.ended) UIApplication.sharedApplication.idleTimerDisabled = YES;
}

- (void)resizeSheet
{
    UISheetPresentationController *sheet = self.sheetPresentationController;
    [sheet animateChanges:^{ [sheet invalidateDetents]; }];
}

- (void)viewDidLayoutSubviews
{
    [super viewDidLayoutSubviews];
    // The first size is asked for before the width is known.
    if (self.sizedForWidth == self.view.bounds.size.width) return;
    self.sizedForWidth = self.view.bounds.size.width;
    [self resizeSheet];
}

- (void)viewDidDisappear:(BOOL)animated
{
    [super viewDidDisappear:animated];
    if (!self.presentingViewController) [self stopTimers];
}

- (void)stopTimers
{
    if (!self.timer) return;
    [self.timer invalidate];
    self.timer = nil;
    UIApplication.sharedApplication.idleTimerDisabled = self.idleTimerWasDisabled;
}

- (void)updateFooter
{
    if (self.ended) return;
    NSInteger s = (NSInteger)-self.started.timeIntervalSinceNow;
    self.footerLabel.text = [NSString stringWithFormat:CyanideLocalized(@"%ld:%02ld · Keep Cyanide open until it's done."), (long)(s / 60), (long)(s % 60)];
}

- (void)setStep:(NSInteger)i symbol:(NSString *)symbol color:(UIColor *)color spinning:(BOOL)spinning state:(NSString *)state
{
    self.stepIcons[i].image = symbol ? [UIImage systemImageNamed:symbol] : nil;
    self.stepIcons[i].tintColor = color;
    if (spinning) [self.stepSpinners[i] startAnimating]; else [self.stepSpinners[i] stopAnimating];
    BOOL active = spinning || [symbol isEqualToString:@"xmark.circle.fill"];
    self.stepLabels[i].textColor = symbol && [symbol isEqualToString:@"circle"] ? UIColor.secondaryLabelColor : UIColor.labelColor;
    self.stepLabels[i].font = [[UIFontMetrics metricsForTextStyle:UIFontTextStyleBody]
        scaledFontForFont:[UIFont systemFontOfSize:17 weight:active ? UIFontWeightSemibold : UIFontWeightRegular] maximumPointSize:27];
    self.stepLabels[i].accessibilityLabel = [NSString stringWithFormat:@"%@, %@", self.stepLabels[i].text, state];
}

- (void)showStep:(NSInteger)step detail:(NSString *)detail fraction:(double)fraction
{
    if (self.ended) return;
    BOOL changed = step > self.step;
    if (changed) self.step = step;   // never backwards: a retry repeats a step
    if (!self.isViewLoaded) return;
    for (NSInteger i = 0; i < (NSInteger)self.stepNames.count; i++) {
        if (i < self.step) [self setStep:i symbol:@"checkmark.circle.fill" color:UIColor.systemGreenColor spinning:NO state:@"done"];
        else if (i == self.step) [self setStep:i symbol:nil color:nil spinning:YES state:@"in progress"];
        else [self setStep:i symbol:@"circle" color:UIColor.tertiaryLabelColor spinning:NO state:@"not started"];
    }
    // Connecting, for one, has no measurable progress.
    BOOL measurable = self.step >= self.measured;
    if (measurable) {
        [self.waiting stopAnimating];
        if (fraction > self.bar.progress) [self.bar setProgress:(float)MIN(fraction, 1.0) animated:YES];
        self.percentLabel.text = [NSString stringWithFormat:@"%.0f%%", floor(self.bar.progress * 100)];
    } else {
        [self.waiting startAnimating];
        self.percentLabel.text = nil;
        if (self.measured == NSNotFound) [self.bar setProgress:(float)self.step / self.stepNames.count animated:YES];
    }
    self.percentLabel.hidden = !measurable;
    self.resultIcon.hidden = YES;
    self.detailLabel.text = detail;
    if (changed && UIAccessibilityIsVoiceOverRunning())
        UIAccessibilityPostNotification(UIAccessibilityAnnouncementNotification, self.stepLabels[self.step].text);
}

- (void)endWithTitle:(NSString *)title message:(NSString *)message symbol:(NSString *)symbol color:(UIColor *)color
{
    [self loadViewIfNeeded];
    self.ended = YES;
    [self stopTimers];
    self.modalInPresentation = NO;
    [self.waiting stopAnimating];
    self.percentLabel.hidden = YES;
    self.resultIcon.hidden = NO;
    self.resultIcon.image = [UIImage systemImageNamed:symbol];
    self.resultIcon.tintColor = color;
    self.titleLabel.text = title;
    self.detailLabel.text = message;
    self.detailLabel.lineBreakMode = NSLineBreakByWordWrapping;
    self.bar.hidden = YES;
    self.footerLabel.hidden = YES;
    self.buttons.hidden = NO;
    UIAccessibilityPostNotification(UIAccessibilityScreenChangedNotification, self.titleLabel);
}

- (UIButton *)addButton:(NSString *)title filled:(BOOL)filled action:(void (^)(UIButton *))action
{
    UIButtonConfiguration *c = filled ? [UIButtonConfiguration filledButtonConfiguration] : [UIButtonConfiguration grayButtonConfiguration];
    c.title = title;
    c.buttonSize = UIButtonConfigurationSizeLarge;
    c.cornerStyle = UIButtonConfigurationCornerStyleLarge;
    UIButton *b = [UIButton buttonWithConfiguration:c primaryAction:nil];
    __weak UIButton *weakButton = b;
    [b addAction:[UIAction actionWithHandler:^(__kindof UIAction *a) { action(weakButton); }] forControlEvents:UIControlEventTouchUpInside];
    [self.buttons addArrangedSubview:b];
    return b;
}

- (void)finishWithTitle:(NSString *)title message:(NSString *)message actionTitle:(NSString *)actionTitle
             closeTitle:(NSString *)closeTitle action:(void (^)(UIViewController *, UIView *))action
{
    if (self.ended) return;
    [self endWithTitle:title message:message symbol:@"checkmark.circle.fill" color:UIColor.systemGreenColor];
    for (NSInteger i = 0; i < (NSInteger)self.stepNames.count; i++)
        [self setStep:i symbol:@"checkmark.circle.fill" color:UIColor.systemGreenColor spinning:NO state:@"done"];
    __weak typeof(self) weakSelf = self;
    if (actionTitle) [self addButton:actionTitle filled:YES action:^(UIButton *b) { if (weakSelf) action(weakSelf, b); }];
    [self addButton:closeTitle filled:!actionTitle action:^(UIButton *b) { [weakSelf dismissViewControllerAnimated:YES completion:nil]; }];
    [self resizeSheet];
    [[UINotificationFeedbackGenerator new] notificationOccurred:UINotificationFeedbackTypeSuccess];
}

- (void)failWithTitle:(NSString *)title message:(NSString *)message
{
    if (self.ended) return;
    [self endWithTitle:title message:message symbol:@"exclamationmark.triangle.fill" color:UIColor.systemOrangeColor];
    [self setStep:self.step symbol:@"xmark.circle.fill" color:UIColor.systemRedColor spinning:NO state:@"failed"];
    __weak typeof(self) weakSelf = self;
    [self addButton:@"Close" filled:YES action:^(UIButton *b) { [weakSelf dismissViewControllerAnimated:YES completion:nil]; }];
    [self resizeSheet];
    [[UINotificationFeedbackGenerator new] notificationOccurred:UINotificationFeedbackTypeError];
}

@end
