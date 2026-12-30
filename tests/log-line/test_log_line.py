#!/usr/bin/env python3
"""How bad a line of the log looks matches how bad it is."""
import pathlib, subprocess, sys, tempfile

CY = pathlib.Path(__file__).resolve().parents[2] / "Cyanide"
CASES = [
    # line, level, source, text
    ("[14:45:02.709] [OK] Kernel access is ready.", "OK", "CYANIDE", "Kernel access is ready."),
    ("[WARN] 120 Hz ProMotion did not apply cleanly.", "WARN", "CYANIDE", None),
    ("[FAIL] NanoRegistry override clear failed", "ERROR", "CYANIDE", None),
    ("[14:44:53.544] [TERMINUS] starting profile=iphone19,2-24A446", "INFO", "TERMINUS", "starting profile=iphone19,2-24A446"),
    ("[RUN 2/6] Themer", "INFO", "RUN 2/6", "Themer"),
    ("[DONE] All requested changes finished", "OK", "RUN", None),
    ("[DONE] Finished with warnings \u2014 did not apply: X. They stay pending and are retried", "WARN", "RUN", None),
    ("[SETTINGS] kexploit_opa334 failed: -1", "ERROR", "SETTINGS", None),
    ("[SETTINGS] restored=3 failed=0", "INFO", "SETTINGS", None),
    ("[SBC] 0 failures, 12 icons", "INFO", "SBC", None),
    ("[RC] release=1 error=none", "INFO", "RC", None),
    ("[SBC] write failed=10", "ERROR", "SBC", None),
    ("[CALLREC] open temp failed for StopDisclosure.caf errno=17.", "ERROR", "CALLREC", None),
    ("[CALLREC] open_dprotected_np(class 4) failed for a.caf errno=17; trying plain open", "WARN", "CALLREC", None),
    ("[CALLREC] The clone of a.caf can't be written (errno=1); creating a new file.", "WARN", "CALLREC", None),
    ("[CALLREC] WARNING: this modifies system files", "WARN", "CALLREC", None),
    ("[EXCPORT] gate: backgrounded=1 \u2014 own-process exception-port traps now REFUSED", "INFO", "EXCPORT", None),
    ("[RC] detach-gate: CLOSED \u2014 new acquisitions fail-fast", "INFO", "RC", None),
    ("[FILES] hotdog /private/var/mobile: refused (-4)", "WARN", "FILES", None),
    ("[TERMINUS] refusing to start: a previous session did not close; reboot before retrying", "ERROR", "TERMINUS", None),
    ("[TERMINUS] KASLR DISCLOSURE starting (timeout=60s)", "INFO", "TERMINUS", None),
    ("[UPDATE] check failed: offline", "WARN", "UPDATE", None),
    ("[RepoTweaks ERROR] bad JSON", "ERROR", "REPOTWEAKS", "bad JSON"),
    ("[+] pcObject: 7", "INFO", "KERNEL", "pcObject: 7"),
    ("[-] free_thread: mach_vm_map missed race: kr=0x1", "WARN", "KERNEL", None),
    ("[-] init_globals: allocation failed", "ERROR", "KERNEL", None),
    ("[init_remote_call_internal:120] thread ready", "INFO", "RC", "init_remote_call_internal:120] thread ready"),
    ("[SBC:DOCKAPP] ok", "INFO", "SBC:DOCKAPP", "ok"),
    ("      Resizing icons: page 1 of 4", "INFO", "", "Resizing icons: page 1 of 4"),
    ("[14:45:02.709]       [TIME] Whole run: 31.15s, 0 remote calls", "INFO", "TIME", "Whole run: 31.15s, 0 remote calls"),
    ("[0x0000000000001000+0x010] 00 00", "INFO", "", None),
    ("# Cyanide chain session", "INFO", "", None),
    ("[", "INFO", "", "["),
    ("[]", "INFO", "", "[]"),
    ("", "INFO", "", ""),
]
MAIN = r"""
#include "LogLine.h"
#include <stdio.h>
#include <string.h>
int main(void) {
    char line[4096];
    while (fgets(line, sizeof line, stdin)) {
        line[strcspn(line, "\n")] = 0;
        LogLine l;
        log_line_read(line, &l);
        const char *name = log_line_level_name(l.level);
        printf("%s\t%s\t%s\n", name ? name : l.level == LogLineOK ? "OK" : "INFO", l.source, l.text);
    }
}
"""
with tempfile.TemporaryDirectory() as d:
    c = pathlib.Path(d) / "main.c"
    c.write_text(MAIN)
    subprocess.run(["cc", "-Wall", "-Wextra", "-Werror", "-D_DEFAULT_SOURCE", f"-I{CY}", "-o", f"{d}/t", str(c), str(CY / "LogLine.c")], check=True)
    if len(sys.argv) > 1:       # read a real log
        sys.exit(subprocess.run([f"{d}/t"], stdin=open(sys.argv[1], "rb")).returncode)
    out = subprocess.run([f"{d}/t"], input="\n".join(c[0] for c in CASES) + "\n", text=True, encoding="utf-8",
                         capture_output=True, check=True).stdout.split("\n")
bad = 0
for (line, level, source, text), got in zip(CASES, out):
    got = got.split("\t")
    if got[:2] != [level, source] or (text is not None and got[2] != text):
        print("FAIL", repr(line), got)
        bad += 1
print("log line: %d of %d ok" % (len(CASES) - bad, len(CASES)))
sys.exit(bad != 0)
