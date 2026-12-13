"""Compare the upstream SDF examples in two local checkouts."""

import argparse
import json
import os
from pathlib import Path
import statistics
import subprocess
import sys
from tempfile import TemporaryDirectory

import numpy as np


EXAMPLES = {
    'example': ('out.stl',),
    'blobby': ('blobby.stl',),
    'customizable_box': ('box.stl', 'lid.stl'),
    'gearlike': ('gearlike.stl',),
    'image': ('image.stl',),
    'knurling': ('knurling.stl',),
    'mesh': ('out.stl',),
    'pawn': ('pawn.stl',),
    'text': ('text.stl',),
    'weave': ('weave.stl',),
}
TRIANGLE = np.dtype([
    ('normal', '<f4', (3,)), ('vertices', '<f4', (3, 3)), ('attr', '<u2'),
])

RUN_EXAMPLE = """
import json
from pathlib import Path
import runpy
import sys
from time import perf_counter
from PIL import ImageFont
from sdf import core

name, workers, font, mesh, samples = sys.argv[1:]
save = core.save
def timed_save(path, *args, **kwargs):
    kwargs.update(workers=int(workers), verbose=False)
    if samples and name != 'mesh':
        kwargs['samples'] = int(samples)
    return save(path, *args, **kwargs)
core.save = timed_save
if font:
    truetype = ImageFont.truetype
    def benchmark_font(name, *args, **kwargs):
        return truetype(font if name == 'Arial' else name, *args, **kwargs)
    ImageFont.truetype = benchmark_font

if name == 'mesh':
    import pyopenvdb
    import numpy as np

    # OpenVDB 10 requires coordinate tuples where upstream passes arrays.
    index_to_world = pyopenvdb.Transform.indexToWorld
    copy_to_array = pyopenvdb.FloatGrid.copyToArray
    def coordinate_tuple(coords):
        return tuple(coords.tolist()) if isinstance(coords, np.ndarray) else coords
    def adapted_index_to_world(self, coords):
        return index_to_world(self, coordinate_tuple(coords))
    def adapted_copy_to_array(self, array, ijk=(0, 0, 0)):
        return copy_to_array(self, array, ijk=coordinate_tuple(ijk))
    pyopenvdb.Transform.indexToWorld = adapted_index_to_world
    pyopenvdb.FloatGrid.copyToArray = adapted_copy_to_array

example_path = Path('examples') / (name + '.py')
sys.argv = [str(example_path), mesh] if name == 'mesh' else [str(example_path)]
start = perf_counter()
runpy.run_path(str(example_path), run_name='__main__')
print(json.dumps(perf_counter() - start))
"""


def run(root, cwd, code, *args):
    cwd.mkdir()
    (cwd / 'examples').symlink_to(root / 'examples', target_is_directory=True)
    env = os.environ.copy()
    env['PYTHONPATH'] = os.pathsep.join(filter(None, (str(root), env.get('PYTHONPATH'))))
    env['PYTHONDONTWRITEBYTECODE'] = '1'
    for name in ('OPENBLAS_NUM_THREADS', 'OMP_NUM_THREADS', 'MKL_NUM_THREADS'):
        env[name] = '1'
    return subprocess.check_output(
        [sys.executable, '-c', code, *args], cwd=cwd, env=env, text=True,
    )


def vertices(path):
    with path.open('rb') as stream:
        stream.seek(80)
        count = int.from_bytes(stream.read(4), 'little')
        triangles = np.fromfile(stream, TRIANGLE)
    if not count or count != len(triangles):
        raise ValueError(f'Invalid or empty STL {path}')
    return triangles['vertices']


def compare(baseline, port, outputs):
    max_error = 0.0
    for filename in outputs:
        a = vertices(baseline / filename)
        b = vertices(port / filename)
        if a.shape != b.shape:
            raise ValueError(f'{filename}: triangle counts differ ({len(a)} vs {len(b)})')
        np.testing.assert_allclose(a, b, rtol=0, atol=2e-5, err_msg=filename)
        max_error = max(max_error, float(np.max(np.abs(a - b))))
    return max_error


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('baseline', type=Path, help='path to a clean main checkout')
    parser.add_argument('--workers', type=int, default=8)
    parser.add_argument('--repeats', type=int, default=3)
    parser.add_argument('--font', type=Path, help='TrueType font to use in place of Arial')
    parser.add_argument('--samples', type=int, help='override standard sampling counts')
    parser.add_argument('--examples', nargs='+', choices=EXAMPLES, default=list(EXAMPLES))
    args = parser.parse_args()

    baseline = args.baseline.resolve()
    port = Path(__file__).resolve().parent
    font = str(args.font.resolve()) if args.font else ''
    samples = str(args.samples) if args.samples else ''
    print('| Example | main (s) | use-nvarray (s) | Speedup | Max vertex difference |')
    print('|---|---:|---:|---:|---:|', flush=True)
    with TemporaryDirectory(prefix='sdf-examples-') as directory:
        scratch = Path(directory)
        mesh = scratch / 'mesh_fixture.stl'
        if 'mesh' in args.examples:
            run(baseline, scratch / 'fixture', '''
import sys
from sdf import rounded_box
rounded_box((10, 8, 6), 1).save(sys.argv[1], step=0.25, workers=1, verbose=False)
''', str(mesh))

        for example in args.examples:
            timings = {baseline: [], port: []}
            max_error = 0.0
            for trial in range(args.repeats):
                dirs = {root: scratch / f'{example}-{trial}-{i}'
                        for i, root in enumerate(timings)}
                order = (baseline, port) if trial % 2 == 0 else (port, baseline)
                for root in order:
                    result = run(root, dirs[root], RUN_EXAMPLE, example,
                                 str(args.workers), font, str(mesh), samples)
                    timings[root].append(json.loads(result))
                max_error = max(max_error, compare(dirs[baseline], dirs[port], EXAMPLES[example]))
            a, b = (statistics.median(timings[root]) for root in (baseline, port))
            print(f'| {example} | {a:.3f} | {b:.3f} | {a / b:.2f}× | {max_error:.3g} |',
                  flush=True)


if __name__ == '__main__':
    main()
