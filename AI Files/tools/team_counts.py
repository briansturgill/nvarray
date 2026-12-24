"""Count independently profiled worker and sequence calls."""

import argparse
from collections import Counter
import re
import path_coverage as pc
from path_contour_check import require
import portable_review
import probe_review
import team_calls
import flush_counts
import team_review

BASE = flush_counts.BASE.parent / "team-counts-1224"


KERNEL = re.compile(
    r"^bool (?:__cdecl )?nvarray_parallel::(predicate_)?kernel<(\d+)(?:, (0|1|true|false))?>\([^()]*\)$"
)


def kernel_id(symbol):
    match = KERNEL.fullmatch(symbol)
    if match is None:
        return None
    op = int(match[2])
    if match[1]:
        require(op < 6 and match[3] is not None, "unknown worker predicate")
        return 20 + 2 * op + int(match[3] in ("true", "1"))
    require(op < 20 and match[3] is None, "unknown worker operation")
    return op


def verify_chunks(host, jobs, calls, *, atomic=False):
    require(
        type(jobs) is int and type(calls) is int and min(jobs, calls) >= 0,
        "invalid totals",
    )
    chunks = (4 if host == "fred" else 5) * jobs
    if host == "theburrow" and not atomic:
        # The frozen LLVM profiles use non-atomic increments. A raw hit is
        # evidence of entry only. Verify the separate caller count independently.
        require(jobs <= calls <= chunks, "unexpected LLVM count")
    else:
        require(calls == chunks, ("wrong chunk count", host, chunks, calls))


def job_totals(payload, host, mode, current, points, repeat):
    _, observations = team_review.check(
        payload,
        payload["binary"],
        host,
        mode,
        current,
        probe_review.markers(points, current),
        repeat=repeat,
    )
    totals = Counter()
    for r in payload["records"]:
        case = r["case"]
        family, op, step, repeats = case
        if family in ("random_pickle", "sequence"):
            continue
        key = team_review.label(case) + ("/" + str(repeats) if repeat else "")
        i = 20 + 2 * op + int(step < 0) if family == "predicate" else op
        totals[i] += observations[key]
    require(sum(totals.values()) == observations["completed"], "worker job total")
    return totals


def verify_workers(functions, counts, raw, group, host, mode, current):
    repeat = group == "teamrepeat"
    source = probe_review.CURRENT if current else probe_review.ORIGINAL
    points = pc.document(source / (host + "-" + mode) / "path-sites.json.gz")
    payload = pc.document(raw / (group + ".json.gz"))
    if group == "wakecalls":
        import wake_review

        _, observations = wake_review.check(
            payload,
            payload["binary"],
            host,
            mode,
            current,
            probe_review.markers(points, current),
        )
        totals = Counter({i: observations[str(i)] for i in range(32)})
        require(
            sum(totals.values()) == observations["completed"], "wrong activation totals"
        )
    else:
        totals = job_totals(payload, host, mode, current, points, repeat)
    result = {}
    for f, n in zip(functions, counts, strict=True):
        i = kernel_id(f["function"])
        if i is None:
            continue
        require(i not in result and n is not None, "ambiguous worker symbol")
        verify_chunks(host, totals[i], n)
        result[i] = {"jobs": totals[i], "calls": n}
    require(
        set(result) == (set(range(32)) if mode == "native" else set()),
        "missing worker symbol",
    )
    return {str(i): r for i, r in sorted(result.items())}


def review(current, write=False):
    return flush_counts.review(
        current,
        write,
        prior_dir=team_review.PRIOR,
        site_dir=team_review.BASE,
        dest=BASE,
        group="teamcalls",
        expected=36,
        observe=verify_workers,
        earlier=(portable_review.BASE,),
    )


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--strict", action="store_true")
    parser.add_argument("--write", action="store_true")
    args = parser.parse_args()
    pending = sum(review(flag, args.write) for flag in (False, True))
    if args.strict and pending:
        raise SystemExit(1)
