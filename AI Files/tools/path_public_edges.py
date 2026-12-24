"""Probe public creation, shape and search branches on an isolated build."""

import argparse
import gzip
import hashlib
import json
from pathlib import Path
import sys

import numpy as np
import pytest

from path_dispatch import Recorder


class Index:
    def __init__(self, value):
        self.value = value

    def __index__(self):
        return self.value


def cases():
    """Return public calls, leaving both operand construction and reference work outside the trace."""
    entries = {}

    def add(name, fn, *args, error=None, **kwargs):
        assert name not in entries
        entries[name] = fn, args, kwargs, error

    limit = sys.maxsize
    vector = np.arange(4, dtype=np.int64)
    matrix = np.arange(12, dtype=np.int64).reshape(3, 4)
    mask = matrix % 3 == 1
    add("negative-length", "empty", -2, error=ValueError)
    add("index-length", "zeros", Index(4))
    add("negative-full", "full", -1, True, error=ValueError)
    add("boolean-fill", "full", (2, 3), True)
    for fn in ("zeros_like", "ones_like", "empty_like", "full_like"):
        rest = (2,) if fn == "full_like" else ()
        add(fn + "-scalar", fn, 5, *rest)
        add(fn + "-typed", fn, 5, *rest, dtype=float)
        add(fn + "-override", fn, 5, *rest, shape=(2, 3))
        add(fn + "-shaped", fn, matrix, *rest, shape=(3, 2), dtype=bool)
        add(fn + "-list", fn, [1, 2], *rest, dtype=float)
    add("empty_like-string", "empty_like", matrix, shape=(2,), dtype="float64")
    add("empty_like-preserve", "empty_like", [3, 4])
    add("broadcast-rank", "broadcast_shapes", (1,) * 5, error=ValueError)
    add("broadcast-empty", "broadcast_to", vector, (), error=ValueError)
    add("broadcast-contract", "broadcast_to", matrix, (1, 4), error=ValueError)
    add("broadcast-single", "broadcast_arrays", vector)
    single = np.array([4])
    add("broadcast-alias", "broadcast_arrays", single, single)
    add("grid-empty", "indices", (), error=ValueError)
    add("grid-rank", "indices", (1,) * 4, error=ValueError)
    add("grid-sparse", "indices", (2, 0, 1), sparse=True)
    add("grid-float", "indices", (1, 2), dtype=float)
    add("transpose-one", "transpose", vector, [0])
    add("transpose-two", "transpose", matrix, [Index(1), Index(0)])
    add("transpose-invalid", "transpose", matrix, [1], error=ValueError)
    add("expand-rank", "expand_dims", matrix, (0, 1, 2), error=ValueError)
    add("squeeze-middle", "squeeze", vector.reshape(2, 1, 2))
    add("squeeze-none", "squeeze", matrix)
    add("flip-list", "flip", [[1, 2], [3, 4]], axis=1)
    add("flip-empty", "fliplr", np.empty((2, 0)))
    add("roll-vector", "roll", vector, (1, 2))
    add("roll-multi", "roll", matrix, [2, 2], axis=(0,))
    add("roll-repeat", "roll", matrix, 2, axis=(0, 0))
    add("roll-axis", "roll", matrix, 1, axis=(0, 1))
    add("diff-scalar", "diff", 3, error=ValueError)
    add("diff-empty", "diff", np.empty((0, 2)), axis=0)
    add("diag-index", "diagonal", matrix, Index(-1))
    for name, k in (("min", -limit - 1), ("max", limit)):
        add("diag-" + name, "diag", vector, k, error=OverflowError)
    add("trace-nolines", "trace", np.empty((2, 3, 0)))
    add("trace-noitems", "trace", np.empty((0, 0, 3)))
    add("tile-negative", "tile", matrix, (1, -2), error=ValueError)
    add("tile-rank", "tile", matrix, (1,) * 5, error=ValueError)
    add("tile-limit", "tile", vector, limit // 2 + 1, error=OverflowError)
    for name, x in (("vector", vector), ("matrix", matrix)):
        for suffix, counts in (
            ("negative", [1, 2, -1, 2]),
            ("overflow", [1, limit, 1, 0]),
            ("large", [5, 1, 0, 1]),
            ("sparse", [0, 3, 1, 0]),
        ):
            add(
                "repeat-" + name + "-" + suffix,
                "repeat",
                x,
                np.array(counts),
                axis=-1,
                error={"negative": ValueError, "overflow": OverflowError}.get(suffix),
            )
    add("repeat-length", "repeat", matrix, [1, 2], axis=1, error=ValueError)
    add("repeat-kind", "repeat", matrix, np.array([1.5, 2.5]), axis=1, error=TypeError)
    add(
        "repeat-wide",
        "repeat",
        matrix,
        np.array([limit // 2 + 1, 0, 0]),
        axis=0,
        error=OverflowError,
    )
    add("repeat-limit", "repeat", vector, limit // 2 + 1, error=OverflowError)
    add("take-clip", "take", matrix, [-8, 10, 3], axis=1, mode="clip")
    add("take-wrap", "take", matrix, [-8, 10, 3], axis=1, mode="wrap")
    add(
        "take-invalid-mode",
        "take",
        matrix,
        [1, 2],
        axis=1,
        mode="unknown",
        error=ValueError,
    )
    add("take-bool", "take", mask, np.array([1, -1, -3]), axis=1)
    add("take-bad-bool", "take", mask, np.array([1, -1, -5]), axis=1, error=IndexError)
    add("take-big", "take", matrix, [limit + 1], axis=1, error=OverflowError)
    add("take-index", "take", matrix, [Index(1), Index(2)], axis=1, error=TypeError)
    add("take-empty", "take", matrix, np.array([], dtype=np.int64), axis=1)
    add(
        "take-rank",
        "take",
        matrix,
        np.zeros((1,) * 4, dtype=np.int64),
        axis=1,
        error=IndexError,
    )
    for name, shape in (
        ("row", (4, 1)),
        ("column", (1, 4)),
        ("middle", (2, 1, 2)),
        ("four", (2, 1, 2, 1)),
    ):
        for order in ("C", "F"):
            add(
                "unravel-" + name + "-" + order,
                "unravel_index",
                vector,
                shape,
                order=order,
            )
            if name in ("row", "column"):
                add(
                    "unravel-bad-" + name + "-" + order,
                    "unravel_index",
                    np.array([1, 4]),
                    shape,
                    order=order,
                    error=ValueError,
                )
    add("unravel-mask", "unravel_index", np.array([True, False]), (2, 2))
    add("unravel-order", "unravel_index", vector, (2, 2), order="K", error=ValueError)
    add("ravel-negative", "ravel_multi_index", ([1, -1], [0, 2]), (2, 3), mode="wrap")
    add(
        "ravel-wide",
        "ravel_multi_index",
        (np.arange(131) % 2, np.arange(131) % 3),
        (2, 3),
    )
    add("ravel-raise", "ravel_multi_index", ([1, -1], [0, 2]), (2, 3), error=ValueError)
    add("sort-scalar", "sort", 3, error=ValueError)
    add("nonzero-scalar", "nonzero", 3, error=ValueError)
    for name, data in (
        ("float-sorted", [-2.0, -0.0, 0.0, 1.0, 1.0]),
        ("float-unsorted", [3.0, -0.0, 1.0, 0.0, -4.0]),
        ("float-nozero", [2.0, 3.0, -2.0, -2.0]),
        ("int-sorted", [-1, 0, 0, 4, 4]),
        ("int-unsorted", [3, 2, -3, 2, 1]),
        ("nan-only", [np.nan] * 4),
        ("period", [2.0, 3.0, -1.0, 2.0] * 80),
        ("period-zero", [2.0, 3.0, 0.0, 1.0] * 80),
        ("long", np.arange(262.0, -1.0, -1.0)),
    ):
        add("unique-" + name, "unique", np.array(data))
    add(
        "unique-nan-row",
        "unique",
        np.array([[np.nan, 1.0], [2.0, 1.0], [2.0, 1.0]]),
        axis=0,
    )
    add(
        "unique-nan-index",
        "unique",
        np.array([2.0, 2.0, np.nan, 1.0]),
        return_index=True,
    )
    add("unique-nan-count", "unique", np.array([np.nan, np.nan]), return_counts=True)
    add("interp-scalar", "interp", vector, 1, vector, error=ValueError)
    add("interp-matrix", "interp", vector, matrix, matrix, error=ValueError)
    add(
        "interp-nan",
        "interp",
        np.resize([np.nan, 0.5, -1.0, 2.0], 68),
        np.array([0.0, 1.0]),
        np.array([0.0, 2.0]),
    )
    add(
        "interp-inf",
        "interp",
        np.resize([0.0, 0.5, 1.0, 2.0], 68),
        np.array([0.0, 1.0]),
        np.array([np.inf, np.inf]),
    )
    return entries


CASES = cases()


def compare(actual, expected, empty):
    if isinstance(expected, (list, tuple)):
        assert len(actual) == len(expected)
        for a, b in zip(actual, expected, strict=True):
            compare(a, b, empty)
        return
    a, b = np.asarray(actual), np.asarray(expected)
    assert a.shape == b.shape and a.dtype == b.dtype
    if not empty:
        np.testing.assert_array_equal(a, b, strict=True)


@pytest.mark.parametrize("case", list(CASES))
def test_public_edges(case, request):
    import nvarray as nv
    from nvarray import _core

    op, args, kwargs, error = CASES[case]
    inputs = {}

    def native(a):
        if isinstance(a, np.ndarray):
            if id(a) not in inputs:
                inputs[id(a)] = (nv.array(a), a.copy())
            return inputs[id(a)][0]
        if isinstance(a, tuple):
            return tuple(native(x) for x in a)
        return a

    fn = getattr(nv, op)
    native_args = native(args)
    trace = hasattr(_core, "_trace_start")

    def call():
        if trace:
            _core._audit_reset()
            _core._trace_start()
        try:
            return fn(*native_args, **kwargs)
        finally:
            if trace:
                markers = _core._trace_end()
                _, work = _core._audit_counts()
                request.node.user_properties.append(
                    ("dispatch", dict(case=case, markers=markers, work=work))
                )

    if error:
        with pytest.raises(error):
            call()
    else:
        actual = call()
        with np.errstate(invalid="ignore"):
            expected = getattr(np, op)(*args, **kwargs)
        compare(actual, expected, op == "empty_like")
        if case in ("unique-float-sorted", "unique-float-unsorted"):
            x = np.asarray(actual)
            assert np.signbit(x[x == 0]).all()
    for value, before in inputs.values():
        assert np.asarray(value).tobytes() == before.tobytes()


def main():
    from nvarray import _core

    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("output", type=Path)
    args = parser.parse_args()
    recorder = Recorder()
    binary = Path(_core.__file__).resolve()
    assert binary.parent == Path.cwd() / "nvarray" and hasattr(_core, "_trace_start")
    status = pytest.main(["-q", "--tb=short", str(Path(__file__))], plugins=[recorder])
    payload = dict(
        binary=hashlib.sha256(binary.read_bytes()).hexdigest(),
        script=hashlib.sha256(Path(__file__).read_bytes()).hexdigest(),
        records=recorder.records,
    )
    args.output.write_bytes(gzip.compress(json.dumps(payload).encode(), mtime=0))
    return status


if __name__ == "__main__":
    raise SystemExit(main())
