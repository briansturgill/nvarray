# nvarray full benchmark (x86_64, linux)

**2026-12-16 08:55 MST** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1992/1997**
Median nvarray vs NumPy: **3.28× faster** · Average nvarray vs NumPy: **5.41× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| Array method: tolist.rows **NumPy wins** | 3 × 3 float64 | 175.2 | 229.8 | 1.31× slower |
| asarray **NumPy wins** | 1,024 elements | 82.2 | 87.3 | 1.06× slower |
| asarray **NumPy wins** | 3 elements | 82.9 | 87.4 | 1.05× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 83.2 | 86.8 | 1.04× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 83.7 | 86.2 | 1.03× slower |
| Array protocol: len | 1,024 int64 elements | 47.0 | 46.7 | 1.01× faster |
| Output reuse: power | 512 × 3, float64 | 25,024.6 | 24,845.8 | 1.01× faster |
| Array protocol: len | 3 int64 elements | 47.3 | 46.6 | 1.02× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 63,617.6 | 60,749.3 | 1.05× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 22,561.0 | 21,488.1 | 1.05× faster |
| Array method: tobytes | 1,024 elements | 213.1 | 198.3 | 1.07× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 70,990.5 | 65,365.8 | 1.09× faster |
| divmod | 1,024 elements | 10,186.7 | 9,330.9 | 1.09× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 2,713.8 | 2,485.0 | 1.09× faster |
| Array method: tolist | 1,024 elements | 13,863.7 | 12,622.4 | 1.10× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 140.0 | 126.9 | 1.10× faster |
| Array method: tolist | 3 elements | 125.0 | 112.3 | 1.11× faster |
| Arguments: asarray copy | 512 × 3, float64 | 135.9 | 120.5 | 1.13× faster |
| Arguments: asarray copy | 8 × 3, float64 | 136.2 | 120.5 | 1.13× faster |
| Array method: transpose | 3 elements | 234.3 | 205.8 | 1.14× faster |
| Array method: transpose | 1,024 elements | 236.3 | 206.6 | 1.14× faster |
| Arguments: array copy | 8 × 3, float64 | 139.5 | 121.8 | 1.15× faster |
| Arguments: array copy | 512 × 3, float64 | 140.1 | 122.0 | 1.15× faster |
| Array protocol: reversed | 3 int64 elements | 287.0 | 247.4 | 1.16× faster |
| Array method: reshape | 1,024 elements | 206.9 | 177.7 | 1.16× faster |
| Array method: tobytes | 3 elements | 107.4 | 89.5 | 1.20× faster |
| Output reuse: sqrt | 512 × 3, float64 | 1,574.9 | 1,272.9 | 1.24× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 3,111.2 | 2,489.3 | 1.25× faster |
| square | 3 elements | 373.2 | 298.6 | 1.25× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 64,892.5 | 51,393.4 | 1.26× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 58,050.5 | 45,262.8 | 1.28× faster |
| Output reuse: degrees | 8 × 3, float64 | 398.5 | 309.8 | 1.29× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 12,513.3 | 9,589.7 | 1.30× faster |
| vector norm: ord=3, axis=0 | 512 elements | 12,517.1 | 9,496.1 | 1.32× faster |
| Array method: reshape | 3 elements | 206.9 | 156.5 | 1.32× faster |
| Output reuse: divide | 512 × 3, float64 | 1,391.3 | 1,049.4 | 1.33× faster |
| Output reuse: square | 8 × 3, float64 | 384.4 | 289.9 | 1.33× faster |
| Arguments: astype copy | 512 × 3, float64 | 156.6 | 117.4 | 1.33× faster |
| Output reuse: floor | 512 × 3, float64 | 758.1 | 566.8 | 1.34× faster |
| sqrt | 1,024 elements | 1,151.6 | 859.4 | 1.34× faster |
| Output reuse: ceil | 512 × 3, float64 | 764.4 | 568.2 | 1.35× faster |
| Output reuse: trunc | 8 × 3, float64 | 386.0 | 286.2 | 1.35× faster |
| Arguments: astype copy | 8 × 3, float64 | 157.0 | 116.1 | 1.35× faster |
| Arguments: bincount weights | 512 elements | 1,010.2 | 744.1 | 1.36× faster |
| Array method: ravel | 3 elements | 138.2 | 99.5 | 1.39× faster |
| integer negative | 1,024 elements, int64 | 540.0 | 387.5 | 1.39× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,561.0 | 1,120.0 | 1.39× faster |
| Array method: ravel | 1,024 elements | 138.3 | 99.0 | 1.40× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 908.5 | 650.0 | 1.40× faster |
| Output reuse: divmod | 8 × 3, float64 | 1,265.9 | 903.0 | 1.40× faster |
| Output reuse: sinh | 8 × 3, float64 | 702.3 | 499.7 | 1.41× faster |
| integer operator.greater equal | 1,024 elements, int64 | 879.0 | 620.8 | 1.42× faster |
| ceil | 1,024 elements | 601.2 | 422.1 | 1.42× faster |
| isfinite | 1,024 elements | 598.9 | 418.5 | 1.43× faster |
| Output reuse: arccos | 8 × 3, float64 | 525.6 | 364.2 | 1.44× faster |
| Output reuse: power | 8 × 3, float64 | 988.4 | 684.5 | 1.44× faster |
| Output reuse: floor divide | 8 × 3, float64 | 797.9 | 549.9 | 1.45× faster |
| Output reuse: cos | 8 × 3, float64 | 522.3 | 359.5 | 1.45× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,364.5 | 936.0 | 1.46× faster |
| floor | 1,024 elements | 613.4 | 419.3 | 1.46× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,230.5 | 840.0 | 1.46× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 937.0 | 639.0 | 1.47× faster |
| integer operator.negative | 1,024 elements, int64 | 587.3 | 399.6 | 1.47× faster |
| float64 | scalar 1,024 | 134.1 | 90.7 | 1.48× faster |
| sqrt out | 512 elements | 776.5 | 523.6 | 1.48× faster |
| float64 | scalar 3 | 134.1 | 90.1 | 1.49× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 964.5 | 644.5 | 1.50× faster |
| Output reuse: add | 512 × 3, float64 | 1,018.0 | 678.9 | 1.50× faster |
| integer subtract | 1,024 elements, int64 | 682.2 | 452.2 | 1.51× faster |
| Array method: all | 1,024 elements | 1,395.6 | 923.8 | 1.51× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 868.5 | 574.6 | 1.51× faster |
| integer true divide | 1,024 elements, int64 | 2,377.3 | 1,570.0 | 1.51× faster |
| integer divide | 1,024 elements, int64 | 2,378.9 | 1,568.9 | 1.52× faster |
| true divide | 1,024 elements | 942.4 | 618.9 | 1.52× faster |
| divide | 1,024 elements | 944.9 | 619.3 | 1.53× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 1,109.5 | 726.0 | 1.53× faster |
| normalize | 1,024 elements | 2,611.7 | 1,708.4 | 1.53× faster |
| integer operator.subtract | 1,024 elements, int64 | 684.3 | 445.1 | 1.54× faster |
| Output reuse: sin | 8 × 3, float64 | 543.8 | 353.7 | 1.54× faster |
| iterable | 1,024 elements | 130.5 | 84.8 | 1.54× faster |
| iterable | 3 elements | 129.8 | 84.2 | 1.54× faster |
| Output reuse: tan | 8 × 3, float64 | 561.4 | 363.0 | 1.55× faster |
| Output reuse: remainder | 8 × 3, float64 | 778.0 | 500.0 | 1.56× faster |
| subtract | 1,024 elements | 819.4 | 524.2 | 1.56× faster |
| Array protocol: unpickle | 1,024 int64 elements | 3,276.6 | 2,079.6 | 1.58× faster |
| integer operator.true divide | 1,024 elements, int64 | 2,423.3 | 1,537.0 | 1.58× faster |
| trunc | 1,024 elements | 632.9 | 399.8 | 1.58× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 1,819.5 | 1,139.0 | 1.60× faster |
| zeros | 3 elements | 169.6 | 105.9 | 1.60× faster |
| Arguments: empty like shape | 8 × 3, float64 | 387.6 | 241.7 | 1.60× faster |
| Output reuse: log | 8 × 3, float64 | 500.1 | 311.5 | 1.61× faster |
| log | 1,024 elements | 6,096.6 | 3,785.9 | 1.61× faster |
| Output reuse: abs | 512 × 3, float64 | 759.4 | 469.5 | 1.62× faster |
| Output reuse: trunc | 512 × 3, float64 | 767.0 | 473.7 | 1.62× faster |
| nvarray | 3 elements | 169.7 | 104.8 | 1.62× faster |
| Output reuse: log | 512 × 3, float64 | 8,793.1 | 5,349.3 | 1.64× faster |
| ndim | 3 elements | 180.1 | 109.4 | 1.65× faster |
| Output reuse: exp | 8 × 3, float64 | 504.9 | 306.6 | 1.65× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 1,378.2 | 836.1 | 1.65× faster |
| add | 3 elements | 370.8 | 224.6 | 1.65× faster |
| integer operator.greater | 1,024 elements, int64 | 1,043.8 | 628.8 | 1.66× faster |
| ndim | 1,024 elements | 179.0 | 107.5 | 1.67× faster |
| Array protocol: unpickle | 3 int64 elements | 2,849.0 | 1,707.8 | 1.67× faster |
| indices | 32 × 32 | 3,450.8 | 2,064.1 | 1.67× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,573.0 | 940.0 | 1.67× faster |
| empty | 3 elements | 167.4 | 99.9 | 1.68× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 1,571.5 | 937.5 | 1.68× faster |
| less equal | 1,024 elements | 529.2 | 315.1 | 1.68× faster |
| less | 1,024 elements | 532.8 | 315.6 | 1.69× faster |
| Output reuse: clip | 512 × 3, float64 | 2,497.1 | 1,473.0 | 1.70× faster |
| not equal | 1,024 elements | 535.9 | 316.1 | 1.70× faster |
| rint | 1,024 elements | 642.1 | 378.4 | 1.70× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 17,192.5 | 10,125.5 | 1.70× faster |
| in-place floor divide | 1,024 elements | 1,974.0 | 1,161.5 | 1.70× faster |
| Arguments: round decimals | 8 × 3, float64 | 2,173.4 | 1,277.8 | 1.70× faster |
| random.rand | 1,024 elements | 6,185.1 | 3,626.9 | 1.71× faster |
| Output reuse: rint | 512 × 3, float64 | 740.3 | 433.3 | 1.71× faster |
| array | 3 elements | 319.2 | 186.6 | 1.71× faster |
| greater equal | 1,024 elements | 550.1 | 320.4 | 1.72× faster |
| zeros | 1,024 elements | 320.8 | 185.7 | 1.73× faster |
| exp | 1,024 elements | 5,994.4 | 3,466.5 | 1.73× faster |
| Arguments: fromiter count | 8 Python integers | 686.9 | 395.8 | 1.74× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 4,895.5 | 2,820.0 | 1.74× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 1,648.5 | 949.5 | 1.74× faster |
| Output reuse: exp | 512 × 3, float64 | 8,637.3 | 4,968.3 | 1.74× faster |
| Output reuse: right shift | 512 × 3, int64 | 1,201.1 | 687.1 | 1.75× faster |
| multiply | 3 elements | 369.8 | 211.4 | 1.75× faster |
| integer add | 1,024 elements, int64 | 686.5 | 392.3 | 1.75× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,646.5 | 939.5 | 1.75× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,195.5 | 682.0 | 1.75× faster |
| Array method: astype | 1,024 elements | 820.0 | 466.5 | 1.76× faster |
| equal | 1,024 elements | 555.9 | 316.1 | 1.76× faster |
| nvarray | 1,024 elements | 292.3 | 166.2 | 1.76× faster |
| empty like | 3 elements | 280.4 | 159.4 | 1.76× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 4,940.5 | 2,800.0 | 1.76× faster |
| Output reuse: signbit | 512 × 3, float64 | 596.0 | 337.4 | 1.77× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 870.5 | 492.5 | 1.77× faster |
| Arguments: stack dtype | 512 × 3, float64 | 3,841.3 | 2,172.9 | 1.77× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,364.5 | 1,903.0 | 1.77× faster |
| concatenate | 1,024 elements | 1,035.7 | 585.8 | 1.77× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,463.5 | 827.5 | 1.77× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 1,240.1 | 700.9 | 1.77× faster |
| integer operator.add | 1,024 elements, int64 | 685.7 | 385.8 | 1.78× faster |
| Output reuse: negative | 512 × 3, float64 | 736.6 | 414.0 | 1.78× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,469.5 | 824.0 | 1.78× faster |
| greater | 1,024 elements | 561.2 | 313.8 | 1.79× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 2,177.5 | 1,217.0 | 1.79× faster |
| Arguments: empty like shape | 512 × 3, float64 | 434.5 | 242.7 | 1.79× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 16,963.5 | 9,465.5 | 1.79× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 870.0 | 483.5 | 1.80× faster |
| Array method: max | 1,024 elements | 726.9 | 402.4 | 1.81× faster |
| Output reuse: arctan | 8 × 3, float64 | 508.3 | 281.3 | 1.81× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,929.0 | 2,727.0 | 1.81× faster |
| isinf | 1,024 elements | 588.3 | 325.0 | 1.81× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 3,659.5 | 2,020.5 | 1.81× faster |
| size | 3 elements | 220.2 | 121.4 | 1.81× faster |
| size | 1,024 elements | 219.7 | 121.1 | 1.81× faster |
| subtract | 3 elements | 368.8 | 203.2 | 1.81× faster |
| Output reuse: multiply | 512 × 3, float64 | 1,021.9 | 563.0 | 1.82× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,404.0 | 773.5 | 1.82× faster |
| fabs | 3 elements | 363.3 | 200.1 | 1.82× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,513.5 | 832.5 | 1.82× faster |
| frombuffer.writable | 3 elements | 235.7 | 129.6 | 1.82× faster |
| column stack | 1,024 elements | 2,629.0 | 1,444.7 | 1.82× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 944.5 | 519.0 | 1.82× faster |
| operator.divmod | 3 elements | 953.3 | 522.9 | 1.82× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,398.0 | 766.5 | 1.82× faster |
| integer divmod | 3 elements, int64 | 924.5 | 506.3 | 1.83× faster |
| Array method: min | 1,024 elements | 728.8 | 398.8 | 1.83× faster |
| empty | 1,024 elements | 217.7 | 118.9 | 1.83× faster |
| Output reuse: subtract | 512 × 3, float64 | 1,013.5 | 552.0 | 1.84× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 2,193.5 | 1,193.0 | 1.84× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,571.5 | 853.0 | 1.84× faster |
| Arguments: astype dtype | 512 × 3, float64 | 1,070.4 | 579.7 | 1.85× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,860.5 | 2,631.0 | 1.85× faster |
| Output reuse: log2 | 8 × 3, float64 | 534.5 | 289.2 | 1.85× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 392.2 | 211.8 | 1.85× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 935.1 | 504.8 | 1.85× faster |
| arcsinh | 3 elements | 402.1 | 216.9 | 1.85× faster |
| Array method: copy | 3 elements | 242.3 | 130.5 | 1.86× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 2,172.0 | 1,169.0 | 1.86× faster |
| sinh | 3 elements | 399.8 | 214.6 | 1.86× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,537.5 | 825.0 | 1.86× faster |
| Output reuse: arcsin | 8 × 3, float64 | 522.2 | 280.2 | 1.86× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,445.0 | 772.0 | 1.87× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,087.5 | 581.0 | 1.87× faster |
| Array method: flatten | 3 elements | 247.0 | 131.8 | 1.87× faster |
| 2D vector addition | pre-existing rows | 399.0 | 212.6 | 1.88× faster |
| 3D vector addition | pre-existing rows | 399.4 | 212.6 | 1.88× faster |
| fromiter | 3 elements | 553.3 | 294.5 | 1.88× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,466.5 | 779.5 | 1.88× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 17,478.5 | 9,270.5 | 1.89× faster |
| Output reuse: log1p | 8 × 3, float64 | 567.4 | 300.2 | 1.89× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,287.0 | 680.5 | 1.89× faster |
| Output reuse: isinf | 512 × 3, float64 | 676.6 | 357.4 | 1.89× faster |
| Output reuse: greater equal | 512 × 3, float64 | 764.2 | 403.4 | 1.89× faster |
| squeeze | 1 × 16 × 64 | 283.3 | 149.0 | 1.90× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,438.5 | 755.0 | 1.91× faster |
| frombuffer.writable | 1,024 elements | 245.6 | 128.9 | 1.91× faster |
| signbit | 1,024 elements | 537.5 | 282.0 | 1.91× faster |
| expm1 | 3 elements | 375.5 | 197.0 | 1.91× faster |
| Array protocol: pickle | 1,024 int64 elements | 4,596.0 | 2,409.8 | 1.91× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 3,829.0 | 2,007.0 | 1.91× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,489.0 | 780.0 | 1.91× faster |
| Output reuse: greater | 512 × 3, float64 | 765.4 | 400.6 | 1.91× faster |
| Output reuse: isfinite | 512 × 3, float64 | 683.1 | 357.2 | 1.91× faster |
| Output reuse: expm1 | 8 × 3, float64 | 545.4 | 284.8 | 1.92× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 25,641.0 | 13,380.6 | 1.92× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 780.8 | 407.0 | 1.92× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 26,234.8 | 13,618.5 | 1.93× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,293.5 | 670.5 | 1.93× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,478.0 | 765.5 | 1.93× faster |
| logical xor | 3 elements | 370.3 | 191.7 | 1.93× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 25,948.9 | 13,432.5 | 1.93× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 1,355.8 | 699.6 | 1.94× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 2,360.5 | 1,215.6 | 1.94× faster |
| rint | 3 elements | 366.7 | 188.7 | 1.94× faster |
| Output reuse: divide | 8 × 3, float64 | 591.5 | 304.3 | 1.94× faster |
| Array method: astype | 3 elements | 309.8 | 159.2 | 1.95× faster |
| integer add | 3 elements, int64 | 362.8 | 186.2 | 1.95× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,984.0 | 2,039.0 | 1.95× faster |
| sin out | 8 elements | 426.7 | 218.2 | 1.96× faster |
| squared distance | 1,024 elements | 1,401.2 | 714.4 | 1.96× faster |
| logical or | 3 elements | 373.9 | 190.4 | 1.96× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,375.0 | 699.0 | 1.97× faster |
| log10 | 3 elements | 384.7 | 195.5 | 1.97× faster |
| Arguments: tobytes order | 512 × 3, float64 | 942.6 | 478.1 | 1.97× faster |
| 3D vector component-wise multiplication | pre-existing rows | 399.5 | 202.3 | 1.97× faster |
| integer less equal | 1,024 elements, int64 | 654.2 | 331.2 | 1.98× faster |
| empty like | 1,024 elements | 311.7 | 157.7 | 1.98× faster |
| log1p | 3 elements | 379.9 | 192.2 | 1.98× faster |
| 2D vector component-wise multiplication | pre-existing rows | 399.2 | 201.9 | 1.98× faster |
| integer less | 1,024 elements, int64 | 653.8 | 329.9 | 1.98× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,058.5 | 2,044.5 | 1.99× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,158.0 | 1,590.5 | 1.99× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,524.0 | 767.5 | 1.99× faster |
| abs | 1,024 elements | 591.2 | 297.6 | 1.99× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,528.0 | 768.0 | 1.99× faster |
| integer greater | 1,024 elements, int64 | 653.6 | 328.0 | 1.99× faster |
| arctan2 | 3 elements | 402.6 | 202.0 | 1.99× faster |
| Output reuse: add | 8 × 3, float64 | 601.8 | 301.6 | 2.00× faster |
| integer greater equal | 1,024 elements, int64 | 661.8 | 330.1 | 2.00× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,355.0 | 675.5 | 2.01× faster |
| arcsin | 3 elements | 373.0 | 185.8 | 2.01× faster |
| integer multiply | 3 elements, int64 | 363.5 | 180.8 | 2.01× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,150.0 | 570.0 | 2.02× faster |
| log | 3 elements | 374.8 | 185.5 | 2.02× faster |
| 3D vector subtraction | pre-existing rows | 397.4 | 196.5 | 2.02× faster |
| arctan | 3 elements | 374.7 | 184.8 | 2.03× faster |
| log2 | 3 elements | 376.4 | 185.6 | 2.03× faster |
| Output reuse: concatenate | 8 × 3, float64 | 789.6 | 389.2 | 2.03× faster |
| fmin | 1,024 elements | 724.9 | 357.3 | 2.03× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 440.3 | 216.8 | 2.03× faster |
| 2D vector subtraction | pre-existing rows | 397.0 | 195.1 | 2.03× faster |
| exp | 3 elements | 372.8 | 183.2 | 2.03× faster |
| Output reuse: log10 | 8 × 3, float64 | 591.6 | 290.7 | 2.04× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 996.0 | 489.0 | 2.04× faster |
| Output reuse: concatenate | 512 × 3, float64 | 5,526.7 | 2,711.6 | 2.04× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 3,138.5 | 1,539.5 | 2.04× faster |
| Output reuse: radians | 8 × 3, float64 | 396.6 | 194.4 | 2.04× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 407.5 | 199.5 | 2.04× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,249.0 | 611.0 | 2.04× faster |
| fmax | 1,024 elements | 728.1 | 355.3 | 2.05× faster |
| absolute | 1,024 elements | 610.9 | 297.6 | 2.05× faster |
| integer floor divide | 3 elements, int64 | 386.6 | 188.2 | 2.05× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 410.5 | 199.5 | 2.06× faster |
| integer mod | 3 elements, int64 | 385.4 | 187.1 | 2.06× faster |
| integer remainder | 3 elements, int64 | 385.4 | 186.8 | 2.06× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 4,085.9 | 1,975.7 | 2.07× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,185.5 | 1,539.0 | 2.07× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 8,991.0 | 4,343.5 | 2.07× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 2,015.5 | 972.5 | 2.07× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 3,944.0 | 1,902.5 | 2.07× faster |
| cumprod | 1,024 elements | 5,259.1 | 2,535.5 | 2.07× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,121.0 | 540.0 | 2.08× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,002.0 | 1,444.0 | 2.08× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,364.5 | 655.5 | 2.08× faster |
| interp.periodic | 1,024 elements | 38,304.9 | 18,387.3 | 2.08× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 1,364.3 | 654.8 | 2.08× faster |
| integer operator.less | 1,024 elements, int64 | 675.5 | 323.9 | 2.09× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 3,242.0 | 1,552.5 | 2.09× faster |
| Output reuse: subtract | 8 × 3, float64 | 607.7 | 290.9 | 2.09× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,179.5 | 563.5 | 2.09× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 447.8 | 213.8 | 2.09× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 3,282.5 | 1,567.0 | 2.09× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,775.5 | 847.5 | 2.09× faster |
| Arguments: interp period | 512 elements | 16,770.6 | 8,002.6 | 2.10× faster |
| Output reuse: multiply | 8 × 3, float64 | 607.3 | 289.7 | 2.10× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,218.5 | 581.0 | 2.10× faster |
| integer maximum | 1,024 elements, int64 | 620.6 | 295.9 | 2.10× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,657.0 | 790.0 | 2.10× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,198.5 | 571.0 | 2.10× faster |
| in-place right shift | 3 elements | 1,014.5 | 483.0 | 2.10× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,474.5 | 2,606.0 | 2.10× faster |
| random.uniform | 1,024 elements | 7,892.2 | 3,752.1 | 2.10× faster |
| right shift | 3 elements | 362.7 | 172.3 | 2.11× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 3,601.5 | 1,709.0 | 2.11× faster |
| frombuffer | 1,024 elements | 248.6 | 117.8 | 2.11× faster |
| integer operator.less equal | 1,024 elements, int64 | 681.2 | 322.6 | 2.11× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 992.5 | 470.0 | 2.11× faster |
| floor divide | 1,024 elements | 8,939.7 | 4,233.4 | 2.11× faster |
| Array method: flatten | 1,024 elements | 428.0 | 202.3 | 2.12× faster |
| integer subtract | 3 elements, int64 | 362.4 | 171.2 | 2.12× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,211.0 | 572.0 | 2.12× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,648.5 | 778.0 | 2.12× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,185.5 | 1,500.5 | 2.12× faster |
| integer operator.absolute | 1,024 elements, int64 | 636.0 | 299.5 | 2.12× faster |
| integer minimum | 1,024 elements, int64 | 629.6 | 296.2 | 2.13× faster |
| integer power | 3 elements, int64 | 365.9 | 172.1 | 2.13× faster |
| copy | 3 elements | 427.2 | 200.9 | 2.13× faster |
| in-place right shift | 1,024 elements | 1,412.0 | 664.0 | 2.13× faster |
| argmax | 1,024 elements | 1,124.7 | 528.5 | 2.13× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 3,868.0 | 1,817.5 | 2.13× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 9,630.5 | 4,523.0 | 2.13× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,199.5 | 563.0 | 2.13× faster |
| integer equal | 1,024 elements, int64 | 577.6 | 271.0 | 2.13× faster |
| in-place bitwise xor | 1,024 elements | 1,389.0 | 651.5 | 2.13× faster |
| radians | 3 elements | 343.1 | 160.9 | 2.13× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,289.0 | 1,541.0 | 2.13× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,684.0 | 2,654.0 | 2.14× faster |
| Arguments: take clip | 512 × 3, float64 | 2,360.2 | 1,100.9 | 2.14× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 3,296.5 | 1,537.5 | 2.14× faster |
| integer pow | 3 elements, int64 | 365.9 | 170.4 | 2.15× faster |
| Output reuse: equal | 512 × 3, float64 | 766.4 | 356.7 | 2.15× faster |
| frombuffer | 3 elements | 251.0 | 116.8 | 2.15× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,352.0 | 629.0 | 2.15× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,206.0 | 561.0 | 2.15× faster |
| vector norm: ord=2, axis=0 | 512 elements | 2,281.8 | 1,061.0 | 2.15× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,244.5 | 578.5 | 2.15× faster |
| Array method: copy | 1,024 elements | 422.1 | 196.2 | 2.15× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 426.0 | 198.0 | 2.15× faster |
| Output reuse: invert | 512 × 3, int64 | 652.8 | 303.4 | 2.15× faster |
| Output reuse: less | 512 × 3, float64 | 770.8 | 357.6 | 2.16× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 547.5 | 253.9 | 2.16× faster |
| Output reuse: not equal | 512 × 3, float64 | 771.2 | 357.5 | 2.16× faster |
| pow | 1,024 elements | 16,692.2 | 7,734.3 | 2.16× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,186.5 | 549.5 | 2.16× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,196.5 | 554.0 | 2.16× faster |
| deg2rad | 3 elements | 345.5 | 159.9 | 2.16× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 4,124.5 | 1,906.5 | 2.16× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,357.0 | 2,013.0 | 2.16× faster |
| negative | 1,024 elements | 648.5 | 299.6 | 2.16× faster |
| Output reuse: less equal | 512 × 3, float64 | 768.5 | 354.6 | 2.17× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,120.5 | 1,438.0 | 2.17× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,353.0 | 1,544.0 | 2.17× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,235.5 | 568.5 | 2.17× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,936.3 | 890.6 | 2.17× faster |
| multiply | 1,024 elements | 764.7 | 351.5 | 2.18× faster |
| power | 1,024 elements | 16,865.3 | 7,750.7 | 2.18× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,290.0 | 592.5 | 2.18× faster |
| Arguments: transpose axes | 512 × 3, float64 | 470.4 | 215.9 | 2.18× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,259.5 | 578.0 | 2.18× faster |
| where(condition): 1d | 8 elements | 373.5 | 171.4 | 2.18× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,213.0 | 1,473.5 | 2.18× faster |
| left shift | 3 elements | 369.0 | 169.2 | 2.18× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 4,319.5 | 1,980.0 | 2.18× faster |
| arcsinh | 1,024 elements | 16,994.9 | 7,784.7 | 2.18× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 998.0 | 457.0 | 2.18× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,176.0 | 1,909.0 | 2.19× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,143.5 | 1,436.0 | 2.19× faster |
| hypot | 3 elements | 376.7 | 172.0 | 2.19× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,380.5 | 629.5 | 2.19× faster |
| Output reuse: square | 512 × 3, float64 | 746.4 | 340.2 | 2.19× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 656.5 | 299.0 | 2.20× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,054.9 | 480.1 | 2.20× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,719.0 | 1,691.5 | 2.20× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,221.0 | 555.0 | 2.20× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 4,381.5 | 1,988.0 | 2.20× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,400.5 | 1,542.0 | 2.21× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,297.5 | 588.0 | 2.21× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 50,120.0 | 22,694.0 | 2.21× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,427.0 | 2,003.5 | 2.21× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 50,444.5 | 22,811.0 | 2.21× faster |
| bitwise or | 3 elements | 364.0 | 164.5 | 2.21× faster |
| Arguments: bincount weights | 8 elements | 501.5 | 226.4 | 2.22× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,225.5 | 551.0 | 2.22× faster |
| Output reuse: left shift | 512 × 3, int64 | 1,086.7 | 488.4 | 2.23× faster |
| integer not equal | 1,024 elements, int64 | 604.6 | 271.7 | 2.23× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 652.5 | 293.0 | 2.23× faster |
| bitwise xor | 3 elements | 364.4 | 163.6 | 2.23× faster |
| searchsorted | 1,024 elements | 13,668.2 | 6,125.5 | 2.23× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,790.0 | 1,248.0 | 2.24× faster |
| ceil | 3 elements | 342.5 | 153.1 | 2.24× faster |
| where(condition): 1d | 512 elements | 1,460.3 | 652.5 | 2.24× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,285.0 | 574.0 | 2.24× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,779.5 | 794.0 | 2.24× faster |
| bitwise and | 3 elements | 364.2 | 162.4 | 2.24× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 1,087.5 | 484.8 | 2.24× faster |
| Array protocol: pickle | 3 int64 elements | 4,087.3 | 1,821.0 | 2.24× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 403.5 | 179.5 | 2.25× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,093.5 | 485.5 | 2.25× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,302.0 | 578.0 | 2.25× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,474.5 | 1,541.0 | 2.25× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,286.0 | 569.0 | 2.26× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,230.0 | 542.5 | 2.27× faster |
| degrees | 3 elements | 346.1 | 152.5 | 2.27× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,861.0 | 1,701.0 | 2.27× faster |
| bitwise or | 1,024 elements | 682.3 | 300.4 | 2.27× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 18,843.0 | 8,282.5 | 2.28× faster |
| integer operator.remainder | 3 elements, int64 | 406.4 | 178.4 | 2.28× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 1,696.0 | 744.0 | 2.28× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,265.5 | 555.0 | 2.28× faster |
| fmin.different | 1,024 elements | 679.1 | 297.8 | 2.28× faster |
| sqrt out | 8 elements | 369.8 | 161.9 | 2.28× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 657.0 | 287.5 | 2.29× faster |
| square | 1,024 elements | 616.4 | 269.7 | 2.29× faster |
| concatenate | 3 elements | 603.3 | 263.9 | 2.29× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 16,979.5 | 7,425.5 | 2.29× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 413.0 | 180.5 | 2.29× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 17,004.0 | 7,430.0 | 2.29× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,336.0 | 583.5 | 2.29× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,274.0 | 556.0 | 2.29× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 4,363.5 | 1,903.0 | 2.29× faster |
| Output reuse: isnan | 512 × 3, float64 | 628.5 | 274.1 | 2.29× faster |
| rad2deg | 3 elements | 350.2 | 152.4 | 2.30× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 1,110.5 | 483.0 | 2.30× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 1,103.0 | 479.5 | 2.30× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 879.0 | 382.0 | 2.30× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 4,344.5 | 1,888.0 | 2.30× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 1,933.0 | 840.0 | 2.30× faster |
| signbit | 3 elements | 363.7 | 158.0 | 2.30× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,360.0 | 1,459.5 | 2.30× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 2,346.1 | 1,018.5 | 2.30× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 12,681.5 | 5,501.0 | 2.31× faster |
| integer operator.equal | 1,024 elements, int64 | 612.6 | 265.5 | 2.31× faster |
| integer operator.multiply | 3 elements, int64 | 392.4 | 169.7 | 2.31× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 26,456.2 | 11,437.3 | 2.31× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 3,821.5 | 1,651.0 | 2.31× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,805.5 | 1,211.0 | 2.32× faster |
| Output reuse: logical not | 8 × 3, float64 | 402.0 | 173.5 | 2.32× faster |
| integer absolute | 1,024 elements, int64 | 617.1 | 265.9 | 2.32× faster |
| tan | 3 elements | 354.5 | 152.7 | 2.32× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,264.0 | 543.5 | 2.33× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 18,866.0 | 8,111.5 | 2.33× faster |
| 3D vector component-wise division | pre-existing rows | 386.4 | 166.0 | 2.33× faster |
| floor | 3 elements | 350.4 | 150.5 | 2.33× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 423.0 | 181.5 | 2.33× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 3,729.5 | 1,595.5 | 2.34× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,411.5 | 603.5 | 2.34× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,084.5 | 1,746.0 | 2.34× faster |
| atleast 1d | 3 elements | 244.5 | 104.5 | 2.34× faster |
| integer operator.add | 3 elements, int64 | 401.8 | 171.7 | 2.34× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,024.5 | 1,717.5 | 2.34× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 18,121.0 | 7,726.0 | 2.35× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 18,394.5 | 7,836.5 | 2.35× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,289.0 | 549.0 | 2.35× faster |
| sin | 3 elements | 341.7 | 145.4 | 2.35× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 17,205.0 | 7,321.0 | 2.35× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,194.0 | 507.5 | 2.35× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 1,406.4 | 597.2 | 2.35× faster |
| integer abs | 1,024 elements, int64 | 614.2 | 260.7 | 2.36× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 16,849.0 | 7,148.5 | 2.36× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.5 | 551.5 | 2.36× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,502.0 | 1,909.0 | 2.36× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,735.0 | 2,007.0 | 2.36× faster |
| divmod | 3 elements | 910.2 | 385.5 | 2.36× faster |
| cos | 3 elements | 342.6 | 145.1 | 2.36× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 3,338.7 | 1,413.5 | 2.36× faster |
| trunc | 3 elements | 372.8 | 157.6 | 2.37× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 798.5 | 337.5 | 2.37× faster |
| atleast 1d | 1,024 elements | 244.6 | 103.2 | 2.37× faster |
| integer multiply | 1,024 elements, int64 | 776.8 | 327.7 | 2.37× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,271.5 | 536.0 | 2.37× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 17,040.5 | 7,181.5 | 2.37× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,784.0 | 1,173.0 | 2.37× faster |
| arccos | 3 elements | 337.2 | 142.0 | 2.37× faster |
| Output reuse: vecdot | 8 × 3, float64 | 916.1 | 384.4 | 2.38× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,768.5 | 1,999.0 | 2.39× faster |
| logical and | 3 elements | 373.6 | 156.6 | 2.39× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 4,832.5 | 2,025.0 | 2.39× faster |
| isfinite | 3 elements | 379.1 | 158.7 | 2.39× faster |
| atleast 2d | 1,024 elements | 463.5 | 193.9 | 2.39× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 18,398.5 | 7,692.0 | 2.39× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 832.5 | 348.0 | 2.39× faster |
| arctan | 1,024 elements | 6,199.8 | 2,589.5 | 2.39× faster |
| atleast 2d | 3 elements | 464.8 | 194.1 | 2.39× faster |
| 2D vector component-wise division | pre-existing rows | 389.0 | 162.4 | 2.40× faster |
| operator.floordiv | 3 elements | 412.8 | 172.2 | 2.40× faster |
| bitwise and | 1,024 elements | 681.1 | 284.1 | 2.40× faster |
| isnan | 1,024 elements | 562.2 | 234.4 | 2.40× faster |
| integer operator.subtract | 3 elements, int64 | 393.3 | 163.9 | 2.40× faster |
| operator.right shift | 3 elements | 392.6 | 163.5 | 2.40× faster |
| log1p | 1,024 elements | 8,332.8 | 3,469.1 | 2.40× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 1,262.5 | 525.5 | 2.40× faster |
| isnan | 3 elements | 377.7 | 157.1 | 2.40× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 584.0 | 242.9 | 2.40× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 1,253.5 | 520.5 | 2.41× faster |
| vstack | 1,024 elements | 2,291.5 | 951.3 | 2.41× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,122.0 | 1,710.5 | 2.41× faster |
| shape | 1,024 elements | 203.2 | 84.3 | 2.41× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,242.0 | 1,344.0 | 2.41× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,174.5 | 486.5 | 2.41× faster |
| all | 1,024 elements | 2,112.7 | 875.0 | 2.41× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,853.0 | 1,181.5 | 2.41× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 691.1 | 286.2 | 2.41× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 17,830.5 | 7,383.0 | 2.42× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 19,264.0 | 7,971.0 | 2.42× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,585.0 | 655.0 | 2.42× faster |
| transpose | 16 × 64 | 358.9 | 148.3 | 2.42× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 906.5 | 374.5 | 2.42× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,343.5 | 555.0 | 2.42× faster |
| integer not equal | 3 elements, int64 | 366.8 | 151.5 | 2.42× faster |
| shape | 3 elements | 203.4 | 83.9 | 2.42× faster |
| minimum | 1,024 elements | 684.1 | 282.1 | 2.43× faster |
| maximum | 1,024 elements | 682.9 | 281.6 | 2.43× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 837.0 | 345.0 | 2.43× faster |
| operator.left shift | 3 elements | 397.7 | 163.8 | 2.43× faster |
| bitwise xor | 1,024 elements | 682.2 | 280.9 | 2.43× faster |
| Arguments: tobytes order | 8 × 3, float64 | 373.0 | 153.5 | 2.43× faster |
| integer greater equal | 3 elements, int64 | 368.0 | 151.4 | 2.43× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,280.5 | 526.5 | 2.43× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 19,457.5 | 7,999.5 | 2.43× faster |
| power | 3 elements | 413.5 | 170.0 | 2.43× faster |
| copy | 1,024 elements | 643.0 | 264.2 | 2.43× faster |
| isinf | 3 elements | 381.5 | 156.7 | 2.43× faster |
| Output reuse: sign | 8 × 3, float64 | 401.8 | 165.0 | 2.44× faster |
| pow | 3 elements | 414.3 | 169.9 | 2.44× faster |
| arcsin | 1,024 elements | 6,193.9 | 2,536.1 | 2.44× faster |
| transpose | 1 × 3 | 357.8 | 146.5 | 2.44× faster |
| Output reuse: rint | 8 × 3, float64 | 372.5 | 152.5 | 2.44× faster |
| integer less | 3 elements, int64 | 366.9 | 150.2 | 2.44× faster |
| log2 | 1,024 elements | 7,422.3 | 3,037.0 | 2.44× faster |
| integer equal | 3 elements, int64 | 366.9 | 150.1 | 2.44× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,275.0 | 520.5 | 2.45× faster |
| integer less equal | 3 elements, int64 | 367.3 | 149.9 | 2.45× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 4,914.0 | 2,004.0 | 2.45× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,941.5 | 2,014.0 | 2.45× faster |
| integer operator.power | 3 elements, int64 | 385.5 | 156.9 | 2.46× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,251.5 | 509.0 | 2.46× faster |
| integer greater | 3 elements, int64 | 368.7 | 149.9 | 2.46× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,217.5 | 494.5 | 2.46× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,327.5 | 539.0 | 2.46× faster |
| copysign | 3 elements | 413.4 | 167.8 | 2.46× faster |
| logical and | 1,024 elements | 1,588.8 | 644.6 | 2.46× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,032.0 | 418.5 | 2.47× faster |
| operator.xor | 1,024 elements | 662.0 | 267.8 | 2.47× faster |
| where | 1,024 elements | 1,668.8 | 675.0 | 2.47× faster |
| Arguments: stack dtype | 8 × 3, float64 | 2,098.2 | 848.2 | 2.47× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,290.5 | 521.5 | 2.47× faster |
| bincount | 3 elements | 372.7 | 150.5 | 2.48× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,975.0 | 1,201.0 | 2.48× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 686.1 | 276.5 | 2.48× faster |
| not equal | 3 elements | 376.3 | 151.6 | 2.48× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,085.5 | 437.0 | 2.48× faster |
| Output reuse: ceil | 8 × 3, float64 | 386.4 | 155.5 | 2.48× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 661.2 | 266.0 | 2.49× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 937.0 | 376.9 | 2.49× faster |
| isscalar | 1,024 elements | 681.9 | 274.0 | 2.49× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,103.0 | 443.0 | 2.49× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,265.5 | 508.0 | 2.49× faster |
| diff | 1,024 elements | 2,152.8 | 864.1 | 2.49× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,228.5 | 493.0 | 2.49× faster |
| Output reuse: arctan | 512 × 3, float64 | 8,890.6 | 3,565.2 | 2.49× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,170.0 | 2,072.5 | 2.49× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,041.5 | 417.5 | 2.49× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,004.0 | 1,605.0 | 2.49× faster |
| isscalar | 3 elements | 684.2 | 274.0 | 2.50× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 17,199.0 | 6,880.5 | 2.50× faster |
| greater equal | 3 elements | 378.5 | 151.4 | 2.50× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,280.5 | 1,312.0 | 2.50× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 26,345.0 | 10,531.5 | 2.50× faster |
| less equal | 3 elements | 377.8 | 151.0 | 2.50× faster |
| equal | 3 elements | 386.8 | 154.5 | 2.50× faster |
| integer positive | 3 elements, int64 | 335.8 | 134.1 | 2.50× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 2,031.5 | 810.5 | 2.51× faster |
| integer maximum | 3 elements, int64 | 372.4 | 148.5 | 2.51× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,087.5 | 433.5 | 2.51× faster |
| integer minimum | 3 elements, int64 | 373.3 | 148.8 | 2.51× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,227.0 | 1,286.0 | 2.51× faster |
| greater | 3 elements | 379.2 | 151.1 | 2.51× faster |
| diagonal | 1 × 3 | 614.9 | 244.8 | 2.51× faster |
| nonzero | 3 elements | 533.4 | 212.0 | 2.52× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,033.5 | 1,205.0 | 2.52× faster |
| Output reuse: floor | 8 × 3, float64 | 385.2 | 153.0 | 2.52× faster |
| integer operator.multiply | 1,024 elements, int64 | 806.2 | 320.2 | 2.52× faster |
| where(condition): 2d | 8 × 2 | 665.8 | 264.3 | 2.52× faster |
| result type | 3 elements | 183.5 | 72.8 | 2.52× faster |
| bitwise not | 3 elements | 337.8 | 134.0 | 2.52× faster |
| less | 3 elements | 380.0 | 150.6 | 2.52× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 19,174.0 | 7,597.5 | 2.52× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 2,300.9 | 911.4 | 2.52× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 18,339.0 | 7,264.0 | 2.52× faster |
| operator.xor | 3 elements | 395.3 | 156.4 | 2.53× faster |
| Output reuse: sqrt | 8 × 3, float64 | 375.5 | 148.5 | 2.53× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 638.5 | 252.5 | 2.53× faster |
| integer operator.not equal | 1,024 elements, int64 | 666.4 | 263.4 | 2.53× faster |
| result type | 1,024 elements | 183.6 | 72.5 | 2.53× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,973.5 | 1,568.5 | 2.53× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 909.5 | 359.0 | 2.53× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 18,673.5 | 7,365.0 | 2.54× faster |
| right shift | 1,024 elements | 786.7 | 310.1 | 2.54× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,932.0 | 1,548.5 | 2.54× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,300.5 | 512.0 | 2.54× faster |
| integer operator.bitwise or | 3 elements, int64 | 393.4 | 154.8 | 2.54× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 18,750.5 | 7,367.5 | 2.55× faster |
| copysign | 1,024 elements | 1,250.1 | 491.1 | 2.55× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 26,689.5 | 10,481.0 | 2.55× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 25,796.0 | 10,126.5 | 2.55× faster |
| unravel index | 3 elements | 818.9 | 321.4 | 2.55× faster |
| integer operator.bitwise and | 3 elements, int64 | 393.9 | 154.5 | 2.55× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,062.0 | 416.5 | 2.55× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,291.5 | 506.5 | 2.55× faster |
| matmul | 1,024 elements | 843.2 | 330.5 | 2.55× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 19,115.0 | 7,492.0 | 2.55× faster |
| interp.unordered | 3 elements | 787.5 | 308.4 | 2.55× faster |
| fmin | 3 elements | 426.6 | 167.0 | 2.55× faster |
| Output reuse: signbit | 8 × 3, float64 | 378.4 | 148.0 | 2.56× faster |
| Arguments: astype dtype | 8 × 3, float64 | 425.7 | 166.0 | 2.56× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,894.0 | 1,127.5 | 2.57× faster |
| fmax | 3 elements | 427.7 | 166.5 | 2.57× faster |
| squeeze | 1 × 3 | 277.8 | 108.1 | 2.57× faster |
| invert | 3 elements | 344.7 | 134.1 | 2.57× faster |
| Output reuse: hypot | 8 × 3, float64 | 770.7 | 299.6 | 2.57× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 848.5 | 329.5 | 2.58× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,327.5 | 2,067.0 | 2.58× faster |
| minimum | 3 elements | 380.9 | 147.7 | 2.58× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,287.0 | 499.0 | 2.58× faster |
| maximum | 3 elements | 380.7 | 147.6 | 2.58× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 2,006.0 | 777.5 | 2.58× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,290.5 | 2,048.5 | 2.58× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 25,901.0 | 10,023.0 | 2.58× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 4,006.0 | 1,550.0 | 2.58× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 3,851.5 | 1,489.5 | 2.59× faster |
| Output reuse: abs | 8 × 3, float64 | 387.4 | 149.8 | 2.59× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,976.0 | 1,150.0 | 2.59× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,924.0 | 743.4 | 2.59× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,276.0 | 2,038.5 | 2.59× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 25,251.0 | 9,748.5 | 2.59× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 18,018.5 | 6,952.5 | 2.59× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 18,786.0 | 7,243.0 | 2.59× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 20,975.0 | 8,075.0 | 2.60× faster |
| positive | 3 elements | 348.4 | 134.1 | 2.60× faster |
| frombuffer.offset | 1,024 elements | 480.4 | 184.8 | 2.60× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,380.0 | 2,068.0 | 2.60× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 25,891.5 | 9,949.5 | 2.60× faster |
| interp | 3 elements | 786.8 | 302.3 | 2.60× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,219.5 | 468.5 | 2.60× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,292.4 | 496.5 | 2.60× faster |
| Output reuse: invert | 8 × 3, int64 | 382.7 | 146.8 | 2.61× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 872.5 | 334.5 | 2.61× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,059.0 | 406.0 | 2.61× faster |
| Output reuse: isnan | 8 × 3, float64 | 393.2 | 150.7 | 2.61× faster |
| sign | 3 elements | 356.0 | 136.4 | 2.61× faster |
| frombuffer.offset | 3 elements | 482.5 | 184.8 | 2.61× faster |
| logical xor | 1,024 elements | 1,601.7 | 613.2 | 2.61× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 914.0 | 349.5 | 2.62× faster |
| arange | 1,024 elements | 671.5 | 256.7 | 2.62× faster |
| around.decimals | 3 elements | 2,254.9 | 861.9 | 2.62× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,353.0 | 517.0 | 2.62× faster |
| dot | 1,024 elements | 611.9 | 233.7 | 2.62× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,122.5 | 428.5 | 2.62× faster |
| unique: return counts | 512 elements | 12,511.8 | 4,775.4 | 2.62× faster |
| Output reuse: arcsin | 512 × 3, float64 | 9,201.5 | 3,508.1 | 2.62× faster |
| bitwise invert | 3 elements | 351.8 | 134.1 | 2.62× faster |
| Output reuse: log2 | 512 × 3, float64 | 10,794.6 | 4,111.1 | 2.63× faster |
| Output reuse: negative | 8 × 3, float64 | 388.3 | 147.8 | 2.63× faster |
| diagonal | 32 × 32 | 641.2 | 243.9 | 2.63× faster |
| Output reuse: positive | 8 × 3, float64 | 384.5 | 146.2 | 2.63× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 1,086.0 | 412.5 | 2.63× faster |
| integer true divide | 3 elements, int64 | 806.3 | 306.2 | 2.63× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,050.0 | 1,538.0 | 2.63× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,406.5 | 533.0 | 2.64× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 26,343.5 | 9,981.0 | 2.64× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 25,540.5 | 9,668.0 | 2.64× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,365.0 | 516.5 | 2.64× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,459.0 | 2,065.5 | 2.64× faster |
| integer abs | 3 elements, int64 | 346.2 | 130.9 | 2.64× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,076.5 | 407.0 | 2.64× faster |
| Output reuse: log1p | 512 × 3, float64 | 12,833.5 | 4,846.3 | 2.65× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,535.5 | 2,088.0 | 2.65× faster |
| integer divide | 3 elements, int64 | 811.9 | 306.1 | 2.65× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,170.0 | 1,194.5 | 2.65× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,211.5 | 456.5 | 2.65× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 663.5 | 250.0 | 2.65× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,214.5 | 1,209.5 | 2.66× faster |
| round.decimals | 3 elements | 2,271.8 | 854.0 | 2.66× faster |
| reshape | 1,024 elements | 727.8 | 273.0 | 2.67× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 25,072.0 | 9,390.0 | 2.67× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,263.5 | 473.0 | 2.67× faster |
| random.randint | 1,024 elements | 11,959.5 | 4,474.9 | 2.67× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,163.5 | 1,183.0 | 2.67× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,296.0 | 484.5 | 2.67× faster |
| Output reuse: isfinite | 8 × 3, float64 | 396.5 | 148.2 | 2.68× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 401.2 | 149.9 | 2.68× faster |
| Arguments: round decimals | 512 × 3, float64 | 3,906.4 | 1,457.9 | 2.68× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,135.0 | 423.5 | 2.68× faster |
| Output reuse: fabs | 8 × 3, float64 | 395.9 | 147.6 | 2.68× faster |
| flip | 1,024 elements | 413.7 | 154.2 | 2.68× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,382.5 | 515.0 | 2.68× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 18,478.5 | 6,882.0 | 2.69× faster |
| flip | 3 elements | 414.6 | 154.3 | 2.69× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 18,746.5 | 6,974.0 | 2.69× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 5,716.5 | 2,123.0 | 2.69× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,302.5 | 483.5 | 2.69× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 694.0 | 257.5 | 2.70× faster |
| integer operator.greater | 3 elements, int64 | 394.3 | 146.3 | 2.70× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 5,719.5 | 2,120.5 | 2.70× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 642.5 | 238.0 | 2.70× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 1,064.0 | 394.0 | 2.70× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 3,800.0 | 1,406.5 | 2.70× faster |
| mod | 3 elements | 389.7 | 144.2 | 2.70× faster |
| remainder | 3 elements | 389.8 | 144.1 | 2.71× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,311.5 | 1,223.0 | 2.71× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 25,420.0 | 9,388.0 | 2.71× faster |
| divide | 3 elements | 357.7 | 132.1 | 2.71× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,970.5 | 1,094.5 | 2.71× faster |
| integer absolute | 3 elements, int64 | 355.1 | 130.8 | 2.71× faster |
| arange | 3 elements | 354.5 | 130.4 | 2.72× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 701.5 | 258.0 | 2.72× faster |
| true divide | 3 elements | 357.3 | 131.3 | 2.72× faster |
| operator.right shift | 1,024 elements | 818.1 | 300.6 | 2.72× faster |
| count nonzero | 3 elements | 271.4 | 99.6 | 2.72× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 3,797.5 | 1,389.0 | 2.73× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 19,098.5 | 6,984.0 | 2.73× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,467.6 | 536.2 | 2.74× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,455.5 | 531.4 | 2.74× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,127.0 | 1,141.5 | 2.74× faster |
| Output reuse: isneginf | 512 × 3, float64 | 2,043.3 | 745.5 | 2.74× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 3,961.5 | 1,444.0 | 2.74× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 18,608.0 | 6,778.0 | 2.75× faster |
| linspace: dtype=bool | 512 samples | 5,957.6 | 2,170.0 | 2.75× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 4,114.5 | 1,498.5 | 2.75× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 747.5 | 272.0 | 2.75× faster |
| integer operator.equal | 3 elements, int64 | 394.1 | 143.4 | 2.75× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,105.0 | 402.0 | 2.75× faster |
| integer operator.less | 3 elements, int64 | 394.3 | 143.4 | 2.75× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,226.5 | 446.0 | 2.75× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,295.0 | 1,197.5 | 2.75× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 24,646.0 | 8,956.0 | 2.75× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,446.5 | 2,342.0 | 2.75× faster |
| integer negative | 3 elements, int64 | 373.2 | 135.5 | 2.75× faster |
| arccos | 1,024 elements | 6,335.0 | 2,298.4 | 2.76× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 4,693.0 | 1,702.0 | 2.76× faster |
| column stack | 3 elements | 1,597.7 | 578.9 | 2.76× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,441.0 | 2,330.0 | 2.76× faster |
| integer operator.less equal | 3 elements, int64 | 394.3 | 142.6 | 2.77× faster |
| floor divide | 3 elements | 395.7 | 143.1 | 2.77× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1,220.5 | 441.0 | 2.77× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 960.5 | 347.0 | 2.77× faster |
| integer operator.not equal | 3 elements, int64 | 393.9 | 142.2 | 2.77× faster |
| vstack | 3 elements | 1,760.1 | 635.1 | 2.77× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 1,384.5 | 499.5 | 2.77× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,186.5 | 428.0 | 2.77× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 1,157.6 | 417.4 | 2.77× faster |
| Output reuse: arccos | 512 × 3, float64 | 9,493.8 | 3,420.5 | 2.78× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,363.0 | 490.5 | 2.78× faster |
| 2D vector absolute value | pre-existing rows | 343.2 | 123.5 | 2.78× faster |
| sort | 3 elements, non-monotonic | 785.6 | 282.5 | 2.78× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 683.5 | 245.0 | 2.79× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 25,108.5 | 8,999.0 | 2.79× faster |
| negative | 3 elements | 345.3 | 123.6 | 2.79× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,945.1 | 696.2 | 2.79× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,285.5 | 460.0 | 2.79× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,507.5 | 2,328.0 | 2.80× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,253.0 | 448.0 | 2.80× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,337.0 | 1,550.0 | 2.80× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 708.0 | 253.0 | 2.80× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,333.5 | 476.5 | 2.80× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,317.0 | 1,542.5 | 2.80× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,061.0 | 1,093.5 | 2.80× faster |
| Arguments: take wrap | 512 × 3, float64 | 3,099.4 | 1,106.5 | 2.80× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 23,966.0 | 8,555.0 | 2.80× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 3,860.0 | 1,377.5 | 2.80× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,183.5 | 1,136.0 | 2.80× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,367.0 | 1,201.0 | 2.80× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,236.0 | 440.5 | 2.81× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,326.5 | 472.5 | 2.81× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,869.0 | 1,021.5 | 2.81× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,497.7 | 532.9 | 2.81× faster |
| sqrt | 3 elements | 343.8 | 122.3 | 2.81× faster |
| array equiv | 1,024 elements | 1,879.3 | 667.4 | 2.82× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 19,104.0 | 6,774.5 | 2.82× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,376.0 | 1,551.5 | 2.82× faster |
| Output reuse: isinf | 8 × 3, float64 | 408.7 | 144.9 | 2.82× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 1,072.5 | 380.0 | 2.82× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 3,919.0 | 1,388.5 | 2.82× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 3,466.5 | 1,227.5 | 2.82× faster |
| fliplr | 3 elements | 346.4 | 122.6 | 2.83× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,433.0 | 1,215.0 | 2.83× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,357.0 | 1,542.0 | 2.83× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,246.5 | 441.0 | 2.83× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,532.5 | 2,311.0 | 2.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,326.5 | 469.0 | 2.83× faster |
| linspace: dtype=float64 | 512 samples | 5,546.3 | 1,960.4 | 2.83× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 4,696.5 | 1,660.0 | 2.83× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 13,438.0 | 4,744.0 | 2.83× faster |
| 3D vector unary plus | pre-existing rows | 354.1 | 124.9 | 2.84× faster |
| 2D vector unary plus | pre-existing rows | 353.6 | 124.7 | 2.84× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 918.5 | 323.5 | 2.84× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 4,459.5 | 1,570.5 | 2.84× faster |
| ones | 1,024 elements | 1,078.8 | 379.8 | 2.84× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,142.0 | 402.0 | 2.84× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 743.5 | 261.5 | 2.84× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,579.5 | 1,610.5 | 2.84× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 4,374.0 | 1,538.0 | 2.84× faster |
| fliplr | 1,024 elements | 351.7 | 123.6 | 2.85× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,465.5 | 1,567.5 | 2.85× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,132.5 | 397.5 | 2.85× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,525.0 | 1,588.0 | 2.85× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,965.0 | 689.5 | 2.85× faster |
| invert | 1,024 elements | 560.8 | 196.4 | 2.86× faster |
| Arguments: unique equal nan | 512 elements | 11,032.8 | 3,863.2 | 2.86× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 23,691.0 | 8,288.5 | 2.86× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 1,129.5 | 395.0 | 2.86× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,245.0 | 1,483.0 | 2.86× faster |
| diag | 3 elements | 1,011.9 | 353.5 | 2.86× faster |
| flatnonzero | 3 elements | 935.6 | 326.8 | 2.86× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 1,115.0 | 389.0 | 2.87× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,290.0 | 450.0 | 2.87× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,278.0 | 445.0 | 2.87× faster |
| random.rand | 3 elements | 502.0 | 174.7 | 2.87× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,442.0 | 1,545.0 | 2.88× faster |
| in-place floor divide | 3 elements | 929.0 | 323.0 | 2.88× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 922.0 | 320.5 | 2.88× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 18,270.5 | 6,337.5 | 2.88× faster |
| expm1 | 1,024 elements | 7,445.1 | 2,580.6 | 2.89× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,336.0 | 463.0 | 2.89× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,228.5 | 425.5 | 2.89× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 8,073.5 | 2,795.5 | 2.89× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 617.0 | 213.6 | 2.89× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 24,333.0 | 8,416.0 | 2.89× faster |
| hypot | 1,024 elements | 9,097.7 | 3,146.3 | 2.89× faster |
| Output reuse: sign | 512 × 3, float64 | 1,627.0 | 562.4 | 2.89× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,383.5 | 478.0 | 2.89× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,318.0 | 455.0 | 2.90× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,546.5 | 1,913.5 | 2.90× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 4,467.5 | 1,540.5 | 2.90× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,081.5 | 1,062.0 | 2.90× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,603.0 | 1,928.0 | 2.91× faster |
| Arguments: index range | 512 × 3, float64 | 26,782.0 | 9,215.6 | 2.91× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,726.0 | 1,279.5 | 2.91× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 730.0 | 250.5 | 2.91× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 584.8 | 200.6 | 2.92× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,228.0 | 421.0 | 2.92× faster |
| integer operator.invert | 1,024 elements, int64 | 558.0 | 191.3 | 2.92× faster |
| linspace: dtype=int64 | 512 samples | 6,785.6 | 2,324.8 | 2.92× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,570.0 | 1,907.5 | 2.92× faster |
| logical not | 3 elements | 340.0 | 116.4 | 2.92× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,508.0 | 1,542.0 | 2.92× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 4,494.0 | 1,536.5 | 2.92× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 18,369.5 | 6,280.0 | 2.93× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,767.0 | 1,287.5 | 2.93× faster |
| Output reuse: fmin | 8 × 3, float64 | 618.3 | 211.2 | 2.93× faster |
| 3D vector absolute value | pre-existing rows | 356.3 | 121.7 | 2.93× faster |
| abs | 3 elements | 357.0 | 121.9 | 2.93× faster |
| around.decimals | 1,024 elements | 3,647.8 | 1,245.5 | 2.93× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 24,568.0 | 8,382.5 | 2.93× faster |
| inner | 1,024 elements | 847.4 | 288.7 | 2.94× faster |
| operator.matmul | 1,024 elements | 869.6 | 296.2 | 2.94× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,258.5 | 1,450.0 | 2.94× faster |
| absolute | 3 elements | 358.1 | 121.9 | 2.94× faster |
| round.decimals | 1,024 elements | 3,679.0 | 1,252.0 | 2.94× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,557.0 | 1,210.0 | 2.94× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,777.5 | 1,285.0 | 2.94× faster |
| sign | 1,024 elements | 1,187.3 | 403.6 | 2.94× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 694.5 | 236.0 | 2.94× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,277.5 | 434.0 | 2.94× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 5,114.6 | 1,737.0 | 2.94× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,108.0 | 376.0 | 2.95× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,268.0 | 1,108.5 | 2.95× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 3,698.5 | 1,253.5 | 2.95× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,255.5 | 425.5 | 2.95× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,292.5 | 438.0 | 2.95× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,403.5 | 475.5 | 2.95× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 673.5 | 228.0 | 2.95× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 735.5 | 248.5 | 2.96× faster |
| reshape | 3 elements | 747.5 | 252.1 | 2.97× faster |
| integer operator.positive | 3 elements, int64 | 401.9 | 135.5 | 2.97× faster |
| integer operator.true divide | 3 elements, int64 | 826.8 | 278.7 | 2.97× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 4,434.0 | 1,494.0 | 2.97× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,118.0 | 376.5 | 2.97× faster |
| add | 1,024 elements | 759.3 | 255.3 | 2.97× faster |
| bitwise not | 1,024 elements | 591.0 | 198.7 | 2.97× faster |
| broadcast arrays | 3 elements | 1,046.5 | 351.8 | 2.97× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,322.0 | 444.0 | 2.98× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,358.0 | 456.0 | 2.98× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,318.0 | 442.5 | 2.98× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 4,459.5 | 1,496.0 | 2.98× faster |
| argmin | 1,024 elements | 1,109.0 | 372.0 | 2.98× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 1,713.5 | 573.0 | 2.99× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,257.5 | 420.0 | 2.99× faster |
| bitwise invert | 1,024 elements | 591.9 | 197.5 | 3.00× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,320.5 | 440.5 | 3.00× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,584.5 | 1,527.5 | 3.00× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,770.0 | 1,256.0 | 3.00× faster |
| squared length | 1,024 elements | 684.2 | 227.9 | 3.00× faster |
| broadcast arrays | 1,024 elements | 1,056.2 | 351.7 | 3.00× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,732.5 | 1,242.0 | 3.01× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,442.7 | 479.7 | 3.01× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,283.0 | 425.5 | 3.02× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 8,419.5 | 2,790.5 | 3.02× faster |
| array equal | 1,024 elements | 1,690.2 | 559.8 | 3.02× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,270.0 | 420.5 | 3.02× faster |
| left shift | 1,024 elements | 664.8 | 220.1 | 3.02× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 3,785.0 | 1,252.0 | 3.02× faster |
| logical not | 1,024 elements | 1,065.7 | 352.3 | 3.02× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,310.0 | 1,754.5 | 3.03× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 17,852.5 | 5,897.0 | 3.03× faster |
| Output reuse: clip | 8 × 3, float64 | 1,929.4 | 637.0 | 3.03× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 23,683.0 | 7,813.0 | 3.03× faster |
| integer operator.absolute | 3 elements, int64 | 389.9 | 128.6 | 3.03× faster |
| linspace: retstep=True | 512 samples | 5,112.4 | 1,684.7 | 3.03× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,331.5 | 438.5 | 3.04× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,380.0 | 454.0 | 3.04× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,754.0 | 1,235.0 | 3.04× faster |
| fmin.different | 3 elements | 389.2 | 127.7 | 3.05× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 24,075.0 | 7,899.0 | 3.05× faster |
| distance | 1,024 elements | 2,332.8 | 763.5 | 3.06× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,930.5 | 959.0 | 3.06× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,364.5 | 446.5 | 3.06× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 21,587.0 | 7,061.5 | 3.06× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,538.1 | 503.1 | 3.06× faster |
| vecdot | 1,024 elements | 821.3 | 268.6 | 3.06× faster |
| Output reuse: fmax | 8 × 3, float64 | 634.8 | 207.5 | 3.06× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 1,017.3 | 332.3 | 3.06× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,430.5 | 467.0 | 3.06× faster |
| Output reuse: floor divide | 512 × 3, float64 | 13,589.2 | 4,433.4 | 3.07× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,889.3 | 616.3 | 3.07× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,351.5 | 440.5 | 3.07× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,365.0 | 1,748.5 | 3.07× faster |
| bool | scalar 1,024 | 255.6 | 83.2 | 3.07× faster |
| log10 | 1,024 elements | 9,354.5 | 3,044.9 | 3.07× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 17,833.0 | 5,800.5 | 3.07× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 636.3 | 206.9 | 3.08× faster |
| integer positive | 1,024 elements, int64 | 593.6 | 192.9 | 3.08× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,823.0 | 1,567.0 | 3.08× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,316.0 | 1,726.5 | 3.08× faster |
| Arguments: reshape copy | 8 × 3, float64 | 1,105.8 | 358.9 | 3.08× faster |
| variable-count repeat | 512 elements, float64, reversed | 15,434.0 | 5,008.0 | 3.08× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,618.0 | 1,496.5 | 3.09× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,317.0 | 426.5 | 3.09× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,440.5 | 466.0 | 3.09× faster |
| bool | scalar 3 | 256.3 | 82.9 | 3.09× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 4,470.5 | 1,445.5 | 3.09× faster |
| Output reuse: radians | 512 × 3, float64 | 2,406.1 | 777.5 | 3.09× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 2,164.6 | 699.4 | 3.09× faster |
| Array method: prod | 1,024 elements | 1,710.7 | 552.1 | 3.10× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,712.5 | 2,163.0 | 3.10× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,812.0 | 1,228.0 | 3.10× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 13,286.5 | 4,276.0 | 3.11× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 3,612.5 | 1,162.5 | 3.11× faster |
| ptp | 1,024 elements | 2,484.3 | 799.3 | 3.11× faster |
| in-place power | 3 elements | 434.0 | 139.5 | 3.11× faster |
| in-place power | 1,024 elements | 796.5 | 256.0 | 3.11× faster |
| Arguments: clip bounds | 512 × 3, float64 | 2,542.1 | 816.9 | 3.11× faster |
| Output reuse: isposinf | 512 × 3, float64 | 2,610.8 | 838.9 | 3.11× faster |
| ix  | 1,024 elements | 1,878.1 | 603.2 | 3.11× faster |
| Output reuse: divmod | 512 × 3, float64 | 14,854.7 | 4,769.7 | 3.11× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,338.5 | 429.5 | 3.12× faster |
| diag | 32 elements | 1,386.2 | 444.5 | 3.12× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,494.5 | 1,440.5 | 3.12× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,826.0 | 1,226.0 | 3.12× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,389.0 | 444.5 | 3.12× faster |
| array equiv | 3 elements | 1,514.1 | 483.7 | 3.13× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,356.0 | 433.0 | 3.13× faster |
| isneginf | 1,024 elements | 1,743.6 | 555.7 | 3.14× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,327.0 | 422.5 | 3.14× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 3,503.5 | 1,115.0 | 3.14× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 21,394.0 | 6,794.0 | 3.15× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,315.0 | 417.5 | 3.15× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 366.7 | 116.4 | 3.15× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,328.0 | 421.5 | 3.15× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,842.5 | 1,217.5 | 3.16× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 1,067.5 | 338.0 | 3.16× faster |
| Arguments: searchsorted right | 512 elements | 945.5 | 299.1 | 3.16× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 678.0 | 213.8 | 3.17× faster |
| integer operator.positive | 1,024 elements, int64 | 663.3 | 209.1 | 3.17× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,123.0 | 1,614.5 | 3.17× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,973.5 | 1,248.5 | 3.18× faster |
| Arguments: diff order axis | 512 × 3, float64 | 9,555.3 | 3,000.3 | 3.18× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 1,047.3 | 328.5 | 3.19× faster |
| variable-count repeat | 512 elements, float64, contiguous | 15,053.5 | 4,720.0 | 3.19× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,989.5 | 1,249.5 | 3.19× faster |
| full | 1,024 elements | 957.9 | 299.9 | 3.19× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,407.5 | 440.5 | 3.20× faster |
| Output reuse: copysign | 8 × 3, float64 | 596.4 | 186.5 | 3.20× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,753.5 | 1,483.0 | 3.21× faster |
| Arguments: clip aliases | 512 × 3, float64 | 3,014.1 | 938.0 | 3.21× faster |
| ix  | 3 elements | 1,889.8 | 588.1 | 3.21× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,082.5 | 1,268.0 | 3.22× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,126.5 | 1,281.0 | 3.22× faster |
| 2D vector negation | pre-existing rows | 365.5 | 113.4 | 3.22× faster |
| cumsum | 1,024 elements | 3,794.2 | 1,175.9 | 3.23× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,471.5 | 456.0 | 3.23× faster |
| Output reuse: round | 512 × 3, float64 | 1,433.0 | 443.2 | 3.23× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 1,033.5 | 319.5 | 3.23× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 3,799.5 | 1,170.5 | 3.25× faster |
| deg2rad | 1,024 elements | 1,737.3 | 535.2 | 3.25× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,027.0 | 1,547.5 | 3.25× faster |
| array equal | 3 elements | 1,250.6 | 384.4 | 3.25× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 3,806.0 | 1,169.5 | 3.25× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,410.5 | 433.0 | 3.26× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 4,073.5 | 1,250.0 | 3.26× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,674.0 | 1,433.5 | 3.26× faster |
| Output reuse: expm1 | 512 × 3, float64 | 11,561.0 | 3,532.8 | 3.27× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,131.5 | 1,567.5 | 3.27× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,055.5 | 1,238.5 | 3.27× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,352.5 | 413.0 | 3.27× faster |
| eye | 2 × 2 | 1,095.3 | 333.5 | 3.28× faster |
| take | 3 elements | 870.0 | 264.6 | 3.29× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,276.5 | 388.0 | 3.29× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,468.5 | 445.5 | 3.30× faster |
| Array method: prod | 3 elements | 689.0 | 209.0 | 3.30× faster |
| ones like | 1,024 elements | 1,368.5 | 415.0 | 3.30× faster |
| stack | 1,024 elements | 2,720.0 | 823.1 | 3.30× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,072.5 | 1,232.0 | 3.31× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 7,207.3 | 2,179.6 | 3.31× faster |
| radians | 1,024 elements | 1,770.9 | 535.5 | 3.31× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,928.5 | 1,487.5 | 3.31× faster |
| sum method: out | 8 × 4 × 3, float64 | 1,847.0 | 556.6 | 3.32× faster |
| full like | 1,024 elements | 1,136.9 | 342.4 | 3.32× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,915.8 | 576.3 | 3.32× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,786.5 | 1,139.0 | 3.32× faster |
| Output reuse: minimum | 8 × 3, float64 | 617.4 | 185.3 | 3.33× faster |
| operator.left shift | 1,024 elements | 692.2 | 207.7 | 3.33× faster |
| moveaxis | 16 × 64 | 2,108.1 | 632.4 | 3.33× faster |
| Output reuse: maximum | 512 × 3, float64 | 1,359.9 | 407.8 | 3.33× faster |
| Arguments: index range | 8 × 3, float64 | 2,059.2 | 617.3 | 3.34× faster |
| Output reuse: log10 | 512 × 3, float64 | 13,627.2 | 4,078.7 | 3.34× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,293.5 | 387.0 | 3.34× faster |
| Array method: min | 3 elements | 535.5 | 160.0 | 3.35× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,570.5 | 1,663.0 | 3.35× faster |
| moveaxis | 1 × 3 | 2,116.1 | 631.7 | 3.35× faster |
| variable-count repeat | 512 elements, int64, reversed | 15,421.0 | 4,600.0 | 3.35× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 3,909.0 | 1,165.5 | 3.35× faster |
| Output reuse: fmin | 512 × 3, float64 | 1,346.7 | 401.1 | 3.36× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 18,376.5 | 5,464.5 | 3.36× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,132.5 | 336.5 | 3.37× faster |
| Output reuse: logical not | 512 × 3, float64 | 1,491.6 | 443.1 | 3.37× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,068.5 | 1,207.5 | 3.37× faster |
| Array protocol: reversed | 1,024 int64 elements | 26,403.1 | 7,833.8 | 3.37× faster |
| diff | 3 elements | 1,743.3 | 516.8 | 3.37× faster |
| Array protocol: contains | 1,024 int64 elements | 1,928.3 | 570.8 | 3.38× faster |
| nanmax | 1,024 elements, finite/NaN | 3,022.9 | 894.7 | 3.38× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,204.5 | 356.5 | 3.38× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,845.0 | 1,138.0 | 3.38× faster |
| Output reuse: maximum | 8 × 3, float64 | 623.6 | 184.4 | 3.38× faster |
| Output reuse: fmax | 512 × 3, float64 | 1,361.8 | 402.5 | 3.38× faster |
| trace | 32 × 32 | 1,045.1 | 308.8 | 3.38× faster |
| Array method: sum | 1,024 elements | 774.0 | 228.1 | 3.39× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,767.0 | 1,404.5 | 3.39× faster |
| Output reuse: argmin | 8 × 3, float64 | 888.6 | 261.6 | 3.40× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,529.0 | 1,332.0 | 3.40× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 792.5 | 232.5 | 3.41× faster |
| Output reuse: argmax | 8 × 3, float64 | 891.7 | 261.4 | 3.41× faster |
| variable-count repeat | 512 elements, int64, contiguous | 15,040.0 | 4,388.0 | 3.43× faster |
| Output reuse: ptp | 8 × 3, float64 | 3,229.4 | 941.5 | 3.43× faster |
| Output reuse: stack | 8 × 3, float64 | 2,235.8 | 651.5 | 3.43× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 11,484.0 | 3,344.0 | 3.43× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 2,993.9 | 870.0 | 3.44× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,798.5 | 1,393.5 | 3.44× faster |
| isposinf | 1,024 elements | 2,142.0 | 621.6 | 3.45× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 2,419.8 | 701.8 | 3.45× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 18,797.0 | 5,445.0 | 3.45× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,376.5 | 398.0 | 3.46× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 4,865.0 | 1,405.5 | 3.46× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 11,665.0 | 3,369.0 | 3.46× faster |
| take | 1,024 elements | 2,308.4 | 666.3 | 3.46× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 4,893.0 | 1,411.5 | 3.47× faster |
| where(condition): 2d | 512 × 2 | 5,503.3 | 1,585.9 | 3.47× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,320.5 | 380.5 | 3.47× faster |
| Output reuse: minimum | 512 × 3, float64 | 1,343.4 | 386.8 | 3.47× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 3,036.8 | 873.2 | 3.48× faster |
| 3D vector negation | pre-existing rows | 397.5 | 114.1 | 3.48× faster |
| vector norm: ord=0, axis=0 | 512 elements | 3,195.1 | 916.4 | 3.49× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,435.0 | 984.0 | 3.49× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,570.0 | 1,021.5 | 3.49× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,414.5 | 404.0 | 3.50× faster |
| Array method: max | 3 elements | 560.9 | 160.2 | 3.50× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 6,091.5 | 1,737.0 | 3.51× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,232.0 | 351.0 | 3.51× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 1,025.0 | 292.0 | 3.51× faster |
| sin out | 512 elements | 3,986.7 | 1,135.0 | 3.51× faster |
| linalg.norm | 1,024 elements | 1,116.5 | 317.7 | 3.51× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 19,691.0 | 5,593.5 | 3.52× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,190.5 | 1,189.5 | 3.52× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 12,792.0 | 3,631.0 | 3.52× faster |
| Output reuse: cos | 512 × 3, float64 | 10,678.7 | 3,030.5 | 3.52× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 6,072.5 | 1,721.0 | 3.53× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,672.0 | 1,320.5 | 3.54× faster |
| rollaxis | 1 × 3 | 606.7 | 171.4 | 3.54× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,679.5 | 1,321.5 | 3.54× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 12,890.0 | 3,638.0 | 3.54× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,223.5 | 345.0 | 3.55× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 19,934.0 | 5,618.0 | 3.55× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 11,594.5 | 3,267.0 | 3.55× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 21,076.0 | 5,931.5 | 3.55× faster |
| rollaxis | 16 × 64 | 610.1 | 171.7 | 3.55× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 1,830.5 | 514.5 | 3.56× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 21,511.0 | 6,045.5 | 3.56× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,874.0 | 1,369.0 | 3.56× faster |
| logical or | 1,024 elements | 1,592.4 | 446.8 | 3.56× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,547.0 | 1,273.5 | 3.57× faster |
| Output reuse: less equal | 8 × 3, float64 | 600.2 | 168.1 | 3.57× faster |
| cross | 1,024 × 3 | 22,858.0 | 6,399.6 | 3.57× faster |
| intp | scalar 3 | 292.9 | 82.0 | 3.57× faster |
| int64 | scalar 3 | 291.1 | 81.3 | 3.58× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,545.5 | 1,268.0 | 3.58× faster |
| trace | 1 × 3 | 1,033.5 | 287.7 | 3.59× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,572.0 | 1,272.5 | 3.59× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,337.5 | 1,484.5 | 3.60× faster |
| Output reuse: greater equal | 8 × 3, float64 | 601.0 | 167.1 | 3.60× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 19,698.5 | 5,476.5 | 3.60× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 1,458.0 | 405.0 | 3.60× faster |
| int64 | scalar 1,024 | 290.6 | 80.5 | 3.61× faster |
| Output reuse: less | 8 × 3, float64 | 601.0 | 166.4 | 3.61× faster |
| Output reuse: greater | 8 × 3, float64 | 603.4 | 166.8 | 3.62× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,594.5 | 1,270.0 | 3.62× faster |
| Output reuse: not equal | 8 × 3, float64 | 606.5 | 167.6 | 3.62× faster |
| sin | 1,024 elements | 6,802.3 | 1,879.5 | 3.62× faster |
| Output reuse: equal | 8 × 3, float64 | 603.3 | 166.6 | 3.62× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 12,876.0 | 3,555.0 | 3.62× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,752.0 | 1,312.0 | 3.62× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,841.0 | 1,336.0 | 3.62× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,653.0 | 1,282.0 | 3.63× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 27,724.0 | 7,620.5 | 3.64× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,556.0 | 1,251.5 | 3.64× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,935.5 | 1,355.5 | 3.64× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,541.5 | 1,247.0 | 3.64× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,917.0 | 1,349.5 | 3.64× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,639.0 | 1,547.0 | 3.65× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,688.0 | 1,559.0 | 3.65× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 12,016.5 | 3,293.5 | 3.65× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 22,178.0 | 6,078.5 | 3.65× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 6,433.5 | 1,762.5 | 3.65× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 2,347.0 | 642.8 | 3.65× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 3,762.0 | 1,030.0 | 3.65× faster |
| Output reuse: positive | 512 × 3, float64 | 999.6 | 273.1 | 3.66× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 12,824.5 | 3,503.5 | 3.66× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,639.5 | 1,540.0 | 3.66× faster |
| nanmin | 1,024 elements, finite/NaN | 2,963.7 | 809.3 | 3.66× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,603.5 | 1,256.5 | 3.66× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 11,771.0 | 3,209.5 | 3.67× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,677.5 | 1,547.5 | 3.67× faster |
| eye | 32 × 32 | 1,554.1 | 423.2 | 3.67× faster |
| Arguments: index tuple | 512 × 3, float64 | 1,616.9 | 440.2 | 3.67× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,729.5 | 1,286.5 | 3.68× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,685.0 | 1,274.0 | 3.68× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 3,127.5 | 850.0 | 3.68× faster |
| Arguments: fromiter count | 512 Python integers | 10,423.7 | 2,832.7 | 3.68× faster |
| stack | 3 elements | 1,803.5 | 489.8 | 3.68× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 3,762.5 | 1,021.7 | 3.68× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 6,222.0 | 1,686.5 | 3.69× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 3,555.0 | 963.5 | 3.69× faster |
| argwhere | 1,024 elements | 5,084.8 | 1,374.7 | 3.70× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,487.5 | 1,212.0 | 3.70× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,597.5 | 1,241.5 | 3.70× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,694.5 | 1,266.0 | 3.71× faster |
| ravel multi index | 3 elements | 973.9 | 262.3 | 3.71× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 2,669.0 | 718.2 | 3.72× faster |
| intp | scalar 1,024 | 311.9 | 83.4 | 3.74× faster |
| cos | 1,024 elements | 7,573.7 | 2,022.6 | 3.74× faster |
| in-place bitwise or | 1,024 elements | 3,324.5 | 887.0 | 3.75× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 11,306.5 | 3,015.0 | 3.75× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,967.5 | 1,324.5 | 3.75× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 1,195.4 | 318.6 | 3.75× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,023.0 | 272.5 | 3.75× faster |
| Output reuse: sin | 512 × 3, float64 | 10,327.3 | 2,744.6 | 3.76× faster |
| Array protocol: iter | 1,024 int64 elements | 28,891.9 | 7,675.0 | 3.76× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 11,280.5 | 2,990.5 | 3.77× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 11,515.0 | 3,051.0 | 3.77× faster |
| Output reuse: degrees | 512 × 3, float64 | 2,402.6 | 635.9 | 3.78× faster |
| Output reuse: copysign | 512 × 3, float64 | 1,816.4 | 480.6 | 3.78× faster |
| 2D vector addition | indexed row, tuple as right operand | 845.8 | 223.5 | 3.78× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 814.2 | 215.1 | 3.79× faster |
| Arguments: index tuple | 8 × 3, float64 | 1,592.9 | 419.7 | 3.80× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 3,781.6 | 996.3 | 3.80× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 13,786.5 | 3,629.5 | 3.80× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 12,313.0 | 3,237.5 | 3.80× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 12,213.5 | 3,207.0 | 3.81× faster |
| Arguments: searchsorted right | 8 elements | 918.9 | 241.1 | 3.81× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 12,036.5 | 3,156.0 | 3.81× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,260.5 | 329.0 | 3.83× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,825.0 | 1,258.5 | 3.83× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,557.0 | 1,446.5 | 3.84× faster |
| Array method: any | 3 elements | 1,240.1 | 322.5 | 3.85× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,743.0 | 1,232.5 | 3.85× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 2,006.1 | 519.5 | 3.86× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 11,347.0 | 2,937.0 | 3.86× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 11,230.5 | 2,902.5 | 3.87× faster |
| round | 1,024 elements | 1,243.8 | 321.1 | 3.87× faster |
| fromiter | 1,024 elements | 19,876.5 | 5,116.6 | 3.88× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 14,022.5 | 3,594.5 | 3.90× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 3,840.3 | 981.4 | 3.91× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 4,903.0 | 1,250.0 | 3.92× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 10,975.0 | 2,795.0 | 3.93× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,642.5 | 1,182.0 | 3.93× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 5,391.5 | 1,372.0 | 3.93× faster |
| hstack | 1,024 elements | 2,044.8 | 520.0 | 3.93× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 856.2 | 217.6 | 3.93× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 13,883.5 | 3,524.5 | 3.94× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 5,215.0 | 1,323.5 | 3.94× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 12,618.5 | 3,202.0 | 3.94× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 19,427.0 | 4,916.0 | 3.95× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 3,437.6 | 869.8 | 3.95× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 866.8 | 219.2 | 3.95× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,947.0 | 1,503.0 | 3.96× faster |
| 2D vector addition | indexed row, tuple as left operand | 865.4 | 218.7 | 3.96× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 5,149.0 | 1,300.5 | 3.96× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 860.7 | 217.3 | 3.96× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 865.2 | 218.2 | 3.97× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 13,825.5 | 3,485.0 | 3.97× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,448.5 | 365.0 | 3.97× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,266.0 | 319.0 | 3.97× faster |
| Arguments: full like shape | 8 × 3, float64 | 1,147.4 | 288.7 | 3.97× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 878.6 | 220.8 | 3.98× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 4,912.5 | 1,233.0 | 3.98× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,414.5 | 354.5 | 3.99× faster |
| 3D vector addition | indexed row, tuple as right operand | 899.3 | 225.3 | 3.99× faster |
| outer | 1,024 elements | 12,399.4 | 3,104.0 | 3.99× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 12,232.0 | 3,059.5 | 4.00× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 5,463.5 | 1,366.5 | 4.00× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 840.1 | 209.6 | 4.01× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 2,354.8 | 587.0 | 4.01× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,964.0 | 1,235.5 | 4.02× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,544.5 | 633.0 | 4.02× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,801.5 | 1,441.0 | 4.03× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,590.0 | 890.5 | 4.03× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 874.2 | 216.8 | 4.03× faster |
| broadcast shapes | 1,024 elements | 1,118.3 | 276.6 | 4.04× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 21,880.5 | 5,407.0 | 4.05× faster |
| Output reuse: argmin | 512 × 3, float64 | 4,010.6 | 990.8 | 4.05× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 866.9 | 213.6 | 4.06× faster |
| degrees | 1,024 elements | 1,727.1 | 425.2 | 4.06× faster |
| 3D vector addition | indexed row, tuple as left operand | 896.6 | 220.7 | 4.06× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 21,272.5 | 5,232.5 | 4.07× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,693.5 | 908.5 | 4.07× faster |
| unique: return index | 512 elements | 14,456.9 | 3,548.3 | 4.07× faster |
| determinant | 32 × 32 | 9,576.8 | 2,347.1 | 4.08× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,142.0 | 1,015.0 | 4.08× faster |
| full like | 3 elements | 878.3 | 214.8 | 4.09× faster |
| Array protocol: iter | 3 int64 elements | 573.0 | 139.9 | 4.10× faster |
| linspace: endpoint=False | 512 samples | 4,646.8 | 1,133.1 | 4.10× faster |
| positive | 1,024 elements | 804.5 | 196.1 | 4.10× faster |
| linalg.det | 32 × 32 | 9,560.2 | 2,330.2 | 4.10× faster |
| full | 3 elements | 692.8 | 168.8 | 4.10× faster |
| amax | 1,024 elements | 1,442.3 | 351.4 | 4.10× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 23,888.0 | 5,817.5 | 4.11× faster |
| broadcast shapes | 3 elements | 1,137.5 | 277.0 | 4.11× faster |
| clip | 1,024 elements | 2,307.1 | 560.7 | 4.11× faster |
| rad2deg | 1,024 elements | 1,761.4 | 427.8 | 4.12× faster |
| identity | 2 × 2 | 1,470.1 | 356.8 | 4.12× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 21,078.0 | 5,111.5 | 4.12× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 1,156.0 | 280.2 | 4.13× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,190.0 | 1,015.5 | 4.13× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 5,276.5 | 1,278.0 | 4.13× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,477.0 | 1,568.0 | 4.13× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 906.9 | 219.1 | 4.14× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,048.0 | 1,217.5 | 4.15× faster |
| Arguments: ones like shape | 8 × 3, float64 | 1,161.0 | 279.9 | 4.15× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 22,262.0 | 5,367.0 | 4.15× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 11,173.5 | 2,690.5 | 4.15× faster |
| Output reuse: right shift | 8 × 3, int64 | 702.9 | 169.2 | 4.15× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,115.0 | 989.0 | 4.16× faster |
| tan | 1,024 elements | 8,194.9 | 1,969.3 | 4.16× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 2,267.0 | 544.5 | 4.16× faster |
| amin | 1,024 elements | 1,447.0 | 347.5 | 4.16× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,392.5 | 334.0 | 4.17× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,124.5 | 1,228.0 | 4.17× faster |
| expand dims | 3 elements | 1,358.9 | 325.0 | 4.18× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 4,106.0 | 981.5 | 4.18× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 6,720.0 | 1,605.5 | 4.19× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 901.9 | 215.4 | 4.19× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 13,574.0 | 3,241.5 | 4.19× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 21,478.0 | 5,127.0 | 4.19× faster |
| Output reuse: logical xor | 512 × 3, float64 | 2,035.5 | 484.9 | 4.20× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,326.5 | 316.0 | 4.20× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,785.5 | 1,616.0 | 4.20× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,140.5 | 1,224.0 | 4.20× faster |
| Output reuse: tan | 512 × 3, float64 | 12,340.2 | 2,938.2 | 4.20× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 13,557.0 | 3,223.5 | 4.21× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,143.0 | 984.0 | 4.21× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 4,231.5 | 1,003.0 | 4.22× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,408.0 | 333.5 | 4.22× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 4,027.0 | 953.5 | 4.22× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,054.0 | 249.5 | 4.22× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 21,928.5 | 5,187.5 | 4.23× faster |
| around | 1,024 elements | 1,542.0 | 364.6 | 4.23× faster |
| Arguments: stack axis | 512 × 3, float64 | 5,542.1 | 1,310.2 | 4.23× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 21,301.0 | 5,030.0 | 4.23× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 895.1 | 211.3 | 4.24× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 13,455.5 | 3,173.0 | 4.24× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,583.0 | 608.0 | 4.25× faster |
| expand dims | 1,024 elements | 1,381.4 | 325.0 | 4.25× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,547.5 | 598.5 | 4.26× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,262.0 | 1,001.0 | 4.26× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 21,980.5 | 5,155.5 | 4.26× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 7,343.5 | 1,721.0 | 4.27× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 21,463.5 | 5,028.5 | 4.27× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 699.6 | 163.9 | 4.27× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,396.5 | 327.0 | 4.27× faster |
| Output reuse: left shift | 8 × 3, int64 | 700.9 | 164.1 | 4.27× faster |
| fabs | 1,024 elements | 1,758.2 | 411.1 | 4.28× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 2,318.5 | 542.0 | 4.28× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 13,573.5 | 3,171.0 | 4.28× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,234.0 | 1,222.5 | 4.28× faster |
| Output reuse: sum | 512 × 3, float64 | 8,944.4 | 2,084.9 | 4.29× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 7,658.0 | 1,784.5 | 4.29× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 21,670.0 | 5,043.0 | 4.30× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 22,260.5 | 5,174.5 | 4.30× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 21,671.5 | 5,036.5 | 4.30× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,242.0 | 1,218.0 | 4.30× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,379.5 | 320.5 | 4.30× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 22,310.0 | 5,172.5 | 4.31× faster |
| identity | 32 × 32 | 2,015.9 | 467.3 | 4.31× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,396.0 | 555.0 | 4.32× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 4,158.0 | 960.5 | 4.33× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,581.0 | 596.0 | 4.33× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,179.5 | 1,195.5 | 4.33× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 1,087.5 | 251.0 | 4.33× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 22,320.5 | 5,150.0 | 4.33× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,322.0 | 305.0 | 4.33× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 6,030.0 | 1,389.5 | 4.34× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,140.5 | 493.0 | 4.34× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,407.0 | 324.0 | 4.34× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,629.0 | 604.0 | 4.35× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 758.5 | 174.0 | 4.36× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,479.0 | 339.0 | 4.36× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,629.0 | 602.5 | 4.36× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,105.0 | 253.0 | 4.37× faster |
| where | 3 elements | 757.9 | 173.5 | 4.37× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 5,419.5 | 1,239.5 | 4.37× faster |
| Output reuse: cumsum | 512 × 3, float64 | 8,483.3 | 1,940.0 | 4.37× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 22,469.0 | 5,137.5 | 4.37× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 9,460.0 | 2,162.3 | 4.37× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 22,767.0 | 5,201.5 | 4.38× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,432.0 | 555.5 | 4.38× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,617.5 | 594.5 | 4.40× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,675.5 | 607.5 | 4.40× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,388.5 | 315.0 | 4.41× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,191.5 | 496.5 | 4.41× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 720.8 | 163.2 | 4.42× faster |
| Output reuse: std | 512 × 3, float64 | 29,448.8 | 6,664.9 | 4.42× faster |
| in-place bitwise and | 1,024 elements | 1,118.0 | 253.0 | 4.42× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 9,592.9 | 2,166.0 | 4.43× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 721.6 | 162.9 | 4.43× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,463.5 | 330.0 | 4.43× faster |
| integer power | 1,024 elements, int64 | 2,354.8 | 529.6 | 4.45× faster |
| broadcast to | 1,024 elements | 2,066.0 | 464.2 | 4.45× faster |
| Output reuse: cumprod | 512 × 3, float64 | 8,731.9 | 1,961.7 | 4.45× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,086.5 | 244.0 | 4.45× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,541.5 | 570.0 | 4.46× faster |
| integer operator.greater equal | 3 elements, int64 | 638.0 | 143.0 | 4.46× faster |
| meshgrid | two 32-element vectors | 12,220.1 | 2,738.5 | 4.46× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,817.5 | 406.5 | 4.47× faster |
| 2D vector addition | existing row, tuple as right operand | 670.2 | 149.8 | 4.47× faster |
| integer pow | 1,024 elements, int64 | 2,370.7 | 529.7 | 4.48× faster |
| vecdot | 3 elements | 693.8 | 155.0 | 4.48× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,440.0 | 321.5 | 4.48× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,472.5 | 550.5 | 4.49× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,410.0 | 536.5 | 4.49× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 2,269.0 | 505.0 | 4.49× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 1,090.5 | 242.5 | 4.50× faster |
| broadcast to | 3 elements | 2,083.6 | 463.1 | 4.50× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,092.5 | 242.5 | 4.51× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,477.0 | 549.5 | 4.51× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,495.0 | 552.5 | 4.52× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,743.5 | 607.5 | 4.52× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,482.5 | 549.5 | 4.52× faster |
| interp | 1,024 elements | 7,344.0 | 1,625.5 | 4.52× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,006.0 | 885.0 | 4.53× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,600.0 | 574.0 | 4.53× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 2,517.5 | 555.5 | 4.53× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,359.0 | 519.5 | 4.54× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 3,135.2 | 690.1 | 4.54× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,981.8 | 436.1 | 4.54× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,238.5 | 272.5 | 4.54× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 653.4 | 143.7 | 4.55× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,105.0 | 242.5 | 4.56× faster |
| Output reuse: var | 512 × 3, float64 | 28,383.4 | 6,228.0 | 4.56× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,620.5 | 575.0 | 4.56× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,344.0 | 513.5 | 4.56× faster |
| Arguments: std dtype | 512 × 3, float64 | 29,318.3 | 6,415.5 | 4.57× faster |
| 2D vector addition | existing row, tuple as left operand | 672.3 | 147.0 | 4.57× faster |
| matmul | 3 elements | 734.1 | 160.3 | 4.58× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 27,119.0 | 5,921.5 | 4.58× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 671.8 | 146.6 | 4.58× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,466.0 | 537.0 | 4.59× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 3,457.5 | 750.4 | 4.61× faster |
| 2D vector subtraction | existing row, tuple as left operand | 668.3 | 145.0 | 4.61× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 5,755.3 | 1,247.6 | 4.61× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,555.0 | 553.5 | 4.62× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 929.0 | 201.0 | 4.62× faster |
| array | 1,024 elements | 30,344.8 | 6,562.8 | 4.62× faster |
| repeat | 3 elements | 922.0 | 199.4 | 4.62× faster |
| Arguments: var correction | 512 × 3, float64 | 28,142.0 | 6,085.2 | 4.62× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 4,216.5 | 911.0 | 4.63× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,707.5 | 801.0 | 4.63× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 3,549.5 | 766.8 | 4.63× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,346.0 | 506.5 | 4.63× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,377.0 | 513.0 | 4.63× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,368.0 | 295.0 | 4.64× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,352.0 | 507.0 | 4.64× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,519.5 | 543.0 | 4.64× faster |
| Output reuse: remainder | 512 × 3, float64 | 12,073.7 | 2,602.0 | 4.64× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 27,425.5 | 5,904.5 | 4.64× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 4,461.0 | 960.0 | 4.65× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 6,509.0 | 1,400.5 | 4.65× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,538.0 | 546.0 | 4.65× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,760.5 | 1,024.0 | 4.65× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,423.5 | 306.0 | 4.65× faster |
| 3D vector addition | existing row, tuple as right operand | 703.8 | 151.2 | 4.65× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,346.0 | 289.0 | 4.66× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 2,949.2 | 632.6 | 4.66× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,113.0 | 238.5 | 4.67× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,258.5 | 269.5 | 4.67× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 670.5 | 143.4 | 4.68× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,604.5 | 557.0 | 4.68× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 1,115.5 | 238.5 | 4.68× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,643.0 | 564.0 | 4.69× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,752.5 | 1,227.5 | 4.69× faster |
| integer operator.power | 1,024 elements, int64 | 2,390.9 | 510.1 | 4.69× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 2,573.5 | 549.0 | 4.69× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 686.4 | 146.3 | 4.69× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 1,100.5 | 234.5 | 4.69× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 2,953.9 | 629.4 | 4.69× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 26,061.5 | 5,549.0 | 4.70× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,913.5 | 832.5 | 4.70× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 4,302.5 | 915.0 | 4.70× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,251.5 | 266.0 | 4.70× faster |
| Arguments: std correction | 512 × 3, float64 | 29,407.0 | 6,246.7 | 4.71× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,206.5 | 468.5 | 4.71× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,114.0 | 236.5 | 4.71× faster |
| Arguments: std ddof | 512 × 3, float64 | 29,848.2 | 6,319.4 | 4.72× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,212.0 | 256.5 | 4.73× faster |
| 2D vector subtraction | existing row, tuple as right operand | 666.3 | 140.9 | 4.73× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,377.5 | 502.0 | 4.74× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,342.0 | 494.5 | 4.74× faster |
| 3D vector addition | existing row, tuple as left operand | 705.4 | 148.8 | 4.74× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,375.0 | 290.0 | 4.74× faster |
| Arguments: var ddof | 512 × 3, float64 | 28,876.5 | 6,089.6 | 4.74× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 2,329.5 | 491.0 | 4.74× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,014.5 | 1,267.5 | 4.75× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 26,256.5 | 5,533.0 | 4.75× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 959.5 | 202.0 | 4.75× faster |
| bincount | 1,024 elements | 1,326.7 | 279.3 | 4.75× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,968.1 | 414.0 | 4.75× faster |
| Arguments: var dtype | 512 × 3, float64 | 28,499.5 | 5,993.5 | 4.76× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,537.5 | 533.5 | 4.76× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,158.5 | 243.5 | 4.76× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,719.5 | 571.0 | 4.76× faster |
| count nonzero | 1,024 elements | 786.8 | 165.2 | 4.76× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,107.5 | 232.5 | 4.76× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 705.0 | 147.7 | 4.77× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 661.0 | 138.2 | 4.78× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,874.5 | 1,228.0 | 4.78× faster |
| 3D vector subtraction | existing row, tuple as left operand | 703.1 | 146.9 | 4.79× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,357.0 | 283.5 | 4.79× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,278.5 | 474.0 | 4.81× faster |
| ravel multi index | 1,024 elements | 6,105.4 | 1,269.5 | 4.81× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,331.5 | 484.5 | 4.81× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,444.5 | 506.5 | 4.83× faster |
| prod | 1,024 elements | 2,379.2 | 492.2 | 4.83× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 6,092.5 | 1,260.0 | 4.84× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 2,464.5 | 509.0 | 4.84× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 10,176.6 | 2,101.5 | 4.84× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,123.5 | 232.0 | 4.84× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,004.0 | 1,238.5 | 4.85× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 1,165.5 | 240.0 | 4.86× faster |
| integer operator.negative | 3 elements, int64 | 651.7 | 134.1 | 4.86× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,520.0 | 518.0 | 4.86× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,795.5 | 984.5 | 4.87× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 703.9 | 144.5 | 4.87× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 5,877.0 | 1,206.0 | 4.87× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,431.5 | 498.0 | 4.88× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 5,913.0 | 1,210.5 | 4.88× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 5,688.5 | 1,162.0 | 4.90× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 911.0 | 186.0 | 4.90× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,612.5 | 533.0 | 4.90× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 10,753.0 | 2,192.5 | 4.90× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,858.5 | 582.5 | 4.91× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,736.0 | 557.5 | 4.91× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,066.0 | 828.5 | 4.91× faster |
| interp.unordered | 1,024 elements | 61,477.6 | 12,484.2 | 4.92× faster |
| 3D vector subtraction | existing row, tuple as right operand | 703.7 | 142.7 | 4.93× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,656.5 | 538.5 | 4.93× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 3,524.6 | 714.4 | 4.93× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,640.5 | 535.0 | 4.94× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 5,752.5 | 1,165.0 | 4.94× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,592.5 | 525.0 | 4.94× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,470.5 | 500.0 | 4.94× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 998.5 | 202.0 | 4.94× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 13,162.8 | 2,661.6 | 4.95× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,476.5 | 500.5 | 4.95× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,536.0 | 512.0 | 4.95× faster |
| Output reuse: stack | 512 × 3, float64 | 7,126.2 | 1,437.4 | 4.96× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 5,550.5 | 1,119.5 | 4.96× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 695.3 | 140.1 | 4.96× faster |
| repeat | 1,024 elements | 2,967.8 | 597.7 | 4.97× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 5,846.0 | 1,176.5 | 4.97× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 8,688.0 | 1,746.0 | 4.98× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 8,273.5 | 1,662.0 | 4.98× faster |
| Array method: any | 1,024 elements | 1,614.1 | 324.1 | 4.98× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,536.0 | 508.5 | 4.99× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 925.0 | 185.0 | 5.00× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 5,926.5 | 1,182.5 | 5.01× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,225.5 | 244.5 | 5.01× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,750.0 | 947.5 | 5.01× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 5,757.0 | 1,147.5 | 5.02× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 4,567.5 | 909.5 | 5.02× faster |
| zeros like: dtype=bool | 8 elements | 1,015.8 | 202.2 | 5.02× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,560.5 | 509.5 | 5.03× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 1,018.5 | 202.5 | 5.03× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,487.5 | 492.0 | 5.06× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 946.5 | 187.0 | 5.06× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,929.1 | 578.3 | 5.07× faster |
| linspace | 1,024 elements | 5,068.4 | 1,000.0 | 5.07× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,659.0 | 524.0 | 5.07× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 5,995.5 | 1,181.5 | 5.07× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,486.5 | 490.0 | 5.07× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,645.5 | 915.0 | 5.08× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 5,610.5 | 1,103.5 | 5.08× faster |
| Array method: sum | 3 elements | 529.2 | 104.0 | 5.09× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,350.5 | 461.5 | 5.09× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 5,197.5 | 1,020.0 | 5.10× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,556.0 | 894.0 | 5.10× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,577.5 | 505.5 | 5.10× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 18,510.9 | 3,630.2 | 5.10× faster |
| Array protocol: repr | 1,024 int64 elements | 29,788.6 | 5,836.4 | 5.10× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,665.5 | 522.0 | 5.11× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 5,868.5 | 1,149.0 | 5.11× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 5,660.5 | 1,106.5 | 5.12× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 5,580.5 | 1,090.0 | 5.12× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,602.0 | 508.0 | 5.12× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,670.0 | 521.0 | 5.12× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,717.5 | 530.0 | 5.13× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,592.0 | 505.0 | 5.13× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,513.0 | 489.5 | 5.13× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,620.5 | 510.0 | 5.14× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 1,263.0 | 245.2 | 5.15× faster |
| Arguments: index memoryview | 512 × 3, float64 | 7,401.7 | 1,436.7 | 5.15× faster |
| searchsorted | 3 elements | 872.1 | 169.1 | 5.16× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,366.0 | 457.0 | 5.18× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,708.0 | 522.5 | 5.18× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,795.5 | 539.0 | 5.19× faster |
| sinh | 1,024 elements | 13,916.2 | 2,678.2 | 5.20× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,408.5 | 463.5 | 5.20× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,603.0 | 500.5 | 5.20× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,429.0 | 467.0 | 5.20× faster |
| in-place bitwise xor | 3 elements | 2,488.0 | 478.0 | 5.21× faster |
| integer operator.invert | 3 elements, int64 | 678.3 | 130.2 | 5.21× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 5,958.0 | 1,143.0 | 5.21× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,552.5 | 489.5 | 5.21× faster |
| nonzero | 1,024 elements | 3,010.1 | 575.1 | 5.23× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,756.5 | 908.5 | 5.24× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,723.0 | 520.0 | 5.24× faster |
| flatnonzero | 1,024 elements | 3,499.9 | 666.0 | 5.26× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 5,273.0 | 1,002.5 | 5.26× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,482.5 | 471.5 | 5.27× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,566.0 | 487.0 | 5.27× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 3,684.3 | 698.2 | 5.28× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,398.5 | 454.5 | 5.28× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 4,335.0 | 820.0 | 5.29× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,452.0 | 463.0 | 5.30× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,675.0 | 505.0 | 5.30× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,471.0 | 466.0 | 5.30× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 6,611.5 | 1,246.5 | 5.30× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,694.0 | 507.5 | 5.31× faster |
| Arguments: array split axis | 8 × 3, float64 | 5,321.1 | 1,001.3 | 5.31× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,362.5 | 444.5 | 5.31× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,432.5 | 457.5 | 5.32× faster |
| arctan2 | 1,024 elements | 16,682.7 | 3,128.6 | 5.33× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 41,272.0 | 7,718.0 | 5.35× faster |
| Arguments: array split axis | 512 × 3, float64 | 5,337.6 | 997.9 | 5.35× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,382.5 | 445.0 | 5.35× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,580.5 | 481.0 | 5.36× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,572.5 | 479.0 | 5.37× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 5,486.0 | 1,021.0 | 5.37× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 5,772.5 | 1,074.0 | 5.37× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 5,777.0 | 1,074.0 | 5.38× faster |
| meshgrid | two 3-element vectors | 11,088.4 | 2,058.7 | 5.39× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 6,885.5 | 1,277.5 | 5.39× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,583.0 | 478.0 | 5.40× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 4,338.5 | 802.0 | 5.41× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,383.0 | 440.0 | 5.42× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,611.0 | 482.0 | 5.42× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,568.0 | 474.0 | 5.42× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,565.5 | 472.5 | 5.43× faster |
| Arguments: prod dtype | 8 × 3, float64 | 2,318.8 | 426.3 | 5.44× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,480.5 | 455.0 | 5.45× faster |
| zeros like: dtype=int | 8 elements | 1,033.4 | 189.5 | 5.45× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,667.5 | 489.0 | 5.46× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,557.5 | 468.0 | 5.46× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 9,499.0 | 1,736.0 | 5.47× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,397.5 | 438.0 | 5.47× faster |
| Array method: mean | 1,024 elements | 2,375.1 | 433.9 | 5.47× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,668.0 | 487.0 | 5.48× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 4,809.0 | 877.0 | 5.48× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 5,746.0 | 1,047.0 | 5.49× faster |
| array split | 1,024 elements | 6,158.8 | 1,121.7 | 5.49× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,381.5 | 433.5 | 5.49× faster |
| around | 3 elements | 975.0 | 177.1 | 5.51× faster |
| zeros like: dtype=float | 8 elements | 1,034.2 | 187.8 | 5.51× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 8,621.7 | 1,565.3 | 5.51× faster |
| Output reuse: mean | 512 × 3, float64 | 11,480.4 | 2,080.0 | 5.52× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 9,317.0 | 1,687.5 | 5.52× faster |
| split | 1,024 elements | 6,751.3 | 1,217.7 | 5.54× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 5,107.0 | 921.0 | 5.55× faster |
| in-place mod | 3 elements | 868.5 | 156.5 | 5.55× faster |
| zeros like: dtype=bool | 512 elements | 1,111.9 | 200.2 | 5.55× faster |
| sum function: out | 8 × 4 × 3, float64 | 2,768.0 | 497.6 | 5.56× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,892.5 | 878.5 | 5.57× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,027.0 | 902.5 | 5.57× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,825.0 | 865.5 | 5.57× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,443.0 | 438.0 | 5.58× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,628.5 | 471.0 | 5.58× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,132.5 | 919.5 | 5.58× faster |
| argmax | 3 elements | 914.3 | 163.7 | 5.59× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,405.5 | 430.5 | 5.59× faster |
| Output reuse: vecdot | 512 × 3, float64 | 4,687.2 | 838.2 | 5.59× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 40,762.0 | 7,287.0 | 5.59× faster |
| outer | 3 elements | 1,927.1 | 344.4 | 5.60× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,552.0 | 456.0 | 5.60× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,382.5 | 425.5 | 5.60× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 5,563.5 | 989.5 | 5.62× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 4,114.7 | 727.9 | 5.65× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 5,406.5 | 954.5 | 5.66× faster |
| Output reuse: sinh | 512 × 3, float64 | 21,056.3 | 3,712.2 | 5.67× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,683.0 | 472.0 | 5.68× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 2,317.5 | 407.0 | 5.69× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,691.5 | 472.5 | 5.70× faster |
| Output reuse: argmax | 512 × 3, float64 | 4,962.3 | 871.0 | 5.70× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,651.0 | 465.0 | 5.70× faster |
| Arguments: transpose axes | 8 × 3, float64 | 1,237.8 | 217.1 | 5.70× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,336.5 | 409.5 | 5.71× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 4,816.0 | 843.5 | 5.71× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,928.0 | 863.0 | 5.71× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,286.5 | 400.0 | 5.72× faster |
| array split | 3 elements | 5,303.5 | 927.1 | 5.72× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 6,772.0 | 1,181.0 | 5.73× faster |
| zeros like: dtype=int | 512 elements | 1,266.6 | 220.7 | 5.74× faster |
| zeros like: dtype=float | 512 elements | 1,268.1 | 220.6 | 5.75× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 5,873.6 | 1,019.1 | 5.76× faster |
| in-place left shift | 3 elements | 1,101.5 | 190.5 | 5.78× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,638.5 | 455.5 | 5.79× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,316.5 | 399.0 | 5.81× faster |
| Output reuse: fabs | 512 × 3, float64 | 2,408.3 | 414.5 | 5.81× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,798.5 | 825.5 | 5.81× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,408.5 | 413.0 | 5.83× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,452.5 | 420.5 | 5.83× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 5,322.5 | 912.0 | 5.84× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 4,785.0 | 819.5 | 5.84× faster |
| argmin | 3 elements | 893.4 | 152.9 | 5.84× faster |
| split | 3 elements | 5,981.5 | 1,022.8 | 5.85× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,646.0 | 452.0 | 5.85× faster |
| operator.matmul | 3 elements | 746.4 | 127.5 | 5.85× faster |
| Arguments: interp period | 8 elements | 9,476.9 | 1,618.2 | 5.86× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,381.0 | 406.0 | 5.86× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,648.0 | 451.0 | 5.87× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 6,752.5 | 1,149.5 | 5.87× faster |
| Output reuse: hypot | 512 × 3, float64 | 12,499.2 | 2,124.0 | 5.88× faster |
| argsort | 3 elements, non-monotonic | 1,208.9 | 205.4 | 5.89× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,294.5 | 389.5 | 5.89× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,604.0 | 441.5 | 5.90× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,429.0 | 410.5 | 5.92× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,331.5 | 394.0 | 5.92× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 3,937.0 | 664.5 | 5.92× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,617.0 | 441.0 | 5.93× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 4,892.0 | 822.5 | 5.95× faster |
| Arguments: prod dtype | 512 × 3, float64 | 9,459.2 | 1,583.2 | 5.97× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,682.5 | 447.0 | 6.00× faster |
| isclose | 1,024 elements | 16,881.0 | 2,811.9 | 6.00× faster |
| Output reuse: round | 8 × 3, float64 | 966.7 | 160.9 | 6.01× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,682.5 | 446.0 | 6.01× faster |
| Output reuse: take | 512 × 3, float64 | 3,513.3 | 582.5 | 6.03× faster |
| interp.periodic | 3 elements | 9,079.3 | 1,504.9 | 6.03× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 6,356.5 | 1,048.0 | 6.07× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,560.5 | 421.5 | 6.07× faster |
| inner | 3 elements | 728.7 | 119.7 | 6.09× faster |
| Arguments: sort descending | 512 × 3, float64 | 11,675.7 | 1,917.6 | 6.09× faster |
| sort | 1,024 elements, non-monotonic, repeated | 19,873.1 | 3,254.9 | 6.11× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 3,377.5 | 552.8 | 6.11× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,537.0 | 415.0 | 6.11× faster |
| Array method: all | 3 elements | 1,056.9 | 172.5 | 6.13× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 4,323.5 | 702.0 | 6.16× faster |
| hstack | 3 elements | 1,202.8 | 194.8 | 6.17× faster |
| in-place bitwise and | 3 elements | 891.5 | 143.5 | 6.21× faster |
| Output reuse: nansum | 512 × 3, float64 | 13,041.0 | 2,089.7 | 6.24× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 2,703.3 | 429.3 | 6.30× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,116.0 | 809.5 | 6.32× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 67,633.1 | 10,685.5 | 6.33× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 4,261.0 | 672.2 | 6.34× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 3,025.3 | 475.6 | 6.36× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 6,497.0 | 1,019.0 | 6.38× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 2,751.1 | 430.7 | 6.39× faster |
| Arguments: clip aliases | 8 × 3, float64 | 2,222.7 | 346.4 | 6.42× faster |
| 2D vector cross product | pre-existing rows | 447.7 | 69.5 | 6.44× faster |
| ptp | 3 elements | 2,051.8 | 317.5 | 6.46× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 8,726.5 | 1,349.5 | 6.47× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 2,134.3 | 329.2 | 6.48× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 4,845.5 | 747.0 | 6.49× faster |
| ones like | 3 elements | 1,059.3 | 163.0 | 6.50× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 8,589.5 | 1,321.5 | 6.50× faster |
| sum | 1,024 elements | 1,539.1 | 236.7 | 6.50× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 68,415.4 | 10,507.6 | 6.51× faster |
| Array method: mean | 3 elements | 2,003.4 | 305.8 | 6.55× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 8,665.0 | 1,320.0 | 6.56× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 8,606.5 | 1,310.0 | 6.57× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 4,029.0 | 613.0 | 6.57× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,746.4 | 265.5 | 6.58× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 8,731.0 | 1,307.0 | 6.68× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 8,531.5 | 1,275.0 | 6.69× faster |
| round | 3 elements | 886.8 | 132.3 | 6.70× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 8,583.5 | 1,280.5 | 6.70× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 2,092.5 | 311.5 | 6.72× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 8,873.0 | 1,320.0 | 6.72× faster |
| zeros like | 1,024 elements | 1,217.7 | 179.9 | 6.77× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 6,377.0 | 941.8 | 6.77× faster |
| Output reuse: logical and | 512 × 3, float64 | 3,574.6 | 526.8 | 6.79× faster |
| mod | 1,024 elements | 8,050.1 | 1,172.8 | 6.86× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 2,314.0 | 337.0 | 6.87× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,441.5 | 355.0 | 6.88× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 4,048.5 | 588.0 | 6.89× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 2,479.0 | 358.5 | 6.91× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 11,843.5 | 1,711.0 | 6.92× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 3,913.0 | 563.5 | 6.94× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 5,417.0 | 773.4 | 7.00× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 7,831.5 | 1,118.0 | 7.00× faster |
| Output reuse: logical xor | 8 × 3, float64 | 1,498.7 | 213.7 | 7.01× faster |
| cumsum | 3 elements | 1,291.6 | 183.9 | 7.02× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 7,176.5 | 1,021.5 | 7.03× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 6,996.0 | 995.0 | 7.03× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 17,671.0 | 2,512.0 | 7.03× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 7,720.0 | 1,094.5 | 7.05× faster |
| tile | 1,024 elements | 3,153.1 | 446.8 | 7.06× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 61,693.6 | 8,738.3 | 7.06× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 4,468.3 | 632.5 | 7.06× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,836.5 | 400.5 | 7.08× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 2,483.0 | 350.5 | 7.08× faster |
| Output reuse: sum | 8 × 3, float64 | 1,948.3 | 273.8 | 7.12× faster |
| Output reuse: ptp | 512 × 3, float64 | 36,829.6 | 5,162.9 | 7.13× faster |
| remainder | 1,024 elements | 8,429.5 | 1,174.6 | 7.18× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,358.5 | 326.5 | 7.22× faster |
| unique: return index, return counts, return inverse | 512 elements | 32,067.1 | 4,432.6 | 7.23× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 7,733.0 | 1,067.5 | 7.24× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 62,888.1 | 8,663.6 | 7.26× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 2,544.0 | 347.0 | 7.33× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,793.3 | 244.6 | 7.33× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,850.5 | 388.5 | 7.34× faster |
| Output reuse: logical and | 8 × 3, float64 | 1,593.7 | 217.2 | 7.34× faster |
| Arguments: unique options | 512 elements | 31,480.4 | 4,286.6 | 7.34× faster |
| ones | 3 elements | 792.7 | 107.9 | 7.35× faster |
| mean method: out | 8 × 4 × 3, float64 | 4,429.1 | 601.0 | 7.37× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,507.6 | 204.5 | 7.37× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,375.5 | 321.5 | 7.39× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 4,327.0 | 582.4 | 7.43× faster |
| dot | 3 elements | 518.9 | 69.7 | 7.44× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,367.5 | 316.0 | 7.49× faster |
| 2D vector dot product | pre-existing rows | 521.1 | 69.1 | 7.54× faster |
| 3D vector dot product | pre-existing rows | 519.6 | 68.9 | 7.54× faster |
| random.uniform | 3 elements | 1,706.0 | 225.4 | 7.57× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,530.0 | 334.0 | 7.57× faster |
| Output reuse: take | 8 × 3, float64 | 1,522.9 | 200.6 | 7.59× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 21,789.5 | 2,868.0 | 7.60× faster |
| diagflat | 32 elements | 4,244.6 | 558.3 | 7.60× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,612.5 | 342.5 | 7.63× faster |
| Arguments: argsort descending | 512 × 3, float64 | 12,418.5 | 1,618.8 | 7.67× faster |
| clip | 3 elements | 1,745.3 | 227.4 | 7.68× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,690.0 | 350.0 | 7.69× faster |
| Arguments: take clip | 8 × 3, float64 | 2,611.5 | 339.3 | 7.70× faster |
| Arguments: stack axis | 8 × 3, float64 | 5,931.9 | 764.5 | 7.76× faster |
| zeros like | 3 elements | 900.0 | 115.8 | 7.77× faster |
| in-place left shift | 1,024 elements | 3,064.0 | 394.0 | 7.78× faster |
| isneginf | 3 elements | 1,191.7 | 152.8 | 7.80× faster |
| indices | 2 × 2 | 2,431.2 | 310.8 | 7.82× faster |
| Output reuse: prod | 8 × 3, float64 | 1,885.0 | 240.4 | 7.84× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 27,916.0 | 3,543.8 | 7.88× faster |
| operator.divmod | 1,024 elements | 10,068.5 | 1,270.4 | 7.93× faster |
| Arguments: take wrap | 8 × 3, float64 | 2,742.7 | 344.4 | 7.96× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,282.0 | 286.5 | 7.97× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,452.0 | 307.5 | 7.97× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 3,190.0 | 397.5 | 8.03× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,055.0 | 380.0 | 8.04× faster |
| integer divmod | 1,024 elements, int64 | 10,029.8 | 1,243.1 | 8.07× faster |
| diagflat | 3 elements | 3,713.6 | 457.3 | 8.12× faster |
| Output reuse: logical or | 8 × 3, float64 | 1,571.9 | 192.6 | 8.16× faster |
| Output reuse: amax | 8 × 3, float64 | 2,155.5 | 264.1 | 8.16× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 4,782.2 | 585.6 | 8.17× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 15,584.5 | 1,899.5 | 8.20× faster |
| unique: return index | 8 elements | 4,581.3 | 558.0 | 8.21× faster |
| mean | 1,024 elements | 2,663.9 | 323.8 | 8.23× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,554.5 | 309.0 | 8.27× faster |
| nansum | 1,024 elements, finite/NaN | 7,253.1 | 876.3 | 8.28× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,334.5 | 282.0 | 8.28× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,530.0 | 304.5 | 8.31× faster |
| Output reuse: amin | 512 × 3, float64 | 18,974.4 | 2,277.5 | 8.33× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,341.0 | 280.5 | 8.35× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,313.0 | 277.0 | 8.35× faster |
| Output reuse: amin | 8 × 3, float64 | 2,215.5 | 265.3 | 8.35× faster |
| var | 1,024 elements | 11,053.1 | 1,317.7 | 8.39× faster |
| Output reuse: amax | 512 × 3, float64 | 18,982.2 | 2,256.1 | 8.41× faster |
| Output reuse: all | 8 × 3, float64 | 2,021.9 | 240.3 | 8.41× faster |
| Arguments: index memoryview | 8 × 3, float64 | 1,557.7 | 182.7 | 8.53× faster |
| linspace: dtype=int64 | 8 samples | 5,473.5 | 641.4 | 8.53× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,496.2 | 175.2 | 8.54× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,342.5 | 273.0 | 8.58× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,945.5 | 343.0 | 8.59× faster |
| Output reuse: isneginf | 8 × 3, float64 | 1,271.2 | 147.9 | 8.59× faster |
| prod | 3 elements | 1,322.4 | 153.3 | 8.63× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 15,191.5 | 1,752.0 | 8.67× faster |
| std | 1,024 elements | 11,801.5 | 1,359.2 | 8.68× faster |
| unique with inverse indices | 512 elements, int64, reversed | 29,639.5 | 3,412.0 | 8.69× faster |
| Output reuse: any | 8 × 3, float64 | 2,018.2 | 231.9 | 8.70× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,994.0 | 344.0 | 8.70× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,644.5 | 303.0 | 8.73× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 4,969.3 | 565.6 | 8.79× faster |
| 2D vector squared length | pre-existing rows | 558.4 | 63.5 | 8.79× faster |
| 3D vector squared length | pre-existing rows | 559.7 | 63.5 | 8.81× faster |
| linalg.det | 3 × 3 | 2,314.7 | 261.3 | 8.86× faster |
| squared length | 3 elements | 563.4 | 63.4 | 8.89× faster |
| cumprod | 3 elements | 1,230.8 | 138.1 | 8.91× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,850.0 | 318.5 | 8.95× faster |
| any | 3 elements | 1,916.8 | 214.1 | 8.95× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,286.0 | 255.0 | 8.96× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,448.5 | 272.0 | 9.00× faster |
| determinant | 3 × 3 | 2,374.7 | 263.0 | 9.03× faster |
| mean function: out | 8 × 4 × 3, float64 | 4,921.5 | 543.6 | 9.05× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,257.0 | 248.5 | 9.08× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 28,238.0 | 3,063.5 | 9.22× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 26,630.9 | 2,885.5 | 9.23× faster |
| linspace: dtype=bool | 8 samples | 5,115.9 | 553.6 | 9.24× faster |
| linspace: dtype=float64 | 8 samples | 4,788.2 | 517.3 | 9.26× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 20,965.7 | 2,252.3 | 9.31× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 4,832.8 | 519.1 | 9.31× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,606.0 | 277.5 | 9.39× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 20,201.0 | 2,149.4 | 9.40× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,307.5 | 245.5 | 9.40× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 2,998.6 | 318.8 | 9.41× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 20,322.5 | 2,157.0 | 9.42× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 27,327.5 | 2,890.5 | 9.45× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 5,823.3 | 614.3 | 9.48× faster |
| Output reuse: nanmin | 512 × 3, float64 | 19,938.0 | 2,088.3 | 9.55× faster |
| Arguments: sort descending | 8 × 3, float64 | 2,563.7 | 262.9 | 9.75× faster |
| Output reuse: all | 512 × 3, float64 | 8,617.3 | 882.1 | 9.77× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,333.0 | 236.5 | 9.86× faster |
| linspace: endpoint=False | 8 samples | 3,834.4 | 385.8 | 9.94× faster |
| Output reuse: prod | 512 × 3, float64 | 8,621.8 | 865.1 | 9.97× faster |
| isposinf | 3 elements | 1,535.6 | 153.7 | 9.99× faster |
| Output reuse: nanmax | 512 × 3, float64 | 19,937.4 | 1,966.2 | 10.14× faster |
| allclose | 1,024 elements | 19,144.1 | 1,883.1 | 10.17× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 9,176.4 | 900.9 | 10.19× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,819.5 | 176.9 | 10.29× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,984.0 | 189.3 | 10.48× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,614.5 | 151.1 | 10.68× faster |
| linspace: retstep=True | 8 samples | 4,401.7 | 411.3 | 10.70× faster |
| vector norm: ord=3, axis=0 | 8 elements | 3,761.4 | 351.1 | 10.71× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 3,786.1 | 349.0 | 10.85× faster |
| any | 1,024 elements | 2,350.2 | 214.8 | 10.94× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 15,233.0 | 1,380.0 | 11.04× faster |
| sum | 3 elements | 1,263.2 | 113.9 | 11.09× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 15,219.0 | 1,369.5 | 11.11× faster |
| unravel index | 1,024 elements | 15,463.5 | 1,386.8 | 11.15× faster |
| amax | 3 elements | 1,229.0 | 108.6 | 11.32× faster |
| amin | 3 elements | 1,241.7 | 109.3 | 11.36× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 2,190.1 | 192.1 | 11.40× faster |
| Output reuse: nanmax | 8 × 3, float64 | 3,068.3 | 267.6 | 11.47× faster |
| Output reuse: nanmin | 8 × 3, float64 | 3,046.6 | 265.7 | 11.47× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 17,539.6 | 1,497.0 | 11.72× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 13,007.5 | 1,092.0 | 11.91× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 6,591.3 | 552.9 | 11.92× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,632.5 | 384.5 | 12.05× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 12,863.0 | 1,047.5 | 12.28× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 12,487.0 | 1,012.0 | 12.34× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 3,160.8 | 255.2 | 12.39× faster |
| nansum | 3 elements, finite/NaN | 3,658.3 | 295.1 | 12.40× faster |
| mean | 3 elements | 2,284.1 | 183.7 | 12.43× faster |
| 3D vector length (norm) | pre-existing rows | 1,022.4 | 81.4 | 12.56× faster |
| linalg.norm | 3 elements | 1,020.4 | 81.2 | 12.57× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 12,874.5 | 1,022.5 | 12.59× faster |
| integer operator.remainder | 1,024 elements, int64 | 8,400.8 | 659.9 | 12.73× faster |
| 2D vector length (norm) | pre-existing rows | 1,027.6 | 80.6 | 12.75× faster |
| integer remainder | 1,024 elements, int64 | 8,446.1 | 655.3 | 12.89× faster |
| integer floor divide | 1,024 elements, int64 | 8,346.4 | 646.4 | 12.91× faster |
| argwhere | 3 elements | 1,906.5 | 147.4 | 12.93× faster |
| integer mod | 1,024 elements, int64 | 8,451.4 | 652.4 | 12.95× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 60,714.5 | 4,675.2 | 12.99× faster |
| operator.floordiv | 1,024 elements | 8,332.9 | 640.1 | 13.02× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 270,893.6 | 20,775.4 | 13.04× faster |
| unique with inverse indices | 512 elements, float64, reversed | 28,785.0 | 2,204.0 | 13.06× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 60,789.7 | 4,643.3 | 13.09× faster |
| squared distance | 3 elements | 959.2 | 72.9 | 13.16× faster |
| integer operator.matmul | 3 elements, int64 | 1,861.1 | 140.3 | 13.27× faster |
| tile | 3 elements | 2,565.9 | 193.0 | 13.29× faster |
| random.seed | seed value | 1,372.7 | 103.2 | 13.30× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 26,708.5 | 2,007.5 | 13.30× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 13,864.0 | 1,041.5 | 13.31× faster |
| Arguments: diff order axis | 8 × 3, float64 | 10,793.5 | 808.2 | 13.35× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 13,816.0 | 1,033.5 | 13.37× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,506.0 | 337.0 | 13.37× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 61,759.6 | 4,613.8 | 13.39× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 63,518.7 | 4,726.8 | 13.44× faster |
| roll | 1,024 elements | 6,778.5 | 502.9 | 13.48× faster |
| 2D vector squared distance | pre-existing rows | 961.4 | 71.1 | 13.52× faster |
| 3D vector distance | pre-existing rows | 1,490.9 | 110.1 | 13.54× faster |
| distance | 3 elements | 1,498.9 | 110.5 | 13.56× faster |
| 3D vector squared distance | pre-existing rows | 972.0 | 71.6 | 13.58× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 63,623.8 | 4,684.9 | 13.58× faster |
| 2D vector distance | pre-existing rows | 1,488.6 | 109.6 | 13.58× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 13,887.5 | 1,019.0 | 13.63× faster |
| unique: axis=0, return counts | 512 × 2 | 195,276.4 | 14,327.2 | 13.63× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 64,016.1 | 4,662.4 | 13.73× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 13,669.0 | 990.5 | 13.80× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 14,888.5 | 1,078.5 | 13.80× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 15,197.5 | 1,095.0 | 13.88× faster |
| Output reuse: any | 512 × 3, float64 | 7,778.1 | 560.0 | 13.89× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 64,146.3 | 4,596.8 | 13.95× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 63,058.3 | 4,503.1 | 14.00× faster |
| in-place bitwise or | 3 elements | 2,943.0 | 208.0 | 14.15× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 16,520.1 | 1,162.0 | 14.22× faster |
| all | 3 elements | 1,769.4 | 124.4 | 14.22× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 64,214.6 | 4,487.4 | 14.31× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 28,811.5 | 2,003.5 | 14.38× faster |
| unique: axis=0, return index | 512 × 2 | 205,169.9 | 14,128.0 | 14.52× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 4,873.5 | 335.0 | 14.55× faster |
| normalize | 3 elements | 1,714.4 | 117.5 | 14.59× faster |
| Output reuse: logical or | 512 × 3, float64 | 2,885.2 | 197.3 | 14.62× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 28,796.0 | 1,968.5 | 14.63× faster |
| linspace: array endpoints, axis=1 | 512 samples | 22,893.8 | 1,564.2 | 14.64× faster |
| vector norm: ord=0, axis=0 | 8 elements | 2,485.9 | 169.3 | 14.68× faster |
| Output reuse: mean | 8 × 3, float64 | 3,991.3 | 270.5 | 14.76× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 13,326.4 | 882.6 | 15.10× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 68,845.9 | 4,550.3 | 15.13× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,708.5 | 376.0 | 15.18× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 12,231.5 | 800.5 | 15.28× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 229,284.5 | 14,796.8 | 15.50× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 69,755.4 | 4,494.7 | 15.52× faster |
| 2D vector normalization | pre-existing rows | 1,795.7 | 115.4 | 15.56× faster |
| 3D vector normalization | pre-existing rows | 1,817.7 | 116.7 | 15.58× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 12,092.5 | 765.5 | 15.80× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 72,511.3 | 4,577.4 | 15.84× faster |
| linspace | 3 elements | 3,993.4 | 251.1 | 15.90× faster |
| random.randint | 3 elements | 4,394.3 | 276.0 | 15.92× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 12,279.5 | 757.5 | 16.21× faster |
| unique | 1,024 elements | 9,917.1 | 610.7 | 16.24× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 3,137.7 | 191.5 | 16.38× faster |
| roll | 3 elements | 6,159.6 | 370.8 | 16.61× faster |
| Output reuse: var | 8 × 3, float64 | 9,859.3 | 592.7 | 16.63× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 61,678.2 | 3,695.6 | 16.69× faster |
| mean method: out | 512 × 4 × 3, float64 | 61,773.3 | 3,691.5 | 16.73× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 12,034.5 | 718.5 | 16.75× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 3,798.0 | 226.5 | 16.77× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 3,927.0 | 232.0 | 16.93× faster |
| mean function: out | 512 × 4 × 3, float64 | 62,294.0 | 3,658.0 | 17.03× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 61,950.6 | 3,611.7 | 17.15× faster |
| Output reuse: std | 8 × 3, float64 | 10,413.5 | 600.3 | 17.35× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 13,063.0 | 744.5 | 17.55× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 13,110.5 | 738.0 | 17.76× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,645.0 | 315.5 | 17.89× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 4,852.1 | 271.1 | 17.90× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 4,142.0 | 230.0 | 18.01× faster |
| unique: return counts | 8 elements | 9,021.3 | 489.2 | 18.44× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 13,333.5 | 716.5 | 18.61× faster |
| Arguments: unique equal nan | 8 elements | 8,656.9 | 464.7 | 18.63× faster |
| Output reuse: nansum | 8 × 3, float64 | 4,975.8 | 263.4 | 18.89× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 13,629.5 | 720.5 | 18.92× faster |
| linspace: array endpoints, axis=1 | 8 samples | 14,905.2 | 782.7 | 19.04× faster |
| nanmax | 3 elements, finite/NaN | 2,611.9 | 135.6 | 19.26× faster |
| sum function: out | 512 × 4 × 3, float64 | 59,014.4 | 3,037.3 | 19.43× faster |
| nanmin | 3 elements, finite/NaN | 2,638.3 | 135.4 | 19.49× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 24,189.5 | 1,224.5 | 19.75× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 24,836.5 | 1,218.0 | 20.39× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 11,012.5 | 529.0 | 20.82× faster |
| Arguments: var correction | 8 × 3, float64 | 9,971.1 | 464.2 | 21.48× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 13,993.0 | 638.5 | 21.92× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 11,077.5 | 498.5 | 22.22× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 11,509.5 | 515.5 | 22.33× faster |
| unique: return index, return counts, return inverse | 8 elements | 18,377.8 | 801.8 | 22.92× faster |
| Array protocol: contains | 3 int64 elements | 1,580.9 | 68.0 | 23.25× faster |
| Arguments: unique options | 8 elements | 17,903.5 | 753.2 | 23.77× faster |
| Arguments: var dtype | 8 × 3, float64 | 9,970.9 | 418.5 | 23.83× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 11,538.5 | 483.0 | 23.89× faster |
| Arguments: std correction | 8 × 3, float64 | 10,446.2 | 431.7 | 24.20× faster |
| Arguments: std dtype | 8 × 3, float64 | 10,398.4 | 426.1 | 24.40× faster |
| in-place mod | 1,024 elements | 9,013.5 | 353.0 | 25.53× faster |
| unique with inverse indices | 8 elements, int64, reversed | 12,650.0 | 492.5 | 25.69× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 12,705.0 | 490.0 | 25.93× faster |
| unique | 3 elements | 7,186.0 | 273.9 | 26.24× faster |
| isclose | 3 elements | 13,339.5 | 505.8 | 26.37× faster |
| sum method: out | 512 × 4 × 3, float64 | 57,999.3 | 2,167.3 | 26.76× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 58,294.3 | 2,149.7 | 27.12× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 14,152.5 | 504.5 | 28.05× faster |
| unique with inverse indices | 8 elements, float64, reversed | 14,615.5 | 521.0 | 28.05× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 59,437.2 | 2,101.5 | 28.28× faster |
| allclose | 3 elements | 15,306.2 | 350.2 | 43.71× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 41,645.9 | 894.8 | 46.54× faster |
| unique: axis=0, return index | 8 × 2 | 32,472.9 | 669.3 | 48.52× faster |
| std | 3 elements | 9,992.2 | 204.4 | 48.89× faster |
| Arguments: var ddof | 8 × 3, float64 | 25,157.6 | 494.7 | 50.85× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 51,133.7 | 900.0 | 56.82× faster |
| Arguments: std ddof | 8 × 3, float64 | 27,269.2 | 471.9 | 57.79× faster |
| unique: axis=0, return counts | 8 × 2 | 38,850.4 | 665.4 | 58.39× faster |
| var | 3 elements | 9,456.2 | 160.0 | 59.10× faster |
| 3D vector cross product | pre-existing rows | 14,682.8 | 124.8 | 117.65× faster |
| cross | 3 elements | 14,742.3 | 125.2 | 117.75× faster |
| Array protocol: repr | 3 int64 elements | 19,183.1 | 101.7 | 188.62× faster |
| coplanar | 4 points | 20,640.7 | 67.7 | 304.88× faster |
| coplanar | 1,024 points | 1,081,876.2 | 1,707.6 | 633.57× faster |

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
