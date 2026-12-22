"""Discriminating inputs for options that can have no effect on the smoke fixture."""
import numpy as np

import nvarray as nv
from tests import test_public_paths as public


def cases():
    explicit = {
        "array": ("dtype",), "asarray": ("dtype", "copy"), "meshgrid": ("copy",),
        "mean": ("dtype",), "var": ("dtype",), "std": ("dtype",), "linspace": ("dtype",),
        "where": ("x", "y"), "unique": ("equal_nan",), "diagonal": ("axes-pair",),
        "trace": ("axes-pair",), "split": ("axis",), "vecdot": ("axes",),
        "squeeze": ("axis",), "uniform": ("bounds",), "randint": ("size",),
        "take": ("mode",), "ravel_multi_index": ("mode",),
    }
    for api, (_, _, signature) in public.ENTRIES.items():
        if not signature:
            continue
        name = api.rsplit(".", 1)[-1]
        for field in ("casting", "order", "keepdims", "kind"):
            if field in signature.parameters and not (field == "order" and name in
                    {"tobytes", "ravel_multi_index", "unravel_index"}):
                yield "effect", api, field
                if field == "casting":
                    yield "effect", api, "cast-destination"
        for tag in explicit.get(name, ()):
            yield "effect", api, tag


def check(request, api, tag):
    name = api.rsplit(".", 1)[-1]
    ref = public.ALIASES.get(name, name)
    observe = public.observe
    compare = public.compare
    data = np.array([[1, 0, 3], [4, 5, 0]])
    a = nv.array(data)
    if tag == "cast-destination":
        _, args, options, expected = public.output.output_case(ref, 5, nv)
        values = expected if isinstance(expected, tuple) else (expected,)
        dtype = float if values[0].dtype.kind in "bi" else int
        dest = tuple(nv.full(v.shape, -7, dtype=dtype) for v in values)
        options["out"] = dest if isinstance(expected, tuple) else dest[0]
        observe(request, api, args, dict(options, casting="no"), error=TypeError)
        for buf in dest:
            compare(buf, np.full(buf.shape, -7, dtype=dtype))
        result = observe(request, api, args, dict(options, casting="unsafe"))
        actual = result if isinstance(expected, tuple) else (result,)
        for buf, out, value in zip(actual, dest, values, strict=True):
            assert buf is out
            compare(buf, value.astype(dtype))
    elif tag == "casting":
        # Invalid options must be rejected before writing to a user's destination.
        _, args, options, _ = public.output.output_case(ref, 5, nv)
        dest = options["out"]
        outputs = dest if isinstance(dest, tuple) else (dest,)
        for buf in outputs:
            buf[...] = True if buf.dtype is bool else -3
        before = [np.array(buf, copy=True) for buf in outputs]
        observe(request, api, args, dict(options, casting="invalid"), error=ValueError)
        for buf, snapshot in zip(outputs, before, strict=True):
            compare(buf, snapshot)
    elif tag == "order":
        # Supplying out would hide the layout difference between K and C.
        unary = {"abs", "negative", "floor", "square", "sqrt", "invert", "logical_not",
                 "isfinite", "isinf", "isposinf", "isneginf", "isnan", "signbit"}
        if ref not in {"bitwise_and", "bitwise_xor", "bitwise_or", "invert"}:
            data = data.astype(float)
        x = (data + 1).T
        args = (x,) if ref in unary else (x, (data + 2).T)
        inputs = tuple(nv.array(v.T).T for v in args)
        result = observe(request, api, inputs, {"order": "K"})
        expected = getattr(np, ref)(*args)
        compare(result, expected)
        assert np.asarray(result).flags.f_contiguous
        assert all(not np.shares_memory(np.asarray(result), v) for v in inputs)
    elif tag == "keepdims":
        args = (data, data) if name == "vecdot" else (data,)
        options = dict(axis=0, keepdims=True)
        expected = public.reference(ref)(*args, **options)
        compare(observe(request, api, tuple(nv.array(x) for x in args), options), expected)
    elif tag == "kind":
        observe(request, api, (a,), {"kind": "invalid"}, error=ValueError)
    elif tag == "mode":
        args = (a, [0]) if name == "take" else (([0], [1]), (2, 3))
        observe(request, api, args, {"mode": "invalid"}, error=ValueError)
    elif tag == "dtype":
        if name == "std":
            observe(request, api, (a,), dict(dtype=int), error=TypeError)
        elif name in ("mean", "var"):
            compare(observe(request, api, (a,), dict(axis=1, dtype=int)),
                    getattr(np, name)(data, axis=1, dtype=int))
        elif name == "linspace":
            compare(observe(request, api, (0, 8, 5), dict(dtype=int)), np.arange(0, 10, 2))
        else:
            compare(observe(request, api, (a,), dict(dtype=float)), data.astype(float))
    elif tag == "copy":
        if name == "asarray":
            result = observe(request, api, (a,), dict(copy=True))
            compare(result, data)
            assert not np.shares_memory(a, result)
        else:
            args = (a[0], a[1])
            result = observe(request, api, args, dict(copy=False))
            compare(result, np.meshgrid(*data))
            assert all(np.shares_memory(x, y) for x, y in zip(args, result, strict=True))
    elif tag == "equal_nan":
        x = np.array([np.nan, 1., 1., np.nan])
        compare(observe(request, api, (nv.array(x),), dict(equal_nan=False)), np.unique(x, equal_nan=False))
    elif tag in ("x", "y"):
        observe(request, api, (a > 0,), {tag: a}, error=ValueError)
    elif tag == "axes-pair":
        x = np.arange(120).reshape(2, 3, 4, 5)
        opts = dict(axis1=2, axis2=3)
        compare(observe(request, api, (nv.array(x),), opts), getattr(np, name)(x, **opts))
    elif name == "squeeze":
        compare(observe(request, api, (a[:, None, :, None],), dict(axis=1)), data[:, :, None])
    elif name == "split":
        x = np.arange(8).reshape(2, 4)
        compare(observe(request, api, (nv.array(x), 2), dict(axis=1)), np.split(x, 2, axis=1))
    elif name == "vecdot":
        compare(observe(request, api, (a, a), dict(axes=[(0,), (0,), ()])), np.sum(data * data, axis=0))
    elif name == "uniform":
        nv.random.seed(329)
        result = observe(request, api, (-4., -3.), dict(size=32))
        assert isinstance(result, nv.nvarray) and result.shape == (32,)
        assert np.all(np.asarray(result) >= -4.) and np.all(np.asarray(result) < -3.)
    elif name == "randint":
        nv.random.seed(329)
        result = observe(request, api, (1, 8), dict(size=32))
        assert isinstance(result, nv.nvarray) and result.shape == (32,)
        assert np.all(np.asarray(result) >= 1) and np.all(np.asarray(result) < 8)
    else:
        raise AssertionError((name, tag))
