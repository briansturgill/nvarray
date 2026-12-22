"""Deterministic boundary and stride checks in an isolated diagnostic checkout."""
import argparse
from functools import partial
import gzip
import hashlib
import json
from pathlib import Path

import numpy as np
import pytest

LENGTHS = (*range(18), *(n + d for n in (32, 64, 96, 128, 256, 1024, 4096) for d in (-1, 0, 1)))
SCALARS = {
    "float": ("add", "subtract", "multiply", "divide", "minimum", "maximum", "less", "logical_or"),
    "int": ("bitwise_or", "bitwise_xor", "bitwise_and", "left_shift", "right_shift"),
    "bool": ("bitwise_or", "bitwise_xor", "bitwise_and"),
}
OTHERS = ("linspace", "copy", "stack", "concatenate", "take", "sort", "sum", "amin",
          "any", "where", "sqrt", "negative", "degrees", "sin")


def cases():
    for n in LENGTHS:
        for layout in ("dense", "stepped", "reversed"):
            for kind, names in SCALARS.items():
                for name in names:
                    for reverse in (False, True):
                        for reuse in (False, True):
                            yield (n, layout, kind, name, reverse, reuse)
            for name in OTHERS:
                if not n and name == "amin":
                    continue
                for reuse in ((False, True) if name in ("sqrt", "negative", "degrees", "sin", "stack",
                                                         "concatenate", "any", "sum", "amin") else (False,)):
                    yield (n, layout, "float", name, False, reuse)


def case_id(case):
    return "-".join(map(str, case))


def inputs(module, case):
    n, layout, kind, name, reverse, reuse = case
    dtype = {"float": float, "int": int, "bool": bool}[kind]
    step = 1 if layout == "dense" else 2 if layout == "stepped" else -2
    total = abs(step) * n
    values = np.arange(total, dtype=np.int64)
    if kind == "bool":
        values = values % 3 == 0
    elif kind == "float":
        values = ((values * 37) % 271 + 1) * 0.03125
    else:
        values %= 31
    original = module.array(values, dtype=dtype)
    a = original[::step]
    assert a.shape == (n,)
    if n > 1:
        assert a.strides == (np.dtype(dtype).itemsize * step,)
    args, options = (a,), {}
    if name in SCALARS[kind]:
        scalar = {"float": 1.75, "int": 2, "bool": True}[kind]
        args = (scalar, a) if reverse else (a, scalar)
    elif name == "linspace":
        args = (a, a[::-1], 3)
        options["axis"] = -1
        options["endpoint"] = layout != "dense"
    elif name in ("stack", "concatenate"):
        args = ((a, a[::-1], a),)
        options["axis"] = -1
    elif name == "take":
        args = (a, module.array(np.arange(n - 1, -1, -1), dtype=int))
    elif name in ("sum", "any", "amin"):
        args = (original.reshape(n, abs(step)),)
        options["axis"] = 0
    elif name == "where":
        args = (a, a, a[::-1])
    return partial(getattr(module, name), *args, **options), original


def execute(case, nv):
    from nvarray import _core
    reference, _ = inputs(np, case)
    expected = reference()
    native, source = inputs(nv, case)
    saved = np.array(source, copy=True)
    out = None
    if case[-1]:
        dtype = {"f": float, "i": int, "b": bool}[expected.dtype.kind]
        guard = nv.full((*expected.shape[:-1], expected.shape[-1] * 2 + 2), False if dtype is bool else -117, dtype=dtype)
        out = guard[..., 1:-1:2]
        if expected.size > 1:
            assert np.shares_memory(np.asarray(out), np.asarray(guard))
        native.keywords["out"] = out
    _core._audit_reset()
    _core._trace_start()
    try:
        actual = native()
    finally:
        markers = _core._trace_end()
    _, work = _core._audit_counts()
    if out is not None:
        assert actual is out
        np.testing.assert_array_equal(np.asarray(guard)[..., ::2], False if dtype is bool else -117)
        np.testing.assert_array_equal(np.asarray(guard)[..., -1], False if dtype is bool else -117)
    np.testing.assert_array_equal(source, saved)
    result = np.asarray(actual)
    assert result.dtype == expected.dtype and result.shape == expected.shape
    if case[3] in ("sin", "degrees", "linspace"):
        np.testing.assert_allclose(actual, expected, rtol=2e-14, atol=1e-15)
    else:
        np.testing.assert_array_equal(actual, expected)
    return dict(case=case_id(case), markers=markers, work=work, dtype=str(result.dtype),
                shape=result.shape, strides=result.strides)


@pytest.mark.parametrize("case", list(cases()), ids=case_id)
def test_boundary(request, case):
    import nvarray as nv
    request.node.user_properties.append(("boundary", execute(case, nv)))


class Recorder:
    def __init__(self):
        self.records = []

    def pytest_runtest_logreport(self, report):
        if report.when == "call" or not report.passed:
            self.records.append(dict(node=report.nodeid, status=report.outcome,
                                     **dict(report.user_properties).get("boundary", {})))


def main():
    from nvarray import _core
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("output", type=Path)
    parser.add_argument("-k", default="")
    args = parser.parse_args()
    recorder = Recorder()
    assert Path(_core.__file__).resolve().parent == Path.cwd()/"nvarray"
    status = pytest.main(["-q", "--tb=short", "--maxfail=10", "-k", args.k, str(Path(__file__))],
                         plugins=[recorder])
    with gzip.open(args.output, "wt") as stream:
        json.dump(dict(binary=hashlib.sha256(Path(_core.__file__).read_bytes()).hexdigest(),
                       script=hashlib.sha256(Path(__file__).read_bytes()).hexdigest(),
                       records=recorder.records), stream)
    return status


if __name__ == "__main__":
    raise SystemExit(main())
