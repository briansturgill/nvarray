During optimization work, record worthwhile techniques in AI Files/DEVELOPMENT_ISSUES.md as soon as they are discovered.

When adding, removing, or changing a public function, method, or argument:

- Update all affected tests and benchmarks in the same change. Remove obsolete cases and update benchmark inputs, expected results, and report labels as needed.
- Add benchmarks for public calls and operations when coverage is missing.
- Check the behavior of each affected argument within reason. Cover representative valid inputs, defaults, relevant edge cases, and invalid inputs or argument combinations that should raise an error.
- Update the affected documentation and docstrings. Start each public callable's docstring with a succinct standalone sentence describing what the call does. pdoc3 uses this opening sentence in the API reference.
