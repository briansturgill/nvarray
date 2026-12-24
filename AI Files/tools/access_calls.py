"""Count public output and sequence lookups with stable numerical inputs."""

import gc
import gzip
from hashlib import sha256
import json
from pathlib import Path
import sys

import numpy as np


def sha(path):
    return sha256(path.read_bytes()).hexdigest()


def signature(value):
    a = np.asarray(value)
    return [list(a.shape), a.dtype.str, sha256(a.tobytes()).hexdigest()]


class DeferredOutput(tuple):
    """Give preliminary lookups no destination, then return the valid view."""

    reads = 0

    def __getitem__(self, key):
        self.reads += 1
        return None if self.reads <= 3 else super().__getitem__(key)


class EquivalentValues(list):
    """Keep each numeric value fixed and vary its scalar type after inference."""

    visits = 0

    def __init__(self, values, kind):
        super().__init__(values)
        self.cast = kind

    def __iter__(self):
        self.visits += 1
        data = super().__iter__()
        return data if self.visits == 1 else map(self.cast, data)

    def __getitem__(self, i):
        value = super().__getitem__(i)
        return value if not self.visits else self.cast(value)


def cases():
    for op in ("negative", "abs"):
        for rows in (1, 3, 17):
            for width in (3, 7, 8, 9, 33):
                for layout in ("regular", "deferred", "column"):
                    yield "write", op, rows, width, layout
    for op in ("floor", "ceil"):
        for n in (1, 2, 8, 17, 65):
            for dtype in ("bool", "int", "float"):
                yield "round", op, n, dtype
    for dtype in ("bool", "int", "float"):
        for n in (0, 1, 2, 9):
            for rank in (1, 2, 3):
                for reverse in (True, False):
                    yield "iterator", dtype, n, rank, reverse
    for n in (0, 1, 8, 64):
        for dtype in ("bool", "int", "float"):
            for cast in ("no", "equiv", "safe"):
                yield "square", n, dtype, cast


def fixture(lib, case):
    family = case[0]
    if family == "write":
        _, op, rows, width, layout = case
        data = (
            np.arange(rows * 2 * width, dtype=float).reshape(rows, width * 2) % 19
        ) - 9
        source = lib.array(data)
        destination = lib.array(np.full(data.shape, 91.25))
        if layout == "column":
            x = source.T
            target = destination.T
        else:
            x = source[:, ::-2]
            target = destination[:, ::2]
        deferred = layout != "regular" and lib is not np
        output = DeferredOutput((target,)) if deferred else (target,)

        def run():
            result = getattr(lib, op)(x, out=output)
            assert result is target, (case, getattr(output, "reads", None))
            if deferred:
                assert output.reads == 4
            return [signature(result), signature(destination), signature(source)]

    elif family == "round":
        _, op, n, dtype = case
        values = [float(i % 2) for i in range(n)]
        x = (
            values
            if lib is np
            else EquivalentValues(
                values, {"bool": bool, "int": int, "float": float}[dtype]
            )
        )

        def run():
            result = getattr(lib, op)(x)
            if lib is not np:
                assert x.visits == 2
            return [signature(result)]

    elif family == "iterator":
        _, dtype, n, rank, reverse = case
        shape = (n,) + (3,) * (rank - 1)
        raw = ((np.arange(np.prod(shape), dtype=np.int64) % 7) - 3).reshape(shape)
        x = lib.array(raw.astype(dtype))[::-1]

        def run():
            if lib is np:
                cursor = reversed(x) if reverse else iter(x)
            else:
                cursor = type(iter(x))(x, reverse)
                assert iter(cursor) is cursor
            values = [signature(v) for v in cursor]
            assert next(cursor, None) is None
            return [signature(x), *values]

    elif family == "square":
        _, n, dtype, casting = case
        x = lib.array((np.arange(n) % 11).astype(dtype))

        def run():
            try:
                y = lib.square(x, casting=casting)
            except TypeError:
                assert dtype == "bool" and casting != "safe"
                return ["TypeError"]
            if dtype == "bool":
                y = np.asarray(y, dtype=np.int64)
            return [signature(y)]

    return run


def collect():
    import nvarray as nv
    from nvarray import _core

    binary = Path(_core.__file__).resolve()
    assert __debug__ and binary.parent == Path.cwd() / "nvarray"
    traced = hasattr(_core, "_trace_start")
    rows = []
    gc.disable()
    try:
        for case in cases():
            perform = fixture(nv, case)
            if traced:
                _core._audit_reset()
                _core._trace_start()
            try:
                result = perform()
            finally:
                if traced:
                    markers = _core._trace_end()
                    _, work = _core._audit_counts()
            assert result == fixture(np, case)(), case
            row = dict(case=case, result=result)
            if traced:
                row.update(markers=markers, work=work)
            rows.append(row)
    finally:
        gc.enable()
    return dict(binary=sha(binary), driver=sha(Path(__file__)), records=rows)


if __name__ == "__main__":
    payload = collect()
    Path(sys.argv[1]).write_bytes(
        gzip.compress(json.dumps(payload, separators=(",", ":")).encode(), mtime=0)
    )
    print(payload["binary"], len(payload["records"]))
