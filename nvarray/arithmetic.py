"""Elementwise arithmetic and real-valued math.

Elementwise `out` accepts a writable destination or a one-item tuple.
Its shape may expand the operand broadcast shape. `casting` controls output
conversion (default `same_kind`); `no` and `equiv` also prohibit implicit
input promotion. `round` requires the exact shape and permits output conversion.
`divmod` takes two destinations or None entries in a tuple. Destinations must
occupy disjoint storage. Matching contiguous fmax/fmin/copysign destinations are written directly when
input overlaps are safe. Other output paths can still use temporaries.
Some kernels write directly, so a floating-point warning promoted to an
exception can leave the destination modified.

Boolean floor-division and shift results are int64, as are Boolean-only power
and remainder. For nonzero divisors, float floor division follows Python's
floor-division behavior. Scalar power exponents 0, 1, 2, -1, and 0.5 use specialized
operations and can differ from array exponents.

On supported systems, vectorized trigonometric results can differ slightly
from scalar results depending on array size and other elements.
"""

from ._core import (
    abs,
    absolute,
    add,
    arccos,
    arcsin,
    arcsinh,
    arctan,
    arctan2,
    around,
    ceil,
    clip,
    copysign,
    cos,
    deg2rad,
    degrees,
    diff,
    divide,
    divmod,
    exp,
    expm1,
    fabs,
    floor,
    floor_divide,
    fmax,
    fmin,
    hypot,
    interp,
    log,
    log10,
    log1p,
    log2,
    maximum,
    minimum,
    mod,
    multiply,
    negative,
    positive,
    pow,
    power,
    rad2deg,
    radians,
    remainder,
    rint,
    round,
    sign,
    sin,
    sinh,
    sqrt,
    square,
    subtract,
    tan,
    true_divide,
    trunc,
)

__all__ = [
    "abs",
    "absolute",
    "add",
    "subtract",
    "multiply",
    "divide",
    "true_divide",
    "floor_divide",
    "remainder",
    "mod",
    "divmod",
    "power",
    "pow",
    "negative",
    "positive",
    "square",
    "fabs",
    "log",
    "log10",
    "log2",
    "log1p",
    "exp",
    "expm1",
    "sin",
    "cos",
    "tan",
    "arcsin",
    "arccos",
    "arcsinh",
    "arctan",
    "arctan2",
    "sinh",
    "sqrt",
    "floor",
    "ceil",
    "trunc",
    "rint",
    "round",
    "around",
    "sign",
    "radians",
    "degrees",
    "deg2rad",
    "rad2deg",
    "maximum",
    "minimum",
    "fmax",
    "fmin",
    "hypot",
    "copysign",
    "clip",
    "diff",
    "interp",
]
