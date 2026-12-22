from __future__ import annotations

import os
from pathlib import Path
import subprocess
import sys
import tokenize

import pytest

pytest.importorskip("black", reason="optional Black wrapping tests require Black")

from .formatter import FormatError, _cython_tokens, _tokens
from .wrapping import wrap_bytes, wrap_source


ROOT = Path(__file__).resolve().parents[3]
CALL = "result=calculate(first_argument, second_argument, third_argument, fourth_argument)\n"


def test_wrap_call_and_tokens():
    output, report = wrap_source(CALL, line_length=50)
    assert report.wrapped == 1
    assert "calculate(\n" in output
    assert max(map(len, output.splitlines())) <= 50
    assert _cython_tokens(CALL) == _cython_tokens(output)
    assert wrap_source(output, line_length=50)[0] == output
    assert "fourth_argument,\n" not in output


@pytest.mark.parametrize("prefix", ["", "    "])
def test_wrap_in_cython_suite(prefix):
    source = ("cdef int f():\n" if prefix else "") + prefix + CALL
    output, report = wrap_source(source, line_length=50)
    assert report.wrapped == 1
    assert _cython_tokens(source) == _cython_tokens(output)
    assert wrap_source(output, line_length=50)[0] == output


@pytest.mark.parametrize(
    ("source", "reason"),
    [
        (CALL.rstrip("\n") + " # important\n", "comments"),
        ("# fmt: off\n" + CALL + "# fmt: on\n", "format-controlled"),
        ("cdef int my_function(int first_argument, int second_argument, int third_argument):\n    pass\n", "syntax"),
        ("result = first_argument + second_argument + third_argument + fourth_argument\n", "non-layout"),
        ("result = f'{first_argument}, {second_argument}, {third_argument}'\n", "interpolated"),
        ("result = '''first_argument,\nsecond_argument, third_argument, fourth_argument, fifth_argument'''\n", "multiline"),
        ("result = calculate(first_argument, \\\n    second_argument, third_argument, fourth_argument)\n", "explicit continuation"),
        ("result = calculate(first_argument, second_argument); other = third_argument\n", "semicolon"),
        ("# a long standalone comment which must not be wrapped or rewritten by Black\n", "standalone comment"),
    ],
)
def test_retains_and_reports_unsupported_long_constructs(source, reason):
    output, report = wrap_source(source, line_length=50)
    assert report.wrapped == 0
    assert any(reason in message for _, message in report.retained), report.retained
    assert _cython_tokens(source) == _cython_tokens(output)


def test_byte_newline_and_comment_preservation():
    source = b"# coding: latin-1\r\n# preserve \xe9\r\n" + CALL.replace("\n", "").encode() + b"\r\n# after\r\n"
    output, report = wrap_bytes(source, line_length=50)
    assert report.wrapped == 1
    assert b"\n" not in output.replace(b"\r\n", b"")
    assert b"# preserve \xe9\r\n" in output
    assert output.endswith(b"# after\r\n")
    assert wrap_bytes(output, line_length=50)[0] == output


def test_missing_final_newline():
    output, report = wrap_source(CALL.rstrip("\n"), line_length=50)
    assert report.wrapped == 1
    assert not output.endswith("\n")
    assert wrap_source(output, line_length=50)[0] == output


def test_invalid_source_never_outputs_partial_result():
    with pytest.raises(FormatError):
        wrap_source(CALL + "cdef broken ???\n", line_length=50)


def test_full_file_guard_rejects_corrupt_backend(monkeypatch):
    from . import wrapping
    monkeypatch.setattr(wrapping, "_black_statement", lambda *args: "result = injected_name\n")
    with pytest.raises(FormatError, match="full-file Cython tokens"):
        wrap_source(CALL, line_length=50)


def test_all_real_files_wrap_idempotently_without_modifying_sources():
    paths = sorted(p for p in (ROOT / "nvarray").iterdir() if p.suffix in {".pxi", ".pyx"})
    assert paths
    for path in paths:
        original = path.read_bytes()
        output, report = wrap_bytes(original, path.suffix)
        assert wrap_bytes(output, path.suffix)[0] == output, path
        if output != original:
            assert report.wrapped > 0
        # Comment token spelling/order is preserved independently of Cython's lexer.
        comments = lambda data: [t.string for t in _tokens(data.decode()) if t.type == tokenize.COMMENT]
        assert comments(original) == comments(output), path
        assert path.read_bytes() == original


@pytest.mark.parametrize("filename", ["_array.pxi", "_binary_math.pxi", "_search.pxi"])
def test_long_call_wraps_in_real_source(filename):
    original = (ROOT / "nvarray" / filename).read_bytes()
    newline = b"\r\n" if b"\r\n" in original else b"\n"
    call = b"probe_result = calculate(first_argument, second_argument, third_argument, fourth_argument, fifth_argument)"
    source = original + newline + call + newline
    result, report = wrap_bytes(source, ".pxi")
    assert report.wrapped > 0
    assert b"probe_result = calculate(" + newline in result
    assert wrap_bytes(result, ".pxi")[0] == result


def test_cli_wrap_preview_check_and_write(tmp_path):
    path = tmp_path / "demo.pyx"
    path.write_text(CALL)
    def cli(*args):
        return subprocess.run(
            [sys.executable, "-m", "AI Files.tools.cython_format", "--wrap", "--line-length", "50", *args, str(path)],
            cwd=ROOT, capture_output=True, text=True,
        )
    preview = cli()
    assert preview.returncode == 0
    assert "+result = calculate(" in preview.stdout
    assert "wrapped 1" in preview.stderr
    assert path.read_text() == CALL
    assert cli("--check").returncode == 1
    assert cli("--write").returncode == 0
    assert cli("--check").returncode == 0


def test_real_project_cython_semantic_analysis_before_after(tmp_path):
    for name in ("original", "wrapped"):
        directory = tmp_path / name
        directory.mkdir()
        for path in (ROOT / "nvarray").iterdir():
            if path.suffix not in {".pyx", ".pxi"}:
                continue
            original = path.read_bytes()
            content = original if name == "original" else wrap_bytes(original, path.suffix)[0]
            (directory / path.name).write_bytes(content)
        result = subprocess.run(
            [sys.executable, "-m", "cython", "--cplus", "-3",
             "-X", "boundscheck=False", "-X", "wraparound=False",
             "-o", str(directory / "_core.cpp"), str(directory / "_core.pyx")],
            cwd=ROOT, env=dict(os.environ, TMPDIR=str(tmp_path)),
            capture_output=True, text=True,
        )
        assert result.returncode == 0, result.stderr
        assert (directory / "_core.cpp").stat().st_size > 0


def test_compiled_before_after_wrapping(tmp_path):
    source = (
        "# cython: language_level=3\n"
        "cdef int calculate(int first_argument, int second_argument, int third_argument, int fourth_argument):\n"
        "    return first_argument + second_argument + third_argument + fourth_argument\n"
        "def check(int first_argument=1, int second_argument=2, int third_argument=3, int fourth_argument=4):\n"
        "    # retain this comment exactly\n"
        "    cdef int result\n"
        "    " + CALL +
        "    return result, f'{result=}'\n"
    )
    output, report = wrap_source(source, line_length=50)
    assert report.wrapped == 1
    assert report.retained  # Typed function headers are explicitly reported.
    for name, text in [("before_wrap", source), ("after_wrap", output)]:
        (tmp_path / f"{name}.pyx").write_text(text)
    (tmp_path / "setup.py").write_text(
        "from setuptools import setup, Extension\n"
        "from Cython.Build import cythonize\n"
        "setup(ext_modules=cythonize([Extension('before_wrap', ['before_wrap.pyx']), "
        "Extension('after_wrap', ['after_wrap.pyx'])], quiet=True))\n"
    )
    env = dict(os.environ, TMPDIR=str(tmp_path))
    subprocess.run(
        [sys.executable, "setup.py", "build_ext", "--inplace"],
        cwd=tmp_path, env=env, check=True, capture_output=True, text=True,
    )
    subprocess.run(
        [sys.executable, "-c",
         "import before_wrap as b, after_wrap as a; "
         "assert b.check() == a.check() == (10, 'result=10'); "
         "assert b.check(-1, 7, -4, 10) == a.check(-1, 7, -4, 10)"],
        cwd=tmp_path, env=env, check=True, capture_output=True, text=True,
    )
