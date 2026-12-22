#pragma once

#include "platform.h"
#if NVARRAY_ARM_NEON || NVARRAY_MSVC_ARM64
#include <arm_neon.h>
template<bool Reversed = false, bool Invert = false>
static inline void nvarray_store_bool_masks(unsigned char *target, const uint64x2_t *masks) {
    const uint32x4_t low = vuzp1q_u32(
        vreinterpretq_u32_u64(masks[0]), vreinterpretq_u32_u64(masks[1]));
    const uint32x4_t high = vuzp1q_u32(
        vreinterpretq_u32_u64(masks[2]), vreinterpretq_u32_u64(masks[3]));
    const uint16x8_t halves = vuzp1q_u16(vreinterpretq_u16_u32(low), vreinterpretq_u16_u32(high));
    const uint8x8_t packed = vmovn_u16(halves);
    const uint8x8_t one = vdup_n_u8(1);
    const uint8x8_t bytes = Invert ? vbic_u8(one, packed) : vand_u8(packed, one);
    vst1_u8(target, Reversed ? vrev64_u8(bytes) : bytes);
}
template<bool Reversed = false, bool Invert = false>
static inline void nvarray_store_bool_masks16(unsigned char *target, const uint64x2_t *masks) {
    uint32x4_t words[4];
    for (int j = 0; j < 4; ++j)
        words[j] = vuzp1q_u32(vreinterpretq_u32_u64(masks[2*j]),
                             vreinterpretq_u32_u64(masks[2*j+1]));
    const auto lo = vuzp1q_u16(vreinterpretq_u16_u32(words[0]), vreinterpretq_u16_u32(words[1]));
    const auto hi = vuzp1q_u16(vreinterpretq_u16_u32(words[2]), vreinterpretq_u16_u32(words[3]));
    const auto packed = vuzp1q_u8(vreinterpretq_u8_u16(lo), vreinterpretq_u8_u16(hi));
    const auto one = vdupq_n_u8(1);
    auto bytes = Invert ? vbicq_u8(one, packed) : vandq_u8(packed, one);
    if (Reversed) {
        bytes = vrev64q_u8(bytes);
        bytes = vextq_u8(bytes, bytes, 8);
    }
    vst1q_u8(target, bytes);
}
#endif

#if NVARRAY_X64_SSE2
static inline __m128i nvarray_pack_double_masks_sse2(const __m128 *masks) noexcept {
    // Each double's two 32-bit words contain the same mask.
    const __m128i lo = _mm_castps_si128(
        _mm_shuffle_ps(masks[0], masks[1], _MM_SHUFFLE(2, 0, 2, 0)));
    const __m128i hi = _mm_castps_si128(
        _mm_shuffle_ps(masks[2], masks[3], _MM_SHUFFLE(2, 0, 2, 0)));
    const __m128i packed = _mm_packs_epi32(lo, hi);
    return _mm_packs_epi16(packed, packed);
}
#endif
