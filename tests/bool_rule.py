"""What nvarray refuses to do with bools, for the tests that compare with NumPy."""

import numpy as np

BITS = {"and", "or", "xor", "bitwise_and", "bitwise_or", "bitwise_xor"}
OPERATORS = (
    "add sub mul truediv floordiv mod pow divmod lshift rshift neg pos abs"
).split()
FUNCTIONS = (
    "add subtract multiply divide true_divide floor_divide remainder mod power pow "
    "divmod left_shift right_shift maximum minimum fmax fmin copysign hypot arctan2 "
    "clip negative positive abs absolute fabs sign signbit sqrt square floor ceil "
    "trunc rint round around radians degrees deg2rad rad2deg log log2 log10 log1p exp "
    "expm1 sin cos tan arcsin arccos arctan sinh arcsinh prod cumprod min max amin "
    "amax nanmin nanmax ptp var std squared_distance distance normalize cross"
).split()
MATH = {before + name for before in ("", "i", "r") for name in OPERATORS}
MATH |= set(FUNCTIONS)
BITS |= {before + name for before in "ir" for name in ("and", "or", "xor")}


def refuses(name: str, *dtypes: type) -> bool:
    """Whether nvarray raises TypeError for `name` with inputs of these types."""
    name = name.strip("_")
    bools = [np.dtype(dtype) == np.bool_ for dtype in dtypes]
    return any(bools) and (name in MATH or name in BITS and not all(bools))
