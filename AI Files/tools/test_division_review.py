"""Test block partitioning, compiler evidence and template exclusions."""

import pytest
import division_review as review
from combined_compiler import DIAGNOSTIC
from destination_review import ORIGINAL
import path_coverage as pc
from quotient_review import expected


@pytest.mark.parametrize(
    "host,width", [("fluffy", 2), ("fred", 2), ("bill", 4), ("george2", 4)]
)
@pytest.mark.parametrize("sticky", [True, False])
def test_split_broadcast_tail(host, width, sticky):
    case = ("matrix", "floor_divide", 33, 17, "both", "wide", sticky)
    want = expected(case, host, True)
    loop = 1611 if width == 2 else 1646
    assert want[1864, True] == want[1864, False] == 2
    assert want[loop, False] == 510 // width + 51 // width
    assert want[loop, True] == want[loop, False] + 2
    assert want[1672, False] == 510 % width + 51 % width
    assert want[1672, True] == want[1672, False] + 2
    assert want[1697, False] == (
        561 if not sticky and host not in review.WINDOWS else 0
    )
    assert not expected(case, host, False)


@pytest.mark.parametrize("host", ["bill", "george2"])
def test_cpu_guard_needs_fused_call(host):
    raw = [
        dict(function="void __cdecl nvarray_bounded_divmod_block<0, 0, 0>(x)", calls=0),
        dict(function="void __cdecl nvarray_fused_divmod_block<0, 0>(x)", calls=0),
        dict(function="void __cdecl nvarray_fused_divmod_block<1, 1>(x)", calls=0),
    ]

    def proofs():
        return review.compiler(raw, False, host + "-native", None, None)

    with pytest.raises(ValueError):
        proofs()
    raw[1]["calls"] = 1
    assert set(proofs()) == ({1, 3} if host == "bill" else {1})
    raw[0]["calls"] = 1
    with pytest.raises(ValueError):
        proofs()


@pytest.mark.parametrize("current", [False, True])
def test_division_routes_require_matching_compiler_arms(current):
    root = DIAGNOSTIC if current else ORIGINAL
    for host in ("fluffy", "theburrow", "fred", "bill", "george2"):
        for common in (True, False):
            profile = host + ("-common" if common else "-native")
            points = pc.document(root / profile / "path-sites.json.gz")
            rules = review.decisions(points, current, common, host)
            assert ((review.ARITH, 1864, 0) in rules) == (not common)
            for src, line in (
                (review.ARITH, 1794),
                (review.ARITH, 1821),
                (review.PLATFORM, 14511 - int(not current)),
            ):
                (i,) = [
                    i
                    for i, p in enumerate(points)
                    if p["source"] == src and p["line"] == line
                ]
                point = points[i]
                for replacements in (
                    [],
                    [point, point],
                    [dict(point, selected=not point["selected"])],
                    [dict(point, last=point["last"] + 1)],
                ):
                    with pytest.raises(ValueError):
                        review.verify_arms(
                            points[:i] + replacements + points[i + 1 :],
                            current,
                            common,
                            host,
                        )
