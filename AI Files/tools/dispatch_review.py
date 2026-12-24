"""Check unreachable template instantiations against each build's complete counter inventory."""

import argparse
from collections import Counter
from pathlib import Path
from tempfile import TemporaryDirectory

import contour_profile
import contour_snapshot
import dispatch_templates as rules
from combined_compiler import BASE as COMPILED, DIAGNOSTIC, RAW
from combined_check import SOURCE, MARKERS
from destination_review import ORIGINAL, ORIGINAL_MARKERS
import path_build_routes as routes
from path_contour_check import SOURCE as PRIOR_SOURCE, fingerprint, require
from path_contour_review import PROFILES, output_json, output_table
import path_coverage as pc
from path_inventory import sources
from scope_review import BASE as SCOPES, ORIGINAL as PRIOR_COMPILER
import supplement_counts
from template_review import OPEN

BASE = COMPILED.parent / "dispatch-1224"


def check_source(current):
    if current:
        files = {p.relative_to(pc.ROOT).as_posix() for p in sources(pc.ROOT)}
        require(routes.reviewed(pc.ROOT, files), "changed native callers")
        require(fingerprint(pc.source_hashes(pc.ROOT)) == SOURCE, "source mismatch")
        return SOURCE
    with TemporaryDirectory() as directory:
        root = Path(directory)
        contour_snapshot.restore(root)
        require(fingerprint(pc.source_hashes(root)) == PRIOR_SOURCE, "contour mismatch")
    require(
        pc.sha(PRIOR_COMPILER / "reviewed-functions.csv.gz")
        == "8bc8648799f0355da4d048306e1e46d4d20d7d4b5f8151eed50b59d037c8f4d9"
        and pc.sha(PRIOR_COMPILER / "manifest.json")
        == "bf143ba43f8c7dd67b4e8ca4db84ff7f2f45c1672b475e68ed66c44590485941",
        "contour compiler input",
    )
    return PRIOR_SOURCE


def exclusions(functions, flags, extra, windows):
    positive = {i for i, row in enumerate(functions, 1) if int(row["calls"]) > 0}
    seen = positive | extra
    proofs = rules.visitors(functions, seen) if windows else {}
    for i, row in enumerate(functions, 1):
        reason = rules.reason(row["function"], flags)
        if reason:
            require(i not in proofs, "overlapping proofs")
            proofs[i] = reason
    require(
        not seen.intersection(proofs),
        ("observed exclusion", sorted(seen.intersection(proofs))),
    )
    return proofs


def profile(name, current, info, prior, scope):
    host, mode = name.split("-")
    folder = RAW if current else pc.ROOT / "build/audit-frontier-1223"
    folder /= host + "-data"
    path = folder / mode / "path-sites.json"
    csv = folder / mode / "native-coverage/native-functions.csv"
    for file in (path, csv):
        require(
            pc.sha(file) == info["inputs"][file.relative_to(folder).as_posix()],
            ("changed input", file),
        )
    source = DIAGNOSTIC if current else ORIGINAL
    points = pc.document(path)
    require(
        points == pc.document(source / name / "path-sites.json.gz"),
        "compiler map differs",
    )
    require(
        fingerprint([{k: v for k, v in p.items() if k != "selected"} for p in points])
        == (MARKERS if current else ORIGINAL_MARKERS),
        "changed markers",
    )
    functions = pc.read(csv)
    require(
        len(functions) == info["functions"]
        and all(int(r["calls"]) >= 0 for r in functions),
        "invalid inventory",
    )
    rows = {int(r["record"]): r for r in prior}
    require(
        len(rows) == len(prior) == info["zero"]
        and {i for i, r in enumerate(functions, 1) if int(r["calls"]) == 0}
        == set(rows),
        "changed zero set",
    )
    extra = set()
    controls = {}
    if current:
        for i, r in rows.items():
            if any(int(r[g] or 0) for g in ("supplements", "modes", "formats")):
                extra.add(i)
            require(
                (i in extra and r["original"] in OPEN)
                == (r["status"] == "supplement observed"),
                "supplement mismatch",
            )
    else:
        raw, cases = supplement_counts.check_inputs(host, mode, info, "shared")
        require(cases == 4791, "incomplete shared control set")
        if host == "theburrow":
            require(
                pc.sha(csv.parent / "demangled.json")
                == info["inputs"][mode + "/native-coverage/demangled.json"],
                "wrong demangling",
            )
        counts = supplement_counts.align(
            [supplement_counts.key(r, host) for r in functions],
            supplement_counts.additional(
                raw, host, csv.parent, len(contour_profile.DRIVERS)
            ),
        )
        controls = dict(cases=cases, receipt=pc.sha(raw / "receipt.json"))
        extra = {i for i, count in enumerate(counts, 1) if count}
        for i in extra.intersection(rows):
            require(
                rows[i]["status"]
                not in ("excluded by source", "no static instructions"),
                ("contradictory observation", name, i),
            )
        for s in scope:
            i = int(s["record"])
            require(
                s["profile"] == name
                and rows[i]["status"] in OPEN
                and s["function"] == rows[i]["function"]
                and s["status"] == "generated closure support",
                "mismatched scope",
            )
            rows[i] = dict(rows[i], status=s["status"])
    flags = rules.selectors(points, current)
    proofs = exclusions(functions, flags, extra, host in ("bill", "fred"))
    entries = []
    for i, r in sorted(rows.items()):
        symbol = functions[i - 1]["function"]
        require(
            r["function"] == symbol and r.get("profile", name) == name,
            "wrong counter identity",
        )
        if r["status"] not in OPEN:
            continue
        entries.append(
            dict(
                record=i,
                function=symbol,
                previous=r["status"],
                **({} if current else dict(shared=counts[i - 1])),
                status=(
                    "excluded by callers"
                    if i in proofs
                    else ("supplement observed" if i in extra else r["status"])
                ),
                evidence=proofs.get(i, ""),
            )
        )
    reviewed = sum(r["status"] == "excluded by callers" for r in entries)
    observed = sum(r["status"] == "supplement observed" for r in entries)
    result = dict(
        **controls,
        observed=observed,
        binary=info["binary"],
        counters=pc.sha(csv),
        directives=pc.sha(path),
        previous=len(entries),
        reviewed=reviewed,
        remaining=len(entries) - reviewed - observed,
        decisions=Counter(r["status"] for r in entries),
    )
    return entries, result


def review(current, write, names=None):
    source = check_source(current)
    label = "combined" if current else "contour"
    dest = BASE / label
    if write:
        dest.mkdir(exist_ok=True, parents=True)
    if current:
        # Reconstruct the additional counters, including overload ambiguity.
        extras = supplement_counts.review(False, names)["profiles"]
    else:
        history = pc.read(PRIOR_COMPILER / "reviewed-functions.csv.gz")
        prior_profiles = pc.document(PRIOR_COMPILER / "manifest.json")["profiles"]
        scopes = pc.document(SCOPES / label / "manifest.json")["profiles"]
    reports = {}
    for name in names or PROFILES:
        if current:
            info = pc.document(COMPILED / (name + ".json"))
            prior = pc.read(supplement_counts.BASE / (name + ".csv.gz"))
            scoped = []
            before = extras[name]
        else:
            info = prior_profiles[name]
            prior = [r for r in history if r["profile"] == name]
            scoped = pc.read(SCOPES / label / (name + ".csv.gz"))
            before = scopes[name]
        entries, report = profile(name, current, info, prior, scoped)
        require(
            report["previous"] == before["remaining"]
            and report["binary"] == before["binary"],
            "prior review mismatch",
        )
        output_table(dest / (name + ".csv.gz"), entries, write)
        reports[name] = report
        print(
            name,
            report["reviewed"],
            "excluded by callers,",
            report["remaining"],
            "open",
            flush=True,
        )
    require(
        len({r["binary"] for r in reports.values()}) == len(reports),
        "duplicate profile",
    )
    totals = {
        k: sum(r[k] for r in reports.values())
        for k in ("previous", "observed", "reviewed", "remaining")
    }
    if not names:
        output_json(
            dest / "manifest.json",
            dict(schema=1, source=source, profiles=reports, **totals),
            write,
        )
    print(label, totals, flush=True)
    return totals["remaining"]


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--profile", action="append", choices=PROFILES)
    parser.add_argument("--original", action="store_true")
    parser.add_argument("--write", action="store_true")
    parser.add_argument("--strict", action="store_true")
    args = parser.parse_args()
    if args.strict and args.profile:
        parser.error("strict review requires all ten profiles")
    pending = review(not args.original, args.write, args.profile)
    if pending and args.strict:
        raise SystemExit(1)
