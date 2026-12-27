#pragma once

#include "side.h"

// Everything that brings many elements down to fewer.
enum nvarray_folding {
    nvarray_fold_sum,
    nvarray_fold_product,
    nvarray_fold_minimum,
    nvarray_fold_maximum,
    nvarray_fold_all,
    nvarray_fold_any,
    nvarray_fold_count,
    nvarray_fold_nansum,
    nvarray_fold_nanmin,
    nvarray_fold_nanmax,
    nvarray_fold_squares,
    nvarray_fold_own_squares,
};

// Fold the axes whose bit is set in `folded`. `out` is contiguous and holds one
// element for each place along the other axes, in C order. `number` is the kind to
// calculate in, float64 or int64, for the sums and products. The others know theirs:
// truth gives bools, a count int64, and an extreme the kind of the source.
//
// Squares are of the distances from `centers`, which has the shape of `out`, and own
// squares of the elements themselves.
//
// Returns nonzero if a calculation in squares went wrong, or if nanmin or nanmax met
// a slice with nothing but NaNs.
int nvarray_fold(const nvarray_side *source, const Py_ssize_t *dims, int ndim, unsigned folded,
                 int number, void *out, int op, const double *centers) noexcept;

// The place of the first extreme along `axis`, or in the whole array in C order when
// it is negative. The first NaN wins. No axis may be empty along the way.
void nvarray_fold_index(const nvarray_side *source, const Py_ssize_t *dims, int ndim, int axis,
                        int64_t *out, bool largest) noexcept;

// Running sums or products along one axis, into a contiguous array of kind `number`.
void nvarray_scan(const nvarray_side *source, const Py_ssize_t *dims, int ndim, int axis,
                  int number, void *out, bool product) noexcept;
