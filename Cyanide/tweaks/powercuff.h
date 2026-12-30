//
//  powercuff.h
//  Native port of rpetrich's Powercuff via the Cyanide remote-call bridge.
//

#ifndef powercuff_h
#define powercuff_h

#import <stdbool.h>

bool powercuff_apply(const char *level);
// The thermalmonitord the last successful powercuff_apply() set (0: none).
int powercuff_applied_pid(void);

#endif
