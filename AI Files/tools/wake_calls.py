"""Use a different public operation for wake-up and require separate completion counts."""

import gzip
import json
import os
from pathlib import Path
import sys
import time

if __name__ == "__main__":
    sys.path.insert(
        0, os.environ.get("NVARRAY_TEAM_INPUTS", str(Path(__file__).resolve().parent))
    )

import team_calls as base


def cases():
    yield ("cold", 0, 1, 8), None
    for case in list(base.cases())[2:-2]:
        # Use a separate public caller so each completion is attributable.
        for op in (0, 14, 16, 3, 21):
            prime = ("predicate", 1, 1, 1) if op == 21 else ("matrix", op, 1, 1)

            def route(c):
                return (
                    "predicate"
                    if c[0] == "predicate"
                    else "binary" if c[1] < 14 else "unary"
                )

            if route(prime) != route(case):
                yield (*case[:3], 2), prime


def collect():
    import nvarray as nv
    from nvarray import _core

    binary = Path(_core.__file__).resolve()
    assert __debug__ and binary.parent == Path.cwd() / "nvarray"
    traced = hasattr(_core, "_trace_start")
    out = []
    for case, prime in cases():
        fn = base.fixture(nv, case)
        reference = base.signature_for(case, base.fixture(base.np, case)())
        if prime:
            warm = base.fixture(nv, prime)
            other = base.signature_for(prime, base.fixture(base.np, prime)())
            time.sleep(0.014)
        if traced:
            _core._audit_reset()
            _core._trace_start()
        try:
            if prime:
                first = warm()
            values = [fn() for _ in range(case[-1])]
        finally:
            if traced:
                markers = _core._trace_end()
                _, work = _core._audit_counts()
        assert all(base.signature_for(case, v) == reference for v in values), case
        del values
        if prime:
            assert base.signature_for(prime, first) == other
        row = dict(
            case=case, prime=prime, result=reference, warm=other if prime else None
        )
        if traced:
            row.update(markers=markers, work=work)
        out.append(row)
    return dict(
        binary=base.sha(binary),
        driver=base.sha(Path(__file__)),
        fixture=base.sha(Path(base.__file__)),
        records=out,
    )


if __name__ == "__main__":
    result = collect()
    Path(sys.argv[1]).write_bytes(
        gzip.compress(json.dumps(result, separators=(",", ":")).encode(), mtime=0)
    )
    print(result["binary"], len(result["records"]), flush=True)
