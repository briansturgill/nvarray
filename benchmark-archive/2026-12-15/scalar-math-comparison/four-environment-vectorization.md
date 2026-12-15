# Scalar math loop vectorization on Bill and Fred

The probe compiled four independent contiguous loops that call scalar `sin`, `cos`, `log`, and `exp` on binary64 values. Compiler diagnostics and generated assembly identify which calls run on vectors. The Windows compiler was MSVC 19.51 from Visual Studio 2026 18.11.1. The WSL compilers were GCC 15.2 on Bill and GCC 13.3 on Fred.

| Environment | Regular floating-point build | Fast floating-point probe |
| --- | --- | --- |
| Bill Windows x86-64 | MSVC `/O2 /fp:strict /arch:AVX2` used scalar calls | MSVC `/O2 /fp:fast /arch:AVX2` called four-double `__vdecl_*4` helpers and used scalar calls for the tail |
| Bill WSL x86-64 | GCC `-O3 -march=x86-64-v3` used scalar calls | GCC added `-ffast-math` and called four-double and two-double glibc libmvec symbols, with a scalar call for an odd tail |
| Fred Windows ARM64 | MSVC `/O2 /fp:strict` used scalar calls | MSVC `/O2 /fp:fast` used scalar calls |
| Fred WSL ARM64 | GCC `-O3` used scalar calls | GCC added `-ffast-math` and called two-double glibc libmvec symbols, with a scalar call for an odd tail |

## Bill Windows result bits

A separate MSVC `/fp:strict /MD` driver resolved the scalar calls directly from the system UCRT. The mapped loops were compiled with `/fp:fast /MD /arch:AVX2`. The driver compared a full array of 32,768 values in [0.05, 0.9] with UCRT and with one-value calls through the same loop.

| Function | Vector results that differed from UCRT | Maximum double steps from UCRT | One-value results that differed |
| --- | ---: | ---: | ---: |
| `sin` | 19,145 / 32,768 (58.4%) | 2 | 0 |
| `cos` | 24,186 / 32,768 (73.8%) | 3 | 0 |
| `log` | 9,188 / 32,768 (28.0%) | 2 | 0 |
| `exp` | 13,814 / 32,768 (42.2%) | 2 | 0 |

The probe covers code generation and sampled output bits for these four routines. It did not measure performance or floating-point flags.
