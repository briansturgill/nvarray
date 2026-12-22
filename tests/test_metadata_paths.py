"""Check the documentation metadata built when the modules are imported."""

import nvarray as nv


def test_package_documentation_metadata():
    expected = {name: False for name in nv.__all__ if callable(getattr(nv, name))}
    assert expected
    assert nv.__pdoc__ == expected


def test_array_documentation_metadata():
    aliases = ("bool", "float64", "int64", "intp")
    assert all(nv.arrays.__pdoc__[name] is False for name in aliases)
    assert all(
        isinstance(nv.arrays.__pdoc__[name], str)
        for name in ("inf", "nan", "pi", "newaxis")
    )
    assert set(nv.arrays.__pdoc__) == {*aliases, "inf", "nan", "pi", "newaxis"}
