# Sharing arrays with libraries that don't use Python's buffers.

from libc.stdint cimport int32_t
from libcpp cimport bool as cpp_bool


cdef extern from *:
    """
    // DLPack, from its dlpack.h: how PyTorch, JAX, CuPy and others hand over arrays.
    struct nvarray_dl_tensor {
        void *data;
        int32_t device, device_id;
        int32_t ndim;
        uint8_t code, bits;
        uint16_t lanes;
        int64_t *shape, *strides;  // strides count elements
        uint64_t byte_offset;
    };
    struct nvarray_dl_old {
        nvarray_dl_tensor tensor;
        void *context;
        void (*deleter)(nvarray_dl_old *);
    };
    struct nvarray_dl_new {
        uint32_t major, minor;
        void *context;
        void (*deleter)(nvarray_dl_new *);
        uint64_t flags;  // 1 read only, 2 copied
        nvarray_dl_tensor tensor;
    };
    static const char nvarray_dl_old_name[] = "dltensor", nvarray_dl_new_name[] = "dltensor_versioned";

    // One of our arrays, for as long as someone else needs it.
    template<class Managed> struct nvarray_dl_lent {
        Managed managed;
        int64_t dims[8];
        static void give_back(Managed *managed) {
            const PyGILState_STATE state = PyGILState_Ensure();
            Py_DECREF(static_cast<PyObject *>(managed->context));
            PyMem_Free(managed);
            PyGILState_Release(state);
        }
    };

    // A capsule that nobody took still owns the array.
    template<class Managed, const char *Name> void nvarray_dl_drop(PyObject *capsule) {
        if (!PyCapsule_IsValid(capsule, Name)) return;
        auto *managed = static_cast<Managed *>(PyCapsule_GetPointer(capsule, Name));
        if (managed->deleter) managed->deleter(managed);
    }

    template<class Managed, const char *Name>
    PyObject *nvarray_dl_wrap(PyObject *owner, const nvarray_dl_tensor &tensor, uint64_t flags) {
        auto *lent = static_cast<nvarray_dl_lent<Managed> *>(PyMem_Calloc(1, sizeof(nvarray_dl_lent<Managed>)));
        if (!lent) return PyErr_NoMemory();
        lent->managed.tensor = tensor;
        lent->managed.tensor.shape = lent->dims;
        lent->managed.tensor.strides = lent->dims + 4;
        for (int axis = 0; axis < tensor.ndim; ++axis) {
            lent->dims[axis] = tensor.shape[axis];
            lent->dims[4 + axis] = tensor.strides[axis];
        }
        if constexpr (std::is_same<Managed, nvarray_dl_new>::value) lent->managed.major = 1, lent->managed.flags = flags;
        lent->managed.context = Py_NewRef(owner);
        lent->managed.deleter = lent->give_back;
        PyObject *capsule = PyCapsule_New(&lent->managed, Name, nvarray_dl_drop<Managed, Name>);
        if (!capsule) lent->give_back(&lent->managed);
        return capsule;
    }

    static PyObject *nvarray_dl_export(PyObject *owner, void *data, int kind, int ndim, const Py_ssize_t *dims,
                                       const Py_ssize_t *steps, bool versioned, uint64_t flags) {
        static const uint8_t codes[] = {2, 0, 6};
        int64_t shape[4], strides[4];
        for (int axis = 0; axis < ndim; ++axis) shape[axis] = dims[axis], strides[axis] = steps[axis];
        const nvarray_dl_tensor tensor = {data, 1, 0, ndim, codes[kind], uint8_t(kind == 2 ? 8 : 64), 1, shape, strides, 0};
        return versioned ? nvarray_dl_wrap<nvarray_dl_new, nvarray_dl_new_name>(owner, tensor, flags)
                         : nvarray_dl_wrap<nvarray_dl_old, nvarray_dl_old_name>(owner, tensor, flags);
    }

    // Take over what a capsule holds. The result owns it, and `tensor` stays valid as long.
    template<class Managed, const char *Name>
    PyObject *nvarray_dl_take(PyObject *capsule, const char *used, const nvarray_dl_tensor **tensor) {
        auto *managed = static_cast<Managed *>(PyCapsule_GetPointer(capsule, Name));
        PyObject *owner = PyCapsule_New(managed, Name, nvarray_dl_drop<Managed, Name>);
        if (!owner) return nullptr;
        if (PyCapsule_SetName(capsule, used)) {
            PyCapsule_SetDestructor(owner, nullptr);
            Py_DECREF(owner);
            return nullptr;
        }
        *tensor = &managed->tensor;
        return owner;
    }

    static PyObject *nvarray_dl_import(PyObject *capsule, const nvarray_dl_tensor **tensor, bool *readonly) {
        if (PyCapsule_IsValid(capsule, nvarray_dl_new_name)) {
            const auto *managed = static_cast<nvarray_dl_new *>(PyCapsule_GetPointer(capsule, nvarray_dl_new_name));
            if (managed->major != 1) {
                PyErr_SetString(PyExc_BufferError, "unsupported DLPack version");
                return nullptr;
            }
            *readonly = managed->flags & 1;
            return nvarray_dl_take<nvarray_dl_new, nvarray_dl_new_name>(capsule, "used_dltensor_versioned", tensor);
        }
        if (!PyCapsule_IsValid(capsule, nvarray_dl_old_name)) {
            PyErr_SetString(PyExc_TypeError, "__dlpack__ must return an unused DLPack capsule");
            return nullptr;
        }
        *readonly = true;  // the old kind can't say
        return nvarray_dl_take<nvarray_dl_old, nvarray_dl_old_name>(capsule, "used_dltensor", tensor);
    }
    """

    ctypedef struct _DLTensor "nvarray_dl_tensor":
        void *data
        int32_t device
        int32_t ndim
        uint8_t code
        uint8_t bits
        uint16_t lanes
        int64_t *shape
        int64_t *strides
        uint64_t byte_offset

    object nvarray_dl_export(
        object owner,
        void *data,
        int kind,
        int ndim,
        const Py_ssize_t *dims,
        const Py_ssize_t *steps,
        bint versioned,
        uint64_t flags,
    )
    object nvarray_dl_import(
        object capsule, const _DLTensor **tensor, cpp_bool *readonly
    )


cdef dict _interface_formats = {
    "f2": b"e",
    "f4": b"f",
    "f8": b"d",
    "b1": b"?",
    "i1": b"b",
    "i2": b"h",
    "i4": b"i",
    "i8": b"q",
    "u1": b"B",
    "u2": b"H",
    "u4": b"I",
    "u8": b"Q",
}

cdef dict _dlpack_formats = {
    (code, 8 * width): _interface_formats[f"{letter}{width}"]
    for code, letter, widths in (
        (0, "i", (1, 2, 4, 8)),
        (1, "u", (1, 2, 4, 8)),
        (2, "f", (2, 4, 8)),
        (6, "b", (1,)),
    )
    for width in widths
}


cdef object _dlpack_capsule(
    nvarray a, object stream, object max_version, object dl_device, object copy
):
    cdef bint versioned = max_version is not None and max_version[0] >= 1
    if stream is not None:
        raise RuntimeError("stream must be None for arrays in main memory")
    if dl_device is not None and tuple(dl_device) != (1, 0):
        raise BufferError("arrays can only be exported to the CPU")
    if copy is not None and copy is not True and copy is not False:
        raise TypeError("copy must be True, False, or None")
    if copy is True:
        a = _copy_array(a)
    elif a._storage.readonly and not versioned:
        raise BufferError("a read-only array needs DLPack 1.0 or later")
    return nvarray_dl_export(
        a, <void*>_first_element(a),
        a._storage.kind, <int>a._ndim,
        a._dims,
        a._steps,
        versioned,
        (1 if a._storage.readonly else 0) + (2 if copy is True else 0),
    )


cdef object _share_or_copy(
    _Storage storage, object owner, Py_ssize_t size, object dtype, object copy
):
    # Turn the described numbers into an array, or a scalar if they have no dimensions.
    cdef Py_buffer *buffer = &storage.buffer
    cdef Py_ssize_t one = 1
    cdef object result
    cdef int kind
    buffer.suboffsets = NULL
    buffer.len = size * buffer.itemsize
    if not buffer.ndim:
        buffer.ndim, buffer.shape = 1, &one
        buffer.strides = NULL
        result = _copy_numpy_data(buffer, None)
        return None if result is None else array(result[0], dtype=dtype)
    kind = _native_buffer_kind(buffer)
    if copy is not True and kind >= 0 and (dtype is None or _dtype_code(dtype) == kind):
        try:
            result = _typed_buffer_layout(
                storage, kind, buffer.itemsize, not buffer.readonly
            )
        except ValueError:
            pass  # not aligned
        else:
            storage.backing.has_buffer = True
            nvarray_hold_owner(buffer, owner)
            return result
    if copy is False:
        raise ValueError("a copy is required for this input")
    result = _copy_numpy_data(buffer, dtype)
    if result is None and dtype is not None:
        # The conversion failed. Python's own error says why.
        result = _copy_numpy_data(buffer, None)
        if result is not None:
            result = _copy_indexed_array(result, result.shape, dtype)
    if result is None and buffer.format[0] == b"Q":
        raise OverflowError("an unsigned number is too large for int64")
    return result


cdef Py_ssize_t _described_size(const int64_t *shape, Py_ssize_t ndim) except -1:
    cdef Py_ssize_t axis, size = 1
    for axis in range(ndim):
        if shape[axis] < 0:
            raise ValueError("negative dimensions are not allowed")
        if shape[axis] and size > PY_SSIZE_T_MAX // 8 // shape[axis]:
            raise OverflowError("array is too large")
        size *= shape[axis]
    return size


cdef object _read_interface(object value, dict interface, object dtype, object copy):
    # What `__array_interface__` describes: an address, or an object that holds the bytes.
    # None if it isn't something we know.
    cdef _Storage storage = _Storage.__new__(_Storage)
    cdef Py_buffer *buffer = &storage.buffer
    cdef int64_t shape[4]
    cdef Py_ssize_t dims[4]
    cdef Py_ssize_t steps[4]
    cdef Py_ssize_t axis, size, start
    cdef object data = interface.get("data"), strides = interface.get("strides")
    cdef object first, last, step
    cdef str typestr = interface["typestr"]
    cdef bytes format = _interface_formats.get(typestr[1:])
    cdef tuple dimensions = tuple(interface["shape"])
    if format is None or len(dimensions) > 4 or data is None:
        return None
    if typestr[0] == (">" if sys.byteorder == "little" else "<"):
        format = typestr[0].encode() + format
    buffer.format, buffer.itemsize = format, int(typestr[2:])
    buffer.ndim, buffer.shape = <int>len(dimensions), dims
    for axis in range(buffer.ndim):
        shape[axis] = dims[axis] = dimensions[axis]
    size = _described_size(shape, buffer.ndim)
    buffer.strides = NULL
    if strides is not None:
        if len(strides) != buffer.ndim:
            raise ValueError("there must be a stride for each dimension")
        for axis in range(buffer.ndim):
            steps[axis] = strides[axis]
        buffer.strides = steps
    if type(data) is tuple:
        buffer.buf, buffer.readonly = <void*><uintptr_t>data[0], bool(data[1])
        if size and buffer.buf == NULL:
            return None
    else:
        # The bytes themselves. Everything must lie inside them.
        data = bytes(data)
        first = last = interface.get("offset", 0)
        if strides is None:
            last += (size - 1) * buffer.itemsize
        else:
            for axis in range(buffer.ndim):
                step = (dimensions[axis] - 1) * strides[axis]
                first, last = first + min(step, 0), last + max(step, 0)
        if size and (first < 0 or last + buffer.itemsize > len(data)):
            raise ValueError("buffer is smaller than requested size")
        start = interface.get("offset", 0) if size else 0
        buffer.buf = PyBytes_AS_STRING(data) + start
        buffer.readonly = True
    return _share_or_copy(storage, (value, interface, data), size, dtype, copy)


cdef object _read_dlpack(object value, object dtype, object copy):
    # An array handed over with DLPack. None if it isn't in main memory or not something
    # we know.
    cdef _Storage storage = _Storage.__new__(_Storage)
    cdef Py_buffer *buffer = &storage.buffer
    cdef const _DLTensor *tensor = NULL
    cdef cpp_bool readonly = False
    cdef Py_ssize_t dims[4]
    cdef Py_ssize_t steps[4]
    cdef Py_ssize_t axis, size
    cdef object capsule, owner
    cdef bytes format
    try:
        capsule = value.__dlpack__(max_version=(1, 0))
    except TypeError:
        capsule = value.__dlpack__()
    owner = nvarray_dl_import(capsule, &tensor, &readonly)
    if tensor.device != 1 or tensor.ndim > 4 or tensor.lanes != 1:
        return None
    format = _dlpack_formats.get((tensor.code, tensor.bits))
    if format is None:
        return None
    size = _described_size(tensor.shape, tensor.ndim)
    buffer.format, buffer.itemsize = format, tensor.bits >> 3
    buffer.ndim, buffer.shape = tensor.ndim, dims
    buffer.strides = NULL
    if tensor.strides != NULL:
        buffer.strides = steps
    for axis in range(tensor.ndim):
        dims[axis] = tensor.shape[axis]
        if tensor.strides != NULL:
            steps[axis] = tensor.strides[axis] * buffer.itemsize
    buffer.buf = <char*>tensor.data + tensor.byte_offset
    buffer.readonly = readonly
    return _share_or_copy(storage, owner, size, dtype, copy)


cdef object _own_array(object value, object dtype, object copy):
    # What a library offers for an object that has no buffer, or None. Its elements can't be
    # read by position: a pandas Series is indexed by its labels.
    cdef object result = None, method, kind = type(value)
    if kind is type:
        return None
    method = getattr(kind, "__array__", None)
    # Asking a pandas object for something it doesn't have takes long.
    if method is None or hasattr(kind, "__array_interface__"):
        result = getattr(value, "__array_interface__", None)
        if type(result) is dict:
            result = _read_interface(value, result, dtype, copy)
            if result is not None:
                return result
    if hasattr(kind, "__dlpack__"):
        result = _read_dlpack(value, dtype, copy)
        if result is not None:
            return result
    if method is None:
        return None
    if copy is False:
        try:
            result = method(value, copy=False)
        except TypeError:
            raise ValueError("a copy is required for this input") from None
    else:
        result = method(value)
    if not _is_exact_numpy_ndarray(result):
        return None
    return array(result, dtype=dtype, copy=copy)
