# nvarray full benchmark (x86_64, linux)

**2026-12-16 08:52 MST** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1991/1997**
Median nvarray vs NumPy: **3.41× faster** · Average nvarray vs NumPy: **5.52× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| asarray **NumPy wins** | 3 elements | 82.0 | 86.6 | 1.06× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 83.9 | 88.2 | 1.05× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 84.1 | 87.2 | 1.04× slower |
| asarray **NumPy wins** | 1,024 elements | 82.7 | 85.7 | 1.04× slower |
| Array protocol: len **NumPy wins** | 3 int64 elements | 47.1 | 47.2 | 1.00× slower |
| Array protocol: len **NumPy wins** | 1,024 int64 elements | 47.3 | 47.4 | 1.00× slower |
| Output reuse: power | 512 × 3, float64 | 25,178.9 | 24,926.4 | 1.01× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 63,048.7 | 60,316.4 | 1.05× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 70,401.7 | 66,756.8 | 1.05× faster |
| Array method: tobytes | 1,024 elements | 211.8 | 200.3 | 1.06× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 22,840.5 | 21,518.7 | 1.06× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 140.0 | 131.7 | 1.06× faster |
| Array method: tolist | 1,024 elements | 14,071.2 | 13,017.4 | 1.08× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 2,716.7 | 2,490.1 | 1.09× faster |
| divmod | 1,024 elements | 10,229.3 | 9,268.5 | 1.10× faster |
| Arguments: asarray copy | 512 × 3, float64 | 136.6 | 122.2 | 1.12× faster |
| Arguments: array copy | 8 × 3, float64 | 138.7 | 122.9 | 1.13× faster |
| Arguments: asarray copy | 8 × 3, float64 | 136.5 | 120.4 | 1.13× faster |
| Array method: transpose | 3 elements | 236.2 | 207.4 | 1.14× faster |
| Arguments: array copy | 512 × 3, float64 | 139.0 | 121.9 | 1.14× faster |
| Array method: tolist.rows | 3 × 3 float64 | 176.4 | 154.6 | 1.14× faster |
| Array method: tolist | 3 elements | 130.4 | 114.0 | 1.14× faster |
| Array protocol: reversed | 3 int64 elements | 287.1 | 248.7 | 1.15× faster |
| Array method: reshape | 1,024 elements | 207.3 | 179.3 | 1.16× faster |
| Array method: transpose | 1,024 elements | 237.7 | 205.0 | 1.16× faster |
| Array method: tobytes | 3 elements | 107.0 | 87.1 | 1.23× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 3,058.5 | 2,487.9 | 1.23× faster |
| Output reuse: sqrt | 512 × 3, float64 | 1,591.3 | 1,282.5 | 1.24× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 65,275.5 | 51,600.8 | 1.27× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 59,210.4 | 45,900.0 | 1.29× faster |
| Array method: reshape | 3 elements | 207.3 | 159.4 | 1.30× faster |
| Output reuse: degrees | 8 × 3, float64 | 401.4 | 306.2 | 1.31× faster |
| square | 3 elements | 371.3 | 281.7 | 1.32× faster |
| Arguments: astype copy | 512 × 3, float64 | 156.3 | 116.4 | 1.34× faster |
| Output reuse: square | 8 × 3, float64 | 388.2 | 288.1 | 1.35× faster |
| vector norm: ord=3, axis=0 | 512 elements | 13,096.7 | 9,714.0 | 1.35× faster |
| isfinite | 1,024 elements | 600.7 | 442.7 | 1.36× faster |
| sqrt | 1,024 elements | 1,167.7 | 860.1 | 1.36× faster |
| Arguments: astype copy | 8 × 3, float64 | 159.1 | 116.5 | 1.37× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 13,127.9 | 9,601.6 | 1.37× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 964.0 | 702.0 | 1.37× faster |
| Output reuse: floor | 512 × 3, float64 | 770.0 | 560.3 | 1.37× faster |
| Output reuse: trunc | 8 × 3, float64 | 397.5 | 287.4 | 1.38× faster |
| Output reuse: ceil | 512 × 3, float64 | 779.7 | 560.8 | 1.39× faster |
| Arguments: bincount weights | 512 elements | 1,034.0 | 740.9 | 1.40× faster |
| Array method: ravel | 3 elements | 138.8 | 99.0 | 1.40× faster |
| Array method: ravel | 1,024 elements | 138.9 | 98.9 | 1.40× faster |
| Output reuse: divide | 512 × 3, float64 | 1,488.8 | 1,047.3 | 1.42× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,674.5 | 1,176.0 | 1.42× faster |
| Output reuse: sinh | 8 × 3, float64 | 711.5 | 498.3 | 1.43× faster |
| Output reuse: abs | 512 × 3, float64 | 760.4 | 529.5 | 1.44× faster |
| ceil | 1,024 elements | 616.7 | 424.9 | 1.45× faster |
| Arguments: stack axis | 512 × 3, float64 | 5,511.1 | 3,762.5 | 1.46× faster |
| float64 | scalar 3 | 132.3 | 90.1 | 1.47× faster |
| Output reuse: arccos | 8 × 3, float64 | 535.7 | 364.8 | 1.47× faster |
| Output reuse: cos | 8 × 3, float64 | 535.9 | 362.2 | 1.48× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,294.5 | 867.0 | 1.49× faster |
| floor | 1,024 elements | 631.6 | 422.5 | 1.49× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 989.0 | 661.5 | 1.50× faster |
| float64 | scalar 1,024 | 135.7 | 90.6 | 1.50× faster |
| sqrt out | 512 elements | 785.2 | 524.1 | 1.50× faster |
| Output reuse: divmod | 8 × 3, float64 | 1,313.3 | 875.6 | 1.50× faster |
| subtract | 1,024 elements | 792.6 | 528.4 | 1.50× faster |
| iterable | 1,024 elements | 125.5 | 83.0 | 1.51× faster |
| integer true divide | 1,024 elements, int64 | 2,369.5 | 1,565.2 | 1.51× faster |
| iterable | 3 elements | 127.2 | 83.6 | 1.52× faster |
| Output reuse: tan | 8 × 3, float64 | 550.8 | 362.0 | 1.52× faster |
| zeros | 1,024 elements | 285.3 | 187.5 | 1.52× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,425.0 | 929.0 | 1.53× faster |
| divide | 1,024 elements | 956.3 | 620.4 | 1.54× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 1,016.0 | 659.0 | 1.54× faster |
| true divide | 1,024 elements | 957.1 | 620.7 | 1.54× faster |
| integer negative | 1,024 elements, int64 | 529.3 | 343.0 | 1.54× faster |
| Output reuse: floor divide | 8 × 3, float64 | 858.5 | 556.1 | 1.54× faster |
| indices | 32 × 32 | 3,197.6 | 2,064.9 | 1.55× faster |
| integer divide | 1,024 elements, int64 | 2,423.5 | 1,564.6 | 1.55× faster |
| Output reuse: power | 8 × 3, float64 | 1,056.2 | 681.3 | 1.55× faster |
| Output reuse: isinf | 512 × 3, float64 | 670.3 | 430.2 | 1.56× faster |
| Output reuse: sin | 8 × 3, float64 | 552.6 | 354.2 | 1.56× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 1,148.5 | 733.0 | 1.57× faster |
| Output reuse: subtract | 512 × 3, float64 | 1,050.7 | 668.8 | 1.57× faster |
| zeros | 3 elements | 169.8 | 107.3 | 1.58× faster |
| normalize | 1,024 elements | 2,724.7 | 1,720.6 | 1.58× faster |
| integer operator.true divide | 1,024 elements, int64 | 2,447.8 | 1,540.0 | 1.59× faster |
| multiply | 3 elements | 369.6 | 232.4 | 1.59× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 861.5 | 540.6 | 1.59× faster |
| trunc | 1,024 elements | 633.8 | 396.2 | 1.60× faster |
| Arguments: empty like shape | 8 × 3, float64 | 389.1 | 240.8 | 1.62× faster |
| add | 3 elements | 369.9 | 228.2 | 1.62× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 1,878.0 | 1,150.5 | 1.63× faster |
| nvarray | 3 elements | 170.6 | 104.4 | 1.63× faster |
| log | 1,024 elements | 6,051.6 | 3,693.6 | 1.64× faster |
| integer maximum | 1,024 elements, int64 | 653.1 | 398.0 | 1.64× faster |
| empty | 3 elements | 168.2 | 102.4 | 1.64× faster |
| less equal | 1,024 elements | 567.9 | 345.5 | 1.64× faster |
| integer operator.subtract | 1,024 elements, int64 | 735.4 | 447.1 | 1.64× faster |
| Output reuse: log | 8 × 3, float64 | 511.2 | 309.2 | 1.65× faster |
| equal | 1,024 elements | 574.9 | 344.7 | 1.67× faster |
| in-place floor divide | 1,024 elements | 2,104.0 | 1,259.5 | 1.67× faster |
| Output reuse: log | 512 × 3, float64 | 8,846.7 | 5,274.9 | 1.68× faster |
| Output reuse: remainder | 8 × 3, float64 | 830.7 | 494.6 | 1.68× faster |
| Array protocol: unpickle | 1,024 int64 elements | 3,470.3 | 2,052.6 | 1.69× faster |
| ndim | 3 elements | 181.1 | 106.9 | 1.69× faster |
| ndim | 1,024 elements | 180.5 | 106.3 | 1.70× faster |
| not equal | 1,024 elements | 556.2 | 327.5 | 1.70× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 1,292.7 | 761.1 | 1.70× faster |
| Output reuse: isfinite | 512 × 3, float64 | 732.8 | 431.0 | 1.70× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 17,244.5 | 10,124.5 | 1.70× faster |
| random.rand | 1,024 elements | 6,222.3 | 3,644.7 | 1.71× faster |
| Output reuse: exp | 8 × 3, float64 | 509.4 | 297.5 | 1.71× faster |
| Output reuse: trunc | 512 × 3, float64 | 775.7 | 451.6 | 1.72× faster |
| Array method: astype | 1,024 elements | 802.2 | 465.6 | 1.72× faster |
| Output reuse: right shift | 512 × 3, int64 | 1,198.0 | 695.3 | 1.72× faster |
| Arguments: take clip | 512 × 3, float64 | 2,507.9 | 1,451.5 | 1.73× faster |
| Arguments: astype dtype | 512 × 3, float64 | 1,122.9 | 649.1 | 1.73× faster |
| empty like | 3 elements | 279.9 | 161.6 | 1.73× faster |
| sinh | 3 elements | 395.7 | 228.0 | 1.74× faster |
| exp | 1,024 elements | 6,053.3 | 3,485.4 | 1.74× faster |
| greater equal | 1,024 elements | 556.4 | 318.1 | 1.75× faster |
| subtract | 3 elements | 368.1 | 208.9 | 1.76× faster |
| Output reuse: exp | 512 × 3, float64 | 8,718.7 | 4,943.7 | 1.76× faster |
| Arguments: round decimals | 8 × 3, float64 | 2,303.6 | 1,304.2 | 1.77× faster |
| less | 1,024 elements | 653.2 | 368.7 | 1.77× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 16,980.0 | 9,582.5 | 1.77× faster |
| Arguments: stack dtype | 512 × 3, float64 | 3,845.5 | 2,163.1 | 1.78× faster |
| size | 1,024 elements | 219.1 | 123.0 | 1.78× faster |
| concatenate | 1,024 elements | 1,004.7 | 562.5 | 1.79× faster |
| size | 3 elements | 219.4 | 122.8 | 1.79× faster |
| Array method: min | 1,024 elements | 737.9 | 412.9 | 1.79× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 377.3 | 210.7 | 1.79× faster |
| Output reuse: negative | 512 × 3, float64 | 738.9 | 411.5 | 1.80× faster |
| vector norm: ord=2, axis=0 | 512 elements | 2,427.2 | 1,348.5 | 1.80× faster |
| frombuffer.writable | 1,024 elements | 236.9 | 131.4 | 1.80× faster |
| Output reuse: clip | 512 × 3, float64 | 2,614.0 | 1,444.5 | 1.81× faster |
| empty | 1,024 elements | 218.4 | 120.6 | 1.81× faster |
| frombuffer.writable | 3 elements | 239.2 | 132.0 | 1.81× faster |
| Output reuse: signbit | 512 × 3, float64 | 607.6 | 335.2 | 1.81× faster |
| fromiter | 3 elements | 535.1 | 295.2 | 1.81× faster |
| fabs | 3 elements | 366.0 | 201.8 | 1.81× faster |
| Output reuse: add | 512 × 3, float64 | 1,035.5 | 570.9 | 1.81× faster |
| arctan2 | 3 elements | 401.9 | 221.0 | 1.82× faster |
| greater | 1,024 elements | 580.3 | 318.9 | 1.82× faster |
| arcsinh | 3 elements | 414.5 | 226.8 | 1.83× faster |
| log10 | 3 elements | 382.2 | 209.1 | 1.83× faster |
| expm1 | 3 elements | 375.9 | 205.2 | 1.83× faster |
| integer subtract | 1,024 elements, int64 | 683.2 | 372.7 | 1.83× faster |
| integer operator.negative | 1,024 elements, int64 | 590.8 | 320.6 | 1.84× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 3,916.5 | 2,123.5 | 1.84× faster |
| log1p | 3 elements | 382.2 | 207.1 | 1.85× faster |
| log2 | 3 elements | 376.5 | 204.0 | 1.85× faster |
| where | 1,024 elements | 1,716.1 | 929.1 | 1.85× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,687.5 | 912.0 | 1.85× faster |
| 3D vector addition | pre-existing rows | 399.8 | 215.6 | 1.85× faster |
| log | 3 elements | 374.5 | 201.9 | 1.85× faster |
| isinf | 1,024 elements | 590.2 | 318.0 | 1.86× faster |
| integer add | 1,024 elements, int64 | 698.0 | 375.9 | 1.86× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 919.5 | 494.0 | 1.86× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 1,695.0 | 909.5 | 1.86× faster |
| 2D vector addition | pre-existing rows | 399.4 | 214.3 | 1.86× faster |
| Array protocol: pickle | 1,024 int64 elements | 4,611.8 | 2,473.8 | 1.86× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 992.0 | 532.0 | 1.86× faster |
| Output reuse: arcsin | 8 × 3, float64 | 533.9 | 285.6 | 1.87× faster |
| Output reuse: arctan | 8 × 3, float64 | 523.6 | 278.8 | 1.88× faster |
| Output reuse: multiply | 512 × 3, float64 | 1,047.2 | 556.4 | 1.88× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,366.0 | 725.0 | 1.88× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 17,461.5 | 9,255.0 | 1.89× faster |
| rint | 1,024 elements | 630.9 | 333.7 | 1.89× faster |
| arctan | 3 elements | 373.4 | 197.4 | 1.89× faster |
| Array method: max | 1,024 elements | 755.6 | 399.1 | 1.89× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 2,243.5 | 1,181.5 | 1.90× faster |
| exp | 3 elements | 372.8 | 196.3 | 1.90× faster |
| signbit | 1,024 elements | 535.8 | 281.8 | 1.90× faster |
| negative | 1,024 elements | 572.0 | 300.6 | 1.90× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 551.1 | 289.2 | 1.91× faster |
| Output reuse: log1p | 8 × 3, float64 | 568.2 | 297.7 | 1.91× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,573.5 | 824.0 | 1.91× faster |
| array | 3 elements | 357.7 | 186.8 | 1.91× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,316.0 | 686.5 | 1.92× faster |
| integer operator.add | 1,024 elements, int64 | 741.0 | 386.5 | 1.92× faster |
| arcsin | 3 elements | 374.1 | 195.0 | 1.92× faster |
| Array protocol: unpickle | 3 int64 elements | 2,979.3 | 1,552.6 | 1.92× faster |
| Output reuse: log2 | 8 × 3, float64 | 546.8 | 284.9 | 1.92× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,581.5 | 824.0 | 1.92× faster |
| rint | 3 elements | 359.6 | 187.1 | 1.92× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 934.0 | 485.5 | 1.92× faster |
| Output reuse: rint | 512 × 3, float64 | 750.2 | 389.2 | 1.93× faster |
| fmin | 1,024 elements | 741.1 | 383.4 | 1.93× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,354.5 | 700.5 | 1.93× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 526.7 | 271.7 | 1.94× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 3,917.5 | 2,019.5 | 1.94× faster |
| 3D vector component-wise multiplication | pre-existing rows | 399.8 | 205.9 | 1.94× faster |
| logical xor | 3 elements | 370.4 | 190.7 | 1.94× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,509.5 | 777.0 | 1.94× faster |
| squeeze | 1 × 16 × 64 | 289.2 | 148.7 | 1.94× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 792.9 | 407.5 | 1.95× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,122.5 | 2,627.5 | 1.95× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 2,347.0 | 1,202.5 | 1.95× faster |
| 2D vector component-wise multiplication | pre-existing rows | 399.3 | 204.5 | 1.95× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,620.0 | 827.0 | 1.96× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,782.5 | 909.0 | 1.96× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 26,325.0 | 13,422.3 | 1.96× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 2,316.7 | 1,178.9 | 1.97× faster |
| Arguments: transpose axes | 8 × 3, float64 | 465.8 | 236.9 | 1.97× faster |
| Arguments: empty like shape | 512 × 3, float64 | 474.2 | 240.9 | 1.97× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 26,376.1 | 13,396.8 | 1.97× faster |
| Array method: copy | 3 elements | 257.2 | 130.6 | 1.97× faster |
| 3D vector subtraction | pre-existing rows | 396.8 | 201.1 | 1.97× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,598.5 | 810.0 | 1.97× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 26,910.7 | 13,620.0 | 1.98× faster |
| nvarray | 1,024 elements | 328.8 | 166.4 | 1.98× faster |
| logical or | 3 elements | 374.1 | 189.2 | 1.98× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 1,496.6 | 756.7 | 1.98× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 991.0 | 500.2 | 1.98× faster |
| Output reuse: expm1 | 8 × 3, float64 | 554.7 | 279.8 | 1.98× faster |
| 2D vector subtraction | pre-existing rows | 396.8 | 200.0 | 1.98× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 4,021.5 | 2,024.5 | 1.99× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 4,070.5 | 2,048.5 | 1.99× faster |
| Array method: flatten | 3 elements | 263.1 | 132.2 | 1.99× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,548.5 | 778.0 | 1.99× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 1,791.0 | 899.5 | 1.99× faster |
| abs | 1,024 elements | 597.9 | 300.2 | 1.99× faster |
| integer less | 1,024 elements, int64 | 667.5 | 333.6 | 2.00× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 3,994.5 | 1,993.5 | 2.00× faster |
| integer greater | 1,024 elements, int64 | 664.1 | 331.3 | 2.00× faster |
| interp.periodic | 1,024 elements | 38,249.8 | 18,989.1 | 2.01× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 5,234.0 | 2,594.5 | 2.02× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,531.5 | 758.5 | 2.02× faster |
| integer multiply | 3 elements, int64 | 363.3 | 179.9 | 2.02× faster |
| integer less equal | 1,024 elements, int64 | 670.0 | 331.6 | 2.02× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 2,387.5 | 1,181.5 | 2.02× faster |
| empty like | 1,024 elements | 322.4 | 159.4 | 2.02× faster |
| radians | 3 elements | 329.6 | 162.9 | 2.02× faster |
| sin out | 8 elements | 434.5 | 214.7 | 2.02× faster |
| deg2rad | 3 elements | 329.5 | 162.6 | 2.03× faster |
| column stack | 1,024 elements | 2,690.0 | 1,324.8 | 2.03× faster |
| integer add | 3 elements, int64 | 379.7 | 186.7 | 2.03× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,180.5 | 2,051.0 | 2.04× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,393.0 | 682.5 | 2.04× faster |
| integer mod | 3 elements, int64 | 384.9 | 188.5 | 2.04× faster |
| integer remainder | 3 elements, int64 | 384.9 | 188.5 | 2.04× faster |
| integer divmod | 3 elements, int64 | 929.1 | 454.9 | 2.04× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,227.0 | 2,068.5 | 2.04× faster |
| Output reuse: greater equal | 512 × 3, float64 | 823.5 | 402.9 | 2.04× faster |
| frombuffer | 3 elements | 251.4 | 122.7 | 2.05× faster |
| integer multiply | 1,024 elements, int64 | 769.9 | 375.0 | 2.05× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 9,281.0 | 4,516.0 | 2.06× faster |
| frombuffer | 1,024 elements | 249.1 | 121.2 | 2.06× faster |
| Output reuse: greater | 512 × 3, float64 | 822.3 | 399.9 | 2.06× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,584.5 | 770.5 | 2.06× faster |
| integer floor divide | 3 elements, int64 | 385.0 | 187.1 | 2.06× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,574.0 | 764.5 | 2.06× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 5,423.0 | 2,632.5 | 2.06× faster |
| cumprod | 1,024 elements | 5,218.1 | 2,532.8 | 2.06× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 9,047.0 | 4,389.0 | 2.06× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,225.0 | 2,046.5 | 2.06× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 1,024.0 | 496.0 | 2.06× faster |
| integer greater equal | 1,024 elements, int64 | 683.8 | 330.1 | 2.07× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,560.0 | 753.0 | 2.07× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 1,033.0 | 498.0 | 2.07× faster |
| absolute | 1,024 elements | 622.0 | 299.6 | 2.08× faster |
| fmin.different | 1,024 elements | 684.2 | 328.6 | 2.08× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 1,445.9 | 693.9 | 2.08× faster |
| hypot | 3 elements | 376.6 | 180.6 | 2.09× faster |
| right shift | 3 elements | 363.1 | 174.0 | 2.09× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,595.0 | 764.0 | 2.09× faster |
| Array method: copy | 1,024 elements | 435.7 | 208.3 | 2.09× faster |
| integer subtract | 3 elements, int64 | 362.3 | 173.2 | 2.09× faster |
| Output reuse: log10 | 8 × 3, float64 | 599.7 | 286.6 | 2.09× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,289.0 | 2,047.0 | 2.10× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,404.5 | 1,621.0 | 2.10× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 3,424.5 | 1,629.5 | 2.10× faster |
| random.uniform | 1,024 elements | 7,905.0 | 3,759.2 | 2.10× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 760.0 | 2.11× faster |
| Output reuse: radians | 8 × 3, float64 | 407.4 | 193.5 | 2.11× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,586.0 | 753.0 | 2.11× faster |
| operator.divmod | 3 elements | 1,000.9 | 474.0 | 2.11× faster |
| Output reuse: square | 512 × 3, float64 | 769.4 | 363.8 | 2.11× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 3,495.5 | 1,650.5 | 2.12× faster |
| copy | 3 elements | 429.6 | 202.2 | 2.12× faster |
| where(condition): 1d | 8 elements | 373.9 | 175.8 | 2.13× faster |
| integer operator.less | 1,024 elements, int64 | 699.3 | 328.7 | 2.13× faster |
| integer operator.greater | 1,024 elements, int64 | 699.7 | 328.6 | 2.13× faster |
| copysign | 3 elements | 397.4 | 186.6 | 2.13× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 4,479.6 | 2,100.4 | 2.13× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 2,124.0 | 995.0 | 2.13× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,252.0 | 586.5 | 2.13× faster |
| integer pow | 3 elements, int64 | 365.5 | 171.1 | 2.14× faster |
| integer power | 3 elements, int64 | 365.3 | 171.0 | 2.14× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 1,078.0 | 504.5 | 2.14× faster |
| rad2deg | 3 elements | 329.1 | 154.0 | 2.14× faster |
| Arguments: astype dtype | 8 × 3, float64 | 371.9 | 173.9 | 2.14× faster |
| integer operator.less equal | 1,024 elements, int64 | 700.0 | 327.2 | 2.14× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,535.0 | 717.5 | 2.14× faster |
| pow | 1,024 elements | 16,709.3 | 7,802.6 | 2.14× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 1,091.1 | 509.1 | 2.14× faster |
| integer operator.greater equal | 1,024 elements, int64 | 700.8 | 326.5 | 2.15× faster |
| degrees | 3 elements | 330.4 | 153.9 | 2.15× faster |
| power | 1,024 elements | 16,719.9 | 7,784.3 | 2.15× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 4,112.5 | 1,910.0 | 2.15× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 1,428.4 | 663.2 | 2.15× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,340.0 | 1,549.0 | 2.16× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,023.3 | 474.3 | 2.16× faster |
| Arguments: fromiter count | 8 Python integers | 786.3 | 364.3 | 2.16× faster |
| Output reuse: divide | 8 × 3, float64 | 655.3 | 303.6 | 2.16× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,220.0 | 565.0 | 2.16× faster |
| Array method: all | 1,024 elements | 1,469.1 | 680.3 | 2.16× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 459.9 | 212.9 | 2.16× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,709.0 | 790.5 | 2.16× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,940.4 | 896.9 | 2.16× faster |
| square | 1,024 elements | 627.8 | 290.1 | 2.16× faster |
| concatenate | 3 elements | 575.8 | 265.9 | 2.17× faster |
| Arguments: interp period | 512 elements | 17,370.7 | 7,999.9 | 2.17× faster |
| where(condition): 1d | 512 elements | 1,452.9 | 668.4 | 2.17× faster |
| Arguments: bincount weights | 8 elements | 520.1 | 239.2 | 2.17× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 461.0 | 212.0 | 2.17× faster |
| Output reuse: concatenate | 8 × 3, float64 | 826.7 | 380.1 | 2.17× faster |
| floor divide | 1,024 elements | 8,986.6 | 4,131.0 | 2.18× faster |
| integer equal | 1,024 elements, int64 | 599.4 | 275.4 | 2.18× faster |
| left shift | 3 elements | 374.7 | 171.4 | 2.19× faster |
| Arguments: transpose axes | 512 × 3, float64 | 479.3 | 218.7 | 2.19× faster |
| arcsinh | 1,024 elements | 17,007.7 | 7,756.8 | 2.19× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,467.5 | 669.0 | 2.19× faster |
| argmax | 1,024 elements | 1,121.7 | 510.4 | 2.20× faster |
| Arguments: tobytes order | 512 × 3, float64 | 1,058.5 | 481.2 | 2.20× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,705.0 | 775.0 | 2.20× faster |
| Output reuse: invert | 512 × 3, int64 | 655.2 | 297.3 | 2.20× faster |
| fmax | 1,024 elements | 778.7 | 352.9 | 2.21× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,277.0 | 1,481.0 | 2.21× faster |
| bitwise xor | 3 elements | 364.1 | 164.5 | 2.21× faster |
| bitwise and | 3 elements | 363.3 | 164.0 | 2.22× faster |
| searchsorted | 1,024 elements | 13,670.3 | 6,165.7 | 2.22× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,385.5 | 1,526.5 | 2.22× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,798.5 | 2,614.5 | 2.22× faster |
| Output reuse: add | 8 × 3, float64 | 662.6 | 298.0 | 2.22× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,683.5 | 757.0 | 2.22× faster |
| Array method: astype | 3 elements | 324.7 | 145.9 | 2.23× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 50,154.5 | 22,531.5 | 2.23× faster |
| bitwise or | 3 elements | 364.2 | 163.4 | 2.23× faster |
| floor | 3 elements | 338.6 | 151.9 | 2.23× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 4,279.5 | 1,917.5 | 2.23× faster |
| Array protocol: pickle | 3 int64 elements | 4,144.9 | 1,855.3 | 2.23× faster |
| ceil | 3 elements | 338.6 | 151.4 | 2.24× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 1,067.0 | 476.0 | 2.24× faster |
| Output reuse: concatenate | 512 × 3, float64 | 5,518.8 | 2,461.5 | 2.24× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,225.0 | 1,437.5 | 2.24× faster |
| add | 1,024 elements | 717.1 | 318.5 | 2.25× faster |
| integer operator.remainder | 3 elements, int64 | 406.3 | 180.2 | 2.25× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 3,448.0 | 1,528.0 | 2.26× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 684.0 | 303.0 | 2.26× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,223.0 | 541.0 | 2.26× faster |
| Output reuse: not equal | 512 × 3, float64 | 819.2 | 361.9 | 2.26× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 51,232.0 | 22,589.0 | 2.27× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,307.0 | 576.0 | 2.27× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 3,452.5 | 1,521.5 | 2.27× faster |
| reshape | 1,024 elements | 633.9 | 278.1 | 2.28× faster |
| signbit | 3 elements | 364.8 | 160.0 | 2.28× faster |
| integer not equal | 1,024 elements, int64 | 624.2 | 273.7 | 2.28× faster |
| Output reuse: subtract | 8 × 3, float64 | 663.9 | 291.0 | 2.28× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,973.0 | 2,614.5 | 2.28× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,901.5 | 832.0 | 2.29× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 692.3 | 302.5 | 2.29× faster |
| Output reuse: less equal | 512 × 3, float64 | 822.5 | 359.2 | 2.29× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 18,010.0 | 7,844.0 | 2.30× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 4,155.0 | 1,808.5 | 2.30× faster |
| Output reuse: multiply | 8 × 3, float64 | 664.1 | 289.0 | 2.30× faster |
| integer operator.multiply | 3 elements, int64 | 392.1 | 170.3 | 2.30× faster |
| Output reuse: equal | 512 × 3, float64 | 825.6 | 358.3 | 2.30× faster |
| integer abs | 1,024 elements, int64 | 614.1 | 266.5 | 2.30× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,506.0 | 1,521.0 | 2.31× faster |
| Output reuse: less | 512 × 3, float64 | 824.0 | 356.9 | 2.31× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,483.0 | 1,507.0 | 2.31× faster |
| copysign | 1,024 elements | 1,251.0 | 540.2 | 2.32× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 4,055.0 | 1,747.0 | 2.32× faster |
| Output reuse: isnan | 512 × 3, float64 | 634.7 | 273.3 | 2.32× faster |
| 3D vector component-wise division | pre-existing rows | 386.5 | 166.4 | 2.32× faster |
| Arguments: take wrap | 512 × 3, float64 | 3,335.4 | 1,435.3 | 2.32× faster |
| transpose | 16 × 64 | 365.7 | 157.1 | 2.33× faster |
| integer operator.multiply | 1,024 elements, int64 | 844.7 | 362.8 | 2.33× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,307.5 | 561.5 | 2.33× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 26,536.0 | 11,367.8 | 2.33× faster |
| sin | 3 elements | 342.6 | 146.2 | 2.34× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 459.5 | 196.0 | 2.34× faster |
| integer operator.equal | 1,024 elements, int64 | 634.8 | 270.3 | 2.35× faster |
| Output reuse: logical not | 8 × 3, float64 | 416.1 | 177.1 | 2.35× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,992.5 | 1,272.5 | 2.35× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,522.0 | 647.0 | 2.35× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 4,125.5 | 1,753.0 | 2.35× faster |
| copy | 1,024 elements | 653.6 | 277.4 | 2.36× faster |
| Array method: flatten | 1,024 elements | 455.1 | 193.1 | 2.36× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,389.0 | 589.0 | 2.36× faster |
| 2D vector component-wise division | pre-existing rows | 386.0 | 163.6 | 2.36× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 4,633.0 | 1,962.5 | 2.36× faster |
| logical and | 3 elements | 373.6 | 158.2 | 2.36× faster |
| bincount | 3 elements | 354.1 | 149.9 | 2.36× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,383.5 | 1,432.0 | 2.36× faster |
| divmod | 3 elements | 930.5 | 392.7 | 2.37× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,313.0 | 554.0 | 2.37× faster |
| sqrt out | 8 elements | 379.6 | 160.1 | 2.37× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,327.0 | 559.0 | 2.37× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,335.0 | 561.5 | 2.38× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,329.5 | 558.5 | 2.38× faster |
| arccos | 3 elements | 337.4 | 141.7 | 2.38× faster |
| integer operator.add | 3 elements, int64 | 412.4 | 173.1 | 2.38× faster |
| integer operator.subtract | 3 elements, int64 | 392.8 | 164.8 | 2.38× faster |
| atleast 2d | 1,024 elements | 467.1 | 195.8 | 2.39× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,323.5 | 554.5 | 2.39× faster |
| isfinite | 3 elements | 377.9 | 158.2 | 2.39× faster |
| integer greater equal | 3 elements, int64 | 368.7 | 154.3 | 2.39× faster |
| bitwise xor | 1,024 elements | 701.1 | 293.3 | 2.39× faster |
| operator.right shift | 3 elements | 392.9 | 164.3 | 2.39× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 4,733.0 | 1,979.0 | 2.39× faster |
| atleast 1d | 1,024 elements | 242.8 | 101.5 | 2.39× faster |
| atleast 2d | 3 elements | 467.0 | 195.1 | 2.39× faster |
| transpose | 1 × 3 | 359.5 | 150.1 | 2.40× faster |
| integer not equal | 3 elements, int64 | 366.0 | 152.8 | 2.40× faster |
| bitwise or | 1,024 elements | 700.0 | 291.9 | 2.40× faster |
| trunc | 3 elements | 375.1 | 156.4 | 2.40× faster |
| nonzero | 3 elements | 508.7 | 212.1 | 2.40× faster |
| fmin | 3 elements | 429.9 | 179.1 | 2.40× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 472.0 | 196.5 | 2.40× faster |
| integer less equal | 3 elements, int64 | 366.6 | 152.6 | 2.40× faster |
| isnan | 3 elements | 379.0 | 157.7 | 2.40× faster |
| isnan | 1,024 elements | 569.5 | 236.9 | 2.40× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 470.0 | 195.5 | 2.40× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,308.5 | 544.0 | 2.41× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,353.0 | 562.5 | 2.41× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,378.5 | 1,403.5 | 2.41× faster |
| less | 3 elements | 385.3 | 159.8 | 2.41× faster |
| integer equal | 3 elements, int64 | 366.8 | 152.1 | 2.41× faster |
| integer greater | 3 elements, int64 | 367.7 | 152.3 | 2.41× faster |
| integer absolute | 1,024 elements, int64 | 639.8 | 265.0 | 2.41× faster |
| operator.floordiv | 3 elements | 413.3 | 171.1 | 2.42× faster |
| integer less | 3 elements, int64 | 366.8 | 151.8 | 2.42× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,637.0 | 677.0 | 2.42× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,392.5 | 575.5 | 2.42× faster |
| shape | 3 elements | 203.1 | 83.9 | 2.42× faster |
| atleast 1d | 3 elements | 243.8 | 100.7 | 2.42× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,372.0 | 566.5 | 2.42× faster |
| isinf | 3 elements | 378.6 | 156.2 | 2.42× faster |
| bitwise and | 1,024 elements | 696.1 | 287.0 | 2.43× faster |
| integer operator.not equal | 1,024 elements, int64 | 649.1 | 267.6 | 2.43× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,286.5 | 530.0 | 2.43× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 4,072.0 | 1,677.0 | 2.43× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,488.5 | 1,436.5 | 2.43× faster |
| around.decimals | 3 elements | 2,221.2 | 914.6 | 2.43× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 12,749.5 | 5,248.0 | 2.43× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,357.0 | 558.5 | 2.43× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,133.0 | 1,699.5 | 2.43× faster |
| shape | 1,024 elements | 203.1 | 83.4 | 2.44× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,322.0 | 542.5 | 2.44× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,340.5 | 550.0 | 2.44× faster |
| integer operator.power | 3 elements, int64 | 386.6 | 158.5 | 2.44× faster |
| Output reuse: sign | 8 × 3, float64 | 413.9 | 169.5 | 2.44× faster |
| Output reuse: left shift | 512 × 3, int64 | 1,117.5 | 457.0 | 2.45× faster |
| pow | 3 elements | 413.5 | 168.9 | 2.45× faster |
| cos | 3 elements | 358.6 | 146.3 | 2.45× faster |
| arctan | 1,024 elements | 6,174.6 | 2,517.2 | 2.45× faster |
| power | 3 elements | 414.2 | 168.8 | 2.45× faster |
| round.decimals | 3 elements | 2,223.6 | 904.5 | 2.46× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,678.5 | 1,495.0 | 2.46× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,419.5 | 1,796.0 | 2.46× faster |
| not equal | 3 elements | 378.0 | 153.5 | 2.46× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 19,732.5 | 8,013.0 | 2.46× faster |
| tan | 3 elements | 369.9 | 150.2 | 2.46× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,378.0 | 559.5 | 2.46× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 18,879.5 | 7,662.5 | 2.46× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,505.5 | 611.0 | 2.46× faster |
| where(condition): 2d | 8 × 2 | 663.8 | 268.9 | 2.47× faster |
| Output reuse: rint | 8 × 3, float64 | 377.6 | 152.9 | 2.47× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 19,567.5 | 7,921.5 | 2.47× faster |
| greater equal | 3 elements | 378.2 | 153.1 | 2.47× faster |
| integer positive | 3 elements, int64 | 331.6 | 134.2 | 2.47× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 988.0 | 399.5 | 2.47× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,962.5 | 2,006.5 | 2.47× faster |
| greater | 3 elements | 378.9 | 153.2 | 2.47× faster |
| integer maximum | 3 elements, int64 | 371.6 | 150.2 | 2.47× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,324.0 | 1,746.5 | 2.48× faster |
| equal | 3 elements | 379.3 | 153.2 | 2.48× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,980.0 | 799.5 | 2.48× faster |
| invert | 3 elements | 334.1 | 134.9 | 2.48× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 758.0 | 306.0 | 2.48× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,395.5 | 563.0 | 2.48× faster |
| bitwise invert | 3 elements | 333.6 | 134.5 | 2.48× faster |
| integer negative | 3 elements, int64 | 337.5 | 136.0 | 2.48× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,360.5 | 548.0 | 2.48× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 5,023.5 | 2,023.0 | 2.48× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 25,924.0 | 10,432.0 | 2.49× faster |
| bitwise not | 3 elements | 333.8 | 134.3 | 2.49× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 5,073.0 | 2,039.9 | 2.49× faster |
| arcsin | 1,024 elements | 6,184.1 | 2,486.3 | 2.49× faster |
| vstack | 1,024 elements | 2,381.9 | 956.6 | 2.49× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 5,030.0 | 2,020.0 | 2.49× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,391.0 | 558.0 | 2.49× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,408.5 | 565.0 | 2.49× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,370.0 | 549.5 | 2.49× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,957.5 | 1,186.0 | 2.49× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 3,464.3 | 1,389.0 | 2.49× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 5,066.5 | 2,030.0 | 2.50× faster |
| isscalar | 1,024 elements | 680.0 | 272.4 | 2.50× faster |
| positive | 3 elements | 334.8 | 134.1 | 2.50× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 5,104.0 | 2,043.5 | 2.50× faster |
| integer minimum | 3 elements, int64 | 373.0 | 149.3 | 2.50× faster |
| operator.xor | 3 elements | 394.7 | 157.9 | 2.50× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,383.0 | 553.0 | 2.50× faster |
| sign | 3 elements | 342.4 | 136.9 | 2.50× faster |
| isscalar | 3 elements | 680.0 | 271.8 | 2.50× faster |
| operator.left shift | 3 elements | 405.4 | 161.9 | 2.50× faster |
| integer operator.invert | 3 elements, int64 | 353.4 | 141.0 | 2.51× faster |
| integer operator.absolute | 1,024 elements, int64 | 650.2 | 259.2 | 2.51× faster |
| squared distance | 1,024 elements | 1,791.4 | 714.1 | 2.51× faster |
| log1p | 1,024 elements | 8,367.7 | 3,335.2 | 2.51× faster |
| logical and | 1,024 elements | 1,616.7 | 644.2 | 2.51× faster |
| integer operator.bitwise and | 3 elements, int64 | 394.3 | 157.1 | 2.51× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,595.5 | 635.0 | 2.51× faster |
| Output reuse: sqrt | 8 × 3, float64 | 379.3 | 150.9 | 2.51× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 19,877.5 | 7,904.5 | 2.51× faster |
| integer operator.bitwise or | 3 elements, int64 | 393.6 | 156.5 | 2.52× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 5,024.0 | 1,996.0 | 2.52× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 457.0 | 181.5 | 2.52× faster |
| unravel index | 3 elements | 805.9 | 320.0 | 2.52× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 3,836.5 | 1,521.5 | 2.52× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 19,073.5 | 7,561.5 | 2.52× faster |
| integer abs | 3 elements, int64 | 330.2 | 130.9 | 2.52× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,285.0 | 1,300.5 | 2.53× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 1,525.3 | 603.4 | 2.53× faster |
| diagonal | 1 × 3 | 613.4 | 242.4 | 2.53× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 5,103.0 | 2,016.5 | 2.53× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 632.3 | 249.6 | 2.53× faster |
| diagonal | 32 × 32 | 614.9 | 242.6 | 2.53× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 457.5 | 180.5 | 2.53× faster |
| integer absolute | 3 elements, int64 | 332.1 | 130.9 | 2.54× faster |
| Output reuse: ceil | 8 × 3, float64 | 392.0 | 154.5 | 2.54× faster |
| Output reuse: arctan | 512 × 3, float64 | 8,892.6 | 3,504.2 | 2.54× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 25,489.0 | 10,040.5 | 2.54× faster |
| Output reuse: floor | 8 × 3, float64 | 394.3 | 155.2 | 2.54× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,383.0 | 544.0 | 2.54× faster |
| maximum | 3 elements | 380.9 | 149.7 | 2.54× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 19,068.0 | 7,492.5 | 2.54× faster |
| minimum | 3 elements | 380.5 | 149.4 | 2.55× faster |
| interp | 3 elements | 796.2 | 312.6 | 2.55× faster |
| matmul | 1,024 elements | 862.3 | 338.3 | 2.55× faster |
| Arguments: stack dtype | 8 × 3, float64 | 2,188.0 | 858.2 | 2.55× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 19,854.0 | 7,780.0 | 2.55× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 19,217.5 | 7,524.0 | 2.55× faster |
| interp.unordered | 3 elements | 796.5 | 311.6 | 2.56× faster |
| fmax | 3 elements | 428.7 | 167.5 | 2.56× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,414.0 | 552.0 | 2.56× faster |
| Output reuse: vecdot | 8 × 3, float64 | 958.3 | 373.8 | 2.56× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 20,108.5 | 7,841.5 | 2.56× faster |
| reshape | 3 elements | 656.7 | 255.9 | 2.57× faster |
| frombuffer.offset | 3 elements | 479.0 | 186.5 | 2.57× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 20,157.5 | 7,833.0 | 2.57× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 984.5 | 382.5 | 2.57× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 475.0 | 184.5 | 2.57× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 970.5 | 376.5 | 2.58× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 1,376.5 | 534.0 | 2.58× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 2,385.6 | 923.9 | 2.58× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 1,862.0 | 721.0 | 2.58× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 868.3 | 336.2 | 2.58× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 19,228.5 | 7,444.5 | 2.58× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,180.5 | 457.0 | 2.58× faster |
| frombuffer.offset | 1,024 elements | 485.7 | 188.0 | 2.58× faster |
| log2 | 1,024 elements | 7,388.0 | 2,859.0 | 2.58× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 5,745.5 | 2,222.5 | 2.59× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 5,053.5 | 1,954.0 | 2.59× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 2,066.5 | 798.5 | 2.59× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 1,373.5 | 529.5 | 2.59× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 988.6 | 381.1 | 2.59× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 2,600.1 | 1,000.9 | 2.60× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 13,318.0 | 5,125.0 | 2.60× faster |
| flip | 1,024 elements | 407.7 | 156.7 | 2.60× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 26,347.5 | 10,114.5 | 2.60× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,492.0 | 1,340.0 | 2.61× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,408.0 | 1,305.0 | 2.61× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 18,093.0 | 6,922.5 | 2.61× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 25,782.5 | 9,864.0 | 2.61× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 27,193.5 | 10,398.0 | 2.62× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,417.5 | 542.0 | 2.62× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 18,778.0 | 7,171.0 | 2.62× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,366.0 | 521.5 | 2.62× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 5,791.0 | 2,208.0 | 2.62× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,954.3 | 744.6 | 2.62× faster |
| diff | 1,024 elements | 2,227.0 | 848.5 | 2.62× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,534.5 | 584.5 | 2.63× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 21,110.0 | 8,038.5 | 2.63× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,768.0 | 1,812.5 | 2.63× faster |
| result type | 1,024 elements | 191.6 | 72.7 | 2.64× faster |
| random.randint | 1,024 elements | 11,836.6 | 4,490.4 | 2.64× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 4,189.0 | 1,589.0 | 2.64× faster |
| less equal | 3 elements | 405.2 | 153.6 | 2.64× faster |
| squeeze | 1 × 3 | 283.4 | 107.4 | 2.64× faster |
| flip | 3 elements | 407.7 | 154.5 | 2.64× faster |
| Arguments: round decimals | 512 × 3, float64 | 3,966.7 | 1,503.1 | 2.64× faster |
| Output reuse: signbit | 8 × 3, float64 | 390.8 | 148.0 | 2.64× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 758.5 | 287.0 | 2.64× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 17,114.0 | 6,473.0 | 2.64× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 17,907.0 | 6,772.0 | 2.64× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 25,362.5 | 9,589.5 | 2.64× faster |
| logical xor | 1,024 elements | 1,618.3 | 611.3 | 2.65× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 768.0 | 290.0 | 2.65× faster |
| Output reuse: abs | 8 × 3, float64 | 397.6 | 150.1 | 2.65× faster |
| Arguments: diff order axis | 512 × 3, float64 | 9,777.6 | 3,690.0 | 2.65× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 19,442.5 | 7,337.0 | 2.65× faster |
| Output reuse: log2 | 512 × 3, float64 | 10,806.9 | 4,073.0 | 2.65× faster |
| Arguments: tobytes order | 8 × 3, float64 | 406.9 | 153.3 | 2.65× faster |
| remainder | 3 elements | 388.7 | 146.2 | 2.66× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,299.5 | 488.0 | 2.66× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 17,193.0 | 6,450.5 | 2.67× faster |
| mod | 3 elements | 389.8 | 146.1 | 2.67× faster |
| divide | 3 elements | 357.3 | 133.9 | 2.67× faster |
| true divide | 3 elements | 356.9 | 133.7 | 2.67× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,489.5 | 2,056.0 | 2.67× faster |
| Output reuse: isnan | 8 × 3, float64 | 396.0 | 148.3 | 2.67× faster |
| Output reuse: arcsin | 512 × 3, float64 | 9,240.5 | 3,460.3 | 2.67× faster |
| Output reuse: invert | 8 × 3, int64 | 387.8 | 145.1 | 2.67× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,300.5 | 486.5 | 2.67× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 738.0 | 276.0 | 2.67× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 1,202.5 | 449.5 | 2.68× faster |
| result type | 3 elements | 191.6 | 71.6 | 2.68× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 18,793.0 | 7,016.0 | 2.68× faster |
| sqrt | 3 elements | 327.1 | 122.1 | 2.68× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 937.0 | 349.5 | 2.68× faster |
| Output reuse: positive | 8 × 3, float64 | 394.5 | 147.1 | 2.68× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,622.5 | 2,092.5 | 2.69× faster |
| array equal | 1,024 elements | 1,550.8 | 577.1 | 2.69× faster |
| Output reuse: negative | 8 × 3, float64 | 401.4 | 149.3 | 2.69× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 403.6 | 150.1 | 2.69× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 24,958.0 | 9,280.5 | 2.69× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,265.5 | 1,214.0 | 2.69× faster |
| integer operator.equal | 3 elements, int64 | 393.8 | 146.4 | 2.69× faster |
| multiply | 1,024 elements | 796.3 | 296.0 | 2.69× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 3,961.5 | 1,472.5 | 2.69× faster |
| minimum | 1,024 elements | 721.2 | 267.8 | 2.69× faster |
| integer operator.less equal | 3 elements, int64 | 395.1 | 146.6 | 2.70× faster |
| Output reuse: log1p | 512 × 3, float64 | 12,865.0 | 4,765.7 | 2.70× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,449.0 | 1,648.0 | 2.70× faster |
| integer operator.greater | 3 elements, int64 | 394.1 | 145.9 | 2.70× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 19,553.5 | 7,236.5 | 2.70× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,554.0 | 2,055.0 | 2.70× faster |
| unique: return counts | 512 elements | 13,316.0 | 4,925.7 | 2.70× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 4,043.0 | 1,495.5 | 2.70× faster |
| integer operator.not equal | 3 elements, int64 | 394.0 | 145.7 | 2.70× faster |
| integer operator.greater equal | 3 elements, int64 | 395.0 | 146.0 | 2.71× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 18,702.0 | 6,907.5 | 2.71× faster |
| array equiv | 1,024 elements | 1,854.1 | 684.6 | 2.71× faster |
| count nonzero | 3 elements | 270.7 | 99.9 | 2.71× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,314.5 | 485.0 | 2.71× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 26,844.5 | 9,904.5 | 2.71× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,532.0 | 2,041.0 | 2.71× faster |
| floor divide | 3 elements | 391.3 | 144.3 | 2.71× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 19,092.5 | 7,040.0 | 2.71× faster |
| integer operator.less | 3 elements, int64 | 394.7 | 145.5 | 2.71× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,534.0 | 2,040.0 | 2.71× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,526.5 | 2,035.0 | 2.72× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 25,447.0 | 9,369.5 | 2.72× faster |
| integer divide | 3 elements, int64 | 827.6 | 304.4 | 2.72× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,360.5 | 1,603.0 | 2.72× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 2,133.0 | 783.0 | 2.72× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 17,125.5 | 6,286.0 | 2.72× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 2,076.0 | 762.0 | 2.72× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 17,167.5 | 6,300.0 | 2.72× faster |
| integer true divide | 3 elements, int64 | 831.3 | 304.5 | 2.73× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,412.0 | 517.0 | 2.73× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 18,631.0 | 6,820.5 | 2.73× faster |
| Output reuse: fabs | 8 × 3, float64 | 406.9 | 148.8 | 2.73× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,215.5 | 1,175.0 | 2.74× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 4,536.5 | 1,656.0 | 2.74× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,458.0 | 532.0 | 2.74× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,252.5 | 457.0 | 2.74× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,380.5 | 503.5 | 2.74× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 5,223.0 | 1,898.0 | 2.75× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 26,272.5 | 9,547.0 | 2.75× faster |
| maximum | 1,024 elements | 721.0 | 261.8 | 2.75× faster |
| negative | 3 elements | 343.6 | 124.6 | 2.76× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,957.5 | 2,156.5 | 2.76× faster |
| integer minimum | 1,024 elements, int64 | 832.4 | 301.3 | 2.76× faster |
| right shift | 1,024 elements | 777.6 | 281.4 | 2.76× faster |
| 2D vector absolute value | pre-existing rows | 342.4 | 123.9 | 2.76× faster |
| dot | 1,024 elements | 642.8 | 232.5 | 2.76× faster |
| in-place right shift | 1,024 elements | 1,387.0 | 501.0 | 2.77× faster |
| diag | 3 elements | 973.8 | 351.4 | 2.77× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,682.0 | 2,049.0 | 2.77× faster |
| integer operator.negative | 3 elements, int64 | 357.6 | 128.8 | 2.78× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 23,823.5 | 8,578.5 | 2.78× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 8,325.5 | 2,997.0 | 2.78× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 3,878.0 | 1,395.5 | 2.78× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,385.0 | 497.5 | 2.78× faster |
| arccos | 1,024 elements | 6,366.1 | 2,284.5 | 2.79× faster |
| Arguments: take wrap | 8 × 3, float64 | 1,018.3 | 365.3 | 2.79× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,537.0 | 551.0 | 2.79× faster |
| Output reuse: hypot | 8 × 3, float64 | 831.0 | 297.9 | 2.79× faster |
| Output reuse: isinf | 8 × 3, float64 | 404.3 | 144.7 | 2.79× faster |
| around.decimals | 1,024 elements | 3,526.2 | 1,262.0 | 2.79× faster |
| Arguments: take clip | 8 × 3, float64 | 1,023.5 | 365.8 | 2.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 1,025.5 | 366.5 | 2.80× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 13,377.0 | 4,776.0 | 2.80× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 25,126.5 | 8,967.0 | 2.80× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 19,051.5 | 6,794.5 | 2.80× faster |
| Output reuse: isfinite | 8 × 3, float64 | 413.2 | 147.3 | 2.81× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 8,273.5 | 2,949.0 | 2.81× faster |
| 3D vector absolute value | pre-existing rows | 344.0 | 122.5 | 2.81× faster |
| diag | 32 elements | 1,269.1 | 451.9 | 2.81× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 4,823.5 | 1,717.5 | 2.81× faster |
| integer operator.absolute | 3 elements, int64 | 350.5 | 124.7 | 2.81× faster |
| abs | 3 elements | 343.6 | 122.2 | 2.81× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,548.5 | 1,261.5 | 2.81× faster |
| absolute | 3 elements | 343.6 | 122.1 | 2.81× faster |
| fliplr | 3 elements | 345.8 | 122.8 | 2.82× faster |
| vstack | 3 elements | 1,790.9 | 635.9 | 2.82× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1,281.5 | 455.0 | 2.82× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 4,598.5 | 1,630.5 | 2.82× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,433.5 | 508.0 | 2.82× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,479.0 | 524.0 | 2.82× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,439.5 | 510.0 | 2.82× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,895.5 | 2,087.5 | 2.82× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,511.0 | 534.5 | 2.83× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 23,685.0 | 8,372.5 | 2.83× faster |
| fliplr | 1,024 elements | 348.9 | 123.3 | 2.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,435.5 | 507.0 | 2.83× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,440.0 | 507.5 | 2.84× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 993.5 | 350.0 | 2.84× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 2,022.0 | 710.5 | 2.85× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 2,256.7 | 792.8 | 2.85× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 25,639.5 | 9,005.5 | 2.85× faster |
| Arguments: stack axis | 8 × 3, float64 | 2,319.0 | 813.9 | 2.85× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,418.0 | 497.0 | 2.85× faster |
| Output reuse: arccos | 512 × 3, float64 | 9,620.6 | 3,370.6 | 2.85× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,328.5 | 1,166.0 | 2.85× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 993.5 | 347.5 | 2.86× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,433.0 | 1,200.0 | 2.86× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,353.0 | 1,521.0 | 2.86× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,240.0 | 1,828.5 | 2.87× faster |
| operator.right shift | 1,024 elements | 782.7 | 273.1 | 2.87× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 966.0 | 337.0 | 2.87× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,404.0 | 1,187.5 | 2.87× faster |
| bitwise not | 1,024 elements | 572.5 | 199.7 | 2.87× faster |
| bitwise invert | 1,024 elements | 573.5 | 199.4 | 2.88× faster |
| sort | 3 elements, non-monotonic | 813.4 | 282.8 | 2.88× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,228.5 | 427.0 | 2.88× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,465.5 | 1,551.0 | 2.88× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,249.5 | 1,128.0 | 2.88× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,428.5 | 495.0 | 2.89× faster |
| fmin.different | 3 elements | 391.8 | 135.7 | 2.89× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 758.0 | 262.5 | 2.89× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,342.0 | 1,157.0 | 2.89× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,460.0 | 505.0 | 2.89× faster |
| integer operator.positive | 3 elements, int64 | 367.4 | 127.0 | 2.89× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,169.0 | 404.0 | 2.89× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 4,795.0 | 1,657.0 | 2.89× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 24,795.0 | 8,563.5 | 2.90× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,432.5 | 494.5 | 2.90× faster |
| logical not | 3 elements | 344.3 | 118.8 | 2.90× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,434.0 | 1,529.0 | 2.90× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 754.0 | 260.0 | 2.90× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 1,203.8 | 415.1 | 2.90× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,456.5 | 1,534.5 | 2.90× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,466.0 | 1,536.5 | 2.91× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 587.6 | 201.6 | 2.91× faster |
| operator.xor | 1,024 elements | 803.9 | 275.8 | 2.91× faster |
| vecdot | 1,024 elements | 813.9 | 279.1 | 2.92× faster |
| 2D vector unary plus | pre-existing rows | 370.1 | 126.9 | 2.92× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 4,822.5 | 1,653.5 | 2.92× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 973.0 | 333.5 | 2.92× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 1,215.5 | 416.5 | 2.92× faster |
| ix  | 1,024 elements | 1,854.6 | 635.2 | 2.92× faster |
| 3D vector unary plus | pre-existing rows | 371.7 | 127.3 | 2.92× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,187.5 | 406.5 | 2.92× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,524.0 | 1,205.0 | 2.92× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 790.0 | 270.0 | 2.93× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 4,027.5 | 1,376.0 | 2.93× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 4,704.0 | 1,607.0 | 2.93× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,685.0 | 2,283.5 | 2.93× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 752.5 | 257.0 | 2.93× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,275.5 | 1,118.5 | 2.93× faster |
| round.decimals | 1,024 elements | 3,611.3 | 1,233.1 | 2.93× faster |
| argmin | 1,024 elements | 1,117.2 | 381.4 | 2.93× faster |
| vector norm: ord=0, axis=0 | 512 elements | 3,400.5 | 1,159.1 | 2.93× faster |
| flatnonzero | 3 elements | 881.8 | 300.3 | 2.94× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,470.5 | 500.5 | 2.94× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,175.5 | 400.0 | 2.94× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,143.5 | 389.0 | 2.94× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 1,013.0 | 344.5 | 2.94× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,241.5 | 422.0 | 2.94× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,452.0 | 493.5 | 2.94× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,433.0 | 1,845.0 | 2.94× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,583.5 | 1,216.0 | 2.95× faster |
| left shift | 1,024 elements | 1,067.4 | 362.1 | 2.95× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,740.5 | 2,286.5 | 2.95× faster |
| hypot | 1,024 elements | 9,250.5 | 3,136.2 | 2.95× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,511.5 | 1,528.0 | 2.95× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,666.0 | 1,579.5 | 2.95× faster |
| squared length | 1,024 elements | 672.1 | 227.3 | 2.96× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,505.0 | 1,522.0 | 2.96× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,518.0 | 512.5 | 2.96× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,828.0 | 1,291.5 | 2.96× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 4,550.5 | 1,534.0 | 2.97× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,687.5 | 1,580.0 | 2.97× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,411.0 | 1,149.5 | 2.97× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 1,179.0 | 397.0 | 2.97× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,201.5 | 404.5 | 2.97× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,540.0 | 1,528.0 | 2.97× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,441.0 | 1,157.5 | 2.97× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 1,009.5 | 339.5 | 2.97× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 18,010.0 | 6,056.0 | 2.97× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,228.5 | 413.0 | 2.97× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 1,504.5 | 505.5 | 2.98× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 18,040.0 | 6,057.5 | 2.98× faster |
| Output reuse: isneginf | 512 × 3, float64 | 2,189.2 | 734.8 | 2.98× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,754.0 | 1,928.5 | 2.98× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,208.0 | 404.0 | 2.99× faster |
| in-place floor divide | 3 elements | 1,017.0 | 340.0 | 2.99× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,779.0 | 1,930.5 | 2.99× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 1,029.0 | 343.5 | 3.00× faster |
| arange | 3 elements | 395.2 | 131.9 | 3.00× faster |
| broadcast arrays | 3 elements | 1,074.8 | 358.7 | 3.00× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 1,205.5 | 402.0 | 3.00× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,696.0 | 1,232.0 | 3.00× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,353.0 | 451.0 | 3.00× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 771.0 | 257.0 | 3.00× faster |
| distance | 1,024 elements | 2,276.9 | 758.9 | 3.00× faster |
| arange | 1,024 elements | 707.9 | 235.9 | 3.00× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 4,489.5 | 1,496.0 | 3.00× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 25,233.0 | 8,397.5 | 3.00× faster |
| expm1 | 1,024 elements | 7,437.2 | 2,474.7 | 3.01× faster |
| ptp | 1,024 elements | 2,392.3 | 795.7 | 3.01× faster |
| invert | 1,024 elements | 583.7 | 194.0 | 3.01× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,928.0 | 2,301.0 | 3.01× faster |
| integer operator.invert | 1,024 elements, int64 | 588.6 | 195.0 | 3.02× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 7,000.5 | 2,318.0 | 3.02× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,343.0 | 1,106.5 | 3.02× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,177.0 | 389.5 | 3.02× faster |
| column stack | 3 elements | 1,715.2 | 567.3 | 3.02× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,578.5 | 1,181.5 | 3.03× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 24,175.0 | 7,981.5 | 3.03× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,186.5 | 390.5 | 3.04× faster |
| broadcast arrays | 1,024 elements | 1,088.8 | 358.2 | 3.04× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,671.0 | 1,207.0 | 3.04× faster |
| array equiv | 3 elements | 1,452.9 | 477.4 | 3.04× faster |
| sign | 1,024 elements | 1,213.1 | 398.6 | 3.04× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 4,704.0 | 1,545.0 | 3.04× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 4,605.5 | 1,512.0 | 3.05× faster |
| logical not | 1,024 elements | 1,091.8 | 358.3 | 3.05× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,617.5 | 1,187.0 | 3.05× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 3,119.5 | 1,023.5 | 3.05× faster |
| Output reuse: sign | 512 × 3, float64 | 1,730.7 | 567.6 | 3.05× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,548.2 | 507.7 | 3.05× faster |
| eye | 2 × 2 | 1,029.8 | 337.7 | 3.05× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,721.0 | 2,202.0 | 3.05× faster |
| nanmin | 1,024 elements, finite/NaN | 2,748.0 | 900.3 | 3.05× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,108.5 | 1,342.0 | 3.06× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 1,111.6 | 363.0 | 3.06× faster |
| operator.matmul | 1,024 elements | 912.7 | 298.0 | 3.06× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,783.5 | 1,234.0 | 3.07× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,274.3 | 415.5 | 3.07× faster |
| Output reuse: floor divide | 512 × 3, float64 | 13,695.0 | 4,464.0 | 3.07× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 7,440.7 | 2,423.1 | 3.07× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,452.5 | 473.0 | 3.07× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,461.3 | 475.5 | 3.07× faster |
| integer positive | 1,024 elements, int64 | 597.9 | 194.5 | 3.07× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,387.0 | 1,427.0 | 3.07× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 24,189.5 | 7,865.5 | 3.08× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 800.0 | 260.0 | 3.08× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,347.0 | 437.5 | 3.08× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,848.0 | 1,248.5 | 3.08× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,806.5 | 1,232.0 | 3.09× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,409.5 | 456.0 | 3.09× faster |
| inner | 1,024 elements | 874.3 | 282.8 | 3.09× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 1,194.0 | 386.0 | 3.09× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 3,891.5 | 1,258.0 | 3.09× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,210.0 | 391.0 | 3.09× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,394.0 | 449.5 | 3.10× faster |
| Arguments: reshape copy | 8 × 3, float64 | 1,134.6 | 365.4 | 3.11× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,446.5 | 1,431.5 | 3.11× faster |
| Array method: prod | 3 elements | 654.2 | 210.5 | 3.11× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 3,827.0 | 1,230.0 | 3.11× faster |
| moveaxis | 1 × 3 | 2,064.4 | 663.1 | 3.11× faster |
| bool | scalar 3 | 258.1 | 82.9 | 3.11× faster |
| integer operator.true divide | 3 elements, int64 | 862.2 | 276.7 | 3.12× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,947.5 | 2,229.0 | 3.12× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,461.0 | 468.5 | 3.12× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 21,649.0 | 6,936.0 | 3.12× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,350.0 | 432.5 | 3.12× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,461.5 | 1,429.0 | 3.12× faster |
| bool | scalar 1,024 | 257.9 | 82.6 | 3.12× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,853.5 | 1,233.0 | 3.13× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,641.0 | 1,484.5 | 3.13× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,510.5 | 483.0 | 3.13× faster |
| Output reuse: radians | 512 × 3, float64 | 2,414.5 | 771.5 | 3.13× faster |
| 3D vector negation | pre-existing rows | 363.4 | 116.1 | 3.13× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,343.5 | 428.5 | 3.14× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,876.0 | 1,236.0 | 3.14× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 1,180.0 | 376.0 | 3.14× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 4,769.0 | 1,519.5 | 3.14× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,399.5 | 1,081.5 | 3.14× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 809.5 | 257.5 | 3.14× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,063.0 | 1,292.0 | 3.14× faster |
| trace | 32 × 32 | 974.0 | 309.6 | 3.15× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,210.0 | 384.5 | 3.15× faster |
| array equal | 3 elements | 1,210.5 | 384.6 | 3.15× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,305.0 | 414.5 | 3.15× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,313.5 | 416.5 | 3.15× faster |
| 2D vector negation | pre-existing rows | 363.7 | 115.2 | 3.16× faster |
| diff | 3 elements | 1,661.3 | 525.5 | 3.16× faster |
| Output reuse: divmod | 512 × 3, float64 | 14,968.2 | 4,732.5 | 3.16× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,347.5 | 425.5 | 3.17× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,370.0 | 432.5 | 3.17× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 3,631.5 | 1,146.0 | 3.17× faster |
| nanmax | 1,024 elements, finite/NaN | 2,831.1 | 893.4 | 3.17× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,288.5 | 1,037.5 | 3.17× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,836.0 | 1,210.0 | 3.17× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 2,338.1 | 737.1 | 3.17× faster |
| isneginf | 1,024 elements | 1,763.5 | 554.6 | 3.18× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 822.0 | 258.5 | 3.18× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,107.0 | 1,291.5 | 3.18× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 2,015.6 | 633.0 | 3.18× faster |
| ix  | 3 elements | 1,855.0 | 582.5 | 3.18× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,350.5 | 424.0 | 3.19× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 678.7 | 212.9 | 3.19× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,415.0 | 443.5 | 3.19× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 21,523.5 | 6,739.0 | 3.19× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,367.0 | 428.0 | 3.19× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,344.0 | 420.5 | 3.20× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 676.7 | 211.5 | 3.20× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 813.0 | 254.0 | 3.20× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,795.0 | 1,495.5 | 3.21× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,567.0 | 1,424.0 | 3.21× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 18,512.0 | 5,759.0 | 3.21× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,199.0 | 373.0 | 3.21× faster |
| integer operator.positive | 1,024 elements, int64 | 626.7 | 194.6 | 3.22× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 851.0 | 264.0 | 3.22× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 3,148.5 | 976.5 | 3.22× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 18,472.0 | 5,729.0 | 3.22× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 1,045.1 | 324.1 | 3.22× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 3,961.5 | 1,228.0 | 3.23× faster |
| full | 1,024 elements | 975.4 | 302.3 | 3.23× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,548.0 | 479.5 | 3.23× faster |
| Array protocol: contains | 1,024 int64 elements | 1,846.3 | 571.2 | 3.23× faster |
| Output reuse: isposinf | 512 × 3, float64 | 2,697.5 | 834.4 | 3.23× faster |
| Arguments: searchsorted right | 512 elements | 966.0 | 298.7 | 3.23× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,372.0 | 424.0 | 3.24× faster |
| Output reuse: fmin | 8 × 3, float64 | 679.6 | 209.8 | 3.24× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,686.5 | 1,446.0 | 3.24× faster |
| Arguments: unique equal nan | 512 elements | 12,090.2 | 3,725.0 | 3.25× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,409.0 | 434.0 | 3.25× faster |
| Output reuse: fmax | 8 × 3, float64 | 676.5 | 208.2 | 3.25× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,413.5 | 435.0 | 3.25× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,002.3 | 615.9 | 3.25× faster |
| Array method: sum | 1,024 elements | 791.0 | 243.3 | 3.25× faster |
| deg2rad | 1,024 elements | 1,755.3 | 539.4 | 3.25× faster |
| radians | 1,024 elements | 1,755.5 | 538.7 | 3.26× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,371.0 | 420.0 | 3.26× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 374.6 | 114.7 | 3.27× faster |
| stack | 1,024 elements | 2,813.7 | 860.5 | 3.27× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,048.0 | 1,236.5 | 3.27× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,433.0 | 437.5 | 3.28× faster |
| variable-count repeat | 512 elements, float64, reversed | 15,895.0 | 4,850.0 | 3.28× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,071.5 | 1,545.0 | 3.28× faster |
| cumsum | 1,024 elements | 3,849.6 | 1,172.0 | 3.28× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 1,915.0 | 583.0 | 3.28× faster |
| log10 | 1,024 elements | 9,339.4 | 2,841.1 | 3.29× faster |
| variable-count repeat | 512 elements, float64, contiguous | 15,211.5 | 4,617.0 | 3.29× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 708.4 | 215.0 | 3.29× faster |
| moveaxis | 16 × 64 | 2,095.1 | 635.0 | 3.30× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,579.0 | 478.5 | 3.30× faster |
| Array protocol: reversed | 1,024 int64 elements | 26,432.6 | 8,004.9 | 3.30× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,449.0 | 438.5 | 3.30× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 3,759.5 | 1,135.5 | 3.31× faster |
| full like | 1,024 elements | 1,142.1 | 344.9 | 3.31× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,423.0 | 429.5 | 3.31× faster |
| Output reuse: minimum | 512 × 3, float64 | 1,428.2 | 429.9 | 3.32× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,436.0 | 432.0 | 3.32× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,517.5 | 456.5 | 3.32× faster |
| linspace: dtype=bool | 512 samples | 6,961.8 | 2,090.8 | 3.33× faster |
| Output reuse: clip | 8 × 3, float64 | 1,979.0 | 593.9 | 3.33× faster |
| Output reuse: stack | 8 × 3, float64 | 2,267.5 | 679.2 | 3.34× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 833.5 | 249.5 | 3.34× faster |
| Output reuse: fmin | 512 × 3, float64 | 1,412.4 | 422.6 | 3.34× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,537.0 | 459.5 | 3.34× faster |
| Array method: prod | 1,024 elements | 1,728.3 | 516.4 | 3.35× faster |
| Output reuse: expm1 | 512 × 3, float64 | 11,610.7 | 3,467.7 | 3.35× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 3,939.5 | 1,176.5 | 3.35× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 3,882.5 | 1,158.0 | 3.35× faster |
| Arguments: clip bounds | 512 × 3, float64 | 2,701.1 | 805.4 | 3.35× faster |
| Output reuse: fmax | 512 × 3, float64 | 1,438.1 | 428.4 | 3.36× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,493.0 | 444.5 | 3.36× faster |
| Output reuse: maximum | 512 × 3, float64 | 1,426.3 | 424.6 | 3.36× faster |
| take | 3 elements | 869.8 | 258.7 | 3.36× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 3,936.0 | 1,170.5 | 3.36× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,091.5 | 1,511.5 | 3.37× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 834.5 | 247.5 | 3.37× faster |
| linspace: dtype=float64 | 512 samples | 6,257.6 | 1,851.6 | 3.38× faster |
| trace | 1 × 3 | 983.3 | 290.9 | 3.38× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,521.0 | 449.5 | 3.38× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,397.0 | 412.5 | 3.39× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,780.5 | 1,704.5 | 3.39× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,212.0 | 1,240.5 | 3.40× faster |
| Output reuse: log10 | 512 × 3, float64 | 13,672.8 | 4,022.1 | 3.40× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,491.5 | 438.0 | 3.41× faster |
| Arguments: index range | 8 × 3, float64 | 2,184.6 | 641.3 | 3.41× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,511.0 | 443.5 | 3.41× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,430.5 | 419.5 | 3.41× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,561.5 | 457.0 | 3.42× faster |
| operator.left shift | 1,024 elements | 716.3 | 209.6 | 3.42× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,622.5 | 1,643.0 | 3.42× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,228.0 | 1,525.5 | 3.43× faster |
| Output reuse: argmax | 8 × 3, float64 | 915.0 | 266.8 | 3.43× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 18,646.5 | 5,425.5 | 3.44× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 1,134.2 | 329.8 | 3.44× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 4,028.0 | 1,171.0 | 3.44× faster |
| where(condition): 2d | 512 × 2 | 5,477.2 | 1,590.4 | 3.44× faster |
| linspace: dtype=int64 | 512 samples | 7,707.8 | 2,234.4 | 3.45× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,882.0 | 1,414.5 | 3.45× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 856.0 | 248.0 | 3.45× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,526.5 | 1,601.0 | 3.45× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 6,137.5 | 1,777.0 | 3.45× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,461.0 | 422.5 | 3.46× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,555.0 | 449.5 | 3.46× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,482.5 | 428.0 | 3.46× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 19,655.0 | 5,672.5 | 3.46× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,458.5 | 1,283.0 | 3.48× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,407.5 | 980.5 | 3.48× faster |
| Output reuse: round | 512 × 3, float64 | 1,371.4 | 394.3 | 3.48× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 12,972.0 | 3,726.0 | 3.48× faster |
| rollaxis | 16 × 64 | 616.1 | 176.0 | 3.50× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 1,068.0 | 305.0 | 3.50× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 19,985.0 | 5,707.0 | 3.50× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 12,102.5 | 3,455.5 | 3.50× faster |
| isposinf | 1,024 elements | 2,181.1 | 622.7 | 3.50× faster |
| eye | 32 × 32 | 1,501.9 | 428.7 | 3.50× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 21,100.5 | 6,017.5 | 3.51× faster |
| Output reuse: argmin | 8 × 3, float64 | 906.4 | 257.9 | 3.51× faster |
| Array method: max | 3 elements | 567.4 | 161.4 | 3.52× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,427.5 | 405.5 | 3.52× faster |
| variable-count repeat | 512 elements, int64, reversed | 15,884.0 | 4,510.0 | 3.52× faster |
| take | 1,024 elements | 2,253.8 | 639.2 | 3.53× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,185.5 | 336.0 | 3.53× faster |
| Arguments: index range | 512 × 3, float64 | 30,773.9 | 8,721.9 | 3.53× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 6,216.0 | 1,761.5 | 3.53× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,396.0 | 1,245.5 | 3.53× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 21,603.5 | 6,119.0 | 3.53× faster |
| Output reuse: copysign | 8 × 3, float64 | 655.6 | 185.3 | 3.54× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 4,400.0 | 1,241.5 | 3.54× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,481.0 | 417.5 | 3.55× faster |
| variable-count repeat | 512 elements, int64, contiguous | 15,330.0 | 4,321.0 | 3.55× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,207.0 | 1,467.5 | 3.55× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 2,031.8 | 572.5 | 3.55× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 12,992.0 | 3,660.5 | 3.55× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,242.5 | 350.0 | 3.55× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,915.5 | 1,384.0 | 3.55× faster |
| sum method: out | 8 × 4 × 3, float64 | 1,935.0 | 544.6 | 3.55× faster |
| Arguments: clip aliases | 512 × 3, float64 | 3,257.5 | 916.8 | 3.55× faster |
| int64 | scalar 3 | 289.3 | 81.4 | 3.55× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 13,123.5 | 3,692.0 | 3.55× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 1,191.3 | 334.4 | 3.56× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,565.5 | 1,281.5 | 3.56× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 12,157.5 | 3,412.0 | 3.56× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,334.5 | 1,496.5 | 3.56× faster |
| Output reuse: cos | 512 × 3, float64 | 10,703.4 | 3,002.0 | 3.57× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,507.0 | 422.5 | 3.57× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,440.0 | 1,525.0 | 3.57× faster |
| intp | scalar 3 | 289.5 | 81.1 | 3.57× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,465.0 | 409.5 | 3.58× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,534.0 | 1,266.0 | 3.58× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,645.8 | 459.1 | 3.58× faster |
| random.rand | 3 elements | 644.0 | 179.6 | 3.59× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,280.5 | 1,192.0 | 3.59× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,535.5 | 427.5 | 3.59× faster |
| in-place power | 1,024 elements | 841.0 | 234.0 | 3.59× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 22,160.0 | 6,162.0 | 3.60× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,621.5 | 1,285.0 | 3.60× faster |
| rollaxis | 1 × 3 | 628.5 | 174.7 | 3.60× faster |
| int64 | scalar 1,024 | 289.8 | 80.5 | 3.60× faster |
| sin | 1,024 elements | 6,804.1 | 1,889.6 | 3.60× faster |
| Array method: min | 3 elements | 568.3 | 157.7 | 3.60× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 12,534.5 | 3,475.5 | 3.61× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 13,381.5 | 3,709.0 | 3.61× faster |
| sin out | 512 elements | 4,083.5 | 1,131.5 | 3.61× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 3,171.1 | 877.2 | 3.62× faster |
| cross | 1,024 × 3 | 23,348.4 | 6,453.6 | 3.62× faster |
| logical or | 1,024 elements | 1,610.0 | 445.0 | 3.62× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 6,716.0 | 1,853.5 | 3.62× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 1,121.5 | 309.5 | 3.62× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,368.5 | 377.5 | 3.63× faster |
| in-place left shift | 1,024 elements | 1,268.0 | 349.5 | 3.63× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 4,363.0 | 1,200.0 | 3.64× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 12,449.5 | 3,423.0 | 3.64× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 3,202.2 | 880.4 | 3.64× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 19,261.0 | 5,289.0 | 3.64× faster |
| Output reuse: maximum | 8 × 3, float64 | 673.3 | 184.8 | 3.64× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 1,190.2 | 326.6 | 3.64× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 6,581.5 | 1,804.0 | 3.65× faster |
| Output reuse: minimum | 8 × 3, float64 | 675.1 | 184.7 | 3.66× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 27,784.5 | 7,579.5 | 3.67× faster |
| Output reuse: ptp | 8 × 3, float64 | 3,448.5 | 939.6 | 3.67× faster |
| Arguments: fromiter count | 512 Python integers | 10,380.5 | 2,824.9 | 3.67× faster |
| in-place power | 3 elements | 511.5 | 139.0 | 3.68× faster |
| ravel multi index | 3 elements | 980.6 | 265.8 | 3.69× faster |
| Array method: any | 3 elements | 1,174.6 | 317.2 | 3.70× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,532.0 | 1,222.0 | 3.71× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,543.0 | 1,224.0 | 3.71× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,879.0 | 1,314.5 | 3.71× faster |
| cos | 1,024 elements | 7,598.9 | 2,046.7 | 3.71× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 1,912.0 | 514.5 | 3.72× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 21,722.0 | 5,844.0 | 3.72× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 12,288.5 | 3,303.5 | 3.72× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 4,289.5 | 1,152.5 | 3.72× faster |
| Array protocol: iter | 1,024 int64 elements | 29,068.5 | 7,795.0 | 3.73× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,576.0 | 422.5 | 3.73× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,564.0 | 1,222.5 | 3.73× faster |
| Output reuse: positive | 512 × 3, float64 | 1,011.6 | 270.9 | 3.73× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,800.0 | 1,285.0 | 3.74× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,712.0 | 1,529.0 | 3.74× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,477.5 | 395.5 | 3.74× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,436.5 | 919.0 | 3.74× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,545.0 | 412.5 | 3.75× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 4,043.7 | 1,077.6 | 3.75× faster |
| Output reuse: tan | 512 × 3, float64 | 10,976.3 | 2,922.5 | 3.76× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,277.0 | 339.5 | 3.76× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 12,075.0 | 3,209.0 | 3.76× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,487.0 | 1,191.0 | 3.77× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,094.5 | 1,351.5 | 3.77× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 3,979.7 | 1,055.6 | 3.77× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,767.5 | 1,528.0 | 3.77× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,989.5 | 1,321.5 | 3.78× faster |
| Output reuse: sin | 512 × 3, float64 | 10,494.0 | 2,774.7 | 3.78× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,234.0 | 325.5 | 3.79× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,401.0 | 1,160.5 | 3.79× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,678.0 | 1,233.5 | 3.79× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,669.0 | 1,229.0 | 3.80× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,135.0 | 1,351.5 | 3.80× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 12,553.0 | 3,302.5 | 3.80× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 12,460.0 | 3,278.0 | 3.80× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 19,816.5 | 5,203.0 | 3.81× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,108.5 | 1,338.5 | 3.82× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,802.0 | 1,519.5 | 3.82× faster |
| linspace: retstep=True | 512 samples | 5,852.4 | 1,531.3 | 3.82× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 12,421.5 | 3,248.5 | 3.82× faster |
| all | 1,024 elements | 2,412.1 | 630.5 | 3.83× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 12,587.5 | 3,290.0 | 3.83× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 14,278.5 | 3,727.0 | 3.83× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,199.0 | 1,357.0 | 3.83× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,330.5 | 1,391.0 | 3.83× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,715.5 | 1,230.0 | 3.83× faster |
| fromiter | 1,024 elements | 19,886.3 | 5,183.7 | 3.84× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,732.0 | 1,233.0 | 3.84× faster |
| Arguments: searchsorted right | 8 elements | 938.4 | 244.5 | 3.84× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 11,658.5 | 3,033.5 | 3.84× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 14,353.5 | 3,728.0 | 3.85× faster |
| Output reuse: degrees | 512 × 3, float64 | 2,415.3 | 627.1 | 3.85× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 3,581.7 | 928.2 | 3.86× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,746.0 | 1,229.5 | 3.86× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,887.5 | 1,524.5 | 3.86× faster |
| stack | 3 elements | 1,943.3 | 502.6 | 3.87× faster |
| linalg.norm | 1,024 elements | 1,202.9 | 311.0 | 3.87× faster |
| intp | scalar 1,024 | 311.4 | 80.5 | 3.87× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,215.0 | 1,347.0 | 3.87× faster |
| outer | 1,024 elements | 12,024.4 | 3,102.6 | 3.88× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 11,840.0 | 3,053.0 | 3.88× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 11,677.5 | 3,009.0 | 3.88× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 14,219.0 | 3,662.0 | 3.88× faster |
| degrees | 1,024 elements | 1,737.2 | 447.4 | 3.88× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,501.0 | 386.5 | 3.88× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 14,075.0 | 3,624.0 | 3.88× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,831.0 | 1,242.0 | 3.89× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,955.0 | 1,272.5 | 3.89× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 5,097.5 | 1,308.5 | 3.90× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,402.5 | 359.5 | 3.90× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,493.0 | 382.5 | 3.90× faster |
| Output reuse: not equal | 8 × 3, float64 | 656.1 | 167.9 | 3.91× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,115.0 | 285.0 | 3.91× faster |
| Output reuse: copysign | 512 × 3, float64 | 1,886.6 | 482.1 | 3.91× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,088.0 | 1,299.5 | 3.92× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,124.0 | 1,305.0 | 3.93× faster |
| linspace: endpoint=False | 512 samples | 4,961.0 | 1,262.1 | 3.93× faster |
| argwhere | 1,024 elements | 5,426.8 | 1,378.4 | 3.94× faster |
| identity | 2 × 2 | 1,420.7 | 360.7 | 3.94× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 11,790.0 | 2,992.5 | 3.94× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 5,507.0 | 1,397.5 | 3.94× faster |
| Arguments: index tuple | 8 × 3, float64 | 1,661.9 | 421.5 | 3.94× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,193.5 | 1,314.5 | 3.95× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 2,051.8 | 519.0 | 3.95× faster |
| 2D vector addition | indexed row, tuple as right operand | 882.9 | 223.3 | 3.95× faster |
| Output reuse: greater | 8 × 3, float64 | 657.0 | 166.1 | 3.96× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,785.0 | 450.7 | 3.96× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 859.3 | 216.9 | 3.96× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 2,376.7 | 599.7 | 3.96× faster |
| Output reuse: equal | 8 × 3, float64 | 661.9 | 166.7 | 3.97× faster |
| Output reuse: less | 8 × 3, float64 | 659.8 | 166.1 | 3.97× faster |
| where | 3 elements | 780.2 | 195.5 | 3.99× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 1,581.0 | 396.0 | 3.99× faster |
| tan | 1,024 elements | 8,130.7 | 2,035.5 | 3.99× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 875.8 | 219.2 | 4.00× faster |
| Output reuse: greater equal | 8 × 3, float64 | 654.2 | 163.7 | 4.00× faster |
| unique: return index | 512 elements | 14,851.6 | 3,708.5 | 4.00× faster |
| meshgrid | two 32-element vectors | 12,180.0 | 3,037.5 | 4.01× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,352.0 | 1,334.0 | 4.01× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 879.9 | 219.3 | 4.01× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 5,540.5 | 1,378.0 | 4.02× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 2,890.6 | 718.6 | 4.02× faster |
| hstack | 1,024 elements | 2,164.6 | 538.0 | 4.02× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,745.5 | 1,428.0 | 4.02× faster |
| Output reuse: sum | 512 × 3, float64 | 9,360.5 | 2,322.2 | 4.03× faster |
| 2D vector addition | indexed row, tuple as left operand | 884.5 | 219.4 | 4.03× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,734.0 | 1,421.5 | 4.03× faster |
| expand dims | 1,024 elements | 1,307.1 | 323.8 | 4.04× faster |
| rad2deg | 1,024 elements | 1,754.2 | 434.3 | 4.04× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 11,693.0 | 2,890.5 | 4.05× faster |
| Output reuse: less equal | 8 × 3, float64 | 658.5 | 162.6 | 4.05× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,055.5 | 1,246.0 | 4.06× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 3,988.9 | 981.5 | 4.06× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 887.6 | 218.3 | 4.07× faster |
| Output reuse: logical not | 512 × 3, float64 | 1,505.4 | 370.2 | 4.07× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,667.0 | 1,638.0 | 4.07× faster |
| full like | 3 elements | 867.1 | 213.0 | 4.07× faster |
| expand dims | 3 elements | 1,316.3 | 323.3 | 4.07× faster |
| Array protocol: iter | 3 int64 elements | 570.9 | 140.1 | 4.07× faster |
| 3D vector addition | indexed row, tuple as right operand | 916.8 | 224.9 | 4.08× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 5,650.0 | 1,383.0 | 4.09× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 905.4 | 221.5 | 4.09× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 11,843.5 | 2,897.0 | 4.09× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 882.3 | 215.3 | 4.10× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 13,581.5 | 3,312.5 | 4.10× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 7,573.0 | 1,845.0 | 4.10× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,923.5 | 1,196.0 | 4.12× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 913.2 | 221.4 | 4.12× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 5,501.0 | 1,333.5 | 4.13× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,133.5 | 1,244.0 | 4.13× faster |
| 3D vector addition | indexed row, tuple as left operand | 917.0 | 222.2 | 4.13× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,883.5 | 1,665.5 | 4.13× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 20,018.5 | 4,837.5 | 4.14× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 3,329.5 | 804.5 | 4.14× faster |
| clip | 1,024 elements | 2,440.6 | 589.7 | 4.14× faster |
| fabs | 1,024 elements | 1,760.4 | 425.2 | 4.14× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 7,768.5 | 1,875.0 | 4.14× faster |
| amin | 1,024 elements | 1,504.9 | 362.7 | 4.15× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 13,581.5 | 3,268.0 | 4.16× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 4,015.2 | 965.6 | 4.16× faster |
| full | 3 elements | 711.2 | 170.4 | 4.17× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 13,649.0 | 3,267.5 | 4.18× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 919.5 | 220.0 | 4.18× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 919.2 | 219.3 | 4.19× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 22,387.0 | 5,331.0 | 4.20× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 5,200.0 | 1,238.0 | 4.20× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,280.5 | 1,495.0 | 4.20× faster |
| broadcast shapes | 1,024 elements | 1,151.8 | 273.6 | 4.21× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 1,186.0 | 281.5 | 4.21× faster |
| positive | 1,024 elements | 825.8 | 196.0 | 4.21× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,085.0 | 1,441.5 | 4.22× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 909.6 | 214.5 | 4.24× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 13,777.0 | 3,248.5 | 4.24× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,256.0 | 1,238.5 | 4.24× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 27,111.5 | 6,387.0 | 4.24× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 4,252.5 | 1,001.5 | 4.25× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 22,528.5 | 5,305.0 | 4.25× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 902.7 | 212.5 | 4.25× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,085.0 | 1,195.0 | 4.26× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,786.5 | 418.5 | 4.27× faster |
| broadcast shapes | 3 elements | 1,165.5 | 272.8 | 4.27× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,354.0 | 1,017.5 | 4.28× faster |
| vecdot | 3 elements | 696.2 | 162.2 | 4.29× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,957.5 | 921.5 | 4.29× faster |
| identity | 32 × 32 | 1,949.4 | 453.7 | 4.30× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 23,134.0 | 5,381.0 | 4.30× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 937.2 | 217.4 | 4.31× faster |
| around | 1,024 elements | 1,375.8 | 319.1 | 4.31× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,135.0 | 1,190.0 | 4.32× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 27,600.5 | 6,381.0 | 4.33× faster |
| repeat | 3 elements | 847.6 | 195.1 | 4.34× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,399.5 | 322.0 | 4.35× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,409.0 | 323.5 | 4.36× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 10,665.0 | 2,442.0 | 4.37× faster |
| amax | 1,024 elements | 1,525.7 | 348.1 | 4.38× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 23,428.0 | 5,340.0 | 4.39× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,496.5 | 1,250.5 | 4.40× faster |
| Arguments: full like shape | 8 × 3, float64 | 1,283.1 | 291.7 | 4.40× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,840.5 | 416.5 | 4.42× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 6,163.5 | 1,393.5 | 4.42× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 5,448.0 | 1,230.5 | 4.43× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 6,150.0 | 1,388.5 | 4.43× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,538.0 | 346.5 | 4.44× faster |
| linalg.det | 32 × 32 | 9,507.0 | 2,140.0 | 4.44× faster |
| interp | 1,024 elements | 7,298.5 | 1,640.5 | 4.45× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,209.0 | 945.5 | 4.45× faster |
| Array method: any | 1,024 elements | 1,454.9 | 325.6 | 4.47× faster |
| Output reuse: right shift | 8 × 3, int64 | 763.0 | 170.4 | 4.48× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 6,864.0 | 1,529.0 | 4.49× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 22,327.5 | 4,963.0 | 4.50× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 4,427.0 | 983.5 | 4.50× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,571.5 | 1,015.5 | 4.50× faster |
| Arguments: diff order axis | 8 × 3, float64 | 3,954.9 | 878.1 | 4.50× faster |
| Output reuse: remainder | 512 × 3, float64 | 12,140.1 | 2,687.8 | 4.52× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 23,388.0 | 5,178.0 | 4.52× faster |
| ones like | 1,024 elements | 1,336.1 | 295.8 | 4.52× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 5,622.3 | 1,243.4 | 4.52× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,603.0 | 1,016.5 | 4.53× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,770.5 | 611.0 | 4.53× faster |
| determinant | 32 × 32 | 9,582.5 | 2,112.1 | 4.54× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 746.7 | 164.2 | 4.55× faster |
| integer power | 1,024 elements, int64 | 2,405.3 | 528.6 | 4.55× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 22,664.5 | 4,980.0 | 4.55× faster |
| integer pow | 1,024 elements, int64 | 2,395.6 | 526.1 | 4.55× faster |
| matmul | 3 elements | 746.0 | 163.5 | 4.56× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 23,533.0 | 5,155.5 | 4.56× faster |
| in-place bitwise or | 1,024 elements | 1,264.5 | 277.0 | 4.56× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 4,431.0 | 968.5 | 4.58× faster |
| round | 1,024 elements | 1,283.6 | 279.7 | 4.59× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 2,573.0 | 560.5 | 4.59× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,654.5 | 1,230.5 | 4.60× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,492.5 | 1,195.0 | 4.60× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,528.0 | 332.0 | 4.60× faster |
| Arguments: ones like shape | 8 × 3, float64 | 1,304.7 | 283.4 | 4.60× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,889.6 | 410.1 | 4.61× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,594.5 | 346.0 | 4.61× faster |
| ravel multi index | 1,024 elements | 5,868.7 | 1,272.9 | 4.61× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 5,627.5 | 1,218.5 | 4.62× faster |
| Output reuse: left shift | 8 × 3, int64 | 756.2 | 163.7 | 4.62× faster |
| broadcast to | 3 elements | 2,179.9 | 471.8 | 4.62× faster |
| broadcast to | 1,024 elements | 2,181.6 | 472.1 | 4.62× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 5,579.0 | 1,206.5 | 4.62× faster |
| Output reuse: argmin | 512 × 3, float64 | 4,023.6 | 869.2 | 4.63× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 762.1 | 164.6 | 4.63× faster |
| Output reuse: fabs | 512 × 3, float64 | 2,439.5 | 526.1 | 4.64× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,203.5 | 259.5 | 4.64× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,511.0 | 1,186.5 | 4.64× faster |
| interp.unordered | 1,024 elements | 61,438.8 | 13,210.9 | 4.65× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,533.5 | 329.5 | 4.65× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,752.5 | 1,235.5 | 4.66× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,829.0 | 392.5 | 4.66× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 857.5 | 184.0 | 4.66× faster |
| integer operator.power | 1,024 elements, int64 | 2,406.6 | 516.2 | 4.66× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,549.0 | 332.0 | 4.67× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,535.5 | 329.0 | 4.67× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 747.6 | 160.1 | 4.67× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 936.6 | 200.5 | 4.67× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,801.0 | 599.0 | 4.68× faster |
| count nonzero | 1,024 elements | 783.7 | 167.5 | 4.68× faster |
| flatnonzero | 1,024 elements | 3,353.7 | 716.6 | 4.68× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,930.3 | 412.0 | 4.69× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,539.5 | 328.5 | 4.69× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 5,798.0 | 1,236.0 | 4.69× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,490.5 | 317.5 | 4.69× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,699.0 | 574.5 | 4.70× faster |
| Output reuse: std | 512 × 3, float64 | 30,217.9 | 6,431.1 | 4.70× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,546.0 | 329.0 | 4.70× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 3,249.6 | 689.7 | 4.71× faster |
| nonzero | 1,024 elements | 2,937.7 | 622.4 | 4.72× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 765.2 | 162.0 | 4.72× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 2,625.2 | 555.2 | 4.73× faster |
| Array protocol: repr | 1,024 int64 elements | 30,801.8 | 6,508.5 | 4.73× faster |
| ones | 1,024 elements | 1,236.9 | 261.1 | 4.74× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,161.5 | 245.0 | 4.74× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,728.5 | 575.5 | 4.74× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,320.5 | 278.5 | 4.74× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,671.0 | 1,194.5 | 4.75× faster |
| bincount | 1,024 elements | 1,283.9 | 270.3 | 4.75× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 6,903.0 | 1,451.0 | 4.76× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,743.5 | 576.0 | 4.76× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,847.0 | 597.5 | 4.76× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,292.0 | 271.0 | 4.77× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,776.5 | 581.5 | 4.77× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 5,445.5 | 1,139.0 | 4.78× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,614.5 | 545.5 | 4.79× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 5,827.5 | 1,215.5 | 4.79× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,625.0 | 547.0 | 4.80× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,542.5 | 321.0 | 4.81× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,704.0 | 977.5 | 4.81× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,187.0 | 246.5 | 4.82× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 6,927.0 | 1,438.5 | 4.82× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 21,649.5 | 4,486.0 | 4.83× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 5,661.0 | 1,173.0 | 4.83× faster |
| Output reuse: stack | 512 × 3, float64 | 7,088.5 | 1,467.7 | 4.83× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 4,499.0 | 931.0 | 4.83× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 1,174.5 | 243.0 | 4.83× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,659.0 | 549.5 | 4.84× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 5,829.0 | 1,204.5 | 4.84× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 21,670.5 | 4,476.5 | 4.84× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,557.0 | 528.0 | 4.84× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,851.5 | 588.5 | 4.85× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 946.0 | 195.0 | 4.85× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 781.7 | 161.1 | 4.85× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 5,842.5 | 1,204.0 | 4.85× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 5,535.0 | 1,139.5 | 4.86× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 5,910.5 | 1,216.5 | 4.86× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 2,707.0 | 557.0 | 4.86× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,734.5 | 561.0 | 4.87× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,194.5 | 245.0 | 4.88× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,317.0 | 270.0 | 4.88× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,345.0 | 275.5 | 4.88× faster |
| array split | 1,024 elements | 5,657.1 | 1,158.3 | 4.88× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 21,909.0 | 4,484.5 | 4.89× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,224.5 | 250.5 | 4.89× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 1,174.0 | 240.0 | 4.89× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 3,117.2 | 636.6 | 4.90× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 6,699.0 | 1,366.0 | 4.90× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,197.0 | 1,262.0 | 4.91× faster |
| repeat | 1,024 elements | 2,810.1 | 572.0 | 4.91× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,082.0 | 830.0 | 4.92× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 22,116.5 | 4,496.0 | 4.92× faster |
| 2D vector addition | existing row, tuple as right operand | 744.8 | 151.4 | 4.92× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 1,213.5 | 246.5 | 4.92× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 22,312.0 | 4,531.5 | 4.92× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,721.0 | 552.0 | 4.93× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 1,173.5 | 238.0 | 4.93× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,818.5 | 571.5 | 4.93× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 986.5 | 200.0 | 4.93× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,785.5 | 564.0 | 4.94× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,788.0 | 564.5 | 4.94× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 986.0 | 199.5 | 4.94× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 3,804.8 | 768.8 | 4.95× faster |
| split | 1,024 elements | 6,194.0 | 1,251.5 | 4.95× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 5,576.5 | 1,126.0 | 4.95× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,759.0 | 556.5 | 4.96× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 22,287.0 | 4,489.5 | 4.96× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,411.0 | 284.0 | 4.97× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 22,787.5 | 4,583.5 | 4.97× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 3,148.4 | 632.6 | 4.98× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,840.0 | 570.5 | 4.98× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,730.5 | 548.5 | 4.98× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 8,541.0 | 1,715.5 | 4.98× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,578.5 | 317.0 | 4.98× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 5,555.5 | 1,115.5 | 4.98× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,232.0 | 247.0 | 4.99× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,869.0 | 575.0 | 4.99× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 5,763.5 | 1,154.5 | 4.99× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,647.5 | 330.0 | 4.99× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 4,309.0 | 863.0 | 4.99× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 8,308.0 | 1,662.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,720.5 | 544.0 | 5.00× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 1,223.5 | 244.5 | 5.00× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 729.4 | 145.7 | 5.01× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,066.5 | 1,011.0 | 5.01× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 22,916.0 | 4,571.0 | 5.01× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 3,766.6 | 751.0 | 5.02× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,934.5 | 584.0 | 5.02× faster |
| Arguments: index tuple | 512 × 3, float64 | 2,116.9 | 420.9 | 5.03× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,551.0 | 308.0 | 5.04× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 5,770.0 | 1,143.5 | 5.05× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 5,655.5 | 1,120.5 | 5.05× faster |
| Arguments: std ddof | 512 × 3, float64 | 30,587.5 | 6,059.4 | 5.05× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 2,850.5 | 564.5 | 5.05× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,751.0 | 544.5 | 5.05× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,915.5 | 577.0 | 5.05× faster |
| 2D vector addition | existing row, tuple as left operand | 744.0 | 147.0 | 5.06× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,144.5 | 1,015.0 | 5.07× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,217.5 | 240.0 | 5.07× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,066.5 | 1,194.5 | 5.08× faster |
| prod | 1,024 elements | 2,355.6 | 463.6 | 5.08× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,871.0 | 565.0 | 5.08× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,567.0 | 505.0 | 5.08× faster |
| integer operator.matmul | 3 elements, int64 | 725.0 | 142.6 | 5.08× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,523.0 | 299.5 | 5.09× faster |
| Output reuse: mean | 512 × 3, float64 | 11,761.5 | 2,310.2 | 5.09× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,717.0 | 533.0 | 5.10× faster |
| 2D vector subtraction | existing row, tuple as left operand | 747.6 | 146.3 | 5.11× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 750.7 | 146.9 | 5.11× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,247.0 | 244.0 | 5.11× faster |
| Array method: mean | 1,024 elements | 2,281.4 | 446.2 | 5.11× faster |
| array split | 3 elements | 4,921.4 | 962.1 | 5.12× faster |
| Output reuse: var | 512 × 3, float64 | 29,253.6 | 5,715.0 | 5.12× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,731.5 | 533.5 | 5.12× faster |
| outer | 3 elements | 1,758.1 | 343.3 | 5.12× faster |
| 3D vector addition | existing row, tuple as right operand | 782.7 | 152.8 | 5.12× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,989.0 | 583.5 | 5.12× faster |
| Output reuse: cumprod | 512 × 3, float64 | 8,701.3 | 1,694.4 | 5.14× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,836.0 | 552.0 | 5.14× faster |
| Arguments: array split axis | 8 × 3, float64 | 5,330.5 | 1,037.1 | 5.14× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,755.5 | 535.5 | 5.15× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,560.5 | 303.0 | 5.15× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,233.5 | 239.0 | 5.16× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 1,032.5 | 200.0 | 5.16× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 764.1 | 148.0 | 5.16× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,690.5 | 520.5 | 5.17× faster |
| 2D vector subtraction | existing row, tuple as right operand | 742.2 | 143.5 | 5.17× faster |
| in-place bitwise xor | 1,024 elements | 1,269.5 | 245.0 | 5.18× faster |
| split | 3 elements | 5,474.6 | 1,055.8 | 5.19× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,626.5 | 506.5 | 5.19× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,120.0 | 987.0 | 5.19× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 5,846.0 | 1,125.0 | 5.20× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,707.5 | 520.5 | 5.20× faster |
| 3D vector addition | existing row, tuple as left operand | 776.7 | 149.3 | 5.20× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 968.0 | 186.0 | 5.20× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,417.0 | 848.5 | 5.21× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,137.5 | 793.5 | 5.21× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,686.5 | 515.0 | 5.22× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,715.5 | 520.5 | 5.22× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,864.5 | 549.0 | 5.22× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,761.0 | 528.5 | 5.22× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 970.5 | 185.5 | 5.23× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,962.0 | 565.5 | 5.24× faster |
| in-place bitwise and | 1,024 elements | 1,287.0 | 245.5 | 5.24× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 734.0 | 140.0 | 5.24× faster |
| searchsorted | 3 elements | 878.5 | 167.2 | 5.25× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,645.0 | 503.0 | 5.26× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,368.5 | 830.5 | 5.26× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 5,543.5 | 1,053.5 | 5.26× faster |
| 3D vector subtraction | existing row, tuple as left operand | 782.8 | 148.6 | 5.27× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 5,653.0 | 1,073.0 | 5.27× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 783.5 | 148.7 | 5.27× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,653.0 | 503.0 | 5.27× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,795.0 | 529.5 | 5.28× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,704.0 | 512.0 | 5.28× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,532.5 | 478.5 | 5.29× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 5,771.5 | 1,090.0 | 5.29× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,910.5 | 549.5 | 5.30× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,590.0 | 300.0 | 5.30× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,843.0 | 536.0 | 5.30× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 2,582.5 | 486.5 | 5.31× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,648.5 | 498.5 | 5.31× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 3,784.9 | 711.3 | 5.32× faster |
| meshgrid | two 3-element vectors | 10,914.3 | 2,046.4 | 5.33× faster |
| Arguments: index memoryview | 512 × 3, float64 | 7,678.4 | 1,439.3 | 5.33× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 3,072.5 | 575.6 | 5.34× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,872.0 | 538.0 | 5.34× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 4,852.5 | 908.5 | 5.34× faster |
| 3D vector subtraction | existing row, tuple as right operand | 777.2 | 145.4 | 5.35× faster |
| sinh | 1,024 elements | 13,923.4 | 2,603.5 | 5.35× faster |
| arctan2 | 1,024 elements | 16,737.3 | 3,128.2 | 5.35× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 41,247.0 | 7,705.5 | 5.35× faster |
| Output reuse: logical xor | 512 × 3, float64 | 2,196.5 | 410.0 | 5.36× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,985.0 | 930.5 | 5.36× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,133.5 | 957.5 | 5.36× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,671.5 | 498.0 | 5.36× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 6,497.5 | 1,208.5 | 5.38× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,976.5 | 553.5 | 5.38× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,955.5 | 549.5 | 5.38× faster |
| Arguments: var ddof | 512 × 3, float64 | 29,555.9 | 5,492.8 | 5.38× faster |
| zeros like: dtype=bool | 8 elements | 1,094.8 | 203.3 | 5.39× faster |
| Arguments: array split axis | 512 × 3, float64 | 5,417.0 | 1,005.5 | 5.39× faster |
| Arguments: std dtype | 512 × 3, float64 | 33,243.5 | 6,168.8 | 5.39× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,795.0 | 518.0 | 5.40× faster |
| array | 1,024 elements | 30,126.6 | 5,576.8 | 5.40× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 764.3 | 141.4 | 5.41× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,838.5 | 525.0 | 5.41× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,686.5 | 496.5 | 5.41× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,223.0 | 226.0 | 5.41× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,723.0 | 503.0 | 5.41× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,716.0 | 500.0 | 5.43× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 2,675.5 | 492.5 | 5.43× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 4,940.5 | 909.0 | 5.44× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 14,639.9 | 2,687.8 | 5.45× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,595.5 | 476.5 | 5.45× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 5,612.0 | 1,030.0 | 5.45× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,851.0 | 523.0 | 5.45× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,738.5 | 502.0 | 5.46× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,629.5 | 481.0 | 5.47× faster |
| around | 3 elements | 957.0 | 174.9 | 5.47× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,916.5 | 533.0 | 5.47× faster |
| Arguments: std correction | 512 × 3, float64 | 32,960.8 | 6,013.2 | 5.48× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,580.5 | 288.0 | 5.49× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 3,841.0 | 699.7 | 5.49× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 26,243.0 | 4,777.5 | 5.49× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 2,947.5 | 536.5 | 5.49× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 4,384.5 | 797.5 | 5.50× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,973.5 | 540.0 | 5.51× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,728.0 | 494.0 | 5.52× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,829.0 | 511.5 | 5.53× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 9,226.5 | 1,668.0 | 5.53× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,758.0 | 498.0 | 5.54× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 5,265.0 | 950.5 | 5.54× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 26,414.5 | 4,759.5 | 5.55× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,834.0 | 510.5 | 5.55× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,867.0 | 516.0 | 5.56× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,288.0 | 951.5 | 5.56× faster |
| Array method: sum | 3 elements | 567.8 | 101.8 | 5.58× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 40,813.0 | 7,315.5 | 5.58× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,932.5 | 525.5 | 5.58× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 5,091.5 | 911.5 | 5.59× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 9,624.0 | 1,717.0 | 5.61× faster |
| argsort | 3 elements, non-monotonic | 1,141.9 | 203.5 | 5.61× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,646.5 | 471.5 | 5.61× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,959.5 | 527.0 | 5.62× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,372.0 | 1,134.5 | 5.62× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,653.5 | 472.0 | 5.62× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,368.0 | 946.5 | 5.67× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 2,876.0 | 507.0 | 5.67× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,002.0 | 529.0 | 5.67× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,020.0 | 532.0 | 5.68× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,712.0 | 477.5 | 5.68× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 5,591.5 | 984.0 | 5.68× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 10,185.1 | 1,786.5 | 5.70× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,588.5 | 278.5 | 5.70× faster |
| Output reuse: sinh | 512 × 3, float64 | 21,061.8 | 3,691.8 | 5.71× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 4,546.5 | 796.0 | 5.71× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 4,501.5 | 788.0 | 5.71× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,270.0 | 1,096.0 | 5.72× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,882.5 | 503.0 | 5.73× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 5,037.5 | 876.0 | 5.75× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,838.5 | 493.5 | 5.75× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,400.5 | 1,112.5 | 5.75× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,029.0 | 525.0 | 5.77× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,809.5 | 486.0 | 5.78× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,818.5 | 487.5 | 5.78× faster |
| zeros like: dtype=int | 8 elements | 1,092.5 | 188.6 | 5.79× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,816.0 | 484.0 | 5.82× faster |
| zeros like: dtype=bool | 512 elements | 1,173.7 | 200.9 | 5.84× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 1,393.6 | 238.3 | 5.85× faster |
| zeros like: dtype=float | 8 elements | 1,110.0 | 189.7 | 5.85× faster |
| Arguments: var correction | 512 × 3, float64 | 32,367.4 | 5,521.0 | 5.86× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,026.5 | 856.0 | 5.87× faster |
| argmax | 3 elements | 883.9 | 150.5 | 5.87× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,947.0 | 500.0 | 5.89× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,857.0 | 484.5 | 5.90× faster |
| Arguments: var dtype | 512 × 3, float64 | 31,886.7 | 5,407.3 | 5.90× faster |
| sum function: out | 8 × 4 × 3, float64 | 2,968.8 | 503.1 | 5.90× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 5,916.0 | 1,002.3 | 5.90× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,003.5 | 844.5 | 5.92× faster |
| argmin | 3 elements | 887.2 | 149.6 | 5.93× faster |
| Output reuse: hypot | 512 × 3, float64 | 12,593.3 | 2,122.8 | 5.93× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,192.5 | 875.0 | 5.93× faster |
| linspace | 1,024 elements | 5,943.6 | 1,000.7 | 5.94× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,889.5 | 486.0 | 5.95× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,321.0 | 1,062.5 | 5.95× faster |
| Output reuse: round | 8 × 3, float64 | 970.8 | 162.5 | 5.97× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 5,479.0 | 916.0 | 5.98× faster |
| Arguments: interp period | 8 elements | 9,989.8 | 1,667.3 | 5.99× faster |
| Output reuse: argmax | 512 × 3, float64 | 4,949.6 | 825.9 | 5.99× faster |
| Arguments: prod dtype | 8 × 3, float64 | 2,590.2 | 432.2 | 5.99× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,028.0 | 836.5 | 6.01× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,224.5 | 868.5 | 6.02× faster |
| Arguments: prod dtype | 512 × 3, float64 | 10,322.9 | 1,714.0 | 6.02× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,883.0 | 478.0 | 6.03× faster |
| Output reuse: cumsum | 512 × 3, float64 | 8,555.2 | 1,417.6 | 6.03× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 5,737.0 | 949.5 | 6.04× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,281.5 | 872.0 | 6.06× faster |
| zeros like: dtype=int | 512 elements | 1,338.3 | 220.2 | 6.08× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,936.0 | 483.0 | 6.08× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,721.5 | 447.5 | 6.08× faster |
| interp.periodic | 3 elements | 9,060.8 | 1,487.0 | 6.09× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 5,595.5 | 917.5 | 6.10× faster |
| isclose | 1,024 elements | 17,255.1 | 2,818.5 | 6.12× faster |
| operator.matmul | 3 elements | 791.2 | 129.2 | 6.12× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,733.0 | 445.5 | 6.13× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 4,434.0 | 721.5 | 6.15× faster |
| zeros like: dtype=float | 512 elements | 1,345.8 | 218.6 | 6.16× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,943.0 | 478.0 | 6.16× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,667.5 | 432.5 | 6.17× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,743.0 | 444.5 | 6.17× faster |
| inner | 3 elements | 726.6 | 117.7 | 6.17× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,680.0 | 434.0 | 6.18× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 4,090.5 | 660.5 | 6.19× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,912.0 | 470.0 | 6.20× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 3,487.0 | 561.5 | 6.21× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,325.0 | 857.0 | 6.21× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,771.5 | 444.5 | 6.24× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,015.0 | 482.5 | 6.25× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,754.0 | 439.5 | 6.27× faster |
| sum | 1,024 elements | 1,585.4 | 253.0 | 6.27× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,852.0 | 454.5 | 6.28× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,778.0 | 442.5 | 6.28× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 18,334.9 | 2,920.0 | 6.28× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,769.0 | 440.5 | 6.29× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,923.0 | 464.5 | 6.29× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,729.5 | 433.0 | 6.30× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 4,578.7 | 725.2 | 6.31× faster |
| 2D vector cross product | pre-existing rows | 450.2 | 71.0 | 6.34× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 2,753.8 | 433.9 | 6.35× faster |
| Array method: mean | 3 elements | 1,914.9 | 301.6 | 6.35× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 7,016.5 | 1,103.0 | 6.36× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,944.0 | 460.5 | 6.39× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 2,649.5 | 414.0 | 6.40× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,034.0 | 473.5 | 6.41× faster |
| allclose | 1,024 elements | 18,672.5 | 2,905.2 | 6.43× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 8,703.5 | 1,354.0 | 6.43× faster |
| ones like | 3 elements | 1,053.8 | 163.9 | 6.43× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 8,800.0 | 1,367.5 | 6.44× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 67,735.9 | 10,510.8 | 6.44× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,865.5 | 444.5 | 6.45× faster |
| ptp | 3 elements | 1,973.8 | 306.1 | 6.45× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,746.5 | 425.5 | 6.45× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,803.0 | 433.5 | 6.47× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 2,817.0 | 434.3 | 6.49× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,637.0 | 406.5 | 6.49× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,964.5 | 456.5 | 6.49× faster |
| mod | 1,024 elements | 8,068.5 | 1,238.8 | 6.51× faster |
| remainder | 1,024 elements | 8,079.6 | 1,239.2 | 6.52× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,774.5 | 425.5 | 6.52× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,847.4 | 282.9 | 6.53× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 8,870.0 | 1,356.5 | 6.54× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,869.0 | 438.5 | 6.54× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,676.0 | 409.0 | 6.54× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 8,696.5 | 1,329.0 | 6.54× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,287.5 | 806.5 | 6.56× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,076.0 | 468.0 | 6.57× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 8,778.0 | 1,335.5 | 6.57× faster |
| Output reuse: ptp | 512 × 3, float64 | 37,088.0 | 5,642.2 | 6.57× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,673.0 | 406.5 | 6.58× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,739.0 | 264.2 | 6.58× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 8,917.0 | 1,350.0 | 6.61× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,778.0 | 419.5 | 6.62× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 68,544.9 | 10,349.5 | 6.62× faster |
| Array method: all | 3 elements | 1,153.9 | 174.2 | 6.62× faster |
| Output reuse: vecdot | 512 × 3, float64 | 4,781.8 | 720.9 | 6.63× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,747.0 | 413.0 | 6.65× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,700.5 | 406.0 | 6.65× faster |
| Output reuse: take | 512 × 3, float64 | 3,749.7 | 563.4 | 6.66× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,920.0 | 438.5 | 6.66× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 6,943.0 | 1,040.0 | 6.68× faster |
| Arguments: sort descending | 512 × 3, float64 | 12,801.8 | 1,917.3 | 6.68× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,694.5 | 403.0 | 6.69× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,578.5 | 383.5 | 6.72× faster |
| tile | 1,024 elements | 2,935.0 | 436.5 | 6.72× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,732.0 | 406.0 | 6.73× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 7,924.0 | 1,176.5 | 6.74× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,640.5 | 392.0 | 6.74× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 8,624.5 | 1,279.5 | 6.74× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,764.5 | 410.0 | 6.74× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 11,690.5 | 1,733.5 | 6.74× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,677.5 | 396.5 | 6.75× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,724.0 | 402.0 | 6.78× faster |
| in-place bitwise xor | 3 elements | 963.0 | 142.0 | 6.78× faster |
| Arguments: clip aliases | 8 × 3, float64 | 2,360.9 | 347.8 | 6.79× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 3,271.6 | 480.7 | 6.81× faster |
| in-place right shift | 3 elements | 973.5 | 143.0 | 6.81× faster |
| in-place bitwise or | 3 elements | 972.0 | 142.5 | 6.82× faster |
| in-place left shift | 3 elements | 977.5 | 143.0 | 6.84× faster |
| in-place bitwise and | 3 elements | 972.0 | 142.0 | 6.85× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 8,673.0 | 1,267.0 | 6.85× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 10,323.6 | 1,507.2 | 6.85× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 6,877.0 | 1,003.0 | 6.86× faster |
| round | 3 elements | 913.3 | 133.2 | 6.86× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,614.0 | 378.5 | 6.91× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 6,544.5 | 943.6 | 6.94× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 7,956.0 | 1,140.5 | 6.98× faster |
| Output reuse: all | 512 × 3, float64 | 8,627.5 | 1,233.2 | 7.00× faster |
| hstack | 3 elements | 1,375.6 | 196.4 | 7.00× faster |
| in-place mod | 3 elements | 1,019.5 | 145.0 | 7.03× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 4,516.8 | 642.1 | 7.03× faster |
| Output reuse: nansum | 512 × 3, float64 | 13,613.8 | 1,926.7 | 7.07× faster |
| zeros like | 1,024 elements | 1,289.0 | 182.4 | 7.07× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 2,640.5 | 373.0 | 7.08× faster |
| random.uniform | 3 elements | 1,706.6 | 238.6 | 7.15× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 2,606.0 | 364.0 | 7.16× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 4,283.5 | 598.0 | 7.16× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 17,710.0 | 2,466.5 | 7.18× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 62,100.0 | 8,599.9 | 7.22× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 7,479.5 | 1,035.5 | 7.22× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 2,291.0 | 317.0 | 7.23× faster |
| cumsum | 3 elements | 1,335.6 | 184.7 | 7.23× faster |
| Output reuse: amin | 512 × 3, float64 | 18,962.7 | 2,620.9 | 7.24× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 4,310.5 | 595.0 | 7.24× faster |
| indices | 2 × 2 | 2,279.8 | 314.4 | 7.25× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 3,088.5 | 424.5 | 7.28× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 4,187.5 | 575.5 | 7.28× faster |
| unique: return index, return counts, return inverse | 512 elements | 33,587.3 | 4,596.7 | 7.31× faster |
| var | 1,024 elements | 9,763.5 | 1,334.3 | 7.32× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 63,269.7 | 8,630.2 | 7.33× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,692.5 | 363.0 | 7.42× faster |
| std | 1,024 elements | 10,391.2 | 1,393.1 | 7.46× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,516.2 | 201.9 | 7.51× faster |
| Arguments: unique options | 512 elements | 33,675.1 | 4,443.8 | 7.58× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 5,927.7 | 781.7 | 7.58× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 7,553.0 | 988.0 | 7.64× faster |
| diagflat | 32 elements | 4,070.9 | 528.3 | 7.71× faster |
| nansum | 1,024 elements, finite/NaN | 7,044.1 | 912.5 | 7.72× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 21,649.0 | 2,799.5 | 7.73× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 3,154.5 | 407.5 | 7.74× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,928.3 | 247.1 | 7.80× faster |
| zeros like | 3 elements | 939.6 | 119.7 | 7.85× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 2,722.0 | 346.0 | 7.87× faster |
| dot | 3 elements | 558.0 | 70.8 | 7.88× faster |
| Output reuse: logical and | 8 × 3, float64 | 1,713.7 | 216.5 | 7.92× faster |
| mean | 1,024 elements | 2,553.0 | 321.9 | 7.93× faster |
| 3D vector dot product | pre-existing rows | 555.4 | 69.9 | 7.95× faster |
| isneginf | 3 elements | 1,230.3 | 154.5 | 7.96× faster |
| Output reuse: sum | 8 × 3, float64 | 2,148.3 | 268.7 | 8.00× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,907.0 | 362.0 | 8.03× faster |
| mean method: out | 8 × 4 × 3, float64 | 4,639.2 | 577.3 | 8.04× faster |
| 2D vector dot product | pre-existing rows | 555.5 | 69.1 | 8.04× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 2,720.0 | 337.5 | 8.06× faster |
| Arguments: argsort descending | 512 × 3, float64 | 13,081.1 | 1,617.4 | 8.09× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 4,808.5 | 593.6 | 8.10× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,692.5 | 329.5 | 8.17× faster |
| Output reuse: amax | 512 × 3, float64 | 19,062.3 | 2,328.5 | 8.19× faster |
| Output reuse: logical and | 512 × 3, float64 | 3,691.2 | 450.3 | 8.20× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 4,739.5 | 575.0 | 8.24× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 8,182.5 | 992.5 | 8.24× faster |
| Output reuse: nanmin | 512 × 3, float64 | 20,216.9 | 2,449.7 | 8.25× faster |
| clip | 3 elements | 1,859.9 | 225.3 | 8.26× faster |
| Output reuse: logical xor | 8 × 3, float64 | 1,756.6 | 212.5 | 8.27× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,459.6 | 175.4 | 8.32× faster |
| Output reuse: nanmax | 512 × 3, float64 | 20,199.8 | 2,426.0 | 8.33× faster |
| prod | 3 elements | 1,272.6 | 152.5 | 8.34× faster |
| any | 3 elements | 1,753.0 | 209.9 | 8.35× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 3,364.5 | 402.0 | 8.37× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 8,661.0 | 1,034.2 | 8.37× faster |
| diagflat | 3 elements | 3,619.5 | 432.0 | 8.38× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,629.5 | 313.0 | 8.40× faster |
| ones | 3 elements | 930.0 | 110.7 | 8.40× faster |
| operator.divmod | 1,024 elements | 10,051.9 | 1,196.1 | 8.40× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,870.5 | 341.5 | 8.41× faster |
| sort | 1,024 elements, non-monotonic, repeated | 20,079.2 | 2,377.7 | 8.44× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,793.5 | 330.5 | 8.45× faster |
| integer divmod | 1,024 elements, int64 | 10,048.1 | 1,179.9 | 8.52× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 31,397.4 | 3,678.0 | 8.54× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 4,801.7 | 558.3 | 8.60× faster |
| Output reuse: amin | 8 × 3, float64 | 2,262.5 | 262.7 | 8.61× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,884.5 | 334.5 | 8.62× faster |
| Output reuse: amax | 8 × 3, float64 | 2,277.7 | 260.0 | 8.76× faster |
| unique: return index | 8 elements | 4,958.5 | 565.6 | 8.77× faster |
| Output reuse: take | 8 × 3, float64 | 1,757.6 | 199.1 | 8.83× faster |
| Output reuse: prod | 8 × 3, float64 | 2,127.4 | 240.2 | 8.86× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,736.5 | 308.5 | 8.87× faster |
| linalg.det | 3 × 3 | 2,335.8 | 263.1 | 8.88× faster |
| cumprod | 3 elements | 1,235.4 | 139.0 | 8.89× faster |
| determinant | 3 × 3 | 2,340.0 | 262.7 | 8.91× faster |
| Output reuse: isneginf | 8 × 3, float64 | 1,331.8 | 149.3 | 8.92× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,762.5 | 307.5 | 8.98× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,663.5 | 296.0 | 9.00× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,750.0 | 305.5 | 9.00× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,617.5 | 290.5 | 9.01× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 5,262.8 | 582.6 | 9.03× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,877.5 | 318.0 | 9.05× faster |
| Arguments: index memoryview | 8 × 3, float64 | 1,704.2 | 188.3 | 9.05× faster |
| squared length | 3 elements | 577.8 | 63.8 | 9.06× faster |
| Output reuse: logical or | 8 × 3, float64 | 1,733.8 | 191.3 | 9.06× faster |
| Output reuse: prod | 512 × 3, float64 | 8,966.5 | 985.7 | 9.10× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 27,971.5 | 3,065.0 | 9.13× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,377.0 | 369.0 | 9.15× faster |
| Output reuse: all | 8 × 3, float64 | 2,214.9 | 239.4 | 9.25× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 27,074.8 | 2,907.2 | 9.31× faster |
| linspace: dtype=int64 | 8 samples | 6,483.2 | 696.1 | 9.31× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 15,782.5 | 1,690.0 | 9.34× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 28,285.5 | 3,022.5 | 9.36× faster |
| 3D vector squared length | pre-existing rows | 598.0 | 63.9 | 9.36× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 15,425.0 | 1,646.5 | 9.37× faster |
| 2D vector squared length | pre-existing rows | 600.2 | 64.0 | 9.38× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,635.5 | 281.0 | 9.38× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 15,017.5 | 1,599.0 | 9.39× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 15,449.5 | 1,641.0 | 9.41× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 21,263.0 | 2,235.0 | 9.51× faster |
| Output reuse: any | 8 × 3, float64 | 2,211.7 | 231.7 | 9.55× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 9,194.5 | 962.1 | 9.56× faster |
| unique with inverse indices | 512 elements, int64, reversed | 30,755.0 | 3,214.0 | 9.57× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,702.0 | 282.0 | 9.58× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 5,364.4 | 558.7 | 9.60× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 20,650.2 | 2,141.8 | 9.64× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 15,515.5 | 1,604.0 | 9.67× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 21,069.6 | 2,156.3 | 9.77× faster |
| mean function: out | 8 × 4 × 3, float64 | 5,322.0 | 541.4 | 9.83× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,640.0 | 268.0 | 9.85× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 5,951.3 | 598.8 | 9.94× faster |
| any | 1,024 elements | 2,108.4 | 210.0 | 10.04× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,875.5 | 286.0 | 10.05× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,448.0 | 338.5 | 10.19× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,564.5 | 251.0 | 10.22× faster |
| Arguments: sort descending | 8 × 3, float64 | 2,704.3 | 263.6 | 10.26× faster |
| isposinf | 3 elements | 1,579.9 | 153.6 | 10.29× faster |
| linspace: dtype=float64 | 8 samples | 5,540.7 | 537.6 | 10.31× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 2,011.2 | 192.2 | 10.46× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 5,567.4 | 520.9 | 10.69× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 15,451.5 | 1,438.5 | 10.74× faster |
| linspace: dtype=bool | 8 samples | 5,960.2 | 553.8 | 10.76× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,912.4 | 177.3 | 10.79× faster |
| linspace: endpoint=False | 8 samples | 4,266.9 | 390.6 | 10.92× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,672.5 | 150.8 | 11.09× faster |
| unravel index | 1,024 elements | 15,410.8 | 1,365.0 | 11.29× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 17,676.5 | 1,504.7 | 11.75× faster |
| mean | 3 elements | 2,168.1 | 181.7 | 11.93× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 13,216.5 | 1,106.0 | 11.95× faster |
| sum | 3 elements | 1,349.2 | 112.7 | 11.97× faster |
| amax | 3 elements | 1,314.0 | 109.6 | 11.99× faster |
| amin | 3 elements | 1,316.4 | 109.6 | 12.01× faster |
| linspace: retstep=True | 8 samples | 5,040.9 | 419.4 | 12.02× faster |
| nansum | 3 elements, finite/NaN | 3,579.1 | 297.6 | 12.03× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 13,231.0 | 1,099.5 | 12.03× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 3,182.2 | 263.1 | 12.10× faster |
| vector norm: ord=3, axis=0 | 8 elements | 4,220.4 | 348.0 | 12.13× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 6,835.4 | 563.1 | 12.14× faster |
| Output reuse: nanmin | 8 × 3, float64 | 3,242.5 | 266.7 | 12.16× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 2,362.1 | 194.2 | 12.16× faster |
| integer remainder | 1,024 elements, int64 | 8,467.2 | 692.9 | 12.22× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 12,888.5 | 1,054.5 | 12.22× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 4,223.3 | 343.3 | 12.30× faster |
| Output reuse: nanmax | 8 × 3, float64 | 3,261.8 | 265.1 | 12.30× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 13,256.0 | 1,065.5 | 12.44× faster |
| roll | 1,024 elements | 6,340.8 | 507.6 | 12.49× faster |
| tile | 3 elements | 2,401.9 | 191.9 | 12.52× faster |
| integer mod | 1,024 elements, int64 | 8,466.4 | 676.1 | 12.52× faster |
| integer operator.remainder | 1,024 elements, int64 | 8,494.2 | 665.5 | 12.76× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 60,512.3 | 4,735.0 | 12.78× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 60,677.6 | 4,670.4 | 12.99× faster |
| integer floor divide | 1,024 elements, int64 | 8,315.7 | 638.8 | 13.02× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 63,083.0 | 4,821.5 | 13.08× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 63,400.5 | 4,834.2 | 13.11× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 61,697.1 | 4,693.4 | 13.15× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 14,209.5 | 1,073.0 | 13.24× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 63,800.2 | 4,781.4 | 13.34× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 14,312.5 | 1,069.5 | 13.38× faster |
| linalg.norm | 3 elements | 1,090.4 | 81.4 | 13.40× faster |
| 3D vector length (norm) | pre-existing rows | 1,095.6 | 81.4 | 13.46× faster |
| unique with inverse indices | 512 elements, float64, reversed | 29,930.0 | 2,221.0 | 13.48× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 64,093.9 | 4,744.0 | 13.51× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 14,171.0 | 1,048.5 | 13.52× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 64,485.9 | 4,769.1 | 13.52× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 14,214.5 | 1,044.5 | 13.61× faster |
| operator.floordiv | 1,024 elements | 8,351.7 | 613.5 | 13.61× faster |
| 2D vector length (norm) | pre-existing rows | 1,096.5 | 80.5 | 13.62× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 64,698.2 | 4,673.7 | 13.84× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 68,619.1 | 4,935.1 | 13.90× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 28,132.5 | 2,019.0 | 13.93× faster |
| Output reuse: any | 512 × 3, float64 | 7,935.5 | 563.5 | 14.08× faster |
| random.seed | seed value | 1,376.0 | 97.0 | 14.19× faster |
| argwhere | 3 elements | 2,117.5 | 148.5 | 14.26× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 17,004.9 | 1,191.1 | 14.28× faster |
| distance | 3 elements | 1,641.4 | 113.5 | 14.46× faster |
| unique: axis=0, return counts | 512 × 2 | 197,957.5 | 13,683.3 | 14.47× faster |
| 3D vector distance | pre-existing rows | 1,651.9 | 113.6 | 14.54× faster |
| 2D vector distance | pre-existing rows | 1,661.8 | 112.3 | 14.80× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 13,404.7 | 896.1 | 14.96× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 69,554.2 | 4,639.6 | 14.99× faster |
| linspace: array endpoints, axis=1 | 512 samples | 24,434.1 | 1,623.8 | 15.05× faster |
| roll | 3 elements | 5,664.5 | 374.8 | 15.11× faster |
| Output reuse: logical or | 512 × 3, float64 | 2,998.8 | 198.2 | 15.13× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 28,921.0 | 1,911.0 | 15.13× faster |
| squared distance | 3 elements | 1,124.5 | 73.7 | 15.26× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 28,914.0 | 1,895.0 | 15.26× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 12,448.0 | 811.5 | 15.34× faster |
| 3D vector squared distance | pre-existing rows | 1,115.4 | 72.7 | 15.34× faster |
| unique: axis=0, return index | 512 × 2 | 208,058.1 | 13,550.4 | 15.35× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,224.5 | 335.5 | 15.57× faster |
| vector norm: ord=0, axis=0 | 8 elements | 2,664.4 | 168.8 | 15.78× faster |
| normalize | 3 elements | 1,875.0 | 118.5 | 15.82× faster |
| Output reuse: mean | 8 × 3, float64 | 4,270.6 | 269.1 | 15.87× faster |
| 2D vector squared distance | pre-existing rows | 1,122.8 | 70.6 | 15.90× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 74,158.5 | 4,641.7 | 15.98× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 12,599.5 | 787.5 | 16.00× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 12,616.0 | 783.0 | 16.11× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 3,883.0 | 240.0 | 16.18× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 12,309.0 | 757.0 | 16.26× faster |
| all | 3 elements | 2,057.4 | 125.4 | 16.41× faster |
| random.randint | 3 elements | 4,570.8 | 276.8 | 16.51× faster |
| 3D vector normalization | pre-existing rows | 1,966.0 | 118.6 | 16.58× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 235,464.8 | 14,147.1 | 16.64× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,043.0 | 299.5 | 16.84× faster |
| 2D vector normalization | pre-existing rows | 2,009.1 | 117.6 | 17.08× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,205.5 | 362.5 | 17.12× faster |
| mean method: out | 512 × 4 × 3, float64 | 61,657.4 | 3,584.4 | 17.20× faster |
| nanmin | 3 elements, finite/NaN | 2,315.6 | 134.2 | 17.25× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 4,039.5 | 234.0 | 17.26× faster |
| Output reuse: var | 8 × 3, float64 | 10,403.1 | 601.1 | 17.31× faster |
| nanmax | 3 elements, finite/NaN | 2,358.5 | 135.6 | 17.39× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 13,661.0 | 783.0 | 17.45× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 61,572.4 | 3,520.8 | 17.49× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 13,393.0 | 765.5 | 17.50× faster |
| unique | 1,024 elements | 10,801.1 | 601.1 | 17.97× faster |
| mean function: out | 512 × 4 × 3, float64 | 62,642.3 | 3,479.2 | 18.00× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 62,879.0 | 3,470.8 | 18.12× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 13,384.5 | 737.0 | 18.16× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 4,257.5 | 233.0 | 18.27× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 347,405.3 | 18,976.6 | 18.31× faster |
| Output reuse: std | 8 × 3, float64 | 10,963.5 | 597.9 | 18.34× faster |
| linspace | 3 elements | 4,652.3 | 251.9 | 18.47× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 13,839.5 | 748.5 | 18.49× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 3,568.7 | 192.9 | 18.50× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,138.0 | 326.5 | 18.80× faster |
| unique: return counts | 8 elements | 9,864.7 | 496.9 | 19.85× faster |
| sum function: out | 512 × 4 × 3, float64 | 58,541.3 | 2,923.0 | 20.03× faster |
| Output reuse: nansum | 8 × 3, float64 | 5,351.4 | 260.3 | 20.56× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 11,649.5 | 563.5 | 20.67× faster |
| linspace: array endpoints, axis=1 | 8 samples | 16,256.6 | 782.5 | 20.78× faster |
| Arguments: unique equal nan | 8 elements | 9,664.8 | 464.8 | 20.79× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 24,453.0 | 1,165.0 | 20.99× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 11,641.0 | 542.0 | 21.48× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 25,139.0 | 1,168.5 | 21.51× faster |
| Arguments: var ddof | 8 × 3, float64 | 10,863.2 | 504.2 | 21.55× faster |
| Array protocol: contains | 3 int64 elements | 1,485.2 | 67.4 | 22.04× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 12,082.5 | 537.5 | 22.48× faster |
| Arguments: std ddof | 8 × 3, float64 | 11,422.8 | 485.9 | 23.51× faster |
| Arguments: var correction | 8 × 3, float64 | 10,728.6 | 456.0 | 23.53× faster |
| unique: return index, return counts, return inverse | 8 elements | 19,580.7 | 805.3 | 24.31× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 12,142.5 | 489.5 | 24.81× faster |
| Arguments: var dtype | 8 × 3, float64 | 11,157.1 | 440.2 | 25.35× faster |
| Arguments: unique options | 8 elements | 19,699.4 | 763.3 | 25.81× faster |
| Arguments: std correction | 8 × 3, float64 | 11,121.0 | 425.2 | 26.15× faster |
| unique with inverse indices | 8 elements, int64, reversed | 13,429.0 | 508.5 | 26.41× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 13,440.0 | 503.0 | 26.72× faster |
| isclose | 3 elements | 13,541.3 | 502.4 | 26.95× faster |
| in-place mod | 1,024 elements | 9,159.5 | 336.0 | 27.26× faster |
| Arguments: std dtype | 8 × 3, float64 | 11,873.3 | 422.6 | 28.10× faster |
| sum method: out | 512 × 4 × 3, float64 | 57,351.5 | 2,019.5 | 28.40× faster |
| unique | 3 elements | 8,084.0 | 279.9 | 28.88× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 57,654.1 | 1,984.6 | 29.05× faster |
| unique with inverse indices | 8 elements, float64, reversed | 15,391.5 | 528.0 | 29.15× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 15,256.5 | 506.5 | 30.12× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 59,230.4 | 1,963.5 | 30.17× faster |
| allclose | 3 elements | 15,152.9 | 352.8 | 42.95× faster |
| std | 3 elements | 8,975.6 | 207.0 | 43.36× faster |
| unique: axis=0, return index | 8 × 2 | 34,001.7 | 673.1 | 50.52× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 44,327.3 | 859.1 | 51.60× faster |
| var | 3 elements | 8,371.4 | 154.6 | 54.15× faster |
| unique: axis=0, return counts | 8 × 2 | 41,320.3 | 690.1 | 59.88× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 53,897.9 | 887.2 | 60.75× faster |
| cross | 3 elements | 15,096.5 | 125.1 | 120.68× faster |
| 3D vector cross product | pre-existing rows | 15,310.8 | 125.7 | 121.80× faster |
| Array protocol: repr | 3 int64 elements | 19,628.8 | 100.1 | 196.09× faster |
| coplanar | 4 points | 19,851.5 | 68.2 | 291.08× faster |
| coplanar | 1,024 points | 1,089,066.2 | 1,697.7 | 641.50× faster |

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
