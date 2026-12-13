import numpy as np
import nvarray as nv


def as_nvarray(value):
    if isinstance(value, np.ndarray):
        if value.ndim == 0:
            return value.item()
        dtype = {'b': np.bool_, 'i': np.int64, 'u': np.int64, 'f': np.float64}
        if value.dtype.kind in dtype:
            value = value.astype(dtype[value.dtype.kind], copy=False)
        return nv.asarray(value)
    if isinstance(value, np.generic):
        return value.item()
    return value


def as_numpy(value):
    return np.asarray(value) if isinstance(value, nv.nvarray) else value


def arguments(args, kwargs):
    return (tuple(as_nvarray(value) for value in args),
            {key: as_nvarray(value) for key, value in kwargs.items()})


def apply_ease(function, value):
    from . import ease
    if function is ease.linear:
        return value
    if getattr(function, '__module__', None) == ease.__name__:
        return function(value)
    return as_nvarray(function(as_numpy(value)))


def evaluate(f, p, native):
    if not native and not isinstance(p, nv.nvarray):
        return f(p).reshape((-1, 1))
    if native:
        result = f(nv.asarray(as_nvarray(p))).reshape((-1, 1))
        return as_numpy(result) if isinstance(p, np.ndarray) else result
    return as_nvarray(f(as_numpy(p))).reshape((-1, 1))


def wrap(cls, f, native):
    sdf = cls(f)
    sdf._native = native
    return sdf
