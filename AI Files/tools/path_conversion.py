"""Check typed exporters, indexed inputs and the asarray copy boundary."""

import argparse
import ctypes
import gzip
import hashlib
import json
from pathlib import Path

import numpy as np
import pytest

from path_dispatch import Recorder


class Indexed:
    """A shaped input with integer indexing and no buffer protocol."""

    def __init__(self, items, dtype=None):
        self.items = items
        self.shape = (len(items),)
        self.dtype = dtype
        self.reads = []

    def __getitem__(self, index):
        self.reads.append(index)
        return self.items[index]


CASES = (
    "typed-int", "typed-bool", "wrong-int", "wrong-bool",
    "empty-int", "empty-bool", "empty-other", "infer-bool", "infer-int", "infer-float",
    "complex", "rank-five", "nested-leaf", "subclass", "indexed-no-copy", "indexed-copy",
    "small-integer", "empty-integer", "rank-five-buffer", "named-cast", "float-buffer",
    "contiguous-scalar", "contiguous-strided", "copy-scalar",
)


@pytest.mark.parametrize("case", CASES)
def test_conversion(case, request):
    import nvarray as nv
    from nvarray import _core

    def call(fn, value, **kwargs):
        trace = hasattr(_core, "_trace_start")
        if trace:
            _core._audit_reset()
            _core._trace_start()
        try:
            return fn(value, **kwargs)
        finally:
            if trace:
                markers = _core._trace_end()
                _, work = _core._audit_counts()
                request.node.user_properties.append(
                    ("dispatch", dict(case=case, markers=markers, work=work))
                )

    if case.startswith(("typed-", "wrong-")):
        dtype = int if case.endswith("int") else bool
        scalar = ctypes.c_int64 if dtype is int else ctypes.c_bool
        owner = (scalar * 3)(1, 0, 1)
        if case.startswith("wrong"):
            with pytest.raises(TypeError, match="buffer must contain"):
                call(_core._typed_buffer_view, owner, dtype=bool if dtype is int else int)
            return
        result = call(_core._typed_buffer_view, owner, dtype=dtype, writable=True)
        np.testing.assert_array_equal(result, np.array([1, 0, 1], dtype=dtype), strict=True)
        assert not result.readonly
        owner[0] = 0
        result[1] = True if dtype is bool else -11
        assert result[0] == 0 and owner[1] == (1 if dtype is bool else -11)
        return
    if case in ("rank-five", "nested-leaf"):
        with pytest.raises(ValueError, match="four dimensions" if case == "rank-five" else "rectangular"):
            call(nv.array, [[[[[1]]]]] if case == "rank-five" else [1, [2]])
        return
    if case == "rank-five-buffer":
        value = memoryview(np.zeros((1,) * 5))
        with pytest.raises(ValueError, match="four dimensions"):
            call(nv.asarray, value)
        return
    if case == "complex":
        value = Indexed([1j], np.dtype(complex))
        with pytest.raises(TypeError, match="complex"):
            call(nv.array, value, dtype=float)
        assert not value.reads
        return
    if case == "subclass":
        class Child(nv.nvarray):
            pass

        child = Child(2)
        assert call(nv.asarray, child, copy=False) is child
        return
    if case == "indexed-no-copy":
        value = Indexed([3, 4])
        with pytest.raises(ValueError, match="copy is required"):
            call(nv.asarray, value, copy=False)
        assert not value.reads
        return
    if case in ("small-integer", "empty-integer", "float-buffer", "named-cast"):
        if case == "empty-integer":
            value = memoryview(np.empty(0, dtype=np.int16))
            expected = np.empty(0)
        elif case == "named-cast":
            value = memoryview(np.array([0, 8, -2], dtype=np.int64))
            expected = np.asarray(value, dtype=float)
        else:
            value = memoryview(np.array([0, 8, -2], dtype=np.float32 if case == "float-buffer" else np.int16))
            expected = np.asarray(value, dtype=float if case == "float-buffer" else np.int64)
        result = call(nv.asarray, value, dtype="float64" if case == "named-cast" else None)
        np.testing.assert_array_equal(result, expected, strict=True)
        assert not np.shares_memory(result, value)
        return
    if case == "copy-scalar":
        result = call(nv.copy, -5)
        assert type(result) is int and result == -5
        return
    if case == "contiguous-scalar":
        result = call(nv.ascontiguousarray, -0.0)
        assert result.shape == (1,) and np.signbit(np.asarray(result)[0])
        return
    if case == "contiguous-strided":
        source = np.arange(11, dtype=float)[::-2]
        result = call(nv.ascontiguousarray, source)
        np.testing.assert_array_equal(result, source, strict=True)
        assert np.asarray(result).flags.c_contiguous and not np.shares_memory(source, result)
        return
    items, dtype, reads = {
        "empty-int": ([], "int64", []),
        "empty-bool": ([], "bool", []),
        "empty-other": ([], "int16", []),
        "infer-bool": ([True, False], None, [0, 1, 0, 1]),
        "infer-int": ([False, 3], None, [0, 1, 0, 1]),
        "infer-float": ([2.5, 7], None, [0, 0, 1]),
        "indexed-copy": ([1, -4], "int64", [0, 1]),
    }[case]
    source = Indexed(items, np.dtype(dtype) if dtype else None)
    result = call(nv.asarray if case == "indexed-copy" else nv.array, source)
    expected = np.array(items, dtype=float if dtype == "int16" else dtype)
    np.testing.assert_array_equal(result, expected, strict=True)
    assert source.reads == reads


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
