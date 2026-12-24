"""Reject incomplete caller sets, unreachable claims with hits and wrong build choices."""

import pytest

from combined_compiler import DIAGNOSTIC
from dispatch_review import exclusions
import dispatch_templates as rules
import path_coverage as pc


def classes():
    rows = []
    for name in sorted(rules.SOURCES):
        for flat in (0, 1):
            n = (12 if name == "unsigned short" else 10) if flat else 2
            for _ in range(n):
                tag = f"<lambda_{len(rows):032x}>"
                rows.append(
                    dict(
                        function=f"bool __cdecl nvarray_visit_numpy_rows<{name}, {flat}, class {tag}>(struct Py_buffer const *, class {tag} const &)",
                        mangled=f"V{tag}@@AEBV{tag}",
                    )
                )
    return rows


def test_partial_observation_does_not_exhaust_a_group():
    rows = classes()
    assert len(rows) == 122
    # The first sorted source is signed int64. Two byte orders for each output.
    assert not rules.visitors(rows, {1, 3, 4, 5})
    proof = rules.visitors(rows, {1, 3, 4, 5, 6})
    assert set(proof) == set(range(7, 13))
    with pytest.raises(ValueError, match="counterexample"):
        rules.visitors(rows, {3, 4, 5, 6, 7})


@pytest.mark.parametrize(
    "change", ["missing", "duplicate", "identity", "unparsed", "overload"]
)
def test_ambiguous_visitor_inventory(change):
    rows = classes()
    if change == "missing":
        rows.pop()
    elif change == "duplicate":
        rows[0] = rows[1]
    elif change == "identity":
        rows[0]["mangled"] = rows[1]["mangled"]
    elif change == "unparsed":
        rows.append(dict(function="int nvarray_visit_numpy_rows<short>()"))
    else:
        rows[0]["function"] = rows[0]["function"].replace("0" * 32, "a" * 32, 1)
    with pytest.raises(ValueError):
        rules.visitors(rows, set())


@pytest.mark.parametrize(
    "source,limit",
    [
        ("unsigned short", 6),
        ("double", 6),
        ("float", 6),
        ("unsigned __int64", 6),
        ("signed char", 2),
        ("unsigned char", 2),
        ("int", 4),
    ],
)
def test_endian_and_conversion_arity(source, limit):
    assert rules.visitor_limit(source, 1) == limit
    assert rules.visitor_limit(source, 0) == (1 if "char" in source else 2)


@pytest.mark.parametrize("op,blocked", [(7, True), (8, False), (13, False), (14, True)])
def test_packed_comparison_range(op, blocked):
    symbol = f"long nvarray_double_compare_loop_neon<{op}>(double const*, double const*, unsigned char*, long)"
    assert bool(rules.reason(symbol, set())) == blocked
    rows = [dict(function=symbol, calls=0)]
    if blocked:
        with pytest.raises(ValueError, match="observed exclusion"):
            exclusions(rows, set(), {1}, False)
        rows[0]["calls"] = 1
        with pytest.raises(ValueError, match="observed exclusion"):
            exclusions(rows, set(), set(), False)


def test_packed_pair_and_square_mapping():
    for name, trailing in (
        ("ordered_arithmetic_pair", ""),
        ("ordered_arithmetic_packed", ", 1, 1"),
        ("parallel::arithmetic_pair", ""),
    ):
        for op in range(5):
            assert bool(
                rules.reason(f"void nvarray_{name}<{op}{trailing}>(double)", set())
            ) == (op > 3)


def test_never_exclude_a_different_lambda():
    first = "void nvarray_dense_column_rows<3, true, double, nvarray_strided_row_loop<3, 0, false, double>(double const*)::{lambda(double, double)#1}>(double)"
    flags = {(rules.ARITH, 726)}
    assert rules.reason(first, flags)
    assert not rules.reason(first, set())
    assert not rules.reason(first.replace("#1", "#2"), flags)
    assert not rules.reason(first.replace("3,", "0,"), flags)


@pytest.mark.parametrize(
    "width,n,truth,arm", [(1, 12, 1, 421), (1, 3, 1, 390), (8, 6, 0, 404)]
)
def test_interleaved_dispatch(width, n, truth, arm):
    symbol = f"void __cdecl nvarray_interleave_group<{width}, {n}, {truth}>(char*)"
    flags = {(rules.ASSEMBLY, arm)}
    assert rules.reason(symbol, flags)
    assert not rules.reason(symbol, set())
    assert not rules.reason(symbol.replace(f", {n},", ", 9,"), flags)


@pytest.mark.parametrize("profile", ["fluffy-native", "george2-native", "fred-common"])
def test_directive_selection_must_be_exact(profile):
    points = pc.document(DIAGNOSTIC / profile / "path-sites.json.gz")
    flags = rules.selectors(points, True)
    assert bool(
        rules.reason("bool nvarray_weighted_period_loop<1>(double*)", flags)
    ) == (profile == "fred-common")
    (i,) = [
        i
        for i, p in enumerate(points)
        if p["source"] == rules.ARITH and p["line"] == 710 and "directive" in p
    ]
    p = points[i]
    for replacements in (
        [],
        [p, p],
        [dict(p, last=700)],
        [dict(p, selected=1)],
        [dict(p, selected=not p["selected"])],
    ):
        with pytest.raises(ValueError):
            rules.selectors(points[:i] + replacements + points[i + 1 :], True)
