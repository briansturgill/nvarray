"""Use real zero-stride views through every named elementwise operation."""

from itertools import product
import warnings

import numpy as np
import pytest

import nvarray as nv
from tests.test_public_paths import ENTRIES, observe
from tests.test_binary_input_paths import APIS as BINARY, reference_call, assert_result
from tests.test_unary_input_paths import APIS as UNARY, reference as unary_reference


def cases(dtype):
    for shape, base_shape in (
        ((17,), (1,)),
        ((5, 17), (5, 1)),
        ((3, 4, 7), (1, 4, 1)),
        ((2, 3, 4, 5), (2, 1, 4, 1)),
        ((0, 3), (1, 3)),
    ):
        raw = (
            np.arange(np.prod(base_shape), dtype=np.int64).reshape(base_shape) % 3 + 1
        ).astype(dtype)
        if dtype is bool:
            raw = np.arange(raw.size).reshape(base_shape) % 2 == 0
        source = nv.asarray(raw, copy=True)
        if len(shape) > 1:
            raw, source = raw[::-1], source[::-1]
        source, raw = nv.broadcast_to(source, shape), np.broadcast_to(raw, shape)
        assert source.shape == shape and source.strides == raw.strides
        if source.size:
            assert 0 in source.strides
        yield source, raw


def verify(request, api, args, expected):
    actual = observe(request, api, args, {})
    assert_result(actual, expected)
    if "out" not in ENTRIES[api][2].parameters:
        return
    results = actual if isinstance(actual, tuple) else (actual,)
    for stepped in (False, True):
        targets = []
        for value in results:
            shape = (
                (*value.shape[:-1], 2 * value.shape[-1] + 1) if stepped else value.shape
            )
            backing = nv.full(shape, 1, dtype=value.dtype)
            target = backing[..., 1::2] if stepped else backing
            targets.append((backing, target))
        out = (
            tuple(t[1] for t in targets) if isinstance(actual, tuple) else targets[0][1]
        )
        returned = observe(request, api, args, {"out": out})
        parts = returned if isinstance(returned, tuple) else (returned,)
        assert all(x is t[1] for x, t in zip(parts, targets, strict=True))
        assert_result(returned, expected)
        if stepped:
            for backing, _ in targets:
                np.testing.assert_array_equal(np.asarray(backing)[..., ::2], 1)


@pytest.mark.parametrize("api", BINARY)
@pytest.mark.parametrize(
    "left_dtype,right_dtype", list(product((float, int, bool), repeat=2))
)
def test_binary_zero_stride_inputs(request, api, left_dtype, right_dtype):
    name = api.rsplit(".", 1)[-1]
    with warnings.catch_warnings(), np.errstate(all="ignore"):
        warnings.simplefilter("ignore", RuntimeWarning)
        for (a, left), (b, right) in zip(
            cases(left_dtype), cases(right_dtype), strict=True
        ):
            for args, refs in (
                ((a, b), (left, right)),
                ((b, a), (right, left)),
                ((a, right_dtype(2)), (left, right_dtype(2))),
                ((left_dtype(2), b), (left_dtype(2), right)),
            ):
                try:
                    expected = reference_call(name, refs)
                except TypeError:
                    observe(request, api, args, {}, error=TypeError)
                    continue
                verify(request, api, args, expected)


@pytest.mark.parametrize("api", UNARY)
@pytest.mark.parametrize("dtype", (float, int, bool))
def test_unary_zero_stride_input(request, api, dtype):
    name = api.rsplit(".", 1)[-1]
    with warnings.catch_warnings(), np.errstate(all="ignore"):
        warnings.simplefilter("ignore", RuntimeWarning)
        for source, raw in cases(dtype):
            try:
                expected = unary_reference(name, raw, dtype)
            except TypeError:
                observe(request, api, (source,), {}, error=TypeError)
                continue
            verify(request, api, (source,), expected)
