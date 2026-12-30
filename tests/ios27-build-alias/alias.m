// Runs the real profile and RemoteCall lookups as different phones.
#import <Foundation/Foundation.h>
#import <sys/sysctl.h>
static const char *gMachine, *gBuild;
static int fake_sysctlbyname(const char *name, void *out, size_t *size, void *n, size_t nl) {
    const char *s = !strcmp(name, "hw.machine") ? gMachine : !strcmp(name, "kern.osversion") ? gBuild : NULL;
    if (!s || *size < strlen(s) + 1) return -1;
    *size = strlen(s) + 1;
    memcpy(out, s, *size);
    return 0;
}
#define sysctlbyname fake_sysctlbyname
#import "target_profile.m"
#import "offsets_24a94425.h"
uint64_t TerminusResolvedAllproc, TerminusResolvedPidHashDescriptor, TerminusResolvedPlatformTaskPolicy;
uint32_t TerminusResolvedProcTaskOffset, TerminusResolvedThreadTROOffset,
         TerminusResolvedThreadROTaskOffset, TerminusResolvedTaskSharedSlideOffset;

int main(int argc, char **argv) { @autoreleasepool { // <machine> <build>
    gMachine = argv[1]; gBuild = argv[2];
    printf("%s %d\n", KRWTargetProfileName(KRWTargetProfileFind(@(gMachine), @(gBuild))).UTF8String,
           (int)KRWDuoRemoteCallCurrentTarget());
    return 0;
} }
