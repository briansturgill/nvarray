from libc.stdint cimport uint8_t


cdef extern from *:
    """
    #include <cstddef>
    #include <cstdlib>
    #include <cstdint>
    #include <cstring>
    #include <new>

    // Match Python's ties-to-even integer conversion under any rounding mode.
    static inline double nvarray_uint64_to_double(uint64_t magnitude) noexcept {
        if (magnitude <= (UINT64_C(1) << 53)) return static_cast<double>(magnitude);
        unsigned int shift = 0;
        for (uint64_t high = magnitude >> 53; high; high >>= 1) ++shift;
        uint64_t rounded = magnitude >> shift;
        const uint64_t halfway = UINT64_C(1) << (shift - 1);
        const uint64_t remainder = magnitude & ((halfway << 1) - 1);
        rounded += remainder > halfway || (remainder == halfway && (rounded & 1));
        return static_cast<double>(rounded) * static_cast<double>(UINT64_C(1) << shift);
    }

    static inline double nvarray_int64_to_double(int64_t value) noexcept {
        if (value >= 0) return nvarray_uint64_to_double(static_cast<uint64_t>(value));
        return -nvarray_uint64_to_double(UINT64_C(0) - static_cast<uint64_t>(value));
    }

    static inline void nvarray_assign_int64_to_double(
            const int64_t *source, double *target, Py_ssize_t size) noexcept {
        constexpr uint64_t exact_limit = UINT64_C(1) << 53;
        unsigned int wide = 0;
        for (Py_ssize_t i = 0; i < size; ++i)
            wide |= static_cast<uint64_t>(source[i]) + exact_limit > 2 * exact_limit;
        if (wide) {
            for (Py_ssize_t i = 0; i < size; ++i)
                target[i] = nvarray_int64_to_double(source[i]);
        } else {
            for (Py_ssize_t i = 0; i < size; ++i)
                target[i] = static_cast<double>(source[i]);
        }
    }

    #if NVARRAY_X64_SSE2 && (defined(_MSC_VER) || defined(__GNUC__) || defined(__clang__))
    #if defined(_MSC_VER)
    __declspec(noinline)
    #else
    __attribute__((target("avx2"), noinline))
    #endif
    static void nvarray_assign_eight_rows_avx2(const int64_t *source, double *target, Py_ssize_t rows,
                                              Py_ssize_t source_step, Py_ssize_t target_step) noexcept {
        for (Py_ssize_t row = 0; row < rows; ++row) {
            const int64_t *src = source + row * source_step;
            double *dst = target + row * target_step;
            const auto a = _mm256_loadu_si256(reinterpret_cast<const __m256i *>(src));
            const auto b = _mm256_loadu_si256(reinterpret_cast<const __m256i *>(src + 4));
            const auto aw = _mm256_permutevar8x32_epi32(a, _mm256_setr_epi32(0, 2, 4, 6, 0, 0, 0, 0));
            const auto bw = _mm256_permutevar8x32_epi32(b, _mm256_setr_epi32(0, 2, 4, 6, 0, 0, 0, 0));
            const auto ai = _mm256_castsi256_si128(aw), bi = _mm256_castsi256_si128(bw);
            if (_mm256_movemask_pd(_mm256_castsi256_pd(_mm256_and_si256(
                    _mm256_cmpeq_epi64(a, _mm256_cvtepi32_epi64(ai)),
                    _mm256_cmpeq_epi64(b, _mm256_cvtepi32_epi64(bi))))) == 15) {
                _mm256_storeu_pd(dst, _mm256_cvtepi32_pd(ai));
                _mm256_storeu_pd(dst + 4, _mm256_cvtepi32_pd(bi));
            } else {
                nvarray_assign_int64_to_double(src, dst, 8);
            }
        }
    }
    #endif

    struct nvarray_assignment_cast {
        bool direct = false;
    #if NVARRAY_ARM_NEON
        uint64_t status = 0;
    #endif

        void begin() noexcept {
    #if NVARRAY_ARM_NEON
            uint64_t control;
            __asm__ volatile ("mrs %0, fpcr" : "=r"(control));
            // Hardware conversion can add inexact. Use it only in nearest
            // rounding with that trap masked, and restore the incoming flags.
            if (control & ((UINT64_C(3) << 22) | (UINT64_C(1) << 12))) return;
            __asm__ volatile ("mrs %0, fpsr" : "=r"(status) :: "memory");
            direct = true;
    #endif
        }

        void assign(const int64_t *source, double *target, Py_ssize_t size) const noexcept {
    #if NVARRAY_ARM_NEON
            if (direct) {
                if (size >= 64) nvarray_int64_to_double_hardware(source, target, size);
                else for (Py_ssize_t i = 0; i < size; ++i)
                    target[i] = static_cast<double>(source[i]);
                return;
            }
    #endif
            nvarray_assign_int64_to_double(source, target, size);
        }

        void assign_rows(const int64_t *source, double *target, Py_ssize_t rows,
                         Py_ssize_t width, Py_ssize_t source_step, Py_ssize_t target_step) const noexcept {
        #if NVARRAY_X64_SSE2 && (defined(_MSC_VER) || defined(__GNUC__) || defined(__clang__))
            if (width == 8 && nvarray_avx2_supported()) {
                nvarray_assign_eight_rows_avx2(source, target, rows, source_step, target_step);
                return;
            }
        #endif
        #if NVARRAY_ARM_NEON
            if (direct && width == 8) {
                for (Py_ssize_t row = 0; row < rows; ++row)
                    for (int column = 0; column < 8; ++column)
                        target[row * target_step + column] =
                            static_cast<double>(source[row * source_step + column]);
                return;
            }
        #endif
            for (Py_ssize_t row = 0; row < rows; ++row)
                assign(source + row * source_step, target + row * target_step, width);
        }

        ~nvarray_assignment_cast() {
    #if NVARRAY_ARM_NEON
            if (direct) __asm__ volatile ("msr fpsr, %0" :: "r"(status) : "memory");
    #endif
        }
    };

    struct nvarray_storage_data {
        void *data;
        Py_ssize_t refs;
        uint32_t reusable_bytes;
        uint8_t kind;
        bool use_pymem;
        bool has_buffer;
        bool readonly;
        bool pinned_export;
    };

    constexpr size_t nvarray_storage_alignment = alignof(std::max_align_t);
    constexpr size_t nvarray_storage_header =
        (sizeof(nvarray_storage_data) + nvarray_storage_alignment - 1) /
        nvarray_storage_alignment * nvarray_storage_alignment;

    struct nvarray_buffer_spare {
        void *data = nullptr;
        size_t bytes = 0;
        ~nvarray_buffer_spare() { std::free(data); }
    };

    static thread_local nvarray_buffer_spare nvarray_spare_buffer;

    // Temporary arrays of several different sizes can be live together.
    // Keep their released backing blocks resident in a bounded per-thread
    // pool so subsequent allocations need not fault in the same pages again.
    struct nvarray_large_buffer_cache {
        static constexpr size_t capacity = 32;
        static constexpr size_t byte_limit = 16 * 1024 * 1024;
        static constexpr size_t block_limit = byte_limit;
        struct Entry { void *data; size_t bytes; };
        Entry entries[capacity];
        size_t count = 0;
        size_t bytes = 0;

        ~nvarray_large_buffer_cache() {
            for (size_t i = 0; i < count; ++i) std::free(entries[i].data);
        }

        void *take(size_t size) noexcept {
            for (size_t i = count; i > 0; --i) {
                if (entries[i - 1].bytes != size) continue;
                void *data = entries[i - 1].data;
                for (size_t j = i; j < count; ++j) entries[j - 1] = entries[j];
                --count;
                bytes -= size;
                return data;
            }
            return nullptr;
        }

        void retain(void *data, size_t size) noexcept {
            while (count == capacity || bytes + size > byte_limit) {
                std::free(entries[0].data);
                bytes -= entries[0].bytes;
                for (size_t i = 1; i < count; ++i) entries[i - 1] = entries[i];
                --count;
            }
            entries[count++] = {data, size};
            bytes += size;
        }
    };

    static thread_local nvarray_large_buffer_cache nvarray_large_buffers;

    static inline nvarray_storage_data *nvarray_new_small_storage(
            size_t bytes, int kind, bool zero_fill) {
        void *block = PyMem_Malloc(nvarray_storage_header + bytes);
        if (block == nullptr) return nullptr;
        char *data = static_cast<char *>(block) + nvarray_storage_header;
        if (zero_fill) {
            if (bytes == 24) std::memset(data, 0, 24);
            else std::memset(data, 0, bytes);
        }
        return new (block) nvarray_storage_data{
            data, 1, 0, static_cast<uint8_t>(kind), true, false, false, false
        };
    }

    static nvarray_storage_data *nvarray_new_large_storage(
            size_t bytes, int kind, bool zero_fill) {
        constexpr size_t cache_line = 64;
        const size_t alignment = bytes >= 1024 ? cache_line : nvarray_storage_alignment;
        const size_t padding = alignment > nvarray_storage_alignment ? alignment - 1 : 0;
        const size_t total = nvarray_storage_header + padding + bytes;
        const bool reusable = total <= nvarray_large_buffer_cache::block_limit;
        void *block = nullptr;
        if (reusable) {
            if (bytes <= 16384) {
                auto &spare = nvarray_spare_buffer;
                if (spare.bytes == total) {
                    block = spare.data;
                    spare.data = nullptr;
                }
            } else {
                block = nvarray_large_buffers.take(total);
            }
        }
        const bool clear_data = zero_fill && block != nullptr;
        if (block == nullptr) {
            block = zero_fill ? std::calloc(1, total) : std::malloc(total);
            if (block == nullptr) return nullptr;
        }
        char *data = static_cast<char *>(block) + nvarray_storage_header;
        if (padding) {
            const uintptr_t addr = reinterpret_cast<uintptr_t>(data);
            data = reinterpret_cast<char *>((addr + padding) & ~uintptr_t(padding));
        }
        if (clear_data) std::memset(data, 0, bytes);
        return new (block) nvarray_storage_data{
            data, 1, static_cast<uint32_t>(reusable ? total : 0),
            static_cast<uint8_t>(kind), false, false, false, false
        };
    }

    static inline void nvarray_copy_packed_bytes(const void *source, void *target,
                                                  Py_ssize_t bytes) noexcept {
        // Tiny copies have fixed native widths; allow the compiler to emit
        // the matching loads/stores instead of calling dynamic memcpy.
        switch (bytes) {
            case 1: memcpy(target, source, 1); return;
            case 2: memcpy(target, source, 2); return;
            case 3: memcpy(target, source, 3); return;
            case 4: memcpy(target, source, 4); return;
            case 8: memcpy(target, source, 8); return;
            case 16: memcpy(target, source, 16); return;
            case 24: memcpy(target, source, 24); return;
            case 32: memcpy(target, source, 32); return;
        }
    #if NVARRAY_ARM_NEON
        if (bytes >= 4096 && bytes <= 32768 &&
            !((reinterpret_cast<uintptr_t>(source) | reinterpret_cast<uintptr_t>(target)) & 63)) {
            const auto *src = static_cast<const uint8_t *>(source);
            auto *dst = static_cast<uint8_t *>(target);
            Py_ssize_t i = 0;
            for (; i + 64 <= bytes; i += 64) {
                const auto a = vld1q_u8(src + i), b = vld1q_u8(src + i + 16);
                const auto c = vld1q_u8(src + i + 32), d = vld1q_u8(src + i + 48);
                vst1q_u8(dst + i, a); vst1q_u8(dst + i + 16, b);
                vst1q_u8(dst + i + 32, c); vst1q_u8(dst + i + 48, d);
            }
            if (i < bytes) memcpy(dst + i, src + i, bytes - i);
            return;
        }
    #endif
        memcpy(target, source, bytes);
    }

    static inline nvarray_storage_data *nvarray_new_column_major_storage(size_t bytes, int kind) {
        if (bytes < 64) return nvarray_new_small_storage(bytes, kind, false);
        return nvarray_new_large_storage(bytes, kind, false);
    }

    struct nvarray_immutable_bytes_storage {
        nvarray_storage_data backing;
        PyObject *owner;
    };

    static nvarray_storage_data *nvarray_new_immutable_bytes_storage(
            PyObject *owner, char *data, int kind) noexcept {
        void *block = PyMem_Malloc(sizeof(nvarray_immutable_bytes_storage));
        if (block == nullptr) return nullptr;
        Py_INCREF(owner);
        return &(new (block) nvarray_immutable_bytes_storage{
            {data, 1, 0, static_cast<uint8_t>(kind), true, true, true, false}, owner
        })->backing;
    }

    struct nvarray_bytearray_storage {
        nvarray_storage_data backing;
        Py_buffer buffer;
    };

    template<bool Ranged>
    static nvarray_storage_data *nvarray_new_bytearray_storage_impl(
            PyObject *owner, Py_ssize_t *items, Py_ssize_t start, int kind) noexcept {
        void *block = PyMem_Malloc(sizeof(nvarray_bytearray_storage));
        if (block == nullptr) {
            PyErr_NoMemory();
            return nullptr;
        }
        auto *storage = new (block) nvarray_bytearray_storage;
        if (PyByteArray_Type.tp_as_buffer->bf_getbuffer(owner, &storage->buffer, PyBUF_SIMPLE) < 0) {
            PyMem_Free(block);
            return nullptr;
        }
        auto *data = static_cast<char *>(storage->buffer.buf);
        const Py_ssize_t bytes = storage->buffer.len;
        const char *error = nullptr;
        if (Ranged && (start < 0 || start > bytes)) {
            error = "offset must be non-negative and no greater than buffer length";
        } else {
            const Py_ssize_t available = Ranged ? bytes - start : bytes;
            if (!Ranged || *items < 0) {
                if (available & 7)
                    error = "buffer size must be a multiple of element size";
                *items = available >> 3;
            } else if (*items > available >> 3) {
                error = "buffer is smaller than requested size";
            }
            if (Ranged && data != nullptr) data += start;
            if (!error && *items && (reinterpret_cast<uintptr_t>(data) & 7))
                error = "buffer data must be aligned for the requested dtype";
        }
        if (error) {
            PyBuffer_Release(&storage->buffer);
            PyMem_Free(block);
            PyErr_SetString(PyExc_ValueError, error);
            return nullptr;
        }
        storage->backing = {data, 1, 0, static_cast<uint8_t>(kind), true, true, false, true};
        return &storage->backing;
    }

    static nvarray_storage_data *nvarray_new_bytearray_storage(
            PyObject *owner, Py_ssize_t *items, int kind) noexcept {
        return nvarray_new_bytearray_storage_impl<false>(owner, items, 0, kind);
    }

    static nvarray_storage_data *nvarray_new_bytearray_range_storage(
            PyObject *owner, Py_ssize_t *items, Py_ssize_t start, int kind) noexcept {
        return nvarray_new_bytearray_storage_impl<true>(owner, items, start, kind);
    }

    static void nvarray_retain_storage_ref(nvarray_storage_data *storage) {
        ++storage->refs;
    }

    static void nvarray_release_storage_ref(nvarray_storage_data *storage) {
        if (--storage->refs) return;
        if (storage->use_pymem) {
            if (storage->has_buffer) {
                if (storage->pinned_export)
                    PyBuffer_Release(&reinterpret_cast<nvarray_bytearray_storage *>(storage)->buffer);
                else
                    Py_DECREF(reinterpret_cast<nvarray_immutable_bytes_storage *>(storage)->owner);
            }
            PyMem_Free(storage);
        } else if (storage->reusable_bytes) {
            const size_t bytes = storage->reusable_bytes;
            // The alignment padding is fixed for storage above 16 KiB.
            if (bytes <= 16384 + nvarray_storage_header + 63) {
                auto &spare = nvarray_spare_buffer;
                if (spare.data != nullptr) std::free(spare.data);
                spare.data = storage;
                spare.bytes = bytes;
            } else {
                nvarray_large_buffers.retain(storage, bytes);
            }
        } else {
            std::free(storage);
        }
    }

    struct nvarray_storage_pin {
        nvarray_storage_data *backing = nullptr;

        void acquire(nvarray_storage_data *storage) {
            backing = storage;
            nvarray_retain_storage_ref(storage);
        }

        void release() {
            if (backing == nullptr) return;
            nvarray_release_storage_ref(backing);
            backing = nullptr;
        }

        ~nvarray_storage_pin() { release(); }
    };
    """
    double nvarray_int64_to_double(int64_t value) noexcept
    void nvarray_assign_int64_to_double(
        const int64_t *source,
        double *target,
        Py_ssize_t size,
    ) noexcept
    cppclass nvarray_assignment_cast:
        void begin() noexcept
        void assign(const int64_t *source, double *target, Py_ssize_t size) noexcept
        void assign_rows(
            const int64_t *source,
            double *target,
            Py_ssize_t rows,
            Py_ssize_t width,
            Py_ssize_t source_step,
            Py_ssize_t target_step,
        ) noexcept

    ctypedef struct _StorageData "nvarray_storage_data":
        void *data
        uint8_t kind
        bint has_buffer
        bint readonly

    cppclass _StoragePin "nvarray_storage_pin":
        _StorageData *backing
        void acquire(_StorageData *storage) noexcept
        void release() noexcept
    void nvarray_copy_packed_bytes(const void *, void *, Py_ssize_t) noexcept
    _StorageData *nvarray_new_small_storage(
        size_t bytes, int kind, bint zero_fill
    ) noexcept
    _StorageData *nvarray_new_large_storage(
        size_t bytes, int kind, bint zero_fill
    ) noexcept
    _StorageData *nvarray_new_column_major_storage(size_t bytes, int kind) noexcept
    _StorageData *nvarray_new_immutable_bytes_storage(
        object owner, char *data, int kind
    ) noexcept
    _StorageData *nvarray_new_bytearray_storage(
        object owner, Py_ssize_t *items, int kind
    ) except NULL
    _StorageData *nvarray_new_bytearray_range_storage(
        object owner, Py_ssize_t *items, Py_ssize_t start, int kind
    ) except NULL
    void nvarray_retain_storage_ref(_StorageData *storage) noexcept
    void nvarray_release_storage_ref(_StorageData *storage) noexcept


cdef struct _ExportedBuffer:
    PyObject *storage
    _StorageData *backing
    Py_ssize_t shape[4]
    Py_ssize_t strides[4]


@cython.freelist(8)
@cython.final
cdef class _Storage:
    cdef _StorageData backing
    cdef Py_buffer buffer

    def __dealloc__(self):
        if self.backing.has_buffer:
            PyBuffer_Release(&self.buffer)


cdef inline _StorageData *_new_owned_backing(
    Py_ssize_t length,
    int kind,
    bint zero_fill,
) except NULL:
    cdef Py_ssize_t width = _itemsize(kind)
    cdef Py_ssize_t count = length if length else 1
    cdef _StorageData *backing
    if length > PY_SSIZE_T_MAX // width:
        raise OverflowError("array is too large")
    if count * width < 64:
        backing = nvarray_new_small_storage(count * width, kind, zero_fill)
    else:
        backing = nvarray_new_large_storage(count * width, kind, zero_fill)
    if backing == NULL:
        raise MemoryError()
    return backing


@cython.freelist(8)
cdef class nvarray:
    """Create a zero-filled native array.

    A zero-filled array created with `nvarray(*dimensions, dtype=float)`.

    Dimensions may also be supplied as a tuple or list. The dtype is `float`,
    `int`, or `bool`. Basic indexing returns scalars or shared views, while
    advanced indexing copies. Assignment broadcasts and handles overlapping
    views.
    """
    cdef _StorageData *_storage
    # An external owner, None, or cached child metadata. Native unit-stride
    # rows need only their shape; other cached layouts also carry the owner.
    cdef object _owner_or_child_layout
    cdef _StoragePin _storage_pin
    cdef tuple _shape
    cdef tuple _strides
    cdef Py_ssize_t _offset
    cdef Py_ssize_t _dims[4]
    cdef Py_ssize_t _steps[4]
    cdef Py_ssize_t _ndim

    cdef inline int _allocate_owned_storage(
        self, Py_ssize_t length, int kind, bint zero_fill
    ) except -1:
        cdef _StorageData *backing = _new_owned_backing(length, kind, zero_fill)
        self._storage_pin.release()
        self._storage_pin.backing = backing
        self._storage = backing
        if self._owner_or_child_layout is not None:
            self._owner_or_child_layout = None
        return 0

    cdef inline void _use_external_storage(self, _Storage owner) noexcept:
        self._storage = &owner.backing
        self._owner_or_child_layout = owner

    cdef inline object _external_storage_owner(self):
        cdef object owner = self._owner_or_child_layout
        if type(owner) is tuple:
            return (<tuple>owner)[2]
        return owner

    cdef inline void _share_storage(self, nvarray source) noexcept:
        self._storage = source._storage
        if source._storage_pin.backing != NULL:
            self._storage_pin.acquire(self._storage)
        else:
            self._owner_or_child_layout = source._external_storage_owner()

    def __getbuffer__(self, Py_buffer *view, int flags):
        cdef _ExportedBuffer *export
        cdef Py_buffer layout
        cdef Py_ssize_t i, width, size
        cdef bint readonly, c_contiguous, f_contiguous
        cdef object owner
        if self._storage == NULL:
            raise BufferError("array has no storage")
        width = _itemsize(self._storage.kind)
        size = _array_size(self)
        if size > PY_SSIZE_T_MAX // width:
            raise BufferError("array is too large to export")
        readonly = self._storage.readonly
        if readonly and (flags & PyBUF_WRITABLE):
            raise BufferError("array buffer is read-only")
        export = <_ExportedBuffer*>PyMem_Malloc(sizeof(_ExportedBuffer))
        if export == NULL:
            raise MemoryError()
        for i in range(self._ndim):
            if (
                self._steps[i] > PY_SSIZE_T_MAX // width
                or self._steps[i] < (-PY_SSIZE_T_MAX - 1) // width
            ):
                PyMem_Free(export)
                raise BufferError("array stride is too large to export")
            export.shape[i] = self._dims[i]
            export.strides[i] = self._steps[i] * width
        if (
            ((flags & PyBUF_C_CONTIGUOUS) == PyBUF_C_CONTIGUOUS)
            or ((flags & PyBUF_F_CONTIGUOUS) == PyBUF_F_CONTIGUOUS)
            or ((flags & PyBUF_ANY_CONTIGUOUS) == PyBUF_ANY_CONTIGUOUS)
            or ((flags & PyBUF_STRIDES) != PyBUF_STRIDES)
        ):
            memset(&layout, 0, sizeof(Py_buffer))
            layout.ndim = <int>self._ndim
            layout.itemsize = width
            layout.len = size * width
            layout.shape = export.shape
            layout.strides = export.strides
            c_contiguous = PyBuffer_IsContiguous(&layout, "C")
            f_contiguous = PyBuffer_IsContiguous(&layout, "F")
            if (
                (
                    (flags & PyBUF_C_CONTIGUOUS) == PyBUF_C_CONTIGUOUS
                    and not c_contiguous
                )
                or (
                    (flags & PyBUF_F_CONTIGUOUS) == PyBUF_F_CONTIGUOUS
                    and not f_contiguous
                )
                or (
                    (flags & PyBUF_ANY_CONTIGUOUS) == PyBUF_ANY_CONTIGUOUS
                    and not (c_contiguous or f_contiguous)
                )
                or ((flags & PyBUF_STRIDES) != PyBUF_STRIDES and not c_contiguous)
            ):
                PyMem_Free(export)
                raise BufferError("requested buffer layout is not contiguous")
        export.backing = self._storage_pin.backing
        if export.backing != NULL:
            nvarray_retain_storage_ref(export.backing)
        else:
            owner = self._external_storage_owner()
            export.storage = <PyObject*>owner
            Py_INCREF(owner)
        view.buf = (
            <char*>self._storage.data + self._offset * width
            if size
            else self._storage.data
        )
        view.len = size * width
        view.readonly = readonly
        view.itemsize = width
        view.ndim = <int>self._ndim if flags & PyBUF_ND else 1
        if flags & PyBUF_FORMAT:
            if self._storage.kind == FLOAT:
                view.format = "d"
            elif self._storage.kind == INT:
                view.format = "q"
            else:
                view.format = "?"
        else:
            view.format = NULL
        if flags & PyBUF_ND:
            view.shape = export.shape
        else:
            view.shape = NULL
        if (flags & PyBUF_STRIDES) == PyBUF_STRIDES:
            view.strides = export.strides
        else:
            view.strides = NULL
        view.suboffsets = NULL
        view.internal = <void*>export
        view.obj = self

    def __releasebuffer__(self, Py_buffer *view):
        cdef _ExportedBuffer *export = <_ExportedBuffer*>view.internal
        if export != NULL:
            if export.backing != NULL:
                nvarray_release_storage_ref(export.backing)
            else:
                Py_DECREF(<object>export.storage)
            PyMem_Free(export)
            view.internal = NULL

    def __float__(self):
        """Reject direct conversion to a Python float."""
        raise TypeError("cannot convert an nvarray to a float")

    def __int__(self):
        """Reject direct conversion to a Python integer."""
        raise TypeError("cannot convert an nvarray to an integer")

    def __init__(self, *dimensions, dtype=float):
        cdef Py_ssize_t dim
        cdef tuple shape, strides
        # Hold the previous owner until the new backing and layout are published.
        cdef object previous_owner = self._owner_or_child_layout
        if len(dimensions) == 1 and type(dimensions[0]) is int:
            dim = dimensions[0]
            if dim < 0:
                raise ValueError("negative dimensions are not allowed")
            self._allocate_owned_storage(dim, _dtype_code(dtype), True)
            self._shape = dimensions
            self._strides = (1,)
            self._ndim = 1
            self._dims[0] = dim
            self._steps[0] = 1
            self._offset = 0
            return
        if len(dimensions) == 1 and isinstance(dimensions[0], (tuple, list)):
            dimensions = tuple(dimensions[0])
        shape = _shape_tuple(dimensions)
        dim = _shape_size(shape)
        strides = _contiguous_strides(shape)
        self._allocate_owned_storage(dim, _dtype_code(dtype), True)
        self._shape = shape
        self._strides = strides
        self._set_layout()
        self._offset = 0

    @property
    def shape(self):
        """Array dimensions."""
        return self._shape

    @property
    def ndim(self):
        """Number of dimensions."""
        return len(self._shape)

    @property
    def size(self):
        """Total number of elements."""
        return _array_size(self)

    @property
    def dtype(self):
        """Python type representing the stored dtype."""
        return _dtype_object(self._storage.kind)

    @property
    def strides(self):
        """Byte stride for each dimension."""
        cdef Py_ssize_t width = _itemsize(self._storage.kind)
        return tuple(s * width for s in self._strides)

    @property
    def readonly(self):
        """Whether the array rejects writes."""
        return bool(self._storage.readonly)

    @property
    def T(self):
        """A shared view with dimensions in reverse order."""
        if self._ndim == 1:
            return _view_1d_same(self)
        if self._ndim == 2:
            return _view(
                self,
                (self._shape[1], self._shape[0]),
                (self._strides[1], self._strides[0]),
                self._offset,
            )
        return _view(
            self,
            tuple(reversed(self._shape)),
            tuple(reversed(self._strides)),
            self._offset,
        )

    cdef void _set_layout(self) except *:
        cdef Py_ssize_t i
        self._ndim = len(self._shape)
        if self._ndim < 1 or self._ndim > 4:
            raise ValueError("arrays must have one to four dimensions")
        for i in range(self._ndim):
            self._dims[i] = self._shape[i]
            self._steps[i] = self._strides[i]

    @cython.cdivision(True)
    cdef Py_ssize_t _linear_offset(self, Py_ssize_t linear) noexcept:
        cdef Py_ssize_t i, dim, offset = self._offset
        for i in range(self._ndim - 1, -1, -1):
            dim = self._dims[i]
            offset += (linear % dim) * self._steps[i]
            linear //= dim
        return offset

    cdef object _get(self, Py_ssize_t offset):
        if self._storage.kind == FLOAT:
            return (<double*>self._storage.data)[offset]
        if self._storage.kind == INT:
            return (<int64_t*>self._storage.data)[offset]
        return bool((<unsigned char*>self._storage.data)[offset])

    cdef void _set(self, Py_ssize_t offset, object value) except *:
        cdef long long integer
        if self._storage.kind == FLOAT:
            (<double*>self._storage.data)[offset] = PyFloat_AsDouble(value)
        elif self._storage.kind == INT:
            integer = PyLong_AsLongLong(int(value))
            (<int64_t*>self._storage.data)[offset] = integer
        else:
            (<unsigned char*>self._storage.data)[offset] = bool(value)

    cdef inline void _assign_cast_element(
        self,
        Py_ssize_t target,
        nvarray source,
        Py_ssize_t position,
    ) except *:
        cdef int kind = source._storage.kind
        if self._storage.kind == FLOAT:
            if kind == INT:
                (<double*>self._storage.data)[target] = nvarray_int64_to_double(
                    (<int64_t*>source._storage.data)[position]
                )
            else:
                (<double*>self._storage.data)[target] = (
                    <unsigned char*>source._storage.data
                )[position] != 0
        elif self._storage.kind == BOOL:
            if kind == INT:
                (<unsigned char*>self._storage.data)[target] = (
                    <int64_t*>source._storage.data
                )[position] != 0
            else:
                (<unsigned char*>self._storage.data)[target] = (
                    <double*>source._storage.data
                )[position] != 0.0
        elif kind == BOOL:
            (<int64_t*>self._storage.data)[target] = (
                <unsigned char*>source._storage.data
            )[position] != 0
        else:
            # Keep assignment's checked Python float-to-integer conversion.
            self._set(target, (<double*>source._storage.data)[position])

    cdef inline Py_ssize_t _scalar_offset(self, object key) except? -1:
        cdef Py_ssize_t index = _checked_scalar_index(key, self._dims[0])
        return self._offset + index * self._steps[0]

    cdef inline Py_ssize_t _scalar_offset_2d(self, tuple key) except? -1:
        cdef Py_ssize_t row = _checked_scalar_index(key[0], self._dims[0])
        cdef Py_ssize_t column = _checked_scalar_index(key[1], self._dims[1])
        return self._offset + row * self._steps[0] + column * self._steps[1]

    cdef inline void _set_scalar(self, Py_ssize_t offset, object value) except *:
        if self._storage.kind == FLOAT and PyFloat_CheckExact(value):
            (<double*>self._storage.data)[offset] = PyFloat_AS_DOUBLE(value)
            return
        self._set(offset, value)

    def __len__(self):
        return self._dims[0]

    def __iter__(self):
        if type(self) is nvarray:
            return _new_array_iterator(self, False)
        return PySeqIter_New(self)

    @cython.binding(False)
    @cython.embedsignature(True)
    @cython.embedsignature.format("clinic")
    def __reversed__(self):
        """Iterate over the first axis in reverse."""
        if type(self) is not nvarray:
            return reversed(_ReverseSequence(self))
        return _new_array_iterator(self, True)

    def __contains__(self, value):
        cdef nvarray matches
        cdef Py_ssize_t i
        cdef double scalar
        cdef bint found
        cdef Py_ssize_t size
        cdef int64_t integer
        cdef int integer_overflow
        cdef int64_t *wide
        cdef unsigned char *narrow
        if self._storage.kind in (INT, BOOL) and type(value) in (int, bool):
            integer = PyLong_AsLongLongAndOverflow(value, &integer_overflow)
            if integer_overflow:
                if self._storage.kind == INT:
                    return False
                # Retain Boolean comparison's existing overflow behavior.
                integer = PyLong_AsLongLong(value)
            if self._storage.kind == BOOL and integer not in (0, 1):
                return False
            size = _array_size(self)
            if not size:
                return False
            if _is_contiguous(self):
                found = False
                if self._storage.kind == INT:
                    wide = <int64_t*>self._storage.data + self._offset
                    for i in range(size):
                        found |= wide[i] == integer
                else:
                    narrow = <unsigned char*>self._storage.data + self._offset
                    for i in range(size):
                        found |= (narrow[i] != 0) == integer
                return found
            if self._storage.kind == INT:
                return bool(
                    _contains_strided_value(
                        <int64_t*>self._storage.data, self, size, integer
                    )
                )
            return bool(
                _contains_strided_value(
                    <unsigned char*>self._storage.data,
                    self,
                    size, <unsigned char>integer,
                )
            )
        if self._storage.kind == FLOAT and type(value) in (float, bool):
            scalar = PyFloat_AsDouble(value)
            if self._ndim == 1:
                if self._steps[0] == 1:
                    found = False
                    for i in range(self._dims[0]):
                        found |= (<double*>self._storage.data)[
                            self._offset + i
                        ] == scalar
                    return found
                for i in range(self._dims[0]):
                    if (<double*>self._storage.data)[
                        self._offset + i * self._steps[0]
                    ] == scalar:
                        return True
                return False
            size = _array_size(self)
            return bool(
                size
                and _contains_strided_value(
                    <double*>self._storage.data,
                    self,
                    size,
                    scalar,
                )
            )
        if isinstance(value, nvarray) or type(value) in (int, float, bool):
            matches = _as_array(_binary(self, value, 10))
            size = _array_size(matches)
            return bool(
                size
                and _contains_strided_value(
                    <unsigned char*>matches._storage.data,
                    matches,
                    size, <unsigned char>1,
                )
            )
        for i in range(self.size):
            if self._get(self._linear_offset(i)) == value:
                return True
        return False

    def __bool__(self):
        """Test the truth value of a single element."""
        if _array_size(self) != 1:
            raise ValueError(
                "the truth value of an array with size other than one is ambiguous"
            )
        return bool(self._get(self._offset))

    def __getitem__(self, key):
        cdef Py_ssize_t offset
        cdef _BasicIndex basic
        cdef int kind
        cdef tuple child_layout
        cdef object selected
        if self._ndim == 1 and type(key) is int:
            offset = self._scalar_offset(key)
            kind = self._storage.kind
            if kind == FLOAT:
                return (<double*>self._storage.data)[offset]
            if kind == INT:
                return (<int64_t*>self._storage.data)[offset]
            return (<unsigned char*>self._storage.data)[offset] != 0
        if self._ndim == 2:
            if type(key) is int:
                return _row_view(self, self._scalar_offset(key))
            if _is_2d_scalar_key(key):
                return self._get(self._scalar_offset_2d(<tuple>key))
            if (
                (NVARRAY_ARM_NEON or NVARRAY_MSVC_ARM64)
                and self._steps[1] == -1
                and type(key) is nvarray
            ):
                selected = _gather_short_reversed_mask_neon(self, <nvarray>key)
                if selected is not None:
                    return selected

        cdef object direct_memoryview
        if isinstance(key, memoryview):
            direct_memoryview = _gather_memoryview_rows(self, key)
            if direct_memoryview is not None:
                return direct_memoryview
        cdef slice simple_slice
        if self._ndim == 1 and type(key) is slice:
            simple_slice = key
            if (
                simple_slice.start is None
                and simple_slice.stop is None
                and (
                    simple_slice.step is None
                    or (type(simple_slice.step) is int and simple_slice.step == 1)
                )
            ):
                return _view_1d_same(self)
            if (
                simple_slice.start is None
                and simple_slice.stop is None
                and type(simple_slice.step) is int
                and simple_slice.step == -1
            ):
                return _view(
                    self,
                    self._shape,
                    (-self._steps[0],),
                    self._offset + (self._dims[0] - 1) * self._steps[0],
                )
        if self._ndim == 2 and type(key) is slice:
            simple_slice = key
            if (
                simple_slice.start is None
                and simple_slice.stop is None
                and (
                    simple_slice.step is None
                    or (type(simple_slice.step) is int and simple_slice.step == 1)
                )
            ):
                return _view(self, self._shape, self._strides, self._offset)
            if (
                simple_slice.start is None
                and simple_slice.stop is None
                and type(simple_slice.step) is int
                and simple_slice.step == -1
            ):
                return _view(
                    self,
                    self._shape,
                    (-self._steps[0], self._steps[1]),
                    self._offset + (self._dims[0] - 1) * self._steps[0],
                )
        if self._ndim > 1 and type(key) is int:
            offset = self._scalar_offset(key)
            child_layout = _indexed_child_layout(self)
            return _view(self, child_layout[0], child_layout[1], offset)
        if self._ndim == 2 and nvarray_simple_2d_slices(key):
            return _slice_view_2d(self, key[0], key[1])
        if _basic_index(self, key, &basic):
            if basic.ndim == 0:
                return self._get(basic.offset)
            return _basic_index_view(self, &basic)
        if isinstance(key, (list, nvarray)) or _has_advanced_index(key):
            return _gather(self, key)
        selected = self._select(key)
        if isinstance(selected, nvarray):
            return selected
        return self._get(selected)

    def __setitem__(self, key, value):
        cdef Py_ssize_t offset
        cdef Py_ssize_t slice_steps[2]
        cdef _BasicIndex basic
        cdef int kind
        if self._storage.readonly:
            self._require_writable()
        if self._ndim == 3 and self._storage.kind == FLOAT:
            if _assign_full_3d_int_float(self, key, value):
                return
        if self._ndim == 1 and type(key) is int:
            offset = self._scalar_offset(key)
            kind = self._storage.kind
            if kind == FLOAT and PyFloat_CheckExact(value):
                (<double*>self._storage.data)[offset] = PyFloat_AS_DOUBLE(value)
            elif kind == INT and type(value) is int:
                (<int64_t*>self._storage.data)[offset] = <int64_t>value
            elif kind == BOOL and type(value) is bool:
                (<unsigned char*>self._storage.data)[offset] = value is True
            else:
                self._set_scalar(offset, value)
            return
        if self._ndim == 2 and _is_2d_scalar_key(key):
            self._set_scalar(self._scalar_offset_2d(<tuple>key), value)
            return
        if type(key) is nvarray:
            if (
                (NVARRAY_ARM_NEON or NVARRAY_MSVC_ARM64)
                and type(value) is nvarray
                and _scatter_short_exact_mask(self, <nvarray>key, <nvarray>value)
            ):
                return
            _scatter(self, key, value)
            return
        if self._ndim == 2 and nvarray_simple_2d_slice_steps(key, slice_steps):
            if _assign_simple_2d_slices(self, key, value, slice_steps):
                return
            _slice_view_2d(self, key[0], key[1])._assign(value)
            return
        if type(key) is int and self._ndim > 1:
            offset = self._scalar_offset(key)
            if self._ndim == 2:
                _row_view(self, offset)._assign(value)
            else:
                child_layout = _indexed_child_layout(self)
                _view(self, child_layout[0], child_layout[1], offset)._assign(value)
            return
        if _basic_index(self, key, &basic):
            if basic.ndim == 0:
                self._set_scalar(basic.offset, value)
            elif (
                basic.ndim == 1
                and type(value) is nvarray
                and _same_vector_assignment(
                    self, basic.offset, basic.dims[0], basic.steps[0], <nvarray>value
                )
            ):
                return
            else:
                _basic_index_view(self, &basic)._assign(value)
            return
        if (
            self._ndim == 2
            and type(key) is tuple
            and len(key) == 2
            and isinstance(key[0], nvarray)
            and isinstance(key[1], nvarray)
        ):
            _scatter(self, key, value)
            return
        if isinstance(key, (list, nvarray)) or _has_advanced_index(key):
            _scatter(self, key, value)
            return
        cdef object selected = self._select(key)
        if isinstance(selected, nvarray):
            (<nvarray>selected)._assign(value)
        else:
            self._set_scalar(selected, value)

    cdef object _select(self, object key):
        cdef tuple keys
        cdef list expanded = []
        cdef Py_ssize_t shape[4]
        cdef Py_ssize_t strides[4]
        cdef Py_ssize_t ndim = 0
        cdef Py_ssize_t axis = 0
        cdef Py_ssize_t offset = self._offset
        cdef Py_ssize_t index, dim, stride, start, stop, step
        cdef object part
        cdef bint has_ellipsis = False
        if not isinstance(key, tuple):
            key = (key,)
        keys = key
        for part in keys:
            if part is Ellipsis:
                if has_ellipsis:
                    raise IndexError("an index can only have a single ellipsis")
                has_ellipsis = True
                expanded.extend(
                    [slice(None)]
                    * (
                        len(self._shape)
                        - builtins.sum(
                            1 for p in keys if p is not None and p is not Ellipsis
                        )
                    )
                )
            else:
                expanded.append(part)
        while builtins.sum(1 for p in expanded if p is not None) < len(self._shape):
            expanded.append(slice(None))
        for part in expanded:
            if part is None:
                if ndim < 4:
                    shape[ndim] = 1
                    strides[ndim] = 0
                ndim += 1
                continue
            if axis >= len(self._shape):
                raise IndexError("too many indices for array")
            dim = self._shape[axis]
            stride = self._strides[axis]
            axis += 1
            if isinstance(part, slice):
                start, stop, step = part.indices(dim)
                if ndim < 4:
                    shape[ndim] = len(range(start, stop, step))
                    strides[ndim] = stride * step
                ndim += 1
                offset += start * stride
            else:
                if isinstance(part, bool):
                    raise IndexError("scalar Boolean indices are not supported")
                index = operator.index(part)
                if index < 0:
                    index += dim
                if index < 0 or index >= dim:
                    raise IndexError("array index out of range")
                offset += index * stride
        if ndim > 4:
            raise IndexError("arrays support at most four dimensions")
        if not ndim:
            return offset
        return _view(
            self, _layout_tuple(shape, ndim), _layout_tuple(strides, ndim), offset
        )

    cdef void _require_writable(self) except *:
        if self._storage.readonly:
            raise ValueError("array is read-only")

    cdef void _assign(self, object value) except *:
        cdef Py_ssize_t i, size = _array_size(self)
        cdef Py_ssize_t width
        cdef Py_ssize_t x, y, z, s0, s1, s2, src, dst, block_rows, block_count, block
        cdef nvarray other
        cdef _BroadcastRows rows
        cdef bint int_to_float
        cdef nvarray_assignment_cast cast
        self._require_writable()
        if isinstance(value, nvarray):
            other = value
            if (
                self._shape != other._shape
                and _broadcast_shape(self._shape, other._shape) != self._shape
            ):
                raise ValueError("assignment value cannot be broadcast to target shape")
            if (
                self._shape == other._shape
                and self._storage.kind == other._storage.kind
            ):
                if size == 0:
                    return
                width = _itemsize(self._storage.kind)
                if _is_contiguous(self) and _is_contiguous(other):
                    memmove(
                        <char*
                        >self._storage.data + self._offset * width,
                        <char*
                        >other._storage.data + other._offset * width,
                        size * width,
                    )
                    return
                if width == 8 and _copy_translated_assignment(self, other):
                    return
                if not _strided_storage_overlaps_output(other, self, size):
                    if self._ndim == 2 and (
                        self._storage.kind != BOOL
                        or (
                            not self._storage.has_buffer
                            and not other._storage.has_buffer
                        )
                    ):
                        _copy_disjoint_2d(
                            self._storage.data,
                            self._offset,
                            self._dims[0],
                            self._dims[1],
                            self._steps[0],
                            self._steps[1],
                            other,
                            width,
                        )
                        return
                    _copy_disjoint_assignment(self, other, width, size)
                    return
            if (
                self._ndim == 3
                and self._storage.kind == other._storage.kind
                and self._storage != other._storage
                and not self._storage.has_buffer
                and not other._storage.has_buffer
            ):
                width = _itemsize(self._storage.kind)
                s0 = (
                    other._steps[other._ndim - 3]
                    if other._ndim >= 3 and other._dims[other._ndim - 3] != 1
                    else 0
                )
                s1 = (
                    other._steps[other._ndim - 2]
                    if other._ndim >= 2 and other._dims[other._ndim - 2] != 1
                    else 0
                )
                s2 = (
                    other._steps[other._ndim - 1]
                    if other._ndim >= 1 and other._dims[other._ndim - 1] != 1
                    else 0
                )
                for x in range(self._dims[0]):
                    for y in range(self._dims[1]):
                        src = other._offset + x * s0 + y * s1
                        dst = self._offset + x * self._steps[0] + y * self._steps[1]
                        if width == 8:
                            for z in range(self._dims[2]):
                                memcpy(
                                    <char*
                                    >self._storage.data
                                    + (dst + z * self._steps[2]) * 8,
                                    <char*
                                    >other._storage.data + (src + z * s2) * 8,
                                    8,
                                )
                        else:
                            for z in range(self._dims[2]):
                                (<unsigned char*>self._storage.data)[
                                    dst + z * self._steps[2]
                                ] = (<unsigned char*>other._storage.data)[src + z * s2]
                return
            if self._storage.kind == other._storage.kind:
                if size:
                    if _strided_storage_overlaps_output(other, self, size):
                        other = _copy_array(other)
                    _copy_disjoint_assignment(
                        self,
                        other,
                        _itemsize(self._storage.kind),
                        size,
                        self._storage.kind == FLOAT
                        and _assignment_has_signaling_nan(other),
                    )
                return
            if not size:
                return
            if _strided_storage_overlaps_output(other, self, size):
                other = _copy_array(other)
            int_to_float = self._storage.kind == FLOAT and other._storage.kind == INT
            if (
                int_to_float
                and self._shape == other._shape
                and _is_contiguous(self)
                and _is_contiguous(other)
            ):
                cast.begin()
                cast.assign(
                    <int64_t*
                    >other._storage.data + other._offset,
                    <double*
                    >self._storage.data + self._offset,
                    size,
                )
                return
            _broadcast_rows_init(&rows, other, self, self, size)
            if int_to_float and rows.step_a == rows.step_b == 1:
                cast.begin()
                if rows.ndim > 1:
                    block = rows.ndim - 2
                    block_rows = rows.dims[block]
                    block_count = rows.rows // block_rows
                    rows.ndim -= 1
                    for y in range(block_count):
                        cast.assign_rows(
                            <int64_t*
                            >other._storage.data + rows.ai,
                            <double*
                            >self._storage.data + rows.bi,
                            block_rows,
                            rows.inner,
                            rows.a_steps[block],
                            rows.b_steps[block],
                        )
                        if y + 1 < block_count:
                            _broadcast_rows_next(&rows)
                else:
                    cast.assign(
                        <int64_t*
                        >other._storage.data + rows.ai,
                        <double*
                        >self._storage.data + rows.bi,
                        rows.inner,
                    )
            else:
                for y in range(rows.rows):
                    for i in range(rows.inner):
                        self._assign_cast_element(
                            rows.bi + i * rows.step_b, other, rows.ai + i * rows.step_a
                        )
                    if y + 1 < rows.rows:
                        _broadcast_rows_next(&rows)
        elif isinstance(value, (tuple, list)):
            if type(value) is tuple and _assign_short_float_row(self, <tuple>value):
                return
            other = array(value, dtype=self.dtype)
            self._assign(other)
        else:
            if _fill_exact_index_value(self, value):
                return
            for i in range(size):
                self._set(self._linear_offset(i), value)

    @cython.binding(False)
    @cython.embedsignature(True)
    @cython.embedsignature.format("clinic")
    def tolist(self):
        """Convert elements to nested Python lists.

        Return nested Python lists with Python scalar leaves."""
        return _to_list(self, self._offset, 0, False)

    @cython.binding(False)
    @cython.embedsignature(True)
    @cython.embedsignature.format("clinic")
    def tolistoftuples(self):
        """Convert rows to tuples in nested Python lists.

        Return nested lists with tuples along the innermost dimension.

        A one-dimensional array becomes a tuple. For example, an array of
        vertices with shape ``(n, 3)`` becomes a list of three-item tuples.
        """
        return _to_list(self, self._offset, 0, True)

    @cython.binding(False)
    @cython.always_allow_keywords(False)
    @cython.embedsignature(True)
    @cython.embedsignature.format("clinic")
    def copy(self):
        """Create an independent contiguous copy.

        Return a writable, contiguous copy in logical C order."""
        if self._ndim == 1 and self._steps[0] == 1:
            return _copy_packed_vector(self)
        return _copy_array(self)

    @cython.binding(False)
    @cython.always_allow_keywords(False)
    @cython.embedsignature(True)
    @cython.embedsignature.format("clinic")
    def readonly_view(self):
        """Return a read-only view sharing this array's data.

        The view preserves shape, dtype and strides. Writes through other
        writable aliases remain visible. Use `copy()` for independent storage.
        """
        if self._storage.readonly:
            return _view(self, self._shape, self._strides, self._offset)
        return _external_view(
            _readonly_array_storage(self), self._shape, self._strides, 0
        )

    @cython.binding(False)
    @cython.embedsignature(True)
    @cython.embedsignature.format("clinic")
    def astype(self, dtype, *, copy=True):
        """Convert elements to a requested dtype.

        `copy=False` returns self if the dtype already matches. Conversion
        to a different dtype still creates independent storage.

        Float-to-int conversion does not check each value for NaN, infinity,
        or integer overflow; those conversions have undefined behavior. A
        hardware-reported invalid conversion emits a `RuntimeWarning`.
        """
        cdef int kind
        if copy is False and (
            (dtype is float and self._storage.kind == FLOAT)
            or (dtype is int and self._storage.kind == INT)
            or (dtype is bool and self._storage.kind == BOOL)
        ):
            return self
        kind = _dtype_code(dtype)
        if type(copy) is not bool:
            raise TypeError("copy must be True or False")
        if copy is False and self._storage.kind == kind:
            return self
        return self._cast_elements(kind)

    cdef nvarray _cast_elements(self, int kind):
        # Every element is written before the result is returned.
        cdef nvarray result
        cdef Py_ssize_t i, offset, row, inner, rows, step, start
        cdef bint exactly_representable, contiguous
        cdef Py_ssize_t size = _array_size(self)
        cdef double *source
        cdef int64_t *target
        cdef unsigned char *bool_target
        cdef fexcept_t saved_invalid
        cdef int invalid
        if self._storage.kind == kind:
            result = _copy_array(self)
            if kind != FLOAT or not _contains_nan(<double*>result._storage.data, size):
                return result
        else:
            result = _new_array(self._shape, kind, False)
        if size and self._storage.kind == FLOAT and result._storage.kind == INT:
            if (
                2 <= size <= 64
                and NVARRAY_IEEE_BINARY64
                and sizeof(double) == sizeof(uint64_t)
            ):
                if self._ndim == 1:
                    step = self._steps[0]
                elif _is_contiguous(self):
                    step = 1
                elif _is_reversed_contiguous_unary(self):
                    step = -1
                else:
                    step = 0
                if step or self._ndim == 1:
                    source = <double*>self._storage.data + self._offset
                    for i in range(size):
                        if (
                            _float_magnitude_bits(source[i * step])
                            >=
                            <uint64_t
                            >0x43E0000000000000
                        ):
                            break
                    else:
                        target = <int64_t*>result._storage.data
                        for i in range(size):
                            target[i] = <int64_t>source[i * step]
                        return result
            if fegetexceptflag(&saved_invalid, FE_INVALID) != 0:
                raise RuntimeError("could not save floating-point exception state")
            if feclearexcept(FE_INVALID) != 0:
                raise RuntimeError("could not clear floating-point exception state")
            target = <int64_t*>result._storage.data
            if _is_contiguous(self):
                source = <double*>self._storage.data + self._offset
                if NVARRAY_X64_SSE2:
                    start = nvarray_cast_int64_prefix(source, target, size, 1)
                else:
                    start = (
                        nvarray_truncate_to_int_neon(source, target, size)
                        if size >= 64
                        else 0
                    )
                for i in range(start, size):
                    target[i] = <int64_t>source[i]
            elif _is_reversed_contiguous_unary(self):
                source = <double*>self._storage.data + self._offset
                start = (
                    nvarray_cast_int64_prefix(source, target, size, -1)
                    if NVARRAY_X64_SSE2
                    else 0
                )
                for i in range(start, size):
                    target[i] = <int64_t>source[-i]
            else:
                source = <double*>self._storage.data
                inner = self._dims[self._ndim - 1]
                rows = size // inner
                step = self._steps[self._ndim - 1]
                for row in range(rows):
                    offset = (
                        self._offset + row * self._steps[0]
                        if self._ndim == 2
                        else self._linear_offset(row * inner)
                    )
                    for i in range(inner):
                        target[row * inner + i] = <int64_t>source[offset + i * step]
            invalid = fetestexcept(FE_INVALID)
            if fesetexceptflag(&saved_invalid, FE_INVALID) != 0:
                raise RuntimeError("could not restore floating-point exception state")
            if invalid:
                warnings.warn(
                    "invalid value encountered in cast", RuntimeWarning, stacklevel=2
                )
            return result
        if size and (kind == BOOL or self._storage.kind == BOOL):
            inner = self._dims[self._ndim - 1]
            rows = size // inner
            step = self._steps[self._ndim - 1]
            for row in range(rows):
                offset = (
                    self._offset + row * self._steps[0]
                    if self._ndim == 2
                    else self._linear_offset(row * inner)
                )
                if kind == BOOL:
                    bool_target = <unsigned char*>result._storage.data + row * inner
                    if self._storage.kind == FLOAT:
                        source = <double*>self._storage.data + offset
                        for i in range(inner):
                            bool_target[i] = source[i * step] != 0
                    else:
                        target = <int64_t*>self._storage.data + offset
                        for i in range(inner):
                            bool_target[i] = target[i * step] != 0
                elif kind == FLOAT:
                    source = <double*>result._storage.data + row * inner
                    for i in range(inner):
                        source[i] = (<unsigned char*>self._storage.data)[
                            offset + i * step
                        ] != 0
                else:
                    target = <int64_t*>result._storage.data + row * inner
                    for i in range(inner):
                        target[i] = (<unsigned char*>self._storage.data)[
                            offset + i * step
                        ] != 0
            return result
        if size and self._storage.kind == INT and kind == FLOAT:
            source = <double*>result._storage.data
            target = <int64_t*>self._storage.data
            inner = self._dims[self._ndim - 1]
            rows = size // inner
            step = self._steps[self._ndim - 1]
            contiguous = _is_contiguous(self)
            exactly_representable = True
            for row in range(rows):
                offset = (
                    self._offset + row * self._steps[0]
                    if self._ndim == 2
                    else self._linear_offset(row * inner)
                )
                for i in range(inner):
                    if (
                        target[offset + i * step] < -<int64_t>9007199254740992
                        or target[offset + i * step] > <int64_t>9007199254740992
                    ):
                        exactly_representable = False
                        break
                    if not contiguous:
                        source[row * inner + i] = <double>target[offset + i * step]
                if not exactly_representable:
                    break
            if exactly_representable:
                if contiguous:
                    for i in range(size):
                        source[i] = <double>target[self._offset + i]
                return result
            if NVARRAY_IEEE_BINARY64:
                if contiguous:
                    for i in range(size):
                        source[i] = nvarray_int64_to_double(target[self._offset + i])
                else:
                    for row in range(rows):
                        offset = (
                            self._offset + row * self._steps[0]
                            if self._ndim == 2
                            else self._linear_offset(row * inner)
                        )
                        for i in range(inner):
                            source[row * inner + i] = nvarray_int64_to_double(
                                target[offset + i * step]
                            )
                return result
        for i in range(size):
            result._set(i, self._get(self._linear_offset(i)))
        return result

    @cython.binding(False)
    @cython.embedsignature(True)
    @cython.embedsignature.format("clinic")
    def reshape(self, *shape, copy=None):
        """Return an array with a new shape in C order.

        Reshape in C order, sharing contiguous storage or copying otherwise.

        `copy=True` forces independent storage. False raises if a copy is
        needed; None shares storage where the C-order reshape permits it.

        One dimension may be -1 to infer its size. An empty shape returns a
        Python scalar if the array contains exactly one element.
        """
        cdef Py_ssize_t inferred = -1
        cdef Py_ssize_t known = 1
        cdef Py_ssize_t i, dim
        cdef Py_ssize_t first, second, stride, size, width
        cdef Py_ssize_t dims[4]
        cdef Py_ssize_t ndim, known_count = 0
        cdef Py_ssize_t known_dims[4]
        cdef tuple dimensions
        cdef nvarray source
        cdef nvarray result
        cdef bint force_copy = copy is True
        if copy is not True and copy is not False and copy is not None:
            raise TypeError("copy must be True, False, or None")
        if force_copy:
            # For a simple concrete shape and packed source, allocate the
            # requested layout directly and copy the contiguous span.
            if (
                self._ndim == 2
                and self._steps[1] == 1
                and self._steps[0] == self._dims[1]
                and len(shape) == 1
                and type(shape[0]) is tuple
                and len(shape[0]) == 2
                and type(shape[0][0]) is int
                and type(shape[0][1]) is int
            ):
                dimensions = <tuple>shape[0]
                first, second = dimensions
                size = self._dims[0] * self._dims[1]
                if (
                    first >= 0
                    and second >= 0
                    and (first == 0 or second <= PY_SSIZE_T_MAX // first)
                    and first * second == size
                ):
                    result = _new_array(dimensions, self._storage.kind, False)
                    width = _itemsize(self._storage.kind)
                    if size:
                        memcpy(
                            result._storage.data,
                            <char*
                            >self._storage.data + self._offset * width,
                            size * width,
                        )
                    return result
            self = _copy_array(self)
        if len(shape) == 1 and isinstance(shape[0], (tuple, list)):
            shape = tuple(shape[0])
        if (
            len(shape) == 1
            and self._ndim == 1
            and self._steps[0] == 1
            and type(shape[0]) is int
        ):
            dim = shape[0]
            if dim == -1 or dim == self._dims[0]:
                return self if force_copy else _view_1d_same(self)
        if len(shape) == 2 and type(shape[0]) is int and type(shape[1]) is int:
            first = shape[0]
            if first >= 0:
                second = shape[1]
                if first == 1 and second == -1:
                    second = _array_size(self)
                    shape = (1, second)
            elif first == -1 and shape[1] == 1:
                first, second = _array_size(self), 1
                shape = (first, 1)
            else:
                second = -1
            if (
                first >= 0
                and second >= 0
                and (first == 0 or second <= PY_SSIZE_T_MAX // first)
                and first * second == (
                    self._dims[0] if self._ndim == 1 else _array_size(self)
                )
            ):
                stride = 1
                for i in range(self._ndim - 1, -1, -1):
                    if self._steps[i] != stride:
                        break
                    if i:
                        if self._dims[i] and stride > PY_SSIZE_T_MAX // self._dims[i]:
                            break
                        stride *= self._dims[i]
                else:
                    if force_copy:
                        result = self
                    else:
                        result = nvarray.__new__(nvarray)
                        result._share_storage(self)
                    result._shape = shape
                    if second == 3:
                        result._strides = (3, 1)
                    elif second == 2:
                        result._strides = (2, 1)
                    elif second == 1:
                        result._strides = (1, 1)
                    else:
                        result._strides = (shape[1], 1)
                    result._offset = self._offset
                    result._ndim = 2
                    result._dims[0] = first
                    result._dims[1] = second
                    result._steps[0] = second
                    result._steps[1] = 1
                    return result
        ndim = len(shape)
        if ndim > 4:
            for value in shape:
                operator.index(value)
            raise ValueError("arrays support at most four dimensions")
        for i in range(ndim):
            dims[i] = operator.index(shape[i])
        for i in range(ndim):
            dim = dims[i]
            if dim == -1:
                if inferred != -1:
                    raise ValueError("can only specify one unknown dimension")
                inferred = i
            elif dim < 0:
                raise ValueError("negative dimensions are not allowed")
            else:
                known_dims[known_count] = dim
                known_count += 1
        known = _shape_size(_layout_tuple(known_dims, known_count))
        if inferred != -1:
            if known == 0 or self.size % known:
                raise ValueError("cannot infer reshape dimensions")
            dims[inferred] = self.size // known
        dimensions = _layout_tuple(dims, ndim)
        if _shape_size(dimensions) != self.size:
            raise ValueError("cannot reshape array to requested dimensions")
        if not ndim:
            return self._get(self._offset)
        source = self
        if self._strides != _contiguous_strides(self._shape):
            if copy is False:
                raise ValueError("this reshape requires a copy")
            source = self.copy()
        return _view(
            source, dimensions, _contiguous_strides(dimensions), source._offset
        )

    @cython.binding(False)
    @cython.embedsignature(True)
    @cython.embedsignature.format("clinic")
    def ravel(self):
        """Flatten an array in C order.

        Flatten in C order, sharing contiguous storage or copying otherwise."""
        cdef Py_ssize_t size
        cdef Py_ssize_t axis, stride = 1
        cdef nvarray result
        if self._ndim == 1:
            if self._steps[0] == 1:
                return _view_1d_same(self)
            return _copy_array(self)
        size = _array_size(self)
        for axis in range(self._ndim - 1, -1, -1):
            if self._steps[axis] != stride:
                result = _copy_array(self)
                break
            if axis:
                if self._dims[axis] and stride > PY_SSIZE_T_MAX // self._dims[axis]:
                    result = _copy_array(self)
                    break
                stride *= self._dims[axis]
        else:
            result = nvarray.__new__(nvarray)
            result._share_storage(self)
            result._offset = self._offset
        result._shape = (size,)
        result._strides = (1,)
        result._ndim = 1
        result._dims[0] = size
        result._steps[0] = 1
        return result

    @cython.binding(False)
    @cython.embedsignature(True)
    @cython.embedsignature.format("clinic")
    def flatten(self):
        """Return an independent one-dimensional copy.

        Elements follow logical C order, including strided and reversed views.
        """
        return _copy_array(self, True)

    def sum(self, axis=None, keepdims=False, *, dtype=None, out=None):
        """Sum elements along specified axes.

        Sum elements over axes with optional dtype and output.

        `keepdims=True` retains reduced axes as dimensions of length one.
        `axis=None` reduces the entire array. An integer or tuple selects axes.
        """
        if dtype is None and out is None and not isinstance(axis, tuple):
            return _reduce(self, axis, keepdims, 0)
        return sum(self, axis=axis, keepdims=keepdims, dtype=dtype, out=out)

    def min(self, axis=None, keepdims=False, *, out=None):
        """Find minimum values along an axis.

        Return the minimum over one axis or the entire array.

        `out` reuses a writable destination with the exact result shape.

        `keepdims=True` retains reduced axes as dimensions of length one.
        `axis=None` reduces the entire array. An integer selects one axis.
        """
        return amin(self, axis=axis, keepdims=keepdims, out=out)

    def max(self, axis=None, keepdims=False, *, out=None):
        """Find maximum values along an axis.

        Return the maximum over one axis or the entire array.

        `out` reuses a writable destination with the exact result shape.

        `keepdims=True` retains reduced axes as dimensions of length one.
        `axis=None` reduces the entire array. An integer selects one axis.
        """
        return amax(self, axis=axis, keepdims=keepdims, out=out)

    def all(self, axis=None, keepdims=False, *, out=None):
        """Test whether all elements are true.

        Test whether all elements are true over an axis or the entire array.

        `out` reuses a writable destination with the exact result shape.

        `keepdims=True` retains reduced axes as dimensions of length one.
        `axis=None` reduces the entire array. An integer selects one axis.
        """
        if (
            axis is None
            and keepdims is False
            and out is None
            and (self._ndim == 1 or _is_contiguous(self))
        ):
            return bool(
                _all_slice(
                    self,
                    self._offset,
                    _array_size(self),
                    self._steps[0] if self._ndim == 1 else 1,
                )
            )
        return all(self, axis=axis, keepdims=keepdims, out=out)

    def any(self, axis=None, keepdims=False, *, out=None):
        """Test whether any element is true.

        Test whether any element is true over an axis or the entire array.

        `out` reuses a writable destination with the exact result shape.

        `keepdims=True` retains reduced axes as dimensions of length one.
        `axis=None` reduces the entire array. An integer selects one axis.
        """
        return any(self, axis=axis, keepdims=keepdims, out=out)

    def mean(self, axis=None, keepdims=False, *, dtype=None, out=None):
        """Compute arithmetic means.

        Return means over axes with optional dtype and output.

        `keepdims=True` retains reduced axes as dimensions of length one.
        `axis=None` reduces the entire array. An integer or tuple selects axes.
        """
        return mean(self, axis=axis, keepdims=keepdims, dtype=dtype, out=out)

    def prod(self, axis=None, keepdims=False, *, dtype=None, out=None):
        """Compute products along an axis.

        Multiply elements over one axis or the entire array.

        Supply dtype to select the accumulation and result type.
        `out` reuses a writable destination with the exact result shape.

        `keepdims=True` retains reduced axes as dimensions of length one.
        `axis=None` reduces the entire array. An integer selects one axis.
        """
        if dtype is None and out is None:
            return _reduce(self, axis, keepdims, 5)
        return prod(self, axis=axis, keepdims=keepdims, out=out, dtype=dtype)

    @cython.binding(False)
    @cython.embedsignature(True)
    @cython.embedsignature.format("clinic")
    def transpose(self, *axes):
        """Return a view with permuted axes.

        Return a shared view with the specified axes, or reverse all axes."""
        if not axes:
            if self._ndim == 1:
                return _view_1d_same(self)
            return self.T
        if len(axes) == 1:
            axis = axes[0]
            if self._ndim == 1 and type(axis) is int and axis in (0, -1):
                return _view_1d_same(self)
            if isinstance(axis, (tuple, list)):
                return transpose(self, axis)
        return transpose(self, axes)

    def __add__(a, b):
        """Add elements with broadcasting."""
        if not NVARRAY_COMMON_KERNELS:
            if (
                NVARRAY_X64_SSE2
                and type(a) is nvarray
                and (<nvarray>a)._storage.kind == FLOAT
            ):
                direct = _direct_float_vector_add(a, b)
                if direct is not None:
                    return direct
            direct = _direct_integer_vector_binary(a, b, 0)
            if direct is not None:
                return direct
        if NVARRAY_ARM64_KERNELS:
            direct = _direct_float_vector_arithmetic(a, b, 0)
            if direct is not None:
                return direct
        return _binary(a, b, 0)

    def __radd__(self, other):
        """Add elements with a left operand."""
        return _binary(other, self, 0)

    def __sub__(a, b):
        """Subtract elements with broadcasting."""
        direct = _direct_integer_vector_binary(a, b, 1)
        if direct is not None:
            return direct
        if NVARRAY_ARM64_KERNELS:
            direct = _direct_float_vector_arithmetic(a, b, 1)
            if direct is not None:
                return direct
        return _binary(a, b, 1)

    def __rsub__(self, other):
        """Subtract from a left operand."""
        return _binary(other, self, 1)

    def __mul__(a, b):
        """Multiply elements with broadcasting."""
        direct = _direct_integer_vector_binary(a, b, 2)
        if direct is not None:
            return direct
        if NVARRAY_ARM64_KERNELS:
            direct = _direct_float_vector_arithmetic(a, b, 2)
            if direct is not None:
                return direct
        return _binary(a, b, 2)

    def __rmul__(self, other):
        """Multiply elements with a left operand."""
        return _binary(other, self, 2)

    def __truediv__(a, b):
        """Divide elements with broadcasting."""
        if NVARRAY_ARM64_KERNELS:
            direct = _direct_float_vector_divide(a, b)
            if direct is not None:
                return direct
        return _binary(a, b, 3)

    def __rtruediv__(self, other):
        """Divide a left operand by these elements."""
        return _binary(other, self, 3)

    def __floordiv__(a, b):
        """Floor-divide elements with broadcasting."""
        return _binary(a, b, 14)

    def __rfloordiv__(self, other):
        """Floor-divide a left operand by these elements."""
        return _binary(other, self, 14)

    def __mod__(a, b):
        """Compute elementwise remainders."""
        return _binary(a, b, 4)

    def __rmod__(self, other):
        """Compute remainders from a left operand."""
        return _binary(other, self, 4)

    def __pow__(a, b, modulo):
        cdef nvarray_vector_math_scope mode
        _snapshot_vector_math(mode)
        if modulo is not None:
            raise TypeError("modular array exponentiation is not supported")
        if NVARRAY_ARM64_KERNELS or NVARRAY_X64_LIBMVEC:
            direct = _direct_short_float_power(a, b)
            if direct is not None:
                return direct
        return _binary(a, b, 5)

    def __rpow__(self, other):
        cdef nvarray_vector_math_scope mode
        _snapshot_vector_math(mode)
        return _binary(other, self, 5)

    def __and__(a, b):
        """Compute elementwise bitwise AND."""
        direct = _direct_integer_vector_binary(a, b, 6)
        if direct is not None:
            return direct
        return _binary(a, b, 6)

    def __rand__(self, other):
        """Compute bitwise AND with a left operand."""
        return _binary(other, self, 6)

    def __or__(a, b):
        """Compute elementwise bitwise OR."""
        direct = _direct_integer_vector_binary(a, b, 7)
        if direct is not None:
            return direct
        return _binary(a, b, 7)

    def __ror__(self, other):
        """Compute bitwise OR with a left operand."""
        return _binary(other, self, 7)

    def __xor__(a, b):
        """Compute elementwise bitwise XOR."""
        direct = _direct_integer_vector_binary(a, b, 15)
        if direct is not None:
            return direct
        return _binary(a, b, 15)

    def __rxor__(self, other):
        """Compute bitwise XOR with a left operand."""
        direct = _direct_reflected_int_matrix(other, self, 15)
        if direct is not None:
            return direct
        return _binary(other, self, 15)

    def __lshift__(a, b):
        """Shift element bits left."""
        if not NVARRAY_COMMON_KERNELS:
            direct = _direct_integer_vector_binary(a, b, 16)
            if direct is not None:
                return direct
        return _binary(a, b, 16)

    def __rlshift__(self, other):
        """Shift a left operand by these elements."""
        direct = _direct_reflected_int_matrix(other, self, 16)
        if direct is not None:
            return direct
        return _binary(other, self, 16)

    def __rshift__(a, b):
        """Shift element bits right."""
        if not NVARRAY_COMMON_KERNELS:
            direct = _direct_integer_vector_binary(a, b, 17)
            if direct is not None:
                return direct
        return _binary(a, b, 17)

    def __rrshift__(self, other):
        """Shift a left operand right by these elements."""
        direct = _direct_reflected_int_matrix(other, self, 17)
        if direct is not None:
            return direct
        return _binary(other, self, 17)

    def __divmod__(a, b):
        """Compute floor quotients and remainders."""
        return divmod(a, b)

    def __rdivmod__(self, other):
        """Compute reflected quotients and remainders."""
        return divmod(other, self)

    def __richcmp__(a, b, int op):
        direct = _direct_vector_comparison(a, b, 8 + op)
        if direct is not None:
            return direct
        return _binary(a, b, 8 + op)

    def __neg__(self):
        """Negate every element."""
        return _unary(self, 0)

    def __pos__(self):
        """Return an elementwise positive copy."""
        return _unary(self, 3)

    def __abs__(self):
        """Return elementwise absolute values."""
        return _math_unary(self, 0)

    def __invert__(self):
        """Invert integer bits or Boolean elements."""
        return _unary(self, 2)

    def __iadd__(self, value):
        self._require_writable()
        if _inplace_float_binary(self, value, 0) or _inplace_integer_binary(
            self, value, 0
        ):
            return self
        self._inplace(_binary(self, value, 0))
        return self

    def __isub__(self, value):
        self._require_writable()
        if _inplace_float_binary(self, value, 1) or _inplace_integer_binary(
            self, value, 1
        ):
            return self
        self._inplace(_binary(self, value, 1))
        return self

    def __imul__(self, value):
        self._require_writable()
        if _inplace_float_binary(self, value, 2) or _inplace_integer_binary(
            self, value, 2
        ):
            return self
        self._inplace(_binary(self, value, 2))
        return self

    def __itruediv__(self, value):
        self._require_writable()
        if self._storage.kind != FLOAT:
            raise TypeError("in-place division requires a float array")
        if _inplace_float_binary(self, value, 3):
            return self
        self._assign(_binary(self, value, 3))
        return self

    def __ifloordiv__(self, value):
        self._require_writable()
        if NVARRAY_ARM64_KERNELS and _inplace_integer_floor_divide(self, value):
            return self
        self._inplace(_binary(self, value, 14))
        return self

    def __imod__(self, value):
        self._require_writable()
        if (
            NVARRAY_ARM64_KERNELS
            or (NVARRAY_X64_SSE2 and self._storage.kind == INT and type(value) is int)
        ) and _inplace_integer_scalar(self, value, 4):
            return self
        self._inplace(_binary(self, value, 4))
        return self

    def __ipow__(self, value):
        cdef nvarray_vector_math_scope mode
        self._require_writable()
        if _inplace_integer_scalar(self, value, 5):
            return self
        _snapshot_vector_math(mode)
        self._inplace(_binary(self, value, 5))
        return self

    cdef void _inplace_bitwise(self, object value, int op) except *:
        self._require_writable()
        if type(value) is nvarray and type(self) is nvarray:
            if _try_packed_bitwise(self, value, self, op) is not None:
                return
        elif _inplace_integer_scalar(self, value, op):
            return
        self._inplace(_binary(self, value, op))

    def __iand__(self, value):
        self._inplace_bitwise(value, 6)
        return self

    def __ior__(self, value):
        self._inplace_bitwise(value, 7)
        return self

    def __ixor__(self, value):
        self._inplace_bitwise(value, 15)
        return self

    def __ilshift__(self, value):
        self._require_writable()
        if _inplace_integer_scalar(self, value, 16):
            return self
        self._inplace(_binary(self, value, 16))
        return self

    def __irshift__(self, value):
        self._require_writable()
        if _inplace_integer_scalar(self, value, 17):
            return self
        self._inplace(_binary(self, value, 17))
        return self

    cdef void _inplace(self, object result) except *:
        cdef nvarray other = _as_array(result)
        if self._storage.kind != FLOAT and other._storage.kind == FLOAT:
            raise TypeError(
                "cannot cast float result to integer or Boolean array in-place"
            )
        if self._storage.kind == BOOL and other._storage.kind != BOOL:
            raise TypeError("cannot cast numeric result to Boolean array in-place")
        self._assign(other)

    def __matmul__(a, b):
        """Compute a vector or matrix product."""
        if _is_scalar_input(a) or _is_scalar_input(b):
            raise ValueError("matrix multiplication requires at least one dimension")
        a = _as_array(a)
        b = _as_array(b)
        if a.ndim > 2 or b.ndim > 2:
            raise NotImplementedError("batched matrix multiplication is not supported")
        return dot(a, b)

    def __rmatmul__(self, other):
        """Compute a product with a left operand."""
        cdef nvarray left
        cdef Py_ssize_t width
        if (
            type(self) is nvarray
            and type(other) is nvarray
            and self._ndim == 2
            and (<nvarray>other)._ndim == 2
        ):
            left = <nvarray>other
            if left._storage.kind == INT and self._storage.kind == INT:
                width = left._dims[1]
                if width != self._dims[0]:
                    raise ValueError("shapes are not aligned for dot product")
                return _matrix_rows(left, self, width)
            return dot(other, self)
        if _is_scalar_input(other):
            raise ValueError("matrix multiplication requires at least one dimension")
        other = _as_array(other)
        if self.ndim > 2 or other.ndim > 2:
            raise NotImplementedError("batched matrix multiplication is not supported")
        return dot(other, self)

    @cython.binding(False)
    @cython.embedsignature(True)
    @cython.embedsignature.format("clinic")
    def tobytes(self, order="C"):
        """Serialize elements in C or Fortran order.

        `order` is C (last axis fastest), F (first axis fastest), or A
        (F for Fortran-contiguous inputs, otherwise C). Native byte order
        is used. Storage layout is unchanged.

        The result does not encode shape or dtype. See `frombuffer`.
        """
        cdef Py_ssize_t size = self._dims[0] if self._ndim == 1 else _array_size(self)
        cdef Py_ssize_t width = _itemsize(self._storage.kind)
        cdef object result
        cdef Py_ssize_t i, j, position
        cdef Py_ssize_t transposed_shape[2]
        cdef char *source
        cdef char *target
        cdef bint c_order = type(order) is str and order == "C"
        if not c_order and order not in ("C", "F", "A"):
            raise ValueError("order must be C, F, or A")
        if not c_order and order == "A":
            if type(order) is str and type(self) is nvarray:
                if size and _has_fortran_layout(self):
                    if size > PY_SSIZE_T_MAX // width:
                        raise OverflowError("array is too large")
                    return PyBytes_FromStringAndSize(
                        <char*>self._storage.data + self._offset * width,
                        size * width,
                    )
                c_order = True
            else:
                order = "F" if _is_contiguous(self.transpose()) else "C"
        if not c_order and order == "F" and self._ndim == 2:
            if size > PY_SSIZE_T_MAX // width:
                raise OverflowError("array is too large")
            result = PyBytes_FromStringAndSize(NULL, size * width)
            source = <char*>self._storage.data
            target = PyBytes_AS_STRING(result)
            if (
                width == 8
                and self._dims[1] == 3
                and self._steps[0] == 3
                and self._steps[1] == 1
            ):
                nvarray_fortran_three_columns(
                    <uint64_t*>(source + self._offset * 8), <uint64_t*>target,
                    self._dims[0],
                )
                return result
            if size and _has_fortran_layout(self):
                memcpy(target, source + self._offset * width, size * width)
                return result
            if (
                width == 8
                and size >= 128
                and self._dims[0] >= 2
                and self._dims[1] >= 2
                and self._steps[1] == 1
                and self._steps[0] == self._dims[1]
            ):
                transposed_shape[0] = self._dims[1]
                transposed_shape[1] = self._dims[0]
                nvarray_copy_fortran_words(
                    source + self._offset * 8,
                    target,
                    transposed_shape,
                    2,
                )
                return result
            position = 0
            if width == 8:
                for j in range(self._dims[1]):
                    for i in range(self._dims[0]):
                        memcpy(
                            target + position * 8,
                            source
                            + (self._offset + i * self._steps[0] + j * self._steps[1])
                            * 8,
                            8,
                        )
                        position += 1
            else:
                for j in range(self._dims[1]):
                    for i in range(self._dims[0]):
                        target[position] = source[
                            self._offset + i * self._steps[0] + j * self._steps[1]
                        ]
                        position += 1
            return result
        if not c_order and order == "F" and self._ndim > 1:
            if size and type(self) is nvarray and _has_fortran_layout(self):
                if size > PY_SSIZE_T_MAX // width:
                    raise OverflowError("array is too large")
                return PyBytes_FromStringAndSize(
                    <char*>self._storage.data + self._offset * width,
                    size * width,
                )
            return self.transpose().tobytes(order="C")
        if size == 0:
            return b""
        if size > PY_SSIZE_T_MAX // width:
            raise OverflowError("array is too large")
        if _is_contiguous(self):
            return PyBytes_FromStringAndSize(
                <char*>self._storage.data + self._offset * width,
                size * width,
            )
        result = PyBytes_FromStringAndSize(NULL, size * width)
        _copy_strided_to_contiguous(self, PyBytes_AS_STRING(result), size, width)
        return result

    def __reduce__(self):
        """Serialize an array for pickle reconstruction."""
        cdef Py_ssize_t size, i
        cdef tuple values
        cdef object value, dtype
        if self._storage.kind == FLOAT and not NVARRAY_IEEE_BINARY64:
            size = _array_size(self)
            values = PyTuple_New(size)
            for i in range(size):
                value = self._get(self._linear_offset(i))
                Py_INCREF(value)
                _PyTuple_SET_ITEM(<PyObject*>values, i, <PyObject*>value)
            return _restore_pickled_array, (self._shape, float, values)
        # The reader accepts both these names and the older builtin type objects.
        if type(self) is nvarray:
            dtype = (
                "float"
                if self._storage.kind == FLOAT
                else "int" if self._storage.kind == INT else "bool"
            )
        else:
            dtype = self.dtype
        return _restore_pickled_buffer, (
            self._shape,
            dtype,
            self.tobytes(),
            sys.byteorder,
        )

    def __repr__(self):
        """Return a representation of array values."""
        if type(self) is nvarray and self._ndim == 1 and self._storage.kind == INT:
            return nvarray_repr_int_vector(
                <int64_t*>self._storage.data + self._offset,
                self._dims[0],
                self._steps[0],
            )
        return f"nvarray({_repr_array_values(self, 0, self._offset)}, dtype={self.dtype.__name__})"


cdef str _repr_array_values(nvarray value, Py_ssize_t axis, Py_ssize_t offset):
    cdef Py_ssize_t size = value._dims[axis], step = value._steps[axis], i
    cdef list pieces = PyList_New(size)
    cdef object piece
    for i in range(size):
        if axis + 1 == value._ndim:
            piece = repr(value._get(offset + i * step))
        else:
            piece = _repr_array_values(value, axis + 1, offset + i * step)
        Py_INCREF(piece)
        _PyList_SET_ITEM(<PyObject*>pieces, i, <PyObject*>piece)
    return "[" + ", ".join(pieces) + "]"


def _restore_pickled_array(shape, dtype, values):
    return array(values, dtype=dtype).reshape(shape)


@cython.binding(False)
def _restore_pickled_buffer(shape, dtype, data, byteorder):
    cdef tuple dimensions
    cdef Py_ssize_t size, i, j, width
    cdef bint vector
    cdef int kind
    cdef nvarray result
    cdef unsigned char *source
    cdef unsigned char *target
    if (
        type(shape) is tuple
        and len(<tuple>shape) == 1
        and type((<tuple>shape)[0]) is int
    ):
        dimensions = <tuple>shape
        size = dimensions[0]
        if size < 0:
            raise ValueError("negative dimensions are not allowed")
        vector = True
    else:
        dimensions = _shape_tuple(shape)
        vector = len(dimensions) == 1
        size = dimensions[0] if vector else _shape_size(dimensions)
    kind = INT if type(dtype) is str and dtype == "int" else _dtype_code(dtype)
    if type(data) is not bytes:
        raise TypeError("pickle data must be bytes")
    if byteorder not in ("little", "big"):
        raise ValueError("invalid pickle byte order")
    width = _itemsize(kind)
    if size > PY_SSIZE_T_MAX // width:
        raise OverflowError("pickle array is too large")
    if len(data) != size * width:
        raise ValueError("pickle byte count does not match shape")
    result = (
        _new_vector(dimensions, size, kind, False)
        if vector
        else _new_array(dimensions, kind, False)
    )
    if not size:
        return result
    source = <unsigned char*>PyBytes_AS_STRING(data)
    target = <unsigned char*>result._storage.data
    if kind == BOOL:
        for i in range(size):
            target[i] = source[i] != 0
    elif byteorder == sys.byteorder:
        memcpy(target, source, size * width)
    else:
        for i in range(size):
            for j in range(width):
                target[i * width + j] = source[i * width + width - j - 1]
    return result


cdef inline Py_ssize_t _next_strided_row(
    nvarray value, Py_ssize_t offset, Py_ssize_t *indices, Py_ssize_t last
) noexcept:
    cdef Py_ssize_t axis
    if last == 1:
        return offset + value._steps[0]
    for axis in range(last - 1, -1, -1):
        if indices[axis] + 1 < value._dims[axis]:
            indices[axis] += 1
            return offset + value._steps[axis]
        offset -= indices[axis] * value._steps[axis]
        indices[axis] = 0
    return offset


@cython.cdivision(True)
cdef inline bint _regular_prefix_step(
    const Py_ssize_t *dims,
    const Py_ssize_t *steps,
    Py_ssize_t axes,
    Py_ssize_t *step,
) noexcept:
    """Find the fixed step between consecutive logical inner blocks."""
    cdef Py_ssize_t i, count = 1, dim
    step[0] = 0
    for i in range(axes - 1, -1, -1):
        dim = dims[i]
        if not dim:
            return True
        if dim > 1:
            if count == 1:
                step[0] = steps[i]
            elif steps[i] % count or steps[i] // count != step[0]:
                return False
            count *= dim
    return True


@cython.cdivision(True)
cdef inline void _collapse_inner_span(
    nvarray value,
    Py_ssize_t *axis,
    Py_ssize_t *width,
    Py_ssize_t step,
) noexcept:
    cdef Py_ssize_t dim, outer_step
    while axis[0] > 0:
        dim = value._dims[axis[0] - 1]
        if dim > 1:
            outer_step = value._steps[axis[0] - 1]
            if step == 0:
                if outer_step != 0:
                    break
            elif step == -1:
                if outer_step != -width[0]:
                    break
            elif outer_step % step or outer_step // step != width[0]:
                break
        width[0] *= dim
        axis[0] -= 1


ctypedef fused _membership_type:
    double
    int64_t
    unsigned char


@cython.cdivision(True)
cdef bint _contains_strided_value(
    const _membership_type *data,
    nvarray a,
    Py_ssize_t size,
    _membership_type value,
) noexcept:
    cdef Py_ssize_t offset = a._offset, last = a._ndim - 1, width, step, rows, i, j
    cdef Py_ssize_t coordinates[4]
    cdef _membership_type item
    cdef bint found = False
    if _membership_type is not double:
        if _has_fortran_layout(a):
            for i in range(size):
                item = data[offset + i]
                if _membership_type is not int64_t:
                    item = item != 0
                found |= item == value
            return found
    if _is_contiguous(a):
        width, step = size, 1
    elif _is_reversed_contiguous_unary(a):
        width, step = size, -1
    else:
        while last and a._dims[last] == 1:
            last -= 1
        width, step = a._dims[last], a._steps[last]
        _collapse_inner_span(a, &last, &width, step)
    rows = size // width
    for i in range(last):
        coordinates[i] = 0
    for i in range(rows):
        for j in range(width):
            item = data[offset + j * step]
            if _membership_type is not double and _membership_type is not int64_t:
                item = item != 0
            if item == value:
                return True
        if i + 1 < rows:
            offset = _next_strided_row(a, offset, coordinates, last)
    return False


cdef inline bint _has_fortran_layout(nvarray value) noexcept:
    cdef Py_ssize_t axis, step = 1
    for axis in range(value._ndim):
        if value._dims[axis] > 1 and value._steps[axis] != step:
            return False
        step *= value._dims[axis]
    return True


cdef void _copy_strided_to_contiguous(
    nvarray value, char *target, Py_ssize_t size, Py_ssize_t width
) noexcept:
    cdef Py_ssize_t last = value._ndim - 1
    cdef Py_ssize_t inner = value._dims[last]
    cdef Py_ssize_t rows = size // inner
    cdef Py_ssize_t row, axis, offset = value._offset
    cdef Py_ssize_t indices[4]
    if size >= 16 and (value._steps[last] == -1 or inner == 1):
        if _is_reversed_contiguous_unary(value):
            _copy_reversed_bytes(
                <char*>value._storage.data + offset * width,
                target,
                size,
                width,
            )
            return
    if (
        width == 8
        and size >= 128
        and last > 0
        and inner >= 2
        and value._dims[0] >= 2
        and value._steps[0] == 1
        and _has_fortran_layout(value)
    ):
        nvarray_copy_fortran_words(
            <const char*>value._storage.data + offset * 8,
            target,
            value._dims, <int>value._ndim,
        )
        return
    for axis in range(last):
        indices[axis] = 0
    for row in range(rows):
        _copy_strided_bytes(
            <char*>value._storage.data + offset * width,
            target + row * inner * width,
            inner,
            value._steps[last],
            width,
        )
        if row + 1 == rows:
            break
        offset = _next_strided_row(value, offset, indices, last)


cdef inline nvarray _new_packed_matrix_like(nvarray value, Py_ssize_t size):
    # The source already has validated C-order dimensions and strides.
    cdef nvarray result = nvarray.__new__(nvarray)
    cdef _StorageData *backing
    result._shape = value._shape
    result._strides = value._strides
    result._ndim = 2
    result._dims[0] = value._dims[0]
    result._dims[1] = value._dims[1]
    result._steps[0] = value._steps[0]
    result._steps[1] = 1
    result._offset = 0
    backing = _new_owned_backing(size, value._storage.kind, False)
    result._storage_pin.backing = backing
    result._storage = backing
    return result


cdef inline nvarray _copy_packed_vector(nvarray value):
    cdef Py_ssize_t size = value._dims[0], width = _itemsize(value._storage.kind)
    cdef nvarray result = _new_vector(value._shape, size, value._storage.kind, False)
    if size:
        nvarray_copy_packed_bytes(
            <char*>value._storage.data + value._offset * width,
            result._storage.data,
            size * width,
        )
    return result


cdef nvarray _copy_array(nvarray value, bint flatten=False):
    cdef nvarray result
    cdef Py_ssize_t size = value._dims[0] if value._ndim == 1 else _array_size(value)
    cdef Py_ssize_t width = _itemsize(value._storage.kind)
    cdef bint packed_matrix = (
        value._ndim == 2 and value._steps[1] == 1 and value._steps[0] == value._dims[1]
    )
    if value._ndim == 1:
        if value._steps[0] == 1:
            return _copy_packed_vector(value)
        result = _new_vector(value._shape, size, value._storage.kind, False)
        if not size:
            return result
    elif flatten:
        result = _new_vector((size,), size, value._storage.kind, False)
    elif packed_matrix:
        result = _new_packed_matrix_like(value, size)
    else:
        result = _new_array(value._shape, value._storage.kind, False)
    if size:
        if packed_matrix or _is_contiguous(value):
            nvarray_copy_packed_bytes(
                <char*>value._storage.data + value._offset * width,
                result._storage.data,
                size * width,
            )
        else:
            _copy_strided_to_contiguous(value, <char*>result._storage.data, size, width)
    return result


cdef inline Py_ssize_t _checked_scalar_index(object key, Py_ssize_t dim) except -1:
    cdef Py_ssize_t index = key
    if index < 0:
        index += dim
    if index < 0 or index >= dim:
        raise IndexError("array index out of range")
    return index


cdef inline bint _is_2d_scalar_key(object key) noexcept:
    return (
        type(key) is tuple
        and len(<tuple>key) == 2
        and type((<tuple>key)[0]) is int
        and type((<tuple>key)[1]) is int
    )


cdef inline bint _full_scalar_index(
    nvarray source, tuple key, Py_ssize_t *offset
) except -1:
    cdef PyObject *indices[4]
    cdef Py_ssize_t axis, position = source._offset
    for axis in range(source._ndim):
        indices[axis] = PyTuple_GET_ITEM(key, axis)
        if type(<object>indices[axis]) is not int:
            return False
    for axis in range(source._ndim):
        position += (
            _checked_scalar_index(<object>indices[axis], source._dims[axis])
            * source._steps[axis]
        )
    offset[0] = position
    return True


cdef struct _BasicIndex:
    Py_ssize_t ndim
    Py_ssize_t offset
    Py_ssize_t dims[4]
    Py_ssize_t steps[4]


@cython.overflowcheck(True)
cdef inline Py_ssize_t _index_slice_stride(
    Py_ssize_t stride, Py_ssize_t step
) except? -1:
    return stride * step


cdef bint _basic_index(nvarray source, object key, _BasicIndex *layout) except -1:
    cdef tuple keys
    cdef object part, step_object
    cdef slice section
    cdef Py_ssize_t i, axis = 0, output = 0, consumed = 0, scalar = 0
    cdef Py_ssize_t inserted = 0, ellipsis = -1, stop_axis, start, stop, step
    if type(key) is tuple:
        keys = key
        if (
            source._ndim > 2
            and len(keys) == source._ndim
            and _full_scalar_index(source, keys, &layout.offset)
        ):
            layout.ndim = 0
            return True
        if len(keys) > 5:
            return False
    elif type(key) is slice or key is None or key is Ellipsis:
        keys = (key,)
    else:
        return False
    # Validate the key before reading it. The general selector handles objects
    # with __index__ hooks and preserves their evaluation and exception order.
    for i in range(len(keys)):
        part = keys[i]
        if type(part) is int:
            scalar += 1
            consumed += 1
        elif type(part) is slice:
            section = part
            step_object = section.step
            if (
                (section.start is not None and type(section.start) is not int)
                or (section.stop is not None and type(section.stop) is not int)
                or (
                    step_object is not None
                    and (
                        type(step_object) is not int
                        or step_object < -PY_SSIZE_T_MAX
                        or step_object > PY_SSIZE_T_MAX
                    )
                )
            ):
                return False
            consumed += 1
        elif part is None:
            inserted += 1
        elif part is Ellipsis and ellipsis == -1:
            ellipsis = i
        else:
            return False
    if consumed > source._ndim or source._ndim - scalar + inserted > 4:
        return False
    layout.offset = source._offset
    for i in range(len(keys)):
        part = keys[i]
        if type(part) is int:
            layout.offset += (
                _checked_scalar_index(part, source._dims[axis]) * source._steps[axis]
            )
            axis += 1
        elif type(part) is slice:
            PySlice_GetIndicesEx(
                part, source._dims[axis], &start, &stop, &step, &layout.dims[output]
            )
            layout.steps[output] = _index_slice_stride(source._steps[axis], step)
            layout.offset += start * source._steps[axis]
            output += 1
            axis += 1
        elif part is None:
            layout.dims[output] = 1
            layout.steps[output] = 0
            output += 1
        else:
            stop_axis = axis + source._ndim - consumed
            while axis < stop_axis:
                layout.dims[output] = source._dims[axis]
                layout.steps[output] = source._steps[axis]
                output += 1
                axis += 1
    while axis < source._ndim:
        layout.dims[output] = source._dims[axis]
        layout.steps[output] = source._steps[axis]
        output += 1
        axis += 1
    layout.ndim = output
    return True


cdef inline tuple _layout_tuple(const Py_ssize_t *values, Py_ssize_t ndim):
    if not ndim:
        return ()
    if ndim == 1:
        return (values[0],)
    if ndim == 2:
        return (values[0], values[1])
    if ndim == 3:
        return (values[0], values[1], values[2])
    return (values[0], values[1], values[2], values[3])


cdef inline int _set_index_layout(nvarray result, _BasicIndex *layout) except -1:
    result._shape = _layout_tuple(layout.dims, layout.ndim)
    result._strides = _layout_tuple(layout.steps, layout.ndim)
    result._ndim = layout.ndim
    result._offset = layout.offset
    memcpy(result._dims, layout.dims, layout.ndim * sizeof(Py_ssize_t))
    memcpy(result._steps, layout.steps, layout.ndim * sizeof(Py_ssize_t))
    return 0


cdef nvarray _basic_index_view(nvarray source, _BasicIndex *layout):
    cdef nvarray result = nvarray.__new__(nvarray)
    result._share_storage(source)
    _set_index_layout(result, layout)
    return result


cdef extern from *:
    """
    static inline bool nvarray_simple_2d_slice_steps(PyObject *key, Py_ssize_t *steps) noexcept {
        if (!PyTuple_CheckExact(key) || PyTuple_GET_SIZE(key) != 2) return false;
        for (Py_ssize_t i = 0; i < 2; ++i) {
            auto *item = PyTuple_GET_ITEM(key, i);
            if (!PySlice_Check(item)) return false;
            auto *step = reinterpret_cast<PySliceObject *>(item)->step;
            if (step == Py_None) {
                steps[i] = 1;
                continue;
            }
            if (!PyLong_CheckExact(step)) return false;
            int overflow;
            const auto stride = PyLong_AsLongLongAndOverflow(step, &overflow);
            if (overflow || stride < -4 || stride > 4) return false;
            steps[i] = static_cast<Py_ssize_t>(stride);
        }
        return true;
    }

    static inline bool nvarray_simple_2d_slices(PyObject *key) noexcept {
        Py_ssize_t steps[2];
        return nvarray_simple_2d_slice_steps(key, steps);
    }

    static inline Py_ssize_t nvarray_exact_slice_bound(PyObject *value) noexcept {
        int overflow;
        const auto bound = PyLong_AsLongLongAndOverflow(value, &overflow);
        if (overflow < 0 || bound < PY_SSIZE_T_MIN) return PY_SSIZE_T_MIN;
        if (overflow > 0 || bound > PY_SSIZE_T_MAX) return PY_SSIZE_T_MAX;
        return static_cast<Py_ssize_t>(bound);
    }

    static inline Py_ssize_t nvarray_exact_slice_extent(
        PyObject *key, Py_ssize_t length, Py_ssize_t step, Py_ssize_t *first
    ) noexcept {
        const auto *part = reinterpret_cast<PySliceObject *>(key);
        if (!step || (part->start != Py_None && !PyLong_CheckExact(part->start)) ||
            (part->stop != Py_None && !PyLong_CheckExact(part->stop))) return -1;
        if (part->stop == Py_None && step > 0) {
            const auto start = part->start == Py_None ? 0 : nvarray_exact_slice_bound(part->start);
            *first = start < 0 ? std::max<Py_ssize_t>(0, start + length) : std::min(start, length);
            const auto remaining = length - *first;
            return remaining ? 1 + (remaining - 1) / step : 0;
        }
        if (part->start == Py_None && part->stop == Py_None) {
            *first = length - 1;
            return length ? 1 + (length - 1) / -step : 0;
        }
        *first = part->start == Py_None ? (step < 0 ? PY_SSIZE_T_MAX : 0) :
            nvarray_exact_slice_bound(part->start);
        auto stop = part->stop == Py_None ? PY_SSIZE_T_MIN : nvarray_exact_slice_bound(part->stop);
        return PySlice_AdjustIndices(length, first, &stop, step);
    }

    static bool nvarray_full_slice_directions(PyObject *key, Py_ssize_t *directions) noexcept {
        if (!PyTuple_CheckExact(key) || PyTuple_GET_SIZE(key) != 3) return false;
        for (int i = 0; i < 3; ++i) {
            PyObject *item = PyTuple_GET_ITEM(key, i);
            if (Py_TYPE(item) != &PySlice_Type) return false;
            auto *part = reinterpret_cast<PySliceObject *>(item);
            if (part->start != Py_None || part->stop != Py_None) return false;
            if (part->step == Py_None) directions[i] = 1;
            else {
                if (!PyLong_CheckExact(part->step)) return false;
                int overflow = 0;
                const long step = PyLong_AsLongAndOverflow(part->step, &overflow);
                if (overflow || (step != 1 && step != -1)) return false;
                directions[i] = step;
            }
        }
        return directions[2] == 1;
    }

    template<int Width, int ColumnStep>
    static void nvarray_copy_sparse_columns(
            char *target, const char *source, Py_ssize_t rows, Py_ssize_t columns,
            Py_ssize_t target_step, Py_ssize_t source_step) noexcept {
        for (Py_ssize_t row = 0; row < rows; ++row) {
            char *dst = target + row * target_step * Width;
            const char *src = source + row * source_step * Width;
            Py_ssize_t col = 0;
            for (; columns - col >= 4; col += 4) {
                for (int j = 0; j < 4; ++j)
                    memcpy(dst + (col + j) * ColumnStep * Width, src + (col + j) * Width, Width);
            }
            for (; col < columns; ++col)
                memcpy(dst + col * ColumnStep * Width, src + col * Width, Width);
        }
    }

    static void nvarray_copy_sparse_two(
            char *target, const char *source, Py_ssize_t rows, Py_ssize_t columns,
            Py_ssize_t target_step, Py_ssize_t source_step, int width, bool reverse) noexcept {
        if (width == 1) {
            if (reverse) nvarray_copy_sparse_columns<1, -2>(target, source, rows, columns, target_step, source_step);
            else nvarray_copy_sparse_columns<1, 2>(target, source, rows, columns, target_step, source_step);
        } else {
            if (reverse) nvarray_copy_sparse_columns<8, -2>(target, source, rows, columns, target_step, source_step);
            else nvarray_copy_sparse_columns<8, 2>(target, source, rows, columns, target_step, source_step);
        }
    }

    template<int Step>
    static void nvarray_copy_translated_columns(
        char *dst, const char *src, Py_ssize_t columns
    ) noexcept {
        Py_ssize_t i = 0;
        for (; i <= columns - 4; i += 4) {
            uint64_t values[4];
            for (int j = 0; j < 4; ++j)
                memcpy(values + j, src + (i + j) * Step * 8, 8);
            for (int j = 0; j < 4; ++j)
                memcpy(dst + (i + j) * Step * 8, values + j, 8);
        }
        for (; i < columns; ++i)
            memcpy(dst + i * Step * 8, src + i * Step * 8, 8);
    }

    static void nvarray_copy_translated_sparse_two(
        char *dst, const char *src, Py_ssize_t rows, Py_ssize_t columns,
        Py_ssize_t row_step, Py_ssize_t column_step
    ) noexcept {
        if (column_step == 2) {
            for (Py_ssize_t row = 0; row < rows; ++row)
                nvarray_copy_translated_columns<2>(
                    dst + row * row_step * 8, src + row * row_step * 8, columns);
        } else {
            for (Py_ssize_t row = 0; row < rows; ++row)
                nvarray_copy_translated_columns<-2>(
                    dst + row * row_step * 8, src + row * row_step * 8, columns);
        }
    }

    template<int Width>
    static void nvarray_copy_reverse_values(char *__restrict target, const char *source,
                                             Py_ssize_t size) noexcept {
        for (Py_ssize_t i = 0; i < size; ++i)
            memcpy(target + i * Width, source + (size - 1 - i) * Width, Width);
    }

    static void nvarray_copy_reverse_flat(char *target, const char *source,
                                           Py_ssize_t size, int width) noexcept {
        if (width == 1)
            nvarray_copy_reverse_values<1>(target, source, size);
        else
            nvarray_copy_reverse_values<8>(target, source, size);
    }
    """
    bint nvarray_full_slice_directions(object key, Py_ssize_t *directions) noexcept
    bint nvarray_simple_2d_slices(object key) noexcept
    bint nvarray_simple_2d_slice_steps(object key, Py_ssize_t *steps) noexcept
    Py_ssize_t nvarray_exact_slice_extent(
        object key, Py_ssize_t length, Py_ssize_t step, Py_ssize_t *first
    ) noexcept
    void nvarray_copy_sparse_two(
        char *target,
        const char *source,
        Py_ssize_t rows,
        Py_ssize_t columns,
        Py_ssize_t target_step,
        Py_ssize_t source_step,
        int width,
        bint reverse,
    ) noexcept
    void nvarray_copy_translated_sparse_two(
        char *dst,
        const char *src,
        Py_ssize_t rows,
        Py_ssize_t columns,
        Py_ssize_t row_step,
        Py_ssize_t column_step,
    ) noexcept
    void nvarray_copy_reverse_flat(
        char *target, const char *source, Py_ssize_t size, int width
    ) noexcept


@cython.cdivision(True)
cdef bint _copy_translated_assignment(nvarray target, nvarray source) noexcept:
    cdef Py_ssize_t rows, columns, row_step, column_step, row, column, tail, delta
    cdef char *first
    cdef char *destination
    cdef char *origin
    if target._ndim != 2 or target._storage != source._storage:
        return False
    rows, columns = target._dims[0], target._dims[1]
    row_step, column_step = target._steps[0], target._steps[1]
    if (
        row_step <= 0
        or column_step <= 0
        or row_step != source._steps[0]
        or column_step != source._steps[1]
        or (row_step - 1) // column_step < columns - 1
    ):
        return False
    delta = target._offset - source._offset
    if delta == 0:
        return True
    # Each view has the same monotonically ordered addresses, shifted by
    # delta. Walk away from the unread source in physical address order.
    first = <char*>target._storage.data
    tail = 0
    if delta > 0:
        tail = (rows - 1) * row_step + (columns - 1) * column_step
        row_step, column_step = -row_step, -column_step
    origin = first + (source._offset + tail) * 8
    destination = first + (target._offset + tail) * 8
    if column_step == 2 or column_step == -2:
        nvarray_copy_translated_sparse_two(
            destination, origin, rows, columns, row_step, column_step
        )
        return True
    for row in range(rows):
        for column in range(columns):
            memcpy(
                destination + column * column_step * 8,
                origin + column * column_step * 8,
                8,
            )
        if row + 1 < rows:
            origin += row_step * 8
            destination += row_step * 8
    return True


cdef void _copy_disjoint_2d(
    void *data,
    Py_ssize_t offset,
    Py_ssize_t rows,
    Py_ssize_t columns,
    Py_ssize_t row_step,
    Py_ssize_t column_step,
    nvarray other,
    Py_ssize_t width,
) noexcept:
    cdef Py_ssize_t x, y, src, dst
    cdef Py_ssize_t size = rows * columns
    if (
        (columns <= 1 or column_step == 1)
        and (rows <= 1 or row_step == columns)
        and _is_contiguous(other)
    ):
        memcpy(
            <char*
            >data + offset * width,
            <char*
            >other._storage.data + other._offset * width,
            rows * columns * width,
        )
        return
    if (
        not NVARRAY_COMMON_KERNELS
        and size >= 32
        and (columns <= 1 or column_step == -1)
        and (rows <= 1 or row_step == -columns)
        and _is_contiguous(other)
    ):
        nvarray_copy_reverse_flat(
            <char*
            >data + (offset - (size - 1)) * width,
            <char*
            >other._storage.data + other._offset * width,
            size, <int>width,
        )
        return
    if other._steps[1] == 1 and (column_step == 2 or column_step == -2):
        nvarray_copy_sparse_two(
            <char*
            >data + offset * width,
            <char*
            >other._storage.data + other._offset * width,
            rows,
            columns,
            row_step,
            other._steps[0], <int>width,
            column_step == -2,
        )
        return
    for x in range(rows):
        src = other._offset + x * other._steps[0]
        dst = offset + x * row_step
        if width == 8:
            for y in range(columns):
                memcpy(
                    <char*
                    >data + (dst + y * column_step) * 8,
                    <char*
                    >other._storage.data + (src + y * other._steps[1]) * 8,
                    8,
                )
        else:
            for y in range(columns):
                (<char*>data)[dst + y * column_step] = (<char*>other._storage.data)[
                    src + y * other._steps[1]
                ]


cdef inline bint _assign_short_float_row(nvarray target, tuple values) noexcept:
    cdef Py_ssize_t i, width = len(values), size
    cdef double row[4]
    cdef double *out
    if (
        width < 2
        or width > 4
        or target._storage.kind != FLOAT
        or not NVARRAY_IEEE_BINARY64
        or sizeof(double) != sizeof(uint64_t)
        or target._ndim < 1
        or target._ndim > 2
        or target._dims[target._ndim - 1] != width
        or not _is_contiguous(target)
    ):
        return False
    # Validate every item before the first write. Mixed types, subclasses
    # and special values retain the ordinary conversion and warning path.
    for i in range(width):
        if not PyFloat_CheckExact(values[i]):
            return False
        row[i] = PyFloat_AS_DOUBLE(values[i])
        if not _small_float_safe(row[i]):
            return False
    size = _array_size(target)
    if not size:
        return True
    out = <double*>target._storage.data + target._offset
    if width == 2:
        for i in range(0, size, 2):
            memcpy(out + i, row, 2 * sizeof(double))
    elif width == 3:
        for i in range(0, size, 3):
            memcpy(out + i, row, 3 * sizeof(double))
    else:
        for i in range(0, size, 4):
            memcpy(out + i, row, 4 * sizeof(double))
    return True


cdef inline bint _same_vector_assignment(
    nvarray target,
    Py_ssize_t offset,
    Py_ssize_t length,
    Py_ssize_t step,
    nvarray source,
) noexcept:
    # Python writes the result of a sliced augmented update back through
    # __setitem__. The key and write permission have already been checked.
    if (
        target._storage != source._storage
        or source._ndim != 1
        or source._offset != offset
        or source._dims[0] != length
        or source._steps[0] != step
        or source._storage.kind == BOOL
    ):
        return False
    # Contiguous self-copies use memmove. Strided float assignments must
    # retain the signaling-NaN side effect of the original conversion.
    return (
        length <= 1
        or step == 1
        or source._storage.kind == INT
        or not _assignment_has_signaling_nan(source)
    )


@cython.cdivision(True)
cdef bint _assignment_has_signaling_nan(nvarray source) noexcept:
    cdef Py_ssize_t last = source._ndim - 1, inner = source._dims[last]
    cdef Py_ssize_t rows = _array_size(source) // inner
    cdef Py_ssize_t axis, row, i, offset = source._offset, step = source._steps[last]
    cdef Py_ssize_t coordinates[4]
    cdef const double *data = <double*>source._storage.data
    cdef uint64_t magnitude, found = 0
    cdef uint64_t first = <uint64_t>0x7FF0000000000001
    cdef uint64_t span = <uint64_t>0x0007FFFFFFFFFFFE
    if not NVARRAY_IEEE_BINARY64 or sizeof(double) != sizeof(uint64_t):
        return True
    if last == 0 and step == 2:
        for i in range(inner):
            magnitude = _float_magnitude_bits(data[offset + 2 * i])
            found |= magnitude - first <= span
        return found != 0
    for axis in range(last):
        coordinates[axis] = 0
    for row in range(rows):
        for i in range(inner):
            magnitude = _float_magnitude_bits(data[offset + i * step])
            found |= magnitude - first <= span
        if found:
            return True
        if row + 1 < rows:
            offset = _next_strided_row(source, offset, coordinates, last)
    return False


@cython.cdivision(True)
cdef void _copy_disjoint_assignment(
    nvarray target,
    nvarray source,
    Py_ssize_t width,
    Py_ssize_t size,
    bint check_float_values=False,
) noexcept:
    cdef _BroadcastRows it
    cdef Py_ssize_t column, row, block, block_rows, block_count
    cdef Py_ssize_t inner_bytes, source_row_bytes, target_row_bytes
    cdef char *source_data = <char*>source._storage.data
    cdef char *target_data = <char*>target._storage.data
    cdef char *src
    cdef char *dst
    cdef volatile bint conversion_check
    _broadcast_rows_init(&it, source, target, target, size)
    if (
        not check_float_values
        and width == 8
        and it.ndim > 1
        and it.step_a == it.step_b == 1
    ):
        # Visit a whole block of packed rows before advancing the outer cursor.
        block = it.ndim - 2
        block_rows = it.dims[block]
        block_count = it.rows // block_rows
        inner_bytes = it.inner * 8
        source_row_bytes = it.a_steps[block] * 8
        target_row_bytes = it.b_steps[block] * 8
        it.ndim -= 1
        for row in range(block_count):
            src = source_data + it.ai * 8
            dst = target_data + it.bi * 8
            if inner_bytes == 8:
                for column in range(block_rows):
                    memcpy(
                        dst + column * target_row_bytes,
                        src + column * source_row_bytes,
                        8,
                    )
            elif inner_bytes == 16:
                for column in range(block_rows):
                    memcpy(
                        dst + column * target_row_bytes,
                        src + column * source_row_bytes,
                        16,
                    )
            elif inner_bytes == 24:
                for column in range(block_rows):
                    memcpy(
                        dst + column * target_row_bytes,
                        src + column * source_row_bytes,
                        24,
                    )
            elif inner_bytes == 32:
                for column in range(block_rows):
                    memcpy(
                        dst + column * target_row_bytes,
                        src + column * source_row_bytes,
                        32,
                    )
            else:
                for column in range(block_rows):
                    memcpy(
                        dst + column * target_row_bytes,
                        src + column * source_row_bytes,
                        inner_bytes,
                    )
            if row + 1 < block_count:
                _broadcast_rows_next(&it)
        return
    for row in range(it.rows):
        src = source_data + it.ai * width
        dst = target_data + it.bi * width
        if check_float_values:
            for column in range(it.inner):
                # Match the error-sentinel comparison in the original Python float conversion.
                conversion_check = (<double*>src)[column * it.step_a] == -1.0
                memcpy(dst + column * it.step_b * 8, src + column * it.step_a * 8, 8)
        elif width == 1:
            for column in range(it.inner):
                dst[column * it.step_b] = src[column * it.step_a] != 0
        elif it.step_b == 1:
            _copy_strided_bytes(src, dst, it.inner, it.step_a, 8)
        else:
            for column in range(it.inner):
                memcpy(dst + column * it.step_b * 8, src + column * it.step_a * 8, 8)
        if row + 1 < it.rows:
            _broadcast_rows_next(&it)


cdef inline bint _assign_full_3d_int_float(
    nvarray target, object key, object value
) except -1:
    cdef nvarray source
    cdef Py_ssize_t directions[3]
    cdef Py_ssize_t offset, plane, row_step, plane_step
    cdef nvarray_assignment_cast cast
    cdef const int64_t *src
    cdef double *dst
    if type(value) is not nvarray:
        return False
    source = <nvarray>value
    if (
        source._ndim != 3
        or source._storage.kind != INT
        or source._dims[0] != target._dims[0]
        or source._dims[1] != target._dims[1]
        or source._dims[2] != target._dims[2]
        or source._steps[2] != 1
        or target._steps[2] != 1
        or not nvarray_full_slice_directions(key, directions)
    ):
        return False
    if not target._dims[0] or not target._dims[1] or not target._dims[2]:
        return True
    if _strided_storage_overlaps_output(source, target, _array_size(target)):
        return False
    offset = target._offset
    if directions[0] == -1:
        offset += (target._dims[0] - 1) * target._steps[0]
    if directions[1] == -1:
        offset += (target._dims[1] - 1) * target._steps[1]
    plane_step = target._steps[0] * directions[0]
    row_step = target._steps[1] * directions[1]
    src = <const int64_t*>source._storage.data + source._offset
    dst = <double*>target._storage.data + offset
    cast.begin()
    for plane in range(target._dims[0]):
        cast.assign_rows(
            src + plane * source._steps[0],
            dst + plane * plane_step,
            target._dims[1],
            target._dims[2],
            source._steps[1],
            row_step,
        )
    return True


cdef bint _assign_simple_2d_slices(
    nvarray target, tuple key, object value, Py_ssize_t *steps
) except -1:
    cdef nvarray other
    cdef Py_ssize_t start0, length0, start1, length1
    if not isinstance(value, nvarray):
        return False
    other = value
    if (
        other._ndim != 2
        or target._storage.kind != other._storage.kind
        or target._storage == other._storage
        or target._storage.has_buffer
        or other._storage.has_buffer
    ):
        return False
    length0 = nvarray_exact_slice_extent(key[0], target._dims[0], steps[0], &start0)
    if length0 < 0:
        return False
    length1 = nvarray_exact_slice_extent(key[1], target._dims[1], steps[1], &start1)
    if length0 != other._dims[0] or length1 != other._dims[1]:
        return False
    if length0 and length1:
        _copy_disjoint_2d(
            target._storage.data,
            target._offset + start0 * target._steps[0] + start1 * target._steps[1],
            length0,
            length1,
            steps[0] * target._steps[0],
            steps[1] * target._steps[1],
            other,
            _itemsize(target._storage.kind),
        )
    return True


cdef nvarray _slice_view_2d(nvarray source, object first, object second):
    cdef Py_ssize_t start0, stop0, step0, length0, start1, stop1, step1, length1
    PySlice_GetIndicesEx(first, source._dims[0], &start0, &stop0, &step0, &length0)
    PySlice_GetIndicesEx(second, source._dims[1], &start1, &stop1, &step1, &length1)
    return _view(
        source,
        (length0, length1),
        (source._steps[0] * step0, source._steps[1] * step1),
        source._offset + start0 * source._steps[0] + start1 * source._steps[1],
    )


cdef nvarray _view(nvarray source, tuple shape, tuple strides, Py_ssize_t offset):
    cdef nvarray result = nvarray.__new__(nvarray)
    result._share_storage(source)
    _set_view_layout(result, shape, strides, offset)
    return result


cdef nvarray _external_view(
    _Storage storage, tuple shape, tuple strides, Py_ssize_t offset
):
    cdef nvarray result = nvarray.__new__(nvarray)
    result._use_external_storage(storage)
    _set_view_layout(result, shape, strides, offset)
    return result


cdef inline int _set_view_layout(
    nvarray result, tuple shape, tuple strides, Py_ssize_t offset
) except -1:
    result._shape = shape
    result._strides = strides
    if len(shape) == 1:
        result._ndim = 1
        result._dims[0] = shape[0]
        result._steps[0] = strides[0]
    elif len(shape) == 2:
        result._ndim = 2
        result._dims[0] = shape[0]
        result._dims[1] = shape[1]
        result._steps[0] = strides[0]
        result._steps[1] = strides[1]
    else:
        result._set_layout()
    result._offset = offset
    return 0


cdef nvarray _view_1d_same(nvarray source):
    cdef nvarray result = nvarray.__new__(nvarray)
    result._share_storage(source)
    result._shape = source._shape
    result._strides = source._strides
    result._ndim = 1
    result._dims[0] = source._dims[0]
    result._steps[0] = source._steps[0]
    result._offset = source._offset
    return result


cdef inline tuple _indexed_child_layout(nvarray source):
    cdef object cached = source._owner_or_child_layout
    if type(cached) is tuple:
        return <tuple>cached
    cdef tuple layout = (
        source._shape[1:],
        (1,) if source._ndim == 2 and source._steps[1] == 1 else source._strides[1:],
        cached,
    )
    source._owner_or_child_layout = layout
    return layout


cdef inline tuple _indexed_contiguous_row_shape(nvarray source):
    if source._storage_pin.backing == NULL:
        return _indexed_child_layout(source)[0]
    cdef object shape = source._owner_or_child_layout
    if shape is None:
        shape = source._shape[1:]
        source._owner_or_child_layout = shape
    return <tuple>shape


cdef nvarray _row_view(nvarray source, Py_ssize_t offset):
    cdef nvarray result = nvarray.__new__(nvarray)
    cdef tuple child_layout = None
    result._share_storage(source)
    if source._dims[1] == 2:
        result._shape = (2,)
    elif source._dims[1] == 3:
        result._shape = (3,)
    elif source._steps[1] == 1:
        result._shape = _indexed_contiguous_row_shape(source)
    else:
        child_layout = _indexed_child_layout(source)
        result._shape = child_layout[0]
    if source._steps[1] == 1:
        result._strides = (1,)
    else:
        if child_layout is None:
            child_layout = _indexed_child_layout(source)
        result._strides = child_layout[1]
    result._ndim = 1
    result._dims[0] = source._dims[1]
    result._steps[0] = source._steps[1]
    result._offset = offset
    return result


@cython.freelist(8)
cdef class _QArrayIterator:
    cdef nvarray source
    cdef tuple parent_shape, parent_strides, shape, strides
    cdef Py_ssize_t index, step

    def __init__(self, nvarray source, bint reverse):
        self.source = source
        self.parent_shape = source._shape
        self.parent_strides = source._strides
        self.shape = source._shape[1:]
        self.strides = source._strides[1:]
        self.step = -1 if reverse else 1
        self.index = source._dims[0] - 1 if reverse else 0

    def __iter__(self):
        return self

    def __next__(self):
        cdef nvarray source = self.source
        cdef object result
        if source is None or self.index < 0 or self.index >= source._dims[0]:
            self.source = None
            raise StopIteration
        if source._ndim == 1:
            if source._storage.kind == INT:
                result = (<int64_t*>source._storage.data)[
                    source._offset + self.index * source._steps[0]
                ]
            else:
                result = source._get(source._offset + self.index * source._steps[0])
            self.index += self.step
            return result
        if (
            source._shape is not self.parent_shape
            or source._strides is not self.parent_strides
        ):
            self.parent_shape = source._shape
            self.parent_strides = source._strides
            self.shape = source._shape[1:]
            self.strides = source._strides[1:]
        if len(self.shape) == 0:
            result = source._get(source._offset + self.index * source._steps[0])
        else:
            result = _view(
                source,
                self.shape,
                self.strides,
                source._offset + self.index * source._steps[0],
            )
        self.index += self.step
        return result

    @cython.binding(False)
    def __length_hint__(self):
        cdef nvarray source = self.source
        if source is None or self.index < 0 or self.index >= source._dims[0]:
            return 0
        return self.index + 1 if self.step < 0 else source._dims[0] - self.index


cdef _QArrayIterator _new_array_iterator(nvarray source, bint reverse):
    cdef _QArrayIterator result = _QArrayIterator.__new__(_QArrayIterator)
    result.source = source
    if source._ndim != 1:
        result.parent_shape = source._shape
        result.parent_strides = source._strides
        result.shape = source._shape[1:]
        result.strides = source._strides[1:]
    result.step = -1 if reverse else 1
    result.index = source._dims[0] - 1 if reverse else 0
    return result


cdef class _ReverseSequence:
    cdef object source

    def __init__(self, source):
        self.source = source

    def __len__(self):
        return len(self.source)

    def __getitem__(self, index):
        return self.source[index]


cdef inline nvarray _new_vector(
    tuple shape, Py_ssize_t length, int dtype, bint zero_fill
):
    cdef nvarray result = nvarray.__new__(nvarray)
    cdef _StorageData *backing
    result._shape = shape
    result._strides = (1,)
    result._ndim = 1
    result._dims[0] = length
    result._steps[0] = 1
    backing = _new_owned_backing(length, dtype, zero_fill)
    result._storage_pin.backing = backing
    result._storage = backing
    return result


cdef inline nvarray _new_column_major_result(nvarray source, int dtype):
    cdef nvarray result = nvarray.__new__(nvarray)
    cdef Py_ssize_t strides[4]
    cdef Py_ssize_t axis, size = 1
    cdef Py_ssize_t width
    cdef _StorageData *backing
    if (
        source._ndim == 2
        and source._steps[0] == 1
        and source._steps[1] == source._dims[0]
    ):
        result._shape = source._shape
        result._strides = source._strides
        result._ndim = 2
        result._dims[0], result._dims[1] = source._dims[0], source._dims[1]
        result._steps[0], result._steps[1] = 1, source._dims[0]
        size = source._dims[0] * source._dims[1]
        width = _itemsize(dtype)
        if size > PY_SSIZE_T_MAX // width:
            raise OverflowError("array is too large")
        backing = nvarray_new_column_major_storage((size if size else 1) * width, dtype)
        if backing == NULL:
            raise MemoryError()
        result._storage_pin.backing = backing
        result._storage = backing
        return result
    for axis in range(source._ndim):
        strides[axis] = size
        size *= source._dims[axis]
    _set_view_layout(result, source._shape, _layout_tuple(strides, source._ndim), 0)
    result._allocate_owned_storage(size, dtype, False)
    return result


cdef nvarray _new_array(tuple shape, int dtype, bint zero_fill=True):
    cdef nvarray result
    cdef Py_ssize_t length
    if not shape:
        raise ValueError("arrays must have one to four dimensions")
    if len(shape) == 1:
        length = shape[0]
        if length < 0:
            length = _shape_size(shape)
        return _new_vector(shape, length, dtype, zero_fill)
    result = nvarray.__new__(nvarray)
    result._shape = shape
    if len(shape) == 2:
        result._ndim = 2
        result._dims[0] = shape[0]
        result._dims[1] = shape[1]
        result._steps[0] = result._dims[1]
        result._steps[1] = 1
        if result._dims[1] == 3:
            result._strides = (3, 1)
        elif result._dims[1] == 2:
            result._strides = (2, 1)
        elif result._dims[1] == 1:
            result._strides = (1, 1)
        else:
            result._strides = (result._dims[1], 1)
        if result._dims[0] < 0 or result._dims[1] < 0:
            length = _shape_size(shape)
        else:
            if result._dims[1] and result._dims[0] > PY_SSIZE_T_MAX // result._dims[1]:
                raise OverflowError("array is too large")
            length = result._dims[0] * result._dims[1]
    elif len(shape) == 3:
        result._ndim = 3
        result._dims[0] = shape[0]
        result._dims[1] = shape[1]
        result._dims[2] = shape[2]
        if result._dims[0] < 0 or result._dims[1] < 0 or result._dims[2] < 0:
            raise ValueError("negative dimensions are not allowed")
        result._steps[2] = 1
        if result._dims[2] and result._steps[2] > PY_SSIZE_T_MAX // result._dims[2]:
            raise OverflowError("array is too large")
        result._steps[1] = result._dims[2] * result._steps[2]
        if result._dims[1] and result._steps[1] > PY_SSIZE_T_MAX // result._dims[1]:
            raise OverflowError("array is too large")
        result._steps[0] = result._dims[1] * result._steps[1]
        length = result._dims[0]
        if result._dims[1] and length > PY_SSIZE_T_MAX // result._dims[1]:
            raise OverflowError("array is too large")
        length *= result._dims[1]
        if result._dims[2] and length > PY_SSIZE_T_MAX // result._dims[2]:
            raise OverflowError("array is too large")
        length *= result._dims[2]
        result._strides = (result._steps[0], result._steps[1], result._steps[2])
    elif len(shape) == 4:
        result._ndim = 4
        result._dims[0] = shape[0]
        result._dims[1] = shape[1]
        result._dims[2] = shape[2]
        result._dims[3] = shape[3]
        if (
            result._dims[0] < 0
            or result._dims[1] < 0
            or result._dims[2] < 0
            or result._dims[3] < 0
        ):
            raise ValueError("negative dimensions are not allowed")
        result._steps[3] = 1
        if result._dims[3] and result._steps[3] > PY_SSIZE_T_MAX // result._dims[3]:
            raise OverflowError("array is too large")
        result._steps[2] = result._dims[3] * result._steps[3]
        if result._dims[2] and result._steps[2] > PY_SSIZE_T_MAX // result._dims[2]:
            raise OverflowError("array is too large")
        result._steps[1] = result._dims[2] * result._steps[2]
        if result._dims[1] and result._steps[1] > PY_SSIZE_T_MAX // result._dims[1]:
            raise OverflowError("array is too large")
        result._steps[0] = result._dims[1] * result._steps[1]
        length = result._dims[0]
        if result._dims[1] and length > PY_SSIZE_T_MAX // result._dims[1]:
            raise OverflowError("array is too large")
        length *= result._dims[1]
        if result._dims[2] and length > PY_SSIZE_T_MAX // result._dims[2]:
            raise OverflowError("array is too large")
        length *= result._dims[2]
        if result._dims[3] and length > PY_SSIZE_T_MAX // result._dims[3]:
            raise OverflowError("array is too large")
        length *= result._dims[3]
        result._strides = (
            result._steps[0],
            result._steps[1],
            result._steps[2],
            result._steps[3],
        )
    else:
        result._strides = _contiguous_strides(shape)
        result._set_layout()
        length = _shape_size(shape)
    result._offset = 0
    result._allocate_owned_storage(length, dtype, zero_fill)
    return result


cdef object _to_list(nvarray value, Py_ssize_t offset, Py_ssize_t axis, bint tuples):
    cdef Py_ssize_t i, n, step
    cdef list result
    cdef object child
    if value._ndim == 2 and axis == 0:
        return nvarray_rows_to_python(
            value._storage.data,
            offset,
            value._dims[0],
            value._dims[1],
            value._steps[0],
            value._steps[1],
            value._storage.kind,
            tuples,
        )
    if axis == len(value._shape):
        return value._get(offset)
    if axis == value._ndim - 1:
        return nvarray_sequence_to_python(
            value._storage.data,
            offset,
            value._dims[axis],
            value._steps[axis],
            value._storage.kind,
            tuples,
        )
    n = value._dims[axis]
    step = value._steps[axis]
    result = PyList_New(n)
    for i in range(n):
        child = _to_list(value, offset + i * step, axis + 1, tuples)
        Py_INCREF(child)
        _PyList_SET_ITEM(<PyObject*>result, i, <PyObject*>child)
    return result


cdef inline Py_ssize_t _array_size(nvarray value) noexcept:
    # Shapes were validated at creation; cached dimensions cannot overflow.
    if value._ndim == 1:
        return value._dims[0]
    if value._ndim == 2:
        return value._dims[0] * value._dims[1]
    if value._ndim == 3:
        return value._dims[0] * value._dims[1] * value._dims[2]
    return value._dims[0] * value._dims[1] * value._dims[2] * value._dims[3]
