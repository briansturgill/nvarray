"""Cover the standalone selection operation across shapes and all input types."""

from itertools import product
import warnings

import numpy as np
import pytest

import nvarray as nv
from tests.test_public_paths import ENTRIES, observe

APIS = [api for api in ENTRIES if api.rsplit(".", 1)[-1] == "where"]


def values(shape, dtype):
    raw = (np.arange(np.prod(shape)).reshape(shape) % 5 - 2).astype(dtype)
    return raw / 3 if dtype is float else raw


def mask_values(shape, dtype):
    raw = (np.arange(np.prod(shape)).reshape(shape) % 3 - 1).astype(dtype)
    if dtype is float and raw.size:
        raw.flat[-1] = np.nan
    return raw


def source_pair(shape, dtype, layout):
    raw = values(shape, dtype)
    if layout == "column":
        raw = np.asfortranarray(raw)
    source = nv.asarray(raw, copy=False)
    if layout == "reversed":
        raw, source = (
            raw[(slice(None, None, -1),) * len(shape)],
            source[(slice(None, None, -1),) * len(shape)],
        )
    elif layout == "stepped":
        raw, source = raw[..., ::2], source[..., ::2]
    return source, raw


def check(request, api, args, refs):
    expected = np.where(*refs)
    actual = observe(request, api, args, {})
    if expected.ndim == 0:
        assert type(actual) is {"f": float, "i": int, "b": bool}[expected.dtype.kind]
    np.testing.assert_array_equal(actual, expected, strict=True)


@pytest.mark.parametrize("api", APIS)
@pytest.mark.parametrize(
    "condition_dtype,left_dtype,right_dtype",
    list(product((float, int, bool), repeat=3)),
)
def test_where_input_layouts(request, api, condition_dtype, left_dtype, right_dtype):
    if (left_dtype is bool) != (right_dtype is bool):
        pytest.skip("bools and numbers don't mix")
    with warnings.catch_warnings(), np.errstate(all="ignore"):
        warnings.simplefilter("ignore", RuntimeWarning)
        for shape, layout in (
            ((17,), "dense"),
            ((129, 9), "stepped"),
            ((129, 3, 5), "column"),
            ((2, 3, 4, 5), "reversed"),
            ((0, 5), "dense"),
        ):
            a, left = source_pair(shape, left_dtype, layout)
            b, right = source_pair(shape, right_dtype, layout)
            for mask_shape in ((left.shape[-1],), left.shape, (1,) * left.ndim):
                condition = mask_values(mask_shape, condition_dtype)
                c = nv.asarray(condition, copy=False)
                for args, refs in (
                    ((c, a, b), (condition, left, right)),
                    ((c, a, right_dtype(2)), (condition, left, right_dtype(2))),
                    ((c, left_dtype(2), b), (condition, left_dtype(2), right)),
                    (
                        (c, a, nv.asarray([right_dtype(2)])),
                        (condition, left, np.asarray([right_dtype(2)])),
                    ),
                    (
                        (c, nv.asarray([left_dtype(2)]), b),
                        (condition, np.asarray([left_dtype(2)]), right),
                    ),
                ):
                    check(request, api, args, refs)
        check(
            request,
            api,
            (condition_dtype(1), left_dtype(1), right_dtype(2)),
            (condition_dtype(1), left_dtype(1), right_dtype(2)),
        )
        mask = np.array([0, 1, 0], dtype=condition_dtype)
        c = nv.asarray(mask)
        actual = observe(request, api, (c,), {})
        for a, b in zip(actual, np.where(mask), strict=True):
            np.testing.assert_array_equal(a, b, strict=True)
        observe(request, api, (c, 1), {}, error=ValueError)
        observe(request, api, (c,), {"y": 1}, error=ValueError)
        observe(request, api, (object(), 1, 2), {}, error=TypeError)
        observe(request, api, (c, object(), 2), {}, error=TypeError)
        observe(request, api, (c, 1, object()), {}, error=TypeError)
        observe(request, api, (c, nv.asarray([1, 2]), 1), {}, error=ValueError)


@pytest.mark.parametrize("api", APIS)
@pytest.mark.parametrize("reverse", (False, True))
def test_where_repeated_mask_preserves_floats(request, api, reverse):
    words = np.resize(
        np.array(
            [
                0,
                0x8000000000000000,
                0x7FF8000000000000,
                0x7FF8000000000000,
                0x3FF0000000000000,
            ],
            np.uint64,
        ),
        (129, 7),
    )
    raw = words.view(np.float64)
    mask = np.array([0, 2, 1, 0, 255, 0, 128], dtype=np.uint8)
    c = nv.asarray(mask.view(bool), copy=False)
    a = nv.asarray(np.asfortranarray(raw), copy=False)
    if reverse:
        words, a = words[::-1, ::-1], a[::-1, ::-1]
    scalar_bits = np.uint64(0x7FF8000000000000)
    scalar = float(scalar_bits.view(np.float64))
    for args, expected in (
        ((c, a, scalar), np.where(mask != 0, words, scalar_bits)),
        ((c, scalar, a), np.where(mask != 0, scalar_bits, words)),
    ):
        result = observe(request, api, args, {})
        assert result.tobytes() == expected.tobytes()
