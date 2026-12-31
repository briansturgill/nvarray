"""Text is not a number, even where float() could read one from it."""

import numpy as np
import pytest

import nvarray as nv

TEXTS = ["12", b"12", bytearray(b"12"), "", "x"]


def refused(call, *values, **options) -> None:
    with pytest.raises(TypeError, match="text is not a number"):
        call(*values, **options)


@pytest.mark.parametrize("text", TEXTS, ids=repr)
@pytest.mark.parametrize("dtype", [None, float, int, bool])
def test_array_and_asarray(text, dtype):
    for make in (nv.array, nv.asarray):
        refused(make, text, dtype=dtype)
        refused(make, [text], dtype=dtype)
        refused(make, (1.0, text), dtype=dtype)
        refused(make, [[1, 2], [3, text]], dtype=dtype)


@pytest.mark.parametrize("dtype", [None, float, int, bool])
def test_arrays_of_text(dtype):
    for data in (np.array(["1", "2"]), np.array(["1", 2], dtype=object), np.array("1")):
        with pytest.raises(TypeError):
            nv.array(data, dtype=dtype)
        with pytest.raises(TypeError):
            nv.asarray(data, dtype=dtype)


@pytest.mark.parametrize("text", TEXTS, ids=repr)
def test_calculations(text):
    a = nv.array([1.0, 2.0])
    for name in ("add", "power", "arctan2", "maximum", "less", "logical_and", "dot"):
        refused(getattr(nv, name), a, text)
        refused(getattr(nv, name), text, a)
        refused(getattr(nv, name), text, text)
    for name in ("sqrt", "abs", "isnan", "round", "sum", "amax", "sort", "copy"):
        refused(getattr(nv, name), text)
    for call in (
        lambda: a + text,
        lambda: text * a,
        lambda: a == text,
        lambda: nv.full(2, text),
        lambda: nv.arange(text),
        lambda: nv.linspace(0.0, text, 3),
        lambda: nv.clip(a, 0, text),
        lambda: nv.fromiter([text], dtype=float),
        lambda: nv.isclose(a, a, rtol=text),
        lambda: nv.where(a > 1, a, text),
    ):
        refused(call)
    with pytest.raises(TypeError, match="text is not a number"):
        a += text


@pytest.mark.parametrize("text", TEXTS, ids=repr)
@pytest.mark.parametrize("dtype", [float, int, bool])
def test_assignment(text, dtype):
    a = nv.zeros((2, 2), dtype=dtype)
    for key in ((0, 0), 0, slice(None), [0, 1], a == a):
        refused(a.__setitem__, key, text)
    refused(a.__setitem__, 0, [text, text])
    assert not a.any()


def test_text_that_is_not_a_number_still_works():
    nv.random.seed("text")
    assert nv.linalg.norm(nv.array([[3.0, 4.0]]), ord="fro") == 5.0
    assert nv.frombuffer(b"12345678", dtype=int).shape == (1,)
    assert nv.zeros(2, dtype="int64").dtype is int
    assert "12" not in nv.array([12.0])
