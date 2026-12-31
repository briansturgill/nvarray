"""Named shape-view operations with rank, empty, stepped and alias checks."""

from itertools import permutations

import numpy as np
import pytest

import nvarray as nv
from tests.test_binary_input_paths import native_view
from tests.test_public_paths import ENTRIES, observe

NAMES = {
    "transpose",
    "moveaxis",
    "rollaxis",
    "expand_dims",
    "squeeze",
    "flip",
    "fliplr",
    "array_split",
    "split",
    "broadcast_to",
}
APIS = [
    api
    for api in sorted(ENTRIES)
    if api.rsplit(".", 1)[-1] in NAMES and not api.startswith("nvarray.nvarray.")
]


# How many arguments after the array go by position, and the names of the others.
OPTIONS = {
    "rollaxis": (0, ("axis", "start")),
    "expand_dims": (0, ("axis",)),
    "squeeze": (0, ("axis",)),
    "flip": (0, ("axis",)),
    "split": (1, ("axis",)),
    "array_split": (1, ("axis",)),
}


def named(name, a, values):
    """Return the arguments of a call that names its options."""
    count, names = OPTIONS.get(name, (len(values), ()))
    return (a, *values[:count]), dict(zip(names, values[count:]))


def options_for(name, shape):
    rank = len(shape)
    axes = range(rank)
    if name == "transpose":
        yield ()
        yield from ((p,) for p in permutations(axes))
    elif name == "moveaxis":
        yield from ((i, j) for i in axes for j in axes)
        yield (tuple(axes), tuple(reversed(axes)))
    elif name == "rollaxis":
        yield (-1,)
        yield from ((i, j) for i in axes for j in range(-rank, rank + 1))
    elif name == "expand_dims":
        if rank < 4:
            yield from ((i,) for i in range(-rank - 1, rank + 1))
        if rank < 3:
            yield ((0, -1),)
    elif name == "squeeze":
        yield ()
        yield ((),)
        singletons = tuple(i for i in axes if shape[i] == 1)
        yield (singletons,)
        yield from ((i,) for i in singletons)
    elif name == "flip":
        yield ()
        yield ((),)
        yield from ((i,) for i in range(-rank, rank))
        yield (tuple(axes),)
    elif name == "fliplr":
        if rank >= 2:
            yield ()
    elif name in ("split", "array_split"):
        yield (1,)
        for i in axes:
            yield (1, i)
            yield (1, i - rank)
            yield ([0, 1, -1, shape[i] + 2], i)
            for count in (2, 3):
                if name == "array_split" or shape[i] % count == 0:
                    yield (count, i)
    elif name == "broadcast_to":
        yield (shape,)
        if rank < 4:
            yield ((3, *shape),)
        if 1 in shape:
            yield (tuple(3 if n == 1 else n for n in shape),)


def check_view(actual, expected, source, dtype, readonly):
    if isinstance(expected, list):
        assert len(actual) == len(expected)
        for a, b in zip(actual, expected, strict=True):
            check_view(a, b, source, dtype, readonly)
        return
    np.testing.assert_array_equal(actual, expected, strict=True)
    if expected.ndim == 0:
        assert type(actual) is dtype
    else:
        assert actual.dtype is dtype
        if expected.size:
            assert np.shares_memory(np.asarray(actual), np.asarray(source))
        assert actual.readonly == readonly


@pytest.mark.parametrize("api", APIS)
@pytest.mark.parametrize("dtype", (float, int, bool))
@pytest.mark.parametrize(
    "owned", (True, False, None), ids=("owned", "borrowed", "readonly")
)
def test_view_inputs(request, api, dtype, owned):
    name = api.rsplit(".", 1)[-1]
    reference = getattr(np, name)
    for shape in ((1,), (5,), (1, 5), (3, 1), (0, 5), (2, 1, 3), (1, 2, 1, 3)):
        for layout in ("dense", "stepped", "column"):
            raw = (np.arange(np.prod(shape)).reshape(shape) % 7).astype(dtype)
            if layout == "column":
                raw = np.asfortranarray(raw)
            if owned is None:
                raw.setflags(write=False)
            a = native_view(raw, owned is True)
            if layout == "stepped":
                raw, a = raw[..., ::-2], a[..., ::-2]
            for options in options_for(name, a.shape):
                expected = reference(raw, *options)
                actual = observe(request, api, *named(name, a, options))
                check_view(
                    actual, expected, a, dtype, name == "broadcast_to" or a.readonly
                )
    a = nv.ones((2, 3), dtype=dtype)
    invalid = {
        "transpose": ((0, 0),),
        "moveaxis": ((0, 1), (0,)),
        "rollaxis": (0, 3),
        "expand_dims": (3,),
        "squeeze": (0,),
        "flip": (2,),
        "fliplr": (),
        "split": (0,),
        "array_split": (0,),
        "broadcast_to": ((4, 3),),
    }[name]
    if name == "fliplr":
        a = nv.ones(3, dtype=dtype)
    observe(request, api, *named(name, a, invalid), error=ValueError)

    if name == "split":
        observe(request, api, (a, 2), {"axis": 1}, error=ValueError)
    if name in ("split", "array_split"):
        observe(request, api, (a, 1), {"axis": 2}, error=ValueError)
