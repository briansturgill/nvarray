"""Check both floating point settings, mixed row dispatch, results and storage."""

import argparse
from collections import Counter, defaultdict
from functools import cache
from pathlib import Path

from combined_review import BASE as CURRENT, ROOT, SOURCE
from destination_review import ORIGINAL, ORIGINAL_MARKERS
from frontier_review import reconcile
from irregular_review import BASE as PRIOR
import matrix_calls as driver
from path_contour_check import MARKERS, fingerprint, require
from path_contour_review import CLOSED, PROFILES, group_sites, output_json, output_table
import path_coverage as pc

BASE = CURRENT.parent / "matrix-1224"
PINS = {
    "combined": (
        "78beeb00bde0fdf202361ac31f46ae84fedd48e225f4eeb95b927728fde2105b",
        "e99913af76c449019e83f1ed657fcaae1e56c336cff89cec0190881de73fb751",
    ),
    "contour": (
        "cb165b3d4e529f17ea2d8f36f356338bc54e0caa70eb49036ef9d4b2d0522816",
        "a020ce0bd07de9adba1716960afed1b1e28e428c12f96ee5518bb3963e4b9cd6",
    ),
}
ARM = ("fluffy", "theburrow", "fred")


@cache
def references():
    checks = []
    for case in driver.cases():
        left, right, buffer = driver.arrays(case)
        out = driver.reference(case, left, right, buffer)
        checks.append(
            dict(
                case=list(case),
                result=driver.digest(out),
                storage=driver.digest(buffer),
            )
        )
    require(
        len(checks) == 1624
        and fingerprint(checks)
        == "d16899d4216642fe391e196cbfc900dd7734891173a95178655ae08238cf93eb",
        "matrix references changed",
    )
    return checks


def indices(points, current):
    require(
        fingerprint([{k: v for k, v in p.items() if k != "selected"} for p in points])
        == (MARKERS if current else ORIGINAL_MARKERS),
        "wrong matrix markers",
    )
    lookup = {}
    for i, p in enumerate(points):
        if "directive" in p:
            continue
        n = p["line"]
        if p["source"] == "nvarray/_platform.pxi":
            if not current:
                n += 1 if n >= 15000 else 2
            if n not in (8365, 15027, 15028, 15074) and not 15032 <= n <= 15040:
                continue
        elif p["source"] != "nvarray/_operator_kernels.pxi" or n not in (
            2634,
            2636,
            2651,
        ):
            continue
        pair = n, p.get("evaluated", False)
        require(pair not in lookup, (n, "ambiguous matrix marker"))
        lookup[pair] = str(i)
    return lookup


def validate_call(case, visits, counts, host, mode, flush):
    op, layout, rows, columns, step, dst = case
    mixed = layout in ("int", "float")
    arm = host in ARM and mode == "native"
    eligible = mixed and rows >= 32

    def hits(n):
        return visits.get((n, True), 0), visits.get((n, False), 0)

    if arm:
        ge = eligible and (op, layout) in [
            ("greater_equal", "float"),
            ("less_equal", "int"),
        ]
        require(
            hits(15074) == (int(ge), int(ge and flush)),
            (case, "special comparison", hits(15074)),
        )
    if host == "fred" and arm and flush:
        active = op == "divide" and layout == "flat" and dst == "C"
        require(
            hits(8365) == ((rows, rows) if active else (0, 0)),
            (case, "division fallback"),
        )
    used = bool(hits(2636)[1])
    if arm and flush:
        require(used == eligible, (case, "flush dispatch"))
    if arm and not flush and host != "fred":
        require(not used, (case, "unexpected default fallback"))
    require(
        hits(2636)[1] == int(used) and (not used or eligible and not hits(2634)[1]),
        (case, "wrong row dispatch"),
    )
    n = rows if used else 0
    require(
        hits(2651) == (int(used), int(used and layout == "float")),
        (case, "operand order"),
    )
    require(
        hits(15027) == (n + int(used), n) and hits(15028) == (4 * n, 3 * n),
        (case, "mixed loop length"),
    )
    if used:
        require(counts[30:34] == [0] * 4, (case, "unexpected allocation"))
    code = driver.OPS.index(op)
    for pos in range(9):
        expected = (3 * n * int(code >= pos), 3 * n * int(code == pos))
        require(hits(15032 + pos) == expected, (case, "wrong operation", pos))
    return int(used)


def check(payload, binary, host, mode, flush, lookup):
    require(
        payload["binary"] == binary
        and payload["script"] == pc.sha(Path(driver.__file__)),
        "matrix binary or driver mismatch",
    )
    if flush:
        require(
            payload["flush"] == 1
            and len(payload["helper"]) == 64
            and payload["driver"]
            == pc.sha(Path(__file__).with_name("matrix_mode_calls.py"))
            and payload["control"]
            == pc.sha(Path(__file__).with_name("frontier_control.c")),
            "invalid mode control",
        )
    calls = []
    total = 0
    for row, ref in zip(payload["records"], references(), strict=True):
        case = tuple(ref["case"])
        require(
            {k: v for k, v in row.items() if k not in ("markers", "work")} == ref,
            (case, "result or backing"),
        )
        if mode == "release":
            require(row == ref, "traced release")
            continue
        counts = row["work"]
        raw = row["markers"]
        require(
            len(counts) == 34
            and all(type(v) is int and v >= 0 for v in counts)
            and raw
            and all(type(v) is int and v > 0 for v in raw.values()),
            (case, "invalid work"),
        )
        visits = {key: raw[idx] for key, idx in lookup.items() if idx in raw}
        total += validate_call(case, visits, counts, host, mode, flush)
        calls.append(
            dict(
                node=f"matrix/{flush}/" + "/".join(map(str, case)),
                status="passed",
                markers=raw,
            )
        )
    if mode != "release":
        if mode == "common":
            expected = 256 if host in ("fluffy", "george2") else 320
        elif host in ARM:
            expected = 320 if flush else 112 if host == "fred" else 0
        else:
            expected = 128
        require(total == expected, (host, mode, "unverified dispatch", total))
    return calls, total


def review(current, write):
    label = "combined" if current else "contour"
    source = CURRENT if current else ORIGINAL
    baseline = PRIOR / label
    dest = BASE / label
    if write:
        dest.mkdir(exist_ok=True, parents=True)
    require(
        (pc.sha(baseline / "open-paths.csv.gz"), pc.sha(baseline / "manifest.json"))
        == PINS[label],
        "wrong preceding ledger",
    )
    builds = pc.document(source / "manifest.json")
    require(
        builds["source"] == pc.document(baseline / "manifest.json")["source"],
        "changed generation",
    )
    if current:
        require(
            fingerprint(pc.source_hashes(pc.ROOT)) == SOURCE == builds["source"],
            "wrong checkout",
        )
    prior = pc.read(baseline / "open-paths.csv.gz")
    pending = defaultdict(dict)
    details = []
    inputs = {}
    mixed = {}
    for host in pc.HOSTS:
        for mode in ("release", "native", "common"):
            name = host + "-" + mode
            release = mode == "release"
            binary = builds["profiles"][host + "-native" if release else name][
                "release" if release else "diagnostic"
            ]
            points = (
                None if release else pc.document(source / name / "path-sites.json.gz")
            )
            lookup = None if release else indices(points, current)
            calls = []
            for flush, group in enumerate(("matrices", "modecalls")):
                path = (
                    ROOT
                    / (host + "-data")
                    / (group + ("" if current else "prior") + mode + ".json.gz")
                )
                inputs[path.relative_to(ROOT).as_posix()] = pc.sha(path)
                payload = pc.document(path)
                records, n = check(payload, binary, host, mode, flush, lookup)
                if not release:
                    mixed[name + "-" + group] = n
                calls.extend(records)
            if release:
                continue
            rows = pc.coverage_rows(
                prior, points, dict(results={}, markers={}, subjects={}), calls
            )
            for r, extra in zip(prior, rows, strict=True):
                require(extra["id"] == r["id"], "misaligned site")
                status = r[name]
                if not status:
                    continue
                before = dict(
                    status=status,
                    entered=int(status == "taken only"),
                    rejected=int(status == "rejected only"),
                )
                result = reconcile(r, before, extra, {}, {})
                details.append(dict(profile=name, **result))
                if result["status"] not in CLOSED:
                    pending[r["id"]][name] = result["status"]
    opened = [
        dict(
            r,
            open_count=len(pending[r["id"]]),
            **{n: pending[r["id"]].get(n, "") for n in PROFILES},
        )
        for r in prior
        if r["id"] in pending
    ]
    require(
        len(details) == sum(int(s["open_count"]) for s in prior),
        "missing matrix results",
    )
    output_table(dest / "site-review.csv.gz", details, write)
    output_table(dest / "open-paths.csv.gz", opened, write)
    output_table(dest / "open-path-groups.csv", group_sites(opened), write)
    summary = dict(
        schema=1,
        source=builds["source"],
        inputs=inputs,
        mixed=mixed,
        calls=3248,
        open_sites=len(opened),
        closed_here=len(prior) - len(opened),
        open_everywhere=sum(s["open_count"] == 10 for s in opened),
        open_build_sites=sum(s["open_count"] for s in opened),
        decisions=Counter(r["status"] for r in details),
    )
    output_json(dest / "manifest.json", summary, write)
    print(label, {k: v for k, v in summary.items() if type(v) is int}, flush=True)
    return summary


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--write", action="store_true")
    parser.add_argument("--strict", action="store_true")
    args = parser.parse_args()
    reports = [review(flag, args.write) for flag in (False, True)]
    if args.strict and any(s["open_sites"] for s in reports):
        raise SystemExit(1)
