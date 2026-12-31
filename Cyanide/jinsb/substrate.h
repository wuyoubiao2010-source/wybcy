// substrate.h - the part of the CydiaSubstrate / ElleKit API that tweaks compiled into this app can use (Hook.m).
#ifndef RL_SUBSTRATE_H
#define RL_SUBSTRATE_H
#include <objc/runtime.h>
#ifdef __cplusplus
extern "C" {
#endif
void MSHookMessageEx(Class _class, SEL sel, IMP imp, IMP *result);     // works: Objective-C methods of SpringBoard classes (instance and class methods)
void MSHookFunction(void *symbol, void *replace, void **result);       // not available (SpringBoard's code cannot be patched)
// MSHookIvar<T>(object, "_name"): the ivar of an object, read or written as a value of type T (structs and numbers;
// an object of SpringBoard is read and written there). For an ivar that holds an object use object_getIvar().
int rl_ivar_bytes(id object, const char *name, void *buffer, size_t size, int write);
#ifdef __cplusplus
}
#ifdef __OBJC__
template <typename T> struct RLIvarRef {
    __unsafe_unretained id object; const char *name;
    operator T() const { T v; __builtin_memset((void *)&v, 0, sizeof(T)); rl_ivar_bytes(object, name, (void *)&v, sizeof(T), 0); return v; }
    RLIvarRef &operator=(const T &v) { rl_ivar_bytes(object, name, (void *)&v, sizeof(T), 1); return *this; }
};
template <typename T> static inline RLIvarRef<T> MSHookIvar(id object, const char *name) {
    static_assert(__is_trivially_copyable(T), "MSHookIvar<T>: T must be a plain value type here (use object_getIvar for objects)");
    return RLIvarRef<T>{object, name};
}
#endif
#endif
#endif
