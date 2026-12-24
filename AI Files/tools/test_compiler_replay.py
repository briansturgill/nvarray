"""Mutation tests for independent per-compiler checks and source proofs."""

import pytest

from compiler_proofs import comparison_reason, conversion_reason, direct_adapters
from compiler_records import pgo_counts
from compiler_replay import check_sites
from frontier_proofs import static_exclusions


def test_static_template_requires_every_disabled_reference():
    arms = [
        dict(
            source="nvarray/_platform.pxi",
            line=start,
            last=end,
            directive="elif",
            selected=False,
        )
        for start, end in ((3109, 3110), (3328, 3339), (8353, 8356))
    ]

    def excluded():
        return {symbol for symbol, *_ in static_exclusions(arms)}

    assert "nvarray_round_common" in excluded()
    for arm in arms:
        arm["selected"] = True
        assert "nvarray_round_common" not in excluded()
        arm["selected"] = False
    arms[-1]["last"] = 8354
    assert "nvarray_round_common" not in excluded()


@pytest.mark.parametrize(
    "source,skip",
    [
        ("float", False),
        ("double", False),
        ("unsigned long", False),
        ("unsigned char", True),
        ("long", True),
    ],
)
def test_int_validation_specialization(source, skip):
    signature = (
        f"bool nvarray_numpy_fits_int64<{source}, false, 1>(char const*, long, long)"
    )
    assert bool(conversion_reason(signature, "aarch64-linux")) is skip


def test_comparison_provider_requires_selected_directive():
    points = [
        dict(source="nvarray/_kernels/arithmetic.cpp", line=i, selected=True)
        for i in (706, 708)
    ]
    fixed = "nvarray_paired_compare_block<8, true, 2>(double const*)"
    assert not comparison_reason(fixed, points)
    assert comparison_reason(fixed.replace("<8", "<20"), points)
    points[1]["line"] = 710
    assert comparison_reason(fixed, points)
    points[1]["selected"] = False
    assert not comparison_reason(fixed, points)


@pytest.mark.parametrize(
    "change", [None, "different return", "duplicate", "no hit", "wrong line"]
)
def test_pgo_forwarding_call(tmp_path, change):
    source = tmp_path / "_core.cpp"
    parent = "__pyx_getprop_7nvarray_5_core_property"
    wrapper = "__pyx_pw_7nvarray_5_core_property_1__get__"
    code = (
        f"static PyObject *{wrapper}(PyObject *o) {{\n  return o;\n}}\n"
        f"static PyObject *{parent}(PyObject *o) {{\n"
        f"  return {wrapper}(o);\n}}\n"
    )
    if change == "different return":
        code = code.replace(f"return {wrapper}(o)", "return o")
    source.write_text(code)
    rows = [
        dict(
            generated_source="nvarray/_core.cpp",
            generated_line=line,
            function=f"object * __cdecl {name}(object *)",
            calls=count,
        )
        for name, line, count in ((parent, 5, 3), (wrapper, 1, 0))
    ]
    if change == "duplicate":
        rows.append(rows[-1])
    elif change == "no hit":
        rows[0]["calls"] = 0
    elif change == "wrong line":
        rows[0]["generated_line"] = 1
    assert bool(direct_adapters(source, rows)) == (change is None)


@pytest.mark.parametrize("dropped", ["0.1", "10.0", "100.0", ""])
def test_lossy_pgo_merge(tmp_path, dropped):
    (tmp_path / "merge.log").write_text(
        f"{dropped}% of the counts were dropped due to overflow"
    )
    with pytest.raises(ValueError):
        pgo_counts(tmp_path)


@pytest.mark.parametrize("kind", ["dead body", "fixed direction", "wrong site"])
def test_compiler_observation_against_proof(kind):
    site = dict(id="site", source="item", line="100", column="3")
    row = dict(id="other" if kind == "wrong site" else "site", entered=1, rejected=0)
    dead = {("item", 100): "unreachable"} if kind == "dead body" else {}
    guards = {("item", 100, 3): (False, "fixed")} if kind == "fixed direction" else {}
    with pytest.raises(ValueError):
        check_sites([row], [site], {}, "build", dead, guards)
