# nvarray full benchmark (x86_64, linux)

**2026-12-16 07:03 MST** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1992/1997**
Median nvarray vs NumPy: **3.24× faster** · Average nvarray vs NumPy: **5.11× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| asarray **NumPy wins** | 3 elements | 82.4 | 85.9 | 1.04× slower |
| asarray **NumPy wins** | 1,024 elements | 83.0 | 86.3 | 1.04× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 83.4 | 86.7 | 1.04× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 83.9 | 86.0 | 1.03× slower |
| Array protocol: len **NumPy wins** | 3 int64 elements | 47.6 | 48.2 | 1.01× slower |
| Array protocol: len | 1,024 int64 elements | 48.3 | 48.2 | 1.00× faster |
| Output reuse: power | 512 × 3, float64 | 25,100.8 | 24,905.3 | 1.01× faster |
| Arguments: bincount weights | 512 elements | 1,050.8 | 1,038.6 | 1.01× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 63,022.5 | 60,469.1 | 1.04× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 22,679.0 | 21,327.4 | 1.06× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 2,697.5 | 2,488.0 | 1.08× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 70,308.3 | 64,814.0 | 1.08× faster |
| divmod | 1,024 elements | 10,195.5 | 9,257.0 | 1.10× faster |
| Array method: tolist | 1,024 elements | 13,793.1 | 12,471.1 | 1.11× faster |
| Array method: tolist | 3 elements | 125.0 | 111.9 | 1.12× faster |
| Array method: tobytes | 1,024 elements | 225.0 | 201.4 | 1.12× faster |
| trunc | 3 elements | 372.4 | 332.4 | 1.12× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 143.7 | 127.7 | 1.13× faster |
| Arguments: array copy | 512 × 3, float64 | 140.5 | 124.6 | 1.13× faster |
| Arguments: asarray copy | 512 × 3, float64 | 136.8 | 121.2 | 1.13× faster |
| Arguments: asarray copy | 8 × 3, float64 | 137.2 | 121.2 | 1.13× faster |
| floor divide | 1,024 elements | 8,982.8 | 7,888.7 | 1.14× faster |
| Arguments: array copy | 8 × 3, float64 | 140.6 | 123.3 | 1.14× faster |
| Array protocol: reversed | 3 int64 elements | 285.0 | 247.8 | 1.15× faster |
| square | 3 elements | 372.7 | 323.7 | 1.15× faster |
| Array method: transpose | 3 elements | 238.2 | 205.9 | 1.16× faster |
| Array method: transpose | 1,024 elements | 236.9 | 204.2 | 1.16× faster |
| isnan | 1,024 elements | 564.2 | 476.7 | 1.18× faster |
| Array method: reshape | 1,024 elements | 207.5 | 174.8 | 1.19× faster |
| Array method: tobytes | 3 elements | 106.9 | 87.9 | 1.22× faster |
| in-place power | 1,024 elements | 794.0 | 647.0 | 1.23× faster |
| integer minimum | 1,024 elements, int64 | 733.9 | 593.0 | 1.24× faster |
| Array method: tolist.rows | 3 × 3 float64 | 182.8 | 147.7 | 1.24× faster |
| Output reuse: sqrt | 512 × 3, float64 | 1,590.7 | 1,273.5 | 1.25× faster |
| integer maximum | 1,024 elements, int64 | 740.0 | 589.6 | 1.26× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 65,153.9 | 51,739.2 | 1.26× faster |
| Output reuse: degrees | 8 × 3, float64 | 407.8 | 322.5 | 1.26× faster |
| logical not | 1,024 elements | 1,077.6 | 843.1 | 1.28× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 3,177.8 | 2,484.5 | 1.28× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 58,474.4 | 45,564.4 | 1.28× faster |
| vector norm: ord=3, axis=0 | 512 elements | 12,477.7 | 9,702.6 | 1.29× faster |
| integer subtract | 1,024 elements, int64 | 702.4 | 544.5 | 1.29× faster |
| floor divide | 3 elements | 403.7 | 310.8 | 1.30× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 12,497.2 | 9,546.1 | 1.31× faster |
| integer divide | 1,024 elements, int64 | 2,357.8 | 1,793.3 | 1.31× faster |
| Output reuse: square | 8 × 3, float64 | 387.8 | 289.8 | 1.34× faster |
| Arguments: astype copy | 8 × 3, float64 | 157.6 | 117.4 | 1.34× faster |
| Array method: reshape | 3 elements | 206.9 | 154.1 | 1.34× faster |
| Output reuse: negative | 512 × 3, float64 | 707.0 | 525.9 | 1.34× faster |
| integer true divide | 1,024 elements, int64 | 2,413.6 | 1,793.4 | 1.35× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 939.0 | 694.5 | 1.35× faster |
| Output reuse: ceil | 512 × 3, float64 | 768.0 | 567.9 | 1.35× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 935.5 | 691.5 | 1.35× faster |
| divide | 1,024 elements | 975.5 | 716.3 | 1.36× faster |
| true divide | 1,024 elements | 977.4 | 715.3 | 1.37× faster |
| integer operator.subtract | 1,024 elements, int64 | 737.8 | 538.6 | 1.37× faster |
| Output reuse: trunc | 8 × 3, float64 | 394.9 | 288.0 | 1.37× faster |
| Arguments: astype copy | 512 × 3, float64 | 159.6 | 116.3 | 1.37× faster |
| sqrt | 1,024 elements | 1,176.9 | 857.5 | 1.37× faster |
| log | 1,024 elements | 6,104.3 | 4,433.6 | 1.38× faster |
| Output reuse: log | 512 × 3, float64 | 8,824.8 | 6,402.4 | 1.38× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 17,207.5 | 12,456.5 | 1.38× faster |
| integer operator.true divide | 1,024 elements, int64 | 2,456.7 | 1,777.7 | 1.38× faster |
| Output reuse: hypot | 512 × 3, float64 | 12,566.6 | 9,085.3 | 1.38× faster |
| Output reuse: floor | 512 × 3, float64 | 785.7 | 566.4 | 1.39× faster |
| integer negative | 1,024 elements, int64 | 539.2 | 388.0 | 1.39× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,584.0 | 1,137.5 | 1.39× faster |
| Array method: ravel | 3 elements | 138.0 | 99.0 | 1.39× faster |
| isfinite | 1,024 elements | 607.4 | 433.7 | 1.40× faster |
| Output reuse: divide | 512 × 3, float64 | 1,467.3 | 1,047.3 | 1.40× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 17,005.0 | 12,099.0 | 1.41× faster |
| Array method: ravel | 1,024 elements | 137.9 | 98.1 | 1.41× faster |
| Array method: all | 1,024 elements | 1,311.5 | 924.8 | 1.42× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 1,101.5 | 776.0 | 1.42× faster |
| Output reuse: exp | 512 × 3, float64 | 8,666.1 | 6,089.2 | 1.42× faster |
| exp | 1,024 elements | 6,007.9 | 4,213.8 | 1.43× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 982.5 | 689.0 | 1.43× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 17,460.0 | 12,081.5 | 1.45× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,248.5 | 863.0 | 1.45× faster |
| hypot | 1,024 elements | 9,288.2 | 6,410.0 | 1.45× faster |
| Output reuse: cos | 8 × 3, float64 | 524.9 | 361.7 | 1.45× faster |
| Output reuse: sinh | 8 × 3, float64 | 725.7 | 499.8 | 1.45× faster |
| Output reuse: arccos | 8 × 3, float64 | 532.5 | 366.6 | 1.45× faster |
| Arguments: stack axis | 512 × 3, float64 | 5,447.3 | 3,723.2 | 1.46× faster |
| float64 | scalar 3 | 133.6 | 90.9 | 1.47× faster |
| float64 | scalar 1,024 | 133.7 | 90.3 | 1.48× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 909.5 | 614.0 | 1.48× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,390.0 | 936.0 | 1.49× faster |
| ceil | 1,024 elements | 628.5 | 421.6 | 1.49× faster |
| floor | 1,024 elements | 630.6 | 422.7 | 1.49× faster |
| sqrt out | 512 elements | 783.9 | 522.1 | 1.50× faster |
| Output reuse: tan | 8 × 3, float64 | 545.4 | 361.4 | 1.51× faster |
| Arguments: stack dtype | 512 × 3, float64 | 3,776.7 | 2,495.6 | 1.51× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 1,829.5 | 1,208.5 | 1.51× faster |
| Output reuse: sin | 8 × 3, float64 | 543.0 | 356.2 | 1.52× faster |
| Array protocol: unpickle | 1,024 int64 elements | 3,220.8 | 2,109.5 | 1.53× faster |
| Output reuse: divmod | 8 × 3, float64 | 1,337.4 | 874.3 | 1.53× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,356.0 | 2,186.5 | 1.53× faster |
| Output reuse: power | 8 × 3, float64 | 1,058.1 | 687.4 | 1.54× faster |
| iterable | 3 elements | 127.3 | 82.4 | 1.54× faster |
| zeros | 1,024 elements | 286.6 | 185.4 | 1.55× faster |
| Output reuse: floor divide | 8 × 3, float64 | 858.8 | 553.5 | 1.55× faster |
| normalize | 1,024 elements | 2,640.0 | 1,700.1 | 1.55× faster |
| iterable | 1,024 elements | 128.5 | 82.6 | 1.56× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,328.0 | 2,136.0 | 1.56× faster |
| integer operator.negative | 1,024 elements, int64 | 594.2 | 380.5 | 1.56× faster |
| Arguments: empty like shape | 8 × 3, float64 | 390.1 | 247.3 | 1.58× faster |
| concatenate | 1,024 elements | 1,053.5 | 666.9 | 1.58× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,858.5 | 3,066.5 | 1.58× faster |
| zeros | 3 elements | 169.9 | 106.2 | 1.60× faster |
| empty | 3 elements | 167.6 | 104.2 | 1.61× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 5,066.0 | 3,114.0 | 1.63× faster |
| Output reuse: exp | 8 × 3, float64 | 527.2 | 323.7 | 1.63× faster |
| Output reuse: isnan | 512 × 3, float64 | 628.5 | 384.7 | 1.63× faster |
| add | 3 elements | 370.5 | 226.7 | 1.63× faster |
| indices | 32 × 32 | 3,304.2 | 2,019.2 | 1.64× faster |
| Output reuse: log | 8 × 3, float64 | 535.9 | 326.9 | 1.64× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,257.5 | 765.5 | 1.64× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 901.3 | 547.0 | 1.65× faster |
| nvarray | 3 elements | 169.7 | 102.8 | 1.65× faster |
| isinf | 1,024 elements | 587.4 | 353.4 | 1.66× faster |
| fabs | 3 elements | 360.7 | 215.7 | 1.67× faster |
| Output reuse: trunc | 512 × 3, float64 | 799.1 | 474.3 | 1.68× faster |
| Output reuse: abs | 512 × 3, float64 | 789.9 | 468.6 | 1.69× faster |
| Output reuse: remainder | 8 × 3, float64 | 839.2 | 496.1 | 1.69× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 907.0 | 536.0 | 1.69× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 3,449.0 | 2,032.0 | 1.70× faster |
| Array protocol: unpickle | 3 int64 elements | 2,778.6 | 1,634.4 | 1.70× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 1,438.0 | 845.2 | 1.70× faster |
| Output reuse: clip | 512 × 3, float64 | 2,423.0 | 1,423.8 | 1.70× faster |
| Output reuse: invert | 512 × 3, int64 | 699.1 | 410.4 | 1.70× faster |
| Arguments: round decimals | 8 × 3, float64 | 2,200.2 | 1,290.4 | 1.71× faster |
| Output reuse: square | 512 × 3, float64 | 773.8 | 453.8 | 1.71× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 1,321.4 | 773.6 | 1.71× faster |
| ndim | 3 elements | 183.7 | 107.5 | 1.71× faster |
| less | 1,024 elements | 543.6 | 318.0 | 1.71× faster |
| in-place floor divide | 1,024 elements | 2,022.5 | 1,181.0 | 1.71× faster |
| ndim | 1,024 elements | 184.6 | 107.2 | 1.72× faster |
| multiply | 3 elements | 370.1 | 214.5 | 1.73× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 972.0 | 563.0 | 1.73× faster |
| rint | 1,024 elements | 654.8 | 378.3 | 1.73× faster |
| Arguments: astype dtype | 512 × 3, float64 | 1,129.4 | 648.5 | 1.74× faster |
| Array method: astype | 1,024 elements | 814.0 | 466.7 | 1.74× faster |
| trunc | 1,024 elements | 711.7 | 407.8 | 1.75× faster |
| square | 1,024 elements | 687.9 | 391.5 | 1.76× faster |
| greater equal | 1,024 elements | 554.1 | 315.3 | 1.76× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 8,732.5 | 4,966.5 | 1.76× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 5,158.5 | 2,916.5 | 1.77× faster |
| Array method: min | 1,024 elements | 713.7 | 402.8 | 1.77× faster |
| Array method: max | 1,024 elements | 720.1 | 406.2 | 1.77× faster |
| equal | 1,024 elements | 562.7 | 316.4 | 1.78× faster |
| empty like | 3 elements | 279.3 | 157.0 | 1.78× faster |
| Output reuse: add | 512 × 3, float64 | 1,056.7 | 591.4 | 1.79× faster |
| signbit | 1,024 elements | 539.3 | 301.8 | 1.79× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,218.0 | 679.5 | 1.79× faster |
| Output reuse: rint | 512 × 3, float64 | 783.9 | 436.5 | 1.80× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 5,189.5 | 2,887.5 | 1.80× faster |
| Output reuse: signbit | 512 × 3, float64 | 605.4 | 336.5 | 1.80× faster |
| array | 3 elements | 339.5 | 188.0 | 1.81× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 8,951.5 | 4,941.0 | 1.81× faster |
| fromiter | 3 elements | 536.6 | 295.6 | 1.82× faster |
| size | 1,024 elements | 221.9 | 122.1 | 1.82× faster |
| var | 1,024 elements | 10,420.6 | 5,728.1 | 1.82× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,706.5 | 938.0 | 1.82× faster |
| less equal | 1,024 elements | 576.3 | 316.7 | 1.82× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 2,175.0 | 1,195.0 | 1.82× faster |
| subtract | 3 elements | 373.7 | 205.3 | 1.82× faster |
| subtract | 1,024 elements | 859.6 | 471.1 | 1.82× faster |
| size | 3 elements | 223.2 | 122.2 | 1.83× faster |
| not equal | 1,024 elements | 572.4 | 313.1 | 1.83× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,639.5 | 3,082.5 | 1.83× faster |
| Arguments: empty like shape | 512 × 3, float64 | 448.3 | 245.0 | 1.83× faster |
| Output reuse: arctan | 8 × 3, float64 | 513.4 | 280.5 | 1.83× faster |
| Output reuse: right shift | 512 × 3, int64 | 1,279.3 | 698.3 | 1.83× faster |
| Arguments: bincount weights | 8 elements | 519.3 | 282.6 | 1.84× faster |
| Output reuse: subtract | 512 × 3, float64 | 1,057.0 | 575.1 | 1.84× faster |
| where | 1,024 elements | 1,705.2 | 924.9 | 1.84× faster |
| random.rand | 1,024 elements | 6,233.0 | 3,380.1 | 1.84× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 1,667.5 | 903.0 | 1.85× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,300.5 | 704.0 | 1.85× faster |
| arcsinh | 3 elements | 402.6 | 217.9 | 1.85× faster |
| Output reuse: isinf | 512 × 3, float64 | 669.9 | 361.7 | 1.85× faster |
| Output reuse: multiply | 512 × 3, float64 | 1,066.9 | 576.0 | 1.85× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 380.4 | 204.8 | 1.86× faster |
| integer less | 1,024 elements, int64 | 654.1 | 351.4 | 1.86× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 1,153.5 | 618.3 | 1.87× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 2,203.5 | 1,180.0 | 1.87× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 1,004.0 | 537.0 | 1.87× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,865.0 | 3,136.5 | 1.87× faster |
| Output reuse: arcsin | 8 × 3, float64 | 532.5 | 283.7 | 1.88× faster |
| frombuffer.writable | 1,024 elements | 239.5 | 127.3 | 1.88× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 2,226.0 | 1,183.0 | 1.88× faster |
| Array method: copy | 3 elements | 241.9 | 128.4 | 1.88× faster |
| Output reuse: log1p | 8 × 3, float64 | 564.5 | 299.4 | 1.89× faster |
| var | 3 elements | 8,951.1 | 4,742.4 | 1.89× faster |
| 3D vector addition | pre-existing rows | 398.8 | 211.2 | 1.89× faster |
| sinh | 3 elements | 400.7 | 211.8 | 1.89× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 3,846.5 | 2,032.0 | 1.89× faster |
| frombuffer.writable | 3 elements | 240.6 | 126.9 | 1.90× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,058.5 | 557.5 | 1.90× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,478.5 | 775.5 | 1.91× faster |
| greater | 1,024 elements | 599.8 | 314.6 | 1.91× faster |
| Output reuse: isfinite | 512 × 3, float64 | 688.1 | 360.4 | 1.91× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 25,592.0 | 13,403.2 | 1.91× faster |
| bincount | 3 elements | 374.8 | 196.1 | 1.91× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,322.5 | 691.0 | 1.91× faster |
| integer less equal | 1,024 elements, int64 | 673.5 | 351.4 | 1.92× faster |
| integer operator.add | 1,024 elements, int64 | 738.9 | 385.4 | 1.92× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 1,768.0 | 919.0 | 1.92× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,488.5 | 773.5 | 1.92× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 1,041.0 | 540.5 | 1.93× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 3,841.0 | 1,994.0 | 1.93× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,514.5 | 786.0 | 1.93× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 3,833.0 | 1,989.0 | 1.93× faster |
| integer greater equal | 1,024 elements, int64 | 676.4 | 350.7 | 1.93× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,584.5 | 821.0 | 1.93× faster |
| rint | 3 elements | 360.7 | 186.8 | 1.93× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,574.0 | 813.0 | 1.94× faster |
| Array protocol: pickle | 1,024 int64 elements | 4,581.7 | 2,361.5 | 1.94× faster |
| Arguments: fromiter count | 8 Python integers | 704.8 | 363.2 | 1.94× faster |
| integer add | 1,024 elements, int64 | 713.4 | 367.5 | 1.94× faster |
| Output reuse: log2 | 8 × 3, float64 | 558.2 | 287.3 | 1.94× faster |
| integer greater | 1,024 elements, int64 | 671.1 | 345.3 | 1.94× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,775.5 | 913.0 | 1.94× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 25,851.4 | 13,289.6 | 1.95× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,617.5 | 831.5 | 1.95× faster |
| sin out | 8 elements | 427.5 | 219.6 | 1.95× faster |
| expm1 | 3 elements | 375.3 | 192.7 | 1.95× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 1,003.0 | 514.5 | 1.95× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,613.0 | 827.0 | 1.95× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,345.0 | 688.5 | 1.95× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 20,701.0 | 10,593.5 | 1.95× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,151.0 | 589.0 | 1.95× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,798.0 | 1,431.5 | 1.95× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,169.0 | 597.5 | 1.96× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,513.5 | 773.0 | 1.96× faster |
| 2D vector addition | pre-existing rows | 409.1 | 208.9 | 1.96× faster |
| log10 | 3 elements | 383.4 | 195.7 | 1.96× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 2,316.8 | 1,182.2 | 1.96× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,491.5 | 761.0 | 1.96× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 794.2 | 404.6 | 1.96× faster |
| Output reuse: radians | 8 × 3, float64 | 400.3 | 203.9 | 1.96× faster |
| empty | 1,024 elements | 236.1 | 120.2 | 1.96× faster |
| log1p | 3 elements | 380.5 | 193.4 | 1.97× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 21,593.0 | 10,931.5 | 1.98× faster |
| 3D vector component-wise multiplication | pre-existing rows | 399.1 | 201.4 | 1.98× faster |
| logical or | 3 elements | 378.9 | 191.2 | 1.98× faster |
| arctan2 | 3 elements | 402.9 | 203.2 | 1.98× faster |
| Output reuse: greater equal | 512 × 3, float64 | 845.1 | 425.9 | 1.98× faster |
| integer add | 3 elements, int64 | 363.4 | 183.0 | 1.99× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,942.0 | 1,480.0 | 1.99× faster |
| arctan | 3 elements | 374.8 | 188.4 | 1.99× faster |
| where(condition): 1d | 512 elements | 1,464.3 | 735.3 | 1.99× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,947.5 | 1,478.0 | 1.99× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 439.8 | 220.0 | 2.00× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 1,004.2 | 502.3 | 2.00× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 26,957.7 | 13,483.0 | 2.00× faster |
| multiply | 1,024 elements | 704.5 | 352.2 | 2.00× faster |
| squeeze | 1 × 16 × 64 | 294.7 | 147.3 | 2.00× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,186.0 | 2,090.0 | 2.00× faster |
| Array method: flatten | 3 elements | 263.5 | 131.5 | 2.00× faster |
| log | 3 elements | 372.2 | 185.7 | 2.00× faster |
| arcsin | 3 elements | 373.3 | 186.2 | 2.00× faster |
| Output reuse: concatenate | 512 × 3, float64 | 5,411.2 | 2,698.8 | 2.01× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 21,935.5 | 10,933.5 | 2.01× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 8,883.5 | 4,425.5 | 2.01× faster |
| column stack | 1,024 elements | 2,698.8 | 1,343.9 | 2.01× faster |
| log2 | 3 elements | 375.7 | 186.9 | 2.01× faster |
| Output reuse: expm1 | 8 × 3, float64 | 568.0 | 282.4 | 2.01× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,655.0 | 822.0 | 2.01× faster |
| radians | 3 elements | 337.7 | 167.7 | 2.01× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,140.0 | 2,051.5 | 2.02× faster |
| abs | 1,024 elements | 600.6 | 297.2 | 2.02× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 4,841.5 | 2,394.5 | 2.02× faster |
| exp | 3 elements | 373.1 | 184.5 | 2.02× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 4,796.0 | 2,371.5 | 2.02× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,625.5 | 802.5 | 2.03× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,663.5 | 821.0 | 2.03× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,548.5 | 763.0 | 2.03× faster |
| isinf | 3 elements | 379.0 | 186.6 | 2.03× faster |
| cumprod | 1,024 elements | 5,171.2 | 2,541.4 | 2.03× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 9,068.0 | 4,455.0 | 2.04× faster |
| integer equal | 1,024 elements, int64 | 595.2 | 292.4 | 2.04× faster |
| logical xor | 3 elements | 389.3 | 190.8 | 2.04× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,197.5 | 2,056.0 | 2.04× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 3,318.5 | 1,621.0 | 2.05× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,221.5 | 2,062.0 | 2.05× faster |
| integer divmod | 3 elements, int64 | 942.1 | 459.7 | 2.05× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 21,300.5 | 10,393.0 | 2.05× faster |
| negative | 1,024 elements | 612.7 | 298.9 | 2.05× faster |
| Output reuse: concatenate | 8 × 3, float64 | 816.7 | 398.1 | 2.05× faster |
| divide | 3 elements | 358.0 | 174.5 | 2.05× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 1,034.0 | 503.5 | 2.05× faster |
| true divide | 3 elements | 356.8 | 173.7 | 2.05× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 3,285.0 | 1,599.0 | 2.05× faster |
| operator.divmod | 3 elements | 980.3 | 476.9 | 2.06× faster |
| integer mod | 3 elements, int64 | 385.9 | 187.7 | 2.06× faster |
| Arguments: tobytes order | 512 × 3, float64 | 971.7 | 472.6 | 2.06× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,497.5 | 1,701.0 | 2.06× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,607.0 | 1,754.0 | 2.06× faster |
| 2D vector subtraction | pre-existing rows | 395.6 | 192.1 | 2.06× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,576.0 | 765.0 | 2.06× faster |
| 2D vector component-wise multiplication | pre-existing rows | 410.6 | 199.3 | 2.06× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 1,983.0 | 961.5 | 2.06× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,579.0 | 765.0 | 2.06× faster |
| Output reuse: greater | 512 × 3, float64 | 827.2 | 400.1 | 2.07× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,128.0 | 1,512.0 | 2.07× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,581.5 | 764.0 | 2.07× faster |
| integer not equal | 1,024 elements, int64 | 606.2 | 292.6 | 2.07× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 537.1 | 258.8 | 2.08× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 1,456.1 | 700.0 | 2.08× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,879.6 | 901.9 | 2.08× faster |
| fmax | 1,024 elements | 765.6 | 367.2 | 2.08× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 450.8 | 216.0 | 2.09× faster |
| nvarray | 1,024 elements | 344.7 | 164.9 | 2.09× faster |
| rad2deg | 3 elements | 328.2 | 156.9 | 2.09× faster |
| fmin | 1,024 elements | 769.6 | 367.4 | 2.09× faster |
| deg2rad | 3 elements | 346.8 | 165.5 | 2.10× faster |
| integer operator.greater equal | 1,024 elements, int64 | 737.0 | 351.7 | 2.10× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 4,027.0 | 1,919.5 | 2.10× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,415.0 | 674.0 | 2.10× faster |
| interp.periodic | 1,024 elements | 38,913.0 | 18,514.9 | 2.10× faster |
| frombuffer | 1,024 elements | 252.5 | 120.0 | 2.10× faster |
| integer equal | 3 elements, int64 | 368.0 | 174.8 | 2.11× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 1,393.8 | 661.7 | 2.11× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,144.0 | 1,491.0 | 2.11× faster |
| integer remainder | 3 elements, int64 | 404.1 | 191.2 | 2.11× faster |
| integer operator.less | 1,024 elements, int64 | 735.1 | 347.8 | 2.11× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,604.5 | 759.0 | 2.11× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 569.3 | 268.8 | 2.12× faster |
| absolute | 1,024 elements | 628.2 | 296.3 | 2.12× faster |
| frombuffer | 3 elements | 250.6 | 118.1 | 2.12× faster |
| integer less equal | 3 elements, int64 | 367.1 | 172.9 | 2.12× faster |
| 3D vector subtraction | pre-existing rows | 412.2 | 194.0 | 2.12× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,141.5 | 1,477.5 | 2.13× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,312.0 | 617.0 | 2.13× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,048.5 | 1,433.5 | 2.13× faster |
| integer floor divide | 3 elements, int64 | 388.4 | 181.9 | 2.14× faster |
| integer greater | 3 elements, int64 | 369.0 | 172.7 | 2.14× faster |
| Arguments: argsort descending | 512 × 3, float64 | 12,490.8 | 5,840.6 | 2.14× faster |
| integer operator.less equal | 1,024 elements, int64 | 746.0 | 348.8 | 2.14× faster |
| integer operator.greater | 1,024 elements, int64 | 742.0 | 346.9 | 2.14× faster |
| pow | 1,024 elements | 16,741.8 | 7,818.6 | 2.14× faster |
| copy | 3 elements | 426.8 | 199.3 | 2.14× faster |
| integer subtract | 3 elements, int64 | 362.1 | 169.0 | 2.14× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 3,007.5 | 1,402.5 | 2.14× faster |
| integer power | 3 elements, int64 | 365.4 | 170.2 | 2.15× faster |
| integer pow | 3 elements, int64 | 365.5 | 170.2 | 2.15× faster |
| concatenate | 3 elements | 584.5 | 272.1 | 2.15× faster |
| integer multiply | 3 elements, int64 | 381.5 | 177.4 | 2.15× faster |
| isnan | 3 elements | 378.3 | 175.9 | 2.15× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,412.5 | 2,050.0 | 2.15× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 3,663.5 | 1,700.0 | 2.16× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 4,691.5 | 2,174.5 | 2.16× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,329.5 | 1,540.0 | 2.16× faster |
| Output reuse: log10 | 8 × 3, float64 | 625.1 | 289.1 | 2.16× faster |
| power | 1,024 elements | 16,943.1 | 7,827.1 | 2.16× faster |
| invert | 1,024 elements | 585.6 | 270.3 | 2.17× faster |
| Output reuse: add | 8 × 3, float64 | 664.4 | 306.1 | 2.17× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,295.5 | 1,979.0 | 2.17× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,494.5 | 688.5 | 2.17× faster |
| Output reuse: divide | 8 × 3, float64 | 660.9 | 304.2 | 2.17× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 50,132.0 | 23,066.5 | 2.17× faster |
| vector norm: ord=2, axis=0 | 512 elements | 2,329.4 | 1,071.6 | 2.17× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,042.6 | 479.4 | 2.17× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,822.5 | 1,757.5 | 2.17× faster |
| isfinite | 3 elements | 381.3 | 175.3 | 2.18× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,905.0 | 874.5 | 2.18× faster |
| bitwise not | 1,024 elements | 582.0 | 266.9 | 2.18× faster |
| Arguments: transpose axes | 8 × 3, float64 | 477.6 | 218.9 | 2.18× faster |
| signbit | 3 elements | 381.3 | 174.4 | 2.19× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,706.0 | 1,694.5 | 2.19× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 20,529.0 | 9,383.0 | 2.19× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 21,621.0 | 9,881.5 | 2.19× faster |
| unique: return counts | 512 elements | 12,691.8 | 5,799.7 | 2.19× faster |
| Arguments: transpose axes | 512 × 3, float64 | 478.0 | 218.4 | 2.19× faster |
| Array method: flatten | 1,024 elements | 429.3 | 195.9 | 2.19× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 4,267.0 | 1,947.0 | 2.19× faster |
| where(condition): 1d | 8 elements | 378.5 | 172.6 | 2.19× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,777.5 | 2,178.0 | 2.19× faster |
| argmax | 1,024 elements | 1,132.8 | 515.4 | 2.20× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 3,374.0 | 1,534.5 | 2.20× faster |
| degrees | 3 elements | 344.3 | 156.5 | 2.20× faster |
| Arguments: interp period | 512 elements | 16,341.0 | 7,427.1 | 2.20× faster |
| arcsinh | 1,024 elements | 17,062.9 | 7,753.7 | 2.20× faster |
| 2D vector component-wise division | pre-existing rows | 401.7 | 182.4 | 2.20× faster |
| bitwise invert | 1,024 elements | 584.7 | 265.2 | 2.20× faster |
| Arguments: take clip | 512 × 3, float64 | 2,436.2 | 1,102.8 | 2.21× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 21,855.5 | 9,885.0 | 2.21× faster |
| fmin.different | 1,024 elements | 706.0 | 319.2 | 2.21× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,956.0 | 1,333.0 | 2.22× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 20,890.0 | 9,400.0 | 2.22× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 50,521.5 | 22,721.0 | 2.22× faster |
| searchsorted | 1,024 elements | 13,692.8 | 6,153.2 | 2.23× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,420.0 | 1,536.5 | 2.23× faster |
| random.uniform | 1,024 elements | 7,791.9 | 3,496.1 | 2.23× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,489.5 | 668.0 | 2.23× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 12,437.0 | 5,577.5 | 2.23× faster |
| Output reuse: subtract | 8 × 3, float64 | 651.4 | 292.0 | 2.23× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 3,979.0 | 1,782.0 | 2.23× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,416.5 | 1,529.5 | 2.23× faster |
| Arguments: sort descending | 512 × 3, float64 | 11,970.7 | 5,358.9 | 2.23× faster |
| floor | 3 elements | 338.9 | 151.6 | 2.24× faster |
| integer not equal | 3 elements, int64 | 385.8 | 172.5 | 2.24× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 3,890.5 | 1,736.0 | 2.24× faster |
| take | 1,024 elements | 2,392.6 | 1,067.6 | 2.24× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 5,268.5 | 2,344.5 | 2.25× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,401.5 | 623.5 | 2.25× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,969.5 | 2,210.5 | 2.25× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 3,178.1 | 1,413.6 | 2.25× faster |
| hypot | 3 elements | 379.6 | 168.8 | 2.25× faster |
| operator.xor | 3 elements | 399.1 | 177.3 | 2.25× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 5,282.5 | 2,345.0 | 2.25× faster |
| Array method: copy | 1,024 elements | 447.9 | 198.6 | 2.26× faster |
| left shift | 3 elements | 381.0 | 168.6 | 2.26× faster |
| Output reuse: equal | 512 × 3, float64 | 818.2 | 362.0 | 2.26× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 3,442.0 | 1,522.0 | 2.26× faster |
| Array method: astype | 3 elements | 330.2 | 145.7 | 2.27× faster |
| bitwise xor | 3 elements | 366.8 | 161.8 | 2.27× faster |
| right shift | 3 elements | 397.8 | 175.3 | 2.27× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,897.0 | 1,276.0 | 2.27× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,777.0 | 1,223.0 | 2.27× faster |
| integer less | 3 elements, int64 | 367.2 | 161.7 | 2.27× faster |
| ceil | 3 elements | 338.8 | 149.1 | 2.27× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,095.0 | 1,361.0 | 2.27× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,343.0 | 1,470.0 | 2.27× faster |
| integer greater equal | 3 elements, int64 | 369.1 | 162.3 | 2.27× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,609.0 | 707.5 | 2.27× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 5,488.0 | 2,412.5 | 2.27× faster |
| tan | 3 elements | 341.3 | 150.0 | 2.28× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 4,498.5 | 1,976.5 | 2.28× faster |
| Output reuse: less | 512 × 3, float64 | 822.5 | 360.9 | 2.28× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,379.0 | 1,481.5 | 2.28× faster |
| integer operator.remainder | 3 elements, int64 | 407.8 | 178.7 | 2.28× faster |
| Output reuse: multiply | 8 × 3, float64 | 667.8 | 292.5 | 2.28× faster |
| integer multiply | 1,024 elements, int64 | 754.4 | 330.4 | 2.28× faster |
| Output reuse: not equal | 512 × 3, float64 | 818.0 | 357.8 | 2.29× faster |
| Array protocol: pickle | 3 int64 elements | 4,041.9 | 1,767.4 | 2.29× faster |
| bitwise and | 3 elements | 363.8 | 158.9 | 2.29× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 730.0 | 318.5 | 2.29× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 4,574.5 | 1,994.5 | 2.29× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,908.0 | 830.5 | 2.30× faster |
| Output reuse: sign | 8 × 3, float64 | 405.2 | 176.2 | 2.30× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 18,666.5 | 8,113.0 | 2.30× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 845.5 | 366.5 | 2.31× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 17,110.0 | 7,412.0 | 2.31× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 17,140.5 | 7,400.5 | 2.32× faster |
| reshape | 1,024 elements | 632.6 | 272.9 | 2.32× faster |
| Output reuse: less equal | 512 × 3, float64 | 830.0 | 358.0 | 2.32× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 18,826.5 | 8,115.0 | 2.32× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 3,744.5 | 1,610.5 | 2.33× faster |
| all | 1,024 elements | 2,037.6 | 876.1 | 2.33× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,323.5 | 568.5 | 2.33× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 17,865.0 | 7,671.0 | 2.33× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 26,477.3 | 11,365.5 | 2.33× faster |
| cos | 3 elements | 342.0 | 146.6 | 2.33× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,326.0 | 568.0 | 2.33× faster |
| sin | 3 elements | 342.3 | 146.4 | 2.34× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 16,993.0 | 7,266.5 | 2.34× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,321.5 | 565.0 | 2.34× faster |
| Output reuse: isposinf | 512 × 3, float64 | 2,541.0 | 1,084.8 | 2.34× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,775.0 | 1,184.0 | 2.34× faster |
| integer operator.equal | 1,024 elements, int64 | 674.0 | 287.3 | 2.35× faster |
| integer operator.add | 3 elements, int64 | 396.6 | 168.9 | 2.35× faster |
| empty like | 1,024 elements | 370.6 | 157.8 | 2.35× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 962.5 | 409.5 | 2.35× faster |
| bitwise xor | 1,024 elements | 716.9 | 305.0 | 2.35× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 727.0 | 309.0 | 2.35× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 7,847.0 | 3,328.0 | 2.36× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 18,174.5 | 7,703.5 | 2.36× faster |
| Arguments: astype dtype | 8 × 3, float64 | 390.8 | 165.4 | 2.36× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,445.5 | 611.5 | 2.36× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,173.0 | 1,763.5 | 2.37× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,401.5 | 1,437.0 | 2.37× faster |
| integer operator.multiply | 3 elements, int64 | 393.9 | 166.4 | 2.37× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 948.5 | 400.5 | 2.37× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,308.5 | 552.5 | 2.37× faster |
| operator.right shift | 3 elements | 438.1 | 184.8 | 2.37× faster |
| bitwise or | 3 elements | 380.5 | 160.5 | 2.37× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,410.0 | 594.5 | 2.37× faster |
| divmod | 3 elements | 922.9 | 389.1 | 2.37× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,329.5 | 560.0 | 2.37× faster |
| arccos | 3 elements | 336.9 | 141.9 | 2.37× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,383.5 | 582.5 | 2.38× faster |
| Output reuse: logical not | 8 × 3, float64 | 404.6 | 170.3 | 2.38× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 864.5 | 363.5 | 2.38× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,345.0 | 565.5 | 2.38× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,385.5 | 582.5 | 2.38× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,289.5 | 542.0 | 2.38× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,265.0 | 1,372.0 | 2.38× faster |
| sqrt out | 8 elements | 376.2 | 158.0 | 2.38× faster |
| nonzero | 3 elements | 508.7 | 213.6 | 2.38× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 24,877.5 | 10,437.0 | 2.38× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,340.5 | 562.0 | 2.39× faster |
| operator.floordiv | 3 elements | 414.3 | 173.4 | 2.39× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,874.0 | 2,039.5 | 2.39× faster |
| integer absolute | 1,024 elements, int64 | 620.9 | 259.8 | 2.39× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 17,053.0 | 7,133.5 | 2.39× faster |
| copysign | 3 elements | 403.4 | 168.6 | 2.39× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,303.0 | 544.0 | 2.40× faster |
| 3D vector component-wise division | pre-existing rows | 387.6 | 161.7 | 2.40× faster |
| integer abs | 1,024 elements, int64 | 622.9 | 259.6 | 2.40× faster |
| pow | 3 elements | 414.2 | 172.6 | 2.40× faster |
| atleast 1d | 3 elements | 242.9 | 101.2 | 2.40× faster |
| integer operator.not equal | 1,024 elements, int64 | 699.1 | 290.7 | 2.40× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 18,604.5 | 7,733.0 | 2.41× faster |
| bitwise or | 1,024 elements | 711.0 | 295.4 | 2.41× faster |
| atleast 2d | 1,024 elements | 465.3 | 193.3 | 2.41× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 18,557.5 | 7,695.5 | 2.41× faster |
| atleast 1d | 1,024 elements | 243.1 | 100.7 | 2.41× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,374.5 | 569.0 | 2.42× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,319.5 | 546.0 | 2.42× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 858.0 | 354.5 | 2.42× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,484.0 | 613.0 | 2.42× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,316.0 | 543.5 | 2.42× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 17,917.0 | 7,394.5 | 2.42× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 4,937.0 | 2,037.5 | 2.42× faster |
| transpose | 16 × 64 | 364.2 | 150.3 | 2.42× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,856.0 | 2,004.0 | 2.42× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,692.5 | 2,349.0 | 2.42× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 19,416.0 | 8,002.5 | 2.43× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 19,141.0 | 7,886.5 | 2.43× faster |
| atleast 2d | 3 elements | 467.9 | 192.7 | 2.43× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 2,414.8 | 994.2 | 2.43× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 3,912.5 | 1,610.5 | 2.43× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 17,313.5 | 7,122.0 | 2.43× faster |
| bitwise not | 3 elements | 330.2 | 135.8 | 2.43× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,408.0 | 579.0 | 2.43× faster |
| invert | 3 elements | 330.1 | 135.7 | 2.43× faster |
| integer operator.invert | 1,024 elements, int64 | 623.3 | 256.2 | 2.43× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 18,744.5 | 7,698.5 | 2.43× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 1,482.4 | 608.4 | 2.44× faster |
| integer operator.subtract | 3 elements, int64 | 393.3 | 161.3 | 2.44× faster |
| shape | 1,024 elements | 203.5 | 83.3 | 2.44× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,358.5 | 555.5 | 2.45× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,407.5 | 575.5 | 2.45× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 25,783.0 | 10,534.5 | 2.45× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 25,000.0 | 10,213.5 | 2.45× faster |
| diff | 1,024 elements | 2,423.8 | 986.7 | 2.46× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 8,174.0 | 3,327.5 | 2.46× faster |
| shape | 3 elements | 204.2 | 83.1 | 2.46× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 24,746.0 | 10,053.0 | 2.46× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,842.0 | 1,154.5 | 2.46× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,345.5 | 546.5 | 2.46× faster |
| isscalar | 1,024 elements | 679.1 | 275.8 | 2.46× faster |
| transpose | 1 × 3 | 369.7 | 150.0 | 2.46× faster |
| isscalar | 3 elements | 680.6 | 275.8 | 2.47× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,993.5 | 1,213.0 | 2.47× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,330.5 | 538.5 | 2.47× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 4,602.5 | 1,862.5 | 2.47× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 5,002.0 | 2,023.5 | 2.47× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 890.0 | 360.0 | 2.47× faster |
| result type | 3 elements | 184.2 | 74.5 | 2.47× faster |
| result type | 1,024 elements | 183.5 | 74.2 | 2.47× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,379.0 | 557.5 | 2.47× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,373.0 | 555.0 | 2.47× faster |
| integer operator.power | 3 elements, int64 | 386.0 | 156.0 | 2.47× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,347.0 | 544.0 | 2.48× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 488.0 | 197.0 | 2.48× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 4,491.5 | 1,812.0 | 2.48× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 956.0 | 385.5 | 2.48× faster |
| logical and | 3 elements | 393.7 | 158.4 | 2.49× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 2,247.0 | 903.8 | 2.49× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 5,068.5 | 2,038.5 | 2.49× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 2,042.5 | 821.0 | 2.49× faster |
| unravel index | 3 elements | 790.5 | 317.7 | 2.49× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,382.5 | 555.0 | 2.49× faster |
| equal | 3 elements | 379.2 | 152.2 | 2.49× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,319.5 | 529.5 | 2.49× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,858.6 | 745.8 | 2.49× faster |
| Arguments: stack dtype | 8 × 3, float64 | 2,140.9 | 859.0 | 2.49× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1,234.0 | 495.0 | 2.49× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,318.0 | 528.5 | 2.49× faster |
| Output reuse: floor | 8 × 3, float64 | 387.4 | 155.3 | 2.49× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,849.0 | 1,142.0 | 2.49× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 4,975.0 | 1,994.0 | 2.49× faster |
| positive | 3 elements | 334.5 | 133.8 | 2.50× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 16,708.0 | 6,682.0 | 2.50× faster |
| Output reuse: vecdot | 8 × 3, float64 | 946.8 | 378.5 | 2.50× faster |
| integer maximum | 3 elements, int64 | 371.6 | 148.5 | 2.50× faster |
| integer operator.less | 3 elements, int64 | 421.4 | 168.3 | 2.50× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,377.5 | 550.0 | 2.50× faster |
| Output reuse: ceil | 8 × 3, float64 | 390.1 | 155.7 | 2.51× faster |
| diagonal | 32 × 32 | 612.1 | 244.3 | 2.51× faster |
| not equal | 3 elements | 376.9 | 150.4 | 2.51× faster |
| maximum | 1,024 elements | 706.4 | 281.8 | 2.51× faster |
| logical and | 1,024 elements | 1,613.7 | 643.7 | 2.51× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 616.3 | 245.7 | 2.51× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 18,839.5 | 7,509.0 | 2.51× faster |
| minimum | 1,024 elements | 708.4 | 281.8 | 2.51× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 962.8 | 382.9 | 2.51× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,392.0 | 553.5 | 2.51× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,349.5 | 536.5 | 2.52× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 5,018.0 | 1,993.5 | 2.52× faster |
| arctan | 1,024 elements | 6,232.8 | 2,474.3 | 2.52× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 18,242.0 | 7,238.0 | 2.52× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,904.5 | 1,152.0 | 2.52× faster |
| Output reuse: left shift | 512 × 3, int64 | 1,160.7 | 460.2 | 2.52× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 1,861.0 | 737.5 | 2.52× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,201.0 | 2,060.0 | 2.52× faster |
| Output reuse: sqrt | 8 × 3, float64 | 377.5 | 149.5 | 2.53× faster |
| integer operator.greater equal | 3 elements, int64 | 422.5 | 167.3 | 2.53× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,007.5 | 1,586.0 | 2.53× faster |
| integer operator.greater | 3 elements, int64 | 422.3 | 167.1 | 2.53× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 2,056.0 | 813.5 | 2.53× faster |
| around.decimals | 3 elements | 2,300.6 | 908.8 | 2.53× faster |
| copysign | 1,024 elements | 1,279.0 | 505.2 | 2.53× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,297.5 | 512.5 | 2.53× faster |
| integer operator.equal | 3 elements, int64 | 423.7 | 167.3 | 2.53× faster |
| round.decimals | 3 elements | 2,276.5 | 898.8 | 2.53× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,006.5 | 1,976.5 | 2.53× faster |
| Output reuse: signbit | 8 × 3, float64 | 379.6 | 149.8 | 2.53× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,811.5 | 1,503.0 | 2.54× faster |
| bitwise and | 1,024 elements | 711.2 | 280.1 | 2.54× faster |
| bitwise invert | 3 elements | 345.7 | 136.1 | 2.54× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 468.0 | 184.0 | 2.54× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 738.0 | 290.0 | 2.54× faster |
| reshape | 3 elements | 640.6 | 251.7 | 2.55× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 496.5 | 195.0 | 2.55× faster |
| diagonal | 1 × 3 | 621.8 | 244.2 | 2.55× faster |
| integer operator.not equal | 3 elements, int64 | 424.0 | 166.5 | 2.55× faster |
| log1p | 1,024 elements | 8,403.7 | 3,297.5 | 2.55× faster |
| arcsin | 1,024 elements | 6,268.5 | 2,456.4 | 2.55× faster |
| Output reuse: invert | 8 × 3, int64 | 376.0 | 147.3 | 2.55× faster |
| integer abs | 3 elements, int64 | 330.5 | 129.4 | 2.55× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,904.0 | 1,528.5 | 2.55× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 739.1 | 289.1 | 2.56× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,343.5 | 2,089.0 | 2.56× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 727.3 | 284.2 | 2.56× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 1,327.0 | 518.5 | 2.56× faster |
| greater equal | 3 elements | 381.5 | 149.0 | 2.56× faster |
| integer absolute | 3 elements, int64 | 331.7 | 129.5 | 2.56× faster |
| integer operator.bitwise and | 3 elements, int64 | 394.8 | 154.1 | 2.56× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,014.0 | 1,566.5 | 2.56× faster |
| integer operator.less equal | 3 elements, int64 | 422.8 | 165.0 | 2.56× faster |
| logical not | 3 elements | 353.7 | 137.9 | 2.56× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 24,892.0 | 9,692.0 | 2.57× faster |
| fmin | 3 elements | 433.2 | 168.6 | 2.57× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,893.5 | 1,125.0 | 2.57× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 18,197.5 | 7,074.5 | 2.57× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,321.0 | 513.5 | 2.57× faster |
| operator.xor | 1,024 elements | 735.3 | 285.5 | 2.58× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,392.0 | 540.0 | 2.58× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,370.5 | 531.5 | 2.58× faster |
| Output reuse: isnan | 8 × 3, float64 | 392.2 | 152.0 | 2.58× faster |
| Output reuse: arctan | 512 × 3, float64 | 8,962.5 | 3,471.8 | 2.58× faster |
| squared distance | 1,024 elements | 1,691.5 | 654.9 | 2.58× faster |
| integer negative | 3 elements, int64 | 348.7 | 134.6 | 2.59× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 3,019.5 | 1,165.5 | 2.59× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,019.5 | 1,165.0 | 2.59× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,337.5 | 516.0 | 2.59× faster |
| interp.unordered | 3 elements | 804.8 | 310.3 | 2.59× faster |
| where(condition): 2d | 8 × 2 | 675.5 | 260.4 | 2.59× faster |
| fmax | 3 elements | 433.0 | 166.9 | 2.59× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 953.5 | 367.5 | 2.59× faster |
| Output reuse: rint | 8 × 3, float64 | 398.2 | 153.4 | 2.60× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,206.5 | 464.5 | 2.60× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,421.5 | 547.0 | 2.60× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,170.0 | 1,219.5 | 2.60× faster |
| in-place right shift | 1,024 elements | 1,334.5 | 513.0 | 2.60× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 4,085.5 | 1,569.5 | 2.60× faster |
| maximum | 3 elements | 382.1 | 146.7 | 2.60× faster |
| frombuffer.offset | 1,024 elements | 486.1 | 186.4 | 2.61× faster |
| integer operator.multiply | 1,024 elements, int64 | 850.0 | 325.8 | 2.61× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,343.0 | 2,047.5 | 2.61× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 1,372.5 | 525.5 | 2.61× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,342.0 | 1,279.5 | 2.61× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,451.5 | 555.5 | 2.61× faster |
| less equal | 3 elements | 398.2 | 152.3 | 2.61× faster |
| power | 3 elements | 451.6 | 172.7 | 2.61× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,363.5 | 2,051.0 | 2.62× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 21,185.0 | 8,099.0 | 2.62× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 480.0 | 183.5 | 2.62× faster |
| Arguments: tobytes order | 8 × 3, float64 | 401.1 | 153.3 | 2.62× faster |
| less | 3 elements | 397.4 | 151.8 | 2.62× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 18,154.5 | 6,931.0 | 2.62× faster |
| Output reuse: arcsin | 512 × 3, float64 | 9,245.2 | 3,529.5 | 2.62× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,437.0 | 2,072.5 | 2.62× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 23,336.5 | 8,891.0 | 2.62× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 18,384.0 | 7,003.0 | 2.63× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 3,837.5 | 1,461.5 | 2.63× faster |
| integer minimum | 3 elements, int64 | 389.7 | 148.4 | 2.63× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,525.5 | 2,101.5 | 2.63× faster |
| copy | 1,024 elements | 719.8 | 273.7 | 2.63× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,127.0 | 1,188.5 | 2.63× faster |
| logical xor | 1,024 elements | 1,609.7 | 611.5 | 2.63× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 495.5 | 188.0 | 2.64× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 25,327.0 | 9,599.0 | 2.64× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,420.5 | 2,052.0 | 2.64× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,375.5 | 2,034.0 | 2.64× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 13,135.0 | 4,969.0 | 2.64× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 865.1 | 327.2 | 2.64× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 17,389.0 | 6,575.5 | 2.64× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 24,451.0 | 9,244.0 | 2.65× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,489.0 | 2,074.5 | 2.65× faster |
| frombuffer.offset | 3 elements | 494.5 | 186.7 | 2.65× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 5,727.5 | 2,162.0 | 2.65× faster |
| Arguments: round decimals | 512 × 3, float64 | 3,926.5 | 1,481.7 | 2.65× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 1,232.5 | 465.0 | 2.65× faster |
| vstack | 1,024 elements | 2,463.7 | 928.8 | 2.65× faster |
| log2 | 1,024 elements | 7,467.4 | 2,814.9 | 2.65× faster |
| Output reuse: isinf | 8 × 3, float64 | 396.7 | 149.5 | 2.65× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,286.0 | 1,238.0 | 2.65× faster |
| flip | 3 elements | 412.6 | 155.3 | 2.66× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,473.0 | 554.0 | 2.66× faster |
| matmul | 1,024 elements | 878.1 | 330.2 | 2.66× faster |
| flip | 1,024 elements | 424.2 | 159.5 | 2.66× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,295.5 | 1,238.5 | 2.66× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 484.5 | 182.0 | 2.66× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 2,171.5 | 815.5 | 2.66× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 18,644.0 | 7,001.0 | 2.66× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 25,481.5 | 9,568.5 | 2.66× faster |
| right shift | 1,024 elements | 774.0 | 289.8 | 2.67× faster |
| mod | 3 elements | 390.2 | 146.0 | 2.67× faster |
| sign | 3 elements | 359.0 | 134.3 | 2.67× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,394.5 | 2,390.5 | 2.67× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,567.0 | 2,079.0 | 2.68× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 5,799.5 | 2,165.5 | 2.68× faster |
| integer operator.absolute | 1,024 elements, int64 | 676.3 | 252.4 | 2.68× faster |
| Output reuse: isfinite | 8 × 3, float64 | 396.0 | 147.6 | 2.68× faster |
| Output reuse: abs | 8 × 3, float64 | 399.6 | 148.9 | 2.68× faster |
| integer positive | 3 elements, int64 | 356.2 | 132.7 | 2.68× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 24,617.5 | 9,168.5 | 2.69× faster |
| Output reuse: isneginf | 512 × 3, float64 | 2,045.8 | 761.7 | 2.69× faster |
| remainder | 3 elements | 389.2 | 144.9 | 2.69× faster |
| Output reuse: log2 | 512 × 3, float64 | 10,751.7 | 4,001.0 | 2.69× faster |
| interp | 3 elements | 817.0 | 303.9 | 2.69× faster |
| Output reuse: positive | 8 × 3, float64 | 393.6 | 146.4 | 2.69× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,438.5 | 535.0 | 2.69× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 18,853.0 | 7,005.5 | 2.69× faster |
| count nonzero | 3 elements | 268.8 | 99.8 | 2.69× faster |
| greater | 3 elements | 407.1 | 151.1 | 2.69× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 966.0 | 357.5 | 2.70× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,578.5 | 2,433.5 | 2.70× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 25,235.5 | 9,331.0 | 2.70× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 24,211.0 | 8,949.5 | 2.71× faster |
| minimum | 3 elements | 398.9 | 147.4 | 2.71× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 728.0 | 269.0 | 2.71× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,382.0 | 2,357.0 | 2.71× faster |
| dot | 1,024 elements | 634.4 | 234.2 | 2.71× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 22,832.5 | 8,424.0 | 2.71× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 1,052.0 | 388.0 | 2.71× faster |
| integer operator.bitwise or | 3 elements, int64 | 411.8 | 151.8 | 2.71× faster |
| argwhere | 1,024 elements | 5,080.5 | 1,869.8 | 2.72× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 19,084.0 | 7,021.5 | 2.72× faster |
| variable-count repeat | 512 elements, float64, reversed | 15,430.0 | 5,671.5 | 2.72× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,356.0 | 498.0 | 2.72× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,420.5 | 521.0 | 2.73× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,215.0 | 445.5 | 2.73× faster |
| variable-count repeat | 512 elements, float64, contiguous | 14,897.5 | 5,460.0 | 2.73× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,480.5 | 542.0 | 2.73× faster |
| Output reuse: log1p | 512 × 3, float64 | 12,912.1 | 4,725.3 | 2.73× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,534.0 | 2,391.0 | 2.73× faster |
| sqrt | 3 elements | 327.2 | 119.6 | 2.74× faster |
| squeeze | 1 × 3 | 295.9 | 108.1 | 2.74× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,308.0 | 477.5 | 2.74× faster |
| arange | 3 elements | 354.8 | 129.5 | 2.74× faster |
| operator.left shift | 3 elements | 435.5 | 158.8 | 2.74× faster |
| isposinf | 1,024 elements | 2,192.6 | 799.5 | 2.74× faster |
| integer operator.invert | 3 elements, int64 | 350.3 | 127.7 | 2.74× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 3,875.5 | 1,408.0 | 2.75× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,334.5 | 1,211.0 | 2.75× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,958.0 | 711.0 | 2.75× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 5,173.3 | 1,877.6 | 2.76× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,483.0 | 538.0 | 2.76× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,399.5 | 507.5 | 2.76× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,336.0 | 1,209.5 | 2.76× faster |
| Output reuse: negative | 8 × 3, float64 | 414.2 | 150.0 | 2.76× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 408.3 | 147.8 | 2.76× faster |
| Output reuse: fabs | 8 × 3, float64 | 410.7 | 148.6 | 2.76× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 3,878.5 | 1,402.5 | 2.77× faster |
| integer true divide | 3 elements, int64 | 842.8 | 303.9 | 2.77× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 23,480.0 | 8,462.5 | 2.77× faster |
| arccos | 1,024 elements | 6,337.7 | 2,281.5 | 2.78× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,226.5 | 441.0 | 2.78× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,398.5 | 502.0 | 2.79× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,620.0 | 1,657.5 | 2.79× faster |
| variable-count repeat | 512 elements, int64, reversed | 15,383.5 | 5,510.0 | 2.79× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 1,175.3 | 420.7 | 2.79× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,179.0 | 422.0 | 2.79× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,215.5 | 434.5 | 2.80× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,393.5 | 498.0 | 2.80× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,139.5 | 406.5 | 2.80× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,425.5 | 508.0 | 2.81× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 4,556.5 | 1,623.5 | 2.81× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 1,814.5 | 646.0 | 2.81× faster |
| variable-count repeat | 512 elements, int64, contiguous | 14,813.0 | 5,273.5 | 2.81× faster |
| Output reuse: hypot | 8 × 3, float64 | 839.3 | 298.7 | 2.81× faster |
| left shift | 1,024 elements | 702.7 | 250.0 | 2.81× faster |
| negative | 3 elements | 344.1 | 122.4 | 2.81× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,181.0 | 420.0 | 2.81× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 964.0 | 342.5 | 2.81× faster |
| 2D vector absolute value | pre-existing rows | 347.8 | 123.4 | 2.82× faster |
| where(condition): 2d | 512 × 2 | 5,534.2 | 1,962.6 | 2.82× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 19,160.5 | 6,791.5 | 2.82× faster |
| 3D vector absolute value | pre-existing rows | 346.0 | 122.6 | 2.82× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,445.0 | 512.0 | 2.82× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 946.5 | 334.5 | 2.83× faster |
| 3D vector unary plus | pre-existing rows | 355.3 | 125.5 | 2.83× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 8,169.5 | 2,885.0 | 2.83× faster |
| Arguments: index range | 512 × 3, float64 | 26,897.9 | 9,493.2 | 2.83× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 568.7 | 200.7 | 2.83× faster |
| integer operator.positive | 3 elements, int64 | 354.8 | 125.1 | 2.84× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 1,455.0 | 513.0 | 2.84× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,544.0 | 1,248.0 | 2.84× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,178.0 | 414.5 | 2.84× faster |
| Output reuse: arccos | 512 × 3, float64 | 9,595.0 | 3,374.7 | 2.84× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 22,981.5 | 8,078.5 | 2.84× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,195.0 | 420.0 | 2.85× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 3,875.6 | 1,361.5 | 2.85× faster |
| abs | 3 elements | 347.1 | 121.9 | 2.85× faster |
| Arguments: take wrap | 512 × 3, float64 | 3,143.2 | 1,103.6 | 2.85× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,599.0 | 1,612.0 | 2.85× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,207.0 | 423.0 | 2.85× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,445.0 | 1,557.5 | 2.85× faster |
| ones | 1,024 elements | 1,083.9 | 378.4 | 2.86× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,459.0 | 509.0 | 2.87× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,427.0 | 496.5 | 2.87× faster |
| operator.matmul | 1,024 elements | 846.4 | 294.0 | 2.88× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,263.5 | 2,173.5 | 2.88× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,556.5 | 1,580.0 | 2.88× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,601.0 | 1,247.5 | 2.89× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,402.5 | 1,524.5 | 2.89× faster |
| integer divide | 3 elements, int64 | 842.2 | 291.6 | 2.89× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,179.0 | 408.0 | 2.89× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 4,632.0 | 1,602.5 | 2.89× faster |
| fliplr | 1,024 elements | 349.3 | 120.7 | 2.89× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 4,478.5 | 1,546.5 | 2.90× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 4,636.5 | 1,600.5 | 2.90× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 8,004.5 | 2,761.0 | 2.90× faster |
| squared length | 1,024 elements | 657.8 | 226.8 | 2.90× faster |
| vecdot | 1,024 elements | 777.9 | 268.0 | 2.90× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 18,403.0 | 6,340.0 | 2.90× faster |
| integer operator.negative | 3 elements, int64 | 369.9 | 127.3 | 2.91× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,508.5 | 1,551.5 | 2.91× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,451.5 | 1,531.5 | 2.91× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,325.5 | 455.0 | 2.91× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,354.0 | 1,493.0 | 2.92× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,399.5 | 479.5 | 2.92× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,691.0 | 1,949.5 | 2.92× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,438.5 | 492.5 | 2.92× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,244.0 | 1,109.5 | 2.92× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,136.0 | 388.5 | 2.92× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 1,167.0 | 399.0 | 2.92× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 18,453.0 | 6,306.5 | 2.93× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,762.5 | 1,282.0 | 2.93× faster |
| arange | 1,024 elements | 693.6 | 236.1 | 2.94× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,185.5 | 403.5 | 2.94× faster |
| inner | 1,024 elements | 827.8 | 281.6 | 2.94× faster |
| flatnonzero | 3 elements | 890.2 | 302.7 | 2.94× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,727.0 | 1,944.5 | 2.95× faster |
| random.rand | 3 elements | 517.8 | 175.8 | 2.95× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,130.5 | 1,062.0 | 2.95× faster |
| fliplr | 3 elements | 355.3 | 120.5 | 2.95× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,164.5 | 394.5 | 2.95× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 23,809.0 | 8,064.5 | 2.95× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 4,362.0 | 1,476.5 | 2.95× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,309.5 | 1,458.5 | 2.95× faster |
| in-place floor divide | 3 elements | 925.0 | 313.0 | 2.96× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 22,513.5 | 7,617.0 | 2.96× faster |
| Arguments: unique equal nan | 512 elements | 11,333.0 | 3,833.1 | 2.96× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,571.0 | 1,546.0 | 2.96× faster |
| log10 | 1,024 elements | 9,437.4 | 3,190.9 | 2.96× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,403.0 | 474.0 | 2.96× faster |
| Arguments: reshape copy | 8 × 3, float64 | 1,069.5 | 359.9 | 2.97× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 4,016.0 | 1,351.0 | 2.97× faster |
| array equal | 1,024 elements | 1,640.1 | 551.1 | 2.98× faster |
| absolute | 3 elements | 363.1 | 122.0 | 2.98× faster |
| Arguments: take wrap | 8 × 3, float64 | 994.3 | 334.0 | 2.98× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,518.6 | 510.1 | 2.98× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,367.0 | 1,466.5 | 2.98× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,840.0 | 1,289.5 | 2.98× faster |
| 2D vector unary plus | pre-existing rows | 372.1 | 124.9 | 2.98× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 795.5 | 267.0 | 2.98× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,513.0 | 2,186.0 | 2.98× faster |
| column stack | 3 elements | 1,687.7 | 566.4 | 2.98× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,768.5 | 1,264.5 | 2.98× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,407.5 | 472.0 | 2.98× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,321.5 | 443.0 | 2.98× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 1,156.5 | 387.0 | 2.99× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 1,203.0 | 402.0 | 2.99× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 738.0 | 246.5 | 2.99× faster |
| around.decimals | 1,024 elements | 3,735.5 | 1,247.2 | 3.00× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,899.5 | 633.9 | 3.00× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 2,195.5 | 732.4 | 3.00× faster |
| fmin.different | 3 elements | 390.3 | 130.2 | 3.00× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 2,197.4 | 732.2 | 3.00× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,542.0 | 1,513.0 | 3.00× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,186.0 | 395.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,430.0 | 476.0 | 3.00× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,343.0 | 447.0 | 3.00× faster |
| Arguments: stack axis | 8 × 3, float64 | 2,285.8 | 760.4 | 3.01× faster |
| Output reuse: round | 512 × 3, float64 | 1,342.2 | 446.4 | 3.01× faster |
| Arguments: take clip | 8 × 3, float64 | 980.5 | 326.1 | 3.01× faster |
| sign | 1,024 elements | 1,211.0 | 402.7 | 3.01× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,461.5 | 486.0 | 3.01× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 4,573.0 | 1,520.0 | 3.01× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,666.0 | 1,550.0 | 3.01× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 4,636.0 | 1,540.0 | 3.01× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,440.0 | 1,472.5 | 3.02× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 23,180.5 | 7,685.5 | 3.02× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,759.5 | 1,245.5 | 3.02× faster |
| random.randint | 1,024 elements | 11,683.3 | 3,863.8 | 3.02× faster |
| array equiv | 1,024 elements | 2,042.8 | 675.4 | 3.02× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 13,158.5 | 4,346.0 | 3.03× faster |
| isneginf | 1,024 elements | 1,768.4 | 584.0 | 3.03× faster |
| argmin | 1,024 elements | 1,115.4 | 368.3 | 3.03× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 741.0 | 244.5 | 3.03× faster |
| integer operator.absolute | 3 elements, int64 | 369.7 | 121.9 | 3.03× faster |
| bool | scalar 1,024 | 255.2 | 84.1 | 3.03× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 795.5 | 262.0 | 3.04× faster |
| add | 1,024 elements | 791.7 | 260.7 | 3.04× faster |
| Array protocol: reversed | 1,024 int64 elements | 26,461.8 | 8,702.3 | 3.04× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 17,884.0 | 5,879.0 | 3.04× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,761.5 | 1,235.5 | 3.04× faster |
| Output reuse: sign | 512 × 3, float64 | 1,721.9 | 565.4 | 3.05× faster |
| Output reuse: clip | 8 × 3, float64 | 1,806.1 | 592.9 | 3.05× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,357.0 | 445.0 | 3.05× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,550.5 | 508.0 | 3.05× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 3,781.0 | 1,237.5 | 3.06× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 3,840.0 | 1,256.0 | 3.06× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 17,918.5 | 5,845.5 | 3.07× faster |
| ptp | 1,024 elements | 2,413.9 | 787.4 | 3.07× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 21,640.5 | 7,058.5 | 3.07× faster |
| round.decimals | 1,024 elements | 3,848.1 | 1,255.1 | 3.07× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,622.5 | 1,507.0 | 3.07× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,780.5 | 1,558.0 | 3.07× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,332.5 | 434.0 | 3.07× faster |
| vstack | 3 elements | 1,861.9 | 606.0 | 3.07× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 3,635.5 | 1,182.5 | 3.07× faster |
| Output reuse: floor divide | 512 × 3, float64 | 13,638.9 | 4,435.7 | 3.07× faster |
| Array method: max | 3 elements | 540.9 | 175.8 | 3.08× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,331.0 | 432.5 | 3.08× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,329.5 | 432.0 | 3.08× faster |
| Output reuse: divmod | 512 × 3, float64 | 14,945.0 | 4,854.5 | 3.08× faster |
| integer positive | 1,024 elements, int64 | 595.8 | 193.5 | 3.08× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,331.0 | 432.0 | 3.08× faster |
| bool | scalar 3 | 255.2 | 82.8 | 3.08× faster |
| expm1 | 1,024 elements | 7,505.6 | 2,432.2 | 3.09× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,357.0 | 439.5 | 3.09× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,870.0 | 1,249.5 | 3.10× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 1,175.5 | 379.5 | 3.10× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,404.0 | 452.5 | 3.10× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,304.0 | 420.1 | 3.10× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,407.0 | 453.0 | 3.11× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,467.0 | 472.0 | 3.11× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 1,177.5 | 378.5 | 3.11× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,506.0 | 484.0 | 3.11× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,869.0 | 1,242.0 | 3.12× faster |
| Array protocol: contains | 1,024 int64 elements | 1,712.2 | 549.4 | 3.12× faster |
| Arguments: diff order axis | 512 × 3, float64 | 9,357.5 | 3,001.5 | 3.12× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 772.0 | 247.5 | 3.12× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,527.0 | 1,448.0 | 3.13× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 21,508.0 | 6,879.5 | 3.13× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,890.0 | 604.2 | 3.13× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,378.0 | 440.5 | 3.13× faster |
| stack | 1,024 elements | 2,571.1 | 821.5 | 3.13× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,872.5 | 1,234.5 | 3.14× faster |
| Array method: prod | 1,024 elements | 1,729.9 | 551.4 | 3.14× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,201.0 | 382.5 | 3.14× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,923.5 | 1,249.0 | 3.14× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 814.5 | 259.0 | 3.14× faster |
| Arguments: clip bounds | 512 × 3, float64 | 2,572.7 | 816.8 | 3.15× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,405.5 | 446.0 | 3.15× faster |
| operator.right shift | 1,024 elements | 862.1 | 273.3 | 3.15× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,596.5 | 1,456.5 | 3.16× faster |
| in-place power | 3 elements | 439.0 | 139.0 | 3.16× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 733.0 | 231.5 | 3.17× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 372.6 | 117.6 | 3.17× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,398.0 | 439.0 | 3.18× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 798.5 | 250.5 | 3.19× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 678.0 | 212.6 | 3.19× faster |
| Arguments: clip aliases | 512 × 3, float64 | 2,977.9 | 933.6 | 3.19× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,896.0 | 1,534.0 | 3.19× faster |
| 2D vector negation | pre-existing rows | 362.8 | 113.6 | 3.19× faster |
| nanmax | 1,024 elements, finite/NaN | 2,846.1 | 891.0 | 3.19× faster |
| Output reuse: fmin | 8 × 3, float64 | 684.1 | 214.1 | 3.20× faster |
| nanmin | 1,024 elements, finite/NaN | 2,845.0 | 890.0 | 3.20× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 822.0 | 257.0 | 3.20× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,538.4 | 480.9 | 3.20× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,927.5 | 1,227.5 | 3.20× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,077.5 | 1,586.0 | 3.20× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,396.5 | 436.0 | 3.20× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,428.5 | 445.5 | 3.21× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 3,716.5 | 1,158.5 | 3.21× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,788.0 | 1,492.0 | 3.21× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,403.0 | 437.0 | 3.21× faster |
| integer operator.true divide | 3 elements, int64 | 880.5 | 274.2 | 3.21× faster |
| sort | 3 elements, non-monotonic | 904.7 | 281.5 | 3.21× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,100.0 | 1,275.5 | 3.21× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,394.5 | 433.5 | 3.22× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,468.5 | 456.5 | 3.22× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 3,785.0 | 1,176.5 | 3.22× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,175.0 | 1,295.0 | 3.22× faster |
| diag | 3 elements | 1,140.7 | 353.5 | 3.23× faster |
| degrees | 1,024 elements | 1,747.7 | 541.2 | 3.23× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,184.5 | 1,602.5 | 3.24× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,316.0 | 406.0 | 3.24× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 857.5 | 264.5 | 3.24× faster |
| Arguments: searchsorted right | 512 elements | 981.0 | 302.3 | 3.25× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 3,766.0 | 1,160.5 | 3.25× faster |
| Arguments: index range | 8 × 3, float64 | 2,102.1 | 646.9 | 3.25× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 2,857.5 | 879.0 | 3.25× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,408.5 | 433.0 | 3.25× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 1,887.5 | 580.0 | 3.25× faster |
| diff | 3 elements | 1,678.5 | 515.2 | 3.26× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,434.0 | 440.0 | 3.26× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,327.0 | 407.0 | 3.26× faster |
| linspace: dtype=bool | 512 samples | 6,137.3 | 1,882.2 | 3.26× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,438.0 | 441.0 | 3.26× faster |
| rad2deg | 1,024 elements | 1,762.9 | 539.2 | 3.27× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 792.0 | 242.0 | 3.27× faster |
| array equal | 3 elements | 1,246.3 | 379.6 | 3.28× faster |
| in-place left shift | 1,024 elements | 1,166.0 | 355.0 | 3.28× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,195.0 | 363.5 | 3.29× faster |
| moveaxis | 16 × 64 | 2,071.9 | 628.7 | 3.30× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,516.0 | 460.0 | 3.30× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,315.0 | 1,004.5 | 3.30× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,081.0 | 1,236.5 | 3.30× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,427.5 | 432.5 | 3.30× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,379.0 | 417.5 | 3.30× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,269.5 | 384.0 | 3.31× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,417.5 | 428.5 | 3.31× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 1,127.3 | 340.4 | 3.31× faster |
| moveaxis | 1 × 3 | 2,082.5 | 628.8 | 3.31× faster |
| ix  | 1,024 elements | 1,986.8 | 599.8 | 3.31× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 684.9 | 206.3 | 3.32× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,935.8 | 582.9 | 3.32× faster |
| Array method: prod | 3 elements | 671.3 | 201.7 | 3.33× faster |
| trace | 32 × 32 | 1,030.5 | 309.3 | 3.33× faster |
| sum method: out | 8 × 4 × 3, float64 | 1,853.6 | 556.2 | 3.33× faster |
| vector norm: ord=0, axis=0 | 512 elements | 3,061.6 | 918.5 | 3.33× faster |
| 3D vector negation | pre-existing rows | 380.8 | 114.2 | 3.33× faster |
| Array method: sum | 1,024 elements | 766.7 | 229.9 | 3.33× faster |
| diag | 32 elements | 1,493.2 | 447.2 | 3.34× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,106.0 | 1,229.0 | 3.34× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 2,928.9 | 876.6 | 3.34× faster |
| Array protocol: iter | 1,024 int64 elements | 28,518.2 | 8,533.0 | 3.34× faster |
| array equiv | 3 elements | 1,665.1 | 498.1 | 3.34× faster |
| Output reuse: ptp | 8 × 3, float64 | 3,100.4 | 927.3 | 3.34× faster |
| Output reuse: fmax | 512 × 3, float64 | 1,401.7 | 419.2 | 3.34× faster |
| Output reuse: fmax | 8 × 3, float64 | 682.7 | 204.1 | 3.34× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,817.0 | 1,439.5 | 3.35× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 6,148.0 | 1,836.0 | 3.35× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,493.5 | 445.5 | 3.35× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,214.5 | 1,554.5 | 3.35× faster |
| trace | 1 × 3 | 982.6 | 292.9 | 3.35× faster |
| Output reuse: expm1 | 512 × 3, float64 | 11,581.8 | 3,452.3 | 3.35× faster |
| broadcast arrays | 1,024 elements | 1,190.8 | 354.8 | 3.36× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,945.5 | 1,175.5 | 3.36× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 3,652.5 | 1,087.5 | 3.36× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 6,207.5 | 1,846.5 | 3.36× faster |
| take | 3 elements | 861.5 | 256.2 | 3.36× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,747.0 | 1,114.0 | 3.36× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 2,436.8 | 721.8 | 3.38× faster |
| broadcast arrays | 3 elements | 1,201.3 | 355.8 | 3.38× faster |
| Output reuse: degrees | 512 × 3, float64 | 2,414.9 | 714.9 | 3.38× faster |
| cumsum | 1,024 elements | 3,960.8 | 1,172.4 | 3.38× faster |
| Array method: min | 3 elements | 541.4 | 160.1 | 3.38× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,478.0 | 437.0 | 3.38× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,903.0 | 1,153.0 | 3.39× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 7,142.7 | 2,107.9 | 3.39× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,463.0 | 1,314.5 | 3.40× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,360.5 | 400.5 | 3.40× faster |
| Output reuse: log10 | 512 × 3, float64 | 13,666.0 | 4,022.8 | 3.40× faster |
| Output reuse: logical not | 512 × 3, float64 | 1,495.4 | 440.0 | 3.40× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,438.5 | 423.0 | 3.40× faster |
| full | 1,024 elements | 1,029.1 | 302.5 | 3.40× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 18,559.0 | 5,444.0 | 3.41× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 1,128.9 | 331.0 | 3.41× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,028.0 | 1,181.0 | 3.41× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,614.0 | 1,352.5 | 3.41× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 761.0 | 223.0 | 3.41× faster |
| Output reuse: fmin | 512 × 3, float64 | 1,424.8 | 417.3 | 3.41× faster |
| linspace: dtype=float64 | 512 samples | 5,581.5 | 1,632.9 | 3.42× faster |
| Output reuse: argmin | 8 × 3, float64 | 894.6 | 261.7 | 3.42× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,011.0 | 1,173.0 | 3.42× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,421.0 | 414.5 | 3.43× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,388.5 | 404.0 | 3.44× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,347.0 | 391.5 | 3.44× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,844.0 | 1,406.5 | 3.44× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,479.5 | 429.5 | 3.44× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,442.5 | 418.5 | 3.45× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,257.0 | 364.5 | 3.45× faster |
| ix  | 3 elements | 1,996.2 | 578.7 | 3.45× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,552.1 | 449.6 | 3.45× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,427.5 | 413.0 | 3.46× faster |
| distance | 1,024 elements | 2,435.9 | 703.7 | 3.46× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,544.4 | 445.3 | 3.47× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,544.9 | 445.2 | 3.47× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 1,043.0 | 300.5 | 3.47× faster |
| operator.left shift | 1,024 elements | 751.6 | 216.4 | 3.47× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 4,050.0 | 1,166.0 | 3.47× faster |
| Output reuse: maximum | 512 × 3, float64 | 1,409.3 | 405.4 | 3.48× faster |
| linspace: dtype=int64 | 512 samples | 6,987.9 | 2,009.2 | 3.48× faster |
| ones like | 1,024 elements | 1,455.9 | 418.5 | 3.48× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 2,200.5 | 632.5 | 3.48× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 12,564.5 | 3,610.0 | 3.48× faster |
| Output reuse: stack | 8 × 3, float64 | 2,289.3 | 656.9 | 3.49× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 1,080.5 | 309.5 | 3.49× faster |
| rollaxis | 16 × 64 | 620.6 | 177.7 | 3.49× faster |
| Output reuse: argmax | 8 × 3, float64 | 915.5 | 262.1 | 3.49× faster |
| sin out | 512 elements | 4,015.9 | 1,149.4 | 3.49× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,465.5 | 419.0 | 3.50× faster |
| Output reuse: minimum | 512 × 3, float64 | 1,407.3 | 402.2 | 3.50× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,232.0 | 351.5 | 3.50× faster |
| Arguments: fromiter count | 512 Python integers | 10,305.3 | 2,938.5 | 3.51× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 12,516.0 | 3,565.5 | 3.51× faster |
| hstack | 1,024 elements | 1,883.6 | 535.6 | 3.52× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 19,683.0 | 5,595.0 | 3.52× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 21,096.5 | 5,996.5 | 3.52× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 1,152.4 | 327.1 | 3.52× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 11,682.5 | 3,312.0 | 3.53× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,481.5 | 1,270.5 | 3.53× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,602.0 | 1,304.0 | 3.53× faster |
| integer operator.positive | 1,024 elements, int64 | 650.3 | 184.2 | 3.53× faster |
| full like | 1,024 elements | 1,223.9 | 346.6 | 3.53× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 736.2 | 208.4 | 3.53× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,500.0 | 1,272.5 | 3.54× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,352.0 | 947.0 | 3.54× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,424.5 | 402.0 | 3.54× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 12,460.0 | 3,515.0 | 3.54× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 11,542.0 | 3,250.0 | 3.55× faster |
| Output reuse: copysign | 8 × 3, float64 | 662.4 | 186.5 | 3.55× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 21,574.0 | 6,060.0 | 3.56× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 19,358.5 | 5,436.0 | 3.56× faster |
| rollaxis | 1 × 3 | 621.9 | 174.5 | 3.56× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 802.0 | 225.0 | 3.56× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,441.5 | 404.0 | 3.57× faster |
| cross | 1,024 × 3 | 22,943.5 | 6,427.7 | 3.57× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,987.5 | 1,397.0 | 3.57× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 19,975.0 | 5,594.5 | 3.57× faster |
| int64 | scalar 3 | 289.5 | 81.0 | 3.57× faster |
| Output reuse: cos | 512 × 3, float64 | 10,658.7 | 2,978.3 | 3.58× faster |
| intp | scalar 3 | 289.4 | 80.8 | 3.58× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,555.0 | 1,271.0 | 3.58× faster |
| Output reuse: greater equal | 8 × 3, float64 | 664.8 | 185.4 | 3.59× faster |
| int64 | scalar 1,024 | 289.9 | 80.8 | 3.59× faster |
| intp | scalar 1,024 | 290.0 | 80.7 | 3.59× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 3,570.5 | 989.9 | 3.61× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 12,360.0 | 3,424.5 | 3.61× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 3,599.0 | 996.1 | 3.61× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 27,774.0 | 7,683.0 | 3.61× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 21,959.0 | 6,066.5 | 3.62× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 11,565.5 | 3,195.0 | 3.62× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,614.5 | 1,274.0 | 3.62× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,839.0 | 1,335.5 | 3.62× faster |
| eye | 2 × 2 | 1,188.7 | 327.9 | 3.63× faster |
| logical or | 1,024 elements | 1,615.1 | 445.5 | 3.63× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,701.5 | 1,021.0 | 3.63× faster |
| sin | 1,024 elements | 6,804.2 | 1,876.8 | 3.63× faster |
| fromiter | 1,024 elements | 19,886.4 | 5,480.9 | 3.63× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,742.5 | 1,305.5 | 3.63× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,679.0 | 1,287.5 | 3.63× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,853.5 | 1,334.5 | 3.64× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,723.0 | 1,298.0 | 3.64× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,820.5 | 1,324.5 | 3.64× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 11,575.5 | 3,179.5 | 3.64× faster |
| Output reuse: minimum | 8 × 3, float64 | 683.1 | 187.4 | 3.65× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 11,567.5 | 3,173.0 | 3.65× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 3,720.0 | 1,020.1 | 3.65× faster |
| Output reuse: sin | 512 × 3, float64 | 10,323.1 | 2,823.7 | 3.66× faster |
| Output reuse: copysign | 512 × 3, float64 | 1,903.9 | 520.5 | 3.66× faster |
| Output reuse: maximum | 8 × 3, float64 | 680.7 | 185.9 | 3.66× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,719.5 | 1,285.5 | 3.67× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,638.0 | 1,262.5 | 3.67× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,750.0 | 1,561.5 | 3.68× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,680.0 | 1,269.5 | 3.69× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,573.0 | 966.0 | 3.70× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 6,623.0 | 1,790.5 | 3.70× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 2,574.5 | 695.5 | 3.70× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 6,460.5 | 1,745.0 | 3.70× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 11,808.5 | 3,186.5 | 3.71× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 21,714.5 | 5,858.0 | 3.71× faster |
| linspace: endpoint=False | 512 samples | 4,671.9 | 1,259.9 | 3.71× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,700.5 | 1,265.5 | 3.71× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 13,305.0 | 3,579.0 | 3.72× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 11,430.0 | 3,072.0 | 3.72× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 11,600.0 | 3,116.5 | 3.72× faster |
| linalg.norm | 1,024 elements | 1,157.0 | 310.6 | 3.73× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,749.5 | 1,539.0 | 3.74× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,689.5 | 1,254.5 | 3.74× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 13,357.5 | 3,567.5 | 3.74× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,637.0 | 1,238.0 | 3.75× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,716.0 | 1,525.5 | 3.75× faster |
| 2D vector addition | indexed row, tuple as right operand | 833.0 | 222.2 | 3.75× faster |
| Arguments: index tuple | 8 × 3, float64 | 1,606.4 | 428.2 | 3.75× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 19,877.5 | 5,293.0 | 3.76× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,074.5 | 1,351.0 | 3.76× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 12,016.5 | 3,199.0 | 3.76× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,637.5 | 1,234.5 | 3.76× faster |
| Arguments: index tuple | 512 × 3, float64 | 1,609.7 | 428.3 | 3.76× faster |
| Array method: any | 3 elements | 1,210.8 | 321.5 | 3.77× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,762.0 | 1,529.5 | 3.77× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,636.0 | 1,230.0 | 3.77× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,680.5 | 1,241.5 | 3.77× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 806.1 | 213.6 | 3.77× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 3,360.6 | 890.4 | 3.77× faster |
| cos | 1,024 elements | 7,604.1 | 2,014.7 | 3.77× faster |
| Output reuse: positive | 512 × 3, float64 | 1,017.9 | 269.6 | 3.78× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 11,164.5 | 2,951.5 | 3.78× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,565.0 | 1,470.0 | 3.79× faster |
| Arguments: index memoryview | 512 × 3, float64 | 7,541.6 | 1,991.7 | 3.79× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 3,615.0 | 954.0 | 3.79× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 1,206.2 | 317.8 | 3.80× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 4,983.5 | 1,311.0 | 3.80× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 1,971.7 | 515.9 | 3.82× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,718.5 | 1,232.5 | 3.83× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 1,215.7 | 317.4 | 3.83× faster |
| Output reuse: equal | 8 × 3, float64 | 655.1 | 171.0 | 3.83× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,744.0 | 1,238.0 | 3.83× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 13,396.5 | 3,477.5 | 3.85× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 5,524.5 | 1,431.0 | 3.86× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 11,105.0 | 2,874.0 | 3.86× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 3,776.0 | 976.8 | 3.87× faster |
| Output reuse: tan | 512 × 3, float64 | 11,046.8 | 2,857.5 | 3.87× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 12,038.0 | 3,113.5 | 3.87× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,610.0 | 1,444.5 | 3.88× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 840.6 | 216.3 | 3.89× faster |
| meshgrid | two 32-element vectors | 12,050.6 | 3,100.7 | 3.89× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 2,466.1 | 633.7 | 3.89× faster |
| linspace: retstep=True | 512 samples | 5,175.1 | 1,329.8 | 3.89× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 2,319.5 | 596.0 | 3.89× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 846.5 | 217.3 | 3.90× faster |
| 3D vector addition | indexed row, tuple as left operand | 867.7 | 222.7 | 3.90× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 860.4 | 220.8 | 3.90× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 11,162.0 | 2,864.0 | 3.90× faster |
| 3D vector addition | indexed row, tuple as right operand | 873.7 | 223.9 | 3.90× faster |
| bincount | 1,024 elements | 1,275.6 | 326.8 | 3.90× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 13,374.0 | 3,425.0 | 3.90× faster |
| Output reuse: not equal | 8 × 3, float64 | 655.2 | 167.5 | 3.91× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 11,052.5 | 2,825.5 | 3.91× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 818.2 | 209.0 | 3.91× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 854.1 | 217.9 | 3.92× faster |
| eye | 32 × 32 | 1,646.7 | 419.6 | 3.92× faster |
| clip | 1,024 elements | 2,298.7 | 585.4 | 3.93× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 3,238.0 | 824.5 | 3.93× faster |
| stack | 3 elements | 1,894.2 | 482.2 | 3.93× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,621.5 | 1,176.0 | 3.93× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,826.0 | 1,480.5 | 3.94× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 846.9 | 215.1 | 3.94× faster |
| Output reuse: less | 8 × 3, float64 | 667.6 | 169.5 | 3.94× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,916.5 | 991.5 | 3.95× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,975.5 | 1,512.0 | 3.95× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,858.5 | 1,480.5 | 3.96× faster |
| 2D vector addition | indexed row, tuple as left operand | 856.7 | 216.4 | 3.96× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,106.0 | 1,037.0 | 3.96× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 10,934.0 | 2,757.5 | 3.97× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 1,519.0 | 383.0 | 3.97× faster |
| Output reuse: less equal | 8 × 3, float64 | 668.2 | 167.8 | 3.98× faster |
| round | 1,024 elements | 1,283.1 | 322.1 | 3.98× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 5,150.0 | 1,292.5 | 3.98× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 7,248.5 | 1,819.0 | 3.98× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,709.5 | 1,181.5 | 3.99× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 20,498.5 | 5,142.0 | 3.99× faster |
| ravel multi index | 3 elements | 1,041.5 | 261.2 | 3.99× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,504.0 | 377.0 | 3.99× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 10,982.5 | 2,752.5 | 3.99× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,970.5 | 993.0 | 4.00× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 5,152.0 | 1,286.0 | 4.01× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 875.5 | 218.4 | 4.01× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 5,755.5 | 1,435.0 | 4.01× faster |
| Output reuse: greater | 8 × 3, float64 | 664.9 | 165.7 | 4.01× faster |
| expand dims | 1,024 elements | 1,297.3 | 323.1 | 4.02× faster |
| expand dims | 3 elements | 1,298.2 | 323.3 | 4.02× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,618.0 | 1,642.0 | 4.03× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,694.0 | 1,409.5 | 4.04× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 5,025.5 | 1,244.0 | 4.04× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,755.0 | 1,424.5 | 4.04× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,327.0 | 1,565.0 | 4.04× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 783.0 | 193.5 | 4.05× faster |
| full like | 3 elements | 866.8 | 214.1 | 4.05× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,256.5 | 556.5 | 4.05× faster |
| Arguments: searchsorted right | 8 elements | 972.5 | 239.8 | 4.06× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,361.5 | 335.0 | 4.06× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,317.5 | 570.0 | 4.07× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,173.0 | 1,024.5 | 4.07× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 858.5 | 210.6 | 4.08× faster |
| Output reuse: radians | 512 × 3, float64 | 2,429.6 | 596.0 | 4.08× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,205.0 | 1,275.5 | 4.08× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,065.5 | 1,238.5 | 4.09× faster |
| unique: return index | 512 elements | 14,547.0 | 3,556.5 | 4.09× faster |
| amin | 1,024 elements | 1,452.2 | 354.9 | 4.09× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,273.5 | 555.5 | 4.09× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 891.9 | 217.7 | 4.10× faster |
| linalg.det | 32 × 32 | 9,799.0 | 2,391.0 | 4.10× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 19,774.5 | 4,822.5 | 4.10× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 21,237.0 | 5,177.0 | 4.10× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 12,856.0 | 3,132.5 | 4.10× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 7,201.5 | 1,752.5 | 4.11× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 1,170.5 | 284.1 | 4.12× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 12,486.0 | 3,029.5 | 4.12× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,504.0 | 607.5 | 4.12× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,125.5 | 1,237.5 | 4.14× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 890.6 | 214.8 | 4.15× faster |
| fabs | 1,024 elements | 1,811.5 | 436.5 | 4.15× faster |
| Array protocol: iter | 3 int64 elements | 588.5 | 141.4 | 4.16× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 888.3 | 213.4 | 4.16× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 13,033.0 | 3,129.5 | 4.16× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,547.5 | 371.5 | 4.17× faster |
| amax | 1,024 elements | 1,456.9 | 349.5 | 4.17× faster |
| Arguments: full like shape | 8 × 3, float64 | 1,197.1 | 286.9 | 4.17× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,166.0 | 279.0 | 4.18× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,410.5 | 337.5 | 4.18× faster |
| full | 3 elements | 706.8 | 169.1 | 4.18× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 4,262.0 | 1,018.5 | 4.18× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 5,338.5 | 1,275.5 | 4.19× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 5,151.0 | 1,229.0 | 4.19× faster |
| outer | 1,024 elements | 13,064.4 | 3,116.4 | 4.19× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 22,230.5 | 5,302.0 | 4.19× faster |
| Arguments: ones like shape | 8 × 3, float64 | 1,205.3 | 287.4 | 4.19× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 12,797.0 | 3,051.0 | 4.19× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 22,416.5 | 5,339.0 | 4.20× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 21,788.5 | 5,187.5 | 4.20× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,469.0 | 587.0 | 4.21× faster |
| tan | 1,024 elements | 8,216.5 | 1,952.0 | 4.21× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 2,916.3 | 692.6 | 4.21× faster |
| around | 1,024 elements | 1,539.5 | 365.3 | 4.21× faster |
| broadcast to | 3 elements | 2,066.1 | 490.2 | 4.21× faster |
| deg2rad | 1,024 elements | 1,757.4 | 416.8 | 4.22× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,512.0 | 358.5 | 4.22× faster |
| Output reuse: logical xor | 512 × 3, float64 | 2,040.2 | 483.7 | 4.22× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,160.5 | 512.0 | 4.22× faster |
| determinant | 32 × 32 | 9,851.6 | 2,331.9 | 4.22× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 6,818.5 | 1,613.0 | 4.23× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,456.5 | 580.5 | 4.23× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,045.5 | 1,191.0 | 4.24× faster |
| radians | 1,024 elements | 1,771.9 | 417.5 | 4.24× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,264.5 | 1,004.5 | 4.25× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,431.0 | 572.0 | 4.25× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,302.5 | 539.5 | 4.27× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,563.5 | 599.0 | 4.28× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,476.0 | 577.0 | 4.29× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 21,931.5 | 5,110.5 | 4.29× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,727.7 | 402.5 | 4.29× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,512.0 | 585.0 | 4.29× faster |
| positive | 1,024 elements | 832.8 | 193.9 | 4.29× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 21,447.0 | 4,993.0 | 4.30× faster |
| vecdot | 3 elements | 661.7 | 153.8 | 4.30× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,905.0 | 907.5 | 4.30× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,259.5 | 1,220.5 | 4.31× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,278.0 | 1,224.5 | 4.31× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,580.5 | 598.0 | 4.32× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,317.5 | 536.5 | 4.32× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 4,463.5 | 1,033.0 | 4.32× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,538.5 | 356.0 | 4.32× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,489.5 | 575.5 | 4.33× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,479.0 | 341.5 | 4.33× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,294.5 | 529.5 | 4.33× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,437.0 | 562.0 | 4.34× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,474.5 | 570.5 | 4.34× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 4,167.5 | 960.0 | 4.34× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 5,114.0 | 1,177.5 | 4.34× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,543.5 | 355.0 | 4.35× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 21,523.0 | 4,940.5 | 4.36× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 5,347.5 | 1,224.5 | 4.37× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,429.0 | 327.0 | 4.37× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,499.5 | 571.0 | 4.38× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 9,606.6 | 2,192.6 | 4.38× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,374.0 | 541.0 | 4.39× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,495.0 | 568.5 | 4.39× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,508.0 | 343.5 | 4.39× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,217.5 | 1,187.0 | 4.40× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 5,073.5 | 1,152.0 | 4.40× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 2,793.0 | 633.5 | 4.41× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,522.0 | 345.0 | 4.41× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,503.0 | 340.5 | 4.41× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 4,348.0 | 985.0 | 4.41× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,841.5 | 417.0 | 4.42× faster |
| Output reuse: cumsum | 512 × 3, float64 | 8,600.3 | 1,944.0 | 4.42× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 5,007.0 | 1,131.0 | 4.43× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,405.0 | 543.0 | 4.43× faster |
| repeat | 3 elements | 872.6 | 197.0 | 4.43× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 5,229.0 | 1,180.0 | 4.43× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 2,374.0 | 535.5 | 4.43× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,437.5 | 549.0 | 4.44× faster |
| Output reuse: sum | 512 × 3, float64 | 8,908.4 | 2,002.5 | 4.45× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 9,694.9 | 2,177.4 | 4.45× faster |
| broadcast to | 1,024 elements | 2,056.6 | 459.9 | 4.47× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 2,803.8 | 626.8 | 4.47× faster |
| Output reuse: cumprod | 512 × 3, float64 | 8,736.1 | 1,949.9 | 4.48× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,598.0 | 579.5 | 4.48× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,782.5 | 843.5 | 4.48× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 3,332.3 | 743.0 | 4.48× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 5,302.5 | 1,180.5 | 4.49× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,222.0 | 1,161.0 | 4.50× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,297.0 | 288.0 | 4.50× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 1,160.0 | 257.5 | 4.50× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 1,182.0 | 262.0 | 4.51× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 5,039.5 | 1,116.5 | 4.51× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 4,297.0 | 951.0 | 4.52× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 5,427.5 | 1,201.0 | 4.52× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,251.0 | 498.0 | 4.52× faster |
| Output reuse: std | 512 × 3, float64 | 29,599.3 | 6,543.8 | 4.52× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 27,090.0 | 5,978.5 | 4.53× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,482.0 | 327.0 | 4.53× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,311.0 | 951.0 | 4.53× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,426.5 | 534.5 | 4.54× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,524.5 | 556.0 | 4.54× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,286.5 | 503.5 | 4.54× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,643.5 | 582.0 | 4.54× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,305.0 | 287.0 | 4.55× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,330.5 | 512.5 | 4.55× faster |
| in-place bitwise xor | 1,024 elements | 1,169.5 | 257.0 | 4.55× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,245.0 | 493.0 | 4.55× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 750.5 | 164.8 | 4.55× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 27,581.0 | 6,055.5 | 4.55× faster |
| identity | 2 × 2 | 1,624.5 | 356.6 | 4.56× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,353.0 | 516.5 | 4.56× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 5,383.5 | 1,181.5 | 4.56× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 5,905.0 | 1,295.5 | 4.56× faster |
| in-place bitwise or | 1,024 elements | 1,154.0 | 253.0 | 4.56× faster |
| integer pow | 1,024 elements, int64 | 2,408.8 | 527.8 | 4.56× faster |
| interp | 1,024 elements | 7,399.1 | 1,620.8 | 4.57× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 3,476.0 | 760.6 | 4.57× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 758.6 | 165.8 | 4.58× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 2,382.5 | 520.0 | 4.58× faster |
| integer power | 1,024 elements, int64 | 2,411.8 | 526.3 | 4.58× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,316.5 | 505.5 | 4.58× faster |
| Output reuse: left shift | 8 × 3, int64 | 755.8 | 164.9 | 4.58× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,449.0 | 534.0 | 4.59× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,571.5 | 996.5 | 4.59× faster |
| broadcast shapes | 3 elements | 1,259.1 | 274.4 | 4.59× faster |
| 2D vector addition | existing row, tuple as right operand | 687.5 | 149.8 | 4.59× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 749.6 | 163.3 | 4.59× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,366.5 | 515.0 | 4.60× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,499.5 | 543.0 | 4.60× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,406.5 | 305.5 | 4.60× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,069.0 | 883.0 | 4.61× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 1,227.5 | 266.0 | 4.61× faster |
| Output reuse: right shift | 8 × 3, int64 | 780.7 | 169.1 | 4.62× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,373.5 | 514.0 | 4.62× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,453.5 | 314.5 | 4.62× faster |
| Output reuse: argmin | 512 × 3, float64 | 4,011.8 | 867.1 | 4.63× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,584.5 | 558.0 | 4.63× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 5,399.5 | 1,164.0 | 4.64× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,408.5 | 519.0 | 4.64× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,431.0 | 523.0 | 4.65× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 5,852.5 | 1,259.0 | 4.65× faster |
| in-place bitwise and | 1,024 elements | 1,172.0 | 252.0 | 4.65× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,531.0 | 543.5 | 4.66× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,381.0 | 511.0 | 4.66× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,181.5 | 253.5 | 4.66× faster |
| identity | 32 × 32 | 2,121.7 | 454.4 | 4.67× faster |
| Array method: any | 1,024 elements | 1,501.3 | 321.3 | 4.67× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,164.5 | 249.0 | 4.68× faster |
| Output reuse: var | 512 × 3, float64 | 28,670.1 | 6,129.3 | 4.68× faster |
| integer operator.power | 1,024 elements, int64 | 2,414.2 | 516.0 | 4.68× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 936.0 | 200.0 | 4.68× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 13,355.9 | 2,853.0 | 4.68× faster |
| Output reuse: remainder | 512 × 3, float64 | 12,156.6 | 2,593.8 | 4.69× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 2,559.5 | 546.0 | 4.69× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 5,246.5 | 1,118.5 | 4.69× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 5,403.0 | 1,150.5 | 4.70× faster |
| Arguments: std ddof | 512 × 3, float64 | 29,686.3 | 6,319.5 | 4.70× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 6,430.0 | 1,368.5 | 4.70× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 5,821.8 | 1,238.3 | 4.70× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,755.0 | 585.5 | 4.71× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 673.1 | 142.9 | 4.71× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,301.5 | 488.5 | 4.71× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 954.5 | 202.5 | 4.71× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 5,435.0 | 1,153.0 | 4.71× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,980.5 | 844.0 | 4.72× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,675.0 | 566.5 | 4.72× faster |
| array split | 1,024 elements | 5,634.8 | 1,192.5 | 4.73× faster |
| Arguments: std correction | 512 × 3, float64 | 29,590.8 | 6,261.3 | 4.73× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,212.5 | 256.5 | 4.73× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,203.5 | 254.0 | 4.74× faster |
| matmul | 3 elements | 771.9 | 162.9 | 4.74× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,848.5 | 1,023.0 | 4.74× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 5,424.5 | 1,144.5 | 4.74× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,173.0 | 458.0 | 4.74× faster |
| Arguments: std dtype | 512 × 3, float64 | 29,930.0 | 6,306.8 | 4.75× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,535.0 | 534.0 | 4.75× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 5,251.0 | 1,104.0 | 4.76× faster |
| count nonzero | 1,024 elements | 781.0 | 164.2 | 4.76× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,989.5 | 417.3 | 4.77× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 693.3 | 145.4 | 4.77× faster |
| Arguments: diff order axis | 8 × 3, float64 | 3,928.0 | 823.6 | 4.77× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,588.5 | 542.5 | 4.77× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,993.4 | 417.4 | 4.78× faster |
| broadcast shapes | 1,024 elements | 1,311.6 | 274.6 | 4.78× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,864.5 | 809.0 | 4.78× faster |
| 2D vector addition | existing row, tuple as left operand | 696.1 | 145.7 | 4.78× faster |
| 3D vector addition | existing row, tuple as right operand | 725.3 | 151.5 | 4.79× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 3,405.1 | 711.2 | 4.79× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,585.5 | 540.0 | 4.79× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,365.0 | 493.5 | 4.79× faster |
| 2D vector subtraction | existing row, tuple as left operand | 692.0 | 144.3 | 4.80× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,163.5 | 451.0 | 4.80× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,707.0 | 564.0 | 4.80× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 1,219.5 | 254.0 | 4.80× faster |
| where | 3 elements | 840.4 | 175.0 | 4.80× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,556.0 | 531.5 | 4.81× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,190.0 | 455.0 | 4.81× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,412.0 | 500.5 | 4.82× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 694.5 | 144.1 | 4.82× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,450.0 | 300.5 | 4.83× faster |
| prod | 1,024 elements | 2,371.8 | 491.3 | 4.83× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,217.5 | 252.0 | 4.83× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,377.0 | 285.0 | 4.83× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,873.5 | 1,215.0 | 4.83× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,508.0 | 518.5 | 4.84× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,482.0 | 513.0 | 4.84× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,456.5 | 507.5 | 4.84× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,561.0 | 529.0 | 4.84× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,496.5 | 309.0 | 4.84× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,221.5 | 252.0 | 4.85× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,283.5 | 471.0 | 4.85× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 6,138.0 | 1,266.0 | 4.85× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,524.0 | 520.0 | 4.85× faster |
| Arguments: var correction | 512 × 3, float64 | 28,580.6 | 5,887.1 | 4.85× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 5,261.5 | 1,082.5 | 4.86× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,063.5 | 1,247.0 | 4.86× faster |
| interp.unordered | 1,024 elements | 61,366.7 | 12,617.5 | 4.86× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,681.0 | 551.0 | 4.87× faster |
| Arguments: var ddof | 512 × 3, float64 | 28,808.1 | 5,920.5 | 4.87× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,461.5 | 505.5 | 4.87× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,687.5 | 550.5 | 4.88× faster |
| 3D vector subtraction | existing row, tuple as left operand | 725.9 | 148.6 | 4.88× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 1,222.5 | 250.0 | 4.89× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 945.0 | 193.0 | 4.90× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 708.1 | 144.4 | 4.90× faster |
| Output reuse: stack | 512 × 3, float64 | 7,084.0 | 1,444.4 | 4.90× faster |
| 3D vector addition | existing row, tuple as left operand | 723.5 | 147.5 | 4.91× faster |
| 2D vector subtraction | existing row, tuple as right operand | 692.4 | 141.0 | 4.91× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,656.0 | 540.5 | 4.91× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,424.0 | 493.0 | 4.92× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,433.5 | 494.5 | 4.92× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,590.0 | 524.5 | 4.94× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,459.5 | 498.0 | 4.94× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 10,077.7 | 2,040.2 | 4.94× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,369.5 | 479.5 | 4.94× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,392.0 | 484.0 | 4.94× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 680.4 | 137.6 | 4.94× faster |
| array split | 3 elements | 4,949.1 | 1,000.0 | 4.95× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 4,278.0 | 863.5 | 4.95× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,419.0 | 488.0 | 4.96× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,225.0 | 247.0 | 4.96× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,527.5 | 509.5 | 4.96× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 733.9 | 147.9 | 4.96× faster |
| Arguments: var dtype | 512 × 3, float64 | 28,961.0 | 5,835.4 | 4.96× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,811.1 | 565.9 | 4.97× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,381.0 | 479.0 | 4.97× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,700.0 | 542.0 | 4.98× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,216.5 | 244.0 | 4.99× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,642.5 | 529.5 | 4.99× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 726.2 | 145.5 | 4.99× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,470.0 | 494.5 | 4.99× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,649.5 | 530.0 | 5.00× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 3,483.7 | 696.3 | 5.00× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,522.0 | 503.5 | 5.01× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 1,006.9 | 201.0 | 5.01× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,325.0 | 464.0 | 5.01× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,459.0 | 291.0 | 5.01× faster |
| flatnonzero | 1,024 elements | 3,429.7 | 683.5 | 5.02× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,310.5 | 261.0 | 5.02× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,034.0 | 604.0 | 5.02× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,228.5 | 244.0 | 5.03× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 2,402.0 | 476.0 | 5.05× faster |
| repeat | 1,024 elements | 2,979.6 | 590.0 | 5.05× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 2,387.5 | 472.5 | 5.05× faster |
| split | 1,024 elements | 6,248.1 | 1,235.0 | 5.06× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,362.5 | 466.5 | 5.06× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,021.5 | 792.5 | 5.07× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 5,301.5 | 1,041.0 | 5.09× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 2,610.5 | 512.5 | 5.09× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 18,641.6 | 3,656.1 | 5.10× faster |
| 3D vector subtraction | existing row, tuple as right operand | 728.1 | 142.4 | 5.11× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,385.5 | 466.5 | 5.11× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,371.5 | 463.5 | 5.12× faster |
| Output reuse: fabs | 512 × 3, float64 | 2,407.7 | 470.1 | 5.12× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,692.0 | 525.5 | 5.12× faster |
| nonzero | 1,024 elements | 2,984.2 | 582.4 | 5.12× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,604.5 | 508.0 | 5.13× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 4,899.0 | 955.5 | 5.13× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 712.0 | 138.8 | 5.13× faster |
| Arguments: array split axis | 8 × 3, float64 | 5,352.9 | 1,040.5 | 5.14× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,418.0 | 469.5 | 5.15× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,385.5 | 462.5 | 5.16× faster |
| Array method: sum | 3 elements | 543.6 | 105.3 | 5.16× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,767.5 | 923.0 | 5.17× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,438.0 | 471.5 | 5.17× faster |
| split | 3 elements | 5,398.2 | 1,043.6 | 5.17× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 5,133.5 | 992.0 | 5.17× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,343.5 | 259.5 | 5.18× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 6,635.5 | 1,278.0 | 5.19× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 4,952.0 | 953.5 | 5.19× faster |
| Arguments: array split axis | 512 × 3, float64 | 5,310.2 | 1,022.0 | 5.20× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,508.5 | 482.5 | 5.20× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,479.0 | 476.0 | 5.21× faster |
| array | 1,024 elements | 30,434.6 | 5,842.5 | 5.21× faster |
| searchsorted | 3 elements | 876.9 | 168.3 | 5.21× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,460.5 | 472.0 | 5.21× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,630.5 | 503.5 | 5.22× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,570.0 | 490.0 | 5.24× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,359.0 | 449.0 | 5.25× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 990.5 | 188.5 | 5.25× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 4,702.5 | 894.0 | 5.26× faster |
| Output reuse: argmax | 512 × 3, float64 | 4,893.6 | 929.9 | 5.26× faster |
| Array protocol: repr | 1,024 int64 elements | 30,090.5 | 5,702.3 | 5.28× faster |
| zeros like: dtype=bool | 8 elements | 1,058.0 | 200.4 | 5.28× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 4,900.5 | 926.5 | 5.29× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,848.0 | 1,102.0 | 5.31× faster |
| outer | 3 elements | 1,841.3 | 346.6 | 5.31× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,994.0 | 1,128.0 | 5.31× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,583.0 | 486.0 | 5.31× faster |
| arctan2 | 1,024 elements | 16,690.1 | 3,137.5 | 5.32× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,624.0 | 493.0 | 5.32× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,526.0 | 473.0 | 5.34× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 1,011.5 | 189.0 | 5.35× faster |
| integer operator.matmul | 3 elements, int64 | 761.9 | 142.3 | 5.35× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 4,708.0 | 878.0 | 5.36× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 1,296.2 | 241.7 | 5.36× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,667.5 | 497.0 | 5.37× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,596.0 | 483.0 | 5.37× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,595.5 | 481.5 | 5.39× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 41,328.5 | 7,666.0 | 5.39× faster |
| meshgrid | two 3-element vectors | 10,678.5 | 1,980.1 | 5.39× faster |
| zeros like: dtype=int | 8 elements | 1,025.7 | 189.7 | 5.41× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 2,340.0 | 432.0 | 5.42× faster |
| Array method: mean | 1,024 elements | 2,335.5 | 430.6 | 5.42× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,039.0 | 1,112.0 | 5.43× faster |
| zeros like: dtype=float | 8 elements | 1,027.8 | 189.1 | 5.44× faster |
| Arguments: prod dtype | 8 × 3, float64 | 2,358.5 | 432.3 | 5.46× faster |
| sinh | 1,024 elements | 13,944.0 | 2,554.6 | 5.46× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,349.0 | 430.0 | 5.46× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 2,658.0 | 486.5 | 5.46× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,541.0 | 465.0 | 5.46× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,771.5 | 872.5 | 5.47× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,431.0 | 443.5 | 5.48× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 4,051.3 | 737.1 | 5.50× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 8,624.0 | 1,568.8 | 5.50× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,717.5 | 858.0 | 5.50× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 1,069.0 | 194.0 | 5.51× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,392.5 | 434.0 | 5.51× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 7,030.5 | 1,275.0 | 5.51× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,868.0 | 882.5 | 5.52× faster |
| zeros like: dtype=bool | 512 elements | 1,132.2 | 203.6 | 5.56× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,553.5 | 459.0 | 5.56× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,437.0 | 438.0 | 5.56× faster |
| sum function: out | 8 × 4 × 3, float64 | 2,767.7 | 496.4 | 5.58× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,378.0 | 426.5 | 5.58× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,484.5 | 445.5 | 5.58× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,026.0 | 1,079.5 | 5.58× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,610.5 | 467.0 | 5.59× faster |
| Output reuse: mean | 512 × 3, float64 | 11,374.2 | 2,030.6 | 5.60× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,874.5 | 870.0 | 5.60× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,547.5 | 454.0 | 5.61× faster |
| around | 3 elements | 985.1 | 175.5 | 5.61× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,411.0 | 429.0 | 5.62× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 4,947.5 | 878.5 | 5.63× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,466.5 | 437.5 | 5.64× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,612.0 | 462.0 | 5.65× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 40,895.0 | 7,191.5 | 5.69× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 4,575.0 | 804.0 | 5.69× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,491.5 | 437.0 | 5.70× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,330.5 | 408.0 | 5.71× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 4,939.5 | 864.0 | 5.72× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,447.5 | 428.0 | 5.72× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 3,240.7 | 565.5 | 5.73× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,356.0 | 411.0 | 5.73× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 5,645.5 | 983.6 | 5.74× faster |
| Array method: all | 3 elements | 994.9 | 173.3 | 5.74× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,565.0 | 444.5 | 5.77× faster |
| Output reuse: vecdot | 512 × 3, float64 | 4,816.1 | 834.2 | 5.77× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,482.0 | 429.0 | 5.79× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,465.0 | 425.5 | 5.79× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 4,566.0 | 788.0 | 5.79× faster |
| Output reuse: sinh | 512 × 3, float64 | 21,060.3 | 3,621.7 | 5.82× faster |
| interp.periodic | 3 elements | 9,003.1 | 1,544.9 | 5.83× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,392.0 | 409.0 | 5.85× faster |
| Arguments: interp period | 8 elements | 9,452.6 | 1,615.6 | 5.85× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,330.0 | 398.0 | 5.85× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,587.0 | 440.5 | 5.87× faster |
| zeros like: dtype=int | 512 elements | 1,307.8 | 221.9 | 5.89× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,754.0 | 803.5 | 5.92× faster |
| zeros like: dtype=float | 512 elements | 1,309.0 | 221.1 | 5.92× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,467.5 | 414.5 | 5.95× faster |
| argmin | 3 elements | 894.8 | 150.3 | 5.95× faster |
| operator.matmul | 3 elements | 765.3 | 127.6 | 6.00× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 6,997.0 | 1,163.5 | 6.01× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 7,004.0 | 1,164.0 | 6.02× faster |
| Output reuse: round | 8 × 3, float64 | 962.1 | 159.8 | 6.02× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 4,669.5 | 775.5 | 6.02× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,384.5 | 396.0 | 6.02× faster |
| in-place bitwise xor | 3 elements | 886.0 | 147.0 | 6.03× faster |
| inner | 3 elements | 738.4 | 122.3 | 6.04× faster |
| argmax | 3 elements | 897.2 | 148.3 | 6.05× faster |
| std | 1,024 elements | 11,129.1 | 1,836.3 | 6.06× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,334.0 | 384.5 | 6.07× faster |
| in-place bitwise and | 3 elements | 868.5 | 143.0 | 6.07× faster |
| Output reuse: take | 512 × 3, float64 | 3,539.6 | 582.2 | 6.08× faster |
| in-place mod | 3 elements | 883.5 | 144.5 | 6.11× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,346.0 | 382.0 | 6.14× faster |
| argsort | 3 elements, non-monotonic | 1,263.3 | 204.9 | 6.17× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 2,940.5 | 476.3 | 6.17× faster |
| Arguments: prod dtype | 512 × 3, float64 | 9,431.0 | 1,523.6 | 6.19× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,322.5 | 375.0 | 6.19× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 26,184.0 | 4,222.5 | 6.20× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 4,429.0 | 712.5 | 6.22× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 6,519.0 | 1,047.5 | 6.22× faster |
| in-place bitwise or | 3 elements | 897.0 | 144.0 | 6.23× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 26,385.5 | 4,228.0 | 6.24× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 6,453.5 | 1,029.0 | 6.27× faster |
| isclose | 1,024 elements | 17,602.3 | 2,804.0 | 6.28× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 8,181.0 | 1,303.0 | 6.28× faster |
| Arguments: clip aliases | 8 × 3, float64 | 2,198.2 | 349.8 | 6.28× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 3,813.5 | 606.5 | 6.29× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 3,744.5 | 595.0 | 6.29× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 8,289.0 | 1,317.0 | 6.29× faster |
| 2D vector cross product | pre-existing rows | 444.1 | 70.5 | 6.30× faster |
| Arguments: sort descending | 8 × 3, float64 | 2,687.8 | 424.6 | 6.33× faster |
| in-place left shift | 3 elements | 918.5 | 145.0 | 6.33× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,404.0 | 379.5 | 6.33× faster |
| in-place right shift | 3 elements | 925.0 | 146.0 | 6.34× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 8,513.5 | 1,342.5 | 6.34× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 2,796.1 | 440.5 | 6.35× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 8,504.5 | 1,331.0 | 6.39× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 2,752.8 | 430.7 | 6.39× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 3,866.0 | 604.0 | 6.40× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 8,558.0 | 1,336.5 | 6.40× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 8,287.0 | 1,285.0 | 6.45× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 8,276.0 | 1,276.0 | 6.49× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 67,611.4 | 10,415.0 | 6.49× faster |
| hstack | 3 elements | 1,230.8 | 189.2 | 6.51× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 2,513.5 | 386.0 | 6.51× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 8,569.0 | 1,308.0 | 6.55× faster |
| ones like | 3 elements | 1,064.3 | 162.4 | 6.55× faster |
| sum | 1,024 elements | 1,577.1 | 240.6 | 6.55× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 9,058.2 | 1,365.3 | 6.63× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 5,326.0 | 801.9 | 6.64× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 11,307.5 | 1,699.5 | 6.65× faster |
| Array method: mean | 3 elements | 1,980.2 | 296.1 | 6.69× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 6,343.5 | 941.6 | 6.74× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 4,246.7 | 627.9 | 6.76× faster |
| ptp | 3 elements | 2,045.5 | 301.8 | 6.78× faster |
| Output reuse: logical and | 512 × 3, float64 | 3,556.3 | 523.9 | 6.79× faster |
| Output reuse: ptp | 512 × 3, float64 | 36,842.2 | 5,414.6 | 6.80× faster |
| round | 3 elements | 909.6 | 133.5 | 6.81× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 70,498.5 | 10,251.5 | 6.88× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,413.7 | 204.8 | 6.90× faster |
| tile | 1,024 elements | 3,015.8 | 434.7 | 6.94× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 7,006.0 | 1,009.5 | 6.94× faster |
| linspace | 1,024 elements | 5,241.6 | 753.8 | 6.95× faster |
| mod | 1,024 elements | 8,120.4 | 1,167.3 | 6.96× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,922.7 | 275.2 | 6.99× faster |
| zeros like | 1,024 elements | 1,246.2 | 178.0 | 7.00× faster |
| Output reuse: sum | 8 × 3, float64 | 1,878.9 | 267.6 | 7.02× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 28,505.9 | 4,057.7 | 7.03× faster |
| ravel multi index | 1,024 elements | 5,916.7 | 839.3 | 7.05× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 4,404.5 | 623.9 | 7.06× faster |
| cumsum | 3 elements | 1,297.8 | 183.7 | 7.06× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 2,548.0 | 359.0 | 7.10× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,611.0 | 366.5 | 7.12× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 17,718.0 | 2,486.5 | 7.13× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 6,973.5 | 976.5 | 7.14× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,367.5 | 331.5 | 7.14× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,758.7 | 245.4 | 7.17× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 2,392.0 | 332.5 | 7.19× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,390.0 | 331.0 | 7.22× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 61,518.5 | 8,475.5 | 7.26× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 8,098.5 | 1,115.0 | 7.26× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 2,963.5 | 408.0 | 7.26× faster |
| remainder | 1,024 elements | 8,464.3 | 1,165.1 | 7.26× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 7,903.5 | 1,086.0 | 7.28× faster |
| isneginf | 3 elements | 1,245.5 | 171.1 | 7.28× faster |
| ones | 3 elements | 794.7 | 108.8 | 7.30× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 7,957.0 | 1,088.5 | 7.31× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,456.5 | 335.5 | 7.32× faster |
| unique: return index, return counts, return inverse | 512 elements | 32,576.3 | 4,439.3 | 7.34× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 62,724.5 | 8,522.3 | 7.36× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 3,043.5 | 412.0 | 7.39× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,448.0 | 331.0 | 7.40× faster |
| indices | 2 × 2 | 2,303.8 | 311.1 | 7.41× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 3,014.5 | 407.0 | 7.41× faster |
| mean method: out | 8 × 4 × 3, float64 | 4,340.5 | 582.0 | 7.46× faster |
| Arguments: unique options | 512 elements | 32,158.2 | 4,299.3 | 7.48× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 4,402.5 | 585.4 | 7.52× faster |
| random.uniform | 3 elements | 1,634.5 | 215.7 | 7.58× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,402.0 | 316.5 | 7.59× faster |
| clip | 3 elements | 1,717.8 | 225.8 | 7.61× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,587.0 | 339.0 | 7.63× faster |
| Output reuse: logical and | 8 × 3, float64 | 1,663.7 | 217.0 | 7.67× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,369.5 | 309.0 | 7.67× faster |
| dot | 3 elements | 540.7 | 70.4 | 7.68× faster |
| Output reuse: prod | 8 × 3, float64 | 1,851.1 | 239.4 | 7.73× faster |
| 3D vector dot product | pre-existing rows | 541.6 | 69.9 | 7.75× faster |
| Output reuse: take | 8 × 3, float64 | 1,540.8 | 198.6 | 7.76× faster |
| Output reuse: logical xor | 8 × 3, float64 | 1,670.2 | 214.3 | 7.79× faster |
| 2D vector dot product | pre-existing rows | 543.1 | 69.5 | 7.81× faster |
| Output reuse: amin | 512 × 3, float64 | 18,884.0 | 2,412.9 | 7.83× faster |
| Output reuse: amin | 8 × 3, float64 | 2,111.9 | 268.0 | 7.88× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 21,835.5 | 2,762.5 | 7.90× faster |
| Output reuse: all | 8 × 3, float64 | 1,889.9 | 238.9 | 7.91× faster |
| nansum | 1,024 elements, finite/NaN | 6,977.4 | 881.6 | 7.91× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,373.0 | 299.5 | 7.92× faster |
| zeros like | 3 elements | 930.6 | 116.7 | 7.97× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 4,766.7 | 594.2 | 8.02× faster |
| Output reuse: amax | 8 × 3, float64 | 2,109.6 | 262.7 | 8.03× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,596.0 | 322.5 | 8.05× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,404.7 | 174.3 | 8.06× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,323.5 | 286.0 | 8.12× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,479.5 | 305.0 | 8.13× faster |
| diagflat | 32 elements | 4,368.2 | 534.1 | 8.18× faster |
| prod | 3 elements | 1,256.4 | 152.8 | 8.22× faster |
| operator.divmod | 1,024 elements | 10,206.5 | 1,234.0 | 8.27× faster |
| Output reuse: any | 8 × 3, float64 | 1,924.0 | 232.1 | 8.29× faster |
| Output reuse: logical or | 8 × 3, float64 | 1,605.2 | 193.3 | 8.30× faster |
| unique with inverse indices | 512 elements, int64, reversed | 29,221.0 | 3,517.5 | 8.31× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 15,671.0 | 1,882.5 | 8.32× faster |
| Output reuse: isneginf | 8 × 3, float64 | 1,255.2 | 150.1 | 8.36× faster |
| any | 3 elements | 1,741.7 | 206.8 | 8.42× faster |
| mean | 1,024 elements | 2,608.6 | 309.5 | 8.43× faster |
| Output reuse: nanmax | 512 × 3, float64 | 19,923.3 | 2,363.2 | 8.43× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,355.0 | 279.0 | 8.44× faster |
| sort | 1,024 elements, non-monotonic, repeated | 20,558.5 | 2,434.6 | 8.44× faster |
| unique: return index | 8 elements | 4,793.4 | 564.7 | 8.49× faster |
| Arguments: index memoryview | 8 × 3, float64 | 1,652.1 | 194.1 | 8.51× faster |
| integer divmod | 1,024 elements, int64 | 10,151.2 | 1,190.3 | 8.53× faster |
| linspace: dtype=int64 | 8 samples | 5,556.0 | 646.7 | 8.59× faster |
| cumprod | 3 elements | 1,198.4 | 138.1 | 8.68× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 15,382.5 | 1,772.5 | 8.68× faster |
| Output reuse: amax | 512 × 3, float64 | 18,918.7 | 2,172.8 | 8.71× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 4,978.6 | 568.6 | 8.76× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 26,030.6 | 2,914.3 | 8.93× faster |
| mean function: out | 8 × 4 × 3, float64 | 4,845.8 | 539.7 | 8.98× faster |
| Output reuse: nansum | 512 × 3, float64 | 12,988.6 | 1,440.0 | 9.02× faster |
| diagflat | 3 elements | 3,970.8 | 439.6 | 9.03× faster |
| isposinf | 3 elements | 1,544.3 | 170.7 | 9.05× faster |
| squared length | 3 elements | 584.3 | 64.4 | 9.07× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,471.5 | 272.0 | 9.09× faster |
| 3D vector squared length | pre-existing rows | 583.5 | 64.2 | 9.09× faster |
| 2D vector squared length | pre-existing rows | 582.1 | 63.9 | 9.11× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 27,240.0 | 2,974.5 | 9.16× faster |
| linspace: dtype=float64 | 8 samples | 4,759.0 | 515.5 | 9.23× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 20,609.8 | 2,230.7 | 9.24× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 28,360.0 | 3,060.0 | 9.27× faster |
| linspace: dtype=bool | 8 samples | 5,024.3 | 541.8 | 9.27× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,822.6 | 196.5 | 9.28× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 20,117.6 | 2,151.0 | 9.35× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 20,327.6 | 2,162.2 | 9.40× faster |
| Output reuse: nanmin | 512 × 3, float64 | 19,980.8 | 2,105.4 | 9.49× faster |
| Output reuse: all | 512 × 3, float64 | 8,344.9 | 878.7 | 9.50× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 5,677.9 | 597.0 | 9.51× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 4,983.6 | 518.8 | 9.61× faster |
| determinant | 3 × 3 | 2,525.5 | 262.7 | 9.61× faster |
| linalg.det | 3 × 3 | 2,521.7 | 262.1 | 9.62× faster |
| Output reuse: prod | 512 × 3, float64 | 8,634.5 | 872.3 | 9.90× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,760.4 | 176.5 | 9.97× faster |
| any | 1,024 elements | 2,051.2 | 205.5 | 9.98× faster |
| linspace: endpoint=False | 8 samples | 3,912.2 | 387.6 | 10.09× faster |
| vector norm: ord=3, axis=0 | 8 elements | 3,545.5 | 348.7 | 10.17× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 3,571.9 | 347.6 | 10.28× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,586.7 | 153.0 | 10.37× faster |
| allclose | 1,024 elements | 19,441.1 | 1,868.2 | 10.41× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 2,025.8 | 193.3 | 10.48× faster |
| linspace: retstep=True | 8 samples | 4,407.8 | 413.2 | 10.67× faster |
| Output reuse: nanmax | 8 × 3, float64 | 2,900.9 | 270.2 | 10.74× faster |
| Output reuse: nanmin | 8 × 3, float64 | 2,871.8 | 263.0 | 10.92× faster |
| sum | 3 elements | 1,236.5 | 113.2 | 10.92× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 12,292.5 | 1,116.5 | 11.01× faster |
| amin | 3 elements | 1,241.2 | 112.2 | 11.06× faster |
| amax | 3 elements | 1,221.9 | 110.3 | 11.08× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 60,717.6 | 5,385.7 | 11.27× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 60,601.8 | 5,372.4 | 11.28× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 15,335.5 | 1,355.0 | 11.32× faster |
| unravel index | 1,024 elements | 15,572.5 | 1,372.0 | 11.35× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 15,427.5 | 1,353.5 | 11.40× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 2,943.4 | 258.0 | 11.41× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 6,336.6 | 554.2 | 11.43× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 12,254.5 | 1,060.5 | 11.56× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 61,586.3 | 5,327.4 | 11.56× faster |
| nansum | 3 elements, finite/NaN | 3,427.7 | 294.2 | 11.65× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 63,218.9 | 5,405.0 | 11.70× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 12,650.5 | 1,080.5 | 11.71× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 63,421.2 | 5,415.6 | 11.71× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 12,130.5 | 1,031.0 | 11.77× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 18,129.0 | 1,494.0 | 12.13× faster |
| random.seed | seed value | 1,377.2 | 112.4 | 12.25× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 66,086.7 | 5,379.5 | 12.28× faster |
| roll | 1,024 elements | 6,637.9 | 536.2 | 12.38× faster |
| mean | 3 elements | 2,250.9 | 181.6 | 12.39× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 66,127.1 | 5,330.1 | 12.41× faster |
| tile | 3 elements | 2,393.7 | 192.0 | 12.47× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 13,382.5 | 1,071.0 | 12.50× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 13,423.5 | 1,067.5 | 12.57× faster |
| integer remainder | 1,024 elements, int64 | 8,430.9 | 669.4 | 12.59× faster |
| integer mod | 1,024 elements, int64 | 8,436.9 | 669.3 | 12.61× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 13,211.5 | 1,038.0 | 12.73× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 13,292.0 | 1,040.5 | 12.77× faster |
| linalg.norm | 3 elements | 1,045.2 | 80.1 | 13.05× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 4,728.5 | 361.5 | 13.08× faster |
| argwhere | 3 elements | 1,892.2 | 144.6 | 13.09× faster |
| integer operator.remainder | 1,024 elements, int64 | 8,537.5 | 650.3 | 13.13× faster |
| unique with inverse indices | 512 elements, float64, reversed | 29,744.5 | 2,264.0 | 13.14× faster |
| 3D vector length (norm) | pre-existing rows | 1,056.5 | 79.6 | 13.27× faster |
| integer floor divide | 1,024 elements, int64 | 8,303.9 | 624.8 | 13.29× faster |
| Output reuse: any | 512 × 3, float64 | 7,539.8 | 567.3 | 13.29× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 28,153.0 | 2,096.5 | 13.43× faster |
| 2D vector length (norm) | pre-existing rows | 1,051.6 | 78.2 | 13.45× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 63,386.7 | 4,697.6 | 13.49× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 16,081.4 | 1,187.6 | 13.54× faster |
| all | 3 elements | 1,701.4 | 125.0 | 13.61× faster |
| 2D vector distance | pre-existing rows | 1,533.1 | 112.4 | 13.64× faster |
| squared distance | 3 elements | 1,008.7 | 73.4 | 13.74× faster |
| operator.floordiv | 1,024 elements | 8,382.6 | 607.7 | 13.79× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 14,936.5 | 1,081.5 | 13.81× faster |
| 3D vector distance | pre-existing rows | 1,565.1 | 113.3 | 13.81× faster |
| 3D vector squared distance | pre-existing rows | 1,015.6 | 73.5 | 13.82× faster |
| distance | 3 elements | 1,568.0 | 113.3 | 13.84× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 74,287.4 | 5,302.9 | 14.01× faster |
| 2D vector squared distance | pre-existing rows | 1,017.0 | 72.4 | 14.05× faster |
| vector norm: ord=0, axis=0 | 8 elements | 2,383.3 | 168.1 | 14.18× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 4,596.5 | 323.5 | 14.21× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 15,464.0 | 1,083.5 | 14.27× faster |
| unique: axis=0, return counts | 512 × 2 | 199,066.0 | 13,846.9 | 14.38× faster |
| Output reuse: mean | 8 × 3, float64 | 3,951.2 | 274.7 | 14.38× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 3,901.0 | 271.0 | 14.39× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 64,254.7 | 4,451.9 | 14.43× faster |
| linspace: array endpoints, axis=1 | 512 samples | 23,370.7 | 1,604.4 | 14.57× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 272,991.5 | 18,727.5 | 14.58× faster |
| Output reuse: logical or | 512 × 3, float64 | 2,890.0 | 197.9 | 14.60× faster |
| random.randint | 3 elements | 4,086.1 | 275.0 | 14.86× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 12,171.5 | 815.5 | 14.93× faster |
| normalize | 3 elements | 1,771.3 | 118.4 | 14.96× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 68,438.5 | 4,534.9 | 15.09× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 28,835.5 | 1,907.0 | 15.12× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 28,820.0 | 1,905.0 | 15.13× faster |
| unique: axis=0, return index | 512 × 2 | 206,674.7 | 13,627.6 | 15.17× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 11,742.0 | 772.0 | 15.21× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 13,720.7 | 901.1 | 15.23× faster |
| 3D vector normalization | pre-existing rows | 1,800.1 | 118.1 | 15.24× faster |
| 2D vector normalization | pre-existing rows | 1,804.6 | 117.3 | 15.38× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 11,641.5 | 754.5 | 15.43× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 11,828.0 | 760.0 | 15.56× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 70,405.8 | 4,503.0 | 15.64× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 2,946.6 | 188.3 | 15.65× faster |
| linspace | 3 elements | 4,013.9 | 254.8 | 15.75× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 230,489.0 | 14,265.8 | 16.16× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 3,981.5 | 244.0 | 16.32× faster |
| Output reuse: var | 8 × 3, float64 | 9,708.8 | 587.1 | 16.54× faster |
| roll | 3 elements | 6,020.3 | 363.1 | 16.58× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 12,535.5 | 756.0 | 16.58× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 12,946.5 | 777.5 | 16.65× faster |
| unique | 1,024 elements | 10,093.9 | 592.7 | 17.03× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 13,066.0 | 761.0 | 17.17× faster |
| mean method: out | 512 × 4 × 3, float64 | 61,813.0 | 3,563.3 | 17.35× faster |
| Output reuse: std | 8 × 3, float64 | 10,288.3 | 586.6 | 17.54× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 4,191.0 | 238.5 | 17.57× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 61,977.1 | 3,523.6 | 17.59× faster |
| mean function: out | 512 × 4 × 3, float64 | 63,878.2 | 3,579.7 | 17.84× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 12,924.0 | 723.5 | 17.86× faster |
| nanmin | 3 elements, finite/NaN | 2,434.3 | 134.7 | 18.07× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 64,004.7 | 3,524.6 | 18.16× faster |
| Output reuse: nansum | 8 × 3, float64 | 4,854.5 | 267.1 | 18.17× faster |
| nanmax | 3 elements, finite/NaN | 2,447.4 | 133.0 | 18.40× faster |
| unique: return counts | 8 elements | 9,167.7 | 496.3 | 18.47× faster |
| Arguments: unique equal nan | 8 elements | 8,912.9 | 470.3 | 18.95× faster |
| linspace: array endpoints, axis=1 | 8 samples | 15,042.2 | 782.2 | 19.23× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 24,333.5 | 1,225.5 | 19.86× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 10,945.0 | 547.0 | 20.01× faster |
| Arguments: var ddof | 8 × 3, float64 | 9,913.1 | 490.9 | 20.19× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 24,950.0 | 1,224.5 | 20.38× faster |
| sum function: out | 512 × 4 × 3, float64 | 58,593.9 | 2,873.3 | 20.39× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 10,668.0 | 500.5 | 21.31× faster |
| Array protocol: contains | 3 int64 elements | 1,444.7 | 66.9 | 21.59× faster |
| Arguments: var correction | 8 × 3, float64 | 10,011.7 | 459.9 | 21.77× faster |
| Arguments: std ddof | 8 × 3, float64 | 10,607.2 | 481.9 | 22.01× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 11,531.0 | 517.0 | 22.30× faster |
| unique: return index, return counts, return inverse | 8 elements | 18,568.9 | 802.0 | 23.15× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 11,211.0 | 483.0 | 23.21× faster |
| Arguments: std correction | 8 × 3, float64 | 10,358.7 | 436.7 | 23.72× faster |
| Arguments: var dtype | 8 × 3, float64 | 9,996.0 | 419.6 | 23.82× faster |
| Arguments: std dtype | 8 × 3, float64 | 10,503.2 | 426.7 | 24.61× faster |
| Arguments: unique options | 8 elements | 19,120.0 | 758.6 | 25.20× faster |
| unique | 3 elements | 6,973.0 | 272.2 | 25.62× faster |
| unique with inverse indices | 8 elements, int64, reversed | 13,303.0 | 515.5 | 25.81× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 13,421.0 | 507.0 | 26.47× faster |
| in-place mod | 1,024 elements | 9,077.5 | 337.0 | 26.94× faster |
| isclose | 3 elements | 13,667.2 | 502.6 | 27.19× faster |
| unique with inverse indices | 8 elements, float64, reversed | 14,595.5 | 529.0 | 27.59× faster |
| sum method: out | 512 × 4 × 3, float64 | 58,045.0 | 2,087.6 | 27.80× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 57,743.9 | 2,045.5 | 28.23× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 14,356.5 | 507.5 | 28.29× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 58,776.9 | 1,997.8 | 29.42× faster |
| std | 3 elements | 9,409.6 | 289.4 | 32.51× faster |
| allclose | 3 elements | 15,426.9 | 351.2 | 43.93× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 42,766.1 | 858.1 | 49.84× faster |
| unique: axis=0, return index | 8 × 2 | 33,181.3 | 649.2 | 51.11× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 52,878.8 | 890.0 | 59.41× faster |
| unique: axis=0, return counts | 8 × 2 | 39,675.1 | 666.2 | 59.55× faster |
| 3D vector cross product | pre-existing rows | 14,942.5 | 124.5 | 120.02× faster |
| cross | 3 elements | 15,103.2 | 124.5 | 121.31× faster |
| Array protocol: repr | 3 int64 elements | 19,411.2 | 103.4 | 187.73× faster |
| coplanar | 4 points | 20,276.5 | 66.3 | 305.83× faster |
| coplanar | 1,024 points | 1,091,788.8 | 2,329.3 | 468.72× faster |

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
