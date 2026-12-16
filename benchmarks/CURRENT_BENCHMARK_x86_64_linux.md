# nvarray full benchmark (x86_64, linux)

**2026-12-16 07:12 MST** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1992/1997**
Median nvarray vs NumPy: **3.21× faster** · Average nvarray vs NumPy: **5.19× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| 2D log2 finite-domain **NumPy wins** | 8 × 12, float64, contiguous | 1,035.5 | 1,140.5 | 1.10× slower |
| asarray **NumPy wins** | 1,024 elements | 82.1 | 86.8 | 1.06× slower |
| asarray **NumPy wins** | 3 elements | 82.5 | 86.4 | 1.05× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 83.5 | 87.0 | 1.04× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 84.0 | 86.8 | 1.03× slower |
| Array protocol: len | 3 int64 elements | 53.3 | 53.2 | 1.00× faster |
| Array protocol: len | 1,024 int64 elements | 53.3 | 53.2 | 1.00× faster |
| Array method: tobytes | 1,024 elements | 223.6 | 221.5 | 1.01× faster |
| Output reuse: power | 512 × 3, float64 | 25,122.1 | 24,874.7 | 1.01× faster |
| divmod | 1,024 elements | 10,324.6 | 10,100.1 | 1.02× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 62,893.9 | 60,217.5 | 1.04× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 71,278.7 | 67,884.6 | 1.05× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 139.0 | 131.0 | 1.06× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 22,670.4 | 21,337.9 | 1.06× faster |
| Array method: tolist | 1,024 elements | 13,825.5 | 12,845.2 | 1.08× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 2,732.9 | 2,486.3 | 1.10× faster |
| Array method: tolist | 3 elements | 127.2 | 114.3 | 1.11× faster |
| Arguments: asarray copy | 512 × 3, float64 | 136.4 | 122.1 | 1.12× faster |
| Arguments: asarray copy | 8 × 3, float64 | 136.8 | 121.5 | 1.13× faster |
| floor divide | 1,024 elements | 8,981.5 | 7,890.4 | 1.14× faster |
| Array protocol: reversed | 3 int64 elements | 287.4 | 250.7 | 1.15× faster |
| Array method: transpose | 3 elements | 237.6 | 207.2 | 1.15× faster |
| trunc | 3 elements | 372.5 | 323.5 | 1.15× faster |
| Array method: transpose | 1,024 elements | 238.0 | 206.3 | 1.15× faster |
| Arguments: array copy | 8 × 3, float64 | 141.1 | 121.6 | 1.16× faster |
| Array method: reshape | 1,024 elements | 213.2 | 183.5 | 1.16× faster |
| Arguments: array copy | 512 × 3, float64 | 140.2 | 120.6 | 1.16× faster |
| isnan | 1,024 elements | 564.6 | 478.8 | 1.18× faster |
| Array method: tolist.rows | 3 × 3 float64 | 175.5 | 146.4 | 1.20× faster |
| Array method: tobytes | 3 elements | 107.6 | 87.3 | 1.23× faster |
| Output reuse: sqrt | 512 × 3, float64 | 1,590.9 | 1,273.4 | 1.25× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 3,166.3 | 2,489.6 | 1.27× faster |
| Output reuse: degrees | 8 × 3, float64 | 404.8 | 317.0 | 1.28× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 58,300.2 | 45,556.2 | 1.28× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 65,082.8 | 50,834.9 | 1.28× faster |
| vector norm: ord=3, axis=0 | 512 elements | 12,670.2 | 9,878.2 | 1.28× faster |
| logical not | 1,024 elements | 1,079.5 | 837.5 | 1.29× faster |
| floor divide | 3 elements | 401.5 | 311.4 | 1.29× faster |
| square | 3 elements | 375.9 | 290.5 | 1.29× faster |
| Array method: reshape | 3 elements | 206.4 | 159.0 | 1.30× faster |
| Arguments: bincount weights | 512 elements | 1,062.3 | 798.8 | 1.33× faster |
| Output reuse: square | 8 × 3, float64 | 384.0 | 288.7 | 1.33× faster |
| Arguments: astype copy | 8 × 3, float64 | 157.7 | 118.5 | 1.33× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 944.0 | 703.5 | 1.34× faster |
| Arguments: astype copy | 512 × 3, float64 | 157.1 | 116.8 | 1.35× faster |
| true divide | 1,024 elements | 963.9 | 715.9 | 1.35× faster |
| integer minimum | 1,024 elements, int64 | 768.4 | 570.6 | 1.35× faster |
| Output reuse: ceil | 512 × 3, float64 | 765.4 | 566.1 | 1.35× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 12,731.9 | 9,416.0 | 1.35× faster |
| divide | 1,024 elements | 970.3 | 716.8 | 1.35× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 945.5 | 697.0 | 1.36× faster |
| Output reuse: trunc | 8 × 3, float64 | 386.7 | 284.3 | 1.36× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,623.0 | 1,187.5 | 1.37× faster |
| sqrt | 1,024 elements | 1,179.7 | 861.0 | 1.37× faster |
| Output reuse: floor | 512 × 3, float64 | 775.5 | 565.1 | 1.37× faster |
| isfinite | 1,024 elements | 599.2 | 434.9 | 1.38× faster |
| Array method: ravel | 3 elements | 137.6 | 99.4 | 1.38× faster |
| Output reuse: hypot | 512 × 3, float64 | 12,593.2 | 9,095.8 | 1.38× faster |
| Array method: ravel | 1,024 elements | 138.4 | 99.2 | 1.40× faster |
| integer maximum | 1,024 elements, int64 | 800.8 | 572.9 | 1.40× faster |
| Output reuse: isnan | 512 × 3, float64 | 630.6 | 449.7 | 1.40× faster |
| hypot | 1,024 elements | 9,109.0 | 6,495.4 | 1.40× faster |
| Output reuse: divide | 512 × 3, float64 | 1,473.3 | 1,045.8 | 1.41× faster |
| Output reuse: sinh | 8 × 3, float64 | 709.7 | 499.2 | 1.42× faster |
| Arguments: stack axis | 512 × 3, float64 | 5,473.6 | 3,810.7 | 1.44× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 1,120.5 | 780.0 | 1.44× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,396.0 | 970.0 | 1.44× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,279.5 | 879.5 | 1.45× faster |
| Output reuse: cos | 8 × 3, float64 | 533.0 | 365.1 | 1.46× faster |
| Array method: all | 1,024 elements | 1,349.1 | 923.0 | 1.46× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 683.0 | 1.46× faster |
| sqrt out | 512 elements | 776.4 | 526.4 | 1.47× faster |
| Output reuse: arccos | 8 × 3, float64 | 545.1 | 369.4 | 1.48× faster |
| Output reuse: add | 512 × 3, float64 | 1,004.8 | 680.0 | 1.48× faster |
| float64 | scalar 3 | 135.6 | 91.5 | 1.48× faster |
| ceil | 1,024 elements | 632.2 | 424.9 | 1.49× faster |
| concatenate | 1,024 elements | 1,004.3 | 671.9 | 1.49× faster |
| Output reuse: tan | 8 × 3, float64 | 546.0 | 364.8 | 1.50× faster |
| floor | 1,024 elements | 632.4 | 422.4 | 1.50× faster |
| float64 | scalar 1,024 | 135.5 | 90.4 | 1.50× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 853.5 | 566.4 | 1.51× faster |
| iterable | 1,024 elements | 128.8 | 84.3 | 1.53× faster |
| Output reuse: isinf | 512 × 3, float64 | 661.6 | 431.1 | 1.53× faster |
| Output reuse: sin | 8 × 3, float64 | 542.9 | 352.1 | 1.54× faster |
| integer divide | 1,024 elements, int64 | 2,395.6 | 1,552.2 | 1.54× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 1,838.0 | 1,187.0 | 1.55× faster |
| Output reuse: power | 8 × 3, float64 | 1,062.4 | 683.0 | 1.56× faster |
| normalize | 1,024 elements | 2,657.8 | 1,704.2 | 1.56× faster |
| iterable | 3 elements | 130.8 | 83.7 | 1.56× faster |
| integer subtract | 1,024 elements, int64 | 705.3 | 451.2 | 1.56× faster |
| Output reuse: divmod | 8 × 3, float64 | 1,384.8 | 885.2 | 1.56× faster |
| less equal | 1,024 elements | 538.9 | 343.9 | 1.57× faster |
| Arguments: stack dtype | 512 × 3, float64 | 3,915.3 | 2,498.1 | 1.57× faster |
| integer true divide | 1,024 elements, int64 | 2,433.1 | 1,552.2 | 1.57× faster |
| abs | 1,024 elements | 606.2 | 384.5 | 1.58× faster |
| subtract | 1,024 elements | 831.7 | 526.2 | 1.58× faster |
| Output reuse: isfinite | 512 × 3, float64 | 684.1 | 432.2 | 1.58× faster |
| Output reuse: floor divide | 8 × 3, float64 | 872.0 | 550.5 | 1.58× faster |
| equal | 1,024 elements | 546.9 | 343.9 | 1.59× faster |
| indices | 32 × 32 | 3,220.1 | 2,020.0 | 1.59× faster |
| in-place floor divide | 1,024 elements | 2,034.0 | 1,269.5 | 1.60× faster |
| Arguments: empty like shape | 8 × 3, float64 | 393.9 | 244.5 | 1.61× faster |
| Output reuse: log | 8 × 3, float64 | 507.1 | 313.0 | 1.62× faster |
| absolute | 1,024 elements | 624.9 | 384.1 | 1.63× faster |
| Output reuse: negative | 512 × 3, float64 | 678.0 | 416.0 | 1.63× faster |
| isinf | 1,024 elements | 602.9 | 367.7 | 1.64× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 1,270.1 | 773.5 | 1.64× faster |
| Output reuse: exp | 8 × 3, float64 | 501.8 | 304.4 | 1.65× faster |
| log | 1,024 elements | 6,069.0 | 3,678.5 | 1.65× faster |
| Output reuse: abs | 512 × 3, float64 | 775.1 | 469.5 | 1.65× faster |
| in-place power | 1,024 elements | 774.0 | 468.5 | 1.65× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,139.0 | 1,892.0 | 1.66× faster |
| integer operator.true divide | 1,024 elements, int64 | 2,555.1 | 1,538.6 | 1.66× faster |
| zeros | 3 elements | 178.4 | 107.0 | 1.67× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 897.5 | 538.0 | 1.67× faster |
| add | 3 elements | 378.3 | 226.4 | 1.67× faster |
| empty | 3 elements | 175.3 | 104.4 | 1.68× faster |
| Array protocol: unpickle | 1,024 int64 elements | 3,488.9 | 2,074.1 | 1.68× faster |
| Arguments: astype dtype | 512 × 3, float64 | 1,094.5 | 650.2 | 1.68× faster |
| Output reuse: log | 512 × 3, float64 | 8,827.6 | 5,243.4 | 1.68× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 17,195.5 | 10,209.5 | 1.68× faster |
| nvarray | 3 elements | 177.9 | 105.0 | 1.69× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 905.5 | 533.0 | 1.70× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,167.5 | 1,863.0 | 1.70× faster |
| integer operator.subtract | 1,024 elements, int64 | 764.7 | 448.9 | 1.70× faster |
| vector norm: ord=2, axis=0 | 512 elements | 2,299.6 | 1,348.4 | 1.71× faster |
| ndim | 3 elements | 180.7 | 105.8 | 1.71× faster |
| Output reuse: invert | 512 × 3, int64 | 704.5 | 410.6 | 1.72× faster |
| less | 1,024 elements | 548.9 | 319.6 | 1.72× faster |
| Output reuse: right shift | 512 × 3, int64 | 1,265.0 | 736.3 | 1.72× faster |
| greater | 1,024 elements | 547.1 | 318.4 | 1.72× faster |
| integer operator.negative | 1,024 elements, int64 | 579.5 | 336.7 | 1.72× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,595.5 | 925.5 | 1.72× faster |
| not equal | 1,024 elements | 545.4 | 315.4 | 1.73× faster |
| integer negative | 1,024 elements, int64 | 572.5 | 331.0 | 1.73× faster |
| exp | 1,024 elements | 6,005.4 | 3,470.1 | 1.73× faster |
| Array method: astype | 1,024 elements | 817.3 | 470.8 | 1.74× faster |
| Arguments: round decimals | 8 × 3, float64 | 2,253.1 | 1,294.6 | 1.74× faster |
| ndim | 1,024 elements | 183.4 | 105.3 | 1.74× faster |
| trunc | 1,024 elements | 652.2 | 374.3 | 1.74× faster |
| Output reuse: remainder | 8 × 3, float64 | 862.0 | 494.5 | 1.74× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,326.5 | 1,899.5 | 1.75× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 977.5 | 556.5 | 1.76× faster |
| Output reuse: subtract | 512 × 3, float64 | 999.6 | 568.9 | 1.76× faster |
| Output reuse: trunc | 512 × 3, float64 | 778.0 | 442.4 | 1.76× faster |
| Output reuse: exp | 512 × 3, float64 | 8,636.5 | 4,909.6 | 1.76× faster |
| greater equal | 1,024 elements | 550.4 | 312.4 | 1.76× faster |
| column stack | 1,024 elements | 2,600.3 | 1,472.6 | 1.77× faster |
| zeros | 1,024 elements | 332.7 | 188.3 | 1.77× faster |
| multiply | 3 elements | 378.5 | 213.9 | 1.77× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 16,946.5 | 9,567.5 | 1.77× faster |
| empty like | 3 elements | 282.7 | 159.2 | 1.78× faster |
| signbit | 1,024 elements | 542.2 | 304.3 | 1.78× faster |
| Output reuse: signbit | 512 × 3, float64 | 600.2 | 335.4 | 1.79× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,874.5 | 2,722.5 | 1.79× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 5,015.5 | 2,797.5 | 1.79× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 1,623.0 | 904.5 | 1.79× faster |
| Output reuse: clip | 512 × 3, float64 | 2,586.3 | 1,439.9 | 1.80× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 2,300.0 | 1,279.5 | 1.80× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 1,145.9 | 637.4 | 1.80× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,461.0 | 812.0 | 1.80× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 5,008.0 | 2,781.5 | 1.80× faster |
| fromiter | 3 elements | 528.9 | 293.7 | 1.80× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,505.5 | 834.5 | 1.80× faster |
| Output reuse: arctan | 8 × 3, float64 | 510.2 | 282.8 | 1.80× faster |
| nvarray | 1,024 elements | 304.4 | 168.1 | 1.81× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,514.5 | 836.0 | 1.81× faster |
| Output reuse: multiply | 512 × 3, float64 | 1,007.4 | 555.7 | 1.81× faster |
| size | 3 elements | 221.5 | 122.1 | 1.81× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 1,390.8 | 762.6 | 1.82× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 2,190.0 | 1,200.5 | 1.82× faster |
| random.rand | 1,024 elements | 6,160.6 | 3,376.9 | 1.82× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 1,689.0 | 922.5 | 1.83× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 966.0 | 527.5 | 1.83× faster |
| Array method: max | 1,024 elements | 732.5 | 399.8 | 1.83× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,443.0 | 787.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 5,078.0 | 2,769.0 | 1.83× faster |
| Arguments: take clip | 512 × 3, float64 | 2,531.9 | 1,379.3 | 1.84× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 4,781.5 | 2,602.5 | 1.84× faster |
| subtract | 3 elements | 377.8 | 205.4 | 1.84× faster |
| empty | 1,024 elements | 226.0 | 122.8 | 1.84× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,818.0 | 2,615.5 | 1.84× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,906.5 | 2,662.5 | 1.84× faster |
| Array method: min | 1,024 elements | 758.4 | 411.2 | 1.84× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 1,020.0 | 553.0 | 1.84× faster |
| fabs | 3 elements | 366.4 | 198.3 | 1.85× faster |
| arcsinh | 3 elements | 403.0 | 218.0 | 1.85× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 387.9 | 209.8 | 1.85× faster |
| Array protocol: unpickle | 3 int64 elements | 2,967.8 | 1,604.2 | 1.85× faster |
| Output reuse: log2 | 8 × 3, float64 | 535.1 | 288.1 | 1.86× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,590.5 | 856.0 | 1.86× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 17,417.5 | 9,362.0 | 1.86× faster |
| size | 1,024 elements | 227.5 | 122.1 | 1.86× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,333.0 | 714.5 | 1.87× faster |
| sinh | 3 elements | 402.3 | 215.4 | 1.87× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,492.0 | 798.5 | 1.87× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 1,060.0 | 566.0 | 1.87× faster |
| Output reuse: log1p | 8 × 3, float64 | 565.5 | 300.7 | 1.88× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 25,200.0 | 13,392.4 | 1.88× faster |
| rint | 1,024 elements | 622.2 | 330.6 | 1.88× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,284.0 | 682.0 | 1.88× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 25,315.2 | 13,437.7 | 1.88× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 4,019.5 | 2,126.5 | 1.89× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 3,822.5 | 2,021.5 | 1.89× faster |
| Output reuse: arcsin | 8 × 3, float64 | 542.3 | 286.5 | 1.89× faster |
| Arguments: bincount weights | 8 elements | 537.2 | 283.7 | 1.89× faster |
| 2D vector addition | pre-existing rows | 407.2 | 215.0 | 1.89× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,728.5 | 910.5 | 1.90× faster |
| 3D vector addition | pre-existing rows | 411.0 | 216.1 | 1.90× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 3,838.5 | 2,015.5 | 1.90× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 26,142.2 | 13,724.8 | 1.90× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,563.0 | 819.0 | 1.91× faster |
| frombuffer.writable | 1,024 elements | 242.0 | 126.8 | 1.91× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,567.0 | 821.0 | 1.91× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,327.0 | 695.0 | 1.91× faster |
| Arguments: fromiter count | 8 Python integers | 739.0 | 386.9 | 1.91× faster |
| Array method: copy | 3 elements | 251.6 | 131.7 | 1.91× faster |
| array | 3 elements | 357.5 | 187.1 | 1.91× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 3,152.0 | 1,647.5 | 1.91× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,447.0 | 756.0 | 1.91× faster |
| frombuffer.writable | 3 elements | 244.7 | 127.8 | 1.91× faster |
| bincount | 3 elements | 375.2 | 195.7 | 1.92× faster |
| sin out | 8 elements | 425.4 | 221.6 | 1.92× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 782.2 | 407.2 | 1.92× faster |
| integer multiply | 1,024 elements, int64 | 721.9 | 374.6 | 1.93× faster |
| squeeze | 1 × 16 × 64 | 288.0 | 149.3 | 1.93× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 9,425.0 | 4,885.0 | 1.93× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,502.0 | 778.0 | 1.93× faster |
| log1p | 3 elements | 380.8 | 197.0 | 1.93× faster |
| integer add | 1,024 elements, int64 | 722.7 | 373.5 | 1.93× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,358.0 | 700.0 | 1.94× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,523.5 | 783.5 | 1.94× faster |
| rint | 3 elements | 364.0 | 186.9 | 1.95× faster |
| Output reuse: expm1 | 8 × 3, float64 | 547.9 | 281.3 | 1.95× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,346.0 | 691.0 | 1.95× faster |
| expm1 | 3 elements | 377.5 | 193.7 | 1.95× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 2,335.7 | 1,195.0 | 1.95× faster |
| log10 | 3 elements | 384.4 | 196.6 | 1.96× faster |
| logical xor | 3 elements | 378.6 | 193.6 | 1.96× faster |
| integer operator.add | 1,024 elements, int64 | 769.6 | 393.3 | 1.96× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,482.0 | 757.0 | 1.96× faster |
| Array method: flatten | 3 elements | 256.4 | 130.9 | 1.96× faster |
| fmin | 1,024 elements | 730.8 | 372.8 | 1.96× faster |
| searchsorted | 1,024 elements | 13,692.5 | 6,979.0 | 1.96× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 396.0 | 201.5 | 1.97× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,934.0 | 1,492.0 | 1.97× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,258.0 | 639.5 | 1.97× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,552.0 | 788.5 | 1.97× faster |
| Output reuse: rint | 512 × 3, float64 | 757.8 | 384.1 | 1.97× faster |
| Array protocol: pickle | 1,024 int64 elements | 4,790.9 | 2,427.8 | 1.97× faster |
| arctan | 3 elements | 375.6 | 190.3 | 1.97× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,937.5 | 1,486.0 | 1.98× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,397.5 | 706.5 | 1.98× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 9,558.0 | 4,831.0 | 1.98× faster |
| 3D vector component-wise multiplication | pre-existing rows | 407.7 | 205.9 | 1.98× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,508.0 | 761.5 | 1.98× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,605.5 | 810.5 | 1.98× faster |
| log | 3 elements | 374.0 | 188.7 | 1.98× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,520.0 | 2,784.5 | 1.98× faster |
| Arguments: empty like shape | 512 × 3, float64 | 489.0 | 246.6 | 1.98× faster |
| empty like | 1,024 elements | 314.2 | 158.2 | 1.99× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,443.0 | 726.5 | 1.99× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 540.4 | 271.7 | 1.99× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 2,322.5 | 1,165.5 | 1.99× faster |
| integer less | 1,024 elements, int64 | 657.9 | 329.5 | 2.00× faster |
| Output reuse: concatenate | 8 × 3, float64 | 763.3 | 381.4 | 2.00× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,090.5 | 2,043.0 | 2.00× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,528.0 | 2,760.0 | 2.00× faster |
| logical or | 3 elements | 385.6 | 192.4 | 2.00× faster |
| take | 1,024 elements | 2,258.8 | 1,126.7 | 2.00× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,953.5 | 1,472.5 | 2.01× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 1,011.9 | 503.7 | 2.01× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,145.5 | 2,062.0 | 2.01× faster |
| integer add | 3 elements, int64 | 374.3 | 185.8 | 2.01× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 21,405.0 | 10,623.5 | 2.01× faster |
| integer less equal | 1,024 elements, int64 | 662.5 | 328.8 | 2.01× faster |
| integer greater | 1,024 elements, int64 | 663.0 | 329.0 | 2.02× faster |
| 2D vector component-wise multiplication | pre-existing rows | 407.9 | 202.3 | 2.02× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,158.0 | 573.5 | 2.02× faster |
| integer greater equal | 1,024 elements, int64 | 663.1 | 327.5 | 2.02× faster |
| interp.periodic | 1,024 elements | 37,984.1 | 18,750.5 | 2.03× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,514.0 | 1,734.5 | 2.03× faster |
| arctan2 | 3 elements | 412.5 | 203.2 | 2.03× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 3,131.5 | 1,542.5 | 2.03× faster |
| log2 | 3 elements | 382.4 | 188.2 | 2.03× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,834.5 | 901.0 | 2.04× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 5,272.5 | 2,589.5 | 2.04× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,942.0 | 1,442.5 | 2.04× faster |
| exp | 3 elements | 374.5 | 183.5 | 2.04× faster |
| Arguments: tobytes order | 512 × 3, float64 | 964.0 | 472.2 | 2.04× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 1,438.1 | 704.4 | 2.04× faster |
| negative | 1,024 elements | 612.5 | 300.0 | 2.04× faster |
| arcsin | 3 elements | 378.3 | 184.9 | 2.05× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,853.4 | 905.0 | 2.05× faster |
| Output reuse: log10 | 8 × 3, float64 | 592.3 | 289.2 | 2.05× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,411.0 | 688.0 | 2.05× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 446.3 | 217.6 | 2.05× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,185.5 | 578.0 | 2.05× faster |
| divide | 3 elements | 365.4 | 178.1 | 2.05× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,470.5 | 1,691.5 | 2.05× faster |
| Output reuse: greater equal | 512 × 3, float64 | 827.8 | 402.8 | 2.06× faster |
| true divide | 3 elements | 365.8 | 177.9 | 2.06× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 22,971.5 | 11,158.5 | 2.06× faster |
| operator.divmod | 3 elements | 996.7 | 483.9 | 2.06× faster |
| Output reuse: radians | 8 × 3, float64 | 399.0 | 193.6 | 2.06× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 523.1 | 253.5 | 2.06× faster |
| radians | 3 elements | 335.7 | 162.2 | 2.07× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 1,428.7 | 689.0 | 2.07× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 449.2 | 216.3 | 2.08× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,037.5 | 1,461.0 | 2.08× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,745.0 | 839.0 | 2.08× faster |
| cumprod | 1,024 elements | 5,280.7 | 2,536.8 | 2.08× faster |
| fmax | 1,024 elements | 731.0 | 350.7 | 2.08× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,285.0 | 1,574.5 | 2.09× faster |
| signbit | 3 elements | 365.8 | 175.1 | 2.09× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,132.0 | 1,497.0 | 2.09× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 408.0 | 195.0 | 2.09× faster |
| fmin.different | 1,024 elements | 700.7 | 334.5 | 2.09× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 5,365.0 | 2,560.0 | 2.10× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 424.5 | 202.5 | 2.10× faster |
| deg2rad | 3 elements | 338.8 | 161.5 | 2.10× faster |
| integer multiply | 3 elements, int64 | 378.5 | 180.2 | 2.10× faster |
| 3D vector subtraction | pre-existing rows | 415.8 | 197.8 | 2.10× faster |
| Output reuse: greater | 512 × 3, float64 | 845.7 | 402.3 | 2.10× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,267.0 | 602.5 | 2.10× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 2,116.5 | 1,005.5 | 2.10× faster |
| integer operator.less | 1,024 elements, int64 | 694.8 | 328.8 | 2.11× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 5,499.0 | 2,600.5 | 2.11× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 4,047.5 | 1,912.5 | 2.12× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 399.0 | 188.5 | 2.12× faster |
| integer divmod | 3 elements, int64 | 964.1 | 455.2 | 2.12× faster |
| Array method: astype | 3 elements | 317.2 | 149.7 | 2.12× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 23,074.5 | 10,875.0 | 2.12× faster |
| integer operator.greater | 1,024 elements, int64 | 693.2 | 326.7 | 2.12× faster |
| 2D vector subtraction | pre-existing rows | 416.7 | 196.3 | 2.12× faster |
| integer mod | 3 elements, int64 | 398.5 | 187.7 | 2.12× faster |
| integer remainder | 3 elements, int64 | 398.8 | 187.8 | 2.12× faster |
| Arguments: astype dtype | 8 × 3, float64 | 360.2 | 169.5 | 2.13× faster |
| copy | 3 elements | 432.5 | 203.1 | 2.13× faster |
| frombuffer | 3 elements | 252.7 | 118.6 | 2.13× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,033.3 | 483.4 | 2.14× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,153.0 | 1,474.0 | 2.14× faster |
| Arguments: argsort descending | 512 × 3, float64 | 12,570.2 | 5,866.3 | 2.14× faster |
| bitwise not | 1,024 elements | 568.9 | 265.4 | 2.14× faster |
| pow | 1,024 elements | 16,742.5 | 7,808.2 | 2.14× faster |
| power | 1,024 elements | 16,735.6 | 7,803.9 | 2.14× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 21,932.5 | 10,224.5 | 2.15× faster |
| integer operator.greater equal | 1,024 elements, int64 | 697.5 | 325.0 | 2.15× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 9,191.0 | 4,282.0 | 2.15× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,290.5 | 1,532.5 | 2.15× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,480.5 | 689.5 | 2.15× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,067.5 | 1,428.0 | 2.15× faster |
| isnan | 3 elements | 379.6 | 176.7 | 2.15× faster |
| integer operator.less equal | 1,024 elements, int64 | 698.0 | 324.7 | 2.15× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 3,349.5 | 1,558.0 | 2.15× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 3,998.4 | 1,853.6 | 2.16× faster |
| integer equal | 1,024 elements, int64 | 588.7 | 272.7 | 2.16× faster |
| Arguments: transpose axes | 512 × 3, float64 | 470.1 | 217.3 | 2.16× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,217.5 | 562.5 | 2.16× faster |
| frombuffer | 1,024 elements | 257.4 | 118.9 | 2.16× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,962.5 | 1,368.0 | 2.17× faster |
| integer subtract | 3 elements, int64 | 373.5 | 172.3 | 2.17× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 9,518.5 | 4,386.5 | 2.17× faster |
| Arguments: transpose axes | 8 × 3, float64 | 471.2 | 216.9 | 2.17× faster |
| Array method: copy | 1,024 elements | 445.9 | 205.2 | 2.17× faster |
| rad2deg | 3 elements | 335.2 | 154.1 | 2.18× faster |
| where(condition): 1d | 8 elements | 381.5 | 175.0 | 2.18× faster |
| right shift | 3 elements | 373.2 | 171.1 | 2.18× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,251.0 | 573.5 | 2.18× faster |
| isinf | 3 elements | 378.3 | 173.4 | 2.18× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 50,214.0 | 22,996.5 | 2.18× faster |
| invert | 1,024 elements | 577.5 | 264.4 | 2.18× faster |
| degrees | 3 elements | 338.0 | 154.7 | 2.18× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,847.5 | 1,302.5 | 2.19× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,313.0 | 600.0 | 2.19× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 3,889.5 | 1,776.0 | 2.19× faster |
| Output reuse: concatenate | 512 × 3, float64 | 5,384.2 | 2,455.8 | 2.19× faster |
| isfinite | 3 elements | 378.7 | 172.7 | 2.19× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 3,360.5 | 1,532.5 | 2.19× faster |
| Output reuse: divide | 8 × 3, float64 | 663.8 | 302.3 | 2.20× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,164.5 | 529.0 | 2.20× faster |
| integer floor divide | 3 elements, int64 | 395.3 | 179.5 | 2.20× faster |
| arcsinh | 1,024 elements | 17,017.3 | 7,722.8 | 2.20× faster |
| concatenate | 3 elements | 586.6 | 266.0 | 2.21× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,203.5 | 545.5 | 2.21× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,247.0 | 565.0 | 2.21× faster |
| bitwise invert | 1,024 elements | 583.2 | 264.1 | 2.21× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 4,259.5 | 1,927.0 | 2.21× faster |
| integer operator.invert | 1,024 elements, int64 | 579.8 | 262.2 | 2.21× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 674.5 | 305.0 | 2.21× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,217.0 | 550.0 | 2.21× faster |
| argmax | 1,024 elements | 1,122.6 | 507.2 | 2.21× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 3,717.5 | 1,678.5 | 2.21× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 22,754.0 | 10,263.0 | 2.22× faster |
| integer power | 3 elements, int64 | 376.9 | 169.8 | 2.22× faster |
| integer pow | 3 elements, int64 | 375.3 | 169.0 | 2.22× faster |
| Array method: flatten | 1,024 elements | 442.7 | 199.3 | 2.22× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 50,515.5 | 22,734.5 | 2.22× faster |
| random.uniform | 1,024 elements | 7,775.0 | 3,489.3 | 2.23× faster |
| left shift | 3 elements | 377.7 | 169.3 | 2.23× faster |
| transpose | 1 × 3 | 368.2 | 164.8 | 2.23× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,229.5 | 1,890.5 | 2.24× faster |
| where(condition): 1d | 512 elements | 1,486.8 | 663.9 | 2.24× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 951.0 | 424.5 | 2.24× faster |
| where | 1,024 elements | 1,726.1 | 769.5 | 2.24× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,206.5 | 536.0 | 2.25× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,240.5 | 550.5 | 2.25× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,122.5 | 1,385.0 | 2.25× faster |
| Arguments: sort descending | 512 × 3, float64 | 12,018.0 | 5,328.0 | 2.26× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,471.5 | 652.0 | 2.26× faster |
| hypot | 3 elements | 384.5 | 170.3 | 2.26× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,422.5 | 1,514.5 | 2.26× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,252.5 | 554.0 | 2.26× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 21,291.0 | 9,415.5 | 2.26× faster |
| Output reuse: add | 8 × 3, float64 | 677.3 | 299.5 | 2.26× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 849.0 | 375.0 | 2.26× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,329.5 | 1,906.5 | 2.27× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 895.0 | 394.0 | 2.27× faster |
| floor | 3 elements | 346.6 | 152.5 | 2.27× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 617.4 | 271.4 | 2.27× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 671.0 | 294.0 | 2.28× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 422.5 | 185.0 | 2.28× faster |
| bitwise and | 3 elements | 371.4 | 162.6 | 2.28× faster |
| integer not equal | 1,024 elements, int64 | 620.0 | 271.2 | 2.29× faster |
| ceil | 3 elements | 347.4 | 151.7 | 2.29× faster |
| Output reuse: square | 512 × 3, float64 | 775.5 | 338.6 | 2.29× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 4,599.5 | 2,008.0 | 2.29× faster |
| bitwise or | 3 elements | 372.9 | 162.7 | 2.29× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 880.5 | 384.0 | 2.29× faster |
| Array protocol: pickle | 3 int64 elements | 4,208.2 | 1,833.3 | 2.30× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,285.5 | 560.0 | 2.30× faster |
| tan | 3 elements | 349.2 | 152.1 | 2.30× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,778.0 | 1,209.0 | 2.30× faster |
| bitwise xor | 3 elements | 372.6 | 162.0 | 2.30× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,824.0 | 1,662.0 | 2.30× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 673.5 | 292.5 | 2.30× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 21,307.5 | 9,248.5 | 2.30× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,281.5 | 556.0 | 2.30× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 4,577.5 | 1,983.0 | 2.31× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,294.5 | 559.5 | 2.31× faster |
| integer operator.remainder | 3 elements, int64 | 417.7 | 180.4 | 2.32× faster |
| integer abs | 1,024 elements, int64 | 624.5 | 269.4 | 2.32× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,623.0 | 700.0 | 2.32× faster |
| Output reuse: equal | 512 × 3, float64 | 834.0 | 359.7 | 2.32× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 660.0 | 284.5 | 2.32× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 927.0 | 399.5 | 2.32× faster |
| integer absolute | 1,024 elements, int64 | 624.6 | 269.0 | 2.32× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,850.5 | 1,227.0 | 2.32× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 858.0 | 368.5 | 2.33× faster |
| integer operator.add | 3 elements, int64 | 403.3 | 173.1 | 2.33× faster |
| integer operator.multiply | 1,024 elements, int64 | 855.6 | 367.0 | 2.33× faster |
| sqrt out | 8 elements | 377.4 | 161.8 | 2.33× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,296.0 | 555.5 | 2.33× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,284.5 | 550.5 | 2.33× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 26,516.1 | 11,339.1 | 2.34× faster |
| 3D vector component-wise division | pre-existing rows | 393.2 | 168.1 | 2.34× faster |
| Arguments: interp period | 512 elements | 17,230.4 | 7,356.8 | 2.34× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,303.5 | 556.5 | 2.34× faster |
| copysign | 3 elements | 398.8 | 170.2 | 2.34× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,960.0 | 836.0 | 2.34× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,001.0 | 1,704.5 | 2.35× faster |
| Output reuse: less equal | 512 × 3, float64 | 841.6 | 358.2 | 2.35× faster |
| Output reuse: multiply | 8 × 3, float64 | 680.6 | 289.6 | 2.35× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,324.5 | 563.5 | 2.35× faster |
| integer operator.equal | 1,024 elements, int64 | 632.7 | 269.0 | 2.35× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 891.5 | 379.0 | 2.35× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,381.0 | 587.0 | 2.35× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 952.0 | 404.6 | 2.35× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,298.0 | 551.5 | 2.35× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,327.5 | 1,413.0 | 2.35× faster |
| reshape | 1,024 elements | 648.2 | 275.2 | 2.36× faster |
| Output reuse: not equal | 512 × 3, float64 | 843.0 | 357.9 | 2.36× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 22,853.5 | 9,702.0 | 2.36× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,931.0 | 819.5 | 2.36× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,231.0 | 1,795.5 | 2.36× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 3,444.0 | 1,460.0 | 2.36× faster |
| Output reuse: logical not | 8 × 3, float64 | 406.1 | 172.1 | 2.36× faster |
| Output reuse: subtract | 8 × 3, float64 | 691.9 | 292.7 | 2.36× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 656.5 | 277.5 | 2.37× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,342.0 | 567.0 | 2.37× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,926.5 | 813.0 | 2.37× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,299.5 | 548.0 | 2.37× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,463.5 | 1,881.5 | 2.37× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,928.5 | 1,233.0 | 2.38× faster |
| vstack | 1,024 elements | 2,319.3 | 975.8 | 2.38× faster |
| integer operator.multiply | 3 elements, int64 | 407.9 | 171.6 | 2.38× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 12,579.5 | 5,291.5 | 2.38× faster |
| copysign | 1,024 elements | 1,248.8 | 525.3 | 2.38× faster |
| Output reuse: less | 512 × 3, float64 | 854.6 | 359.4 | 2.38× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,401.0 | 589.0 | 2.38× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 5,197.0 | 2,184.4 | 2.38× faster |
| cos | 3 elements | 352.7 | 148.2 | 2.38× faster |
| transpose | 16 × 64 | 367.8 | 154.0 | 2.39× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 910.5 | 381.0 | 2.39× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,889.0 | 2,040.5 | 2.40× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 3,879.0 | 1,618.0 | 2.40× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 681.2 | 284.1 | 2.40× faster |
| diff | 1,024 elements | 2,139.7 | 891.9 | 2.40× faster |
| atleast 1d | 3 elements | 245.1 | 102.1 | 2.40× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 17,915.5 | 7,461.0 | 2.40× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,500.0 | 624.5 | 2.40× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,337.5 | 556.5 | 2.40× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,283.5 | 534.0 | 2.40× faster |
| sin | 3 elements | 349.6 | 145.4 | 2.40× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 19,637.5 | 8,158.0 | 2.41× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,129.5 | 1,715.0 | 2.41× faster |
| Arguments: take wrap | 512 × 3, float64 | 3,315.9 | 1,376.6 | 2.41× faster |
| Output reuse: sign | 8 × 3, float64 | 412.4 | 171.1 | 2.41× faster |
| bitwise and | 1,024 elements | 690.5 | 286.3 | 2.41× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,140.5 | 1,716.5 | 2.41× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,307.5 | 1,371.0 | 2.41× faster |
| nonzero | 3 elements | 509.6 | 211.1 | 2.41× faster |
| 2D vector component-wise division | pre-existing rows | 393.9 | 163.1 | 2.42× faster |
| atleast 1d | 1,024 elements | 245.9 | 101.8 | 2.42× faster |
| Output reuse: vecdot | 8 × 3, float64 | 908.3 | 375.8 | 2.42× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 900.5 | 372.5 | 2.42× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 3,374.0 | 1,395.5 | 2.42× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 442.5 | 183.0 | 2.42× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,881.0 | 2,016.0 | 2.42× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,299.0 | 536.5 | 2.42× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,964.5 | 1,223.5 | 2.42× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 872.0 | 359.0 | 2.43× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,276.5 | 525.5 | 2.43× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 17,921.0 | 7,375.5 | 2.43× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 3,786.0 | 1,557.5 | 2.43× faster |
| logical and | 3 elements | 382.1 | 156.8 | 2.44× faster |
| arccos | 3 elements | 345.0 | 141.3 | 2.44× faster |
| all | 1,024 elements | 2,138.0 | 875.3 | 2.44× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,106.5 | 453.0 | 2.44× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 3,358.8 | 1,374.7 | 2.44× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,891.0 | 1,183.0 | 2.44× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 19,894.5 | 8,136.5 | 2.45× faster |
| in-place right shift | 1,024 elements | 1,318.0 | 539.0 | 2.45× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 1,294.0 | 528.5 | 2.45× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,146.0 | 1,691.0 | 2.45× faster |
| right shift | 1,024 elements | 764.7 | 311.8 | 2.45× faster |
| shape | 1,024 elements | 204.8 | 83.5 | 2.45× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,172.0 | 1,293.0 | 2.45× faster |
| add | 1,024 elements | 778.7 | 317.4 | 2.45× faster |
| integer operator.not equal | 1,024 elements, int64 | 652.6 | 266.0 | 2.45× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 2,515.0 | 1,023.6 | 2.46× faster |
| atleast 2d | 1,024 elements | 476.2 | 193.8 | 2.46× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 696.5 | 283.3 | 2.46× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,305.5 | 531.0 | 2.46× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,371.0 | 557.0 | 2.46× faster |
| operator.right shift | 3 elements | 399.7 | 162.2 | 2.46× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,264.5 | 513.0 | 2.46× faster |
| divmod | 3 elements | 959.6 | 389.1 | 2.47× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,266.5 | 513.0 | 2.47× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 19,007.5 | 7,696.0 | 2.47× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,362.0 | 551.0 | 2.47× faster |
| Output reuse: rint | 8 × 3, float64 | 378.7 | 153.2 | 2.47× faster |
| atleast 2d | 3 elements | 479.4 | 193.7 | 2.47× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 1,865.5 | 753.5 | 2.48× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 5,587.5 | 2,256.5 | 2.48× faster |
| integer equal | 3 elements, int64 | 373.0 | 150.6 | 2.48× faster |
| shape | 3 elements | 205.6 | 83.0 | 2.48× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,490.0 | 601.5 | 2.48× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 19,475.0 | 7,849.0 | 2.48× faster |
| bitwise or | 1,024 elements | 709.5 | 285.7 | 2.48× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,854.0 | 746.4 | 2.48× faster |
| integer operator.subtract | 3 elements, int64 | 410.1 | 165.1 | 2.48× faster |
| isscalar | 3 elements | 680.5 | 273.9 | 2.48× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 1,525.5 | 613.5 | 2.49× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,730.0 | 2,304.0 | 2.49× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 4,442.0 | 1,786.0 | 2.49× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,353.0 | 543.5 | 2.49× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,337.0 | 537.0 | 2.49× faster |
| bitwise xor | 1,024 elements | 707.2 | 283.9 | 2.49× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 5,613.5 | 2,252.0 | 2.49× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 690.5 | 277.0 | 2.49× faster |
| Output reuse: floor | 8 × 3, float64 | 387.5 | 155.4 | 2.49× faster |
| copy | 1,024 elements | 681.2 | 273.1 | 2.49× faster |
| logical and | 1,024 elements | 1,602.9 | 642.4 | 2.50× faster |
| invert | 3 elements | 338.1 | 135.5 | 2.50× faster |
| isscalar | 1,024 elements | 680.8 | 272.8 | 2.50× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 26,111.0 | 10,451.5 | 2.50× faster |
| integer not equal | 3 elements, int64 | 375.5 | 150.3 | 2.50× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,066.5 | 1,226.0 | 2.50× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 8,291.0 | 3,314.0 | 2.50× faster |
| arctan | 1,024 elements | 6,260.0 | 2,501.9 | 2.50× faster |
| unravel index | 3 elements | 792.4 | 316.6 | 2.50× faster |
| bitwise invert | 3 elements | 338.1 | 135.0 | 2.50× faster |
| integer less equal | 3 elements, int64 | 374.8 | 149.6 | 2.51× faster |
| integer operator.absolute | 1,024 elements, int64 | 653.4 | 260.6 | 2.51× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 19,354.0 | 7,718.0 | 2.51× faster |
| unique: return counts | 512 elements | 12,905.1 | 5,141.6 | 2.51× faster |
| bitwise not | 3 elements | 338.1 | 134.7 | 2.51× faster |
| Output reuse: sqrt | 8 × 3, float64 | 378.3 | 150.7 | 2.51× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 5,009.5 | 1,995.5 | 2.51× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 26,208.5 | 10,439.5 | 2.51× faster |
| integer less | 3 elements, int64 | 376.8 | 150.0 | 2.51× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,929.5 | 1,166.0 | 2.51× faster |
| pow | 3 elements | 423.0 | 168.2 | 2.51× faster |
| arcsin | 1,024 elements | 6,189.4 | 2,457.9 | 2.52× faster |
| power | 3 elements | 422.2 | 167.6 | 2.52× faster |
| integer operator.power | 3 elements, int64 | 399.9 | 158.7 | 2.52× faster |
| logical not | 3 elements | 348.1 | 138.1 | 2.52× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 831.1 | 329.5 | 2.52× faster |
| diagonal | 32 × 32 | 615.7 | 243.8 | 2.53× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 4,513.0 | 1,787.0 | 2.53× faster |
| operator.floordiv | 3 elements | 438.5 | 173.6 | 2.53× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 5,035.5 | 1,993.5 | 2.53× faster |
| Output reuse: left shift | 512 × 3, int64 | 1,158.6 | 458.5 | 2.53× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,978.0 | 1,573.5 | 2.53× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 21,116.5 | 8,348.5 | 2.53× faster |
| integer positive | 3 elements, int64 | 338.0 | 133.6 | 2.53× faster |
| log1p | 1,024 elements | 8,356.5 | 3,301.3 | 2.53× faster |
| integer greater equal | 3 elements, int64 | 376.6 | 148.7 | 2.53× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,039.5 | 1,199.0 | 2.54× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,071.5 | 1,605.0 | 2.54× faster |
| Arguments: stack dtype | 8 × 3, float64 | 2,210.7 | 871.3 | 2.54× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 912.5 | 359.5 | 2.54× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 3,489.0 | 1,374.5 | 2.54× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 1,333.0 | 525.0 | 2.54× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,332.5 | 524.5 | 2.54× faster |
| fmax | 3 elements | 426.9 | 168.0 | 2.54× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 8,597.0 | 3,381.5 | 2.54× faster |
| fmin | 3 elements | 428.0 | 168.3 | 2.54× faster |
| not equal | 3 elements | 386.4 | 151.9 | 2.54× faster |
| Output reuse: arctan | 512 × 3, float64 | 8,883.4 | 3,490.7 | 2.54× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,183.5 | 465.0 | 2.55× faster |
| operator.left shift | 3 elements | 406.9 | 159.8 | 2.55× faster |
| result type | 1,024 elements | 184.1 | 72.3 | 2.55× faster |
| Output reuse: ceil | 8 × 3, float64 | 394.5 | 154.8 | 2.55× faster |
| result type | 3 elements | 184.1 | 72.2 | 2.55× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,409.5 | 1,337.0 | 2.55× faster |
| matmul | 1,024 elements | 847.9 | 332.3 | 2.55× faster |
| square | 1,024 elements | 655.3 | 256.7 | 2.55× faster |
| round.decimals | 3 elements | 2,263.9 | 886.4 | 2.55× faster |
| greater | 3 elements | 388.3 | 152.0 | 2.55× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1,247.0 | 488.0 | 2.56× faster |
| integer greater | 3 elements, int64 | 387.2 | 151.4 | 2.56× faster |
| array equal | 1,024 elements | 1,549.4 | 605.8 | 2.56× faster |
| diagonal | 1 × 3 | 624.7 | 244.2 | 2.56× faster |
| less equal | 3 elements | 387.2 | 151.3 | 2.56× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,136.5 | 444.0 | 2.56× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 20,094.5 | 7,848.5 | 2.56× faster |
| Output reuse: signbit | 8 × 3, float64 | 378.5 | 147.7 | 2.56× faster |
| sign | 3 elements | 350.0 | 136.4 | 2.57× faster |
| positive | 3 elements | 342.9 | 133.6 | 2.57× faster |
| Output reuse: invert | 8 × 3, int64 | 375.1 | 146.1 | 2.57× faster |
| Arguments: tobytes order | 8 × 3, float64 | 399.1 | 155.4 | 2.57× faster |
| integer maximum | 3 elements, int64 | 383.3 | 149.2 | 2.57× faster |
| operator.xor | 1,024 elements | 708.3 | 275.7 | 2.57× faster |
| less | 3 elements | 388.5 | 151.2 | 2.57× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,319.0 | 513.0 | 2.57× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,343.5 | 522.5 | 2.57× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 3,870.0 | 1,505.0 | 2.57× faster |
| around.decimals | 3 elements | 2,275.9 | 885.0 | 2.57× faster |
| squared distance | 1,024 elements | 1,838.9 | 714.9 | 2.57× faster |
| interp.unordered | 3 elements | 806.4 | 313.4 | 2.57× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,426.0 | 2,108.5 | 2.57× faster |
| integer minimum | 3 elements, int64 | 383.0 | 148.8 | 2.57× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,342.5 | 521.5 | 2.57× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 17,534.5 | 6,809.5 | 2.58× faster |
| Arguments: round decimals | 512 × 3, float64 | 3,905.1 | 1,516.5 | 2.58× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 18,001.0 | 6,987.5 | 2.58× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 917.5 | 356.0 | 2.58× faster |
| greater equal | 3 elements | 387.9 | 150.5 | 2.58× faster |
| equal | 3 elements | 389.3 | 151.0 | 2.58× faster |
| Arguments: diff order axis | 512 × 3, float64 | 9,634.3 | 3,729.7 | 2.58× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,531.0 | 2,140.0 | 2.58× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,975.0 | 1,537.0 | 2.59× faster |
| minimum | 3 elements | 389.5 | 150.6 | 2.59× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,047.0 | 1,177.5 | 2.59× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 1,165.0 | 450.0 | 2.59× faster |
| integer absolute | 3 elements, int64 | 340.8 | 131.5 | 2.59× faster |
| integer operator.bitwise or | 3 elements, int64 | 402.8 | 155.4 | 2.59× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 26,108.0 | 10,072.0 | 2.59× faster |
| operator.xor | 3 elements | 404.5 | 155.9 | 2.59× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 2,423.0 | 932.7 | 2.60× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 696.5 | 268.0 | 2.60× faster |
| where(condition): 2d | 8 × 2 | 691.6 | 266.1 | 2.60× faster |
| integer operator.bitwise and | 3 elements, int64 | 403.4 | 155.2 | 2.60× faster |
| log2 | 1,024 elements | 7,442.1 | 2,861.6 | 2.60× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,377.5 | 529.5 | 2.60× faster |
| Output reuse: isnan | 8 × 3, float64 | 393.1 | 151.0 | 2.60× faster |
| maximum | 3 elements | 389.6 | 149.6 | 2.60× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 20,200.5 | 7,756.5 | 2.60× faster |
| integer abs | 3 elements, int64 | 340.4 | 130.7 | 2.60× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 18,967.5 | 7,264.0 | 2.61× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,047.0 | 1,549.5 | 2.61× faster |
| flip | 1,024 elements | 422.2 | 161.5 | 2.61× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,390.5 | 2,060.5 | 2.62× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 2,240.0 | 855.0 | 2.62× faster |
| squeeze | 1 × 3 | 282.7 | 107.9 | 2.62× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,350.5 | 2,039.5 | 2.62× faster |
| frombuffer.offset | 1,024 elements | 482.5 | 183.9 | 2.62× faster |
| operator.right shift | 1,024 elements | 804.5 | 306.6 | 2.62× faster |
| integer negative | 3 elements, int64 | 360.5 | 137.3 | 2.63× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 26,453.0 | 10,071.5 | 2.63× faster |
| interp | 3 elements | 801.8 | 305.2 | 2.63× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,287.5 | 490.0 | 2.63× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,254.5 | 1,238.0 | 2.63× faster |
| reshape | 3 elements | 667.9 | 254.0 | 2.63× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,151.0 | 1,196.5 | 2.63× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 16,913.5 | 6,421.0 | 2.63× faster |
| Output reuse: negative | 8 × 3, float64 | 399.5 | 151.6 | 2.64× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,373.5 | 2,039.0 | 2.64× faster |
| Output reuse: positive | 8 × 3, float64 | 387.4 | 146.8 | 2.64× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 25,383.0 | 9,613.5 | 2.64× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,166.0 | 1,199.0 | 2.64× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 19,101.5 | 7,233.0 | 2.64× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 401.2 | 151.9 | 2.64× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 24,952.0 | 9,430.5 | 2.65× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 16,947.0 | 6,395.5 | 2.65× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,495.5 | 2,451.0 | 2.65× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 20,292.0 | 7,655.5 | 2.65× faster |
| logical xor | 1,024 elements | 1,606.5 | 605.5 | 2.65× faster |
| Output reuse: abs | 8 × 3, float64 | 390.1 | 147.0 | 2.65× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 18,609.5 | 7,009.5 | 2.65× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 1,063.0 | 400.0 | 2.66× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,306.0 | 1,242.0 | 2.66× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 26,061.5 | 9,781.0 | 2.66× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,400.0 | 524.5 | 2.67× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,292.5 | 1,232.5 | 2.67× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,472.0 | 551.0 | 2.67× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 4,010.0 | 1,501.0 | 2.67× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,390.0 | 520.0 | 2.67× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,281.0 | 479.0 | 2.67× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 18,803.5 | 7,029.0 | 2.68× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 18,097.5 | 6,749.0 | 2.68× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,341.0 | 500.0 | 2.68× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 1,158.0 | 431.5 | 2.68× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 19,701.0 | 7,336.5 | 2.69× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,935.5 | 1,836.0 | 2.69× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,447.0 | 2,025.5 | 2.69× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,168.0 | 1,921.5 | 2.69× faster |
| Output reuse: arcsin | 512 × 3, float64 | 9,261.4 | 3,439.9 | 2.69× faster |
| frombuffer.offset | 3 elements | 497.1 | 184.4 | 2.70× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 16,829.0 | 6,241.5 | 2.70× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,412.0 | 1,265.0 | 2.70× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,118.0 | 414.0 | 2.70× faster |
| maximum | 1,024 elements | 701.7 | 259.7 | 2.70× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 24,271.0 | 8,975.0 | 2.70× faster |
| Output reuse: isfinite | 8 × 3, float64 | 401.8 | 148.5 | 2.71× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 25,510.0 | 9,415.5 | 2.71× faster |
| remainder | 3 elements | 398.1 | 146.9 | 2.71× faster |
| integer operator.less | 3 elements, int64 | 404.0 | 149.0 | 2.71× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 4,710.0 | 1,737.0 | 2.71× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 19,612.5 | 7,228.5 | 2.71× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 19,133.5 | 7,050.0 | 2.71× faster |
| mod | 3 elements | 398.4 | 146.6 | 2.72× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,047.5 | 1,121.0 | 2.72× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 13,495.0 | 4,963.5 | 2.72× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 16,990.0 | 6,244.5 | 2.72× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 26,667.0 | 9,798.0 | 2.72× faster |
| flip | 3 elements | 422.7 | 155.3 | 2.72× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,302.5 | 478.5 | 2.72× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,359.0 | 499.0 | 2.72× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,433.0 | 526.0 | 2.72× faster |
| Output reuse: fabs | 8 × 3, float64 | 398.3 | 146.2 | 2.72× faster |
| Output reuse: log2 | 512 × 3, float64 | 10,833.7 | 3,973.2 | 2.73× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 4,274.0 | 1,565.0 | 2.73× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 19,588.5 | 7,171.0 | 2.73× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,266.5 | 463.5 | 2.73× faster |
| integer operator.equal | 3 elements, int64 | 403.7 | 147.6 | 2.74× faster |
| Output reuse: isinf | 8 × 3, float64 | 394.3 | 144.1 | 2.74× faster |
| array equiv | 1,024 elements | 1,870.6 | 683.3 | 2.74× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 3,858.5 | 1,408.5 | 2.74× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,365.5 | 2,323.0 | 2.74× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 25,974.5 | 9,476.5 | 2.74× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 4,438.5 | 1,616.5 | 2.75× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,135.5 | 413.5 | 2.75× faster |
| sqrt | 3 elements | 335.6 | 122.2 | 2.75× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,276.0 | 1,192.5 | 2.75× faster |
| Output reuse: log1p | 512 × 3, float64 | 12,843.1 | 4,674.3 | 2.75× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 687.5 | 250.0 | 2.75× faster |
| linspace: dtype=float64 | 512 samples | 5,422.9 | 1,971.4 | 2.75× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,120.0 | 407.0 | 2.75× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,346.5 | 2,306.0 | 2.75× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 1,429.0 | 519.0 | 2.75× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,324.5 | 1,567.0 | 2.76× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,257.5 | 455.5 | 2.76× faster |
| diag | 3 elements | 974.5 | 352.9 | 2.76× faster |
| minimum | 1,024 elements | 736.2 | 266.4 | 2.76× faster |
| multiply | 1,024 elements | 812.0 | 293.5 | 2.77× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,815.5 | 1,379.0 | 2.77× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,254.5 | 453.0 | 2.77× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 741.0 | 267.5 | 2.77× faster |
| integer operator.invert | 3 elements, int64 | 357.9 | 129.0 | 2.77× faster |
| arccos | 1,024 elements | 6,352.6 | 2,289.0 | 2.78× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,573.0 | 566.5 | 2.78× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 3,853.0 | 1,385.5 | 2.78× faster |
| fliplr | 3 elements | 345.4 | 124.1 | 2.78× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,143.5 | 410.5 | 2.79× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,106.0 | 397.0 | 2.79× faster |
| column stack | 3 elements | 1,597.7 | 573.4 | 2.79× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,254.0 | 450.0 | 2.79× faster |
| count nonzero | 3 elements | 274.5 | 98.5 | 2.79× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 19,099.5 | 6,848.5 | 2.79× faster |
| integer operator.less equal | 3 elements, int64 | 404.9 | 145.0 | 2.79× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,519.5 | 2,334.0 | 2.79× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,337.5 | 1,552.5 | 2.79× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 23,542.5 | 8,426.0 | 2.79× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,242.0 | 444.0 | 2.80× faster |
| integer operator.not equal | 3 elements, int64 | 404.2 | 144.4 | 2.80× faster |
| abs | 3 elements | 351.6 | 125.6 | 2.80× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,339.5 | 478.5 | 2.80× faster |
| integer operator.greater | 3 elements, int64 | 404.1 | 144.2 | 2.80× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 4,731.0 | 1,687.5 | 2.80× faster |
| integer operator.greater equal | 3 elements, int64 | 404.3 | 144.2 | 2.80× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,128.0 | 402.0 | 2.81× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,389.0 | 1,563.5 | 2.81× faster |
| fliplr | 1,024 elements | 349.7 | 124.4 | 2.81× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,604.0 | 1,282.0 | 2.81× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 4,520.5 | 1,608.0 | 2.81× faster |
| dot | 1,024 elements | 665.0 | 236.4 | 2.81× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 4,581.5 | 1,628.0 | 2.81× faster |
| 2D vector absolute value | pre-existing rows | 351.3 | 124.8 | 2.81× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,364.5 | 484.5 | 2.82× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,537.0 | 545.5 | 2.82× faster |
| vector norm: ord=0, axis=0 | 512 elements | 3,263.9 | 1,158.0 | 2.82× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,350.0 | 1,543.0 | 2.82× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 732.0 | 259.5 | 2.82× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,465.0 | 519.0 | 2.82× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,354.0 | 479.5 | 2.82× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 25,372.0 | 8,969.0 | 2.83× faster |
| Output reuse: hypot | 8 × 3, float64 | 844.9 | 298.5 | 2.83× faster |
| integer operator.positive | 3 elements, int64 | 356.4 | 125.9 | 2.83× faster |
| Output reuse: isneginf | 512 × 3, float64 | 2,127.0 | 750.7 | 2.83× faster |
| absolute | 3 elements | 351.7 | 123.9 | 2.84× faster |
| variable-count repeat | 512 elements, float64, reversed | 15,487.5 | 5,438.5 | 2.85× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 13,495.5 | 4,735.0 | 2.85× faster |
| negative | 3 elements | 352.3 | 123.6 | 2.85× faster |
| linspace: dtype=bool | 512 samples | 6,141.2 | 2,154.3 | 2.85× faster |
| variable-count repeat | 512 elements, float64, contiguous | 14,861.0 | 5,208.5 | 2.85× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,147.5 | 402.0 | 2.85× faster |
| variable-count repeat | 512 elements, int64, reversed | 15,584.0 | 5,459.0 | 2.85× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,495.5 | 1,574.5 | 2.86× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 4,413.0 | 1,545.5 | 2.86× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,404.0 | 491.5 | 2.86× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,097.0 | 384.0 | 2.86× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,377.0 | 1,182.0 | 2.86× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 24,519.0 | 8,582.0 | 2.86× faster |
| 3D vector absolute value | pre-existing rows | 352.6 | 123.4 | 2.86× faster |
| arange | 3 elements | 379.8 | 132.9 | 2.86× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,136.0 | 397.5 | 2.86× faster |
| left shift | 1,024 elements | 725.7 | 253.9 | 2.86× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 2,005.5 | 701.5 | 2.86× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 717.0 | 250.5 | 2.86× faster |
| around.decimals | 1,024 elements | 3,556.6 | 1,242.4 | 2.86× faster |
| vecdot | 1,024 elements | 781.3 | 272.6 | 2.87× faster |
| variable-count repeat | 512 elements, int64, contiguous | 15,006.0 | 5,227.5 | 2.87× faster |
| round.decimals | 1,024 elements | 3,581.6 | 1,247.0 | 2.87× faster |
| sort | 3 elements, non-monotonic | 813.0 | 282.9 | 2.87× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,263.5 | 439.0 | 2.88× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 1,125.5 | 390.5 | 2.88× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,461.5 | 507.0 | 2.88× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,345.0 | 466.5 | 2.88× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,233.0 | 1,467.0 | 2.89× faster |
| linspace: dtype=int64 | 512 samples | 6,736.0 | 2,333.2 | 2.89× faster |
| integer operator.absolute | 3 elements, int64 | 359.2 | 124.3 | 2.89× faster |
| Output reuse: arccos | 512 × 3, float64 | 9,573.3 | 3,312.5 | 2.89× faster |
| Arguments: index range | 512 × 3, float64 | 26,845.2 | 9,275.0 | 2.89× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 4,384.0 | 1,514.5 | 2.89× faster |
| integer true divide | 3 elements, int64 | 835.8 | 288.7 | 2.90× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 3,489.5 | 1,205.0 | 2.90× faster |
| 2D vector unary plus | pre-existing rows | 362.7 | 125.2 | 2.90× faster |
| 3D vector unary plus | pre-existing rows | 362.5 | 125.1 | 2.90× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,351.0 | 464.5 | 2.91× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 4,476.5 | 1,539.0 | 2.91× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,410.0 | 484.5 | 2.91× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,453.5 | 499.0 | 2.91× faster |
| inner | 1,024 elements | 816.7 | 280.3 | 2.91× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,466.5 | 1,532.5 | 2.91× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,546.5 | 1,216.5 | 2.92× faster |
| arange | 1,024 elements | 692.8 | 237.4 | 2.92× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 8,506.0 | 2,909.0 | 2.92× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,446.0 | 494.5 | 2.92× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 741.5 | 253.5 | 2.93× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,699.0 | 1,264.5 | 2.93× faster |
| operator.matmul | 1,024 elements | 870.0 | 297.2 | 2.93× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 1,111.5 | 379.5 | 2.93× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,427.5 | 1,511.0 | 2.93× faster |
| ones | 1,024 elements | 1,124.4 | 383.7 | 2.93× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,230.5 | 1,102.0 | 2.93× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,540.5 | 1,207.5 | 2.93× faster |
| integer operator.negative | 3 elements, int64 | 377.5 | 128.7 | 2.93× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,141.0 | 1,070.5 | 2.93× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 24,205.5 | 8,236.5 | 2.94× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,631.0 | 1,575.0 | 2.94× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,661.5 | 1,245.0 | 2.94× faster |
| random.rand | 3 elements | 515.8 | 175.3 | 2.94× faster |
| array equiv | 3 elements | 1,470.1 | 499.5 | 2.94× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 1,781.0 | 604.0 | 2.95× faster |
| distance | 1,024 elements | 2,311.2 | 783.7 | 2.95× faster |
| vstack | 3 elements | 1,802.7 | 611.0 | 2.95× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,254.0 | 425.0 | 2.95× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,138.0 | 385.5 | 2.95× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,127.0 | 381.5 | 2.95× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,298.5 | 439.5 | 2.95× faster |
| sign | 1,024 elements | 1,203.5 | 406.4 | 2.96× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 17,865.0 | 6,032.0 | 2.96× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,593.5 | 1,887.0 | 2.96× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,607.5 | 1,552.0 | 2.97× faster |
| fmin.different | 3 elements | 389.7 | 131.2 | 2.97× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 24,718.0 | 8,321.0 | 2.97× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,642.0 | 1,562.5 | 2.97× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,735.0 | 1,593.5 | 2.97× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,704.0 | 1,919.0 | 2.97× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,963.7 | 660.1 | 2.97× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,360.0 | 457.0 | 2.98× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 1,140.5 | 383.0 | 2.98× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 1,252.1 | 420.4 | 2.98× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,130.0 | 379.0 | 2.98× faster |
| flatnonzero | 3 elements | 900.6 | 302.0 | 2.98× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,796.0 | 1,272.5 | 2.98× faster |
| argmin | 1,024 elements | 1,142.9 | 383.1 | 2.98× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 3,708.0 | 1,242.5 | 2.98× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,731.5 | 1,920.0 | 2.99× faster |
| Arguments: stack axis | 8 × 3, float64 | 2,283.9 | 764.6 | 2.99× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 3,692.0 | 1,236.0 | 2.99× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 597.1 | 199.6 | 2.99× faster |
| linspace: retstep=True | 512 samples | 5,061.7 | 1,691.4 | 2.99× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,836.0 | 1,279.0 | 3.00× faster |
| integer positive | 1,024 elements, int64 | 608.3 | 202.7 | 3.00× faster |
| random.randint | 1,024 elements | 11,615.7 | 3,870.2 | 3.00× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,290.0 | 1,428.0 | 3.00× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 17,957.0 | 5,977.0 | 3.00× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 23,895.0 | 7,942.0 | 3.01× faster |
| Arguments: reshape copy | 8 × 3, float64 | 1,096.8 | 364.2 | 3.01× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,321.5 | 438.5 | 3.01× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,254.0 | 416.0 | 3.01× faster |
| array equal | 3 elements | 1,205.6 | 399.9 | 3.01× faster |
| integer divide | 3 elements, int64 | 870.7 | 288.8 | 3.01× faster |
| ptp | 1,024 elements | 2,400.9 | 796.0 | 3.02× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 788.0 | 261.0 | 3.02× faster |
| isneginf | 1,024 elements | 1,740.9 | 576.5 | 3.02× faster |
| diff | 3 elements | 1,669.8 | 552.1 | 3.02× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 8,322.0 | 2,748.0 | 3.03× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 773.5 | 255.0 | 3.03× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 3,654.0 | 1,203.0 | 3.04× faster |
| bool | scalar 3 | 256.2 | 84.2 | 3.04× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 24,002.5 | 7,876.5 | 3.05× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,428.0 | 468.5 | 3.05× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,434.5 | 470.5 | 3.05× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 4,030.5 | 1,320.5 | 3.05× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,846.0 | 1,260.0 | 3.05× faster |
| Output reuse: sign | 512 × 3, float64 | 1,722.7 | 563.6 | 3.06× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,809.0 | 2,227.5 | 3.06× faster |
| Output reuse: divmod | 512 × 3, float64 | 14,907.0 | 4,873.3 | 3.06× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 3,650.0 | 1,193.0 | 3.06× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,688.0 | 1,531.0 | 3.06× faster |
| Array protocol: reversed | 1,024 int64 elements | 26,442.3 | 8,633.4 | 3.06× faster |
| diag | 32 elements | 1,371.1 | 447.3 | 3.07× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,805.5 | 1,240.5 | 3.07× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,282.5 | 418.0 | 3.07× faster |
| bool | scalar 1,024 | 255.4 | 83.2 | 3.07× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 769.5 | 250.5 | 3.07× faster |
| Arguments: unique equal nan | 512 elements | 11,724.8 | 3,816.2 | 3.07× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,352.0 | 440.0 | 3.07× faster |
| Output reuse: floor divide | 512 × 3, float64 | 13,654.3 | 4,442.9 | 3.07× faster |
| expm1 | 1,024 elements | 7,477.7 | 2,433.0 | 3.07× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 369.8 | 120.3 | 3.07× faster |
| nanmin | 1,024 elements, finite/NaN | 2,740.8 | 891.6 | 3.07× faster |
| broadcast arrays | 3 elements | 1,086.4 | 353.3 | 3.08× faster |
| Array method: sum | 1,024 elements | 749.5 | 243.7 | 3.08× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 21,668.0 | 7,009.5 | 3.09× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,630.0 | 2,143.0 | 3.09× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,483.3 | 479.0 | 3.10× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 2,257.5 | 728.2 | 3.10× faster |
| Arguments: take wrap | 8 × 3, float64 | 1,039.8 | 335.0 | 3.10× faster |
| broadcast arrays | 1,024 elements | 1,096.2 | 352.3 | 3.11× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,407.0 | 1,736.5 | 3.11× faster |
| Output reuse: clip | 8 × 3, float64 | 1,924.3 | 617.6 | 3.12× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 21,469.5 | 6,890.5 | 3.12× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,299.0 | 416.5 | 3.12× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,087.5 | 1,309.5 | 3.12× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,305.0 | 417.3 | 3.13× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,336.0 | 427.0 | 3.13× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,457.0 | 465.0 | 3.13× faster |
| ix  | 1,024 elements | 1,885.5 | 600.9 | 3.14× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,900.1 | 605.5 | 3.14× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 2,197.6 | 699.4 | 3.14× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,351.5 | 430.0 | 3.14× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,548.0 | 1,443.5 | 3.15× faster |
| in-place floor divide | 3 elements | 1,008.5 | 320.0 | 3.15× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,721.0 | 1,497.5 | 3.15× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 4,068.5 | 1,290.0 | 3.15× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,343.0 | 424.5 | 3.16× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,596.2 | 504.1 | 3.17× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,462.5 | 461.0 | 3.17× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,570.5 | 495.0 | 3.17× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,106.0 | 1,293.0 | 3.18× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,099.5 | 1,289.5 | 3.18× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,046.0 | 1,272.5 | 3.18× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,049.0 | 1,273.0 | 3.18× faster |
| Output reuse: isposinf | 512 × 3, float64 | 2,666.5 | 838.0 | 3.18× faster |
| Array method: prod | 3 elements | 673.0 | 211.2 | 3.19× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,786.0 | 1,188.0 | 3.19× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 4,454.5 | 1,394.5 | 3.19× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,600.5 | 1,439.5 | 3.20× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,888.0 | 1,214.5 | 3.20× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 3,607.5 | 1,126.5 | 3.20× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,408.5 | 439.5 | 3.20× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,464.0 | 1,704.0 | 3.21× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,137.0 | 1,290.0 | 3.21× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,454.5 | 453.5 | 3.21× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 18,326.0 | 5,704.0 | 3.21× faster |
| moveaxis | 16 × 64 | 2,087.2 | 649.1 | 3.22× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,137.5 | 1,597.5 | 3.22× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,998.5 | 1,554.0 | 3.22× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 3,879.0 | 1,205.5 | 3.22× faster |
| in-place power | 3 elements | 451.0 | 140.0 | 3.22× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 18,244.0 | 5,657.0 | 3.23× faster |
| 3D vector negation | pre-existing rows | 371.4 | 115.1 | 3.23× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,345.5 | 416.5 | 3.23× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,344.5 | 416.0 | 3.23× faster |
| Arguments: searchsorted right | 512 elements | 976.0 | 301.6 | 3.24× faster |
| trace | 32 × 32 | 1,017.9 | 314.2 | 3.24× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,393.0 | 429.5 | 3.24× faster |
| Arguments: take clip | 8 × 3, float64 | 1,069.2 | 329.3 | 3.25× faster |
| eye | 2 × 2 | 1,078.2 | 331.8 | 3.25× faster |
| squared length | 1,024 elements | 742.5 | 228.4 | 3.25× faster |
| integer operator.true divide | 3 elements, int64 | 899.7 | 276.7 | 3.25× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,527.5 | 1,696.0 | 3.26× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,092.5 | 1,562.5 | 3.26× faster |
| Output reuse: fmax | 8 × 3, float64 | 673.0 | 206.0 | 3.27× faster |
| moveaxis | 1 × 3 | 2,120.7 | 648.3 | 3.27× faster |
| ix  | 3 elements | 1,899.6 | 580.7 | 3.27× faster |
| full | 1,024 elements | 994.0 | 303.8 | 3.27× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,938.5 | 1,509.0 | 3.27× faster |
| 2D vector negation | pre-existing rows | 371.5 | 113.4 | 3.28× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 6,203.5 | 1,893.5 | 3.28× faster |
| integer operator.positive | 1,024 elements, int64 | 604.6 | 184.4 | 3.28× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 4,012.0 | 1,223.0 | 3.28× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,490.5 | 454.0 | 3.28× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,916.5 | 1,192.5 | 3.28× faster |
| degrees | 1,024 elements | 1,760.2 | 535.5 | 3.29× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,693.5 | 1,427.5 | 3.29× faster |
| ones like | 1,024 elements | 1,375.5 | 418.3 | 3.29× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 4,564.0 | 1,387.0 | 3.29× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,424.0 | 432.5 | 3.29× faster |
| rad2deg | 1,024 elements | 1,768.4 | 536.9 | 3.29× faster |
| log10 | 1,024 elements | 9,358.7 | 2,837.4 | 3.30× faster |
| trace | 1 × 3 | 973.2 | 294.9 | 3.30× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 822.0 | 249.0 | 3.30× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,609.5 | 1,396.0 | 3.30× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 709.5 | 214.8 | 3.30× faster |
| Array method: prod | 1,024 elements | 1,712.2 | 518.3 | 3.30× faster |
| take | 3 elements | 857.5 | 259.1 | 3.31× faster |
| stack | 1,024 elements | 2,738.1 | 826.6 | 3.31× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 18,488.5 | 5,573.5 | 3.32× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,666.5 | 1,406.5 | 3.32× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,368.5 | 412.0 | 3.32× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 1,811.0 | 545.0 | 3.32× faster |
| cumsum | 1,024 elements | 3,900.5 | 1,172.1 | 3.33× faster |
| full like | 1,024 elements | 1,147.9 | 344.8 | 3.33× faster |
| Arguments: clip bounds | 512 × 3, float64 | 2,716.0 | 814.4 | 3.33× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 709.4 | 212.6 | 3.34× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,543.5 | 462.5 | 3.34× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,291.5 | 1,284.5 | 3.34× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 6,206.5 | 1,856.5 | 3.34× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 7,249.1 | 2,159.4 | 3.36× faster |
| Output reuse: minimum | 512 × 3, float64 | 1,434.7 | 426.9 | 3.36× faster |
| isposinf | 1,024 elements | 2,154.4 | 640.5 | 3.36× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 19,501.5 | 5,796.0 | 3.36× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 4,724.0 | 1,403.5 | 3.37× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,576.0 | 1,359.5 | 3.37× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,163.0 | 345.5 | 3.37× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,169.5 | 1,238.5 | 3.37× faster |
| Output reuse: stack | 8 × 3, float64 | 2,292.6 | 680.2 | 3.37× faster |
| where(condition): 2d | 512 × 2 | 5,463.2 | 1,620.3 | 3.37× faster |
| Output reuse: fmin | 8 × 3, float64 | 709.3 | 210.3 | 3.37× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,455.5 | 431.5 | 3.37× faster |
| Output reuse: maximum | 512 × 3, float64 | 1,440.1 | 426.7 | 3.37× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,654.5 | 1,379.0 | 3.38× faster |
| Arguments: index range | 8 × 3, float64 | 2,117.4 | 627.1 | 3.38× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 3,093.1 | 916.0 | 3.38× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 3,987.0 | 1,178.0 | 3.38× faster |
| Output reuse: degrees | 512 × 3, float64 | 2,419.4 | 712.2 | 3.40× faster |
| Array protocol: contains | 1,024 int64 elements | 1,868.7 | 550.0 | 3.40× faster |
| Output reuse: fmax | 512 × 3, float64 | 1,452.7 | 427.4 | 3.40× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,146.5 | 1,218.5 | 3.40× faster |
| Array protocol: iter | 1,024 int64 elements | 29,087.8 | 8,539.2 | 3.41× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 703.5 | 206.4 | 3.41× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 1,140.3 | 334.2 | 3.41× faster |
| Output reuse: expm1 | 512 × 3, float64 | 11,594.2 | 3,397.8 | 3.41× faster |
| Output reuse: log10 | 512 × 3, float64 | 13,615.9 | 3,981.4 | 3.42× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,820.5 | 1,117.0 | 3.42× faster |
| operator.left shift | 1,024 elements | 737.8 | 215.7 | 3.42× faster |
| Output reuse: argmax | 8 × 3, float64 | 914.7 | 266.7 | 3.43× faster |
| Output reuse: fmin | 512 × 3, float64 | 1,455.5 | 423.9 | 3.43× faster |
| Array method: max | 3 elements | 552.6 | 160.7 | 3.44× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,983.2 | 576.3 | 3.44× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,495.5 | 434.5 | 3.44× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,358.0 | 394.5 | 3.44× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,842.0 | 1,403.0 | 3.45× faster |
| rollaxis | 16 × 64 | 620.6 | 179.7 | 3.45× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,252.5 | 1,228.5 | 3.46× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 1,154.6 | 333.1 | 3.47× faster |
| eye | 32 × 32 | 1,468.2 | 422.9 | 3.47× faster |
| Output reuse: argmin | 8 × 3, float64 | 893.2 | 257.2 | 3.47× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 21,060.5 | 6,058.5 | 3.48× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,835.5 | 1,390.5 | 3.48× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,653.5 | 1,337.5 | 3.48× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,338.0 | 384.5 | 3.48× faster |
| sum method: out | 8 × 4 × 3, float64 | 1,854.5 | 531.7 | 3.49× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,605.5 | 1,315.0 | 3.50× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,617.0 | 460.5 | 3.51× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,550.5 | 1,295.5 | 3.51× faster |
| rollaxis | 1 × 3 | 621.2 | 176.7 | 3.52× faster |
| Output reuse: round | 512 × 3, float64 | 1,394.2 | 395.5 | 3.53× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 1,195.9 | 339.2 | 3.53× faster |
| Output reuse: ptp | 8 × 3, float64 | 3,305.5 | 937.4 | 3.53× faster |
| Arguments: clip aliases | 512 × 3, float64 | 3,233.0 | 916.5 | 3.53× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 19,929.5 | 5,638.0 | 3.53× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 18,847.5 | 5,328.0 | 3.54× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,484.0 | 419.0 | 3.54× faster |
| Array method: min | 3 elements | 561.0 | 158.1 | 3.55× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,994.0 | 1,406.0 | 3.55× faster |
| nanmax | 1,024 elements, finite/NaN | 2,883.5 | 809.7 | 3.56× faster |
| in-place left shift | 1,024 elements | 1,229.0 | 345.0 | 3.56× faster |
| sin out | 512 elements | 4,002.8 | 1,123.6 | 3.56× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,675.9 | 470.1 | 3.56× faster |
| hstack | 1,024 elements | 1,951.5 | 547.1 | 3.57× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,573.0 | 1,281.5 | 3.57× faster |
| int64 | scalar 1,024 | 291.6 | 81.6 | 3.57× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 21,556.5 | 6,032.0 | 3.57× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 3,130.2 | 875.3 | 3.58× faster |
| int64 | scalar 3 | 291.8 | 81.5 | 3.58× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,643.4 | 458.5 | 3.58× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 27,834.0 | 7,755.5 | 3.59× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,579.0 | 1,274.5 | 3.59× faster |
| Output reuse: copysign | 512 × 3, float64 | 1,897.4 | 526.5 | 3.60× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 3,868.5 | 1,073.2 | 3.60× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,238.5 | 343.5 | 3.61× faster |
| intp | scalar 3 | 296.8 | 82.3 | 3.61× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,289.5 | 357.5 | 3.61× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,722.5 | 1,305.5 | 3.62× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 2,608.1 | 720.1 | 3.62× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,614.5 | 1,273.5 | 3.62× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,415.0 | 390.5 | 3.62× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 3,951.5 | 1,089.4 | 3.63× faster |
| logical or | 1,024 elements | 1,613.0 | 444.6 | 3.63× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,781.5 | 1,317.5 | 3.63× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,668.0 | 1,560.0 | 3.63× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,583.0 | 435.5 | 3.63× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,607.5 | 1,267.5 | 3.64× faster |
| Output reuse: copysign | 8 × 3, float64 | 684.1 | 187.9 | 3.64× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,832.5 | 1,326.5 | 3.64× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,007.5 | 1,374.5 | 3.64× faster |
| Output reuse: cos | 512 × 3, float64 | 10,688.3 | 2,932.7 | 3.64× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,705.0 | 1,564.5 | 3.65× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 850.0 | 233.0 | 3.65× faster |
| Arguments: fromiter count | 512 Python integers | 10,379.7 | 2,844.6 | 3.65× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,603.0 | 1,261.0 | 3.65× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,638.5 | 1,543.0 | 3.65× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,579.0 | 432.0 | 3.66× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 22,091.5 | 6,035.5 | 3.66× faster |
| intp | scalar 1,024 | 295.8 | 80.7 | 3.67× faster |
| cross | 1,024 × 3 | 23,572.0 | 6,425.1 | 3.67× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 13,713.5 | 3,732.5 | 3.67× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 13,263.0 | 3,607.5 | 3.68× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,317.0 | 358.0 | 3.68× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,782.0 | 1,298.0 | 3.68× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,567.5 | 1,239.5 | 3.68× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 13,550.0 | 3,662.0 | 3.70× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,598.5 | 431.0 | 3.71× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 12,479.5 | 3,358.0 | 3.72× faster |
| stack | 3 elements | 1,904.5 | 512.2 | 3.72× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,748.5 | 1,275.5 | 3.72× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,605.0 | 1,236.5 | 3.72× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 1,135.0 | 304.5 | 3.73× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,211.5 | 325.0 | 3.73× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,657.5 | 1,248.5 | 3.73× faster |
| Output reuse: minimum | 8 × 3, float64 | 693.3 | 185.7 | 3.73× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,473.5 | 394.0 | 3.74× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 1,207.2 | 322.4 | 3.74× faster |
| Output reuse: maximum | 8 × 3, float64 | 694.2 | 185.3 | 3.75× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 6,555.5 | 1,749.0 | 3.75× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,740.0 | 1,531.0 | 3.75× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 1,131.0 | 301.5 | 3.75× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,557.0 | 1,213.0 | 3.76× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 12,767.0 | 3,395.0 | 3.76× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 12,394.5 | 3,292.5 | 3.76× faster |
| Arguments: index memoryview | 512 × 3, float64 | 7,492.0 | 1,988.9 | 3.77× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 1,206.3 | 320.1 | 3.77× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 19,474.5 | 5,166.5 | 3.77× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 21,942.5 | 5,820.0 | 3.77× faster |
| Output reuse: positive | 512 × 3, float64 | 1,009.7 | 267.8 | 3.77× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 13,595.5 | 3,602.0 | 3.77× faster |
| Array method: any | 3 elements | 1,245.8 | 329.4 | 3.78× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,694.5 | 1,240.5 | 3.78× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 12,477.0 | 3,287.0 | 3.80× faster |
| linalg.norm | 1,024 elements | 1,197.0 | 315.3 | 3.80× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,663.5 | 1,226.5 | 3.80× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 12,583.0 | 3,308.5 | 3.80× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 3,249.5 | 851.0 | 3.82× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 12,347.0 | 3,218.0 | 3.84× faster |
| Output reuse: sin | 512 × 3, float64 | 10,414.2 | 2,713.4 | 3.84× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,640.5 | 1,206.5 | 3.85× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 3,451.7 | 895.2 | 3.86× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 1,532.0 | 397.0 | 3.86× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 12,548.5 | 3,249.0 | 3.86× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,577.5 | 1,444.0 | 3.86× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 5,038.0 | 1,303.0 | 3.87× faster |
| fabs | 1,024 elements | 1,765.7 | 456.6 | 3.87× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 2,693.5 | 696.0 | 3.87× faster |
| fromiter | 1,024 elements | 19,885.4 | 5,138.1 | 3.87× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,044.0 | 1,042.0 | 3.88× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 2,347.5 | 604.0 | 3.89× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 5,062.0 | 1,301.5 | 3.89× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,322.0 | 339.5 | 3.89× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 5,118.0 | 1,311.0 | 3.90× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 7,014.0 | 1,796.0 | 3.91× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 4,048.5 | 1,036.5 | 3.91× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,955.5 | 1,521.5 | 3.91× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,145.0 | 1,058.0 | 3.92× faster |
| Arguments: searchsorted right | 8 elements | 952.5 | 242.7 | 3.92× faster |
| Arguments: index tuple | 8 × 3, float64 | 1,679.9 | 427.8 | 3.93× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,353.0 | 344.5 | 3.93× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,359.0 | 346.0 | 3.93× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 12,609.5 | 3,209.5 | 3.93× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,238.0 | 1,332.5 | 3.93× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 6,804.0 | 1,729.0 | 3.94× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,683.5 | 1,443.5 | 3.94× faster |
| argwhere | 1,024 elements | 5,430.3 | 1,377.1 | 3.94× faster |
| Arguments: index tuple | 512 × 3, float64 | 1,707.7 | 432.6 | 3.95× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,207.5 | 1,065.0 | 3.95× faster |
| Output reuse: sum | 512 × 3, float64 | 9,137.2 | 2,310.8 | 3.95× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,880.5 | 1,487.0 | 3.95× faster |
| Output reuse: tan | 512 × 3, float64 | 11,133.6 | 2,813.3 | 3.96× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 5,541.0 | 1,397.5 | 3.96× faster |
| Output reuse: greater equal | 8 × 3, float64 | 667.0 | 168.2 | 3.97× faster |
| Output reuse: less equal | 8 × 3, float64 | 669.9 | 168.7 | 3.97× faster |
| identity | 2 × 2 | 1,413.5 | 355.9 | 3.97× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 12,884.5 | 3,239.0 | 3.98× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 12,011.0 | 3,018.0 | 3.98× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,019.5 | 1,259.0 | 3.99× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,704.5 | 929.0 | 3.99× faster |
| broadcast shapes | 1,024 elements | 1,155.0 | 289.4 | 3.99× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 14,532.5 | 3,635.0 | 4.00× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 19,677.0 | 4,916.0 | 4.00× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 2,059.1 | 514.4 | 4.00× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 13,302.5 | 3,322.0 | 4.00× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,380.0 | 344.5 | 4.01× faster |
| Output reuse: equal | 8 × 3, float64 | 675.2 | 168.4 | 4.01× faster |
| Array protocol: iter | 3 int64 elements | 571.8 | 142.6 | 4.01× faster |
| expand dims | 3 elements | 1,312.2 | 327.2 | 4.01× faster |
| Output reuse: less | 8 × 3, float64 | 686.7 | 171.2 | 4.01× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,330.5 | 331.5 | 4.01× faster |
| broadcast shapes | 3 elements | 1,153.7 | 287.4 | 4.01× faster |
| Output reuse: not equal | 8 × 3, float64 | 672.9 | 167.6 | 4.01× faster |
| ravel multi index | 3 elements | 1,063.5 | 264.7 | 4.02× faster |
| amin | 1,024 elements | 1,452.6 | 361.5 | 4.02× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 5,247.5 | 1,305.5 | 4.02× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,873.0 | 1,461.0 | 4.02× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 3,946.8 | 981.7 | 4.02× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 14,633.5 | 3,639.0 | 4.02× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 5,156.0 | 1,280.5 | 4.03× faster |
| Output reuse: greater | 8 × 3, float64 | 672.0 | 166.3 | 4.04× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,170.5 | 1,279.5 | 4.04× faster |
| expand dims | 1,024 elements | 1,327.1 | 327.7 | 4.05× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,042.0 | 1,243.5 | 4.05× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,063.5 | 1,248.5 | 4.06× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 14,482.0 | 3,565.5 | 4.06× faster |
| bincount | 1,024 elements | 1,309.8 | 322.2 | 4.07× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,336.0 | 574.5 | 4.07× faster |
| Output reuse: logical not | 512 × 3, float64 | 1,500.8 | 368.7 | 4.07× faster |
| 2D vector addition | indexed row, tuple as right operand | 905.3 | 221.9 | 4.08× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 11,848.0 | 2,903.5 | 4.08× faster |
| full like | 3 elements | 870.9 | 213.1 | 4.09× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 14,540.5 | 3,556.0 | 4.09× faster |
| linspace: endpoint=False | 512 samples | 4,682.0 | 1,144.2 | 4.09× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 5,595.0 | 1,367.0 | 4.09× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 11,817.0 | 2,886.0 | 4.09× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 3,902.7 | 952.7 | 4.10× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 12,146.5 | 2,961.5 | 4.10× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,149.5 | 1,251.5 | 4.11× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,425.5 | 346.0 | 4.12× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 5,101.5 | 1,237.5 | 4.12× faster |
| identity | 32 × 32 | 1,848.3 | 448.2 | 4.12× faster |
| Output reuse: radians | 512 × 3, float64 | 2,420.9 | 586.8 | 4.13× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,747.5 | 1,391.0 | 4.13× faster |
| amax | 1,024 elements | 1,446.6 | 349.2 | 4.14× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 901.1 | 217.5 | 4.14× faster |
| outer | 1,024 elements | 12,842.5 | 3,096.3 | 4.15× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 2,444.7 | 588.8 | 4.15× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,242.0 | 1,256.0 | 4.17× faster |
| 3D vector addition | indexed row, tuple as right operand | 936.7 | 224.2 | 4.18× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,757.5 | 420.0 | 4.18× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,553.0 | 609.5 | 4.19× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,206.0 | 1,241.0 | 4.20× faster |
| sin | 1,024 elements | 8,038.2 | 1,911.6 | 4.20× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 23,388.5 | 5,562.0 | 4.21× faster |
| clip | 1,024 elements | 2,450.6 | 582.6 | 4.21× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 9,772.8 | 2,323.0 | 4.21× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,830.3 | 435.0 | 4.21× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,238.5 | 532.0 | 4.21× faster |
| full | 3 elements | 714.8 | 169.7 | 4.21× faster |
| radians | 1,024 elements | 1,768.0 | 419.6 | 4.21× faster |
| unique: return index | 512 elements | 14,829.1 | 3,517.0 | 4.22× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,578.0 | 611.0 | 4.22× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,522.0 | 360.5 | 4.22× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,653.0 | 865.0 | 4.22× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 21,651.0 | 5,126.0 | 4.22× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,661.5 | 1,576.0 | 4.23× faster |
| meshgrid | two 32-element vectors | 11,809.9 | 2,793.1 | 4.23× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 4,241.0 | 1,003.0 | 4.23× faster |
| deg2rad | 1,024 elements | 1,764.5 | 417.3 | 4.23× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 4,231.5 | 1,000.5 | 4.23× faster |
| broadcast to | 1,024 elements | 2,074.4 | 489.5 | 4.24× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,596.5 | 611.5 | 4.25× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,586.0 | 609.0 | 4.25× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,298.5 | 539.0 | 4.26× faster |
| positive | 1,024 elements | 835.4 | 195.7 | 4.27× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,427.5 | 568.5 | 4.27× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 7,106.0 | 1,664.0 | 4.27× faster |
| around | 1,024 elements | 1,379.6 | 322.5 | 4.28× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 12,050.5 | 2,815.5 | 4.28× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 5,967.0 | 1,393.5 | 4.28× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 11,803.0 | 2,754.0 | 4.29× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,467.5 | 575.0 | 4.29× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 7,812.5 | 1,819.5 | 4.29× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 1,235.9 | 287.7 | 4.30× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 13,813.5 | 3,215.5 | 4.30× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 23,661.5 | 5,502.0 | 4.30× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,496.0 | 579.0 | 4.31× faster |
| broadcast to | 3 elements | 2,088.4 | 483.9 | 4.32× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,333.5 | 308.5 | 4.32× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 2,314.0 | 534.0 | 4.33× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 931.3 | 214.8 | 4.34× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 13,958.0 | 3,218.5 | 4.34× faster |
| repeat | 3 elements | 857.9 | 197.6 | 4.34× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 964.1 | 221.5 | 4.35× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 7,552.0 | 1,733.5 | 4.36× faster |
| 3D vector addition | indexed row, tuple as left operand | 956.4 | 219.5 | 4.36× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,430.0 | 557.5 | 4.36× faster |
| 2D vector addition | indexed row, tuple as left operand | 950.1 | 217.6 | 4.37× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 944.2 | 216.1 | 4.37× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 2,384.0 | 544.5 | 4.38× faster |
| cos | 1,024 elements | 8,845.7 | 2,019.1 | 4.38× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 955.1 | 218.0 | 4.38× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 13,913.0 | 3,175.0 | 4.38× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 913.6 | 208.4 | 4.38× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 951.9 | 217.1 | 4.38× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,528.0 | 576.0 | 4.39× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,482.5 | 564.5 | 4.40× faster |
| Arguments: full like shape | 8 × 3, float64 | 1,297.4 | 294.8 | 4.40× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,448.0 | 329.0 | 4.40× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 14,274.0 | 3,242.0 | 4.40× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,471.0 | 561.0 | 4.40× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,630.5 | 597.0 | 4.41× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,793.0 | 1,314.5 | 4.41× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 6,756.5 | 1,533.0 | 4.41× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,286.0 | 291.5 | 4.41× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 22,878.0 | 5,181.0 | 4.42× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 4,387.0 | 993.0 | 4.42× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,626.5 | 594.5 | 4.42× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 963.0 | 217.9 | 4.42× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,982.0 | 900.5 | 4.42× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,608.5 | 589.0 | 4.43× faster |
| interp | 1,024 elements | 7,270.9 | 1,638.5 | 4.44× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,553.5 | 574.0 | 4.45× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 950.0 | 213.5 | 4.45× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 2,442.5 | 548.7 | 4.45× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,602.5 | 584.5 | 4.45× faster |
| Arguments: ones like shape | 8 × 3, float64 | 1,264.7 | 284.0 | 4.45× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 1,149.5 | 258.0 | 4.46× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,431.0 | 321.0 | 4.46× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,544.5 | 570.5 | 4.46× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,450.0 | 325.0 | 4.46× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 3,114.1 | 697.9 | 4.46× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,759.0 | 1,066.5 | 4.46× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,394.0 | 312.0 | 4.47× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 22,248.5 | 4,979.0 | 4.47× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,118.5 | 249.5 | 4.48× faster |
| Output reuse: right shift | 8 × 3, int64 | 772.2 | 172.2 | 4.48× faster |
| matmul | 3 elements | 732.6 | 163.0 | 4.49× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 976.4 | 217.1 | 4.50× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,400.5 | 533.5 | 4.50× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,358.5 | 523.5 | 4.51× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,339.5 | 519.0 | 4.51× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,988.0 | 884.5 | 4.51× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 23,153.0 | 5,135.0 | 4.51× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 990.2 | 219.5 | 4.51× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,350.0 | 520.5 | 4.51× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,524.5 | 337.5 | 4.52× faster |
| in-place bitwise and | 1,024 elements | 1,154.5 | 255.5 | 4.52× faster |
| linalg.det | 32 × 32 | 9,641.0 | 2,132.6 | 4.52× faster |
| Output reuse: remainder | 512 × 3, float64 | 12,133.4 | 2,683.9 | 4.52× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,153.5 | 254.5 | 4.53× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,630.5 | 580.0 | 4.54× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,428.0 | 535.0 | 4.54× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 1,175.0 | 258.0 | 4.55× faster |
| repeat | 1,024 elements | 2,824.6 | 620.1 | 4.56× faster |
| determinant | 32 × 32 | 9,644.2 | 2,117.0 | 4.56× faster |
| integer pow | 1,024 elements, int64 | 2,364.1 | 518.0 | 4.56× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,412.5 | 528.5 | 4.56× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 5,658.2 | 1,238.7 | 4.57× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,446.5 | 535.0 | 4.57× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 23,625.0 | 5,161.5 | 4.58× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 22,682.0 | 4,928.5 | 4.60× faster |
| array | 1,024 elements | 30,251.9 | 6,568.9 | 4.61× faster |
| tan | 1,024 elements | 9,145.9 | 1,985.0 | 4.61× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,134.0 | 246.0 | 4.61× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 5,790.5 | 1,255.0 | 4.61× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,819.5 | 826.5 | 4.62× faster |
| integer power | 1,024 elements, int64 | 2,396.4 | 518.1 | 4.63× faster |
| Output reuse: argmin | 512 × 3, float64 | 4,023.8 | 869.8 | 4.63× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,805.0 | 1,254.5 | 4.63× faster |
| in-place bitwise xor | 1,024 elements | 1,180.5 | 255.0 | 4.63× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,922.8 | 414.9 | 4.63× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 6,519.5 | 1,406.0 | 4.64× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 6,787.5 | 1,463.5 | 4.64× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 4,269.5 | 918.5 | 4.65× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,533.0 | 544.5 | 4.65× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 25,649.0 | 5,513.5 | 4.65× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 977.8 | 209.8 | 4.66× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,778.0 | 1,025.0 | 4.66× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,223.5 | 476.5 | 4.67× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,414.0 | 303.0 | 4.67× faster |
| integer operator.power | 1,024 elements, int64 | 2,426.3 | 519.9 | 4.67× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 6,799.0 | 1,456.5 | 4.67× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 771.3 | 165.1 | 4.67× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,563.0 | 548.5 | 4.67× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 939.1 | 200.7 | 4.68× faster |
| Array method: any | 1,024 elements | 1,509.4 | 322.5 | 4.68× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 892.0 | 190.5 | 4.68× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,213.0 | 472.5 | 4.68× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,145.5 | 244.5 | 4.69× faster |
| Output reuse: std | 512 × 3, float64 | 30,072.0 | 6,417.5 | 4.69× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 1,144.5 | 244.0 | 4.69× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,943.5 | 414.3 | 4.69× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 1,117.5 | 238.0 | 4.70× faster |
| in-place bitwise or | 1,024 elements | 1,177.0 | 250.5 | 4.70× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 5,839.0 | 1,242.0 | 4.70× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,201.5 | 255.5 | 4.70× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 772.9 | 164.3 | 4.70× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,754.0 | 797.5 | 4.71× faster |
| nonzero | 1,024 elements | 2,918.1 | 619.8 | 4.71× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,349.5 | 498.5 | 4.71× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,447.0 | 519.0 | 4.71× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 4,451.5 | 944.0 | 4.72× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,169.5 | 248.0 | 4.72× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,194.5 | 253.0 | 4.72× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 2,978.7 | 630.6 | 4.72× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 2,987.3 | 632.4 | 4.72× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 26,169.5 | 5,539.5 | 4.72× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,810.0 | 594.5 | 4.73× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 5,507.5 | 1,164.0 | 4.73× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 842.5 | 178.0 | 4.73× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,331.5 | 492.5 | 4.73× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,635.5 | 556.0 | 4.74× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,266.5 | 267.0 | 4.74× faster |
| where | 3 elements | 840.8 | 177.1 | 4.75× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,507.0 | 528.0 | 4.75× faster |
| Output reuse: left shift | 8 × 3, int64 | 778.1 | 163.8 | 4.75× faster |
| flatnonzero | 1,024 elements | 3,389.0 | 713.2 | 4.75× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 3,709.1 | 780.3 | 4.75× faster |
| count nonzero | 1,024 elements | 787.7 | 165.6 | 4.76× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,189.5 | 249.5 | 4.77× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,190.0 | 248.5 | 4.79× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 790.9 | 164.7 | 4.80× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 13,733.3 | 2,858.0 | 4.81× faster |
| vecdot | 3 elements | 730.8 | 152.0 | 4.81× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,602.5 | 541.0 | 4.81× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,631.5 | 547.0 | 4.81× faster |
| Arguments: diff order axis | 8 × 3, float64 | 3,996.7 | 830.3 | 4.81× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,398.5 | 498.0 | 4.82× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 2,667.5 | 553.0 | 4.82× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,635.5 | 546.0 | 4.83× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,501.0 | 518.0 | 4.83× faster |
| round | 1,024 elements | 1,353.1 | 280.2 | 4.83× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,193.5 | 247.0 | 4.83× faster |
| split | 1,024 elements | 6,096.1 | 1,257.4 | 4.85× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 1,014.0 | 209.0 | 4.85× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 5,878.5 | 1,211.0 | 4.85× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 5,817.0 | 1,197.0 | 4.86× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 5,468.0 | 1,124.5 | 4.86× faster |
| arctan2 | 1,024 elements | 16,666.4 | 3,427.2 | 4.86× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,576.0 | 529.5 | 4.86× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 3,698.6 | 756.8 | 4.89× faster |
| Output reuse: stack | 512 × 3, float64 | 7,154.4 | 1,463.9 | 4.89× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,550.5 | 521.5 | 4.89× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 5,217.0 | 1,066.5 | 4.89× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,428.5 | 496.0 | 4.90× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 10,386.0 | 2,120.7 | 4.90× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,540.0 | 517.5 | 4.91× faster |
| array split | 1,024 elements | 5,687.2 | 1,158.0 | 4.91× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 723.7 | 147.2 | 4.92× faster |
| 2D vector addition | existing row, tuple as left operand | 733.1 | 149.1 | 4.92× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 5,741.5 | 1,167.5 | 4.92× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,880.0 | 585.5 | 4.92× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,333.5 | 474.0 | 4.92× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,513.5 | 510.5 | 4.92× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,297.5 | 466.5 | 4.92× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 1,034.5 | 210.0 | 4.93× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,645.0 | 536.0 | 4.93× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,528.0 | 512.0 | 4.94× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 933.5 | 189.0 | 4.94× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,404.0 | 486.5 | 4.94× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,673.0 | 540.5 | 4.95× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,480.0 | 501.0 | 4.95× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,577.0 | 520.5 | 4.95× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,670.0 | 942.5 | 4.95× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,774.0 | 558.5 | 4.97× faster |
| Arguments: std dtype | 512 × 3, float64 | 30,727.1 | 6,183.8 | 4.97× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 5,849.5 | 1,177.0 | 4.97× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,501.0 | 503.0 | 4.97× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 18,287.7 | 3,677.9 | 4.97× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 5,941.0 | 1,194.0 | 4.98× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,574.5 | 516.5 | 4.98× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,734.5 | 548.5 | 4.99× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,529.0 | 507.0 | 4.99× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,534.0 | 507.5 | 4.99× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 1,164.5 | 233.0 | 5.00× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 5,207.0 | 1,039.5 | 5.01× faster |
| 2D vector addition | existing row, tuple as right operand | 757.8 | 151.2 | 5.01× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,684.5 | 535.5 | 5.01× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 2,385.5 | 475.5 | 5.02× faster |
| interp.unordered | 1,024 elements | 61,452.2 | 12,247.0 | 5.02× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,571.5 | 911.0 | 5.02× faster |
| array split | 3 elements | 4,882.7 | 971.6 | 5.03× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,739.0 | 545.0 | 5.03× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,437.0 | 484.0 | 5.04× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 5,972.5 | 1,186.0 | 5.04× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 27,161.0 | 5,388.0 | 5.04× faster |
| meshgrid | two 3-element vectors | 10,353.0 | 2,053.3 | 5.04× faster |
| Output reuse: mean | 512 × 3, float64 | 11,726.6 | 2,322.9 | 5.05× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,822.0 | 559.0 | 5.05× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 5,860.0 | 1,160.0 | 5.05× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,473.0 | 489.0 | 5.06× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,310.0 | 259.0 | 5.06× faster |
| Arguments: std correction | 512 × 3, float64 | 30,311.0 | 5,992.5 | 5.06× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,553.0 | 307.0 | 5.06× faster |
| Array method: mean | 1,024 elements | 2,261.7 | 447.0 | 5.06× faster |
| 3D vector addition | existing row, tuple as left operand | 764.8 | 151.1 | 5.06× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 2,684.0 | 530.0 | 5.06× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,709.0 | 534.5 | 5.07× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 5,818.5 | 1,147.5 | 5.07× faster |
| Arguments: std ddof | 512 × 3, float64 | 30,578.8 | 6,029.9 | 5.07× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 2,353.5 | 464.0 | 5.07× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,668.0 | 526.0 | 5.07× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,430.0 | 479.0 | 5.07× faster |
| 2D vector subtraction | existing row, tuple as right operand | 736.4 | 145.0 | 5.08× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 748.2 | 147.3 | 5.08× faster |
| Output reuse: logical xor | 512 × 3, float64 | 2,107.9 | 414.8 | 5.08× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,678.5 | 526.5 | 5.09× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 745.7 | 146.4 | 5.09× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,529.5 | 496.0 | 5.10× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 966.0 | 189.0 | 5.11× faster |
| 3D vector addition | existing row, tuple as right operand | 789.8 | 154.5 | 5.11× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 750.4 | 146.7 | 5.12× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 3,688.7 | 720.9 | 5.12× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 5,590.5 | 1,092.5 | 5.12× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,915.9 | 569.5 | 5.12× faster |
| linspace | 1,024 elements | 5,130.8 | 1,001.5 | 5.12× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 27,544.5 | 5,376.0 | 5.12× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,560.5 | 499.0 | 5.13× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,409.5 | 469.5 | 5.13× faster |
| 3D vector subtraction | existing row, tuple as left operand | 770.9 | 150.2 | 5.13× faster |
| Output reuse: var | 512 × 3, float64 | 29,227.5 | 5,687.3 | 5.14× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,859.0 | 945.0 | 5.14× faster |
| prod | 1,024 elements | 2,390.1 | 464.8 | 5.14× faster |
| integer operator.matmul | 3 elements, int64 | 731.3 | 142.2 | 5.14× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,015.0 | 1,168.0 | 5.15× faster |
| Output reuse: cumprod | 512 × 3, float64 | 8,761.1 | 1,698.7 | 5.16× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,649.5 | 513.5 | 5.16× faster |
| split | 3 elements | 5,412.6 | 1,048.5 | 5.16× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 5,651.0 | 1,094.5 | 5.16× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,766.5 | 535.5 | 5.17× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,910.5 | 1,141.5 | 5.18× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 1,000.5 | 193.0 | 5.18× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 5,581.0 | 1,076.0 | 5.19× faster |
| Arguments: array split axis | 512 × 3, float64 | 5,517.7 | 1,063.6 | 5.19× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 5,957.0 | 1,147.5 | 5.19× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,879.0 | 939.5 | 5.19× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,354.0 | 260.5 | 5.20× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,997.5 | 1,153.0 | 5.20× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,581.0 | 496.0 | 5.20× faster |
| 2D vector subtraction | existing row, tuple as left operand | 770.9 | 148.1 | 5.21× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 4,359.0 | 837.0 | 5.21× faster |
| outer | 3 elements | 1,801.1 | 345.4 | 5.21× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 791.7 | 151.8 | 5.22× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 4,415.0 | 845.5 | 5.22× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,737.0 | 523.5 | 5.23× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 735.2 | 140.6 | 5.23× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,640.5 | 504.5 | 5.23× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 5,935.5 | 1,132.5 | 5.24× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 6,427.0 | 1,224.0 | 5.25× faster |
| Arguments: array split axis | 8 × 3, float64 | 5,506.6 | 1,047.8 | 5.26× faster |
| Arguments: prod dtype | 8 × 3, float64 | 2,371.8 | 450.0 | 5.27× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,587.0 | 301.0 | 5.27× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,502.5 | 474.5 | 5.27× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 793.2 | 150.1 | 5.28× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,556.0 | 483.5 | 5.29× faster |
| Array method: sum | 3 elements | 546.3 | 103.2 | 5.29× faster |
| zeros like: dtype=bool | 8 elements | 1,083.4 | 204.6 | 5.30× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,611.0 | 493.0 | 5.30× faster |
| searchsorted | 3 elements | 895.1 | 168.6 | 5.31× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 4,838.0 | 910.5 | 5.31× faster |
| sum function: out | 8 × 4 × 3, float64 | 2,783.8 | 523.9 | 5.31× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 5,802.5 | 1,090.0 | 5.32× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 2,583.5 | 485.0 | 5.33× faster |
| Arguments: var correction | 512 × 3, float64 | 29,084.5 | 5,457.0 | 5.33× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,020.0 | 1,126.0 | 5.35× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,451.0 | 457.5 | 5.36× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 41,234.5 | 7,689.5 | 5.36× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,403.5 | 446.0 | 5.39× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,606.0 | 483.5 | 5.39× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,558.0 | 474.0 | 5.40× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,709.5 | 502.0 | 5.40× faster |
| sinh | 1,024 elements | 13,898.0 | 2,564.8 | 5.42× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 9,703.8 | 1,785.6 | 5.43× faster |
| 3D vector subtraction | existing row, tuple as right operand | 797.0 | 146.5 | 5.44× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,517.5 | 462.0 | 5.45× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 3,806.8 | 697.8 | 5.46× faster |
| Arguments: var dtype | 512 × 3, float64 | 29,636.2 | 5,427.1 | 5.46× faster |
| Array protocol: repr | 1,024 int64 elements | 29,892.8 | 5,461.2 | 5.47× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,553.5 | 466.5 | 5.47× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,657.0 | 485.0 | 5.48× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,400.0 | 437.5 | 5.49× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,718.0 | 494.0 | 5.50× faster |
| Arguments: var ddof | 512 × 3, float64 | 30,149.3 | 5,474.4 | 5.51× faster |
| zeros like: dtype=bool | 512 elements | 1,133.8 | 205.7 | 5.51× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,537.5 | 460.0 | 5.52× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,538.5 | 460.0 | 5.52× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 771.2 | 139.6 | 5.52× faster |
| around | 3 elements | 991.5 | 178.3 | 5.56× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,845.5 | 511.5 | 5.56× faster |
| Arguments: prod dtype | 512 × 3, float64 | 9,521.2 | 1,711.4 | 5.56× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,590.5 | 465.0 | 5.57× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,490.0 | 445.0 | 5.60× faster |
| argsort | 3 elements, non-monotonic | 1,146.0 | 204.7 | 5.60× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,522.5 | 450.5 | 5.60× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,458.5 | 438.5 | 5.61× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,598.5 | 285.0 | 5.61× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,612.5 | 465.0 | 5.62× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,640.0 | 291.5 | 5.63× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,726.0 | 839.5 | 5.63× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,698.0 | 478.0 | 5.64× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,795.5 | 495.0 | 5.65× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,704.0 | 478.5 | 5.65× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,585.0 | 455.5 | 5.68× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,708.5 | 826.5 | 5.70× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 40,842.0 | 7,167.0 | 5.70× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,681.0 | 470.0 | 5.70× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,523.5 | 442.0 | 5.71× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 1,371.4 | 240.2 | 5.71× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,657.0 | 464.5 | 5.72× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,795.0 | 488.5 | 5.72× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,764.0 | 483.0 | 5.72× faster |
| zeros like: dtype=int | 8 elements | 1,085.8 | 189.7 | 5.72× faster |
| zeros like: dtype=float | 8 elements | 1,084.3 | 188.5 | 5.75× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,397.5 | 415.0 | 5.78× faster |
| interp.periodic | 3 elements | 8,708.8 | 1,503.9 | 5.79× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,549.5 | 440.0 | 5.79× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 4,974.0 | 856.0 | 5.81× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,425.5 | 417.0 | 5.82× faster |
| zeros like: dtype=int | 512 elements | 1,277.8 | 219.6 | 5.82× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,366.5 | 406.0 | 5.83× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,644.5 | 453.0 | 5.84× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,374.0 | 918.5 | 5.85× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 4,328.7 | 738.3 | 5.86× faster |
| isclose | 1,024 elements | 16,514.5 | 2,815.2 | 5.87× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,675.0 | 456.0 | 5.87× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,772.0 | 472.0 | 5.87× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,382.5 | 916.5 | 5.87× faster |
| Output reuse: round | 8 × 3, float64 | 944.0 | 160.6 | 5.88× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,439.5 | 414.5 | 5.89× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,495.5 | 424.0 | 5.89× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 2,379.5 | 404.0 | 5.89× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 4,966.0 | 843.0 | 5.89× faster |
| Output reuse: sinh | 512 × 3, float64 | 21,063.9 | 3,575.6 | 5.89× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,446.0 | 415.0 | 5.89× faster |
| Output reuse: fabs | 512 × 3, float64 | 2,409.0 | 408.5 | 5.90× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,469.0 | 418.5 | 5.90× faster |
| Output reuse: cumsum | 512 × 3, float64 | 8,514.8 | 1,443.1 | 5.90× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,687.0 | 454.0 | 5.92× faster |
| zeros like: dtype=float | 512 elements | 1,303.2 | 219.9 | 5.93× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,403.5 | 404.5 | 5.94× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 4,360.5 | 733.5 | 5.94× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,492.5 | 419.0 | 5.95× faster |
| Output reuse: argmax | 512 × 3, float64 | 4,951.6 | 831.6 | 5.95× faster |
| argmin | 3 elements | 904.6 | 151.3 | 5.98× faster |
| Arguments: interp period | 8 elements | 9,766.4 | 1,630.8 | 5.99× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,040.0 | 839.5 | 6.00× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,437.0 | 404.5 | 6.02× faster |
| tile | 1,024 elements | 2,799.6 | 464.0 | 6.03× faster |
| Array method: all | 3 elements | 1,044.8 | 172.7 | 6.05× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 6,041.4 | 995.2 | 6.07× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,365.0 | 387.5 | 6.10× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,385.5 | 390.5 | 6.11× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 6,387.0 | 1,044.0 | 6.12× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,422.0 | 395.5 | 6.12× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,401.0 | 392.0 | 6.13× faster |
| argmax | 3 elements | 907.2 | 148.0 | 6.13× faster |
| hstack | 3 elements | 1,206.6 | 196.4 | 6.14× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 6,909.0 | 1,124.5 | 6.14× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,434.0 | 396.0 | 6.15× faster |
| inner | 3 elements | 728.5 | 118.3 | 6.16× faster |
| sum | 1,024 elements | 1,547.3 | 250.1 | 6.19× faster |
| operator.matmul | 3 elements | 799.9 | 129.0 | 6.20× faster |
| Array method: mean | 3 elements | 1,917.4 | 307.1 | 6.24× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 2,761.9 | 440.6 | 6.27× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 3,484.2 | 553.4 | 6.30× faster |
| Output reuse: vecdot | 512 × 3, float64 | 4,717.1 | 747.5 | 6.31× faster |
| 2D vector cross product | pre-existing rows | 444.2 | 69.8 | 6.36× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,374.5 | 843.5 | 6.37× faster |
| remainder | 1,024 elements | 8,071.5 | 1,254.5 | 6.43× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 8,400.0 | 1,303.5 | 6.44× faster |
| ones like | 3 elements | 1,056.9 | 164.0 | 6.44× faster |
| in-place bitwise or | 3 elements | 944.0 | 146.0 | 6.47× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 2,833.7 | 438.1 | 6.47× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,129.5 | 791.5 | 6.48× faster |
| in-place bitwise xor | 3 elements | 936.0 | 144.0 | 6.50× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 68,187.4 | 10,462.0 | 6.52× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 7,089.0 | 1,082.0 | 6.55× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 8,576.0 | 1,305.5 | 6.57× faster |
| Output reuse: take | 512 × 3, float64 | 3,698.7 | 562.5 | 6.58× faster |
| in-place mod | 3 elements | 946.0 | 143.5 | 6.59× faster |
| Arguments: clip aliases | 8 × 3, float64 | 2,320.6 | 351.5 | 6.60× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 3,915.0 | 590.5 | 6.63× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 68,888.4 | 10,387.2 | 6.63× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 8,857.0 | 1,329.5 | 6.66× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 3,188.6 | 478.5 | 6.66× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 9,014.5 | 1,350.5 | 6.67× faster |
| allclose | 1,024 elements | 18,577.8 | 2,782.4 | 6.68× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 9,003.0 | 1,348.0 | 6.68× faster |
| ptp | 3 elements | 2,025.6 | 302.7 | 6.69× faster |
| in-place left shift | 3 elements | 980.0 | 146.0 | 6.71× faster |
| in-place bitwise and | 3 elements | 957.0 | 142.0 | 6.74× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 7,045.5 | 1,044.0 | 6.75× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 8,702.0 | 1,286.5 | 6.76× faster |
| zeros like | 1,024 elements | 1,244.7 | 183.6 | 6.78× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 4,302.0 | 633.8 | 6.79× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 7,772.5 | 1,143.0 | 6.80× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 7,789.5 | 1,143.5 | 6.81× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,860.9 | 273.0 | 6.82× faster |
| in-place right shift | 3 elements | 986.0 | 144.0 | 6.85× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 4,174.0 | 608.0 | 6.87× faster |
| Output reuse: all | 512 × 3, float64 | 8,461.4 | 1,232.4 | 6.87× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 8,703.5 | 1,263.5 | 6.89× faster |
| Output reuse: nansum | 512 × 3, float64 | 13,364.3 | 1,935.4 | 6.91× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 9,156.5 | 1,323.0 | 6.92× faster |
| mod | 1,024 elements | 8,093.7 | 1,167.0 | 6.94× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 28,361.2 | 4,086.0 | 6.94× faster |
| round | 3 elements | 934.4 | 134.0 | 6.97× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 6,632.4 | 951.1 | 6.97× faster |
| Output reuse: ptp | 512 × 3, float64 | 36,967.8 | 5,299.4 | 6.98× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 4,131.5 | 592.0 | 6.98× faster |
| Arguments: sort descending | 8 × 3, float64 | 2,833.0 | 405.6 | 6.98× faster |
| ravel multi index | 1,024 elements | 5,987.3 | 845.4 | 7.08× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,441.0 | 202.8 | 7.11× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 2,644.5 | 371.5 | 7.12× faster |
| indices | 2 × 2 | 2,293.6 | 321.4 | 7.14× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 61,784.0 | 8,625.1 | 7.16× faster |
| isneginf | 3 elements | 1,235.6 | 170.7 | 7.24× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 11,602.5 | 1,601.0 | 7.25× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 17,670.0 | 2,430.0 | 7.27× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,480.5 | 341.0 | 7.27× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 5,710.9 | 784.0 | 7.28× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 2,390.0 | 328.0 | 7.29× faster |
| var | 1,024 elements | 10,292.0 | 1,406.7 | 7.32× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 62,991.5 | 8,497.3 | 7.41× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 4,537.6 | 608.6 | 7.46× faster |
| Output reuse: sum | 8 × 3, float64 | 1,985.7 | 266.0 | 7.47× faster |
| cumsum | 3 elements | 1,367.1 | 182.0 | 7.51× faster |
| unique: return index, return counts, return inverse | 512 elements | 33,552.7 | 4,430.1 | 7.57× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,915.4 | 252.6 | 7.58× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 3,170.5 | 417.5 | 7.59× faster |
| Output reuse: logical and | 512 × 3, float64 | 3,538.7 | 465.8 | 7.60× faster |
| diagflat | 32 elements | 4,054.2 | 533.3 | 7.60× faster |
| ones | 3 elements | 838.1 | 109.7 | 7.64× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,618.5 | 342.5 | 7.65× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 3,105.5 | 406.0 | 7.65× faster |
| std | 1,024 elements | 11,195.9 | 1,462.6 | 7.65× faster |
| Arguments: unique options | 512 elements | 33,205.7 | 4,336.5 | 7.66× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,461.5 | 320.5 | 7.68× faster |
| random.uniform | 3 elements | 1,679.2 | 218.1 | 7.70× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 3,199.5 | 415.5 | 7.70× faster |
| Output reuse: amin | 512 × 3, float64 | 19,092.2 | 2,476.9 | 7.71× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,455.5 | 318.5 | 7.71× faster |
| Output reuse: logical and | 8 × 3, float64 | 1,707.8 | 218.5 | 7.82× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 21,668.5 | 2,767.0 | 7.83× faster |
| dot | 3 elements | 555.8 | 70.7 | 7.86× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,679.0 | 340.5 | 7.87× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 7,894.5 | 1,002.0 | 7.88× faster |
| 3D vector dot product | pre-existing rows | 558.4 | 70.7 | 7.90× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 2,761.5 | 349.0 | 7.91× faster |
| mean method: out | 8 × 4 × 3, float64 | 4,653.5 | 585.8 | 7.94× faster |
| nansum | 1,024 elements, finite/NaN | 7,019.2 | 883.3 | 7.95× faster |
| 2D vector dot product | pre-existing rows | 559.8 | 70.0 | 8.00× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,607.5 | 325.0 | 8.02× faster |
| diagflat | 3 elements | 3,539.9 | 440.3 | 8.04× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,513.0 | 312.5 | 8.04× faster |
| Output reuse: nanmin | 512 × 3, float64 | 19,949.7 | 2,468.7 | 8.08× faster |
| Output reuse: prod | 8 × 3, float64 | 1,930.8 | 238.6 | 8.09× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,371.0 | 292.5 | 8.11× faster |
| mean | 1,024 elements | 2,600.7 | 320.1 | 8.12× faster |
| zeros like | 3 elements | 956.4 | 117.7 | 8.13× faster |
| Output reuse: logical xor | 8 × 3, float64 | 1,733.8 | 213.2 | 8.13× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,434.8 | 175.8 | 8.16× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 4,870.7 | 596.2 | 8.17× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 4,634.6 | 566.1 | 8.19× faster |
| clip | 3 elements | 1,867.2 | 225.7 | 8.27× faster |
| sort | 1,024 elements, non-monotonic, repeated | 20,143.0 | 2,432.0 | 8.28× faster |
| linspace: dtype=int64 | 8 samples | 5,458.8 | 658.5 | 8.29× faster |
| Output reuse: nanmax | 512 × 3, float64 | 19,899.9 | 2,400.4 | 8.29× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,581.0 | 311.0 | 8.30× faster |
| Output reuse: all | 8 × 3, float64 | 1,999.9 | 240.8 | 8.31× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 8,681.6 | 1,041.6 | 8.33× faster |
| Arguments: index memoryview | 8 × 3, float64 | 1,600.9 | 191.8 | 8.35× faster |
| prod | 3 elements | 1,269.8 | 151.9 | 8.36× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,478.0 | 295.5 | 8.39× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,350.0 | 280.0 | 8.39× faster |
| Output reuse: amin | 8 × 3, float64 | 2,213.5 | 262.8 | 8.42× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,355.0 | 278.5 | 8.46× faster |
| any | 3 elements | 1,804.7 | 213.4 | 8.46× faster |
| operator.divmod | 1,024 elements | 10,253.9 | 1,211.2 | 8.47× faster |
| Output reuse: amax | 8 × 3, float64 | 2,216.0 | 259.5 | 8.54× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,663.5 | 309.5 | 8.61× faster |
| Output reuse: logical or | 8 × 3, float64 | 1,673.0 | 194.3 | 8.61× faster |
| Output reuse: take | 8 × 3, float64 | 1,730.4 | 200.3 | 8.64× faster |
| Output reuse: any | 8 × 3, float64 | 2,017.3 | 233.5 | 8.64× faster |
| unique: return index | 8 elements | 4,860.2 | 561.1 | 8.66× faster |
| integer divmod | 1,024 elements, int64 | 10,163.8 | 1,170.7 | 8.68× faster |
| Output reuse: isneginf | 8 × 3, float64 | 1,289.4 | 147.7 | 8.73× faster |
| unique with inverse indices | 512 elements, int64, reversed | 30,256.5 | 3,456.0 | 8.75× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 25,819.2 | 2,941.5 | 8.78× faster |
| linspace: dtype=float64 | 8 samples | 4,723.1 | 528.2 | 8.94× faster |
| isposinf | 3 elements | 1,529.9 | 171.0 | 8.95× faster |
| Output reuse: amax | 512 × 3, float64 | 19,039.5 | 2,126.8 | 8.95× faster |
| Output reuse: prod | 512 × 3, float64 | 8,842.4 | 986.6 | 8.96× faster |
| determinant | 3 × 3 | 2,394.2 | 265.9 | 9.00× faster |
| linalg.det | 3 × 3 | 2,405.7 | 265.7 | 9.05× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 20,332.6 | 2,236.1 | 9.09× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,551.0 | 280.5 | 9.09× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 15,664.0 | 1,719.0 | 9.11× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 19,862.3 | 2,156.1 | 9.21× faster |
| cumprod | 3 elements | 1,290.9 | 140.0 | 9.22× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 19,801.8 | 2,145.5 | 9.23× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 15,354.0 | 1,662.5 | 9.24× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 5,224.4 | 565.4 | 9.24× faster |
| linspace: dtype=bool | 8 samples | 5,175.7 | 555.1 | 9.32× faster |
| 2D vector squared length | pre-existing rows | 604.3 | 64.2 | 9.41× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 15,354.0 | 1,628.5 | 9.43× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 28,150.0 | 2,973.5 | 9.47× faster |
| squared length | 3 elements | 605.6 | 63.5 | 9.54× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 15,273.5 | 1,594.0 | 9.58× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 15,298.5 | 1,593.0 | 9.60× faster |
| 3D vector squared length | pre-existing rows | 611.3 | 63.6 | 9.61× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 28,184.5 | 2,903.5 | 9.71× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,742.2 | 178.2 | 9.78× faster |
| mean function: out | 8 × 4 × 3, float64 | 5,314.3 | 543.4 | 9.78× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 6,015.2 | 614.5 | 9.79× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 9,432.7 | 960.8 | 9.82× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 5,258.6 | 523.6 | 10.04× faster |
| linspace: endpoint=False | 8 samples | 3,998.3 | 397.2 | 10.07× faster |
| unique: axis=0, return index | 512 × 2 | 243,899.8 | 24,092.0 | 10.12× faster |
| any | 1,024 elements | 2,161.2 | 213.2 | 10.14× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 15,284.5 | 1,475.5 | 10.36× faster |
| linspace: retstep=True | 8 samples | 4,421.5 | 423.1 | 10.45× faster |
| vector norm: ord=3, axis=0 | 8 elements | 3,790.8 | 350.3 | 10.82× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,618.7 | 149.5 | 10.83× faster |
| Output reuse: nanmax | 8 × 3, float64 | 2,925.8 | 267.9 | 10.92× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 2,099.8 | 190.4 | 11.03× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 3,835.5 | 345.0 | 11.12× faster |
| amax | 3 elements | 1,222.6 | 108.6 | 11.26× faster |
| Output reuse: nanmin | 8 × 3, float64 | 3,023.0 | 268.4 | 11.26× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 60,721.1 | 5,389.6 | 11.27× faster |
| unravel index | 1,024 elements | 15,439.0 | 1,368.7 | 11.28× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 2,172.1 | 192.5 | 11.28× faster |
| amin | 3 elements | 1,240.3 | 109.7 | 11.31× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 60,844.0 | 5,360.4 | 11.35× faster |
| sum | 3 elements | 1,262.0 | 110.4 | 11.43× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 61,937.3 | 5,359.5 | 11.56× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 17,651.0 | 1,517.7 | 11.63× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 63,539.5 | 5,430.7 | 11.70× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 63,780.3 | 5,416.8 | 11.77× faster |
| roll | 1,024 elements | 6,219.0 | 527.5 | 11.79× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 64,205.9 | 5,383.1 | 11.93× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 6,700.4 | 560.3 | 11.96× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 13,498.0 | 1,124.5 | 12.00× faster |
| nansum | 3 elements, finite/NaN | 3,510.3 | 292.4 | 12.01× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 64,402.4 | 5,350.7 | 12.04× faster |
| tile | 3 elements | 2,384.7 | 194.4 | 12.27× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 13,248.5 | 1,076.5 | 12.31× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 3,261.4 | 263.4 | 12.38× faster |
| mean | 3 elements | 2,236.5 | 180.0 | 12.43× faster |
| integer mod | 1,024 elements, int64 | 8,386.8 | 661.8 | 12.67× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 13,535.0 | 1,066.5 | 12.69× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 13,106.0 | 1,031.5 | 12.71× faster |
| integer remainder | 1,024 elements, int64 | 8,385.3 | 658.4 | 12.74× faster |
| integer operator.remainder | 1,024 elements, int64 | 8,507.3 | 665.4 | 12.79× faster |
| 3D vector length (norm) | pre-existing rows | 1,087.5 | 84.9 | 12.81× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 14,319.5 | 1,099.5 | 13.02× faster |
| random.seed | seed value | 1,377.1 | 105.1 | 13.10× faster |
| unique with inverse indices | 512 elements, float64, reversed | 29,538.5 | 2,246.5 | 13.15× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 26,904.0 | 2,041.0 | 13.18× faster |
| linalg.norm | 3 elements | 1,090.9 | 82.7 | 13.19× faster |
| 3D vector squared distance | pre-existing rows | 1,060.4 | 80.0 | 13.26× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 16,241.2 | 1,219.2 | 13.32× faster |
| operator.floordiv | 1,024 elements | 8,315.2 | 621.5 | 13.38× faster |
| integer floor divide | 1,024 elements, int64 | 8,310.8 | 621.1 | 13.38× faster |
| 2D vector length (norm) | pre-existing rows | 1,088.7 | 80.8 | 13.47× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 14,234.0 | 1,050.5 | 13.55× faster |
| 3D vector distance | pre-existing rows | 1,579.0 | 116.1 | 13.60× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 14,483.5 | 1,061.5 | 13.64× faster |
| squared distance | 3 elements | 1,049.4 | 76.3 | 13.75× faster |
| distance | 3 elements | 1,562.7 | 113.5 | 13.77× faster |
| Output reuse: any | 512 × 3, float64 | 7,868.6 | 568.2 | 13.85× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 74,062.0 | 5,324.1 | 13.91× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 63,673.1 | 4,554.4 | 13.98× faster |
| 2D vector squared distance | pre-existing rows | 1,060.7 | 75.4 | 14.07× faster |
| 2D vector distance | pre-existing rows | 1,600.7 | 113.1 | 14.15× faster |
| argwhere | 3 elements | 2,076.9 | 146.6 | 14.17× faster |
| roll | 3 elements | 5,533.5 | 386.2 | 14.33× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 64,636.1 | 4,490.7 | 14.39× faster |
| Output reuse: logical or | 512 × 3, float64 | 2,930.6 | 203.1 | 14.43× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 28,912.5 | 1,998.5 | 14.47× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 14,525.0 | 1,004.0 | 14.47× faster |
| all | 3 elements | 1,795.8 | 123.8 | 14.51× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 28,845.5 | 1,986.5 | 14.52× faster |
| linspace: array endpoints, axis=1 | 512 samples | 23,051.2 | 1,575.5 | 14.63× faster |
| vector norm: ord=0, axis=0 | 8 elements | 2,482.3 | 167.9 | 14.78× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 13,535.1 | 913.2 | 14.82× faster |
| normalize | 3 elements | 1,793.0 | 120.6 | 14.87× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,098.5 | 339.5 | 15.02× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 68,752.0 | 4,530.0 | 15.18× faster |
| Output reuse: mean | 8 × 3, float64 | 4,199.9 | 270.9 | 15.50× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 69,958.9 | 4,493.7 | 15.57× faster |
| random.randint | 3 elements | 4,253.0 | 270.9 | 15.70× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 12,677.0 | 805.0 | 15.75× faster |
| 3D vector normalization | pre-existing rows | 1,870.2 | 118.4 | 15.80× faster |
| linspace | 3 elements | 4,033.8 | 254.6 | 15.84× faster |
| 2D vector normalization | pre-existing rows | 1,857.3 | 116.8 | 15.90× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 3,113.9 | 191.4 | 16.27× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 12,504.5 | 768.0 | 16.28× faster |
| unique: axis=0, return counts | 512 × 2 | 228,425.2 | 13,959.1 | 16.36× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 3,863.0 | 235.0 | 16.44× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 12,580.5 | 761.5 | 16.52× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 309,828.9 | 18,739.5 | 16.53× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 4,967.0 | 300.0 | 16.56× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 12,486.5 | 742.5 | 16.82× faster |
| mean method: out | 512 × 4 × 3, float64 | 61,927.6 | 3,644.8 | 16.99× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 62,306.7 | 3,662.9 | 17.01× faster |
| nanmin | 3 elements, finite/NaN | 2,291.5 | 134.3 | 17.06× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 3,999.5 | 233.5 | 17.13× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 4,254.0 | 247.0 | 17.22× faster |
| unique | 1,024 elements | 10,369.1 | 594.2 | 17.45× faster |
| mean function: out | 512 × 4 × 3, float64 | 62,459.6 | 3,577.7 | 17.46× faster |
| nanmax | 3 elements, finite/NaN | 2,388.1 | 136.5 | 17.50× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 62,546.1 | 3,546.3 | 17.64× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 13,904.5 | 787.5 | 17.66× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 13,851.0 | 763.5 | 18.14× faster |
| Output reuse: var | 8 × 3, float64 | 10,666.6 | 580.6 | 18.37× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 13,592.0 | 737.5 | 18.43× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 265,600.8 | 14,357.8 | 18.50× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 14,021.5 | 755.0 | 18.57× faster |
| linspace: array endpoints, axis=1 | 8 samples | 14,989.1 | 789.3 | 18.99× faster |
| Output reuse: std | 8 × 3, float64 | 11,077.4 | 581.1 | 19.06× faster |
| unique: return counts | 8 elements | 9,519.7 | 494.0 | 19.27× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 24,373.0 | 1,253.5 | 19.44× faster |
| Arguments: unique equal nan | 8 elements | 9,182.1 | 470.5 | 19.52× faster |
| sum function: out | 512 × 4 × 3, float64 | 59,552.3 | 3,031.0 | 19.65× faster |
| Output reuse: nansum | 8 × 3, float64 | 5,230.5 | 264.2 | 19.80× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 25,068.0 | 1,199.5 | 20.90× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 11,724.0 | 542.0 | 21.63× faster |
| Arguments: var ddof | 8 × 3, float64 | 11,017.0 | 495.4 | 22.24× faster |
| Array protocol: contains | 3 int64 elements | 1,553.8 | 68.2 | 22.78× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 11,533.5 | 500.5 | 23.04× faster |
| Arguments: var correction | 8 × 3, float64 | 10,639.0 | 455.3 | 23.37× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 12,313.5 | 526.5 | 23.39× faster |
| unique: return index, return counts, return inverse | 8 elements | 19,035.6 | 809.8 | 23.51× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 12,129.5 | 499.0 | 24.31× faster |
| Arguments: std ddof | 8 × 3, float64 | 11,516.0 | 467.2 | 24.65× faster |
| Arguments: unique options | 8 elements | 19,409.1 | 769.2 | 25.23× faster |
| isclose | 3 elements | 12,973.9 | 509.9 | 25.44× faster |
| unique with inverse indices | 8 elements, int64, reversed | 13,223.5 | 518.0 | 25.53× faster |
| Arguments: var dtype | 8 × 3, float64 | 10,747.3 | 418.3 | 25.69× faster |
| Arguments: std correction | 8 × 3, float64 | 11,158.7 | 431.9 | 25.84× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 13,129.5 | 505.0 | 26.00× faster |
| Arguments: std dtype | 8 × 3, float64 | 11,106.0 | 424.7 | 26.15× faster |
| unique | 3 elements | 7,330.0 | 273.9 | 26.76× faster |
| in-place mod | 1,024 elements | 9,060.5 | 336.0 | 26.97× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 58,102.6 | 2,128.4 | 27.30× faster |
| sum method: out | 512 × 4 × 3, float64 | 57,573.0 | 2,076.9 | 27.72× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 14,700.0 | 527.0 | 27.89× faster |
| unique with inverse indices | 8 elements, float64, reversed | 14,921.0 | 534.0 | 27.94× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 59,608.2 | 2,046.5 | 29.13× faster |
| allclose | 3 elements | 14,658.4 | 352.1 | 41.63× faster |
| std | 3 elements | 9,390.3 | 205.8 | 45.63× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 44,046.6 | 873.5 | 50.43× faster |
| unique: axis=0, return index | 8 × 2 | 34,049.1 | 654.0 | 52.06× faster |
| var | 3 elements | 8,666.2 | 154.9 | 55.95× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 52,680.4 | 891.6 | 59.09× faster |
| unique: axis=0, return counts | 8 × 2 | 40,465.7 | 673.5 | 60.08× faster |
| 3D vector cross product | pre-existing rows | 15,343.1 | 127.5 | 120.34× faster |
| cross | 3 elements | 15,519.6 | 127.2 | 122.01× faster |
| Array protocol: repr | 3 int64 elements | 19,375.4 | 102.5 | 189.03× faster |
| coplanar | 4 points | 20,193.9 | 66.4 | 304.12× faster |
| coplanar | 1,024 points | 1,101,667.4 | 2,323.4 | 474.16× faster |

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
