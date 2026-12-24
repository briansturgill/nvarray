"""Check packed words and Boolean contraction tails on both revisions."""

import argparse
from collections import Counter
from pathlib import Path
import boundary_calls as driver
from feature_review import BASE as PRIOR
import path_coverage as pc
from path_contour_check import require, fingerprint
import probe_review

BASE = PRIOR.parent / "boundary-1224"
PINS = {
    "combined": (
        "c8f4faa82fabc07af9c1f8fa3af05b9d6903c06a74965d67d9012b006a112999",
        "e9987e1bdc62dd853d28abd1283c1adfeed0c12ab0021a1ef6c4bab4eaf47eb2",
    ),
    "contour": (
        "e45ddfd9820c0e3f3e0873d525e65bb404b8d049def69348454308b63d6bc826",
        "bc081f9951633a04933b8b3ef7c1427b1f332a104918ab4ef9967bd22326077d",
    ),
}
VEC = "nvarray/_vector.pxi"
SEARCH = "nvarray/_search.pxi"
BOOLEAN = {35, 37, 39, 43, 45, 47, 50, 51, 64, 65, 111, 123, 125, 129, 131, 141}


def truth_work(n, pos, step):
    require(n >= 31 and -1 <= pos < n and step in (1, 2), "invalid contraction")
    counts = Counter()
    prefix = 16 if n >= 32 else 0
    if prefix:
        words = 2 * step
        counts.update({
            111: int(step == 2),
            123: 3 * words,
            125: 3 * (4 - words),
            129: 5 * words,
            131: 5 * (4 - words),
        })
    size = 32 if step == 1 else 8
    loop, inner, found = (35, 37, 39) if step == 1 else (43, 45, 47)
    # Two even left rows meet two odd right rows. The eleven
    # remaining pairs always run to the end, even with a late hit.
    for multiplicity, match in ((4, pos), (11, -1)):
        if 0 <= match < prefix:
            counts[141] += multiplicity
            continue
        start = prefix + 8
        if prefix <= match < start:
            counts[64] += (match - prefix + 1) * multiplicity
            counts[65] += multiplicity
            continue
        counts[64] += 8 * multiplicity
        blocks, tail = divmod(n - start, size)
        if start <= match < start + blocks * size:
            blocks = 1 + (match - start) // size
            counts[found] += multiplicity
            tail = 0
        elif match >= start + blocks * size:
            tail = 1 + match - start - blocks * size
            counts[51] += multiplicity
        counts[loop] += blocks * multiplicity
        counts[inner] += blocks * size * multiplicity
        counts[50] += tail * multiplicity
    return dict(+counts)


def check(payload, binary, host, mode, current, indices):
    require(
        payload["binary"] == binary
        and payload["driver"] == pc.sha(Path(driver.__file__)),
        "wrong probe",
    )
    items = payload["records"]
    require(
        fingerprint([dict(case=r["case"], result=r["result"]) for r in items])
        == "21f59a36c1ed9ad1d3fbf9e56c8c02990b885056f06807deae3555ba3b8ea3c5",
        "changed observations",
    )
    lines = {VEC: BOOLEAN, SEARCH: {623, 1137, 2337, 2338}}
    selected = {
        k: v["line"]
        for k, v in (indices or {}).items()
        if not v.get("evaluated") and v["line"] in lines.get(v["source"], ())
    }
    if indices:
        require(
            len(selected)
            == len(set(selected.values()))
            == sum(map(len, lines.values())),
            "uncertain work markers",
        )
    checks = Counter()
    calls = []
    for row, case in zip(items, driver.cases(), strict=True):
        require(
            row["case"] == list(case)
            and row["result"] == driver.fixture(driver.np, case)(),
            ("changed result", case),
        )
        checks["calls"] += 1
        if mode == "release":
            require(set(row) == {"case", "result"}, "unexpected diagnostics")
            continue
        counts = probe_review.visits(row, indices)
        actual = {selected[k]: n for k, n in counts.items() if k in selected}
        expected = {}
        if case[0] == "boolrows":
            expected = truth_work(*case[1:])
            checks["prefix_words"] += actual.get(123, 0) + actual.get(129, 0)
            checks["full_block_elements"] += actual.get(37, 0) + actual.get(45, 0)
            checks["tail_elements"] += actual.get(50, 0)
        elif case[0] == "vector" and case[3] == "bool":
            seq = range(case[1])[:: case[2]]
            for j, k in enumerate(seq, 1):
                expected[64] = j
                if k % 7 and k % 5:
                    expected[65] = 1
                    break
        elif case[0] == "overflow" and case[1] == "C":
            expected = {1137: 1}
        elif case[0] == "empty" and case[1] != "bool" and not case[3]:
            expected = {623: 1}
        elif case[0] == "sort" and case[2] >= 32 and abs(case[3]) == 1:
            expected = {2337: 1}
            if case[3] > 0:
                expected[2338] = 1
        require(actual == expected, (host, mode, case, actual, expected))
        calls.append(
            dict(
                node="boundary/" + "/".join(map(str, case)),
                status="passed",
                markers=counts,
            )
        )
    require(checks["calls"] == 505, "wrong case count")
    return calls, checks


def review(current, write=False):
    return probe_review.review(current, write, PRIOR, BASE, PINS, "boundarydata", check)


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--strict", action="store_true")
    parser.add_argument("--write", action="store_true")
    args = parser.parse_args()
    reports = [review(flag, args.write) for flag in (False, True)]
    if args.strict and any(s["open_sites"] for s in reports):
        raise SystemExit(1)
