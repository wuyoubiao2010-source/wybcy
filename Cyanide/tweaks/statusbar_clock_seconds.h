//
//  statusbar_clock_seconds.h
//  Rewrites SpringBoard's system status-bar clock label in place to include
//  seconds, without creating any extra overlay window.
//

#ifndef statusbar_clock_seconds_h
#define statusbar_clock_seconds_h

#import <stdbool.h>
#import <stdint.h>

// Finds the system status-bar clock label (STUIStatusBarStringView / UILabel)
// and sets its text to HH:mm:ss (or the 12-hour equivalent with seconds).
// Returns true only when the clock label was found and updated.
bool statusbar_clock_seconds_apply_in_session(bool showSeconds);

// Restores the stock HH:mm / h:mm a text when seconds were applied.
bool statusbar_clock_seconds_stop_in_session(void);

// Clears cached remote pointers after a SpringBoard restart.
void statusbar_clock_seconds_forget_remote_state(void);

#endif /* statusbar_clock_seconds_h */
