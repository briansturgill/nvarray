"""Collect separate compiler counters for checked probes without changing the full-suite profile."""

from hashlib import file_digest
import json
import os
from pathlib import Path
import platform
import shutil
import subprocess
import sys
import tarfile
from tempfile import TemporaryDirectory

DRIVERS = {
    "irregular": "irregulars",
    "destination": "destinations",
    "matrix": "matrices",
    "combined": "proof",
    "edge": "edges",
    "route": "routes",
    "math": "math",
}


def sha(path):
    with path.open("rb") as f:
        return file_digest(f, "sha256").hexdigest()


def run(argv, work, env=None, log=None):
    with (log or Path(os.devnull)).open("wb") as output:
        subprocess.run(argv, cwd=work, env=env, check=True, stdout=output)


def gcc(source, temporary, output):
    counts = temporary / "data"
    notes = sorted((source / "build").rglob("*.gcno"))
    assert notes
    for note in notes:
        dest = counts / note.relative_to(source)
        assert dest.with_suffix(".gcda").is_file(), dest
        shutil.copyfile(note, dest)
        run(["gcov", "-j", "-b", "-c", str(dest)], output)
        assert (output / (note.stem + ".gcov.json.gz")).is_file()


def apple(temporary, output):
    raw = sorted(temporary.glob("*.profraw"))
    assert len(raw) == len(DRIVERS)
    dest = output / "merged.profdata"
    run(["xcrun", "llvm-profdata", "merge", *map(str, raw), "-o", str(dest)], temporary)
    run(
        ["xcrun", "llvm-profdata", "show", "--all-functions", "--counts", str(dest)],
        temporary,
        log=output / "llvm-functions.txt",
    )


def windows(source, temporary, output):
    arch = "Hostarm64/arm64" if platform.machine().lower() == "arm64" else "Hostx64/x64"
    base = Path("C:/Program Files/Microsoft Visual Studio/18/Community/VC/Tools/MSVC")
    pgomgr = sorted(base.glob("*/bin/" + arch + "/pgomgr.exe"))[-1]
    pgd = temporary / "nvarray.pgd"
    shutil.copyfile(source / "native-coverage/nvarray.pgd", pgd)
    pgcs = sorted((temporary / "nvarray").glob("*.pgc"))
    assert len(pgcs) == len(DRIVERS), pgcs
    run([pgomgr, "/clear", pgd], temporary, log=output / "clear.log")
    run([pgomgr, "/merge", *pgcs, pgd], temporary, log=output / "merge.log")
    run(
        [pgomgr, "/summary", "/detail", "/unique", pgd],
        temporary,
        log=output / "pgomgr-detail.txt",
    )


def collect(source, destination):
    assert __debug__ and source.name in ("native", "common")
    mode = source.name
    args = dict(
        os.environ,
        OPENBLAS_NUM_THREADS="1",
        OMP_NUM_THREADS="1",
        PYTHONDONTWRITEBYTECODE="1",
    )
    win = sys.platform == "win32"
    mac = sys.platform == "darwin"
    inputs = Path(__file__).resolve().parent
    (ext,) = [
        p for p in (source / "nvarray").glob("_core.*") if p.suffix in (".so", ".pyd")
    ]
    original = sha(ext)
    assert (
        json.loads((source / "audit-results.json").read_text())["build"]["sha256"]
        == original
    )
    previous = {
        p: sha(p)
        for p in [
            *source.glob("build/**/*.gcda"),
            *source.glob("native-coverage/*.pgd"),
            *source.glob("native-coverage/*.profdata"),
        ]
    }
    assert previous
    with TemporaryDirectory(dir=destination, prefix="counters-") as temp:
        tmp = Path(temp)
        target = tmp / "nvarray"
        target.mkdir()
        for p in [ext, *(source / "nvarray").glob("*.py")]:
            shutil.copyfile(p, target / p.name)
        assert sha(target / ext.name) == original
        args["PYTHONPATH"] = str(tmp)
        if win:
            shutil.copyfile(source / "nvarray/pgort140.dll", target / "pgort140.dll")
        elif mac:
            args["LLVM_PROFILE_FILE"] = str(tmp / "%p.profraw")
        else:
            args.update(
                GCOV_PREFIX=str(tmp / "data"),
                GCOV_PREFIX_STRIP=str(len(source.parts) - 1),
            )
        output = tmp / "capture"
        output.mkdir()
        for key, label in DRIVERS.items():
            script = tmp / (key + "_calls.py")
            shutil.copyfile(inputs / script.name, script)
            record = output / (label + ".json.gz")
            direct = key not in ("edge", "math", "route")
            extra = [str(record)] if direct else ["--collect", mode]
            run([sys.executable, "-BP", str(script), *extra], tmp, args)
            if not direct:
                (tmp / (label + "-" + mode + ".json.gz")).rename(record)
            assert record.stat().st_size > 0
            print(mode, label, record.stat().st_size, flush=True)
        if win:
            windows(source, tmp, output)
        elif mac:
            apple(tmp, output)
        else:
            gcc(source, tmp, output)
        assert all(sha(p) == v for p, v in previous.items())
        receipt = dict(
            binary=original,
            mode=mode,
            collector=sha(Path(__file__)),
            previous={p.relative_to(source).as_posix(): v for p, v in previous.items()},
            files={p.name: sha(p) for p in output.iterdir()},
        )
        (output / "receipt.json").write_text(json.dumps(receipt, sort_keys=True))
        archive = destination / (mode + ".tar.gz")
        assert not archive.exists()
        with tarfile.open(archive, "w:gz", compresslevel=2) as tar:
            for path in sorted(output.iterdir()):
                tar.add(path, path.name)
        print(mode, sha(archive), flush=True)


if __name__ == "__main__":
    collect(Path.cwd() / sys.argv[1], Path(__file__).resolve().parent)
