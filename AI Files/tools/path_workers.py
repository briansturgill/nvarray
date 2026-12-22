"""Isolate the first parallel predicate job and check its entire destination."""

import argparse
import gzip
import hashlib
import json
import os
from pathlib import Path
import subprocess
import sys

from path_dispatch import PREDICATES


def jobs():
    for name in PREDICATES:
        for reverse in (False, True):
            yield name, reverse


def first_job(name, reverse):
    import numpy as np
    import nvarray as nv
    from nvarray import _core

    binary = Path(_core.__file__).resolve()
    assert binary.parent == Path.cwd() / "nvarray"
    # Lane and tail exceptions also detect chunk-order mistakes on reversed data.
    data = np.full(32769, 0.5)
    data[::37] = np.inf
    data[::43] = -np.inf
    data[::47] = np.nan
    data[::53] = -0.0
    step = -1 if reverse else 1
    source = nv.asarray(data, copy=True)[::step]
    operation = getattr(nv, name)
    expected = getattr(np, name)(data[::step])
    out = nv.asarray(~expected, copy=True)
    warm = nv.full(32768, 0.5)
    warm_out = nv.empty(32768, dtype=bool)
    # The pool defers startup for eight requests. A fresh interpreter gives
    # the measured call a chance to dispatch before the idle timeout.
    for _ in range(8):
        nv.isfinite(warm, out=warm_out)
    _core._audit_reset()
    _core._trace_start()
    assert operation(source, out=out) is out
    markers = _core._trace_end()
    _, work = _core._audit_counts()
    np.testing.assert_array_equal(out, expected, strict=True)
    np.testing.assert_array_equal(source, data[::step], strict=True)
    return dict(
        binary=hashlib.sha256(binary.read_bytes()).hexdigest(),
        name=name,
        reverse=reverse,
        markers=markers,
        work=work,
        status="passed",
    )


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("output", type=Path, nargs="?")
    parser.add_argument("--child", choices=PREDICATES)
    parser.add_argument("--reverse", action="store_true")
    args = parser.parse_args()
    if not __debug__:
        parser.error("Assertions must be enabled")
    if args.child:
        print(json.dumps(first_job(args.child, args.reverse)))
        return
    if not args.output:
        parser.error("Expected a worker evidence file")
    script = Path(__file__).resolve()
    records = []
    for name, reverse in jobs():
        command = [sys.executable, str(script), "--child", name]
        if reverse:
            command.append("--reverse")
        for _ in range(3):
            result = subprocess.check_output(
                command,
                env=dict(
                    os.environ, PYTHONPATH=str(Path.cwd()), OPENBLAS_NUM_THREADS="1"
                ),
            )
            records.append(json.loads(result))
    with gzip.open(args.output, "wt") as stream:
        json.dump(
            dict(
                script=hashlib.sha256(script.read_bytes()).hexdigest(), records=records
            ),
            stream,
        )


if __name__ == "__main__":
    main()
