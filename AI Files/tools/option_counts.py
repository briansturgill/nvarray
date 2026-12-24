"""Count independently profiled option calls."""

import argparse
import flush_counts
import option_review
import fallback_review
import feature_review
import codes_review
import linked_review
import export_review
import reorder_review
import private_review
import division_review
import portable_review
import worker_review
import row_review

BASE = flush_counts.BASE.parent / "option-counts-1224"


def review(current, write=False):
    return flush_counts.review(
        current,
        write,
        prior_dir=codes_review.BASE,
        site_dir=option_review.BASE,
        dest=BASE,
        group="optiondata",
        expected=396,
        earlier=(
            portable_review.BASE,
            division_review.BASE,
            worker_review.BASE,
            row_review.BASE,
            feature_review.BASE,
            reorder_review.BASE,
            private_review.BASE,
            fallback_review.BASE,
            export_review.BASE,
            linked_review.BASE,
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
