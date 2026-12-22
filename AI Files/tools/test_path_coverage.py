"""Mutation tests for the audit validator. Run with pytest from this directory."""

from copy import deepcopy
import json

import pytest

from path_coverage import (EVIDENCE, ROOT, RANGE_LABELS, build_issues, differences,
                           fault_issues, public_issues, range_issues, read, source_issues,
                           suite_issues, sweep_issues)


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
               output_reuse="True", numpy_ns=1.0, native_ns=1.0, ratio=1.0,
               numpy_seconds=json.dumps([1e-9] * 6), native_seconds=json.dumps([1e-9] * 6))
    assert not sweep_issues("controls", [row], [row])
    for change in (dict(output_reuse="False"), dict(native_ns=2.0), dict(mode="allocate"), dict(ratio=10)):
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


@pytest.mark.parametrize("case,shape,limit", [
    ("array_dtype", [8, 3], 24), ("ravel_multi_index_order", [8], 2),
])
def test_chart_bounds_python_boundary_work(case, shape, limit):
    from path_coverage import chart_issues, sha

    node = f"tests/test_public_arguments.py::test_public_argument_benchmark[nvarray-8-{case}]"
    record = dict(node=node, work=[0] * 33 + [limit], markers={"0": 2},
                  result={"shape": shape}, status="passed")
    sample = dict(fullname=node, param="fixture", params=dict(backend="nvarray"))
    trace = dict(binary="b", script=sha(ROOT / "AI Files/tools/path_chart.py"),
                 samples="xyz", records=[record])
    assert not chart_issues([sample], trace, "b", "xyz", 2)
    record["work"][-1] += 1
    assert chart_issues([sample], trace, "b", "xyz", 2)
    record["work"][-1] = 0
    record["work"][-2] = 1
    assert chart_issues([sample], trace, "b", "xyz", 2)


def test_require_both_functional_and_benchmark_runs():
    functional = "21310 passed, 93 skipped, 72 warnings in 15.64s"
    benchmark = "2 passed, 27 deselected in 26.11s"
    observations = dict(passed=21310, skipped=93)
    rows = [dict(fullname="a", options={}), dict(fullname="b", options={}), dict(fullname="other")]
    combined = functional + "\n" + benchmark
    assert not suite_issues(combined, combined, observations, rows)
    assert not suite_issues(functional, benchmark, observations, rows)
    assert suite_issues(benchmark, benchmark, observations, rows)
    assert suite_issues(functional, functional, observations, rows)
    assert suite_issues("1" + functional, benchmark, observations, rows)
    assert suite_issues(functional, "1" + benchmark, observations, rows)
    assert suite_issues(functional, benchmark, observations, [rows[0], rows[0]])


def test_cast_records_are_independent_of_unsafe_add():
    from path_coverage import cast_issues, sha
    import path_cast
    from pathlib import Path

    records = [path_cast.execute(*case) for case in path_cast.fixtures()]
    data = dict(records=records, script=sha(Path(path_cast.__file__)), build={"sha256": "expected"})
    assert not cast_issues(data, data["build"])
    records[0]["digest"] = "wrong"
    assert cast_issues(data, data["build"])
    records[0] = records[1]
    assert cast_issues(data, data["build"])


def test_guard_witnesses_require_passing_observations():
    from path_coverage import coverage_rows

    site = dict(source="example", line=1, kind="guard", id="s", family="binary")
    marks = [dict(site, evaluated=True), site]
    suite = dict(results={"bad": "failed", "ignored": "skipped"},
                 markers={"bad": {"0": 1, "1": 1}, "ignored": {"0": 1}}, subjects={})
    hit = dict(status="passed", node="hit", markers={"0": 1, "1": 1})
    miss = dict(status="passed", node="miss", markers={"0": 1})
    result = lambda *observations: next(coverage_rows([site], marks, suite, observations))
    assert result()["status"] == "unentered"
    assert result(hit)["status"] == "taken only"
    assert result(miss)["status"] == "rejected only"
    row = result(hit, miss)
    assert row["status"] == "both outcomes"
    assert (row["entered_by"], row["rejected_by"]) == ("hit", "miss")
    with pytest.raises(ValueError, match="unpaired"):
        next(coverage_rows([site], marks[:1], suite))


def test_payloads_use_input_bits_and_record_numpy_variation():
    import path_payload
    from path_coverage import payload_issues, sha
    from pathlib import Path

    rows = list(path_payload.probes())
    data = dict(build={"sha256": "expected"}, script=sha(Path(path_payload.__file__)), records=rows)
    assert not payload_issues(data, data["build"])
    # Simulate a recorded NumPy preference for the right operand.
    n = rows[0]["elements"]
    rows[0].update(numpy=[0, n], changed=n, first=0, numpy_digest="different")
    assert not payload_issues(data, data["build"])
    rows[0].update(native=[0, n], digest="different")
    assert payload_issues(data, data["build"])
    rows[0] = rows[1]
    assert payload_issues(data, data["build"])


def test_cross_platform_results_count_ids_once_and_keep_skips_separate():
    from path_report import test_outcomes

    profiles = {
        "linux": {"a": "passed", "b": "skipped", "c": "passed", "d": "skipped"},
        "windows": {"a": "passed", "b": "passed", "d": "skipped"},
    }
    rows = list(test_outcomes(profiles))
    assert [(row["test"], row["passed"], row["skipped"], row["missing"]) for row in rows] == [
        ("a", 2, 0, 0), ("b", 1, 1, 0), ("c", 1, 0, 1), ("d", 0, 2, 0)
    ]
    assert rows[2]["windows"] == "missing"


def test_skip_reasons_expire_with_their_source_and_evidence():
    import path_skips
    from path_coverage import sha, skip_issues

    cases = path_skips.controls()
    assert len(cases) == 8
    current = dict(path_skips.REVIEWED)
    data = dict(build="release", script=sha(ROOT / "AI Files/tools/path_skips.py"),
                sources=current.copy(), reasons=cases.copy())
    assert not skip_issues(data, "release", current, cases)
    assert skip_issues(data, "other", current, cases)
    data["reasons"].popitem()
    assert skip_issues(data, "release", current, cases)
    data["reasons"] = cases
    current["tests/test_array.py"] = "changed"
    assert skip_issues(data, "release", current, cases)


def test_generated_expression_instrumentation_preserves_nested_calls():
    from path_loop_calls import instrument, end_call

    rows = []
    text = 'value = PyNumber_Add(PyLong_FromLong(2), get(")"));'
    observed = instrument(text, rows, ("nvarray/unit.pxi", 34), 200)
    assert observed == 'value = (nv_probe[0]++, PyNumber_Add((nv_probe[1]++, PyLong_FromLong(2)), get(")")));'
    assert [r["helper"] for r in rows] == ["PyNumber_Add", "PyLong_FromLong"]
    with pytest.raises(ValueError):
        end_call("a + b", 0)


def test_generated_helper_fixtures_distinguish_zero_counts_and_repeated_calls():
    from path_loop_review import summarize

    record = dict(source="nvarray/unit.pxi", line=15, helper="PyIter_Next")
    rows = list(summarize([record, record], [
        dict(name="object", n=4, hits={"0": 1, "1": 4}), dict(name="empty", n=0, hits={})
    ]))
    assert [(row["helper"],row["count"]) for row in rows] == [("PyIter_Next",5),("",0)]


@pytest.mark.parametrize("source,expected", [
    ("for (int i = 0; i < n; ++i) out[i] = 0;",
     "for (int i = 0;nv_audit_decide(5, static_cast<bool>(i < n)); ++i) out[i] = 0;"),
    ("while (next(i) && i < n) ++i;",
     "while (nv_audit_decide(5, static_cast<bool>(next(i) && i < n))) ++i;"),
    ("for (auto value : values) sum += value;", None),
    ("for (; i < n;", None),
])
def test_native_loop_markers_cover_unbraced_bodies(source, expected):
    from path_trace import native_loop_decision

    assert native_loop_decision(source, 5) == expected


def test_open_path_group_keeps_line_hits_separate_from_call_evidence():
    from path_gap_review import group_sites

    site = dict(id="x", source="x.cpp", line=1, owner="f", kind="loop", family="binary")
    observations = {
        "native": [dict(id="x", status="unmapped", entered=0, rejected="", entered_by="", rejected_by="")],
        "common": [dict(id="x", status="unentered", entered=0, rejected="", entered_by="", rejected_by="")],
    }
    row, = list(group_sites([site], observations, {"gcc": [dict(id="x", hits="8")]}))
    assert row["all_profiles_unresolved"] and not row["any_body_entered"] and row["gcc_line_hits"] == 8


def test_api_review_notes_do_not_change_signature_fingerprint(tmp_path):
    from vectorization_audit import api_contract_hash

    path = tmp_path / "api.csv"
    header = "api,kind,argument,signature,status,functional_tests\n"
    path.write_text(header + "nv.add,callable,left,(left),binding tested,test_a\n")
    old = api_contract_hash(path)
    path.write_text(header + "nv.add,callable,left,(left),reviewed,test_b\n")
    assert api_contract_hash(path) == old
    path.write_text(header + "nv.add,callable,value,(value),reviewed,test_b\n")
    assert api_contract_hash(path) != old


def test_reviewed_links_require_passing_test_ids():
    from path_coverage import reviewed_link_issues

    fields = ("functional_tests", "default_tests", "nondefault_tests", "edge_tests",
              "invalid_tests", "interaction_tests", "benchmark")
    row = dict(api="x", argument="casting", status="reviewed", **dict.fromkeys(fields, "tests/a.py::test_x[a]"))
    passed = dict(results={"tests/a.py::test_x[a]": "passed"})
    assert not reviewed_link_issues([row], passed)
    missing = dict(results={"tests/a.py::test_x[b]": "passed"})
    assert len(reviewed_link_issues([row], missing)) == len(fields)


def test_switch_selection_does_not_treat_fallthrough_as_selection():
    from path_coverage import coverage_rows

    sites = [
        dict(id=name, source="unit.cpp", line=i+1, kind="guard", family="binary")
        for i, name in enumerate(("switch", "a", "b", "default"))
    ]
    markers = [dict(sites[0], switch=True), *(dict(site, switch_parent=0) for site in sites[1:])]
    observations = [
        dict(node="a selected", status="passed", markers={"0": 1, "1": 1}),
        dict(node="default selected", status="passed", markers={"0": 1, "3": 1}),
        dict(node="switch not reached", status="passed", markers={}),
    ]
    tests = dict(results={}, markers={}, subjects={})
    result = list(coverage_rows(sites, markers, tests, observations))
    assert [r["status"] for r in result] == ["switch evaluated", "both outcomes", "rejected only", "both outcomes"]
    assert result[1]["entered_by"] == "a selected"
    assert result[1]["rejected_by"] == "default selected"
    assert result[2]["rejected"] == 2
    assert result[2]["rejected_by"] == "a selected"


def test_direct_numpy_range_requires_successful_boundary_conversion():
    from path_coverage import unsupported_direct_range

    row = dict(
        original="(['int64(np.int64(7))'], {})",
        translated="(['int(7)'], {})",
        original_result="mismatch: dtype int64 vs float64",
        translated_result="matched",
    )
    assert unsupported_direct_range(row)
    assert unsupported_direct_range(
        dict(row, original="(['ndarray(ndarray((),int64,strides=(),7))'], {})")
    )
    assert not unsupported_direct_range(dict(row, translated_result="mismatch: values"))
    assert not unsupported_direct_range(dict(row, original="(['int(7)'], {})"))
    assert not unsupported_direct_range(dict(row, translated="(['int(8)'], {})"))


def test_reviewed_layout_requires_actual_timing_samples():
    from path_coverage import reviewed_link_issues

    witness = "tests/a.py::test_x[a]"
    fields = ("functional_tests", "default_tests", "nondefault_tests",
              "edge_tests", "invalid_tests", "interaction_tests")
    row = dict(api="nvarray.add", argument="order", status="reviewed",
               **dict.fromkeys(fields, witness),
               benchmark="benchmarks/full_benchmark.py::benchmark_supplemental[add.column_major]")
    tests = dict(results={witness: "passed"})
    samples = [
        dict(fullname="tests/test_full_benchmark.py::test_full_operation_benchmark",
             params=dict(name="add.column_major", size=size, backend=backend))
        for size in (3, 1024) for backend in ("numpy", "nvarray")
    ]
    assert not reviewed_link_issues([row], tests, samples)
    assert reviewed_link_issues([row], tests, samples[:-1])


def test_bulk_generated_helpers_are_reported_by_fixture(tmp_path):
    import gzip
    import json
    from path_loop_review import bulk_loop_gaps

    controls = tmp_path / "diagnostic-controls"
    controls.mkdir()
    records = [
        dict(source="nvarray/_determinant.pxi", line=400, helper="PyFloat_FromDouble"),
        dict(source="nvarray/_determinant.pxi", line=401, helper="PyTuple_GET_ITEM"),
    ]
    fixtures = [
        dict(name="norm integer matrix frobenius", n=4097, hits={"0": 8194, "1": 2}),
        dict(name="norm integer matrix frobenius", n=8, hits={"0": 16}),
    ]
    for name, data in (("loop-build", dict(records=records)), ("loop-fixtures", dict(records=fixtures))):
        (controls / f"{name}.json.gz").write_bytes(gzip.compress(json.dumps(data).encode()))
    assert len(list(bulk_loop_gaps(tmp_path))) == 1
    assert "8194 calls to PyFloat_FromDouble" in next(bulk_loop_gaps(tmp_path))
