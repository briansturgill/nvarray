"""Check the transcendental math switch and scalar layout consistency."""

import os
import platform
import subprocess
import sys
from contextvars import Context, copy_context

import numpy as np
import pytest

import nvarray as nv
from benchmarks.full_benchmark import VECTOR_MATH_SETTINGS
from benchmarks.math_bench import OPERATIONS, inputs_for


@pytest.mark.parametrize("setting", [None, "0", "1"])
def test_vector_math_switch_at_import(setting):
    env = os.environ.copy()
    if setting is None:
        env.pop("NVARRAY_VECTOR_MATH", None)
    else:
        env["NVARRAY_VECTOR_MATH"] = setting
    code = """\
import os
import sys
import nvarray as nv

requested = sys.argv[1] == "1"
assert nv.get_vector_math() is requested
os.environ["NVARRAY_VECTOR_MATH"] = "0" if requested else "1"
assert nv.get_vector_math() is requested
assert nv.set_vector_math(not requested) is None
assert nv.get_vector_math() is not requested
"""
    subprocess.run([sys.executable, "-c", code, setting or ""], env=env, check=True)


def test_vector_math_context_restores_mode_and_isolates_contexts():
    previous = nv.get_vector_math()
    try:
        nv.set_vector_math(False)
        with pytest.raises(RuntimeError, match="inside vector math"):
            with nv.vector_math(True):
                assert nv.get_vector_math() is True
                copied = copy_context()
                assert Context().run(nv.get_vector_math) is False
                with nv.vector_math(False):
                    assert nv.get_vector_math() is False
                assert nv.get_vector_math() is True
                raise RuntimeError("inside vector math")
        assert nv.get_vector_math() is False
        assert copied.run(nv.get_vector_math) is True
        with nv.vector_math(False):
            nv.set_vector_math(True)
            assert nv.get_vector_math() is False
        assert nv.get_vector_math() is True
    finally:
        nv.set_vector_math(previous)


@pytest.mark.parametrize("invalid", [None, 0, 1, "true", np.bool_(True)])
def test_vector_math_validates_booleans(invalid):
    previous = nv.get_vector_math()
    for operation in (nv.set_vector_math, nv.vector_math):
        with pytest.raises(TypeError, match="enabled must be a bool"):
            operation(invalid)
    assert nv.get_vector_math() is previous


@pytest.mark.parametrize("reuse_output", [False, True])
def test_vector_math_operation_keeps_entry_mode(reuse_output):
    values = np.linspace(0.01, 10, 1025)
    previous = nv.get_vector_math()
    try:
        with nv.vector_math(False):
            scalar = np.asarray(nv.exp(nv.asarray(values))).view(np.uint64)
        with nv.vector_math(True):
            vector = np.asarray(nv.exp(nv.asarray(values))).view(np.uint64)

        nested = []

        class SwitchingNumber:
            def __float__(self):
                nv.set_vector_math(True)
                nested.append(nv.exp(nv.asarray(values)))
                return values[0].item()

        nv.set_vector_math(False)
        out = nv.empty(len(values)) if reuse_output else None
        numbers = [SwitchingNumber(), *values[1:].tolist()]
        result = nv.exp(numbers, out=out)
        assert nested and nv.get_vector_math() is True
        np.testing.assert_array_equal(np.asarray(result).view(np.uint64), scalar)
        np.testing.assert_array_equal(np.asarray(nested[-1]).view(np.uint64), vector)
    finally:
        nv.set_vector_math(previous)


@pytest.mark.parametrize("backend", ["nvarray"])
@pytest.mark.parametrize("name", VECTOR_MATH_SETTINGS)
def test_vector_math_setting_benchmark(benchmark, backend, name):
    previous = nv.get_vector_math()
    if name == "get_vector_math":
        assert benchmark(nv.get_vector_math) is previous
    elif name == "set_vector_math":
        try:
            benchmark(nv.set_vector_math, not previous)
        finally:
            nv.set_vector_math(previous)
    else:

        def run():
            with nv.vector_math(not previous):
                pass

        benchmark(run)


@pytest.mark.parametrize(
    "name",
    (
        "sin",
        "cos",
        "tan",
        "arcsin",
        "arccos",
        "arctan",
        "arcsinh",
        "sinh",
        "exp",
        "expm1",
        "log",
        "log1p",
        "log2",
        "log10",
        "arctan2",
        "power",
    ),
)
@nv.vector_math(False)
def test_scalar_math_matches_across_layouts(name):
    function = getattr(nv, name)
    values = np.linspace(0.01, 0.99, 1025)
    inputs = (values, values[::-1] + 0.1) if name in ("arctan2", "power") else (values,)
    packed = tuple(nv.array(values) for values in inputs)
    stepped = tuple(nv.array(np.repeat(values, 2))[::2] for values in inputs)
    reference = np.array(
        [function(*(float(v) for v in row)) for row in zip(*inputs)]
    ).view(np.uint64)

    np.testing.assert_array_equal(
        np.asarray(function(*packed)).view(np.uint64), reference
    )
    np.testing.assert_array_equal(
        np.asarray(function(*stepped)).view(np.uint64), reference
    )
    reversed_result = function(*(operand[::-1] for operand in packed))
    np.testing.assert_array_equal(
        np.asarray(reversed_result).view(np.uint64), reference[::-1]
    )
    out = nv.empty(2 * values.size)[::2]
    assert function(*packed, out=out) is out
    np.testing.assert_array_equal(np.asarray(out).view(np.uint64), reference)
    assert function(*packed, out=packed[0]) is packed[0]
    np.testing.assert_array_equal(np.asarray(packed[0]).view(np.uint64), reference)


@pytest.mark.parametrize("size", [63, 64, 65, 127, 128, 129, 1025])
@pytest.mark.parametrize("reverse", [False, True])
def test_arccos_mixed_domain_layouts(size, reverse):
    values = np.linspace(-1.0, 1.0, size)
    values[1:5] = [-0.0, 0.0, np.nextafter(1.0, 0.0), -(2.0**-30)]
    source = nv.array(values)[:: -1 if reverse else 1]
    with nv.vector_math(False):
        scalar = np.asarray(nv.arccos(source)).copy()
    expected = np.arccos(values[::-1] if reverse else values)
    np.testing.assert_array_max_ulp(scalar, expected, maxulp=4)
    with nv.vector_math(True):
        result = np.asarray(nv.arccos(source)).copy()
        np.testing.assert_array_max_ulp(result, scalar, maxulp=4)
        np.testing.assert_array_equal(np.signbit(result), np.signbit(scalar))
        out = nv.empty(size)
        assert nv.arccos(source, out=out) is out
        assert out.tobytes() == result.tobytes()
        assert nv.arccos(source, out=source) is source
        assert source.tobytes() == result.tobytes()


@pytest.mark.parametrize("edge", [-1.0, 1.0, 2.0**-20])
def test_arccos_other_blocks_can_still_vectorize(edge):
    # Use the provider itself as the control. Scalar-only builds and providers
    # without a distinct 32-element vector result still check the ULP limit.
    data = np.linspace(0.1, 0.9, 1025)
    data[0] = edge
    source = nv.array(data)
    with nv.vector_math(False):
        scalar = np.asarray(nv.arccos(source)).copy()
    with nv.vector_math(True):
        result = np.asarray(nv.arccos(source)).copy()
        control = nv.arccos(source[32:64])
    np.testing.assert_array_max_ulp(result, scalar, maxulp=4)
    if control.tobytes() != scalar[32:64].tobytes():
        assert result[32:64].tobytes() != scalar[32:64].tobytes()


@pytest.mark.parametrize("count", [127, 128, 129, 1025])
def test_arccos_near_endpoint_density(count):
    data = np.linspace(0.1, 0.9, 1025)
    data[:count] = np.linspace(0.991, 1.0, count)
    source = nv.array(data)
    with nv.vector_math(False):
        scalar = np.asarray(nv.arccos(source)).copy()
    with nv.vector_math(True):
        result = np.asarray(nv.arccos(source)).copy()
        assert nv.arccos(source, out=source) is source
    assert source.tobytes() == result.tobytes()
    np.testing.assert_array_max_ulp(result, scalar, maxulp=4)


@pytest.mark.filterwarnings("ignore:invalid value encountered:RuntimeWarning")
@pytest.mark.parametrize("bad", [1.01, -1.01, np.inf, np.nan])
def test_arccos_outside_domain_at_end(bad):
    source = nv.linspace(-1.0, 1.0, 1025)
    source[-1] = bad
    with nv.vector_math(False):
        scalar = np.asarray(nv.arccos(source)).copy()
    with nv.vector_math(True):
        assert nv.arccos(source, out=source) is source
    assert np.isnan(source[-1])
    np.testing.assert_array_max_ulp(np.asarray(source)[:-1], scalar[:-1], maxulp=4)


@nv.vector_math(False)
def test_repeated_log10_keeps_scalar_bits_and_domain_warning():
    values = np.abs((np.arange(3072) % 161 - 80) / 100) + 0.125
    source = nv.array(values.tolist())
    expected = np.array([nv.log10(float(x)) for x in values]).view(np.uint64)
    np.testing.assert_array_equal(
        np.asarray(nv.log10(source)).view(np.uint64), expected
    )
    aliased = source.copy()
    assert nv.log10(aliased, out=aliased) is aliased
    np.testing.assert_array_equal(np.asarray(aliased).view(np.uint64), expected)

    source[-1] = -1.0
    with pytest.warns(RuntimeWarning, match="invalid value encountered in log10"):
        assert nv.log10(source, out=source) is source
    np.testing.assert_array_equal(
        np.asarray(source[:-1]).view(np.uint64), expected[:-1]
    )
    assert np.isnan(source[-1])


@pytest.mark.parametrize("name", OPERATIONS)
def test_native_vector_backend_changes_bits(name):
    from nvarray import _core

    if _core._common_kernels:
        pytest.skip("requires a native build")
    machine = platform.machine().lower()
    x64 = machine in ("amd64", "x86_64")
    arm64 = machine in ("arm64", "aarch64")
    if sys.platform == "linux" and (x64 or arm64):
        import ctypes

        libc, version = platform.libc_ver()
        minimum = (2, 35) if x64 else (2, 39)
        if libc != "glibc" or tuple(map(int, version.split("."))) < minimum:
            pytest.skip("requires the current native glibc vector backend")
        try:
            ctypes.CDLL("libmvec.so.1")
        except OSError:
            pytest.skip("the platform vector library is unavailable")
    elif not (
        (sys.platform == "win32" and (x64 or arm64))
        or (sys.platform == "darwin" and arm64)
    ):
        pytest.skip("requires a supported native vector backend")
    if x64:
        from numpy._core._multiarray_umath import __cpu_features__

        required = ("AVX", "FMA3", "SSE42")
        if sys.platform == "linux":
            required += ("AVX2",)
        if not all(__cpu_features__.get(key, False) for key in required):
            pytest.skip("requires the CPU features of the native vector backend")

    function = getattr(nv, name)
    size = 1025
    args = tuple(nv.array(values) for values in inputs_for(name, size))
    with nv.vector_math(False):
        scalar = np.asarray(function(*args)).copy()
    with nv.vector_math(True):
        vector = np.asarray(function(*args)).copy()
        assert np.any(vector.view(np.uint64) != scalar.view(np.uint64))
        np.testing.assert_array_max_ulp(vector, scalar, maxulp=4)
        out = nv.empty(size)
        assert function(*args, out=out) is out
        reused = np.asarray(out).copy()
        assert np.any(reused.view(np.uint64) != scalar.view(np.uint64))
        np.testing.assert_array_max_ulp(reused, scalar, maxulp=4)
        assert function(*args, out=out) is out
        np.testing.assert_array_equal(
            np.asarray(out).view(np.uint64), reused.view(np.uint64)
        )
    with nv.vector_math(False):
        np.testing.assert_array_equal(
            np.asarray(function(*args)).view(np.uint64), scalar.view(np.uint64)
        )


@pytest.mark.skipif(
    sys.platform != "darwin" or platform.machine().lower() != "arm64",
    reason="Apple Silicon floating-point environment",
)
@pytest.mark.parametrize(
    "name, values, exponent",
    (
        ("log2", [0.125, 0.5, 1.0, 2.0, 16.0], None),
        ("power", [16.0, 256.0, 0.0625], 0.25),
    ),
)
def test_darwin_vector_math_exact_binary_powers(name, values, exponent):
    import ctypes
    import gc

    env = ctypes.CDLL(None)
    saved = (ctypes.c_uint64 * 8)()
    assert env.fegetenv(ctypes.byref(saved)) == 0
    source = nv.array(np.resize(values, 65))
    args = (source,) if exponent is None else (source, nv.full(65, exponent))
    function = getattr(nv, name)
    out = nv.empty(65)
    gc_enabled = gc.isenabled()
    gc.disable()
    observed = []
    try:
        assert env.fesetround(0) == 0
        for enabled in (False, True):
            with nv.vector_math(enabled):
                assert env.feclearexcept(31) == 0
                result = function(*args, out=out)
                # Whether something was rounded on the way doesn't matter.
                status = env.fetestexcept(31 & ~0x10)
                observed.append((result.tobytes(), status))
        assert observed[0] == observed[1]
    finally:
        assert env.fesetenv(ctypes.byref(saved)) == 0
        if gc_enabled:
            gc.enable()
