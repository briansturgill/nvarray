"""Execute every public spelling with the actual descriptor and bound arguments."""

from importlib import import_module
import inspect

import numpy as np
import pytest

import nvarray as nv
from nvarray import _core
from tests import test_output_api as output

checklist = import_module("AI Files.tools.public_api_checklist")
ENTRIES = {api: (kind, value, sig) for api, kind, value, sig in checklist.entries()}
ALIASES = dict(
    absolute="abs",
    bitwise_invert="invert",
    bitwise_not="invert",
    true_divide="divide",
    mod="remainder",
    pow="power",
    deg2rad="radians",
    rad2deg="degrees",
    around="round",
)


def describe(value):
    if isinstance(value, (np.ndarray, nv.nvarray)):
        return dict(
            dtype=str(np.dtype(value.dtype)), shape=value.shape, strides=value.strides
        )
    if isinstance(value, (list, tuple)):
        return [describe(v) for v in value]
    if isinstance(value, (bytes, memoryview)):
        return dict(length=len(value), type=type(value).__name__)
    return repr(value)


def observe(request, api, args, kwargs, *, error=None):
    """Start after fixture setup. Save a witness only for an executed call."""
    kind, operation, signature = ENTRIES[api]
    bound = signature.bind(*args, **kwargs) if signature else None
    arguments = {} if not bound else dict(bound.arguments)
    defaults = []
    if bound:
        bound.apply_defaults()
        defaults = [key for key in bound.arguments if key not in arguments]
    details = dict(
        api=api,
        arguments={k: describe(v) for k, v in arguments.items()},
        defaults=defaults,
        keywords=sorted(kwargs),
        error=error and error.__name__,
    )
    if hasattr(_core, "_trace_start"):
        _core._trace_end()
        _core._audit_reset()
        _core._trace_start()
    try:
        if kind == "property":
            result = operation.__get__(*args)
        elif not callable(operation) or (kind == "builtin type alias" and not args):
            result = operation
        elif error:
            with pytest.raises(error):
                operation(*args, **kwargs)
            result = None
        else:
            result = operation(*args, **kwargs)
    finally:
        if hasattr(_core, "_trace_end"):
            details["markers"] = _core._trace_end()
            details["work"] = _core._audit_counts()[1]
    details["result"] = describe(result) if not callable(result) else "callable"
    request.node.user_properties.append(("subject", details))
    return result


def compare(actual, expected):
    if isinstance(expected, (tuple, list)):
        assert len(actual) == len(expected)
        for a, b in zip(actual, expected, strict=True):
            compare(a, b)
    elif isinstance(expected, (np.dtype, type)):
        assert np.dtype(actual) == np.dtype(expected)
    elif isinstance(expected, (str, bytes)) or expected is None:
        assert actual == expected
    else:
        a, b = np.asarray(actual), np.asarray(expected)
        assert a.shape == b.shape
        assert a.dtype == b.dtype
        if b.dtype.kind == "f":
            np.testing.assert_allclose(a, b, rtol=2e-13, atol=1e-15)
        else:
            np.testing.assert_array_equal(a, b)


def operator_case(request, api, name):
    x = np.array([1, 2, 3], dtype=np.int64)
    if name in ("__bool__", "__int__", "__float__"):
        x = np.array([2])
    if name == "__itruediv__":
        x = x.astype(float)
    a = nv.array(x.copy())
    extra = {
        "__contains__": (2,),
        "__setitem__": (1, 8),
        "__getitem__": (slice(None, None, -1),),
        "__matmul__": (x.copy(),),
        "__rmatmul__": (x.copy(),),
    }
    if name == "__delitem__":
        observe(request, api, (a, 0), {}, error=NotImplementedError)
        compare(a, x)
        return
    if name in ("__float__", "__int__"):
        observe(request, api, (a,), {}, error=TypeError)
        compare(a, x)
        return
    unary = (
        "__abs__",
        "__bool__",
        "__float__",
        "__int__",
        "__invert__",
        "__iter__",
        "__len__",
        "__neg__",
        "__pos__",
        "__reduce__",
        "__repr__",
        "__reversed__",
    )
    args = extra.get(name, () if name in unary else (2,))
    result = observe(
        request,
        api,
        (a, *(nv.array(v) if isinstance(v, np.ndarray) else v for v in args)),
        {},
    )
    if name == "__repr__":
        assert result == "nvarray([1, 2, 3], dtype=int)"
    elif name == "__reduce__":
        restore, data = result
        compare(restore(*data), x)
    elif name in ("__iter__", "__reversed__"):
        compare(list(result), list(x if name == "__iter__" else x[::-1]))
    elif name == "__bool__":
        assert result is True
    else:
        expected = getattr(x, name)(*args)
        compare(result, expected)
        compare(a, x)
        if name.startswith("__i") and name not in unary:
            assert result is a


def array_case(request, api, name, kind):
    x = np.arange(6).reshape(2, 3)
    a = nv.array(x)
    if kind == "property":
        actual = observe(request, api, (a,), {})
        compare(actual, False if name == "readonly" else getattr(x, name))
        return
    extra = {"astype": (float,), "reshape": (3, 2), "transpose": (1, 0)}
    args = extra.get(name, ())
    actual = observe(request, api, (a, *args), {})
    if name == "readonly_view":
        compare(actual, x)
        assert actual.readonly and np.shares_memory(np.asarray(a), np.asarray(actual))
    elif name == "tolistoftuples":
        assert actual == [tuple(v) for v in x]
    elif name == "totuples":
        assert actual == tuple(tuple(v) for v in x)
    else:
        compare(actual, getattr(x, name)(*args))


def operands(name, module):
    """Return independently prepared operands for both backends."""
    canonical = ALIASES.get(name, name)
    if canonical in output.CASES:
        _, args, kwargs, _ = output.output_case(canonical, 17, module)
        kwargs.pop("out")
        return args, kwargs
    x = module.array([0.2, 0.6, 0.8])
    y = module.array([0.1, 0.6, 0.4])
    idx = module.array([2, 0, 1])
    mat = module.array([[1.0, 2.0], [3.0, 4.0]])
    pairs = (
        "allclose",
        "array_equal",
        "array_equiv",
        "broadcast_arrays",
        "cross",
        "distance",
        "inner",
        "isclose",
        "meshgrid",
        "squared_distance",
    )
    if name in pairs:
        return (x, y), {}
    if name in ("hstack", "vstack", "column_stack"):
        return ((x, y),), {}
    if name in ("det", "determinant", "diagonal", "fliplr", "transpose"):
        return (mat,), {}
    if name in ("expand_dims", "rollaxis"):
        return (mat,), {"axis": 1}
    if name == "fromiter":
        return ((2, 3, 4),), {"dtype": int}
    if name in ("zeros", "empty", "ones", "nvarray", "eye", "identity"):
        return (3,), {}
    return {
        "arange": (17,),
        "array_split": (x, 2),
        "bincount": (idx,),
        "broadcast_shapes": ((3, 1), (1, 2)),
        "broadcast_to": (x, (2, 3)),
        "coplanar": (
            module.array(
                [[0.0, 0.0, 0.0], [1.0, 0.0, 0.0], [0.0, 1.0, 0.0], [2.0, 2.0, 0.0]]
            ),
        ),
        "frombuffer": (np.arange(3.0).tobytes(),),
        "full": ((2, 3), 5.0),
        "full_like": (x, 5.0),
        "indices": ((2, 3),),
        "interp": (x, (0.0, 1.0), (1.0, 3.0)),
        "ix_": (idx, idx),
        "linspace": (0.0, 1.0),
        "moveaxis": (mat, 0, 1),
        "ravel_multi_index": ((idx, idx), (3, 3)),
        "repeat": (x, 2),
        "reshape": (x, (1, 3)),
        "result_type": (x, int),
        "roll": (x, 1),
        "searchsorted": (x, y),
        "split": (x, 3),
        "tile": (x, (2, 1)),
        "unravel_index": (idx, (2, 3)),
        "where": (x > 0.3, x, y),
    }.get(name, (x,)), {}


def reference(name):
    custom = {
        "distance": lambda a, b: np.linalg.norm(b - a),
        "squared_distance": lambda a, b: np.dot(b - a, b - a),
        "squared_length": lambda a: np.dot(a, a),
        "normalize": lambda a: a / np.linalg.norm(a),
        "coplanar": lambda p: np.linalg.matrix_rank(p - p[0]) < 3,
        "norm": np.linalg.norm,
        "det": np.linalg.det,
        "determinant": np.linalg.det,
        "nvarray": np.zeros,
    }
    return custom[name] if name in custom else getattr(np, name)


@pytest.mark.parametrize("api", sorted(ENTRIES))
def test_public_path(request, api):
    kind, operation, signature = ENTRIES[api]
    name = api.rsplit(".", 1)[1]
    if kind == "operator":
        return operator_case(request, api, name)
    if api.startswith("nvarray.nvarray."):
        return array_case(request, api, name, kind)
    if kind == "builtin type alias":
        target = dict(int64=int, intp=int, float64=float, bool=bool)[name]
        assert observe(request, api, (), {}) is target
        if signature:
            assert observe(request, api, (2,), {}) == target(2)
    elif kind == "constant or namespace":
        result = observe(request, api, (), {})
        if name in ("linalg", "random"):
            assert callable(getattr(result, "norm" if name == "linalg" else "rand"))
        elif name == "nan":
            assert np.isnan(result)
        else:
            compare(result, getattr(np, name))
    elif name in ("get_vector_math", "set_vector_math", "vector_math"):
        previous = nv.get_vector_math()
        try:
            if name == "get_vector_math":
                assert observe(request, api, (), {}) is previous
            elif name == "set_vector_math":
                assert observe(request, api, (not previous,), {}) is None
                assert nv.get_vector_math() is not previous
            else:
                with observe(request, api, (not previous,), {}):
                    assert nv.get_vector_math() is not previous
                assert nv.get_vector_math() is previous
        finally:
            nv.set_vector_math(previous)
    elif name in ("seed", "rand", "randint", "uniform"):
        args = {
            "seed": (11,),
            "rand": (2, 3),
            "randint": (1, 5),
            "uniform": (1.0, 5.0),
        }[name]
        kwargs = {} if name in ("seed", "rand") else {"size": (2, 3)}
        nv.random.seed(11)
        first = nv.random.rand(2, 3) if name == "seed" else None
        result = observe(request, api, args, kwargs)
        if name == "seed":
            assert result is None
            compare(nv.random.rand(2, 3), first)
        else:
            assert result.shape == (2, 3)
            assert result.dtype is (int if name == "randint" else float)
            lower, upper = (0, 1) if name == "rand" else (1, 5)
            assert np.all(np.asarray(result) >= lower) and np.all(
                np.asarray(result) < upper
            )
    else:
        args, options = operands(name, np)
        expected = reference(name)(*args, **options)
        args, options = operands(name, nv)
        actual = observe(request, api, args, options)
        if name in ("empty", "empty_like"):
            assert (
                actual.shape == expected.shape
                and np.dtype(actual.dtype) == expected.dtype
            )
            actual[...] = 4
            assert np.all(np.asarray(actual) == 4)
        else:
            compare(actual, expected)


def output_entries():
    for api, (_, _, signature) in sorted(ENTRIES.items()):
        if signature and "out" in signature.parameters:
            yield api


@pytest.mark.parametrize("api", list(output_entries()))
def test_public_output_path(request, api):
    """Exercise output forwarding even through aliases and method descriptors."""
    name = api.split(".")[-1]
    method = api.startswith("nvarray.nvarray.")
    source = ALIASES.get(name, {"max": "amax", "min": "amin"}.get(name, name))
    signature = ENTRIES[api][2]
    _, args, kwargs, expected = output.output_case(source, 17, nv)
    if "casting" in signature.parameters:
        kwargs["casting"] = "unsafe"
    if "keepdims" in signature.parameters:
        kwargs["keepdims"] = True
        expected = np.expand_dims(expected, -1)
        kwargs["out"] = nv.empty(expected.shape, dtype=kwargs["out"].dtype)
    if method:
        assert isinstance(args[0], nv.nvarray)
    actual = observe(request, api, args, kwargs)
    if name == "divmod":
        assert all(a is b for a, b in zip(actual, kwargs["out"], strict=True))
    else:
        assert actual is kwargs["out"]
    compare(actual, expected)


@pytest.mark.parametrize("api", list(output_entries()))
def test_public_output_rejection(request, api):
    name = api.split(".")[-1]
    source = ALIASES.get(name, {"max": "amax", "min": "amin"}.get(name, name))
    _, args, kwargs, _ = output.output_case(source, 5, nv)
    destination = nv.full(
        (2, 7),
        -101,
        dtype=kwargs["out"].dtype if name in ("argmin", "argmax") else float,
    )
    kwargs["out"] = (
        (destination, destination.copy()) if name == "divmod" else destination
    )
    observe(request, api, args, kwargs, error=ValueError)
    compare(destination, np.full((2, 7), -101, dtype=destination.dtype))


def options(module):
    a = module.array([[3, 1, 2], [4, 2, 1]])
    x = module.array([2.5, 1.25, -1.25])
    i = module.array([1, 0, 1])
    y = module.array([1.4, 0.0, float("nan")])
    z = module.array([1.5, 0.02, float("nan")])
    return {
        **{
            name: ((y, z), dict(rtol=0.1, atol=0.03, equal_nan=True))
            for name in ("allclose", "isclose")
        },
        "array_equal": ((y, y), dict(equal_nan=True)),
        "arange": ((-5,), dict(stop=13, step=3, dtype=float)),
        **{
            name: ((a,), dict(axis=0, kind="stable", descending=True))
            for name in ("sort", "argsort")
        },
        **{name: ((x,), dict(decimals=1)) for name in ("round", "around")},
        **{name: ((a,), dict(copy=False, dtype=int)) for name in ("array", "asarray")},
        "ascontiguousarray": ((a.T,), dict(dtype=float)),
        **{name: ((a, 3), dict(axis=1)) for name in ("split", "array_split")},
        "bincount": ((i,), dict(weights=x, minlength=4)),
        "clip": ((a,), dict(min=2, max=3)),
        **{name: (((a, a),), dict(dtype=float)) for name in ("stack", "concatenate")},
        "count_nonzero": ((a,), dict(axis=1, keepdims=True)),
        **{
            name: ((a,), dict(axis=1, dtype=float))
            for name in ("prod", "cumsum", "cumprod", "nansum", "mean", "sum")
        },
        **{name: ((x,), dict(k=-1)) for name in ("diag", "diagflat")},
        "diagonal": ((a,), dict(offset=1, axis1=1, axis2=0)),
        "diff": ((a,), dict(n=2, axis=0, prepend=0, append=9)),
        **{
            name: ((3,), dict(dtype=int))
            for name in ("empty", "nvarray", "zeros", "ones", "identity")
        },
        "full": ((3, 1.5), dict(dtype=int)),
        **{
            name: ((a,), dict(shape=(3, 4), dtype=float))
            for name in ("zeros_like", "ones_like", "empty_like")
        },
        "full_like": ((a, 0.25), dict(shape=(3, 4), dtype=float)),
        "eye": ((3,), dict(M=4, k=1, dtype=int)),
        "flip": ((a,), dict(axis=1)),
        "frombuffer": (
            (np.arange(5, dtype=np.int64).tobytes(),),
            dict(dtype=int, offset=8, count=2),
        ),
        "fromiter": (((1, 2, 3),), dict(dtype=int, count=2)),
        "indices": (((2, 3),), dict(dtype=float, sparse=True)),
        "interp": ((x, (0.0, 1.0), (0.0, 3.0)), dict(left=-2.0, right=4.0)),
        "interp-period": ((x, (0.0, 1.0), (0.0, 3.0)), dict(period=2.0)),
        "linspace": (
            (x, x + 2),
            dict(num=5, endpoint=False, retstep=True, axis=1, dtype=float),
        ),
        "meshgrid": ((x, i), dict(copy=False, indexing="ij", sparse=True)),
        "norm": ((a,), dict(axis=1, keepdims=True, ord=1)),
        "ravel_multi_index": (((i, i + 2), (3, 3)), dict(mode="wrap", order="F")),
        "repeat": ((a, 2), dict(axis=1)),
        "reshape": ((a, (3, 2)), dict(copy=True)),
        "roll": ((a, 1), dict(axis=1)),
        "rollaxis": ((a,), dict(axis=0, start=2)),
        "searchsorted": ((module.array([0, 1, 1]), i), dict(side="right")),
        "size": ((a,), dict(axis=1)),
        "squeeze": ((a[:, None, :],), dict(axis=1)),
        **{name: ((a,), dict(ddof=1, dtype=float)) for name in ("var", "std")},
        **{name + "-correction": ((a,), dict(correction=2)) for name in ("var", "std")},
        "take": ((a, [-1, 10]), dict(mode="clip")),
        "trace": ((a,), dict(offset=1, dtype=float)),
        "transpose": ((a,), dict(axes=(0, 1))),
        "unique": (
            (a,),
            dict(
                axis=0,
                return_counts=True,
                return_inverse=True,
                return_index=True,
                equal_nan=False,
            ),
        ),
        "unravel_index": ((i, (2, 3)), dict(order="F")),
        "vecdot": ((a, a.T), dict(axes=[(1,), (0,), (0,)], keepdims=True)),
        "astype": ((a, int), dict(copy=False)),
        "tobytes": ((a,), dict(order="F")),
        "randint": ((0, 2), dict(size=32, dtype=bool)),
        "__pow__": ((a, 2, 3), {}),
        "__rpow__": ((a, 2, 3), {}),
    }


def optional_cases():
    for tag in options(np):
        for api in sorted(ENTRIES):
            if api in ("nvarray.nvarray.size", "nvarray.nvarray.transpose"):
                continue
            if tag.split("-")[0] == api.rsplit(".", 1)[1]:
                yield api, tag


@pytest.mark.parametrize("api,tag", list(optional_cases()))
def test_public_options(request, api, tag):
    name = api.rsplit(".", 1)[1]
    args, kwargs = options(nv)[tag]
    if name in ("__pow__", "__rpow__"):
        observe(request, api, args, kwargs, error=TypeError)
        compare(args[0], options(np)[tag][0][0])
        return
    actual = observe(request, api, args, kwargs)
    if name == "randint":
        assert actual.dtype is bool and actual.shape == (32,)
        return
    inputs, opts = options(np)[tag]
    if name in ("sort", "argsort"):
        expected = np.flip(getattr(np, name)(*inputs, axis=0, kind="stable"), axis=0)
    elif api.startswith("nvarray.nvarray."):
        expected = getattr(inputs[0], name)(*inputs[1:], **opts)
    else:
        expected = reference(name)(*inputs, **opts)
    if name in ("empty", "empty_like"):
        assert (
            actual.shape == expected.shape and np.dtype(actual.dtype) == expected.dtype
        )
    else:
        compare(actual, expected)
    if "copy" in kwargs and name != "meshgrid":
        assert np.shares_memory(actual, args[0]) == (not kwargs["copy"])
