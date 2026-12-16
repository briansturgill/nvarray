"""Measure indexing and ndarray interchange across all supported ranks."""

import argparse
import gc
import platform
import statistics
import sys
import timeit

import numpy as np
import nvarray as nv


def add_index_cases(add):
    for rank, shape in enumerate([(96,), (32, 12), (12, 8, 6), (8, 6, 5, 4)], 1):
        for layout in ["C", "reverse", "transpose"]:
            if rank == 1 and layout == "transpose":
                continue
            values = np.arange(np.prod(shape), dtype=np.float64).reshape(shape)
            a, b = nv.asarray(values.copy()), values
            if layout == "reverse":
                stride = (slice(None, None, -2),) * rank
                a, b = a[stride], b[stride]
            elif layout == "transpose":
                a, b = a.T, b.T
            key = (-1,) * rank if rank > 1 else -1
            prefix = f"{rank}D/{layout}"
            add(prefix + "/scalar read", lambda a=a, k=key: a[k], lambda b=b, k=key: b[k])
            add(prefix + "/scalar write", lambda a=a, k=key: a.__setitem__(k, 1.5),
                lambda b=b, k=key: b.__setitem__(k, 1.5))
            mixed = (-1, Ellipsis, slice(None, None, -1)) if rank > 1 else (None, slice(1, None, 2))
            add(prefix + "/mixed view", lambda a=a, k=mixed: a[k], lambda b=b, k=mixed: b[k])
            key = (slice(1, None, 2),) * rank
            add(prefix + "/slice view", lambda a=a, k=key: a[k], lambda b=b, k=key: b[k])
            if rank > 1:
                add(prefix + "/axis view", lambda a=a: a[-1], lambda b=b: b[-1])
                add(prefix + "/axis fill", lambda a=a: a.__setitem__(-1, 2.5),
                    lambda b=b: b.__setitem__(-1, 2.5))
            refs = ([0, -1, 1],) + (slice(None),) * (rank - 1)
            keys = (nv.array(refs[0]),) + refs[1:]
            add(prefix + "/first-axis gather", lambda a=a, k=keys: a[k], lambda b=b, k=refs: b[k])
            add(prefix + "/first-axis scatter", lambda a=a, k=keys: a.__setitem__(k, 3.5),
                lambda b=b, k=refs: b.__setitem__(k, 3.5), 1200)
            if rank > 1:
                refs = tuple(np.array([0, -1, 1]) for _ in range(rank))
                keys = tuple(nv.asarray(x) for x in refs)
                add(prefix + "/paired gather", lambda a=a, k=keys: a[k], lambda b=b, k=refs: b[k])
                add(prefix + "/paired scatter", lambda a=a, k=keys: a.__setitem__(k, 3.5),
                    lambda b=b, k=refs: b.__setitem__(k, 3.5), 1200)
            if rank >= 3:
                refs = (np.array([0, -1]), slice(None, None, -1), Ellipsis, np.array([-1, 0]))
                keys = (nv.asarray(refs[0]), *refs[1:-1], nv.asarray(refs[-1]))
                add(prefix + "/mixed advanced gather", lambda a=a, k=keys: a[k],
                    lambda b=b, k=refs: b[k], 1200)
                output = b[refs].copy()
                values = nv.asarray(output.copy())
                add(prefix + "/mixed advanced scatter", lambda a=a, k=keys, v=values: a.__setitem__(k, v),
                    lambda b=b, k=refs, v=output: b.__setitem__(k, v), 1200)
            if rank > 1:
                sliced = (slice(None),) * (rank - 1) + (slice(None, None, -1),)
                output = b.copy()
                values = nv.asarray(output.copy())
                add(prefix + "/strided array write",
                    lambda a=a, k=sliced, v=values: a.__setitem__(k, v),
                    lambda b=b, k=sliced, v=output: b.__setitem__(k, v), 1200)
            refmask = np.arange(b.size).reshape(b.shape) % 3 == 0
            mask = nv.asarray(refmask)
            add(prefix + "/mask gather", lambda a=a, k=mask: a[k], lambda b=b, k=refmask: b[k], 1200)
            add(prefix + "/mask scatter", lambda a=a, k=mask: a.__setitem__(k, 4.5),
                lambda b=b, k=refmask: b.__setitem__(k, 4.5), 1200)

    rng = np.random.default_rng(321)
    for count in (1024, 32768):
        for step in (1, -1, 2):
            shape = count * 4
            a, b = nv.arange(shape, dtype=float)[::step], np.arange(shape, dtype=float)[::step]
            indices = rng.integers(-len(b), len(b), count, dtype=np.int64)
            key = nv.asarray(indices)
            prefix = f"1D/{count} indices/step {step}"
            calls = 1600 if count < 4096 else 250
            add(prefix + "/integer gather", lambda a=a, k=key: a[k],
                lambda b=b, k=indices: b[k], calls)
            add(prefix + "/integer scatter", lambda a=a, k=key: a.__setitem__(k, 2.5),
                lambda b=b, k=indices: b.__setitem__(k, 2.5), calls)


def add_transfer_cases(add):
    for rank, shape in enumerate([(1024,), (32, 32), (8, 8, 16), (4, 4, 8, 8)], 1):
        for dtype in (np.float64, np.int64, np.bool_):
            owned = nv.ones(shape, dtype={np.float64: float, np.int64: int, np.bool_: bool}[dtype])
            for layout in ["C", "reverse", "F", "readonly"]:
                if rank == 1 and layout == "F":
                    continue
                b = np.arange(np.prod(shape)).astype(dtype).reshape(shape)
                a = owned
                if layout == "reverse":
                    key = (slice(None, None, -2),) * rank
                    a, b = a[key], b[key]
                if layout == "F":
                    a, b = a.T, b.T
                if layout == "readonly":
                    b.flags.writeable = False
                    a = nv.asarray(b)
                prefix = f"{rank}D/{np.dtype(dtype).name}/{layout}"
                add(prefix + "/zero-copy import", lambda b=b: nv.asarray(b, copy=False),
                    lambda b=b: np.asarray(b, copy=False), 1600)
                add(prefix + "/copy import", lambda b=b: nv.array(b), lambda b=b: np.array(b, order="C"), 1200)
                if layout == "F":
                    add(prefix + "/tobytes export", a.tobytes, b.tobytes, 1200)
                add(prefix + "/zero-copy export", lambda a=a: np.asarray(a, copy=False),
                    lambda b=b: np.asarray(b, copy=False), 1600)
                add(prefix + "/buffer to ndarray", lambda a=a: np.asarray(memoryview(a), copy=False),
                    lambda b=b: np.asarray(memoryview(b), copy=False), 1600)
                add(prefix + "/buffer export", lambda a=a: memoryview(a), lambda b=b: memoryview(b), 1600)


def main(argv=None):
    parser = argparse.ArgumentParser()
    parser.add_argument("--samples", type=int, default=5)
    parser.add_argument("--group", choices=["all", "index", "transfer"], default="all")
    args = parser.parse_args(argv)
    if args.samples < 1:
        parser.error("--samples must be at least one")

    cases = []

    def add(name, left, right, calls=4000):
        cases.append((name, left, right, calls))

    if args.group != "transfer":
        add_index_cases(add)
    if args.group != "index":
        add_transfer_cases(add)

    gc.disable()
    from nvarray import _core
    mode = "common" if _core._common_kernels else "native"
    print(f"# Indexing and ndarray interchange ({platform.machine()}, {platform.system()}, {mode})")
    print()
    print(f"Python {sys.version.split()[0]}, NumPy {np.__version__}, {len(cases)} cases.")
    print()
    print("Zero-copy import and export reference times are NumPy ndarray identity calls.")
    print("Buffer to ndarray times construct a memoryview and share it with NumPy on both sides.")
    print("Copy import constructs writable independent C-order storage on both sides.")
    print()
    print("| Case | nvarray ns | NumPy ns | NumPy / nvarray |", flush=True)
    print("| --- | ---: | ---: | ---: |", flush=True)
    for label, left, right, calls in cases:
        timers = timeit.Timer(left), timeit.Timer(right)
        times = [[], []]
        for repeat in range(args.samples):
            for i in ((0, 1) if repeat % 2 == 0 else (1, 0)):
                times[i].append(timers[i].timeit(calls) * 1e9 / calls)
        a, b = map(statistics.median, times)
        print(f"| {label} | {a:.1f} | {b:.1f} | {b / a:.3f} |", flush=True)


if __name__ == "__main__":
    main()
