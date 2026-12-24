"""Compare grid sharing after a write and assembly layout after a reshape."""

import argparse
from collections import Counter
import gzip
import hashlib
from itertools import product
import json
from pathlib import Path
import sys

import numpy as np

sys.path.insert(0, str(Path.cwd()))
import nvarray as nv


def grid_cases():
    """Change the source through its owner after creating the coordinate views."""
    for dtype, step, storage, rank in product(
        (int, float, bool),
        (1, -1, 2, -2, 0),
        ("owned", "borrowed", "readonly"),
        (1, 2, 4),
    ):
        if not step and storage != "readonly":
            continue
        for name, options in [
            ("ix_", {}),
            *(
                ("meshgrid", dict(indexing=indexing, sparse=sparse, copy=copy))
                for indexing, sparse, copy in product(
                    ("xy", "ij"), (False, True), (False, True)
                )
            ),
        ]:
            # Keep distinct owners on the two sides. Read-only views still have
            # a writable owner, so they can expose a hidden copy after a write.
            data = np.arange(16, dtype=np.int64).astype(dtype)
            if dtype is bool:
                data[::3] = False
            owner = nv.array(data) if storage == "owned" else data.copy()
            key = slice(1, 13, step) if step > 0 else slice(13, 1, step)
            first = 1 if step >= 0 else 13
            if step:
                vector, reference = owner[key], data[key]
            else:
                vector = np.broadcast_to(owner[1:2], (6,))
                reference = np.broadcast_to(data[1:2], (6,))
            if storage != "owned":
                if storage == "readonly":
                    vector.flags.writeable = False
                vector = nv.asarray(vector, copy=False)
            assert vector.strides == reference.strides
            inputs = [np.arange(i + 2, dtype=np.int64) for i in range(rank)]
            index = 0 if rank == 1 else 1
            inputs[index] = reference
            native = [nv.asarray(x) for x in inputs]
            native[index] = vector
            expected = getattr(np, name)(*inputs, **options)
            actual = getattr(nv, name)(*native, **options)
            for a, b in zip(actual, expected, strict=True):
                np.testing.assert_array_equal(np.asarray(a), b, strict=True)
            result, oracle = actual[index], expected[index]
            if name == "meshgrid" and not options["copy"] and not options["sparse"]:
                assert result.readonly
            shares = np.shares_memory(np.asarray(result), np.asarray(vector))
            reference_shares = np.shares_memory(oracle, reference)
            previous = np.asarray(result).copy()
            value = not bool(data[first]) if dtype is bool else 99
            data[first] = value
            owner[first] = value
            changed = not np.array_equal(previous, np.asarray(result))
            assert changed == shares
            assert (not np.array_equal(previous, oracle)) == reference_shares
            yield dict(
                operation=name,
                options=options,
                dtype=dtype.__name__,
                step=step,
                storage=storage,
                rank=rank,
                readonly=bool(result.readonly),
                strides=result.strides,
                numpy_strides=oracle.strides,
                shares=shares,
                numpy_shares=reference_shares,
                after_write_equal=np.array_equal(np.asarray(result), oracle),
            )


def flatten_view(module, array):
    try:
        view = module.reshape(array, (-1,), copy=False)
    except ValueError:
        return False
    assert np.shares_memory(np.asarray(array), np.asarray(view))
    return True


def matrix(layout, dtype, offset):
    data = (np.arange(30, dtype=np.int64) + offset).reshape(6, 5)
    if dtype is bool:
        data = data % 3 != 0
    data = data.astype(dtype)
    if layout == "C":
        return data[:3]
    columns = np.asfortranarray(data)
    if layout == "F":
        return columns[:3].copy(order="F")
    if layout == "reverse-F":
        return columns[:3].copy(order="F")[::-1]
    return columns[::2]


def assembly_cases():
    """Check the next C-order reshape and independently exercise explicit outputs."""
    calls = [("concatenate", axis) for axis in (0, 1)]
    calls.extend((name, None) for name in ("column_stack", "hstack", "vstack"))
    calls.extend(("stack", axis) for axis in (0, 1, 2))
    layouts = ("C", "F", "reverse-F", "stepped-F")
    for dtype, left, right, (name, axis) in product(
        (int, float, bool), layouts, layouts, calls
    ):
        args = matrix(left, dtype, 0), matrix(right, dtype, 31)
        native = tuple(nv.asarray(a, copy=False) for a in args)
        options = {} if axis is None else dict(axis=axis)
        expected = getattr(np, name)(args, **options)
        actual = getattr(nv, name)(native, **options)
        np.testing.assert_array_equal(np.asarray(actual), expected, strict=True)
        assert not any(np.shares_memory(np.asarray(actual), a) for a in args)
        if name == "stack":
            assert actual.strides == expected.strides
        if axis is not None:
            for order in ("C", "F"):
                parent = np.full(
                    (*expected.shape[:-1], expected.shape[-1] * 2),
                    1,
                    dtype=dtype,
                    order=order,
                )
                before = parent.copy()
                before[..., ::2] = expected
                view = parent[..., ::2]
                out = nv.asarray(view, copy=False)
                assert getattr(nv, name)(native, out=out, **options) is out
                assert out.strides == view.strides
                np.testing.assert_array_equal(parent, before, strict=True)
        yield dict(
            operation=name,
            axis=axis,
            dtype=dtype.__name__,
            left=left,
            right=right,
            strides=actual.strides,
            numpy_strides=expected.strides,
            reshape_view=flatten_view(nv, actual),
            numpy_reshape_view=flatten_view(np, expected),
        )


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("output", type=Path)
    args = parser.parse_args()
    binary = Path(nv._core.__file__).resolve()
    if binary.parent != Path.cwd() / "nvarray":
        parser.error(f"expected the local release extension, got {binary}")
    grids, joins = list(grid_cases()), list(assembly_cases())
    print(
        len(grids),
        "grid cases, differences after write",
        Counter(r["operation"] for r in grids if not r["after_write_equal"]),
    )
    print(
        len(joins),
        "assembly cases, reshape differences",
        Counter(
            r["operation"]
            for r in joins
            if r["reshape_view"] != r["numpy_reshape_view"]
        ),
    )
    evidence = dict(
        numpy=np.__version__,
        extension=hashlib.sha256(binary.read_bytes()).hexdigest(),
        script=hashlib.sha256(Path(__file__).read_bytes()).hexdigest(),
        grids=grids,
        joins=joins,
    )
    args.output.write_bytes(gzip.compress(json.dumps(evidence).encode(), mtime=0))


if __name__ == "__main__":
    main()
