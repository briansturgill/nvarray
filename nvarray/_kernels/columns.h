#pragma once

#include "platform.h"

#if NVARRAY_X64_SSE2
struct nvarray_three_columns_sse2 {
    __m128d values[3];
};

static inline nvarray_three_columns_sse2 nvarray_unpack_three_columns_sse2(
    __m128d a, __m128d b, __m128d c) noexcept {
    return {{_mm_shuffle_pd(a, b, 2), _mm_shuffle_pd(a, c, 1), _mm_shuffle_pd(b, c, 2)}};
}
#endif
