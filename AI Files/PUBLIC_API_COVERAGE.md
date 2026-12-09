# Public API coverage checklist

[PUBLIC_API_COVERAGE.csv](PUBLIC_API_COVERAGE.csv) is the working checklist for
reviewing public tests, arguments, operators, constants, docstrings, and
benchmarks. It contains one entry row for each public path and an additional
row for every introspectable argument.

The inventory includes package exports, category-module exports, array methods
and properties, public Python operators, and the random and linear algebra
namespaces. Aliases retain separate rows so keyword and entry-point behavior
can be checked. Their evidence may link to a shared parameterized test.
Re-exported Python modules and built-in type aliases have explicit upstream
deferral notes.

## Review each row

Use the following statuses.

- `needs review` means its assertions and coverage have not been checked.
- `reviewed` means relevant behavior has been checked and evidence is linked.
- `deferred` means a specific reason has been recorded for later discussion.

Link evidence using repository paths, test names, and parameter cases.
Fill the functional, default, nondefault, edge, invalid, and interaction
columns where applicable. Write `not applicable` with a short reason when
a dimension has no sensible test. Check supported dtypes and layouts,
broadcasting, sharing and copying, and output overlap where relevant.

The candidate columns contain textual matches from test bodies and
decorators. They are navigation aids. They can miss dynamically selected calls
or include incidental references. Neither a match nor a passing benchmark
establishes argument or edge-case coverage.

The benchmark column should identify the timed case in
`tests/test_benchmark.py`, `tests/test_full_benchmark.py`,
`tests/test_public_arguments.py`, `tests/test_output_api.py`, or
`benchmarks/full_benchmark.py`. Constants, properties, and upstream exports can have
an explicit applicability note. Add a benchmark when a native call or
operation lacks one.

The docstring column records the review of its opening description and
argument documentation. The opening sentence must describe the call
succinctly.

## Refresh and check

Run these commands from the repository root using the built extension.

```sh
./bin/python "AI Files/tools/public_api_checklist.py"
./bin/python "AI Files/tools/public_api_checklist.py" --check
```

Refreshing preserves manually entered evidence for existing rows. A signature
or member-kind change resets the status to `needs review` and records why.
New entries start with `needs review`. Removed rows are printed before the
CSV is written. The check command reports new or removed entries and changed
signatures without writing.

The review is complete when every entry and argument row is either reviewed
with evidence or deferred with a specific reason.

The current pass records 1,750 reviewed rows and seven upstream deferrals.
The deferred rows are the re-exported Python modules `builtins`,
`itertools`, `math`, `numbers`, `operator`, `sys`, and `warnings`.
Their upstream internals are outside the native array behavior covered here.
The test suite checks inventory drift and requires evidence or an explicit
deferral for every row. These checks validate the checklist structure.
The evidence columns record the behavioral review.

`tests/test_public_arguments.py` exercises explicit argument scenarios at two
sizes, with paired NumPy timings and assertions for values, shapes, and
dtypes. Setup stays outside the timed operation except the fresh iterator
required by each `fromiter` invocation. Separate checks verify buffer offsets
and sparse-grid sharing. These cases run through `benchmarks/full_benchmark.py` and
appear in the current benchmark report.

The completed API tasks and remaining architectural limitations are recorded in
[TODO.md](../TODO.md). `tests/test_todo_api.py` checks their argument and edge
behavior. `tests/test_output_api.py` pairs output-reuse benchmarks with NumPy
and checks conversion rules, broadcast shapes, readonly destinations, and
shifted or reversed overlaps.
