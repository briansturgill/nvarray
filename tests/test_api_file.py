"""Hold nvarray to API.pyi, the owner's list of what it offers.

If this fails, fix the code or ask the owner. Don't change API.pyi, and don't make this
test write it.
"""

import ast
import inspect
from importlib import import_module
from pathlib import Path

import pytest

import nvarray as nv

TEXT = (Path(__file__).parents[1] / "API.pyi").read_text(encoding="utf-8")
# What Cython adds to every class.
MACHINERY = {"__doc__", "__new__", "__init__", "__pyx_vtable__"}
KINDS = inspect.Parameter


def groups() -> dict:
    """Return the statements of the file under each heading."""
    found, lines = {}, TEXT.splitlines()
    heads = [i for i, line in enumerate(lines) if line.startswith("# ---- ")]
    names = [lines[i].strip("#- ") for i in heads]
    for node in ast.parse(TEXT).body:
        before = [name for i, name in zip(heads, names) if i < node.lineno]
        found.setdefault(before[-1] if before else "", []).append(node)
    assert set(found) == {"", *names}, "a group is empty"
    return found


def defined(nodes: list) -> dict:
    """Return the statements by the name they define, each name once."""
    result = {}
    for node in nodes:
        if isinstance(node, ast.Expr):
            continue
        if isinstance(node, ast.Assign):
            name = node.targets[0].id
        elif isinstance(node, ast.AnnAssign):
            name = node.target.id
        else:
            name = node.name
        assert name not in result, f"{name} is in the file twice"
        result[name] = node
    return result


def written(node: ast.FunctionDef) -> list:
    """Return the arguments the file gives: name, kind and default."""
    a = node.args
    plain = [(p.arg, KINDS.POSITIONAL_ONLY) for p in a.posonlyargs]
    plain += [(p.arg, KINDS.POSITIONAL_OR_KEYWORD) for p in a.args]
    defaults = [None] * (len(plain) - len(a.defaults)) + a.defaults
    result = [(n, k, d and ast.unparse(d)) for (n, k), d in zip(plain, defaults)]
    if a.vararg:
        result.append((a.vararg.arg, KINDS.VAR_POSITIONAL, None))
    for p, d in zip(a.kwonlyargs, a.kw_defaults):
        result.append((p.arg, KINDS.KEYWORD_ONLY, d and ast.unparse(d)))
    if a.kwarg:
        result.append((a.kwarg.arg, KINDS.VAR_KEYWORD, None))
    return result


def built(function) -> list:
    """Return the arguments the built nvarray takes, in the same form."""
    result = []
    for p in inspect.signature(function).parameters.values():
        value = p.default
        if value is KINDS.empty:
            default = None
        elif isinstance(value, type):
            default = value.__name__
        elif value is None or isinstance(value, (bool, int, float, str)):
            default = repr(value)
        else:
            default = "..."
        result.append((p.name, p.kind, default))
    return result


FILE = groups()
MODULES = [name for name in FILE if name]
SINGLE = {"linear_algebra": "linalg", "random_sampling": "random"}
FUNCTIONS = [
    (group, name, node)
    for group in MODULES
    for name, node in defined(FILE[group]).items()
    if isinstance(node, ast.FunctionDef)
]
CLASSES = {
    node.name: defined(node.body)
    for nodes in FILE.values()
    for node in nodes
    if isinstance(node, ast.ClassDef)
}


def test_the_groups_hold_what_the_modules_offer():
    everything = []
    for group in MODULES:
        names = set(defined(FILE[group]))
        everything += names
        if group in SINGLE:
            names.remove(SINGLE[group])
            names |= set(CLASSES[SINGLE[group]])
        assert set(import_module(f"nvarray.{group}").__all__) == names, group
    assert len(everything) == len(set(everything)), "a name is in two groups"
    assert set(nv.__all__) == set(everything)


def test_nothing_else_is_public():
    offered = {name for name in vars(nv) if not name.startswith("_")}
    assert offered == set(nv.__all__) | set(MODULES)
    assert set(CLASSES) == {"nvarray", "linalg", "random"}
    assert isinstance(nv.__version__, str)


@pytest.mark.parametrize("group, name, node", FUNCTIONS, ids=[f[1] for f in FUNCTIONS])
def test_function(group, name, node):
    function = getattr(nv, name)
    assert function is getattr(import_module(f"nvarray.{group}"), name)
    assert built(function) == written(node)


def test_constants_and_types():
    for group in MODULES:
        for name, node in defined(FILE[group]).items():
            if isinstance(node, ast.Assign):
                value = eval(ast.unparse(node.value), {})
                assert repr(getattr(nv, name)) == repr(value), name


@pytest.mark.parametrize("name", ["linalg", "random"])
def test_methods_of_linalg_and_random(name):
    single = getattr(nv, name)
    offered = {n for n in dir(single) if not n.startswith("_")}
    assert offered == set(CLASSES[name])
    for method, node in CLASSES[name].items():
        assert built(getattr(single, method)) == written(node), method


def test_array_members():
    members = {n: m for n, m in vars(nv.nvarray).items() if n not in MACHINERY}
    offered = {n for n in members if not n.startswith("_") or n.startswith("__")}
    assert offered == set(CLASSES["nvarray"]) - {"__init__"}


@pytest.mark.parametrize("name", [n for n in CLASSES["nvarray"] if n != "__init__"])
def test_array_member(name):
    node, member = CLASSES["nvarray"][name], vars(nv.nvarray)[name]
    if isinstance(node, ast.Assign):
        assert member is None and ast.unparse(node.value) == "None"
    elif node.decorator_list:
        assert ast.unparse(node.decorator_list[0]) == "property"
        assert inspect.isdatadescriptor(member)
    elif name.startswith("__") and {k for _, k, _ in written(node)} == {
        KINDS.POSITIONAL_ONLY
    }:
        # Python names the arguments of operators itself, not in every version alike.
        assert callable(member)
    else:
        assert built(member) == written(node)


def test_array_constructor():
    expected = [
        ("self", KINDS.POSITIONAL_OR_KEYWORD, None),
        ("dimensions", KINDS.VAR_POSITIONAL, None),
        ("dtype", KINDS.KEYWORD_ONLY, "float"),
    ]
    assert written(CLASSES["nvarray"]["__init__"]) == expected
    a = nv.nvarray(2, 3)
    assert a.shape == (2, 3) and a.dtype is float
    assert nv.nvarray(4, dtype=int).dtype is int
    with pytest.raises(TypeError):
        nv.nvarray(2, shape=3)
