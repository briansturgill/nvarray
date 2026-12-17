"""Check bitwise math consistency across layouts.

Run from the checkout with python -m tests.check_math_consistency.
Exit with status 1 if any layout changes the output bits.
"""

import platform
import socket
import warnings

import numpy as np

import nvarray
from nvarray import _core


def compare_layouts(backend, dtype, operation):
    stop = 0.99 if operation == "arcsin" else 10.0
    values = np.linspace(0.01, stop, 10001, dtype=dtype)
    unsigned = np.uint32 if dtype == np.float32 else np.uint64

    def array(data):
        if backend is np:
            return data
        return nvarray.array(data.tolist())

    def bits(result):
        return np.asarray(result, dtype=dtype).view(unsigned)

    function = getattr(backend, operation)
    contiguous = array(values)
    baseline = bits(function(contiguous))
    yield "repeat", values, baseline, bits(function(contiguous))

    # Use 64 consecutive prefix lengths to exercise different tail widths.
    tail_indices = np.arange(1024, 1088)
    tail = [function(contiguous[: index + 1])[-1] for index in tail_indices]
    yield "tail", values[tail_indices], baseline[tail_indices], bits(tail)

    singleton = [function(contiguous[i : i + 1])[0] for i in range(values.size)]
    yield "singleton", values, baseline, bits(singleton)

    spaced = np.zeros(values.size * 19, dtype=dtype)
    spaced[::19] = values
    yield "strided", values, baseline, bits(function(array(spaced)[::19]))

    mixed = np.full(values.size * 2, np.inf, dtype=dtype)
    mixed[::2] = values
    yield "inf-neighbor", values, baseline, bits(function(array(mixed)))[::2]


def main():
    mode = "common" if _core._common_kernels else "native"
    vector_enabled = not _core._common_kernels and nvarray.get_vector_math()
    math_mode = "vector opt-in" if vector_enabled else "scalar"
    print(
        f"{socket.gethostname()} {platform.system()} {platform.machine()} "
        f"Python {platform.python_version()} NumPy {np.__version__} nvarray {mode}, {math_mode}"
    )
    print("Differences / values compared")
    print("backend,dtype,operation,repeat,tail,singleton,strided,inf-neighbor")
    differences = []
    operations = ("sin", "cos", "exp", "expm1", "log", "log2", "log10", "arcsin")
    with np.errstate(invalid="ignore"), warnings.catch_warnings():
        warnings.filterwarnings(
            "ignore", category=RuntimeWarning, message="invalid value.*"
        )
        for backend, dtype in (
            (np, np.float32),
            (np, np.float64),
            (nvarray, np.float64),
        ):
            for operation in operations:
                label = f"{backend.__name__},{dtype.__name__},{operation}"
                counts = []
                cases = compare_layouts(backend, dtype, operation)
                for layout, values, baseline, actual in cases:
                    np.testing.assert_equal(actual.shape, baseline.shape)
                    indices = np.flatnonzero(baseline != actual)
                    counts.append(f"{indices.size}/{baseline.size}")
                    if indices.size:
                        i = indices[0]
                        differences.append(
                            f"{label},{layout}: x={float(values[i])!r}, "
                            f"batch={int(baseline[i]):#x}, result={int(actual[i]):#x}"
                        )
                print(",".join((label, *counts)))
    if differences:
        print("\nFirst difference in each differing case:")
        print("\n".join(differences))
    return int(bool(differences))


if __name__ == "__main__":
    raise SystemExit(main())
