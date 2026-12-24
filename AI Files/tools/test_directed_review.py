"""Check the exclusion of known failures and validate storage-only differences."""

import copy
import pytest

import directed_calls as driver
import directed_review as directed
from precise_calls import passing
import path_coverage as pc
import probe_review


def test_rounding_failures_are_separate():
    cases = list(driver.cases())
    assert len(cases) == 770
    assert sum(map(passing, cases)) == 745
    failed = [c for c in cases if not passing(c)]
    assert {c[-2:] for c in failed} == {("round", True)}
    for case in failed:
        assert driver.reference(case) != driver.upward_reference(case)


def test_directed_guard_scope():
    case = ("flat", 128, "vecdot", True)
    assert directed.expected(case, "fluffy", "native") == {14699: 1}
    assert directed.expected(case, "george2", "native") == {14640: 1}
    assert directed.expected(case, "bill", "native") == {14638: 1}
    assert not directed.expected(case, "fluffy", "common")
    assert directed.expected(("rows", 33, 3, "ptp", False), "fred", "native") == {
        14927: 49,
        14937: 16,
        14943: 1,
    }


def test_filtered_rejects_wrong_value_or_marker():
    data = probe_review.ROOT / "fluffy-data"
    payload = pc.document(data / "directeddatanative.json.gz")
    filtered = pc.document(data / "precisedatanative.json.gz")
    points = probe_review.markers(
        pc.document(probe_review.CURRENT / "fluffy-native" / "path-sites.json.gz"), True
    )
    assert len(directed.validate_filtered(payload, filtered, points)) == 745
    bad = copy.deepcopy(filtered)
    bad["records"][0]["result"] = []
    with pytest.raises(ValueError):
        directed.validate_filtered(payload, bad, points)
    marker = next(
        k
        for k, v in points.items()
        if v["source"] == "nvarray/_platform.pxi"
        and v["line"] == 14919
        and not v.get("evaluated")
    )
    filtered["records"][0]["markers"][marker] = 1
    with pytest.raises(ValueError):
        directed.validate_filtered(payload, filtered, points)
