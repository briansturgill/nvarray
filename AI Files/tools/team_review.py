"""Check the worker handoff and every public result in cold and repeated call batches."""

import argparse
from collections import Counter
from pathlib import Path
from division_review import BASE as PRIOR
import team_calls as driver
import path_coverage as pc
from path_contour_check import require, fingerprint
import probe_review

BASE = PRIOR.parent / "team-1224"
PINS = {
    "contour": (
        "679836fbbc18e31ad248e7ce3a1a6d4de603b57740e8673c2f135eb7e15bbfdd",
        "7877a0a363e3cdb27b5f368e402fb549929b9fee6ddd0130cf3d8a828e8a8ae6",
    ),
    "combined": (
        "8d36fa51059e1e8e14012386a589c071b7c8022db3b41108b5a368a5fd0f7cbd",
        "b5cbae79132135998397153a83d77fcf647126b642580fad1144beed743eb39d",
    ),
}


def label(case):
    family, op, step, _ = case
    if family == "matrix":
        return "matrix/" + str(op) + "/" + driver.PACKED[op]
    if family == "predicate":
        return "predicate/" + driver.PREDICATES[op] + "/" + str(step)
    return family


def jobs(case, counts, host, mode):
    family, op, step, repeats = case
    line = 225 if family == "predicate" else 568 if op >= 14 else 728
    complete = counts.get(line, 0)
    require(
        complete == sum(counts.get(n, 0) for n in (225, 568, 728)) <= repeats,
        "unrelated parallel call",
    )
    require(
        counts.get(654, 0) == complete * (3 if host == "fred" else 4),
        ("worker completion mismatch", case, counts),
    )
    require(
        not complete
        or (mode == "native" and family in ("warm", "matrix", "predicate")),
        "unexpected parallel job",
    )
    require(
        counts.get(710, 0) == (8 if family == "cold" and mode == "native" else 0),
        ("unexpected cold requests", case, counts),
    )
    return complete


def synchronous(row, indices):
    # A worker may already be polling when the caller starts or ends a trace.
    # Never assign its scheduling branches to the enclosing Python call.
    markers = {}
    for i, n in row["markers"].items():
        require(i in indices and type(n) is int and n > 0, "wrong team marker")
        p = indices[i]
        if (
            p["source"] == "nvarray/_parallel_elementwise.pxi"
            and 538 <= p["line"] <= 574
        ):
            continue
        markers[i] = n
    return dict(row, markers=markers)


def selected_lines(indices):
    selected = {
        i: p["line"]
        for i, p in (indices or {}).items()
        if not p.get("evaluated")
        and (
            (
                p["source"] == "nvarray/_parallel_elementwise.pxi"
                and p["line"] in (654, 710)
            )
            or (
                p["source"] == "nvarray/_predicates.pxi"
                and p["line"] in (225, 568, 728)
            )
        )
    }
    require(len(selected) == len(set(selected.values())), "ambiguous dispatch markers")
    return selected


def check(payload, binary, host, mode, current, indices, *, repeat=False):
    if repeat:
        import team_repeat_calls as program

        digest = "f94f888b769f7689e9ba0b00320c29622f84461108b1bd80a0d5cf72bbe341ae"
        require(
            payload["fixture"] == pc.sha(Path(driver.__file__)), "wrong team fixture"
        )
    else:
        program = driver
        digest = "8de32935b77a79b4e27c404141c7b9f3cc08eab80442263fa306fc19f161ab73"

    require(
        payload["binary"] == binary
        and payload["driver"] == pc.sha(Path(program.__file__)),
        "changed team capture",
    )
    rows = payload["records"]
    require(
        fingerprint([dict(case=r["case"], result=r["result"]) for r in rows]) == digest,
        "changed public result",
    )
    checks = Counter()
    calls = []
    selected = selected_lines(indices)
    for case, r in zip(program.cases(), rows, strict=True):
        require(
            list(case) == r["case"]
            and r["result"]
            == driver.signature_for(case, driver.fixture(driver.np, case)()),
            ("wrong result", case),
        )
        checks["calls"] += 1
        checks["repetitions"] += case[-1]
        if mode == "release":
            require(set(r) == {"case", "result"}, "unexpected release trace")
            continue
        r = synchronous(r, indices)
        if case[0] == "random_pickle":
            # Cython's generated pickle rejection has no authored branch marker.
            require(
                not r["markers"] and r["work"] == [0] * 34,
                "changed random generator rejection",
            )
            continue
        counts = probe_review.visits(r, indices)
        visits = {selected[k]: v for k, v in counts.items() if k in selected}
        complete = jobs(case, visits, host, mode)
        checks["completed"] += complete
        key = label(case) + ("/" + str(case[-1]) if repeat else "")
        require(key not in checks, "duplicate team batch")
        checks[key] = complete
        calls.append(dict(node="team/" + key, status="passed", markers=counts))
    require(
        (checks["calls"], checks["repetitions"])
        == ((98, 1680) if repeat else (36, 274)),
        "missing batches",
    )
    return calls, checks


def review(current, write=False):
    return probe_review.review(current, write, PRIOR, BASE, PINS, "teamcalls", check)


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--strict", action="store_true")
    parser.add_argument("--write", action="store_true")
    args = parser.parse_args()
    reports = [review(flag, args.write) for flag in (False, True)]
    if args.strict and any(s["open_sites"] for s in reports):
        raise SystemExit(1)
