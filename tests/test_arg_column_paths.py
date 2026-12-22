"""Index reductions across columns, including first ties and NaN fallback."""

import warnings

import numpy as np
import pytest

import nvarray as nv


@pytest.mark.parametrize("name", ("argmax", "argmin"))
@pytest.mark.parametrize("rows", (31, 63, 64, 65, 129, 512))
@pytest.mark.parametrize("width", (2, 3, 4, 8, 9, 16, 17, 32, 64, 128, 129))
@pytest.mark.parametrize("layout", ("packed", "stepped", "reversed", "column"))
def test_column_arg_indices(name, rows, width, layout):
    values = (
        np.arange(rows * width, dtype=np.int64).reshape(rows, width) % 13 - 6
    ).astype(float)
    for special in (False, True):
        raw = values.copy()
        if special:
            raw[:, 0] = 0
            raw[::2, 0] = -0.0
            raw[rows // 2, -1] = np.nan
            raw[-1, -1] = np.nan
            if width > 2:
                raw[rows // 3, 1] = np.inf
                raw[rows // 2, 1] = -np.inf
                raw[rows // 2, 2] = np.nextafter(0.0, 1.0)
        if layout == "column":
            raw = np.asfortranarray(raw)
        elif layout == "stepped":
            raw = np.repeat(raw, 2, axis=1)[:, ::2]
        elif layout == "reversed":
            raw = raw[::-1, ::-1]
        a = nv.asarray(raw, copy=False)
        with warnings.catch_warnings(), np.errstate(all="ignore"):
            warnings.simplefilter("ignore", RuntimeWarning)
            expected = getattr(np, name)(raw, axis=0)
            operation = getattr(nv, name)
            np.testing.assert_array_equal(operation(a, axis=0), expected, strict=True)
            np.testing.assert_array_equal(
                operation(a, axis=-2, keepdims=True),
                expected.reshape(1, width),
                strict=True,
            )
            backing = nv.full(width * 2 + 1, -1, dtype=int)
            target = backing[1::2]
            assert operation(a, axis=0, out=target) is target
            np.testing.assert_array_equal(target, expected, strict=True)
            np.testing.assert_array_equal(np.asarray(backing)[::2], -1)
