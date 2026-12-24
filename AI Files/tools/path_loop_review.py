"""Reconcile Fluffy's generated helper counts with the source and test inventories."""

from collections import Counter
from pathlib import Path

from path_inventory import read

CASES = (
    "arange integer",
    "arange float dtype",
    "arange float stop",
    "linspace default",
    "linspace no endpoint",
    "linspace explicit float",
    "isclose independent",
    "allclose independent",
    "contains missing",
    "integer cast",
    "integer cast reversed",
    "buffer array",
    "list array",
    "fromiter",
    "reversed searchsorted",
    "reversed take",
    "repeat",
    "repeat typed vector",
    "ravel indices",
    "stack",
    "hstack reversed",
    "norm",
    "norm matrix",
    "norm axis",
    "norm order one",
    "norm integer matrix frobenius",
    "norm integer matrix columns",
    "norm integer vector order two",
    "norm default tuple axis",
    "hstack three dimensional strides",
    "norm batched float frobenius",
    "norm batched integral frobenius",
    "norm batched Boolean columns",
    "norm batched tuple axis",
    "concatenate four dimensional strides",
    "concatenate nonunit Boolean spans",
    "stack rank-three final axis",
    "stack rank-three column axis",
    "stack rank-three Boolean steps",
    "stack rank-three packed output",
    "where repeated column mask",
    "where repeated Boolean mask",
    "argmax stepped columns",
    "argmin reversed columns",
    "coplanar bounded",
    "coplanar wide integers",
)


def bulk_loop_gaps(base):
    from path_coverage import document

    directory = base / "diagnostic-controls"
    records = document(directory / "loop-build.json.gz")["records"]
    fixtures = document(directory / "loop-fixtures.json.gz")["records"]
    bulk = {
        "norm integer matrix frobenius",
        "norm integer matrix columns",
        "norm integer vector order two",
        "norm default tuple axis",
        "hstack three dimensional strides",
        "norm batched float frobenius",
        "norm batched integral frobenius",
        "norm batched Boolean columns",
        "norm batched tuple axis",
        "concatenate four dimensional strides",
        "concatenate nonunit Boolean spans",
        "stack rank-three final axis",
        "stack rank-three column axis",
        "stack rank-three Boolean steps",
        "stack rank-three packed output",
        "where repeated column mask",
        "where repeated Boolean mask",
        "argmax stepped columns",
        "argmin reversed columns",
    }
    for row in fixtures:
        if row["name"] not in bulk or row["n"] != 4097:
            continue
        counts = Counter()
        for key, count in row["hits"].items():
            record = records[int(key)]
            counts[record["source"], record["line"], record["helper"]] += count
        for (source, line, helper), count in counts.items():
            if count >= row["n"]:
                yield f'{row["name"]}: {count} calls to {helper} at {source}:{line} for {row["n"]} elements'


def summarize(records, fixtures):
    """Keep macros and object calls distinct. A macro may just read a field."""
    for row in fixtures:
        totals = Counter()
        for key, count in row["hits"].items():
            r = records[int(key)]
            totals[r["source"], r["line"], r["helper"]] += count
        if not totals:
            totals["", "", ""] = 0
        for (source, line, helper), count in totals.items():
            yield dict(
                fixture=row["name"],
                length=row["n"],
                source=source,
                line=line,
                helper=helper,
                count=count,
            )


def stack_order_issues(rows):
    """Distinguish reading the input sequence from boxing strides inside the loop."""
    allowed = {
        "_set_stack_order": {"PyObject_Length", "__Pyx_GetItemInt"},
        "_copy_stack_ordered": {"__Pyx_GetItemInt"},
    }
    for row in rows:
        if row["source"] != "nvarray/_assembly.pxi" or row["owner"] not in allowed:
            continue
        unexpected = set(row["calls"].split()) - allowed[row["owner"]]
        if unexpected:
            yield (
                f'generated Python work in {row["owner"]} at {row["source"]}:{row["line"]} '
                f'({", ".join(sorted(unexpected))})'
            )


def strided_extrema_issues(rows):
    """All element work in the paired-column extrema tail must be native."""
    for row in rows:
        if (
            row["source"] == "nvarray/_binary_math.pxi"
            and row["owner"] == "_try_strided_pair_extreme"
            and row["calls"]
        ):
            yield (
                f'generated Python work in {row["owner"]} at {row["source"]}:{row["line"]}'
                f' ({row["calls"]})'
            )


def check(base, release, tests, write):
    from path_coverage import document, save_rows, sha

    directory = base / "diagnostic-controls"
    build = document(directory / "loop-build.json.gz")
    suite = document(directory / "loop-suite.json.gz")
    probes = document(directory / "loop-fixtures.json.gz")
    records = build["records"]
    errors = []
    if (
        release["sources"] != build["sources"]
        or release["sha256"] == build["binary"]
        or build["script"] != sha(Path(__file__).with_name("path_loop_calls.py"))
        or any(
            obj["script"] != sha(Path(__file__).with_name("path_loop_probe.py"))
            or obj["binary"] != build["binary"]
            for obj in (suite, probes)
        )
    ):
        errors.append("wrong generated expression build or driver")
    generated = read(base / "current-generated-python.csv.gz")
    errors.extend(stack_order_issues(generated))
    errors.extend(strided_extrema_issues(generated))
    source = {
        (r["source"], int(r["line"]), name)
        for r in generated
        for name in r["calls"].split()
    }
    if {(r["source"], r["line"], r["helper"]) for r in records} != source:
        errors.append(
            "generated helper expressions differ from the source loop inventory"
        )
    if (
        suite["results"] != tests["results"]
        or any(
            k not in suite["hits"]
            for k, result in tests["results"].items()
            if result == "passed"
        )
        or not suite["hits"].keys() <= tests["results"].keys()
    ):
        errors.append("generated helper suite coverage differs from primary suite")
    required = Counter((name, n) for n in (8, 576, 4097) for name in CASES)
    fixtures = probes["records"]
    if Counter((row["name"], row["n"]) for row in fixtures) != required:
        errors.append("missing or duplicate generated helper probes")
    witnesses = {}
    counts = Counter()
    for node, hits in suite["hits"].items():
        if tests["results"].get(node) == "passed":
            counts.update(hits)
            for key in hits:
                witnesses.setdefault(key, node)
    for hits in [*suite["hits"].values(), *(r["hits"] for r in fixtures)]:
        if any(
            not 0 <= int(k) < len(records) or not isinstance(v, int) or v < 1
            for k, v in hits.items()
        ):
            return errors + ["invalid generated helper index or count"]
    summary = list(summarize(records, fixtures))
    for row in fixtures:
        if row["name"].startswith("arange ") and row["hits"]:
            errors.append(
                f"generated object helper in ordinary range {row['name']} {row['n']}"
            )
        if row["name"] == "fromiter":
            writes = sum(
                v for k, v in row["hits"].items() if records[int(k)]["helper"] == "_set"
            )
            if writes != row["n"]:
                errors.append("fromiter positive control failed")
    # These native bulk paths have already been repaired. The former
    # per-element Python work must surface as a regression in later builds.
    errors.extend(bulk_loop_gaps(base))
    if write:
        review = base / "review"
        review.mkdir(exist_ok=True)
        save_rows(review / "loop-fixtures.csv.gz", summary)
        save_rows(
            review / "loop-expressions.csv.gz",
            (
                dict(**r, hits=counts[str(i)], witness=witnesses.get(str(i), ""))
                for i, r in enumerate(records)
            ),
        )
    return errors
