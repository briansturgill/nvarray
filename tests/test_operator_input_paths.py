"""Named operator descriptors across types, shapes and storage ownership."""

from itertools import product
import warnings

import numpy as np
import pytest

import nvarray as nv
from bool_rule import refuses
from tests.test_binary_input_paths import array_cases, assert_result
from tests.test_public_paths import ENTRIES, observe

OPERATIONS = {
    "add": "add",
    "sub": "subtract",
    "mul": "multiply",
    "truediv": "divide",
    "floordiv": "floor_divide",
    "mod": "remainder",
    "divmod": "divmod",
    "pow": "power",
    "and": "bitwise_and",
    "or": "bitwise_or",
    "xor": "bitwise_xor",
    "lshift": "left_shift",
    "rshift": "right_shift",
    "lt": "less",
    "le": "less_equal",
    "eq": "equal",
    "ne": "not_equal",
    "gt": "greater",
    "ge": "greater_equal",
}
REFLECTED = {
    "add",
    "sub",
    "mul",
    "truediv",
    "floordiv",
    "mod",
    "divmod",
    "pow",
    "and",
    "or",
    "xor",
    "lshift",
    "rshift",
}
APIS = (
    [f"nvarray.nvarray.__{op}__" for op in OPERATIONS]
    + [f"nvarray.nvarray.__r{op}__" for op in sorted(REFLECTED)]
)
assert all(api in ENTRIES for api in APIS)


@pytest.mark.parametrize("api", APIS)
@pytest.mark.parametrize(
    "left_dtype,right_dtype", list(product((float, int, bool), repeat=2))
)
@pytest.mark.parametrize("owned", (True, False), ids=("owned", "borrowed"))
def test_binary_operator_inputs(request, api, left_dtype, right_dtype, owned):
    descriptor = api.rsplit(".", 1)[-1]
    tag = descriptor[2:-2]
    op = tag[1:] if tag.startswith("r") and tag not in OPERATIONS else tag
    ref = getattr(np.ndarray, descriptor)
    with warnings.catch_warnings(), np.errstate(all="ignore"):
        warnings.simplefilter("ignore", RuntimeWarning)
        for native, expected in array_cases(
            left_dtype, right_dtype, OPERATIONS[op], owned
        ):
            if not isinstance(native[0], nv.nvarray):
                native = native[::-1]
                expected = expected[::-1]
            refused = refuses(op, left_dtype, right_dtype)
            try:
                answer = ref(*expected)
            except TypeError:
                refused = True
            if refused:
                observe(request, api, native, {}, error=TypeError)
                continue
            actual = observe(request, api, native, {})
            if answer is NotImplemented:
                assert actual is NotImplemented
            else:
                assert_result(actual, answer)
        source = nv.asarray([1, 2, 3])
        observe(request, api, (source, object()), {}, error=TypeError)
        a, b = nv.zeros((2, 3), dtype=int), nv.zeros((4, 2), dtype=int)
        observe(request, api, (a, b), {}, error=ValueError)


INPLACE = [
    f"nvarray.nvarray.__i{op}__"
    for op in OPERATIONS
    if f"nvarray.nvarray.__i{op}__" in ENTRIES
]


@pytest.mark.parametrize("api", INPLACE)
@pytest.mark.parametrize("dtype", (float, int, bool))
@pytest.mark.parametrize("step", (-2, 1, 2))
def test_inplace_independent_borrowed_overlap(request, api, dtype, step):
    descriptor = api.rsplit(".", 1)[-1]
    reference = getattr(np.ndarray, descriptor)
    for shape in ((17,), (3, 5, 3)):
        count = int(np.prod(shape))
        raw = (np.arange((count + 2) * abs(step)) % 3 + 1).astype(dtype)
        expected = raw.copy()
        left_raw, right_raw = raw[::step][1:-1].reshape(shape), raw[::step][
            :-2
        ].reshape(shape)
        left_ref, right_ref = expected[::step][1:-1].reshape(shape), expected[::step][
            :-2
        ].reshape(shape)
        assert np.shares_memory(left_raw, right_raw)
        left, right = nv.asarray(left_raw, copy=False), nv.asarray(
            right_raw, copy=False
        )
        saved = raw.copy()
        with warnings.catch_warnings(), np.errstate(all="ignore"):
            warnings.simplefilter("ignore", RuntimeWarning)
            refused = refuses(descriptor, dtype)
            try:
                reference(left_ref, right_ref)
            except TypeError:
                refused = True
            if refused:
                observe(request, api, (left, right), {}, error=TypeError)
                np.testing.assert_array_equal(raw, saved, strict=True)
                continue
            actual = observe(request, api, (left, right), {})
        assert actual is left
        np.testing.assert_array_equal(raw, expected, strict=True)
        assert left.dtype is dtype
    source = nv.asarray([1, 2, 3], dtype=dtype)
    observe(request, api, (source, object()), {}, error=TypeError)
    observe(
        request,
        api,
        (source, nv.empty(4, dtype=dtype)),
        {},
        error=(
            TypeError if descriptor == "__itruediv__" and dtype is int else ValueError
        ),
    )
