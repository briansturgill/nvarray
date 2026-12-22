"""Exercise workload checks without importing SciPy into the project environment."""

import csv
from copy import deepcopy

import pytest

from path_scipy_filter import cases, SEED
from path_workloads import filter_issues, timing_issues


def test_filter_case_accounting():
    rows = []
    for axes, size, origin, mode, footprint, method, reuse in cases():
        r = dict(
            axes=axes,
            size=size,
            origin=origin,
            mode=mode,
            footprint=footprint,
            method=method,
            reuse=reuse,
            points=1716,
        )
        if method == "vectorized" and not footprint and len(size) > 1:
            r.update(
                status="rank limit", reason="arrays must have one to four dimensions"
            )
        else:
            r.update(
                status="matched", max_error=0, numpy_ns=[50] * 6, nvarray_ns=[42] * 6
            )
        rows.append(r)
    data = dict(
        seed=SEED, binary="build", script="script", numpy="2", scipy="1", records=rows
    )
    assert len(rows) == 270 and sum(r["status"] == "matched" for r in rows) == 210
    assert not filter_issues(data, "build", "script")
    assert filter_issues(data, "other", "script")
    first = deepcopy(rows[0])
    rows[0]["nvarray_ns"].pop()
    assert filter_issues(data, "build", "script")
    rows[0] = first
    rows.pop()
    assert filter_issues(data, "build", "script")


@pytest.mark.parametrize(
    "attribute,name", [("mean", "mean"), ("norm", "linalg.norm"), ("det", "linalg.det")]
)
def test_witness_missing_from_small_timing_group(tmp_path, attribute, name):
    def write(name, rows):
        with (tmp_path / name).open("w", newline="") as f:
            output = csv.DictWriter(f, fieldnames=list(rows[0]))
            output.writeheader()
            output.writerows(rows)

    records = [
        dict(
            stratum=0,
            operation=name,
            calls_in_stratum=2,
            sample=i,
            iterations=10,
            status="matched",
            numpy_ns=200,
            nvarray_ns=100,
            ratio=2,
        )
        for i in range(2)
    ]
    write("timings.csv", records)
    write(
        "timed-results-operations.csv",
        [dict(operation=attribute, calls=2, status="matched")],
    )
    labels = [name, "TOTAL"]
    if name != "mean":
        labels.append("TOTAL excluding mean")
    summary = [
        dict(
            operation=label,
            calls_represented=2,
            strata=1,
            samples=2,
            numpy_seconds=4e-7,
            nvarray_seconds=2e-7,
            numpy_over_nvarray=2,
        )
        for label in labels
    ]
    write("timing-operations.csv", summary)
    assert not timing_issues(tmp_path)
    for r in summary:
        r["samples"] = 1
    write("timing-operations.csv", summary)
    write("timings.csv", records[:1])
    assert "invalid SciPy stratum 0" in timing_issues(tmp_path)


def test_scipy_replacement_reached_and_timed():
    from path_scipy_calls import NAMES, SEED, SIZES
    from path_workloads import call_issues

    records = [
        dict(
            name=name,
            n=n,
            operation=op,
            calls=count,
            iterations=100,
            max_error=0,
            numpy_ns=[40.0] * 10,
            nvarray_ns=[20.0] * 10,
        )
        for name, (op, count) in NAMES.items()
        for n in SIZES
    ]
    data = dict(
        seed=SEED,
        binary="build",
        script="script",
        numpy="2",
        scipy="1",
        records=records,
    )
    assert len(records) == 12
    assert not call_issues(data, "build", "script")
    records[0]["calls"] -= 1
    assert call_issues(data, "build", "script")
    records[0]["calls"] += 1
    records[0]["nvarray_ns"][0] = float("nan")
    assert call_issues(data, "build", "script")
