"""Read the known RemoteCall offset blocks out of offsets_24a94425.h.

Each KRWDuoRemoteCallTarget* block starts from a static base table and may
override fields with `offsets.<field> = <value>;`. This module resolves a
target to its final field values, so the finder's references always match
what Cyanide actually ships.
"""

import os
import re

HEADER = os.path.join(os.path.dirname(__file__), "..", "..", "..",
                      "Cyanide", "terminus", "sources", "krw",
                      "offsets_24a94425.h")

# The machines and builds each target is admitted for (from
# KRWDuoRemoteCallCurrentTarget).
TARGET_DEVICES = {
    "24A94425": [("iPhone19,4", "24A94425"), ("iPhone19,4", "24A94232")],
    "24A446": [("iPhone19,2", "24A446")],
    "24A446H18": [("iPhone18,1", "24A446"), ("iPhone18,2", "24A446"),
                  ("iPhone18,3", "24A446")],
    "24A446H18_5": [("iPhone18,5", "24A446")],
    "24A446H18Phone16": [("iPhone16,1", "24A446"), ("iPhone16,2", "24A446")],
    "24B156A13": [("iPhone12,3", "24B156")],
    "24B156H18": [("iPhone18,1", "24B156"), ("iPhone18,2", "24B156")],
    "24B156H18_3": [("iPhone18,3", "24B156")],
    "24B156H18Air": [("iPhone18,4", "24B156")],
    "24A446H18Air": [("iPhone18,4", "24A446")],
    "24A446H17Phone17_5": [("iPhone17,5", "24A446")],
    "24A446H17Phone17_1": [("iPhone17,1", "24A446"), ("iPhone17,2", "24A446"),
                           ("iPhone17,3", "24A446")],
    "24B91034": [("iPhone19,4", "24B91034")],
    "24A446ProMax": [("iPhone19,3", "24A446")],
    "24A446H18Phone14": [("iPhone14,2", "24A446"), ("iPhone14,3", "24A446")],
    "24A446H18Phone14_7": [("iPhone14,7", "24A446"), ("iPhone14,8", "24A446")],
    "24A446H18Phone14_6": [("iPhone14,6", "24A446")],
    "24A446H13Phone13_3": [("iPhone13,2", "24A446"), ("iPhone13,3", "24A446")],
    "24A446Phone15": [("iPhone15,4", "24A446")],
    "24A446Phone14Pro": [("iPhone15,2", "24A446"), ("iPhone15,3", "24A446")],
}

_NUM = r"(?:UINT64_C\()?(0x[0-9a-fA-F]+|\d+)(?:ULL|\))?"


def _strip_comments(text):
    text = re.sub(r"/\*.*?\*/", "", text, flags=re.S)
    return re.sub(r"//[^\n]*", "", text)


def _tables(text):
    tables = {}
    for m in re.finditer(
            r"static const KRWDuoRemoteCallOffsets\s+kKRWDuoRemoteCallOffsets(\w+)"
            r"\s*=\s*\{(.*?)\};", text, re.S):
        fields = {}
        for f in re.finditer(r"\.(\w+)\s*=\s*" + _NUM, m.group(2)):
            fields[f.group(1)] = int(f.group(2), 0)
        tables[m.group(1)] = fields
    return tables


def _field_names(text):
    m = re.search(r"typedef struct \{(.*?)\} KRWDuoRemoteCallOffsets;", text, re.S)
    return re.findall(r"uint(?:32|64)_t\s+(\w+);", m.group(1))


def load(header=HEADER):
    """Return (field_names, {target: {field: value}})."""
    text = _strip_comments(open(header).read())
    names = _field_names(text)
    tables = _tables(text)
    targets = {}
    for m in re.finditer(r"if \(target == KRWDuoRemoteCallTarget(\w+)\) \{(.*?)"
                         r"return &", text, re.S):
        name, body = m.group(1), m.group(2)
        base = re.search(r"offsets = kKRWDuoRemoteCallOffsets(\w+);", body)
        direct = re.search(r"kKRWDuoRemoteCallOffsets(\w+)", body)
        src = base.group(1) if base else (direct.group(1) if direct else None)
        values = {n: 0 for n in names}
        values.update(tables.get(src, {}))
        for o in re.finditer(r"offsets\.(\w+)\s*=\s*" + _NUM + r"\s*;", body):
            values[o.group(1)] = int(o.group(2), 0)
        targets[name] = values
    return names, targets


def target_for(machine, build):
    for target, devices in TARGET_DEVICES.items():
        if (machine, build) in devices:
            return target
    return None
