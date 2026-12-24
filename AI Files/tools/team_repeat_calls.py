"""Repeat public worker calls across cooldowns and verify every returned array."""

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
    yield "cold", 0, 1, 8
    yield "warm", 0, 1, 8
    original = list(base.cases())[2:-2]
    for group in range(3):
        for case in original:
            yield (*case[:3], (12, 16, 24)[group])


def collect():
    import nvarray as nv
    from nvarray import _core

    binary = Path(_core.__file__).resolve()
    assert __debug__ and binary.parent == Path.cwd() / "nvarray"
    traced = hasattr(_core, "_trace_start")
    out = []
    for case in cases():
        fn = base.fixture(nv, case)
        reference = base.signature_for(case, base.fixture(base.np, case)())
        if case[-1] > 8:
            time.sleep(0.014)
        if traced:
            _core._audit_reset()
            _core._trace_start()
        try:
            values = [fn() for _ in range(case[-1])]
        finally:
            if traced:
                markers = _core._trace_end()
                _, work = _core._audit_counts()
        assert all(base.signature_for(case, v) == reference for v in values), case
        del values
        row = dict(case=case, result=reference)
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
