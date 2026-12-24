"""Verify rounding modes and exclude nonconforming public calls."""

import argparse
from collections import Counter
from pathlib import Path
import directed_calls as driver
import precise_calls
from precise_calls import passing
from option_review import BASE as PRIOR
import path_coverage as pc
from path_contour_check import require, fingerprint
import probe_review

BASE = PRIOR.parent / "directed-1224"
PINS = {
    "combined": (
        "c00307bfe5486bc2d958bc5f5930b312c6d90f38cd8e80b5a351abe944ccaba0",
        "832fd64d33d002de88f2cedc96118b71f6c6e20e3b63917e95ae8d227c66b307",
    ),
    "contour": (
        "28b989d8c3f0219e3f4e7c3c05ded79bdd9c76436d4b45ae5c3898f7a3fa5358",
        "b550e03a8849d912cd06e7321bb0ce5788fdb6f56690d428c6446e6b1f6ff0f1",
    ),
}
OUTCOMES = {
    True: "dea8cf8486df0c6e50d80d534aa7333287b7ef1f93cb15ee2b97ac2da7d668d3",
    False: "9a0fc728a964723e40079c3188710a59f1f6f9c3d55d1a4c009fdebd34525961",
}
LINES = (
    14919,
    14927,
    14937,
    14943,
    14950,
    14959,
    14966,
    14638,
    14640,
    14699,
    14879,
    14895,
)


def expected(case, host, mode):
    up = case[-1]
    native = mode == "native"
    arm = native and host in ("fluffy", "theburrow", "fred")
    if case[0] == "rows" and case[2] == 3:
        n = case[1]
        if case[3] == "ptp":
            if up:
                return {14919 if arm else 14950: 1}
            if arm:
                return {
                    14927: n * 3 // 2,
                    14937: n // 2,
                    **({14943: 1} if n % 2 else {}),
                }
            return {14959: n * 3, 14966: n}
        if case[3] == "vecdot" and up and native and n >= 8:
            return {14879 if arm else 14895: 1}
    if case[0] == "flat" and case[1] >= 128 and case[2] == "vecdot" and up and native:
        return {14699 if arm else 14638 if host == "bill" else 14640: 1}
    return {}


def validate_filtered(payload, filtered, indices):
    require(
        filtered["driver"] == pc.sha(Path(precise_calls.__file__))
        and filtered["probe"] == payload["driver"]
        and filtered["binary"] == payload["binary"]
        and filtered["control"] == payload["control"],
        "changed filtered capture",
    )
    # Dropping a round call changes the live result that is released by the
    # next assignment. Only these pin, storage and buffer-cache counters differ.
    changes = []
    full = [r for r in payload["records"] if passing(r["case"])]
    for actual, before in zip(filtered["records"], full, strict=True):
        if before == actual:
            continue
        require(
            indices and dict(actual, markers=before["markers"]) == before,
            "different filtered case",
        )
        new = probe_review.visits(actual, indices)
        old = before["markers"]
        delta = []
        for key in new.keys() | old.keys():
            n = new.get(key, 0) - old.get(key, 0)
            if not n:
                continue
            point = indices[key]
            require(
                point["source"] == "nvarray/_array.pxi"
                and point["line"] in (183, 186, 360, 361, 369, 372, 374, 394),
                "non-storage change",
            )
            delta.append((point["line"], int(bool(point.get("evaluated"))), n))
        changes.append([actual["case"], sorted(delta)])
    if indices:
        require(
            len(changes) == 12
            and fingerprint(changes)
            == "571f5170d537c85db1936aff1887f87a487d7c5ccb9c44629c5ee99de2160d3e",
            "changed storage lifetimes",
        )
    return {tuple(r["case"]): r for r in filtered["records"]}


def check(payload, binary, host, mode, current, indices):
    require(
        payload["binary"] == binary
        and payload["driver"] == pc.sha(Path(driver.__file__))
        and payload["control"] == driver.sha256(driver.CONTROL.encode()).hexdigest(),
        "wrong directed driver or floating controls",
    )
    rows = payload["records"]
    require(
        fingerprint(
            [{k: v for k, v in r.items() if k not in ("markers", "work")} for r in rows]
        )
        == OUTCOMES[host in ("fred", "bill")],
        "changed directed observations",
    )
    selected = {
        k: v["line"] + int(not current)
        for k, v in (indices or {}).items()
        if not v.get("evaluated")
        and v["source"] == "nvarray/_platform.pxi"
        and v["line"] + int(not current) in LINES
    }
    if indices:
        require(
            len(selected) == len(LINES) and set(selected.values()) == set(LINES),
            "ambiguous directed markers",
        )
    path = (
        probe_review.ROOT
        / (host + "-data")
        / ("precisedata" + ("" if current else "prior") + mode + ".json.gz")
    )
    filtered = validate_filtered(payload, pc.document(path), indices)
    calls = []
    checks = Counter()
    checks["filtered_sha256"] = pc.sha(path)
    for row, case in zip(rows, driver.cases(), strict=True):
        require(row["case"] == list(case), "directed cases changed")
        ref = driver.reference(case)
        good = passing(case)
        power = case[0] == "broadcast" and case[-2] == "power" and case[-1]
        if not good:
            require(
                row["nearest"] == ref == row["numpy_up"]
                and row["result"] == row["upward"] == driver.upward_reference(case)
                and row["result"] != ref,
                "round finding changed",
            )
            checks["round_failures"] += 1
        elif power:
            require(
                row["nearest"] == ref
                and row["result"] == row["numpy_up"] == row["upward"]
                and ref != row["result"],
                "changed same-mode power results",
            )
            checks["same_mode_power"] += 1
        else:
            require(row["result"] == ref, ("changed value", case))
        checks["calls"] += int(good)
        if mode == "release":
            require("markers" not in row and "work" not in row, "unexpected trace")
            continue
        counts = probe_review.visits(row, indices)
        actual = {selected[k]: n for k, n in counts.items() if k in selected}
        prediction = expected(case, host, mode)
        require(actual == prediction, (host, mode, case, actual, prediction))
        if good:
            checks["range_pairs"] += actual.get(14937, 0)
            checks["range_fallbacks"] += actual.get(14919, 0) + actual.get(14950, 0)
            checks["dot_refusals"] += sum(
                actual.get(n, 0) for n in (14638, 14640, 14699, 14879, 14895)
            )
            calls.append(
                dict(
                    node="directed/" + "/".join(map(str, case)),
                    status="passed",
                    markers=probe_review.visits(filtered[case], indices),
                )
            )
    require(
        checks["calls"] == 745
        and checks["round_failures"] == 25
        and checks["same_mode_power"] == 12,
        "directed accounting",
    )
    return calls, checks


def review(current, write=False):
    return probe_review.review(current, write, PRIOR, BASE, PINS, "directeddata", check)


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--strict", action="store_true")
    parser.add_argument("--write", action="store_true")
    args = parser.parse_args()
    reports = [review(flag, args.write) for flag in (False, True)]
    if args.strict and any(
        s["open_sites"] or any(c["round_failures"] for c in s["checks"].values())
        for s in reports
    ):
        raise SystemExit(1)
