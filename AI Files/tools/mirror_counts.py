"""Count independently profiled mirror and reduction calls."""

import argparse
import flush_counts
import mirror_review

BASE = flush_counts.BASE.parent / "mirror-counts-1224"


def review(current, write=False):
    return flush_counts.review(
        current,
        write,
        prior_dir=mirror_review.PRIOR,
        site_dir=mirror_review.BASE,
        dest=BASE,
        group="mirrors",
        expected=512,
    )


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--strict", action="store_true")
    parser.add_argument("--write", action="store_true")
    args = parser.parse_args()
    pending = sum(review(flag, args.write) for flag in (False, True))
    if args.strict and pending:
        raise SystemExit(1)
