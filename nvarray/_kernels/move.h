#pragma once

#include "side.h"

#include <cstdint>

// Copy elements of `width` bytes, 8 or 1, as they are. A source step of zero repeats.
void nvarray_copy(const void *source, const Py_ssize_t *steps, void *out, const Py_ssize_t *out_steps,
                  const Py_ssize_t *dims, int ndim, int width) noexcept;

// Copy into another type. True if a float had no int64 to become. Flags are untouched.
bool nvarray_convert(const nvarray_side *source, void *out, int out_kind, const Py_ssize_t *out_steps,
                     const Py_ssize_t *dims, int ndim) noexcept;

// Which elements an index picks: those at `places`, with the plain axes around them. The
// first `before` axes come before the places in the result, and the others after them.
struct nvarray_pick {
    Py_ssize_t origin, count;
    int before, ndim;
    Py_ssize_t dims[4], steps[4];
};

// Read what was picked into a packed result, or write packed values to it. With
// `repeats`, there is one value for every place.
void nvarray_gather(const void *source, const nvarray_pick *pick, const int64_t *places, void *out,
                    int width) noexcept;
void nvarray_scatter(void *target, const nvarray_pick *pick, const int64_t *places, const void *values,
                     bool repeats, int width) noexcept;

// `strict` knows no negative indices.
enum nvarray_index_mode { nvarray_index_raise, nvarray_index_wrap, nvarray_index_clip, nvarray_index_strict };

// Add one axis's index array to the places. False if an index is out of range.
bool nvarray_add_places(const int64_t *indices, const Py_ssize_t *index_steps, const Py_ssize_t *dims,
                        int ndim, Py_ssize_t length, Py_ssize_t step, int mode, int64_t *places) noexcept;

// A mask over a whole array. Gather and scatter stop after `count` elements.
Py_ssize_t nvarray_mask_count(const unsigned char *mask, const Py_ssize_t *steps, const Py_ssize_t *dims,
                              int ndim) noexcept;
void nvarray_mask_gather(const void *source, const Py_ssize_t *steps, const unsigned char *mask,
                         const Py_ssize_t *mask_steps, const Py_ssize_t *dims, int ndim, void *out,
                         Py_ssize_t count, int width) noexcept;
void nvarray_mask_scatter(void *target, const Py_ssize_t *steps, const unsigned char *mask,
                          const Py_ssize_t *mask_steps, const Py_ssize_t *dims, int ndim, const void *values,
                          bool repeats, Py_ssize_t count, int width) noexcept;
