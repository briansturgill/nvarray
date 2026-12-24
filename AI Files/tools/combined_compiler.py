"""Verify compiler counters against the adopted December source and corresponding marker builds."""

import argparse
from collections import Counter
from pathlib import Path
import shutil

import compiler_replay
from combined_check import SOURCE
from combined_review import BASE as DIAGNOSTIC, ROOT
from msvc_pgo_inventory import inventory
import path_build_routes as routes
from path_contour_check import fingerprint, require
from path_contour_review import PROFILES, output_json, output_table
import path_coverage as pc
from path_inventory import sources
from template_review import OPEN, arithmetic_exclusions, template_reason

BASE = DIAGNOSTIC.parent / "combined-compiler-1224"
RAW = ROOT / "profiles"


def templates(functions, points, zeros):
    files = {p.relative_to(pc.ROOT).as_posix() for p in sources(pc.ROOT)}
    require(routes.reviewed(pc.ROOT, files), "source inventory")
    disabled = arithmetic_exclusions(points, files)
    arms = [
        p
        for p in points
        if p["source"] == routes.ARITHMETIC
        and p["line"] in (685, 687, 689)
        and "directive" in p
    ]
    require(
        len(arms) == 3 and all(type(p["selected"]) is bool for p in arms),
        "division directives",
    )
    division = any(p["selected"] for p in arms)
    prior = {int(r["record"]): r for r in zeros}
    require(len(prior) == len(zeros), "duplicate zero entry")
    reviewed = []
    for index, func in enumerate(functions, 1):
        symbol = func["function"]
        proof = template_reason(symbol, disabled, division)
        before = prior.get(index)
        if int(func["calls"]):
            require(not proof and before is None, (symbol, proof, "observed exclusion"))
            continue
        require(before and before["function"] == symbol, ("misaligned symbol", index))
        item = dict(before)
        if proof and before["status"] in OPEN:
            item.update(status="excluded by source", evidence=proof)
        reviewed.append(item)
    require(len(reviewed) == len(zeros), "lost zero entry")
    return reviewed


def review_profile(name, reference, sites, pending, write):
    host, mode = name.split("-")
    folder = RAW / f"{host}-data"
    raw = folder / mode / "native-coverage"
    csv = raw / "native-functions.csv"
    if write and host in ("bill", "fred") and not csv.exists():
        decoder = shutil.which("llvm-undname")
        require(decoder, "llvm-undname required for reconstructed PGO inventory")
        inventory(raw / "pgomgr-detail.txt", csv, decoder)
    diagnostic = ROOT / f"{host}-data" / mode
    info, zeros, changes = compiler_replay.profile(
        name, RAW, reference, sites, pending, diagnostic=diagnostic
    )
    functions = pc.read(csv)
    require(len(functions) == info["functions"], "function inventory")
    points = pc.document(folder / mode / "path-sites.json")
    rows = templates(functions, points, zeros)
    info["after_templates"] = Counter(r["status"] for r in rows)
    info["remaining"] = sum(info["after_templates"][k] for k in OPEN)
    output_table(BASE / f"{name}-functions.csv.gz", rows, write)
    output_table(BASE / f"{name}-observations.csv.gz", changes, write)
    output_json(BASE / f"{name}.json", info, write)
    print(name, info["remaining"], "unresolved zero records", flush=True)
    return info


def review(write=False, names=None):
    source = fingerprint(pc.source_hashes(pc.ROOT))
    report = pc.document(DIAGNOSTIC / "manifest.json")
    require(report["source"] == source == SOURCE, "source mismatch")
    if write:
        BASE.mkdir(exist_ok=True)
    sites = pc.read(DIAGNOSTIC / "required-sites.csv.gz")
    require(not pc.source_issues(DIAGNOSTIC), "wrong inventory")
    pending = {r["id"]: r for r in pc.read(DIAGNOSTIC / "open-paths.csv.gz")}
    require(len(pending) == report["open_sites"], "missing source IDs")
    selected = names or PROFILES
    profiles = {}
    for name in selected:
        profiles[name] = review_profile(
            name, report["profiles"][name], sites, pending, write
        )
    require(
        len({row["binary"] for row in profiles.values()}) == len(selected),
        "compiler build reused",
    )
    totals = Counter()
    for item in profiles.values():
        totals.update(item["after_templates"])
    summary = dict(
        schema=1,
        source=source,
        diagnostic=pc.sha(DIAGNOSTIC / "manifest.json"),
        profiles=profiles,
        decisions=totals,
        **{
            k: sum(item[k] for item in profiles.values())
            for k in ("functions", "zero", "differences", "remaining")
        },
    )
    if not names:
        output_json(BASE / "manifest.json", summary, write)
    return summary


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--write", action="store_true")
    parser.add_argument("--strict", action="store_true")
    parser.add_argument("--profile", choices=PROFILES, action="append")
    args = parser.parse_args()
    if args.strict and args.profile:
        parser.error("strict replay requires all ten profiles")
    result = review(args.write, args.profile)
    print({key: value for key, value in result.items() if type(value) is int})
    if args.strict and result["remaining"]:
        raise SystemExit(1)
