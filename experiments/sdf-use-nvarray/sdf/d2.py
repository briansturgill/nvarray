import functools
import math
import numpy as np
import nvarray as _array
import operator

from . import dn, d3, ease, _array as _interop

# Constants

ORIGIN = _array.array((0, 0))

X = _array.array((1, 0))
Y = _array.array((0, 1))

UP = Y

# SDF Class

_ops = {}

class SDF2:
    _native = False

    def __init__(self, f):
        self.f = f
    def __call__(self, p):
        return _interop.evaluate(self.f, p, self._native)
    def __getattr__(self, name):
        if name in _ops:
            f = _ops[name]
            return functools.partial(f, self)
        raise AttributeError
    def __or__(self, other):
        return union(self, other)
    def __and__(self, other):
        return intersection(self, other)
    def __sub__(self, other):
        return difference(self, other)
    def k(self, k=None):
        self._k = k
        return self

def sdf2(f):
    def wrapper(*args, **kwargs):
        native = f.__module__ in (__name__, __package__ + '.text')
        if f.__module__ == __name__:
            args, kwargs = _interop.arguments(args, kwargs)
        return _interop.wrap(SDF2, f(*args, **kwargs), native)
    return wrapper

def op2(f):
    def wrapper(*args, **kwargs):
        native = f.__module__ in (__name__, dn.__name__)
        if native:
            args, kwargs = _interop.arguments(args, kwargs)
        return _interop.wrap(SDF2, f(*args, **kwargs), native)
    _ops[f.__name__] = wrapper
    return wrapper

def op23(f):
    def wrapper(*args, **kwargs):
        native = f.__module__ == __name__
        if native:
            args, kwargs = _interop.arguments(args, kwargs)
        return _interop.wrap(d3.SDF3, f(*args, **kwargs), native)
    _ops[f.__name__] = wrapper
    return wrapper

# Helpers

def _length(a):
    return _array.linalg.norm(a, axis=1)

def _normalize(a):
    a = _array.array(a)
    return a / _array.linalg.norm(a)

def _dot(a, b):
    return _array.sum(a * b, axis=1)

def _vec(*arrs):
    return _array.stack(arrs, axis=-1)

_min = _array.minimum
_max = _array.maximum

# Primitives

@sdf2
def circle(radius=1, center=ORIGIN):
    def f(p):
        return _length(p - center) - radius
    return f

@sdf2
def line(normal=UP, point=ORIGIN):
    normal = _normalize(normal)
    def f(p):
        return _array.dot(point - p, normal)
    return f

@sdf2
def slab(x0=None, y0=None, x1=None, y1=None, k=None):
    fs = []
    if x0 is not None:
        fs.append(line(X, (x0, 0)))
    if x1 is not None:
        fs.append(line(-X, (x1, 0)))
    if y0 is not None:
        fs.append(line(Y, (0, y0)))
    if y1 is not None:
        fs.append(line(-Y, (0, y1)))
    return intersection(*fs, k=k)

@sdf2
def rectangle(size=1, center=ORIGIN, a=None, b=None):
    if a is not None and b is not None:
        a = _array.array(a)
        b = _array.array(b)
        size = b - a
        center = a + size / 2
        return rectangle(size, center)
    size = _array.array(size)
    def f(p):
        q = _array.abs(p - center) - size / 2
        return _length(_max(q, 0)) + _min(_array.amax(q, axis=1), 0)
    return f

@sdf2
def rounded_rectangle(size, radius, center=ORIGIN):
    try:
        r0, r1, r2, r3 = radius
    except TypeError:
        r0 = r1 = r2 = r3 = radius
    def f(p):
        x = p[:,0]
        y = p[:,1]
        r = _array.zeros(len(p)).reshape((-1, 1))
        r[_array.logical_and(x > 0, y > 0)] = r0
        r[_array.logical_and(x > 0, y <= 0)] = r1
        r[_array.logical_and(x <= 0, y <= 0)] = r2
        r[_array.logical_and(x <= 0, y > 0)] = r3
        q = _array.abs(p) - size / 2 + r
        return (
            _min(_max(q[:,0], q[:,1]), 0).reshape((-1, 1)) +
            _length(_max(q, 0)).reshape((-1, 1)) - r)
    return f

@sdf2
def equilateral_triangle():
    def f(p):
        k = 3 ** 0.5
        p = _vec(
            _array.abs(p[:,0]) - 1,
            p[:,1] + 1 / k)
        w = p[:,0] + k * p[:,1] > 0
        q = _vec(
            p[:,0] - k * p[:,1],
            -k * p[:,0] - p[:,1]) / 2
        p = _array.where(w.reshape((-1, 1)), q, p)
        p = _vec(
            p[:,0] - _array.clip(p[:,0], -2, 0),
            p[:,1])
        return -_length(p) * _array.sign(p[:,1])
    return f

@sdf2
def hexagon(r):
    r *= 3 ** 0.5 / 2
    def f(p):
        k = _array.array((3 ** 0.5 / -2, 0.5, _array.tan(math.pi / 6)))
        p = _array.abs(p)
        p -= 2 * k[:2] * _min(_dot(k[:2], p), 0).reshape((-1, 1))
        p -= _vec(
            _array.clip(p[:,0], -k[2] * r, k[2] * r),
            _array.zeros(len(p)) + r)
        return _length(p) * _array.sign(p[:,1])
    return f

@sdf2
def rounded_x(w, r):
    def f(p):
        p = _array.abs(p)
        q = (_min(p[:,0] + p[:,1], w) * 0.5).reshape((-1, 1))
        return _length(p - q) - r
    return f

@sdf2
def polygon(points):
    points = [_array.array(p) for p in points]
    def f(p):
        n = len(points)
        d = _dot(p - points[0], p - points[0])
        s = _array.ones(len(p))
        for i in range(n):
            j = (i + n - 1) % n
            vi = points[i]
            vj = points[j]
            e = vj - vi
            w = p - vi
            b = w - e * _array.clip(_array.dot(w, e) / _array.dot(e, e), 0, 1).reshape((-1, 1))
            d = _min(d, _dot(b, b))
            c1 = p[:,1] >= vi[1]
            c2 = p[:,1] < vj[1]
            c3 = e[0] * w[:,1] > e[1] * w[:,0]
            c = _vec(c1, c2, c3)
            s = _array.where(_array.all(c, axis=1) | _array.all(~c, axis=1), -s, s)
        return s * _array.sqrt(d)
    return f

@sdf2
def vesica(r, d):
    def f(p):
        p = _array.abs(p)
        b = _array.sqrt(r * r - d * d)
        return _array.where(
            ((p[:,1] - b) * d > p[:,0] * b),
            _length(p - _array.array([0, b])),
            _length(p - _array.array([-d, 0])) - r)
    return f

# Positioning

@op2
def translate(other, offset):
    def f(p):
        return other(p - offset)
    return f

@op2
def scale(other, factor):
    try:
        x, y = factor
    except TypeError:
        x = y = factor
    s = (x, y)
    m = min(x, y)
    def f(p):
        return other(p / s) * m
    return f

@op2
def rotate(other, angle):
    s = _array.sin(angle)
    c = _array.cos(angle)
    m = 1 - c
    matrix = _array.array([
        [c, -s],
        [s, c],
    ]).T
    def f(p):
        return other(_array.dot(p, matrix))
    return f

@op2
def circular_array(other, count):
    angles = [i / count * 2 * math.pi for i in range(count)]
    return union(*[other.rotate(a) for a in angles])

# Alterations

@op2
def elongate(other, size):
    def f(p):
        q = _array.abs(p) - size
        x = q[:,0].reshape((-1, 1))
        y = q[:,1].reshape((-1, 1))
        w = _min(_max(x, y), 0)
        return other(_max(q, 0)) + w
    return f

# 2D => 3D Operations

@op23
def extrude(other, h):
    def f(p):
        d = other(p[:,[0,1]])
        w = _vec(d.reshape(-1), _array.abs(p[:,2]) - h / 2)
        return _min(_max(w[:,0], w[:,1]), 0) + _length(_max(w, 0))
    return f

@op23
def extrude_to(a, b, h, e=ease.linear):
    def f(p):
        d1 = a(p[:,[0,1]])
        d2 = b(p[:,[0,1]])
        t = _interop.apply_ease(e, _array.clip(p[:,2] / h, -0.5, 0.5) + 0.5)
        d = d1 + (d2 - d1) * t.reshape((-1, 1))
        w = _vec(d.reshape(-1), _array.abs(p[:,2]) - h / 2)
        return _min(_max(w[:,0], w[:,1]), 0) + _length(_max(w, 0))
    return f

@op23
def revolve(other, offset=0):
    def f(p):
        xy = p[:,[0,1]]
        q = _vec(_length(xy) - offset, p[:,2])
        return other(q)
    return f

# Common

union = op2(dn.union)
difference = op2(dn.difference)
intersection = op2(dn.intersection)
blend = op2(dn.blend)
negate = op2(dn.negate)
dilate = op2(dn.dilate)
erode = op2(dn.erode)
shell = op2(dn.shell)
repeat = op2(dn.repeat)
