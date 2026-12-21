#include "conversion.h"

PyObject *nvarray_fill_long_iterator(PyObject *iterator, int64_t *target,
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
