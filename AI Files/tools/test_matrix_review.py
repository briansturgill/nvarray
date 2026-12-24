"""Reject missing work, changed closure bodies and ambiguous compiler attribution."""

import pytest

from matrix_review import validate_call
from scope_review import recognized, definitions, CONSTRUCT, RESET, VISIT
from supplement_counts import align


def mixed_row():
    visits = {
        (2636, True): 1,
        (2636, False): 1,
        (2651, True): 1,
        (2651, False): 1,
        (15027, True): 33,
        (15027, False): 32,
        (15028, True): 128,
        (15028, False): 96,
        (15032, True): 96,
        (15033, True): 96,
        (15033, False): 96,
    }
    return visits


def check(visits, counts=None, flush=True):
    return validate_call(
        ("subtract", "float", 32, 3, 1, "C"),
        visits,
        counts or [0] * 34,
        "fluffy",
        "native",
        flush,
    )


@pytest.mark.parametrize(
    "site",
    [
        (2636, False),
        (2651, False),
        (15027, True),
        (15027, False),
        (15028, True),
        (15028, False),
        (15032, True),
        (15033, True),
        (15033, False),
    ],
)
def test_mixed_loops_require_exact_counts(site):
    visits = mixed_row()
    assert check(visits) == 1
    visits[site] -= 1
    with pytest.raises(ValueError):
        check(visits)


def test_wrong_mode_or_hidden_allocation():
    with pytest.raises(ValueError):
        check(mixed_row(), flush=False)
    with pytest.raises(ValueError):
        check(mixed_row(), [0] * 30 + [1, 768, 0, 0])
    with pytest.raises(ValueError):
        check({})


def test_flushed_division_guard():
    case = ("divide", "flat", 65, 33, 1, "C")

    def run(n):
        return validate_call(
            case, {(8365, True): 65, (8365, False): n}, [0] * 34, "fred", "native", True
        )

    assert run(65) == 0
    with pytest.raises(ValueError):
        run(64)


@pytest.mark.parametrize(
    "op,body",
    [
        ("vectorcall", CONSTRUCT),
        (
            "traverse",
            [
                *VISIT,
                "if (p->__pyx_t_0) {",
                "e = (*v)(p->__pyx_t_0, a); if (e) return e;",
                "}",
                "return 0;",
            ],
        ),
        (
            "clear",
            [
                *RESET,
                "tmp = ((PyObject*)p->__pyx_v_x);",
                "p->__pyx_v_x = Py_None; Py_INCREF(Py_None);",
                "Py_XDECREF(tmp);",
                "return 0;",
            ],
        ),
    ],
)
def test_reject_user_work_in_closure_slots(op, body):
    assert recognized(op, body)
    assert not recognized(op, [*body[:-1], "nvarray_reduce();", body[-1]])
    assert not recognized(op, body[:-1])


def test_closure_symbol_and_delegation_must_match():
    name = "7nvarray_5_core___pyx_scope_struct_20_genexpr"
    signature = f"static PyObject *__pyx_tp_new_{name}(PyTypeObject *t, PyObject *a, PyObject *k)"
    body = (
        f"return __Pyx_CallTpnewAsVectorcall(__pyx_tp_new_vectorcall_{name}, t, a, k);"
    )
    source = signature + " {\n  " + body + "\n}\n"
    assert len(definitions(source)) == 1
    with pytest.raises(ValueError):
        definitions(source.replace(body, body.replace("20_genexpr", "21_genexpr")))
    with pytest.raises(ValueError):
        definitions(source + source)


def test_ambiguous_zeros_do_not_get_credit():
    assert align(
        ["same", "same", "unique"], [("same", 1), ("unique", 2), ("same", 0)]
    ) == [None, None, 2]
    with pytest.raises(ValueError):
        align(["a", "b"], [("a", 1), ("a", 1)])
    with pytest.raises(ValueError):
        align(["a"], [("a", -1)])


def test_portable_columns_require_complete_build_selection():
    from combined_review import BASE
    import path_build_routes as routes
    import path_coverage as pc
    from path_inventory import sources

    files = {p.relative_to(pc.ROOT).as_posix() for p in sources(pc.ROOT)}
    points = pc.document(BASE / "fluffy-common/path-sites.json.gz")
    native = pc.document(BASE / "fluffy-native/path-sites.json.gz")

    def proven(records):
        excluded, _ = routes.build_routes(pc.ROOT, files, records)
        return {
            line
            for line in (1465, 1474, 1477, 1485, 1486, 1489, 1504, 1509, 1510, 1514)
            if (routes.REDUCTIONS, line) in excluded
        }

    assert proven(points) == {1465, 1474, 1477, 1504, 1509, 1510, 1514}
    assert not proven(native)
    for line in (8593, 8599, 9114, 9120):
        (i,) = [
            i
            for i, p in enumerate(points)
            if p["source"] == routes.PLATFORM and p["line"] == line
        ]
        record = points[i]
        for replacement in (
            [],
            [record, record],
            [dict(record, selected=0)],
            [dict(record, selected=not record["selected"])],
            [dict(record, last=record["last"] + 1)],
        ):
            assert not proven(points[:i] + replacement + points[i + 1 :])
