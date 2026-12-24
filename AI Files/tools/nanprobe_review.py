"""Verify reversed predicate prefixes and NaN reduction fallbacks."""

import argparse
from collections import Counter
from pathlib import Path
import nanprobe_calls as driver
from directed_review import BASE as PRIOR
import path_coverage as pc
from path_contour_check import require, fingerprint
import probe_review

BASE = PRIOR.parent / "nanprobe-1224"
PINS = {
    "combined": (
        "b86910b3df87f7045db71bf1fc0c798e2ec92d2e698910d21a73e83604afef7b",
        "35f3ac56079435fa2f104a70ed5dc37aabedec35deba2d4cb160f239db326e46",
    ),
    "contour": (
        "4a2973dda6d0d6cf44a512b24378e55f0723654819df0fadff1cc85fbc2997c7",
        "e2bf6339bb4618d1f71f1ae23e586ea7839d1863992f61615b4f01810a9098b0",
    ),
}
LINES = {
    "nvarray/_platform.pxi": (959, 961, 963),
    "nvarray/_predicates.pxi": (218, 220, 233, 235, 239, 241, 242, 246),
    "nvarray/_reductions.pxi": (2856, 2858, 3024),
}


def line_number(point, current):
    return point["line"] - int(
        not current and point["source"].endswith("_reductions.pxi")
    )


def expected(case, host, mode):
    family, *args, op = case
    if family == "tail":
        return {2856: 1} if op == "nansum" and args[1] != 1 else {}
    if family == "flat" and op == "nansum":
        rows, cols = args
        return {2858: 1} if cols else {3024: rows}
    if family != "reverse" or op == "sign":
        return {}
    if mode == "common":
        return {233: 1}
    if host not in ("bill", "george2"):
        return {235: 1}
    n, pos = args
    if op == "signbit":
        return (
            {241: 1, 242: (n + 255) // 256, **({246: 1} if n % 256 else {})}
            if n >= 256
            else {}
        )
    if n >= 128:
        return {218: 1, 220: 1}
    if op != "isnan":
        return {}
    if n < 64:
        return {239: 1}
    # All ordinary values have identical exponents. The guard sees
    # exactly the first 64 logical elements, starting at the high end.
    first = pos == "first" or pos == "middle" or pos == "last" and n == 64
    return {239: 1, 959: 1, 961 if first else 963: 1}


def check(payload, binary, host, mode, current, indices):
    require(
        payload["binary"] == binary
        and payload["driver"] == pc.sha(Path(driver.__file__)),
        "wrong probe",
    )
    items = payload["records"]
    require(
        fingerprint([dict(case=r["case"], result=r["result"]) for r in items])
        == "55c3d035387188a21f72ccf6085f88d47d80a9b868750c1ebb2e81a1c7831e51",
        "changed observations",
    )
    selected = {
        k: line_number(v, current)
        for k, v in (indices or {}).items()
        if not v.get("evaluated")
        and line_number(v, current) in LINES.get(v["source"], ())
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
        checks["x64_zero_prefix_elements"] += 64 * actual.get(963, 0)
        checks["x64_zero_prefix_stops"] += actual.get(961, 0)
        if actual.get(220):
            checks["x64_avx2_elements"] += case[1] // 16 * 16
            checks["x64_avx2_tail"] += case[1] % 16
        checks["strided_sums"] += actual.get(2856, 0) + actual.get(2858, 0)
        checks["empty_identities"] += actual.get(3024, 0)
        calls.append(
            dict(
                node="nanprobe/" + "/".join(map(str, case)),
                status="passed",
                markers=counts,
            )
        )
    require(checks["calls"] == 482, "wrong case count")
    return calls, checks


def review(current, write=False):
    return probe_review.review(current, write, PRIOR, BASE, PINS, "nanprobedata", check)


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--strict", action="store_true")
    parser.add_argument("--write", action="store_true")
    args = parser.parse_args()
    reports = [review(flag, args.write) for flag in (False, True)]
    if args.strict and any(s["open_sites"] for s in reports):
        raise SystemExit(1)
