# nvarray full benchmark (x86_64, linux)

**2026-12-16 05:57 MST** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1992/1997**
Median nvarray vs NumPy: **3.21× faster** · Average nvarray vs NumPy: **5.33× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| asarray **NumPy wins** | 1,024 elements | 82.0 | 86.7 | 1.06× slower |
| asarray **NumPy wins** | 3 elements | 82.8 | 86.9 | 1.05× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 83.0 | 87.0 | 1.05× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 83.1 | 87.1 | 1.05× slower |
| Array protocol: len | 3 int64 elements | 47.3 | 47.3 | same speed |
| Array protocol: len | 1,024 int64 elements | 47.4 | 47.3 | 1.00× faster |
| Output reuse: power | 512 × 3, float64 | 25,076.0 | 24,876.8 | 1.01× faster |
| divmod | 1,024 elements | 10,203.8 | 10,085.5 | 1.01× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 64,011.3 | 61,480.0 | 1.04× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 22,705.4 | 21,366.2 | 1.06× faster |
| Array method: tobytes | 1,024 elements | 214.6 | 199.5 | 1.08× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 2,704.6 | 2,489.4 | 1.09× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 854.0 | 783.5 | 1.09× faster |
| Array method: tolist | 3 elements | 125.9 | 115.0 | 1.09× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 858.5 | 774.0 | 1.11× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 17,543.1 | 15,796.0 | 1.11× faster |
| Array method: tolist | 1,024 elements | 13,957.8 | 12,567.3 | 1.11× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 71,737.1 | 64,501.7 | 1.11× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 143.3 | 128.3 | 1.12× faster |
| Arguments: asarray copy | 512 × 3, float64 | 136.8 | 121.9 | 1.12× faster |
| Arguments: asarray copy | 8 × 3, float64 | 138.0 | 122.0 | 1.13× faster |
| floor divide | 1,024 elements | 8,974.8 | 7,909.2 | 1.13× faster |
| sign | 1,024 elements | 1,189.1 | 1,042.1 | 1.14× faster |
| Arguments: array copy | 512 × 3, float64 | 140.3 | 122.0 | 1.15× faster |
| Array protocol: reversed | 3 int64 elements | 289.4 | 250.2 | 1.16× faster |
| Array method: reshape | 1,024 elements | 206.8 | 178.1 | 1.16× faster |
| Arguments: array copy | 8 × 3, float64 | 141.9 | 121.8 | 1.17× faster |
| Output reuse: square | 512 × 3, float64 | 783.0 | 664.9 | 1.18× faster |
| Array method: tolist.rows | 3 × 3 float64 | 179.0 | 150.4 | 1.19× faster |
| integer maximum | 1,024 elements, int64 | 712.4 | 594.4 | 1.20× faster |
| trunc | 3 elements | 386.5 | 321.2 | 1.20× faster |
| Array method: tobytes | 3 elements | 108.4 | 89.8 | 1.21× faster |
| isnan | 1,024 elements | 578.5 | 475.8 | 1.22× faster |
| Array method: transpose | 1,024 elements | 251.8 | 203.8 | 1.24× faster |
| square | 3 elements | 386.4 | 312.4 | 1.24× faster |
| logical not | 1,024 elements | 1,065.8 | 861.6 | 1.24× faster |
| Output reuse: sqrt | 512 × 3, float64 | 1,578.1 | 1,271.4 | 1.24× faster |
| Array method: transpose | 3 elements | 251.0 | 202.2 | 1.24× faster |
| floor divide | 3 elements | 391.4 | 313.5 | 1.25× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 3,103.9 | 2,484.7 | 1.25× faster |
| integer minimum | 1,024 elements, int64 | 750.4 | 595.3 | 1.26× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 64,938.7 | 51,435.2 | 1.26× faster |
| subtract | 1,024 elements | 822.7 | 647.6 | 1.27× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 58,303.5 | 45,383.6 | 1.28× faster |
| Output reuse: degrees | 8 × 3, float64 | 400.1 | 310.8 | 1.29× faster |
| Arguments: astype dtype | 512 × 3, float64 | 1,092.1 | 838.7 | 1.30× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 897.5 | 686.0 | 1.31× faster |
| divide | 1,024 elements | 936.5 | 714.7 | 1.31× faster |
| true divide | 1,024 elements | 938.0 | 714.7 | 1.31× faster |
| Array method: astype | 1,024 elements | 844.2 | 642.7 | 1.31× faster |
| Array method: ravel | 1,024 elements | 138.5 | 104.6 | 1.32× faster |
| Arguments: bincount weights | 512 elements | 1,069.0 | 806.2 | 1.33× faster |
| Array method: ravel | 3 elements | 138.7 | 104.6 | 1.33× faster |
| Array method: reshape | 3 elements | 207.2 | 156.1 | 1.33× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 922.5 | 692.5 | 1.33× faster |
| Arguments: astype copy | 512 × 3, float64 | 157.4 | 117.8 | 1.34× faster |
| Output reuse: floor | 512 × 3, float64 | 763.5 | 570.0 | 1.34× faster |
| Output reuse: square | 8 × 3, float64 | 385.0 | 287.3 | 1.34× faster |
| sqrt | 1,024 elements | 1,150.4 | 858.3 | 1.34× faster |
| Output reuse: ceil | 512 × 3, float64 | 764.7 | 567.9 | 1.35× faster |
| vector norm: ord=3, axis=0 | 512 elements | 13,237.5 | 9,793.6 | 1.35× faster |
| Output reuse: trunc | 8 × 3, float64 | 388.2 | 286.5 | 1.35× faster |
| Arguments: astype copy | 8 × 3, float64 | 158.0 | 115.4 | 1.37× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 13,132.1 | 9,568.3 | 1.37× faster |
| Output reuse: hypot | 512 × 3, float64 | 12,542.1 | 9,058.1 | 1.38× faster |
| square | 1,024 elements | 649.2 | 468.4 | 1.39× faster |
| Output reuse: divide | 512 × 3, float64 | 1,458.9 | 1,049.7 | 1.39× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 1,314.3 | 944.6 | 1.39× faster |
| ceil | 1,024 elements | 600.6 | 430.2 | 1.40× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 1,445.9 | 1,034.0 | 1.40× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,226.5 | 873.0 | 1.40× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,595.5 | 1,135.5 | 1.41× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 952.0 | 676.0 | 1.41× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 1,009.5 | 716.5 | 1.41× faster |
| floor | 1,024 elements | 600.4 | 425.0 | 1.41× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 1,096.5 | 772.5 | 1.42× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 1,471.9 | 1,033.1 | 1.42× faster |
| hypot | 1,024 elements | 9,198.3 | 6,435.8 | 1.43× faster |
| isfinite | 1,024 elements | 619.8 | 433.1 | 1.43× faster |
| Output reuse: arccos | 8 × 3, float64 | 527.0 | 368.0 | 1.43× faster |
| Output reuse: cos | 8 × 3, float64 | 522.6 | 361.7 | 1.44× faster |
| integer subtract | 1,024 elements, int64 | 634.0 | 437.0 | 1.45× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,187.0 | 3,574.0 | 1.45× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 5,076.0 | 3,492.0 | 1.45× faster |
| float64 | scalar 3 | 132.7 | 90.7 | 1.46× faster |
| float64 | scalar 1,024 | 132.7 | 90.7 | 1.46× faster |
| Output reuse: sinh | 8 × 3, float64 | 720.2 | 491.8 | 1.46× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,374.0 | 938.0 | 1.46× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,226.0 | 2,187.5 | 1.47× faster |
| sqrt out | 512 elements | 776.1 | 523.2 | 1.48× faster |
| iterable | 3 elements | 124.5 | 83.3 | 1.49× faster |
| iterable | 1,024 elements | 124.1 | 83.0 | 1.50× faster |
| Output reuse: add | 512 × 3, float64 | 1,016.7 | 679.3 | 1.50× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 5,119.5 | 3,400.0 | 1.51× faster |
| Output reuse: divmod | 8 × 3, float64 | 1,309.0 | 869.1 | 1.51× faster |
| Output reuse: tan | 8 × 3, float64 | 546.4 | 361.3 | 1.51× faster |
| Output reuse: power | 8 × 3, float64 | 1,051.4 | 684.5 | 1.54× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 1,812.0 | 1,179.0 | 1.54× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,334.5 | 2,164.0 | 1.54× faster |
| Output reuse: sin | 8 × 3, float64 | 544.9 | 353.1 | 1.54× faster |
| Output reuse: floor divide | 8 × 3, float64 | 847.2 | 546.6 | 1.55× faster |
| zeros | 3 elements | 169.2 | 108.9 | 1.55× faster |
| empty | 3 elements | 167.2 | 107.5 | 1.56× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 3,863.5 | 2,455.0 | 1.57× faster |
| integer true divide | 1,024 elements, int64 | 2,455.1 | 1,547.8 | 1.59× faster |
| indices | 32 × 32 | 3,228.4 | 2,029.4 | 1.59× faster |
| Array protocol: unpickle | 1,024 int64 elements | 3,367.4 | 2,102.9 | 1.60× faster |
| Output reuse: trunc | 512 × 3, float64 | 757.8 | 473.1 | 1.60× faster |
| integer divide | 1,024 elements, int64 | 2,499.1 | 1,550.2 | 1.61× faster |
| random.rand | 1,024 elements | 6,165.0 | 3,807.5 | 1.62× faster |
| Output reuse: isnan | 512 × 3, float64 | 627.9 | 387.2 | 1.62× faster |
| trunc | 1,024 elements | 654.3 | 401.5 | 1.63× faster |
| Output reuse: abs | 512 × 3, float64 | 771.5 | 473.1 | 1.63× faster |
| nvarray | 3 elements | 169.5 | 103.8 | 1.63× faster |
| multiply | 1,024 elements | 776.0 | 474.9 | 1.63× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,705.0 | 3,462.0 | 1.65× faster |
| Output reuse: right shift | 512 × 3, int64 | 1,216.0 | 737.5 | 1.65× faster |
| log | 1,024 elements | 6,050.5 | 3,668.9 | 1.65× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 924.0 | 559.5 | 1.65× faster |
| add | 3 elements | 369.2 | 223.0 | 1.66× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,244.5 | 750.5 | 1.66× faster |
| integer negative | 1,024 elements, int64 | 550.1 | 331.3 | 1.66× faster |
| Output reuse: negative | 512 × 3, float64 | 692.1 | 416.5 | 1.66× faster |
| integer operator.subtract | 1,024 elements, int64 | 719.0 | 431.9 | 1.66× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,644.5 | 3,383.5 | 1.67× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 5,485.5 | 3,285.5 | 1.67× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 5,428.5 | 3,244.5 | 1.67× faster |
| Output reuse: remainder | 8 × 3, float64 | 823.4 | 491.0 | 1.68× faster |
| Arguments: transpose axes | 512 × 3, float64 | 505.4 | 300.9 | 1.68× faster |
| integer add | 1,024 elements, int64 | 635.8 | 378.1 | 1.68× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 17,202.0 | 10,226.5 | 1.68× faster |
| Arguments: transpose axes | 8 × 3, float64 | 505.4 | 299.7 | 1.69× faster |
| Output reuse: log | 512 × 3, float64 | 8,850.0 | 5,244.0 | 1.69× faster |
| greater | 1,024 elements | 545.6 | 322.2 | 1.69× faster |
| greater equal | 1,024 elements | 541.3 | 319.6 | 1.69× faster |
| Output reuse: log | 8 × 3, float64 | 520.0 | 307.0 | 1.69× faster |
| normalize | 1,024 elements | 2,918.5 | 1,717.8 | 1.70× faster |
| zeros | 1,024 elements | 320.1 | 188.4 | 1.70× faster |
| Output reuse: invert | 512 × 3, int64 | 718.7 | 421.6 | 1.70× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 5,552.0 | 3,246.0 | 1.71× faster |
| not equal | 1,024 elements | 543.5 | 317.3 | 1.71× faster |
| integer operator.true divide | 1,024 elements, int64 | 2,628.8 | 1,531.4 | 1.72× faster |
| Array method: min | 1,024 elements | 714.8 | 414.9 | 1.72× faster |
| Arguments: stack axis | 512 × 3, float64 | 5,816.8 | 3,373.7 | 1.72× faster |
| Arguments: empty like shape | 8 × 3, float64 | 422.7 | 244.6 | 1.73× faster |
| Arguments: round decimals | 8 × 3, float64 | 2,255.2 | 1,295.0 | 1.74× faster |
| ndim | 1,024 elements | 183.7 | 105.4 | 1.74× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 453.0 | 259.5 | 1.75× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1,217.0 | 697.0 | 1.75× faster |
| isinf | 1,024 elements | 604.4 | 346.1 | 1.75× faster |
| empty | 1,024 elements | 217.3 | 124.3 | 1.75× faster |
| where(condition): 1d | 8 elements | 392.2 | 224.3 | 1.75× faster |
| exp | 1,024 elements | 6,043.6 | 3,455.3 | 1.75× faster |
| less | 1,024 elements | 553.4 | 316.2 | 1.75× faster |
| nvarray | 1,024 elements | 292.2 | 166.9 | 1.75× faster |
| ndim | 3 elements | 184.3 | 105.1 | 1.75× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 1,593.5 | 908.0 | 1.75× faster |
| Output reuse: clip | 512 × 3, float64 | 2,573.0 | 1,465.9 | 1.76× faster |
| Output reuse: exp | 8 × 3, float64 | 522.0 | 297.3 | 1.76× faster |
| Output reuse: exp | 512 × 3, float64 | 8,657.9 | 4,930.9 | 1.76× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 16,918.5 | 9,617.5 | 1.76× faster |
| multiply | 3 elements | 369.1 | 209.6 | 1.76× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 3,968.5 | 2,239.0 | 1.77× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 1,107.1 | 624.4 | 1.77× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,639.5 | 924.0 | 1.77× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 964.3 | 543.3 | 1.77× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 705.0 | 397.2 | 1.77× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,633.5 | 920.0 | 1.78× faster |
| bincount | 3 elements | 354.2 | 199.4 | 1.78× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 5,062.0 | 2,844.5 | 1.78× faster |
| equal | 1,024 elements | 565.6 | 317.6 | 1.78× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 710.0 | 396.8 | 1.79× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,219.5 | 1,795.5 | 1.79× faster |
| var | 1,024 elements | 10,538.9 | 5,875.3 | 1.79× faster |
| array | 3 elements | 336.8 | 187.7 | 1.79× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,097.0 | 610.5 | 1.80× faster |
| Output reuse: signbit | 512 × 3, float64 | 598.2 | 332.3 | 1.80× faster |
| concatenate | 1,024 elements | 1,017.3 | 564.6 | 1.80× faster |
| Array method: max | 1,024 elements | 715.3 | 396.9 | 1.80× faster |
| fromiter | 3 elements | 534.7 | 296.3 | 1.80× faster |
| less equal | 1,024 elements | 574.3 | 316.9 | 1.81× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 1,676.5 | 923.5 | 1.82× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 971.5 | 535.0 | 1.82× faster |
| Array protocol: unpickle | 3 int64 elements | 2,845.3 | 1,565.2 | 1.82× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,277.5 | 702.0 | 1.82× faster |
| subtract | 3 elements | 367.9 | 202.0 | 1.82× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,483.5 | 813.0 | 1.82× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 984.0 | 539.0 | 1.83× faster |
| frombuffer.writable | 1,024 elements | 237.5 | 129.9 | 1.83× faster |
| fmax | 3 elements | 453.1 | 247.6 | 1.83× faster |
| size | 1,024 elements | 222.0 | 121.2 | 1.83× faster |
| var | 3 elements | 8,785.6 | 4,793.6 | 1.83× faster |
| frombuffer.writable | 3 elements | 238.2 | 129.8 | 1.84× faster |
| column stack | 1,024 elements | 2,622.6 | 1,428.9 | 1.84× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 377.6 | 204.9 | 1.84× faster |
| size | 3 elements | 224.5 | 121.8 | 1.84× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,478.5 | 802.0 | 1.84× faster |
| Output reuse: isinf | 512 × 3, float64 | 663.3 | 359.8 | 1.84× faster |
| arcsinh | 3 elements | 415.8 | 225.2 | 1.85× faster |
| signbit | 1,024 elements | 550.1 | 297.5 | 1.85× faster |
| fmin | 3 elements | 455.4 | 246.2 | 1.85× faster |
| Output reuse: subtract | 512 × 3, float64 | 1,024.6 | 553.1 | 1.85× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 2,190.0 | 1,180.5 | 1.86× faster |
| empty like | 3 elements | 299.2 | 161.2 | 1.86× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,375.5 | 738.0 | 1.86× faster |
| integer operator.negative | 1,024 elements, int64 | 596.1 | 319.6 | 1.87× faster |
| fabs | 3 elements | 379.8 | 203.4 | 1.87× faster |
| Arguments: stack dtype | 512 × 3, float64 | 4,020.9 | 2,152.9 | 1.87× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 5,283.5 | 2,828.0 | 1.87× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 2,228.0 | 1,191.5 | 1.87× faster |
| in-place floor divide | 1,024 elements | 2,161.0 | 1,153.0 | 1.87× faster |
| Output reuse: arctan | 8 × 3, float64 | 518.2 | 276.1 | 1.88× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,512.5 | 805.5 | 1.88× faster |
| vector norm: ord=1, axis=0 | 512 elements | 2,196.8 | 1,169.2 | 1.88× faster |
| 3D vector addition | pre-existing rows | 398.6 | 211.6 | 1.88× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 17,439.5 | 9,246.0 | 1.89× faster |
| Output reuse: arcsin | 8 × 3, float64 | 525.3 | 278.5 | 1.89× faster |
| bitwise not | 1,024 elements | 553.1 | 292.7 | 1.89× faster |
| bitwise invert | 1,024 elements | 554.1 | 292.7 | 1.89× faster |
| 2D vector addition | pre-existing rows | 398.4 | 210.3 | 1.89× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 485.4 | 255.9 | 1.90× faster |
| sinh | 3 elements | 411.9 | 217.1 | 1.90× faster |
| negative | 1,024 elements | 571.6 | 301.2 | 1.90× faster |
| Output reuse: multiply | 512 × 3, float64 | 1,039.0 | 547.3 | 1.90× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,454.0 | 765.5 | 1.90× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,451.5 | 764.0 | 1.90× faster |
| Output reuse: log1p | 8 × 3, float64 | 564.7 | 296.7 | 1.90× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,437.5 | 753.5 | 1.91× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 4,204.0 | 2,201.0 | 1.91× faster |
| in-place power | 1,024 elements | 892.0 | 467.0 | 1.91× faster |
| Output reuse: isfinite | 512 × 3, float64 | 688.8 | 359.1 | 1.92× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 3,879.0 | 2,019.5 | 1.92× faster |
| where | 1,024 elements | 1,717.6 | 893.9 | 1.92× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,305.5 | 678.5 | 1.92× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 3,866.5 | 2,009.0 | 1.92× faster |
| Array protocol: pickle | 1,024 int64 elements | 4,651.3 | 2,413.3 | 1.93× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,460.5 | 757.0 | 1.93× faster |
| invert | 1,024 elements | 573.8 | 296.9 | 1.93× faster |
| add | 1,024 elements | 621.3 | 320.8 | 1.94× faster |
| logical xor | 3 elements | 369.7 | 190.5 | 1.94× faster |
| Output reuse: log2 | 8 × 3, float64 | 551.4 | 284.0 | 1.94× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 1,016.5 | 523.5 | 1.94× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,382.0 | 1,741.5 | 1.94× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,570.0 | 807.0 | 1.95× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 2,291.5 | 1,177.1 | 1.95× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 2,215.5 | 1,138.0 | 1.95× faster |
| abs | 1,024 elements | 583.2 | 299.3 | 1.95× faster |
| searchsorted | 1,024 elements | 13,571.5 | 6,962.3 | 1.95× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,331.5 | 682.0 | 1.95× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,108.5 | 566.5 | 1.96× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 784.9 | 401.0 | 1.96× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 26,232.1 | 13,383.3 | 1.96× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 26,352.7 | 13,442.6 | 1.96× faster |
| sin out | 8 elements | 428.8 | 218.4 | 1.96× faster |
| fmin.different | 3 elements | 411.6 | 209.6 | 1.96× faster |
| integer less | 1,024 elements, int64 | 650.5 | 331.1 | 1.96× faster |
| integer greater | 1,024 elements, int64 | 650.0 | 330.6 | 1.97× faster |
| integer add | 3 elements, int64 | 366.2 | 186.2 | 1.97× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 3,900.0 | 1,982.5 | 1.97× faster |
| Arguments: fromiter count | 8 Python integers | 702.6 | 357.1 | 1.97× faster |
| squeeze | 1 × 16 × 64 | 290.4 | 147.5 | 1.97× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,498.5 | 761.0 | 1.97× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,327.5 | 674.0 | 1.97× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,502.5 | 761.0 | 1.97× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 22,266.0 | 11,258.0 | 1.98× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,578.0 | 797.5 | 1.98× faster |
| Output reuse: expm1 | 8 × 3, float64 | 548.5 | 277.1 | 1.98× faster |
| Output reuse: rint | 512 × 3, float64 | 768.2 | 387.8 | 1.98× faster |
| 3D vector component-wise multiplication | pre-existing rows | 399.0 | 201.3 | 1.98× faster |
| logical or | 3 elements | 373.4 | 188.3 | 1.98× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 992.3 | 499.9 | 1.98× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,168.5 | 588.0 | 1.99× faster |
| arctan2 | 3 elements | 402.1 | 202.3 | 1.99× faster |
| absolute | 1,024 elements | 595.4 | 299.5 | 1.99× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,066.0 | 2,043.5 | 1.99× faster |
| random.uniform | 1,024 elements | 7,811.0 | 3,923.3 | 1.99× faster |
| integer less equal | 1,024 elements, int64 | 654.6 | 328.7 | 1.99× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 22,275.5 | 11,178.5 | 1.99× faster |
| 2D vector component-wise multiplication | pre-existing rows | 398.6 | 199.9 | 1.99× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 1,952.0 | 978.0 | 2.00× faster |
| expm1 | 3 elements | 391.2 | 196.0 | 2.00× faster |
| integer greater equal | 1,024 elements, int64 | 656.5 | 328.5 | 2.00× faster |
| Arguments: empty like shape | 512 × 3, float64 | 492.8 | 245.6 | 2.01× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,097.0 | 2,040.5 | 2.01× faster |
| integer operator.add | 1,024 elements, int64 | 751.4 | 374.2 | 2.01× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,530.0 | 760.5 | 2.01× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,627.5 | 808.0 | 2.01× faster |
| rint | 3 elements | 371.6 | 184.3 | 2.02× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,125.5 | 2,044.5 | 2.02× faster |
| squared distance | 1,024 elements | 1,685.3 | 834.5 | 2.02× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,528.0 | 756.5 | 2.02× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,934.5 | 1,452.0 | 2.02× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 1,410.8 | 697.2 | 2.02× faster |
| rint | 1,024 elements | 674.3 | 333.2 | 2.02× faster |
| integer multiply | 3 elements, int64 | 363.9 | 179.6 | 2.03× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,100.0 | 2,022.0 | 2.03× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 27,509.0 | 13,536.5 | 2.03× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,336.0 | 656.5 | 2.04× faster |
| 3D vector subtraction | pre-existing rows | 396.4 | 194.5 | 2.04× faster |
| log1p | 3 elements | 395.1 | 193.8 | 2.04× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 4,742.0 | 2,323.5 | 2.04× faster |
| deg2rad | 3 elements | 327.4 | 160.4 | 2.04× faster |
| log10 | 3 elements | 398.9 | 195.2 | 2.04× faster |
| true divide | 3 elements | 356.6 | 174.4 | 2.04× faster |
| 2D vector subtraction | pre-existing rows | 395.6 | 193.3 | 2.05× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 22,293.0 | 10,892.5 | 2.05× faster |
| integer mod | 3 elements, int64 | 388.7 | 189.9 | 2.05× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,648.5 | 2,758.5 | 2.05× faster |
| integer divmod | 3 elements, int64 | 928.8 | 453.4 | 2.05× faster |
| Arguments: sort descending | 512 × 3, float64 | 11,772.6 | 5,746.7 | 2.05× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 3,299.5 | 1,610.0 | 2.05× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 731.0 | 356.5 | 2.05× faster |
| Output reuse: radians | 8 × 3, float64 | 399.7 | 194.9 | 2.05× faster |
| divide | 3 elements | 358.6 | 174.5 | 2.06× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 22,555.5 | 10,964.0 | 2.06× faster |
| radians | 3 elements | 329.6 | 160.2 | 2.06× faster |
| Output reuse: greater equal | 512 × 3, float64 | 827.8 | 402.0 | 2.06× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 9,726.0 | 4,723.0 | 2.06× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,492.5 | 1,694.0 | 2.06× faster |
| fmin | 1,024 elements | 752.6 | 365.0 | 2.06× faster |
| integer remainder | 3 elements, int64 | 388.9 | 188.6 | 2.06× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 23,379.5 | 11,327.0 | 2.06× faster |
| arctan | 3 elements | 389.5 | 188.5 | 2.07× faster |
| where(condition): 2d | 8 × 2 | 690.3 | 334.0 | 2.07× faster |
| Output reuse: greater | 512 × 3, float64 | 830.1 | 401.6 | 2.07× faster |
| arcsin | 3 elements | 385.1 | 186.2 | 2.07× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 9,604.5 | 4,636.5 | 2.07× faster |
| vector norm: ord=2, axis=0 | 512 elements | 2,581.2 | 1,245.8 | 2.07× faster |
| Arguments: bincount weights | 8 elements | 572.1 | 275.9 | 2.07× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 6,890.5 | 3,322.5 | 2.07× faster |
| fmax | 1,024 elements | 759.1 | 366.0 | 2.07× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 23,578.5 | 11,345.0 | 2.08× faster |
| integer operator.less | 1,024 elements, int64 | 678.5 | 326.1 | 2.08× faster |
| interp.periodic | 1,024 elements | 38,016.9 | 18,259.5 | 2.08× faster |
| take | 1,024 elements | 2,244.6 | 1,077.0 | 2.08× faster |
| Arguments: argsort descending | 512 × 3, float64 | 12,516.1 | 5,996.0 | 2.09× faster |
| Array method: all | 1,024 elements | 1,455.7 | 697.1 | 2.09× faster |
| log | 3 elements | 386.7 | 184.9 | 2.09× faster |
| frombuffer | 1,024 elements | 249.6 | 119.3 | 2.09× faster |
| integer operator.less equal | 1,024 elements, int64 | 684.0 | 326.8 | 2.09× faster |
| integer operator.greater | 1,024 elements, int64 | 682.6 | 326.1 | 2.09× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 22,562.5 | 10,757.5 | 2.10× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 1,390.8 | 663.0 | 2.10× faster |
| Output reuse: divide | 8 × 3, float64 | 645.4 | 306.7 | 2.10× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 714.5 | 339.5 | 2.10× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 7,742.0 | 3,678.0 | 2.10× faster |
| integer equal | 1,024 elements, int64 | 576.0 | 273.2 | 2.11× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,198.0 | 567.5 | 2.11× faster |
| integer pow | 3 elements, int64 | 364.9 | 172.8 | 2.11× faster |
| signbit | 3 elements | 377.0 | 178.5 | 2.11× faster |
| log2 | 3 elements | 391.5 | 185.3 | 2.11× faster |
| integer power | 3 elements, int64 | 365.6 | 172.7 | 2.12× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,975.5 | 1,405.5 | 2.12× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,364.5 | 644.5 | 2.12× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 718.0 | 339.0 | 2.12× faster |
| exp | 3 elements | 388.1 | 183.2 | 2.12× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 7,778.5 | 3,671.5 | 2.12× faster |
| cumprod | 1,024 elements | 5,363.8 | 2,531.0 | 2.12× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 4,800.0 | 2,261.5 | 2.12× faster |
| integer subtract | 3 elements, int64 | 365.3 | 171.8 | 2.13× faster |
| integer operator.invert | 1,024 elements, int64 | 611.3 | 286.8 | 2.13× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 23,029.0 | 10,775.0 | 2.14× faster |
| pow | 1,024 elements | 16,863.8 | 7,888.2 | 2.14× faster |
| copy | 3 elements | 430.3 | 201.1 | 2.14× faster |
| isnan | 3 elements | 388.2 | 181.1 | 2.14× faster |
| right shift | 3 elements | 366.0 | 170.7 | 2.14× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 1,775.0 | 826.5 | 2.15× faster |
| frombuffer | 3 elements | 252.2 | 117.2 | 2.15× faster |
| empty like | 1,024 elements | 338.2 | 156.8 | 2.16× faster |
| integer floor divide | 3 elements, int64 | 385.2 | 178.4 | 2.16× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,213.5 | 1,488.0 | 2.16× faster |
| power | 1,024 elements | 17,050.8 | 7,883.4 | 2.16× faster |
| Arguments: tobytes order | 512 × 3, float64 | 1,031.1 | 476.6 | 2.16× faster |
| degrees | 3 elements | 327.9 | 151.5 | 2.16× faster |
| Output reuse: add | 8 × 3, float64 | 653.7 | 301.6 | 2.17× faster |
| rad2deg | 3 elements | 328.5 | 151.4 | 2.17× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 647.0 | 298.0 | 2.17× faster |
| isinf | 3 elements | 391.8 | 180.4 | 2.17× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 3,536.0 | 1,625.5 | 2.18× faster |
| argmax | 1,024 elements | 1,128.6 | 518.0 | 2.18× faster |
| Output reuse: log10 | 8 × 3, float64 | 617.0 | 283.0 | 2.18× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,183.0 | 542.5 | 2.18× faster |
| integer operator.greater equal | 1,024 elements, int64 | 709.7 | 324.6 | 2.19× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,196.5 | 546.5 | 2.19× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,706.0 | 778.5 | 2.19× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,450.0 | 2,030.5 | 2.19× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 6,775.5 | 3,091.5 | 2.19× faster |
| operator.divmod | 3 elements | 1,045.2 | 476.8 | 2.19× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 9,638.0 | 4,395.0 | 2.19× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,349.5 | 1,526.5 | 2.19× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,049.2 | 477.9 | 2.20× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 6,814.0 | 3,098.5 | 2.20× faster |
| arcsinh | 1,024 elements | 17,033.0 | 7,743.2 | 2.20× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,594.0 | 1,633.5 | 2.20× faster |
| concatenate | 3 elements | 585.5 | 265.5 | 2.21× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 3,326.0 | 1,508.0 | 2.21× faster |
| fmin.different | 1,024 elements | 703.6 | 319.0 | 2.21× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 9,568.5 | 4,331.0 | 2.21× faster |
| hypot | 3 elements | 375.4 | 169.9 | 2.21× faster |
| left shift | 3 elements | 371.7 | 168.2 | 2.21× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,349.0 | 1,513.0 | 2.21× faster |
| Array method: flatten | 3 elements | 322.2 | 145.5 | 2.21× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 3,357.5 | 1,516.0 | 2.21× faster |
| integer multiply | 1,024 elements, int64 | 728.5 | 328.8 | 2.22× faster |
| floor | 3 elements | 338.0 | 152.5 | 2.22× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,219.0 | 1,451.5 | 2.22× faster |
| isfinite | 3 elements | 393.8 | 177.2 | 2.22× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 50,160.0 | 22,565.5 | 2.22× faster |
| Arguments: interp period | 512 elements | 17,561.5 | 7,882.4 | 2.23× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,494.5 | 670.5 | 2.23× faster |
| ceil | 3 elements | 337.9 | 151.4 | 2.23× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 50,468.0 | 22,609.0 | 2.23× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 4,845.5 | 2,167.0 | 2.24× faster |
| integer not equal | 1,024 elements, int64 | 605.0 | 270.4 | 2.24× faster |
| where(condition): 1d | 512 elements | 1,483.8 | 663.0 | 2.24× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,680.5 | 750.5 | 2.24× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,332.0 | 1,488.0 | 2.24× faster |
| Output reuse: subtract | 8 × 3, float64 | 652.2 | 291.2 | 2.24× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,575.5 | 701.5 | 2.25× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,191.5 | 1,421.0 | 2.25× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,275.0 | 567.5 | 2.25× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,262.5 | 561.5 | 2.25× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 17,780.5 | 7,904.5 | 2.25× faster |
| integer operator.remainder | 3 elements, int64 | 410.4 | 181.9 | 2.26× faster |
| bitwise or | 3 elements | 363.7 | 161.1 | 2.26× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,849.0 | 2,147.5 | 2.26× faster |
| Output reuse: multiply | 8 × 3, float64 | 659.5 | 291.9 | 2.26× faster |
| bitwise and | 3 elements | 362.9 | 160.6 | 2.26× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 5,000.5 | 2,212.5 | 2.26× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 3,463.0 | 1,529.5 | 2.26× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,227.5 | 541.0 | 2.27× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,257.0 | 553.5 | 2.27× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,347.5 | 1,473.0 | 2.27× faster |
| copy | 1,024 elements | 627.9 | 276.1 | 2.27× faster |
| bitwise xor | 3 elements | 367.1 | 161.4 | 2.27× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,673.0 | 2,054.5 | 2.27× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 753.5 | 331.0 | 2.28× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,235.5 | 542.5 | 2.28× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 4,485.5 | 1,969.5 | 2.28× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,353.5 | 1,472.0 | 2.28× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,955.0 | 2,172.5 | 2.28× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,769.5 | 2,089.0 | 2.28× faster |
| integer abs | 1,024 elements, int64 | 599.3 | 262.0 | 2.29× faster |
| Output reuse: less | 512 × 3, float64 | 828.0 | 361.9 | 2.29× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 16,936.5 | 7,399.0 | 2.29× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 16,947.0 | 7,396.0 | 2.29× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,791.5 | 781.5 | 2.29× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,257.5 | 548.5 | 2.29× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,768.0 | 2,079.5 | 2.29× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 585.9 | 255.5 | 2.29× faster |
| Output reuse: concatenate | 512 × 3, float64 | 5,628.3 | 2,454.1 | 2.29× faster |
| bitwise xor | 1,024 elements | 677.6 | 295.4 | 2.29× faster |
| vstack | 1,024 elements | 2,291.3 | 997.9 | 2.30× faster |
| integer absolute | 1,024 elements, int64 | 601.9 | 262.0 | 2.30× faster |
| cos | 3 elements | 342.1 | 148.9 | 2.30× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,230.0 | 535.0 | 2.30× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,373.5 | 597.0 | 2.30× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 4,519.5 | 1,964.0 | 2.30× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,272.5 | 552.5 | 2.30× faster |
| integer operator.add | 3 elements, int64 | 399.4 | 173.4 | 2.30× faster |
| Output reuse: less equal | 512 × 3, float64 | 826.3 | 358.7 | 2.30× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,235.0 | 536.0 | 2.30× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,880.0 | 1,683.5 | 2.30× faster |
| bitwise or | 1,024 elements | 672.0 | 291.4 | 2.31× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 16,884.5 | 7,321.5 | 2.31× faster |
| tan | 3 elements | 341.5 | 147.9 | 2.31× faster |
| integer operator.multiply | 3 elements, int64 | 392.6 | 169.9 | 2.31× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,293.5 | 559.5 | 2.31× faster |
| bitwise and | 1,024 elements | 676.1 | 292.4 | 2.31× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,282.5 | 554.0 | 2.31× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,159.5 | 2,228.0 | 2.32× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 3,889.5 | 1,679.0 | 2.32× faster |
| Output reuse: vecdot | 8 × 3, float64 | 930.7 | 401.5 | 2.32× faster |
| Output reuse: equal | 512 × 3, float64 | 832.2 | 359.0 | 2.32× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,884.0 | 2,106.5 | 2.32× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,260.0 | 542.0 | 2.32× faster |
| sqrt out | 8 elements | 369.4 | 158.9 | 2.32× faster |
| sin | 3 elements | 341.3 | 146.8 | 2.32× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 4,102.5 | 1,764.5 | 2.33× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,326.5 | 1,427.0 | 2.33× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 4,061.5 | 1,741.0 | 2.33× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 26,499.1 | 11,333.1 | 2.34× faster |
| reshape | 1,024 elements | 640.9 | 274.0 | 2.34× faster |
| Output reuse: logical not | 8 × 3, float64 | 400.2 | 170.9 | 2.34× faster |
| Array protocol: pickle | 3 int64 elements | 4,178.3 | 1,783.1 | 2.34× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 611.6 | 260.9 | 2.34× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,283.5 | 547.5 | 2.34× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 19,774.5 | 8,418.0 | 2.35× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 17,095.0 | 7,270.0 | 2.35× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,190.5 | 2,206.5 | 2.35× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 12,077.0 | 5,128.5 | 2.35× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,109.5 | 471.0 | 2.36× faster |
| Arguments: take clip | 512 × 3, float64 | 2,572.8 | 1,091.8 | 2.36× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,341.0 | 569.0 | 2.36× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 660.0 | 280.0 | 2.36× faster |
| Output reuse: left shift | 512 × 3, int64 | 1,139.6 | 483.1 | 2.36× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,182.0 | 1,348.5 | 2.36× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 4,385.5 | 1,858.5 | 2.36× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,343.0 | 1,416.5 | 2.36× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 667.0 | 282.0 | 2.37× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,488.0 | 1,474.0 | 2.37× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,233.5 | 1,365.5 | 2.37× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,084.0 | 1,724.0 | 2.37× faster |
| Output reuse: not equal | 512 × 3, float64 | 846.3 | 357.2 | 2.37× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 2,415.4 | 1,019.3 | 2.37× faster |
| unravel index | 3 elements | 761.4 | 321.3 | 2.37× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,314.5 | 554.5 | 2.37× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,354.0 | 1,414.5 | 2.37× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,299.5 | 548.0 | 2.37× faster |
| arccos | 3 elements | 336.8 | 141.8 | 2.38× faster |
| integer equal | 3 elements, int64 | 366.1 | 154.0 | 2.38× faster |
| 3D vector component-wise division | pre-existing rows | 386.0 | 162.3 | 2.38× faster |
| logical and | 3 elements | 373.1 | 156.8 | 2.38× faster |
| integer operator.not equal | 1,024 elements, int64 | 634.8 | 266.7 | 2.38× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 757.5 | 318.0 | 2.38× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,788.5 | 2,007.5 | 2.39× faster |
| divmod | 3 elements | 920.8 | 385.5 | 2.39× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 19,828.0 | 8,298.5 | 2.39× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,292.5 | 540.5 | 2.39× faster |
| integer not equal | 3 elements, int64 | 365.4 | 152.6 | 2.39× faster |
| integer greater | 3 elements, int64 | 367.1 | 153.3 | 2.39× faster |
| nonzero | 3 elements | 510.5 | 213.1 | 2.40× faster |
| integer operator.equal | 1,024 elements, int64 | 640.1 | 267.0 | 2.40× faster |
| integer less | 3 elements, int64 | 367.4 | 153.0 | 2.40× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 19,202.5 | 7,996.5 | 2.40× faster |
| integer operator.power | 3 elements, int64 | 385.9 | 160.4 | 2.41× faster |
| Output reuse: concatenate | 8 × 3, float64 | 916.8 | 381.0 | 2.41× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 19,249.5 | 7,994.0 | 2.41× faster |
| 2D vector component-wise division | pre-existing rows | 385.4 | 160.0 | 2.41× faster |
| transpose | 16 × 64 | 366.0 | 151.9 | 2.41× faster |
| integer less equal | 3 elements, int64 | 366.7 | 152.1 | 2.41× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 4,883.0 | 2,025.0 | 2.41× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,344.5 | 557.5 | 2.41× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,278.5 | 530.0 | 2.41× faster |
| shape | 1,024 elements | 203.9 | 84.5 | 2.41× faster |
| operator.xor | 1,024 elements | 727.4 | 301.3 | 2.41× faster |
| integer operator.subtract | 3 elements, int64 | 396.7 | 164.3 | 2.41× faster |
| integer greater equal | 3 elements, int64 | 368.0 | 152.4 | 2.41× faster |
| diff | 1,024 elements | 2,378.4 | 984.6 | 2.42× faster |
| Output reuse: sign | 8 × 3, float64 | 405.0 | 167.4 | 2.42× faster |
| operator.floordiv | 3 elements | 412.9 | 170.6 | 2.42× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 4,869.0 | 2,011.5 | 2.42× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 1,289.0 | 532.5 | 2.42× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,376.5 | 568.5 | 2.42× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,100.5 | 1,693.5 | 2.42× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,448.0 | 596.5 | 2.43× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,871.5 | 2,006.5 | 2.43× faster |
| pow | 3 elements | 410.7 | 169.0 | 2.43× faster |
| power | 3 elements | 410.7 | 168.7 | 2.43× faster |
| atleast 1d | 1,024 elements | 249.5 | 102.4 | 2.44× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,909.5 | 1,194.0 | 2.44× faster |
| logical not | 3 elements | 336.3 | 137.9 | 2.44× faster |
| atleast 1d | 3 elements | 249.8 | 102.4 | 2.44× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 1,875.0 | 768.5 | 2.44× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,028.0 | 1,241.0 | 2.44× faster |
| operator.right shift | 3 elements | 394.9 | 161.8 | 2.44× faster |
| shape | 3 elements | 202.7 | 83.0 | 2.44× faster |
| random.randint | 1,024 elements | 11,757.7 | 4,812.7 | 2.44× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 4,963.0 | 2,026.0 | 2.45× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,462.0 | 596.0 | 2.45× faster |
| bitwise invert | 3 elements | 329.5 | 134.3 | 2.45× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,292.0 | 526.5 | 2.45× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,437.5 | 1,400.5 | 2.45× faster |
| atleast 2d | 3 elements | 479.9 | 195.2 | 2.46× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 1,289.5 | 524.5 | 2.46× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,252.5 | 2,136.0 | 2.46× faster |
| bitwise not | 3 elements | 329.3 | 133.9 | 2.46× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,959.5 | 1,202.5 | 2.46× faster |
| greater | 3 elements | 378.2 | 153.6 | 2.46× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 4,541.6 | 1,843.7 | 2.46× faster |
| atleast 2d | 1,024 elements | 480.6 | 195.1 | 2.46× faster |
| invert | 3 elements | 332.1 | 134.8 | 2.46× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,361.5 | 552.5 | 2.46× faster |
| greater equal | 3 elements | 377.5 | 153.0 | 2.47× faster |
| copysign | 3 elements | 421.5 | 170.8 | 2.47× faster |
| copysign | 1,024 elements | 1,271.9 | 515.3 | 2.47× faster |
| less equal | 3 elements | 377.4 | 152.9 | 2.47× faster |
| transpose | 1 × 3 | 375.2 | 151.8 | 2.47× faster |
| isscalar | 3 elements | 682.2 | 276.0 | 2.47× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 20,258.0 | 8,194.0 | 2.47× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 4,894.5 | 1,979.5 | 2.47× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 677.5 | 274.0 | 2.47× faster |
| logical and | 1,024 elements | 1,591.1 | 642.6 | 2.48× faster |
| Output reuse: ceil | 8 × 3, float64 | 389.7 | 157.0 | 2.48× faster |
| diagonal | 32 × 32 | 609.2 | 245.2 | 2.48× faster |
| less | 3 elements | 378.3 | 152.2 | 2.49× faster |
| Array method: copy | 1,024 elements | 507.4 | 204.0 | 2.49× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 13,048.5 | 5,245.5 | 2.49× faster |
| Array method: copy | 3 elements | 321.8 | 129.1 | 2.49× faster |
| isscalar | 1,024 elements | 681.2 | 273.1 | 2.49× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 20,483.0 | 8,207.0 | 2.50× faster |
| arctan | 1,024 elements | 6,223.3 | 2,487.4 | 2.50× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 1,128.5 | 450.5 | 2.50× faster |
| Output reuse: floor | 8 × 3, float64 | 387.8 | 154.8 | 2.51× faster |
| Output reuse: sqrt | 8 × 3, float64 | 375.6 | 149.9 | 2.51× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 27,004.5 | 10,758.5 | 2.51× faster |
| matmul | 1,024 elements | 829.5 | 330.4 | 2.51× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,311.5 | 521.5 | 2.51× faster |
| right shift | 1,024 elements | 785.5 | 312.0 | 2.52× faster |
| integer minimum | 3 elements, int64 | 372.4 | 147.8 | 2.52× faster |
| equal | 3 elements | 392.4 | 155.7 | 2.52× faster |
| operator.left shift | 3 elements | 401.0 | 159.1 | 2.52× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 19,858.0 | 7,878.5 | 2.52× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 765.0 | 303.0 | 2.52× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 19,566.5 | 7,743.5 | 2.53× faster |
| Array method: flatten | 1,024 elements | 507.1 | 200.6 | 2.53× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 660.0 | 261.0 | 2.53× faster |
| diagonal | 1 × 3 | 624.2 | 246.8 | 2.53× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 19,707.5 | 7,792.0 | 2.53× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 19,958.0 | 7,879.0 | 2.53× faster |
| arcsin | 1,024 elements | 6,202.0 | 2,448.3 | 2.53× faster |
| log1p | 1,024 elements | 8,403.6 | 3,313.7 | 2.54× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,386.0 | 546.5 | 2.54× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,326.0 | 520.5 | 2.55× faster |
| Output reuse: invert | 8 × 3, int64 | 377.1 | 148.0 | 2.55× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 19,281.0 | 7,566.5 | 2.55× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 527.5 | 207.0 | 2.55× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 5,054.0 | 1,983.0 | 2.55× faster |
| not equal | 3 elements | 391.3 | 153.3 | 2.55× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,162.5 | 1,238.5 | 2.55× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 2,368.7 | 927.6 | 2.55× faster |
| integer absolute | 3 elements, int64 | 331.8 | 129.8 | 2.56× faster |
| sign | 3 elements | 341.3 | 133.5 | 2.56× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 26,445.0 | 10,339.5 | 2.56× faster |
| Output reuse: signbit | 8 × 3, float64 | 380.6 | 148.8 | 2.56× faster |
| integer abs | 3 elements, int64 | 330.3 | 129.1 | 2.56× faster |
| integer operator.bitwise and | 3 elements, int64 | 393.9 | 153.9 | 2.56× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 1,782.5 | 696.0 | 2.56× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,324.5 | 2,078.5 | 2.56× faster |
| integer operator.bitwise or | 3 elements, int64 | 394.5 | 153.9 | 2.56× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,689.0 | 2,218.0 | 2.56× faster |
| Output reuse: arctan | 512 × 3, float64 | 8,909.4 | 3,472.2 | 2.57× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 19,232.5 | 7,492.5 | 2.57× faster |
| operator.xor | 3 elements | 398.5 | 155.2 | 2.57× faster |
| Output reuse: rint | 8 × 3, float64 | 392.2 | 152.7 | 2.57× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 4,007.0 | 1,560.0 | 2.57× faster |
| positive | 3 elements | 334.1 | 129.9 | 2.57× faster |
| Output reuse: isposinf | 512 × 3, float64 | 2,665.8 | 1,036.2 | 2.57× faster |
| mod | 3 elements | 389.4 | 151.3 | 2.57× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,303.0 | 506.0 | 2.58× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,149.5 | 1,223.0 | 2.58× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 27,428.0 | 10,650.5 | 2.58× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,329.5 | 1,291.5 | 2.58× faster |
| integer maximum | 3 elements, int64 | 379.9 | 147.3 | 2.58× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,319.5 | 511.5 | 2.58× faster |
| frombuffer.offset | 1,024 elements | 477.6 | 185.1 | 2.58× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 20,383.0 | 7,884.5 | 2.59× faster |
| frombuffer.offset | 3 elements | 478.6 | 185.1 | 2.59× faster |
| Output reuse: abs | 8 × 3, float64 | 389.3 | 150.5 | 2.59× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 18,008.0 | 6,958.5 | 2.59× faster |
| interp.unordered | 3 elements | 802.5 | 309.9 | 2.59× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,190.5 | 1,232.0 | 2.59× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,108.5 | 428.0 | 2.59× faster |
| Arguments: astype dtype | 8 × 3, float64 | 408.5 | 157.7 | 2.59× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,244.5 | 2,023.5 | 2.59× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,323.5 | 510.5 | 2.59× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 673.0 | 259.5 | 2.59× faster |
| Array method: astype | 3 elements | 382.8 | 147.5 | 2.60× faster |
| integer positive | 3 elements, int64 | 336.1 | 129.5 | 2.60× faster |
| reshape | 3 elements | 655.7 | 252.5 | 2.60× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 3,813.0 | 1,467.5 | 2.60× faster |
| integer negative | 3 elements, int64 | 356.3 | 137.0 | 2.60× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 18,337.0 | 7,047.5 | 2.60× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,394.5 | 535.5 | 2.60× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,316.0 | 505.0 | 2.61× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 25,321.5 | 9,712.5 | 2.61× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 21,109.5 | 8,096.0 | 2.61× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 26,712.0 | 10,238.5 | 2.61× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,767.5 | 2,207.5 | 2.61× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 4,343.0 | 1,661.0 | 2.61× faster |
| maximum | 3 elements | 380.0 | 145.3 | 2.62× faster |
| minimum | 3 elements | 381.7 | 145.9 | 2.62× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,115.0 | 425.0 | 2.62× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,332.0 | 507.5 | 2.62× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,369.5 | 2,044.5 | 2.63× faster |
| arange | 3 elements | 355.9 | 135.3 | 2.63× faster |
| left shift | 1,024 elements | 675.9 | 256.9 | 2.63× faster |
| Output reuse: positive | 8 × 3, float64 | 387.3 | 147.2 | 2.63× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 5,773.0 | 2,193.5 | 2.63× faster |
| interp | 3 elements | 802.8 | 304.6 | 2.64× faster |
| log2 | 1,024 elements | 7,452.9 | 2,825.8 | 2.64× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 26,698.5 | 10,114.0 | 2.64× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 24,950.5 | 9,447.0 | 2.64× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 19,741.5 | 7,473.5 | 2.64× faster |
| around.decimals | 3 elements | 2,318.1 | 877.4 | 2.64× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 941.0 | 356.0 | 2.64× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,356.0 | 513.0 | 2.64× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,179.0 | 1,202.5 | 2.64× faster |
| integer operator.absolute | 1,024 elements, int64 | 669.3 | 253.0 | 2.65× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,422.5 | 2,048.5 | 2.65× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 13,890.5 | 5,246.0 | 2.65× faster |
| Output reuse: fabs | 8 × 3, float64 | 399.3 | 150.8 | 2.65× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,634.5 | 2,126.0 | 2.65× faster |
| logical xor | 1,024 elements | 1,598.8 | 603.2 | 2.65× faster |
| count nonzero | 3 elements | 272.6 | 102.7 | 2.65× faster |
| flip | 1,024 elements | 410.4 | 154.6 | 2.65× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,410.5 | 2,038.0 | 2.65× faster |
| minimum | 1,024 elements | 694.1 | 261.1 | 2.66× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 27,087.0 | 10,185.5 | 2.66× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 5,785.5 | 2,175.0 | 2.66× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 1,011.0 | 380.0 | 2.66× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,341.5 | 504.0 | 2.66× faster |
| repeat | 1,024 elements | 2,912.9 | 1,094.3 | 2.66× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 19,179.5 | 7,205.0 | 2.66× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,354.5 | 1,635.5 | 2.66× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,089.0 | 408.5 | 2.67× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 1,008.2 | 377.9 | 2.67× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 948.5 | 355.5 | 2.67× faster |
| result type | 1,024 elements | 200.0 | 74.9 | 2.67× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,394.0 | 522.0 | 2.67× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 1,017.5 | 381.0 | 2.67× faster |
| Output reuse: isnan | 8 × 3, float64 | 394.1 | 147.5 | 2.67× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,400.0 | 2,019.0 | 2.67× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 26,030.0 | 9,731.5 | 2.67× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 19,034.5 | 7,114.0 | 2.68× faster |
| maximum | 1,024 elements | 691.7 | 258.3 | 2.68× faster |
| in-place right shift | 1,024 elements | 1,441.0 | 538.0 | 2.68× faster |
| result type | 3 elements | 199.9 | 74.6 | 2.68× faster |
| arccos | 1,024 elements | 6,324.0 | 2,359.5 | 2.68× faster |
| flip | 3 elements | 412.5 | 153.9 | 2.68× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 18,703.5 | 6,978.0 | 2.68× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 8,637.5 | 3,218.0 | 2.68× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 2,058.5 | 766.5 | 2.69× faster |
| Arguments: round decimals | 512 × 3, float64 | 3,970.4 | 1,478.2 | 2.69× faster |
| integer operator.less | 3 elements, int64 | 394.0 | 146.6 | 2.69× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,432.5 | 2,020.5 | 2.69× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,281.0 | 1,592.0 | 2.69× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 8,757.0 | 3,256.0 | 2.69× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,101.0 | 1,153.0 | 2.69× faster |
| remainder | 3 elements | 388.7 | 144.5 | 2.69× faster |
| integer operator.greater equal | 3 elements, int64 | 394.2 | 146.5 | 2.69× faster |
| integer operator.equal | 3 elements, int64 | 394.5 | 146.5 | 2.69× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,296.0 | 481.0 | 2.69× faster |
| Output reuse: isfinite | 8 × 3, float64 | 398.8 | 148.0 | 2.69× faster |
| Output reuse: sign | 512 × 3, float64 | 1,618.4 | 600.4 | 2.70× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 26,375.5 | 9,777.5 | 2.70× faster |
| integer operator.less equal | 3 elements, int64 | 394.4 | 146.2 | 2.70× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 3,909.0 | 1,449.0 | 2.70× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 3,083.0 | 1,142.0 | 2.70× faster |
| integer operator.not equal | 3 elements, int64 | 393.7 | 145.8 | 2.70× faster |
| Output reuse: arcsin | 512 × 3, float64 | 9,244.2 | 3,421.3 | 2.70× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,948.0 | 720.5 | 2.70× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,357.5 | 502.0 | 2.70× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,204.0 | 1,546.0 | 2.72× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,127.5 | 414.5 | 2.72× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,081.5 | 397.5 | 2.72× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 413.5 | 151.9 | 2.72× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,959.5 | 719.5 | 2.72× faster |
| Output reuse: log2 | 512 × 3, float64 | 10,851.5 | 3,981.7 | 2.73× faster |
| Output reuse: log1p | 512 × 3, float64 | 12,826.8 | 4,701.6 | 2.73× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 25,348.5 | 9,291.0 | 2.73× faster |
| integer operator.invert | 3 elements, int64 | 349.4 | 128.0 | 2.73× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,623.0 | 594.5 | 2.73× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,206.5 | 1,174.0 | 2.73× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 18,574.5 | 6,797.0 | 2.73× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,704.0 | 2,086.0 | 2.73× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,314.0 | 480.5 | 2.73× faster |
| sqrt | 3 elements | 327.1 | 119.6 | 2.73× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 3,748.7 | 1,370.4 | 2.74× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 18,243.5 | 6,655.0 | 2.74× faster |
| operator.right shift | 1,024 elements | 829.6 | 302.4 | 2.74× faster |
| integer operator.multiply | 1,024 elements, int64 | 885.1 | 322.5 | 2.74× faster |
| Output reuse: negative | 8 × 3, float64 | 411.6 | 149.8 | 2.75× faster |
| Output reuse: isinf | 8 × 3, float64 | 396.7 | 144.3 | 2.75× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 18,369.5 | 6,679.5 | 2.75× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 533.0 | 193.5 | 2.75× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 18,983.5 | 6,890.5 | 2.76× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 25,410.0 | 9,218.0 | 2.76× faster |
| round.decimals | 3 elements | 2,381.8 | 863.8 | 2.76× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 2,144.5 | 777.5 | 2.76× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 24,454.5 | 8,856.5 | 2.76× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 667.2 | 241.6 | 2.76× faster |
| squeeze | 1 × 3 | 290.1 | 105.0 | 2.76× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,615.0 | 2,031.5 | 2.76× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 4,387.0 | 1,587.0 | 2.76× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 4,576.5 | 1,655.0 | 2.77× faster |
| negative | 3 elements | 343.4 | 124.1 | 2.77× faster |
| random.rand | 3 elements | 501.3 | 181.1 | 2.77× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,090.0 | 393.5 | 2.77× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,116.5 | 403.0 | 2.77× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 947.0 | 341.5 | 2.77× faster |
| Output reuse: hypot | 8 × 3, float64 | 822.0 | 296.2 | 2.78× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 1,042.5 | 375.5 | 2.78× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 938.0 | 337.5 | 2.78× faster |
| Output reuse: isneginf | 512 × 3, float64 | 2,084.5 | 749.4 | 2.78× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 1,008.5 | 362.5 | 2.78× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,584.0 | 2,006.5 | 2.78× faster |
| absolute | 3 elements | 342.6 | 122.9 | 2.79× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,157.0 | 415.0 | 2.79× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 4,389.0 | 1,570.0 | 2.80× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,437.5 | 1,229.0 | 2.80× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 3,914.5 | 1,399.5 | 2.80× faster |
| dot | 1,024 elements | 651.9 | 233.0 | 2.80× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 24,812.0 | 8,866.5 | 2.80× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,458.5 | 1,234.5 | 2.80× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 1,091.5 | 389.5 | 2.80× faster |
| fliplr | 1,024 elements | 353.4 | 126.1 | 2.80× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,234.0 | 1,509.5 | 2.80× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 526.0 | 187.5 | 2.81× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,348.0 | 480.0 | 2.81× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,419.5 | 1,217.5 | 2.81× faster |
| 3D vector absolute value | pre-existing rows | 343.0 | 122.1 | 2.81× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,378.0 | 489.5 | 2.82× faster |
| abs | 3 elements | 343.8 | 122.1 | 2.82× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 24,864.5 | 8,823.5 | 2.82× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 24,705.0 | 8,766.5 | 2.82× faster |
| 2D vector absolute value | pre-existing rows | 342.2 | 121.4 | 2.82× faster |
| Arguments: index range | 512 × 3, float64 | 26,906.8 | 9,542.9 | 2.82× faster |
| sort | 3 elements, non-monotonic | 810.5 | 287.3 | 2.82× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 539.0 | 191.0 | 2.82× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 2,096.2 | 742.2 | 2.82× faster |
| array equiv | 1,024 elements | 1,868.4 | 660.2 | 2.83× faster |
| integer operator.greater | 3 elements, int64 | 414.8 | 146.3 | 2.84× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,332.5 | 1,526.5 | 2.84× faster |
| array equal | 1,024 elements | 1,595.6 | 561.6 | 2.84× faster |
| Output reuse: arccos | 512 × 3, float64 | 9,578.9 | 3,370.7 | 2.84× faster |
| arange | 1,024 elements | 669.6 | 235.6 | 2.84× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 1,121.5 | 394.5 | 2.84× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,629.0 | 573.0 | 2.84× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,312.5 | 1,516.5 | 2.84× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 2,123.5 | 746.5 | 2.84× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 1,097.5 | 385.5 | 2.85× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 700.5 | 246.0 | 2.85× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,326.5 | 1,518.5 | 2.85× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 17,858.5 | 6,266.0 | 2.85× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 3,949.0 | 1,385.0 | 2.85× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,257.5 | 441.0 | 2.85× faster |
| integer positive | 1,024 elements, int64 | 578.6 | 202.9 | 2.85× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,358.0 | 1,528.0 | 2.85× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,112.5 | 390.0 | 2.85× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,329.0 | 465.5 | 2.85× faster |
| Arguments: stack dtype | 8 × 3, float64 | 2,432.2 | 851.2 | 2.86× faster |
| integer operator.absolute | 3 elements, int64 | 350.5 | 122.6 | 2.86× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 17,914.5 | 6,264.0 | 2.86× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 922.4 | 322.4 | 2.86× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,749.0 | 2,357.0 | 2.86× faster |
| diag | 3 elements | 1,006.6 | 351.2 | 2.87× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,331.5 | 464.5 | 2.87× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 4,462.5 | 1,555.5 | 2.87× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,597.5 | 1,600.5 | 2.87× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 968.5 | 336.0 | 2.88× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,366.5 | 474.0 | 2.88× faster |
| 3D vector unary plus | pre-existing rows | 354.2 | 122.8 | 2.88× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,492.0 | 1,210.0 | 2.89× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,385.5 | 1,519.0 | 2.89× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,256.0 | 435.0 | 2.89× faster |
| 2D vector unary plus | pre-existing rows | 353.8 | 122.5 | 2.89× faster |
| around.decimals | 1,024 elements | 3,633.1 | 1,257.7 | 2.89× faster |
| fliplr | 3 elements | 359.7 | 124.5 | 2.89× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,382.5 | 478.0 | 2.89× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 5,174.6 | 1,789.1 | 2.89× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 1,442.5 | 498.5 | 2.89× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 24,409.0 | 8,426.5 | 2.90× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,124.5 | 388.0 | 2.90× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 4,555.0 | 1,571.5 | 2.90× faster |
| isposinf | 1,024 elements | 2,239.2 | 772.0 | 2.90× faster |
| distance | 1,024 elements | 2,553.7 | 878.9 | 2.91× faster |
| column stack | 3 elements | 1,660.6 | 571.4 | 2.91× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,575.0 | 1,574.0 | 2.91× faster |
| integer operator.positive | 3 elements, int64 | 356.4 | 122.6 | 2.91× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 1,113.5 | 383.0 | 2.91× faster |
| argmin | 1,024 elements | 1,112.7 | 382.7 | 2.91× faster |
| Arguments: take wrap | 512 × 3, float64 | 3,209.9 | 1,103.4 | 2.91× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 532.5 | 183.0 | 2.91× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,397.5 | 480.0 | 2.91× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,360.0 | 467.0 | 2.91× faster |
| integer operator.negative | 3 elements, int64 | 376.6 | 129.2 | 2.91× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,476.0 | 506.0 | 2.92× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,631.0 | 1,244.0 | 2.92× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 13,921.5 | 4,769.0 | 2.92× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,426.5 | 1,515.0 | 2.92× faster |
| vstack | 3 elements | 1,863.9 | 636.8 | 2.93× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,587.0 | 1,566.5 | 2.93× faster |
| diag | 32 elements | 1,300.2 | 443.4 | 2.93× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,256.5 | 428.0 | 2.94× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 1,099.0 | 374.0 | 2.94× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 5,019.5 | 1,707.5 | 2.94× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,790.0 | 2,308.0 | 2.94× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,363.5 | 463.0 | 2.94× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 4,450.5 | 1,511.0 | 2.95× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 700.0 | 237.5 | 2.95× faster |
| round.decimals | 1,024 elements | 3,678.1 | 1,247.4 | 2.95× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 954.0 | 323.5 | 2.95× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,559.0 | 1,206.0 | 2.95× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,113.5 | 377.0 | 2.95× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 711.5 | 240.5 | 2.96× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,316.0 | 444.5 | 2.96× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,561.5 | 1,539.5 | 2.96× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,747.0 | 2,276.5 | 2.96× faster |
| flatnonzero | 3 elements | 894.3 | 301.2 | 2.97× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 8,462.0 | 2,849.0 | 2.97× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,117.5 | 376.0 | 2.97× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,266.5 | 426.0 | 2.97× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,326.0 | 445.5 | 2.98× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,710.5 | 2,253.0 | 2.98× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,982.5 | 1,337.0 | 2.98× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 24,940.0 | 8,370.5 | 2.98× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,103.5 | 1,041.5 | 2.98× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 529.5 | 177.5 | 2.98× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,416.0 | 474.5 | 2.98× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 4,512.5 | 1,512.0 | 2.98× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,283.0 | 429.5 | 2.99× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,392.5 | 466.0 | 2.99× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,657.0 | 1,223.5 | 2.99× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,576.0 | 1,195.5 | 2.99× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 1,251.0 | 418.1 | 2.99× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 4,026.5 | 1,345.5 | 2.99× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,261.0 | 420.5 | 3.00× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 8,747.0 | 2,916.5 | 3.00× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,280.5 | 426.5 | 3.00× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,280.0 | 1,425.5 | 3.00× faster |
| unique: return counts | 512 elements | 13,877.4 | 4,620.9 | 3.00× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 598.2 | 199.1 | 3.00× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,686.0 | 1,226.0 | 3.01× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,242.7 | 413.3 | 3.01× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 3,712.5 | 1,234.5 | 3.01× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,137.0 | 378.0 | 3.01× faster |
| vecdot | 1,024 elements | 816.0 | 271.2 | 3.01× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,262.5 | 419.5 | 3.01× faster |
| Array method: prod | 3 elements | 627.9 | 208.6 | 3.01× faster |
| ptp | 1,024 elements | 2,391.6 | 794.5 | 3.01× faster |
| eye | 2 × 2 | 999.1 | 331.6 | 3.01× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,483.5 | 1,486.0 | 3.02× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,232.5 | 408.0 | 3.02× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,285.5 | 1,417.0 | 3.02× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,247.0 | 412.0 | 3.03× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,252.5 | 413.5 | 3.03× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,749.5 | 1,235.0 | 3.04× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,740.5 | 1,231.5 | 3.04× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 7,905.0 | 2,602.0 | 3.04× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 810.0 | 266.0 | 3.05× faster |
| bool | scalar 1,024 | 255.6 | 83.9 | 3.05× faster |
| Arguments: tobytes order | 8 × 3, float64 | 472.4 | 155.0 | 3.05× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 1,013.0 | 332.0 | 3.05× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 3,778.5 | 1,238.0 | 3.05× faster |
| broadcast arrays | 1,024 elements | 1,086.4 | 355.9 | 3.05× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,336.0 | 437.5 | 3.05× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,389.5 | 455.0 | 3.05× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,479.6 | 483.7 | 3.06× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 21,639.0 | 7,068.5 | 3.06× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,242.5 | 405.0 | 3.07× faster |
| expm1 | 1,024 elements | 7,522.3 | 2,447.6 | 3.07× faster |
| operator.matmul | 1,024 elements | 907.0 | 295.0 | 3.07× faster |
| Array method: prod | 1,024 elements | 1,677.3 | 545.5 | 3.07× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,286.5 | 418.0 | 3.08× faster |
| inner | 1,024 elements | 875.4 | 284.2 | 3.08× faster |
| Output reuse: floor divide | 512 × 3, float64 | 13,646.2 | 4,429.0 | 3.08× faster |
| Output reuse: divmod | 512 × 3, float64 | 14,913.4 | 4,837.0 | 3.08× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 4,736.0 | 1,535.0 | 3.09× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,436.5 | 465.5 | 3.09× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,319.0 | 426.0 | 3.10× faster |
| bool | scalar 3 | 255.9 | 82.6 | 3.10× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 2,246.1 | 725.0 | 3.10× faster |
| integer true divide | 3 elements, int64 | 909.2 | 293.3 | 3.10× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,822.0 | 1,231.5 | 3.10× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 21,431.0 | 6,903.5 | 3.10× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 1,116.3 | 359.3 | 3.11× faster |
| rollaxis | 1 × 3 | 621.0 | 199.8 | 3.11× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,334.0 | 429.0 | 3.11× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 19,770.5 | 6,356.0 | 3.11× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 3,699.0 | 1,189.0 | 3.11× faster |
| Output reuse: radians | 512 × 3, float64 | 2,414.5 | 776.1 | 3.11× faster |
| rollaxis | 16 × 64 | 618.2 | 198.5 | 3.11× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,909.5 | 1,255.0 | 3.12× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 762.5 | 244.0 | 3.12× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 2,275.9 | 728.1 | 3.13× faster |
| integer divide | 3 elements, int64 | 909.3 | 290.4 | 3.13× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,481.5 | 1,431.0 | 3.13× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,831.5 | 2,178.5 | 3.14× faster |
| 3D vector negation | pre-existing rows | 363.3 | 115.7 | 3.14× faster |
| trace | 32 × 32 | 992.3 | 315.8 | 3.14× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,490.5 | 1,429.0 | 3.14× faster |
| Arguments: diff order axis | 512 × 3, float64 | 9,520.8 | 3,025.1 | 3.15× faster |
| moveaxis | 16 × 64 | 2,103.3 | 667.8 | 3.15× faster |
| full | 1,024 elements | 956.8 | 303.7 | 3.15× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,333.0 | 422.0 | 3.16× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,395.0 | 441.0 | 3.16× faster |
| 2D vector negation | pre-existing rows | 363.3 | 114.8 | 3.16× faster |
| nanmax | 1,024 elements, finite/NaN | 2,824.0 | 890.9 | 3.17× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,308.0 | 412.5 | 3.17× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 672.1 | 211.6 | 3.18× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,322.0 | 416.0 | 3.18× faster |
| moveaxis | 1 × 3 | 2,116.3 | 665.7 | 3.18× faster |
| isneginf | 1,024 elements | 1,845.3 | 580.4 | 3.18× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,872.5 | 2,159.0 | 3.18× faster |
| integer operator.true divide | 3 elements, int64 | 899.3 | 282.3 | 3.19× faster |
| Output reuse: fmin | 8 × 3, float64 | 665.6 | 208.9 | 3.19× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,467.5 | 460.0 | 3.19× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 1,031.0 | 323.0 | 3.19× faster |
| broadcast arrays | 3 elements | 1,132.1 | 354.5 | 3.19× faster |
| Arguments: take wrap | 8 × 3, float64 | 1,094.5 | 342.7 | 3.19× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 367.1 | 114.9 | 3.19× faster |
| Array protocol: contains | 1,024 int64 elements | 1,823.0 | 570.1 | 3.20× faster |
| ones | 1,024 elements | 1,235.3 | 385.9 | 3.20× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 4,730.0 | 1,476.0 | 3.20× faster |
| array equiv | 3 elements | 1,524.6 | 475.1 | 3.21× faster |
| deg2rad | 1,024 elements | 1,728.5 | 538.3 | 3.21× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 676.6 | 210.7 | 3.21× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 21,042.5 | 6,552.5 | 3.21× faster |
| integer operator.positive | 1,024 elements, int64 | 619.8 | 192.9 | 3.21× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,333.5 | 415.0 | 3.21× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,867.0 | 1,203.0 | 3.21× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 2,040.8 | 634.7 | 3.22× faster |
| array equal | 3 elements | 1,256.6 | 390.3 | 3.22× faster |
| radians | 1,024 elements | 1,731.5 | 536.9 | 3.22× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,006.0 | 1,551.5 | 3.23× faster |
| operator.left shift | 1,024 elements | 743.5 | 230.4 | 3.23× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 3,819.5 | 1,183.0 | 3.23× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 673.8 | 208.6 | 3.23× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,106.0 | 1,271.0 | 3.23× faster |
| squared length | 1,024 elements | 734.5 | 226.9 | 3.24× faster |
| full like | 1,024 elements | 1,131.1 | 348.9 | 3.24× faster |
| Output reuse: fmax | 8 × 3, float64 | 665.6 | 205.3 | 3.24× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,949.1 | 600.9 | 3.24× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,329.5 | 409.5 | 3.25× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,442.5 | 444.0 | 3.25× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,635.5 | 502.8 | 3.25× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,992.0 | 1,531.0 | 3.26× faster |
| linspace: dtype=bool | 512 samples | 7,064.2 | 2,166.3 | 3.26× faster |
| Arguments: index range | 8 × 3, float64 | 2,080.1 | 637.7 | 3.26× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,268.0 | 1,001.0 | 3.26× faster |
| linspace: dtype=float64 | 512 samples | 6,382.7 | 1,950.7 | 3.27× faster |
| Arguments: take clip | 8 × 3, float64 | 1,089.5 | 332.5 | 3.28× faster |
| diff | 3 elements | 1,696.9 | 516.9 | 3.28× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,081.0 | 1,242.0 | 3.29× faster |
| linspace: dtype=int64 | 512 samples | 7,839.8 | 2,384.9 | 3.29× faster |
| in-place power | 3 elements | 464.0 | 141.0 | 3.29× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 3,848.5 | 1,167.5 | 3.30× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,213.5 | 1,575.5 | 3.31× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 7,396.9 | 2,232.0 | 3.31× faster |
| Arguments: unique equal nan | 512 elements | 12,329.5 | 3,711.2 | 3.32× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,357.0 | 408.0 | 3.33× faster |
| cumsum | 1,024 elements | 3,894.2 | 1,170.8 | 3.33× faster |
| Output reuse: clip | 8 × 3, float64 | 1,957.1 | 588.3 | 3.33× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,249.0 | 1,274.5 | 3.33× faster |
| ones like | 1,024 elements | 1,401.4 | 420.1 | 3.34× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 3,924.0 | 1,176.0 | 3.34× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,330.5 | 1,297.5 | 3.34× faster |
| log10 | 1,024 elements | 9,350.5 | 2,800.2 | 3.34× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 3,794.0 | 1,136.0 | 3.34× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,462.5 | 1,632.0 | 3.35× faster |
| Array method: min | 3 elements | 545.1 | 162.8 | 3.35× faster |
| Arguments: reshape copy | 8 × 3, float64 | 1,208.7 | 360.5 | 3.35× faster |
| trace | 1 × 3 | 977.3 | 291.1 | 3.36× faster |
| take | 3 elements | 852.8 | 253.9 | 3.36× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,276.5 | 1,271.0 | 3.36× faster |
| Array method: max | 3 elements | 536.2 | 159.2 | 3.37× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,453.5 | 1,619.0 | 3.37× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 1,144.7 | 339.7 | 3.37× faster |
| Array protocol: reversed | 1,024 int64 elements | 26,300.7 | 7,784.3 | 3.38× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,347.0 | 398.0 | 3.38× faster |
| Output reuse: expm1 | 512 × 3, float64 | 11,584.3 | 3,420.3 | 3.39× faster |
| Array method: sum | 1,024 elements | 769.9 | 227.2 | 3.39× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 3,832.5 | 1,130.0 | 3.39× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,421.0 | 418.5 | 3.40× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,253.0 | 1,252.5 | 3.40× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,384.0 | 1,290.0 | 3.40× faster |
| in-place floor divide | 3 elements | 1,009.5 | 297.0 | 3.40× faster |
| where(condition): 2d | 512 × 2 | 5,489.6 | 1,612.2 | 3.41× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,326.5 | 389.0 | 3.41× faster |
| ix  | 3 elements | 1,995.1 | 583.7 | 3.42× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,436.5 | 420.0 | 3.42× faster |
| Arguments: clip bounds | 512 × 3, float64 | 2,775.0 | 811.3 | 3.42× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,495.5 | 436.5 | 3.43× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 4,241.0 | 1,237.5 | 3.43× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,134.5 | 1,496.5 | 3.43× faster |
| ix  | 1,024 elements | 2,063.6 | 601.3 | 3.43× faster |
| Arguments: clip aliases | 512 × 3, float64 | 3,201.6 | 932.8 | 3.43× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,281.5 | 1,246.0 | 3.44× faster |
| Output reuse: log10 | 512 × 3, float64 | 13,661.1 | 3,971.2 | 3.44× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,838.5 | 1,403.5 | 3.45× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,602.0 | 464.5 | 3.45× faster |
| Output reuse: copysign | 8 × 3, float64 | 638.3 | 184.8 | 3.45× faster |
| Arguments: stack axis | 8 × 3, float64 | 2,518.9 | 729.0 | 3.46× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,168.5 | 1,494.5 | 3.46× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,465.5 | 423.5 | 3.46× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 18,430.0 | 5,323.5 | 3.46× faster |
| stack | 1,024 elements | 2,835.1 | 817.6 | 3.47× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 2,013.3 | 579.5 | 3.47× faster |
| Output reuse: sum | 512 × 3, float64 | 9,154.0 | 2,634.3 | 3.47× faster |
| eye | 32 × 32 | 1,474.6 | 424.1 | 3.48× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,153.5 | 331.5 | 3.48× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,030.5 | 1,444.0 | 3.48× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,855.0 | 1,392.5 | 3.49× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 6,158.0 | 1,763.0 | 3.49× faster |
| Output reuse: fmax | 512 × 3, float64 | 1,403.8 | 401.5 | 3.50× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,151.0 | 329.0 | 3.50× faster |
| nanmin | 1,024 elements, finite/NaN | 2,827.2 | 807.3 | 3.50× faster |
| variable-count repeat | 512 elements, float64, contiguous | 14,983.0 | 4,276.5 | 3.50× faster |
| all | 1,024 elements | 2,271.4 | 648.2 | 3.50× faster |
| Arguments: searchsorted right | 512 elements | 1,060.9 | 302.5 | 3.51× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 6,155.0 | 1,755.0 | 3.51× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,471.5 | 418.5 | 3.52× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,219.0 | 1,198.0 | 3.52× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,471.5 | 417.5 | 3.52× faster |
| Array method: any | 3 elements | 1,133.5 | 321.1 | 3.53× faster |
| variable-count repeat | 512 elements, float64, reversed | 16,050.0 | 4,535.0 | 3.54× faster |
| sin out | 512 elements | 3,991.5 | 1,125.7 | 3.55× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 1,143.7 | 322.1 | 3.55× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 4,124.5 | 1,161.5 | 3.55× faster |
| sum method: out | 8 × 4 × 3, float64 | 1,907.5 | 537.0 | 3.55× faster |
| intp | scalar 1,024 | 289.6 | 81.5 | 3.55× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,330.5 | 374.0 | 3.56× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,358.0 | 1,223.5 | 3.56× faster |
| outer | 1,024 elements | 12,342.8 | 3,464.7 | 3.56× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 1,150.0 | 322.5 | 3.57× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,028.0 | 1,410.0 | 3.57× faster |
| variable-count repeat | 512 elements, int64, contiguous | 15,083.5 | 4,226.0 | 3.57× faster |
| intp | scalar 3 | 290.3 | 81.3 | 3.57× faster |
| linspace: retstep=True | 512 samples | 5,946.3 | 1,662.6 | 3.58× faster |
| variable-count repeat | 512 elements, int64, reversed | 15,747.5 | 4,393.5 | 3.58× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,909.5 | 1,090.0 | 3.59× faster |
| Output reuse: fmin | 512 × 3, float64 | 1,421.5 | 396.3 | 3.59× faster |
| cos | 1,024 elements | 7,571.7 | 2,110.1 | 3.59× faster |
| int64 | scalar 1,024 | 291.8 | 81.2 | 3.59× faster |
| int64 | scalar 3 | 293.1 | 81.3 | 3.61× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 21,606.5 | 5,985.5 | 3.61× faster |
| sin | 1,024 elements | 6,819.6 | 1,889.0 | 3.61× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 19,971.0 | 5,528.5 | 3.61× faster |
| logical or | 1,024 elements | 1,594.6 | 440.8 | 3.62× faster |
| Output reuse: cos | 512 × 3, float64 | 10,677.4 | 2,946.8 | 3.62× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,613.5 | 996.5 | 3.63× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,615.5 | 445.5 | 3.63× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,543.5 | 425.0 | 3.63× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,538.0 | 423.0 | 3.64× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 21,996.0 | 6,049.5 | 3.64× faster |
| Output reuse: maximum | 512 × 3, float64 | 1,412.4 | 387.7 | 3.64× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 27,787.0 | 7,625.5 | 3.64× faster |
| Output reuse: minimum | 8 × 3, float64 | 679.0 | 186.0 | 3.65× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,898.5 | 1,337.5 | 3.66× faster |
| Output reuse: minimum | 512 × 3, float64 | 1,398.5 | 381.5 | 3.67× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,557.5 | 1,241.5 | 3.67× faster |
| Output reuse: ptp | 8 × 3, float64 | 3,391.2 | 923.1 | 3.67× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,347.0 | 366.0 | 3.68× faster |
| Output reuse: stack | 8 × 3, float64 | 2,493.1 | 676.5 | 3.69× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,565.5 | 1,238.0 | 3.69× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,709.8 | 462.7 | 3.70× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,628.0 | 1,523.0 | 3.70× faster |
| Output reuse: maximum | 8 × 3, float64 | 686.4 | 185.7 | 3.70× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,598.0 | 1,240.5 | 3.71× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,702.5 | 1,536.0 | 3.71× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,572.5 | 1,231.5 | 3.71× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 19,678.0 | 5,299.5 | 3.71× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,700.0 | 1,532.5 | 3.72× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,676.0 | 1,524.5 | 3.72× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,003.5 | 1,343.0 | 3.73× faster |
| cross | 1,024 × 3 | 23,926.7 | 6,418.6 | 3.73× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,789.5 | 1,284.5 | 3.73× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,590.5 | 1,230.5 | 3.73× faster |
| Arguments: fromiter count | 512 Python integers | 10,413.5 | 2,780.3 | 3.75× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,794.0 | 1,009.5 | 3.76× faster |
| Output reuse: positive | 512 × 3, float64 | 1,015.2 | 270.0 | 3.76× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 21,726.0 | 5,769.5 | 3.77× faster |
| vector norm: ord=0, axis=0 | 512 elements | 3,878.5 | 1,028.1 | 3.77× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,843.5 | 1,280.5 | 3.78× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,822.5 | 1,274.5 | 3.78× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,651.5 | 1,228.0 | 3.79× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 19,071.0 | 5,025.5 | 3.79× faster |
| Array protocol: iter | 1,024 int64 elements | 28,976.4 | 7,634.2 | 3.80× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 3,678.5 | 969.0 | 3.80× faster |
| ravel multi index | 3 elements | 1,022.0 | 269.0 | 3.80× faster |
| Output reuse: sin | 512 × 3, float64 | 10,360.2 | 2,725.0 | 3.80× faster |
| Arguments: index tuple | 8 × 3, float64 | 1,628.7 | 427.9 | 3.81× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 9,697.7 | 2,545.4 | 3.81× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 2,436.9 | 638.9 | 3.81× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 1,140.5 | 299.0 | 3.81× faster |
| Output reuse: argmax | 8 × 3, float64 | 1,016.3 | 266.2 | 3.82× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,823.0 | 1,262.5 | 3.82× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,496.0 | 391.0 | 3.83× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,731.7 | 452.5 | 3.83× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,766.3 | 461.2 | 3.83× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 6,762.5 | 1,761.5 | 3.84× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,515.0 | 394.0 | 3.85× faster |
| Output reuse: round | 512 × 3, float64 | 1,537.6 | 398.7 | 3.86× faster |
| in-place left shift | 1,024 elements | 1,323.0 | 343.0 | 3.86× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 12,396.0 | 3,213.5 | 3.86× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 2,414.0 | 625.5 | 3.86× faster |
| Arguments: index tuple | 512 × 3, float64 | 1,614.1 | 417.6 | 3.87× faster |
| bincount | 1,024 elements | 1,283.3 | 331.6 | 3.87× faster |
| Output reuse: degrees | 512 × 3, float64 | 2,412.2 | 622.1 | 3.88× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,011.5 | 1,291.5 | 3.88× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 7,087.5 | 1,825.5 | 3.88× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,574.0 | 1,433.0 | 3.89× faster |
| argwhere | 1,024 elements | 5,521.4 | 1,419.0 | 3.89× faster |
| hstack | 1,024 elements | 2,208.1 | 566.2 | 3.90× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,774.0 | 1,224.0 | 3.90× faster |
| fromiter | 1,024 elements | 19,997.4 | 5,125.3 | 3.90× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,569.0 | 1,427.0 | 3.90× faster |
| Output reuse: greater equal | 8 × 3, float64 | 657.1 | 168.3 | 3.90× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 3,439.0 | 880.7 | 3.90× faster |
| 2D vector addition | indexed row, tuple as right operand | 873.8 | 223.5 | 3.91× faster |
| Output reuse: less | 8 × 3, float64 | 658.2 | 168.2 | 3.91× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 3,429.3 | 876.2 | 3.91× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,543.5 | 394.0 | 3.92× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 13,671.5 | 3,489.5 | 3.92× faster |
| Output reuse: tan | 512 × 3, float64 | 11,108.9 | 2,831.5 | 3.92× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,085.5 | 1,295.5 | 3.93× faster |
| vecdot | 3 elements | 719.2 | 183.2 | 3.93× faster |
| Output reuse: equal | 8 × 3, float64 | 666.2 | 169.6 | 3.93× faster |
| Output reuse: greater | 8 × 3, float64 | 658.7 | 167.4 | 3.93× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 2,345.3 | 596.0 | 3.94× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 2,040.9 | 516.9 | 3.95× faster |
| Output reuse: less equal | 8 × 3, float64 | 645.7 | 163.5 | 3.95× faster |
| Output reuse: argmin | 8 × 3, float64 | 1,019.6 | 257.9 | 3.95× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 5,468.0 | 1,380.0 | 3.96× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 5,355.5 | 1,351.5 | 3.96× faster |
| Output reuse: copysign | 512 × 3, float64 | 1,880.9 | 473.9 | 3.97× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,525.0 | 384.0 | 3.97× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 12,858.0 | 3,237.5 | 3.97× faster |
| 2D vector addition | indexed row, tuple as left operand | 872.8 | 219.4 | 3.98× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 1,496.0 | 376.0 | 3.98× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 13,899.5 | 3,490.0 | 3.98× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,770.5 | 1,197.0 | 3.99× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 865.2 | 216.3 | 4.00× faster |
| degrees | 1,024 elements | 1,734.6 | 433.4 | 4.00× faster |
| full like | 3 elements | 867.5 | 216.7 | 4.00× faster |
| Output reuse: not equal | 8 × 3, float64 | 680.4 | 169.8 | 4.01× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,971.5 | 1,240.0 | 4.01× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,391.5 | 347.0 | 4.01× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 2,765.0 | 689.5 | 4.01× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 892.8 | 222.6 | 4.01× faster |
| Output reuse: logical not | 512 × 3, float64 | 1,495.5 | 372.8 | 4.01× faster |
| expand dims | 3 elements | 1,307.8 | 325.9 | 4.01× faster |
| identity | 2 × 2 | 1,417.6 | 353.2 | 4.01× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,994.5 | 1,490.5 | 4.02× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,225.5 | 304.0 | 4.03× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 12,646.5 | 3,133.5 | 4.04× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 855.8 | 211.9 | 4.04× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 883.1 | 218.4 | 4.04× faster |
| full | 3 elements | 700.1 | 173.1 | 4.04× faster |
| stack | 3 elements | 2,059.9 | 509.1 | 4.05× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 4,299.7 | 1,062.2 | 4.05× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 868.5 | 214.3 | 4.05× faster |
| rad2deg | 1,024 elements | 1,732.4 | 427.1 | 4.06× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,435.0 | 353.5 | 4.06× faster |
| positive | 1,024 elements | 804.7 | 198.1 | 4.06× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,868.0 | 1,444.0 | 4.06× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 5,680.0 | 1,397.0 | 4.07× faster |
| broadcast shapes | 3 elements | 1,129.0 | 277.6 | 4.07× faster |
| 3D vector addition | indexed row, tuple as right operand | 918.7 | 225.7 | 4.07× faster |
| broadcast shapes | 1,024 elements | 1,131.6 | 278.0 | 4.07× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,695.5 | 416.5 | 4.07× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,328.0 | 326.0 | 4.07× faster |
| expand dims | 1,024 elements | 1,328.9 | 325.7 | 4.08× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 13,568.0 | 3,324.0 | 4.08× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 1,299.9 | 317.6 | 4.09× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 893.2 | 218.2 | 4.09× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 13,931.5 | 3,398.0 | 4.10× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,217.5 | 1,028.5 | 4.10× faster |
| meshgrid | two 32-element vectors | 11,687.1 | 2,848.8 | 4.10× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 899.1 | 219.1 | 4.10× faster |
| tan | 1,024 elements | 8,079.2 | 1,968.7 | 4.10× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 3,628.8 | 883.9 | 4.11× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,696.5 | 1,384.5 | 4.11× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,365.5 | 1,061.0 | 4.11× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 12,906.0 | 3,135.0 | 4.12× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 19,616.0 | 4,753.0 | 4.13× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 1,311.7 | 317.2 | 4.14× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 5,275.5 | 1,275.5 | 4.14× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 12,668.5 | 3,061.0 | 4.14× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,685.5 | 406.5 | 4.15× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 4,252.5 | 1,025.0 | 4.15× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 4,312.4 | 1,036.3 | 4.16× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 4,234.0 | 1,017.0 | 4.16× faster |
| Array protocol: iter | 3 int64 elements | 573.4 | 137.7 | 4.16× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 2,974.3 | 713.9 | 4.17× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 5,693.5 | 1,366.5 | 4.17× faster |
| 3D vector addition | indexed row, tuple as left operand | 921.7 | 221.2 | 4.17× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 12,050.5 | 2,892.0 | 4.17× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 918.1 | 220.0 | 4.17× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 902.1 | 215.8 | 4.18× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,242.5 | 1,492.5 | 4.18× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 922.5 | 220.3 | 4.19× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 12,938.5 | 3,088.5 | 4.19× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 12,743.5 | 3,033.0 | 4.20× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 3,336.5 | 793.5 | 4.20× faster |
| linalg.norm | 1,024 elements | 1,318.5 | 313.5 | 4.21× faster |
| clip | 1,024 elements | 2,450.2 | 582.2 | 4.21× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,376.5 | 1,277.0 | 4.21× faster |
| Arguments: searchsorted right | 8 elements | 1,020.3 | 242.3 | 4.21× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 929.8 | 220.8 | 4.21× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 12,252.5 | 2,905.5 | 4.22× faster |
| Output reuse: right shift | 8 × 3, int64 | 730.5 | 172.3 | 4.24× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,401.0 | 330.0 | 4.25× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,123.5 | 1,441.5 | 4.25× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 5,432.0 | 1,277.5 | 4.25× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,416.0 | 333.0 | 4.25× faster |
| Arguments: index memoryview | 512 × 3, float64 | 7,401.2 | 1,740.1 | 4.25× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,487.0 | 1,053.5 | 4.26× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 913.2 | 214.3 | 4.26× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 13,937.6 | 3,267.2 | 4.27× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 5,281.5 | 1,238.0 | 4.27× faster |
| amin | 1,024 elements | 1,551.2 | 363.6 | 4.27× faster |
| identity | 32 × 32 | 1,921.0 | 448.8 | 4.28× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 7,840.0 | 1,831.5 | 4.28× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,399.0 | 326.5 | 4.28× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 5,539.5 | 1,291.0 | 4.29× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,899.0 | 908.0 | 4.29× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,362.5 | 317.0 | 4.30× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,465.5 | 1,271.5 | 4.30× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,431.0 | 1,263.0 | 4.30× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 13,333.0 | 3,100.5 | 4.30× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,993.0 | 1,626.0 | 4.30× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,506.0 | 350.0 | 4.30× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 14,746.5 | 3,425.5 | 4.30× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 1,132.5 | 263.0 | 4.31× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 13,163.0 | 3,051.5 | 4.31× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 4,282.8 | 992.2 | 4.32× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,842.5 | 1,583.5 | 4.32× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,404.0 | 324.5 | 4.33× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,468.0 | 1,032.5 | 4.33× faster |
| Array method: any | 1,024 elements | 1,391.8 | 321.6 | 4.33× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 7,718.0 | 1,780.0 | 4.34× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,249.5 | 1,210.5 | 4.34× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 12,221.5 | 2,816.0 | 4.34× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 4,191.0 | 965.5 | 4.34× faster |
| around | 1,024 elements | 1,401.6 | 322.2 | 4.35× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 723.6 | 166.0 | 4.36× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,513.5 | 576.5 | 4.36× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 721.8 | 165.5 | 4.36× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,425.5 | 326.0 | 4.37× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 14,640.0 | 3,347.0 | 4.37× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,265.5 | 973.0 | 4.38× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 6,737.0 | 1,534.0 | 4.39× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 14,926.0 | 3,397.0 | 4.39× faster |
| Output reuse: left shift | 8 × 3, int64 | 729.3 | 165.7 | 4.40× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 13,285.5 | 3,018.0 | 4.40× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,597.0 | 588.5 | 4.41× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 725.2 | 164.1 | 4.42× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 12,336.5 | 2,790.5 | 4.42× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,895.0 | 881.0 | 4.42× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,332.0 | 1,205.5 | 4.42× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 23,625.0 | 5,334.5 | 4.43× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 4,274.0 | 964.5 | 4.43× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 23,566.0 | 5,310.0 | 4.44× faster |
| integer pow | 1,024 elements, int64 | 2,358.1 | 531.3 | 4.44× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,460.5 | 1,229.5 | 4.44× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,435.0 | 323.0 | 4.44× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 14,709.0 | 3,306.0 | 4.45× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,449.0 | 550.0 | 4.45× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 797.0 | 178.5 | 4.46× faster |
| integer power | 1,024 elements, int64 | 2,359.1 | 527.9 | 4.47× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 23,225.0 | 5,195.0 | 4.47× faster |
| matmul | 3 elements | 725.3 | 162.2 | 4.47× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,415.5 | 316.5 | 4.47× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 23,115.0 | 5,154.0 | 4.48× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,494.0 | 556.0 | 4.49× faster |
| interp | 1,024 elements | 7,312.7 | 1,629.5 | 4.49× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 12,041.5 | 2,682.5 | 4.49× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,117.0 | 248.5 | 4.49× faster |
| repeat | 3 elements | 879.2 | 195.5 | 4.50× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 23,033.5 | 5,121.5 | 4.50× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,129.0 | 251.0 | 4.50× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 4,396.1 | 977.2 | 4.50× faster |
| 2D vector addition | existing row, tuple as right operand | 677.0 | 150.2 | 4.51× faster |
| amax | 1,024 elements | 1,564.1 | 346.8 | 4.51× faster |
| determinant | 32 × 32 | 9,772.4 | 2,165.1 | 4.51× faster |
| broadcast to | 3 elements | 2,093.8 | 463.3 | 4.52× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,428.0 | 315.5 | 4.53× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 6,182.0 | 1,362.5 | 4.54× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,739.5 | 603.5 | 4.54× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,794.5 | 615.0 | 4.54× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 13,936.5 | 3,067.0 | 4.54× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,511.0 | 332.5 | 4.54× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,596.0 | 570.0 | 4.55× faster |
| Output reuse: remainder | 512 × 3, float64 | 12,131.3 | 2,663.5 | 4.55× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,126.0 | 247.0 | 4.56× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,310.5 | 287.0 | 4.57× faster |
| Output reuse: take | 512 × 3, float64 | 3,779.9 | 825.9 | 4.58× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 23,507.5 | 5,136.0 | 4.58× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,706.0 | 590.5 | 4.58× faster |
| broadcast to | 1,024 elements | 2,153.9 | 470.0 | 4.58× faster |
| Output reuse: std | 512 × 3, float64 | 30,530.6 | 6,652.2 | 4.59× faster |
| Output reuse: mean | 512 × 3, float64 | 11,888.3 | 2,587.9 | 4.59× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,037.5 | 1,313.0 | 4.60× faster |
| linalg.det | 32 × 32 | 9,795.8 | 2,129.2 | 4.60× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,765.5 | 600.0 | 4.61× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 22,778.5 | 4,937.0 | 4.61× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 4,667.5 | 1,011.0 | 4.62× faster |
| integer operator.power | 1,024 elements, int64 | 2,436.3 | 527.5 | 4.62× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,921.0 | 1,281.5 | 4.62× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 4,446.0 | 962.0 | 4.62× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 14,247.5 | 3,077.0 | 4.63× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 23,152.5 | 5,000.0 | 4.63× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,419.5 | 306.5 | 4.63× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,631.0 | 567.5 | 4.64× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 930.4 | 200.5 | 4.64× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,740.0 | 590.0 | 4.64× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,725.5 | 586.5 | 4.65× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,811.5 | 603.5 | 4.66× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,789.0 | 598.5 | 4.66× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 5,709.8 | 1,221.9 | 4.67× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,876.5 | 615.5 | 4.67× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 1,137.5 | 243.0 | 4.68× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,788.0 | 595.0 | 4.69× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,928.7 | 411.6 | 4.69× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,548.5 | 542.0 | 4.70× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 678.5 | 144.2 | 4.71× faster |
| 2D vector addition | existing row, tuple as left operand | 681.8 | 144.9 | 4.71× faster |
| 3D vector addition | existing row, tuple as right operand | 712.0 | 151.3 | 4.71× faster |
| 2D vector subtraction | existing row, tuple as left operand | 676.6 | 143.7 | 4.71× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,033.5 | 1,068.5 | 4.71× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 680.3 | 144.3 | 4.71× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 14,229.5 | 3,013.5 | 4.72× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,423.5 | 513.0 | 4.72× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 6,432.0 | 1,361.5 | 4.72× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,509.5 | 531.0 | 4.73× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 26,115.5 | 5,525.5 | 4.73× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,834.0 | 388.0 | 4.73× faster |
| count nonzero | 1,024 elements | 784.8 | 166.0 | 4.73× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,948.2 | 412.0 | 4.73× faster |
| Arguments: std correction | 512 × 3, float64 | 30,465.3 | 6,442.3 | 4.73× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 26,174.0 | 5,529.5 | 4.73× faster |
| array split | 1,024 elements | 5,750.4 | 1,213.7 | 4.74× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,769.0 | 584.0 | 4.74× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 9,620.0 | 2,027.4 | 4.74× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,339.0 | 282.0 | 4.75× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,912.0 | 612.5 | 4.75× faster |
| fabs | 1,024 elements | 1,790.0 | 376.5 | 4.75× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,651.5 | 557.5 | 4.76× faster |
| Arguments: std dtype | 512 × 3, float64 | 30,487.6 | 6,409.8 | 4.76× faster |
| where | 3 elements | 804.2 | 169.0 | 4.76× faster |
| Arguments: std ddof | 512 × 3, float64 | 30,551.4 | 6,419.1 | 4.76× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,947.0 | 1,039.0 | 4.76× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,483.5 | 521.5 | 4.76× faster |
| prod | 1,024 elements | 2,344.0 | 491.7 | 4.77× faster |
| linspace: endpoint=False | 512 samples | 5,389.6 | 1,130.3 | 4.77× faster |
| Output reuse: argmin | 512 × 3, float64 | 4,161.4 | 872.3 | 4.77× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 692.2 | 144.9 | 4.78× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,840.0 | 594.0 | 4.78× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 14,295.5 | 2,989.5 | 4.78× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 2,486.5 | 519.5 | 4.79× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 687.4 | 143.6 | 4.79× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,122.5 | 860.0 | 4.79× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,803.0 | 584.0 | 4.80× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 1,183.5 | 246.5 | 4.80× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,725.0 | 566.5 | 4.81× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 663.6 | 137.8 | 4.82× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,713.5 | 563.0 | 4.82× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,539.0 | 526.5 | 4.82× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,569.0 | 532.5 | 4.82× faster |
| 2D vector subtraction | existing row, tuple as right operand | 674.7 | 139.7 | 4.83× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 6,604.5 | 1,365.0 | 4.84× faster |
| array split | 3 elements | 4,984.7 | 1,030.0 | 4.84× faster |
| round | 1,024 elements | 1,351.8 | 279.2 | 4.84× faster |
| in-place bitwise or | 1,024 elements | 1,332.0 | 275.0 | 4.84× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,179.5 | 243.5 | 4.84× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,903.3 | 392.8 | 4.85× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 1,362.1 | 281.0 | 4.85× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,949.5 | 608.0 | 4.85× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,691.5 | 967.0 | 4.85× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 4,390.5 | 904.5 | 4.85× faster |
| 3D vector addition | existing row, tuple as left operand | 711.2 | 146.3 | 4.86× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 1,176.5 | 242.0 | 4.86× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,254.5 | 257.5 | 4.87× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,638.5 | 541.5 | 4.87× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,285.5 | 879.5 | 4.87× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,914.5 | 598.0 | 4.87× faster |
| in-place bitwise and | 1,024 elements | 1,260.5 | 258.5 | 4.88× faster |
| unique: return index | 512 elements | 15,625.5 | 3,203.6 | 4.88× faster |
| split | 1,024 elements | 6,351.0 | 1,300.8 | 4.88× faster |
| interp.unordered | 1,024 elements | 61,728.7 | 12,632.6 | 4.89× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 983.5 | 201.0 | 4.89× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 713.2 | 145.6 | 4.90× faster |
| Output reuse: var | 512 × 3, float64 | 29,488.2 | 6,019.8 | 4.90× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 713.7 | 145.6 | 4.90× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,246.0 | 254.0 | 4.91× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 5,847.5 | 1,189.0 | 4.92× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,957.0 | 600.5 | 4.92× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,645.0 | 537.0 | 4.93× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,218.0 | 247.0 | 4.93× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,195.0 | 242.0 | 4.94× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 10,425.9 | 2,111.1 | 4.94× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,192.5 | 1,253.5 | 4.94× faster |
| 3D vector subtraction | existing row, tuple as left operand | 717.1 | 145.0 | 4.95× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 5,880.0 | 1,187.5 | 4.95× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,676.5 | 540.0 | 4.96× faster |
| integer operator.matmul | 3 elements, int64 | 700.7 | 141.1 | 4.97× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,200.0 | 241.5 | 4.97× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,589.0 | 521.0 | 4.97× faster |
| Arguments: var correction | 512 × 3, float64 | 29,419.6 | 5,919.1 | 4.97× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,763.5 | 556.0 | 4.97× faster |
| Arguments: prod dtype | 512 × 3, float64 | 9,545.8 | 1,919.9 | 4.97× faster |
| meshgrid | two 3-element vectors | 10,721.8 | 2,156.2 | 4.97× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,741.5 | 550.5 | 4.98× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,712.0 | 543.5 | 4.99× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 697.0 | 139.6 | 4.99× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,669.5 | 534.5 | 4.99× faster |
| Output reuse: stack | 512 × 3, float64 | 7,370.3 | 1,475.0 | 5.00× faster |
| Output reuse: logical xor | 512 × 3, float64 | 2,095.7 | 419.4 | 5.00× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 18,309.4 | 3,663.9 | 5.00× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 2,795.5 | 559.0 | 5.00× faster |
| Arguments: full like shape | 8 × 3, float64 | 1,419.5 | 283.5 | 5.01× faster |
| Arguments: diff order axis | 8 × 3, float64 | 4,080.2 | 814.8 | 5.01× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,781.0 | 555.0 | 5.01× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,784.0 | 555.0 | 5.02× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 924.0 | 184.0 | 5.02× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,134.0 | 823.0 | 5.02× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 1,176.5 | 234.0 | 5.03× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,630.0 | 523.0 | 5.03× faster |
| 3D vector subtraction | existing row, tuple as right operand | 708.8 | 140.9 | 5.03× faster |
| split | 3 elements | 5,541.2 | 1,101.2 | 5.03× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,853.5 | 567.0 | 5.03× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,140.0 | 1,220.0 | 5.03× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 27,011.0 | 5,366.5 | 5.03× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,469.0 | 490.5 | 5.03× faster |
| Array method: sum | 3 elements | 528.3 | 104.8 | 5.04× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,558.0 | 507.0 | 5.05× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,206.5 | 239.0 | 5.05× faster |
| Arguments: ones like shape | 8 × 3, float64 | 1,433.2 | 283.9 | 5.05× faster |
| Arguments: var ddof | 512 × 3, float64 | 29,688.4 | 5,868.3 | 5.06× faster |
| Arguments: var dtype | 512 × 3, float64 | 29,404.0 | 5,810.9 | 5.06× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,866.5 | 564.5 | 5.08× faster |
| flatnonzero | 1,024 elements | 3,417.8 | 673.0 | 5.08× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,765.5 | 544.5 | 5.08× faster |
| nonzero | 1,024 elements | 2,922.0 | 574.0 | 5.09× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 942.5 | 185.0 | 5.09× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 27,474.5 | 5,385.0 | 5.10× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 2,598.0 | 508.0 | 5.11× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,222.5 | 239.0 | 5.12× faster |
| array | 1,024 elements | 29,956.1 | 5,855.7 | 5.12× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,451.5 | 478.0 | 5.13× faster |
| std | 1,024 elements | 10,942.6 | 2,132.8 | 5.13× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 947.5 | 184.5 | 5.14× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,176.5 | 229.0 | 5.14× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,869.0 | 558.0 | 5.14× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,292.0 | 834.5 | 5.14× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 5,479.0 | 1,062.5 | 5.16× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,671.5 | 517.5 | 5.16× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,865.5 | 555.0 | 5.16× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 3,545.2 | 686.6 | 5.16× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,643.0 | 318.0 | 5.17× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,000.0 | 967.0 | 5.17× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,798.0 | 541.0 | 5.17× faster |
| searchsorted | 3 elements | 881.5 | 170.2 | 5.18× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,868.5 | 552.5 | 5.19× faster |
| Output reuse: cumprod | 512 × 3, float64 | 8,797.8 | 1,692.9 | 5.20× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,729.0 | 525.0 | 5.20× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 5,426.0 | 1,043.5 | 5.20× faster |
| Array protocol: repr | 1,024 int64 elements | 30,512.3 | 5,865.1 | 5.20× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,920.5 | 561.0 | 5.21× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 982.0 | 188.5 | 5.21× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,737.5 | 525.0 | 5.21× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,270.0 | 243.5 | 5.22× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,636.5 | 505.0 | 5.22× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,088.0 | 1,161.5 | 5.24× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,053.0 | 963.5 | 5.24× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,714.5 | 517.5 | 5.25× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,092.5 | 1,159.0 | 5.26× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,569.5 | 488.5 | 5.26× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,669.5 | 507.5 | 5.26× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,741.5 | 520.5 | 5.27× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,874.5 | 924.5 | 5.27× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,902.5 | 550.0 | 5.28× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,772.0 | 525.0 | 5.28× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 977.0 | 185.0 | 5.28× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,733.5 | 517.5 | 5.28× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,953.5 | 559.0 | 5.28× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,775.0 | 525.0 | 5.29× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,963.0 | 559.0 | 5.30× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 3,342.3 | 630.5 | 5.30× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 5,954.5 | 1,122.5 | 5.30× faster |
| arctan2 | 1,024 elements | 16,650.0 | 3,133.6 | 5.31× faster |
| Arguments: array split axis | 512 × 3, float64 | 5,340.8 | 1,005.0 | 5.31× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,592.0 | 487.5 | 5.32× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 5,757.5 | 1,082.5 | 5.32× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 5,873.0 | 1,102.0 | 5.33× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 41,235.5 | 7,737.0 | 5.33× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,763.5 | 518.5 | 5.33× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,768.5 | 519.0 | 5.33× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,710.5 | 508.0 | 5.34× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,832.5 | 530.0 | 5.34× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,279.0 | 1,174.5 | 5.35× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,791.0 | 522.0 | 5.35× faster |
| outer | 3 elements | 1,869.3 | 349.6 | 5.35× faster |
| Arguments: array split axis | 8 × 3, float64 | 5,356.3 | 1,001.6 | 5.35× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,840.5 | 530.5 | 5.35× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 4,075.2 | 760.5 | 5.36× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,868.5 | 535.0 | 5.36× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 2,494.0 | 464.5 | 5.37× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,666.0 | 496.5 | 5.37× faster |
| Array method: mean | 1,024 elements | 2,363.6 | 440.0 | 5.37× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,789.5 | 518.5 | 5.38× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,873.0 | 533.5 | 5.39× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,785.0 | 517.0 | 5.39× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 4,010.8 | 742.9 | 5.40× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 5,869.0 | 1,086.5 | 5.40× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 3,045.9 | 562.7 | 5.41× faster |
| in-place bitwise xor | 1,024 elements | 1,344.0 | 247.0 | 5.44× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 1,325.7 | 243.6 | 5.44× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,924.5 | 535.0 | 5.47× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 5,973.0 | 1,092.5 | 5.47× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 3,449.3 | 630.7 | 5.47× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,990.5 | 546.0 | 5.48× faster |
| sinh | 1,024 elements | 13,977.3 | 2,550.5 | 5.48× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,642.5 | 482.0 | 5.48× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,643.0 | 482.0 | 5.48× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,797.5 | 510.0 | 5.49× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,199.0 | 1,130.0 | 5.49× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,076.0 | 923.5 | 5.50× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,789.0 | 870.5 | 5.50× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,261.0 | 1,138.0 | 5.50× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 5,915.5 | 1,075.0 | 5.50× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 2,763.0 | 501.5 | 5.51× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,125.5 | 1,111.5 | 5.51× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 2,815.5 | 510.5 | 5.52× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,369.5 | 1,153.5 | 5.52× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,772.5 | 501.0 | 5.53× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 40,787.5 | 7,364.5 | 5.54× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,178.0 | 1,113.5 | 5.55× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 5,920.0 | 1,065.5 | 5.56× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,744.0 | 493.0 | 5.57× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,925.0 | 525.0 | 5.57× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 2,602.0 | 467.0 | 5.57× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,636.0 | 473.0 | 5.57× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,119.5 | 1,098.0 | 5.57× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,562.5 | 459.5 | 5.58× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,648.0 | 295.0 | 5.59× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,602.5 | 465.5 | 5.59× faster |
| argsort | 3 elements, non-monotonic | 1,144.1 | 204.3 | 5.60× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,815.0 | 502.5 | 5.60× faster |
| around | 3 elements | 984.3 | 175.3 | 5.61× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 5,880.0 | 1,047.0 | 5.62× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 4,799.0 | 854.0 | 5.62× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 4,003.6 | 711.8 | 5.62× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,835.5 | 503.0 | 5.64× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,107.5 | 904.0 | 5.65× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,536.5 | 448.5 | 5.66× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,857.5 | 504.5 | 5.66× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,781.5 | 487.5 | 5.71× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,948.5 | 861.5 | 5.74× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,774.5 | 481.5 | 5.76× faster |
| Output reuse: fabs | 512 × 3, float64 | 2,398.8 | 415.2 | 5.78× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,908.0 | 503.0 | 5.78× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,040.0 | 1,043.5 | 5.79× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,602.5 | 448.5 | 5.80× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,628.0 | 452.0 | 5.81× faster |
| interp.periodic | 3 elements | 8,912.0 | 1,530.0 | 5.82× faster |
| Output reuse: sinh | 512 × 3, float64 | 21,065.4 | 3,616.1 | 5.83× faster |
| sum function: out | 8 × 4 × 3, float64 | 2,918.5 | 499.7 | 5.84× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,864.5 | 488.0 | 5.87× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,591.0 | 441.0 | 5.88× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,781.5 | 473.0 | 5.88× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,816.5 | 478.0 | 5.89× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,672.0 | 453.0 | 5.90× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,618.0 | 442.5 | 5.92× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,684.5 | 453.5 | 5.92× faster |
| argmin | 3 elements | 892.2 | 150.4 | 5.93× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 5,993.8 | 1,009.7 | 5.94× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,097.0 | 858.5 | 5.94× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 4,123.8 | 693.9 | 5.94× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,862.5 | 481.5 | 5.94× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,807.0 | 472.0 | 5.95× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,496.0 | 419.5 | 5.95× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,707.5 | 286.5 | 5.96× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,852.5 | 478.0 | 5.97× faster |
| Arguments: prod dtype | 8 × 3, float64 | 2,524.3 | 422.9 | 5.97× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 4,408.5 | 737.6 | 5.98× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,324.5 | 890.0 | 5.98× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 67,676.1 | 11,307.9 | 5.98× faster |
| Output reuse: cumsum | 512 × 3, float64 | 8,449.7 | 1,409.5 | 5.99× faster |
| operator.matmul | 3 elements | 762.6 | 127.1 | 6.00× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,667.5 | 277.5 | 6.01× faster |
| isclose | 1,024 elements | 16,904.3 | 2,812.2 | 6.01× faster |
| argmax | 3 elements | 902.9 | 150.2 | 6.01× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,937.0 | 488.5 | 6.01× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,527.0 | 416.5 | 6.07× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,791.5 | 459.0 | 6.08× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,460.5 | 897.0 | 6.09× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 68,709.1 | 11,239.8 | 6.11× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,706.5 | 442.5 | 6.12× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,683.0 | 438.5 | 6.12× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,714.0 | 443.5 | 6.12× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,685.0 | 438.5 | 6.12× faster |
| Output reuse: argmax | 512 × 3, float64 | 5,066.8 | 827.3 | 6.12× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,543.5 | 413.5 | 6.15× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,784.0 | 451.0 | 6.17× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,520.5 | 407.5 | 6.19× faster |
| linspace | 1,024 elements | 6,209.2 | 998.8 | 6.22× faster |
| Output reuse: round | 8 × 3, float64 | 992.4 | 159.5 | 6.22× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,855.5 | 458.5 | 6.23× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,582.5 | 414.0 | 6.24× faster |
| zeros like: dtype=bool | 8 elements | 1,243.0 | 199.2 | 6.24× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,871.0 | 459.5 | 6.25× faster |
| inner | 3 elements | 740.0 | 118.2 | 6.26× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,201.5 | 830.5 | 6.26× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 6,677.0 | 1,062.0 | 6.29× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 6,615.5 | 1,048.0 | 6.31× faster |
| Arguments: interp period | 8 elements | 10,286.4 | 1,624.3 | 6.33× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,258.5 | 830.0 | 6.34× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 5,046.5 | 794.5 | 6.35× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 2,518.5 | 396.0 | 6.36× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,655.0 | 413.0 | 6.43× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,588.0 | 402.0 | 6.44× faster |
| Output reuse: vecdot | 512 × 3, float64 | 4,901.7 | 761.0 | 6.44× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,512.5 | 390.0 | 6.44× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,617.0 | 405.5 | 6.45× faster |
| 2D vector cross product | pre-existing rows | 453.1 | 70.0 | 6.47× faster |
| in-place left shift | 3 elements | 981.5 | 151.0 | 6.50× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 3,580.4 | 550.6 | 6.50× faster |
| mod | 1,024 elements | 8,041.5 | 1,236.1 | 6.51× faster |
| zeros like: dtype=int | 8 elements | 1,235.9 | 189.4 | 6.53× faster |
| zeros like: dtype=bool | 512 elements | 1,300.0 | 199.2 | 6.53× faster |
| zeros like: dtype=int | 512 elements | 1,462.8 | 223.7 | 6.54× faster |
| Array method: mean | 3 elements | 2,055.5 | 313.7 | 6.55× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 61,803.0 | 9,421.6 | 6.56× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 8,922.5 | 1,359.5 | 6.56× faster |
| zeros like: dtype=float | 8 elements | 1,242.4 | 189.3 | 6.56× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,336.5 | 813.0 | 6.56× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,552.0 | 388.5 | 6.57× faster |
| ones like | 3 elements | 1,087.4 | 165.1 | 6.59× faster |
| ptp | 3 elements | 2,002.1 | 301.4 | 6.64× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 3,178.3 | 477.3 | 6.66× faster |
| in-place bitwise xor | 3 elements | 947.0 | 142.0 | 6.67× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,182.5 | 777.0 | 6.67× faster |
| in-place right shift | 3 elements | 971.0 | 145.5 | 6.67× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 9,109.5 | 1,363.5 | 6.68× faster |
| tile | 1,024 elements | 2,844.6 | 425.4 | 6.69× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 8,856.5 | 1,323.5 | 6.69× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 2,845.6 | 425.1 | 6.69× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 7,232.5 | 1,080.0 | 6.70× faster |
| Array method: all | 3 elements | 1,158.9 | 172.9 | 6.70× faster |
| Output reuse: ptp | 512 × 3, float64 | 37,066.5 | 5,515.3 | 6.72× faster |
| in-place bitwise or | 3 elements | 956.5 | 142.0 | 6.74× faster |
| zeros like: dtype=float | 512 elements | 1,478.6 | 218.9 | 6.75× faster |
| in-place bitwise and | 3 elements | 954.0 | 141.0 | 6.77× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 63,268.6 | 9,344.2 | 6.77× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,582.5 | 380.5 | 6.79× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 2,870.4 | 422.4 | 6.80× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 28,283.7 | 4,156.4 | 6.80× faster |
| remainder | 1,024 elements | 8,421.5 | 1,236.1 | 6.81× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 9,153.5 | 1,342.5 | 6.82× faster |
| Arguments: clip aliases | 8 × 3, float64 | 2,374.2 | 347.8 | 6.83× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 8,788.5 | 1,287.0 | 6.83× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 9,152.5 | 1,340.0 | 6.83× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 8,852.0 | 1,295.5 | 6.83× faster |
| sum | 1,024 elements | 1,644.1 | 240.2 | 6.84× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 7,227.5 | 1,053.5 | 6.86× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 9,414.9 | 1,369.3 | 6.88× faster |
| nansum | 1,024 elements, finite/NaN | 6,932.1 | 1,008.2 | 6.88× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 6,706.0 | 968.8 | 6.92× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 9,024.5 | 1,300.0 | 6.94× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,870.0 | 268.5 | 6.96× faster |
| ravel multi index | 1,024 elements | 5,938.4 | 847.9 | 7.00× faster |
| Output reuse: all | 512 × 3, float64 | 8,655.2 | 1,233.7 | 7.02× faster |
| in-place mod | 3 elements | 991.5 | 140.0 | 7.08× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 17,757.5 | 2,491.0 | 7.13× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 4,357.0 | 609.5 | 7.15× faster |
| random.uniform | 3 elements | 1,601.3 | 223.9 | 7.15× faster |
| Output reuse: nansum | 512 × 3, float64 | 13,760.4 | 1,923.7 | 7.15× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 4,512.3 | 628.0 | 7.19× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 4,421.0 | 610.0 | 7.25× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,752.5 | 377.5 | 7.29× faster |
| Arguments: sort descending | 8 × 3, float64 | 2,942.9 | 401.8 | 7.32× faster |
| indices | 2 × 2 | 2,306.8 | 313.1 | 7.37× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 2,817.0 | 380.5 | 7.40× faster |
| round | 3 elements | 984.1 | 132.6 | 7.42× faster |
| prod | 3 elements | 1,261.7 | 169.4 | 7.45× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 12,284.5 | 1,642.0 | 7.48× faster |
| hstack | 3 elements | 1,466.9 | 196.0 | 7.48× faster |
| cumsum | 3 elements | 1,383.6 | 183.0 | 7.56× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 4,300.0 | 567.5 | 7.58× faster |
| isneginf | 3 elements | 1,311.1 | 172.5 | 7.60× faster |
| Output reuse: logical and | 512 × 3, float64 | 3,579.2 | 468.8 | 7.63× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 21,671.5 | 2,821.5 | 7.68× faster |
| Output reuse: amin | 512 × 3, float64 | 19,107.7 | 2,477.2 | 7.71× faster |
| Output reuse: nanmax | 512 × 3, float64 | 20,173.1 | 2,614.6 | 7.72× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 4,667.7 | 603.5 | 7.73× faster |
| zeros like | 1,024 elements | 1,405.1 | 181.1 | 7.76× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 15,642.0 | 2,012.0 | 7.77× faster |
| diagflat | 32 elements | 4,170.8 | 536.2 | 7.78× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,914.2 | 244.1 | 7.84× faster |
| Output reuse: nanmin | 512 × 3, float64 | 20,220.0 | 2,575.8 | 7.85× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 2,607.5 | 331.0 | 7.88× faster |
| Output reuse: logical and | 8 × 3, float64 | 1,705.8 | 216.3 | 7.89× faster |
| Output reuse: sum | 8 × 3, float64 | 2,141.1 | 271.4 | 7.89× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 6,053.4 | 767.2 | 7.89× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,494.5 | 316.0 | 7.89× faster |
| unique: return index, return counts, return inverse | 512 elements | 33,770.1 | 4,260.9 | 7.93× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 3,218.0 | 406.0 | 7.93× faster |
| 3D vector dot product | pre-existing rows | 553.2 | 69.5 | 7.96× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 28,246.0 | 3,547.0 | 7.96× faster |
| dot | 3 elements | 556.9 | 69.8 | 7.98× faster |
| mean | 1,024 elements | 2,573.8 | 321.7 | 8.00× faster |
| Output reuse: logical xor | 8 × 3, float64 | 1,700.5 | 212.2 | 8.01× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,476.0 | 308.0 | 8.04× faster |
| 2D vector dot product | pre-existing rows | 556.1 | 69.1 | 8.05× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,696.5 | 334.0 | 8.07× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,555.0 | 316.0 | 8.09× faster |
| mean method: out | 8 × 4 × 3, float64 | 4,697.2 | 579.6 | 8.10× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,840.0 | 350.0 | 8.11× faster |
| clip | 3 elements | 1,825.4 | 224.3 | 8.14× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,684.0 | 328.5 | 8.17× faster |
| Arguments: unique options | 512 elements | 33,236.8 | 4,060.6 | 8.19× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 15,296.0 | 1,865.0 | 8.20× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,600.5 | 317.0 | 8.20× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,671.0 | 325.5 | 8.21× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,803.0 | 340.5 | 8.23× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 2,865.0 | 345.5 | 8.29× faster |
| ones | 3 elements | 941.2 | 113.4 | 8.30× faster |
| sort | 1,024 elements, non-monotonic, repeated | 20,219.5 | 2,430.8 | 8.32× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 4,636.8 | 556.8 | 8.33× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,678.2 | 200.9 | 8.35× faster |
| Output reuse: prod | 8 × 3, float64 | 1,995.6 | 237.8 | 8.39× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,877.0 | 342.5 | 8.40× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 8,727.7 | 1,037.6 | 8.41× faster |
| Arguments: index memoryview | 8 × 3, float64 | 1,596.5 | 189.0 | 8.45× faster |
| any | 3 elements | 1,798.4 | 212.5 | 8.46× faster |
| operator.divmod | 1,024 elements | 10,227.0 | 1,206.1 | 8.48× faster |
| Output reuse: isneginf | 8 × 3, float64 | 1,259.8 | 147.5 | 8.54× faster |
| integer divmod | 1,024 elements, int64 | 10,126.0 | 1,185.5 | 8.54× faster |
| Output reuse: amax | 512 × 3, float64 | 19,017.9 | 2,224.3 | 8.55× faster |
| Output reuse: take | 8 × 3, float64 | 1,719.0 | 200.9 | 8.56× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,570.5 | 299.5 | 8.58× faster |
| diagflat | 3 elements | 3,714.8 | 432.5 | 8.59× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,793.5 | 325.0 | 8.60× faster |
| Output reuse: all | 8 × 3, float64 | 2,116.9 | 241.7 | 8.76× faster |
| Output reuse: logical or | 8 × 3, float64 | 1,683.0 | 191.9 | 8.77× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 3,430.0 | 391.0 | 8.77× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 3,318.5 | 378.0 | 8.78× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 27,805.8 | 3,161.8 | 8.79× faster |
| Output reuse: amax | 8 × 3, float64 | 2,305.3 | 261.2 | 8.83× faster |
| Output reuse: amin | 8 × 3, float64 | 2,330.3 | 263.4 | 8.85× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 5,205.2 | 588.0 | 8.85× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,789.5 | 313.5 | 8.90× faster |
| unique: return index | 8 elements | 5,099.1 | 560.1 | 9.10× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 28,276.5 | 3,021.0 | 9.36× faster |
| isposinf | 3 elements | 1,626.1 | 172.9 | 9.40× faster |
| Output reuse: any | 8 × 3, float64 | 2,197.9 | 232.7 | 9.45× faster |
| squared length | 3 elements | 610.0 | 64.4 | 9.47× faster |
| linalg.det | 3 × 3 | 2,487.8 | 262.6 | 9.47× faster |
| 2D vector squared length | pre-existing rows | 612.5 | 64.5 | 9.50× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 20,387.8 | 2,143.3 | 9.51× faster |
| determinant | 3 × 3 | 2,500.3 | 262.0 | 9.54× faster |
| 3D vector squared length | pre-existing rows | 615.7 | 64.3 | 9.58× faster |
| zeros like | 3 elements | 1,109.4 | 115.5 | 9.61× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 5,455.4 | 567.8 | 9.61× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,651.7 | 171.9 | 9.61× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 20,595.2 | 2,135.6 | 9.64× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 21,537.3 | 2,227.0 | 9.67× faster |
| linspace: dtype=int64 | 8 samples | 6,388.9 | 649.2 | 9.84× faster |
| Output reuse: prod | 512 × 3, float64 | 8,816.1 | 894.8 | 9.85× faster |
| mean function: out | 8 × 4 × 3, float64 | 5,355.1 | 543.3 | 9.86× faster |
| unique with inverse indices | 512 elements, int64, reversed | 30,428.5 | 3,084.5 | 9.86× faster |
| cumprod | 3 elements | 1,360.6 | 137.9 | 9.87× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 6,091.9 | 599.1 | 10.17× faster |
| any | 1,024 elements | 2,175.6 | 213.7 | 10.18× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 5,326.6 | 519.8 | 10.25× faster |
| allclose | 1,024 elements | 19,104.8 | 1,818.0 | 10.51× faster |
| linspace: dtype=float64 | 8 samples | 5,505.2 | 513.5 | 10.72× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,618.4 | 150.3 | 10.77× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 2,129.5 | 196.0 | 10.86× faster |
| linspace: dtype=bool | 8 samples | 6,046.8 | 544.8 | 11.10× faster |
| unravel index | 1,024 elements | 15,405.4 | 1,375.7 | 11.20× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 60,452.8 | 5,388.2 | 11.22× faster |
| vector norm: ord=2, axis=0 | 8 elements | 2,052.4 | 182.9 | 11.22× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 60,522.7 | 5,359.5 | 11.29× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 61,655.5 | 5,350.8 | 11.52× faster |
| nansum | 3 elements, finite/NaN | 3,444.7 | 297.5 | 11.58× faster |
| mean | 3 elements | 2,227.1 | 190.9 | 11.67× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 63,641.8 | 5,449.8 | 11.68× faster |
| linspace: endpoint=False | 8 samples | 4,461.2 | 381.9 | 11.68× faster |
| sum | 3 elements | 1,322.6 | 112.9 | 11.71× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 27,705.0 | 2,347.5 | 11.80× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 63,796.1 | 5,404.3 | 11.80× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 15,325.0 | 1,290.0 | 11.88× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 15,354.5 | 1,292.0 | 11.88× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 64,321.1 | 5,411.4 | 11.89× faster |
| amax | 3 elements | 1,308.2 | 110.0 | 11.89× faster |
| Output reuse: nanmin | 8 × 3, float64 | 3,168.8 | 266.3 | 11.90× faster |
| Output reuse: nanmax | 8 × 3, float64 | 3,238.2 | 270.8 | 11.96× faster |
| amin | 3 elements | 1,337.3 | 111.8 | 11.96× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 64,370.1 | 5,360.0 | 12.01× faster |
| tile | 3 elements | 2,373.3 | 195.0 | 12.17× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 6,776.9 | 555.0 | 12.21× faster |
| roll | 1,024 elements | 6,505.3 | 526.7 | 12.35× faster |
| unique with inverse indices | 512 elements, float64, reversed | 29,781.0 | 2,411.0 | 12.35× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 13,543.0 | 1,094.0 | 12.38× faster |
| vector norm: ord=3, axis=0 | 8 elements | 4,245.2 | 342.7 | 12.39× faster |
| linspace: retstep=True | 8 samples | 5,147.9 | 411.3 | 12.52× faster |
| integer mod | 1,024 elements, int64 | 8,446.6 | 669.1 | 12.62× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 4,293.8 | 339.2 | 12.66× faster |
| integer remainder | 1,024 elements, int64 | 8,450.5 | 666.5 | 12.68× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 13,590.5 | 1,063.0 | 12.79× faster |
| integer operator.remainder | 1,024 elements, int64 | 8,430.2 | 654.7 | 12.88× faster |
| random.seed | seed value | 1,373.5 | 105.5 | 13.02× faster |
| unique: axis=0, return counts | 512 × 2 | 197,359.4 | 15,119.8 | 13.05× faster |
| integer floor divide | 1,024 elements, int64 | 8,321.0 | 630.8 | 13.19× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 13,695.5 | 1,033.0 | 13.26× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 13,556.5 | 1,021.5 | 13.27× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 14,167.0 | 1,053.5 | 13.45× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 63,234.2 | 4,701.1 | 13.45× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 3,448.2 | 256.2 | 13.46× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 2,567.4 | 189.3 | 13.56× faster |
| 2D vector squared distance | pre-existing rows | 1,023.0 | 75.3 | 13.59× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 14,327.5 | 1,051.5 | 13.63× faster |
| operator.floordiv | 1,024 elements | 8,417.6 | 614.7 | 13.69× faster |
| unique: axis=0, return index | 512 × 2 | 205,719.2 | 14,922.8 | 13.79× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 73,540.9 | 5,312.7 | 13.84× faster |
| Output reuse: any | 512 × 3, float64 | 7,804.7 | 562.5 | 13.88× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 14,434.5 | 1,020.5 | 14.14× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 15,200.5 | 1,072.5 | 14.17× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 64,599.8 | 4,545.3 | 14.21× faster |
| 3D vector squared distance | pre-existing rows | 1,040.5 | 72.9 | 14.27× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 14,599.5 | 1,019.5 | 14.32× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 273,564.4 | 19,036.7 | 14.37× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 15,317.0 | 1,063.5 | 14.40× faster |
| squared distance | 3 elements | 1,062.9 | 73.0 | 14.56× faster |
| 3D vector distance | pre-existing rows | 1,689.7 | 115.0 | 14.69× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 68,913.0 | 4,682.5 | 14.72× faster |
| distance | 3 elements | 1,700.2 | 114.8 | 14.81× faster |
| 2D vector distance | pre-existing rows | 1,685.9 | 113.5 | 14.85× faster |
| linalg.norm | 3 elements | 1,175.3 | 78.6 | 14.95× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 229,827.7 | 15,350.2 | 14.97× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 17,776.1 | 1,186.8 | 14.98× faster |
| Output reuse: logical or | 512 × 3, float64 | 2,956.4 | 196.8 | 15.02× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 69,744.6 | 4,632.7 | 15.05× faster |
| 2D vector length (norm) | pre-existing rows | 1,177.5 | 77.5 | 15.19× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 29,023.0 | 1,882.5 | 15.42× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,151.5 | 333.0 | 15.47× faster |
| normalize | 3 elements | 1,870.4 | 119.9 | 15.60× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,365.5 | 342.0 | 15.69× faster |
| all | 3 elements | 1,917.7 | 122.1 | 15.71× faster |
| random.randint | 3 elements | 4,372.5 | 278.1 | 15.72× faster |
| 3D vector length (norm) | pre-existing rows | 1,231.9 | 78.2 | 15.75× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 14,019.8 | 886.1 | 15.82× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 29,022.5 | 1,827.5 | 15.88× faster |
| linspace: array endpoints, axis=1 | 512 samples | 24,706.8 | 1,554.2 | 15.90× faster |
| roll | 3 elements | 5,920.1 | 370.7 | 15.97× faster |
| argwhere | 3 elements | 2,350.9 | 146.7 | 16.03× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 12,987.5 | 800.5 | 16.22× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 12,964.0 | 798.5 | 16.24× faster |
| Output reuse: mean | 8 × 3, float64 | 4,509.3 | 274.0 | 16.46× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 3,924.0 | 235.5 | 16.66× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 13,205.0 | 774.5 | 17.05× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 3,959.5 | 231.0 | 17.14× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 12,912.0 | 752.5 | 17.16× faster |
| 3D vector normalization | pre-existing rows | 2,038.2 | 118.4 | 17.21× faster |
| mean method: out | 512 × 4 × 3, float64 | 62,133.0 | 3,569.1 | 17.41× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 62,070.0 | 3,539.8 | 17.53× faster |
| nanmin | 3 elements, finite/NaN | 2,382.3 | 134.5 | 17.71× faster |
| mean function: out | 512 × 4 × 3, float64 | 62,406.2 | 3,504.3 | 17.81× faster |
| 2D vector normalization | pre-existing rows | 2,089.9 | 117.2 | 17.83× faster |
| nanmax | 3 elements, finite/NaN | 2,401.8 | 134.0 | 17.92× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 62,236.4 | 3,465.9 | 17.96× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 14,128.5 | 784.5 | 18.01× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 4,170.5 | 230.0 | 18.13× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 14,105.5 | 776.0 | 18.18× faster |
| vector norm: ord=0, axis=0 | 8 elements | 3,011.5 | 164.9 | 18.26× faster |
| unique | 1,024 elements | 10,897.8 | 596.6 | 18.27× faster |
| Output reuse: var | 8 × 3, float64 | 10,768.2 | 578.1 | 18.63× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 13,925.5 | 740.0 | 18.82× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 13,996.0 | 741.0 | 18.89× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 3,616.6 | 187.4 | 19.30× faster |
| Output reuse: std | 8 × 3, float64 | 11,294.2 | 584.8 | 19.31× faster |
| linspace | 3 elements | 4,873.8 | 249.5 | 19.53× faster |
| unique: return counts | 8 elements | 10,127.6 | 496.2 | 20.41× faster |
| sum function: out | 512 × 4 × 3, float64 | 58,619.5 | 2,839.0 | 20.65× faster |
| linspace: array endpoints, axis=1 | 8 samples | 15,944.4 | 768.8 | 20.74× faster |
| Output reuse: nansum | 8 × 3, float64 | 5,494.3 | 263.5 | 20.85× faster |
| Arguments: unique equal nan | 8 elements | 9,897.4 | 468.3 | 21.13× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 24,352.0 | 1,143.0 | 21.31× faster |
| Array protocol: contains | 3 int64 elements | 1,462.1 | 67.8 | 21.56× faster |
| Arguments: var ddof | 8 × 3, float64 | 11,160.9 | 515.3 | 21.66× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 24,941.0 | 1,148.0 | 21.73× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 12,058.0 | 547.5 | 22.02× faster |
| Arguments: var correction | 8 × 3, float64 | 10,850.7 | 485.1 | 22.37× faster |
| in-place mod | 1,024 elements | 9,181.0 | 398.0 | 23.07× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 12,493.0 | 538.5 | 23.20× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 11,871.0 | 506.5 | 23.44× faster |
| Arguments: std ddof | 8 × 3, float64 | 11,737.0 | 492.3 | 23.84× faster |
| unique: return index, return counts, return inverse | 8 elements | 19,711.3 | 823.4 | 23.94× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 12,498.0 | 517.5 | 24.15× faster |
| Arguments: std correction | 8 × 3, float64 | 11,355.8 | 436.0 | 26.05× faster |
| Arguments: unique options | 8 elements | 19,826.9 | 757.6 | 26.17× faster |
| Arguments: var dtype | 8 × 3, float64 | 10,846.3 | 412.5 | 26.29× faster |
| Arguments: std dtype | 8 × 3, float64 | 11,393.4 | 423.5 | 26.90× faster |
| unique with inverse indices | 8 elements, int64, reversed | 13,879.5 | 514.0 | 27.00× faster |
| isclose | 3 elements | 13,671.0 | 504.3 | 27.11× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 13,893.0 | 497.5 | 27.93× faster |
| sum method: out | 512 × 4 × 3, float64 | 58,194.3 | 2,036.9 | 28.57× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 15,251.0 | 533.5 | 28.59× faster |
| unique | 3 elements | 8,221.0 | 286.2 | 28.72× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 57,997.3 | 1,996.6 | 29.05× faster |
| unique with inverse indices | 8 elements, float64, reversed | 15,417.5 | 521.0 | 29.59× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 59,403.3 | 1,959.5 | 30.32× faster |
| std | 3 elements | 9,436.8 | 286.9 | 32.89× faster |
| allclose | 3 elements | 15,518.6 | 351.0 | 44.21× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 44,206.6 | 873.0 | 50.64× faster |
| unique: axis=0, return index | 8 × 2 | 33,706.0 | 654.9 | 51.47× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 52,544.1 | 890.5 | 59.01× faster |
| unique: axis=0, return counts | 8 × 2 | 40,892.1 | 668.7 | 61.15× faster |
| cross | 3 elements | 15,587.6 | 125.5 | 124.20× faster |
| 3D vector cross product | pre-existing rows | 15,547.0 | 124.5 | 124.88× faster |
| Array protocol: repr | 3 int64 elements | 19,750.0 | 100.6 | 196.32× faster |
| coplanar | 4 points | 20,946.4 | 68.1 | 307.58× faster |
| coplanar | 1,024 points | 1,101,010.0 | 1,698.4 | 648.26× faster |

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
