"""Identify generated private refusal handlers and a defaults getter in all profiles."""

import argparse
from hashlib import sha256
import re

from path_contour_check import require
import path_coverage as pc
from portable_review import review_inventory
from reorder_review import BASE as PRIOR

BASE = PRIOR.parent / "private-1224"
PINS = {
    "combined": (
        "f4c859703d885a984ed21c49d14b9992be41959470c1ca9a75f6c865db73b929",
        "722f39abe37d8b6713e34706083daaba592d2273ec802541322b93138535faf4",
        "f4c859703d885a984ed21c49d14b9992be41959470c1ca9a75f6c865db73b929",
    ),
    "contour": (
        "0e5368c468d6d904f7c2875dc2d2eebb06724710508be896d760bb2e72b272bc",
        "52bb2b3ee9c25b66e35795f419eb279cfba65ff55a4a58ec479e8e357765a300",
        "0e5368c468d6d904f7c2875dc2d2eebb06724710508be896d760bb2e72b272bc",
    ),
}
SYMBOL = r"__pyx_p[wf]_7nvarray_5_core_(?:8_Storage_[2345]__(?:reduce|setstate)_cython__|13_NativeRandom_[23]__setstate_cython__|373__defaults__)"
DEF = re.compile(
    r"^static PyObject \*(" + SYMBOL + r")\([^;{}]+\) \{\n.*?^\}$", re.M | re.S
)
NAME = re.compile(r"^(?:[\w *]+\s+)?(" + SYMBOL + r")\(")
DEFINITIONS = "22882f1bbc724f5636f3e69f800fce72301948bc1f1b0678ae0efff3fff3ac50"


def definitions(text):
    bodies = {}
    locations = {}
    notes = {}
    for m in DEF.finditer(text):
        name = m[1]
        require(name not in bodies, "duplicate generated helper")
        bodies[name] = sha256(m[0].encode()).hexdigest()
        locations[name] = text.count("\n", 0, m.start()) + 1
        if name.endswith("__defaults__"):
            anchor = "__Pyx_CyFunction_SetDefaultsGetter(__pyx_t_7, " + name + ");"
            require(text.count(anchor) == 1, "defaults hook")
            end = text.index(anchor)
            start = text.rfind("__Pyx_CyFunction_New(", 0, end)
            require(
                start > 0
                and text.startswith(
                    "__Pyx_CyFunction_New(&__pyx_mdef_7nvarray_5_core_16_typed_buffer_view,",
                    start,
                ),
                "different callable",
            )
            require(
                "__pyx_n_u_dtype" in m[0] and "__pyx_n_u_writable" in m[0],
                "wrong defaults",
            )
            note = "Introspection of _typed_buffer_view keyword defaults dtype and writable. This private getter is distinct from the conversion entry."
        elif name.startswith("__pyx_pw_"):
            target = (
                name.replace("__pyx_pw_", "__pyx_pf_")
                .replace("_Storage_3", "_Storage_2")
                .replace("_Storage_5", "_Storage_4")
                .replace("_NativeRandom_3", "_NativeRandom_2")
            )
            require(target + "(" in m[0], "wrong wrapper")
            note = (
                "Argument adapter for the generated private refusal in " + target + "."
            )
        else:
            key = (
                "self.engine"
                if "_NativeRandom_" in name
                else "self.backing,self.buffer"
            )
            require(
                'raise TypeError, "'
                + key
                + ' cannot be converted to a Python object for pickling"'
                in m[0]
                and "PyExc_TypeError" in m[0],
                "missing refusal",
            )
            note = (
                "Generated private type hook that raises TypeError because "
                + key
                + " cannot be serialized. No array or iterator state handling occurs here."
            )
        notes[name] = note
    require(
        len(bodies) == 7
        and sha256(repr(sorted(bodies.items())).encode()).hexdigest() == DEFINITIONS,
        "changed helper definitions",
    )
    return {
        k: f"_core.cpp:{locations[k]} ({v}). " + notes[k] for k, v in bodies.items()
    }


def compiler(raw, common, name, root, info):
    path = name.split("-")[1] + "/nvarray/_core.cpp"
    require(pc.sha(root / path) == info["inputs"][path], "changed generated file")
    known = definitions((root / path).read_text(encoding="utf-8"))
    found = set()
    result = {}
    for i, r in enumerate(raw, 1):
        match = NAME.match(r["function"])
        if match:
            key = match[1]
            require(
                key in known and key not in found and int(r["calls"]) == 0,
                (name, key, "unexpected private counter"),
            )
            result[i] = "generated type adapter", known[key]
            found.add(key)
    require(found == known.keys(), (name, "missing generated helper"))
    return result


def review(current, write=False):
    return review_inventory(
        current,
        write,
        PRIOR,
        PRIOR,
        BASE,
        PINS,
        lambda *args: {},
        compiler,
        carry_calls=True,
    )


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--strict", action="store_true")
    parser.add_argument("--write", action="store_true")
    args = parser.parse_args()
    reports = [review(flag, args.write) for flag in (False, True)]
    if args.strict and any(s["open_sites"] or s["remaining"] for s in reports):
        raise SystemExit(1)
