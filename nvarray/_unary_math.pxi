cdef bint _is_reversed_contiguous_unary(nvarray a) noexcept:
    cdef Py_ssize_t axis, expected_step = -1
    for axis in range(a._ndim - 1, -1, -1):
        if a._dims[axis] > 1 and a._steps[axis] != expected_step:
            return False
        expected_step *= a._dims[axis]
    return True


ctypedef fused _round_input_type:
    double
    int64_t
    unsigned char
