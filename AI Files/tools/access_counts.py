"""Count independently profiled output and sequence calls."""

import argparse
import flush_counts
import access_review
import boundary_counts
import feature_review
import division_review
import portable_review
import worker_review
import row_review

BASE = flush_counts.BASE.parent / "access-counts-1224"


def review(current, write=False):
    return flush_counts.review(
        current,
        write,
        prior_dir=boundary_counts.BASE,
        site_dir=access_review.BASE,
        dest=BASE,
        group="accessdata",
        expected=228,
        earlier=(
            portable_review.BASE,
            division_review.BASE,
            worker_review.BASE,
            row_review.BASE,
            feature_review.BASE,
        ),
    )


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--strict", action="store_true")
    parser.add_argument("--write", action="store_true")
    args = parser.parse_args()
    pending = sum(review(flag, args.write) for flag in (False, True))
    if args.strict and pending:
        raise SystemExit(1)
