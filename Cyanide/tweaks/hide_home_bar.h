//
//  hide_home_bar.h
//  Cyanide
//

#ifndef hide_home_bar_h
#define hide_home_bar_h

#include <stdbool.h>

// Both change the bar's height in SpringBoard's own settings, once. Nothing is
// written to disk; a respring brings the bar back. Need an open SpringBoard
// session.
bool hide_home_bar_apply_in_session(void);
bool hide_home_bar_restore_in_session(void);

#endif /* hide_home_bar_h */
