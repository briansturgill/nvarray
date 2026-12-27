#pragma once

#include "side.h"
#include "pairs.h"

#if NVARRAY_IEEE_BINARY64 && (NVARRAY_ARM_NEON || NVARRAY_MSVC_ARM64 || NVARRAY_X64_SSE2) && \
    (defined(__linux__) || defined(__APPLE__) || defined(_WIN32))
#define NVARRAY_THREADS 1
#else
#define NVARRAY_THREADS 0
#endif

// Run a shared loop over packed elements with the help of other threads. False if nothing
// was done: too few processors, or the workers are busy or asleep. Errors are reported as
// if the caller had done it all.
#if NVARRAY_THREADS
bool nvarray_share(nvarray_loop loop, const void *a, Py_ssize_t step_a, int width_a, const void *b,
                   Py_ssize_t step_b, int width_b, void *out, int width_out, Py_ssize_t size) noexcept;
#else
inline bool nvarray_share(nvarray_loop, const void *, Py_ssize_t, int, const void *, Py_ssize_t, int, void *, int,
                          Py_ssize_t) noexcept { return false; }
#endif

namespace {

// Shorter runs are done before the others have started.
constexpr Py_ssize_t shared_run = 32768;

// A loop that may be shared. Whatever isn't one long packed run goes the usual way.
struct sharing { kernel loop; };
inline void pair_plane(sharing run, const plane &p, int width_a, int width_b, int width_out) {
    if (p.rows == 1 && p.step_out == 1 && p.size >= shared_run && distance(p.step_a) == 1 &&
        (distance(p.step_b) == 1 || width_b == 1) &&
        nvarray_share(run.loop, p.a, p.step_a, width_a, p.b, p.step_b, width_b, p.out, width_out, p.size)) return;
    pair_plane(run.loop, p, width_a, width_b, width_out);
}

}  // namespace
