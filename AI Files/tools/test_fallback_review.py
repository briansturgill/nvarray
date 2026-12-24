"""Require selected build arms, exact caller symbols and disjoint counter proofs."""

import pytest

import fallback_review as fallback
import path_coverage as pc
import probe_review


@pytest.mark.parametrize("host", pc.HOSTS)
def test_portable_fallback_exclusions(host):
    points = pc.document(
        probe_review.CURRENT / (host + "-common") / "path-sites.json.gz"
    )
    rules = fallback.rules(points, True, True, host)
    assert rules["nvarray/_binary_dispatch.pxi", 709, 0][0] is None
    assert rules["nvarray/_platform.pxi", 13677, 0][0] is True
    assert rules["nvarray/_operator_kernels.pxi", 2540, 0][0] is False
    (arm,) = [
        p for p in points if p["source"] == fallback.PLATFORM and p["line"] == 8639
    ]
    arm["selected"] = False
    with pytest.raises(ValueError):
        fallback.rules(points, True, True, host)


@pytest.mark.parametrize("host", pc.HOSTS)
def test_no_native_site_exclusion(host):
    points = pc.document(
        probe_review.CURRENT / (host + "-native") / "path-sites.json.gz"
    )
    assert not fallback.rules(points, True, False, host)
    assert not fallback.reason("nvarray_int64_add()", False, host)
    assert bool(fallback.reason("nvarray_positive_normal()", False, host)) == (
        host != "fluffy"
    )
    assert bool(fallback.reason("nvarray_stack_vector_words()", False, host)) == (
        host == "george2"
    )


def test_no_double_count_and_no_hits():
    row = dict(
        function="void __cdecl nvarray_int64_add(unsigned __int64 const *)", calls=0
    )

    def check(r):
        return fallback.compiler([r], True, "bill-common", None, None)

    assert check(row)[1][1] == fallback.INTEGER
    assert not check(dict(row, static_instructions="0"))
    assert not check(dict(row, function="nvarray_int64_add_other()"))
    with pytest.raises(ValueError):
        check(dict(row, calls=1))
