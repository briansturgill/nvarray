"""Verify both settings, actual repeat counts and full-pattern fallbacks."""

from pathlib import Path
import numpy as np

from frontier_check import branch, split
from math_calls import fixtures, digest
from path_contour_check import NONE, PLATFORM, Trace, require


def candidate(values):
    for period in range(1, 65):
        if np.array_equal(values[:2], values[period : period + 2]):
            if np.array_equal(values[-2:], values[-period - 2 : -period]):
                return period
            break
    return 0


def power_period(t, left, right, enabled):
    size = len(left)
    active = enabled and size >= 512
    lp = candidate(left) if active else 0
    rp = candidate(right) if lp else 0
    period, increments = lp, 0
    while rp and period <= size // 2 and period % rp:
        increments += 1
        period += lp
    whole = bool(
        rp
        and period <= size // 2
        and np.array_equal(left[lp:], left[:-lp])
        and np.array_equal(right[rp:], right[:-rp])
    )
    bases = powers = 0
    base_bad = exponent_bad = False
    if whole:
        for x in left[:lp]:
            bases += 1
            if not 2.0**-8 <= x <= 2.0**8:
                base_bad = True
                break
        if not base_bad:
            for y in right[:rp]:
                powers += 1
                if y and not 2.0**-256 <= abs(y) <= 8.0:
                    exponent_bad = True
                    break
    success = whole and not base_bad and not exponent_bad
    t.check(
        PLATFORM,
        {
            4612: branch(not lp) if active else NONE,
            4614: branch(not rp) if lp else NONE,
            4616: (increments, int(bool(rp))),
            4617: branch(not whole) if rp else NONE,
            4625: (0, int(whole)),
            4635: (bases, int(whole and not base_bad)),
            4638: split(int(base_bad), bases),
            4640: (powers, int(success)),
            4644: split(int(exponent_bad), powers),
            4785: branch(success) if enabled else NONE,
            4603: ((size - 1) // period, 1) if success else NONE,
        },
    )
    if t.host == "george2":
        t.check(PLATFORM, {4647: (period, 1) if success else NONE})
    else:
        t.check(PLATFORM, {4651: (rp, 1) if success else NONE})
        if success:
            # The inexact flag on entry decides whether to copy x**1.
            # Either route must fill exactly one joint period.
            def visits(line):
                probe, body = t.indices[PLATFORM, line, 0]
                return t.markers.get(body, 0)

            copies = visits(4654)
            require(copies in (0, int(np.count_nonzero(right[:rp] == 1.0))), t.name)
            t.check(
                PLATFORM,
                {
                    4654: split(copies, rp),
                    4655: (copies * (period // rp), copies),
                    4657: ((rp - copies) * (period // rp), rp - copies),
                },
            )


def check(data, points, host, mode, binary, release):
    require(
        data["mode"] == mode
        and data["binary"] == binary
        and data["driver"] == digest(Path(__file__).with_name("math_calls.py")),
        "math driver or binary mismatch",
    )
    trace = Trace(points, host, mode)
    rows = data["records"]
    require(len(rows) == 636, "incomplete math grid")
    calls = []
    index = 0
    for name, op, values, step, reuse in fixtures():
        expected = getattr(np, op)(*(v[::step] for v in values))
        for vector in (False, True):
            row = rows[index]
            require(row["case"] == name and row["vector"] is vector, "math grid order")
            got = np.frombuffer(bytes.fromhex(row["values"]), dtype=np.float64)
            require(
                got.shape == expected.shape
                and np.array_equal(np.signbit(got), np.signbit(expected))
                and np.array_equal(np.isfinite(got), np.isfinite(expected)),
                name,
            )
            if not vector:
                scalar = got
            np.testing.assert_array_max_ulp(
                got, scalar if vector else expected, maxulp=4
            )
            if trace.traced:
                reference = release[index - int(vector and mode == "common")]
                require(
                    reference["values"] == row["values"], f"release mismatch {name}"
                )
                trace.begin(row)
                require(
                    len(trace.observed) == 34
                    and all(type(v) is int and v >= 0 for v in trace.observed),
                    name,
                )
                if op == "power":
                    if host in ("george2", "theburrow") and mode == "native":
                        power_period(trace, *values, vector)
                    trace.finish(0 if reuse else 1, 0 if reuse else got.nbytes)
                if (
                    host == "fluffy"
                    and mode == "native"
                    and vector
                    and op in ("sin", "tan", "exp")
                    and step == 1
                    and got.size == 2049
                ):
                    # The period is five. Two vector pairs of periods give
                    # a 20-element block, leaving one scalar element.
                    trace.check(PLATFORM, {4517: (5, 0), 4522: (4, 1), 4603: (102, 1)})
                    trace.finish(0 if reuse else 1, 0 if reuse else got.nbytes)
                calls.append(
                    dict(
                        node=f"math:{name}-{vector}",
                        status="passed",
                        markers=row["markers"],
                    )
                )
            else:
                require(
                    "markers" not in row and "work" not in row, "instrumented release"
                )
            index += 1
    require(index == len(rows), "surplus math calls")
    return calls
