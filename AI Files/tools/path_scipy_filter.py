"""Time complete SciPy filters with NumPy and nvarray mean callbacks."""
import argparse
from collections import Counter
import gzip
import hashlib
from itertools import product
import json
from pathlib import Path
from statistics import median
from time import perf_counter_ns

import numpy as np
import nvarray as nv


SEED = 435982456983456987356
WINDOWS = ((None, (3, 4, 5)), ((0, 2), (3, 4)), ((-1,), (5,)))
MODES = ("reflect", "nearest", "mirror", "wrap", "constant")


def cases():
    for (axes, size), origin, mode, footprint in product(WINDOWS, (-1, 0, 1), MODES, (False, True)):
        # In SciPy's original fixture only the vectorized call takes output=.
        for method, reuse in (("generic", False), ("vectorized", False), ("vectorized", True)):
            yield axes, size, origin, mode, footprint, method, reuse


def measure(axes, size, origin, mode, footprint, method, reuse):
    from scipy import ndimage

    rng = np.random.default_rng(SEED)
    x = rng.random((11, 12, 13))
    saved = x.copy()
    options = dict(axes=axes, mode=mode, origin=origin)
    if footprint:
        options["footprint"] = rng.random(size) > 0.5
    else:
        options["size"] = size
    result = dict(axes=axes, size=size, origin=origin, mode=mode, footprint=footprint,
                  method=method, reuse=reuse, points=x.size)
    fn = ndimage.generic_filter if method == "generic" else ndimage.vectorized_filter
    args = [(x, np.mean), (x, nv.mean)]
    outputs = [np.empty_like(x) for _ in args]
    kwargs = [dict(options, output=out) if reuse else options for out in outputs]

    # Fixtures and the correctness comparison stay outside the clock.
    # No adapter converts the callback argument, its result or the target.
    reference = fn(*args[0], **kwargs[0])
    if reuse:
        assert np.shares_memory(reference, outputs[0])
        np.testing.assert_array_equal(reference, outputs[0])
    try:
        observed = fn(*args[1], **kwargs[1])
    except ValueError as problem:
        if (method != "vectorized" or footprint or len(size) < 2
                or "one to four dimensions" not in str(problem)):
            raise
        np.testing.assert_array_equal(x, saved)
        return dict(result, status="rank limit", reason=str(problem))
    if reuse:
        assert np.shares_memory(observed, outputs[1])
        np.testing.assert_array_equal(observed, outputs[1])
    actual = np.asarray(observed)
    assert actual.shape == reference.shape and actual.dtype == reference.dtype
    np.testing.assert_allclose(actual, reference, rtol=2e-14, atol=1e-15)
    error = float(np.max(np.abs(actual - reference)))
    timings = [[], []]
    for rep in range(6):
        for index in ((0, 1) if rep % 2 == 0 else (1, 0)):
            start = perf_counter_ns()
            value = fn(*args[index], **kwargs[index])
            elapsed = perf_counter_ns() - start
            timings[index].append(elapsed)
            if reuse:
                assert np.shares_memory(value, outputs[index])
            del value
    np.testing.assert_array_equal(x, saved)
    return dict(result, status="matched", max_error=error, numpy_ns=timings[0],
                nvarray_ns=timings[1], result_type=type(observed).__name__)


def summarize(rows):
    print(Counter((r["method"], r["status"]) for r in rows))
    for label in ("generic", "vectorized"):
        tested = [r for r in rows if r["method"] == label and r["status"] == "matched"]
        a, b = [sum(median(r[key]) for r in tested) / 1e6 for key in ("numpy_ns", "nvarray_ns")]
        print(label, len(tested), "cases", round(a, 3), round(b, 3), "ms",
              round(a / b, 3), "x", "max error", max(r["max_error"] for r in tested))


def main():
    import scipy

    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("output", type=Path)
    args = parser.parse_args()
    records = [measure(*case) for case in cases()]
    document = dict(seed=SEED, scipy=scipy.__version__, numpy=np.__version__,
                    binary=hashlib.sha256(Path(nv._core.__file__).read_bytes()).hexdigest(),
                    script=hashlib.sha256(Path(__file__).read_bytes()).hexdigest(), records=records)
    args.output.write_bytes(gzip.compress(json.dumps(document).encode(), mtime=0))
    summarize(records)


if __name__ == "__main__":
    main()
