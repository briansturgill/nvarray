"""Check dispatch conditions on an existing instrumented or ordinary build.

Run from the checkout containing the extension, with that checkout on
PYTHONPATH. The same cases work with pytest and the diagnostic recorder.
"""

import argparse
import gzip
import hashlib
import itertools
import json
from pathlib import Path

import numpy as np
import pytest

PREDICATES = ("isnan", "isinf", "isfinite", "signbit", "isneginf", "isposinf")
LENGTHS = (32767, 32768, 32769, 65537)


def cases():
    for name, size, reverse in itertools.product(PREDICATES, LENGTHS, (False, True)):
        yield ("predicate", name, size, reverse)
    for name, dtype in itertools.product(PREDICATES, ("float", "int", "bool")):
        yield ("span", name, dtype)
    for name, width, step in itertools.product(
        ("negative", "abs", "positive"), (7, 8, 9), (-2, 2)
    ):
        yield ("unary", name, width, step)
    for name in ("abs", "negative", "positive"):
        yield ("sequence", name)
    for shape, endpoint, size, tiny in itertools.product(
        ("scalar", "array"), (0, 1), (1, 7), (False, True)
    ):
        yield ("linspace", shape, endpoint, size, tiny)
    for dtype, bounds, reversed_input in itertools.product(
        ("float", "int", "bool"),
        ("singleton", "lower", "upper", "mixed", "row", "column", "scalar"),
        (False, True),
    ):
        yield ("clip", dtype, bounds, reversed_input)
    for mode, indices in itertools.product(
        ("raise", "wrap", "clip"), ("scalar", "strided", "flags")
    ):
        yield ("take", mode, indices)
    for op, layout, dtype in itertools.product(
        (
            "add",
            "subtract",
            "multiply",
            "divide",
            "less",
            "greater_equal",
            "equal",
            "remainder",
            "floor_divide",
            "power",
        ),
        ("column", "row", "matrix"),
        ("int", "float", "mixed"),
    ):
        yield ("alias", op, layout, dtype)
    for name, rows, last in itertools.product(
        ("floor_divide", "remainder"), (31, 32, 33, 129), ("exact", "mixed", "extreme")
    ):
        yield ("bounded", name, rows, last)


def case_id(case):
    return "-".join(map(str, case))


def predicate(call, name, size, reverse):
    import nvarray as nv

    data = np.linspace(-100, 100, size)
    data[::37] = np.inf
    data[::43] = -np.inf
    data[::47] = np.nan
    data[::53] = -0.0
    if size in (32768, 32769):
        # The instrumented exceptional path can take longer than the
        # worker idle interval. Keep the last vector and tail exceptional.
        data.fill(0.5)
        data[-5:] = [-np.inf, -0.0, np.nan, np.inf, -2.0]
    step = -1 if reverse else 1
    a = nv.asarray(data, copy=True)[::step]
    expected = getattr(np, name)(data[::step])
    operation = getattr(nv, name)
    # Consecutive calls keep workers awake. Check each buffer after the
    # burst so the reference comparison cannot put the team back to sleep.
    count = {32767: 1, 32768: 32, 32769: 32, 65537: 8}[size]
    buffers = [nv.asarray(~expected, copy=True) for _ in range(count)]

    def burst():
        for out in buffers:
            assert operation(a, out=out) is out

    if size >= 32768:
        # Trace instrumentation slows the exceptional lanes enough to put
        # workers back to sleep. Warm the team before enabling counters.
        warm = nv.full(32768, 0.5)
        warm_out = nv.empty(32768, dtype=bool)
        for _ in range(24):
            nv.isfinite(warm, out=warm_out)

    call(burst)
    for out in buffers:
        np.testing.assert_array_equal(out, expected, strict=True)
    np.testing.assert_array_equal(a, data[::step], strict=True)


def span(call, name, dtype):
    import nvarray as nv

    raw = (np.arange(105).reshape(3, 5, 7) - 25).astype(dtype)
    if dtype == "float":
        raw[1, 3, ::2] = [-np.inf, np.nan, np.inf, -0.0]
    key = np.s_[::-1, :, ::-1]
    expected = getattr(np, name)(raw[key])
    source = nv.asarray(raw, copy=True)[key]
    out = nv.asarray(~getattr(np, name)(raw), copy=True)[key]
    assert call(getattr(nv, name), source, out=out) is out
    np.testing.assert_array_equal(out, expected, strict=True)
    np.testing.assert_array_equal(source, raw[key], strict=True)


def unary(call, name, width, step):
    import nvarray as nv

    data = np.linspace(-4, 4, 6 * width).reshape(3, 2 * width)
    data[0, 0:2] = -0.0
    data[1, 2:4] = np.nan
    result = data.copy()
    a = nv.asarray(data, copy=True)
    target = a[:, ::step]
    getattr(np, name)(result[:, ::step], out=result[:, ::step])
    assert call(getattr(nv, name), target, out=target) is target
    np.testing.assert_array_equal(a, result, strict=True)
    np.testing.assert_array_equal(np.signbit(a), np.signbit(result))


def sequence(call, name):
    import nvarray as nv

    data = [[-0.0, 3.25, -5.5], [0.0, -7.75, 13.0]]
    result = np.full((2, 6), 29.0)
    target = nv.asarray(result, copy=True)
    out = target[:, ::2]
    getattr(np, name)(data, out=result[:, ::2])
    assert call(getattr(nv, name), data, out=out) is out
    np.testing.assert_array_equal(target, result, strict=True)
    np.testing.assert_array_equal(np.signbit(target), np.signbit(result))


def linspace(call, shape, endpoint, size, tiny):
    import nvarray as nv

    stop = 5e-324 if tiny else 13.0
    args = (0.0, stop) if shape == "scalar" else ([0.0, 0.0], [stop, stop])
    options = dict(num=size, endpoint=endpoint, retstep=True)
    expected, step = np.linspace(*args, **options)
    actual, delta = call(nv.linspace, *args, **options)
    np.testing.assert_array_equal(actual, expected, strict=True)
    np.testing.assert_array_equal(delta, step)


def clip(call, dtype, bounds, reversed_input):
    import nvarray as nv

    values = (np.arange(35).reshape(5, 7) % 11 - 5).astype(dtype)
    if dtype == "float":
        values[1, 1] = np.nan
        values[3, 3] = -0.0
    lower = np.arange(-4, 3)
    upper = np.arange(1, 6).reshape(-1, 1)
    lo, hi = {
        "singleton": (np.array([[-2]]), np.array([2.5])),
        "lower": (-1, upper.astype(float)),
        "upper": (lower.astype(float), 2),
        "mixed": (-1.5, upper),
        "row": (lower, 2.5),
        "column": (None, upper),
        "scalar": (-1, 2),
    }[bounds]
    source = nv.asarray(values, copy=True)
    if reversed_input:
        values = values[:, ::-1]
        source = source[:, ::-1]
    expected = np.clip(values, lo, hi)
    args = [
        nv.asarray(x, copy=True) if isinstance(x, np.ndarray) else x for x in (lo, hi)
    ]
    actual = call(nv.clip, source, *args)
    np.testing.assert_array_equal(actual, expected, strict=True)
    np.testing.assert_array_equal(source, values, strict=True)


class Mode(str):
    """Exercise the generic path for a valid non-exact string."""


def take(call, mode, indices):
    import nvarray as nv

    values = np.arange(24).reshape(2, 3, 4)
    source = nv.asarray(values, copy=True)
    if indices == "scalar":
        index = 2 if mode == "raise" else 5
    elif indices == "flags":
        index = np.array([True, False, True])
    else:
        index = np.array([-2, 0, 1, 0, 2 if mode == "raise" else 4])[::2]
    arg = nv.asarray(index) if isinstance(index, np.ndarray) else index
    actual = call(nv.take, source, arg, axis=1, mode=Mode(mode))
    expected = np.take(values, index, axis=1, mode=mode)
    np.testing.assert_array_equal(actual, expected, strict=True)
    assert not np.shares_memory(np.asarray(actual), np.asarray(source))


def alias(call, name, layout, dtype):
    import nvarray as nv

    # A right-hand operand that aliases the destination and is broadcast
    # must be read in full before writes start, even across row boundaries.
    base = (np.arange(20).reshape(5, 4) % 3 + 1).astype(
        int if dtype == "int" else float
    )
    left = (np.arange(16).reshape(4, 4) % 3 + 1).astype(
        float if dtype == "float" else int
    )
    key = {"matrix": np.s_[:-1], "column": np.s_[:-1, :1], "row": np.s_[1:2]}[layout]
    expected = base.copy()
    inputs = left, base[key].copy()
    operation = getattr(np, name)
    result = operation(*inputs)
    if result.dtype == bool:
        # Boolean targets can overlap bytes of a borrowed numeric input.
        target = expected.view(bool).reshape(-1)[32:48].reshape(4, 4)
        storage = base.copy()
        out = nv.asarray(storage.view(bool).reshape(-1)[32:48].reshape(4, 4))
        a = nv.asarray(storage)
    else:
        target = expected[1:]
        a = nv.asarray(base, copy=True)
        out = a[1:]
    if name == "divide" and dtype == "int":
        with pytest.raises(TypeError):
            operation(*inputs, out=target)
        with pytest.raises(TypeError):
            call(nv.divide, nv.asarray(left), a[key], out=out)
        np.testing.assert_array_equal(a, base, strict=True)
        return
    target[...] = result
    value = call(getattr(nv, name), nv.asarray(left), a[key], out=out)
    assert value is out
    np.testing.assert_array_equal(np.asarray(a).view(np.uint8), expected.view(np.uint8))


def bounded(call, name, rows, last):
    import nvarray as nv

    rhs = np.full((rows, 1), 2.0)
    lhs = np.resize([2.0, 3.0, 5.0, 9.0], (rows, 4))
    if last == "mixed":
        lhs[-1, -1] = -3.0
    elif last == "extreme":
        lhs[-1, -1] = 2.0**60
    expected = getattr(np, name)(lhs, rhs)
    dst = nv.full((rows, 8), -111.0)
    out = dst[:, ::2]
    assert call(getattr(nv, name), nv.asarray(lhs), nv.asarray(rhs), out=out) is out
    np.testing.assert_array_equal(out, expected, strict=True)
    np.testing.assert_array_equal(np.asarray(dst)[:, 1::2], -111.0)


CHECKS = {
    fn.__name__: fn
    for fn in (predicate, span, unary, sequence, linspace, clip, take, alias, bounded)
}


@pytest.mark.parametrize("case", list(cases()), ids=case_id)
def test_dispatch(request, case):
    from nvarray import _core

    def call(fn, *args, **kwargs):
        if not hasattr(_core, "_trace_start"):
            return fn(*args, **kwargs)
        _core._audit_reset()
        _core._trace_start()
        try:
            return fn(*args, **kwargs)
        finally:
            markers = _core._trace_end()
            _, work = _core._audit_counts()
            request.node.user_properties.append(
                ("dispatch", dict(case=case_id(case), markers=markers, work=work))
            )

    CHECKS[case[0]](call, *case[1:])


class Recorder:
    def __init__(self):
        self.records = []

    def pytest_runtest_logreport(self, report):
        if report.when == "call" or not report.passed:
            self.records.append(
                dict(
                    node=report.nodeid,
                    status=report.outcome,
                    **dict(report.user_properties).get("dispatch", {}),
                )
            )


def main():
    from nvarray import _core

    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("output", type=Path)
    args = parser.parse_args()
    recorder = Recorder()
    assert Path(_core.__file__).resolve().parent == Path.cwd() / "nvarray"
    assert hasattr(_core, "_trace_start")
    status = pytest.main(["-q", "--tb=short", str(Path(__file__))], plugins=[recorder])
    with gzip.open(args.output, "wt") as stream:
        json.dump(
            dict(
                binary=hashlib.sha256(Path(_core.__file__).read_bytes()).hexdigest(),
                script=hashlib.sha256(Path(__file__).read_bytes()).hexdigest(),
                records=recorder.records,
            ),
            stream,
        )
    return status


if __name__ == "__main__":
    raise SystemExit(main())
