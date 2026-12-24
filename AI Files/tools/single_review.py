"""Check singleton broadcasting, overlapping outputs and empty shifts on both revisions."""

import argparse
from collections import Counter
from pathlib import Path
import single_calls as driver
from linked_review import BASE as PRIOR
import path_coverage as pc
from path_contour_check import require, fingerprint
import probe_review

BASE = PRIOR.parent / "single-1224"
PINS = {
    "combined": (
        "a40725c8ca60f8b573efb6ae2394bb7a691fbbbdde779389984ca225f83755d1",
        "926df5ce71b0449de8aaf7fb7131046d3e95e31398b4a5ee5a225a03dfa0a341",
    ),
    "contour": (
        "313b6948aceae5a7618ed39897b35cbc26140f887be17217d0e87a6afd606a77",
        "91e4d72c8a93102a0bb9a770faddaf241af79066954ba59d5776b22dc474243b",
    ),
}
LINES = {
    "nvarray/_binary_dispatch.pxi": (983,),
    "nvarray/_operator_kernels.pxi": (2267, 2634, 2636, 2651),
    "nvarray/_platform.pxi": (15027, 15028, 15032, 15033, 15034, 15035, 15054),
}


def expected(case, host, mode):
    native = mode == "native"
    if case[0] == "shift":
        _, shape, reverse, casting, op = case
        return (
            {983: 1}
            if shape != "packed" and not reverse and (not native or casting == "safe")
            else {}
        )
    _, rows, shape, out, op = case
    packed = native or host in ("fluffy", "george2")
    vector = shape in ("row", "repeat")
    markers = {}
    if (
        packed
        and out == "alias"
        and vector
        and (rows >= 32 or (shape == "row" and op != "divide"))
    ):
        markers[2267] = 1
    if rows < 32 or (packed and vector and out in ("plain", "strided")):
        return markers
    if native and (
        host in ("fluffy", "theburrow") or out not in ("strided", "reversed")
    ):
        markers[2634] = 1
        return markers
    opindex = ("add", "subtract", "multiply", "divide").index(op)
    markers.update({
        2636: 1,
        2651: 1,
        15027: rows,
        15028: rows * 3,
        15032 + opindex: rows * 3,
        15054: 1,
    })
    return markers


def check(payload, binary, host, mode, current, indices):
    require(
        payload["binary"] == binary
        and payload["driver"] == pc.sha(Path(driver.__file__)),
        "wrong probe",
    )
    items = payload["records"]
    require(
        fingerprint([dict(case=r["case"], result=r["result"]) for r in items])
        == "638d4ad287c0b6a973d2eda844297ccc0465d3e9150cd7f414363a7169d2061c",
        "changed observations",
    )
    selected = {
        k: v["line"] + int(not current and v["source"].endswith("_platform.pxi"))
        for k, v in (indices or {}).items()
        if not v.get("evaluated")
        and v["line"] + int(not current and v["source"].endswith("_platform.pxi"))
        in LINES.get(v["source"], ())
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
        checks["empty_scalar_shifts"] += actual.get(983, 0)
        checks["mixed_output_elements"] += actual.get(15028, 0)
        checks["overlap_refusals"] += actual.get(2267, 0)
        checks["column_reorders"] += actual.get(2634, 0)
        calls.append(
            dict(
                node="single/" + "/".join(map(str, case)),
                status="passed",
                markers=counts,
            )
        )
    require(checks["calls"] == 280, "wrong case count")
    return calls, checks


def review(current, write=False):
    return probe_review.review(current, write, PRIOR, BASE, PINS, "singledata", check)


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--strict", action="store_true")
    parser.add_argument("--write", action="store_true")
    args = parser.parse_args()
    reports = [review(flag, args.write) for flag in (False, True)]
    if args.strict and any(s["open_sites"] for s in reports):
        raise SystemExit(1)
