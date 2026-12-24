"""Verify iterator results, stride-two classification work and interleaved output order."""

import argparse
from collections import Counter
from pathlib import Path
import protocol_calls as driver
from iterator_calls import passing
from matrix_review import ARM
from flush_review import BASE as PRIOR
import path_coverage as pc
from path_contour_check import require, fingerprint
import probe_review

BASE = PRIOR.parent / "protocol-1224"
PINS = {
    "contour": (
        "d726d94dfe47ac27488a307dbd048c20127b7ae421a3c2955263b98403147d3d",
        "cd2d5038e4010ad00b5962a8a42c377a120c9da8e206f6ec45b21ee67b49c56b",
    ),
    "combined": (
        "cf6e5437d13bdb4014704bd53102670c7f608639865d62d9238aa05dfee63943",
        "8478359037372f06ad4a9e37a6f82c52acbe8860697b2af1ec5a5f65b54cef1d",
    ),
}


def predicate_visits(n, neon):
    # The final selected word must never be followed by a speculative read.
    prefix = (n - 1) // 8 if neon else 0
    tail = n - prefix * 8
    return +Counter({
        (30, True): prefix + 1 if neon else 0,
        (30, False): prefix,
        (32, True): 5 * prefix,
        (32, False): 4 * prefix,
        (67, True): tail + 1,
        (67, False): tail,
    })


def validate(case, visits, neon):
    if (
        case[0] == "predicate"
        and case[1] > 1
        and case[2] in ("isnan", "isinf", "isfinite")
        and case[-1] == 2
    ):
        require(
            visits == predicate_visits(case[1], neon),
            (case, visits, "wrong predicate work"),
        )
        return "stride checks"
    if case[0] == "divmod":
        step = case[2]
        require(
            visits.get((3486, True)) == 1
            and visits.get((3486, False), 0) == int(step == 3),
            "wrong period guard",
        )
        require(visits.get((3498, True), 0) == int(step != 3), "wrong residue guard")
        return (
            "overlap"
            if step == 3
            else "forward" if visits.get((3498, False)) else "reverse"
        )


def check(payload, binary, host, mode, current, indices):
    require(
        payload["binary"] == binary
        and payload["driver"] == pc.sha(Path(driver.__file__)),
        "wrong probe",
    )
    items = payload["records"]
    require(
        fingerprint([dict(case=r["case"], result=r["result"]) for r in items])
        == "0ee654b1e13c7af975ccbb5d1b92b1cf8b3f8fef6d52585cb4e4e8b723bc78c7",
        "changed observations",
    )
    lines = {}
    for i, p in (indices or {}).items():
        if (p["source"] == "nvarray/_predicates.pxi" and p["line"] in (30, 32, 67)) or (
            p["source"] == "nvarray/_operator_kernels.pxi" and p["line"] in (3486, 3498)
        ):
            lines[i] = (p["line"], bool(p.get("evaluated")))
    checks = Counter()
    calls = []
    for row, case in zip(items, driver.cases(), strict=True):
        require(row["case"] == list(case), "wrong case order")
        if not passing(case):
            require(
                row["result"]
                == dict(error="TypeError", message="Expected tuple, got int"),
                "changed iterator failure",
            )
            checks["iterator failures"] += 1
            continue
        checks["calls"] += 1
        if case[0] == "iterator":
            expect = list(range(5, -1, -1) if case[1] else range(6))
            require(row["result"] == {"values": expect[case[3] :]}, "iterator position")
        else:
            require(
                row["result"] == driver.fixture(driver.np, case, True)(),
                "wrong result or storage",
            )
        if mode == "release":
            require(set(row) == {"case", "result"}, "unexpected diagnostics")
            continue
        counts = probe_review.visits(row, indices)
        visits = {lines[k]: v for k, v in counts.items() if k in lines}
        key = validate(case, visits, mode == "native" and host in ARM)
        if key:
            checks[key] += 1
        calls.append(
            dict(
                node="protocol/" + "/".join(map(str, case)),
                status="passed",
                markers=counts,
            )
        )
    require(
        checks["calls"] == 392 and checks["iterator failures"] == 4, "missing cases"
    )
    if indices:
        require(
            checks["stride checks"] == 36
            and checks["overlap"] == checks["reverse"] == checks["forward"] == 14,
            "residue coverage",
        )
    return calls, checks


def review(current, write=False):
    return probe_review.review(current, write, PRIOR, BASE, PINS, "protocols", check)


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--strict", action="store_true")
    parser.add_argument("--write", action="store_true")
    args = parser.parse_args()
    reports = [review(flag, args.write) for flag in (False, True)]
    if args.strict and any(
        s["open_sites"] or any(c["iterator failures"] for c in s["checks"].values())
        for s in reports
    ):
        raise SystemExit(1)
