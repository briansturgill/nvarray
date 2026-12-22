"""Replay public subject assertions with alternate legal bindings and defaults."""
import argparse
import gzip
import hashlib
import inspect
import json
from pathlib import Path

import numpy as np
import pytest

import nvarray as nv
from nvarray import _core
from tests import test_public_paths as public


REDUCTIONS = ("all", "amax", "amin", "any", "argmax", "argmin", "cumprod", "cumsum",
              "mean", "nanmax", "nanmin", "nansum", "prod", "ptp", "sum")
DEFAULTS = [f"nvarray.{prefix}{op}" for prefix in ("", "reductions.") for op in REDUCTIONS]
DEFAULTS += ["nvarray.where", "nvarray.indexing.where"]
DEFAULTS += [f"nvarray.{prefix}.{op}" for prefix in ("random", "random_sampling")
             for op in ("seed", "uniform", "randint")]


@pytest.mark.parametrize("api", DEFAULTS)
def test_default_path(request, api):
    op = api.rsplit(".", 1)[-1]
    if op in ("randint", "uniform", "seed"):
        nv.random.seed(1234)
        result = public.observe(request, api, (7,) if op == "randint" else (), {})
        if op == "seed":
            assert result is None
            assert 0 <= nv.random.uniform() < 1
        elif op == "randint":
            assert type(result) is int and 0 <= result < 7
        else:
            assert type(result) is float and 0 <= result < 1
        return
    values = np.array([[1, 2, 0], [4, -2, 5]])
    a = nv.array(values)
    result = public.observe(request, api, (a,), {})
    public.compare(result, getattr(np, op)(values))
    np.testing.assert_array_equal(a, values)


def forms():
    for api in sorted(public.ENTRIES):
        yield ("path", api, "")
    for api in public.output_entries():
        yield ("out", api, "")
        yield ("reject", api, "")
    for api, tag in public.optional_cases():
        yield ("options", api, tag)


@pytest.mark.parametrize("kind,api,tag", list(forms()))
@pytest.mark.parametrize("binding", ["keyword", "positional"])
def test_alternate_path(request, monkeypatch, kind, api, tag, binding):
    observe = public.observe

    def invoke(request, api, args, kwargs, **rest):
        signature = public.ENTRIES[api][2]
        if signature:
            parameters = list(signature.parameters.values())
            if binding == "keyword":
                args, kwargs = list(args), dict(kwargs)
                if len(args) <= len(parameters):
                    while args and parameters[len(args)-1].kind == inspect.Parameter.POSITIONAL_OR_KEYWORD:
                        parameter = parameters[len(args)-1]
                        if parameter.name in ("self", "cls"):
                            break
                        kwargs[parameter.name] = args.pop()
            elif kwargs:
                args, kwargs = list(args), dict(kwargs)
                last = max((i for i, p in enumerate(parameters)
                            if p.name in kwargs and p.kind == inspect.Parameter.POSITIONAL_OR_KEYWORD),
                           default=-1)
                for parameter in parameters[len(args):last + 1]:
                    if parameter.kind != inspect.Parameter.POSITIONAL_OR_KEYWORD:
                        break
                    if parameter.name in kwargs:
                        args.append(kwargs.pop(parameter.name))
                    elif parameter.default is not inspect.Parameter.empty:
                        args.append(parameter.default)
                    else:
                        break
        return observe(request, api, args, kwargs, **rest)

    monkeypatch.setattr(public, "observe", invoke)
    if kind == "options":
        public.test_public_options(request, api, tag)
    else:
        functions = dict(path=public.test_public_path, out=public.test_public_output_path,
                         reject=public.test_public_output_rejection)
        functions[kind](request, api)


class Recorder:
    def __init__(self):
        self.records = []

    def pytest_runtest_logreport(self, report):
        if report.when == "call" or not report.passed:
            subjects = [v for k, v in report.user_properties if k == "subject"]
            self.records.append(dict(node=report.nodeid, status=report.outcome, subjects=subjects))


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("output", type=Path)
    args = parser.parse_args()
    recorder = Recorder()
    assert Path(_core.__file__).resolve().parent == Path.cwd()/"nvarray"
    status = pytest.main(["-q", "--tb=short", str(Path(__file__))], plugins=[recorder])
    with gzip.open(args.output, "wt") as stream:
        json.dump(dict(binary=hashlib.sha256(Path(_core.__file__).read_bytes()).hexdigest(),
                       script=hashlib.sha256(Path(__file__).read_bytes()).hexdigest(),
                       records=recorder.records), stream)
    return status


if __name__ == "__main__":
    raise SystemExit(main())
