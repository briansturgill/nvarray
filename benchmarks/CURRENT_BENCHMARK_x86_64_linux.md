# nvarray full benchmark (x86_64, linux)

**2026-12-16 07:57 MST** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1991/1997**
Median nvarray vs NumPy: **3.20× faster** · Average nvarray vs NumPy: **5.25× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| ascontiguousarray **NumPy wins** | 1,024 elements | 83.1 | 88.6 | 1.07× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 83.4 | 88.7 | 1.06× slower |
| asarray **NumPy wins** | 1,024 elements | 83.2 | 86.6 | 1.04× slower |
| asarray **NumPy wins** | 3 elements | 83.1 | 86.4 | 1.04× slower |
| Array protocol: len **NumPy wins** | 1,024 int64 elements | 46.9 | 47.1 | 1.00× slower |
| divmod **NumPy wins** | 1,024 elements | 10,209.3 | 10,210.0 | 1.00× slower |
| Arguments: bincount weights | 512 elements | 1,050.1 | 1,043.4 | 1.01× faster |
| Array protocol: len | 3 int64 elements | 47.3 | 46.9 | 1.01× faster |
| Output reuse: power | 512 × 3, float64 | 25,145.8 | 24,816.8 | 1.01× faster |
| Array method: tobytes | 1,024 elements | 214.6 | 204.8 | 1.05× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 63,157.7 | 60,263.1 | 1.05× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 22,669.4 | 21,312.2 | 1.06× faster |
| Array method: tolist | 1,024 elements | 14,232.5 | 13,163.4 | 1.08× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 70,881.3 | 64,913.1 | 1.09× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 2,729.8 | 2,487.7 | 1.10× faster |
| Array method: transpose | 3 elements | 236.9 | 213.9 | 1.11× faster |
| Array method: tolist | 3 elements | 124.5 | 112.2 | 1.11× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 141.9 | 127.1 | 1.12× faster |
| Arguments: array copy | 8 × 3, float64 | 140.1 | 124.5 | 1.13× faster |
| Array method: transpose | 1,024 elements | 235.5 | 208.6 | 1.13× faster |
| Arguments: asarray copy | 8 × 3, float64 | 137.5 | 120.6 | 1.14× faster |
| Arguments: asarray copy | 512 × 3, float64 | 137.6 | 120.4 | 1.14× faster |
| Arguments: array copy | 512 × 3, float64 | 140.1 | 122.5 | 1.14× faster |
| Array protocol: reversed | 3 int64 elements | 284.8 | 246.7 | 1.15× faster |
| Array method: reshape | 1,024 elements | 206.5 | 178.2 | 1.16× faster |
| Array method: tolist.rows | 3 × 3 float64 | 176.2 | 149.3 | 1.18× faster |
| Array method: tobytes | 3 elements | 107.5 | 86.9 | 1.24× faster |
| Output reuse: sqrt | 512 × 3, float64 | 1,575.9 | 1,269.3 | 1.24× faster |
| Output reuse: invert | 512 × 3, int64 | 669.6 | 531.4 | 1.26× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 3,142.8 | 2,486.9 | 1.26× faster |
| trunc | 3 elements | 400.1 | 315.6 | 1.27× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 65,285.8 | 51,451.5 | 1.27× faster |
| integer maximum | 1,024 elements, int64 | 714.7 | 562.2 | 1.27× faster |
| vector norm: ord=3, axis=0 | 512 elements | 12,738.8 | 10,010.8 | 1.27× faster |
| Output reuse: degrees | 8 × 3, float64 | 403.2 | 315.6 | 1.28× faster |
| floor divide | 3 elements | 398.8 | 310.4 | 1.28× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 58,441.8 | 45,459.8 | 1.29× faster |
| integer minimum | 1,024 elements, int64 | 728.5 | 563.8 | 1.29× faster |
| Arguments: astype copy | 8 × 3, float64 | 157.3 | 121.1 | 1.30× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 929.0 | 698.0 | 1.33× faster |
| Output reuse: floor | 512 × 3, float64 | 750.2 | 563.6 | 1.33× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 950.0 | 707.5 | 1.34× faster |
| Output reuse: square | 8 × 3, float64 | 389.3 | 289.7 | 1.34× faster |
| Output reuse: ceil | 512 × 3, float64 | 754.5 | 560.9 | 1.35× faster |
| Output reuse: trunc | 8 × 3, float64 | 388.9 | 288.9 | 1.35× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 12,720.0 | 9,409.8 | 1.35× faster |
| Arguments: astype copy | 512 × 3, float64 | 157.8 | 116.6 | 1.35× faster |
| sqrt | 1,024 elements | 1,186.1 | 858.4 | 1.38× faster |
| Array method: all | 1,024 elements | 1,285.2 | 926.9 | 1.39× faster |
| Output reuse: hypot | 512 × 3, float64 | 12,575.3 | 9,030.8 | 1.39× faster |
| square | 3 elements | 403.6 | 289.5 | 1.39× faster |
| Output reuse: divide | 512 × 3, float64 | 1,467.4 | 1,050.1 | 1.40× faster |
| isfinite | 1,024 elements | 617.8 | 440.6 | 1.40× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 972.5 | 693.5 | 1.40× faster |
| hypot | 1,024 elements | 9,246.1 | 6,570.0 | 1.41× faster |
| Array method: ravel | 3 elements | 138.4 | 97.6 | 1.42× faster |
| Array method: ravel | 1,024 elements | 138.5 | 97.6 | 1.42× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 1,091.5 | 769.0 | 1.42× faster |
| indices | 32 × 32 | 3,215.3 | 2,257.6 | 1.42× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,654.0 | 1,161.0 | 1.42× faster |
| Output reuse: arccos | 8 × 3, float64 | 532.0 | 366.2 | 1.45× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,262.5 | 867.5 | 1.46× faster |
| Output reuse: cos | 8 × 3, float64 | 530.7 | 364.4 | 1.46× faster |
| Output reuse: sinh | 8 × 3, float64 | 730.8 | 500.9 | 1.46× faster |
| float64 | scalar 1,024 | 133.8 | 91.6 | 1.46× faster |
| Output reuse: abs | 512 × 3, float64 | 777.4 | 527.4 | 1.47× faster |
| negative | 1,024 elements | 564.3 | 382.7 | 1.47× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,413.0 | 957.0 | 1.48× faster |
| subtract | 1,024 elements | 806.0 | 544.5 | 1.48× faster |
| float64 | scalar 3 | 134.7 | 90.7 | 1.49× faster |
| floor | 1,024 elements | 624.4 | 419.7 | 1.49× faster |
| Arguments: stack dtype | 512 × 3, float64 | 3,789.9 | 2,542.5 | 1.49× faster |
| sqrt out | 512 elements | 784.5 | 524.4 | 1.50× faster |
| iterable | 1,024 elements | 124.6 | 83.1 | 1.50× faster |
| iterable | 3 elements | 123.9 | 82.6 | 1.50× faster |
| integer true divide | 1,024 elements, int64 | 2,358.1 | 1,562.7 | 1.51× faster |
| ceil | 1,024 elements | 638.4 | 423.0 | 1.51× faster |
| Array method: reshape | 3 elements | 237.8 | 157.0 | 1.51× faster |
| abs | 1,024 elements | 577.8 | 381.4 | 1.51× faster |
| Output reuse: tan | 8 × 3, float64 | 550.9 | 363.5 | 1.52× faster |
| Output reuse: divmod | 8 × 3, float64 | 1,345.6 | 886.8 | 1.52× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 823.3 | 540.9 | 1.52× faster |
| equal | 1,024 elements | 530.2 | 343.8 | 1.54× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 1,822.0 | 1,178.5 | 1.55× faster |
| Output reuse: isinf | 512 × 3, float64 | 669.6 | 432.8 | 1.55× faster |
| integer negative | 1,024 elements, int64 | 529.8 | 341.4 | 1.55× faster |
| Output reuse: floor divide | 8 × 3, float64 | 859.1 | 549.2 | 1.56× faster |
| normalize | 1,024 elements | 2,710.0 | 1,732.1 | 1.56× faster |
| Arguments: empty like shape | 8 × 3, float64 | 389.6 | 248.2 | 1.57× faster |
| true divide | 1,024 elements | 972.8 | 619.3 | 1.57× faster |
| Output reuse: isfinite | 512 × 3, float64 | 681.9 | 433.6 | 1.57× faster |
| integer divide | 1,024 elements, int64 | 2,459.6 | 1,562.8 | 1.57× faster |
| Output reuse: sin | 8 × 3, float64 | 558.6 | 354.2 | 1.58× faster |
| divide | 1,024 elements | 976.9 | 618.3 | 1.58× faster |
| Output reuse: power | 8 × 3, float64 | 1,074.4 | 679.3 | 1.58× faster |
| nvarray | 3 elements | 168.9 | 105.3 | 1.60× faster |
| Output reuse: trunc | 512 × 3, float64 | 761.0 | 473.7 | 1.61× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 1,234.4 | 766.2 | 1.61× faster |
| zeros | 3 elements | 169.0 | 104.8 | 1.61× faster |
| Arguments: stack axis | 512 × 3, float64 | 5,530.4 | 3,408.4 | 1.62× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 894.5 | 549.5 | 1.63× faster |
| integer operator.true divide | 1,024 elements, int64 | 2,506.9 | 1,534.3 | 1.63× faster |
| empty | 3 elements | 166.9 | 102.1 | 1.63× faster |
| log | 1,024 elements | 6,104.0 | 3,726.7 | 1.64× faster |
| add | 3 elements | 369.6 | 225.6 | 1.64× faster |
| Arguments: astype dtype | 512 × 3, float64 | 1,078.2 | 650.8 | 1.66× faster |
| absolute | 1,024 elements | 632.5 | 381.5 | 1.66× faster |
| integer subtract | 1,024 elements, int64 | 744.5 | 448.5 | 1.66× faster |
| ndim | 3 elements | 180.0 | 108.4 | 1.66× faster |
| ndim | 1,024 elements | 180.0 | 107.9 | 1.67× faster |
| Array protocol: unpickle | 1,024 int64 elements | 3,376.5 | 2,013.7 | 1.68× faster |
| Output reuse: log | 512 × 3, float64 | 8,846.5 | 5,252.7 | 1.68× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 945.5 | 561.0 | 1.69× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 17,178.0 | 10,191.5 | 1.69× faster |
| trunc | 1,024 elements | 660.1 | 391.3 | 1.69× faster |
| Output reuse: remainder | 8 × 3, float64 | 840.8 | 496.7 | 1.69× faster |
| integer operator.negative | 1,024 elements, int64 | 560.7 | 329.8 | 1.70× faster |
| array | 3 elements | 318.7 | 187.0 | 1.70× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 893.0 | 523.5 | 1.71× faster |
| Output reuse: log | 8 × 3, float64 | 534.1 | 312.3 | 1.71× faster |
| Array method: min | 1,024 elements | 713.3 | 416.8 | 1.71× faster |
| exp | 1,024 elements | 5,981.1 | 3,486.2 | 1.72× faster |
| Array method: astype | 1,024 elements | 799.6 | 465.7 | 1.72× faster |
| Output reuse: right shift | 512 × 3, int64 | 1,274.7 | 736.9 | 1.73× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,241.0 | 715.0 | 1.74× faster |
| greater | 1,024 elements | 550.8 | 315.7 | 1.74× faster |
| nvarray | 1,024 elements | 292.7 | 167.7 | 1.75× faster |
| zeros | 1,024 elements | 320.6 | 183.5 | 1.75× faster |
| multiply | 3 elements | 369.8 | 211.6 | 1.75× faster |
| Array protocol: unpickle | 3 int64 elements | 2,770.0 | 1,584.2 | 1.75× faster |
| Output reuse: clip | 512 × 3, float64 | 2,536.6 | 1,450.3 | 1.75× faster |
| Output reuse: exp | 8 × 3, float64 | 532.5 | 304.4 | 1.75× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 1,096.4 | 623.9 | 1.76× faster |
| less equal | 1,024 elements | 603.5 | 342.9 | 1.76× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,386.0 | 1,919.0 | 1.76× faster |
| Output reuse: exp | 512 × 3, float64 | 8,680.5 | 4,905.0 | 1.77× faster |
| empty like | 3 elements | 279.1 | 157.6 | 1.77× faster |
| size | 3 elements | 219.6 | 123.2 | 1.78× faster |
| bincount | 3 elements | 348.5 | 195.4 | 1.78× faster |
| empty | 1,024 elements | 214.3 | 120.1 | 1.78× faster |
| Output reuse: signbit | 512 × 3, float64 | 594.6 | 332.7 | 1.79× faster |
| Array method: max | 1,024 elements | 711.7 | 398.2 | 1.79× faster |
| column stack | 1,024 elements | 2,572.8 | 1,438.8 | 1.79× faster |
| size | 1,024 elements | 219.8 | 122.8 | 1.79× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 3,786.5 | 2,113.5 | 1.79× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 2,244.5 | 1,252.0 | 1.79× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 1,616.0 | 897.5 | 1.80× faster |
| frombuffer.writable | 1,024 elements | 233.9 | 129.9 | 1.80× faster |
| fromiter | 3 elements | 532.9 | 295.2 | 1.81× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 17,274.0 | 9,566.0 | 1.81× faster |
| subtract | 3 elements | 368.1 | 203.8 | 1.81× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 376.5 | 208.1 | 1.81× faster |
| greater equal | 1,024 elements | 569.6 | 314.3 | 1.81× faster |
| in-place floor divide | 1,024 elements | 2,053.5 | 1,133.0 | 1.81× faster |
| vector norm: ord=2, axis=0 | 512 elements | 2,450.4 | 1,348.8 | 1.82× faster |
| Output reuse: add | 512 × 3, float64 | 1,031.4 | 567.5 | 1.82× faster |
| less | 1,024 elements | 574.9 | 315.8 | 1.82× faster |
| Arguments: round decimals | 8 × 3, float64 | 2,315.1 | 1,271.1 | 1.82× faster |
| not equal | 1,024 elements | 575.8 | 316.1 | 1.82× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,820.0 | 2,645.0 | 1.82× faster |
| Output reuse: arctan | 8 × 3, float64 | 511.1 | 280.3 | 1.82× faster |
| random.rand | 1,024 elements | 6,166.4 | 3,379.8 | 1.82× faster |
| integer operator.subtract | 1,024 elements, int64 | 794.8 | 435.1 | 1.83× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 8,846.0 | 4,842.0 | 1.83× faster |
| concatenate | 1,024 elements | 986.6 | 540.0 | 1.83× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 8,965.5 | 4,890.5 | 1.83× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,667.0 | 909.0 | 1.83× faster |
| Output reuse: subtract | 512 × 3, float64 | 1,028.5 | 560.5 | 1.83× faster |
| Output reuse: arcsin | 8 × 3, float64 | 525.1 | 285.6 | 1.84× faster |
| where | 1,024 elements | 1,697.3 | 922.3 | 1.84× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,484.5 | 805.5 | 1.84× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 2,203.0 | 1,194.5 | 1.84× faster |
| Arguments: bincount weights | 8 elements | 531.8 | 287.9 | 1.85× faster |
| integer add | 1,024 elements, int64 | 730.8 | 394.9 | 1.85× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 1,419.7 | 766.4 | 1.85× faster |
| Arguments: empty like shape | 512 × 3, float64 | 457.7 | 246.8 | 1.85× faster |
| Output reuse: multiply | 512 × 3, float64 | 1,030.7 | 553.4 | 1.86× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,803.0 | 2,576.5 | 1.86× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,058.0 | 567.5 | 1.86× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 17,540.5 | 9,399.0 | 1.87× faster |
| isinf | 1,024 elements | 607.5 | 324.7 | 1.87× faster |
| Output reuse: negative | 512 × 3, float64 | 774.1 | 413.5 | 1.87× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 954.0 | 509.5 | 1.87× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,329.5 | 710.0 | 1.87× faster |
| interp.periodic | 1,024 elements | 37,955.8 | 20,254.2 | 1.87× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 1,005.0 | 535.0 | 1.88× faster |
| integer operator.add | 1,024 elements, int64 | 723.5 | 384.4 | 1.88× faster |
| 3D vector addition | pre-existing rows | 399.5 | 212.1 | 1.88× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 1,725.5 | 915.5 | 1.88× faster |
| frombuffer.writable | 3 elements | 245.6 | 130.2 | 1.89× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,522.0 | 806.0 | 1.89× faster |
| Output reuse: log1p | 8 × 3, float64 | 566.5 | 299.5 | 1.89× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,710.0 | 903.0 | 1.89× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,180.0 | 622.5 | 1.90× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 2,240.3 | 1,180.6 | 1.90× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,300.0 | 685.0 | 1.90× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,445.0 | 761.0 | 1.90× faster |
| Array method: copy | 3 elements | 241.3 | 127.0 | 1.90× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 25,221.2 | 13,250.1 | 1.90× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,454.0 | 763.5 | 1.90× faster |
| Array method: flatten | 3 elements | 246.5 | 128.9 | 1.91× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 2,242.5 | 1,172.5 | 1.91× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 25,441.0 | 13,288.9 | 1.91× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,146.0 | 596.5 | 1.92× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 25,947.8 | 13,496.5 | 1.92× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,598.5 | 830.5 | 1.92× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 780.9 | 405.7 | 1.92× faster |
| squeeze | 1 × 16 × 64 | 282.1 | 146.5 | 1.93× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,512.5 | 785.0 | 1.93× faster |
| Output reuse: log2 | 8 × 3, float64 | 558.5 | 289.8 | 1.93× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,457.0 | 754.0 | 1.93× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 8,716.0 | 4,502.0 | 1.94× faster |
| Arguments: fromiter count | 8 Python integers | 708.1 | 365.2 | 1.94× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 1,034.5 | 533.0 | 1.94× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,913.5 | 1,500.5 | 1.94× faster |
| Output reuse: expm1 | 8 × 3, float64 | 550.8 | 283.4 | 1.94× faster |
| Array protocol: pickle | 1,024 int64 elements | 4,531.1 | 2,325.2 | 1.95× faster |
| 2D vector addition | pre-existing rows | 413.1 | 211.5 | 1.95× faster |
| signbit | 1,024 elements | 555.4 | 284.2 | 1.95× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 1,439.2 | 736.2 | 1.95× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 3,944.5 | 2,017.5 | 1.96× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 8,908.0 | 4,555.5 | 1.96× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 3,959.5 | 2,017.0 | 1.96× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 1,024.0 | 521.0 | 1.97× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,353.5 | 688.5 | 1.97× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,528.5 | 777.0 | 1.97× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,499.5 | 761.5 | 1.97× faster |
| fabs | 3 elements | 389.7 | 197.5 | 1.97× faster |
| bitwise invert | 1,024 elements | 579.1 | 293.4 | 1.97× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,172.5 | 594.0 | 1.97× faster |
| arctan2 | 3 elements | 399.9 | 202.5 | 1.97× faster |
| invert | 1,024 elements | 578.1 | 292.7 | 1.98× faster |
| sinh | 3 elements | 418.8 | 211.9 | 1.98× faster |
| Output reuse: concatenate | 8 × 3, float64 | 785.6 | 397.3 | 1.98× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,376.0 | 695.0 | 1.98× faster |
| arcsinh | 3 elements | 425.1 | 214.7 | 1.98× faster |
| integer greater | 1,024 elements, int64 | 654.0 | 330.1 | 1.98× faster |
| sin out | 8 elements | 432.5 | 218.2 | 1.98× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 537.1 | 270.5 | 1.99× faster |
| bitwise not | 1,024 elements | 579.2 | 291.7 | 1.99× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,328.5 | 669.0 | 1.99× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,942.0 | 1,479.0 | 1.99× faster |
| 2D vector component-wise multiplication | pre-existing rows | 399.4 | 200.6 | 1.99× faster |
| where(condition): 1d | 512 elements | 1,470.7 | 735.1 | 2.00× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,511.0 | 755.0 | 2.00× faster |
| radians | 3 elements | 328.5 | 163.9 | 2.00× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,208.0 | 1,598.5 | 2.01× faster |
| Output reuse: rint | 512 × 3, float64 | 766.5 | 381.0 | 2.01× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,504.5 | 746.5 | 2.02× faster |
| logical xor | 3 elements | 377.7 | 187.3 | 2.02× faster |
| Output reuse: radians | 8 × 3, float64 | 403.9 | 200.0 | 2.02× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,614.0 | 799.0 | 2.02× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,411.5 | 698.5 | 2.02× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 1,007.6 | 498.6 | 2.02× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 509.6 | 252.1 | 2.02× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,620.5 | 800.5 | 2.02× faster |
| integer less | 1,024 elements, int64 | 673.1 | 332.0 | 2.03× faster |
| integer greater equal | 1,024 elements, int64 | 675.9 | 332.9 | 2.03× faster |
| 3D vector subtraction | pre-existing rows | 396.7 | 195.1 | 2.03× faster |
| integer less equal | 1,024 elements, int64 | 671.8 | 330.2 | 2.03× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,523.0 | 748.5 | 2.03× faster |
| 2D vector subtraction | pre-existing rows | 396.3 | 194.5 | 2.04× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,570.0 | 770.0 | 2.04× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,194.0 | 2,054.5 | 2.04× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,791.0 | 876.5 | 2.04× faster |
| Output reuse: square | 512 × 3, float64 | 752.0 | 367.9 | 2.04× faster |
| operator.divmod | 3 elements | 981.0 | 479.8 | 2.04× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 1,431.9 | 699.3 | 2.05× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 443.7 | 216.6 | 2.05× faster |
| rint | 1,024 elements | 676.9 | 329.9 | 2.05× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 448.4 | 218.5 | 2.05× faster |
| cumprod | 1,024 elements | 5,226.8 | 2,541.2 | 2.06× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 2,003.5 | 973.5 | 2.06× faster |
| empty like | 1,024 elements | 322.7 | 156.6 | 2.06× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 3,134.5 | 1,520.0 | 2.06× faster |
| integer add | 3 elements, int64 | 382.4 | 185.3 | 2.06× faster |
| integer divmod | 3 elements, int64 | 932.7 | 451.7 | 2.06× faster |
| Arguments: tobytes order | 512 × 3, float64 | 959.2 | 464.5 | 2.07× faster |
| Arguments: round decimals | 512 × 3, float64 | 4,045.0 | 1,957.7 | 2.07× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,201.0 | 1,546.5 | 2.07× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,987.0 | 1,440.0 | 2.07× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,069.5 | 1,479.0 | 2.08× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 421.5 | 203.0 | 2.08× faster |
| 3D vector component-wise multiplication | pre-existing rows | 418.1 | 201.3 | 2.08× faster |
| log10 | 3 elements | 410.2 | 197.4 | 2.08× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,288.0 | 2,061.5 | 2.08× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,155.5 | 1,515.5 | 2.08× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,388.0 | 2,587.5 | 2.08× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 4,536.5 | 2,176.0 | 2.08× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,810.5 | 1,348.0 | 2.08× faster |
| fmax | 1,024 elements | 775.0 | 371.3 | 2.09× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 3,709.0 | 1,771.0 | 2.09× faster |
| add | 1,024 elements | 668.4 | 319.1 | 2.09× faster |
| fmin | 1,024 elements | 779.8 | 372.2 | 2.10× faster |
| expm1 | 3 elements | 402.2 | 191.9 | 2.10× faster |
| logical or | 3 elements | 394.1 | 188.0 | 2.10× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,605.5 | 2,195.5 | 2.10× faster |
| deg2rad | 3 elements | 344.4 | 163.5 | 2.11× faster |
| Output reuse: greater | 512 × 3, float64 | 843.8 | 400.0 | 2.11× faster |
| integer remainder | 3 elements, int64 | 392.7 | 185.9 | 2.11× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,300.0 | 615.0 | 2.11× faster |
| log1p | 3 elements | 407.2 | 192.3 | 2.12× faster |
| take | 1,024 elements | 2,271.4 | 1,071.8 | 2.12× faster |
| frombuffer | 1,024 elements | 252.0 | 118.9 | 2.12× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 4,069.5 | 1,919.5 | 2.12× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,604.0 | 755.0 | 2.12× faster |
| integer equal | 1,024 elements, int64 | 577.0 | 271.5 | 2.13× faster |
| Output reuse: greater equal | 512 × 3, float64 | 852.0 | 400.3 | 2.13× faster |
| argmax | 1,024 elements | 1,095.3 | 514.2 | 2.13× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,933.0 | 907.3 | 2.13× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 50,104.0 | 23,478.5 | 2.13× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 3,534.0 | 1,655.5 | 2.13× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,703.5 | 2,203.0 | 2.14× faster |
| rad2deg | 3 elements | 331.8 | 155.4 | 2.14× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 425.0 | 199.0 | 2.14× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 3,307.5 | 1,547.5 | 2.14× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,659.5 | 2,647.0 | 2.14× faster |
| rint | 3 elements | 392.6 | 183.3 | 2.14× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,308.5 | 1,539.5 | 2.15× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,369.0 | 637.0 | 2.15× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 660.0 | 307.0 | 2.15× faster |
| arcsinh | 1,024 elements | 16,636.9 | 7,737.4 | 2.15× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 3,980.0 | 1,849.8 | 2.15× faster |
| where(condition): 1d | 8 elements | 372.9 | 173.2 | 2.15× faster |
| frombuffer | 3 elements | 254.1 | 118.0 | 2.15× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,144.0 | 1,458.5 | 2.16× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,991.0 | 1,386.0 | 2.16× faster |
| integer pow | 3 elements, int64 | 365.6 | 169.4 | 2.16× faster |
| exp | 3 elements | 398.5 | 184.6 | 2.16× faster |
| squared distance | 1,024 elements | 1,538.2 | 711.3 | 2.16× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,751.5 | 1,271.0 | 2.16× faster |
| Output reuse: divide | 8 × 3, float64 | 659.8 | 304.5 | 2.17× faster |
| integer subtract | 3 elements, int64 | 370.6 | 170.4 | 2.17× faster |
| pow | 1,024 elements | 16,927.5 | 7,777.7 | 2.18× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 443.0 | 203.5 | 2.18× faster |
| log2 | 3 elements | 403.0 | 185.1 | 2.18× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,047.0 | 480.6 | 2.18× faster |
| Arguments: transpose axes | 512 × 3, float64 | 475.8 | 218.4 | 2.18× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,237.0 | 1,941.5 | 2.18× faster |
| arcsin | 3 elements | 403.3 | 184.7 | 2.18× faster |
| log | 3 elements | 403.6 | 184.7 | 2.19× faster |
| Arguments: transpose axes | 8 × 3, float64 | 476.2 | 217.8 | 2.19× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,335.5 | 1,524.5 | 2.19× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 661.0 | 302.0 | 2.19× faster |
| integer multiply | 3 elements, int64 | 389.0 | 177.7 | 2.19× faster |
| left shift | 3 elements | 367.6 | 167.9 | 2.19× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 872.5 | 398.5 | 2.19× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 5,179.0 | 2,362.5 | 2.19× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,299.0 | 592.5 | 2.19× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,046.0 | 1,844.0 | 2.19× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 3,346.0 | 1,524.0 | 2.20× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 916.0 | 416.5 | 2.20× faster |
| integer mod | 3 elements, int64 | 409.1 | 185.9 | 2.20× faster |
| Arguments: sort descending | 512 × 3, float64 | 11,884.8 | 5,397.2 | 2.20× faster |
| power | 1,024 elements | 17,131.6 | 7,779.7 | 2.20× faster |
| integer operator.invert | 1,024 elements, int64 | 625.7 | 284.0 | 2.20× faster |
| Output reuse: concatenate | 512 × 3, float64 | 5,398.5 | 2,450.1 | 2.20× faster |
| square | 1,024 elements | 646.0 | 293.1 | 2.20× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 5,236.5 | 2,375.0 | 2.20× faster |
| concatenate | 3 elements | 581.7 | 263.8 | 2.21× faster |
| arctan | 3 elements | 402.2 | 182.3 | 2.21× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 4,242.5 | 1,922.0 | 2.21× faster |
| searchsorted | 1,024 elements | 13,558.5 | 6,140.8 | 2.21× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,784.5 | 1,710.5 | 2.21× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,600.0 | 723.0 | 2.21× faster |
| floor divide | 1,024 elements | 9,039.9 | 4,083.8 | 2.21× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 3,404.5 | 1,537.5 | 2.21× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 5,231.0 | 2,357.5 | 2.22× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 3,669.0 | 1,653.0 | 2.22× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,820.5 | 1,720.5 | 2.22× faster |
| degrees | 3 elements | 345.1 | 155.4 | 2.22× faster |
| Arguments: take clip | 512 × 3, float64 | 2,451.5 | 1,103.5 | 2.22× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,295.5 | 581.0 | 2.23× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 420.5 | 188.5 | 2.23× faster |
| right shift | 3 elements | 379.7 | 170.2 | 2.23× faster |
| Arguments: astype dtype | 8 × 3, float64 | 372.3 | 166.8 | 2.23× faster |
| integer multiply | 1,024 elements, int64 | 830.1 | 371.8 | 2.23× faster |
| Output reuse: add | 8 × 3, float64 | 671.2 | 300.6 | 2.23× faster |
| random.uniform | 1,024 elements | 7,859.8 | 3,517.3 | 2.23× faster |
| Arguments: interp period | 512 elements | 16,592.3 | 7,420.4 | 2.24× faster |
| fmin.different | 1,024 elements | 734.7 | 328.4 | 2.24× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,180.5 | 527.5 | 2.24× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,416.5 | 1,525.0 | 2.24× faster |
| bitwise xor | 3 elements | 363.5 | 161.7 | 2.25× faster |
| integer power | 3 elements, int64 | 380.6 | 169.3 | 2.25× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,399.0 | 622.0 | 2.25× faster |
| Arguments: argsort descending | 512 × 3, float64 | 12,497.8 | 5,555.7 | 2.25× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,255.5 | 558.0 | 2.25× faster |
| Array method: copy | 1,024 elements | 424.3 | 188.4 | 2.25× faster |
| ceil | 3 elements | 338.6 | 150.2 | 2.25× faster |
| integer operator.greater equal | 1,024 elements, int64 | 733.5 | 325.3 | 2.25× faster |
| bitwise and | 3 elements | 363.0 | 160.9 | 2.26× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 12,322.0 | 5,452.5 | 2.26× faster |
| integer operator.less equal | 1,024 elements, int64 | 735.3 | 325.3 | 2.26× faster |
| Output reuse: log10 | 8 × 3, float64 | 654.9 | 289.5 | 2.26× faster |
| integer operator.greater | 1,024 elements, int64 | 732.6 | 323.8 | 2.26× faster |
| transpose | 16 × 64 | 359.3 | 158.6 | 2.27× faster |
| integer floor divide | 3 elements, int64 | 403.7 | 178.1 | 2.27× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,258.0 | 1,875.5 | 2.27× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,109.5 | 1,369.5 | 2.27× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 51,232.5 | 22,553.5 | 2.27× faster |
| bitwise or | 3 elements | 363.9 | 160.1 | 2.27× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,351.0 | 594.0 | 2.27× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 18,839.0 | 8,280.0 | 2.28× faster |
| Output reuse: vecdot | 8 × 3, float64 | 898.2 | 394.7 | 2.28× faster |
| floor | 3 elements | 338.3 | 148.5 | 2.28× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 650.5 | 285.5 | 2.28× faster |
| Array method: astype | 3 elements | 329.3 | 144.5 | 2.28× faster |
| integer operator.less | 1,024 elements, int64 | 739.9 | 324.4 | 2.28× faster |
| Output reuse: subtract | 8 × 3, float64 | 667.2 | 292.5 | 2.28× faster |
| hypot | 3 elements | 385.0 | 168.4 | 2.29× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,196.0 | 522.5 | 2.29× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,735.5 | 1,195.0 | 2.29× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 7,669.5 | 3,345.0 | 2.29× faster |
| Array protocol: pickle | 3 int64 elements | 4,114.5 | 1,793.7 | 2.29× faster |
| copy | 3 elements | 465.0 | 202.5 | 2.30× faster |
| reshape | 1,024 elements | 636.9 | 277.0 | 2.30× faster |
| integer abs | 1,024 elements, int64 | 605.0 | 263.0 | 2.30× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,296.5 | 563.5 | 2.30× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 814.0 | 353.5 | 2.30× faster |
| integer not equal | 1,024 elements, int64 | 624.1 | 270.9 | 2.30× faster |
| Array method: flatten | 1,024 elements | 438.0 | 190.0 | 2.31× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,862.5 | 807.0 | 2.31× faster |
| Output reuse: multiply | 8 × 3, float64 | 670.5 | 290.4 | 2.31× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 433.0 | 187.5 | 2.31× faster |
| Output reuse: logical not | 8 × 3, float64 | 405.1 | 175.4 | 2.31× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 828.0 | 358.5 | 2.31× faster |
| Output reuse: equal | 512 × 3, float64 | 830.2 | 358.6 | 2.32× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,305.5 | 563.5 | 2.32× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 18,728.0 | 8,070.5 | 2.32× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,291.0 | 556.0 | 2.32× faster |
| integer operator.add | 3 elements, int64 | 395.1 | 170.1 | 2.32× faster |
| sqrt out | 8 elements | 369.4 | 159.0 | 2.32× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 3,217.6 | 1,384.9 | 2.32× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,329.0 | 570.5 | 2.33× faster |
| in-place right shift | 1,024 elements | 1,270.0 | 545.0 | 2.33× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,249.5 | 536.0 | 2.33× faster |
| atleast 1d | 1,024 elements | 243.6 | 104.4 | 2.33× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,270.5 | 544.0 | 2.34× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,343.0 | 574.5 | 2.34× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,324.0 | 566.0 | 2.34× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,116.5 | 1,759.5 | 2.34× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,305.0 | 557.5 | 2.34× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 26,478.0 | 11,305.9 | 2.34× faster |
| copy | 1,024 elements | 653.7 | 279.0 | 2.34× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,864.5 | 1,222.0 | 2.34× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 4,645.0 | 1,981.5 | 2.34× faster |
| Output reuse: not equal | 512 × 3, float64 | 836.0 | 356.4 | 2.35× faster |
| unravel index | 3 elements | 743.5 | 316.9 | 2.35× faster |
| transpose | 1 × 3 | 357.6 | 152.4 | 2.35× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,517.5 | 1,924.0 | 2.35× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 832.5 | 354.0 | 2.35× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,130.5 | 1,754.5 | 2.35× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 3,617.5 | 1,536.5 | 2.35× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 806.5 | 342.0 | 2.36× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 17,575.5 | 7,450.5 | 2.36× faster |
| integer operator.multiply | 1,024 elements, int64 | 857.2 | 363.3 | 2.36× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,862.0 | 788.5 | 2.36× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,322.5 | 560.0 | 2.36× faster |
| atleast 1d | 3 elements | 244.9 | 103.7 | 2.36× faster |
| all | 1,024 elements | 2,070.5 | 876.1 | 2.36× faster |
| cos | 3 elements | 341.4 | 144.2 | 2.37× faster |
| Output reuse: isnan | 512 × 3, float64 | 640.3 | 270.1 | 2.37× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 2,275.0 | 959.4 | 2.37× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 427.0 | 180.0 | 2.37× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,964.5 | 827.0 | 2.38× faster |
| Output reuse: less | 512 × 3, float64 | 853.1 | 359.0 | 2.38× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,216.5 | 1,771.5 | 2.38× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 18,344.0 | 7,706.0 | 2.38× faster |
| nonzero | 3 elements | 508.2 | 213.3 | 2.38× faster |
| sin | 3 elements | 341.2 | 143.1 | 2.38× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,378.0 | 577.5 | 2.39× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 817.5 | 342.5 | 2.39× faster |
| integer absolute | 1,024 elements, int64 | 631.9 | 264.7 | 2.39× faster |
| bitwise and | 1,024 elements | 707.7 | 296.4 | 2.39× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,160.5 | 486.0 | 2.39× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,393.5 | 583.5 | 2.39× faster |
| bitwise or | 1,024 elements | 711.3 | 297.8 | 2.39× faster |
| operator.floordiv | 3 elements | 412.5 | 172.7 | 2.39× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,360.0 | 569.0 | 2.39× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 19,375.5 | 8,090.0 | 2.39× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,877.0 | 1,201.0 | 2.40× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 4,774.5 | 1,992.0 | 2.40× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,342.0 | 559.5 | 2.40× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,367.0 | 569.5 | 2.40× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 17,023.0 | 7,076.5 | 2.41× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 717.1 | 297.9 | 2.41× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,330.0 | 552.5 | 2.41× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 17,959.0 | 7,460.0 | 2.41× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 18,744.5 | 7,785.5 | 2.41× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,282.5 | 532.5 | 2.41× faster |
| Output reuse: less equal | 512 × 3, float64 | 860.1 | 357.0 | 2.41× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,258.0 | 1,351.5 | 2.41× faster |
| atleast 2d | 1,024 elements | 474.8 | 196.9 | 2.41× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 877.0 | 363.5 | 2.41× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 728.4 | 301.9 | 2.41× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 2,452.9 | 1,016.0 | 2.41× faster |
| 2D vector component-wise division | pre-existing rows | 385.9 | 159.7 | 2.42× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,395.0 | 576.5 | 2.42× faster |
| Output reuse: sign | 8 × 3, float64 | 406.1 | 167.8 | 2.42× faster |
| integer operator.remainder | 3 elements, int64 | 430.8 | 177.9 | 2.42× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 862.5 | 356.0 | 2.42× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,193.5 | 492.5 | 2.42× faster |
| arccos | 3 elements | 336.8 | 138.9 | 2.42× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,176.0 | 484.5 | 2.43× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 18,351.0 | 7,560.0 | 2.43× faster |
| unique: return counts | 512 elements | 12,670.0 | 5,218.0 | 2.43× faster |
| bitwise xor | 1,024 elements | 711.5 | 292.9 | 2.43× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 25,211.0 | 10,376.5 | 2.43× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,314.5 | 540.5 | 2.43× faster |
| isscalar | 1,024 elements | 673.8 | 276.7 | 2.44× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,196.5 | 491.0 | 2.44× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 18,616.5 | 7,638.0 | 2.44× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 600.2 | 246.2 | 2.44× faster |
| copysign | 3 elements | 419.0 | 171.8 | 2.44× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 8,149.0 | 3,338.5 | 2.44× faster |
| 3D vector component-wise division | pre-existing rows | 395.2 | 161.9 | 2.44× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 19,036.5 | 7,796.0 | 2.44× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,210.5 | 495.5 | 2.44× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,317.0 | 539.0 | 2.44× faster |
| isscalar | 3 elements | 674.5 | 276.0 | 2.44× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,875.0 | 1,176.0 | 2.44× faster |
| Arguments: tobytes order | 8 × 3, float64 | 374.3 | 153.0 | 2.45× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,993.5 | 2,041.0 | 2.45× faster |
| atleast 2d | 3 elements | 476.9 | 194.9 | 2.45× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,974.5 | 2,032.5 | 2.45× faster |
| integer equal | 3 elements, int64 | 366.4 | 149.7 | 2.45× faster |
| integer not equal | 3 elements, int64 | 366.8 | 149.8 | 2.45× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,854.0 | 1,163.5 | 2.45× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,391.0 | 567.0 | 2.45× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,207.5 | 492.0 | 2.45× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 19,403.0 | 7,903.0 | 2.46× faster |
| integer greater equal | 3 elements, int64 | 368.6 | 150.1 | 2.46× faster |
| tan | 3 elements | 358.0 | 145.7 | 2.46× faster |
| right shift | 1,024 elements | 754.2 | 306.7 | 2.46× faster |
| shape | 1,024 elements | 204.9 | 83.3 | 2.46× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 954.9 | 388.1 | 2.46× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 18,913.0 | 7,680.0 | 2.46× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 1,161.5 | 471.5 | 2.46× faster |
| integer greater | 3 elements, int64 | 368.2 | 149.4 | 2.46× faster |
| divmod | 3 elements | 948.9 | 385.0 | 2.46× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 5,348.9 | 2,170.0 | 2.46× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,389.0 | 563.5 | 2.46× faster |
| invert | 3 elements | 329.5 | 133.6 | 2.47× faster |
| bitwise not | 3 elements | 330.2 | 133.6 | 2.47× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,976.0 | 1,606.5 | 2.47× faster |
| diagonal | 1 × 3 | 606.0 | 244.7 | 2.48× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,904.0 | 1,172.5 | 2.48× faster |
| shape | 3 elements | 205.6 | 83.0 | 2.48× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,844.0 | 1,551.0 | 2.48× faster |
| Output reuse: floor | 8 × 3, float64 | 386.1 | 155.7 | 2.48× faster |
| isnan | 1,024 elements | 584.8 | 235.8 | 2.48× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 18,767.5 | 7,566.0 | 2.48× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 812.0 | 327.1 | 2.48× faster |
| integer operator.multiply | 3 elements, int64 | 417.1 | 168.0 | 2.48× faster |
| arctan | 1,024 elements | 6,220.4 | 2,504.9 | 2.48× faster |
| vstack | 1,024 elements | 2,338.7 | 940.7 | 2.49× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,374.5 | 552.5 | 2.49× faster |
| signbit | 3 elements | 388.4 | 156.1 | 2.49× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,389.0 | 558.0 | 2.49× faster |
| Output reuse: ceil | 8 × 3, float64 | 387.2 | 155.5 | 2.49× faster |
| arcsin | 1,024 elements | 6,229.4 | 2,499.9 | 2.49× faster |
| integer less | 3 elements, int64 | 374.0 | 150.0 | 2.49× faster |
| integer less equal | 3 elements, int64 | 372.4 | 149.3 | 2.49× faster |
| log1p | 1,024 elements | 8,363.0 | 3,352.2 | 2.49× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 18,334.0 | 7,348.0 | 2.50× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,365.0 | 547.0 | 2.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 878.5 | 352.0 | 2.50× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,790.5 | 1,517.0 | 2.50× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 25,547.0 | 10,219.5 | 2.50× faster |
| logical and | 3 elements | 390.1 | 156.0 | 2.50× faster |
| not equal | 3 elements | 377.5 | 150.9 | 2.50× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,981.5 | 1,190.0 | 2.51× faster |
| integer operator.equal | 1,024 elements, int64 | 665.8 | 265.3 | 2.51× faster |
| equal | 3 elements | 378.8 | 150.8 | 2.51× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 26,144.0 | 10,407.0 | 2.51× faster |
| integer positive | 3 elements, int64 | 329.2 | 131.0 | 2.51× faster |
| diagonal | 32 × 32 | 610.7 | 242.9 | 2.51× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,358.0 | 540.0 | 2.51× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,302.5 | 1,312.0 | 2.52× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 25,413.0 | 10,088.5 | 2.52× faster |
| Output reuse: left shift | 512 × 3, int64 | 1,155.9 | 458.6 | 2.52× faster |
| bitwise invert | 3 elements | 336.5 | 133.5 | 2.52× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 883.0 | 350.0 | 2.52× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,872.0 | 1,138.0 | 2.52× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 662.5 | 262.5 | 2.52× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,031.5 | 1,201.0 | 2.52× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,987.0 | 1,578.5 | 2.53× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 17,889.0 | 7,082.0 | 2.53× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1,263.0 | 500.0 | 2.53× faster |
| Output reuse: sqrt | 8 × 3, float64 | 376.7 | 149.1 | 2.53× faster |
| integer maximum | 3 elements, int64 | 372.7 | 147.5 | 2.53× faster |
| pow | 3 elements | 417.5 | 165.2 | 2.53× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,155.5 | 457.0 | 2.53× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,239.0 | 1,280.0 | 2.53× faster |
| operator.left shift | 3 elements | 400.1 | 158.0 | 2.53× faster |
| logical and | 1,024 elements | 1,620.7 | 640.0 | 2.53× faster |
| Output reuse: invert | 8 × 3, int64 | 375.8 | 148.2 | 2.54× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 4,344.5 | 1,712.0 | 2.54× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 5,111.5 | 2,014.0 | 2.54× faster |
| flip | 1,024 elements | 413.2 | 162.8 | 2.54× faster |
| Arguments: stack dtype | 8 × 3, float64 | 2,187.3 | 861.7 | 2.54× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,264.5 | 2,071.5 | 2.54× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 1,344.5 | 529.0 | 2.54× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,152.0 | 453.0 | 2.54× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 13,025.0 | 5,120.5 | 2.54× faster |
| result type | 1,024 elements | 183.5 | 72.1 | 2.55× faster |
| less equal | 3 elements | 379.1 | 148.8 | 2.55× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 4,354.0 | 1,708.0 | 2.55× faster |
| Output reuse: rint | 8 × 3, float64 | 396.3 | 155.4 | 2.55× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,339.0 | 2,093.5 | 2.55× faster |
| copysign | 1,024 elements | 1,281.6 | 502.5 | 2.55× faster |
| result type | 3 elements | 183.4 | 71.9 | 2.55× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 1,495.8 | 586.2 | 2.55× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 5,011.5 | 1,962.5 | 2.55× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 1,356.0 | 531.0 | 2.55× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 3,621.5 | 1,417.0 | 2.56× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 21,058.0 | 8,231.0 | 2.56× faster |
| integer operator.subtract | 3 elements, int64 | 414.5 | 161.9 | 2.56× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 25,667.0 | 10,014.0 | 2.56× faster |
| greater equal | 3 elements | 385.6 | 150.2 | 2.57× faster |
| operator.right shift | 3 elements | 415.2 | 161.7 | 2.57× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 5,016.5 | 1,953.5 | 2.57× faster |
| Output reuse: arcsin | 512 × 3, float64 | 9,221.0 | 3,590.3 | 2.57× faster |
| integer operator.bitwise or | 3 elements, int64 | 393.9 | 153.3 | 2.57× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,918.8 | 746.5 | 2.57× faster |
| isfinite | 3 elements | 400.5 | 155.8 | 2.57× faster |
| squeeze | 1 × 3 | 276.9 | 107.7 | 2.57× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 25,671.0 | 9,982.0 | 2.57× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 18,610.5 | 7,232.5 | 2.57× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 18,763.5 | 7,290.0 | 2.57× faster |
| integer operator.bitwise and | 3 elements, int64 | 394.4 | 153.2 | 2.57× faster |
| less | 3 elements | 386.5 | 150.1 | 2.57× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 18,682.5 | 7,254.5 | 2.58× faster |
| integer absolute | 3 elements, int64 | 332.1 | 128.9 | 2.58× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 17,999.5 | 6,986.0 | 2.58× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,136.0 | 440.5 | 2.58× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 5,170.5 | 2,004.5 | 2.58× faster |
| integer operator.not equal | 1,024 elements, int64 | 686.1 | 265.7 | 2.58× faster |
| Output reuse: arctan | 512 × 3, float64 | 8,909.9 | 3,450.3 | 2.58× faster |
| integer operator.power | 3 elements, int64 | 404.7 | 156.7 | 2.58× faster |
| operator.xor | 3 elements | 401.1 | 155.3 | 2.58× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 25,235.0 | 9,759.5 | 2.59× faster |
| interp.unordered | 3 elements | 807.8 | 312.4 | 2.59× faster |
| where(condition): 2d | 8 × 2 | 679.2 | 262.6 | 2.59× faster |
| log2 | 1,024 elements | 7,457.4 | 2,881.3 | 2.59× faster |
| positive | 3 elements | 338.3 | 130.7 | 2.59× faster |
| Output reuse: signbit | 8 × 3, float64 | 384.9 | 148.7 | 2.59× faster |
| diff | 1,024 elements | 2,289.5 | 884.3 | 2.59× faster |
| minimum | 3 elements | 381.9 | 147.3 | 2.59× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,363.0 | 525.5 | 2.59× faster |
| isnan | 3 elements | 403.4 | 155.5 | 2.59× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 7,734.0 | 2,978.0 | 2.60× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,437.0 | 2,093.5 | 2.60× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,177.0 | 453.0 | 2.60× faster |
| isinf | 3 elements | 400.6 | 154.1 | 2.60× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,145.0 | 1,207.5 | 2.60× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 711.5 | 273.0 | 2.61× faster |
| reshape | 3 elements | 656.1 | 251.7 | 2.61× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 1,802.5 | 690.5 | 2.61× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,510.0 | 2,108.5 | 2.61× faster |
| Output reuse: abs | 8 × 3, float64 | 391.1 | 149.4 | 2.62× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 25,478.5 | 9,723.0 | 2.62× faster |
| maximum | 3 elements | 384.7 | 146.8 | 2.62× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 3,879.5 | 1,480.0 | 2.62× faster |
| frombuffer.offset | 1,024 elements | 482.4 | 184.0 | 2.62× faster |
| flip | 3 elements | 416.9 | 159.0 | 2.62× faster |
| Output reuse: isnan | 8 × 3, float64 | 395.8 | 150.9 | 2.62× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,281.0 | 488.0 | 2.62× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,375.5 | 524.0 | 2.62× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,352.5 | 515.0 | 2.63× faster |
| Output reuse: positive | 8 × 3, float64 | 392.6 | 148.8 | 2.64× faster |
| frombuffer.offset | 3 elements | 485.3 | 183.8 | 2.64× faster |
| Output reuse: isfinite | 8 × 3, float64 | 395.1 | 149.6 | 2.64× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 17,061.0 | 6,458.5 | 2.64× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 25,312.0 | 9,580.5 | 2.64× faster |
| operator.xor | 1,024 elements | 758.1 | 286.9 | 2.64× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 17,017.5 | 6,438.5 | 2.64× faster |
| power | 3 elements | 436.4 | 165.0 | 2.64× faster |
| integer operator.absolute | 1,024 elements, int64 | 667.7 | 252.4 | 2.65× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,960.5 | 1,874.5 | 2.65× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,309.0 | 494.5 | 2.65× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,334.5 | 503.5 | 2.65× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 656.0 | 247.5 | 2.65× faster |
| Output reuse: isinf | 8 × 3, float64 | 395.0 | 149.0 | 2.65× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,355.0 | 511.0 | 2.65× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 3,968.5 | 1,496.5 | 2.65× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,165.5 | 439.0 | 2.65× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,893.5 | 1,843.0 | 2.66× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,425.0 | 536.5 | 2.66× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,127.0 | 424.0 | 2.66× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,194.0 | 449.0 | 2.66× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,179.0 | 1,194.0 | 2.66× faster |
| logical xor | 1,024 elements | 1,619.1 | 608.1 | 2.66× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,173.0 | 440.5 | 2.66× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,285.0 | 1,233.5 | 2.66× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 880.5 | 330.5 | 2.66× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 3,881.0 | 1,456.0 | 2.67× faster |
| integer minimum | 3 elements, int64 | 399.6 | 149.8 | 2.67× faster |
| sign | 3 elements | 357.7 | 134.0 | 2.67× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,406.5 | 526.5 | 2.67× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,123.5 | 420.5 | 2.67× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 24,161.5 | 9,035.5 | 2.67× faster |
| interp | 3 elements | 815.2 | 304.5 | 2.68× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,554.0 | 2,071.0 | 2.68× faster |
| true divide | 3 elements | 356.8 | 133.0 | 2.68× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,431.5 | 533.5 | 2.68× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 24,937.0 | 9,292.5 | 2.68× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 658.0 | 245.0 | 2.69× faster |
| Output reuse: fabs | 8 × 3, float64 | 402.9 | 149.7 | 2.69× faster |
| matmul | 1,024 elements | 881.2 | 327.2 | 2.69× faster |
| greater | 3 elements | 402.4 | 149.4 | 2.69× faster |
| integer abs | 3 elements, int64 | 347.8 | 129.0 | 2.70× faster |
| fmax | 3 elements | 452.6 | 167.8 | 2.70× faster |
| left shift | 1,024 elements | 687.7 | 254.8 | 2.70× faster |
| round.decimals | 3 elements | 2,319.0 | 858.7 | 2.70× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 2,100.0 | 777.5 | 2.70× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 12,957.0 | 4,794.5 | 2.70× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 24,375.5 | 9,013.5 | 2.70× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 19,089.0 | 7,058.5 | 2.70× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 4,573.5 | 1,691.0 | 2.70× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,387.5 | 1,252.0 | 2.71× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,368.5 | 2,352.5 | 2.71× faster |
| Output reuse: isneginf | 512 × 3, float64 | 2,000.0 | 738.5 | 2.71× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 23,797.0 | 8,785.0 | 2.71× faster |
| integer negative | 3 elements, int64 | 363.6 | 134.2 | 2.71× faster |
| fliplr | 1,024 elements | 344.9 | 127.2 | 2.71× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 17,064.0 | 6,293.0 | 2.71× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,332.5 | 1,228.0 | 2.71× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 8,137.5 | 2,998.0 | 2.71× faster |
| multiply | 1,024 elements | 797.1 | 293.6 | 2.71× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,145.0 | 421.5 | 2.72× faster |
| count nonzero | 3 elements | 269.5 | 99.2 | 2.72× faster |
| Output reuse: log2 | 512 × 3, float64 | 10,881.0 | 4,005.1 | 2.72× faster |
| arccos | 1,024 elements | 6,383.0 | 2,348.8 | 2.72× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 17,074.5 | 6,266.5 | 2.72× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,542.0 | 2,032.0 | 2.73× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 3,822.5 | 1,401.5 | 2.73× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,305.0 | 2,309.5 | 2.73× faster |
| dot | 1,024 elements | 638.3 | 233.3 | 2.74× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 2,010.0 | 734.0 | 2.74× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 23,723.5 | 8,656.5 | 2.74× faster |
| fmin | 3 elements | 464.0 | 169.2 | 2.74× faster |
| Output reuse: log1p | 512 × 3, float64 | 12,859.6 | 4,685.3 | 2.74× faster |
| mod | 3 elements | 396.8 | 144.5 | 2.75× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 1,388.5 | 505.0 | 2.75× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,199.5 | 1,525.5 | 2.75× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 1,148.5 | 417.0 | 2.75× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,442.0 | 523.5 | 2.75× faster |
| argwhere | 1,024 elements | 5,182.5 | 1,881.4 | 2.75× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,613.5 | 1,311.0 | 2.76× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,320.5 | 479.0 | 2.76× faster |
| around.decimals | 3 elements | 2,354.4 | 852.9 | 2.76× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,479.0 | 2,346.0 | 2.76× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,405.0 | 508.0 | 2.77× faster |
| column stack | 3 elements | 1,617.4 | 583.7 | 2.77× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 1,193.6 | 430.6 | 2.77× faster |
| sqrt | 3 elements | 331.6 | 119.6 | 2.77× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 417.8 | 150.6 | 2.77× faster |
| minimum | 1,024 elements | 738.4 | 266.0 | 2.78× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,149.5 | 414.0 | 2.78× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 18,923.5 | 6,814.0 | 2.78× faster |
| integer divide | 3 elements, int64 | 839.9 | 302.1 | 2.78× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,142.0 | 410.5 | 2.78× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 722.0 | 259.5 | 2.78× faster |
| integer true divide | 3 elements, int64 | 840.6 | 302.0 | 2.78× faster |
| diag | 3 elements | 989.5 | 355.2 | 2.79× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,305.5 | 468.5 | 2.79× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 23,551.5 | 8,448.5 | 2.79× faster |
| Output reuse: negative | 8 × 3, float64 | 417.4 | 149.6 | 2.79× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 5,631.0 | 2,016.0 | 2.79× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 23,524.0 | 8,421.5 | 2.79× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 4,678.0 | 1,674.0 | 2.79× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,457.5 | 2,307.0 | 2.80× faster |
| where(condition): 2d | 512 × 2 | 5,495.9 | 1,962.7 | 2.80× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 5,642.5 | 2,014.5 | 2.80× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,523.2 | 543.8 | 2.80× faster |
| fliplr | 3 elements | 344.5 | 122.9 | 2.80× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,468.0 | 523.5 | 2.80× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,307.5 | 1,536.0 | 2.80× faster |
| divide | 3 elements | 373.5 | 133.0 | 2.81× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,435.5 | 511.0 | 2.81× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 4,135.0 | 1,471.0 | 2.81× faster |
| Arguments: index range | 512 × 3, float64 | 26,900.2 | 9,565.1 | 2.81× faster |
| integer operator.negative | 3 elements, int64 | 354.5 | 126.0 | 2.81× faster |
| Output reuse: hypot | 8 × 3, float64 | 846.0 | 300.5 | 2.82× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,404.0 | 498.5 | 2.82× faster |
| vstack | 3 elements | 1,776.4 | 630.7 | 2.82× faster |
| absolute | 3 elements | 342.7 | 121.6 | 2.82× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 3,901.0 | 1,384.0 | 2.82× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,579.5 | 1,624.5 | 2.82× faster |
| abs | 3 elements | 343.1 | 121.7 | 2.82× faster |
| maximum | 1,024 elements | 732.7 | 259.8 | 2.82× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,533.5 | 1,607.0 | 2.82× faster |
| Arguments: take wrap | 8 × 3, float64 | 980.9 | 347.5 | 2.82× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,408.5 | 1,561.0 | 2.82× faster |
| 2D vector absolute value | pre-existing rows | 346.8 | 122.7 | 2.83× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,136.5 | 402.0 | 2.83× faster |
| in-place floor divide | 3 elements | 942.0 | 333.0 | 2.83× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 23,524.0 | 8,312.5 | 2.83× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,528.7 | 540.0 | 2.83× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 3,897.5 | 1,376.0 | 2.83× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,424.0 | 1,561.5 | 2.83× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,094.5 | 1,442.0 | 2.84× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,407.0 | 495.5 | 2.84× faster |
| sort | 3 elements, non-monotonic | 801.2 | 281.8 | 2.84× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,498.5 | 1,227.0 | 2.85× faster |
| remainder | 3 elements | 412.0 | 144.4 | 2.85× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 1,175.0 | 411.5 | 2.86× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,381.5 | 483.0 | 2.86× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 23,696.5 | 8,278.5 | 2.86× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,136.5 | 397.0 | 2.86× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,513.0 | 1,227.0 | 2.86× faster |
| array equiv | 1,024 elements | 1,936.5 | 676.2 | 2.86× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,302.0 | 454.0 | 2.87× faster |
| ones | 1,024 elements | 1,094.1 | 381.3 | 2.87× faster |
| Arguments: take clip | 8 × 3, float64 | 972.3 | 338.8 | 2.87× faster |
| Arguments: stack axis | 8 × 3, float64 | 2,250.4 | 783.5 | 2.87× faster |
| Output reuse: sign | 512 × 3, float64 | 1,615.7 | 562.5 | 2.87× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,550.5 | 1,583.0 | 2.87× faster |
| Arguments: take wrap | 512 × 3, float64 | 3,192.7 | 1,110.4 | 2.88× faster |
| logical not | 3 elements | 335.8 | 116.7 | 2.88× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,433.0 | 1,193.0 | 2.88× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 4,457.5 | 1,549.0 | 2.88× faster |
| Output reuse: arccos | 512 × 3, float64 | 9,549.2 | 3,315.9 | 2.88× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,422.5 | 1,535.5 | 2.88× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 685.5 | 238.0 | 2.88× faster |
| arange | 3 elements | 371.9 | 129.0 | 2.88× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,372.0 | 1,516.5 | 2.88× faster |
| integer operator.absolute | 3 elements, int64 | 351.1 | 121.7 | 2.88× faster |
| Arguments: reshape copy | 8 × 3, float64 | 1,050.5 | 363.9 | 2.89× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,483.0 | 2,245.5 | 2.89× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,201.5 | 2,147.5 | 2.89× faster |
| random.randint | 1,024 elements | 11,550.4 | 3,997.7 | 2.89× faster |
| stack | 1,024 elements | 2,595.4 | 897.8 | 2.89× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 1,720.0 | 593.0 | 2.90× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,438.0 | 1,527.5 | 2.91× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,512.5 | 1,553.0 | 2.91× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,447.0 | 1,186.0 | 2.91× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,726.5 | 1,280.0 | 2.91× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,559.5 | 1,909.0 | 2.91× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,385.5 | 475.5 | 2.91× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,676.5 | 1,261.5 | 2.91× faster |
| round.decimals | 1,024 elements | 3,625.4 | 1,243.6 | 2.92× faster |
| integer positive | 1,024 elements, int64 | 597.5 | 204.9 | 2.92× faster |
| broadcast arrays | 1,024 elements | 1,067.6 | 365.9 | 2.92× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,850.5 | 1,319.5 | 2.92× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,092.0 | 1,059.5 | 2.92× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,426.0 | 1,516.5 | 2.92× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 1,148.5 | 393.5 | 2.92× faster |
| argmin | 1,024 elements | 1,111.2 | 380.7 | 2.92× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,293.0 | 1,127.5 | 2.92× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 736.5 | 252.0 | 2.92× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 1,134.5 | 388.0 | 2.92× faster |
| operator.matmul | 1,024 elements | 858.3 | 293.4 | 2.93× faster |
| flatnonzero | 3 elements | 882.6 | 301.5 | 2.93× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,957.0 | 1,010.0 | 2.93× faster |
| logical not | 1,024 elements | 1,065.4 | 363.8 | 2.93× faster |
| arange | 1,024 elements | 683.1 | 233.2 | 2.93× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 691.5 | 236.0 | 2.93× faster |
| around.decimals | 1,024 elements | 3,657.6 | 1,248.2 | 2.93× faster |
| vector norm: ord=0, axis=0 | 512 elements | 3,401.7 | 1,160.7 | 2.93× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,276.5 | 435.5 | 2.93× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,777.0 | 1,286.0 | 2.94× faster |
| diag | 32 elements | 1,325.9 | 451.3 | 2.94× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,077.0 | 1,047.0 | 2.94× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,311.0 | 446.0 | 2.94× faster |
| random.rand | 3 elements | 520.1 | 176.8 | 2.94× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,764.5 | 1,279.0 | 2.94× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,319.0 | 447.5 | 2.95× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,632.5 | 1,570.5 | 2.95× faster |
| operator.right shift | 1,024 elements | 886.2 | 300.3 | 2.95× faster |
| inner | 1,024 elements | 845.0 | 286.2 | 2.95× faster |
| integer operator.greater | 3 elements, int64 | 421.7 | 142.8 | 2.95× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 17,845.5 | 6,039.0 | 2.96× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,087.5 | 368.0 | 2.96× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,413.0 | 478.0 | 2.96× faster |
| Arguments: diff order axis | 512 × 3, float64 | 9,541.1 | 3,226.7 | 2.96× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 3,760.5 | 1,271.5 | 2.96× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,714.5 | 1,932.0 | 2.96× faster |
| integer operator.invert | 3 elements, int64 | 368.6 | 124.6 | 2.96× faster |
| integer operator.less equal | 3 elements, int64 | 421.8 | 142.5 | 2.96× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 17,884.0 | 6,040.0 | 2.96× faster |
| 3D vector absolute value | pre-existing rows | 360.5 | 121.7 | 2.96× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,757.0 | 1,268.0 | 2.96× faster |
| integer operator.equal | 3 elements, int64 | 423.5 | 142.9 | 2.96× faster |
| integer operator.greater equal | 3 elements, int64 | 422.4 | 142.5 | 2.96× faster |
| integer operator.positive | 3 elements, int64 | 366.1 | 123.5 | 2.96× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,927.0 | 649.8 | 2.97× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,293.5 | 436.0 | 2.97× faster |
| Output reuse: isposinf | 512 × 3, float64 | 2,484.4 | 837.0 | 2.97× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 3,757.5 | 1,265.0 | 2.97× faster |
| integer operator.not equal | 3 elements, int64 | 422.8 | 142.3 | 2.97× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,739.0 | 1,257.5 | 2.97× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 4,542.5 | 1,527.0 | 2.97× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,610.4 | 541.0 | 2.98× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,435.7 | 482.2 | 2.98× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,306.0 | 438.0 | 2.98× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,333.0 | 447.0 | 2.98× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,176.5 | 394.5 | 2.98× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 4,481.0 | 1,502.0 | 2.98× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,263.0 | 1,092.5 | 2.99× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 741.5 | 248.0 | 2.99× faster |
| vecdot | 1,024 elements | 806.9 | 269.6 | 2.99× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,575.0 | 1,528.5 | 2.99× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,529.9 | 510.9 | 2.99× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,756.0 | 1,922.0 | 2.99× faster |
| integer operator.less | 3 elements, int64 | 428.7 | 143.1 | 3.00× faster |
| expm1 | 1,024 elements | 7,474.3 | 2,490.6 | 3.00× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 4,434.5 | 1,472.5 | 3.01× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 742.5 | 246.5 | 3.01× faster |
| Output reuse: clip | 8 × 3, float64 | 1,829.3 | 606.7 | 3.02× faster |
| 3D vector unary plus | pre-existing rows | 372.8 | 123.6 | 3.02× faster |
| 2D vector unary plus | pre-existing rows | 372.5 | 123.5 | 3.02× faster |
| sign | 1,024 elements | 1,213.4 | 402.0 | 3.02× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,329.0 | 440.0 | 3.02× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,806.0 | 1,260.0 | 3.02× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,382.0 | 457.5 | 3.02× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,955.0 | 1,308.5 | 3.02× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,395.0 | 461.5 | 3.02× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 794.0 | 262.5 | 3.02× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,384.5 | 456.5 | 3.03× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,359.0 | 448.0 | 3.03× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 4,460.0 | 1,468.5 | 3.04× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,358.5 | 447.0 | 3.04× faster |
| Arguments: unique equal nan | 512 elements | 11,405.8 | 3,750.1 | 3.04× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,794.0 | 1,245.5 | 3.05× faster |
| broadcast arrays | 3 elements | 1,078.0 | 353.3 | 3.05× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,376.5 | 451.0 | 3.05× faster |
| variable-count repeat | 512 elements, float64, reversed | 15,404.0 | 5,044.5 | 3.05× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,976.5 | 1,302.0 | 3.05× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,310.5 | 429.0 | 3.05× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,431.5 | 468.5 | 3.06× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,303.5 | 426.5 | 3.06× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 1,166.0 | 381.5 | 3.06× faster |
| Output reuse: divmod | 512 × 3, float64 | 14,934.5 | 4,881.8 | 3.06× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 2,232.6 | 729.7 | 3.06× faster |
| bool | scalar 1,024 | 255.8 | 83.6 | 3.06× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,374.0 | 449.0 | 3.06× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 4,586.5 | 1,498.5 | 3.06× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,623.0 | 1,509.5 | 3.06× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,933.0 | 957.0 | 3.06× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,288.0 | 419.5 | 3.07× faster |
| bool | scalar 3 | 255.4 | 83.1 | 3.07× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,896.0 | 1,267.5 | 3.07× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 3,621.5 | 1,177.5 | 3.08× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 701.5 | 228.0 | 3.08× faster |
| Output reuse: floor divide | 512 × 3, float64 | 13,651.4 | 4,433.5 | 3.08× faster |
| Output reuse: radians | 512 × 3, float64 | 2,394.1 | 776.9 | 3.08× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,353.0 | 438.0 | 3.09× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,538.0 | 1,468.0 | 3.09× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 770.5 | 249.0 | 3.09× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 616.0 | 199.0 | 3.10× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 21,666.0 | 6,997.0 | 3.10× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,828.0 | 1,558.5 | 3.10× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,464.5 | 1,763.5 | 3.10× faster |
| Array protocol: contains | 1,024 int64 elements | 1,766.0 | 569.8 | 3.10× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,341.0 | 432.5 | 3.10× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,138.0 | 367.0 | 3.10× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 2,252.3 | 725.6 | 3.10× faster |
| variable-count repeat | 512 elements, float64, contiguous | 14,898.5 | 4,796.5 | 3.11× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,976.0 | 1,601.5 | 3.11× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,797.0 | 1,222.0 | 3.11× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,466.0 | 1,756.5 | 3.11× faster |
| squared length | 1,024 elements | 707.1 | 227.1 | 3.11× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,890.5 | 1,569.5 | 3.12× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,287.5 | 413.0 | 3.12× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,280.5 | 410.5 | 3.12× faster |
| in-place power | 3 elements | 440.0 | 141.0 | 3.12× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,791.0 | 1,214.0 | 3.12× faster |
| linspace: dtype=bool | 512 samples | 6,428.2 | 2,057.8 | 3.12× faster |
| negative | 3 elements | 377.4 | 120.5 | 3.13× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,322.1 | 422.0 | 3.13× faster |
| sin | 1,024 elements | 6,818.9 | 2,169.8 | 3.14× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 672.9 | 213.9 | 3.15× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 21,546.5 | 6,848.0 | 3.15× faster |
| integer operator.true divide | 3 elements, int64 | 864.4 | 274.6 | 3.15× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 3,743.0 | 1,189.0 | 3.15× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,339.5 | 425.0 | 3.15× faster |
| ptp | 1,024 elements | 2,515.6 | 797.5 | 3.15× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,853.0 | 1,538.0 | 3.16× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,030.0 | 1,593.5 | 3.16× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,382.5 | 437.5 | 3.16× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 797.0 | 252.0 | 3.16× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,375.0 | 434.5 | 3.16× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,356.5 | 428.5 | 3.17× faster |
| isneginf | 1,024 elements | 1,763.9 | 556.5 | 3.17× faster |
| eye | 2 × 2 | 1,054.6 | 332.6 | 3.17× faster |
| array equal | 1,024 elements | 1,829.8 | 576.8 | 3.17× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,883.5 | 1,538.5 | 3.17× faster |
| diff | 3 elements | 1,735.4 | 546.1 | 3.18× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,411.0 | 444.0 | 3.18× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 7,192.8 | 2,257.5 | 3.19× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,923.5 | 1,231.0 | 3.19× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,146.0 | 359.5 | 3.19× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 18,349.0 | 5,753.0 | 3.19× faster |
| Arguments: clip bounds | 512 × 3, float64 | 2,672.5 | 837.0 | 3.19× faster |
| Output reuse: fmin | 8 × 3, float64 | 682.3 | 213.5 | 3.20× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 18,352.0 | 5,737.0 | 3.20× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 3,673.5 | 1,148.0 | 3.20× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,357.0 | 424.0 | 3.20× faster |
| integer operator.positive | 1,024 elements, int64 | 638.7 | 199.5 | 3.20× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 371.5 | 115.9 | 3.21× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 2,090.0 | 652.0 | 3.21× faster |
| ix  | 1,024 elements | 1,918.0 | 598.0 | 3.21× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,947.4 | 606.9 | 3.21× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,738.5 | 1,473.0 | 3.22× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,390.5 | 432.0 | 3.22× faster |
| distance | 1,024 elements | 2,435.2 | 756.3 | 3.22× faster |
| ones like | 1,024 elements | 1,340.0 | 416.0 | 3.22× faster |
| Output reuse: sum | 512 × 3, float64 | 9,033.7 | 2,803.4 | 3.22× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,669.5 | 1,445.5 | 3.23× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,452.5 | 449.5 | 3.23× faster |
| full | 1,024 elements | 979.5 | 303.0 | 3.23× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 3,582.5 | 1,107.0 | 3.24× faster |
| deg2rad | 1,024 elements | 1,755.6 | 542.3 | 3.24× faster |
| variable-count repeat | 512 elements, int64, reversed | 15,418.5 | 4,758.5 | 3.24× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,383.5 | 425.5 | 3.25× faster |
| radians | 1,024 elements | 1,758.1 | 540.6 | 3.25× faster |
| nanmax | 1,024 elements, finite/NaN | 2,926.4 | 899.8 | 3.25× faster |
| linspace: dtype=float64 | 512 samples | 5,648.1 | 1,736.0 | 3.25× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,378.0 | 423.5 | 3.25× faster |
| log10 | 1,024 elements | 9,379.6 | 2,882.4 | 3.25× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,117.0 | 1,264.0 | 3.26× faster |
| Output reuse: ptp | 8 × 3, float64 | 3,086.3 | 947.3 | 3.26× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,062.0 | 1,246.5 | 3.26× faster |
| outer | 1,024 elements | 11,370.9 | 3,486.6 | 3.26× faster |
| Output reuse: stack | 8 × 3, float64 | 2,235.3 | 681.7 | 3.28× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,512.5 | 1,681.0 | 3.28× faster |
| array equiv | 3 elements | 1,568.6 | 478.0 | 3.28× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 3,832.0 | 1,167.5 | 3.28× faster |
| fmin.different | 3 elements | 424.0 | 129.1 | 3.28× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 1,053.0 | 320.0 | 3.29× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,376.5 | 418.0 | 3.29× faster |
| ix  | 3 elements | 1,914.0 | 580.8 | 3.30× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,975.5 | 1,205.0 | 3.30× faster |
| Arguments: index range | 8 × 3, float64 | 2,125.0 | 643.3 | 3.30× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 704.8 | 213.2 | 3.31× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,444.0 | 436.5 | 3.31× faster |
| operator.left shift | 1,024 elements | 759.8 | 229.6 | 3.31× faster |
| moveaxis | 16 × 64 | 2,068.0 | 624.9 | 3.31× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,752.5 | 1,133.0 | 3.31× faster |
| cos | 1,024 elements | 7,592.5 | 2,292.3 | 3.31× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 686.8 | 207.3 | 3.31× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,357.5 | 409.0 | 3.32× faster |
| eye | 32 × 32 | 1,413.8 | 425.8 | 3.32× faster |
| Output reuse: fmax | 8 × 3, float64 | 682.4 | 205.4 | 3.32× faster |
| Array method: min | 3 elements | 537.9 | 161.9 | 3.32× faster |
| full like | 1,024 elements | 1,144.1 | 344.3 | 3.32× faster |
| Output reuse: maximum | 512 × 3, float64 | 1,418.5 | 426.7 | 3.32× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 2,965.4 | 891.3 | 3.33× faster |
| Array method: prod | 3 elements | 681.2 | 204.7 | 3.33× faster |
| Output reuse: fmax | 512 × 3, float64 | 1,411.3 | 424.0 | 3.33× faster |
| sum method: out | 8 × 4 × 3, float64 | 1,876.2 | 562.4 | 3.34× faster |
| variable-count repeat | 512 elements, int64, contiguous | 14,944.5 | 4,478.0 | 3.34× faster |
| cumsum | 1,024 elements | 3,908.8 | 1,171.2 | 3.34× faster |
| moveaxis | 1 × 3 | 2,084.2 | 624.1 | 3.34× faster |
| Array method: prod | 1,024 elements | 1,741.0 | 521.2 | 3.34× faster |
| Output reuse: fmin | 512 × 3, float64 | 1,419.8 | 424.7 | 3.34× faster |
| Arguments: clip aliases | 512 × 3, float64 | 3,109.8 | 929.3 | 3.35× faster |
| Array method: sum | 1,024 elements | 763.5 | 228.1 | 3.35× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 1,063.5 | 317.5 | 3.35× faster |
| Array method: max | 3 elements | 539.0 | 160.9 | 3.35× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 12,291.5 | 3,665.5 | 3.35× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,950.3 | 581.0 | 3.36× faster |
| take | 3 elements | 856.2 | 254.9 | 3.36× faster |
| Arguments: searchsorted right | 512 elements | 1,010.1 | 300.6 | 3.36× faster |
| 3D vector negation | pre-existing rows | 378.6 | 112.6 | 3.36× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,456.0 | 433.0 | 3.36× faster |
| Output reuse: minimum | 512 × 3, float64 | 1,435.6 | 426.3 | 3.37× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,603.0 | 1,365.5 | 3.37× faster |
| Array protocol: reversed | 1,024 int64 elements | 26,568.7 | 7,872.3 | 3.37× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 1,138.7 | 337.3 | 3.38× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,532.5 | 1,338.5 | 3.39× faster |
| linspace: dtype=int64 | 512 samples | 7,097.7 | 2,092.6 | 3.39× faster |
| in-place power | 1,024 elements | 784.0 | 231.0 | 3.39× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 3,712.3 | 1,093.7 | 3.39× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,815.0 | 1,712.0 | 3.40× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 6,330.5 | 1,863.5 | 3.40× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,789.5 | 1,409.5 | 3.40× faster |
| Output reuse: expm1 | 512 × 3, float64 | 11,592.3 | 3,408.3 | 3.40× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 18,538.0 | 5,445.0 | 3.40× faster |
| 2D vector negation | pre-existing rows | 380.3 | 111.7 | 3.40× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,355.5 | 398.0 | 3.41× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,366.5 | 401.0 | 3.41× faster |
| Output reuse: argmax | 8 × 3, float64 | 907.9 | 266.2 | 3.41× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 3,637.7 | 1,065.2 | 3.42× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,856.0 | 1,129.0 | 3.42× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 1,144.2 | 335.0 | 3.42× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 4,843.0 | 1,417.5 | 3.42× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,341.5 | 392.0 | 3.42× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,430.5 | 418.0 | 3.42× faster |
| Output reuse: round | 512 × 3, float64 | 1,367.7 | 399.5 | 3.42× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 11,695.5 | 3,414.0 | 3.43× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 1,133.2 | 330.7 | 3.43× faster |
| array equal | 3 elements | 1,307.5 | 381.3 | 3.43× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,666.0 | 1,360.5 | 3.43× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 12,607.5 | 3,672.0 | 3.43× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 3,051.7 | 888.8 | 3.43× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,416.5 | 1,286.0 | 3.43× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 12,281.5 | 3,574.0 | 3.44× faster |
| Output reuse: argmin | 8 × 3, float64 | 890.8 | 259.2 | 3.44× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,153.5 | 335.0 | 3.44× faster |
| Output reuse: log10 | 512 × 3, float64 | 13,699.8 | 3,970.0 | 3.45× faster |
| rollaxis | 1 × 3 | 613.1 | 177.6 | 3.45× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,411.0 | 408.5 | 3.45× faster |
| rollaxis | 16 × 64 | 611.6 | 176.9 | 3.46× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,228.0 | 355.0 | 3.46× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,537.0 | 1,310.5 | 3.46× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,843.5 | 1,398.0 | 3.46× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 4,848.0 | 1,395.5 | 3.47× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 11,639.5 | 3,350.0 | 3.47× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 12,492.5 | 3,591.5 | 3.48× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 11,665.0 | 3,352.0 | 3.48× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 21,010.0 | 6,011.5 | 3.49× faster |
| stack | 3 elements | 1,810.6 | 517.7 | 3.50× faster |
| nanmin | 1,024 elements, finite/NaN | 3,003.7 | 856.5 | 3.51× faster |
| Output reuse: copysign | 8 × 3, float64 | 661.1 | 188.5 | 3.51× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 6,189.5 | 1,764.5 | 3.51× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,412.0 | 402.0 | 3.51× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 11,598.5 | 3,302.0 | 3.51× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 6,149.0 | 1,750.5 | 3.51× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 19,638.0 | 5,588.5 | 3.51× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 2,501.0 | 711.5 | 3.52× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,564.5 | 1,296.5 | 3.52× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,459.5 | 982.0 | 3.52× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,657.0 | 1,320.0 | 3.53× faster |
| ravel multi index | 3 elements | 918.4 | 259.1 | 3.54× faster |
| trace | 32 × 32 | 1,092.4 | 307.5 | 3.55× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 21,587.0 | 6,074.0 | 3.55× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,523.0 | 1,272.5 | 3.55× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,591.0 | 1,291.5 | 3.55× faster |
| intp | scalar 1,024 | 290.9 | 81.8 | 3.56× faster |
| sin out | 512 elements | 3,994.9 | 1,123.1 | 3.56× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 2,578.0 | 724.0 | 3.56× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 4,910.5 | 1,378.5 | 3.56× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 3,269.3 | 917.3 | 3.56× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,705.5 | 1,317.5 | 3.57× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 6,425.0 | 1,797.5 | 3.57× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 19,978.5 | 5,585.0 | 3.58× faster |
| cross | 1,024 × 3 | 22,922.3 | 6,406.3 | 3.58× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,689.5 | 1,307.5 | 3.59× faster |
| isposinf | 1,024 elements | 2,225.6 | 620.2 | 3.59× faster |
| intp | scalar 3 | 290.8 | 81.0 | 3.59× faster |
| hstack | 1,024 elements | 1,938.8 | 539.3 | 3.60× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 22,045.5 | 6,122.0 | 3.60× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,615.0 | 1,002.0 | 3.61× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,874.0 | 1,350.5 | 3.61× faster |
| Array method: any | 3 elements | 1,179.7 | 326.5 | 3.61× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 11,613.5 | 3,212.5 | 3.62× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 19,118.0 | 5,287.5 | 3.62× faster |
| linalg.norm | 1,024 elements | 1,147.9 | 316.6 | 3.63× faster |
| in-place left shift | 1,024 elements | 1,258.5 | 347.0 | 3.63× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 27,796.5 | 7,658.0 | 3.63× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 3,401.0 | 936.5 | 3.63× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 1,762.0 | 485.0 | 3.63× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,614.5 | 1,268.0 | 3.64× faster |
| Output reuse: cos | 512 × 3, float64 | 10,674.9 | 2,927.4 | 3.65× faster |
| linspace: endpoint=False | 512 samples | 4,618.8 | 1,264.9 | 3.65× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,598.0 | 1,259.0 | 3.65× faster |
| Output reuse: copysign | 512 × 3, float64 | 1,904.9 | 521.5 | 3.65× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 11,302.5 | 3,094.0 | 3.65× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,701.5 | 1,560.5 | 3.65× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,551.0 | 1,245.5 | 3.65× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 12,165.0 | 3,328.5 | 3.65× faster |
| logical or | 1,024 elements | 1,623.5 | 444.0 | 3.66× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 11,619.0 | 3,172.5 | 3.66× faster |
| Arguments: fromiter count | 512 Python integers | 10,303.3 | 2,811.9 | 3.66× faster |
| trace | 1 × 3 | 1,057.8 | 287.9 | 3.67× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,681.5 | 1,543.5 | 3.68× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 2,040.0 | 553.9 | 3.68× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,747.0 | 1,560.0 | 3.68× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,589.5 | 1,244.5 | 3.69× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 4,976.5 | 1,348.5 | 3.69× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 13,477.0 | 3,651.0 | 3.69× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 12,179.0 | 3,298.0 | 3.69× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,665.5 | 1,534.0 | 3.69× faster |
| Output reuse: maximum | 8 × 3, float64 | 692.3 | 187.1 | 3.70× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 13,119.0 | 3,545.0 | 3.70× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 11,677.0 | 3,153.5 | 3.70× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,581.0 | 1,237.0 | 3.70× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 11,192.0 | 3,021.0 | 3.70× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 11,970.0 | 3,230.0 | 3.71× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,588.0 | 1,236.5 | 3.71× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 13,558.0 | 3,652.0 | 3.71× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 1,199.6 | 322.9 | 3.72× faster |
| Output reuse: positive | 512 × 3, float64 | 1,002.8 | 269.0 | 3.73× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,608.0 | 1,236.0 | 3.73× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,502.5 | 1,205.5 | 3.73× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 11,117.5 | 2,976.0 | 3.74× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 21,741.0 | 5,812.0 | 3.74× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,567.5 | 1,221.0 | 3.74× faster |
| Arguments: index tuple | 512 × 3, float64 | 1,616.7 | 432.0 | 3.74× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 10,947.5 | 2,924.0 | 3.74× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 2,270.5 | 606.3 | 3.74× faster |
| linspace: retstep=True | 512 samples | 5,262.0 | 1,400.0 | 3.76× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,712.0 | 1,250.5 | 3.77× faster |
| Arguments: index tuple | 8 × 3, float64 | 1,621.0 | 430.0 | 3.77× faster |
| int64 | scalar 1,024 | 306.4 | 81.2 | 3.77× faster |
| int64 | scalar 3 | 305.5 | 80.9 | 3.78× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 1,210.7 | 320.6 | 3.78× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 13,432.0 | 3,541.5 | 3.79× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,241.5 | 590.5 | 3.80× faster |
| Array protocol: iter | 1,024 int64 elements | 29,291.3 | 7,682.3 | 3.81× faster |
| Output reuse: minimum | 8 × 3, float64 | 708.3 | 185.7 | 3.81× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 19,761.0 | 5,179.0 | 3.82× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 4,985.5 | 1,306.5 | 3.82× faster |
| Output reuse: degrees | 512 × 3, float64 | 2,419.5 | 633.1 | 3.82× faster |
| 2D vector addition | indexed row, tuple as left operand | 841.0 | 220.0 | 3.82× faster |
| Output reuse: sin | 512 × 3, float64 | 10,405.4 | 2,717.4 | 3.83× faster |
| fromiter | 1,024 elements | 19,887.0 | 5,191.6 | 3.83× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 3,757.7 | 980.9 | 3.83× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 7,394.0 | 1,925.0 | 3.84× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 836.2 | 216.5 | 3.86× faster |
| 3D vector addition | indexed row, tuple as left operand | 867.5 | 224.3 | 3.87× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 11,105.5 | 2,871.0 | 3.87× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 830.5 | 213.7 | 3.89× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,097.0 | 1,053.5 | 3.89× faster |
| Output reuse: not equal | 8 × 3, float64 | 658.8 | 169.4 | 3.89× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 841.0 | 215.9 | 3.90× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,915.5 | 1,005.0 | 3.90× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,903.0 | 1,514.5 | 3.90× faster |
| 2D vector addition | indexed row, tuple as right operand | 862.0 | 221.0 | 3.90× faster |
| Output reuse: equal | 8 × 3, float64 | 661.4 | 169.3 | 3.91× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,616.5 | 1,437.5 | 3.91× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 5,019.0 | 1,284.0 | 3.91× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 7,102.5 | 1,817.0 | 3.91× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 867.9 | 222.0 | 3.91× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 3,779.2 | 966.4 | 3.91× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 12,789.0 | 3,266.5 | 3.92× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 13,003.0 | 3,317.5 | 3.92× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,741.0 | 1,464.5 | 3.92× faster |
| 3D vector addition | indexed row, tuple as right operand | 890.9 | 226.8 | 3.93× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,834.0 | 1,485.0 | 3.93× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 864.4 | 219.8 | 3.93× faster |
| Output reuse: tan | 512 × 3, float64 | 11,172.6 | 2,837.8 | 3.94× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 841.7 | 213.5 | 3.94× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,096.0 | 1,038.0 | 3.95× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 12,645.0 | 3,203.5 | 3.95× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 866.9 | 219.6 | 3.95× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,688.5 | 932.5 | 3.96× faster |
| identity | 2 × 2 | 1,405.2 | 354.8 | 3.96× faster |
| Output reuse: less | 8 × 3, float64 | 678.0 | 171.0 | 3.96× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 881.0 | 222.1 | 3.97× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,923.0 | 1,240.5 | 3.97× faster |
| Arguments: full like shape | 8 × 3, float64 | 1,170.0 | 294.5 | 3.97× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 11,076.0 | 2,787.5 | 3.97× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,383.5 | 1,606.5 | 3.97× faster |
| Arguments: searchsorted right | 8 elements | 953.7 | 239.9 | 3.98× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 12,772.0 | 3,205.5 | 3.98× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 5,000.5 | 1,251.0 | 4.00× faster |
| Output reuse: mean | 512 × 3, float64 | 11,682.0 | 2,921.6 | 4.00× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,104.0 | 526.0 | 4.00× faster |
| expand dims | 3 elements | 1,297.6 | 324.4 | 4.00× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,936.5 | 1,233.5 | 4.00× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 866.2 | 216.3 | 4.00× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,749.5 | 1,435.5 | 4.01× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,071.5 | 1,266.0 | 4.01× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 3,283.0 | 819.0 | 4.01× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,267.5 | 316.0 | 4.01× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,985.5 | 993.0 | 4.01× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 1,535.5 | 382.5 | 4.01× faster |
| fabs | 1,024 elements | 1,825.5 | 454.7 | 4.01× faster |
| bincount | 1,024 elements | 1,275.6 | 317.5 | 4.02× faster |
| expand dims | 1,024 elements | 1,304.7 | 324.6 | 4.02× faster |
| degrees | 1,024 elements | 1,755.6 | 436.6 | 4.02× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,601.0 | 1,640.5 | 4.02× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,316.0 | 575.5 | 4.02× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 20,976.5 | 5,206.0 | 4.03× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 2,406.7 | 596.8 | 4.03× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 5,549.5 | 1,373.5 | 4.04× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 1,161.5 | 287.1 | 4.05× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 849.6 | 209.8 | 4.05× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 5,098.5 | 1,259.0 | 4.05× faster |
| rad2deg | 1,024 elements | 1,762.1 | 435.1 | 4.05× faster |
| Arguments: ones like shape | 8 × 3, float64 | 1,181.0 | 291.5 | 4.05× faster |
| amin | 1,024 elements | 1,479.1 | 364.6 | 4.06× faster |
| positive | 1,024 elements | 833.1 | 205.2 | 4.06× faster |
| Output reuse: greater | 8 × 3, float64 | 673.8 | 165.9 | 4.06× faster |
| Output reuse: logical not | 512 × 3, float64 | 1,498.7 | 369.0 | 4.06× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 19,838.5 | 4,876.5 | 4.07× faster |
| Output reuse: greater equal | 8 × 3, float64 | 678.3 | 166.6 | 4.07× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 5,577.5 | 1,369.0 | 4.07× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,252.0 | 307.0 | 4.08× faster |
| Output reuse: less equal | 8 × 3, float64 | 696.7 | 170.7 | 4.08× faster |
| Array protocol: iter | 3 int64 elements | 571.9 | 140.0 | 4.08× faster |
| broadcast shapes | 3 elements | 1,123.7 | 274.2 | 4.10× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 847.3 | 206.3 | 4.11× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,617.5 | 880.5 | 4.11× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 3,876.5 | 943.5 | 4.11× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,139.0 | 1,248.5 | 4.12× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,177.5 | 529.0 | 4.12× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,184.5 | 1,259.5 | 4.12× faster |
| determinant | 32 × 32 | 9,612.0 | 2,331.6 | 4.12× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 877.8 | 212.9 | 4.12× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 21,388.5 | 5,185.0 | 4.13× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,179.5 | 1,254.5 | 4.13× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,409.5 | 583.0 | 4.13× faster |
| identity | 32 × 32 | 1,847.4 | 446.8 | 4.13× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,365.5 | 572.0 | 4.14× faster |
| broadcast shapes | 1,024 elements | 1,135.0 | 274.1 | 4.14× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,476.0 | 597.0 | 4.15× faster |
| meshgrid | two 32-element vectors | 11,213.0 | 2,701.8 | 4.15× faster |
| Output reuse: cumprod | 512 × 3, float64 | 8,717.9 | 2,099.0 | 4.15× faster |
| broadcast to | 3 elements | 2,025.3 | 487.6 | 4.15× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,472.5 | 595.0 | 4.16× faster |
| linalg.det | 32 × 32 | 9,602.5 | 2,310.0 | 4.16× faster |
| unique: return index | 512 elements | 14,581.6 | 3,505.6 | 4.16× faster |
| tan | 1,024 elements | 8,142.3 | 1,953.4 | 4.17× faster |
| full like | 3 elements | 879.1 | 210.6 | 4.17× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,033.5 | 1,205.5 | 4.18× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,522.0 | 603.0 | 4.18× faster |
| repeat | 3 elements | 819.8 | 195.6 | 4.19× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,852.0 | 1,395.0 | 4.19× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,157.5 | 990.0 | 4.20× faster |
| amax | 1,024 elements | 1,466.0 | 348.4 | 4.21× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,179.0 | 992.5 | 4.21× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 22,494.0 | 5,337.0 | 4.21× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 2,168.5 | 514.0 | 4.22× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,457.5 | 582.5 | 4.22× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,272.0 | 538.0 | 4.22× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,488.0 | 588.0 | 4.23× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 1,151.0 | 272.0 | 4.23× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,301.0 | 543.5 | 4.23× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,560.0 | 1,077.0 | 4.23× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,522.0 | 595.5 | 4.24× faster |
| clip | 1,024 elements | 2,358.4 | 556.3 | 4.24× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,467.0 | 579.5 | 4.26× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 22,530.0 | 5,275.5 | 4.27× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 1,105.5 | 258.5 | 4.28× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,527.5 | 591.0 | 4.28× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 2,182.0 | 510.0 | 4.28× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,124.0 | 262.5 | 4.28× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 4,306.0 | 1,005.5 | 4.28× faster |
| around | 1,024 elements | 1,375.1 | 320.6 | 4.29× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,276.5 | 530.5 | 4.29× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,388.5 | 556.5 | 4.29× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,829.6 | 426.2 | 4.29× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,374.0 | 553.0 | 4.29× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 22,078.0 | 5,142.0 | 4.29× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,488.0 | 346.0 | 4.30× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,379.5 | 553.0 | 4.30× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 22,084.0 | 5,129.5 | 4.31× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,278.5 | 528.5 | 4.31× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,552.5 | 591.5 | 4.32× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 5,088.0 | 1,178.5 | 4.32× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 6,715.0 | 1,555.0 | 4.32× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,238.0 | 518.0 | 4.32× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,862.5 | 894.0 | 4.32× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,400.0 | 555.0 | 4.32× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 2,989.4 | 690.6 | 4.33× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,340.0 | 540.5 | 4.33× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,336.0 | 308.0 | 4.34× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,200.0 | 507.0 | 4.34× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,459.0 | 336.0 | 4.34× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,193.0 | 505.0 | 4.34× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,193.0 | 504.0 | 4.35× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 21,937.5 | 5,039.0 | 4.35× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,277.5 | 522.0 | 4.36× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,327.5 | 533.0 | 4.37× faster |
| full | 3 elements | 731.9 | 167.6 | 4.37× faster |
| broadcast to | 1,024 elements | 2,032.4 | 465.4 | 4.37× faster |
| Output reuse: std | 512 × 3, float64 | 29,913.2 | 6,849.2 | 4.37× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,252.5 | 514.5 | 4.38× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 5,275.0 | 1,203.0 | 4.38× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 4,172.5 | 951.5 | 4.39× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 5,260.5 | 1,199.5 | 4.39× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,433.0 | 326.5 | 4.39× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 5,069.0 | 1,151.5 | 4.40× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 4,281.5 | 970.5 | 4.41× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,487.5 | 563.5 | 4.41× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,888.5 | 427.2 | 4.42× faster |
| Output reuse: cumsum | 512 × 3, float64 | 8,709.1 | 1,968.9 | 4.42× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 5,498.7 | 1,243.0 | 4.42× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 21,974.5 | 4,965.5 | 4.43× faster |
| Array method: any | 1,024 elements | 1,461.3 | 330.1 | 4.43× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 2,405.0 | 543.0 | 4.43× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 3,420.4 | 772.2 | 4.43× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 9,644.5 | 2,176.9 | 4.43× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,503.5 | 339.0 | 4.44× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,355.5 | 531.0 | 4.44× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 5,195.0 | 1,169.5 | 4.44× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 2,843.1 | 638.8 | 4.45× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,102.0 | 247.5 | 4.45× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,505.5 | 338.0 | 4.45× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,757.3 | 393.8 | 4.46× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,464.5 | 328.0 | 4.46× faster |
| Output reuse: right shift | 8 × 3, int64 | 761.1 | 170.4 | 4.47× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 780.0 | 174.5 | 4.47× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 9,742.4 | 2,178.1 | 4.47× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,203.0 | 268.5 | 4.48× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 950.0 | 212.0 | 4.48× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,613.5 | 360.0 | 4.48× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,709.0 | 827.5 | 4.48× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 6,362.0 | 1,418.0 | 4.49× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 2,842.2 | 632.8 | 4.49× faster |
| interp | 1,024 elements | 7,311.6 | 1,627.4 | 4.49× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,260.0 | 502.5 | 4.50× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,484.5 | 330.0 | 4.50× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 3,361.7 | 747.2 | 4.50× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 5,427.0 | 1,205.0 | 4.50× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 5,339.5 | 1,185.0 | 4.51× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,391.5 | 530.5 | 4.51× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 5,372.0 | 1,191.5 | 4.51× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,137.5 | 474.0 | 4.51× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,680.0 | 1,037.0 | 4.51× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,291.0 | 507.5 | 4.51× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,125.5 | 249.0 | 4.52× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,363.5 | 522.5 | 4.52× faster |
| Output reuse: fabs | 512 × 3, float64 | 2,400.1 | 530.5 | 4.52× faster |
| integer pow | 1,024 elements, int64 | 2,354.8 | 520.4 | 4.52× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,536.5 | 560.5 | 4.53× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,509.5 | 554.0 | 4.53× faster |
| Output reuse: remainder | 512 × 3, float64 | 12,152.9 | 2,682.4 | 4.53× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 4,322.5 | 954.0 | 4.53× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,380.0 | 524.5 | 4.54× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,350.5 | 297.5 | 4.54× faster |
| in-place bitwise and | 1,024 elements | 1,148.5 | 253.0 | 4.54× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,152.5 | 253.5 | 4.55× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,445.5 | 537.5 | 4.55× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,362.5 | 299.0 | 4.56× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 5,282.5 | 1,159.0 | 4.56× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 1,186.0 | 260.0 | 4.56× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 889.5 | 195.0 | 4.56× faster |
| Output reuse: var | 512 × 3, float64 | 29,104.6 | 6,373.8 | 4.57× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 900.0 | 197.0 | 4.57× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,441.5 | 315.5 | 4.57× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,461.5 | 538.0 | 4.58× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,148.5 | 251.0 | 4.58× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,452.0 | 535.5 | 4.58× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,591.0 | 565.5 | 4.58× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,763.5 | 384.5 | 4.59× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 5,458.5 | 1,189.5 | 4.59× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,362.0 | 514.5 | 4.59× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 5,443.5 | 1,185.5 | 4.59× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,637.0 | 792.0 | 4.59× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,522.5 | 548.5 | 4.60× faster |
| integer power | 1,024 elements, int64 | 2,379.1 | 516.7 | 4.60× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,321.0 | 504.0 | 4.61× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,609.5 | 566.5 | 4.61× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,325.0 | 504.5 | 4.61× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,410.5 | 523.0 | 4.61× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 757.3 | 164.3 | 4.61× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,883.0 | 1,275.5 | 4.61× faster |
| 2D vector addition | existing row, tuple as right operand | 686.4 | 148.8 | 4.61× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 761.1 | 164.7 | 4.62× faster |
| Output reuse: argmin | 512 × 3, float64 | 4,023.7 | 870.2 | 4.62× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 5,459.5 | 1,180.5 | 4.62× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 5,363.5 | 1,159.0 | 4.63× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,767.5 | 1,030.0 | 4.63× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 870.5 | 188.0 | 4.63× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,324.0 | 501.5 | 4.63× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,626.0 | 566.5 | 4.64× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 5,271.5 | 1,137.0 | 4.64× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 25,507.0 | 5,499.0 | 4.64× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,561.5 | 552.0 | 4.64× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,492.0 | 537.0 | 4.64× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,190.5 | 472.0 | 4.64× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,582.0 | 340.5 | 4.65× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,123.0 | 241.5 | 4.65× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 1,165.0 | 250.5 | 4.65× faster |
| Arguments: std dtype | 512 × 3, float64 | 30,358.1 | 6,524.5 | 4.65× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,452.5 | 527.0 | 4.65× faster |
| in-place bitwise xor | 1,024 elements | 1,196.5 | 257.0 | 4.66× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,528.5 | 328.0 | 4.66× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,234.5 | 479.5 | 4.66× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 939.0 | 201.3 | 4.66× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 920.0 | 197.0 | 4.67× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,515.5 | 324.5 | 4.67× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 760.8 | 162.9 | 4.67× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,343.0 | 501.5 | 4.67× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,318.5 | 496.0 | 4.67× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 5,723.5 | 1,224.0 | 4.68× faster |
| Arguments: std correction | 512 × 3, float64 | 30,405.6 | 6,498.1 | 4.68× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,590.0 | 553.5 | 4.68× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 21,202.5 | 4,530.5 | 4.68× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,925.0 | 838.5 | 4.68× faster |
| in-place bitwise or | 1,024 elements | 1,196.0 | 255.5 | 4.68× faster |
| Output reuse: left shift | 8 × 3, int64 | 766.0 | 163.5 | 4.69× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 2,171.0 | 463.0 | 4.69× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,429.0 | 518.0 | 4.69× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,745.5 | 1,224.0 | 4.69× faster |
| Arguments: std ddof | 512 × 3, float64 | 30,873.4 | 6,577.1 | 4.69× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,455.5 | 523.0 | 4.70× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 5,699.5 | 1,212.0 | 4.70× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,359.0 | 288.5 | 4.71× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 2,420.5 | 513.5 | 4.71× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 5,309.0 | 1,125.0 | 4.72× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 5,996.0 | 1,269.5 | 4.72× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 21,176.0 | 4,482.0 | 4.72× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,360.0 | 499.0 | 4.73× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 955.5 | 202.0 | 4.73× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,535.0 | 535.5 | 4.73× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,482.5 | 524.0 | 4.74× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,462.5 | 518.5 | 4.75× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,272.5 | 267.5 | 4.76× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,390.5 | 502.5 | 4.76× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 4,235.5 | 890.0 | 4.76× faster |
| count nonzero | 1,024 elements | 779.7 | 163.8 | 4.76× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,094.5 | 1,068.5 | 4.77× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 1,103.0 | 231.0 | 4.77× faster |
| Arguments: index memoryview | 512 × 3, float64 | 7,455.7 | 1,560.5 | 4.78× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,599.5 | 544.0 | 4.78× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,936.0 | 1,242.0 | 4.78× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,373.0 | 496.0 | 4.78× faster |
| round | 1,024 elements | 1,326.3 | 277.2 | 4.78× faster |
| matmul | 3 elements | 770.0 | 160.8 | 4.79× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 688.6 | 143.8 | 4.79× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 693.4 | 144.8 | 4.79× faster |
| 2D vector subtraction | existing row, tuple as left operand | 688.2 | 143.7 | 4.79× faster |
| Arguments: var correction | 512 × 3, float64 | 29,522.7 | 6,160.1 | 4.79× faster |
| vecdot | 3 elements | 722.9 | 150.8 | 4.79× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,174.5 | 245.0 | 4.79× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 5,214.0 | 1,087.0 | 4.80× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,788.0 | 1,206.5 | 4.80× faster |
| 2D vector addition | existing row, tuple as left operand | 696.8 | 145.2 | 4.80× faster |
| Output reuse: stack | 512 × 3, float64 | 7,052.1 | 1,469.3 | 4.80× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 26,195.5 | 5,457.5 | 4.80× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 21,128.5 | 4,401.5 | 4.80× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 682.2 | 142.0 | 4.80× faster |
| Arguments: var ddof | 512 × 3, float64 | 29,784.9 | 6,198.7 | 4.81× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,571.5 | 535.0 | 4.81× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,122.5 | 233.5 | 4.81× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,539.5 | 527.0 | 4.82× faster |
| interp.unordered | 1,024 elements | 60,986.8 | 12,649.3 | 4.82× faster |
| integer operator.power | 1,024 elements, int64 | 2,460.9 | 510.1 | 4.82× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,651.5 | 964.0 | 4.83× faster |
| 3D vector addition | existing row, tuple as right operand | 728.1 | 150.7 | 4.83× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 3,471.2 | 718.4 | 4.83× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 2,242.0 | 464.0 | 4.83× faster |
| Arguments: diff order axis | 8 × 3, float64 | 3,960.0 | 818.8 | 4.84× faster |
| where | 3 elements | 837.5 | 172.9 | 4.84× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,574.5 | 531.0 | 4.85× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,444.0 | 504.0 | 4.85× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,617.0 | 539.5 | 4.85× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,365.5 | 487.5 | 4.85× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,471.0 | 508.5 | 4.86× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,315.5 | 476.5 | 4.86× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 10,208.0 | 2,099.0 | 4.86× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 22,040.5 | 4,527.5 | 4.87× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,602.0 | 533.0 | 4.88× faster |
| 2D vector subtraction | existing row, tuple as right operand | 687.6 | 140.8 | 4.88× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,609.0 | 534.0 | 4.89× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,765.8 | 565.8 | 4.89× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,200.5 | 245.5 | 4.89× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,614.0 | 534.5 | 4.89× faster |
| 3D vector addition | existing row, tuple as left operand | 728.9 | 148.5 | 4.91× faster |
| Arguments: var dtype | 512 × 3, float64 | 29,379.2 | 5,985.2 | 4.91× faster |
| repeat | 1,024 elements | 2,834.3 | 576.5 | 4.92× faster |
| array split | 1,024 elements | 5,728.5 | 1,165.1 | 4.92× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 21,979.5 | 4,469.5 | 4.92× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,612.5 | 531.0 | 4.92× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 3,450.0 | 701.2 | 4.92× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 21,845.0 | 4,437.5 | 4.92× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,551.0 | 518.0 | 4.92× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,389.0 | 282.0 | 4.93× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 4,331.0 | 877.0 | 4.94× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,506.5 | 507.5 | 4.94× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 712.2 | 144.1 | 4.94× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 2,368.0 | 479.0 | 4.94× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,390.5 | 483.5 | 4.94× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 26,475.0 | 5,352.5 | 4.95× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,460.5 | 497.0 | 4.95× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 729.4 | 147.0 | 4.96× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 21,796.0 | 4,391.0 | 4.96× faster |
| nonzero | 1,024 elements | 2,938.6 | 591.8 | 4.97× faster |
| flatnonzero | 1,024 elements | 3,389.4 | 682.5 | 4.97× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,242.0 | 250.0 | 4.97× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 5,176.0 | 1,041.0 | 4.97× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,401.5 | 482.5 | 4.98× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 5,054.5 | 1,015.5 | 4.98× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 726.3 | 145.9 | 4.98× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 22,510.5 | 4,511.5 | 4.99× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,557.5 | 512.5 | 4.99× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,525.0 | 906.0 | 4.99× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 26,844.5 | 5,373.0 | 5.00× faster |
| meshgrid | two 3-element vectors | 10,069.6 | 2,013.5 | 5.00× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,361.0 | 472.0 | 5.00× faster |
| 3D vector subtraction | existing row, tuple as right operand | 716.5 | 143.0 | 5.01× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 18,218.2 | 3,635.9 | 5.01× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,129.5 | 1,023.0 | 5.01× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,551.0 | 508.5 | 5.02× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,169.0 | 233.0 | 5.02× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,612.0 | 520.0 | 5.02× faster |
| Arguments: prod dtype | 8 × 3, float64 | 2,185.4 | 434.4 | 5.03× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 690.7 | 137.0 | 5.04× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,538.0 | 502.5 | 5.05× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,308.5 | 457.0 | 5.05× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,546.0 | 503.0 | 5.06× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,157.0 | 228.5 | 5.06× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 6,504.0 | 1,284.0 | 5.07× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,599.5 | 513.0 | 5.07× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 13,334.3 | 2,629.3 | 5.07× faster |
| Arguments: array split axis | 512 × 3, float64 | 5,318.3 | 1,048.3 | 5.07× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,341.0 | 461.0 | 5.08× faster |
| Array protocol: repr | 1,024 int64 elements | 29,854.9 | 5,869.6 | 5.09× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 713.1 | 140.0 | 5.09× faster |
| split | 1,024 elements | 6,421.1 | 1,260.5 | 5.09× faster |
| Output reuse: logical xor | 512 × 3, float64 | 2,085.3 | 409.1 | 5.10× faster |
| 3D vector subtraction | existing row, tuple as left operand | 746.5 | 146.3 | 5.10× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,338.0 | 457.5 | 5.11× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 4,827.5 | 939.5 | 5.14× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 4,407.5 | 857.5 | 5.14× faster |
| Arguments: array split axis | 8 × 3, float64 | 5,324.0 | 1,035.0 | 5.14× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,282.0 | 443.5 | 5.15× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,402.0 | 466.0 | 5.15× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,495.0 | 484.0 | 5.15× faster |
| Array method: sum | 3 elements | 533.8 | 103.5 | 5.16× faster |
| outer | 3 elements | 1,783.2 | 344.7 | 5.17× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 5,846.0 | 1,130.0 | 5.17× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,529.0 | 488.0 | 5.18× faster |
| array | 1,024 elements | 30,389.1 | 5,860.8 | 5.19× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,479.0 | 478.0 | 5.19× faster |
| zeros like: dtype=bool | 8 elements | 1,063.7 | 204.5 | 5.20× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,796.0 | 921.0 | 5.21× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,250.0 | 431.0 | 5.22× faster |
| prod | 1,024 elements | 2,446.2 | 468.2 | 5.22× faster |
| array split | 3 elements | 5,059.9 | 968.4 | 5.23× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 4,819.0 | 919.5 | 5.24× faster |
| arctan2 | 1,024 elements | 16,669.2 | 3,176.2 | 5.25× faster |
| sum function: out | 8 × 4 × 3, float64 | 2,731.3 | 519.9 | 5.25× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,415.0 | 458.0 | 5.27× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,410.0 | 455.5 | 5.29× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,549.0 | 481.5 | 5.29× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,481.0 | 467.5 | 5.31× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,264.0 | 426.0 | 5.31× faster |
| split | 3 elements | 5,652.2 | 1,063.5 | 5.31× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 5,971.0 | 1,122.5 | 5.32× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 41,338.5 | 7,744.5 | 5.34× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,463.0 | 460.5 | 5.35× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,366.5 | 441.5 | 5.36× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,426.5 | 452.5 | 5.36× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,792.5 | 892.5 | 5.37× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,528.5 | 470.5 | 5.37× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 1,295.2 | 240.7 | 5.38× faster |
| Array method: mean | 1,024 elements | 2,365.0 | 438.6 | 5.39× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 3,972.1 | 736.4 | 5.39× faster |
| sinh | 1,024 elements | 13,913.2 | 2,576.9 | 5.40× faster |
| searchsorted | 3 elements | 890.0 | 163.9 | 5.43× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,477.0 | 456.0 | 5.43× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 5,690.0 | 1,043.1 | 5.45× faster |
| integer operator.matmul | 3 elements, int64 | 766.2 | 140.3 | 5.46× faster |
| zeros like: dtype=float | 8 elements | 1,032.2 | 188.9 | 5.46× faster |
| argsort | 3 elements, non-monotonic | 1,114.9 | 203.1 | 5.49× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,458.0 | 447.0 | 5.50× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,581.0 | 468.5 | 5.51× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,667.0 | 484.0 | 5.51× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,322.5 | 421.0 | 5.52× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 4,607.0 | 834.5 | 5.52× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 4,826.0 | 870.0 | 5.55× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,336.5 | 421.0 | 5.55× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,294.0 | 413.0 | 5.55× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 2,240.0 | 403.0 | 5.56× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,479.5 | 446.0 | 5.56× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,647.0 | 835.5 | 5.56× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,262.5 | 406.0 | 5.57× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,364.0 | 423.0 | 5.59× faster |
| Arguments: prod dtype | 512 × 3, float64 | 9,497.9 | 1,699.2 | 5.59× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 4,714.0 | 842.5 | 5.60× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 8,809.2 | 1,573.8 | 5.60× faster |
| around | 3 elements | 974.4 | 174.0 | 5.60× faster |
| zeros like: dtype=int | 8 elements | 1,065.8 | 189.7 | 5.62× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 40,782.5 | 7,243.0 | 5.63× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 6,791.5 | 1,201.0 | 5.65× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 2,874.6 | 506.5 | 5.68× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,424.5 | 425.5 | 5.70× faster |
| Array method: all | 3 elements | 1,001.7 | 175.4 | 5.71× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,356.0 | 411.5 | 5.73× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 6,802.0 | 1,185.0 | 5.74× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 4,696.5 | 814.0 | 5.77× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 3,260.0 | 564.2 | 5.78× faster |
| interp.periodic | 3 elements | 8,875.6 | 1,533.3 | 5.79× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,272.0 | 392.0 | 5.80× faster |
| zeros like: dtype=float | 512 elements | 1,327.4 | 228.5 | 5.81× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,221.5 | 382.0 | 5.82× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 4,913.5 | 842.5 | 5.83× faster |
| zeros like: dtype=bool | 512 elements | 1,181.8 | 202.6 | 5.83× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,378.5 | 407.5 | 5.84× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,335.5 | 400.0 | 5.84× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,406.0 | 410.5 | 5.86× faster |
| Output reuse: sinh | 512 × 3, float64 | 21,076.3 | 3,589.9 | 5.87× faster |
| Arguments: interp period | 8 elements | 9,397.5 | 1,600.4 | 5.87× faster |
| argmax | 3 elements | 885.3 | 150.5 | 5.88× faster |
| Output reuse: argmax | 512 × 3, float64 | 4,914.7 | 834.3 | 5.89× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 6,207.5 | 1,051.0 | 5.91× faster |
| argmin | 3 elements | 878.4 | 148.5 | 5.92× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 6,916.0 | 1,164.0 | 5.94× faster |
| Output reuse: round | 8 × 3, float64 | 954.9 | 160.2 | 5.96× faster |
| in-place bitwise xor | 3 elements | 888.5 | 149.0 | 5.96× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 4,842.5 | 811.0 | 5.97× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 2,636.7 | 438.6 | 6.01× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,310.5 | 384.0 | 6.02× faster |
| Output reuse: take | 512 × 3, float64 | 3,521.1 | 584.6 | 6.02× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 3,674.0 | 609.5 | 6.03× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,930.5 | 816.5 | 6.04× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 6,400.0 | 1,054.0 | 6.07× faster |
| isclose | 1,024 elements | 17,038.0 | 2,805.3 | 6.07× faster |
| zeros like: dtype=int | 512 elements | 1,347.6 | 221.5 | 6.08× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 2,693.7 | 441.5 | 6.10× faster |
| in-place left shift | 3 elements | 919.5 | 150.5 | 6.11× faster |
| operator.matmul | 3 elements | 791.4 | 129.0 | 6.13× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 3,626.0 | 588.5 | 6.16× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 8,200.5 | 1,328.5 | 6.17× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 8,181.0 | 1,322.0 | 6.19× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 8,548.0 | 1,379.0 | 6.20× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 8,420.5 | 1,355.0 | 6.21× faster |
| in-place bitwise and | 3 elements | 890.0 | 143.0 | 6.22× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 4,338.5 | 697.0 | 6.22× faster |
| inner | 3 elements | 744.9 | 119.5 | 6.23× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 8,063.0 | 1,292.5 | 6.24× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 8,183.0 | 1,307.5 | 6.26× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 3,697.0 | 589.5 | 6.27× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 4,159.0 | 660.0 | 6.30× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 8,509.0 | 1,349.0 | 6.31× faster |
| in-place bitwise or | 3 elements | 887.0 | 140.5 | 6.31× faster |
| Output reuse: vecdot | 512 × 3, float64 | 4,668.8 | 736.8 | 6.34× faster |
| 2D vector cross product | pre-existing rows | 445.2 | 70.1 | 6.35× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 5,193.9 | 807.9 | 6.43× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,795.3 | 279.0 | 6.43× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 4,312.4 | 669.5 | 6.44× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 6,327.4 | 974.3 | 6.49× faster |
| in-place right shift | 3 elements | 931.5 | 143.0 | 6.51× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 27,143.3 | 4,157.2 | 6.53× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 67,996.6 | 10,410.0 | 6.53× faster |
| in-place mod | 3 elements | 929.0 | 142.0 | 6.54× faster |
| Arguments: clip aliases | 8 × 3, float64 | 2,307.1 | 351.9 | 6.56× faster |
| hstack | 3 elements | 1,246.4 | 189.9 | 6.56× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 68,587.0 | 10,397.3 | 6.60× faster |
| Arguments: sort descending | 8 × 3, float64 | 2,644.1 | 399.7 | 6.62× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,742.5 | 414.0 | 6.62× faster |
| ones like | 3 elements | 1,069.4 | 161.3 | 6.63× faster |
| ptp | 3 elements | 2,012.7 | 303.4 | 6.63× faster |
| round | 3 elements | 872.0 | 131.1 | 6.65× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 6,887.0 | 1,034.0 | 6.66× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 2,196.5 | 329.5 | 6.67× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 7,010.5 | 1,051.5 | 6.67× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 8,812.0 | 1,321.0 | 6.67× faster |
| Array method: mean | 3 elements | 2,017.2 | 301.7 | 6.69× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 9,253.5 | 1,375.6 | 6.73× faster |
| Output reuse: ptp | 512 × 3, float64 | 36,799.6 | 5,467.2 | 6.73× faster |
| sum | 1,024 elements | 1,565.1 | 232.4 | 6.73× faster |
| Output reuse: nansum | 512 × 3, float64 | 13,037.1 | 1,928.1 | 6.76× faster |
| Output reuse: sum | 8 × 3, float64 | 1,844.5 | 272.5 | 6.77× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 2,462.5 | 363.0 | 6.78× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 11,612.0 | 1,699.0 | 6.83× faster |
| tile | 1,024 elements | 2,871.3 | 418.7 | 6.86× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 7,844.5 | 1,142.5 | 6.87× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 7,705.0 | 1,120.5 | 6.88× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 2,973.0 | 431.0 | 6.90× faster |
| Output reuse: all | 512 × 3, float64 | 8,504.9 | 1,232.1 | 6.90× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,532.5 | 365.5 | 6.93× faster |
| ravel multi index | 1,024 elements | 5,854.3 | 843.6 | 6.94× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 7,723.0 | 1,109.5 | 6.96× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,366.0 | 339.5 | 6.97× faster |
| zeros like | 1,024 elements | 1,251.6 | 179.3 | 6.98× faster |
| remainder | 1,024 elements | 8,307.8 | 1,184.1 | 7.02× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,359.5 | 333.5 | 7.07× faster |
| linspace | 1,024 elements | 5,387.4 | 760.9 | 7.08× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,443.3 | 203.5 | 7.09× faster |
| cumsum | 3 elements | 1,324.5 | 186.3 | 7.11× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 2,476.0 | 348.0 | 7.11× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,418.0 | 337.5 | 7.16× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 17,771.0 | 2,470.0 | 7.19× faster |
| mod | 1,024 elements | 8,420.9 | 1,169.3 | 7.20× faster |
| indices | 2 × 2 | 2,266.1 | 314.1 | 7.21× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 4,452.8 | 617.0 | 7.22× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,798.0 | 387.5 | 7.22× faster |
| Output reuse: take | 8 × 3, float64 | 1,517.1 | 209.0 | 7.26× faster |
| mean method: out | 8 × 4 × 3, float64 | 4,479.0 | 613.8 | 7.30× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,263.0 | 310.0 | 7.30× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,274.5 | 311.5 | 7.30× faster |
| var | 1,024 elements | 10,037.1 | 1,369.4 | 7.33× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,373.0 | 323.5 | 7.34× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 62,787.2 | 8,550.1 | 7.34× faster |
| ones | 3 elements | 793.6 | 107.6 | 7.38× faster |
| Arguments: unique options | 512 elements | 31,865.7 | 4,294.5 | 7.42× faster |
| random.uniform | 3 elements | 1,699.1 | 228.5 | 7.44× faster |
| unique: return index, return counts, return inverse | 512 elements | 32,641.0 | 4,376.7 | 7.46× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 64,609.5 | 8,613.5 | 7.50× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,817.2 | 241.9 | 7.51× faster |
| Output reuse: logical and | 8 × 3, float64 | 1,640.8 | 218.3 | 7.52× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 4,503.0 | 598.0 | 7.53× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,372.0 | 313.5 | 7.57× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,384.0 | 314.5 | 7.58× faster |
| Output reuse: prod | 8 × 3, float64 | 1,819.5 | 239.3 | 7.60× faster |
| Output reuse: nanmax | 512 × 3, float64 | 20,007.1 | 2,620.6 | 7.63× faster |
| Output reuse: logical xor | 8 × 3, float64 | 1,645.3 | 213.9 | 7.69× faster |
| clip | 3 elements | 1,708.8 | 221.9 | 7.70× faster |
| std | 1,024 elements | 10,955.4 | 1,417.1 | 7.73× faster |
| Output reuse: amin | 512 × 3, float64 | 18,881.7 | 2,436.1 | 7.75× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 15,590.0 | 2,008.5 | 7.76× faster |
| Output reuse: logical and | 512 × 3, float64 | 3,598.2 | 462.6 | 7.78× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,623.5 | 336.5 | 7.80× faster |
| zeros like | 3 elements | 913.7 | 117.1 | 7.80× faster |
| Output reuse: nanmin | 512 × 3, float64 | 20,041.8 | 2,562.7 | 7.82× faster |
| Output reuse: amin | 8 × 3, float64 | 2,065.6 | 263.3 | 7.85× faster |
| Output reuse: all | 8 × 3, float64 | 1,881.5 | 239.5 | 7.86× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,578.0 | 326.0 | 7.91× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 21,816.0 | 2,734.5 | 7.98× faster |
| Output reuse: amax | 8 × 3, float64 | 2,080.7 | 260.5 | 7.99× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,269.0 | 283.5 | 8.00× faster |
| diagflat | 32 elements | 4,262.4 | 530.6 | 8.03× faster |
| dot | 3 elements | 542.2 | 67.4 | 8.04× faster |
| 3D vector dot product | pre-existing rows | 543.5 | 67.5 | 8.05× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 4,824.0 | 596.2 | 8.09× faster |
| 2D vector dot product | pre-existing rows | 549.8 | 67.5 | 8.15× faster |
| Output reuse: isneginf | 8 × 3, float64 | 1,211.2 | 148.6 | 8.15× faster |
| isneginf | 3 elements | 1,256.0 | 153.3 | 8.19× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 15,208.5 | 1,856.0 | 8.19× faster |
| mean function: out | 8 × 4 × 3, float64 | 4,882.6 | 593.6 | 8.23× faster |
| sort | 1,024 elements, non-monotonic, repeated | 20,217.3 | 2,440.4 | 8.28× faster |
| operator.divmod | 1,024 elements | 10,164.0 | 1,226.8 | 8.28× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,264.5 | 273.0 | 8.29× faster |
| nansum | 1,024 elements, finite/NaN | 7,286.0 | 877.5 | 8.30× faster |
| Output reuse: any | 8 × 3, float64 | 1,921.3 | 231.0 | 8.32× faster |
| Output reuse: logical or | 8 × 3, float64 | 1,598.5 | 191.2 | 8.36× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,384.5 | 281.5 | 8.47× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,494.7 | 175.9 | 8.50× faster |
| Output reuse: amax | 512 × 3, float64 | 18,932.8 | 2,222.2 | 8.52× faster |
| unique with inverse indices | 512 elements, int64, reversed | 29,280.5 | 3,434.0 | 8.53× faster |
| unique: return index | 8 elements | 4,811.6 | 563.7 | 8.54× faster |
| integer divmod | 1,024 elements, int64 | 10,196.5 | 1,186.4 | 8.59× faster |
| mean | 1,024 elements | 2,671.7 | 308.3 | 8.67× faster |
| Arguments: index memoryview | 8 × 3, float64 | 1,656.7 | 190.7 | 8.69× faster |
| prod | 3 elements | 1,367.3 | 156.5 | 8.74× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 5,004.0 | 572.2 | 8.75× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 25,888.1 | 2,914.7 | 8.88× faster |
| diagflat | 3 elements | 3,849.3 | 432.6 | 8.90× faster |
| any | 3 elements | 1,879.2 | 210.3 | 8.94× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 4,967.9 | 555.2 | 8.95× faster |
| linspace: dtype=int64 | 8 samples | 5,869.7 | 651.8 | 9.01× faster |
| linalg.det | 3 × 3 | 2,372.1 | 263.1 | 9.02× faster |
| determinant | 3 × 3 | 2,373.6 | 263.0 | 9.03× faster |
| cumprod | 3 elements | 1,246.7 | 137.1 | 9.09× faster |
| linspace: dtype=float64 | 8 samples | 4,790.0 | 524.0 | 9.14× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 19,701.0 | 2,155.1 | 9.14× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 20,426.7 | 2,233.8 | 9.14× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 19,899.6 | 2,163.3 | 9.20× faster |
| squared length | 3 elements | 580.7 | 62.6 | 9.28× faster |
| 2D vector squared length | pre-existing rows | 583.9 | 62.6 | 9.33× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,853.9 | 198.6 | 9.33× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 5,817.4 | 619.8 | 9.39× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 28,370.5 | 3,019.0 | 9.40× faster |
| 3D vector squared length | pre-existing rows | 589.7 | 62.3 | 9.47× faster |
| linspace: dtype=bool | 8 samples | 5,321.2 | 555.7 | 9.58× faster |
| Output reuse: prod | 512 × 3, float64 | 8,605.1 | 897.2 | 9.59× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 27,417.5 | 2,836.0 | 9.67× faster |
| linspace: endpoint=False | 8 samples | 3,918.5 | 397.3 | 9.86× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,831.3 | 178.4 | 10.27× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 1,993.9 | 193.9 | 10.28× faster |
| vector norm: ord=3, axis=0 | 8 elements | 3,699.0 | 350.9 | 10.54× faster |
| linspace: retstep=True | 8 samples | 4,481.1 | 422.4 | 10.61× faster |
| any | 1,024 elements | 2,232.8 | 210.1 | 10.63× faster |
| allclose | 1,024 elements | 19,483.9 | 1,824.2 | 10.68× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,585.7 | 147.8 | 10.73× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 3,731.5 | 347.1 | 10.75× faster |
| isposinf | 3 elements | 1,644.4 | 151.3 | 10.87× faster |
| Output reuse: nanmin | 8 × 3, float64 | 2,952.2 | 268.7 | 10.99× faster |
| sum | 3 elements | 1,236.9 | 111.8 | 11.06× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 2,862.9 | 258.4 | 11.08× faster |
| Output reuse: nanmax | 8 × 3, float64 | 2,987.3 | 268.4 | 11.13× faster |
| amax | 3 elements | 1,208.7 | 108.4 | 11.15× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 12,514.0 | 1,120.5 | 11.17× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 15,310.0 | 1,370.5 | 11.17× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 6,383.4 | 570.2 | 11.20× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 15,256.5 | 1,361.5 | 11.21× faster |
| amin | 3 elements | 1,228.9 | 108.5 | 11.33× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 17,632.0 | 1,541.3 | 11.44× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 12,425.0 | 1,078.0 | 11.53× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 12,453.5 | 1,073.0 | 11.61× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 12,704.5 | 1,078.5 | 11.78× faster |
| roll | 1,024 elements | 6,068.4 | 500.7 | 12.12× faster |
| mean | 3 elements | 2,246.5 | 183.9 | 12.22× faster |
| nansum | 3 elements, finite/NaN | 3,610.0 | 294.7 | 12.25× faster |
| tile | 3 elements | 2,379.0 | 193.4 | 12.30× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 13,417.5 | 1,090.5 | 12.30× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 13,122.5 | 1,045.5 | 12.55× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 13,338.5 | 1,061.5 | 12.57× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 13,285.0 | 1,041.5 | 12.76× faster |
| integer mod | 1,024 elements, int64 | 8,471.8 | 655.9 | 12.92× faster |
| linalg.norm | 3 elements | 1,046.3 | 80.6 | 12.98× faster |
| integer operator.remainder | 1,024 elements, int64 | 8,493.9 | 651.4 | 13.04× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 61,400.6 | 4,692.2 | 13.09× faster |
| integer remainder | 1,024 elements, int64 | 8,509.6 | 649.6 | 13.10× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 27,030.0 | 2,035.5 | 13.28× faster |
| argwhere | 3 elements | 1,949.5 | 146.6 | 13.30× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 63,644.9 | 4,775.5 | 13.33× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 63,552.0 | 4,760.9 | 13.35× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 64,223.0 | 4,807.0 | 13.36× faster |
| unique with inverse indices | 512 elements, float64, reversed | 29,153.0 | 2,177.5 | 13.39× faster |
| Output reuse: any | 512 × 3, float64 | 7,565.5 | 563.8 | 13.42× faster |
| 3D vector length (norm) | pre-existing rows | 1,076.8 | 80.2 | 13.43× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 63,789.3 | 4,729.8 | 13.49× faster |
| unique: axis=0, return counts | 512 × 2 | 198,098.1 | 14,660.1 | 13.51× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 16,263.5 | 1,202.2 | 13.53× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 63,951.6 | 4,721.9 | 13.54× faster |
| 2D vector length (norm) | pre-existing rows | 1,067.5 | 78.8 | 13.55× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 64,250.0 | 4,732.8 | 13.58× faster |
| random.seed | seed value | 1,375.2 | 101.0 | 13.62× faster |
| integer floor divide | 1,024 elements, int64 | 8,339.9 | 612.5 | 13.62× faster |
| all | 3 elements | 1,695.8 | 124.2 | 13.65× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 64,313.8 | 4,710.3 | 13.65× faster |
| distance | 3 elements | 1,544.8 | 113.0 | 13.67× faster |
| operator.floordiv | 1,024 elements | 8,369.7 | 609.3 | 13.74× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 15,034.5 | 1,087.5 | 13.82× faster |
| squared distance | 3 elements | 998.7 | 72.0 | 13.87× faster |
| 3D vector squared distance | pre-existing rows | 1,006.0 | 72.4 | 13.90× faster |
| 3D vector distance | pre-existing rows | 1,569.0 | 112.7 | 13.92× faster |
| unravel index | 1,024 elements | 15,462.0 | 1,097.5 | 14.09× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 272,818.6 | 19,329.9 | 14.11× faster |
| 2D vector squared distance | pre-existing rows | 1,010.3 | 71.3 | 14.17× faster |
| unique: axis=0, return index | 512 × 2 | 206,045.6 | 14,489.8 | 14.22× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 15,188.0 | 1,065.5 | 14.25× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 66,073.9 | 4,634.6 | 14.26× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 4,885.0 | 342.5 | 14.26× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 13,045.6 | 911.1 | 14.32× faster |
| 2D vector distance | pre-existing rows | 1,603.9 | 111.4 | 14.40× faster |
| Output reuse: mean | 8 × 3, float64 | 4,052.7 | 275.9 | 14.69× faster |
| linspace: array endpoints, axis=1 | 512 samples | 23,585.9 | 1,603.7 | 14.71× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 68,893.1 | 4,667.4 | 14.76× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 11,684.0 | 786.5 | 14.86× faster |
| random.randint | 3 elements | 4,167.9 | 280.1 | 14.88× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 4,639.0 | 311.5 | 14.89× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 69,372.5 | 4,656.5 | 14.90× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 28,890.5 | 1,939.0 | 14.90× faster |
| Output reuse: logical or | 512 × 3, float64 | 2,933.0 | 196.7 | 14.91× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 12,004.0 | 801.5 | 14.98× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 11,715.5 | 779.5 | 15.03× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 28,751.0 | 1,907.0 | 15.08× faster |
| roll | 3 elements | 5,536.0 | 366.0 | 15.13× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 12,064.5 | 795.0 | 15.18× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 229,032.3 | 15,086.5 | 15.18× faster |
| vector norm: ord=0, axis=0 | 8 elements | 2,544.2 | 167.2 | 15.22× faster |
| normalize | 3 elements | 1,769.7 | 113.9 | 15.54× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 4,019.0 | 255.5 | 15.73× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 73,137.2 | 4,644.2 | 15.75× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 3,895.5 | 246.5 | 15.80× faster |
| linspace | 3 elements | 4,129.5 | 258.1 | 16.00× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 3,088.0 | 189.2 | 16.32× faster |
| 3D vector normalization | pre-existing rows | 1,880.3 | 114.6 | 16.41× faster |
| 2D vector normalization | pre-existing rows | 1,864.5 | 113.1 | 16.49× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 12,546.0 | 757.0 | 16.57× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 12,807.0 | 769.5 | 16.64× faster |
| unique | 1,024 elements | 10,181.6 | 603.5 | 16.87× faster |
| Output reuse: var | 8 × 3, float64 | 10,115.8 | 598.3 | 16.91× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 12,903.0 | 763.0 | 16.91× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 4,252.5 | 249.5 | 17.04× faster |
| mean method: out | 512 × 4 × 3, float64 | 61,838.9 | 3,593.4 | 17.21× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 12,874.5 | 746.5 | 17.25× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 62,035.6 | 3,571.6 | 17.37× faster |
| mean function: out | 512 × 4 × 3, float64 | 61,952.2 | 3,478.9 | 17.81× faster |
| Output reuse: std | 8 × 3, float64 | 10,652.6 | 596.4 | 17.86× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 61,925.8 | 3,454.7 | 17.93× faster |
| nanmax | 3 elements, finite/NaN | 2,535.9 | 140.1 | 18.10× faster |
| linspace: array endpoints, axis=1 | 8 samples | 14,805.9 | 817.8 | 18.10× faster |
| unique: return counts | 8 elements | 9,031.3 | 498.0 | 18.14× faster |
| Output reuse: nansum | 8 × 3, float64 | 4,782.7 | 263.6 | 18.14× faster |
| nanmin | 3 elements, finite/NaN | 2,507.0 | 134.6 | 18.63× faster |
| Arguments: unique equal nan | 8 elements | 8,744.1 | 464.8 | 18.81× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 11,138.0 | 576.5 | 19.32× faster |
| Arguments: var ddof | 8 × 3, float64 | 10,095.7 | 502.3 | 20.10× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 10,909.0 | 528.5 | 20.64× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 24,306.5 | 1,172.0 | 20.74× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 24,948.0 | 1,192.0 | 20.93× faster |
| sum function: out | 512 × 4 × 3, float64 | 58,455.3 | 2,757.3 | 21.20× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 11,674.0 | 547.0 | 21.34× faster |
| Array protocol: contains | 3 int64 elements | 1,436.3 | 67.0 | 21.44× faster |
| Arguments: var correction | 8 × 3, float64 | 10,225.3 | 470.2 | 21.75× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 11,410.5 | 518.5 | 22.01× faster |
| unique: return index, return counts, return inverse | 8 elements | 18,444.0 | 809.6 | 22.78× faster |
| Arguments: std ddof | 8 × 3, float64 | 10,947.4 | 478.4 | 22.88× faster |
| Arguments: var dtype | 8 × 3, float64 | 10,050.8 | 422.8 | 23.77× faster |
| Arguments: std correction | 8 × 3, float64 | 10,723.3 | 439.1 | 24.42× faster |
| Arguments: unique options | 8 elements | 18,810.7 | 756.7 | 24.86× faster |
| unique with inverse indices | 8 elements, int64, reversed | 13,113.5 | 527.0 | 24.88× faster |
| Arguments: std dtype | 8 × 3, float64 | 10,850.9 | 427.6 | 25.38× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 13,073.5 | 512.5 | 25.51× faster |
| unique | 3 elements | 7,046.0 | 270.9 | 26.01× faster |
| unique with inverse indices | 8 elements, float64, reversed | 14,307.5 | 532.5 | 26.87× faster |
| in-place mod | 1,024 elements | 9,021.0 | 335.0 | 26.93× faster |
| isclose | 3 elements | 13,725.4 | 501.3 | 27.38× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 14,539.0 | 501.0 | 29.02× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 58,624.7 | 1,935.5 | 30.29× faster |
| sum method: out | 512 × 4 × 3, float64 | 61,567.0 | 1,998.1 | 30.81× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 61,789.5 | 1,980.9 | 31.19× faster |
| allclose | 3 elements | 15,562.8 | 352.2 | 44.19× faster |
| std | 3 elements | 9,305.3 | 203.4 | 45.75× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 41,890.3 | 857.4 | 48.86× faster |
| unique: axis=0, return index | 8 × 2 | 33,051.1 | 648.1 | 51.00× faster |
| var | 3 elements | 8,747.0 | 156.0 | 56.07× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 52,024.9 | 886.5 | 58.69× faster |
| unique: axis=0, return counts | 8 × 2 | 39,051.3 | 664.3 | 58.79× faster |
| 3D vector cross product | pre-existing rows | 14,999.8 | 123.7 | 121.26× faster |
| cross | 3 elements | 15,169.5 | 123.4 | 122.93× faster |
| Array protocol: repr | 3 int64 elements | 19,408.4 | 101.2 | 191.78× faster |
| coplanar | 4 points | 20,494.3 | 68.5 | 299.19× faster |
| coplanar | 1,024 points | 1,169,498.8 | 1,690.5 | 691.81× faster |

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
