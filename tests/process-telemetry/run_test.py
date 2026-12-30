#!/usr/bin/env python3
"""Parser regression test for Cyanide's userspace Process Viewer.

The fixture is built from Apple's public kcdata layout. It is not derived from
any third-party parser source.
"""

import pathlib
import plistlib
import struct
import subprocess
import sys
import tempfile
import uuid


HERE = pathlib.Path(__file__).resolve().parent
ROOT = HERE.parents[1]
TELEMETRY = ROOT / "Cyanide" / "utils" / "ProcessTelemetry.m"
HEADER_DIR = ROOT / "Cyanide" / "utils"
HARNESS = HERE / "test_parser.m"


def pad16(data: bytes) -> bytes:
    return data + b"\0" * ((-len(data)) % 16)


def chunk(item_type: int, payload: bytes, flags: int = 0) -> bytes:
    padding = (-len(payload)) % 16
    return struct.pack("<IIQ", item_type, len(payload) + padding, flags) + payload + b"\0" * padding


def struct_chunk(item_type: int, payload: bytes) -> bytes:
    padding = (-len(payload)) % 16
    return chunk(item_type, payload, padding)


def make_task(unique_pid: int, pid: int, name: str, uid: int, gid: int,
              parent: int | None, footprint: int, thread_bytes: bytes,
              io_stats: bytes | None = None, executable_uuid: bytes | None = None) -> bytes:
    fields = struct.pack(
        "<7Q7Ii32sIII",
        unique_pid, 0, 1000, 2000, 1700000000, footprint, footprint * 2,
        2, 10, 20, 30, 1, 0, 5, pid, name.encode(), uid, gid,
        parent if parent is not None else 0,
    )
    if parent is None:
        fields = fields[:128]
    out = [chunk(0x13, struct.pack("<I", 0x903), unique_pid)]
    out.append(struct_chunk(0x905, fields))
    if executable_uuid is not None:
        array = struct.pack("<Q", 0x100000000) + executable_uuid
        # ARRAY_PAD8: 8 trailing bytes round the 24-byte element to 16 bytes.
        out.append(struct.pack("<IIQ", 0x28, 32, (0x31 << 32) | 1) + array + b"\0" * 8)
    if io_stats is not None:
        out.append(struct_chunk(0x901, io_stats))
    out.append(thread_bytes)
    out.append(chunk(0x14, b"", unique_pid))
    return b"".join(out)


def make_thread(thread_id: int, name: str, extra_cpu: int = 0) -> bytes:
    snapshot = struct.pack(
        "<11QIIhhBBBBQ",
        thread_id, 0x1234, 0, 77, 0, 0, 300 + extra_cpu, 400, 0, 0, 0,
        4, 0, 31, 47, 5, 3, 0, 1, 0,
    )
    return (
        chunk(0x13, struct.pack("<I", 0x904), thread_id)
        + struct_chunk(0x906, snapshot)
        + chunk(0x909, name.encode())
        + chunk(0x14, b"", thread_id)
    )


def build_fixture(ticks: int = 5000, extra_cpu: int = 0) -> bytes:
    task_uuid = uuid.UUID("00112233-4455-6677-8899-aabbccddeeff")
    plist = {
        "Path": "/Applications/Demo.app/Demo",
        "Images": {
            "Demo": {"UUID_String": str(task_uuid).upper()},
        },
    }
    binary = plistlib.dumps(plist, fmt=plistlib.FMT_BINARY)

    io_values = [100 + i for i in range(20)]
    io_payload = b"".join(struct.pack("<Q", value) for value in io_values)
    threads = make_thread(0x200000001, "worker", extra_cpu)
    tasks = [
        make_task(
            0x100000001, 123, "DemoApp", 501, 501, 1, 0x123456,
            threads, io_payload, task_uuid.bytes,
        ),
        make_task(
            0x100000002, 200, "daemon", 0, 0, None, 0x1000,
            b"",
        ),
    ]

    chunks = chunk(0x33, struct.pack("<Q", ticks)) + b"".join(tasks) + struct.pack("<IIQ", 0xF19158ED, 0, 0)
    stackshot = struct.pack("<IIQ", 0x59A25807, len(chunks), 0) + chunks
    return (
        b"CNTRACETEST" + b"\0" * 52
        + struct.pack("<Q", len(binary)) + binary
        + b"FILLER" * 16
        + stackshot
        + b"TRAILING" * 4
    )


def main() -> int:
    # Terminus reads kernel memory through the cache behind these two calls.
    for flavor in ("HOST_CPU_LOAD_INFO,", "HOST_EXTMOD_INFO64"):
        assert flavor not in TELEMETRY.read_text(), f"{flavor} can panic while Terminus is open"
    with tempfile.TemporaryDirectory() as tmp:
        tmpdir = pathlib.Path(tmp)
        fixture = tmpdir / "fixture.atrc"
        fixture.write_bytes(build_fixture())
        later = tmpdir / "later.atrc"
        later.write_bytes(build_fixture(6000, 1500))
        executable = tmpdir / "test_parser"
        command = [
            "xcrun", "clang", "-fobjc-arc", "-fblocks", "-Wno-deprecated-declarations",
            "-framework", "Foundation",
            "-I", str(HEADER_DIR),
            str(TELEMETRY), str(HARNESS),
            "-o", str(executable),
        ]
        subprocess.run(command, check=True)
        result = subprocess.run([str(executable), str(fixture), str(later)], text=True,
                                capture_output=True)
        sys.stdout.write(result.stdout)
        sys.stderr.write(result.stderr)
        return result.returncode


if __name__ == "__main__":
    raise SystemExit(main())
