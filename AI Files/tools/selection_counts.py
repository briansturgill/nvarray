"""Count independently profiled search and row broadcast calls."""

import argparse
import flush_counts
import selection_review
import division_review
import portable_review

BASE = flush_counts.BASE.parent / "selection-counts-1224"


def review(current, write=False):
    return flush_counts.review(
        current,
        write,
        prior_dir=selection_review.PRIOR,
        site_dir=selection_review.BASE,
        dest=BASE,
        group="selectiondata",
        expected=544,
        earlier=(portable_review.BASE, division_review.BASE),
    )


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--strict", action="store_true")
    parser.add_argument("--write", action="store_true")
    args = parser.parse_args()
    pending = sum(review(flag, args.write) for flag in (False, True))
    if args.strict and pending:
        raise SystemExit(1)
