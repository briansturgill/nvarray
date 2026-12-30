"""Reductions and statistics.

Reductions accept `out` with the exact result shape and permit output dtype
conversion. Scalar output arrays are unavailable because arrays have at least
one dimension; use `keepdims=True` on reductions supporting it.
`sum`, `mean`, `nansum` and `count_nonzero` accept tuples of axes; other
reductions accept an integer axis or None. Everything after `axis` needs its
name, except in `cumsum` and `cumprod`. `keepdims` is True or False. Products, cumulative sums/products, NaN sums, and
variance also accept accumulator dtypes. `std(dtype=...)` requires float.
`correction` is a synonym for `ddof`; supplying both is an error.
Floating-point results and warnings can differ from NumPy. Long contiguous sums may use a different accumulation order.
"""

from ._core import (
    all,
    amax,
    amin,
    any,
    argmax,
    argmin,
    count_nonzero,
    cumprod,
    cumsum,
    mean,
    nanmax,
    nanmin,
    nansum,
    prod,
    ptp,
    std,
    sum,
    var,
)

__all__ = [
    "sum",
    "amin",
    "amax",
    "all",
    "any",
    "prod",
    "argmin",
    "argmax",
    "ptp",
    "nansum",
    "nanmin",
    "nanmax",
    "mean",
    "var",
    "std",
    "cumsum",
    "count_nonzero",
    "cumprod",
]
