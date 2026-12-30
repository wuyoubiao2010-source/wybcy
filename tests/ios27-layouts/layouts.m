// Runs the real offsets_init() and approval check as one phone.
// usage: layouts <machine> <build> <ios> <cpufamily>
#import <UIKit/UIKit.h>
#import <sys/sysctl.h>
#import <mach/machine.h>

static const char *gMachine, *gBuild, *gVersion;
static uint32_t gFamily;
static int fake_sysctlbyname(const char *name, void *out, size_t *size, void *n, size_t nl) {
    const char *s = !strcmp(name, "hw.machine") ? gMachine : !strcmp(name, "kern.osversion") ? gBuild : !strcmp(name, "kern.osproductversion") ? gVersion : NULL;
    if (s) {
        size_t need = strlen(s) + 1;
        if (out) { if (*size < need) return -1; memcpy(out, s, need); }
        *size = need;
        return 0;
    }
    uint32_t v = !strcmp(name, "hw.cpufamily") ? gFamily : CPU_SUBTYPE_ARM64E;
    if (out) memcpy(out, &v, 4);
    *size = 4;
    return 0;
}
@implementation UIDevice
+ (instancetype)currentDevice { static UIDevice *d; return d ?: (d = [self new]); }
- (NSString *)systemVersion { return @(gVersion); }
@end

#define sysctlbyname fake_sysctlbyname
#import "offsets.m"
void log_write(const char *s) {} // printf goes to the app log
uint64_t TerminusResolvedAllproc, TerminusResolvedPidHashDescriptor, TerminusResolvedPlatformTaskPolicy;
uint32_t TerminusResolvedProcTaskOffset, TerminusResolvedThreadTROOffset,
         TerminusResolvedThreadROTaskOffset, TerminusResolvedTaskSharedSlideOffset;
static NSString *TerminusSysctl(NSString *name) {
    char v[64]; size_t n = sizeof(v);
    return sysctlbyname(name.UTF8String, v, &n, NULL, 0) ? nil : @(v);
}
#import "terminus_beta_build.h"
#import "approval.inc" // cut out of terminus_backend.m by the test script
bool terminus_backend_target_supported(void) {
    if (!CyanideOSAllowed()) return false;
    return TerminusCyanideOffsetsSupported(TerminusSysctl(@"hw.machine"), TerminusSysctl(@"kern.osversion")) ||
           TerminusIsBetaBuild(gMachine, gBuild);
}
bool terminus_backend_file_tools_only(void) {
    return !TerminusCyanideOffsetsSupported(TerminusSysctl(@"hw.machine"), TerminusSysctl(@"kern.osversion")) &&
           TerminusIsBetaBuild(gMachine, gBuild);
}

int main(int argc, char **argv) { @autoreleasepool {
    gMachine = argv[1]; gBuild = argv[2]; gVersion = argv[3]; gFamily = (uint32_t)strtoul(argv[4], NULL, 0);
    if (!terminus_backend_target_supported()) { fputs("blocked\n", stdout); return 0; }
    offsets_init();
    fprintf(stdout, "files_only=0x%x\n", terminus_backend_file_tools_only());
#define P(x) fprintf(stdout, #x "=0x%llx\n", (unsigned long long)(x))
    P(VM_MIN_KERNEL_ADDRESS); P(VM_MAX_KERNEL_ADDRESS); P(t1sz_boot); P(smr_base);
    P(off_thread_machine_flags); P(off_thread_machine_contextdata); P(off_thread_machine_upcb);
    P(off_thread_machine_kstackptr); P(off_thread_machine_cpu_data); P(off_thread_machine_rop_pid);
    P(off_thread_machine_jop_pid); P(off_thread_t_tro); P(off_thread_ctid); P(off_thread_options);
    P(off_thread_mutex_lck_mtx_data); P(off_thread_mach_exc_info_code); P(off_thread_mach_exc_info_os_reason);
    P(off_thread_mach_exc_info_exception_type); P(off_thread_ast); P(off_thread_task_threads_next);
    P(off_proc_p_name); P(off_proc_ro_p_ucred); P(off_task_task_exc_guard); P(off_task_map); P(off_proc_p_pid);
    P(off_proc_p_textvp); P(off_vm_map_hdr); P(off_vm_map_header_nentries);
    P(off_vm_map_entry_vme_object_or_delta);
    return 0;
} }
