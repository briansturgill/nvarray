"""Check compiler profiles independently of the contour release builds."""

import argparse
from collections import Counter
from pathlib import Path

import compiler_proofs
import compiler_records
import frontier_review
import path_contour_review as contour
import path_coverage as pc
import path_lines
from frontier_proofs import proof_regions
from path_contour_check import require
from path_manifest import HOST_INFO

BASE = contour.BASE.parent / "compiler-1223"
RAW = pc.ROOT / "build/audit-frontier-1223"


def check_build(audit, name, receipt, reference):
    host, mode = name.split("-")
    common = mode == "common"
    windows = host in ("bill", "fred")
    require(
        not pc.build_issues(audit, pc.source_hashes(pc.ROOT), host, mode), "stale build"
    )
    build = audit["build"]
    require(
        build["host"].lower() == HOST_INFO[host][1] and build["common"] is common,
        "wrong compiler profile",
    )
    require(receipt["mode"] == mode and receipt["expected"], "missing transfer receipt")
    require(
        build["sha256"] == receipt["binary"]
        and build["sha256"] not in (reference["release"], reference["diagnostic"]),
        "wrong binary",
    )
    flags = build["flags"]
    opts = flags["_CL_" if windows else "CXXFLAGS"].split()
    require(
        any("NVARRAY_COMMON_KERNELS" in opt for opt in opts) == common, "kernel flags"
    )
    if windows:
        require(
            {"/O2", "/Ob2", "/GL", "/Zi"}.issubset(opts)
            and {
                "/LTCG",
                "/GENPROFILE:COUNTER64,EXACT",
                "/OPT:NOICF",
                "/OPT:NOREF",
            }.issubset(flags["_LINK_"].split()),
            "wrong MSVC instrumentation",
        )
    elif host == "theburrow":
        require(
            {"-fprofile-instr-generate", "-fcoverage-mapping"}.issubset(opts),
            "wrong LLVM instrumentation",
        )
    else:
        require(
            {"--coverage", "-O1", "-fno-inline", "-fprofile-update=atomic"}.issubset(
                opts
            ),
            "wrong GCC instrumentation",
        )
    if common and (windows or host == "theburrow"):
        require(
            audit["driver"] == pc.sha(Path(__file__).with_name("path_common.py")),
            "unexpected common driver",
        )
    return build["sha256"]


def check_sites(observed, sites, pending, name, dead, guards):
    """Test exclusions against all source observations and keep the builds distinct."""
    differences = []
    for site, row in zip(sites, observed, strict=True):
        key = site["id"]
        require(key == row["id"], "misaligned observation")
        loc = site["source"], int(site["line"])
        guard = *loc, int(site["column"])
        if loc in dead:
            require(not row["entered"] and not row["rejected"], (name, key, dead[loc]))
        if guard in guards:
            outcome, proof = guards[guard]
            require(
                not (row["rejected"] if outcome else row["entered"]), (name, key, proof)
            )
        state = pending.get(key, {}).get(name)
        if not state:
            continue
        if (row["entered"] and state in ("unentered", "rejected only")) or (
            row["rejected"] and state in ("unentered", "taken only")
        ):
            differences.append(dict(profile=name, diagnostic=state, **row))
    return differences


def profile(name, raw_root, reference, sites, pending, *, diagnostic=None):
    print("Reading", name, flush=True)
    host, mode = name.split("-")
    parent = raw_root / (host + "-data")
    folder = parent / mode
    raw = folder / "native-coverage"
    receipt = pc.document(parent / (mode + ".cleaned"))
    paths = {mode + ".cleaned", mode + "/native-coverage/native-functions.csv"}
    paths.update(receipt["expected"])
    if host == "theburrow":
        paths.update(
            mode + "/native-coverage/" + f
            for f in ("llvm-functions.txt", "demangled.json")
        )
    hashes = {}
    for key in sorted(paths):
        path = parent / key
        require(path.resolve().is_relative_to(parent.resolve()), "unrelated input")
        hashes[key] = pc.sha(path)
        if key in receipt["expected"]:
            require(hashes[key] == receipt["expected"][key], f"changed input {key}")
    audit = pc.document(folder / "audit-results.json")
    binary = check_build(audit, name, receipt, reference)
    require(
        pc.document(folder / "audit-source-hashes.json") == audit["source_hashes"],
        "source receipt differs from the build",
    )
    generated = folder / "nvarray/_core.cpp"
    if host in ("fluffy", "george2"):
        lines = pc.document(folder / "compiler-lines.json.gz")
        errors, counts = path_lines.validate(raw, binary, lines)
        require(
            not errors
            and counts
            and lines["generated"] == pc.sha(generated)
            and lines["positions"] == pc.sha(folder / "native-lines.json"),
            "wrong line mapping",
        )
    funcs = compiler_records.verify(raw, host)
    points = pc.document(folder / "path-sites.json")
    if diagnostic is None:
        point_file = contour.BASE / name / "path-sites.json.gz"
        nodes = set(contour.text(contour.BASE / "suite.txt.gz").splitlines())
    else:
        point_file = diagnostic / "path-sites.json"
        nodes = set(contour.load_tests(diagnostic / "path-tests.json.gz")["results"])
        require(pc.document(diagnostic / "summary.json")["binary"] == reference["diagnostic"],
                "wrong comparison diagnostic")
    require(
        points == pc.document(point_file),
        "marker map or build directives disagree",
    )
    tests = contour.load_tests(folder / "path-tests.json.gz")
    outcomes = Counter(tests["results"].values())
    require(
        set(tests["results"])
        == nodes
        and not set(outcomes) - {"passed", "skipped"},
        "missing or failed tests",
    )
    observed = list(pc.coverage_rows(sites, points, tests, common=mode == "common"))
    del tests
    required = [s for s in sites if s["kind"] in ("loop", "guard")]
    dead, guards = proof_regions(pc.ROOT, points, mode == "common")
    differences = check_sites(observed, required, pending, name, dead, guards)
    locations = {s["id"]: (s["source"], int(s["line"]), s["owner"]) for s in required}
    zeros = [
        dict(profile=name, **r)
        for r in compiler_proofs.classify(
            host, mode, points, generated, funcs, dead, observed, locations
        )
    ]
    require(
        len(zeros) == sum(int(f["calls"]) == 0 for f in funcs), "missing zero record"
    )
    decision = Counter(r["status"] for r in zeros)
    print(
        name,
        len(funcs),
        "functions,",
        len(zeros),
        "zero,",
        decision,
        len(differences),
        "additional observations",
        flush=True,
    )
    info = dict(
        binary=binary,
        inputs=hashes,
        tests=outcomes,
        functions=len(funcs),
        zero=len(zeros),
        decisions=decision,
        markers=len(points),
        observations=len(observed),
        differences=len(differences),
    )
    return info, zeros, differences


def review(root, write, names):
    refs = frontier_review.baseline()["profiles"]
    sites = pc.read(contour.BASE / "required-sites.csv.gz")
    pending = {s["id"]: s for s in pc.read(frontier_review.BASE / "open-paths.csv.gz")}
    summaries, zeros, differences = {}, [], []
    for name in names or contour.PROFILES:
        info, records, extra = profile(name, root, refs[name], sites, pending)
        summaries[name] = info
        zeros.extend(records)
        differences.extend(extra)
    if names:
        return
    require(len({s["binary"] for s in summaries.values()}) == 10, "reused binary")
    if write:
        BASE.mkdir(exist_ok=True)
    contour.output_table(BASE / "zero-functions.csv.gz", zeros, write)
    contour.output_table(BASE / "additional-observations.csv.gz", differences, write)
    tools = [
        Path(__file__).with_name(f + ".py")
        for f in (
            "compiler_replay",
            "compiler_records",
            "compiler_proofs",
            "msvc_pgo_inventory",
            "frontier_proofs",
            "frontier_review",
        )
    ]
    summary = dict(
        source=contour.SOURCE,
        profiles=summaries,
        zero_functions=len(zeros),
        functions=sum(s["functions"] for s in summaries.values()),
        tools={f.name: pc.sha(f) for f in tools},
        pending=pc.sha(frontier_review.BASE / "open-paths.csv.gz"),
        extra_observations=len(differences),
        decisions=Counter(row["status"] for row in zeros),
    )
    contour.output_json(BASE / "manifest.json", summary, write)
    print("Decisions", summary["decisions"])
    return summary


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--raw", type=Path, default=RAW)
    parser.add_argument("--write", action="store_true")
    parser.add_argument("--strict", action="store_true")
    parser.add_argument("--profile", action="append", choices=contour.PROFILES)
    args = parser.parse_args()
    if (args.write or args.strict) and args.profile:
        parser.error("A partial review cannot replace the full report")
    result = review(args.raw, args.write, args.profile)
    if args.strict and any(
        result["decisions"][k] for k in ("open", "generated adapter for review")
    ):
        raise SystemExit(1)
