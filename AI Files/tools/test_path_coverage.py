"""Mutation tests for the audit validator. Run with pytest from this directory."""

from copy import deepcopy
import json

import pytest

from path_coverage import (EVIDENCE, ROOT, RANGE_LABELS, build_issues, differences,
                           fault_issues, public_issues, range_issues, read, source_issues,
                           sweep_issues)


def controls():
    rows = read(ROOT / "AI Files/PUBLIC_API_COVERAGE.csv")
    report = [dict(operation="arange: " + label, inputs=f"{size:,} elements",
                   numpy_ns="1", nvarray_ns="2") for label, sizes in RANGE_LABELS.items()
              for size in sizes]
    work = read(EVIDENCE / "required-ranges.csv.gz")
    for r in work:
        n = int(r["size"])
        r.update(size=n, python_elements=0, values_match=True, allocations=1,
                 object_gets=0, object_sets=0, bytes=max(n, 1) * (1 if r["kind"] == "bool" else 8))
        counts = dict(copy=0, block=0, tail=0, cast=0, typed=0)
        if r["case"] in ("integer stop", "float dtype", "float stop") and n in (60, 576, 1024):
            counts["copy"] = n
        elif r["kind"] == "float":
            counts.update(block=n & ~15, tail=n % 16)
        else:
            counts.update(typed=n)
        r["completed"] = counts
    assert not range_issues(rows, report, work)
    return rows, report, work


@pytest.mark.parametrize("mutation,error", [
    ("unrelated", "edge_tests"), ("missing", "missing"), ("duplicate", "duplicate"),
    ("dtype", "missing"), ("loop", "Python element"), ("tail", "wrong route"),
    ("values", "values or dtype"), ("missing work", "range work missing"),
])
def test_reject_false_range_evidence(mutation, error):
    rows, report, work = controls()
    subject = next(r for r in work if r["size"] == 576 and r["case"] == "float dtype")
    if mutation == "unrelated":
        row = next(r for r in rows if r["api"] == "nvarray.arange")
        row["edge_tests"] = "tests/test_array.py::test_linspace"
    elif mutation == "missing":
        report.pop()
    elif mutation == "duplicate":
        report.append(report[0])
    elif mutation == "dtype":
        subject["kind"] = "int"
    elif mutation == "loop":
        subject["python_elements"] = 576
    elif mutation == "tail":
        subject["completed"]["copy"] -= 1
    elif mutation == "values":
        subject["values_match"] = False
    elif mutation == "missing work":
        work.remove(subject)
    assert any(error in problem for problem in range_issues(rows, report, work))


def test_inventory_and_edit_detection():
    assert not source_issues(EVIDENCE)
    record = {"source_hashes": {"tests/test_arange.py": "a"}, "pytest_exit": 0,
              "common_kernels": False}
    old = record["source_hashes"]
    assert not build_issues(record, old, "fluffy", "native")
    for changed in ({}, {"tests/test_arange.py": "b"}, {**old, "new-loop.h": "a"}):
        assert build_issues(record, changed, "fluffy", "native")
    assert build_issues(record, old, "fluffy", "common")
    assert list(differences("loop", ["dispatch"], ["dispatch", "new"]))
    assert list(differences("loop", ["dispatch"], []))


def test_reject_skipped_unbound_or_unasserted_subject():
    node = "tests/test_public_paths.py::test_public_options[nvarray.arange-arange]"
    subject = dict(api="nvarray.arange", arguments=dict(dtype="float"),
                   result="float64", markers={"5": 1}, work=[])
    rows = [dict(api="nvarray.arange", argument="dtype")]
    tests = dict(results={node: "passed"}, subjects={node: [subject]})
    assert not public_issues(rows, tests, [node])[0]
    for field, changed in (("api", "nvarray.linspace"), ("arguments", {}), ("result", None)):
        copy = deepcopy(tests)
        call = copy["subjects"][node][0]
        if changed is None:
            del call[field]
        else:
            call[field] = changed
        assert public_issues(rows, copy, [node])[0]
    tests["results"][node] = "skipped"
    assert public_issues(rows, tests, [node])[0]


def test_reject_relabelled_output_or_unpaired_samples():
    row = dict(operation="add", layout="column-row", rows=32, width=3, mode="reuse",
               output_reuse="True", numpy_ns=1.0, native_ns=1.0,
               numpy_seconds=json.dumps([1e-9] * 6), native_seconds=json.dumps([1e-9] * 6))
    assert not sweep_issues("controls", [row], [row])
    for change in (dict(output_reuse="False"), dict(native_ns=2.0), dict(mode="allocate")):
        assert sweep_issues("controls", [row], [{**row, **change}])


def test_empty_manifest_cannot_certify_a_build():
    from path_coverage import artifact_issues

    errors = artifact_issues(dict(schema=1, files={}, tools={}), EVIDENCE)
    assert "stale audit tool path_trace.py" in errors
    assert "unregistered evidence fred-common/chart.json.gz" in errors


@pytest.mark.parametrize("mode", ["native", "common"])
def test_report_source_and_hash(tmp_path, monkeypatch, mode):
    import gzip
    import path_coverage as audit

    monkeypatch.setattr(audit, "ROOT", tmp_path)
    folder = tmp_path / f"fluffy-{mode}"
    folder.mkdir()
    if mode == "native":
        report = tmp_path / "AI Files/benchmarks/CURRENT_BENCHMARK_test.csv"
        report.parent.mkdir(parents=True)
        report.write_text("operation,nvarray_ns\nadd,42\n")
    else:
        report = folder / "samples.json.gz"
        report.write_bytes(gzip.compress(b'{"rows":[{"operation":"add","nvarray_ns":"42"}]}'))

        def rebuild(samples, *, common):
            assert common
            return samples

        monkeypatch.setattr(audit, "reconstructed_rows", rebuild)
    info = dict(report=report.name, report_sha256=audit.sha(report))
    assert audit.report_rows(folder, mode, info) == [{"operation": "add", "nvarray_ns": "42"}]
    report.write_bytes(b"stale")
    with pytest.raises(ValueError, match="wrong full report"):
        audit.report_rows(folder, mode, info)


def test_replay_rejects_mixed_runs_and_mislabelled_arguments():
    from path_coverage import replay_issues, sha

    required = dict(sweep="shape", operation="add", rows="4", width="3",
                    layout="packed", mode="reuse")
    case = list(required.values())
    node = "test.py::test_sweep_dispatch[" + "-".join(case) + "]"
    meta = dict(dtype="float64", strides=[24, 8])
    timed = {tuple(case): dict(dtype="float64", strides="(24, 8)")}
    record = dict(status="passed", node=node, markers={"1": 3}, case=case,
                  work=[0] * 34, options=dict(out=meta), result=meta)
    script = sha(ROOT / "AI Files/tools/path_replay.py")
    replay = dict(binary="a", script=script, records=[record])
    assert not replay_issues([required], replay, "a", timed, 2)
    assert replay_issues([required], replay, "b", timed, 2)
    for change in (dict(status="skipped"), dict(options={}), dict(work=[0] * 33 + [3]),
                   dict(result=dict(dtype="int64", strides=[24, 8])), dict(markers={"2": 1})):
        altered = dict(replay, records=[dict(record, **change)])
        assert replay_issues([required], altered, "a", timed, 2)


def test_chart_rejects_wrong_backend_and_unfinished_call():
    from path_coverage import chart_issues, sha

    record = dict(node="f[x-4]", work=[0] * 34, markers={"0": 2}, result=1, status="passed")
    sample = dict(fullname="f", params=dict(backend="nvarray", name="x", size=4))
    script = sha(ROOT / "AI Files/tools/path_chart.py")
    trace = dict(binary="b", script=script, samples="xyz", records=[record])
    assert not chart_issues([sample], trace, "b", "xyz", 2)
    assert chart_issues([sample], trace, "b", "old", 2)
    record["status"] = "unverified"
    assert chart_issues([sample], trace, "b", "xyz", 2)
    record["status"] = "passed"
    sample["params"]["backend"] = "numpy"
    assert chart_issues([sample], trace, "b", "xyz", 2)
