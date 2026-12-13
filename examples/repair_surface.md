# Surface repair

NumPy loads a height profile and SciPy smooths it. The selected array backend
detects outliers and provides scalar access for the Python loop that interpolates
between good measurements. Defect runs that reach either endpoint are left as
measured. NumPy saves the repaired heights to a `.npy` file. [Source](repair_surface.py)

## Run

Run from the repository root with NumPy and SciPy installed. The default
backend also requires nvarray. Both commands below generate the same demo data.

```sh
python -m examples.repair_surface repaired-nvarray.npy --backend nvarray
python -m examples.repair_surface repaired-numpy.npy --backend numpy
```

Pass `--input` to read your own text file with one height per line. The script
imports the selected backend at runtime and uses the same repair loop in both
modes.

```sh
python -m examples.repair_surface repaired.npy --input surface.txt
```

## Test results

Both backends saved bit-identical arrays for the demo and all five input files.
A five-sample test also checked that a single interior spike was interpolated
back to the surrounding height. Empty and short arrays passed through intact.
The NumPy command also passed with nvarray imports blocked.

Timings are medians of 22 runs per backend on one CPU under Linux ARM64 WSL2
with CPython 3.15.2, NumPy 2.5.5, and SciPy 1.18.1. Both backends read the
same text files and wrote `.npy` output. Imports and the filesystem cache were
warm. Input generation was outside the timed work. The fixtures used
`demo_surface` with a spacing of 128 for sparse defects, 24 for dense defects,
and `None` for the clean profile. Heights were written to text with `%.9f`.

| Input | Heights changed | NumPy only | nvarray | Speedup |
| --- | ---: | ---: | ---: | ---: |
| 4,096 heights, sparse defects | 166 | 0.703 ms | 0.618 ms | 1.14× |
| 65,536 heights, sparse defects | 2,563 | 10.24 ms | 8.57 ms | 1.20× |
| 65,536 heights, clean | 0 | 8.17 ms | 7.01 ms | 1.16× |
| 65,536 heights, dense defects | 13,748 | 12.15 ms | 9.30 ms | 1.31× |
| 1,048,576 heights, sparse defects | 41,329 | 161.77 ms | 141.30 ms | 1.14× |
