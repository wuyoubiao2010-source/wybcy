// JinsbRuntime.m - see JinsbRuntime.h.
#import "JinsbRuntime.h"
#import "Kernel.h"
#import "Inject.h"
#import "Bridge.h"
#import "Prefs.h"
#import "../LogTextView.h"

extern int g_inj_ready;
extern void app_log(const char *line);

static void inject_hook(void) {
    int r = inject_bootstrap();
    app_log(r == 2 ? "[INJ] RESULT: target threads armed" : r ? "[INJ] RESULT: bootstrap failed" : "[INJ] RESULT: SpringBoard call channel ready");
}

BOOL jinsb_engine_ready(void) {
    return g_rl_ready != 0;
}

NSString *jinsb_engine_status(void) {
    if (g_rl_ready) {
        return g_rl_keepalive ? @"The engine is running in SpringBoard (keep-alive held)."
                              : @"The engine is running in SpringBoard (no keep-alive: keep Cyanide open).";
    }
    if (g_inj_ready) return @"The call channel is open but the bridge is not running.";
    return @"Not started. Start the engine to put the selected tweaks into SpringBoard.";
}

void jinsb_engine_start(void (^completion)(BOOL ok, NSString *message)) {
    if (g_rl_ready) {
        // A second bootstrap would borrow SpringBoard's main thread again and freeze the phone.
        if (completion) dispatch_async(dispatch_get_main_queue(), ^{ completion(YES, @"The engine is already running. Close and reopen Cyanide to start it with other tweaks."); });
        return;
    }
    dispatch_async(dispatch_get_global_queue(QOS_CLASS_USER_INITIATED, 0), ^{
        @autoreleasepool {
            BOOL ok = NO; NSString *message = nil;
            if (g_inj_ready) {
                message = @"The call channel was already opened in this run; close and reopen Cyanide.";
            } else {
                app_log("[JINSB] starting the engine");
                prefs_keep_copy();
                int rc = kernel_run(inject_hook);
                if (rc != 0) {
                    message = @"Kernel read/write is not available. Check that this device and iOS build are supported.";
                } else if (g_inj_ready && rl_start() == 0) {
                    rl_keepalive();
                    app_log("=== ready ===");
                    rl_log(@"Keep this app open in the background: closing it or a respring removes the tweaks.");
                    ok = YES; message = @"The tweaks are running in SpringBoard.";
                } else {
                    message = @"The call channel could not be opened in this SpringBoard.";
                }
            }
            if (completion) dispatch_async(dispatch_get_main_queue(), ^{ completion(ok, message); });
        }
    });
}

void jinsb_engine_remove_hooks(void) {
    if (!g_rl_ready) return;
    rl_hooks_remove_all();
}

BOOL jinsb_engine_keepalive_held(void) {
    return g_rl_keepalive != 0;
}

void jinsb_engine_backgrounded(void) {
    if (g_rl_ready && !g_rl_keepalive && !g_inj_local) {
        app_log("[HOOK] going to the background without keep-alive: hooks removed until Cyanide is opened again");
        rl_hooks_remove_all();
    }
}

void jinsb_engine_foregrounded(void) {
    if (g_rl_ready && !g_rl_keepalive && !g_inj_local) {
        dispatch_async(dispatch_get_global_queue(QOS_CLASS_USER_INITIATED, 0), ^{ rl_hooks_install_pending(); });
    }
}
