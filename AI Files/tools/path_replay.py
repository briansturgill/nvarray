"""Replay the frozen timing fixtures under an isolated diagnostic extension."""

import argparse
import csv
import gzip
import hashlib
import inspect
import json
import os
from pathlib import Path
import sys

import numpy as np
import pytest

import nvarray as nv
from nvarray import _core
from benchmarks.vectorization_audit import fixture


def cases():
    with gzip.open(os.environ["NVARRAY_REQUIRED_CASES"], "rt", newline="") as stream:
        for row in csv.DictReader(stream):
            yield tuple(row[k] for k in ("sweep", "operation", "rows", "width", "layout", "mode"))


def metadata(value):
    if isinstance(value, nv.nvarray):
        return dict(dtype=str(np.dtype(value.dtype)), shape=value.shape, strides=value.strides)
    return repr(value)


@pytest.mark.parametrize("case", list(cases()) if "NVARRAY_REQUIRED_CASES" in os.environ else [],
                         ids=lambda row: "-".join(row) if isinstance(row, tuple) else None)
def test_sweep_dispatch(request, case):
    group, op, rows, width, layout, mode = case
    parameters = op, int(rows), int(width), layout, mode
    expected = fixture(np, *parameters)()
    run = fixture(nv, *parameters)
    state = inspect.getclosurevars(run).nonlocals
    args, options = state["args"], state["options"]
    reuse = mode.endswith("reuse")
    assert reuse == run.output_reuse == ("out" in options)
    before = [np.array(arg, copy=True) for arg in args if isinstance(arg, nv.nvarray)]
    _core._audit_reset()
    _core._trace_start()
    try:
        result = run()
    finally:
        markers = _core._trace_end()
    hits, work = _core._audit_counts()
    assert np.dtype(result.dtype) == expected.dtype and result.shape == expected.shape
    if op == "power" and expected.dtype.kind == "f":
        np.testing.assert_allclose(result, expected, rtol=1e-12, atol=0)
    else:
        np.testing.assert_array_equal(result, expected)
    if reuse:
        assert result is options["out"]
    arrays = [arg for arg in args if isinstance(arg, nv.nvarray)]
    for snapshot, original in zip(before, arrays, strict=True):
        assert np.array_equal(snapshot, original)
    request.node.user_properties.append(("dispatch", dict(
        case=case, args=[metadata(a) for a in args],
        options={k: metadata(v) for k, v in options.items()}, result=metadata(result),
        markers=markers, work=work, iterators={i: n for i, n in enumerate(hits) if n},
    )))


class Recorder:
    def __init__(self):
        self.records = []

    def pytest_runtest_logreport(self, report):
        if report.when != "call" and report.passed:
            return
        entry = dict(report.user_properties).get("dispatch", {})
        self.records.append(dict(node=report.nodeid, status=report.outcome, **entry))


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("required", type=Path)
    parser.add_argument("output", type=Path)
    parser.add_argument("-k", default="")
    args = parser.parse_args()
    binary = Path(_core.__file__).resolve()
    if binary.parent != Path.cwd() / "nvarray" or not hasattr(_core, "_trace_start"):
        parser.error(f"expected a diagnostic extension in the current checkout, got {binary}")
    os.environ["NVARRAY_REQUIRED_CASES"] = str(args.required.resolve())
    recorder = Recorder()
    status = pytest.main(["-q", "--tb=short", "--disable-warnings", "--maxfail=5",
                          "-k", args.k, str(Path(__file__).resolve())], plugins=[recorder])
    with gzip.open(args.output, "wt", encoding="utf-8") as stream:
        json.dump(dict(binary=hashlib.sha256(binary.read_bytes()).hexdigest(),
                       script=hashlib.sha256(Path(__file__).read_bytes()).hexdigest(),
                       records=recorder.records), stream)
    return status


if __name__ == "__main__":
    raise SystemExit(main())
