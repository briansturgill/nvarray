"""Count independently profiled division and remainder calls."""

import argparse
import flush_counts
import quotient_review

BASE = flush_counts.BASE.parent / "quotient-counts-1224"


def review(current, write=False):
    return flush_counts.review(
        current,
        write,
        prior_dir=quotient_review.PRIOR,
        site_dir=quotient_review.BASE,
        dest=BASE,
        group="quotients",
        expected=712,
    )


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--strict", action="store_true")
    parser.add_argument("--write", action="store_true")
    args = parser.parse_args()
    pending = sum(review(flag, args.write) for flag in (False, True))
    if args.strict and pending:
        raise SystemExit(1)
