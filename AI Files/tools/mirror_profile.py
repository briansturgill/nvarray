"""Collect separate counters for the mirrored view and reduction calls."""

from pathlib import Path
import sys

if __name__ == "__main__":
    here = Path(__file__).resolve().parent
    sys.path.insert(0, str(here))
    import compiler_supplement as collector

    collector.DRIVERS = {"mirror": "mirrors"}
    collector.collect(Path.cwd() / sys.argv[1], here)
