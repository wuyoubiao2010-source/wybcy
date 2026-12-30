//
//  LogLine.c
//  Cyanide
//

#include "LogLine.h"

#include <ctype.h>
#include <stddef.h>
#include <string.h>
#include <strings.h>

static bool is_word_char(char c)
{
    return isalnum((unsigned char)c) || c == '_' || c == '-';
}

// `word` in `text`, in any case, not as a part of a longer word. A trailing *
// allows more letters after it.
static const char *find_word(const char *text, const char *word)
{
    size_t length = strlen(word);
    bool prefix = word[length - 1] == '*';
    if (prefix) length--;
    for (const char *p = text; *p; p++) {
        if (strncasecmp(p, word, length) != 0) continue;
        if (p > text && is_word_char(p[-1])) continue;
        if (!prefix && is_word_char(p[length])) continue;
        return p;
    }
    return NULL;
}

static bool has_any(const char *text, const char *const *words)
{
    for (; *words; words++) {
        const char *found = find_word(text, *words);
        // "reboot before retrying" is for the reader to do.
        if (found && !(found - text >= 7 && strncasecmp(found - 7, "before ", 7) == 0)) return true;
    }
    return false;
}

// "failed=0", "errors: 0", "error=none" and "0 failures" report no problem.
static bool counts_nothing(const char *text, const char *found)
{
    const char *after = found;
    while (is_word_char(*after)) after++;
    while (*after == '=' || *after == ':' || *after == ' ') after++;
    if (*after == '0' && !isalnum((unsigned char)after[1]) && after[1] != '.') return true;
    if (strncasecmp(after, "none", 4) == 0 || strncasecmp(after, "nil", 3) == 0 || strncasecmp(after, "(null)", 6) == 0) return true;
    const char *before = found;
    while (before > text && before[-1] == ' ') before--;
    if (before == found || before == text) return false;
    if (before[-1] == '0' && (before - 1 == text || !isalnum((unsigned char)before[-2]))) return true;
    return before - text >= 2 && strncasecmp(before - 2, "no", 2) == 0 &&
           (before - 2 == text || !is_word_char(before[-3]));
}

static LogLineLevel level_of_text(const char *text)
{
    static const char *const failures[] = {
        "failed", "failure", "failures", "error", "errors", "fatal", "panic", "could not", "couldn't",
        "can't be", "unable to", "refusing to", "aborted", "aborting", "unrecoverable", "gave up", NULL };
    // The work goes on after these, so what failed was not the last word.
    static const char *const goesOn[] = {
        "retrying", "will retry", "retried", "trying", "try again", "fall back", "falling back", "fallback", "skip*", "continuing",
        "continue", "creating a new", "instead", "replaced this one", "ignored", "harmless", "missed race",
        "will re-exploit", "stay pending", "stays in the queue", NULL };
    static const char *const warnings[] = {
        "warning", "warnings", "refused", "timed out", "incomplete", "not verified", "did not", "didn't", "not found",
        "wasn't found", "missing", "invalid", "mismatch", "inconsistent", "corrupt*", "stale", "lost", "wedged",
        "stopped early", "needs a restart", "needs a reboot", NULL };
    static const char *const successes[] = { "succeeded", "successful*", NULL };

    for (const char *const *word = failures; *word; word++) {
        const char *found = find_word(text, *word);
        if (found && !counts_nothing(text, found)) return has_any(text, goesOn) ? LogLineWarning : LogLineError;
    }
    for (const char *const *word = warnings; *word; word++) {
        const char *found = find_word(text, *word);
        if (found && !counts_nothing(text, found)) return LogLineWarning;
    }
    if (has_any(text, successes)) return LogLineOK;
    for (const char *p = strstr(text, "0x"); p; p = strstr(p + 2, "0x")) {
        int digits = 0;
        while (isxdigit((unsigned char)p[2 + digits])) digits++;
        if (digits > 5) return LogLineDetail;
    }
    return LogLineInfo;
}

static LogLineLevel worse(LogLineLevel a, LogLineLevel b)
{
    return a > b ? a : b;
}

static void set_source(LogLine *out, const char *name, size_t length)
{
    if (length >= sizeof(out->source)) length = sizeof(out->source) - 1;
    for (size_t i = 0; i < length; i++) out->source[i] = (char)toupper((unsigned char)name[i]);
    out->source[length] = '\0';
}

static bool is_tag(const char *tag, size_t length, const char *name)
{
    return strlen(name) == length && strncmp(tag, name, length) == 0;
}

void log_line_read(const char *line, LogLine *out)
{
    memset(out, 0, sizeof(*out));
    // [HH:MM:SS.mmm]
    if (line[0] == '[' && strlen(line) > 14 && line[3] == ':' && line[6] == ':' && line[9] == '.' && line[13] == ']') {
        line += 14;
        if (*line == ' ') line++;
    }
    // Lines below a step are indented; the column they are shown in does that.
    while (*line == ' ') line++;
    out->text = line;
    if (line[0] == '#') {
        out->heading = true;
        out->level = LogLineDetail;
        return;
    }

    const char *close = line[0] == '[' ? strchr(line, ']') : NULL;
    size_t length = close ? (size_t)(close - line - 1) : 0;
    if (length == 0 || length > 60 || strncmp(line, "[0x", 3) == 0) {
        out->level = level_of_text(line);
        return;
    }
    const char *tag = line + 1;
    const char *text = close + 1;
    while (*text == ' ') text++;

    // Internals name the function and the line they come from.
    const char *colon = memchr(tag, ':', length);
    if (colon && colon + 1 < close && strspn(colon + 1, "0123456789") == (size_t)(close - colon - 1)) {
        bool remote = false;
        for (const char *p = tag; p + 11 <= close; p++) remote = remote || strncmp(p, "remote_call", 11) == 0;
        set_source(out, remote ? "RC" : "KERNEL", remote ? 2 : 6);
        out->text = tag;
        out->level = level_of_text(text);
        if (out->level == LogLineInfo) out->level = LogLineDetail;
        return;
    }

    out->text = text;
    out->level = level_of_text(text);

    // A few tags say how bad it is, and not who wrote it.
    bool plus = is_tag(tag, length, "+") || is_tag(tag, length, "i") || is_tag(tag, length, "*");
    if (plus || is_tag(tag, length, "-") || is_tag(tag, length, "!")) {
        set_source(out, "KERNEL", 6);
        if (!plus) out->level = worse(out->level, LogLineWarning);
        else if (out->level == LogLineInfo) out->level = LogLineDetail;
        return;
    }
    bool ok = is_tag(tag, length, "OK"), warning = is_tag(tag, length, "WARN"), error = is_tag(tag, length, "FAIL");
    if (ok || warning || error) {
        set_source(out, "CYANIDE", 7);
        out->level = ok ? LogLineOK : warning ? LogLineWarning : LogLineError;
        return;
    }
    if (is_tag(tag, length, "DONE")) {
        set_source(out, "RUN", 3);
        out->level = out->level >= LogLineWarning ? LogLineWarning : LogLineOK;
        return;
    }
    size_t end = length;    // "RepoTweaks ERROR", "JS ERROR"
    if (length > 6 && strncmp(close - 6, " ERROR", 6) == 0) {
        end -= 6;
        out->level = LogLineError;
    }
    set_source(out, tag, end);
    if (strncmp(tag, "RUN", 3) == 0 || is_tag(tag, length, "PLAN")) {
        if (out->level < LogLineWarning) out->level = LogLineStep;
    } else if (is_tag(tag, length, "RC") || is_tag(tag, length, "R_OBJC") || is_tag(tag, length, "EXCPORT") ||
               is_tag(tag, length, "TIME")) {
        // "now REFUSED" is the gate doing its work.
        if (out->level == LogLineInfo || strstr(text, "now REFUSED")) out->level = LogLineDetail;
    } else if (is_tag(tag, length, "UPDATE") || is_tag(tag, length, "RepoTweaks")) {
        // No connection: nothing is broken.
        if (out->level == LogLineError && end == length) out->level = LogLineWarning;
    }
}

const char *log_line_level_name(LogLineLevel level)
{
    switch (level) {
        case LogLineWarning: return "WARN";
        case LogLineError:   return "ERROR";
        default:             return NULL;
    }
}
