//  terminus_beta_build.h
//  Which iOS 27 beta builds may use kernel access and the file tools.

#ifndef TERMINUS_BETA_BUILD_H
#define TERMINUS_BETA_BUILD_H

#include <ctype.h>
#include <stdbool.h>
#include <stdlib.h>
#include <string.h>

// Apple's beta builds look like 24A5390f or 24B5099f: the train (24A is 27.0,
// 24B is 27.1 and 27.2), a 5, three digits and a lowercase letter. Final
// builds have no letter at the end. 24C (27.3) is left out: Apple closed the
// hole there. Only iPhones with an A13 to A20.
//
// Nothing recorded for a final build may be used on these. The core works out
// its addresses from the exact kernelcache, and file access checks every
// record it reads before it writes.
static inline bool TerminusIsBetaBuild(const char *machine, const char *build)
{
    if (!machine || !build) return false;
    if (strncmp(machine, "iPhone", 6) != 0 || !isdigit((unsigned char)machine[6])) return false;
    char *end = NULL;
    const long model = strtol(machine + 6, &end, 10);
    if (*end != ',' || model < 12 || model > 19) return false;
    if (strlen(build) != 8) return false;
    if (strncmp(build, "24A5", 4) != 0 && strncmp(build, "24B5", 4) != 0) return false;
    for (int i = 4; i < 7; i++)
        if (!isdigit((unsigned char)build[i])) return false;
    return islower((unsigned char)build[7]) != 0;
}

#endif
