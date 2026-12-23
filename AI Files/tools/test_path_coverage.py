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

def test_expression_conditions_distinguish_statements_and_filters():
    from path_expressions import expression_conditions

    source = """def f(a, b):
        if a:
            x = (1
                 if b
                 else 2)
            y = [i if i > 1 else 0 for i in range(3) if i != 2]
            z = (a if (b if a else False) else 0)
            return x, y, z
    """
    conditions = list(expression_conditions(source))
    assert [x.text for x in conditions] == ["b", "i > 1", "i != 2", "(b if a else False)", "a"]
    assert conditions[0].column == 0
    assert all(x.column > 0 for x in conditions[1:])
    assert conditions[1].line == conditions[2].line
    assert conditions[1].column < conditions[2].column


def test_same_line_expression_markers_do_not_certify_comprehension_loop():
    from path_coverage import coverage_rows

    marks = [
        dict(source="nvarray/x.pxi", line=8, column=17, statement="x = [v for v in a if v]",
             evaluated=True),
        dict(source="nvarray/x.pxi", line=8, column=17, statement="x = [v for v in a if v]"),
    ]
    sites = [
        dict(id="expr", source="nvarray/x.pxi", line=8, column=17, kind="guard", family="x"),
        dict(id="loop", source="nvarray/x.pxi", line=8, column=0, kind="loop", family="x"),
    ]
    suite = dict(results={}, markers={}, subjects={})
    replays = [dict(status="passed", node="test", markers={"0": 11, "1": 8})]
    rows = list(coverage_rows(sites, marks, suite, replays))
    assert rows[0]["status"] == "both outcomes"
    assert rows[1]["status"] == "unmapped"


def test_multiline_statement_conditions_use_tokens():
    from path_expressions import statement_conditions

    source = '''\
if value and call(
    a[1:3], ")", # A comment with ( does not extend the expression.
):
    pass
elif not (
    other
):
    pass
if array[
    0
] > 0:
    pass
if value:
    pass
x = (
    true_value
    if condition
    else false_value
)
'''
    assert list(statement_conditions(source)) == [(1, 3), (5, 7), (9, 11)]


@pytest.mark.parametrize("node", [
    "tests/test_binary_input_paths.py::test_binary_input_layouts[owned-float-int-nvarray.add]",
    "tests/test_unary_input_paths.py::test_unary_input_layouts[owned-int-nvarray.add]",
])
def test_named_input_matrix_subject_binding(node):
    from path_coverage import public_issues
    subject = dict(api="nvarray.add", arguments={"left": "int"}, result="int", markers={}, work=[])
    rows = [dict(api="nvarray.add", argument="left")]
    tests = dict(results={node: "passed"}, subjects={node: [subject]})
    assert not public_issues(rows, tests, [node])[0]
    subject["api"] = "nvarray.ad"
    assert any("misbound" in error for error in public_issues(rows, tests, [node])[0])


def test_native_multiline_decision_preserves_source_positions():
    from path_trace import native_multiline_decision
    lines = ["if (value > lower &&\n", "    check(value, upper)) {\n", "    return true;\n"]
    changed = native_multiline_decision(lines, 0, 12)
    assert len(changed) == 2
    assert changed[0] == "if (nv_audit_decide(12, static_cast<bool>(value > lower &&\n"
    assert changed[1] == "    check(value, upper)))) {\n"
    assert native_multiline_decision(["if constexpr (\n", "    fast) {\n"], 0, 12) is None
    assert native_multiline_decision(["if (value && // comment\n", "    other) {\n"], 0, 12) is None
    assert native_multiline_decision(["if (value == \"text\" &&\n", "    other) {\n"], 0, 12) is None


def test_generated_template_and_range_loop_counters_survive_the_report(tmp_path, monkeypatch):
    import re
    import path_trace
    from path_coverage import coverage_rows

    monkeypatch.setattr(path_trace, "ROOT", tmp_path)
    source = "nvarray/_kernels/example.cpp"
    path = tmp_path / source
    path.parent.mkdir(parents=True)
    (tmp_path / "nvarray/_core.pyx").write_text("")
    path.write_text("if constexpr (op == 0) return a;\nfor (auto item : values) use(item);\n")
    path_trace.instrument_paths(tmp_path)
    points = json.loads((tmp_path / "path-sites.json").read_text())
    counters = re.findall(r"nv_audit_mark\((\d+)\)", path.read_text())
    assert len(counters) == 2
    assert [int(i) for i in counters] == [i for i, p in enumerate(points) if p["source"] == source]
    sites = [dict(id=kind, family="binary", source=source, line=i, column=0, kind=kind)
             for i, kind in enumerate(("guard", "loop"), 1)]
    tests = dict(subjects={}, results={"example": "passed"},
                 markers={"example": dict(zip(counters, [1, 17], strict=True))})
    rows = list(coverage_rows(sites, points, tests))
    assert [(r["status"], r["entered"]) for r in rows] == [("body entered", 1), ("body entered", 17)]
    for counter in counters:
        duplicate = points[int(counter)].copy()
        duplicate.pop("compiletime", None)
        with pytest.raises(ValueError, match="duplicate entered markers"):
            list(coverage_rows(sites, [*points, duplicate], tests))


def test_constexpr_markers_keep_compile_time_conditions():
    from path_trace import native_constexpr_body
    assert native_constexpr_body(["if constexpr (op == 0) return x + y;\n"], 0, 3) == ["if constexpr (op == 0) { nv_audit_mark(3); return x + y; }\n"]
    assert native_constexpr_body(["    else if constexpr (op == 1) {\n"], 0, 4) == ["    else if constexpr (op == 1) { nv_audit_mark(4);\n"]
    assert native_constexpr_body(["if constexpr (op == 1)\n", "    return x;\n"], 0, 5) == ["if constexpr (op == 1) { nv_audit_mark(5);\n", "    return x; }\n"]
    assert native_constexpr_body(["if constexpr (op == 1)\n", "    if (x) return x;\n"], 0, 5) is None


def test_comprehension_loop_positions():
    from path_expressions import comprehension_loops

    source = "x = [value for row in rows for value in row if value]\n"
    clauses = list(comprehension_loops(source))
    assert [c.text for c in clauses] == ["for row in rows", "for value in row"]
    assert [c.column for c in clauses] == [12, 28]
    assert [c.end for c in clauses] == [(1, 27), (1, 44)]
    assert not list(comprehension_loops("for i in range(n):\n    body()\n"))


def test_native_range_loop_body():
    from path_trace import native_constexpr_body
    assert native_constexpr_body(["for (auto lane : lanes) result += lane;\n"], 0, 7, range_loop=True) == ["for (auto lane : lanes) { nv_audit_mark(7); result += lane; }\n"]
    assert native_constexpr_body(["for (int i = 0; i < n; ++i) result += i;\n"], 0, 7, range_loop=True) is None


def test_native_multiline_conditional_compilation_and_cpu_literals():
    from path_trace import native_decision, native_multiline_decision
    assert native_decision('if (__builtin_cpu_supports("avx2")) return true;\n', 3)
    lines = ['if (supported\n', '#if ARM\n', '    && __builtin_cpu_supports("avx2")\n', '#endif\n', ') {\n']
    changed = native_multiline_decision(lines, 0, 5)
    assert changed[1:4] == lines[1:4]
    assert changed[0] == 'if (nv_audit_decide(5, static_cast<bool>(supported\n'
    assert changed[-1] == '))) {\n'


def test_source_proof_requires_exact_source_and_pass(tmp_path):
    from hashlib import sha256
    from path_site_proofs import PROOFS, source_proof
    from unittest.mock import patch
    source = tmp_path / "source.pxi"
    source.write_text("constexpr loop")
    site = dict(id="site-id", source="source.pxi")
    proof = (sha256(source.read_text().encode()).hexdigest(), "test_witness", "Compile-time loop.")
    with patch.dict(PROOFS, {site["id"]: proof}):
        assert source_proof(tmp_path, site, {"results": {"test_witness": "passed"}})
        assert not source_proof(tmp_path, site, {"results": {"test_witness": "skipped"}})
        source.write_text("changed")
        assert not source_proof(tmp_path, site, {"results": {"test_witness": "passed"}})


def test_strict_validation_requires_native_function_review(monkeypatch, tmp_path):
    import sys
    import path_coverage as audit
    from types import SimpleNamespace

    calls = []
    monkeypatch.setattr(audit, "manifest_checks", lambda *args, **kwargs: ([], []))
    monkeypatch.setattr(sys, "argv", ["path_coverage.py", "--manifest", str(tmp_path / "manifest.json")])
    def rejected(command, **options):
        calls.append(command)
        return SimpleNamespace(returncode=1)
    monkeypatch.setattr(audit.subprocess, "run", rejected)
    assert audit.main() == 1
    assert calls[0][-1] == "--check"
    monkeypatch.setattr(audit.subprocess, "run", lambda *args, **kwargs: SimpleNamespace(returncode=0))
    assert audit.main() == 0


def test_native_inline_guard_has_own_column_and_witness():
    from path_expressions import native_inline_guard_column
    from path_coverage import coverage_rows

    line = "for (; i < n; ++i) if (data[i] < value) value = data[i];"
    column = native_inline_guard_column(line)
    assert column == line.index("if") + 1
    sites = [
        dict(id="loop", family="math", source="file.cpp", line=1, column=0, kind="loop"),
        dict(id="guard", family="math", source="file.cpp", line=1, column=column, kind="guard"),
    ]
    points = [
        dict(source="file.cpp", line=1, statement=line, native=True),
        dict(source="file.cpp", line=1, column=column, kind="guard", statement="if (data[i] < value)", evaluated=True),
        dict(source="file.cpp", line=1, column=column, kind="guard", statement="if (data[i] < value)"),
    ]
    tests = dict(results={"fixture": "passed"}, markers={"fixture": {"0": 5, "1": 5, "2": 2}}, subjects={})
    rows = list(coverage_rows(sites, points, tests))
    assert rows[0]["status"] == "body entered" and rows[0]["entered"] == 5
    assert rows[1]["status"] == "both outcomes" and rows[1]["entered"] == 2


def test_range_fault_instrumentation_retains_original_guard_locations(tmp_path):
    import json
    from path_trace import ROOT, RANGE_SOURCE_LINES, instrument_paths, instrument_range

    package = tmp_path / "nvarray"
    (package / "_kernels").mkdir(parents=True)
    (package / "_core.pyx").write_text("")
    source = (ROOT / "nvarray/_creation.pxi").read_text()
    (package / "_creation.pxi").write_text(source)
    instrument_range(tmp_path)
    instrument_paths(tmp_path)
    markers = json.loads((tmp_path / "path-sites.json").read_text())
    for original in RANGE_SOURCE_LINES.values():
        line = source.splitlines().index(original.rstrip("\n")) + 1
        visits = [mark for mark in markers if mark["line"] == line]
        assert len(visits) == 2
        assert visits[0]["evaluated"] and not visits[1].get("evaluated")


def test_common_exclusions_prove_only_constant_false_paths(tmp_path):
    from path_site_proofs import common_exclusions

    path = tmp_path / "kernel.pxi"
    path.write_text('''if (not NVARRAY_COMMON_KERNELS and input_matches(a)):
    for i in range(n):
        if valid(i):
            pass
else:
    pass
if NVARRAY_COMMON_KERNELS or input_matches(a):
    if enabled:
        pass
if NVARRAY_COMMON_KERNELS and input_matches(a):
    if enabled:
        pass
if (not NVARRAY_COMMON_KERNELS or input_matches(a)):
    if enabled:
        pass
''')
    common = common_exclusions(tmp_path, [path.name], True)
    native = common_exclusions(tmp_path, [path.name], False)
    assert set(common) == {(path.name, n) for n in (1, 2, 3, 4)}
    assert set(native) == {(path.name, n) for n in (10, 11, 12)}
    assert all("NVARRAY_COMMON_KERNELS=1" in reason for reason, _ in common.values())
    assert common[path.name, 1][1]
    assert not common[path.name, 2][1]


def test_reorder_rejection_excludes_only_reviewed_body(monkeypatch, tmp_path):
    from path_inventory import ROOT
    from path_site_proofs import REORDER_GUARDS, reorder_exclusions

    paths = ("nvarray/_platform.pxi", *REORDER_GUARDS)
    for name in paths:
        dest = tmp_path / name
        dest.parent.mkdir(parents=True, exist_ok=True)
        dest.write_text((ROOT / name).read_text())
    lines = (tmp_path / paths[0]).read_text().splitlines()
    start = lines.index("    static bool nvarray_can_reorder_float_elements() noexcept {")
    fallback = next(i + 1 for i in range(start, start + 20) if lines[i].strip() == "#else")
    marker = dict(source=paths[0], line=fallback, directive="else", selected=True)
    excluded = reorder_exclusions(tmp_path, [marker])
    assert excluded and {source for source, _ in excluded} == set(REORDER_GUARDS)
    arithmetic = "nvarray/_arithmetic_kernels.pxi"
    assert (arithmetic, 1093) not in excluded
    assert (arithmetic, 1094) in excluded
    assert (arithmetic, 1158) not in excluded
    with (tmp_path / arithmetic).open("a") as stream:
        stream.write("\n# Changed divmod guard.\n")
    assert (arithmetic, 1094) not in reorder_exclusions(tmp_path, [marker])
    marker["selected"] = False
    assert not reorder_exclusions(tmp_path, [marker])
    marker["selected"] = True
    changed = tmp_path / paths[0]
    changed.write_text(changed.read_text() + "\n# New source requires another review.\n")
    assert not reorder_exclusions(tmp_path, [marker])


def test_divmod_iterator_requires_local_build_exclusion():
    import hashlib
    import re
    from path_coverage import broadcast_review

    records = []
    sources = ROOT / "nvarray"
    for source in [*sources.glob("*.pxi"), *sources.glob("*.pyx")]:
        text = source.read_text()
        for line, statement in enumerate(text.splitlines(), 1):
            if (re.search(r"\b_broadcast_rows_init\s*\(", statement)
                    and not statement.startswith("cdef void _broadcast_rows_init(")):
                records.append(dict(file=source.name, line=line, function="f", hits=0, tests=[],
                                    source_sha256=hashlib.sha256(text.encode()).hexdigest()))
    target = next(r for r in records if r["file"] == "_arithmetic_kernels.pxi" and r["line"] == 1094)
    marker = dict(source="nvarray/_platform.pxi", line=8951, directive="else", selected=False)

    def review():
        errors, rows = broadcast_review(ROOT, dict(sites=records), {"a": "passed"}, [], [], [marker])
        return errors, next(r for r in rows if r["file"] == target["file"] and r["line"] == 1094)

    errors, row = review()
    assert not errors and row["status"] == "open"
    marker["selected"] = True
    errors, row = review()
    assert not errors and row["status"] == "excluded by build" and "1093" in row["proof"]
    target.update(hits=1, tests=["a"])
    assert "observed excluded" in review()[0][0]


def test_build_flags_require_observed_definitions_and_consistent_values(tmp_path):
    from path_site_proofs import build_constants, constant_guards

    header = tmp_path / "flags.h"
    header.write_text('''#if defined(ARCH)
#define NVARRAY_FEATURE 1
#else
#define NVARRAY_FEATURE 0
#endif
#if defined(OTHER)
#define NVARRAY_OTHER 1
#endif
#define NVARRAY_UNKNOWN 0
''')
    source = tmp_path / "kernel.pxi"
    source.write_text('''if NVARRAY_FEATURE and matches(a):
    for i in range(n):
        pass
if not NVARRAY_FEATURE:
    pass
if NVARRAY_OTHER:
    pass
if NVARRAY_UNKNOWN:
    pass
''')
    markers = [
        dict(source=header.name, line=1, last=2, directive="if", selected=False),
        dict(source=header.name, line=3, last=4, directive="else", selected=True),
        dict(source=header.name, line=6, last=7, directive="if", selected=False),
    ]
    sources = [header.name, source.name]
    constants = build_constants(tmp_path, sources, markers, False)
    assert constants == {"NVARRAY_FEATURE": False, "NVARRAY_COMMON_KERNELS": False}
    excluded, true = constant_guards(tmp_path, sources, constants)
    assert set(excluded) == {(source.name, n) for n in (1, 2, 3)}
    assert set(true) == {(source.name, 4)}
    markers[0]["selected"] = True
    assert "NVARRAY_FEATURE" not in build_constants(tmp_path, sources, markers, False)
    markers[0]["selected"] = False
    header.write_text(header.read_text() + "#undef NVARRAY_FEATURE\n")
    assert "NVARRAY_FEATURE" not in build_constants(tmp_path, sources, markers, False)


def test_seed_supplemental_has_one_paired_size():
    from path_coverage import reviewed_link_issues

    witness = "tests/a.py::test_seed[a]"
    fields = ("functional_tests", "default_tests", "nondefault_tests",
              "edge_tests", "invalid_tests", "interaction_tests")
    row = dict(api="nvarray.random.seed", argument="seed", status="reviewed",
               **dict.fromkeys(fields, witness),
               benchmark="benchmarks/full_benchmark.py::benchmark_supplemental[random.seed]")
    tests = dict(results={witness: "passed"})
    samples = [dict(fullname="tests/test_full_benchmark.py::test_full_operation_benchmark",
                    params=dict(name="random.seed", size=3, backend=backend))
               for backend in ("numpy", "nvarray")]
    assert not reviewed_link_issues([row], tests, samples)
    assert reviewed_link_issues([row], tests, samples[:-1])


@pytest.mark.parametrize("arm_windows,chunks", [(False, 5), (True, 4)])
def test_predicate_chunk_identity(arm_windows, chunks):
    from path_coverage import predicate_route

    flags = dict(NVARRAY_PARALLEL_ELEMENTWISE=True, NVARRAY_MSVC_ARM64=arm_windows)
    for tail in (0, 17):
        visits = {"0": chunks + tail, "1": tail, "2": 32, "3": 1}
        assert predicate_route(visits, (0, 2, 4), flags, "isinf", 32768, False, 32) == "worker"
        for delta in (-1, 1):
            broken = dict(visits)
            broken["0"] += delta
            with pytest.raises(ValueError, match="worker count"):
                predicate_route(broken, (0, 2, 4), flags, "isinf", 32768, False, 32)
        with pytest.raises(ValueError, match="worker count"):
            predicate_route(visits, (0, 2, 4), flags, "isinf", 32767, False, 32)
        with pytest.raises(ValueError, match="worker count"):
            predicate_route(visits, (0, 2, 4), flags, "isinf", 32768, False, 31)
    assert predicate_route({"2": 1}, (0, 2, 4), flags, "isinf", 32767, False, 1) == "serial"


def test_predicate_prefix_must_precede_worker():
    from path_coverage import predicate_route

    flags = dict(NVARRAY_PARALLEL_ELEMENTWISE=True, NVARRAY_X64_VARIABLE_SHIFT=True, NVARRAY_X64_SSE2=True)
    prefix = {"4": 1, "5": 1}
    for name in ("isfinite", "isnan"):
        assert predicate_route(prefix, (0, 2, 4), flags, name, 32769, True, 1) == "avx2 prefix"
    for visits, op, reverse, caps in [
        (prefix, "isfinite", False, flags),
        (prefix, "isinf", True, flags),
        (prefix, "isnan", True, dict(flags, NVARRAY_X64_VARIABLE_SHIFT=False)),
        ({"5": 1}, "isnan", True, flags),
        ({"4": 1, "5": 1, "2": 1}, "isnan", True, flags),
    ]:
        with pytest.raises(ValueError, match="route mismatch"):
            predicate_route(visits, (0, 2, 4), caps, op, 32769, reverse, 1)


def test_dispatch_rejects_stale_incomplete_or_unrelated_witnesses(monkeypatch):
    from pathlib import Path
    import path_dispatch
    import path_site_proofs
    import path_workers
    from path_coverage import dispatch_issues, sha

    markers = [
        dict(source="nvarray/" + source + ".pxi", line=line, evaluated=evaluated)
        for source, line in (("_parallel_elementwise", 290), ("_predicates", 225), ("_predicates", 220))
        for evaluated in (True, False)
    ]
    monkeypatch.setattr(path_site_proofs, "build_constants", lambda *args: dict(NVARRAY_PARALLEL_ELEMENTWISE=True))
    monkeypatch.setattr(path_workers, "jobs", lambda: [("isinf", False)])
    case = ("predicate", "isinf", 32767, False)
    monkeypatch.setattr(path_dispatch, "cases", lambda: [case])
    key = path_dispatch.case_id(case)
    row = dict(status="passed", node=f"x::test_dispatch[{key}]", case=key, work=[0] * 34, markers={"2": 1})
    data = dict(script=sha(Path(path_dispatch.__file__)), binary="local", records=[row])
    worker = dict(status="passed", name="isinf", reverse=False, binary="local",
                  markers={"2": 1, "3": 1, "0": 5}, work=[0] * 34)
    jobs = dict(script=sha(Path(path_workers.__file__)), records=[worker] * 3)
    errors, routes, subjects = dispatch_issues(data, "local", markers, False, jobs)
    assert not errors and routes[1, False][0] == "worker" and len(subjects) == 4
    for bad in (dict(data, records=[]), dict(data, records=[row, row]), dict(data, script="stale"),
                dict(data, records=[dict(row, work=[0] * 33 + [1])]), dict(data, records=[dict(row, node="wrong")])):
        assert dispatch_issues(bad, "local", markers, False, jobs)[0]
    for bad in (None, dict(jobs, records=[worker]), dict(jobs, records=[dict(worker, binary="other")] * 3),
                dict(jobs, records=[dict(worker, markers={"2": 1})] * 3)):
        assert dispatch_issues(data, "local", markers, False, bad)[0]


def test_packed_job_rejects_partial_execution_and_exposes_serial_replay(monkeypatch):
    from pathlib import Path
    from path_coverage import packed_issues, sha
    import path_packed

    monkeypatch.setattr(path_packed, "OPERATIONS", ("add",))
    monkeypatch.setattr(path_packed, "cases", lambda: [("add", 32769)])
    markers = [
        dict(source=f"nvarray/{source}.pxi", line=line, evaluated=evaluated)
        for source, lines in (("_parallel_elementwise", [512, 520, 525]), ("_predicates", [568, 728]))
        for line in lines for evaluated in [True, False]
    ]
    flags = {"NVARRAY_PARALLEL_ELEMENTWISE": True}
    visits = {"0": 5, "2": 5, "4": 5, "8": 1, "9": 1}
    row = dict(binary="local", status="passed", operation="add", size=32769,
              work=[0] * 34, markers=visits)

    def validate(other):
        data = dict(script=sha(Path(path_packed.__file__)), records=[row, other])
        return packed_issues(data, "local", markers, flags)

    errors, routes, cases, replays = validate(row)
    assert not errors and not replays and len(cases) == 2 and set(routes) == {0}
    errors, _, _, replays = validate(dict(row, markers={k: v for k, v in visits.items() if k != "9"}))
    assert not errors and replays == ["packed.json.gz#1/add/32769"]
    for mutation in ({"4": 4}, {"1": 1}, {"6": 1}, {"8": 2}, {"9": 2}):
        assert validate(dict(row, markers=visits | mutation))[0]
    for mutation in (dict(binary="stale"), dict(operation="multiply"), dict(size=32768)):
        assert validate(row | mutation)[0]


def test_build_expressions_keep_columns_and_require_local_width_evidence(tmp_path):
    from path_site_proofs import constant_guards

    path = tmp_path / "test.pxi"
    path.write_text("""a = (x if NVARRAY_X64_SSE2 else y, x if other else y)
b = (
    x
    if not NVARRAY_X64_SSE2
    else y
)
if NVARRAY_IEEE_BINARY64 and sizeof(double) == sizeof(uint64_t):
    pass
if not NVARRAY_IEEE_BINARY64 or sizeof(double) != sizeof(uint64_t):
    pass
if NVARRAY_IEEE_BINARY64 and sizeof(float) == sizeof(uint64_t):
    pass
""")
    flags = dict(NVARRAY_X64_SSE2=False, NVARRAY_IEEE_BINARY64=True)
    false, true = constant_guards(tmp_path, [path.name], flags)
    assert set(false) == {(path.name, 1, 8)}
    assert set(true) == {(path.name, 4, 0)}
    false, true = constant_guards(tmp_path, [path.name], flags, "local case")
    assert (path.name, 9) in false and "local case" in true[path.name, 7]
    assert (path.name, 11) not in true


def test_unary_proof_expires_on_new_caller(tmp_path):
    from path_site_proofs import UNARY_CALLERS, return_guards

    for name in UNARY_CALLERS:
        (tmp_path / name).parent.mkdir(exist_ok=True)
        (tmp_path / name).write_text((ROOT / name).read_text())
    source = "nvarray/_unary_math.pxi"
    assert return_guards(tmp_path, set(UNARY_CALLERS))[source, 1247][0]
    other = "nvarray/_other.pxi"
    (tmp_path / other).write_text("return _math_unary(a, 8)\n")
    assert not return_guards(tmp_path, set(UNARY_CALLERS) | {other})



def test_subject_registration_follows_recorder_import(tmp_path):
    from path_coverage import subject_prefixes

    folder = tmp_path / "tests"
    folder.mkdir()
    (folder / "test_new.py").write_text("from tests.test_public_paths import observe as track\n")
    (folder / "test_helper.py").write_text("from tests.test_public_paths import ENTRIES\n# observe\n")
    assert subject_prefixes(tmp_path) == ("tests/test_new.py::",)


@pytest.mark.parametrize("node,api", [
    ("tests/test_array_descriptor_inputs.py::test_method_inputs[owned-int-astype]", "nvarray.nvarray.astype"),
    ("tests/test_array_descriptor_inputs.py::test_module_reshape_inputs[float-nvarray.reshape]", "nvarray.reshape"),
    ("tests/test_operator_input_paths.py::test_binary_operator_inputs[owned-int-int-nvarray.nvarray.__add__]",
     "nvarray.nvarray.__add__"),
    ("tests/test_take_input_paths.py::test_take_inputs[wrap-owned-int-nvarray.indexing.take]", "nvarray.indexing.take"),
])
def test_public_observations_match_a_single_required_api(node, api):
    subject = dict(api=api, arguments=dict(value=2), result=2, markers={}, work=[])
    tests = dict(results={node: "passed"}, subjects={node: [subject, subject]})
    rows = [dict(api=api, argument="value")]
    errors, witnesses = public_issues(rows, tests, [node])
    assert not errors and witnesses[api, "value"] == [node]
    assert public_issues(rows, tests, [])[0]
    tests["subjects"][node].append(dict(subject, api="nvarray.add"))
    assert any("misbound" in error for error in public_issues(rows, tests, [node])[0])
    tests["subjects"][node] = []
    assert any("missing subject" in error for error in public_issues(rows, tests, [node])[0])


def test_fallback_evidence_requires_every_case_and_limits_scalar_work(monkeypatch):
    import path_fallbacks
    from path_coverage import fallback_issues, sha

    cases = [("binary", "divide", "int", "scalar", 4097), ("interpolate", 65, "jagged", "finite")]
    monkeypatch.setattr(path_fallbacks, "cases", lambda: cases)
    data = dict(binary="here", script=sha(ROOT / "AI Files/tools/path_fallbacks.py"), records=[])
    for case in cases:
        key = path_fallbacks.case_id(case)
        data["records"].append(dict(case=key, node=f"path_fallbacks.py::test_fallback[{key}]",
                                    status="passed", work=[0] * 33 + [int(case[0] == "binary")],
                                    markers={"1": 1}))
    errors, witnesses = fallback_issues(data, "here", [{}, {}])
    assert not errors and len(witnesses) == 2
    a, b = data["records"]
    for bad in (dict(data, records=[a]), dict(data, records=[a, a, b]), dict(data, binary="there"),
                dict(data, script="stale"), dict(data, records=[a, dict(b, node=a["node"])]),
                dict(data, records=[a, dict(b, status="skipped")]), dict(data, records=[dict(a, markers={}), b]),
                dict(data, records=[dict(a, work=[0] * 33 + [4097]), b]),
                dict(data, records=[a, dict(b, work=a["work"])]),
                dict(data, records=[dict(a, work=[0] * 32 + [1, 0]), b])):
        assert fallback_issues(bad, "here", [{}, {}])[0]


def test_small_matrix_witnesses_require_both_flag_guards_and_dimension_limits(monkeypatch):
    import path_fallbacks
    from path_coverage import fallback_issues, sha

    statements = ["if _strided_output_safe(a, output, size) and _strided_output_safe(",
                  "if float_errors:", "if float_errors:"]
    points = [dict(source="nvarray/_binary_dispatch.pxi", statement=s, evaluated=e)
              for s in statements for e in (True, False)]
    points.append(dict(source="nvarray/_binary_dispatch.pxi", statement="return output"))
    cases = [("small_matrix", "add", 16, 4, "fi", True, 1),
             ("small_matrix", "less", 16, 4, "fi", True, 2),
             ("small_matrix", "add", 17, 4, "fi", True, 1),
             ("small_matrix", "add", 16, 5, "fi", True, 1)]
    monkeypatch.setattr(path_fallbacks, "cases", lambda: cases)
    data = dict(binary="here", script=sha(ROOT / "AI Files/tools/path_fallbacks.py"), records=[])
    for case, hits in zip(cases, ("0123456", "01246", "6", "6"), strict=True):
        key = path_fallbacks.case_id(case)
        data["records"].append(dict(case=key, node=f"path_fallbacks.py::test_fallback[{key}]",
                                    status="passed", work=[0] * 34, markers=dict.fromkeys(hits, 1)))
    assert not fallback_issues(data, "here", points)[0]
    for index, hits in [(0, "6"), (0, "012346"), (0, "012456"), (1, "0123456"), (2, "06"), (3, "06")]:
        changed = data["records"].copy()
        changed[index] = dict(changed[index], markers=dict.fromkeys(hits, 1))
        assert "guard outcomes" in fallback_issues(dict(data, records=changed), "here", points)[0][0]
    assert fallback_issues(data, "here", points + points)[0]


@pytest.mark.parametrize("changed", ["_division.pxi", "_indexing_kernels.pxi", "_operator_kernels.pxi"])
def test_division_early_return_proofs_expire_with_dependencies(tmp_path, changed):
    from path_site_proofs import DIVIDE_SOURCES, return_guards

    (tmp_path / "nvarray").mkdir()
    for name in DIVIDE_SOURCES:
        (tmp_path / name).write_bytes((ROOT / name).read_bytes())
    source = "nvarray/_division.pxi"
    decisions = return_guards(tmp_path, set(DIVIDE_SOURCES))
    assert decisions[source, 382][0] is True
    assert decisions[source, 390][0] is False
    assert decisions[source, 556][0] is None
    (tmp_path / "nvarray" / changed).write_text("# changed")
    assert not return_guards(tmp_path, set(DIVIDE_SOURCES))


def test_inline_expression_requires_exact_local_specialization_and_current_headers():
    from path_site_proofs import INLINE_HEADERS, inline_callers

    build = "amd64-windows"
    parent = "union __m128i __cdecl nvarray_arm64_libm::outside_unary<3>(struct __m128d)"
    rows = [dict(function=parent, calls="21")]
    result = inline_callers(build, INLINE_HEADERS, rows)
    assert set(result) == {"nvarray_x64_libm_simd::" + name for name in ("vreinterpretq_s64_f64", "vbslq_u64")}
    assert not inline_callers("amd64-windows-common", INLINE_HEADERS, rows)
    assert not inline_callers(build, {}, rows)
    assert not inline_callers(build, INLINE_HEADERS, rows * 2)
    assert not inline_callers(build, INLINE_HEADERS, [dict(function=parent, calls="0")])
    wrong = parent.replace("<3>", "<4>")
    assert not inline_callers(build, INLINE_HEADERS, [dict(function=wrong, calls="21")])


def test_broadcast_iterator_requires_a_registered_passing_call(tmp_path):
    from path_coverage import broadcast_review, sha

    source = tmp_path / "nvarray/_example.pxi"
    source.parent.mkdir()
    source.write_text("def f(a):\n    _broadcast_rows_init(a)\n")
    record = dict(file=source.name, line=2, function="f", source_sha256=sha(source), hits=1, tests=["a"])

    def check(*records, outcome="passed"):
        return broadcast_review(tmp_path, dict(sites=records), {"a": outcome}, [], [])

    errors, review = check(record)
    assert not errors and review[0]["status"] == "executed" and review[0]["witness"] == "a"
    assert check(record, outcome="skipped")[1][0]["status"] == "open"
    assert check(dict(record, hits=0, tests=[]))[1][0]["status"] == "open"
    assert check()[0] and check(record, record)[0]
    for bad in (dict(tests=["b"]), dict(hits=0), dict(hits=-1), dict(tests=[]),
                dict(tests=["a", "a"], hits=2), dict(line=3), dict(source_sha256="other")):
        assert check(dict(record, **bad))[0]


def test_broadcast_source_proof_needs_local_width_and_exact_callers(tmp_path):
    from path_site_proofs import return_guards

    binary, platform = "nvarray/_binary_math.pxi", "nvarray/_platform.pxi"
    (tmp_path / "nvarray").mkdir()
    for source in (binary, platform):
        (tmp_path / source).write_bytes((ROOT / source).read_bytes())
    sources = {binary, platform}
    assert (binary, 1838) not in return_guards(tmp_path, sources)
    decisions = return_guards(tmp_path, sources, "test case in this build")
    assert decisions[binary, 1838][0] and decisions[binary, 6165][0]
    for line in (1843, 6196, 6197):
        assert decisions[binary, line][0] is None
    extra = "nvarray/_new.pxi"
    (tmp_path / extra).write_text("return _math_binary(a, b, 6)\n")
    assert (binary, 1838) not in return_guards(tmp_path, sources | {extra}, "local")
    (tmp_path / platform).write_text("# new storage kind\n")
    assert (binary, 6165) not in return_guards(tmp_path, sources, "local")


def test_iterator_contradiction_fails_even_with_a_passing_test(tmp_path):
    from path_coverage import broadcast_review, sha

    folder = tmp_path / "nvarray"
    folder.mkdir()
    source = folder / "_binary_math.pxi"
    source.write_text("\n" * 1842 + "    _broadcast_rows_init(a)\n")
    record = dict(file=source.name, line=1843, function="_math_binary", source_sha256=sha(source),
                  hits=0, tests=[])
    sites = [dict(id="guard", kind="guard", line=1838, column=0, source="nvarray/_binary_math.pxi")]
    details = [dict(id="guard", status="source proven", proof="earlier return")]
    audit = dict(sites=[record])
    errors, rows = broadcast_review(tmp_path, audit, {"a": "passed"}, sites, details)
    assert not errors and rows[0]["status"] == "source proven"
    record.update(hits=1, tests=["a"])
    assert broadcast_review(tmp_path, audit, {"a": "passed"}, sites, details)[0]


@pytest.mark.parametrize("source,line", [
    ("nvarray/_predicates.pxi", 423),
    ("nvarray/_arithmetic_kernels.pxi", 760),
    ("nvarray/_binary_math.pxi", 2189),
])
def test_binary64_alternate_paths_require_matching_build_and_source(tmp_path, source, line):
    from path_site_proofs import return_guards

    sources = {source, "nvarray/_binary_math.pxi", "nvarray/_platform.pxi"}
    (tmp_path / "nvarray").mkdir()
    for name in sources:
        (tmp_path / name).write_bytes((ROOT / name).read_bytes())
    assert (source, line) not in return_guards(tmp_path, sources)
    value, reason = return_guards(tmp_path, sources, "local size check")[source, line]
    assert value is None and "local size check" in reason
    (tmp_path / source).write_text("# changed alternative\n")
    assert (source, line) not in return_guards(tmp_path, sources, "local size check")


@pytest.mark.parametrize("change", ["wrapper", "helper", "new-caller", "new-special"])
def test_binary_output_proofs_require_all_callers(tmp_path, change):
    from path_site_proofs import BINARY_CALLERS, binary_guards

    folder = tmp_path / "nvarray"
    folder.mkdir()
    for source in BINARY_CALLERS:
        (tmp_path / source).write_bytes((ROOT / source).read_bytes())
    callers = set(BINARY_CALLERS)
    decisions = binary_guards(tmp_path, callers, "local width")
    assert decisions["nvarray/_binary_dispatch.pxi", 2675][0] is False
    assert decisions["nvarray/_binary_dispatch.pxi", 2776][0] is None
    assert decisions["nvarray/_operator_kernels.pxi", 1450][0] is None
    assert decisions["nvarray/_division.pxi", 192][0] is False
    assert decisions["nvarray/_binary_math.pxi", 2455][0] is True
    assert decisions["nvarray/_binary_math.pxi", 2525][0] is None
    assert ("nvarray/_division.pxi", 192) not in binary_guards(tmp_path, callers, "")
    if change == "new-special":
        (folder / "_extra.pxi").write_text("return _binary_special(x, y, 3)\n")
    elif change == "new-caller":
        # A new file can call the function without having a single guard.
        (folder / "_extra.pxi").write_text("return _binary(2, y, 0, out)\n")
    else:
        name = "_binary_math.pxi" if change == "wrapper" else "_division.pxi"
        (folder / name).write_text("# edited\n")
    assert not binary_guards(tmp_path, callers, "local width")


@pytest.mark.parametrize("native,arm", [(False, False), (True, True), (True, False)])
@pytest.mark.parametrize("case", [
    ("integer_ratio", 512, "repeated", True),
    ("integer_ratio", 4097, "interior", True),
    ("integer_ratio", 511, "zero", False),
    ("divide_holes", "holes"),
    ("divide_holes", "partial"),
    ("column_transfer", "where", "float", 129, 9, 1),
    ("column_transfer", "where", "bool", 31, 5, 0),
    ("column_transfer", "stack", "int", 32, 5, 0),
    ("column_transfer", "stack", "float", 33, 3, 2),
    ("column_transfer", "matrix", "float", 33, 3, 1),
    ("column_transfer", "matrix", "int", 33, 3, 0),
    ("column_transfer", "stack", "bool", 129, 9, 0),
    ("column_transfer", "ordered", "float", 33, 3, 0),
    ("column_transfer", "ordered", "bool", 129, 9, 3),
    ("column_transfer", "ordered-reverse", "int", 31, 5, 1),
])
def test_transfer_work_rejects_unobserved_and_surplus_work(case, native, arm):
    from path_coverage import transfer_counts, transfer_witness

    assembly = "nvarray/_kernels/assembly.cpp"
    division = "nvarray/_division.pxi"
    selected = {(division, 865): native, (assembly, 421): native, (assembly, 454): arm,
                (assembly, 15): arm}
    expected = transfer_counts(case, selected)
    if case[0] == "integer_ratio":
        assert expected[division, 910] == (native and case[2] == "repeated")
        assert sum(expected[division, i] for i in (894, 900, 903, 906)) == (
            65 if native and case[2] == "repeated" else case[1])
    elif case[0] == "divide_holes":
        assert expected[division, 791] == (17 if case[1] == "holes" else 0)
    elif case[1] == "where":
        assert expected[assembly, 493] == (54 if case[3] == 129 else 0)
    elif case[1] in ("ordered", "ordered-reverse"):
        layout = "nvarray/_assembly.pxi"
        assert expected[layout, 1616] == 4
        assert expected[layout, 1651] == (2 if case[-1] == 0 else 0)
        assert expected[layout, 1662] == int(case[-1] == 3)
        assert expected[layout, 1664] == (2 if case[1] == "ordered-reverse" else 0)
    elif case[1] == "matrix" and case[-1] == 0:
        assert expected[assembly, 16] == (32 if arm else 0)
        assert expected[assembly, 39] == (2 if arm else 66)
    elif case[2] == "bool":
        assert expected[assembly, 337] == (36 if native else 0)
        assert expected[assembly, 462] == (54 if native else 27)
    elif case[2] == "float":
        assert expected[assembly, 366] == (17 if native else 0)
    else:
        assert expected[assembly, 462] == (0 if arm else 30)
    indices = {k: str(i) for i, k in enumerate(expected)}
    visits = {indices[k]: n for k, n in expected.items() if n}
    assert transfer_witness(case, visits, indices, selected)
    for site, index in indices.items():
        fewer = indices.copy()
        del fewer[site]
        assert not transfer_witness(case, visits, fewer, selected)
        assert not transfer_witness(case, {**visits, index: expected[site] + 1}, indices, selected)


@pytest.mark.parametrize("owner", ["_set_stack_order", "_copy_stack_ordered"])
@pytest.mark.parametrize("helper", ["PyLong_FromSsize_t", "__Pyx_PyNumber_Absolute", "__Pyx_CallUnboundCMethod1"])
def test_stack_stride_boxing_is_detected_even_for_short_loops(owner, helper):
    from path_loop_review import stack_order_issues

    row = dict(source="nvarray/_assembly.pxi", owner=owner, line=1600, calls="__Pyx_GetItemInt")
    assert not list(stack_order_issues([row]))
    if owner == "_set_stack_order":
        assert not list(stack_order_issues([dict(row, calls="PyObject_Length")]))
    broken = dict(row, calls=row["calls"] + " " + helper)
    assert any(helper in issue for issue in stack_order_issues([broken]))
    assert not list(stack_order_issues([dict(broken, owner="unrelated")]))


def test_storage_rejects_missing_wrong_or_misattributed_branch_evidence(monkeypatch):
    import path_storage
    from path_coverage import sha, storage_issues

    cases = [("export", "integer", "c", "simple", False),
             ("export", "real", "negative", "f", False),
             ("export", "truth", "f", "writable", True),
             ("export", "truth", "f", "read", True),
             ("axes", "last", "get")]
    monkeypatch.setattr(path_storage, "cases", lambda: cases)
    points = [dict(source="nvarray/_array.pxi", line=n, evaluated=flag)
              for n in (552, 566, 580, 612, 613, 622, 626) for flag in (True, False)]
    hits = [(0, 2, 3, 4, 6, 8, 10, 12), (0, 2, 3, 4, 5), (0, 1),
            (0, 2, 6, 7, 8, 9, 10, 11, 12, 13), (0,)]
    data = dict(binary="here", script=sha(ROOT / "AI Files/tools/path_storage.py"), records=[])
    rows = data["records"]
    for case, observation in zip(cases, hits, strict=True):
        key = path_storage.case_id(case)
        rows.append(dict(case=key, node=f"path_storage.py::test_storage[{key}]",
                         status="passed", work=[0] * 32 + [int(case[0] == "axes"), 0],
                         markers={str(i): 1 for i in observation}))
    issues, good = storage_issues(data, "here", points)
    assert not issues and len(good) == len(cases)
    for bad in (dict(data, binary="old"), dict(data, script="old"), dict(data, records=rows[1:]),
                dict(data, records=rows + rows[:1])):
        assert storage_issues(bad, "here", points)[0]
    for change in (dict(status="skipped"), dict(node=rows[1]["node"]), dict(markers=rows[1]["markers"]),
                   dict(markers={**rows[0]["markers"], "7": 1}), dict(work=rows[-1]["work"])):
        bad = dict(data, records=[dict(rows[0], **change), *rows[1:]])
        errors, observed = storage_issues(bad, "here", points)
        assert errors and not observed
    assert storage_issues(data, "here", points[1:])[0]
