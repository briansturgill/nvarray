"""Named repeated, rolled and differenced copies over shape and layout."""

import math
import numpy as np
import pytest

import nvarray as nv
from tests.test_public_paths import ENTRIES, observe

NAMES = {"repeat", "tile", "roll", "diff"}
APIS = [api for api in sorted(ENTRIES) if api.rsplit(".", 1)[-1] in NAMES]


def cases(name, data):
    rank = data.ndim
    if name == "tile":
        for reps in (
            0,
            1,
            3,
            tuple(2 for _ in range(rank)),
            (0,) * rank,
            (2, 1) if rank == 1 else (2, 1) * (rank // 2),
        ):
            yield (reps,), {}, (reps,), {}
    elif name == "repeat":
        for axis in (None, *range(-rank, rank)):
            count = data.size if axis is None else data.shape[axis]
            for repeats in (0, 1, 3, 9):
                yield (repeats,), {"axis": axis}, (repeats,), {"axis": axis}
            raw = np.arange(count * 2, dtype=int)[::-2] % 4
            yield (nv.asarray(raw),), {"axis": axis}, (raw,), {"axis": axis}
    elif name == "roll":
        for axis in (None, *range(-rank, rank)):
            for shift in (0, 1, -3, 17):
                yield (shift,), {"axis": axis}, (shift,), {"axis": axis}
        axes = tuple(range(rank))
        shifts = tuple(i + 1 for i in axes)
        yield (shifts,), {"axis": axes}, (shifts,), {"axis": axes}
    else:
        none, one = data.dtype.type(0).item(), data.dtype.type(1).item()
        for axis in range(-rank, rank):
            for n in (0, 1, 2, 5):
                for options in (
                    {},
                    {"prepend": none},
                    {"append": one},
                    {"prepend": none, "append": one},
                ):
                    kwargs = dict(n=n, axis=axis, **options)
                    yield (), kwargs, (), kwargs
            shape = list(data.shape)
            shape[axis] = 1
            boundary = np.zeros(shape, dtype=data.dtype)
            yield (
                (),
                {
                    "axis": axis,
                    "prepend": nv.asarray(boundary),
                    "append": nv.asarray(boundary),
                },
                (),
                {"axis": axis, "prepend": boundary, "append": boundary},
            )


@pytest.mark.parametrize("api", APIS)
@pytest.mark.parametrize("dtype", (float, int, bool))
@pytest.mark.parametrize("owned", (True, False), ids=("owned", "borrowed"))
def test_copy_shape_inputs(request, api, dtype, owned):
    name = api.rsplit(".", 1)[-1]
    reference = getattr(np, name)
    for shape in ((17,), (3, 5), (2, 3, 5), (1, 2, 3, 5), (0, 3)):
        original = (np.arange(math.prod(shape)).reshape(shape) % 7).astype(dtype)
        for layout in ("dense", "column", "reversed"):
            data = np.asfortranarray(original) if layout == "column" else original
            a = nv.asarray(data, copy=owned)
            if layout == "reversed":
                a, data = a[..., ::-2], data[..., ::-2]
            for args, options, ref_args, ref_options in cases(name, data):
                actual = observe(request, api, (a, *args), options)
                expected = reference(data, *ref_args, **ref_options)
                np.testing.assert_array_equal(actual, expected, strict=True)
    a = nv.arange(3, dtype=dtype)
    if name in ("repeat", "tile"):
        observe(request, api, (a, -1), {}, error=ValueError)
    elif name == "diff":
        observe(request, api, (a,), {"n": -1}, error=ValueError)
        observe(request, api, (a,), {"axis": 1}, error=ValueError)
    else:
        observe(request, api, (a, 1), {"axis": 1}, error=ValueError)
