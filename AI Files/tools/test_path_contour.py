"""Mutation checks for the December contour evidence."""

import gzip
import json
import pytest

import path_coverage as pc
from path_bucket_check import check as check_buckets
from path_contour_check import Trace, check_chart, check_edges, fingerprint
from path_contour_review import load_tests
from combined_review import BASE, SOURCE
from path_site_proofs import build_constants


@pytest.fixture(scope="module")
def native():
    folder = BASE / "fluffy-native"
    points = pc.document(folder / "path-sites.json.gz")
    binary = pc.document(BASE / "manifest.json")["profiles"][folder.name]["diagnostic"]
    return folder, points, binary


def mutate_visit(row, points, source, line):
    key = next(
        k
        for k in row["markers"]
        if points[int(k)]["source"].endswith(source)
        and points[int(k)]["line"] == line
        and not points[int(k)].get("evaluated")
    )
    row["markers"][key] += 1


def test_contour_sources_and_selection(native):
    assert fingerprint(pc.source_hashes(pc.ROOT)) == SOURCE
    _, points, _ = native
    # MSVC ARM64 and GCC AArch64 select different copy loops.
    with pytest.raises(ValueError, match="NaN copy"):
        Trace(points, "fred", "native")
    with pytest.raises(ValueError, match="instrumentation"):
        Trace(points[1:], "fluffy", "native")


@pytest.mark.parametrize(
    "line,case",
    [
        (168, "indirect-1-True-False"),
        (197, "indirect-4-False-None"),
        (6601, "maximum-17-signal"),
        (6602, "maximum-17-quiet"),
        (6613, "minimum-17-normal"),
    ],
)
def test_indirect_and_copy_visits(native, line, case):
    folder, points, binary = native
    data = pc.document(folder / "edges.json.gz")
    trace = Trace(points, "fluffy", "native")
    assert check_edges(data, binary, trace) == 131
    row = next(r for r in data["records"] if r["case"] == case)
    mutate_visit(
        row, points, "_conversion.pxi" if line < 200 else "_platform.pxi", line
    )
    with pytest.raises(ValueError, match=str(line)):
        check_edges(data, binary, trace)


def test_release_rejects_changed_build_flag_or_case(native):
    folder, _, _ = native
    release = pc.document(BASE / "manifest.json")["profiles"][folder.name]["release"]
    data = pc.document(folder / "release-edges.json.gz")
    trace = Trace(None, "fluffy", "release")
    assert check_edges(data, release, trace) == 131
    with pytest.raises(ValueError, match="binary"):
        check_edges(data, "wrong", trace)
    data["records"][-1]["invalid"] = 0
    with pytest.raises(ValueError, match="invalid flag"):
        check_edges(data, release, trace)
    data["records"].pop()
    with pytest.raises(ValueError, match="expected"):
        check_edges(data, release, trace)


def test_chart_requires_allocation_and_distinct_nodes(native):
    folder, points, _ = native
    rows = pc.document(folder / "chart.json.gz")["records"]
    trace = Trace(points, "fluffy", "native")
    assert check_chart(rows, trace) == 63
    with pytest.raises(ValueError, match="duplicate"):
        check_chart([*rows, rows[-1]], trace)
    call = next(r for r in rows if "Contour: add tuple in-place" in r["node"])
    call["work"][30] += 1
    with pytest.raises(ValueError, match="work"):
        check_chart(rows, trace)


@pytest.mark.parametrize("change", ["values", "sticky", "work", "inversions"])
def test_bucket_oracle(native, change):
    folder, points, binary = native
    data = pc.document(folder / "buckets.json.gz")
    assert check_buckets(data, binary, "fluffy", "native", points) == 64
    row = next(
        r
        for r in data["rows"]
        if r["n"] == 128 and r["fn"] == "argsort" and r["sticky"]
    )
    if change == "values":
        row["values"] = "wrong"
    elif change == "sticky":
        row["after"] = 0
    elif change == "work":
        row["work"][31] -= 8
    else:
        mutate_visit(row, points, "sorting.cpp", 589)
    with pytest.raises(AssertionError):
        check_buckets(data, binary, "fluffy", "native", points)


def test_sleeping_team_is_never_a_parallel_witness(native):
    folder, points, binary = native
    data = pc.document(folder / "packed-4.json.gz")
    flags = build_constants(pc.ROOT, {p["source"] for p in points}, points, False)
    assert pc.packed_issues(data, binary, points, flags)[0]
    sleeping = []
    errors, _, subjects, replays = pc.packed_issues(
        data, binary, points, flags, sleeping=sleeping
    )
    assert not errors and not replays and len(subjects) == 40
    assert sleeping == [15, 26, 28, 39]
    assert not any(f"#{i}/" in s["node"] for s in subjects for i in sleeping)
    mutate_visit(data["records"][15], points, "_parallel_elementwise.pxi", 621)
    assert pc.packed_issues(data, binary, points, flags, sleeping=[])[0]


def test_streaming_retains_subjects_and_rejects_truncation(tmp_path):
    subjects = {
        "tests/a": [dict(result="a" * 1100000, markers={"1": 2})],
        "tests/b": [],
        "tests/c": [dict(error=None)],
    }
    data = dict(results={"tests/a": "passed"}, markers={}, subjects=subjects)
    path = tmp_path / "suite.json.gz"
    raw = json.dumps(data).encode()
    path.write_bytes(gzip.compress(raw))
    actual = load_tests(path)
    assert actual["results"] == data["results"]
    for _ in range(2):
        assert dict(actual["subjects"].items()) == subjects
    for broken in (raw[:-1], raw + b"{}"):
        path.write_bytes(gzip.compress(broken))
        with pytest.raises(ValueError):
            dict(load_tests(path)["subjects"].items())


def test_zero_buffer_order_and_limit(native):
    from path_zero_buffer import check

    folder, points, binary = native
    trace = Trace(points, "fluffy", "native")
    data = pc.document(folder / "zero.json.gz")
    assert check(data, binary, trace) == 6
    row = data["records"][1]
    assert row["overflow"]
    row["overflow"] = False
    with pytest.raises(ValueError, match="outcome"):
        check(data, binary, trace)
    row["overflow"] = True
    mutate_visit(row, points, "_conversion.pxi", 202)
    with pytest.raises(ValueError, match="202"):
        check(data, binary, trace)


def test_zero_length_proof_is_bound_to_both_definitions(tmp_path):
    from path_site_proofs import return_guards

    files = ("nvarray/_indexing_kernels.pxi", "nvarray/_operator_kernels.pxi")
    (tmp_path / "nvarray").mkdir()
    key = (files[1], 26)
    for changed in files:
        for name in files:
            (tmp_path / name).write_bytes((pc.ROOT / name).read_bytes())
        assert return_guards(tmp_path, files)[key][0] is False
        with (tmp_path / changed).open("a") as f:
            f.write("# changed implementation\n")
        assert key not in return_guards(tmp_path, files)


@pytest.mark.parametrize("startup", [False, True])
def test_rounding_requires_completed_workers_and_correct_results(
    native, tmp_path, startup
):
    from path_rounding_check import rounding_calls

    folder, points, binary = native
    copy = tmp_path / folder.name
    copy.mkdir()
    name = "startup.json.gz" if startup else "rounding-series-1.json.gz"
    data = pc.document(folder / name)

    def run():
        (copy / name).write_bytes(gzip.compress(json.dumps(data).encode()))
        return rounding_calls(copy, binary, points, contour=True, startup=startup, series=name)

    errors, calls = run()
    assert not errors and len(calls) == (34 if startup else 1)
    i = int(calls[0]["node"].split("#")[-1].split("/")[0])
    row = data["records"][i]
    mutate_visit(row, points, "_parallel_elementwise.pxi", 558 if startup else 559)
    assert run()[0]
    data = pc.document(folder / name)
    data["records"][0]["bytes"] = "wrong"
    assert run()[0]
