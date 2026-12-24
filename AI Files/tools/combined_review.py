"""Reconcile the combined release, portable measurements and marker records."""

import argparse
from collections import Counter, defaultdict
import gzip
import json
from pathlib import Path
import re
import tempfile

import benchmark_targets as bt
from buffer_fault_check import check as check_faults
from combined_check import SOURCE, combined_calls
from destination_review import check as check_destinations
from edge_check import check as check_edges
from environment_check import check as check_environment
from frontier_check import Review
from frontier_proofs import proof_regions
from frontier_review import reconcile
from limit_check import check as check_limits
from math_check import check as check_math
from path_contour_review import CLOSED, PROFILES, group_sites, output_json, output_table
from route_check import check as check_routes
import path_coverage as pc
from path_contour_check import fingerprint, require
from path_contour_review import BASE as PREVIOUS, VIEW_RESULTS, load_tests
from path_manifest import HOST_INFO
from path_report import compare, figures, summarize
from path_skips import controls

BASE = PREVIOUS.parent / "combined-1223"
ROOT = pc.ROOT / "build/audit-combined-1223"


def verify_receipt(data, name):
    files = pc.document(data / (name + ".receipt"))
    require(files, name)
    for relative, expected in files.items():
        path = data / relative
        require(
            path.resolve().is_relative_to(data.resolve()) and pc.sha(path) == expected,
            f"{name} input changed at {relative}",
        )


def sweeps(data, build, samples):
    required = pc.read(PREVIOUS / "required-sweeps.csv.gz")
    measured = {}
    for group in ("sweep", "extra", "irregular", "shape"):
        actual = pc.read(data / f"{group}.csv")
        errors = pc.sweep_issues(
            group, [x for x in required if x["sweep"] == group], actual
        )
        require(not errors, errors[:3])
        require(pc.document(data / f"{group}.build.json") == build, f"{group} build")
        for key, row in zip(pc.keys(actual, pc.SWEEP_FIELDS), actual, strict=True):
            require((group, *key) not in measured, key)
            measured[group, *key] = row
    with tempfile.TemporaryDirectory() as temp:
        folder = Path(temp)
        (folder / "repeat.csv.gz").write_bytes(
            gzip.compress((data / "repeat.csv").read_bytes())
        )
        (folder / "repeat-power.json.gz").symlink_to(
            (data / "repeat-power.json.gz").resolve()
        )
        errors = pc.repeat_issues(folder, measured, build, samples)
    require(not errors, errors[:4])
    return measured


def release(data, host, mode, current):
    common = mode == "common"
    verify_receipt(data, "portable" if common else "nativechart")
    stamp = pc.document(data / "built.json")
    require(stamp["sources"] == current, "release source mismatch")
    sample = pc.document(data / f"samples-{mode}.json.gz")
    build, samples = sample["build"], sample["rows"]
    require(
        build["host"].lower() == HOST_INFO[host][1] and build["common"] is common,
        "host or mode mismatch",
    )
    require(
        build["sources"] == {
            k: v for k, v in current.items() if k.startswith("nvarray/")
        },
        "wrong library sources",
    )
    require(
        bool(build["sha256"]) and (build["sha256"] == stamp["binary"]) != common,
        "release binary",
    )
    if common:
        rows = pc.reconstructed_rows(samples, common=True)
        suite = benchmark = (data / "common.log").read_text()
    else:
        suffix = HOST_INFO[host][0]
        docs = data / "AI Files"
        path = docs / f"benchmarks/CURRENT_BENCHMARK_{suffix}.csv"
        rows = pc.read(path)
        for label, render in (("TARGETS", bt.report), ("TRIAGE", bt.triage_report)):
            require(
                (docs / f"BENCHMARK_{label}_{suffix}.md").read_text() == render(path),
                label,
            )
        suite = (data / "pytest.log").read_text()
        benchmark = (data / "full.log").read_text()
        require(
            "512 seeded differential cases matched NumPy (seed 20261221)" in (
                data / "differential.log"
            ).read_text(),
            "differential",
        )
        errors = pc.cast_issues(pc.document(data / "cast.json.gz"), build)
        errors.extend(pc.payload_issues(pc.document(data / "payload.json.gz"), build))
        require(not errors, errors[:3])
    for row in rows:
        row["paired"] = str(bool(row["numpy_ns"]))
    required = pc.read(PREVIOUS / "required-timings.csv.gz")
    fields = ["operation", "inputs", "output_reuse", "paired"]
    errors = list(
        pc.differences("chart", pc.keys(required, fields), pc.keys(rows, fields))
    )
    errors.extend(pc.timing_issues(rows, samples, common=common))
    match = re.search(r"^(\d+) passed, (\d+) skipped", suite, re.M)
    require(match, "no completed suite")
    tests = dict(zip(("passed", "skipped"), map(int, match.groups()), strict=True))
    errors.extend(pc.suite_issues(suite, benchmark, tests, samples))
    require(not errors, errors[:5])
    metrics = list(compare(figures(rows, host), host, {}))
    require(
        (len(rows), len(metrics), sum(tests.values())) == (5045, 5042, 37092),
        (len(rows), len(metrics), tests),
    )
    return tests, summarize("all", metrics), sample


def controls_release(data, host, build, current):
    verify_receipt(data, "checkrelease")
    folder = data / "checkrelease"
    view = pc.document(folder / "view.json.gz")
    require(
        view.pop("extension") == build["sha256"]
        and view["script"] == pc.sha(Path(__file__).with_name("numpy_view_controls.py"))
        and fingerprint(view) == VIEW_RESULTS,
        "reshape or view",
    )
    require(
        re.search(r"^24 passed in ", (folder / "indexing.log").read_text(), re.M),
        "indexing controls",
    )
    errors = pc.skip_issues(
        pc.document(folder / "skip-controls.json"), build, current, controls()
    )
    errors.extend(pc.effect_issues(pc.document(folder / "effects.json.gz"), build)[0])
    require(not errors, errors[:4])


def extended(data, host, mode, binary, points):
    """Give the existing isolated-call checkers a common, short-lived lookup directory."""
    import path_contour_review as contour

    verify_receipt(data, "check" + mode)
    with tempfile.TemporaryDirectory() as temp:
        folder = Path(temp) / f"{host}-{mode}"
        folder.mkdir()
        for where in (data / mode, data / ("check" + mode)):
            for p in where.glob("*.json.gz"):
                if (
                    p.name == "rounding.json.gz"
                    and host == "theburrow"
                    and mode == "native"
                ):
                    p = data / "warmup.json.gz"
                    (folder / "rounding.json.gz").symlink_to(p)
                else:
                    (folder / p.name).symlink_to(p)
        if host == "fluffy" and mode == "native":
            for pattern in (
                "startup*.json.gz",
                "rounding-series-*.json.gz",
                "more-packed-*.json.gz",
            ):
                for path in data.glob(pattern):
                    (folder / path.name.removeprefix("more-")).symlink_to(path)
        return contour.probes(folder, binary, points, host, mode, combined=True)


def diagnostic(data, host, mode, current, measured, sample, totals):
    from path_contour_check import Trace, check_chart
    from path_contour_review import text
    from combined_check import markers

    name, common = host + "-" + mode, mode == "common"
    verify_receipt(data, mode)
    folder = data / mode
    audit = pc.document(folder / "audit-results.json")
    build = audit["build"]
    points = pc.document(folder / "path-sites.json")
    markers(points)
    binary = build["sha256"]
    receipt = pc.document(folder / "summary.json")
    require(
        receipt["sites"] == pc.sha(folder / "path-sites.json")
        and receipt["binary"] == binary
        and binary
        and binary != sample["build"]["sha256"]
        and receipt["flags"] == {k: build["flags"][k] for k in ("CXXFLAGS", "_CL_")},
        f"{name} identity",
    )
    require(
        pc.document(folder / "audit-source-hashes.json") == current,
        "stale instrumentation",
    )
    for item in (build, receipt):
        require(
            item["common"] is common and item["host"].lower() == HOST_INFO[host][1],
            name,
        )
    errors = pc.build_issues(audit, current, host, mode)
    checklist = pc.read(pc.ROOT / "AI Files/PUBLIC_API_COVERAGE.csv")
    required = pc.read(PREVIOUS / "required-timings.csv.gz")
    shapes = pc.read(PREVIOUS / "required-sweeps.csv.gz")
    guards = pc.document(folder / "guard-work.json")
    ranges = pc.document(folder / "range-work.json")
    division = pc.document(folder / "division-work.json")
    errors.extend(pc.guard_issues(guards, required))
    errors.extend(
        pc.range_issues(
            checklist, pc.reconstructed_rows(sample["rows"], common=common), ranges
        )
    )
    fallback = common and host in ("bill", "fred", "theburrow")
    if fallback:
        require(
            audit["driver"] == pc.sha(Path(__file__).with_name("path_common.py")),
            "common driver",
        )
    errors.extend(
        pc.fault_issues(
            pc.document(folder / "faults.json"), audit["observations"], fallback
        )
    )
    errors.extend(
        pc.differences(
            "division work",
            [
                (n, d)
                for n in (1, 7, *range(8, 24), 33, 65, 1025)
                for d in (False, True)
            ],
            [(r["size"], r["direct"]) for r in division],
        )
    )
    for row in division:
        require(
            row["values_match"]
            and (
                not row["direct"]
                or row["prefix"] + row["tail"] == row["size"]
                and (common or row["prefix"] == row["size"] // 8 * 8)
            ),
            "division prefix",
        )
    forms, replay, chart, boundary = [
        pc.document(folder / f"{label}.json.gz")
        for label in ("forms", "replay", "chart", "boundaries")
    ]
    errors.extend(pc.form_issues(forms, binary)[0])
    if common:
        errors.extend(
            pc.effect_issues(pc.document(data / "checkcommon/effects.json.gz"), build)[
                0
            ]
        )
    errors.extend(pc.replay_issues(shapes, replay, binary, measured, len(points)))
    errors.extend(
        pc.chart_issues(
            sample["rows"],
            chart,
            binary,
            pc.sha(data / f"samples-{mode}.json.gz"),
            len(points),
        )
    )
    errors.extend(pc.boundary_issues(boundary, binary, len(points)))
    require(not errors, (name, len(errors), errors[:4]))
    calls, counts, discarded = extended(data, host, mode, binary, points)
    counts["chart_additions"] = check_chart(chart["records"], Trace(points, host, mode))
    require(counts["chart_additions"] == 63, "contour coverage")
    prev = pc.document(PREVIOUS / "manifest.json")["profiles"][name]
    extra, subjects = combined_calls(
        data, host, mode, prev["diagnostic"], binary, points
    )
    counts.update(extra)
    calls.extend(subjects)
    calls.extend(
        dict(node=f'{r["node"]}#call-{i}', status=r["status"], markers=s["markers"])
        for r in forms["records"]
        for i, s in enumerate(r["subjects"])
    )
    for label, records, field in (
        ("guard-work", guards["records"], "marks"),
        ("range-work", ranges, "markers"),
        ("division-work", division, "markers"),
    ):
        calls.extend(
            dict(node=f"{label}.json#{i}", status="passed", markers=r[field])
            for i, r in enumerate(records)
        )
    for collection in (replay, chart, boundary):
        calls.extend(collection["records"])
    tests = load_tests(folder / "path-tests.json.gz")
    require(
        Counter(tests["results"].values()) == totals, "release versus diagnostic suite"
    )
    old_tests = text(PREVIOUS / "suite.txt.gz").splitlines()
    new_tests = [
        t
        for t in tests["results"]
        if t.startswith(
            ("tests/test_arg_columns.py::", "tests/test_clip_bound_flags.py::")
        )
    ]
    require(len(new_tests) == 590, "combined tests")
    errors.extend(pc.differences("suite", [*old_tests, *new_tests], tests["results"]))
    needed = text(PREVIOUS / "required-tests.txt.gz").splitlines()
    errors.extend(pc.public_issues(checklist, tests, needed, host=host)[0])
    errors.extend(pc.reviewed_link_issues(checklist, tests, sample["rows"]))
    require(not errors, (name, len(errors), errors[:4]))
    sites = list(pc.sites(pc.ROOT))
    require(len(sites) == 19324, "wrong site inventory")
    details = list(pc.coverage_rows(sites, points, tests, calls, common=common))
    issues, iterators = pc.broadcast_review(
        pc.ROOT, audit, tests["results"], sites, details, points
    )
    require(not issues, issues[:3])
    missing = {r["id"]: r["status"] for r in details if r["status"] not in CLOSED}
    return (
        dict(
            diagnostic=binary,
            release=sample["build"]["sha256"],
            tests=totals,
            controls=counts,
            broadcast=Counter(r["status"] for r in iterators),
            packed_replays=discarded,
            sites=Counter(r["status"] for r in details),
            open_sites=len(missing),
        ),
        details,
        missing,
    )


def supplementary(data, host):
    verify_receipt(data, "expanded")
    for mode in ("release", "native", "common"):

        def load(label):
            return pc.document(data / "expanded" / f"{label}-{mode}.json.gz")

        release_build = mode == "release"
        points = None if release_build else pc.document(data / mode / "path-sites.json")
        receipt = "built.json" if release_build else mode + "/summary.json"
        binary = pc.document(data / receipt)["binary"]
        frontier = load("frontier")
        review = Review(points, host, mode)
        calls = review.validate(frontier, binary, mode)
        require(not review.issues, review.issues)
        outcomes = [
            {k: v for k, v in r.items() if k not in ("markers", "work")}
            for r in frontier["records"]
        ]
        edges, edge_values = check_edges(load("edges"), points, host, mode, binary)
        routes, route_values = check_routes(load("routes"), points, host, mode, binary)
        observed = (
            outcomes,
            edge_values,
            route_values,
            frontier["helper"],
            load("failures")["helper"],
        )
        if release_build:
            reference = observed
            math = load("math")["records"]
            environment = load("env")["records"]
        require(observed == reference, f"{host} {mode} release mismatch")
        calls.extend(edges)
        calls.extend(routes)
        calls.extend(check_faults(load("failures"), points, host, mode, binary))
        calls.extend(check_limits(load("limits"), points, host, mode, binary))
        calls.extend(check_math(load("math"), points, host, mode, binary, math))
        calls.extend(
            check_environment(
                load("env"), points, host, mode, binary, frontier["helper"], environment
            )
        )
        outputs = pc.document(data / f"destinations{mode}.json.gz")
        if release_build:
            destination_reference = outputs["records"]
        calls.extend(check_destinations(outputs, binary, mode, destination_reference))
        if not release_build:
            require(len(calls) == 3276, "missing supplemental calls")
            yield mode, (points, calls)


def reconcile_sites(sites, before, points, calls, common):
    proof, guards = proof_regions(pc.ROOT, points, common)
    empty = dict(results={}, subjects={}, markers={})
    extra = pc.coverage_rows(sites, points, empty, calls, common=common)
    updates = []
    required = (r for r in sites if r["kind"] in ("guard", "loop"))
    for site, row, added in zip(required, before, extra, strict=True):
        require(site["id"] == row["id"] == added["id"], "site order")
        update = reconcile(site, row, added, proof, guards)
        if update:
            updates.append(update)
    return updates


def review(write=False):
    if write:
        BASE.mkdir(exist_ok=True)
    current = pc.source_hashes(pc.ROOT)
    require(
        fingerprint(current) == SOURCE
        and current == pc.document(ROOT / "expected.json"),
        "combined source mismatch",
    )
    sites = list(pc.sites(pc.ROOT))
    output_table(BASE / "required-sites.csv.gz", sites, write)
    output_table(BASE / "required-public.csv.gz", pc.public_review(), write)
    old = pc.document(PREVIOUS / "manifest.json")["profiles"]
    pending = defaultdict(dict)
    profiles, inputs = {}, {}
    for host in pc.HOSTS:
        data = ROOT / f"{host}-data"
        verify_receipt(data, "sweepdata")
        supplements = dict(supplementary(data, host))
        for mode in pc.MODES:
            name = host + "-" + mode
            tests, metrics, sample = release(data, host, mode, current)
            if mode == "native":
                measured = sweeps(data, sample["build"], sample["rows"])
                controls_release(data, host, sample["build"], current)
                combined_calls(
                    data,
                    host,
                    "release",
                    old[name]["release"],
                    sample["build"]["sha256"],
                    None,
                )
            info, rows, missing = diagnostic(
                data, host, mode, current, measured, sample, tests
            )
            updates = reconcile_sites(sites, rows, *supplements[mode], mode == "common")
            require({r["id"] for r in updates} == set(missing), "supplement scope")
            output_table(BASE / (name + "-sites.csv.gz"), rows, write)
            output_table(BASE / (name + "-supplement.csv.gz"), updates, write)
            remaining = 0
            for r in updates:
                if r["status"] not in CLOSED:
                    pending[r["id"]][name] = r["status"]
                    remaining += 1
            profiles[name] = dict(info, timings=metrics, remaining=remaining)
            print(name, remaining, "open sites after supplements", flush=True)
        for pattern in (
            "checkrelease.receipt",
            "checknative.receipt",
            "checkcommon.receipt",
            "expanded.receipt",
            "native.receipt",
            "common.receipt",
            "nativechart.receipt",
            "portable.receipt",
            "sweepdata.receipt",
            "proof*.json.gz",
            "destinations*.json.gz",
            "warmup.json.gz",
            "startup*.json.gz",
            "rounding-series-*.json.gz",
            "more-packed-*.json.gz",
        ):
            for path in data.glob(pattern):
                inputs[path.relative_to(ROOT).as_posix()] = pc.sha(path)
    require(
        len({r[k] for r in profiles.values() for k in ("release", "diagnostic")}) == 20,
        "build identities overlap",
    )
    opened = [
        dict(
            r,
            open_count=len(pending[r["id"]]),
            **{name: pending[r["id"]].get(name, "") for name in PROFILES},
        )
        for r in sites
        if r["id"] in pending
    ]
    require(len(opened) == len(pending), "unexpected sites")
    output_table(BASE / "open-paths.csv.gz", opened, write)
    output_table(BASE / "open-path-groups.csv", group_sites(opened), write)
    summary = dict(
        schema=1,
        source=SOURCE,
        open_sites=len(opened),
        open_everywhere=sum(row["open_count"] == 10 for row in opened),
        open_build_sites=sum(len(r) for r in pending.values()),
        profiles=profiles,
        inputs=inputs,
    )
    output_json(BASE / "manifest.json", summary, write)
    return summary


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--write", action="store_true")
    parser.add_argument("--strict", action="store_true")
    parser.add_argument("--timings", action="store_true")
    args = parser.parse_args()
    if args.timings:
        current = pc.source_hashes(ROOT / "source")
        require(fingerprint(current) == SOURCE, "combined source")
        for host in pc.HOSTS:
            data = ROOT / f"{host}-data"
            for mode in pc.MODES:
                counts, timings, sample = release(data, host, mode, current)
                if mode == "native":
                    verify_receipt(data, "sweepdata")
                    sweeps(data, sample["build"], sample["rows"])
                    controls_release(data, host, sample["build"], current)
                print(host, mode, counts, timings)
        return
    summary = review(args.write)
    print({k: v for k, v in summary.items() if isinstance(v, int)})
    if args.strict and summary["open_sites"]:
        raise SystemExit(1)


if __name__ == "__main__":
    main()
