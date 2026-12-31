"""Named cumulative and unary numeric paths, including integer and Boolean types."""

import math
import numpy as np
import pytest

import nvarray as nv
from bool_rule import refuses
from tests.test_public_paths import ENTRIES, observe


def apis(names):
    return [
        api
        for api in sorted(ENTRIES)
        if api.rsplit(".", 1)[-1] in names and not api.startswith("nvarray.nvarray.")
    ]


@pytest.mark.parametrize(
    "api", apis({"cumsum", "cumprod", "argwhere", "nonzero", "flatnonzero", "fabs"})
)
@pytest.mark.parametrize("dtype", (float, int, bool))
@pytest.mark.parametrize("owned", (True, False), ids=("owned", "borrowed"))
def test_remaining_numeric_inputs(request, api, dtype, owned):
    name = api.rsplit(".", 1)[-1]
    reference = getattr(np, name)
    for shape in ((17,), (3, 5), (2, 3, 5), (1, 2, 3, 5), (0, 3)):
        raw = (np.arange(math.prod(shape)).reshape(shape) % 3 - 1).astype(dtype)
        for layout in ("dense", "column", "reversed"):
            data = np.asfortranarray(raw) if layout == "column" else raw
            a = nv.asarray(data, copy=owned)
            if layout == "reversed":
                a, data = a[..., ::-2], data[..., ::-2]
            variants = ({},)
            if name in ("cumsum", "cumprod"):
                variants += tuple({"axis": ax} for ax in range(-a.ndim, a.ndim))
            for options in variants:
                if refuses(name, dtype):
                    observe(request, api, (a,), options, error=TypeError)
                    continue
                result = observe(request, api, (a,), options)
                expected = reference(
                    data.astype(float) if name == "fabs" else data, **options
                )
                if isinstance(expected, tuple):
                    for x, y in zip(result, expected, strict=True):
                        np.testing.assert_array_equal(x, y, strict=True)
                else:
                    np.testing.assert_array_equal(result, expected, strict=True)
    observe(request, api, ([[1, 2], [3]],), {}, error=ValueError)
    if name in ("cumsum", "cumprod"):
        observe(request, api, ([1, 2],), {"axis": 1}, error=ValueError)


@pytest.mark.parametrize("api", apis({"round", "around"}))
@pytest.mark.parametrize("dtype", (float, int, bool))
@pytest.mark.parametrize("owned", (True, False), ids=("owned", "borrowed"))
def test_round_inputs(request, api, dtype, owned):
    for shape in ((17,), (3, 5), (2, 3, 5), (1, 2, 3, 5), (0, 3)):
        raw = ((np.arange(math.prod(shape)).reshape(shape) % 17 - 8) / 2).astype(dtype)
        for layout in ("dense", "column", "reversed"):
            data = np.asfortranarray(raw) if layout == "column" else raw
            a = nv.asarray(data, copy=owned)
            if layout == "reversed":
                a, data = a[..., ::-2], data[..., ::-2]
            for decimals in (-2, -1, 0, 1, 3):
                options = {"decimals": decimals}
                if dtype is bool:
                    observe(request, api, (a,), options, error=TypeError)
                    continue
                result = observe(request, api, (a,), options)
                expected = np.round(data, decimals)
                np.testing.assert_array_equal(result, expected, strict=True)
    observe(request, api, ([1, 2],), {"decimals": 1.5}, error=TypeError)
