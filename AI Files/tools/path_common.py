"""Audit common builds without a floating-point reordering capability.

Use this driver in the instrumented directory when _platform.pxi's
nvarray_can_reorder_float_elements compiles to an unconditional false.
The public repeated-row route cannot activate a packed-kernel mutation.
"""
import gzip
import hashlib
import json
from pathlib import Path
import sys

import numpy as np
import pytest

import nvarray as nv
from nvarray import _core
from path_trace import range_controls, guard_controls, mutation_controls
from benchmarks.audit_build import build_record


def fallback():
    records = []
    for width in (2, 3, 4):
        matrix = np.arange(1.0, 35937 * width + 1).reshape(-1, width)
        row = np.arange(2.0, width + 2)
        for reverse in (False, True):
            left, right = (row, matrix) if reverse else (matrix, row)
            a, b = nv.array(left), nv.array(right)
            for reuse in (False, True):
                out = nv.empty(matrix.shape) if reuse else None
                _core._audit_reset()
                _core._trace_start()
                result = nv.divide(a, b, out=out)
                markers = _core._trace_end()
                _, work = _core._audit_counts()
                np.testing.assert_array_equal(result, left / right)
                if reuse:
                    assert result is out
                assert work[5:7] == [0, 0] and work[16:18] == [0, 0], work
                assert work[3] == 0, work
                records.append(dict(width=width, reverse=reverse, reuse=reuse,
                                    correct=True, work=work, markers=markers))
    return records


class Coverage:
    def __init__(self):
        self.executed, self.results, self.subjects, self.hits = {}, {}, {}, {}

    @pytest.hookimpl(hookwrapper=True)
    def pytest_runtest_call(self, item):
        _core._audit_reset()
        _core._trace_start()
        yield
        self.executed[item.nodeid] = _core._trace_end()
        subjects = [details for tag, details in item.user_properties if tag == "subject"]
        if subjects:
            self.subjects[item.nodeid] = subjects
        counts, _ = _core._audit_counts()
        self.hits[item.nodeid] = {i: n for i, n in enumerate(counts) if n}

    def pytest_runtest_logreport(self, report):
        if report.when == "call" or not report.passed:
            self.results[report.nodeid] = report.outcome


def main():
    checkout = Path.cwd()
    assert _core._common_kernels and sys.platform in ("darwin", "win32")
    assert Path(_core.__file__).resolve().parent == checkout / "nvarray"
    sites = json.loads((checkout / "audit-sites.json").read_text())
    observations = fallback()
    range_controls(checkout, nv)
    mutation_controls(checkout, nv)
    guard_controls(checkout, nv)
    session = Coverage()
    _core._audit_reset()
    status = pytest.main(["-q", "--disable-warnings"], plugins=[session])
    with gzip.open(checkout / "path-tests.json.gz", "wt", encoding="utf-8") as output:
        json.dump(dict(results=session.results, markers=session.executed, subjects=session.subjects), output)
    for i, site in enumerate(sites):
        tests = [node for node, hits in session.hits.items()
                 if session.results.get(node) == "passed" and i in hits]
        site.update(tests=tests, hits=sum(session.hits[node][i] for node in tests))
    result = dict(build=build_record(), observations=observations,
                  common_kernels=True, driver=hashlib.sha256(Path(__file__).read_bytes()).hexdigest(),
                  sites=sites, pytest_exit=int(status),
                  source_hashes=json.loads((checkout / "audit-source-hashes.json").read_text()))
    (checkout / "audit-results.json").write_text(json.dumps(result))
    print("Common fallback coverage", len(observations), sum(bool(s["hits"]) for s in sites))
    return int(status)


if __name__ == "__main__":
    sys.exit(main())
