// Just enough UIKit for offsets.m on a Mac.
#import <Foundation/Foundation.h>
@interface UIDevice : NSObject
+ (instancetype)currentDevice;
- (NSString *)systemVersion;
@end
@interface UITextView : NSObject
@end
