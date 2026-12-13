# Simplify a 3D scan path

NumPy maps a `.npy` point array and saves the simplified path. The selected
array backend projects batches of points onto candidate line segments and
finds the largest deviations. A Python stack handles the intervals that need
to be split. The output keeps selected vertices in their original order.
[Source](simplify_scan_path.py)

## Run

Run from the repository root with NumPy installed. The default backend also
requires nvarray. Both commands below generate the same demo scan.

```sh
python -m examples.simplify_scan_path reduced-nvarray.npy --backend nvarray
python -m examples.simplify_scan_path reduced-numpy.npy --backend numpy
```

Pass `--input` to read your own `N × 3` `.npy` point array. Tolerance is in the
same units as the input coordinates. The script imports the selected backend
at runtime and uses the same simplification algorithm in both modes.

```sh
python -m examples.simplify_scan_path reduced.npy --input scan.npy --tolerance 0.03
```

## Test results

Both backends saved bit-identical arrays for the demo and all input files. A
separate distance check verified that the original samples were within the
0.03-unit tolerance of the simplified segments. Empty and short paths and a
path with coincident endpoints were checked as well. The NumPy command also
passed with nvarray imports blocked.

Timings are medians of 18 runs per backend on one CPU under Linux ARM64 WSL2
with CPython 3.15.2 and NumPy 2.5.5. Both backends mapped the same `.npy` files
and saved `.npy` output. Imports and the filesystem cache were warm. Input
generation was outside the timed work. The fixtures used `demo_scan` with
8 × 512, 32 × 1,024, and 128 × 1,024 samples. The detailed scan set `ripple=True`.

| Input | Vertices kept | Max error | NumPy only | nvarray | Speedup |
| --- | ---: | ---: | ---: | ---: | ---: |
| 4,096 points | 111 | 0.029556 | 2.80 ms | 1.53 ms | 1.83× |
| 32,768 points | 436 | 0.029968 | 19.96 ms | 10.71 ms | 1.86× |
| 32,768 points, more surface detail | 981 | 0.028888 | 29.57 ms | 15.47 ms | 1.91× |
| 131,072 points | 1,776 | 0.029964 | 177.32 ms | 94.61 ms | 1.87× |

On the largest input, a separate NumPy run used `einsum` to compute squared
distances. It took 142.70 ms and kept the same vertices, giving nvarray a 1.51×
speedup against that version.
