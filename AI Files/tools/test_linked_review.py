"""Prevent mixing linked definitions, coverage counters and dispatch proofs."""

import pytest

import linked_review as linked
import path_coverage as pc
import probe_review


@pytest.mark.parametrize("host", pc.HOSTS)
@pytest.mark.parametrize("mode", ["native", "common"])
def test_checked_provider(host, mode):
    points = pc.document(
        probe_review.CURRENT / (host + "-" + mode) / "path-sites.json.gz"
    )
    common = mode == "common"
    rules = linked.rules(points, True, common, host)
    assert ((linked.OPERATORS, 2123, 0) in rules) == (common or host == "fred")
    if common:
        assert rules[linked.PLATFORM, 4603, 0][0] is None
        change = 5047
        source = linked.PLATFORM
    else:
        assert rules[linked.OPERATORS, 350, 0][0] is True
        assert rules[linked.OPERATORS, 351, 0][0] is None
        change = 463
        source = "nvarray/_kernels/sorting.cpp"
    (arm,) = [p for p in points if p["source"] == source and p["line"] == change]
    arm["selected"] = False
    with pytest.raises(ValueError):
        linked.rules(points, True, common, host)


@pytest.mark.parametrize("host", ["fluffy", "george2"])
def test_duplicate_counter_rejects_multiple_bodies(host):
    rows = pc.document(linked.BASE / "combined" / (host + "-symbols.json"))["common"][
        "symbols"
    ]
    linked.verify_symbols(rows)
    for changed in (
        rows[:-1],
        rows + [rows[0]],
        [rows[0], rows[1], rows[1], *rows[3:]],
    ):
        with pytest.raises(ValueError):
            linked.verify_symbols(changed)


@pytest.mark.parametrize("op", [1, 6, 7, 15, 16])
def test_integer_template_restrictions(op):
    def counts(common, calls):
        return linked.compiler(
            [
                dict(
                    function=f"void nvarray_owned_integer_binary_loop<{op}>(long const*)",
                    calls=calls,
                )
            ],
            common,
            "theburrow-common" if common else "theburrow-native",
            None,
            None,
            label="combined",
        )

    assert not counts(True, 5)
    assert bool(counts(False, 0)) == (op in (6, 7, 15))
    if op in (6, 7, 15):
        with pytest.raises(ValueError):
            counts(False, 1)


def test_singleton_confirms_template_dispatch():
    import single_review as single

    case = ("single", 33, "unit", "strided", "subtract")
    for host in ("fluffy", "george2"):
        target = single.expected(case, host, "common")
        assert target[15033] == target[15028] == 99
        assert target[15027] == 33
    assert single.expected(case, "fluffy", "native") == {2634: 1}
    assert single.expected(case, "bill", "native")[15033] == 99


def test_shared_destination_and_empty_shift():
    import single_review as single

    case = ("single", 32, "row", "alias", "multiply")
    assert single.expected(case, "george2", "common")[2267] == 1
    assert (
        single.expected(("single", 32, "row", "plain", "multiply"), "george2", "common")
        == {}
    )
    shift = ("shift", "matrix", False, "same_kind", "left_shift")
    assert single.expected(shift, "bill", "common") == {983: 1}
    assert single.expected(shift, "bill", "native") == {}
