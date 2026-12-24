"""Reconstruct public boundary cases and check isolated marker counts."""

from pathlib import Path

import numpy as np

from edge_calls import cases, sha
from frontier_check import branch, split, INDEX
from path_contour_check import Trace, require, NONE

UNARY = "nvarray/_unary_math.pxi"
ARITHMETIC = "nvarray/_arithmetic_kernels.pxi"
ARRAY = "nvarray/_array.pxi"


def dispatch(t, args, expected):
    name = t.name
    if name.startswith(("sin-list-", "sqrt-list-")):
        n = len(args[0])
        sine = name.startswith("sin-")
        blocks = (n + 31) // 32 if sine else 0
        t.check(
            UNARY,
            {
                1550: (1, 0),
                1560: branch(not sine and n),
                1562: branch(sine) if sine or not n else NONE,
                1563: (blocks,),
                (1564, 34): split(int(sine and n % 32 != 0), blocks),
                1565: (blocks, 0),
                1566: (n if sine else 0,),
            },
        )
        t.finish(2, 16 * max(n, 1))
    elif name.startswith(("log-", "log1p-", "exp-", "arcsin-")):
        n = len(args[0])
        ordinary = name.startswith("arcsin-")
        t.check(
            UNARY, {192: (n,), 195: split(int(not ordinary), n), 202: branch(ordinary)}
        )
        t.finish(1, n * 8)
    elif name.startswith("divide-"):
        n = len(args[1])
        t.check(
            ARITHMETIC,
            {
                80: (8,),
                84: (4, 4),
                88: (1, 0),
                91: (n,),
                94: (n - 4, 4),
                97: (1, 3),
                100: (1, 2),
            },
        )
        t.finish(1, n * 8)
    elif name.startswith(("gather-", "bad-")):
        source, indices = args
        n = len(indices)
        narrow = source.dtype == np.bool_
        blocked = n >= 128
        copied = not indices.flags.c_contiguous
        bad = int(name.startswith("bad-"))
        chunks = (n + 127) // 128 if blocked else 0
        t.check(
            INDEX,
            {
                668: branch(copied),
                671: (0, 1),
                680: branch(blocked),
                683: (chunks,),
                (684, 27): split(int(blocked and n % 128 != 0), chunks),
                685: (0, chunks),
                689: branch(narrow, chunks),
                690: (n if blocked and narrow else 0,),
                693: (n if blocked and not narrow else 0,),
                705: split(bad, n) if narrow and not blocked else NONE,
                718: split(bad, n) if not narrow and not blocked else NONE,
            },
        )
        t.finish(1 + int(copied), n * (source.itemsize + 8 * int(copied)))
    elif name.startswith("columns-"):
        rows, cols = expected.shape
        narrow = expected.dtype == np.bool_
        t.check(INDEX, {613: (0, 1), 622: (0, 1), 625: branch(not rows)})
        if rows:
            t.check(
                INDEX,
                {
                    (580, 56): branch(rows > 1),
                    586: (cols,),
                    599: branch(narrow),
                    551: branch(cols == 3) if narrow else NONE,
                    553: (rows if narrow and cols == 3 else 0,),
                    560: (rows if narrow and cols != 3 else 0,),
                    561: (rows * cols if narrow and cols != 3 else 0,),
                },
            )
    elif name.startswith("restore-"):
        index = int(name[-1])
        t.check(
            ARRAY,
            {
                2448: branch(index == 0) if index != 1 else NONE,
                (2454, 30): (1, 0) if index == 1 else NONE,
                2461: branch(index == 2) if index else NONE,
            },
        )
        t.finish(int(index == 1), 8 if index == 1 else 0)
    elif name.startswith("rows-"):
        n, cols = args[2].shape
        t.check(
            INDEX,
            {
                1484: (0, 1),
                1487: branch(not n),
                1490: branch(not cols) if n else NONE,
                1492: branch(n > 64) if n and cols else NONE,
            },
        )
    elif name.startswith("external-mask-"):
        n = args[1].size
        t.check(INDEX, {934: (1, 0), 938: (n,)})
        t.finish(2, n + expected.nbytes)
    elif name.startswith("scatter-"):
        kind, n = name.split("-")[1:3]
        n = int(n)
        scalar = name.endswith("-scalar")
        other = name.endswith("-other")
        t.check(INDEX, {1059: branch(scalar), 1071: NONE if scalar else branch(other)})
        if not scalar and not other and (n < 16 or n > 128):
            t.check(INDEX, {1118: (n,), 1120: branch(name.endswith("-mismatch"))})
        if scalar and kind == "float64":
            count = int(args[1].sum())
            t.check(
                INDEX,
                {
                    1157: (n,),
                    1158: split(count, n),
                    (1159, 52): branch(not name.endswith("-2-scalar"), count),
                },
            )


def check(data, points, host, mode, binary):
    require(
        data["mode"] == mode
        and data["binary"] == binary
        and data["driver"] == sha(Path(__file__).with_name("edge_calls.py")),
        "boundary call provenance",
    )
    trace = Trace(points, host, mode)
    subjects, results = [], []
    fixtures = list(cases(np))
    require(len(fixtures) == len(data["records"]) == 350, "wrong boundary grid")
    for row, fixture in zip(data["records"], fixtures, strict=True):
        name, _, args, _, expected, _, alerts = fixture
        require(row["case"] == name and row["warnings"] == list(alerts), name)
        if isinstance(expected, type):
            require(
                row.get("error") == expected.__name__
                and row.get("message")
                and "result" not in row,
                name,
            )
        else:
            require(
                "error" not in row
                and row["shape"] == list(expected.shape)
                and row["dtype"] == expected.dtype.name,
                name,
            )
            actual = np.frombuffer(bytes.fromhex(row["result"]), dtype=expected.dtype)
            require(actual.size == expected.size, name)
            if name.startswith(("sin-", "sqrt-", "arcsin-", "log-", "exp-", "log1p-")):
                require(
                    np.allclose(
                        actual.reshape(expected.shape), expected, rtol=2e-15, atol=0
                    ),
                    name,
                )
            else:
                require(actual.tobytes() == expected.tobytes(), name)
        results.append({k: v for k, v in row.items() if k not in ("work", "markers")})
        if not trace.traced:
            require("markers" not in row and "work" not in row, "instrumented release")
            continue
        trace.begin(row)
        require(
            len(trace.observed) == 34
            and all(type(v) is int and v >= 0 for v in trace.observed),
            name,
        )
        dispatch(trace, args, expected)
        subjects.append(
            dict(node="edge:" + name, status="passed", markers=row["markers"])
        )
    return subjects, results
