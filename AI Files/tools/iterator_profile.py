"""Profile only passing iterator and view controls in a separate process."""

import os
from pathlib import Path
import sys

if __name__ == "__main__":
    here = Path(__file__).resolve().parent
    sys.path.insert(0, str(here))
    import compiler_supplement as collector

    os.environ["NVARRAY_AUDIT_DRIVER_DIR"] = str(here)
    collector.DRIVERS = {"iterator": "validprotocols"}
    collector.collect(Path.cwd() / sys.argv[1], here)
