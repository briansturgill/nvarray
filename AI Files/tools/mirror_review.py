"""Check mirror dispatch, row pair work and the odd middle row on both inventories."""

import argparse
from collections import Counter
from pathlib import Path
import mirror_calls as driver
from portable_review import BASE as PRIOR
import path_coverage as pc
from path_contour_check import require, fingerprint
import probe_review

BASE = PRIOR.parent / "mirror-1224"
PINS = {
    "contour": (
        "22d8bb630c6081cb501c8aad01266cd6dbf2a2242fd4ff4dfbe00762bfe11c9d",
        "fdcf522b721c84240531c73aa4d86585e811378f5323ab71c7387baafe16dea0",
    ),
    "combined": (
        "5a2de10c478e8bc6c41e576bb05623c5645c04a8d5b3f26a6ecbd6c8bfa4cb46",
        "8d067f06c2bd6cc2750befff645ef28aa8029dc38debffa0ff2c1bb089d480bd",
    ),
}


def expected(case, native):
    _, rows, cols, step, kind, op = case
    require(abs(step) == 2 and cols >= 16 and 16 <= rows * cols <= 8192, "wrong layout")
    half, odd = divmod(rows, 2)
    large = rows * cols >= 256
    greater = op == "greater"
    work = Counter()

    def guard(line, hits, evaluations=1):
        work[line, True] = evaluations
        work[line, False] = hits

    def cpp_pairs(outer, inner, middle, copy=None):
        guard(outer, half, half + 1)
        guard(inner, cols * half, (cols + 1) * half)
        guard(middle, odd)
        if copy:
            guard(copy, cols * odd, (cols + 1) * odd)

    if op == "where" and native and large:
        cpp_pairs(1468, 1476, 1487, 1490)
    elif op in ("less", "greater"):
        if kind == "float" and large:
            work[252, False] = half
            for line in (256, 257):
                guard(line, greater * half, half)
            work[258, False] = half * cols
            guard(264, odd)
            work[267, False] = odd * cols
        elif kind == "int" and native:
            cpp_pairs(10623, 10629, 10636)
        elif kind == "bool" and native and large:
            guard(143, greater * half, half)
            work[149, False] = half * cols
            guard(155, odd)
    elif native and op == "add" and kind == "int":
        cpp_pairs(10554, 10576, 10582, 10585)
    elif native and op in ("add", "multiply") and kind == "bool" and large:
        cpp_pairs(1415, 1429, 1437, 1440)
    return +work


def lines(indices, current):
    pick = {}
    for i, p in indices.items():
        n = p["line"]
        if p["source"] == "nvarray/_binary_dispatch.pxi":
            if n not in (143, 149, 155, 252, 256, 257, 258, 264, 267):
                continue
        elif p["source"] == "nvarray/_platform.pxi":
            if not current and n > 10000:
                n += 2
            if n not in (
                1415,
                1429,
                1437,
                1440,
                1468,
                1476,
                1487,
                1490,
                10554,
                10576,
                10582,
                10585,
                10623,
                10629,
                10636,
            ):
                continue
        else:
            continue
        pick[i] = n, bool(p.get("evaluated"))
    require(len(pick) == len(set(pick.values())), "ambiguous mirror markers")
    return pick


def check(payload, binary, host, mode, current, indices):
    require(
        payload["binary"] == binary
        and payload["driver"] == pc.sha(Path(driver.__file__)),
        "wrong probe",
    )
    items = payload["records"]
    require(
        fingerprint([dict(case=r["case"], result=r["result"]) for r in items])
        == "78492f6ebce3da37825e8a4b1a40746355025e15db990a139368774cdf2bba32",
        "changed observations",
    )
    selected = lines(indices or {}, current)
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
        if case[0] == "mirror":
            actual = {selected[k]: v for k, v in counts.items() if k in selected}
            predicted = expected(case, mode == "native")
            require(actual == predicted, (case, host, mode, actual, predicted))
            checks["paired" if predicted else "fallback"] += 1
        calls.append(
            dict(
                node="mirror/" + "/".join(map(str, case)),
                status="passed",
                markers=counts,
            )
        )
    require(checks["calls"] == 512, "wrong call count")
    return calls, checks


def review(current, write=False):
    return probe_review.review(current, write, PRIOR, BASE, PINS, "mirrors", check)


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--strict", action="store_true")
    parser.add_argument("--write", action="store_true")
    args = parser.parse_args()
    reports = [review(flag, args.write) for flag in (False, True)]
    if args.strict and any(s["open_sites"] for s in reports):
        raise SystemExit(1)
