// JinsbSupport.m - the small pieces of jinsb's app that the engine and its tweaks call, wired into Cyanide.
//
//   app_log(line)                 every engine line (Inject, Hook, Pump, Bridge, TweakRT, Prefs) goes to Cyanide's log
//   script_start_all()            the JavaScript script engine is not part of this port
//   sources_prefs_schema(tweak)   the source/package browser is not part of this port
#import <Foundation/Foundation.h>
#import "Script.h"
#import "Sources.h"
#import "../LogTextView.h"

void app_log(const char *line) {
    if (!line) return;
    log_user("%s\n", line);
}

void script_start_all(void) {
    // Compiled tweaks only: nothing to start.
}

NSArray<NSDictionary *> *sources_prefs_schema(NSString *identifier) {
    (void)identifier;
    return nil;
}
