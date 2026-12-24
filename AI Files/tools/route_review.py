"""Check the search and reduction supplement against the December contour audit."""

import argparse
from collections import Counter, defaultdict
from pathlib import Path

import frontier_review as previous
from frontier_proofs import proof_regions
import path_contour_review as contour
from path_contour_check import require
import path_coverage as pc
from route_check import check
from environment_check import check as check_environment

BASE = previous.BASE.parent / "routes-1223"
PINS = {
    "manifest.json": "10fe5beaa2d9d201174dc1799ae1942f3e84a3b277936cbc78d12959e6c3cded",
    "site-review.csv.gz": "ddb293482151307d97db7532c66e77dbd44901a9c78e755b7b1bdae25b695833",
    "open-paths.csv.gz": "76e2df776a2502849f7383996a6833f14a983041e7d492bb092f41299313c6f3",
}


def baseline():
    original = previous.baseline()
    for file, expected in PINS.items():
        require(pc.sha(previous.BASE / file) == expected, "changed previous " + file)
    summary = pc.document(previous.BASE / "manifest.json")
    for directory, key in [(previous.BASE, "inputs"), (Path(__file__).parent, "tools")]:
        for name, expected in summary[key].items():
            require(pc.sha(directory / name) == expected, "changed previous " + name)
    return original, summary


def combine(original, adjustment):
    if adjustment is None:
        require(original["status"] in contour.CLOSED, "missing prior record")
        return original
    require(
        original["id"] == adjustment["id"]
        and original["status"] == adjustment["before"],
        "misaligned history",
    )
    row = dict(original, status=adjustment["status"])
    for key in ("entered", "rejected"):
        row[key] = int(original[key] or 0) + int(adjustment[key] or 0)
    return row


def review(write=False):
    original, summary = baseline()
    sites = pc.read(contour.BASE / "required-sites.csv.gz")
    by_id = {s["id"]: s for s in sites}
    prior = {r["id"]: r for r in pc.read(previous.BASE / "open-paths.csv.gz")}
    history = defaultdict(dict)
    for r in pc.read(previous.BASE / "site-review.csv.gz"):
        history[r["profile"]][r["id"]] = r
    pending = defaultdict(dict)
    profiles, inputs, details = {}, {}, []
    for host in pc.HOSTS:
        for mode in ("release", "native", "common"):
            name = host + "-" + mode
            reference = host + "-native" if mode == "release" else name
            folder = contour.BASE / reference
            binary = original["profiles"][reference][
                "release" if mode == "release" else "diagnostic"
            ]
            points = (
                pc.document(folder / "path-sites.json.gz")
                if mode != "release"
                else None
            )
            file = BASE / (name + ".json.gz")
            inputs[file.name] = pc.sha(file)
            calls, values = check(pc.document(file), points, host, mode, binary)
            env_file = BASE / ("env-" + name + ".json.gz")
            inputs[env_file.name] = pc.sha(env_file)
            grid = pc.document(env_file)
            if mode == "release":
                reference_math = grid["records"]
            helper = pc.document(previous.BASE / file.name)["helper"]
            calls.extend(
                check_environment(
                    grid, points, host, mode, binary, helper, reference_math
                )
            )
            profiles[name] = dict(
                binary=binary, calls=len(values), environment_calls=len(grid["records"])
            )
            if mode == "release":
                release = values
                continue
            require(values == release, name + " results differ from release")
            dead, guards = proof_regions(pc.ROOT, points, mode == "common")
            empty = dict(results={}, subjects={}, markers={})
            observations = pc.coverage_rows(
                sites, points, empty, calls, common=mode == "common"
            )
            before = pc.read(folder / "site-review.csv.gz")
            counts = Counter()
            for old, new in zip(before, observations, strict=True):
                key = old["id"]
                require(key == new["id"], "misaligned observations")
                initial = combine(old, history[name].get(key))
                delta = previous.reconcile(by_id[key], initial, new, dead, guards)
                require(
                    bool(prior.get(key, {}).get(name)) == (delta is not None),
                    "mismatched prior coverage",
                )
                if delta is None:
                    continue
                require(prior[key][name] == delta["before"], "prior status")
                if delta["status"] not in contour.CLOSED:
                    pending[key][name] = delta["status"]
                details.append(dict(profile=name, **delta))
                counts[delta["status"]] += 1
            profiles[name]["sites"] = counts
            print(
                name,
                counts["both outcomes"] + counts["body entered"],
                "new witnesses",
                flush=True,
            )
    require(len(details) == summary["open_build_sites"], "missing prior sites")
    opened = [
        dict(
            r,
            open_count=len(pending[r["id"]]),
            **{k: pending[r["id"]].get(k, "") for k in contour.PROFILES},
        )
        for r in sites
        if r["id"] in pending
    ]
    contour.output_table(BASE / "site-review.csv.gz", details, write)
    contour.output_table(BASE / "open-paths.csv.gz", opened, write)
    contour.output_table(
        BASE / "open-path-groups.csv", contour.group_sites(opened), write
    )
    result = dict(
        schema=1,
        source=original["source"],
        previous=PINS,
        inputs=inputs,
        profiles=profiles,
        tools={
            p.name: pc.sha(p)
            for p in sorted([
                *Path(__file__).parent.glob("route_*.py"),
                *Path(__file__).parent.glob("environment_*.py"),
            ])
        },
        open_sites=len(opened),
        closed_sites=summary["closed_sites"] + len(prior) - len(opened),
        open_everywhere=sum(r["open_count"] == 10 for r in opened),
        checked_build_sites=len(details),
        open_build_sites=sum(r["open_count"] for r in opened),
        flag_discrepancies=summary["flag_discrepancies"],
    )
    contour.output_json(BASE / "manifest.json", result, write)
    print({k: v for k, v in result.items() if isinstance(v, int)})
    return result


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--write", action="store_true")
    parser.add_argument("--strict", action="store_true")
    args = parser.parse_args()
    result = review(args.write)
    if args.strict and (result["open_sites"] or result["flag_discrepancies"]):
        raise SystemExit(1)
