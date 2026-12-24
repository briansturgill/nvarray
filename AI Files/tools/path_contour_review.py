"""Verify the December contour release measurements and instrumented replays.

This cohort contains source marker builds. It has no compiler coverage profiles.
The older compiler audit has its own source manifest and stricter scope.
"""

import argparse
from collections import Counter, defaultdict
from hashlib import sha256
import gzip
import json
from pathlib import Path
import re
import tempfile

import path_coverage as pc
from benchmark_targets import report, triage_report
from path_bucket_check import check as check_buckets
from path_contour_check import (
    SOURCE,
    Trace,
    check_chart,
    check_edges,
    fingerprint,
    require,
)
from path_manifest import HOST_INFO
from path_inventory import write as write_csv
from path_report import compare, figures, summarize
from path_rounding_check import rounding_calls
from path_site_proofs import build_constants
from path_skips import controls
from path_unary_check import unary_issues
from path_workload_check import workload_issues
from path_zero_buffer import check as check_zero

BASE = pc.EVIDENCE.parent / "contour-1223"
PROFILES = [f"{h}-{m}" for h in pc.HOSTS for m in pc.MODES]
CLOSED = {
    "body entered",
    "both outcomes",
    "switch evaluated",
    "compiled",
    "inactive predicate",
    "excluded by build",
    "source proven",
}
VIEW_RESULTS = "979422e936725d5720b6baecbea8c37498b4cab9a3b649dc9b11ae5966261eec"


def text(path):
    return (
        gzip.decompress(path.read_bytes())
        .decode(errors="replace")
        .replace("\r\n", "\n")
    )


def sweep_measurements(folder, required, build):
    measured = {}
    for group in ("sweep", "extra", "irregular", "shape"):
        actual = pc.read(folder / f"{group}.csv.gz")
        errors = pc.sweep_issues(
            group, [x for x in required if x["sweep"] == group], actual
        )
        require(not errors, errors[:3])
        require(
            pc.document(folder / f"{group}.build.json") == build,
            f"{group} wrong timing build",
        )
        measured.update({
            (group, *k): row for k, row in zip(pc.keys(actual, pc.SWEEP_FIELDS), actual)
        })
    return measured


def native_checks(folder, host, build, current, samples, measured, checklist):
    suffix = HOST_INFO[host][0]
    docs = pc.ROOT / "AI Files"
    path = docs / "benchmarks" / f"CURRENT_BENCHMARK_{suffix}.csv"
    rows = pc.read(path)
    for label, render in (("TARGETS", report), ("TRIAGE", triage_report)):
        require(
            (docs / f"BENCHMARK_{label}_{suffix}.md").read_text() == render(path), label
        )
    chart = pc.ROOT / "benchmarks" / f"CURRENT_BENCHMARK_{suffix}.md"
    require(
        chart.read_text().splitlines()[2] == rows[0]["run_details"], "chart environment"
    )
    require(
        "512 seeded differential cases matched NumPy (seed 20261221)" in text(
            folder / "differential.log.gz"
        ),
        "differential cases",
    )
    require(
        f"Inventory matches {len(checklist)} entry and argument rows." in text(
            folder / "inventory.log.gz"
        ),
        "release inventory",
    )
    require(
        re.search(r"^24 passed in ", text(folder / "release-indexing.log.gz"), re.M),
        "release indexing tests",
    )
    view = pc.document(folder / "view.json.gz")
    require(
        view.pop("extension") == build["sha256"]
        and view["script"] == pc.sha(Path(__file__).with_name("numpy_view_controls.py"))
        and fingerprint(view) == VIEW_RESULTS,
        "view or reshape behavior changed",
    )
    problems = pc.skip_issues(
        pc.document(folder / "skip-controls.json"), build, current, controls()
    )
    problems.extend(pc.cast_issues(pc.document(folder / "cast.json.gz"), build))
    problems.extend(pc.payload_issues(pc.document(folder / "payload.json.gz"), build))
    problems.extend(pc.repeat_issues(folder, measured, build, samples))
    require(not problems, problems[:5])
    release = Trace(None, host, "release")
    require(
        check_edges(
            pc.document(folder / "release-edges.json.gz"), build["sha256"], release
        )
        == 131,
        "release edges",
    )
    require(
        check_buckets(
            pc.document(folder / "release-buckets.json.gz"),
            build["sha256"],
            host,
            "release",
        )
        == 64,
        "release buckets",
    )
    require(
        check_zero(
            pc.document(folder / "release-zero.json.gz"), build["sha256"], release
        )
        == 6,
        "release empty buffers",
    )
    return rows


def probes(folder, binary, points, host, mode, *, combined=False):
    name = folder.name
    common = mode == "common"

    def load(label):
        return pc.document(folder / f"{label}.json.gz")

    workers = None if common else load("workers")
    issues, routes, subjects = pc.dispatch_issues(
        load("dispatch"), binary, points, common, workers
    )
    counts = {"dispatch": len(subjects)}
    for label, check, args in [
        ("fallbacks", pc.fallback_issues, ()),
        ("storage", pc.storage_issues, ()),
        ("assembly", pc.assembly_issues, ()),
        ("reduction", pc.reduction_issues, (common,)),
        ("allocation", pc.allocation_issues, ()),
        ("bincount", pc.bincount_issues, (common,)),
        ("indexing", pc.indexing_issues, ()),
        ("asinh", pc.asinh_issues, ()),
        ("public_edges", pc.public_edge_issues, (common,)),
        ("workload_edges", workload_issues, (name,)),
        ("conversion", pc.conversion_issues, ()),
        ("unary_rows", unary_issues, ()),
    ]:
        errors, calls = check(load(label), binary, points, *args)
        issues.extend(errors)
        counts[label] = len(calls)
        subjects.extend(r for r in calls if not r["node"].endswith("-deferred]"))
    replays = []
    if combined and not common and host == "fluffy":
        from combined_check import workers
        jobs, totals = workers(folder, binary, points)
        subjects.extend(jobs)
        counts.update(totals)
    elif not common:
        flags = build_constants(pc.ROOT, {p["source"] for p in points}, points, False)
        # These are marker builds. The older LLVM replay belongs to its own
        # compiler manifest and is checked only by rounding_issues.
        for startup in ([False, True] if host == "fluffy" else [False]):
            errors, calls = rounding_calls(
                folder, binary, points, contour=True, startup=startup
            )
            issues.extend(errors)
            counts["rounding_start" if startup else "rounding"] = len(calls)
            subjects.extend(calls)
        labels = ["packed"]
        if host == "fluffy":
            labels.extend(f"packed-{n}" for n in range(1, 5))
        completed = Counter()
        for label in labels:
            sleeping = []
            errors, _, calls, repeated = pc.packed_issues(
                load(label),
                binary,
                points,
                flags,
                sleeping=sleeping if len(labels) > 1 else None,
            )
            issues.extend(errors)
            counts[label] = len(calls)
            counts[label + "-sleeping"] = len(sleeping)
            replays.extend(repeated)
            for call in calls:
                call["node"] = call["node"].replace("packed.json", label + ".json")
            subjects.extend(calls)
            completed.update(i for i in range(44) if i not in sleeping)
        # Even a cold call's exact slot needs two independent completed jobs.
        if len(labels) > 1:
            require(
                not replays and all(completed[i] >= 2 for i in range(44)),
                "missing independent packed jobs",
            )
    require(not issues, (name, issues[:5]))
    trace = Trace(points, host, mode)
    edges, buckets = load("edges"), load("buckets")
    zero = load("zero")
    counts["zero"] = check_zero(zero, binary, trace)
    require(counts["zero"] == 6, "missing empty buffers")
    subjects.extend(
        dict(node="zero#" + r["case"], status="passed", markers=r["markers"])
        for r in zero["records"]
    )
    counts["edges"] = check_edges(edges, binary, trace)
    counts["buckets"] = check_buckets(buckets, binary, host, mode, points)
    require((counts["edges"], counts["buckets"]) == (131, 64), "incomplete controls")
    for row in edges["records"]:
        subjects.append(
            dict(node="edges#" + row["case"], status="passed", markers=row["markers"])
        )
    for i, row in enumerate(buckets["rows"]):
        subjects.append(
            dict(node=f"buckets#{i}", status="passed", markers=row["markers"])
        )
    return subjects, counts, replays


class Subjects:
    """Iterate each subject list without holding half a GB of JSON text in RAM.

    Both instrumentation drivers write a JSON object ending in "subjects".
    Read it again for the coverage pass. Decoding one node at a time bounds
    memory consumption by the largest single list of calls.
    """

    def __init__(self, path, offset):
        self.path = path
        self.offset = offset

    def items(self):
        decoder = json.JSONDecoder()
        with gzip.open(self.path, "rt", encoding="ascii") as stream:
            stream.seek(self.offset)
            chunk = stream.read(1 << 20)
            seen = set()
            if chunk == "}}":
                return
            while True:
                offset = 0
                while True:
                    try:
                        node, i = decoder.raw_decode(chunk, offset)
                        calls, j = decoder.raw_decode(chunk, i + 2)
                    except json.JSONDecodeError:
                        break
                    if j + 2 > len(chunk):
                        break
                    require(
                        type(node) is str
                        and chunk[i : i + 2] == ": "
                        and isinstance(calls, list),
                        "unexpected subject record",
                    )
                    require(node not in seen, "duplicate subject node")
                    seen.add(node)
                    yield node, calls
                    if chunk[j : j + 2] == "}}":
                        require(
                            j + 2 == len(chunk) and not stream.read(1),
                            "trailing subject data",
                        )
                        return
                    require(chunk[j : j + 2] == ", ", "missing subject delimiter")
                    offset = j + 2
                more = stream.read(max(1 << 20, len(chunk) - offset))
                require(more, "truncated subjects")
                chunk = chunk[offset:] + more


def load_tests(path):
    # The audited drivers use json.dump's default escaping and separators.
    delimiter = b', "subjects": {'
    data = bytearray()
    with gzip.open(path) as stream:
        while block := stream.read(1 << 20):
            start = max(0, len(data) - len(delimiter) + 1)
            data.extend(block)
            index = data.find(delimiter, start)
            if index >= 0:
                del data[index:]
                data.extend(b"}")
                tests = json.loads(data)
                require(set(tests) == {"results", "markers"}, "wrong suite sections")
                tests["subjects"] = Subjects(path, index + len(delimiter))
                return tests
    raise ValueError("missing subjects")


def profile(name, current):
    host, mode = name.split("-")
    common = mode == "common"
    folder = BASE / name

    def load(label):
        return pc.document(folder / f"{label}.json.gz")

    audit, release, points = load("audit-results"), load("samples"), load("path-sites")
    samples, build = release["rows"], release["build"]
    binary = audit["build"]["sha256"]
    require(
        binary and build["sha256"] and binary != build["sha256"],
        "mixed timing and diagnostic builds",
    )
    receipt = pc.document(folder / "receipt.json")
    for record in (receipt, build, audit["build"]):
        require(
            record["common"] is common and record["host"].lower() == HOST_INFO[host][1],
            "wrong profile or host",
        )
    require(
        receipt["binary"] == binary
        and receipt["flags"] == {
            key: audit["build"]["flags"][key] for key in ("CXXFLAGS", "_CL_")
        }
        and receipt["sites"]
        == sha256(
            gzip.decompress((folder / "path-sites.json.gz").read_bytes())
        ).hexdigest(),
        "wrong trace receipt",
    )
    require(
        build["sources"] == {
            k: v for k, v in current.items() if k.startswith("nvarray/")
        },
        "wrong release sources",
    )
    errors = pc.build_issues(audit, current, host, mode)
    checklist = pc.read(pc.ROOT / "AI Files/PUBLIC_API_COVERAGE.csv")
    required = pc.read(BASE / "required-timings.csv.gz")
    sweeps = pc.read(BASE / "required-sweeps.csv.gz")
    native = BASE / f"{host}-native"
    measured = sweep_measurements(
        native, sweeps, pc.document(native / "samples.json.gz")["build"]
    )
    rows = (
        pc.reconstructed_rows(samples, common=True)
        if common
        else native_checks(folder, host, build, current, samples, measured, checklist)
    )
    for row in rows:
        row["paired"] = str(bool(row["numpy_ns"]))
    fields = ["operation", "inputs", "output_reuse", "paired"]
    errors.extend(
        pc.differences("chart", pc.keys(required, fields), pc.keys(rows, fields))
    )
    errors.extend(pc.timing_issues(rows, samples, common=common))
    metrics = list(compare(figures(rows, host), host, {}))
    additions = [
        r
        for r in metrics
        if r["operation"].startswith("Contour:") or "readonly_view" in r["operation"]
    ]
    require(
        (len(rows), len(metrics), len(additions)) == (5045, 5042, 63), "chart totals"
    )
    guards = pc.document(folder / "guard-work.json")
    ranges = pc.document(folder / "range-work.json")
    divisions = pc.document(folder / "division-work.json")
    errors.extend(pc.guard_issues(guards, required))
    errors.extend(pc.range_issues(checklist, rows, ranges))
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
            [(r["size"], r["direct"]) for r in divisions],
        )
    )
    for r in divisions:
        require(
            r["values_match"]
            and (
                not r["direct"]
                or (
                    r["prefix"] + r["tail"] == r["size"]
                    and (common or r["prefix"] == r["size"] // 8 * 8)
                )
            ),
            "division prefix and tail",
        )
    forms = load("forms")
    errors.extend(pc.form_issues(forms, binary)[0])
    errors.extend(
        pc.effect_issues(load("effects"), audit["build"] if common else build)[0]
    )
    replay, chart, boundaries = load("replay"), load("chart"), load("boundaries")
    errors.extend(pc.replay_issues(sweeps, replay, binary, measured, len(points)))
    errors.extend(
        pc.chart_issues(
            samples, chart, binary, pc.sha(folder / "samples.json.gz"), len(points)
        )
    )
    errors.extend(pc.boundary_issues(boundaries, binary, len(points)))
    require(not errors, (name, len(errors), errors[:6]))
    subjects, counts, replays = probes(folder, binary, points, host, mode)
    counts["chart_additions"] = check_chart(chart["records"], Trace(points, host, mode))
    require(counts["chart_additions"] == len(additions), "missing contour call")
    subjects.extend(
        dict(node=f'{r["node"]}#call-{i}', status=r["status"], markers=s["markers"])
        for r in forms["records"]
        for i, s in enumerate(r["subjects"])
    )
    for label, records, field in (
        ("guard-work", guards["records"], "marks"),
        ("range-work", ranges, "markers"),
        ("division-work", divisions, "markers"),
    ):
        subjects.extend(
            dict(node=f"{label}.json#{i}", status="passed", markers=r[field])
            for i, r in enumerate(records)
        )
    for data in (replay, chart, boundaries):
        subjects.extend(data["records"])
    tests = load_tests(folder / "path-tests.json.gz")
    outcomes = Counter(tests["results"].values())
    require(not set(outcomes) - {"passed", "skipped"}, "failed functional test")
    errors.extend(
        pc.differences(
            "suite", text(BASE / "suite.txt.gz").splitlines(), tests["results"]
        )
    )
    required_tests = text(BASE / "required-tests.txt.gz").splitlines()
    errors.extend(pc.public_issues(checklist, tests, required_tests, host=host)[0])
    errors.extend(pc.reviewed_link_issues(checklist, tests, samples))
    functional = text(folder / ("common.log.gz" if common else "pytest.log.gz"))
    benchmark = functional if common else text(folder / "full.log.gz")
    errors.extend(pc.suite_issues(functional, benchmark, outcomes, samples))
    require(not errors, (name, len(errors), errors[:6]))
    sites = pc.read(BASE / "required-sites.csv.gz")
    details = list(pc.coverage_rows(sites, points, tests, subjects, common=common))
    errors, iterators = pc.broadcast_review(
        pc.ROOT, audit, tests["results"], sites, details, points
    )
    require(not errors, errors[:5])
    unresolved = {r["id"]: r["status"] for r in details if r["status"] not in CLOSED}
    result = dict(
        release=build["sha256"],
        diagnostic=binary,
        tests=outcomes,
        chart=len(rows),
        timings=summarize("all", metrics),
        new=summarize("new", additions),
        controls=counts,
        sweeps=len(replay["records"]),
        boundaries=len(boundaries["records"]),
        forms=len(forms["records"]),
        broadcast=Counter(r["status"] for r in iterators),
        packed_replays=replays,
        sites=Counter(r["status"] for r in details),
        open_sites=len(unresolved),
    )
    return result, details, iterators, unresolved, tests["results"]


def inventory():
    """Bind the receipts to their probes, checker, and published native charts."""
    tools = Path(__file__).parent
    paths = [*tools.glob("path_*.py"), tools / "numpy_view_controls.py"]
    for suffix, _, _ in HOST_INFO.values():
        paths.extend([
            pc.ROOT / f"benchmarks/CURRENT_BENCHMARK_{suffix}.md",
            pc.ROOT / f"AI Files/benchmarks/CURRENT_BENCHMARK_{suffix}.csv",
            pc.ROOT / f"AI Files/BENCHMARK_TRIAGE_{suffix}.md",
            pc.ROOT / f"AI Files/BENCHMARK_TARGETS_{suffix}.md",
        ])
    files = {
        p.relative_to(BASE).as_posix(): pc.sha(p)
        for p in sorted(BASE.rglob("*"))
        if p.is_file()
        and p.name not in (
            "manifest.json",
            "README.md",
            "site-review.csv.gz",
            "broadcast-review.csv.gz",
            "open-paths.csv.gz",
            "open-path-groups.csv",
            "native-contours.csv",
            "summary.json",
        )
    }
    return {
        "inputs": files,
        "references": {
            p.relative_to(pc.ROOT).as_posix(): pc.sha(p) for p in sorted(paths)
        },
    }


def output_table(path, rows, write):
    if write:
        save = pc.save_rows if path.suffix == ".gz" else write_csv
        save(path, rows)
    require(
        pc.read(path)
        == [{k: "" if v is None else str(v) for k, v in row.items()} for row in rows],
        f"inconsistent derived table {path.name}",
    )


def output_json(path, data, write):
    if write:
        path.write_text(json.dumps(data, indent=2, sort_keys=True) + "\n")
    require(pc.document(path) == data, f"inconsistent {path}")


def rechecks():
    """Rebuild Fluffy's median reports from each backend's original timings."""
    folder = BASE / "fluffy-native"
    directory = folder / "rechecks"
    timed = pc.document(folder / "samples.json.gz")["build"]
    with tempfile.TemporaryDirectory() as temp:
        paths = [
            pc.ROOT / "AI Files/benchmarks/CURRENT_BENCHMARK_aarch64_linux_fluffy.csv"
        ]
        for i in (2, 3):
            run = pc.document(directory / f"{i}.json.gz")
            # The two repeat checkouts isolate their output paths.
            fields = (
                "host",
                "machine",
                "system",
                "common",
                "sha256",
                "sources",
                "flags",
                "numpy",
                "cython",
                "python",
                "vector_math",
            )
            require(
                all(run["build"][k] == timed[k] for k in fields),
                "different recheck build",
            )
            path = Path(temp) / f"{i}.csv"
            path.write_bytes(gzip.decompress((directory / f"{i}.csv.gz").read_bytes()))
            issues = pc.timing_issues(pc.read(path), run["rows"])
            require(not issues, issues[:2])
            require(
                "Chart saved" in text(directory / f"{i}.log.gz"), "incomplete repeat"
            )
            paths.append(path)
        for label, render in (("targets", report), ("triage", triage_report)):
            require(
                (directory / f"median-{label}.md").read_text()
                == render(paths[0], paths),
                "changed median " + label,
            )


def added_rows():
    """Join the new cases by their exact operation and input descriptions."""
    output = {}
    for host, (suffix, _, _) in HOST_INFO.items():
        rows = pc.read(pc.ROOT / f"AI Files/benchmarks/CURRENT_BENCHMARK_{suffix}.csv")
        for r in compare(figures(rows, host), host, {}):
            operation = r["operation"]
            if not (operation.startswith("Contour:") or "readonly_view" in operation):
                continue
            key = operation, r["inputs"]
            row = output.setdefault(
                key, dict(operation=operation, inputs=key[1], misses=0)
            )
            row["misses"] += r["below_target"]
            row[host] = round(r["ratio"], 6)
    require(
        len(output) == 63
        and all(HOST_INFO.keys() <= r.keys() for r in output.values()),
        "different contour case sets",
    )
    return sorted(
        output.values(), key=lambda r: (-r["misses"], r["operation"], r["inputs"])
    )


def group_sites(opened):
    fields = ("family", "source", "owner", "kind")
    counts = defaultdict(Counter)
    for row in opened:
        group = counts[tuple(row[k] for k in fields)]
        group["open"] += 1
        group["all_unresolved"] += row["open_count"] == len(PROFILES)
        for name in PROFILES:
            group[name] += bool(row[name])
    groups = [dict(zip(fields, key), **count) for key, count in counts.items()]
    return sorted(
        groups,
        key=lambda r: (-r["all_unresolved"], -r["open"], r["source"], r["owner"]),
    )


def review(write=False):
    current = pc.source_hashes(pc.ROOT)
    require(fingerprint(current) == SOURCE, "source, fixture or instrumentation drift")
    errors = pc.source_issues(BASE)
    require(not errors, errors[:3])
    source = pc.read(BASE / "required-sites.csv.gz")
    counts = Counter(r["kind"] for r in source)
    require(
        counts["guard"] == 10030
        and counts["loop"] == 2928
        and not any(r["family"] == "unclassified" for r in source),
        "site inventory",
    )
    rechecks()
    manifest = BASE / "manifest.json"
    receipts = inventory()
    if not write:
        saved = pc.document(manifest)
        for key, files in receipts.items():
            prior = saved[key]
            changed = [
                f for f in files.keys() | prior.keys() if files.get(f) != prior.get(f)
            ]
            require(not changed, f"{key} changed {sorted(changed)[:5]}")
    outcomes = defaultdict(Counter)
    pending = defaultdict(dict)
    results = {}
    for name in PROFILES:
        result, details, iterators, unresolved, tests = profile(name, current)
        for node, status in tests.items():
            outcomes[node][status] += 1
        for site, status in unresolved.items():
            pending[site][name] = status
        folder = BASE / name
        output_table(folder / "site-review.csv.gz", details, write)
        output_table(folder / "broadcast-review.csv.gz", iterators, write)
        output_json(folder / "summary.json", result, write)
        results[name] = result
        print(
            name,
            result["tests"]["passed"],
            "passed,",
            result["tests"]["skipped"],
            "skipped,",
            result["timings"]["below_target"],
            "misses,",
            len(unresolved),
            "open sites",
            flush=True,
        )
    require(
        len({r[k] for r in results.values() for k in ("release", "diagnostic")})
        == 2 * len(PROFILES),
        "reused release or diagnostic binary",
    )
    skip_controls = controls()
    untested = {node for node, status in outcomes.items() if not status["passed"]}
    require(untested == set(skip_controls), "unreviewed or changed all-build skips")
    for node in untested:
        if "[True-shape" in node:
            require(
                outcomes[node.replace("[True-shape", "[False-shape")]["passed"]
                == len(PROFILES),
                f"missing skip control for {node}",
            )
    opened = [
        dict(
            row,
            open_count=len(pending[row["id"]]),
            **{name: pending[row["id"]].get(name, "") for name in PROFILES},
        )
        for row in source
        if row["id"] in pending
    ]
    require(len(opened) == len(pending), "unknown or duplicate open site")
    output_table(BASE / "open-paths.csv.gz", opened, write)
    output_table(BASE / "open-path-groups.csv", group_sites(opened), write)
    output_table(BASE / "native-contours.csv", added_rows(), write)
    summary = dict(
        schema=1,
        source=SOURCE,
        profiles=results,
        open_sites=len(pending),
        open_everywhere=sum(len(v) == len(PROFILES) for v in pending.values()),
        reviewed_skips=len(untested),
        **receipts,
    )
    require(inventory() == receipts, "evidence changed during review")
    output_json(manifest, summary, write)
    print(
        len(PROFILES),
        "profiles,",
        len(receipts["inputs"]),
        "inputs,",
        len(pending),
        "open on at least one profile,",
        summary["open_everywhere"],
        "open everywhere",
    )
    return len(pending) + sum(
        r["broadcast"].get("open", 0) + len(r["packed_replays"])
        for r in results.values()
    )


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument(
        "--write",
        action="store_true",
        help="regenerate review tables and manifest from collected files",
    )
    parser.add_argument(
        "--allow-open",
        action="store_true",
        help="allow reported coverage gaps after integrity checks",
    )
    args = parser.parse_args()
    remaining = review(args.write)
    if remaining and not args.allow_open:
        raise SystemExit("Contour coverage remains open.")


if __name__ == "__main__":
    main()
