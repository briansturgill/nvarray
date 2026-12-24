"""Reconcile portable and native compiler counters with the additional isolated probes."""

import argparse
from collections import Counter, defaultdict
from pathlib import Path
import re
import shutil
from tempfile import TemporaryDirectory

import buffer_matrix_review
from capture_storage import check_capture
import compiler_records as counters
import compiler_supplement
import contour_profile
from iterator_calls import passing
from combined_compiler import BASE as COMPILED, DIAGNOSTIC, RAW
from combined_review import ROOT, SOURCE
from matrix_review import BASE as MATRIX
from irregular_review import BASE as IRREGULAR
from msvc_pgo_inventory import inventory
from path_contour_check import fingerprint, require
from path_contour_review import PROFILES, output_json, output_table
import path_coverage as pc
from scope_review import BASE as SCOPE
from template_review import OPEN

BASE = COMPILED.parent / "supplement-1224"


def check_inputs(host, mode, info, group, *, original=False):
    drivers = {
        "supplements": compiler_supplement.DRIVERS,
        "modes": {"matrix_mode": "modecalls"},
        "formats": {"buffer_matrix": "formats"},
        "shared": contour_profile.DRIVERS,
        "flushes": {"flush": "flushcalls"},
        "valid": {"iterator": "validprotocols"},
        "mirrors": {"mirror": "mirrors"},
        "quotients": {"quotient": "quotients"},
        "teamcalls": {"team": "teamcalls"},
        "teamrepeat": {"team_repeat": "teamrepeat"},
        "wakecalls": {"wake": "wakecalls"},
        "selectiondata": {"selection": "selectiondata"},
        "boundarydata": {"boundary": "boundarydata"},
        "accessdata": {"access": "accessdata"},
        "threedata": {"three": "threedata"},
        "singledata": {"single": "singledata"},
        "nanprobedata": {"nanprobe": "nanprobedata"},
        "directeddata": {"directed": "directeddata"},
        "precisedata": {"precise": "precisedata"},
        "optiondata": {"option": "optiondata"},
        "layoutdata": {"layout": "layoutdata"},
    }[group]
    previous = original or group == "shared"
    location = pc.ROOT / "build/audit-frontier-1223" if previous else RAW
    path = location / group / host / mode
    receipt = pc.document(path / "receipt.json")
    require(
        receipt["binary"] == info["binary"] and receipt["mode"] == mode,
        "wrong profile build",
    )
    require(
        receipt["collector"] == pc.sha(Path(compiler_supplement.__file__)),
        "wrong profile collector",
    )
    check_capture(path, receipt["files"])
    data = ROOT / (host + "-data")
    prefix = "prior" if previous else ""
    tests = 0
    for script, label in drivers.items():
        raw = pc.document(path / (label + ".json.gz"))
        if group == "valid":
            label = "protocols"
        expanded = label in ("edges", "routes", "math")
        control = (
            data / "expanded" / (label + "-" + mode + ".json.gz")
            if expanded
            else data / (label + prefix + mode + ".json.gz")
        )
        marker = pc.document(control)
        if group == "precisedata":
            full, size = check_inputs(
                host, mode, info, "directeddata", original=original
            )
            require(
                size == 770
                and marker["probe"]
                == raw["probe"]
                == pc.sha(Path(__file__).with_name("directed_calls.py")),
                "wrong directed-mode control",
            )
            require(
                pc.document(full / "directeddata.json.gz")["binary"] == raw["binary"],
                "wrong full profile",
            )
        if group == "valid":
            # Verify the complete reproduction too. Only passing cases enter
            # the separate compiler capture used below.
            full = location / "iterator" / host / mode
            meta = pc.document(full / "receipt.json")
            check_capture(full, meta["files"])
            complete = pc.document(full / "protocols.json.gz")
            require(
                meta["binary"] == info["binary"] == complete["binary"]
                and meta["collector"] == pc.sha(Path(compiler_supplement.__file__)),
                "changed full probe",
            )
            require(
                dict(complete, binary=marker["binary"]) == marker
                and marker["driver"]
                == raw["probe"]
                == pc.sha(Path(__file__).with_name("protocol_calls.py")),
                "protocol divergence",
            )
            marker = dict(
                marker,
                driver=raw["driver"],
                probe=marker["driver"],
                records=[r for r in marker["records"] if passing(r["case"])],
            )
        require(
            raw["binary"] == info["binary"] and raw["binary"] != marker["binary"],
            "missing independent build",
        )
        require(
            raw.get("driver", raw.get("script"))
            == pc.sha(Path(__file__).with_name(script + "_calls.py")),
            "wrong probe",
        )
        if group in ("teamcalls", "teamrepeat", "wakecalls"):
            # The controller and compiler runs schedule workers independently.
            # Check dispatch and completion separately and compare every result.
            from team_review import check
            import probe_review

            src = probe_review.ORIGINAL if previous else probe_review.CURRENT
            points = pc.document(src / (host + "-" + mode) / "path-sites.json.gz")
            indices = probe_review.markers(points, not previous)
            for report, build in ((raw, info["binary"]), (marker, marker["binary"])):
                if group == "wakecalls":
                    import wake_review

                    wake_review.check(report, build, host, mode, not previous, indices)
                    continue
                check(
                    report,
                    build,
                    host,
                    mode,
                    not previous,
                    indices,
                    repeat=group == "teamrepeat",
                )
            require(
                [(r["case"], r["result"]) for r in raw["records"]]
                == [(r["case"], r["result"]) for r in marker["records"]],
                "changed worker workload",
            )
            tests += len(raw["records"])
            continue
        # The OS linker may stamp different times on the two control libraries.
        strip = (
            {"helper", "binary"} if label in ("modecalls", "flushcalls") else {"binary"}
        )
        require(
            {k: v for k, v in raw.items() if k not in strip}
            == {k: v for k, v in marker.items() if k not in strip},
            ("changed probe or actual dispatch", host, mode, label),
        )
        if label == "flushcalls":
            require(len(raw["helper"]) == 64, "wrong flush controls")
        if label == "modecalls":
            require(
                len(raw["helper"]) == 64 and raw["flush"] == 1, "wrong flush control"
            )
        tests += len(raw["records"])
    return path, tests


def key(row, host):
    if host in ("bill", "fred"):
        return (row["mangled"], row["function"], int(row["static_instructions"]))
    fields = ("counters",) if host == "theburrow" else ("blocks", "branches")
    return (
        row["generated_source"],
        int(row["generated_line"]),
        row["function"],
        *(int(row[k]) for k in fields),
    )


def additional(raw, host, base, count):
    if host in ("bill", "fred"):
        report = (raw / "merge.log").read_text(errors="replace")
        lost = re.findall(
            r"([\d.]+)% of the counts were dropped due to overflow", report
        )
        require(lost == ["0.0"] * count, "incomplete or lossy merge")
        require(
            (raw / "clear.log").read_text().strip()
            and "error" not in (raw / "clear.log").read_text().lower(),
            "invalid PGO reset",
        )
        with TemporaryDirectory() as tmp:
            output = Path(tmp) / "inventory.csv"
            decoder = shutil.which("llvm-undname")
            require(decoder, "llvm-undname required")
            inventory(
                check_capture(raw, pc.document(raw / "receipt.json")["files"]),
                output,
                decoder,
            )
            for r in pc.read(output):
                yield key(r, host), int(r["calls"])
    elif host == "theburrow":
        with TemporaryDirectory() as tmp:
            folder = Path(tmp)
            (folder / "llvm-functions.txt").symlink_to(raw / "llvm-functions.txt")
            (folder / "demangled.json").symlink_to(base / "demangled.json")
            for r in counters.apple_counts(folder):
                yield (*r[:3], r[4]), r[3]
    else:
        for r in counters.gcc_counts(raw):
            yield (*r[:3], r[4], r[6]), r[3]


def align(keys, events):
    """Avoid assigning hits across identical demangled overloads."""
    found = defaultdict(list)
    for k, v in events:
        require(type(v) is int and v >= 0, "invalid function count")
        found[k].append(v)
    require(
        Counter(keys) == {k: len(v) for k, v in found.items()},
        "changed compiler inventory",
    )
    return [found[k][0] if len(found[k]) == 1 else None for k in keys]


def profile(name, write):
    host, mode = name.split("-")
    info = pc.document(COMPILED / (name + ".json"))
    original = RAW / (host + "-data") / mode / "native-coverage"
    csv = original / "native-functions.csv"
    require(
        pc.sha(csv) == info["inputs"][mode + "/native-coverage/native-functions.csv"],
        "original counters",
    )
    if host == "theburrow":
        require(
            pc.sha(original / "demangled.json")
            == info["inputs"][mode + "/native-coverage/demangled.json"],
            "changed demangling",
        )
    rows = pc.read(csv)
    keys = [key(r, host) for r in rows]
    zeros = {
        int(r["record"]): r for r in pc.read(COMPILED / (name + "-functions.csv.gz"))
    }
    scopes = {
        int(r["record"]): r for r in pc.read(SCOPE / "combined" / (name + ".csv.gz"))
    }
    require(
        {i for i, r in enumerate(rows, 1) if int(r["calls"]) == 0} == set(zeros),
        "lost zero",
    )
    samples = {}
    inputs = {}
    workload = {}
    for group, n in [
        ("supplements", len(compiler_supplement.DRIVERS)),
        ("modes", 1),
        ("formats", 1),
    ]:
        raw, workload[group] = check_inputs(host, mode, info, group)
        inputs[group] = pc.sha(raw / "receipt.json")
        samples[group] = align(keys, additional(raw, host, original, n))
    decisions = []
    for i, r in sorted(zeros.items()):
        original = rows[i - 1]
        require(original["function"] == r["function"], "wrong zero record")
        if i in scopes:
            require(
                scopes[i]["function"] == r["function"] and r["status"] in OPEN,
                "wrong slot",
            )
            r = dict(r, status=scopes[i]["status"], evidence=scopes[i]["evidence"])
        counts = {g: v[i - 1] for g, v in samples.items()}
        seen = any(counts.values())
        require(
            not seen
            or r["status"] not in ("excluded by source", "no static instructions"),
            ("observed exclusion", r),
        )
        state = "supplement observed" if seen and r["status"] in OPEN else r["status"]
        decisions.append(
            dict(
                record=i,
                function=r["function"],
                original=r["status"],
                **counts,
                status=state,
                evidence=r["evidence"],
            )
        )
    totals = Counter(r["status"] for r in decisions)
    result = dict(
        binary=info["binary"],
        inputs=inputs,
        calls=workload,
        zero=len(decisions),
        decisions=totals,
        remaining=sum(totals[k] for k in OPEN),
    )
    output_table(BASE / (name + ".csv.gz"), decisions, write)
    output_json(BASE / (name + ".json"), result, write)
    print(
        name,
        totals["supplement observed"],
        "new entries",
        result["remaining"],
        "open",
        flush=True,
    )
    return result


def review(write=False, names=None):
    if write:
        BASE.mkdir(exist_ok=True)
    require(fingerprint(pc.source_hashes(pc.ROOT)) == SOURCE, "changed checkout")
    for folder, expected in [
        (
            DIAGNOSTIC,
            "d61b0143d66ee6f4d62c6443de431bc4612b3331f060481a9ec9468ce438f701",
        ),
        (
            IRREGULAR / "combined",
            "e99913af76c449019e83f1ed657fcaae1e56c336cff89cec0190881de73fb751",
        ),
        (
            MATRIX / "combined",
            "57d5a28b0c299dbb712885fe2226c6c4bca941e21baedd573a269a2bed46c142",
        ),
    ]:
        require(pc.sha(folder / "manifest.json") == expected, "missing probe review")
    buffer_matrix_review.review()
    profiles = {name: profile(name, write) for name in names or PROFILES}
    counts = Counter()
    for info in profiles.values():
        counts.update(info["decisions"])
    summary = dict(
        schema=1,
        source=SOURCE,
        profiles=profiles,
        decisions=counts,
        zero=sum(counts.values()),
        remaining=sum(counts[k] for k in OPEN),
    )
    if not names:
        output_json(BASE / "manifest.json", summary, write)
    print(dict(counts), summary["remaining"], flush=True)
    return summary


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--profile", choices=PROFILES, action="append")
    parser.add_argument("--strict", action="store_true")
    parser.add_argument("--write", action="store_true")
    args = parser.parse_args()
    if args.strict and args.profile:
        parser.error("strict review requires all ten profiles")
    result = review(args.write, args.profile)
    if args.strict and result["remaining"]:
        raise SystemExit(1)
