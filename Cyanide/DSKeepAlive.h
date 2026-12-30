//
//  DSKeepAlive.h
//  Cyanide
//

#import <Foundation/Foundation.h>

void ds_keepalive_apply_enabled(BOOL enabled);
BOOL ds_keepalive_is_running(void);
// Stops the silent audio because nothing needs Cyanide in the background, so
// iOS can suspend it. The setting stays on; the next
// ds_keepalive_apply_enabled(YES) starts it again.
void ds_keepalive_release_idle(void);
