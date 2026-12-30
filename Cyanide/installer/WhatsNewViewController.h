//
//  WhatsNewViewController.h
//  Cyanide
//
//  The newest changelog entry as a sheet, shown once for each new text.
//

#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN

@interface WhatsNewViewController : UIViewController

// nil when there is nothing the user hasn't seen.
+ (nullable instancetype)unseenWhatsNew;

@property (nonatomic, copy, nullable) void (^onClose)(void);

@end

NS_ASSUME_NONNULL_END
