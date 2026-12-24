"""Exercise the combined evidence checks, including changed guard and fallback data."""

import json
from pathlib import Path

import pytest

import combined_check as check
from combined_review import verify_receipt
from path_coverage import sha


def counts():
    observed = {}

    def capture(file, line, taken, evaluated=None):
        key = file, line
        assert key not in observed
        observed[key] = int(taken), evaluated

    return observed, capture


@pytest.mark.parametrize(
    "rows,cols,pitch,step,wide",
    [
        (1023, 128, 256, 2, False),
        (1024, 63, 256, 2, False),
        (1024, 64, 255, 2, False),
        (1024, 64, 256, 2, True),
        (1025, 127, 256, 2, True),
        (4097, 128, 256, 2, True),
        (1024, 129, 258, 2, False),
        (1024, 128, 256, -2, False),
    ],
)
@pytest.mark.parametrize("gcc", (False, True))
def test_rank_dispatch(rows, cols, pitch, step, wide, gcc):
    seen, capture = counts()
    case = ("argmin", rows, cols, pitch, step, True, False)
    route = check.check_rank(case, gcc, capture)
    assert (route == "wide") == wide
    assert seen["platform", 6480] == (wide, cols <= 128)
    actual = 0 if route == "per column" else cols * (rows - 1)
    assert seen["platform", 6461][0] == actual
    assert seen["reductions", 2584] == (route != "per column", 1)


@pytest.mark.parametrize("pitch,columns", [(255, 16), (256, 64)])
def test_rank_fallback_exits_without_next_block(pitch, columns):
    seen, capture = counts()
    check.check_rank(("argmax", 1024, 64, pitch, 2, False, True), False, capture)
    assert seen["platform", 6452] == (1, 1)
    assert seen["platform", 6457] == (columns, columns + 1)
    assert seen["platform", 6468] == (1, 1)
    assert seen["reductions", 2584] == (0, 1)


@pytest.mark.parametrize("cols,visits", [(512, 4), (513, 0)])
def test_nan_row_payload_visits(cols, visits):
    seen, capture = counts()
    check.check_clip(("row", 2, cols, cols, 1, False, "bound"), capture)
    assert seen["binary_math", 6542] == (visits, None)
    assert seen["binary_math", 6528][0] == (512 if visits else 0)


@pytest.mark.parametrize("special", ["clean", "nan", "bound", "zero"])
def test_dense_flipped_work(special):
    seen, capture = counts()
    check.check_clip(("scalar", 13, 5, 5, -1, True, special), capture)
    assert seen["binary_math", 6586][0] == (65 if special == "clean" else 0)
    assert seen["binary_math", 6582][0] == int(special == "nan")
    assert seen["binary_math", 6569][0] == int(special in ("bound", "zero"))


def test_wrong_marker_map():
    with pytest.raises(ValueError, match="combined marker mismatch"):
        check.markers([{"source": "other", "line": 1}])


def test_bad_result_digest():
    case = ("scalar", 8, 8, 8, -1, True, "nan")
    with pytest.raises(ValueError):
        check.result_bits({"result": "incorrect"}, case)


def test_changed_transfer(tmp_path):
    sample = tmp_path / "sample"
    sample.write_text("first")
    (tmp_path / "data.receipt").write_text(json.dumps({sample.name: sha(sample)}))
    verify_receipt(tmp_path, "data")
    sample.write_text("second")
    with pytest.raises(ValueError, match="input changed"):
        verify_receipt(tmp_path, "data")


def test_outside_transfer(tmp_path):
    folder = tmp_path / "run"
    folder.mkdir()
    sample = tmp_path / "sample"
    sample.write_text("same bytes")
    (folder / "data.receipt").write_text(json.dumps({"../sample": sha(sample)}))
    with pytest.raises(ValueError, match="input changed"):
        verify_receipt(folder, "data")


def test_mutated_rank_loop_count(monkeypatch, tmp_path):
    case = ("argmin", 1024, 64, 256, 2, False, False)
    row = dict(
        case=case, result=check.sha256(check.inputs(case)[-1].tobytes()).hexdigest()
    )
    script = check.sha(Path(check.__file__).with_name("combined_calls.py"))
    actual = dict(row, markers={})
    records = {
        "proofpriornative.json.gz": dict(records=[row], binary="prior", script=script),
        "proofnative.json.gz": dict(records=[actual], binary="current", script=script),
    }
    indices = {}

    def record(file, line, entered, total=None):
        for evaluated, count in ((False, entered), (True, total)):
            if count is not None:
                key = f"nvarray/_{file}.pxi", line, evaluated
                indices[key] = str(len(indices))
                actual["markers"][indices[key]] = int(count)

    check.check_rank(case, True, record)
    monkeypatch.setattr(check, "document", lambda path: records[path.name])
    monkeypatch.setattr(check, "markers", lambda points: indices)
    monkeypatch.setattr(check, "fixtures", lambda: [case])
    args = tmp_path, "fluffy", "native", "prior", "current", [1]
    assert check.combined_calls(*args)[0]["wide"] == 1
    actual["markers"][indices["nvarray/_platform.pxi", 6461, False]] -= 1
    with pytest.raises(ValueError, match="6461"):
        check.combined_calls(*args)
