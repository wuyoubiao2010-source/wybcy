//
//  ToolProgressViewController.h
//  Cyanide
//
//  Sheet shown while a tool works (App Decrypt, Font Overwrite): the steps,
//  what it is doing, how far it is and for how long, then the result.
//

#import <UIKit/UIKit.h>

@interface ToolProgressViewController : UIViewController

// `steps` in English. From step `measured` on, `fraction` is shown as a
// percentage; NSNotFound if the tool can't measure its work, then the bar
// moves with the steps. `detail`: the text for the first step.
- (instancetype)initWithTitle:(NSString *)title icon:(UIImage *)icon steps:(NSArray<NSString *> *)steps
                 measuredFrom:(NSInteger)measured detail:(NSString *)detail;

// Main queue only.
- (void)showStep:(NSInteger)step detail:(NSString *)detail fraction:(double)fraction;

// Ends the progress. The action gets the sheet and its button; without an
// actionTitle there is only the button that closes the sheet.
- (void)finishWithTitle:(NSString *)title message:(NSString *)message actionTitle:(NSString *)actionTitle
             closeTitle:(NSString *)closeTitle action:(void (^)(UIViewController *sheet, UIView *source))action;
- (void)failWithTitle:(NSString *)title message:(NSString *)message;

@end
