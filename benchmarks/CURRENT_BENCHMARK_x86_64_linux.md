# nvarray full benchmark (x86_64, linux)

**2026-12-16 11:26 MST** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1992/1997**
Median nvarray vs NumPy: **3.31× faster** · Average nvarray vs NumPy: **5.29× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| asarray **NumPy wins** | 3 elements | 82.6 | 86.2 | 1.04× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 83.0 | 86.6 | 1.04× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 83.3 | 86.4 | 1.04× slower |
| asarray **NumPy wins** | 1,024 elements | 83.0 | 85.6 | 1.03× slower |
| Arguments: bincount weights **NumPy wins** | 512 elements | 1,011.4 | 1,042.7 | 1.03× slower |
| Output reuse: power | 512 × 3, float64 | 25,051.5 | 24,787.6 | 1.01× faster |
| divmod | 1,024 elements | 10,258.4 | 10,081.5 | 1.02× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 63,873.1 | 61,165.4 | 1.04× faster |
| Array protocol: len | 3 int64 elements | 49.1 | 46.9 | 1.05× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 22,628.0 | 21,522.2 | 1.05× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 2,703.5 | 2,504.1 | 1.08× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 70,983.4 | 65,330.1 | 1.09× faster |
| Array protocol: len | 1,024 int64 elements | 51.4 | 47.1 | 1.09× faster |
| Array method: tolist | 1,024 elements | 13,882.6 | 12,651.9 | 1.10× faster |
| Array method: tobytes | 1,024 elements | 216.9 | 196.4 | 1.10× faster |
| Arguments: asarray copy | 512 × 3, float64 | 137.7 | 124.4 | 1.11× faster |
| Arguments: asarray copy | 8 × 3, float64 | 137.8 | 123.3 | 1.12× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 143.0 | 126.7 | 1.13× faster |
| Array method: tolist | 3 elements | 126.6 | 112.1 | 1.13× faster |
| Arguments: array copy | 8 × 3, float64 | 139.7 | 123.0 | 1.14× faster |
| Arguments: array copy | 512 × 3, float64 | 140.8 | 123.7 | 1.14× faster |
| Array protocol: reversed | 3 int64 elements | 285.3 | 249.3 | 1.14× faster |
| Array method: transpose | 1,024 elements | 235.1 | 203.8 | 1.15× faster |
| Array method: reshape | 1,024 elements | 206.9 | 177.7 | 1.16× faster |
| Array method: transpose | 3 elements | 236.5 | 202.8 | 1.17× faster |
| Array method: tolist.rows | 3 × 3 float64 | 179.2 | 149.7 | 1.20× faster |
| Array method: tobytes | 3 elements | 107.0 | 87.9 | 1.22× faster |
| Output reuse: sqrt | 512 × 3, float64 | 1,581.9 | 1,280.4 | 1.24× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 3,106.4 | 2,499.5 | 1.24× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 65,062.6 | 51,645.0 | 1.26× faster |
| square | 3 elements | 374.9 | 293.0 | 1.28× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 58,527.9 | 45,306.1 | 1.29× faster |
| where | 1,024 elements | 1,696.9 | 1,307.5 | 1.30× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 12,595.1 | 9,605.5 | 1.31× faster |
| Array method: reshape | 3 elements | 206.9 | 156.6 | 1.32× faster |
| vector norm: ord=3, axis=0 | 512 elements | 12,555.1 | 9,481.3 | 1.32× faster |
| sqrt | 1,024 elements | 1,158.8 | 864.9 | 1.34× faster |
| Output reuse: floor | 512 × 3, float64 | 776.1 | 577.1 | 1.34× faster |
| Arguments: astype copy | 8 × 3, float64 | 157.2 | 116.5 | 1.35× faster |
| isfinite | 1,024 elements | 600.4 | 444.2 | 1.35× faster |
| Output reuse: square | 8 × 3, float64 | 392.2 | 289.8 | 1.35× faster |
| Output reuse: ceil | 512 × 3, float64 | 770.8 | 567.7 | 1.36× faster |
| Output reuse: trunc | 8 × 3, float64 | 393.8 | 289.1 | 1.36× faster |
| Output reuse: divide | 512 × 3, float64 | 1,436.8 | 1,050.6 | 1.37× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,635.0 | 1,195.0 | 1.37× faster |
| Array method: ravel | 3 elements | 138.7 | 98.5 | 1.41× faster |
| ceil | 1,024 elements | 608.3 | 431.4 | 1.41× faster |
| Array method: ravel | 1,024 elements | 138.9 | 98.3 | 1.41× faster |
| Output reuse: negative | 512 × 3, float64 | 749.3 | 529.1 | 1.42× faster |
| floor | 1,024 elements | 610.2 | 426.9 | 1.43× faster |
| Output reuse: sinh | 8 × 3, float64 | 712.4 | 498.0 | 1.43× faster |
| iterable | 1,024 elements | 125.7 | 86.4 | 1.45× faster |
| float64 | scalar 1,024 | 132.0 | 90.7 | 1.46× faster |
| float64 | scalar 3 | 132.3 | 90.9 | 1.46× faster |
| Output reuse: divmod | 8 × 3, float64 | 1,361.1 | 934.8 | 1.46× faster |
| Output reuse: floor divide | 8 × 3, float64 | 805.8 | 552.0 | 1.46× faster |
| Output reuse: cos | 8 × 3, float64 | 532.1 | 364.2 | 1.46× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,294.5 | 883.0 | 1.47× faster |
| Arguments: astype copy | 512 × 3, float64 | 175.0 | 119.1 | 1.47× faster |
| iterable | 3 elements | 126.6 | 85.7 | 1.48× faster |
| Output reuse: power | 8 × 3, float64 | 1,026.4 | 689.3 | 1.49× faster |
| sqrt out | 512 elements | 785.7 | 525.6 | 1.49× faster |
| Output reuse: arccos | 8 × 3, float64 | 555.8 | 367.0 | 1.51× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,454.0 | 956.5 | 1.52× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 1,237.6 | 813.6 | 1.52× faster |
| Output reuse: isinf | 512 × 3, float64 | 666.7 | 438.1 | 1.52× faster |
| Output reuse: tan | 8 × 3, float64 | 552.8 | 361.9 | 1.53× faster |
| divide | 1,024 elements | 960.0 | 625.0 | 1.54× faster |
| true divide | 1,024 elements | 961.1 | 621.1 | 1.55× faster |
| integer true divide | 1,024 elements, int64 | 2,414.6 | 1,559.8 | 1.55× faster |
| integer divide | 1,024 elements, int64 | 2,424.2 | 1,559.7 | 1.55× faster |
| normalize | 1,024 elements | 2,673.5 | 1,719.6 | 1.55× faster |
| Output reuse: sin | 8 × 3, float64 | 550.7 | 354.2 | 1.55× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 841.6 | 540.4 | 1.56× faster |
| Array protocol: unpickle | 1,024 int64 elements | 3,195.1 | 2,049.1 | 1.56× faster |
| integer subtract | 1,024 elements, int64 | 667.0 | 426.7 | 1.56× faster |
| Output reuse: remainder | 8 × 3, float64 | 786.1 | 499.4 | 1.57× faster |
| zeros | 3 elements | 171.5 | 108.6 | 1.58× faster |
| Arguments: empty like shape | 8 × 3, float64 | 391.5 | 247.7 | 1.58× faster |
| indices | 32 × 32 | 3,212.4 | 2,025.0 | 1.59× faster |
| Output reuse: isfinite | 512 × 3, float64 | 693.1 | 436.2 | 1.59× faster |
| Output reuse: add | 512 × 3, float64 | 920.7 | 578.9 | 1.59× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 1,827.0 | 1,145.5 | 1.59× faster |
| integer negative | 1,024 elements, int64 | 550.2 | 344.6 | 1.60× faster |
| Array method: astype | 1,024 elements | 766.0 | 478.0 | 1.60× faster |
| integer operator.subtract | 1,024 elements, int64 | 712.8 | 443.4 | 1.61× faster |
| integer operator.true divide | 1,024 elements, int64 | 2,481.8 | 1,536.8 | 1.61× faster |
| equal | 1,024 elements | 557.7 | 345.2 | 1.62× faster |
| nvarray | 3 elements | 169.6 | 104.6 | 1.62× faster |
| Arguments: astype dtype | 512 × 3, float64 | 1,059.5 | 650.7 | 1.63× faster |
| Output reuse: log | 8 × 3, float64 | 511.0 | 313.4 | 1.63× faster |
| empty | 3 elements | 169.2 | 103.4 | 1.64× faster |
| Output reuse: multiply | 512 × 3, float64 | 927.1 | 564.9 | 1.64× faster |
| Output reuse: clip | 512 × 3, float64 | 2,415.2 | 1,464.1 | 1.65× faster |
| Output reuse: abs | 512 × 3, float64 | 774.1 | 469.0 | 1.65× faster |
| log | 1,024 elements | 6,051.2 | 3,663.1 | 1.65× faster |
| trunc | 1,024 elements | 643.0 | 388.0 | 1.66× faster |
| less equal | 1,024 elements | 572.6 | 345.3 | 1.66× faster |
| Arguments: take clip | 512 × 3, float64 | 2,425.7 | 1,462.2 | 1.66× faster |
| add | 3 elements | 378.6 | 227.9 | 1.66× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 2,306.0 | 1,386.5 | 1.66× faster |
| Output reuse: log | 512 × 3, float64 | 8,843.0 | 5,314.3 | 1.66× faster |
| Arguments: stack dtype | 512 × 3, float64 | 3,754.3 | 2,242.3 | 1.67× faster |
| Array protocol: unpickle | 3 int64 elements | 2,715.6 | 1,617.6 | 1.68× faster |
| integer add | 1,024 elements, int64 | 671.2 | 399.4 | 1.68× faster |
| ndim | 1,024 elements | 179.7 | 106.8 | 1.68× faster |
| not equal | 1,024 elements | 535.0 | 317.4 | 1.69× faster |
| Arguments: round decimals | 8 × 3, float64 | 2,129.0 | 1,257.3 | 1.69× faster |
| size | 1,024 elements | 217.2 | 128.2 | 1.69× faster |
| size | 3 elements | 217.9 | 128.6 | 1.69× faster |
| zeros | 1,024 elements | 316.5 | 186.1 | 1.70× faster |
| in-place floor divide | 1,024 elements | 2,016.5 | 1,184.5 | 1.70× faster |
| Output reuse: exp | 8 × 3, float64 | 509.7 | 299.1 | 1.70× faster |
| fabs | 3 elements | 359.9 | 210.9 | 1.71× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 17,181.0 | 10,057.0 | 1.71× faster |
| random.rand | 1,024 elements | 6,224.7 | 3,633.4 | 1.71× faster |
| empty like | 3 elements | 279.4 | 162.7 | 1.72× faster |
| subtract | 1,024 elements | 813.4 | 473.1 | 1.72× faster |
| Output reuse: subtract | 512 × 3, float64 | 969.2 | 561.2 | 1.73× faster |
| exp | 1,024 elements | 6,030.7 | 3,491.6 | 1.73× faster |
| Output reuse: exp | 512 × 3, float64 | 8,661.4 | 5,001.4 | 1.73× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 925.5 | 533.5 | 1.73× faster |
| Array method: min | 1,024 elements | 718.6 | 414.0 | 1.74× faster |
| empty | 1,024 elements | 214.3 | 122.8 | 1.75× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 897.5 | 512.5 | 1.75× faster |
| Output reuse: trunc | 512 × 3, float64 | 805.1 | 459.3 | 1.75× faster |
| ndim | 3 elements | 188.5 | 107.5 | 1.75× faster |
| greater equal | 1,024 elements | 569.0 | 323.5 | 1.76× faster |
| nvarray | 1,024 elements | 293.1 | 166.5 | 1.76× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 16,950.5 | 9,595.0 | 1.77× faster |
| Output reuse: greater equal | 512 × 3, float64 | 808.3 | 456.9 | 1.77× faster |
| Output reuse: signbit | 512 × 3, float64 | 602.6 | 340.5 | 1.77× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 887.5 | 501.0 | 1.77× faster |
| concatenate | 1,024 elements | 1,000.1 | 564.1 | 1.77× faster |
| Arguments: empty like shape | 512 × 3, float64 | 441.5 | 248.4 | 1.78× faster |
| multiply | 3 elements | 378.0 | 212.6 | 1.78× faster |
| Output reuse: right shift | 512 × 3, int64 | 1,240.4 | 692.9 | 1.79× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,676.0 | 935.5 | 1.79× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,403.0 | 1,899.0 | 1.79× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 1,388.5 | 772.4 | 1.80× faster |
| Array method: max | 1,024 elements | 714.8 | 396.7 | 1.80× faster |
| Arguments: tobytes order | 512 × 3, float64 | 901.6 | 499.4 | 1.81× faster |
| fromiter | 3 elements | 530.3 | 293.5 | 1.81× faster |
| frombuffer.writable | 3 elements | 234.4 | 129.4 | 1.81× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,166.0 | 643.5 | 1.81× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 385.5 | 212.6 | 1.81× faster |
| isinf | 1,024 elements | 596.6 | 328.3 | 1.82× faster |
| arcsinh | 3 elements | 403.5 | 222.0 | 1.82× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 2,258.2 | 1,242.4 | 1.82× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 1,687.5 | 927.5 | 1.82× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 1,704.5 | 936.0 | 1.82× faster |
| greater | 1,024 elements | 578.1 | 317.4 | 1.82× faster |
| frombuffer.writable | 1,024 elements | 234.2 | 128.5 | 1.82× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,522.5 | 832.0 | 1.83× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,538.5 | 839.5 | 1.83× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,728.0 | 941.5 | 1.84× faster |
| sinh | 3 elements | 395.9 | 215.6 | 1.84× faster |
| integer operator.add | 1,024 elements, int64 | 715.8 | 389.1 | 1.84× faster |
| less | 1,024 elements | 585.9 | 318.3 | 1.84× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,476.0 | 801.5 | 1.84× faster |
| subtract | 3 elements | 377.7 | 204.9 | 1.84× faster |
| integer operator.negative | 1,024 elements, int64 | 593.8 | 320.9 | 1.85× faster |
| array | 3 elements | 346.4 | 186.8 | 1.85× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,299.0 | 700.5 | 1.85× faster |
| Array protocol: pickle | 1,024 int64 elements | 4,519.6 | 2,428.4 | 1.86× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,850.5 | 2,600.0 | 1.87× faster |
| Array method: copy | 3 elements | 241.9 | 129.6 | 1.87× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,471.5 | 788.0 | 1.87× faster |
| Arguments: fromiter count | 8 Python integers | 684.5 | 366.1 | 1.87× faster |
| Output reuse: log2 | 8 × 3, float64 | 541.6 | 289.5 | 1.87× faster |
| Output reuse: arctan | 8 × 3, float64 | 520.0 | 277.9 | 1.87× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 5,019.0 | 2,678.5 | 1.87× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,544.5 | 820.0 | 1.88× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 990.0 | 525.5 | 1.88× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 17,530.5 | 9,279.5 | 1.89× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,497.0 | 791.5 | 1.89× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 2,289.5 | 1,210.5 | 1.89× faster |
| empty like | 1,024 elements | 311.0 | 164.4 | 1.89× faster |
| 3D vector addition | pre-existing rows | 407.2 | 215.0 | 1.89× faster |
| Array method: all | 1,024 elements | 1,299.0 | 685.4 | 1.90× faster |
| Output reuse: log1p | 8 × 3, float64 | 571.5 | 300.9 | 1.90× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,476.0 | 776.0 | 1.90× faster |
| negative | 1,024 elements | 577.4 | 303.3 | 1.90× faster |
| 2D vector addition | pre-existing rows | 406.5 | 213.2 | 1.91× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 944.5 | 494.5 | 1.91× faster |
| squeeze | 1 × 16 × 64 | 282.5 | 147.8 | 1.91× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,563.5 | 818.0 | 1.91× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,427.0 | 746.5 | 1.91× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 3,128.0 | 1,634.5 | 1.91× faster |
| log1p | 3 elements | 380.6 | 198.5 | 1.92× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 25,713.4 | 13,383.4 | 1.92× faster |
| expm1 | 3 elements | 375.3 | 195.1 | 1.92× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 26,118.1 | 13,564.2 | 1.93× faster |
| signbit | 1,024 elements | 543.5 | 282.0 | 1.93× faster |
| Array method: flatten | 3 elements | 248.3 | 128.8 | 1.93× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,574.5 | 816.0 | 1.93× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 25,832.9 | 13,386.5 | 1.93× faster |
| abs | 1,024 elements | 589.6 | 305.2 | 1.93× faster |
| searchsorted | 1,024 elements | 13,541.4 | 6,985.2 | 1.94× faster |
| Output reuse: arcsin | 8 × 3, float64 | 550.2 | 283.8 | 1.94× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 787.6 | 406.1 | 1.94× faster |
| interp.periodic | 1,024 elements | 38,142.5 | 19,636.7 | 1.94× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 3,937.5 | 2,026.5 | 1.94× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,606.0 | 825.0 | 1.95× faster |
| log10 | 3 elements | 383.3 | 196.8 | 1.95× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,378.0 | 707.0 | 1.95× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 490.1 | 251.3 | 1.95× faster |
| integer greater | 1,024 elements, int64 | 659.6 | 338.2 | 1.95× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 983.5 | 504.2 | 1.95× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,553.5 | 795.5 | 1.95× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 2,306.5 | 1,180.5 | 1.95× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,039.0 | 2,064.5 | 1.96× faster |
| arctan | 3 elements | 375.5 | 191.7 | 1.96× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 3,951.0 | 2,016.5 | 1.96× faster |
| column stack | 1,024 elements | 2,595.2 | 1,324.0 | 1.96× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 531.1 | 270.5 | 1.96× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,511.5 | 769.5 | 1.96× faster |
| Output reuse: rint | 512 × 3, float64 | 758.0 | 385.8 | 1.96× faster |
| deg2rad | 3 elements | 336.5 | 171.0 | 1.97× faster |
| arcsin | 3 elements | 373.4 | 189.7 | 1.97× faster |
| Output reuse: degrees | 8 × 3, float64 | 408.8 | 207.1 | 1.97× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,287.0 | 1,665.0 | 1.97× faster |
| Array method: astype | 3 elements | 309.1 | 156.4 | 1.98× faster |
| Output reuse: expm1 | 8 × 3, float64 | 554.5 | 280.5 | 1.98× faster |
| where(condition): 1d | 512 elements | 1,453.3 | 735.0 | 1.98× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 3,921.7 | 1,983.3 | 1.98× faster |
| logical xor | 3 elements | 382.4 | 193.3 | 1.98× faster |
| radians | 3 elements | 337.4 | 170.5 | 1.98× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 1,395.8 | 704.9 | 1.98× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,554.0 | 784.0 | 1.98× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,547.5 | 780.5 | 1.98× faster |
| log2 | 3 elements | 376.2 | 189.4 | 1.99× faster |
| sin out | 8 elements | 436.0 | 219.3 | 1.99× faster |
| integer less | 1,024 elements, int64 | 658.5 | 331.2 | 1.99× faster |
| fmax | 1,024 elements | 735.2 | 369.7 | 1.99× faster |
| 3D vector component-wise multiplication | pre-existing rows | 407.4 | 204.2 | 2.00× faster |
| integer operator.less equal | 1,024 elements, int64 | 700.6 | 351.0 | 2.00× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 1,032.5 | 517.0 | 2.00× faster |
| integer greater equal | 1,024 elements, int64 | 663.6 | 331.9 | 2.00× faster |
| exp | 3 elements | 373.8 | 186.9 | 2.00× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,105.5 | 2,052.5 | 2.00× faster |
| operator.divmod | 3 elements | 971.3 | 484.3 | 2.01× faster |
| log | 3 elements | 375.2 | 187.0 | 2.01× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 8,920.0 | 4,440.5 | 2.01× faster |
| fmin | 1,024 elements | 732.0 | 363.8 | 2.01× faster |
| 2D vector component-wise multiplication | pre-existing rows | 406.8 | 202.1 | 2.01× faster |
| Output reuse: radians | 8 × 3, float64 | 406.3 | 201.8 | 2.01× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 440.5 | 217.8 | 2.02× faster |
| arctan2 | 3 elements | 409.6 | 202.4 | 2.02× faster |
| Output reuse: add | 8 × 3, float64 | 616.9 | 304.8 | 2.02× faster |
| integer add | 3 elements, int64 | 375.8 | 185.6 | 2.02× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 8,955.5 | 4,394.5 | 2.04× faster |
| 3D vector subtraction | pre-existing rows | 404.0 | 197.9 | 2.04× faster |
| cumprod | 1,024 elements | 5,184.4 | 2,538.3 | 2.04× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 451.8 | 221.2 | 2.04× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 414.0 | 202.5 | 2.04× faster |
| integer operator.greater | 1,024 elements, int64 | 687.0 | 335.6 | 2.05× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 3,583.0 | 1,745.0 | 2.05× faster |
| integer less equal | 1,024 elements, int64 | 679.3 | 330.7 | 2.05× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,620.0 | 788.5 | 2.05× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,254.0 | 1,583.5 | 2.05× faster |
| absolute | 1,024 elements | 617.9 | 300.6 | 2.06× faster |
| Arguments: astype dtype | 8 × 3, float64 | 347.5 | 168.6 | 2.06× faster |
| 2D vector subtraction | pre-existing rows | 404.1 | 195.9 | 2.06× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,450.0 | 701.5 | 2.07× faster |
| Output reuse: greater | 512 × 3, float64 | 831.7 | 401.1 | 2.07× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 904.5 | 435.5 | 2.08× faster |
| Output reuse: log10 | 8 × 3, float64 | 600.7 | 289.1 | 2.08× faster |
| rad2deg | 3 elements | 338.6 | 162.7 | 2.08× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 908.5 | 436.5 | 2.08× faster |
| degrees | 3 elements | 337.9 | 162.1 | 2.08× faster |
| frombuffer | 1,024 elements | 248.0 | 118.9 | 2.09× faster |
| rint | 1,024 elements | 650.2 | 311.6 | 2.09× faster |
| frombuffer | 3 elements | 250.0 | 119.7 | 2.09× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 1,095.4 | 523.9 | 2.09× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,148.5 | 549.0 | 2.09× faster |
| random.uniform | 1,024 elements | 7,839.5 | 3,744.3 | 2.09× faster |
| integer multiply | 1,024 elements, int64 | 784.4 | 374.6 | 2.09× faster |
| integer remainder | 3 elements, int64 | 397.7 | 189.9 | 2.09× faster |
| integer mod | 3 elements, int64 | 397.6 | 189.6 | 2.10× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,881.6 | 896.8 | 2.10× faster |
| integer divmod | 3 elements, int64 | 959.3 | 457.1 | 2.10× faster |
| Output reuse: concatenate | 8 × 3, float64 | 797.5 | 380.0 | 2.10× faster |
| integer operator.less | 1,024 elements, int64 | 688.9 | 328.2 | 2.10× faster |
| integer multiply | 3 elements, int64 | 376.1 | 178.9 | 2.10× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 391.5 | 186.0 | 2.10× faster |
| integer operator.greater equal | 1,024 elements, int64 | 692.4 | 328.6 | 2.11× faster |
| Output reuse: invert | 512 × 3, int64 | 658.3 | 312.4 | 2.11× faster |
| Output reuse: divide | 8 × 3, float64 | 643.8 | 305.3 | 2.11× faster |
| Arguments: transpose axes | 512 × 3, float64 | 467.3 | 221.6 | 2.11× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 1,405.2 | 665.8 | 2.11× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 992.5 | 470.0 | 2.11× faster |
| where(condition): 1d | 8 elements | 379.0 | 179.3 | 2.11× faster |
| Array method: flatten | 1,024 elements | 412.8 | 195.1 | 2.12× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,224.5 | 577.5 | 2.12× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,279.0 | 1,545.5 | 2.12× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,244.5 | 586.5 | 2.12× faster |
| integer floor divide | 3 elements, int64 | 398.2 | 187.5 | 2.12× faster |
| Array method: copy | 1,024 elements | 416.5 | 196.1 | 2.12× faster |
| Output reuse: square | 512 × 3, float64 | 786.7 | 370.2 | 2.13× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,225.0 | 576.0 | 2.13× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 3,370.5 | 1,583.5 | 2.13× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,589.0 | 2,625.0 | 2.13× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 2,071.5 | 972.5 | 2.13× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 3,279.5 | 1,538.0 | 2.13× faster |
| hypot | 3 elements | 384.7 | 180.3 | 2.13× faster |
| squared distance | 1,024 elements | 1,476.4 | 691.9 | 2.13× faster |
| power | 1,024 elements | 16,688.1 | 7,820.2 | 2.13× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 651.0 | 305.0 | 2.13× faster |
| Output reuse: multiply | 8 × 3, float64 | 620.8 | 290.8 | 2.13× faster |
| copy | 3 elements | 425.6 | 199.2 | 2.14× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,813.0 | 848.0 | 2.14× faster |
| pow | 1,024 elements | 16,714.9 | 7,808.5 | 2.14× faster |
| square | 1,024 elements | 636.9 | 297.5 | 2.14× faster |
| Arguments: bincount weights | 8 elements | 500.9 | 233.9 | 2.14× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,551.5 | 2,591.0 | 2.14× faster |
| Arguments: transpose axes | 8 × 3, float64 | 469.6 | 218.9 | 2.15× faster |
| argmax | 1,024 elements | 1,089.9 | 507.6 | 2.15× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 3,316.0 | 1,540.0 | 2.15× faster |
| right shift | 3 elements | 371.9 | 172.2 | 2.16× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 3,308.0 | 1,530.0 | 2.16× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,361.5 | 1,553.0 | 2.16× faster |
| Arguments: interp period | 512 elements | 16,261.8 | 7,505.9 | 2.17× faster |
| fmin.different | 1,024 elements | 688.3 | 317.3 | 2.17× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 3,136.3 | 1,444.9 | 2.17× faster |
| vector norm: ord=2, axis=0 | 512 elements | 2,311.5 | 1,061.6 | 2.18× faster |
| Output reuse: less equal | 512 × 3, float64 | 786.3 | 360.3 | 2.18× faster |
| logical or | 3 elements | 415.3 | 190.2 | 2.18× faster |
| arcsinh | 1,024 elements | 16,989.6 | 7,777.8 | 2.18× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,208.5 | 553.0 | 2.19× faster |
| Output reuse: subtract | 8 × 3, float64 | 643.8 | 294.2 | 2.19× faster |
| floor divide | 1,024 elements | 8,991.6 | 4,093.5 | 2.20× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,215.0 | 553.0 | 2.20× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 400.5 | 182.0 | 2.20× faster |
| integer subtract | 3 elements, int64 | 374.4 | 170.1 | 2.20× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,191.0 | 540.5 | 2.20× faster |
| bitwise xor | 1,024 elements | 703.0 | 318.7 | 2.21× faster |
| integer power | 3 elements, int64 | 378.0 | 171.2 | 2.21× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 1,123.0 | 508.5 | 2.21× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 964.5 | 436.5 | 2.21× faster |
| left shift | 3 elements | 378.5 | 171.0 | 2.21× faster |
| floor | 3 elements | 347.0 | 156.5 | 2.22× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,832.5 | 1,277.0 | 2.22× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,532.5 | 690.5 | 2.22× faster |
| Output reuse: less | 512 × 3, float64 | 803.7 | 361.2 | 2.23× faster |
| rint | 3 elements | 358.3 | 160.6 | 2.23× faster |
| integer equal | 1,024 elements, int64 | 607.9 | 272.3 | 2.23× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,305.0 | 584.5 | 2.23× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,159.0 | 519.0 | 2.23× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 50,444.0 | 22,575.0 | 2.23× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,256.5 | 561.0 | 2.24× faster |
| tan | 3 elements | 349.5 | 156.0 | 2.24× faster |
| integer operator.multiply | 1,024 elements, int64 | 820.9 | 366.3 | 2.24× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,491.0 | 664.5 | 2.24× faster |
| ceil | 3 elements | 347.1 | 154.6 | 2.25× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,293.5 | 576.0 | 2.25× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,229.5 | 547.5 | 2.25× faster |
| Output reuse: not equal | 512 × 3, float64 | 809.7 | 360.4 | 2.25× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,270.0 | 1,455.0 | 2.25× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,891.0 | 1,731.0 | 2.25× faster |
| Arguments: take wrap | 512 × 3, float64 | 3,176.6 | 1,411.2 | 2.25× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 824.0 | 366.0 | 2.25× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 4,484.5 | 1,989.5 | 2.25× faster |
| integer not equal | 1,024 elements, int64 | 619.7 | 274.7 | 2.26× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 3,664.0 | 1,622.5 | 2.26× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,299.0 | 1,903.5 | 2.26× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,819.0 | 1,688.5 | 2.26× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,056.0 | 1,790.0 | 2.27× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 417.0 | 184.0 | 2.27× faster |
| concatenate | 3 elements | 595.3 | 262.5 | 2.27× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,320.0 | 582.0 | 2.27× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,271.5 | 560.5 | 2.27× faster |
| copysign | 3 elements | 396.6 | 174.7 | 2.27× faster |
| Array protocol: pickle | 3 int64 elements | 3,993.5 | 1,755.5 | 2.27× faster |
| integer maximum | 1,024 elements, int64 | 685.7 | 301.4 | 2.28× faster |
| Output reuse: equal | 512 × 3, float64 | 818.1 | 359.3 | 2.28× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,386.0 | 608.5 | 2.28× faster |
| trunc | 3 elements | 372.7 | 163.6 | 2.28× faster |
| nonzero | 3 elements | 502.1 | 220.3 | 2.28× faster |
| isinf | 3 elements | 378.5 | 166.0 | 2.28× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,408.0 | 617.5 | 2.28× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 415.0 | 182.0 | 2.28× faster |
| integer abs | 1,024 elements, int64 | 605.1 | 264.9 | 2.28× faster |
| bitwise and | 1,024 elements | 703.7 | 307.9 | 2.29× faster |
| integer operator.equal | 1,024 elements, int64 | 618.4 | 270.5 | 2.29× faster |
| reshape | 1,024 elements | 623.8 | 272.8 | 2.29× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 18,652.5 | 8,140.5 | 2.29× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,272.0 | 555.0 | 2.29× faster |
| bitwise and | 3 elements | 375.2 | 163.5 | 2.29× faster |
| integer operator.remainder | 3 elements, int64 | 416.6 | 181.5 | 2.30× faster |
| signbit | 3 elements | 362.5 | 157.8 | 2.30× faster |
| Output reuse: isnan | 512 × 3, float64 | 635.5 | 276.6 | 2.30× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,362.5 | 593.0 | 2.30× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 18,672.5 | 8,124.5 | 2.30× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 17,915.5 | 7,794.5 | 2.30× faster |
| integer absolute | 1,024 elements, int64 | 608.7 | 264.8 | 2.30× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,801.0 | 1,215.5 | 2.30× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,303.0 | 565.0 | 2.31× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,346.0 | 583.5 | 2.31× faster |
| bincount | 3 elements | 348.5 | 151.0 | 2.31× faster |
| bitwise or | 3 elements | 376.9 | 163.3 | 2.31× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 2,361.9 | 1,022.9 | 2.31× faster |
| bitwise or | 1,024 elements | 703.9 | 304.8 | 2.31× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 880.8 | 381.2 | 2.31× faster |
| integer pow | 3 elements, int64 | 396.3 | 171.5 | 2.31× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,965.5 | 1,716.0 | 2.31× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,308.0 | 566.0 | 2.31× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 1,449.5 | 627.0 | 2.31× faster |
| Output reuse: logical not | 8 × 3, float64 | 409.2 | 177.0 | 2.31× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,114.5 | 482.0 | 2.31× faster |
| copy | 1,024 elements | 642.6 | 277.4 | 2.32× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,356.0 | 1,447.5 | 2.32× faster |
| unravel index | 3 elements | 766.2 | 330.4 | 2.32× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,301.5 | 561.0 | 2.32× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,315.5 | 567.0 | 2.32× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,424.5 | 1,907.0 | 2.32× faster |
| divmod | 3 elements | 916.4 | 394.9 | 2.32× faster |
| Output reuse: concatenate | 512 × 3, float64 | 5,689.0 | 2,451.0 | 2.32× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 1,700.0 | 732.0 | 2.32× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 52,526.0 | 22,601.0 | 2.32× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 18,000.5 | 7,739.0 | 2.33× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,324.5 | 569.0 | 2.33× faster |
| cos | 3 elements | 350.1 | 150.4 | 2.33× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,327.0 | 568.5 | 2.33× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 26,520.9 | 11,361.3 | 2.33× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,862.0 | 797.0 | 2.34× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,212.0 | 518.0 | 2.34× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 2,236.6 | 955.4 | 2.34× faster |
| transpose | 16 × 64 | 358.3 | 153.0 | 2.34× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,111.0 | 1,755.0 | 2.34× faster |
| sqrt out | 8 elements | 378.1 | 161.4 | 2.34× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 910.5 | 388.5 | 2.34× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,288.5 | 549.5 | 2.34× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 12,594.5 | 5,370.0 | 2.35× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,020.5 | 1,714.0 | 2.35× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 818.5 | 348.5 | 2.35× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 4,657.5 | 1,982.5 | 2.35× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 822.5 | 350.0 | 2.35× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 917.5 | 390.0 | 2.35× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,293.0 | 549.5 | 2.35× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,029.9 | 437.5 | 2.35× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 580.0 | 246.2 | 2.36× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,362.5 | 578.0 | 2.36× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,370.5 | 581.0 | 2.36× faster |
| isnan | 3 elements | 377.2 | 159.8 | 2.36× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,812.0 | 1,613.0 | 2.36× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,497.5 | 633.5 | 2.36× faster |
| sin | 3 elements | 349.8 | 147.7 | 2.37× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 17,111.5 | 7,218.0 | 2.37× faster |
| isnan | 1,024 elements | 561.0 | 236.4 | 2.37× faster |
| arccos | 3 elements | 346.1 | 145.7 | 2.38× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,260.5 | 530.5 | 2.38× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 430.5 | 181.0 | 2.38× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,807.5 | 2,017.0 | 2.38× faster |
| 3D vector component-wise division | pre-existing rows | 393.4 | 164.9 | 2.39× faster |
| bitwise xor | 3 elements | 392.0 | 164.3 | 2.39× faster |
| integer operator.not equal | 1,024 elements, int64 | 646.0 | 270.6 | 2.39× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 832.0 | 348.5 | 2.39× faster |
| vstack | 1,024 elements | 2,234.7 | 934.8 | 2.39× faster |
| integer operator.multiply | 3 elements, int64 | 404.5 | 169.2 | 2.39× faster |
| Output reuse: vecdot | 8 × 3, float64 | 899.4 | 376.1 | 2.39× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,789.5 | 1,583.0 | 2.39× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 4,002.0 | 1,670.5 | 2.40× faster |
| multiply | 1,024 elements | 727.6 | 303.7 | 2.40× faster |
| transpose | 1 × 3 | 361.3 | 150.8 | 2.40× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,370.5 | 572.0 | 2.40× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,884.0 | 786.0 | 2.40× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,390.5 | 580.0 | 2.40× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,870.0 | 2,029.5 | 2.40× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,170.0 | 1,737.0 | 2.40× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 1,319.0 | 549.0 | 2.40× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,917.5 | 797.5 | 2.40× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 839.5 | 349.0 | 2.41× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 2,015.0 | 836.0 | 2.41× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,300.5 | 539.5 | 2.41× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,472.5 | 610.5 | 2.41× faster |
| where(condition): 2d | 8 × 2 | 644.8 | 267.3 | 2.41× faster |
| isfinite | 3 elements | 377.1 | 156.2 | 2.41× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 736.8 | 305.0 | 2.42× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,347.0 | 557.5 | 2.42× faster |
| fmin | 3 elements | 438.2 | 181.3 | 2.42× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 652.0 | 269.5 | 2.42× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,604.0 | 663.0 | 2.42× faster |
| invert | 3 elements | 341.7 | 141.1 | 2.42× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 18,086.0 | 7,464.0 | 2.42× faster |
| atleast 1d | 1,024 elements | 244.1 | 100.7 | 2.42× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 25,484.5 | 10,510.5 | 2.42× faster |
| copysign | 1,024 elements | 1,250.9 | 515.9 | 2.42× faster |
| 2D vector component-wise division | pre-existing rows | 392.9 | 162.0 | 2.43× faster |
| bitwise invert | 3 elements | 341.9 | 140.9 | 2.43× faster |
| atleast 2d | 1,024 elements | 469.0 | 193.2 | 2.43× faster |
| shape | 3 elements | 202.3 | 83.2 | 2.43× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,410.5 | 580.0 | 2.43× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 870.0 | 357.0 | 2.44× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 1,316.0 | 540.0 | 2.44× faster |
| atleast 1d | 3 elements | 244.7 | 100.4 | 2.44× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 18,800.0 | 7,711.0 | 2.44× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,481.5 | 1,837.0 | 2.44× faster |
| operator.right shift | 3 elements | 399.7 | 163.8 | 2.44× faster |
| shape | 1,024 elements | 202.3 | 82.9 | 2.44× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,381.0 | 564.5 | 2.45× faster |
| operator.floordiv | 3 elements | 425.5 | 173.9 | 2.45× faster |
| bitwise not | 3 elements | 341.8 | 139.6 | 2.45× faster |
| integer operator.absolute | 1,024 elements, int64 | 627.1 | 256.1 | 2.45× faster |
| random.randint | 1,024 elements | 11,578.7 | 4,719.9 | 2.45× faster |
| atleast 2d | 3 elements | 471.3 | 192.1 | 2.45× faster |
| diagonal | 32 × 32 | 600.9 | 244.3 | 2.46× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 19,036.5 | 7,736.5 | 2.46× faster |
| unique: return counts | 512 elements | 12,188.0 | 4,952.8 | 2.46× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,109.0 | 450.5 | 2.46× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 18,457.5 | 7,492.5 | 2.46× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 18,979.0 | 7,692.0 | 2.47× faster |
| Output reuse: rint | 8 × 3, float64 | 382.9 | 155.1 | 2.47× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 18,299.5 | 7,412.0 | 2.47× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 1,176.0 | 476.0 | 2.47× faster |
| Output reuse: hypot | 8 × 3, float64 | 811.2 | 328.0 | 2.47× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 5,540.0 | 2,240.0 | 2.47× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 18,526.5 | 7,490.5 | 2.47× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 851.0 | 344.0 | 2.47× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,242.5 | 502.0 | 2.48× faster |
| integer operator.subtract | 3 elements, int64 | 403.5 | 162.9 | 2.48× faster |
| integer greater equal | 3 elements, int64 | 376.6 | 152.0 | 2.48× faster |
| Output reuse: left shift | 512 × 3, int64 | 1,140.6 | 460.2 | 2.48× faster |
| Output reuse: sign | 8 × 3, float64 | 413.2 | 166.6 | 2.48× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,116.5 | 450.0 | 2.48× faster |
| integer operator.add | 3 elements, int64 | 424.6 | 171.1 | 2.48× faster |
| add | 1,024 elements | 788.5 | 317.5 | 2.48× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 5,565.5 | 2,241.0 | 2.48× faster |
| integer less | 3 elements, int64 | 376.5 | 151.6 | 2.48× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 19,396.0 | 7,806.5 | 2.48× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 5,048.0 | 2,031.5 | 2.48× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 26,088.5 | 10,492.0 | 2.49× faster |
| integer not equal | 3 elements, int64 | 378.1 | 152.0 | 2.49× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,786.0 | 1,521.5 | 2.49× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,859.9 | 747.1 | 2.49× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 25,451.5 | 10,223.5 | 2.49× faster |
| sign | 3 elements | 350.4 | 140.7 | 2.49× faster |
| integer less equal | 3 elements, int64 | 378.8 | 152.0 | 2.49× faster |
| logical and | 3 elements | 397.7 | 159.5 | 2.49× faster |
| Output reuse: ceil | 8 × 3, float64 | 393.5 | 157.8 | 2.49× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,079.5 | 432.5 | 2.50× faster |
| integer equal | 3 elements, int64 | 377.4 | 151.2 | 2.50× faster |
| integer operator.power | 3 elements, int64 | 399.0 | 159.8 | 2.50× faster |
| power | 3 elements | 425.0 | 170.1 | 2.50× faster |
| log1p | 1,024 elements | 8,358.4 | 3,342.7 | 2.50× faster |
| integer greater | 3 elements, int64 | 377.4 | 150.8 | 2.50× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 5,018.0 | 2,005.0 | 2.50× faster |
| isscalar | 1,024 elements | 683.2 | 272.9 | 2.50× faster |
| isscalar | 3 elements | 683.5 | 273.0 | 2.50× faster |
| pow | 3 elements | 425.6 | 169.9 | 2.51× faster |
| not equal | 3 elements | 386.2 | 154.0 | 2.51× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 671.0 | 267.5 | 2.51× faster |
| fmax | 3 elements | 426.4 | 169.7 | 2.51× faster |
| integer maximum | 3 elements, int64 | 384.2 | 152.8 | 2.51× faster |
| arcsin | 1,024 elements | 6,208.2 | 2,469.0 | 2.51× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 17,192.0 | 6,836.5 | 2.51× faster |
| operator.left shift | 3 elements | 406.7 | 161.7 | 2.52× faster |
| arctan | 1,024 elements | 6,293.2 | 2,502.1 | 2.52× faster |
| Output reuse: floor | 8 × 3, float64 | 393.7 | 156.5 | 2.52× faster |
| Output reuse: sqrt | 8 × 3, float64 | 382.9 | 152.2 | 2.52× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 25,880.5 | 10,279.5 | 2.52× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 5,045.5 | 2,002.5 | 2.52× faster |
| diagonal | 1 × 3 | 614.9 | 243.8 | 2.52× faster |
| less equal | 3 elements | 386.2 | 153.1 | 2.52× faster |
| matmul | 1,024 elements | 848.5 | 336.2 | 2.52× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 907.5 | 359.0 | 2.53× faster |
| Arguments: stack dtype | 8 × 3, float64 | 2,140.9 | 846.6 | 2.53× faster |
| logical and | 1,024 elements | 1,621.9 | 640.6 | 2.53× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 831.6 | 328.4 | 2.53× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,395.5 | 551.0 | 2.53× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,390.0 | 548.5 | 2.53× faster |
| integer abs | 3 elements, int64 | 338.7 | 133.6 | 2.54× faster |
| equal | 3 elements | 388.3 | 153.1 | 2.54× faster |
| Output reuse: arctan | 512 × 3, float64 | 8,915.9 | 3,514.1 | 2.54× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 19,077.0 | 7,506.0 | 2.54× faster |
| Arguments: round decimals | 512 × 3, float64 | 3,832.8 | 1,506.0 | 2.55× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 18,634.0 | 7,319.5 | 2.55× faster |
| integer absolute | 3 elements, int64 | 340.4 | 133.7 | 2.55× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,070.0 | 1,204.0 | 2.55× faster |
| Arguments: tobytes order | 8 × 3, float64 | 396.9 | 155.6 | 2.55× faster |
| interp.unordered | 3 elements | 810.2 | 317.5 | 2.55× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,382.0 | 1,324.5 | 2.55× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,154.5 | 1,234.5 | 2.56× faster |
| integer operator.bitwise and | 3 elements, int64 | 406.3 | 159.0 | 2.56× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 3,806.5 | 1,489.5 | 2.56× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 5,018.5 | 1,963.5 | 2.56× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,105.5 | 432.5 | 2.56× faster |
| integer minimum | 3 elements, int64 | 385.5 | 150.8 | 2.56× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,356.5 | 530.0 | 2.56× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,182.5 | 1,243.0 | 2.56× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 879.5 | 343.5 | 2.56× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 25,730.0 | 10,046.5 | 2.56× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,263.0 | 493.0 | 2.56× faster |
| interp | 3 elements | 798.4 | 311.4 | 2.56× faster |
| round.decimals | 3 elements | 2,304.3 | 897.6 | 2.57× faster |
| reshape | 3 elements | 647.2 | 252.1 | 2.57× faster |
| flip | 1,024 elements | 410.7 | 159.8 | 2.57× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,097.5 | 1,204.5 | 2.57× faster |
| log2 | 1,024 elements | 7,398.6 | 2,877.0 | 2.57× faster |
| operator.xor | 3 elements | 403.6 | 156.9 | 2.57× faster |
| integer negative | 3 elements, int64 | 360.2 | 139.7 | 2.58× faster |
| result type | 3 elements | 183.4 | 71.1 | 2.58× faster |
| result type | 1,024 elements | 183.5 | 71.1 | 2.58× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,354.0 | 524.5 | 2.58× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 4,268.5 | 1,653.0 | 2.58× faster |
| maximum | 3 elements | 389.7 | 150.7 | 2.59× faster |
| Output reuse: signbit | 8 × 3, float64 | 387.1 | 149.6 | 2.59× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 3,910.0 | 1,510.0 | 2.59× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,354.5 | 523.0 | 2.59× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,273.0 | 2,036.0 | 2.59× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,103.5 | 425.5 | 2.59× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,291.0 | 2,039.0 | 2.59× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,096.5 | 422.5 | 2.60× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 18,008.5 | 6,933.0 | 2.60× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,354.0 | 2,059.5 | 2.60× faster |
| minimum | 3 elements | 389.3 | 149.6 | 2.60× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 21,063.0 | 8,089.5 | 2.60× faster |
| logical xor | 1,024 elements | 1,601.5 | 614.9 | 2.60× faster |
| integer operator.bitwise or | 3 elements, int64 | 406.3 | 155.9 | 2.61× faster |
| sqrt | 3 elements | 335.0 | 128.0 | 2.62× faster |
| squeeze | 1 × 3 | 276.5 | 105.6 | 2.62× faster |
| Output reuse: invert | 8 × 3, int64 | 387.1 | 147.7 | 2.62× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 25,484.0 | 9,719.0 | 2.62× faster |
| array equiv | 1,024 elements | 1,847.8 | 704.6 | 2.62× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 725.3 | 276.5 | 2.62× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,620.5 | 617.5 | 2.62× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 887.5 | 338.0 | 2.63× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,786.0 | 1,822.5 | 2.63× faster |
| Output reuse: negative | 8 × 3, float64 | 398.5 | 151.7 | 2.63× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,433.0 | 545.5 | 2.63× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 25,328.5 | 9,632.0 | 2.63× faster |
| Output reuse: log2 | 512 × 3, float64 | 10,830.2 | 4,117.3 | 2.63× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 18,138.5 | 6,885.0 | 2.63× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 17,022.5 | 6,459.5 | 2.64× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,086.0 | 412.0 | 2.64× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,419.5 | 538.5 | 2.64× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 5,079.5 | 1,926.0 | 2.64× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 23,478.0 | 8,893.0 | 2.64× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,409.5 | 2,047.5 | 2.64× faster |
| less | 3 elements | 403.7 | 152.8 | 2.64× faster |
| Output reuse: abs | 8 × 3, float64 | 396.1 | 149.9 | 2.64× faster |
| frombuffer.offset | 3 elements | 478.4 | 180.8 | 2.65× faster |
| greater equal | 3 elements | 403.0 | 152.2 | 2.65× faster |
| flip | 3 elements | 410.3 | 154.9 | 2.65× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 17,083.0 | 6,447.0 | 2.65× faster |
| operator.xor | 1,024 elements | 716.4 | 270.3 | 2.65× faster |
| left shift | 1,024 elements | 668.4 | 252.1 | 2.65× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,394.0 | 2,031.5 | 2.66× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 402.1 | 151.4 | 2.66× faster |
| Output reuse: arcsin | 512 × 3, float64 | 9,267.2 | 3,488.4 | 2.66× faster |
| maximum | 1,024 elements | 696.1 | 261.9 | 2.66× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,368.0 | 514.5 | 2.66× faster |
| Output reuse: positive | 8 × 3, float64 | 396.0 | 148.9 | 2.66× faster |
| frombuffer.offset | 1,024 elements | 481.8 | 181.0 | 2.66× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,409.0 | 529.0 | 2.66× faster |
| arange | 3 elements | 354.6 | 133.1 | 2.66× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 25,338.5 | 9,507.5 | 2.67× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,332.5 | 1,249.0 | 2.67× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,145.0 | 429.0 | 2.67× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 18,732.5 | 7,013.0 | 2.67× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,495.5 | 2,056.5 | 2.67× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,972.0 | 1,860.5 | 2.67× faster |
| sort | 3 elements, non-monotonic | 788.5 | 294.9 | 2.67× faster |
| around.decimals | 3 elements | 2,277.9 | 851.7 | 2.67× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 1,167.6 | 436.2 | 2.68× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 24,925.0 | 9,311.0 | 2.68× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 751.0 | 280.5 | 2.68× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,091.5 | 407.5 | 2.68× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 25,456.5 | 9,498.5 | 2.68× faster |
| Output reuse: isnan | 8 × 3, float64 | 402.3 | 150.0 | 2.68× faster |
| array equal | 1,024 elements | 1,562.8 | 582.4 | 2.68× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 4,517.5 | 1,682.5 | 2.68× faster |
| Output reuse: log1p | 512 × 3, float64 | 12,852.8 | 4,786.6 | 2.69× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,385.0 | 1,260.5 | 2.69× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 4,105.0 | 1,528.5 | 2.69× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,364.5 | 508.0 | 2.69× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 3,797.0 | 1,413.5 | 2.69× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 12,937.0 | 4,809.5 | 2.69× faster |
| integer divide | 3 elements, int64 | 816.5 | 303.4 | 2.69× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 1,104.0 | 410.0 | 2.69× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 16,950.5 | 6,291.0 | 2.69× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 3,789.5 | 1,405.5 | 2.70× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 4,649.0 | 1,722.5 | 2.70× faster |
| minimum | 1,024 elements | 706.9 | 261.4 | 2.70× faster |
| integer true divide | 3 elements, int64 | 820.6 | 303.3 | 2.71× faster |
| count nonzero | 3 elements | 268.9 | 99.3 | 2.71× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,951.5 | 1,089.5 | 2.71× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,348.0 | 2,339.5 | 2.71× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 4,514.0 | 1,663.5 | 2.71× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,429.7 | 526.2 | 2.72× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 17,082.0 | 6,284.0 | 2.72× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 3,792.5 | 1,394.5 | 2.72× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,408.5 | 517.0 | 2.72× faster |
| in-place right shift | 1,024 elements | 1,355.5 | 497.5 | 2.72× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,342.0 | 492.5 | 2.72× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 19,093.5 | 7,003.0 | 2.73× faster |
| diag | 3 elements | 972.7 | 356.7 | 2.73× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 18,576.0 | 6,811.5 | 2.73× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 3,825.0 | 1,402.5 | 2.73× faster |
| in-place floor divide | 3 elements | 949.0 | 347.5 | 2.73× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 24,046.0 | 8,804.5 | 2.73× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 4,379.5 | 1,602.5 | 2.73× faster |
| integer operator.less | 3 elements, int64 | 404.0 | 147.7 | 2.74× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 4,696.5 | 1,716.0 | 2.74× faster |
| integer operator.greater equal | 3 elements, int64 | 403.8 | 147.5 | 2.74× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 1,779.5 | 650.0 | 2.74× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 3,408.0 | 1,244.5 | 2.74× faster |
| integer operator.greater | 3 elements, int64 | 404.1 | 147.5 | 2.74× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,411.0 | 515.0 | 2.74× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,470.5 | 1,266.5 | 2.74× faster |
| true divide | 3 elements | 366.1 | 133.6 | 2.74× faster |
| greater | 3 elements | 420.1 | 153.2 | 2.74× faster |
| positive | 3 elements | 343.1 | 125.1 | 2.74× faster |
| integer positive | 3 elements, int64 | 340.2 | 124.0 | 2.74× faster |
| integer operator.less equal | 3 elements, int64 | 406.9 | 148.3 | 2.74× faster |
| Arguments: stack axis | 8 × 3, float64 | 2,218.5 | 808.3 | 2.74× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 3,840.0 | 1,398.5 | 2.75× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 24,155.0 | 8,796.0 | 2.75× faster |
| negative | 3 elements | 352.7 | 128.4 | 2.75× faster |
| arccos | 1,024 elements | 6,335.5 | 2,306.3 | 2.75× faster |
| Output reuse: fabs | 8 × 3, float64 | 407.2 | 148.2 | 2.75× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,139.0 | 414.5 | 2.75× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 24,041.0 | 8,747.0 | 2.75× faster |
| integer operator.not equal | 3 elements, int64 | 405.8 | 147.6 | 2.75× faster |
| Output reuse: isneginf | 512 × 3, float64 | 2,043.1 | 742.8 | 2.75× faster |
| floor divide | 3 elements | 403.9 | 146.8 | 2.75× faster |
| Output reuse: isfinite | 8 × 3, float64 | 404.3 | 146.9 | 2.75× faster |
| divide | 3 elements | 370.2 | 134.5 | 2.75× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1,235.0 | 448.5 | 2.75× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,282.0 | 2,278.0 | 2.76× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,316.0 | 1,564.5 | 2.76× faster |
| where(condition): 2d | 512 × 2 | 5,488.0 | 1,989.1 | 2.76× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,402.0 | 508.0 | 2.76× faster |
| integer minimum | 1,024 elements, int64 | 827.5 | 299.2 | 2.77× faster |
| 2D vector absolute value | pre-existing rows | 351.0 | 126.8 | 2.77× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,283.5 | 1,186.0 | 2.77× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,382.5 | 2,304.0 | 2.77× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,124.0 | 405.5 | 2.77× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,475.0 | 1,613.5 | 2.77× faster |
| fliplr | 3 elements | 342.9 | 123.6 | 2.77× faster |
| absolute | 3 elements | 351.8 | 126.8 | 2.77× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,463.0 | 527.0 | 2.78× faster |
| Output reuse: isinf | 8 × 3, float64 | 402.9 | 145.1 | 2.78× faster |
| fliplr | 1,024 elements | 343.5 | 123.7 | 2.78× faster |
| 3D vector absolute value | pre-existing rows | 351.4 | 126.2 | 2.78× faster |
| dot | 1,024 elements | 644.1 | 231.3 | 2.78× faster |
| integer operator.equal | 3 elements, int64 | 412.8 | 148.2 | 2.79× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 1,482.0 | 532.0 | 2.79× faster |
| arange | 1,024 elements | 659.4 | 236.7 | 2.79× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,508.0 | 540.5 | 2.79× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 13,049.0 | 4,676.5 | 2.79× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,394.5 | 499.5 | 2.79× faster |
| vstack | 3 elements | 1,717.2 | 614.4 | 2.79× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 1,108.5 | 396.5 | 2.80× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 711.0 | 254.0 | 2.80× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 722.5 | 258.0 | 2.80× faster |
| ones | 1,024 elements | 1,077.7 | 384.4 | 2.80× faster |
| Output reuse: arccos | 512 × 3, float64 | 9,601.0 | 3,424.2 | 2.80× faster |
| abs | 3 elements | 351.9 | 125.5 | 2.80× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,569.0 | 1,272.5 | 2.80× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,520.5 | 1,255.0 | 2.81× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,290.5 | 460.0 | 2.81× faster |
| argwhere | 1,024 elements | 5,265.4 | 1,874.0 | 2.81× faster |
| integer operator.invert | 3 elements, int64 | 360.9 | 128.3 | 2.81× faster |
| Arguments: index range | 512 × 3, float64 | 26,860.1 | 9,548.0 | 2.81× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,389.5 | 1,560.0 | 2.81× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 661.5 | 235.0 | 2.81× faster |
| column stack | 3 elements | 1,608.6 | 571.3 | 2.82× faster |
| bitwise not | 1,024 elements | 566.5 | 201.1 | 2.82× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 668.0 | 237.0 | 2.82× faster |
| right shift | 1,024 elements | 794.2 | 281.3 | 2.82× faster |
| bitwise invert | 1,024 elements | 567.5 | 200.9 | 2.82× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,445.5 | 1,573.0 | 2.83× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,298.0 | 459.0 | 2.83× faster |
| diag | 32 elements | 1,282.3 | 452.3 | 2.84× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 720.5 | 254.0 | 2.84× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,335.0 | 470.5 | 2.84× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 669.0 | 235.5 | 2.84× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 2,016.0 | 709.5 | 2.84× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 23,637.0 | 8,317.0 | 2.84× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,520.5 | 1,237.0 | 2.85× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,530.0 | 1,591.0 | 2.85× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,412.0 | 495.5 | 2.85× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,610.0 | 1,266.5 | 2.85× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,489.5 | 522.5 | 2.85× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,381.5 | 1,536.5 | 2.85× faster |
| integer operator.absolute | 3 elements, int64 | 358.6 | 125.7 | 2.85× faster |
| operator.matmul | 1,024 elements | 876.4 | 307.0 | 2.85× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,096.5 | 384.0 | 2.86× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,575.0 | 1,251.0 | 2.86× faster |
| random.rand | 3 elements | 507.8 | 177.2 | 2.87× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,146.0 | 1,446.5 | 2.87× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,486.0 | 1,563.5 | 2.87× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,393.5 | 1,531.0 | 2.87× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,164.0 | 405.5 | 2.87× faster |
| argmin | 1,024 elements | 1,088.2 | 378.9 | 2.87× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 8,066.0 | 2,806.5 | 2.87× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,133.5 | 394.0 | 2.88× faster |
| inner | 1,024 elements | 836.0 | 290.3 | 2.88× faster |
| fmin.different | 3 elements | 388.3 | 134.7 | 2.88× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,141.0 | 1,089.5 | 2.88× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,496.0 | 2,252.5 | 2.88× faster |
| hypot | 1,024 elements | 9,231.9 | 3,199.2 | 2.89× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,687.0 | 1,277.5 | 2.89× faster |
| Arguments: reshape copy | 8 × 3, float64 | 1,050.7 | 363.9 | 2.89× faster |
| Output reuse: clip | 8 × 3, float64 | 1,797.1 | 622.3 | 2.89× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 7,942.5 | 2,750.0 | 2.89× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,690.0 | 1,277.5 | 2.89× faster |
| around.decimals | 1,024 elements | 3,588.5 | 1,242.3 | 2.89× faster |
| round.decimals | 1,024 elements | 3,628.3 | 1,256.0 | 2.89× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,502.0 | 1,556.5 | 2.89× faster |
| logical not | 3 elements | 348.3 | 120.4 | 2.89× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,270.0 | 439.0 | 2.89× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 3,474.5 | 1,196.0 | 2.91× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,527.0 | 1,557.0 | 2.91× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 23,981.0 | 8,246.0 | 2.91× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,965.6 | 675.3 | 2.91× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 4,491.0 | 1,542.5 | 2.91× faster |
| mod | 3 elements | 401.6 | 137.7 | 2.92× faster |
| remainder | 3 elements | 401.6 | 137.7 | 2.92× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,561.5 | 1,218.0 | 2.92× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,300.0 | 444.5 | 2.92× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 4,606.5 | 1,574.5 | 2.93× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 3,605.0 | 1,231.5 | 2.93× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,288.5 | 1,464.5 | 2.93× faster |
| ptp | 1,024 elements | 2,334.8 | 797.1 | 2.93× faster |
| integer operator.negative | 3 elements, int64 | 381.2 | 130.0 | 2.93× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 1,144.0 | 390.0 | 2.93× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,620.5 | 1,915.5 | 2.93× faster |
| sign | 1,024 elements | 1,198.7 | 408.2 | 2.94× faster |
| Arguments: unique equal nan | 512 elements | 10,708.5 | 3,640.0 | 2.94× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,329.5 | 1,131.5 | 2.94× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,714.0 | 1,262.0 | 2.94× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 1,143.5 | 388.0 | 2.95× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,159.5 | 1,071.0 | 2.95× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 733.5 | 248.5 | 2.95× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 683.5 | 231.5 | 2.95× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,494.0 | 1,520.0 | 2.96× faster |
| diff | 1,024 elements | 2,419.6 | 817.9 | 2.96× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,350.5 | 456.5 | 2.96× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 4,584.5 | 1,549.5 | 2.96× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 17,899.0 | 6,044.5 | 2.96× faster |
| flatnonzero | 3 elements | 904.4 | 305.3 | 2.96× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,447.5 | 488.5 | 2.96× faster |
| stack | 1,024 elements | 2,594.9 | 875.6 | 2.96× faster |
| invert | 1,024 elements | 582.9 | 196.3 | 2.97× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,327.0 | 446.5 | 2.97× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 1,195.0 | 402.0 | 2.97× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 18,021.5 | 6,061.5 | 2.97× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,430.5 | 481.0 | 2.97× faster |
| vecdot | 1,024 elements | 818.9 | 275.2 | 2.98× faster |
| Arguments: clip bounds | 512 × 3, float64 | 2,444.3 | 818.9 | 2.98× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 4,581.5 | 1,533.5 | 2.99× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,401.5 | 468.5 | 2.99× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,902.0 | 1,304.0 | 2.99× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,859.0 | 1,288.5 | 2.99× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 23,857.0 | 7,959.5 | 3.00× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,660.0 | 1,554.5 | 3.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,472.0 | 491.0 | 3.00× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,422.5 | 2,140.5 | 3.00× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,562.5 | 2,186.5 | 3.00× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 687.5 | 229.0 | 3.00× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,880.0 | 1,291.0 | 3.01× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 706.5 | 235.0 | 3.01× faster |
| Output reuse: isposinf | 512 × 3, float64 | 2,553.1 | 848.8 | 3.01× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,299.5 | 432.0 | 3.01× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 23,834.0 | 7,920.5 | 3.01× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,348.5 | 448.0 | 3.01× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 3,055.5 | 1,015.0 | 3.01× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,349.0 | 448.0 | 3.01× faster |
| Arguments: diff order axis | 512 × 3, float64 | 9,207.4 | 3,055.5 | 3.01× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 3,763.5 | 1,247.5 | 3.02× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,397.5 | 463.0 | 3.02× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,361.5 | 451.0 | 3.02× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,357.0 | 449.0 | 3.02× faster |
| logical not | 1,024 elements | 1,076.3 | 355.8 | 3.03× faster |
| array equiv | 3 elements | 1,511.3 | 499.4 | 3.03× faster |
| expm1 | 1,024 elements | 7,455.0 | 2,462.7 | 3.03× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 4,271.5 | 1,409.0 | 3.03× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,969.0 | 1,638.5 | 3.03× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,299.5 | 428.5 | 3.03× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,129.5 | 371.5 | 3.04× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,349.0 | 443.0 | 3.05× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,367.5 | 449.0 | 3.05× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 3,933.0 | 1,291.0 | 3.05× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 752.5 | 247.0 | 3.05× faster |
| integer operator.true divide | 3 elements, int64 | 853.2 | 279.9 | 3.05× faster |
| Output reuse: fmax | 8 × 3, float64 | 631.6 | 207.2 | 3.05× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,019.0 | 1,646.5 | 3.05× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,505.0 | 493.0 | 3.05× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,312.0 | 429.5 | 3.05× faster |
| bool | scalar 3 | 255.2 | 83.5 | 3.06× faster |
| Output reuse: divmod | 512 × 3, float64 | 14,963.1 | 4,893.7 | 3.06× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,829.0 | 1,252.0 | 3.06× faster |
| Output reuse: floor divide | 512 × 3, float64 | 13,623.0 | 4,450.0 | 3.06× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,433.0 | 468.0 | 3.06× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 633.3 | 206.8 | 3.06× faster |
| diff | 3 elements | 1,671.4 | 545.7 | 3.06× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 3,807.5 | 1,243.0 | 3.06× faster |
| broadcast arrays | 1,024 elements | 1,078.1 | 351.4 | 3.07× faster |
| moveaxis | 16 × 64 | 2,052.6 | 669.0 | 3.07× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,707.5 | 1,208.0 | 3.07× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,425.5 | 464.0 | 3.07× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,139.0 | 370.5 | 3.07× faster |
| eye | 2 × 2 | 1,014.2 | 329.6 | 3.08× faster |
| Arguments: searchsorted right | 512 elements | 942.4 | 306.2 | 3.08× faster |
| Arguments: take clip | 8 × 3, float64 | 991.5 | 322.0 | 3.08× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 21,688.0 | 7,042.0 | 3.08× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,282.7 | 416.4 | 3.08× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,892.0 | 1,262.5 | 3.08× faster |
| broadcast arrays | 3 elements | 1,083.2 | 351.3 | 3.08× faster |
| Output reuse: sign | 512 × 3, float64 | 1,745.6 | 566.0 | 3.08× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,408.5 | 456.5 | 3.09× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,351.0 | 437.5 | 3.09× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,474.5 | 476.0 | 3.10× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,911.0 | 1,262.0 | 3.10× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 2,159.6 | 696.6 | 3.10× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,392.5 | 1,738.5 | 3.10× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,923.5 | 1,264.5 | 3.10× faster |
| 3D vector unary plus | pre-existing rows | 362.9 | 116.9 | 3.10× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 801.0 | 258.0 | 3.10× faster |
| bool | scalar 1,024 | 255.7 | 82.3 | 3.11× faster |
| nanmin | 1,024 elements, finite/NaN | 2,774.0 | 892.2 | 3.11× faster |
| isneginf | 1,024 elements | 1,761.8 | 566.1 | 3.11× faster |
| 2D vector unary plus | pre-existing rows | 362.3 | 116.4 | 3.11× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,787.5 | 1,216.5 | 3.11× faster |
| squared length | 1,024 elements | 712.5 | 228.8 | 3.11× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 2,167.1 | 695.6 | 3.12× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,880.1 | 603.2 | 3.12× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,487.0 | 1,439.0 | 3.12× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,358.0 | 1,716.5 | 3.12× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 3,599.5 | 1,153.0 | 3.12× faster |
| variable-count repeat | 512 elements, int64, contiguous | 14,860.5 | 4,759.5 | 3.12× faster |
| ones like | 1,024 elements | 1,321.3 | 423.1 | 3.12× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,304.5 | 417.5 | 3.12× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 7,048.0 | 2,252.8 | 3.13× faster |
| Array method: prod | 3 elements | 639.2 | 203.9 | 3.13× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,376.5 | 1,714.5 | 3.14× faster |
| ix  | 1,024 elements | 1,866.5 | 595.1 | 3.14× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 778.0 | 248.0 | 3.14× faster |
| moveaxis | 1 × 3 | 2,062.4 | 657.1 | 3.14× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 2,863.3 | 911.8 | 3.14× faster |
| Output reuse: fmin | 8 × 3, float64 | 667.6 | 212.5 | 3.14× faster |
| Array protocol: contains | 1,024 int64 elements | 1,727.3 | 549.2 | 3.15× faster |
| variable-count repeat | 512 elements, int64, reversed | 15,429.5 | 4,904.0 | 3.15× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 21,427.5 | 6,802.0 | 3.15× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,442.0 | 457.5 | 3.15× faster |
| full | 1,024 elements | 1,001.1 | 317.6 | 3.15× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,814.0 | 1,209.0 | 3.15× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 1,153.3 | 365.5 | 3.16× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 669.6 | 212.2 | 3.16× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,871.5 | 1,225.5 | 3.16× faster |
| Arguments: clip aliases | 512 × 3, float64 | 2,955.7 | 934.7 | 3.16× faster |
| Output reuse: maximum | 512 × 3, float64 | 1,375.2 | 434.5 | 3.17× faster |
| integer operator.invert | 1,024 elements, int64 | 580.9 | 183.3 | 3.17× faster |
| Array method: sum | 1,024 elements | 767.1 | 241.9 | 3.17× faster |
| all | 1,024 elements | 2,011.1 | 634.1 | 3.17× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 18,294.0 | 5,750.5 | 3.18× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,024.5 | 1,265.0 | 3.18× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,420.5 | 446.0 | 3.18× faster |
| 3D vector negation | pre-existing rows | 372.0 | 116.7 | 3.19× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,517.5 | 476.0 | 3.19× faster |
| linspace: dtype=bool | 512 samples | 6,206.7 | 1,945.9 | 3.19× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,201.5 | 1,315.0 | 3.20× faster |
| full like | 1,024 elements | 1,149.6 | 359.8 | 3.20× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,945.0 | 1,547.5 | 3.20× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,387.5 | 433.5 | 3.20× faster |
| 2D vector negation | pre-existing rows | 371.1 | 115.9 | 3.20× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 18,328.5 | 5,722.5 | 3.20× faster |
| linspace: dtype=float64 | 512 samples | 5,636.1 | 1,758.8 | 3.20× faster |
| operator.right shift | 1,024 elements | 871.7 | 272.0 | 3.20× faster |
| cumsum | 1,024 elements | 3,756.6 | 1,171.9 | 3.21× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 1,056.3 | 329.4 | 3.21× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 3,765.0 | 1,173.0 | 3.21× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,515.8 | 471.3 | 3.22× faster |
| ix  | 3 elements | 1,861.3 | 578.2 | 3.22× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 686.4 | 212.8 | 3.23× faster |
| take | 3 elements | 834.4 | 258.5 | 3.23× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,868.0 | 1,508.0 | 3.23× faster |
| Output reuse: minimum | 512 × 3, float64 | 1,407.7 | 435.9 | 3.23× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,320.5 | 408.0 | 3.24× faster |
| in-place power | 3 elements | 456.5 | 141.0 | 3.24× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,029.0 | 1,243.5 | 3.24× faster |
| linspace: dtype=int64 | 512 samples | 7,030.3 | 2,167.8 | 3.24× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,382.0 | 426.0 | 3.24× faster |
| Array protocol: reversed | 1,024 int64 elements | 26,431.5 | 8,144.5 | 3.25× faster |
| array equal | 3 elements | 1,255.4 | 385.4 | 3.26× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 375.5 | 115.2 | 3.26× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,499.6 | 459.8 | 3.26× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 3,833.5 | 1,175.0 | 3.26× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,385.5 | 424.0 | 3.27× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,979.0 | 1,216.5 | 3.27× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,449.5 | 442.5 | 3.28× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,503.9 | 459.1 | 3.28× faster |
| Output reuse: fmax | 512 × 3, float64 | 1,417.3 | 429.5 | 3.30× faster |
| log10 | 1,024 elements | 9,358.5 | 2,834.4 | 3.30× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 1,152.4 | 348.9 | 3.30× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,794.0 | 1,148.5 | 3.30× faster |
| Output reuse: expm1 | 512 × 3, float64 | 11,578.6 | 3,501.2 | 3.31× faster |
| trace | 32 × 32 | 1,020.4 | 308.2 | 3.31× faster |
| Output reuse: stack | 8 × 3, float64 | 2,232.7 | 673.7 | 3.31× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,309.5 | 998.5 | 3.31× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 2,914.9 | 877.7 | 3.32× faster |
| Output reuse: minimum | 8 × 3, float64 | 640.7 | 192.5 | 3.33× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,486.6 | 446.6 | 3.33× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,926.3 | 578.6 | 3.33× faster |
| Output reuse: argmax | 8 × 3, float64 | 893.3 | 268.3 | 3.33× faster |
| Array method: prod | 1,024 elements | 1,687.7 | 506.8 | 3.33× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,414.5 | 424.5 | 3.33× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,152.0 | 1,245.5 | 3.33× faster |
| Output reuse: log10 | 512 × 3, float64 | 13,664.1 | 4,089.5 | 3.34× faster |
| Output reuse: fmin | 512 × 3, float64 | 1,427.6 | 427.1 | 3.34× faster |
| Arguments: take wrap | 8 × 3, float64 | 1,028.0 | 307.2 | 3.35× faster |
| variable-count repeat | 512 elements, float64, reversed | 15,435.0 | 4,607.0 | 3.35× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,850.0 | 1,446.0 | 3.35× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,417.5 | 422.5 | 3.36× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,391.5 | 414.5 | 3.36× faster |
| integer operator.positive | 3 elements, int64 | 392.2 | 116.7 | 3.36× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 12,366.5 | 3,679.5 | 3.36× faster |
| sum method: out | 8 × 4 × 3, float64 | 1,815.9 | 540.0 | 3.36× faster |
| Output reuse: maximum | 8 × 3, float64 | 658.4 | 195.3 | 3.37× faster |
| trace | 1 × 3 | 971.7 | 288.0 | 3.37× faster |
| integer positive | 1,024 elements, int64 | 621.0 | 183.7 | 3.38× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,820.5 | 1,128.5 | 3.39× faster |
| Output reuse: ptp | 8 × 3, float64 | 3,174.0 | 936.9 | 3.39× faster |
| nanmax | 1,024 elements, finite/NaN | 2,763.8 | 814.2 | 3.39× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,496.0 | 1,324.0 | 3.40× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 1,852.0 | 545.0 | 3.40× faster |
| variable-count repeat | 512 elements, float64, contiguous | 14,871.5 | 4,375.5 | 3.40× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,806.5 | 1,412.5 | 3.40× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 12,169.5 | 3,576.0 | 3.40× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 11,523.0 | 3,383.5 | 3.41× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,455.0 | 427.0 | 3.41× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 18,455.0 | 5,415.0 | 3.41× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 6,130.5 | 1,798.5 | 3.41× faster |
| Output reuse: copysign | 8 × 3, float64 | 638.1 | 186.9 | 3.41× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,183.5 | 346.5 | 3.42× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 12,589.5 | 3,685.0 | 3.42× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,744.5 | 1,680.5 | 3.42× faster |
| Array method: max | 3 elements | 547.9 | 160.0 | 3.42× faster |
| eye | 32 × 32 | 1,449.0 | 422.1 | 3.43× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 4,865.0 | 1,417.0 | 3.43× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 4,857.0 | 1,414.0 | 3.43× faster |
| Array method: min | 3 elements | 547.4 | 158.9 | 3.44× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 6,120.0 | 1,776.0 | 3.45× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 3,610.4 | 1,047.3 | 3.45× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 3,609.6 | 1,046.9 | 3.45× faster |
| in-place left shift | 1,024 elements | 1,191.5 | 345.5 | 3.45× faster |
| Output reuse: argmin | 8 × 3, float64 | 893.7 | 259.1 | 3.45× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,489.0 | 1,299.5 | 3.45× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 4,918.5 | 1,423.5 | 3.46× faster |
| isposinf | 1,024 elements | 2,145.1 | 620.4 | 3.46× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,287.5 | 950.5 | 3.46× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 11,416.0 | 3,299.0 | 3.46× faster |
| Arguments: index range | 8 × 3, float64 | 2,166.4 | 625.7 | 3.46× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,792.0 | 1,384.0 | 3.46× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,585.0 | 1,324.0 | 3.46× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 11,474.0 | 3,309.0 | 3.47× faster |
| Output reuse: round | 512 × 3, float64 | 1,367.0 | 394.0 | 3.47× faster |
| take | 1,024 elements | 2,229.7 | 641.8 | 3.47× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,469.5 | 1,286.5 | 3.47× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 12,219.5 | 3,516.0 | 3.48× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,836.5 | 1,390.5 | 3.48× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,392.5 | 1,262.5 | 3.48× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,623.5 | 1,325.0 | 3.49× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 21,041.0 | 6,011.5 | 3.50× faster |
| integer operator.positive | 1,024 elements, int64 | 631.5 | 180.4 | 3.50× faster |
| rollaxis | 1 × 3 | 611.9 | 174.8 | 3.50× faster |
| cross | 1,024 × 3 | 22,667.3 | 6,474.9 | 3.50× faster |
| in-place power | 1,024 elements | 835.5 | 238.0 | 3.51× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,229.5 | 350.0 | 3.51× faster |
| distance | 1,024 elements | 2,486.7 | 706.9 | 3.52× faster |
| Output reuse: copysign | 512 × 3, float64 | 1,859.8 | 528.4 | 3.52× faster |
| Output reuse: cos | 512 × 3, float64 | 10,734.8 | 3,041.1 | 3.53× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,548.5 | 1,285.5 | 3.54× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,182.0 | 334.0 | 3.54× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 4,034.0 | 1,139.5 | 3.54× faster |
| rollaxis | 16 × 64 | 615.1 | 173.6 | 3.54× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 19,983.0 | 5,639.5 | 3.54× faster |
| sin | 1,024 elements | 6,937.8 | 1,957.8 | 3.54× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 3,226.9 | 908.2 | 3.55× faster |
| operator.left shift | 1,024 elements | 748.0 | 210.5 | 3.55× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,579.0 | 1,288.0 | 3.56× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 567.9 | 159.6 | 3.56× faster |
| int64 | scalar 1,024 | 291.5 | 81.9 | 3.56× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 3,762.7 | 1,056.9 | 3.56× faster |
| vector norm: ord=0, axis=0 | 512 elements | 3,271.6 | 918.4 | 3.56× faster |
| sin out | 512 elements | 4,109.2 | 1,152.1 | 3.57× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 2,572.2 | 720.5 | 3.57× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,437.0 | 402.5 | 3.57× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,439.0 | 402.5 | 3.58× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 21,627.0 | 6,048.5 | 3.58× faster |
| intp | scalar 3 | 291.3 | 81.4 | 3.58× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 1,049.5 | 292.5 | 3.59× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 27,693.5 | 7,682.0 | 3.60× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 19,232.0 | 5,334.0 | 3.61× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 11,649.5 | 3,228.0 | 3.61× faster |
| intp | scalar 1,024 | 293.6 | 81.3 | 3.61× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 20,081.0 | 5,560.0 | 3.61× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,555.0 | 1,261.0 | 3.61× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 6,486.0 | 1,794.5 | 3.61× faster |
| int64 | scalar 3 | 291.7 | 80.7 | 3.61× faster |
| linalg.norm | 1,024 elements | 1,124.3 | 310.8 | 3.62× faster |
| Output reuse: degrees | 512 × 3, float64 | 2,394.8 | 661.3 | 3.62× faster |
| stack | 3 elements | 1,845.6 | 509.6 | 3.62× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 11,642.0 | 3,214.5 | 3.62× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,586.5 | 438.0 | 3.62× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 11,619.5 | 3,203.0 | 3.63× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,582.5 | 1,263.0 | 3.63× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 1,181.6 | 325.6 | 3.63× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,356.0 | 372.5 | 3.64× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 5,045.0 | 1,385.0 | 3.64× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,591.0 | 1,258.0 | 3.65× faster |
| logical or | 1,024 elements | 1,643.7 | 449.6 | 3.66× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 11,485.5 | 3,141.5 | 3.66× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,570.5 | 1,250.0 | 3.66× faster |
| Array protocol: iter | 1,024 int64 elements | 29,095.6 | 7,953.4 | 3.66× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,682.0 | 1,278.5 | 3.66× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 3,735.2 | 1,018.5 | 3.67× faster |
| hstack | 1,024 elements | 1,952.5 | 531.6 | 3.67× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,577.5 | 1,246.0 | 3.67× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 814.9 | 221.7 | 3.68× faster |
| 2D vector addition | indexed row, tuple as right operand | 831.6 | 226.2 | 3.68× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,727.0 | 1,556.5 | 3.68× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 11,443.0 | 3,109.0 | 3.68× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,926.0 | 1,336.5 | 3.69× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,665.0 | 1,265.5 | 3.69× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 11,864.5 | 3,218.5 | 3.69× faster |
| linspace: endpoint=False | 512 samples | 4,666.6 | 1,265.3 | 3.69× faster |
| Arguments: fromiter count | 512 Python integers | 10,312.1 | 2,794.5 | 3.69× faster |
| cos | 1,024 elements | 7,595.3 | 2,055.9 | 3.69× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,513.0 | 1,220.0 | 3.70× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,742.0 | 1,281.0 | 3.70× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 10,901.5 | 2,942.5 | 3.70× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 818.2 | 220.7 | 3.71× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,702.0 | 1,268.0 | 3.71× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,791.0 | 1,292.0 | 3.71× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 5,081.5 | 1,370.0 | 3.71× faster |
| Array method: any | 3 elements | 1,221.9 | 329.4 | 3.71× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 1,204.2 | 324.4 | 3.71× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,566.5 | 1,230.0 | 3.71× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,395.0 | 375.5 | 3.72× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,762.5 | 1,549.5 | 3.72× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,657.5 | 1,252.0 | 3.72× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 2,221.7 | 597.1 | 3.72× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 13,437.0 | 3,611.0 | 3.72× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 11,024.0 | 2,958.5 | 3.73× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 10,661.5 | 2,859.0 | 3.73× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,705.5 | 1,529.5 | 3.73× faster |
| 2D vector addition | indexed row, tuple as left operand | 828.1 | 221.9 | 3.73× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 6,412.5 | 1,716.5 | 3.74× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 13,632.5 | 3,642.0 | 3.74× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,737.5 | 1,531.0 | 3.75× faster |
| Output reuse: positive | 512 × 3, float64 | 1,015.6 | 270.9 | 3.75× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 11,838.0 | 3,151.0 | 3.76× faster |
| Output reuse: not equal | 8 × 3, float64 | 642.0 | 170.7 | 3.76× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 830.4 | 220.6 | 3.76× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 4,927.5 | 1,309.0 | 3.76× faster |
| outer | 1,024 elements | 13,051.1 | 3,464.7 | 3.77× faster |
| Output reuse: sum | 512 × 3, float64 | 8,832.8 | 2,344.7 | 3.77× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 11,021.5 | 2,924.0 | 3.77× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,469.5 | 1,185.5 | 3.77× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 1,963.6 | 520.8 | 3.77× faster |
| ravel multi index | 3 elements | 987.5 | 261.9 | 3.77× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 21,803.5 | 5,778.5 | 3.77× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,974.0 | 1,052.0 | 3.78× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 13,392.5 | 3,545.0 | 3.78× faster |
| Arguments: searchsorted right | 8 elements | 923.4 | 244.2 | 3.78× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 10,827.0 | 2,860.5 | 3.79× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 824.0 | 217.7 | 3.79× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,862.0 | 1,020.0 | 3.79× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 19,597.5 | 5,175.5 | 3.79× faster |
| degrees | 1,024 elements | 1,742.9 | 460.1 | 3.79× faster |
| Output reuse: less | 8 × 3, float64 | 633.3 | 166.9 | 3.79× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,975.0 | 1,047.0 | 3.80× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,891.5 | 1,025.0 | 3.80× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,005.0 | 1,313.0 | 3.81× faster |
| Output reuse: tan | 512 × 3, float64 | 11,110.8 | 2,913.8 | 3.81× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 851.0 | 223.0 | 3.82× faster |
| Output reuse: less equal | 8 × 3, float64 | 636.6 | 166.2 | 3.83× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 28,362.0 | 7,403.0 | 3.83× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 2,180.0 | 569.0 | 3.83× faster |
| full like | 3 elements | 873.5 | 227.9 | 3.83× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 5,453.0 | 1,422.5 | 3.83× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 13,860.0 | 3,614.5 | 3.83× faster |
| Output reuse: sin | 512 × 3, float64 | 10,777.1 | 2,808.3 | 3.84× faster |
| Output reuse: greater | 8 × 3, float64 | 649.6 | 169.1 | 3.84× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 835.7 | 217.2 | 3.85× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 10,707.5 | 2,782.0 | 3.85× faster |
| Output reuse: greater equal | 8 × 3, float64 | 641.9 | 166.5 | 3.86× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 3,168.5 | 821.5 | 3.86× faster |
| 3D vector addition | indexed row, tuple as left operand | 862.8 | 223.6 | 3.86× faster |
| full | 3 elements | 707.7 | 183.3 | 3.86× faster |
| identity | 2 × 2 | 1,366.7 | 353.6 | 3.87× faster |
| 3D vector addition | indexed row, tuple as right operand | 880.4 | 227.5 | 3.87× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 848.7 | 219.2 | 3.87× faster |
| Output reuse: equal | 8 × 3, float64 | 650.1 | 167.9 | 3.87× faster |
| Arguments: index tuple | 8 × 3, float64 | 1,627.5 | 420.2 | 3.87× faster |
| linspace: retstep=True | 512 samples | 5,380.9 | 1,388.5 | 3.88× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 23,784.5 | 6,120.5 | 3.89× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 868.3 | 223.4 | 3.89× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 863.2 | 221.7 | 3.89× faster |
| Arguments: stack axis | 512 × 3, float64 | 5,351.2 | 1,373.6 | 3.90× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 856.8 | 219.7 | 3.90× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 1,085.5 | 278.0 | 3.90× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 5,025.0 | 1,286.5 | 3.91× faster |
| amin | 1,024 elements | 1,429.8 | 365.8 | 3.91× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 9,587.4 | 2,450.1 | 3.91× faster |
| Arguments: index tuple | 512 × 3, float64 | 1,639.4 | 418.9 | 3.91× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,416.0 | 617.0 | 3.92× faster |
| expand dims | 1,024 elements | 1,269.3 | 323.6 | 3.92× faster |
| fromiter | 1,024 elements | 19,990.2 | 5,095.6 | 3.92× faster |
| clip | 1,024 elements | 2,195.4 | 559.6 | 3.92× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,645.0 | 1,437.0 | 3.93× faster |
| rad2deg | 1,024 elements | 1,740.2 | 442.7 | 3.93× faster |
| expand dims | 3 elements | 1,274.2 | 324.0 | 3.93× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,018.5 | 1,275.5 | 3.93× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 5,078.0 | 1,290.5 | 3.93× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 1,118.5 | 284.0 | 3.94× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,487.5 | 1,643.0 | 3.95× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,493.5 | 378.0 | 3.95× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,411.0 | 610.0 | 3.95× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,432.0 | 615.0 | 3.95× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,508.0 | 634.0 | 3.96× faster |
| tan | 1,024 elements | 8,159.4 | 2,061.0 | 3.96× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,532.5 | 387.0 | 3.96× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 2,897.3 | 731.6 | 3.96× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 20,829.5 | 5,255.5 | 3.96× faster |
| unique: return index | 512 elements | 14,641.8 | 3,690.7 | 3.97× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 5,152.5 | 1,298.5 | 3.97× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 841.0 | 211.6 | 3.97× faster |
| Output reuse: radians | 512 × 3, float64 | 2,421.1 | 608.4 | 3.98× faster |
| meshgrid | two 32-element vectors | 11,485.1 | 2,885.9 | 3.98× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 12,806.5 | 3,204.5 | 4.00× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,067.0 | 1,266.0 | 4.00× faster |
| broadcast shapes | 1,024 elements | 1,092.4 | 272.6 | 4.01× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 1,537.0 | 382.0 | 4.02× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 5,560.5 | 1,380.0 | 4.03× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 12,640.0 | 3,133.5 | 4.03× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,407.5 | 1,588.0 | 4.03× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 12,816.5 | 3,168.5 | 4.04× faster |
| Arguments: full like shape | 8 × 3, float64 | 1,195.6 | 295.2 | 4.05× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 12,785.0 | 3,153.5 | 4.05× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,421.0 | 597.0 | 4.06× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,546.5 | 627.5 | 4.06× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 7,126.5 | 1,754.0 | 4.06× faster |
| deg2rad | 1,024 elements | 1,737.7 | 427.3 | 4.07× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,459.5 | 604.0 | 4.07× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 2,448.0 | 601.0 | 4.07× faster |
| Array protocol: iter | 3 int64 elements | 570.8 | 140.1 | 4.07× faster |
| identity | 32 × 32 | 1,833.0 | 449.5 | 4.08× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 19,777.0 | 4,847.5 | 4.08× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,998.0 | 1,224.5 | 4.08× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,386.5 | 584.5 | 4.08× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 873.9 | 213.6 | 4.09× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,139.0 | 278.0 | 4.10× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,472.5 | 603.0 | 4.10× faster |
| radians | 1,024 elements | 1,739.9 | 424.3 | 4.10× faster |
| Output reuse: logical not | 512 × 3, float64 | 1,525.2 | 371.5 | 4.11× faster |
| around | 1,024 elements | 1,346.6 | 327.7 | 4.11× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 4,246.5 | 1,033.0 | 4.11× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,486.0 | 361.0 | 4.12× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 2,255.0 | 547.0 | 4.12× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 7,350.5 | 1,783.0 | 4.12× faster |
| amax | 1,024 elements | 1,442.5 | 349.7 | 4.12× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 1,187.6 | 287.3 | 4.13× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,852.5 | 1,415.5 | 4.13× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,398.5 | 580.0 | 4.14× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,545.0 | 373.0 | 4.14× faster |
| broadcast shapes | 3 elements | 1,131.2 | 272.4 | 4.15× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,153.5 | 1,239.0 | 4.16× faster |
| Arguments: ones like shape | 8 × 3, float64 | 1,197.0 | 287.6 | 4.16× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,011.5 | 1,203.5 | 4.16× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,318.5 | 316.5 | 4.17× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,510.0 | 362.0 | 4.17× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 22,311.0 | 5,337.5 | 4.18× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,428.5 | 579.5 | 4.19× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 22,427.0 | 5,351.0 | 4.19× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,283.5 | 1,257.5 | 4.20× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,555.5 | 369.5 | 4.21× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 4,242.5 | 1,005.5 | 4.22× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 2,850.0 | 675.2 | 4.22× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,336.5 | 315.5 | 4.24× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,349.0 | 554.0 | 4.24× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 6,698.0 | 1,577.0 | 4.25× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 3,378.7 | 795.1 | 4.25× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 22,132.5 | 5,208.0 | 4.25× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 2,854.5 | 669.4 | 4.26× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,120.0 | 262.0 | 4.27× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 27,121.0 | 6,340.0 | 4.28× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 6,075.5 | 1,418.5 | 4.28× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,142.5 | 1,200.5 | 4.28× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 1,099.0 | 256.5 | 4.28× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 27,461.0 | 6,409.0 | 4.28× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,894.5 | 907.0 | 4.29× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,480.0 | 344.5 | 4.30× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 22,334.5 | 5,198.0 | 4.30× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,470.0 | 341.5 | 4.30× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,388.0 | 553.5 | 4.31× faster |
| vecdot | 3 elements | 689.6 | 159.7 | 4.32× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 5,969.0 | 1,380.0 | 4.33× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 22,241.0 | 5,140.0 | 4.33× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,888.6 | 436.3 | 4.33× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 5,539.9 | 1,279.8 | 4.33× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,109.5 | 256.0 | 4.33× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,487.0 | 343.0 | 4.34× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 6,726.0 | 1,551.0 | 4.34× faster |
| positive | 1,024 elements | 814.5 | 187.4 | 4.35× faster |
| Output reuse: right shift | 8 × 3, int64 | 734.1 | 168.9 | 4.35× faster |
| in-place bitwise or | 1,024 elements | 1,222.0 | 281.0 | 4.35× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 21,569.0 | 4,959.5 | 4.35× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,702.5 | 391.0 | 4.35× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,428.0 | 556.5 | 4.36× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,476.0 | 338.0 | 4.37× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,779.5 | 1,322.0 | 4.37× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 6,760.0 | 1,545.5 | 4.37× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,883.8 | 429.9 | 4.38× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,760.0 | 629.5 | 4.38× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,419.5 | 551.5 | 4.39× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,444.0 | 557.0 | 4.39× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,543.0 | 351.5 | 4.39× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 743.0 | 169.2 | 4.39× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,419.5 | 550.5 | 4.40× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 3,509.2 | 796.1 | 4.41× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 726.2 | 164.7 | 4.41× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,488.5 | 337.5 | 4.41× faster |
| round | 1,024 elements | 1,239.8 | 281.1 | 4.41× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 21,918.0 | 4,966.0 | 4.41× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,496.5 | 564.5 | 4.42× faster |
| matmul | 3 elements | 727.4 | 164.2 | 4.43× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 4,251.0 | 959.0 | 4.43× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 2,485.0 | 559.0 | 4.45× faster |
| repeat | 3 elements | 865.0 | 194.5 | 4.45× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,317.5 | 521.0 | 4.45× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,866.5 | 868.0 | 4.45× faster |
| Output reuse: left shift | 8 × 3, int64 | 745.6 | 167.2 | 4.46× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 792.5 | 177.5 | 4.46× faster |
| 2D vector addition | existing row, tuple as right operand | 678.3 | 151.9 | 4.47× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,235.5 | 276.5 | 4.47× faster |
| interp | 1,024 elements | 7,301.7 | 1,633.5 | 4.47× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,585.0 | 1,024.5 | 4.48× faster |
| broadcast to | 1,024 elements | 2,057.0 | 459.5 | 4.48× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,643.0 | 1,260.5 | 4.48× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 741.6 | 165.4 | 4.48× faster |
| integer pow | 1,024 elements, int64 | 2,387.3 | 532.4 | 4.48× faster |
| Output reuse: remainder | 512 × 3, float64 | 12,070.9 | 2,689.5 | 4.49× faster |
| Output reuse: std | 512 × 3, float64 | 28,984.7 | 6,457.0 | 4.49× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 5,589.5 | 1,245.0 | 4.49× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 5,325.5 | 1,185.5 | 4.49× faster |
| linalg.det | 32 × 32 | 9,570.8 | 2,130.1 | 4.49× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,467.0 | 548.5 | 4.50× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 4,408.0 | 979.5 | 4.50× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,231.5 | 273.5 | 4.50× faster |
| where | 3 elements | 783.5 | 173.7 | 4.51× faster |
| determinant | 32 × 32 | 9,628.3 | 2,131.1 | 4.52× faster |
| integer power | 1,024 elements, int64 | 2,389.4 | 528.3 | 4.52× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,476.5 | 547.5 | 4.52× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 658.0 | 145.4 | 4.53× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 20,481.5 | 4,523.5 | 4.53× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 3,414.3 | 753.5 | 4.53× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 2,490.6 | 549.4 | 4.53× faster |
| broadcast to | 3 elements | 2,090.9 | 461.0 | 4.54× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,216.5 | 268.0 | 4.54× faster |
| Arguments: diff order axis | 8 × 3, float64 | 3,881.2 | 854.7 | 4.54× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 2,250.5 | 495.0 | 4.55× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 5,486.0 | 1,205.0 | 4.55× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 20,676.5 | 4,537.0 | 4.56× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,747.0 | 1,040.0 | 4.56× faster |
| fabs | 1,024 elements | 1,756.7 | 384.2 | 4.57× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,893.0 | 849.5 | 4.58× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 2,467.5 | 537.5 | 4.59× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 678.6 | 147.8 | 4.59× faster |
| 2D vector addition | existing row, tuple as left operand | 680.1 | 148.0 | 4.60× faster |
| Output reuse: argmin | 512 × 3, float64 | 4,006.1 | 871.5 | 4.60× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 5,727.0 | 1,245.0 | 4.60× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 13,323.8 | 2,894.5 | 4.60× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,541.0 | 552.0 | 4.60× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 1,132.0 | 245.5 | 4.61× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 677.8 | 146.8 | 4.62× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 5,235.0 | 1,132.5 | 4.62× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 1,121.0 | 242.5 | 4.62× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,546.0 | 549.5 | 4.63× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 5,296.5 | 1,143.0 | 4.63× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 3,763.5 | 811.5 | 4.64× faster |
| 2D vector subtraction | existing row, tuple as left operand | 676.0 | 145.7 | 4.64× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 1,149.0 | 247.5 | 4.64× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,386.5 | 513.5 | 4.65× faster |
| 3D vector subtraction | existing row, tuple as right operand | 707.7 | 152.2 | 4.65× faster |
| 3D vector addition | existing row, tuple as right operand | 711.7 | 152.7 | 4.66× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,522.0 | 541.0 | 4.66× faster |
| Array method: any | 1,024 elements | 1,554.8 | 333.5 | 4.66× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,334.0 | 286.0 | 4.66× faster |
| 2D vector subtraction | existing row, tuple as right operand | 673.5 | 144.3 | 4.67× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 8,050.0 | 1,724.5 | 4.67× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,424.5 | 518.5 | 4.68× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,582.0 | 552.0 | 4.68× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,641.5 | 564.5 | 4.68× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 8,255.0 | 1,763.5 | 4.68× faster |
| bincount | 1,024 elements | 1,283.1 | 273.9 | 4.68× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,717.0 | 793.0 | 4.69× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,829.5 | 816.0 | 4.69× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 6,465.5 | 1,377.0 | 4.70× faster |
| integer operator.power | 1,024 elements, int64 | 2,432.8 | 517.5 | 4.70× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 6,480.5 | 1,378.5 | 4.70× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 692.7 | 147.1 | 4.71× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,462.0 | 522.5 | 4.71× faster |
| count nonzero | 1,024 elements | 781.0 | 165.4 | 4.72× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,462.5 | 521.5 | 4.72× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 5,476.5 | 1,159.5 | 4.72× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,480.0 | 525.0 | 4.72× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 663.5 | 140.4 | 4.73× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,140.5 | 241.0 | 4.73× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 929.0 | 196.0 | 4.74× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,486.5 | 524.5 | 4.74× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,550.5 | 538.0 | 4.74× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 5,376.0 | 1,134.0 | 4.74× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,421.0 | 510.5 | 4.74× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,075.5 | 858.5 | 4.75× faster |
| Arguments: index memoryview | 512 × 3, float64 | 7,448.1 | 1,566.8 | 4.75× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,743.0 | 577.0 | 4.75× faster |
| Output reuse: mean | 512 × 3, float64 | 11,314.9 | 2,379.0 | 4.76× faster |
| 3D vector addition | existing row, tuple as left operand | 713.0 | 149.6 | 4.77× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,482.5 | 520.5 | 4.77× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 21,126.5 | 4,424.0 | 4.78× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,113.0 | 233.0 | 4.78× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,616.0 | 547.5 | 4.78× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,554.5 | 534.5 | 4.78× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,376.5 | 288.0 | 4.78× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,418.5 | 506.0 | 4.78× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 20,949.0 | 4,381.0 | 4.78× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,456.5 | 513.5 | 4.78× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,507.0 | 524.0 | 4.78× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 712.4 | 148.8 | 4.79× faster |
| Output reuse: stack | 512 × 3, float64 | 7,015.0 | 1,463.7 | 4.79× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,524.0 | 526.0 | 4.80× faster |
| Arguments: std dtype | 512 × 3, float64 | 29,608.6 | 6,160.3 | 4.81× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,684.5 | 558.5 | 4.81× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,550.0 | 530.5 | 4.81× faster |
| Arguments: array split axis | 8 × 3, float64 | 5,043.5 | 1,047.9 | 4.81× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 712.4 | 148.0 | 4.81× faster |
| split | 1,024 elements | 6,139.2 | 1,273.4 | 4.82× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 5,416.5 | 1,121.5 | 4.83× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,408.0 | 498.5 | 4.83× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 22,130.5 | 4,573.0 | 4.84× faster |
| Arguments: array split axis | 512 × 3, float64 | 5,058.0 | 1,045.1 | 4.84× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 3,512.4 | 725.4 | 4.84× faster |
| 3D vector subtraction | existing row, tuple as left operand | 710.8 | 146.7 | 4.85× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 22,031.0 | 4,543.0 | 4.85× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,147.5 | 236.0 | 4.86× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,517.5 | 517.5 | 4.86× faster |
| nonzero | 1,024 elements | 2,890.8 | 594.1 | 4.87× faster |
| in-place bitwise and | 1,024 elements | 1,197.5 | 246.0 | 4.87× faster |
| searchsorted | 3 elements | 837.4 | 172.0 | 4.87× faster |
| Output reuse: var | 512 × 3, float64 | 27,957.3 | 5,736.1 | 4.87× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,136.5 | 233.0 | 4.88× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 4,519.5 | 926.5 | 4.88× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,557.5 | 523.5 | 4.89× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,680.0 | 548.5 | 4.89× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 21,755.5 | 4,444.0 | 4.90× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 928.0 | 189.5 | 4.90× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,450.0 | 500.0 | 4.90× faster |
| Arguments: std correction | 512 × 3, float64 | 29,557.5 | 6,030.6 | 4.90× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 10,314.2 | 2,102.5 | 4.91× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,197.0 | 244.0 | 4.91× faster |
| Arguments: std ddof | 512 × 3, float64 | 29,696.4 | 6,048.0 | 4.91× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,534.0 | 516.0 | 4.91× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,457.5 | 500.0 | 4.92× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,696.0 | 548.5 | 4.92× faster |
| array | 1,024 elements | 30,129.8 | 6,125.4 | 4.92× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,417.5 | 491.0 | 4.92× faster |
| meshgrid | two 3-element vectors | 10,284.4 | 2,086.7 | 4.93× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 697.7 | 141.3 | 4.94× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 21,867.5 | 4,428.0 | 4.94× faster |
| in-place bitwise xor | 1,024 elements | 1,215.0 | 246.0 | 4.94× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,438.0 | 492.5 | 4.95× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 5,530.0 | 1,116.0 | 4.96× faster |
| array split | 1,024 elements | 5,666.9 | 1,142.8 | 4.96× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,160.5 | 234.0 | 4.96× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,602.5 | 928.0 | 4.96× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 5,448.5 | 1,098.5 | 4.96× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,528.0 | 509.0 | 4.97× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,588.0 | 521.0 | 4.97× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 950.0 | 191.0 | 4.97× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,733.0 | 1,152.5 | 4.97× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,705.0 | 945.5 | 4.98× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 5,269.5 | 1,058.5 | 4.98× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,754.0 | 954.5 | 4.98× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,780.2 | 557.8 | 4.98× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 5,571.0 | 1,117.5 | 4.99× faster |
| Output reuse: cumprod | 512 × 3, float64 | 8,615.1 | 1,727.7 | 4.99× faster |
| repeat | 1,024 elements | 2,835.4 | 568.4 | 4.99× faster |
| flatnonzero | 1,024 elements | 3,419.7 | 685.0 | 4.99× faster |
| interp.unordered | 1,024 elements | 61,476.6 | 12,285.1 | 5.00× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 18,239.6 | 3,644.0 | 5.01× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,368.5 | 273.0 | 5.01× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,463.0 | 491.0 | 5.02× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,401.0 | 478.5 | 5.02× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,506.5 | 499.5 | 5.02× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,491.5 | 496.5 | 5.02× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,439.5 | 485.5 | 5.02× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 5,087.0 | 1,010.0 | 5.04× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 2,266.5 | 450.0 | 5.04× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,616.5 | 519.0 | 5.04× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 5,462.0 | 1,083.0 | 5.04× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 4,859.0 | 962.0 | 5.05× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,238.5 | 245.0 | 5.06× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 975.5 | 192.5 | 5.07× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 5,326.0 | 1,048.0 | 5.08× faster |
| integer operator.matmul | 3 elements, int64 | 732.6 | 144.1 | 5.08× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,150.0 | 226.0 | 5.09× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 1,050.0 | 206.0 | 5.10× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,652.0 | 519.0 | 5.11× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 2,244.0 | 438.0 | 5.12× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 8,098.0 | 1,580.5 | 5.12× faster |
| outer | 3 elements | 1,790.1 | 349.0 | 5.13× faster |
| prod | 1,024 elements | 2,346.4 | 457.2 | 5.13× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,098.5 | 214.0 | 5.13× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 5,339.0 | 1,038.0 | 5.14× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,577.5 | 501.0 | 5.14× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,565.0 | 498.0 | 5.15× faster |
| zeros like: dtype=bool | 8 elements | 1,073.9 | 208.2 | 5.16× faster |
| split | 3 elements | 5,513.0 | 1,068.3 | 5.16× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,751.5 | 920.5 | 5.16× faster |
| Arguments: prod dtype | 8 × 3, float64 | 2,214.3 | 428.8 | 5.16× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 9,095.5 | 1,761.0 | 5.16× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 8,070.5 | 1,557.5 | 5.18× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,362.5 | 262.0 | 5.20× faster |
| Output reuse: logical xor | 512 × 3, float64 | 2,173.7 | 416.9 | 5.21× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 8,955.5 | 1,717.5 | 5.21× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,182.0 | 226.5 | 5.22× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 5,436.5 | 1,041.0 | 5.22× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 5,018.5 | 960.0 | 5.23× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 9,465.9 | 1,810.6 | 5.23× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,658.0 | 507.5 | 5.24× faster |
| around | 3 elements | 937.2 | 178.7 | 5.24× faster |
| array split | 3 elements | 4,927.2 | 939.2 | 5.25× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 8,492.5 | 1,618.0 | 5.25× faster |
| Array method: mean | 1,024 elements | 2,289.1 | 435.3 | 5.26× faster |
| Arguments: var correction | 512 × 3, float64 | 28,460.2 | 5,406.7 | 5.26× faster |
| Arguments: var dtype | 512 × 3, float64 | 28,538.7 | 5,407.0 | 5.28× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 4,008.7 | 756.8 | 5.30× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 5,427.0 | 1,024.0 | 5.30× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 8,503.0 | 1,604.0 | 5.30× faster |
| Arguments: var ddof | 512 × 3, float64 | 28,872.2 | 5,440.6 | 5.31× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,428.5 | 457.5 | 5.31× faster |
| arctan2 | 1,024 elements | 16,717.4 | 3,146.5 | 5.31× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 1,310.8 | 246.3 | 5.32× faster |
| Arguments: prod dtype | 512 × 3, float64 | 9,340.4 | 1,751.0 | 5.33× faster |
| argsort | 3 elements, non-monotonic | 1,126.3 | 211.1 | 5.34× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 4,295.0 | 805.0 | 5.34× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,432.5 | 455.5 | 5.34× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,495.5 | 465.5 | 5.36× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,506.5 | 467.5 | 5.36× faster |
| Array method: sum | 3 elements | 543.2 | 101.2 | 5.37× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,041.5 | 1,124.5 | 5.37× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 5,416.5 | 1,007.5 | 5.38× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 5,930.5 | 1,103.0 | 5.38× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,439.5 | 453.5 | 5.38× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,540.0 | 471.5 | 5.39× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,588.0 | 480.0 | 5.39× faster |
| sinh | 1,024 elements | 13,889.0 | 2,573.9 | 5.40× faster |
| Array protocol: repr | 1,024 int64 elements | 29,685.4 | 5,489.9 | 5.41× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,483.0 | 459.0 | 5.41× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,640.0 | 487.0 | 5.42× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,577.5 | 475.0 | 5.43× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,316.0 | 242.5 | 5.43× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 4,992.0 | 919.0 | 5.43× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,447.5 | 450.5 | 5.43× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,054.0 | 1,114.0 | 5.43× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,551.5 | 469.5 | 5.43× faster |
| sum function: out | 8 × 4 × 3, float64 | 2,712.5 | 498.2 | 5.44× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,783.0 | 878.0 | 5.45× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,978.5 | 1,096.5 | 5.45× faster |
| Output reuse: round | 8 × 3, float64 | 928.2 | 170.2 | 5.45× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 1,049.0 | 192.0 | 5.46× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 42,147.5 | 7,712.5 | 5.46× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 4,343.0 | 794.5 | 5.47× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 26,211.0 | 4,778.0 | 5.49× faster |
| Arguments: sort descending | 512 × 3, float64 | 11,704.6 | 2,132.4 | 5.49× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,516.0 | 458.0 | 5.49× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 4,338.5 | 789.5 | 5.50× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,468.5 | 449.0 | 5.50× faster |
| Arguments: interp period | 8 elements | 9,063.1 | 1,646.9 | 5.50× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 5,563.7 | 1,008.4 | 5.52× faster |
| operator.matmul | 3 elements | 748.2 | 135.6 | 5.52× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 26,339.5 | 4,773.0 | 5.52× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 4,963.0 | 897.5 | 5.53× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,336.5 | 241.0 | 5.55× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 4,955.5 | 893.5 | 5.55× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,609.5 | 831.0 | 5.55× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,503.5 | 450.0 | 5.56× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,844.5 | 870.5 | 5.57× faster |
| zeros like: dtype=bool | 512 elements | 1,140.6 | 204.9 | 5.57× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 5,393.5 | 968.5 | 5.57× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,479.5 | 445.0 | 5.57× faster |
| zeros like: dtype=int | 8 elements | 1,074.0 | 190.8 | 5.63× faster |
| zeros like: dtype=float | 8 elements | 1,087.2 | 192.2 | 5.66× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 5,326.5 | 941.5 | 5.66× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,392.0 | 245.0 | 5.68× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,566.5 | 451.0 | 5.69× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 4,046.0 | 710.0 | 5.70× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,674.5 | 468.0 | 5.71× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,595.5 | 454.0 | 5.72× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,737.5 | 827.5 | 5.73× faster |
| argmax | 3 elements | 856.5 | 149.6 | 5.73× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 40,825.0 | 7,129.5 | 5.73× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 4,318.0 | 754.0 | 5.73× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,394.0 | 418.0 | 5.73× faster |
| Array method: all | 3 elements | 1,004.0 | 174.9 | 5.74× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,404.5 | 418.0 | 5.75× faster |
| Output reuse: sinh | 512 × 3, float64 | 21,068.8 | 3,662.4 | 5.75× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,528.5 | 439.5 | 5.75× faster |
| zeros like: dtype=float | 512 elements | 1,290.8 | 224.3 | 5.75× faster |
| Output reuse: fabs | 512 × 3, float64 | 2,406.0 | 417.4 | 5.76× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 2,890.5 | 500.0 | 5.78× faster |
| argmin | 3 elements | 858.7 | 148.5 | 5.78× faster |
| Output reuse: hypot | 512 × 3, float64 | 12,540.1 | 2,160.8 | 5.80× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,567.0 | 441.5 | 5.81× faster |
| Output reuse: cumsum | 512 × 3, float64 | 8,431.5 | 1,448.5 | 5.82× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,419.0 | 415.5 | 5.82× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 4,841.0 | 831.5 | 5.82× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,310.0 | 396.5 | 5.83× faster |
| zeros like: dtype=int | 512 elements | 1,303.0 | 223.5 | 5.83× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 933.1 | 159.6 | 5.85× faster |
| interp.periodic | 3 elements | 8,804.2 | 1,499.8 | 5.87× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,409.0 | 410.0 | 5.88× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 4,797.5 | 816.5 | 5.88× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,398.0 | 408.0 | 5.88× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,475.5 | 421.0 | 5.88× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,379.0 | 404.5 | 5.88× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,326.0 | 394.5 | 5.90× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 3,207.6 | 544.0 | 5.90× faster |
| Output reuse: argmax | 512 × 3, float64 | 4,913.4 | 829.2 | 5.93× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,466.5 | 415.5 | 5.94× faster |
| sum | 1,024 elements | 1,506.3 | 253.6 | 5.94× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 4,814.5 | 810.5 | 5.94× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,426.0 | 408.0 | 5.95× faster |
| isclose | 1,024 elements | 16,860.9 | 2,832.4 | 5.95× faster |
| inner | 3 elements | 724.1 | 121.6 | 5.95× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,417.0 | 405.5 | 5.96× faster |
| in-place bitwise or | 3 elements | 885.0 | 148.0 | 5.98× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 2,615.2 | 435.2 | 6.01× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 2,628.1 | 437.0 | 6.01× faster |
| in-place bitwise xor | 3 elements | 858.0 | 142.5 | 6.02× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,352.0 | 390.5 | 6.02× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 6,468.0 | 1,072.0 | 6.03× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,385.5 | 395.0 | 6.04× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 2,219.5 | 367.5 | 6.04× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,462.5 | 406.5 | 6.06× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,504.0 | 412.0 | 6.08× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 6,380.0 | 1,049.5 | 6.08× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,454.5 | 402.5 | 6.10× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,422.5 | 396.5 | 6.11× faster |
| in-place left shift | 3 elements | 910.5 | 149.0 | 6.11× faster |
| hstack | 3 elements | 1,187.4 | 193.4 | 6.14× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 4,823.5 | 782.0 | 6.17× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 8,428.5 | 1,356.0 | 6.22× faster |
| Arguments: clip aliases | 8 × 3, float64 | 2,170.0 | 348.4 | 6.23× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 6,861.5 | 1,101.0 | 6.23× faster |
| in-place bitwise and | 3 elements | 886.5 | 142.0 | 6.24× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 8,266.0 | 1,319.0 | 6.27× faster |
| Array method: mean | 3 elements | 1,867.7 | 297.5 | 6.28× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 5,112.5 | 811.4 | 6.30× faster |
| sort | 1,024 elements, non-monotonic, repeated | 20,201.4 | 3,202.3 | 6.31× faster |
| ones like | 3 elements | 1,063.1 | 168.4 | 6.31× faster |
| Output reuse: take | 512 × 3, float64 | 3,605.4 | 570.7 | 6.32× faster |
| 2D vector cross product | pre-existing rows | 447.4 | 70.8 | 6.32× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 8,452.5 | 1,335.0 | 6.33× faster |
| in-place right shift | 3 elements | 909.0 | 143.0 | 6.36× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 8,418.5 | 1,314.0 | 6.41× faster |
| Output reuse: vecdot | 512 × 3, float64 | 4,688.9 | 731.3 | 6.41× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 67,571.8 | 10,513.3 | 6.43× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,715.9 | 266.7 | 6.43× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 7,014.5 | 1,088.0 | 6.45× faster |
| remainder | 1,024 elements | 8,060.4 | 1,236.3 | 6.52× faster |
| ptp | 3 elements | 1,951.2 | 299.2 | 6.52× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 68,291.6 | 10,453.4 | 6.53× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 6,313.5 | 966.0 | 6.54× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 6,943.0 | 1,055.5 | 6.58× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,488.5 | 377.0 | 6.60× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 26,838.9 | 4,060.9 | 6.61× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 3,768.0 | 570.0 | 6.61× faster |
| in-place mod | 3 elements | 929.0 | 140.5 | 6.61× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 3,928.5 | 593.0 | 6.62× faster |
| Output reuse: ptp | 512 × 3, float64 | 36,839.0 | 5,551.0 | 6.64× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 4,021.0 | 603.0 | 6.67× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,847.0 | 426.5 | 6.68× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 7,736.5 | 1,150.5 | 6.72× faster |
| round | 3 elements | 919.8 | 136.7 | 6.73× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 7,754.0 | 1,151.0 | 6.74× faster |
| cumsum | 3 elements | 1,246.7 | 185.0 | 6.74× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 2,422.0 | 359.0 | 6.75× faster |
| Output reuse: nansum | 512 × 3, float64 | 13,039.4 | 1,928.6 | 6.76× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,294.0 | 339.0 | 6.77× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,825.8 | 268.0 | 6.81× faster |
| Output reuse: sum | 8 × 3, float64 | 1,852.8 | 271.8 | 6.82× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,229.5 | 327.0 | 6.82× faster |
| ravel multi index | 1,024 elements | 5,754.8 | 843.6 | 6.82× faster |
| mod | 1,024 elements | 8,438.1 | 1,236.3 | 6.83× faster |
| zeros like | 1,024 elements | 1,237.7 | 181.3 | 6.83× faster |
| tile | 1,024 elements | 2,718.5 | 397.1 | 6.85× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 4,270.4 | 623.4 | 6.85× faster |
| Output reuse: all | 512 × 3, float64 | 8,480.6 | 1,237.7 | 6.85× faster |
| allclose | 1,024 elements | 19,219.2 | 2,779.7 | 6.91× faster |
| unique: return index, return counts, return inverse | 512 elements | 31,978.6 | 4,618.8 | 6.92× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,447.4 | 208.9 | 6.93× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,724.7 | 247.7 | 6.96× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,363.0 | 339.0 | 6.97× faster |
| Arguments: unique options | 512 elements | 31,054.7 | 4,450.7 | 6.98× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,881.0 | 410.5 | 7.02× faster |
| Output reuse: take | 8 × 3, float64 | 1,500.2 | 213.6 | 7.02× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 17,706.5 | 2,517.0 | 7.03× faster |
| linspace | 1,024 elements | 5,375.0 | 761.7 | 7.06× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,446.0 | 346.5 | 7.06× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 61,816.2 | 8,694.0 | 7.11× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,338.5 | 328.0 | 7.13× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,267.0 | 317.5 | 7.14× faster |
| isneginf | 3 elements | 1,213.0 | 169.8 | 7.14× faster |
| ones | 3 elements | 804.9 | 111.2 | 7.24× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,541.5 | 351.0 | 7.24× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,213.5 | 305.0 | 7.26× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,221.0 | 306.0 | 7.26× faster |
| nansum | 1,024 elements, finite/NaN | 7,305.1 | 1,005.8 | 7.26× faster |
| Output reuse: logical and | 8 × 3, float64 | 1,602.3 | 218.8 | 7.32× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 4,332.5 | 591.6 | 7.32× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,824.0 | 385.0 | 7.34× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,517.0 | 342.5 | 7.35× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 4,432.9 | 597.5 | 7.42× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 64,068.3 | 8,606.1 | 7.44× faster |
| var | 1,024 elements | 10,536.0 | 1,414.5 | 7.45× faster |
| indices | 2 × 2 | 2,326.4 | 311.7 | 7.46× faster |
| std | 1,024 elements | 10,943.5 | 1,463.4 | 7.48× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,453.5 | 328.0 | 7.48× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 11,641.0 | 1,555.0 | 7.49× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,775.0 | 370.5 | 7.49× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,409.0 | 321.5 | 7.49× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,207.0 | 294.5 | 7.49× faster |
| mean method: out | 8 × 4 × 3, float64 | 4,366.5 | 582.5 | 7.50× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,006.5 | 400.0 | 7.52× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,516.0 | 334.5 | 7.52× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 21,533.0 | 2,855.5 | 7.54× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 7,877.0 | 1,044.5 | 7.54× faster |
| Arguments: argsort descending | 512 × 3, float64 | 12,522.8 | 1,659.6 | 7.55× faster |
| Output reuse: prod | 8 × 3, float64 | 1,808.2 | 239.6 | 7.55× faster |
| clip | 3 elements | 1,692.2 | 223.2 | 7.58× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,251.0 | 296.0 | 7.60× faster |
| Output reuse: amin | 512 × 3, float64 | 18,807.0 | 2,471.2 | 7.61× faster |
| Output reuse: all | 8 × 3, float64 | 1,853.3 | 242.7 | 7.64× faster |
| random.uniform | 3 elements | 1,663.9 | 217.8 | 7.64× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 2,494.0 | 326.0 | 7.65× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,869.0 | 374.5 | 7.66× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,293.0 | 298.5 | 7.68× faster |
| Output reuse: logical xor | 8 × 3, float64 | 1,669.5 | 217.3 | 7.68× faster |
| diagflat | 32 elements | 4,121.8 | 536.4 | 7.68× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 15,499.5 | 2,017.0 | 7.68× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,423.5 | 315.0 | 7.69× faster |
| Output reuse: nanmax | 512 × 3, float64 | 20,028.7 | 2,603.2 | 7.69× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,275.0 | 294.0 | 7.74× faster |
| 2D vector dot product | pre-existing rows | 536.4 | 69.1 | 7.76× faster |
| Output reuse: amax | 8 × 3, float64 | 2,029.6 | 261.4 | 7.76× faster |
| 3D vector dot product | pre-existing rows | 535.5 | 68.9 | 7.77× faster |
| Output reuse: amin | 8 × 3, float64 | 2,064.0 | 265.2 | 7.78× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,078.5 | 395.5 | 7.78× faster |
| dot | 3 elements | 535.8 | 68.8 | 7.79× faster |
| Output reuse: nanmin | 512 × 3, float64 | 20,139.2 | 2,582.7 | 7.80× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,459.0 | 314.0 | 7.83× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,344.5 | 298.0 | 7.87× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,760.0 | 349.5 | 7.90× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 3,110.5 | 393.0 | 7.91× faster |
| Output reuse: logical and | 512 × 3, float64 | 3,646.9 | 460.0 | 7.93× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,403.0 | 303.0 | 7.93× faster |
| zeros like | 3 elements | 952.5 | 120.0 | 7.94× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,534.5 | 319.0 | 7.95× faster |
| mean | 1,024 elements | 2,552.5 | 321.1 | 7.95× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,312.5 | 290.0 | 7.97× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,078.5 | 386.0 | 7.98× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,493.5 | 311.5 | 8.00× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,870.5 | 358.0 | 8.02× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 15,340.0 | 1,893.5 | 8.10× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,893.5 | 355.5 | 8.14× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,122.0 | 382.0 | 8.17× faster |
| Output reuse: any | 8 × 3, float64 | 1,901.6 | 231.9 | 8.20× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,461.0 | 300.0 | 8.20× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,951.0 | 359.0 | 8.22× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,060.0 | 372.0 | 8.23× faster |
| operator.divmod | 1,024 elements | 10,192.6 | 1,238.1 | 8.23× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 8,642.0 | 1,049.7 | 8.23× faster |
| unique: return index | 8 elements | 4,719.6 | 566.8 | 8.33× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,455.5 | 294.5 | 8.34× faster |
| integer divmod | 1,024 elements, int64 | 10,191.9 | 1,217.7 | 8.37× faster |
| diagflat | 3 elements | 3,677.4 | 439.3 | 8.37× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,485.2 | 177.0 | 8.39× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 4,915.0 | 584.4 | 8.41× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,401.0 | 283.0 | 8.48× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,805.5 | 330.5 | 8.49× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,505.5 | 295.0 | 8.49× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 25,822.5 | 3,037.0 | 8.50× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,238.5 | 263.0 | 8.51× faster |
| Output reuse: amax | 512 × 3, float64 | 18,786.3 | 2,203.0 | 8.53× faster |
| Output reuse: isneginf | 8 × 3, float64 | 1,278.3 | 149.5 | 8.55× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,361.5 | 276.0 | 8.56× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 25,329.2 | 2,959.8 | 8.56× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,187.0 | 255.5 | 8.56× faster |
| Arguments: index memoryview | 8 × 3, float64 | 1,623.4 | 189.3 | 8.58× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,177.0 | 253.5 | 8.59× faster |
| prod | 3 elements | 1,298.9 | 150.8 | 8.61× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,984.5 | 343.5 | 8.69× faster |
| squared length | 3 elements | 578.0 | 66.2 | 8.73× faster |
| linspace: dtype=int64 | 8 samples | 5,770.3 | 659.2 | 8.75× faster |
| Output reuse: logical or | 8 × 3, float64 | 1,699.3 | 193.9 | 8.76× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,054.5 | 348.5 | 8.76× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 2,082.5 | 236.0 | 8.82× faster |
| linalg.det | 3 × 3 | 2,328.8 | 263.8 | 8.83× faster |
| cumprod | 3 elements | 1,254.5 | 141.8 | 8.85× faster |
| any | 3 elements | 1,882.7 | 212.3 | 8.87× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,966.5 | 334.5 | 8.87× faster |
| unique with inverse indices | 512 elements, int64, reversed | 28,342.0 | 3,195.0 | 8.87× faster |
| determinant | 3 × 3 | 2,344.3 | 264.0 | 8.88× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,276.0 | 256.0 | 8.89× faster |
| mean function: out | 8 × 4 × 3, float64 | 4,859.4 | 545.2 | 8.91× faster |
| 2D vector squared length | pre-existing rows | 577.6 | 64.8 | 8.91× faster |
| 3D vector squared length | pre-existing rows | 578.2 | 64.5 | 8.96× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 5,050.7 | 562.8 | 8.97× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 2,540.5 | 283.0 | 8.98× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 5,659.4 | 620.7 | 9.12× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 20,661.3 | 2,265.1 | 9.12× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,363.5 | 257.5 | 9.18× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 28,299.5 | 3,071.5 | 9.21× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 20,378.7 | 2,202.4 | 9.25× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,404.0 | 258.0 | 9.32× faster |
| Arguments: sort descending | 8 × 3, float64 | 2,519.6 | 269.8 | 9.34× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 20,430.7 | 2,174.4 | 9.40× faster |
| linspace: dtype=bool | 8 samples | 5,235.6 | 556.0 | 9.42× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,409.0 | 255.5 | 9.43× faster |
| Output reuse: prod | 512 × 3, float64 | 8,530.1 | 893.4 | 9.55× faster |
| linspace: dtype=float64 | 8 samples | 4,910.6 | 513.6 | 9.56× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 5,045.1 | 522.5 | 9.66× faster |
| isposinf | 3 elements | 1,534.5 | 158.4 | 9.69× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,437.5 | 251.5 | 9.69× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,874.1 | 191.9 | 9.77× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 9,004.0 | 910.5 | 9.89× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,765.9 | 177.7 | 9.94× faster |
| linspace: endpoint=False | 8 samples | 4,036.2 | 397.7 | 10.15× faster |
| any | 1,024 elements | 2,154.5 | 212.1 | 10.16× faster |
| linspace: retstep=True | 8 samples | 4,663.4 | 439.6 | 10.61× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,622.8 | 152.8 | 10.62× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 3,751.3 | 352.6 | 10.64× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 2,129.4 | 198.4 | 10.73× faster |
| vector norm: ord=3, axis=0 | 8 elements | 3,827.2 | 352.1 | 10.87× faster |
| sum | 3 elements | 1,249.1 | 114.4 | 10.92× faster |
| amax | 3 elements | 1,223.3 | 110.4 | 11.08× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 12,467.5 | 1,125.0 | 11.08× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,578.5 | 412.0 | 11.11× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 15,246.0 | 1,367.5 | 11.15× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 15,253.0 | 1,367.5 | 11.15× faster |
| Output reuse: nanmin | 8 × 3, float64 | 3,046.1 | 269.2 | 11.32× faster |
| amin | 3 elements | 1,239.9 | 108.9 | 11.39× faster |
| Output reuse: nanmax | 8 × 3, float64 | 3,096.3 | 271.9 | 11.39× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 2,934.8 | 257.5 | 11.40× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 12,474.0 | 1,083.5 | 11.51× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 17,647.5 | 1,529.9 | 11.54× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 12,276.5 | 1,058.5 | 11.60× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 6,437.3 | 554.0 | 11.62× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,705.5 | 403.5 | 11.66× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 12,245.5 | 1,039.5 | 11.78× faster |
| tile | 3 elements | 2,303.0 | 193.6 | 11.90× faster |
| nansum | 3 elements, finite/NaN | 3,531.3 | 294.3 | 12.00× faster |
| mean | 3 elements | 2,191.0 | 181.4 | 12.08× faster |
| roll | 1,024 elements | 6,264.5 | 508.0 | 12.33× faster |
| 3D vector length (norm) | pre-existing rows | 1,018.8 | 82.4 | 12.36× faster |
| linalg.norm | 3 elements | 1,018.0 | 81.9 | 12.43× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 276,330.9 | 22,172.9 | 12.46× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 13,464.5 | 1,067.0 | 12.62× faster |
| 2D vector length (norm) | pre-existing rows | 1,019.0 | 80.6 | 12.64× faster |
| integer mod | 1,024 elements, int64 | 8,394.6 | 663.8 | 12.65× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 13,570.0 | 1,071.0 | 12.67× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,610.5 | 362.5 | 12.72× faster |
| integer remainder | 1,024 elements, int64 | 8,465.8 | 662.3 | 12.78× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 60,508.4 | 4,660.7 | 12.98× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 60,608.6 | 4,654.2 | 13.02× faster |
| all | 3 elements | 1,679.8 | 128.8 | 13.04× faster |
| integer operator.remainder | 1,024 elements, int64 | 8,436.9 | 644.7 | 13.09× faster |
| unique with inverse indices | 512 elements, float64, reversed | 28,639.0 | 2,184.0 | 13.11× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 26,804.5 | 2,042.5 | 13.12× faster |
| argwhere | 3 elements | 1,916.8 | 145.8 | 13.15× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 13,354.5 | 1,012.5 | 13.19× faster |
| distance | 3 elements | 1,514.9 | 114.3 | 13.25× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 13,480.0 | 1,017.0 | 13.25× faster |
| integer floor divide | 1,024 elements, int64 | 8,411.2 | 626.5 | 13.43× faster |
| operator.floordiv | 1,024 elements | 8,296.4 | 616.6 | 13.46× faster |
| 2D vector distance | pre-existing rows | 1,531.9 | 113.8 | 13.46× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 15,709.0 | 1,166.3 | 13.47× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,526.5 | 335.5 | 13.49× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 63,309.4 | 4,674.3 | 13.54× faster |
| 3D vector distance | pre-existing rows | 1,552.9 | 114.4 | 13.57× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 12,562.4 | 924.7 | 13.59× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 63,299.6 | 4,655.8 | 13.60× faster |
| Output reuse: any | 512 × 3, float64 | 7,656.5 | 563.0 | 13.60× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 62,912.5 | 4,606.1 | 13.66× faster |
| Output reuse: mean | 8 × 3, float64 | 3,927.7 | 285.7 | 13.75× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 63,074.1 | 4,580.0 | 13.77× faster |
| squared distance | 3 elements | 994.5 | 72.2 | 13.77× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 63,779.4 | 4,622.9 | 13.80× faster |
| 3D vector squared distance | pre-existing rows | 1,003.0 | 72.5 | 13.83× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 4,934.0 | 356.5 | 13.84× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 63,795.5 | 4,604.9 | 13.85× faster |
| random.seed | seed value | 1,378.1 | 98.5 | 13.99× faster |
| unique: axis=0, return counts | 512 × 2 | 197,458.5 | 14,098.3 | 14.01× faster |
| 2D vector squared distance | pre-existing rows | 1,007.6 | 71.8 | 14.03× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 28,855.5 | 2,042.0 | 14.13× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 15,283.0 | 1,077.5 | 14.18× faster |
| normalize | 3 elements | 1,730.4 | 121.9 | 14.20× faster |
| unravel index | 1,024 elements | 15,394.0 | 1,080.4 | 14.25× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 11,747.5 | 821.0 | 14.31× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 28,844.5 | 2,003.0 | 14.40× faster |
| linspace: array endpoints, axis=1 | 512 samples | 22,630.0 | 1,566.3 | 14.45× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 15,532.5 | 1,074.5 | 14.46× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 65,133.6 | 4,478.8 | 14.54× faster |
| 3D vector normalization | pre-existing rows | 1,791.1 | 121.7 | 14.72× faster |
| 2D vector normalization | pre-existing rows | 1,782.4 | 119.7 | 14.89× faster |
| unique: axis=0, return index | 512 × 2 | 206,448.8 | 13,844.4 | 14.91× faster |
| vector norm: ord=0, axis=0 | 8 elements | 2,526.4 | 168.8 | 14.97× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,708.5 | 377.5 | 15.12× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 11,486.5 | 758.5 | 15.14× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 68,422.0 | 4,506.8 | 15.18× faster |
| random.randint | 3 elements | 4,187.4 | 274.6 | 15.25× faster |
| Output reuse: logical or | 512 × 3, float64 | 3,027.3 | 198.4 | 15.26× faster |
| roll | 3 elements | 5,619.0 | 364.7 | 15.41× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 11,649.0 | 749.0 | 15.55× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 3,077.6 | 196.9 | 15.63× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 70,088.3 | 4,473.9 | 15.67× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 11,686.5 | 744.5 | 15.70× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 229,831.7 | 14,460.7 | 15.89× faster |
| Output reuse: var | 8 × 3, float64 | 9,814.4 | 612.5 | 16.02× faster |
| linspace | 3 elements | 4,192.9 | 260.9 | 16.07× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 4,830.0 | 299.0 | 16.15× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 3,914.5 | 240.0 | 16.31× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,648.0 | 345.5 | 16.35× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 75,925.8 | 4,579.9 | 16.58× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,799.0 | 347.0 | 16.71× faster |
| mean method: out | 512 × 4 × 3, float64 | 61,661.5 | 3,682.2 | 16.75× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 12,462.0 | 744.0 | 16.75× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 12,537.5 | 748.0 | 16.76× faster |
| unique | 1,024 elements | 10,094.2 | 599.8 | 16.83× faster |
| nanmax | 3 elements, finite/NaN | 2,353.1 | 139.3 | 16.89× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 61,967.1 | 3,665.7 | 16.90× faster |
| mean function: out | 512 × 4 × 3, float64 | 61,844.5 | 3,657.3 | 16.91× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 4,215.0 | 249.0 | 16.93× faster |
| Output reuse: std | 8 × 3, float64 | 10,358.7 | 610.5 | 16.97× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 62,058.0 | 3,622.9 | 17.13× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 4,136.5 | 241.0 | 17.16× faster |
| unique: return counts | 8 elements | 8,841.8 | 510.0 | 17.34× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 12,729.5 | 729.0 | 17.46× faster |
| nanmin | 3 elements, finite/NaN | 2,357.3 | 134.4 | 17.54× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 12,902.5 | 734.0 | 17.58× faster |
| Arguments: unique equal nan | 8 elements | 8,363.2 | 469.5 | 17.81× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,773.5 | 313.5 | 18.42× faster |
| linspace: array endpoints, axis=1 | 8 samples | 14,407.2 | 779.2 | 18.49× faster |
| Output reuse: nansum | 8 × 3, float64 | 4,840.9 | 261.3 | 18.53× faster |
| sum function: out | 512 × 4 × 3, float64 | 59,751.1 | 3,113.2 | 19.19× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 10,503.5 | 539.0 | 19.49× faster |
| Arguments: var ddof | 8 × 3, float64 | 10,151.9 | 501.1 | 20.26× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 24,267.0 | 1,184.0 | 20.50× faster |
| Array protocol: contains | 3 int64 elements | 1,392.6 | 66.5 | 20.94× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 24,996.0 | 1,185.5 | 21.08× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 10,654.0 | 503.5 | 21.16× faster |
| Arguments: var correction | 8 × 3, float64 | 9,852.2 | 457.2 | 21.55× faster |
| unique: return index, return counts, return inverse | 8 elements | 17,978.9 | 814.5 | 22.07× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 11,623.0 | 526.5 | 22.08× faster |
| Arguments: std ddof | 8 × 3, float64 | 10,681.0 | 475.0 | 22.49× faster |
| Arguments: unique options | 8 elements | 17,359.2 | 758.8 | 22.88× faster |
| in-place mod | 1,024 elements | 9,118.0 | 397.0 | 22.97× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 11,307.5 | 476.5 | 23.73× faster |
| Arguments: var dtype | 8 × 3, float64 | 9,925.7 | 409.3 | 24.25× faster |
| Arguments: std correction | 8 × 3, float64 | 10,577.8 | 429.1 | 24.65× faster |
| Arguments: std dtype | 8 × 3, float64 | 10,537.2 | 424.8 | 24.81× faster |
| isclose | 3 elements | 13,238.0 | 523.9 | 25.27× faster |
| unique | 3 elements | 7,241.0 | 282.1 | 25.67× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 12,601.5 | 489.0 | 25.77× faster |
| unique with inverse indices | 8 elements, int64, reversed | 12,860.0 | 489.0 | 26.30× faster |
| sum method: out | 512 × 4 × 3, float64 | 57,364.7 | 2,170.2 | 26.43× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 57,910.9 | 2,163.0 | 26.77× faster |
| unique with inverse indices | 8 elements, float64, reversed | 14,190.5 | 505.5 | 28.07× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 60,162.5 | 2,112.5 | 28.48× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 14,060.0 | 489.5 | 28.72× faster |
| allclose | 3 elements | 15,051.5 | 349.3 | 43.09× faster |
| std | 3 elements | 9,372.4 | 202.4 | 46.31× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 41,639.4 | 897.7 | 46.38× faster |
| unique: axis=0, return index | 8 × 2 | 32,313.2 | 655.6 | 49.29× faster |
| unique: axis=0, return counts | 8 × 2 | 38,737.6 | 726.0 | 53.36× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 51,196.0 | 914.7 | 55.97× faster |
| var | 3 elements | 8,655.5 | 154.6 | 55.99× faster |
| 3D vector cross product | pre-existing rows | 14,561.1 | 127.7 | 114.03× faster |
| cross | 3 elements | 14,787.4 | 127.6 | 115.89× faster |
| Array protocol: repr | 3 int64 elements | 19,042.1 | 102.9 | 185.05× faster |
| coplanar | 4 points | 20,421.5 | 67.9 | 300.76× faster |
| coplanar | 1,024 points | 1,152,611.2 | 2,324.6 | 495.83× faster |

**Inputs:** `rows` uses pre-existing vectors. `existing` uses a pre-existing
array row with a tuple; `indexed` includes retrieving that row during the
operation. Tuple left/right identifies its operand position.

Small-array cases use three elements; larger cases use 1,024 elements
(or the listed matrix or point dimensions). The 2D NumPy cross product
uses its scalar formula. NumPy distance, squared distance, squared length,
and normalization use equivalent expressions, not built-in functions.
Supplemental cases use medians of five 200-call timeit batches;
shape cases reorder or remove axes; sorts use non-monotonic input.
2D layout, reduction, masked-output, reflected-operator, assignment,
and CAD-style cases use 20 single-call benchmark rounds. The 2D
finite-domain sqrt cases instead use 20 rounds of 1,000 calls. Assignment
New option cases use 20 rounds of 10 calls, with inputs and output buffers
prepared outside timing; labels identify the options being exercised.
Protocol pickle rows time dumps; unpickle rows time loads of a prepared payload.
Argument cases use sizes 8 and 512 and 20 rounds of 10 calls; fixture
preparation is outside timing. fromiter includes a fresh iterator per call.
destination copies are prepared outside timing; some operations include
view creation. Short operations can be sensitive to timer resolution.
The added integer operator and function cases are marked `int64`; the original
`add`, `subtract`, and `multiply` cases use float64 inputs. Existing
bitwise, shift, `operator.floordiv`, and `operator.divmod` cases use int64.
`fromiter` includes iterator creation. Random streams differ between libraries.
`tolistoftuples` compares with `struct.iter_unpack` directly on NumPy's
contiguous buffer, using three float64 or int64 values per row.
`nvarray` construction is compared with NumPy `zeros`. The tested `empty` arrays
are uninitialized in both libraries. The NumPy coplanarity expression
and nvarray use an absolute tolerance of `1e-12`.
Tests use ordinary nonzero inputs; edge-case behavior can differ. Timings
include benchmark invocation overhead and vary between runs.
