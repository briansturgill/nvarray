# NumPy transcendental paths on the tested environments

This covers the 16 real-valued functions in the [bit consistency probe](numpy-bit-consistency.md) at float64 and float32. The audit combines NumPy's runtime dispatch metadata, the source for releases 2.5.4 and 2.5.5, executable imports and disassembly, and direct comparison with the system scalar functions. The main math loop sources examined were identical in those two releases.

| Environment | NumPy target reported for sin, cos, log, exp | Float64 path for the audited functions | Float32 routines using NumPy SIMD on ordinary inputs |
| --- | --- | --- | --- |
| Bill Windows x86-64 | X86_V3 | Scalar UCRT | sin, cos, log, exp |
| Bill WSL x86-64 | X86_V3 | Scalar glibc libm | sin, cos, log, exp |
| Fluffy WSL ARM64 | ARM64 baseline with NEON | Scalar glibc libm | sin, cos |
| Fred WSL ARM64 | ARM64 baseline with NEON | Scalar glibc libm | sin, cos |
| Fred Windows ARM64 | ARM64 baseline with NEON | Scalar UCRT | sin, cos |
| Theburrow macOS ARM64 | ARM64 baseline with NEON | Scalar Apple libSystem | sin, cos |

General float64 power uses scalar pow in the tested builds. NumPy implements shortcuts for some scalar broadcast exponents. The macOS ARM64 trig loop wraps scalar sin, cos, and tan with special handling of nonfinite inputs. The float64 comparison in the earlier probe used finite target inputs.

- NumPy's float64 sin and cos loops call scalar math in every compiled CPU target. Bill WSL disassembly confirms scalar calls for those routines and for float64 log and exp even in the X86_V3 variants. Fluffy and Fred WSL used byte-identical NumPy modules, and their ARM64 disassembly confirms the same calls. The examined x86-64 and ARM64 Windows extension binaries import UCRT math. The macOS binary's scalar math imports resolve to libSystem. [NumPy trig loops](https://github.com/numpy/numpy/blob/v2.5.5/numpy/_core/src/umath/loops_trigonometric.dispatch.cpp#L215-L231)
- NumPy's float32 sin and cos use a polynomial SIMD kernel when FMA is available. It handles out-of-range inputs per lane and uses the same SIMD kernel on single values where a layout prevents a bulk call. The Bill systems also use NumPy's AVX2/FMA float32 exp and log kernels. These reuse the vector routine on one value when needed to keep strided results consistent. ARM64 uses scalar expf and logf in these builds. [NumPy trig loops](https://github.com/numpy/numpy/blob/v2.5.5/numpy/_core/src/umath/loops_trigonometric.dispatch.cpp#L118-L294) · [NumPy exp and log loops](https://github.com/numpy/numpy/blob/v2.5.5/numpy/_core/src/umath/loops_exponent_log.dispatch.c.src#L1276-L1342)
- NumPy can use separate AVX-512 code for float64 exp and log and use SVML for additional functions in eligible Linux x86-64 builds. Those paths were outside the CPU targets exercised here. [NumPy build settings](https://github.com/numpy/numpy/blob/v2.5.5/numpy/_core/meson.build#L89-L102) · [NumPy AVX-512 math loops](https://github.com/numpy/numpy/blob/v2.5.5/numpy/_core/src/umath/loops_umath_fp.dispatch.c.src)

## Constant-exponent power shortcut

The earlier power fixture used varying exponents. A follow-up compared a broadcast scalar exponent with an array filled with that exponent, using 100,000 bases from 0.05 to 0.9. Exponents −1, 0.5, and 2 yielded occasional one-step differences on all six builds in both precisions. Exponents 0 and 1 matched on those positive inputs.

For example, Fluffy, Fred WSL, and Bill WSL each had 87 float64 differences for exponent 0.5, and Theburrow had 148. NumPy uses sqrt for the scalar 0.5 shortcut and pow for the repeated exponent array on these builds. [NumPy power loop](https://github.com/numpy/numpy/blob/v2.5.5/numpy/_core/src/umath/loops_umath_fp.dispatch.c.src#L144-L207)
