"""Mutations of the December search and reduction supplement."""

import pytest

from path_contour_review import BASE as CONTOUR
import path_coverage as pc
from route_check import check
from route_review import BASE, combine


@pytest.fixture(scope="module")
def native():
    name = "fluffy-native"
    points = pc.document(CONTOUR / name / "path-sites.json.gz")
    binary = pc.document(CONTOUR / "manifest.json")["profiles"][name]["diagnostic"]
    return points, binary


@pytest.mark.parametrize(
    "case,change",
    [
        ("search-head-64-left", 32),
        ("search-batch-71-left", 43),
        ("search-tail-64-right", 50),
        ("interp-startnan", 2083),
        ("interp-startnan", "numpy"),
        ("interp-flat", 2105),
        ("interp-near", 2053),
        ("identity-amin-int--1-7", 781),
        ("identity-amax-float-2-129", 787),
        ("mode-bounds-raise", 2782),
        ("badbool-4", "error"),
        ("pairs-maximum-65-bad", 2347),
        ("pairs-fmax-65-valid", 2390),
        ("pairs-fmax-65-valid", "work"),
        ("pairs-minimum-64-tuple", "output"),
        ("pairs-minimum-64-tuple", "driver"),
    ],
)
def test_altered_evidence(native, case, change):
    points, binary = native
    data = pc.document(BASE / "fluffy-native.json.gz")
    row = next(r for r in data["records"] if r["case"] == case)
    if isinstance(change, int):
        key = next(k for k in row["markers"] if points[int(k)]["line"] == change)
        row["markers"][key] += 1
    elif change == "work":
        row["work"][31] += 8
    elif change == "driver":
        data["driver"] = "0" * 64
    elif change == "error":
        row["error"] = "OverflowError"
    else:
        row[change] = "00" * (len(row[change]) // 2)
    with pytest.raises(ValueError):
        check(data, points, "fluffy", "native", binary)


def test_prior_status_and_counts():
    old = dict(id="sample", status="taken only", entered="8", rejected="0")
    delta = dict(
        id="sample",
        before="taken only",
        status="both outcomes",
        entered="1",
        rejected="9",
    )
    assert combine(old, delta) == dict(
        id="sample", status="both outcomes", entered=9, rejected=9
    )
    for changed in (None, dict(delta, id="other"), dict(delta, before="unentered")):
        with pytest.raises(ValueError):
            combine(old, changed)


@pytest.mark.parametrize(
    "name,change",
    [
        ("log-65-regular-1", 3811),
        ("log-129-last-1", 3812),
        ("arcsinh-129-first-1", 3820),
        ("arctan-65-regular-1", 3828),
        ("exp-129-regular-1", 3838),
        ("exp-129-regular-1", "flush"),
        ("log-32-regular-0", "helper"),
        ("exp-32-middle-1", "output"),
    ],
)
def test_environment_evidence(native, name, change):
    from environment_check import check as environment_check
    from frontier_review import BASE as PREVIOUS

    points, binary = native
    data = pc.document(BASE / "env-fluffy-native.json.gz")
    helper = pc.document(PREVIOUS / "fluffy-native.json.gz")["helper"]
    ref = pc.document(BASE / "env-fluffy-release.json.gz")["records"]
    row = next(r for r in data["records"] if r["case"] == name and r["vector"])
    if change == "helper":
        data["helper"] = "0" * 64
    elif change == "output":
        row["values"] = "00" * (len(row["values"]) // 2)
    elif change == "flush":
        row["flush"] = 0
    else:
        index = next(
            k
            for k in row["markers"]
            if points[int(k)]["source"] == "nvarray/_platform.pxi"
            and points[int(k)]["line"] == change
        )
        row["markers"][index] += 1
    with pytest.raises((AssertionError, ValueError)):
        environment_check(data, points, "fluffy", "native", binary, helper, ref)
