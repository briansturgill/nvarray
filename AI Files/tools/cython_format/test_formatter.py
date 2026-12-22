from __future__ import annotations

import os
from pathlib import Path
import subprocess
import sys

import pytest

from .formatter import FormatError, format_bytes, format_source


ROOT = Path(__file__).resolve().parents[3]


@pytest.mark.parametrize(
    ("source", "expected"),
    [
        ("cdef int x=1\n", "cdef int x = 1\n"),
        ("cdef int* p=&x\n", "cdef int* p = &x\n"),
        ("cpdef int f(int x=1,int y=2):\n    return x==y\n",
         "cpdef int f(int x=1, int y=2):\n    return x == y\n"),
        ("cdef int[:,::1] view\n", "cdef int[:, ::1] view\n"),
        ("ctypedef fused number:\n    int\n    double\n", "ctypedef fused number:\n    int\n    double\n"),
        ("def f(a=1,b=2):\n    return {'x':a,'y':b}\n",
         "def f(a=1, b=2):\n    return {'x':a, 'y':b}\n"),
        ("x=f'{value = }'\n", "x = f'{value = }'\n"),
        ("x = b'a=b, c' # keep = and ,\n", "x = b'a=b, c' # keep = and ,\n"),
        ("x=(1,\\\n   2)\n", "x = (1,\\\n   2)\n"),
        ("# cython: boundscheck=False\ncdef int x=1 # important\n",
         "# cython: boundscheck=False\ncdef int x = 1 # important\n"),
        ("cdef extern from *:\n    '''a=b, c'''\n    int f(int x,int y)\n",
         "cdef extern from *:\n    '''a=b, c'''\n    int f(int x, int y)\n"),
        ("# fmt: off\nx=1\ny=2\n# fmt: on\nz=3\n",
         "# fmt: off\nx=1\ny=2\n# fmt: on\nz = 3\n"),
        ("# fmt: off # reason\nx=1\n# fmt: on\ny=2 # noqa; fmt: skip\nz=3\n",
         "# fmt: off # reason\nx=1\n# fmt: on\ny=2 # noqa; fmt: skip\nz = 3\n"),
        ("# yapf: disable\nx=1\n# yapf: enable\ny=2\n",
         "# yapf: disable\nx=1\n# yapf: enable\ny = 2\n"),
        ("x=(1,\n   2) # fmt: skip\ny=3\n", "x=(1,\n   2) # fmt: skip\ny = 3\n"),
        ("x=1", "x = 1"),
        ("", ""),
    ],
)
def test_format_and_idempotence(source, expected):
    assert format_source(source) == expected
    assert format_source(expected) == expected


def test_includes_are_preserved_and_not_opened():
    source = 'include "missing.pxi"  # directive\ncdef int x=1\n'
    assert format_source(source) == 'include "missing.pxi"  # directive\ncdef int x = 1\n'


@pytest.mark.parametrize(
    "source",
    [
        'include ("x.pxi")\n',
        'include "x.pxi"; x=1\n',
        "DEF x = 1\n",
        "IF True:\n    x=1\n",
        "# fmt: off\nx=1\n",
        "# fmt: on\nx=1\n",
        "# fmt: off\n# fmt: off\n",
        "# fmt: off; fmt: on\n",
        "# autopep8: off\nx=1\n",
        "x=1 # fmt: off\n",
        "x = (\n  # fmt: off\n  1)\n",
        "def broken(:\n    pass\n",
        "x=1\r\ny=2\n",
        "x=1\ry=2\r",
    ],
)
def test_rejects_unsupported_or_invalid_sources(source):
    with pytest.raises(FormatError):
        format_source(source)


def test_pxd_declarations():
    src = "cdef extern from 'test.h':\n    int f(int x,int y)\n"
    assert format_source(src, ".pxd") == "cdef extern from 'test.h':\n    int f(int x, int y)\n"


@pytest.mark.parametrize(
    ("source", "expected"),
    [
        (b"x=1\r\ny=2\r\n", b"x = 1\r\ny = 2\r\n"),
        (b"\xef\xbb\xbfx=1\n", b"\xef\xbb\xbfx = 1\n"),
        (b"# coding: latin-1\ns='\xe9'\n", b"# coding: latin-1\ns = '\xe9'\n"),
        (b"x=1", b"x = 1"),
    ],
)
def test_encodings_and_newlines(source, expected):
    assert format_bytes(source) == expected
    assert format_bytes(expected) == expected


def test_fstring_and_multiline_string_contents_are_unchanged():
    source = 'a=f"{x=},{y!r:>3}"\nb="""hello,\nx=2\n"""\nc=f"{f\'{x=}\'}"\n'
    assert format_source(source) == 'a = f"{x=},{y!r:>3}"\nb = """hello,\nx=2\n"""\nc = f"{f\'{x=}\'}"\n'


def run_cli(*args):
    return subprocess.run(
        [sys.executable, "-m", "AI Files.tools.cython_format", *map(str, args)],
        cwd=ROOT, capture_output=True, text=True,
    )


def test_cli_preview_check_write_and_idempotence(tmp_path):
    path = tmp_path / "demo.pyx"
    path.write_bytes(b"cdef int x=1\n")
    preview = run_cli(path)
    assert preview.returncode == 0
    assert "-cdef int x=1" in preview.stdout
    assert "+cdef int x = 1" in preview.stdout
    assert path.read_bytes() == b"cdef int x=1\n"
    assert run_cli("--check", tmp_path).returncode == 1
    assert run_cli("--write", path).returncode == 0
    assert path.read_bytes() == b"cdef int x = 1\n"
    assert run_cli("--check", path).returncode == 0


def test_cli_no_final_newline_diff_and_errors(tmp_path):
    path = tmp_path / "demo.pyx"
    path.write_bytes(b"x=1")
    preview = run_cli(path)
    assert "\\ No newline at end of file" in preview.stdout
    assert run_cli("--check", path, tmp_path / "missing.pyx").returncode == 2
    assert run_cli(tmp_path / "missing.pxi").returncode == 2
    assert run_cli(tmp_path / "unsupported.py").returncode == 2


def test_optional_black_missing_is_reported_without_writing(tmp_path):
    source = tmp_path / "source.pyx"
    source.write_text("x=1\n")
    # -S disables site packages; expose only the existing Cython distribution.
    import Cython
    dependencies = tmp_path / "dependencies"
    dependencies.mkdir()
    cython_package = Path(Cython.__file__).parent
    (dependencies / "Cython").symlink_to(cython_package, target_is_directory=True)
    (dependencies / "cython.py").symlink_to(cython_package.parent / "cython.py")
    env = dict(os.environ, PYTHONPATH=str(dependencies))
    result = subprocess.run(
        [sys.executable, "-S", "-m", "AI Files.tools.cython_format", "--wrap", "--write", str(source)],
        cwd=ROOT, env=env, capture_output=True, text=True,
    )
    assert result.returncode == 2
    assert "requires optional Black" in result.stderr
    assert source.read_text() == "x=1\n"


def test_cli_refuses_symlink_write(tmp_path):
    source = tmp_path / "source.pyx"
    link = tmp_path / "link.pyx"
    source.write_text("x=1\n")
    link.symlink_to(source)
    assert run_cli("--write", link).returncode == 2
    assert source.read_text() == "x=1\n"


def test_write_preserves_permissions_and_rejected_file(tmp_path):
    source = tmp_path / "source.pyx"
    source.write_text("x=1\n")
    source.chmod(0o640)
    assert run_cli("--write", source).returncode == 0
    assert source.stat().st_mode & 0o777 == 0o640
    source.write_text("# fmt: off\nx=1\n")
    assert run_cli("--write", source).returncode == 2
    assert source.read_text() == "# fmt: off\nx=1\n"


def test_all_project_sources_parse_and_are_idempotent():
    files = sorted((ROOT / "nvarray").glob("*.pyx")) + sorted((ROOT / "nvarray").glob("*.pxi"))
    assert files
    assert any(p.name == "_core.pyx" for p in files)
    for path in files:
        original = path.read_bytes()
        formatted = format_bytes(original, path.suffix)
        assert format_bytes(formatted, path.suffix) == formatted, path
        assert path.read_bytes() == original


def test_real_source_with_artificial_spacing_changes():
    path = ROOT / "nvarray" / "_array.pxi"
    original = path.read_bytes()
    # Introduce a known defect without depending on a particular storage implementation.
    newline = b"\r\n" if b"\r\n" in original else b"\n"
    prefix = original + newline + b"cdef void _spacing_probe():" + newline
    altered = prefix + b"    cdef void *data=NULL" + newline
    result = format_bytes(altered, ".pxi")
    assert result == format_bytes(prefix + b"    cdef void *data = NULL" + newline, ".pxi")
    assert result.endswith(b"    cdef void *data = NULL" + newline)
    assert format_bytes(result, ".pxi") == result


def test_compiled_behavior(tmp_path):
    source = (
        "cdef int add(int a,int b):\n"
        "    return a + b\n"
        "def check(int x=2,int y=3):\n"
        "    cdef int result=add(x,y)\n"
        "    return result, f'{result=}'\n"
    )
    for name, text in [("before", source), ("after", format_source(source))]:
        (tmp_path / f"{name}.pyx").write_text(text)
    (tmp_path / "setup.py").write_text(
        "from setuptools import setup, Extension\n"
        "from Cython.Build import cythonize\n"
        "setup(ext_modules=cythonize([Extension('before', ['before.pyx']), "
        "Extension('after', ['after.pyx'])], quiet=True))\n"
    )
    env = dict(os.environ, TMPDIR=str(tmp_path))
    subprocess.run(
        [sys.executable, "setup.py", "build_ext", "--inplace"],
        cwd=tmp_path, env=env, check=True, capture_output=True, text=True,
    )
    result = subprocess.run(
        [sys.executable, "-c", "import before, after; assert before.check() == after.check() == (5, 'result=5')"],
        cwd=tmp_path, env=env, check=True, capture_output=True, text=True,
    )
    assert result.returncode == 0
