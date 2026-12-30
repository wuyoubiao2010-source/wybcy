//
//  QueuePopupBar.h
//  Cyanide
//
//  Sileo-style persistent popup bar sitting above the tab bar. Visible when
//  the package queue is non-empty.
//

#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN

@interface QueuePopupBar : UIView

// For the tab bar's accessory (iOS 26 and later): only the content. The system
// draws the glass around it, and the owner shows and hides the accessory.
- (instancetype)initForTabAccessory;

@property (nonatomic, copy, nullable) void (^onTap)(void);

// When YES the bar stays hidden regardless of queue state (e.g. while a
// full-screen pushed view like the Process Viewer is on top). Setting it back
// to NO re-evaluates the queue and restores previous visibility.
@property (nonatomic, assign) BOOL suppressed;

// While the changes are being applied: says so, whatever is in the queue.
@property (nonatomic, assign) BOOL running;

// Refreshes the count label and animates show/hide based on the queue state.
- (void)refreshFromQueueAnimated:(BOOL)animated;

@end

NS_ASSUME_NONNULL_END
