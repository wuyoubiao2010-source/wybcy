#!/usr/bin/env python3
"""Supervision and MobileGestalt ask for their own path before writing (issue 168).

On iOS 27 the /private/var token doesn't cover system group containers. Both
tools ask for the exact path, and MobileGestalt does so before it touches the
file's mode. Carrier Alias (PR 231) must not wait on SpringBoard without a limit.
"""
import pathlib
CY = pathlib.Path(__file__).resolve().parents[2] / "Cyanide"


def body(text, signature):
    start = text.index("\n" + signature)
    return text[start:text.index("\n}\n", start)]


mg = body((CY / "tweaks/mobilegestalt.m").read_text(), "static bool mg_write_file_in_place(NSData *data, NSData *original)\n")
grant = mg.index("terminus_sbx_grant_path(path,")
assert mg.index("if (terminus_backend_target_supported()) {") < grant < mg.index("vnode_apfs_chmod(path, writable)")
assert mg.index("access(path, R_OK | W_OK) == 0", grant) < mg.index("if (writable) return mg_write_file_in_place_unchecked(data, original);")

sup = body((CY / "tweaks/supervision.m").read_text(), "static bool sup_write_plist(NSDictionary *plist, NSPropertyListFormat format)\n")
grant = sup.index("terminus_sbx_grant_path(dir,")
assert sup.index("terminus_backend_target_supported() &&") < grant
assert grant < sup.index("vnode_apfs_chmod(dir, writable)") and grant < sup.index("sup_write_plist_inplace(")

carrier = (CY / "tweaks/carrier_alias.m").read_text()
assert "waitUntilAllOperationsAreFinished" not in carrier
assert '"operationCount"' in body(carrier, "static bool ca_run_on_queue(")
print("system group access ok")
