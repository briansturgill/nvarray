"""Check source exclusions against reachable neighboring template arguments."""

import pytest

from template_review import arithmetic_exclusions, template_reason, routes
from path_inventory import sources
import path_coverage as pc


@pytest.mark.parametrize(
    "signature,excluded",
    [
        ("nvarray_search_ordered_block<double, double, long, false>", True),
        ("nvarray_search_ordered_block<double, double, double, false>", False),
        ("nvarray_search_ordered_block<long, unsigned char, long, true>", False),
        ("nvarray_block_repeated_strided<1, true, double>", True),
        ("nvarray_block_repeated_strided<3, true, double>", False),
        ("nvarray_block_repeated_strided<8, true, unsigned char>", False),
        ("nvarray_stepped_row_extreme_avx2<0, 0, -1, 3>", True),
        ("nvarray_stepped_row_extreme_avx2<0, 0, -1, 0>", False),
        ("nvarray_stepped_row_extreme_sse2<0, 0, -1, 3>", False),
        ("nvarray_load_numpy_word<signed char, 1>", True),
        ("nvarray_load_numpy_word<unsigned char, 0>", False),
        ("nvarray_load_numpy_word<unsigned short, 1>", False),
        ("nvarray_unary_output_rows_loop<double, 2, -2, 2, 8>", True),
        ("nvarray_unary_output_rows_loop<double, 1, -2, 2, 8>", False),
        ("nvarray_unary_output_rows_op<unsigned char, 0>", True),
        ("nvarray_unary_output_rows_op<unsigned char, 2>", False),
        ("nvarray_other<nvarray_unary_output_rows_op<unsigned char, 0>>", False),
    ],
)
def test_neighboring_templates(signature, excluded):
    assert (
        bool(template_reason("void __cdecl " + signature + "(void)", {}, True))
        is excluded
    )


def test_division_directive():
    symbol = "void nvarray_block_repeated_strided<3, 1, double>(void)"
    assert template_reason(symbol, {}, False)
    assert not template_reason(symbol, {}, True)


@pytest.mark.parametrize(
    "profile,blocked",
    [
        ("fred-common", True),
        ("fred-native", False),
        ("george2-common", False),
        ("theburrow-common", True),
    ],
)
def test_matched_pairs_and_clip_still_have_callers(profile, blocked):
    files = {p.relative_to(pc.ROOT).as_posix() for p in sources(pc.ROOT)}
    folder = pc.EVIDENCE.parent / "combined-1223" / profile
    points = pc.document(folder / "path-sites.json.gz")
    result = arithmetic_exclusions(points, files)
    assert ("nvarray_strided_row_loop" in result) is blocked
    assert ("nvarray_strided_broadcast_extreme" in result) is blocked
    assert "nvarray_clip_repeated_row" not in result
    assert "nvarray_strided_pair_extreme" not in result
    if blocked:
        assert not routes.reviewed(pc.ROOT, files - {routes.ARITHMETIC})
        with pytest.raises(ValueError):
            arithmetic_exclusions(points, files - {routes.ARITHMETIC})
