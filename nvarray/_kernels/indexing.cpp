#include "indexing.h"

template<int fixed_step>
static bool nvarray_index_offsets_loop(
        const int64_t *__restrict indices, Py_ssize_t *__restrict destinations, Py_ssize_t count,
        Py_ssize_t length, Py_ssize_t origin, Py_ssize_t step) noexcept {
    const uint64_t extent = static_cast<uint64_t>(length);
    uint64_t invalid = 0;
    for (Py_ssize_t i = 0; i < count; ++i) {
        const int64_t raw = indices[i];
        const uint64_t normalized = static_cast<uint64_t>(raw) + (raw < 0 ? extent : 0);
        invalid |= normalized >= extent;
        // Offsets from invalid indices are discarded before any store.
        const uintptr_t stride = static_cast<uintptr_t>(fixed_step ? fixed_step : step);
        const uintptr_t offset = static_cast<uintptr_t>(origin) +
            static_cast<uintptr_t>(normalized) * stride;
        destinations[i] = static_cast<Py_ssize_t>(offset);
    }
    return invalid == 0;
}

bool nvarray_checked_index_offsets(
        const int64_t *indices, Py_ssize_t *destinations, Py_ssize_t count,
        Py_ssize_t length, Py_ssize_t origin, Py_ssize_t step) noexcept {
    if (step == 1)
        return nvarray_index_offsets_loop<1>(indices, destinations, count, length, origin, step);
    if (step == -1)
        return nvarray_index_offsets_loop<-1>(indices, destinations, count, length, origin, step);
    if (step == 2)
        return nvarray_index_offsets_loop<2>(indices, destinations, count, length, origin, step);
    if (step == -2)
        return nvarray_index_offsets_loop<-2>(indices, destinations, count, length, origin, step);
    return nvarray_index_offsets_loop<0>(indices, destinations, count, length, origin, step);
}
