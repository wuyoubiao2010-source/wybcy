//
//  LaraViewController.h
//  Cyanide
//
//  Settings → Lara: tools ported from lara by rooootdev
//  (https://github.com/rooootdev/lara), with his permission.
//

#import <UIKit/UIKit.h>
#import "installer/CYNotice.h"

typedef NS_ENUM(NSInteger, LaraTool) {
    LaraToolPerformanceHUD,
    LaraToolDebugOverlay,
    LaraToolUpsideDown,
    LaraToolHiddenSettings,
    LaraToolJIT,
    LaraToolAppLimit,
    LaraToolCards,
    LaraToolDecrypt,
    LaraToolSpringBoard,
    LaraToolFonts,
};

@interface LaraViewController : CYToolTableViewController
- (instancetype)initWithTool:(LaraTool)tool;
@end
