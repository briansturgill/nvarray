"""Collect separate counters for the repeated worker calls."""

from pathlib import Path
import sys
import os

if __name__ == "__main__":
    here = Path(__file__).resolve().parent
    sys.path.insert(0, str(here))
    import compiler_supplement as collector

    os.environ["NVARRAY_TEAM_INPUTS"] = str(here)
    collector.DRIVERS = {"team_repeat": "teamrepeat"}
    collector.collect(Path.cwd() / sys.argv[1], here)
