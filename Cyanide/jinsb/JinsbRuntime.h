// JinsbRuntime.h - starts and stops the jinsb engine (the SpringBoard call channel and hooks) from Cyanide's settings.
//
// What jinsb's own app does in ViewController.m: one kernel session builds the call pumps into SpringBoard, closes
// again, then the bridge puts its hooks in and SpringBoard keeps this app alive with an assertion. The engine is
// started once per run of the app: a second bootstrap into a SpringBoard whose main thread already waits on our
// hooks would borrow that thread again and freeze the phone.
#import <Foundation/Foundation.h>

BOOL jinsb_engine_ready(void);                          // 1 = the bridge and its tweaks are running under SpringBoard
NSString *jinsb_engine_status(void);                    // one line for the settings screen
// Starts the engine on a background queue; `completion` is called on the main queue.
void jinsb_engine_start(void (^completion)(BOOL ok, NSString *message));
// SpringBoard back to stock (hooks out). The engine itself stays loaded for this run of the app.
void jinsb_engine_remove_hooks(void);
BOOL jinsb_engine_keepalive_held(void);                 // 1 = SpringBoard keeps the app alive in the background
// Cyanide's own lifecycle (SceneDelegate -> SettingsViewController): a suspended app cannot answer SpringBoard's
// hooked calls, so without a keep-alive the hooks leave on backgrounding and go back in on foregrounding.
void jinsb_engine_backgrounded(void);
void jinsb_engine_foregrounded(void);
