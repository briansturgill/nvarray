"""Derive exact guard directions for constant-storage boundary calls."""

from pathlib import Path
from struct import pack

from frontier_check import INDEX
from limit_calls import digest
from path_contour_check import Trace, PLATFORM, require

ARRAY = "nvarray/_array.pxi"


def required():
    for kind, code in (("float", "d"), ("int", "q")):
        seed = pack("<" + code, 3)
        for rank in (1, 2, 3):
            suffix = f"{kind}-{rank}"
            yield (
                "buffer-" + suffix,
                "BufferError",
                "array is too large to export",
                seed,
                ARRAY,
                {549: (1, 0)},
                0,
            )
            for order in ("C", "F", "A"):
                guard = 2296 if order == "F" and rank == 2 else 2363
                yield (
                    f"bytes-{suffix}-{order}",
                    "OverflowError",
                    "array is too large",
                    seed,
                    ARRAY,
                    {guard: (1, 0)},
                    0,
                )
        for step in (2**60, -(2**60 + 1)):
            yield (
                f"stride-{kind}-{step}",
                "BufferError",
                "array stride is too large to export",
                seed,
                ARRAY,
                {549: (0, 1), 558: (1, 0)},
                0,
            )
        yield ("scatter-" + kind, "MemoryError", "", seed, INDEX, {1404: (1, 0)}, 0)
    seed = pack("<3q", 1, 2, 3)
    for suffix in ("empty", "negative", "rank", "product"):
        if suffix == "negative":
            message, counts = "negative dimensions are not allowed", {13708: (1, 0)}
        elif suffix == "product":
            message, counts = "array is too large", {13722: (1, 1)}
        else:
            message, counts = "arrays must have one to four dimensions", {13713: (1, 0)}
        error = "OverflowError" if suffix == "product" else "ValueError"
        yield ("shape-" + suffix, error, message, seed, PLATFORM, counts, 0)
    for rank in (3, 4):
        yield (
            f"inner-{rank}",
            "ValueError",
            "arrays support at most four dimensions",
            pack("<d", 1),
            "nvarray/_predicates.pxi",
            {1472: (1, 0)},
            0,
        )
    for cols in (1, 4, 8):
        yield (
            f"column-{cols}",
            "IndexError",
            "array index out of range",
            pack("<d", 1) * (3 * cols),
            INDEX,
            {592: (1, 2), 593: (0, 1)},
            24,
        )
    yield (
        "general-index",
        "IndexError",
        "array index out of range",
        pack("<d", 1) * 20,
        INDEX,
        {262: (1, 3)},
        128,
    )
    yield (
        "assign",
        "ValueError",
        "assignment value cannot be broadcast to indexed shape",
        seed,
        INDEX,
        {1543: (1, 0)},
        8,
    )


def check(data, points, host, mode, binary):
    require(
        data["mode"] == mode
        and data["binary"] == binary
        and data["driver"] == digest(Path(__file__).with_name("limit_calls.py")),
        "wrong boundary error build or driver",
    )
    trace = Trace(points, host, mode)
    subjects = []
    require(len(data["records"]) == 41, "missing size limit control")
    for row, fixture in zip(data["records"], required(), strict=True):
        case, error, message, seed, src, counts, size = fixture
        require(
            row["case"] == case
            and row["error"] == error
            and row["message"] == message
            and row["seed"] == seed.hex(),
            f"wrong error or changed storage in {case}",
        )
        if not trace.traced:
            require("markers" not in row and "work" not in row, "instrumented release")
            continue
        trace.begin(row)
        trace.check(src, counts)
        trace.finish(int(size != 0), size)
        subjects.append(
            dict(node="limit:" + case, status="passed", markers=row["markers"])
        )
    return subjects
