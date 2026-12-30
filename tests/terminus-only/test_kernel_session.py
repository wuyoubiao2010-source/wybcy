#!/usr/bin/env python3
"""Exercise the production session adapter using a memory-only mock backend."""
import pathlib
import re
import subprocess
import tempfile

ROOT = pathlib.Path(__file__).resolve().parents[2]
source = (ROOT / 'Cyanide/kexploit/kernel_session.m').read_text()
header = (ROOT / 'Cyanide/kexploit/kernel_session.h').read_text()
strip = lambda s: re.sub(r'^#import.*$', '', s, flags=re.M)
mock = r'''
#import <Foundation/Foundation.h>
#include <mach/mach.h>
#include <assert.h>
#include <stdatomic.h>
#include <string.h>
#define log_user printf
static bool allowed=true, supported=true, ready, helper, helper_client;
static bool fail_read, fail_write, invalid_header, invalid_base, fail_start;
static int starts, attaches, writes, reads, notices, shutdowns;
static uint64_t base=0xfffffff007004000ULL, slide=0x4000;
static bool CyanideOSAllowed(void) { return allowed; }
static bool terminus_backend_target_supported(void) { return supported; }
static bool terminus_backend_is_ready(void) { return ready; }
static bool terminus_backend_helper_available(void) { return helper; }
static bool terminus_backend_helper_attach(void) { attaches++; helper_client=helper; ready|=helper; return helper; }
static bool terminus_backend_shutdown(void) { shutdowns++; ready=false; return true; }
static int terminus_backend_start(void) { starts++; ready=!fail_start; return fail_start ? -1:0; }
static uint64_t terminus_backend_kernel_base(void) { return invalid_base ? 0 : base; }
static uint64_t terminus_backend_kernel_slide(void) { return slide; }
static void offsets_init(void) { assert(allowed && supported); }
static bool is_kaddr_valid(uint64_t v) { return (v>>48)==0xffff; }
static int terminus_backend_read(uint64_t a, void *b, size_t n) {
    reads++;
    if (fail_read) return -1;
    memset(b, 0xa5, n);
    if (n==8 && (a==base || a==base-0x8000)) {
        uint64_t magic=invalid_header ? 0 : 0x100000cfeedfacfULL;
        memcpy(b,&magic,8);
    }
    return 0;
}
static int terminus_backend_write(uint64_t a, const void *b, size_t n) { writes++; return fail_write ? -1:0; }
'''
cases = r'''
int main(void) {
    @autoreleasepool {
        uint8_t b[32]; memset(b,1,32);
        assert(!early_kread_checked(base,b,32));
        for(int i=0;i<32;i++) assert(b[i]==0);
        assert(reads==0 && krw_op_error()); krw_op_error_clear();
        // Admission precedes offset access, helper attachment and acquisition.
        allowed=false; assert(kernel_session_start()==-1 && kernel_session_recover()==-1);
        allowed=true; supported=false; assert(kernel_session_start()==-1 && kernel_session_recover()==-1);
        assert(starts==0 && attaches==0);
        supported=true;
        // Recovery without a helper never runs a fresh acquisition.
        assert(kernel_session_recover()==-1 && starts==0 && attaches==0);
        kernel_session_set_full_run_notice(^{ notices++; });
        fail_start=true; assert(kernel_session_start()==-1 && notices==1 && !kernel_session_active());
        fail_start=false; assert(kernel_session_start()==0 && kernel_session_ready());
        int acquired=starts; assert(kernel_session_start()==0 && starts==acquired);
        // Valid reads and writes, including precise failure and range behavior.
        assert(early_kread_checked(base+0x100,b,32) && b[0]==0xa5);
        assert(early_kwrite32bytes_checked(base+0x100,b));
        int before=writes; uint64_t errors=krw_op_error_count();
        assert(!early_kread_checked(0,b,32)); assert(!early_kread_checked(UINT64_MAX-3,b,8));
        assert(!early_kwrite32bytes_checked(UINT64_MAX-3,b)); assert(writes==before);
        assert(krw_op_error_count()==errors+3);
        fail_read=true; memset(b,1,32); assert(!early_kread_checked(base,b,32));
        for(int i=0;i<32;i++) assert(b[i]==0);
        before=writes; early_kwritebuf(base,b,8); assert(writes==before); fail_read=false;
        fail_write=true; assert(!early_kwrite32bytes_checked(base,b)); fail_write=false;
        assert(kernel_session_shutdown() && !kernel_session_active() && !g_kernel_base && !g_kernel_slide);
        // Failed verification cannot reuse the previous kernel base.
        invalid_header=true; assert(kernel_session_start()==-1 && !g_kernel_base && !kernel_session_active());
        invalid_header=false; invalid_base=true; assert(kernel_session_start()==-1 && !kernel_session_active());
        invalid_base=false;
        // Existing helper restores current behavior without triggering a fresh-run notice.
        helper=true; int old_notices=notices; assert(kernel_session_recover()==0 && kernel_session_ready());
        assert(notices==old_notices);
        kernel_session_set_full_run_notice(nil); assert(kernel_session_shutdown());
        // No inactive read or write ever reaches an alternate carrier.
        before=writes; assert(!early_kwrite32bytes_checked(base,b) && writes==before);
    }
    puts("ok Terminus-only admission, recovery, I/O and teardown");
}
'''
with tempfile.TemporaryDirectory() as tmp:
    p = pathlib.Path(tmp,'session.m'); p.write_text(mock+strip(header)+strip(source)+cases)
    exe = pathlib.Path(tmp,'session')
    subprocess.run(['clang','-fobjc-arc','-fblocks','-Werror=implicit-function-declaration','-Wno-format',str(p),'-framework','Foundation','-o',str(exe)],check=True)
    subprocess.run([str(exe)],check=True)
