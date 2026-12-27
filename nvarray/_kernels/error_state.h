#pragma once

#include "platform.h"

#include <cfenv>
#include <cstdint>

namespace {

// The error state. The usual call only reads it twice. fetestexcept() does the
// same job everywhere else, but costs more than a short loop does.
#if NVARRAY_X64_SSE2
using float_state = unsigned;
constexpr float_state state_invalid = 1, state_zero = 4, state_overflow = 8;
inline float_state read_state() { return _mm_getcsr(); }
inline void write_state(float_state state) { _mm_setcsr(state); }
#elif defined(__aarch64__) && (defined(__GNUC__) || defined(__clang__))
using float_state = uint64_t;
constexpr float_state state_invalid = 1, state_zero = 2, state_overflow = 4;
inline float_state read_state() {
    float_state state;
    __asm__ volatile("mrs %0, fpsr" : "=r"(state) : : "memory");
    return state;
}
inline void write_state(float_state state) { __asm__ volatile("msr fpsr, %0" : : "r"(state) : "memory"); }
#else
using float_state = int;
constexpr float_state state_invalid = FE_INVALID, state_zero = FE_DIVBYZERO, state_overflow = FE_OVERFLOW;
inline float_state read_state() { return std::fetestexcept(FE_ALL_EXCEPT); }
inline void write_state(float_state state) {
    std::feclearexcept(FE_ALL_EXCEPT);
    if (state) std::feraiseexcept(state);
}
#endif

}  // namespace
