"""Reconcile public call evidence with the pinned December contour ledger."""

import argparse
from collections import Counter, defaultdict
from pathlib import Path

from buffer_fault_check import check as check_failures
from edge_check import check as check_edges
from limit_check import check as check_limits
from math_check import check as check_math
from frontier_check import Review
from frontier_proofs import proof_regions
import path_contour_review as contour
import path_coverage as pc
from path_contour_check import SOURCE, fingerprint, require

BASE = contour.BASE.parent / "frontier-1223"
PIN = "cdb5c338c04c8f6eb7236c5065a9ebd21a658fc028d1be4288211d81b4e4b636"


def baseline():
    require(pc.sha(BASE / "baseline.json") == PIN, "changed contour checkpoint")
    for file, hash_ in pc.document(BASE / "baseline.json").items():
        require(pc.sha(contour.BASE / file) == hash_, f"changed contour file {file}")
    manifest = pc.document(contour.BASE / "manifest.json")
    require(
        fingerprint(pc.source_hashes(pc.ROOT)) == SOURCE == manifest["source"],
        "source drift",
    )
    require(not pc.source_issues(contour.BASE), "changed source inventory")
    for section, value in contour.inventory().items():
        require(manifest[section] == value, f"changed contour {section}")
    return manifest


def reconcile(site, original, extra, dead, guards):
    where = site["source"], int(site["line"])
    key = (*where, int(site["column"]))
    hit = int(original["entered"] or 0) + extra["entered"]
    miss = int(original["rejected"] or 0) + (extra["rejected"] or 0)
    reason = ""
    if where in dead:
        require(not hit and not miss, (site["id"], "observed excluded body"))
        reason = dead[where]
    elif key in guards:
        value, reason = guards[key]
        require(
            not (miss if value else hit), (site["id"], "fixed direction contradicted")
        )
        if not hit and not miss:
            reason = ""
    old = original["status"]
    if old in contour.CLOSED:
        if old in ("excluded by build", "inactive predicate"):
            require(not extra["entered"], (site["id"], "observed excluded path"))
        if old == "source proven":
            require(
                (not extra["entered"] or int(original["entered"] or 0))
                and (not extra["rejected"] or int(original["rejected"] or 0)),
                (site["id"], "prior proof contradicted"),
            )
        return None
    require(
        old in ("unentered", "taken only", "rejected only"),
        "unknown initial disposition",
    )
    if reason:
        status = "source proven"
    elif hit:
        status = (
            "body entered"
            if site["kind"] == "loop"
            else "both outcomes" if miss else "taken only"
        )
    else:
        status = "rejected only" if miss else "unentered"
    return dict(
        id=site["id"],
        before=old,
        status=status,
        proof=reason,
        entered=extra["entered"],
        rejected=extra["rejected"],
        entered_by=extra["entered_by"],
        rejected_by=extra["rejected_by"],
    )


def review(write=False):
    manifest = baseline()
    sites = pc.read(contour.BASE / "required-sites.csv.gz")
    initial = pc.read(contour.BASE / "open-paths.csv.gz")
    require(
        len(initial) == 1841
        and sum(int(r["open_count"]) == 10 for r in initial) == 500,
        "initial backlog",
    )
    all_sites = {r["id"]: r for r in sites}
    original_pending = {r["id"]: r for r in initial}
    pending = defaultdict(dict)
    details = []
    issues = []
    results = {}
    filenames = {}
    for host in pc.HOSTS:
        helper = None
        native_rows = None
        for mode in ("release", "native", "common"):
            name = host + "-" + mode
            profile = host + "-native" if mode == "release" else name
            binary = manifest["profiles"][profile][
                "release" if mode == "release" else "diagnostic"
            ]
            folder = contour.BASE / profile
            points = (
                pc.document(folder / "path-sites.json.gz")
                if mode != "release"
                else None
            )
            data_path = BASE / (name + ".json.gz")
            data = pc.document(data_path)
            filenames[data_path.name] = pc.sha(data_path)
            checker = Review(points, host, mode)
            calls = checker.validate(data, binary, mode)
            fault_path = BASE / f"failures-{name}.json.gz"
            fault_data = pc.document(fault_path)
            filenames[fault_path.name] = pc.sha(fault_path)
            if mode == "release":
                fault_helper = fault_data["helper"]
            require(
                fault_data["helper"] == fault_helper,
                "allocation fixture changed between profiles",
            )
            calls.extend(check_failures(fault_data, points, host, mode, binary))
            math_path = BASE / f"math-{name}.json.gz"
            filenames[math_path.name] = pc.sha(math_path)
            math_grid = pc.document(math_path)
            if mode == "release":
                reference_math = math_grid["records"]
            calls.extend(
                check_math(math_grid, points, host, mode, binary, reference_math)
            )
            limit_path = BASE / f"limits-{name}.json.gz"
            filenames[limit_path.name] = pc.sha(limit_path)
            limits = pc.document(limit_path)
            calls.extend(check_limits(limits, points, host, mode, binary))
            edge_path = BASE / f"edges-{name}.json.gz"
            filenames[edge_path.name] = pc.sha(edge_path)
            extra, outcomes = check_edges(
                pc.document(edge_path), points, host, mode, binary
            )
            if mode == "release":
                edge_release = outcomes
            require(
                outcomes == edge_release, f"{name} boundary calls differ from release"
            )
            calls.extend(extra)
            observations = [
                {k: v for k, v in row.items() if k not in ("markers", "work")}
                for row in data["records"]
            ]
            if mode == "release":
                helper = data["helper"]
                native_rows = observations
            require(
                data["helper"] == helper and observations == native_rows,
                f"{name} differs from release",
            )
            issues.extend(
                dict(profile=name, case=case, flag="FE_INVALID")
                for case in checker.issues
            )
            result = dict(
                binary=binary,
                calls=len(observations),
                boundary_calls=len(outcomes),
                error_controls=len(limits["records"]),
                math_calls=len(math_grid["records"]),
                allocation_controls=len(fault_data["records"]),
                routes=checker.routes,
                quiet_nan_flags=len(checker.issues),
            )
            results[name] = result
            if mode == "release":
                continue
            common = mode == "common"
            proof, guards = proof_regions(pc.ROOT, points, common)
            before = pc.read(folder / "site-review.csv.gz")
            empty = dict(results={}, subjects={}, markers={})
            new = pc.coverage_rows(sites, points, empty, calls, common=common)
            local = Counter()
            for original, extra in zip(before, new, strict=True):
                key = original["id"]
                require(extra["id"] == key, "misaligned supplemental ledger")
                row = reconcile(all_sites[key], original, extra, proof, guards)
                site = original_pending.get(key)
                if site is None:
                    require(original["status"] in contour.CLOSED, "missing open site")
                    continue
                require(bool(site[name]) == (row is not None), "wrong coverage state")
                if row is None:
                    continue
                require(site[name] == row["before"], "wrong initial status")
                if row["status"] not in contour.CLOSED:
                    pending[key][name] = row["status"]
                local[row["status"]] += 1
                details.append(dict(profile=name, **row))
            result["sites"] = local
            print(
                name,
                local["source proven"],
                "proven,",
                local["body entered"] + local["both outcomes"],
                "covered",
                flush=True,
            )
    opened = [
        dict(
            row,
            open_count=len(pending[row["id"]]),
            **{name: pending[row["id"]].get(name, "") for name in contour.PROFILES},
        )
        for row in sites
        if row["id"] in pending
    ]
    require(len(opened) == len(pending), "wrong backlog size")
    contour.output_table(BASE / "site-review.csv.gz", details, write)
    contour.output_table(BASE / "open-paths.csv.gz", opened, write)
    contour.output_table(
        BASE / "open-path-groups.csv", contour.group_sites(opened), write
    )
    contour.output_table(BASE / "flag-discrepancies.csv", issues, write)
    here = Path(__file__).parent
    tools = {
        p.name: pc.sha(p)
        for p in sorted([
            *here.glob("frontier_*"),
            here / "math_calls.py",
            here / "math_check.py",
            here / "limit_calls.py",
            here / "limit_check.py",
            here / "edge_calls.py",
            here / "edge_check.py",
            here / "buffer_faults.py",
            here / "buffer_faults.c",
            here / "buffer_fault_check.py",
        ])
        if p.suffix in (".py", ".c")
    }
    summary = dict(
        schema=1,
        source=SOURCE,
        baseline=PIN,
        profiles=results,
        inputs=filenames,
        tools=tools,
        open_sites=len(opened),
        closed_sites=len(initial) - len(opened),
        open_everywhere=sum(r["open_count"] == 10 for r in opened),
        open_build_sites=sum(r["open_count"] for r in opened),
        checked_build_sites=len(details),
        flag_discrepancies=len(issues),
    )
    contour.output_json(BASE / "manifest.json", summary, write)
    print({k: v for k, v in summary.items() if isinstance(v, int)})
    return summary


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--write", action="store_true")
    parser.add_argument("--strict", action="store_true")
    args = parser.parse_args()
    summary = review(args.write)
    if args.strict and (summary["open_sites"] or summary["flag_discrepancies"]):
        raise SystemExit(1)
