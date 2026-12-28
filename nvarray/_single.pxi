# One-input functions. _single() checks the options, finds the shape and type of the
# answer, and hands the work to _kernels/single.cpp.


cdef extern from "_kernels/single.h":
    enum nvarray_single_operation:
        nvarray_negative
        nvarray_absolute
        nvarray_positive
        nvarray_invert
        nvarray_sign
        nvarray_square_root
        nvarray_floor
        nvarray_ceil
        nvarray_trunc
        nvarray_rint
        nvarray_is_nan
        nvarray_is_inf
        nvarray_is_finite
        nvarray_is_minus_inf
        nvarray_is_plus_inf
        nvarray_sign_bit
        nvarray_logical_not
        nvarray_library

    int nvarray_single(
        const nvarray_side *source,
        void *out,
        int out_kind,
        const Py_ssize_t *out_steps,
        const Py_ssize_t *dims,
        int ndim,
        int op,
        nvarray_loop loop,
    ) noexcept


cdef extern from "_kernels/library.h":
    enum nvarray_library_function:
        nvarray_call_log
        nvarray_call_log10
        nvarray_call_log2
        nvarray_call_log1p
        nvarray_call_exp
        nvarray_call_expm1
        nvarray_call_arcsin
        nvarray_call_arcsinh
        nvarray_call_arctan
        nvarray_call_sinh
        nvarray_call_sin
        nvarray_call_cos
        nvarray_call_tan
        nvarray_call_arccos

    nvarray_loop nvarray_library_loop_for(int call, int kind) noexcept
    void nvarray_hypot_loop(
        const void *, Py_ssize_t, const void *, Py_ssize_t, void *, Py_ssize_t
    ) noexcept
    void nvarray_arctan2_loop(
        const void *, Py_ssize_t, const void *, Py_ssize_t, void *, Py_ssize_t
    ) noexcept
    void nvarray_power_loop(
        const void *, Py_ssize_t, const void *, Py_ssize_t, void *, Py_ssize_t
    ) noexcept
    void nvarray_power_rows_loop(
        const void *, Py_ssize_t, const void *, Py_ssize_t, void *, Py_ssize_t
    ) noexcept


cdef inline int _single_kind(int kind, int op) except -1:
    # What the answer is, or why there is none.
    if op <= nvarray_sign:
        if op == nvarray_invert and kind == FLOAT:
            raise TypeError("bitwise inversion requires integer or Boolean arrays")
        if op == nvarray_negative and kind == BOOL:
            raise TypeError("Boolean negation is not supported")
        return kind
    if op <= nvarray_rint or op == nvarray_library:
        return FLOAT
    return BOOL


cdef object _single(
    object value,
    int op,
    object name=None,
    object out=None,
    object casting="same_kind",
    int call=0,
):
    """Calculate with one operand as one instruction."""
    cdef nvarray a, result, output = None
    cdef nvarray_side side
    cdef nvarray_loop loop = NULL
    cdef bint scalar = False, apart, column
    cdef int kind, status
    cdef Py_ssize_t size, one = 1
    cdef unsigned char whole = op == nvarray_is_finite
    if type(value) is nvarray:
        a = <nvarray>value
    else:
        a = _as_array(value)
        scalar = _is_scalar_input(value)
    if a._storage.kind != FLOAT and nvarray_floor <= op <= nvarray_trunc:
        op = nvarray_positive  # Whole already, and it keeps its type.
    kind = _single_kind(a._storage.kind, op)
    if op == nvarray_library:
        loop = nvarray_library_loop_for(call, a._storage.kind)

    # The short lane: one run in, one run out, nothing to line up.
    if a._storage.kind == FLOAT or not nvarray_is_nan <= op <= nvarray_is_plus_inf:
        size = _run_size(a, a)
        column = size < 0 and out is not None
        if column:
            size = _column_run_size(a, a)
        if size >= 0 and (
            out is None
            or type(out) is nvarray
            and not scalar
            and (<nvarray>out)._storage.kind == kind
            and not (<nvarray>out)._storage.readonly
            and _lane_size(<nvarray>out, a, column) >= 0
            and _run_step(<nvarray>out) == 1
            and _run_output(a, <nvarray>out, size)
        ):
            result = _new_result(a._shape, a, kind) if out is None else <nvarray>out
            side.data, side.kind = _first_element(a), a._storage.kind
            side.steps[0] = _run_step(a)
            status = nvarray_single(
                &side, <void*>_first_element(result), kind, &one, &size, 1, op, loop
            )
            if status:
                _warn_calculation(status, name)
            return _scalar_result(result, True) if scalar else result

    # Destination: a new array, the supplied one, or a new one to convert or copy.
    if out is not None:
        out = _normalize_out(out)
    if out is None:
        result = _new_result(a._shape, a, kind)
    else:
        if type(out) is nvarray and not scalar:
            output = <nvarray>out
            if (
                output._storage.kind != kind
                or output._storage.readonly
                or not _same_dims(output, a)
                or not _direct_output_layout(output)
            ):
                output = None
        if output is None:
            if _output_fallback(out, () if scalar else a._shape, kind, casting):
                return _store_result(
                    _single(value, op, name, None, casting, call), out, casting
                )
            output = out
        apart = _strided_output_safe(a, output, _array_size(output))
        result = output if apart else _new_result(a._shape, a, kind)
    if nvarray_is_nan <= op <= nvarray_is_plus_inf and a._storage.kind != FLOAT:
        # Whole numbers are all finite, so there is one answer to repeat.
        side.data, side.kind = &whole, BOOL
        memset(side.steps, 0, sizeof(side.steps))
        op = nvarray_positive
    else:
        _array_side(a, a._ndim, &side)
    status = nvarray_single(
        &side, <void*>_first_element(result),
        kind,
        result._steps,
        result._dims, <int>result._ndim,
        op,
        loop,
    )
    if output is not None and result is not output:
        _copy_output(result, output)
        result = output
    if status:
        _warn_calculation(status, name)
    return _scalar_result(result, True) if scalar else result


cdef object _single_named(
    object value,
    int op,
    object name,
    object out,
    object casting,
    object order="C",
    bint floating=False,
    int call=0,
):
    # The named functions: check the options, then calculate.
    cdef nvarray a
    if type(casting) is not str or (casting != "same_kind" and casting != "unsafe"):
        _check_input_casting(casting, value, _ARG_MISSING, floating)
        _validate_casting(casting)
    if type(order) is not str or order != "C":
        if _keep_elementwise_order(order) and _normalize_out(out) is None:
            # Column-major input is calculated as its transpose, which is row-major.
            a = _column_major_operand(value)
            if a is not None and _prefers_column_major(a):
                if a._storage.kind != FLOAT and nvarray_floor <= op <= nvarray_trunc:
                    op = nvarray_positive
                out = _new_column_major(a, _single_kind(a._storage.kind, op))
    return _single(value, op, name, out, casting, call)


cdef inline object _library(
    object value, int call, object name, object out, object casting
):
    cdef nvarray_vector_math_scope mode
    _snapshot_vector_math(mode)
    return _single_named(value, nvarray_library, name, out, casting, "C", True, call)


def log(value, out=None, *, casting="same_kind"):
    """Compute natural logarithms elementwise.

    Vector results can differ slightly from scalar results.

    `out` reuses a writable destination. `casting` controls result-to-output
    conversion; supported rules are no, equiv, safe, same_kind, and unsafe.
    Outputs may expand the broadcast shape.
    """
    return _library(value, nvarray_call_log, "log", out, casting)


def log10(value, out=None, *, casting="same_kind"):
    """Compute base-10 logarithms elementwise.

    Vector results can differ slightly from scalar results.

    `out` reuses a writable destination. `casting` controls result-to-output
    conversion; supported rules are no, equiv, safe, same_kind, and unsafe.
    Outputs may expand the broadcast shape.
    """
    return _library(value, nvarray_call_log10, "log10", out, casting)


def log2(value, out=None, *, casting="same_kind"):
    """Compute base-2 logarithms elementwise.

    Vector results can differ slightly from scalar results.

    `out` reuses a writable destination. `casting` controls result-to-output
    conversion; supported rules are no, equiv, safe, same_kind, and unsafe.
    Outputs may expand the broadcast shape.
    """
    return _library(value, nvarray_call_log2, "log2", out, casting)


def log1p(value, out=None, *, casting="same_kind"):
    """Compute log(1 + x) elementwise.

    Vector results can differ slightly from scalar results.

    `out` reuses a writable destination. `casting` controls result-to-output
    conversion; supported rules are no, equiv, safe, same_kind, and unsafe.
    Outputs may expand the broadcast shape.
    """
    return _library(value, nvarray_call_log1p, "log1p", out, casting)


def exp(value, out=None, *, casting="same_kind"):
    """Compute exponentials elementwise.

    Vector results can differ slightly from scalar results.

    `out` reuses a writable destination. `casting` controls result-to-output
    conversion; supported rules are no, equiv, safe, same_kind, and unsafe.
    Outputs may expand the broadcast shape.
    """
    return _library(value, nvarray_call_exp, "exp", out, casting)


def expm1(value, out=None, *, casting="same_kind"):
    """Compute exp(x) - 1 elementwise.

    Vector results can differ slightly from scalar results.

    `out` reuses a writable destination. `casting` controls result-to-output
    conversion; supported rules are no, equiv, safe, same_kind, and unsafe.
    Outputs may expand the broadcast shape.
    """
    return _library(value, nvarray_call_expm1, "expm1", out, casting)


def arcsin(value, out=None, *, casting="same_kind"):
    """Compute inverse sines elementwise.

    Vector results can differ slightly from scalar results.

    `out` reuses a writable destination. `casting` controls result-to-output
    conversion; supported rules are no, equiv, safe, same_kind, and unsafe.
    Outputs may expand the broadcast shape.
    """
    return _library(value, nvarray_call_arcsin, "arcsin", out, casting)


def arcsinh(value, out=None, *, casting="same_kind"):
    """Compute inverse hyperbolic sines elementwise.

    Vector results can differ slightly from scalar results.

    `out` reuses a writable destination. `casting` controls result-to-output
    conversion; supported rules are no, equiv, safe, same_kind, and unsafe.
    Outputs may expand the broadcast shape.
    """
    return _library(value, nvarray_call_arcsinh, "arcsinh", out, casting)


def arctan(value, out=None, *, casting="same_kind"):
    """Compute inverse tangents elementwise.

    Vector results can differ slightly from scalar results.

    `out` reuses a writable destination. `casting` controls result-to-output
    conversion; supported rules are no, equiv, safe, same_kind, and unsafe.
    Outputs may expand the broadcast shape.
    """
    return _library(value, nvarray_call_arctan, "arctan", out, casting)


def sinh(value, out=None, *, casting="same_kind"):
    """Compute hyperbolic sines elementwise.

    Vector results can differ slightly from scalar results.

    `out` reuses a writable destination. `casting` controls result-to-output
    conversion; supported rules are no, equiv, safe, same_kind, and unsafe.
    Outputs may expand the broadcast shape.
    """
    return _library(value, nvarray_call_sinh, "sinh", out, casting)


def sin(value, out=None, *, casting="same_kind"):
    """Compute elementwise sines.

    Compute sines elementwise; vector results can differ slightly from scalar results.

    `out` reuses a writable destination. `casting` controls result-to-output
    conversion; supported rules are no, equiv, safe, same_kind, and unsafe.
    Outputs may expand the broadcast shape.
    """
    return _library(value, nvarray_call_sin, "sin", out, casting)


def cos(value, out=None, *, casting="same_kind"):
    """Compute elementwise cosines.

    Compute cosines elementwise; vector results can differ slightly from scalar results.

    `out` reuses a writable destination. `casting` controls result-to-output
    conversion; supported rules are no, equiv, safe, same_kind, and unsafe.
    Outputs may expand the broadcast shape.
    """
    return _library(value, nvarray_call_cos, "cos", out, casting)


def tan(value, out=None, *, casting="same_kind"):
    """Compute tangents elementwise.

    Vector results can differ slightly from scalar results.

    `out` reuses a writable destination. `casting` controls result-to-output
    conversion; supported rules are no, equiv, safe, same_kind, and unsafe.
    Outputs may expand the broadcast shape.
    """
    return _library(value, nvarray_call_tan, "tan", out, casting)


def arccos(value, out=None, *, casting="same_kind"):
    """Compute elementwise inverse cosines.

    Compute inverse cosines elementwise; vector results can differ slightly from scalar results.

    `out` reuses a writable destination. `casting` controls result-to-output
    conversion; supported rules are no, equiv, safe, same_kind, and unsafe.
    Outputs may expand the broadcast shape.
    """
    return _library(value, nvarray_call_arccos, "arccos", out, casting)


def trunc(value, out=None, *, casting="same_kind"):
    """Truncate elements toward zero.

    `out` reuses a writable destination. `casting` controls result-to-output
    conversion; supported rules are no, equiv, safe, same_kind, and unsafe.
    Outputs may expand the broadcast shape.
    """
    return _single_named(value, nvarray_trunc, "trunc", out, casting)


def abs(value, out=None, *, casting="same_kind", order="C"):
    """Return elementwise absolute values.

    Return elementwise absolute values; `absolute` is an alias.

    `out` reuses a writable destination. `casting` controls result-to-output
    conversion; supported rules are no, equiv, safe, same_kind, and unsafe.
    Outputs may expand the broadcast shape.

    `order="C"` allocates a row-major result. `order="K"` preserves layout for
    a column-major contiguous input. Other inputs use row-major allocation.
    A supplied `out` sets the result layout.
    """
    return _single_named(value, nvarray_absolute, "abs", out, casting, order)


absolute = abs


def fabs(value, out=None, *, casting="same_kind"):
    """Return elementwise absolute values as floats.

    `out` reuses a writable destination. `casting` controls result-to-output
    conversion; supported rules are no, equiv, safe, same_kind, and unsafe.
    Outputs may expand the broadcast shape.
    """
    if _operand_kind(value) != FLOAT:
        _check_input_casting(casting, value, _ARG_MISSING, floating=True)
        value = _plain_operand(value)
        value = float(value) if _is_number(value) else (<nvarray>value).astype(float)
    return _single_named(value, nvarray_absolute, "fabs", out, casting)


def negative(value, out=None, *, casting="same_kind", order="C"):
    """Negate elements; Boolean inputs are unsupported.

    `out` reuses a writable destination. `casting` controls result-to-output
    conversion; supported rules are no, equiv, safe, same_kind, and unsafe.
    Outputs may expand the broadcast shape.

    `order="C"` allocates a row-major result. `order="K"` preserves layout for
    a column-major contiguous input. Other inputs use row-major allocation.
    A supplied `out` sets the result layout.
    """
    return _single_named(value, nvarray_negative, "negative", out, casting, order)


def positive(value, out=None, *, casting="same_kind"):
    """Return an elementwise positive copy.

    Return a positive copy; Boolean inputs are unsupported.

    `out` reuses a writable destination. `casting` controls result-to-output
    conversion; supported rules are no, equiv, safe, same_kind, and unsafe.
    Outputs may expand the broadcast shape.
    """
    if _operand_kind(value) == BOOL:
        raise TypeError("Boolean positive is not supported")
    return _single_named(value, nvarray_positive, "positive", out, casting)


def invert(value, out=None, *, casting="same_kind", order="C"):
    """Invert integer bits or Boolean values elementwise.

    `out` reuses a writable destination. `casting` controls result-to-output
    conversion; supported rules are no, equiv, safe, same_kind, and unsafe.
    Outputs may expand the broadcast shape.

    `order="C"` allocates a row-major result. `order="K"` preserves layout for
    a column-major contiguous input. Other inputs use row-major allocation.
    A supplied `out` sets the result layout.
    """
    return _single_named(value, nvarray_invert, "invert", out, casting, order)


bitwise_not = invert
bitwise_invert = invert


def sqrt(value, out=None, *, casting="same_kind", order="C"):
    """Compute square roots elementwise.

    `out` reuses a writable destination. `casting` controls result-to-output
    conversion; supported rules are no, equiv, safe, same_kind, and unsafe.
    Outputs may expand the broadcast shape.

    `order="C"` allocates a row-major result. `order="K"` preserves layout for
    a column-major contiguous input. Other inputs use row-major allocation.
    A supplied `out` sets the result layout.
    """
    return _single_named(value, nvarray_square_root, "sqrt", out, casting, order, True)


def floor(value, out=None, *, casting="same_kind", order="C"):
    """Round elements toward negative infinity.

    `out` reuses a writable destination. `casting` controls result-to-output
    conversion; supported rules are no, equiv, safe, same_kind, and unsafe.
    Outputs may expand the broadcast shape.

    `order="C"` allocates a row-major result. `order="K"` preserves layout for
    a column-major contiguous input. Other inputs use row-major allocation.
    A supplied `out` sets the result layout.
    """
    return _single_named(value, nvarray_floor, "floor", out, casting, order)


def ceil(value, out=None, *, casting="same_kind"):
    """Round elements toward positive infinity.

    `out` reuses a writable destination. `casting` controls result-to-output
    conversion; supported rules are no, equiv, safe, same_kind, and unsafe.
    Outputs may expand the broadcast shape.
    """
    return _single_named(value, nvarray_ceil, "ceil", out, casting)


def rint(value, out=None, *, casting="same_kind"):
    """Round elements to the nearest even integers.

    Round elements to the nearest integer as floats, with ties to even.

    `out` reuses a writable destination. `casting` controls result-to-output
    conversion; supported rules are no, equiv, safe, same_kind, and unsafe.
    Outputs may expand the broadcast shape.
    """
    return _single_named(value, nvarray_rint, "rint", out, casting, "C", True)


def sign(value, out=None, *, casting="same_kind"):
    """Return the sign of each element.

    `out` reuses a writable destination. `casting` controls result-to-output
    conversion; supported rules are no, equiv, safe, same_kind, and unsafe.
    Outputs may expand the broadcast shape.
    """
    return _single_named(value, nvarray_sign, "sign", out, casting)


cdef object _RADIAN = math.pi / 180.0
cdef object _DEGREE = 180.0 / math.pi


cdef object _scaled(
    object value, object factor, object name, object out, object casting
):
    # Only an overflow is worth a warning here, as in NumPy.
    cdef int found = 0
    if type(casting) is not str or casting != "same_kind":
        _check_input_casting(casting, value, _ARG_MISSING, floating=True)
        _validate_casting(casting)
    result = _calculate(
        _plain_operand(value), factor, nvarray_multiply, out, casting, &found
    )
    if found & nvarray_overflow:
        _warn_calculation(nvarray_overflow, name)
    return result


def radians(value, out=None, *, casting="same_kind"):
    """Convert angles from degrees to radians.

    Convert angles from degrees to float64 radians; `deg2rad` is an alias.

    `out` reuses a writable destination. `casting` controls result-to-output
    conversion; supported rules are no, equiv, safe, same_kind, and unsafe.
    Outputs may expand the broadcast shape.
    """
    return _scaled(value, _RADIAN, "radians", out, casting)


def degrees(value, out=None, *, casting="same_kind"):
    """Convert angles from radians to degrees.

    Convert angles from radians to float64 degrees; `rad2deg` is an alias.

    `out` reuses a writable destination. `casting` controls result-to-output
    conversion; supported rules are no, equiv, safe, same_kind, and unsafe.
    Outputs may expand the broadcast shape.
    """
    return _scaled(value, _DEGREE, "degrees", out, casting)


deg2rad = radians
rad2deg = degrees


def round(value, decimals=0, out=None):
    """Round elements to the specified decimal places.

    Round to decimal places with ties to even; `around` is an alias.
    Boolean inputs retain their type at zero decimal places. Nonzero decimal
    places require numeric input. Integer inputs retain their integer type.

    Scaling can differ from Python's scalar `round` and can overflow for
    extreme magnitudes. `out` reuses a writable destination with the exact
    result shape and permits conversion to its dtype. A Python scalar result
    has no array-shaped output.
    """
    cdef nvarray a, output = None
    cdef double scale
    cdef int kind
    cdef object digits = operator.index(decimals), result
    out = _normalize_out(out)
    a = _as_array(value)
    kind = a._storage.kind
    if kind == BOOL and digits != 0:
        raise TypeError("decimal rounding is not supported for Boolean arrays")
    if out is not None:
        output = _require_output(out, _is_scalar_input(value))
        if output._shape != a._shape:
            raise ValueError("out has an incompatible shape")
    if digits == 0 or (kind == INT and digits > 0):
        return _single(
            value,
            nvarray_rint if kind == FLOAT else nvarray_positive,
            "round",
            output,
            "unsafe",
        )
    scale = (
        INFINITY
        if builtins.abs(digits) > 308
        else c_pow(10.0, <double>builtins.abs(digits))
    )
    if kind != FLOAT:
        a = a.astype(float)
    if digits > 0:
        result = divide(rint(multiply(a, scale)), scale)
    else:
        result = multiply(rint(divide(a, scale)), scale)
    if kind == INT:
        result = (<nvarray>result).astype(int)
    if _is_scalar_input(value):
        result = _scalar_result(result, True)
    return result if output is None else _store_result(result, output, "unsafe", False)


around = round


def square(value, out=None, *, casting="same_kind", order="C"):
    """Return elementwise squares.

    `out` reuses a writable destination. `casting` controls result-to-output
    conversion; supported rules are no, equiv, safe, same_kind, and unsafe.
    Outputs may expand the broadcast shape.

    `order="C"` allocates a row-major result. `order="K"` preserves layout for
    a column-major contiguous input. Other inputs use row-major allocation.
    A supplied `out` sets the result layout.
    """
    cdef int found = 0
    cdef object result
    if type(casting) is not str or casting != "same_kind":
        if casting in ("no", "equiv") and _operand_kind(value) == BOOL:
            raise TypeError("Boolean squares require integer promotion")
        _check_input_casting(casting, value, _ARG_MISSING, floating=False)
        _validate_casting(casting)
    cdef nvarray a
    if type(order) is not str or order != "C":
        if _keep_elementwise_order(order) and _normalize_out(out) is None:
            a = _column_major_operand(value)
            if a is not None and _prefers_column_major(a):
                out = _new_column_major(
                    a, INT if a._storage.kind == BOOL else a._storage.kind
                )
    value = _plain_operand(value)
    if PyBool_Check(value):
        value = int(value)
    elif not _is_number(value) and (<nvarray>value)._storage.kind == BOOL:
        value = (<nvarray>value).astype(int)
    result = _calculate(value, value, nvarray_multiply, out, casting, &found)
    if found:
        _warn_calculation(found, "square")
    return result


def isnan(value, out=None, *, casting="same_kind", order="C"):
    """Test elementwise for NaN.

    `out` reuses a writable destination. `casting` controls result-to-output
    conversion; supported rules are no, equiv, safe, same_kind, and unsafe.
    Outputs may expand the broadcast shape.

    `order="C"` allocates a row-major result. `order="K"` preserves
    column-major layout for column-major contiguous inputs and allocates
    row-major results otherwise. A supplied `out` sets the result layout.
    """
    return _single_named(value, nvarray_is_nan, "isnan", out, casting, order)


def isinf(value, out=None, *, casting="same_kind", order="C"):
    """Test elements for infinite values.

    Test elementwise for positive or negative infinity.

    `out` reuses a writable destination. `casting` controls result-to-output
    conversion; supported rules are no, equiv, safe, same_kind, and unsafe.
    Outputs may expand the broadcast shape.

    `order="C"` allocates a row-major result. `order="K"` preserves
    column-major layout for column-major contiguous inputs and allocates
    row-major results otherwise. A supplied `out` sets the result layout.
    """
    return _single_named(value, nvarray_is_inf, "isinf", out, casting, order)


def isfinite(value, out=None, *, casting="same_kind", order="C"):
    """Test elementwise for finite values.

    `out` reuses a writable destination. `casting` controls result-to-output
    conversion; supported rules are no, equiv, safe, same_kind, and unsafe.
    Outputs may expand the broadcast shape.

    `order="C"` allocates a row-major result. `order="K"` preserves
    column-major layout for column-major contiguous inputs and allocates
    row-major results otherwise. A supplied `out` sets the result layout.
    """
    return _single_named(value, nvarray_is_finite, "isfinite", out, casting, order)


def signbit(value, out=None, *, casting="same_kind", order="C"):
    """Test the sign bit of each element.

    `out` reuses a writable destination. `casting` controls result-to-output
    conversion; supported rules are no, equiv, safe, same_kind, and unsafe.
    Integer and Boolean inputs require a conversion-permitting casting rule.
    Outputs may expand the broadcast shape.

    `order="C"` allocates a row-major result. `order="K"` preserves
    column-major layout for column-major contiguous inputs and allocates
    row-major results otherwise. A supplied `out` sets the result layout.
    """
    return _single_named(value, nvarray_sign_bit, "signbit", out, casting, order, True)


def isneginf(value, out=None, *, order="C"):
    """Test elementwise for negative infinity.

    `out` reuses a writable destination. Its shape must match the result.
    Reduction outputs permit dtype conversion.

    `order="C"` allocates a row-major result. `order="K"` preserves
    column-major layout for column-major contiguous inputs and allocates
    row-major results otherwise. A supplied `out` sets the result layout.
    """
    return _single_named(value, nvarray_is_minus_inf, "isneginf", out, "unsafe", order)


def isposinf(value, out=None, *, order="C"):
    """Test elementwise for positive infinity.

    `out` reuses a writable destination. Its shape must match the result.
    Reduction outputs permit dtype conversion.

    `order="C"` allocates a row-major result. `order="K"` preserves
    column-major layout for column-major contiguous inputs and allocates
    row-major results otherwise. A supplied `out` sets the result layout.
    """
    return _single_named(value, nvarray_is_plus_inf, "isposinf", out, "unsafe", order)


def logical_not(value, out=None, *, casting="same_kind", order="C"):
    """Compute elementwise logical NOT.

    `out` reuses a writable destination. `casting` controls result-to-output
    conversion; supported rules are no, equiv, safe, same_kind, and unsafe.
    Outputs may expand the broadcast shape.

    `order="C"` allocates a row-major result. `order="K"` preserves layout for
    a column-major contiguous input. Other inputs use row-major allocation.
    A supplied `out` sets the result layout.
    """
    return _single_named(value, nvarray_logical_not, "logical_not", out, casting, order)


cdef object _float_pair(
    object left, object right, int op, object name, object out, object casting
):
    # hypot and arctan2: the math library's loops read only float64.
    if type(casting) is not str or casting != "same_kind":
        _check_input_casting(casting, left, right, floating=True)
        _validate_casting(casting)
    left = _power_operand(_plain_operand(left))
    right = _power_operand(_plain_operand(right))
    return _calculate(left, right, op, out, casting)


def hypot(left, right, out=None, *, casting="same_kind"):
    """Return the elementwise Euclidean hypotenuse.

    `out` reuses a writable destination. `casting` controls result-to-output
    conversion; supported rules are no, equiv, safe, same_kind, and unsafe.
    Outputs may expand the broadcast shape.
    """
    return _float_pair(left, right, nvarray_hypot, "hypot", out, casting)


def arctan2(left, right, out=None, *, casting="same_kind"):
    """Compute quadrant-aware inverse tangents.

    Return the quadrant-aware inverse tangent; vector results can differ slightly from scalar results.

    `out` reuses a writable destination. `casting` controls result-to-output
    conversion; supported rules are no, equiv, safe, same_kind, and unsafe.
    Outputs may expand the broadcast shape.
    """
    cdef nvarray_vector_math_scope mode
    _snapshot_vector_math(mode)
    return _float_pair(left, right, nvarray_arctan2, "arctan2", out, casting)
