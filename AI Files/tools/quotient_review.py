"""Verify bounded division flags, broadcast block sizes and vector tails."""

import argparse
from collections import Counter
from pathlib import Path
from adapter_review import BASE as PRIOR
import quotient_calls as driver
import path_coverage as pc
from path_contour_check import require, fingerprint
import probe_review

BASE = PRIOR.parent / "quotient-1224"
PINS = {
    "contour": (
        "912acd750d18513ca6bbd757471db84e0f8c915fb86f39730f01e6ac519e85d2",
        "c1bf9d0bbabf91518f1c1730435470cadb0b9a8e054830d302f98d85cbc41e74",
    ),
    "combined": (
        "80e0558dfe04dc2c99823ed560241864975143584a49a86345b540821e917758",
        "448fb8f039500c12d549e7f6bc4bb98d7cea7664386d7f8392bf280894e00fe7",
    ),
}
WINDOWS = {"bill", "fred"}
X64 = {"bill", "george2"}


def expected(case, host, native):
    work = Counter()
    if case[0] != "matrix" or case[4] != "both":
        return work
    _, op, rows, cols, _, ratio, sticky = case
    width = 4 if host in X64 else 2
    block = 512 // cols
    for first in range(0, rows, block):
        size = min(rows - first, block) * cols
        if ratio in ("narrow", "wide") and native:
            prefix, tail = divmod(size, width)
            line = 1646 if host in X64 else 1611
            work[1864, True] += 1
            work[1864, False] += 1
            work[line, True] += prefix + 1
            work[line, False] += prefix
            work[1672, True] += tail + 1
            work[1672, False] += tail
            if not sticky and host not in WINDOWS:
                work[1697, True] += size + 1
                work[1697, False] += size
        if (
            ratio == "exact"
            and op == "floor_divide"
            and not sticky
            and host not in WINDOWS
            and (native or host in ("fluffy", "george2"))
        ):
            prefix = min(8, size)
            work[1846, True] += size - prefix + 1
            work[1846, False] += size - prefix
    return +work


def check(payload, binary, host, mode, current, indices):
    require(
        payload["binary"] == binary
        and payload["driver"] == pc.sha(Path(driver.__file__)),
        "wrong capture",
    )
    require(
        payload["flag"] == (1 if host in WINDOWS else 32 if host in X64 else 16),
        "inexact flag",
    )
    items = payload["records"]
    require(
        fingerprint([dict(case=r["case"], result=r["result"]) for r in items])
        == "cf3fd740bb0e5dbc2176ebc5cc3caf683a5c995fc33cdf9fd4d5380e78de110e",
        "changed results",
    )
    require(
        fingerprint([r["inexact"] for r in items])
        == (
            "36f00fdc58dfacf1d4bb596fb6f971a011496fb7455d1396e3d269376ca35b51"
            if host in WINDOWS
            else "fe9bcff99e86983420ac26761799d51b117d958568bb5d6c21cde2c9d557e794"
        ),
        "changed inexact flags",
    )
    selected = {
        i: (p["line"], bool(p.get("evaluated")))
        for i, p in (indices or {}).items()
        if p["source"] == "nvarray/_kernels/arithmetic.cpp"
        and p["line"] in (1611, 1646, 1672, 1697, 1846, 1864)
    }
    require(len(selected) == len(set(selected.values())), "ambiguous loops")
    checks = Counter()
    calls = []
    for r, case in zip(items, driver.cases(), strict=True):
        require(
            r["case"] == list(case)
            and r["result"] == driver.signature(driver.fixture(driver.np, case)()),
            ("wrong result", case),
        )
        require(not case[-1] or r["inexact"], "cleared sticky inexact")
        checks["calls"] += 1
        checks["inexact"] += int(r["inexact"])
        if mode == "release":
            require(
                set(r) == {"case", "result", "inexact"}, "unexpected instrumentation"
            )
            continue
        counts = probe_review.visits(r, indices)
        work = {selected[k]: v for k, v in counts.items() if k in selected}
        predicted = expected(case, host, mode == "native")
        require(work == predicted, (host, mode, case, work, predicted))
        for label, line in [
            ("fused", 1864),
            ("pairs", 1611),
            ("quads", 1646),
            ("tail", 1672),
            ("flag_pass", 1697),
            ("probe_tail", 1846),
        ]:
            checks[label] += work.get((line, False), 0)
        calls.append(
            dict(
                node="quotient/" + "/".join(map(str, case)),
                status="passed",
                markers=counts,
            )
        )
    require(checks["calls"] == 712, "missing division cases")
    return calls, checks


def review(current, write=False):
    return probe_review.review(current, write, PRIOR, BASE, PINS, "quotients", check)


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--strict", action="store_true")
    parser.add_argument("--write", action="store_true")
    args = parser.parse_args()
    reports = [review(flag, args.write) for flag in (False, True)]
    if args.strict and any(s["open_sites"] for s in reports):
        raise SystemExit(1)
