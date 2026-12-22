"""Build an isolated instrumented extension and audit broadcast dispatch.

Run with the project's Python from the repository root. The diagnostic
build records native work counts and checks controlled faults. Timing
must use an ordinary build.
"""

import argparse
import hashlib
import gzip
import csv
import sysconfig
from bisect import bisect_right
from collections import defaultdict
from difflib import SequenceMatcher
import os
import json
from pathlib import Path
import platform
import re
import shutil
import subprocess
import sys
import xml.etree.ElementTree as ET

ROOT = Path(__file__).resolve().parents[2]

# Reviewed against the current binary64/int64 representation and dispatch.
# Source hashes are checked before accepting this evidence.
REVIEWED_UNREACHED_SITES = {
    ("_binary_math.pxi", 1721): "Native dispatch handles the supported math operands",
    ("_binary_math.pxi", 6070): "Earlier where branches handle supported storage types",
    ("_binary_math.pxi", 6071): "Earlier where branches handle supported storage types",
}
REVIEWED_BINARY_MATH_HASH = (
    "3e7c8d6b366ee4934320d3e605d68bc3f30b022d394e26cadf1857e37d504d43"
)


def api_contract_hash(path):
    """Hash the required API and signatures independently of review notes."""
    with path.open(newline="", encoding="utf-8-sig") as stream:
        rows = list(csv.DictReader(stream))
    signatures = sorted(tuple(row[k] for k in ("api", "kind", "argument", "signature"))
                        for row in rows)
    return hashlib.sha256(json.dumps(signatures).encode()).hexdigest()


def source_hashes(root):
    paths = [
        *root.glob("nvarray/*.py"),
        *root.glob("nvarray/*.pxi"),
        *root.glob("nvarray/*.pyx"),
        *root.glob("nvarray/*.h"),
        *root.glob("nvarray/_kernels/*.cpp"),
        *root.glob("nvarray/_kernels/*.h"),
        *root.glob("tests/*.py"),
        *root.glob("benchmarks/*.py"),
        root / "setup.py",
        root / "pyproject.toml",
        root / "AI Files/tools/benchmark_targets.py",
        root / "AI Files/tools/vectorization_audit.py",
        root / "AI Files/tools/path_trace.py",
        root / "AI Files/tools/path_expressions.py",
        root / "AI Files/tools/public_api_checklist.py",
        root / "AI Files/tools/msvc_pgo_audit.py",
    ]
    result = {
        path.relative_to(root).as_posix(): (
            hashlib.sha256(path.read_text().encode()).hexdigest()
        )
        for path in sorted(paths)
    }
    api = "AI Files/PUBLIC_API_COVERAGE.csv"
    result[api] = api_contract_hash(root / api)
    return result


def instrument(checkout):
    (checkout / "audit-source-hashes.json").write_text(
        json.dumps(source_hashes(checkout), indent=2)
    )
    sources = sorted((checkout / "nvarray").glob("*.pxi"))
    sites = []
    for path in sources:
        source = path.read_text()
        digest = hashlib.sha256(source.encode()).hexdigest()
        lines = source.splitlines(keepends=True)
        updated = []
        function = ""
        for number, line in enumerate(lines, 1):
            if len(line) - len(line.lstrip()) in (0, 4):
                match = re.match(r"\s*(?:cdef|cpdef|def) [^=]*?([A-Za-z_]\w*)\(", line)
                if match:
                    function = match[1]
            match = re.match(r"(\s*)_broadcast_rows_init\(", line)
            if match:
                sites.append({
                    "file": path.name,
                    "line": number,
                    "function": function,
                    "source_sha256": digest,
                })
                updated.append(f"{match[1]}_audit_sites[{len(sites)-1}] += 1\n")
            updated.append(line)
        path.write_text("".join(updated))

    core = checkout / "nvarray/_core.pyx"
    core.write_text(
        f"cdef unsigned long long _audit_sites[{len(sites)}]\n"
        "cdef unsigned long long _audit_work[34]\n"
        "cdef int _audit_fault[1]\n" + core.read_text() + """
def _audit_reset(fault=0):
    for i in range(sizeof(_audit_sites) // sizeof(unsigned long long)):
        _audit_sites[i] = 0
    for i in range(sizeof(_audit_work) // sizeof(unsigned long long)):
        _audit_work[i] = 0
    _audit_fault[0] = fault

def _audit_counts():
    return ([int(_audit_sites[i]) for i in range(sizeof(_audit_sites) // sizeof(unsigned long long))],
            [int(_audit_work[i]) for i in range(sizeof(_audit_work) // sizeof(unsigned long long))])
"""
    )

    def replace(path, old, new):
        path = checkout / "nvarray" / path
        source = path.read_text()
        if source.count(old) != 1:
            raise RuntimeError(f"Instrumentation anchor changed in {path}: {old}")
        path.write_text(source.replace(old, new, 1))

    replace(
        "_array.pxi",
        "    if count * width < 64:\n",
        "    _audit_work[30] += 1\n    _audit_work[31] += count * width\n"
        "    if count * width < 64:\n",
    )
    for slot, anchor in enumerate((
        "    cdef object _get(self, Py_ssize_t offset):\n",
        "    cdef void _set(self, Py_ssize_t offset, object value) except *:\n",
    ), 32):
        replace("_array.pxi", anchor, anchor + f"        _audit_work[{slot}] += 1\n")

    replace(
        "_operator_kernels.pxi",
        "    cdef uint64_t zero0 = 0, zero1 = 0, zero2 = 0, zero3 = 0\n",
        "    cdef uint64_t zero0 = 0, zero1 = 0, zero2 = 0, zero3 = 0\n"
        "    _audit_work[0] += 1\n    _audit_work[1] += size\n"
    )
    replace(
        "_operator_kernels.pxi",
        "    cdef Py_ssize_t i = nvarray_divide_neon(left, right, out, size)\n",
        "    cdef Py_ssize_t i = nvarray_divide_neon(left, right, out, size)\n"
        "    _audit_work[2] += 1\n    _audit_work[3] += i\n"
        "    _audit_work[4] += size - i\n"
    )
    replace(
        "_operator_kernels.pxi",
        "    source = <double*>matrix._storage.data + matrix._offset\n",
        "    if _audit_fault[0] == 1 and op == 3:\n        return False\n"
        "    source = <double*>matrix._storage.data + matrix._offset\n"
    )
    replace(
        "_operator_kernels.pxi",
        "        nvarray_repeated_row_arithmetic(source, target, values, size, width, op, reverse, column)\n",
        "        _audit_work[5] += 1\n        _audit_work[6] += size\n"
        "        nvarray_repeated_row_arithmetic(source, target, values, size, width, op, reverse, column)\n"
        "        if _audit_fault[0] == 2 and op == 3 and reverse:\n"
        "            target[size - 1] = 42.0\n"
    )
    replace(
        "_operator_kernels.pxi",
        "        nvarray_strided_repeated_row_arithmetic(\n",
        "        _audit_work[16] += 1\n        _audit_work[17] += size\n"
        "        nvarray_strided_repeated_row_arithmetic(\n"
    )
    replace(
        "_binary_math.pxi",
        "    row = <double*>vector._storage.data + vector._offset\n",
        "    row = <double*>vector._storage.data + vector._offset\n"
        "    _audit_work[18] += 1\n    _audit_work[19] += size\n"
    )
    replace(
        "_operator_kernels.pxi",
        "        nvarray_strided_broadcast_compare(\n",
        "        _audit_work[20] += 1\n        _audit_work[21] += size\n"
        "        nvarray_strided_broadcast_compare(\n"
    )
    replace(
        "_division.pxi",
        "    if i == 0 and _nonzero_strided_divisors(right, size, right_step):\n",
        "    _audit_work[7] += 1\n"
        "    if i == 0 and _nonzero_strided_divisors(right, size, right_step):\n"
    )
    replace(
        "_unary_kernels.pxi",
        "    cdef Py_ssize_t i, start = 0\n    if _comparison_type is int64_t:\n",
        "    cdef Py_ssize_t i, start = 0\n"
        "    _audit_work[8] += 1\n    _audit_work[9] += size\n"
        "    if _comparison_type is int64_t:\n",
    )
    replace(
        "_unary_math.pxi",
        "    cdef Py_ssize_t i = 0\n    cdef double x\n    if op == 1:\n",
        "    cdef Py_ssize_t i = 0\n    cdef double x\n"
        "    _audit_work[10] += 1\n    _audit_work[11] += size\n"
        "    if op == 1:\n",
    )
    replace(
        "_unary_math.pxi",
        "        src = source + source_offset\n        dst = <double*>result._storage.data + target_offset\n",
        "        _audit_work[12] += 1\n        _audit_work[13] += inner\n"
        "        src = source + source_offset\n        dst = <double*>result._storage.data + target_offset\n",
    )
    replace(
        "_unary_math.pxi",
        "    for row in range(it.rows):\n        src = <double*>a._storage.data + it.ai\n",
        "    for row in range(it.rows):\n"
        "        _audit_work[22] += 1\n        _audit_work[23] += it.inner\n"
        "        src = <double*>a._storage.data + it.ai\n",
    )
    replace(
        "_operator_kernels.pxi",
        "    if _strided_storage_overlaps_output(a, output, size):\n"
        "        return None\n    return output\n",
        "    if _strided_storage_overlaps_output(a, output, size):\n"
        "        return None\n"
        "    _audit_work[24] += 1\n    _audit_work[25] += size\n"
        "    return output\n",
    )
    replace(
        "_predicates.pxi",
        "                    for row in range(it.rows):\n"
        "                        source = <double*>a._storage.data + it.ai\n",
        "                    for row in range(it.rows):\n"
        "                        _audit_work[26] += 1\n"
        "                        _audit_work[27] += it.inner\n"
        "                        source = <double*>a._storage.data + it.ai\n",
    )
    replace(
        "_reductions.pxi",
        "    if column_rows:\n        if op in (_ROW_ALL, _ROW_ANY):\n",
        "    if column_rows:\n"
        "        _audit_work[14] += 1\n        _audit_work[15] += rows * n\n"
        "        if op in (_ROW_ALL, _ROW_ANY):\n",
    )
    from path_trace import instrument_paths, instrument_range

    instrument_range(checkout)
    instrument_paths(checkout)
    (checkout / "audit-sites.json").write_text(json.dumps(sites, indent=2))


def run(checkout):
    import numpy as np
    import nvarray as nv
    from nvarray import _core
    import pytest

    assert Path(_core.__file__).resolve().parent == checkout / "nvarray"
    sites = json.loads((checkout / "audit-sites.json").read_text())
    fields = [
        "divisor_scans",
        "divisor_elements_requested",
        "simd_calls",
        "explicit_simd_elements",
        "scalar_tail_elements",
        "packed_calls",
        "packed_elements",
        "strided_division_calls",
        "unary_spans",
        "unary_elements",
        "math_spans",
        "math_elements",
        "math_output_spans",
        "math_output_elements",
        "column_reduce_calls",
        "column_reduce_elements",
        "strided_row_calls",
        "strided_row_elements",
        "repeated_extreme_calls",
        "repeated_extreme_elements",
        "broadcast_compare_calls",
        "broadcast_compare_elements",
    ]
    observations = []
    for width, reuse, reverse, fault in (
        [(w, o, r, 0) for w in (2, 3, 4) for o in (False, True) for r in (False, True)]
        + [(3, False, False, 1), (3, False, True, 2)]
    ):
        matrix = np.arange(1.0, 35937 * width + 1).reshape(-1, width)
        row = np.arange(2.0, width + 2)
        left, right = (row, matrix) if reverse else (matrix, row)
        a, b = nv.array(left), nv.array(right)
        out = nv.empty(matrix.shape) if reuse else None
        _core._audit_reset(fault)
        result = nv.divide(a, b, out=out)
        hits, work = _core._audit_counts()
        correct = np.array_equal(np.asarray(result), np.divide(left, right))
        observation = dict(
            width=width,
            reuse=reuse,
            reverse=reverse,
            fault=fault,
            correct=correct,
            **dict(zip(fields, work)),
        )
        observations.append(observation)
        print(observation, flush=True)
        if fault == 2:
            assert not correct
        else:
            assert correct
        if fault == 1:
            assert work[0] > 1 and work[2] > 1 and work[3] == 0
        elif fault == 0:
            assert work[5] == 1 and work[6] == matrix.size, observation
            assert work[0] <= 1 and work[2] == 0, observation

    from tests.test_vectorization_audit import test_division_dispatch_boundaries

    _core._audit_reset(2)
    try:
        test_division_dispatch_boundaries(65, 3, float, True, False, False)
    except AssertionError:
        print(
            "The real reverse-division regression test caught the injected last-lane fault."
        )
    else:
        raise AssertionError(
            "The reverse-division regression test missed the injected fault"
        )
    finally:
        _core._audit_reset()

    column_row_observations = []
    for operation in ("add", "subtract", "multiply", "divide"):
        for width in (2, 3, 4, 5):
            column = np.linspace(0.125, 1.0, 257).reshape(-1, 1)
            row = np.arange(2.0, width + 2)
            for reverse in (False, True):
                expected_args = (row, column) if reverse else (column, row)
                expected = getattr(np, operation)(*expected_args)
                for stepped in (False, True):
                    a = (nv.array(np.repeat(column, 2, axis=0))[::2]
                         if stepped else nv.array(column))
                    b = nv.array(row)
                    args = (b, a) if reverse else (a, b)
                    for reuse in (False, True):
                        out = nv.empty(expected.shape) if reuse else None
                        _core._audit_reset()
                        actual = getattr(nv, operation)(*args, out=out)
                        _, work = _core._audit_counts()
                        np.testing.assert_array_equal(actual, expected)
                        if reuse:
                            assert actual is out
                        packed = width <= 4 and not stepped
                        strided = not packed
                        observation = dict(operation=operation, width=width, reverse=reverse,
                                           reuse=reuse, stepped=stepped,
                                           packed_calls=work[5], packed_elements=work[6],
                                           strided_calls=work[16], strided_elements=work[17])
                        assert work[5] == int(packed), observation
                        assert work[6] == (expected.size if packed else 0), observation
                        assert work[16] == int(strided), observation
                        assert work[17] == (expected.size if strided else 0), observation
                        column_row_observations.append(observation)

    repeated_row_observations = []
    for operation in ("add", "subtract", "multiply", "divide", "minimum", "maximum", "less", "greater_equal", "equal", "not_equal", "logical_and", "logical_or", "logical_xor"):
        for width in (2, 3, 4, 5):
            matrix = np.linspace(0.125, 1.0, 257 * width).reshape(257, width)
            row = np.arange(2.0, width + 2)
            if operation.startswith("logical_"):
                row[0] = 0.0
            for reverse in (False, True):
                for strided in (False, True):
                    a, b = nv.array(matrix), nv.array(row)
                    ma, rb = matrix, row
                    if strided:
                        a, b = a[::-1, ::-1], b[::-1]
                        ma, rb = ma[::-1, ::-1], rb[::-1]
                    expected = getattr(np, operation)(*(rb, ma) if reverse else (ma, rb))
                    args = (b, a) if reverse else (a, b)
                    dtype = bool if expected.dtype.kind == "b" else float
                    out = (nv.empty((257, width * 2), dtype=dtype)[:, ::2] if strided
                           else nv.empty(expected.shape, dtype=dtype))
                    _core._audit_reset()
                    actual = getattr(nv, operation)(*args, out=out)
                    _, work = _core._audit_counts()
                    assert actual is out
                    np.testing.assert_array_equal(actual, expected)
                    extreme = operation in ("minimum", "maximum")
                    expected_index = 20 if dtype is bool else 18 if extreme else 16 if strided or width > 4 else 5
                    packed_expected = True
                    observation = dict(operation=operation, width=width, reverse=reverse,
                                       strided=strided, expected_calls=int(packed_expected),
                                       calls=work[expected_index], elements=work[expected_index+1])
                    assert work[expected_index] == int(packed_expected), observation
                    assert work[expected_index+1] == (expected.size if packed_expected else 0), observation
                    repeated_row_observations.append(observation)

    physical = np.arange(2 * 129 * 6, dtype=float).reshape(2, 129, 6)
    a, b = nv.array(physical)[..., ::2], nv.array([2.0, 3.0, 4.0])
    _core._audit_reset()
    np.testing.assert_array_equal(nv.multiply(a, b), physical[..., ::2] * [2.0, 3.0, 4.0])
    _, work = _core._audit_counts()
    assert work[5] == work[16] == 0
    physical[0, 0, 0] = np.nan
    a = nv.array(physical.reshape(-1, 6))
    b = nv.array(np.arange(1.0, 7.0))
    _core._audit_reset()
    np.testing.assert_array_equal(nv.less(a, b), physical.reshape(-1, 6) < np.arange(1.0, 7.0))
    _, work = _core._audit_counts()
    assert work[20] == 0

    unary_observations = []
    rows, width = 4097, 3
    for name in ("negative", "sqrt"):
        for reuse in (False, True):
            for padded in (False, True):
                pitch = width * 2 + int(padded)
                physical = np.arange(1.0, rows * pitch + 1).reshape(rows, pitch)
                source = nv.array(physical)[:, :2 * width:2]
                expected = getattr(np, name)(physical[:, :2 * width:2])
                out = nv.empty(source.shape) if reuse else None
                _core._audit_reset()
                result = getattr(nv, name)(source, out=out)
                _, work = _core._audit_counts()
                assert np.array_equal(result, expected)
                if reuse:
                    spans, elements = work[22:24]
                else:
                    spans = work[8] + work[10] + work[12]
                    elements = work[9] + work[11] + work[13]
                assert spans == (rows if padded else 1), work
                assert elements == rows * width, work
                unary_observations.append(dict(
                    operation=name, reuse=reuse, padded=padded,
                    spans=spans, elements=elements,
                ))

    physical = np.arange(1.0, 4 * 32 * 32 + 1).reshape(4, 32, 32)
    source = nv.array(physical)[::-1, ::-1, ::-1]
    for name in ("negative", "sqrt", "rint", "signbit"):
        expected = getattr(np, name)(physical[::-1, ::-1, ::-1])
        out = nv.empty(physical.shape, dtype=bool if name == "signbit" else float)[::-1, ::-1, ::-1]
        _core._audit_reset()
        assert getattr(nv, name)(source, out=out) is out
        _, work = _core._audit_counts()
        np.testing.assert_array_equal(out, expected)
        assert work[24:26] == [1, physical.size], work
        unary_observations.append(dict(operation=name, reuse=True, layout="reversed-dense",
                                       spans=work[24], elements=work[25]))

    physical = np.arange(1.0, rows * width * 2 + 1).reshape(rows, width * 2)
    source = nv.array(physical)[:, ::2]
    for name in ("negative", "rint", "isfinite"):
        expected = getattr(np, name)(physical[:, ::2].copy())
        dtype = bool if name == "isfinite" else float
        sentinel = False if dtype is bool else -123.0
        backing = nv.full(physical.shape, sentinel, dtype=dtype)
        out = backing[:, ::2]
        _core._audit_reset()
        assert getattr(nv, name)(source, out=out) is out
        _, work = _core._audit_counts()
        np.testing.assert_array_equal(out, expected)
        np.testing.assert_array_equal(backing[:, 1::2], sentinel)
        index = 26 if dtype is bool else 22
        assert work[index:index+2] == [1, rows * width], work
        unary_observations.append(dict(operation=name, reuse=True, layout="stepped",
                                       spans=work[index], elements=work[index+1]))

    column_observations = []
    physical = np.arange(1.0, rows * width + 1).reshape(width, rows)
    source = nv.array(physical).T
    for name in ("sum", "mean", "amin", "amax", "all", "any"):
        for reuse in (False, True):
            expected = getattr(np, name)(physical.T, axis=1)
            out = nv.empty(expected.shape, dtype=bool if name in ("all", "any") else float) if reuse else None
            _core._audit_reset()
            result = getattr(nv, name)(source, axis=1, out=out)
            _, work = _core._audit_counts()
            assert np.array_equal(result, expected)
            assert work[14] == 1 and work[15] == rows * width, work
            column_observations.append(dict(
                operation=name, reuse=reuse, calls=work[14], elements=work[15],
            ))

    from path_trace import guard_controls, range_controls, mutation_controls
    range_controls(checkout, nv)
    mutation_controls(checkout, nv)
    guard_controls(checkout, nv)

    class SiteCoverage:
        def __init__(self):
            self.total = [0] * len(sites)
            self.executed = {}
            self.results = {}
            self.subjects = {}
            self.cases = [[] for _ in sites]

        @pytest.hookimpl(hookwrapper=True)
        def pytest_runtest_call(self, item):
            _core._audit_reset()
            _core._trace_start()
            yield
            self.executed[item.nodeid] = _core._trace_end()
            subjects = [details for tag, details in item.user_properties if tag == "subject"]
            if subjects:
                self.subjects[item.nodeid] = subjects
            if item.nodeid in self.results and self.results[item.nodeid] != "passed":
                return
            counts, _ = _core._audit_counts()
            for index, count in enumerate(counts):
                if count:
                    self.total[index] += count
                    self.cases[index].append(item.nodeid)

        def pytest_runtest_logreport(self, report):
            if report.when == "call" or not report.passed:
                self.results[report.nodeid] = report.outcome

    coverage = SiteCoverage()
    _core._audit_reset()
    status = pytest.main(["-q", "--disable-warnings"], plugins=[coverage])
    for index, cases in enumerate(coverage.cases):
        coverage.cases[index] = [case for case in cases if coverage.results.get(case) == "passed"]
        if not coverage.cases[index]:
            coverage.total[index] = 0
    with gzip.open(checkout / "path-tests.json.gz", "wt", encoding="utf-8") as output:
        json.dump({"results": coverage.results, "markers": coverage.executed, "subjects": coverage.subjects}, output)
    from benchmarks.audit_build import build_record
    hits = coverage.total
    for site, count, cases in zip(sites, hits, coverage.cases, strict=True):
        site["hits"] = count
        site["tests"] = cases
    (checkout / "audit-results.json").write_text(
        json.dumps(
            {
                "build": build_record(),
                "observations": observations,
                "column_row_observations": column_row_observations,
                "repeated_row_observations": repeated_row_observations,
                "unary_observations": unary_observations,
                "column_observations": column_observations,
                "common_kernels": bool(_core._common_kernels),
                "sites": sites,
                "pytest_exit": int(status),
                "source_hashes": json.loads(
                    (checkout / "audit-source-hashes.json").read_text()
                ),
            },
            indent=2,
        )
    )
    print(
        f"Broadcast iterator sites exercised: {sum(bool(n) for n in hits)}/{len(hits)}"
    )
    return int(status)


def native_source_locations(checkout):
    line_file = checkout / "native-lines.json"
    original_lines = {
        relative: {int(k): v for k, v in lines.items()}
        for relative, lines in (json.loads(line_file.read_text()) if line_file.exists() else {}).items()
    }
    for path in sorted((ROOT / "nvarray").glob("*.pxi")):
        relative = path.relative_to(ROOT).as_posix()
        if relative in original_lines:
            continue
        original = path.read_text().splitlines()
        instrumented = (checkout / relative).read_text().splitlines()
        if original != instrumented:
            original_lines[relative] = {
                current + offset + 1: previous + offset + 1
                for previous, current, size in SequenceMatcher(
                    None, original, instrumented, autojunk=False
                ).get_matching_blocks()
                for offset in range(size)
            }
    # Cython emits verbatim C++ blocks without source-location comments.
    # Match unique five-line windows in those blocks to recover their location.
    embedded = defaultdict(list)
    for path in sorted((ROOT / "nvarray").glob("*.pxi")):
        relative = path.relative_to(ROOT).as_posix()
        source = (checkout / relative).read_text()
        for block in re.finditer(
            r'(?m)^cdef extern from \*:\n    (?:r)?"""\n(.*?)^    """',
            source,
            re.S,
        ):
            lines = [line.strip() for line in block[1].splitlines()]
            first = source.count("\n", 0, block.start(1)) + 1
            for offset in range(len(lines) - 4):
                embedded[tuple(lines[offset:offset + 5])].append(
                    (relative, original_lines.get(relative, {}).get(first + offset, 0))
                )
    generated = (checkout / "nvarray/_core.cpp").read_text().splitlines()
    mappings = []
    for number, line in enumerate(generated, 1):
        match = re.search(r'/\* "(nvarray/[^"]+)"[:](\d+)', line)
        if match:
            mappings.append((number, match[1], int(match[2])))
    mapping_lines = [entry[0] for entry in mappings]

    def location(relative, line):
        if relative == "nvarray/_core.cpp":
            index = bisect_right(mapping_lines, line) - 1
            if index >= 0 and line - mappings[index][0] <= 35:
                _, relative, mapped = mappings[index]
                return relative, original_lines[relative].get(mapped, 0) if relative in original_lines else mapped
            window = tuple(value.strip() for value in generated[line - 1:line + 4])
            matches = embedded.get(window, ())
            if len(matches) == 1:
                return matches[0]
        if relative in original_lines:
            return relative, original_lines[relative].get(line, 0)
        return relative, line

    return location


def write_native_inventory(destination, records, compiler):
    if not records:
        raise RuntimeError("No native function coverage records were collected")
    records.sort(key=lambda row: (row["source"], row["line"], row["function"]))
    with (destination / "native-functions.csv").open(
        "w", newline="", encoding="utf-8"
    ) as handle:
        writer = csv.DictWriter(
            handle, fieldnames=list(records[0]), lineterminator="\n"
        )
        writer.writeheader()
        writer.writerows(records)
    print(
        f"Native functions executed: {sum(bool(row['calls']) for row in records)}/{len(records)}"
    )
    print(f"Raw {compiler} coverage and function inventory:", destination)


def collect_native_coverage(checkout):
    """Inventory GCC function/block coverage, retaining raw gcov JSON."""
    destination = checkout / "native-coverage"
    destination.mkdir(exist_ok=True)
    records = []
    location = native_source_locations(checkout)
    for obj in sorted((checkout / "build").rglob("*.gcno")):
        subprocess.run(
            ["gcov", "-j", "-b", "-c", str(obj)],
            cwd=destination,
            check=True,
            stdout=subprocess.DEVNULL,
        )
    for path in sorted(destination.glob("*.gcov.json.gz")):
        with gzip.open(path, "rt", encoding="utf-8") as handle:
            data = json.load(handle)
        for file in data["files"]:
            source = Path(file["file"])
            if not source.is_absolute():
                source = checkout / source
            if not source.is_relative_to(checkout / "nvarray"):
                continue
            relative = source.relative_to(checkout).as_posix()
            branches = defaultdict(lambda: [0, 0])
            for entry in file.get("lines", []):
                if "function_name" in entry:
                    counts = branches[entry["function_name"]]
                    counts[0] += len(entry["branches"])
                    counts[1] += sum(branch["count"] != 0 for branch in entry["branches"])
            for function in file.get("functions", []):
                name = function["demangled_name"]
                if not ("nvarray_" in name or "__pyx_f_7nvarray_5_core_" in name):
                    continue
                line = function["start_line"]
                mapped_source, mapped_line = location(relative, line)
                records.append({
                    "source": mapped_source,
                    "line": mapped_line,
                    "generated_source": relative,
                    "generated_line": line,
                    "function": name,
                    "calls": function["execution_count"],
                    "blocks": function["blocks"],
                    "blocks_executed": function["blocks_executed"],
                    "branches": branches[function["name"]][0],
                    "branches_taken": branches[function["name"]][1],
                })
    write_native_inventory(destination, records, "GCC")


def collect_llvm_coverage(checkout):
    """Inventory Clang profiling counters without materializing expanded regions."""
    destination = checkout / "native-coverage"
    profiles = sorted(destination.glob("*.profraw"))
    merged = destination / "merged.profdata"
    subprocess.run(["xcrun", "llvm-profdata", "merge", *map(str, profiles), "-o", str(merged)], check=True)
    # llvm-cov's JSON expansion of the generated Cython translation unit can
    # require tens of gigabytes. The profile itself contains the function
    # entry and instrumentation counts without expanding the source regions.
    raw = destination / "llvm-functions.txt"
    with raw.open("w") as handle:
        subprocess.run(["xcrun", "llvm-profdata", "show", "--all-functions", "--counts", str(merged)], check=True, stdout=handle)
    entries = re.findall(
        r"(?m)^  (.+):\n    Hash: .*\n    Counters: (\d+)\n    Function count: (\d+)\n    Block counts: \[(.*?)\]",
        raw.read_text(),
    )
    names = subprocess.run(["c++filt"], input="\n".join(entry[0].rsplit(":", 1)[-1] for entry in entries), text=True, check=True, capture_output=True).stdout.splitlines()
    records = []
    for (symbol, counters, calls, counts), name in zip(entries, names, strict=True):
        if not ("nvarray_" in name or "__pyx_f_7nvarray_5_core_" in name):
            continue
        origin = symbol.rsplit(":", 1)[0] if ":" in symbol else ""
        if origin == "_core.cpp":
            relative = "nvarray/_core.cpp"
        elif (checkout / "nvarray/_kernels" / origin).is_file():
            relative = "nvarray/_kernels/" + origin
        else:
            relative = origin
        records.append({
            "source": relative,
            "line": 0,
            "generated_source": relative,
            "generated_line": 0,
            "function": name,
            "calls": int(calls),
            "counters": int(counters),
            "counters_executed": int(int(calls) != 0) + sum(
                int(value) != 0 for value in counts.split(", ") if value
            ),
        })
    write_native_inventory(destination, records, "LLVM")


def collect_msvc_coverage(checkout, raw):
    """Inventory Visual Studio native block coverage from its XML report."""
    records = []
    location = native_source_locations(checkout)
    for module in ET.parse(raw).getroot().findall("./modules/module"):
        sources = {
            entry.get("id"): Path(entry.get("path"))
            for entry in module.findall("./source_files/source_file")
        }
        for function in module.findall("./functions/function"):
            name = function.get("name")
            type_name = function.get("type_name")
            if type_name:
                name = f"{type_name}::{name}"
            if "nvarray_" not in name and "__pyx_f_7nvarray_5_core_" not in name:
                continue
            for region in function.findall("./ranges/range"):
                source = sources.get(region.get("source_id"))
                if source is not None and source.is_relative_to(checkout / "nvarray"):
                    break
            else:
                continue
            relative = source.relative_to(checkout).as_posix()
            line = int(region.get("start_line"))
            mapped_source, mapped_line = location(relative, line)
            covered = int(function.get("blocks_covered"))
            records.append({
                "source": mapped_source,
                "line": mapped_line,
                "generated_source": relative,
                "generated_line": line,
                "function": name,
                # MSVC supplies block hits, not function entry counts.
                "calls": int(covered > 0),
                "blocks": covered + int(function.get("blocks_not_covered")),
                "blocks_executed": covered,
            })
    write_native_inventory(raw.parent, records, "MSVC")


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("directory", type=Path)
    parser.add_argument("--run", action="store_true")
    parser.add_argument(
        "--gcov",
        action="store_true",
        help="collect GCC native function and block coverage in the diagnostic build",
    )
    parser.add_argument(
        "--llvm-cov", action="store_true",
        help="collect native Clang function and region coverage on macOS ARM64",
    )
    parser.add_argument(
        "--msvc-cov", type=Path,
        help="path to Microsoft.CodeCoverage.Console.exe for native Windows coverage",
    )
    parser.add_argument(
        "--common", action="store_true",
        help="disable architecture/platform specializations in the isolated build",
    )
    parser.add_argument(
        "--check",
        action="store_true",
        help="check saved source hashes against the current checkout",
    )
    args = parser.parse_args()
    checkout = args.directory.resolve()
    if args.check:
        saved = json.loads((checkout / "audit-results.json").read_text())
        expected = saved["source_hashes"]
        actual = source_hashes(ROOT)
        changed = {
            name
            for name in expected.keys() | actual.keys()
            if expected.get(name) != actual.get(name)
        }
        if changed:
            print("Broadcast coverage requires review for", ", ".join(sorted(changed)))
            return 1
        required_sites = {
            (path.name, number)
            for path in sorted((ROOT / "nvarray").glob("*.pxi"))
            for number, line in enumerate(path.read_text().splitlines(), 1)
            if re.match(r"\s*_broadcast_rows_init\(", line)
        }
        observed_sites = {(site["file"], site["line"]) for site in saved["sites"]}
        uncovered = {
            (site["file"], site["line"])
            for site in saved["sites"]
            if not site["hits"] or not site["tests"]
        }
        missing = required_sites - observed_sites
        reviewed = (
            REVIEWED_UNREACHED_SITES.keys()
            if actual.get("nvarray/_binary_math.pxi") == REVIEWED_BINARY_MATH_HASH
            else set()
        )
        unreviewed = uncovered - reviewed
        if missing or unreviewed or observed_sites - required_sites:
            print("Broadcast coverage requires review for sites:", sorted(
                missing | unreviewed | (observed_sites - required_sites)
            ))
            return 1
        print(f"Saved broadcast coverage matches {len(actual)} source and test files")
        print(
            f"Required iterator sites exercised: "
            f"{len(required_sites) - len(uncovered)}/{len(required_sites)}"
        )
        return int(saved["pytest_exit"] != 0)
    if args.run:
        return run(checkout)
    checkout.mkdir(parents=True)
    ignore = shutil.ignore_patterns("__pycache__", "*.so", "*.pyd", "_core.cpp")
    for name in ("nvarray", "tests", "benchmarks", "AI Files"):
        shutil.copytree(ROOT / name, checkout / name, ignore=ignore)
    for name in (
        "setup.py",
        "pyproject.toml",
        "README.md",
        "AGENTS.md",
        "NUMPY_DIFFERENCES.md",
    ):
        shutil.copy2(ROOT / name, checkout / name)
    instrument(checkout)
    env = {
        **os.environ,
        "PYTHONPATH": str(checkout),
        "OPENBLAS_NUM_THREADS": "1",
        "OMP_NUM_THREADS": "1",
    }
    if sum(bool(value) for value in (args.gcov, args.llvm_cov, args.msvc_cov)) > 1:
        parser.error("select one compiler coverage format")
    if args.gcov or args.common or args.llvm_cov:
        flags = env.get("CXXFLAGS", sysconfig.get_config_var("CFLAGS") or "")
        if args.common:
            flags += " -DNVARRAY_COMMON_KERNELS"
        if args.gcov:
            flags += " -O1 -fno-inline --coverage -fprofile-update=atomic"
        if args.llvm_cov:
            flags += " -fprofile-instr-generate -fcoverage-mapping"
        env["CXXFLAGS"] = flags
    if args.gcov:
        env["LDFLAGS"] = f"{env.get('LDFLAGS', '')} --coverage"
    if args.llvm_cov:
        env["LDFLAGS"] = f"{env.get('LDFLAGS', '')} -fprofile-instr-generate"
        (checkout / "native-coverage").mkdir()
        env["LLVM_PROFILE_FILE"] = str(checkout / "native-coverage" / "%p.profraw")
    if args.msvc_cov:
        opt = "/O2" if platform.machine().lower() == "arm64" else "/Od /Ob0"
        env["_CL_"] = f'{env.get("_CL_", "")} /Zi {opt} /GL-'
        env["_LINK_"] = f'{env.get("_LINK_", "")} /DEBUG /PROFILE /LTCG:OFF'
        env["DOTNET_COVERAGE_TELEMETRY_OPTOUT"] = "1"
        env["DOTNET_COVERAGE_NOLOGO"] = "1"
    subprocess.run(
        [sys.executable, "setup.py", "build_ext", "--inplace"],
        cwd=checkout,
        env=env,
        check=True,
    )
    if args.msvc_cov:
        destination = checkout / "native-coverage"
        destination.mkdir()
        extension, = (checkout / "nvarray").glob("_core*.pyd")
        pdb, = (checkout / "build").glob(f"lib.*/nvarray/{extension.stem}.pdb")
        shutil.copy2(pdb, extension.with_suffix(".pdb"))
        runtime_dir = next(
            parent / "Team Tools/Dynamic Code Coverage Tools"
            for parent in args.msvc_cov.resolve().parents
            if (parent / "Team Tools/Dynamic Code Coverage Tools").is_dir()
        )
        runtime = (
            runtime_dir / "arm64/static_covrunarm64.dll"
            if platform.machine().lower() == "arm64"
            else runtime_dir / "amd64/static_covrun64.dll"
        )
        shutil.copy2(runtime, extension.parent / runtime.name)
        entry = checkout / "audit-entry.py"
        entry.write_text(
            "from pathlib import Path\nimport runpy\n"
            f"run = runpy.run_path({str(Path(__file__).resolve())!r})['run']\n"
            "raise SystemExit(run(Path(__file__).resolve().parent))\n"
        )
        with (destination / "instrument.log").open("w") as log:
            subprocess.run([
                str(args.msvc_cov.resolve()), "instrument", str(extension),
            ], cwd=checkout, env=env, stdout=log, stderr=subprocess.STDOUT, check=True)
        raw = destination / "msvc-coverage.xml"
        status = subprocess.call([
            str(args.msvc_cov.resolve()), "collect", "--output-format", "xml",
            "--output", str(raw),
            sys.executable, str(entry),
        ], cwd=checkout, env=env)
        collect_msvc_coverage(checkout, raw)
    else:
        status = subprocess.call(
            [sys.executable, str(Path(__file__).resolve()), str(checkout), "--run"],
            cwd=checkout,
            env=env,
        )
    if args.gcov:
        collect_native_coverage(checkout)
    if args.llvm_cov:
        collect_llvm_coverage(checkout)
    return status


if __name__ == "__main__":
    raise SystemExit(main())
