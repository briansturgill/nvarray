# Rules for nvarray code

For anyone, person or AI, who writes or changes nvarray code.
Each rule says where it came from:

- **Owner**: decided by the owner.
- **Suggested**: Claude's proposal. The owner hasn't confirmed it.

## 1. General rules (Owner)

1. Always use a venv.
2. Code should look handwritten, like a person wrote it.
3. Comments are good, but not verbose.
4. Python functions have full typing and a docstring.
5. Keep docstrings brief. One line is often enough, plus anything that differs
   from NumPy in that function. Don't repeat what is true everywhere, such as
   how ints convert.
6. Format with the owner's black, which handles Cython. Use no other formatter.
7. The API is settled. Don't add, remove or rename functions or arguments.
   If one looks wrong, ask.

## 2. Numbers (Owner)

**Python at the door, machine inside, Python out the door.**

Coming in:

- Outside types are Python `float`, `int` and `bool`. Numbers convert and promote
  as Python's do.
- Bools and numbers never mix silently (Owner). Storing one in an array of the
  other, or building an array from both, raises `TypeError`. A caller who names
  the type, with `dtype=` or `astype()`, gets the conversion.
- An int meeting a float array becomes a float64 directly. It never passes
  through int64 on the way.
- A number that can't be converted raises what Python raises: `OverflowError`
  for an int that is too big.
- An int too big for int64 raises against an int array when the answer would be
  int64. If the answer is float64, it converts to float64 instead.

Inside:

- Everything is float64, int64 or a one-byte bool.
- An nvarray is never of mixed type. Check the type once, at the start, and
  never again.
- The math stays machine-like. int64 wraps, and an int compared with a float is
  compared as float64.
- Bools take boolean operators and comparisons, nothing else (Owner). `& | ^ ~`
  work between bools, comparisons and `logical_and` and the like also with numbers.
  All other math raises `TypeError`, with a bool on either side, and says what to
  write instead. A single `True` or `False` is no exception. Counting, choosing
  and moving stay: `sum`, `mean`, `cumsum`, `any`, `all`, `where`, masks, sorting.
- NaN is NaN. Nobody cares which NaN bits come back.
- Signaling NaNs don't matter either. They get no tests and no code of their own.
- When Python's rules don't apply, or you're in doubt, do what NumPy does.
- Dividing by zero does what NumPy does: warn, put `inf` or `nan` there (0 for
  int64 results), and carry on.

Going out:

- A call that doesn't return an nvarray returns a plain Python `float`, `int`
  or `bool`.

## 3. Vector operations: the marble model

A vector operation is one super instruction. The data is a marble that rolls
down the fastest track (Owner):

1. **Route** by dtype and shape.
2. **Calculate**, converting as needed.
3. **Error states.**
4. **Return** a value.

A marble that falls off lands in the tail: plain, traditional code that must
also be efficient (Owner).

Tiny arrays get a simple path, as sort does with tiny sorts. Measured speed
picks the cutoff, not theory (Owner).

If a call can land on a slow path, say so. Never leave one in quietly (Owner).

Platforms without special support must keep working well. Portable C++ that the
compiler can vectorize is how nvarray does that (Owner).

To keep to that (all Suggested):

- Route once. Shape, like type, is settled at the start and not asked again.
- Convert mixed types once, before the loop.
- Data stays in machine memory. No Python lists, no Python objects and no
  Python calls per element or per piece.
- Write the portable C++ loop first. Add a machine-specific one only where
  timing shows it pays, and keep the portable one beside it. (`AGENTS.md`
  already asks for this.)
- `out=` decides where the answer is written, never which loop runs.
- A subroutine has to earn its place. If it is called once, write it inline.
- Time each operation against its simplest form: the same number of elements,
  contiguous, same dtype, new result. More than 3 times slower is unfinished,
  even if every test passes. Fix it, or write down why it can't be faster.
  (The limit is the owner's.)
- Test and time on both ARM64 and x86-64. A win on one can be a loss on the
  other.

## 4. Native code

Native code is a loop written for one kind of processor, such as AVX2 or NEON.

Owner:

1. The common loops stay. They are the base for every operation.
2. Native code can be added wherever the speed justifies it, above all where
   nvarray is more than 1.2 times slower than NumPy. Start with the biggest
   losses against GitHub's version.
3. Every native loop uses the common loop as its fallback, and for the tail if
   there is one.

Suggested, and agreed by the owner on 2026-12-26:

4. A loss against GitHub's version counts when that is over 1.5 times faster on
   at least one machine, and again when timed a second time.
5. Look for the cause first. If the call takes a bad route or lacks a shortcut,
   fix that in plain code. Write native code only if the loop itself is the
   problem.
6. Check type, shape and processor once, at the start, never inside the loop.
7. One native loop serves as many operations as it can. Don't write a separate
   copy for each type, shape and operation.
8. A native loop stays only if it is clearly faster than the common loop in the
   built nvarray. If it isn't, take it out again.
9. The answers stay the same as with the common loop, including NaN and
   warnings.
10. Nothing else gets noticeably slower, on any of the machines.

## 5. When a loop is rewritten

`_binary`, the old shared router, is gone. This is how that was done and checked,
for the next one (all Suggested):

- Keep an untouched build of the old code as the answer key.
- Give each operation its own short route into shared loops. Don't build another
  `_binary` with a new name.
- Random calls give the same values, dtypes, shapes, warnings and errors as the
  answer key, on ARM64 and x86-64, in the normal build and in the portable one
  (`NVARRAY_COMMON_KERNELS=1`). The owner sees every intended difference.
- The test suite shows no new failures. Try GCC, Clang and MSVC, because each
  has found something that the others missed.
- Time the built nvarray, not only the loop by itself. They can disagree.
- Copy numbers as raw bytes through `word` in `pairs.h` or `memcpy`. Through a
  pointer of the wrong type, GCC and Clang may read them too early.
- Nothing is noticeably slower than before without the owner agreeing to it.
- Delete what nothing uses any more in the same change.
