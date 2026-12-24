"""Keep the small diagnostic records needed by the mutation tests."""

import argparse
import gzip

from combined_review import BASE, ROOT, PROFILES
from path_contour_check import require
import path_coverage as pc


def examples(data, name, mode):
    yield "path-sites", data / mode / "path-sites.json"
    for label in (
        "asinh",
        "allocation",
        "bincount",
        "indexing",
        "public_edges",
        "assembly",
        "reduction",
        "conversion",
        "unary_rows",
    ):
        if (
            name.startswith("fluffy-")
            or label == "asinh"
            or (
                name.startswith("bill-")
                and label in ("bincount", "public_edges", "unary_rows")
            )
        ):
            yield label, data / ("check" + mode) / (label + ".json.gz")
    if name in ("fluffy-native", "fluffy-common", "fred-common", "george2-native"):
        yield "workload_edges", data / mode / "workload_edges.json.gz"
    if name == "fluffy-native":
        yield "chart", data / mode / "chart.json.gz"
        for label in ("edges", "zero", "buckets", "packed-4"):
            yield label, data / "checknative" / (label + ".json.gz")
        yield "rounding-series-1", data / "rounding-series-1.json.gz"
        yield "startup", data / "startup.json.gz"
        yield "release-edges", data / "checkrelease" / "edges.json.gz"
    if name == "bill-native":
        for label in ("frontier", "edges", "failures", "limits"):
            yield label, data / "expanded" / (label + "-native.json.gz")
    if name == "george2-native":
        for key in ("native", "release"):
            yield "math-" + key, data / "expanded" / ("math-" + key + ".json.gz")


def fixtures(write):
    for name in PROFILES:
        host, mode = name.split("-")
        data = ROOT / (host + "-data")
        folder = BASE / name
        if write:
            folder.mkdir(exist_ok=True)
        for label, path in examples(data, name, mode):
            target = folder / (label + ".json.gz")
            if write:
                raw = path.read_bytes()
                target.write_bytes(
                    raw if path.suffix == ".gz" else gzip.compress(raw, mtime=0)
                )
            require(pc.document(target) == pc.document(path), (name, label))


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--write", action="store_true")
    fixtures(parser.parse_args().write)
