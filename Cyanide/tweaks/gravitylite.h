//
//  gravitylite.h
//  RemoteCall-only core port of Julio Verne's Gravity tweak.
//

#ifndef gravitylite_h
#define gravitylite_h

#import <stdbool.h>

typedef struct {
    bool includeDock;
    bool allowsRotation;
    double magnitude;
    double bounce;
    double friction;
    double resistance;
    double angularResistance;
    double explosionForce;
} GravityLiteConfig;

bool gravitylite_apply_in_session(GravityLiteConfig config);
bool gravitylite_stop_in_session(void);
bool gravitylite_explosion_in_session(double force);
bool gravitylite_update_gravity_angle_in_session(double angle, double magnitude);
// Experimental: reads the pan gesture of the group being dragged, or of the
// first group that has one. Location is in that group's overlay coordinates.
// Requires an active SpringBoard RemoteCall session. Out params may be NULL.
bool gravitylite_poll_drag(double *outTranslationX, double *outTranslationY,
                           double *outLocationX, double *outLocationY, int *outState);
// Drives the drag attachment from a polled UIGestureRecognizerState:
// 1 grabs the icon under the finger, 2 moves it, 3+ releases it.
// Polling usually misses the momentary Began/Ended states, so a 2 with no
// drag in progress also grabs, and a 0 with one in progress also releases.
void gravitylite_apply_drag_in_session(double locationX, double locationY, int state);
void gravitylite_forget_remote_state(void);

#endif /* gravitylite_h */
