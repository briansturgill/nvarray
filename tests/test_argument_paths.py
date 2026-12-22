"""Check output and elementwise layout through all applicable public spellings."""

import numpy as np
import pytest

import nvarray as nv
from tests.test_public_paths import ENTRIES, ALIASES, output_entries
from tests.test_output_api import output_case


class StringOption(str):
    pass


ORDER_APIS = [
    api
    for api, (_, _, signature) in sorted(ENTRIES.items())
    if signature
    and "order" in signature.parameters
    and api.rsplit(".", 1)[-1] not in ("ravel_multi_index", "unravel_index")
]


@pytest.mark.parametrize("api", ORDER_APIS)
def test_public_order_values(api):
    _, operation, signature = ENTRIES[api]
    name = api.rsplit(".", 1)[-1]
    if name == "tobytes":
        data = np.arange(35, dtype=np.int64).reshape(5, 7)
        source = nv.asarray(data)
        for ref, value in [
            (data, source),
            (data.T, source.T),
            (data[::-2, ::2], source[::-2, ::2]),
            (data[:0], source[:0]),
        ]:
            assert operation(value) == ref.tobytes("C")
            for ordering in ("C", "F", "A", StringOption("F")):
                assert operation(value, order=ordering) == ref.tobytes(ordering)
            with pytest.raises(ValueError):
                operation(value, order="Q")
        return
    reference = getattr(np, name)
    binary = "left" in signature.parameters
    dtype = np.int64 if name.startswith("bitwise_") or name == "invert" else np.float64
    data = np.arange(1, 36).reshape(5, 7).astype(dtype)
    other = (data % 7 + 1).astype(dtype)
    a, b = nv.asarray(data), nv.asarray(other)
    ref = (data.T, other.T) if binary else (data.T,)
    args = (a.T, b.T) if binary else (a.T,)
    expected = reference(*ref)
    default = operation(*args)
    assert np.asarray(default).flags.c_contiguous
    np.testing.assert_array_equal(default, expected, strict=True)
    for ordering, flag in [
        ("C", "c_contiguous"),
        ("K", "f_contiguous"),
        (StringOption("K"), "f_contiguous"),
    ]:
        result = operation(*args, order=ordering)
        assert getattr(np.asarray(result).flags, flag)
        np.testing.assert_array_equal(result, expected, strict=True)
        assert not np.shares_memory(np.asarray(result), np.asarray(args[0]))
    if binary:
        scalar = 1 if dtype is np.int64 else 1.0
        for operands, references in (
            ((args[0], scalar), (ref[0], scalar)),
            ((scalar, args[1]), (scalar, ref[1])),
        ):
            result = operation(*operands, order="K")
            assert np.asarray(result).flags.f_contiguous
            np.testing.assert_array_equal(result, reference(*references), strict=True)
        result = operation(args[0], args[1][0], order="K")
        assert np.asarray(result).flags.c_contiguous
        np.testing.assert_array_equal(result, reference(ref[0], ref[1][0]), strict=True)
    for selection in [
        (slice(None, None, -2), slice(None)),
        (slice(None, 0), slice(None)),
    ]:
        result = operation(*(value[selection] for value in args), order="K")
        assert np.asarray(result).flags.c_contiguous
        np.testing.assert_array_equal(
            result, reference(*(value[selection] for value in ref)), strict=True
        )
    backing = nv.full((7, 11), 1, dtype=default.dtype)
    target = backing[:, 1::2]
    for ordering in ("C", "K", StringOption("K")):
        assert operation(*args, out=target, order=ordering) is target
        np.testing.assert_array_equal(target, expected, strict=True)
        assert np.all(np.asarray(backing)[:, ::2] == 1)
    for invalid, error in [
        ("A", ValueError),
        ("F", ValueError),
        ("Q", ValueError),
        (None, TypeError),
        (5, TypeError),
    ]:
        original = np.asarray(backing).copy()
        with pytest.raises(error, match="order"):
            operation(*args, order=invalid)
        with pytest.raises(error, match="order"):
            operation(*args, out=target, order=invalid)
        np.testing.assert_array_equal(backing, original, strict=True)


@pytest.mark.parametrize("api", list(output_entries()))
def test_public_out_values(api):
    _, operation, _ = ENTRIES[api]
    name = api.rsplit(".", 1)[-1]
    canonical = ALIASES.get(name, {"max": "amax", "min": "amin"}.get(name, name))
    _, args, options, expected = output_case(canonical, 5, nv)
    options.pop("out")
    multiple = canonical == "divmod"
    references = expected if multiple else (expected,)

    def check(result, destinations=None):
        results = result if multiple else (result,)
        for index, (actual, reference) in enumerate(
            zip(results, references, strict=True)
        ):
            np.testing.assert_allclose(
                actual, reference, rtol=1e-12, atol=1e-12, strict=True
            )
            if destinations is not None:
                assert actual is destinations[index]

    check(operation(*args, **options))
    check(operation(*args, **options, out=None))
    buffers, outputs, read_only = [], [], []
    for reference in references:
        shape = reference.shape
        kind = {"b": bool, "i": int, "u": int, "f": float}[reference.dtype.kind]
        backing = nv.full((*shape[:-1], 2 * shape[-1]), 1, dtype=kind)
        buffers.append(backing)
        outputs.append(backing[..., 1::2])
        source = np.zeros(shape, dtype=kind)
        source.flags.writeable = False
        read_only.append(nv.asarray(memoryview(source)))
    supplied = tuple(outputs) if multiple else outputs[0]
    result = operation(*args, **options, out=supplied)
    check(result, outputs)
    for backing in buffers:
        assert np.all(np.asarray(backing)[..., ::2] == 1)
    for destination in read_only:
        assert not np.asarray(destination).flags.writeable
    supplied = tuple(read_only) if multiple else read_only[0]
    with pytest.raises((ValueError, TypeError, BufferError)):
        operation(*args, **options, out=supplied)
    for destination in read_only:
        assert np.all(np.asarray(destination) == 0)


@pytest.mark.parametrize(
    "api", ["nvarray.ravel_multi_index", "nvarray.indexing.ravel_multi_index"]
)
@pytest.mark.parametrize("order", ["C", "F", StringOption("F")])
@pytest.mark.parametrize("mode", ["raise", "wrap", "clip", ("wrap", "clip", "raise")])
def test_ravel_python_scalar_coordinates(api, order, mode):
    _, operation, _ = ENTRIES[api]
    dims = (3, 4, 5)
    coordinates = (2, True, 4) if mode == "raise" else (-1, 9, 4)
    expected = np.ravel_multi_index(coordinates, dims, mode=mode, order=order)
    actual = operation(coordinates, dims, mode=mode, order=order)
    assert type(actual) is int and actual == expected
    varied = np.array([0, 2, 1], dtype=np.int64)
    arguments = (nv.asarray(varied), coordinates[1], coordinates[2])
    expected = np.ravel_multi_index(
        (varied, *coordinates[1:]), dims, mode=mode, order=order
    )
    np.testing.assert_array_equal(
        operation(arguments, dims, mode=mode, order=order), expected, strict=True
    )
    empty = operation(
        (nv.empty(0, dtype=int), *coordinates[1:]), dims, mode=mode, order=order
    )
    assert empty.shape == (0,) and empty.dtype is int
    with pytest.raises(ValueError, match="order"):
        operation(coordinates, dims, mode=mode, order="Q")


@pytest.mark.parametrize(
    "api", ["nvarray.unravel_index", "nvarray.indexing.unravel_index"]
)
@pytest.mark.parametrize("order", ["C", "F", StringOption("F")])
def test_unravel_python_scalar_indices(api, order):
    _, operation, _ = ENTRIES[api]
    for dims in [(7,), (3, 4), (3, 4, 5), (2, 3, 4, 5)]:
        for index in (0, True, False, 3):
            actual = operation(index, dims, order=order)
            assert all(type(value) is int for value in actual)
            assert actual == tuple(np.unravel_index(index, dims, order=order))
        for index in (-1, np.prod(dims).item()):
            with pytest.raises(ValueError):
                operation(index, dims, order=order)
        with pytest.raises(ValueError, match="order"):
            operation(1, dims, order="Q")
        empty = operation(nv.empty(0, dtype=int), dims, order=order)
        assert len(empty) == len(dims)
        assert all(value.shape == (0,) and value.dtype is int for value in empty)


@pytest.mark.parametrize("value", [np.int64(7), np.array(7, dtype=np.int64)])
def test_arange_scalar_conversion_at_asarray_boundary(value):
    stop = nv.asarray(value)
    assert type(stop) is int
    np.testing.assert_array_equal(nv.arange(stop), np.arange(7), strict=True)


class ForeignDtype:
    def __eq__(self, other):
        pytest.fail("unsupported dtype must be rejected before string equality")


DTYPE_APIS = [
    api
    for api, (_, _, signature) in sorted(ENTRIES.items())
    if signature and "dtype" in signature.parameters
]


def dtype_operands(name):
    source = nv.asarray([[1, 0], [2, 3]])
    if name in ("nvarray", "ones", "zeros", "empty", "eye", "identity"):
        return (3,), {}
    if name in ("concatenate", "stack"):
        return ((source, source),), {"casting": "unsafe"}
    if name in (
        "array",
        "asarray",
        "ascontiguousarray",
        "astype",
        "empty_like",
        "ones_like",
        "zeros_like",
    ):
        return (source,), {}
    if name in ("mean", "sum", "prod", "nansum", "std", "var", "cumsum", "cumprod"):
        return (source,), {"axis": 1}
    if name == "trace":
        return (nv.asarray([[[1, 0], [2, 3]], [[2, 1], [0, 1]]]),), {
            "axis1": 1,
            "axis2": 2,
        }
    if name == "randint":
        return (0, 2, 8), {}
    return {
        "arange": ((5,), {}),
        "linspace": ((0, 1, 5), {}),
        "frombuffer": ((bytes(24),), {}),
        "fromiter": ((range(4),), {}),
        "full": (((3, 2), 1), {}),
        "full_like": ((source, 1), {}),
        "indices": (((2, 2),), {}),
    }[name]


def dtype_value_reference(name, args, kwargs, dtype):
    def numpy_input(value):
        if isinstance(value, nv.nvarray):
            return np.asarray(value)
        if isinstance(value, tuple):
            return tuple(numpy_input(item) for item in value)
        return value

    if name == "arange" and dtype is bool:
        return np.arange(*args, **kwargs).astype(bool)
    if name == "nvarray":
        reference = np.zeros
    elif name == "randint":
        reference = np.random.randint
        if dtype is int:
            dtype = np.int64
    elif name == "astype":
        reference = np.ndarray.astype
    else:
        reference = getattr(np, name)
    return reference(*(numpy_input(arg) for arg in args), **kwargs, dtype=dtype)


@pytest.mark.parametrize("api", DTYPE_APIS)
def test_public_dtype_values(api):
    _, operation, _ = ENTRIES[api]
    name = api.rsplit(".", 1)[-1]
    args, kwargs = dtype_operands(name)
    for dtype, expected in [
        (float, float),
        (int, int),
        (bool, bool),
        ("float64", float),
        ("float", float),
        ("int64", int),
        ("int", int),
        ("bool", bool),
        (StringOption("int64"), int),
    ]:
        if (name == "randint" and expected is float) or (
            name == "std" and expected is not float
        ):
            with pytest.raises(TypeError, match="dtype"):
                operation(*args, dtype=dtype, **kwargs)
            continue
        result = operation(*args, dtype=dtype, **kwargs)
        assert (
            result.dtype if isinstance(result, nv.nvarray) else type(result)
        ) is expected
        reference = dtype_value_reference(name, args, kwargs, expected)
        if name in ("empty", "empty_like", "randint"):
            assert result.shape == reference.shape
            assert np.asarray(result).dtype == reference.dtype
        else:
            np.testing.assert_allclose(
                result, reference, rtol=1e-12, atol=1e-12, strict=True
            )
    if name == "randint":
        with pytest.raises(TypeError, match="dtype"):
            operation(*args, dtype=None, **kwargs)
    else:
        operation(*args, dtype=None, **kwargs)
    for invalid in (
        "float32",
        "complex128",
        "bad",
        42,
        object(),
        np.float64,
        np.int64,
        np.bool_,
        np.dtype("float64"),
        np.dtype("int64"),
        np.dtype("bool"),
        ForeignDtype(),
    ):
        with pytest.raises(TypeError, match="dtype"):
            operation(*args, dtype=invalid, **kwargs)


@pytest.mark.parametrize("api", ["array", "asarray"])
@pytest.mark.parametrize("copy", [True, None, False])
def test_dtype_rejection_at_array_boundary(api, copy):
    data = np.arange(5, dtype=np.int64)
    operation = getattr(nv, api)
    with pytest.raises(TypeError, match="dtype"):
        operation(data, dtype=np.dtype("int64"), copy=copy)
    result = operation(data, dtype=int, copy=copy)
    np.testing.assert_array_equal(result, data, strict=True)
