"""Capture the running extension and inputs of a benchmark or diagnostic run."""

import hashlib
import os
from pathlib import Path
import platform
import sys
import sysconfig


def build_record():
    import Cython
    import numpy as np
    from nvarray import _core

    root = Path(__file__).resolve().parents[1]
    binary = Path(_core.__file__).resolve()
    if binary.parent != root / "nvarray":
        raise RuntimeError(f"Unexpected extension {binary} in checkout {root}")
    sources = sorted(p for p in (root / "nvarray").rglob("*")
                     if p.suffix in (".py", ".pxi", ".pyx", ".cpp", ".h")
                     and p.name != "_core.cpp")
    return dict(
        host=platform.node(), system=platform.system(), machine=platform.machine(),
        python=sys.version, python_compiler=platform.python_compiler(),
        cython=Cython.__version__, numpy=np.__version__, executable=sys.executable,
        flags={key: os.environ.get(key, sysconfig.get_config_var(key))
               for key in ("CC", "CXX", "CFLAGS", "CXXFLAGS", "LDFLAGS", "_CL_", "_LINK_")},
        binary=str(binary), sha256=hashlib.sha256(binary.read_bytes()).hexdigest(),
        vector_math=_core.get_vector_math(), common=bool(_core._common_kernels),
        numpy_cpu=[k for k, v in np._core._multiarray_umath.__cpu_features__.items() if v],
        sources={p.relative_to(root).as_posix(): hashlib.sha256(p.read_text().encode()).hexdigest()
                 for p in sources},
    )
