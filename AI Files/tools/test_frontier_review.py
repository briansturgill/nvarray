"""Check rejection of falsified work, dispatch, results and source exclusions."""

import ast
import copy
import pytest

import path_coverage as pc
from frontier_check import Review, prefix
from frontier_calls import mask_input
from frontier_proofs import proof_regions, skip_operands
from frontier_review import reconcile
from combined_review import BASE


@pytest.fixture(scope="module")
def profile():
    name = "bill-native"
    data = pc.document(BASE / name / "frontier.json.gz")
    points = pc.document(BASE / name / "path-sites.json.gz")
    binary = pc.document(BASE / "manifest.json")["profiles"][name]["diagnostic"]
    return data, points, binary


def check(data, points, binary):
    trace = Review(points, "bill", "native")
    assert len(trace.validate(data, binary, "native")) == 739
    assert trace.routes["x64 packed"] == 432
    assert not trace.issues


def test_complete_calls(profile):
    check(*profile)


@pytest.mark.parametrize(
    "name,key",
    [
        ("mask-1-4145-1-last-float", 10976),
        ("mask-129-17--2-mixed-bool", 11033),
        ("mask-1-4097--1-full-int", 823),
        ("clip-33-high-signaling", "invalid"),
        ("clip-33-low-quiet", "digest"),
        ("mixed-int-True", 7240),
        ("divide-33-array-False-False", "work"),
        ("divide-33-last-True-True", 99),
        ("divide-33-array-True-False", 112),
        ("divide-7-first-False-False", "warnings"),
        ("divide-15-array-True-False", "flush"),
    ],
)
def test_changed_call(profile, name, key):
    original, points, binary = profile
    data = copy.deepcopy(original)
    row = next(r for r in data["records"] if r["case"] == name)
    if isinstance(key, int):
        marker = next(
            i
            for i in row["markers"]
            if points[int(i)]["line"] == key and not points[int(i)].get("evaluated")
        )
        row["markers"][marker] += 1
    elif key == "work":
        row[key][3] -= 1
        row[key][4] += 1
    elif key in ("flush", "invalid"):
        row[key] ^= 1
    else:
        row[key] = None
    with pytest.raises(ValueError):
        check(data, points, binary)


def test_wrong_binary_and_lost_case(profile):
    data, points, binary = profile
    with pytest.raises(ValueError, match="wrong driver"):
        check(data, points, "0" * 64)
    with pytest.raises(ValueError, match="missing"):
        check(dict(data, records=data["records"][1:]), points, binary)


@pytest.mark.parametrize(
    "n,pattern,offset",
    [
        (4097, "none", 4097),
        (4097, "last", 4096),
        (4112, "last", 4096),
        (4145, "last", 4144),
        (8192, "last", 8128),
        (8192, "mixed", 0),
    ],
)
def test_prefix(n, pattern, offset):
    assert prefix(mask_input(1, n, pattern))[0] == offset


@pytest.mark.parametrize(
    "expr,hidden",
    [
        ("probe() and FLAG", set()),
        ("FLAG and probe()", {"probe"}),
        ("unknown or FLAG or probe()", set()),
        ("not FLAG or probe()", {"probe"}),
        ("FLAG or (probe() and other())", set()),
    ],
)
def test_short_circuit(expr, hidden):
    body = ast.parse(expr, mode="eval").body
    assert {name for name, line in skip_operands(body, dict(FLAG=False))} == hidden


def test_private_mask_callers(profile):
    native = profile[1]
    common = pc.document(BASE / "bill-common/path-sites.json.gz")
    packed = ("nvarray/_indexing_kernels.pxi", 780)
    row = ("nvarray/_platform.pxi", 11013)
    dead, _ = proof_regions(pc.ROOT, native, False)
    assert packed not in dead and row not in dead
    dead, guards = proof_regions(pc.ROOT, common, True)
    assert "NVARRAY_X64_SSE2=0" in dead[packed]
    assert "797" in dead[row]
    assert guards["nvarray/_operator_kernels.pxi", 93, 0][0] is False


def test_observation_defeats_exclusion():
    site = dict(source="unit", line="42", column="0", id="path", kind="guard")
    old = dict(status="unentered", entered="0", rejected="0")
    new = dict(entered=1, rejected=0, entered_by="probe", rejected_by="")
    with pytest.raises(ValueError, match="excluded body"):
        reconcile(site, old, new, {("unit", 42): "excluded"}, {})
    with pytest.raises(ValueError, match="fixed direction"):
        reconcile(site, old, new, {}, {("unit", 42, 0): (False, "excluded")})
    with pytest.raises(ValueError, match="prior proof"):
        reconcile(site, dict(old, status="source proven"), new, {}, {})
    row = reconcile(site, old, new, {}, {})
    assert row["status"] == "taken only"
    previous = dict(old, status="rejected only", rejected="2")
    assert reconcile(site, previous, new, {}, {})["status"] == "both outcomes"


@pytest.mark.parametrize(
    "change",
    [
        "denied",
        "target",
        "exception",
        "early return",
        "scalar fallback",
        "result",
        "outside trace",
    ],
)
def test_failed_allocation_controls(profile, change):
    from buffer_fault_check import check as check_failures

    _, points, binary = profile
    data = pc.document(BASE / "bill-native/failures.json.gz")
    assert len(check_failures(data, points, "bill", "native", binary)) == 22
    rows = {r["case"]: r for r in data["records"]}
    packed = rows["packed-4097-True"]
    if change == "denied":
        packed["denied"] = False
    elif change == "target":
        rows["small-7"]["deny_bytes"] -= 1
    elif change == "exception":
        rows["scatter-33-3"]["error"] = None
    elif change in ("early return", "scalar fallback"):
        line = 786 if change == "early return" else 991
        marker = next(
            k
            for k in packed["markers"]
            if points[int(k)]["source"].endswith("_indexing_kernels.pxi")
            and points[int(k)]["line"] == line
            and not points[int(k)].get("evaluated")
        )
        del packed["markers"][marker]
    elif change == "result":
        packed["digest"] = "0" * 64
    else:
        rows["column-less"]["work"][30] = 1
    with pytest.raises(ValueError):
        check_failures(data, points, "bill", "native", binary)


@pytest.mark.parametrize(
    "name,field",
    [
        ("sin-list-33", 1566),
        ("gather-bool-257-1", 690),
        ("log-0", 195),
        ("columns-1-4-bool", 561),
        ("restore-2", 2461),
        ("rows-1-65", 1492),
        ("divide-64-1", 100),
        ("divide-65--1", "warnings"),
        ("external-mask-(2, 3, 5)", "work"),
        ("gather-float64-128-1", "result"),
        ("bad-bool-35", "error"),
        ("scatter-float64-15-2-scalar", 1159),
    ],
)
def test_boundary_cases(profile, name, field):
    from edge_check import check as check_edges

    _, points, binary = profile
    data = pc.document(BASE / "bill-native/edges.json.gz")
    row = next(r for r in data["records"] if r["case"] == name)
    if isinstance(field, int):
        key = next(k for k in row["markers"] if points[int(k)]["line"] == field)
        row["markers"][key] += 1
    elif field == "work":
        row[field][31] += 1
    elif field == "result":
        row[field] = "00" * (len(row[field]) // 2)
    else:
        row[field] = None
    with pytest.raises(ValueError):
        check_edges(data, points, "bill", "native", binary)


@pytest.mark.parametrize(
    "field", ["error", "seed", "message", "allocation", "guard", "count"]
)
def test_storage_boundary_controls(profile, field):
    from limit_check import check as check_limits

    _, points, binary = profile
    data = pc.document(BASE / "bill-native/limits.json.gz")
    row = next(r for r in data["records"] if r["case"] == "bytes-int-2-F")
    if field == "allocation":
        row["work"][30] = 1
    elif field == "guard":
        key = next(k for k in row["markers"] if points[int(k)]["line"] == 2296)
        row["markers"][key] += 1
    elif field == "count":
        data["records"].pop()
    else:
        row[field] = "altered"
    with pytest.raises(ValueError):
        check_limits(data, points, "bill", "native", binary)


@pytest.mark.parametrize(
    "name,line",
    [
        ("power-512-different-1", 4616),
        ("power-513-not-left-0", 4617),
        ("power-2048-tiny-1", 4644),
        ("power-512-equal-0", 4603),
        ("power-1027-long-0", 4617),
        ("power-512-equal-1", "output"),
        ("power-512-multiple-0", "vector"),
        ("power-511-small-0", "allocation"),
    ],
)
def test_power_period_mutations(name, line):
    from math_check import check as check_math

    host = "george2"
    key = host + "-native"
    pts = pc.document(BASE / key / "path-sites.json.gz")
    binary = pc.document(BASE / "manifest.json")["profiles"][key]["diagnostic"]
    data = pc.document(BASE / key / "math-native.json.gz")
    original = pc.document(BASE / key / "math-release.json.gz")
    row = next(r for r in data["records"] if r["case"] == name and r["vector"])
    if type(line) is int:
        marker = next(k for k in row["markers"] if pts[int(k)]["line"] == line)
        row["markers"][marker] += 1
    elif line == "allocation":
        row["work"][30] += 1
    elif line == "vector":
        row["vector"] = False
    elif line == "output":
        row["values"] = "00" * (len(row["values"]) // 2)
    with pytest.raises((ValueError, AssertionError)):
        check_math(data, pts, host, "native", binary, original["records"])
