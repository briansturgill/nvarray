"""Verify the floating-point mode, scalar references and screened vector prefixes."""

from pathlib import Path
import numpy as np

from environment_calls import fixtures, digest
from frontier_check import branch, split
from path_contour_check import Trace, require, PLATFORM, NONE


def screened(t, raw, op, location):
    # Flushing subnormal values disables the vector screening of these
    # loops. All fixtures use normals, zeros or infinity. The value tests
    # below determine whether the scalar screen will admit the vector loop.
    n = len(raw)
    bad = location != "regular"
    first = {"first": 0, "middle": n // 2}.get(location, n - 1)
    count = first + 1 if bad else n
    zero = location == "zero"
    infinite = location == "infinity"
    finite = count - int(zero or infinite)
    rejected = int(location in ("first", "middle", "last"))
    t.check(
        PLATFORM,
        {
            3793: (count, int(not bad)),
            3797: split(int(zero), count),
            3809: split(int(infinite), count - int(zero)),
        },
    )
    groups = [
        ("log", "log10", "log2"),
        ("log1p",),
        ("exp", "expm1"),
        ("arcsin",),
        ("arcsinh", "sinh"),
        ("arctan",),
    ]
    for i, group in enumerate(groups):
        test = 3811 + 2 * i
        selected = op in group
        if i == 5:
            t.check(PLATFORM, {test: split(rejected, finite)})
        else:
            t.check(
                PLATFORM,
                {
                    test: branch(selected, finite),
                    test + 1: split(rejected, finite) if selected else NONE,
                },
            )
        if selected:
            break
    # Only the regular grids reach these two loops. Record the exact
    # number of 8-wide and 2-wide iterations and retain the odd tail.
    if not zero:
        wide = op in ("log", "log10", "log2", "log1p", "arctan")
        w = int(wide and not bad)
        f = int(not wide and not bad)
        t.check(
            PLATFORM,
            {
                3828: (w * (n // 8), w),
                3834: (w * ((n % 8) // 2), w),
                3838: (f * (n // 2), f),
            },
        )


def check(data, points, host, mode, binary, helper, reference):
    require(
        data["driver"] == digest(Path(__file__).with_name("environment_calls.py"))
        and data["binary"] == binary
        and data["mode"] == mode
        and data["helper"] == helper,
        "environment provenance",
    )
    t = Trace(points, host, mode)
    rows = data["records"]
    require(len(rows) == 996, "environment count")
    subjects = []
    i = 0
    for name, op, raw, flush in fixtures():
        expected = getattr(np, op)(raw)
        location = name.split("-")[2]
        for vector in (False, True):
            row = rows[i]
            require(
                row["case"] == name
                and row["vector"] is vector
                and row["flush"] == flush,
                name,
            )
            output = np.frombuffer(bytes.fromhex(row["values"]), dtype=np.float64)
            require(
                output.shape == expected.shape
                and np.array_equal(np.signbit(output), np.signbit(expected)),
                name,
            )
            if not vector:
                scalar = output
            np.testing.assert_array_max_ulp(
                output, scalar if vector else expected, maxulp=4
            )
            if t.traced:
                require(
                    row["values"]
                    == reference[i - int(mode == "common" and vector)]["values"],
                    "release " + name,
                )
                t.begin(row)
                require(
                    len(t.observed) == 34
                    and all(type(v) is int and v >= 0 for v in t.observed),
                    name,
                )
                if op not in ("sin", "cos", "tan"):
                    enabled = vector and mode == "native"
                    if host != "fluffy" or mode == "common" or len(raw) in (65, 129):
                        t.check(PLATFORM, {3464: branch(not enabled)})
                    if host == "fluffy" and enabled and flush and len(raw) in (65, 129):
                        screened(t, raw, op, location)
                    if host == "bill" and enabled:
                        t.check(PLATFORM, {3475: branch(flush)})
                t.finish(1, raw.nbytes)
                subjects.append(
                    dict(
                        node=f"environment:{name}-{vector}",
                        status="passed",
                        markers=row["markers"],
                    )
                )
            else:
                require("markers" not in row and "work" not in row, "traced release")
            i += 1
    require(i == len(rows), "extra observations")
    return subjects
