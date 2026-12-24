"""Validate the public small-allocation fault controls and actual fallbacks."""

from hashlib import sha256
from itertools import product
from pathlib import Path

import numpy as np

from frontier_check import INDEX, branch, split, digest
from path_contour_check import Trace, PLATFORM, require
from path_probe_checks import ARRAY


def expected():
    for n in (3, 7):
        yield f"small-{n}", 32 + 8 * n, {199: 1, 483: 1}, 8 * n
    yield "bytes", 40, {292: 1}, 0
    yield "bytearray", 112, {308: 1}, 0
    yield "buffer", 80, {555: 1}, 0
    yield "uninitialized", 80, {545: 1}, 0
    for op, size in (("add", 80), ("less", 38)):
        yield f"column-{op}", size, {199: 1, 3676: 1}, 0
    for n, cols in product((33, 41, 129), (1, 3)):
        yield f"scatter-{n}-{cols}", 8 * n, None, 0


def check(data, points, host, mode, binary):
    tool = Path(__file__).with_name("buffer_faults.py")
    require(
        data["host"] == host
        and data["mode"] == mode
        and data["binary"] == binary
        and data["source"] == digest(tool)
        and data["control"] == digest(tool.with_suffix(".c"))
        and len(bytes.fromhex(data["helper"])) == 32,
        "wrong fault fixture",
    )
    trace = Trace(points, host, mode)
    calls = []
    it = iter(data["records"])

    def record(name, size, denied, error):
        r = next(it, None)
        require(
            r
            and r["case"] == name
            and r["deny_bytes"] == size
            and r["denied"] is denied
            and r["error"] == error,
            f"{name} wrong fault or exception",
        )
        if trace.traced:
            trace.begin(r)
            calls.append(
                dict(node="fault/" + name, status="passed", markers=r["markers"])
            )
        else:
            require("work" not in r and "markers" not in r, "traced release")
        return r

    for name, size, locations, alloc in expected():
        uninitialized = name == "uninitialized"
        record(
            name,
            size,
            not uninitialized,
            (
                ["BufferError", "array has no storage"]
                if uninitialized
                else ["MemoryError", ""]
            ),
        )
        if not trace.traced:
            continue
        if locations is None:
            trace.check(INDEX, {1403: (1, 0), 1404: (0, 1), 1407: (1, 0)})
        else:
            trace.check(ARRAY, {n: (x, 0) for n, x in locations.items()})
        trace.finish(bool(alloc), alloc)

    x64 = host in ("bill", "george2") and mode != "common"
    arm = host in ("theburrow", "fluffy", "fred") and mode != "common"
    for n, reverse in product((4096, 4097, 4145, 8192), (False, True)):
        count = (n + 16) // 17
        heap = x64 and n > 4096
        row = record(f"packed-{n}-{reverse}", 2 * ((n + 15) // 16), heap, None)
        values = np.arange(n, dtype=np.int64)
        if reverse:
            values = values[::-1]
        require(
            row["digest"] == sha256(values[::17].tobytes()).hexdigest(),
            "incorrect packed selection",
        )
        if not trace.traced:
            continue
        neon = arm and not reverse
        scalar = not (neon or (x64 and not heap))
        trace.check(
            INDEX,
            {
                912: branch(x64),
                918: branch(True, int(x64)),
                920: branch(not heap, int(x64)),
                780: branch(heap, int(x64)),
                781: branch(True, int(heap)),
                783: branch(False, int(heap)),
                786: branch(True, int(heap)),
                796: branch(True, int(x64 and not heap)),
                922: branch(neon, int(not x64 or heap)),
                938: (n * int(scalar),),
                991: (n * int(scalar),),
                992: split(count, n) if scalar else (0, 0),
                995: branch(not reverse, count if scalar else 0),
            },
        )
        trace.check(
            PLATFORM,
            {
                10964: branch(True, int(heap)),
                10970: branch(True, int(heap)),
                10991: (n // 16, 1) if x64 and not heap else (0, 0),
                11030: (n // 16, 1) if x64 and not heap else (0, 0),
                11033: (count, n // 16) if x64 and not heap else (0, 0),
            },
        )
        snapshot = int(neon and n > 4096)
        trace.finish(1 + snapshot, count * 8 + n * snapshot)
    require(
        next(it, None) is None and len(data["records"]) == 22, "fault fixture count"
    )
    return calls
