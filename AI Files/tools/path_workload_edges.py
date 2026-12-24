"""Check contour workloads, determinant limits and sorted-query fallback paths."""

import argparse
import gzip
import hashlib
import json
from pathlib import Path

import numpy as np
import pytest

from path_dispatch import Recorder

BROADCAST = ((40, 2), (47, 2), (48, 2), (31, 3), (32, 3))
COLUMNS = ("same", "slice", "bound", "shift", "reverse", "matrix", "readonly")


def cases():
    for n, width in BROADCAST:
        for op in ("tuple", "prepared"):
            yield f"{op}-{n}-{width}"
    for n in (40, 1000, 10000):
        for op in COLUMNS:
            yield f"{op}-{n}-2"
    for op in ("assign", "fill", "view", "broadcast"):
        yield f"{op}-40-2"
    for n in (2048, 4096, 10000, 16384):
        for op in ("sparse", "finite", "minimum"):
            yield f"{op}-{n}-2"
    yield from (
        "det-triangular", "det-pivot", "det-infinite", "det-invalid", "det-underflow",
        "norm-rank", "norm-axes", "norm-empty", "search-sorted", "search-unordered",
        "search-initial", "search-source", "variance-end", "variance-middle",
        "variance-row", "variance-empty",
    )


def contour(lib, case):
    op, n, width = case.split("-")
    n, width = int(n), int(width)
    size = n if op in ("sparse", "finite", "minimum") else n * width
    a = lib.arange(size, dtype=float).reshape(-1, width)
    lo, hi = n // 4, 3 * n // 4
    pair = (-3.0, -4.0, -5.0)[:width]
    row = lib.array(pair)
    col = a[lo:hi, 0]
    mask = (lib.arange(n) % 499) == 0 if op == "sparse" else None
    if op == "readonly":
        a = lib.broadcast_to(a, a.shape)
        col = a[lo:hi, 0]

    def run():
        nonlocal a, col
        if op == "tuple":
            a += pair
        elif op == "prepared":
            a += row
        elif op == "assign":
            a[0] = pair
        elif op == "fill":
            a[:] = pair
        elif op in ("same", "readonly"):
            a[lo:hi, 0] = col
        elif op == "slice":
            a[lo:hi, 0] += 6.0
        elif op == "bound":
            col += 6.0
        elif op == "shift":
            a[lo+1:hi+1, 0] = col
        elif op == "reverse":
            a[lo:hi, 0] = col[::-1]
        elif op == "matrix":
            a[lo:hi, 0:1] = a[lo:hi, 0:1]
        elif op == "sparse":
            return lib.flatnonzero(mask)
        elif op == "finite":
            return lib.isfinite(a).all()
        elif op == "minimum":
            return lib.minimum(a, a)
        elif op == "view":
            return lib.asarray(memoryview(a).toreadonly(), copy=False)
        elif op == "broadcast":
            return lib.broadcast_to(a, a.shape)
        else:
            raise AssertionError(op)
        return a

    return run, a


@pytest.mark.parametrize("case", list(cases()))
def test_workload_edges(case, request):
    import nvarray as nv
    from nvarray import _core

    def call(fn, *args, **kwargs):
        if not hasattr(_core, "_trace_start"):
            return fn(*args, **kwargs)
        _core._audit_reset()
        _core._trace_start()
        try:
            return fn(*args, **kwargs)
        finally:
            visits = _core._trace_end()
            _, work = _core._audit_counts()
            request.node.user_properties.append(
                ("dispatch", dict(case=case, markers=visits, work=work))
            )

    if case.startswith("det-"):
        a = np.eye(16)
        if case == "det-pivot":
            a[[0, 1]] = a[[1, 0]]
        elif case == "det-infinite":
            a[-1, -1] = -np.inf
        elif case == "det-invalid":
            a[0, 1] = np.inf
        elif case == "det-underflow":
            a *= 2.0**-80
            a[0, 0] *= -1
        value = nv.array(a)
        if case == "det-invalid":
            with pytest.warns(RuntimeWarning, match="invalid"):
                result = call(nv.linalg.det, value)
            assert np.isnan(result)
        else:
            expected = {"triangular": 1., "pivot": -1., "infinite": -np.inf, "underflow": -0.}
            ref = expected[case[4:]]
            result = call(nv.linalg.det, value)
            assert result == ref and np.signbit(result) == np.signbit(ref)
        np.testing.assert_array_equal(value, a, strict=True)
    elif case.startswith("norm-"):
        a = nv.zeros((0, 3) if case == "norm-empty" else (2, 2, 3))
        options = {"rank": dict(ord=1), "axes": dict(axis=(0, 1, 2)),
                   "empty": dict(ord=-np.inf)}[case[5:]]
        with pytest.raises(ValueError):
            call(nv.linalg.norm, a, **options)
    elif case.startswith("search-"):
        a = np.arange(64, dtype=float)
        q = a.copy()
        a[-1] = q[-1] = np.nan
        if case == "search-unordered":
            q[31] = -3.
        elif case == "search-initial":
            q[0] = np.nan
        elif case == "search-source":
            # Exercise the order check. All queries lie outside the data
            # range so their insertion points are independent of the inversion.
            a[31] = -3.
            q.fill(-10.)
        result = call(nv.searchsorted, nv.array(a), nv.array(q), side="right")
        np.testing.assert_array_equal(result, np.searchsorted(a, q, side="right"), strict=True)
    elif case.startswith("variance-"):
        a = np.arange(0 if case == "variance-empty" else 8 * 32, dtype=np.int64).reshape(-1, 32)
        axis = int(case in ("variance-row", "variance-empty"))
        if a.size:
            a.flat[-1 if case == "variance-end" else 65] = 2**54
        v = nv.array(a)[::-1, ::-1]
        result = call(nv.var, v, axis=axis)
        np.testing.assert_allclose(result, np.var(a[::-1, ::-1], axis=axis), rtol=1e-14)
        np.testing.assert_array_equal(v, a[::-1, ::-1], strict=True)
    else:
        ref, original = contour(np, case)
        run, backing = contour(nv, case)
        if case.startswith("readonly-"):
            with pytest.raises(ValueError):
                ref()
            with pytest.raises(ValueError):
                call(run)
        else:
            wanted = ref()
            actual = call(run)
            np.testing.assert_array_equal(np.asarray(actual), np.asarray(wanted), strict=True)
            if case.startswith(("view-", "broadcast-")):
                assert memoryview(actual).readonly and actual.strides == backing.strides
                assert np.shares_memory(np.asarray(actual), np.asarray(backing))
                with pytest.raises(ValueError):
                    actual[0, 0] = 1.
        np.testing.assert_array_equal(np.asarray(backing), original, strict=True)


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
