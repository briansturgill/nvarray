"""Exercise the buffer shape product limit without allocating any elements."""

import ctypes as ct
import gzip
from hashlib import sha256
import json
from pathlib import Path
import sys

from path_contour_edges import Buffer


def shapes():
    half = sys.maxsize // 2 + 1
    for prefix in ((), (1,)):
        yield (*prefix, 2, half - 1, 0)
        yield (*prefix, 2, half, 0)
        yield (*prefix, 0, 2, half)


def collect():
    import nvarray as nv
    from nvarray import _core

    binary = Path(_core.__file__).resolve()
    assert __debug__ and binary.parent == Path.cwd() / "nvarray"
    traced = hasattr(_core, "_trace_start")
    make_view = ct.pythonapi.PyMemoryView_FromBuffer
    make_view.argtypes = (ct.POINTER(Buffer),)
    make_view.restype = ct.py_object
    data = ct.c_double(42)
    records = []
    for shape in shapes():
        rank = len(shape)
        descriptor = ct.c_ssize_t * rank
        buf = Buffer(
            ct.addressof(data),
            None,
            0,
            ct.sizeof(data),
            1,
            rank,
            b"d",
            descriptor(*shape),
            descriptor(),
            None,
            None,
        )
        row = dict(case=str(shape))
        with make_view(ct.byref(buf)) as view:
            assert (
                view.nbytes == 0 and view.shape == shape and view.strides == (0,) * rank
            )
            if traced:
                _core._audit_reset()
                _core._trace_start()
            try:
                result = nv.asarray(view, copy=False)
            except OverflowError as exc:
                assert str(exc) == "array is too large"
                row["overflow"] = True
            else:
                row["overflow"] = False
            finally:
                if traced:
                    row["markers"] = _core._trace_end()
                    _, row["work"] = _core._audit_counts()
            assert row["overflow"] == (shape[-1] == 0 and shape[-2] * 2 > sys.maxsize)
            if not row["overflow"]:
                assert result.shape == shape and result.size == 0
                assert result.strides == view.strides and result.dtype is float
                del result
            assert data.value == 42
        records.append(row)
    return dict(
        binary=sha256(binary.read_bytes()).hexdigest(),
        script=sha256(Path(__file__).read_bytes()).hexdigest(),
        common=bool(_core._common_kernels),
        traced=traced,
        records=records,
    )


def check(data, binary, trace):
    from path_contour_check import CONVERSION, require

    require(
        data["script"] == sha256(Path(__file__).read_bytes()).hexdigest()
        and data["binary"] == binary
        and data["traced"] is trace.traced
        and data["common"] is (trace.mode == "common"),
        "wrong empty buffer run",
    )
    for shape, row in zip(shapes(), data["records"], strict=True):
        # Use Python's unbounded product independently of the tested division guard.
        count = 1
        for index, dim in enumerate(shape, 1):
            count *= dim
            if count > sys.maxsize:
                break
        overflow = count > sys.maxsize
        require(
            row["case"] == str(shape) and row["overflow"] is overflow,
            "empty buffer outcome",
        )
        if trace.traced:
            trace.begin(row)
            trace.check(
                CONVERSION,
                {
                    163: (0, 1),
                    165: (0, 1),
                    167: (0, 1),
                    192: (0, 1),
                    196: (index,),
                    197: (0, index),
                    200: (0, index),
                    202: (int(overflow), index - int(overflow)),
                    206: (0, index - int(overflow)),
                },
            )
            trace.finish()
        else:
            require("markers" not in row and "work" not in row, "instrumented release")
    return len(data["records"])


if __name__ == "__main__":
    evidence = collect()
    Path(sys.argv[1]).write_bytes(gzip.compress(json.dumps(evidence).encode(), mtime=0))
    print(len(evidence["records"]), "empty views passed")
