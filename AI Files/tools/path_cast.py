"""Check representable float-to-int results independently of nvarray's cast.

The separate --exceptional run records the documented undefined result domain
without treating a platform-specific value as an expected value.
"""
import argparse
import gzip
import hashlib
import json
from pathlib import Path
import warnings

import numpy as np
import nvarray as nv
from benchmarks.audit_build import build_record


LENGTHS = (1, 2, 3, 7, 8, 9, 15, 16, 17, 31, 32, 33, 63, 64, 65, 127, 128, 129, 1025)
STEPS = (1, -1, 2, -2)
CASES = ("astype", "add", "reflected")
SPECIAL = (float("nan"), float("inf"), -float("inf"), 2.0**63, np.nextafter(-2.0**63, -np.inf))


def fixtures(exceptional=False):
    if exceptional:
        for value in SPECIAL:
            for step in STEPS:
                for case in CASES:
                    yield 65, step, case, float(value).hex()
    else:
        for size in LENGTHS:
            for step in STEPS:
                for case in CASES:
                    yield size, step, case, None


def execute(size, step, case, special):
    # Include both exact representability boundaries. Adding 0.5 cannot
    # push either of these two binary64 values outside the int64 interval.
    pattern = [-2.0**63, np.nextafter(2.0**63, 0), -0.0, 0.5, -2.8, 1.9,
               1e15, -1e15, 1e15 + 1, -0.5, 2.0**53, -2.0**53, 0.0]
    data = np.resize(np.asarray(pattern), size)
    if special is not None:
        data[0] = data[-1] = float.fromhex(special)
    source = np.full(size * abs(step), -111.)
    source[::step] = data
    owner = nv.array(source)
    a = owner[::step]
    guard = nv.full(size * 2 + 2, -977, dtype=int)
    out = guard[1:-1:2]
    with warnings.catch_warnings(record=True) as captured:
        warnings.simplefilter("always")
        if case == "astype":
            result = a.astype(int)
        else:
            args = (a, 0.5) if case == "add" else (0.5, a)
            result = nv.add(*args, casting="unsafe", out=out)
            assert result is out
    actual = np.asarray(result)
    assert actual.dtype == np.int64 and actual.shape == (size,)
    np.testing.assert_array_equal(np.asarray(owner).view(np.uint64), source.view(np.uint64))
    guard_array = np.asarray(guard)
    assert np.all(guard_array[::2] == -977) and guard_array[-1] == -977
    if special is None:
        assert not captured, [str(w.message) for w in captured]
        delta = 0.5 if case != "astype" else 0.
        expected = np.array([int(float(x) + delta) for x in data], dtype=np.int64)
        np.testing.assert_array_equal(actual, expected)
    return dict(size=size, step=step, case=case, special=special,
                warnings=[str(w.message) for w in captured],
                digest=hashlib.sha256(actual.tobytes()).hexdigest())


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("output", type=Path)
    parser.add_argument("--exceptional", action="store_true")
    args = parser.parse_args()
    records = [execute(*case) for case in fixtures(args.exceptional)]
    with gzip.open(args.output, "wt") as stream:
        json.dump(dict(build=build_record(), records=records,
                       script=hashlib.sha256(Path(__file__).read_bytes()).hexdigest()), stream)
    print(len(records), "exceptional observations" if args.exceptional else "checked conversions")


if __name__ == "__main__":
    main()
