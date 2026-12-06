"""Elementwise arithmetic, real-valued math, and interpolation.

Named arithmetic and unary operators with `out` and `where` do not evaluate
masked-off elements; without `out`, those results are zero-filled. Most such
operators accept a compatible broadcast output shape and dtype; `divide`
requires the exact broadcast shape and a float dtype. Some output paths write
directly, so a warning treated as an exception can leave `out` partially
modified. Other math functions do not generally support these options.

Boolean floor-division and shift results are int64, as are Boolean-only power
and remainder. For nonzero divisors, float floor division follows Python's
floor-division behavior. Scalar power exponents 0, 1, 2, -1, and 0.5 use specialized
operations and can differ from array exponents.

On supported systems, vectorized trigonometric results can differ slightly
from scalar results depending on array size and other elements.
"""

from ._core import (
    abs, absolute, add, arccos, arcsin, arcsinh, arctan, arctan2, around,
    ceil, clip, conjugate, copysign, cos, deg2rad, degrees, diff, divide,
    divmod, exp, expm1, fabs, floor, floor_divide, fmax, fmin, hypot, imag,
    interp, log, log10, log1p, log2, maximum, minimum, mod, multiply, negative,
    positive, pow, power, rad2deg, radians, real, remainder, rint, round, sign,
    sin, sinh, sqrt, square, subtract, tan, true_divide, trunc,
)

__all__ = [
    "abs", "absolute", "add", "subtract", "multiply", "divide", "true_divide",
    "floor_divide", "remainder", "mod", "divmod", "power", "pow", "negative",
    "positive", "square", "fabs", "conjugate", "real", "imag", "log", "log10",
    "log2", "log1p", "exp", "expm1", "sin", "cos", "tan", "arcsin",
    "arccos", "arcsinh", "arctan", "arctan2", "sinh", "sqrt", "floor",
    "ceil", "trunc", "rint", "round", "around", "sign", "radians", "degrees",
    "deg2rad", "rad2deg", "maximum", "minimum", "fmax", "fmin", "hypot",
    "copysign", "clip", "diff", "interp",
]
