"""Count independently profiled repeated worker calls."""

import argparse
import flush_counts
import team_repeat_review
import team_counts

BASE = flush_counts.BASE.parent / "team-repeat-counts-1224"


def review(current, write=False):
    return flush_counts.review(
        current,
        write,
        prior_dir=team_counts.BASE,
        site_dir=team_repeat_review.BASE,
        dest=BASE,
        group="teamrepeat",
        expected=98,
        observe=team_counts.verify_workers,
        earlier=(team_counts.portable_review.BASE, team_counts.team_review.PRIOR),
    )


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--strict", action="store_true")
    parser.add_argument("--write", action="store_true")
    args = parser.parse_args()
    pending = sum(review(flag, args.write) for flag in (False, True))
    if args.strict and pending:
        raise SystemExit(1)
