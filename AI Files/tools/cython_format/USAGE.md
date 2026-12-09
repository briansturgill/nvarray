# Cython formatter

A guarded, selective formatter—not a full Black replacement. From the
repository root:

```sh
bin/python -m "AI Files.tools.cython_format" nvarray/_array.pxi          # preview diff
bin/python -m "AI Files.tools.cython_format" --check nvarray             # no writes
bin/python -m "AI Files.tools.cython_format" --write path/to/file.pyx    # explicit edit
bin/python -m "AI Files.tools.cython_format" --wrap --line-length 88 nvarray
```

Accepts multiple files/directories; recursively discovers `.pyx`, `.pxi`, and
`.pxd`. Exit codes: 0 success, 1 check found changes, 2 error. Writes are
per-file atomic replacements, not a multi-file transaction. Permissions are
preserved; other metadata/hard links are not guaranteed. Final-component
symlinks are refused. Avoid concurrent writers.

## Supported formatting

Default mode changes horizontal spacing around commas, `=`, `==`, `!=`, `<=`,
`>=`, and augmented assignments. Plain `<`/`>` and arithmetic operators are
left alone because Cython casts/declarators make context important. Existing
lines, indentation, comments, directives and string spelling are preserved.

Optional `--wrap` requires Black in the chosen environment or `PYTHONPATH`;
default mode never imports it. Only logical statements exceeding the target
width are candidates: independent Python assignments, expression statements,
`return`, `raise`, and `assert`. Black supplies spacing and layout; any newly
added closing-delimiter comma is removed only if this restores exact original
tokens. Other token changes—including added parentheses—are rejected.

Long unsupported constructs are retained and reported with line/reason on
stderr. They do **not** themselves cause check failure: this is selective
formatting, not enforcement of a maximum line length. Short statements are
not wrapping candidates. No full Black compatibility is claimed.

## Safety and restrictions

- Cython parses input/output. Exact Cython scanner and Python token text must
  match; wrapping permits only implicit-continuation `NL` token differences.
  Each wrapped statement also requires Python AST equality and an identical
  second Black-assisted pass. Full-file guard failures produce no output.
- Comments, string contents, suite indentation, coding cookies, UTF-8 BOMs,
  LF/CRLF convention and presence/absence of a final newline are preserved.
  Wrapping shifts subsequent line numbers. Mixed endings/bare CR are rejected.
- Standalone literal `include` lines are preserved unchanged but represented
  by `pass` in the in-memory parse input: includes are **not resolved** by the
  formatter. Other forms/context-dependent fragments may be rejected.
- Cython compile-time `DEF`/`IF`/`ELIF`/`ELSE` tokens are rejected to avoid
  evaluating compile-time expressions. Other syntax unsupported by either
  tokenizer/parser fails closed.
- Wrapping retains typed declarations/compound headers, statements containing
  comments, multiline/interpolated strings, explicit backslash continuations,
  semicolon-separated statements, tab-indented suites, and token-changing
  Black transformations. Long standalone comments are reported, not reflowed.
- `fmt: off/on`, `yapf: disable/enable` protect standalone regions outside
  brackets; nesting/unmatched controls are errors. `fmt: skip` protects its
  logical statement. Extra comment annotations are accepted. Protected source
  still must parse. Recognized `autopep8: off/on` controls are rejected.

Token/AST equality is a guard, not a proof of arbitrary Cython equivalence.
Review previews and compile/test your own application.

## Measured real-file results

Python 3.15.2, Cython 3.3.2, Black 26.12.0, width 88: all 20 project files
processed; none skipped/rejected. Default mode left all unchanged. Wrapping
changed **16 files / 107 statements**, retained/reported **575 long constructs**,
and added 303 lines. Every file's second pass was byte-identical. No project
source was written.

| File under `nvarray/` | Wrapped statements | Retained reports |
| --- | ---: | ---: |
| `_arithmetic_kernels.pxi` | 10 | 16 |
| `_array.pxi` | 5 | 35 |
| `_assembly.pxi` | 1 | 10 |
| `_binary_dispatch.pxi` | 23 | 152 |
| `_binary_math.pxi` | 26 | 64 |
| `_conversion.pxi` | 2 | 6 |
| `_core.pyx` | 0 | 0 |
| `_creation.pxi` | 6 | 4 |
| `_determinant.pxi` | 0 | 0 |
| `_division.pxi` | 3 | 55 |
| `_indexing_kernels.pxi` | 6 | 10 |
| `_operator_kernels.pxi` | 2 | 103 |
| `_platform.pxi` | 0 | 20 |
| `_predicates.pxi` | 1 | 7 |
| `_reductions.pxi` | 4 | 35 |
| `_search.pxi` | 10 | 13 |
| `_shape.pxi` | 5 | 5 |
| `_unary_kernels.pxi` | 2 | 4 |
| `_unary_math.pxi` | 1 | 32 |
| `_vector.pxi` | 0 | 4 |

## Validation and dependencies

**66 tests passed with optional Black**, including every real file's
idempotence and comment token spelling/order. Original/wrapped copies of the
entire project translated to C++ with real include resolution and Cython
semantic/type analysis. The wrapped project extension was built in an isolated
copy and passed all 838 array tests. Separate synthetic extensions were built
before/after; arithmetic and debug-f-string outputs matched. Tests also cover
controls, strings, encoding, CLI and guards.

```sh
mkdir -p "AI Files/tools/cython_format/.pytest_tmp"
TMPDIR="$PWD/AI Files/tools/cython_format/.pytest_tmp" bin/python -m pytest -q \
  -p no:cacheprovider --basetemp="AI Files/tools/cython_format/.pytest_tmp/run" \
  "AI Files/tools/cython_format/"
```

Tests require pytest; native build tests need setuptools/C compiler. Wrapping
tests skip without Black. Cython's internal APIs are version-sensitive.
Installed license metadata: Cython 3.3.2 Apache-2.0; optional Black 26.12.0 MIT.
No third-party source is copied/bundled and no project dependency was added.
