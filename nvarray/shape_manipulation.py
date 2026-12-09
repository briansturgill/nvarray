"""Shape, layout, broadcasting, and assembly operations.

Reshape copy controls select forced copies, required sharing, or copies as
needed. Internal reshaping uses C order. `concatenate` and `stack` support
output reuse, dtype selection, and casting rules. `trace` supports accumulator
dtypes and output reuse. Output shapes must match exactly for these operations.
"""

from ._core import (
    array_split, atleast_1d, atleast_2d, broadcast_arrays, broadcast_shapes,
    broadcast_to, column_stack, concatenate, diag, diagflat, diagonal,
    expand_dims, flip, fliplr, hstack, indices, meshgrid, moveaxis, repeat,
    reshape, roll, rollaxis, split, squeeze, stack, tile, trace, transpose,
    vstack,
)

__all__ = [
    "reshape", "transpose", "moveaxis", "rollaxis", "expand_dims", "squeeze",
    "flip", "fliplr", "roll", "broadcast_shapes", "broadcast_to",
    "broadcast_arrays", "meshgrid", "indices", "tile", "repeat", "split",
    "array_split", "diagonal", "diag", "diagflat", "trace", "atleast_1d",
    "atleast_2d", "concatenate", "vstack", "hstack", "column_stack", "stack",
]
