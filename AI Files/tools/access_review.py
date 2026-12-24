"""Check output access and directed rounding on both revisions."""

import argparse
from collections import Counter
from pathlib import Path
import access_calls as driver
from boundary_review import BASE as PRIOR
import path_coverage as pc
from path_contour_check import require, fingerprint
import probe_review

BASE = PRIOR.parent / "access-1224"
PINS = {
    "combined": (
        "55f284767e2f90b7a4caab352adaaf24d7c73f31f2f7d6af78d9c26cba1315f3",
        "d5dbdda20cfc4accec28f8151c339b2a2777fa8e46caf299ecfa70d6baddc884",
    ),
    "contour": (
        "90a298f2eeb9cfd7a7061aff31569cab7aa49987f94d42d0151ccbdc22866a6c",
        "0fae4ff7d56ee0c1443c5f21325dcddcb4d68de550d8d87f1f1354014f85cef9",
    ),
}
LINES = {
    "nvarray/_unary_kernels.pxi": (123, 126, 138, 141, 256, 312, 313, 338),
    "nvarray/_unary_math.pxi": (771, 774, 777, 1255, 1257),
    "nvarray/_array.pxi": (3564, 3565),
    "nvarray/_predicates.pxi": (1088, 1102),
    "nvarray/_platform.pxi": (2989, 3255, 3270),
}


def expected(case, host, mode):
    visits = Counter()
    if case[0] == "write":
        _, op, rows, width, layout = case
        if layout == "deferred":
            visits.update({
                123: rows,
                126: width * rows,
                138 if width == 8 else 141: 1,
                312: 1,
                313: 1,
                338: 1,
            })
        elif layout == "column" and rows > 1:
            visits[256] = 1
    elif case[0] == "round":
        _, op, n, dtype = case
        floating = dtype == "float"
        visits[771] = visits[1255] = int(floating)
        visits[1257] = int(dtype == "int")
        prefix = n // 4 * 4 if floating and mode == "native" else 0
        if host in ("bill", "george2"):
            visits[2989] = prefix // 4
        else:
            visits[3255] = prefix // 2
            visits[3270] = prefix // 8
        visits[774 if op == "floor" else 777] = n - prefix
    elif case[0] == "iterator":
        visits[3564] = visits[3565] = int(case[4])
    elif case[0] == "square":
        visits[1088] = int(case[2] == "bool" and case[3] != "safe")
        visits[1102] = int(case[2] == "float")
    return dict(+visits)


def check(payload, binary, host, mode, current, indices):
    require(
        payload["binary"] == binary
        and payload["driver"] == pc.sha(Path(driver.__file__)),
        "wrong probe",
    )
    items = payload["records"]
    require(
        fingerprint([dict(case=r["case"], result=r["result"]) for r in items])
        == "ac75dd753534f6157b649ab7e4fdbe57b3072d37567cca23743e7640a2c3030c",
        "changed observations",
    )
    selected = {
        k: v["line"]
        for k, v in (indices or {}).items()
        if not v.get("evaluated") and v["line"] in LINES.get(v["source"], ())
    }
    if indices:
        require(
            len(selected)
            == len(set(selected.values()))
            == sum(map(len, LINES.values())),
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
        prediction = expected(case, host, mode)
        require(actual == prediction, (host, mode, case, actual, prediction))
        checks["strided_elements"] += actual.get(126, 0)
        checks["round_prefix"] += actual.get(2989, 0) * 4 + actual.get(3255, 0) * 2
        checks["round_tail"] += actual.get(774, 0) + actual.get(777, 0)
        calls.append(
            dict(
                node="access/" + "/".join(map(str, case)),
                status="passed",
                markers=counts,
            )
        )
    require(checks["calls"] == 228, "wrong case count")
    return calls, checks


def review(current, write=False):
    return probe_review.review(current, write, PRIOR, BASE, PINS, "accessdata", check)


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--strict", action="store_true")
    parser.add_argument("--write", action="store_true")
    args = parser.parse_args()
    reports = [review(flag, args.write) for flag in (False, True)]
    if args.strict and any(s["open_sites"] for s in reports):
        raise SystemExit(1)
