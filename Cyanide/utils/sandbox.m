#import <Foundation/Foundation.h>
#import "sandbox.h"
#import "../kexploit/terminus_backend.h"
#import "../kexploit/terminus_sbx.h"
#include <unistd.h>

int patch_sandbox_ext(void) {
    // On iOS 27 (Terminus), issue and consume real root file tokens instead
    // of rewriting an extension record's class/path string in place. Never
    // fall back to the in-place rewrite on a Terminus target: it writes 0x20
    // zone windows over small, MTE-tagged extension objects.
    if (terminus_backend_target_supported()) {
        NSString *error = nil;
        if (terminus_sbx_escape(&error)) return 0;
        printf("[SANDBOX] Terminus root token escape failed: %s\n",
               error.UTF8String ?: "unknown error");
        return -1;
    }

    return -1;
}

int check_sandbox_var_rw(void) {
    pid_t pid = getpid();
    int r = sandbox_check(pid, "file-read-data",  SANDBOX_FILTER_PATH | SANDBOX_CHECK_NO_REPORT, "/private/var");
    int w = sandbox_check(pid, "file-write-data", SANDBOX_FILTER_PATH | SANDBOX_CHECK_NO_REPORT, "/private/var");
    return (r == 0 && w == 0) ? 0 : -1;
}
