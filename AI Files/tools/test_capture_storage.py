"""A compressed compiler report must reproduce the exact bytes in its receipt."""

import json
import gzip
import pytest
from capture_storage import check_capture, compact, DETAIL
import path_coverage as pc


@pytest.fixture
def capture(tmp_path):
    detail = tmp_path / DETAIL
    detail.write_bytes(b"Function Name and count\r\n" * 600)
    files = {DETAIL: pc.sha(detail)}
    (tmp_path / "receipt.json").write_text(json.dumps(dict(files=files)))
    return tmp_path, files


def test_compression_replays_original_report(capture):
    folder, files = capture
    original = check_capture(folder, files).read_text()
    assert compact(folder) > 0
    assert compact(folder) == 0
    assert not (folder / DETAIL).exists()
    report = check_capture(folder, files)
    assert report.read_text(encoding="utf8", errors="replace") == original
    assert pc.document(folder / "receipt.json") == dict(files=files)
    assert set(p.name for p in folder.iterdir()) == {"receipt.json", DETAIL + ".gz"}


def test_reject_modified_or_ambiguous_capture(capture):
    folder, files = capture
    plain = folder / DETAIL
    plain.write_bytes(b"other")
    with pytest.raises(ValueError):
        compact(folder)
    assert plain.read_bytes() == b"other"
    packed = folder / (DETAIL + ".gz")
    packed.write_bytes(gzip.compress(b"other"))
    with pytest.raises(ValueError):
        check_capture(folder, files)
    plain.unlink()
    with pytest.raises(ValueError):
        check_capture(folder, files)


def test_failed_compression_preserves_source(capture, monkeypatch):
    folder, files = capture
    monkeypatch.setattr("capture_storage.shutil.copyfileobj", lambda *args: None)
    with pytest.raises(ValueError):
        compact(folder)
    assert check_capture(folder, files) == folder / DETAIL
