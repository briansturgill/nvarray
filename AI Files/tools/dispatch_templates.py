"""Check template arguments against the selected callers in each compiler build."""

from collections import defaultdict
import re
from path_contour_check import require

ARITH = "nvarray/_kernels/arithmetic.cpp"
ASSEMBLY = "nvarray/_kernels/assembly.cpp"
PLATFORM = "nvarray/_platform.pxi"
VISITOR = re.compile(
    r"^bool __cdecl nvarray_visit_numpy_rows<([^,]+), ([01]), class <lambda_([0-9a-f]{32})>>\("
)
SOURCES = {
    "double",
    "float",
    "signed char",
    "unsigned char",
    "int",
    "unsigned int",
    "short",
    "unsigned short",
    "__int64",
    "unsigned __int64",
}


def visitor_limit(source, flat):
    """The only three visitor sites are conversion, int64 checks and half expansion."""
    require(source in SOURCES and flat in (0, 1), "unknown visitor")
    orders = 1 if source in ("signed char", "unsigned char") else 2
    if not flat:
        return orders
    checks = source in ("double", "float", "unsigned __int64")
    half = 2 if source == "unsigned short" else 0
    return orders * (2 + int(checks)) + half


def visitors(functions, seen):
    groups = defaultdict(dict)
    for number, row in enumerate(functions, 1):
        match = VISITOR.match(row["function"])
        if "nvarray_visit_numpy_rows<" in row["function"]:
            require(match, "unknown MSVC visitor")
        if match:
            key = match[1], int(match[2])
            names = groups[key]
            require(
                match[3] not in names
                and row["function"].count("<lambda_" + match[3] + ">") == 2
                and row["mangled"].count("<lambda_" + match[3] + ">") == 2,
                (key, "ambiguous visitor identity"),
            )
            names[match[3]] = number
    require(
        set(groups) == {(t, f) for t in SOURCES for f in (0, 1)},
        "incomplete MSVC visitors",
    )
    out = {}
    for (source, flat), names in groups.items():
        # Check emitted lambda classes, including templates that fail the static
        # condition. Three target instantiations produce validation visitors.
        size = (10 + 2 * int(source == "unsigned short")) if flat else 2
        require(len(names) == size, (source, flat, "incomplete lambda class inventory"))
        limit = visitor_limit(source, flat)
        observed = set(names.values()) & seen
        require(
            len(observed) <= limit, (source, flat, "counterexample to visitor bound")
        )
        if len(observed) != limit:
            continue
        ids = ", ".join(map(str, sorted(observed)))
        for index in set(names.values()) - observed:
            out[index] = (
                f"_conversion.pxi:412-455 admits at most {limit} distinct visitors for "
                f"{source}, flatten={flat}. Records {ids} exhaust them. "
                "The Boolean output uses flatten=false. Double and int64 outputs use true. "
                "Only float, double and uint64 to int64 validate. Half expansion adds two uint16 "
                "visitors. Line 438 excludes swapped one-byte sources."
            )
    return out


def selectors(points, current):
    def selected(source, line, last):
        arm = [
            p
            for p in points
            if p["source"] == source and p["line"] == line and "directive" in p
        ]
        require(
            len(arm) == 1
            and arm[0]["last"] == last
            and type(arm[0]["selected"]) is bool,
            (source, line, "invalid directive"),
        )
        return arm[0]["selected"]

    flags = {
        (ASSEMBLY, n)
        for n, e in ((390, 400), (404, 408), (421, 425))
        if selected(ASSEMBLY, n, e)
    }
    flags.update(
        (ARITH, n)
        for n, e in (
            (706, 721),
            (708, 709),
            (710, 711),
            (712, 713),
            (726, 732),
            (733, 738),
            (740, 751),
        )
        if selected(ARITH, n, e)
    )
    require(
        sum((ARITH, i) in flags for i in (708, 710, 712)) == int((ARITH, 706) in flags),
        "comparison arm",
    )
    start = 8945 if current else 8943
    order = [n for n in range(start, start + 10, 2) if selected(PLATFORM, n, n + 1)]
    require(len(order) == 1, "incomplete reorder selection")
    if order[0] == start + 8:
        flags.add((PLATFORM, "reorder disabled"))
    return flags


PACKED = re.compile(
    r"^(?:[\w *]+ )?(nvarray_(?:ordered_arithmetic_(?:pair|packed)|double_compare_loop_neon|parallel::arithmetic_pair))<(\d+)(, 1, 1)?>\("
)
DENSE = re.compile(
    r"^void nvarray_dense_column_rows<([0234]), (true|false), (double|unsigned char), nvarray_strided_row_loop<\1, (\d+), (?:true|false), \3>\([^()]+\)::\{lambda\(double, double\)#1\}>\("
)
INTERLEAVE = re.compile(
    r"^void (?:__cdecl )?nvarray_interleave_group<([18]), (\d+), (true|false|0|1)>\("
)
WEIGHTED = re.compile(r"^bool (?:__cdecl )?nvarray_weighted_period_loop<[1-8]>\(")


def reason(symbol, flags):
    match = PACKED.match(symbol)
    if match and (match[3] is not None) == match[1].endswith("_packed"):
        op = int(match[2])
        if match[1].endswith("compare_loop_neon"):
            if not 8 <= op <= 13:
                return (
                    "_parallel_elementwise.pxi:87,173-176 calls the comparison template only for "
                    "packed comparisons 8 through 13. The direct cases at _platform.pxi:1293-1298 use the same range."
                )
        elif op > 3:
            return (
                "_parallel_elementwise.pxi:88-89 accepts arithmetic 0 through 3 and maps square to 2 "
                "before the pair and packed calls at 102, 106 and 126. The only other packed dispatch "
                "in _platform.pxi also uses 0 through 3."
            )
    match = INTERLEAVE.match(symbol)
    if match:
        width, n, logical = int(match[1]), int(match[2]), match[3] in ("true", "1")
        if width == 1 and logical:
            if n >= 12 and (ASSEMBLY, 421) in flags:
                return "assembly.cpp:421-425 sends byte columns with pitch >=12 to the tile before the switch. Only the dense dispatcher at 402 uses true."
            if n == 3 and (ASSEMBLY, 390) in flags:
                return "assembly.cpp:390-400 completes three Boolean columns with the interleaved vector store before the sole true call at 402."
        if (
            width == 8
            and not logical
            and n >= 6
            and n % 2 == 0
            and (ASSEMBLY, 404) in flags
        ):
            return (
                "assembly.cpp:404-408 returns through the word-pair kernel before 415. Other false calls "
                "at 279-292 have widths 1, 2, 3, 4 or 9."
            )
    match = DENSE.match(symbol)
    if match:
        width, first, op = int(match[1]), match[2] == "true", int(match[4])
        # GCC lambda #1 is the local operation at line 723. Lambda #2 belongs
        # to the outer broadcast at 766 and remains independently callable.
        if (ARITH, 726) in flags and first and width in (2, 3, 4):
            return (
                "arithmetic.cpp:674 fixes count at 2, 3 or 4. The GCC ARM first lambda at "
                "723 requires count >=8 for the true call at 729. The outer call at 766 uses a different lambda."
            )
        if 8 <= op <= 13 and (
            (ARITH, 708) in flags or ((ARITH, 710) in flags and width == 0)
        ):
            return (
                "_operator_kernels.pxi:2230-2239 requires width >=2. arithmetic.cpp:806-810 separates "
                "2, 3 and 4. The selected test at 708 or 710 sends this comparison through "
                "the paired loop before the first lambda at 723."
            )
    if (PLATFORM, "reorder disabled") in flags and WEIGHTED.match(symbol):
        return (
            "The selected else of nvarray_can_reorder_float_elements returns false. "
            "_search.pxi:1225 returns zero before period detection and 1569 short-circuits the only call."
        )
    return ""
