"""Trace the actual native callable of each full-benchmark record, once.

Run as a script in the diagnostic checkout with PYTHONPATH=. and the
ordinary build's saved measurements. This process never reports times.
"""
import argparse
from functools import partial
import gzip
import hashlib
import json
from pathlib import Path

import numpy as np
import pytest
from pytest_benchmark.fixture import BenchmarkFixture

import nvarray as nv
from nvarray import _core
from benchmarks import full_benchmark as full


def describe(x):
    if isinstance(x, (np.ndarray, nv.nvarray)):
        return dict(dtype=str(np.dtype(x.dtype)), shape=x.shape, strides=x.strides)
    if isinstance(x, (list, tuple)) and len(x) <= 8:
        return [describe(i) for i in x]
    if isinstance(x, (float, int, str, type, bool, type(None))):
        return repr(x)[:120]
    return type(x).__name__


def identity(row):
    if "param" in row:
        return row["fullname"]
    p = row["params"]
    if row["fullname"] == "benchmarks.bulk_paths":
        # Equal element counts can refer to different dtypes or parent strides.
        return f'{row["fullname"]}[{p["name"]}-{p["size"]}-{p["inputs"]}]'
    return f'{row["fullname"]}[{p["name"]}-{p["size"]}]'


class Trace:
    def __init__(self, nodes):
        self.nodes = nodes
        self.records = []
        self.passed = set()

    def pytest_collection_modifyitems(self, items):
        items[:] = [i for i in items if i.nodeid in self.nodes]

    def pytest_runtest_setup(self, item):
        self.node = item.nodeid

    def pytest_runtest_logreport(self, report):
        if report.when == "call" and report.passed:
            self.passed.add(report.nodeid)

    def call(self, operation, *args, **options):
        subject = partial(operation, *args, **options)
        record = dict(node=self.node, function=getattr(subject.func, "__name__", type(subject.func).__name__),
                      args=describe(subject.args), options={k: describe(v) for k, v in subject.keywords.items()})
        _core._audit_reset()
        _core._trace_start()
        try:
            result = subject()
        finally:
            record["markers"] = _core._trace_end()
        hits, record["work"] = _core._audit_counts()
        record["iterators"] = {i: n for i, n in enumerate(hits) if n}
        record["result"] = describe(result)
        self.records.append(record)
        return result

    def pedantic(self, operation, args=(), kwargs=None, setup=None, teardown=None, **_):
        if setup:
            args, kwargs = setup()
        try:
            return self.call(operation, *args, **(kwargs or {}))
        finally:
            if teardown:
                teardown(*args, **(kwargs or {}))

    def pair(self, numpy_run, native_run, fullname, params, **_):
        self.node = identity(dict(fullname=fullname, params=params))
        self.call(native_run)
        self.passed.add(self.node)
        return []

    def run(self):
        BenchmarkFixture.__call__ = lambda _, *a, **kw: self.call(*a, **kw)
        BenchmarkFixture.pedantic = lambda _, *a, **kw: self.pedantic(*a, **kw)
        result = pytest.main(["-q", "--disable-warnings", "--benchmark-disable", "--tb=short",
                              *sorted({name.split("::")[0] for name in self.nodes})],
                             plugins=[self])
        if result:
            return result
        full._paired_benchmark_rows = self.pair
        full.benchmark_public_output()
        # Avoid timing subprocesses. Recreate their callable in this process.
        full.SUPPLEMENTAL_CASES = [n for n in full.SUPPLEMENTAL_CASES if n not in full.TEMPORARY_CASES]
        full.benchmark_supplemental()
        for name in full.TEMPORARY_CASES:
            for size in full.TEMPORARY_SIZES:
                native = full.temporary_case(name, size, nv)
                expected = full.temporary_case(name, size, np)()
                self.node = identity(dict(fullname="tests/test_full_benchmark.py::test_full_operation_benchmark",
                                          params=dict(name=name, size=size)))
                actual = self.call(native)
                np.testing.assert_allclose(actual, expected)
                self.passed.add(self.node)
        return 0


def digest(path):
    return hashlib.sha256(path.read_bytes()).hexdigest()


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("measurements", type=Path)
    parser.add_argument("output", type=Path)
    args = parser.parse_args()
    with gzip.open(args.measurements) as stream:
        rows = [r for r in json.load(stream)["rows"] if r["params"]["backend"] == "nvarray"]
    binary = Path(_core.__file__).resolve()
    if binary.parent != Path.cwd() / "nvarray" or not hasattr(_core, "_trace_start"):
        parser.error(f"expected local diagnostic binary, got {binary}")
    trace = Trace({identity(r) for r in rows if "param" in r})
    status = trace.run()
    for record in trace.records:
        record["status"] = "passed" if record["node"] in trace.passed else "unverified"
    with gzip.open(args.output, "wt", encoding="utf-8") as stream:
        json.dump(dict(binary=digest(binary), script=digest(Path(__file__)),
                       samples=digest(args.measurements), records=trace.records), stream)
    expected = {identity(r) for r in rows}
    print(f"{len(trace.records)} calls, {len(trace.passed)} finished, {len(rows)} required")
    if trace.passed != expected:
        print("missing", sorted(expected - trace.passed)[:8])
        print("extra", sorted(trace.passed - expected)[:8])
    return int(status or len(expected) != len(rows) or len(trace.records) != len(rows)
               or trace.passed != expected)


if __name__ == "__main__":
    raise SystemExit(main())
