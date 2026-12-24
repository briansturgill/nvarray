"""Require exact work on both sides of the floating-point guard."""

from collections import Counter
import pytest

from flush_review import extreme, logical, validate


def test_neon_short_and_long():
    for size in (7, 8, 9, 15, 16, 17, 31, 32, 33, 1024):
        for flush in (0, 1):
            for kind in ("same", "pair", "nan"):
                counts = logical(size, kind, flush)
                blocks = size // 8
                assert counts[383, False] == size % 8
                assert sum(counts[line, False] for line in (6904, 6930, 6964)) == blocks
                assert counts[6902, False] == int(size >= 16 and not flush)
                assert counts[6949, False] == 4 * int(
                    blocks > 0 and kind != "same" and (size < 16 or flush)
                )
                assert (
                    validate(
                        ("logical_and", size, 0, kind), flush, counts, "fred", "native"
                    )
                    == "logical"
                )


@pytest.mark.parametrize(
    "line", [383, 6902, 6929, 6930, 6932, 6946, 6949, 6957, 6964, 6966]
)
def test_lost_neon_work(line):
    kind = "same" if line < 6946 else "pair"
    counts = logical(33, kind, 1)
    key = (line, line in (6902, 6929))
    assert counts[key]
    counts[key] -= 1
    with pytest.raises(ValueError):
        validate(("logical_and", 33, 0, kind), 1, counts, "fluffy", "native")


def test_unchanged_values_do_not_prove_dispatch():
    with pytest.raises(ValueError):
        validate(
            ("logical_and", 16, 0, "same"),
            1,
            logical(16, "same", 0),
            "theburrow",
            "native",
        )


@pytest.mark.parametrize("line", [5259, 5261, 5264, 5266, 5275, 5279, 5281, 5283])
def test_lost_avx_work(line):
    counts = extreme("amax", 16, 17)
    assert counts[5283, False] == 7
    assert counts[5266, False] == 60
    assert validate(("amax", 16, 17, "int0"), 1, counts, "bill", "native") == "integer"
    counts[line, False] -= 1
    with pytest.raises(ValueError):
        validate(("amax", 16, 17, "int0"), 1, counts, "bill", "native")


def test_no_vector_prefix_below_sixteen():
    assert extreme("amin", 1024, 8) == Counter()
    assert extreme("amin", 16, 17)[5283, False] == 0
    assert extreme("amin", 16, 17)[5283, True] == 15
    assert extreme("amax", 33, 65)[5281, False] == 32
