"""Check output normalization, write protection and missing random engine errors."""

import gzip
from hashlib import sha256
from itertools import product
import json
from pathlib import Path
import sys

import numpy as np


def cases():
    for name, layout, out in product(
        (
            "logical_and",
            "logical_or",
            "logical_xor",
            "equal",
            "less",
            "bitwise_and",
            "bitwise_xor",
            "add",
            "multiply",
            "subtract",
            "minimum",
            "maximum",
            "matmul",
            "dot",
            "negative",
            "absolute",
            "logical_not",
        ),
        ("C", "F", "reverse", "gap"),
        ("normal", "tuple", "empty", "readonly", "readonly_tuple"),
    ):
        yield name, layout, out
    for name, out in product(
        ("minimum", "maximum"), ("normal", "tuple", "empty", "readonly")
    ):
        yield name, "broadcast", out
    for name in ("rand", "randint", "seed"):
        yield name, "engine", "removed"


def view(x, layout):
    if layout == "F":
        return x.T
    if layout == "reverse":
        return x[::-1, ::-1]
    if layout == "gap":
        return x[:, ::2]
    return x


def collect():
    import nvarray as nv
    from nvarray import _core

    extension = Path(_core.__file__).resolve()
    assert __debug__ and extension.parent == Path.cwd() / "nvarray"
    traced = hasattr(_core, "_trace_start")
    records = []
    for case in cases():
        name, layout, form = case
        row = dict(case=case)
        if layout == "engine":
            # Corrupt only a fresh private instance, never the public singleton.
            instance = type(nv.random)()
            instance._generator = None
            fn, args, opts = getattr(instance, name), (4,), {}
            expected_error = (TypeError, "random generator cannot be None")
            owners = []
        else:
            fn = getattr(nv, name)
            n = 16
            shape = (n, 2 * n if layout == "gap" else n)
            raw = np.arange(np.prod(shape)).reshape(shape)
            a, b = (raw % 9 - 4).astype(float), (raw % 7 - 2).astype(float)
            if name.startswith("bitwise"):
                a, b = (a != 1), (b < 0)
            if layout == "broadcast":
                b = b[:1]
            values = (a,) if name in ("negative", "absolute", "logical_not") else (a, b)
            owners = [nv.array(x) for x in values]
            args = tuple(view(x, layout) for x in owners)
            ref = getattr(np, name)(*(view(x, layout) for x in values))
            raw_dest = np.zeros(shape, dtype=ref.dtype)
            raw_dest.fill(1)
            backing = nv.array(raw_dest)
            target = view(backing, layout)
            expected_error = None
            if form.startswith("readonly"):
                target = target.readonly_view()
                expected_error = (ValueError, "array is read-only")
            opts = dict(
                out=(
                    (None,)
                    if form == "empty"
                    else (target,) if form.endswith("tuple") else target
                )
            )
        original = [x.tobytes() for x in owners]
        if traced:
            _core._audit_reset()
            _core._trace_start()
        try:
            result = fn(*args, **opts)
        except (TypeError, ValueError) as error:
            assert expected_error == (type(error), str(error)), (case, error)
            row["error"] = [type(error).__name__, str(error)]
        else:
            assert expected_error is None, case
        finally:
            if traced:
                row["markers"] = _core._trace_end()
                _, row["work"] = _core._audit_counts()
        assert original == [x.tobytes() for x in owners], case
        if layout != "engine":
            if expected_error is None:
                if form != "empty":
                    assert result is target, case
                    view(raw_dest, layout)[:] = ref
                np.testing.assert_array_equal(np.asarray(result), ref, strict=True)
                row["result"] = sha256(result.tobytes()).hexdigest()
            assert backing.tobytes() == raw_dest.tobytes(), case
        records.append(row)
    return dict(
        binary=sha256(extension.read_bytes()).hexdigest(),
        script=sha256(Path(__file__).read_bytes()).hexdigest(),
        records=records,
    )


if __name__ == "__main__":
    data = collect()
    Path(sys.argv[1]).write_bytes(gzip.compress(json.dumps(data).encode(), mtime=0))
    print(data["binary"], len(data["records"]), "output and engine checks")
