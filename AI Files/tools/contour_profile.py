"""Collect independent counters on the earlier binaries for the six shared workloads."""

import os
from pathlib import Path
import sys

DRIVERS = {
    "irregular": "irregulars",
    "destination": "destinations",
    "matrix": "matrices",
    "combined": "proof",
    "matrix_mode": "modecalls",
    "buffer_matrix": "formats",
}

if __name__ == "__main__":
    here = Path(__file__).resolve().parent
    sys.path.insert(0, str(here))
    import compiler_supplement as collector

    os.environ["NVARRAY_AUDIT_DRIVER_DIR"] = str(here)
    collector.DRIVERS = DRIVERS
    collector.collect(Path.cwd() / sys.argv[1], here)
