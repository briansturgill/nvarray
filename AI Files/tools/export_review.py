"""Check typed buffer layout exclusions for conforming CPython exporters."""

import argparse
import re
import path_coverage as pc
from path_contour_check import require
from portable_review import review_inventory
from three_review import BASE as PRIOR
from three_counts import BASE as COUNTERS

BASE = PRIOR.parent / "export-1224"
PINS = {
    "combined": (
        "f5fd536df5bbc918d9033c8ed96e9445c94cc205ea8a781f37f92f4288c0d357",
        "ec51fed28e7e35e4995b326d5cefce2e284f38da8052f609dcc4207a83d0fd3b",
        "9338c293aefe8b51a3c2bd5fda342b5fa129d3852c78daad46ecb7fa0be8355f",
    ),
    "contour": (
        "d7374a44c303e0c094ecf73d9cdcf5be7a307857eaf626630858968ae6910b20",
        "5d8f84e5b5fcadc515247203fe204390490ae2d13c5cc3ce1b80051bab0da580",
        "8ba229cbb5152ac0e1fc60e0048a537f3f8028ef67794bdff7de48437fb57ee9",
    ),
}
FULL = "CPython buffer protocol, compound requests. Both PyBUF_FULL and PyBUF_FULL_RO require format, shape and strides at positive rank. The writable request also requires a writable result. A failed acquisition raises before inspecting fields."
LAYOUT = "All _typed_buffer_layout callers at _conversion.pxi:153,1176,1217 use full requests at 102,1168,1213. Rank zero is rejected at 108 or by _native_buffer_kind:255 before either asarray path."
STRIDES = (
    FULL
    + " "
    + LAYOUT
    + " Only a NULL strides pointer after the one-dimensional return at 191 could call _typed_buffer_layout_without_strides."
)
VIEW = "In CPython 3.15.1 and 3.15.2, Objects/memoryobject.c:498-525,607-610 initializes each memoryview with a format and its own strides at positive rank."
DIM = (
    LAYOUT
    + " The Py_buffer.shape contract requires each dimension to be nonnegative, including for zero-length buffers."
)
SYMBOL = re.compile(
    r"^(?:struct __pyx_obj_7nvarray_5_core_nvarray \* __cdecl )?__pyx_f_7nvarray_5_core__typed_buffer_layout_without_strides\("
)


def rules(points, current, common, host):
    def guard(line, truth, proof):
        return ("nvarray/_conversion.pxi", line, 0), (truth, proof)

    return dict([
        guard(
            106,
            False,
            FULL + " _typed_buffer_view:102 requests PyBUF_FULL when writable.",
        ),
        guard(
            110,
            False,
            FULL
            + " _typed_buffer_view:102,108 already acquired a positive-rank full buffer.",
        ),
        guard(163, False, FULL + " " + LAYOUT),
        guard(171, False, DIM),
        guard(192, False, STRIDES),
        guard(200, False, DIM),
        guard(223, None, STRIDES),
        guard(224, None, STRIDES),
        guard(
            511,
            False,
            FULL
            + " "
            + VIEW
            + " All calls come from _copy_numpy_data via the full requests at 721,1168 or a memoryview at 1204,1221.",
        ),
        guard(
            799,
            False,
            "The successful PyBUF_SIMPLE request at _conversion.pxi:796 yields the byte length of a contiguous buffer, always nonnegative. No offset has been subtracted at 799.",
        ),
        (
            ("nvarray/_indexing_kernels.pxi", 300, 30),
            (
                True,
                VIEW
                + " The nbytes property check and rank-one guard at 287-290 precede this borrowed stride read.",
            ),
        ),
    ])


def compiler(raw, common, name, root, info):
    host, mode = name.split("-")
    meta = pc.document(root / mode / "audit-results.json")["build"]
    require(
        meta["sha256"] == info["binary"]
        and meta["python"].split()[0]
        == ("3.15.1" if host in ("fred", "bill") else "3.15.2"),
        "unexpected CPython build",
    )
    return counter_proof(raw)


def counter_proof(raw):
    out = {}
    for i, row in enumerate(raw, 1):
        if SYMBOL.match(row["function"]):
            require(int(row["calls"]) == 0, "entered no-stride fallback")
            out[i] = "excluded by callers", STRIDES
    require(len(out) == 1, "missing or ambiguous layout helper")
    return out


def review(current, write=False):
    return review_inventory(
        current, write, PRIOR, COUNTERS, BASE, PINS, rules, compiler, carry_calls=True
    )


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--strict", action="store_true")
    parser.add_argument("--write", action="store_true")
    args = parser.parse_args()
    reports = [review(flag, args.write) for flag in (False, True)]
    if args.strict and any(s["open_sites"] or s["remaining"] for s in reports):
        raise SystemExit(1)
