//
//  LogLine.h
//  Cyanide
//
//  How a line of the log is shown: its severity, who wrote it, and the text.
//  For the screen only; the log files keep every line as it was written.
//

#ifndef LogLine_h
#define LogLine_h

#include <stdbool.h>

typedef enum {
    LogLineInfo,
    LogLineDetail,      // addresses and internals: as harmless as Info, but quieter
    LogLineStep,        // a step of the run
    LogLineOK,
    LogLineWarning,
    LogLineError,
} LogLineLevel;

#define LOG_LINE_SOURCE_WIDTH 10

typedef struct {
    LogLineLevel level;
    char source[32];        // in capitals; empty for a line that belongs to the one before
    const char *text;       // the rest of the line, inside the string that was read
    bool heading;           // a line of the file's own header
} LogLine;

void log_line_read(const char *line, LogLine *out);
// "WARN" and "ERROR"; NULL for the rest, which its color tells apart.
const char *log_line_level_name(LogLineLevel level);

#endif
