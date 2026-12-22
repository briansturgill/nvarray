"""Named sorted and interpolation input options over layouts and boundaries."""

from itertools import product
import math

import numpy as np
import pytest

import nvarray as nv
from tests.test_public_paths import ENTRIES, observe


def apis(names):
    return [api for api in sorted(ENTRIES) if api.rsplit(".", 1)[-1] in names]


@pytest.mark.parametrize("api", apis({"unique"}))
@pytest.mark.parametrize("dtype", (float, int, bool))
@pytest.mark.parametrize("owned", (True, False), ids=("owned", "borrowed"))
def test_unique_inputs(request, api, dtype, owned):
    for shape in ((17,), (3, 5), (2, 3, 5), (1, 2, 3, 5), (0, 3)):
        raw = (np.arange(math.prod(shape)).reshape(shape) % 5 - 2).astype(dtype)
        if dtype is float and raw.size:
            raw.flat[0] = float("nan")
        for layout in ("dense", "column", "reversed"):
            data = np.asfortranarray(raw) if layout == "column" else raw
            a = nv.asarray(data, copy=owned)
            if layout == "reversed":
                a, data = a[..., ::-2], data[..., ::-2]
            for axis in (None, 0):
                for index, inverse, counts in product((True, False), repeat=3):
                    options = dict(
                        axis=axis,
                        return_index=index,
                        return_inverse=inverse,
                        return_counts=counts,
                    )
                    expected = np.unique(data, **options)
                    result = observe(request, api, (a,), options)
                    if isinstance(expected, tuple):
                        assert len(result) == len(expected)
                        for x, y in zip(result, expected, strict=True):
                            np.testing.assert_array_equal(x, y, strict=True)
                    else:
                        np.testing.assert_array_equal(result, expected, strict=True)
    observe(request, api, (nv.arange(3),), {"axis": 1}, error=NotImplementedError)


@pytest.mark.parametrize("api", apis({"sort", "argsort"}))
@pytest.mark.parametrize("dtype", (float, int, bool))
@pytest.mark.parametrize("owned", (True, False), ids=("owned", "borrowed"))
def test_sort_inputs(request, api, dtype, owned):
    name = api.rsplit(".", 1)[-1]
    ref = getattr(np, name)
    for shape in ((17,), (3, 5), (2, 3, 5), (1, 2, 3, 5), (0, 3)):
        raw = (np.arange(math.prod(shape)).reshape(shape) % 5 - 2).astype(dtype)
        if dtype is float and raw.size:
            raw.flat[0] = float("nan")
        for layout in ("dense", "column", "reversed"):
            data = np.asfortranarray(raw) if layout == "column" else raw
            a = nv.asarray(data, copy=owned)
            if layout == "reversed":
                a, data = a[..., ::-2], data[..., ::-2]
            for axis in (None, *range(-a.ndim, a.ndim)):
                for options in ({"axis": axis, "kind": "stable"}, {"axis": axis}):
                    result = observe(request, api, (a,), options)
                    expected = ref(data, **options)
                    if name == "sort" or "kind" in options:
                        np.testing.assert_array_equal(result, expected, strict=True)
                    else:
                        # Equal values permit different valid index permutations.
                        sorted_data = np.sort(data, axis=axis)
                        selected = (
                            np.take(data, result)
                            if axis is None
                            else np.take_along_axis(data, np.asarray(result), axis=axis)
                        )
                        np.testing.assert_array_equal(
                            selected, sorted_data, strict=True
                        )
                np.testing.assert_array_equal(a, data, strict=True)
    observe(request, api, (nv.arange(3),), {"axis": 1}, error=ValueError)


@pytest.mark.parametrize("api", apis({"interp"}))
@pytest.mark.parametrize("dtype", (float, int, bool))
@pytest.mark.parametrize("owned", (True, False), ids=("owned", "borrowed"))
def test_interp_inputs(request, api, dtype, owned):
    for size in (1, 2, 17, 129):
        xp = np.arange(size * 2, dtype=float)[::2]
        fp = (np.arange(size * 2, dtype=float) % 7 - 3)[::-2]
        a, b = nv.asarray(xp, copy=owned), nv.asarray(fp, copy=owned)
        for shape in ((17,), (3, 5), (2, 3, 5), (1, 2, 3, 5), (0, 3)):
            raw = (np.arange(math.prod(shape)).reshape(shape) % 21 - 3).astype(dtype)[
                ..., ::-2
            ]
            q = nv.asarray(raw, copy=owned)
            for options in (
                {},
                {"left": -7.2},
                {"right": 8.7},
                {"left": -7.2, "right": 8.7},
                {"period": float(max(19, 2 * size + 1))},
            ):
                result = observe(request, api, (q, a, b), options)
                np.testing.assert_allclose(
                    result,
                    np.interp(raw, xp, fp, **options),
                    rtol=1e-14,
                    atol=1e-14,
                    strict=True,
                )
        actual = observe(request, api, (dtype(2), a, b), {})
        assert type(actual) is float and actual == pytest.approx(
            np.interp(dtype(2), xp, fp)
        )
    observe(request, api, ([1], [0, 1], [1]), {}, error=ValueError)
    observe(request, api, ([1], [], []), {}, error=ValueError)
    observe(request, api, ([1], [0, 1], [1, 2]), {"period": 0}, error=ValueError)


@pytest.mark.parametrize("api", apis({"interp"}))
def test_interp_periodic_duplicate_samples_stable(request, api):
    xp = np.arange(129, dtype=float) * 2
    fp = (np.arange(129, dtype=float) % 7) - 3
    query = np.arange(-40, 60, dtype=float) / 2
    period = 19.0
    points = xp % period
    order = np.argsort(points, kind="stable")
    points, values = points[order], fp[order]
    points = np.concatenate(([points[-1] - period], points, [points[0] + period]))
    values = np.concatenate(([values[-1]], values, [values[0]]))
    expected = np.interp(query % period, points, values)
    actual = observe(
        request,
        api,
        (nv.asarray(query), nv.asarray(xp), nv.asarray(fp)),
        {"period": period, "left": -99.0, "right": 99.0},
    )
    np.testing.assert_allclose(actual, expected, rtol=1e-14, atol=1e-14, strict=True)
