"""Exercise and benchmark nondefault public arguments."""

import numpy as np
import pytest

import nvarray as nv

DTYPE_CREATION_CASES = (
    "array",
    "empty",
    "empty_like",
    "eye",
    "frombuffer",
    "full",
    "full_like",
    "identity",
    "indices",
    "nvarray",
    "ones",
    "ones_like",
    "randint",
    "trace",
    "zeros",
)
DTYPE_CASES = tuple(f"{name}_dtype" for name in DTYPE_CREATION_CASES)


CASES = (
    "astype_dtype",
    "asarray_dtype",
    "ascontiguousarray_dtype",
    "transpose_axes",
    "moveaxis_axes",
    "take_wrap",
    "take_clip",
    "diff_order_axis",
    "cumsum_axis",
    "var_ddof",
    "std_ddof",
    "stack_axis",
    "concatenate_axis",
    "meshgrid_sparse",
    "array_split_axis",
    "searchsorted_right",
    "bincount_weights",
    "interp_period",
    "unique_options",
    "vecdot_axes_keepdims",
    "count_nonzero_keepdims",
    "argmax_keepdims",
    "argmin_keepdims",
    "nanmax_keepdims",
    "nanmin_keepdims",
    "nansum_keepdims",
    "ptp_keepdims",
    "norm_keepdims",
    "isclose_rtol",
    "isclose_atol",
    "isclose_equal_nan",
    "allclose_rtol",
    "allclose_atol",
    "allclose_equal_nan",
    "array_equal_equal_nan",
    "round_negative_decimals",
    "frombuffer_count_offset",
    "fromiter_count",
    "clip_bounds",
    "round_decimals",
    "fmax_zero_out",
    "fmin_zero_out",
    "unique_nan_rows",
    "index_memoryview",
    "add_casting_unsafe",
    "add_output_broadcast",
    "divmod_partial_out",
    "unique_equal_nan",
    "concatenate_dtype",
    "stack_dtype",
    "array_copy",
    "asarray_copy",
    "astype_copy",
    "reshape_copy",
    "method_reshape_copy",
    "var_dtype",
    "std_dtype",
    "sort_descending",
    "argsort_descending",
    "cumsum_dtype",
    "cumprod_dtype",
    "prod_dtype",
    "nansum_dtype",
    "tobytes_order",
    "index_range",
    "index_tuple",
    "var_correction",
    "std_correction",
    "diff_boundaries",
    "clip_aliases",
    "zeros_like_shape",
    "ones_like_shape",
    "empty_like_shape",
    "full_like_shape",
    *DTYPE_CASES,
    "ravel_multi_index_order",
    "unravel_index_order",
    "eye_diagonal",
    "flip_axis",
    "split_axis",
    "rollaxis_start",
    "squeeze_axis",
    "full_array_fill",
    "full_like_array_fill",
    "diag_offset",
    "diagflat_offset",
    "diagonal_axes_offset",
    "trace_axes_offset",
    "sort_axis",
    "argsort_axis",
    "bincount_minlength",
    "interp_boundaries",
    "ravel_multi_index_modes",
    "repeat_counts",
    "tile_reps",
    "roll_axes_shift",
    "size_axis",
    "indices_sparse",
)


def argument_case(case, size, backend):
    """Prepare a callable with operands outside the timed region."""
    module = nv if backend == "nvarray" else np
    values = np.arange(size * 3, dtype=np.float64).reshape(size, 3) % 11 - 4

    def array(value):
        dtype = (
            value.dtype
            if module is np
            else {"f": float, "i": int, "b": bool}[value.dtype.kind]
        )
        return module.array(value.tolist(), dtype=dtype)

    source = array(values)
    if case == "eye_diagonal":
        return module.eye, (size, 3), {"k": -1}
    if case == "flip_axis":
        return module.flip, (source,), {"axis": 0}
    if case == "split_axis":
        return module.split, (source, 3), {"axis": 1}
    if case == "rollaxis_start":
        matrix = array(values.reshape(size, 1, 3))
        return module.rollaxis, (matrix,), {"axis": 0, "start": 3}
    if case == "squeeze_axis":
        matrix = array(values.reshape(size, 1, 3))
        return module.squeeze, (matrix,), {"axis": 1}
    if case in ("full_array_fill", "full_like_array_fill"):
        fill = array(np.array([1.0, 2.0, 3.0]))
        if case == "full_array_fill":
            return module.full, ((size, 3), fill), {}
        return module.full_like, (source, fill), {}
    if case == "diag_offset":
        return module.diag, (source,), {"k": -1}
    if case == "diagflat_offset":
        return module.diagflat, (source[:, 0],), {"k": 2}
    if case in ("diagonal_axes_offset", "trace_axes_offset"):
        matrix = array(np.arange(size * 12, dtype=float).reshape(size, 3, 4) % 17)
        name = case.removesuffix("_axes_offset")
        return getattr(module, name), (matrix,), {"offset": 1, "axis1": 1, "axis2": 2}
    if case in ("sort_axis", "argsort_axis"):
        return (
            getattr(module, case.removesuffix("_axis")),
            (source,),
            {"axis": 0, "kind": "stable"},
        )
    if case == "bincount_minlength":
        data = array(np.arange(size, dtype=int) % 17)
        return module.bincount, (data,), {"minlength": 64}
    if case == "interp_boundaries":
        query = array(np.linspace(-2, 3, size))
        return (
            module.interp,
            (query, (0.0, 1.0), (0.0, 2.0)),
            {"left": -1.0, "right": 5.0},
        )
    if case == "ravel_multi_index_modes":
        first = array(np.arange(size, dtype=int) % 13 - 4)
        second = array(np.arange(size, dtype=int) % 7 - 2)
        return (
            module.ravel_multi_index,
            ((first, second), (4, 3)),
            {"mode": ("wrap", "clip")},
        )
    if case == "repeat_counts":
        counts = array(np.array([1, 0, 3], dtype=int))
        return module.repeat, (source, counts), {"axis": 1}
    if case == "tile_reps":
        return module.tile, (source, (2, 3)), {}
    if case == "roll_axes_shift":
        return module.roll, (source, (1, -1)), {"axis": (0, 1)}
    if case == "size_axis":
        return module.size, (source,), {"axis": 1}
    if case == "indices_sparse":
        return module.indices, ((size, 3),), {"sparse": True}
    if case in DTYPE_CASES:
        name = case.removesuffix("_dtype")
        if name in ("empty", "ones", "zeros"):
            return getattr(module, name), ((size, 3),), {"dtype": int}
        if name in ("empty_like", "ones_like"):
            return getattr(module, name), (source,), {"dtype": int}
        if name == "array":
            return module.array, (values.tolist(),), {"dtype": int}
        if name == "nvarray":
            return (
                (nv.nvarray if module is nv else np.zeros),
                ((size, 3),),
                {"dtype": int},
            )
        if name == "eye":
            return module.eye, (size, 3), {"dtype": int}
        if name == "identity":
            return module.identity, (size,), {"dtype": int}
        if name == "indices":
            return module.indices, ((size, 3),), {"dtype": float}
        if name == "frombuffer":
            return (
                module.frombuffer,
                (np.arange(size, dtype=np.int64).tobytes(),),
                {"dtype": int},
            )
        if name == "full":
            return module.full, ((size, 3), 1.25), {"dtype": int}
        if name == "full_like":
            return module.full_like, (source, 1.25), {"dtype": int}
        if name == "randint":
            return module.random.randint, (0, 2), {"size": size, "dtype": bool}
        if name == "trace":
            data = array(np.arange(size * 9, dtype=float).reshape(size, 3, 3) % 11)
            return module.trace, (data,), {"axis1": 1, "axis2": 2, "dtype": int}
    if case == "ravel_multi_index_order":
        coords = (module.asarray(np.arange(size, dtype=np.int64)), 1, 2)
        return module.ravel_multi_index, (coords, (size, 3, 5)), {"order": "F"}
    if case == "unravel_index_order":
        indices = module.asarray(np.arange(size, dtype=np.int64) * 7)
        return module.unravel_index, (indices, (size, 3, 5)), {"order": "F"}
    if case in ("fmax_zero_out", "fmin_zero_out"):
        return (
            getattr(module, case.split("_")[0]),
            (source, 0.0),
            {"out": module.zeros((size, 3))},
        )
    if case == "unique_nan_rows":
        data = array(np.column_stack((np.full(size, np.nan), np.arange(size) % 7)))
        return (
            module.unique,
            (data,),
            {"axis": 0, "return_index": True, "return_counts": True},
        )
    if case == "index_memoryview":
        import array as python_array

        indices = python_array.array("q", range(size - 1, -1, -1))
        indices = module.asarray(memoryview(indices))
        return source.__getitem__, (indices,), {}
    if case == "add_casting_unsafe":
        destination = module.zeros((size, 3), dtype=int)
        return module.add, (source, 0.5), {"out": destination, "casting": "unsafe"}
    if case == "add_output_broadcast":
        destination = module.zeros((2, size, 3))
        return module.add, (source, 0.5), {"out": destination}
    if case == "divmod_partial_out":
        destination = module.zeros((size, 3))
        return module.divmod, (source, 2.0), {"out": (None, destination)}
    if case == "unique_equal_nan":
        data = array(np.resize(np.array([float("nan"), 1.0, float("nan"), 2.0]), size))
        return module.unique, (data,), {"equal_nan": False, "return_counts": True}
    if case in ("concatenate_dtype", "stack_dtype"):
        return (
            getattr(module, case.removesuffix("_dtype")),
            ((source, source),),
            {"dtype": int, "casting": "unsafe"},
        )
    if case in ("array_copy", "asarray_copy"):
        return getattr(module, case.removesuffix("_copy")), (source,), {"copy": False}
    if case == "astype_copy":
        return source.astype, (float,), {"copy": False}
    if case == "reshape_copy":
        return module.reshape, (source, (3, size)), {"copy": True}
    if case == "method_reshape_copy":
        return source.reshape, ((3, size),), {"copy": True}
    if case in ("var_dtype", "std_dtype"):
        return (
            getattr(module, case.removesuffix("_dtype")),
            (source,),
            {"dtype": float, "axis": 1},
        )
    if case in ("sort_descending", "argsort_descending"):
        name = case.split("_")[0]
        if module is np:
            # A stable descending reference for finite float inputs.
            if name == "argsort":
                return lambda a: np.argsort(-a, axis=1, kind="stable"), (source,), {}
            return (
                lambda a: np.flip(np.sort(a, axis=1, kind="stable"), axis=1),
                (source,),
                {},
            )
        return getattr(module, name), (source,), {"axis": 1, "descending": True}
    if case in ("cumsum_dtype", "cumprod_dtype", "prod_dtype", "nansum_dtype"):
        return (
            getattr(module, case.removesuffix("_dtype")),
            (source,),
            {"axis": 1, "dtype": int},
        )
    if case == "tobytes_order":
        return source.tobytes, (), {"order": "F"}
    if case == "index_range":
        return source.__getitem__, (range(size - 1, -1, -1),), {}
    if case == "index_tuple":
        return source.__getitem__, (((size - 1, 0), slice(None)),), {}
    if case in ("var_correction", "std_correction"):
        return (
            getattr(module, case.split("_")[0]),
            (source,),
            {"axis": 1, "correction": 1},
        )
    if case == "diff_boundaries":
        return module.diff, (source,), {"axis": 1, "prepend": 0, "append": 1, "n": 2}
    if case == "clip_aliases":
        return module.clip, (source,), {"min": -1, "max": 3}
    if case.endswith("_like_shape"):
        name = case.removesuffix("_shape")
        args = (source, 3) if name == "full_like" else (source,)
        return getattr(module, name), args, {"shape": (size, 2), "dtype": int}
    if case == "astype_dtype":
        return source.astype, (int,), {}
    if case == "asarray_dtype":
        return module.asarray, (source,), {"dtype": int}
    if case == "ascontiguousarray_dtype":
        return module.ascontiguousarray, (source[::-1, ::-1],), {"dtype": int}
    if case == "transpose_axes":
        return module.transpose, (source,), {"axes": (1, 0)}
    if case == "moveaxis_axes":
        return module.moveaxis, (source,), {"source": 1, "destination": 0}
    if case in ("take_wrap", "take_clip"):
        indices = array(np.array([-2, 0, 4], dtype=np.int64))
        return module.take, (source, indices), {"axis": 1, "mode": case[5:]}
    if case == "diff_order_axis":
        return module.diff, (source,), {"n": 2, "axis": 1}
    if case == "cumsum_axis":
        return module.cumsum, (source,), {"axis": 1}
    if case in ("var_ddof", "std_ddof"):
        return (
            getattr(module, case.split("_")[0]),
            (source,),
            {
                "axis": 1,
                "ddof": 1,
                "keepdims": True,
            },
        )
    if case == "stack_axis":
        return module.stack, ((source, source[::-1]),), {"axis": -1}
    if case == "concatenate_axis":
        return module.concatenate, ((source, source[::-1]),), {"axis": 1}
    if case == "meshgrid_sparse":
        vector = array(np.arange(size, dtype=float))
        return (
            module.meshgrid,
            (vector, array(np.array([2.0, 5.0]))),
            {
                "indexing": "ij",
                "sparse": True,
                "copy": False,
            },
        )
    if case == "array_split_axis":
        return module.array_split, (source, 3), {"axis": 0}
    if case == "searchsorted_right":
        vector = array(np.arange(size, dtype=float))
        return (
            module.searchsorted,
            (vector, array(np.array([-1.0, 1.0, float(size)]))),
            {
                "side": "right",
            },
        )
    if case == "bincount_weights":
        indices = array(np.arange(size, dtype=np.int64) % 7)
        weights = array(np.linspace(-2, 3, size))
        return module.bincount, (indices,), {"weights": weights, "minlength": 9}
    if case == "interp_period":
        query = array(np.linspace(-90, 450, size))
        return (
            module.interp,
            (
                query,
                array(np.array([0.0, 90, 180, 270])),
                array(np.array([0.0, 1, 0, -1])),
            ),
            {"period": 360},
        )
    if case == "unique_options":
        vector = array(np.arange(size, dtype=np.int64) % 7)
        return (
            module.unique,
            (vector,),
            {
                "return_index": True,
                "return_inverse": True,
                "return_counts": True,
            },
        )
    if case == "vecdot_axes_keepdims":
        return (
            module.vecdot,
            (source, source.T),
            {
                "axes": [(1,), (0,), (0,)],
                "keepdims": True,
            },
        )
    if case == "count_nonzero_keepdims":
        return module.count_nonzero, (source,), {"axis": 1, "keepdims": True}
    if case in (
        "argmax_keepdims",
        "argmin_keepdims",
        "nanmax_keepdims",
        "nanmin_keepdims",
        "nansum_keepdims",
        "ptp_keepdims",
        "norm_keepdims",
    ):
        name = case.removesuffix("_keepdims")
        operation = module.linalg.norm if name == "norm" else getattr(module, name)
        return operation, (source,), {"axis": 1, "keepdims": True}
    if case.startswith(("isclose_", "allclose_")):
        name, option = case.split("_", 1)
        if option == "rtol":
            left = source + 10.0
            return (
                getattr(module, name),
                (left, left + 0.01),
                {"rtol": 0.002, "atol": 0.0},
            )
        if option == "atol":
            left = source * 0.0
            return (
                getattr(module, name),
                (left, left + 0.01),
                {"rtol": 0.0, "atol": 0.02},
            )
        data = values.copy()
        data[0, 0] = np.nan
        return getattr(module, name), (array(data), array(data)), {"equal_nan": True}
    if case == "array_equal_equal_nan":
        data = values.copy()
        data[0, 0] = np.nan
        return module.array_equal, (array(data), array(data)), {"equal_nan": True}
    if case == "round_negative_decimals":
        return module.round, (source * 12.5,), {"decimals": -1}
    if case == "frombuffer_count_offset":
        storage = bytearray(np.arange(size + 1, dtype=np.float64).tobytes())
        return (
            module.frombuffer,
            (storage,),
            {"dtype": float, "count": size, "offset": 8},
        )
    if case == "fromiter_count":
        # Each call needs a fresh iterator. Include its creation for both backends.
        return lambda: module.fromiter(iter(range(size)), dtype=int, count=size), (), {}
    if case == "clip_bounds":
        return module.clip, (source, -2.5, 3.5), {}
    if case == "round_decimals":
        return module.round, (source / 7,), {"decimals": 2}
    raise ValueError(case)


def assert_result(actual, expected):
    """Compare values, structure, and shape against NumPy."""
    if isinstance(expected, bytes):
        assert actual == expected
    elif isinstance(expected, (tuple, list)):
        assert isinstance(actual, (tuple, list))
        assert len(actual) == len(expected)
        for left, right in zip(actual, expected):
            assert_result(left, right)
    else:
        assert np.shape(actual) == np.shape(expected)
        assert np.asarray(actual).dtype == np.asarray(expected).dtype
        np.testing.assert_allclose(
            np.asarray(actual),
            np.asarray(expected),
            rtol=1e-12,
            atol=1e-12,
            equal_nan=True,
        )


def assert_argument_result(case, actual, expected):
    if case in ("empty_like_shape", "empty_dtype", "empty_like_dtype", "randint_dtype"):
        assert actual.shape == expected.shape
        assert np.asarray(actual).dtype == expected.dtype
    else:
        assert_result(actual, expected)


@pytest.mark.parametrize("case", CASES)
@pytest.mark.parametrize("size", [8, 512])
def test_public_argument_results(case, size):
    operation, args, options = argument_case(case, size, "nvarray")
    reference, ref_args, ref_options = argument_case(case, size, "numpy")
    actual, expected = operation(*args, **options), reference(*ref_args, **ref_options)
    assert_argument_result(case, actual, expected)


def test_argument_fixtures_preserve_sharing_and_buffer_offsets():
    operation, args, options = argument_case("frombuffer_count_offset", 8, "nvarray")
    result = operation(*args, **options)
    result[0] = 91
    assert np.frombuffer(args[0], dtype=float)[1] == 91
    operation, args, options = argument_case("meshgrid_sparse", 8, "nvarray")
    result = operation(*args, **options)
    args[0][0] = 97
    assert result[0][0, 0] == 97


@pytest.mark.parametrize("case", CASES)
@pytest.mark.parametrize("size", [8, 512])
@pytest.mark.parametrize("backend", ["numpy", "nvarray"])
def test_public_argument_benchmark(benchmark, case, size, backend):
    operation, args, options = argument_case(case, size, backend)
    from benchmarks.full_benchmark import has_output

    benchmark.extra_info["output_reuse"] = has_output(options)
    reference, ref_args, ref_options = argument_case(case, size, "numpy")
    expected = reference(*ref_args, **ref_options)
    # Amortize timer overhead for short public calls, keeping the same
    # callable and arguments as the larger fixtures.
    iterations = 200 if size == 8 else 10
    actual = benchmark.pedantic(
        operation,
        args=args,
        kwargs=options,
        rounds=20,
        iterations=iterations,
        warmup_rounds=2,
    )
    assert_argument_result(case, actual, expected)
