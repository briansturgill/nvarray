"""Compare the public array API with the checked-in binary64 references."""

import ctypes
from pathlib import Path
import platform
import sys

import numpy as np

CHECKS = Path(__file__).resolve().parent
CHECKOUT = Path.cwd().resolve()
sys.path.insert(0, str(CHECKOUT))

import nvarray as nv
from nvarray import _core


ROUNDING_NAMES = ("nearest", "toward zero", "upward", "downward")
OPS = {
    "asin": "arcsin", "acos": "arccos", "atan": "arctan", "atan2": "arctan2",
    "sinh": "sinh", "asinh": "arcsinh", "exp": "exp", "expm1": "expm1",
    "log": "log", "log2": "log2", "log10": "log10", "log1p": "log1p", "pow": "power",
}


def open_native_rounding():
    extensions = {"Windows": ".dll", "Darwin": ".dylib", "Linux": ".so"}
    path = CHECKOUT / "build" / "transcendental-validation" / ("rounding" + extensions[platform.system()])
    if not path.is_file():
        raise FileNotFoundError(f"Build {path} using AI Files/TRANSCENDENTAL_HANDOFF.md")
    library = ctypes.CDLL(str(path))
    library.nvarray_rounding_mode.argtypes = [ctypes.c_int]
    library.nvarray_get_rounding.argtypes = []
    library.nvarray_set_rounding.argtypes = [ctypes.c_int]
    return library


def use_rounding(library, mode):
    if mode < 0 or library.nvarray_set_rounding(mode) or library.nvarray_get_rounding() != mode:
        raise RuntimeError(f"could not set the native rounding mode {mode}")


def verify_bits(actual, reference, case):
    bits = np.asarray(actual).view(np.uint64)
    np.testing.assert_array_equal(bits, reference, err_msg=case)


def expected(data, key, nearest, mode):
    return nearest if mode == 0 else nearest ^ data[f"{key}_delta{mode}"]


def verify_trig(library, modes):
    normal_count = 0
    edge_differences = 0
    edge_count = 0
    with np.load(CHECKS / "trig-reference.npz", allow_pickle=False) as data:
        source = data["x"]
        normal = (np.abs(source) >= np.finfo(np.float64).tiny) & np.isfinite(source)
        out = nv.empty(8192)
        for mode, flag in enumerate(modes):
            use_rounding(library, flag)
            for name in ("sin", "cos", "tan"):
                reference = expected(data, name, data[f"{name}_nearest"], mode)
                op = getattr(nv, name)
                for start in range(0, source.size, out.size):
                    end = min(start + out.size, source.size)
                    current_out = out[:end - start]
                    assert op(nv.array(source[start:end]), out=current_out) is current_out
                    actual = np.asarray(current_out).view(np.uint64)
                    truth = reference[start:end]
                    ordinary = normal[start:end]
                    np.testing.assert_array_equal(
                        actual[ordinary], truth[ordinary],
                        err_msg=f"{name}, {ROUNDING_NAMES[mode]}, block starting at {start}",
                    )
                    normal_count += int(np.count_nonzero(ordinary))
                    edge_count += int(np.count_nonzero(~ordinary))
                    edge_differences += int(np.count_nonzero((actual != truth) & ~ordinary))
    print(f"Trig matched {normal_count:,} ordinary results. "
          f"{edge_differences} of {edge_count} exceptional results differed from the reference.")


def verify_corpus(library, modes, corpus_name, dense=False):
    verified = 0
    with np.load(CHECKS / corpus_name, allow_pickle=False) as data:
        for key, name in OPS.items():
            op = getattr(nv, name)
            operands = [data[f"{key}_x"]]
            if key in ("pow", "atan2"):
                operands.append(data[f"{key}_y"])
            direct = tuple(nv.array(values) for values in operands)
            reversed_view = tuple(values[::-1] for values in direct)
            strided = tuple(nv.array(np.repeat(values, 2))[::2] for values in operands)
            out = nv.empty(len(operands[0]))
            nearest = data[f"{key}_nearest"]
            for mode, flag in enumerate(modes):
                use_rounding(library, flag)
                target = expected(data, key, nearest, mode)
                case = f"{name}, {ROUNDING_NAMES[mode]}"
                verify_bits(op(*direct), target, case + ", allocating")
                verify_bits(op(*reversed_view), target[::-1], case + ", reversed")
                verify_bits(op(*strided), target, case + ", strided")
                assert op(*direct, out=out) is out
                verify_bits(out, target, case + ", reused output")
                verified += 4 * target.size
                if key == "pow":
                    verify_bits(direct[0] ** direct[1], target, case + ", **")
                    verified += target.size
                if dense:
                    matrix = tuple(values.reshape((256, 256))[::-1, ::-1] for values in direct)
                    verify_bits(np.asarray(op(*matrix)).reshape(-1), target[::-1], case + ", reversed 2D")
                    first, *rest = direct
                    aliased = first.copy()
                    assert op(aliased, *rest, out=aliased) is aliased
                    verify_bits(aliased, target, case + ", aliased output")
                    verified += 2 * target.size
    print(f"{corpus_name} matched {verified:,} public array results.")


def main():
    module = Path(_core.__file__).resolve()
    if module.parent != CHECKOUT / "nvarray":
        raise RuntimeError(f"expected the extension in {CHECKOUT / 'nvarray'}, got {module}")
    print(module, flush=True)
    library = open_native_rounding()
    original = library.nvarray_get_rounding()
    modes = tuple(library.nvarray_rounding_mode(i) for i in range(4))
    try:
        verify_trig(library, modes)
        verify_corpus(library, modes, "reference-corpus.npz")
        verify_corpus(library, modes, "fast-range-corpus.npz", dense=True)
    finally:
        use_rounding(library, original)


if __name__ == "__main__":
    main()
