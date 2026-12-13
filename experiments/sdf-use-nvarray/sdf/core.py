from contextlib import closing
from functools import partial
from multiprocessing.pool import ThreadPool
from skimage import measure

import multiprocessing
import itertools
import numpy as np
import nvarray as nv
import time

from . import progress, stl, _array as _interop

WORKERS = multiprocessing.cpu_count()
SAMPLES = 2 ** 22
BATCH_SIZE = 32

def _marching_cubes(volume, level=0):
    verts, faces, _, _ = measure.marching_cubes(np.asarray(volume), level)
    verts = _interop.as_nvarray(verts)
    faces = _interop.as_nvarray(faces)
    return verts[faces].reshape((-1, 3))

def _cartesian_product(*arrays):
    la = len(arrays)
    dtype = nv.result_type(*arrays)
    arr = nv.empty([len(a) for a in arrays] + [la], dtype=dtype)
    for i, a in enumerate(nv.ix_(*arrays)):
        arr[...,i] = a
    return arr.reshape(-1, la)

def _evaluate(sdf, points):
    from .d2 import SDF2
    from .d3 import SDF3
    if isinstance(sdf, (SDF2, SDF3)):
        return _interop.as_nvarray(sdf(points))
    return _interop.as_nvarray(sdf(_interop.as_numpy(points)))

def _skip(sdf, job):
    X, Y, Z = job
    x0, x1 = X[0], X[-1]
    y0, y1 = Y[0], Y[-1]
    z0, z1 = Z[0], Z[-1]
    x = (x0 + x1) / 2
    y = (y0 + y1) / 2
    z = (z0 + z1) / 2
    r = abs(_evaluate(sdf, nv.array([(x, y, z)])).reshape(-1)[0])
    d = nv.linalg.norm(nv.array((x-x0, y-y0, z-z0)))
    if r <= d:
        return False
    corners = nv.array(list(itertools.product((x0, x1), (y0, y1), (z0, z1))))
    values = _evaluate(sdf, corners).reshape(-1)
    same = nv.all(values > 0) if values[0] > 0 else nv.all(values < 0)
    return same

def _worker(sdf, job, step, sparse):
    X, Y, Z = job
    if sparse and _skip(sdf, job):
        return None
        # return _debug_triangles(X, Y, Z)
    P = _cartesian_product(X, Y, Z)
    shape = (len(X), len(Y), len(Z))
    volume = _evaluate(sdf, P).reshape(shape)
    try:
        points = _marching_cubes(volume)
    except (ValueError, RuntimeError):
        return []
        # return _debug_triangles(X, Y, Z)
    scale = nv.array([X[1] - X[0], Y[1] - Y[0], Z[1] - Z[0]])
    offset = nv.array([X[0], Y[0], Z[0]])
    return np.asarray(points * scale + offset)

def _estimate_bounds(sdf):
    # TODO: raise exception if bound estimation fails
    s = 16
    x0 = y0 = z0 = -1e9
    x1 = y1 = z1 = 1e9
    prev = None
    for i in range(32):
        X = nv.linspace(x0, x1, s)
        Y = nv.linspace(y0, y1, s)
        Z = nv.linspace(z0, z1, s)
        d = nv.array([X[1] - X[0], Y[1] - Y[0], Z[1] - Z[0]])
        threshold = nv.linalg.norm(d) / 2
        if threshold == prev:
            break
        prev = threshold
        P = _cartesian_product(X, Y, Z)
        volume = _evaluate(sdf, P).reshape((len(X), len(Y), len(Z)))
        where = nv.argwhere(nv.abs(volume) <= threshold)
        x1, y1, z1 = (x0, y0, z0) + where.max(axis=0) * d + d / 2
        x0, y0, z0 = (x0, y0, z0) + where.min(axis=0) * d - d / 2
    return ((x0, y0, z0), (x1, y1, z1))

def generate(
        sdf,
        step=None, bounds=None, samples=SAMPLES,
        workers=WORKERS, batch_size=BATCH_SIZE,
        verbose=True, sparse=True):
    """Generate a list of triangle vertices for a signed distance function."""
    with closing(_generate_batches(
            sdf, step, bounds, samples, workers, batch_size, verbose, sparse)) as batches:
        return list(itertools.chain.from_iterable(batches))

def _generate_batches(
        sdf,
        step=None, bounds=None, samples=SAMPLES,
        workers=WORKERS, batch_size=BATCH_SIZE,
        verbose=True, sparse=True):
    """Yield nonempty triangle batches in grid order."""
    start = time.time()

    if bounds is None:
        bounds = _estimate_bounds(sdf)
    (x0, y0, z0), (x1, y1, z1) = bounds

    if step is None and samples is not None:
        volume = (x1 - x0) * (y1 - y0) * (z1 - z0)
        step = (volume / samples) ** (1 / 3)

    try:
        dx, dy, dz = step
    except TypeError:
        dx = dy = dz = step

    if verbose:
        print('min %g, %g, %g' % (x0, y0, z0))
        print('max %g, %g, %g' % (x1, y1, z1))
        print('step %g, %g, %g' % (dx, dy, dz))

    X = nv.arange(x0, x1, dx)
    Y = nv.arange(y0, y1, dy)
    Z = nv.arange(z0, z1, dz)

    s = batch_size
    Xs = [X[i:i+s+1] for i in range(0, len(X), s)]
    Ys = [Y[i:i+s+1] for i in range(0, len(Y), s)]
    Zs = [Z[i:i+s+1] for i in range(0, len(Z), s)]

    batches = list(itertools.product(Xs, Ys, Zs))
    num_batches = len(batches)
    num_samples = sum(len(xs) * len(ys) * len(zs)
        for xs, ys, zs in batches)

    if verbose:
        print('%d samples in %d batches with %d workers' %
            (num_samples, num_batches, workers))

    skipped = empty = nonempty = vertex_count = 0
    bar = progress.Bar(num_batches, enabled=verbose)
    f = partial(_worker, sdf, step=(dx, dy, dz), sparse=sparse)
    with ThreadPool(workers) as pool:
        for result in pool.imap(f, batches):
            bar.increment(1)
            if result is None:
                skipped += 1
            elif len(result) == 0:
                empty += 1
            else:
                nonempty += 1
                vertex_count += len(result)
                yield result
    bar.done()

    if verbose:
        print('%d skipped, %d empty, %d nonempty' % (skipped, empty, nonempty))
        triangles = vertex_count // 3
        seconds = time.time() - start
        print('%d triangles in %g seconds' % (triangles, seconds))

def save(path, *args, **kwargs):
    """Generate a mesh and save it to a file."""
    if path.lower().endswith('.stl'):
        with closing(_generate_batches(*args, **kwargs)) as batches:
            stl._write_binary_stl_batches(path, batches)
    else:
        mesh = _mesh(generate(*args, **kwargs))
        mesh.write(path)

def _mesh(points):
    import meshio
    points, cells = nv.unique(nv.asarray(np.asarray(points)), axis=0, return_inverse=True)
    cells = [('triangle', np.asarray(cells.reshape((-1, 3))))]
    return meshio.Mesh(np.asarray(points), cells)

def _debug_triangles(X, Y, Z):
    x0, x1 = X[0], X[-1]
    y0, y1 = Y[0], Y[-1]
    z0, z1 = Z[0], Z[-1]

    p = 0.25
    x0, x1 = x0 + (x1 - x0) * p, x1 - (x1 - x0) * p
    y0, y1 = y0 + (y1 - y0) * p, y1 - (y1 - y0) * p
    z0, z1 = z0 + (z1 - z0) * p, z1 - (z1 - z0) * p

    v = [
        (x0, y0, z0),
        (x0, y0, z1),
        (x0, y1, z0),
        (x0, y1, z1),
        (x1, y0, z0),
        (x1, y0, z1),
        (x1, y1, z0),
        (x1, y1, z1),
    ]

    return [
        v[3], v[5], v[7],
        v[5], v[3], v[1],
        v[0], v[6], v[4],
        v[6], v[0], v[2],
        v[0], v[5], v[1],
        v[5], v[0], v[4],
        v[5], v[6], v[7],
        v[6], v[5], v[4],
        v[6], v[3], v[7],
        v[3], v[6], v[2],
        v[0], v[3], v[2],
        v[3], v[0], v[1],
    ]

def sample_slice(
        sdf, w=1024, h=1024,
        x=None, y=None, z=None, bounds=None):

    if bounds is None:
        bounds = _estimate_bounds(sdf)
    (x0, y0, z0), (x1, y1, z1) = bounds

    if x is not None:
        X = nv.array([x])
        Y = nv.linspace(y0, y1, w)
        Z = nv.linspace(z0, z1, h)
        extent = (Z[0], Z[-1], Y[0], Y[-1])
        axes = 'ZY'
    elif y is not None:
        Y = nv.array([y])
        X = nv.linspace(x0, x1, w)
        Z = nv.linspace(z0, z1, h)
        extent = (Z[0], Z[-1], X[0], X[-1])
        axes = 'ZX'
    elif z is not None:
        Z = nv.array([z])
        X = nv.linspace(x0, x1, w)
        Y = nv.linspace(y0, y1, h)
        extent = (Y[0], Y[-1], X[0], X[-1])
        axes = 'YX'
    else:
        raise Exception('x, y, or z position must be specified')

    P = _cartesian_product(X, Y, Z)
    return np.asarray(_evaluate(sdf, P).reshape((w, h))), extent, axes

def show_slice(*args, **kwargs):
    import matplotlib.pyplot as plt
    show_abs = kwargs.pop('abs', False)
    a, extent, axes = sample_slice(*args, **kwargs)
    if show_abs:
        a = np.asarray(nv.abs(nv.asarray(a)))
    im = plt.imshow(a, extent=extent, origin='lower')
    plt.xlabel(axes[0])
    plt.ylabel(axes[1])
    plt.colorbar(im)
    plt.show()
