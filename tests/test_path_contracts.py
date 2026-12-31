"""Boundary and isolation tests for the independent path audit."""

from importlib import import_module

import numpy as np
import pytest

from benchmarks import ranges
import nvarray as nv


@pytest.mark.parametrize("size,name,args,kwargs", list(ranges.cases(sweep=True)))
def test_range_fixture_type_and_values(size, name, args, kwargs):
    numpy_run, native_run = ranges.pair(nv, size, name, args, kwargs)
    assert (
        numpy_run.args == native_run.args and numpy_run.keywords == native_run.keywords
    )
    actual, expected = native_run(), numpy_run()
    assert np.dtype(actual.dtype) == expected.dtype
    assert actual.tobytes() == expected.tobytes()


def test_range_contract_differences():
    with pytest.raises(TypeError):
        nv.arange(3, dtype=np.float64)
    with pytest.raises(TypeError):
        np.arange(3, dtype=bool)
    assert nv.arange(3, dtype=bool).tobytes() == bytes((0, 1, 1))
    assert (
        nv.arange(0, 2, 0.6, dtype=int).tobytes()
        == np.array([0, 0, 1, 1], dtype=np.int64).tobytes()
    )
    with pytest.raises(OverflowError):
        nv.arange(float(2**63), float(2**63) + 4096, 2048.0, dtype=int)


@pytest.mark.parametrize("size", [*range(1, 34), *range(1017, 1041), 8191, 8192, 8193])
def test_range_rounding_and_remainders(size):
    for start, step in [(-0.0, -1), (0.1, 0.1), (-1.0, 0.031), (-0.5, -0.1)]:
        stop = start + (size - 0.5) * step
        values = [start + i * step for i in range(size)]
        if type(step) is int:
            values[0] = start
        for kind in (int, float, bool):
            result = nv.arange(start, stop, step, dtype=kind)
            assert result.shape == (size,) and result.dtype is kind
            assert result.tobytes() == np.asarray(values, dtype=kind).tobytes()


def test_range_subclass_protocol_fallback():
    calls = []

    class Step(int):
        def __rmul__(self, n):
            calls.append(n)
            return n * int(self) + 7

    result = nv.arange(0, 6, Step(2), dtype=float)
    assert calls == [0, 1, 2]
    assert result.tobytes() == np.array([7.0, 9.0, 11.0]).tobytes()


def test_required_range_comparisons_and_targets():
    targets = import_module("AI Files.tools.benchmark_targets")
    cases = list(ranges.cases())
    assert len(cases) == 14
    for size, name, args, options in cases:
        label = f"arange: {name}"
        inputs = f"{size:,} elements"
        for windows in (True, False):
            ratio, _ = targets.target(label, inputs, windows_intel=windows)
            assert ratio == (1 / 1.05 if size <= 3 else 1.2)
    with pytest.raises(AssertionError):
        ranges.pair(nv, 576, "float dtype", (576,), {"dtype": int})


@pytest.mark.parametrize("size", [7, 8, 9, 16, 17, 31, 32, 33, 63, 64, 65, 513])
@pytest.mark.parametrize(
    "op", ["add", "subtract", "multiply", "divide", "less", "maximum"]
)
@pytest.mark.parametrize("dtype", [int, float])
def test_map_sentinels_and_overlapping_views(op, dtype, size):
    src = np.arange(1, size + 1, dtype=dtype)
    values = (src % 5 + 1).astype(dtype)
    expected = getattr(np, op)(src, values)
    kind = dict(b=bool, i=int, f=float)[expected.dtype.kind]
    for shift in (-1, 0, 1):
        base = nv.array(np.arange(0, size + 2, dtype=dtype))
        left = base[1:-1]
        right = nv.array(values)
        if dtype is kind:
            out = base[1 + shift : 1 + shift + size]
            assert getattr(nv, op)(left, right, out=out) is out
            np.testing.assert_array_equal(out, expected)
        sentinel = False if kind is bool else -101
        buffer = nv.full(size * 2, sentinel, dtype=kind)
        out = buffer[::-2]
        assert getattr(nv, op)(nv.array(src), right, out=out) is out
        np.testing.assert_array_equal(out, expected)
        np.testing.assert_array_equal(buffer[::2], sentinel)
        np.testing.assert_array_equal(right, values)


@pytest.mark.parametrize("start", [0, 0.0, -0.0])
@pytest.mark.parametrize("step", [-1, 1, -1.0, 1.0])
def test_range_zero_sign_before_and_after_typed_fill(start, step):
    # The old object addition has an integer-zero identity shortcut.
    expected = (
        float(start)
        if type(step) is int
        else (0.0 * step if type(start) is int else start + 0.0 * step)
    )
    for size in (1, 3, 32, 1025):
        actual = nv.arange(start, step * size, step, dtype=float)
        assert np.signbit(actual[0]) == np.signbit(expected)


@pytest.mark.parametrize("limit", [2**18 - 1, 2**18, 2**18 + 1, 2**62, 2**63 - 1])
@pytest.mark.parametrize("reverse", [False, True])
def test_integer_coplanar_bounded_and_exact(limit, reverse):
    points = np.array(
        [
            [-limit, -limit, 0],
            [limit, -limit, 0],
            [limit, limit, 0],
            *([[1, 2, 0]] * 20),
            [0, -limit, 0],
        ],
        dtype=np.int64,
    )
    for z in (0, 1):
        points[-1, 2] = z
        values = nv.array(points)
        assert nv.coplanar(values[:, ::-1] if reverse else values) is (z == 0)
        # A late, out-of-range coordinate must retry with exact integer arithmetic.
        values[-1, 0] = -(2**63)
        assert nv.coplanar(values) is (z == 0)


@pytest.mark.parametrize("dtype", [bool, int, float])
@pytest.mark.parametrize("axis", [0, 1, -1])
def test_empty_mean_fills_every_group(dtype, axis):
    shape = (0, 17) if axis == 0 else (17, 0)
    with pytest.warns(RuntimeWarning, match="Mean of empty slice"):
        result = nv.mean(nv.empty(shape, dtype=dtype), axis=axis, keepdims=True)
    assert result.dtype is float
    assert result.shape == ((1, 17) if axis == 0 else (17, 1))
    assert np.isnan(result).all()


@pytest.mark.parametrize(
    "boundary", [0, 2**53 - 1, 2**53, 2**53 + 1, 2**63 - 1, -(2**63)]
)
@pytest.mark.parametrize("reverse", [True, False])
@pytest.mark.parametrize("scalar", [1, 1.0, 0.0, -0.0, float("nan")])
def test_logical_integer_float_guard(boundary, reverse, scalar):
    data = np.arange(-512, 513, dtype=np.int64)
    data[-1] = boundary
    a = nv.array(data)
    expected = np.logical_and(data, scalar)
    args = (scalar, a) if reverse else (a, scalar)
    np.testing.assert_array_equal(
        np.asarray(nv.logical_and(*args)), expected, strict=True
    )
    out = nv.zeros(data.shape, dtype=bool)
    assert nv.logical_and(*args, out=out) is out
    np.testing.assert_array_equal(np.asarray(out), expected, strict=True)
    np.testing.assert_array_equal(a, data)


def test_guard_benchmark_dtypes_and_reuse():
    from benchmarks import guard_cases

    assert len(list(guard_cases.cases())) == 32
    for label, size, *case in guard_cases.cases():
        expected, actual = guard_cases.pair(nv, size, *case)
        assert (
            ("out" in actual.keywords)
            == ("out" in expected.keywords)
            == label.startswith("Output reuse:")
        )


@pytest.mark.parametrize("value", [True, False, 0, -3, 2**53 + 1, 0.0, -0.0, 1.5, -2.5])
@pytest.mark.parametrize("kind", [float, bool, int])
@pytest.mark.parametrize("step", [1, 2, -3])
def test_scalar_assignment_cross_kind(kind, value, step):
    storage = nv.zeros((5, 33), dtype=kind)
    target = storage[::-1, ::step]
    expected = np.zeros(storage.shape, dtype=kind)
    expected[::-1, ::step] = kind(value)
    if (kind is bool) != (type(value) is bool):
        with pytest.raises(TypeError, match="bools"):
            target[...] = value
        assert not nv.any(storage)
        return
    target[...] = value
    assert storage.tobytes() == expected.tobytes()


def test_scalar_assignment_conversion_errors_and_hooks():
    target = nv.ones(7, dtype=int)
    for bad, error in [
        (float("inf"), OverflowError),
        (float("nan"), ValueError),
        (2**63, OverflowError),
    ]:
        with pytest.raises(error):
            target[:] = bad
        target[:0] = bad
        np.testing.assert_array_equal(target, 1)

    class Incrementing(int):
        count = 0

        def __int__(self):
            self.count += 1
            return self.count

    target[:] = Incrementing(3)
    # The value is converted once, and not again for each element.
    np.testing.assert_array_equal(target, 1)


@pytest.mark.parametrize("spacing", [2, 3, 5, 8])
@pytest.mark.parametrize("reverse", [True, False])
def test_divmod_strided_output_overlap(spacing, reverse):
    values = np.arange(-17, 19, dtype=np.int64).reshape(3, 12)
    target = nv.full((3, 12 * spacing), -101, dtype=int)
    first, second = target[:, ::spacing], target[:, 1::spacing]
    if reverse:
        second = second[:, ::-1]
    a, b = nv.divmod(nv.array(values), 3, out=(first, second))
    assert a is first and b is second
    np.testing.assert_array_equal(first, values // 3)
    np.testing.assert_array_equal(second, values % 3)
    if spacing > 2:
        np.testing.assert_array_equal(target[:, 2::spacing], -101)
    snapshot = target.tobytes()
    with pytest.raises(ValueError):
        nv.divmod(nv.array(values), 3, out=(first, first[::-1]))
    assert target.tobytes() == snapshot
