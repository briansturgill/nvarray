"""Matched calls for ordinary inputs that reached Python operations in bulk loops."""

from functools import partial
import warnings

import numpy as np


def cases():
    for n in (576, 10000):
        for scalar in (1, 1.0):
            for reverse in (False, True):
                for reuse in (False, True):
                    label = f"logical and: int64 / {type(scalar).__name__} scalar"
                    if reverse:
                        label += " first"
                    if reuse:
                        label = "Output reuse: " + label
                    yield label, n, "logical_and", scalar, reverse, reuse
        for kind in (bool, int, float):
            for scalar in (True,) if kind is bool else (-2, 1.5):
                label = f"Output reuse: assign {type(scalar).__name__} to {kind.__name__}"
                yield label, n, "assign", scalar, kind, True
        yield "Output reuse: divmod interleaved", n, "divmod", None, False, True
        yield "coplanar: integer points", n, "coplanar", None, False, False
        yield "mean: empty rows", n, "mean", None, False, False


def plane(points):
    a, b, c = points[:3]
    return bool(np.all((points[3:] - a) @ np.cross(b - a, c - a) == 0))


def assign(scalar, *, out):
    out[:] = scalar
    return out


def pair(module, size, op, scalar, variant, reuse):
    runs = []
    for backend in (np, module):
        if op == "logical_and":
            x = backend.array(np.arange(size, dtype=np.int64) - size // 2)
            args = (scalar, x) if variant else (x, scalar)
            kwargs = {"out": backend.empty(size, dtype=bool)} if reuse else {}
            run = partial(backend.logical_and, *args, **kwargs)
        elif op == "assign":
            run = partial(assign, scalar, out=backend.empty(size, dtype=variant))
        elif op == "divmod":
            storage = backend.empty(2 * size, dtype=int)
            run = partial(backend.divmod, backend.arange(size), 3, out=(storage[::2], storage[1::2]))
        elif op == "coplanar":
            points = np.zeros((size, 3), dtype=np.int64)
            points[:, 0] = np.arange(size) % 71
            points[:, 1] = np.arange(size) % 37
            points[2, 0] = 0
            run = partial(plane if backend is np else backend.coplanar, backend.array(points))
        elif op == "mean":
            run = partial(backend.mean, backend.empty((size, 0)), axis=1)
        else:
            raise ValueError(op)
        runs.append(run)
    with warnings.catch_warnings():
        warnings.simplefilter("ignore", RuntimeWarning)
        expected, actual = (run() for run in runs)
    np.testing.assert_array_equal(np.asarray(actual), np.asarray(expected), strict=True)
    if op == "divmod":
        for result, call in zip((expected, actual), runs, strict=True):
            assert all(a is b for a, b in zip(result, call.keywords["out"], strict=True))
    elif reuse:
        assert actual is runs[1].keywords["out"] and expected is runs[0].keywords["out"]
    return runs
