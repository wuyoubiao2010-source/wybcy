//  Script.h - tweaks written in JavaScript (Script.m). They come from sources (Sources.m).
//
//  Cyanide only carries jinsb's compiled tweaks (the ten in Tweaks/), so the script engine is not part of this
//  port; the header stays so that Bridge.m can keep its call.
#import <Foundation/Foundation.h>

// Starts every installed script tweak that is switched on. Called once the bridge is ready (after the compiled
// tweaks' constructors). No script tweaks are installed in this port.
void script_start_all(void);
