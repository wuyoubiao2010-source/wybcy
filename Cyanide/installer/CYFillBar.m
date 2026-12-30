//
//  CYFillBar.m
//  Cyanide
//

#import "CYFillBar.h"
#import "CYIconBadge.h"

@implementation CYFillBar {
    UIView *_shape;      // clips the color to the button's shape
    UIView *_fill;       // the color, and the text on it
    UILabel *_below;     // the text where the color hasn't come yet
    UILabel *_above;
    CGFloat _progress;
}

- (instancetype)initWithFrame:(CGRect)frame
{
    if (!(self = [super initWithFrame:frame])) return nil;
    _shape = [UIView new];
    _shape.clipsToBounds = YES;
    _shape.layer.cornerCurve = kCACornerCurveContinuous;
    if (@available(iOS 26.0, *)) {
        UIVisualEffectView *glass = [[UIVisualEffectView alloc] initWithEffect:[UIGlassEffect effectWithStyle:UIGlassEffectStyleRegular]];
        glass.cornerConfiguration = [UICornerConfiguration capsuleConfiguration];
        glass.frame = self.bounds;
        glass.autoresizingMask = UIViewAutoresizingFlexibleWidth | UIViewAutoresizingFlexibleHeight;
        [self addSubview:glass];
        [glass.contentView addSubview:_shape];
    } else {
        _shape.backgroundColor = UIColor.systemGray5Color;
        [self addSubview:_shape];
    }
    _below = [self newLabelWithColor:UIColor.labelColor];
    _above = [self newLabelWithColor:CYMainButtonTextColor()];
    _fill = [UIView new];
    _fill.clipsToBounds = YES;
    [_shape addSubview:_below];
    [_shape addSubview:_fill];
    [_fill addSubview:_above];
    self.userInteractionEnabled = NO;
    self.isAccessibilityElement = YES;
    self.accessibilityTraits = UIAccessibilityTraitUpdatesFrequently;
    [self tintColorDidChange];
    return self;
}

- (UILabel *)newLabelWithColor:(UIColor *)color
{
    UILabel *label = [UILabel new];
    label.font = [UIFont systemFontOfSize:17 weight:UIFontWeightSemibold];
    label.textColor = color;
    label.textAlignment = NSTextAlignmentCenter;
    return label;
}

- (void)tintColorDidChange
{
    [super tintColorDidChange];
    _fill.backgroundColor = self.tintColor;
}

- (void)setTitle:(NSString *)title
{
    _title = [title copy];
    _below.text = title;
    _above.text = title;
    self.accessibilityLabel = title;
}

- (void)layoutSubviews
{
    [super layoutSubviews];
    _shape.frame = self.bounds;
    _shape.layer.cornerRadius = self.bounds.size.height / 2;
    _below.frame = self.bounds;
    [self layoutFill];
}

- (void)layoutFill
{
    CGRect all = self.bounds, part = all;
    part.size.width = all.size.width * _progress;
    if (self.effectiveUserInterfaceLayoutDirection == UIUserInterfaceLayoutDirectionRightToLeft)
        part.origin.x = all.size.width - part.size.width;
    _fill.frame = part;
    _above.frame = CGRectOffset(all, -part.origin.x, 0);   // both texts stay on top of each other
}

- (void)setProgress:(CGFloat)progress animated:(BOOL)animated
{
    _progress = MIN(MAX(progress, 0), 1);
    self.accessibilityValue = [NSNumberFormatter localizedStringFromNumber:@(_progress) numberStyle:NSNumberFormatterPercentStyle];
    if (!animated) { [self layoutFill]; return; }
    [self layoutIfNeeded];   // only the color moves
    [UIView animateWithDuration:0.4 delay:0
                        options:UIViewAnimationOptionBeginFromCurrentState | UIViewAnimationOptionCurveEaseOut
                     animations:^{ [self layoutFill]; } completion:nil];
}

@end
