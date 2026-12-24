"""Review irregular layouts and conversions on both generations of the five hosts."""

import argparse
from collections import Counter, defaultdict
from hashlib import sha256
from pathlib import Path
import struct

import path_coverage as pc
from combined_review import BASE as CURRENT, ROOT, SOURCE
from destination_review import BASE as PREVIOUS, ORIGINAL, ORIGINAL_MARKERS
from frontier_review import reconcile
from path_contour_check import BINARY, MARKERS, fingerprint, require
from path_contour_review import CLOSED, PROFILES, group_sites, output_json, output_table

BASE = CURRENT.parent / "irregular-1224"
# These inputs are derived by separate replays. Never substitute a newer binary.
PINS = {
    ORIGINAL: (
        "6d0b85b225aade70360f5362051bce24d8859a96f86f513e189a901bada1e7e0",
        "84cd53f8c153b5749ff72f03ee2a03b37e3d486698b2f8d3f9fd96b0577725ce",
    ),
    PREVIOUS: (
        "fcf301d5f24df592ebdd54961e56eb74a6fb086ae9c7e4ca005449cb88a36625",
        "341e56dda1b2a7f2e881b941c1b21aab2c82d967d3c33866bc045f293f318e4f",
    ),
    CURRENT: (
        "d61b0143d66ee6f4d62c6443de431bc4612b3331f060481a9ec9468ce438f701",
        "d0b977ef6d4e9889906ffeb74ca999131d15de9eec268989f8339c87c47edbcf",
    ),
}
EXPECTED = "1c221cfe7ccb0eec63c72ce256fb92f6737fa079c84a372cf44f7b42982611e5"


def values(host, rows):
    """Match every result byte. Only 0 times infinity has two expected NaN signs."""
    neutral = []
    for row in rows:
        item = {k: v for k, v in row.items() if k not in ("markers", "work")}
        case = row["case"]
        if case.startswith("inner-") and case.endswith("-inf"):
            n = int(case.split("-")[1])
            require(n in (3, 4, 5, 17, 33), case)

            def pattern(sign):
                first = (sign << 63) | 0x7FF8000000000000
                return sha256(
                    struct.pack("<Q", first) + struct.pack("<d", float("inf")) * (n - 1)
                ).hexdigest()

            require(
                item["result"]
                == [[n], "<f8", pattern(int(host in ("bill", "george2")))],
                case,
            )
            item["result"] = [[n], "<f8", pattern(0)]
        neutral.append(item)
    require(
        len(neutral) == 186 and fingerprint(neutral) == EXPECTED,
        "wrong irregular results",
    )


def controls(data, host, binary, points):
    require(data["binary"] == binary, "wrong irregular binary")
    require(
        data["script"] == pc.sha(Path(__file__).with_name("irregular_calls.py")),
        "wrong irregular driver",
    )
    rows = data["records"]
    values(host, rows)
    calls = []
    for r in rows:
        case = r["case"]
        if points is None:
            require("work" not in r and "markers" not in r, case)
            continue
        require(
            len(r["work"]) == 34 and all(type(t) is int and t >= 0 for t in r["work"]),
            case,
        )
        visits = r["markers"]
        require(
            visits
            and all(
                k == str(int(k))
                and 0 <= int(k) < len(points)
                and type(v) is int
                and v > 0
                for k, v in visits.items()
            ),
            case,
        )
        for k, v in visits.items():
            i = int(k)
            if i and points[i - 1].get("evaluated"):
                require(v <= visits.get(str(i - 1), 0), (case, k, "excess visits"))
        calls.append(dict(node="irregular/" + case, status="passed", markers=visits))
    return calls


def width_proofs(name, observations):
    evidence = observations[
        "nvarray/_binary_math.pxi/_logical_float_not/guard/c4e9c43f6b6711d4/1"
    ]
    require(
        int(evidence["entered"]) > 0
        and evidence["entered_by"]
        and int(evidence["rejected"]) == 0
        and "equal double and uint64_t widths" in evidence["proof"],
        (name, "unproved width"),
    )
    why = (
        "The binary64 guard at _binary_math.pxi:470 was true for "
        + evidence["entered_by"]
        + ". "
    )
    dead = {
        (BINARY, 6504): (
            why
            + "The double specialization returns at 6503. The integer specialization omits the entire double block."
        )
    }
    for line in (6651, 6652, 6656, 6657, 6661):
        dead[BINARY, line] = (
            why
            + "The identical test at 6614 selects a return for both finite and NaN bounds before line 6651."
        )
    return dead


def review(current, write):
    baseline = CURRENT if current else PREVIOUS
    source = CURRENT if current else ORIGINAL
    target = BASE / ("combined" if current else "contour")
    if write:
        target.mkdir(exist_ok=True, parents=True)
    for folder in {baseline, source}:
        name = "required-sites.csv.gz" if folder == ORIGINAL else "open-paths.csv.gz"
        require(
            (pc.sha(folder / "manifest.json"), pc.sha(folder / name)) == PINS[folder],
            "wrong base inventory",
        )
    builds = pc.document(source / "manifest.json")
    if current:
        require(
            builds["source"] == fingerprint(pc.source_hashes(pc.ROOT)) == SOURCE,
            "source mismatch",
        )
    prior = pc.read(baseline / "open-paths.csv.gz")
    pending = defaultdict(dict)
    details = []
    inputs = {}
    for host in pc.HOSTS:
        for mode in ("release", "native", "common"):
            name = host + "-" + mode
            prefix = "" if current else "prior"
            path = ROOT / (host + "-data") / ("irregulars" + prefix + mode + ".json.gz")
            inputs[name] = pc.sha(path)
            if current and name == "fluffy-native":
                example = BASE / "fluffy-native.json.gz"
                if write:
                    example.write_bytes(path.read_bytes())
                require(pc.sha(example) == inputs[name], "wrong mutation test trace")
            data = pc.document(path)
            if mode == "release":
                controls(
                    data, host, builds["profiles"][host + "-native"]["release"], None
                )
                continue
            points = pc.document(source / name / "path-sites.json.gz")
            marker = fingerprint(
                [{k: v for k, v in r.items() if k != "selected"} for r in points]
            )
            require(
                marker == (MARKERS if current else ORIGINAL_MARKERS),
                "wrong instrumentation",
            )
            calls = controls(data, host, builds["profiles"][name]["diagnostic"], points)
            dead = {}
            if current:
                observed = {
                    r["id"]: r for r in pc.read(source / (name + "-sites.csv.gz"))
                }
                dead = width_proofs(name, observed)
            records = pc.coverage_rows(
                prior, points, dict(results={}, markers={}, subjects={}), calls
            )
            for r, extra in zip(prior, records, strict=True):
                require(extra["id"] == r["id"], "site mismatch")
                status = r[name]
                if not status:
                    continue
                original = dict(
                    status=status,
                    entered=int(status == "taken only"),
                    rejected=int(status == "rejected only"),
                )
                changed = reconcile(r, original, extra, dead, {})
                details.append(dict(profile=name, **changed))
                if changed["status"] not in CLOSED:
                    pending[r["id"]][name] = changed["status"]
    opened = [
        dict(
            r,
            open_count=len(pending[r["id"]]),
            **{n: pending[r["id"]].get(n, "") for n in PROFILES},
        )
        for r in prior
        if r["id"] in pending
    ]
    require(len(details) == sum(int(s["open_count"]) for s in prior), "missing results")
    output_table(target / "site-review.csv.gz", details, write)
    output_table(target / "open-paths.csv.gz", opened, write)
    output_table(target / "open-path-groups.csv", group_sites(opened), write)
    summary = dict(
        schema=1,
        source=builds["source"],
        inputs=inputs,
        calls=186,
        open_sites=len(opened),
        closed_here=len(prior) - len(opened),
        open_everywhere=sum(s["open_count"] == 10 for s in opened),
        open_build_sites=sum(s["open_count"] for s in opened),
        decisions=Counter(r["status"] for r in details),
    )
    output_json(target / "manifest.json", summary, write)
    print(target.name, {k: v for k, v in summary.items() if type(v) is int}, flush=True)
    return summary


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--write", action="store_true")
    parser.add_argument("--strict", action="store_true")
    args = parser.parse_args()
    reports = [review(flag, args.write) for flag in (False, True)]
    if args.strict and any(s["open_sites"] for s in reports):
        raise SystemExit(1)
