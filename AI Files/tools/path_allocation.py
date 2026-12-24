"""Check dimension validation, rank limits and overflow in array allocation."""

import argparse
import gzip
import hashlib
import json
from pathlib import Path
import sys

import numpy as np
import pytest

from path_dispatch import Recorder


def cases():
    half = sys.maxsize // 2 + 1
    yield 3655, (2, 1, half)
    yield 3679, (0, 2, 1, half)
    yield 3686, (2, 1, half, 1)
    yield 3689, (2, 1, 1, half)
    yield 0, ()
    for n in range(1, 5):
        yield -n, (1,) * (n - 1) + (-1,)
    yield -5, (1,) * 5
    yield "rank-four", (1,) * 3
    yield "rank-five", (1,) * 4


@pytest.mark.parametrize("line,shape", list(cases()), ids=[str(n) for n, _ in cases()])
def test_allocation(line, shape, request):
    import nvarray as nv
    from nvarray import _core

    trace = hasattr(_core, "_trace_start")

    if isinstance(line, str):
        start, stop = nv.zeros(shape), nv.ones(shape)

    def allocate():
        if trace:
            _core._audit_reset()
            _core._trace_start()
        try:
            if isinstance(line, str):
                return nv.linspace(start, stop, num=2)
            return nv.empty(shape, dtype=bool)
        finally:
            if trace:
                markers = _core._trace_end()
                _, work = _core._audit_counts()
                request.node.user_properties.append(
                    ("dispatch", dict(case=str(line), markers=markers, work=work))
                )

    if isinstance(line, str):
        if line == "rank-five":
            with pytest.raises(ValueError, match="one to four dimensions"):
                allocate()
        else:
            result = allocate()
            expected = np.linspace(np.zeros(shape), np.ones(shape), num=2)
            np.testing.assert_array_equal(np.asarray(result), expected, strict=True)
        np.testing.assert_array_equal(np.asarray(start), np.zeros(shape), strict=True)
        np.testing.assert_array_equal(np.asarray(stop), np.ones(shape), strict=True)
    elif not line:
        assert allocate() is False
    elif line > 0:
        with pytest.raises(OverflowError, match="array is too large"):
            allocate()
    else:
        with pytest.raises(
            ValueError,
            match="one to four dimensions" if line == -5 else "negative dimensions",
        ):
            allocate()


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
