"""Trace Cython source loops back to generated Python C API calls."""

from collections import defaultdict
import re

from path_inventory import ROOT, sites
from path_coverage import save_rows


LOCATION = re.compile(r'/\* "(nvarray/[^"]+)"[:](\d+)')
PYTHON = re.compile(
    r'\b((?:__Pyx_+)?Py(?:Number|Long|Float|Object|Sequence|List|Tuple|Dict|Bool|Iter)_[\w]+|'
    r'__Pyx_(?:GetItem|SetItem|PyInt|PyFloat|PyObject|PyNumber|Call)[\w]*|_get|_set)\('
)


def loop_python(root=ROOT):
    # A location comment belongs to the generated block that follows it.
    calls = defaultdict(set)
    location = None
    with (root / "nvarray/_core.cpp").open(encoding="utf-8") as stream:
        for line in stream:
            if match := LOCATION.search(line):
                location = match.group(1), int(match.group(2))
            elif location and not line.lstrip().startswith(("*", "#", "/*")):
                calls[location].update(PYTHON.findall(line))
    by_file = {}
    for site in sites(root):
        if site["kind"] != "loop" or not site["source"].endswith((".pxi", ".pyx")):
            continue
        filename, start = site["source"], site["line"]
        if filename not in by_file:
            by_file[filename] = (root / filename).read_text().splitlines()
        lines = by_file[filename]
        if not lines[start-1].rstrip().endswith(":"):
            continue
        indent = len(lines[start-1]) - len(lines[start-1].lstrip())
        for n in range(start, len(lines)):
            text = lines[n]
            if not text.strip() or text.lstrip().startswith("#"):
                continue
            if len(text) - len(text.lstrip()) <= indent:
                break
            emitted = calls.get((filename, n + 1))
            if emitted:
                yield dict(site=site["id"], family=site["family"], owner=site["owner"],
                           source=filename, loop=start, line=n + 1,
                           expression=text.strip(), calls=" ".join(sorted(emitted)))


if __name__ == "__main__":
    import argparse
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("destination")
    from pathlib import Path
    save_rows(Path(parser.parse_args().destination), loop_python())
