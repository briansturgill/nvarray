from libc.stdint cimport uint8_t


cdef extern from *:
    """
    #ifdef __linux__
    #include <sys/mman.h>
    #endif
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
#ifdef __linux__
            // Pages of 2 MB, as NumPy asks for. Millions of numbers are written far sooner.
            if (total >= size_t(1) << 22) {
                const uintptr_t start = (reinterpret_cast<uintptr_t>(block) + 4095) & ~uintptr_t(4095);
                madvise(reinterpret_cast<void *>(start), reinterpret_cast<uintptr_t>(block) + total - start, MADV_HUGEPAGE);
            }
#endif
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
        memcpy(target, source, bytes);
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


cdef inline int _width_shift(Py_ssize_t width) noexcept:
    # For shifting by, as elements are 1 or 8 bytes. Dividing takes far longer.
    return 3 if width == 8 else 0


cdef struct _ExportedBuffer:
    PyObject *storage
    _StorageData *backing
    Py_ssize_t shape[4]
    Py_ssize_t strides[4]


cdef extern from *:
    """
    // A NumPy array that is read without a buffer is held by the buffer it would have.
    static inline void nvarray_hold_owner(Py_buffer *view, PyObject *owner) noexcept {
        view->obj = Py_NewRef(owner);
        view->len = -1;
    }

    static inline void nvarray_drop_owner(Py_buffer *view) noexcept { Py_CLEAR(view->obj); }
    """
    void nvarray_hold_owner(Py_buffer *view, object owner) noexcept
    void nvarray_drop_owner(Py_buffer *view)


@cython.freelist(8)
@cython.final
cdef class _Storage:
    cdef _StorageData backing
    cdef Py_buffer buffer

    def __dealloc__(self):
        if self.buffer.len < 0:
            nvarray_drop_owner(&self.buffer)
        elif self.backing.has_buffer:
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

    Other libraries can use an array without a copy. It has Python's buffer
    protocol (NumPy, SciPy, Manifold, memoryview), `__array_interface__`
    (Pillow), `__array__` (pandas, shapely), and `__dlpack__` (PyTorch, JAX).
    They all keep its strides and tell whether it is read-only. Only
    `__array__` needs NumPy. `asarray` reads what other libraries offer.

    From protocol 5 on, pickle can keep a writable array's storage apart
    from the pickle, with `buffer_callback` and `buffers`, and then nothing is
    copied unless the array has gaps.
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
        cdef Py_ssize_t i, width, size, most
        cdef bint readonly, c_contiguous, f_contiguous
        cdef object owner
        if self._storage == NULL:
            raise BufferError("array has no storage")
        width = _itemsize(self._storage.kind)
        size = _array_size(self)
        most = PY_SSIZE_T_MAX >> _width_shift(width)
        if size > most:
            raise BufferError("array is too large to export")
        readonly = self._storage.readonly
        if readonly and (flags & PyBUF_WRITABLE):
            raise BufferError("array buffer is read-only")
        export = <_ExportedBuffer*>PyMem_Malloc(sizeof(_ExportedBuffer))
        if export == NULL:
            raise MemoryError()
        for i in range(self._ndim):
            if self._steps[i] > most or self._steps[i] < -most - 1:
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
    def __array_interface__(self):
        """The address, shape and dtype for libraries that read arrays by these."""
        if self._storage == NULL:
            raise AttributeError("array has no storage")
        return {
            "version": 3,
            "shape": self._shape,
            "typestr": _interface_types[self._storage.kind],
            "data": (
                <uintptr_t>self._storage.data + self._offset * _itemsize(
                    self._storage.kind
                ),
                self._storage.readonly,
            ),
            "strides": None if _is_contiguous(self) else self.strides,
        }

    def __array__(self, dtype=None, copy=None):
        """Return a NumPy array, sharing storage unless a copy is needed or asked for."""
        import numpy

        return numpy.array(memoryview(self), dtype=dtype, copy=copy)

    def __dlpack__(self, *, stream=None, max_version=None, dl_device=None, copy=None):
        """Return a DLPack capsule, for libraries such as PyTorch and JAX."""
        if self._storage == NULL:
            raise BufferError("array has no storage")
        return _dlpack_capsule(self, stream, max_version, dl_device, copy)

    def __dlpack_device__(self):
        """Return DLPack's type and number of the CPU."""
        return 1, 0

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

    cdef inline object _get(self, Py_ssize_t offset):
        if self._storage.kind == FLOAT:
            return (<double*>self._storage.data)[offset]
        if self._storage.kind == INT:
            return (<int64_t*>self._storage.data)[offset]
        return (<unsigned char*>self._storage.data)[offset] != 0

    cdef void _set(self, Py_ssize_t offset, object value) except *:
        cdef long long integer
        if not _is_number(value):
            _refuse_foreign(value)
        if self._storage.kind == FLOAT:
            (<double*>self._storage.data)[offset] = PyFloat_AsDouble(value)
        elif self._storage.kind == INT:
            integer = PyLong_AsLongLong(int(value))
            (<int64_t*>self._storage.data)[offset] = integer
        else:
            (<unsigned char*>self._storage.data)[offset] = bool(value)

    cdef inline Py_ssize_t _scalar_offset(self, object key) except? -1:
        cdef Py_ssize_t index = _checked_scalar_index(key, self._dims[0])
        return self._offset + index * self._steps[0]

    cdef inline void _set_scalar(self, Py_ssize_t offset, object value) except *:
        if self._storage.kind == FLOAT and PyFloat_CheckExact(value):
            (<double*>self._storage.data)[offset] = PyFloat_AS_DOUBLE(value)
            return
        self._set(offset, value)

    cdef inline void _store_scalar(self, Py_ssize_t offset, object value) except *:
        # From outside, where bools and numbers don't mix.
        if self._storage.kind == FLOAT and PyFloat_CheckExact(value):
            (<double*>self._storage.data)[offset] = PyFloat_AS_DOUBLE(value)
            return
        if type(value) is int and self._storage.kind != BOOL:
            if self._storage.kind == INT:
                (<int64_t*>self._storage.data)[offset] = PyLong_AsLongLong(value)
            else:
                (<double*>self._storage.data)[offset] = PyLong_AsDouble(value)
            return
        if PyBool_Check(value) != (self._storage.kind == BOOL):
            _refuse_odd(self._storage.kind, value)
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
            matches = _as_array(_compare(self, value, 2))
            size = _array_size(matches)
            return bool(
                size
                and _contains_strided_value(
                    <unsigned char*>matches._storage.data,
                    matches,
                    size, <unsigned char>1,
                )
            )
        if type(value) is not str:
            _refuse_foreign(value)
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
        if type(key) is int:
            if self._ndim == 1:
                return self._get(self._scalar_offset(key))
            if self._ndim == 2:
                return _row_view(self, self._scalar_offset(key))
        elif self._ndim == 2:
            offset = self._offset
            if nvarray_quick_pair(key, self._dims, self._steps, &offset):
                return self._get(offset)
        return self._select_any(key)

    cdef object _select_any(self, object key):
        # Everything but single numbers and rows. Apart, for what this needs would make
        # those slower.
        cdef Py_ssize_t offset
        cdef _BasicIndex basic
        cdef tuple child_layout
        cdef object selected
        if type(key) is nvarray:
            return _gather(self, key)
        if nvarray_quick_index(
            key, self._dims, self._steps, self._ndim, self._offset, &basic
        ):
            if basic.ndim == 0:
                return self._get(basic.offset)
            return _basic_index_view(self, &basic)
        if self._ndim > 1 and type(key) is int:
            offset = self._scalar_offset(key)
            child_layout = _indexed_child_layout(self)
            return _view(self, child_layout[0], child_layout[1], offset)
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
        cdef int kind
        if self._storage.readonly:
            self._require_writable()
        if self._ndim == 1 and type(key) is int:
            offset = self._scalar_offset(key)
            kind = self._storage.kind
            if kind == FLOAT and PyFloat_CheckExact(value):
                (<double*>self._storage.data)[offset] = PyFloat_AS_DOUBLE(value)
            elif kind == INT and type(value) is int:
                (<int64_t*>self._storage.data)[offset] = <int64_t>value
            elif kind == BOOL and PyBool_Check(value):
                (<unsigned char*>self._storage.data)[offset] = value is True
            else:
                self._store_scalar(offset, value)
            return
        if self._ndim == 2:
            offset = self._offset
            if nvarray_quick_pair(key, self._dims, self._steps, &offset):
                self._store_scalar(offset, value)
                return
        self._store_any(key, value)

    cdef int _store_any(self, object key, object value) except -1:
        cdef _BasicIndex basic
        if type(key) is int:
            basic.offset = self._scalar_offset(key)
            basic.ndim = self._ndim - 1
            memcpy(basic.dims, self._dims + 1, basic.ndim * sizeof(Py_ssize_t))
            memcpy(basic.steps, self._steps + 1, basic.ndim * sizeof(Py_ssize_t))
            _assign_layout(self, &basic, value)
            return 0
        if type(key) is not nvarray and (
            nvarray_quick_index(
                key, self._dims, self._steps, self._ndim, self._offset, &basic
            )
            or _basic_index(self, key, &basic)
        ):
            if basic.ndim == 0:
                self._store_scalar(basic.offset, value)
            else:
                _assign_layout(self, &basic, value)
            return 0
        if isinstance(key, (list, nvarray)) or _has_advanced_index(key):
            _scatter(self, key, value)
            return 0
        cdef object selected = self._select(key)
        if isinstance(selected, nvarray):
            (<nvarray>selected)._assign(value)
        else:
            self._store_scalar(selected, value)
        return 0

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
                _check_limits(part)
                start, stop, step = part.indices(dim)
                if ndim < 4:
                    shape[ndim] = len(range(start, stop, step))
                    strides[ndim] = stride * step
                ndim += 1
                offset += start * stride
            else:
                if isinstance(part, bool):
                    raise IndexError("scalar Boolean indices are not supported")
                index = _whole(part)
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
        cdef _BasicIndex layout
        self._require_writable()
        _whole_layout(self, &layout)
        _assign_layout(self, &layout, value)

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
    @cython.embedsignature(True)
    @cython.embedsignature.format("clinic")
    def totuples(self):
        """Convert elements to nested Python tuples.

        Return nested tuples with Python scalar leaves. A one-dimensional array
        becomes one tuple, about twice as fast as ``tuple(array)`` makes it. The
        result can be a dictionary key.
        """
        return _to_tuples(self, self._offset, 0)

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
        if not PyBool_Check(copy):
            raise TypeError("copy must be True or False")
        if copy is False and self._storage.kind == kind:
            return self
        return self._cast_elements(kind)

    cdef nvarray _cast_elements(self, int kind):
        cdef bint lost = False
        cdef nvarray result
        if self._storage.kind == kind:
            return _copy_array(self)
        result = _converted(self, kind, &lost)
        if lost:
            warnings.warn(
                "invalid value encountered in cast", RuntimeWarning, stacklevel=2
            )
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
                _whole(value)
            raise ValueError("arrays support at most four dimensions")
        for i in range(ndim):
            dims[i] = _whole(shape[i])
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

    def sum(self, *, axis=None, dtype=None, out=None, keepdims=False):
        """Sum elements along specified axes.

        Sum elements over axes with optional dtype and output.

        `keepdims=True` retains reduced axes as dimensions of length one.
        `axis=None` reduces the entire array. An integer or tuple selects axes.
        """
        return _sum(self, axis, _keeps(keepdims), dtype, out, False)

    def min(self, *, axis=None, out=None, keepdims=False):
        """Find minimum values along an axis.

        Return the minimum over one axis or the entire array.

        `out` reuses a writable destination with the exact result shape.

        `keepdims=True` retains reduced axes as dimensions of length one.
        `axis=None` reduces the entire array. An integer selects one axis.
        """
        return _extreme(self, axis, _keeps(keepdims), out, nvarray_fold_minimum)

    def max(self, *, axis=None, out=None, keepdims=False):
        """Find maximum values along an axis.

        Return the maximum over one axis or the entire array.

        `out` reuses a writable destination with the exact result shape.

        `keepdims=True` retains reduced axes as dimensions of length one.
        `axis=None` reduces the entire array. An integer selects one axis.
        """
        return _extreme(self, axis, _keeps(keepdims), out, nvarray_fold_maximum)

    def all(self, *, axis=None, out=None, keepdims=False):
        """Test whether all elements are true.

        Test whether all elements are true over an axis or the entire array.

        `out` reuses a writable destination with the exact result shape.

        `keepdims=True` retains reduced axes as dimensions of length one.
        `axis=None` reduces the entire array. An integer selects one axis.
        """
        return _truth(self, axis, _keeps(keepdims), out, nvarray_fold_all)

    def any(self, *, axis=None, out=None, keepdims=False):
        """Test whether any element is true.

        Test whether any element is true over an axis or the entire array.

        `out` reuses a writable destination with the exact result shape.

        `keepdims=True` retains reduced axes as dimensions of length one.
        `axis=None` reduces the entire array. An integer selects one axis.
        """
        return _truth(self, axis, _keeps(keepdims), out, nvarray_fold_any)

    def mean(self, *, axis=None, dtype=None, out=None, keepdims=False):
        """Compute arithmetic means.

        Return means over axes with optional dtype and output.

        `keepdims=True` retains reduced axes as dimensions of length one.
        `axis=None` reduces the entire array. An integer or tuple selects axes.
        """
        return _sum(self, axis, _keeps(keepdims), dtype, out, True)

    def prod(self, *, axis=None, dtype=None, out=None, keepdims=False):
        """Compute products along an axis.

        Multiply elements over one axis or the entire array.

        Supply dtype to select the accumulation and result type.
        `out` reuses a writable destination with the exact result shape.

        `keepdims=True` retains reduced axes as dimensions of length one.
        `axis=None` reduces the entire array. An integer selects one axis.
        """
        return _product(self, axis, _keeps(keepdims), dtype, out)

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
        return _calculate(a, b, nvarray_add)

    def __radd__(self, other):
        """Add elements with a left operand."""
        return _calculate(other, self, nvarray_add)

    def __sub__(a, b):
        """Subtract elements with broadcasting."""
        return _calculate(a, b, nvarray_subtract)

    def __rsub__(self, other):
        """Subtract from a left operand."""
        return _calculate(other, self, nvarray_subtract)

    def __mul__(a, b):
        """Multiply elements with broadcasting."""
        return _calculate(a, b, nvarray_multiply)

    def __rmul__(self, other):
        """Multiply elements with a left operand."""
        return _calculate(other, self, nvarray_multiply)

    def __truediv__(a, b):
        """Divide elements with broadcasting."""
        return _calculate(a, b, nvarray_divide)

    def __rtruediv__(self, other):
        """Divide a left operand by these elements."""
        return _calculate(other, self, nvarray_divide)

    def __floordiv__(a, b):
        """Floor-divide elements with broadcasting."""
        return _calculate(a, b, nvarray_floor_divide)

    def __rfloordiv__(self, other):
        """Floor-divide a left operand by these elements."""
        return _calculate(other, self, nvarray_floor_divide)

    def __mod__(a, b):
        """Compute elementwise remainders."""
        return _calculate(a, b, nvarray_remainder)

    def __rmod__(self, other):
        """Compute remainders from a left operand."""
        return _calculate(other, self, nvarray_remainder)

    def __pow__(a, b, modulo):
        cdef nvarray_vector_math_scope mode
        _snapshot_vector_math(mode)
        if modulo is not None:
            raise TypeError("modular array exponentiation is not supported")
        return _power(a, b)

    def __rpow__(self, other):
        cdef nvarray_vector_math_scope mode
        _snapshot_vector_math(mode)
        return _power(other, self)

    def __and__(a, b):
        """Compute elementwise bitwise AND."""
        return _calculate(a, b, nvarray_and)

    def __rand__(self, other):
        """Compute bitwise AND with a left operand."""
        return _calculate(other, self, nvarray_and)

    def __or__(a, b):
        """Compute elementwise bitwise OR."""
        return _calculate(a, b, nvarray_or)

    def __ror__(self, other):
        """Compute bitwise OR with a left operand."""
        return _calculate(other, self, nvarray_or)

    def __xor__(a, b):
        """Compute elementwise bitwise XOR."""
        return _calculate(a, b, nvarray_xor)

    def __rxor__(self, other):
        """Compute bitwise XOR with a left operand."""
        return _calculate(other, self, nvarray_xor)

    def __lshift__(a, b):
        """Shift element bits left."""
        return _calculate(a, b, nvarray_shift_left)

    def __rlshift__(self, other):
        """Shift a left operand by these elements."""
        return _calculate(other, self, nvarray_shift_left)

    def __rshift__(a, b):
        """Shift element bits right."""
        return _calculate(a, b, nvarray_shift_right)

    def __rrshift__(self, other):
        """Shift a left operand right by these elements."""
        return _calculate(other, self, nvarray_shift_right)

    def __divmod__(a, b):
        """Compute floor quotients and remainders."""
        return divmod(a, b)

    def __rdivmod__(self, other):
        """Compute reflected quotients and remainders."""
        return divmod(other, self)

    def __richcmp__(a, b, int op):
        return _compare(a, b, op)

    def __neg__(self):
        """Negate every element."""
        return _single(self, nvarray_negative)

    def __pos__(self):
        """Return an elementwise positive copy."""
        return _single(self, nvarray_positive)

    def __abs__(self):
        """Return elementwise absolute values."""
        return _single(self, nvarray_absolute)

    def __invert__(self):
        """Invert integer bits or Boolean elements."""
        return _single(self, nvarray_invert)

    def __iadd__(self, value):
        if not self._storage.readonly and _change_few(self, value, nvarray_add):
            return self
        self._require_writable()
        return _calculate_inplace(self, value, nvarray_add)

    def __isub__(self, value):
        if not self._storage.readonly and _change_few(self, value, nvarray_subtract):
            return self
        self._require_writable()
        return _calculate_inplace(self, value, nvarray_subtract)

    def __imul__(self, value):
        if not self._storage.readonly and _change_few(self, value, nvarray_multiply):
            return self
        self._require_writable()
        return _calculate_inplace(self, value, nvarray_multiply)

    def __itruediv__(self, value):
        if not self._storage.readonly and _change_few(self, value, nvarray_divide):
            return self
        self._require_writable()
        if self._storage.kind == INT:
            raise TypeError("in-place division requires a float array")
        return _calculate_inplace(self, value, nvarray_divide)

    def __ifloordiv__(self, value):
        self._require_writable()
        return _calculate_inplace(self, value, nvarray_floor_divide)

    def __imod__(self, value):
        self._require_writable()
        return _calculate_inplace(self, value, nvarray_remainder)

    def __ipow__(self, value):
        cdef nvarray_vector_math_scope mode
        self._require_writable()
        _snapshot_vector_math(mode)
        return _calculate_inplace(self, value, nvarray_power)

    def __iand__(self, value):
        self._require_writable()
        return _calculate_inplace(self, value, nvarray_and)

    def __ior__(self, value):
        self._require_writable()
        return _calculate_inplace(self, value, nvarray_or)

    def __ixor__(self, value):
        self._require_writable()
        return _calculate_inplace(self, value, nvarray_xor)

    def __ilshift__(self, value):
        self._require_writable()
        return _calculate_inplace(self, value, nvarray_shift_left)

    def __irshift__(self, value):
        self._require_writable()
        return _calculate_inplace(self, value, nvarray_shift_right)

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
        return matmul(a, b)

    def __rmatmul__(self, other):
        """Compute a product with a left operand."""
        return matmul(other, self)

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
        cdef nvarray source = self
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
        if not c_order and order == "F" and self._ndim > 1:
            if size and type(self) is nvarray and _has_fortran_layout(self):
                if size > PY_SSIZE_T_MAX // width:
                    raise OverflowError("array is too large")
                return PyBytes_FromStringAndSize(
                    <char*>self._storage.data + self._offset * width,
                    size * width,
                )
            if type(self) is not nvarray:
                return self.transpose().tobytes(order="C")
            source = self.transpose()
        if size == 0:
            return b""
        if size > PY_SSIZE_T_MAX // width:
            raise OverflowError("array is too large")
        if _is_contiguous(source):
            return PyBytes_FromStringAndSize(
                <char*>source._storage.data + source._offset * width,
                size * width,
            )
        result = PyBytes_FromStringAndSize(NULL, size * width)
        _pack(source, PyBytes_AS_STRING(result))
        return result

    def __reduce_ex__(self, protocol):
        """Serialize an array, offering its storage to pickle from protocol 5 on."""
        cdef tuple parts
        if (
            type(self).__reduce__ is not nvarray.__reduce__
            or protocol < 5
            or self._storage.readonly
            or (self._storage.kind == FLOAT and not NVARRAY_IEEE_BINARY64)
        ):
            return self.__reduce__()
        parts = (
            self._shape,
            _dtype_names[self._storage.kind],
            _pickle_buffer()(self if _is_contiguous(self) else _copy_array(self)),
            sys.byteorder,
        )
        if type(self) is nvarray:
            return _restore_pickled_buffer, parts
        return (
            _restore_pickled_subclass,
            (type(self), _restore_pickled_buffer, parts),
            self.__getstate__(),
        )

    def __reduce__(self):
        """Serialize an array for pickle reconstruction."""
        cdef Py_ssize_t size, i
        cdef tuple values, args
        cdef object value, dtype, restore
        if self._storage.kind == FLOAT and not NVARRAY_IEEE_BINARY64:
            size = _array_size(self)
            values = PyTuple_New(size)
            for i in range(size):
                value = self._get(self._linear_offset(i))
                Py_INCREF(value)
                _PyTuple_SET_ITEM(<PyObject*>values, i, <PyObject*>value)
            restore = _restore_pickled_array
            args = (self._shape, float, values)
        else:
            # The reader accepts both these names and the older builtin type objects.
            dtype = _dtype_names[self._storage.kind]
            restore = _restore_pickled_buffer
            args = (self._shape, dtype, self.tobytes(), sys.byteorder)
        if type(self) is nvarray:
            return restore, args
        # A subclass also keeps its class and any attributes added to it.
        return (
            _restore_pickled_subclass,
            (type(self), restore, args),
            self.__getstate__(),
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


cdef tuple _dtype_names = ("float", "int", "bool")
cdef tuple _interface_types = (
    ("<" if sys.byteorder == "little" else ">") + "f8",
    ("<" if sys.byteorder == "little" else ">") + "i8",
    "|b1",
)
cdef object _pickle_buffer_type = None


cdef object _pickle_buffer():
    global _pickle_buffer_type
    if _pickle_buffer_type is None:
        from pickle import PickleBuffer

        _pickle_buffer_type = PickleBuffer
    return _pickle_buffer_type


def _restore_pickled_array(shape, dtype, values):
    return array(values, dtype=dtype).reshape(shape)


def _restore_pickled_subclass(subclass, restore, args):
    """Restore an array as a subclass, without calling its constructor."""
    cdef nvarray plain, result
    if not issubclass(subclass, nvarray):
        raise TypeError("pickled class must be a subclass of nvarray")
    plain = restore(*args)
    result = nvarray.__new__(subclass)
    result._share_storage(plain)
    _set_view_layout(result, plain._shape, plain._strides, plain._offset)
    return result


cdef bint _only_zeros_and_ones(nvarray vector) noexcept:
    cdef const unsigned char *data = <const unsigned char*>_first_element(vector)
    cdef unsigned char seen = 0
    cdef Py_ssize_t i
    for i in range(vector._dims[0]):
        seen |= data[i]
    return seen <= 1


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
        if not PyObject_CheckBuffer(data):
            raise TypeError("pickle data must be bytes")
        data = memoryview(data)
        if data.nbytes:
            data = data.cast("B")
    if byteorder not in ("little", "big"):
        raise ValueError("invalid pickle byte order")
    width = _itemsize(kind)
    if size > PY_SSIZE_T_MAX // width:
        raise OverflowError("pickle array is too large")
    if len(data) != size * width:
        raise ValueError("pickle byte count does not match shape")
    if type(data) is not bytes:
        # Kept apart from the pickle, or read by it into storage that is ours alone.
        if size and byteorder == sys.byteorder:
            try:
                result = frombuffer(data, dtype=_dtype_object(kind))
            except ValueError:
                pass  # not aligned
            else:
                if kind == BOOL and not _only_zeros_and_ones(result):
                    result = result != False
                return (
                    result
                    if vector
                    else _view(result, dimensions, _contiguous_strides(dimensions), 0)
                )
        data = bytes(data)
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


cdef inline Py_ssize_t _checked_scalar_index(object key, Py_ssize_t dim) except -1:
    cdef Py_ssize_t index
    # The usual ints are read in place.
    if not nvarray_quick_int(key, &index):
        index = _whole(key)
    if index < 0:
        index += dim
    if index < 0 or index >= dim:
        raise IndexError("array index out of range")
    return index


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


cdef extern from *:
    """
    struct nvarray_basic_index { Py_ssize_t ndim, offset, dims[4], steps[4]; };

    // A plain int that isn't very large. False if it is anything else.
    static inline bool nvarray_quick_int(PyObject *part, Py_ssize_t *value) noexcept {
        if (!PyLong_CheckExact(part)) return false;
    #if PY_VERSION_HEX >= 0x030C0000
        if (!PyUnstable_Long_IsCompact(reinterpret_cast<PyLongObject *>(part))) return false;
        *value = PyUnstable_Long_CompactValue(reinterpret_cast<PyLongObject *>(part));
        return true;
    #else
        int overflow = 0;
        *value = Py_ssize_t(PyLong_AsLongLongAndOverflow(part, &overflow));
        return !overflow;
    #endif
    }

    // One within an axis.
    static inline bool nvarray_quick_place(PyObject *part, Py_ssize_t size, Py_ssize_t *place) noexcept {
        Py_ssize_t index;
        if (!nvarray_quick_int(part, &index)) return false;
        if (index < 0) index += size;
        *place = index;
        return index >= 0 && index < size;
    }

    // Two of them, for one element. `offset` changes only if that is so.
    static inline bool nvarray_quick_pair(PyObject *key, const Py_ssize_t *dims, const Py_ssize_t *steps,
                                          Py_ssize_t *offset) noexcept {
        Py_ssize_t row, column;
        if (!PyTuple_CheckExact(key) || PyTuple_GET_SIZE(key) != 2) return false;
        if (!nvarray_quick_place(PyTuple_GET_ITEM(key, 0), dims[0], &row)) return false;
        if (!nvarray_quick_place(PyTuple_GET_ITEM(key, 1), dims[1], &column)) return false;
        *offset += row * steps[0] + column * steps[1];
        return true;
    }

    // The usual slices: limits that are plain ints or left out, and a small step.
    static inline bool nvarray_quick_slice(PyObject *key, Py_ssize_t size, Py_ssize_t *start,
                                           Py_ssize_t *step, Py_ssize_t *length) noexcept {
        auto *parts = reinterpret_cast<PySliceObject *>(key);
        const auto read = [](PyObject *part, Py_ssize_t none, Py_ssize_t *value) {
            *value = none;
            return part == Py_None || nvarray_quick_int(part, value);
        };
        Py_ssize_t stop;
        if (!read(parts->step, 1, step) || !*step || *step < -4 || *step > 4) return false;
        const bool back = *step < 0;
        if (!read(parts->start, back ? PY_SSIZE_T_MAX : 0, start)) return false;
        if (!read(parts->stop, back ? PY_SSIZE_T_MIN : PY_SSIZE_T_MAX, &stop)) return false;
        if (*step == 1) {
            if (*start < 0) *start = *start + size < 0 ? 0 : *start + size;
            if (stop < 0) stop += size;
            if (*start > size) *start = size;
            if (stop > size) stop = size;
            *length = stop > *start ? stop - *start : 0;
        } else *length = PySlice_AdjustIndices(size, start, &stop, *step);
        return true;
    }

    // Slices and ints, one for each of the first axes. False for anything else, mistakes
    // too, which `_basic_index` and those after it see to.
    static inline bool nvarray_quick_index(PyObject *key, const Py_ssize_t *dims, const Py_ssize_t *steps,
                                           Py_ssize_t ndim, Py_ssize_t offset, nvarray_basic_index *out) noexcept {
        Py_ssize_t count = 1, axis = 0;
        const bool several = PyTuple_CheckExact(key);
        if (several) count = PyTuple_GET_SIZE(key);
        else if (!PySlice_Check(key)) return false;
        if (count > ndim) return false;
        out->ndim = 0;
        for (; axis < count; ++axis) {
            PyObject *part = several ? PyTuple_GET_ITEM(key, axis) : key;
            if (PySlice_Check(part)) {
                Py_ssize_t start, step, length;
                if (!nvarray_quick_slice(part, dims[axis], &start, &step, &length)) return false;
                offset += start * steps[axis];
                out->dims[out->ndim] = length;
                out->steps[out->ndim++] = steps[axis] * step;
            } else {
                Py_ssize_t place;
                if (!nvarray_quick_place(part, dims[axis], &place)) return false;
                offset += place * steps[axis];
            }
        }
        for (; axis < ndim; ++axis) {
            out->dims[out->ndim] = dims[axis];
            out->steps[out->ndim++] = steps[axis];
        }
        out->offset = offset;
        return true;
    }
    """

    ctypedef struct _BasicIndex "nvarray_basic_index":
        Py_ssize_t ndim
        Py_ssize_t offset
        Py_ssize_t dims[4]
        Py_ssize_t steps[4]

    bint nvarray_quick_int(object part, Py_ssize_t *value) noexcept
    bint nvarray_quick_pair(
        object key, const Py_ssize_t *dims, const Py_ssize_t *steps, Py_ssize_t *offset
    ) noexcept
    bint nvarray_quick_index(
        object key,
        const Py_ssize_t *dims,
        const Py_ssize_t *steps,
        Py_ssize_t ndim,
        Py_ssize_t offset,
        _BasicIndex *out,
    ) noexcept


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
    # Validate the key before reading it. The general selector refuses what isn't an int
    # and raises the errors.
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


cdef enum:
    _USUAL_ROWS = 64
    _USUAL_COLUMNS = 4


# The shapes and strides of small vectors and tables, made once: (row,) comes first,
# then (row, 1) and so on.
cdef PyObject *_usual_layouts[_USUAL_ROWS + 1][_USUAL_COLUMNS + 1]


cdef int _make_usual_layouts() except -1:
    cdef Py_ssize_t row, column
    cdef tuple layout
    for row in range(_USUAL_ROWS + 1):
        for column in range(_USUAL_COLUMNS + 1):
            if column:
                layout = (row, column)
            else:
                layout = (row,)
            Py_INCREF(layout)
            _usual_layouts[row][column] = <PyObject*>layout
    return 0


_make_usual_layouts()


cdef inline tuple _layout_tuple(const Py_ssize_t *values, Py_ssize_t ndim):
    if not ndim:
        return ()
    if 0 <= values[0] <= _USUAL_ROWS:
        if ndim == 1:
            return <tuple>_usual_layouts[values[0]][0]
        if ndim == 2 and 1 <= values[1] <= _USUAL_COLUMNS:
            return <tuple>_usual_layouts[values[0]][values[1]]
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
    cdef Py_ssize_t i
    cdef bint same_shape = layout.ndim == source._ndim, same_strides = same_shape
    for i in range(layout.ndim):
        result._dims[i] = layout.dims[i]
        result._steps[i] = layout.steps[i]
        same_shape &= layout.dims[i] == source._dims[i]
        same_strides &= layout.steps[i] == source._steps[i]
    result._share_storage(source)
    result._ndim = layout.ndim
    result._offset = layout.offset
    result._shape = (
        source._shape if same_shape else _layout_tuple(layout.dims, layout.ndim)
    )
    result._strides = (
        source._strides if same_strides else _layout_tuple(layout.steps, layout.ndim)
    )
    return result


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


cdef extern from *:
    """
    // True if only an iterator and the variable it was read into still hold a row.
    static inline bool nvarray_let_go(PyObject *value) noexcept {
    #if defined(Py_GIL_DISABLED) || defined(PYPY_VERSION)
        return false;
    #else
        return Py_REFCNT(value) == 2;
    #endif
    }
    """
    bint nvarray_let_go(object value) noexcept


@cython.freelist(8)
cdef class _QArrayIterator:
    cdef nvarray source
    # The last two rows. A loop lets go of a row once it has the next one, so that
    # the older can serve again. zip() does the same with its tuples.
    cdef nvarray older, newer
    cdef Py_ssize_t index, step

    def __init__(self, nvarray source, bint reverse):
        self.source = source
        self.step = -1 if reverse else 1
        self.index = source._dims[0] - 1 if reverse else 0

    def __iter__(self):
        return self

    def __next__(self):
        cdef nvarray source = self.source
        cdef Py_ssize_t index = self.index, offset
        if source is None or index < 0 or index >= source._dims[0]:
            self.source = self.older = self.newer = None
            raise StopIteration
        self.index = index + self.step
        offset = source._offset + index * source._steps[0]
        if source._ndim > 1:
            return self._row(source, offset)
        if source._storage.kind == FLOAT:
            return (<double*>source._storage.data)[offset]
        return source._get(offset)

    cdef nvarray _row(self, nvarray source, Py_ssize_t offset):
        cdef nvarray row = self.older, last = self.newer
        cdef Py_ssize_t axis
        # With the same storage, only calling __init__ could have changed anything else.
        if (
            row is None
            or not nvarray_let_go(<object>row)
            or row._storage != source._storage
        ):
            row = nvarray.__new__(nvarray)
            row._share_storage(source)
            if last is not None and last._storage == source._storage:
                row._shape = last._shape
                row._strides = last._strides
            else:
                row._shape = source._shape[1:]
                row._strides = source._strides[1:]
            row._ndim = source._ndim - 1
            for axis in range(row._ndim):
                row._dims[axis] = source._dims[axis + 1]
                row._steps[axis] = source._steps[axis + 1]
        row._offset = offset
        self.older = last
        self.newer = row
        return row

    @cython.binding(False)
    def __length_hint__(self):
        cdef nvarray source = self.source
        if source is None or self.index < 0 or self.index >= source._dims[0]:
            return 0
        return self.index + 1 if self.step < 0 else source._dims[0] - self.index


cdef _QArrayIterator _new_array_iterator(nvarray source, bint reverse):
    cdef _QArrayIterator result = _QArrayIterator.__new__(_QArrayIterator)
    result.source = source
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


cdef object _to_tuples(nvarray value, Py_ssize_t offset, Py_ssize_t axis):
    cdef Py_ssize_t i, n = value._dims[axis], step = value._steps[axis]
    cdef tuple result
    cdef object child
    if axis == value._ndim - 1:
        return _to_list(value, offset, axis, True)
    if value._ndim == 2:
        return tuple(<list>_to_list(value, offset, 0, True))
    result = PyTuple_New(n)
    for i in range(n):
        child = _to_tuples(value, offset + i * step, axis + 1)
        Py_INCREF(child)
        _PyTuple_SET_ITEM(<PyObject*>result, i, <PyObject*>child)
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
