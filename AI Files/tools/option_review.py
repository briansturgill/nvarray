"""Verify exceptional outputs and the reversed bitwise prefixes."""

import argparse
from collections import Counter
from pathlib import Path
import option_calls as driver
from codes_review import BASE as PRIOR
import path_coverage as pc
from path_contour_check import require, fingerprint
import probe_review

BASE = PRIOR.parent / "option-1224"
PINS = {
    "combined": (
        "5e47cdd476fb099d4e5348a2df0c334590c4bfca540327a719ff7b85be9d795e",
        "145e53fdab9e95071d2239be5b917e540047919006dd6bedd45fef055f59435f",
    ),
    "contour": (
        "5dca81b9ceabf10dc0079e318db37d2baba13ac8f55246862f0ca5b5bbe9e23c",
        "94f5ebc2549fcffbfa1a2ff37495cb8373d534d7e4af90b607727f40e13d6945",
    ),
}
LINES = {
    "nvarray/_binary_math.pxi": (2441, 2451, 4409, 4551, 4555, 5304, 5311, 5344),
    "nvarray/_platform.pxi": (7737, 7757, 7780),
    "nvarray/_shape.pxi": (36,),
}


def expected(case, host, mode):
    if case[0] == "special":
        _, op, n, reverse, layout = case
        if layout == "missing":
            return {2441: 1}
        if layout != "reuse" and n > 1:
            return {2451: 1}
    elif case[0] == "bits":
        _, op, n, step, out = case
        if mode == "common" or not n or (out == "none" and n < 32):
            return {}
        values = {} if out == "none" else {5304: 1}
        prefix = 0
        if step == -1:
            if host in ("fluffy", "fred", "theburrow"):
                loop, width = 7737, 8
            elif n >= 128:
                loop, width = 7780, 4
            else:
                loop, width = 7757, 2
            prefix = n // width * width
            if prefix:
                values[loop] = prefix // width
        if n > prefix and out != "none":
            values[5311] = 1
        return values
    elif case[0] == "unsafe":
        _, kind, scalar, n, reverse = case
        if type(scalar) is float:
            return {
                **({4551: 1} if reverse else {}),
                **({4555: 1} if kind != "float" else {}),
            }
    elif case[0] == "error":
        return {
            "rank": {36: 1},
            "axis": {},
            "subtract": {4409: 1},
            "overflow": {5344: 1} if mode == "native" else {},
        }[case[1]]
    return {}


def check(payload, binary, host, mode, current, indices):
    require(
        payload["binary"] == binary
        and payload["driver"] == pc.sha(Path(driver.__file__)),
        "wrong probe",
    )
    items = payload["records"]
    require(
        fingerprint([dict(case=r["case"], result=r["result"]) for r in items])
        == "55931b1d76fbaa450b8729a3671c4e5b0955270cf275ac4daa5099db557279fd",
        "changed observations",
    )
    selected = {
        k: v["line"] + 2 * int(not current and v["source"].endswith("_platform.pxi"))
        for k, v in (indices or {}).items()
        if not v.get("evaluated")
        and v["line"] + 2 * int(not current and v["source"].endswith("_platform.pxi"))
        in LINES.get(v["source"], ())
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
        checks["overlap_refusals"] += actual.get(2451, 0)
        prefix = (
            8 * actual.get(7737, 0) + 2 * actual.get(7757, 0) + 4 * actual.get(7780, 0)
        )
        checks["reversed_prefix"] += prefix
        if case[0] == "bits" and case[3] == -1 and (prefix or actual.get(5304)):
            checks["reversed_tail"] += case[2] - prefix
        calls.append(
            dict(
                node="option/" + "/".join(map(str, case)),
                status="passed",
                markers=counts,
            )
        )
    require(checks["calls"] == 396, "wrong case count")
    return calls, checks


def review(current, write=False):
    return probe_review.review(current, write, PRIOR, BASE, PINS, "optiondata", check)


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--strict", action="store_true")
    parser.add_argument("--write", action="store_true")
    args = parser.parse_args()
    reports = [review(flag, args.write) for flag in (False, True)]
    if args.strict and any(s["open_sites"] for s in reports):
        raise SystemExit(1)
