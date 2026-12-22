"""Challenge public tests by dropping one explicit optional argument at a time.

Run as a standalone process in a release checkout. Never patch the extension.
A changed exception and a changed assertion are distinct observations.
"""
import argparse
from collections import Counter
import gzip
import hashlib
import json
from pathlib import Path
from types import SimpleNamespace
from unittest.mock import patch

import numpy as np
import pytest

from benchmarks.audit_build import build_record
from tests import test_public_paths as public
from path_forms import forms
import path_effect_cases


def exercise(kind, request, api, tag):
    if kind == "effect":
        return path_effect_cases.check(request, api, tag)
    if kind == "options":
        public.test_public_options(request, api, tag)
    else:
        functions = dict(path=public.test_public_path, out=public.test_public_output_path,
                         reject=public.test_public_output_rejection)
        functions[kind](request, api)


def challenge(kind, api, tag, argument=None):
    signature = public.ENTRIES[api][2]
    request = SimpleNamespace(node=SimpleNamespace(user_properties=[]))
    original = public.observe
    supplied = set()
    removed = returned = False

    def subject(request, actual, args, kwargs, **options):
        nonlocal removed, returned
        assert actual == api
        bound = signature.bind(*args, **kwargs)
        supplied.update(bound.arguments)
        if argument in bound.arguments:
            removed = True
            del bound.arguments[argument]
            args, kwargs = bound.args, bound.kwargs
            # A dropped positional argument must not shift any other value.
            rebound = signature.bind(*args, **kwargs)
            assert list(bound.arguments) == list(rebound.arguments)
        result = original(request, api, args, kwargs, **options)
        returned = removed
        return result

    with patch.object(public, "observe", subject), np.errstate(all="ignore"):
        try:
            exercise(kind, request, api, tag)
        except AssertionError:
            if not removed or not returned:
                raise
            return "assertion failed"
        except pytest.fail.Exception as exc:
            if removed and "DID NOT RAISE" in str(exc):
                return "missing rejection"
            raise
        except (TypeError, ValueError, IndexError, OverflowError, AttributeError) as exc:
            if not removed:
                raise
            return ("check raised " if returned else "call raised ") + type(exc).__name__
    if argument is None:
        return supplied
    assert removed, (api, argument)
    return "survived"


def probes():
    for kind, api, tag in (*forms(), *path_effect_cases.cases()):
        signature = public.ENTRIES[api][2]
        if not signature or not any(p.default is not p.empty for p in signature.parameters.values()):
            continue
        supplied = challenge(kind, api, tag)
        for name, p in signature.parameters.items():
            if name in supplied and p.default is not p.empty:
                yield dict(api=api, argument=name, kind=kind, tag=tag,
                           outcome=challenge(kind, api, tag, name))


def requirements():
    return {(api, name) for api, (_, _, sig) in public.ENTRIES.items() if sig
            for name, param in sig.parameters.items() if param.default is not param.empty}


def evidence(records):
    """Require an assertion or a specific lost rejection. Crashes never qualify."""
    found = {}
    for row in records:
        key = row["api"], row["argument"]
        if row["outcome"] == "assertion failed":
            found[key] = row
        elif row["outcome"] == "missing rejection":
            found.setdefault(key, row)
    return found


def fingerprints():
    return {name: hashlib.sha256(Path(__file__).with_name(name).read_bytes()).hexdigest()
            for name in ("path_effects.py", "path_effect_cases.py", "path_forms.py")}


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("output", type=Path)
    args = parser.parse_args()
    records = list(probes())
    found = evidence(records)
    missed = requirements() - found.keys()
    print(Counter(r["outcome"] for r in records))
    print(len(found), "argument effects observed", len(missed), "missing")
    with gzip.open(args.output, "wt") as stream:
        json.dump(dict(records=records, scripts=fingerprints(), build=build_record()), stream)
    if missed:
        raise SystemExit(f"No assertion or rejection caught an ignored option for {sorted(missed)}")


if __name__ == "__main__":
    main()
