//  Sources.h - sources of tweaks (Sources.m).
//
//  Cyanide only carries jinsb's compiled tweaks (the ten in Tweaks/), so the source/package browser is not part of
//  this port; the header stays so that Prefs.m can keep its call.
#import <Foundation/Foundation.h>

// Rows of a tweak installed from a source, as Prefs.h wants them. nil for a tweak not installed from a source.
NSArray<NSDictionary *> *sources_prefs_schema(NSString *identifier);
