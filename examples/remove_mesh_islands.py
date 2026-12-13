"""Remove disconnected fragments below a minimum surface area from a mesh."""

import argparse
from importlib import import_module
from math import isfinite
from pathlib import Path

import numpy as np
from scipy.sparse import coo_array
from scipy.sparse.csgraph import connected_components


def _panel(side, length):
    axis = np.linspace(0.0, length, side)
    x, y = np.meshgrid(axis, axis)
    z = length * 0.025 * np.sin(0.45 * x) * np.cos(0.3 * y)
    vertices = np.stack((x, y, z), axis=-1).reshape(-1, 3)
    grid = np.arange(side * side, dtype=np.int64).reshape(side, side)
    first = grid[:-1, :-1].ravel()
    faces = np.concatenate(
        (
            np.stack((first, first + 1, first + side + 1), axis=1),
            np.stack((first, first + side + 1, first + side), axis=1),
        )
    )
    return vertices, faces


def demo_mesh(side=96, specks=300):
    """Generate two curved panels surrounded by small disconnected patches."""
    large, large_faces = _panel(side, 20.0)
    small, small_faces = _panel(max(3, side // 2), 5.0)
    small[:, 0] += 22.0

    patch, patch_faces = _panel(4, 0.02)
    index = np.arange(specks, dtype=np.int64)
    shifts = np.column_stack(
        (0.1 * (index % 30), 22.0 + 0.1 * (index // 30), np.zeros(specks))
    )
    patches = (patch + shifts[:, None, :]).reshape(-1, 3)
    offsets = len(large) + len(small) + len(patch) * index
    patches_faces = (patch_faces + offsets[:, None, None]).reshape(-1, 3)
    return (
        np.concatenate((large, small, patches)),
        np.concatenate((large_faces, small_faces + len(large), patches_faces)),
    )


def remove_islands(vertices, faces, min_area, xp):
    """Return a compact mesh containing components at least as large as min_area."""
    if not isfinite(min_area) or min_area < 0:
        raise ValueError("minimum area must be finite and nonnegative")
    vertices = np.asarray(vertices, dtype=np.float64, order="C")
    faces = np.asarray(faces)
    if vertices.ndim != 2 or vertices.shape[1] != 3 or not np.isfinite(vertices).all():
        raise ValueError("expected an N × 3 array of finite vertex coordinates")
    if faces.ndim != 2 or faces.shape[1] != 3 or faces.dtype.kind not in "iu":
        raise ValueError("expected an M × 3 array of integer triangle indices")
    faces = np.asarray(faces, dtype=np.int64, order="C")
    if not len(faces):
        return vertices[:0], faces
    if faces.min() < 0 or faces.max() >= len(vertices):
        raise ValueError("triangle index out of range")

    vertices, faces = xp.asarray(vertices), xp.asarray(faces)
    a, b, c = xp.ascontiguousarray(faces.T)

    # Two edges per triangle connect all three of its vertices.
    rows = np.asarray(xp.concatenate((a, a)))
    cols = np.asarray(xp.concatenate((b, c)))
    graph = coo_array(
        (np.ones(len(rows), dtype=bool), (rows, cols)),
        shape=(len(vertices), len(vertices)),
    )
    count, labels = connected_components(graph, directed=False)

    origin = vertices[a]
    normals = xp.cross(vertices[b] - origin, vertices[c] - origin)
    areas = 0.5 * xp.sqrt(xp.sum(normals * normals, axis=1))
    face_labels = xp.take(xp.asarray(labels.astype(np.int64, copy=False)), a)
    component_areas = xp.bincount(face_labels, weights=areas, minlength=count)
    keep = xp.flatnonzero(xp.take(component_areas, face_labels) >= min_area)
    faces = faces[keep]

    # A prefix count maps referenced vertices to compacted indices.
    used = xp.bincount(faces.reshape(-1), minlength=len(vertices)) > 0
    remap = xp.cumsum(used, dtype=int) - 1
    return np.asarray(vertices[xp.flatnonzero(used)]), np.asarray(xp.take(remap, faces))


def clean_file(source, output, min_area, xp):
    """Clean a NumPy mesh archive or the demo mesh and save the result."""
    if source is None:
        vertices, faces = demo_mesh()
    else:
        with np.load(source, allow_pickle=False) as mesh:
            vertices, faces = mesh["vertices"], mesh["faces"]
    vertices, faces = remove_islands(vertices, faces, min_area, xp)
    np.savez(output, vertices=vertices, faces=faces)
    return vertices, faces


def main():
    """Run the mesh cleanup example with the selected backend."""
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("output", type=Path, help="output .npz mesh file")
    parser.add_argument("--input", type=Path, help="input .npz mesh with vertices and faces")
    parser.add_argument("--min-area", type=float, default=0.01)
    parser.add_argument("--backend", choices=("nvarray", "numpy"), default="nvarray")
    args = parser.parse_args()
    vertices, faces = clean_file(args.input, args.output, args.min_area, import_module(args.backend))
    print(f"Kept {len(faces):,} triangles and {len(vertices):,} vertices.")


if __name__ == "__main__":
    main()
