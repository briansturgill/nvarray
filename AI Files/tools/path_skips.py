"""Verify the eight redundant or invalid combinations skipped in every build."""

import hashlib
import json
from pathlib import Path

import numpy as np
import nvarray as nv
from benchmarks.audit_build import build_record

# A change to the source of either parameter grid requires a fresh review.
REVIEWED = {
    "tests/test_array.py": "ccdaea83fc987a8e012f1fb3ba4099b5d8dd90347a4460735819323ea2f72e91",
    "tests/test_vectorization_audit.py": "6a15c65bb90cf873fa623ed016aba977f95e677dd3bd84f96b404c8c7e3d1425",
}


def rejected(function, *args, **kwargs):
    try:
        function(*args, **kwargs)
    except TypeError:
        return
    raise AssertionError(f"{function} accepted an unsupported type combination")


def controls():
    reasons = {}
    for dtype, op in [
        (bool, "subtract"),
        *((float, "bitwise_" + x) for x in ("or", "xor", "and")),
    ]:
        x = np.arange(-70, 38).reshape(3, 4, 9).astype(dtype)[1:].T
        y = ((np.arange(72) % 5) + 1).reshape(2, 4, 9).astype(dtype).T
        a, b = nv.asarray(x), nv.asarray(y)
        rejected(getattr(np, op), x, y)
        for pair in ((a, b), (x, y), (a, y)):
            rejected(getattr(nv, op), *pair, order="K")
        key = f"tests/test_array.py::test_column_major_binary_output_order[{x.dtype}-{op}]"
        reasons[key] = (
            "NumPy and nvarray reject the operand types before a layout can be checked"
        )
    for reverse in (False, True):
        x = (np.arange(65 * 3).reshape(65, 3) % 7 + 1).astype(bool)
        y = np.array([2, 3, 4], dtype=bool)
        if reverse:
            x, y = y, x
        rejected(np.subtract, x, y)
        rejected(nv.subtract, nv.array(x), nv.array(y))
        key = f"tests/test_vectorization_audit.py::test_mixed_broadcast_types[{reverse}-bool-bool-subtract]"
        reasons[key] = "Boolean subtraction raises TypeError for both backends"
    for index, n in enumerate((32767, 32768)):
        x = np.linspace(-1.0, 1.0, n)
        y = x.T.copy().T
        assert x.shape == y.shape == (n,) and x.strides == y.strides == (8,)
        assert nv.asarray(x).strides == nv.asarray(y).strides
        np.testing.assert_array_equal(x, y, strict=True)
        key = f"tests/test_array.py::test_dense_divide_reused_output_exception_replay[True-shape{index}]"
        reasons[key] = "Transposing the vector before and after copying gives identical shape, strides and values"
    return reasons


def receipt():
    return dict(
        sources={
            f: hashlib.sha256(Path(f).read_text().encode()).hexdigest()
            for f in REVIEWED
        },
        script=hashlib.sha256(Path(__file__).read_bytes()).hexdigest(),
        build=build_record(),
        reasons=controls(),
    )


if __name__ == "__main__":
    Path("skip-controls.json").write_text(json.dumps(receipt(), indent=2) + "\n")
