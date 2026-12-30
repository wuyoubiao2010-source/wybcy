//
//  carrier_alias.h
//  Cyanide
//
//  Carrier Alias: shows another name for a carrier in the status bar, Lock
//  Screen and Control Center. The user picks the names; the rules are keyed by
//  the carrier's own name, never by SIM slot or line order, so they stay right
//  when eSIMs trade places. Display only: nothing is sent to CommCenter or the
//  baseband.
//

#ifndef carrier_alias_h
#define carrier_alias_h

#import <Foundation/Foundation.h>
#import <stdbool.h>

// A rule: { kCarrierAliasCarrier: real name, kCarrierAliasShown: shown name }.
extern NSString * const kCarrierAliasCarrier;
extern NSString * const kCarrierAliasShown;

// Drops rules without both names, trims them, and keeps the last of several
// rules for one carrier. Names too long for the tweak are dropped too.
NSArray<NSDictionary<NSString *, NSString *> *> *carrieralias_clean_rules(NSArray *rules);
// YES when SpringBoard would treat both as the same carrier.
BOOL carrieralias_same_carrier(NSString *a, NSString *b);
// Real names of the carriers seen by the last run, to offer in the editor.
NSArray<NSString *> *carrieralias_seen_carriers(void);

// With no rules it only looks up the carriers' names (and undoes earlier ones).
bool carrieralias_apply_in_session(NSArray *rules);
bool carrieralias_stop_in_session(void);
// True while this SpringBoard may still hold the rules, including ones put
// there by an earlier launch of Cyanide.
bool carrieralias_has_state(void);
void carrieralias_forget_remote_state(void);

#endif /* carrier_alias_h */
