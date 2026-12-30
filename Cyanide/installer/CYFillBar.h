//
//  CYFillBar.h
//  Cyanide
//

#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN

// Takes the place of a main button while its action runs: same shape and text,
// and the color pours in from the leading edge as the work gets done.
@interface CYFillBar : UIView
@property (nonatomic, copy, nullable) NSString *title;   // localized
- (void)setProgress:(CGFloat)progress animated:(BOOL)animated;
@end

NS_ASSUME_NONNULL_END
