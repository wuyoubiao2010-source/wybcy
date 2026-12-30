#!/usr/bin/env python3
"""The update check finds the betas: pre-releases tagged beta-N, versioned by their IPA."""
import json, pathlib, re, subprocess, sys, tempfile
SRC = (pathlib.Path(__file__).resolve().parents[2] / "Cyanide/UpdateChecker.m").read_text()
def cut(head): return re.search(re.escape(head) + r".*?\n}\n", SRC, re.S)[0]
MAIN = '#import <Foundation/Foundation.h>\n' + cut("static int compare_versions(") + cut("static NSString *update_version_in(") \
    + cut("static NSDictionary<NSString *, NSString *> *update_newest_release(") + r'''
int main(int c, char **v) { @autoreleasepool {
    id feed = [NSJSONSerialization JSONObjectWithData:[NSData dataWithContentsOfFile:@(v[1])] options:0 error:nil];
    NSDictionary *r = update_newest_release(feed);
    printf("%s %s %d\n", [r[@"version"] UTF8String] ?: "none", [r[@"url"] UTF8String] ?: "-",
           r ? compare_versions(r[@"version"], @"2.0.2") : 0);
} }'''
def rel(tag, *assets, draft=False, pre=True):
    return {"tag_name": tag, "html_url": "u/" + tag, "draft": draft, "prerelease": pre, "body": None,
            "assets": [{"name": a} for a in assets]}
with tempfile.TemporaryDirectory() as t:
    t = pathlib.Path(t); (t / "m.m").write_text(MAIN)
    subprocess.run(["xcrun", "clang", "-fobjc-arc", "-framework", "Foundation", t / "m.m", "-o", t / "m"], check=True)
    def run(feed):
        (t / "f.json").write_text(json.dumps(feed))
        return subprocess.run([t / "m", t / "f.json"], capture_output=True, text=True, check=True).stdout.strip()
    betas = [rel("beta-3", "Cyanide-2.0.2-beta3.ipa"), rel("beta-2", "Cyanide-2.0.1-beta2.ipa")]
    assert run(betas) == "2.0.2 u/beta-3 0"                                             # Beta 3 is up to date
    assert run([rel("beta-4", "notes.txt", "Cyanide-2.0.3-beta4.ipa")] + betas) == "2.0.3 u/beta-4 1"
    assert run(betas + [rel("v2.1.0", "Cyanide.ipa", pre=False)]) == "2.1.0 u/v2.1.0 1"  # version from the tag
    assert run([rel("beta-5", "Cyanide-2.0.4-beta5.ipa", draft=True), rel("beta-4")] + betas) == "2.0.2 u/beta-3 0"
    assert run([]) == run({"message": "Not Found"}) == "none - 0"
    if len(sys.argv) > 1: print("live feed:", run(json.loads(pathlib.Path(sys.argv[1]).read_text())))
assert "repos/kolbicz/Cyanide-terminus/releases?" in SRC and "releases/latest" not in SRC.split("@implementation")[0].split("static NSDictionary")[0]
print("update checker ok")
