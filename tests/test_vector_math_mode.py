"""Check the transcendental math switch and scalar layout consistency."""

import os
import subprocess
import sys
from contextvars import Context, copy_context

import numpy as np
import pytest

import nvarray as nv
from benchmarks.full_benchmark import VECTOR_MATH_SETTINGS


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
            scalar = np.asarray(nv.exp(values)).view(np.uint64)
        with nv.vector_math(True):
            vector = np.asarray(nv.exp(values)).view(np.uint64)

        nested = []

        class SwitchingInput:
            def __buffer__(self, flags):
                nv.set_vector_math(True)
                nested.append(nv.exp(values))
                return memoryview(values)

        nv.set_vector_math(False)
        out = nv.empty(len(values)) if reuse_output else None
        result = nv.exp(SwitchingInput(), out=out)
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
        "sin", "cos", "tan", "arcsin", "arccos", "arctan", "arcsinh", "sinh",
        "exp", "expm1", "log", "log1p", "log2", "log10", "arctan2", "power",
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

    np.testing.assert_array_equal(np.asarray(function(*packed)).view(np.uint64), reference)
    np.testing.assert_array_equal(np.asarray(function(*stepped)).view(np.uint64), reference)
    reversed_result = function(*(operand[::-1] for operand in packed))
    np.testing.assert_array_equal(np.asarray(reversed_result).view(np.uint64), reference[::-1])
    out = nv.empty(2 * values.size)[::2]
    assert function(*packed, out=out) is out
    np.testing.assert_array_equal(np.asarray(out).view(np.uint64), reference)
    assert function(*packed, out=packed[0]) is packed[0]
    np.testing.assert_array_equal(np.asarray(packed[0]).view(np.uint64), reference)


@nv.vector_math(False)
def test_repeated_log10_keeps_scalar_bits_and_domain_warning():
    values = np.abs((np.arange(3072) % 161 - 80) / 100) + 0.125
    source = nv.array(values.tolist())
    expected = np.array([nv.log10(float(x)) for x in values]).view(np.uint64)
    np.testing.assert_array_equal(np.asarray(nv.log10(source)).view(np.uint64), expected)
    aliased = source.copy()
    assert nv.log10(aliased, out=aliased) is aliased
    np.testing.assert_array_equal(np.asarray(aliased).view(np.uint64), expected)

    source[-1] = -1.0
    with pytest.warns(RuntimeWarning, match="invalid value encountered in log10"):
        assert nv.log10(source, out=source) is source
    np.testing.assert_array_equal(np.asarray(source[:-1]).view(np.uint64), expected[:-1])
    assert np.isnan(source[-1])
