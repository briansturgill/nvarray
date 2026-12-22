"""Exercise stack insertion, stride traversal, and output alias behavior."""

import numpy as np
import pytest

import nvarray as nv


@pytest.mark.parametrize("rank", (1, 2, 3))
@pytest.mark.parametrize("dtype", (float, int, bool))
@pytest.mark.parametrize("count", (1, 2, 3, 4))
@pytest.mark.parametrize("layout", ("dense", "reversed", "step", "column", "broadcast"))
def test_stack_every_insertion_axis(rank, dtype, count, layout):
    shape = (129, 3, 5)[:rank]
    raw = (np.arange(np.prod(shape), dtype=np.int64).reshape(shape) % 17 - 8).astype(
        dtype
    )
    if layout == "column":
        raw = np.asfortranarray(raw)
    if layout == "broadcast":
        raw = np.broadcast_to(raw[:1], shape)
    native = nv.asarray(raw, copy=False)
    if layout == "reversed":
        selection = (slice(None, None, -1),) * rank
    elif layout == "step":
        selection = (slice(None, None, 2),) + (slice(None, None, -2),) * (rank - 1)
    else:
        selection = (slice(None),) * rank
    raw, native = raw[selection], native[selection]
    parts = [raw if i % 2 == 0 else raw[::-1] for i in range(count)]
    items = [native if i % 2 == 0 else native[::-1] for i in range(count)]
    for axis in range(rank + 1):
        expected = np.stack(parts, axis=axis)
        for equivalent in (axis, axis - rank - 1):
            np.testing.assert_array_equal(
                nv.stack(items, axis=equivalent), expected, strict=True
            )
        # Offset into independent backing to verify destination offsets.
        backing = nv.full(expected.size + 2, 1, dtype=dtype)
        out = backing[1:-1].reshape(expected.shape)
        assert nv.stack(items, axis=axis, out=out) is out
        np.testing.assert_array_equal(out, expected, strict=True)
        np.testing.assert_array_equal(np.asarray(backing)[[0, -1]], [1, 1])
        padded = nv.full(
            (*expected.shape[:-1], expected.shape[-1] * 2 + 1), 1, dtype=dtype
        )
        out = padded[..., 1::2]
        assert nv.stack(items, axis=axis, out=out) is out
        np.testing.assert_array_equal(out, expected, strict=True)
        np.testing.assert_array_equal(np.asarray(padded)[..., ::2], 1)


@pytest.mark.parametrize("rank", (2, 3))
@pytest.mark.parametrize("step", (-2, -1, 0, 1, 2))
@pytest.mark.parametrize("count", (2, 3, 4))
def test_stack_normalizes_boolean_source_bytes(rank, step, count):
    shape = (65, 3, 17)[:rank]
    raw = np.resize(np.array([0, 2, 128, 255, 1], np.uint8), shape)
    source = nv.asarray(raw.view(bool), copy=False)
    if step:
        raw, source = raw[..., ::step], source[..., ::step]
    else:
        raw = np.broadcast_to(raw[..., :1], raw.shape)
        source = nv.broadcast_to(source[..., :1], source.shape)
    for axis in range(rank + 1):
        expected = np.stack([raw != 0] * count, axis=axis)
        actual = nv.stack([source] * count, axis=axis)
        assert actual.tobytes() == expected.tobytes()
        backing = nv.zeros(expected.size + 2, dtype=bool)
        out = backing[1:-1].reshape(expected.shape)
        assert nv.stack([source] * count, axis=axis, out=out) is out
        assert out.tobytes() == expected.tobytes()
        assert not backing[0] and not backing[-1]


@pytest.mark.parametrize("axis", (0, 1, 2, 3))
@pytest.mark.parametrize("dtype", (float, int, bool))
def test_stack_overlapping_destinations(axis, dtype):
    raw = (np.arange(2 * 129 * 3 * 5, dtype=np.int64) % 11).astype(dtype)
    native = nv.asarray(raw, copy=True)
    a, b = native[: 129 * 3 * 5].reshape((129, 3, 5)), native[129 * 3 * 5 :].reshape(
        (129, 3, 5)
    )
    expected = np.stack(
        (raw[: a.size].reshape(a.shape), raw[a.size :].reshape(b.shape)), axis=axis
    )
    out = native.reshape(expected.shape)
    assert nv.stack((a, b), axis=axis, out=out) is out
    np.testing.assert_array_equal(out, expected, strict=True)
