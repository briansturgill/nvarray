"""Index selection, searching, sorting, and set operations."""

from ._core import (
    argsort, argwhere, bincount, flatnonzero, ix_, nonzero, ravel_multi_index,
    searchsorted, sort, take, unique, unravel_index, where,
)

__all__ = [
    "take", "where", "argwhere", "nonzero", "flatnonzero", "unravel_index",
    "ravel_multi_index", "bincount", "searchsorted", "sort", "argsort", "ix_",
    "unique",
]
