"""Check reductions on reversed views and trailing singleton dimensions."""

import argparse
import gzip
import hashlib
import json
from pathlib import Path

import numpy as np
import pytest

from path_dispatch import Recorder


def cases():
    for op in ("amin", "amax", "sum", "all", "prod"):
        for dtype in ("float", "int", "bool"):
            for layout in ("flat", "keep", "axis", "trailing"):
                yield f"{op}-{dtype}-{layout}"


@pytest.mark.parametrize("case", list(cases()))
def test_reduction(case, request):
    import nvarray as nv
    from nvarray import _core

    op, dtype, layout = case.split("-")
    data = np.array([-2, 0, 5, -1, 3, 1, 2, -3], dtype=dtype)
    if layout == "trailing":
        data = data.reshape(8, 1, 1)
    parent = nv.asarray(data, copy=True)
    values = parent[::-2]
    assert values.strides[0] == -2 * data.itemsize
    options = dict(axis=0) if layout == "axis" else dict(keepdims=layout == "keep")
    expected = getattr(np, op)(data[::-2], **options)
    function = getattr(nv, op)
    if hasattr(_core, "_trace_start"):
        _core._audit_reset()
        _core._trace_start()
        try:
            result = function(values, **options)
        finally:
            markers = _core._trace_end()
            _, work = _core._audit_counts()
            request.node.user_properties.append(
                ("dispatch", dict(case=case, markers=markers, work=work))
            )
    else:
        result = function(values, **options)
    if layout == "keep":
        assert isinstance(result, nv.nvarray) and result.shape == (1,)
    else:
        assert type(result) is type(expected.item())
    np.testing.assert_array_equal(np.asarray(result), np.asarray(expected), strict=True)
    np.testing.assert_array_equal(np.asarray(parent), data, strict=True)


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
