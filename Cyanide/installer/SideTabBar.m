//
//  SideTabBar.m
//  Cyanide
//

#import "SideTabBar.h"
#import "../Localization/CyanideLanguage.h"

static const CGFloat kWidth = 52.0;
static const CGFloat kEdge  = 12.0;
static const CGFloat kGap   = 10.0;
static const CGFloat kInset = 4.0;
static const CGFloat kIcon  = 44.0;
static const CGFloat kBadge = 18.0;

@interface CYCountBadge : UILabel
@end

@implementation CYCountBadge

- (instancetype)initWithFrame:(CGRect)frame
{
    if ((self = [super initWithFrame:frame])) {
        self.font = [UIFont monospacedDigitSystemFontOfSize:12.0 weight:UIFontWeightSemibold];
        self.textColor = UIColor.whiteColor;
        self.backgroundColor = UIColor.systemRedColor;
        self.textAlignment = NSTextAlignmentCenter;
        self.layer.cornerRadius = kBadge / 2.0;
        self.clipsToBounds = YES;
        self.userInteractionEnabled = NO;
        self.isAccessibilityElement = NO;
    }
    return self;
}

- (void)showText:(NSString *)text centeredAt:(CGPoint)center
{
    self.hidden = text.length == 0;
    self.text = text;
    CGFloat width = MAX(kBadge, ceil(self.intrinsicContentSize.width) + 9.0);
    self.bounds = CGRectMake(0, 0, width, kBadge);
    self.center = center;
}

@end

@interface SideTabBar ()
@property (nonatomic, strong) UIVisualEffectView *capsule;
@property (nonatomic, strong) UIView *selection;
@property (nonatomic, copy) NSArray<UITabBarItem *> *items;
@property (nonatomic, copy) NSArray<UIButton *> *buttons;
@property (nonatomic, copy) NSArray<CYCountBadge *> *badges;
@property (nonatomic, readwrite, strong) UIView *queueBubble;
@property (nonatomic, strong) UIButton *queueButton;
@property (nonatomic, strong) CYCountBadge *queueBadge;
@end

@implementation SideTabBar

+ (CGFloat)occupiedWidth { return kEdge + kWidth + kGap; }

API_AVAILABLE(ios(26.0))
static UIVisualEffectView *side_glass(void)
{
    UIGlassEffect *glass = [UIGlassEffect effectWithStyle:UIGlassEffectStyleRegular];
    glass.interactive = YES;
    UIVisualEffectView *view = [[UIVisualEffectView alloc] initWithEffect:glass];
    view.cornerConfiguration = [UICornerConfiguration capsuleConfiguration];
    return view;
}

static UIImageSymbolConfiguration *side_symbol(void)
{
    return [UIImageSymbolConfiguration configurationWithPointSize:19.0 weight:UIImageSymbolWeightMedium];
}

- (instancetype)initWithFrame:(CGRect)frame
{
    if ((self = [super initWithFrame:frame])) {
        _capsule = side_glass();
        [self addSubview:_capsule];
        _selection = [[UIView alloc] init];
        _selection.backgroundColor = UIColor.tertiarySystemFillColor;
        _selection.layer.cornerRadius = kIcon / 2.0;
        [_capsule.contentView addSubview:_selection];
        [_capsule addInteraction:[[UILargeContentViewerInteraction alloc] init]];

        _queueBubble = [[UIView alloc] init];
        _queueBubble.hidden = YES;
        [self addSubview:_queueBubble];
        UIVisualEffectView *glass = side_glass();
        glass.frame = CGRectMake(0, 0, kWidth, kWidth);
        [_queueBubble addSubview:glass];
        __weak typeof(self) weakSelf = self;
        _queueButton = [UIButton buttonWithType:UIButtonTypeSystem primaryAction:
            [UIAction actionWithHandler:^(UIAction *action) { if (weakSelf.onQueueTap) weakSelf.onQueueTap(); }]];
        [_queueButton setImage:[UIImage systemImageNamed:@"shippingbox.fill" withConfiguration:side_symbol()]
                      forState:UIControlStateNormal];
        _queueButton.frame = glass.bounds;
        [glass.contentView addSubview:_queueButton];
        _queueBadge = [[CYCountBadge alloc] init];
        [_queueBubble addSubview:_queueBadge];
    }
    return self;
}

// Only the capsule and the bubble take touches, not the space around them.
- (UIView *)hitTest:(CGPoint)point withEvent:(UIEvent *)event
{
    UIView *hit = [super hitTest:point withEvent:event];
    return hit == self ? nil : hit;
}

- (void)rebuildButtonsForItems:(NSArray<UITabBarItem *> *)items
{
    [self.buttons makeObjectsPerformSelector:@selector(removeFromSuperview)];
    [self.badges makeObjectsPerformSelector:@selector(removeFromSuperview)];
    NSMutableArray *buttons = [NSMutableArray array], *badges = [NSMutableArray array];
    __weak typeof(self) weakSelf = self;
    [items enumerateObjectsUsingBlock:^(UITabBarItem *item, NSUInteger index, BOOL *stop) {
        UIButton *button = [UIButton buttonWithType:UIButtonTypeCustom];
        [button addAction:[UIAction actionWithHandler:^(UIAction *action) {
            if (weakSelf.onSelect) weakSelf.onSelect(index);
        }] forControlEvents:UIControlEventTouchUpInside];
        [button setImage:[item.image imageByApplyingSymbolConfiguration:side_symbol()] forState:UIControlStateNormal];
        button.frame = CGRectMake(kInset, kInset + index * kIcon, kIcon, kIcon);
        button.accessibilityLabel = item.title;
        button.showsLargeContentViewer = YES;
        button.largeContentTitle = item.title;
        button.largeContentImage = item.image;
        [self.capsule.contentView addSubview:button];
        [buttons addObject:button];
        CYCountBadge *badge = [[CYCountBadge alloc] init];
        [self.capsule.contentView addSubview:badge];
        [badges addObject:badge];
    }];
    self.items = items;
    self.buttons = buttons;
    self.badges = badges;
    [self setNeedsLayout];
}

- (void)showItems:(NSArray<UITabBarItem *> *)items selectedIndex:(NSUInteger)selectedIndex
{
    BOOL rebuilt = ![items isEqualToArray:self.items ?: @[]];
    if (rebuilt) [self rebuildButtonsForItems:items];
    [self.buttons enumerateObjectsUsingBlock:^(UIButton *button, NSUInteger index, BOOL *stop) {
        BOOL selected = index == selectedIndex;
        button.tintColor = selected ? nil : UIColor.labelColor;
        button.accessibilityTraits = UIAccessibilityTraitButton | (selected ? UIAccessibilityTraitSelected : 0);
        button.accessibilityValue = items[index].badgeValue;
        [self.badges[index] showText:items[index].badgeValue ?: @""
                          centeredAt:CGPointMake(CGRectGetMaxX(button.frame) - 9.0, CGRectGetMinY(button.frame) + 11.0)];
    }];
    if (selectedIndex >= self.buttons.count) return;
    CGRect target = self.buttons[selectedIndex].frame;
    if (CGRectEqualToRect(self.selection.frame, target)) return;
    if (rebuilt) {
        self.selection.frame = target;
        return;
    }
    [UIView animateWithDuration:0.35 delay:0 usingSpringWithDamping:0.85 initialSpringVelocity:0
                        options:UIViewAnimationOptionAllowUserInteraction | UIViewAnimationOptionBeginFromCurrentState
                     animations:^{ self.selection.frame = target; } completion:nil];
}

- (void)showQueueCount:(NSInteger)count running:(BOOL)running animated:(BOOL)animated
{
    BOOL show = count > 0 || running;
    if (running) {
        [self.queueBadge showText:@"" centeredAt:CGPointMake(kWidth - 6.0, 6.0)];
        self.queueButton.accessibilityLabel = CyanideLocalized(@"Applying Changes…");
    } else if (show) {
        [self.queueBadge showText:[NSString stringWithFormat:@"%ld", (long)count] centeredAt:CGPointMake(kWidth - 6.0, 6.0)];
        self.queueButton.accessibilityLabel = CyanideLocalized(
            count == 1 ? @"1 pending change" : [NSString stringWithFormat:@"%ld pending changes", (long)count]);
    }
    UIView *bubble = self.queueBubble;
    BOOL shown = !bubble.hidden && bubble.alpha > 0.5;
    if (shown == show) return;
    if (show && bubble.hidden) {
        bubble.hidden = NO;
        bubble.alpha = 0.0;
    }
    void (^change)(void) = ^{ bubble.alpha = show ? 1.0 : 0.0; };
    void (^done)(BOOL) = ^(BOOL finished) { bubble.hidden = bubble.alpha < 0.5; };
    if (animated) {
        [UIView animateWithDuration:0.25 delay:0 options:UIViewAnimationOptionBeginFromCurrentState animations:change completion:done];
    } else {
        change();
        done(YES);
    }
}

- (void)placeInBounds:(CGRect)bounds onLeft:(BOOL)onLeft
{
    CGFloat x = onLeft ? CGRectGetMinX(bounds) + kEdge : CGRectGetMaxX(bounds) - kEdge - kWidth;
    CGRect frame = CGRectMake(x, CGRectGetMinY(bounds), kWidth, CGRectGetHeight(bounds));
    if (!CGRectEqualToRect(self.frame, frame)) self.frame = frame;
}

- (void)layoutSubviews
{
    [super layoutSubviews];
    CGFloat height = self.buttons.count * kIcon + 2 * kInset;
    // In the middle, or higher on a small phone, where the bubble has to fit too.
    CGFloat top = MIN((CGRectGetHeight(self.bounds) - height) / 2.0, CGRectGetHeight(self.bounds) - height - kGap - kWidth - 8.0);
    self.capsule.frame = CGRectMake(0, round(MAX(8.0, top)), kWidth, height);
    self.queueBubble.frame = CGRectMake(0, CGRectGetMaxY(self.capsule.frame) + kGap, kWidth, kWidth);
}

@end
