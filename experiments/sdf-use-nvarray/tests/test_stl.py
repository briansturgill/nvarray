import tempfile
import unittest
from pathlib import Path
from unittest.mock import patch

from sdf import core, sphere, write_binary_stl


class StreamingSTLTests(unittest.TestCase):
    def test_save_matches_collected_vertices(self):
        shape = sphere()
        options = dict(samples=8192, batch_size=8, workers=2, verbose=False)
        with tempfile.TemporaryDirectory() as directory:
            reference = Path(directory) / 'collected.stl'
            streamed = Path(directory) / 'streamed.stl'
            write_binary_stl(reference, shape.generate(**options))
            shape.save(str(streamed), **options)

            expected = reference.read_bytes()
            self.assertGreater(len(expected), 84)
            self.assertEqual(streamed.read_bytes(), expected)

    def test_empty_surface_writes_an_empty_stl(self):
        with tempfile.TemporaryDirectory() as directory:
            path = Path(directory) / 'empty.stl'
            core.save(str(path), sphere(), step=0.25,
                      bounds=((2, 2, 2), (3, 3, 3)), workers=1, verbose=False)
            self.assertEqual(path.read_bytes(), bytes(84))

    def test_failed_batch_preserves_existing_stl(self):
        def batches():
            yield [(0, 0, 0), (1, 0, 0), (0, 1, 0)]
            raise RuntimeError('meshing failed')

        with tempfile.TemporaryDirectory() as directory:
            path = Path(directory) / 'existing.stl'
            path.write_bytes(b'existing STL')
            with patch.object(core, '_generate_batches', return_value=batches()):
                with self.assertRaisesRegex(RuntimeError, 'meshing failed'):
                    core.save(str(path), sphere())
            self.assertEqual(path.read_bytes(), b'existing STL')
            self.assertEqual(list(Path(directory).iterdir()), [path])
