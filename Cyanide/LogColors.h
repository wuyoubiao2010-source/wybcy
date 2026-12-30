//
//  LogColors.h
//  Cyanide
//
//  The colors of the log screens. Apart from LogTextView.h, which code without
//  a user interface includes too.
//

#import <UIKit/UIKit.h>

UIColor *log_background_color(void);
// `dark` in the colors of the log, else the color of any other text.
UIColor *log_text_color(UIColor *dark);
UIColor *log_green_color(void);
