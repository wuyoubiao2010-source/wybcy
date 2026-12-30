"""Compile offset initialization against a simulated device, without kernel access."""
import pathlib
import re
import subprocess

ROOT = pathlib.Path(__file__).resolve().parents[2]
FIELDS = re.findall(r'extern (?:uint32_t|uint64_t) (\w+);', (ROOT / 'Cyanide/kexploit/offsets.h').read_text())

def compile_offsets(source, directory):
    source = re.sub(r'^#(?:import|include).*$', '', source, flags=re.M)
    # Snapshot-only compatibility for the original accumulated initializer.
    source = re.sub(r'SYSTEM_VERSION_GREATER_THAN_OR_EQUAL_TO\(@"[^"]+"\)', 'true', source)
    source = re.sub(r'SYSTEM_VERSION_LESS_THAN\(@"[^"]+"\)', 'false', source)
    prefix = r'''
#include <stdio.h>
#include <stdlib.h>
#include <stdbool.h>
#include <string.h>
#include <stdint.h>
#include <sys/sysctl.h>
#include "machine_info.h"
static const char *machine = "iPhone12,3", *build = "24B156";
static uint32_t family;
static bool beta;
static int fake_sysctl(const char *name, void *out, size_t *size, void *in, size_t inlen) {
    if (!strcmp(name, "hw.cpufamily")) { memcpy(out, &family, sizeof(family)); return 0; }
    if (!strcmp(name, "hw.cpusubtype")) { int v = CPU_SUBTYPE_ARM64E; memcpy(out, &v, 4); return 0; }
    const char *s = !strcmp(name, "hw.machine") ? machine : !strcmp(name, "kern.osversion") ? build : NULL;
    if (!s) return -1;
    snprintf(out, *size, "%s", s); *size = strlen(s) + 1; return 0;
}
#define sysctlbyname fake_sysctl
uint64_t TerminusResolvedAllproc, TerminusResolvedPidHashDescriptor, TerminusResolvedPlatformTaskPolicy;
uint32_t TerminusResolvedProcTaskOffset, TerminusResolvedThreadTROOffset, TerminusResolvedThreadROTaskOffset, TerminusResolvedTaskSharedSlideOffset;
#include "offsets_24a94425.h"
static bool terminus_backend_target_supported(void) { return true; }
static bool terminus_backend_file_tools_only(void) { return beta; }
static bool CyanideOSAllowed(void) { return true; }
'''
    main = '\nint main(int argc, char **argv) { machine=argv[1]; build=argv[2]; family=strtoul(argv[3],NULL,0); beta=atoi(argv[4]); offsets_init();\n'
    main += '\n'.join(f'printf("{f}=%llu\\n", (unsigned long long){f});' for f in FIELDS if re.search(r'\b'+f+r'\s*=', source))
    main += '\nreturn 0; }\n'
    path = pathlib.Path(directory, 'offsets.c')
    path.write_text(prefix + source + main)
    exe = pathlib.Path(directory, 'offsets')
    subprocess.run(['clang','-w','-fblocks', '-I'+str(ROOT/'Cyanide/kexploit'), '-I'+str(ROOT/'Cyanide/terminus/sources/krw'), str(path), '-o', str(exe)], check=True)
    return exe

def values(exe, machine, build, family, beta):
    output = subprocess.check_output([str(exe), machine, build, str(family), str(int(beta))], text=True)
    return {k:int(v) for k,v in (l.split('=') for l in output.splitlines())}
