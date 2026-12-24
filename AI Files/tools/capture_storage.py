"""Store supplemental MSVC text reports losslessly and check the original byte receipts."""

import argparse
import gzip
import hashlib
import os
from pathlib import Path
import shutil
from tempfile import NamedTemporaryFile

from path_contour_check import require
import path_coverage as pc

DETAIL = "pgomgr-detail.txt"


class CompressedDetail:
    """Read the verified text directly for msvc_pgo_inventory.inventory."""

    def __init__(self, path):
        self.path = path

    def read_text(self, *, encoding, errors):
        with gzip.open(self.path, "rt", encoding=encoding, errors=errors) as report:
            return report.read()


def unpacked_hash(path):
    with gzip.open(path, "rb") as stream:
        return hashlib.file_digest(stream, "sha256").hexdigest()


def check_capture(folder, files):
    actual = {p.name for p in folder.iterdir() if p.name != "receipt.json"}
    compressed = DETAIL + ".gz" in actual
    if compressed:
        require(DETAIL not in actual and DETAIL in files, "ambiguous PGO report")
        actual.remove(DETAIL + ".gz")
        actual.add(DETAIL)
    require(set(files) == actual, "unexpected capture contents")
    for name, digest in files.items():
        require(
            name == Path(name).name and name not in ("", ".", ".."), "invalid filename"
        )
        if compressed and name == DETAIL:
            got = unpacked_hash(folder / (DETAIL + ".gz"))
        else:
            got = pc.sha(folder / name)
        require(got == digest, ("changed capture", folder, name))
    if compressed:
        return CompressedDetail(folder / (DETAIL + ".gz"))
    return folder / DETAIL


def compact(folder):
    """Replace only a matching text file after checking its compressed representation."""
    receipt = folder / "receipt.json"
    files = pc.document(receipt)["files"]
    require(DETAIL in files, "not an MSVC capture")
    source = check_capture(folder, files)
    if isinstance(source, CompressedDetail):
        return 0
    require(source.resolve() == source and receipt.resolve() == receipt, "linked input")
    dest = folder / (DETAIL + ".gz")
    initial = source.stat()
    with NamedTemporaryFile(dir=folder, delete=False) as temp:
        work = Path(temp.name)
    try:
        with source.open("rb") as src, work.open("wb") as out:
            with gzip.GzipFile(
                fileobj=out, filename="", mode="wb", mtime=0, compresslevel=5
            ) as gz:
                shutil.copyfileobj(src, gz)
            out.flush()
            os.fsync(out.fileno())
        require(unpacked_hash(work) == files[DETAIL], "compression mismatch")
        require(
            pc.document(receipt)["files"] == files
            and pc.sha(source) == files[DETAIL]
            and source.stat().st_ino == initial.st_ino
            and source.stat().st_mtime_ns == initial.st_mtime_ns,
            "changed during compression",
        )
        os.link(work, dest)
        require(unpacked_hash(dest) == files[DETAIL], "stored report mismatch")
        source.unlink()
    finally:
        work.unlink(missing_ok=True)
    check_capture(folder, files)
    return initial.st_size - dest.stat().st_size


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("groups", nargs="+")
    args = parser.parse_args()
    for group in args.groups:
        require(
            group in (
                "formats",
                "modes",
                "supplements",
                "shared",
                "flushes",
                "iterator",
                "valid",
                "mirrors",
                "quotients",
                "teamcalls",
                "teamrepeat",
                "wakecalls",
                "selectiondata",
                "boundarydata",
                "accessdata",
                "threedata",
                "singledata",
                "nanprobedata",
                "directeddata",
                "precisedata",
                "optiondata",
                "layoutdata",
            ),
            "unknown group",
        )
        for area in ("audit-frontier-1223", "audit-combined-1223/profiles"):
            root = pc.ROOT / "build" / area / group
            for host in ("bill", "fred"):
                for mode in ("native", "common"):
                    folder = root / host / mode
                    if (folder / "receipt.json").is_file():
                        print(folder.relative_to(pc.ROOT), compact(folder), flush=True)
