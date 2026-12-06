"""Elementwise comparisons, predicates, logical and bitwise operations.

Comparison, logical, and bitwise operations that accept `out` and `where` do
not evaluate masked-off elements; without `out`, masked results are zero.
"""

from ._core import (
    allclose, array_equal, array_equiv, bitwise_and, bitwise_invert, bitwise_not,
    bitwise_or, bitwise_xor, equal, greater, greater_equal, invert, isclose,
    iscomplex, iscomplexobj, isfinite, isinf, isnan, isneginf, isposinf,
    isscalar, left_shift, less, less_equal, logical_and, logical_not, logical_or,
    logical_xor, not_equal, right_shift, signbit,
)

__all__ = [
    "isscalar", "iscomplexobj", "iscomplex", "isnan", "isinf", "isfinite",
    "signbit", "isneginf", "isposinf", "isclose", "allclose", "array_equal",
    "array_equiv", "equal", "not_equal", "less", "less_equal", "greater",
    "greater_equal", "logical_and", "logical_or", "logical_xor", "logical_not",
    "invert", "bitwise_invert", "bitwise_not", "bitwise_and", "bitwise_or",
    "bitwise_xor", "left_shift", "right_shift",
]
