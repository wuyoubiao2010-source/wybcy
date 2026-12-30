//
//  LogViewController.h
//  Cyanide
//
//  Tab host for the live LogTextView ring buffer. Mirrors every printf
//  that the app or in-process tweaks emit, in real time.
//

#import <UIKit/UIKit.h>

@interface LogViewController : UIViewController
// A saved log to show in place of the live one. Set before the view loads.
@property (nonatomic, copy, nullable) NSString *fileText;
@end

// The bottle at the top of the log.
UILabel *log_banner(void);

// The log screens are dark in either appearance, but the sheet around them is
// not: in light mode its title was black on dark, and where iOS rounds the
// sheet's bottom corners, the light screen behind it showed as a thin line.
// Makes the sheet dark and fills its bottom corners with `bottomColor`. Call
// from viewWillLayoutSubviews; does nothing outside a sheet.
void log_use_dark_sheet(UIViewController *screen, UIColor *bottomColor);
// A share button for the log of the current run, or of the newest one when none
// ran since the app was opened.
UIBarButtonItem *log_share_button(UIViewController *screen);
void log_share(UIViewController *screen, id<UIPopoverPresentationControllerSourceItem> _Nullable source);
// Undoes it, for a sheet that goes on with another screen.
void log_restore_sheet(UIViewController *screen);
