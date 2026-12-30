//
//  carrier_alias_rules.h
//  Matching and merging of carrier names, shared by the tweak and its tests.
//

#ifndef carrier_alias_rules_h
#define carrier_alias_rules_h

#include <stdbool.h>
#include <stddef.h>
#include <string.h>
#include <strings.h>

#define CARRIER_ALIAS_NAME_MAX 96   // UTF-8 bytes, with the terminator

// The user's rule: show `carrier` as `shown`.
typedef struct {
    char carrier[CARRIER_ALIAS_NAME_MAX];
    char shown[CARRIER_ALIAS_NAME_MAX];
} CarrierAliasRule;

// A rename from a carrier bundle's own StatusBarImages list. `original` is
// what the bundle shows, `shown` what it shows with the user's rules.
typedef struct {
    char carrier[CARRIER_ALIAS_NAME_MAX];
    char original[CARRIER_ALIAS_NAME_MAX];
    char shown[CARRIER_ALIAS_NAME_MAX];
    bool prefix;
} CarrierAliasNativeRule;

typedef enum {
    CARRIER_ALIAS_MERGE_OK = 0,
    CARRIER_ALIAS_MERGE_FULL,
    CARRIER_ALIAS_MERGE_CONFLICT,
} CarrierAliasMergeResult;

// SpringBoard compares carrier names without case and spaces.
static inline bool carrier_alias_same_name(const char *a, const char *b)
{
    for (;;) {
        while (*a == ' ') a++;
        while (*b == ' ') b++;
        if (!*a || !*b) return *a == *b;
        if (strncasecmp(a, b, 1) != 0) return false;
        a++;
        b++;
    }
}

static inline const CarrierAliasRule *carrier_alias_find(const CarrierAliasRule *rules, size_t count,
                                                         const char *carrier)
{
    for (size_t i = 0; i < count; i++) {
        if (carrier_alias_same_name(rules[i].carrier, carrier)) return &rules[i];
    }
    return NULL;
}

// The user's rule for a name that differs only by line breaks or tabs. Some
// carriers send "Name\n"; the editor shows and saves "Name", which SpringBoard
// doesn't treat as the same.
static inline const CarrierAliasRule *carrier_alias_find_loose(const CarrierAliasRule *rules, size_t count,
                                                               const char *carrier)
{
    const CarrierAliasRule *exact = carrier_alias_find(rules, count, carrier);
    if (exact) return exact;
    char bare[CARRIER_ALIAS_NAME_MAX];
    size_t n = 0;
    for (; *carrier && n < sizeof(bare) - 1; carrier++) {
        if (!strchr("\r\n\t", *carrier)) bare[n++] = *carrier;
    }
    bare[n] = 0;
    return *carrier || !n ? NULL : carrier_alias_find(rules, count, bare);
}

// Adds one bundle rule (carrier, original, prefix) to the list both slots share.
// - A carrier the user renamed is left out; the user's rules are added last.
// - A bundle that itself shows a renamed carrier ("X" -> "Carrier One") shows the
//   user's name instead, since SpringBoard looks a name up only once. One
//   lookup here too, so swapping two names (A -> B, B -> A) works.
// - Both also hold for a name with a line break, but such a carrier keeps its
//   rule: the user's own rule may not match it.
// - Two bundles giving one name different labels can't share a list.
static inline CarrierAliasMergeResult carrier_alias_merge_native(const CarrierAliasRule *rules, size_t ruleCount,
                                                                 CarrierAliasNativeRule *list, size_t *count,
                                                                 size_t cap, const CarrierAliasNativeRule *add)
{
    if (carrier_alias_find(rules, ruleCount, add->carrier)) return CARRIER_ALIAS_MERGE_OK;
    for (size_t i = 0; i < *count; i++) {
        if (!carrier_alias_same_name(list[i].carrier, add->carrier)) continue;
        if (strcmp(list[i].original, add->original) != 0) return CARRIER_ALIAS_MERGE_CONFLICT;
        list[i].prefix = list[i].prefix || add->prefix;
        return CARRIER_ALIAS_MERGE_OK;
    }
    if (*count >= cap) return CARRIER_ALIAS_MERGE_FULL;
    CarrierAliasNativeRule rule = *add;
    const CarrierAliasRule *user = carrier_alias_find_loose(rules, ruleCount, rule.carrier);
    if (!user) user = carrier_alias_find_loose(rules, ruleCount, rule.original);
    strcpy(rule.shown, user ? user->shown : rule.original);
    list[(*count)++] = rule;
    return CARRIER_ALIAS_MERGE_OK;
}

#endif /* carrier_alias_rules_h */
