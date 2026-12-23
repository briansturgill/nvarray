"""Fault injection and independent checks for the NumPy contract replay."""

from pathlib import Path
import gzip
import json
import subprocess
import sys
import warnings

import numpy as np
import pytest
import nvarray as nv
import numpy_contract as audit
from numpy_controls import layouts, output_rows, positional_cases
from numpy_predicates import probe

BASE = Path(__file__).resolve().parents[1] / "numpy-contract"


def test_overlap_and_readonly_are_preserved_without_touching_source():
    raw = np.arange(24, dtype=np.int64)
    a, b = nv.asarray(raw[::-2]), nv.asarray(raw[1::2])
    raw.setflags(write=False)
    c = nv.asarray(raw[1::2])
    args, kw, pairs = audit.clone(([a, b, c],), dict(out=b))
    x, y, z = args[0]
    assert len(pairs) == 3 and kw["out"] is y
    assert x.strides == (-16,) and np.shares_memory(x, y)
    assert not z.flags.writeable
    y[0] = 314
    assert x[-1] == z[0] == 314 and raw[1] == 1


def test_cross_type_alias_and_noncanonical_boolean():
    raw = np.array([1, 128, 0, 255, 1, 0, 0, 1], dtype=np.uint8)
    a = nv.asarray(raw.view(bool))
    b = nv.asarray(raw.view(np.int64))
    (x, y), _, _ = audit.clone((a, b), {})
    assert np.shares_memory(x, y)
    np.testing.assert_array_equal(x.view(np.uint8), raw)
    y[0] = 0
    assert not x.any() and raw[1] == 128


def test_zero_stride_and_empty_axes():
    a = np.broadcast_to(np.arange(3), (4, 3))
    (x, y), _, _ = audit.clone((a, a[:0]), {})
    assert x.strides == a.strides and y.strides == a[:0].strides
    assert not np.shares_memory(a, x)


def test_generator_cannot_be_consumed_by_replay():
    it = (k for k in range(4))
    status, *_ = audit.reference("nvarray.fromiter", (it, int), {})
    assert status == "generator" and next(it) == 0


@pytest.mark.parametrize(
    "field",
    (
        "value",
        "dtype",
        "shape",
        "strides",
        "empty-strides",
        "singleton",
        "writable",
        "zero-sign",
        "sharing",
        "identity",
        "offset",
        "category",
        "scalar",
        "container",
    ),
)
def test_independent_oracle_detects_faults(field):
    a = np.zeros((2, 3))
    b = a.copy()
    pairs = []
    if field == "value":
        a[1, 2] = 1
    elif field == "dtype":
        a = a.astype(int)
    elif field == "shape":
        a = a.T
    elif field == "strides":
        a = a.copy(order="F")
    elif field == "empty-strides":
        a, b = a[:0], np.zeros((0, 3))
    elif field == "singleton":
        a, b = a[:, None], b.reshape(2, 1, 3)
    elif field == "writable":
        a.flags.writeable = False
    elif field == "zero-sign":
        a[0, 0] = -0.0
    elif field == "sharing":
        pairs = [(a.copy(), b)]
    elif field == "identity":
        pairs = [(a.view(), b)]
    elif field == "offset":
        pairs = [(a, b)]
        a, b = a[:, 1:], b[:, :-1]
    elif field == "category":
        a, b = 0.0, np.asarray(0.0)
    elif field == "scalar":
        a, b = 0.0, np.float64(0.0)
    elif field == "container":
        a, b = [a], (b,)
    issues = {}
    audit.compare(a, b, pairs, issues)
    assert field in issues


def test_default_stack_would_reject_the_old_allocation():
    x = np.arange(15).reshape(5, 3).T
    actual = nv.stack([nv.asarray(x)] * 2)
    expected = np.stack([x] * 2)
    assert not audit.differences("nvarray.stack", actual, None, expected, None, [])
    old = np.ascontiguousarray(expected)
    assert set(audit.differences("nvarray.stack", old, None, expected, None, [])) == {
        "strides"
    }


def test_mutation_detected_even_on_rejection():
    problems = audit.differences(
        "nvarray.add",
        None,
        ValueError(),
        None,
        ValueError(),
        [(np.arange(3), np.zeros(3, dtype=int))],
    )
    assert "post-value" in problems


def test_ignore_uninitialized_bytes_only():
    a = nv.ones(2)
    assert not audit.differences("nvarray.empty", a, None, np.zeros(2), None, [])
    assert "shape" in audit.differences("nvarray.empty", a, None, np.zeros(3), None, [])


def test_drift_detected_when_totals_are_unchanged(tmp_path):
    for i in (1, 2):
        d = tmp_path / str(i)
        d.mkdir()
        for name in ("arguments.csv", "api.csv"):
            (d / name).write_bytes((BASE / name).read_bytes())
        payload = [["nvarray.stack", f"case{i}", ["strides"]]]
        (d / "events.json.gz").write_bytes(gzip.compress(json.dumps(payload).encode()))
    problems = list(audit.changes(tmp_path / "1", tmp_path / "2"))
    assert len(problems) == 1 and "case2" in problems[0]


def test_guarded_output_and_identity():
    seen = set()
    for row in output_rows():
        seen.add(row["api"])
        assert all(
            value == "ok" for k, value in row.items() if k.startswith("nv_")
        ), row
    assert seen == set(audit.public.output_entries())


def test_layout_and_following_reshape():
    """Reject new layout or view differences. A resolved difference may disappear."""

    def key(r):
        return r["api"], r["layout"], r["order"]

    saved = {key(r): r for r in audit.read_csv(BASE / "layout.csv")}
    for row in layouts():
        old = saved.pop(key(row))
        assert not row["issues"] or row["issues"] == old["issues"], row
        if row["nv_strides"] != row["np_strides"]:
            assert (row["nv_strides"], row["np_strides"]) == (
                old["nv_strides"],
                old["np_strides"],
            ), row
        if row["nv_flat"] != row["np_flat"]:
            assert (
                (row["nv_flat"], row["np_flat"])
                == (old["nv_flat"], old["np_flat"])
            ), row
    assert not saved


def test_positional_examples_still_work():
    saved = {
        (r["api"], r["position"], r["nv_arg"], r["np_arg"]): r
        for r in audit.read_csv(BASE / "positional.csv")
    }
    with warnings.catch_warnings():
        warnings.simplefilter("ignore", DeprecationWarning)
        for row in positional_cases():
            key = row["api"], str(row["position"]), row["nv_arg"], row["np_arg"]
            old = saved.pop(key)
            assert row["nv"] == "ok", row
            assert set(row["differences"].split()) <= set(
                old["differences"].split()
            ), row
    assert not saved


def test_zero_ties_against_previous_nvarray_results():
    """Flag changes to the observed signs without hard-coding NumPy's choices."""
    script = Path(__file__).with_name("numpy_zero_ties.py")
    current = json.loads(subprocess.check_output([sys.executable, "-B", script]))
    saved = json.loads(gzip.decompress((BASE / "zero-ties.json.gz").read_bytes()))

    def signs(probe):
        result = {}
        for row in probe["records"]:
            key = tuple(row[k] for k in ("name", "n", "pattern", "mode", "first"))
            assert key not in result
            result[key] = row["nvarray"]
        return result

    observed = signs(current)
    assert len(observed) == 1960
    predicates = json.loads((BASE / "predicates.json").read_bytes())
    assert saved.keys() == predicates.keys()
    for host, probe in saved.items():
        assert probe["binary"] == predicates[host]["binary"]
        assert observed == signs(probe), host


def test_scalar_oracle_for_stepped_predicates():
    for data in probe()["nvarray"].values():
        assert data["cases"] == 168
        assert data["wrong"] == data["outside"] == 0


def test_missing_node_fails_even_when_entry_counts_match(tmp_path):
    for name in ("arguments.csv", "api.csv", "events.json.gz"):
        (tmp_path / name).write_bytes((BASE / name).read_bytes())
    (tmp_path / "summary.json").write_text(json.dumps({"platform": "linux-aarch64"}))
    counts = json.loads(gzip.decompress((BASE / "nodes.json.gz").read_bytes()))
    missing = next(iter(counts))
    del counts[missing]
    (tmp_path / "nodes.json.gz").write_bytes(gzip.compress(json.dumps(counts).encode()))
    assert list(audit.changes(BASE, tmp_path)) == [f"lost subject executions {missing}"]


def test_chart_regression_cannot_hide_in_total():
    from numpy_chart import regressions

    record = dict(
        operation="test",
        inputs="2 x 3",
        output_reuse=False,
        issues=["strides"],
        numpy=[dict(strides=[8, 16])],
        nvarray=[dict(strides=[24, 8])],
    )
    corrected = dict(record, issues=[], nvarray=record["numpy"])
    changed = dict(record, nvarray=[dict(strides=[-24, 8])])
    assert not list(regressions([record], [corrected]))
    assert list(regressions([corrected], [record]))
    assert list(regressions([record], [changed]))
    assert list(regressions([record], []))
    assert list(regressions([corrected], [dict(corrected, nvarray=[], numpy=[])]))
    with pytest.raises(ValueError):
        list(regressions([record], [record, record]))
