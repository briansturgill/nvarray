"""Replay the output controls against each build's own branch and loop map."""

import argparse
from collections import defaultdict
from pathlib import Path

from destination_calls import cases
from frontier_review import reconcile
from path_contour_check import fingerprint, require
from path_contour_review import (
    BASE as ORIGINAL,
    CLOSED,
    PROFILES,
    group_sites,
    output_json,
    output_table,
)
import path_coverage as pc

BASE = ORIGINAL.parent / "destinations-1224"
RAW = pc.ROOT / "build/audit-combined-1223"
ROUTES = ORIGINAL.parent / "routes-1223"
ORIGINAL_MARKERS = "3b23113759375fbaf359796878f44e49ed0b6cf51399a1ee7a1d8ed284124d91"


def check(data, binary, mode, release):
    require(data["binary"] == binary, "wrong output control binary")
    require(
        data["script"] == pc.sha(Path(__file__).with_name("destination_calls.py")),
        "output control driver changed",
    )
    subjects = []
    for i, (case, row, expected) in enumerate(
        zip(cases(), data["records"], release, strict=True)
    ):
        label = f"destination#{i}/" + "-".join(case)
        require(tuple(row["case"]) == case == tuple(expected["case"]), label)
        error = None
        if case[1] == "engine":
            error = ["TypeError", "random generator cannot be None"]
        elif case[2].startswith("readonly"):
            error = ["ValueError", "array is read-only"]
        if error is not None:
            require(row.get("error") == error and "result" not in row, label)
        else:
            require(len(row["result"]) == 64 and "error" not in row, label)
        require(
            expected == {k: v for k, v in row.items() if k not in ("markers", "work")},
            label,
        )
        if mode == "release":
            require("markers" not in row and "work" not in row, label)
        else:
            require(
                row["markers"]
                and len(row["work"]) == 34
                and all(type(v) is int and v >= 0 for v in row["work"]),
                label,
            )
            subjects.append(dict(node=label, status="passed", markers=row["markers"]))
    return subjects


def review(write=False):
    """Extend the frozen contour ledger without consulting the current kernels."""
    require(
        pc.sha(ORIGINAL / "manifest.json")
        == "6d0b85b225aade70360f5362051bce24d8859a96f86f513e189a901bada1e7e0",
        "wrong contour builds",
    )
    require(
        pc.sha(ROUTES / "open-paths.csv.gz")
        == "b0a9388ba762e6acdf4421ecd577ab6cd9b4014eb87963889d857fa7f3b0454a"
        and pc.sha(ROUTES / "manifest.json")
        == "1c2abe36f993a0435abf55b86ebe5be59559eadea3a85472e357a6eda5232bd2",
        "wrong input site inventory",
    )
    if write:
        BASE.mkdir(exist_ok=True)
    profiles = pc.document(ORIGINAL / "manifest.json")["profiles"]
    prior = pc.read(ROUTES / "open-paths.csv.gz")
    pending = defaultdict(dict)
    details, inputs = [], {}
    for host in pc.HOSTS:
        for mode in ("release", "native", "common"):
            name = f"{host}-{mode}"
            path = RAW / f"{host}-data/destinationsprior{mode}.json.gz"
            inputs[name] = pc.sha(path)
            data = pc.document(path)
            if mode == "release":
                reference = data["records"]
                check(data, profiles[host + "-native"]["release"], mode, reference)
                continue
            calls = check(data, profiles[name]["diagnostic"], mode, reference)
            points = pc.document(ORIGINAL / name / "path-sites.json.gz")
            require(
                fingerprint(
                    [{k: v for k, v in p.items() if k != "selected"} for p in points]
                )
                == ORIGINAL_MARKERS,
                "wrong original marker map",
            )
            empty = dict(results={}, markers={}, subjects={})
            for site, extra in zip(
                prior, pc.coverage_rows(prior, points, empty, calls), strict=True
            ):
                require(site["id"] == extra["id"], "misaligned site")
                status = site[name]
                if not status:
                    continue
                before = dict(
                    id=site["id"],
                    status=status,
                    entered=int(status == "taken only"),
                    rejected=int(status == "rejected only"),
                )
                delta = reconcile(site, before, extra, {}, {})
                details.append(dict(profile=name, **delta))
                if delta["status"] not in CLOSED:
                    pending[site["id"]][name] = delta["status"]
    require(len(details) == 7454, "missing route results")
    opened = [
        dict(
            s,
            open_count=len(pending[s["id"]]),
            **{name: pending[s["id"]].get(name, "") for name in PROFILES},
        )
        for s in prior
        if s["id"] in pending
    ]
    output_table(BASE / "site-review.csv.gz", details, write)
    output_table(BASE / "open-paths.csv.gz", opened, write)
    output_table(BASE / "open-path-groups.csv", group_sites(opened), write)
    summary = dict(
        schema=1,
        calls=len(list(cases())),
        inputs=inputs,
        open_sites=len(opened),
        closed_sites=1841 - len(opened),
        open_everywhere=sum(r["open_count"] == 10 for r in opened),
        open_build_sites=sum(r["open_count"] for r in opened),
        flag_discrepancies=pc.document(ROUTES / "manifest.json")["flag_discrepancies"],
    )
    output_json(BASE / "manifest.json", summary, write)
    return summary


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--write", action="store_true")
    parser.add_argument("--strict", action="store_true")
    args = parser.parse_args()
    result = review(args.write)
    print({k: v for k, v in result.items() if k != "inputs"})
    if args.strict and (result["open_sites"] or result["flag_discrepancies"]):
        raise SystemExit(1)
