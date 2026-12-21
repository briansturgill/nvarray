"""Check output reuse, conversion rules, and overlap handling."""

import numpy as np
import pytest

import nvarray as nv

UNARY = (
    "abs",
    "negative",
    "positive",
    "sin",
    "sqrt",
    "cos",
    "tan",
    "arccos",
    "log",
    "log10",
    "log2",
    "log1p",
    "exp",
    "expm1",
    "arcsin",
    "arcsinh",
    "arctan",
    "sinh",
    "trunc",
    "floor",
    "ceil",
    "radians",
    "degrees",
    "rint",
    "sign",
    "isnan",
    "isinf",
    "isfinite",
    "signbit",
    "square",
    "fabs",
    "logical_not",
)
BINARY = (
    "add",
    "subtract",
    "multiply",
    "divide",
    "floor_divide",
    "remainder",
    "power",
    "maximum",
    "minimum",
    "hypot",
    "arctan2",
    "fmax",
    "fmin",
    "copysign",
    "equal",
    "not_equal",
    "less",
    "less_equal",
    "greater",
    "greater_equal",
    "logical_and",
    "logical_or",
    "logical_xor",
)
REDUCTIONS = (
    "sum",
    "mean",
    "prod",
    "nansum",
    "amin",
    "amax",
    "all",
    "any",
    "argmin",
    "argmax",
    "ptp",
    "nanmin",
    "nanmax",
    "var",
    "std",
    "cumsum",
    "cumprod",
)
CASES = (
    *UNARY,
    *BINARY,
    *REDUCTIONS,
    "clip",
    "round",
    "matmul",
    "vecdot",
    "outer",
    "dot",
    "divmod",
    "isneginf",
    "isposinf",
    "invert",
    "bitwise_and",
    "bitwise_or",
    "bitwise_xor",
    "left_shift",
    "right_shift",
    "concatenate",
    "stack",
    "take",
    "trace",
)


def output_case(name, size, module):
    values = np.linspace(0.2, 0.8, size * 3).reshape(size, 3)
    source = module.array(values.tolist())
    if name in (
        "invert",
        "bitwise_and",
        "bitwise_or",
        "bitwise_xor",
        "left_shift",
        "right_shift",
    ):
        source = module.array(
            (np.arange(size * 3).reshape(size, 3) % 7).tolist(), dtype=int
        )
        args, options = ((source,) if name == "invert" else (source, 1)), {}
    elif name == "trace":
        # A batch keeps trace's result representable as an nvarray.
        source = module.array(np.tile(values[:, None, :], (1, 3, 1)).tolist())
        args, options = (source,), {"axis1": 1, "axis2": 2}
    elif name in ("concatenate", "stack"):
        args, options = ((source, source),), {"axis": 1}
    elif name == "take":
        args, options = (source, [2, 0]), {"axis": 1}
    elif name in UNARY or name in ("round", "isneginf", "isposinf"):
        args, options = (source,), {}
    elif name in BINARY or name == "divmod":
        args, options = (source, 0.3), {}
    elif name in REDUCTIONS:
        args, options = (source,), {"axis": 1}
    elif name == "clip":
        args, options = (source, 0.3, 0.7), {}
    elif name in ("dot", "matmul"):
        args, options = (source, module.array([[1.0], [2.0], [3.0]])), {}
    elif name == "vecdot":
        args, options = (source, source), {"axis": 1}
    elif name == "outer":
        args, options = (source[:, 0], module.array([1.0, 2.0])), {}
    else:
        raise ValueError(name)

    def to_numpy(value):
        if isinstance(value, nv.nvarray):
            return np.asarray(value)
        if isinstance(value, tuple):
            return tuple(to_numpy(item) for item in value)
        return value

    reference = getattr(np, name)(*(to_numpy(a) for a in args), **options)

    def allocate(a):
        kind = bool if a.dtype.kind == "b" else int if a.dtype.kind in "iu" else float
        return module.zeros(a.shape, dtype=kind)

    options["out"] = (
        tuple(allocate(a) for a in reference)
        if name == "divmod"
        else allocate(reference)
    )
    return getattr(module, name), args, options, reference


@pytest.mark.parametrize("name", CASES)
def test_all_output_calls(name):
    operation, args, options, expected = output_case(name, 8, nv)
    actual = operation(*args, **options)
    if name == "divmod":
        for item, destination, reference in zip(actual, options["out"], expected):
            assert item is destination
            np.testing.assert_allclose(item, reference)
    else:
        assert actual is options["out"]
        np.testing.assert_allclose(actual, expected, rtol=1e-12, atol=1e-12)


@pytest.mark.parametrize("name", (*UNARY, *BINARY))
@pytest.mark.parametrize("casting", ["no", "equiv", "safe", "same_kind", "unsafe"])
def test_output_casting_rules(name, casting):
    operation, args, options, expected = output_case(name, 3, nv)
    for kind in [float, int, bool]:
        reference = np.zeros(expected.shape, dtype=kind)
        np_options = {**options, "out": reference, "casting": casting}
        np_args = tuple(np.asarray(a) if isinstance(a, nv.nvarray) else a for a in args)
        destination = nv.zeros(expected.shape, dtype=kind)
        try:
            getattr(np, name)(*np_args, **np_options)
        except (TypeError, ValueError):
            with pytest.raises((TypeError, ValueError)):
                operation(*args, **{**options, "out": destination, "casting": casting})
        else:
            assert (
                operation(*args, **{**options, "out": destination, "casting": casting})
                is destination
            )
            np.testing.assert_allclose(destination, reference, rtol=1e-12, atol=1e-12)


@pytest.mark.parametrize("name", (*UNARY, *BINARY))
def test_output_broadcast_empty_readonly_and_errors(name):
    operation, args, options, expected = output_case(name, 3, nv)
    kind = bool if expected.dtype.kind == "b" else float
    storage = nv.zeros((2, 3, 6), dtype=kind)
    output = storage[:, :, ::2]
    assert operation(*args, **{**options, "out": output}) is output
    np.testing.assert_allclose(output, np.broadcast_to(expected, output.shape))
    readonly = nv.asarray(
        memoryview(np.zeros(expected.shape, dtype=expected.dtype)).toreadonly()
    )
    with pytest.raises((ValueError, TypeError, BufferError)):
        operation(*args, **{**options, "out": readonly})
    with pytest.raises(ValueError):
        operation(*args, **{**options, "out": nv.zeros((7,), dtype=kind)})
    with pytest.raises(ValueError):
        operation(*args, casting="bad")
    with pytest.raises(TypeError):
        operation(*args, out=[1, 2])
    with pytest.raises(ValueError):
        operation(*args, out=(output, output))


@pytest.mark.parametrize("name", UNARY)
def test_unary_output_overlap_and_empty(name):
    values = np.linspace(0.2, 0.8, 12)
    source = nv.array(values.tolist())
    expected = getattr(np, name)(values)
    # Boolean result functions use a float output via a safe widening cast.
    assert getattr(nv, name)(source, out=source[::-1]) is not source
    np.testing.assert_allclose(source[::-1], expected)
    empty = nv.zeros(0, dtype=bool if expected.dtype.kind == "b" else float)
    assert getattr(nv, name)(nv.zeros(0), out=empty) is empty


def test_scalar_broadcast_and_output_tuples():
    output = nv.zeros((2, 3), dtype=int)
    assert nv.add(1, 2, out=(output,)) is output
    assert output.tolist() == [[3, 3, 3], [3, 3, 3]]
    assert nv.add([1, 2], 1, out=(None,)).tolist() == [2, 3]
    assert nv.sin([1], out=(None,)).shape == (1,)
    with pytest.raises(TypeError):
        nv.add([1], 1, out=nv.zeros(1), casting="no")


@pytest.mark.parametrize("name", ("add", "subtract", "multiply"))
@pytest.mark.parametrize("shape", ((257, 3), (17, 5, 3)))
@pytest.mark.parametrize("dtype", (float, int))
def test_dense_arithmetic_output_views(name, shape, dtype):
    size = int(np.prod(shape))
    values = np.arange(size + 1, dtype=dtype)
    source = values[:-1].reshape(shape)
    other = np.full(shape, 2, dtype=dtype)
    expected = getattr(np, name)(source, other)
    operation = getattr(nv, name)
    storage = nv.array(values)
    left = storage[:-1].reshape(shape)
    right = nv.array(other)
    destination = nv.empty(size + 1, dtype=dtype)[1:].reshape(shape)
    assert operation(left, right, out=destination) is destination
    np.testing.assert_array_equal(destination, expected)
    destination = storage[1:].reshape(shape)
    assert operation(left, right, out=destination) is destination
    np.testing.assert_array_equal(destination, expected)
    left = nv.array(source)
    assert operation(left, right, out=left) is left
    np.testing.assert_array_equal(left, expected)


@pytest.mark.parametrize("dtype", (float, int, bool))
def test_stack_vector_column_output_views(dtype):
    values = np.arange(257 * 3).reshape(257, 3).astype(dtype)
    first, second, third = values[:, 0].copy(), values[:, 1].copy(), values[:, 2]
    expected = np.stack((first, second, third), axis=-1)
    storage = nv.array(values)
    args = (nv.array(first), nv.array(second), storage[:, 2])
    output = nv.empty(257 * 3 + 1, dtype=dtype)[1:].reshape(257, 3)
    assert nv.stack(args, axis=-1, out=output) is output
    np.testing.assert_array_equal(output, expected)
    assert nv.stack(args, axis=-1, out=storage) is storage
    np.testing.assert_array_equal(storage, expected)


def test_divmod_partial_outputs_and_alias_rejection():
    output = nv.zeros(3)
    quotient, remainder = nv.divmod([1.0, 2.0, 3.0], 2.0, out=(None, output))
    assert remainder is output
    np.testing.assert_array_equal(quotient, [0, 1, 1])
    np.testing.assert_array_equal(remainder, [1, 0, 1])
    with pytest.raises(ValueError):
        nv.divmod([1.0, 2.0, 3.0], 2.0, out=(output, output))
    # Failure validating the second result must leave the first untouched.
    with pytest.raises(ValueError):
        nv.divmod([1.0, 2.0, 3.0], 2.0, out=(output, nv.zeros(2)))
    np.testing.assert_array_equal(output, [1, 0, 1])


@pytest.mark.parametrize("name", REDUCTIONS)
def test_reduction_output_exact_shape_and_cast(name):
    operation, args, options, expected = output_case(name, 3, nv)
    destination = nv.zeros(expected.shape, dtype=int)
    assert operation(*args, **{**options, "out": destination}) is destination
    np.testing.assert_array_equal(destination, expected.astype(int))
    with pytest.raises(ValueError):
        operation(
            *args, **{**options, "out": nv.zeros((2, *expected.shape), dtype=int)}
        )


@pytest.mark.parametrize("name", CASES)
@pytest.mark.parametrize("size", [8, 512])
@pytest.mark.parametrize("backend", ["numpy", "nvarray"])
def test_public_output_benchmark(benchmark, name, size, backend):
    operation, args, options, expected = output_case(
        name, size, nv if backend == "nvarray" else np
    )
    from benchmarks.full_benchmark import has_output

    benchmark.extra_info["output_reuse"] = has_output(options)
    actual = benchmark.pedantic(
        operation, args=args, kwargs=options, rounds=20, iterations=10, warmup_rounds=2
    )
    if name == "divmod":
        for left, right in zip(actual, expected):
            np.testing.assert_allclose(left, right, rtol=1e-12, atol=1e-12)
    else:
        np.testing.assert_allclose(actual, expected, rtol=1e-12, atol=1e-12)


@pytest.mark.parametrize(
    "name",
    [
        "add",
        "subtract",
        "multiply",
        "equal",
        "maximum",
        "minimum",
        "hypot",
        "arctan2",
        "divide",
    ],
)
@pytest.mark.parametrize("casting", ["no", "equiv", "safe", "same_kind", "unsafe"])
def test_mixed_input_casting(name, casting):
    left = nv.array([1, 2], dtype=int)
    right = nv.array([0.5, 0.25])
    args = (np.array([1, 2]), np.array([0.5, 0.25]))
    try:
        expected = getattr(np, name)(*args, casting=casting)
    except (TypeError, ValueError):
        with pytest.raises((TypeError, ValueError)):
            getattr(nv, name)(left, right, casting=casting)
    else:
        np.testing.assert_allclose(
            getattr(nv, name)(left, right, casting=casting), expected
        )


@pytest.mark.parametrize(
    "name",
    ["sin", "sqrt", "log", "exp", "arctan", "radians", "degrees", "rint", "fabs"],
)
@pytest.mark.parametrize("casting", ["no", "equiv"])
def test_integer_input_requires_floating_conversion(name, casting):
    with pytest.raises(TypeError):
        getattr(nv, name)(nv.array([1, 2]), casting=casting)


@pytest.mark.parametrize("name", ["floor", "ceil", "trunc"])
@pytest.mark.parametrize("dtype", [int, bool])
def test_integral_rounding_preserves_dtype(name, dtype):
    values = np.array([1, 0, -2], dtype=dtype)
    result = getattr(nv, name)(nv.array(values.tolist(), dtype=dtype), casting="no")
    expected = getattr(np, name)(values, casting="no")
    np.testing.assert_array_equal(result, expected)
    assert result.dtype is dtype


@pytest.mark.parametrize(
    "method,function",
    [
        ("sum", "sum"),
        ("mean", "mean"),
        ("prod", "prod"),
        ("min", "amin"),
        ("max", "amax"),
        ("all", "all"),
        ("any", "any"),
    ],
)
def test_method_reduction_outputs(method, function):
    source = nv.array([[1.0, 2.0, 0.0], [3.0, 4.0, 5.0]])
    output = nv.zeros(2)
    assert getattr(source, method)(axis=1, out=output) is output
    np.testing.assert_allclose(
        output, getattr(np, function)(np.asarray(source), axis=1)
    )
    with pytest.raises(ValueError):
        getattr(source, method)(axis=1, out=nv.zeros(3))


@pytest.mark.parametrize(
    "name", ["bitwise_and", "bitwise_or", "bitwise_xor", "left_shift", "right_shift"]
)
@pytest.mark.parametrize("casting", ["no", "equiv", "safe", "same_kind", "unsafe"])
def test_integer_output_casting(name, casting):
    source = nv.array([1, 2, 3], dtype=int)
    for dtype in [int, float, bool]:
        output = nv.zeros(3, dtype=dtype)
        ref = np.zeros(3, dtype=dtype)
        try:
            getattr(np, name)(np.array([1, 2, 3]), 1, out=ref, casting=casting)
        except (TypeError, ValueError):
            with pytest.raises((TypeError, ValueError)):
                getattr(nv, name)(source, 1, out=output, casting=casting)
        else:
            assert getattr(nv, name)(source, 1, out=output, casting=casting) is output
            np.testing.assert_array_equal(output, ref)


def test_product_and_index_output_dtype_rules():
    for name in ["argmin", "argmax"]:
        source = nv.array([[1.0, 2.0], [3.0, 0.0]])
        with pytest.raises(TypeError):
            getattr(nv, name)(source, axis=1, out=nv.zeros(2))
        boolean_output = nv.zeros(2, dtype=bool)
        assert getattr(nv, name)(source, axis=1, out=boolean_output) is boolean_output
        np.testing.assert_array_equal(
            boolean_output, getattr(np, name)(np.asarray(source), axis=1).astype(bool)
        )
    with pytest.raises(TypeError):
        nv.outer([1.0, 2.0], [3.0, 4.0], out=nv.zeros((2, 2), dtype=int))
    with pytest.raises(TypeError):
        nv.dot([[1.0, 2.0]], [[3.0], [4.0]], out=nv.zeros((1, 1), dtype=int))


def test_divmod_common_output_shape():
    destination = nv.zeros((2, 3))
    result = nv.divmod(5, 2, out=(None, destination))
    expected = np.divmod(5, 2, out=(None, np.zeros((2, 3))))
    for actual, reference in zip(result, expected):
        np.testing.assert_array_equal(actual, reference)
        assert np.asarray(actual).dtype == reference.dtype
    with pytest.raises(ValueError):
        nv.divmod([5, 7, 9], 2, out=(nv.zeros(3), destination))


@pytest.mark.parametrize("name", ["add", "multiply", "divide", "maximum"])
def test_python_integer_scalar_adapts_to_float_loop(name):
    source = nv.array([0.5, 1.5])
    for args in [(source, 2), (2, source)]:
        for casting in ["no", "equiv"]:
            try:
                expected = getattr(np, name)(
                    *(np.asarray(a) if isinstance(a, nv.nvarray) else a for a in args),
                    casting=casting,
                )
            except TypeError:
                with pytest.raises(TypeError):
                    getattr(nv, name)(*args, casting=casting)
            else:
                np.testing.assert_allclose(
                    getattr(nv, name)(*args, casting=casting), expected
                )
