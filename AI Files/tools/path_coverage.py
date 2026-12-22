"""Validate a frozen public, source, diagnostic and release evidence set.

Use --manifest to check the saved run. The default is strict. --allow-open
permits recorded gaps and quarantined supplemental builds, never missing
observations, stale files, or a failed primary suite.
Use --range-check with --report to inspect an individual range experiment.
"""

import argparse
from collections import Counter, defaultdict
import csv
import gzip
import hashlib
import io
import inspect
import json
import math
import ast
from pathlib import Path
import re
from statistics import median
import sys
import tempfile

from path_inventory import EVIDENCE, ROOT, public_review, read, sites
from vectorization_audit import source_hashes

if str(ROOT) not in sys.path:
    sys.path.insert(0, str(ROOT))

HOSTS = ("fluffy", "fred", "theburrow", "bill", "george2")
MODES = ("native", "common")
RANGE_LABELS = {
    "float dtype": (576, 10000), "float stop": (576, 10000),
    "integer step float dtype": (576, 10000), "fractional step": (576, 10000),
    "descending float": (576, 10000), "integer step": (576, 10000), "bool": (1, 2),
}
RANGE_API = ("nvarray.arange", "nvarray.creation.arange")
TEST_PREFIX = "tests/test_public_paths.py::"
SWEEP_FIELDS = ("operation", "rows", "width", "layout", "mode")
RUN_TOOLS = ("path_coverage.py", "path_inventory.py", "path_trace.py", "path_generated.py", "path_chart.py",
             "path_common.py", "path_msvc_common.py", "path_msvc_inline.py", "path_scipy.py",
             "path_report.py", "path_measure.py", "path_boundaries.py", "path_manifest.py", "path_forms.py",
             "path_replay.py", "vectorization_audit.py", "msvc_pgo_audit.py",
             "msvc_pgo_inventory.py", "native_function_review.py", "test_path_coverage.py")
RUN_REQUIRED = ("required-ranges.csv.gz", "required-public.csv.gz", "required-sites.csv.gz",
                "required-tests.txt.gz", "required-timings.csv.gz", "required-sweeps.csv.gz")
PROFILE_REQUIRED = ("audit-results.json.gz", "samples.json.gz", "path-tests.json.gz",
                    "path-sites.json.gz", "division-work.json", "guard-work.json",
                    "range-work.json", "faults.json", "native-functions.csv.gz", "replay.json.gz",
                    "chart.json.gz", "boundaries.json.gz", "forms.json.gz")


def sha(path):
    return hashlib.sha256(path.read_bytes()).hexdigest()


def document(path):
    opener = gzip.open if path.suffix == ".gz" else open
    with opener(path, "rt", encoding="utf-8-sig") as stream:
        return json.load(stream)


def save_rows(path, rows):
    data = io.StringIO()
    rows = iter(rows)
    first = next(rows, None)
    if first:
        writer = csv.DictWriter(data, fieldnames=list(first), lineterminator="\n")
        writer.writeheader()
        writer.writerow(first)
        writer.writerows(rows)
    path.write_bytes(gzip.compress(data.getvalue().encode(), mtime=0))


def keys(rows, fields):
    return [tuple(str(r[k]) for k in fields) for r in rows]


def differences(category, required, observed):
    expected, actual = Counter(iter(required)), Counter(iter(observed))
    for side, values in (("required", expected), ("observed", actual)):
        for key, count in values.items():
            if count > 1:
                yield f"{category} duplicate {side} {key}"
    for key in expected.keys() - actual.keys():
        yield f"{category} missing {key}"
    for key in actual.keys() - expected.keys():
        yield f"{category} unexpected {key}"


def range_issues(checklist, comparisons, observations):
    errors = []
    rows = [r for r in checklist if r["api"] in RANGE_API]
    errors.extend(differences("range entry", [(a, p) for a in RANGE_API for p in
        ("<entry>", "start", "stop", "step", "dtype")], keys(rows, ("api", "argument"))))
    for row in rows:
        for field in ("functional_tests", "default_tests", "nondefault_tests",
                      "invalid_tests", "edge_tests", "interaction_tests"):
            for link in row[field].split("; "):
                if not re.fullmatch(
                    r"tests/test_arange\.py::test_arange_(stop|step_and_cast|defaults_and_errors|boolean)", link
                ):
                    errors.append(f"{row['api']} {row['argument']} {field}: unrelated or absent evidence")
    required = [(f"arange: {case}", f"{size:,} elements")
                for case, sizes in RANGE_LABELS.items() for size in sizes]
    actual = [(r["operation"], r["inputs"]) for r in comparisons
              if r["operation"].startswith("arange: ") and r["numpy_ns"] and r["nvarray_ns"]]
    errors.extend(differences("range timing", required, actual))
    fields = ("case", "size", "kind", "args", "options")
    expected = read(EVIDENCE / "required-ranges.csv.gz")
    errors.extend(differences("range work", keys(expected, fields),
                              keys([r for r in observations if "case" in r], fields)))
    for row in observations:
        label = f"arange{row['args']} {row['options']}"
        if row["python_elements"]:
            errors.append(f"{label}: {row['python_elements']} Python element operations")
        if not row["values_match"]:
            errors.append(f"{label}: values or dtype differ")
        if "case" not in row:
            continue
        n, name = row["size"], row["case"]
        counts = dict(copy=0, block=0, tail=0, cast=0, typed=0)
        if name in ("integer stop", "float dtype", "float stop") and 32 <= n <= 1024:
            counts["copy"] = n
        elif row["kind"] == "float":
            counts.update(block=n // 16 * 16, tail=n % 16)
        else:
            counts["typed"] = n
        if (row.get("allocations") != 1 or row.get("object_gets") or row.get("object_sets")
                or row.get("bytes") != max(1, n) * (1 if row["kind"] == "bool" else 8)):
            errors.append(f"{label}: allocation or object work differs")
        if row.get("completed") != counts:
            errors.append(f"{label}: wrong route or work {row.get('completed')} expected {counts}")
    return errors


def public_issues(checklist, tests, required):
    passed = {node for node, status in tests["results"].items() if status == "passed"}
    errors = [f"required test {node} {tests['results'].get(node, 'missing')}"
              for node in sorted(set(required) - passed)]
    witnesses = defaultdict(list)
    for node, calls in tests["subjects"].items():
        if node not in passed:
            errors.append(f"unusable subject {node}")
            continue
        for call in calls:
            api = call["api"]
            if not node.startswith(TEST_PREFIX) or not (
                    node.endswith(f"[{api}]") or f"[{api}-" in node):
                errors.append(f"misbound subject {node} {api}")
                continue
            if "result" not in call or "markers" not in call or "work" not in call:
                errors.append(f"incomplete subject {node}")
                continue
            for field in ["<entry>", *call["arguments"]]:
                witnesses[api, field].append(node)
    for node in required:
        if node.startswith(TEST_PREFIX) and not tests["subjects"].get(node):
            errors.append(f"missing subject {node}")
    for row in checklist:
        key = row["api"], row["argument"]
        if not witnesses[key]:
            errors.append(f"unobserved public binding {key}")
    return errors, witnesses


def form_issues(observed, binary):
    from public_api_checklist import entries
    from path_forms import DEFAULTS, forms
    expected = [f"test_default_path[{api}]" for api in DEFAULTS]
    expected.extend(f"test_alternate_path[{style}-{kind}-{api}-{tag}]"
                    for style in ("positional", "keyword") for kind, api, tag in forms())
    records = observed["records"]
    errors = list(differences("public form", expected, [r["node"].split("::")[-1] for r in records]))
    if (observed["binary"] != binary or
            observed["script"] != sha(Path(__file__).with_name("path_forms.py"))):
        errors.append("wrong binding binary or script")
    signatures = {api: signature for api, _, _, signature in entries()}
    requirements = set()
    observed = defaultdict(list)
    for api, signature in signatures.items():
        if not signature:
            continue
        for p in signature.parameters.values():
            if p.default is not p.empty:
                requirements.add((api, p.name, "default"))
            if p.kind in (p.POSITIONAL_ONLY, p.POSITIONAL_OR_KEYWORD):
                requirements.add((api, p.name, "positional"))
            # The instance is bound by the descriptor in a method call.
            if p.kind in (p.KEYWORD_ONLY, p.POSITIONAL_OR_KEYWORD) and p.name not in ("self", "cls"):
                requirements.add((api, p.name, "keyword"))
    for row in records:
        node = row["node"]
        if row["status"] != "passed" or not row["subjects"]:
            errors.append(f"failed or missing public form {node}")
            continue
        for call in row["subjects"]:
            api = call["api"]
            if (api not in signatures or not (node.endswith(f"[{api}]") or f"-{api}-" in node)
                    or "result" not in call or len(call["work"]) != 34):
                errors.append(f"invalid public form {node} {api}")
                continue
            sig = signatures[api]
            explicit = set(call["arguments"])
            defaults = set(call["defaults"])
            keywords = set(call["keywords"])
            if (not keywords <= explicit or defaults & explicit or
                    (sig and set(sig.parameters) != explicit | defaults)):
                errors.append(f"wrong arguments {node}")
            for style, names in (("keyword", keywords), ("positional", explicit - keywords),
                                 ("default", defaults)):
                for field in names:
                    observed[api, field, style].append(node)
    errors.extend(f"missing public form {key}" for key in sorted(requirements - observed.keys()))
    return errors, observed


def sweep_issues(label, required, observed):
    errors = list(differences(label, keys(required, SWEEP_FIELDS), keys(observed, SWEEP_FIELDS)))
    for row in observed:
        if row["output_reuse"] != str(row["mode"].endswith("reuse")):
            errors.append(f"{label} output reuse {row['operation']} {row['mode']}")
        for backend in ("numpy", "native"):
            samples = json.loads(row[backend + "_seconds"])
            if len(samples) != 6 or min(samples) <= 0 or not math.isclose(
                    median(samples) * 1e9, float(row[backend + "_ns"]), rel_tol=1e-10):
                errors.append(f"{label} invalid samples {keys([row], SWEEP_FIELDS)[0]} {backend}")
    return errors


def replay_issues(required, replay, binary, timed, marker_count):
    errors = []
    if replay["binary"] != binary or replay["script"] != sha(Path(__file__).with_name("path_replay.py")):
        errors.append("wrong replay binary or script")
    records = replay["records"]
    errors.extend(differences("replay", keys(required, ("sweep", *SWEEP_FIELDS)),
                              [tuple(r.get("case", [])) for r in records]))
    for item in records:
        node = item["node"]
        if item["status"] != "passed" or "case" not in item:
            errors.append(f"failed or missing replay {node}")
            continue
        case = tuple(item["case"])
        if not node.endswith("::test_sweep_dispatch[" + "-".join(case) + "]"):
            errors.append(f"wrong replay node {node}")
        if not item["markers"] or any(not 0 <= int(i) < marker_count or n <= 0
                                      for i, n in item["markers"].items()):
            errors.append(f"invalid replay marker {node}")
        work = item["work"]
        # The third operand of where(mask, matrix, 0) is converted once.
        # Forbid load/store work that scales with the matrix dimensions.
        objects = [0, 1] if case[1] == "where" and item["args"][-1] == "0" else [0, 0]
        if len(work) != 34 or work[32:] != objects:
            errors.append(f"unexpected Python element work {node} {work[32:]}")
        result = item["result"]
        if case[-1].endswith("reuse") != ("out" in item["options"]) or (
                "out" in item["options"] and item["options"]["out"] != result):
            errors.append(f"wrong output in {node}")
        if timed:
            row = timed.get(case)
            if not row or result["dtype"] != row["dtype"] or tuple(result["strides"]) != ast.literal_eval(row["strides"]):
                errors.append(f"timing and replay metadata differ {node}")
    return errors


def chart_issues(samples, observations, binary, digest, marker_count):
    required = []
    for timing in samples:
        params = timing["params"]
        if params["backend"] == "nvarray":
            name = timing["fullname"]
            if "param" not in timing:
                name += f'[{params["name"]}-{params["size"]}]'
            required.append(name)
    records = observations["records"]
    errors = list(differences("chart replay", required, [row["node"] for row in records]))
    if (observations["binary"] != binary or observations["samples"] != digest or
            observations["script"] != sha(Path(__file__).with_name("path_chart.py"))):
        errors.append("wrong chart binary, script or measurements")
    for row in records:
        node = row["node"]
        if row["status"] != "passed" or "result" not in row or len(row["work"]) != 34:
            errors.append(f"failed or incomplete chart observation {node}")
        if any(not 0 <= int(i) < marker_count or n <= 0 for i, n in row["markers"].items()):
            errors.append(f"invalid chart marker {node}")
        # The field fixture constructs one fixed three-element parameter
        # vector. Its work must stay constant as the number of points grows.
        limit = 3 if "[temporary.weave-" in node else 1
        if sum(row["work"][32:]) > limit:
            errors.append(f"unexpected object access in {node} {row['work'][32:]}")
    return errors


def boundary_issues(observations, binary, marker_count):
    from path_boundaries import cases, case_id
    records = observations["records"]
    errors = list(differences("boundary", [case_id(case) for case in cases()],
                              [row.get("case") for row in records]))
    if (observations["binary"] != binary or
            observations["script"] != sha(Path(__file__).with_name("path_boundaries.py"))):
        errors.append("wrong boundary binary or script")
    for row in records:
        node = row["node"]
        if row["status"] != "passed" or not node.endswith(f'::test_boundary[{row.get("case")}]'):
            errors.append(f"failed boundary {node}")
        elif len(row["work"]) != 34 or any(not 0 <= int(i) < marker_count or n <= 0
                                           for i, n in row["markers"].items()):
            errors.append(f"invalid boundary witness {node}")
    return errors


def repeat_issues(folder, measured, build, release):
    repeat = read(folder / "repeat.csv.gz")
    required = [k[1:] for k, r in measured.items() if k[1] != "power" and float(r["ratio"]) < 1]
    errors = list(differences("non-power repeat", required, keys(repeat, SWEEP_FIELDS)))
    for row in repeat:
        if row["runs"] != "3" or not math.isclose(float(row["numpy_ns"]) / float(row["native_ns"]),
                                                  float(row["ratio"]), rel_tol=1e-10):
            errors.append(f"invalid non-power repeat {keys([row], SWEEP_FIELDS)[0]}")
    samples = document(folder / "repeat-power.json.gz")
    if samples["build"] != build or samples["script"] != sha(Path(__file__).with_name("path_measure.py")):
        errors.append("wrong power repeat binary or script")
    required = [k for k, r in measured.items() if k[1] == "power" and float(r["ratio"]) < 1]
    errors.extend(differences("power repeat", required,
                  [(r["group"], *map(str, r["params"])) for r in samples["power"]]))
    for row in samples["power"]:
        if len(row["samples"]) != 3 or any(
                median(r[field] for r in row["samples"]) != row[field] for field in ("numpy_ns", "native_ns")):
            errors.append(f"invalid power repeat {row['params']}")
    ids = lambda entries: [(r["params"]["name"], r["params"]["size"], r["params"]["backend"])
                           for r in entries]
    errors.extend(differences("temporary repeat", ids(r for r in release if "data" not in r["stats"]),
                              ids(samples["temporary"])))
    for row in samples["temporary"]:
        values = row["stats"]["data"]
        if len(values) != 6 or min(values) <= 0 or median(values) != row["stats"]["median"]:
            errors.append(f"invalid temporary repeat {row['params']}")
    return errors


def build_issues(profile, current, host, mode):
    errors = []
    if profile["pytest_exit"] or profile["common_kernels"] != (mode == "common"):
        errors.append(f"{host} {mode} failed or wrong build predicate")
    prior = profile["source_hashes"]
    for name in prior.keys() | current.keys():
        if prior.get(name) != current.get(name):
            errors.append(f"{host} {mode} stale {name}")
    return errors


def fault_issues(faults, observations, fallback=False):
    expected = [("arange", "wrong_dtype"), ("copy", "swap"), ("subtract", "swap"),
                ("sqrt", "tail"), ("sum", "tail"), ("stack", "swap"),
                ("add", "shifted-overlap"), ("add", "sentinel"),
                ("arange", "zero-sign"), ("negative", "temporary")]
    detected = [(x["name"], x["mutation"]) for x in faults["results"]
                if x["activated"] and x["clean"] and x["assertion"] == "AssertionError"]
    errors = list(differences("fault", expected, detected))
    if [(v["fault"], v["python_elements"], v["values_match"]) for v in faults["work"]] != [
        (0, 0, True), (3, 576, True)
    ]:
        errors.append("slow range mutant or clean control not distinguished")
    if fallback:
        errors.extend(differences("non-reordering controls",
            [(w, r, u) for w in (2, 3, 4) for r in (False, True) for u in (False, True)],
            [(r["width"], r["reverse"], r["reuse"]) for r in observations]))
        for row in observations:
            work = row["work"]
            if (not row["correct"] or not row["markers"] or work[3] or any(work[5:7] + work[16:18])
                    or work[4] != 35937 * row["width"]):
                errors.append(f"incorrect fallback width {row['width']} work {work}")
        return errors
    if len(observations) != 14 or not all(x["correct"] == (x["fault"] != 2)
                                           for x in observations):
        errors.append("division numerical mutation or control")
    bad = [x for x in observations if x["fault"] == 1]
    if len(bad) != 1 or bad[0]["divisor_scans"] <= 1 or bad[0]["explicit_simd_elements"]:
        errors.append("division fallback mutant survived")
    return errors


def source_issues(base):
    errors = []
    for title, actual in (("sites", list(sites())), ("public", public_review())):
        expected = read(base / f"required-{title}.csv.gz")
        fields = list(expected[0])
        errors.extend(differences(title, keys(expected, fields), keys(actual, fields)))
    return errors


def coverage_rows(site_rows, markers, tests, replays=()):
    counts = Counter()
    subjects = Counter()
    for node, hits in tests["markers"].items():
        if tests["results"].get(node) == "passed":
            counts.update({int(k): v for k, v in hits.items()})
    for node, calls in tests["subjects"].items():
        if tests["results"].get(node) == "passed":
            for call in calls:
                subjects.update({int(k): v for k, v in call["markers"].items()})
    for case in replays:
        if case["status"] == "passed":
            subjects.update({int(k): v for k, v in case["markers"].items()})
    positions = defaultdict(dict)
    predicates = {}
    inactive = {}
    for i, point in enumerate(markers):
        if "directive" in point:
            location = (point["source"], point["line"])
            predicates[location] = point["selected"]
            if not point["selected"]:
                for line in range(point["line"] + 1, point["last"] + 1):
                    inactive.setdefault((point["source"], line), point["line"])
            continue
        if point["line"]:
            positions[point["source"], point["line"]]["evaluated" if point.get("evaluated") else "entered"] = i
    for row in site_rows:
        if row["kind"] not in ("guard", "loop"):
            continue
        location = (row["source"], int(row["line"]))
        indices = positions[location]
        entered = indices.get("entered")
        hit = counts[entered] + subjects[entered]
        evaluated = indices.get("evaluated")
        missed = counts[evaluated] + subjects[evaluated] - hit if evaluated is not None else None
        status = "unmapped" if entered is None else "unentered" if not hit else (
            "body entered" if row["kind"] == "loop" else
            "both outcomes" if missed and missed > 0 else "taken only")
        if location in predicates:
            status = "compiled" if predicates[location] else "inactive predicate"
        elif location in inactive and not hit and not missed:
            status = "excluded by build"
        yield dict(id=row["id"], family=row["family"], kind=row["kind"], status=status,
                   entered=hit, rejected=missed, subject_hits=subjects[entered],
                   inactive_from=inactive.get(location, ""))


def guard_issues(observations, required):
    expected = [(r["operation"], r["inputs"]) for r in required
                if r["operation"].startswith(("logical and: int64 /", "Output reuse: logical and: int64 /",
                    "Output reuse: assign ", "Output reuse: divmod interleaved",
                    "coplanar: integer points", "mean: empty rows"))]
    rows = observations["records"]
    errors = list(differences("guard work", expected,
                  [(r["name"], f'{r["size"]:,} elements') for r in rows]))
    for row in rows:
        name, n = row["name"], row["size"]
        counts = [n if "float scalar" in name else 0,
                  n - 3 if "coplanar:" in name else 0, 0,
                  n if name.startswith("mean:") else 0]
        if row["counts"] != counts or row["object_gets"] >= n or row["object_sets"] >= n:
            errors.append(f"{name} {n}: unexpected guard work")
        if "assign " in name and row["allocations"]:
            errors.append(f"{name} {n}: unexpected allocation")
    if observations["late_exact_replay"] != 2:
        errors.append("wide coordinate failed to reach exact fallback")
    return errors


def reconstructed_rows(samples, *, common):
    """Recover timing columns without attributing this machine's metadata to a remote run."""
    from benchmarks.full_benchmark import chart
    with tempfile.TemporaryDirectory() as temp:
        path = Path(temp) / "reconstructed.csv"
        chart(dict(benchmarks=samples), common=common, vector_math=False, csv_path=path)
        fields = ("operation", "inputs", "output_reuse", "numpy_ns", "nvarray_ns",
                  "numpy_over_nvarray", "math_mode")
        return [{field: row[field] for field in fields} for row in read(path)]


def report_rows(folder, mode, info):
    """Check the frozen native CSV or rebuild the common table from its frozen samples."""
    report = (ROOT / "AI Files/benchmarks" / Path(info["report"]).name
              if mode == "native" else folder / "samples.json.gz")
    if info["report"] != report.name or not report.is_file() or sha(report) != info["report_sha256"]:
        raise ValueError("wrong full report")
    if mode == "native":
        return read(report)
    return reconstructed_rows(document(report)["rows"], common=True)


def timing_issues(rows, samples, *, common=False):
    # Every result in the chart needs its own raw backend record. Some
    # historical rows divide a timed round by the number of public calls.
    errors = []
    expected = len(rows) + sum(bool(r["numpy_ns"]) for r in rows)
    if len(samples) != expected:
        errors.append(f"sample groups {len(samples)} expected {expected}")
    missing_rounds = 0
    for row in samples:
        stats = row["stats"]
        if "data" in stats:
            data = stats["data"]
            if not data or not math.isclose(median(data), stats["median"], rel_tol=1e-10):
                errors.append(f"invalid raw timing {row['fullname']} {row['params']}")
        elif not row["params"]["name"].startswith("temporary."):
            errors.append(f"missing raw timing {row['params']}")
        else:
            missing_rounds += 1
    if missing_rounds != 36:
        errors.append(f"unexpected count of median-only temporary measurements {missing_rounds}")
    # Rebuild the actual timing table. Matching counts alone let a changed
    # fixture, backend or stale sample survive under another row's label.
    if not common:
        try:
            rebuilt = reconstructed_rows(samples, common=False)
        except (ValueError, KeyError, AssertionError) as problem:
            errors.append(f"invalid raw benchmark records {problem}")
        else:
            fields = ("operation", "inputs", "output_reuse", "numpy_ns", "nvarray_ns", "numpy_over_nvarray")
            errors.extend(differences("reconstructed timing", keys(rows, fields), keys(rebuilt, fields)))
    return errors


def trial_issues(base, host):
    required = read(base / "required-ranges.csv.gz")
    issues = []
    for suffix in ("before", "after"):
        probe = read(base / f"{host}-{suffix}.csv")
        issues.extend(differences(f"range {suffix}", keys(required, ("case", "size")),
                                  keys(probe, ("case", "size"))))
        trials = read(base / f"{host}-guards-{suffix}.csv")
        expected = [(r["operation"], r["inputs"]) for r in read(base / "required-timings.csv.gz")
                    if r["operation"].startswith(("logical and: int64 /", "Output reuse: logical and: int64 /",
                        "Output reuse: assign ", "Output reuse: divmod interleaved",
                        "coplanar: integer points", "mean: empty rows"))]
        issues.extend(differences(f"guard {suffix}", expected,
                     [(r["label"], f'{int(r["size"]):,} elements') for r in trials]))
        for r in trials:
            for backend in ("numpy", "native"):
                data = ast.literal_eval(r[backend + "_samples"])
                if len(data) != 7 or median(data) != float(r[backend + "_ns"]):
                    issues.append(f"{r['label']} invalid guard timing")
    return issues


def artifact_issues(run, base):
    errors = []
    if run.get("schema") != 1:
        errors.append("unknown manifest schema")
    errors.extend(differences("audit tools", RUN_TOOLS, run.get("tools", {})))
    for name in RUN_TOOLS:
        if run.get("tools", {}).get(name) != sha(Path(__file__).with_name(name)):
            errors.append(f"stale audit tool {name}")
    expected = set(RUN_REQUIRED)
    previous = ["required-audit-cases.txt", *(f"continued-pattern/{h}-full-final.csv" for h in HOSTS)]
    for name in previous:
        path = base.parent/name
        if not path.is_file() or run.get("history", {}).get(name) != sha(path):
            errors.append(f"missing or changed earlier requirement or baseline {name}")
    for host in HOSTS:
        if host in ("bill", "fred"):
            expected.update(f"{host}-native/{name}" for name in
                            ("pgo-audit-results.json.gz", "pgo-path-tests.json.gz", "plain.log.gz"))
            for mode in MODES:
                expected.update(f"{host}-{mode}/{name}" for name in
                                ("pgomgr-detail.txt.gz", "merge.log.gz", "audit-run.log.gz"))
        else:
            evidence = "merged.profdata.gz" if host == "theburrow" else "_core.gcov.json.gz"
            expected.update(f"{host}-{mode}/{evidence}" for mode in MODES)
        expected.update(f"{host}-native/{name}" for name in (
            "repeat.csv.gz", "repeat-power.json.gz", "pytest.log.gz", "differential.log.gz",
            "inventory.log.gz", "small.csv.gz", "unary.csv.gz", "temporary.csv.gz"))
        expected.add(f"{host}-common/common.log.gz")
        for mode in MODES:
            expected.update(f"{host}-{mode}/{file}" for file in PROFILE_REQUIRED)
        for phase in ("before", "after"):
            expected.update((f"{host}-{phase}.csv", f"{host}-guards-{phase}.csv"))
        for group in ("sweep", "extra", "irregular", "shape"):
            expected.update(f"{host}-native/{group}.{ext}" for ext in ("csv.gz", "build.json"))
    for name in sorted(expected - run.get("files", {}).keys()):
        errors.append(f"unregistered evidence {name}")
    for name, digest in run.get("files", {}).items():
        item = base / name
        if not item.is_file() or sha(item) != digest:
            errors.append(f"missing or altered run evidence {name}")
    return errors


def manifest_checks(path, write=False):
    base = path.resolve().parent
    run = document(path)
    current = source_hashes(ROOT)
    errors = artifact_issues(run, base)
    if errors:
        return errors, []
    errors.extend(source_issues(base))
    required = read(base / "required-timings.csv.gz")
    sweeps = read(base / "required-sweeps.csv.gz")
    checklist = read(ROOT / "AI Files/PUBLIC_API_COVERAGE.csv")
    site_rows = read(base / "required-sites.csv.gz")
    required_tests = gzip.decompress((base / "required-tests.txt.gz").read_bytes()).decode().splitlines()
    original = (base.parent / "required-audit-cases.txt").read_text().splitlines()
    if errors:
        return errors, []
    expected_profiles = [f"{h}-{m}" for h in HOSTS for m in MODES]
    errors.extend(differences("profiles", expected_profiles, run["profiles"]))
    bindings = sum(row["status"] != "reviewed" for row in checklist)
    open_items = [f"{bindings} checklist rows need more than binding evidence"] if bindings else []
    if any(r["family"] == "unclassified" for r in site_rows):
        errors.append("unclassified source files or sites")
    # Source tokens provide navigation into the generated code. A nearby
    # branch or loop observation cannot establish instruction selection.
    extra = Counter(row["kind"] for row in site_rows if row["kind"] not in ("guard", "loop", "file"))
    if extra:
        open_items.append(f"source candidates without individual work certification {dict(extra)}")
    for name in expected_profiles:
        if name not in run["profiles"]:
            continue
        host, mode = name.split("-")
        info = run["profiles"][name]
        folder = base / name
        try:
            rows = report_rows(folder, mode, info)
        except (ValueError, KeyError, AssertionError) as problem:
            errors.append(f"{name} invalid full report {problem}")
            continue
        for r in rows:
            r["paired"] = str(bool(r["numpy_ns"]))
        fields = ["operation", "inputs", "output_reuse", "paired"]
        issue = list(differences("full chart", keys(required, fields), keys(rows, fields)))
        audit = document(folder / "audit-results.json.gz")
        tests = document(folder / "path-tests.json.gz")
        points = document(folder / "path-sites.json.gz")
        release = document(folder / "samples.json.gz")
        issue.extend(timing_issues(rows, release["rows"], common=mode == "common"))
        issue.extend(guard_issues(document(folder / "guard-work.json"), required))
        build = release["build"]
        compiler = audit
        if host in ("fred", "bill") and mode == "native":
            compiler = document(folder / "pgo-audit-results.json.gz")
            profile_tests = document(folder / "pgo-path-tests.json.gz")
            if (compiler["source_hashes"] != current or compiler["common_kernels"] or
                    compiler["build"]["host"].lower() != info["node"].lower() or
                    compiler["build"]["sha256"] == audit["build"]["sha256"]):
                issue.append("stale or mixed PGO data")
            failed = [node for node, status in profile_tests["results"].items() if status == "failed"]
            if bool(compiler["pytest_exit"]) != bool(failed):
                issue.append("PGO status disagrees with archived test results")
            if failed:
                open_items.append(f"{name} separate PGO build failed {len(failed)} tests, profile quarantined")
                if write:
                    review = base/"review"
                    review.mkdir(exist_ok=True)
                    (review/f"{name}-pgo-failures.txt").write_text("\n".join(sorted(failed))+"\n")
        if (info["release"] != build["sha256"] or info["diagnostic"] != audit["build"]["sha256"]
                or info["compiler_binary"] != compiler["build"]["sha256"]
                or info["compiler_status"] != compiler["pytest_exit"]):
            issue.append("wrong diagnostic, compiler or timing identity")
        if host in ("fred", "bill") and b"0.0% of the counts were dropped due to overflow" not in (
                gzip.decompress((folder / "merge.log.gz").read_bytes())):
            issue.append("missing zero-overflow PGO receipt")
        if not release["rows"] or not build["sha256"] or build["sha256"] == audit["build"]["sha256"]:
            issue.append("absent or diagnostic timings")
        for record in (build, audit["build"]):
            if record["host"].lower() != info["node"].lower() or record["common"] != (mode == "common"):
                issue.append("run host or build mismatch")
        if build["sources"] != {key: value for key, value in current.items() if key.startswith("nvarray/")}:
            issue.append("release source mismatch")
        issue.extend(build_issues(audit, current, host, mode))
        if any(status not in ("passed", "skipped") for status in tests["results"].values()):
            issue.append("primary test failures")
        observations = Counter(tests["results"].values())
        if mode == "native":
            differential = gzip.decompress((folder/"differential.log.gz").read_bytes())
            if b"512 seeded differential cases matched NumPy (seed 20261221)" not in differential:
                issue.append("seeded differential suite incomplete")
            release_log = gzip.decompress((folder/"pytest.log.gz").read_bytes())
            expected = f"{observations['passed']} passed, {observations['skipped']} skipped"
            if expected.encode() not in release_log:
                issue.append("release and diagnostic test counts differ")
        elif b"3287 passed" not in gzip.decompress((folder/"common.log.gz").read_bytes()):
            issue.append("common release verification incomplete")
        issue.extend(range_issues(checklist, rows, document(folder / "range-work.json")))
        fallback = host in ("theburrow", "fred", "bill") and mode == "common"
        if fallback and audit.get("driver") != sha(Path(__file__).with_name("path_common.py")):
            issue.append("unexpected fallback driver")
        issue.extend(fault_issues(document(folder / "faults.json"), audit["observations"], fallback))
        divisions = document(folder / "division-work.json")
        issue.extend(differences("division work",
            [(n, d) for n in (1, 7, *range(8, 24), 33, 65, 1025) for d in (False, True)],
            [(r["size"], r["direct"]) for r in divisions]))
        if len(divisions) != 42 or any(not x["values_match"] or
                x["direct"] and (x["prefix"] + x["tail"] != x["size"] or
                mode == "native" and x["prefix"] != x["size"] // 8 * 8) for x in divisions):
            issue.append("division prefix/tail accounting")
        problems, witnesses = public_issues(checklist, tests, required_tests)
        issue.extend(problems)
        forms = document(folder/"forms.json.gz")
        problems, bindings = form_issues(forms, audit["build"]["sha256"])
        issue.extend(problems)
        issue.extend(f"missing prior test {node}" for node in set(original) - tests["results"].keys())
        functions = read(folder / "native-functions.csv.gz")
        if not functions or not any(int(x["calls"]) for x in functions):
            issue.append("empty native inventory")
        measured = {}
        for group in ("sweep", "extra", "irregular", "shape"):
            actual = read(base / f"{host}-native/{group}.csv.gz")
            measured.update({(group, *key): r for key, r in zip(keys(actual, SWEEP_FIELDS), actual)})
        if mode == "native":
            issue.extend(trial_issues(base, host))
            issue.extend(repeat_issues(folder, measured, build, release["rows"]))
            for group in ("sweep", "extra", "irregular", "shape"):
                actual = read(folder / f"{group}.csv.gz")
                issue.extend(sweep_issues(group, [x for x in sweeps if x["sweep"] == group], actual))
                if document(folder / f"{group}.build.json") != build:
                    issue.append(f"{group} wrong release binary or environment")
        replay = document(folder / "replay.json.gz")
        issue.extend(replay_issues(sweeps, replay, audit["build"]["sha256"], measured, len(points)))
        chart = document(folder / "chart.json.gz")
        issue.extend(chart_issues(release["rows"], chart, audit["build"]["sha256"],
                                 sha(folder / "samples.json.gz"), len(points)))
        boundaries = document(folder / "boundaries.json.gz")
        issue.extend(boundary_issues(boundaries, audit["build"]["sha256"], len(points)))
        errors.extend(f"{name} {error}" for error in issue)
        details = list(coverage_rows(site_rows, points, tests,
                       replay["records"] + chart["records"] + boundaries["records"] +
                       [dict(status=r["status"], markers=s["markers"]) for r in forms["records"]
                        for s in r["subjects"]]))
        totals = Counter((r["family"], r["kind"], r["status"]) for r in details)
        unresolved = sum(v for (_, _, status), v in totals.items()
                         if status not in ("body entered", "both outcomes", "compiled",
                                           "inactive predicate", "excluded by build"))
        if unresolved:
            open_items.append(f"{name} {unresolved} source candidates need guard or loop evidence")
        zero = sum(not int(x["calls"]) for x in functions)
        if zero:
            open_items.append(f"{name} {zero} emitted functions with zero compiler hits")
        if write:
            save_rows(folder / "site-review.csv.gz", details)
            save_rows(folder / "bindings.csv.gz", (dict(api=r["api"], argument=r["argument"],
                      **{style: " | ".join(bindings.get((r["api"], r["argument"], style), ()))
                         for style in ("default", "positional", "keyword")},
                      tests=" | ".join(witnesses[r["api"], r["argument"]])) for r in checklist))
            save_rows(folder / "skips.csv.gz", (dict(test=k, outcome=v)
                      for k, v in tests["results"].items() if v != "passed"))
            result = dict(tests=Counter(tests["results"].values()), functions=len(functions),
                          called=sum(int(x["calls"]) > 0 for x in functions),
                          charts=len(chart["records"]), sweeps=len(replay["records"]),
                          boundaries=len(boundaries["records"]),
                          forms=len(forms["records"]),
                          unmarked=[r["node"] for r in chart["records"] if not r["markers"]],
                          source={" ".join(key): count for key, count in sorted(totals.items())})
            (folder / "summary.json").write_text(json.dumps(result, indent=2) + "\n")
        print(name, Counter(tests["results"].values()), len(rows), "chart rows,", len(issue), "errors")
    return errors, open_items


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--range-check", type=Path)
    parser.add_argument("--report", type=Path)
    parser.add_argument("--manifest", type=Path)
    parser.add_argument("--write", action="store_true", help="save per-build details")
    parser.add_argument("--allow-open", action="store_true")
    args = parser.parse_args()
    if args.manifest:
        errors, outstanding = manifest_checks(args.manifest, args.write)
    elif args.range_check and args.report:
        errors = range_issues(read(ROOT / "AI Files/PUBLIC_API_COVERAGE.csv"),
                              read(args.report), document(args.range_check))
        outstanding = []
    else:
        parser.error("supply --manifest or --range-check and --report")
    for error in errors:
        print("ERROR", error)
    for item in outstanding:
        print("OPEN", item)
    return int(bool(errors or (outstanding and not args.allow_open)))


if __name__ == "__main__":
    sys.exit(main())
