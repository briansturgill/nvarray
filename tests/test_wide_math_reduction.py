"""Reference values for the binary64 range-reduction paths."""

import numpy as np
import nvarray as nv
import pytest


EXP_INPUT = (
    "-0x1.5de0000000000p+9",
    "0x1.4333333333333p+5",
    "-0x1.0000000000001p+0",
    "0x1.0000000000000p+0",
    "-0x1.9a33333333333p+8",
    "0x1.999999999999ap-5",
    "0x1.9100000000000p+6",
    "0x1.5e00000000000p+9",
    "-0x1.5e00000000000p+9",
    "0x1.0000000000001p+0",
    "-0x1.0000000000000p-7",
    "-0x1.4000000000000p+0",
)
EXP_OUTPUT = (
    "0x1.639bb8c099236p-1010",
    "0x1.37e31307d1c87p+58",
    "0x1.78b56362cef36p-2",
    "0x1.5bf0a8b145769p+1",
    "0x1.2764bbd6aef2bp-592",
    "0x1.0d201a422a433p+0",
    "0x1.8c39b9134bac4p+144",
    "0x1.d945df4f8ec8ep+1009",
    "0x1.14f2b0fb9307fp-1010",
    "0x1.5bf0a8b14576bp+1",
    "0x1.fc03fd56aa225p-1",
    "0x1.25618372a584fp-2",
)
POWER_BASE = (
    "0x1.a56e0c2ac7f75p-44",
    "0x1.546d8f9ed26e1p+27",
    "0x1.c28f5c28f5c29p-3",
    "0x1.0000000000000p-710",
    "0x1.4666666666666p+4",
    "0x1.0000000000000p-5",
    "0x1.3333333333333p+0",
    "0x1.0000000000000p+10",
    "0x1.0000000000000p+710",
    "0x1.e666666666666p-1",
    "0x1.0000000000001p+0",
    "0x1.4020000000000p+13",
)
POWER_EXPONENT = (
    "0x1.47ae147ae147bp-5",
    "-0x1.6666666666666p-1",
    "0x1.e666666666666p+0",
    "0x1.ae147ae147ae1p-2",
    "0x1.4cccccccccccdp+0",
    "0x1.0000000000000p+1",
    "0x1.0000000000000p-1",
    "0x1.b333333333333p+0",
    "-0x1.0f5c28f5c28f6p-1",
    "0x1.ae147ae147ae1p-3",
    "0x1.051eb851eb852p-1",
    "0x1.e666666666666p+0",
)
POWER_OUTPUT = (
    "0x1.346c4167a12dep-2",
    "0x1.c17e4c120ae7cp-20",
    "0x1.cd4f67dcd1ca0p-5",
    "0x1.bdb8cdadbe15cp-299",
    "0x1.93484773465acp+5",
    "0x1.0000000000000p-10",
    "0x1.186f174f88472p+0",
    "0x1.ffffffffffffdp+16",
    "0x1.9fdf8bcce52dep-377",
    "0x1.fa83b8ff519c0p-1",
    "0x1.0000000000001p+0",
    "0x1.3df7973e390f9p+25",
)


def _matrix(values):
    return np.array([float.fromhex(value) for value in values]).reshape(4, 3)


@pytest.mark.parametrize("reversed_view", (False, True))
@pytest.mark.parametrize(
    "op, inputs, expected",
    [
        (nv.exp, (EXP_INPUT,), EXP_OUTPUT),
        (nv.power, (POWER_BASE, POWER_EXPONENT), POWER_OUTPUT),
    ],
)
def test_wide_math_reduction(op, inputs, expected, reversed_view):
    args = tuple(nv.array(_matrix(values)) for values in inputs)
    reference = _matrix(expected)
    if reversed_view:
        args = tuple(value[::-1, ::-1] for value in args)
        reference = reference[::-1, ::-1]

    np.testing.assert_array_equal(np.asarray(op(*args)).view(np.uint64), reference.view(np.uint64))
    output = nv.empty(reference.shape)
    assert op(*args, out=output) is output
    np.testing.assert_array_equal(np.asarray(output).view(np.uint64), reference.view(np.uint64))

    first, *rest = args
    assert op(first, *rest, out=first) is first
    np.testing.assert_array_equal(np.asarray(first).view(np.uint64), reference.view(np.uint64))
