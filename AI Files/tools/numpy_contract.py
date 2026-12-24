"""Differential replay of the public nvarray subjects against installed NumPy.

Run from the project root in a new Python process. No product hooks are needed.
"""

import argparse
from collections import Counter, defaultdict
from collections.abc import Iterator
import copy
import csv
import gzip
import hashlib
import inspect
import json
import platform
import re
from pathlib import Path
import sys
import warnings

sys.path.insert(0, str(Path.cwd()))
import numpy as np
import pytest
import nvarray as nv
from nvarray import _core
from tests import test_public_paths as public

ARRAYS = (nv.nvarray, np.ndarray)
LOCAL = {
    "nvarray",
    "vector_math",
    "get_vector_math",
    "set_vector_math",
    "tolistoftuples",
    "distance",
    "squared_distance",
    "squared_length",
    "normalize",
    "coplanar",
    "readonly",
    "readonly_view",
    "__repr__",
    "__reduce__",
}
ALTERNATE = {"norm": "norm", "det": "det", "determinant": "det"}


def counterpart(api):
    """Resolve the corresponding public spelling without emulating missing features."""
    kind = public.ENTRIES[api][0]
    name = api.split(".")[-1]
    if name in LOCAL or kind == "builtin type alias" or name in {"random", "linalg"}:
        return "local", None
    if name in {"rand", "randint", "uniform", "seed"}:
        return "numpy.random." + name, getattr(np.random, name)
    if name in ALTERNATE:
        return "numpy.linalg." + ALTERNATE[name], getattr(np.linalg, ALTERNATE[name])
    if api.startswith("nvarray.nvarray."):
        if name == "__reversed__":
            return "reversed", reversed
        return "numpy.ndarray." + name, getattr(np.ndarray, name)
    return "numpy." + name, getattr(np, name)


def clone(args, kwargs):
    """Preserve byte offsets, overlapping views, negative strides and writability."""
    arrays = {}

    def collect(value):
        if isinstance(value, (list, tuple, dict)):
            for v in (value.values() if isinstance(value, dict) else value):
                collect(v)
        elif isinstance(value, (*ARRAYS, bytes, bytearray, memoryview)):
            a = (
                np.frombuffer(value, np.uint8)
                if isinstance(value, (bytes, bytearray))
                else np.asarray(value)
            )
            if a.dtype.hasobject:
                raise TypeError("object storage")
            arrays[id(value)] = (value, a)

    collect((args, kwargs))
    bounds = sorted(
        (*np.lib.array_utils.byte_bounds(a), key) for key, (_, a) in arrays.items()
    )
    groups = []
    for low, high, key in bounds:
        if groups and low < groups[-1][1]:
            groups[-1][1] = max(high, groups[-1][1])
            groups[-1][2].append(key)
        else:
            groups.append([low, high, [key]])
    clones = {}
    for low, high, keys in groups:
        if high - low > 128 * 1024**2:
            raise ValueError("large view span")
        storage = bytearray(high - low)
        for key in keys:
            value, a = arrays[key]
            b = np.ndarray(a.shape, a.dtype, storage, a.ctypes.data - low, a.strides)
            # Logical assignment can normalize noncanonical Boolean bytes.
            if a.dtype.kind == "b":
                np.copyto(b.view(np.uint8), a.view(np.uint8))
            else:
                np.copyto(b, a)
            if not a.flags.writeable:
                b.flags.writeable = False
            if isinstance(value, memoryview):
                b = memoryview(b)
            elif isinstance(value, (bytes, bytearray)):
                b = type(value)(storage)
            clones[key] = b

    def replace(v):
        if id(v) in clones:
            return clones[id(v)]
        if isinstance(v, (list, tuple)):
            return type(v)(map(replace, v))
        if isinstance(v, dict):
            return {k: replace(x) for k, x in v.items()}
        if isinstance(v, Iterator):
            if type(v) not in (type(iter(range(0))), type(iter([])), type(iter(()))):
                raise Unreplayable(type(v).__name__)
            return copy.copy(v)
        return v

    return (
        replace(args),
        replace(kwargs),
        [(v, clones[k]) for k, (v, _) in arrays.items()],
    )


class Unreplayable(Exception):
    """An iterator that cannot be replayed without changing the test."""


def view(x):
    return (
        np.frombuffer(x, np.uint8)
        if isinstance(x, (bytes, bytearray))
        else np.asarray(x)
    )


def numeric(a, b, issues, prefix=""):
    if a.shape != b.shape:
        issues.setdefault(prefix + "shape", f"{a.shape} vs {b.shape}")
        return
    if a.dtype != b.dtype:
        issues.setdefault(prefix + "dtype", f"{a.dtype} vs {b.dtype}")
    if a.dtype.kind == b.dtype.kind == "f":
        ok = np.isclose(a, b, rtol=2e-13, atol=1e-15, equal_nan=True)
        diff = (a == 0) & (b == 0) & (np.signbit(a) != np.signbit(b))
        if diff.any():
            issues.setdefault(prefix + "zero-sign", f"{a[diff][0]} vs {b[diff][0]}")
    else:
        ok = np.equal(a, b)
    if not np.all(ok):
        i = int(np.argmin(ok))
        issues.setdefault(prefix + "value", f"flat {i} {a.flat[i]} vs {b.flat[i]}")


def compare(actual, expected, pairs, issues, *, contents=True):
    """Check independent result dimensions. Keep exact strides even on unused axes."""
    if isinstance(expected, (list, tuple)) and isinstance(actual, (list, tuple)):
        if type(actual) != type(expected) or len(actual) != len(expected):
            issues["container"] = f"{type(actual).__name__}[{len(actual)}] vs {type(expected).__name__}[{len(expected)}]"
        for left, right in zip(actual, expected):
            compare(left, right, pairs, issues, contents=contents)
        return
    if isinstance(expected, np.dtype):
        if np.dtype(actual) != expected:
            issues["dtype"] = f"{actual} vs {expected}"
        return
    if (
        expected is None
        or expected is NotImplemented
        or isinstance(expected, (str, bytes))
    ):
        if actual != expected:
            issues["value"] = "different literal"
        return
    array = isinstance(actual, ARRAYS)
    if array != isinstance(expected, np.ndarray):
        issues["category"] = f"{type(actual).__name__} vs {type(expected).__name__}"
    elif not array and type(actual) is not type(expected):
        issues["scalar"] = f"{type(actual).__name__} vs {type(expected).__name__}"
    a, b = np.asarray(actual), np.asarray(expected)
    if contents:
        numeric(a, b, issues)
    else:
        for field in ("shape", "dtype"):
            if getattr(a, field) != getattr(b, field):
                issues[field] = f"{getattr(a, field)} vs {getattr(b, field)}"
    if not array or not isinstance(expected, np.ndarray):
        return
    if (
        a.shape == b.shape
        and a.dtype.itemsize == b.dtype.itemsize
        and actual.strides != expected.strides
    ):
        live = a.size and any(
            n > 1 and x != y for n, x, y in zip(a.shape, actual.strides, b.strides)
        )
        field = "strides" if live else ("singleton" if a.size else "empty-strides")
        issues.setdefault(field, f"{actual.strides} vs {expected.strides}")
    if a.flags.writeable != b.flags.writeable:
        issues.setdefault("writable", f"{a.flags.writeable} vs {b.flags.writeable}")
    for i, (x, y) in enumerate(pairs):
        if (actual is x) != (expected is y):
            issues.setdefault("identity", f"arg {i} {actual is x} vs {expected is y}")
        u, v = view(x), view(y)
        sa, sb = np.shares_memory(a, u), np.shares_memory(b, v)
        if sa != sb:
            issues.setdefault("sharing", f"arg {i} {sa} vs {sb}")
        elif sa and sb:
            oa, ob = a.ctypes.data - u.ctypes.data, b.ctypes.data - v.ctypes.data
            if oa != ob:
                issues.setdefault("offset", f"arg {i} {oa} vs {ob}")


def reference(api, args, kwargs):
    name, op = counterpart(api)
    if name.startswith("numpy.random."):
        op = getattr(np.random.RandomState(42), name.split(".")[-1])
    if name == "local":
        return name, None, None, []
    try:
        args, kwargs, pairs = clone(args, kwargs)
    except Unreplayable as e:
        return str(e), None, None, []
    kind = public.ENTRIES[api][0]
    try:
        if kind == "property":
            result = op.__get__(*args)
        elif kind == "constant or namespace":
            result = op
        else:
            result = op(*args, **kwargs)
    except (
        TypeError,
        AttributeError,
        ValueError,
        IndexError,
        OverflowError,
        RuntimeError,
        ZeroDivisionError,
        NotImplementedError,
    ) as e:
        return "compared", None, e, pairs
    return "compared", result, None, pairs


def differences(api, result, error, expected, exc, pairs):
    issues = {}
    if error or exc:
        if not error or not exc:
            issues["acceptance"] = f"{type(error).__name__ if error else 'ok'} vs {type(exc).__name__ if exc else 'ok'}"
        elif type(error) is not type(exc):
            issues["exception"] = f"{type(error).__name__} vs {type(exc).__name__}"
    else:
        compare(
            result,
            expected,
            pairs,
            issues,
            contents=api.split(".")[-1]
            not in {"empty", "empty_like", "rand", "randint", "uniform"},
        )
    if bool(error) == bool(exc):
        for a, b in pairs:
            numeric(view(a), view(b), issues, "post-")
    return issues


def write_csv(path, rows):
    with path.open("w", newline="", encoding="utf-8") as f:
        writer = csv.DictWriter(f, fieldnames=list(rows[0]), lineterminator="\n")
        writer.writeheader()
        writer.writerows(rows)


def signature(op):
    try:
        return public.checklist.stable_signature(inspect.signature(op))
    except (TypeError, ValueError):
        return ""


def alignment(sig, arg, other):
    """Compare inspectable binding slots. Never assume two renamed inputs do different work."""

    def positional(s):
        return [
            p.name for p in s.parameters.values() if p.kind <= p.POSITIONAL_OR_KEYWORD
        ]

    result = dict(
        slot="", numpy_slot="", slot_review="", numpy_keyword="", numpy_kind=""
    )
    if not callable(other):
        return result
    try:
        ref = inspect.signature(other)
    except (ValueError, TypeError):
        result["slot_review"] = "unknown"
        return result
    left, right = positional(sig), positional(ref)
    name = arg.name
    if name in left:
        index = left.index(name)
        result["slot"] = index + 1
        if index < len(right):
            dest = right[index]
            result["numpy_slot"] = dest
            if dest == name:
                note = "same"
            elif name in ref.parameters or dest in sig.parameters:
                note = "different role"
            else:
                note = "different name"
        else:
            note = (
                "variadic"
                if any(p.kind == p.VAR_POSITIONAL for p in ref.parameters.values())
                else "no slot"
            )
        result["slot_review"] = note
    if name in ref.parameters:
        result["numpy_kind"] = ref.parameters[name].kind.name
    if arg.kind in (arg.KEYWORD_ONLY, arg.POSITIONAL_OR_KEYWORD):
        if name in ref.parameters:
            flag = (
                "yes"
                if ref.parameters[name].kind
                in (arg.KEYWORD_ONLY, arg.POSITIONAL_OR_KEYWORD)
                else "no"
            )
        else:
            flag = (
                "variadic"
                if any(p.kind == p.VAR_KEYWORD for p in ref.parameters.values())
                else "no"
            )
        result["numpy_keyword"] = flag
    return result


def stable(text):
    return re.sub(r"0x[0-9a-fA-F]{8,}", "<address>", str(text))


def read_csv(path):
    with path.open(encoding="utf-8", newline="") as f:
        return list(csv.DictReader(f))


def changes(old, new):
    """Report new differences even if the number of differences went down."""
    for name, keys, metadata, counts in (
        (
            "api.csv",
            ("api",),
            ("kind", "signature", "reference", "numpy_signature"),
            ("calls", "compared", "both_ok"),
        ),
        (
            "arguments.csv",
            ("api", "argument"),
            (
                "kind",
                "slot",
                "numpy_slot",
                "slot_review",
                "numpy_keyword",
                "numpy_kind",
            ),
            ("supplied", "default", "keyword", "rejected", "both"),
        ),
    ):

        def index(path):
            rows = read_csv(path / name)
            items = {tuple(r[k] for k in keys): r for r in rows}
            if len(rows) != len(items):
                raise ValueError(f"duplicate rows in {path/name}")
            return items

        previous, current = index(old), index(new)
        for key in previous.keys() ^ current.keys():
            yield f"inventory changed {key}"
        for key in previous.keys() & current.keys():
            for field in metadata:
                if previous[key][field] != current[key][field]:
                    yield f"{key} changed {field}"
            for field in counts:
                if int(current[key][field]) < int(previous[key][field]):
                    yield f"{key} fewer {field}"

    def events(path):
        with gzip.open(path / "events.json.gz", "rt") as f:
            return {
                (a, key, issue) for a, key, issues in json.load(f) for issue in issues
            }

    expected = events(old)
    variants = old / "platforms.json.gz"
    if variants.is_file():
        metadata = json.loads((new / "summary.json").read_bytes())
        tag = metadata["platform"]
        with gzip.open(variants, "rt") as stream:
            variant = json.load(stream).get(tag)
        if variant is None:
            yield f"new platform {tag}"
        else:
            expected.difference_update(map(tuple, variant["absent"]))
            expected.update(map(tuple, variant["additional"]))
            recorded = json.dumps(sorted(expected), separators=(",", ":")).encode()
            if hashlib.sha256(recorded).hexdigest() != variant["snapshot"]:
                raise ValueError(f"invalid event baseline for {tag}")
    if (old / "nodes.json.gz").exists():
        with gzip.open(old / "nodes.json.gz", "rt") as f:
            required = json.load(f)
        with gzip.open(new / "nodes.json.gz", "rt") as f:
            recent = json.load(f)
        for node, calls in required.items():
            if recent.get(node, 0) < calls:
                yield f"lost subject executions {node}"
    for event in sorted(events(new) - expected):
        yield f"new difference {event}"


class Recorder:
    def __init__(self):
        self.stats = defaultdict(Counter)
        self.bindings = defaultdict(Counter)
        self.findings = defaultdict(Counter)
        self.witness = {}
        self.nodes = Counter()
        self.events = []
        self.original = public.observe
        self.modules = []

    def pytest_collection_modifyitems(self, items):
        for mod in {item.module for item in items}:
            if getattr(mod, "observe", None) is self.original:
                self.modules.append(mod)
                mod.observe = self.observe
        if public not in self.modules or len(self.modules) != len(
            {item.module for item in items}
        ):
            raise RuntimeError("a required module was not instrumented")

    def pytest_unconfigure(self):
        for mod in self.modules:
            mod.observe = self.original

    def observe(self, request, api, args, kwargs, *, error=None):
        node = request.node.nodeid
        self.nodes[node] += 1
        kind, op, sig = public.ENTRIES[api]
        stat = self.stats[api]
        stat["calls"] += 1
        with warnings.catch_warnings(), np.errstate(all="ignore"):
            warnings.simplefilter("ignore")
            status, expected, exc, pairs = reference(api, args, kwargs)
        caught = None
        if error:

            def capture(*a, **kw):
                nonlocal caught
                try:
                    return op(*a, **kw)
                except Exception as e:
                    caught = e
                    raise

            public.ENTRIES[api] = (kind, capture, sig)
        try:
            actual = self.original(request, api, args, kwargs, error=error)
        finally:
            public.ENTRIES[api] = (kind, op, sig)
        details = request.node.user_properties[-1][1]
        for arg in details["arguments"]:
            count = self.bindings[api, arg]
            count["rejected" if error else "supplied"] += 1
            if not error and arg in kwargs:
                count["keyword"] += 1
            if status == "compared" and not error and not exc:
                count["both"] += 1
        if not error:
            for arg in details["defaults"]:
                self.bindings[api, arg]["default"] += 1
        if status != "compared":
            stat[status] += 1
            return actual
        stat["compared"] += 1
        if not caught and not exc:
            stat["both_ok"] += 1
        if api.endswith((".__iter__", ".__reversed__")) and not caught and not exc:
            materialized = list(actual)
            actual, expected = iter(materialized), list(expected)
            observed = materialized
        else:
            observed = actual
        with warnings.catch_warnings(), np.errstate(all="ignore"):
            warnings.simplefilter("ignore")
            issues = differences(api, observed, caught, expected, exc, pairs)
        if issues:
            stat["different"] += 1
            case = f"{node}#{self.nodes[node]}"
            self.events.append([api, case, sorted(issues)])
            for issue, detail in issues.items():
                self.findings[api][issue] += 1
                if (api, issue) not in self.witness:
                    self.witness[api, issue] = (
                        case,
                        detail,
                        stable(details["arguments"])[:600],
                        stable(exc)[:150] if exc else "",
                    )
        return actual

    def save(self, path):
        entries, args, issues = [], [], []
        for api, (kind, op, sig) in sorted(public.ENTRIES.items()):
            name, ref = counterpart(api)
            row = dict(
                api=api,
                kind=kind,
                signature=public.checklist.stable_signature(sig),
                reference=name,
                numpy_signature=signature(ref) if callable(ref) else "",
            )
            for k in (
                "calls",
                "compared",
                "both_ok",
                "different",
                "local",
                "generator",
            ):
                row[k] = self.stats[api][k]
            entries.append(row)
            if sig:
                for param in sig.parameters.values():
                    if param.name in {"self", "cls"}:
                        continue
                    count = self.bindings[api, param.name]
                    args.append(
                        dict(
                            api=api,
                            argument=param.name,
                            kind=param.kind.name,
                            **alignment(sig, param, ref),
                            **{
                                k: count[k]
                                for k in (
                                    "supplied",
                                    "keyword",
                                    "default",
                                    "rejected",
                                    "both",
                                )
                            },
                        )
                    )
            for issue, n in sorted(self.findings[api].items()):
                case, detail, example, reason = self.witness[api, issue]
                issues.append(
                    dict(
                        api=api,
                        issue=issue,
                        calls=n,
                        nvarray_vs_numpy=detail,
                        case=case,
                        inputs=example,
                        numpy_error=reason,
                    )
                )
        missing = [r["api"] for r in entries if not r["calls"]]
        if missing:
            raise ValueError(f"missing subject calls {missing}")
        observed = (
            {(r["api"], "<entry>") for r in entries}
            | {(r["api"], r["argument"]) for r in args}
        )
        ledger = read_csv(Path("AI Files/PUBLIC_API_COVERAGE.csv"))
        required = {(r["api"], r["argument"]) for r in ledger}
        if observed != required or len(required) != len(ledger):
            raise ValueError(f"checklist drift {observed ^ required}")
        write_csv(path / "api.csv", entries)
        write_csv(path / "arguments.csv", args)
        write_csv(path / "differences.csv", issues)
        with (path / "events.json.gz").open("wb") as f:
            f.write(
                gzip.compress(
                    json.dumps(sorted(self.events), separators=(",", ":")).encode(),
                    mtime=0,
                )
            )
        (path / "nodes.json.gz").write_bytes(
            gzip.compress(json.dumps(self.nodes, sort_keys=True).encode(), mtime=0)
        )
        totals = sum(self.stats.values(), Counter())
        report = dict(
            numpy=np.__version__,
            python=sys.version.split()[0],
            platform=(platform.system() + "-" + platform.machine()).lower(),
            entries=len(entries),
            arguments=len(args),
            subjects=len(self.nodes),
            modules=len(self.modules),
            extension=hashlib.sha256(Path(_core.__file__).read_bytes()).hexdigest(),
            checker=hashlib.sha256(Path(__file__).read_bytes()).hexdigest(),
            **totals,
        )
        (path / "summary.json").write_text(json.dumps(report, indent=2) + "\n")
        print(report)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("destination", type=Path)
    parser.add_argument(
        "--check",
        type=Path,
        help="compare a new run with an earlier evidence directory",
    )
    options = parser.parse_args()
    if options.check and options.destination.resolve() == options.check.resolve():
        parser.error("use a separate directory for the new results")
    files = [
        str(p)
        for p in sorted(Path("tests").glob("test_*.py"))
        if "observe(" in p.read_text()
    ]
    recorder = Recorder()
    rc = pytest.main(
        ["-q", "-x", "--disable-warnings", "--import-mode=importlib", *files],
        plugins=[recorder],
    )
    if rc:
        return rc
    options.destination.mkdir(parents=True, exist_ok=True)
    recorder.save(options.destination)
    if options.check:
        found = list(changes(options.check, options.destination))
        print(len(found), "changes requiring review")
        for item in found[:25]:
            print(item)
        return int(bool(found))


if __name__ == "__main__":
    sys.exit(main())
