//
//  CarrierAliasViewController.h
//  Cyanide
//
//  Editor for Carrier Alias: the carriers found on this device and the names
//  to show for them. Any other carrier can be added by typing its name.
//

#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN

@interface CarrierAliasViewController : UITableViewController

// onChange gets the complete new list after every edit.
- (instancetype)initWithRules:(nullable NSArray *)rules
                     onChange:(void (^)(NSArray<NSDictionary *> *rules))onChange;

@end

NS_ASSUME_NONNULL_END
