//
//  SideTabBar.h
//  Cyanide
//
//  The tabs of a phone in landscape: icons in a glass capsule at the side
//  without the camera, with the pending changes in a bubble below it.
//

#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN

API_AVAILABLE(ios(26.0))
@interface SideTabBar : UIView

// What it takes up from the edge of the screen, with the gap to the content.
@property (class, nonatomic, readonly) CGFloat occupiedWidth;

@property (nonatomic, copy, nullable) void (^onSelect)(NSUInteger index);
@property (nonatomic, copy, nullable) void (^onQueueTap)(void);
@property (nonatomic, readonly) UIView *queueBubble;

- (void)showItems:(NSArray<UITabBarItem *> *)items selectedIndex:(NSUInteger)selectedIndex;
// The bubble is hidden when nothing is queued and nothing runs.
- (void)showQueueCount:(NSInteger)count running:(BOOL)running animated:(BOOL)animated;
// The capsule is centered at that side of `bounds`.
- (void)placeInBounds:(CGRect)bounds onLeft:(BOOL)onLeft;

@end

NS_ASSUME_NONNULL_END
