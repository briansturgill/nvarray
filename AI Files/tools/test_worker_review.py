"""Reject ambiguous worker routing, misplaced LLVM counters and unsupported proofs."""

import pytest
import apple_worker_review as apple
import path_coverage as pc
import probe_review
import team_counts
import team_review
import wake_review
import worker_review as worker


@pytest.mark.parametrize(
    "host,common,line",
    [
        ("bill", False, 212),
        ("george2", False, 5421),
        ("fred", False, 484),
        ("fluffy", True, 25),
        ("theburrow", False, 7),
    ],
)
def test_changed_dispatch(host, common, line):
    mode = "common" if common else "native"
    data = pc.document(probe_review.CURRENT / f"{host}-{mode}/path-sites.json.gz")
    source = {5421: "nvarray/_platform.pxi", 7: "nvarray/_kernels/platform.h"}.get(
        line, worker.SOURCE
    )
    worker.validate(data, common, host)
    (point,) = [
        p
        for p in data
        if p["source"] == source and p["line"] == line and "selected" in p
    ]
    point["selected"] = not point["selected"]
    with pytest.raises(ValueError):
        worker.validate(data, common, host)


@pytest.mark.parametrize(
    "host,expected", [("fred", 8), ("george2", 10), ("theburrow", 10)]
)
def test_completed_chunks(host, expected):
    team_counts.verify_chunks(host, 2, expected)
    with pytest.raises(ValueError):
        team_counts.verify_chunks(host, 2, expected - 1, atomic=True)
    with pytest.raises(ValueError):
        team_counts.verify_chunks(host, 2, expected + 1)
    with pytest.raises(ValueError):
        team_counts.verify_chunks(host, 2, 1)
    if host == "theburrow":
        team_counts.verify_chunks(host, 2, 9)
    else:
        with pytest.raises(ValueError):
            team_counts.verify_chunks(host, 2, expected - 1)


def test_separate_jobs():
    case = ("predicate", 2, -1, 3)
    prime = ("matrix", 14, 1, 2)
    counts = {225: 3, 568: 1, 654: 12}
    assert wake_review.jobs(case, prime, counts, "fred", "native") == {25: 3, 14: 1}
    for host, mode in [("bill", "native"), ("fred", "common")]:
        with pytest.raises(ValueError):
            wake_review.jobs(case, prime, counts, host, mode)
    with pytest.raises(ValueError):
        wake_review.jobs(case, case, counts, "fred", "native")
    with pytest.raises(ValueError):
        team_review.jobs(case, counts, "fred", "native")
    assert (
        team_review.jobs(("matrix", 2, 1, 2), {728: 2, 654: 8}, "bill", "native") == 2
    )


def test_worker_polling_boundaries():
    indices = {str(i): dict(source=worker.SOURCE, line=i) for i in [537, 538, 574, 575]}
    indices["other"] = dict(source="nvarray/_predicates.pxi", line=568)
    row = dict(markers=dict.fromkeys(indices, 2))
    got = team_review.synchronous(row, indices)
    assert set(got["markers"]) == {"537", "575", "other"}
    assert len(row["markers"]) == 5
    with pytest.raises(ValueError):
        team_review.synchronous(dict(markers={"538": False}), indices)


def test_template_bounds():
    kernel = (
        "bool nvarray_parallel::predicate_kernel<2, true>(char const*, char*, long)"
    )
    assert team_counts.kernel_id(kernel) == 25
    assert worker.reason(kernel, "bill", False) == worker.AVX
    assert not worker.reason(kernel, "fred", False)
    assert not worker.reason(kernel.replace("true", "false"), "bill", False)
    local = "nvarray_parallel::kernel<17>(char const*, char const*, char*, long)::{lambda(double const*, double*, long)#1}::operator()(double const*, double*, long) const"
    assert worker.reason(local, "george2", False) == worker.LAMBDA
    assert team_counts.kernel_id(local) is None
    for change in [
        local.replace("17", "18"),
        local.replace("#1", "#2"),
        local.replace("long", "int"),
    ]:
        assert not worker.reason(change, "george2", False)
    with pytest.raises(ValueError):
        team_counts.kernel_id(kernel.replace("<2", "<6"))


def test_counter_address_and_store():
    code = [
        "0 adrp x8, 1 ; 0x2000",
        "4 add x8, x8, #0x10",
        "8 ldr x9, [x8, #0x8]",
        "c add x9, x9, #0x1",
        "10 str x9, [x8, #0x8]",
    ]
    assert apple.increment(code, 0x2000, 32) == 0x2018
    with pytest.raises(ValueError):
        apple.increment(code, 0x2000, 31)
    with pytest.raises(ValueError):
        apple.increment(code[:-1] + ["10 str x9, [x8]"], 0x2000, 32)


def test_llvm_unique_entries():
    symbols = [f"6kernelILi{op}E" for op in range(20)]
    symbols.extend(
        f"16predicate_kernelILi{op}ELb{reverse}E"
        for op in range(6)
        for reverse in (0, 1)
    )
    text = "".join(
        f"  _core.cpp:_ZN16nvarray_parallelL{name}EEbPKcS2_Pcl:\n"
        f"    Hash: 0x12\n    Counters: 9\n    Function count: {i}\n" for i,
        name in enumerate(symbols)
    )
    assert apple.llvm_counts(text) == {i: i for i in range(32)}
    with pytest.raises(ValueError):
        apple.llvm_counts(text + "\n" + text)
    with pytest.raises(ValueError):
        apple.llvm_counts(text.replace("16predicate_kernel", "16other_kernel"))
