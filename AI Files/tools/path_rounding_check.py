"""Verify a packed add's dispatch, individual worker updates and rounded output."""

import gzip
from hashlib import sha256
import json
from pathlib import Path
import struct

PARALLEL = "nvarray/_parallel_elementwise.pxi"
BINARY = "nvarray/_binary_math.pxi"
PLATFORM = "nvarray/_platform.pxi"
APPLE = "theburrow-native"
LLVM_FILES = ("rounding.profraw.gz", "rounding.profdata.gz", "rounding-llvm.txt")
# The same Apple LLVM 21 tools independently merged the transferred raw
# profile on the build host and reproduced the merged file and report.
LLVM_REPLAY = (
    "d383e3a5d12783615422ac714e1ea5acaf1518341fd496b0f1a1b549a686a100",
    "1604462b0592bfef0cd7a515224b8490406bc2d096f1deae78a55d920f3b51ab",
    "6307a73c1f10b1f6c4d6729286275f78665148f7c35875eaf93698aa24ae2c46",
    "233d29caaa937259d61d77dd160562360f6a2327d339d1a396849b3db359697d",
)
SOURCES = {
    BINARY: "a4e2fe677ab6d09de451a9bd198d5e23cddf176c9218f40b2f2fcb9cd177737c",
    PARALLEL: "282b01e52a6acfeeb05af817e7ff1c6fac6d11c5239d176828bc9e9ccca373bd",
    PLATFORM: "855284519da758d237eb3e5c410caa324b6a017ab4119977938fab61081afdcb",
}


def llvm_matches(folder, info):
    if info.get("compiler") != "llvm" or info["compiler_binary"] != info["diagnostic"]:
        return False
    raw, merged, report = ((folder / file).read_bytes() for file in LLVM_FILES)
    digests = tuple(
        sha256(data).hexdigest()
        for data in (gzip.decompress(raw), gzip.decompress(merged), report)
    )
    # Instrumentation in the worker uses non-atomic profile increments.
    # Preserve the observed 29. The exact 32 updates require the atomic trace.
    return (info["compiler_binary"], *digests) == LLVM_REPLAY


def result_bytes(direction):
    """Use IEEE bit patterns independently of the collector's NumPy reference."""
    one = 0x3FF0000000000000
    neg = one | (1 << 63)
    offsets = {
        "nearest": (0, 0, 2, 2),
        "up": (1, 0, 2, 1),
        "down": (0, 1, 1, 2),
        "zero": (0, 0, 1, 1),
    }[direction]
    block = struct.pack("<4Q", *(x + i for x, i in zip((one, neg, one, neg), offsets)))
    return sha256(block * 16384 + block[:8]).hexdigest()


def decisions(host, changed, *, contour=False, startup=False):
    """Each of the aligned chunks leaves its tail to the last participant."""
    windows = host in ("fred", "bill")
    first = windows or (contour and host == "theburrow") or startup
    workers = 3 if host == "fred" else 4
    chunks = workers + 1
    tests = {
        512: (chunks, 0), 520: (chunks, 0), 525: (chunks, 0),
        555: (workers, 0), 558: (workers, workers),
        559: (workers, workers if changed else 0), 566: (workers, workers),
        584: (chunks, workers) if first else (0, 0),
        641: (1, 1), 654: (workers,), 658: (workers, workers), 660: (1, 1),
        724: (1, int(first)), 784: (1, 1), 786: (1, 1),
    }
    checks = {(PARALLEL, line): values for line, values in tests.items()}
    if host in ("bill", "george2"):
        checks.update({
            (PARALLEL, 219): (chunks, chunks), (PARALLEL, 223): (chunks, chunks),
            (PARALLEL, 224): (chunks, 0), (PARALLEL, 226): (chunks + 1, 1),
            (PLATFORM, 8878): (chunks, chunks), (PLATFORM, 8838): (16384 + chunks, 16384),
        })
    else:
        checks.update({
            (PARALLEL, 88): (chunks, chunks), (PARALLEL, 96): (8192 + chunks, 8192),
            (PARALLEL, 100): (40960, 32768),
        })
        if host == "fred":
            checks.update({
                (PARALLEL, 74): (32768, 32768), (PARALLEL, 113): (chunks + 1, 1),
                (PARALLEL, 115): (1, 1),
            })
        else:
            checks.update({
                (PARALLEL, 125): (chunks, 1), (PLATFORM, 9250): (32768, 32768),
                (PLATFORM, 9295): (1, 1),
            })
    if not contour:
        # These older LLVM and marker captures predate the column kernel.
        checks = {(source, line - 2 if source == PLATFORM else line): count
                  for (source, line), count in checks.items()}
    arm_neon, other, serial = (4660, 4217, 4246) if contour else (4664, 4221, 4250)
    checks[BINARY, arm_neon if host in ("fluffy", "theburrow") else other] = (1, 1)
    checks[BINARY, serial] = (0, 0)
    return checks


def rounding_issues(folder, info, sources, points):
    if folder.name.endswith("-common"):
        return [], []
    if any(sources.get(k) != v for k, v in SOURCES.items()):
        return ["changed rounding sources"], []
    if folder.name == APPLE and not llvm_matches(folder, info):
        return ["wrong LLVM worker replay"], []
    return rounding_calls(folder, info["diagnostic"], points, contour=False)


def rounding_calls(folder, binary, points, *, contour, startup=False, series=None):
    """Verify worker direction, outputs and chunks on a source-checked trace."""
    from path_coverage import valid_dispatch

    host = folder.name.removesuffix("-native")
    filename = "rounding-start.json.gz" if startup else "rounding.json.gz"
    if series is not None:
        filename = series
    data = json.loads(gzip.decompress((folder / filename).read_bytes()))
    script = Path(__file__).with_name("path_rounding.py")
    windows = host in ("fred", "bill")
    up, down = (512, 256) if windows else (2048, 1024) if host == "george2" else (1 << 22, 2 << 22)
    first = windows or (contour and host == "theburrow") or startup
    directions = ("nearest", "up", "down", "zero") if first else (
        "nearest", "up", "up", "down", "down", "zero", "nearest"
    )
    modes = dict(nearest=0, up=up, down=down, zero=up | down)
    expected = directions * (16 if startup else 2)
    if (data.get("binary") != binary
            or data.get("script") != sha256(script.read_bytes()).hexdigest()
            or len(data.get("records", [])) != len(expected)):
        return ["wrong rounding binary, script or cases"], []
    positions = {}
    for i, site in enumerate(points):
        key = site["source"], site["line"]
        if key[0] in SOURCES and "directive" not in site:
            positions.setdefault(key, []).append((str(i), bool(site.get("evaluated"))))
    requirements = {}
    for changed in (True, False):
        needed = requirements[changed] = {}
        for key, values in decisions(host, changed, contour=contour, startup=startup).items():
            entries = positions.get(key, [])
            pattern = [False] if len(values) == 1 else [True, False]
            if [flag for _, flag in entries] != pattern:
                return [f"wrong rounding site {key}"], []
            for (index, _), count in zip(entries, values):
                needed[index] = count
    subjects = []
    previous = "nearest"
    completed = set()
    for i, (row, direction) in enumerate(zip(data["records"], expected)):
        label = f"{filename}#{i}/{direction}"
        # The Linux ARM team starts with the launching thread's rounding.
        changed = direction != ("nearest" if first else previous)
        if first and host == "fluffy":
            changed = False
        if (not isinstance(row, dict) or not valid_dispatch(row, len(points))
                or type(row.get("mode")) is not int or row["mode"] != modes[direction]
                or row.get("bytes") != result_bytes(direction) or any(row["work"])):
            return [f"wrong rounding result, mode or allocation {label}"], []
        visits = row["markers"]
        if contour and host == "fluffy":
            def hits(source, line):
                return tuple(visits.get(k, 0) for k, _ in positions[source, line])

            # A sleeping or still warming team cannot claim a worker call.
            if hits(BINARY, 4660) == (1, 0):
                if (hits(PARALLEL, 724) != (1, int(startup))
                        or hits(PARALLEL, 584) != ((5, 4) if startup else (0, 0))
                        or hits(PARALLEL, 614)[1] + hits(PARALLEL, 621)[1] != 1
                        or any(hits(PARALLEL, line) != (0, 0)
                               for line in (512, 520, 525, 558, 559, 566, 641))):
                    return [f"wrong worker wakeup {label}"], []
                continue
        needed = requirements[changed]
        if series is not None and host == "fluffy" and not startup:
            # The final worker from the preceding empty wake can finish
            # after trace start. Require its retirement, plus four real
            # floating jobs and the ordinary exact chunk counts.
            if hits(PARALLEL, 555) == (5, 1):
                if (hits(PARALLEL, 554) != (5, 0)
                        or hits(PARALLEL, 556) != (1, 1)):
                    return [f"incomplete preceding wake {label}"], []
                needed = needed.copy()
                for (key, _), n in zip(positions[PARALLEL, 555], (5, 1), strict=True):
                    needed[key] = n
        if any(visits.get(key, 0) != n for key, n in needed.items()):
            return [f"wrong rounding dispatch or worker work {label}"], []
        subjects.append(dict(node=label, status="passed", markers=visits))
        completed.add(direction)
        previous = direction
    if contour and host == "fluffy" and series is None:
        if startup and (len(subjects) != 33 or completed != set(modes)):
            return ["incomplete rounding modes at team startup"], []
        if not startup and (len(subjects) != 1 or completed != {"up"}):
            return ["missing changed rounding on existing workers"], []
    return [], subjects


def rounding_proofs(profile, inventory, cases):
    """Keep diagnostic worker visits separate from original compiler counters."""
    specs = {
        "theburrow-native": ("unsigned long long", 32),
        "george2-native": ("unsigned long", 32),
        "bill-native": ("unsigned __int64", 24),
        "fred-native": ("unsigned __int64", 18),
    }
    if profile not in specs or not cases:
        return {}
    arg, changes = specs[profile]
    prefix = "void __cdecl " if profile.startswith(("bill-", "fred-")) else ""
    symbol = prefix + f"nvarray_parallel::set_float_control({arg})"
    rows = [row for row in inventory if row["function"] == symbol]
    if len(rows) != 1 or int(rows[0]["calls"]):
        return {}
    reason = (
        f"{profile}/rounding.json.gz recorded {changes} atomic entries at "
        "_parallel_elementwise.pxi:559. Each requires the setter at 561. "
        "The original suite count stays zero."
    )
    if profile == APPLE:
        reason += " The separate non-atomic LLVM profile recorded 29."
    return {symbol: ("observed in diagnostic", reason)}
