"""Reconcile additional public calls with both versions of the branch inventory."""

from collections import Counter, defaultdict
from pathlib import Path

from combined_review import BASE as CURRENT, ROOT, SOURCE
from destination_review import ORIGINAL, ORIGINAL_MARKERS
from frontier_review import reconcile
from path_contour_check import MARKERS, fingerprint, require
from path_contour_review import CLOSED, PROFILES, group_sites, output_json, output_table
import path_coverage as pc


def markers(points, current):
    require(
        fingerprint([{k: v for k, v in p.items() if k != "selected"} for p in points])
        == (MARKERS if current else ORIGINAL_MARKERS),
        "changed markers",
    )
    return {str(i): p for i, p in enumerate(points)}


def visits(row, indices):
    counts = row["markers"]
    work = row["work"]
    require(
        len(work) == 34 and all(type(v) is int and v >= 0 for v in work),
        "invalid native work",
    )
    require(
        counts
        and all(
            key in indices and type(v) is int and v > 0 for key, v in counts.items()
        ),
        "invalid trace",
    )
    for key, n in counts.items():
        if int(key) and indices[str(int(key) - 1)].get("evaluated"):
            require(
                n <= counts.get(str(int(key) - 1), 0), "more entries than evaluations"
            )
    return counts


def review(current, write, prior, destination, pins, group, check, proofs=None):
    label = "combined" if current else "contour"
    source = CURRENT if current else ORIGINAL
    baseline = prior / label
    dest = destination / label
    if write:
        dest.mkdir(exist_ok=True, parents=True)
    require(
        (pc.sha(baseline / "manifest.json"), pc.sha(baseline / "open-paths.csv.gz"))
        == pins[label],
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
    sites = pc.read(baseline / "open-paths.csv.gz")
    pending = defaultdict(dict)
    details = []
    inputs = {}
    checks = {}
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
            indices = None if release else markers(points, current)
            path = (
                ROOT
                / (host + "-data")
                / (group + ("" if current else "prior") + mode + ".json.gz")
            )
            inputs[path.relative_to(ROOT).as_posix()] = pc.sha(path)
            calls, checks[name] = check(
                pc.document(path), binary, host, mode, current, indices
            )
            if release:
                continue
            dead, guards = (
                proofs(sites, points, host, mode, current) if proofs else ({}, {})
            )
            rows = pc.coverage_rows(
                sites, points, dict(results={}, markers={}, subjects={}), calls
            )
            for r, extra in zip(sites, rows, strict=True):
                require(extra["id"] == r["id"], "misaligned site")
                status = r[name]
                if not status:
                    continue
                before = dict(
                    status=status,
                    entered=int(status == "taken only"),
                    rejected=int(status == "rejected only"),
                )
                result = reconcile(r, before, extra, dead, guards)
                details.append(dict(profile=name, **result))
                if result["status"] not in CLOSED:
                    pending[r["id"]][name] = result["status"]
    opened = [
        dict(
            r,
            open_count=len(pending[r["id"]]),
            **{n: pending[r["id"]].get(n, "") for n in PROFILES},
        )
        for r in sites
        if r["id"] in pending
    ]
    require(len(details) == sum(int(s["open_count"]) for s in sites), "missing results")
    output_table(dest / "site-review.csv.gz", details, write)
    output_table(dest / "open-paths.csv.gz", opened, write)
    output_table(dest / "open-path-groups.csv", group_sites(opened), write)
    summary = dict(
        schema=1,
        source=builds["source"],
        inputs=inputs,
        checks=checks,
        open_sites=len(opened),
        closed_here=len(sites) - len(opened),
        open_everywhere=sum(s["open_count"] == 10 for s in opened),
        open_build_sites=sum(s["open_count"] for s in opened),
        decisions=Counter(r["status"] for r in details),
    )
    output_json(dest / "manifest.json", summary, write)
    print(label, {k: v for k, v in summary.items() if type(v) is int}, flush=True)
    return summary
