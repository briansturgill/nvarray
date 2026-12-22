"""Check column-major worker tails against the serial kernel and NumPy."""

import ctypes
import gc
import platform
import sys
import warnings

import nvarray as nv
import numpy as np
import pytest


@pytest.mark.parametrize("name", ("floor", "sqrt"))
@pytest.mark.parametrize("tail", range(8))
@pytest.mark.parametrize("reuse", (False, True))
@pytest.mark.parametrize(
    "kind", ("regular", "zero", "quiet", "signal", "subnormal", "negative")
)
def test_packed_tail(name, tail, reuse, kind):
    if platform.machine().lower() not in (
        "arm64",
        "aarch64",
        "amd64",
        "x86_64",
    ) or sys.platform not in (
        "win32",
        "darwin",
        "linux",
    ):
        pytest.skip("requires a known floating-point exception mask")
    env = ctypes.CDLL("ucrtbase.dll" if sys.platform == "win32" else None)
    flags = 61 if sys.platform == "linux" and platform.machine() == "x86_64" else 31
    previous = (ctypes.c_uint64 * 8)()
    assert env.fegetenv(ctypes.byref(previous)) == 0
    data = np.arange(129 * (256 + tail)).reshape(129, -1) % 37 * 0.25
    data[::13, ::17] = -0.0
    data[-1, -9] = np.inf
    if kind != "regular":
        data.view(np.uint64)[-1, -1] = {
            "zero": 0x8000000000000000,
            "quiet": 0x7FF8000000004567,
            "signal": 0x7FF0000000001234,
            "negative": 0xC010000000000000,
            "subnormal": 1,
        }[kind]
    with np.errstate(all="ignore"):
        expected = getattr(np, name)(data.T)
    packed = nv.asarray(data, copy=True)
    source = packed.T
    storage = nv.full(data.shape, -19.5)
    target = storage.T if reuse else None
    op = getattr(nv, name)
    warmed = nv.full(32768, 0.5)
    for _ in range(8):
        nv.isfinite(warmed)
    enabled = gc.isenabled()
    gc.disable()
    try:
        with warnings.catch_warnings(record=True) as recorded:
            warnings.simplefilter("always")
            assert env.feclearexcept(flags) == 0
            reference = op(packed)
            status = env.fetestexcept(flags)
            raw = reference.T.tobytes()
            warnings_expected = [(w.category, str(w.message)) for w in recorded]
            for _ in range(4):
                recorded.clear()
                assert env.feclearexcept(flags) == 0
                actual = op(source, out=target, order="K")
                actual_status = env.fetestexcept(flags)
                assert actual_status == status
                assert [
                    (w.category, str(w.message)) for w in recorded
                ] == warnings_expected
                assert actual.tobytes() == raw
                assert actual.strides == expected.strides
                if reuse:
                    assert actual is target
        np.testing.assert_array_equal(actual, expected, strict=True)
        assert packed.tobytes() == data.tobytes()
    finally:
        assert env.fesetenv(ctypes.byref(previous)) == 0
        if enabled:
            gc.enable()
