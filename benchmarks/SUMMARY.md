# Summary of all benchmarks

Every call of the full benchmark, timed on five systems. A number such as 3.1x means nvarray takes
3.1 times as long. A call that looked slow was timed again three times, in turn with the other version.

## Against NumPy

| System | Compared | nvarray faster | Over 1.2x slower | Over 1.2x, up to 200 numbers | Over 2x | Over 3x | Median |
|:---|---:|---:|---:|---:|---:|---:|:---|
| Bill | 5,042 | 4,815 | 77 | 3 | 1 | 0 | 3.00x faster |
| George2 | 5,042 | 4,788 | 74 | 3 | 0 | 0 | 2.81x faster |
| theburrow | 5,042 | 4,801 | 49 | 1 | 6 | 0 | 2.90x faster |
| Fred, Windows | 5,042 | 4,776 | 101 | 1 | 16 | 0 | 2.72x faster |
| Fred, WSL | 5,042 | 4,821 | 60 | 1 | 5 | 0 | 2.67x faster |

### Over 3x slower than NumPy

None.

## Against v0.9.6

| System | Compared | nvarray faster | Over 1.2x slower | Over 1.2x, up to 200 numbers | Over 2x | Over 3x | Median |
|:---|---:|---:|---:|---:|---:|---:|:---|
| Bill | 4,981 | 3,435 | 860 | 319 | 212 | 99 | 1.50x faster |
| George2 | 5,037 | 3,569 | 798 | 341 | 177 | 65 | 1.52x faster |
| theburrow | 5,004 | 3,576 | 771 | 229 | 195 | 67 | 1.36x faster |
| Fred, Windows | 4,941 | 3,344 | 902 | 315 | 259 | 90 | 1.45x faster |
| Fred, WSL | 5,024 | 3,615 | 673 | 246 | 149 | 60 | 1.57x faster |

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
| linspace: subnormal scalar endpoints | 512 samples | **35.1x** | **35.4x** | 1.8x | 1.9x | 1.5x |
| unique | 1,024 elements | **17.5x** | **22.0x** | **13.3x** | **24.9x** | **17.1x** |
| interp | 1,024 elements | **8.4x** | **7.4x** | **18.7x** | **10.4x** | **8.0x** |
| Output reuse: sin | 4 × 512 × 8, stepped int64 input and float64 output | **5.1x** | **8.0x** | **9.6x** | **13.5x** | **16.0x** |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | **12.1x** | 1.0x | 1.0x | 1.9x | 1.8x |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | **11.4x** | 1.0x | 1.0x | 1.9x | 1.9x |
| squared length | 16,384 values, stepped bool | **8.5x** | **9.5x** | **10.9x** | **8.1x** | 2.7x |
| arccos | 1,024 elements | **10.2x** | 1.0x | 1.0x | 1.0x | 1.0x |
| stack: rank 1, bool, contiguous, axis=1 | 4,097 elements | 1.1x | 1.1x | **9.6x** | 0.9x | 1.2x |
| stack: rank 1, bool, column, axis=1 | 4,097 elements | 1.1x | 1.1x | **9.5x** | 0.9x | 1.2x |
| tan | 1,024 elements | **9.4x** | 1.0x | 1.0x | 1.2x | 1.1x |
| 2D log10 finite-domain | 48 × 64, float64, reversed | **5.2x** | **8.7x** | **5.0x** | 1.8x | 2.4x |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | **8.4x** | 1.0x | 1.0x | 1.6x | 2.1x |
| 2D sinh finite-domain | 48 × 64, float64, reversed | **8.1x** | 1.0x | 1.0x | 1.6x | 1.9x |
| 2D logical or with broadcast output | 512 × 3, float64/float64, contiguous | **8.0x** | **3.9x** | **3.4x** | **5.3x** | **4.5x** |
| 2D log2 finite-domain | 48 × 64, float64, reversed | **7.9x** | **7.1x** | **5.1x** | 1.3x | 1.5x |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | **7.9x** | 1.0x | 1.0x | 1.0x | 1.0x |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | **7.6x** | 1.0x | 1.0x | 1.3x | 1.0x |
| 2D arccos finite-domain | 48 × 64, float64, reversed | **7.6x** | 1.0x | 1.0x | 1.0x | 1.0x |
| unique: return counts | 512 elements | **6.9x** | **7.1x** | **3.5x** | **7.4x** | **5.8x** |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | **7.4x** | 1.0x | 1.0x | 1.4x | 1.0x |
| Strided predicates: isfinite | 256 × 128, float64, fully reversed | 0.9x | 1.0x | **3.0x** | **7.1x** | **3.5x** |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | **7.1x** | **3.5x** | **3.4x** | **6.6x** | **3.8x** |
| Strided predicates: isinf | 256 × 128, float64, fully reversed | 2.3x | 0.7x | 2.1x | **7.1x** | **4.1x** |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | **7.0x** | 1.0x | 1.0x | 1.4x | 1.0x |
| 2D log finite-domain | 48 × 64, float64, reversed | **5.0x** | **6.9x** | **5.0x** | 1.3x | 1.4x |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 2.8x | 2.2x | 2.4x | **6.9x** | 2.4x |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | **6.8x** | **4.1x** | **3.8x** | **6.1x** | **4.2x** |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | **6.6x** | **4.2x** | **3.8x** | **6.0x** | **4.1x** |
| 2D log1p finite-domain | 48 × 64, float64, reversed | **6.4x** | 1.0x | 1.0x | 1.6x | 2.7x |
| sin | 1,024 elements | **6.4x** | 1.0x | 1.0x | 1.0x | 1.0x |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 0.8x | 1.0x | **6.4x** | 2.4x | 1.8x |
| cos | 1,024 elements | **6.3x** | 1.0x | 1.0x | 1.0x | 1.0x |
| Output reuse: ptp | 512 × 3, float64 | 1.8x | 0.8x | **3.3x** | **6.3x** | 1.9x |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | **6.2x** | 1.0x | 1.0x | 1.6x | 2.7x |
| Strided predicates: isneginf | 256 × 128, float64, fully reversed | 1.2x | 0.6x | 1.3x | **6.1x** | 2.5x |
| linalg.norm | 24 × 18, float64, ord='nuc' | **5.3x** | **5.8x** | **5.9x** | **5.6x** | **6.1x** |
| Strided predicates: signbit | 256 × 128, float64, fully reversed | 1.3x | 0.9x | 1.5x | **6.0x** | **4.3x** |
| Output reuse: hypot | 512 × 3, float64 | **5.9x** | **4.0x** | **3.7x** | **4.7x** | 1.0x |
| Arguments: ptp keepdims | 512 × 3, float64 | 1.6x | 0.7x | 3.0x | **5.9x** | 1.7x |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 1.7x | 1.3x | 1.3x | **5.8x** | 1.4x |
| vector norm: ord=-1, axis=0 | 8 elements | **5.0x** | **5.8x** | **4.3x** | **4.8x** | **3.5x** |
| 2D arctan finite-domain | 48 × 64, float64, reversed | **5.8x** | 1.0x | 1.0x | 1.3x | 1.0x |
| Strided predicates: isnan | 256 × 128, float64, fully reversed | 1.2x | 1.5x | 1.5x | **5.7x** | **3.6x** |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2.8x | 2.7x | **5.5x** | **3.5x** | **4.3x** |
| 2D tan finite-domain | 48 × 64, float64, contiguous | **5.5x** | 1.0x | 1.0x | 1.1x | 1.1x |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | **5.4x** | 0.9x | 1.0x | 1.9x | 2.2x |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | **5.4x** | 1.0x | 1.0x | 1.1x | 1.5x |
| 2D exp finite-domain | 48 × 64, float64, contiguous | **5.4x** | 0.9x | **4.5x** | 0.9x | 1.0x |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | **5.4x** | 1.0x | 1.0x | 1.3x | 1.0x |
| 2D log finite-domain | 48 × 64, float64, contiguous | **5.3x** | 0.9x | 1.0x | 1.3x | 1.0x |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | **5.2x** | 1.0x | 1.0x | 1.0x | 1.5x |
| Output reuse: any | 512 × 3, float64 | **5.1x** | 2.4x | 2.7x | 2.9x | **3.1x** |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | **4.1x** | **5.1x** | 2.9x | **3.3x** | **3.3x** |
| searchsorted | 1,024 elements | **3.9x** | 1.7x | 2.4x | **5.1x** | 1.8x |
| Arguments: diff boundaries | 8 × 3, float64 | **5.1x** | **3.9x** | **4.7x** | **4.5x** | **4.6x** |
| 2D exp finite-domain | 48 × 64, float64, reversed | **5.0x** | 0.9x | **4.7x** | 0.9x | 1.0x |
| sort | 64 × 64, bool, strided axis 0 | **3.3x** | 2.3x | **3.5x** | **5.0x** | **4.1x** |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 3.0x | **5.0x** | **3.6x** | **4.3x** | **3.8x** |
| Order queries: searchsorted | 4,096 int64 values, 32 × 32 queries, strided | **3.1x** | **3.7x** | **4.9x** | **4.4x** | 2.5x |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | **3.9x** | **4.9x** | 2.6x | **3.1x** | 2.8x |
| hypot | 1,024 elements | **4.9x** | 2.1x | 2.6x | **3.5x** | 1.6x |
| Arguments: allclose equal nan | 512 × 3, float64 | 1.0x | 1.4x | **4.8x** | 0.6x | 1.9x |
| Typed indices: take | 1,024 indices, int64 matrix, reversed 3D int64 indices | 2.7x | 2.1x | **3.8x** | **4.8x** | **3.8x** |
| bincount | 1,024 elements | **4.0x** | **4.2x** | 2.0x | **4.4x** | **4.8x** |
| argsort | 1,024 elements, non-monotonic, repeated | **3.8x** | **3.2x** | **3.2x** | **4.7x** | **3.3x** |
| Output reuse: take | 512 × 3, float64 | **3.2x** | **4.7x** | **3.4x** | **4.1x** | **4.1x** |
| 2D tan finite-domain | 48 × 64, float64, reversed | **4.6x** | 1.0x | 1.0x | 1.1x | 1.1x |
| sort | 1,024 elements, non-monotonic, repeated | **4.6x** | **3.2x** | **4.2x** | 2.5x | **3.3x** |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 2.2x | 2.3x | **4.5x** | 2.8x | **3.5x** |
| Strided predicates: isposinf | 256 × 128, float64, fully reversed | 1.2x | 0.6x | 1.3x | **4.5x** | 2.4x |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | **4.4x** | **4.4x** | 2.7x | 2.4x | 0.8x |
| 2D cos finite-domain | 48 × 64, float64, contiguous | **4.4x** | 1.0x | 1.0x | 1.0x | 1.0x |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | **4.4x** | **4.4x** | 2.5x | 2.4x | 0.7x |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | **4.4x** | **3.8x** | 2.8x | **3.2x** | **3.2x** |
| integer power | 1,024 elements, int64 | 2.1x | **3.9x** | 1.9x | **4.4x** | **4.2x** |
| Column-major output: less equal | 128 × 256, float64, transposed | 1.1x | 0.9x | 1.4x | **4.4x** | 1.5x |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 2.1x | 2.5x | **4.2x** | **4.4x** | **3.0x** |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 2.6x | 2.3x | **3.8x** | **4.4x** | 2.9x |
| integer pow | 1,024 elements, int64 | 2.1x | **3.9x** | 2.0x | **4.4x** | **4.2x** |
| Column-major output: greater equal | 99 × 331, float64, transposed | 1.1x | 0.9x | 1.4x | **4.3x** | 1.5x |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 2.5x | 2.3x | **3.8x** | **4.3x** | 2.9x |
| Output reuse: less equal | 128 × 256, float64, column-major input and output | 1.1x | 0.9x | 1.4x | **4.3x** | 1.4x |
| 2D sin finite-domain | 48 × 64, float64, reversed | **4.3x** | 1.0x | 1.0x |  |  |
| unique: axis=0, return index | 512 × 2 | 1.0x | 0.9x | **4.3x** | 2.2x | 2.5x |
| 2D cos finite-domain | 48 × 64, float64, reversed | **4.3x** | 0.9x | 1.0x | 1.0x | 1.0x |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | **4.3x** | **3.7x** | 2.7x | **3.1x** | **3.1x** |
| Column-major output: equal | 99 × 331, float64, transposed | 1.1x | 0.9x | 1.4x | **4.3x** | 1.5x |
| Output reuse: less equal | 99 × 331, float64, column-major input and output | 1.1x | 0.9x | 1.4x | **4.2x** | 1.4x |
| Strided predicates: signbit | 128 × 256, float64, transposed, column-major output | 0.8x | 1.1x | 1.5x | **4.2x** | 2.3x |
| Output reuse: less | 128 × 256, float64, column-major input and output | 1.1x | 0.9x | 1.4x | **4.2x** | 1.4x |
| Output reuse: greater equal | 128 × 256, float64, column-major input and output | 1.2x | 0.9x | 1.4x | **4.2x** | 1.3x |
| Output reuse: greater equal | 99 × 331, float64, column-major input and output | 1.1x | 0.9x | 1.4x | **4.2x** | 1.4x |
| unique with inverse indices | 512 elements, float64, contiguous | **4.2x** | **3.9x** | 2.9x | **4.1x** | 2.5x |
| Output reuse: less | 99 × 331, float64, column-major input and output | 1.1x | 0.9x | 1.4x | **4.2x** | 1.4x |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | **3.5x** | **3.2x** | 2.3x | 2.9x | **4.2x** |
| Output reuse: greater | 128 × 256, float64, column-major input and output | 1.2x | 0.9x | 1.4x | **4.1x** | 1.4x |
| 2D sin finite-domain | 48 × 64, float64, contiguous | **4.1x** | 1.0x | 1.0x | 1.0x | 1.0x |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 2.5x | **4.1x** | 2.9x | **3.5x** | **3.4x** |
| Column-major output: not equal | 128 × 256, float64, transposed | 1.1x | 0.9x | 1.4x | **4.1x** | 1.5x |
| unique with inverse indices | 512 elements, float64, reversed | **4.0x** | **3.6x** | 2.8x | **4.1x** | 2.5x |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | **3.6x** | **3.2x** | 2.3x | 2.9x | **4.1x** |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | **3.3x** | **4.1x** | **3.4x** | **3.6x** | **3.7x** |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 2.1x | 2.0x | **4.1x** | **3.8x** | 2.7x |
| inner | 4,096 values per vector, 8 × 8 Boolean inner products | **3.6x** | **4.1x** | **3.2x** | **3.3x** | **3.3x** |
| Output reuse: ptp | 8 × 3, float64 | **3.4x** | 2.9x | **3.3x** | **4.1x** | 2.9x |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 2.3x | 2.3x | 2.5x | **4.0x** | 2.6x |
| Output reuse: sqrt | 4 × 512 × 8, stepped int64 input and float64 output | **4.0x** | 1.4x | 2.8x | 2.2x | 2.4x |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3.0x | **3.3x** | **4.0x** | **3.9x** | **4.0x** |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2.8x | **3.3x** | **4.0x** | **3.9x** | **4.0x** |
| determinant | 32 × 32 | 2.6x | 2.7x | **3.1x** | 2.6x | **4.0x** |
| linalg.det | 32 × 32 | 2.6x | 2.7x | **3.1x** | 2.6x | **4.0x** |
| integer operator.power | 1,024 elements, int64 | 2.1x | **3.3x** | 1.9x | **4.0x** | **3.8x** |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | **3.2x** | **3.2x** | **3.3x** | **3.6x** | **4.0x** |
| ravel multi index | 3 elements | **3.7x** | **3.6x** | **3.9x** | **3.5x** | **3.5x** |
| Slice assignment | 4 × 4 × 8, int64 to float64, reversed middle axis | **3.6x** | **3.9x** | **3.2x** | 2.1x | **3.1x** |
| Column-major output: not equal | 99 × 331, float64, transposed | 1.2x | 0.9x | 1.4x | **3.9x** | 1.5x |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 2.5x | 2.2x | **3.6x** | **3.9x** | 2.6x |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 2.5x | 2.2x | **3.7x** | **3.9x** | 2.7x |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | **3.2x** | **3.2x** | **3.3x** | **3.5x** | **3.9x** |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 2.4x | 2.1x | **3.9x** | 2.0x | 2.1x |
| Arguments: add casting unsafe | 8 × 3, float64 | **3.9x** | **3.5x** | 2.8x | **3.1x** | **3.5x** |
| Arguments: isclose equal nan | 512 × 3, float64 | 1.0x | 1.4x | **3.8x** | 0.6x | 2.1x |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | **3.8x** | 2.1x | 2.2x | 1.6x | 1.7x |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | **3.8x** | 1.0x | 2.3x | 1.5x | 1.1x |
| Column-major output: less | 99 × 331, float64, transposed | 1.1x | 0.9x | 1.4x | **3.8x** | 1.4x |
| take | 1,024 elements | **3.8x** | **3.6x** | 3.0x | **3.5x** | 1.8x |
| dot | 64 values per vector, stepped bool vectors, no shared true value | 2.0x | 2.9x | **3.7x** | 2.0x | 1.7x |
| unique: axis=0, return counts | 512 × 2 | 1.0x | 0.9x | **3.7x** | 2.3x | 2.3x |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | **3.7x** | 2.1x | 2.2x | 1.6x | 1.8x |
| vector norm: ord=3, axis=0 | 8 elements | **3.3x** | **3.7x** | 2.9x | **3.0x** | 2.6x |
| vector norm: ord=-2, axis=0 | 8 elements | **3.4x** | **3.7x** | 2.8x | **3.2x** | 2.6x |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2.5x | 2.1x | **3.6x** | 2.9x | **3.2x** |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | **3.6x** | 2.2x | 2.9x | 2.4x | 1.4x |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | **3.6x** | 2.2x | 2.8x | 2.2x | 1.2x |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 1.0x | 1.0x | **3.6x** | 2.1x | 2.3x |
| Arguments: divmod partial out | 512 × 3, float64 | 1.4x | 2.4x | **3.5x** | **3.6x** | **3.5x** |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 1.8x | 1.6x | **3.5x** | 1.6x | 1.7x |
| argsort | 64 × 64, bool, strided axis 0 | 1.5x | 1.7x | **3.5x** | **3.2x** | **3.5x** |
| ravel multi index | 1,024 elements | 2.8x | **3.5x** | 2.4x | 2.6x | 2.9x |
| Output reuse: all | 512 × 3, float64 | 2.6x | 2.6x | 2.0x | **3.2x** | **3.5x** |
| isclose | 128 × 128, strided int64, broadcast column | 3.0x | 1.1x | **3.5x** | 1.6x | 1.9x |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | **3.5x** | 2.2x | 3.0x | 2.2x | 1.3x |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | **3.5x** | 2.2x | 2.9x | 2.2x | 1.2x |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 2.0x | **3.3x** | **3.3x** | 3.0x | **3.4x** |
| Arguments: sort descending | 512 × 3, float64 | **3.4x** | **3.1x** | 2.2x | 2.8x | 2.7x |
| integer mod | 1,024 elements, int64 | 0.4x | 2.7x | 2.2x | 2.8x | **3.4x** |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 2.5x | **3.4x** | 2.8x | **3.2x** | **3.3x** |
| integer remainder | 1,024 elements, int64 | 0.4x | 2.7x | 2.2x | 2.8x | **3.4x** |
| Arguments: add casting unsafe | 512 × 3, float64 | 1.6x | **3.4x** | 1.7x | 2.0x | 1.4x |
| argsort | 16 × 64, finite float64, strided axis 0 | 2.8x | **3.4x** | 2.0x | 1.8x | 1.9x |
| Column-major output: equal | 128 × 256, float64, transposed | 1.1x | 0.9x | 1.4x | **3.3x** | 1.4x |
| Output reuse: trace | 8 × 3 × 3, float64 | **3.3x** | 3.0x | **3.2x** | **3.1x** | **3.1x** |
| integer operator.remainder | 1,024 elements, int64 | 0.4x | 2.8x | 2.2x | 2.9x | **3.3x** |
| operator.floordiv | 1,024 elements | 0.7x | 2.8x | 1.8x | 2.8x | **3.3x** |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 2.0x | **3.3x** | **3.2x** | 3.0x | **3.2x** |
| 2D repeat, axis 1 | 64 × 48, reversed bool, variable counts | 2.2x | 1.6x | 1.7x | **3.3x** | 0.9x |
| Output reuse: not equal | 99 × 331, float64, column-major input and output | 1.1x | 0.9x | 1.4x | **3.3x** | 1.4x |
| Output reuse: fmin | 512 × 3, float64 | **3.3x** | 1.4x | 1.2x | 1.3x | 1.1x |
| Arguments: unique equal nan | 512 elements | **3.0x** | 2.3x | 2.1x | **3.3x** | 2.2x |
| Arguments: take clip | 512 × 3, float64 | 2.3x | **3.3x** | 2.1x | 3.0x | 2.0x |
| Arguments: index memoryview | 8 × 3, float64 | **3.3x** | **3.3x** | 2.8x | 2.9x | **3.1x** |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | **3.3x** | 1.2x | 2.1x | 1.5x | 1.7x |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | **3.3x** | 1.2x | 2.1x | 1.5x | 1.7x |
| integer floor divide | 1,024 elements, int64 | 0.7x | 2.7x | 1.8x | 2.9x | **3.3x** |
| argsort | 16 × 64, int64, 13 distinct keys, strided axis 0 | 2.5x | **3.1x** | 2.2x | **3.3x** | 2.1x |
| Arguments: take wrap | 512 × 3, float64 | 2.2x | **3.3x** | 2.2x | 3.0x | 2.3x |
| Column-major output: greater equal | 128 × 256, float64, transposed | 1.1x | 0.9x | 1.4x | **3.3x** | 1.4x |
| Arguments: argsort descending | 512 × 3, float64 | **3.1x** | **3.3x** | 2.0x | 2.5x | 2.7x |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | **3.2x** | 1.2x | 2.2x | 1.5x | 1.0x |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | **3.2x** | 2.7x | 2.0x | 2.6x | 1.8x |
| stack: rank 1, bool, contiguous, axis=1 | 576 elements | 1.2x | 1.2x | **3.2x** | 1.0x | 1.2x |
| stack: rank 1, bool, column, axis=1 | 576 elements | 1.2x | 1.2x | **3.2x** | 1.0x | 1.3x |
| Broadcast assignment | 4 × 128 × 32 × 2, stepped float64 | 2.7x | **3.1x** | 1.1x | 2.2x | 1.9x |
| Output reuse: invert | 4 × 512 × 8, reversed bool input and stepped output | 2.1x | **3.1x** | 2.7x | 2.2x | 1.0x |
| sort | 16 × 64, finite float64, strided axis 0 | **3.1x** | **3.1x** | 2.0x | 1.7x | 1.9x |
| Row scatter | 64 × 48 × 8, int64 to float64, reversed row indices | **3.1x** | 1.3x | 1.7x | 1.3x | 1.0x |
| Order queries: searchsorted | 4,096 float64 values, 32 × 32 queries, strided | 2.2x | 2.6x | **3.1x** | 2.6x | 2.0x |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | **3.1x** | 1.4x | 2.1x | 1.5x | 1.1x |
| Strided predicates: isinf | 128 × 256, float64, transposed, column-major output | 0.8x | 0.7x | 1.6x | **3.1x** | 1.8x |
| where | 1,024 elements | 1.6x | 0.9x | 2.2x | **3.0x** | 1.3x |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | **3.0x** | 2.6x | 1.7x | 2.5x | 2.0x |
| unravel index | 1,024 elements | **3.0x** | 2.4x | 1.6x | 1.9x | 1.6x |
| Truth queries: any | 8 × 32 × 32, float64, stepped last axis, all zeros | 2.0x | **3.0x** | 2.2x | 1.5x | 0.4x |
| 2D repeat, axis 1 | 8 × 12, reversed bool, variable counts | 2.5x | 2.2x | 2.5x | **3.0x** | 2.0x |

