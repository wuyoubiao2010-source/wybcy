#!/usr/bin/env python3
"""Simplified Chinese language pack: complete copy, intact formats, no leftovers.

Beyond the shared contract (scripts/tests/localization), this pack covers every
English string the app shows. The source scan at the end looks at literals in
places that always end up on screen, so a new English string without a
translation fails here instead of showing up in English on a phone.
"""
import plistlib
import re
import xml.etree.ElementTree as ET
from pathlib import Path

ROOT = Path(__file__).resolve().parents[2]
BASE = ROOT / "Cyanide"
PACK = BASE / "Localization-zh-Hans.plist"

SPEC = re.compile(r"%(?:([0-9]+)\$)?[-+#0]*[0-9]*(?:\.(?:[0-9]+|\*))?(?:hh|h|ll|l|z|t|j)?([@dDuUxXoOfeEgGcCsSpaA%])")
CHINESE = re.compile(r"[\u3400-\u9fff]")

# Names and technical terms that stay as they are in Chinese.
UNTRANSLATED = {
    "Cylinder", "120 Hz ProMotion", "@_kolbicz", "App Store Apps", "Apple Pencil", "Apps", "Axon Lite",
    "Dynamic Stage Lite", "EDR", "FastLockX Lite", "Game Center", "GitHub", "Gravity Lite",
    "IPsec VPN", "Lara", "Liquid Glass", "LiveWP", "MobileGestalt", "NSBar", "NiceBar Lite",
    "Powercuff", "QuickLoader", "RemoteCall API", "RepoTweaks", "SBCustomizer", "SnowBoard Lite",
    "StatBar", "The remote_objc API", "Twitter", "iPadOS",
}
# Literals the scan finds that are not copy: names, identifiers, sample values,
# code, licence text, and status-bar text the user picks a language for.
NOT_COPY = {
    "Cyanide", "Cyanide %@", "Terminus", "Menlo", "San Francisco", "New York", "iPhone", "iPad",
    "HH:mm", "English", "Lunar --", "CPU", "CrashReporter", "Library/Caches", "PID %d", "tmp",
    "https://example.com/packages.json",
    # Its last argument is optional text; two patterns cover both forms.
    "%@ folder%@ could not be read%@.",
}


def formats(text):
    """The printf arguments in argument order, so %2$@ … %1$@ compares equal."""
    found, position = {}, 0
    for match in SPEC.finditer(text):
        if match.group(2) == "%":
            continue
        if match.group(1):
            index = int(match.group(1))
        else:
            position += 1
            index = position
        found[index] = match.group(0).replace(f"{match.group(1)}$", "")
    return [found[index] for index in sorted(found)]


TOKEN = re.compile(r'//[^\n]*|/\*.*?\*/|@?"(?:\\.|[^"\\\n])*"|\'(?:\\.|[^\'\\\n])*\'|\s+|\w+|.', re.S)
ESCAPES = {"n": "\n", "t": "\t", "r": "\r", "0": "\0"}


def unescape(body):
    def one(match):
        code = match.group(1)
        if code[0] in "uU":
            return chr(int(code[1:], 16))
        return ESCAPES.get(code, code)
    return re.sub(r"\\(u[0-9a-fA-F]{4}|U[0-9a-fA-F]{8}|.)", one, body, flags=re.S)


# What stands right before a literal that is shown to the user.
SHOWN = re.compile(
    r"(?:CyanideLocalized\(|CYSectionHeaderView\("
    r"|(?:actionWithTitle|alertControllerWithTitle|menuWithTitle|initWithTitle|setTitle|message|setPrompt):"
    r"|\.(?:title|prompt|placeholder|text)="
    r'|@"(?:title|subtitle|footer)":'
    r"|return CyanideLocalized\()$")
# The reasons for unsupported tweaks are constants, shown by other files.
REASON = re.compile(r"staticNSString\*constk\w+=$")
COMPOSED = re.compile(r"\[NSStringstringWithFormat:$")


def shown_literals(path):
    text = path.read_text(encoding="utf-8").replace("\r\n", "\n")
    tokens, line = [], 1
    for match in TOKEN.finditer(text):
        token = match.group(0)
        if not token.isspace() and not token.startswith(("//", "/*")):
            tokens.append((token, line))
        line += token.count("\n")
    index = 0
    while index < len(tokens):
        if not re.match(r'@"', tokens[index][0]):
            index += 1
            continue
        start, value = index, ""
        while index < len(tokens) and re.match(r'@?"', tokens[index][0]):
            value += unescape(tokens[index][0].lstrip("@")[1:-1])
            index += 1
        before = "".join(token for token, _ in tokens[max(0, start - 8):start])
        composed = bool(COMPOSED.search(before))
        if composed:
            before = COMPOSED.sub("", before)
        # A macro in the middle of a literal can't be resolved here.
        neighbour = tokens[index][0] if index < len(tokens) else ""
        shown = SHOWN.search(before) or path.name == "ios27_availability.m" and REASON.search(before)
        if shown and neighbour not in ("SUPERVISION_ORGANIZATION_NAME", "@"):
            yield value, composed, tokens[start][1]


def example(text):
    """A composed string as it could look at run time."""
    def argument(match):
        kind = match.group(2)
        if kind == "%":
            return "%"
        if kind in "@s":
            plural = re.match(r"[A-Za-z]", text[match.start() - 1:match.start()] or " ")
            return "s" if plural else "Xy"
        return "7"
    return SPEC.sub(argument, text)


def main():
    pack = plistlib.loads(PACK.read_bytes())
    german = plistlib.loads((BASE / "Localization-de.plist").read_bytes())
    assert set(pack) == {"strings", "patterns"}
    strings, patterns = pack["strings"], pack["patterns"]

    assert not set(german["strings"]) - set(strings), "keys of the shared pack are missing"
    keys = [node.text for node in ET.fromstring(PACK.read_bytes()).findall("./dict/dict/key")]
    assert len(keys) == len(set(keys)) == len(strings), "duplicate key"

    for key, value in strings.items():
        assert value.strip(), f"empty: {key!r}"
        assert formats(key) == formats(value), f"format differs: {key!r} -> {value!r}"
        assert CHINESE.search(value) or not re.search(r"[A-Za-z]{3}", value) \
            or key in UNTRANSLATED or not re.search(r"[A-Za-z]{3}", SPEC.sub("", key)) \
            or value == "%@（%@ plist%@）" or value == "CPU：—", f"still English: {key!r} -> {value!r}"
        assert "您" not in value, f"use 你: {key!r}"

    compiled = []
    for item in patterns:
        regex = re.compile(item["pattern"])
        assert item["pattern"].startswith(("^", "(?s)^")) and item["pattern"].endswith("$"), item["pattern"]
        used = {int(number) for number in re.findall(r"\$([0-9]+)", item["template"])}
        assert used == set(range(1, regex.groups + 1)), f"captures differ: {item['pattern']!r}"
        compiled.append(regex)
    assert len({item["pattern"] for item in patterns}) == len(patterns), "duplicate pattern"

    # A label can be translated twice (once by its screen, once by the UIKit
    # hook): Chinese text must never match a key or a pattern itself.
    for value in strings.values():
        assert strings.get(value, value) == value, f"translated twice: {value!r}"
        assert value in strings or not any(regex.search(value) for regex in compiled), f"matches a pattern: {value!r}"

    checked, missing = 0, []
    for path in sorted(BASE.rglob("*.m")):
        for literal, composed, line in shown_literals(path):
            if CHINESE.search(literal) or literal in NOT_COPY or literal in strings:
                checked += literal in strings
                continue
            if not re.search(r"[A-Za-z]{2}", SPEC.sub("", literal)) or "\n    " in literal:
                continue
            text = example(literal) if composed else literal
            checked += 1
            if not any(regex.search(text) for regex in compiled):
                missing.append(f"{path.relative_to(ROOT).as_posix()}:{line}: {literal[:90]!r}")
    assert checked > 1000, f"the source scan only found {checked} strings"
    assert not missing, "not translated:\n" + "\n".join(missing)
    print(f"PASS: Chinese localization, {len(strings)} strings, {len(patterns)} patterns, "
          f"{checked} literals on screen covered")


if __name__ == "__main__":
    main()
