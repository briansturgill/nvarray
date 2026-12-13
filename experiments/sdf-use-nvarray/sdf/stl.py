import os
import shutil
import stat
from tempfile import TemporaryDirectory

import numpy as np
import struct

_TRIANGLE_DTYPE = np.dtype([
    ('normal', ('<f', 3)),
    ('points', ('<f', (3, 3))),
    ('attr', '<H'),
])
_HEADER = b'\x00' * 80

def _triangle_records(points):
    points = np.asarray(points, dtype='float32').reshape((-1, 3, 3))
    normals = np.cross(points[:,1] - points[:,0], points[:,2] - points[:,0])
    normals /= np.linalg.norm(normals, axis=1).reshape((-1, 1))

    records = np.zeros(len(points), dtype=_TRIANGLE_DTYPE)
    records['points'] = points
    records['normal'] = normals
    return records

def write_binary_stl(path, points):
    """Write triangle vertices to a binary STL file."""
    count = len(points) // 3
    records = _triangle_records(np.array(points, dtype='float32'))
    with open(path, 'wb') as fp:
        fp.write(_HEADER)
        fp.write(struct.pack('<I', count))
        fp.write(records.tobytes())

def _write_binary_stl_batches(path, batches):
    path = os.path.realpath(path)
    try:
        mode = os.stat(path).st_mode
    except FileNotFoundError:
        mode = None
    regular_file = mode is None or stat.S_ISREG(mode)

    # Stage the output so a meshing or encoding error leaves the destination intact.
    directory = os.path.dirname(path) if regular_file else None
    with TemporaryDirectory(dir=directory, prefix='.sdf-') as staging:
        staged_path = os.path.join(staging, 'mesh.stl')
        with open(staged_path, 'wb') as fp:
            fp.write(_HEADER)
            fp.write(struct.pack('<I', 0))
            count = 0
            for points in batches:
                records = _triangle_records(points)
                count += len(records)
                fp.write(records.tobytes())
            fp.seek(len(_HEADER))
            fp.write(struct.pack('<I', count))

        if regular_file:
            if mode is not None:
                os.chmod(staged_path, stat.S_IMODE(mode))
            os.replace(staged_path, path)
        else:
            with open(staged_path, 'rb') as source, open(path, 'wb') as target:
                shutil.copyfileobj(source, target)
