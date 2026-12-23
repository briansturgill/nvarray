#include "assembly.h"
#include "platform.h"
#include "columns.h"
#include <algorithm>
#include <cstring>
#if NVARRAY_ARM_NEON || NVARRAY_MSVC_ARM64
#include <arm_neon.h>
#endif

template<int count, int third_step>
static void nvarray_stack_vector_words_loop(
        const char *first, const char *second, const char *third,
        char *__restrict target, Py_ssize_t rows) noexcept {
    Py_ssize_t i = 0;
#if NVARRAY_MSVC_ARM64 || (NVARRAY_ARM_NEON && defined(__GNUC__) && !defined(__clang__))
    for (; i + 1 < rows; i += 2) {
        uint64x2_t a, b;
        std::memcpy(&a, first + i * sizeof(uint64_t), sizeof(a));
        std::memcpy(&b, second + i * sizeof(uint64_t), sizeof(b));
        auto *out = reinterpret_cast<uint64_t *>(target + i * count * sizeof(uint64_t));
        if constexpr (count == 2) {
            const uint64x2x2_t words = {{a, b}};
            vst2q_u64(out, words);
        } else {
            uint64x2_t c;
            if constexpr (third_step == 1) {
                std::memcpy(&c, third + i * sizeof(uint64_t), sizeof(c));
            } else {
                uint64_t first_word, second_word;
                std::memcpy(&first_word, third + i * third_step * sizeof(uint64_t), sizeof(first_word));
                std::memcpy(&second_word, third + (i + 1) * third_step * sizeof(uint64_t), sizeof(second_word));
                c = vsetq_lane_u64(second_word, vdupq_n_u64(first_word), 1);
            }
            const uint64x2x3_t words = {{a, b, c}};
            vst3q_u64(out, words);
        }
    }
#endif
    for (; i < rows; ++i) {
        char *out = target + i * count * sizeof(uint64_t);
        std::memcpy(out, first + i * sizeof(uint64_t), sizeof(uint64_t));
        std::memcpy(out + sizeof(uint64_t), second + i * sizeof(uint64_t), sizeof(uint64_t));
        if constexpr (count == 3)
            std::memcpy(out + 2 * sizeof(uint64_t),
                        third + i * third_step * sizeof(uint64_t), sizeof(uint64_t));
    }
}

bool nvarray_stack_vector_words(const char *first, const char *second, const char *third,
        char *target, Py_ssize_t rows, Py_ssize_t count,
        Py_ssize_t first_step, Py_ssize_t second_step, Py_ssize_t third_step) noexcept {
#if NVARRAY_ARM_NEON || NVARRAY_MSVC_ARM64 || NVARRAY_MSVC_X64
    if (first_step != sizeof(uint64_t) || second_step != sizeof(uint64_t))
        return false;
    if (count == 2)
        nvarray_stack_vector_words_loop<2, 0>(first, second, third, target, rows);
    else if (count == 3 && third_step == sizeof(uint64_t))
        nvarray_stack_vector_words_loop<3, 1>(first, second, third, target, rows);
    else if (count == 3 && third_step == 3 * sizeof(uint64_t))
        nvarray_stack_vector_words_loop<3, 3>(first, second, third, target, rows);
    else
        return false;
    return true;
#else
    return false;
#endif
}

#if defined(__has_builtin)
#if __has_builtin(__builtin_shufflevector) && !defined(_MSC_VER)
#define NVARRAY_TRANSPOSE_WORD_SHUFFLE 1
#endif
#endif

static inline void nvarray_transpose_two_by_two_words(
        const char *src, char *dst, Py_ssize_t source_stride,
        Py_ssize_t target_stride) noexcept {
#ifdef NVARRAY_TRANSPOSE_WORD_SHUFFLE
    using WordPair = uint64_t __attribute__((vector_size(16)));
    WordPair first, second;
    memcpy(&first, src, sizeof(first));
    memcpy(&second, src + source_stride, sizeof(second));
    const WordPair upper = __builtin_shufflevector(first, second, 0, 2);
    const WordPair lower = __builtin_shufflevector(first, second, 1, 3);
    memcpy(dst, &upper, sizeof(upper));
    memcpy(dst + target_stride, &lower, sizeof(lower));
#else
    uint64_t first[2], second[2];
    memcpy(first, src, sizeof(first));
    memcpy(second, src + source_stride, sizeof(second));
    const uint64_t upper[2] = {first[0], second[0]};
    const uint64_t lower[2] = {first[1], second[1]};
    memcpy(dst, upper, sizeof(upper));
    memcpy(dst + target_stride, lower, sizeof(lower));
#endif
}
#undef NVARRAY_TRANSPOSE_WORD_SHUFFLE

void nvarray_copy_fortran_words(const char *source, char *target,
                                       const Py_ssize_t *shape, int ndim) noexcept {
    const Py_ssize_t rows = shape[0], cols = shape[ndim - 1];
    const Py_ssize_t middle0 = ndim >= 3 ? shape[1] : 1;
    const Py_ssize_t middle1 = ndim == 4 ? shape[2] : 1;
    const Py_ssize_t source_stride = rows * middle0 * middle1 * 8;
    const Py_ssize_t target_stride = cols * middle0 * middle1 * 8;
    for (Py_ssize_t a = 0; a < middle0; ++a) {
        for (Py_ssize_t b = 0; b < middle1; ++b) {
            const char *src = source + (a + b * middle0) * rows * 8;
            char *dst = target + (a * middle1 + b) * cols * 8;
            Py_ssize_t row = 0;
            for (; row < rows - 1; row += 2) {
                Py_ssize_t col = 0;
                for (; col < cols - 1; col += 2) {
                    nvarray_transpose_two_by_two_words(
                        src + col * source_stride + row * 8,
                        dst + row * target_stride + col * 8,
                        source_stride, target_stride);
                }
                if (col < cols) {
                    memcpy(dst + row * target_stride + col * 8,
                           src + col * source_stride + row * 8, 8);
                    memcpy(dst + (row + 1) * target_stride + col * 8,
                           src + col * source_stride + (row + 1) * 8, 8);
                }
            }
            if (row < rows) {
                for (Py_ssize_t col = 0; col < cols; ++col)
                    memcpy(dst + row * target_stride + col * 8,
                           src + col * source_stride + row * 8, 8);
            }
        }
    }
}

#if NVARRAY_X64_SSE2

static inline void nvarray_fortran_store_three_pairs_sse2(
    const uint64_t *input, uint64_t *target, Py_ssize_t rows) noexcept {
    const auto a = _mm_loadu_si128(reinterpret_cast<const __m128i *>(input));
    const auto b = _mm_loadu_si128(reinterpret_cast<const __m128i *>(input + 2));
    const auto c = _mm_loadu_si128(reinterpret_cast<const __m128i *>(input + 4));
    const auto columns = nvarray_unpack_three_columns_sse2(
        _mm_castsi128_pd(a), _mm_castsi128_pd(b), _mm_castsi128_pd(c));
    _mm_storeu_si128(reinterpret_cast<__m128i *>(target),
        _mm_castpd_si128(columns.values[0]));
    _mm_storeu_si128(reinterpret_cast<__m128i *>(target + rows),
        _mm_castpd_si128(columns.values[1]));
    _mm_storeu_si128(reinterpret_cast<__m128i *>(target + 2 * rows),
        _mm_castpd_si128(columns.values[2]));
}
#endif

#if NVARRAY_ARM_NEON || NVARRAY_MSVC_ARM64
template<bool LeftReverse, bool RightReverse>
static void nvarray_stack_last_three(const uint64_t *left, const uint64_t *right,
                                     uint64_t *target, Py_ssize_t rows) {
    constexpr int left_step = LeftReverse ? -3 : 3;
    constexpr int right_step = RightReverse ? -3 : 3;
    if (!LeftReverse && !RightReverse) {
        Py_ssize_t i = 0;
        for (; i + 1 < 3 * rows; i += 2) {
            const uint64x2x2_t pair = {{vld1q_u64(left + i), vld1q_u64(right + i)}};
            vst2q_u64(target + 2 * i, pair);
        }
        if (i < 3 * rows) {
            memcpy(target + 2 * i, left + i, 8);
            memcpy(target + 2 * i + 1, right + i, 8);
        }
        return;
    }

    Py_ssize_t row = 0;
    for (; row + 1 < rows; row += 2) {
        const uint64_t *ap = left + row * left_step + (LeftReverse ? -3 : 0);
        const uint64_t *bp = right + row * right_step + (RightReverse ? -3 : 0);
        const auto a0 = vld1q_u64(ap), a1 = vld1q_u64(ap + 2), a2 = vld1q_u64(ap + 4);
        const auto b0 = vld1q_u64(bp), b1 = vld1q_u64(bp + 2), b2 = vld1q_u64(bp + 4);
        // Rotate the three-lane rows within each reversed six-lane pair.
        const uint64x2x2_t first = {{LeftReverse ? vextq_u64(a1, a2, 1) : a0,
                                     RightReverse ? vextq_u64(b1, b2, 1) : b0}};
        const uint64x2x2_t middle = {{LeftReverse ? vextq_u64(a2, a0, 1) : a1,
                                      RightReverse ? vextq_u64(b2, b0, 1) : b1}};
        const uint64x2x2_t last = {{LeftReverse ? vextq_u64(a0, a1, 1) : a2,
                                    RightReverse ? vextq_u64(b0, b1, 1) : b2}};
        vst2q_u64(target + 6 * row, first);
        vst2q_u64(target + 6 * row + 4, middle);
        vst2q_u64(target + 6 * row + 8, last);
    }
    if (row < rows) {
        for (int col = 0; col < 3; ++col) {
            memcpy(target + 6 * row + 2 * col, left + left_step * row + col, 8);
            memcpy(target + 6 * row + 2 * col + 1, right + right_step * row + col, 8);
        }
    }
}
#endif

void nvarray_stack_last_three_native(const uint64_t *left, const uint64_t *right,
                                            uint64_t *target, Py_ssize_t rows,
                                            Py_ssize_t left_step, Py_ssize_t right_step) {
#if NVARRAY_ARM_NEON || NVARRAY_MSVC_ARM64
    if (left_step == 3 && right_step == 3)
        nvarray_stack_last_three<false, false>(left, right, target, rows);
    else if (left_step == -3 && right_step == 3)
        nvarray_stack_last_three<true, false>(left, right, target, rows);
    else if (left_step == 3)
        nvarray_stack_last_three<false, true>(left, right, target, rows);
    else
        nvarray_stack_last_three<true, true>(left, right, target, rows);
#else
    for (Py_ssize_t row = 0; row < rows; ++row) {
        const uint64_t *a = left + left_step * row;
        const uint64_t *b = right + right_step * row;
        uint64_t *destination = target + 6 * row;
        for (int column = 0; column < 3; ++column) {
            memcpy(destination + 2 * column, a + column, sizeof(uint64_t));
            memcpy(destination + 2 * column + 1, b + column, sizeof(uint64_t));
        }
    }
#endif
}

void nvarray_fortran_three_columns(const uint64_t *source, uint64_t *target,
                                             Py_ssize_t rows) noexcept {
    Py_ssize_t i = 0;
#if NVARRAY_ARM_NEON || NVARRAY_MSVC_ARM64
    for (; i <= rows - 2; i += 2) {
        const uint64x2x3_t values = vld3q_u64(source + i * 3);
        vst1q_u64(target + i, values.val[0]);
        vst1q_u64(target + rows + i, values.val[1]);
        vst1q_u64(target + rows * 2 + i, values.val[2]);
    }
#elif NVARRAY_X64_SSE2
    if (rows >= 64) {
        for (; rows - i >= 8; i += 8) {
            const uint64_t *input = source + 3 * i;
            uint64_t *output = target + i;
            nvarray_fortran_store_three_pairs_sse2(input, output, rows);
            nvarray_fortran_store_three_pairs_sse2(input + 6, output + 2, rows);
            nvarray_fortran_store_three_pairs_sse2(input + 12, output + 4, rows);
            nvarray_fortran_store_three_pairs_sse2(input + 18, output + 6, rows);
        }
        for (; rows - i >= 2; i += 2)
            nvarray_fortran_store_three_pairs_sse2(source + 3 * i, target + i, rows);
    }
#endif
    for (; i < rows; ++i) {
        memcpy(target + i, source + i * 3, 8);
        memcpy(target + rows + i, source + i * 3 + 1, 8);
        memcpy(target + rows * 2 + i, source + i * 3 + 2, 8);
    }
}

// Each input column advances by one element. A group writes adjacent
// elements of each destination row, even for a nested column-major view.
template<int Bytes, int N, bool Normalize>
static void nvarray_interleave_group(const char *const *columns, char *__restrict target,
                                     Py_ssize_t rows, Py_ssize_t pitch) noexcept {
    for (Py_ssize_t i = 0; i < rows; ++i) {
        for (int j = 0; j < N; ++j) {
            if constexpr (Normalize)
                target[i * pitch + j] = columns[j][i] != 0;
            else
                std::memcpy(target + (i * pitch + j) * Bytes, columns[j] + i * Bytes, Bytes);
        }
    }
}

template<int Bytes>
static void nvarray_interleave_columns(const char *const *columns, char *target,
        Py_ssize_t rows, Py_ssize_t pitch, Py_ssize_t count) noexcept {
    // Clang does better with shorter groups for word-sized columns.
#if defined(__clang__)
    constexpr bool group_nine = Bytes == 1;
#else
    constexpr bool group_nine = true;
#endif
    if (group_nine && count == 9) {
        nvarray_interleave_group<Bytes, 9, false>(columns, target, rows, pitch);
        return;
    }
    while (count > 4) {
        nvarray_interleave_group<Bytes, 4, false>(columns, target, rows, pitch);
        target += 4 * Bytes;
        columns += 4;
        count -= 4;
    }
    switch (count) {
        case 1: nvarray_interleave_group<Bytes, 1, false>(columns, target, rows, pitch); break;
        case 2: nvarray_interleave_group<Bytes, 2, false>(columns, target, rows, pitch); break;
        case 3: nvarray_interleave_group<Bytes, 3, false>(columns, target, rows, pitch); break;
        case 4: nvarray_interleave_group<Bytes, 4, false>(columns, target, rows, pitch); break;
    }
}

#if NVARRAY_ARM_NEON || NVARRAY_MSVC_ARM64 || NVARRAY_X64_SSE2
// For long, narrow Boolean planes each vector starts as a column.
// Zip columns at distances 8, 4, 2, 1 to turn them into complete rows.
#if NVARRAY_ARM_NEON || NVARRAY_MSVC_ARM64
using nvarray_byte_column = uint8x16_t;
static inline nvarray_byte_column nvarray_load_truth_column(const char *p) noexcept {
    return vminq_u8(vld1q_u8(reinterpret_cast<const uint8_t *>(p)), vdupq_n_u8(1));
}
static inline void nvarray_zip_bytes(nvarray_byte_column &a, nvarray_byte_column &b) noexcept {
    const auto lo = vzip1q_u8(a, b);
    b = vzip2q_u8(a, b);
    a = lo;
}
#else
using nvarray_byte_column = __m128i;
static inline nvarray_byte_column nvarray_load_truth_column(const char *p) noexcept {
    return _mm_min_epu8(_mm_loadu_si128(reinterpret_cast<const __m128i *>(p)), _mm_set1_epi8(1));
}
static inline void nvarray_zip_bytes(nvarray_byte_column &a, nvarray_byte_column &b) noexcept {
    const auto lo = _mm_unpacklo_epi8(a, b);
    b = _mm_unpackhi_epi8(a, b);
    a = lo;
}
#endif

template<int Distance>
static inline void nvarray_transpose_bytes(nvarray_byte_column *v) noexcept {
    for (int g = 0; g < 16; g += Distance * 2) {
        for (int j = 0; j < Distance; ++j) {
            nvarray_zip_bytes(v[g + j], v[g + j + Distance]);
        }
    }
    if constexpr (Distance > 1) nvarray_transpose_bytes<Distance / 2>(v);
}

static void nvarray_stack_boolean_tile(const char *const *plan, char *out,
        Py_ssize_t rows, Py_ssize_t pitch) noexcept {
    for (Py_ssize_t offset = 0; offset < pitch; offset += 16) {
        const Py_ssize_t start = pitch <= 16 ? 0 : std::min(offset, pitch - 16);
        const char *p[16];
        for (int j = 0; j < 16; ++j) p[j] = plan[start + (j < pitch ? j : 0)];
        for (Py_ssize_t row = 0; row < rows; row += 16) {
            // The final band may overlap the previous one. Both compute
            // the same bytes from disjoint inputs.
            const Py_ssize_t i = std::min(row, rows - 16);
            nvarray_byte_column v[16];
            for (int j = 0; j < 16; ++j) v[j] = nvarray_load_truth_column(p[j] + i);
            nvarray_transpose_bytes<8>(v);
            char *dst = out + i * pitch + start;
            for (int j = 0; j < 15; ++j) std::memcpy(dst + j * pitch, v + j, 16);
            // For a narrow matrix, the next row replaces padding from
            // the preceding store. Never write past the last real row.
            std::memcpy(dst + 15 * pitch, v + 15, std::min<Py_ssize_t>(16, pitch));
        }
    }
}
#endif

#if NVARRAY_ARM_NEON || NVARRAY_MSVC_ARM64
using nvarray_word_pair = uint64x2_t;
#elif NVARRAY_X64_SSE2
using nvarray_word_pair = __m128i;
#endif

#if NVARRAY_ARM_NEON || NVARRAY_MSVC_ARM64 || NVARRAY_X64_SSE2
// Two input columns become adjacent elements in two successive rows.
template<int N>
static void nvarray_stack_word_pairs(const char *const *columns, char *__restrict out,
                                       Py_ssize_t rows) noexcept {
    static_assert(N % 2 == 0);
    for (Py_ssize_t row = 0; row < rows; row += 2) {
        const auto i = std::min(row, rows - 2);
        for (int c = 0; c < N; c += 2) {
            nvarray_word_pair a, b;
            std::memcpy(&a, columns[c] + i * 8, 16);
            std::memcpy(&b, columns[c + 1] + i * 8, 16);
#if NVARRAY_ARM_NEON || NVARRAY_MSVC_ARM64
            const auto lo = vzip1q_u64(a, b);
            const auto hi = vzip2q_u64(a, b);
#else
            const auto lo = _mm_unpacklo_epi64(a, b);
            const auto hi = _mm_unpackhi_epi64(a, b);
#endif
            std::memcpy(out + (i * N + c) * 8, &lo, 16);
            std::memcpy(out + ((i + 1) * N + c) * 8, &hi, 16);
        }
    }
}
#endif

template<int N>
static void nvarray_copy_dense_columns(const char *const *sources, char *out,
        Py_ssize_t rows, int bytes) noexcept {
    if (bytes == 1) {
#if NVARRAY_ARM_NEON || NVARRAY_MSVC_ARM64
        if constexpr (N == 3) {
            for (Py_ssize_t row = 0; row < rows; row += 16) {
                const auto i = std::min(row, rows - 16);
                const uint8x16x3_t v = {{nvarray_load_truth_column(sources[0] + i),
                                         nvarray_load_truth_column(sources[1] + i),
                                         nvarray_load_truth_column(sources[2] + i)}};
                vst3q_u8(reinterpret_cast<uint8_t *>(out) + i * 3, v);
            }
            return;
        }
#endif
        nvarray_interleave_group<1, N, true>(sources, out, rows, N);
    } else {
#if NVARRAY_ARM_NEON || NVARRAY_MSVC_ARM64 || NVARRAY_X64_SSE2
        if constexpr (N >= 6 && N % 2 == 0) {
            nvarray_stack_word_pairs<N>(sources, out, rows);
            return;
        }
#endif
        // Keep the three source pointers explicit so compilers can emit interleaved stores.
        if constexpr (N == 3) {
            nvarray_stack_vector_words_loop<3, 1>(sources[0], sources[1], sources[2], out, rows);
            return;
        }
        nvarray_interleave_group<8, N, false>(sources, out, rows, N);
    }
}

static bool nvarray_copy_planned_columns(const char *const *sources, char *out,
        Py_ssize_t rows, Py_ssize_t pitch, int bytes) noexcept {
#if NVARRAY_ARM_NEON || NVARRAY_MSVC_ARM64 || NVARRAY_X64_SSE2
    if (bytes == 1 && pitch >= 12) {
        nvarray_stack_boolean_tile(sources, out, rows, pitch);
        return true;
    }
#endif
    switch (pitch) {
        case 2: nvarray_copy_dense_columns<2>(sources, out, rows, bytes); return true;
        case 3: nvarray_copy_dense_columns<3>(sources, out, rows, bytes); return true;
        case 4: nvarray_copy_dense_columns<4>(sources, out, rows, bytes); return true;
        case 5: nvarray_copy_dense_columns<5>(sources, out, rows, bytes); return true;
        case 6: nvarray_copy_dense_columns<6>(sources, out, rows, bytes); return true;
        case 8: nvarray_copy_dense_columns<8>(sources, out, rows, bytes); return true;
        case 9: nvarray_copy_dense_columns<9>(sources, out, rows, bytes); return true;
        case 10: nvarray_copy_dense_columns<10>(sources, out, rows, bytes); return true;
        case 12: nvarray_copy_dense_columns<12>(sources, out, rows, bytes); return true;
        case 15: nvarray_copy_dense_columns<15>(sources, out, rows, bytes); return true;
        case 16: nvarray_copy_dense_columns<16>(sources, out, rows, bytes); return true;
        case 18: nvarray_copy_dense_columns<18>(sources, out, rows, bytes); return true;
        case 24: nvarray_copy_dense_columns<24>(sources, out, rows, bytes); return true;
        case 30: nvarray_copy_dense_columns<30>(sources, out, rows, bytes); return true;
        case 32: nvarray_copy_dense_columns<32>(sources, out, rows, bytes); return true;
        default: return false;
    }
}

// Map each adjacent destination column back to its input plane.
// Two-dimensional inputs have a synthetic middle dimension of one.
// Unsupported row widths use the existing general stack implementation.
bool nvarray_stack_columns(const char *first, const char *second, char *target,
        Py_ssize_t rows, Py_ssize_t middle, Py_ssize_t cols, int axis, int bytes) noexcept {
    const Py_ssize_t pitch = middle * cols * (axis == 0 ? 1 : 2);
    if (pitch > 32) return false;
#if NVARRAY_ARM_NEON || NVARRAY_MSVC_ARM64
    // A complete numeric plane already has a fast ARM64 copy.
    if (axis == 0 && bytes == 8 && pitch >= 8) return false;
#endif
    const char *inputs[2] = {first, second};
    const char *plan[32];
    for (int item = 0; item < 2; ++item) {
        for (Py_ssize_t m = 0; m < middle; ++m) {
            for (Py_ssize_t c = 0; c < cols; ++c) {
                const Py_ssize_t j = axis == 0 ? m * cols + c :
                                     axis == 1 ? (item * middle + m) * cols + c :
                                     axis == 2 ? (m * 2 + item) * cols + c :
                                     (m * cols + c) * 2 + item;
                plan[j] = inputs[item] + (c * middle + m) * rows * bytes;
            }
        }
        if (axis == 0) {
            if (!nvarray_copy_planned_columns(plan, target + item * rows * pitch * bytes,
                                               rows, pitch, bytes)) return false;
        }
    }
    return axis == 0 || nvarray_copy_planned_columns(plan, target, rows, pitch, bytes);
}

void nvarray_select_columns(const char *source, const char *scalar, const unsigned char *mask,
        char *target, Py_ssize_t rows, Py_ssize_t middle, Py_ssize_t cols,
        Py_ssize_t mask_step, bool select_array, int bytes) noexcept {
    constexpr Py_ssize_t tile = 128;
    char repeated[tile * 8];
    if (bytes == 1)
        std::memset(repeated, *scalar, tile);
    else
        for (Py_ssize_t i = 0; i < tile; ++i) std::memcpy(repeated + i * 8, scalar, 8);
    for (Py_ssize_t row = 0; row < rows; row += tile) {
        const auto length = std::min(rows - row, tile);
        for (Py_ssize_t m = 0; m < middle; ++m) {
            for (Py_ssize_t start = 0; start < cols; start += 16) {
                const char *sources[16];
                const auto n = std::min<Py_ssize_t>(cols - start, 16);
                for (Py_ssize_t j = 0; j < n; ++j) {
                    const auto col = start + j;
                    sources[j] = (mask[col * mask_step] != 0) == select_array
                        ? source + ((col * middle + m) * rows + row) * bytes : repeated;
                }
                char *out = target + ((row * middle + m) * cols + start) * bytes;
                if (bytes == 1)
                    nvarray_interleave_columns<1>(sources, out, length, middle * cols, n);
                else
                    nvarray_interleave_columns<8>(sources, out, length, middle * cols, n);
            }
        }
    }
}
