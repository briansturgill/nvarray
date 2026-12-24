"""Measure paired asinh decisions, tiny inputs and the scalar tail."""

import argparse
import gzip
import hashlib
import json
from pathlib import Path

import numpy as np
import pytest

from path_dispatch import Recorder


def cases():
    for direction in ("forward", "reverse"):
        for pattern in (
            "short",
            "small",
            "large",
            "mixed",
            "zero",
            "tiny",
            "outside",
            "late",
            "disabled",
        ):
            yield direction + "-" + pattern


@pytest.mark.parametrize("case", list(cases()))
def test_asinh(case, request):
    import nvarray as nv
    from nvarray import _core

    direction, pattern = case.split("-")
    size = dict(short=15, small=16, large=17, mixed=23, late=129).get(pattern, 19)
    small = [-0.25, 0.5]
    large = [1.25, -2.0]
    mixed = [0.75, -1.5]
    block = small + large + mixed + small
    if pattern == "small":
        block = small
    elif pattern == "large":
        block = large
    elif pattern == "zero":
        block = [-0.0, 0.0] + [-0.0, 0.75] + small + mixed
    elif pattern == "tiny":
        block = [2.0**-30, -(2.0**-25)] + small + large + mixed
    data = np.resize(np.array(block, dtype=np.float64), size)
    if pattern in ("outside", "late"):
        data[127 if pattern == "late" else -1] = -33.0
    step = -1 if direction == "reverse" else 1
    backing = nv.array(data[::step].copy())
    source = backing[::step]
    previous = nv.get_vector_math()
    with nv.vector_math(False):
        scalar = np.asarray(nv.arcsinh(source)).copy()
    enabled = pattern != "disabled"
    trace = hasattr(_core, "_trace_start")
    with nv.vector_math(enabled):
        if trace:
            _core._audit_reset()
            _core._trace_start()
        try:
            result = nv.arcsinh(source)
        finally:
            if trace:
                markers = _core._trace_end()
                _, work = _core._audit_counts()
                request.node.user_properties.append(
                    ("dispatch", dict(case=case, markers=markers, work=work))
                )
    assert nv.get_vector_math() is previous
    actual = np.asarray(result)
    assert actual.dtype == data.dtype and actual.shape == (size,)
    np.testing.assert_array_equal(np.signbit(actual), np.signbit(data))
    np.testing.assert_array_equal(
        np.asarray(backing).view(np.uint64), data[::step].view(np.uint64)
    )
    np.testing.assert_array_max_ulp(actual, np.arcsinh(data), maxulp=4)
    np.testing.assert_array_max_ulp(actual, scalar, maxulp=4 if enabled else 0)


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
