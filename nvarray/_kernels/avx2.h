#pragma once

#if defined(_MSC_VER)
#include <intrin.h>
#endif

inline bool nvarray_avx2_supported() noexcept {
#if defined(_MSC_VER)
    static const bool supported = [] {
        int features[4];
        __cpuid(features, 0);
        if (features[0] < 7) return false;
        __cpuid(features, 1);
        constexpr int osxsave_and_avx = (1 << 27) | (1 << 28);
        if ((features[2] & osxsave_and_avx) != osxsave_and_avx || (_xgetbv(0) & 6) != 6)
            return false;
        __cpuidex(features, 7, 0);
        return (features[1] & (1 << 5)) != 0;
    }();
    return supported;
#else
    return __builtin_cpu_supports("avx2");
#endif
}
