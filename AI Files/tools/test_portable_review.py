"""Ensure that partial selections and observations cannot justify exclusions."""

import pytest

from combined_compiler import DIAGNOSTIC
from destination_review import ORIGINAL
from iterator_calls import passing
import path_coverage as pc
import portable_review as review
from protocol_review import predicate_visits, validate


@pytest.mark.parametrize("current", [False, True])
def test_portable_selection_and_extent(current):
    source = DIAGNOSTIC if current else ORIGINAL
    arm = pc.document(source / "fred-common/path-sites.json.gz")
    native = pc.document(source / "fred-native/path-sites.json.gz")
    assert review.portable(arm, current, True)
    assert not review.portable(native, current, False)
    with pytest.raises(ValueError):
        review.portable(native, current, True)
    for line in (108, 116, 4440, 9120 if current else 9118, 9904 if current else 9902):
        (i,) = [
            i
            for i, r in enumerate(arm)
            if r["source"] == "nvarray/_platform.pxi" and r["line"] == line
        ]
        r = arm[i]
        for changes in (
            [],
            [r, r],
            [dict(r, selected=not r["selected"])],
            [dict(r, last=r["last"] + 1)],
        ):
            with pytest.raises(ValueError):
                review.portable(arm[:i] + changes + arm[i + 1 :], current, True)


@pytest.mark.parametrize(
    "direction,allowed",
    [(True, "taken only"), (False, "rejected only"), (None, "unentered")],
)
def test_direction_requires_consistent_observation(direction, allowed):
    for status in (
        "taken only",
        "rejected only",
        "unentered",
        "both outcomes",
        "body entered",
    ):
        if status == allowed:
            assert review.site_proof(status, direction, "proof") == "proof"
        else:
            with pytest.raises(ValueError):
                review.site_proof(status, direction, "proof")


def test_compiler_constraints():
    for common in (True, False):
        for op in range(6):
            name = f"long nvarray_predicate_stride_two<{op}>(double const*, unsigned char*, long)"
            assert bool(review.function_proof(name, common)) == (op >= 3)
        for kind in ("int", "double", "unsigned char"):
            name = f"void nvarray_cumulative_transposed<{kind}, {kind}, unsigned long, true>(x)"
            assert bool(review.function_proof(name, common)) == (
                kind == "unsigned char" or kind == "double" and common
            )


@pytest.mark.parametrize(
    "n,blocks,tail", [(8, 0, 8), (9, 1, 1), (16, 1, 8), (17, 2, 1), (511, 63, 7)]
)
def test_deinterleave_respects_read_extent(n, blocks, tail):
    counts = predicate_visits(n, True)
    assert counts[30, False] == blocks and counts[67, False] == tail
    case = ("predicate", n, "isnan", 2)
    assert validate(case, counts, True) == "stride checks"
    for site in ((67, False), (67, True), (30, True)):
        damaged = counts.copy()
        damaged[site] -= 1
        with pytest.raises(ValueError):
            validate(case, damaged, True)


def test_rejected_iterator_cases_receive_no_credit():
    for protocol in (4, 5):
        for consumed in (0, 2):
            assert not passing(("iterator", False, True, consumed, protocol))
            assert passing(("iterator", True, True, consumed, protocol))
            assert passing(("iterator", False, False, consumed, protocol))


def test_period_must_be_checked_before_the_residue():
    with pytest.raises(ValueError):
        validate(
            ("divmod", 32, 3, False),
            {(3486, True): 1, (3486, False): 1, (3498, True): 1},
            True,
        )


@pytest.mark.parametrize("current", [False, True])
def test_helpers_require_both_arms_of_each_build_guard(current):
    source = DIAGNOSTIC if current else ORIGINAL
    points = pc.document(source / "fred-common/path-sites.json.gz")
    for file, lines in (
        ("_kernels/platform.h", (7, 9, 12, 14, 17, 19, 29, 34, 58, 63)),
        ("_search.pxi", (1331, 1377)),
        ("_platform.pxi", (1619, 1625)),
    ):
        for line in lines:
            (idx,) = [
                i
                for i, point in enumerate(points)
                if point["source"] == "nvarray/" + file and point["line"] == line
            ]
            point = points[idx]
            for changed in (
                [],
                [point, point],
                [dict(point, last=point["last"] + 1)],
                [dict(point, selected=not point["selected"])],
                [dict(point, directive="elif")],
            ):
                with pytest.raises(ValueError):
                    review.portable(
                        points[:idx] + changed + points[idx + 1 :], current, True
                    )


@pytest.mark.parametrize("prefix", ["", "void ", "void __cdecl "])
@pytest.mark.parametrize("family", sorted(review.BLOCKED))
def test_only_exact_portable_caller_families(prefix, family):
    stem = prefix + "nvarray_" + family
    for suffix in ("(x)", "<false>(x)"):
        assert review.function_proof(stem + suffix, True)
        assert not review.function_proof(stem + suffix, False)
        assert not review.function_proof(stem + "_other" + suffix, True)
    assert not review.function_proof(stem, True)
