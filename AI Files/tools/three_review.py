"""Check mixed three-column loops, range tails and shifts on both revisions."""

import argparse
from collections import Counter
from pathlib import Path
import three_calls as driver
from fallback_review import BASE as PRIOR
import path_coverage as pc
from path_contour_check import require, fingerprint
import probe_review

BASE = PRIOR.parent / "three-1224"
PINS = {
    "combined": (
        "b907e4b9bcf9ec3618e4e591a7db50fa5f133c69f48ec64cf047210b9cb424ac",
        "cb37595e1bb132dc07ca5143f4f2af7e2afc104e8c5e642852a4005122b50210",
    ),
    "contour": (
        "a2e4835ad0c78f962b6c05435908481ba2356aaf81cfefdfe9d793554aeccef6",
        "f3dc528a226cf528684ab9265564bb6d5d1591b8e5d39b0d8a167db5b72d3715",
    ),
}
LINES = {
    "nvarray/_operator_kernels.pxi": (3127, 3129),
    "nvarray/_platform.pxi": (
        14927,
        14931,
        14932,
        14935,
        14937,
        14943,
        14959,
        14965,
        14966,
        14987,
        14991,
        14994,
        14996,
        15002,
        15009,
        15010,
        15027,
        15028,
        15032,
        15033,
        15034,
        15035,
        15054,
    ),
}


def expected(case, host, mode):
    arm = mode == "native" and host in ("fluffy", "fred", "theburrow")
    if case[0] == "shift":
        _, rows, width, side, rank, op = case
        return {3127 if side == "right" else 3129: rows * (rank - 1)}
    if case[0] == "range":
        _, rows, index, out = case
        # If the direct output was refused, the temporary output gets its own attempt.
        scans = 1 + int(bool(index) and out)
        if not arm:
            return {
                14959: rows * 3 * scans,
                **({14965: scans} if index else {14966: rows}),
            }
        checks = {14927: rows * 3 // 2 * scans}
        if index == 1:
            return {**checks, 14931: scans}
        return {
            **checks,
            14932: scans,
            **({14935: scans} if index else {14937: rows // 2, 14943: 1}),
        }
    _, rows, rev, stride, layout, op = case
    if rows < 32 or layout == "column":
        return {}
    if arm:
        if op != "greater_equal":
            return {}
        pairs = rows // 2
        return {
            14987: 3,
            14991: pairs,
            14994: pairs,
            14996: pairs * 3,
            15002: pairs * 3,
            **({15009: 1, 15010: 3} if rows % 2 else {}),
        }
    if mode == "native" and stride > 0:
        return {}
    if (mode == "native" or host in ("fluffy", "george2")) and op != "greater_equal":
        return {}
    markers = {15027: rows, 15028: rows * 3, 15054: 1}
    if op != "greater_equal":
        markers[15032 + ("add", "subtract", "multiply", "divide").index(op)] = rows * 3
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
        == "e7ffde43fad87075231de7382b00daeb46d8eb1c1df91ca2f6d290d44163668c",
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
        checks["scalar_shift_rows"] += actual.get(3127, 0) + actual.get(3129, 0)
        checks["mixed_output_elements"] += (
            actual.get(15028, 0) + actual.get(15002, 0) * 2 + actual.get(15010, 0)
        )
        checks["range_vector_pairs"] += actual.get(14937, 0)
        checks["range_tail_refusals"] += actual.get(14935, 0)
        calls.append(
            dict(
                node="three/" + "/".join(map(str, case)),
                status="passed",
                markers=counts,
            )
        )
    require(checks["calls"] == 546, "wrong case count")
    return calls, checks


def review(current, write=False):
    return probe_review.review(current, write, PRIOR, BASE, PINS, "threedata", check)


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--strict", action="store_true")
    parser.add_argument("--write", action="store_true")
    args = parser.parse_args()
    reports = [review(flag, args.write) for flag in (False, True)]
    if args.strict and any(s["open_sites"] for s in reports):
        raise SystemExit(1)
