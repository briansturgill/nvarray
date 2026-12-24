"""Check the repeated 12, 16 and 24 call worker batches on the same inventories."""

import argparse
from functools import partial
import probe_review
import team_review

PRIOR = team_review.BASE
BASE = PRIOR.parent / "team-repeat-1224"
PINS = {
    "contour": (
        "e6d0cd56978dd6496a590ebde01fffd4c09ffc31416749a2c91458d2254aece6",
        "7877a0a363e3cdb27b5f368e402fb549929b9fee6ddd0130cf3d8a828e8a8ae6",
    ),
    "combined": (
        "1d56833fc06f522094579711ee7ad8796670b37f1e67b77058df698f37322300",
        "b5cbae79132135998397153a83d77fcf647126b642580fad1144beed743eb39d",
    ),
}


def review(current, write=False):
    return probe_review.review(
        current,
        write,
        PRIOR,
        BASE,
        PINS,
        "teamrepeat",
        partial(team_review.check, repeat=True),
    )


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--strict", action="store_true")
    parser.add_argument("--write", action="store_true")
    args = parser.parse_args()
    reports = [review(flag, args.write) for flag in (False, True)]
    if args.strict and any(s["open_sites"] for s in reports):
        raise SystemExit(1)
