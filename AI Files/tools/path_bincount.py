"""Exercise first-error ordering and packed and strided paths in bincount."""

import argparse
import gzip
import hashlib
import json
from pathlib import Path
import sys

import numpy as np
import pytest

from path_dispatch import Recorder


class Minimum:
    def __index__(self):
        return 7


def cases():
    yield from ("minimum", "negative-minimum", "scalar", "matrix")
    for route in ("tiny", "general", "strided"):
        for invalid in ("negative", "overflow", "valid"):
            yield f"{route}-{invalid}"
    for size in (31, 32, 33, 63, 64, 65):
        for invalid in ("negative", "overflow", "valid", "padded"):
            yield f"packed-{size}-{invalid}"


@pytest.mark.parametrize("case", list(cases()))
def test_bincount(case, request):
    import nvarray as nv
    from nvarray import _core

    trace = hasattr(_core, "_trace_start")
    kind, _, check = case.partition("-")
    size = 3
    if kind == "packed":
        n, check = check.split("-")
        size = int(n)
    values = np.arange(size, dtype=np.int64) % 5
    weights = None
    minimum = 0
    error = None
    if check in ("negative", "overflow"):
        # The first invalid entry determines the exception, even if a vector
        # scan has identified both extremes.
        bad = (-1, sys.maxsize)
        values[-2:] = bad if check == "negative" else bad[::-1]
        error = (
            (ValueError, "negative values")
            if check == "negative"
            else (OverflowError, "result is too large")
        )
    if kind == "tiny" or case == "negative-minimum":
        weights = nv.array([0.5, -1.25, 2.0])
        minimum = 65
    if kind == "general":
        weights = [0.5, -1.25, 2.0]
    if case == "negative-minimum":
        minimum = -1
        error = ValueError, "minlength must not be negative"
    elif case == "minimum":
        minimum = Minimum()
    elif check == "padded":
        minimum = 65
    source = nv.array(values)
    if kind == "strided":
        parent = np.full(size * 2, -7, dtype=np.int64)
        parent[::-2] = values
        backing = nv.array(parent)
        source = backing[::-2]
    if case in ("scalar", "matrix"):
        source = 3 if case == "scalar" else source.reshape((1, size))
        error = ValueError, "one-dimensional"
    before = np.array(source, copy=True)
    previous_weights = np.array(weights, copy=True) if weights is not None else None

    def count():
        if trace:
            _core._audit_reset()
            _core._trace_start()
        try:
            return nv.bincount(source, weights=weights, minlength=minimum)
        finally:
            if trace:
                markers = _core._trace_end()
                _, work = _core._audit_counts()
                request.node.user_properties.append(
                    ("dispatch", dict(case=case, markers=markers, work=work))
                )

    if error:
        with pytest.raises(error[0], match=error[1]):
            count()
    else:
        expected = np.bincount(values, weights=previous_weights, minlength=minimum)
        np.testing.assert_array_equal(np.asarray(count()), expected, strict=True)
    np.testing.assert_array_equal(np.asarray(source), before, strict=True)
    if weights is not None:
        np.testing.assert_array_equal(
            np.asarray(weights), previous_weights, strict=True
        )
    if kind == "strided":
        np.testing.assert_array_equal(np.asarray(backing), parent, strict=True)


def main():
    from nvarray import _core

    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("output", type=Path)
    args = parser.parse_args()
    recorder = Recorder()
    binary = Path(_core.__file__).resolve()
    assert binary.parent == Path.cwd() / "nvarray" and hasattr(_core, "_trace_start")
    status = pytest.main(["-q", "--tb=short", str(Path(__file__))], plugins=[recorder])
    payload = dict(
        binary=hashlib.sha256(binary.read_bytes()).hexdigest(),
        script=hashlib.sha256(Path(__file__).read_bytes()).hexdigest(),
        records=recorder.records,
    )
    args.output.write_bytes(gzip.compress(json.dumps(payload).encode(), mtime=0))
    return status


if __name__ == "__main__":
    raise SystemExit(main())
