from cpython.list cimport PyList_GET_ITEM
from cpython.buffer cimport PyObject_CheckBuffer


cdef extern from *:
    """
    static PyObject *nvarray_fill_long_iterator(PyObject *iterator, int64_t *target,
                                                Py_ssize_t count, Py_ssize_t *position) {
        Py_ssize_t i = *position;
        auto next = PyIter_Next;
    #if !defined(PYPY_VERSION) && !defined(Py_LIMITED_API)
        // The exact builtin iterator has a stable slot.
        if (Py_IS_TYPE(iterator, &PyRangeIter_Type))
            next = PyRangeIter_Type.tp_iternext;
    #endif
        for (; i < count; ++i) {
            PyObject *item = next(iterator);
            if (!item && PyErr_ExceptionMatches(PyExc_StopIteration)) PyErr_Clear();
            // Pass the first non-exact value to the usual Python conversion.
            if (!item || !PyLong_CheckExact(item)) {
                *position = i;
                return item;
            }
            int64_t value;
    #if PY_VERSION_HEX >= 0x030c0000 && !defined(PYPY_VERSION) && !defined(Py_LIMITED_API)
            const auto *integer = reinterpret_cast<const PyLongObject *>(item);
            if (PyUnstable_Long_IsCompact(integer)) {
                value = PyUnstable_Long_CompactValue(integer);
            } else
    #endif
            {
                value = PyLong_AsLongLong(item);
                if (value == -1 && PyErr_Occurred()) {
                    Py_DECREF(item);
                    return nullptr;
                }
            }
            Py_DECREF(item);
            target[i] = value;
        }
        *position = i;
        return nullptr;
    }
    """
    PyObject *nvarray_fill_long_iterator(
        object iterator, int64_t *target, Py_ssize_t count, Py_ssize_t *position
    ) except? NULL


@cython.binding(False)
@cython.embedsignature(True)
@cython.embedsignature.format("clinic")
def fromiter(iterable, dtype, count=-1):
    """Create a vector from an iterable.

    Create a one-dimensional array directly from an iterable.

    `dtype` is `float`, `int`, or `bool`. With `count=-1`, storage grows as
    needed. A nonnegative count preallocates and reads exactly that many
    items, raising `ValueError` if the iterator ends early. Counts below -1
    produce an empty array.
    """
    cdef int kind = _dtype_code(dtype)
    cdef Py_ssize_t requested = count if type(count) is int else operator.index(count)
    cdef Py_ssize_t size = 0, capacity, new_capacity
    cdef Py_ssize_t limit = PY_SSIZE_T_MAX // _itemsize(kind)
    cdef nvarray result, grown
    cdef PyObject *next_item
    cdef object item, iterator = iter(iterable)
    if requested < -1:
        requested = 0
    if requested >= 0:
        result = _new_vector((requested,), requested, kind, False)
        while size < requested:
            if kind == INT:
                next_item = nvarray_fill_long_iterator(
                    iterator, <int64_t*>result._storage.data,
                    requested,
                    &size,
                )
                if size == requested:
                    break
            else:
                next_item = _PyIter_Next(iterator)
            if next_item == NULL:
                raise ValueError(
                    f"iterator too short: Expected {requested} but iterator had only {size} items."
                ) from None
            item = <object>next_item
            Py_DECREF(item)
            result._set(size, item)
            size += 1
        return result
    capacity = 0
    result = None
    while True:
        next_item = _PyIter_Next(iterator)
        if next_item == NULL:
            break
        item = <object>next_item
        Py_DECREF(item)
        if size == capacity:
            if capacity == limit:
                raise OverflowError("array is too large")
            new_capacity = (
                4
                if capacity == 0
                else (limit if capacity > limit // 2 else capacity * 2)
            )
            grown = _new_array((new_capacity,), kind, False)
            if size:
                memcpy(
                    grown._storage.data, result._storage.data, size * _itemsize(kind)
                )
            result = grown
            capacity = new_capacity
        result._set(size, item)
        size += 1
    if result is None:
        return _new_array((0,), kind, False)
    result._shape = (size,)
    result._dims[0] = size
    return result


def _typed_buffer_view(value, *, dtype=float, writable=False):
    """Create a view of a typed native float64, int64, or Boolean buffer.

    The exporter must provide one to four dimensions and aligned direct
    strides; noncontiguous views are supported. The view retains the buffer
    and preserves its shape and strides. It is read-only by default; request
    `writable=True` for a writable view, which requires a writable exporter.
    Unlike `frombuffer`, this imports an already-typed buffer.
    """
    cdef _Storage storage = _Storage()
    cdef Py_ssize_t width
    cdef int kind = _dtype_code(dtype)
    cdef bytes format, native_prefix
    cdef char *format_ptr
    width = _itemsize(kind)
    PyObject_GetBuffer(
        value, &storage.buffer, PyBUF_FULL if writable else PyBUF_FULL_RO
    )
    storage.backing.has_buffer = True
    if writable and storage.buffer.readonly:
        raise BufferError("buffer is read-only")
    if storage.buffer.ndim < 1 or storage.buffer.ndim > 4:
        raise ValueError("arrays must have one to four dimensions")
    if storage.buffer.format == NULL:
        raise TypeError("buffer must contain native float64, int64 or Boolean values")
    format_ptr = storage.buffer.format
    if not (
        format_ptr[0] != 0
        and format_ptr[1] == 0
        and storage.buffer.itemsize == width
        and (
            (kind == FLOAT and format_ptr[0] == b"d")
            or (kind == INT and format_ptr[0] in (b"q", b"l", b"n"))
            or (kind == BOOL and format_ptr[0] == b"?")
        )
    ):
        format = format_ptr
        native_prefix = b"<" if sys.byteorder == "little" else b">"
        if kind == FLOAT:
            if (
                format not in (b"d", b"@d", b"=d", native_prefix + b"d")
                or storage.buffer.itemsize != width
            ):
                raise TypeError("buffer must contain native float64 values")
        elif kind == INT:
            if (
                format not in (
                    b"q",
                    b"@q",
                    b"=q",
                    native_prefix + b"q",
                    b"l",
                    b"@l",
                    b"=l",
                    native_prefix + b"l",
                    b"n",
                    b"@n",
                )
                or storage.buffer.itemsize != width
            ):
                raise TypeError("buffer must contain native int64 values")
        elif (
            format not in (b"?", b"@?", b"=?", b"<?", b">?")
            or storage.buffer.itemsize != width
        ):
            raise TypeError("buffer must contain Boolean values")
    return _typed_buffer_layout(storage, kind, width, writable)


cdef nvarray _typed_buffer_layout(
    _Storage storage, int kind, Py_ssize_t width, bint writable
):
    cdef Py_ssize_t i, dim, stride
    cdef Py_ssize_t count = 1
    cdef _BasicIndex layout
    cdef nvarray result
    if storage.buffer.shape == NULL:
        raise ValueError("buffer must provide a shape")
    if <uintptr_t>storage.buffer.buf % width != 0:
        raise ValueError("buffer data must be aligned for the requested dtype")
    if storage.buffer.ndim == 1:
        if storage.buffer.suboffsets != NULL and storage.buffer.suboffsets[0] >= 0:
            raise ValueError("indirect buffers are not supported")
        dim = storage.buffer.shape[0]
        if dim < 0:
            raise ValueError("negative dimensions are not allowed")
        stride = width if storage.buffer.strides == NULL else storage.buffer.strides[0]
        if stride % width != 0:
            raise ValueError("buffer strides must be aligned for the requested dtype")
        storage.backing.kind = kind
        storage.backing.readonly = not writable
        storage.backing.data = storage.buffer.buf
        stride //= width
        result = nvarray.__new__(nvarray)
        result._use_external_storage(storage)
        result._shape = (dim,)
        if stride == 1:
            result._strides = (1,)
        else:
            result._strides = (stride,)
        result._ndim = 1
        result._dims[0] = dim
        result._steps[0] = stride
        result._offset = 0
        return result
    if storage.buffer.strides == NULL:
        return _typed_buffer_layout_without_strides(storage, kind, writable)
    layout.ndim = storage.buffer.ndim
    layout.offset = 0
    for i in range(storage.buffer.ndim):
        if storage.buffer.suboffsets != NULL and storage.buffer.suboffsets[i] >= 0:
            raise ValueError("indirect buffers are not supported")
        dim = storage.buffer.shape[i]
        if dim < 0:
            raise ValueError("negative dimensions are not allowed")
        if dim and count > PY_SSIZE_T_MAX // dim:
            raise OverflowError("array is too large")
        count *= dim
        stride = storage.buffer.strides[i]
        if stride % width != 0:
            raise ValueError("buffer strides must be aligned for the requested dtype")
        layout.dims[i] = dim
        layout.steps[i] = stride // width
    storage.backing.kind = kind
    storage.backing.readonly = not writable
    storage.backing.data = storage.buffer.buf
    result = nvarray.__new__(nvarray)
    result._use_external_storage(storage)
    _set_index_layout(result, &layout)
    return result


cdef nvarray _typed_buffer_layout_without_strides(
    _Storage storage, int kind, bint writable
):
    cdef Py_ssize_t i
    for i in range(storage.buffer.ndim):
        if storage.buffer.suboffsets != NULL and storage.buffer.suboffsets[i] >= 0:
            raise ValueError("indirect buffers are not supported")
    cdef tuple shape = _shape_tuple(
        _layout_tuple(storage.buffer.shape, storage.buffer.ndim)
    )
    _shape_size(shape)
    storage.backing.kind = kind
    storage.backing.readonly = not writable
    storage.backing.data = storage.buffer.buf
    return _external_view(storage, shape, _contiguous_strides(shape), 0)


cdef object _numpy_ndarray_type = None


cdef inline bint _is_exact_numpy_ndarray(object value):
    global _numpy_ndarray_type
    if _numpy_ndarray_type is not None:
        return type(value) is _numpy_ndarray_type
    if strcmp(Py_TYPE(value).tp_name, "numpy.ndarray") != 0:
        return False
    cdef object candidate = getattr(sys.modules.get("numpy"), "ndarray", None)
    if type(value) is candidate:
        _numpy_ndarray_type = candidate
        return True
    return False


cdef inline int _native_buffer_kind(Py_buffer *buffer) noexcept:
    cdef const char *format = buffer.format
    cdef bint explicit_size
    if buffer.ndim < 1 or format == NULL:
        return -1
    explicit_size = format[0] == b"="
    if explicit_size or format[0] == b"@":
        format += 1
    if format[0] == 0 or format[1] != 0:
        return -1
    if buffer.itemsize == 8:
        if format[0] == b"d":
            return FLOAT
        if (
            format[0] == b"q"
            or format[0] == b"l"
            or (format[0] == b"n" and not explicit_size)
        ):
            return INT
    if buffer.itemsize == 1 and format[0] == b"?":
        return BOOL
    return -1


cdef extern from *:
    """
    #include <fenv.h>
    #include <limits>
    #include <type_traits>

    template<typename Source, bool Swapped>
    static inline Source nvarray_load_numpy_word(const char *source) noexcept {
        Source value;
        if (Swapped) {
            auto *bytes = reinterpret_cast<unsigned char *>(&value);
            for (size_t i = 0; i < sizeof(value); ++i)
                bytes[i] = source[sizeof(value) - 1 - i];
        } else {
            memcpy(&value, source, sizeof(value));
        }
        return value;
    }

    template<typename Source, typename Target, bool Swapped, int Step>
    static inline void nvarray_convert_numpy_row(
        const char *source, Target *__restrict target, Py_ssize_t size, Py_ssize_t stride) noexcept {
        const Py_ssize_t step = Step ? Step * static_cast<Py_ssize_t>(sizeof(Source)) : stride;
        unsigned int invalid = 0;
        Py_ssize_t start = 0;
        if (!Swapped && Step && std::is_same<Source, double>::value &&
            std::is_same<Target, int64_t>::value && size >= 64 &&
            reinterpret_cast<uintptr_t>(source) % alignof(double) == 0) {
            const auto *floats = reinterpret_cast<const double *>(source);
            auto *integers = reinterpret_cast<int64_t *>(target);
        #if NVARRAY_X64_SSE2
            start = nvarray_cast_int64_prefix(floats, integers, size, Step);
        #elif NVARRAY_ARM_NEON
            if (Step == 1) start = nvarray_truncate_to_int_neon(floats, integers, size);
        #endif
        }
    #if NVARRAY_X64_SSE2
        if (!Swapped && Step == 1 && std::is_same<Source, double>::value &&
            std::is_same<Target, unsigned char>::value && size >= 32 &&
            reinterpret_cast<uintptr_t>(source) % alignof(double) == 0) {
            start = nvarray_scalar_double_compare(reinterpret_cast<const double *>(source),
                0.0, reinterpret_cast<unsigned char *>(target), size, 11);
        }
    #elif NVARRAY_MSVC_ARM64
        if (!Swapped && Step == 1 && std::is_same<Source, float>::value &&
            std::is_same<Target, double>::value && size >= 32 &&
            reinterpret_cast<uintptr_t>(source) % alignof(float) == 0 &&
            nvarray_arm64_extreme_fpcr_supported()) {
            const auto *floats = reinterpret_cast<const float *>(source);
            auto *doubles = reinterpret_cast<double *>(target);
            for (; size - start >= 4; start += 4) {
                const auto values = vld1q_f32(floats + start);
                vst1q_f64(doubles + start, vcvt_f64_f32(vget_low_f32(values)));
                vst1q_f64(doubles + start + 2, vcvt_high_f64_f32(values));
            }
        }
    #endif
        for (Py_ssize_t i = start; i < size; ++i) {
            const auto value = nvarray_load_numpy_word<Source, Swapped>(source + i * step);
            if (Swapped && NVARRAY_IEEE_BINARY64 && std::is_same<Source, double>::value &&
                std::is_same<Target, double>::value) {
                uint64_t bits;
                memcpy(&bits, &value, sizeof(bits));
                const auto magnitude = bits & UINT64_C(0x7fffffffffffffff);
                invalid |= magnitude - UINT64_C(0x7ff0000000000001) < UINT64_C(0x0007ffffffffffff);
            }
            if (std::is_same<Target, unsigned char>::value)
                target[i] = value != 0;
            else if (std::is_same<Target, double>::value && std::is_same<Source, uint64_t>::value)
                target[i] = nvarray_uint64_to_double(static_cast<uint64_t>(value));
            else if (std::is_same<Target, double>::value && std::is_same<Source, int64_t>::value)
                target[i] = nvarray_int64_to_double(static_cast<int64_t>(value));
            else
                target[i] = static_cast<Target>(value);
        }
        // The original Python scalar import raises invalid without quieting an sNaN.
        if (invalid) feraiseexcept(FE_INVALID);
    }

    template<typename Source, bool FlattenReversed, typename Visit>
    static bool nvarray_visit_numpy_rows(const Py_buffer *buffer, const Visit &visit) noexcept {
        const auto *source = static_cast<const char *>(buffer->buf);
        constexpr Py_ssize_t width = sizeof(Source);
        if (PyBuffer_IsContiguous(buffer, 'C'))
            return visit(source, 0, buffer->len / width, width);
        if (FlattenReversed) {
            Py_ssize_t packed_stride = width;
            for (int axis = buffer->ndim - 1; axis >= 0; --axis) {
                if (buffer->shape[axis] > 1 && buffer->strides[axis] != -packed_stride) break;
                packed_stride *= buffer->shape[axis];
            }
            if (packed_stride == buffer->len)
                return visit(source, 0, buffer->len / width, -width);
        }
        const int last = buffer->ndim - 1;
        const Py_ssize_t inner = buffer->shape[last];
        const Py_ssize_t stride = buffer->strides[last];
        const Py_ssize_t rows = buffer->len / (inner * width);
        Py_ssize_t indices[4] = {};
        for (Py_ssize_t row = 0; row < rows; ++row) {
            if (!visit(source, row * inner, inner, stride)) return false;
            if (row + 1 == rows) break;
            for (int axis = last - 1; axis >= 0; --axis) {
                if (indices[axis] + 1 < buffer->shape[axis]) {
                    ++indices[axis];
                    source += buffer->strides[axis];
                    break;
                }
                source -= indices[axis] * buffer->strides[axis];
                indices[axis] = 0;
            }
        }
        return true;
    }

    template<typename Source, bool Swapped, int Step>
    static inline bool nvarray_numpy_fits_int64(const char *source, Py_ssize_t size,
                                                Py_ssize_t stride) noexcept {
        using Word = typename std::conditional<sizeof(Source) == 4, uint32_t, uint64_t>::type;
        const Word limit = sizeof(Source) == 4 ? UINT32_C(0x5f000000) : UINT64_C(0x43e0000000000000);
        const Word magnitude = std::numeric_limits<Word>::max() >> 1;
        const Py_ssize_t step = Step ? Step * static_cast<Py_ssize_t>(sizeof(Source)) : stride;
        unsigned int outside = 0;
        for (Py_ssize_t i = 0; i < size; ++i) {
            const auto bits = nvarray_load_numpy_word<Word, Swapped>(source + i * step);
            if (std::is_floating_point<Source>::value)
                outside |= (bits & magnitude) >= limit;
            else
                outside |= bits > magnitude;
        }
        return outside == 0;
    }

    template<typename Source, typename Target, bool Swapped>
    static bool nvarray_convert_numpy_buffer(const Py_buffer *buffer, Target *target) noexcept {
        constexpr bool flatten_reversed = !std::is_same<Target, unsigned char>::value;
        if (std::is_same<Target, int64_t>::value &&
            (std::is_floating_point<Source>::value || std::is_same<Source, uint64_t>::value)) {
            if (!nvarray_visit_numpy_rows<Source, true>(buffer, [](const char *source, Py_ssize_t,
                                                          Py_ssize_t size, Py_ssize_t stride) {
                constexpr Py_ssize_t width = sizeof(Source);
                if (stride == width) return nvarray_numpy_fits_int64<Source, Swapped, 1>(source, size, stride);
                if (stride == -width) return nvarray_numpy_fits_int64<Source, Swapped, -1>(source, size, stride);
                return nvarray_numpy_fits_int64<Source, Swapped, 0>(source, size, stride);
            })) return false;
        }
        return nvarray_visit_numpy_rows<Source, flatten_reversed>(buffer, [target](const char *source, Py_ssize_t offset,
                                                               Py_ssize_t size, Py_ssize_t stride) {
            constexpr Py_ssize_t width = sizeof(Source);
            if (stride == width)
                nvarray_convert_numpy_row<Source, Target, Swapped, 1>(source, target + offset, size, stride);
            else if (stride == -width && !std::is_same<Target, unsigned char>::value)
                nvarray_convert_numpy_row<Source, Target, Swapped, -1>(source, target + offset, size, stride);
            else
                nvarray_convert_numpy_row<Source, Target, Swapped, 0>(source, target + offset, size, stride);
            return true;
        });
    }

    template<typename Source, typename Target>
    static inline bool nvarray_convert_numpy_endian(
        const Py_buffer *buffer, void *target, bool swapped) noexcept {
        if (sizeof(Source) > 1 && swapped)
            return nvarray_convert_numpy_buffer<Source, Target, true>(buffer, static_cast<Target *>(target));
        return nvarray_convert_numpy_buffer<Source, Target, false>(buffer, static_cast<Target *>(target));
    }

    template<typename Source>
    static bool nvarray_convert_numpy_type(
        const Py_buffer *buffer, void *target, int kind, bool swapped) noexcept {
        if (kind == 0)
            return nvarray_convert_numpy_endian<Source, double>(buffer, target, swapped);
        if (kind == 1)
            return nvarray_convert_numpy_endian<Source, int64_t>(buffer, target, swapped);
        return nvarray_convert_numpy_endian<Source, unsigned char>(buffer, target, swapped);
    }

    template<bool Swapped>
    static bool nvarray_copy_numpy_half(const Py_buffer *buffer, void *target, int kind) noexcept {
        return nvarray_visit_numpy_rows<uint16_t, true>(buffer,
            [target, kind](const char *source, Py_ssize_t offset, Py_ssize_t size, Py_ssize_t stride) {
                for (Py_ssize_t i = 0; i < size; ++i) {
                    const auto bits = nvarray_load_numpy_word<uint16_t, Swapped>(source + i * stride);
                    const unsigned int exponent = (bits >> 10) & 31;
                    if (exponent == 31) return false;
                    if (kind == 2) {
                        static_cast<unsigned char *>(target)[offset + i] = (bits & 0x7fff) != 0;
                        continue;
                    }
                    const unsigned int fraction = bits & 0x3ff;
                    double value;
                    if (exponent) {
                        const uint64_t widened = (static_cast<uint64_t>(exponent + 1008) << 52) |
                                                 (static_cast<uint64_t>(fraction) << 42);
                        memcpy(&value, &widened, sizeof(value));
                    } else {
                        value = fraction * (1.0 / 16777216.0);
                    }
                    if (bits & 0x8000) value = -value;
                    if (kind == 0) static_cast<double *>(target)[offset + i] = value;
                    else static_cast<int64_t *>(target)[offset + i] = static_cast<int64_t>(value);
                }
                return true;
            });
    }

    static bool nvarray_copy_numpy_numbers(const Py_buffer *buffer, void *target,
                                            int format, int kind, bool swapped) noexcept {
        switch (format) {
            case 'd': return nvarray_convert_numpy_type<double>(buffer, target, kind, swapped);
            case 'f': return nvarray_convert_numpy_type<float>(buffer, target, kind, swapped);
            case 'e': return swapped ? nvarray_copy_numpy_half<true>(buffer, target, kind)
                                     : nvarray_copy_numpy_half<false>(buffer, target, kind);
            case 'Q': return nvarray_convert_numpy_type<uint64_t>(buffer, target, kind, swapped);
            case 'q': return nvarray_convert_numpy_type<int64_t>(buffer, target, kind, swapped);
            case 'I': return nvarray_convert_numpy_type<uint32_t>(buffer, target, kind, swapped);
            case 'i': return nvarray_convert_numpy_type<int32_t>(buffer, target, kind, swapped);
            case 'H': return nvarray_convert_numpy_type<uint16_t>(buffer, target, kind, swapped);
            case 'h': return nvarray_convert_numpy_type<int16_t>(buffer, target, kind, swapped);
            case 'B': return nvarray_convert_numpy_type<uint8_t>(buffer, target, kind, swapped);
            default: return nvarray_convert_numpy_type<int8_t>(buffer, target, kind, swapped);
        }
    }
    """
    bint nvarray_copy_numpy_numbers(
        const Py_buffer *buffer, void *target, int format, int kind, bint swapped
    ) noexcept


cdef object _copy_numpy_numbers(Py_buffer *buffer, object dtype):
    cdef const char *format = buffer.format
    cdef int code, inferred, requested
    cdef bint swapped = False
    cdef uint16_t endian = 1
    cdef nvarray result
    if format == NULL:
        return None
    if format[0] in (b"<", b">", b"!"):
        swapped = (format[0] == b"<") != ((<unsigned char*>&endian)[0] == 1)
        format += 1
    elif format[0] in (b"=", b"@"):
        format += 1
    if format[0] == 0 or format[1] != 0:
        return None
    code = format[0]
    if (
        (code == b"d" and buffer.itemsize == 8)
        or (code == b"f" and buffer.itemsize == 4)
        or (code == b"e" and buffer.itemsize == 2 and NVARRAY_IEEE_BINARY64)
    ):
        inferred = FLOAT
    elif code in (
        b"b",
        b"h",
        b"i",
        b"l",
        b"q",
        b"n",
        b"B",
        b"H",
        b"I",
        b"L",
        b"Q",
        b"N",
    ):
        inferred = INT
        if code in (b"b", b"h", b"i", b"l", b"q", b"n"):
            if buffer.itemsize == 8:
                code = b"q"
            elif buffer.itemsize == 4:
                code = b"i"
            elif buffer.itemsize == 2:
                code = b"h"
            elif buffer.itemsize == 1:
                code = b"b"
            else:
                return None
        elif buffer.itemsize == 8:
            code = b"Q"
        elif buffer.itemsize == 4:
            code = b"I"
        elif buffer.itemsize == 2:
            code = b"H"
        elif buffer.itemsize == 1:
            code = b"B"
        else:
            return None
    else:
        return None
    requested = (
        (inferred if buffer.len else FLOAT) if dtype is None else _dtype_code(dtype)
    )
    if inferred == FLOAT and requested == INT and not NVARRAY_IEEE_BINARY64:
        return None
    if code in (b"q", b"Q") and requested == FLOAT and not NVARRAY_IEEE_BINARY64:
        return None
    result = _new_array(_layout_tuple(buffer.shape, buffer.ndim), requested, False)
    if buffer.len and not nvarray_copy_numpy_numbers(
        buffer, result._storage.data, code, requested, swapped
    ):
        return None
    return result


cdef void _copy_numpy_strided(Py_buffer *buffer, char *target) noexcept:
    cdef Py_ssize_t last = buffer.ndim - 1
    cdef Py_ssize_t inner = buffer.shape[last]
    cdef Py_ssize_t width = buffer.itemsize
    cdef Py_ssize_t step = buffer.strides[last]
    cdef Py_ssize_t row_size = inner * width
    cdef Py_ssize_t rows = buffer.len // row_size
    cdef Py_ssize_t i, row, axis, reverse_step = -width
    cdef Py_ssize_t positions[4]
    cdef char *source = <char*>buffer.buf
    if buffer.len >= 16 * width and (step == -width or inner == 1):
        for axis in range(last, -1, -1):
            if buffer.shape[axis] > 1 and buffer.strides[axis] != reverse_step:
                break
            reverse_step *= buffer.shape[axis]
        else:
            _copy_reversed_bytes(source, target, buffer.len // width, width)
            return
    for axis in range(last):
        positions[axis] = 0
    for row in range(rows):
        if step % width == 0:
            _copy_strided_bytes(source, target, inner, step // width, width)
        else:
            for i in range(inner):
                memcpy(target + i * width, source + i * step, width)
        if row + 1 == rows:
            break
        target += row_size
        for axis in range(last - 1, -1, -1):
            if positions[axis] + 1 < buffer.shape[axis]:
                positions[axis] += 1
                source += buffer.strides[axis]
                break
            source -= positions[axis] * buffer.strides[axis]
            positions[axis] = 0


cdef object _copy_contiguous_numpy_cast(
    Py_buffer *buffer, const char *source, int kind, int target_kind
):
    cdef Py_ssize_t size = buffer.len // buffer.itemsize
    cdef Py_ssize_t i
    cdef nvarray result
    cdef int64_t integer
    cdef int64_t *integers
    cdef double *floats
    cdef unsigned char *booleans

    if kind == INT and target_kind == FLOAT:
        for i in range(size):
            memcpy(&integer, source + i * 8, sizeof(integer))
            if (
                integer < -<int64_t>9007199254740992
                or integer > <int64_t>9007199254740992
            ):
                return None

    result = _new_array(_layout_tuple(buffer.shape, buffer.ndim), target_kind, False)
    if target_kind == BOOL:
        booleans = <unsigned char*>result._storage.data
        for i in range(size):
            memcpy(&integer, source + i * 8, sizeof(integer))
            booleans[i] = integer != 0
    elif target_kind == FLOAT:
        floats = <double*>result._storage.data
        if kind == BOOL:
            for i in range(size):
                floats[i] = source[i] != 0
        else:
            for i in range(size):
                memcpy(&integer, source + i * 8, sizeof(integer))
                floats[i] = <double>integer
    else:
        integers = <int64_t*>result._storage.data
        for i in range(size):
            integers[i] = source[i] != 0
    return result


cdef inline void _copy_numpy_payload(Py_buffer *buffer, char *target) noexcept:
    if PyBuffer_IsContiguous(buffer, "C"):
        memcpy(target, buffer.buf, buffer.len)
    elif (
        buffer.itemsize == 8
        and buffer.ndim >= 2
        and buffer.len >= 1024
        and buffer.strides[0] == 8
        and buffer.shape[buffer.ndim - 1] >= 2
        and PyBuffer_IsContiguous(buffer, "F")
    ):
        nvarray_copy_fortran_words(
            <const char*>buffer.buf, target, buffer.shape, buffer.ndim
        )
    else:
        _copy_numpy_strided(buffer, target)


cdef object _copy_numpy_data(object value, Py_buffer *buffer, object dtype):
    cdef Py_ssize_t i
    cdef int kind, requested
    cdef nvarray result, source
    cdef object converted
    cdef unsigned char *booleans
    if buffer.ndim < 1 or buffer.ndim > 4 or buffer.suboffsets != NULL:
        return None
    kind = _native_buffer_kind(buffer)
    if kind < 0:
        return _copy_numpy_numbers(buffer, dtype)
    requested = kind if dtype is None else _dtype_code(dtype)
    if requested != kind:
        if kind == FLOAT:
            return _copy_numpy_numbers(buffer, dtype)
        if dtype is not float and dtype is not int and dtype is not bool:
            return None
        if PyBuffer_IsContiguous(buffer, "C"):
            converted = _copy_contiguous_numpy_cast(
                buffer, <const char*>buffer.buf, kind, requested
            )
            if converted is not None:
                return converted
        if kind == INT and requested == FLOAT and NVARRAY_IEEE_BINARY64:
            return _copy_numpy_numbers(buffer, dtype)
        try:
            source = _typed_buffer_view(value, dtype=_dtype_object(kind))
        except (TypeError, BufferError, ValueError):
            return None
        return source.astype(dtype)
    result = _new_array(_layout_tuple(buffer.shape, buffer.ndim), kind, False)
    if buffer.len:
        _copy_numpy_payload(buffer, <char*>result._storage.data)
        if kind == BOOL:
            booleans = <unsigned char*>result._storage.data
            for i in range(buffer.len):
                booleans[i] = booleans[i] != 0
    return result


cdef object _copy_numpy_buffer(object value, object dtype):
    cdef Py_buffer buffer
    try:
        PyObject_GetBuffer(value, &buffer, PyBUF_FULL_RO)
    except (TypeError, BufferError, ValueError):
        return None
    try:
        return _copy_numpy_data(value, &buffer, dtype)
    finally:
        PyBuffer_Release(&buffer)


cdef _Storage _readonly_array_storage(nvarray value):
    cdef _Storage storage = _Storage()
    PyObject_GetBuffer(value, &storage.buffer, PyBUF_FULL_RO)
    storage.backing.has_buffer = True
    if <uintptr_t>storage.buffer.buf % _itemsize(value._storage.kind) != 0:
        raise ValueError("buffer data must be aligned for the requested dtype")
    storage.backing.data = storage.buffer.buf
    storage.backing.kind = value._storage.kind
    storage.backing.readonly = True
    return storage


cdef object _frombuffer_entire_length = -1
cdef object _frombuffer_start = 0


cdef inline nvarray _frombuffer_vector(nvarray result, Py_ssize_t items):
    result._shape = (items,)
    result._strides = (1,)
    result._ndim = 1
    result._dims[0] = items
    result._steps[0] = 1
    result._offset = 0
    return result


def frombuffer(buffer, dtype=float, count=-1, offset=0):
    """Interpret a buffer as a shared array.

    Interpret contiguous buffer bytes as a one-dimensional shared view.

    `dtype` is native float64 (`float`), int64 (`int`), or Boolean (`bool`);
    `offset` is measured in bytes. A negative `count` reads all remaining
    bytes, which must be a multiple of the element size. A nonnegative count
    may leave bytes unused. The exporter is retained and determines whether
    the view is writable.

    Bytes are interpreted in native byte order without swapping. Nonempty
    float64 and int64 views require an aligned starting address. `tobytes`
    does not include shape or dtype; communicate those separately.

        wire = points.tobytes()
        received = frombuffer(wire)              # read-only
        mutable = frombuffer(bytearray(wire))   # writable
    """
    cdef _Storage storage = None
    cdef nvarray result
    cdef int kind
    cdef Py_ssize_t width, items, start, available
    cdef char *data
    if (
        dtype is float
        and count is _frombuffer_entire_length
        and offset is _frombuffer_start
    ):
        if type(buffer) is bytearray:
            result = nvarray.__new__(nvarray)
            result._storage = nvarray_new_bytearray_storage(buffer, &items, FLOAT)
            result._storage_pin.backing = result._storage
            return _frombuffer_vector(result, items)
        kind = FLOAT
        if type(buffer) is bytes:
            available = PyBytes_GET_SIZE(buffer)
            data = PyBytes_AS_STRING(buffer)
        else:
            storage = _Storage()
            PyObject_GetBuffer(buffer, &storage.buffer, PyBUF_SIMPLE)
            storage.backing.has_buffer = True
            available = storage.buffer.len
            if available < 0:
                raise ValueError(
                    "offset must be non-negative and no greater than buffer length"
                )
            data = <char*>storage.buffer.buf
            storage.backing.readonly = storage.buffer.readonly
        if available & 7:
            raise ValueError("buffer size must be a multiple of element size")
        items = available >> 3
        if items and (<uintptr_t>data & 7):
            raise ValueError("buffer data must be aligned for the requested dtype")
    elif (
        dtype is float
        and type(buffer) is bytearray
        and type(count) is int
        and type(offset) is int
    ):
        items, start = count, offset
        result = nvarray.__new__(nvarray)
        result._storage = nvarray_new_bytearray_range_storage(
            buffer, &items, start, FLOAT
        )
        result._storage_pin.backing = result._storage
        return _frombuffer_vector(result, items)
    else:
        storage = _Storage()
        kind = _dtype_code(dtype)
        width = _itemsize(kind)
        items = count if type(count) is int else operator.index(count)
        start = offset if type(offset) is int else operator.index(offset)
        PyObject_GetBuffer(buffer, &storage.buffer, PyBUF_SIMPLE)
        storage.backing.has_buffer = True
        available = storage.buffer.len
        if start < 0 or start > available:
            raise ValueError(
                "offset must be non-negative and no greater than buffer length"
            )
        available -= start
        if items < 0:
            if available % width:
                raise ValueError("buffer size must be a multiple of element size")
            items = available // width
        elif items > available // width:
            raise ValueError("buffer is smaller than requested size")
        data = <char*>storage.buffer.buf
        if data != NULL:
            data += start
        if items and <uintptr_t>data % width:
            raise ValueError("buffer data must be aligned for the requested dtype")
        storage.backing.readonly = storage.buffer.readonly
    result = nvarray.__new__(nvarray)
    if storage is None:
        result._storage = nvarray_new_immutable_bytes_storage(buffer, data, kind)
        if result._storage == NULL:
            raise MemoryError()
        result._storage_pin.backing = result._storage
    else:
        storage.backing.data = data
        storage.backing.kind = kind
        result._use_external_storage(storage)
    return _frombuffer_vector(result, items)


cdef inline int _array_scalar_kind(object value) except -1:
    if isinstance(value, bool):
        return BOOL
    return INT if isinstance(value, int) else FLOAT


cdef tuple _array_sequence_shape(object value):
    cdef Py_ssize_t dimensions[4]
    cdef Py_ssize_t count = 0
    while isinstance(value, (tuple, list)):
        if count == 4:
            raise ValueError("arrays must have one to four dimensions")
        dimensions[count] = len(value)
        count += 1
        if not value:
            break
        value = value[0]
    return _layout_tuple(dimensions, count)


cdef int _scan_array_sequence(
    object value, tuple shape, Py_ssize_t axis, bint infer
) except -1:
    cdef int kind = BOOL, child_kind
    cdef object item
    if not isinstance(value, (tuple, list)) or len(value) != shape[axis]:
        raise ValueError("array input must be rectangular")
    if axis + 1 == len(shape):
        for item in value:
            if isinstance(item, (tuple, list)):
                raise ValueError("array input must be rectangular")
            if infer and kind != FLOAT:
                child_kind = _array_scalar_kind(item)
                if child_kind < kind:
                    kind = child_kind
    else:
        for item in value:
            child_kind = _scan_array_sequence(
                item, shape, axis + 1, infer and kind != FLOAT
            )
            if child_kind < kind:
                kind = child_kind
    return kind


cdef void _fill_array_sequence(
    nvarray result, object value, Py_ssize_t axis, Py_ssize_t offset
) except *:
    cdef Py_ssize_t i, count = result._dims[axis], step = result._steps[axis]
    cdef object item
    cdef int64_t *integers = <int64_t*>result._storage.data
    if axis + 1 == result._ndim:
        for i in range(count):
            item = value[i]
            if result._storage.kind == INT and type(item) is int:
                integers[offset + i] = PyLong_AsLongLong(item)
            else:
                result._set_scalar(offset + i, item)
    else:
        for i in range(count):
            _fill_array_sequence(result, value[i], axis + 1, offset + i * step)


@cython.cdivision(True)
cdef inline object _array_indexed_value(object value, tuple shape, Py_ssize_t position):
    cdef Py_ssize_t indices[4]
    cdef Py_ssize_t axis, width, rank = len(shape)
    if rank == 0:
        return value[()]
    if rank == 1:
        return value[position]
    for axis in range(rank - 1, -1, -1):
        width = shape[axis]
        indices[axis] = position % width
        position //= width
    return value[_layout_tuple(indices, rank)]


cdef object _copy_indexed_array(object value, tuple shape, object dtype):
    cdef Py_ssize_t i, size = _shape_size(shape)
    cdef object source_dtype = getattr(value, "dtype", None)
    cdef object dtype_kind = getattr(source_dtype, "kind", None)
    cdef int kind, item_kind
    cdef nvarray result
    if dtype is not None:
        kind = _dtype_code(dtype)
    elif not size:
        kind = (
            _dtype_code(str(source_dtype))
            if str(source_dtype) in ("float64", "int64", "bool")
            else FLOAT
        )
    elif dtype_kind == "b":
        kind = BOOL
    elif dtype_kind in ("i", "u"):
        kind = INT
    elif dtype_kind == "f":
        kind = FLOAT
    else:
        kind = BOOL
        for i in range(size):
            item_kind = _array_scalar_kind(_array_indexed_value(value, shape, i))
            if item_kind < kind:
                kind = item_kind
            if kind == FLOAT:
                break
    if dtype_kind == "c" and kind != BOOL and size:
        raise TypeError("complex values cannot be converted to a real array")
    if not shape:
        value = value[()]
        if kind == INT:
            return int(value)
        if kind == BOOL:
            return bool(value)
        return float(value)
    result = _new_array(shape, kind, False)
    for i in range(size):
        result._set(i, _array_indexed_value(value, shape, i))
    return result


@cython.binding(False)
@cython.embedsignature(True)
@cython.embedsignature.format("clinic")
def array(value, dtype=None, *, copy=True):
    """Create an array from array-like values.

    Create a copy of array-like values, inferring dtype unless supplied.

    `copy=True` creates independent storage; False requires sharing, and
    None shares when possible. Dtype conversion requires a copy.

    A scalar input returns a Python scalar. Arrays support one to four
    dimensions and `float`, `int`, or `bool` dtypes.
    Shaped input is read through its buffer or indexed elements.
    """
    cdef nvarray result
    cdef tuple shape
    cdef Py_ssize_t i, length
    cdef PyObject *borrowed
    cdef double small_values[16]
    cdef int kind
    cdef object item, original_shape, converted
    cdef bint buffer_input
    cdef double *floats
    cdef int64_t *integers
    if dtype is None and type(value) is nvarray:
        if copy is True:
            return _copy_array(<nvarray>value)
        if copy is False or copy is None:
            return value
    if copy is not True and copy is not False and copy is not None:
        raise TypeError("copy must be True, False, or None")
    if copy is not True:
        if isinstance(value, nvarray) and (
            dtype is None or _dtype_code(dtype) == (<nvarray>value)._storage.kind
        ):
            return value
        return asarray(value, dtype=dtype, copy=copy)
    if type(value) in (tuple, list) and (dtype is None or dtype is float):
        length = len(value)
        if length <= 16:
            if type(value) is list:
                for i in range(length):
                    borrowed = PyList_GET_ITEM(value, i)
                    if not PyFloat_CheckExact(<object>borrowed):
                        break
                    small_values[i] = PyFloat_AS_DOUBLE(<object>borrowed)
                else:
                    shape = <tuple>(3,) if length == 3 else <tuple>(length,)
                    result = _new_vector(shape, length, FLOAT, False)
                    memcpy(result._storage.data, small_values, length * sizeof(double))
                    return result
            else:
                for i in range(length):
                    borrowed = PyTuple_GET_ITEM(value, i)
                    if not PyFloat_CheckExact(<object>borrowed):
                        break
                    small_values[i] = PyFloat_AS_DOUBLE(<object>borrowed)
                else:
                    shape = <tuple>(3,) if length == 3 else <tuple>(length,)
                    result = _new_vector(shape, length, FLOAT, False)
                    memcpy(result._storage.data, small_values, length * sizeof(double))
                    return result
        else:
            for item in value:
                if not PyFloat_CheckExact(item):
                    break
            else:
                result = _new_vector((length,), length, FLOAT, False)
                floats = <double*>result._storage.data
                for i in range(length):
                    floats[i] = PyFloat_AS_DOUBLE(value[i])
                return result
    if type(value) in (tuple, list) and value and (dtype is None or dtype is int):
        for item in value:
            if type(item) is not int:
                break
        else:
            length = len(value)
            result = _new_vector((length,), length, INT, False)
            integers = <int64_t*>result._storage.data
            for i in range(len(value)):
                integers[i] = PyLong_AsLongLong(value[i])
            return result
    if isinstance(value, nvarray):
        if dtype is not None and _dtype_code(dtype) != (<nvarray>value)._storage.kind:
            return (<nvarray>value).astype(dtype)
        return (<nvarray>value).copy()
    if not isinstance(value, (tuple, list)):
        buffer_input = not isinstance(
            value, (bytes, bytearray)
        ) and PyObject_CheckBuffer(value)
        if buffer_input:
            converted = _copy_numpy_buffer(value, dtype)
            if converted is not None:
                return converted
        original_shape = getattr(value, "shape", None)
        if original_shape is not None:
            return _copy_indexed_array(
                value, _shape_tuple(original_shape) if original_shape else (), dtype
            )
        if buffer_input:
            return _copy_indexed_array(value, (len(value),), dtype)
    shape = _array_sequence_shape(value)
    kind = (
        _scan_array_sequence(value, shape, 0, dtype is None)
        if shape
        else _array_scalar_kind(value)
    )
    if dtype is not None:
        kind = _dtype_code(dtype)
    elif not _shape_size(shape):
        kind = FLOAT
    if not shape:
        if kind == FLOAT:
            return float(value)
        if kind == INT:
            return int(value)
        return bool(value)
    result = _new_array(shape, kind, False)
    _fill_array_sequence(result, value, 0, 0)
    return result


@cython.binding(False)
@cython.embedsignature(True)
@cython.embedsignature.format("clinic")
def asarray(value, dtype=None, *, copy=None):
    """Convert to an array, sharing compatible storage.

    Convert to an array, sharing storage when possible.

    Convert to an array, sharing compatible arrays and buffers.

    `copy=True` always copies; `copy=False` raises if storage cannot be
    shared; None copies only when necessary. Scalars remain Python values.

    An existing nvarray with a matching dtype is returned unchanged.
    Compatible float64, int64, and Boolean buffers are shared, preserving
    their read-only status. Dtype conversion and other buffer formats copy.
    Shared buffers require aligned data and direct, aligned strides.
    To request a read-only view of a writable buffer, pass
    ``memoryview(value).toreadonly()``.
    """
    cdef nvarray a
    cdef object view, converted
    cdef Py_buffer *buffer
    cdef bint writable
    cdef int kind = -1
    cdef _Storage storage
    if dtype is None and type(value) is nvarray and (copy is None or copy is False):
        return value
    if copy is not True and copy is not False and copy is not None:
        raise TypeError("copy must be True, False, or None")
    if copy is True:
        if dtype is None and type(value) is nvarray:
            return _copy_array(<nvarray>value)
        return array(value, dtype=dtype)
    if isinstance(value, nvarray):
        a = value
        if dtype is None:
            return a
        kind = _dtype_code(dtype)
        if kind == a._storage.kind:
            return a
        if copy is False:
            raise ValueError("dtype conversion requires a copy")
        if type(value) is nvarray and (
            dtype is int or dtype is float or dtype is bool or type(dtype) is str
        ):
            return a._cast_elements(kind)
        return a.astype(dtype)
    if type(value) in (tuple, list):
        if copy is False and not _is_scalar_input(value):
            raise ValueError("a copy is required for this input")
        return array(value, dtype=dtype)
    if _is_exact_numpy_ndarray(value):
        try:
            storage = _Storage()
            PyObject_GetBuffer(value, &storage.buffer, PyBUF_FULL_RO)
            storage.backing.has_buffer = True
            kind = _native_buffer_kind(&storage.buffer)
            if (
                kind >= 0
                and storage.buffer.ndim <= 4
                and (dtype is None or _dtype_code(dtype) == kind)
            ):
                return _typed_buffer_layout(
                    storage, kind, storage.buffer.itemsize, not storage.buffer.readonly
                )
        except (TypeError, ValueError, BufferError):
            if copy is False:
                raise ValueError("this buffer requires a copy") from None
            if kind >= 0 and storage.buffer.ndim <= 4:
                return array(value, dtype=dtype)
        else:
            if copy is not False:
                converted = _copy_numpy_data(value, &storage.buffer, dtype)
                if converted is not None:
                    return converted
    if _is_scalar_input(value):
        if copy is False and not _is_scalar_input(value):
            raise ValueError("a copy is required for this input")
        return array(value, dtype=dtype)
    try:
        view = memoryview(value)
    except TypeError:
        if copy is False and not _is_scalar_input(value):
            raise ValueError("a copy is required for this input")
        return array(value, dtype=dtype)
    buffer = PyMemoryView_GET_BUFFER(view)
    kind = _native_buffer_kind(buffer)
    if kind < 0 or (dtype is not None and _dtype_code(dtype) != kind):
        if copy is False and not _is_scalar_input(value):
            raise ValueError("a copy is required for this input")
        converted = _copy_numpy_data(view, buffer, dtype)
        if converted is not None:
            return converted
        return array(value, dtype=dtype)
    writable = not buffer.readonly
    try:
        if buffer.ndim > 4:
            raise ValueError("arrays must have one to four dimensions")
        storage = _Storage()
        PyObject_GetBuffer(
            view, &storage.buffer, PyBUF_FULL if writable else PyBUF_FULL_RO
        )
        storage.backing.has_buffer = True
        return _typed_buffer_layout(storage, kind, buffer.itemsize, writable)
    except (TypeError, ValueError, BufferError):
        if copy is False:
            raise ValueError("this buffer requires a copy") from None
        converted = _copy_numpy_data(view, buffer, dtype)
        if converted is not None:
            return converted
        return _copy_indexed_array(view, _shape_tuple(view.shape), _dtype_object(kind))


@cython.binding(False)
@cython.embedsignature(True)
@cython.embedsignature.format("clinic")
def ascontiguousarray(value, dtype=None):
    """Return a contiguous array.

    Return a contiguous array, copying only when necessary."""
    cdef object converted
    cdef nvarray a
    if dtype is None and type(value) is nvarray:
        a = value
        if _is_contiguous(a):
            return a
        return _copy_array(a)
    if dtype is int and type(value) is nvarray:
        a = value
        if a._storage.kind == FLOAT:
            return a._cast_elements(INT)
    converted = asarray(value, dtype=dtype)
    if not isinstance(converted, nvarray):
        return _as_array(converted)
    a = converted
    return a if _is_contiguous(a) else a.copy()


@cython.binding(False)
@cython.embedsignature(True)
@cython.embedsignature.format("clinic")
def copy(value):
    """Return a contiguous copy of an array-like value."""
    if type(value) is nvarray:
        return _copy_array(<nvarray>value)
    cdef object result = asarray(value)
    if isinstance(result, nvarray):
        return (<nvarray>result).copy()
    return result


def shape(value):
    """Return the dimensions of an array-like value."""
    if isinstance(value, nvarray):
        return (<nvarray>value)._shape
    result = array(value)
    return (<nvarray>result)._shape if isinstance(result, nvarray) else ()


@cython.binding(False)
@cython.embedsignature(True)
@cython.embedsignature.format("clinic")
def ndim(value):
    """Return the number of dimensions.

    Return the number of dimensions of an array-like value."""
    if type(value) is nvarray:
        return (<nvarray>value)._ndim
    return len(shape(value))


def size(value, axis=None):
    """Return the number of elements or axis length.

    Return the number of elements, or the length of one axis."""
    dimensions = shape(value)
    if axis is None:
        return _shape_size(dimensions)
    ax = _axis_index(axis, len(dimensions))
    return dimensions[ax]


@cython.binding(False)
@cython.embedsignature(True)
@cython.embedsignature.format("clinic")
def iterable(value):
    """Return whether `value` can be iterated."""
    if type(value) is nvarray:
        return True
    try:
        iter(value)
    except TypeError:
        return False
    return True


def isscalar(value):
    """Return whether `value` is treated as a scalar."""
    return isinstance(value, (numbers.Number, str, bytes)) or (
        getattr(value, "shape", None) == () and not hasattr(value, "__len__")
    )
