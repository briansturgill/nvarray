# Solve steady heat conduction in a batch of rods

The selected array package generates the material conductivities, local heat
sources, and fixed endpoint temperatures, then solves for the interior
temperatures. Each grid point exchanges heat with its two neighbors, so the
equations form a tridiagonal system for each rod. A forward elimination sweep
and a backward substitution sweep solve those systems together, with array
arithmetic across the rods at every grid position. [Source](solve_heat_rods.py)

## Run

Run from the repository root. Each mode requires its selected array package
and Python's standard library. Both commands generate the same input and
print the range of temperatures at the middle of the rods.

```sh
python -m examples.solve_heat_rods --backend nvarray
python -m examples.solve_heat_rods --backend numpy
```

Use `--points` and `--rods` to change the grid size and number of rods. Defaults
are 257 grid points per rod and 64 rods.

## Test results

Both backends generated identical coefficients and produced bit-identical
temperatures on the benchmark inputs. The solver also matched a closed-form
solution for uniform conductivity and heating and a small dense reference
solve for variable conductivity. The maximum absolute residual in the
discrete heat balance across the benchmark inputs was below `5.5e-14`.
Both command-line modes passed with the other array package and SciPy
imports blocked.

Timings are medians of 42 runs per backend across two alternating passes on
one CPU under Linux ARM64 WSL2 with CPython 3.15.2 and NumPy 2.5.5. The timed
work includes generating fresh inputs and solving them. Imports were warm,
and printing was outside the timed work.

| Points per rod | Rods | NumPy | nvarray | Speedup |
| ---: | ---: | ---: | ---: | ---: |
| 129 | 1 | 0.462 ms | 0.148 ms | 3.12× |
| 257 | 16 | 0.706 ms | 0.250 ms | 2.82× |
| 257 | 64 | 0.805 ms | 0.337 ms | 2.39× |
| 1,025 | 64 | 3.666 ms | 1.683 ms | 2.18× |
| 1,025 | 256 | 5.964 ms | 4.309 ms | 1.38× |
| 257 | 1,024 | 2.641 ms | 1.912 ms | 1.38× |

For the default case, generation took 0.085 ms with NumPy and 0.058 ms with
nvarray. The solver took 0.715 ms and 0.270 ms, respectively.
