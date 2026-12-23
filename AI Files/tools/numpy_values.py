"""Classify every value difference using a second check specific to its inputs."""

from collections import Counter
import argparse
import gzip
import hashlib
import json
import math
from pathlib import Path
import warnings

from numpy_contract import Recorder, np, pytest, _core

PREDICATES = {
    "isinf": math.isinf,
    "isnan": math.isnan,
    "signbit": lambda x: math.copysign(1.0, x) < 0,
    "isfinite": math.isfinite,
}


def explain(name, args, kw, result):
    a = np.asarray(result)
    if name in PREDICATES:
        src = np.asarray(args[0])
        truth = np.fromiter(map(PREDICATES[name], src.flat), bool).reshape(src.shape)
        np.testing.assert_array_equal(a, truth, strict=True)
        return "scalar predicate agrees"
    if name == "argsort":
        src = np.asarray(args[0])
        assert kw.get("kind") is None
        axis = kw.get("axis", -1)
        if axis is None:
            src = src.ravel()
            axis = 0
        indices = np.arange(src.shape[axis])
        shape = [1] * src.ndim
        shape[axis] = -1
        np.testing.assert_array_equal(
            np.sort(a, axis=axis), np.broadcast_to(indices.reshape(shape), a.shape)
        )
        np.testing.assert_array_equal(
            np.take_along_axis(src, a, axis=axis), np.sort(src, axis=axis)
        )
        np.testing.assert_array_equal(a, np.argsort(src, axis=axis, kind="stable"))
        return "stable tie permutation"
    if name == "interp":
        x, xp, fp = map(np.asarray, args)
        period = kw["period"]
        points = xp % period
        assert np.unique(points).size < points.size
        order = np.argsort(points, kind="stable")
        t, v = points[order], fp[order]
        expected = np.interp(
            x % period, np.r_[t[-1] - period, t, t[0] + period], np.r_[v[-1], v, v[0]]
        )
        np.testing.assert_allclose(a, expected, rtol=2e-13, atol=1e-15)
        return "stable periodic duplicates"
    values = tuple(np.asarray(v) for v in args)
    assert values and all(v.dtype.kind == "b" for v in values), (
        name,
        [v.dtype for v in values],
    )
    op = getattr(np, name)
    assert op(*values).dtype == np.dtype("float16") and a.dtype == np.dtype("float64")
    widened = op(*(v.astype(float) for v in values))
    np.testing.assert_allclose(
        a, np.broadcast_to(widened, a.shape), rtol=2e-13, atol=1e-15, strict=True
    )
    return "Boolean inputs in float64"


class Review(Recorder):
    def __init__(self, folder):
        super().__init__()
        events = json.loads(gzip.decompress((folder / "events.json.gz").read_bytes()))
        self.required = {
            (api, case) for api, case, issues in events if "value" in issues
        }
        self.visited = set()
        self.categories = Counter()

    def pytest_collection_modifyitems(self, items):
        super().pytest_collection_modifyitems(items)
        nodes = {case.rsplit("#", 1)[0] for _, case in self.required}
        items[:] = [i for i in items if i.nodeid in nodes]

    def observe(self, request, api, args, kwargs, *, error=None):
        node = request.node.nodeid
        self.nodes[node] += 1
        case = api, f"{node}#{self.nodes[node]}"
        result = self.original(request, api, args, kwargs, error=error)
        if case in self.required:
            assert case not in self.visited
            self.visited.add(case)
            with warnings.catch_warnings(), np.errstate(all="ignore"):
                warnings.simplefilter("ignore")
                category = explain(api.split(".")[-1], args, kwargs, result)
            self.categories[category] += 1
        return result


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("folder", type=Path)
    folder = parser.parse_args().folder
    audit = Review(folder)
    files = [
        str(p)
        for p in sorted(Path("tests").glob("test_*.py"))
        if "observe(" in p.read_text()
    ]
    if audit.required:
        result = pytest.main(
            ["-q", "-x", "--disable-warnings", "--import-mode=importlib", *files],
            plugins=[audit],
        )
        if result or audit.required != audit.visited:
            raise SystemExit("one or more numerical differences need investigation")
    metadata = json.loads((folder / "summary.json").read_bytes())
    binary = hashlib.sha256(Path(_core.__file__).read_bytes()).hexdigest()
    assert metadata["extension"] == binary and metadata["numpy"] == np.__version__
    summary = dict(
        categories=audit.categories,
        binary=binary,
        script=hashlib.sha256(Path(__file__).read_bytes()).hexdigest(),
    )
    (folder / "numerical.json").write_text(json.dumps(summary, indent=2) + "\n")
    print(audit.categories)


if __name__ == "__main__":
    main()
