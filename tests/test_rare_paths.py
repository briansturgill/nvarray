"""Inputs for the parts of the shared loops that ordinary calls seldom reach.

`python tests/check_the_tests.py unreached` found them.
"""

import warnings
from typing import Any

import numpy as np
import pytest

import nvarray as nv


def same(found: Any, expected: Any) -> None:
    """Compare values, the signs of zeros and the type."""
    found, expected = np.asarray(found), np.asarray(expected)
    assert found.dtype == expected.dtype
    np.testing.assert_array_equal(found, expected)
    if expected.dtype.kind == "f":
        real = ~np.isnan(expected)
        assert (np.signbit(found) == np.signbit(expected))[real].all()


@pytest.mark.parametrize("name", ["amax", "amin", "nanmax", "nanmin"])
def test_first_of_two_zeros_over_several_axes(name: str) -> None:
    """0.0 and -0.0 are equal, so the first in C order is the answer."""
    rng = np.random.default_rng(1)
    for _ in range(20):
        values = rng.choice([0.0, -0.0], (5, 6, 7, 8))
        for index in (np.s_[:, ::2, :, ::-1], np.s_[:, :, ::2], np.s_[::-1]):
            found = getattr(nv, name)(nv.asarray(values)[index])
            assert np.signbit(found) == np.signbit(values[index].flat[0])


@pytest.mark.parametrize("size", [200, 300, 3000, 40000])
def test_sort_numbers_that_stay_together(size: int) -> None:
    """Powers of two crowd into the first group each time they are dealt."""
    rng = np.random.default_rng(size)
    power = rng.integers(0, 62, size)
    whole = rng.choice([-1, 1], size) * (np.int64(1) << power) + rng.integers(
        0, 3, size
    )
    real = rng.choice([-1.0, 1.0], size) * 2.0 ** rng.integers(-1000, 1000, size)
    for values in (whole, whole * 1.0, real, np.where(power, whole % 7, whole)):
        order = np.argsort(values, kind="stable")
        same(nv.sort(nv.asarray(values)), values[order])
        same(values[np.asarray(nv.argsort(nv.asarray(values)))], values[order])
        same(nv.unique(nv.asarray(values)), np.unique(values))


@pytest.mark.parametrize("width", [3, 11, 200, 3000])
def test_rows_to_the_power_of_a_half(width: int) -> None:
    """A row of its own power is a square root, except for -inf and -0.0."""
    values = np.random.default_rng(width).random((9, width)) * 4
    values[0, :2] = np.inf, -np.inf
    values[1, 1], values[2, 1] = -0.0, -3.0
    powers = np.full((9, 1), 0.5)
    powers[4] = 2
    with warnings.catch_warnings():
        warnings.simplefilter("ignore")
        found = np.asarray(nv.asarray(values) ** nv.asarray(powers))
        expected = values**powers
    np.testing.assert_allclose(found, expected, rtol=4e-16)
    real = ~np.isnan(expected)
    assert (np.signbit(found) == np.signbit(expected))[real].all()


def test_whole_powers() -> None:
    """Powers that differ, that are all the same, and of one number, with wrapping."""
    rng = np.random.default_rng(3)
    values, powers = rng.integers(-9, 9, 700), rng.integers(0, 70, 700)
    with np.errstate(over="ignore"):
        same(nv.asarray(values) ** nv.asarray(powers), values**powers)
        same(nv.asarray(values) ** 5, values**5)
        same(3 ** nv.asarray(powers), 3**powers)
        same(nv.asarray(values) ** nv.asarray(powers > 30), values ** (powers > 30))


@pytest.mark.parametrize("name", ["argmax", "argmin"])
@pytest.mark.parametrize("kind", [float, int, bool])
def test_extremes_of_stepped_planes(name: str, kind: type) -> None:
    """Ties and NaN, along each axis of an array with steps."""
    rng = np.random.default_rng(4)
    values = rng.integers(0, 2 if kind is bool else 4, (40, 9, 6)).astype(kind)
    if kind is float:
        values[rng.random(values.shape) < 0.02] = np.nan
    for index in (np.s_[:, ::-1], np.s_[:, ::2, ::2], np.s_[::-1, :, 1:4]):
        for axis in range(3):
            same(
                getattr(nv, name)(nv.asarray(values)[index], axis=axis),
                getattr(np, name)(values[index], axis=axis),
            )


@pytest.mark.parametrize("name", ["argmax", "argmin"])
def test_first_nan_of_two(name: str) -> None:
    """The first NaN counts, also when the other one is a block of 512 further on."""
    for first, second in ((3, 9), (3, 700), (600, 1200), (511, 512)):
        values = np.random.default_rng(6).random(1500)
        values[[first, second]] = np.nan
        assert getattr(nv, name)(nv.asarray(values)) == first
        assert getattr(nv, name)(nv.asarray(np.repeat(values, 2))[::2]) == first


@pytest.mark.parametrize("share", [0.02, 0.6])
def test_put_through_a_mask(share: float) -> None:
    """One value or many, through masks that are nearly empty and well filled."""
    rng = np.random.default_rng(5)
    expected, mask = rng.random((30, 41)), rng.random((30, 41)) < share
    found, chosen = nv.array(expected.tolist()), nv.asarray(mask)
    values = rng.random(mask.sum())
    expected[mask], found[chosen] = values, nv.asarray(values)
    same(found, expected)
    expected[mask], found[chosen] = 3.0, 3.0
    same(found, expected)
    expected[::2][mask[::2]], found[::2][chosen[::2]] = 1.0, 1.0
    same(found, expected)


def test_interp_beside_infinity() -> None:
    """Two equal infinities have that infinity between them."""
    points = np.arange(6.0)
    values = np.array([1.0, np.inf, np.inf, 2.0, -np.inf, -np.inf])
    asked = np.linspace(-1, 6, 50)
    with warnings.catch_warnings():
        warnings.simplefilter("ignore")
        expected = np.interp(asked, points, values)
        found = nv.interp(nv.asarray(asked), nv.asarray(points), nv.asarray(values))
    same(found, expected)


def test_whole_numbers_past_one_digit() -> None:
    """Python keeps large numbers in several digits, and too large ones don't fit."""
    values = [2**62, -(2**63), 2**63 - 1] * 9
    same(nv.array(values), np.array(values))
    with pytest.raises(OverflowError):
        nv.array([*values, 2**63])


@pytest.mark.parametrize("text", ["<f2", ">f2"])
def test_half_floats_that_are_not_finite(text: str) -> None:
    """Half precision has its own infinity and NaN."""
    values = np.array([1.5, np.inf, -np.inf, np.nan, 6e-8, 0.0, -0.0], text)
    same(nv.asarray(memoryview(values), dtype=float), values.astype(float))


def test_unravel_in_a_shape_past_32_bits() -> None:
    """More elements than a 32-bit number can count."""
    shape = (2**20, 2**20, 5)
    asked = np.array([0, 7, 2**40, 5 * 2**40 - 1])
    found = nv.unravel_index(nv.asarray(asked), shape)
    for one, other in zip(found, np.unravel_index(asked, shape)):
        same(one, other)


def test_large_arcsinh_with_vector_math() -> None:
    """Far from zero it is a logarithm."""
    size = 10.0 ** np.linspace(1, 150, 64)
    values = np.where(np.arange(64) % 3, size, -size)
    before = nv.get_vector_math()
    nv.set_vector_math(True)
    try:
        found = nv.arcsinh(nv.asarray(values))
    finally:
        nv.set_vector_math(before)
    np.testing.assert_allclose(np.asarray(found), np.arcsinh(values), rtol=1e-15)


@pytest.mark.parametrize("size", [7, 8, 9, 31, 128, 129, 1000, 5000])
@pytest.mark.parametrize("step", [1, -1, 3])
def test_sums_round_like_numpy(size: int, step: int) -> None:
    """Sums are added up in NumPy's order, so the last bit agrees too."""
    rng = np.random.default_rng(size)
    for _ in range(5):
        values = rng.normal(size=size * abs(step)) * 10.0 ** rng.integers(-6, 6)
        found, expected = nv.asarray(values)[::step], values[::step]
        assert nv.sum(found) == np.sum(expected)
        assert nv.mean(found) == np.mean(expected)


@pytest.mark.parametrize("name", ["mean", "var"])
def test_long_statistics_of_whole_numbers(name: str) -> None:
    """NumPy converts 8,192 whole numbers at a time, and adds up each lot."""
    values = np.random.default_rng(7).integers(-(2**60), 2**60, 30000)
    for part in (values, values[::-1], values[::3], values > 0):
        assert getattr(nv, name)(nv.asarray(part)) == getattr(np, name)(part)


def test_warning_from_a_worker() -> None:
    """A part done by a worker thread warns like the caller. Workers may be busy, so ask often."""
    values = np.ones(200_000)
    values[-1] = 0.0
    top, bottom = nv.ones(200_000), nv.asarray(values)
    for _ in range(300):
        with pytest.warns(RuntimeWarning, match="divide by zero"):
            assert (top / bottom)[-1] == np.inf


def test_every_group_of_eight_bools_gives_its_places() -> None:
    """All 256 patterns, alone, at the end of a run and after a long run of false."""
    patterns = np.arange(256, dtype=np.uint8)[:, None] >> np.arange(8) & 1
    whole = patterns.astype(bool)
    for bits in whole:
        for before in (0, 3, 64, 136):
            for after in (0, 5, 70):
                mask = np.concatenate(
                    [np.zeros(before, bool), bits, np.zeros(after, bool)]
                )
                np.testing.assert_array_equal(
                    nv.flatnonzero(nv.asarray(mask)), np.flatnonzero(mask)
                )
    for mask in (whole.ravel(), whole, whole.reshape(16, 16, 8), whole[:, :7], whole.T):
        for got, expected in zip(
            nv.nonzero(nv.asarray(mask)), np.nonzero(mask), strict=True
        ):
            np.testing.assert_array_equal(got, expected)
        np.testing.assert_array_equal(nv.argwhere(nv.asarray(mask)), np.argwhere(mask))


def test_places_of_bools_that_are_other_bytes_than_one() -> None:
    """Memory from elsewhere may hold any byte for true."""
    source = (
        np.random.default_rng(3).choice([0, 1, 2, 127, 128, 255], 1000).astype(np.uint8)
    )
    mask = nv.asarray(source.view(bool))
    np.testing.assert_array_equal(nv.flatnonzero(mask), np.flatnonzero(source))
    assert not nv.all(mask)
    source[source == 0] = 128
    assert nv.all(nv.asarray(source.view(bool)))


@pytest.mark.parametrize("size", [1, 4, 5, 15, 16, 17, 64, 100, 700])
def test_all_finds_one_false_anywhere(size: int) -> None:
    """One false is enough, wherever it is, and one beyond the end doesn't count."""
    for place in range(size):
        mask = np.ones(size + 1, dtype=bool)
        mask[size] = False
        view = nv.asarray(mask)[:size]
        assert nv.all(view)
        mask[place] = False
        assert not nv.all(nv.asarray(mask)[:size])
        assert int(nv.asarray(mask)[:size].prod()) == 0


@pytest.mark.parametrize("name", ["isnan", "isinf", "isfinite", "isposinf", "isneginf"])
def test_questions_about_special_numbers_at_every_place(name: str) -> None:
    """Each special number at each place of a group of 16 and of what is left over."""
    for special in (
        np.nan,
        -np.nan,
        np.inf,
        -np.inf,
        -0.0,
        5e-324,
        np.finfo(float).max,
    ):
        for place in range(45):
            values = np.linspace(-2, 2, 45)
            values[place] = special
            np.testing.assert_array_equal(
                getattr(nv, name)(nv.asarray(values)), getattr(np, name)(values)
            )
