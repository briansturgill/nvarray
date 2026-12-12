"""Write public nvarray names, types, and full docstrings to qh_data.csv."""

import csv
import inspect

import nvarray

# Public function forms of array operators, including aliases.
OPERATOR_NAMES = {
    "abs",
    "absolute",
    "add",
    "subtract",
    "multiply",
    "matmul",
    "divide",
    "true_divide",
    "floor_divide",
    "mod",
    "remainder",
    "divmod",
    "pow",
    "power",
    "negative",
    "positive",
    "bitwise_and",
    "bitwise_or",
    "bitwise_xor",
    "invert",
    "bitwise_invert",
    "bitwise_not",
    "left_shift",
    "right_shift",
    "equal",
    "not_equal",
    "less",
    "less_equal",
    "greater",
    "greater_equal",
}


def public_type(namespace, name, value):
    """Classify a public object, including Cython methods and properties."""
    if inspect.ismodule(value):
        return "module"
    if inspect.isclass(value):
        return "class"
    if inspect.isdatadescriptor(value):
        return "property"
    if inspect.isroutine(value):
        if inspect.ismethod(value) or not inspect.ismodule(namespace):
            return "method"
        if name in OPERATOR_NAMES:
            return "operator"
        return "function"
    if type(value).__module__.startswith("nvarray."):
        return "namespace"
    return "constant"


def public_docs(namespace, prefix="nvarray"):
    """Yield all public access paths, including aliases and re-exports."""
    for name in sorted(dir(namespace)):
        if name.startswith("_"):
            continue

        value = getattr(namespace, name)
        path = f"{prefix}.{name}"
        # Constants have per-name documentation instead of a useful __doc__.
        description = None
        if namespace is nvarray or namespace is nvarray.arrays:
            description = nvarray.arrays.__pdoc__.get(name)
        if isinstance(description, str):
            doc = description
        else:
            doc = inspect.getdoc(value) or ""
        kind = public_type(namespace, name, value)
        yield path, kind, doc, value

        # Include imported modules by name and expand only those in nvarray.
        if kind == "module":
            expand = value.__name__.startswith("nvarray.")
        elif kind == "class":
            expand = value.__module__.startswith("nvarray.")
        else:
            expand = kind == "namespace"
        if expand:
            yield from public_docs(value, path)


def csv_rows():
    """Prefer the category path when it documents the same public name."""
    yield "nvarray", "module", inspect.getdoc(nvarray)
    entries = list(public_docs(nvarray))
    category_prefixes = tuple(
        f"{path}."
        for path, kind, _, value in entries
        if kind == "module" and value.__name__ == path
    )
    category_entries = {}
    for path, kind, doc, value in entries:
        for prefix in category_prefixes:
            if path.startswith(prefix):
                relative_name = path.removeprefix(prefix)
                category_entries.setdefault((relative_name, kind, doc), []).append(
                    value
                )
                break

    for path, kind, doc, value in entries:
        if kind == "module" or path.startswith(category_prefixes):
            yield path, kind, doc
            continue
        relative_name = path.removeprefix("nvarray.")
        candidates = category_entries.get((relative_name, kind, doc), ())
        if not any(
            value is candidate or (kind == "method" and value == candidate)
            for candidate in candidates
        ):
            yield path, kind, doc


if __name__ == "__main__":
    with open("qh_data.csv", "w", encoding="utf-8", newline="") as output:
        writer = csv.writer(output, quoting=csv.QUOTE_ALL)
        writer.writerows(csv_rows())
