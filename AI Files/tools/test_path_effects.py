"""Require distinguishable omission tests independently of the review spreadsheet."""
from copy import deepcopy

import pytest

from path_coverage import effect_issues
import path_effects


@pytest.fixture(scope="module")
def effects():
    return dict(build={"sha256": "expected"}, scripts=path_effects.fingerprints(),
                records=list(path_effects.probes()))


def test_optional_arguments_have_an_effect(effects):
    errors, observed = effect_issues(effects, effects["build"])
    assert not errors
    assert observed.keys() == path_effects.requirements()
    assert observed["nvarray.arange", "dtype"]["outcome"] == "assertion failed"
    assert observed["nvarray.add", "order"]["outcome"] == "assertion failed"
    assert observed["nvarray.add", "casting"]["outcome"] == "missing rejection"


@pytest.mark.parametrize("change", ["duplicate", "missing", "survived", "call raised TypeError", "wrong binary"])
def test_reject_weak_evidence(effects, change):
    data = deepcopy(effects)
    records = data["records"]
    key = ("nvarray.add", "order")
    selected = [r for r in records if (r["api"], r["argument"]) == key]
    assert selected
    if change == "duplicate":
        records.append(selected[0])
    elif change == "missing":
        data["records"] = [r for r in records if r not in selected]
    elif change == "wrong binary":
        data["build"]["sha256"] = "stale"
    else:
        for r in selected:
            r["outcome"] = change
    errors, _ = effect_issues(data, effects["build"])
    assert errors
