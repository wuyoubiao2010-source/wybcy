#!/usr/bin/env python3
"""Triage kolbicz/Cyanide-terminus issues against the device profiles.

Reads every open issue with gh, pulls hw.machine and kern.osversion out of
the "Share Device Info" block (or the title), and classifies the pair with
the same rules as gen_support_matrix.py (and so as the app itself). Each
issue gets a proposed reply and labels:

- Supported: the allowlist admits the pair; "update to the latest beta".
- Experimental: offsets exist, opt-in needed.
- Beta: file tools only, or a beta without a profile (needs firmware).
- Blocked: with the reason (no ANE carrier plan, iOS 27.3 or later, ...).
- iPad: point to the iPad umbrella issue (--ipad-issue).
- No pair in the issue: ask for Share Device Info.

usage:
  triage_issues.py                 # dry run: table of issue -> verdict
  triage_issues.py --json issues.json  # use a saved `gh issue list --json` dump
  triage_issues.py --apply         # post comments and add labels
  triage_issues.py --apply --close # also close issues whose verdict is "supported"
Needs an authenticated gh (or --json). Labels are created if missing.
"""
import argparse, json, pathlib, re, subprocess, sys, tempfile

HERE = pathlib.Path(__file__).resolve().parent
ROOT = HERE.parents[1]
REPO = "kolbicz/Cyanide-terminus"
MATRIX_URL = f"https://github.com/{REPO}/blob/main/SUPPORT-MATRIX.md"
VERSION = re.search(r"MARKETING_VERSION = ([0-9.]+);",
                    (ROOT / "Cyanide.xcodeproj/project.pbxproj").read_text())[1]

sys.path.insert(0, str(HERE))
import gen_support_matrix as gsm  # noqa: E402

MARK = "<!-- cyanide-triage -->"
MACHINE_RE = re.compile(r"\b((?:iPhone|iPad)\d{1,2},\d{1,2})\b")
INFO_MACHINE = re.compile(r"hw\.machine\s*:\s*((?:iPhone|iPad)\d{1,2},\d{1,2})")
INFO_BUILD = re.compile(r"ios\s*:\s*(\S+)\s*\((\w+)\)")
BUILD_RE = re.compile(r"\b(2[4-9][A-Z]\d{3,6}[a-z]?)\b")
LABELS = {
    "supported": ("supported-in-release", "d93f0b"),
    "experimental": ("testing", "fbca04"),
    "beta": ("beta-files-only", "c5def5"),
    "needs-firmware": ("needs-firmware", "bfd4f2"),
    "blocked": ("not-supported", "d4c5f9"),
    "ipad": ("ipad", "5319e7"),
    "needs-info": ("needs-device-info", "d876e3"),
}


def gh(*args, check=True):
    return subprocess.run(["gh", *args], check=check, capture_output=True, text=True).stdout


def issues_from_gh():
    return json.loads(gh("issue", "list", "-R", REPO, "-s", "open", "-L", "1000",
                         "--json", "number,title,body,labels"))


def find_pair(issue):
    body = issue.get("body") or ""
    m = INFO_MACHINE.search(body)
    b = INFO_BUILD.search(body)
    if m and b:
        return m[1], b[2], b[1]
    text = issue["title"] + "\n" + body
    m = MACHINE_RE.search(text)
    b = BUILD_RE.search(text)
    return (m[1] if m else None), (b[1] if b else None), None


def verdict(issue, rows_by_pair, exe, ipad_issue):
    machine, build, ios = find_pair(issue)
    if not machine or not build:
        return "needs-info", "needs-info", None, (machine, build, ios)
    r = rows_by_pair.get((machine, build))
    if not r:
        if machine.startswith("iPad"):
            body = ("Thanks for the device info. Cyanide has no kernel profile for "
                    f"`{machine}` on `{build}` yet.")
            if ipad_issue:
                body += f" iPad support is tracked in #{ipad_issue}."
            body += " Please post the log there so it can be used when the profile lands."
            return "ipad", "ipad", body, (machine, build, ios)
        body = ("Thanks for the device info. Cyanide has no kernel profile for `" + f"{machine}` on `{build}` yet.\n\n"
                "If `" + f"{build}`" + " is still signed, the pipeline can derive one from Apple's kernelcache. "
                "If it is an iOS beta or an old build, see CONTRIBUTING-offsets.md for how to contribute the "
                "kernelcache (`ipsw download ipsw --device " + machine + " --build " + build + " --kernel`).")
        if re.search(r"[a-z]$", build):
            return "needs-firmware", "needs-firmware", body, (machine, build, ios)
        return "no-profile", None, body, (machine, build, ios)
    state = gsm.classify(exe, r)
    ios_txt = gsm.VERSION.get(build, ios or build)
    name = r["device"]
    if state == "Supported":
        body = (f"Thanks! The {name} (`{machine}`) on iOS {ios_txt} (`{build}`) is on Cyanide's supported "
                "list. Please update to the latest beta from the Releases page (or wait for it, if it is not "
                "out yet). If it still stops, open a bug issue with the log from Share Device Info.")
        return "supported", "supported", body, (machine, build, ios)
    if state == "Experimental":
        body = (f"Thanks! Cyanide {VERSION} has offsets for the {name} (`{machine}`) on iOS {ios_txt} (`{build}`) "
                "from the ios-offsets-db project, but they are **Experimental**: not tested on a phone yet.\n\n"
                "To try: update to the latest beta, tap **Run** and choose **Enable Experimental** in the "
                "\"Not Supported\" alert. It may fail or restart the phone; please post the log (Share Device Info "
                "and the exploit log) here either way. The full list is in the [support matrix](" + MATRIX_URL + ").")
        return "experimental", "experimental", body, (machine, build, ios)
    if state == "Beta: file tools":
        body = (f"Thanks! iOS {ios_txt} is a beta build. Cyanide on iOS 27 betas gives kernel access and tools "
                "that change files only (File Browser, System Cleanup); tweaks don't work there yet. "
                "Please send the log if something fails.")
        return "beta", "beta", body, (machine, build, ios)
    if "27.3" in state:
        body = ("Thanks for the device info. iOS 27.3 and later fixed the Apple Neural Engine flaw that "
                "Cyanide relies on, so Cyanide can't run there; 27.2.1 is the last version.")
        return "ios-27.3", "blocked", body, (machine, build, ios)
    body = (f"Thanks for the device info. The {name} (`{machine}`) on iOS {ios_txt} (`{build}`) has a profile, "
            f"but it is **{state[len('Blocked: '):]}**, so it can't run for now. The [support matrix]("
            + MATRIX_URL + ") lists what each pair needs.")
    return "blocked", "blocked", body, (machine, build, ios)


def needs_info_body(ios):
    where = "iOS 27.0 to 27.2.1" if not ios else f"iOS {ios}"
    return ("Thanks for the report. To check support, please send the device info: in Cyanide, open "
            "**Settings, System Info, Share Device Info** and paste the whole block here. It shows the exact "
            f"model (`hw.machine`) and build. {where.capitalize() if where[0].islower() else where} is what "
            "Cyanide supports today.")


def ensure_labels(keys):
    have = {l["name"] for l in json.loads(gh("label", "list", "-R", REPO, "--limit", "200", "--json", "name"))}
    for key in keys:
        if not key: continue
        name, color = LABELS[key]
        if name not in have:
            gh("label", "create", name, "-R", REPO, "--color", color, "--force")


def apply(issue, key, body, close):
    num = str(issue["number"])
    label = LABELS[key][0] if key else "device-profile"
    current = {l["name"] for l in issue["labels"]}
    if label not in current:
        gh("issue", "edit", num, "-R", REPO, "--add-label", label)
    text = MARK + "\n" + body
    if MARK not in (issue.get("body") or "") and not any(
            MARK in c.get("body", "") for c in json.loads(gh("issue", "view", num, "-R", REPO,
                                                             "--json", "comments"))["comments"]):
        gh("issue", "comment", num, "-R", REPO, "--body", text)
    if close:
        gh("issue", "close", num, "-R", REPO, "--reason", "completed")


def main():
    ap = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    ap.add_argument("--json", help="saved `gh issue list --json number,title,body,labels` dump")
    ap.add_argument("--apply", action="store_true", help="post comments and labels")
    ap.add_argument("--close", action="store_true", help="close issues whose verdict is supported")
    ap.add_argument("--ipad-issue", type=int, help="issue number of the iPad umbrella issue")
    ap.add_argument("--only", type=int, nargs="*", help="limit to these issue numbers")
    a = ap.parse_args()
    issues = json.loads(pathlib.Path(a.json).read_text()) if a.json else issues_from_gh()
    rows = gsm.load()
    by_pair = {(r["machine"], r["build"]): r for r in rows}
    with tempfile.TemporaryDirectory() as tmp:
        exe = gsm.build_harness(tmp)
        device = [i for i in issues
                  if "device-profile" in {l["name"] for l in i["labels"]} or i["title"].startswith("[Device]")]
        rest = [i for i in issues if i not in device]
        issues = device
        results = [verdict(i, by_pair, exe, a.ipad_issue) for i in issues]
    if not a.only:
        print(f"{len(rest)} other open issues are not device reports and are skipped.")
    if a.only:
        keep = [(i, v) for i, v in zip(issues, results) if i["number"] in a.only]
        issues = [i for i, _ in keep]
        results = [v for _, v in keep]
    for i, (kind, label, body, (machine, build, ios)) in zip(issues, results):
        print(f"#{i['number']:<4} {kind:<14} {LABELS[label][0] if label else 'device-profile':<20} {machine or '-':<10} {build or '-':<10} {i['title'][:50]}")
    if not a.apply:
        print(f"\nDry run. {len(issues)} issues; pass --apply to post.")
        return
    ensure_labels({v[1] for v in results})
    for i, (kind, label, body, _) in zip(issues, results):
        apply(i, label, body or needs_info_body(_[2]), a.close and kind == "supported")
        print(f"#{i['number']} {label} {'closed' if a.close and kind == 'supported' else ''}")


if __name__ == "__main__":
    main()
