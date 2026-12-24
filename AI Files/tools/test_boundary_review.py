"""Check independent accounting for early hits, scalar tails and delayed outputs."""

import pytest

from access_review import expected
from boundary_review import truth_work


@pytest.mark.parametrize("step,block", [(1, 32), (2, 8)])
def test_first_tail_match(step, block):
    length = 16 + 8 + block + 1
    before = truth_work(length, -1, step)
    match = truth_work(length, length - 1, step)
    assert before[50] == 15
    assert match[51] == 4
    assert match[50] == 15
    inner = 37 if step == 1 else 45
    assert before[inner] == match[inner] == 15 * block
    inside = truth_work(length, length - 2, step)
    assert inside[39 if step == 1 else 47] == 4
    assert inside[inner] == 15 * block
    assert inside[50] == 11


def test_boolean_short_and_packed():
    before = truth_work(31, 0, 1)
    assert before[64] == 4 + 11 * 8 and 123 not in before
    packed = truth_work(32, 0, 1)
    assert packed[123] == packed[125] == 6 and packed[141] == 4
    assert packed[64] == 88
    strided = truth_work(32, 16, 2)
    assert strided[123] == 12 and 125 not in strided
    assert strided[65] == 4 and 141 not in strided
    with pytest.raises(ValueError):
        truth_work(32, 32, 2)


@pytest.mark.parametrize("width", [7, 8, 9])
def test_delayed_destination(width):
    prefix = ("write", "abs", 3, width)

    def work(layout):
        return expected((*prefix, layout), "bill", "native")

    assert work("column") == {256: 1}
    assert work("regular") == {}
    result = work("deferred")
    assert result[126] == 3 * width and result[123] == 3
    assert (138 in result) == (width == 8)
    assert (141 in result) == (width != 8)


@pytest.mark.parametrize("host,line,groups", [("bill", 2989, 4), ("fluffy", 3255, 8)])
def test_float_prefix_and_integer_fallback(host, line, groups):
    case = ("round", "ceil", 17)
    native = expected((*case, "float"), host, "native")
    assert native[line] == groups and native[777] == 1
    assert expected((*case, "int"), host, "native") == {1257: 1, 777: 17}
    assert expected((*case, "bool"), host, "native") == {777: 17}
    assert expected((*case, "float"), host, "common")[777] == 17
