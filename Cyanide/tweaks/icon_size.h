//
//  icon_size.h
//  Cyanide
//
//  Icon Size: a single global slider for Home Screen and Dock icon size,
//  expressed as a percentage of the stock size. Built on the verified
//  darksword_layout scaling path (setIconContentScale: on iOS 26/27),
//  without changing the grid's padding. Requires an open SpringBoard session.
//

#ifndef icon_size_h
#define icon_size_h

#include <stdbool.h>

#define kIconSizeMinPct 50
#define kIconSizeMaxPct 150
#define kIconSizeDefaultPct 100

// Applies `percent` (clamped to 50..150) to all Home Screen pages and the Dock.
bool icon_size_apply_in_session(int percent);

// Returns Home Screen and Dock icons to 100% without modifying padding.
bool icon_size_restore_in_session(void);

// True when the SpringBoard layout classes needed for icon scaling exist.
bool icon_size_check_in_session(void);

#endif /* icon_size_h */
