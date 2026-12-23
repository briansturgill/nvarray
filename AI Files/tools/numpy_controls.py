"""Independent checks for output storage, layout propagation and positional calls."""

from pathlib import Path
import argparse
import hashlib
import json
import warnings

from numpy_contract import (
    public,
    np,
    nv,
    _core,
    differences,
    alignment,
    counterpart,
    reference,
    write_csv,
    read_csv,
    compare,
)


def fixtures(api, module, size=17):
    name = api.rsplit(".", 1)[1]
    source = public.ALIASES.get(name, {"max": "amax", "min": "amin"}.get(name, name))
    _, args, kwargs, expected = public.output.output_case(source, size, module)
    del kwargs["out"]
    return args, kwargs, expected


def as_tuple(v):
    return v if isinstance(v, tuple) else (v,)


def destination(module, expected, step):
    dtype = {"b": bool, "i": int, "f": float}[expected.dtype.kind]
    shape = (*expected.shape[:-1], expected.shape[-1] * abs(step) + 8)
    backing = module.full(shape, True if dtype is bool else -991, dtype=dtype)
    target = backing[..., 4:-4][..., ::step]
    if dtype is bool:
        target[...] = module.asarray(np.logical_not(expected))
    mask = np.ones(shape, dtype=bool)
    mask[..., 4:-4][..., ::step] = False
    return backing, target, mask, np.asarray(backing)[mask].copy()


def output_status(api, module, size, step):
    """Use the allocating result as the oracle and compare every untouched element."""
    op = public.ENTRIES[api][1] if module is nv else counterpart(api)[1]
    args, kwargs, expect = fixtures(api, module, size)
    controls = [destination(module, x, step) for x in as_tuple(expect)]
    targets = tuple(c[1] for c in controls)
    try:
        result = op(
            *args, **kwargs, out=targets if isinstance(expect, tuple) else targets[0]
        )
    except (TypeError, ValueError) as exc:
        return type(exc).__name__
    issues = {}
    for x, y, (parent, target, mask, old) in zip(
        as_tuple(result), as_tuple(expect), controls, strict=True
    ):
        if x is not target:
            issues["identity"] = True
        if not np.array_equal(np.asarray(parent)[mask], old):
            issues["outside"] = True
        compare(x, y, [], issues)
    # Destination strides were imposed by the caller.
    for name in ("strides", "singleton", "empty-strides"):
        issues.pop(name, None)
    return " ".join(sorted(issues)) or "ok"


def output_rows():
    for api in public.output_entries():
        record = dict(api=api)
        for size in (5, 16, 17, 129):
            for step in (1, 2, -1, -3):
                for tag, module in (("nv", nv), ("np", np)):
                    record[f"{tag}_{size}_{step}"] = output_status(
                        api, module, size, step
                    )
        yield record


def transform(obj, variant):
    if isinstance(obj, tuple):
        return tuple(transform(x, variant) for x in obj)
    if not isinstance(obj, nv.nvarray) or obj.ndim < 2:
        return obj
    a = np.asarray(obj)
    f = np.asfortranarray(a)
    if variant == "C":
        data = np.ascontiguousarray(a)
    elif variant == "F":
        data = f
    elif variant == "reverse-F":
        data = f[::-1]
    else:
        data = np.empty((2 * len(f), *f.shape[1:]), dtype=a.dtype, order="F")[::2]
        data[...] = f
    return nv.asarray(data, copy=False)


def layout_args(api):
    name = api.rsplit(".", 1)[-1]
    if api in public.output_entries():
        args, kwargs, _ = fixtures(api, nv)
        return args, kwargs
    a = nv.arange(15).reshape(3, 5)
    if name in {"hstack", "vstack", "column_stack"}:
        return ((a, a),), {}
    if name == "where":
        return (a > 2, a, 0), {}
    if name == "full_like":
        return (a, 4), {}
    if name == "astype":
        return (a, float), {}
    return (a,), {}


def reshape_status(module, x):
    try:
        r = module.reshape(x, (-1,), copy=False)
    except (TypeError, ValueError) as exc:
        return type(exc).__name__
    return "view" if np.shares_memory(np.asarray(x), np.asarray(r)) else "copy"


def layouts():
    names = {
        "copy",
        "array",
        "asarray",
        "zeros_like",
        "ones_like",
        "empty_like",
        "full_like",
        "where",
        "hstack",
        "vstack",
        "column_stack",
        "diff",
        "sort",
        "argsort",
        "astype",
    }
    api_set = set(public.output_entries())
    api_set.update(api for api in public.ENTRIES if api.split(".")[-1] in names)
    for api in sorted(api_set):
        op = public.ENTRIES[api][1]
        initial, options = layout_args(api)
        for variant in ("C", "F", "reverse-F", "stepped-F"):
            args = transform(initial, variant)
            for k in (
                (False, True)
                if "order" in public.ENTRIES[api][2].parameters
                else (False,)
            ):
                kw = {**options, "order": "K"} if k else options
                status, expected, exc, pairs = reference(api, args, kw)
                assert status == "compared"
                result, err = None, None
                try:
                    result = op(*args, **kw)
                except (TypeError, ValueError) as e:
                    err = e
                issues = differences(api, result, err, expected, exc, pairs)
                data = dict(
                    api=api,
                    layout=variant,
                    order="K" if k else "default",
                    issues=" ".join(sorted(issues)),
                    nv_strides="",
                    np_strides="",
                    nv_flat="",
                    np_flat="",
                )
                if not err and not exc:
                    a, b = as_tuple(result)[0], as_tuple(expected)[0]
                    if isinstance(a, nv.nvarray) and isinstance(b, np.ndarray):
                        data.update(
                            nv_strides=str(a.strides),
                            np_strides=str(b.strides),
                            nv_flat=reshape_status(nv, a),
                            np_flat=reshape_status(np, b),
                        )
                else:
                    data["issues"] += " " + str(
                        issues.get("acceptance", "both rejected")
                    )
                yield data


def positional_cases():
    """Test a meaningful positional prefix through each competing argument slot."""
    for api, (kind, op, sig) in sorted(public.ENTRIES.items()):
        if not sig or kind != "callable":
            continue
        ref = counterpart(api)[1]
        name = api.split(".")[-1]
        for param in sig.parameters.values():
            if param.name == "self":
                continue
            slot = alignment(sig, param, ref)
            if slot["slot_review"] not in {"different role", "no slot"}:
                continue
            a = nv.array([[3.0, 1.0, 3.0], [2.0, 1.0, 4.0]])
            if name == "unique":
                args = (a, True, 0)
            elif name == "take":
                args = (a, [0, 1], 0, "clip")
            elif name == "norm":
                args = (a, 1, True)
            elif name == "arange":
                args = (0, 4, 1, float)
            elif name == "vecdot":
                args = (a, a, 1, nv.empty(2))
            elif name in ("cumprod", "cumsum"):
                args = (a, 1, nv.empty(a.shape))
            elif name in ("var", "std"):
                args = (a, 1, 1, True, nv.empty((2, 1)))
            else:
                dtype = (
                    bool
                    if name in ("all", "any")
                    else int if name in ("argmin", "argmax") else float
                )
                args = (a, 1, True, nv.empty((2, 1), dtype=dtype))
            args = args[: slot["slot"]]
            status, expected, exc, pairs = reference(api, args, {})
            assert status == "compared"
            result, caught = None, None
            try:
                result = op(*args)
            except (TypeError, ValueError) as e:
                caught = e
            issues = differences(api, result, caught, expected, exc, pairs)
            yield dict(
                api=api,
                position=slot["slot"],
                nv_arg=param.name,
                np_arg=slot["numpy_slot"],
                nv=type(caught).__name__ if caught else "ok",
                np=type(exc).__name__ if exc else "ok",
                differences=" ".join(sorted(issues)),
            )


def keyword_args(api):
    name = api.split(".")[-1]
    if name in {"set_vector_math", "vector_math"}:
        return (not nv.get_vector_math(),), {}
    if name == "astype":
        return (nv.arange(4), float), {}
    if name in ("uniform", "randint"):
        return (1, 4), {}
    if name == "seed":
        return (42,), {}
    return public.operands(name, nv)


def keyword_cases(ledger):
    """Convert a positional suffix to keywords when no successful keyword call was recorded."""
    for row in ledger:
        if row["kind"] not in ("POSITIONAL_OR_KEYWORD", "KEYWORD_ONLY") or int(
            row["keyword"]
        ):
            continue
        api, key = row["api"], row["argument"]
        name = api.split(".")[-1]
        _, op, sig = public.ENTRIES[api]
        args, kw = keyword_args(api)
        bound = sig.bind(*args, **kw)
        pos = list(sig.parameters).index(key)
        options = {
            **kw,
            **{k: bound.arguments[k] for k in list(sig.parameters)[pos : len(args)]},
        }
        assert key in options
        sig.bind(*args[:pos], **options)

        def run(a, k):
            if name in ("randint", "uniform"):
                nv.random.seed(39)
            if name in ("set_vector_math", "vector_math"):
                previous = nv.get_vector_math()
                try:
                    if name == "vector_math":
                        with op(*a, **k):
                            return nv.get_vector_math()
                    op(*a, **k)
                    return nv.get_vector_math()
                finally:
                    nv.set_vector_math(previous)
            value = op(*a, **k)
            if name == "seed":
                return nv.random.rand(5)
            return value

        def as_reference(x):
            if isinstance(x, nv.nvarray):
                return np.asarray(x)
            if isinstance(x, (tuple, list)):
                return type(x)(map(as_reference, x))
            return x

        original = as_reference(run(args, kw))
        try:
            replay = run(args[:pos], options)
        except (TypeError, ValueError) as exc:
            result = type(exc).__name__
        else:
            issues = {}
            compare(
                replay,
                original,
                [],
                issues,
                contents=name not in ("empty", "empty_like"),
            )
            result = " ".join(sorted(issues)) or "ok"
        status, _, exc, _ = reference(api, args[:pos], options)
        yield dict(
            api=api,
            argument=key,
            keywords=" ".join(sorted(options)),
            nv=result,
            np=type(exc).__name__ if exc else status if status != "compared" else "ok",
        )


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("destination", type=Path)
    folder = parser.parse_args().destination
    folder.mkdir(exist_ok=True, parents=True)
    ledger = read_csv(folder / "arguments.csv")
    with warnings.catch_warnings(), np.errstate(all="ignore"):
        warnings.simplefilter("ignore")
        for label, run in (
            ("out", output_rows),
            ("layout", layouts),
            ("positional", positional_cases),
            ("keywords", lambda: keyword_cases(ledger)),
        ):
            rows = list(run())
            write_csv(folder / (label + ".csv"), rows)
            print(label, len(rows), flush=True)
    meta = dict(
        binary=hashlib.sha256(Path(_core.__file__).read_bytes()).hexdigest(),
        tool=hashlib.sha256(Path(__file__).read_bytes()).hexdigest(),
        numpy=np.__version__,
    )
    primary = json.loads((folder / "summary.json").read_bytes())
    if primary["extension"] != meta["binary"] or primary["numpy"] != meta["numpy"]:
        raise RuntimeError(
            "run the public replay with the same extension and NumPy version first"
        )
    (folder / "controls.json").write_text(json.dumps(meta, indent=2) + "\n")
    failures = [
        (r["api"], k, v)
        for r in read_csv(folder / "out.csv")
        for k, v in r.items()
        if k.startswith("nv_") and v != "ok"
    ]
    failures.extend(
        (r["api"], r["argument"], r["nv"])
        for r in read_csv(folder / "keywords.csv")
        if r["nv"] != "ok"
    )
    failures.extend(
        (r["api"], r["nv_arg"], r["nv"])
        for r in read_csv(folder / "positional.csv")
        if r["nv"] != "ok"
    )
    if failures:
        raise RuntimeError(f"{len(failures)} failures, first five {failures[:5]}")


if __name__ == "__main__":
    main()
