"""Reject wrong odd-row work, changed Cython wrappers and missing reduction guards."""

import pytest

from adapter_review import definitions, DEFINITION, SYMBOL, reductions
from combined_compiler import RAW, DIAGNOSTIC
from destination_review import ORIGINAL
from mirror_calls import cases
from mirror_review import expected
import path_coverage as pc


@pytest.mark.parametrize("native,paired", [(True, 126), (False, 20)])
def test_mirror_selection(native, paired):
    work = [expected(case, native) for case in cases() if case[0] == "mirror"]
    assert len(work) == 180
    assert sum(map(bool, work)) == paired


@pytest.mark.parametrize("rows", [15, 16, 17])
@pytest.mark.parametrize(
    "op,outer,inner,center,middle",
    [
        ("where", 1468, 1476, 1487, 1490),
        ("add", 10554, 10576, 10582, 10585),
        ("less", 10623, 10629, 10636, None),
    ],
)
def test_row_pairs(rows, op, outer, inner, center, middle):
    work = expected(("mirror", rows, 18, -2, "int", op), True)
    half, odd = divmod(rows, 2)
    assert work[outer, False] == half
    assert work[outer, True] == half + 1
    assert work[inner, False] == half * 18
    assert work[inner, True] == half * 19
    assert work[center, False] == odd and work[center, True] == 1
    if middle:
        assert work[middle, False] == odd * 18
        assert work[middle, True] == odd * 19


def test_complete_generated_definitions():
    file = RAW / "fluffy-data/native/nvarray/_core.cpp"
    text = "\n".join(m[0] for m in DEFINITION.finditer(file.read_text(encoding="utf8")))
    assert len(definitions(text)) == 15
    for m in DEFINITION.finditer(text):
        assert SYMBOL.match("int __cdecl " + m[1] + "(void)")
        for change in ("", m[0] + "\n" + m[0], m[0][:-1] + "unexpected();\n}"):
            with pytest.raises(ValueError):
                definitions(text[: m.start()] + change + text[m.end() :])
    assert not SYMBOL.match("__pyx_sq_item_7nvarray_5_core_nvarray(x)")
    assert not SYMBOL.match("__pyx_tp_init_7nvarray_5_core_nvarray(x)")


@pytest.mark.parametrize("current", [False, True])
def test_shifted_reduction_guards(current):
    src = DIAGNOSTIC if current else ORIGINAL
    for host in ("fluffy", "fred", "bill"):
        for common in (False, True):
            points = pc.document(
                src
                / (host + ("-common" if common else "-native"))
                / "path-sites.json.gz"
            )
            rules = reductions(points, current, common, host)
            if common:
                assert (
                    "nvarray/_reductions.pxi",
                    2976 if current else 2977,
                    0,
                ) in rules
            elif host == "fred":
                assert not rules
            else:
                assert ("nvarray/_reductions.pxi", 722, 26) in rules
            for line in ([6362, 6516, 9363] if common else [9363]):
                if not current and line >= 6516:
                    line -= 2
                (i,) = [
                    j
                    for j, p in enumerate(points)
                    if p["source"] == "nvarray/_platform.pxi" and p["line"] == line
                ]
                with pytest.raises(ValueError):
                    reductions(points[:i] + points[i + 1 :], current, common, host)
