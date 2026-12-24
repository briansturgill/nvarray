"""Mutation tests for the release, trace and binary64 cross-checks."""

from copy import deepcopy

import pytest

from irregular_review import BASE, CURRENT, controls, pc, width_proofs


@pytest.fixture(scope="module")
def sample():
    folder = CURRENT / "fluffy-native"
    points = pc.document(folder / "path-sites.json.gz")
    expected = pc.document(CURRENT / "manifest.json")["profiles"]["fluffy-native"]
    original = pc.document(BASE / "fluffy-native.json.gz")
    return points, expected["diagnostic"], original


@pytest.mark.parametrize(
    "field",
    [
        "missing",
        "repeat",
        "value",
        "nan",
        "marker",
        "work",
        "negative",
        "binary",
        "driver",
        "release",
    ],
)
def test_irregular_controls(sample, field):
    points, binary, original = sample
    assert len(controls(original, "fluffy", binary, points)) == 186
    changed = deepcopy(original)
    rows = changed["records"]
    if field == "missing":
        rows.pop()
    elif field == "repeat":
        rows[-1] = rows[0]
    elif field == "value":
        rows[0]["result"][-1] = "a" * 64
    elif field == "nan":
        row = next(r for r in rows if r["case"] == "inner-17-inf")
        row["result"][-1] = "b" * 64
    elif field == "marker":
        rows[0]["markers"][str(len(points))] = 1
    elif field == "negative":
        m = rows[0]["markers"]
        m[next(iter(m))] = -1
    elif field == "work":
        rows[0]["work"].pop()
    elif field == "binary":
        changed["binary"] = "wrong"
    elif field == "driver":
        changed["script"] = "wrong"
    else:
        points = None
    with pytest.raises(ValueError):
        controls(changed, "fluffy", binary, points)


@pytest.mark.parametrize(
    "field,value",
    [("entered", 0), ("rejected", 1), ("entered_by", ""), ("proof", "unrelated")],
)
def test_width_proof_needs_the_local_guard(field, value):
    name = "bill-common"
    rows = {r["id"]: r for r in pc.read(CURRENT / (name + "-sites.csv.gz"))}
    proof = width_proofs(name, rows)
    assert {line for _, line in proof} == {6504, 6651, 6652, 6656, 6657, 6661}
    (witness,) = [
        r for k, r in rows.items() if "_logical_float_not/guard/c4e9c43f6b6711d4/" in k
    ]
    witness[field] = value
    with pytest.raises(ValueError):
        width_proofs(name, rows)
