"""Add guard and loop counters to an isolated diagnostic checkout only."""

import json
from collections import defaultdict

from path_expressions import comprehension_loops, expression_conditions, native_inline_guard_column, statement_conditions
import re
from difflib import SequenceMatcher
from pathlib import Path

ROOT = Path(__file__).resolve().parents[2]

# Preserve physical positions before adding any diagnostic statements.
# A body mark alone records the taken outcome. Evaluation marks distinguish
# rejected guards from conditions that an earlier branch bypassed.
CYTHON = re.compile(r"^( *)(if |elif |else:|for |while ).*:\s*(?:#.*)?$")
NATIVE = re.compile(r"^\s*(?:}\s*)?(?:if|else if|while|for)\s*\(.*\)\s*\{\s*$")


DIRECTIVE = re.compile(r"^\s*#\s*(if|elif|ifdef|ifndef|else|endif)\b")
# The range fault and work counters deliberately rewrite these two source
# statements. Match them to their original positions while preserving the
# actual instrumented conditions and bodies.
RANGE_SOURCE_LINES = {
    "    elif type(start) is int and type(step) is int:\n":
        "    if type(start) is int and type(step) is int:\n",
    "        for (; i < count; ++i) { target[i] = start + static_cast<double>(i) * step; nv_audit_mark(2); }\n":
        "        for (; i < count; ++i) target[i] = start + static_cast<double>(i) * step;\n",
}
CPU_LITERAL = re.compile(r'(?<=__builtin_cpu_supports\()"[a-zA-Z0-9_.-]+"')


def native_decision(line, index):
    """Instrument single-line C++ conditions, including early returns."""
    start = re.match(r"^\s*(?:}\s*)?(?:else\s+)?if\s*\(", line)
    if not start or line.rstrip().endswith("\\"):
        return None
    depth = 1
    for i in range(start.end(), len(line)):
        depth += (line[i] == "(") - (line[i] == ")")
        if depth == 0:
            condition = line[start.end():i]
            if ";" in condition or "auto " in condition or '"' in CPU_LITERAL.sub("feature", condition):
                return None
            return (line[:start.end()] + f"nv_audit_decide({index}, static_cast<bool>("
                    + condition + "))" + line[i:])
    return None


def native_loop_decision(line, index):
    """Count successful loop conditions, including unbraced loop bodies."""
    start = re.match(r"^\s*(?:}\s*)?(for|while)\s*\(", line)
    if not start or line.rstrip().endswith("\\"):
        return None
    depth = 1
    separators = []
    for i in range(start.end(), len(line)):
        char = line[i]
        # A quoted literal, lambda or comment needs a full parser.
        if char in ('"', "'", "{", "}") or line[i:i + 2] in ("//", "/*"):
            return None
        if depth == 1 and char == ";":
            separators.append(i)
        depth += (char == "(") - (char == ")")
        if depth != 0:
            continue
        if start[1] == "for":
            if len(separators) != 2:
                return None
            before, after = separators[0] + 1, separators[1]
        else:
            if separators:
                return None
            before, after = start.end(), i
        condition = line[before:after].strip() or "true"
        if "auto " in condition:
            return None
        return (line[:before] + f"nv_audit_decide({index}, static_cast<bool>("
                + condition + "))" + line[after:])
    return None


def native_multiline_decision(lines, start, index):
    """Wrap a multiline native condition, preserving its physical lines."""
    opening = re.match(r"^\s*(?:}\s*)?(?:(?:else\s+)?if|for|while)\s*\(", lines[start])
    if not opening:
        return None
    depth = 1
    directives = []
    for end in range(start, len(lines)):
        line = lines[end]
        if line.rstrip().endswith("\\"):
            return None
        if directive := DIRECTIVE.match(line):
            kind = directive[1]
            if kind in ("if", "ifdef", "ifndef"):
                directives.append(depth)
            elif not directives or depth != directives[-1]:
                return None
            elif kind == "endif":
                directives.pop()
            continue
        if line.lstrip().startswith("#"):
            return None
        segment = line[opening.end():] if end == start else line
        segment = CPU_LITERAL.sub(lambda match: " " * len(match[0]), segment)
        for column, char in enumerate(segment):
            if char in ('"', "'", "{", "}") or segment[column:column + 2] in ("//", "/*"):
                return None
            depth += (char == "(") - (char == ")")
            if depth == 0:
                if end == start or directives:
                    return None
                original = "".join(lines[start:end + 1])
                changed = native_decision(original, index) or native_loop_decision(original, index)
                if changed is None:
                    return None
                replacements = changed.splitlines(keepends=True)
                assert len(replacements) == end - start + 1
                return replacements
    return None


def native_constexpr_body(lines, start, index, *, range_loop=False):
    """Mark selected template branches and native range-for bodies."""
    pattern = r"^\s*for\s*\(" if range_loop else r"^\s*(?:}\s*)?(?:else\s+)?if\s+constexpr\s*\("
    opening = re.match(pattern, lines[start])
    if not opening:
        return None
    depth = 1
    for end in range(start, len(lines)):
        line = lines[end]
        if line.rstrip().endswith("\\") or line.lstrip().startswith("#"):
            return None
        offset = opening.end() if end == start else 0
        for column in range(offset, len(line)):
            char = line[column]
            if char in ('"', "'", "{", "}") or line[column:column + 2] in ("//", "/*"):
                return None
            depth += (char == "(") - (char == ")")
            if depth != 0:
                continue
            if range_loop and ";" in "".join(lines[start:end]) + line[:column + 1]:
                return None
            remainder = line[column + 1:]
            if remainder.lstrip().startswith("{"):
                brace = column + 1 + remainder.index("{")
                replacement = list(lines[start:end + 1])
                replacement[-1] = line[:brace + 1] + f" nv_audit_mark({index});" + line[brace + 1:]
                return replacement
            # Wrap a simple unbraced body, retaining its original source lines.
            first = remainder.strip()
            if not first:
                first = lines[end + 1].strip() if end + 1 < len(lines) else ""
            nested_if = first.startswith("if ")
            if re.match(r"^(?:if|for|while|switch|do|#)\b", first) and not (range_loop and nested_if and first.endswith(";")):
                return None
            for last in range(end, len(lines)):
                content = lines[last][column + 1:] if last == end else lines[last]
                if any(x in content for x in ("{", "}", "//", "/*", "'", "\\")) or content.lstrip().startswith("#"):
                    return None
                if '"' in content and not content.lstrip().startswith("__asm__ volatile ("):
                    return None
                if ";" not in content:
                    continue
                if content.count(";") != 1 or not content.rstrip().endswith(";"):
                    return None
                if nested_if and last + 1 < len(lines) and lines[last + 1].lstrip().startswith("else"):
                    return None
                replacement = list(lines[start:last + 1])
                replacement[end - start] = line[:column + 1] + f" {{ nv_audit_mark({index});" + remainder
                replacement[-1] = replacement[-1].rstrip() + " }\n"
                return replacement
            return None
    return None


def build_choices(indices):
    # Only macros actually defined at their original location reach this
    # registration. Multiple translation units contribute to the same table.
    body = ["\nnamespace { struct NvAuditChoiceRegistration {",
            "    NvAuditChoiceRegistration() noexcept {"]
    for index in indices:
        body.extend([f"#ifdef NV_AUDIT_CHOICE_{index}",
                     f"        nv_audit_selected[{index}] = 1;", "#endif"])
    body.extend(["    }", "} nv_audit_register_choices; }", ""])
    return "\n".join(body)


def instrument_paths(checkout):
    package = checkout / "nvarray"
    markers = [dict(source="nvarray/_creation.pxi", line=0, native=True, statement=name)
               for name in ("copy", "block", "tail", "cast", "typed integer")]
    header = package / "_kernels" / "audit_counters.h"
    choices = []
    translation_units = []
    original_positions = {}
    fused = {name for path in package.glob("*.pxi")
             for name in re.findall(r"^ctypedef fused (\w+):", path.read_text(), re.MULTILINE)}
    for source in sorted(package.rglob("*")):
        if source.suffix not in (".pxi", ".h", ".cpp") or source.name == "_core.cpp":
            continue
        relative = source.relative_to(checkout).as_posix()
        lines = source.read_text().splitlines(keepends=True)
        original = (ROOT / relative).read_text().splitlines(keepends=True)
        mapped_source = ([RANGE_SOURCE_LINES.get(line, line) for line in lines]
                         if relative == "nvarray/_creation.pxi" else lines)
        locations = {j + k + 1: i + k + 1
                     for i, j, count in SequenceMatcher(None, original, mapped_source, autojunk=False).get_matching_blocks()
                     for k in range(count)}
        output = []
        conditions = defaultdict(list)
        edits = defaultdict(list)
        multiline_statements = {}
        comprehensions = defaultdict(list)
        if source.suffix == ".pxi":
            for loop in comprehension_loops("".join(lines)):
                comprehensions[loop.line].append(loop)
            multiline_statements = dict(statement_conditions("".join(lines)))
            for condition in expression_conditions("".join(lines)):
                if not any(re.search(r"\b" + re.escape(name) + r"\b", condition.text)
                           for name in fused if name != "_clip_bound_type"):
                    conditions[condition.line].append(condition)
        cpp = source.suffix != ".pxi"
        preceding = ""
        active, pending, multi = [], None, {}
        wrapped_ends = set()
        switches = []
        mapped = {}
        native_replacements = {}
        for number, line in enumerate(lines, 1):
            statement = line.strip()
            position = locations.get(number, 0)
            leading_expression = False
            if not cpp:
                for loop in comprehensions[number]:
                    index = len(markers)
                    markers.append(dict(source=relative, line=position, column=loop.column,
                                        statement=statement, native=False, kind="loop"))
                    edits[loop.end[0]].append((loop.end[1], f" if nv_audit_loop({index}) "))
                for condition in conditions[number]:
                    index = len(markers)
                    markers.append(dict(source=relative, line=position, column=condition.column,
                                        statement=statement, native=False, evaluated=True))
                    markers.append(dict(source=relative, line=position, column=condition.column,
                                        statement=statement, native=False))
                    edits[condition.start[0]].append((condition.start[1], f"nv_audit_decide({index}, "))
                    edits[condition.end[0]].append((condition.end[1], ") "))
                    leading_expression |= condition.column == 0
                for column, insertion in sorted(edits[number], reverse=True):
                    line = line[:column] + insertion + line[column:]
            if position:
                mapped[len(output) + 1] = position
            output.append(line)
            if number in native_replacements:
                output[-1] = native_replacements[number]
                if cpp and (decision := native_decision(output[-1], len(markers))) is not None:
                    output[-1] = decision
                    markers.append(dict(source=relative, line=position, statement=statement, native=True, evaluated=True))
                    markers.append(dict(source=relative, line=position, statement=statement, native=True))
                continue
            if leading_expression:
                continue
            if number in wrapped_ends:
                code, marker, comment = line.partition("#")
                code = code.rstrip()
                assert code.endswith(":")
                output[-1] = code[:-1] + "):" + (" " + marker + comment.rstrip() if marker else "") + "\n"
                continue
            if source.suffix == ".pxi" and line.strip() in ('"""', 'r"""'):
                cpp = not cpp if cpp or preceding.startswith("cdef extern from") else False
            preceding = line.strip()
            if cpp and (directive := DIRECTIVE.match(line)):
                op = directive[1]
                if op in ("else", "elif", "endif"):
                    previous = active.pop()
                    markers[previous]["last"] = position - 1
                if op != "endif":
                    pending = len(markers)
                    choices.append(pending)
                    active.append(pending)
                    markers.append(dict(source=relative, line=position, native=True,
                                        statement=statement, directive=op))
            if pending is not None:
                if not line.rstrip().endswith("\\"):
                    output.append(f"    #define NV_AUDIT_CHOICE_{pending} 1\n")
                    pending = None
                continue

            if cpp:
                indent = len(line) - len(line.lstrip())
                if line.lstrip().startswith("}"):
                    while switches and indent <= switches[-1][0]:
                        switches.pop()
                switch = re.fullmatch(r"( *)switch\s*\((\w+)\)\s*\{\s*", line)
                if switch:
                    index = len(markers)
                    state = f"nv_audit_switch_{index}"
                    output[-1] = (
                        f"{switch[1]}switch (auto {state} = nv_audit_switch_begin({index}, "
                        f"{switch[2]}); {state}.value) {{\n"
                    )
                    switches.append((indent, index, state))
                    markers.append(dict(source=relative, line=position, statement=statement,
                                        native=True, switch=True))
                    continue
                label = re.match(r"^(\s*)(case\s+(-?\d+|'[^']')|default)\s*:", line)
                if switches and label:
                    _, parent, state = switches[-1]
                    index = len(markers)
                    call = (f"nv_audit_switch_case({index}, {state}, {label[3]});"
                            if label[3] else f"if (!{state}.matched) nv_audit_mark({index});")
                    output[-1] = line[:label.end()] + " " + call + line[label.end():]
                    markers.append(dict(source=relative, line=position, statement=statement,
                                        native=True, switch_parent=parent))
                    continue

            # This loop builds the immutable unit-range table during
            # constant evaluation. A runtime counter would make its
            # constexpr initializer ill-formed.
            if (relative == "nvarray/_creation.pxi"
                    and line.strip() == "for (int i = 0; i < size; ++i) values[i] = i;"):
                continue
            if cpp and relative == "nvarray/_conversion.pxi" and statement.startswith("if (!nvarray_visit_numpy_rows<Source, true>(buffer, []("):
                # The condition includes a lambda with nested statements.
                # Keep its contents intact and mark evaluation and rejection
                # at the original outer if statement.
                end = next(i for i in range(number, len(lines)) if lines[i].strip() == "})) return false;")
                index = len(markers)
                indent = line[:len(line) - len(line.lstrip())]
                output.insert(-1, indent + f"nv_audit_mark({index});\n")
                mapped[len(output)] = position
                native_replacements[end + 1] = lines[end].replace("})) return false;", f"}})) {{ nv_audit_mark({index + 1}); return false; }}")
                markers.append(dict(source=relative, line=position, statement=statement, native=True, evaluated=True))
                markers.append(dict(source=relative, line=position, statement=statement, native=True))
                continue
            if cpp and (changed := native_decision(line, len(markers))
                        or native_loop_decision(line, len(markers))) is not None:
                output[-1] = changed
                markers.append(dict(source=relative, line=position, statement=statement,
                                    native=True, evaluated=True))
            elif cpp and (changed_lines := native_constexpr_body(lines, number - 1, len(markers), range_loop=True)) is not None:
                output[-1] = changed_lines[0]
                native_replacements.update({number + i: value for i, value in enumerate(changed_lines[1:], 1)})
                # The common tail below registers the loop body and any inline guard.
            elif cpp and re.fullmatch(r"\s*do\s*\{\s*", line):
                output[-1] = line.rstrip() + f" nv_audit_mark({len(markers)});\n"
            elif cpp and (changed_lines := native_constexpr_body(lines, number - 1, len(markers))) is not None:
                output[-1] = changed_lines[0]
                native_replacements.update({number + i: value for i, value in enumerate(changed_lines[1:], 1)})
                markers.append(dict(source=relative, line=position, statement=statement,
                                    native=True, compiletime=True))
                continue
            elif cpp and (changed_lines := native_multiline_decision(lines, number - 1, len(markers))) is not None:
                output[-1] = changed_lines[0]
                native_replacements.update({number + i: value for i, value in enumerate(changed_lines[1:], 1) if value != lines[number + i - 1]})
                markers.append(dict(source=relative, line=position, statement=statement,
                                    native=True, evaluated=True))
            elif cpp and NATIVE.fullmatch(line):
                output[-1] = line.rstrip() + f" nv_audit_mark({len(markers)});\n"
            elif not cpp and number in multi:
                indent, index = multi[number]
                output.append(indent + f"    nv_audit_mark({index})\n")
                continue
            elif not cpp and number in multiline_statements:
                match = re.match(r"^( *)(if|elif)\s+", line)
                assert match is not None
                end = multiline_statements[number]
                condition = " ".join(lines[number - 1:end])
                if match[2] == "elif" and not any(
                    re.search(r"\b" + re.escape(name) + r"\b", condition) for name in fused
                ):
                    index = len(markers)
                    output[-1] = re.sub(r"^( *)elif\s+", r"\1elif nv_audit_decide(" + str(index) + ", ", line, count=1)
                    wrapped_ends.add(end)
                    markers.append(dict(source=relative, line=position, statement=statement,
                                        native=False, evaluated=True))
                    markers.append(dict(source=relative, line=position, statement=statement, native=False))
                else:
                    if match[2] == "if":
                        output.insert(-1, match[1] + f"nv_audit_mark({len(markers)})\n")
                        mapped[len(output)] = position
                        markers.append(dict(source=relative, line=position, statement=statement,
                                            native=False, evaluated=True))
                    multi[end] = match[1], len(markers)
                    markers.append(dict(source=relative, line=position, statement=statement,
                                        native=False))
                continue
            elif not cpp and (match := CYTHON.fullmatch(line)):
                if line.lstrip().startswith("elif ") and not any(
                    re.search(r"\b" + re.escape(name) + r"\b", line) for name in fused
                ):
                    code, marker, comment = line.partition("#")
                    code = code.rstrip()
                    if code.endswith(":"):
                        index = len(markers)
                        output[-1] = re.sub(r"^( *)elif\s+", r"\1elif nv_audit_decide(" + str(index) + ", ", code[:-1], count=1) + "):" + (" " + marker + comment.rstrip() if marker else "") + "\n"
                        markers.append(dict(source=relative, line=position, statement=statement,
                                            native=False, evaluated=True))
                        markers.append(dict(source=relative, line=position, statement=statement, native=False))
                        continue
                if line.lstrip().startswith("if "):
                    output.insert(-1, match[1] + f"nv_audit_mark({len(markers)})\n")
                    mapped[len(output)] = position
                    markers.append(dict(source=relative, line=position, statement=statement,
                                        native=False, evaluated=True))
                output.append(match[1] + f"    nv_audit_mark({len(markers)})\n")
            else:
                continue
            markers.append(dict(source=relative, line=position,
                                statement=statement, native=cpp))
            if cpp and (column := native_inline_guard_column(line)) is not None:
                match = re.search(r"\bif\s*\(", output[-1])
                assert match is not None
                index = len(markers)
                changed = native_decision(output[-1][match.start():], index)
                assert changed is not None
                output[-1] = output[-1][:match.start()] + changed
                point = dict(source=relative, line=position, column=column, kind="guard",
                             statement=line[column - 1:].strip(), native=True)
                markers.append(dict(**point, evaluated=True))
                markers.append(point)
        if active:
            raise RuntimeError(f"Unbalanced build guards in {source}")
        if source.suffix == ".cpp":
            output.insert(0, '#include "audit_counters.h"\n')
            mapped = {k + 1: v for k, v in mapped.items()}
            translation_units.append(source)
        original_positions[relative] = mapped
        source.write_text("".join(output))

    (checkout / "native-lines.json").write_text(json.dumps(original_positions))
    registration = build_choices(choices)
    for source in translation_units:
        with source.open("a") as output:
            output.write(registration)
    header.write_text("""#pragma once
#include <atomic>
#include <cstdint>

inline unsigned char nv_audit_selected[COUNT]{};
inline std::atomic<bool> nv_audit_enabled{false};
inline std::atomic<uint64_t> nv_audit_visits[COUNT]{};
inline void nv_audit_mark(unsigned site, uint64_t amount = 1) noexcept {
    if (nv_audit_enabled.load(std::memory_order_relaxed))
        nv_audit_visits[site].fetch_add(amount, std::memory_order_relaxed);
}
inline bool nv_audit_loop(unsigned site) noexcept {
    nv_audit_mark(site);
    return true;
}
inline bool nv_audit_decide(unsigned site, bool condition) noexcept {
    nv_audit_mark(site);
    if (condition) nv_audit_mark(site + 1);
    return condition;
}
template<class T> struct NvAuditSwitch {
    T value;
    bool matched;
};
template<class T>
inline NvAuditSwitch<T> nv_audit_switch_begin(unsigned site, T value) noexcept {
    nv_audit_mark(site);
    return {value, false};
}
template<class T, class U>
inline void nv_audit_switch_case(unsigned site, NvAuditSwitch<T>& state, U value) noexcept {
    if (state.value == value) {
        state.matched = true;
        nv_audit_mark(site);
    }
}
inline void nv_audit_enable(bool enabled) noexcept {
    nv_audit_enabled.store(enabled, std::memory_order_relaxed);
}
inline uint64_t nv_audit_read(unsigned site) noexcept {
    return nv_audit_visits[site].exchange(0, std::memory_order_relaxed);
}
""".replace("COUNT", str(len(markers))))
    core = package / "_core.pyx"
    core.write_text('''cdef extern from "_kernels/audit_counters.h" nogil:
    unsigned char nv_audit_selected[]
    void nv_audit_enable(bint) noexcept
    void nv_audit_mark(unsigned int) noexcept
    bint nv_audit_loop(unsigned int) noexcept
    bint nv_audit_decide(unsigned int, bint) noexcept
    unsigned long long nv_audit_read(unsigned int) noexcept

''' + core.read_text() + '''
def _probe_division(nvarray left, nvarray right, nvarray out):
    # Expose the returned prefix separately from public dispatch.
    assert left.dtype is right.dtype is out.dtype is float
    assert left.shape == right.shape == out.shape and left.ndim == 1
    assert _is_contiguous(left) and _is_contiguous(right) and _is_contiguous(out)
    _float_array_divide(<double*>left._storage.data + left._offset,
                        <double*>right._storage.data + right._offset,
                        <double*>out._storage.data + out._offset, left.size)

def _trace_choices():
    return [i for i in range(COUNT) if nv_audit_selected[i]]

def _trace_start():
    nv_audit_enable(True)

def _trace_end():
    cdef unsigned int site
    cdef unsigned long long count
    nv_audit_enable(False)
    result = {}
    for site in range(COUNT):
        count = nv_audit_read(site)
        if count:
            result[site] = count
    return result
'''.replace("COUNT", str(len(markers))))
    with core.open("a") as output:
        output.write('\ncdef extern from *:\n    """\n' + registration + '\n    """\n')
    (checkout / "path-sites.json").write_text(json.dumps(markers))


def instrument_range(checkout):
    path = checkout / "nvarray/_creation.pxi"
    source = path.read_text()

    def inject(anchor, replacement):
        nonlocal source
        if source.count(anchor) != 1:
            raise RuntimeError(f"Range diagnostic anchor changed: {anchor}")
        source = source.replace(anchor, replacement)

    inject("        result._set(i, start + i * step)",
           "        result._set(i, start + i * step)\n        _audit_work[28] += 1")
    inject("        and (dtype is None or dtype is int or dtype is float or dtype is bool)",
           "        and _audit_fault[0] != 3\n"
           "        and (dtype is None or dtype is int or dtype is float or dtype is bool)")
    inject("    if type(start) is int and type(step) is int:",
           "    if _audit_fault[0] == 3:\n        pass\n"
           "    elif type(start) is int and type(step) is int:")
    inject("                nvarray_fill_float_range(<double*>result._storage.data, n, 0.0, 1.0)",
           """                nvarray_fill_float_range(<double*>result._storage.data, n, 0.0, 1.0)
                if n and _audit_fault[0] == 4:
                    (<double*>result._storage.data)[n-1] = -1.0""")
    inject("        memcpy(target, prefix.values, count * sizeof(T));",
           "        memcpy(target, prefix.values, count * sizeof(T)); nv_audit_mark(0, count);")
    inject("                    indices[j] += lanes;",
           "                    nv_audit_mark(1); indices[j] += lanes;")
    inject("        for (; i < count; ++i) target[i] = start + static_cast<double>(i) * step;",
           "        for (; i < count; ++i) { target[i] = start + static_cast<double>(i) * step; nv_audit_mark(2); }")
    inject("                boolean[i] = value != 0.0;\n            }",
           "                boolean[i] = value != 0.0;\n            }\n            nv_audit_mark(3);")
    inject("reinterpret_cast<uint64_t *>(target)[i + j] = base + offsets[j];",
           "{ reinterpret_cast<uint64_t *>(target)[i + j] = base + offsets[j]; nv_audit_mark(4); }")
    inject("reinterpret_cast<uint64_t *>(target)[i] = static_cast<uint64_t>(start) + i * stride;",
           "{ reinterpret_cast<uint64_t *>(target)[i] = static_cast<uint64_t>(start) + i * stride; nv_audit_mark(4); }")
    for anchor, value in (
        ("                    memset(truth + 1, 1, n - 1)", "n"),
        ("                    truth[i] = (first + i * stride) != 0", "1"),
        ("                        real[i] = nvarray_int64_to_double(first + i * stride)", "1"),
    ):
        inject(anchor, anchor + "\n" + " " * (len(anchor) - len(anchor.lstrip())) + "_audit_work[29] += " + value)
    path.write_text(source)


def division_controls(checkout, module):
    import numpy as np
    from nvarray import _core

    records = []
    for n in (1, 7, *range(8, 24), 33, 65, 1025):
        a = np.arange(1., n + 1.) + .125
        b = np.arange(n + 1., 1., -1.)
        left, right, out = module.array(a), module.array(b), module.full(n, -1.)
        for direct in (False, True):
            _core._audit_reset()
            _core._trace_start()
            if direct:
                _core._probe_division(left, right, out)
            else:
                assert module.divide(left, right, out=out) is out
            markers = _core._trace_end()
            _, work = _core._audit_counts()
            np.testing.assert_array_equal(out, a / b)
            if direct:
                assert work[2] == 1 and work[3] + work[4] == n
                if not _core._common_kernels:
                    assert work[3] == n // 8 * 8, (n, work)
            records.append(dict(size=n, direct=direct, prefix=work[3], tail=work[4],
                                markers=markers, values_match=True))
            out[:] = -1.
    (checkout / "division-work.json").write_text(json.dumps(records))


def range_controls(checkout, module):
    import numpy as np
    from benchmarks import ranges
    from tests.test_arange import test_arange_stop
    from nvarray import _core

    records = []
    for size, name, args, options in ranges.cases(sweep=True):
        reference, run = ranges.pair(module, size, name, args, options)
        expected = reference()
        _core._audit_reset()
        _core._trace_start()
        result = run()
        markers = _core._trace_end()
        _, work = _core._audit_counts()
        np.testing.assert_array_equal(np.asarray(result), expected, strict=True)
        completed = dict(zip(("copy", "block", "tail", "cast"), (markers.get(i, 0) for i in range(4))))
        completed["typed"] = work[29] + markers.get(4, 0)
        assert sum(completed.values()) == size, (size, name, completed)
        records.append(dict(case=name, size=size, args=repr(args), options=repr(options),
                            completed=completed, allocations=work[30], bytes=work[31],
                            object_gets=work[32], object_sets=work[33],
                            kind=result.dtype.__name__, python_elements=work[28],
                            values_match=True, markers=markers))
        assert work[28] == 0 and work[30] == 1 and work[32:] == [0, 0], records[-1]
        assert work[31] == max(1, size) * np.dtype(result.dtype).itemsize
    try:
        _core._audit_reset(3)
        ranges.pair(module, 576, "float dtype", (576,), {"dtype": float})
        assert _core._audit_counts()[1][28] == 576
        _core._audit_reset(4)
        try:
            test_arange_stop(module.arange, 576, float)
        except AssertionError:
            pass
        else:
            raise AssertionError("Last-lane mutation survived test_arange_stop")
    finally:
        _core._audit_reset()
    division_controls(checkout, module)
    (checkout / "range-work.json").write_text(json.dumps(records, indent=2))


def mutation_controls(checkout, nv):
    """Run known-bad results through real assertions in the isolated checkout."""
    from types import SimpleNamespace
    from tests import test_public_paths as public
    from tests.test_arange import test_arange_stop
    from tests.test_path_contracts import test_map_sentinels_and_overlapping_views
    from nvarray import _core

    results = []
    for family, name, change in [
        ("creation", "arange", "wrong_dtype"),
        ("storage", "copy", "swap"),
        ("binary", "subtract", "swap"),
        ("math", "sqrt", "tail"),
        ("reduction", "sum", "tail"),
        ("assembly", "stack", "swap"),
    ]:
        api = "nvarray." + name
        kind, operation, signature = public.ENTRIES[api]
        calls = []

        def mutant(*args, **kwargs):
            if change == "wrong_dtype":
                kwargs.pop("dtype")
            result = operation(*args, **kwargs)
            calls.append(1)
            if change == "swap":
                result[0], result[1] = result[1].copy() if result.ndim > 1 else result[1], (
                    result[0].copy() if result.ndim > 1 else result[0])
            if change == "tail":
                result[-1] = -998.
            return result

        def test(target):
            if name == "arange":
                test_arange_stop(target, 576, float)
            else:
                public.ENTRIES[api] = kind, target, signature
                public.test_public_path(SimpleNamespace(node=SimpleNamespace(user_properties=[])), api)

        try:
            test(operation)
            try:
                test(mutant)
            except AssertionError as error:
                assert len(calls) == 1
                results.append(dict(family=family, name=name, mutation=change, activated=True,
                                    clean=True, assertion=type(error).__name__))
            else:
                raise AssertionError(f"Mutation survived: {api} {change}")
        finally:
            public.ENTRIES[api] = kind, operation, signature

    # Interpose at the output boundary, leaving the real guard and stores intact.
    original = nv.add
    allocate = nv.full
    for fault in ("shifted-overlap", "sentinel"):
        calls = []

        buffers = []

        def remember(*args, **kwargs):
            result = allocate(*args, **kwargs)
            buffers.append(result)
            return result

        def corrupt(left, right, *, out):
            result = original(left, right, out=out)
            if fault == "shifted-overlap" and out.strides[0] > 0:
                result[-1] = -42.
                calls.append(1)
            if fault == "sentinel" and out.strides[0] < 0:
                buffers[-1][0] = -42.
                calls.append(1)
            return result

        test_map_sentinels_and_overlapping_views("add", float, 17)
        try:
            nv.full, nv.add = remember, corrupt
            test_map_sentinels_and_overlapping_views("add", float, 17)
        except AssertionError as error:
            assert len(calls) == 1
            results.append(dict(family="storage", name="add", mutation=fault,
                                activated=True, clean=True, assertion=type(error).__name__))
        else:
            raise AssertionError(f"Mutation survived: {fault}")
        finally:
            nv.full, nv.add = allocate, original

    from benchmarks import ranges
    import timeit
    import statistics
    observations = []
    try:
        for fault in (0, 3):
            _core._audit_reset(fault)
            _, run = ranges.pair(nv, 576, "float dtype", (576,), {"dtype": float})
            count = _core._audit_counts()[1][28]
            assert count == (576 if fault else 0)
            times = timeit.repeat(run, number=50, repeat=5)
            observations.append(dict(fault=fault, size=576, python_elements=count,
                                     values_match=True, ns=statistics.median(times) * 2e7))
    finally:
        _core._audit_reset()
    from tests.test_path_contracts import test_range_zero_sign_before_and_after_typed_fill
    original = nv.arange
    calls = []

    def wrong_sign(*args, **kwargs):
        result = original(*args, **kwargs)
        result[0] = 0.0
        calls.append(1)
        return result

    test_range_zero_sign_before_and_after_typed_fill(-0.0, 1)
    try:
        nv.arange = wrong_sign
        test_range_zero_sign_before_and_after_typed_fill(-0.0, 1)
    except AssertionError:
        assert calls == [1]
        results.append(dict(family="creation", name="arange", mutation="zero-sign",
                            activated=True, clean=True, assertion="AssertionError"))
    else:
        raise AssertionError("Wrong zero sign survived")
    finally:
        nv.arange = original

    import numpy as np
    source = nv.arange(576, dtype=float)
    out = nv.empty(576)
    for temporary in (False, True):
        _core._audit_reset()
        result = nv.negative(source.copy() if temporary else source, out=out)
        counts = _core._audit_counts()[1]
        assert result is out and np.array_equal(result, -np.arange(576.0))
        assert counts[30:32] == ([1, 4608] if temporary else [0, 0]), counts
    try:
        assert counts[30:32] == [0, 0], "unexpected storage allocation"
    except AssertionError as error:
        results.append(dict(family="math", name="negative", mutation="temporary",
                            activated=True, clean=True, assertion=type(error).__name__))
    else:
        raise AssertionError("Additional full temporary survived")
    (checkout / "faults.json").write_text(json.dumps(
        dict(results=results, work=observations), indent=2))


def guard_controls(checkout, nv):
    """Prove work in the exact loops identified by the generated-C++ scan."""
    import numpy as np
    import warnings
    from benchmarks import guard_cases
    from nvarray import _core

    sites = json.loads((checkout / "path-sites.json").read_text())

    selected = set(_core._trace_choices())
    assert selected, "no build predicates observed"
    for i, site in enumerate(sites):
        if "directive" in site:
            site["selected"] = i in selected
    (checkout / "path-sites.json").write_text(json.dumps(sites))

    def slot(name, anchor, statement):
        source = "nvarray/" + name
        original = (ROOT / source).read_text().splitlines()
        matches = [i for i, r in enumerate(sites)
                   if r["source"] == source and r["statement"] == statement and r["line"]
                   and any(anchor in line for line in original[r["line"]:r["line"]+5])]
        if len(matches) != 1:
            raise AssertionError((source, anchor, matches))
        return matches[0]

    assignment = slot("_array.pxi", "self._set(self._linear_offset(i), value)", "for i in range(size):")
    address_set = slot("_operator_kernels.pxi", "addresses.add(address + byte)", "for i in range(left.size):")
    scan = slot("_binary_math.pxi", "integer_source[i] > ", "for i in range(size):")
    plane = slot("_vector.pxi", "x = _read_int", "for i in range(3, count):")
    wide = slot("_vector.pxi", "nx * (a._get", "for i in range(3, n):")
    empty = slot("_reductions.pxi", "accelerated._storage.data", "for i in range(_array_size(accelerated)):")
    records = []
    for label, n, op, scalar, reverse, reuse in guard_cases.cases():
        numpy_run, run = guard_cases.pair(nv, n, op, scalar, reverse, reuse)
        with warnings.catch_warnings():
            warnings.simplefilter("ignore", RuntimeWarning)
            expected = numpy_run()
            _core._audit_reset()
            _core._trace_start()
            result = run()
            marks = _core._trace_end()
        np.testing.assert_array_equal(np.asarray(result), np.asarray(expected), strict=True)
        if reuse and op != "divmod":
            assert result is run.keywords["out"]
        assert marks.get(assignment, 0) == 0 and marks.get(address_set, 0) == 0
        counts = [marks.get(i, 0) for i in (scan, plane, wide, empty)]
        assert counts == [n if op == "logical_and" and type(scalar) is float else 0, n - 3 if op == "coplanar" else 0,
                          0, n if op == "mean" else 0], (label, n, counts)
        work = _core._audit_counts()[1]
        records.append(dict(name=label, size=n, marks=marks, counts=counts,
                            allocations=work[30], bytes=work[31], object_gets=work[32], object_sets=work[33]))
    data = nv.array([[0, 0, 0], [1, 0, 0], [0, 1, 0], [1, 2, 0], [2**62, 2, 1]])
    _core._trace_start()
    assert nv.coplanar(data) is False
    marks = _core._trace_end()
    assert marks[plane] == marks[wide] == 2
    (checkout / "guard-work.json").write_text(json.dumps(
        dict(records=records, late_exact_replay=marks[wide]), indent=2))
