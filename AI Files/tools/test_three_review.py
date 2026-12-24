"""Distinguish entries, refusals, non-unit strides and disjoint buffer evidence."""

import pytest

import export_review as exports
import three_review as three


def test_range_tail_and_temporary_retry():
    tail = ("range", 33, -1, True)
    assert three.expected(tail, "fred", "native") == {14927: 98, 14932: 2, 14935: 2}
    assert three.expected(tail, "fred", "common") == {14959: 198, 14965: 2}
    assert three.expected(("range", 33, 0, True), "fluffy", "native") == {
        14927: 49,
        14932: 1,
        14937: 16,
        14943: 1,
    }


def test_indexed_shift_direction():
    assert three.expected(
        ("shift", 33, 17, "left", 3, "right_shift"), "bill", "common"
    ) == {3129: 66}
    assert three.expected(
        ("shift", 3, 3, "right", 2, "left_shift"), "fluffy", "native"
    ) == {3127: 3}


def test_mixed_stride_and_dispatch():
    case = ("mixed", 33, False, -2, "step", "add")
    assert three.expected(case, "fred", "common")[15032] == 99
    assert not three.expected(case, "george2", "common")
    compare = case[:-1] + ("greater_equal",)
    assert three.expected(compare, "fred", "native")[15010] == 3
    assert three.expected(compare, "bill", "native")[15028] == 99
    assert not three.expected(
        ("mixed", 33, False, 2, "step", "greater_equal"), "bill", "native"
    )


def test_export_scope():
    rules = exports.rules([], True, False, "fred")
    assert rules["nvarray/_conversion.pxi", 192, 0][0] is False
    assert rules["nvarray/_conversion.pxi", 223, 0][0] is None
    assert rules["nvarray/_indexing_kernels.pxi", 300, 30][0] is True
    for line in (124, 246, 527, 734, 844):
        assert not any(k[1] == line for k in rules)


def test_no_stride_helper_must_be_unique_and_unentered():
    raw = dict(
        function="__pyx_f_7nvarray_5_core__typed_buffer_layout_without_strides()",
        calls="0",
    )
    assert exports.counter_proof([raw])[1][1] == exports.STRIDES
    for cases in (
        [raw, raw],
        [dict(raw, calls="1")],
        [dict(raw, function="wrapper_" + raw["function"])],
    ):
        with pytest.raises(ValueError):
            exports.counter_proof(cases)
