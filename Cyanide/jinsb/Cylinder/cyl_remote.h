//  cyl_remote.h - what ios-cylinder's cylinder.m asks of its host (Cyanide's remote_objc.h), on jinsb's bridge.
//  Calls go to SpringBoard's main thread (Bridge.h); arguments are integers and pointers only.
#ifndef CYL_REMOTE_H
#define CYL_REMOTE_H
#import <Foundation/Foundation.h>
#import "../Bridge.h"
#include <stdbool.h>
#include <string.h>

#define R_TIMEOUT 0
static inline bool r_is_objc_ptr(uint64_t p) { return p >= 0x100000000ull; }      // as in Cyanide (a tagged pointer counts)
static inline bool r_last_call_ok(void) { return g_rl_ready != 0; }
static inline bool r_last_main_ok(void) { return g_rl_ready != 0; }
static inline uint64_t r_class(const char *name) { return rl_class(name); }
static inline uint64_t r_sel(const char *name) { return rl_sel(name); }
// Calls run on SpringBoard's main queue, and its autorelease pool is emptied after each one: an object a method
// hands back autoreleased would be gone before the next call can use it. The methods cylinder.m calls for an object
// are listed here; their result is retained with the call and let go when the installation is over
// (cyl_remote_done), by which time whatever is still needed is owned by the scroll view's layer.
uint64_t cyl_remote_msg(uint64_t obj, const char *sel, uint64_t a0, uint64_t a1, uint64_t a2, uint64_t a3);
void cyl_remote_done(void);
static inline uint64_t r_msg2(uint64_t obj, const char *sel, uint64_t a0, uint64_t a1, uint64_t a2, uint64_t a3) { return cyl_remote_msg(obj, sel, a0, a1, a2, a3); }
static inline uint64_t r_msg2_main(uint64_t obj, const char *sel, uint64_t a0, uint64_t a1, uint64_t a2, uint64_t a3) { return cyl_remote_msg(obj, sel, a0, a1, a2, a3); }
static inline bool r_responds(uint64_t obj, const char *sel) { return r_is_objc_ptr(obj) && (rl_m(obj, "respondsToSelector:", 1, rl_sel(sel)) & 1); }
static inline uint64_t r_nsstr_retained(const char *text) { return rl_m(rl_m(rl_class("NSString"), "alloc", 0), "initWithUTF8String:", 1, rl_cstr(text)); }
void cyl_remote_release(uint64_t obj, const char *what);
static inline void r_release(uint64_t obj) { cyl_remote_release(obj, "release"); }
static inline uint64_t r_dlsym_call(int timeout, const char *fn, uint64_t a0, uint64_t a1, uint64_t a2, uint64_t a3, uint64_t a4, uint64_t a5, uint64_t a6, uint64_t a7) { return rl_c(fn, 4, a0, a1, a2, a3); }
static inline void r_free(uint64_t p) { if (p) rl_c("free", 1, p); }
// memory of SpringBoard, through the scratch area both sides see
static inline bool remote_write(uint64_t address, const void *bytes, size_t n) {
    for (size_t at = 0; at < n; at += 2048) { size_t k = n - at < 2048 ? n - at : 2048; uint64_t t; void *l = rl_scratch(k, &t); memcpy(l, (const uint8_t *)bytes + at, k); rl_c("memcpy", 3, address + at, t, (uint64_t)k); }
    return g_rl_ready != 0;
}
static inline bool remote_read(uint64_t address, void *bytes, size_t n) {
    for (size_t at = 0; at < n; at += 2048) { size_t k = n - at < 2048 ? n - at : 2048; uint64_t t; void *l = rl_scratch(k, &t); rl_c("memcpy", 3, t, address + at, (uint64_t)k); memcpy((uint8_t *)bytes + at, l, k); }
    return g_rl_ready != 0;
}
static inline bool remote_write64(uint64_t address, uint64_t value) { return remote_write(address, &value, 8); }
static inline uint64_t r_alloc_str(const char *text) { size_t n = strlen(text) + 1; uint64_t p = rl_c("malloc", 1, (uint64_t)n); if (p) remote_write(p, text, n); return p; }
void log_user(const char *format, ...) __attribute__((format(printf, 1, 2)));      // to the app's log
#endif
