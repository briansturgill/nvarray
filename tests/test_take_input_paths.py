"""Named gather calls over index types, rank, mode, and ownership."""

import numpy as np
import pytest

import nvarray as nv
from tests.test_binary_input_paths import native_view
from tests.test_public_paths import ENTRIES, observe

APIS = [api for api in sorted(ENTRIES) if api.rsplit(".", 1)[-1] == "take"]


@pytest.mark.parametrize("api", APIS)
@pytest.mark.parametrize("dtype", (float, int, bool))
@pytest.mark.parametrize("owned", (True, False), ids=("owned", "borrowed"))
@pytest.mark.parametrize("mode", ("raise", "wrap", "clip"))
def test_take_inputs(request, api, dtype, owned, mode):
    for shape in ((17,), (3, 5), (2, 3, 5), (2, 1, 3, 5), (0, 3)):
        for layout in ("dense", "column", "reversed"):
            raw = (np.arange(np.prod(shape)).reshape(shape) % 7).astype(dtype)
            if layout == "column":
                raw = np.asfortranarray(raw)
            a = native_view(raw, owned)
            if layout == "reversed":
                a, raw = a[..., ::-2], raw[..., ::-2]
            for axis in (None, *range(-a.ndim, a.ndim)):
                n = raw.size if axis is None else raw.shape[axis]
                options = (
                    {"mode": mode} if axis is None else {"mode": mode, "axis": axis}
                )
                if n == 0:
                    observe(request, api, (a, 0), options, error=IndexError)
                    empty = nv.asarray([], dtype=int)
                    result = observe(request, api, (a, empty), options)
                    np.testing.assert_array_equal(
                        result,
                        np.take(raw, np.empty(0, dtype=int), **options),
                        strict=True,
                    )
                    continue
                values = [-n, n - 1, 0] if mode == "raise" else [-n - 2, n + 2, 0]
                indices = np.array(values * 2, dtype=int).reshape(2, 3)[:, ::-1]
                variants = [
                    (values, values),
                    (nv.asarray(indices.ravel()[::-2]), indices.ravel()[::-2]),
                    (0, 0),
                    (-1, -1),
                ]
                if a.ndim < 4 or axis is None:
                    variants.append((nv.asarray(indices), indices))
                if n > 1:
                    flags = np.array([True, False, True])
                    variants.append((nv.asarray(flags), flags))
                for index, ref_index in variants:
                    result = observe(request, api, (a, index), options)
                    expected = np.take(raw, ref_index, **options)
                    np.testing.assert_array_equal(result, expected, strict=True)
                    if expected.ndim == 0:
                        assert type(result) is dtype
                    elif expected.size:
                        assert not np.shares_memory(np.asarray(result), np.asarray(a))
                if mode == "raise":
                    observe(request, api, (a, n), options, error=IndexError)
    source = nv.arange(4, dtype=dtype)
    observe(request, api, (source, [1.1]), {}, error=TypeError)
    observe(request, api, (source, [1]), {"mode": "unknown"}, error=ValueError)
    observe(request, api, (source, [1]), {"axis": 1}, error=ValueError)
