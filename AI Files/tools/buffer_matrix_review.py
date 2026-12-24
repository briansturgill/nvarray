"""Recompute each buffer import and stack result independently of the measured extension."""

from functools import cache
from hashlib import sha256
from pathlib import Path

import buffer_matrix_calls as driver
from combined_review import ROOT, BASE as CURRENT
from destination_review import ORIGINAL
from path_contour_check import fingerprint, require
import path_coverage as pc


@cache
def expected():
    result = []
    for case, source, ref in driver.samples():
        row = dict(case=list(case), result=sha256(ref.tobytes()).hexdigest())
        if case[0] == "asarray":
            row["format"] = source.format
        result.append(row)
    require(
        len(result) == 630
        and fingerprint(result)
        == "331f25905cd358b43defcd5b03f5f8e005a646573dab94f9272cc7b66fc097b0",
        "unsupported buffer fixture or byte order",
    )
    return result


def check(data, binary, release):
    require(
        data["binary"] == binary and data["script"] == pc.sha(Path(driver.__file__)),
        "buffer driver or extension mismatch",
    )
    for row, want in zip(data["records"], expected(), strict=True):
        require(
            {k: v for k, v in row.items() if k not in ("markers", "work")} == want,
            "changed type, shape or result",
        )
        if release:
            require(row == want, "unexpected diagnostic data")
        else:
            require(
                len(row["work"]) == 34
                and all(type(v) is int and v >= 0 for v in row["work"]),
                "bad work",
            )
            require(
                row["markers"]
                and all(type(v) is int and v > 0 for v in row["markers"].values()),
                "missing trace",
            )


def review():
    for folder, prefix in ((ORIGINAL, "prior"), (CURRENT, "")):
        info = pc.document(folder / "manifest.json")["profiles"]
        for host in pc.HOSTS:
            for mode in ("release", "native", "common"):
                release = mode == "release"
                profile = info[host + "-" + ("native" if release else mode)]
                data = pc.document(
                    ROOT / (host + "-data") / ("formats" + prefix + mode + ".json.gz")
                )
                check(data, profile["release" if release else "diagnostic"], release)
        print(folder.name, len(expected()), "verified cases per build", flush=True)


if __name__ == "__main__":
    review()
