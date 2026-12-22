"""Exercise clip's independent bound spellings and broadcasted typed inputs."""

from itertools import product

import numpy as np
import pytest

import nvarray as nv
from tests.test_binary_input_paths import native_view
from tests.test_public_paths import ENTRIES, observe

APIS = [api for api in sorted(ENTRIES) if api.rsplit(".", 1)[-1] == "clip"]


@pytest.mark.parametrize("api", APIS)
@pytest.mark.parametrize(
    "dtype,bound_dtype", list(product((float, int, bool), repeat=2))
)
@pytest.mark.parametrize("owned", (True, False), ids=("owned", "borrowed"))
def test_clip_inputs(request, api, dtype, bound_dtype, owned):
    for shape in ((17,), (3, 5), (2, 3, 5), (2, 1, 3, 5), (0, 3)):
        for layout in ("dense", "column", "reversed"):
            raw = (np.arange(np.prod(shape)).reshape(shape) % 7 - 3).astype(dtype)
            if layout == "column":
                raw = np.asfortranarray(raw)
            a = native_view(raw, owned)
            if layout == "reversed":
                a, raw = a[..., ::-2], raw[..., ::-2]
            lower = (np.arange(a.shape[-1]) - 1).astype(bound_dtype)
            upper = (np.arange(a.shape[-1]) + 1).astype(bound_dtype)
            lo, hi = nv.asarray(lower), nv.asarray(upper)
            for x, y, ref_x, ref_y in (
                (bound_dtype(-1), bound_dtype(1), bound_dtype(-1), bound_dtype(1)),
                (lo, hi, lower, upper),
                (None, hi, None, upper),
                (lo, None, lower, None),
                (bound_dtype(2), bound_dtype(1), bound_dtype(2), bound_dtype(1)),
                (lo, bound_dtype(1), lower, bound_dtype(1)),
            ):
                expected = np.clip(raw, ref_x, ref_y)
                for args, options in (
                    ((a, x, y), {}),
                    ((a,), {"min": x, "max": y}),
                    ((a, x), {"max": y}),
                    ((a,), {"min": x, "maximum_value": y}),
                ):
                    result = observe(request, api, args, options)
                    np.testing.assert_array_equal(result, expected, strict=True)
    source = nv.asarray([1, 2, 3])
    observe(request, api, (source, None, None), {}, error=ValueError)
    observe(request, api, (source, 0, 2), {"min": 1}, error=TypeError)
    observe(request, api, (source, 0, 2), {"max": 1}, error=TypeError)
    observe(request, api, (source, nv.ones(2), 3), {}, error=ValueError)
    for lower, upper in ((None, 2), (0, None)):
        options = {"max": upper} if lower is None else {"min": lower}
        actual = observe(request, api, (source,), options)
        np.testing.assert_array_equal(
            actual, np.clip([1, 2, 3], lower, upper), strict=True
        )
