"""Check the limits of row proofs, CPU evidence and ordered search accounting."""

import pytest
import feature_review as features
import row_review as rows
import selection_review as calls
import path_coverage as pc
import probe_review


@pytest.mark.parametrize(
    "host,mode,merge",
    [
        ("bill", "native", True),
        ("fred", "native", True),
        ("bill", "common", False),
        ("george2", "native", False),
    ],
)
def test_search_support(host, mode, merge):
    def work(form, n=64):
        return calls.expected(("search", "left", form, n), host, mode)

    assert work("normal", 63) == {}
    assert work("normal") == ({1677: 1, 1693: 64} if merge else {})
    assert work("first") == ({1617: 1} if merge else {})
    assert work("unordered") == ({1621: 1} if merge else {})


def test_tiled_axis():
    def work(kind="int", step=1, reverse=True):
        return calls.expected(
            ("axis", kind, [9, 65], step, reverse), "theburrow", "common"
        )

    assert work() == {658: 1, 223: 1, 224: 2, 227: 18, 229: 585}
    assert work("float", reverse=False) == {648: 1, 223: 1, 224: 2, 227: 18, 229: 585}
    assert not work("float")
    assert not work("bool")
    assert not work(step=2)


def test_lambda_guards():
    symbol = "nvarray_strided_row_loop<0, 10, false, unsigned char>(double const*, unsigned char*, double const*, long, long, long, long, long, long, long, long)::{lambda(double, double)#1}::operator()(double, double) const"
    narrow = symbol.replace("<0,", "<3,")
    assert rows.reason(symbol, "fluffy", False)
    assert not rows.reason(narrow, "fluffy", False)
    assert rows.reason(narrow, "george2", False)
    assert not rows.reason(narrow.replace("10,", "20,"), "george2", False)
    assert rows.reason(narrow.replace("10,", "20,"), "fluffy", False)
    assert not rows.reason(symbol.replace("#1", "#2"), "george2", False)
    assert not rows.reason(symbol, "george2", True)
    with pytest.raises(ValueError):
        rows.compiler(
            [dict(source=rows.ARITHMETIC, line="767", function=symbol, calls="0")],
            False,
            "fluffy-native",
            None,
            None,
        )


def test_cpu_checks_require_live_counters():
    raw = [
        dict(function="nvarray_isnan_avx2<true>", calls=5),
        dict(function="nvarray_round_loop_sse41<1>", calls=2),
        dict(function="void nvarray_axis0_int_extreme_blocked<true>(long*)", calls=0),
    ]

    def evidence():
        return features.compiler(raw, False, "bill-native", None, None)

    assert evidence() == {3: ("excluded by callers", features.BLOCKED)}
    for i in range(3):
        before = raw[i]["calls"]
        raw[i]["calls"] = int(not before)
        with pytest.raises(ValueError):
            evidence()
        raw[i]["calls"] = before


def test_vecdot_reversed():
    raw = [
        dict(
            function="bool __cdecl nvarray_vecdot_product_tree_reversed(double *)",
            calls=0,
        )
    ]
    assert (
        features.compiler(raw, True, "bill-common", None, None)[1][1]
        == features.REVERSED
    )
    assert (
        features.compiler(raw, False, "fred-native", None, None)[1][1]
        == features.REVERSED
    )
    raw.extend([
        dict(function="nvarray_isnan_avx2<true>", calls=2),
        dict(function="nvarray_round_loop_sse41<2>", calls=5),
    ])
    assert not features.compiler(raw, False, "bill-native", None, None)


@pytest.mark.parametrize("host,expected", [("bill", True), ("george2", False)])
def test_mutable_rounding_control(host, expected):
    points = pc.document(
        probe_review.CURRENT / (host + "-native") / "path-sites.json.gz"
    )
    proof = features.rules(points, True, False, host)
    assert ((features.PLATFORM, 3107, 0) in proof) == expected
    (branch,) = [p for p in points if p["source"] == features.HEADER and p["line"] == 8]
    branch["selected"] = not branch["selected"]
    with pytest.raises(ValueError):
        features.rules(points, True, False, host)
