"""Distinguish two public worker operations in a single dispatch trace."""

import argparse
from collections import Counter
from pathlib import Path

from team_repeat_review import BASE as PRIOR
from path_contour_check import require, fingerprint
import path_coverage as pc
import wake_calls as driver
import team_review
import probe_review

BASE = PRIOR.parent / "wake-1224"
PINS = {
    "contour": (
        "23cc6598b435d0e0009fc427b76f860369112f515b318e50d23061715d14688d",
        "7877a0a363e3cdb27b5f368e402fb549929b9fee6ddd0130cf3d8a828e8a8ae6",
    ),
    "combined": (
        "d6e3fc0f666d738f2debacc92dd7ddb9238aea14829afdfa2983275cc74b7e55",
        "2e43288a3293cbc0543007ab12aa260208888d36fa8ce0ee17946939daf524b0",
    ),
}


def routes(case):
    if case[0] == "predicate":
        return 225, 20 + case[1] * 2 + int(case[2] < 0)
    return (568 if case[1] >= 14 else 728), case[1]


def jobs(case, prime, visits, host, mode):
    if not prime:
        team_review.jobs(case, visits, host, mode)
        return Counter()
    require(not visits.get(710), "unexpected cold job")
    targets = {}
    for key in (case, prime):
        line, i = routes(key)
        n = visits.get(line, 0)
        require(line not in targets and n <= key[-1], "ambiguous completion")
        targets[line] = (i, n)
    require(all(n in targets or n == 654 for n in visits), "unexpected team route")
    got = Counter(dict(targets.values()))
    require(
        visits.get(654, 0) == sum(got.values()) * (3 if host == "fred" else 4),
        "wrong worker count",
    )
    require(mode == "native" or not sum(got.values()), "portable worker")
    return got


def check(payload, binary, host, mode, current, indices):
    require(
        payload["binary"] == binary
        and payload["driver"] == pc.sha(Path(driver.__file__))
        and payload["fixture"] == pc.sha(Path(driver.base.__file__)),
        "wrong capture",
    )
    rows = payload["records"]
    fields = ("case", "prime", "result", "warm")
    require(
        fingerprint([{k: r[k] for k in fields} for r in rows])
        == "005f438312aff64e5a4724cd52bbbfab7c96de776a48ff72130a1644c5ecc82c",
        "wrong worker workload",
    )
    checks = Counter()
    calls = []
    selected = team_review.selected_lines(indices)
    for (case, prime), r in zip(driver.cases(), rows, strict=True):
        checks["calls"] += 1
        for item, k, name in [(case, "case", "result"), (prime, "prime", "warm")]:
            if item is None:
                require(r[k] is None and r[name] is None, "unexpected primer")
                continue
            value = driver.base.fixture(driver.base.np, item)()
            require(
                r[k] == list(item)
                and r[name] == driver.base.signature_for(item, value),
                ("wrong result", item),
            )
            checks["repetitions"] += item[-1]
        if mode == "release":
            require(set(r) == set(fields), "unexpected instrumentation")
            continue
        counts = probe_review.visits(team_review.synchronous(r, indices), indices)
        visits = {selected[k]: n for k, n in counts.items() if k in selected}
        for i, n in jobs(case, prime, visits, host, mode).items():
            checks["completed"] += n
            checks[str(i)] += n
        node = (
            "wake/"
            + (team_review.label(prime) + "/" if prime else "")
            + team_review.label(case)
        )
        calls.append(dict(node=node, status="passed", markers=counts))
    require((checks["calls"], checks["repetitions"]) == (109, 332), "missing cases")
    return calls, checks


def review(current, write=False):
    return probe_review.review(current, write, PRIOR, BASE, PINS, "wakecalls", check)


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--strict", action="store_true")
    parser.add_argument("--write", action="store_true")
    args = parser.parse_args()
    reports = [review(flag, args.write) for flag in (False, True)]
    if args.strict and any(s["open_sites"] for s in reports):
        raise SystemExit(1)
