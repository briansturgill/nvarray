"""Check each public linspace spelling, including the default scalar kernel."""

import numpy as np
import pytest

import nvarray as nv
from tests.test_public_paths import ENTRIES, observe

APIS = [api for api in sorted(ENTRIES) if api.rsplit(".", 1)[-1] == "linspace"]


@pytest.mark.parametrize("api", APIS)
@pytest.mark.parametrize(
    "start,stop",
    [
        (0.0, 1e-323),
        (0.0, 5e-324),
        (1e-323, 0.0),
        (-0.0, -0.0),
        (-0.0, 0.0),
        (1.0, float("inf")),
        (float("inf"), 2.0),
        (float("nan"), 1.0),
        (-1e308, 1e308),
    ],
)
@pytest.mark.parametrize("num", (None, 0, 1, 2, 10))
def test_linspace_default_scalar(request, api, start, stop, num):
    args = (start, stop) if num is None else (start, stop, num)
    with np.errstate(all="ignore"):
        expected = np.linspace(*args)
        actual = observe(request, api, args, {})
        np.testing.assert_array_equal(actual, expected, strict=True)
        zero = expected == 0
        np.testing.assert_array_equal(
            np.signbit(np.asarray(actual)[zero]), np.signbit(expected[zero])
        )
        general, step = observe(request, api, args, {"retstep": True})
        np.testing.assert_array_equal(general, expected, strict=True)
        np.testing.assert_array_equal(
            np.signbit(np.asarray(general)[zero]), np.signbit(expected[zero])
        )
        _, expected_step = np.linspace(*args, retstep=True)
        np.testing.assert_array_equal(step, expected_step)


@pytest.mark.parametrize("api", APIS)
@pytest.mark.parametrize("dtype", (float, int, bool))
@pytest.mark.parametrize("endpoint", (True, False))
def test_linspace_broadcast_inputs(request, api, dtype, endpoint):
    for shape in ((3,), (2, 3), (2, 1, 3), (0, 3)):
        left = np.arange(np.prod(shape)).reshape(shape)[..., ::-1]
        right = np.arange(shape[-1], dtype=float) + 0.25
        a, b = nv.asarray(left), nv.asarray(right)
        for start, stop, expected_start, expected_stop in (
            (a, b, left, right),
            (a, 3.5, left, 3.5),
            (2, b, 2, right),
        ):
            rank = max(np.ndim(expected_start), np.ndim(expected_stop))
            for axis in (0, -1, rank):
                for num in (0, 1, 2, 17):
                    options = dict(
                        num=num, endpoint=endpoint, retstep=True, axis=axis, dtype=dtype
                    )
                    expected, expected_step = np.linspace(
                        expected_start, expected_stop, **options
                    )
                    actual, step = observe(request, api, (start, stop), options)
                    np.testing.assert_allclose(
                        actual, expected, rtol=1e-14, atol=1e-14, strict=True
                    )
                    np.testing.assert_allclose(
                        step, expected_step, rtol=1e-14, atol=1e-14
                    )
    observe(request, api, (0, 1), {"num": -1}, error=ValueError)
    observe(request, api, (0, 1), {"axis": 1}, error=ValueError)
    observe(request, api, ([1, 2], [1, 2, 3]), {}, error=ValueError)
