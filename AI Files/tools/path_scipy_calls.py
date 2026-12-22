"""Measure complete SciPy calls with one internal NumPy function replaced."""

import argparse
from contextlib import contextmanager
import gzip
import hashlib
import json
from pathlib import Path
from statistics import median
from timeit import Timer
from types import SimpleNamespace

import numpy as np
import nvarray as nv

SEED = 20261222
SIZES = (16, 576, 35937)
NAMES = {
    "correlation": ("mean", 2),
    "hamming": ("mean", 1),
    "white_tophat": ("subtract", 1),
    "csr_fancy_rows": ("cumsum", 1),
}


def subtract(x, y, *, out):
    nv.subtract(x, y, out=nv.asarray(out, copy=False))
    return out


def cumsum(x, *, out):
    nv.cumsum(x, out=nv.asarray(out, copy=False))
    return out


def fixture(name, n):
    from scipy import ndimage, sparse
    from scipy.ndimage import _morphology
    from scipy.sparse import _compressed
    from scipy.spatial import distance

    rng = np.random.default_rng(SEED)
    x, y = rng.normal(size=(2, n))
    if name == "correlation":
        return distance, lambda: distance.correlation(x, y), nv.mean
    if name == "hamming":
        a, b = x > 0, y > 0
        return distance, lambda: distance.hamming(a, b), nv.mean
    if name == "white_tophat":
        return _morphology, lambda: ndimage.white_tophat(x, size=5), subtract
    if name == "csr_fancy_rows":
        rows = np.arange(n, dtype=np.int64)
        a = sparse.csr_array((x, (rows, rows)), shape=(n, n))
        order = rng.permutation(rows)
        assert a.indptr.dtype == np.int64
        return _compressed, lambda: a[order], cumsum
    raise ValueError(name)


@contextmanager
def substitute(module, name, function):
    # Bind the same module-local namespace on both sides. Never change
    # np itself. Construct the namespace outside the measured interval.
    assert module.np is np
    namespace = SimpleNamespace(**vars(np))
    setattr(namespace, name, function)
    module.np = namespace
    try:
        yield
    finally:
        module.np = np


def check(name, a, b):
    if name == "csr_fancy_rows":
        assert type(a) is type(b) and a.shape == b.shape
        for key in ("indptr", "indices", "data"):
            np.testing.assert_array_equal(getattr(a, key), getattr(b, key), strict=True)
        return 0
    np.testing.assert_allclose(a, b, rtol=2e-14, atol=1e-15, strict=True)
    return float(np.max(np.abs(a - b)))


def measure(name, n):
    module, call, replacement = fixture(name, n)
    operation, expected = NAMES[name]
    calls = 0

    def witness(*args, **kwargs):
        nonlocal calls
        calls += 1
        return replacement(*args, **kwargs)

    reference = call()
    with substitute(module, operation, witness):
        observed = call()
    assert calls == expected, (name, n, calls)
    error = check(name, reference, observed)
    timer = Timer(call)
    iterations = max(1, min(5000, round(0.05 / timer.timeit(5))))
    raw = [[], []]
    functions = [getattr(np, operation), replacement]
    for rep in range(10):
        for i in ((0, 1) if rep % 2 == 0 else (1, 0)):
            with substitute(module, operation, functions[i]):
                elapsed = timer.timeit(iterations)
                check(name, reference, call())
            raw[i].append(elapsed * 1e9 / iterations)
    return dict(
        name=name,
        n=n,
        operation=operation,
        calls=calls,
        iterations=iterations,
        max_error=error,
        reference_type=type(reference).__name__,
        observed_type=type(observed).__name__,
        numpy_ns=raw[0],
        nvarray_ns=raw[1],
    )


def main():
    import scipy

    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("output", type=Path)
    args = parser.parse_args()
    records = []
    for name in NAMES:
        for n in SIZES:
            record = measure(name, n)
            records.append(record)
            a, b = (median(record[k]) for k in ("numpy_ns", "nvarray_ns"))
            print(name, n, round(a), round(b), f"{a/b:.3f}x", flush=True)
    result = dict(
        seed=SEED,
        scipy=scipy.__version__,
        numpy=np.__version__,
        binary=hashlib.sha256(Path(nv._core.__file__).read_bytes()).hexdigest(),
        script=hashlib.sha256(Path(__file__).read_bytes()).hexdigest(),
        records=records,
    )
    args.output.write_bytes(gzip.compress(json.dumps(result).encode(), mtime=0))


if __name__ == "__main__":
    main()
