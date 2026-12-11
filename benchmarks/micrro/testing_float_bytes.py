"""Time float64 byte conversions with python -m benchmarks.micrro.testing_float_bytes."""

from statistics import mean
from struct import Struct
from timeit import Timer

import numpy as np


def _main():
    repeats = 7
    iterations = 100_000
    python_value = 1.23456789012345
    numpy_value = np.float64(python_value)
    float64 = Struct("=d")
    python_bytes = float64.pack(python_value)
    numpy_bytes = numpy_value.tobytes()
    if python_bytes != numpy_bytes:
        raise RuntimeError("Expected identical native-endian float64 bytes")
    if float64.unpack(python_bytes)[0] != python_value:
        raise RuntimeError("Python float round trip failed")
    if np.frombuffer(numpy_bytes, dtype=np.float64)[0] != numpy_value:
        raise RuntimeError("NumPy float64 round trip failed")

    cases = (
        (
            "Python float",
            "pack(value)",
            "unpack(raw)[0]",
            "unpack(pack(value))[0]",
            {"pack": float64.pack, "unpack": float64.unpack,
             "value": python_value, "raw": python_bytes},
        ),
        (
            "np.float64",
            "value.tobytes()",
            "frombuffer(raw, dtype=dtype)[0]",
            "frombuffer(value.tobytes(), dtype=dtype)[0]",
            {"frombuffer": np.frombuffer, "dtype": np.float64,
             "value": numpy_value, "raw": numpy_bytes},
        ),
    )
    print(f"Mean ns/op over {repeats} repeats of {iterations:,} operations")
    print(f"{'Scalar':<14} {'To bytes':>12} {'From bytes':>12} {'Round trip':>12}")
    for label, encode, decode, round_trip, bindings in cases:
        timings = [
            mean(Timer(statement, globals=bindings).repeat(repeats, iterations))
            * 1e9 / iterations
            for statement in (encode, decode, round_trip)
        ]
        print(f"{label:<14}" + "".join(f" {timing:12.2f}" for timing in timings))


if __name__ == "__main__":
    _main()
