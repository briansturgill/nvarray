"""Recompute rank work, fallback sites, dense clip traversals and result bits."""

from collections import Counter
from hashlib import sha256
from pathlib import Path

import numpy as np

from combined_calls import fixtures, inputs
from path_contour_check import fingerprint, require
from path_coverage import document, sha

SOURCE = "18e02c3bde68f44204357d58c437091cf28196855ce63616a1dcdddea86ec218"
MARKERS = "abb34c93f1fe2c46e6f4fb4ac982128e0bbdc8d50a86e5348c2d06a502f0083d"


def markers(points):
    require(
        fingerprint([{k: v for k, v in p.items() if k != "selected"} for p in points])
        == MARKERS,
        "combined marker mismatch",
    )
    return {
        (p["source"], p["line"], bool(p.get("evaluated"))): str(i)
        for i, p in enumerate(points)
        if not p.get("column")
    }


def check_rank(case, gcc, check):
    _, rows, cols, pitch, step, _, special = case
    call = cols <= 128
    wide = call and rows >= 1024 and cols >= 64 and step == 2 and pitch >= 256
    blocked = call and not (gcc or wide)
    worked = wide or blocked
    blocks = int(worked) if special or not blocked else (cols + 15) // 16
    columns = (16 if blocked and special else cols) * worked
    complete = worked and not special
    check("reductions", 2584, complete, 1)
    check("platform", 6480, wide, call)
    check("platform", 6452, blocks, blocks + complete)
    check("platform", 6457, columns, columns + blocks)
    check("platform", 6459, blocks * (rows - 1), blocks * rows)
    check("platform", 6461, columns * (rows - 1), (columns + blocks) * (rows - 1))
    check("platform", 6468, special and worked, blocks)
    return "wide" if wide else "blocked" if blocked else "per column"


def check_clip(case, check):
    op, rows, cols, _, step, reverse, special = case
    size = rows * cols
    scalar = op == "scalar"
    dense = step == 1 and not reverse
    eligible = scalar or size >= 512 and cols <= 512
    row = eligible and dense and not scalar and special == "bound"
    scan = eligible and not dense
    stride = scan and size >= 64
    bounds = stride and abs(step) == 1
    source = bounds and special in ("clean", "nan")
    fast = source and special == "clean"

    def clip(line, count, evaluated=None):
        check("binary_math", line, count, evaluated)

    clip(6528, cols * row)
    clip(6529, row, cols * row)
    clip(6531, row, (cols - 1) * row)
    clip(6539, cols * row)
    clip(6540, 2 * row, cols * row)
    clip(6542, 2 * rows * row)
    clip(6561, scan and not stride, scan)
    clip(6567, stride and not bounds, stride)
    clip(6569, bounds and not source, bounds)
    clip(6578, source and step < 0, source)
    clip(6580, source and reverse, source)
    clip(6582, source and not fast, source)
    clip(6584, fast and scalar, fast)
    clip(6585, rows * (fast and scalar))
    clip(6586, size * (fast and scalar))
    clip(6591, rows * (fast and not scalar))
    clip(6592, size * (fast and not scalar))
    return "nan row" if row else "dense " + op if fast else "other " + op


def result_bits(row, case):
    a, sl, bounds, _, expected = inputs(case)
    if case[0] == "scalar" and case[-1] == "zero" and case[4:6] == (1, False):
        mask = a[sl] == 0.0
        require(len(row["ties"]) == int(mask.sum()) == len(row["numpy_ties"]), case)
        require(set(row["ties"] + row["numpy_ties"]) <= {0, 1}, case)
        expected[mask] = np.where(row["ties"], -0.0, 0.0)
    else:
        require("ties" not in row and "numpy_ties" not in row, case)
    require(row["result"] == sha256(expected.tobytes()).hexdigest(), case)


def combined_calls(folder, host, mode, prior_binary, binary, points):
    prior = document(folder / f"proofprior{mode}.json.gz")
    current = document(folder / f"proof{mode}.json.gz")
    require(
        prior["binary"] == prior_binary
        and current["binary"] == binary
        and binary != prior_binary,
        "rank and clip binary",
    )
    require(
        prior["script"]
        == current["script"]
        == sha(Path(__file__).with_name("combined_calls.py")),
        "rank and clip driver",
    )
    indices = markers(points) if points else {}
    subjects = []
    totals = Counter()
    for i, (case, original, actual) in enumerate(
        zip(fixtures(), prior["records"], current["records"], strict=True)
    ):
        require(case == tuple(original["case"]) == tuple(actual["case"]), case)
        for field in ("result", "ties", "numpy_ties"):
            require(original.get(field) == actual.get(field), (case, field))
        result_bits(actual, case)
        totals["sign differences from NumPy"] += actual.get("ties") != actual.get(
            "numpy_ties"
        )
        if mode == "release":
            require("markers" not in actual and "work" not in actual, case)
            continue
        hits = actual["markers"]

        def check(file, line, taken, evaluated=None):
            for decision, wanted in ((False, taken), (True, evaluated)):
                if wanted is None:
                    continue
                key = indices[f"nvarray/_{file}.pxi", line, decision]
                got = hits.get(key, 0)
                require(got == wanted, (case, line, decision, got, wanted))

        if case[0].startswith("arg"):
            path = check_rank(case, host in ("fluffy", "george2"), check)
        else:
            path = check_clip(case, check)
        totals[path] += 1
        subjects.append(dict(node=f"combined#{i}", status="passed", markers=hits))
    return totals, subjects


def workers(folder, binary, points):
    """Check every attempt, counting completed jobs separately from wake-ups."""
    import path_coverage as pc
    from path_packed import OPERATIONS
    from path_rounding_check import rounding_calls
    from path_site_proofs import build_constants

    subjects, counts = [], Counter()
    flags = build_constants(pc.ROOT, {p["source"] for p in points}, points, False)
    operations, slots = Counter(), Counter()
    for i in range(10):
        label = f"packed-{i}" if i else "packed"
        sleeping = []
        errors, _, calls, discarded = pc.packed_issues(
            document(folder / f"{label}.json.gz"),
            binary,
            points,
            flags,
            sleeping=sleeping,
            completed=operations,
        )
        require(not errors and not discarded, (label, errors, discarded))
        require(len(calls) + len(sleeping) == 44, "missing packed calls")
        slots.update(k for k in range(44) if k not in sleeping)
        counts["packed"] += len(calls)
        counts["sleeping"] += len(sleeping)
        for call in calls:
            call["node"] = call["node"].replace("packed.json", label + ".json")
        subjects.extend(calls)
    require(all(slots[k] >= 2 for k in range(44)), ("packed slots", slots))
    require(
        all(operations[k] >= 5 for k in range(len(OPERATIONS))),
        ("packed operations", operations),
    )
    for startup in (False, True):
        labels = (
            ["startup", "startup-extra"]
            if startup
            else [
                "rounding",
                "rounding-start",
                *(f"rounding-series-{i}" for i in range(16)),
            ]
        )
        completed = Counter()
        for label in labels:
            errors, calls = rounding_calls(
                folder,
                binary,
                points,
                contour=True,
                startup=startup,
                series=label + ".json.gz",
            )
            require(not errors, (label, errors))
            completed.update(call["node"].rsplit("/", 1)[1] for call in calls)
            subjects.extend(calls)
        require(
            set(completed) == {"nearest", "up", "down", "zero"}, (startup, completed)
        )
        if startup:
            require(sum(completed.values()) >= 33, ("startup jobs", completed))
        counts["startup" if startup else "rounding"] = sum(completed.values())
    return subjects, counts
