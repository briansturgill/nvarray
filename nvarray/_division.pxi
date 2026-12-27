cdef bint _strided_storage_overlaps_output(
    nvarray source, nvarray output, Py_ssize_t output_size
) noexcept:
    cdef Py_ssize_t axis, span, low = source._offset, high = source._offset
    cdef Py_ssize_t output_low = output._offset, output_high = output._offset
    cdef Py_ssize_t source_itemsize = _itemsize(source._storage.kind)
    cdef Py_ssize_t output_itemsize = _itemsize(output._storage.kind)
    cdef uintptr_t low_address, high_address
    cdef uintptr_t output_start, output_end
    if (
        source._storage != output._storage
        and not source._storage.has_buffer
        and not output._storage.has_buffer
    ):
        return False
    if output_size == 0:
        return False
    for axis in range(source._ndim):
        if source._dims[axis] == 0:
            return False
        span = (source._dims[axis] - 1) * source._steps[axis]
        if span < 0:
            low += span
        else:
            high += span
    for axis in range(output._ndim):
        span = (output._dims[axis] - 1) * output._steps[axis]
        if span < 0:
            output_low += span
        else:
            output_high += span
    low_address = <uintptr_t>(<char*>source._storage.data + low * source_itemsize)
    high_address = <uintptr_t>(<char*>source._storage.data + high * source_itemsize)
    output_start = <uintptr_t>(
        <char*>output._storage.data + output_low * output_itemsize
    )
    output_end = (
        <uintptr_t>(
            <char*>output._storage.data + output_high * output_itemsize
        ) + output_itemsize
    )
    return low_address < output_end and high_address + source_itemsize > output_start


cdef bint _strided_output_safe(
    nvarray source, nvarray output, Py_ssize_t size
) noexcept:
    cdef Py_ssize_t axis
    cdef uintptr_t source_start, output_start
    if (
        not source._storage.has_buffer
        and not output._storage.has_buffer
        and source._storage != output._storage
    ):
        return True
    if source._storage.kind == output._storage.kind and source._shape == output._shape:
        source_start = <uintptr_t>(
            <char*>source._storage.data + source._offset * _itemsize(
                source._storage.kind
            )
        )
        output_start = <uintptr_t>(
            <char*>output._storage.data + output._offset * _itemsize(
                output._storage.kind
            )
        )
        if source_start == output_start:
            for axis in range(source._ndim):
                if source._steps[axis] != output._steps[axis]:
                    break
            else:
                return True
    return not _strided_storage_overlaps_output(source, output, size)


ctypedef fused _division_left_type:
    double
    int64_t


ctypedef fused _division_right_type:
    double
    int64_t


def divide(left, right, out=None, *, casting="same_kind", order="C"):
    """Divide elements, producing floating-point values.

    Divide elementwise, producing floats; `true_divide` is an alias.

    `out`, when supplied, must be a writable float array of the exact
    broadcast shape.


    `out` reuses a writable destination. `casting` controls result-to-output
    conversion; supported rules are no, equiv, safe, same_kind, and unsafe.
    Outputs may expand the broadcast shape.

    `order="C"` allocates a row-major result. `order="K"` preserves layout for
    same-shaped column-major contiguous operands or a column-major array
    paired with a Python scalar. Other inputs use row-major allocation.
    A supplied `out` sets the result layout.
    """
    return _calculate_named(left, right, out, casting, order, nvarray_divide)


true_divide = divide


cdef extern from *:
    """
    """
