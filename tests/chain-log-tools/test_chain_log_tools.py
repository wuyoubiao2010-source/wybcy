#!/usr/bin/env python3
"""Kernel access and tools started outside the queue run get a chain log too."""
import pathlib
CY = pathlib.Path(__file__).resolve().parents[2] / "Cyanide"
S = (CY / "SettingsViewController.m").read_text(encoding="utf-8")
L = (CY / "LogTextView.m").read_text(encoding="utf-8")

def body(text, start):
    i = text.index(start)
    return text[i:text.index("\n}\n", i)]

run = body(S, "static void settings_run_exploit_with_log_confirmed(")
order = [run.index(x) for x in ('settings_try_claim_actions_lock("Run Exploit"', "log_session_begin_if_none()",
                                "Getting kernel access", "@finally", "log_session_finish(logSession)",
                                "settings_release_actions_lock()")]
assert order == sorted(order)

tool = body(S, "- (void)runOneShotTweakNamed:")
order = [tool.index(x) for x in ("log_session_begin_if_none()", "work();", "log_session_finish(logSession)",
                                 "settings_post_actions_complete_async(")]
assert order == sorted(order)

# An open session is kept, checked under the same lock that opens the new file. The
# check looks at the file, since the path outlives a closed tail.
opened = body(L, "static unsigned log_session_open(BOOL onlyIfNone)")
assert opened.count("pthread_mutex_lock(&log_mutex)") == 1
assert opened.index("pthread_mutex_lock(&log_mutex)") < opened.index("if (onlyIfNone && log_file)") < opened.index("newFile = fdopen(")
assert "log_session_open(YES)" in body(L, "unsigned log_session_begin_if_none(void)")
assert "log_session_open(NO)" in body(L, "void log_session_begin(void)")
# A tool never finishes the session of a queue run that started meanwhile.
assert "session != 0 && session == log_session_number" in body(L, "void log_session_finish(unsigned session)")
assert S.count(" log_session_begin();") == 1      # the queue run still starts its own file
print("chain log tools ok")
