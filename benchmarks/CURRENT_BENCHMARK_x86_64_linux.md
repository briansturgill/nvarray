# nvarray full benchmark (x86_64, linux)

**2026-12-16 08:38 MST** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1989/1997**
Median nvarray vs NumPy: **3.26× faster** · Average nvarray vs NumPy: **5.29× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| Arguments: concatenate axis **NumPy wins** | 8 × 3, float64 | 845.7 | 1,092.3 | 1.29× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 83.1 | 87.7 | 1.06× slower |
| asarray **NumPy wins** | 3 elements | 82.0 | 86.4 | 1.05× slower |
| asarray **NumPy wins** | 1,024 elements | 82.5 | 85.9 | 1.04× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 83.4 | 86.4 | 1.04× slower |
| Arguments: bincount weights **NumPy wins** | 512 elements | 1,042.3 | 1,073.1 | 1.03× slower |
| Array protocol: len **NumPy wins** | 3 int64 elements | 46.9 | 47.2 | 1.01× slower |
| Array protocol: len **NumPy wins** | 1,024 int64 elements | 47.3 | 47.5 | 1.00× slower |
| Output reuse: power | 512 × 3, float64 | 25,225.9 | 24,902.3 | 1.01× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 63,374.9 | 60,968.4 | 1.04× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 22,611.8 | 21,539.1 | 1.05× faster |
| normalize | 1,024 elements | 2,809.2 | 2,618.0 | 1.07× faster |
| Array method: tobytes | 1,024 elements | 218.0 | 202.8 | 1.07× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 70,733.9 | 65,120.2 | 1.09× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 2,711.0 | 2,486.3 | 1.09× faster |
| Array method: tolist | 1,024 elements | 13,860.0 | 12,606.1 | 1.10× faster |
| divmod | 1,024 elements | 10,237.8 | 9,299.6 | 1.10× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 140.9 | 127.1 | 1.11× faster |
| Arguments: asarray copy | 512 × 3, float64 | 136.4 | 122.9 | 1.11× faster |
| Array method: tolist | 3 elements | 124.7 | 112.2 | 1.11× faster |
| Arguments: asarray copy | 8 × 3, float64 | 137.1 | 120.8 | 1.13× faster |
| Array method: transpose | 3 elements | 237.4 | 207.7 | 1.14× faster |
| Arguments: array copy | 512 × 3, float64 | 138.8 | 121.3 | 1.14× faster |
| Array method: transpose | 1,024 elements | 236.9 | 206.3 | 1.15× faster |
| Array protocol: reversed | 3 int64 elements | 284.6 | 247.7 | 1.15× faster |
| Arguments: array copy | 8 × 3, float64 | 139.7 | 121.3 | 1.15× faster |
| Array method: tolist.rows | 3 × 3 float64 | 177.4 | 152.8 | 1.16× faster |
| Array method: reshape | 1,024 elements | 207.3 | 177.4 | 1.17× faster |
| Array method: tobytes | 3 elements | 107.1 | 87.4 | 1.23× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 3,106.1 | 2,490.2 | 1.25× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 65,182.0 | 52,141.5 | 1.25× faster |
| Output reuse: sqrt | 512 × 3, float64 | 1,604.3 | 1,266.8 | 1.27× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 58,611.0 | 45,651.2 | 1.28× faster |
| Output reuse: ceil | 512 × 3, float64 | 748.1 | 574.2 | 1.30× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 12,697.0 | 9,664.2 | 1.31× faster |
| vector norm: ord=3, axis=0 | 512 elements | 12,641.6 | 9,602.1 | 1.32× faster |
| square | 3 elements | 376.5 | 285.7 | 1.32× faster |
| Output reuse: square | 8 × 3, float64 | 399.2 | 302.9 | 1.32× faster |
| Output reuse: floor | 512 × 3, float64 | 763.4 | 577.7 | 1.32× faster |
| Array method: reshape | 3 elements | 206.7 | 156.0 | 1.32× faster |
| Arguments: astype copy | 512 × 3, float64 | 157.5 | 118.3 | 1.33× faster |
| Output reuse: degrees | 8 × 3, float64 | 416.7 | 312.5 | 1.33× faster |
| Arguments: astype copy | 8 × 3, float64 | 156.5 | 116.2 | 1.35× faster |
| sqrt | 1,024 elements | 1,163.7 | 856.2 | 1.36× faster |
| integer negative | 1,024 elements, int64 | 531.4 | 388.9 | 1.37× faster |
| Array method: ravel | 3 elements | 138.2 | 100.5 | 1.38× faster |
| Output reuse: divide | 512 × 3, float64 | 1,447.9 | 1,045.1 | 1.39× faster |
| Array method: all | 1,024 elements | 1,284.7 | 926.9 | 1.39× faster |
| Array method: ravel | 1,024 elements | 138.0 | 99.1 | 1.39× faster |
| Output reuse: trunc | 8 × 3, float64 | 402.1 | 286.4 | 1.40× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,598.0 | 1,137.0 | 1.41× faster |
| Output reuse: add | 512 × 3, float64 | 950.7 | 676.3 | 1.41× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 930.5 | 656.0 | 1.42× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 931.0 | 656.0 | 1.42× faster |
| isfinite | 1,024 elements | 598.6 | 415.3 | 1.44× faster |
| Output reuse: sinh | 8 × 3, float64 | 732.3 | 502.6 | 1.46× faster |
| ceil | 1,024 elements | 613.1 | 420.4 | 1.46× faster |
| floor | 1,024 elements | 616.1 | 417.2 | 1.48× faster |
| Output reuse: arccos | 8 × 3, float64 | 542.1 | 365.3 | 1.48× faster |
| indices | 32 × 32 | 3,164.4 | 2,126.6 | 1.49× faster |
| Output reuse: cos | 8 × 3, float64 | 538.2 | 359.9 | 1.50× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,381.0 | 923.0 | 1.50× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,256.0 | 837.0 | 1.50× faster |
| Output reuse: divmod | 8 × 3, float64 | 1,308.0 | 871.0 | 1.50× faster |
| nvarray | 3 elements | 180.3 | 119.9 | 1.50× faster |
| sqrt out | 512 elements | 788.9 | 523.8 | 1.51× faster |
| negative | 1,024 elements | 576.9 | 382.8 | 1.51× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 985.0 | 653.0 | 1.51× faster |
| integer maximum | 1,024 elements, int64 | 680.0 | 448.4 | 1.52× faster |
| Output reuse: floor divide | 8 × 3, float64 | 845.1 | 554.5 | 1.52× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 1,123.0 | 735.5 | 1.53× faster |
| integer minimum | 1,024 elements, int64 | 679.1 | 444.6 | 1.53× faster |
| Output reuse: power | 8 × 3, float64 | 1,048.4 | 683.4 | 1.53× faster |
| integer true divide | 1,024 elements, int64 | 2,412.9 | 1,561.3 | 1.55× faster |
| iterable | 3 elements | 128.8 | 83.3 | 1.55× faster |
| integer divide | 1,024 elements, int64 | 2,414.4 | 1,560.7 | 1.55× faster |
| zeros | 1,024 elements | 289.6 | 187.2 | 1.55× faster |
| divide | 1,024 elements | 968.0 | 621.9 | 1.56× faster |
| iterable | 1,024 elements | 130.9 | 84.0 | 1.56× faster |
| float64 | scalar 3 | 142.2 | 91.2 | 1.56× faster |
| Output reuse: tan | 8 × 3, float64 | 563.6 | 360.6 | 1.56× faster |
| integer operator.subtract | 1,024 elements, int64 | 710.8 | 453.2 | 1.57× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 852.0 | 542.0 | 1.57× faster |
| true divide | 1,024 elements | 971.2 | 617.3 | 1.57× faster |
| Output reuse: sin | 8 × 3, float64 | 557.0 | 353.7 | 1.57× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 1,826.5 | 1,151.0 | 1.59× faster |
| float64 | scalar 1,024 | 142.4 | 89.7 | 1.59× faster |
| Arguments: empty like shape | 8 × 3, float64 | 388.2 | 243.6 | 1.59× faster |
| Output reuse: invert | 512 × 3, int64 | 666.1 | 413.0 | 1.61× faster |
| Array protocol: unpickle | 1,024 int64 elements | 3,280.0 | 2,018.0 | 1.63× faster |
| zeros | 3 elements | 169.6 | 104.3 | 1.63× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 1,377.9 | 847.1 | 1.63× faster |
| empty | 3 elements | 168.4 | 103.5 | 1.63× faster |
| Output reuse: trunc | 512 × 3, float64 | 764.5 | 469.2 | 1.63× faster |
| trunc | 1,024 elements | 652.4 | 400.1 | 1.63× faster |
| Arguments: stack dtype | 512 × 3, float64 | 3,635.0 | 2,228.8 | 1.63× faster |
| rint | 1,024 elements | 609.7 | 373.1 | 1.63× faster |
| log | 1,024 elements | 6,075.2 | 3,695.6 | 1.64× faster |
| Output reuse: log | 8 × 3, float64 | 536.4 | 325.9 | 1.65× faster |
| integer subtract | 1,024 elements, int64 | 701.4 | 426.1 | 1.65× faster |
| Arguments: round decimals | 8 × 3, float64 | 2,140.9 | 1,291.4 | 1.66× faster |
| Output reuse: right shift | 512 × 3, int64 | 1,217.1 | 733.6 | 1.66× faster |
| Output reuse: log | 512 × 3, float64 | 8,888.2 | 5,340.8 | 1.66× faster |
| in-place floor divide | 1,024 elements | 2,017.5 | 1,208.0 | 1.67× faster |
| Output reuse: abs | 512 × 3, float64 | 777.9 | 465.3 | 1.67× faster |
| Output reuse: subtract | 512 × 3, float64 | 940.7 | 560.8 | 1.68× faster |
| subtract | 1,024 elements | 836.0 | 497.8 | 1.68× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 17,186.5 | 10,198.5 | 1.69× faster |
| empty | 1,024 elements | 200.8 | 119.1 | 1.69× faster |
| Output reuse: remainder | 8 × 3, float64 | 828.9 | 491.1 | 1.69× faster |
| add | 3 elements | 384.2 | 226.1 | 1.70× faster |
| not equal | 1,024 elements | 584.8 | 343.8 | 1.70× faster |
| random.rand | 1,024 elements | 6,183.4 | 3,632.3 | 1.70× faster |
| Arguments: bincount weights | 8 elements | 530.8 | 311.2 | 1.71× faster |
| ndim | 3 elements | 181.5 | 106.2 | 1.71× faster |
| ndim | 1,024 elements | 181.1 | 105.7 | 1.71× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,255.5 | 1,898.5 | 1.71× faster |
| Output reuse: multiply | 512 × 3, float64 | 950.8 | 553.5 | 1.72× faster |
| Output reuse: exp | 512 × 3, float64 | 8,693.5 | 5,050.9 | 1.72× faster |
| Output reuse: rint | 512 × 3, float64 | 750.4 | 435.9 | 1.72× faster |
| Array method: astype | 1,024 elements | 811.4 | 468.7 | 1.73× faster |
| equal | 1,024 elements | 562.2 | 324.3 | 1.73× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 1,234.4 | 711.0 | 1.74× faster |
| Array protocol: unpickle | 3 int64 elements | 2,800.4 | 1,608.9 | 1.74× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 1,627.0 | 930.0 | 1.75× faster |
| exp | 1,024 elements | 5,987.6 | 3,407.5 | 1.76× faster |
| Output reuse: exp | 8 × 3, float64 | 536.5 | 304.7 | 1.76× faster |
| Output reuse: clip | 512 × 3, float64 | 2,502.0 | 1,418.4 | 1.76× faster |
| less equal | 1,024 elements | 563.1 | 318.7 | 1.77× faster |
| Arguments: astype dtype | 512 × 3, float64 | 1,035.4 | 584.3 | 1.77× faster |
| greater | 1,024 elements | 562.6 | 317.3 | 1.77× faster |
| Array method: min | 1,024 elements | 715.4 | 403.3 | 1.77× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,631.0 | 918.5 | 1.78× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 885.0 | 498.0 | 1.78× faster |
| Array method: max | 1,024 elements | 715.9 | 402.8 | 1.78× faster |
| empty like | 3 elements | 279.0 | 156.9 | 1.78× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 958.5 | 539.0 | 1.78× faster |
| integer add | 1,024 elements, int64 | 681.8 | 383.3 | 1.78× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,224.5 | 1,809.5 | 1.78× faster |
| isinf | 1,024 elements | 583.9 | 326.3 | 1.79× faster |
| array | 3 elements | 336.7 | 187.2 | 1.80× faster |
| multiply | 3 elements | 385.1 | 213.6 | 1.80× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,400.0 | 1,881.5 | 1.81× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 16,989.0 | 9,396.5 | 1.81× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 5,148.0 | 2,841.5 | 1.81× faster |
| arcsinh | 3 elements | 401.2 | 220.6 | 1.82× faster |
| size | 3 elements | 221.6 | 121.8 | 1.82× faster |
| fabs | 3 elements | 363.1 | 199.5 | 1.82× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,226.0 | 673.0 | 1.82× faster |
| size | 1,024 elements | 221.6 | 121.6 | 1.82× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 2,174.5 | 1,192.6 | 1.82× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 2,187.0 | 1,198.0 | 1.83× faster |
| greater equal | 1,024 elements | 576.5 | 315.5 | 1.83× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 5,117.0 | 2,796.0 | 1.83× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 4,082.0 | 2,228.5 | 1.83× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,679.0 | 915.5 | 1.83× faster |
| integer operator.add | 1,024 elements, int64 | 740.1 | 403.3 | 1.84× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,533.5 | 834.5 | 1.84× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,918.5 | 2,673.5 | 1.84× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 913.5 | 495.0 | 1.85× faster |
| less | 1,024 elements | 587.6 | 318.2 | 1.85× faster |
| bincount | 3 elements | 356.0 | 192.3 | 1.85× faster |
| Output reuse: signbit | 512 × 3, float64 | 616.3 | 332.9 | 1.85× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,885.5 | 2,636.0 | 1.85× faster |
| sinh | 3 elements | 395.2 | 212.0 | 1.86× faster |
| fromiter | 3 elements | 542.8 | 291.0 | 1.87× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 9,094.0 | 4,874.0 | 1.87× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 1,707.5 | 914.5 | 1.87× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,251.0 | 670.0 | 1.87× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,579.5 | 845.5 | 1.87× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,562.5 | 836.0 | 1.87× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 9,201.5 | 4,912.0 | 1.87× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,306.5 | 697.0 | 1.87× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 2,226.0 | 1,187.0 | 1.88× faster |
| subtract | 3 elements | 386.8 | 206.0 | 1.88× faster |
| Array method: copy | 3 elements | 241.7 | 128.6 | 1.88× faster |
| signbit | 1,024 elements | 534.0 | 283.6 | 1.88× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 17,459.0 | 9,265.5 | 1.88× faster |
| Output reuse: isinf | 512 × 3, float64 | 680.7 | 361.0 | 1.89× faster |
| frombuffer.writable | 1,024 elements | 237.4 | 125.9 | 1.89× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 2,196.0 | 1,162.0 | 1.89× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,036.0 | 548.0 | 1.89× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,584.0 | 837.5 | 1.89× faster |
| Output reuse: negative | 512 × 3, float64 | 777.9 | 411.0 | 1.89× faster |
| nvarray | 1,024 elements | 376.1 | 197.8 | 1.90× faster |
| Array method: flatten | 3 elements | 246.7 | 129.7 | 1.90× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 508.2 | 267.1 | 1.90× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,443.0 | 757.0 | 1.91× faster |
| Output reuse: arctan | 8 × 3, float64 | 538.3 | 281.9 | 1.91× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,119.5 | 586.0 | 1.91× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,476.5 | 772.0 | 1.91× faster |
| Output reuse: arcsin | 8 × 3, float64 | 537.5 | 280.9 | 1.91× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 393.2 | 205.2 | 1.92× faster |
| rint | 3 elements | 358.6 | 186.9 | 1.92× faster |
| Arguments: empty like shape | 512 × 3, float64 | 469.5 | 244.7 | 1.92× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 4,293.5 | 2,237.5 | 1.92× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,479.5 | 770.0 | 1.92× faster |
| 3D vector addition | pre-existing rows | 414.9 | 215.2 | 1.93× faster |
| Output reuse: log1p | 8 × 3, float64 | 577.4 | 299.4 | 1.93× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 3,954.2 | 2,048.1 | 1.93× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 25,817.2 | 13,368.3 | 1.93× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 25,960.2 | 13,436.6 | 1.93× faster |
| 2D vector addition | pre-existing rows | 414.8 | 213.8 | 1.94× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,337.5 | 689.0 | 1.94× faster |
| expm1 | 3 elements | 375.1 | 193.1 | 1.94× faster |
| concatenate | 1,024 elements | 1,049.7 | 538.9 | 1.95× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 795.9 | 408.5 | 1.95× faster |
| squeeze | 1 × 16 × 64 | 284.3 | 145.7 | 1.95× faster |
| log10 | 3 elements | 381.6 | 195.1 | 1.96× faster |
| Output reuse: isfinite | 512 × 3, float64 | 699.6 | 357.6 | 1.96× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 984.4 | 503.0 | 1.96× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,460.5 | 746.0 | 1.96× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 3,932.0 | 2,007.5 | 1.96× faster |
| log1p | 3 elements | 379.7 | 193.5 | 1.96× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 3,241.5 | 1,651.0 | 1.96× faster |
| Output reuse: log2 | 8 × 3, float64 | 565.4 | 287.8 | 1.96× faster |
| column stack | 1,024 elements | 2,794.9 | 1,422.5 | 1.96× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,523.5 | 773.5 | 1.97× faster |
| Arguments: tobytes order | 512 × 3, float64 | 933.7 | 473.5 | 1.97× faster |
| Array protocol: pickle | 1,024 int64 elements | 4,659.3 | 2,359.1 | 1.98× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 3,871.0 | 1,957.5 | 1.98× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 26,629.8 | 13,462.2 | 1.98× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,440.5 | 728.0 | 1.98× faster |
| interp.periodic | 1,024 elements | 38,158.4 | 19,282.9 | 1.98× faster |
| where(condition): 1d | 512 elements | 1,457.1 | 735.4 | 1.98× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,370.5 | 691.0 | 1.98× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,668.0 | 839.5 | 1.99× faster |
| logical xor | 3 elements | 383.0 | 192.3 | 1.99× faster |
| sin out | 8 elements | 440.1 | 220.9 | 1.99× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 3,979.5 | 1,996.5 | 1.99× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,011.0 | 2,011.5 | 1.99× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,113.5 | 2,062.0 | 1.99× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,117.5 | 559.5 | 2.00× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,019.0 | 1,511.5 | 2.00× faster |
| Output reuse: expm1 | 8 × 3, float64 | 562.4 | 281.1 | 2.00× faster |
| empty like | 1,024 elements | 313.3 | 156.5 | 2.00× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 1,400.7 | 699.5 | 2.00× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,130.0 | 2,061.5 | 2.00× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,524.5 | 760.5 | 2.00× faster |
| arctan | 3 elements | 373.3 | 186.2 | 2.00× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,601.5 | 798.0 | 2.01× faster |
| abs | 1,024 elements | 597.3 | 297.4 | 2.01× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 1,009.5 | 502.5 | 2.01× faster |
| log | 3 elements | 373.0 | 185.3 | 2.01× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,517.5 | 753.5 | 2.01× faster |
| Arguments: fromiter count | 8 Python integers | 726.6 | 360.5 | 2.02× faster |
| arcsin | 3 elements | 373.5 | 185.2 | 2.02× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 509.6 | 252.5 | 2.02× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 1,992.0 | 987.0 | 2.02× faster |
| Output reuse: concatenate | 512 × 3, float64 | 5,456.1 | 2,703.2 | 2.02× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,949.5 | 1,461.0 | 2.02× faster |
| log2 | 3 elements | 376.1 | 186.1 | 2.02× faster |
| 2D vector component-wise multiplication | pre-existing rows | 412.8 | 204.1 | 2.02× faster |
| frombuffer.writable | 3 elements | 254.6 | 125.8 | 2.02× faster |
| Output reuse: greater equal | 512 × 3, float64 | 817.5 | 403.9 | 2.02× faster |
| 3D vector component-wise multiplication | pre-existing rows | 415.3 | 205.0 | 2.03× faster |
| integer greater | 1,024 elements, int64 | 677.8 | 334.2 | 2.03× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,514.0 | 746.0 | 2.03× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,532.5 | 753.0 | 2.04× faster |
| integer add | 3 elements, int64 | 378.0 | 185.4 | 2.04× faster |
| logical or | 3 elements | 387.6 | 189.9 | 2.04× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 9,175.0 | 4,489.5 | 2.04× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,999.5 | 1,467.5 | 2.04× faster |
| Output reuse: greater | 512 × 3, float64 | 821.5 | 401.3 | 2.05× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,629.5 | 793.0 | 2.05× faster |
| integer less | 1,024 elements, int64 | 682.7 | 332.1 | 2.06× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 3,258.5 | 1,585.0 | 2.06× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,429.5 | 2,637.5 | 2.06× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,172.0 | 2,026.5 | 2.06× faster |
| 3D vector subtraction | pre-existing rows | 409.0 | 198.3 | 2.06× faster |
| integer less equal | 1,024 elements, int64 | 684.2 | 330.9 | 2.07× faster |
| 2D vector subtraction | pre-existing rows | 408.2 | 197.3 | 2.07× faster |
| random.uniform | 1,024 elements | 7,754.3 | 3,745.3 | 2.07× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 979.0 | 472.5 | 2.07× faster |
| arctan2 | 3 elements | 416.2 | 200.7 | 2.07× faster |
| integer greater equal | 1,024 elements, int64 | 686.3 | 330.8 | 2.07× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 442.0 | 212.9 | 2.08× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,853.0 | 892.0 | 2.08× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 3,575.0 | 1,720.5 | 2.08× faster |
| integer multiply | 3 elements, int64 | 376.0 | 180.8 | 2.08× faster |
| integer divmod | 3 elements, int64 | 948.7 | 455.8 | 2.08× faster |
| absolute | 1,024 elements | 618.4 | 296.9 | 2.08× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,516.0 | 2,642.0 | 2.09× faster |
| integer mod | 3 elements, int64 | 398.4 | 190.0 | 2.10× faster |
| cumprod | 1,024 elements | 5,312.4 | 2,533.2 | 2.10× faster |
| integer remainder | 3 elements, int64 | 398.3 | 189.8 | 2.10× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 9,226.0 | 4,394.0 | 2.10× faster |
| radians | 3 elements | 337.3 | 160.6 | 2.10× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,301.0 | 619.0 | 2.10× faster |
| log1p | 1,024 elements | 8,343.0 | 3,963.2 | 2.11× faster |
| Output reuse: divide | 8 × 3, float64 | 640.4 | 304.2 | 2.11× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 1,050.5 | 498.0 | 2.11× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 3,902.5 | 1,848.5 | 2.11× faster |
| operator.divmod | 3 elements | 1,009.4 | 477.6 | 2.11× faster |
| Array method: astype | 3 elements | 308.8 | 146.1 | 2.11× faster |
| integer floor divide | 3 elements, int64 | 399.1 | 188.7 | 2.11× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 683.5 | 322.5 | 2.12× faster |
| deg2rad | 3 elements | 340.4 | 160.5 | 2.12× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 1,394.0 | 656.5 | 2.12× faster |
| Array method: copy | 1,024 elements | 415.7 | 195.7 | 2.12× faster |
| Output reuse: radians | 8 × 3, float64 | 412.8 | 194.3 | 2.12× faster |
| Arguments: transpose axes | 8 × 3, float64 | 465.3 | 219.0 | 2.12× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,894.9 | 891.5 | 2.13× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,234.0 | 580.5 | 2.13× faster |
| Array method: flatten | 1,024 elements | 426.8 | 200.3 | 2.13× faster |
| Arguments: transpose axes | 512 × 3, float64 | 464.6 | 217.9 | 2.13× faster |
| Arguments: astype dtype | 8 × 3, float64 | 349.0 | 163.3 | 2.14× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,202.0 | 562.0 | 2.14× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 442.0 | 206.5 | 2.14× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 433.5 | 202.0 | 2.15× faster |
| Output reuse: concatenate | 8 × 3, float64 | 820.7 | 382.1 | 2.15× faster |
| floor divide | 1,024 elements | 9,101.1 | 4,233.8 | 2.15× faster |
| where(condition): 1d | 8 elements | 374.7 | 173.8 | 2.16× faster |
| bitwise not | 1,024 elements | 577.2 | 267.7 | 2.16× faster |
| integer operator.multiply | 1,024 elements, int64 | 842.7 | 390.6 | 2.16× faster |
| diff | 1,024 elements | 2,101.8 | 974.1 | 2.16× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 1,011.0 | 468.5 | 2.16× faster |
| result type | 1,024 elements | 199.1 | 92.2 | 2.16× faster |
| Output reuse: square | 512 × 3, float64 | 756.8 | 350.2 | 2.16× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,252.5 | 1,505.0 | 2.16× faster |
| bitwise invert | 1,024 elements | 579.8 | 267.9 | 2.16× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,042.5 | 480.8 | 2.17× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,792.5 | 1,748.5 | 2.17× faster |
| integer operator.less equal | 1,024 elements, int64 | 707.8 | 326.3 | 2.17× faster |
| Output reuse: add | 8 × 3, float64 | 652.5 | 300.5 | 2.17× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,239.0 | 570.5 | 2.17× faster |
| right shift | 3 elements | 375.6 | 172.9 | 2.17× faster |
| transpose | 16 × 64 | 359.9 | 165.6 | 2.17× faster |
| invert | 1,024 elements | 581.4 | 267.5 | 2.17× faster |
| integer operator.less | 1,024 elements, int64 | 705.6 | 324.3 | 2.18× faster |
| frombuffer | 3 elements | 251.4 | 115.5 | 2.18× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 50,161.0 | 23,011.0 | 2.18× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 410.0 | 188.0 | 2.18× faster |
| power | 1,024 elements | 17,123.7 | 7,846.8 | 2.18× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,721.0 | 1,704.5 | 2.18× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 903.0 | 413.5 | 2.18× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 445.5 | 204.0 | 2.18× faster |
| vector norm: ord=2, axis=0 | 512 elements | 2,324.5 | 1,063.3 | 2.19× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,223.0 | 559.0 | 2.19× faster |
| pow | 1,024 elements | 17,147.3 | 7,835.1 | 2.19× faster |
| Output reuse: log10 | 8 × 3, float64 | 629.9 | 287.7 | 2.19× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,351.0 | 1,530.5 | 2.19× faster |
| integer equal | 1,024 elements, int64 | 610.0 | 278.6 | 2.19× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,317.0 | 601.5 | 2.19× faster |
| copy | 3 elements | 437.9 | 199.6 | 2.19× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,246.0 | 567.0 | 2.20× faster |
| frombuffer | 1,024 elements | 252.2 | 114.7 | 2.20× faster |
| where | 1,024 elements | 1,678.0 | 763.0 | 2.20× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,478.0 | 672.0 | 2.20× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,701.0 | 1,228.0 | 2.20× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 3,356.0 | 1,525.5 | 2.20× faster |
| degrees | 3 elements | 338.6 | 153.9 | 2.20× faster |
| exp | 3 elements | 404.1 | 183.6 | 2.20× faster |
| searchsorted | 1,024 elements | 13,620.4 | 6,167.4 | 2.21× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,268.0 | 574.0 | 2.21× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,749.5 | 1,244.5 | 2.21× faster |
| integer subtract | 3 elements, int64 | 375.9 | 170.0 | 2.21× faster |
| Output reuse: subtract | 8 × 3, float64 | 646.9 | 292.4 | 2.21× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 3,393.5 | 1,530.0 | 2.22× faster |
| Arguments: take clip | 512 × 3, float64 | 2,510.3 | 1,131.5 | 2.22× faster |
| fmax | 1,024 elements | 785.2 | 353.8 | 2.22× faster |
| rad2deg | 3 elements | 337.7 | 152.0 | 2.22× faster |
| integer power | 3 elements, int64 | 375.3 | 168.4 | 2.23× faster |
| left shift | 3 elements | 381.8 | 171.2 | 2.23× faster |
| integer pow | 3 elements, int64 | 375.8 | 168.5 | 2.23× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,428.5 | 640.5 | 2.23× faster |
| fmin | 1,024 elements | 770.8 | 345.5 | 2.23× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 419.5 | 188.0 | 2.23× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 679.0 | 304.0 | 2.23× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 50,470.5 | 22,572.0 | 2.24× faster |
| reshape | 1,024 elements | 651.1 | 291.1 | 2.24× faster |
| integer operator.greater | 1,024 elements, int64 | 729.1 | 325.8 | 2.24× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 426.0 | 190.0 | 2.24× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,417.5 | 1,522.0 | 2.25× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,329.5 | 591.0 | 2.25× faster |
| integer operator.invert | 1,024 elements, int64 | 587.0 | 260.9 | 2.25× faster |
| Arguments: interp period | 512 elements | 16,988.6 | 7,531.2 | 2.26× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,233.5 | 546.5 | 2.26× faster |
| Output reuse: multiply | 8 × 3, float64 | 652.8 | 289.1 | 2.26× faster |
| arcsinh | 1,024 elements | 17,280.1 | 7,641.6 | 2.26× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,946.5 | 1,301.5 | 2.26× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 481.5 | 212.5 | 2.27× faster |
| integer operator.greater equal | 1,024 elements, int64 | 740.4 | 326.7 | 2.27× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,047.5 | 1,344.0 | 2.27× faster |
| argmax | 1,024 elements | 1,179.5 | 518.8 | 2.27× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 673.0 | 296.0 | 2.27× faster |
| Output reuse: less equal | 512 × 3, float64 | 815.8 | 358.8 | 2.27× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,961.0 | 1,302.0 | 2.27× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 559.2 | 245.6 | 2.28× faster |
| ceil | 3 elements | 350.5 | 153.6 | 2.28× faster |
| bitwise xor | 3 elements | 373.7 | 163.6 | 2.28× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,329.0 | 1,892.0 | 2.29× faster |
| concatenate | 3 elements | 599.8 | 261.9 | 2.29× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,289.5 | 563.0 | 2.29× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,954.0 | 853.0 | 2.29× faster |
| Output reuse: not equal | 512 × 3, float64 | 813.1 | 354.7 | 2.29× faster |
| all | 1,024 elements | 2,009.9 | 875.6 | 2.30× faster |
| Output reuse: less | 512 × 3, float64 | 818.1 | 356.2 | 2.30× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 18,935.0 | 8,241.0 | 2.30× faster |
| Output reuse: equal | 512 × 3, float64 | 821.3 | 357.4 | 2.30× faster |
| multiply | 1,024 elements | 808.9 | 351.8 | 2.30× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,474.5 | 640.5 | 2.30× faster |
| signbit | 3 elements | 364.6 | 158.3 | 2.30× faster |
| integer operator.true divide | 1,024 elements, int64 | 3,532.0 | 1,532.8 | 2.30× faster |
| hypot | 3 elements | 392.7 | 170.4 | 2.30× faster |
| integer not equal | 1,024 elements, int64 | 631.1 | 273.8 | 2.30× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 17,133.0 | 7,430.5 | 2.31× faster |
| square | 1,024 elements | 624.9 | 271.0 | 2.31× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 4,194.0 | 1,818.5 | 2.31× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 18,966.5 | 8,223.5 | 2.31× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,632.5 | 1,573.0 | 2.31× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,225.0 | 1,396.0 | 2.31× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 890.0 | 385.0 | 2.31× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,538.5 | 1,530.5 | 2.31× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 26,500.1 | 11,439.3 | 2.32× faster |
| nonzero | 3 elements | 502.2 | 216.6 | 2.32× faster |
| Array protocol: pickle | 3 int64 elements | 4,226.7 | 1,822.7 | 2.32× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 18,346.0 | 7,906.0 | 2.32× faster |
| bitwise or | 3 elements | 378.8 | 163.2 | 2.32× faster |
| integer operator.negative | 1,024 elements, int64 | 891.7 | 383.9 | 2.32× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 17,209.0 | 7,406.5 | 2.32× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 4,600.5 | 1,978.0 | 2.33× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,341.0 | 576.0 | 2.33× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 4,587.0 | 1,969.5 | 2.33× faster |
| integer operator.remainder | 3 elements, int64 | 422.7 | 181.2 | 2.33× faster |
| integer absolute | 1,024 elements, int64 | 612.7 | 262.3 | 2.34× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 18,271.5 | 7,822.0 | 2.34× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,447.5 | 619.5 | 2.34× faster |
| floor | 3 elements | 350.6 | 149.6 | 2.34× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,871.5 | 2,078.5 | 2.34× faster |
| integer abs | 1,024 elements, int64 | 611.2 | 260.7 | 2.34× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 1,776.5 | 757.5 | 2.35× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 12,769.0 | 5,444.5 | 2.35× faster |
| unravel index | 3 elements | 748.2 | 318.3 | 2.35× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,300.5 | 553.0 | 2.35× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,265.5 | 537.5 | 2.35× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 3,309.7 | 1,405.7 | 2.35× faster |
| copysign | 3 elements | 396.0 | 168.1 | 2.36× faster |
| bitwise xor | 1,024 elements | 688.5 | 292.1 | 2.36× faster |
| bitwise and | 3 elements | 378.4 | 160.4 | 2.36× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 1,140.0 | 482.9 | 2.36× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,763.5 | 2,017.5 | 2.36× faster |
| Output reuse: logical not | 8 × 3, float64 | 412.5 | 174.6 | 2.36× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 17,217.5 | 7,280.0 | 2.37× faster |
| atleast 1d | 3 elements | 243.9 | 103.1 | 2.37× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 938.0 | 396.5 | 2.37× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,835.5 | 1,198.5 | 2.37× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 3,798.5 | 1,605.0 | 2.37× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 17,229.0 | 7,274.0 | 2.37× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 17,445.0 | 7,362.5 | 2.37× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,341.0 | 565.5 | 2.37× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,950.5 | 1,244.0 | 2.37× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,138.5 | 1,744.5 | 2.37× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 849.5 | 357.0 | 2.38× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,304.0 | 548.0 | 2.38× faster |
| atleast 2d | 3 elements | 467.4 | 196.3 | 2.38× faster |
| atleast 1d | 1,024 elements | 244.6 | 102.7 | 2.38× faster |
| tan | 3 elements | 355.6 | 149.3 | 2.38× faster |
| isnan | 3 elements | 376.8 | 158.2 | 2.38× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,595.5 | 669.5 | 2.38× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,387.0 | 582.0 | 2.38× faster |
| Output reuse: isnan | 512 × 3, float64 | 645.7 | 270.8 | 2.38× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,326.0 | 555.5 | 2.39× faster |
| isnan | 1,024 elements | 561.4 | 235.0 | 2.39× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,147.5 | 1,734.0 | 2.39× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 18,770.0 | 7,847.0 | 2.39× faster |
| atleast 2d | 1,024 elements | 469.6 | 196.1 | 2.39× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,355.5 | 566.0 | 2.39× faster |
| sqrt out | 8 elements | 383.9 | 160.2 | 2.40× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,966.0 | 820.0 | 2.40× faster |
| integer operator.multiply | 3 elements, int64 | 406.0 | 169.3 | 2.40× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 2,526.7 | 1,053.0 | 2.40× faster |
| integer operator.add | 3 elements, int64 | 411.3 | 171.3 | 2.40× faster |
| isinf | 3 elements | 377.7 | 157.2 | 2.40× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,295.5 | 538.5 | 2.41× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 1,447.2 | 601.4 | 2.41× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,815.5 | 1,585.5 | 2.41× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,275.5 | 530.0 | 2.41× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,933.0 | 1,633.0 | 2.41× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,554.0 | 1,889.5 | 2.41× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 18,792.5 | 7,782.0 | 2.41× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 866.0 | 358.5 | 2.42× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,338.5 | 554.0 | 2.42× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,445.0 | 598.0 | 2.42× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,348.5 | 558.0 | 2.42× faster |
| transpose | 1 × 3 | 359.9 | 148.9 | 2.42× faster |
| isfinite | 3 elements | 380.6 | 157.4 | 2.42× faster |
| trunc | 3 elements | 374.2 | 154.7 | 2.42× faster |
| bitwise and | 1,024 elements | 701.4 | 289.8 | 2.42× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 17,908.0 | 7,397.0 | 2.42× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,154.0 | 476.5 | 2.42× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,259.0 | 1,344.5 | 2.42× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 19,551.0 | 8,064.5 | 2.42× faster |
| shape | 1,024 elements | 203.2 | 83.8 | 2.42× faster |
| Arguments: tobytes order | 8 × 3, float64 | 369.1 | 152.2 | 2.43× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,301.0 | 536.0 | 2.43× faster |
| 3D vector component-wise division | pre-existing rows | 398.1 | 164.0 | 2.43× faster |
| right shift | 1,024 elements | 760.8 | 313.3 | 2.43× faster |
| fmin.different | 1,024 elements | 719.1 | 296.0 | 2.43× faster |
| divmod | 3 elements | 935.5 | 384.7 | 2.43× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,963.5 | 807.0 | 2.43× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 909.5 | 373.0 | 2.44× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,421.0 | 1,403.0 | 2.44× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,886.5 | 2,003.0 | 2.44× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 939.0 | 384.4 | 2.44× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,358.5 | 555.0 | 2.45× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,259.5 | 1,740.0 | 2.45× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 16,916.0 | 6,907.0 | 2.45× faster |
| shape | 3 elements | 203.4 | 83.0 | 2.45× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,315.5 | 536.5 | 2.45× faster |
| bitwise not | 3 elements | 341.1 | 139.1 | 2.45× faster |
| logical and | 3 elements | 386.9 | 157.7 | 2.45× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 3,525.5 | 1,436.0 | 2.46× faster |
| random.randint | 1,024 elements | 11,579.8 | 4,716.5 | 2.46× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 25,729.5 | 10,475.5 | 2.46× faster |
| integer less | 3 elements, int64 | 382.5 | 155.7 | 2.46× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,472.0 | 599.0 | 2.46× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,390.5 | 565.5 | 2.46× faster |
| sin | 3 elements | 356.3 | 144.9 | 2.46× faster |
| cos | 3 elements | 353.9 | 143.8 | 2.46× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,309.5 | 531.5 | 2.46× faster |
| integer not equal | 3 elements, int64 | 379.2 | 153.9 | 2.46× faster |
| integer less equal | 3 elements, int64 | 379.5 | 153.9 | 2.47× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 2,247.7 | 911.3 | 2.47× faster |
| 2D vector component-wise division | pre-existing rows | 398.1 | 161.3 | 2.47× faster |
| Output reuse: vecdot | 8 × 3, float64 | 913.5 | 369.9 | 2.47× faster |
| bitwise invert | 3 elements | 342.3 | 138.6 | 2.47× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,946.5 | 2,002.5 | 2.47× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,307.0 | 529.0 | 2.47× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 18,931.0 | 7,661.0 | 2.47× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 18,733.5 | 7,580.5 | 2.47× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 19,653.5 | 7,944.0 | 2.47× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,260.0 | 509.0 | 2.48× faster |
| arctan | 1,024 elements | 6,203.9 | 2,505.1 | 2.48× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,382.0 | 558.0 | 2.48× faster |
| invert | 3 elements | 341.3 | 137.8 | 2.48× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,355.0 | 547.0 | 2.48× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 879.5 | 355.0 | 2.48× faster |
| Output reuse: sign | 8 × 3, float64 | 419.1 | 169.1 | 2.48× faster |
| isscalar | 3 elements | 675.1 | 272.0 | 2.48× faster |
| isscalar | 1,024 elements | 678.9 | 273.3 | 2.48× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,964.5 | 1,593.5 | 2.49× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 1,297.5 | 521.5 | 2.49× faster |
| diagonal | 1 × 3 | 609.1 | 244.8 | 2.49× faster |
| vstack | 1,024 elements | 2,338.5 | 939.6 | 2.49× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 5,016.5 | 2,015.0 | 2.49× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,219.5 | 2,095.0 | 2.49× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,758.5 | 1,107.0 | 2.49× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,866.5 | 748.7 | 2.49× faster |
| matmul | 1,024 elements | 831.2 | 333.2 | 2.49× faster |
| diagonal | 32 × 32 | 610.0 | 244.4 | 2.50× faster |
| integer operator.subtract | 3 elements, int64 | 405.2 | 162.3 | 2.50× faster |
| in-place right shift | 1,024 elements | 1,336.0 | 535.0 | 2.50× faster |
| integer equal | 3 elements, int64 | 380.6 | 152.4 | 2.50× faster |
| less | 3 elements | 391.6 | 156.8 | 2.50× faster |
| bitwise or | 1,024 elements | 699.5 | 280.0 | 2.50× faster |
| integer operator.equal | 1,024 elements, int64 | 670.0 | 268.1 | 2.50× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,881.5 | 1,553.0 | 2.50× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,256.5 | 2,102.5 | 2.50× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 8,284.5 | 3,311.5 | 2.50× faster |
| operator.floordiv | 3 elements | 429.8 | 171.8 | 2.50× faster |
| Output reuse: left shift | 512 × 3, int64 | 1,142.9 | 456.7 | 2.50× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,048.5 | 1,217.0 | 2.50× faster |
| around.decimals | 3 elements | 2,270.1 | 905.5 | 2.51× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,360.5 | 2,138.0 | 2.51× faster |
| arccos | 3 elements | 349.0 | 139.1 | 2.51× faster |
| Output reuse: ceil | 8 × 3, float64 | 402.6 | 160.3 | 2.51× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 1,312.0 | 522.0 | 2.51× faster |
| interp.unordered | 3 elements | 774.7 | 308.2 | 2.51× faster |
| Output reuse: arctan | 512 × 3, float64 | 8,891.8 | 3,536.0 | 2.51× faster |
| copysign | 1,024 elements | 1,246.3 | 495.5 | 2.52× faster |
| integer greater | 3 elements, int64 | 378.3 | 150.4 | 2.52× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 18,445.5 | 7,333.0 | 2.52× faster |
| arcsin | 1,024 elements | 6,195.7 | 2,462.1 | 2.52× faster |
| integer positive | 3 elements, int64 | 340.6 | 135.3 | 2.52× faster |
| integer operator.power | 3 elements, int64 | 395.5 | 157.1 | 2.52× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,116.0 | 1,237.5 | 2.52× faster |
| operator.right shift | 3 elements | 407.0 | 161.6 | 2.52× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 866.5 | 344.0 | 2.52× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 18,662.5 | 7,408.5 | 2.52× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,999.0 | 1,190.5 | 2.52× faster |
| logical and | 1,024 elements | 1,615.9 | 641.2 | 2.52× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 25,495.5 | 10,100.0 | 2.52× faster |
| where(condition): 2d | 512 × 2 | 5,561.0 | 2,200.1 | 2.53× faster |
| round.decimals | 3 elements | 2,258.7 | 893.3 | 2.53× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 26,858.0 | 10,622.0 | 2.53× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 3,800.5 | 1,503.0 | 2.53× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 946.0 | 374.0 | 2.53× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 8,257.5 | 3,264.5 | 2.53× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,124.5 | 444.5 | 2.53× faster |
| integer greater equal | 3 elements, int64 | 381.4 | 150.7 | 2.53× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,265.0 | 1,290.0 | 2.53× faster |
| result type | 3 elements | 204.6 | 80.8 | 2.53× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,146.0 | 452.0 | 2.54× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,768.5 | 2,273.5 | 2.54× faster |
| reshape | 3 elements | 674.9 | 265.9 | 2.54× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,142.0 | 449.5 | 2.54× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 4,125.5 | 1,623.5 | 2.54× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,898.5 | 1,140.5 | 2.54× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 19,026.0 | 7,484.5 | 2.54× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,314.5 | 517.0 | 2.54× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 1,172.5 | 461.0 | 2.54× faster |
| integer multiply | 1,024 elements, int64 | 799.2 | 314.2 | 2.54× faster |
| less equal | 3 elements | 388.7 | 152.8 | 2.54× faster |
| Output reuse: floor | 8 × 3, float64 | 402.6 | 158.2 | 2.54× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 733.2 | 288.0 | 2.55× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 4,365.0 | 1,713.5 | 2.55× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 890.5 | 349.5 | 2.55× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,441.5 | 2,134.5 | 2.55× faster |
| where(condition): 2d | 8 × 2 | 669.2 | 262.4 | 2.55× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 933.0 | 365.5 | 2.55× faster |
| not equal | 3 elements | 393.4 | 154.0 | 2.55× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 2,068.0 | 809.5 | 2.55× faster |
| interp | 3 elements | 770.6 | 301.6 | 2.56× faster |
| copy | 1,024 elements | 686.4 | 268.5 | 2.56× faster |
| add | 1,024 elements | 658.8 | 257.7 | 2.56× faster |
| equal | 3 elements | 394.0 | 153.8 | 2.56× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 5,610.0 | 2,187.0 | 2.57× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,147.5 | 1,226.5 | 2.57× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,345.0 | 1,303.0 | 2.57× faster |
| integer operator.absolute | 1,024 elements, int64 | 647.4 | 252.1 | 2.57× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,947.5 | 1,146.5 | 2.57× faster |
| integer minimum | 3 elements, int64 | 387.4 | 150.6 | 2.57× faster |
| greater | 3 elements | 391.1 | 152.0 | 2.57× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 5,122.5 | 1,989.0 | 2.58× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,231.5 | 1,253.5 | 2.58× faster |
| integer maximum | 3 elements, int64 | 384.4 | 149.1 | 2.58× faster |
| integer operator.bitwise or | 3 elements, int64 | 406.1 | 157.5 | 2.58× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,437.0 | 557.0 | 2.58× faster |
| operator.left shift | 3 elements | 412.3 | 159.7 | 2.58× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 18,014.0 | 6,974.0 | 2.58× faster |
| fmax | 3 elements | 441.0 | 170.6 | 2.58× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 26,254.0 | 10,138.5 | 2.59× faster |
| log2 | 1,024 elements | 7,411.4 | 2,861.5 | 2.59× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 18,002.0 | 6,947.5 | 2.59× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,386.5 | 535.0 | 2.59× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 21,149.5 | 8,160.5 | 2.59× faster |
| squared distance | 1,024 elements | 1,695.9 | 653.9 | 2.59× faster |
| Output reuse: sqrt | 8 × 3, float64 | 391.2 | 150.8 | 2.59× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 25,092.5 | 9,660.5 | 2.60× faster |
| flip | 1,024 elements | 408.6 | 157.3 | 2.60× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 25,895.5 | 9,966.5 | 2.60× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 732.8 | 282.0 | 2.60× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,872.0 | 1,104.0 | 2.60× faster |
| greater equal | 3 elements | 392.0 | 150.5 | 2.60× faster |
| unique: return counts | 512 elements | 12,519.5 | 4,799.4 | 2.61× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 24,765.0 | 9,492.0 | 2.61× faster |
| positive | 3 elements | 346.8 | 132.9 | 2.61× faster |
| sign | 3 elements | 352.9 | 135.2 | 2.61× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 25,416.0 | 9,721.0 | 2.61× faster |
| operator.xor | 3 elements | 407.2 | 155.6 | 2.62× faster |
| Output reuse: log2 | 512 × 3, float64 | 10,836.9 | 4,137.7 | 2.62× faster |
| pow | 3 elements | 439.0 | 167.6 | 2.62× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,331.0 | 507.5 | 2.62× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 24,916.0 | 9,497.0 | 2.62× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,329.0 | 1,268.5 | 2.62× faster |
| power | 3 elements | 439.6 | 167.5 | 2.62× faster |
| squeeze | 1 × 3 | 278.1 | 105.9 | 2.63× faster |
| Arguments: stack dtype | 8 × 3, float64 | 2,210.8 | 841.8 | 2.63× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,448.5 | 551.0 | 2.63× faster |
| integer abs | 3 elements, int64 | 342.6 | 130.3 | 2.63× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 5,666.5 | 2,155.0 | 2.63× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,299.0 | 494.0 | 2.63× faster |
| fmin | 3 elements | 437.3 | 166.3 | 2.63× faster |
| operator.right shift | 1,024 elements | 788.9 | 300.0 | 2.63× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,899.5 | 2,241.0 | 2.63× faster |
| integer operator.not equal | 1,024 elements, int64 | 696.5 | 264.5 | 2.63× faster |
| integer operator.bitwise and | 3 elements, int64 | 409.5 | 155.5 | 2.63× faster |
| flip | 3 elements | 407.0 | 154.5 | 2.63× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,195.5 | 1,211.5 | 2.64× faster |
| Output reuse: arcsin | 512 × 3, float64 | 9,290.6 | 3,520.8 | 2.64× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,374.0 | 520.5 | 2.64× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 26,298.0 | 9,959.0 | 2.64× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 394.3 | 149.3 | 2.64× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,330.0 | 503.0 | 2.64× faster |
| logical xor | 1,024 elements | 1,623.0 | 613.4 | 2.65× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,424.5 | 538.0 | 2.65× faster |
| Output reuse: log1p | 512 × 3, float64 | 12,891.2 | 4,867.0 | 2.65× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 13,098.5 | 4,936.0 | 2.65× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,484.5 | 2,064.0 | 2.66× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,340.0 | 503.5 | 2.66× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 23,812.5 | 8,946.5 | 2.66× faster |
| frombuffer.offset | 3 elements | 489.3 | 183.8 | 2.66× faster |
| integer absolute | 3 elements, int64 | 345.4 | 129.7 | 2.66× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,140.5 | 427.5 | 2.67× faster |
| Output reuse: signbit | 8 × 3, float64 | 394.7 | 147.9 | 2.67× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,373.0 | 513.5 | 2.67× faster |
| frombuffer.offset | 1,024 elements | 492.5 | 183.9 | 2.68× faster |
| Output reuse: invert | 8 × 3, int64 | 389.7 | 145.4 | 2.68× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,288.0 | 2,343.0 | 2.68× faster |
| Output reuse: isnan | 8 × 3, float64 | 406.3 | 151.2 | 2.69× faster |
| integer negative | 3 elements, int64 | 362.3 | 134.8 | 2.69× faster |
| arccos | 1,024 elements | 6,332.3 | 2,353.1 | 2.69× faster |
| Output reuse: rint | 8 × 3, float64 | 411.6 | 152.7 | 2.70× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,479.5 | 2,032.5 | 2.70× faster |
| Arguments: round decimals | 512 × 3, float64 | 3,971.8 | 1,473.1 | 2.70× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 3,710.0 | 1,373.5 | 2.70× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 19,084.0 | 7,064.0 | 2.70× faster |
| Output reuse: hypot | 8 × 3, float64 | 818.0 | 302.6 | 2.70× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 3,942.5 | 1,457.5 | 2.70× faster |
| minimum | 3 elements | 402.4 | 148.4 | 2.71× faster |
| arange | 3 elements | 354.3 | 130.5 | 2.71× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,060.5 | 1,494.0 | 2.72× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,330.5 | 2,327.5 | 2.72× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 1,138.5 | 418.5 | 2.72× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,411.0 | 2,356.5 | 2.72× faster |
| Output reuse: isneginf | 512 × 3, float64 | 2,041.4 | 750.2 | 2.72× faster |
| Output reuse: abs | 8 × 3, float64 | 404.7 | 148.7 | 2.72× faster |
| integer operator.invert | 3 elements, int64 | 361.0 | 132.6 | 2.72× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 18,963.5 | 6,963.5 | 2.72× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 24,505.0 | 8,994.5 | 2.72× faster |
| integer true divide | 3 elements, int64 | 827.6 | 303.7 | 2.73× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,337.0 | 2,324.0 | 2.73× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,373.5 | 503.5 | 2.73× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 23,634.0 | 8,652.0 | 2.73× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 705.0 | 258.0 | 2.73× faster |
| integer operator.equal | 3 elements, int64 | 405.9 | 148.4 | 2.74× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 952.5 | 348.0 | 2.74× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 23,209.5 | 8,466.5 | 2.74× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,137.0 | 414.0 | 2.75× faster |
| Output reuse: isfinite | 8 × 3, float64 | 409.2 | 148.9 | 2.75× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 18,626.0 | 6,777.0 | 2.75× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,477.6 | 536.2 | 2.76× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,135.5 | 412.0 | 2.76× faster |
| dot | 1,024 elements | 638.6 | 231.7 | 2.76× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,363.5 | 494.5 | 2.76× faster |
| Output reuse: positive | 8 × 3, float64 | 404.4 | 146.5 | 2.76× faster |
| maximum | 3 elements | 407.4 | 147.4 | 2.76× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,388.0 | 1,225.0 | 2.77× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,421.0 | 513.5 | 2.77× faster |
| array equal | 1,024 elements | 1,575.0 | 569.1 | 2.77× faster |
| integer operator.less | 3 elements, int64 | 407.5 | 147.0 | 2.77× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 700.0 | 252.5 | 2.77× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 4,513.0 | 1,626.0 | 2.78× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 751.0 | 270.5 | 2.78× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,972.0 | 710.0 | 2.78× faster |
| true divide | 3 elements | 370.2 | 133.1 | 2.78× faster |
| integer operator.greater | 3 elements, int64 | 406.1 | 146.0 | 2.78× faster |
| divide | 3 elements | 370.3 | 133.1 | 2.78× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,089.0 | 391.0 | 2.79× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 742.5 | 266.5 | 2.79× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 4,763.0 | 1,709.5 | 2.79× faster |
| stack | 3 elements | 1,914.4 | 686.8 | 2.79× faster |
| integer operator.less equal | 3 elements, int64 | 404.5 | 145.1 | 2.79× faster |
| Output reuse: arccos | 512 × 3, float64 | 9,582.7 | 3,435.1 | 2.79× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,456.5 | 1,239.0 | 2.79× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 760.5 | 272.5 | 2.79× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 4,603.5 | 1,648.5 | 2.79× faster |
| Arguments: take wrap | 512 × 3, float64 | 3,182.9 | 1,139.7 | 2.79× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,137.0 | 407.0 | 2.79× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 761.5 | 272.5 | 2.79× faster |
| Output reuse: fabs | 8 × 3, float64 | 410.7 | 146.9 | 2.80× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,502.4 | 537.1 | 2.80× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,786.5 | 2,067.5 | 2.80× faster |
| Arguments: take wrap | 8 × 3, float64 | 988.9 | 353.2 | 2.80× faster |
| array equiv | 1,024 elements | 1,893.5 | 676.2 | 2.80× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 18,542.5 | 6,613.0 | 2.80× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,476.0 | 526.0 | 2.81× faster |
| sqrt | 3 elements | 339.5 | 120.8 | 2.81× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1,259.5 | 448.0 | 2.81× faster |
| Output reuse: sign | 512 × 3, float64 | 1,633.5 | 580.2 | 2.82× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 18,497.5 | 6,566.5 | 2.82× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,512.0 | 536.3 | 2.82× faster |
| Output reuse: negative | 8 × 3, float64 | 422.1 | 149.7 | 2.82× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 4,724.5 | 1,674.5 | 2.82× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 1,218.0 | 431.6 | 2.82× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 19,086.0 | 6,759.0 | 2.82× faster |
| sort | 3 elements, non-monotonic | 795.2 | 281.5 | 2.82× faster |
| variable-count repeat | 512 elements, int64, contiguous | 14,897.0 | 5,271.5 | 2.83× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 2,123.4 | 750.9 | 2.83× faster |
| argwhere | 1,024 elements | 5,283.0 | 1,867.5 | 2.83× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,287.5 | 455.0 | 2.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,454.5 | 514.0 | 2.83× faster |
| variable-count repeat | 512 elements, float64, reversed | 15,470.5 | 5,467.0 | 2.83× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,374.5 | 485.5 | 2.83× faster |
| linspace: dtype=bool | 512 samples | 5,941.3 | 2,098.1 | 2.83× faster |
| mod | 3 elements | 411.9 | 145.4 | 2.83× faster |
| Output reuse: isinf | 8 × 3, float64 | 407.9 | 143.9 | 2.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,414.0 | 498.5 | 2.84× faster |
| remainder | 3 elements | 411.1 | 144.8 | 2.84× faster |
| minimum | 1,024 elements | 730.1 | 257.0 | 2.84× faster |
| Arguments: stack axis | 8 × 3, float64 | 2,302.8 | 810.3 | 2.84× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 22,938.5 | 8,069.5 | 2.84× faster |
| integer divide | 3 elements, int64 | 863.5 | 303.7 | 2.84× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 4,640.5 | 1,631.5 | 2.84× faster |
| around.decimals | 1,024 elements | 3,537.6 | 1,240.8 | 2.85× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 24,164.0 | 8,471.0 | 2.85× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,362.5 | 1,529.0 | 2.85× faster |
| maximum | 1,024 elements | 724.7 | 253.9 | 2.85× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,567.5 | 1,599.0 | 2.86× faster |
| operator.xor | 1,024 elements | 818.3 | 286.2 | 2.86× faster |
| fliplr | 1,024 elements | 344.0 | 120.3 | 2.86× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 3,979.0 | 1,391.0 | 2.86× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,940.5 | 1,027.0 | 2.86× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 724.5 | 253.0 | 2.86× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,187.5 | 414.5 | 2.86× faster |
| random.rand | 3 elements | 503.2 | 175.4 | 2.87× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 2,134.5 | 743.9 | 2.87× faster |
| variable-count repeat | 512 elements, float64, contiguous | 15,068.5 | 5,248.0 | 2.87× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,410.0 | 491.0 | 2.87× faster |
| Arguments: reshape copy | 8 × 3, float64 | 1,041.4 | 362.6 | 2.87× faster |
| Arguments: take clip | 8 × 3, float64 | 985.4 | 342.8 | 2.87× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,118.5 | 389.0 | 2.88× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,196.0 | 1,111.5 | 2.88× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 1,137.0 | 395.0 | 2.88× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 576.3 | 200.1 | 2.88× faster |
| variable-count repeat | 512 elements, int64, reversed | 15,825.0 | 5,493.0 | 2.88× faster |
| arange | 1,024 elements | 670.9 | 232.5 | 2.89× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,396.0 | 483.0 | 2.89× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,511.0 | 1,560.5 | 2.89× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 3,977.0 | 1,375.5 | 2.89× faster |
| hypot | 1,024 elements | 9,124.7 | 3,155.6 | 2.89× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,650.5 | 1,608.0 | 2.89× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 18,001.5 | 6,219.0 | 2.89× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,430.0 | 1,529.5 | 2.90× faster |
| integer operator.positive | 3 elements, int64 | 363.0 | 125.3 | 2.90× faster |
| fliplr | 3 elements | 351.7 | 121.2 | 2.90× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,454.0 | 1,534.5 | 2.90× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 23,281.5 | 8,011.0 | 2.91× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,524.9 | 524.0 | 2.91× faster |
| ones | 1,024 elements | 1,126.3 | 386.9 | 2.91× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,598.5 | 1,579.0 | 2.91× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 13,166.0 | 4,519.5 | 2.91× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 1,434.0 | 492.0 | 2.91× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,485.0 | 1,538.0 | 2.92× faster |
| 2D vector unary plus | pre-existing rows | 365.5 | 125.1 | 2.92× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,484.0 | 1,533.5 | 2.92× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,332.5 | 455.5 | 2.93× faster |
| round.decimals | 1,024 elements | 3,601.7 | 1,229.5 | 2.93× faster |
| 3D vector unary plus | pre-existing rows | 368.3 | 125.7 | 2.93× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,681.0 | 1,597.0 | 2.93× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 24,332.5 | 8,291.5 | 2.93× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 18,100.0 | 6,167.5 | 2.93× faster |
| integer operator.not equal | 3 elements, int64 | 423.3 | 144.2 | 2.94× faster |
| negative | 3 elements | 356.4 | 121.4 | 2.94× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,160.0 | 395.0 | 2.94× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,467.0 | 1,521.0 | 2.94× faster |
| linspace: dtype=float64 | 512 samples | 5,530.5 | 1,882.5 | 2.94× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,310.5 | 446.0 | 2.94× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,396.5 | 1,155.5 | 2.94× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,425.5 | 484.5 | 2.94× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,922.0 | 1,333.0 | 2.94× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,527.5 | 2,217.5 | 2.94× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 8,380.0 | 2,844.5 | 2.95× faster |
| column stack | 3 elements | 1,671.6 | 567.1 | 2.95× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 710.5 | 240.5 | 2.95× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,520.0 | 1,529.5 | 2.96× faster |
| logical not | 3 elements | 347.7 | 117.6 | 2.96× faster |
| vstack | 3 elements | 1,804.2 | 610.2 | 2.96× faster |
| floor divide | 3 elements | 426.5 | 144.2 | 2.96× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,434.5 | 2,175.0 | 2.96× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,240.7 | 419.2 | 2.96× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 1,145.5 | 387.0 | 2.96× faster |
| 3D vector absolute value | pre-existing rows | 361.9 | 122.2 | 2.96× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,457.5 | 492.0 | 2.96× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,326.0 | 447.5 | 2.96× faster |
| absolute | 3 elements | 362.7 | 122.4 | 2.96× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 1,141.5 | 385.0 | 2.96× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 3,551.5 | 1,197.5 | 2.97× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 4,548.5 | 1,533.0 | 2.97× faster |
| operator.matmul | 1,024 elements | 883.2 | 297.3 | 2.97× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,137.0 | 382.5 | 2.97× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,752.5 | 1,262.0 | 2.97× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 769.5 | 258.5 | 2.98× faster |
| 2D vector absolute value | pre-existing rows | 360.8 | 121.2 | 2.98× faster |
| abs | 3 elements | 363.5 | 122.1 | 2.98× faster |
| Arguments: index range | 512 × 3, float64 | 26,973.2 | 9,058.4 | 2.98× faster |
| flatnonzero | 3 elements | 901.6 | 302.4 | 2.98× faster |
| integer operator.absolute | 3 elements, int64 | 363.5 | 121.9 | 2.98× faster |
| sign | 1,024 elements | 1,202.3 | 402.9 | 2.98× faster |
| in-place floor divide | 3 elements | 980.5 | 328.5 | 2.98× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,268.0 | 423.5 | 2.99× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 8,221.5 | 2,745.0 | 3.00× faster |
| integer operator.negative | 3 elements, int64 | 381.7 | 127.4 | 3.00× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,803.0 | 1,269.0 | 3.00× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 5,228.9 | 1,741.0 | 3.00× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 722.0 | 240.0 | 3.01× faster |
| integer positive | 1,024 elements, int64 | 583.4 | 193.8 | 3.01× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 4,538.0 | 1,507.0 | 3.01× faster |
| integer operator.greater equal | 3 elements, int64 | 438.0 | 145.3 | 3.01× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,698.5 | 1,889.0 | 3.02× faster |
| linspace: dtype=int64 | 512 samples | 6,800.2 | 2,253.6 | 3.02× faster |
| diag | 3 elements | 1,051.5 | 348.4 | 3.02× faster |
| broadcast arrays | 1,024 elements | 1,078.1 | 356.8 | 3.02× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,397.5 | 462.5 | 3.02× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 766.0 | 253.5 | 3.02× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,261.0 | 417.0 | 3.02× faster |
| expm1 | 1,024 elements | 7,450.4 | 2,462.4 | 3.03× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,312.5 | 1,425.0 | 3.03× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,618.5 | 1,195.5 | 3.03× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 4,633.0 | 1,529.5 | 3.03× faster |
| broadcast arrays | 3 elements | 1,073.4 | 354.0 | 3.03× faster |
| bool | scalar 3 | 255.5 | 84.2 | 3.03× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,150.5 | 379.0 | 3.04× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 4,623.5 | 1,522.0 | 3.04× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 3,901.5 | 1,283.5 | 3.04× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,426.5 | 469.0 | 3.04× faster |
| count nonzero | 3 elements | 298.7 | 98.1 | 3.04× faster |
| logical not | 1,024 elements | 1,079.2 | 354.2 | 3.05× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,315.5 | 1,088.0 | 3.05× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,286.5 | 422.0 | 3.05× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 2,001.7 | 656.6 | 3.05× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,294.5 | 424.5 | 3.05× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,184.0 | 1,044.0 | 3.05× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,498.0 | 491.0 | 3.05× faster |
| Output reuse: divmod | 512 × 3, float64 | 14,915.9 | 4,885.8 | 3.05× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,922.0 | 956.5 | 3.05× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,323.5 | 433.0 | 3.06× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 21,595.0 | 7,063.5 | 3.06× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 1,162.0 | 380.0 | 3.06× faster |
| Output reuse: floor divide | 512 × 3, float64 | 13,646.0 | 4,458.6 | 3.06× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,350.5 | 441.0 | 3.06× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,600.5 | 1,501.0 | 3.06× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,980.0 | 1,296.5 | 3.07× faster |
| ix  | 1,024 elements | 1,848.6 | 602.0 | 3.07× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,837.5 | 1,247.5 | 3.08× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,919.5 | 1,271.0 | 3.08× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 728.0 | 236.0 | 3.08× faster |
| vecdot | 1,024 elements | 842.2 | 272.8 | 3.09× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,179.5 | 382.0 | 3.09× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,305.5 | 422.5 | 3.09× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,795.0 | 1,550.0 | 3.09× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,963.5 | 1,281.0 | 3.09× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 3,846.0 | 1,243.0 | 3.09× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,358.5 | 439.0 | 3.09× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 1,821.5 | 588.5 | 3.10× faster |
| left shift | 1,024 elements | 700.0 | 226.1 | 3.10× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,499.5 | 1,452.0 | 3.10× faster |
| bool | scalar 1,024 | 255.4 | 82.4 | 3.10× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,446.0 | 466.5 | 3.10× faster |
| ptp | 1,024 elements | 2,442.5 | 787.6 | 3.10× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,330.0 | 428.5 | 3.10× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,498.0 | 1,449.0 | 3.10× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,889.5 | 1,252.5 | 3.11× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 21,419.5 | 6,892.5 | 3.11× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 3,642.5 | 1,170.5 | 3.11× faster |
| Arguments: searchsorted right | 512 elements | 945.4 | 303.7 | 3.11× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,878.8 | 603.0 | 3.12× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,929.3 | 618.8 | 3.12× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,854.0 | 1,556.5 | 3.12× faster |
| isneginf | 1,024 elements | 1,741.5 | 558.0 | 3.12× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 3,650.5 | 1,169.5 | 3.12× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 668.1 | 214.0 | 3.12× faster |
| Output reuse: round | 512 × 3, float64 | 1,384.4 | 443.0 | 3.13× faster |
| inner | 1,024 elements | 879.9 | 281.4 | 3.13× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,295.0 | 414.0 | 3.13× faster |
| Array method: prod | 1,024 elements | 1,720.3 | 549.6 | 3.13× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,316.5 | 420.5 | 3.13× faster |
| eye | 2 × 2 | 1,040.7 | 332.4 | 3.13× faster |
| Arguments: unique equal nan | 512 elements | 11,860.2 | 3,786.3 | 3.13× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,490.5 | 1,750.5 | 3.14× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,511.8 | 481.8 | 3.14× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 1,047.0 | 333.6 | 3.14× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,353.0 | 431.0 | 3.14× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 360.9 | 114.9 | 3.14× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,929.0 | 1,250.5 | 3.14× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,135.5 | 1,634.0 | 3.14× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,392.0 | 442.5 | 3.15× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 785.0 | 249.5 | 3.15× faster |
| Output reuse: fmin | 8 × 3, float64 | 661.1 | 210.0 | 3.15× faster |
| moveaxis | 16 × 64 | 2,120.5 | 673.5 | 3.15× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,194.0 | 379.0 | 3.15× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,412.5 | 448.0 | 3.15× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,332.5 | 422.0 | 3.16× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,064.5 | 1,602.0 | 3.16× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 660.5 | 208.9 | 3.16× faster |
| array equiv | 3 elements | 1,498.7 | 473.9 | 3.16× faster |
| ix  | 3 elements | 1,849.3 | 584.7 | 3.16× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,298.5 | 410.5 | 3.16× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,927.5 | 1,239.5 | 3.17× faster |
| Output reuse: isposinf | 512 × 3, float64 | 2,679.8 | 843.7 | 3.18× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,791.5 | 1,192.5 | 3.18× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,014.0 | 1,262.0 | 3.18× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,325.0 | 416.5 | 3.18× faster |
| diag | 32 elements | 1,405.7 | 441.6 | 3.18× faster |
| nanmax | 1,024 elements, finite/NaN | 2,839.5 | 891.9 | 3.18× faster |
| Arguments: diff order axis | 512 × 3, float64 | 9,681.1 | 3,040.3 | 3.18× faster |
| Output reuse: expm1 | 512 × 3, float64 | 11,598.8 | 3,641.5 | 3.19× faster |
| Output reuse: clip | 8 × 3, float64 | 1,878.2 | 589.5 | 3.19× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,325.0 | 415.5 | 3.19× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,516.0 | 1,729.5 | 3.19× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,510.5 | 473.0 | 3.19× faster |
| moveaxis | 1 × 3 | 2,140.7 | 670.2 | 3.19× faster |
| Output reuse: fmax | 8 × 3, float64 | 658.2 | 206.0 | 3.20× faster |
| argmin | 1,024 elements | 1,180.5 | 369.4 | 3.20× faster |
| Array method: prod | 3 elements | 667.5 | 208.8 | 3.20× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,293.0 | 403.5 | 3.20× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,503.0 | 1,714.0 | 3.21× faster |
| in-place power | 1,024 elements | 852.5 | 265.5 | 3.21× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,162.5 | 1,295.0 | 3.21× faster |
| integer operator.true divide | 3 elements, int64 | 884.6 | 274.9 | 3.22× faster |
| Array protocol: contains | 1,024 int64 elements | 1,767.5 | 548.7 | 3.22× faster |
| fmin.different | 3 elements | 413.0 | 128.2 | 3.22× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,941.5 | 1,223.0 | 3.22× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,443.5 | 446.0 | 3.24× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,320.0 | 407.5 | 3.24× faster |
| Arguments: clip bounds | 512 × 3, float64 | 2,646.7 | 813.3 | 3.25× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 1,048.0 | 322.0 | 3.25× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,312.0 | 403.0 | 3.26× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,181.0 | 362.5 | 3.26× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,983.0 | 1,220.5 | 3.26× faster |
| distance | 1,024 elements | 2,279.9 | 698.5 | 3.26× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,448.5 | 443.5 | 3.27× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,860.5 | 1,182.0 | 3.27× faster |
| 2D vector negation | pre-existing rows | 375.3 | 114.9 | 3.27× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,377.0 | 421.5 | 3.27× faster |
| Arguments: clip aliases | 512 × 3, float64 | 3,049.5 | 932.5 | 3.27× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 684.2 | 209.1 | 3.27× faster |
| log10 | 1,024 elements | 9,324.4 | 2,849.2 | 3.27× faster |
| ones like | 1,024 elements | 1,359.7 | 415.1 | 3.28× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,348.0 | 411.5 | 3.28× faster |
| array equal | 3 elements | 1,262.5 | 385.1 | 3.28× faster |
| 3D vector negation | pre-existing rows | 380.1 | 115.9 | 3.28× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,410.0 | 429.5 | 3.28× faster |
| Array protocol: reversed | 1,024 int64 elements | 26,423.1 | 8,041.7 | 3.29× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 768.0 | 233.5 | 3.29× faster |
| linspace: retstep=True | 512 samples | 5,027.7 | 1,527.1 | 3.29× faster |
| cumsum | 1,024 elements | 3,848.1 | 1,168.5 | 3.29× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,368.0 | 414.0 | 3.30× faster |
| Array method: max | 3 elements | 535.7 | 162.0 | 3.31× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,959.0 | 1,197.0 | 3.31× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,557.0 | 1,376.0 | 3.31× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 3,841.5 | 1,159.5 | 3.31× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 3,919.5 | 1,182.0 | 3.32× faster |
| Output reuse: fmax | 512 × 3, float64 | 1,393.4 | 420.1 | 3.32× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 995.5 | 299.5 | 3.32× faster |
| diff | 3 elements | 1,720.5 | 516.6 | 3.33× faster |
| Output reuse: log10 | 512 × 3, float64 | 13,698.4 | 4,100.8 | 3.34× faster |
| full | 1,024 elements | 995.0 | 297.6 | 3.34× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,226.5 | 366.0 | 3.35× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,391.5 | 1,310.0 | 3.35× faster |
| take | 3 elements | 859.8 | 256.2 | 3.36× faster |
| Array method: sum | 1,024 elements | 763.8 | 227.3 | 3.36× faster |
| full like | 1,024 elements | 1,151.3 | 342.5 | 3.36× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 1,129.1 | 335.7 | 3.36× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,369.5 | 407.0 | 3.36× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,104.0 | 1,219.5 | 3.37× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,542.5 | 1,348.0 | 3.37× faster |
| Array method: min | 3 elements | 543.6 | 161.3 | 3.37× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,528.0 | 1,343.5 | 3.37× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 3,467.0 | 1,028.5 | 3.37× faster |
| sum method: out | 8 × 4 × 3, float64 | 1,803.7 | 535.0 | 3.37× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,499.5 | 443.5 | 3.38× faster |
| logical or | 1,024 elements | 1,617.6 | 478.1 | 3.38× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,442.5 | 425.5 | 3.39× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 2,978.4 | 877.8 | 3.39× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 2,965.9 | 873.7 | 3.39× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,384.0 | 407.5 | 3.40× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,296.5 | 381.5 | 3.40× faster |
| Output reuse: fmin | 512 × 3, float64 | 1,401.2 | 412.3 | 3.40× faster |
| operator.left shift | 1,024 elements | 740.7 | 217.9 | 3.40× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,030.0 | 1,183.0 | 3.41× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 7,334.3 | 2,152.4 | 3.41× faster |
| Array method: any | 3 elements | 1,116.1 | 327.5 | 3.41× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,415.0 | 415.0 | 3.41× faster |
| Output reuse: copysign | 8 × 3, float64 | 641.4 | 187.9 | 3.41× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 1,859.0 | 544.0 | 3.42× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 1,106.8 | 323.8 | 3.42× faster |
| in-place power | 3 elements | 477.5 | 139.5 | 3.42× faster |
| Arguments: index range | 8 × 3, float64 | 2,099.4 | 613.3 | 3.42× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 6,090.0 | 1,778.5 | 3.42× faster |
| Output reuse: ptp | 8 × 3, float64 | 3,206.9 | 934.7 | 3.43× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,488.0 | 433.5 | 3.43× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 12,927.0 | 3,753.5 | 3.44× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,647.5 | 1,346.0 | 3.45× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,681.0 | 1,065.5 | 3.45× faster |
| in-place left shift | 1,024 elements | 1,206.5 | 348.5 | 3.46× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 4,027.0 | 1,161.5 | 3.47× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,890.5 | 1,410.5 | 3.47× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,489.5 | 1,294.5 | 3.47× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 11,962.0 | 3,447.5 | 3.47× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 18,639.5 | 5,369.5 | 3.47× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,421.0 | 409.0 | 3.47× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,440.5 | 414.5 | 3.48× faster |
| Output reuse: argmin | 8 × 3, float64 | 904.0 | 259.8 | 3.48× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,801.5 | 1,379.5 | 3.48× faster |
| take | 1,024 elements | 2,290.6 | 654.6 | 3.50× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 11,851.0 | 3,386.0 | 3.50× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 2,529.8 | 722.1 | 3.50× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 6,173.0 | 1,762.0 | 3.50× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,425.0 | 406.5 | 3.51× faster |
| Output reuse: stack | 8 × 3, float64 | 2,295.3 | 654.6 | 3.51× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 12,654.5 | 3,608.0 | 3.51× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 12,945.0 | 3,689.0 | 3.51× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 12,178.5 | 3,470.5 | 3.51× faster |
| Output reuse: argmax | 8 × 3, float64 | 909.8 | 259.1 | 3.51× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,895.5 | 1,391.5 | 3.52× faster |
| vector norm: ord=0, axis=0 | 512 elements | 3,254.2 | 923.6 | 3.52× faster |
| Output reuse: cos | 512 × 3, float64 | 10,689.7 | 3,028.4 | 3.53× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,832.0 | 1,368.5 | 3.53× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 21,092.0 | 5,973.0 | 3.53× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 11,697.5 | 3,312.0 | 3.53× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,678.0 | 1,324.5 | 3.53× faster |
| trace | 32 × 32 | 1,090.5 | 308.5 | 3.53× faster |
| eye | 32 × 32 | 1,491.2 | 421.8 | 3.54× faster |
| sin out | 512 elements | 4,015.4 | 1,134.6 | 3.54× faster |
| cross | 1,024 × 3 | 22,760.6 | 6,417.3 | 3.55× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,609.0 | 1,298.0 | 3.55× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,611.5 | 1,298.0 | 3.55× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 21,615.5 | 6,082.5 | 3.55× faster |
| Output reuse: maximum | 8 × 3, float64 | 664.0 | 186.7 | 3.56× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 4,916.5 | 1,381.0 | 3.56× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 19,792.0 | 5,553.0 | 3.56× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 19,957.5 | 5,590.0 | 3.57× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,872.0 | 1,364.5 | 3.57× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 6,545.5 | 1,832.5 | 3.57× faster |
| Output reuse: maximum | 512 × 3, float64 | 1,391.3 | 389.4 | 3.57× faster |
| ravel multi index | 3 elements | 942.1 | 263.2 | 3.58× faster |
| Output reuse: minimum | 8 × 3, float64 | 669.2 | 186.9 | 3.58× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 4,971.5 | 1,387.5 | 3.58× faster |
| isposinf | 1,024 elements | 2,218.7 | 617.3 | 3.59× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 27,745.0 | 7,718.5 | 3.59× faster |
| rollaxis | 1 × 3 | 625.7 | 173.7 | 3.60× faster |
| rollaxis | 16 × 64 | 629.1 | 174.6 | 3.60× faster |
| nanmin | 1,024 elements, finite/NaN | 2,912.1 | 807.3 | 3.61× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,798.0 | 1,327.5 | 3.61× faster |
| Output reuse: copysign | 512 × 3, float64 | 1,882.4 | 520.2 | 3.62× faster |
| sin | 1,024 elements | 6,801.1 | 1,878.0 | 3.62× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 21,963.0 | 6,064.5 | 3.62× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 3,791.2 | 1,044.8 | 3.63× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 13,227.5 | 3,645.0 | 3.63× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,609.5 | 994.5 | 3.63× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 5,149.5 | 1,418.5 | 3.63× faster |
| Output reuse: minimum | 512 × 3, float64 | 1,397.0 | 384.7 | 3.63× faster |
| outer | 1,024 elements | 11,277.1 | 3,102.4 | 3.63× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,589.5 | 1,261.5 | 3.64× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,635.5 | 1,273.0 | 3.64× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 3,699.7 | 1,016.0 | 3.64× faster |
| linspace: endpoint=False | 512 samples | 4,687.7 | 1,284.8 | 3.65× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,501.0 | 1,231.5 | 3.65× faster |
| trace | 1 × 3 | 1,045.9 | 286.1 | 3.66× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,541.5 | 1,241.5 | 3.66× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 1,188.2 | 324.7 | 3.66× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 1,464.0 | 399.5 | 3.66× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,610.0 | 1,257.5 | 3.67× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 12,205.0 | 3,325.0 | 3.67× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 1,192.1 | 324.7 | 3.67× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 2,246.5 | 611.0 | 3.68× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,762.5 | 1,564.5 | 3.68× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,479.0 | 401.5 | 3.68× faster |
| around | 1,024 elements | 1,340.5 | 363.9 | 3.68× faster |
| Output reuse: sin | 512 × 3, float64 | 10,340.9 | 2,806.6 | 3.68× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,665.0 | 1,265.0 | 3.69× faster |
| hstack | 1,024 elements | 2,016.7 | 546.2 | 3.69× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,490.5 | 403.0 | 3.70× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 11,835.5 | 3,191.5 | 3.71× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 11,387.0 | 3,064.5 | 3.72× faster |
| linalg.norm | 1,024 elements | 1,166.3 | 313.8 | 3.72× faster |
| Output reuse: degrees | 512 × 3, float64 | 2,419.2 | 650.8 | 3.72× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 21,694.5 | 5,825.0 | 3.72× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 19,908.0 | 5,342.0 | 3.73× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 5,134.0 | 1,377.0 | 3.73× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,555.5 | 1,221.5 | 3.73× faster |
| Array protocol: iter | 1,024 int64 elements | 29,528.9 | 7,903.4 | 3.74× faster |
| Arguments: fromiter count | 512 Python integers | 10,388.4 | 2,776.0 | 3.74× faster |
| meshgrid | two 32-element vectors | 11,267.3 | 3,006.0 | 3.75× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 3,700.4 | 986.7 | 3.75× faster |
| cos | 1,024 elements | 7,590.2 | 2,023.4 | 3.75× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 13,921.5 | 3,710.5 | 3.75× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 3,373.7 | 898.7 | 3.75× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,660.5 | 1,240.5 | 3.76× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 12,310.0 | 3,274.5 | 3.76× faster |
| Output reuse: tan | 512 × 3, float64 | 11,107.7 | 2,951.0 | 3.76× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 4,958.0 | 1,317.0 | 3.76× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,806.5 | 1,541.5 | 3.77× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,651.5 | 1,234.0 | 3.77× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 1,954.9 | 517.9 | 3.77× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,776.5 | 1,527.5 | 3.78× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 19,263.5 | 5,093.0 | 3.78× faster |
| Arguments: index tuple | 8 × 3, float64 | 1,597.7 | 421.7 | 3.79× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 2,562.0 | 676.0 | 3.79× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,782.5 | 1,261.5 | 3.79× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 2,252.4 | 594.1 | 3.79× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 11,365.5 | 2,995.5 | 3.79× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 12,427.0 | 3,275.0 | 3.79× faster |
| stack | 1,024 elements | 3,247.8 | 852.4 | 3.81× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,823.0 | 1,528.0 | 3.81× faster |
| Arguments: index tuple | 512 × 3, float64 | 1,608.2 | 421.9 | 3.81× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,719.5 | 1,238.0 | 3.81× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,562.0 | 1,194.0 | 3.82× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,750.5 | 1,242.0 | 3.82× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 3,205.5 | 838.0 | 3.83× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 14,178.5 | 3,698.5 | 3.83× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 11,389.0 | 2,967.0 | 3.84× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 6,664.0 | 1,729.0 | 3.85× faster |
| Output reuse: equal | 8 × 3, float64 | 651.2 | 168.7 | 3.86× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 12,195.5 | 3,159.0 | 3.86× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 13,898.0 | 3,596.5 | 3.86× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 12,248.5 | 3,169.5 | 3.86× faster |
| Arguments: searchsorted right | 8 elements | 921.1 | 238.3 | 3.87× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 13,946.5 | 3,594.0 | 3.88× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,285.5 | 331.0 | 3.88× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 2,483.4 | 639.2 | 3.89× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 11,539.0 | 2,969.5 | 3.89× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,990.5 | 1,026.5 | 3.89× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,870.5 | 1,510.0 | 3.89× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,912.5 | 1,006.0 | 3.89× faster |
| Output reuse: not equal | 8 × 3, float64 | 652.0 | 167.3 | 3.90× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 5,481.0 | 1,405.0 | 3.90× faster |
| Output reuse: less | 8 × 3, float64 | 654.1 | 167.3 | 3.91× faster |
| round | 1,024 elements | 1,252.5 | 319.2 | 3.92× faster |
| fromiter | 1,024 elements | 20,120.8 | 5,127.4 | 3.92× faster |
| Output reuse: positive | 512 × 3, float64 | 1,037.4 | 264.2 | 3.93× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,746.0 | 1,460.5 | 3.93× faster |
| Output reuse: greater | 8 × 3, float64 | 659.6 | 167.6 | 3.94× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,630.5 | 1,684.5 | 3.94× faster |
| Output reuse: less equal | 8 × 3, float64 | 659.6 | 167.5 | 3.94× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 3,825.7 | 971.1 | 3.94× faster |
| intp | scalar 1,024 | 319.6 | 81.0 | 3.95× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,076.0 | 1,032.0 | 3.95× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,103.5 | 1,036.5 | 3.96× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 1,106.2 | 279.0 | 3.96× faster |
| rad2deg | 1,024 elements | 1,745.7 | 439.1 | 3.98× faster |
| Output reuse: greater equal | 8 × 3, float64 | 654.5 | 164.5 | 3.98× faster |
| degrees | 1,024 elements | 1,747.3 | 438.8 | 3.98× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,499.0 | 1,627.5 | 3.99× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,748.0 | 1,438.0 | 4.00× faster |
| int64 | scalar 1,024 | 323.4 | 80.9 | 4.00× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,935.0 | 1,234.5 | 4.00× faster |
| expand dims | 1,024 elements | 1,298.7 | 324.4 | 4.00× faster |
| unique: return index | 512 elements | 14,792.7 | 3,694.6 | 4.00× faster |
| amin | 1,024 elements | 1,406.8 | 351.3 | 4.00× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 5,562.5 | 1,384.5 | 4.02× faster |
| bincount | 1,024 elements | 1,278.6 | 317.5 | 4.03× faster |
| expand dims | 3 elements | 1,308.7 | 324.3 | 4.04× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 13,104.5 | 3,247.0 | 4.04× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 2,236.0 | 554.0 | 4.04× faster |
| Array protocol: iter | 3 int64 elements | 572.9 | 141.9 | 4.04× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,798.5 | 940.0 | 4.04× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,336.5 | 330.5 | 4.04× faster |
| intp | scalar 3 | 328.5 | 81.2 | 4.05× faster |
| identity | 2 × 2 | 1,438.0 | 355.1 | 4.05× faster |
| Output reuse: logical not | 512 × 3, float64 | 1,504.0 | 370.8 | 4.06× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 7,432.0 | 1,830.5 | 4.06× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 11,538.5 | 2,841.5 | 4.06× faster |
| amax | 1,024 elements | 1,411.8 | 347.3 | 4.07× faster |
| clip | 1,024 elements | 2,293.2 | 562.6 | 4.08× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,128.5 | 1,255.5 | 4.08× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 5,185.0 | 1,268.5 | 4.09× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 4,083.5 | 999.0 | 4.09× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 7,353.0 | 1,796.0 | 4.09× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 21,370.0 | 5,217.0 | 4.10× faster |
| broadcast shapes | 3 elements | 1,127.0 | 274.9 | 4.10× faster |
| full like | 3 elements | 877.8 | 214.0 | 4.10× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,244.0 | 1,034.5 | 4.10× faster |
| Arguments: full like shape | 8 × 3, float64 | 1,164.4 | 283.8 | 4.10× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,483.5 | 604.0 | 4.11× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 875.4 | 212.9 | 4.11× faster |
| Output reuse: radians | 512 × 3, float64 | 2,414.8 | 586.6 | 4.12× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 11,380.5 | 2,761.5 | 4.12× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 19,891.5 | 4,826.5 | 4.12× faster |
| broadcast shapes | 1,024 elements | 1,135.2 | 275.4 | 4.12× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,364.5 | 573.5 | 4.12× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 908.0 | 220.2 | 4.12× faster |
| 2D vector addition | indexed row, tuple as right operand | 908.2 | 220.2 | 4.12× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,153.5 | 1,249.5 | 4.12× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,217.5 | 1,022.0 | 4.13× faster |
| Arguments: ones like shape | 8 × 3, float64 | 1,164.5 | 282.0 | 4.13× faster |
| int64 | scalar 3 | 332.8 | 80.5 | 4.13× faster |
| Arguments: stack axis | 512 × 3, float64 | 5,456.5 | 1,319.5 | 4.14× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,112.0 | 1,234.0 | 4.14× faster |
| fabs | 1,024 elements | 1,756.8 | 423.9 | 4.14× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,419.0 | 583.5 | 4.15× faster |
| Array method: any | 1,024 elements | 1,398.0 | 337.1 | 4.15× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,519.5 | 607.0 | 4.15× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,410.0 | 580.5 | 4.15× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 13,545.5 | 3,258.5 | 4.16× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 5,076.0 | 1,220.0 | 4.16× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 21,570.5 | 5,184.0 | 4.16× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,511.0 | 602.5 | 4.17× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 22,455.5 | 5,388.0 | 4.17× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,511.5 | 602.5 | 4.17× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,189.5 | 525.0 | 4.17× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 5,132.0 | 1,230.5 | 4.17× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 899.1 | 215.5 | 4.17× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 895.1 | 214.4 | 4.17× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,127.0 | 1,228.0 | 4.18× faster |
| 2D vector addition | indexed row, tuple as left operand | 904.7 | 216.2 | 4.18× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,275.5 | 543.0 | 4.19× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,481.5 | 592.0 | 4.19× faster |
| radians | 1,024 elements | 1,741.2 | 415.3 | 4.19× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 13,238.5 | 3,156.5 | 4.19× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 916.5 | 218.4 | 4.20× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,306.0 | 549.5 | 4.20× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,308.5 | 550.0 | 4.20× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,570.5 | 611.0 | 4.21× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,520.5 | 599.0 | 4.21× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,468.0 | 586.5 | 4.21× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 888.8 | 211.2 | 4.21× faster |
| 3D vector addition | indexed row, tuple as right operand | 943.1 | 224.1 | 4.21× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,388.5 | 567.5 | 4.21× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 13,309.5 | 3,160.5 | 4.21× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 913.9 | 217.0 | 4.21× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 4,245.5 | 1,007.5 | 4.21× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,522.5 | 598.5 | 4.21× faster |
| deg2rad | 1,024 elements | 1,741.9 | 413.0 | 4.22× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 942.6 | 223.3 | 4.22× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,416.5 | 572.0 | 4.22× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,087.0 | 494.0 | 4.22× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,182.5 | 516.5 | 4.23× faster |
| tan | 1,024 elements | 8,294.4 | 1,962.3 | 4.23× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,433.0 | 574.5 | 4.23× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 2,546.5 | 600.5 | 4.24× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,857.5 | 1,380.5 | 4.24× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,388.0 | 562.5 | 4.25× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 2,275.5 | 536.0 | 4.25× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,408.5 | 567.0 | 4.25× faster |
| Output reuse: cumprod | 512 × 3, float64 | 8,824.1 | 2,076.0 | 4.25× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 4,272.0 | 1,003.5 | 4.26× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 22,108.5 | 5,186.0 | 4.26× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,369.5 | 554.5 | 4.27× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 22,861.0 | 5,349.0 | 4.27× faster |
| positive | 1,024 elements | 819.9 | 191.6 | 4.28× faster |
| Output reuse: right shift | 8 × 3, int64 | 732.3 | 171.1 | 4.28× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 5,088.5 | 1,187.0 | 4.29× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 939.5 | 219.1 | 4.29× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,417.5 | 563.5 | 4.29× faster |
| linalg.det | 32 × 32 | 9,905.1 | 2,307.9 | 4.29× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,487.5 | 346.5 | 4.29× faster |
| determinant | 32 × 32 | 9,856.2 | 2,295.3 | 4.29× faster |
| matmul | 3 elements | 726.4 | 169.1 | 4.30× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 900.2 | 209.5 | 4.30× faster |
| 3D vector addition | indexed row, tuple as left operand | 947.7 | 220.3 | 4.30× faster |
| identity | 32 × 32 | 1,921.5 | 446.6 | 4.30× faster |
| full | 3 elements | 720.1 | 166.9 | 4.31× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,883.7 | 436.2 | 4.32× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,777.0 | 873.5 | 4.32× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 774.0 | 179.0 | 4.32× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,436.0 | 563.0 | 4.33× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 932.5 | 215.4 | 4.33× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,438.0 | 331.5 | 4.34× faster |
| in-place bitwise or | 1,024 elements | 1,156.5 | 266.0 | 4.35× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 22,519.0 | 5,171.0 | 4.35× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,146.5 | 1,181.0 | 4.36× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,500.5 | 573.5 | 4.36× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 9,628.0 | 2,207.9 | 4.36× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,464.0 | 564.5 | 4.36× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 930.6 | 213.1 | 4.37× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 20,861.0 | 4,774.0 | 4.37× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,469.0 | 336.0 | 4.37× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,764.5 | 403.5 | 4.37× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 22,793.0 | 5,212.0 | 4.37× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,232.5 | 509.0 | 4.39× faster |
| repeat | 3 elements | 858.7 | 195.7 | 4.39× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,502.5 | 570.0 | 4.39× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,506.0 | 343.0 | 4.39× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 3,011.7 | 685.9 | 4.39× faster |
| in-place bitwise and | 1,024 elements | 1,218.5 | 277.5 | 4.39× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,349.5 | 535.0 | 4.39× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,917.0 | 436.5 | 4.39× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 22,841.5 | 5,199.0 | 4.39× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,568.5 | 357.0 | 4.39× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,528.0 | 573.0 | 4.41× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,306.0 | 521.5 | 4.42× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 2,257.5 | 510.5 | 4.42× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,653.5 | 825.5 | 4.43× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 1,040.5 | 235.0 | 4.43× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 729.1 | 164.6 | 4.43× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,660.0 | 600.5 | 4.43× faster |
| Output reuse: take | 512 × 3, float64 | 3,645.6 | 823.0 | 4.43× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 21,923.0 | 4,945.5 | 4.43× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 21,060.5 | 4,746.0 | 4.44× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 9,787.6 | 2,204.2 | 4.44× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,451.0 | 551.5 | 4.44× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 735.2 | 165.4 | 4.44× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,164.5 | 486.5 | 4.45× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,444.5 | 549.0 | 4.45× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,430.5 | 321.0 | 4.46× faster |
| broadcast to | 1,024 elements | 2,062.0 | 462.5 | 4.46× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 5,495.0 | 1,230.5 | 4.47× faster |
| Output reuse: cumsum | 512 × 3, float64 | 8,644.9 | 1,935.7 | 4.47× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,237.5 | 501.0 | 4.47× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,713.5 | 831.0 | 4.47× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,462.5 | 327.0 | 4.47× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 13,438.7 | 3,003.1 | 4.47× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,003.5 | 892.5 | 4.49× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,554.0 | 569.0 | 4.49× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 735.2 | 163.6 | 4.49× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 5,579.7 | 1,240.8 | 4.50× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,464.0 | 325.5 | 4.50× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 6,855.0 | 1,519.0 | 4.51× faster |
| broadcast to | 3 elements | 2,080.9 | 461.0 | 4.51× faster |
| Output reuse: std | 512 × 3, float64 | 29,746.3 | 6,589.3 | 4.51× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 22,164.0 | 4,892.5 | 4.53× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,761.5 | 830.0 | 4.53× faster |
| interp | 1,024 elements | 7,359.9 | 1,623.8 | 4.53× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,432.5 | 536.5 | 4.53× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,501.0 | 331.0 | 4.53× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,751.0 | 1,268.0 | 4.54× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,365.5 | 301.0 | 4.54× faster |
| array | 1,024 elements | 29,863.6 | 6,579.8 | 4.54× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,153.0 | 254.0 | 4.54× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,387.0 | 524.5 | 4.55× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,519.5 | 553.5 | 4.55× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,400.5 | 527.0 | 4.56× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,394.5 | 305.5 | 4.56× faster |
| integer power | 1,024 elements, int64 | 2,392.4 | 524.1 | 4.56× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,487.0 | 325.0 | 4.58× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 5,527.5 | 1,208.0 | 4.58× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,135.5 | 248.0 | 4.58× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 5,772.5 | 1,260.5 | 4.58× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 5,235.5 | 1,143.0 | 4.58× faster |
| where | 3 elements | 802.2 | 175.1 | 4.58× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,444.0 | 314.5 | 4.59× faster |
| Output reuse: sum | 512 × 3, float64 | 8,948.8 | 1,948.1 | 4.59× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,244.5 | 488.5 | 4.59× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,724.0 | 1,028.0 | 4.60× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,671.5 | 1,234.0 | 4.60× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,746.0 | 1,032.0 | 4.60× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,286.5 | 497.0 | 4.60× faster |
| 2D vector addition | existing row, tuple as right operand | 687.5 | 149.4 | 4.60× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,571.0 | 558.5 | 4.60× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 21,611.0 | 4,689.0 | 4.61× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,728.5 | 592.0 | 4.61× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,519.5 | 546.5 | 4.61× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,462.5 | 317.0 | 4.61× faster |
| integer pow | 1,024 elements, int64 | 2,404.7 | 521.1 | 4.61× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 2,910.1 | 630.6 | 4.61× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 21,663.5 | 4,689.0 | 4.62× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,477.0 | 319.5 | 4.62× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,671.5 | 577.5 | 4.63× faster |
| ravel multi index | 1,024 elements | 5,862.5 | 1,267.3 | 4.63× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,446.0 | 528.5 | 4.63× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,139.5 | 246.0 | 4.63× faster |
| Output reuse: left shift | 8 × 3, int64 | 761.1 | 164.3 | 4.63× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,577.5 | 340.5 | 4.63× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 5,565.5 | 1,201.0 | 4.63× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,433.0 | 525.0 | 4.63× faster |
| Output reuse: argmin | 512 × 3, float64 | 4,018.3 | 866.5 | 4.64× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 3,537.2 | 762.6 | 4.64× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 4,258.0 | 917.0 | 4.64× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 5,577.0 | 1,201.0 | 4.64× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 22,558.5 | 4,857.0 | 4.64× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 2,933.1 | 631.5 | 4.64× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,668.5 | 1,004.5 | 4.65× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 22,504.5 | 4,839.0 | 4.65× faster |
| Output reuse: remainder | 512 × 3, float64 | 12,139.4 | 2,608.9 | 4.65× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,475.5 | 532.0 | 4.65× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,320.5 | 498.5 | 4.65× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 5,330.5 | 1,145.0 | 4.66× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,384.0 | 511.5 | 4.66× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 27,193.0 | 5,834.0 | 4.66× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,619.0 | 561.0 | 4.67× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 941.7 | 201.5 | 4.67× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 3,480.6 | 744.7 | 4.67× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 1,092.5 | 233.5 | 4.68× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 5,600.0 | 1,196.5 | 4.68× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 6,012.5 | 1,284.5 | 4.68× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 1,121.5 | 239.5 | 4.68× faster |
| Output reuse: var | 512 × 3, float64 | 29,005.6 | 6,193.9 | 4.68× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,162.5 | 461.5 | 4.69× faster |
| vecdot | 3 elements | 725.3 | 154.7 | 4.69× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 5,778.5 | 1,232.5 | 4.69× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 1,156.0 | 246.5 | 4.69× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 27,523.0 | 5,862.0 | 4.70× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,478.5 | 527.5 | 4.70× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 5,561.5 | 1,181.5 | 4.71× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,409.5 | 511.5 | 4.71× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 671.0 | 142.4 | 4.71× faster |
| in-place bitwise xor | 1,024 elements | 1,183.5 | 251.0 | 4.72× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 5,515.0 | 1,169.0 | 4.72× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 6,517.0 | 1,380.0 | 4.72× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 2,564.5 | 542.5 | 4.73× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,446.5 | 516.5 | 4.74× faster |
| 3D vector addition | existing row, tuple as right operand | 721.0 | 152.1 | 4.74× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 685.3 | 144.5 | 4.74× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,481.0 | 523.0 | 4.74× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,499.0 | 526.5 | 4.75× faster |
| Arguments: std correction | 512 × 3, float64 | 29,995.2 | 6,311.9 | 4.75× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,359.5 | 496.5 | 4.75× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 5,600.5 | 1,176.5 | 4.76× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 5,680.0 | 1,193.0 | 4.76× faster |
| integer operator.power | 1,024 elements, int64 | 2,436.4 | 511.5 | 4.76× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 2,358.0 | 494.5 | 4.77× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 2,498.0 | 523.5 | 4.77× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,333.5 | 489.0 | 4.77× faster |
| 2D vector addition | existing row, tuple as left operand | 691.8 | 144.9 | 4.77× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 26,259.5 | 5,491.0 | 4.78× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,447.0 | 510.5 | 4.79× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 1,189.0 | 248.0 | 4.79× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 689.9 | 143.7 | 4.80× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 26,367.0 | 5,484.0 | 4.81× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 4,447.5 | 924.0 | 4.81× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,606.5 | 541.5 | 4.81× faster |
| Arguments: std dtype | 512 × 3, float64 | 30,186.2 | 6,256.1 | 4.83× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,405.5 | 498.5 | 4.83× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,406.0 | 291.0 | 4.83× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 703.3 | 145.4 | 4.84× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,612.5 | 540.0 | 4.84× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 10,053.7 | 2,077.7 | 4.84× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,671.5 | 965.0 | 4.84× faster |
| 2D vector subtraction | existing row, tuple as right operand | 681.2 | 140.6 | 4.84× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,365.5 | 488.0 | 4.85× faster |
| repeat | 1,024 elements | 2,865.8 | 590.7 | 4.85× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,241.5 | 461.5 | 4.86× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,284.5 | 264.0 | 4.87× faster |
| Output reuse: stack | 512 × 3, float64 | 7,069.2 | 1,452.6 | 4.87× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,504.0 | 514.5 | 4.87× faster |
| Arguments: std ddof | 512 × 3, float64 | 30,279.7 | 6,215.6 | 4.87× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,549.5 | 522.5 | 4.88× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 1,179.5 | 241.5 | 4.88× faster |
| outer | 3 elements | 1,668.4 | 341.6 | 4.88× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 1,043.0 | 213.5 | 4.89× faster |
| count nonzero | 1,024 elements | 801.0 | 163.9 | 4.89× faster |
| Arguments: var correction | 512 × 3, float64 | 29,093.9 | 5,951.7 | 4.89× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 1,029.0 | 210.5 | 4.89× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,572.0 | 526.0 | 4.89× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 3,485.2 | 711.5 | 4.90× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,473.0 | 504.5 | 4.90× faster |
| Arguments: diff order axis | 8 × 3, float64 | 4,006.5 | 816.9 | 4.90× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 719.9 | 146.7 | 4.91× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 670.2 | 136.4 | 4.91× faster |
| Arguments: var ddof | 512 × 3, float64 | 29,314.6 | 5,961.9 | 4.92× faster |
| 3D vector addition | existing row, tuple as left operand | 725.3 | 147.5 | 4.92× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 5,542.0 | 1,126.5 | 4.92× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,345.0 | 476.5 | 4.92× faster |
| 3D vector subtraction | existing row, tuple as left operand | 722.5 | 146.8 | 4.92× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 4,423.0 | 898.5 | 4.92× faster |
| interp.unordered | 1,024 elements | 61,238.8 | 12,435.4 | 4.92× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,642.5 | 536.0 | 4.93× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,240.0 | 251.5 | 4.93× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 723.7 | 146.6 | 4.94× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,708.0 | 547.0 | 4.95× faster |
| Arguments: array split axis | 512 × 3, float64 | 5,268.0 | 1,062.7 | 4.96× faster |
| Arguments: var dtype | 512 × 3, float64 | 29,273.5 | 5,904.3 | 4.96× faster |
| prod | 1,024 elements | 2,434.8 | 490.9 | 4.96× faster |
| flatnonzero | 1,024 elements | 3,369.6 | 678.7 | 4.96× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,383.5 | 278.5 | 4.97× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 5,834.0 | 1,174.0 | 4.97× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,683.5 | 540.0 | 4.97× faster |
| integer operator.matmul | 3 elements, int64 | 699.9 | 140.8 | 4.97× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,846.5 | 572.4 | 4.97× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 5,551.5 | 1,115.0 | 4.98× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,482.5 | 498.5 | 4.98× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,546.5 | 511.0 | 4.98× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,454.0 | 491.5 | 4.99× faster |
| nonzero | 1,024 elements | 2,909.4 | 582.2 | 5.00× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,583.5 | 917.0 | 5.00× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 1,218.0 | 243.5 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,574.5 | 514.5 | 5.00× faster |
| 3D vector subtraction | existing row, tuple as right operand | 715.2 | 142.9 | 5.00× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 2,311.5 | 461.5 | 5.01× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,270.5 | 253.5 | 5.01× faster |
| Output reuse: logical xor | 512 × 3, float64 | 2,063.9 | 411.8 | 5.01× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,816.0 | 960.5 | 5.01× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 5,036.5 | 1,004.0 | 5.02× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,394.5 | 477.0 | 5.02× faster |
| 2D vector subtraction | existing row, tuple as left operand | 717.7 | 142.9 | 5.02× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 5,174.5 | 1,030.0 | 5.02× faster |
| meshgrid | two 3-element vectors | 10,078.6 | 1,998.5 | 5.04× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 4,595.0 | 911.0 | 5.04× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 1,034.5 | 205.0 | 5.05× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,100.5 | 1,008.5 | 5.06× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 5,596.0 | 1,105.0 | 5.06× faster |
| Arguments: array split axis | 8 × 3, float64 | 5,283.4 | 1,042.8 | 5.07× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 706.3 | 139.4 | 5.07× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 5,583.5 | 1,101.5 | 5.07× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,140.0 | 1,013.0 | 5.07× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,361.0 | 465.0 | 5.08× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,653.0 | 522.5 | 5.08× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,384.0 | 469.5 | 5.08× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,344.0 | 461.5 | 5.08× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 18,496.3 | 3,638.0 | 5.08× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,720.0 | 928.0 | 5.09× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 6,568.0 | 1,291.0 | 5.09× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,411.5 | 474.0 | 5.09× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,366.5 | 268.0 | 5.10× faster |
| arctan2 | 1,024 elements | 16,672.4 | 3,265.2 | 5.11× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,937.0 | 1,162.0 | 5.11× faster |
| integer operator.positive | 1,024 elements, int64 | 940.8 | 183.9 | 5.12× faster |
| Arguments: index memoryview | 512 × 3, float64 | 7,374.5 | 1,440.9 | 5.12× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,252.5 | 244.5 | 5.12× faster |
| split | 1,024 elements | 6,437.9 | 1,256.6 | 5.12× faster |
| Array method: sum | 3 elements | 530.3 | 103.5 | 5.12× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,449.5 | 478.0 | 5.12× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,393.5 | 466.0 | 5.14× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,547.5 | 495.5 | 5.14× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,734.0 | 920.5 | 5.14× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 41,287.0 | 8,023.0 | 5.15× faster |
| zeros like: dtype=bool | 8 elements | 1,050.8 | 203.5 | 5.16× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 3,588.1 | 694.6 | 5.17× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,500.5 | 484.0 | 5.17× faster |
| linspace | 1,024 elements | 5,271.5 | 1,019.0 | 5.17× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,350.5 | 261.0 | 5.17× faster |
| Arguments: prod dtype | 8 × 3, float64 | 2,244.1 | 432.9 | 5.18× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,675.0 | 513.5 | 5.21× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,578.0 | 494.0 | 5.22× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,476.5 | 474.0 | 5.22× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,281.5 | 245.0 | 5.23× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,422.5 | 463.0 | 5.23× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,535.0 | 483.5 | 5.24× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,416.5 | 460.0 | 5.25× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,247.0 | 237.0 | 5.26× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,580.5 | 490.0 | 5.27× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 5,849.0 | 1,110.0 | 5.27× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 4,870.5 | 922.5 | 5.28× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,363.0 | 258.0 | 5.28× faster |
| split | 3 elements | 5,635.1 | 1,066.2 | 5.29× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 5,980.0 | 1,131.0 | 5.29× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,248.0 | 236.0 | 5.29× faster |
| searchsorted | 3 elements | 876.1 | 165.3 | 5.30× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,262.0 | 238.0 | 5.30× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,448.0 | 461.5 | 5.30× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,425.5 | 457.0 | 5.31× faster |
| Output reuse: argmax | 512 × 3, float64 | 4,930.9 | 928.3 | 5.31× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,500.5 | 470.0 | 5.32× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,775.5 | 897.5 | 5.32× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 1,250.5 | 235.0 | 5.32× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,645.0 | 871.5 | 5.33× faster |
| sinh | 1,024 elements | 13,884.8 | 2,604.0 | 5.33× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,393.0 | 448.5 | 5.34× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,415.0 | 452.0 | 5.34× faster |
| array split | 1,024 elements | 5,941.7 | 1,111.3 | 5.35× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,647.0 | 495.0 | 5.35× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,331.0 | 435.0 | 5.36× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,608.5 | 486.0 | 5.37× faster |
| Array method: mean | 1,024 elements | 2,394.8 | 444.6 | 5.39× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 8,500.8 | 1,577.4 | 5.39× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,885.0 | 1,087.0 | 5.41× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 4,961.5 | 916.0 | 5.42× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,584.0 | 477.0 | 5.42× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,071.0 | 932.5 | 5.44× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,355.5 | 433.0 | 5.44× faster |
| array split | 3 elements | 5,188.3 | 953.7 | 5.44× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 6,875.0 | 1,263.5 | 5.44× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 1,301.3 | 239.1 | 5.44× faster |
| Array protocol: repr | 1,024 int64 elements | 29,721.6 | 5,458.1 | 5.45× faster |
| zeros like: dtype=float | 8 elements | 1,021.1 | 187.5 | 5.45× faster |
| around | 3 elements | 955.0 | 175.3 | 5.45× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,359.5 | 431.5 | 5.47× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,350.0 | 429.5 | 5.47× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 4,067.1 | 742.8 | 5.48× faster |
| zeros like: dtype=bool | 512 elements | 1,103.5 | 201.3 | 5.48× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,291.5 | 418.0 | 5.48× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,445.5 | 446.0 | 5.48× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,593.0 | 472.5 | 5.49× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,550.5 | 464.5 | 5.49× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,323.5 | 423.0 | 5.49× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 4,387.5 | 797.5 | 5.50× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,322.5 | 422.0 | 5.50× faster |
| sum function: out | 8 × 4 × 3, float64 | 2,719.3 | 492.5 | 5.52× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,388.5 | 431.5 | 5.54× faster |
| Arguments: sort descending | 512 × 3, float64 | 11,782.3 | 2,126.1 | 5.54× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,401.5 | 433.0 | 5.55× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 5,360.0 | 960.0 | 5.58× faster |
| zeros like: dtype=int | 8 elements | 1,054.0 | 188.4 | 5.59× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,527.0 | 451.5 | 5.60× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 40,774.5 | 7,274.0 | 5.61× faster |
| argsort | 3 elements, non-monotonic | 1,146.7 | 204.0 | 5.62× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 4,400.0 | 781.5 | 5.63× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,536.5 | 450.5 | 5.63× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,645.5 | 824.5 | 5.63× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 5,183.0 | 918.0 | 5.65× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,451.0 | 430.5 | 5.69× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 5,280.0 | 924.5 | 5.71× faster |
| Output reuse: sinh | 512 × 3, float64 | 21,112.8 | 3,693.0 | 5.72× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,341.0 | 408.5 | 5.73× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 5,706.3 | 995.6 | 5.73× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 4,780.5 | 830.5 | 5.76× faster |
| Output reuse: vecdot | 512 × 3, float64 | 4,811.1 | 835.7 | 5.76× faster |
| zeros like: dtype=int | 512 elements | 1,269.9 | 220.4 | 5.76× faster |
| Array method: all | 3 elements | 1,014.7 | 176.1 | 5.76× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,391.5 | 415.0 | 5.76× faster |
| Arguments: prod dtype | 512 × 3, float64 | 9,512.5 | 1,647.2 | 5.77× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,299.5 | 398.0 | 5.78× faster |
| isclose | 1,024 elements | 16,334.9 | 2,823.6 | 5.79× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 4,914.5 | 847.5 | 5.80× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,285.5 | 394.0 | 5.80× faster |
| Output reuse: hypot | 512 × 3, float64 | 12,531.1 | 2,147.0 | 5.84× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,069.5 | 866.5 | 5.85× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,578.5 | 440.5 | 5.85× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 6,276.0 | 1,070.0 | 5.87× faster |
| zeros like: dtype=float | 512 elements | 1,281.1 | 218.4 | 5.87× faster |
| operator.matmul | 3 elements | 759.1 | 128.4 | 5.91× faster |
| Output reuse: fabs | 512 × 3, float64 | 2,420.6 | 409.3 | 5.91× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,008.0 | 846.5 | 5.92× faster |
| Output reuse: mean | 512 × 3, float64 | 11,603.2 | 1,956.7 | 5.93× faster |
| Output reuse: round | 8 × 3, float64 | 953.1 | 160.5 | 5.94× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 6,871.5 | 1,152.0 | 5.96× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 4,869.0 | 813.0 | 5.99× faster |
| interp.periodic | 3 elements | 9,008.9 | 1,503.9 | 5.99× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 6,889.0 | 1,138.5 | 6.05× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 2,634.6 | 432.8 | 6.09× faster |
| Arguments: interp period | 8 elements | 9,654.2 | 1,584.5 | 6.09× faster |
| argmax | 3 elements | 926.2 | 151.3 | 6.12× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 4,129.5 | 673.5 | 6.13× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 3,356.8 | 547.3 | 6.13× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 6,430.5 | 1,044.0 | 6.16× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 4,342.5 | 701.5 | 6.19× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 2,708.3 | 434.2 | 6.24× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 2,971.8 | 476.4 | 6.24× faster |
| sum | 1,024 elements | 1,472.1 | 235.2 | 6.26× faster |
| hstack | 3 elements | 1,212.3 | 192.2 | 6.31× faster |
| inner | 3 elements | 743.0 | 117.3 | 6.33× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 8,655.0 | 1,364.5 | 6.34× faster |
| in-place bitwise or | 3 elements | 924.5 | 145.0 | 6.38× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 8,507.0 | 1,334.0 | 6.38× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 8,644.5 | 1,355.0 | 6.38× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 3,896.0 | 610.0 | 6.39× faster |
| Arguments: clip aliases | 8 × 3, float64 | 2,216.5 | 347.0 | 6.39× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 8,422.0 | 1,317.5 | 6.39× faster |
| argmin | 3 elements | 945.2 | 147.4 | 6.41× faster |
| in-place bitwise xor | 3 elements | 914.0 | 142.5 | 6.41× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 8,650.0 | 1,347.0 | 6.42× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,755.1 | 272.8 | 6.43× faster |
| in-place left shift | 3 elements | 916.5 | 142.0 | 6.45× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 8,623.0 | 1,335.0 | 6.46× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,432.0 | 375.0 | 6.49× faster |
| 2D vector cross product | pre-existing rows | 464.0 | 71.5 | 6.49× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 2,323.0 | 356.0 | 6.53× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 5,225.5 | 800.7 | 6.53× faster |
| in-place bitwise and | 3 elements | 922.5 | 141.0 | 6.54× faster |
| in-place right shift | 3 elements | 943.5 | 143.5 | 6.57× faster |
| ones like | 3 elements | 1,070.6 | 161.8 | 6.62× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 68,291.9 | 10,282.2 | 6.64× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 8,723.5 | 1,304.0 | 6.69× faster |
| ptp | 3 elements | 2,048.3 | 305.6 | 6.70× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 7,075.5 | 1,055.5 | 6.70× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 3,942.0 | 587.0 | 6.72× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,354.0 | 350.5 | 6.72× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,782.1 | 263.5 | 6.76× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 4,252.7 | 628.6 | 6.77× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 69,763.5 | 10,309.4 | 6.77× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 9,262.5 | 1,368.5 | 6.77× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 6,415.5 | 946.9 | 6.78× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 6,927.0 | 1,021.0 | 6.78× faster |
| round | 3 elements | 902.9 | 133.0 | 6.79× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,564.0 | 377.0 | 6.80× faster |
| Output reuse: ptp | 512 × 3, float64 | 36,975.4 | 5,418.3 | 6.82× faster |
| squared length | 3 elements | 584.2 | 85.6 | 6.82× faster |
| Array method: mean | 3 elements | 2,059.8 | 300.9 | 6.85× faster |
| zeros like | 1,024 elements | 1,222.5 | 178.2 | 6.86× faster |
| tile | 1,024 elements | 2,947.3 | 427.3 | 6.90× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 17,696.5 | 2,549.5 | 6.94× faster |
| mod | 1,024 elements | 8,099.8 | 1,166.6 | 6.94× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,366.5 | 340.5 | 6.95× faster |
| in-place mod | 3 elements | 975.0 | 140.0 | 6.96× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 11,965.5 | 1,714.5 | 6.98× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 3,996.5 | 572.5 | 6.98× faster |
| indices | 2 × 2 | 2,181.7 | 311.6 | 7.00× faster |
| Output reuse: sum | 8 × 3, float64 | 1,889.7 | 269.8 | 7.00× faster |
| squared length | 1,024 elements | 1,662.6 | 234.6 | 7.09× faster |
| cumsum | 3 elements | 1,276.0 | 180.0 | 7.09× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 2,524.0 | 356.0 | 7.09× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 7,870.0 | 1,108.5 | 7.10× faster |
| nansum | 1,024 elements, finite/NaN | 7,104.9 | 999.0 | 7.11× faster |
| remainder | 1,024 elements | 8,317.4 | 1,166.8 | 7.13× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,496.5 | 346.5 | 7.20× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 61,770.2 | 8,565.3 | 7.21× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,485.0 | 343.0 | 7.24× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 7,995.5 | 1,103.0 | 7.25× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,483.0 | 342.0 | 7.26× faster |
| unique: return index, return counts, return inverse | 512 elements | 32,408.5 | 4,453.3 | 7.28× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,375.0 | 325.5 | 7.30× faster |
| Arguments: unique options | 512 elements | 31,869.0 | 4,366.1 | 7.30× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 7,850.0 | 1,069.0 | 7.34× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 62,863.9 | 8,541.3 | 7.36× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,959.0 | 399.5 | 7.41× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,532.8 | 206.9 | 7.41× faster |
| random.uniform | 3 elements | 1,632.1 | 219.8 | 7.43× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,813.1 | 243.4 | 7.45× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 4,524.7 | 604.0 | 7.49× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 3,134.5 | 418.0 | 7.50× faster |
| Output reuse: logical xor | 8 × 3, float64 | 1,658.4 | 220.7 | 7.51× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,272.0 | 302.0 | 7.52× faster |
| Arguments: argsort descending | 512 × 3, float64 | 12,518.3 | 1,662.3 | 7.53× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,211.0 | 293.5 | 7.53× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 3,023.0 | 401.0 | 7.54× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,310.0 | 304.5 | 7.59× faster |
| Output reuse: prod | 8 × 3, float64 | 1,796.9 | 236.6 | 7.59× faster |
| dot | 3 elements | 521.9 | 68.6 | 7.61× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,263.0 | 296.5 | 7.63× faster |
| mean method: out | 8 × 4 × 3, float64 | 4,453.8 | 579.9 | 7.68× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,405.0 | 313.0 | 7.68× faster |
| Output reuse: logical and | 8 × 3, float64 | 1,664.6 | 216.6 | 7.69× faster |
| Output reuse: logical and | 512 × 3, float64 | 3,576.3 | 465.1 | 7.69× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,397.5 | 310.0 | 7.73× faster |
| Output reuse: take | 8 × 3, float64 | 1,547.7 | 199.4 | 7.76× faster |
| clip | 3 elements | 1,751.0 | 225.5 | 7.76× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 27,797.0 | 3,563.2 | 7.80× faster |
| Output reuse: amax | 8 × 3, float64 | 2,058.2 | 262.8 | 7.83× faster |
| std | 1,024 elements | 10,837.9 | 1,382.0 | 7.84× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 2,611.5 | 333.0 | 7.84× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 4,381.5 | 558.2 | 7.85× faster |
| var | 1,024 elements | 10,422.0 | 1,326.7 | 7.86× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 21,691.0 | 2,756.0 | 7.87× faster |
| zeros like | 3 elements | 924.5 | 117.2 | 7.89× faster |
| 3D vector dot product | pre-existing rows | 542.3 | 68.1 | 7.96× faster |
| Output reuse: all | 8 × 3, float64 | 1,911.5 | 238.9 | 8.00× faster |
| linspace: dtype=int64 | 8 samples | 5,494.3 | 686.5 | 8.00× faster |
| isneginf | 3 elements | 1,255.7 | 156.2 | 8.04× faster |
| 2D vector dot product | pre-existing rows | 540.5 | 67.2 | 8.04× faster |
| Output reuse: amin | 8 × 3, float64 | 2,124.4 | 263.7 | 8.06× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 4,784.6 | 590.8 | 8.10× faster |
| diagflat | 32 elements | 4,329.9 | 527.4 | 8.21× faster |
| operator.divmod | 1,024 elements | 10,190.4 | 1,238.8 | 8.23× faster |
| Output reuse: any | 8 × 3, float64 | 1,903.9 | 230.9 | 8.25× faster |
| Arguments: index memoryview | 8 × 3, float64 | 1,541.8 | 186.7 | 8.26× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 15,659.5 | 1,892.5 | 8.27× faster |
| integer divmod | 1,024 elements, int64 | 10,090.0 | 1,213.9 | 8.31× faster |
| ones | 3 elements | 936.2 | 112.4 | 8.33× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,163.5 | 259.5 | 8.34× faster |
| Output reuse: nanmax | 512 × 3, float64 | 19,904.2 | 2,362.4 | 8.43× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,036.5 | 360.0 | 8.43× faster |
| Output reuse: logical or | 8 × 3, float64 | 1,623.2 | 192.0 | 8.45× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,575.5 | 304.0 | 8.47× faster |
| linspace: dtype=float64 | 8 samples | 4,617.9 | 544.7 | 8.48× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,461.2 | 172.1 | 8.49× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,834.0 | 332.0 | 8.54× faster |
| Output reuse: amax | 512 × 3, float64 | 18,821.0 | 2,203.5 | 8.54× faster |
| sort | 1,024 elements, non-monotonic, repeated | 20,251.7 | 2,370.5 | 8.54× faster |
| Output reuse: amin | 512 × 3, float64 | 18,884.1 | 2,209.1 | 8.55× faster |
| any | 3 elements | 1,794.9 | 208.7 | 8.60× faster |
| mean | 1,024 elements | 2,684.9 | 310.3 | 8.65× faster |
| unique: return index | 8 elements | 4,880.5 | 563.2 | 8.67× faster |
| Output reuse: isneginf | 8 × 3, float64 | 1,292.7 | 148.3 | 8.72× faster |
| unique with inverse indices | 512 elements, int64, reversed | 29,962.5 | 3,428.5 | 8.74× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 15,365.0 | 1,754.0 | 8.76× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 5,038.8 | 571.6 | 8.82× faster |
| diagflat | 3 elements | 3,826.0 | 433.0 | 8.84× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 25,836.3 | 2,923.3 | 8.84× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,192.0 | 246.0 | 8.91× faster |
| linspace: dtype=bool | 8 samples | 5,127.7 | 571.8 | 8.97× faster |
| cumprod | 3 elements | 1,228.6 | 136.8 | 8.98× faster |
| prod | 3 elements | 1,363.1 | 150.5 | 9.06× faster |
| 2D vector squared length | pre-existing rows | 591.7 | 65.3 | 9.06× faster |
| Output reuse: nansum | 512 × 3, float64 | 13,061.0 | 1,441.2 | 9.06× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 28,280.0 | 3,112.0 | 9.09× faster |
| 3D vector squared length | pre-existing rows | 590.5 | 64.8 | 9.11× faster |
| mean function: out | 8 × 4 × 3, float64 | 4,931.7 | 538.6 | 9.16× faster |
| Output reuse: nanmin | 512 × 3, float64 | 19,824.9 | 2,127.5 | 9.32× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 20,781.1 | 2,219.5 | 9.36× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 20,103.8 | 2,134.9 | 9.42× faster |
| linspace: endpoint=False | 8 samples | 3,902.9 | 414.0 | 9.43× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 20,225.0 | 2,143.5 | 9.44× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,530.0 | 265.5 | 9.53× faster |
| Output reuse: all | 512 × 3, float64 | 8,446.1 | 884.1 | 9.55× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 9,117.1 | 953.8 | 9.56× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 4,971.9 | 519.3 | 9.57× faster |
| linalg.det | 3 × 3 | 2,504.1 | 258.8 | 9.68× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 27,837.5 | 2,848.0 | 9.77× faster |
| determinant | 3 × 3 | 2,526.8 | 258.3 | 9.78× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 5,872.2 | 597.1 | 9.83× faster |
| Output reuse: prod | 512 × 3, float64 | 8,566.9 | 865.6 | 9.90× faster |
| allclose | 1,024 elements | 18,693.7 | 1,872.2 | 9.98× faster |
| Arguments: sort descending | 8 × 3, float64 | 2,654.1 | 265.6 | 9.99× faster |
| isposinf | 3 elements | 1,545.7 | 152.6 | 10.13× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,947.1 | 191.9 | 10.15× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,809.9 | 175.0 | 10.34× faster |
| any | 1,024 elements | 2,183.2 | 208.8 | 10.46× faster |
| linspace: retstep=True | 8 samples | 4,347.9 | 412.0 | 10.55× faster |
| Output reuse: nanmax | 8 × 3, float64 | 2,850.5 | 269.5 | 10.58× faster |
| sum | 3 elements | 1,218.4 | 113.8 | 10.71× faster |
| vector norm: ord=3, axis=0 | 8 elements | 3,772.0 | 350.8 | 10.75× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 3,775.6 | 345.7 | 10.92× faster |
| Output reuse: nanmin | 8 × 3, float64 | 2,911.1 | 264.9 | 10.99× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 2,156.8 | 194.8 | 11.07× faster |
| amax | 3 elements | 1,199.9 | 107.9 | 11.12× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,655.6 | 148.8 | 11.13× faster |
| unravel index | 1,024 elements | 15,388.5 | 1,382.1 | 11.13× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 60,597.5 | 5,373.1 | 11.28× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 60,644.6 | 5,360.8 | 11.31× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 2,894.7 | 255.8 | 11.32× faster |
| amin | 3 elements | 1,219.5 | 107.7 | 11.32× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 12,895.5 | 1,137.0 | 11.34× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 15,468.0 | 1,343.0 | 11.52× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 61,550.7 | 5,338.7 | 11.53× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 12,782.5 | 1,107.5 | 11.54× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 17,631.7 | 1,509.5 | 11.68× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 63,333.4 | 5,415.3 | 11.70× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 15,430.0 | 1,314.0 | 11.74× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 63,544.5 | 5,383.9 | 11.80× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 6,563.1 | 555.2 | 11.82× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 12,910.5 | 1,089.0 | 11.86× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 64,027.1 | 5,361.2 | 11.94× faster |
| nansum | 3 elements, finite/NaN | 3,528.3 | 294.3 | 11.99× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 64,386.4 | 5,335.3 | 12.07× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 12,787.0 | 1,058.0 | 12.09× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 13,793.5 | 1,131.5 | 12.19× faster |
| tile | 3 elements | 2,375.0 | 191.8 | 12.38× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 13,753.5 | 1,109.0 | 12.40× faster |
| mean | 3 elements | 2,273.2 | 182.7 | 12.44× faster |
| integer mod | 1,024 elements, int64 | 8,490.5 | 659.1 | 12.88× faster |
| integer operator.remainder | 1,024 elements, int64 | 8,452.4 | 654.8 | 12.91× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 13,883.5 | 1,075.5 | 12.91× faster |
| integer remainder | 1,024 elements, int64 | 8,486.8 | 656.9 | 12.92× faster |
| integer floor divide | 1,024 elements, int64 | 8,342.1 | 644.2 | 12.95× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 13,646.0 | 1,052.0 | 12.97× faster |
| argwhere | 3 elements | 1,927.6 | 146.4 | 13.17× faster |
| unique with inverse indices | 512 elements, float64, reversed | 28,979.0 | 2,193.5 | 13.21× faster |
| roll | 1,024 elements | 6,479.7 | 487.7 | 13.29× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 27,095.0 | 2,032.0 | 13.33× faster |
| unique: axis=0, return counts | 512 × 2 | 196,370.8 | 14,673.9 | 13.38× faster |
| all | 3 elements | 1,655.7 | 123.4 | 13.42× faster |
| Output reuse: any | 512 × 3, float64 | 7,563.6 | 563.3 | 13.43× faster |
| linalg.norm | 3 elements | 1,068.7 | 79.4 | 13.46× faster |
| random.seed | seed value | 1,373.0 | 101.1 | 13.58× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 16,093.5 | 1,177.3 | 13.67× faster |
| 3D vector length (norm) | pre-existing rows | 1,082.0 | 79.1 | 13.68× faster |
| operator.floordiv | 1,024 elements | 8,384.1 | 611.3 | 13.72× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 4,847.5 | 352.0 | 13.77× faster |
| 3D vector squared distance | pre-existing rows | 999.9 | 72.6 | 13.77× faster |
| 2D vector length (norm) | pre-existing rows | 1,078.9 | 78.3 | 13.78× faster |
| 2D vector squared distance | pre-existing rows | 993.3 | 71.7 | 13.85× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 14,986.0 | 1,081.0 | 13.86× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 64,264.7 | 4,629.9 | 13.88× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 74,113.0 | 5,316.1 | 13.94× faster |
| distance | 3 elements | 1,548.2 | 110.8 | 13.97× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 63,098.1 | 4,505.4 | 14.00× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 276,330.0 | 19,501.8 | 14.17× faster |
| unique: axis=0, return index | 512 × 2 | 205,977.0 | 14,524.6 | 14.18× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 28,797.0 | 2,030.0 | 14.19× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 28,763.5 | 2,021.5 | 14.23× faster |
| 2D vector distance | pre-existing rows | 1,553.7 | 109.1 | 14.24× faster |
| 3D vector distance | pre-existing rows | 1,580.5 | 110.7 | 14.28× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 15,485.0 | 1,084.0 | 14.29× faster |
| squared distance | 3 elements | 1,139.1 | 79.6 | 14.31× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 4,648.0 | 321.5 | 14.46× faster |
| linspace: array endpoints, axis=1 | 512 samples | 23,261.6 | 1,608.9 | 14.46× faster |
| normalize | 3 elements | 1,724.8 | 118.0 | 14.62× faster |
| Output reuse: logical or | 512 × 3, float64 | 2,903.2 | 197.9 | 14.67× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 12,323.0 | 840.0 | 14.67× faster |
| Output reuse: mean | 8 × 3, float64 | 3,987.6 | 269.9 | 14.77× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 13,130.7 | 887.0 | 14.80× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 12,041.5 | 807.5 | 14.91× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 12,219.5 | 817.5 | 14.95× faster |
| linspace | 3 elements | 4,053.1 | 270.5 | 14.98× faster |
| random.randint | 3 elements | 4,105.3 | 270.5 | 15.18× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 229,977.1 | 15,151.2 | 15.18× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 69,111.9 | 4,514.8 | 15.31× faster |
| vector norm: ord=0, axis=0 | 8 elements | 2,548.7 | 166.2 | 15.34× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 69,516.9 | 4,473.1 | 15.54× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,671.5 | 364.0 | 15.58× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 3,960.0 | 250.0 | 15.84× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 12,366.0 | 780.5 | 15.84× faster |
| roll | 3 elements | 5,778.3 | 364.7 | 15.84× faster |
| 2D vector normalization | pre-existing rows | 1,831.0 | 115.2 | 15.89× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 13,144.0 | 814.5 | 16.14× faster |
| 3D vector normalization | pre-existing rows | 1,910.9 | 117.2 | 16.30× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 3,164.5 | 193.5 | 16.35× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 13,283.0 | 809.0 | 16.42× faster |
| Output reuse: var | 8 × 3, float64 | 10,214.6 | 619.7 | 16.48× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 13,116.0 | 784.5 | 16.72× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 4,011.5 | 236.0 | 17.00× faster |
| mean method: out | 512 × 4 × 3, float64 | 61,309.1 | 3,598.3 | 17.04× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 61,766.4 | 3,608.6 | 17.12× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 13,247.0 | 770.5 | 17.19× faster |
| unique | 1,024 elements | 10,359.9 | 600.0 | 17.27× faster |
| Output reuse: std | 8 × 3, float64 | 10,553.5 | 608.6 | 17.34× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,619.5 | 320.0 | 17.56× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 4,321.5 | 245.0 | 17.64× faster |
| mean function: out | 512 × 4 × 3, float64 | 62,422.5 | 3,529.6 | 17.69× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 62,462.4 | 3,524.1 | 17.72× faster |
| nanmin | 3 elements, finite/NaN | 2,411.6 | 133.9 | 18.01× faster |
| nanmax | 3 elements, finite/NaN | 2,444.2 | 134.9 | 18.12× faster |
| linspace: array endpoints, axis=1 | 8 samples | 14,687.5 | 804.5 | 18.26× faster |
| Output reuse: nansum | 8 × 3, float64 | 4,791.6 | 258.0 | 18.57× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 11,169.5 | 599.5 | 18.63× faster |
| unique: return counts | 8 elements | 9,282.0 | 491.3 | 18.89× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 24,279.5 | 1,235.5 | 19.65× faster |
| Arguments: var ddof | 8 × 3, float64 | 10,460.0 | 529.7 | 19.75× faster |
| Arguments: unique equal nan | 8 elements | 9,132.6 | 461.2 | 19.80× faster |
| Arguments: var correction | 8 × 3, float64 | 10,237.7 | 498.3 | 20.55× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 11,127.0 | 541.0 | 20.57× faster |
| sum function: out | 512 × 4 × 3, float64 | 58,536.0 | 2,805.3 | 20.87× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 24,912.0 | 1,187.0 | 20.99× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 11,542.5 | 547.5 | 21.08× faster |
| Array protocol: contains | 3 int64 elements | 1,469.1 | 66.6 | 22.06× faster |
| Arguments: std ddof | 8 × 3, float64 | 11,019.0 | 496.3 | 22.20× faster |
| unique: return index, return counts, return inverse | 8 elements | 18,711.9 | 833.3 | 22.46× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 11,664.5 | 514.5 | 22.67× faster |
| Arguments: var dtype | 8 × 3, float64 | 10,177.4 | 446.5 | 22.79× faster |
| Arguments: std correction | 8 × 3, float64 | 10,793.1 | 462.8 | 23.32× faster |
| Arguments: unique options | 8 elements | 18,393.6 | 758.9 | 24.24× faster |
| Arguments: std dtype | 8 × 3, float64 | 10,699.4 | 432.2 | 24.76× faster |
| unique with inverse indices | 8 elements, int64, reversed | 12,867.0 | 516.5 | 24.91× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 12,803.0 | 505.5 | 25.33× faster |
| unique | 3 elements | 7,123.0 | 273.6 | 26.03× faster |
| isclose | 3 elements | 13,219.5 | 501.9 | 26.34× faster |
| in-place mod | 1,024 elements | 9,071.5 | 335.5 | 27.04× faster |
| unique with inverse indices | 8 elements, float64, reversed | 14,668.0 | 528.5 | 27.75× faster |
| sum method: out | 512 × 4 × 3, float64 | 57,692.6 | 2,078.5 | 27.76× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 14,341.5 | 507.5 | 28.26× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 58,027.0 | 2,014.0 | 28.81× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 59,021.9 | 1,992.7 | 29.62× faster |
| allclose | 3 elements | 14,993.6 | 350.6 | 42.77× faster |
| std | 3 elements | 9,321.8 | 204.5 | 45.58× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 43,023.5 | 892.4 | 48.21× faster |
| unique: axis=0, return index | 8 × 2 | 33,229.4 | 650.4 | 51.09× faster |
| var | 3 elements | 8,683.4 | 161.0 | 53.93× faster |
| unique: axis=0, return counts | 8 × 2 | 39,673.8 | 692.3 | 57.31× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 52,048.3 | 893.0 | 58.28× faster |
| cross | 3 elements | 14,668.6 | 124.2 | 118.10× faster |
| 3D vector cross product | pre-existing rows | 14,882.6 | 123.5 | 120.51× faster |
| Array protocol: repr | 3 int64 elements | 19,166.8 | 102.8 | 186.45× faster |
| coplanar | 4 points | 20,266.5 | 67.7 | 299.36× faster |
| coplanar | 1,024 points | 1,143,808.2 | 1,710.6 | 668.66× faster |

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
