"""Time public float64 calls on the repository, dense, and broader ranges."""

import json
from pathlib import Path
import sys
from statistics import median
from time import perf_counter_ns

import numpy as np

sys.path.insert(0, str(Path.cwd()))
import nvarray as nv
from nvarray import _core


def inputs(op, domain, size):
    if domain == "repeated":
        return (np.arange(size)%19+1)/20, (np.arange(size)%23+3)/17
    if domain == "dense":
        return np.linspace(.05,.95,size), np.linspace(.15,1.5,size)
    if op in ("arcsin", "arccos", "arctan2"):
        return np.linspace(-.99999,.99999,size), np.linspace(1.4,-.8,size)
    if op in ("log", "log2", "log10"):
        return np.exp(np.linspace(-600,600,size)), None
    if op in ("exp", "expm1", "sinh"):
        return np.linspace(-600,600,size), None
    if op == "log1p":
        return np.r_[np.linspace(-.99,0,size//2), np.exp(np.linspace(-10,200,size//2))], None
    if op == "power":
        return np.exp(np.linspace(-30,30,size)), np.linspace(.04,2,size)
    return np.linspace(-5000,5000,size), None


def measure():
    if Path(_core.__file__).resolve().parent != Path.cwd().resolve() / "nvarray":
        raise RuntimeError("run from the checkout that contains the built extension")
    size = 262144
    output = {}
    operations = ("arcsin", "arccos", "arctan", "arctan2", "sinh", "arcsinh", "exp",
                  "expm1", "log", "log2", "log10", "log1p", "power")
    for op in operations:
        for domain in ("repeated", "dense", "broader"):
            x, y = inputs(op, domain, size)
            args = (x,y) if op in ("power", "arctan2") else (x,)
            nvarray_args = tuple(nv.array(value) for value in args)
            out, native_out = np.empty_like(x), nv.empty(x.shape)
            numpy, native = getattr(np,op), getattr(nv,op)
            calls = [lambda: numpy(*args,out=out), lambda: native(*nvarray_args,out=native_out)]
            for call in calls:
                call()
            values = [[], []]
            for i in range(15):
                for index in (0,1) if i%2 else (1,0):
                    start = perf_counter_ns()
                    calls[index]()
                    values[index].append(perf_counter_ns()-start)
            row = [median(value) for value in values]
            output.setdefault(op,{})[domain] = row
    print(json.dumps(output, indent=2))


if __name__ == "__main__":
    measure()
