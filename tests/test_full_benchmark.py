import operator
from importlib import import_module

import numpy as np
import pytest

import nvarray as qa
from benchmarks.full_benchmark import (
    COLUMN_MAJOR_CASES,
    BROADCAST_WORKLOAD_CASES,
    SUPPLEMENTAL_CASES,
    VECTOR_MATH_SETTINGS,
    _supplemental_case,
    _require_workload_benchmarks,
    _workload_benchmark_key,
    run_benchmark,
)
from benchmarks.temporary_arrays import (
    CASES as TEMPORARY_CASES,
    SIZES as TEMPORARY_SIZES,
)
from lin_math import Geom, Mat3, Vec3
from nvarray import _core


@pytest.mark.parametrize("size, shape", [(3, (16, 8)), (1024, (128, 256))])
@pytest.mark.parametrize("module", [np, qa])
@pytest.mark.parametrize(
    "case", [name for name in COLUMN_MAJOR_CASES if not name.endswith("_out")]
)
def test_column_major_compares_allocation_and_output_reuse(size, shape, module, case):
    if case.endswith("_tail"):
        shape = (15, 9) if size == 3 else (99, 331)
    allocate = _supplemental_case(case, size, module)
    reuse = _supplemental_case(f"{case}_out", size, module)
    a, b = allocate(), reuse()
    assert allocate() is not a
    assert reuse() is b
    for result in (a, b):
        view = np.asarray(result)
        assert view.shape == shape
        assert view.dtype == np.asarray(a).dtype
        assert view.flags.f_contiguous
    np.testing.assert_array_equal(a, b)


def test_native_benchmark_rejects_common_build(monkeypatch):
    def unexpected_run(*args, **kwargs):
        pytest.fail("the benchmark launched with a common-kernel build")

    monkeypatch.setattr(_core, "_common_kernels", True, raising=False)
    monkeypatch.setattr("benchmarks.full_benchmark.subprocess.run", unexpected_run)
    with pytest.raises(
        RuntimeError, match="the native benchmark requires a native-kernel build"
    ):
        run_benchmark()


@pytest.mark.parametrize("size", TEMPORARY_SIZES)
@pytest.mark.parametrize("name", TEMPORARY_CASES)
def test_temporary_array_workload_fixtures(name, size):
    native = _supplemental_case(name, size, qa)
    numpy = _supplemental_case(name, size, np)
    actual, expected = native(), numpy()
    np.testing.assert_allclose(actual, expected, rtol=0, atol=1e-12)
    assert actual.shape == expected.shape
    assert np.asarray(actual).dtype == expected.dtype
    if TEMPORARY_CASES[name][2]:
        assert native() is actual
        assert numpy() is expected
    else:
        assert native() is not actual


@pytest.mark.parametrize("size", (512, 35937))
@pytest.mark.parametrize("name", BROADCAST_WORKLOAD_CASES)
def test_column_row_workload_fixtures(name, size):
    native = _supplemental_case(name, size, qa)
    numpy = _supplemental_case(name, size, np)
    actual, expected = native(), numpy()
    np.testing.assert_array_equal(actual, expected)
    if BROADCAST_WORKLOAD_CASES[name][3]:
        assert native() is actual
        assert numpy() is expected
    else:
        assert native() is not actual


def test_required_workload_benchmarks_detect_missing_comparisons():
    cases = (
        (TEMPORARY_CASES, TEMPORARY_SIZES),
        (BROADCAST_WORKLOAD_CASES, (512, 35937)),
    )
    keys = [
        _workload_benchmark_key(name, size)
        for family, sizes in cases
        for name in family
        for size in sizes
    ]
    assert len(keys) == len(set(keys))
    assert all(name in SUPPLEMENTAL_CASES for family, _ in cases for name in family)
    groups = {key: {"numpy": 100.0, "nvarray": 50.0} for key in keys}
    _require_workload_benchmarks(groups)
    groups[keys[-1]].pop("nvarray")
    with pytest.raises(ValueError, match="Missing workload comparison"):
        _require_workload_benchmarks(groups)


def test_regression_report_flags_slowdown_even_above_numpy_target(tmp_path):
    target_reports = import_module("AI Files.tools.benchmark_targets")
    header = "# nvarray full benchmark (aarch64, linux)\n\n**Run started** today on **fluffy**\n"
    before = tmp_path / "before.md"
    after = tmp_path / "after.md"
    before.write_text(
        header + "| add | vector | 300 | 100 | 3× faster |\n"
        "| multiply | vector | 300 | 100 | 3× faster |\n",
        encoding="utf-8"
    )
    after.write_text(
        header + "| add | vector | 300 | 150 | 2× faster |\n"
        "| divide | vector | 300 | 100 | 3× faster |\n",
        encoding="utf-8"
    )
    result = target_reports.regression_report((before,), (after,))
    assert "1/1 shared cases" in result
    assert "| add | vector | 100.0 | 150.0 | +50.0% | +0.0% | 2.000× |" in result
    assert "Missing comparisons (1)" in result and "multiply (vector)" in result
    assert "New comparisons (1)" in result and "divide (vector)" in result


@pytest.mark.parametrize("project_chart", [False, True])
def test_target_report_prefers_matching_comparison_csv(
    tmp_path, monkeypatch, project_chart
):
    import csv

    target_reports = import_module("AI Files.tools.benchmark_targets")
    monkeypatch.setattr(target_reports, "ROOT", tmp_path)
    if project_chart:
        report = tmp_path / "benchmarks" / "CURRENT_BENCHMARK_example.md"
        csv_path = (
            tmp_path / "AI Files" / "benchmarks" / "CURRENT_BENCHMARK_example.csv"
        )
        report.parent.mkdir()
        csv_path.parent.mkdir(parents=True)
    else:
        report = tmp_path / "benchmark.md"
        csv_path = report.with_suffix(".csv")
    assert target_reports.comparison_path(report) == csv_path
    header = "# nvarray full benchmark (aarch64, linux)"
    details = "**Run started** today on **fluffy**"
    report.write_text(
        f"{header}\n\n{details}\n\n| add | 3 elements | 120.0 | 100.0 | 1.2× faster |\n",
        encoding="utf-8",
    )
    record = dict(
        operation="add",
        inputs="3 elements",
        numpy_ns=119.951,
        nvarray_ns=100.049,
        report_header=header,
        run_details=details,
        math_mode="scalar default",
    )
    with csv_path.open("w", newline="", encoding="utf-8") as handle:
        writer = csv.DictWriter(handle, fieldnames=list(record))
        writer.writeheader()
        writer.writerow(record)
    assert list(target_reports.rows(report)) == [
        ("add", "3 elements", 119.951, 100.049)
    ]
    assert "0/1 comparisons" in target_reports.report(report)
    assert target_reports.report(report) == target_reports.report(csv_path)
    report.write_text(
        report.read_text().replace("today", "yesterday"), encoding="utf-8"
    )
    assert list(target_reports.rows(report)) == [("add", "3 elements", 120.0, 100.0)]


def test_triage_groups_below_two_and_applies_ignore_list(tmp_path):
    target_reports = import_module("AI Files.tools.benchmark_targets")
    source = tmp_path / "benchmarks.md"
    source.write_text(
        "# Native benchmark\n\nTranscendental math: **scalar default**\n\n"
        "| empty | 3 elements | 150 | 100 | 1.50× faster |\n"
        "| nvarray | 3 elements | 150 | 100 | 1.50× faster |\n"
        "| Array protocol: len | 3 elements | 100 | 100 | same speed |\n"
        "| Array protocol: pickle | 3 elements | 150 | 100 | 1.50× faster |\n"
        "| Array protocol: unpickle | 3 elements | 150 | 100 | 1.50× faster |\n"
        "| Array method: astype | 3 elements | 150 | 100 | 1.50× faster |\n"
        "| Arguments: astype copy | 3 elements | 150 | 100 | 1.50× faster |\n"
        "| 2D sin finite-domain | reversed float64 | 150 | 100 | 1.50× faster |\n"
        "| 2D power with broadcast output | int64/int64 | 150 | 100 | 1.50× faster |\n"
        "| Output reuse: sqrt | column-major input and output | 150 | 100 | 1.50× faster |\n"
        "| Column-major output: add | float64 | 200 | 100 | 2.00× faster |\n",
        encoding="utf-8",
    )
    result = target_reports.triage_report(source)
    assert "3 cases to review out of 10 below the cutoff" in result
    assert "## Broadcast elementwise" in result
    assert "## Column-major elementwise" in result
    assert "sin finite-domain" not in result
    assert "Array protocol: pickle" not in result
    assert "Array protocol: unpickle" in result
    assert "astype" not in result
    assert "Column-major output: add" not in result


@pytest.mark.parametrize(
    "platform, expected_misses",
    [
        ("amd64, windows", 1),
        ("arm64, windows", 0),
        ("x86_64, linux", 0),
    ],
)
def test_target_report_uses_transcendental_threshold_for_measured_platform(
    tmp_path, platform, expected_misses
):
    target_reports = import_module("AI Files.tools.benchmark_targets")
    operations = [
        ("Output reuse: cos", "512 × 3, float64"),
        ("2D log1p finite-domain", "48 × 64, float64, contiguous"),
        ("sin out", "512 elements"),
        ("2D power with broadcast output", "8 × 3, float64/int64, contiguous"),
        ("2D power with broadcast output", "8 × 3, int64/int64, contiguous"),
        ("logical not", "512 elements"),
    ]
    rows = [
        f"| {name} | {inputs} | 122 | 100 | 1.22× faster |"
        for name, inputs in operations
    ]
    rows[0] = rows[0].replace("cos |", "cos **Below 2.0×** |")
    rows.append("| Output reuse: sin | 16 × 3, float64 | 200 | 100 | 2.00× faster |")
    source = tmp_path / "benchmark.md"
    source.write_text(
        f"# nvarray full benchmark ({platform})\n" + "\n".join(rows), encoding="utf-8"
    )
    for report in (
        target_reports.report(source),
        target_reports.report(source, repeats=(source, source)),
    ):
        assert (
            f"{len(rows) - expected_misses - 4}/{len(rows)} comparisons meet their target"
            in report
        )
        assert report.count("| ≥1.25× faster |") == expected_misses
        assert report.count("| ≥2.0× faster |") == 4


_UNARY = (
    "abs",
    "absolute",
    "arccos",
    "bitwise_invert",
    "bitwise_not",
    "ceil",
    "cos",
    "deg2rad",
    "degrees",
    "floor",
    "invert",
    "logical_not",
    "negative",
    "positive",
    "rad2deg",
    "radians",
    "round",
    "sign",
    "sin",
    "sqrt",
    "tan",
)
_BINARY = (
    "add",
    "arctan2",
    "bitwise_and",
    "bitwise_or",
    "bitwise_xor",
    "divide",
    "divmod",
    "equal",
    "floor_divide",
    "greater",
    "greater_equal",
    "hypot",
    "left_shift",
    "less",
    "less_equal",
    "logical_and",
    "logical_or",
    "logical_xor",
    "maximum",
    "minimum",
    "mod",
    "multiply",
    "not_equal",
    "pow",
    "power",
    "remainder",
    "right_shift",
    "subtract",
    "true_divide",
)
_OTHER = (
    "all",
    "amax",
    "amin",
    "arange",
    "argwhere",
    "array",
    "clip",
    "cross",
    "distance",
    "dot",
    "empty",
    "hstack",
    "ix_",
    "linalg.norm",
    "linspace",
    "matmul",
    "normalize",
    "ones",
    "nvarray",
    "result_type",
    "squared_distance",
    "squared_length",
    "stack",
    "sum",
    "unique",
    "where",
    "zeros",
    "zeros_like",
    "cumprod",
)
_METHODS = (
    "all",
    "astype",
    "copy",
    "max",
    "min",
    "ravel",
    "reshape",
    "sum",
    "tobytes",
    "tolist",
    "flatten",
)
_INTEGER = {
    "bitwise_invert",
    "bitwise_not",
    "invert",
    "bitwise_and",
    "bitwise_or",
    "bitwise_xor",
    "left_shift",
    "right_shift",
    "operator.xor",
    "operator.left_shift",
    "operator.right_shift",
    "operator.floordiv",
    "operator.divmod",
}
_OPERATORS = (
    "operator.floordiv",
    "operator.xor",
    "operator.left_shift",
    "operator.right_shift",
    "operator.divmod",
)
_LIN_VECTOR = {
    "abs": "abs",
    "absolute": "abs",
    "negative": "neg",
    "positive": "pos",
    "add": "add",
    "subtract": "sub",
    "multiply": "mul",
    "divide": "div",
    "true_divide": "div",
    "cross": "cross",
    "distance": "distance",
    "dot": "dot",
    "linalg.norm": "length",
    "matmul": "dot",
    "normalize": "normalize",
    "squared_distance": "squaredDistance",
    "squared_length": "squaredLength",
}
_LIN_UNARY = {
    "abs",
    "absolute",
    "negative",
    "positive",
    "linalg.norm",
    "normalize",
    "squared_length",
}


def _numpy_squared_distance(a, b):
    difference = b - a
    return np.dot(difference, difference)


def _cases():
    for name in (*_UNARY, *_BINARY, *_OTHER):
        for size in (3, 1024):
            backends = (
                ("numpy", "lin_math", "nvarray")
                if size == 3 and name in _LIN_VECTOR
                else ("numpy", "nvarray")
            )
            for backend in backends:
                yield pytest.param(name, size, backend, id=f"{backend}-{name}-{size}")
    for name in _OPERATORS:
        for size in (3, 1024):
            for backend in ("numpy", "nvarray"):
                yield pytest.param(name, size, backend, id=f"{backend}-{name}-{size}")
    for name in _METHODS:
        for size in (3, 1024):
            for backend in ("numpy", "nvarray"):
                yield pytest.param(
                    f"method.{name}",
                    size,
                    backend,
                    id=f"{backend}-method.{name}-{size}",
                )
    for name in ("linalg.det", "determinant", "coplanar"):
        for size in (3, 1024):
            backends = (
                ("numpy", "lin_math", "nvarray")
                if size == 3 and name != "coplanar"
                else (
                    ("lin_math", "nvarray")
                    if name == "coplanar"
                    else ("numpy", "nvarray")
                )
            )
            for backend in backends:
                yield pytest.param(name, size, backend, id=f"{backend}-{name}-{size}")


def _arguments(name, size, backend):
    if backend == "lin_math" and name in _LIN_VECTOR:
        value = (
            (3.0, 4.0, 5.0)
            if name == "cross"
            else tuple((i % 19 + 1) / 20 for i in range(size))
        )
        other_value = (
            (-2.0, 1.0, 6.0)
            if name == "cross"
            else tuple((i % 23 + 3) / 17 for i in range(size))
        )
        if name in _LIN_UNARY:
            args = (value,)
        elif name in ("distance", "squared_distance"):
            args = (value, other_value)
        else:
            args = (value, other_value)
        return getattr(Vec3, _LIN_VECTOR[name]), args, {}
    module = qa if backend == "nvarray" else np
    data = np.array([(i % 19 + 1) / 20 for i in range(size)], dtype=float)
    other_data = np.array([(i % 23 + 3) / 17 for i in range(size)], dtype=float)
    if name == "method.astype":
        data = np.array([(0.25, 2.5, -3.75)[i % 3] for i in range(size)])
    if name in ("floor", "ceil", "round", "sign", "logical_not"):
        data = np.array([(-1.6, 0.0, 1.3)[i % 3] for i in range(size)])
    if name == "argwhere":
        data[::2] = 0
    if name in ("equal", "not_equal", "less", "less_equal", "greater", "greater_equal"):
        data = np.array([(0.1, 0.2, 0.3)[i % 3] for i in range(size)])
        other_data = np.array([(0.2, 0.2, 0.1)[i % 3] for i in range(size)])
    if name in _INTEGER:
        data = np.arange(size, dtype=np.int64) % 7 + 1
        other_data = (np.arange(size, dtype=np.int64) + 2) % 3 + 1
    value = qa.array(data.tolist()) if backend == "nvarray" else data
    other = qa.array(other_data.tolist()) if backend == "nvarray" else other_data

    if name.startswith("method."):
        method = name.removeprefix("method.")
        args = (
            (int,) if method == "astype" else ((1, size) if method == "reshape" else ())
        )
        return operator.methodcaller(method, *args), (value,), {}
    if name.startswith("operator."):
        operation = {
            "operator.floordiv": operator.floordiv,
            "operator.xor": operator.xor,
            "operator.left_shift": operator.lshift,
            "operator.right_shift": operator.rshift,
            "operator.divmod": divmod,
        }[name]
        return operation, (value, other), {}
    if name in _UNARY:
        return getattr(module, name), (value,), {}
    if name in ("logical_and", "logical_or", "logical_xor"):
        left = [float(i % 4 in (1, 2)) for i in range(size)]
        right = [float(i % 4 in (1, 3)) for i in range(size)]
        return getattr(module, name), (module.array(left), module.array(right)), {}
    if name in _BINARY:
        return getattr(module, name), (value, other), {}
    if name in ("array",):
        return module.array, (data.tolist(),), {}
    if name == "nvarray":
        return (qa.nvarray if backend == "nvarray" else np.zeros), (size,), {}
    if name in ("zeros", "ones", "empty"):
        return getattr(module, name), (size,), {}
    if name == "arange":
        return module.arange, (size,), {}
    if name == "linspace":
        return module.linspace, (0.05, 0.95, size), {}
    if name == "result_type":
        return module.result_type, (value, int), {}
    if name in ("dot", "matmul"):
        return getattr(module, name), (value, other), {}
    if name == "cross":
        left_vectors = (
            np.array([3.0, 4.0, 5.0])
            if size == 3
            else np.tile([3.0, 4.0, 5.0], (size, 1))
        )
        right_vectors = (
            np.array([-2.0, 1.0, 6.0])
            if size == 3
            else np.tile([-2.0, 1.0, 6.0], (size, 1))
        )
        left = qa.array(left_vectors.tolist()) if backend == "nvarray" else left_vectors
        right = (
            qa.array(right_vectors.tolist()) if backend == "nvarray" else right_vectors
        )
        return module.cross, (left, right), {}
    if name in ("stack", "hstack"):
        return getattr(module, name), ((value, other),), {}
    if name == "ix_":
        indices = qa.arange(size) if backend == "nvarray" else np.arange(size)
        other_indices = (
            qa.arange(size // 2 + 1)
            if backend == "nvarray"
            else np.arange(size // 2 + 1)
        )
        return module.ix_, (indices, other_indices), {}
    if name == "where":
        return module.where, (value > 0.1, value, -1.0), {}
    if name == "clip":
        return module.clip, (value, 0.25, 0.75), {}
    if name == "linalg.norm":
        return module.linalg.norm, (value,), {}
    if name == "distance":
        operation = (
            qa.distance if backend == "nvarray" else lambda a, b: np.linalg.norm(b - a)
        )
        return operation, (value, other), {}
    if name == "squared_distance":
        operation = (
            qa.squared_distance if backend == "nvarray" else _numpy_squared_distance
        )
        return operation, (value, other), {}
    if name == "squared_length":
        operation = (
            qa.squared_length if backend == "nvarray" else lambda a: np.dot(a, a)
        )
        return operation, (value,), {}
    if name == "normalize":
        operation = (
            qa.normalize if backend == "nvarray" else lambda a: a / np.linalg.norm(a)
        )
        return operation, (value,), {}
    if name in ("linalg.det", "determinant"):
        side = 3 if size == 3 else 32
        matrix = np.eye(side) * 2
        matrix[0, 1] = 0.5
        if backend == "lin_math":
            return Mat3.determinant, (tuple(map(tuple, matrix.tolist())),), {}
        if backend == "nvarray":
            operation = qa.linalg.det if name == "linalg.det" else qa.determinant
            return operation, (qa.array(matrix.tolist()),), {}
        return np.linalg.det, (matrix,), {}
    if name == "coplanar":
        points = [(0.0, 0.0, 0.0), (1.0, 0.0, 0.0), (0.0, 1.0, 0.0)]
        points += [
            (float(i), float(i % 11), 0.0) for i in range(1 if size == 3 else size - 3)
        ]
        if size != 3:
            points[-1] = (points[-1][0], points[-1][1], 1.0)
        return (
            (qa.coplanar, (qa.array(points),), {})
            if backend == "nvarray"
            else (Geom.coplanar, (points,), {})
        )
    return getattr(module, name), (value,), {}


def _as_numpy(value):
    if isinstance(value, tuple):
        return tuple(_as_numpy(item) for item in value)
    if hasattr(value, "tolist"):
        return value.tolist()
    return value


def test_small_benchmark_inputs_exercise_distinct_results():
    def result(name):
        operation, args, kwargs = _arguments(name, 3, "numpy")
        return np.asarray(operation(*args, **kwargs))

    converted = result("method.astype")
    assert np.any(converted < 0) and np.any(converted == 0) and np.any(converted > 0)
    for name in ("logical_and", "logical_or", "logical_xor"):
        values = result(name)
        assert np.any(values) and not np.all(values)
    assert np.any(result("operator.xor") != 0)


def test_benchmark_inventory_covers_public_native_callables():
    names = (
        set(SUPPLEMENTAL_CASES)
        | set(VECTOR_MATH_SETTINGS)
        | {case.values[0] for case in _cases()}
    )
    covered = {id(getattr(qa, name)) for name in names if hasattr(qa, name)}
    missing = []
    for name in qa.__all__:
        value = getattr(qa, name)
        if (
            callable(value)
            and getattr(value, "__module__", "").startswith("nvarray")
            and id(value) not in covered
        ):
            missing.append(name)
    assert not missing, missing


@pytest.mark.parametrize("size", [3, 1024])
@pytest.mark.parametrize(
    "name",
    [
        "isnan",
        "isinf",
        "isfinite",
        "signbit",
        "isneginf",
        "isposinf",
        "isclose",
        "allclose",
        "array_equal",
        "array_equiv",
    ],
)
def test_supplemental_benchmark_fixtures_exercise_results(name, size):
    actual = _supplemental_case(name, size, qa)()
    expected = _supplemental_case(name, size, np)()
    np.testing.assert_array_equal(_as_numpy(actual), expected)
    if name in ("allclose", "array_equal", "array_equiv"):
        assert not expected
    else:
        assert np.any(expected) and not np.all(expected)


@pytest.mark.parametrize(("name", "size", "backend"), list(_cases()))
def test_full_operation_benchmark(benchmark, name, size, backend):
    operation, args, kwargs = _arguments(name, size, backend)
    result = benchmark(operation, *args, **kwargs)
    reference_backend = "lin_math" if name == "coplanar" else "numpy"
    reference, reference_args, reference_kwargs = _arguments(
        name, size, reference_backend
    )
    expected = reference(*reference_args, **reference_kwargs)
    if name == "empty":
        assert result.shape == expected.shape
        assert np.dtype(result.dtype) == expected.dtype
    elif name == "method.tobytes":
        assert result == expected
    elif name == "result_type":
        assert np.dtype(result) == expected
    elif name == "ix_":
        assert len(result) == len(expected)
        for actual, ref in zip(result, expected):
            np.testing.assert_array_equal(_as_numpy(actual), _as_numpy(ref))
    else:
        np.testing.assert_allclose(
            _as_numpy(result), _as_numpy(expected), rtol=1e-12, atol=1e-12
        )


@pytest.mark.parametrize("backend", ["numpy", "nvarray"])
@pytest.mark.parametrize("size", [3, 1024])
@pytest.mark.parametrize(
    ("name", "operation", "unary"),
    [
        *(
            (name, None, False)
            for name in (
                "add",
                "subtract",
                "multiply",
                "divide",
                "true_divide",
                "floor_divide",
                "mod",
                "remainder",
                "power",
                "pow",
                "divmod",
                "equal",
                "not_equal",
                "less",
                "less_equal",
                "greater",
                "greater_equal",
                "minimum",
                "maximum",
            )
        ),
        *((name, None, True) for name in ("negative", "positive", "abs", "absolute")),
        ("operator.add", operator.add, False),
        ("operator.subtract", operator.sub, False),
        ("operator.multiply", operator.mul, False),
        ("operator.true_divide", operator.truediv, False),
        ("operator.remainder", operator.mod, False),
        ("operator.power", operator.pow, False),
        ("operator.bitwise_and", operator.and_, False),
        ("operator.bitwise_or", operator.or_, False),
        ("operator.less", operator.lt, False),
        ("operator.less_equal", operator.le, False),
        ("operator.equal", operator.eq, False),
        ("operator.not_equal", operator.ne, False),
        ("operator.greater", operator.gt, False),
        ("operator.greater_equal", operator.ge, False),
        ("operator.matmul", operator.matmul, False),
        ("operator.negative", operator.neg, True),
        ("operator.positive", operator.pos, True),
        ("operator.absolute", operator.abs, True),
        ("operator.invert", operator.invert, True),
    ],
)
def test_integer_operator_benchmark(benchmark, backend, size, name, operation, unary):
    data = np.arange(size, dtype=np.int64) % 7 + 1
    other_data = (np.arange(size, dtype=np.int64) + 2) % 3 + 1
    if name.removeprefix("operator.") in (
        "equal",
        "not_equal",
        "less",
        "less_equal",
        "greater",
        "greater_equal",
    ):
        data = np.resize(np.array([1, 2, 3], dtype=np.int64), size)
        other_data = np.resize(np.array([2, 2, 1], dtype=np.int64), size)
    module = qa if backend == "nvarray" else np
    value = qa.array(data.tolist(), dtype=int) if backend == "nvarray" else data
    other = (
        qa.array(other_data.tolist(), dtype=int) if backend == "nvarray" else other_data
    )
    args = (value,) if unary else (value, other)
    expected_args = (data,) if unary else (data, other_data)
    result = benchmark(operation or getattr(module, name), *args)
    expected = (operation or getattr(np, name))(*expected_args)
    np.testing.assert_array_equal(_as_numpy(result), _as_numpy(expected))
    results = result if isinstance(result, tuple) else (result,)
    references = expected if isinstance(expected, tuple) else (expected,)
    for actual, reference in zip(results, references):
        actual_dtype = (
            actual.dtype if hasattr(actual, "dtype") else np.asarray(actual).dtype
        )
        assert np.dtype(actual_dtype) == np.asarray(reference).dtype


@pytest.mark.parametrize("backend", ["numpy", "nvarray"])
@pytest.mark.parametrize("size", [3, 1024])
@pytest.mark.parametrize(
    ("name", "operation"),
    [
        ("inplace.add", operator.iadd),
        ("inplace.subtract", operator.isub),
        ("inplace.multiply", operator.imul),
        ("inplace.true_divide", operator.itruediv),
        ("inplace.floor_divide", operator.ifloordiv),
        ("inplace.mod", operator.imod),
        ("inplace.power", operator.ipow),
        ("inplace.bitwise_and", operator.iand),
        ("inplace.bitwise_or", operator.ior),
        ("inplace.bitwise_xor", operator.ixor),
        ("inplace.left_shift", operator.ilshift),
        ("inplace.right_shift", operator.irshift),
    ],
)
def test_inplace_new_operator_benchmark(benchmark, backend, size, name, operation):
    dtype = np.float64 if name == "inplace.true_divide" else np.int64
    data = (np.arange(size, dtype=np.int64) % 7 + 1).astype(dtype)
    original = qa.array(data.tolist()) if backend == "nvarray" else data

    def apply(value):
        return operation(value, 2)

    result = benchmark.pedantic(
        apply,
        setup=lambda: ((original.copy(),), {}),
        rounds=30,
        warmup_rounds=2,
    )
    expected = data.copy()
    operation(expected, 2)
    np.testing.assert_array_equal(_as_numpy(result), expected)


@pytest.mark.parametrize(
    "label",
    [
        "2D divide with broadcast output",
        "Output reuse: divide",
        "Arguments: divmod partial out",
        "Arguments: add casting unsafe",
        "mean method: axis=(0,2), dtype=float64, out",
        "sin out",
    ],
)
def test_output_target_uses_destination_mode(label):
    targets = import_module("AI Files.tools.benchmark_targets")
    assert targets.target(label, "512 elements")[0] == 2.0
    assert targets.target("Column-major output: divide", "512 elements")[0] == 1.2
    assert targets.target("2D divide with broadcast row", "512 elements")[0] == 1.2


def test_benchmark_output_mode_matches_actual_arguments():
    from benchmarks.full_benchmark import (
        AUDIT_BROADCAST_CASES,
        OPTION_CASES,
        _option_benchmark_key,
        has_output,
        target_reports,
    )
    from tests.test_benchmark import _new_option_arguments
    from tests.test_public_arguments import CASES as ARGUMENT_CASES, argument_case

    for case in OPTION_CASES:
        _, _, options = _new_option_arguments(case, 8, "numpy")
        label, _, _ = _option_benchmark_key(case, 8)
        assert target_reports.is_output_reuse(label) == has_output(options), case
    for case in ARGUMENT_CASES:
        _, _, options = argument_case(case, 8, "numpy")
        assert target_reports.is_output_reuse(f"Arguments: {case}") == has_output(
            options
        ), case
    for case, (_, _, reuse) in AUDIT_BROADCAST_CASES.items():
        for backend in (np, qa):
            assert (
                getattr(_supplemental_case(case, 512, backend), "output_reuse", False)
                == reuse
            )
    assert has_output({"out": (None, np.empty(1))})
    assert not has_output({"out": (None, None)})


def test_width_transition_review_includes_fast_cases(tmp_path):
    import csv

    from benchmarks.vectorization_audit import broadcast_cases, width_transition_review

    cases = set(broadcast_cases(widths=[7, 13], row_counts=[100]))
    assert ("add", 100, 7, "column-row", "allocate") in cases
    assert ("minimum", 100, 13, "irregular-matrix-row", "reuse") in cases
    assert {case[1:3] for case in cases} == {(100, 7), (100, 13)}
    source = tmp_path / "sweep.csv"
    source.write_text(
        "operation,rows,width,layout,mode,numpy_ns,native_ns,ratio\n"
        "add,100,4,column-row,reuse,4000,400,10\n"
        "add,100,8,column-row,reuse,6400,1600,4\n"
        "multiply,100,4,column-row,reuse,800,400,2\n"
        "multiply,100,8,column-row,reuse,1600,800,2\n"
    )
    destination = tmp_path / "review.csv"
    width_transition_review(source, destination)
    with destination.open(newline="") as stream:
        records = list(csv.DictReader(stream))
    assert len(records) == 2
    assert records[0]["operation"] == "add"
    assert float(records[0]["native_cost_factor"]) == 2
    assert float(records[0]["later_ratio"]) == 4
    assert float(records[1]["native_cost_factor"]) == 1


def test_irregular_logical_sweep_preserves_truth_and_output():
    from benchmarks.vectorization_audit import irregular_logical_cases, fixture

    assert ("logical_xor", 35937, 17, "irregular-logical-column-row", "reuse") in set(
        irregular_logical_cases()
    )
    for layout in (
        "irregular-logical-column-row",
        "irregular-logical-reversed-matrix-row",
    ):
        expected = fixture(np, "logical_and", 512, 9, layout, "allocate")()
        native = fixture(qa, "logical_and", 512, 9, layout, "reuse")
        actual = native()
        assert native.output_reuse and native() is actual
        assert np.any(expected) and not np.all(expected)
        np.testing.assert_array_equal(actual, expected)


@pytest.mark.parametrize("name", ("minimum", "maximum"))
@pytest.mark.parametrize(
    "layout", ("irregular-reversed-matrix-row", "irregular-row-reversed-matrix")
)
def test_irregular_extrema_sweep_includes_stepped_output(name, layout):
    from benchmarks.vectorization_audit import broadcast_cases, fixture

    assert (name, 35937, 17, layout, "reuse") in set(broadcast_cases())
    expected = fixture(np, name, 512, 17, layout, "allocate")()
    native = fixture(qa, name, 512, 17, layout, "reuse")
    actual = native()
    assert native.output_reuse and native() is actual
    np.testing.assert_array_equal(actual, expected)
    assert np.asarray(actual).strides[-1] == 2 * expected.itemsize


@pytest.mark.parametrize("name", ["sum", "mean", "amin", "argmax", "all"])
@pytest.mark.parametrize("layout", ["packed", "columns", "stepped"])
def test_audit_reduction_sweep_pairs_allocation_with_reuse(name, layout):
    from benchmarks.vectorization_audit import cases, fixture

    assert (name, 4097, 3, layout, "axis1-reuse") in set(cases())
    for module in (np, qa):
        allocate = fixture(module, name, 33, 3, layout, "axis1")
        reuse = fixture(module, name, 33, 3, layout, "axis1-reuse")
        assert not allocate.output_reuse and reuse.output_reuse
        expected, output = allocate(), reuse()
        assert reuse() is output
        np.testing.assert_array_equal(expected, output)
