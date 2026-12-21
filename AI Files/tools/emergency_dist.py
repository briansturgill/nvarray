"""Build or collect version-specific emergency distributions on Fluffy WSL."""

import json
import os
import platform
import re
import shutil
import subprocess
import sys
import tempfile
import uuid
from pathlib import Path

HOSTS = (
    ("george2", "linux", "x86_64", "python3"),
    ("bill", "win32", "amd64", "py -3"),
    ("fluffy", "linux", "aarch64", None),  # This WSL checkout.
    ("fluffy", "win32", "arm64", "py -3"),
    ("theburrow", "darwin", "arm64", "python3"),
)


def run(*args, **kwargs):
    subprocess.run(args, check=True, **kwargs)


def output(*args):
    return subprocess.check_output(args, text=True).strip()


def worker(system, architecture):
    if (sys.platform, platform.machine().lower()) != (system, architecture):
        raise SystemExit(f"Expected {system}/{architecture} on this builder.")
    run(sys.executable, "-m", "venv", ".wheel-env")
    python = Path(
        ".wheel-env", "Scripts/python.exe" if system == "win32" else "bin/python"
    ).resolve()
    run(
        python,
        "-m",
        "pip",
        "install",
        "-e",
        ".[test,packaging]",
        "Cython",
        "setuptools",
    )
    run(python, "setup.py", "build_ext", "--inplace")
    run(python, "-m", "pytest", "-q")
    run(python, "-m", "cibuildwheel", "--output-dir", "wheelhouse")


def local(commit, directory):
    archive = directory / "source.tar"
    run("git", "archive", "--format=tar", "-o", archive, commit)
    for host, system, arch, interpreter in HOSTS:
        if interpreter is None:
            source = directory / "source"
            run(sys.executable, "-m", "tarfile", "-e", archive, source)
            run(
                sys.executable,
                "AI Files/tools/emergency_dist.py",
                "worker",
                system,
                arch,
                cwd=source,
            )
            run(sys.executable, "-m", "build", "--sdist", "-o", directory, cwd=source)
            for wheel in (source / "wheelhouse").glob("*.whl"):
                shutil.copy2(wheel, directory)
            continue
        host = os.environ.get(f"NVARRAY_{host.upper()}_HOST", host)
        stage = "nvarray-release-" + uuid.uuid4().hex
        run("scp", archive, f"{host}:{stage}.tar")
        run("ssh", host, f"{interpreter} -m tarfile -e {stage}.tar {stage}")
        # Windows OpenSSH normally starts cmd.exe; use Python to set cwd on all hosts.
        run(
            "ssh",
            host,
            f"{interpreter} -c \"import os,runpy,sys; os.chdir('{stage}'); sys.argv=['worker','worker','{system}','{arch}']; runpy.run_path('AI Files/tools/emergency_dist.py',run_name='__main__')\"",
        )
        run("scp", f"{host}:{stage}/wheelhouse/*.whl", directory)
        run(
            "ssh",
            host,
            f"{interpreter} -c \"import os,shutil; shutil.rmtree('{stage}'); os.remove('{stage}.tar')\"",
        )


def remote(version, directory):
    tag = f"v{version}"
    runs = json.loads(
        output(
            "gh",
            "run",
            "list",
            "--workflow",
            "wheels.yml",
            "--branch",
            tag,
            "--json",
            "databaseId,headBranch,headSha",
        )
    )
    matches = [
        r
        for r in runs
        if r["headBranch"] == tag
        and (
            not os.environ.get("RUN_ID") or str(r["databaseId"]) == os.environ["RUN_ID"]
        )
    ]
    if not matches:
        raise SystemExit(f"No matching wheels.yml run for {tag}.")
    run_id = str(matches[0]["databaseId"])
    artifacts = json.loads(
        output(
            "gh",
            "api",
            "--paginate",
            "--slurp",
            f"repos/{{owner}}/{{repo}}/actions/runs/{run_id}/artifacts?per_page=100",
        )
    )
    cache = Path("build/artifact-cache") / run_id
    cache.mkdir(parents=True, exist_ok=True)
    for page in artifacts:
        for artifact in page["artifacts"]:
            name = artifact["name"]
            if not (name.startswith("wheels-") or name == "source-distribution"):
                continue
            bundle = cache / str(int(artifact["id"]))
            if not bundle.is_dir():
                with tempfile.TemporaryDirectory(dir=cache) as tmp:
                    content = Path(tmp) / "content"
                    run(
                        "gh",
                        "run",
                        "download",
                        run_id,
                        "--name",
                        name,
                        "--dir",
                        content,
                    )
                    try:
                        content.rename(bundle)
                    except OSError:
                        if not bundle.is_dir():
                            raise
            for package in bundle.rglob("*"):
                if package.is_file() and package.name.endswith((".whl", ".tar.gz")):
                    shutil.copy2(package, directory / package.name)


def main():
    mode, version = sys.argv[1:3]
    if mode == "worker":
        worker(version, sys.argv[3])
        return
    source = Path("nvarray/__init__.py").read_text()
    current = re.search(r'^__version__ = "([^"]+)"', source, re.M)[1]
    version = version or current
    if not re.fullmatch(r"[0-9]+\.[0-9]+\.[0-9]+", version):
        raise SystemExit("Expected VERSION=x.y.z")
    with tempfile.TemporaryDirectory() as tmp:
        directory = Path(tmp)
        if mode == "manual_local":
            if current != version or output("git", "status", "--porcelain"):
                raise SystemExit("Commit the requested version on Fluffy WSL first.")
            local(output("git", "rev-parse", "HEAD"), directory)
            roots = directory.glob("*")
        else:
            remote(version, directory)
            roots = directory.rglob("*")
        files = sorted(
            p
            for p in roots
            if p.is_file() and (p.name.endswith(".whl") or p.name.endswith(".tar.gz"))
        )
        expected = {
            (py, plat)
            for py in ("cp312", "cp313", "cp314", "cp315")
            for plat in (
                "manylinux-x86_64",
                "manylinux-aarch64",
                "win_amd64",
                "win_arm64",
                "macosx-arm64",
            )
        }
        from packaging.utils import parse_wheel_filename

        covered = set()
        for p in files:
            if p.name == f"nvarray-{version}.tar.gz":
                continue
            name, ver, _, tags = parse_wheel_filename(p.name)
            if name != "nvarray" or str(ver) != version:
                raise SystemExit(f"Unexpected distribution {p.name}")
            for t in tags:
                plat = t.platform
                if plat.startswith("manylinux"):
                    plat = "manylinux-" + (
                        "x86_64"
                        if plat.endswith("_x86_64")
                        else "aarch64" if plat.endswith("_aarch64") else plat
                    )
                elif plat.startswith("macosx") and plat.endswith("_arm64"):
                    plat = "macosx-arm64"
                if t.abi == t.interpreter:
                    covered.add((t.interpreter, plat))
        if (
            expected - covered
            or sum(p.name == f"nvarray-{version}.tar.gz" for p in files) != 1
        ):
            raise SystemExit(
                f"Incomplete release for {version}. Missing wheels: {sorted(expected-covered)}"
            )
        run(sys.executable, "-m", "twine", "check", *files)
        if mode == "man_download":
            destination = Path("dist")
            destination.mkdir(exist_ok=True)
            for package in files:
                shutil.copy2(package, destination / package.name)
            return
        run(
            sys.executable,
            "-m",
            "twine",
            "upload",
            "--repository",
            "pypi",
            "--skip-existing",
            *files,
        )


if __name__ == "__main__":
    main()
