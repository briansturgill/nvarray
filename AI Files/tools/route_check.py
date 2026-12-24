"""Validate December search screening, identity reductions, take and strided extrema."""

from pathlib import Path
import numpy as np

from frontier_check import branch, split
from path_contour_check import Trace, require, NONE, BINARY, REDUCTIONS, SEARCH
from route_calls import cases, digest

KERNEL = "nvarray/_kernels/search.cpp"
SHAPE = "nvarray/_shape.pxi"


def search(t, args):
    _, tag, count, _ = t.name.split("-")
    n = int(count)
    require(len(args[0]) == 66 and len(args[1]) == n, t.name)
    uniform = tag in ("int", "float", "query")
    integers = tag in ("int", "batch", "tail")
    t.check(
        KERNEL,
        {
            302: branch(tag == "int"),
            306: NONE if tag == "int" else branch(uniform),
            310: NONE if uniform else branch(not integers),
            313: branch(integers) if not uniform and integers else NONE,
            32: NONE if uniform else branch(tag == "head"),
        },
    )
    if not uniform:
        blocks = 1 if tag == "batch" else 8 if tag == "tail" else 0
        scalar = {"batch": 0, "tail": 1, "head": 0, "end": 65, "down": 65}[tag]
        t.check(
            KERNEL,
            {
                36: (blocks, int(tag == "tail")),
                38: (8 * blocks, blocks),
                43: split(int(tag == "batch"), blocks),
                46: (scalar, 0),
                48: split(int(tag == "end"), scalar),
                50: split(int(tag in ("tail", "down")), scalar - int(tag == "end")),
                103: (0, n),
            },
        )
    t.finish(1, n * 8)


def interpolation(t, args):
    tag = t.name.removeprefix("interp-")
    n = len(args[0])
    require(n == 72, t.name)
    uniform = tag in ("uniform", "flat", "near", "nonfinite")
    left = 36 if tag == "startnan" else 0
    upper = 18 if tag == "near" else 12 if uniform else 0
    repeats = 24 if tag in ("flat", "nonfinite") else 0
    t.check(
        SEARCH,
        {
            2028: branch(uniform),
            2045: branch(uniform, n),
            2047: split(upper, n) if uniform else NONE,
            2053: (36 if tag == "near" else 0,),
            2055: (0,),
            2081: split(n - left, n),
            2083: split(left, n),
            2105: branch(tag == "flat", repeats),
        },
    )
    t.finish(1, n * 8)


def take(t):
    if t.name.startswith("badbool-"):
        t.check(SHAPE, {2742: (1,), 2749: (1, 0)})
        t.finish(1, 1)
        return
    _, tag, mode = t.name.split("-")
    early = tag in ("gather", "error") and mode == "raise"
    invalid = tag in ("error", "bounds") and mode == "raise"
    column = tag not in ("plain", "bounds")
    loops = 0 if early else 2 if invalid else 3
    t.check(
        SHAPE,
        {
            2681: (0, int(early)),
            2774: (loops,),
            2782: split(int(invalid and not early), loops) if mode == "raise" else NONE,
            2785: NONE if early or invalid else branch(column),
        },
    )
    if invalid:
        t.finish(1, 24)
    elif early:
        t.finish(2, 72)
    elif column:
        t.finish(3, 96)
    else:
        t.finish(2, 192)


def pairs(t):
    _, op, count, out = t.name.split("-")
    n = int(count)
    skip_nan = op.startswith("f")
    supported = not skip_nan or (
        t.mode == "native" and t.host in ("fluffy", "fred", "theburrow")
    )
    retry = out == "bad" and not skip_nan
    body = int(supported and (out != "bad" or retry))
    t.check(
        BINARY,
        {
            2341: branch(not supported, 1 + int(retry)),
            2344: split(int(out != "none"), 1 + int(retry)) if supported else NONE,
            2346: branch(out != "tuple") if supported and out != "none" else NONE,
            2347: (
                branch(out == "bad") if supported and out in ("bad", "valid") else NONE
            ),
            2371: branch(False, body),
            2376: branch(True, body),
            2377: branch(not skip_nan, body),
            2390: (n if skip_nan and body else 0,),
            2396: (1, n - 1) if skip_nan and body else NONE,
            2405: (1, n - 2) if skip_nan and body else NONE,
        },
    )
    allocate = int(out in ("tuple", "none") or retry)
    t.finish(allocate, allocate * 8 * n)


def identity(t, args):
    data = args[0]
    size = data.size
    rows = 2 if size else 0
    integer = data.dtype == np.int64
    boolean = data.dtype == np.bool_
    t.check(
        REDUCTIONS,
        {
            766: branch(not size),
            775: (rows,),
            778: branch(False, rows),
            780: branch(integer, rows),
            781: (size if integer else 0,),
            783: branch(boolean, rows if not integer else 0),
            784: (size if boolean else 0,),
            787: (size if not boolean and not integer else 0,),
        },
    )
    t.finish(1, max(1, size) * data.itemsize)


def check(data, points, host, mode, binary):
    require(
        data["binary"] == binary
        and data["mode"] == mode
        and data["driver"] == digest(Path(__file__).with_name("route_calls.py")),
        "route provenance",
    )
    t = Trace(points, host, mode)
    records = data["records"]
    require(len(records) == 141, "route count")
    subjects, results = [], []
    for row, fixture in zip(records, cases(np), strict=True):
        name, _, args, _, expected = fixture
        require(row["case"] == name, name)
        if isinstance(expected, type):
            require(
                row.get("message")
                and row.get("error") == expected.__name__
                and "output" not in row,
                name,
            )
        else:
            require(
                "error" not in row
                and list(expected.shape) == row["shape"]
                and row["dtype"] == expected.dtype.name,
                name,
            )
            actual = np.frombuffer(bytes.fromhex(row["output"]), dtype=expected.dtype)
            require(np.array_equal(actual, expected.ravel(), equal_nan=True), name)
            if name == "interp-startnan":
                original = np.frombuffer(bytes.fromhex(row["numpy"]), dtype=float)
                require(
                    np.array_equal(original, np.interp(*args), equal_nan=True)
                    and not np.array_equal(actual, original, equal_nan=True),
                    name,
                )
        results.append({k: v for k, v in row.items() if k not in ("markers", "work")})
        if not t.traced:
            require("markers" not in row and "work" not in row, "instrumented release")
            continue
        t.begin(row)
        require(
            len(t.observed) == 34
            and all(type(v) is int and v >= 0 for v in t.observed),
            name,
        )
        if name.startswith("search-"):
            search(t, args)
        elif name.startswith("interp-"):
            interpolation(t, args)
        elif name.startswith("identity-"):
            identity(t, args)
        elif name.startswith("pairs-"):
            pairs(t)
        else:
            take(t)
        subjects.append(
            dict(node="route:" + name, status="passed", markers=row["markers"])
        )
    return subjects, results
