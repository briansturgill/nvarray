"""Prepare a local release and tag the maintainer's final commit."""

import os
import re
import shlex
import subprocess
import sys
from pathlib import Path

VERSION_FILE = Path("nvarray/__init__.py")
VERSION = r"(?:0|[1-9][0-9]*)"
TRIPLE = rf"{VERSION}\.{VERSION}\.{VERSION}"
ASSIGNMENT = re.compile(rf'^__version__ = "({TRIPLE})"$', re.MULTILINE)


def git(*args):
    return subprocess.check_output(["git", *args], text=True).strip()


def prepare():
    source = VERSION_FILE.read_text(encoding="utf-8")
    match = ASSIGNMENT.search(source)
    if not match:
        raise SystemExit(f"Cannot read a three-part version from {VERSION_FILE}")
    current = match[1]
    prefix, patch = current.rsplit(".", 1)
    default = f"{prefix}.{int(patch) + 1}"
    version = input(f"Release version [{default}]: ").strip() or default
    if not re.fullmatch(TRIPLE, version):
        raise SystemExit("Enter a version in major.minor.patch format.")
    tag = f"v{version}"
    if git("tag", "--list", tag):
        raise SystemExit(f"Local tag {tag} already exists.")

    VERSION_FILE.write_text(
        source[: match.start(1)] + version + source[match.end(1) :], encoding="utf-8"
    )
    make_target("do_dist_cmds")

    input(
        f'In another terminal, review and commit the release with message "{tag}". '
        "Press Enter here after committing: "
    )
    commit = git("rev-parse", "HEAD")
    if git("show", "-s", "--format=%s", commit) != tag:
        raise SystemExit(f"The commit subject must be {tag}.")
    committed = ASSIGNMENT.search(git("show", f"{commit}:{VERSION_FILE.as_posix()}"))
    if not committed or committed[1] != version or git("status", "--porcelain"):
        raise SystemExit("Commit the complete release tree and version before tagging.")
    return tag, commit


def make_target(target, **variables):
    make = shlex.split(os.environ.get("MAKE", "make"))
    subprocess.run(
        [*make, target, *(f"{k}={v}" for k, v in variables.items())], check=True
    )


def main():
    mode = sys.argv[1]
    if mode == "manual":
        route = input("Emergency distribution source [local/remote]: ").strip()
        if route == "remote":
            version = input("Existing artifact version: ").strip()
            make_target("manual_remote", VERSION=version)
            return
        if route != "local":
            raise SystemExit("Choose local or remote.")
    tag, commit = prepare()
    if mode == "manual":
        make_target("manual_local", VERSION=tag[1:])
        return
    branch = git("symbolic-ref", "--short", "HEAD")
    git("tag", tag, commit)
    subprocess.run(
        [
            "git",
            "push",
            "--atomic",
            "origin",
            f"{commit}:refs/heads/{branch}",
            f"refs/tags/{tag}",
        ],
        check=True,
    )


if __name__ == "__main__":
    try:
        main()
    except (EOFError, KeyboardInterrupt):
        sys.exit("Release interrupted.")
    except subprocess.CalledProcessError as error:
        sys.exit(error.returncode)
