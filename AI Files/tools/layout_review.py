"""Verify assignment, byte serialization, repeated masks and zero strides."""

import argparse
from collections import Counter
from pathlib import Path
import layout_calls as driver
from single_review import BASE as PRIOR
import path_coverage as pc
from path_contour_check import require, fingerprint
import probe_review

BASE = PRIOR.parent / "layout-1224"
PINS = {
    "combined": (
        "0467ad50cd5b969d5cbd88a1ecc976fda19284b598e36231ba2eb5b553f68962",
        "89f81f23cc78f69cf69f236ae13f5db8f4330ddb17a2558dc78da57161e4900b",
    ),
    "contour": (
        "20241d2ab03b27bc684e5bb2bb7fdde267902d3bf9334e54d9dbbed87a0dbb70",
        "f0f870063a45160d0885f2e8dbf4dda2faee17e836f6db23528fdaca5097a3d0",
    ),
}
LINES = {
    "nvarray/_array.pxi": (781, 782, 790, 1335, 2315, 2334, 2335, 2536, 2537),
    "nvarray/_binary_math.pxi": (814,),
}


def expected(case, host, mode):
    if case[0] == "zero":
        _, shape, op = case
        return {2536: len(shape) - 1} if op in ("negative", "isfinite", "sqrt") else {}
    if case[0] == "mask":
        _, width, sign, extra, swap = case
        return {814: 1} if (width != 3 or swap) and extra > 0 else {}
    if case[0] == "assign":
        _, rows, cols, stride, target, layout = case
        return {1335: rows * cols, **({781: rows * cols} if target == "bool" else {})}
    _, rows, cols, dtype, order, rev = case
    if order != "F" or dtype == "bool":
        return {}
    if rev:
        return {2334: cols, 2335: rows * cols}
    if rows == 1 or cols == 3:
        return {}
    return {2315: 1}


def check(payload, binary, host, mode, current, indices):
    require(
        payload["binary"] == binary
        and payload["driver"] == pc.sha(Path(driver.__file__)),
        "wrong probe",
    )
    items = payload["records"]
    require(
        fingerprint([dict(case=r["case"], result=r["result"]) for r in items])
        == "12542e01955194b7c7ac1127170f9efba5e584c77e5322a9c7228a8d83535d37",
        "changed observations",
    )
    selected = {
        k: v["line"]
        for k, v in (indices or {}).items()
        if not v.get("evaluated") and v["line"] in LINES.get(v["source"], ())
    }
    if indices:
        require(
            len(selected)
            == len(set(selected.values()))
            == sum(map(len, LINES.values())),
            "uncertain work markers",
        )
    checks = Counter()
    calls = []
    for row, case in zip(items, driver.cases(), strict=True):
        require(
            row["case"] == list(case)
            and row["result"] == driver.fixture(driver.np, case)(),
            ("changed result", case),
        )
        checks["calls"] += 1
        if mode == "release":
            require(set(row) == {"case", "result"}, "unexpected diagnostics")
            continue
        counts = probe_review.visits(row, indices)
        actual = {selected[k]: n for k, n in counts.items() if k in selected}
        prediction = expected(case, host, mode)
        require(actual == prediction, (host, mode, case, actual, prediction))
        checks["assigned_elements"] += actual.get(1335, 0)
        checks["precision_refusals"] += actual.get(814, 0)
        checks["collapsed_zero_strides"] += actual.get(2536, 0)
        checks["fortran_block_calls"] += actual.get(2315, 0)
        checks["fortran_fallback_elements"] += actual.get(2335, 0)
        calls.append(
            dict(
                node="layout/" + "/".join(map(str, case)),
                status="passed",
                markers=counts,
            )
        )
    require(checks["calls"] == 333, "wrong case count")
    return calls, checks


def review(current, write=False):
    return probe_review.review(current, write, PRIOR, BASE, PINS, "layoutdata", check)


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--strict", action="store_true")
    parser.add_argument("--write", action="store_true")
    args = parser.parse_args()
    reports = [review(flag, args.write) for flag in (False, True)]
    if args.strict and any(s["open_sites"] for s in reports):
        raise SystemExit(1)
