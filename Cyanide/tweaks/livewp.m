//
//  livewp.m
//  LiveWP (Live Wallpaper) implementation
//  Adapted from https://github.com/d1y/cyanide-ios (AGPL-3.0).
//
//  策略：一个 AVPlayer 驱动两个 AVPlayerLayer，
//  分别插到 SBHomeScreenWindow 和 SBCoverSheetWindow 的 layer index 0。
//

#import "livewp.h"
#import "remote_objc.h"
#import "../TaskRop/RemoteCall.h"

#import <Foundation/Foundation.h>
#import <CoreGraphics/CoreGraphics.h>
#import <dlfcn.h>
#import <math.h>
#import <objc/runtime.h>
#import <stdio.h>
#import <string.h>
#import <time.h>
#import <unistd.h>

void log_user(const char *fmt, ...) __attribute__((format(printf, 1, 2)));

// ============================================================================
// MARK: - Global State
// ============================================================================

static uint64_t g_livewp_player = 0;
static uint64_t g_livewp_home_layer = 0;       // 主屏幕的 AVPlayerLayer
static uint64_t g_livewp_lock_layer = 0;       // 锁屏的 AVPlayerLayer
static uint64_t g_livewp_player_item = 0;
static uint64_t g_livewp_looper = 0;
static uint64_t g_livewp_home_window = 0;
static uint64_t g_livewp_lock_window = 0;
static bool g_livewp_configured = false;
static bool g_livewp_paused = false;
// The RemoteCall-created player/items/layers are autoreleased in SpringBoard.
// Keep an explicit reference until the SpringBoard state dictionary takes one.
static bool g_livewp_owns_handles = false;

// Manually flip to true when collecting detailed LiveWP timing logs.
static const bool kLiveWPDebugLogging = false;

typedef struct { double x, y, w, h; } LiveWPRect;
typedef struct {
    const void *data;
    size_t size;
} LiveWPInvocationArg;
typedef struct {
    const char *name;
    const char *typeEnc;
    bool readonly;
    const char *getter;
    const char *setter;
} LiveWPJSProperty;
typedef struct {
    const char *selector;
} LiveWPJSMethod;

// Keyed on SpringBoard's UIApplication object, so the same state can be found
// after Cyanide has exited and reopened. The key is a selector registered in
// SpringBoard; its address stays stable for the lifetime of that process.
static const char *const kLiveWPStateKey = "cyanideLiveWPStateV1";
static const char *const kLiveWPHomeLayerName = "CyanideLiveWPHomeV1";
static const char *const kLiveWPLockLayerName = "CyanideLiveWPLockV1";

#define LIVEWP_DEBUG_LOG(fmt, ...) do { \
    if (kLiveWPDebugLogging) log_user(fmt, ##__VA_ARGS__); \
} while (0)

static uint64_t livewp_now_us(void)
{
    struct timespec ts;
    if (clock_gettime(CLOCK_MONOTONIC, &ts) != 0) return 0;
    return ((uint64_t)ts.tv_sec * 1000000ULL) + ((uint64_t)ts.tv_nsec / 1000ULL);
}

static unsigned long long livewp_elapsed_ms_since(uint64_t startUs)
{
    if (startUs == 0) return 0;
    uint64_t nowUs = livewp_now_us();
    if (nowUs <= startUs) return 0;
    return (unsigned long long)((nowUs - startUs + 500ULL) / 1000ULL);
}

static bool livewp_is_kind_of_class_fast(uint64_t obj, uint64_t cls)
{
    if (!r_is_objc_ptr(obj) || !r_is_objc_ptr(cls)) return false;

    uint64_t cur = r_dlsym_call(R_TIMEOUT, "object_getClass", obj, 0, 0, 0, 0, 0, 0, 0);
    for (int depth = 0; r_is_objc_ptr(cur) && depth < 16; depth++) {
        if (cur == cls) return true;
        cur = r_dlsym_call(R_TIMEOUT, "class_getSuperclass", cur, 0, 0, 0, 0, 0, 0, 0);
    }
    return false;
}

// ============================================================================
// MARK: - Keys
// ============================================================================

NSString * const kLiveWPEnabled = @"LiveWPEnabled";
NSString * const kLiveWPVideoPath = @"LiveWPVideoPath";

// ============================================================================
// MARK: - Forward Declarations
// ============================================================================

static bool livewp_create_player(NSString *videoPath);
static bool livewp_attach_and_play(void);
static void livewp_cleanup(void);
static bool livewp_install_persistent_engine(uint64_t player,
                                             uint64_t playerItem,
                                             uint64_t looper,
                                             uint64_t homeLayer,
                                             uint64_t lockLayer);
static bool livewp_load_host_state(void);
static void livewp_release_owned_handles(void);
static void livewp_pause_and_remove(uint64_t player,
                                    uint64_t homeLayer,
                                    uint64_t lockLayer);

// ============================================================================
// MARK: - SpringBoard State Helpers
// ============================================================================

static uint64_t livewp_state_owner(void)
{
    uint64_t cls = r_class("UIApplication");
    if (!r_is_objc_ptr(cls) || !r_responds(cls, "sharedApplication")) return 0;
    return r_msg2_main(cls, "sharedApplication", 0, 0, 0, 0);
}

static uint64_t livewp_state_key(void)
{
    return r_sel(kLiveWPStateKey);
}

static uint64_t livewp_get_state(void)
{
    uint64_t owner = livewp_state_owner();
    uint64_t key = livewp_state_key();
    if (!r_is_objc_ptr(owner) || !key) return 0;
    return r_dlsym_call(R_TIMEOUT, "objc_getAssociatedObject",
                        owner, key, 0, 0, 0, 0, 0, 0);
}

static bool livewp_set_state(uint64_t state)
{
    uint64_t owner = livewp_state_owner();
    uint64_t key = livewp_state_key();
    if (!r_is_objc_ptr(owner) || !key) return false;
    r_dlsym_call(R_TIMEOUT, "objc_setAssociatedObject",
                 owner, key, state, 1 /* RETAIN_NONATOMIC */,
                 0, 0, 0, 0);
    return true;
}

static uint64_t livewp_state_object(uint64_t state, const char *keyName);

// Tear down on SpringBoard's main thread. Releasing a JSContext, its JSExport
// wrappers and the AVPlayerLayer objects from the RemoteCall worker can run
// deallocations on the wrong thread; an empty dictionary is then all the
// worker releases.
static void livewp_clear_state(void)
{
    uint64_t state = livewp_get_state();
    if (r_is_objc_ptr(state)) {
        uint64_t timer = livewp_state_object(state, "timer");
        if (r_is_objc_ptr(timer)) {
            r_msg2_main(timer, "invalidate", 0, 0, 0, 0);
        }
        r_msg2_main(state, "removeAllObjects", 0, 0, 0, 0);
    }
    livewp_set_state(0);
}

static uint64_t livewp_state_object(uint64_t state, const char *keyName)
{
    if (!r_is_objc_ptr(state) || !keyName) return 0;
    uint64_t key = r_nsstr_retained(keyName);
    if (!key) return 0;
    uint64_t object = r_msg2_main(state, "objectForKey:", key, 0, 0, 0);
    r_msg2_main(key, "release", 0, 0, 0, 0);
    return object;
}

static bool livewp_state_store(uint64_t state, const char *keyName, uint64_t object)
{
    if (!r_is_objc_ptr(state) || !keyName || !r_is_objc_ptr(object)) return false;
    uint64_t key = r_nsstr_retained(keyName);
    if (!key) return false;
    r_msg2_main(state, "setObject:forKey:", object, key, 0, 0);
    r_msg2_main(key, "release", 0, 0, 0, 0);
    return true;
}

static void livewp_state_remove(uint64_t state, const char *keyName)
{
    if (!r_is_objc_ptr(state) || !keyName) return;
    uint64_t key = r_nsstr_retained(keyName);
    if (!key) return;
    r_msg2_main(state, "removeObjectForKey:", key, 0, 0, 0);
    r_msg2_main(key, "release", 0, 0, 0, 0);
}

static void livewp_remote_retain(uint64_t object)
{
    if (r_is_objc_ptr(object) && r_responds(object, "retain")) {
        (void)r_msg2_main(object, "retain", 0, 0, 0, 0);
    }
}

static void livewp_remote_release(uint64_t object)
{
    if (r_is_objc_ptr(object) && r_responds(object, "release")) {
        r_msg2_main(object, "release", 0, 0, 0, 0);
    }
}

static void livewp_pause_and_remove(uint64_t player,
                                    uint64_t homeLayer,
                                    uint64_t lockLayer)
{
    if (r_is_objc_ptr(player)) {
        r_msg2_main(player, "pause", 0, 0, 0, 0);
    }
    if (r_is_objc_ptr(homeLayer)) {
        r_msg2_main(homeLayer, "removeFromSuperlayer", 0, 0, 0, 0);
    }
    if (r_is_objc_ptr(lockLayer)) {
        r_msg2_main(lockLayer, "removeFromSuperlayer", 0, 0, 0, 0);
    }
}

static void livewp_release_handles(uint64_t player,
                                   uint64_t playerItem,
                                   uint64_t looper,
                                   uint64_t homeLayer,
                                   uint64_t lockLayer)
{
    livewp_remote_release(player);
    livewp_remote_release(playerItem);
    livewp_remote_release(looper);
    livewp_remote_release(homeLayer);
    livewp_remote_release(lockLayer);
}

static void livewp_release_owned_handles(void)
{
    if (!g_livewp_owns_handles) return;
    g_livewp_owns_handles = false;
    livewp_release_handles(g_livewp_player,
                           g_livewp_player_item,
                           g_livewp_looper,
                           g_livewp_home_layer,
                           g_livewp_lock_layer);
}

// ============================================================================
// MARK: - SpringBoard JavaScript Engine
// ============================================================================

static bool livewp_js_ensure_jsc(void)
{
    uint64_t path = r_alloc_str("/System/Library/Frameworks/JavaScriptCore.framework/JavaScriptCore");
    if (path) {
        (void)r_dlsym_call(R_TIMEOUT, "dlopen", path, RTLD_NOW,
                           0, 0, 0, 0, 0, 0);
        r_free(path);
    }
    return r_is_objc_ptr(r_class("JSContext"));
}

static uint64_t livewp_class_for_name(const char *name)
{
    if (!name) return 0;
    return r_class(name);
}

static uint64_t livewp_instance_class(uint64_t object)
{
    if (!r_is_objc_ptr(object)) return 0;
    return r_dlsym_call(R_TIMEOUT, "object_getClass", object,
                        0, 0, 0, 0, 0, 0, 0);
}

// The method type encoding is needed both for the protocol's method
// description and for its extended type list. JavaScriptCore refuses to
// export a protocol method when the extended encoding is missing.
static uint64_t livewp_method_type_for_selector(uint64_t cls, const char *selectorName)
{
    if (!r_is_objc_ptr(cls) || !selectorName) return 0;
    uint64_t sel = r_sel(selectorName);
    if (!sel) return 0;
    uint64_t method = r_dlsym_call(R_TIMEOUT, "class_getInstanceMethod",
                                   cls, sel, 0, 0, 0, 0, 0, 0);
    if (!method) return 0;
    return r_dlsym_call(R_TIMEOUT, "method_getTypeEncoding",
                        method, 0, 0, 0, 0, 0, 0, 0);
}

static bool livewp_add_protocol_method(uint64_t proto,
                                       uint64_t cls,
                                       const char *selectorName,
                                       uint64_t *extTypes,
                                       size_t *extCount,
                                       size_t extCapacity,
                                       uint64_t *firstSelector)
{
    if (!r_is_objc_ptr(proto) || !selectorName || !extCount) return false;
    if (*extCount >= extCapacity) return false;
    uint64_t sel = r_sel(selectorName);
    uint64_t types = livewp_method_type_for_selector(cls, selectorName);
    if (!sel || !types) {
        printf("[LIVEWP] JS protocol method unavailable: %s\n", selectorName);
        return false;
    }
    r_dlsym_call(R_TIMEOUT, "protocol_addMethodDescription",
                 proto, sel, types, 1, 1, 0, 0, 0);
    extTypes[(*extCount)++] = types;
    if (firstSelector && !*firstSelector) *firstSelector = sel;
    return true;
}

// Exports a protocol to SpringBoard. All metadata (selectors, method type
// encodings, property attributes and the extended type array) lives in
// SpringBoard; nothing points back into Cyanide after it exits.
static bool livewp_export_protocol(uint64_t cls,
                                   const char *protocolName,
                                   const LiveWPJSProperty *properties,
                                   size_t propertyCount,
                                   const LiveWPJSMethod *methods,
                                   size_t methodCount)
{
    if (!r_is_objc_ptr(cls) || !protocolName) return false;

    uint64_t jsExportName = r_alloc_str("JSExport");
    uint64_t jsExport = jsExportName
        ? r_dlsym_call(R_TIMEOUT, "objc_getProtocol", jsExportName,
                       0, 0, 0, 0, 0, 0, 0)
        : 0;
    if (jsExportName) r_free(jsExportName);
    if (!jsExport) return false;

    uint64_t namePtr = r_alloc_str(protocolName);
    if (!namePtr) return false;
    uint64_t existing = r_dlsym_call(R_TIMEOUT, "objc_getProtocol", namePtr,
                                     0, 0, 0, 0, 0, 0, 0);
    if (existing) {
        r_free(namePtr);
        if (!r_dlsym_call(R_TIMEOUT, "protocol_conformsToProtocol",
                          existing, jsExport, 0, 0, 0, 0, 0, 0)) {
            printf("[LIVEWP] existing JS protocol is not a JSExport protocol: %s\n",
                   protocolName);
            return false;
        }
        (void)r_dlsym_call(R_TIMEOUT, "class_addProtocol", cls, existing,
                           0, 0, 0, 0, 0, 0);
        return true;
    }

    uint64_t proto = r_dlsym_call(R_TIMEOUT, "objc_allocateProtocol", namePtr,
                                  0, 0, 0, 0, 0, 0, 0);
    r_free(namePtr);
    if (!proto) return false;
    (void)r_dlsym_call(R_TIMEOUT, "protocol_addProtocol", proto, jsExport,
                       0, 0, 0, 0, 0, 0);

    uint64_t extTypes[64];
    size_t extCount = 0;
    uint64_t firstSelector = 0;
    uint64_t kT = r_alloc_str("T");
    uint64_t kN = r_alloc_str("N");
    uint64_t kR = r_alloc_str("R");
    uint64_t kG = r_alloc_str("G");
    uint64_t kS = r_alloc_str("S");
    uint64_t kEmpty = r_alloc_str("");
    bool ok = kT && kN && kR && kG && kS && kEmpty;

    for (size_t i = 0; ok && i < propertyCount; i++) {
        const char *propertyName = properties[i].name;
        const char *getter = properties[i].getter ? properties[i].getter
                                                   : properties[i].name;
        const char *setter = properties[i].setter;
        if (!propertyName || !getter) {
            ok = false;
            break;
        }
        if (!livewp_add_protocol_method(proto, cls, getter,
                                        extTypes, &extCount,
                                        sizeof(extTypes) / sizeof(extTypes[0]),
                                        &firstSelector)) {
            ok = false;
            break;
        }
        if (!properties[i].readonly) {
            if (!setter ||
                !livewp_add_protocol_method(proto, cls, setter,
                                            extTypes, &extCount,
                                            sizeof(extTypes) / sizeof(extTypes[0]),
                                            &firstSelector)) {
                ok = false;
                break;
            }
        }

        uint64_t pName = r_alloc_str(propertyName);
        uint64_t tVal = r_alloc_str(properties[i].typeEnc ? properties[i].typeEnc : "@");
        uint64_t gVal = (strcmp(getter, propertyName) != 0) ? r_alloc_str(getter) : 0;
        uint64_t sVal = (!properties[i].readonly && setter) ? r_alloc_str(setter) : 0;
        if (!pName || !tVal || (strcmp(getter, propertyName) != 0 && !gVal) ||
            (!properties[i].readonly && !sVal)) {
            ok = false;
        }
        if (ok) {
            uint64_t pairs[12];
            unsigned int attrCount = 0;
            pairs[attrCount * 2 + 0] = kT; pairs[attrCount * 2 + 1] = tVal; attrCount++;
            pairs[attrCount * 2 + 0] = kN; pairs[attrCount * 2 + 1] = kEmpty; attrCount++;
            if (properties[i].readonly) {
                pairs[attrCount * 2 + 0] = kR; pairs[attrCount * 2 + 1] = kEmpty; attrCount++;
            }
            if (gVal) {
                pairs[attrCount * 2 + 0] = kG; pairs[attrCount * 2 + 1] = gVal; attrCount++;
            }
            if (sVal) {
                pairs[attrCount * 2 + 0] = kS; pairs[attrCount * 2 + 1] = sVal; attrCount++;
            }
            uint64_t attrBuf = r_dlsym_call(R_TIMEOUT, "malloc",
                                            (uint64_t)attrCount * 16,
                                            0, 0, 0, 0, 0, 0, 0);
            if (attrBuf && remote_write(attrBuf, pairs, (uint64_t)attrCount * 16)) {
                r_dlsym_call(R_TIMEOUT, "protocol_addProperty",
                             proto, pName, attrBuf, attrCount, 1, 1, 0, 0);
            } else {
                ok = false;
            }
            if (attrBuf) r_free(attrBuf);
        }
        if (gVal) r_free(gVal);
        if (sVal) r_free(sVal);
        if (tVal) r_free(tVal);
        if (pName) r_free(pName);
    }

    for (size_t i = 0; ok && i < methodCount; i++) {
        if (!methods[i].selector ||
            !livewp_add_protocol_method(proto, cls, methods[i].selector,
                                        extTypes, &extCount,
                                        sizeof(extTypes) / sizeof(extTypes[0]),
                                        &firstSelector)) {
            ok = false;
        }
    }

    if (kT) r_free(kT);
    if (kN) r_free(kN);
    if (kR) r_free(kR);
    if (kG) r_free(kG);
    if (kS) r_free(kS);
    if (kEmpty) r_free(kEmpty);
    if (!ok || extCount == 0 || !firstSelector) return false;

    uint32_t protoSize = 0;
    if (!remote_read(proto + 0x40, &protoSize, sizeof(protoSize)) ||
        protoSize < 0x50) {
        printf("[LIVEWP] JS protocol layout is not supported\n");
        return false;
    }
    uint64_t extArray = r_dlsym_call(R_TIMEOUT, "calloc", extCount,
                                     sizeof(uint64_t), 0, 0, 0, 0, 0, 0);
    if (!extArray ||
        !remote_write(extArray, extTypes, extCount * sizeof(uint64_t)) ||
        !remote_write(proto + 0x48, &extArray, sizeof(extArray))) {
        return false;
    }

    r_dlsym_call(R_TIMEOUT, "objc_registerProtocol", proto,
                 0, 0, 0, 0, 0, 0, 0);
    uint64_t encoding = r_dlsym_call(R_TIMEOUT, "_protocol_getMethodTypeEncoding",
                                     proto, firstSelector, 1, 1, 0, 0, 0, 0);
    if (!encoding) {
        printf("[LIVEWP] JS protocol has no extended method encoding\n");
        return false;
    }
    (void)r_dlsym_call(R_TIMEOUT, "class_addProtocol", cls, proto,
                       0, 0, 0, 0, 0, 0);
    return true;
}

static bool livewp_export_known_protocols(uint64_t player,
                                         uint64_t backlight,
                                         uint64_t environment)
{
    static const LiveWPJSProperty appProps[] = {
        { "windows", "@", true, "windows", NULL },
    };
    static const LiveWPJSProperty windowProps[] = {
        { "bounds", @encode(CGRect), true, "bounds", NULL },
        { "subviews", "@", true, "subviews", NULL },
        { "layer", "@", true, "layer", NULL },
    };
    static const LiveWPJSProperty layerProps[] = {
        { "sublayers", "@", true, "sublayers", NULL },
        { "name", "@", true, "name", NULL },
        { "frame", @encode(CGRect), false, "frame", "setFrame:" },
        { "hidden", @encode(BOOL), false, "isHidden", "setHidden:" },
    };
    static const LiveWPJSProperty backlightProps[] = {
        { "screenIsOn", @encode(BOOL), true, "screenIsOn", NULL },
    };
    static const LiveWPJSProperty environmentProps[] = {
        { "isInScreenOffMode", @encode(BOOL), true, "isInScreenOffMode", NULL },
    };
    static const LiveWPJSMethod playerMethods[] = {
        { "play" },
        { "pause" },
    };
    static const LiveWPJSMethod layerMethods[] = {
        { "removeFromSuperlayer" },
        { "addSublayer:" },
        { "insertSublayer:below:" },
    };

    uint64_t appClass = livewp_class_for_name("UIApplication");
    uint64_t windowClass = livewp_class_for_name("UIWindow");
    uint64_t layerClass = livewp_class_for_name("CALayer");
    uint64_t playerClass = livewp_instance_class(player);

    if (!livewp_export_protocol(appClass, "CyanideLiveWPJSAppV1",
                                appProps, 1, NULL, 0) ||
        !livewp_export_protocol(windowClass, "CyanideLiveWPJSWindowV1",
                                windowProps, 3, NULL, 0) ||
        !livewp_export_protocol(layerClass, "CyanideLiveWPJSLayerV1",
                                layerProps, 4, layerMethods, 3) ||
        !livewp_export_protocol(playerClass, "CyanideLiveWPJSPlayerV1",
                                NULL, 0, playerMethods, 2)) {
        return false;
    }

    if (r_is_objc_ptr(backlight)) {
        if (!livewp_export_protocol(livewp_instance_class(backlight),
                                    "CyanideLiveWPJSBacklightV1",
                                    backlightProps, 1, NULL, 0)) {
            return false;
        }
        return true;
    }
    if (r_is_objc_ptr(environment)) {
        return livewp_export_protocol(livewp_instance_class(environment),
                                      "CyanideLiveWPJSEnvV1",
                                      environmentProps, 1, NULL, 0);
    }
    return false;
}

static void livewp_js_set_global(uint64_t ctx, const char *keyName, uint64_t object)
{
    if (!r_is_objc_ptr(ctx) || !keyName || !r_is_objc_ptr(object)) return;
    uint64_t key = r_nsstr_retained(keyName);
    if (!key) return;
    r_msg2_main(ctx, "setObject:forKeyedSubscript:", object, key, 0, 0);
    r_msg2_main(key, "release", 0, 0, 0, 0);
}

static void livewp_js_global_string(uint64_t ctx,
                                    const char *keyName,
                                    char *out,
                                    size_t outLen)
{
    if (!out || outLen == 0) return;
    out[0] = 0;
    if (!r_is_objc_ptr(ctx) || !keyName) return;
    uint64_t key = r_nsstr_retained(keyName);
    if (!key) return;
    uint64_t value = r_msg2_main(ctx, "objectForKeyedSubscript:", key,
                                 0, 0, 0);
    r_msg2_main(key, "release", 0, 0, 0, 0);
    if (!r_is_objc_ptr(value)) return;
    uint64_t string = r_msg2_main(value, "toString", 0, 0, 0, 0);
    if (!r_is_objc_ptr(string)) return;
    uint64_t utf8 = r_msg2_main(string, "UTF8String", 0, 0, 0, 0);
    if (utf8) remote_read_string(utf8, out, outLen);
}

static void livewp_js_log_exception(uint64_t ctx, const char *where)
{
    if (!r_is_objc_ptr(ctx)) return;
    uint64_t exception = r_msg2_main(ctx, "exception", 0, 0, 0, 0);
    if (!r_is_objc_ptr(exception)) return;
    uint64_t string = r_msg2_main(exception, "toString", 0, 0, 0, 0);
    char message[256] = {0};
    if (r_is_objc_ptr(string)) {
        uint64_t utf8 = r_msg2_main(string, "UTF8String", 0, 0, 0, 0);
        if (utf8) remote_read_string(utf8, message, sizeof(message));
    }
    log_user("[LIVEWP] JavaScript exception%s%s: %s\n",
             where ? " in " : "", where ?: "",
             message[0] ? message : "unknown");
}

static uint64_t livewp_invocation(uint64_t target,
                                  const char *selectorName,
                                  const LiveWPInvocationArg *args,
                                  size_t argCount)
{
    if (!r_is_objc_ptr(target) || !selectorName) return 0;

    uint64_t selector = r_sel(selectorName);
    if (!selector || !r_responds(target, selectorName)) return 0;

    uint64_t signature = r_msg2_main(target, "methodSignatureForSelector:",
                                     selector, 0, 0, 0);
    if (!r_is_objc_ptr(signature)) return 0;
    uint64_t reportedArgs = r_msg2_main(signature, "numberOfArguments",
                                        0, 0, 0, 0);
    if (reportedArgs < argCount + 2) return 0;

    uint64_t invocationClass = r_class("NSInvocation");
    uint64_t invocation = r_is_objc_ptr(invocationClass)
        ? r_msg2_main(invocationClass, "invocationWithMethodSignature:",
                      signature, 0, 0, 0)
        : 0;
    if (!r_is_objc_ptr(invocation)) return 0;

    uint64_t retained = r_msg2_main(invocation, "retain", 0, 0, 0, 0);
    if (r_is_objc_ptr(retained)) invocation = retained;

    r_msg2_main(invocation, "setTarget:", target, 0, 0, 0);
    r_msg2_main(invocation, "setSelector:", selector, 0, 0, 0);

    bool ok = true;
    for (size_t i = 0; i < argCount; i++) {
        uint64_t buffer = r_dlsym_call(R_TIMEOUT, "malloc",
                                       args[i].size, 0, 0, 0, 0, 0, 0, 0);
        if (!buffer) {
            ok = false;
            break;
        }
        bool wrote = remote_write(buffer, args[i].data, args[i].size);
        if (wrote) {
            r_msg2_main(invocation, "setArgument:atIndex:",
                        buffer, (uint64_t)i + 2, 0, 0);
        }
        r_free(buffer);
        if (!wrote) {
            ok = false;
            break;
        }
    }
    if (!ok) {
        livewp_remote_release(invocation);
        return 0;
    }
    r_msg2_main(invocation, "retainArguments", 0, 0, 0, 0);
    return invocation;
}

static uint64_t livewp_make_timer(double interval,
                                  double tolerance,
                                  uint64_t invocation)
{
    if (!r_is_objc_ptr(invocation) || !isfinite(interval) || interval <= 0.0) return 0;
    uint64_t timerClass = r_class("NSTimer");
    if (!r_is_objc_ptr(timerClass) ||
        !r_responds(timerClass, "timerWithTimeInterval:invocation:repeats:")) {
        return 0;
    }
    uint8_t repeats = 1;
    uint64_t timer = r_msg2_main_raw(timerClass,
        "timerWithTimeInterval:invocation:repeats:",
        &interval, sizeof(interval),
        &invocation, sizeof(invocation),
        &repeats, sizeof(repeats),
        NULL, 0);
    if (!r_is_objc_ptr(timer)) return 0;
    if (isfinite(tolerance) && tolerance >= 0.0 &&
        r_responds(timer, "setTolerance:")) {
        r_msg2_main_raw(timer, "setTolerance:",
                        &tolerance, sizeof(tolerance),
                        NULL, 0, NULL, 0, NULL, 0);
    }
    return timer;
}

static bool livewp_run_timer(uint64_t timer)
{
    if (!r_is_objc_ptr(timer)) return false;
    uint64_t runLoopClass = r_class("NSRunLoop");
    uint64_t runLoop = (r_is_objc_ptr(runLoopClass) &&
                        r_responds(runLoopClass, "mainRunLoop"))
        ? r_msg2_main(runLoopClass, "mainRunLoop", 0, 0, 0, 0)
        : 0;
    if (!r_is_objc_ptr(runLoop) || !r_responds(runLoop, "addTimer:forMode:")) {
        return false;
    }
    uint64_t commonMode = r_nsstr_retained("kCFRunLoopCommonModes");
    if (!r_is_objc_ptr(commonMode)) return false;
    r_msg2_main(runLoop, "addTimer:forMode:", timer, commonMode, 0, 0);
    r_msg2_main(commonMode, "release", 0, 0, 0, 0);
    return true;
}

static const char *const kLiveWPNativeJS =
    "var _lwpLastError = \"\";\n"
    "var _lwpWasAwake = true;\n"
    "function _lwpClassName(o) {\n"
    "  try { return String(o); } catch (e) { return \"\"; }\n"
    "}\n"
    "function _lwpIsA(o, name) {\n"
    "  return _lwpClassName(o).indexOf(name) >= 0;\n"
    "}\n"
    "function _lwpScreenOn() {\n"
    "  if (!screenSource) return true;\n"
    "  if (screenMode === 0) {\n"
    "    try { return !!screenSource.screenIsOn; } catch (e) { return true; }\n"
    "  }\n"
    "  try { return !screenSource.isInScreenOffMode; } catch (e) { return true; }\n"
    "}\n"
    "function _lwpFindWindows() {\n"
    "  var homeWin = null;\n"
    "  var lockWin = null;\n"
    "  if (!app) return [null, null];\n"
    "  var wins = app.windows;\n"
    "  if (!wins) return [null, null];\n"
    "  for (var i = 0; i < wins.length; i++) {\n"
    "    var w = wins[i];\n"
    "    if (!w) continue;\n"
    "    if (!lockWin && _lwpIsA(w, \"SBCoverSheetWindow\")) lockWin = w;\n"
    "    if (!homeWin) {\n"
    "      var subs = w.subviews;\n"
    "      if (subs) {\n"
    "        for (var j = 0; j < subs.length; j++) {\n"
    "          if (_lwpIsA(subs[j], \"SBHomeScreenView\")) { homeWin = w; break; }\n"
    "        }\n"
    "      }\n"
    "    }\n"
    "    if (homeWin && lockWin) break;\n"
    "  }\n"
    "  return [homeWin, lockWin];\n"
    "}\n"
    "function _lwpLayerPresent(layer, windowLayer) {\n"
    "  if (!layer || !windowLayer) return false;\n"
    "  var subs = windowLayer.sublayers;\n"
    "  if (!subs) return false;\n"
    "  var wanted = layer.name;\n"
    "  for (var i = 0; i < subs.length; i++) {\n"
    "    if (subs[i] && subs[i].name === wanted) return true;\n"
    "  }\n"
    "  return false;\n"
    "}\n"
    "function _lwpAttach(layer, win) {\n"
    "  if (!layer || !win) return false;\n"
    "  var wl = win.layer;\n"
    "  if (!wl) return false;\n"
    "  if (!_lwpLayerPresent(layer, wl)) {\n"
    "    try { layer.removeFromSuperlayer(); } catch (e) {}\n"
    "    var subs = wl.sublayers;\n"
    "    if (subs && subs.length > 0) {\n"
    "      wl.insertSublayerBelow(layer, subs[0]);\n"
    "    } else {\n"
    "      wl.addSublayer(layer);\n"
    "    }\n"
    "  }\n"
    "  layer.frame = win.bounds;\n"
    "  layer.hidden = false;\n"
    "  return true;\n"
    "}\n"
    "function livewpTick() {\n"
    "  try {\n"
    "    var on = _lwpScreenOn();\n"
    "    if (!on) {\n"
    "      if (_lwpWasAwake) {\n"
    "        try { player.pause(); } catch (e) {}\n"
    "        try { homeLayer.hidden = true; } catch (e) {}\n"
    "        try { lockLayer.hidden = true; } catch (e) {}\n"
    "        _lwpWasAwake = false;\n"
    "      }\n"
    "      return \"asleep\";\n"
    "    }\n"
    "    _lwpWasAwake = true;\n"
    "    var pair = _lwpFindWindows();\n"
    "    var homeOK = _lwpAttach(homeLayer, pair[0]);\n"
    "    var lockOK = _lwpAttach(lockLayer, pair[1]);\n"
    "    try { homeLayer.hidden = false; } catch (e) {}\n"
    "    try { lockLayer.hidden = false; } catch (e) {}\n"
    "    if (homeOK || lockOK) {\n"
    "      try { player.play(); } catch (e) {}\n"
    "      return \"playing\";\n"
    "    }\n"
    "    try { player.pause(); } catch (e) {}\n"
    "    return \"waiting\";\n"
    "  } catch (e) {\n"
    "    _lwpLastError = String(e);\n"
    "    return \"error\";\n"
    "  }\n"
    "}\n";

static bool livewp_install_persistent_engine(uint64_t player,
                                             uint64_t playerItem,
                                             uint64_t looper,
                                             uint64_t homeLayer,
                                             uint64_t lockLayer)
{
    if (!r_is_objc_ptr(player) || !r_is_objc_ptr(homeLayer) ||
        !r_is_objc_ptr(lockLayer)) {
        return false;
    }
    if (r_is_objc_ptr(livewp_get_state())) {
        printf("[LIVEWP] refusing to install a second SpringBoard state\n");
        return false;
    }
    if (!livewp_js_ensure_jsc()) {
        log_user("[LIVEWP] JavaScriptCore is unavailable; keeping the host loop off.\n");
        return false;
    }

    uint64_t owner = livewp_state_owner();
    if (!r_is_objc_ptr(owner)) return false;

    uint64_t backlight = 0;
    uint64_t environment = 0;
    uint64_t backlightClass = livewp_class_for_name("SBBacklightController");
    if (r_is_objc_ptr(backlightClass) && r_responds(backlightClass, "sharedInstance")) {
        backlight = r_msg2(backlightClass, "sharedInstance", 0, 0, 0, 0);
    }
    if (!r_is_objc_ptr(backlight) ||
        !r_responds(backlight, "screenIsOn")) {
        backlight = 0;
        uint64_t managerClass = livewp_class_for_name("SBLockScreenManager");
        uint64_t manager = 0;
        if (r_is_objc_ptr(managerClass) && r_responds(managerClass, "sharedInstance")) {
            manager = r_msg2(managerClass, "sharedInstance", 0, 0, 0, 0);
        }
        if (r_is_objc_ptr(manager) && r_responds(manager, "lockScreenEnvironment")) {
            environment = r_msg2_main(manager, "lockScreenEnvironment", 0, 0, 0, 0);
        }
        if (r_is_objc_ptr(environment) &&
            !r_responds(environment, "isInScreenOffMode")) {
            environment = 0;
        }
    }
    if (!r_is_objc_ptr(backlight) && !r_is_objc_ptr(environment)) {
        log_user("[LIVEWP] no SpringBoard screen state source; staying off.\n");
        return false;
    }
    if (!livewp_export_known_protocols(player, backlight, environment)) {
        log_user("[LIVEWP] JavaScript bridge could not be installed.\n");
        return false;
    }

    uint64_t jsContextClass = r_class("JSContext");
    uint64_t allocated = r_msg2_main(jsContextClass, "alloc", 0, 0, 0, 0);
    uint64_t ctx = r_is_objc_ptr(allocated)
        ? r_msg2_main(allocated, "init", 0, 0, 0, 0)
        : 0;
    if (!r_is_objc_ptr(ctx)) {
        if (r_is_objc_ptr(allocated)) livewp_remote_release(allocated);
        return false;
    }

    livewp_js_set_global(ctx, "app", owner);
    livewp_js_set_global(ctx, "player", player);
    livewp_js_set_global(ctx, "homeLayer", homeLayer);
    livewp_js_set_global(ctx, "lockLayer", lockLayer);
    livewp_js_set_global(ctx, "screenSource", backlight ? backlight : environment);

    char script[8192];
    int scriptLen = snprintf(script, sizeof(script), "var screenMode = %d;\n%s",
                             r_is_objc_ptr(backlight) ? 0 : 1, kLiveWPNativeJS);
    bool ok = scriptLen > 0 && (size_t)scriptLen < sizeof(script);
    uint64_t scriptString = 0;
    if (ok) {
        scriptString = r_nsstr_retained(script);
        ok = r_is_objc_ptr(scriptString);
    }
    if (ok) {
        r_msg2_main(ctx, "evaluateScript:", scriptString, 0, 0, 0);
        if (r_is_objc_ptr(r_msg2_main(ctx, "exception", 0, 0, 0, 0))) {
            livewp_js_log_exception(ctx, "setup");
            ok = false;
        }
    }
    if (scriptString) r_msg2_main(scriptString, "release", 0, 0, 0, 0);
    if (!ok) {
        livewp_remote_release(ctx);
        return false;
    }

    uint64_t fnKey = r_nsstr_retained("livewpTick");
    uint64_t jsFunction = fnKey
        ? r_msg2_main(ctx, "objectForKeyedSubscript:", fnKey, 0, 0, 0)
        : 0;
    if (fnKey) r_msg2_main(fnKey, "release", 0, 0, 0, 0);
    if (!r_is_objc_ptr(jsFunction)) {
        livewp_remote_release(ctx);
        return false;
    }

    uint64_t arrayClass = r_class("NSArray");
    uint64_t emptyArray = r_is_objc_ptr(arrayClass)
        ? r_msg2_main(arrayClass, "array", 0, 0, 0, 0)
        : 0;
    if (!r_is_objc_ptr(emptyArray)) {
        livewp_remote_release(ctx);
        return false;
    }
    LiveWPInvocationArg tickArgs[] = { { &emptyArray, sizeof(emptyArray) } };
    uint64_t tickInvocation = livewp_invocation(jsFunction,
                                                "callWithArguments:",
                                                tickArgs, 1);
    if (!r_is_objc_ptr(tickInvocation)) {
        livewp_remote_release(ctx);
        return false;
    }

    r_msg2_main(jsFunction, "callWithArguments:", emptyArray, 0, 0, 0);
    if (r_is_objc_ptr(r_msg2_main(ctx, "exception", 0, 0, 0, 0))) {
        livewp_js_log_exception(ctx, "first tick");
        livewp_remote_release(tickInvocation);
        livewp_remote_release(ctx);
        return false;
    }
    char lastError[256] = {0};
    livewp_js_global_string(ctx, "_lwpLastError", lastError, sizeof(lastError));
    if (lastError[0]) {
        log_user("[LIVEWP] first tick failed: %s\n", lastError);
        livewp_remote_release(tickInvocation);
        livewp_remote_release(ctx);
        return false;
    }

    uint64_t dictionaryClass = r_class("NSMutableDictionary");
    uint64_t state = r_is_objc_ptr(dictionaryClass)
        ? r_msg2_main(dictionaryClass, "dictionary", 0, 0, 0, 0)
        : 0;
    if (!r_is_objc_ptr(state) ||
        !livewp_state_store(state, "ctx", ctx) ||
        !livewp_state_store(state, "tick", tickInvocation) ||
        !livewp_state_store(state, "player", player) ||
        !livewp_state_store(state, "homeLayer", homeLayer) ||
        !livewp_state_store(state, "lockLayer", lockLayer) ||
        (r_is_objc_ptr(playerItem) &&
         !livewp_state_store(state, "playerItem", playerItem)) ||
        (r_is_objc_ptr(looper) && !livewp_state_store(state, "looper", looper)) ||
        !livewp_set_state(state)) {
        livewp_remote_release(tickInvocation);
        livewp_remote_release(ctx);
        return false;
    }

    // The state dictionary owns the context and invocation now.
    livewp_remote_release(tickInvocation);
    livewp_remote_release(ctx);

    uint64_t timer = livewp_make_timer(2.0, 0.5, tickInvocation);
    if (!r_is_objc_ptr(timer) ||
        !livewp_state_store(state, "timer", timer) ||
        !livewp_run_timer(timer)) {
        if (r_is_objc_ptr(timer)) {
            r_msg2_main(timer, "invalidate", 0, 0, 0, 0);
        }
        livewp_clear_state();
        return false;
    }
    return true;
}

// ============================================================================
// MARK: - Public Interface
// ============================================================================

// 从相对路径拼接为绝对路径（兼容旧版绝对路径）
NSString *livewp_absolute_path(void) {
    NSString *rel = [[NSUserDefaults standardUserDefaults] stringForKey:kLiveWPVideoPath];
    if (!rel || rel.length == 0) return nil;
    if ([rel hasPrefix:@"/"]) return rel;
    NSString *docs = [NSSearchPathForDirectoriesInDomains(NSDocumentDirectory, NSUserDomainMask, YES) firstObject];
    return [docs stringByAppendingPathComponent:rel];
}

bool livewp_apply_in_session(void)
{
    uint32_t oldSettleUS = r_settle_us(0);
    uint64_t startUs = livewp_now_us();
    LIVEWP_DEBUG_LOG("[LIVEWP][DEBUG][apply] start configured=%d paused=%d\n",
                     g_livewp_configured ? 1 : 0, g_livewp_paused ? 1 : 0);
    bool ok = false;

    NSString *videoPath = livewp_absolute_path();
    if (!videoPath || videoPath.length == 0) {
        log_user("[LIVEWP] No video path configured.\n");
        LIVEWP_DEBUG_LOG("[LIVEWP][DEBUG][apply] end ok=0 reason=no-path total=%llums\n",
                         livewp_elapsed_ms_since(startUs));
        goto out;
    }
    LIVEWP_DEBUG_LOG("[LIVEWP][DEBUG][apply] path=%s\n", videoPath.UTF8String);

    if (![[NSFileManager defaultManager] fileExistsAtPath:videoPath]) {
        log_user("[LIVEWP] Video file not found: %s\n", videoPath.UTF8String);
        LIVEWP_DEBUG_LOG("[LIVEWP][DEBUG][apply] end ok=0 reason=file-missing total=%llums\n",
                         livewp_elapsed_ms_since(startUs));
        goto out;
    }

    if (r_is_objc_ptr(livewp_get_state()) || g_livewp_configured) {
        uint64_t stopStartUs = livewp_now_us();
        livewp_stop_in_session();
        LIVEWP_DEBUG_LOG("[LIVEWP][DEBUG][apply] old-player-stop elapsed=%llums\n",
                         livewp_elapsed_ms_since(stopStartUs));
        usleep(100000);
        LIVEWP_DEBUG_LOG("[LIVEWP][DEBUG][apply] settle-sleep elapsed=100ms\n");
    }

    uint64_t createStartUs = livewp_now_us();
    bool created = livewp_create_player(videoPath);
    LIVEWP_DEBUG_LOG("[LIVEWP][DEBUG][apply] create-player ok=%d elapsed=%llums\n",
                     created ? 1 : 0, livewp_elapsed_ms_since(createStartUs));
    if (!created) {
        LIVEWP_DEBUG_LOG("[LIVEWP][DEBUG][apply] end ok=0 reason=create-player total=%llums\n",
                         livewp_elapsed_ms_since(startUs));
        goto out;
    }

    uint64_t attachStartUs = livewp_now_us();
    bool attached = livewp_attach_and_play();
    LIVEWP_DEBUG_LOG("[LIVEWP][DEBUG][apply] attach-and-play ok=%d elapsed=%llums\n",
                     attached ? 1 : 0, livewp_elapsed_ms_since(attachStartUs));
    if (!attached) {
        livewp_pause_and_remove(g_livewp_player,
                                g_livewp_home_layer,
                                g_livewp_lock_layer);
        livewp_cleanup();
        LIVEWP_DEBUG_LOG("[LIVEWP][DEBUG][apply] end ok=0 reason=attach total=%llums\n",
                         livewp_elapsed_ms_since(startUs));
        goto out;
    }

    if (!livewp_install_persistent_engine(g_livewp_player,
                                          g_livewp_player_item,
                                          g_livewp_looper,
                                          g_livewp_home_layer,
                                          g_livewp_lock_layer)) {
        livewp_pause_and_remove(g_livewp_player,
                                g_livewp_home_layer,
                                g_livewp_lock_layer);
        livewp_cleanup();
        log_user("[LIVEWP] Could not hand off to SpringBoard; LiveWP was stopped.\n");
        LIVEWP_DEBUG_LOG("[LIVEWP][DEBUG][apply] end ok=0 reason=engine total=%llums\n",
                         livewp_elapsed_ms_since(startUs));
        goto out;
    }
    // The SpringBoard state dictionary now owns the player, layers and looper.
    livewp_release_owned_handles();

    g_livewp_configured = true;
    g_livewp_paused = false;
    log_user("[LIVEWP] OK: playing.\n");
    LIVEWP_DEBUG_LOG("[LIVEWP][DEBUG][apply] end ok=1 total=%llums player=0x%llx homeLayer=0x%llx lockLayer=0x%llx\n",
                     livewp_elapsed_ms_since(startUs), g_livewp_player,
                     g_livewp_home_layer, g_livewp_lock_layer);
    ok = true;

out:
    r_settle_us(oldSettleUS);
    return ok;
}

bool livewp_stop_in_session(void)
{
    uint32_t oldSettleUS = r_settle_us(0);
    uint64_t startUs = livewp_now_us();
    uint64_t state = livewp_get_state();
    uint64_t player = state ? livewp_state_object(state, "player") : 0;
    uint64_t homeLayer = state ? livewp_state_object(state, "homeLayer") : 0;
    uint64_t lockLayer = state ? livewp_state_object(state, "lockLayer") : 0;
    uint64_t timer = state ? livewp_state_object(state, "timer") : 0;
    bool haveState = r_is_objc_ptr(state);
    bool haveHost = g_livewp_configured && r_is_objc_ptr(g_livewp_player);

    LIVEWP_DEBUG_LOG("[LIVEWP][DEBUG][stop] start configured=%d player=0x%llx homeLayer=0x%llx lockLayer=0x%llx\n",
                     g_livewp_configured ? 1 : 0,
                     r_is_objc_ptr(player) ? player : g_livewp_player,
                     r_is_objc_ptr(homeLayer) ? homeLayer : g_livewp_home_layer,
                     r_is_objc_ptr(lockLayer) ? lockLayer : g_livewp_lock_layer);
    if (!haveState && !haveHost && !g_livewp_owns_handles &&
        !r_is_objc_ptr(g_livewp_player)) {
        LIVEWP_DEBUG_LOG("[LIVEWP][DEBUG][stop] end ok=1 reason=not-configured total=%llums\n",
                         livewp_elapsed_ms_since(startUs));
        r_settle_us(oldSettleUS);
        return true;
    }

    // Stop the timer before removing the layers; a tick cannot then reattach
    // them while the state is being torn down.
    if (r_is_objc_ptr(timer)) {
        r_msg2_main(timer, "invalidate", 0, 0, 0, 0);
    }
    if (!r_is_objc_ptr(player)) player = g_livewp_player;
    if (!r_is_objc_ptr(homeLayer)) homeLayer = g_livewp_home_layer;
    if (!r_is_objc_ptr(lockLayer)) lockLayer = g_livewp_lock_layer;
    livewp_pause_and_remove(player, homeLayer, lockLayer);

    livewp_cleanup();
    g_livewp_configured = false;
    g_livewp_paused = false;
    if (haveState) {
        livewp_clear_state();
    }
    log_user("[LIVEWP] stopped.\n");
    LIVEWP_DEBUG_LOG("[LIVEWP][DEBUG][stop] end ok=1 total=%llums\n",
                     livewp_elapsed_ms_since(startUs));
    r_settle_us(oldSettleUS);
    return true;
}

bool livewp_repair_in_session(void)
{
    uint32_t oldSettleUS = r_settle_us(0);
    uint64_t startUs = livewp_now_us();
    (void)livewp_load_host_state();
    LIVEWP_DEBUG_LOG("[LIVEWP][DEBUG][repair] start configured=%d paused=%d\n",
                     g_livewp_configured ? 1 : 0, g_livewp_paused ? 1 : 0);
    if (!g_livewp_configured) {
        LIVEWP_DEBUG_LOG("[LIVEWP][DEBUG][repair] end ok=0 reason=not-configured total=%llums\n",
                         livewp_elapsed_ms_since(startUs));
        r_settle_us(oldSettleUS);
        return false;
    }
    if (g_livewp_paused) {
        LIVEWP_DEBUG_LOG("[LIVEWP][DEBUG][repair] end ok=1 reason=paused total=%llums\n",
                         livewp_elapsed_ms_since(startUs));
        r_settle_us(oldSettleUS);
        return true;
    }
    bool ok = livewp_attach_and_play();
    LIVEWP_DEBUG_LOG("[LIVEWP][DEBUG][repair] end ok=%d total=%llums\n",
                     ok ? 1 : 0, livewp_elapsed_ms_since(startUs));
    r_settle_us(oldSettleUS);
    return ok;
}

bool livewp_pause_in_session(void)
{
    uint32_t oldSettleUS = r_settle_us(0);
    uint64_t startUs = livewp_now_us();
    (void)livewp_load_host_state();
    LIVEWP_DEBUG_LOG("[LIVEWP][DEBUG][pause] start configured=%d paused=%d\n",
                     g_livewp_configured ? 1 : 0, g_livewp_paused ? 1 : 0);
    if (!g_livewp_configured) {
        LIVEWP_DEBUG_LOG("[LIVEWP][DEBUG][pause] end ok=1 reason=not-configured total=%llums\n",
                         livewp_elapsed_ms_since(startUs));
        r_settle_us(oldSettleUS);
        return true;
    }

    if (r_is_objc_ptr(g_livewp_player))
        r_msg2_main(g_livewp_player, "pause", 0, 0, 0, 0);
    if (r_is_objc_ptr(g_livewp_home_layer))
        r_msg2_main(g_livewp_home_layer, "setHidden:", 1, 0, 0, 0);
    if (r_is_objc_ptr(g_livewp_lock_layer))
        r_msg2_main(g_livewp_lock_layer, "setHidden:", 1, 0, 0, 0);

    if (!g_livewp_paused) {
        log_user("[LIVEWP] paused while screen is asleep.\n");
    }
    g_livewp_paused = true;
    LIVEWP_DEBUG_LOG("[LIVEWP][DEBUG][pause] end ok=1 total=%llums\n",
                     livewp_elapsed_ms_since(startUs));
    r_settle_us(oldSettleUS);
    return true;
}

bool livewp_resume_in_session(void)
{
    uint32_t oldSettleUS = r_settle_us(0);
    uint64_t startUs = livewp_now_us();
    (void)livewp_load_host_state();
    LIVEWP_DEBUG_LOG("[LIVEWP][DEBUG][resume] start configured=%d paused=%d\n",
                     g_livewp_configured ? 1 : 0, g_livewp_paused ? 1 : 0);
    if (!g_livewp_configured) {
        LIVEWP_DEBUG_LOG("[LIVEWP][DEBUG][resume] end ok=0 reason=not-configured total=%llums\n",
                         livewp_elapsed_ms_since(startUs));
        r_settle_us(oldSettleUS);
        return false;
    }

    bool wasPaused = g_livewp_paused;
    g_livewp_paused = false;
    if (r_is_objc_ptr(g_livewp_home_layer))
        r_msg2_main(g_livewp_home_layer, "setHidden:", 0, 0, 0, 0);
    if (r_is_objc_ptr(g_livewp_lock_layer))
        r_msg2_main(g_livewp_lock_layer, "setHidden:", 0, 0, 0, 0);

    bool ok = livewp_attach_and_play();
    if (wasPaused) {
        log_user("[LIVEWP] resumed after screen wake result=%d.\n", ok);
    }
    LIVEWP_DEBUG_LOG("[LIVEWP][DEBUG][resume] end ok=%d wasPaused=%d total=%llums\n",
                     ok ? 1 : 0, wasPaused ? 1 : 0, livewp_elapsed_ms_since(startUs));
    r_settle_us(oldSettleUS);
    return ok;
}

// 热替换视频：复用旧 player 实例，只替换 playerItem 和 looper
// 所有 AVFoundation 对象都在 SpringBoard 进程里通过 RemoteCall 创建
bool livewp_swap_video_in_session(NSString *videoPath)
{
    uint32_t oldSettleUS = r_settle_us(0);
    uint64_t startUs = livewp_now_us();
    bool ok = false;
    (void)livewp_load_host_state();
    uint64_t state = livewp_get_state();
    LIVEWP_DEBUG_LOG("[LIVEWP][DEBUG][swap] start configured=%d player=0x%llx path=%s\n",
                     g_livewp_configured ? 1 : 0, g_livewp_player,
                     videoPath ? videoPath.UTF8String : "(null)");
    if (!g_livewp_configured || !r_is_objc_ptr(g_livewp_player)) {
        log_user("[LIVEWP] swap: not configured\n");
        LIVEWP_DEBUG_LOG("[LIVEWP][DEBUG][swap] end ok=0 reason=not-configured total=%llums\n",
                         livewp_elapsed_ms_since(startUs));
        goto out;
    }

    uint64_t pathStr = r_nsstr_retained(videoPath.UTF8String);
    if (!r_is_objc_ptr(pathStr)) {
        LIVEWP_DEBUG_LOG("[LIVEWP][DEBUG][swap] end ok=0 reason=path-string total=%llums\n",
                         livewp_elapsed_ms_since(startUs));
        goto out;
    }
    uint64_t url = r_msg2_main(r_class("NSURL"), "fileURLWithPath:", pathStr, 0, 0, 0);
    r_msg2(pathStr, "release", 0, 0, 0, 0);
    if (!r_is_objc_ptr(url)) {
        LIVEWP_DEBUG_LOG("[LIVEWP][DEBUG][swap] end ok=0 reason=url total=%llums\n",
                         livewp_elapsed_ms_since(startUs));
        goto out;
    }

    // 在 SpringBoard 进程里创建新 AVPlayerItem
    uint64_t newItem = r_msg2_main(r_class("AVPlayerItem"), "playerItemWithURL:", url, 0, 0, 0);
    if (!r_is_objc_ptr(newItem)) {
        log_user("[LIVEWP] swap: failed to create playerItem\n");
        LIVEWP_DEBUG_LOG("[LIVEWP][DEBUG][swap] end ok=0 reason=player-item total=%llums\n",
                         livewp_elapsed_ms_since(startUs));
        goto out;
    }

    // replaceCurrentItemWithPlayerItem: — layer 保持不变，只是换了视频源
    r_msg2_main(g_livewp_player, "replaceCurrentItemWithPlayerItem:", newItem, 0, 0, 0);

    // 重建 looper（旧 looper 持有的是旧 item，需要换成新的）
    uint64_t looperCls = r_class("AVPlayerLooper");
    uint64_t newLooper = 0;
    if (r_is_objc_ptr(looperCls)) {
        newLooper = r_msg2_main(looperCls, "playerLooperWithPlayer:templateItem:",
                                g_livewp_player, newItem, 0, 0);
    }
    g_livewp_player_item = newItem;
    g_livewp_looper = newLooper;
    if (r_is_objc_ptr(state)) {
        if (!livewp_state_store(state, "playerItem", newItem) ||
            (r_is_objc_ptr(newLooper) &&
             !livewp_state_store(state, "looper", newLooper))) {
            log_user("[LIVEWP] swap: could not update the SpringBoard state\n");
            goto out;
        }
        if (!r_is_objc_ptr(newLooper)) {
            livewp_state_remove(state, "looper");
        }
    }

    r_msg2_main(g_livewp_player, "play", 0, 0, 0, 0);
    log_user("[LIVEWP] video swapped OK\n");
    LIVEWP_DEBUG_LOG("[LIVEWP][DEBUG][swap] end ok=1 newItem=0x%llx looper=0x%llx total=%llums\n",
                     newItem, g_livewp_looper, livewp_elapsed_ms_since(startUs));
    ok = true;

out:
    r_settle_us(oldSettleUS);
    return ok;
}

void livewp_forget_remote_state(void)
{
    livewp_release_owned_handles();
    g_livewp_player = 0;
    g_livewp_home_layer = 0;
    g_livewp_lock_layer = 0;
    g_livewp_player_item = 0;
    g_livewp_looper = 0;
    g_livewp_home_window = 0;
    g_livewp_lock_window = 0;
    g_livewp_configured = false;
    g_livewp_paused = false;
}

// ============================================================================
// MARK: - Private Helpers
// ============================================================================

static uint64_t livewp_make_layer(uint64_t player, const char *layerName)
{
    uint64_t startUs = livewp_now_us();
    LIVEWP_DEBUG_LOG("[LIVEWP][DEBUG][make-layer] start player=0x%llx\n", player);
    uint64_t layer = r_msg2_main(r_class("AVPlayerLayer"), "playerLayerWithPlayer:", player, 0, 0, 0);
    if (!r_is_objc_ptr(layer)) {
        LIVEWP_DEBUG_LOG("[LIVEWP][DEBUG][make-layer] end ok=0 reason=layer total=%llums\n",
                         livewp_elapsed_ms_since(startUs));
        return 0;
    }
    uint64_t gravity = r_nsstr_retained("AVLayerVideoGravityResizeAspectFill");
    if (r_is_objc_ptr(gravity)) {
        r_msg2_main(layer, "setVideoGravity:", gravity, 0, 0, 0);
        r_msg2(gravity, "release", 0, 0, 0, 0);
    }
    if (layerName) {
        uint64_t name = r_nsstr_retained(layerName);
        if (r_is_objc_ptr(name)) {
            r_msg2_main(layer, "setName:", name, 0, 0, 0);
            r_msg2(name, "release", 0, 0, 0, 0);
        }
    }
    LIVEWP_DEBUG_LOG("[LIVEWP][DEBUG][make-layer] end ok=1 layer=0x%llx gravityOK=%d total=%llums\n",
                     layer, r_is_objc_ptr(gravity) ? 1 : 0, livewp_elapsed_ms_since(startUs));
    return layer;
}

static bool livewp_create_player(NSString *videoPath)
{
    uint64_t startUs = livewp_now_us();
    LIVEWP_DEBUG_LOG("[LIVEWP][DEBUG][create] start path=%s\n", videoPath.UTF8String);

    uint64_t dlopenStartUs = livewp_now_us();
    uint64_t avf = r_alloc_str("/System/Library/Frameworks/AVFoundation.framework/AVFoundation");
    if (avf) { r_dlsym_call(R_TIMEOUT, "dlopen", avf, 2, 0, 0, 0, 0, 0, 0); r_free(avf); }
    LIVEWP_DEBUG_LOG("[LIVEWP][DEBUG][create] dlopen avfStrOK=%d elapsed=%llums\n",
                     avf ? 1 : 0, livewp_elapsed_ms_since(dlopenStartUs));

    uint64_t urlStartUs = livewp_now_us();
    uint64_t pathStr = r_nsstr_retained(videoPath.UTF8String);
    if (!r_is_objc_ptr(pathStr)) {
        LIVEWP_DEBUG_LOG("[LIVEWP][DEBUG][create] end ok=0 reason=path-string total=%llums\n",
                         livewp_elapsed_ms_since(startUs));
        return false;
    }
    uint64_t url = r_msg2_main(r_class("NSURL"), "fileURLWithPath:", pathStr, 0, 0, 0);
    r_msg2(pathStr, "release", 0, 0, 0, 0);
    LIVEWP_DEBUG_LOG("[LIVEWP][DEBUG][create] url=0x%llx elapsed=%llums\n",
                     url, livewp_elapsed_ms_since(urlStartUs));
    if (!r_is_objc_ptr(url)) {
        LIVEWP_DEBUG_LOG("[LIVEWP][DEBUG][create] end ok=0 reason=url total=%llums\n",
                         livewp_elapsed_ms_since(startUs));
        return false;
    }

    uint64_t itemStartUs = livewp_now_us();
    uint64_t playerItem = r_msg2_main(r_class("AVPlayerItem"), "playerItemWithURL:", url, 0, 0, 0);
    LIVEWP_DEBUG_LOG("[LIVEWP][DEBUG][create] playerItem=0x%llx elapsed=%llums\n",
                     playerItem, livewp_elapsed_ms_since(itemStartUs));
    if (!r_is_objc_ptr(playerItem)) {
        LIVEWP_DEBUG_LOG("[LIVEWP][DEBUG][create] end ok=0 reason=player-item total=%llums\n",
                         livewp_elapsed_ms_since(startUs));
        return false;
    }

    uint64_t classStartUs = livewp_now_us();
    uint64_t playerClass = r_class("AVQueuePlayer");
    if (!r_is_objc_ptr(playerClass)) playerClass = r_class("AVPlayer");
    LIVEWP_DEBUG_LOG("[LIVEWP][DEBUG][create] playerClass=0x%llx elapsed=%llums\n",
                     playerClass, livewp_elapsed_ms_since(classStartUs));
    if (!r_is_objc_ptr(playerClass)) {
        LIVEWP_DEBUG_LOG("[LIVEWP][DEBUG][create] end ok=0 reason=player-class total=%llums\n",
                         livewp_elapsed_ms_since(startUs));
        return false;
    }

    uint64_t playerStartUs = livewp_now_us();
    uint64_t player = r_msg2_main(playerClass, "playerWithPlayerItem:", playerItem, 0, 0, 0);
    LIVEWP_DEBUG_LOG("[LIVEWP][DEBUG][create] player=0x%llx elapsed=%llums\n",
                     player, livewp_elapsed_ms_since(playerStartUs));
    if (!r_is_objc_ptr(player)) {
        LIVEWP_DEBUG_LOG("[LIVEWP][DEBUG][create] end ok=0 reason=player total=%llums\n",
                         livewp_elapsed_ms_since(startUs));
        return false;
    }

    uint64_t playerConfigStartUs = livewp_now_us();
    double zero = 0.0;
    r_msg2_main_raw(player, "setVolume:", &zero, sizeof(zero), NULL, 0, NULL, 0, NULL, 0);
    r_msg2_main(player, "setPreventsDisplaySleepDuringVideoPlayback:", 0, 0, 0, 0);
    LIVEWP_DEBUG_LOG("[LIVEWP][DEBUG][create] player-config elapsed=%llums\n",
                     livewp_elapsed_ms_since(playerConfigStartUs));

    uint64_t looperStartUs = livewp_now_us();
    uint64_t looperCls = r_class("AVPlayerLooper");
    uint64_t looper = r_is_objc_ptr(looperCls)
        ? r_msg2_main(looperCls, "playerLooperWithPlayer:templateItem:", player, playerItem, 0, 0)
        : 0;
    LIVEWP_DEBUG_LOG("[LIVEWP][DEBUG][create] looperCls=0x%llx looper=0x%llx elapsed=%llums\n",
                     looperCls, looper, livewp_elapsed_ms_since(looperStartUs));

    // 两个 layer：一个给主屏幕，一个给锁屏
    uint64_t layersStartUs = livewp_now_us();
    uint64_t homeLayer = livewp_make_layer(player, kLiveWPHomeLayerName);
    uint64_t lockLayer = livewp_make_layer(player, kLiveWPLockLayerName);
    LIVEWP_DEBUG_LOG("[LIVEWP][DEBUG][create] layers home=0x%llx lock=0x%llx elapsed=%llums\n",
                     homeLayer, lockLayer, livewp_elapsed_ms_since(layersStartUs));
    if (!r_is_objc_ptr(homeLayer) || !r_is_objc_ptr(lockLayer)) {
        LIVEWP_DEBUG_LOG("[LIVEWP][DEBUG][create] end ok=0 reason=layers total=%llums\n",
                         livewp_elapsed_ms_since(startUs));
        return false;
    }

    uint64_t audioStartUs = livewp_now_us();
    uint64_t session = r_msg2_main(r_class("AVAudioSession"), "sharedInstance", 0, 0, 0, 0);
    if (r_is_objc_ptr(session)) {
        uint64_t cat = r_nsstr_retained("AVAudioSessionCategoryAmbient");
        if (r_is_objc_ptr(cat)) {
            r_dlsym_call(R_TIMEOUT, "objc_msgSend", session, r_sel("setCategory:withOptions:error:"),
                         cat, (uint64_t)1, (uint64_t)0, 0, 0, 0);
            r_msg2(cat, "release", 0, 0, 0, 0);
        }
    }
    LIVEWP_DEBUG_LOG("[LIVEWP][DEBUG][create] audio-session=0x%llx elapsed=%llums\n",
                     session, livewp_elapsed_ms_since(audioStartUs));

    g_livewp_player = player;
    g_livewp_player_item = playerItem;
    g_livewp_home_layer = homeLayer;
    g_livewp_lock_layer = lockLayer;
    g_livewp_looper = looper;
    g_livewp_paused = false;
    livewp_remote_retain(player);
    livewp_remote_retain(playerItem);
    livewp_remote_retain(looper);
    livewp_remote_retain(homeLayer);
    livewp_remote_retain(lockLayer);
    g_livewp_owns_handles = true;
    LIVEWP_DEBUG_LOG("[LIVEWP][DEBUG][create] end ok=1 player=0x%llx item=0x%llx looper=0x%llx total=%llums\n",
                     g_livewp_player, g_livewp_player_item, g_livewp_looper,
                     livewp_elapsed_ms_since(startUs));
    return true;
}

// 辅助：把 layer 插到指定 window 的 index 0，返回是否已附着成功。
static bool livewp_ensure_layer_in_window(uint64_t layer, uint64_t window, bool *movedOut)
{
    uint64_t startUs = livewp_now_us();
    if (movedOut) *movedOut = false;
    LIVEWP_DEBUG_LOG("[LIVEWP][DEBUG][ensure] start layer=0x%llx window=0x%llx\n", layer, window);
    if (!r_is_objc_ptr(layer) || !r_is_objc_ptr(window)) {
        LIVEWP_DEBUG_LOG("[LIVEWP][DEBUG][ensure] end ok=0 reason=invalid-args layerOK=%d windowOK=%d total=%llums\n",
                         r_is_objc_ptr(layer) ? 1 : 0, r_is_objc_ptr(window) ? 1 : 0,
                         livewp_elapsed_ms_since(startUs));
        return false;
    }

    uint64_t winLayerStartUs = livewp_now_us();
    uint64_t winLayer = r_msg2_main(window, "layer", 0, 0, 0, 0);
    LIVEWP_DEBUG_LOG("[LIVEWP][DEBUG][ensure] winLayer=0x%llx elapsed=%llums\n",
                     winLayer, livewp_elapsed_ms_since(winLayerStartUs));
    if (!r_is_objc_ptr(winLayer)) {
        LIVEWP_DEBUG_LOG("[LIVEWP][DEBUG][ensure] end ok=0 reason=window-layer total=%llums\n",
                         livewp_elapsed_ms_since(startUs));
        return false;
    }

    LiveWPRect bounds = {0};
    uint64_t frameStartUs = livewp_now_us();
    r_msg2_main_struct_ret(window, "bounds", &bounds, sizeof(bounds),
                           NULL, 0, NULL, 0, NULL, 0, NULL, 0);
    r_msg2_main_raw(layer, "setFrame:",
                    &bounds, sizeof(bounds), NULL, 0, NULL, 0, NULL, 0);
    LIVEWP_DEBUG_LOG("[LIVEWP][DEBUG][ensure] frame x=%.1f y=%.1f w=%.1f h=%.1f elapsed=%llums\n",
                     bounds.x, bounds.y, bounds.w, bounds.h,
                     livewp_elapsed_ms_since(frameStartUs));

    uint64_t insertStartUs = livewp_now_us();
    uint64_t curSuper = r_msg2_main(layer, "superlayer", 0, 0, 0, 0);
    if (curSuper != winLayer) {
        if (r_is_objc_ptr(curSuper))
            r_msg2_main(layer, "removeFromSuperlayer", 0, 0, 0, 0);
        r_msg2_main(winLayer, "insertSublayer:atIndex:", layer, 0, 0, 0);
        if (movedOut) *movedOut = true;
    }
    LIVEWP_DEBUG_LOG("[LIVEWP][DEBUG][ensure] end ok=1 curSuper=0x%llx winLayer=0x%llx moved=%d insertElapsed=%llums total=%llums\n",
                     curSuper, winLayer, (movedOut && *movedOut) ? 1 : 0,
                     livewp_elapsed_ms_since(insertStartUs),
                     livewp_elapsed_ms_since(startUs));
    return true;
}

static bool livewp_attach_and_play(void)
{
    uint64_t startUs = livewp_now_us();
    LIVEWP_DEBUG_LOG("[LIVEWP][DEBUG][attach] start paused=%d player=0x%llx cachedHome=0x%llx cachedLock=0x%llx\n",
                     g_livewp_paused ? 1 : 0, g_livewp_player,
                     g_livewp_home_window, g_livewp_lock_window);
    if (g_livewp_paused) {
        if (r_is_objc_ptr(g_livewp_player))
            r_msg2_main(g_livewp_player, "pause", 0, 0, 0, 0);
        LIVEWP_DEBUG_LOG("[LIVEWP][DEBUG][attach] end ok=1 reason=paused total=%llums\n",
                         livewp_elapsed_ms_since(startUs));
        return true;
    }

    bool homeMoved = false;
    bool lockMoved = false;
    uint64_t cachedStartUs = livewp_now_us();
    bool homeOK = livewp_ensure_layer_in_window(g_livewp_home_layer,
                                                g_livewp_home_window,
                                                &homeMoved);
    bool lockOK = livewp_ensure_layer_in_window(g_livewp_lock_layer,
                                                g_livewp_lock_window,
                                                &lockMoved);
    LIVEWP_DEBUG_LOG("[LIVEWP][DEBUG][attach] cached homeOK=%d lockOK=%d homeMoved=%d lockMoved=%d elapsed=%llums\n",
                     homeOK ? 1 : 0, lockOK ? 1 : 0, homeMoved ? 1 : 0,
                     lockMoved ? 1 : 0, livewp_elapsed_ms_since(cachedStartUs));
    if (homeOK || lockOK) {
        uint64_t playStartUs = livewp_now_us();
        r_msg2_main(g_livewp_player, "play", 0, 0, 0, 0);
        LIVEWP_DEBUG_LOG("[LIVEWP][DEBUG][attach] play cached elapsed=%llums\n",
                         livewp_elapsed_ms_since(playStartUs));
        if (homeMoved || lockMoved) {
            LIVEWP_DEBUG_LOG("[LIVEWP][DEBUG][attach] repair reused cached windows homeMoved=%d lockMoved=%d\n",
                             homeMoved, lockMoved);
        }
        LIVEWP_DEBUG_LOG("[LIVEWP][DEBUG][attach] end ok=1 path=cached total=%llums\n",
                         livewp_elapsed_ms_since(startUs));
        return true;
    }

    uint64_t appStartUs = livewp_now_us();
    uint64_t app = r_msg2_main(r_class("UIApplication"), "sharedApplication", 0, 0, 0, 0);
    LIVEWP_DEBUG_LOG("[LIVEWP][DEBUG][attach] app=0x%llx elapsed=%llums\n",
                     app, livewp_elapsed_ms_since(appStartUs));
    if (!r_is_objc_ptr(app)) {
        LIVEWP_DEBUG_LOG("[LIVEWP][DEBUG][attach] end ok=0 reason=app total=%llums\n",
                         livewp_elapsed_ms_since(startUs));
        return false;
    }

    // 遍历所有 window，找 SBHomeScreenWindow 和 SBCoverSheetWindow
    uint64_t windowsStartUs = livewp_now_us();
    uint64_t windows = r_msg2_main(app, "windows", 0, 0, 0, 0);
    uint64_t wCount = r_is_objc_ptr(windows) ? r_msg2_main(windows, "count", 0, 0, 0, 0) : 0;
    uint64_t homeWin = 0;
    uint64_t lockWin = 0;
    uint64_t homeScreenViewCls = r_class("SBHomeScreenView");
    uint64_t coverSheetCls = r_class("SBCoverSheetWindow");
    LIVEWP_DEBUG_LOG("[LIVEWP][DEBUG][attach] windows=0x%llx count=%llu homeViewCls=0x%llx coverCls=0x%llx elapsed=%llums\n",
                     windows, wCount, homeScreenViewCls, coverSheetCls,
                     livewp_elapsed_ms_since(windowsStartUs));

    uint64_t scanStartUs = livewp_now_us();
    for (uint64_t i = 0; i < wCount && i < 32; i++) {
        uint64_t w = r_msg2_main(windows, "objectAtIndex:", i, 0, 0, 0);
        if (!r_is_objc_ptr(w)) continue;
        LIVEWP_DEBUG_LOG("[LIVEWP][DEBUG][attach] scan window[%llu]=0x%llx\n", i, w);

        // 检查是不是 SBCoverSheetWindow
        if (livewp_is_kind_of_class_fast(w, coverSheetCls)) {
            lockWin = w;
            LIVEWP_DEBUG_LOG("[LIVEWP][DEBUG][attach] found lock window[%llu]=0x%llx\n", i, w);
            if (homeWin) break;
            continue;
        }

        // 检查子视图有没有 SBHomeScreenView
        if (!homeWin && r_is_objc_ptr(homeScreenViewCls)) {
            uint64_t subs = r_msg2_main(w, "subviews", 0, 0, 0, 0);
            uint64_t sCount = r_is_objc_ptr(subs) ? r_msg2_main(subs, "count", 0, 0, 0, 0) : 0;
            LIVEWP_DEBUG_LOG("[LIVEWP][DEBUG][attach] window[%llu] subviews=0x%llx count=%llu\n",
                             i, subs, sCount);
            for (uint64_t j = 0; j < sCount && j < 4; j++) {
                uint64_t sv = r_msg2_main(subs, "objectAtIndex:", j, 0, 0, 0);
                if (livewp_is_kind_of_class_fast(sv, homeScreenViewCls)) {
                    homeWin = w;
                    LIVEWP_DEBUG_LOG("[LIVEWP][DEBUG][attach] found home window[%llu]=0x%llx subview[%llu]=0x%llx\n",
                                     i, w, j, sv);
                    if (lockWin) break;
                    break;
                }
            }
        }
    }
    LIVEWP_DEBUG_LOG("[LIVEWP][DEBUG][attach] scan complete home=0x%llx lock=0x%llx elapsed=%llums\n",
                     homeWin, lockWin, livewp_elapsed_ms_since(scanStartUs));

    // 把各自的 layer 插到各自的 window
    if (r_is_objc_ptr(homeWin)) {
        uint64_t homeAttachStartUs = livewp_now_us();
        homeOK = livewp_ensure_layer_in_window(g_livewp_home_layer, homeWin, &homeMoved);
        if (homeOK) g_livewp_home_window = homeWin;
        LIVEWP_DEBUG_LOG("[LIVEWP][DEBUG][attach] home attach ok=%d moved=%d elapsed=%llums\n",
                         homeOK ? 1 : 0, homeMoved ? 1 : 0,
                         livewp_elapsed_ms_since(homeAttachStartUs));
    }
    if (r_is_objc_ptr(lockWin)) {
        uint64_t lockAttachStartUs = livewp_now_us();
        lockOK = livewp_ensure_layer_in_window(g_livewp_lock_layer, lockWin, &lockMoved);
        if (lockOK) g_livewp_lock_window = lockWin;
        LIVEWP_DEBUG_LOG("[LIVEWP][DEBUG][attach] lock attach ok=%d moved=%d elapsed=%llums\n",
                         lockOK ? 1 : 0, lockMoved ? 1 : 0,
                         livewp_elapsed_ms_since(lockAttachStartUs));
    }

    uint64_t playStartUs = livewp_now_us();
    r_msg2_main(g_livewp_player, "play", 0, 0, 0, 0);
    LIVEWP_DEBUG_LOG("[LIVEWP][DEBUG][attach] play scanned elapsed=%llums\n",
                     livewp_elapsed_ms_since(playStartUs));

    LIVEWP_DEBUG_LOG("[LIVEWP][DEBUG][attach] end ok=%d home=0x%llx(%d) lock=0x%llx(%d) wCount=%llu total=%llums\n",
                     (homeOK || lockOK) ? 1 : 0, homeWin, homeMoved,
                     lockWin, lockMoved, wCount, livewp_elapsed_ms_since(startUs));
    return homeOK || lockOK;
}

static bool livewp_load_host_state(void)
{
    if (g_livewp_configured &&
        r_is_objc_ptr(g_livewp_player) &&
        r_is_objc_ptr(g_livewp_home_layer) &&
        r_is_objc_ptr(g_livewp_lock_layer)) {
        return true;
    }
    uint64_t state = livewp_get_state();
    if (!r_is_objc_ptr(state)) return false;
    uint64_t player = livewp_state_object(state, "player");
    uint64_t playerItem = livewp_state_object(state, "playerItem");
    uint64_t looper = livewp_state_object(state, "looper");
    uint64_t homeLayer = livewp_state_object(state, "homeLayer");
    uint64_t lockLayer = livewp_state_object(state, "lockLayer");
    if (!r_is_objc_ptr(player) || !r_is_objc_ptr(homeLayer) ||
        !r_is_objc_ptr(lockLayer)) {
        return false;
    }
    g_livewp_player = player;
    g_livewp_player_item = playerItem;
    g_livewp_looper = looper;
    g_livewp_home_layer = homeLayer;
    g_livewp_lock_layer = lockLayer;
    g_livewp_configured = true;
    g_livewp_paused = false;
    return true;
}

static void livewp_cleanup(void)
{
    livewp_release_owned_handles();
    g_livewp_player = 0;
    g_livewp_player_item = 0;
    g_livewp_home_layer = 0;
    g_livewp_lock_layer = 0;
    g_livewp_looper = 0;
    g_livewp_home_window = 0;
    g_livewp_lock_window = 0;
    g_livewp_configured = false;
    g_livewp_paused = false;
}
