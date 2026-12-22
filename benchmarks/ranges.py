"""Reproducible numeric range fixtures shared by timing and diagnostic runs."""

from functools import partial

import numpy as np

FULL_SIZES = (576, 10000)
SWEEP_SIZES = (3, 60, 576, 1024, 10000, 131072)


def cases(*, sweep=False):
    for n in SWEEP_SIZES if sweep else FULL_SIZES:
        if sweep:
            yield n, "integer stop", (n,), {}
        yield n, "float dtype", (n,), {"dtype": float}
        yield n, "float stop", (float(n),), {}
        yield n, "integer step float dtype", (-5, -5 + 3 * n, 3), {"dtype": float}
        yield n, "fractional step", (0.5, 0.5 + n * 0.25, 0.25), {}
        yield n, "descending float", (1.0, 1.0 - n * 0.5, -0.5), {}
        yield n, "integer step", (-5, -5 + 3 * n, 3), {}
    for n in (0, 1, 2) if sweep else (1, 2):
        yield n, "bool", (n,), {"dtype": bool}
    if sweep:
        yield 2, "bool negative start", (-1, 1), {"dtype": bool}


def pair(module, size, name, args, options):
    expected_type = bool if name.startswith("bool") else int if name in (
        "integer stop", "integer step"
    ) else float
    functions = [partial(backend.arange, *args, **options) for backend in (np, module)]
    reference, result = (np.asarray(run()) for run in functions)
    assert result.shape == (size,) and result.dtype == np.dtype(expected_type), name
    np.testing.assert_array_equal(result, reference, strict=True)
    return functions
