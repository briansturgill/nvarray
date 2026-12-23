"""Check whether a tie between positive and negative zero keeps the first sign."""

from pathlib import Path
import sys, json, math, hashlib

sys.path.insert(0, str(Path.cwd()))
import numpy as np
import nvarray as nv

rows = []
for name in ("amin", "amax", "nanmin", "nanmax"):
    for n in (2, 3, 4, 5, 7, 8, 9, 15, 16, 17, 31, 32, 33, 127, 128, 129, 513):
        for order in (1, -1):
            for mode in ("flat", "axis", "out", "reversed", "stepped"):
                for pattern in ("all", "ends", "middle"):
                    if pattern == "middle" and n < 4:
                        continue
                    x = np.full((3, n), 1.0 if name.endswith("min") else -1.0)
                    if pattern == "all":
                        x[:, ::2] = math.copysign(0.0, order)
                        x[:, 1::2] = math.copysign(0.0, -order)
                    elif pattern == "ends":
                        x[:, 0] = math.copysign(0.0, order)
                        x[:, -1] = math.copysign(0.0, -order)
                    else:
                        x[:, 1] = math.copysign(0.0, order)
                        x[:, 2] = math.copysign(0.0, -order)
                        if name.startswith("nan"):
                            x[:, 0] = math.nan
                    if mode == "flat":
                        x = x[0]
                    if mode == "reversed":
                        x = x[:, ::-1].copy()[:, ::-1]
                    if mode == "stepped":
                        parent = np.zeros((3, 2 * n))
                        parent[:, ::2] = x
                        x = parent[:, ::2]
                    row = dict(name=name, n=n, pattern=pattern, mode=mode, first=order)
                    for module in (np, nv):
                        a = module.asarray(x)
                        out = module.empty(3) if mode == "out" else None
                        result = getattr(module, name)(
                            a, axis=None if mode == "flat" else 1, out=out
                        )
                        if out is not None:
                            assert result is out
                        values = np.asarray(result)
                        assert np.all(values == 0)
                        row[module.__name__] = [
                            int(math.copysign(1, v)) for v in values.flat
                        ]
                    rows.append(row)
print(
    json.dumps(
        dict(
            records=rows,
            binary=hashlib.sha256(Path(nv._core.__file__).read_bytes()).hexdigest(),
            script=hashlib.sha256(Path(__file__).read_bytes()).hexdigest(),
            numpy=np.__version__,
        )
    )
)
