"""Named array descriptors and constructor behavior across storage and rank."""

from itertools import product
import math
import numpy as np
import pytest

import nvarray as nv
from bool_rule import refuses
from tests.test_public_paths import ENTRIES, observe
from tests.test_binary_input_paths import native_view


def api(name):
    return f"nvarray.nvarray.{name}"


@pytest.mark.parametrize(
    "name",
    (
        "__abs__",
        "__neg__",
        "__pos__",
        "__invert__",
        "__bool__",
        "__contains__",
        "__repr__",
    ),
)
@pytest.mark.parametrize("dtype", (float, int, bool))
@pytest.mark.parametrize("owned", (True, False), ids=("owned", "borrowed"))
def test_unary_descriptor_inputs(request, name, dtype, owned):
    for shape in ((0,), (1,), (17,), (3, 5), (2, 1, 3, 4)):
        raw = (np.arange(math.prod(shape)).reshape(shape) % 7 - 3).astype(dtype)
        for layout in ("dense", "column", "reversed"):
            data = np.asfortranarray(raw) if layout == "column" else raw
            a = native_view(data, owned)
            if layout == "reversed":
                a, data = a[..., ::-2], data[..., ::-2]
            if name == "__bool__":
                if a.size == 1:
                    assert observe(request, api(name), (a,), {}) is bool(data.item())
                else:
                    observe(request, api(name), (a,), {}, error=ValueError)
            elif name == "__contains__":
                for v in (dtype(0), dtype(1), 2, -2, 0.5, 100):
                    assert observe(request, api(name), (a, v), {}) is bool(v in data)
            elif name == "__repr__":
                assert (
                    observe(request, api(name), (a,), {})
                    == f"nvarray({data.tolist()!r}, dtype={dtype.__name__})"
                )
            else:
                ref = getattr(np.ndarray, name)
                refused = refuses(name, dtype)
                try:
                    expected = ref(data)
                except TypeError:
                    refused = True
                if refused:
                    observe(request, api(name), (a,), {}, error=TypeError)
                    continue
                result = observe(request, api(name), (a,), {})
                np.testing.assert_array_equal(result, expected, strict=True)


@pytest.mark.parametrize("name", ("__getitem__", "__setitem__"))
@pytest.mark.parametrize("dtype", (float, int, bool))
@pytest.mark.parametrize("owned", (True, False), ids=("owned", "borrowed"))
def test_index_descriptor_inputs(request, name, dtype, owned):
    for shape in ((17,), (3, 5), (2, 3, 5), (1, 2, 3, 5)):
        for layout in ("dense", "column", "reversed"):
            raw = (np.arange(math.prod(shape)).reshape(shape) % 7).astype(dtype)
            if layout == "column":
                raw = np.asfortranarray(raw)
            keys = [
                0,
                -1,
                slice(None, None, -2),
                Ellipsis,
                (Ellipsis, 0),
                (None, Ellipsis) if raw.ndim < 4 else Ellipsis,
            ]
            keys += [[0, -1], (tuple(0 for _ in shape))]
            for key in keys:
                data = raw.copy(order="K")
                a = native_view(data.copy(order="K"), owned)
                if layout == "reversed":
                    a, data = a[..., ::-2], data[..., ::-2]
                if name == "__getitem__":
                    expected = data[key]
                    actual = observe(request, api(name), (a, key), {})
                    np.testing.assert_array_equal(actual, expected, strict=True)
                    if np.ndim(expected) == 0:
                        assert type(actual) is dtype
                else:
                    data[key] = dtype(2)
                    assert observe(request, api(name), (a, key, dtype(2)), {}) is None
                    np.testing.assert_array_equal(a, data, strict=True)
    a = nv.arange(3, dtype=dtype)
    args = (a, 9) if name == "__getitem__" else (a, 9, dtype(1))
    observe(request, api(name), args, {}, error=IndexError)


@pytest.mark.parametrize("name", ("astype", "reshape", "transpose", "tobytes"))
@pytest.mark.parametrize("dtype", (float, int, bool))
@pytest.mark.parametrize("owned", (True, False), ids=("owned", "borrowed"))
def test_method_inputs(request, name, dtype, owned):
    for shape in ((17,), (3, 5), (2, 3, 5), (1, 2, 3, 5), (0, 3)):
        raw = (np.arange(math.prod(shape)).reshape(shape) % 7).astype(dtype)
        for layout in ("dense", "column", "reversed"):
            data = np.asfortranarray(raw) if layout == "column" else raw
            a = native_view(data, owned)
            if layout == "reversed":
                a, data = a[..., ::-2], data[..., ::-2]
            if name == "astype":
                for target, copy in product((float, int, bool), (False, True)):
                    result = observe(request, api(name), (a, target), {"copy": copy})
                    np.testing.assert_array_equal(
                        result, data.astype(target), strict=True
                    )
                    if target is dtype and not copy:
                        assert result is a
                    elif result.size:
                        assert not np.shares_memory(np.asarray(result), np.asarray(a))
            elif name == "reshape":
                for newshape in ((a.size,), (1, a.size), (1, 1, a.size)):
                    for copy in (None, True):
                        result = observe(
                            request, api(name), (a, newshape), {"copy": copy}
                        )
                        np.testing.assert_array_equal(
                            result, data.reshape(newshape), strict=True
                        )
                        if copy and result.size:
                            assert not np.shares_memory(
                                np.asarray(result), np.asarray(a)
                            )
            elif name == "transpose":
                for axes in ((), tuple(range(a.ndim)), tuple(reversed(range(a.ndim)))):
                    result = observe(request, api(name), (a, *axes), {})
                    np.testing.assert_array_equal(
                        result, data.transpose(*axes), strict=True
                    )
                    if result.size:
                        assert np.shares_memory(np.asarray(result), np.asarray(a))
            else:
                for order in ("C", "F", "A"):
                    result = observe(request, api(name), (a,), {"order": order})
                    assert result == data.tobytes(order=order)
    a = nv.arange(3, dtype=dtype)
    invalid = {
        "astype": ((a, complex), {}, TypeError),
        "reshape": ((a, 2), {}, ValueError),
        "transpose": ((a, 1), {}, ValueError),
        "tobytes": ((a,), {"order": "bad"}, ValueError),
    }[name]
    observe(request, api(name), invalid[0], invalid[1], error=invalid[2])


@pytest.mark.parametrize("name", ("__matmul__", "__rmatmul__"))
@pytest.mark.parametrize(
    "left_dtype,right_dtype", list(product((float, int, bool), repeat=2))
)
def test_matmul_descriptor_inputs(request, name, left_dtype, right_dtype):
    for shape, other_shape in (
        ((3,), (3,)),
        ((3, 5), (5,)),
        ((5,), (5, 3)),
        ((3, 5), (5, 3)),
        ((3, 0), (0, 5)),
    ):
        a = (np.arange(math.prod(shape)).reshape(shape) % 5).astype(left_dtype)
        b = (np.arange(math.prod(other_shape)).reshape(other_shape) % 7).astype(
            right_dtype
        )
        args = (a, b) if name == "__matmul__" else (b, a)
        result = observe(request, api(name), tuple(nv.asarray(x) for x in args), {})
        np.testing.assert_array_equal(result, a @ b, strict=True)
    observe(
        request, api(name), (nv.ones((2, 3)), nv.ones((2, 3))), {}, error=ValueError
    )


@pytest.mark.parametrize("constructor", ("nvarray.nvarray", "nvarray.arrays.nvarray"))
@pytest.mark.parametrize("dtype", (float, int, bool))
def test_constructor_inputs(request, constructor, dtype):
    for shape in ((17,), (3, 5), (2, 3, 5), (1, 2, 3, 5), (0, 3)):
        for args in (shape, (shape,), (list(shape),)):
            a = observe(request, constructor, args, {"dtype": dtype})
            np.testing.assert_array_equal(a, np.zeros(shape, dtype=dtype), strict=True)
    observe(request, constructor, (-1,), {}, error=ValueError)
    observe(request, constructor, (1, 1, 1, 1, 1), {}, error=ValueError)


@pytest.mark.parametrize(
    "subject", ("nvarray.reshape", "nvarray.shape_manipulation.reshape")
)
@pytest.mark.parametrize("dtype", (float, int, bool))
def test_module_reshape_inputs(request, subject, dtype):
    for shape in ((17,), (3, 5), (2, 3, 5), (2, 1, 3, 5), (0, 3)):
        raw = np.arange(math.prod(shape)).reshape(shape).astype(dtype)
        for data in (raw, np.asfortranarray(raw), raw[..., ::-2]):
            a = nv.asarray(data)
            for newshape in ((a.size,), (1, a.size)):
                for copy in (True, None):
                    actual = observe(request, subject, (a, newshape), {"copy": copy})
                    np.testing.assert_array_equal(
                        actual, data.reshape(newshape), strict=True
                    )
                    if copy and a.size:
                        assert not np.shares_memory(np.asarray(actual), data)
    observe(request, subject, ([1, 2, 3], (2, 2)), {}, error=ValueError)


@pytest.mark.parametrize("name", ("__pow__", "__rpow__"))
def test_modular_exponentiation_rejected(request, name):
    a = nv.arange(1, 4)
    observe(request, api(name), (a, 2, 3), {}, error=TypeError)
