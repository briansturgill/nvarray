import runpy
import unittest
from math import pi
from pathlib import Path
from unittest.mock import patch

import numpy as np

from sdf import box, core


class KnurlingTests(unittest.TestCase):
    def test_polar_grooves_match_cartesian_twists_at_sector_boundaries(self):
        example = Path(__file__).resolve().parents[1] / 'examples' / 'knurling.py'
        with patch.object(core, 'save'):
            field = runpy.run_path(str(example))['knurling']()

        repeated = box((1, 1, 4)).rotate(pi / 4).circular_array(24, 1.6)
        reference = repeated.twist(0.75) | repeated.twist(-0.75)
        sector = 2 * pi / 24
        radius, angle, z = np.meshgrid(
            [0, 0.7, 1, 1.25, 2],
            np.r_[np.arange(-12, 13) * sector, -1e-12, 1e-12],
            [-2.5, -1, 0, 1, 2.5],
            indexing='ij',
        )
        points = np.stack((radius * np.cos(angle), radius * np.sin(angle), z), axis=-1)
        points = points.reshape((-1, 3))
        np.testing.assert_allclose(
            np.asarray(field(points)), reference(points), rtol=0, atol=2e-14
        )
