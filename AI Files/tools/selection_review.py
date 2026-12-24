"""Check the counted tiles, ordered searches and GCC row loops on both revisions."""

import argparse
from collections import Counter
from pathlib import Path
import selection_calls as driver
from worker_review import BASE as PRIOR
import path_coverage as pc
from path_contour_check import require, fingerprint
import probe_review

BASE = PRIOR.parent / "selection-1224"
PINS = {
    "contour": (
        "3f0213e194438a4dfef1d94b408d2863710fa623ea8060d681a7a38f1a89ca51",
        "693445c1320ca6cb92bc8c1677e37e2b2968a4f43ddad992a864f0fc23de14c5",
    ),
    "combined": (
        "71f13a9b5f8af6d486528bdaa6d8a9009264b36138d77636d5762d9451456a1b",
        "90cc120d8b6f8e8139da10dce471c95ff11ddb1be4e6837d124ec0b6e228ca22",
    ),
}
LINES = {
    "nvarray/_search.pxi": (223, 224, 227, 229, 648, 658, 1617, 1621, 1677, 1687, 1693),
    "nvarray/_kernels/arithmetic.cpp": (741, 743, 747),
}


def expected(case, host, mode):
    native = mode == "native"
    work = {}
    if case[0] == "axis":
        _, kind, shape, step, reverse = case
        rows, cols = shape[:2]
        # Step two selects 33 columns from a 65-column row. The gap
        # between rows prevents flattening the two axes into one span.
        if kind == "bool" or rows < 8 or step != 1:
            return {}
        if (
            kind == "float"
            and reverse
            and not native
            and host not in ("fluffy", "george2")
        ):
            return {}
        tiles = (cols + 63) // 64
        work = {
            658 if reverse else 648: 1,
            223: 1,
            224: tiles,
            227: tiles * rows,
            229: rows * cols,
        }
    if case[0] == "search" and native and host in ("bill", "fred"):
        _, side, form, n = case
        if n < 64:
            return {}
        if form == "first":
            return {1617: 1}
        if form in ("middle", "unordered"):
            return {1621: 1}
        work = {1677: 1, 1687 if side == "right" else 1693: n}
    if case[0] == "rows" and native and host == "fluffy":
        _, op, width, layout = case
        if (
            op.startswith("logical_")
            and layout in ("column", "reverse")
            and (width < 8 or width >= 16)
        ):
            work = {741: 1, 743: 257, 747: 257 * width}
    return work


def check(payload, binary, host, mode, current, indices):
    require(
        payload["binary"] == binary
        and payload["driver"] == pc.sha(Path(driver.__file__)),
        "wrong probe",
    )
    items = payload["records"]
    require(
        fingerprint([dict(case=r["case"], result=r["result"]) for r in items])
        == "7d02987cee878063ffb6e86dab6b4ffb8d444a7dd02195b2dcb59414fa9c3875",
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
        checks["tile_elements"] += actual.get(229, 0)
        checks["dense_logical_elements"] += actual.get(747, 0)
        checks["ordered_queries"] += actual.get(1687, 0) + actual.get(1693, 0)
        calls.append(
            dict(
                node="selection/" + "/".join(map(str, case)),
                status="passed",
                markers=counts,
            )
        )
    require(checks["calls"] == 544, "wrong case count")
    return calls, checks


def review(current, write=False):
    return probe_review.review(
        current, write, PRIOR, BASE, PINS, "selectiondata", check
    )


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--strict", action="store_true")
    parser.add_argument("--write", action="store_true")
    args = parser.parse_args()
    reports = [review(flag, args.write) for flag in (False, True)]
    if args.strict and any(s["open_sites"] for s in reports):
        raise SystemExit(1)
