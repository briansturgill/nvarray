"""Validate a frozen public, source, diagnostic and release evidence set.

Use --manifest to check the saved run. The default is strict. --allow-open
permits recorded gaps and quarantined supplemental builds, never missing
observations, stale files, or a failed primary suite.
Use --range-check with --report to inspect an individual range experiment.
"""

import argparse
from collections import Counter, defaultdict
from functools import cache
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
import subprocess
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
def subject_prefixes(root):
    """Find the actual call recorder and its importers, excluding helper-only imports."""
    prefixes = []
    for path in sorted((root / "tests").glob("test_*.py")):
        source = path.read_text()
        if "observe" not in source:
            continue
        if path.name == "test_public_paths.py" or any(
            isinstance(node, ast.ImportFrom) and node.module == "tests.test_public_paths"
            and any(alias.name == "observe" for alias in node.names)
            for node in ast.walk(ast.parse(source))
        ):
            prefixes.append(path.relative_to(root).as_posix() + "::")
    return tuple(prefixes)


SUBJECT_PREFIXES = subject_prefixes(ROOT)
DESCRIPTOR_FAMILIES = {
    "tests/test_array_descriptor_inputs.py::" + name
    for name in ("test_index_descriptor_inputs", "test_matmul_descriptor_inputs",
                 "test_method_inputs", "test_modular_exponentiation_rejected",
                 "test_unary_descriptor_inputs")
}


def subject_api(node):
    family, _, labels = node.partition("[")
    if not labels.endswith("]") or not node.startswith(SUBJECT_PREFIXES):
        return None
    parts = labels[:-1].split("-")
    if family in DESCRIPTOR_FAMILIES:
        # These five tests parameterize the method name on nvarray itself.
        return "nvarray.nvarray." + parts[-1] if parts[-1].isidentifier() else None
    names = [part for part in parts if part.startswith("nvarray.")]
    return names[0] if len(names) == 1 else None


SWEEP_FIELDS = ("operation", "rows", "width", "layout", "mode")
RUN_TOOLS = ("path_coverage.py", "path_lines.py", "path_inventory.py", "path_trace.py", "path_generated.py", "path_chart.py",
             "path_loop_calls.py", "path_loop_probe.py", "path_loop_review.py", "path_strided_extrema.py", "path_packed.py",
             "path_scipy_filter.py", "path_scipy_outputs.py", "path_scipy_calls.py", "path_skips.py",
             "path_workloads.py", "test_path_workloads.py",
             "path_common.py", "path_msvc_common.py", "path_msvc_inline.py", "path_scipy.py",
             "path_report.py", "path_gap_review.py", "path_expressions.py", "path_site_proofs.py", "path_measure.py", "path_boundaries.py", "path_dispatch.py", "path_fallbacks.py", "path_workers.py", "path_manifest.py", "path_forms.py",
             "path_storage.py", "path_allocation.py", "path_bincount.py", "path_indexing.py",
             "path_build_routes.py", "path_batch_checks.py", "path_asinh.py", "path_public_edges.py",
             "path_probe_checks.py", "path_quotient.py", "path_quotient_check.py",
             "path_native_evidence.py", "path_unary_rows.py", "path_unary_check.py", "path_conversion.py",
             "path_rounding.py", "path_rounding_check.py", "path_compiler_calls.py",
             "path_workload_edges.py", "path_workload_check.py",
             "path_assembly.py", "path_reduction.py", "path_cython_slots.py", "path_cast.py", "path_payload.py", "path_replay.py", "path_effects.py", "path_effect_cases.py", "test_path_effects.py",
             "vectorization_audit.py", "msvc_pgo_audit.py",
             "msvc_pgo_inventory.py", "native_function_review.py", "test_path_coverage.py")
HISTORY = ("required-audit-cases.txt", *(f"continued-pattern/{h}-full-final.csv" for h in HOSTS),
           "full-pattern/scipy/pytest_numpy_audit.py",
           "continued-pattern/scipy/pytest_numpy_out_audit.py",
           "continued-pattern/scipy/pytest_numpy_timing.py")
WORKLOADS = ("timings.csv", "timing-operations.csv", "timed-results-operations.csv",
             "direct-ranges.csv", "pure-results-operations.csv", "internal-results-operations.csv",
             "weave-run.log", "summarize_timing.py", *(f"filter-{i}.json.gz" for i in range(1, 4)),
             *(f"calls-{i}.json.gz" for i in range(1, 4)),
             *(f"{folder}/{file}.gz" for folder in ("first", "second")
               for file in ("timings.csv", "timing-operations.csv", "timed-results-operations.csv", "timed-run.log")),
             *(f"{name}-run.log" for name in ("direct", "pure", "timed", "out", "internal")))
CONTROLS = ("wheel-pytest.log.gz", "asan-O3-pytest.log.gz", "ubsan-scoped-pytest.log.gz")
RUN_REQUIRED = ("required-ranges.csv.gz", "required-public.csv.gz", "required-sites.csv.gz",
                "required-tests.txt.gz", "required-timings.csv.gz", "required-sweeps.csv.gz")
PROFILE_REQUIRED = ("audit-results.json.gz", "samples.json.gz", "path-tests.json.gz",
                    "path-sites.json.gz", "division-work.json", "guard-work.json",
                    "range-work.json", "faults.json", "native-functions.csv.gz", "replay.json.gz",
                    "chart.json.gz", "boundaries.json.gz", "forms.json.gz", "effects.json.gz")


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


def public_issues(checklist, tests, required, *, host=None):
    passed = {node for node, status in tests["results"].items() if status == "passed"}
    errors = []
    for node in required:
        # Only the Linux ARM64 fixtures use these fenv bit masks. Require the
        # same collected IDs on every build, including the explicit skips.
        arm_flags = node.startswith(
            "tests/test_layout_transfer.py::test_paired_fextrema_replay_preserves_exception_flags["
        )
        # The contour suite uses libc fenv functions on Linux and macOS.
        # Windows uses the CRT in a separate release and diagnostic probe.
        libc_flags = node.startswith(
            "tests/test_contour_paths.py::test_same_column_and_extrema_preserve_nan_flags_and_bits["
        )
        unavailable = ((arm_flags and host in HOSTS and host != "fluffy") or
                       (libc_flags and host in ("bill", "fred")))
        expected = "skipped" if unavailable else "passed"
        status = tests["results"].get(node, "missing")
        if status != expected:
            errors.append(f"required test {node} {status}, expected {expected}")
    required = set(required)
    witnesses = defaultdict(list)
    observed = set()
    for node, calls in tests["subjects"].items():
        if calls:
            observed.add(node)
        if node not in passed:
            errors.append(f"unusable subject {node}")
            continue
        expected_api = subject_api(node)
        if not expected_api or node not in required:
            errors.append(f"unregistered or misbound subject {node}")
            continue
        seen = set()
        for call in calls:
            api = call["api"]
            if api != expected_api:
                errors.append(f"misbound subject {node} {api}")
                break
            if "result" not in call or "markers" not in call or "work" not in call:
                errors.append(f"incomplete subject {node}")
                continue
            for field in ["<entry>", *call["arguments"]]:
                if field not in seen:
                    witnesses[api, field].append(node)
                    seen.add(field)
    for node in required:
        if node.startswith(SUBJECT_PREFIXES) and node not in observed:
            errors.append(f"missing subject {node}")
    for row in checklist:
        key = row["api"], row["argument"]
        if not witnesses[key]:
            errors.append(f"unobserved public binding {key}")
    return errors, witnesses


def reviewed_link_issues(checklist, tests, samples=()):
    """Check that reviewed behavior and timing references have passing case IDs."""
    passed = {node for node, status in tests["results"].items() if status == "passed"}
    # A test-family link is useful when its parameter matrix is required
    # separately. A concrete parameter ID must exist without modification.
    families = {node.partition("[")[0] for node in passed}
    measured_fullnames = {r["fullname"] for r in samples}
    measured = {
        (r["fullname"].partition("[")[0], r["params"].get("backend"),
         str(r["params"].get("size")), r["params"].get("name", r["params"].get("case")))
        for r in samples
    }
    errors = []
    for row in checklist:
        if row["status"] != "reviewed":
            continue
        for field in ("functional_tests", "default_tests", "nondefault_tests",
                      "edge_tests", "invalid_tests", "interaction_tests", "benchmark"):
            for link in row[field].split("; "):
                if link.startswith("not applicable") and len(link) > len("not applicable"):
                    continue
                if (field == "benchmark" and row["api"] in RANGE_API and link in
                        ("benchmarks/ranges.py::cases",
                         "benchmarks/full_benchmark.py::benchmark_supplemental")):
                    # range_issues requires every timed supplemental fixture.
                    continue
                if field == "benchmark":
                    prefix = "benchmarks/full_benchmark.py::benchmark_supplemental["
                    if link.startswith(prefix) and link.endswith("]"):
                        name = link[len(prefix):-1]
                        sizes = ("3",) if name == "random.seed" else ("3", "1024")
                        expected = {("tests/test_full_benchmark.py::test_full_operation_benchmark", backend, size, name)
                                    for backend in ("numpy", "nvarray") for size in sizes}
                        if not expected <= measured:
                            errors.append(f'{row["api"]} {row["argument"]}: missing timed fixture {name}')
                        continue
                    if samples and link.startswith(("tests/test_output_api.py::test_public_output_benchmark[",
                                                    "tests/test_public_arguments.py::test_public_argument_benchmark[")):
                        family, _, parameters = link.partition("[")
                        backend, size, name = parameters[:-1].split("-", 2)
                        if (family, backend, size, name) not in measured:
                            errors.append(f'{row["api"]} {row["argument"]}: missing timed case {link}')
                    elif samples and link.startswith("tests/") and "[" in link and link not in measured_fullnames:
                        errors.append(f'{row["api"]} {row["argument"]}: missing timed case {link}')
                if link not in (passed if "[" in link else families):
                    errors.append(f'{row["api"]} {row["argument"]} {field}: no passing test {link}')
    return errors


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


@cache
def required_probes():
    """Regenerate every challenge ID from live fixtures on the reviewing host."""
    import path_effects as effects

    return tuple(keys(effects.probes(), ("api", "argument", "kind", "tag")))


def effect_issues(data, build):
    """Require a discriminating assertion or rejection for every optional argument."""
    import path_effects as effects

    errors = []
    if data["scripts"] != effects.fingerprints() or data["build"] != build:
        errors.append("wrong effect script or build")
    fields = ("api", "argument", "kind", "tag")
    probes = Counter(keys(data["records"], fields))
    errors.extend(differences("option probe", required_probes(), probes.elements()))
    required = effects.requirements()
    observed = effects.evidence(data["records"])
    errors.extend(differences("optional argument effect", required, observed.keys()))
    return errors, observed


def cast_issues(data, build):
    """Check exact cases and independently recompute the expected output bytes."""
    import path_cast

    errors = []
    if data["script"] != sha(Path(path_cast.__file__)) or data["build"] != build:
        errors.append("wrong cast script or build")
    fields = ("size", "step", "case", "special")
    required = list(path_cast.fixtures())
    errors.extend(differences("cast", required, [tuple(r[k] for k in fields) for r in data["records"]]))
    expected = {case: path_cast.execute(*case)["digest"] for case in required}
    for record in data["records"]:
        case = tuple(record[f] for f in fields)
        if record["warnings"] or record["digest"] != expected.get(case):
            errors.append(f"cast result or warning {case}")
    return errors


@cache
def payload_oracles():
    """Use the input bits as the oracle even where the host NumPy disagrees."""
    import path_payload
    import numpy as np

    digests = {}
    for n in path_payload.SIZES:
        for layout in path_payload.LAYOUTS:
            a, b = path_payload.matrices(n, layout)
            for reverse, source in enumerate((a, b)):
                bits = np.broadcast_to(np.asarray(source).view(np.uint64), a.shape)
                digest = hashlib.sha256(bits.tobytes()).hexdigest()
                for name in ("add", "multiply"):
                    for mode in ("allocation", "reuse", "stepped-out"):
                        digests[n, layout, name, bool(reverse), mode] = (bits.size, digest)
    return digests


def payload_issues(data, build):
    import path_payload

    errors = []
    if data["script"] != sha(Path(path_payload.__file__)) or data["build"] != build:
        errors.append("wrong payload script or build")
    fields = ("size", "layout", "operation", "reverse", "mode")
    cases = [tuple(r[k] for k in fields) for r in data["records"]]
    expected = payload_oracles()
    errors.extend(differences("quiet NaN priority", expected.keys(), cases))
    for case, row in zip(cases, data["records"], strict=True):
        if case not in expected:
            continue
        n, digest = expected[case]
        if (row["elements"] != n or row["digest"] != digest or row["native"] != [n, 0]):
            errors.append(f"wrong quiet NaN payload {case}")
        if (sum(row["numpy"]) != n or min(row["numpy"]) < 0 or row["changed"] != row["numpy"][1]
                or bool(row["changed"]) != (row["first"] is not None)
                or (row["first"] is not None and not 0 <= row["first"] < n)
                or (row["numpy_digest"] == digest) != (row["changed"] == 0)):
            errors.append(f"inconsistent NumPy payload comparison {case}")
    return errors


def sweep_issues(label, required, observed):
    errors = list(differences(label, keys(required, SWEEP_FIELDS), keys(observed, SWEEP_FIELDS)))
    for row in observed:
        if not math.isclose(float(row["ratio"]) * float(row["native_ns"]), float(row["numpy_ns"]),
                            rel_tol=1e-10):
            errors.append(f"{label} invalid ratio {keys([row], SWEEP_FIELDS)[0]}")
        if str(row["output_reuse"]) != str(row["mode"].endswith("reuse")):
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
            if name == "benchmarks.bulk_paths":
                if not params.get("inputs"):
                    return ["missing bulk chart inputs"]
                name += f'[{params["name"]}-{params["size"]}-{params["inputs"]}]'
            elif "param" not in timing:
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
        boundary = re.fullmatch(
            r"tests/test_public_arguments\.py::test_public_argument_benchmark"
            r"\[nvarray-(\d+)-(array_dtype|ravel_multi_index_order)\]", node
        )
        if boundary:
            size, name = int(boundary[1]), boundary[2]
            # These two fixtures deliberately enter through Python values.
            # List construction converts each of its 3*size values; the
            # coordinate call converts exactly two scalar operands once.
            limit = 3 * size if name == "array_dtype" else 2
            shape = [size, 3] if name == "array_dtype" else [size]
            if (not isinstance(row["result"], dict) or row["result"].get("shape") != shape
                    or row["work"][32]):
                errors.append(f"wrong Python-boundary work or shape in {node}")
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
        elif any(row["work"][32:]):
            errors.append(f"unexpected Python element work in boundary {node}")
    return errors


PREDICATE_SOURCES = {
    "nvarray/_parallel_elementwise.pxi": "282b01e52a6acfeeb05af817e7ff1c6fac6d11c5239d176828bc9e9ccca373bd",
    "nvarray/_predicates.pxi": "152438c12fe3336166cccd4d1fdd00269f6d67e5556555ee7402b221a6a02bcb",
    "nvarray/_platform.pxi": "f45beccb13b05e456f1c130165f4c85b5f6ff86231edfde8e81cbd031e13f5c3",
    "nvarray/_kernels/platform.h": "93f10345f6c2f2b229dc5592b292eddde8348f8ef3c5d0377277a599cb43a9b3",
}


def predicate_route(visits, positions, flags, operation, size, reverse, count):
    """Reconcile chunk completions, worker dispatch and the x64 reversed prefix."""
    tail, dispatch, prefix = positions
    chunks = 4 if flags.get("NVARRAY_MSVC_ARM64") else 5
    # One final failed loop test per chunk, including chunks with no tail.
    completed = visits.get(str(tail), 0) - visits.get(str(tail + 1), 0)
    attempts = visits.get(str(dispatch), 0)
    jobs = visits.get(str(dispatch + 1), 0)
    avx = visits.get(str(prefix + 1), 0)
    if (completed != jobs * chunks or jobs > attempts or attempts + avx != count or
            avx not in (0, count) or avx > visits.get(str(prefix), 0) or
            (jobs and (not flags["NVARRAY_PARALLEL_ELEMENTWISE"] or size < 32768)) or
            (avx and (not reverse or operation not in ("isnan", "isfinite")
                      or size < 128 or not flags.get("NVARRAY_X64_SSE2")
                      or not flags.get("NVARRAY_X64_VARIABLE_SHIFT")))):
        raise ValueError("predicate worker count or route mismatch")
    if jobs:
        return "worker"
    if avx:
        return "avx2 prefix"
    return "serial"


def valid_dispatch(row, marker_count, *, scalar_sets=0, scalar_gets=0):
    visits = row.get("markers", {})
    work = row.get("work", [])
    return (row.get("status") == "passed" and isinstance(work, list) and len(work) == 34
            and all(type(n) is int and n >= 0 for n in work)
            and not work[28] and work[32] <= scalar_gets and work[33] <= scalar_sets
            and isinstance(visits, dict) and bool(visits)
            and all(i.isdecimal() and int(i) < marker_count and type(n) is int and n > 0
                    for i, n in visits.items()))


def small_matrix_markers(points):
    """Locate both outcomes of the output safety check and its two flag guards."""
    statements = ("if _strided_output_safe(a, output, size) and _strided_output_safe(",
                  "if float_errors:", "if float_errors:")
    pattern = [(s, evaluated) for s in statements for evaluated in (True, False)]
    matches = []
    for i, point in enumerate(points):
        if point["source"] != "nvarray/_binary_dispatch.pxi" or point["statement"] != statements[0]:
            continue
        group = points[i:i + len(pattern)]
        if (all(p["source"] == point["source"] for p in group)
                and [(p["statement"], p.get("evaluated", False)) for p in group] == pattern):
            matches.append(tuple(str(i + n) for n in range(len(group))))
    return matches[0] if len(matches) == 1 else ()


TRANSFER_SOURCES = {
    "nvarray/_binary_dispatch.pxi": "c4635c8a4081ed6095230288dc3ec205b767492215714e4269016c5827e1ffb9",
    "nvarray/_binary_math.pxi": "aed132c0761122c28e5e9ba4a50b7ba0ce1e939038fc62ce787fde0c6637873d",
    "nvarray/_assembly.pxi": "0925a2a1c9e09639d280737871f985c437ba3feca6d68090ebb37c4925e3d4a1",
    "nvarray/_kernels/assembly.cpp": "0d378b778c7b6ba55af5498e02d5808b31d17742cb7508cd3dd223061453bd5d",
    "nvarray/_division.pxi": "2ca327ce4f59f9ea859d739453be53c98fb7e23c85a0203bf220eafc387d9c30",
}


def transfer_counts(case, selected):
    """Return required visits per isolated call on this build, including bypasses."""
    assembly = "nvarray/_kernels/assembly.cpp"
    division = "nvarray/_division.pxi"
    if case[0] == "divide_holes":
        # Disjoint element addresses inside overlapping bounds can write
        # directly. Partial overlap and a singleton stride mismatch stage.
        direct = case[1] in ("holes", "right")
        return {(division, 791): 17 if direct else 0,
                (division, 771): int(not direct), (division, 809): int(case[1] == "partial")}
    if case[0] == "integer_ratio":
        _, size, mode, reverse = case
        periodic = selected[division, 865] and size >= 512 and mode in ("repeated", "zero")
        # The verified five-element input period fills the first 65 entries.
        span = 65 if periodic else size
        zero = mode == "zero"
        return {(division, 868): int(periodic), (division, 910): int(periodic),
                (division, 892): (1 if zero else span) if reverse else 0,
                (division, 894): span if reverse and zero else 0,
                (division, 900): span if reverse and not zero else 0,
                (division, 903): span if not reverse and not zero else 0,
                (division, 906): span if not reverse and zero else 0}
    _, name, kind, rows, width, axis = case
    if name == "where":
        tiles = (rows + 127) // 128 if rows >= 32 else 0
        return {("nvarray/_binary_math.pxi", 743): int(rows >= 32),
                (assembly, 487): tiles, (assembly, 493): tiles * 3 * width}
    layout = "nvarray/_assembly.pxi"
    if name in ("ordered", "ordered-reverse"):
        # Both inputs agree on the order. A reversed second input must
        # bypass both full-plane copies and physical interleaving.
        dense = name == "ordered"
        return {(layout, 1616): 4, (layout, 1640): 2,
                (layout, 1651): 2 if dense and axis == 0 else 0,
                (layout, 1662): int(dense and axis != 0),
                (layout, 1664): 0 if dense else 2,
                (layout, 1325): 0, (assembly, 462): 0}
    # Each axis-zero input has its own plane. Other axes share the row.
    columns = width if name == "matrix" else 3 * width
    pitch = columns * (1 if axis == 0 else 2)
    planes = 2 if axis == 0 else 1
    words = kind != "bool"
    simd = selected[assembly, 421]
    arm_copy = selected[assembly, 454] and axis == 0 and words and pitch >= 8
    planned = rows >= 32 and pitch <= 32 and not arm_copy
    byte_tile = planned and simd and not words and pitch >= 12
    word_pair = planned and simd and words and pitch >= 6 and pitch % 2 == 0
    # Pitch 27 only has a matching implementation in the byte tile.
    accepted = planned and (pitch in (3, 6, 9, 15, 18, 30) or byte_tile)
    # An unsupported plane on axis zero returns after the first plan.
    plans = 0 if not planned else 1 if axis == 0 and not accepted else 2
    bands = ((pitch + 15) // 16) * planes if byte_tile else 0
    triples = planes if planned and words and pitch == 3 else 0
    paired = selected[assembly, 15]
    return {(assembly, 16): triples * (rows // 2) if paired else 0,
            (assembly, 39): triples * (rows % 2 if paired else rows),
            (layout, 1325): int(accepted), (layout, 1616): 0,
            (assembly, 462): plans * columns,
            (assembly, 337): bands * ((rows + 15) // 16),
            (assembly, 366): planes * ((rows + 1) // 2) if word_pair else 0}


def transfer_witness(case, markers, indices, selected):
    """Missing markers also fail when the expected visit count is zero."""
    try:
        expected = transfer_counts(case, selected)
    except KeyError:
        return False
    return all(site in indices and markers.get(indices[site], 0) == count
               for site, count in expected.items())


def fallback_issues(data, binary, points):
    """Bind each fallback to a single passing test on this binary."""
    from path_fallbacks import case_id, cases

    required = {case_id(c): c for c in cases()}
    rows = data.get("records")
    if (data.get("binary") != binary or data.get("script") != sha(Path(__file__).with_name("path_fallbacks.py"))
            or not isinstance(rows, list) or any(not isinstance(r, dict) or not isinstance(r.get("case"), str)
                                                 for r in rows)):
        return ["missing or stale fallback evidence"], []
    errors = list(differences("fallback", required, [row["case"] for row in rows]))
    matrix = small_matrix_markers(points) if any(c[0] == "small_matrix" for c in required.values()) else ()
    transfer = {"column_transfer", "integer_ratio", "divide_holes"}
    if any(case[0] in transfer for case in required.values()):
        if any(hashlib.sha256((ROOT / source).read_text().encode()).hexdigest() != digest
               for source, digest in TRANSFER_SOURCES.items()):
            return ["transfer sources changed, review counts and dispatch"], []
        indices = {(p["source"], p["line"]): str(i) for i, p in enumerate(points)
                   if not p.get("evaluated") and not p.get("column") and "directive" not in p}
        selected = {(p["source"], p["line"]): p["selected"] for p in points if "selected" in p}
    subjects = []
    for row in rows:
        key = row["case"]
        if key not in required:
            continue
        case = required[key]
        # A Python scalar can be normalized into a single-element input.
        # The same budget applies at lengths 1 or 2, 17 and 4097.
        setup = ((case[:3] == ("binary", "divide", "int") and case[3] in ("right", "scalar", "scalar-step"))
                 or (case[:2] == ("column_transfer", "where") and case[2] in ("int", "bool"))
                 or (case[:3] == ("scalar_edges", "divide", "int") and case[3] in ("step", "in-place"))
                 or case == ("edge_arrays", "divide", "zero")
                 or (case[0] == "logical_edges" and (case[3] == "wide"
                     or case[1:4] == ("logical_and", "float", "odd")))
                 or (case[0] == "coordinate" and case[2] in ("strided", "mode", "mixed-mode", "late-mode",
                                                               "bool", "zero", "zero-empty")))
        node = row.get("node")
        if (not isinstance(node, str) or not node.endswith(f"path_fallbacks.py::test_fallback[{key}]")
                or not valid_dispatch(row, len(points), scalar_sets=int(setup))):
            errors.append(f"invalid fallback witness or Python element work {key}")
            continue
        if case[0] in transfer and not transfer_witness(case, row["markers"], indices, selected):
            errors.append(f"wrong isolated transfer work {key}")
            continue
        if case[0] == "small_matrix":
            _, name, nr, nc, kinds, subclass, _ = case
            # Ordinary arrays can take an earlier exact-type shortcut.
            # A plain subclass isolates the dimensional limits in _binary.
            if subclass:
                flags = int(name != "less" and kinds != "ii")
                expected = (1, 1, 1, flags, 1, flags) if nr <= 16 and nc <= 4 else (0,) * 6
                if tuple(row["markers"].get(m, 0) for m in matrix) != expected:
                    errors.append(f"wrong small matrix guard outcomes {key}")
                    continue
        subjects.append(dict(node=f"fallbacks.json.gz#{node}", status="passed", markers=row["markers"]))
    return errors, subjects


def export_decisions(case):
    """Requested flags determine the required branches, including early returns."""
    _, _, layout, request, readonly = case
    denied = readonly and request in ("writable", "full")
    constrained = request in ("simple", "writable", "nd", "c", "f", "any")
    reject_layout = constrained and not (
        layout == "empty" or (layout == "c" and request != "f")
        or (layout == "f" and request in ("f", "any")))
    good = not denied and not reject_layout
    shaped = request not in ("simple", "writable")
    formatted = request in ("full", "read", "c", "f", "any")
    strided = shaped and request != "nd"
    # Each pair is (guard evaluations, entries). Skipped checks must stay idle.
    return ((1, denied), (not denied, not denied and constrained),
            (not denied and constrained, not denied and reject_layout),
            (good, good and shaped), (good, good and formatted),
            (good, good and shaped), (good, good and strided))


def storage_issues(data, binary, points):
    """Check the complete isolated suite before counting any storage witnesses."""
    from path_storage import cases, case_id

    required = list(cases())
    by_id = {case_id(case): case for case in required}
    rows = data.get("records")
    if (data.get("binary") != binary or data.get("script") != sha(Path(__file__).with_name("path_storage.py"))
            or not isinstance(rows, list) or any(not isinstance(row, dict) or not isinstance(row.get("case"), str)
                                                 for row in rows)):
        return ["missing or stale storage evidence"], []
    errors = list(differences("storage", map(case_id, required), (row["case"] for row in rows)))
    source = "nvarray/_array.pxi"
    if hashlib.sha256((ROOT / source).read_text().encode()).hexdigest() != "be2167d1f3b9b9e7450d6a0499a7e0d0d8698ae29fe0e6a4f0c773d9eb3c8d32":
        return ["buffer export source changed, review the decisions"], []
    lines = (552, 566, 580, 612, 613, 622, 626)
    indices = [(p["line"], bool(p.get("evaluated")), str(i)) for i, p in enumerate(points)
               if p["source"] == source and p["line"] in lines]
    if [(n, evaluated) for n, evaluated, _ in indices] != [(n, state) for n in lines for state in (True, False)]:
        return ["missing or ambiguous buffer decisions"], []
    subjects = []
    for row in rows:
        key = row["case"]
        case = by_id.get(key)
        if case is None:
            continue
        node = row.get("node")
        get, put = int(case == ("axes", "last", "get")), int(case == ("axes", "last", "set"))
        if (not isinstance(node, str) or not node.endswith(f"path_storage.py::test_storage[{key}]")
                or not valid_dispatch(row, len(points), scalar_gets=get, scalar_sets=put)
                or row["work"][32:] != [get, put]):
            errors.append(f"invalid storage witness or Python element work {key}")
            continue
        if case[0] == "export":
            expected = [count for pair in export_decisions(case) for count in pair]
            if [row["markers"].get(i, 0) for _, _, i in indices] != expected:
                errors.append(f"incorrect buffer decisions {key}")
                continue
        subjects.append(dict(node=f"storage.json.gz#{node}", status="passed", markers=row["markers"]))
    return errors, [] if errors else subjects


def assembly_decisions():
    """Expected (body entries, rejections) on the two sides of each critical guard."""
    yes, no = (1, 0), (0, 1)
    required = {
        "stack-both-options": {1678: yes},
        "stack-cast-denied": {1709: yes},
        "stack-invalid-out": {1255: yes},
        "stack-list-item": {1264: (1, 1), 1747: (1, 1), 1799: (1, 1)},
        "stack-mixed-scalar": {1829: yes},
        "stack-axis-index": {1758: yes, 1767: yes},
        "stack-out-subclass": {1255: yes, 1700: yes, 1730: no},
        "stack-no-dtype": {1700: no},
        "stack-subclass": {1725: no, 1730: yes},
        "stack-unequal": {1725: no, 1831: yes},
        "stack-mixed-width": {1347: no},
        "stack-subclass-axis": {1839: yes},
        "stack-vector-list": {1062: (2, 0)},
        "stack-vector-mixed": {1065: (2, 0)},
        "stack-vector-cast": {1069: yes},
        "stack-second-cast": {1129: yes},
        "stack-third-cast": {1133: yes},
        "stack-third-irregular": {1140: yes},
        "concatenate-both-options": {725: yes},
        "concatenate-cast-denied": {747: yes},
        "concatenate-invalid-out": {572: yes},
        "concatenate-list-item": {878: (1, 1)},
        "concatenate-mixed-scalar": {918: yes},
        "concatenate-axis-index": {768: no, 927: yes},
        "concatenate-out-subclass": {572: yes, 740: yes},
        "concatenate-mixed-list": {606: (1, 1)},
        "concatenate-third-list": {582: (1, 2), 885: no},
        "concatenate-repeated-denied": {596: yes},
        "concatenate-wrong-columns": {609: (1, 1)},
        "concatenate-repeated-out": {625: yes},
        "concatenate-three-out": {324: no, 635: no},
        "concatenate-empty-cast": {671: no},
        "concatenate-overflow-repeat": {598: yes},
        "concatenate-overflow-distinct": {613: (1, 1)},
        "concatenate-overflow-general": {940: (1, 1)},
        "concatenate-cast-reuse": {521: (1, 2)},
        "hstack-vector-list": {1865: (1, 2)},
        "hstack-list-item": {1895: (1, 1)},
        "hstack-mixed-scalar": {1931: yes},
        "hstack-wrong-depth": {1906: (1, 1)},
        "hstack-overflow-axis": {1941: (1, 1)},
        "hstack-broadcast": {175: (0, 2)},
        "column_stack-scalar": {1002: (2, 0)},
        "cross-large": {1976: yes},
        "cross-empty": {1996: no, 2006: no},
    }
    for size in (0, 2):
        for axis in (-4, -3, -1, 0, 1, 2, 3):
            valid = -3 <= axis <= 2
            checks = {1758: yes if axis < 0 else no, 1760: no if valid else yes}
            if valid:
                checks.update({1765: no if size else yes, 1767: yes if size else no})
            required[f"stack-index-{size}-{axis}"] = checks
    for side in ("left", "right", "both"):
        for layout in ("dense", "stepped", "reversed"):
            left, right = (793, 798) if layout == "dense" else (806, 814)
            required[f"concatenate-empty-{side}-{layout}"] = {
                left: yes if side == "right" else no, right: yes if side == "left" else no}
    return required


def assembly_issues(data, binary, points):
    """Check stack, joins and the scalar fallback for a length-three cross product."""
    from path_assembly import cases
    from path_site_proofs import BINARY_CALLERS

    source = "nvarray/_assembly.pxi"
    return isolated_issues(data, binary, points, "assembly", cases(), assembly_decisions(),
                           source, {source: BINARY_CALLERS[source]}, {324: 40, 1002: 30}, {"cross-large": 15})


def reduction_decisions(common):
    """Check reductions on four reversed elements, including the common-only product loops."""
    from itertools import product

    guards = (815, 825, 829, 840, 844, 877, 935, 1367, 1394, 1396, 1439)
    loops = (886, 892, 899, 1021, 1025, 1032, 1035, 1274, 1308, 1334)
    required = {}
    for op, dtype, layout in product(("amin", "amax", "sum", "all", "prod"),
                                     ("float", "int", "bool"), ("flat", "keep", "axis", "trailing")):
        # Guards count (accepted, rejected). Loops have one body counter.
        checks = dict.fromkeys(guards, (0, 0))
        checks.update(dict.fromkeys(loops, (0,)))
        yes, no = (1, 0), (0, 1)
        extreme = op in ("amin", "amax")
        axis = layout == "axis"
        for line, matches in ((815, extreme), (840, op == "all"), (844, op == "sum"), (877, op == "prod")):
            if matches and layout == "flat":
                checks[line] = yes
                break
            checks[line] = no
        if op == "prod":
            if layout != "flat":
                checks[935] = yes
            if layout in ("keep", "trailing"):
                checks[1035] = (4,)
            elif dtype != "bool" or common:
                loops_by_type = {"float": (886, 1021), "int": (892, 1025), "bool": (899, 1032)}
                checks[loops_by_type[dtype][int(axis)]] = (4,)
        elif layout == "flat":
            if extreme:
                checks[825] = yes if dtype == "float" else no
                if dtype != "float":
                    checks[829] = yes if dtype == "int" else no
        else:
            checks[935] = no
            if layout == "trailing":
                # The two final dimensions are singletons.
                line = (1334 if dtype == "float" else 1308) if extreme else 1274
                checks[line] = (2,)
            else:
                if extreme:
                    checks[1396] = yes
                else:
                    checks[1367 if op == "sum" else 1394] = yes if axis else no
                if axis and (dtype != "float" or op == "all"):
                    checks[1439] = yes if op == "all" or (extreme and dtype == "bool") else no
        required[f"{op}-{dtype}-{layout}"] = checks
    return required


def reduction_issues(data, binary, points, common):
    from path_reduction import cases
    from path_site_proofs import REDUCE_SOURCES

    source = "nvarray/_reductions.pxi"
    return isolated_issues(data, binary, points, "reduction", cases(), reduction_decisions(common),
                           source, {source: REDUCE_SOURCES[source]}, {1367: 33, 1394: 33, 1439: 31}, {})


def allocation_issues(data, binary, points):
    from path_allocation import cases
    from path_probe_checks import allocation_decisions, ARRAY, CREATION, PLATFORM
    from path_site_proofs import BINARY_CALLERS, REORDER_SOURCE

    required, work = allocation_decisions()
    sources = {ARRAY: BINARY_CALLERS[ARRAY], PLATFORM: REORDER_SOURCE,
               CREATION: "0133358ad6dc142698b6ff74735ea1dc76b58f87da06e06732feadcd8f91d969"}
    return isolated_issues(data, binary, points, "allocation", (str(n) for n, shape in cases()),
                           required, ARRAY, sources, {}, {}, work)


def bincount_issues(data, binary, points, common):
    from path_bincount import cases
    from path_probe_checks import bincount_decisions, SEARCH, PLATFORM
    from path_site_proofs import histogram_modes, SEARCH_SOURCE, REORDER_SOURCE

    modes = histogram_modes(points)
    if modes is None or modes[0] != common:
        return ["missing or inconsistent histogram build selection"], []
    required, work = bincount_decisions(*modes)
    sources = {SEARCH: SEARCH_SOURCE, PLATFORM: REORDER_SOURCE}
    return isolated_issues(data, binary, points, "bincount", cases(), required, SEARCH,
                           sources, {1454: 29}, {}, work)


def indexing_issues(data, binary, points):
    from path_indexing import cases
    from path_probe_checks import indexing_decisions
    from path_site_proofs import DIVIDE_SOURCES

    required, work = indexing_decisions()
    source = "nvarray/_indexing_kernels.pxi"
    return isolated_issues(data, binary, points, "indexing", cases(), required, source,
                           {source: DIVIDE_SOURCES[source]}, {174: 45, 1268: 38}, {}, work)


def conversion_issues(data, binary, points):
    from path_conversion import CASES
    from path_probe_checks import conversion_decisions
    from path_site_proofs import BINARY_CALLERS

    source = "nvarray/_conversion.pxi"
    required, work = conversion_decisions()
    return isolated_issues(data, binary, points, "conversion", CASES, required, source,
                           {source: BINARY_CALLERS[source]}, {566: 19, 1252: 14}, {}, work)


def asinh_issues(data, binary, points):
    from path_asinh import cases
    from path_batch_checks import asinh_decisions
    from path_build_routes import LIBM, PLATFORM, math_routes
    from path_site_proofs import REORDER_SOURCE, UNARY_CALLERS

    modes = math_routes(points)
    if modes is None:
        return ["missing or inconsistent unary build selection"], []
    required, work = asinh_decisions(modes[2])
    digests = {LIBM: "1a930e7e7a7dc198826254c5aaba8808d4dc82c1ec84a92fdbd49275f96676cd",
               PLATFORM: REORDER_SOURCE, **UNARY_CALLERS}
    return isolated_issues(data, binary, points, "asinh", cases(), required, LIBM,
                           digests, {}, {}, work)


def public_edge_issues(data, binary, points, common):
    from path_public_edges import CASES
    from path_batch_checks import public_decisions, SHAPE
    from path_build_routes import PLATFORM, SEARCH, period_selected, reorder_disabled
    from path_probe_checks import CREATION
    from path_site_proofs import REORDER_SOURCE, SEARCH_SOURCE

    disabled = reorder_disabled(points)
    if disabled is None or period_selected(points) is not (not common):
        return ["missing or inconsistent period or reorder selection"], []
    required, work, columns = public_decisions(common, not disabled)
    digests = {CREATION: "0133358ad6dc142698b6ff74735ea1dc76b58f87da06e06732feadcd8f91d969",
               SHAPE: "5f44fb32ea20ae469adcbb2f210f3a1d043671dade388ba080b0465da20c93a7", SEARCH: SEARCH_SOURCE, PLATFORM: REORDER_SOURCE}
    return isolated_issues(data, binary, points, "public_edges", CASES, required, None,
                           digests, columns, {}, work)


def isolated_issues(data, binary, points, category, cases, required, source, digests, columns,
                    scalar_gets, work=None):
    """Accept only a complete run with the expected decisions and loop counts."""
    if any(hashlib.sha256((ROOT / name).read_text().encode()).hexdigest() != digest
           for name, digest in digests.items()):
        return [f"{category} source changed, review the decisions"], []
    script = f"path_{category}.py"
    rows = data.get("records")
    if (data.get("binary") != binary or data.get("script") != sha(Path(__file__).with_name(script))
            or not isinstance(rows, list) or any(not isinstance(r, dict) or not isinstance(r.get("case"), str)
                                                 for r in rows)):
        return [f"missing or stale {category} evidence"], []
    errors = list(differences(f"{category} fixtures", required, cases))
    errors.extend(differences(category, required, (r["case"] for r in rows)))
    widths = {line: len(expected) for checks in required.values() for line, expected in checks.items()}
    indices = defaultdict(list)
    for i, point in enumerate(points):
        key = point["line"] if point["source"] == source else (point["source"], point["line"])
        if key in widths and point.get("column", 0) == columns.get(key, 0):
            indices[key].append(i)
    for line, width in widths.items():
        ids = indices[line]
        if (len(ids) != width or points[ids[-1]].get("evaluated")
                or (width == 2 and (ids[1] != ids[0] + 1 or not points[ids[0]].get("evaluated")))):
            return [f"missing or ambiguous {category} decision {line}"], []
    subjects = []
    for row in rows:
        name, node = row["case"], row.get("node")
        if name not in required:
            continue
        gets, sets = work[name][2:] if work is not None else (scalar_gets.get(name, 0), 0)
        if (not isinstance(node, str) or not node.endswith(f"{script}::test_{category}[{name}]")
                or not valid_dispatch(row, len(points), scalar_gets=gets, scalar_sets=sets)
                or row["work"][32:] != [gets, sets]
                or (work is not None and tuple(row["work"][30:]) != work[name])):
            errors.append(f"invalid {category} witness or Python element work {name}")
            continue
        for line, expected in required[name].items():
            counts = tuple(row["markers"].get(str(i), 0) for i in indices[line])
            observed = counts if len(counts) == 1 else (counts[1], counts[0] - counts[1])
            if observed != expected:
                errors.append(f"incorrect {category} decision {name} at {line}")
        subjects.append(dict(node=f"{category}.json.gz#{node}", status="passed", markers=row["markers"]))
    return errors, [] if errors else subjects


def packed_issues(data, binary, markers, flags, *, sleeping=None, completed=None):
    """Check completed jobs and report work discarded by speculative execution."""
    from path_packed import OPERATIONS, cases

    expected = [case for case in cases() for _ in range(2)]
    if (data.get("script") != sha(Path(__file__).with_name("path_packed.py"))
            or len(data.get("records", [])) != len(expected)):
        return ["missing or stale packed worker evidence"], {}, [], []
    indices = {(m["source"], m["line"]): i for i, m in enumerate(markers) if m.get("evaluated")}
    positions = [indices.get(("nvarray/_parallel_elementwise.pxi", line)) for line in (512, 520, 525)]
    positions += [indices.get(("nvarray/_predicates.pxi", line)) for line in (568, 728)]
    if (not flags.get("NVARRAY_PARALLEL_ELEMENTWISE") or None in positions or
            any(i+1 >= len(markers) or markers[i+1].get("evaluated") or
                any(markers[i].get(k) != markers[i+1].get(k) for k in ("source", "line", "statement"))
                for i in positions)):
        return ["missing packed dispatch markers or capability"], {}, [], []
    errors, routes, subjects, replays = [], {}, [], []
    chunks = 4 if flags.get("NVARRAY_MSVC_ARM64") else 5
    for index, (row, (name, size)) in enumerate(zip(data["records"], expected)):
        witness = f"packed.json.gz#{index}/{name}/{size}"
        if (not isinstance(row, dict) or row.get("binary") != binary or row.get("operation") != name
                or row.get("size") != size or not valid_dispatch(row, len(markers))):
            errors.append(f"invalid packed witness {witness}")
            continue
        visits = row["markers"]
        op = OPERATIONS.index(name)
        dispatch, other = positions[3:] if op >= 14 else positions[3:][::-1]
        success = visits.get(str(dispatch + 1), 0)
        # The additional Linux trials also record calls while the team sleeps.
        # No chunk runs in this branch. It cannot serve as a packed witness.
        if sleeping is not None:
            wake = indices["nvarray/_parallel_elementwise.pxi", 621]
            if str(wake + 1) in visits:
                if (success or visits.get(str(dispatch)) != 1
                        or visits.get(str(wake)) != 1 or visits[str(wake + 1)] != 1
                        or any(str(i) in visits for i in (other, other + 1))
                        or any(str(i) in visits or str(i+1) in visits for i in positions[:3])):
                    errors.append(f"inconsistent sleeping worker fallback {witness}")
                else:
                    sleeping.append(index)
                continue
        # All chunks reject each of the three alternate jobs before job.kernel.
        if (visits.get(str(dispatch)) != 1 or success not in (0, 1)
                or any(str(i) in visits for i in (other, other + 1))
                or any(visits.get(str(i)) != chunks or str(i+1) in visits for i in positions[:3])):
            errors.append(f"packed dispatch or chunk count mismatch {witness}")
            continue
        if success:
            routes.setdefault(op, witness)
        else:
            replays.append(witness)
        subjects.append(dict(node=witness, status="passed", markers=visits))
    if completed is not None:
        completed.update(routes.keys())
        return errors, routes, subjects, replays
    for op, name in enumerate(OPERATIONS):
        if op not in routes:
            errors.append(f"no completed packed job for {name}")
    return errors, routes, subjects, replays


def dispatch_issues(observations, binary, markers, common, workers=None):
    """Validate isolated assertions and require locally observed predicate routes."""
    from path_dispatch import PREDICATES, case_id, cases
    from path_site_proofs import build_constants
    from path_workers import jobs

    if any(hashlib.sha256((ROOT / path).read_text().encode()).hexdigest() != digest
           for path, digest in PREDICATE_SOURCES.items()):
        return ["predicate dispatch sources changed, review markers and chunk counts"], {}, []
    required = {case_id(case): case for case in cases()}
    flags = build_constants(ROOT, {p["source"] for p in markers}, markers, common)
    positions = {(p["source"], p["line"]): i for i, p in enumerate(markers)
                 if p.get("evaluated")}
    points = (positions.get(("nvarray/_parallel_elementwise.pxi", 290)),
              positions.get(("nvarray/_predicates.pxi", 225)),
              positions.get(("nvarray/_predicates.pxi", 220)))
    if (None in points or "NVARRAY_PARALLEL_ELEMENTWISE" not in flags or
            any(i + 1 >= len(markers) or markers[i+1].get("evaluated") or
                any(markers[i].get(k) != markers[i+1].get(k)
                    for k in ("source", "line", "statement")) for i in points)):
        return ["missing predicate dispatch markers or capability"], {}, []
    errors, subjects = [], []
    routes = {}

    def observe(row, witness, case, count):
        visits = row.get("markers", {})
        if not valid_dispatch(row, len(markers)):
            errors.append(f"invalid dispatch witness or Python element work {witness}")
            return
        subjects.append(dict(node=witness, status="passed", markers=visits))
        if case[0] != "predicate":
            return
        _, operation, size, reverse = case
        try:
            route = predicate_route(visits, points, flags, operation, size, reverse, count)
        except ValueError as error:
            errors.append(f"{error} {witness}")
            return
        if size >= 32768 and route != "serial":
            previous, _ = routes.setdefault((PREDICATES.index(operation), reverse), (route, witness))
            if previous != route:
                errors.append(f"conflicting predicate routes {witness}")

    if not common:
        expected = [job for job in jobs() for _ in range(3)]
        if (not workers or workers.get("script") != sha(Path(__file__).with_name("path_workers.py"))
                or len(workers.get("records", [])) != len(expected)):
            errors.append("missing or stale first-job predicate evidence")
        else:
            for index, (row, (name, reverse)) in enumerate(zip(workers["records"], expected)):
                if row.get("binary") != binary or row.get("name") != name or row.get("reverse") is not reverse:
                    errors.append(f"wrong first-job predicate binary or case at {index}")
                    continue
                observe(row, f"workers.json.gz#{index}/{name}/{reverse}", ("predicate", name, 32769, reverse), 1)
            if flags["NVARRAY_PARALLEL_ELEMENTWISE"]:
                for name, reverse in jobs():
                    if (PREDICATES.index(name), reverse) not in routes:
                        errors.append(f"unobserved first-job predicate {name} reverse={reverse}")

    runs = observations.get("runs", [observations])
    if not runs:
        errors.append("missing dispatch runs")
    for index, run in enumerate(runs):
        if run.get("binary") != binary or run.get("script") != sha(Path(__file__).with_name("path_dispatch.py")):
            errors.append("wrong dispatch binary or script")
        rows = run.get("records", [])
        if not isinstance(rows, list) or any(not isinstance(row, dict) or
                                             not isinstance(row.get("case"), str) for row in rows):
            errors.append("invalid dispatch cases")
            continue
        errors.extend(differences("dispatch", required, [row["case"] for row in rows]))
        for row in rows:
            key = row.get("case")
            if key not in required:
                continue
            node = row.get("node")
            if not isinstance(node, str) or not node.endswith(f"::test_dispatch[{key}]"):
                errors.append(f"wrong dispatch node {node}")
                continue
            case = required[key]
            count = {32767: 1, 32768: 32, 32769: 32, 65537: 8}[case[2]] if case[0] == "predicate" else 1
            observe(row, f"dispatch.json.gz#run-{index}/{node}", case, count)
    if flags["NVARRAY_PARALLEL_ELEMENTWISE"]:
        for name, reverse in jobs():
            if (PREDICATES.index(name), reverse) not in routes:
                errors.append(f"unobserved parallel predicate {name} reverse={reverse}")
    return errors, routes, subjects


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
        identity = dict(zip(SWEEP_FIELDS, row["params"], strict=True))
        for sample in row["samples"]:
            errors.extend(sweep_issues("power repetition", [identity], [sample]))
        if not math.isclose(row["ratio"] * row["native_ns"], row["numpy_ns"], rel_tol=1e-10):
            errors.append(f"invalid repeated power ratio {row['params']}")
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


def coverage_rows(site_rows, markers, tests, replays=(), common=None):
    counts, subjects = Counter(), Counter()
    taken, rejected = {}, {}
    decisions = {i: i + 1 for i, mark in enumerate(markers) if mark.get("evaluated")}
    switch_cases = defaultdict(list)
    for index, mark in enumerate(markers):
        if "switch_parent" in mark:
            switch_cases[mark["switch_parent"]].append(index)
    for i, body in decisions.items():
        if (body >= len(markers) or markers[body].get("evaluated") or
                any(markers[i].get(field, 0) != markers[body].get(field, 0)
                    for field in ("source", "line", "column"))):
            raise ValueError(f"unpaired decision marker {i}")

    def record(target, node, hits):
        visits = {int(k): v for k, v in hits.items()}
        for i, count in visits.items():
            if not 0 <= i < len(markers) or count <= 0:
                raise ValueError(f"invalid visit in {node} at {i}")
            if i in decisions:
                if count > visits.get(decisions[i], 0):
                    rejected.setdefault(i, node)
            else:
                taken.setdefault(i, node)
            for case in switch_cases[i]:
                if count > visits.get(case, 0):
                    rejected.setdefault(case, node)
        target.update(visits)

    # Prefer an isolated call as a witness. Keep setup-inclusive observations
    # identifiable when that is the only evidence for a site.
    for case in replays:
        if case["status"] == "passed":
            record(subjects, case["node"], case["markers"])
    for node, calls in tests["subjects"].items():
        if tests["results"].get(node) == "passed":
            for index, call in enumerate(calls):
                record(subjects, f"{node}#call-{index}", call["markers"])
    for node, hits in tests["markers"].items():
        if tests["results"].get(node) == "passed":
            record(counts, f"suite:{node}", hits)
    exclusions, always_true, returns = {}, {}, {}
    if common is not None:
        from path_site_proofs import (binary64_width_witness, build_constants, constant_guards,
                                      histogram_exclusions, reorder_exclusions, return_guards)
        sources = {row["source"] for row in site_rows}
        constants = build_constants(ROOT, sources, markers, common)
        width = binary64_width_witness(ROOT, markers, taken, rejected)
        exclusions, always_true = constant_guards(ROOT, sources, constants, width)
        exclusions.update(reorder_exclusions(ROOT, markers))
        exclusions.update(histogram_exclusions(ROOT, sources, markers, common))
        from path_build_routes import build_routes
        disabled, fixed = build_routes(ROOT, sources, markers)
        exclusions.update(disabled)
        always_true.update(fixed)
        returns = return_guards(ROOT, sources, width)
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
            statement = point.get("statement", "").strip().lstrip("} ")
            if "kind" in point:
                kind = point["kind"]
            elif "column" in point:
                kind = "guard"
            elif statement:
                kind = "loop" if re.match(r"^(?:for|while|do)\b", statement) else "guard"
            else:
                kind = None
            location = point["source"], point["line"], point.get("column", 0), kind
            role = "evaluated" if point.get("evaluated") else "entered"
            if role in positions[location]:
                raise ValueError(f"duplicate {role} markers {positions[location][role]} and {i} at {location}")
            positions[location][role] = i
    for row in site_rows:
        if row["kind"] not in ("guard", "loop"):
            continue
        location = (row["source"], int(row["line"]))
        column = int(row.get("column", 0))
        indices = positions.get((*location, column, row["kind"]),
                                positions.get((*location, column, None), {}))
        entered = indices.get("entered")
        hit = counts[entered] + subjects[entered]
        evaluated = indices.get("evaluated")
        switch_parent = markers[entered].get("switch_parent") if entered is not None else None
        if switch_parent is not None:
            evaluated = switch_parent
        missed = counts[evaluated] + subjects[evaluated] - hit if evaluated is not None else None
        status = "unmapped" if entered is None else (
            "rejected only" if missed and missed > 0 else "unentered") if not hit else (
            "body entered" if row["kind"] == "loop" or markers[entered].get("compiletime") else
            "both outcomes" if missed and missed > 0 else "taken only")
        if location in predicates:
            status = "compiled" if predicates[location] else "inactive predicate"
        elif location in inactive and not hit and (not missed or switch_parent is not None):
            status = "excluded by build"
            missed = None
        elif entered is not None and markers[entered].get("switch") and hit:
            status = "switch evaluated"
        proof = ""
        expression = (*location, column)
        exclusion = exclusions.get(location)
        if row["kind"] == "guard" and expression in exclusions:
            exclusion = exclusions[expression][0], False
        if exclusion and status not in ("compiled", "inactive predicate", "excluded by build"):
            reason, outer_guard = exclusion
            if not outer_guard or (row["kind"] == "guard" and column == 0):
                if hit or (not outer_guard and missed and expression not in exclusions):
                    raise ValueError(f"contradicted build exclusion {row['id']}")
                proof = reason
                status = "excluded by build"
        if row["kind"] == "guard":
            reason = always_true.get(expression, always_true.get(location, "") if column == 0 else "")
            if reason and missed:
                raise ValueError(f"contradicted constant guard {row['id']}")
            if reason and status == "taken only":
                proof = reason
                status = "source proven"
        if location in returns:
            value, reason = returns[location]
            if value is None:
                if hit or missed:
                    raise ValueError(f"observed unreachable body {row['id']}")
                if status == "unentered":
                    status, proof = "source proven", reason
            elif row["kind"] == "guard" and column == 0:
                if (value and missed) or (not value and hit):
                    raise ValueError(f"contradicted return proof {row['id']}")
                if status == ("taken only" if value else "rejected only"):
                    status, proof = "source proven", reason
        if status == "unmapped":
            from path_site_proofs import source_proof
            proof = source_proof(ROOT, row, tests)
            if proof:
                status = "source proven"
        yield dict(id=row["id"], family=row["family"], kind=row["kind"], status=status, proof=proof,
                   entered=hit, rejected=missed, subject_hits=subjects[entered],
                   inactive_from=inactive.get(location, ""),
                   entered_by=taken.get(entered, ""),
                   rejected_by=rejected.get(entered if switch_parent is not None else evaluated, ""))


def broadcast_review(root, audit, results, sites, details, markers=()):
    """Reconcile every broadcast iterator call with local tests or a proven return."""
    from path_site_proofs import reorder_exclusions

    inactive = reorder_exclusions(root, markers) if markers else {}
    required = {}
    sources = root / "nvarray"
    for path in sorted([*sources.glob("*.pxi"), *sources.glob("*.pyx")]):
        text = path.read_text()
        digest = hashlib.sha256(text.encode()).hexdigest()
        for line, statement in enumerate(text.splitlines(), 1):
            if (re.search(r"\b_broadcast_rows_init\s*\(", statement)
                    and not statement.startswith("cdef void _broadcast_rows_init(")):
                required[path.name, line] = digest
    # A missing result is a gap. A missing or stale record is an integrity error.
    records = audit["sites"]
    errors = list(differences("broadcast iterator", required, [(r["file"], r["line"]) for r in records]))
    proof_ids = {s["id"]: int(s["line"]) for s in sites
                 if s["source"] == "nvarray/_binary_math.pxi" and s["kind"] == "guard"
                 and int(s["column"]) == 0 and int(s["line"]) in (1947, 6425)}
    proofs = {proof_ids[r["id"]]: r["proof"] for r in details
              if r["id"] in proof_ids and r["status"] == "source proven" and r["proof"]}
    guards = {1952: 1947, 6456: 6425, 6457: 6425}
    review = []
    for r in records:
        key = r["file"], r["line"]
        hits, nodes = r["hits"], r["tests"]
        if (required.get(key) != r["source_sha256"] or type(hits) is not int or hits < 0
                or not isinstance(nodes, list) or any(not isinstance(n, str) for n in nodes)
                or len(nodes) != len(set(nodes)) or len(nodes) > hits or bool(hits) != bool(nodes)
                or any(n not in results for n in nodes)):
            errors.append(f"invalid broadcast iterator evidence {key}")
            continue
        passed = [n for n in nodes if results[n] == "passed"]
        reason = proofs.get(guards.get(r["line"]), "") if r["file"] == "_binary_math.pxi" else ""
        exclusion = inactive.get(("nvarray/" + r["file"], r["line"]))
        if exclusion:
            reason = exclusion[0]
        if hits and reason:
            errors.append(f"observed excluded broadcast iterator {key}")
        status = ("excluded by build" if exclusion else "source proven" if reason
                  else "executed" if passed else "open")
        review.append(dict(file=r["file"], line=r["line"], function=r["function"], status=status,
                           hits=hits, passing_tests=len(passed), witness=passed[0] if passed else "", proof=reason))
    return errors, review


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
    expected.update("workloads/" + name for name in WORKLOADS)
    expected.update("diagnostic-controls/" + name for name in CONTROLS)
    expected.update(f"diagnostic-controls/loop-{kind}.json.gz" for kind in ("build", "fixtures", "suite"))
    expected.update(f"diagnostic-controls/extrema-{mode}.json.gz" for mode in MODES)
    expected.update(f"diagnostic-controls/{name}" for name in ("flags_inventory.csv", "flags_inventory.py", "flags_replay.py"))
    expected.add("current-generated-python.csv.gz")
    from path_quotient_check import FILES, PROFILES
    for profile in PROFILES:
        expected.update(f"{profile}/{filename}" for filename in FILES)
    expected.update(f"{host}-{mode}/pgo-generated.cpp.gz"
                    for host in ("bill", "fred") for mode in MODES)
    for name in HISTORY:
        path = base.parent/name
        if not path.is_file() or run.get("history", {}).get(name) != sha(path):
            errors.append(f"missing or changed earlier requirement or baseline {name}")
    from path_rounding_check import APPLE, LLVM_FILES
    from path_compiler_calls import PGO_SOURCE
    expected.update(f"{APPLE}/{file}" for file in LLVM_FILES)
    expected.update(f"{host}-native/{PGO_SOURCE}" for host in ("bill", "fred"))
    for host in HOSTS:
        expected.add(f"{host}-native/rounding.json.gz")
        expected.update(f"{host}-{mode}/workload_edges.json.gz" for mode in MODES)
        expected.add(f"{host}-native/flags-replay.json.gz")
        expected.add(f"{host}-native/skip-controls.json")
        expected.add(f"{host}-native/workers.json.gz")
        expected.add(f"{host}-native/packed.json.gz")
        expected.update(f"{host}-{mode}/dispatch.json.gz" for mode in MODES)
        expected.update(f"{host}-{mode}/fallbacks.json.gz" for mode in MODES)
        expected.update(f"{host}-{mode}/storage.json.gz" for mode in MODES)
        expected.update(f"{host}-{mode}/assembly.json.gz" for mode in MODES)
        expected.update(f"{host}-{mode}/reduction.json.gz" for mode in MODES)
        expected.update(f"{host}-{mode}/allocation.json.gz" for mode in MODES)
        expected.update(f"{host}-{mode}/bincount.json.gz" for mode in MODES)
        expected.update(f"{host}-{mode}/indexing.json.gz" for mode in MODES)
        expected.update(f"{host}-{mode}/asinh.json.gz" for mode in MODES)
        expected.update(f"{host}-{mode}/public_edges.json.gz" for mode in MODES)
        expected.update(f"{host}-{mode}/conversion.json.gz" for mode in MODES)
        expected.update(f"{host}-{mode}/unary_rows.json.gz" for mode in MODES)
        if host in ("fluffy", "george2"):
            expected.update(f"{host}-{mode}/compiler-lines.json.gz" for mode in MODES)
        if host in ("bill", "fred"):
            for mode in MODES:
                expected.update(f"{host}-{mode}/{name}" for name in
                                ("pgomgr-detail.txt.gz", "merge.log.gz", "audit-run.log.gz",
                                 "pgo-audit-results.json.gz", "pgo-path-tests.json.gz", "plain.log.gz"))
        else:
            evidence = "merged.profdata.gz" if host == "theburrow" else "_core.gcov.json.gz"
            expected.update(f"{host}-{mode}/{evidence}" for mode in MODES)
        expected.update(f"{host}-native/{name}" for name in (
            "cast.json.gz", "payload.json.gz", "repeat.csv.gz", "repeat-power.json.gz", "pytest.log.gz", "differential.log.gz",
            "inventory.log.gz", "full.log.gz", "small.csv.gz", "unary.csv.gz", "temporary.csv.gz"))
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


def flag_replay_issues(replay, binary, current, results, controls):
    """Require the same individual outcomes after disabling collection during each call."""
    inventory = controls / "flags_inventory.csv"
    if (replay.get("binary") != binary or replay.get("inventory") != sha(inventory)
            or replay.get("script") != sha(controls / "flags_replay.py")):
        return ["wrong binary, inventory or script for floating-point flag replay"]
    rows = read(inventory)
    names = {row["test"] for row in rows}
    if (not rows or len(names) != len(rows)
            or any(current.get(r["test"].partition("::")[0]) != r["source"] for r in rows)):
        return ["stale or invalid floating-point flag inventory"]
    expected = {k: v for k, v in results.items() if k.partition("[")[0] in names}
    if {k.partition("[")[0] for k in expected} != names or replay.get("results") != expected:
        return ["different floating-point flag replay tests or results"]
    return []


def extrema_issues(data, common, current):
    """Reconstruct Fluffy's strided prefix, tail and rejected-block counts."""
    from itertools import product

    if (data.get("common") is not common or data.get("sources") != current
            or data.get("script") != sha(Path(__file__).with_name("path_strided_extrema.py"))
            or not re.fullmatch("[0-9a-f]{64}", data.get("binary", ""))):
        return ["stale or mismatched strided extrema diagnostic"]
    expected = {}
    for op in ("minimum", "maximum", "fmin", "fmax"):
        for n, width, layout, mode in product(
                (63, 64, 127, 128, 129, 511, 512, 513, 1025, 35937), (2, 3, 4, 5, 9),
                ("adjacent", "swapped", "mixed", "reversed", "separate"), ("allocate", "separate", "left")):
            key = op, n, width, layout, mode
            if n < 64 or (common and op in ("fmin", "fmax")):
                expected[key] = [0] * 9
                continue
            prefix = 0 if common or n < 128 else (n // 8) * 8
            expected[key] = [1, prefix, n-prefix, int(layout in ("adjacent", "reversed")),
                             int(layout == "swapped"), int(mode == "left"), int(mode == "separate"), prefix, 0]
        if not common:
            for index in (0, 7, 511, 512, 513, 1023, 1024):
                accepted = (index // 512) * 512
                attempted = min(1024, accepted + 512)
                expected[op, "NaN", index] = [
                    1, accepted, 1025-accepted, 1, 0, 0, 0, attempted, attempted-accepted]
            expected[op, "prior invalid"] = [1, 0, 1025, 1, 0, 0, 0, 0, 0]
    records = data.get("records", [])
    if len(records) != len(expected):
        return ["incomplete strided extrema diagnostic"]
    for record in records:
        case = tuple(record.get("case", ()))
        if case not in expected or record.get("counts") != expected.pop(case):
            return [f"unexpected strided extrema case or counts {case}"]
    return []


def suite_issues(functional_log, benchmark_log, observations, samples):
    """Require two separate pytest summaries even in a combined common log."""
    errors = []
    passed = observations["passed"]
    skipped = observations["skipped"]
    expected = f"{passed} passed" + (f", {skipped} skipped" if skipped else "")
    # Supplemental timers have no pytest-benchmark options or node IDs.
    cases = [row["fullname"] for row in samples if "options" in row]
    if not passed or not re.search(
            rf"^{expected}(?:, [0-9]+ warnings?)? in ", functional_log, re.MULTILINE):
        errors.append("release and diagnostic test counts differ")
    if (not cases or len(cases) != len(set(cases)) or not re.search(
            rf"^{len(cases)} passed, [0-9]+ deselected(?:, [0-9]+ warnings?)? in ",
            benchmark_log, re.MULTILINE)):
        errors.append("benchmark suite count does not match sampled pytest cases")
    return errors


def skip_issues(data, build, current, controls):
    from path_skips import REVIEWED

    errors = []
    if (data["build"] != build or data["script"] != sha(Path(__file__).with_name("path_skips.py"))
            or data["sources"] != REVIEWED or any(current.get(k) != v for k, v in REVIEWED.items())):
        errors.append("stale skip controls or different release binary")
    if data["reasons"] != controls:
        errors.append("different skipped cases or unsupported-type results")
    return errors


def unsupported_direct_range(row):
    """Recognize the observed unsupported direct scalar calls, after conversion succeeds."""
    if (row["original_result"] != "mismatch: dtype int64 vs float64"
            or row["translated_result"] != "matched"):
        return False
    try:
        original, kwargs = ast.literal_eval(row["original"])
        translated, options = ast.literal_eval(row["translated"])
    except (ValueError, SyntaxError):
        return False
    if kwargs or options or len(original) != 1 or len(translated) != 1:
        return False
    match = (re.fullmatch(r"int64\(np.int64\((-?\d+)\)\)", original[0])
             or re.fullmatch(r"ndarray\(ndarray\(\(\),int64,strides=\(\),(-?\d+)\)\)", original[0]))
    return bool(match and translated[0] == f"int({match[1]})")


def manifest_checks(path, write=False):
    from path_skips import controls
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
    outcomes = defaultdict(Counter)
    reviewed_skips = controls()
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
        # Each Windows suite expands to over 500 MB before decoding. Retain
        # only the PGO outcomes while processing the full diagnostic trace.
        if host in ("fred", "bill"):
            profile_results = document(folder / "pgo-path-tests.json.gz")["results"]
        tests = document(folder / "path-tests.json.gz")
        for node, result in tests["results"].items():
            outcomes[node][result] += 1
        points = document(folder / "path-sites.json.gz")
        release = document(folder / "samples.json.gz")
        issue.extend(timing_issues(rows, release["rows"], common=mode == "common"))
        guards = document(folder / "guard-work.json")
        issue.extend(guard_issues(guards, required))
        build = release["build"]
        compiler = audit
        if host in ("fred", "bill"):
            compiler = document(folder / "pgo-audit-results.json.gz")
            from path_cython_slots import BINARIES, generated_matches
            local = info["platform"] + ("-common" if mode == "common" else "")
            digest = compiler["build"]["sha256"]
            if (digest != BINARIES.get(local)
                    or not generated_matches(digest, folder / "pgo-generated.cpp.gz")):
                issue.append(f"stale generated code for {name} PGO")
            if (compiler["source_hashes"] != current or compiler["common_kernels"] != (mode == "common") or
                    compiler["build"]["host"].lower() != info["node"].lower() or
                    compiler["build"]["sha256"] == audit["build"]["sha256"]):
                issue.append("stale or mixed PGO data")
            failed = [node for node, status in profile_results.items() if status == "failed"]
            if (bool(compiler["pytest_exit"]) != bool(failed)
                    or profile_results.keys() != tests["results"].keys()):
                issue.append("PGO status disagrees with archived test results")
            del profile_results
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
            issue.extend(flag_replay_issues(document(folder / "flags-replay.json.gz"), build["sha256"],
                                            current, tests["results"], base / "diagnostic-controls"))
            issue.extend(skip_issues(document(folder / "skip-controls.json"), build, current, reviewed_skips))
            differential = gzip.decompress((folder/"differential.log.gz").read_bytes())
            if b"512 seeded differential cases matched NumPy (seed 20261221)" not in differential:
                issue.append("seeded differential suite incomplete")
            inventory = gzip.decompress((folder/"inventory.log.gz").read_bytes()).decode()
            if f"Inventory matches {len(checklist)} entry and argument rows." not in inventory:
                issue.append("release API inventory incomplete")
        def log_text(key):
            return gzip.decompress((folder/f"{key}.log.gz").read_bytes()).decode(errors="replace")
        if mode == "native":
            functional_log, benchmark_log = log_text("pytest"), log_text("full")
        else:
            functional_log = benchmark_log = log_text("common")
        issue.extend(suite_issues(functional_log, benchmark_log, observations, release["rows"]))
        if host == "fluffy" and mode == "native":
            extrema = [document(base / "diagnostic-controls" / f"extrema-{m}.json.gz") for m in MODES]
            for m, data in zip(MODES, extrema):
                issue.extend(extrema_issues(data, m == "common", current))
            if len({d.get("binary") for d in extrema} | {build["sha256"], audit["build"]["sha256"]}) != 4:
                issue.append("extrema diagnostics must use separate builds")
            from path_loop_review import check as check_loops, bulk_loop_gaps
            issue.extend(check_loops(base, build, tests, write))
            open_items.extend(bulk_loop_gaps(base))
            from path_workloads import call_issues, filter_issues, timing_issues as scipy_timing_issues
            workloads = base / "workloads"
            for index in range(1, 4):
                issue.extend(call_issues(document(workloads / f"calls-{index}.json.gz"),
                                          build["sha256"], sha(Path(__file__).with_name("path_scipy_calls.py"))))
                issue.extend(filter_issues(document(workloads / f"filter-{index}.json.gz"),
                                            build["sha256"], sha(Path(__file__).with_name("path_scipy_filter.py"))))
            issue.extend(scipy_timing_issues(workloads))
            for folder_name in ("first", "second"):
                issue.extend(scipy_timing_issues(workloads / folder_name, compressed=True))
            direct = read(workloads / "direct-ranges.csv")
            if not direct or not any(r["original_result"] == "matched" for r in direct):
                issue.append("missing SciPy original arange calls")
            for field in ("original_result", "translated_result"):
                mismatches = sum(
                    r[field].startswith("mismatch:") and
                    (field != "original_result" or not unsupported_direct_range(r))
                    for r in direct
                )
                if mismatches:
                    open_items.append(f"SciPy arange {field} mismatches {mismatches}")
            for key in ("direct", "pure", "timed", "out", "internal"):
                log = (workloads / f"{key}-run.log").read_text()
                if not re.search(r"^[1-9][0-9]* passed", log, re.MULTILINE):
                    issue.append(f"SciPy {key} suite did not finish successfully")
            internal = read(workloads / "internal-results-operations.csv")
            if not any(x["status"] == "matched" and int(x["calls"]) > 0 for x in internal):
                issue.append("no verified SciPy implementation out= calls")
            for label in ("internal", "pure"):
                for item in read(workloads / f"{label}-results-operations.csv"):
                    if item["status"] == "mismatch":
                        open_items.append(f'SciPy {label} mismatch {item["operation"]} {item["calls"]}')
            for key in CONTROLS:
                control = gzip.decompress((base / "diagnostic-controls" / key).read_bytes()).decode()
                if key.startswith("wheel"):
                    if "/site/nvarray/_core." not in control or not re.search(
                            r"^[1-9][0-9]* passed", control, re.MULTILINE):
                        issue.append("missing installed wheel verification")
                elif (suite_issues(control, benchmark_log, observations, release["rows"]) or
                      "runtime error:" in control or "ERROR: AddressSanitizer" in control):
                    issue.append(f"failed or incomplete sanitizer suite {key}")
        ranges = document(folder / "range-work.json")
        issue.extend(range_issues(checklist, rows, ranges))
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
        problems, witnesses = public_issues(checklist, tests, required_tests, host=host)
        issue.extend(problems)
        issue.extend(reviewed_link_issues(checklist, tests, release["rows"]))
        forms = document(folder/"forms.json.gz")
        problems, bindings = form_issues(forms, audit["build"]["sha256"])
        issue.extend(problems)
        # Common builds are temporary. Their omission tests run in the common
        # diagnostic checkout. Ordinary native builds retain the release extension.
        problems, effects = effect_issues(document(folder / "effects.json.gz"),
                                          build if mode == "native" else audit["build"])
        issue.extend(problems)
        issue.extend(f"missing prior test {node}" for node in set(original) - tests["results"].keys())
        if host in ("fluffy", "george2"):
            import path_lines
            problems, compiler_lines = path_lines.validate(
                folder, audit["build"]["sha256"], document(folder / "compiler-lines.json.gz"))
            issue.extend(problems)
            if write:
                review = base / "review"
                review.mkdir(exist_ok=True)
                def compiler_rows():
                    for site in site_rows:
                        counts = compiler_lines.get((site["source"], int(site["line"])), {})
                        yield dict(id=site["id"], family=site["family"], kind=site["kind"],
                                   mapped=bool(counts), hits=counts.get("hits", ""),
                                   taken=counts.get("taken", ""), outcomes=counts.get("outcomes", ""))
                save_rows(review/f"{name}-gcc.csv.gz", compiler_rows())
        functions = read(folder / "native-functions.csv.gz")
        if not functions or not any(int(x["calls"]) for x in functions):
            issue.append("empty native inventory")
        measured = {}
        for group in ("sweep", "extra", "irregular", "shape"):
            actual = read(base / f"{host}-native/{group}.csv.gz")
            measured.update({(group, *key): r for key, r in zip(keys(actual, SWEEP_FIELDS), actual)})
        if mode == "native":
            issue.extend(payload_issues(document(folder / "payload.json.gz"), build))
            issue.extend(cast_issues(document(folder / "cast.json.gz"), build))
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
        problems, routes, dispatch_subjects = dispatch_issues(
            document(folder / "dispatch.json.gz"), audit["build"]["sha256"], points, mode == "common",
            document(folder / "workers.json.gz") if mode == "native" else None)
        issue.extend(problems)
        problems, fallback_subjects = fallback_issues(
            document(folder / "fallbacks.json.gz"), audit["build"]["sha256"], points)
        issue.extend(problems)
        dispatch_subjects.extend(fallback_subjects)
        problems, storage_subjects = storage_issues(
            document(folder / "storage.json.gz"), audit["build"]["sha256"], points)
        issue.extend(problems)
        dispatch_subjects.extend(storage_subjects)
        problems, assembly_subjects = assembly_issues(
            document(folder / "assembly.json.gz"), audit["build"]["sha256"], points)
        issue.extend(problems)
        dispatch_subjects.extend(assembly_subjects)
        problems, reduction_subjects = reduction_issues(
            document(folder / "reduction.json.gz"), audit["build"]["sha256"], points, mode == "common")
        issue.extend(problems)
        dispatch_subjects.extend(reduction_subjects)
        problems, allocation_subjects = allocation_issues(
            document(folder / "allocation.json.gz"), audit["build"]["sha256"], points)
        issue.extend(problems)
        dispatch_subjects.extend(allocation_subjects)
        problems, bincount_subjects = bincount_issues(
            document(folder / "bincount.json.gz"), audit["build"]["sha256"], points, mode == "common")
        issue.extend(problems)
        dispatch_subjects.extend(bincount_subjects)
        problems, indexing_subjects = indexing_issues(
            document(folder / "indexing.json.gz"), audit["build"]["sha256"], points)
        issue.extend(problems)
        dispatch_subjects.extend(indexing_subjects)
        problems, asinh_subjects = asinh_issues(
            document(folder / "asinh.json.gz"), audit["build"]["sha256"], points)
        issue.extend(problems)
        dispatch_subjects.extend(asinh_subjects)
        problems, edge_subjects = public_edge_issues(
            document(folder / "public_edges.json.gz"), audit["build"]["sha256"], points, mode == "common")
        issue.extend(problems)
        dispatch_subjects.extend(edge_subjects)
        from path_quotient_check import quotient_issues
        problems, quotient_subjects = quotient_issues(folder, info, current, points)
        issue.extend(problems)
        dispatch_subjects.extend(quotient_subjects)
        from path_rounding_check import rounding_issues
        from path_workload_check import workload_issues
        problems, round_subjects = rounding_issues(folder, info, current, points)
        issue.extend(problems)
        dispatch_subjects.extend(round_subjects)
        problems, workload_subjects = workload_issues(
            document(folder / "workload_edges.json.gz"), audit["build"]["sha256"], points, name)
        issue.extend(problems)
        dispatch_subjects.extend(workload_subjects)
        problems, conversion_subjects = conversion_issues(
            document(folder / "conversion.json.gz"), audit["build"]["sha256"], points)
        issue.extend(problems)
        dispatch_subjects.extend(conversion_subjects)
        from path_unary_check import unary_issues
        problems, unary_subjects = unary_issues(
            document(folder / "unary_rows.json.gz"), audit["build"]["sha256"], points)
        issue.extend(problems)
        # Only stable destinations witness ordinary public guard coverage.
        dispatch_subjects.extend(s for s in unary_subjects if not s["node"].endswith("-deferred]"))
        packed_routes, packed_replays = {}, []
        if mode == "native":
            from path_site_proofs import build_constants
            flags = build_constants(ROOT, {p["source"] for p in points}, points, False)
            problems, packed_routes, packed_subjects, packed_replays = packed_issues(
                document(folder / "packed.json.gz"), audit["build"]["sha256"], points, flags)
            issue.extend(problems)
            dispatch_subjects.extend(packed_subjects)
            if packed_replays:
                open_items.append(f"{name} discarded packed jobs requiring serial replay: {packed_replays}")
        errors.extend(f"{name} {error}" for error in issue)
        subjects = [dict(node=f'{r["node"]}#call-{i}', status=r["status"], markers=s["markers"])
                    for r in forms["records"] for i, s in enumerate(r["subjects"])]
        for filename, records, field in (("guard-work", guards["records"], "marks"),
                                         ("range-work", ranges, "markers"),
                                         ("division-work", divisions, "markers")):
            subjects.extend(dict(node=f"{filename}.json#{i}", status="passed", markers=r[field])
                            for i, r in enumerate(records))
        details = list(coverage_rows(site_rows, points, tests, subjects +
                       dispatch_subjects + replay["records"] + chart["records"] + boundaries["records"], common=audit["common_kernels"]))
        problems, iterator_rows = broadcast_review(ROOT, audit, tests["results"], site_rows, details, points)
        errors.extend(f"{name} {error}" for error in problems)
        iterator_status = Counter(r["status"] for r in iterator_rows)
        if iterator_status["open"]:
            open_items.append(f"{name} {iterator_status['open']} unverified broadcast iterator calls")
        totals = Counter((r["family"], r["kind"], r["status"]) for r in details)
        unresolved = sum(v for (_, _, status), v in totals.items()
                         if status not in ("body entered", "both outcomes", "switch evaluated", "compiled",
                                           "inactive predicate", "excluded by build", "source proven"))
        if unresolved:
            open_items.append(f"{name} {unresolved} source candidates need guard or loop evidence")
        zero = sum(not int(x["calls"]) for x in functions)
        if zero:
            print(name, zero, "emitted functions with zero compiler hits; see native function review")
        if write:
            save_rows(folder / "site-review.csv.gz", details)
            save_rows(folder / "broadcast-review.csv.gz", iterator_rows)
            save_rows(folder / "bindings.csv.gz", (dict(api=r["api"], argument=r["argument"],
                      **{style: " | ".join(bindings.get((r["api"], r["argument"], style), ()))
                         for style in ("default", "positional", "keyword")},
                      tests=" | ".join(witnesses[r["api"], r["argument"]]),
                      **{"omission_" + field: effects.get((r["api"], r["argument"]), {}).get(field, "")
                         for field in ("kind", "tag", "outcome")}) for r in checklist))
            save_rows(folder / "skips.csv.gz", (dict(test=k, outcome=v)
                      for k, v in tests["results"].items() if v != "passed"))
            result = dict(tests=Counter(tests["results"].values()), functions=len(functions),
                          called=sum(int(x["calls"]) > 0 for x in functions),
                          charts=len(chart["records"]), sweeps=len(replay["records"]),
                          broadcast_iterators=iterator_status,
                          boundaries=len(boundaries["records"]),
                          dispatch_calls=len(dispatch_subjects), fallback_calls=len(fallback_subjects),
                          assembly_calls=len(assembly_subjects), reduction_calls=len(reduction_subjects),
                          allocation_calls=len(allocation_subjects), bincount_calls=len(bincount_subjects),
                          indexing_calls=len(indexing_subjects), asinh_calls=len(asinh_subjects),
                          rounding_calls=len(round_subjects), workload_edge_calls=len(workload_subjects),
                          public_edge_calls=len(edge_subjects), quotient_calls=len(quotient_subjects),
                          conversion_calls=len(conversion_subjects), unary_row_calls=len(unary_subjects),
                          deferred_unary_calls=sum(s["node"].endswith("-deferred]") for s in unary_subjects),
                          packed_routes=len(packed_routes), packed_replays=packed_replays,
                          predicate_routes=Counter(route for route, _ in routes.values()),
                          forms=len(forms["records"]),
                          optional_effects=Counter(r["outcome"] for r in effects.values()),
                          unmarked=[r["node"] for r in chart["records"] if not r["markers"]],
                          source={" ".join(key): count for key, count in sorted(totals.items())})
            (folder / "summary.json").write_text(json.dumps(result, indent=2) + "\n")
        print(name, Counter(tests["results"].values()), len(rows), "chart rows,", len(issue), "errors")
        del tests, subjects, forms, boundaries, replay, chart, release, details
    for node, counts in sorted(outcomes.items()):
        if counts.total() != len(expected_profiles):
            errors.append(f"missing test collection in one or more profiles {node}")
        if not counts["passed"] and node not in reviewed_skips:
            open_items.append(f"no passing configuration for {node}")
    for node in reviewed_skips:
        if outcomes[node]["skipped"] != len(expected_profiles):
            errors.append(f"obsolete skip review {node}")
        if "[True-shape" in node:
            sibling = node.replace("[True-shape", "[False-shape")
            if outcomes[sibling]["passed"] != len(expected_profiles):
                errors.append(f"missing equivalent one-dimensional test {sibling}")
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
    compiler_open = False
    if args.manifest and not args.allow_open and not errors:
        command = [sys.executable, str(Path(__file__).with_name("native_function_review.py")), "--manifest", str(args.manifest)]
        if args.write:
            subprocess.run(command, check=True)
        compiler_open = subprocess.run([*command, "--check"]).returncode != 0
    return int(bool(errors or (outstanding and not args.allow_open) or compiler_open))


if __name__ == "__main__":
    sys.exit(main())
