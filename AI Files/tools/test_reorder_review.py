"""Keep per-build reordering and private pickle helper proofs narrow."""

import pytest

import path_coverage as pc
import private_review as private
import probe_review
import reorder_review as rr


@pytest.mark.parametrize("host", pc.HOSTS)
def test_portable_reorder_arms(host):
    points = pc.document(
        probe_review.CURRENT / (host + "-common") / "path-sites.json.gz"
    )
    rules = rr.rules(points, True, True, host)
    if host in ("fluffy", "george2"):
        assert not rules
    else:
        assert rules[rr.PLATFORM, 10078, 0][0] is True
        assert rules[rr.PLATFORM, 10081, 0][0] is None
        assert rules[rr.OPERATORS, 2955, 27][0] is False
    (last,) = [p for p in points if p["source"] == rr.PLATFORM and p["line"] == 8953]
    last["selected"] = not last["selected"]
    with pytest.raises(ValueError):
        rr.rules(points, True, True, host)


def test_caller_proof_limits():
    name = "__int64 __cdecl nvarray_sqrt_compiler_vectorized<-2>(double const *, double *, __int64)"
    assert rr.reason(name, True, "fred")
    assert not rr.reason(name, False, "fred")
    assert not rr.reason(name, True, "fluffy")
    assert not rr.reason(name.replace("-2", "-1"), True, "fred")
    with pytest.raises(ValueError):
        rr.compiler([dict(function=name, calls=1)], True, "fred-common", None, None)


def test_reversed_predicate_order():
    zero = "nvarray_reversed_isnan_zero_prefix(double const*, unsigned char*, long)"
    arm = "nvarray_reversed_float_predicate(double const*, unsigned char*, long, int)"
    assert rr.reason(zero, False, "fluffy") == rr.PREFIX
    assert not rr.reason(arm, False, "fluffy")
    assert not rr.reason(zero, False, "george2")
    assert rr.reason(arm, False, "george2") == rr.REVERSE


def test_generated_private_scope():
    generated = "__pyx_pf_7nvarray_5_core_8_Storage_2__reduce_cython__"
    assert private.NAME.match(generated + "(_object*)")
    assert not private.NAME.match(
        generated.replace("8_Storage", "15_QArrayIterator") + "(_object*)"
    )
    assert not private.NAME.match(
        "__pyx_pf_7nvarray_5_core_13_NativeRandom___reduce_cython__(_object*)"
    )
    assert not private.NAME.match("__pyx_pf_7nvarray_5_core_379__defaults__(_object*)")
    with pytest.raises(ValueError, match="missing refusal"):
        private.definitions(
            "static PyObject *" + generated + "(PyObject *self) {\n return self;\n}"
        )
