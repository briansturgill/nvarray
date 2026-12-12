"""Indexing, searching, sorting, and unique values.

Advanced indices accept native sequences, including range and nested tuples.
A top-level tuple still selects separate axes. NumPy index arrays require an
explicit asarray conversion. Sorting is stable in either direction; descending
sorts place NaNs first. Unique combines NaNs by default for flattened inputs,
with equal_nan=False preserving distinct occurrences. Rows with NaNs remain
distinct for axis=0. `take` supports exact-shape output reuse.
"""

from ._core import (
    argsort,
    argwhere,
    bincount,
    flatnonzero,
    ix_,
    nonzero,
    ravel_multi_index,
    searchsorted,
    sort,
    take,
    unique,
    unravel_index,
    where,
)

__all__ = [
    "take",
    "where",
    "argwhere",
    "nonzero",
    "flatnonzero",
    "unravel_index",
    "ravel_multi_index",
    "bincount",
    "searchsorted",
    "sort",
    "argsort",
    "ix_",
    "unique",
]
