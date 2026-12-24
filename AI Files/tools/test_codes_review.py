"""Check typed operation exclusions and boundary-specific dispatch."""

import pytest

import codes_review as codes
import layout_review as layout
import option_review as options
import path_coverage as pc
import probe_review


@pytest.mark.parametrize("host", pc.HOSTS)
@pytest.mark.parametrize("mode", ["common", "native"])
def test_binary64_and_portable_provider(host, mode):
    points = pc.document(
        probe_review.CURRENT / (host + "-" + mode) / "path-sites.json.gz"
    )
    common = mode == "common"
    rules = codes.rules(points, True, common, host)
    assert (("nvarray/_binary_math.pxi", 2514, 0) in rules) == common
    assert rules["nvarray/_array.pxi", 3300, 0][0] is None
    assert rules["nvarray/_binary_math.pxi", 554, 32][0] is False
    (arm,) = [
        p
        for p in points
        if p["source"] == "nvarray/_kernels/platform.h"
        and p["line"] in (37, 41, 49)
        and p.get("selected")
    ]
    arm["selected"] = False
    with pytest.raises(ValueError):
        codes.rules(points, True, common, host)


def test_float_assignments_and_mask_boundaries():
    assert layout.expected(
        ("assign", 17, 19, -2, "bool", "scalar"), "fred", "native"
    ) == {781: 323, 1335: 323}
    assert layout.expected(("mask", 16, -1, 0, True), "bill", "common") == {}
    assert layout.expected(("mask", 16, -1, 1, True), "bill", "common") == {814: 1}
    assert layout.expected(("bytes", 16, 8, "int", "F", True), "fluffy", "common") == {
        2334: 8,
        2335: 128,
    }
    assert layout.expected(("bytes", 16, 8, "int", "F", False), "fluffy", "common") == {
        2315: 1
    }


@pytest.mark.parametrize("host", pc.HOSTS)
def test_vector_paths_and_optional_destination(host):
    def check(n, layout):
        return options.expected(("bits", "bitwise_and", n, -1, layout), host, "native")

    x64 = host in ("bill", "george2")
    assert check(16, "none") == {}
    assert check(129, "none") == ({7780: 32} if x64 else {7737: 16})
    assert 5311 in check(129, "tuple")
    assert 5311 not in check(16, "array")
    assert check(0, "tuple") == {}
    assert (
        options.expected(("bits", "bitwise_and", 129, -1, "tuple"), host, "common")
        == {}
    )


def test_aliases_and_missing_outputs():
    assert (
        options.expected(("special", "copysign", 1, True, "backward"), "fred", "native")
        == {}
    )
    assert options.expected(
        ("special", "copysign", 3, True, "backward"), "fred", "native"
    ) == {2451: 1}
    assert options.expected(
        ("special", "fmax", 3, False, "missing"), "fluffy", "common"
    ) == {2441: 1}
