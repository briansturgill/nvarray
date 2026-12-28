"""Arrays to and from other libraries, without a copy where that is possible."""

import copy
import gc
import pickle
import sys
import weakref

import numpy as np
import pytest

import nvarray as nv

NUMBERS = "f8 f4 f2 i1 i2 i4 i8 u1 u2 u4 u8 ?".split()
SHARED = ("f8", "i8", "?")


class Interface:
    """Offers only `__array_interface__`, like a Pillow image."""

    def __init__(self, source: object, **changes: object) -> None:
        self.source = source
        self.__array_interface__ = {**source.__array_interface__, **changes}


class Method:
    """Offers only `__array__`, and shows wrong elements when indexed."""

    def __init__(self, source: np.ndarray) -> None:
        self.source, self.shape = source, source.shape

    def __getitem__(self, index: object) -> int:
        return 99

    def __array__(self, dtype: object = None, copy: bool | None = None) -> np.ndarray:
        return self.source


class Capsule:
    """Offers only DLPack, as new libraries or as old ones do."""

    def __init__(self, source: object, old: bool = False) -> None:
        self.source, self.old = source, old

    def __dlpack_device__(self) -> tuple[int, int]:
        return 1, 0

    def __dlpack__(self, **options: object) -> object:
        if self.old and options:
            raise TypeError("unexpected keyword argument")
        return self.source.__dlpack__(**options)


class Named(nv.nvarray):
    """A subclass with an attribute."""


def arrays() -> list[nv.nvarray]:
    table = nv.array([[float(3 * i + j) for j in range(3)] for i in range(4)])
    block = nv.arange(24).reshape(2, 3, 4)
    return [
        table,
        table[:, 1],
        table[::-1, ::2],
        table.T,
        block,
        block.T,
        nv.arange(5) > 2,
        nv.zeros((0, 3)),
    ]


def shares(one: object, other: object) -> bool:
    return np.shares_memory(np.asarray(one), np.asarray(other))


@pytest.mark.parametrize("offer", [Interface, Method, Capsule])
@pytest.mark.parametrize("dtype", NUMBERS)
def test_every_kind_of_number_is_read(offer: type, dtype: str) -> None:
    whole = np.arange(24).reshape(4, 6).astype(dtype)
    for source in (whole, whole.T, whole[::2, ::-1], whole[0]):
        shared, copied = nv.asarray(offer(source)), nv.array(offer(source))
        assert shared.tolist() == copied.tolist() == source.tolist()
        assert shared.shape == source.shape
        assert shares(shared, source) is (dtype in SHARED)
        assert not shares(copied, source)
        assert nv.asarray(offer(source), dtype=float).tolist() == source.tolist()
    assert nv.asarray(offer(np.array(1, dtype))) == 1


@pytest.mark.parametrize("offer", [Interface, Method])
@pytest.mark.parametrize("dtype", [">f8", "<f8", ">f4", ">i2", "<u4", ">i8"])
def test_either_byte_order(offer: type, dtype: str) -> None:
    source = np.array([1, 2, 300], dtype)
    assert nv.asarray(offer(source)).tolist() == [1, 2, 300]


@pytest.mark.parametrize("offer", [Interface, Method, Capsule])
def test_what_is_refused(offer: type) -> None:
    with pytest.raises(TypeError):
        nv.asarray(offer(np.array([1j])))
    with pytest.raises(OverflowError):
        nv.asarray(offer(np.array([1 << 63], np.uint64)))
    with pytest.raises(ValueError):
        nv.asarray(offer(np.array([1.0, np.nan])), dtype=int)
    with pytest.raises(ValueError):
        nv.asarray(offer(np.ones(3)), dtype=int, copy=False)
    assert shares(nv.asarray(offer(source := np.ones(3)), copy=False), source)


@pytest.mark.parametrize("offer", [Interface, Method, Capsule])
def test_read_only_stays_so(offer: type) -> None:
    source = np.arange(3.0)
    array = nv.asarray(offer(source))
    array[0] = 7
    assert source[0] == 7
    source.flags.writeable = False
    assert nv.asarray(offer(source)).readonly
    assert not nv.array(offer(source)).readonly


def test_interface_with_the_bytes_themselves() -> None:
    data = bytes(range(12))
    image = Interface(np.zeros((2, 2, 3), np.uint8), data=data)
    assert nv.asarray(image).tolist() == np.arange(12).reshape(2, 2, 3).tolist()
    image = Interface(
        np.zeros((2, 2), np.uint8), data=data, offset=11, strides=(-4, -1)
    )
    assert nv.asarray(image).tolist() == [[11, 10], [7, 6]]
    for changes in (
        {"offset": 1},
        {"strides": (6, 3, 2)},
        {"strides": (6, 3, -1)},
        {"shape": (-1, 2, 3)},
        {"strides": (6,)},
    ):
        with pytest.raises(ValueError):
            nv.asarray(Interface(np.zeros((2, 2, 3), np.uint8), data=data, **changes))


def test_our_arrays_by_each_way() -> None:
    for array in arrays():
        expected = np.array(array.tolist(), array.dtype).reshape(array.shape)
        array = array.copy() if array.readonly else array
        for given in (
            array.__array__(),
            np.asarray(Interface(array)),
            np.from_dlpack(array),
        ):
            np.testing.assert_array_equal(given, expected, strict=True)
            assert given.flags.writeable
            assert shares(given, array) or not array.size


def test_array_method_options() -> None:
    array = nv.array([1.0, 2.0])
    assert array.__array__(np.float32).dtype == np.float32
    assert not shares(array.__array__(copy=True), array)
    assert shares(array.__array__(copy=False), array)
    fixed = nv.asarray(memoryview(array).toreadonly())
    assert not fixed.__array__().flags.writeable
    assert fixed.__array_interface__["data"][1] is True


def test_dlpack_options() -> None:
    array = nv.array([1.0, 2.0])
    assert array.__dlpack_device__() == (1, 0)
    assert not shares(np.from_dlpack(array, copy=True), array)
    with pytest.raises(BufferError):
        array.__dlpack__(dl_device=(2, 0))
    fixed = nv.asarray(memoryview(array).toreadonly())
    with pytest.raises(BufferError):
        fixed.__dlpack__()
    assert not np.from_dlpack(fixed).flags.writeable
    assert nv.asarray(Capsule(array, old=True)).readonly
    capsule = array.__dlpack__()

    class Used(Capsule):
        def __dlpack__(self, **options: object) -> object:
            return capsule

    assert nv.asarray(Used(array)).tolist() == [1.0, 2.0]
    with pytest.raises(TypeError):
        nv.asarray(Used(array))


@pytest.mark.skipif(
    not hasattr(sys, "getrefcount"), reason="objects live on without counts"
)
@pytest.mark.parametrize(
    "borrow",
    [
        lambda a: a.__dlpack__(),
        lambda a: a.__dlpack__(max_version=(1, 0)),
        np.from_dlpack,
        lambda a: nv.asarray(Capsule(a)),
        lambda a: nv.asarray(Capsule(a, old=True)),
        lambda a: nv.asarray(Interface(a)),
        lambda a: a.__array__(),
    ],
)
def test_an_array_lives_as_long_as_it_is_used(borrow: object) -> None:
    array = Named(1000)
    array[:] = 5
    gone = weakref.ref(array)
    borrowed = borrow(array)
    del array
    gc.collect()
    assert gone() is not None
    if not type(borrowed).__name__ == "PyCapsule":
        assert borrowed.tolist() == [5.0] * 1000
    del borrowed
    gc.collect()
    assert gone() is None


def test_pickle_keeps_storage_apart() -> None:
    for array in arrays():
        buffers: list[pickle.PickleBuffer] = []
        data = pickle.dumps(array, 5, buffer_callback=buffers.append)
        restored = pickle.loads(data, buffers=buffers)
        assert restored.tolist() == array.tolist()
        assert (
            (restored.shape, restored.dtype, restored.readonly)
            == (array.shape, array.dtype, False)
        )
        assert len(buffers) == 1 and len(data) < 200
        steps = np.asarray(array).flags.c_contiguous and array.size
        assert shares(restored, array) is bool(steps)
        sent = [bytes(buffer.raw()) for buffer in buffers]
        apart = pickle.loads(data, buffers=sent)
        assert apart.tolist() == array.tolist() and not apart.readonly
        sent = [memoryview(buffer.raw()).toreadonly() for buffer in buffers]
        assert pickle.loads(data, buffers=sent).readonly or not array.size
        with pytest.raises(ValueError):
            pickle.loads(data, buffers=[bytes(1000)])


def test_pickle_keeps_a_subclass_and_storage_apart() -> None:
    array = Named(2, 3)
    array.name = "kept"
    buffers: list[pickle.PickleBuffer] = []
    data = pickle.dumps(array, 5, buffer_callback=buffers.append)
    restored = pickle.loads(data, buffers=buffers)
    assert type(restored) is Named and restored.name == "kept"
    assert shares(restored, array)
    assert not shares(pickle.loads(pickle.dumps(array, 5)), array)
    assert not shares(copy.deepcopy(array), array)


def test_pickle_obeys_a_subclass_with_its_own_reduce() -> None:
    assert pickle.loads(pickle.dumps(Reduced(3), 5)) == "its own"


class Reduced(nv.nvarray):
    """Says itself how it is pickled."""

    def __reduce__(self) -> tuple:
        return str, ("its own",)
