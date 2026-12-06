"""Reductions and statistics.

Reductions accept a single integer axis or `None`; those with `keepdims` retain
the reduced dimension when requested. Floating-point results and warnings can
differ from NumPy. Long contiguous sums may use a different accumulation order.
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
