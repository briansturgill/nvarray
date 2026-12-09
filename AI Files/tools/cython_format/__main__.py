"""Command-line entry point: python -m "AI Files.tools.cython_format"."""

from __future__ import annotations

import argparse
import difflib
import io
import os
from pathlib import Path
import stat
import sys
import tempfile
import tokenize

from .formatter import FormatError, format_bytes

_SUFFIXES = {".pyx", ".pxi", ".pxd"}


def _write(path: Path, original: bytes, formatted: bytes) -> None:
    if path.is_symlink():
        raise FormatError("refusing to write through a symlink")
    before = path.stat()
    name = None
    try:
        with tempfile.NamedTemporaryFile(prefix=".cython-format-", dir=path.parent, delete=False) as file:
            name = file.name
            os.fchmod(file.fileno(), stat.S_IMODE(before.st_mode))
            file.write(formatted)
            file.flush()
            os.fsync(file.fileno())
        after = path.stat()
        if path.is_symlink() or (before.st_dev, before.st_ino, before.st_mtime_ns, before.st_size) != (
            after.st_dev, after.st_ino, after.st_mtime_ns, after.st_size
        ) or path.read_bytes() != original:
            raise FormatError("file changed while formatting; not written")
        os.replace(name, path)
        name = None
    finally:
        if name is not None:
            os.unlink(name)


def main(argv: list[str] | None = None) -> int:
    parser = argparse.ArgumentParser(description="Conservatively format Cython source (preview by default).")
    mode = parser.add_mutually_exclusive_group()
    mode.add_argument("--check", action="store_true", help="exit 1 if any file would change")
    mode.add_argument("--write", action="store_true", help="modify files in place")
    parser.add_argument("--wrap", action="store_true", help="opt in to guarded Black wrapping; report retained long statements")
    parser.add_argument("--line-length", type=int, default=88, help="target width for --wrap (default: 88)")
    parser.add_argument("paths", nargs="+", type=Path, help="source files or directories")
    args = parser.parse_args(argv)
    paths: list[Path] = []
    seen: set[Path] = set()
    errors = False
    for path in args.paths:
        if path.is_dir():
            candidates = sorted(p for p in path.rglob("*") if p.is_file() and p.suffix in _SUFFIXES)
        else:
            candidates = [path]
        for candidate in candidates:
            key = candidate.absolute()
            if key not in seen:
                paths.append(candidate)
                seen.add(key)
    if not paths:
        print("cython-format: no Cython files found", file=sys.stderr)
        return 2
    changed = False
    for path in paths:
        try:
            if path.suffix not in _SUFFIXES:
                raise FormatError(f"unsupported extension: {path.suffix}")
            if args.write and path.is_symlink():
                raise FormatError("refusing to write through a symlink")
            original = path.read_bytes()
            if args.wrap:
                from .wrapping import wrap_bytes
                formatted, report = wrap_bytes(original, path.suffix, args.line_length)
                print(f"{path}: wrapped {report.wrapped} statements; retained {len(report.retained)} long constructs", file=sys.stderr)
                for line, reason in report.retained:
                    print(f"  {path}:{line}: retained: {reason}", file=sys.stderr)
            else:
                formatted = format_bytes(original, path.suffix)
            if formatted == original:
                continue
            changed = True
            if args.write:
                _write(path, original, formatted)
                print(f"reformatted {path}", file=sys.stderr)
            elif args.check:
                print(f"would reformat {path}", file=sys.stderr)
            else:
                encoding, _ = tokenize.detect_encoding(io.BytesIO(original).readline)
                before = original.decode(encoding).splitlines(keepends=True)
                after = formatted.decode(encoding).splitlines(keepends=True)
                diff = difflib.unified_diff(before, after, fromfile=str(path), tofile=str(path))
                for line in diff:
                    sys.stdout.write(line)
                    if not line.endswith("\n"):
                        sys.stdout.write("\n\\ No newline at end of file\n")
        except (OSError, FormatError, UnicodeError) as exc:
            print(f"cython-format: {path}: {exc}", file=sys.stderr)
            errors = True
    return 2 if errors else 1 if args.check and changed else 0


if __name__ == "__main__":
    sys.exit(main())
