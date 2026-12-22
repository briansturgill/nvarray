"""Exercise each packed worker operation in a fresh diagnostic process."""

import argparse
import gzip
import hashlib
import json
import os
from pathlib import Path
import subprocess
import sys

# The table order follows nvarray_packed_operation in _parallel_elementwise.pxi.
OPERATIONS = (
    "add",
    "subtract",
    "multiply",
    "divide",
    "int_add",
    "bitwise_and",
    "bitwise_or",
    "bitwise_xor",
    "less",
    "less_equal",
    "equal",
    "not_equal",
    "greater",
    "greater_equal",
    "negative",
    "abs",
    "invert",
    "square",
    "sqrt",
    "floor",
)


def cases():
    for name in OPERATIONS:
        yield name, 32769
        if name in ("sqrt", "floor"):
            yield name, 32768


def first_job(name, size):
    import numpy as np
    import nvarray as nv
    from nvarray import _core

    extension = Path(_core.__file__).resolve()
    assert extension.parent == Path.cwd() / "nvarray"
    op = OPERATIONS.index(name)
    function = "add" if name == "int_add" else name
    # Odd length leaves a tail even with cache-line-aligned interior chunks.
    indices = np.arange(size).reshape((99, 331) if size == 32769 else (128, 256))
    left = indices % 509 - 247
    right = indices % 31 + 1
    if op not in (4, 5, 6, 7, 16):
        left = left * 0.125
        right = right * 0.25
        if name == "sqrt":
            left = np.abs(left)
        if 8 <= op <= 13:
            left[::3, 1::3] = right[::3, 1::3]
        left[::13, ::19] = -0.0
    raw = [left, right] if op < 14 else [left]

    def columns(array):
        return nv.asarray(array.T.copy(), copy=True).T

    args = [columns(array) for array in raw]
    expected = getattr(np, function)(*raw)
    target = columns(~expected if expected.dtype == bool else expected + 1)
    operation = getattr(nv, function)
    warm = nv.full(32768, 0.5)
    warm_out = nv.empty(32768, dtype=bool)
    for _ in range(8):
        nv.isfinite(warm, out=warm_out)
    _core._audit_reset()
    _core._trace_start()
    actual = operation(*args, order="K", out=target)
    markers = _core._trace_end()
    _, work = _core._audit_counts()
    assert actual is target
    assert actual.strides == np.asfortranarray(expected).strides
    np.testing.assert_array_equal(actual, expected, strict=True)
    if expected.dtype == float:
        np.testing.assert_array_equal(np.signbit(actual), np.signbit(expected))
    for source, original in zip(args, raw):
        np.testing.assert_array_equal(source, original, strict=True)
    return dict(
        binary=hashlib.sha256(extension.read_bytes()).hexdigest(),
        operation=name,
        size=size,
        markers=markers,
        work=work,
        status="passed",
    )


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("output", type=Path, nargs="?")
    parser.add_argument("--child", choices=OPERATIONS)
    parser.add_argument("--size", type=int, choices=(32768, 32769))
    args = parser.parse_args()
    if not __debug__:
        parser.error("Assertions must be enabled")
    if args.child:
        print(json.dumps(first_job(args.child, args.size)))
        return
    if not args.output:
        parser.error("Expected a packed worker evidence file")
    script = Path(__file__).resolve()
    records = []
    for name, size in cases():
        for _ in range(2):
            result = subprocess.check_output(
                [sys.executable, str(script), "--child", name, "--size", str(size)],
                env=dict(
                    os.environ, PYTHONPATH=str(Path.cwd()), OPENBLAS_NUM_THREADS="1"
                ),
            )
            records.append(json.loads(result))
    with gzip.open(args.output, "wt") as stream:
        json.dump(
            dict(
                script=hashlib.sha256(script.read_bytes()).hexdigest(), records=records
            ),
            stream,
        )


if __name__ == "__main__":
    main()
