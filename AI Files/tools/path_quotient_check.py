"""Check bounded and fused division against the profiled translation unit."""

import gzip
import hashlib
import json
from itertools import product
from pathlib import Path

SOURCE = "nvarray/_kernels/arithmetic.cpp"
ARITHMETIC = "99aa82c4ef31774efd4ea47a25c6c312e9c7afb8c4b078cbeefa4683344beee1"
# The notes identify the instrumented translation unit. The compiler and
# diagnostic binaries coincide in these three GCC profiles.
PROFILES = {
    "fluffy-common": (
        "53de6170e0a4e1df200200b13bba7ef963bdb20971f117eab3c89461c162986e",
        "09ac8b2817593850770ca5ad069815672a10a9ecc88f8bd57e5eed7d2792629d",
    ),
    "george2-common": (
        "480cd161e6ad3296bac8aeb4608f0ace393fcc66b65f302f9e230d96af4a355f",
        "b24538dcdbbc60a63432743b36b8c33a056f3bb491423f55d94a2b29a3bb0e4a",
    ),
    "george2-native": (
        "a23c39b2dfe09f4e0b874f789603ec8844dcd5f546f9dc353774323521f0e677",
        "b563ad888f0e254ab2adb59e4de9950aa179549b695963718f0a298e99bed9e4",
    ),
}
# Replaying the raw notes and counters with the matching gcov on each
# host reproduced the full JSON. Bind both sides of that comparison.
REPLAYS = {
    "fluffy-common": (
        "38cc97e130626d6aaf9ef9f799c8518fd09ec1c9c801e0e9c0a365bcc31442f3",
        "b7416f88457e79751d0871b6d07848a64ac544e25b2a39899dcb527529e4ea4e",
    ),
    "george2-common": (
        "3887f9fb29fff76ebc55375819e52b562c8ebe5239959a4e1b5cecf5d7205187",
        "0c612829e7fa6f99b1aae8ad7e2bb4343111e5d1e885257e301577d34fb9d128",
    ),
    "george2-native": (
        "d60d3aaa76e23f3ce2edd780813435a2e59b05799c999bc3999ed770f9f801a6",
        "0dc0ddc126a4f6ba387aab260f1c9f81202f7513803ee3392927b8566aa23cd8",
    ),
}
FILES = ("quotient.json.gz", "quotient.gcda.gz", "quotient.gcno.gz")
BOUNDED = "void nvarray_bounded_divmod_block"
FUSED = "void nvarray_fused_divmod_block"
SIGNATURE = "(double const*, double const*, double*, long)"


def read_bytes(path):
    return gzip.decompress(path.read_bytes())


def block_counts(fused):
    for wide, preserve in product(("false", "true"), repeat=2):
        yield BOUNDED + f"<{wide}, true, {preserve}>" + SIGNATURE, 0 if fused else 4
    if fused:
        for preserve in ("true", "false"):
            yield FUSED + f"<true, {preserve}>" + SIGNATURE, 8


def gcov_matches(original, fresh, fused):
    """Match every function location and require the exact public-call totals."""
    for field in ("gcc_version", "format_version", "current_working_directory"):
        if original[field] != fresh[field]:
            return False
    if fresh["data_file"] != "arithmetic.gcno":
        return False
    old, new = (
        [file for file in report["files"] if file["file"] == SOURCE]
        for report in (original, fresh)
    )
    if len(old) != 1 or len(new) != 1:
        return False
    fields = (
        "name",
        "demangled_name",
        "start_line",
        "end_line",
        "start_column",
        "end_column",
        "blocks",
    )

    def layout(unit):
        return [tuple(row[k] for k in fields) for row in unit["functions"]]

    if layout(old[0]) != layout(new[0]):
        return False
    required = dict(block_counts(fused))
    matches = {}
    callers = []
    for row in new[0]["functions"]:
        name = row["demangled_name"]
        count = row["execution_count"]
        if type(count) is not int or count < 0:
            return False
        if name == "nvarray_bounded_broadcast_divmod" or name.startswith(
            "nvarray_bounded_broadcast_divmod("
        ):
            callers.append(count)
        if name not in required:
            if count and name.startswith((BOUNDED, FUSED)):
                return False
            continue
        if (
            name in matches
            or count != required[name]
            or bool(row["blocks_executed"]) != bool(count)
        ):
            return False
        matches[name] = count
        lines = [
            line for line in new[0]["lines"] if line.get("function_name") == row["name"]
        ]
        if not fused:
            # Instrumented lines 1609, 1611 and 1612 correspond to 1540, 1542 and 1543.
            for number, visits in (
                (1609, count),
                (1611, 129 * count),
                (1612, 128 * count),
            ):
                if (
                    [l["count"] for l in lines if l["line_number"] == number]
                    != [visits]
                ):
                    return False
    return callers == [16] and matches == required


def visits(fused, wide, inexact):
    # Keys are source lines. Pairs give evaluations and entries. Compile-time
    # guards have an entry marker only, represented by a zero evaluation count.
    result = {
        1729: (2, 1),
        1730: (1, 1),
        1732: (5, 4),
        1735: (6, 5),
        1773: (1, 0),
        1806: (129, 128),
        1817: (128, 0),
        1819: (1, 0),
        1837: (1, 0),
        1855: (1, 0),
        1886: (1, 0),
    }
    if fused:
        result.update({
            1775: (1, 0),
            1864: (1, 1),
            1865: (1, 1),
            1866: (1, int(inexact)),
            1646: (33, 32),
            1672: (1, 0),
        })
        if inexact:
            result[1660] = (0, 32)
        else:
            result.update({
                1654: (0, 32),
                1656: (0, 32),
                1693: (0, 1),
                1697: (129, 128),
                1700: (0, 128),
                1703: (128, 0),
            })
    else:
        result.update({
            1874: (1, 1),
            1875: (1, int(inexact)),
            (1876 if inexact else 1879): (1, int(wide)),
            1542: (129, 128),
            1555: (0, 128),
        })
        if wide:
            result[1545] = (0, 128)
        if not inexact:
            result.update({1556: (0, 128), 1561: (128, 0)})
    return {
        (line, evaluated): n
        for line, pair in result.items()
        for evaluated, n in zip((True, False), pair)
        if n
    }


def quotient_issues(folder, info, sources, points):
    from path_coverage import sha, valid_dispatch

    name = folder.name
    if name not in PROFILES:
        return [], []
    binary, notes = PROFILES[name]
    fused = name == "george2-native"
    data = json.loads(read_bytes(folder / FILES[0]))
    if (
        info["diagnostic"] != binary
        or info["compiler_binary"] != binary
        or data.get("binary") != binary
        or data.get("notes") != notes
        or data.get("script") != sha(Path(__file__).with_name("path_quotient.py"))
        or sources.get(SOURCE) != ARITHMETIC
        or hashlib.sha256(read_bytes(folder / FILES[2])).hexdigest() != notes
        or hashlib.sha256(read_bytes(folder / FILES[1])).hexdigest()
        != data.get("counts")
    ):
        return ["stale quotient driver, source, counter file or GCC build"], []
    counts, report = REPLAYS[name]
    coverage = json.dumps(data.get("coverage"), sort_keys=True).encode()
    if data.get("counts") != counts or hashlib.sha256(coverage).hexdigest() != report:
        return ["quotient counts or GCC report differ from the independent replay"], []
    original = json.loads(read_bytes(folder / "arithmetic.gcov.json.gz"))
    try:
        matched = gcov_matches(original, data["coverage"], fused)
    except (KeyError, TypeError, AttributeError):
        matched = False
    if not matched:
        return ["wrong quotient compiler inventory or execution counts"], []
    markers = {
        str(i): (p["line"], bool(p.get("evaluated")))
        for i, p in enumerate(points)
        if p["source"] == SOURCE and "directive" not in p
    }
    flags = 16 if name == "fluffy-common" else 32
    expected = list(product((4.0, 32.0), (0, flags), (False, True), (False, True)))
    rows = data.get("records", [])
    if len(rows) != len(expected):
        return ["missing quotient controls"], []
    subjects = []
    for i, (row, case) in enumerate(zip(rows, expected)):
        dividend, initial, reverse, reuse = case
        witness = f"quotient.json.gz#{i}"
        work = [0] * 34
        if not reuse:
            work[30:32] = (1, 1024)
        if (
            not isinstance(row, dict)
            or not valid_dispatch(row, len(points))
            or row.get("dividend") != dividend
            or row.get("initial") != initial
            or row.get("reverse") is not reverse
            or row.get("reuse") is not reuse
            or row.get("flags") != [initial, initial]
            or row["work"] != work
        ):
            return [f"invalid quotient result, flags or allocations {witness}"], []
        wanted = visits(fused, dividend == 32, bool(initial))
        actual = [(markers[k], n) for k, n in row["markers"].items() if k in markers]
        if len(actual) != len(wanted) or dict(actual) != wanted:
            return [f"quotient branch or element count mismatch {witness}"], []
        subjects.append(dict(node=witness, status="passed", markers=row["markers"]))
    return [], subjects


def quotient_proofs(profile, inventory):
    """Credit only the local GCC function after validating all sixteen cases."""
    proofs = {}
    for row in inventory:
        name = row["function"]
        if (
            row["source"] != SOURCE
            or row["line"] != "1540"
            or not name.startswith(BOUNDED + "<")
        ):
            continue
        if profile == "george2-native":
            if int(row["calls"]):
                raise ValueError(
                    "bounded block executed despite the fixed fused selection"
                )
            proofs[name] = (
                "guard excluded",
                f"{profile}/quotient.json.gz entered the fused branch at arithmetic.cpp:1864 "
                "on all 16 calls. The AVX2 and FMA tests at 1795 depend only on the local CPU. "
                "That branch precedes every bounded block call at 1876-1884.",
            )
        elif (
            profile in PROFILES and name == BOUNDED + "<false, true, true>" + SIGNATURE
        ):
            proofs[name] = (
                "observed in diagnostic",
                f"{profile}/quotient.json.gz#0-3 recorded four isolated GCC calls and "
                "512 elements for the narrow quotient with a clear inexact flag. "
                "The original suite counter remains zero.",
            )
    return proofs
