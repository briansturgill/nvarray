# Notes

Small things for you to do.

- [ ] `README.md` of nvarray, lines 136-137, if you adopt the new code. It says
  that with `NVARRAY_VECTOR_MATH=1` "the last few bits can vary with the array
  size or layout". In the new code they can differ from the default results, but
  no longer depend on size or layout. (2026-12-26)
- [ ] Same place, line 136: "on supported systems" can go too. The vector mode
  now works everywhere. (2026-12-26)
- [ ] `CREATING_AND_TESTING.md`, `NUMPY_DIFFERENCES.md` and `TODO.md` in
  `nvarray-trial`: Claude changed these to match the new code. Read them over,
  or ask for your versions back. Lines 166 and 566 to 586 of
  `CREATING_AND_TESTING.md` describe audit files and `make audit_...` commands
  that are no longer in `nvarray-trial`. (2026-12-26)
- [ ] Links to `AI Files` pages that aren't in `nvarray-trial`, by line:
  - `CREATING_AND_TESTING.md`: 173, 225, 231, 248, 249, 250, 251, 262, 298,
    299, 302, 349, 388, 403, 419, 470, 479, 484, 491, 512, 533, 534
  - `NUMPY_DIFFERENCES.md`: 131
  (2026-12-26)
- [ ] `~/work/nvarray` in WSL still has `origin` set to GitHub, though
  `AGENTS READ NOW.md` says it was removed from every old copy. Fine if this is
  the new clone. (2026-12-26)
- [ ] For when you come back to threading: on WSL, some calls on 300,000 numbers
  (divide, bitwise and, bitwise or) take 17 or 170 microseconds at random.
  Probably the worker threads sometimes don't join in; not checked. (2026-12-26)
