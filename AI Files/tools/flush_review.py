"""Check the two floating point modes, including exact ARM and x86 prefix and tail lengths."""

import argparse
from collections import Counter
from functools import cache
from pathlib import Path
import re

import flush_calls as driver
from matrix_review import BASE as PRIOR, ARM
from path_contour_check import fingerprint, require
import path_coverage as pc
import probe_review

BASE = PRIOR.parent / "flush-1224"
PINS = {
    "contour": (
        "b4abb2566f5ed0d1cab855a21685a9ff276b2ae184f909043399d9448684977b",
        "1a1bb825c026c315cc7bfbe08980a3f12375410960a2e7d76489e453751d9543",
    ),
    "combined": (
        "57d5a28b0c299dbb712885fe2226c6c4bca941e21baedd573a269a2bed46c142",
        "340b78c7e1ec64012526f1a2177ff6f32ead7c871012c1005cbb2301dd247dd0",
    ),
}


@cache
def references():
    rows = []
    for case in driver.cases():
        result, store = driver.reference(case)
        for flush in (0, 1):
            rows.append(
                dict(case=list(case), flush=flush, result=result, storage=store)
            )
    require(
        len(rows) == 1834
        and fingerprint(rows)
        == "62b6e1f291ae86c649b9e60e74103af3ea82552a87ad43be5c62cfe053c4daa3",
        "changed references",
    )
    return rows


def logical(size, arg, flush):
    """Two fast paths and an eight-lane retry if the first pair may signal."""
    blocks, tail = divmod(size, 8)
    counts = Counter()

    def loop(line, number):
        counts[line, True] = number + 1
        counts[line, False] = number
        if line != 6946:
            counts[line + 2, True] = number * 5
            counts[line + 2, False] = number * 4

    counts[383, False] = tail
    counts[6902, True] = 1
    if size >= 16 and not flush:
        counts[6902, False] = 1
        loop(6904, blocks)
    elif arg == "same":
        counts[6929, True] = counts[6929, False] = 1
        loop(6930, blocks)
    else:
        counts[6929, True] = 1
        # OR of the low-lane magnitudes in the first eight elements exceeds
        # infinity. The trial does no stores and the checked loop starts at 0.
        counts[6946, True] = 1
        if blocks:
            counts[6946, False] = counts[6957, True] = counts[6957, False] = 1
            counts[6949, True] = 5
            counts[6949, False] = 4
        loop(6964, blocks)
    return +counts


def extreme(op, rows, columns):
    counts = Counter()
    if columns < 16:
        return counts
    groups, tail = divmod(columns, 16)
    for line, n, starts in (
        (5259, groups, 1),
        (5261, groups * 4, groups),
        (5264, groups * (rows - 1), groups),
        (5266, 4 * groups * (rows - 1), groups * (rows - 1)),
        (5275, groups * 4, groups),
        (5279, tail, 1),
        (5281, tail * (rows - 1), tail),
    ):
        counts[line, False] = n
        counts[line, True] = n + starts
    counts[5283, True] = tail * (rows - 1)
    for j in range(columns - tail, columns):
        value = j % 8
        for i in range(1, rows):
            current = (i * columns + j) % 8
            if current < value if op == "amin" else current > value:
                counts[5283, False] += 1
                value = current
    return +counts


def validate(case, flush, hits, host, mode):
    op, m, n, arg = case
    if op == "logical_and" and mode == "native" and host in ARM:
        expected = logical(m, arg, flush)
        label = "logical"
    elif (
        op in ("amin", "amax")
        and arg == "int0"
        and mode == "native"
        and host not in ARM
    ):
        expected = extreme(op, m, n)
        label = "integer"
    else:
        return None
    require(
        hits == expected,
        (host, mode, case, flush, "wrong prefix or tail", hits, expected),
    )
    return label


def check(payload, binary, host, mode, current, indices):
    require(
        payload["binary"] == binary
        and payload["driver"] == pc.sha(Path(driver.__file__))
        and payload["control"] == pc.sha(Path(__file__).with_name("frontier_control.c"))
        and re.fullmatch("[a-f0-9]{64}", payload["helper"]),
        "wrong control",
    )
    calls = []
    checks = Counter()
    lines = {}
    if indices:
        for i, p in indices.items():
            line = p["line"]
            if p["source"] == "nvarray/_platform.pxi":
                if not current and line >= 6900:
                    line += 2
                if not (5259 <= line <= 5283 or 6902 <= line <= 6966):
                    continue
            elif p["source"] != "nvarray/_binary_math.pxi" or line != 383:
                continue
            lines[i] = line, bool(p.get("evaluated"))
    for row, ref in zip(payload["records"], references(), strict=True):
        require(
            {k: v for k, v in row.items() if k not in ("markers", "work")} == ref
            and type(row["flush"]) is int,
            "changed flush results",
        )
        checks["calls"] += 1
        if mode == "release":
            require(row == ref, "unexpected diagnostics")
            continue
        raw = probe_review.visits(row, indices)
        hits = {lines[k]: v for k, v in raw.items() if k in lines}
        key = validate(row["case"], row["flush"], hits, host, mode)
        if key:
            checks[key] += 1
        calls.append(
            dict(
                node="flush/"
                + str(row["flush"])
                + "/"
                + "/".join(map(str, row["case"])),
                status="passed",
                markers=raw,
            )
        )
    return calls, checks


def review(current, write=False):
    return probe_review.review(current, write, PRIOR, BASE, PINS, "flushcalls", check)


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--strict", action="store_true")
    parser.add_argument("--write", action="store_true")
    args = parser.parse_args()
    reports = [review(flag, args.write) for flag in (False, True)]
    if args.strict and any(s["open_sites"] for s in reports):
        raise SystemExit(1)
