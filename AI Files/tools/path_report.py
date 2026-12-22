"""Derive case ledgers from a validated path-coverage manifest."""
import argparse
import csv
from collections import Counter, defaultdict
from pathlib import Path
import json
import tempfile

from path_coverage import HOSTS, MODES, SWEEP_FIELDS, read, document, report_rows, save_rows
from benchmark_targets import target, triage_ignored
from benchmarks.vectorization_audit import width_transition_review


def key(row):
    return row["operation"], row["inputs"]


def figures(rows, host):
    return {key(r): r for r in rows if r["numpy_ns"]}


def compare(records, host, baseline):
    for k, row in records.items():
        previous = baseline.get(k)
        ratio = float(row["numpy_over_nvarray"])
        required, rule = target(*k, windows_intel=host == "bill")
        ignored = triage_ignored(*k, row["math_mode"] == "scalar default")
        yield dict(operation=k[0], inputs=k[1], numpy_ns=row["numpy_ns"], nvarray_ns=row["nvarray_ns"],
                   ratio=ratio, target=required, rule=rule, ignored=ignored,
                   below_target=ratio < required, eligible=ratio < required and not ignored,
                   below_numpy=ratio < 1, below_two=ratio < 2, added=previous is None,
                   previous_ns=previous["nvarray_ns"] if previous else "",
                   change=float(row["nvarray_ns"])/float(previous["nvarray_ns"])-1 if previous else "")


def summarize(title, items):
    return dict(cohort=title, paired=len(items), **{k: sum(r[k] for r in items)
                for k in ("below_target", "eligible", "below_numpy", "below_two")})


def sweep_summary(folder):
    result = {}
    transitions, all_rows = [], []
    repeats = {tuple(r[k] for k in SWEEP_FIELDS): r["ratio"] for r in read(folder/"repeat.csv.gz")}
    for r in document(folder/"repeat-power.json.gz")["power"]:
        repeats[tuple(map(str, r["params"]))] = r["ratio"]
    for group in ("sweep", "extra", "irregular", "shape"):
        rows = read(folder/(group + ".csv.gz"))
        with tempfile.TemporaryDirectory() as directory:
            import gzip
            source = Path(directory)/"input.csv"
            source.write_bytes(gzip.decompress((folder/(group + ".csv.gz")).read_bytes()))
            output = source.with_name("ranked.csv")
            width_transition_review(source, output)
            transitions.extend(dict(sweep=group, **r) for r in read(output))
        counts = Counter()
        for row in rows:
            ratio = float(row["ratio"])
            n = int(row["rows"]) * int(row["width"])
            rerun = repeats.get(tuple(row[k] for k in SWEEP_FIELDS))
            counts["required"] += 1
            counts["below_three"] += ratio < 3
            counts["below_two"] += ratio < 2
            counts["below_numpy"] += ratio < 1
            counts["below_target"] += ratio < float(row["target"])
            counts["repeat_below_numpy"] += rerun is not None and float(rerun) < 1
            counts["layout_differs"] += row["output_layout_matches"] != "True"
            all_rows.append(dict(sweep=group, **{k:v for k,v in row.items() if not k.endswith("_seconds")},
                                 native_ns_per_input=float(row["native_ns"])/n,
                                 numpy_ns_per_input=float(row["numpy_ns"])/n, repeat_ratio=rerun or ""))
        result[group] = dict(counts)
    return result, all_rows, transitions


def allocations(folder):
    for row in document(folder/"replay.json.gz")["records"]:
        mode = row["case"][-1]
        work = row["work"]
        if work[30] > int(not mode.endswith("reuse")):
            yield dict(node=row["node"], allocations=work[30], bytes=work[31],
                       gets=work[32], sets=work[33],
                       dtype=row["result"]["dtype"], shape=row["result"]["shape"])


def test_outcomes(profiles):
    """Count each parameterized test once, retaining missing and skipped hosts."""
    nodes = sorted(set().union(*(results.keys() for results in profiles.values())))
    for node in nodes:
        outcomes = {name: results.get(node, "missing") for name, results in profiles.items()}
        yield dict(test=node, passed=sum(s == "passed" for s in outcomes.values()),
                   skipped=sum(s == "skipped" for s in outcomes.values()),
                   missing=sum(s == "missing" for s in outcomes.values()), **outcomes)


def test_summary(directory, mode, profiles):
    """Write the host-by-test matrix and a short table for the presentation."""
    nodes = list(test_outcomes(profiles))
    save_rows(directory / f"{mode}-test-matrix.csv.gz", nodes)
    modules = defaultdict(list)
    for row in nodes:
        modules[row["test"].split("::", 1)[0]].append(row)

    def summary(name, group):
        return dict(module=name, unique=len(group),
                    all_hosts=sum(r["passed"] == len(profiles) for r in group),
                    some_hosts=sum(0 < r["passed"] < len(profiles) for r in group),
                    never_passed=sum(r["passed"] == 0 for r in group),
                    absent=sum(r["missing"] for r in group),
                    passed=sum(r["passed"] for r in group),
                    skipped=sum(r["skipped"] for r in group))

    totals = [summary(name, group) for name, group in sorted(modules.items())]
    totals.append(summary("TOTAL", nodes))
    with (directory / f"{mode}-test-summary.csv").open("w", newline="") as output:
        writer = csv.DictWriter(output, fieldnames=list(totals[0]), lineterminator="\n")
        writer.writeheader()
        writer.writerows(totals)
    print(mode, totals[-1])


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--manifest", type=Path, required=True)
    args = parser.parse_args()
    run = document(args.manifest)
    base = args.manifest.resolve().parent
    derived = base / "review"
    derived.mkdir(exist_ok=True)
    cohorts, sweeps, families = [], [], []
    outcomes = defaultdict(dict)
    for host in HOSTS:
        previous = figures(read(base.parent/"continued-pattern"/f"{host}-full-final.csv"), host)
        for mode in MODES:
            build = f"{host}-{mode}"
            folder = base / build
            outcomes[mode][host] = document(folder / "path-tests.json.gz")["results"]
            rows = figures(report_rows(folder, mode, run["profiles"][build]), host)
            items = list(compare(rows, host, previous if mode == "native" else {}))
            save_rows(derived / f"{build}-timings.csv.gz", items)
            if mode == "native":
                assert all(k in rows for k in previous)
                for label, data in (("before", list(compare(previous, host, previous))),
                                    ("unchanged", [r for r in items if not r["added"]]),
                                    ("added", [r for r in items if r["added"]])):
                    cohorts.append(dict(build=build, **summarize(label, data)))
                summary, case_rows, jumps = sweep_summary(folder)
                save_rows(derived/f"{host}-widths.csv.gz", jumps)
                save_rows(derived/f"{host}-sweeps.csv.gz", case_rows)
                sweeps.extend(dict(host=host, group=key, **values) for key, values in summary.items())
            cohorts.append(dict(build=build, **summarize("all", items)))
            save_rows(derived/f"{build}-allocations.csv.gz", allocations(folder))
            totals = defaultdict(Counter)
            for row in read(folder/"site-review.csv.gz"):
                totals[row["family"], row["kind"]][row["status"]] += 1
            for (family, kind), counts in sorted(totals.items()):
                reviewed = sum(counts[s] for s in ("both outcomes", "body entered", "switch evaluated", "compiled",
                                                  "inactive predicate", "excluded by build", "source proven"))
                families.append(dict(build=build, family=family, kind=kind, required=sum(counts.values()),
                                     unverified=sum(counts.values())-reviewed, **{key: counts[key] for key in
                                     ("both outcomes", "body entered", "switch evaluated", "compiled", "inactive predicate",
                                      "excluded by build", "source proven", "taken only", "rejected only", "unentered", "unmapped")}))
    for mode, profiles in outcomes.items():
        test_summary(derived, mode, profiles)
    for name, rows in (("cohorts", cohorts), ("sweeps", sweeps), ("families", families)):
        with (derived/f"{name}.csv").open("w", newline="") as out:
            writer = csv.DictWriter(out, fieldnames=list(rows[0]), lineterminator="\n")
            writer.writeheader()
            writer.writerows(rows)
    print(json.dumps([r for r in cohorts if r['cohort']=='all'], indent=2))


if __name__ == "__main__":
    main()
