"""Reductions and statistics.

`sum` and `mean` accept tuples of axes and optional `dtype` and `out`.
An output array must match the result shape and dtype. Other reductions accept
a single integer axis or `None`. The third positional argument of `sum` and
`mean` is `keepdims`. Their `dtype` and `out` options are keyword-only.
Floating-point results and warnings can differ from NumPy. Long contiguous sums may use a different accumulation order.
"""

from ._core import (
    all, amax, amin, any, argmax, argmin, count_nonzero, cumsum, mean,
    nanmax, nanmin, nansum, prod, ptp, std, sum, var,
)

__all__ = [
    "sum", "amin", "amax", "all", "any", "prod", "argmin", "argmax", "ptp",
    "nansum", "nanmin", "nanmax", "mean", "var", "std", "cumsum",
    "count_nonzero",
]
