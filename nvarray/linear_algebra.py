"""Linear algebra and vector geometry.

`linalg` provides `linalg.norm` and `linalg.det`; their bound methods are
listed below. `determinant` is also an alias for `linalg.det`. Matrix solves
and inversion are outside the library's scope; NumPy and SciPy can use shared
buffers. Long contiguous float vector dot products can use a different
accumulation order from sequential summation.
`linalg.norm` retains its existing positional `axis` and `keepdims` arguments;
`ord` is keyword-only. Singular-value-based norms use Jacobi rotations rather
than LAPACK.

For one- and two-dimensional float64 inputs with up to four vector components,
`vecdot` can write matching contiguous outputs directly. Nonfinite or extreme
values and hazardous input/output overlaps use conservative fallback paths.
"""

from ._core import (
    coplanar,
    cross,
    determinant,
    distance,
    dot,
    inner,
    linalg,
    matmul,
    normalize,
    outer,
    squared_distance,
    squared_length,
    vecdot,
)

det = linalg.det
norm = linalg.norm

__all__ = [
    "dot",
    "matmul",
    "cross",
    "inner",
    "outer",
    "vecdot",
    "squared_distance",
    "squared_length",
    "distance",
    "normalize",
    "coplanar",
    "determinant",
    "det",
    "norm",
]
