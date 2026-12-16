# nvarray full benchmark (x86_64, linux)

**2026-12-16 06:34 MST** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1989/1997**
Median nvarray vs NumPy: **3.14× faster** · Average nvarray vs NumPy: **5.19× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| ascontiguousarray **NumPy wins** | 1,024 elements | 82.7 | 89.2 | 1.08× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 82.8 | 88.8 | 1.07× slower |
| asarray **NumPy wins** | 1,024 elements | 82.6 | 88.0 | 1.07× slower |
| asarray **NumPy wins** | 3 elements | 82.6 | 86.6 | 1.05× slower |
| integer maximum **NumPy wins** | 1,024 elements, int64 | 650.3 | 681.1 | 1.05× slower |
| integer minimum **NumPy wins** | 1,024 elements, int64 | 670.3 | 684.1 | 1.02× slower |
| Array protocol: len **NumPy wins** | 1,024 int64 elements | 46.9 | 47.4 | 1.01× slower |
| Array protocol: len **NumPy wins** | 3 int64 elements | 47.0 | 47.1 | 1.00× slower |
| divmod | 1,024 elements | 10,151.9 | 10,146.1 | 1.00× faster |
| Output reuse: power | 512 × 3, float64 | 25,122.3 | 24,923.9 | 1.01× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 63,542.1 | 60,667.7 | 1.05× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 22,664.0 | 21,344.7 | 1.06× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 70,816.1 | 65,302.5 | 1.08× faster |
| Array method: tobytes | 1,024 elements | 226.0 | 207.3 | 1.09× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 2,725.4 | 2,493.8 | 1.09× faster |
| Array method: tolist | 1,024 elements | 13,817.6 | 12,603.0 | 1.10× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 140.3 | 127.8 | 1.10× faster |
| Array method: tolist | 3 elements | 127.6 | 115.9 | 1.10× faster |
| Arguments: asarray copy | 8 × 3, float64 | 136.2 | 120.8 | 1.13× faster |
| square | 1,024 elements | 636.4 | 563.5 | 1.13× faster |
| Arguments: array copy | 8 × 3, float64 | 140.3 | 124.0 | 1.13× faster |
| floor divide | 1,024 elements | 9,213.0 | 8,126.1 | 1.13× faster |
| Arguments: array copy | 512 × 3, float64 | 139.5 | 122.9 | 1.14× faster |
| Arguments: asarray copy | 512 × 3, float64 | 138.0 | 120.7 | 1.14× faster |
| Array protocol: reversed | 3 int64 elements | 286.8 | 248.9 | 1.15× faster |
| trunc | 3 elements | 373.6 | 319.9 | 1.17× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 17,703.6 | 14,855.7 | 1.19× faster |
| isnan | 1,024 elements | 567.4 | 475.9 | 1.19× faster |
| Array method: transpose | 1,024 elements | 251.0 | 208.8 | 1.20× faster |
| Array method: transpose | 3 elements | 251.9 | 207.7 | 1.21× faster |
| Array method: tobytes | 3 elements | 107.0 | 88.2 | 1.21× faster |
| Output reuse: sqrt | 512 × 3, float64 | 1,583.6 | 1,287.1 | 1.23× faster |
| square | 3 elements | 372.9 | 302.3 | 1.23× faster |
| Array method: tolist.rows | 3 × 3 float64 | 184.7 | 149.3 | 1.24× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 64,906.0 | 51,701.1 | 1.26× faster |
| subtract | 1,024 elements | 825.8 | 649.1 | 1.27× faster |
| floor divide | 3 elements | 403.0 | 315.1 | 1.28× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 58,355.1 | 45,580.7 | 1.28× faster |
| logical not | 1,024 elements | 1,085.9 | 847.3 | 1.28× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 3,195.8 | 2,486.2 | 1.29× faster |
| vector norm: ord=3, axis=0 | 512 elements | 12,751.2 | 9,877.7 | 1.29× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 923.0 | 706.5 | 1.31× faster |
| Array method: reshape | 1,024 elements | 231.5 | 176.5 | 1.31× faster |
| Output reuse: degrees | 8 × 3, float64 | 408.2 | 310.1 | 1.32× faster |
| Arguments: bincount weights | 512 elements | 1,072.8 | 804.0 | 1.33× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 938.5 | 702.5 | 1.34× faster |
| Output reuse: trunc | 8 × 3, float64 | 386.8 | 289.4 | 1.34× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,566.5 | 1,161.0 | 1.35× faster |
| Arguments: astype copy | 8 × 3, float64 | 159.8 | 118.0 | 1.35× faster |
| sqrt | 1,024 elements | 1,168.0 | 859.9 | 1.36× faster |
| Output reuse: square | 8 × 3, float64 | 391.3 | 287.4 | 1.36× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 12,820.7 | 9,413.5 | 1.36× faster |
| ceil | 1,024 elements | 600.9 | 439.0 | 1.37× faster |
| Output reuse: ceil | 512 × 3, float64 | 774.8 | 563.7 | 1.37× faster |
| Arguments: astype copy | 512 × 3, float64 | 160.5 | 116.6 | 1.38× faster |
| divide | 1,024 elements | 986.8 | 716.6 | 1.38× faster |
| true divide | 1,024 elements | 985.5 | 715.3 | 1.38× faster |
| Output reuse: hypot | 512 × 3, float64 | 12,562.0 | 9,096.2 | 1.38× faster |
| Output reuse: square | 512 × 3, float64 | 777.7 | 561.8 | 1.38× faster |
| Output reuse: floor | 512 × 3, float64 | 786.9 | 568.4 | 1.38× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 975.5 | 699.5 | 1.39× faster |
| Array method: ravel | 3 elements | 138.5 | 99.1 | 1.40× faster |
| Output reuse: sinh | 8 × 3, float64 | 704.1 | 503.2 | 1.40× faster |
| Array method: ravel | 1,024 elements | 138.9 | 98.9 | 1.40× faster |
| Output reuse: isnan | 512 × 3, float64 | 631.6 | 447.4 | 1.41× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,226.0 | 868.0 | 1.41× faster |
| Output reuse: divide | 512 × 3, float64 | 1,479.3 | 1,046.7 | 1.41× faster |
| hypot | 1,024 elements | 9,141.0 | 6,432.3 | 1.42× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,183.0 | 2,239.5 | 1.42× faster |
| isfinite | 1,024 elements | 621.0 | 432.9 | 1.43× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,350.5 | 940.5 | 1.44× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 764.0 | 1.44× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,217.0 | 2,199.5 | 1.46× faster |
| Output reuse: arccos | 8 × 3, float64 | 538.6 | 365.3 | 1.47× faster |
| sqrt out | 512 elements | 782.1 | 527.7 | 1.48× faster |
| floor | 1,024 elements | 624.8 | 421.4 | 1.48× faster |
| add | 3 elements | 369.7 | 248.8 | 1.49× faster |
| Output reuse: floor divide | 8 × 3, float64 | 852.2 | 572.0 | 1.49× faster |
| multiply | 1,024 elements | 840.0 | 559.2 | 1.50× faster |
| iterable | 1,024 elements | 125.6 | 83.6 | 1.50× faster |
| float64 | scalar 1,024 | 136.4 | 90.7 | 1.50× faster |
| integer true divide | 1,024 elements, int64 | 2,332.5 | 1,549.9 | 1.50× faster |
| float64 | scalar 3 | 136.2 | 90.4 | 1.51× faster |
| Output reuse: tan | 8 × 3, float64 | 545.4 | 360.4 | 1.51× faster |
| Output reuse: divmod | 8 × 3, float64 | 1,330.7 | 879.1 | 1.51× faster |
| iterable | 3 elements | 127.3 | 83.7 | 1.52× faster |
| Output reuse: power | 8 × 3, float64 | 1,048.0 | 689.0 | 1.52× faster |
| Output reuse: subtract | 512 × 3, float64 | 1,021.1 | 671.2 | 1.52× faster |
| zeros | 1,024 elements | 286.4 | 188.1 | 1.52× faster |
| integer divide | 1,024 elements, int64 | 2,364.0 | 1,549.9 | 1.53× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 1,219.4 | 796.6 | 1.53× faster |
| Array method: reshape | 3 elements | 237.9 | 155.0 | 1.53× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 838.9 | 544.8 | 1.54× faster |
| integer negative | 1,024 elements, int64 | 533.3 | 346.1 | 1.54× faster |
| Output reuse: sin | 8 × 3, float64 | 543.6 | 352.1 | 1.54× faster |
| Output reuse: isinf | 512 × 3, float64 | 667.1 | 431.7 | 1.55× faster |
| Array protocol: unpickle | 1,024 int64 elements | 3,297.1 | 2,133.2 | 1.55× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 1,848.5 | 1,186.0 | 1.56× faster |
| integer operator.true divide | 1,024 elements, int64 | 2,423.6 | 1,542.0 | 1.57× faster |
| Arguments: stack axis | 512 × 3, float64 | 5,375.7 | 3,404.0 | 1.58× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 2,246.0 | 1,419.5 | 1.58× faster |
| Output reuse: invert | 512 × 3, int64 | 651.7 | 410.9 | 1.59× faster |
| zeros | 3 elements | 170.5 | 107.2 | 1.59× faster |
| greater equal | 1,024 elements | 548.3 | 344.4 | 1.59× faster |
| greater | 1,024 elements | 554.6 | 344.7 | 1.61× faster |
| Output reuse: log | 8 × 3, float64 | 504.7 | 312.0 | 1.62× faster |
| indices | 32 × 32 | 3,273.1 | 2,023.0 | 1.62× faster |
| isinf | 1,024 elements | 590.6 | 364.4 | 1.62× faster |
| normalize | 1,024 elements | 2,815.2 | 1,734.9 | 1.62× faster |
| empty | 3 elements | 167.5 | 102.7 | 1.63× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 877.0 | 537.0 | 1.63× faster |
| nvarray | 3 elements | 170.4 | 104.0 | 1.64× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,778.0 | 2,911.5 | 1.64× faster |
| in-place floor divide | 1,024 elements | 2,076.0 | 1,263.0 | 1.64× faster |
| Output reuse: right shift | 512 × 3, int64 | 1,232.9 | 749.7 | 1.64× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 872.0 | 530.0 | 1.65× faster |
| Output reuse: remainder | 8 × 3, float64 | 809.5 | 490.8 | 1.65× faster |
| Output reuse: abs | 512 × 3, float64 | 777.0 | 469.7 | 1.65× faster |
| Output reuse: exp | 8 × 3, float64 | 500.1 | 302.2 | 1.65× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,706.0 | 2,838.0 | 1.66× faster |
| log | 1,024 elements | 6,093.3 | 3,671.1 | 1.66× faster |
| ndim | 3 elements | 179.5 | 107.9 | 1.66× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 4,405.5 | 2,645.0 | 1.67× faster |
| where(condition): 1d | 8 elements | 371.4 | 222.8 | 1.67× faster |
| ndim | 1,024 elements | 179.3 | 107.4 | 1.67× faster |
| var | 1,024 elements | 9,896.6 | 5,911.7 | 1.67× faster |
| Output reuse: isfinite | 512 × 3, float64 | 727.1 | 432.3 | 1.68× faster |
| integer operator.subtract | 1,024 elements, int64 | 762.6 | 453.2 | 1.68× faster |
| rint | 1,024 elements | 635.1 | 377.4 | 1.68× faster |
| Arguments: take clip | 512 × 3, float64 | 2,405.0 | 1,427.0 | 1.69× faster |
| Array method: astype | 1,024 elements | 785.3 | 465.5 | 1.69× faster |
| Output reuse: log | 512 × 3, float64 | 8,842.6 | 5,241.1 | 1.69× faster |
| Arguments: astype dtype | 512 × 3, float64 | 1,099.0 | 651.3 | 1.69× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 17,150.0 | 10,125.0 | 1.69× faster |
| less | 1,024 elements | 588.9 | 345.0 | 1.71× faster |
| vector norm: ord=2, axis=0 | 512 elements | 2,325.5 | 1,355.9 | 1.72× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 1,473.0 | 857.8 | 1.72× faster |
| array | 3 elements | 319.4 | 185.8 | 1.72× faster |
| Arguments: round decimals | 8 × 3, float64 | 2,218.8 | 1,289.9 | 1.72× faster |
| Output reuse: cos | 8 × 3, float64 | 623.2 | 360.0 | 1.73× faster |
| Arguments: stack dtype | 512 × 3, float64 | 3,721.5 | 2,147.6 | 1.73× faster |
| Output reuse: trunc | 512 × 3, float64 | 774.7 | 447.0 | 1.73× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 446.5 | 257.5 | 1.73× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 975.0 | 562.0 | 1.73× faster |
| integer add | 1,024 elements, int64 | 708.6 | 408.4 | 1.74× faster |
| Arguments: empty like shape | 8 × 3, float64 | 428.1 | 246.7 | 1.74× faster |
| exp | 1,024 elements | 6,033.3 | 3,476.5 | 1.74× faster |
| Output reuse: rint | 512 × 3, float64 | 762.4 | 438.4 | 1.74× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 1,112.3 | 638.6 | 1.74× faster |
| in-place power | 1,024 elements | 829.5 | 475.0 | 1.75× faster |
| Array protocol: unpickle | 3 int64 elements | 2,842.7 | 1,623.9 | 1.75× faster |
| Output reuse: exp | 512 × 3, float64 | 8,652.5 | 4,941.0 | 1.75× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 16,919.0 | 9,661.0 | 1.75× faster |
| Output reuse: multiply | 512 × 3, float64 | 996.1 | 568.3 | 1.75× faster |
| fabs | 3 elements | 362.3 | 206.6 | 1.75× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 449.9 | 256.3 | 1.76× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,671.5 | 2,657.5 | 1.76× faster |
| trunc | 1,024 elements | 644.5 | 365.6 | 1.76× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 5,032.0 | 2,848.5 | 1.77× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,601.0 | 2,602.5 | 1.77× faster |
| empty like | 3 elements | 281.2 | 158.8 | 1.77× faster |
| multiply | 3 elements | 384.4 | 216.7 | 1.77× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,377.5 | 1,901.0 | 1.78× faster |
| Output reuse: add | 512 × 3, float64 | 1,029.1 | 578.3 | 1.78× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,461.5 | 819.5 | 1.78× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,439.0 | 806.0 | 1.79× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,627.0 | 909.0 | 1.79× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 3,992.5 | 2,230.5 | 1.79× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 1,616.5 | 903.0 | 1.79× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 3,806.0 | 2,123.0 | 1.79× faster |
| less equal | 1,024 elements | 570.9 | 318.2 | 1.79× faster |
| var | 3 elements | 8,446.0 | 4,682.7 | 1.80× faster |
| Output reuse: negative | 512 × 3, float64 | 755.2 | 418.6 | 1.80× faster |
| signbit | 1,024 elements | 544.7 | 301.7 | 1.81× faster |
| empty | 1,024 elements | 215.9 | 119.4 | 1.81× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,655.0 | 915.0 | 1.81× faster |
| bincount | 3 elements | 352.0 | 194.5 | 1.81× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,412.0 | 779.5 | 1.81× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,246.0 | 687.0 | 1.81× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,051.0 | 579.0 | 1.82× faster |
| fromiter | 3 elements | 535.8 | 294.3 | 1.82× faster |
| abs | 1,024 elements | 619.4 | 340.2 | 1.82× faster |
| equal | 1,024 elements | 580.4 | 318.4 | 1.82× faster |
| Output reuse: signbit | 512 × 3, float64 | 602.5 | 330.4 | 1.82× faster |
| integer subtract | 1,024 elements, int64 | 695.7 | 381.1 | 1.83× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,336.0 | 2,923.0 | 1.83× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 379.5 | 207.7 | 1.83× faster |
| Arguments: bincount weights | 8 elements | 509.0 | 278.5 | 1.83× faster |
| subtract | 3 elements | 383.1 | 209.6 | 1.83× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 1,673.5 | 915.5 | 1.83× faster |
| Array method: max | 1,024 elements | 734.9 | 401.4 | 1.83× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,307.5 | 2,889.5 | 1.84× faster |
| frombuffer.writable | 1,024 elements | 239.0 | 129.8 | 1.84× faster |
| random.rand | 1,024 elements | 6,221.3 | 3,377.6 | 1.84× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 5,136.5 | 2,785.5 | 1.84× faster |
| negative | 1,024 elements | 557.8 | 302.4 | 1.84× faster |
| Output reuse: clip | 512 × 3, float64 | 2,678.3 | 1,449.8 | 1.85× faster |
| concatenate | 1,024 elements | 1,051.9 | 569.4 | 1.85× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 8,984.0 | 4,858.0 | 1.85× faster |
| Array method: min | 1,024 elements | 744.7 | 402.5 | 1.85× faster |
| size | 3 elements | 222.4 | 120.2 | 1.85× faster |
| not equal | 1,024 elements | 594.7 | 321.2 | 1.85× faster |
| Array method: copy | 3 elements | 242.5 | 130.7 | 1.86× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 2,188.5 | 1,178.0 | 1.86× faster |
| size | 1,024 elements | 223.7 | 120.4 | 1.86× faster |
| Output reuse: arctan | 8 × 3, float64 | 519.4 | 279.4 | 1.86× faster |
| frombuffer.writable | 3 elements | 240.0 | 129.1 | 1.86× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,294.0 | 696.0 | 1.86× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,410.0 | 756.5 | 1.86× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,442.5 | 773.0 | 1.87× faster |
| Arguments: empty like shape | 512 × 3, float64 | 453.2 | 242.8 | 1.87× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,782.0 | 1,489.0 | 1.87× faster |
| arcsinh | 3 elements | 402.8 | 215.4 | 1.87× faster |
| 3D vector addition | pre-existing rows | 416.9 | 222.9 | 1.87× faster |
| Array protocol: pickle | 1,024 int64 elements | 4,555.6 | 2,432.0 | 1.87× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 1,416.4 | 755.3 | 1.88× faster |
| Array method: flatten | 3 elements | 247.3 | 131.8 | 1.88× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 17,419.5 | 9,279.0 | 1.88× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,416.0 | 753.0 | 1.88× faster |
| Output reuse: log1p | 8 × 3, float64 | 565.6 | 300.5 | 1.88× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 9,213.0 | 4,894.0 | 1.88× faster |
| sinh | 3 elements | 399.6 | 211.9 | 1.89× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,431.5 | 755.5 | 1.89× faster |
| integer operator.add | 1,024 elements, int64 | 755.8 | 398.0 | 1.90× faster |
| Output reuse: log2 | 8 × 3, float64 | 542.9 | 285.5 | 1.90× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 4,225.0 | 2,221.5 | 1.90× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,223.0 | 642.5 | 1.90× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,473.0 | 772.0 | 1.91× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,341.5 | 701.0 | 1.91× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 972.0 | 507.5 | 1.92× faster |
| 3D vector component-wise multiplication | pre-existing rows | 399.4 | 208.5 | 1.92× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 5,006.0 | 2,608.0 | 1.92× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,340.5 | 698.0 | 1.92× faster |
| 2D vector addition | pre-existing rows | 417.0 | 217.0 | 1.92× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 519.3 | 270.1 | 1.92× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 780.2 | 405.8 | 1.92× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 21,979.0 | 11,410.5 | 1.93× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,545.0 | 802.0 | 1.93× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 25,931.8 | 13,454.9 | 1.93× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 3,834.5 | 1,989.0 | 1.93× faster |
| where | 1,024 elements | 1,741.8 | 902.8 | 1.93× faster |
| Output reuse: arcsin | 8 × 3, float64 | 544.1 | 281.7 | 1.93× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,275.0 | 1,695.5 | 1.93× faster |
| Arguments: tobytes order | 512 × 3, float64 | 941.9 | 487.6 | 1.93× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,277.0 | 661.0 | 1.93× faster |
| Output reuse: expm1 | 8 × 3, float64 | 548.5 | 283.5 | 1.93× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 26,605.8 | 13,718.2 | 1.94× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,473.5 | 759.0 | 1.94× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 21,402.0 | 11,012.5 | 1.94× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 4,695.0 | 2,415.0 | 1.94× faster |
| 2D vector component-wise multiplication | pre-existing rows | 416.7 | 214.3 | 1.94× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 25,982.3 | 13,346.4 | 1.95× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,151.0 | 591.0 | 1.95× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 3,885.5 | 1,995.0 | 1.95× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,919.0 | 1,498.5 | 1.95× faster |
| rint | 3 elements | 361.8 | 185.7 | 1.95× faster |
| Arguments: fromiter count | 8 Python integers | 716.6 | 367.8 | 1.95× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,380.0 | 708.0 | 1.95× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 1,036.5 | 531.5 | 1.95× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 3,176.5 | 1,628.0 | 1.95× faster |
| Array method: all | 1,024 elements | 1,343.8 | 688.5 | 1.95× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 2,257.6 | 1,155.6 | 1.95× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,498.5 | 766.0 | 1.96× faster |
| searchsorted | 1,024 elements | 13,663.9 | 6,977.5 | 1.96× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,577.5 | 805.5 | 1.96× faster |
| nvarray | 1,024 elements | 328.1 | 167.3 | 1.96× faster |
| log10 | 3 elements | 382.3 | 194.9 | 1.96× faster |
| expm1 | 3 elements | 375.6 | 191.4 | 1.96× faster |
| integer operator.negative | 1,024 elements, int64 | 628.2 | 320.1 | 1.96× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 986.2 | 501.9 | 1.96× faster |
| integer multiply | 3 elements, int64 | 365.8 | 186.1 | 1.97× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,911.5 | 1,480.5 | 1.97× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,573.5 | 799.0 | 1.97× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,140.5 | 578.5 | 1.97× faster |
| squeeze | 1 × 16 × 64 | 292.6 | 148.2 | 1.97× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,327.0 | 1,684.0 | 1.98× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 5,092.5 | 2,576.0 | 1.98× faster |
| log2 | 3 elements | 376.8 | 190.6 | 1.98× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 21,674.0 | 10,959.0 | 1.98× faster |
| log1p | 3 elements | 380.3 | 191.9 | 1.98× faster |
| integer mod | 3 elements, int64 | 387.1 | 195.1 | 1.98× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 2,248.0 | 1,132.0 | 1.99× faster |
| column stack | 1,024 elements | 2,719.0 | 1,369.1 | 1.99× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 508.5 | 255.7 | 1.99× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,996.5 | 1,505.5 | 1.99× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,508.0 | 757.5 | 1.99× faster |
| divide | 3 elements | 357.7 | 179.4 | 1.99× faster |
| integer multiply | 1,024 elements, int64 | 750.4 | 376.2 | 1.99× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,014.5 | 2,012.0 | 2.00× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,126.5 | 563.0 | 2.00× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,982.5 | 1,488.5 | 2.00× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,508.0 | 750.5 | 2.01× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,029.5 | 1,507.5 | 2.01× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,115.5 | 2,047.5 | 2.01× faster |
| integer greater | 1,024 elements, int64 | 677.0 | 336.8 | 2.01× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,513.0 | 752.0 | 2.01× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 1,414.1 | 701.9 | 2.01× faster |
| fmax | 1,024 elements | 745.8 | 370.0 | 2.02× faster |
| integer divmod | 3 elements, int64 | 947.3 | 469.9 | 2.02× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 4,737.5 | 2,349.0 | 2.02× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,534.0 | 760.5 | 2.02× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 2,013.5 | 997.5 | 2.02× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,377.0 | 682.0 | 2.02× faster |
| integer less equal | 1,024 elements, int64 | 675.0 | 334.3 | 2.02× faster |
| log | 3 elements | 372.9 | 184.6 | 2.02× faster |
| empty like | 1,024 elements | 320.0 | 158.4 | 2.02× faster |
| where(condition): 2d | 8 × 2 | 667.9 | 330.6 | 2.02× faster |
| logical xor | 3 elements | 386.0 | 191.0 | 2.02× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,059.0 | 1,512.5 | 2.02× faster |
| logical or | 3 elements | 383.2 | 189.3 | 2.02× faster |
| arcsin | 3 elements | 374.7 | 184.9 | 2.03× faster |
| deg2rad | 3 elements | 328.5 | 162.1 | 2.03× faster |
| operator.divmod | 3 elements | 1,000.0 | 493.0 | 2.03× faster |
| radians | 3 elements | 331.1 | 163.2 | 2.03× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 3,223.5 | 1,586.5 | 2.03× faster |
| integer greater equal | 1,024 elements, int64 | 677.9 | 333.5 | 2.03× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,192.5 | 2,059.5 | 2.04× faster |
| fmin | 1,024 elements | 748.5 | 367.1 | 2.04× faster |
| exp | 3 elements | 377.5 | 185.1 | 2.04× faster |
| sin out | 8 elements | 448.2 | 219.7 | 2.04× faster |
| arctan | 3 elements | 374.8 | 183.6 | 2.04× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,414.0 | 692.5 | 2.04× faster |
| Array method: copy | 1,024 elements | 389.8 | 190.9 | 2.04× faster |
| 3D vector subtraction | pre-existing rows | 411.3 | 201.3 | 2.04× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,939.0 | 1,438.0 | 2.04× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 647.0 | 316.5 | 2.04× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 5,334.0 | 2,606.5 | 2.05× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 22,951.0 | 11,205.5 | 2.05× faster |
| 2D vector subtraction | pre-existing rows | 410.7 | 200.5 | 2.05× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 1,018.5 | 496.5 | 2.05× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,464.0 | 2,171.0 | 2.06× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 1,734.5 | 843.0 | 2.06× faster |
| arctan2 | 3 elements | 419.1 | 203.1 | 2.06× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 3,500.0 | 1,696.0 | 2.06× faster |
| interp.periodic | 1,024 elements | 38,098.9 | 18,447.4 | 2.07× faster |
| Arguments: take wrap | 512 × 3, float64 | 3,136.4 | 1,516.5 | 2.07× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,237.5 | 1,565.0 | 2.07× faster |
| absolute | 1,024 elements | 617.1 | 298.3 | 2.07× faster |
| Output reuse: log10 | 8 × 3, float64 | 599.0 | 289.5 | 2.07× faster |
| integer remainder | 3 elements, int64 | 403.3 | 194.8 | 2.07× faster |
| cumprod | 1,024 elements | 5,270.1 | 2,539.6 | 2.08× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 21,481.5 | 10,337.5 | 2.08× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,454.5 | 2,143.5 | 2.08× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,557.5 | 1,709.5 | 2.08× faster |
| Output reuse: concatenate | 8 × 3, float64 | 805.3 | 386.4 | 2.08× faster |
| frombuffer | 3 elements | 251.4 | 120.6 | 2.08× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,430.5 | 2,123.5 | 2.09× faster |
| Output reuse: radians | 8 × 3, float64 | 407.4 | 195.2 | 2.09× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,711.0 | 2,736.0 | 2.09× faster |
| integer add | 3 elements, int64 | 400.2 | 191.5 | 2.09× faster |
| copy | 3 elements | 428.6 | 205.0 | 2.09× faster |
| squared distance | 1,024 elements | 1,751.0 | 837.2 | 2.09× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,275.0 | 2,039.0 | 2.10× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 8,832.5 | 4,210.5 | 2.10× faster |
| frombuffer | 1,024 elements | 253.5 | 120.6 | 2.10× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,887.5 | 897.0 | 2.10× faster |
| true divide | 3 elements | 378.7 | 179.8 | 2.11× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 887.5 | 421.0 | 2.11× faster |
| Output reuse: greater equal | 512 × 3, float64 | 844.5 | 400.0 | 2.11× faster |
| integer less | 1,024 elements, int64 | 704.5 | 333.2 | 2.11× faster |
| integer power | 3 elements, int64 | 367.1 | 173.6 | 2.11× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 9,259.0 | 4,377.0 | 2.12× faster |
| integer pow | 3 elements, int64 | 367.4 | 173.2 | 2.12× faster |
| bitwise invert | 1,024 elements | 568.1 | 267.7 | 2.12× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,484.0 | 2,112.0 | 2.12× faster |
| take | 1,024 elements | 2,298.0 | 1,078.4 | 2.13× faster |
| Array method: astype | 3 elements | 312.3 | 146.5 | 2.13× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,506.5 | 1,644.5 | 2.13× faster |
| bitwise not | 1,024 elements | 574.6 | 269.1 | 2.14× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,263.5 | 1,526.5 | 2.14× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 21,282.0 | 9,933.5 | 2.14× faster |
| rad2deg | 3 elements | 330.5 | 154.1 | 2.14× faster |
| Output reuse: divide | 8 × 3, float64 | 650.2 | 303.0 | 2.15× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 885.5 | 412.5 | 2.15× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 1,411.1 | 657.3 | 2.15× faster |
| Arguments: astype dtype | 8 × 3, float64 | 359.4 | 167.4 | 2.15× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 3,803.0 | 1,771.0 | 2.15× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,223.0 | 568.5 | 2.15× faster |
| degrees | 3 elements | 331.0 | 153.8 | 2.15× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 663.0 | 307.0 | 2.16× faster |
| argmax | 1,024 elements | 1,108.6 | 512.9 | 2.16× faster |
| Arguments: argsort descending | 512 × 3, float64 | 12,517.6 | 5,786.6 | 2.16× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,729.0 | 2,185.5 | 2.16× faster |
| Output reuse: greater | 512 × 3, float64 | 865.0 | 399.7 | 2.16× faster |
| right shift | 3 elements | 379.6 | 175.4 | 2.16× faster |
| integer operator.less | 1,024 elements, int64 | 726.5 | 335.6 | 2.16× faster |
| pow | 1,024 elements | 16,960.6 | 7,829.9 | 2.17× faster |
| isnan | 3 elements | 377.8 | 174.3 | 2.17× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,206.5 | 556.5 | 2.17× faster |
| fmin.different | 1,024 elements | 693.2 | 319.5 | 2.17× faster |
| integer floor divide | 3 elements, int64 | 402.7 | 185.6 | 2.17× faster |
| integer subtract | 3 elements, int64 | 382.2 | 176.1 | 2.17× faster |
| Array method: flatten | 1,024 elements | 420.2 | 193.3 | 2.17× faster |
| isinf | 3 elements | 378.5 | 174.1 | 2.17× faster |
| left shift | 3 elements | 369.7 | 169.9 | 2.18× faster |
| Arguments: sort descending | 512 × 3, float64 | 11,659.3 | 5,351.4 | 2.18× faster |
| bitwise xor | 1,024 elements | 625.2 | 286.7 | 2.18× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 22,115.5 | 10,133.5 | 2.18× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,795.0 | 2,196.0 | 2.18× faster |
| signbit | 3 elements | 380.6 | 174.3 | 2.18× faster |
| Output reuse: add | 8 × 3, float64 | 652.4 | 298.4 | 2.19× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 404.5 | 185.0 | 2.19× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 21,282.0 | 9,731.0 | 2.19× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,850.5 | 1,302.5 | 2.19× faster |
| power | 1,024 elements | 17,157.0 | 7,838.8 | 2.19× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,341.0 | 1,526.0 | 2.19× faster |
| integer operator.greater | 1,024 elements, int64 | 729.7 | 332.7 | 2.19× faster |
| arcsinh | 1,024 elements | 17,016.9 | 7,746.0 | 2.20× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,596.0 | 725.0 | 2.20× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 408.5 | 185.5 | 2.20× faster |
| Array protocol: pickle | 3 int64 elements | 4,106.2 | 1,863.5 | 2.20× faster |
| bitwise xor | 3 elements | 365.6 | 165.8 | 2.21× faster |
| hypot | 3 elements | 376.6 | 170.5 | 2.21× faster |
| concatenate | 3 elements | 585.6 | 265.1 | 2.21× faster |
| Output reuse: concatenate | 512 × 3, float64 | 5,434.2 | 2,460.0 | 2.21× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 3,383.5 | 1,529.5 | 2.21× faster |
| integer operator.less equal | 1,024 elements, int64 | 736.3 | 332.5 | 2.21× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 50,086.0 | 22,608.0 | 2.22× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,766.0 | 1,248.5 | 2.22× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 4,103.9 | 1,851.1 | 2.22× faster |
| isfinite | 3 elements | 383.4 | 172.8 | 2.22× faster |
| integer operator.greater equal | 1,024 elements, int64 | 733.7 | 330.4 | 2.22× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,880.0 | 2,197.0 | 2.22× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,774.5 | 1,698.5 | 2.22× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 50,401.0 | 22,657.5 | 2.22× faster |
| integer operator.remainder | 3 elements, int64 | 408.4 | 183.5 | 2.23× faster |
| floor | 3 elements | 338.7 | 152.1 | 2.23× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,229.0 | 551.0 | 2.23× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,892.0 | 1,296.5 | 2.23× faster |
| Arguments: interp period | 512 elements | 16,716.3 | 7,493.2 | 2.23× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 400.5 | 179.5 | 2.23× faster |
| bitwise and | 3 elements | 364.7 | 163.2 | 2.23× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,203.5 | 538.0 | 2.24× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,918.0 | 2,198.0 | 2.24× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 17,799.5 | 7,946.5 | 2.24× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,238.0 | 552.5 | 2.24× faster |
| Arguments: transpose axes | 8 × 3, float64 | 491.4 | 219.3 | 2.24× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,245.5 | 555.5 | 2.24× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,252.5 | 558.5 | 2.24× faster |
| Arguments: transpose axes | 512 × 3, float64 | 495.4 | 220.8 | 2.24× faster |
| invert | 1,024 elements | 586.5 | 261.4 | 2.24× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 3,409.5 | 1,517.5 | 2.25× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 817.0 | 363.5 | 2.25× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,308.0 | 1,469.5 | 2.25× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,258.5 | 559.0 | 2.25× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 5,125.1 | 2,274.2 | 2.25× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 415.0 | 184.0 | 2.26× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,244.5 | 551.0 | 2.26× faster |
| random.uniform | 1,024 elements | 7,907.3 | 3,500.8 | 2.26× faster |
| where(condition): 1d | 512 elements | 1,487.9 | 658.4 | 2.26× faster |
| Output reuse: multiply | 8 × 3, float64 | 660.3 | 292.0 | 2.26× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,817.0 | 803.0 | 2.26× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,198.0 | 1,411.5 | 2.27× faster |
| integer operator.multiply | 3 elements, int64 | 396.4 | 174.8 | 2.27× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,236.0 | 545.0 | 2.27× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,299.0 | 1,895.5 | 2.27× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,253.5 | 552.0 | 2.27× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,724.5 | 1,198.5 | 2.27× faster |
| ceil | 3 elements | 340.8 | 149.9 | 2.27× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 18,592.0 | 8,172.0 | 2.28× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 684.0 | 300.5 | 2.28× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 417.0 | 183.0 | 2.28× faster |
| 3D vector component-wise division | pre-existing rows | 386.2 | 169.3 | 2.28× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 820.5 | 359.5 | 2.28× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 24,379.0 | 10,677.0 | 2.28× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 18,517.0 | 8,105.5 | 2.28× faster |
| Output reuse: subtract | 8 × 3, float64 | 669.7 | 293.1 | 2.28× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,427.5 | 623.5 | 2.29× faster |
| diff | 1,024 elements | 2,253.5 | 983.2 | 2.29× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,877.0 | 1,690.0 | 2.29× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,428.5 | 622.5 | 2.29× faster |
| integer abs | 1,024 elements, int64 | 613.4 | 266.1 | 2.31× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 815.5 | 353.5 | 2.31× faster |
| sqrt out | 8 elements | 371.6 | 161.0 | 2.31× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 4,574.0 | 1,980.0 | 2.31× faster |
| reshape | 1,024 elements | 630.6 | 272.6 | 2.31× faster |
| integer equal | 1,024 elements, int64 | 633.3 | 273.7 | 2.31× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,306.5 | 564.5 | 2.31× faster |
| integer absolute | 1,024 elements, int64 | 617.7 | 266.7 | 2.32× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,931.5 | 1,264.5 | 2.32× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 18,488.0 | 7,972.0 | 2.32× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,968.0 | 1,279.5 | 2.32× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,290.5 | 555.5 | 2.32× faster |
| 2D vector component-wise division | pre-existing rows | 385.9 | 166.1 | 2.32× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 18,489.0 | 7,953.5 | 2.32× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,820.5 | 1,642.5 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 809.5 | 348.0 | 2.33× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 12,328.5 | 5,296.0 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 815.0 | 350.0 | 2.33× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,306.5 | 561.0 | 2.33× faster |
| bitwise or | 1,024 elements | 691.5 | 296.9 | 2.33× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 24,919.5 | 10,696.5 | 2.33× faster |
| Output reuse: not equal | 512 × 3, float64 | 840.4 | 360.4 | 2.33× faster |
| integer operator.invert | 1,024 elements, int64 | 591.3 | 253.4 | 2.33× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 19,274.0 | 8,259.5 | 2.33× faster |
| integer less equal | 3 elements, int64 | 367.8 | 157.6 | 2.33× faster |
| integer less | 3 elements, int64 | 368.8 | 158.0 | 2.33× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 4,605.0 | 1,970.5 | 2.34× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,415.0 | 1,888.0 | 2.34× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 1,836.0 | 785.0 | 2.34× faster |
| Output reuse: less | 512 × 3, float64 | 835.1 | 356.9 | 2.34× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,302.5 | 556.5 | 2.34× faster |
| bitwise or | 3 elements | 380.7 | 162.6 | 2.34× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,844.0 | 787.5 | 2.34× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,297.0 | 553.5 | 2.34× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 429.0 | 183.0 | 2.34× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,776.0 | 2,035.5 | 2.35× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,319.0 | 562.0 | 2.35× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,284.0 | 547.0 | 2.35× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 19,249.5 | 8,198.0 | 2.35× faster |
| bitwise and | 1,024 elements | 692.8 | 294.9 | 2.35× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,329.0 | 565.5 | 2.35× faster |
| copysign | 3 elements | 402.3 | 171.0 | 2.35× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,336.0 | 1,417.5 | 2.35× faster |
| atleast 1d | 3 elements | 243.6 | 103.5 | 2.35× faster |
| integer operator.multiply | 1,024 elements, int64 | 868.4 | 368.6 | 2.36× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,886.5 | 2,071.5 | 2.36× faster |
| operator.floordiv | 3 elements | 413.2 | 175.1 | 2.36× faster |
| integer operator.add | 3 elements, int64 | 415.0 | 175.6 | 2.36× faster |
| atleast 1d | 1,024 elements | 244.4 | 103.3 | 2.37× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 26,482.1 | 11,182.8 | 2.37× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 904.0 | 381.5 | 2.37× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,889.0 | 1,640.5 | 2.37× faster |
| Output reuse: logical not | 8 × 3, float64 | 404.7 | 170.7 | 2.37× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 581.6 | 245.3 | 2.37× faster |
| Output reuse: equal | 512 × 3, float64 | 848.5 | 357.1 | 2.38× faster |
| integer not equal | 1,024 elements, int64 | 658.2 | 276.5 | 2.38× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 17,843.0 | 7,493.0 | 2.38× faster |
| Output reuse: vecdot | 8 × 3, float64 | 896.3 | 376.1 | 2.38× faster |
| arccos | 3 elements | 337.2 | 141.3 | 2.39× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,834.5 | 1,187.0 | 2.39× faster |
| Output reuse: less equal | 512 × 3, float64 | 857.8 | 359.1 | 2.39× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,131.0 | 1,728.5 | 2.39× faster |
| around.decimals | 3 elements | 2,235.1 | 934.5 | 2.39× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 1,275.0 | 533.0 | 2.39× faster |
| tan | 3 elements | 359.8 | 150.4 | 2.39× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 18,592.0 | 7,752.0 | 2.40× faster |
| integer operator.power | 3 elements, int64 | 387.5 | 161.4 | 2.40× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 26,434.5 | 10,992.0 | 2.40× faster |
| transpose | 16 × 64 | 365.1 | 151.8 | 2.41× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,825.5 | 2,005.5 | 2.41× faster |
| Arguments: tobytes order | 8 × 3, float64 | 378.3 | 157.2 | 2.41× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 3,303.0 | 1,371.1 | 2.41× faster |
| copy | 1,024 elements | 654.2 | 271.3 | 2.41× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,854.5 | 769.0 | 2.41× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 890.5 | 369.0 | 2.41× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 17,934.5 | 7,418.0 | 2.42× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 3,775.5 | 1,561.5 | 2.42× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 19,357.0 | 8,002.5 | 2.42× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,723.5 | 1,538.5 | 2.42× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,267.0 | 523.5 | 2.42× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,856.5 | 1,591.5 | 2.42× faster |
| in-place right shift | 1,024 elements | 1,324.5 | 546.5 | 2.42× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,365.0 | 563.0 | 2.42× faster |
| nonzero | 3 elements | 512.2 | 211.2 | 2.43× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,316.0 | 542.5 | 2.43× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 8,038.5 | 3,311.0 | 2.43× faster |
| round.decimals | 3 elements | 2,240.2 | 922.4 | 2.43× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,146.0 | 1,706.0 | 2.43× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,247.5 | 513.0 | 2.43× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 912.8 | 375.3 | 2.43× faster |
| atleast 2d | 1,024 elements | 468.9 | 192.7 | 2.43× faster |
| atleast 2d | 3 elements | 470.0 | 193.1 | 2.43× faster |
| transpose | 1 × 3 | 371.4 | 152.5 | 2.44× faster |
| not equal | 3 elements | 378.7 | 155.4 | 2.44× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,286.0 | 526.5 | 2.44× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,135.5 | 1,283.5 | 2.44× faster |
| integer not equal | 3 elements, int64 | 384.8 | 157.5 | 2.44× faster |
| integer operator.equal | 1,024 elements, int64 | 662.9 | 271.3 | 2.44× faster |
| integer operator.bitwise or | 3 elements, int64 | 395.6 | 161.9 | 2.44× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 3,976.5 | 1,625.0 | 2.45× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,297.5 | 530.0 | 2.45× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 2,312.6 | 944.3 | 2.45× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 26,647.0 | 10,868.0 | 2.45× faster |
| Arguments: stack dtype | 8 × 3, float64 | 2,127.9 | 867.3 | 2.45× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 24,034.0 | 9,793.5 | 2.45× faster |
| Output reuse: floor | 8 × 3, float64 | 386.9 | 157.6 | 2.45× faster |
| integer equal | 3 elements, int64 | 385.3 | 156.9 | 2.46× faster |
| integer greater | 3 elements, int64 | 386.1 | 157.2 | 2.46× faster |
| shape | 3 elements | 204.6 | 83.3 | 2.46× faster |
| unravel index | 3 elements | 779.7 | 317.2 | 2.46× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,422.0 | 578.5 | 2.46× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,932.0 | 1,192.5 | 2.46× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 862.0 | 350.5 | 2.46× faster |
| Output reuse: sign | 8 × 3, float64 | 415.0 | 168.7 | 2.46× faster |
| integer minimum | 3 elements, int64 | 373.7 | 151.9 | 2.46× faster |
| integer operator.subtract | 3 elements, int64 | 411.9 | 167.4 | 2.46× faster |
| shape | 1,024 elements | 203.8 | 82.7 | 2.46× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,315.0 | 533.5 | 2.46× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,943.0 | 2,003.0 | 2.47× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,235.5 | 500.5 | 2.47× faster |
| logical not | 3 elements | 336.7 | 136.3 | 2.47× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 8,360.0 | 3,383.5 | 2.47× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 19,697.5 | 7,971.5 | 2.47× faster |
| Output reuse: ceil | 8 × 3, float64 | 386.8 | 156.5 | 2.47× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 1,319.5 | 533.5 | 2.47× faster |
| integer greater equal | 3 elements, int64 | 387.1 | 156.5 | 2.47× faster |
| bitwise not | 3 elements | 333.7 | 134.9 | 2.47× faster |
| divmod | 3 elements | 957.6 | 386.9 | 2.48× faster |
| bitwise invert | 3 elements | 333.7 | 134.8 | 2.48× faster |
| invert | 3 elements | 334.2 | 135.0 | 2.48× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 25,369.5 | 10,245.5 | 2.48× faster |
| sin | 3 elements | 363.4 | 146.7 | 2.48× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 3,438.5 | 1,388.0 | 2.48× faster |
| power | 3 elements | 421.0 | 169.9 | 2.48× faster |
| vstack | 1,024 elements | 2,347.1 | 947.0 | 2.48× faster |
| Output reuse: sqrt | 8 × 3, float64 | 375.9 | 151.6 | 2.48× faster |
| right shift | 1,024 elements | 772.3 | 311.4 | 2.48× faster |
| arctan | 1,024 elements | 6,184.3 | 2,492.7 | 2.48× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,162.5 | 1,274.5 | 2.48× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 870.0 | 350.5 | 2.48× faster |
| integer positive | 3 elements, int64 | 329.8 | 132.7 | 2.49× faster |
| Output reuse: left shift | 512 × 3, int64 | 1,137.3 | 457.6 | 2.49× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,077.5 | 1,238.0 | 2.49× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 22,766.0 | 9,157.5 | 2.49× faster |
| less equal | 3 elements | 382.5 | 153.8 | 2.49× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 17,770.5 | 7,141.5 | 2.49× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,232.0 | 495.0 | 2.49× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 18,991.5 | 7,629.5 | 2.49× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,291.5 | 1,322.0 | 2.49× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 17,690.0 | 7,103.0 | 2.49× faster |
| less | 3 elements | 384.8 | 154.1 | 2.50× faster |
| isscalar | 1,024 elements | 681.6 | 272.9 | 2.50× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 18,707.0 | 7,482.5 | 2.50× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,297.0 | 2,118.5 | 2.50× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,411.5 | 564.5 | 2.50× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 828.7 | 331.3 | 2.50× faster |
| copysign | 1,024 elements | 1,265.3 | 505.5 | 2.50× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 18,937.5 | 7,565.5 | 2.50× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,338.0 | 534.5 | 2.50× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,184.0 | 472.5 | 2.51× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,894.5 | 756.0 | 2.51× faster |
| log1p | 1,024 elements | 8,336.5 | 3,326.3 | 2.51× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,165.5 | 1,661.5 | 2.51× faster |
| positive | 3 elements | 334.7 | 133.5 | 2.51× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,688.0 | 2,268.5 | 2.51× faster |
| operator.xor | 3 elements | 396.8 | 158.2 | 2.51× faster |
| sign | 3 elements | 341.4 | 136.0 | 2.51× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,259.0 | 501.5 | 2.51× faster |
| arcsin | 1,024 elements | 6,187.7 | 2,464.6 | 2.51× faster |
| diagonal | 32 × 32 | 614.4 | 244.7 | 2.51× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,125.0 | 1,244.0 | 2.51× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,333.0 | 2,121.5 | 2.51× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,457.1 | 579.4 | 2.51× faster |
| logical and | 3 elements | 400.3 | 159.1 | 2.52× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 4,965.5 | 1,973.0 | 2.52× faster |
| result type | 1,024 elements | 186.0 | 73.9 | 2.52× faster |
| isscalar | 3 elements | 687.6 | 273.1 | 2.52× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 1,334.5 | 530.0 | 2.52× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 4,419.0 | 1,754.0 | 2.52× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,460.0 | 579.5 | 2.52× faster |
| operator.right shift | 3 elements | 414.0 | 164.3 | 2.52× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,405.5 | 557.5 | 2.52× faster |
| integer operator.bitwise and | 3 elements, int64 | 410.6 | 162.8 | 2.52× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 5,029.0 | 1,992.5 | 2.52× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 24,990.5 | 9,898.5 | 2.52× faster |
| logical and | 1,024 elements | 1,626.3 | 643.6 | 2.53× faster |
| cos | 3 elements | 369.7 | 146.3 | 2.53× faster |
| result type | 3 elements | 186.3 | 73.7 | 2.53× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,352.5 | 2,114.5 | 2.53× faster |
| integer abs | 3 elements, int64 | 331.1 | 130.8 | 2.53× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 1,149.5 | 454.0 | 2.53× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,340.0 | 529.0 | 2.53× faster |
| integer operator.not equal | 1,024 elements, int64 | 692.8 | 273.5 | 2.53× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,309.5 | 2,092.5 | 2.54× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,368.0 | 539.0 | 2.54× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 1,782.0 | 701.5 | 2.54× faster |
| integer absolute | 3 elements, int64 | 332.6 | 130.8 | 2.54× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,878.0 | 1,130.5 | 2.55× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,305.0 | 1,297.0 | 2.55× faster |
| Arguments: diff order axis | 512 × 3, float64 | 9,450.2 | 3,708.4 | 2.55× faster |
| Output reuse: rint | 8 × 3, float64 | 384.8 | 151.0 | 2.55× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 24,363.5 | 9,554.5 | 2.55× faster |
| pow | 3 elements | 433.5 | 170.0 | 2.55× faster |
| integer negative | 3 elements, int64 | 349.1 | 136.7 | 2.55× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 23,709.5 | 9,269.5 | 2.56× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1,233.0 | 481.5 | 2.56× faster |
| equal | 3 elements | 394.9 | 154.0 | 2.56× faster |
| diagonal | 1 × 3 | 629.8 | 245.3 | 2.57× faster |
| frombuffer.offset | 1,024 elements | 479.1 | 186.4 | 2.57× faster |
| operator.left shift | 3 elements | 420.1 | 163.4 | 2.57× faster |
| greater | 3 elements | 397.0 | 154.4 | 2.57× faster |
| fmin | 3 elements | 433.4 | 168.5 | 2.57× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,300.5 | 505.5 | 2.57× faster |
| integer maximum | 3 elements, int64 | 390.3 | 151.6 | 2.57× faster |
| greater equal | 3 elements | 396.4 | 153.9 | 2.58× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 17,954.5 | 6,965.5 | 2.58× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,107.5 | 429.5 | 2.58× faster |
| flip | 1,024 elements | 414.7 | 160.6 | 2.58× faster |
| Output reuse: arctan | 512 × 3, float64 | 8,900.9 | 3,444.5 | 2.58× faster |
| Output reuse: negative | 8 × 3, float64 | 390.4 | 150.7 | 2.59× faster |
| integer operator.equal | 3 elements, int64 | 395.0 | 152.3 | 2.59× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 745.1 | 287.2 | 2.59× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 19,139.0 | 7,371.0 | 2.60× faster |
| integer operator.less equal | 3 elements, int64 | 395.2 | 152.1 | 2.60× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 17,175.0 | 6,609.5 | 2.60× faster |
| unique: return counts | 512 elements | 12,847.5 | 4,943.0 | 2.60× faster |
| frombuffer.offset | 3 elements | 477.3 | 183.6 | 2.60× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 2,547.1 | 979.7 | 2.60× faster |
| interp.unordered | 3 elements | 809.3 | 310.9 | 2.60× faster |
| fmax | 3 elements | 434.2 | 166.7 | 2.60× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 3,992.0 | 1,532.0 | 2.61× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 677.5 | 260.0 | 2.61× faster |
| reshape | 3 elements | 654.6 | 251.2 | 2.61× faster |
| log2 | 1,024 elements | 7,417.3 | 2,843.3 | 2.61× faster |
| Output reuse: signbit | 8 × 3, float64 | 386.1 | 148.0 | 2.61× faster |
| integer operator.less | 3 elements, int64 | 395.4 | 151.5 | 2.61× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,836.0 | 1,086.0 | 2.61× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 24,740.5 | 9,469.5 | 2.61× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 4,439.0 | 1,698.5 | 2.61× faster |
| integer operator.greater equal | 3 elements, int64 | 395.9 | 151.4 | 2.61× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 26,298.5 | 10,055.5 | 2.62× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,332.0 | 509.0 | 2.62× faster |
| integer operator.greater | 3 elements, int64 | 396.3 | 151.4 | 2.62× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 686.0 | 262.0 | 2.62× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 16,914.0 | 6,459.0 | 2.62× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,330.5 | 508.0 | 2.62× faster |
| Output reuse: invert | 8 × 3, int64 | 385.3 | 147.0 | 2.62× faster |
| integer operator.not equal | 3 elements, int64 | 397.2 | 151.4 | 2.62× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 902.5 | 344.0 | 2.62× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 769.4 | 293.2 | 2.62× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 3,638.5 | 1,386.5 | 2.62× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,370.0 | 522.0 | 2.62× faster |
| interp | 3 elements | 801.8 | 305.2 | 2.63× faster |
| Output reuse: abs | 8 × 3, float64 | 390.7 | 148.7 | 2.63× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 3,836.5 | 1,460.0 | 2.63× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 21,170.5 | 8,047.5 | 2.63× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 25,258.5 | 9,587.0 | 2.63× faster |
| Output reuse: isnan | 8 × 3, float64 | 393.4 | 149.1 | 2.64× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,244.0 | 1,229.0 | 2.64× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 17,000.5 | 6,427.0 | 2.65× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,391.0 | 2,037.5 | 2.65× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 4,174.0 | 1,576.5 | 2.65× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,296.5 | 489.0 | 2.65× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,953.5 | 1,113.5 | 2.65× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 22,367.0 | 8,429.5 | 2.65× faster |
| Output reuse: positive | 8 × 3, float64 | 391.8 | 147.6 | 2.65× faster |
| Arguments: round decimals | 512 × 3, float64 | 3,941.2 | 1,484.3 | 2.66× faster |
| integer operator.absolute | 1,024 elements, int64 | 674.6 | 253.8 | 2.66× faster |
| matmul | 1,024 elements | 882.1 | 331.8 | 2.66× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,302.0 | 489.5 | 2.66× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 24,885.5 | 9,343.0 | 2.66× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 22,323.0 | 8,370.5 | 2.67× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,381.0 | 517.5 | 2.67× faster |
| flip | 3 elements | 414.3 | 155.1 | 2.67× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 13,170.5 | 4,929.5 | 2.67× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,985.3 | 743.0 | 2.67× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,419.0 | 531.0 | 2.67× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 676.5 | 253.0 | 2.67× faster |
| logical xor | 1,024 elements | 1,635.7 | 609.9 | 2.68× faster |
| sqrt | 3 elements | 327.2 | 121.9 | 2.68× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,307.0 | 2,349.5 | 2.68× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,422.0 | 529.5 | 2.69× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 4,377.5 | 1,630.0 | 2.69× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,370.5 | 509.5 | 2.69× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 18,770.0 | 6,977.5 | 2.69× faster |
| maximum | 3 elements | 400.9 | 149.0 | 2.69× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 405.7 | 150.7 | 2.69× faster |
| Output reuse: arcsin | 512 × 3, float64 | 9,254.1 | 3,435.1 | 2.69× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 16,982.0 | 6,284.5 | 2.70× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,470.5 | 544.0 | 2.70× faster |
| Output reuse: fabs | 8 × 3, float64 | 399.8 | 147.9 | 2.70× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 2,102.0 | 777.0 | 2.71× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,104.0 | 408.0 | 2.71× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,132.0 | 418.0 | 2.71× faster |
| remainder | 3 elements | 397.7 | 146.7 | 2.71× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,499.0 | 2,397.0 | 2.71× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,320.0 | 1,223.5 | 2.71× faster |
| mod | 3 elements | 397.4 | 146.4 | 2.71× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,504.0 | 2,027.0 | 2.72× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 18,665.0 | 6,872.0 | 2.72× faster |
| count nonzero | 3 elements | 268.4 | 98.7 | 2.72× faster |
| operator.right shift | 1,024 elements | 820.1 | 301.4 | 2.72× faster |
| Output reuse: hypot | 8 × 3, float64 | 815.1 | 298.9 | 2.73× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,332.5 | 2,322.0 | 2.73× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,170.0 | 1,529.0 | 2.73× faster |
| minimum | 3 elements | 408.0 | 149.6 | 2.73× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 724.5 | 265.0 | 2.73× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 23,926.5 | 8,741.5 | 2.74× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,357.5 | 2,322.5 | 2.74× faster |
| squeeze | 1 × 3 | 293.0 | 106.9 | 2.74× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,103.5 | 402.5 | 2.74× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,779.5 | 1,378.5 | 2.74× faster |
| integer true divide | 3 elements, int64 | 810.4 | 295.0 | 2.75× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 19,027.5 | 6,924.5 | 2.75× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,576.5 | 1,301.0 | 2.75× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,352.5 | 491.5 | 2.75× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,348.5 | 490.0 | 2.75× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 713.0 | 259.0 | 2.75× faster |
| integer operator.positive | 3 elements, int64 | 349.0 | 126.7 | 2.75× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,390.5 | 1,230.5 | 2.76× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 6,111.5 | 2,218.0 | 2.76× faster |
| in-place floor divide | 3 elements | 915.0 | 332.0 | 2.76× faster |
| distance | 1,024 elements | 2,429.4 | 881.3 | 2.76× faster |
| Output reuse: isfinite | 8 × 3, float64 | 402.5 | 146.0 | 2.76× faster |
| operator.xor | 1,024 elements | 758.1 | 274.8 | 2.76× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,116.0 | 404.5 | 2.76× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,953.0 | 707.5 | 2.76× faster |
| arccos | 1,024 elements | 6,357.7 | 2,301.3 | 2.76× faster |
| Output reuse: log2 | 512 × 3, float64 | 10,815.5 | 3,914.7 | 2.76× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,416.5 | 512.5 | 2.76× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 1,419.5 | 513.5 | 2.76× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 5,570.5 | 2,011.5 | 2.77× faster |
| vstack | 3 elements | 1,817.3 | 655.9 | 2.77× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 3,810.0 | 1,374.5 | 2.77× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,070.5 | 1,107.0 | 2.77× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,134.5 | 409.0 | 2.77× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 5,599.5 | 2,017.5 | 2.78× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 3,876.0 | 1,396.5 | 2.78× faster |
| integer divide | 3 elements, int64 | 813.2 | 292.8 | 2.78× faster |
| Output reuse: isinf | 8 × 3, float64 | 404.4 | 145.5 | 2.78× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,369.0 | 492.5 | 2.78× faster |
| integer operator.invert | 3 elements, int64 | 353.9 | 127.0 | 2.79× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 24,293.5 | 8,717.5 | 2.79× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,358.0 | 487.0 | 2.79× faster |
| diag | 3 elements | 979.8 | 351.3 | 2.79× faster |
| negative | 3 elements | 345.0 | 123.5 | 2.79× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,122.5 | 401.5 | 2.80× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,376.5 | 491.0 | 2.80× faster |
| Output reuse: isneginf | 512 × 3, float64 | 2,109.9 | 752.4 | 2.80× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,117.5 | 1,111.5 | 2.80× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,511.4 | 538.2 | 2.81× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,137.5 | 405.0 | 2.81× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,241.5 | 442.0 | 2.81× faster |
| 3D vector unary plus | pre-existing rows | 355.1 | 126.4 | 2.81× faster |
| Output reuse: log1p | 512 × 3, float64 | 12,826.1 | 4,554.6 | 2.82× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,217.0 | 432.0 | 2.82× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 13,049.5 | 4,629.5 | 2.82× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 1,177.9 | 417.8 | 2.82× faster |
| 2D vector unary plus | pre-existing rows | 354.4 | 125.7 | 2.82× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,318.0 | 1,531.5 | 2.82× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,352.5 | 1,542.0 | 2.82× faster |
| integer operator.absolute | 3 elements, int64 | 351.1 | 124.3 | 2.82× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 740.5 | 262.0 | 2.83× faster |
| dot | 1,024 elements | 658.8 | 233.0 | 2.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,421.5 | 502.5 | 2.83× faster |
| operator.matmul | 1,024 elements | 847.4 | 299.5 | 2.83× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 1,133.5 | 399.5 | 2.84× faster |
| 2D vector absolute value | pre-existing rows | 351.1 | 123.6 | 2.84× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 3,425.5 | 1,205.5 | 2.84× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,114.0 | 392.0 | 2.84× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,265.5 | 445.0 | 2.84× faster |
| sort | 3 elements, non-monotonic | 822.0 | 288.3 | 2.85× faster |
| fliplr | 1,024 elements | 351.4 | 123.2 | 2.85× faster |
| inner | 1,024 elements | 816.7 | 286.3 | 2.85× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,226.0 | 429.0 | 2.86× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,335.5 | 1,517.0 | 2.86× faster |
| column stack | 3 elements | 1,649.0 | 576.9 | 2.86× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,554.5 | 543.7 | 2.86× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,302.0 | 454.5 | 2.86× faster |
| 3D vector absolute value | pre-existing rows | 351.7 | 122.7 | 2.87× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 7,851.0 | 2,739.0 | 2.87× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,780.5 | 1,318.5 | 2.87× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,325.0 | 462.0 | 2.87× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,412.0 | 1,538.0 | 2.87× faster |
| abs | 3 elements | 350.8 | 122.2 | 2.87× faster |
| maximum | 1,024 elements | 755.5 | 263.1 | 2.87× faster |
| Arguments: stack axis | 8 × 3, float64 | 2,227.2 | 775.3 | 2.87× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 8,181.5 | 2,846.0 | 2.87× faster |
| absolute | 3 elements | 351.3 | 122.2 | 2.87× faster |
| integer operator.negative | 3 elements, int64 | 369.2 | 128.4 | 2.88× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,235.0 | 429.5 | 2.88× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,090.0 | 379.0 | 2.88× faster |
| arange | 1,024 elements | 723.3 | 251.4 | 2.88× faster |
| Output reuse: arccos | 512 × 3, float64 | 9,623.4 | 3,343.5 | 2.88× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,408.0 | 1,531.0 | 2.88× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 735.0 | 255.0 | 2.88× faster |
| around.decimals | 1,024 elements | 3,617.6 | 1,254.4 | 2.88× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,174.5 | 407.0 | 2.89× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 7,165.0 | 2,480.8 | 2.89× faster |
| fliplr | 3 elements | 355.9 | 123.0 | 2.89× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 4,515.5 | 1,560.0 | 2.89× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,411.5 | 1,524.0 | 2.89× faster |
| minimum | 1,024 elements | 765.4 | 264.3 | 2.90× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,440.5 | 497.0 | 2.90× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,353.5 | 465.5 | 2.91× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 1,130.0 | 388.0 | 2.91× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,248.5 | 428.0 | 2.92× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,805.5 | 1,304.0 | 2.92× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 756.5 | 259.0 | 2.92× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,374.5 | 470.5 | 2.92× faster |
| vector norm: ord=0, axis=0 | 512 elements | 3,387.6 | 1,157.5 | 2.93× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 1,178.0 | 402.5 | 2.93× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,269.5 | 433.5 | 2.93× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 3,951.5 | 1,345.0 | 2.94× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,241.0 | 421.0 | 2.95× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,420.5 | 2,178.0 | 2.95× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,591.0 | 1,557.0 | 2.95× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,742.0 | 1,268.5 | 2.95× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,633.0 | 1,570.0 | 2.95× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,585.9 | 537.3 | 2.95× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,553.3 | 526.1 | 2.95× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,602.5 | 1,897.5 | 2.95× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,379.5 | 466.5 | 2.96× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,610.0 | 1,218.5 | 2.96× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,294.0 | 1,449.0 | 2.96× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 17,880.5 | 6,029.0 | 2.97× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,468.5 | 1,506.5 | 2.97× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 17,918.5 | 6,035.0 | 2.97× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,256.0 | 422.5 | 2.97× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 712.0 | 239.5 | 2.97× faster |
| integer operator.true divide | 3 elements, int64 | 838.9 | 282.1 | 2.97× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,513.0 | 1,515.5 | 2.98× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,575.0 | 1,536.0 | 2.98× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,358.0 | 455.5 | 2.98× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 4,527.0 | 1,516.5 | 2.99× faster |
| round.decimals | 1,024 elements | 3,663.8 | 1,227.3 | 2.99× faster |
| sign | 1,024 elements | 1,208.9 | 404.9 | 2.99× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,406.5 | 471.0 | 2.99× faster |
| random.rand | 3 elements | 526.0 | 176.1 | 2.99× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 1,129.0 | 377.5 | 2.99× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,259.5 | 421.0 | 2.99× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,337.5 | 447.0 | 2.99× faster |
| random.randint | 1,024 elements | 11,649.0 | 3,891.1 | 2.99× faster |
| stack | 1,024 elements | 2,647.4 | 883.5 | 3.00× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,311.5 | 1,438.5 | 3.00× faster |
| ptp | 1,024 elements | 2,361.5 | 787.8 | 3.00× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,690.0 | 1,230.5 | 3.00× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,665.5 | 1,221.0 | 3.00× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,601.5 | 2,198.5 | 3.00× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 4,511.0 | 1,502.0 | 3.00× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,333.5 | 444.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,137.5 | 1,044.5 | 3.00× faster |
| flatnonzero | 3 elements | 904.6 | 300.9 | 3.01× faster |
| squared length | 1,024 elements | 685.0 | 227.7 | 3.01× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,587.0 | 1,523.0 | 3.01× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,642.0 | 1,541.0 | 3.01× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,909.1 | 633.7 | 3.01× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 608.9 | 201.9 | 3.02× faster |
| add | 1,024 elements | 781.2 | 259.0 | 3.02× faster |
| Output reuse: isposinf | 512 × 3, float64 | 2,545.8 | 843.2 | 3.02× faster |
| vecdot | 1,024 elements | 823.7 | 272.8 | 3.02× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,732.0 | 1,235.5 | 3.02× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,146.5 | 379.5 | 3.02× faster |
| argmin | 1,024 elements | 1,111.1 | 367.6 | 3.02× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,300.0 | 430.0 | 3.02× faster |
| expm1 | 1,024 elements | 7,455.7 | 2,464.0 | 3.03× faster |
| arange | 3 elements | 401.3 | 132.6 | 3.03× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,925.5 | 1,626.5 | 3.03× faster |
| array equal | 1,024 elements | 1,700.2 | 560.8 | 3.03× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 699.0 | 230.5 | 3.03× faster |
| Arguments: unique equal nan | 512 elements | 11,277.2 | 3,714.3 | 3.04× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 754.5 | 248.5 | 3.04× faster |
| Array protocol: reversed | 1,024 int64 elements | 26,459.4 | 8,708.4 | 3.04× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,301.0 | 427.5 | 3.04× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 706.5 | 232.0 | 3.05× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 3,605.0 | 1,183.0 | 3.05× faster |
| Arguments: take wrap | 8 × 3, float64 | 1,048.4 | 343.8 | 3.05× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,265.5 | 414.5 | 3.05× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,655.5 | 1,524.5 | 3.05× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 759.0 | 248.5 | 3.05× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,461.5 | 1,784.5 | 3.06× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,984.5 | 1,628.0 | 3.06× faster |
| Arguments: index range | 512 × 3, float64 | 27,000.7 | 8,815.4 | 3.06× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,863.0 | 1,260.5 | 3.06× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,154.5 | 376.5 | 3.07× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 4,713.5 | 1,535.5 | 3.07× faster |
| bool | scalar 3 | 256.4 | 83.4 | 3.07× faster |
| Arguments: take clip | 8 × 3, float64 | 1,029.0 | 334.7 | 3.07× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 21,600.5 | 7,023.0 | 3.08× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,272.5 | 413.5 | 3.08× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,365.0 | 443.5 | 3.08× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 3,747.5 | 1,217.5 | 3.08× faster |
| Output reuse: floor divide | 512 × 3, float64 | 13,702.5 | 4,451.6 | 3.08× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,781.5 | 1,228.5 | 3.08× faster |
| eye | 2 × 2 | 1,028.1 | 333.9 | 3.08× faster |
| fmin.different | 3 elements | 392.8 | 127.5 | 3.08× faster |
| array equiv | 1,024 elements | 2,029.1 | 658.6 | 3.08× faster |
| Output reuse: sign | 512 × 3, float64 | 1,724.2 | 558.9 | 3.08× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 3,787.0 | 1,227.5 | 3.09× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,444.5 | 468.0 | 3.09× faster |
| integer positive | 1,024 elements, int64 | 593.9 | 192.4 | 3.09× faster |
| Arguments: reshape copy | 8 × 3, float64 | 1,122.7 | 363.5 | 3.09× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 771.0 | 249.5 | 3.09× faster |
| bool | scalar 1,024 | 255.9 | 82.8 | 3.09× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 1,126.2 | 364.3 | 3.09× faster |
| isneginf | 1,024 elements | 1,781.2 | 576.0 | 3.09× faster |
| Output reuse: radians | 512 × 3, float64 | 2,420.9 | 782.4 | 3.09× faster |
| Array protocol: contains | 1,024 int64 elements | 1,764.7 | 570.3 | 3.09× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,896.0 | 1,257.5 | 3.10× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,391.5 | 449.0 | 3.10× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,847.0 | 1,241.0 | 3.10× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 1,168.0 | 376.5 | 3.10× faster |
| Output reuse: clip | 8 × 3, float64 | 1,913.3 | 616.5 | 3.10× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,159.0 | 373.0 | 3.11× faster |
| left shift | 1,024 elements | 720.4 | 231.7 | 3.11× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,393.0 | 447.5 | 3.11× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,814.5 | 1,224.5 | 3.12× faster |
| Array method: prod | 3 elements | 661.6 | 212.2 | 3.12× faster |
| diag | 32 elements | 1,378.4 | 442.1 | 3.12× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,404.0 | 450.0 | 3.12× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 21,431.0 | 6,866.5 | 3.12× faster |
| Array method: prod | 1,024 elements | 1,701.6 | 545.1 | 3.12× faster |
| Output reuse: divmod | 512 × 3, float64 | 15,022.1 | 4,809.8 | 3.12× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,332.0 | 425.5 | 3.13× faster |
| broadcast arrays | 3 elements | 1,107.9 | 353.7 | 3.13× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 1,073.8 | 342.6 | 3.13× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,309.0 | 417.0 | 3.14× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 676.2 | 215.3 | 3.14× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,451.5 | 461.0 | 3.15× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 368.0 | 116.8 | 3.15× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,979.0 | 1,260.5 | 3.16× faster |
| broadcast arrays | 1,024 elements | 1,118.1 | 354.0 | 3.16× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,926.0 | 1,559.5 | 3.16× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 3,654.5 | 1,154.5 | 3.17× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,295.5 | 408.5 | 3.17× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,424.0 | 449.0 | 3.17× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,807.5 | 1,200.5 | 3.17× faster |
| Output reuse: fmin | 8 × 3, float64 | 679.5 | 213.8 | 3.18× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 18,336.0 | 5,755.0 | 3.19× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,657.0 | 520.0 | 3.19× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,366.0 | 428.5 | 3.19× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,446.0 | 1,708.0 | 3.19× faster |
| nanmin | 1,024 elements, finite/NaN | 2,835.0 | 888.5 | 3.19× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,341.0 | 420.0 | 3.19× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 18,356.5 | 5,749.0 | 3.19× faster |
| 3D vector negation | pre-existing rows | 363.9 | 113.9 | 3.19× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,505.5 | 1,723.0 | 3.20× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 3,726.5 | 1,166.0 | 3.20× faster |
| 2D vector negation | pre-existing rows | 363.5 | 113.7 | 3.20× faster |
| variable-count repeat | 512 elements, float64, reversed | 15,712.0 | 4,914.5 | 3.20× faster |
| ix  | 1,024 elements | 1,934.1 | 604.4 | 3.20× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,349.5 | 421.5 | 3.20× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,303.5 | 407.0 | 3.20× faster |
| Arguments: clip bounds | 512 × 3, float64 | 2,612.7 | 814.5 | 3.21× faster |
| Output reuse: fmax | 8 × 3, float64 | 662.6 | 206.2 | 3.21× faster |
| Arguments: index range | 8 × 3, float64 | 2,137.5 | 663.5 | 3.22× faster |
| Array method: sum | 1,024 elements | 784.3 | 243.3 | 3.22× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,933.7 | 599.7 | 3.22× faster |
| all | 1,024 elements | 2,059.7 | 638.2 | 3.23× faster |
| Output reuse: round | 512 × 3, float64 | 1,444.3 | 447.4 | 3.23× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,351.6 | 418.6 | 3.23× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,124.5 | 348.0 | 3.23× faster |
| array equal | 3 elements | 1,260.7 | 389.0 | 3.24× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 669.4 | 206.5 | 3.24× faster |
| moveaxis | 1 × 3 | 2,173.4 | 670.2 | 3.24× faster |
| diff | 3 elements | 1,690.5 | 521.0 | 3.24× faster |
| moveaxis | 16 × 64 | 2,160.3 | 665.5 | 3.25× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,378.0 | 424.5 | 3.25× faster |
| variable-count repeat | 512 elements, int64, reversed | 15,528.5 | 4,783.0 | 3.25× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 3,847.0 | 1,184.5 | 3.25× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,833.0 | 1,179.5 | 3.25× faster |
| deg2rad | 1,024 elements | 1,762.3 | 541.7 | 3.25× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,977.5 | 1,220.5 | 3.26× faster |
| radians | 1,024 elements | 1,769.6 | 542.0 | 3.26× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 2,295.4 | 702.0 | 3.27× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 3,875.0 | 1,176.0 | 3.30× faster |
| ix  | 3 elements | 1,920.9 | 582.8 | 3.30× faster |
| log10 | 1,024 elements | 9,352.2 | 2,836.1 | 3.30× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 3,941.0 | 1,192.0 | 3.31× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,879.0 | 1,173.0 | 3.31× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 3,650.5 | 1,103.0 | 3.31× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,361.5 | 411.0 | 3.31× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,905.0 | 1,479.5 | 3.32× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 2,327.1 | 701.9 | 3.32× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,379.0 | 415.5 | 3.32× faster |
| full like | 1,024 elements | 1,149.8 | 346.2 | 3.32× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,182.5 | 356.0 | 3.32× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,179.5 | 1,257.5 | 3.32× faster |
| linspace: dtype=int64 | 512 samples | 7,554.1 | 2,271.7 | 3.33× faster |
| Arguments: searchsorted right | 512 elements | 1,010.4 | 303.7 | 3.33× faster |
| full | 1,024 elements | 1,006.8 | 302.1 | 3.33× faster |
| in-place left shift | 1,024 elements | 1,205.0 | 360.5 | 3.34× faster |
| variable-count repeat | 512 elements, int64, contiguous | 14,897.5 | 4,456.0 | 3.34× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 4,684.5 | 1,400.0 | 3.35× faster |
| Output reuse: fmin | 512 × 3, float64 | 1,432.2 | 427.9 | 3.35× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 1,134.1 | 338.6 | 3.35× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 5,135.0 | 1,533.0 | 3.35× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,315.0 | 392.5 | 3.35× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 3,635.5 | 1,084.7 | 3.35× faster |
| cumsum | 1,024 elements | 3,944.5 | 1,176.3 | 3.35× faster |
| linspace: dtype=bool | 512 samples | 6,694.6 | 1,995.6 | 3.35× faster |
| Output reuse: ptp | 8 × 3, float64 | 3,171.6 | 944.7 | 3.36× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 6,164.5 | 1,835.5 | 3.36× faster |
| Output reuse: minimum | 512 × 3, float64 | 1,448.8 | 430.8 | 3.36× faster |
| isposinf | 1,024 elements | 2,146.3 | 638.1 | 3.36× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 18,455.5 | 5,483.0 | 3.37× faster |
| Output reuse: fmax | 512 × 3, float64 | 1,436.6 | 426.6 | 3.37× faster |
| variable-count repeat | 512 elements, float64, contiguous | 15,068.5 | 4,474.5 | 3.37× faster |
| Output reuse: maximum | 512 × 3, float64 | 1,447.0 | 429.5 | 3.37× faster |
| linspace: dtype=float64 | 512 samples | 6,003.3 | 1,781.7 | 3.37× faster |
| array equiv | 3 elements | 1,589.4 | 471.3 | 3.37× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,770.0 | 1,113.5 | 3.39× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,901.0 | 1,152.0 | 3.39× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 1,108.0 | 327.0 | 3.39× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 3,005.1 | 885.3 | 3.39× faster |
| in-place power | 3 elements | 480.0 | 141.0 | 3.40× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,789.5 | 1,406.0 | 3.41× faster |
| Arguments: clip aliases | 512 × 3, float64 | 3,148.6 | 924.0 | 3.41× faster |
| sum method: out | 8 × 4 × 3, float64 | 1,827.2 | 535.4 | 3.41× faster |
| take | 3 elements | 864.9 | 253.2 | 3.42× faster |
| Array protocol: iter | 1,024 int64 elements | 29,314.2 | 8,578.8 | 3.42× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 3,031.0 | 886.1 | 3.42× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,101.5 | 1,198.0 | 3.42× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,278.0 | 372.5 | 3.43× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,977.9 | 576.4 | 3.43× faster |
| Output reuse: stack | 8 × 3, float64 | 2,302.9 | 670.1 | 3.44× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,656.5 | 1,354.5 | 3.44× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,759.0 | 1,384.0 | 3.44× faster |
| Array method: max | 3 elements | 554.3 | 161.1 | 3.44× faster |
| Output reuse: expm1 | 512 × 3, float64 | 11,580.1 | 3,365.4 | 3.44× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,549.0 | 1,320.0 | 3.45× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 6,243.5 | 1,811.0 | 3.45× faster |
| trace | 32 × 32 | 1,067.2 | 309.5 | 3.45× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 1,161.0 | 336.5 | 3.45× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,427.5 | 413.0 | 3.46× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,478.0 | 1,295.5 | 3.46× faster |
| Output reuse: log10 | 512 × 3, float64 | 13,679.7 | 3,956.7 | 3.46× faster |
| Array method: min | 3 elements | 560.0 | 161.7 | 3.46× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 4,843.5 | 1,397.0 | 3.47× faster |
| integer operator.positive | 1,024 elements, int64 | 649.3 | 187.0 | 3.47× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 733.5 | 211.2 | 3.47× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 4,909.5 | 1,412.0 | 3.48× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 3,761.4 | 1,081.1 | 3.48× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,205.0 | 1,208.5 | 3.48× faster |
| operator.left shift | 1,024 elements | 775.9 | 222.4 | 3.49× faster |
| Output reuse: copysign | 8 × 3, float64 | 651.3 | 186.3 | 3.50× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,614.5 | 1,316.0 | 3.51× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,594.0 | 454.5 | 3.51× faster |
| where(condition): 2d | 512 × 2 | 5,560.8 | 1,584.5 | 3.51× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,495.0 | 1,276.5 | 3.52× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,319.5 | 374.0 | 3.53× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 19,619.5 | 5,552.5 | 3.53× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 12,482.5 | 3,522.0 | 3.54× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 2,206.5 | 621.0 | 3.55× faster |
| intp | scalar 1,024 | 289.6 | 81.4 | 3.56× faster |
| intp | scalar 3 | 290.7 | 81.6 | 3.56× faster |
| hstack | 1,024 elements | 1,924.4 | 539.9 | 3.56× faster |
| Output reuse: minimum | 8 × 3, float64 | 666.1 | 186.8 | 3.57× faster |
| Output reuse: argmin | 8 × 3, float64 | 935.0 | 262.2 | 3.57× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 19,987.0 | 5,604.0 | 3.57× faster |
| stack | 3 elements | 1,851.1 | 518.7 | 3.57× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 27,717.0 | 7,762.5 | 3.57× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 858.3 | 240.3 | 3.57× faster |
| sin out | 512 elements | 4,027.5 | 1,126.5 | 3.58× faster |
| Output reuse: argmax | 8 × 3, float64 | 938.6 | 262.1 | 3.58× faster |
| Output reuse: maximum | 8 × 3, float64 | 668.8 | 186.7 | 3.58× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 11,805.0 | 3,292.5 | 3.59× faster |
| rollaxis | 16 × 64 | 641.0 | 178.6 | 3.59× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,578.5 | 1,275.0 | 3.59× faster |
| nanmax | 1,024 elements, finite/NaN | 2,908.5 | 809.4 | 3.59× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 21,927.5 | 6,094.5 | 3.60× faster |
| int64 | scalar 3 | 290.6 | 80.7 | 3.60× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 6,439.5 | 1,788.0 | 3.60× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 11,686.5 | 3,241.0 | 3.61× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 2,593.7 | 719.2 | 3.61× faster |
| rollaxis | 1 × 3 | 636.6 | 176.5 | 3.61× faster |
| trace | 1 × 3 | 1,042.5 | 289.0 | 3.61× faster |
| int64 | scalar 1,024 | 289.9 | 80.2 | 3.61× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 12,907.5 | 3,570.0 | 3.62× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 4,907.0 | 1,354.0 | 3.62× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,473.5 | 406.5 | 3.62× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,286.5 | 354.0 | 3.63× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 19,136.5 | 5,264.5 | 3.64× faster |
| Arguments: fromiter count | 512 Python integers | 10,328.3 | 2,835.4 | 3.64× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 5,001.0 | 1,370.5 | 3.65× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,594.0 | 1,257.5 | 3.65× faster |
| cross | 1,024 × 3 | 23,382.4 | 6,398.2 | 3.65× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,294.0 | 354.0 | 3.66× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,605.5 | 1,532.0 | 3.66× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,700.0 | 1,282.5 | 3.66× faster |
| logical or | 1,024 elements | 1,644.6 | 448.2 | 3.67× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,584.0 | 431.5 | 3.67× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,549.0 | 1,238.5 | 3.67× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 891.5 | 242.1 | 3.68× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 12,620.0 | 3,426.5 | 3.68× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 6,373.0 | 1,728.5 | 3.69× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,698.0 | 1,545.0 | 3.69× faster |
| Output reuse: copysign | 512 × 3, float64 | 1,925.4 | 522.0 | 3.69× faster |
| ravel multi index | 3 elements | 984.2 | 265.4 | 3.71× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,619.0 | 1,245.5 | 3.71× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,631.5 | 1,246.0 | 3.72× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,526.0 | 1,217.5 | 3.72× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 12,649.5 | 3,402.5 | 3.72× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 12,002.0 | 3,228.0 | 3.72× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,701.0 | 1,531.0 | 3.72× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,627.5 | 1,242.5 | 3.72× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,592.0 | 1,232.5 | 3.73× faster |
| Output reuse: positive | 512 × 3, float64 | 1,009.7 | 270.7 | 3.73× faster |
| 3D vector addition | indexed row, tuple as right operand | 887.1 | 237.8 | 3.73× faster |
| Arguments: index tuple | 512 × 3, float64 | 1,608.7 | 430.9 | 3.73× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 860.3 | 230.4 | 3.73× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 21,581.5 | 5,779.5 | 3.73× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 11,700.0 | 3,129.0 | 3.74× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,575.5 | 1,222.5 | 3.74× faster |
| 2D vector addition | indexed row, tuple as left operand | 861.2 | 229.9 | 3.75× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 11,992.5 | 3,193.5 | 3.76× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,200.0 | 319.5 | 3.76× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,634.5 | 1,233.0 | 3.76× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 871.3 | 231.8 | 3.76× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 11,828.0 | 3,144.5 | 3.76× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 1,523.5 | 405.0 | 3.76× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,730.0 | 1,521.5 | 3.77× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 3,409.5 | 905.3 | 3.77× faster |
| Array method: any | 3 elements | 1,241.8 | 329.5 | 3.77× faster |
| around | 1,024 elements | 1,385.1 | 367.4 | 3.77× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 19,632.0 | 5,206.0 | 3.77× faster |
| 2D vector addition | indexed row, tuple as right operand | 888.3 | 235.0 | 3.78× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 3,713.9 | 982.4 | 3.78× faster |
| 3D vector addition | indexed row, tuple as left operand | 887.4 | 234.6 | 3.78× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 721.0 | 190.5 | 3.78× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 11,785.5 | 3,110.0 | 3.79× faster |
| argwhere | 1,024 elements | 5,241.1 | 1,381.9 | 3.79× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 2,592.5 | 683.5 | 3.79× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,896.5 | 1,026.5 | 3.80× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 11,981.0 | 3,156.0 | 3.80× faster |
| in-place bitwise or | 1,024 elements | 1,179.0 | 310.5 | 3.80× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 889.2 | 233.7 | 3.80× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 839.9 | 220.6 | 3.81× faster |
| Output reuse: degrees | 512 × 3, float64 | 2,424.0 | 636.6 | 3.81× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 12,306.0 | 3,231.0 | 3.81× faster |
| Output reuse: sin | 512 × 3, float64 | 10,377.3 | 2,720.6 | 3.81× faster |
| linspace: endpoint=False | 512 samples | 4,773.3 | 1,251.2 | 3.81× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 13,610.5 | 3,563.0 | 3.82× faster |
| fromiter | 1,024 elements | 19,838.9 | 5,185.0 | 3.83× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,822.0 | 996.0 | 3.84× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,562.5 | 1,186.5 | 3.85× faster |
| Output reuse: not equal | 8 × 3, float64 | 659.5 | 171.5 | 3.85× faster |
| linspace: retstep=True | 512 samples | 5,476.8 | 1,423.9 | 3.85× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 887.0 | 230.3 | 3.85× faster |
| Output reuse: greater | 8 × 3, float64 | 648.7 | 168.3 | 3.85× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 11,492.0 | 2,977.0 | 3.86× faster |
| Output reuse: equal | 8 × 3, float64 | 653.1 | 168.7 | 3.87× faster |
| Output reuse: tan | 512 × 3, float64 | 11,015.9 | 2,844.4 | 3.87× faster |
| Output reuse: greater equal | 8 × 3, float64 | 636.6 | 164.2 | 3.88× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 878.6 | 226.2 | 3.88× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,581.0 | 1,436.5 | 3.89× faster |
| Output reuse: less | 8 × 3, float64 | 650.3 | 167.3 | 3.89× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 2,269.1 | 583.7 | 3.89× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 12,264.5 | 3,154.5 | 3.89× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,634.5 | 1,190.0 | 3.89× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 11,305.5 | 2,898.0 | 3.90× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 852.8 | 218.6 | 3.90× faster |
| bincount | 1,024 elements | 1,277.9 | 327.3 | 3.90× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 822.3 | 210.6 | 3.90× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 890.3 | 228.0 | 3.90× faster |
| Output reuse: less equal | 8 × 3, float64 | 648.3 | 166.0 | 3.91× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,053.5 | 1,546.0 | 3.92× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 11,244.5 | 2,870.5 | 3.92× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 13,709.0 | 3,497.5 | 3.92× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 4,920.0 | 1,254.5 | 3.92× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 3,778.7 | 962.7 | 3.93× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 5,080.5 | 1,293.5 | 3.93× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,126.0 | 540.0 | 3.94× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 1,093.0 | 277.5 | 3.94× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 11,211.0 | 2,845.0 | 3.94× faster |
| Arguments: index tuple | 8 × 3, float64 | 1,670.5 | 423.3 | 3.95× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,909.5 | 1,244.0 | 3.95× faster |
| outer | 1,024 elements | 12,223.7 | 3,097.2 | 3.95× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,048.0 | 1,278.5 | 3.95× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 11,069.0 | 2,800.0 | 3.95× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,363.5 | 596.0 | 3.97× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 21,088.5 | 5,317.5 | 3.97× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 855.0 | 215.3 | 3.97× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 1,270.2 | 319.7 | 3.97× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 2,042.5 | 514.0 | 3.97× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 1,273.8 | 320.4 | 3.98× faster |
| expand dims | 3 elements | 1,292.7 | 325.1 | 3.98× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,042.0 | 1,519.0 | 3.98× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 12,895.0 | 3,233.0 | 3.99× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,026.5 | 1,507.5 | 4.00× faster |
| unique: return index | 512 elements | 14,819.0 | 3,706.9 | 4.00× faster |
| round | 1,024 elements | 1,289.1 | 322.3 | 4.00× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 13,654.5 | 3,405.0 | 4.01× faster |
| Output reuse: logical not | 512 × 3, float64 | 1,496.4 | 372.8 | 4.01× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,679.5 | 418.0 | 4.02× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,988.5 | 1,241.5 | 4.02× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 3,282.5 | 816.0 | 4.02× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 13,656.0 | 3,391.0 | 4.03× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 5,432.5 | 1,346.5 | 4.03× faster |
| ones | 1,024 elements | 1,039.8 | 257.6 | 4.04× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 4,966.0 | 1,230.0 | 4.04× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 22,014.5 | 5,451.5 | 4.04× faster |
| expand dims | 1,024 elements | 1,310.9 | 324.5 | 4.04× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 12,754.5 | 3,156.0 | 4.04× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 13,124.0 | 3,246.5 | 4.04× faster |
| Array protocol: iter | 3 int64 elements | 571.9 | 141.3 | 4.05× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,381.0 | 588.0 | 4.05× faster |
| rad2deg | 1,024 elements | 1,759.3 | 434.0 | 4.05× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 11,186.0 | 2,757.0 | 4.06× faster |
| sin | 1,024 elements | 7,839.6 | 1,931.9 | 4.06× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,682.0 | 907.0 | 4.06× faster |
| linalg.norm | 1,024 elements | 1,263.3 | 311.1 | 4.06× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,306.0 | 567.5 | 4.06× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,429.0 | 597.5 | 4.07× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 5,435.5 | 1,336.5 | 4.07× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,120.5 | 1,013.0 | 4.07× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,430.5 | 351.5 | 4.07× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,515.5 | 1,600.5 | 4.07× faster |
| meshgrid | two 32-element vectors | 12,528.9 | 3,074.0 | 4.08× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,999.5 | 1,470.0 | 4.08× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,134.5 | 1,257.5 | 4.08× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 2,401.0 | 588.0 | 4.08× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,264.5 | 554.5 | 4.08× faster |
| full like | 3 elements | 869.0 | 212.7 | 4.09× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,260.5 | 553.0 | 4.09× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 21,906.5 | 5,354.5 | 4.09× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 19,945.0 | 4,870.0 | 4.10× faster |
| Arguments: searchsorted right | 8 elements | 998.0 | 243.5 | 4.10× faster |
| 2D vector addition | existing row, tuple as right operand | 701.7 | 171.2 | 4.10× faster |
| Output reuse: argmin | 512 × 3, float64 | 4,083.1 | 996.1 | 4.10× faster |
| degrees | 1,024 elements | 1,756.4 | 428.1 | 4.10× faster |
| tan | 1,024 elements | 8,292.4 | 2,020.3 | 4.10× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,026.5 | 979.5 | 4.11× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 12,914.5 | 3,139.0 | 4.11× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,476.5 | 358.5 | 4.12× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,230.5 | 540.0 | 4.13× faster |
| clip | 1,024 elements | 2,395.4 | 579.9 | 4.13× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,303.0 | 557.5 | 4.13× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,485.5 | 601.0 | 4.14× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,191.5 | 1,254.5 | 4.14× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 22,012.0 | 5,305.5 | 4.15× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,380.0 | 332.5 | 4.15× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,421.5 | 582.5 | 4.16× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 21,753.5 | 5,231.5 | 4.16× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 7,552.5 | 1,815.0 | 4.16× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 23,013.0 | 5,516.0 | 4.17× faster |
| eye | 32 × 32 | 4,104.5 | 983.1 | 4.18× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 21,947.0 | 5,256.5 | 4.18× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,378.0 | 330.0 | 4.18× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,429.5 | 342.0 | 4.18× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,324.5 | 555.0 | 4.19× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 4,191.5 | 1,000.0 | 4.19× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,316.0 | 552.5 | 4.19× faster |
| Arguments: full like shape | 8 × 3, float64 | 1,210.7 | 288.8 | 4.19× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,623.5 | 864.0 | 4.19× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,341.0 | 557.5 | 4.20× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 22,592.5 | 5,360.0 | 4.22× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,523.5 | 598.0 | 4.22× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 2,225.0 | 526.5 | 4.23× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,840.0 | 1,618.0 | 4.23× faster |
| full | 3 elements | 713.5 | 168.6 | 4.23× faster |
| amax | 1,024 elements | 1,484.6 | 350.8 | 4.23× faster |
| identity | 2 × 2 | 3,769.6 | 890.1 | 4.24× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,511.0 | 591.5 | 4.25× faster |
| Arguments: ones like shape | 8 × 3, float64 | 1,203.2 | 283.1 | 4.25× faster |
| positive | 1,024 elements | 828.4 | 194.6 | 4.26× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,441.0 | 338.5 | 4.26× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 7,449.0 | 1,749.0 | 4.26× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,301.5 | 540.0 | 4.26× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,347.0 | 549.5 | 4.27× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,280.5 | 299.5 | 4.28× faster |
| Arguments: index memoryview | 512 × 3, float64 | 7,443.7 | 1,740.7 | 4.28× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,303.0 | 537.0 | 4.29× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,033.0 | 1,173.0 | 4.29× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,403.0 | 560.0 | 4.29× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,414.5 | 329.5 | 4.29× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,254.0 | 525.0 | 4.29× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,165.5 | 504.0 | 4.30× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,156.5 | 501.5 | 4.30× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 9,697.9 | 2,253.1 | 4.30× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,268.5 | 527.0 | 4.30× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 6,805.5 | 1,580.5 | 4.31× faster |
| 2D vector subtraction | existing row, tuple as right operand | 688.1 | 159.8 | 4.31× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,060.0 | 1,174.5 | 4.31× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,418.0 | 329.0 | 4.31× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,172.5 | 504.0 | 4.31× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 4,293.5 | 996.0 | 4.31× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,091.0 | 252.5 | 4.32× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,367.5 | 547.0 | 4.33× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,656.0 | 844.0 | 4.33× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,346.0 | 541.5 | 4.33× faster |
| broadcast shapes | 1,024 elements | 1,194.2 | 275.6 | 4.33× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,438.0 | 562.0 | 4.34× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 1,229.2 | 283.3 | 4.34× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,248.5 | 518.0 | 4.34× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,415.5 | 326.0 | 4.34× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 2,415.8 | 556.2 | 4.34× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 3,002.1 | 691.1 | 4.34× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,568.5 | 1,280.5 | 4.35× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,675.0 | 614.5 | 4.35× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,291.0 | 526.0 | 4.36× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,118.0 | 256.5 | 4.36× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,482.5 | 340.0 | 4.36× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,386.5 | 547.0 | 4.36× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,427.0 | 555.5 | 4.37× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,869.0 | 885.0 | 4.37× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,244.0 | 284.5 | 4.37× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,408.0 | 322.0 | 4.37× faster |
| broadcast shapes | 3 elements | 1,207.2 | 275.8 | 4.38× faster |
| 3D vector addition | existing row, tuple as right operand | 753.6 | 171.7 | 4.39× faster |
| amin | 1,024 elements | 1,524.3 | 347.1 | 4.39× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,396.5 | 545.5 | 4.39× faster |
| Output reuse: right shift | 8 × 3, int64 | 750.9 | 170.9 | 4.39× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,461.5 | 559.5 | 4.40× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,274.5 | 289.5 | 4.40× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,490.5 | 565.5 | 4.40× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,434.0 | 325.5 | 4.41× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 6,860.0 | 1,556.0 | 4.41× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 6,116.5 | 1,385.0 | 4.42× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 715.7 | 161.9 | 4.42× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,154.0 | 260.5 | 4.43× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 5,553.7 | 1,252.4 | 4.43× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 6,850.0 | 1,544.0 | 4.44× faster |
| integer pow | 1,024 elements, int64 | 2,379.0 | 536.2 | 4.44× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,543.5 | 572.5 | 4.44× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,519.5 | 1,016.0 | 4.45× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,407.0 | 540.5 | 4.45× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 5,448.0 | 1,222.5 | 4.46× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,590.5 | 1,029.5 | 4.46× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,137.5 | 255.0 | 4.46× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 2,297.5 | 515.0 | 4.46× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,473.5 | 553.5 | 4.47× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,761.6 | 394.0 | 4.47× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,629.5 | 588.0 | 4.47× faster |
| in-place bitwise and | 1,024 elements | 1,149.5 | 257.0 | 4.47× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,284.5 | 510.5 | 4.48× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 5,579.0 | 1,246.5 | 4.48× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 743.6 | 166.1 | 4.48× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,744.0 | 836.0 | 4.48× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,452.0 | 324.0 | 4.48× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,382.0 | 531.5 | 4.48× faster |
| integer power | 1,024 elements, int64 | 2,378.1 | 530.4 | 4.48× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,512.5 | 559.5 | 4.49× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 5,340.0 | 1,189.0 | 4.49× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 751.1 | 167.2 | 4.49× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,538.5 | 1,232.5 | 4.49× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 4,354.0 | 966.5 | 4.50× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,097.5 | 243.5 | 4.51× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,183.5 | 262.5 | 4.51× faster |
| in-place bitwise xor | 1,024 elements | 1,165.0 | 258.0 | 4.52× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,378.5 | 526.5 | 4.52× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,464.5 | 545.5 | 4.52× faster |
| interp | 1,024 elements | 7,354.5 | 1,627.6 | 4.52× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 746.2 | 164.9 | 4.53× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 3,495.9 | 772.2 | 4.53× faster |
| Output reuse: remainder | 512 × 3, float64 | 12,168.6 | 2,685.8 | 4.53× faster |
| vecdot | 3 elements | 696.6 | 153.7 | 4.53× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,416.5 | 533.0 | 4.53× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,133.5 | 250.0 | 4.53× faster |
| linalg.det | 32 × 32 | 9,598.8 | 2,116.3 | 4.54× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,325.0 | 512.5 | 4.54× faster |
| repeat | 3 elements | 887.5 | 195.4 | 4.54× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,653.5 | 584.0 | 4.54× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,541.0 | 559.0 | 4.55× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 5,485.0 | 1,206.0 | 4.55× faster |
| where | 3 elements | 813.8 | 178.9 | 4.55× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,418.0 | 531.5 | 4.55× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,312.0 | 508.0 | 4.55× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 2,308.0 | 507.0 | 4.55× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,124.0 | 466.5 | 4.55× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,125.0 | 247.0 | 4.55× faster |
| Output reuse: std | 512 × 3, float64 | 30,193.1 | 6,625.4 | 4.56× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 3,443.4 | 755.1 | 4.56× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,469.0 | 541.0 | 4.56× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,270.5 | 278.0 | 4.57× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 2,927.8 | 640.5 | 4.57× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,711.5 | 811.5 | 4.57× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,552.5 | 558.0 | 4.57× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 5,573.0 | 1,216.5 | 4.58× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 866.0 | 189.0 | 4.58× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,208.5 | 263.5 | 4.59× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,359.5 | 514.0 | 4.59× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,463.0 | 318.5 | 4.59× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 2,907.0 | 632.5 | 4.60× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,546.5 | 554.0 | 4.60× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,234.5 | 485.5 | 4.60× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 5,279.0 | 1,143.0 | 4.62× faster |
| determinant | 32 × 32 | 9,618.6 | 2,081.9 | 4.62× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,157.5 | 250.5 | 4.62× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 948.0 | 205.0 | 4.62× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 1,155.0 | 249.5 | 4.63× faster |
| integer operator.power | 1,024 elements, int64 | 2,439.2 | 526.9 | 4.63× faster |
| sinh | 1,024 elements | 13,925.8 | 3,007.5 | 4.63× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,438.0 | 526.5 | 4.63× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,918.1 | 413.9 | 4.63× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 5,969.5 | 1,286.0 | 4.64× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 750.5 | 161.6 | 4.64× faster |
| Output reuse: left shift | 8 × 3, int64 | 766.2 | 164.8 | 4.65× faster |
| fabs | 1,024 elements | 1,778.9 | 382.4 | 4.65× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,369.0 | 509.0 | 4.65× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,336.5 | 502.0 | 4.65× faster |
| 3D vector subtraction | existing row, tuple as right operand | 743.0 | 159.5 | 4.66× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,329.5 | 500.0 | 4.66× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 941.4 | 201.9 | 4.66× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 684.2 | 145.9 | 4.69× faster |
| integer operator.matmul | 3 elements, int64 | 774.1 | 164.7 | 4.70× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,284.0 | 485.5 | 4.70× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,517.5 | 535.0 | 4.71× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,921.4 | 408.3 | 4.71× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 5,780.0 | 1,227.5 | 4.71× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 5,309.0 | 1,126.5 | 4.71× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,400.5 | 508.5 | 4.72× faster |
| 2D vector addition | existing row, tuple as left operand | 703.6 | 149.0 | 4.72× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,553.0 | 540.5 | 4.72× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,497.0 | 528.5 | 4.72× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 26,175.0 | 5,538.5 | 4.73× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,152.5 | 243.5 | 4.73× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 694.8 | 146.7 | 4.74× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 6,467.0 | 1,363.5 | 4.74× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,568.5 | 541.5 | 4.74× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 2,247.5 | 473.5 | 4.75× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 5,729.5 | 1,207.0 | 4.75× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 5,577.5 | 1,174.5 | 4.75× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,525.0 | 531.5 | 4.75× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 5,343.0 | 1,123.0 | 4.76× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 26,324.0 | 5,528.5 | 4.76× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,361.0 | 495.5 | 4.76× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,771.5 | 1,000.5 | 4.77× faster |
| matmul | 3 elements | 782.1 | 163.8 | 4.77× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 709.1 | 148.5 | 4.78× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,391.0 | 500.5 | 4.78× faster |
| Arguments: diff order axis | 8 × 3, float64 | 3,939.3 | 824.6 | 4.78× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 1,123.5 | 235.0 | 4.78× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 5,520.0 | 1,154.5 | 4.78× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 990.5 | 207.0 | 4.79× faster |
| count nonzero | 1,024 elements | 783.4 | 163.5 | 4.79× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 3,453.6 | 720.5 | 4.79× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 2,476.5 | 516.0 | 4.80× faster |
| Arguments: std dtype | 512 × 3, float64 | 30,624.2 | 6,375.7 | 4.80× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 1,182.5 | 246.0 | 4.81× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,560.5 | 532.5 | 4.81× faster |
| broadcast to | 1,024 elements | 2,225.0 | 462.3 | 4.81× faster |
| Output reuse: logical xor | 512 × 3, float64 | 2,011.2 | 417.7 | 4.81× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 1,172.5 | 243.5 | 4.82× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,423.0 | 503.0 | 4.82× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,513.0 | 520.5 | 4.83× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 5,636.5 | 1,166.5 | 4.83× faster |
| prod | 1,024 elements | 2,370.3 | 490.2 | 4.84× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 909.5 | 188.0 | 4.84× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 5,678.5 | 1,173.0 | 4.84× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,244.5 | 463.5 | 4.84× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,458.0 | 507.5 | 4.84× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,583.0 | 533.0 | 4.85× faster |
| ravel multi index | 1,024 elements | 6,164.2 | 1,271.5 | 4.85× faster |
| 3D vector addition | existing row, tuple as left operand | 738.8 | 152.2 | 4.85× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,451.5 | 505.0 | 4.85× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 4,199.5 | 865.0 | 4.85× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 10,222.7 | 2,098.5 | 4.87× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 682.9 | 140.1 | 4.87× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,499.5 | 512.5 | 4.88× faster |
| Arguments: std ddof | 512 × 3, float64 | 30,412.3 | 6,232.4 | 4.88× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,061.0 | 1,037.0 | 4.88× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 983.5 | 201.5 | 4.88× faster |
| repeat | 1,024 elements | 2,886.8 | 591.0 | 4.88× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,579.0 | 527.5 | 4.89× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,613.5 | 534.5 | 4.89× faster |
| interp.unordered | 1,024 elements | 62,029.5 | 12,655.6 | 4.90× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 5,385.0 | 1,098.0 | 4.90× faster |
| Arguments: std correction | 512 × 3, float64 | 30,466.5 | 6,199.9 | 4.91× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 5,045.5 | 1,026.5 | 4.92× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 5,291.5 | 1,073.5 | 4.93× faster |
| ones like | 1,024 elements | 1,452.9 | 294.7 | 4.93× faster |
| 2D vector subtraction | existing row, tuple as left operand | 721.9 | 146.2 | 4.94× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,457.5 | 295.0 | 4.94× faster |
| 3D vector subtraction | existing row, tuple as left operand | 732.6 | 148.2 | 4.94× faster |
| Output reuse: stack | 512 × 3, float64 | 7,213.2 | 1,459.1 | 4.94× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 942.5 | 190.5 | 4.95× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,431.5 | 491.0 | 4.95× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,428.0 | 490.0 | 4.96× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 3,492.7 | 703.6 | 4.96× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,617.5 | 526.5 | 4.97× faster |
| Output reuse: var | 512 × 3, float64 | 29,250.1 | 5,883.0 | 4.97× faster |
| Array method: any | 1,024 elements | 1,576.4 | 316.8 | 4.98× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 4,922.0 | 988.5 | 4.98× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,515.5 | 505.0 | 4.98× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 13,517.3 | 2,713.0 | 4.98× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,544.0 | 510.0 | 4.99× faster |
| broadcast to | 3 elements | 2,309.7 | 462.2 | 5.00× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,449.5 | 490.0 | 5.00× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,375.0 | 473.5 | 5.02× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,572.5 | 512.5 | 5.02× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,383.5 | 474.5 | 5.02× faster |
| arctan2 | 1,024 elements | 16,673.3 | 3,318.5 | 5.02× faster |
| Output reuse: cumprod | 512 × 3, float64 | 8,672.6 | 1,723.5 | 5.03× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 713.6 | 141.6 | 5.04× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 27,133.0 | 5,373.5 | 5.05× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 30,306.0 | 5,996.5 | 5.05× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,285.0 | 1,045.0 | 5.06× faster |
| identity | 32 × 32 | 2,251.4 | 444.9 | 5.06× faster |
| cos | 1,024 elements | 10,519.3 | 2,075.8 | 5.07× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,500.0 | 295.5 | 5.08× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,504.0 | 491.5 | 5.09× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 2,220.5 | 435.5 | 5.10× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 756.9 | 148.3 | 5.10× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,432.5 | 476.0 | 5.11× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 27,553.0 | 5,391.0 | 5.11× faster |
| Array protocol: repr | 1,024 int64 elements | 30,123.5 | 5,890.2 | 5.11× faster |
| nonzero | 1,024 elements | 2,934.3 | 573.5 | 5.12× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,463.0 | 481.0 | 5.12× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 6,470.0 | 1,263.5 | 5.12× faster |
| Output reuse: cos | 512 × 3, float64 | 15,156.8 | 2,959.3 | 5.12× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 30,899.5 | 6,032.5 | 5.12× faster |
| array split | 1,024 elements | 5,922.3 | 1,153.7 | 5.13× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,666.0 | 908.5 | 5.14× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,998.0 | 1,167.5 | 5.14× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,850.1 | 553.7 | 5.15× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 4,263.0 | 827.5 | 5.15× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,003.5 | 1,165.0 | 5.15× faster |
| Output reuse: sum | 512 × 3, float64 | 9,334.2 | 1,811.1 | 5.15× faster |
| Arguments: array split axis | 8 × 3, float64 | 5,510.4 | 1,069.1 | 5.15× faster |
| Arguments: array split axis | 512 × 3, float64 | 5,469.4 | 1,058.5 | 5.17× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,299.5 | 444.5 | 5.17× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 5,478.5 | 1,059.0 | 5.17× faster |
| searchsorted | 3 elements | 873.5 | 168.2 | 5.19× faster |
| Arguments: var correction | 512 × 3, float64 | 29,263.6 | 5,622.8 | 5.20× faster |
| Arguments: var ddof | 512 × 3, float64 | 29,350.4 | 5,634.1 | 5.21× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,496.5 | 479.0 | 5.21× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,504.5 | 480.5 | 5.21× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,481.5 | 476.0 | 5.21× faster |
| outer | 3 elements | 1,822.4 | 349.4 | 5.22× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,464.5 | 472.0 | 5.22× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,715.5 | 902.0 | 5.23× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 4,331.5 | 828.5 | 5.23× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,536.0 | 485.0 | 5.23× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 5,482.5 | 1,048.5 | 5.23× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,472.0 | 472.5 | 5.23× faster |
| flatnonzero | 1,024 elements | 3,645.4 | 694.7 | 5.25× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 1,297.9 | 247.0 | 5.25× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 2,503.5 | 476.0 | 5.26× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 4,413.0 | 838.5 | 5.26× faster |
| split | 1,024 elements | 6,596.4 | 1,252.2 | 5.27× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,351.5 | 445.5 | 5.28× faster |
| Arguments: var dtype | 512 × 3, float64 | 29,501.9 | 5,578.7 | 5.29× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,574.0 | 486.5 | 5.29× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,440.0 | 458.5 | 5.32× faster |
| Arguments: prod dtype | 8 × 3, float64 | 2,293.9 | 430.5 | 5.33× faster |
| array | 1,024 elements | 29,998.3 | 5,624.5 | 5.33× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,964.0 | 1,117.5 | 5.34× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,593.0 | 860.0 | 5.34× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,486.5 | 465.0 | 5.35× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 41,216.5 | 7,704.5 | 5.35× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 4,850.0 | 904.5 | 5.36× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 5,975.5 | 1,114.0 | 5.36× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,351.0 | 437.0 | 5.38× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,454.5 | 455.5 | 5.39× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,383.5 | 442.0 | 5.39× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,471.5 | 457.0 | 5.41× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,663.5 | 861.5 | 5.41× faster |
| Array method: mean | 1,024 elements | 2,373.6 | 438.4 | 5.41× faster |
| around | 3 elements | 961.7 | 177.6 | 5.41× faster |
| Array method: sum | 3 elements | 551.5 | 101.7 | 5.42× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,501.5 | 461.0 | 5.43× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 9,683.1 | 1,783.8 | 5.43× faster |
| split | 3 elements | 5,729.3 | 1,054.4 | 5.43× faster |
| meshgrid | two 3-element vectors | 11,330.4 | 2,071.9 | 5.47× faster |
| in-place bitwise or | 3 elements | 851.0 | 155.5 | 5.47× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,371.0 | 433.0 | 5.48× faster |
| sum function: out | 8 × 4 × 3, float64 | 2,728.1 | 498.0 | 5.48× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,438.5 | 445.0 | 5.48× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,758.5 | 868.0 | 5.48× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,511.5 | 455.5 | 5.51× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,451.5 | 444.0 | 5.52× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,306.0 | 417.5 | 5.52× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,445.5 | 441.0 | 5.55× faster |
| array split | 3 elements | 5,173.5 | 930.9 | 5.56× faster |
| zeros like: dtype=bool | 8 elements | 1,146.9 | 206.3 | 5.56× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,481.0 | 446.0 | 5.56× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 5,646.3 | 1,010.7 | 5.59× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,106.5 | 906.0 | 5.64× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,380.0 | 421.5 | 5.65× faster |
| Arguments: interp period | 8 elements | 9,274.3 | 1,642.0 | 5.65× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,490.5 | 440.0 | 5.66× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,670.5 | 825.0 | 5.66× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 40,739.5 | 7,193.0 | 5.66× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,467.5 | 435.5 | 5.67× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 4,105.1 | 724.2 | 5.67× faster |
| argsort | 3 elements, non-monotonic | 1,158.6 | 204.2 | 5.67× faster |
| Output reuse: argmax | 512 × 3, float64 | 4,962.3 | 873.3 | 5.68× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,310.5 | 406.0 | 5.69× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,488.0 | 437.0 | 5.69× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 4,916.5 | 863.5 | 5.69× faster |
| Output reuse: vecdot | 512 × 3, float64 | 4,750.9 | 833.5 | 5.70× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,282.5 | 399.5 | 5.71× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 4,883.5 | 850.0 | 5.75× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,358.5 | 409.5 | 5.76× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 6,265.5 | 1,086.5 | 5.77× faster |
| Output reuse: fabs | 512 × 3, float64 | 2,422.1 | 420.0 | 5.77× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 4,897.0 | 849.0 | 5.77× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 4,332.0 | 750.5 | 5.77× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,334.5 | 403.5 | 5.79× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,395.5 | 411.0 | 5.83× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,182.0 | 884.5 | 5.86× faster |
| argmax | 3 elements | 894.3 | 152.5 | 5.86× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 6,249.0 | 1,065.5 | 5.86× faster |
| operator.matmul | 3 elements | 774.1 | 131.8 | 5.87× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,378.0 | 404.5 | 5.88× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,364.5 | 401.0 | 5.90× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,420.0 | 409.5 | 5.91× faster |
| in-place bitwise xor | 3 elements | 869.0 | 147.0 | 5.91× faster |
| interp.periodic | 3 elements | 8,886.4 | 1,500.2 | 5.92× faster |
| argmin | 3 elements | 892.0 | 150.4 | 5.93× faster |
| in-place bitwise and | 3 elements | 865.5 | 145.5 | 5.95× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 3,266.7 | 545.6 | 5.99× faster |
| Output reuse: sinh | 512 × 3, float64 | 21,091.3 | 3,520.6 | 5.99× faster |
| zeros like: dtype=int | 8 elements | 1,145.7 | 190.0 | 6.03× faster |
| Output reuse: round | 8 × 3, float64 | 962.8 | 159.6 | 6.03× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,315.0 | 383.5 | 6.04× faster |
| Arguments: prod dtype | 512 × 3, float64 | 9,505.4 | 1,574.1 | 6.04× faster |
| zeros like: dtype=float | 8 elements | 1,132.6 | 187.5 | 6.04× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,309.5 | 382.0 | 6.05× faster |
| in-place right shift | 3 elements | 901.0 | 149.0 | 6.05× faster |
| in-place left shift | 3 elements | 908.0 | 150.0 | 6.05× faster |
| hstack | 3 elements | 1,229.2 | 202.2 | 6.08× faster |
| zeros like: dtype=bool | 512 elements | 1,230.6 | 202.4 | 6.08× faster |
| Array method: all | 3 elements | 1,041.4 | 171.0 | 6.09× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 4,959.5 | 811.5 | 6.11× faster |
| isclose | 1,024 elements | 17,243.9 | 2,808.2 | 6.14× faster |
| Array method: mean | 3 elements | 1,933.1 | 312.6 | 6.18× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 2,722.7 | 438.9 | 6.20× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 18,343.2 | 2,950.3 | 6.22× faster |
| Output reuse: cumsum | 512 × 3, float64 | 8,495.9 | 1,365.0 | 6.22× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 3,720.5 | 597.5 | 6.23× faster |
| std | 1,024 elements | 10,676.4 | 1,711.9 | 6.24× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 6,898.0 | 1,104.5 | 6.25× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 2,972.0 | 474.2 | 6.27× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 2,557.5 | 407.5 | 6.28× faster |
| zeros like: dtype=float | 512 elements | 1,388.9 | 221.2 | 6.28× faster |
| sum | 1,024 elements | 1,593.5 | 253.2 | 6.29× faster |
| sort | 1,024 elements, non-monotonic, repeated | 20,196.1 | 3,204.7 | 6.30× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,421.5 | 384.0 | 6.31× faster |
| 2D vector cross product | pre-existing rows | 451.1 | 71.5 | 6.31× faster |
| zeros like: dtype=int | 512 elements | 1,400.5 | 220.9 | 6.34× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 4,968.5 | 782.0 | 6.35× faster |
| mod | 1,024 elements | 8,464.9 | 1,331.7 | 6.36× faster |
| Output reuse: nansum | 512 × 3, float64 | 13,192.8 | 2,069.6 | 6.37× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 2,804.1 | 439.2 | 6.38× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 8,446.5 | 1,322.0 | 6.39× faster |
| inner | 3 elements | 754.2 | 118.0 | 6.39× faster |
| Output reuse: mean | 512 × 3, float64 | 11,669.5 | 1,822.5 | 6.40× faster |
| Output reuse: take | 512 × 3, float64 | 3,610.0 | 562.9 | 6.41× faster |
| ones like | 3 elements | 1,048.9 | 163.2 | 6.43× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 8,657.5 | 1,347.0 | 6.43× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 67,576.8 | 10,480.3 | 6.45× faster |
| in-place mod | 3 elements | 922.5 | 143.0 | 6.45× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 8,671.0 | 1,339.5 | 6.47× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 6,274.9 | 968.8 | 6.48× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 68,347.5 | 10,549.6 | 6.48× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 6,975.5 | 1,069.5 | 6.52× faster |
| Output reuse: ptp | 512 × 3, float64 | 37,017.1 | 5,664.0 | 6.54× faster |
| Arguments: clip aliases | 8 × 3, float64 | 2,286.5 | 349.6 | 6.54× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 8,473.5 | 1,294.0 | 6.55× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 8,432.0 | 1,286.5 | 6.55× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 8,562.5 | 1,305.5 | 6.56× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 3,861.0 | 588.5 | 6.56× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 8,537.5 | 1,300.5 | 6.56× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 6,809.5 | 1,036.0 | 6.57× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 3,922.0 | 594.5 | 6.60× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 8,566.0 | 1,297.5 | 6.60× faster |
| ptp | 3 elements | 2,019.0 | 304.5 | 6.63× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 5,468.8 | 823.0 | 6.64× faster |
| remainder | 1,024 elements | 8,295.7 | 1,240.8 | 6.69× faster |
| tile | 1,024 elements | 2,936.7 | 435.7 | 6.74× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 7,799.0 | 1,148.0 | 6.79× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 7,866.0 | 1,152.0 | 6.83× faster |
| round | 3 elements | 913.6 | 133.5 | 6.84× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 4,338.6 | 628.6 | 6.90× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,986.0 | 432.0 | 6.91× faster |
| Arguments: sort descending | 8 × 3, float64 | 2,751.1 | 397.5 | 6.92× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 2,240.5 | 323.0 | 6.94× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,504.5 | 359.5 | 6.97× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 61,635.3 | 8,743.7 | 7.05× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 11,220.5 | 1,588.0 | 7.07× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 2,561.5 | 360.0 | 7.12× faster |
| Output reuse: sum | 8 × 3, float64 | 1,914.7 | 267.3 | 7.16× faster |
| unique: return index, return counts, return inverse | 512 elements | 32,843.1 | 4,584.4 | 7.16× faster |
| Arguments: unique options | 512 elements | 32,426.2 | 4,505.3 | 7.20× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 17,666.5 | 2,450.5 | 7.21× faster |
| ones | 3 elements | 774.5 | 107.1 | 7.23× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,480.4 | 204.4 | 7.24× faster |
| zeros like | 1,024 elements | 1,302.8 | 179.7 | 7.25× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,943.0 | 267.6 | 7.26× faster |
| allclose | 1,024 elements | 19,045.5 | 2,607.4 | 7.30× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 62,955.6 | 8,614.5 | 7.31× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,407.5 | 329.0 | 7.32× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 27,987.4 | 3,818.7 | 7.33× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 3,033.0 | 411.5 | 7.37× faster |
| Output reuse: amin | 512 × 3, float64 | 19,000.2 | 2,569.3 | 7.40× faster |
| isneginf | 3 elements | 1,257.4 | 170.0 | 7.40× faster |
| linspace | 1,024 elements | 5,592.8 | 753.8 | 7.42× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,567.0 | 345.0 | 7.44× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 3,021.5 | 406.0 | 7.44× faster |
| Output reuse: logical xor | 8 × 3, float64 | 1,582.7 | 212.1 | 7.46× faster |
| indices | 2 × 2 | 2,331.6 | 312.4 | 7.46× faster |
| Output reuse: logical and | 512 × 3, float64 | 3,533.3 | 470.3 | 7.51× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 4,515.1 | 598.4 | 7.55× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,422.5 | 320.5 | 7.56× faster |
| Output reuse: logical and | 8 × 3, float64 | 1,633.3 | 215.8 | 7.57× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,358.0 | 311.0 | 7.58× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,425.0 | 319.5 | 7.59× faster |
| mean method: out | 8 × 4 × 3, float64 | 4,437.0 | 583.0 | 7.61× faster |
| random.uniform | 3 elements | 1,673.0 | 218.8 | 7.65× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,875.6 | 244.8 | 7.66× faster |
| cumsum | 3 elements | 1,424.5 | 184.8 | 7.71× faster |
| Output reuse: prod | 8 × 3, float64 | 1,855.0 | 239.8 | 7.74× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 7,890.5 | 1,011.0 | 7.80× faster |
| Output reuse: take | 8 × 3, float64 | 1,596.2 | 204.1 | 7.82× faster |
| Output reuse: all | 8 × 3, float64 | 1,888.8 | 241.3 | 7.83× faster |
| diagflat | 32 elements | 4,096.4 | 522.6 | 7.84× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 15,588.5 | 1,983.0 | 7.86× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,426.0 | 308.0 | 7.88× faster |
| nansum | 1,024 elements, finite/NaN | 6,940.1 | 879.5 | 7.89× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,289.0 | 287.5 | 7.96× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 21,613.5 | 2,713.5 | 7.97× faster |
| mean | 1,024 elements | 2,574.5 | 322.8 | 7.98× faster |
| clip | 3 elements | 1,788.6 | 224.1 | 7.98× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,394.5 | 299.5 | 7.99× faster |
| Output reuse: amax | 8 × 3, float64 | 2,108.4 | 262.0 | 8.05× faster |
| 3D vector dot product | pre-existing rows | 555.8 | 69.0 | 8.06× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,327.5 | 288.5 | 8.07× faster |
| 2D vector dot product | pre-existing rows | 554.7 | 68.7 | 8.07× faster |
| dot | 3 elements | 557.3 | 68.6 | 8.12× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,407.0 | 296.0 | 8.13× faster |
| Output reuse: amax | 512 × 3, float64 | 19,042.0 | 2,330.7 | 8.17× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 4,607.2 | 563.7 | 8.17× faster |
| operator.divmod | 1,024 elements | 10,181.7 | 1,240.2 | 8.21× faster |
| Output reuse: logical or | 8 × 3, float64 | 1,576.8 | 191.9 | 8.22× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 15,308.5 | 1,856.0 | 8.25× faster |
| zeros like | 3 elements | 971.2 | 117.4 | 8.27× faster |
| Output reuse: amin | 8 × 3, float64 | 2,180.7 | 263.6 | 8.27× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 4,871.6 | 586.1 | 8.31× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,557.0 | 305.5 | 8.37× faster |
| integer divmod | 1,024 elements, int64 | 10,123.5 | 1,208.8 | 8.37× faster |
| any | 3 elements | 1,761.1 | 209.2 | 8.42× faster |
| diagflat | 3 elements | 3,662.5 | 433.8 | 8.44× faster |
| unique: return index | 8 elements | 4,793.0 | 565.3 | 8.48× faster |
| prod | 3 elements | 1,295.0 | 151.9 | 8.53× faster |
| Output reuse: isneginf | 8 × 3, float64 | 1,259.7 | 147.4 | 8.55× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,425.5 | 282.0 | 8.60× faster |
| Output reuse: any | 8 × 3, float64 | 2,002.4 | 232.4 | 8.62× faster |
| determinant | 3 × 3 | 2,306.3 | 265.2 | 8.70× faster |
| linalg.det | 3 × 3 | 2,298.3 | 264.2 | 8.70× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,404.0 | 272.0 | 8.84× faster |
| Arguments: index memoryview | 8 × 3, float64 | 1,690.3 | 190.4 | 8.88× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 8,709.9 | 974.2 | 8.94× faster |
| isposinf | 3 elements | 1,529.5 | 170.8 | 8.95× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 27,802.5 | 3,098.0 | 8.97× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 27,075.8 | 2,987.1 | 9.06× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 5,070.9 | 557.3 | 9.10× faster |
| mean function: out | 8 × 4 × 3, float64 | 4,960.8 | 543.0 | 9.14× faster |
| linspace: dtype=int64 | 8 samples | 6,115.6 | 659.8 | 9.27× faster |
| 3D vector squared length | pre-existing rows | 597.9 | 63.8 | 9.37× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 20,951.1 | 2,229.6 | 9.40× faster |
| unique with inverse indices | 512 elements, int64, reversed | 30,202.0 | 3,209.0 | 9.41× faster |
| 2D vector squared length | pre-existing rows | 598.3 | 63.5 | 9.42× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 20,399.9 | 2,154.4 | 9.47× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 20,325.4 | 2,145.3 | 9.47× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 28,316.0 | 2,985.5 | 9.48× faster |
| squared length | 3 elements | 615.2 | 64.6 | 9.52× faster |
| Output reuse: nanmin | 512 × 3, float64 | 20,051.4 | 2,086.5 | 9.61× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 5,025.5 | 522.9 | 9.61× faster |
| cumprod | 3 elements | 1,341.5 | 139.3 | 9.63× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,949.3 | 200.9 | 9.70× faster |
| Output reuse: all | 512 × 3, float64 | 8,620.6 | 887.0 | 9.72× faster |
| linspace: dtype=float64 | 8 samples | 5,213.6 | 536.0 | 9.73× faster |
| linspace: dtype=bool | 8 samples | 5,730.0 | 583.3 | 9.82× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 5,851.2 | 591.3 | 9.90× faster |
| any | 1,024 elements | 2,104.4 | 208.7 | 10.08× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,840.4 | 181.4 | 10.15× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 9,210.8 | 900.7 | 10.23× faster |
| Output reuse: nanmax | 512 × 3, float64 | 20,067.3 | 1,942.8 | 10.33× faster |
| Output reuse: prod | 512 × 3, float64 | 9,107.6 | 869.2 | 10.48× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,587.8 | 151.0 | 10.52× faster |
| linspace: endpoint=False | 8 samples | 4,049.9 | 381.6 | 10.61× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 2,078.9 | 193.5 | 10.74× faster |
| vector norm: ord=3, axis=0 | 8 elements | 3,868.6 | 356.1 | 10.86× faster |
| Output reuse: nanmin | 8 × 3, float64 | 2,976.6 | 266.7 | 11.16× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 3,915.4 | 346.4 | 11.30× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 15,237.0 | 1,338.0 | 11.39× faster |
| sum | 3 elements | 1,290.9 | 113.0 | 11.42× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 15,292.5 | 1,325.5 | 11.54× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 6,386.0 | 552.1 | 11.57× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 12,707.0 | 1,098.5 | 11.57× faster |
| linspace: retstep=True | 8 samples | 4,752.5 | 410.5 | 11.58× faster |
| Output reuse: nanmax | 8 × 3, float64 | 3,097.6 | 267.5 | 11.58× faster |
| amax | 3 elements | 1,270.3 | 108.2 | 11.74× faster |
| amin | 3 elements | 1,275.0 | 108.4 | 11.76× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 3,134.7 | 262.1 | 11.96× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 12,613.0 | 1,049.0 | 12.02× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 12,738.0 | 1,047.0 | 12.17× faster |
| random.seed | seed value | 1,379.9 | 112.6 | 12.25× faster |
| mean | 3 elements | 2,231.8 | 182.0 | 12.26× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 12,595.5 | 1,023.0 | 12.31× faster |
| nansum | 3 elements, finite/NaN | 3,556.5 | 288.8 | 12.31× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 272,459.8 | 21,834.1 | 12.48× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 13,331.0 | 1,063.5 | 12.54× faster |
| integer mod | 1,024 elements, int64 | 8,472.5 | 673.1 | 12.59× faster |
| integer remainder | 1,024 elements, int64 | 8,391.4 | 666.0 | 12.60× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 13,475.0 | 1,063.5 | 12.67× faster |
| vector norm: ord=1, axis=0 | 8 elements | 2,279.6 | 179.0 | 12.74× faster |
| tile | 3 elements | 2,465.3 | 192.8 | 12.79× faster |
| integer operator.remainder | 1,024 elements, int64 | 8,455.7 | 659.9 | 12.81× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 60,648.5 | 4,644.7 | 13.06× faster |
| unique with inverse indices | 512 elements, float64, reversed | 29,284.5 | 2,232.5 | 13.12× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 60,709.2 | 4,625.0 | 13.13× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 26,947.5 | 2,029.0 | 13.28× faster |
| roll | 1,024 elements | 6,535.4 | 491.7 | 13.29× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 13,491.5 | 1,011.5 | 13.34× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 13,437.5 | 1,006.0 | 13.36× faster |
| integer floor divide | 1,024 elements, int64 | 8,303.9 | 621.6 | 13.36× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 61,695.4 | 4,600.8 | 13.41× faster |
| operator.floordiv | 1,024 elements | 8,306.4 | 618.7 | 13.43× faster |
| argwhere | 3 elements | 1,993.3 | 147.8 | 13.49× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 63,568.9 | 4,677.4 | 13.59× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 17,080.7 | 1,248.8 | 13.68× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 63,764.5 | 4,646.1 | 13.72× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 64,121.6 | 4,656.0 | 13.77× faster |
| unique: axis=0, return counts | 512 × 2 | 197,687.8 | 14,232.9 | 13.89× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 64,092.9 | 4,599.2 | 13.94× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 14,941.0 | 1,068.0 | 13.99× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 63,160.5 | 4,497.3 | 14.04× faster |
| all | 3 elements | 1,726.4 | 122.7 | 14.07× faster |
| Output reuse: any | 512 × 3, float64 | 7,922.1 | 562.8 | 14.08× faster |
| 2D vector distance | pre-existing rows | 1,604.5 | 113.9 | 14.09× faster |
| 3D vector squared distance | pre-existing rows | 1,042.3 | 73.7 | 14.14× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 15,319.0 | 1,079.0 | 14.20× faster |
| distance | 3 elements | 1,641.2 | 115.5 | 14.21× faster |
| 3D vector distance | pre-existing rows | 1,643.4 | 115.6 | 14.22× faster |
| linalg.norm | 3 elements | 1,147.1 | 80.6 | 14.23× faster |
| 2D vector length (norm) | pre-existing rows | 1,135.9 | 79.8 | 14.23× faster |
| 3D vector length (norm) | pre-existing rows | 1,154.4 | 80.6 | 14.32× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 64,285.0 | 4,471.6 | 14.38× faster |
| Output reuse: logical or | 512 × 3, float64 | 2,866.5 | 198.7 | 14.43× faster |
| squared distance | 3 elements | 1,049.8 | 72.7 | 14.44× faster |
| unravel index | 1,024 elements | 15,396.9 | 1,061.6 | 14.50× faster |
| 2D vector squared distance | pre-existing rows | 1,040.5 | 71.7 | 14.51× faster |
| linspace: array endpoints, axis=1 | 512 samples | 24,232.1 | 1,667.4 | 14.53× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 12,140.0 | 819.5 | 14.81× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 4,973.5 | 334.5 | 14.87× faster |
| unique: axis=0, return index | 512 × 2 | 211,006.5 | 14,059.5 | 15.01× faster |
| random.randint | 3 elements | 4,205.2 | 279.4 | 15.05× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 28,770.5 | 1,900.5 | 15.14× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 68,597.3 | 4,507.0 | 15.22× faster |
| Output reuse: mean | 8 × 3, float64 | 4,081.9 | 267.5 | 15.26× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 13,611.4 | 891.1 | 15.27× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 28,756.5 | 1,865.5 | 15.41× faster |
| normalize | 3 elements | 1,855.6 | 119.9 | 15.48× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 69,359.7 | 4,475.0 | 15.50× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 12,121.5 | 774.0 | 15.66× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 230,933.5 | 14,708.9 | 15.70× faster |
| vector norm: ord=0, axis=0 | 8 elements | 2,671.2 | 169.6 | 15.75× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 11,979.0 | 760.0 | 15.76× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 3,793.5 | 240.0 | 15.81× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 4,815.5 | 302.5 | 15.92× faster |
| roll | 3 elements | 5,891.7 | 367.2 | 16.04× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 74,461.9 | 4,583.7 | 16.24× faster |
| 2D vector normalization | pre-existing rows | 1,905.5 | 116.9 | 16.30× faster |
| 3D vector normalization | pre-existing rows | 1,933.6 | 118.4 | 16.33× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 11,969.5 | 731.5 | 16.36× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 12,954.0 | 784.0 | 16.52× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 3,173.3 | 191.7 | 16.55× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 3,954.0 | 235.5 | 16.79× faster |
| mean method: out | 512 × 4 × 3, float64 | 61,961.3 | 3,676.6 | 16.85× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 12,992.5 | 767.5 | 16.93× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 61,984.4 | 3,659.6 | 16.94× faster |
| mean function: out | 512 × 4 × 3, float64 | 62,327.2 | 3,638.5 | 17.13× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 62,238.2 | 3,625.8 | 17.17× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 12,717.5 | 738.5 | 17.22× faster |
| unique | 1,024 elements | 10,294.9 | 591.4 | 17.41× faster |
| Output reuse: var | 8 × 3, float64 | 10,063.0 | 577.9 | 17.41× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 12,856.5 | 732.0 | 17.56× faster |
| linspace | 3 elements | 4,516.6 | 253.5 | 17.82× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 4,171.0 | 233.5 | 17.86× faster |
| Output reuse: std | 8 × 3, float64 | 10,515.1 | 575.2 | 18.28× faster |
| nanmax | 3 elements, finite/NaN | 2,487.7 | 135.7 | 18.33× faster |
| nanmin | 3 elements, finite/NaN | 2,464.0 | 132.8 | 18.55× faster |
| Output reuse: nansum | 8 × 3, float64 | 4,912.9 | 262.7 | 18.70× faster |
| Arguments: unique equal nan | 8 elements | 8,802.6 | 467.9 | 18.81× faster |
| unique: return counts | 8 elements | 9,329.7 | 495.6 | 18.83× faster |
| linspace: array endpoints, axis=1 | 8 samples | 15,570.2 | 817.8 | 19.04× faster |
| sum function: out | 512 × 4 × 3, float64 | 58,609.3 | 3,041.6 | 19.27× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 24,304.0 | 1,185.0 | 20.51× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 24,915.5 | 1,173.5 | 21.23× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 11,228.5 | 527.0 | 21.31× faster |
| Arguments: var ddof | 8 × 3, float64 | 10,368.3 | 483.7 | 21.44× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 11,133.0 | 518.0 | 21.49× faster |
| Array protocol: contains | 3 int64 elements | 1,464.8 | 67.3 | 21.77× faster |
| Arguments: var correction | 8 × 3, float64 | 10,056.5 | 449.6 | 22.37× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 11,597.0 | 509.5 | 22.76× faster |
| unique: return index, return counts, return inverse | 8 elements | 19,011.3 | 826.7 | 23.00× faster |
| Arguments: std ddof | 8 × 3, float64 | 10,865.8 | 470.8 | 23.08× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 11,682.0 | 497.5 | 23.48× faster |
| Arguments: unique options | 8 elements | 18,544.1 | 763.3 | 24.29× faster |
| Arguments: std correction | 8 × 3, float64 | 10,772.7 | 439.4 | 24.52× faster |
| Arguments: var dtype | 8 × 3, float64 | 10,208.8 | 410.4 | 24.88× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 13,107.0 | 517.5 | 25.33× faster |
| Arguments: std dtype | 8 × 3, float64 | 10,828.4 | 425.1 | 25.47× faster |
| unique with inverse indices | 8 elements, int64, reversed | 13,248.0 | 507.5 | 26.10× faster |
| isclose | 3 elements | 13,438.9 | 506.0 | 26.56× faster |
| in-place mod | 1,024 elements | 9,084.5 | 340.5 | 26.68× faster |
| sum method: out | 512 × 4 × 3, float64 | 57,689.1 | 2,159.9 | 26.71× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 57,739.6 | 2,139.2 | 26.99× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 58,864.0 | 2,090.8 | 28.15× faster |
| unique | 3 elements | 7,747.0 | 272.6 | 28.42× faster |
| unique with inverse indices | 8 elements, float64, reversed | 14,929.0 | 521.0 | 28.65× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 14,908.5 | 507.5 | 29.38× faster |
| std | 3 elements | 9,033.3 | 295.3 | 30.59× faster |
| allclose | 3 elements | 15,484.4 | 352.5 | 43.93× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 42,916.2 | 880.9 | 48.72× faster |
| unique: axis=0, return index | 8 × 2 | 33,989.2 | 651.9 | 52.14× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 53,004.9 | 897.5 | 59.06× faster |
| unique: axis=0, return counts | 8 × 2 | 40,593.0 | 669.6 | 60.62× faster |
| 3D vector cross product | pre-existing rows | 15,210.8 | 126.1 | 120.62× faster |
| cross | 3 elements | 15,169.1 | 124.8 | 121.55× faster |
| Array protocol: repr | 3 int64 elements | 19,631.6 | 100.6 | 195.15× faster |
| coplanar | 4 points | 20,164.8 | 68.3 | 295.24× faster |
| coplanar | 1,024 points | 1,090,867.0 | 1,694.3 | 643.85× faster |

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
