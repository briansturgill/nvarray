"""Observe original and adapted arange calls in SciPy, keeping NumPy's result."""
import csv
import ctypes
import os
from pathlib import Path
import warnings

import numpy as np
import nvarray as nv
from pytest_numpy_audit import compare, native, supported, envlib, signature


def pytest_configure(config):
    global stream, writer
    stream = Path(os.environ["NVARRAY_SCIPY_AUDIT_CSV"]).open("w", newline="", encoding="utf-8")
    writer = csv.writer(stream, lineterminator="\n")
    writer.writerow(["test", "original", "translated", "original_result", "translated_result"])


def check(result, args, kwargs):
    try:
        actual = nv.arange(*args, **kwargs)
    except Exception as exc:
        return f"{type(exc).__name__}: {exc}"
    try:
        compare(result, actual)
    except (TypeError, ValueError, AssertionError) as exc:
        return f"mismatch: {exc}"
    return "matched"


def describe(args, kwargs):
    def show(value):
        return f"{type(value).__name__}({signature(value)})"
    return repr(([show(v) for v in args], {k: show(v) for k, v in kwargs.items()}))


class Proxy:
    def __init__(self, node):
        self.node = node

    def __getattr__(self, name):
        return getattr(np, name)

    def arange(self, *args, **kwargs):
        result = np.arange(*args, **kwargs)
        if not (supported(result) and all(supported(v) for v in (*args, *kwargs.values()))):
            writer.writerow((self.node, describe(args, kwargs), "", "skipped", "skipped"))
            return result
        saved = (ctypes.c_uint64 * 16)()
        assert envlib.fegetenv(ctypes.byref(saved)) == 0
        try:
            with warnings.catch_warnings(), np.errstate(all="ignore"):
                warnings.simplefilter("ignore", RuntimeWarning)
                translated = tuple(map(native, args))
                options = {k: native(v) for k, v in kwargs.items()}
                writer.writerow((self.node, describe(args, kwargs), describe(translated, options),
                                 check(result, args, kwargs), check(result, translated, options)))
        finally:
            envlib.fesetenv(ctypes.byref(saved))
        return result


def pytest_runtest_setup(item):
    if getattr(item.module, "np", None) is np:
        item.module.np = Proxy(item.nodeid)


def pytest_runtest_teardown(item):
    if isinstance(getattr(item.module, "np", None), Proxy):
        item.module.np = np


def pytest_sessionfinish(session):
    stream.close()
