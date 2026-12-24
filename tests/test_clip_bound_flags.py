"""Regression cases for quiet comparisons and dense clipped views."""

import ctypes
import gc
import sys

import numpy as np
import pytest

import nvarray as nv


def clipped(a, low, high, out=None, *, invalid=False):
    env = ctypes.CDLL("ucrtbase.dll" if sys.platform == "win32" else None)
    saved = (ctypes.c_uint64 * 64)()
    mask = 16 if sys.platform == "win32" else 1
    active = gc.isenabled()
    gc.disable()
    try:
        assert env.fegetenv(ctypes.byref(saved)) == 0
        try:
            assert env.feclearexcept(mask) == 0
            result = nv.clip(a, low, high, out=out)
            observed = env.fetestexcept(mask)
        finally:
            assert env.fesetenv(ctypes.byref(saved)) == 0
    finally:
        if active:
            gc.enable()
    assert observed == (mask if invalid else 0)
    return result


@pytest.mark.parametrize("step", [1, -1, 2, -2])
@pytest.mark.parametrize("count", [1, 7, 16, 33, 257, 1025])
@pytest.mark.parametrize("signaling", [True, False])
def test_bound_preserves_nan_bits(step, count, signaling):
    bits = np.resize(
        np.array(
            [
                0x7FF8000000000123,
                0x8000000000000000,
                0,
                0xC020000000000000,
                0x4020000000000000,
                0xFFF8000000004321,
            ],
            dtype=np.uint64,
        ),
        count * abs(step),
    )
    first = 0 if step > 0 else -1
    bits[first] = 0xFFF0000000003210 if signaling else 0xFFF8000000003210
    base = nv.array(bits.view(float))
    a = base[::step]
    original = bits[::step]
    mask = (original & 0x7FFFFFFFFFFFFFFF) > 0x7FF0000000000000
    lower = 0x7FF800000000AA01
    upper = 0xFFF800000000BB02
    lo, hi = map(float, np.array([lower, upper], dtype=np.uint64).view(float))
    for x, y, value in (
        (lo, None, lower),
        (None, hi, upper),
        (lo, hi, lower),
        (-1.0, hi, upper),
        (lo, 1.0, lower),
    ):
        got = clipped(a, x, y, invalid=signaling)
        assert got.tobytes() == np.where(mask, original, np.uint64(value)).tobytes()
    assert base.tobytes() == bits.tobytes()


@pytest.mark.parametrize(
    "rows,width",
    [(21, 3), (8, 8), (13, 5), (171, 3), (257, 3), (1, 513), (33, 17), (9, 64)],
)
@pytest.mark.parametrize("steps", [(1, -1), (-1, 1), (-1, -1), (1, 1)])
@pytest.mark.parametrize(
    "mode",
    [
        "scalar",
        "row",
        "mixed",
        "quiet-row",
        "quiet-input",
        "zeros",
        "clean-zeros",
        "inverted",
    ],
)
def test_dense_clip_direction_and_alias(rows, width, steps, mode):
    values = np.resize(
        np.array([-np.inf, -3.0, -1.0, -0.0, 0.0, 1.0, 2.0, 4.0, np.inf]), (rows, width)
    )
    if mode in ("quiet-input", "zeros"):
        values.view(np.uint64)[-1, -1] = 0xFFF8000000000066
    rs, cs = steps
    x = values[::rs, ::cs]
    if mode == "scalar":
        lo, hi = -1.0, 2.0
    elif mode == "inverted":
        lo, hi = 2.0, -1.0
    elif mode in ("zeros", "clean-zeros"):
        lo, hi = -0.0, 0.0
    else:
        hi = np.resize(np.array([1.0, 2.0, 3.0]), width)
        lo = -hi
        if mode == "mixed":
            lo = lo.astype(np.int64)
        elif mode == "quiet-row":
            hi[::3] = np.nan
    expected = np.clip(x, lo, hi)
    if mode == "zeros" or (mode == "clean-zeros" and not x.flags.c_contiguous):
        expected = x.copy()
        expected[x <= lo] = lo
        expected[expected >= hi] = hi
    array = nv.array(values)
    a = array[::rs, ::cs]
    bounds = tuple(nv.array(v) if isinstance(v, np.ndarray) else v for v in (lo, hi))
    actual = clipped(a, *bounds)
    np.testing.assert_array_equal(actual, expected, strict=True)
    assert array.tobytes() == values.tobytes()
    if mode == "zeros" or (mode == "clean-zeros" and not x.flags.c_contiguous):
        assert actual.tobytes() == expected.tobytes()
    dst = array[:, ::-1]
    result = clipped(a, *bounds, out=dst)
    assert result is dst
    np.testing.assert_array_equal(dst, expected, strict=True)
    assert dst.tobytes() == actual.tobytes()


@pytest.mark.parametrize(
    "lo,hi", [(-1.0, None), (None, 1.0), (-np.inf, np.inf), (-1.0, 1.0)]
)
@pytest.mark.parametrize("step", [-3, 2, 1, -1])
@pytest.mark.parametrize("signaling", [True, False])
def test_clip_one_sided_nan_payload(lo, hi, step, signaling):
    values = np.resize(np.array([-np.inf, -2.0, 0.0, 2.0, np.inf]), (13, 103))
    view = values[::2, ::step]
    expected = np.clip(view, lo, hi)
    bits = 0xFFF0000000001FED if signaling else 0xFFF8000000001FED
    view.view(np.uint64)[-1, -1] = bits
    expected.view(np.uint64)[-1, -1] = bits
    a = nv.array(values)[::2, ::step]
    result = clipped(a, lo, hi, invalid=signaling)
    assert result.tobytes() == expected.tobytes()
    assert a.tobytes() == view.tobytes()


@pytest.mark.parametrize("step", [1, -1, 2, -2])
def test_clip_large_integer_row_bounds(step):
    start = 2**60
    values = np.arange(start, start + 1024, dtype=np.int64).reshape(32, 32)
    lo = values[3, ::step]
    hi = values[24, ::step]
    expected = np.clip(values[::-1, ::step], lo, hi)
    base = nv.array(values)
    x = base[::-1, ::step]
    dst = base[:, ::step]
    args = base[3, ::step], base[24, ::step]
    for _ in range(2):
        assert clipped(x, *args, out=dst) is dst
        np.testing.assert_array_equal(dst, expected, strict=True)
        expected = np.clip(expected[::-1], expected[3], expected[24])


@pytest.mark.parametrize("width", [2, 3, 7, 16, 255, 256, 511, 512, 513])
@pytest.mark.parametrize("which", ["lower", "upper", "both", "input", "all"])
@pytest.mark.parametrize("signaling", [False, True])
def test_repeated_clip_nan_columns(width, which, signaling):
    rows = (1024 + width - 1) // width
    x = np.resize(np.array([-np.inf, -4.0, -0.0, 0.0, 4.0, np.inf]), (rows, width))
    low = np.full(width, -1.0)
    high = np.full(width, 2.0)
    expected = np.clip(x, low, high)
    columns = slice(None) if which == "all" else slice(1, None, 3)
    first = 0x7FF0000000001234 if signaling else 0x7FF8000000001234
    second = 0xFFF000000000ABCD if signaling else 0xFFF800000000ABCD
    if which != "lower":
        high.view(np.uint64)[columns] = second
        expected.view(np.uint64)[:, columns] = second
    if which != "upper":
        low.view(np.uint64)[columns] = first
        expected.view(np.uint64)[:, columns] = first
    if which == "input":
        x.view(np.uint64)[-1, 1] = 0xFFF800000000FADE
        expected.view(np.uint64)[-1, 1] = 0xFFF800000000FADE
    a, lo, hi = map(nv.array, (x, low, high))
    got = clipped(a, lo, hi, invalid=signaling)
    assert got.tobytes() == expected.tobytes()
    assert a.tobytes() == x.tobytes()
    assert lo.tobytes() == low.tobytes()
    assert hi.tobytes() == high.tobytes()
