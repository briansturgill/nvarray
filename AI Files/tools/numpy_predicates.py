"""Check stepped Boolean output against a scalar oracle, including untouched bytes."""

import hashlib
import json
import math
from pathlib import Path
import platform
import sys

sys.path.insert(0, str(Path.cwd()))
import numpy as np
import nvarray as nv


def probe():
    report = {}
    for module in (np, nv):
        results = {}
        for predicate, reference in (
            ("isnan", math.isnan),
            ("isinf", math.isinf),
            ("signbit", lambda v: math.copysign(1.0, v) < 0.0),
            ("isfinite", math.isfinite),
        ):
            data = dict(cases=0, wrong=0, outside=0, wrong_by_step={}, first=None)
            for n in (0, 1, 7, 8, 9, 15, 16, 17, 31, 32, 33, 65, 129, 513):
                for pattern in ("zeros", "mixed"):
                    values = (
                        [0.0]
                        if pattern == "zeros"
                        else [
                            -0.0,
                            -1.0,
                            math.inf,
                            -math.inf,
                            math.nan,
                            0.0,
                            1.0,
                            -math.nan,
                        ]
                    )
                    raw = [values[i % len(values)] for i in range(n)]
                    source = module.array(raw, dtype=float)
                    truth = np.array([reference(v) for v in raw], dtype=bool)
                    for step in (1, 2, 3, -1, -2, -3):
                        backing = module.ones(2 * 32 + 3 * n, dtype=bool)
                        dest = backing[32:-32][::step][:n]
                        target = np.ones(backing.size, dtype=bool)
                        target[32:-32][::step][:n] = truth
                        other = np.ones(backing.size, dtype=bool)
                        other[32:-32][::step][:n] = False
                        result = getattr(module, predicate)(source, out=dest)
                        assert result is dest
                        data["cases"] += 1
                        wrong = np.flatnonzero(truth != np.asarray(dest))
                        if len(wrong):
                            data["wrong"] += 1
                            key = str(step)
                            data["wrong_by_step"][key] = (
                                data["wrong_by_step"].get(key, 0) + 1
                            )
                            if not data["first"]:
                                data["first"] = [n, pattern, step, wrong.tolist()]
                        data["outside"] += int(
                            np.any(target[other] != np.asarray(backing)[other])
                        )
            results[predicate] = data
        report[module.__name__] = results
    return report


if __name__ == "__main__":
    print(
        json.dumps(
            dict(
                system=platform.system(),
                machine=platform.machine(),
                numpy=np.__version__,
                binary=hashlib.sha256(Path(nv._core.__file__).read_bytes()).hexdigest(),
                script=hashlib.sha256(Path(__file__).read_bytes()).hexdigest(),
                results=probe(),
            )
        )
    )
