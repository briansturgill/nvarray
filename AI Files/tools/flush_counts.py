"""Reconcile the two flush settings with the remaining compiler records."""

import argparse
from collections import Counter

from combined_compiler import BASE as CURRENT, RAW
from dispatch_review import BASE as PRIOR, PRIOR_COMPILER, check_source
from flush_review import BASE as SITES
from path_contour_check import require
from path_contour_review import PROFILES, output_json, output_table
import path_coverage as pc
from supplement_counts import key, check_inputs, additional, align
from template_review import OPEN

BASE = PRIOR.parent / "flush-counts-1224"


def review(
    current,
    write=False,
    *,
    prior_dir=PRIOR,
    site_dir=SITES,
    dest=BASE,
    group="flushes",
    expected=1834,
    observe=None,
    earlier=(),
):
    source = check_source(current)
    label = "combined" if current else "contour"
    folder = dest / label
    if write:
        folder.mkdir(exist_ok=True, parents=True)
    old = pc.document(prior_dir / label / "manifest.json")
    dispatch = pc.document(PRIOR / label / "manifest.json")
    checked = pc.document(site_dir / label / "manifest.json")
    compiled = CURRENT if current else PRIOR_COMPILER
    builds = pc.document(compiled / "manifest.json")
    require(
        source
        == dispatch["source"]
        == builds["source"]
        == old["source"]
        == checked["source"],
        "wrong sources",
    )
    reports = {}
    root = RAW if current else pc.ROOT / "build/audit-frontier-1223"
    history = [] if current else pc.read(PRIOR_COMPILER / "reviewed-functions.csv.gz")
    for name in PROFILES:
        host, mode = name.split("-")
        info = builds["profiles"][name]
        previous = old["profiles"][name]
        original = root / (host + "-data") / mode / "native-coverage"
        csv = original / "native-functions.csv"
        require(
            info["binary"] == previous["binary"]
            and pc.sha(csv)
            == dispatch["profiles"][name]["counters"]
            == info["inputs"][mode + "/native-coverage/native-functions.csv"],
            "wrong counters",
        )
        if host == "theburrow":
            require(
                pc.sha(original / "demangled.json")
                == info["inputs"][mode + "/native-coverage/demangled.json"],
                "wrong symbols",
            )
        functions = pc.read(csv)
        raw, cases = check_inputs(host, mode, info, group, original=not current)
        require(
            cases == checked["checks"][name]["calls"] == expected, "wrong probe count"
        )
        counts = align(
            [key(r, host) for r in functions], additional(raw, host, original, 1)
        )
        prior = pc.read(prior_dir / label / (name + ".csv.gz"))
        proofs = (
            pc.read(PRIOR / label / (name + ".csv.gz")) if prior_dir != PRIOR else []
        )
        for directory in earlier:
            proofs.extend(pc.read(directory / label / (name + ".csv.gz")))
        zeros = (
            pc.read(compiled / (name + "-functions.csv.gz"))
            if current
            else [r for r in history if r["profile"] == name]
        )
        require(
            len(zeros) == info["zero"]
            and len(prior)
            == (
                previous["previous"]
                if "previous" in previous
                else previous["remaining"] + previous["reviewed"]
            ),
            "missing records",
        )
        result = []
        for r in zeros + prior + proofs:
            i = int(r["record"]) - 1
            require(
                0 <= i < len(functions)
                and r["function"] == functions[i]["function"]
                and int(functions[i]["calls"]) == 0,
                "counter mismatch",
            )
            if counts[i]:
                require(
                    r["status"]
                    not in (
                        "excluded by callers",
                        "no static instructions",
                        "excluded by source",
                    ),
                    ("observed exclusion", name, i + 1),
                )
        for r in prior:
            if r["status"] not in OPEN:
                continue
            i = int(r["record"]) - 1
            result.append(
                dict(
                    record=i + 1,
                    function=r["function"],
                    before=r["status"],
                    calls=counts[i],
                    status="supplement observed" if counts[i] else r["status"],
                )
            )
        require(
            len(result) == previous["remaining"] == len({r["record"] for r in result}),
            "wrong open inventory",
        )
        decisions = Counter(r["status"] for r in result)
        observed = decisions["supplement observed"]
        output_table(folder / (name + ".csv.gz"), result, write)
        reports[name] = dict(
            binary=info["binary"],
            receipt=pc.sha(raw / "receipt.json"),
            previous=len(result),
            observed=observed,
            remaining=len(result) - observed,
            decisions=decisions,
        )
        if observe is not None:
            reports[name]["work"] = observe(
                functions, counts, raw, group, host, mode, current
            )
        print(
            name,
            observed,
            "additional entries",
            len(result) - observed,
            "open",
            flush=True,
        )
    totals = {
        k: sum(r[k] for r in reports.values())
        for k in ("previous", "observed", "remaining")
    }
    output_json(
        folder / "manifest.json",
        dict(schema=1, source=source, profiles=reports, **totals),
        write,
    )
    print(label, totals, flush=True)
    return totals["remaining"]


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--write", action="store_true")
    parser.add_argument("--strict", action="store_true")
    args = parser.parse_args()
    pending = sum(review(flag, args.write) for flag in (False, True))
    if args.strict and pending:
        raise SystemExit(1)
