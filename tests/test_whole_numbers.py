"""An index, an axis, a shape or a count is a Python int, and nothing that stands for one."""

import numpy as np
import pytest

import nvarray as nv


class Index:
    """Something Python itself takes as an index."""

    def __index__(self) -> int:
        return 1


class Int(int):
    """Still an int."""


NOT_INTS = [
    np.int64(1),
    np.int32(1),
    np.bool_(True),
    Index(),
    1.0,
    np.float64(1.0),
    "1",
]
m = nv.array([[1.0, 2.0, 3.0], [4.0, 5.0, 6.0]])
v = nv.array([1.0, 2.0, 3.0])
whole = nv.array([[0, 1, 1], [1, 0, 1]])

CALLS = {
    "shape": [
        lambda n: nv.zeros(n),
        lambda n: nv.zeros((2, n)),
        lambda n: nv.zeros([n, 2]),
        lambda n: nv.ones(n),
        lambda n: nv.empty((n, n)),
        lambda n: nv.full(n, 2.5),
        lambda n: nv.full((n, 2), 2),
        lambda n: nv.nvarray(n, 2),
        lambda n: nv.zeros_like(v, shape=n),
        lambda n: nv.ones_like(v, shape=(n, 3)),
        lambda n: nv.empty_like(v, shape=(n, 3)),
        lambda n: nv.full_like(v, 1.0, shape=(n,)),
        lambda n: nv.eye(n),
        lambda n: nv.eye(3, n),
        lambda n: nv.identity(n),
        lambda n: nv.indices((n, 2)),
        lambda n: nv.broadcast_to(nv.array([1.0]), n),
        lambda n: nv.broadcast_to(nv.array([1.0]), (2, n)),
        lambda n: nv.broadcast_shapes(n, (3, 1)),
        lambda n: nv.reshape(m, (n, 6)),
        lambda n: nv.reshape(v, (3, n)),
        lambda n: m.reshape(n, 6),
        lambda n: m.reshape((6, n)),
        lambda n: m.reshape(n, -1),
        lambda n: m.reshape(n, 2, 3),
        lambda n: m.reshape(n, 6, copy=True),
        lambda n: nv.unravel_index(0, n),
        lambda n: nv.unravel_index(0, (n, 2)),
        lambda n: nv.ravel_multi_index((0, 0), (n, 2)),
        lambda n: nv.random.rand(n),
        lambda n: nv.random.rand(2, n),
        lambda n: nv.random.uniform(0.0, 1.0, size=n),
        lambda n: nv.random.randint(0, 5, size=(n, 2)),
    ],
    "axis": [
        lambda n: nv.sum(m, axis=n),
        lambda n: nv.sum(m, axis=(0, n)),
        lambda n: nv.amax(m, axis=n),
        lambda n: nv.any(m, axis=n),
        lambda n: nv.argmax(m, axis=n),
        lambda n: nv.std(m, axis=n),
        lambda n: nv.nansum(m, axis=n),
        lambda n: nv.count_nonzero(m, axis=n),
        lambda n: nv.cumsum(m, axis=n),
        lambda n: m.sum(axis=n),
        lambda n: m.max(axis=n),
        lambda n: nv.linalg.norm(m, axis=n),
        lambda n: nv.size(m, axis=n),
        lambda n: nv.sort(m, axis=n),
        lambda n: nv.argsort(m, axis=n),
        lambda n: nv.take(m, [0], axis=n),
        lambda n: nv.unique(m, axis=n - 1 if type(n) in (int, Int) else n),
        lambda n: nv.diff(m, axis=n),
        lambda n: nv.stack((v, v), axis=n),
        lambda n: nv.concatenate((m, m), axis=n),
        lambda n: nv.split(m, 1, axis=n),
        lambda n: nv.flip(m, axis=n),
        lambda n: nv.roll(m, 1, axis=n),
        lambda n: nv.rollaxis(m, axis=n),
        lambda n: nv.repeat(m, 2, axis=n),
        lambda n: nv.expand_dims(m, axis=n),
        lambda n: nv.squeeze(nv.ones((2, 1)), axis=n),
        lambda n: nv.moveaxis(m, n, 0),
        lambda n: nv.moveaxis(m, 0, n),
        lambda n: nv.transpose(m, (n, 0)),
        lambda n: m.transpose(n, 0),
        lambda n: nv.diagonal(m, axis1=0, axis2=n),
        lambda n: nv.trace(m, axis1=0, axis2=n),
        lambda n: nv.linspace(v, v, 5, axis=n),
        lambda n: nv.vecdot(m, m, axis=n),
        lambda n: nv.vecdot(m, m, axes=[n, 1]),
    ],
    "count": [
        lambda n: nv.linspace(0.0, 1.0, n),
        lambda n: nv.eye(3, k=n),
        lambda n: nv.diag(v, k=n),
        lambda n: nv.diag(m, k=n),
        lambda n: nv.diagonal(m, offset=n),
        lambda n: nv.trace(m, offset=n),
        lambda n: nv.diff(v, n=n),
        lambda n: nv.round(v, n),
        lambda n: nv.round(2.5, n),
        lambda n: nv.around(v, n),
        lambda n: nv.repeat(v, n),
        lambda n: nv.tile(v, n),
        lambda n: nv.tile(v, (2, n)),
        lambda n: nv.roll(v, n),
        lambda n: nv.roll(m, n, axis=1),
        lambda n: nv.roll(m, (n, 1), axis=(0, 1)),
        lambda n: nv.rollaxis(m, axis=1, start=n),
        lambda n: nv.split(v, n),
        lambda n: nv.split(v, [n]),
        lambda n: nv.array_split(v, n),
        lambda n: nv.array_split(v, (n, 2)),
        lambda n: nv.bincount(nv.array([0, 1]), minlength=n),
        lambda n: nv.frombuffer(b"12345678" * 2, count=n),
        lambda n: nv.frombuffer(b"12", dtype=bool, offset=n),
        lambda n: nv.fromiter([1.0, 2.0], dtype=float, count=n),
        lambda n: nv.random.randint(n, 5),
        lambda n: nv.random.randint(0, n),
    ],
    "position": [
        lambda n: nv.unravel_index(n, (2, 3)),
        lambda n: nv.ravel_multi_index((n, 0), (2, 3)),
        lambda n: nv.ravel_multi_index((0, n), (2, 3)),
    ],
}
KEYS = [
    lambda n: n,
    lambda n: (n, 0),
    lambda n: (0, n),
    lambda n: (slice(None), n),
    lambda n: (n, slice(None)),
    lambda n: (n, None),
    lambda n: (..., n),
    lambda n: (n, [0, 1]),
    lambda n: ([0, 1], n),
]
LIMITS = [
    lambda n: slice(n, None),
    lambda n: slice(None, n),
    lambda n: slice(None, None, n),
    lambda n: (slice(n, None), 0),
    lambda n: (0, slice(None, n)),
    lambda n: (slice(None), slice(None, None, n)),
    lambda n: ([0, 1], slice(n, None)),
]


@pytest.mark.parametrize("other", NOT_INTS + [True], ids=repr)
@pytest.mark.parametrize("kind", CALLS)
def test_arguments(kind, other):
    for number, call in enumerate(CALLS[kind]):
        with pytest.raises(TypeError):
            call(other)
            pytest.fail(f"{kind} call {number} took {other!r}", pytrace=False)


@pytest.mark.parametrize("kind", CALLS)
def test_ints_and_their_subclasses(kind):
    for call in CALLS[kind]:
        call(1)
        call(Int(1))


@pytest.mark.parametrize("other", NOT_INTS, ids=repr)
def test_indexes(other):
    a = m.copy()
    for key in KEYS + LIMITS:
        for call in (lambda: a[key(other)], lambda: a.__setitem__(key(other), 0.0)):
            with pytest.raises((TypeError, IndexError)):
                call()
    for one in (v, nv.zeros((2, 2, 2))):
        with pytest.raises((TypeError, IndexError)):
            one[other]
        with pytest.raises((TypeError, IndexError)):
            one[other:]
    assert a.tolist() == m.tolist()


@pytest.mark.parametrize("other", NOT_INTS + [True], ids=repr)
def test_take_one(other):
    with pytest.raises(TypeError):
        nv.take(v, other)
    assert nv.take(v, 1) == 2.0


def test_true_and_false_are_no_index():
    a = m.copy()
    for key in KEYS:
        with pytest.raises((TypeError, IndexError)):
            a[key(True)]
        with pytest.raises((TypeError, IndexError)):
            a[key(True)] = 0.0
    for key in LIMITS:
        with pytest.raises(TypeError):
            a[key(True)]
        with pytest.raises(TypeError):
            a[key(True)] = 0.0


def test_the_error_says_what_to_do():
    for call in (
        lambda: v[np.int64(1)],
        lambda: nv.zeros(np.int64(1)),
        lambda: v[np.int64(1) :],
    ):
        with pytest.raises(
            TypeError,
            match=r"expected an int, not numpy.int64; convert it with int\(\)",
        ):
            call()
    with pytest.raises(TypeError, match="expected an int, not bool"):
        nv.sum(m, axis=True)


def test_masks_and_arrays_still_index():
    assert m[whole == 1].tolist() == [2.0, 3.0, 4.0, 6.0]
    assert v[[True, False, True]].tolist() == [1.0, 3.0]
    assert m[1, nv.array([0, 2])].tolist() == [4.0, 6.0]
    assert v[range(0, 3, 2)].tolist() == [1.0, 3.0]
    assert m[Int(1), Int(2)] == 6.0 and v[Int(1) :].tolist() == [2.0, 3.0]
