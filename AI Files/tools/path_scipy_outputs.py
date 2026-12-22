"""Observe SciPy's own NumPy out= calls in the selected test processes.

The original replay only intercepts test-module globals. Limit replacement
here to named implementation modules while the test itself executes.
"""
from importlib import import_module

import numpy as np
import pytest

import pytest_numpy_out_audit as audit


TARGETS = {
    "scipy.ndimage._morphology": {"subtract", "bitwise_xor"},
    "scipy.sparse._compressed": {"logical_not", "cumsum"},
    "scipy.sparse._lil": {"cumsum"},
    "scipy.sparse._construct": {"add"},
    "scipy.optimize._nonlin": {"clip"},
    "scipy.sparse.linalg._eigen.lobpcg.lobpcg": {"matmul"},
}


def pytest_configure(config):
    audit.pytest_configure(config)
    audit.SAFE_FUNCTIONS = audit.SAFE_FUNCTIONS | {"bitwise_xor"}


class Selected:
    def __init__(self, names):
        self.names = names
        self.proxy = audit.Proxy()

    def __getattr__(self, name):
        return getattr(self.proxy if name in self.names else np, name)


@pytest.hookimpl(hookwrapper=True)
def pytest_runtest_call(item):
    with pytest.MonkeyPatch.context() as patch:
        for name, names in TARGETS.items():
            module = import_module(name)
            if getattr(module, "np", None) is np:
                patch.setattr(module, "np", Selected(names))
        audit.current = item.nodeid
        yield


def pytest_terminal_summary(terminalreporter):
    audit.pytest_terminal_summary(terminalreporter)
