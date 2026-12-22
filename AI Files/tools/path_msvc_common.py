"""Use the MSVC PGO builder with the no-reordering common audit driver."""
from pathlib import Path
import sys

from vectorization_audit import instrument  # Exposed for msvc_pgo_audit.run()


def main():
    if sys.argv[-1] == "--run":
        from path_common import main as driver
        return driver()
    import argparse
    import msvc_pgo_audit

    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("directory", type=Path)
    parser.add_argument("--pgomgr", type=Path, required=True)
    parser.add_argument("--undname", default="llvm-undname")
    args = parser.parse_args()
    msvc_pgo_audit.AUDIT = Path(__file__).resolve()
    return msvc_pgo_audit.run(args.directory.resolve(), args.pgomgr.resolve(), args.undname, common=True)


if __name__ == "__main__":
    sys.exit(main())
