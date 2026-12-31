# Summary of all benchmarks

Every call of the full benchmark. A number such as 3.1x means nvarray takes 3.1 times as long.

The BENCHMARK files next to this one hold a single timing of each call, so a row there can be slow by
chance. The first table counts those rows as they stand. The tables after it cover the normal builds only,
and there a call that looked slow was timed again three times, in turn with the other version.

## The BENCHMARK files, against NumPy

| Report | Compared | nvarray faster | Over 1.2x slower | Over 2x | Over 3x | Slowest | Median |
|:---|---:|---:|---:|---:|---:|---:|:---|
| CURRENT aarch64_linux_fluffy | 4,935 | 4,788 | 64 | 6 | 0 | 2.6x | 2.68x faster |
| CURRENT amd64_windows_bill | 4,935 | 4,685 | 85 | 3 | 0 | 2.7x | 2.96x faster |
| CURRENT arm64_darwin_imac.local | 4,935 | 4,757 | 48 | 6 | 0 | 2.8x | 2.94x faster |
| CURRENT arm64_windows_fluffy | 4,936 | 4,729 | 90 | 15 | 0 | 2.6x | 2.85x faster |
| CURRENT x86_64_linux_george2 | 4,936 | 4,645 | 78 | 0 | 0 | 1.9x | 2.94x faster |
| COMMON aarch64_linux_fluffy | 4,934 | 4,621 | 138 | 6 | 0 | 2.9x | 2.53x faster |
| COMMON arm64_windows_fluffy | 4,935 | 4,478 | 266 | 61 | 10 | 5.3x | 2.55x faster |
| COMMON x86_64_linux_george2 | 4,936 | 4,358 | 307 | 25 | 3 | 4.1x | 2.51x faster |

COMMON is the portable build, which leaves out the native instructions. The wheels are normal builds.
George2's portable report was made with GCC 14. With GCC 11, 72 of its rows were over 3x slower, up to 7.5x.

### Rows over 3x slower than NumPy in those files

| Call | Input | Report | Slower |
|:---|:---|:---|---:|
| Output reuse: rint | 512 × 3, float64 | COMMON arm64_windows_fluffy | 5.3x |
| Output reuse: floor | 128 × 256, float64, column-major input and output | COMMON x86_64_linux_george2 | 4.1x |
| Output reuse: maximum: paired column views, reversed, left | 35,937 rows, parent width 2, float64 | COMMON arm64_windows_fluffy | 3.5x |
| Output reuse: minimum: paired column views, reversed, left | 35,937 rows, parent width 2, float64 | COMMON arm64_windows_fluffy | 3.5x |
| Output reuse: fmin: paired column views, reversed, left | 35,937 rows, parent width 3, float64 | COMMON arm64_windows_fluffy | 3.3x |
| rint | 1,024 elements | COMMON arm64_windows_fluffy | 3.3x |
| Output reuse: floor | 99 × 331, float64, column-major input and output | COMMON x86_64_linux_george2 | 3.3x |
| Order queries: argmax | 256 × 128 float64, axis 1 | COMMON x86_64_linux_george2 | 3.2x |
| Output reuse: minimum: paired column views, reversed, left | 35,937 rows, parent width 3, float64 | COMMON arm64_windows_fluffy | 3.2x |
| Output reuse: maximum: paired column views, reversed, left | 35,937 rows, parent width 3, float64 | COMMON arm64_windows_fluffy | 3.2x |
| Output reuse: fmin: paired column views, reversed, left | 35,937 rows, parent width 2, float64 | COMMON arm64_windows_fluffy | 3.2x |
| Output reuse: fmax: paired column views, reversed, left | 35,937 rows, parent width 3, float64 | COMMON arm64_windows_fluffy | 3.2x |
| Output reuse: fmax: paired column views, reversed, left | 35,937 rows, parent width 2, float64 | COMMON arm64_windows_fluffy | 3.1x |

## Normal builds against NumPy, slow calls timed again

| System | Compared | nvarray faster | Over 1.2x slower | Over 1.2x, up to 200 numbers | Over 2x | Over 3x | Median |
|:---|---:|---:|---:|---:|---:|---:|:---|
| Bill | 4,934 | 4,706 | 86 | 3 | 3 | 0 | 2.97x faster |
| George2 | 4,934 | 4,657 | 80 | 3 | 0 | 0 | 2.94x faster |
| theburrow | 4,934 | 4,762 | 48 | 1 | 6 | 0 | 2.94x faster |
| Fred, Windows | 4,934 | 4,727 | 99 | 1 | 14 | 0 | 2.79x faster |
| Fred, WSL | 4,934 | 4,759 | 53 | 1 | 5 | 0 | 2.67x faster |

### Over 3x slower than NumPy

None.

## Normal builds against v0.9.6, slow calls timed again

| System | Compared | nvarray faster | Over 1.2x slower | Over 1.2x, up to 200 numbers | Over 2x | Over 3x | Median |
|:---|---:|---:|---:|---:|---:|---:|:---|
| Bill | 4,887 | 3,526 | 796 | 252 | 247 | 128 | 1.63x faster |
| George2 | 4,928 | 3,605 | 699 | 245 | 168 | 56 | 1.55x faster |
| theburrow | 4,897 | 3,545 | 725 | 229 | 187 | 68 | 1.40x faster |
| Fred, Windows | 4,834 | 3,525 | 776 | 255 | 219 | 72 | 1.55x faster |
| Fred, WSL | 4,917 | 3,396 | 699 | 282 | 156 | 60 | 1.63x faster |

The largest losses here come from the benchmark's own numbers. v0.9.6 noticed when an array repeats
the same values in a fixed order, or when `interp` is asked for the line y = x, and took a shortcut.
On Bill with ordinary numbers in any order, in microseconds:

| Call | v0.9.6, benchmark's numbers | v0.9.6, ordinary numbers | Now, ordinary numbers |
|:---|---:|---:|---:|
| unique, 1,024 different numbers | 0.6 | 25.0 | 12.1 |
| unique, 1,024 numbers of 11 values | 0.6 | 7.6 | 13.4 |
| interp, 1,024 queries, uneven samples | 1.3 | 17.3 | 12.4 |
| arccos, 1,024 numbers | 0.6 | 7.5 | 7.9 |
| tan, 1,024 numbers | 0.6 | 6.4 | 7.2 |

The rest haven't all been looked at one by one. Sorting numbers with few different values (3 before,
13 now) and `bincount` (0.7 before, 1.8 now) are real losses.

### Over 3x slower than v0.9.6

| Call | Input | Bill | George2 | theburrow | Fred, Windows | Fred, WSL |
|:---|:---|---:|---:|---:|---:|---:|
| linspace: subnormal scalar endpoints | 512 samples | **36.8x** | **28.8x** | 1.6x | 1.7x | 1.4x |
| interp | 1,024 elements | **8.0x** | **5.1x** | **19.1x** | **10.4x** | **8.0x** |
| Output reuse: sin | 4 × 512 × 8, stepped int64 input and float64 output | **5.7x** | **7.9x** | **9.6x** | **13.7x** | **15.8x** |
| unique | 1,024 elements | **10.2x** | **13.6x** | **7.4x** | **12.2x** | **8.9x** |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | **12.7x** | 1.0x | 1.0x | 2.0x | 1.8x |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | **12.6x** | 1.0x | 1.0x | 1.9x | 1.9x |
| squared length | 16,384 values, stepped bool | **8.3x** | **8.6x** | **10.9x** | **8.1x** | **3.5x** |
| tan | 1,024 elements | **9.9x** | 1.0x | 1.0x | 1.2x | 1.1x |
| stack: rank 1, bool, contiguous, axis=1 | 4,097 elements | 1.1x | 1.1x | **9.8x** | 0.9x | 1.2x |
| stack: rank 1, bool, column, axis=1 | 4,097 elements | 1.1x | 1.1x | **9.7x** | 0.9x | 1.2x |
| arccos | 1,024 elements | **9.5x** | 1.0x | 1.0x | 1.0x | 1.0x |
| 2D logical or with broadcast output | 512 × 3, float64/float64, contiguous | **8.9x** | **3.9x** | **3.5x** | **5.3x** | **4.6x** |
| 2D log10 finite-domain | 48 × 64, float64, reversed | **6.1x** | **8.8x** | **5.1x** | 1.8x | 2.7x |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | **8.3x** | 0.9x | 1.0x | 1.3x | 1.0x |
| Strided predicates: isinf | 256 × 128, float64, fully reversed | **7.9x** | 2.0x | 1.9x | **7.4x** | **4.0x** |
| 2D log2 finite-domain | 48 × 64, float64, reversed | **7.8x** | **6.2x** | **5.2x** | 1.3x | 1.5x |
| 2D sinh finite-domain | 48 × 64, float64, reversed | **7.8x** | 1.0x | 1.0x | 1.6x | 1.9x |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | **7.7x** | **3.4x** | **3.5x** | **6.6x** | **3.8x** |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | **7.7x** | 1.0x | 1.0x | 1.6x | 2.1x |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | **7.4x** | **4.0x** | **3.9x** | **6.1x** | **4.2x** |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | **7.2x** | **4.2x** | **3.9x** | **6.0x** | **4.3x** |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 2.7x | 2.2x | 2.5x | **7.0x** | 2.5x |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | **7.0x** | 1.0x | 1.0x | 1.6x | 2.7x |
| unique: return counts | 512 elements | **7.0x** | **6.7x** | **3.6x** | **6.5x** | **5.7x** |
| cos | 1,024 elements | **6.8x** | 1.0x | 1.0x | 1.0x | 1.0x |
| 2D arccos finite-domain | 48 × 64, float64, reversed | **6.6x** | 1.0x | 1.0x | 1.0x | 1.0x |
| 2D log finite-domain | 48 × 64, float64, reversed | **5.4x** | **6.6x** | **5.1x** | 1.2x | 1.4x |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | **6.5x** | 1.0x | 1.0x | 1.4x | 1.0x |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 0.5x | 1.1x | **6.5x** | 2.4x | 1.9x |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | **6.4x** | 1.0x | 1.0x | 1.0x | 1.0x |
| Output reuse: ptp | 512 × 3, float64 | 1.5x | 1.7x | **3.4x** | **6.4x** | 1.8x |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | **6.3x** | 0.9x | 1.0x | 1.4x | 1.0x |
| sin | 1,024 elements | **6.3x** | 1.0x | 1.0x | 1.0x | 1.0x |
| vector norm: ord=-1, axis=0 | 8 elements | **6.2x** | **5.4x** | **4.5x** | **4.4x** | **3.7x** |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 1.3x | 1.2x | 1.3x | **6.1x** | 1.3x |
| 2D log1p finite-domain | 48 × 64, float64, reversed | **6.1x** | 1.0x | 1.0x | 1.6x | 2.7x |
| 2D arctan finite-domain | 48 × 64, float64, reversed | **6.1x** | 1.0x | 1.0x | 1.3x | 1.0x |
| Strided predicates: signbit | 256 × 128, float64, fully reversed | **4.5x** | 1.9x | 1.4x | **6.1x** | **4.3x** |
| linalg.norm | 24 × 18, float64, ord='nuc' | **5.3x** | **5.6x** | **5.9x** | **5.7x** | **5.9x** |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | **5.9x** | 1.0x | 1.0x | 1.3x | 1.0x |
| 2D tan finite-domain | 48 × 64, float64, contiguous | **5.9x** | 1.0x | 1.0x | 1.1x | 1.1x |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | **5.8x** | 0.9x | 1.0x | 1.1x | 1.5x |
| Arguments: ptp keepdims | 512 × 3, float64 | 1.4x | 1.6x | **3.0x** | **5.8x** | 1.7x |
| Output reuse: hypot | 512 × 3, float64 | **5.8x** | 1.0x | **3.7x** | **4.7x** | 1.0x |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | **5.7x** | 0.9x | 1.0x | 1.9x | 2.6x |
| 2D exp finite-domain | 48 × 64, float64, contiguous | **5.7x** | 0.9x | **4.6x** | 0.9x | 1.0x |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | **3.5x** | 2.9x | **5.6x** | **3.5x** | **4.5x** |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | **4.2x** | **5.6x** | 2.9x | **3.3x** | **3.1x** |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | **5.6x** | 0.9x | 1.0x | 1.0x | 1.6x |
| linalg.det | 32 × 32 | 1.9x | 2.4x | **3.2x** | 2.5x | **5.5x** |
| determinant | 32 × 32 | 2.1x | 2.4x | **3.2x** | 2.6x | **5.5x** |
| 2D log finite-domain | 48 × 64, float64, contiguous | **5.4x** | 0.9x | 1.0x | 1.3x | 1.0x |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | **4.0x** | **5.4x** | 2.7x | **3.1x** | 2.8x |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | **4.9x** | **5.3x** | 2.9x | **3.2x** | **3.3x** |
| hypot | 1,024 elements | **5.3x** | 1.0x | 2.7x | **3.5x** | 1.8x |
| Strided predicates: isnan | 256 × 128, float64, fully reversed | **5.2x** | **3.2x** | 1.3x | **4.6x** | **3.0x** |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | **4.8x** | **5.2x** | 2.7x | **3.1x** | **3.2x** |
| Strided predicates: isneginf | 256 × 128, float64, fully reversed | **5.1x** | 1.5x | 1.2x | **3.5x** | 2.1x |
| sort | 64 × 64, bool, strided axis 0 | **3.4x** | 2.3x | **3.4x** | **5.1x** | **4.1x** |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | **3.2x** | **5.0x** | **3.7x** | **4.3x** | **3.6x** |
| searchsorted | 1,024 elements | **3.0x** | 1.8x | 2.5x | **5.0x** | 1.6x |
| Order queries: searchsorted | 4,096 int64 values, 32 × 32 queries, strided | 2.6x | 2.1x | **5.0x** | **4.4x** | 2.5x |
| Arguments: diff boundaries | 8 × 3, float64 | **4.8x** | **3.8x** | **4.6x** | **4.1x** | **5.0x** |
| Arguments: allclose equal nan | 512 × 3, float64 | 0.9x | 2.9x | **4.9x** | 0.6x | 2.0x |
| 2D tan finite-domain | 48 × 64, float64, reversed | **4.9x** | 1.0x | 1.0x | 1.1x | 1.1x |
| 2D exp finite-domain | 48 × 64, float64, reversed | **4.8x** | 0.9x | **4.8x** | 0.9x | 1.0x |
| bincount | 1,024 elements | **3.9x** | **4.4x** | 2.0x | **4.2x** | **4.8x** |
| Typed indices: take | 1,024 indices, int64 matrix, reversed 3D int64 indices | 2.4x | 2.8x | **3.8x** | **4.8x** | **3.9x** |
| Output reuse: any | 512 × 3, float64 | **4.6x** | 1.7x | 2.8x | 2.9x | **3.1x** |
| Strided predicates: isposinf | 256 × 128, float64, fully reversed | **4.6x** | 1.3x | 1.2x | **4.1x** | 2.1x |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | **3.3x** | 3.0x | **4.6x** | 2.8x | **3.7x** |
| Strided predicates: isfinite | 256 × 128, float64, fully reversed | **3.0x** | 2.1x | 2.8x | **4.6x** | **3.0x** |
| integer power | 1,024 elements, int64 | 2.2x | **3.4x** | 2.0x | **4.5x** | **3.5x** |
| integer pow | 1,024 elements, int64 | 2.2x | **3.4x** | 2.0x | **4.5x** | **3.6x** |
| Output reuse: take | 512 × 3, float64 | **3.5x** | **4.4x** | **3.5x** | **4.0x** | **4.2x** |
| unique: axis=0, return index | 512 × 2 | 1.2x | 1.0x | **4.4x** | 2.2x | 2.5x |
| 2D cos finite-domain | 48 × 64, float64, contiguous | **4.4x** | 1.0x | 1.0x | 1.0x | 1.0x |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 2.2x | 2.4x | **4.3x** | **4.0x** | **3.1x** |
| ravel multi index | 3 elements | **3.4x** | **3.6x** | **4.3x** | **3.2x** | **4.0x** |
| 2D cos finite-domain | 48 × 64, float64, reversed | **4.2x** | 1.0x | 1.0x | 1.0x | 1.0x |
| Output reuse: logical xor | 512 × 3, float64 | **4.2x** | 1.2x | 1.0x | 1.6x | 1.3x |
| Output reuse: fmin | 512 × 3, float64 | **4.2x** | 1.3x | 1.2x | 1.3x | 1.4x |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 2.1x | 2.2x | **4.2x** | **3.6x** | 2.9x |
| inner | 4,096 values per vector, 8 × 8 Boolean inner products | **3.7x** | **4.2x** | **3.3x** | **3.3x** | **3.1x** |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 2.4x | **4.1x** | 3.0x | **3.8x** | **3.3x** |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 2.3x | 2.5x | **3.9x** | **4.1x** | 3.0x |
| integer operator.power | 1,024 elements, int64 | 2.0x | 2.9x | 1.9x | **4.1x** | **3.4x** |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 2.0x | 2.5x | **3.9x** | **4.1x** | 2.9x |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2.9x | **3.5x** | **4.1x** | **3.9x** | **3.8x** |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2.9x | **3.5x** | **4.1x** | **3.9x** | **3.8x** |
| Output reuse: sqrt | 4 × 512 × 8, stepped int64 input and float64 output | **4.1x** | 1.4x | 2.8x | 2.2x | 2.4x |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | **3.2x** | **4.0x** | **3.5x** | **3.6x** | **3.6x** |
| Output reuse: less equal | 128 × 256, float64, column-major input and output | **3.7x** | 1.7x | 1.3x | **4.0x** | 1.3x |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 2.5x | 2.8x | 2.5x | **4.0x** | 2.5x |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 2.6x | 2.2x | **4.0x** | 2.1x | 2.2x |
| 2D sin finite-domain | 48 × 64, float64, reversed | **4.0x** | 1.0x | 1.0x |  | 1.0x |
| Output reuse: less | 128 × 256, float64, column-major input and output | **3.7x** | 1.7x | 1.3x | **4.0x** | 1.4x |
| Output reuse: less equal | 99 × 331, float64, column-major input and output | **3.4x** | 1.6x | 1.3x | **4.0x** | 1.3x |
| Output reuse: ptp | 8 × 3, float64 | **3.2x** | 2.7x | **3.3x** | **4.0x** | **3.2x** |
| Output reuse: greater equal | 99 × 331, float64, column-major input and output | **3.4x** | 1.6x | 1.3x | **4.0x** | 1.3x |
| 2D sin finite-domain | 48 × 64, float64, contiguous | **4.0x** | 1.0x | 1.0x | 1.0x | 1.0x |
| Output reuse: greater equal | 128 × 256, float64, column-major input and output | **3.7x** | 1.7x | 1.3x | **4.0x** | 1.3x |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | **3.7x** | 2.9x | 2.3x | 2.9x | **3.9x** |
| Output reuse: less | 99 × 331, float64, column-major input and output | **3.5x** | 1.6x | 1.3x | **3.9x** | 1.4x |
| Arguments: isclose equal nan | 512 × 3, float64 | 0.8x | 2.1x | **3.9x** | 0.6x | 2.1x |
| Output reuse: greater | 128 × 256, float64, column-major input and output | **3.7x** | 1.8x | 1.3x | **3.9x** | 1.3x |
| Output reuse: add | 99 × 331, float64, column-major input and output | **3.9x** | 1.7x | 1.4x | 2.0x | 0.7x |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | **3.9x** | 2.2x | **3.2x** | 2.2x | 0.6x |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | **3.9x** | 2.2x | 3.0x | 2.4x | 0.6x |
| unique: axis=0, return counts | 512 × 2 | 1.1x | 1.0x | **3.8x** | 2.2x | 2.3x |
| Output reuse: multiply | 99 × 331, float64, column-major input and output | **3.8x** | 1.7x | 1.4x | 2.0x | 0.7x |
| Slice assignment | 4 × 4 × 8, int64 to float64, reversed middle axis | **3.4x** | **3.8x** | **3.3x** | 2.0x | **3.1x** |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | **3.3x** | 2.6x | **3.3x** | **3.5x** | **3.8x** |
| Output reuse: logical and | 512 × 3, float64 | **3.8x** | 1.1x | 0.9x | 1.5x | 0.4x |
| Output reuse: equal | 128 × 256, float64, column-major input and output | **3.8x** | 1.8x | 1.3x | 2.3x | 1.2x |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 2.0x | 2.4x | **3.8x** | **3.7x** | 2.9x |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 2.1x | 2.4x | **3.7x** | **3.7x** | 2.9x |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 1.1x | 1.0x | **3.7x** | 2.1x | 2.3x |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2.2x | 2.5x | **3.7x** | 2.9x | **3.0x** |
| Output reuse: not equal | 128 × 256, float64, column-major input and output | **3.7x** | 1.7x | 1.3x | 1.9x | 1.3x |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | **3.7x** | 2.9x | 2.3x | 2.9x | **3.7x** |
| Arguments: sort descending | 512 × 3, float64 | **3.1x** | **3.7x** | 2.2x | 2.8x | 2.6x |
| take | 1,024 elements | **3.7x** | **3.7x** | 2.9x | **3.5x** | 1.9x |
| vector norm: ord=-2, axis=0 | 8 elements | **3.7x** | **3.3x** | 2.9x | **3.0x** | 3.0x |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | **3.3x** | 2.6x | **3.4x** | **3.5x** | **3.7x** |
| 2D repeat, axis 1 | 64 × 48, reversed bool, variable counts | 2.6x | 1.5x | 1.7x | **3.6x** | 0.9x |
| Arguments: add casting unsafe | 8 × 3, float64 | **3.5x** | **3.4x** | 2.9x | 2.9x | **3.6x** |
| vector norm: ord=3, axis=0 | 8 elements | **3.6x** | **3.3x** | 3.0x | 2.9x | 2.8x |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 2.2x | **3.6x** | **3.3x** | 3.0x | **3.1x** |
| Output reuse: negative | 128 × 256, float64, column-major input and output | **3.6x** | 1.8x | 1.4x | 2.2x | 0.6x |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 2.0x | 1.5x | **3.6x** | 1.6x | 1.8x |
| argsort | 64 × 64, bool, strided axis 0 | 1.5x | 1.8x | **3.4x** | **3.2x** | **3.6x** |
| Arguments: divmod partial out | 512 × 3, float64 | 1.4x | 2.5x | **3.5x** | **3.6x** | **3.4x** |
| Output reuse: bitwise or | 99 × 331, int64, column-major input and output | **3.6x** | 1.8x | 1.4x | 2.3x | 0.6x |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 2.2x | **3.6x** | **3.3x** | 3.0x | **3.2x** |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | **3.6x** | 1.5x | 2.3x | 1.5x | 1.2x |
| Output reuse: square | 128 × 256, float64, column-major input and output | **3.5x** | 1.9x | 1.4x | 1.9x | 0.9x |
| isclose | 128 × 128, strided int64, broadcast column | 2.1x | 1.7x | **3.5x** | 1.6x | 1.9x |
| Truth queries: any | 8 × 32 × 32, float64, stepped last axis, all zeros | **3.5x** | **3.1x** | 2.3x | 1.5x | 0.4x |
| argsort | 16 × 64, int64, 13 distinct keys, strided axis 0 | 2.6x | **3.5x** | 2.0x | 2.2x | 2.1x |
| Output reuse: invert | 99 × 331, int64, column-major input and output | **3.5x** | 1.8x | 1.4x | 2.1x | 0.6x |
| Output reuse: add | 128 × 256, int64, column-major input and output | **3.5x** | 1.8x | 1.4x | 1.4x | 2.2x |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | **3.5x** | 2.5x | 2.0x | 2.1x | 1.7x |
| ravel multi index | 64 × 64, broadcast, per-axis modes | 3.0x | **3.5x** | 2.1x | 2.1x | 1.5x |
| Output reuse: equal | 99 × 331, float64, column-major input and output | **3.4x** | 1.6x | 1.3x | 2.4x | 1.3x |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 2.8x | **3.4x** | 2.8x | **3.4x** | **3.2x** |
| Output reuse: add | 32,768 elements, packed float64 | **3.4x** | 1.7x | 1.4x | 0.8x | 0.7x |
| dot | 64 values per vector, stepped bool vectors, no shared true value | 1.7x | 2.3x | **3.4x** | 2.0x | 1.8x |
| Output reuse: square | 99 × 331, float64, column-major input and output | **3.4x** | 2.0x | 1.4x | 1.9x | 0.9x |
| ravel multi index | 1,024 elements | **3.4x** | 2.3x | 2.4x | 2.6x | **3.1x** |
| Output reuse: bitwise and | 128 × 256, int64, column-major input and output | **3.4x** | 1.8x | 1.4x | 2.4x | 0.6x |
| argsort | 16 × 64, finite float64, strided axis 0 | 2.9x | **3.4x** | 2.0x | 1.8x | 1.9x |
| Output reuse: not equal | 99 × 331, float64, column-major input and output | **3.4x** | 1.6x | 1.3x | **3.1x** | 1.3x |
| Output reuse: greater | 99 × 331, float64, column-major input and output | **3.4x** | 1.6x | 1.5x | 2.7x | 1.3x |
| Output reuse: bitwise xor | 99 × 331, int64, column-major input and output | **3.4x** | 1.8x | 1.4x | 2.8x | 0.6x |
| Output reuse: bitwise and | 99 × 331, int64, column-major input and output | **3.4x** | 1.8x | 1.4x | 2.8x | 0.5x |
| operator.floordiv | 1,024 elements | 0.7x | 2.8x | 1.9x | **3.0x** | **3.4x** |
| Output reuse: add | 99 × 331, int64, column-major input and output | **3.4x** | 1.8x | 1.4x | 2.8x | 2.2x |
| Output reuse: bitwise xor | 128 × 256, int64, column-major input and output | **3.3x** | 1.8x | 1.4x | 1.5x | 0.6x |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | **3.3x** | 2.4x | 1.8x | 2.0x | 1.7x |
| Output reuse: multiply | 128 × 256, float64, column-major input and output | **3.3x** | 1.7x | 1.4x | 2.2x | 0.7x |
| argsort | 16 × 64, int64, wide range, strided axis 0 | 2.3x | **3.3x** | 1.9x | 2.0x | 1.8x |
| integer floor divide | 1,024 elements, int64 | 0.7x | 2.9x | 1.9x | 2.8x | **3.3x** |
| Arguments: add casting unsafe | 512 × 3, float64 | 1.3x | **3.3x** | 1.7x | 1.9x | 1.4x |
| Output reuse: absolute | 99 × 331, float64, column-major input and output | **3.3x** | 1.8x | 1.4x | 2.1x | 0.5x |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 2.2x | **3.3x** | 2.2x | 2.0x | 2.0x |
| Output reuse: sqrt | 128 × 256, float64, column-major input and output | **3.3x** | 1.9x | 1.4x | 2.7x | 2.5x |
| Output reuse: all | 512 × 3, float64 | 2.8x | 1.7x | 2.1x | **3.2x** | **3.3x** |
| Output reuse: negative | 99 × 331, float64, column-major input and output | **3.3x** | 1.8x | 1.4x | 2.1x | 0.6x |
| Row scatter | 64 × 48 × 8, int64 to float64, reversed row indices | **3.2x** | 1.7x | 1.7x | 1.3x | 0.9x |
| Arguments: argsort descending | 512 × 3, float64 | 2.8x | **3.1x** | 2.1x | 2.5x | **3.2x** |
| Output reuse: add | 128 × 256, float64, column-major input and output | **3.2x** | 1.8x | 1.4x | 2.1x | 0.7x |
| sort | 16 × 64, finite float64, strided axis 0 | **3.0x** | **3.2x** | 2.0x | 1.7x | 1.9x |
| stack: rank 1, bool, contiguous, axis=1 | 576 elements | 1.2x | 1.2x | **3.2x** | 1.0x | 1.2x |
| stack: rank 1, bool, column, axis=1 | 576 elements | 1.2x | 1.2x | **3.2x** | 1.0x | 1.2x |
| Broadcast assignment | 4 × 128 × 32 × 2, stepped float64 | 2.8x | **3.2x** | 1.1x | 2.1x | 1.9x |
| Order queries: searchsorted | 4,096 float64 values, 32 × 32 queries, strided | 2.0x | 2.8x | **3.2x** | 2.6x | 1.9x |
| Output reuse: invert | 128 × 256, int64, column-major input and output | **3.2x** | 1.8x | 1.4x | 2.2x | 0.5x |
| Arguments: take clip | 512 × 3, float64 | 2.9x | **3.1x** | 2.1x | 3.0x | **3.0x** |
| Arguments: take wrap | 512 × 3, float64 | 2.9x | **3.1x** | 2.2x | 2.9x | **3.0x** |
| sum function: out | 512 × 4 × 3, float64 | 2.4x | **3.1x** | 2.2x | 1.9x | 1.9x |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | **3.1x** | 2.3x | 2.3x | 1.6x | 1.7x |
| Output reuse: trace | 8 × 3 × 3, float64 | 3.0x | 2.6x | **3.1x** | 2.7x | 2.9x |
| Output reuse: absolute | 128 × 256, float64, column-major input and output | **3.1x** | 1.8x | 1.4x | 1.5x | 0.5x |
| Output reuse: bitwise or | 128 × 256, int64, column-major input and output | **3.1x** | 1.8x | 1.4x | 2.3x | 0.6x |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 1.5x | 1.5x | **3.0x** | 2.2x | 1.9x |
| integer divmod | 1,024 elements, int64 | 0.9x | 2.1x | 2.0x | 2.6x | **3.0x** |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 2.3x | **3.0x** | 2.2x | 1.9x | 2.2x |
| prod | 1,024 elements | 2.2x | 2.9x | **3.0x** | 1.5x | 1.9x |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | **3.0x** | 2.3x | 2.3x | 1.6x | 1.8x |
| where | 1,024 elements | 1.6x | 0.6x | 2.2x | **3.0x** | 1.4x |
| Output reuse: invert | 4 × 512 × 8, reversed bool input and stepped output | 2.1x | **3.0x** | 2.8x | 2.2x | 1.0x |

