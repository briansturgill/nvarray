"""Compare quiet NaN payloads across allocation, reuse and layout choices."""
from pathlib import Path
from collections import Counter
import gzip
import hashlib
import json

import numpy as np
import nvarray as nv

from benchmarks.audit_build import build_record

SIZES = (1, 2, 3, 7, 8, 9, 15, 16, 17, 31, 32, 33, 63, 64, 65, 127, 128,
         129, 511, 512, 513, 1023, 1024, 1025, 4097, 9801, 32769)
LAYOUTS = ("dense", "reversed", "stepped", "mixed", "row", "column", "mirrored")


def matrices(n, layout):
    shape = (3, n)
    a, b = np.ones(shape), np.ones(shape)
    if layout == "row":
        b = np.ones((1, n))
    if layout == "column":
        b = np.ones((3, 1))
    a.view(np.uint64)[:] = np.arange(a.size).reshape(a.shape) + np.uint64(0x7ff8000000010000)
    b.view(np.uint64)[:] = np.arange(b.size).reshape(b.shape) + np.uint64(0xfff8000000020000)
    if layout == "mirrored":
        return nv.array(a), nv.array(b)[::-1, :]
    if layout in ("stepped", "mixed"):
        return nv.array(np.repeat(a, 2, axis=1))[:, ::2], nv.array(b) if layout == "mixed" else nv.array(np.repeat(b, 2, axis=1))[:, ::2]
    if layout == "reversed":
        return nv.array(a)[:, ::-1], nv.array(b)[:, ::-1]
    if layout == "dense":
        return nv.array(a.ravel()), nv.array(b.ravel())
    return nv.array(a), nv.array(b)


def probes():
    for n in SIZES:
        for layout in LAYOUTS:
            a, b = matrices(n, layout)
            left = np.asarray(a).view(np.uint64).copy()
            right = np.asarray(b).view(np.uint64).copy()
            for name in ("add", "multiply"):
                op = getattr(nv, name)
                for reverse in (False, True):
                    args = (b, a) if reverse else (a, b)
                    for mode in ("allocation", "reuse", "stepped-out"):
                        if mode == "allocation":
                            result = op(*args)
                        else:
                            if mode == "stepped-out":
                                guard = nv.full((*a.shape[:-1], a.shape[-1] * 2 + 1), -117.)
                                out = guard[..., 1::2]
                            else:
                                out = nv.empty(a.shape)
                            result = op(*args, out=out)
                            assert result is out
                            if mode == "stepped-out":
                                assert np.all(np.asarray(guard)[..., ::2] == -117.)
                        actual = np.asarray(result)
                        assert actual.dtype == np.float64 and actual.shape == a.shape
                        assert np.all(np.isnan(actual))
                        numpy_args = tuple(np.asarray(x) for x in args)
                        if mode == "allocation":
                            ref = getattr(np, name)(*numpy_args)
                        else:
                            ref = (np.empty(a.shape) if mode == "reuse" else
                                   np.empty((*a.shape[:-1], a.shape[-1] * 2 + 1))[..., 1::2])
                            getattr(np, name)(*numpy_args, out=ref)
                        assert ref.shape == actual.shape and ref.dtype == actual.dtype
                        observed = actual.view(np.uint64)
                        reference = ref.view(np.uint64)
                        bits = [np.broadcast_to(x.view(np.uint64), a.shape) for x in numpy_args]
                        np.testing.assert_array_equal(observed, bits[0])
                        def selection(array):
                            return [int(np.sum(array == x)) for x in bits]
                        different = np.flatnonzero(observed != reference)
                        yield dict(size=n, layout=layout, operation=name, reverse=reverse,
                                   mode=mode, changed=len(different), elements=actual.size,
                                   first=int(different[0]) if len(different) else None,
                                   native=selection(observed), numpy=selection(reference),
                                   numpy_digest=hashlib.sha256(ref.tobytes()).hexdigest(),
                                   digest=hashlib.sha256(actual.tobytes()).hexdigest())
            np.testing.assert_array_equal(np.asarray(a).view(np.uint64), left)
            np.testing.assert_array_equal(np.asarray(b).view(np.uint64), right)


if __name__ == "__main__":
    rows = list(probes())
    with gzip.open("payload.json.gz", "wt") as stream:
        json.dump(dict(records=rows, build=build_record(),
                       script=hashlib.sha256(Path(__file__).read_bytes()).hexdigest()), stream)
    bad = [r for r in rows if r["changed"]]
    print(np.__version__, len(rows), len(bad),
          Counter((r["layout"], r["mode"]) for r in bad))
    for source in ("native", "numpy"):
        print(source, Counter("left" if r[source][0] == r["elements"] else "right"
                              if r[source][1] == r["elements"] else "mixed" for r in rows))
