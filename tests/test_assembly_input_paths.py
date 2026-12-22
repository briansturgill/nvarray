"""Named assembly operations across input counts, layouts and storage types."""

import numpy as np
import pytest

import nvarray as nv
from tests.test_binary_input_paths import native_view
from tests.test_public_paths import ENTRIES, observe

NAMES = {"concatenate", "stack", "vstack", "hstack", "column_stack"}
APIS = [api for api in sorted(ENTRIES) if api.rsplit(".", 1)[-1] in NAMES]


@pytest.mark.parametrize("api", APIS)
@pytest.mark.parametrize("dtype", (float, int, bool))
@pytest.mark.parametrize(
    "owned", (True, False, None), ids=("owned", "borrowed", "readonly")
)
def test_assembly_inputs(request, api, dtype, owned):
    name = api.rsplit(".", 1)[-1]
    reference = getattr(np, name)
    for shape in ((17,), (3, 5), (2, 3, 5), (0, 3)):
        for layout in ("dense", "stepped", "column"):
            raw = (np.arange(np.prod(shape)).reshape(shape) % 7 - 3).astype(dtype)
            if layout == "column":
                raw = np.asfortranarray(raw)
            if owned is None:
                raw.setflags(write=False)
            a = native_view(raw, owned is True)
            if layout == "stepped":
                raw, a = raw[..., ::-2], a[..., ::-2]
            for count in (1, 2, 4):
                expected_args = [
                    raw if i % 2 == 0 else raw[..., ::-1] for i in range(count)
                ]
                args = [a if i % 2 == 0 else a[..., ::-1] for i in range(count)]
                variants = ({},)
                if name in ("stack", "concatenate"):
                    rank = raw.ndim + (name == "stack")
                    variants += tuple({"axis": ax} for ax in range(-rank, rank))
                for options in variants:
                    expected = reference(expected_args, **options)
                    actual = observe(request, api, (args,), options)
                    np.testing.assert_array_equal(actual, expected, strict=True)
                    assert actual.dtype is dtype
                    if actual.size:
                        assert not np.shares_memory(np.asarray(actual), np.asarray(a))
    if name == "concatenate":
        expected = reference([[1, 2], [3.5, 4.5]], axis=None)
        actual = observe(request, api, ([[1, 2], [3.5, 4.5]],), {"axis": None})
        np.testing.assert_array_equal(actual, expected, strict=True)
    else:
        expected = reference([[1, 2], [3.5, 4.5]])
        actual = observe(request, api, ([[1, 2], [3.5, 4.5]],), {})
        np.testing.assert_array_equal(actual, expected, strict=True)
    observe(request, api, ([],), {}, error=ValueError)
    observe(request, api, ([nv.ones((2, 2)), nv.ones((3, 3))],), {}, error=ValueError)
