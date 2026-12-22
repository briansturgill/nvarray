"""Group unresolved source sites across all configurations.

The compiler's mapped line hits are a separate clue. They do not establish
that a named public call entered the body, or that a guard returned false.
"""

import argparse
from collections import Counter, defaultdict
import csv
from pathlib import Path

from path_coverage import EVIDENCE, document, manifest_checks, read, save_rows

RESOLVED = {
    "body entered",
    "both outcomes",
    "switch evaluated",
    "compiled",
    "inactive predicate",
    "excluded by build",
    "source proven",
}


def group_sites(required, profiles, compiler):
    """Retain a row for every unresolved site, with counts and named witnesses."""
    observations = {
        name: {row["id"]: row for row in rows} for name, rows in profiles.items()
    }
    compiler_hits = {
        name: {row["id"]: int(row["hits"] or 0) for row in rows}
        for name, rows in compiler.items()
    }
    for site in required:
        if site["kind"] not in ("guard", "loop"):
            continue
        key = site["id"]
        rows = {name: by_id[key] for name, by_id in observations.items()}
        pending = [name for name, row in rows.items() if row["status"] not in RESOLVED]
        if not pending:
            continue
        yield dict(
            **site,
            unresolved_profiles=len(pending),
            all_profiles_unresolved=len(pending) == len(rows),
            any_body_entered=any(int(row["entered"]) for row in rows.values()),
            any_guard_rejected=any(int(row["rejected"] or 0) for row in rows.values()),
            gcc_line_hits=sum(by_id.get(key, 0) for by_id in compiler_hits.values()),
            first_entered_by=next(
                (row["entered_by"] for row in rows.values() if row["entered_by"]), ""
            ),
            first_rejected_by=next(
                (row["rejected_by"] for row in rows.values() if row["rejected_by"]), ""
            ),
            **{name: row["status"] for name, row in rows.items()},
        )


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--manifest", type=Path, default=EVIDENCE / "manifest.json")
    args = parser.parse_args()
    base = args.manifest.resolve().parent
    run = document(args.manifest)
    errors, _ = manifest_checks(args.manifest, write=True)
    if errors:
        raise SystemExit("\n".join(errors))
    write_groups(base, run)


def write_groups(base, run):
    """Group the current verified profiles after the compiler ledgers are available."""
    profiles = {
        name: read(base / name / "site-review.csv.gz") for name in run["profiles"]
    }
    compiler = {
        path.name: read(path) for path in (base / "review").glob("*-gcc.csv.gz")
    }
    sites = list(group_sites(read(base / "required-sites.csv.gz"), profiles, compiler))
    output = base / "review"
    save_rows(output / "open-paths.csv.gz", sites)
    groups = defaultdict(Counter)
    for row in sites:
        counts = groups[row["family"], row["source"], row["owner"], row["kind"]]
        counts["open"] += 1
        if row["all_profiles_unresolved"]:
            counts["all_unresolved"] += 1
            counts["compiler_line_hit"] += bool(row["gcc_line_hits"])
            counts["body_unobserved"] += not row["any_body_entered"]
    with (output / "open-path-groups.csv").open("w", newline="") as stream:
        writer = csv.writer(stream, lineterminator="\n")
        writer.writerow((
            "family",
            "source",
            "owner",
            "kind",
            "open",
            "all_unresolved",
            "compiler_line_hit",
            "body_unobserved",
        ))
        for key, counts in sorted(
            groups.items(), key=lambda item: -item[1]["all_unresolved"]
        ):
            writer.writerow((
                *key,
                *(
                    counts[name]
                    for name in (
                        "open",
                        "all_unresolved",
                        "compiler_line_hit",
                        "body_unobserved",
                    )
                ),
            ))
    print(
        len(sites),
        "sites open in at least one profile,",
        sum(row["all_profiles_unresolved"] for row in sites),
        "open in all profiles",
    )


if __name__ == "__main__":
    main()
