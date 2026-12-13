# Remove small mesh islands

NumPy loads vertex coordinates and triangle indices from a mesh archive.
SciPy labels the connected components of the mesh's sparse vertex graph.
The selected array backend computes triangle areas, sums them by component,
and rebuilds a compact vertex and face table after filtering. Components are
connected through shared vertex indices. [Source](remove_mesh_islands.py)

## Run

Run from the repository root with NumPy and SciPy installed. The default
backend also requires nvarray. Both commands below generate the same demo
mesh of two panels and 300 small disconnected patches.

```sh
python -m examples.remove_mesh_islands clean-nvarray.npz --backend nvarray
python -m examples.remove_mesh_islands clean-numpy.npz --backend numpy
```

To clean your own mesh, pass a `.npz` file containing `vertices` as an `N × 3`
coordinate array and `faces` as an `M × 3` array of zero-based vertex indices.
The output uses the same keys. `--min-area` sets the minimum total area to keep
for a component, in squared units of the vertex coordinates.

```sh
python -m examples.remove_mesh_islands clean.npz --input mesh.npz --min-area 0.01
```

## Test results

Both backends wrote byte-identical archives. On the generated meshes they
kept both panels and removed every small patch. A separate test retained a
square made of two triangles whose combined area exceeded the threshold, and
checked the remapped indices. Empty, all-removed, and invalid-index cases
were also checked. Both the demo and file-input NumPy commands passed with
nvarray imports blocked.

Timings are medians of 30 alternating runs per backend on one CPU under
Linux ARM64 WSL2 with CPython 3.15.2, NumPy 2.5.5, and SciPy 1.18.1. They
include archive reads and writes and the SciPy connectivity step. Imports and
the filesystem cache were warm. Input generation was outside the timed work.
The fixtures used `demo_mesh` with `(side, specks)` of `(32, 60)`, `(96, 300)`,
and `(224, 1200)` at a minimum area of 0.01.

| Triangles in | Triangles kept | NumPy and SciPy | nvarray, NumPy, and SciPy | Speedup |
| ---: | ---: | ---: | ---: | ---: |
| 3,452 | 2,372 | 0.85 ms | 0.71 ms | 1.19× |
| 27,868 | 22,468 | 4.51 ms | 3.53 ms | 1.28× |
| 145,700 | 124,100 | 22.49 ms | 15.50 ms | 1.45× |

With the largest mesh already in memory, the cleanup including SciPy took
13.83 ms with NumPy arrays and 8.89 ms with nvarray, a 1.56× speedup.
