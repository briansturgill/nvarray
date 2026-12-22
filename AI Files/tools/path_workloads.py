"""Validate the SciPy filter matrix and the frequency-weighted timing report."""

from collections import Counter, defaultdict
import math
from statistics import mean, median

from path_inventory import read


def call_issues(data, expected_binary, expected_script):
    """Require every substituted SciPy call to reach the measured replacement."""
    from path_scipy_calls import NAMES, SIZES, SEED

    errors = []
    if (
        data["binary"] != expected_binary
        or data["script"] != expected_script
        or data["seed"] != SEED
        or not data["scipy"]
        or not data["numpy"]
    ):
        errors.append("wrong SciPy call build, fixture or script")
    required = Counter(
        (name, n, *probe) for name, probe in NAMES.items() for n in SIZES
    )
    actual = Counter()
    for row in data["records"]:
        key = (row["name"], row["n"], row["operation"], row["calls"])
        actual[key] += 1
        if (
            row["iterations"] < 1
            or not 0 <= row["max_error"] <= 5e-14
            or any(
                len(row[k]) != 10 or any(not math.isfinite(v) or v <= 0 for v in row[k])
                for k in ("numpy_ns", "nvarray_ns")
            )
        ):
            errors.append(f"incomplete or incorrect SciPy call {key}")
    if actual != required:
        errors.append("missing, duplicate or bypassed SciPy call")
    return errors


def filter_issues(data, expected_binary, expected_script):
    from path_scipy_filter import cases, SEED

    errors = []
    if (
        data["binary"] != expected_binary
        or data["script"] != expected_script
        or data["seed"] != SEED
        or not data["scipy"]
        or not data["numpy"]
    ):
        errors.append("wrong SciPy filter build, fixture or script")
    actual = []
    for r in data["records"]:
        axes = None if r["axes"] is None else tuple(r["axes"])
        key = (
            axes,
            tuple(r["size"]),
            r["origin"],
            r["mode"],
            r["footprint"],
            r["method"],
            r["reuse"],
        )
        actual.append(key)
        exceeds_rank = (
            r["method"] == "vectorized" and not r["footprint"] and len(r["size"]) > 1
        )
        if exceeds_rank:
            if (
                r["status"] != "rank limit"
                or "one to four dimensions" not in r["reason"]
            ):
                errors.append(f"unexpected SciPy rank outcome {key}")
        elif (
            r["status"] != "matched"
            or r["points"] != 1716
            or not 0 <= r["max_error"] <= 2.1e-14
            or any(len(r[k]) != 6 or min(r[k]) <= 0 for k in ("numpy_ns", "nvarray_ns"))
        ):
            errors.append(f"incomplete SciPy filter case {key}")
    if Counter(actual) != Counter(cases()):
        errors.append("missing or duplicate SciPy filter cases")
    return errors


def filter_totals(data):
    """Sum paired per-configuration medians including all callback overhead."""
    grouped = defaultdict(list)
    for row in data["records"]:
        if row["status"] == "matched":
            grouped[row["method"], row["footprint"], row["reuse"]].append(row)
    for (method, footprint, reuse), records in sorted(grouped.items()):
        n, v = (
            sum(median(r[key]) for r in records) / 1e6
            for key in ("numpy_ns", "nvarray_ns")
        )
        yield dict(
            method=method,
            footprint=footprint,
            reuse=reuse,
            cases=len(records),
            numpy_ms=n,
            nvarray_ms=v,
            ratio=n / v,
            max_error=max(r["max_error"] for r in records),
        )


def timing_issues(directory, *, compressed=False):
    """Recompute the operation totals from raw strata, including skipped work."""
    errors = []
    strata = defaultdict(list)
    suffix = ".csv.gz" if compressed else ".csv"
    for r in read(directory / ("timings" + suffix)):
        strata[r["stratum"]].append(r)
    required = Counter()
    for r in read(directory / ("timed-results-operations" + suffix)):
        if r["status"] == "matched":
            # The replay logger records the attribute name. The timer
            # qualifies the two attributes intercepted on np.linalg.
            name = r["operation"]
            if name in ("norm", "det"):
                name = "linalg." + name
            required[name] += int(r["calls"])
        if r["status"] == "mismatch":
            errors.append(f'SciPy mismatch {r["operation"]}')
    calls = Counter()
    groups = defaultdict(list)
    for key, rows in strata.items():
        n = int(rows[0]["calls_in_stratum"])
        name = rows[0]["operation"]
        calls[name] += n
        if (
            n <= 0
            or len(rows) != min(n, 3)
            or len({r["sample"] for r in rows}) != len(rows)
            or any(
                r["operation"] != name
                or int(r["calls_in_stratum"]) != n
                or r["status"] != "matched"
                or int(r["iterations"]) < 1
                or min(float(r["numpy_ns"]), float(r["nvarray_ns"])) <= 0
                or not math.isclose(
                    float(r["ratio"]) * float(r["nvarray_ns"]), float(r["numpy_ns"])
                )
                for r in rows
            )
        ):
            errors.append(f"invalid SciPy stratum {key}")
            continue
        for label in (
            name,
            "TOTAL",
            *(() if name == "mean" else ("TOTAL excluding mean",)),
        ):
            groups[label].append((n, rows))
    if not calls or required != calls:
        errors.append("timed SciPy call counts differ from replay")
    summary = read(directory / ("timing-operations" + suffix))
    if Counter(row["operation"] for row in summary) != Counter(groups.keys()):
        errors.append("missing or duplicate SciPy operation totals")
    for r in summary:
        name = r["operation"]
        parts = groups[name]
        if not parts:
            continue
        seconds = [
            sum(n * mean(float(x[field]) for x in samples) for n, samples in parts)
            / 1e9
            for field in ("numpy_ns", "nvarray_ns")
        ]
        if (
            sum(n for n, _ in parts) != int(r["calls_represented"])
            or len(parts) != int(r["strata"])
            or sum(len(samples) for _, samples in parts) != int(r["samples"])
            or any(
                not math.isclose(float(r[k]), v)
                for k, v in zip(
                    ("numpy_seconds", "nvarray_seconds", "numpy_over_nvarray"),
                    (*seconds, seconds[0] / seconds[1]),
                    strict=True,
                )
            )
        ):
            errors.append(f"invalid weighted SciPy timing for {name}")
    return errors
