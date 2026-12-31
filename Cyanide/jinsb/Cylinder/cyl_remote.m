//  cyl_remote.m - see cyl_remote.h.
#import "cyl_remote.h"

// methods cylinder.m calls for an object that is not owned by the caller
static const char *const kObjectResults[] = {
    "array", "data", "sharedInstance", "iconManager", "rootFolderController", "folderView", "scrollView", "layer",
    "archivedDataWithRootObject:", "valueForKey:", "valueForKeyPath:", "decimalNumberWithString:", "signatureWithObjCTypes:",
    "invocationWithMethodSignature:", "expressionWithFormat:argumentArray:", "arrayByAddingObjectsFromArray:", "objectAtIndex:",
    "defaultCenter", "decompressedDataUsingAlgorithm:error:", "unarchiveObjectWithData:", "updateLinkForView:",
    "beforeCATransactionCommit", "iconListViews", "firstObject",
};
static uint64_t *gHeld; static size_t gHeldCount, gHeldRoom;

uint64_t cyl_remote_msg(uint64_t obj, const char *sel, uint64_t a0, uint64_t a1, uint64_t a2, uint64_t a3) {
    if (!obj) return 0;
    for (size_t i = 0; i < sizeof kObjectResults / sizeof *kObjectResults; i++) {
        if (strcmp(sel, kObjectResults[i])) continue;
        uint64_t r = rl_m_retained(obj, sel, 4, a0, a1, a2, a3);
        if (r_is_objc_ptr(r)) {
            if (gHeldCount == gHeldRoom) { gHeldRoom = gHeldRoom ? gHeldRoom * 2 : 256; gHeld = realloc(gHeld, gHeldRoom * sizeof *gHeld); }
            gHeld[gHeldCount++] = r;
        }
        return r;
    }
    return rl_m(obj, sel, 4, a0, a1, a2, a3);
}

// A release is only sent for an object that is still a live allocation in SpringBoard. One that is not (a constant
// of a system library, or an object something else has let go already) would crash SpringBoard in objc_release.
void cyl_remote_release(uint64_t obj, const char *what) {
    if (!r_is_objc_ptr(obj) || (obj >> 63)) return;
    if (!rl_c("malloc_size", 1, obj)) { static int n; if (n++ < 20) rl_log(@"[Cylinder] not released (%s): 0x%llx is no live allocation", what, obj); return; }
    rl_release_later(obj);
}

void cyl_remote_done(void) {
    for (size_t i = 0; i < gHeldCount; i++) cyl_remote_release(gHeld[i], "held result");
    gHeldCount = 0;
}

// log_user() comes from Cyanide (LogTextView.m): the format is the same.
