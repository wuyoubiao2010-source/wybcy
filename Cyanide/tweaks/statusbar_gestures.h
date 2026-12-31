//
//  statusbar_gestures.h
//  Cyanide
//
//  Status Bar Gestures: installs a transparent, top-of-status-bar hit view in
//  SpringBoard with a double-tap and/or long-press gesture. Actions are
//  dispatched to existing SpringBoard selectors, so nothing is swizzled and a
//  respring removes everything. Requires an open SpringBoard session.
//

#ifndef statusbar_gestures_h
#define statusbar_gestures_h

#include <stdbool.h>

typedef enum {
    StatusBarGestureActionNone           = 0,
    StatusBarGestureActionLock           = 1,
    StatusBarGestureActionHome           = 2,
    StatusBarGestureActionControlCenter  = 3,
} StatusBarGestureAction;

typedef enum {
    StatusBarGestureZoneFull  = 0,
    StatusBarGestureZoneLeft  = 1,
    StatusBarGestureZoneRight = 2,
} StatusBarGestureZone;

typedef struct {
    int  doubleTapAction;    // StatusBarGestureAction
    bool longPressLock;      // long press locks the device
    int  zone;               // StatusBarGestureZone
    int  longPressDelayMs;   // 300..1200
} StatusBarGesturesConfig;

// Replaces any previous installation with `config`. Returns true when at
// least one gesture was installed and verified.
bool statusbar_gestures_apply_in_session(StatusBarGesturesConfig config);

// Removes the catcher view and its gestures from SpringBoard.
bool statusbar_gestures_restore_in_session(void);

// Logs the current installation state; returns true when the catcher is still
// attached to its window.
bool statusbar_gestures_check_in_session(void);

#endif /* statusbar_gestures_h */
