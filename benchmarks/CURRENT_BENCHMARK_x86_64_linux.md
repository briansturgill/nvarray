# nvarray full benchmark (x86_64, linux)

**2026-12-16 09:11 MST** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1990/1997**
Median nvarray vs NumPy: **3.37× faster** · Average nvarray vs NumPy: **5.54× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| asarray **NumPy wins** | 3 elements | 81.8 | 87.3 | 1.07× slower |
| asarray **NumPy wins** | 1,024 elements | 82.4 | 87.3 | 1.06× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 83.1 | 87.9 | 1.06× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 83.2 | 87.1 | 1.05× slower |
| Array method: tobytes **NumPy wins** | 1,024 elements | 218.7 | 223.0 | 1.02× slower |
| Array protocol: len **NumPy wins** | 1,024 int64 elements | 47.0 | 47.4 | 1.01× slower |
| Array protocol: len | 3 int64 elements | 47.3 | 47.3 | same speed |
| divmod | 1,024 elements | 10,307.1 | 10,212.1 | 1.01× faster |
| Output reuse: power | 512 × 3, float64 | 25,098.4 | 24,792.8 | 1.01× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 62,613.7 | 61,425.1 | 1.02× faster |
| Arguments: bincount weights | 512 elements | 1,011.8 | 984.0 | 1.03× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 69,865.9 | 66,758.7 | 1.05× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 22,705.1 | 21,506.7 | 1.06× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 140.3 | 132.0 | 1.06× faster |
| Array method: tolist | 1,024 elements | 13,846.1 | 12,743.0 | 1.09× faster |
| Array method: transpose | 1,024 elements | 234.8 | 215.2 | 1.09× faster |
| Arguments: asarray copy | 8 × 3, float64 | 138.3 | 126.6 | 1.09× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 2,718.6 | 2,485.0 | 1.09× faster |
| Array method: tolist | 3 elements | 125.8 | 114.0 | 1.10× faster |
| Arguments: array copy | 8 × 3, float64 | 139.1 | 124.3 | 1.12× faster |
| Array method: transpose | 3 elements | 234.4 | 208.3 | 1.13× faster |
| Arguments: array copy | 512 × 3, float64 | 139.5 | 123.3 | 1.13× faster |
| Arguments: asarray copy | 512 × 3, float64 | 137.4 | 121.2 | 1.13× faster |
| Array protocol: reversed | 3 int64 elements | 286.6 | 248.3 | 1.15× faster |
| Array method: reshape | 1,024 elements | 206.0 | 177.4 | 1.16× faster |
| Array method: tolist.rows | 3 × 3 float64 | 176.7 | 146.9 | 1.20× faster |
| Array method: tobytes | 3 elements | 107.2 | 89.1 | 1.20× faster |
| Output reuse: sqrt | 512 × 3, float64 | 1,578.2 | 1,281.0 | 1.23× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 3,133.4 | 2,490.9 | 1.26× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 65,333.6 | 51,566.2 | 1.27× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 58,621.7 | 46,122.9 | 1.27× faster |
| vector norm: ord=3, axis=0 | 512 elements | 12,537.5 | 9,701.4 | 1.29× faster |
| Output reuse: degrees | 8 × 3, float64 | 403.7 | 310.3 | 1.30× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 12,492.2 | 9,574.3 | 1.30× faster |
| integer true divide | 1,024 elements, int64 | 2,350.1 | 1,801.1 | 1.30× faster |
| square | 3 elements | 370.9 | 283.6 | 1.31× faster |
| Output reuse: floor | 512 × 3, float64 | 753.4 | 574.0 | 1.31× faster |
| Output reuse: ceil | 512 × 3, float64 | 741.6 | 565.0 | 1.31× faster |
| Array method: reshape | 3 elements | 206.8 | 156.3 | 1.32× faster |
| Arguments: astype copy | 8 × 3, float64 | 158.1 | 117.9 | 1.34× faster |
| Output reuse: square | 8 × 3, float64 | 391.5 | 290.9 | 1.35× faster |
| integer divide | 1,024 elements, int64 | 2,471.6 | 1,821.5 | 1.36× faster |
| sqrt | 1,024 elements | 1,170.0 | 858.2 | 1.36× faster |
| Output reuse: trunc | 8 × 3, float64 | 392.6 | 287.4 | 1.37× faster |
| Arguments: astype copy | 512 × 3, float64 | 158.3 | 115.8 | 1.37× faster |
| integer operator.true divide | 1,024 elements, int64 | 2,464.1 | 1,774.2 | 1.39× faster |
| Output reuse: sinh | 8 × 3, float64 | 712.3 | 511.2 | 1.39× faster |
| Array method: ravel | 1,024 elements | 138.0 | 98.0 | 1.41× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,615.0 | 1,146.5 | 1.41× faster |
| Output reuse: divide | 512 × 3, float64 | 1,486.8 | 1,049.2 | 1.42× faster |
| Array method: ravel | 3 elements | 139.5 | 98.3 | 1.42× faster |
| Output reuse: arccos | 8 × 3, float64 | 533.7 | 367.3 | 1.45× faster |
| ceil | 1,024 elements | 616.4 | 423.0 | 1.46× faster |
| indices | 32 × 32 | 3,163.5 | 2,162.5 | 1.46× faster |
| negative | 1,024 elements | 562.2 | 384.2 | 1.46× faster |
| subtract | 1,024 elements | 733.8 | 499.7 | 1.47× faster |
| isfinite | 1,024 elements | 609.7 | 414.1 | 1.47× faster |
| integer negative | 1,024 elements, int64 | 570.7 | 387.2 | 1.47× faster |
| floor | 1,024 elements | 617.0 | 418.2 | 1.48× faster |
| float64 | scalar 3 | 134.5 | 90.9 | 1.48× faster |
| Array method: all | 1,024 elements | 1,375.8 | 926.9 | 1.48× faster |
| sqrt out | 512 elements | 780.6 | 525.8 | 1.48× faster |
| Output reuse: cos | 8 × 3, float64 | 533.8 | 359.5 | 1.48× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,426.5 | 951.5 | 1.50× faster |
| concatenate | 1,024 elements | 979.7 | 650.3 | 1.51× faster |
| float64 | scalar 1,024 | 137.5 | 90.9 | 1.51× faster |
| Output reuse: tan | 8 × 3, float64 | 546.4 | 361.2 | 1.51× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,293.0 | 848.5 | 1.52× faster |
| Output reuse: subtract | 512 × 3, float64 | 1,022.5 | 670.3 | 1.53× faster |
| Array protocol: unpickle | 1,024 int64 elements | 3,284.9 | 2,146.5 | 1.53× faster |
| Output reuse: divmod | 8 × 3, float64 | 1,361.1 | 888.4 | 1.53× faster |
| Output reuse: floor divide | 8 × 3, float64 | 854.9 | 556.5 | 1.54× faster |
| Output reuse: power | 8 × 3, float64 | 1,059.3 | 682.2 | 1.55× faster |
| normalize | 1,024 elements | 2,656.4 | 1,706.4 | 1.56× faster |
| true divide | 1,024 elements | 965.3 | 619.8 | 1.56× faster |
| iterable | 3 elements | 130.7 | 83.9 | 1.56× faster |
| zeros | 1,024 elements | 286.2 | 182.4 | 1.57× faster |
| Output reuse: sin | 8 × 3, float64 | 552.5 | 351.5 | 1.57× faster |
| divide | 1,024 elements | 971.2 | 617.6 | 1.57× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 1,836.0 | 1,161.0 | 1.58× faster |
| nvarray | 3 elements | 168.9 | 106.8 | 1.58× faster |
| Output reuse: trunc | 512 × 3, float64 | 756.2 | 475.7 | 1.59× faster |
| Arguments: empty like shape | 8 × 3, float64 | 392.8 | 246.3 | 1.59× faster |
| iterable | 1,024 elements | 133.8 | 83.8 | 1.60× faster |
| trunc | 1,024 elements | 639.2 | 399.6 | 1.60× faster |
| zeros | 3 elements | 169.0 | 105.5 | 1.60× faster |
| add | 3 elements | 369.4 | 230.4 | 1.60× faster |
| integer operator.subtract | 1,024 elements, int64 | 710.5 | 441.9 | 1.61× faster |
| rint | 1,024 elements | 617.8 | 384.0 | 1.61× faster |
| empty | 3 elements | 167.1 | 103.5 | 1.61× faster |
| in-place floor divide | 1,024 elements | 2,106.5 | 1,302.5 | 1.62× faster |
| log | 1,024 elements | 6,097.4 | 3,756.0 | 1.62× faster |
| Output reuse: negative | 512 × 3, float64 | 688.8 | 422.9 | 1.63× faster |
| Output reuse: exp | 8 × 3, float64 | 511.1 | 313.4 | 1.63× faster |
| Output reuse: abs | 512 × 3, float64 | 769.9 | 468.0 | 1.65× faster |
| Output reuse: log | 8 × 3, float64 | 511.4 | 310.5 | 1.65× faster |
| integer operator.negative | 1,024 elements, int64 | 626.5 | 380.0 | 1.65× faster |
| integer subtract | 1,024 elements, int64 | 710.9 | 430.5 | 1.65× faster |
| Output reuse: remainder | 8 × 3, float64 | 827.8 | 500.5 | 1.65× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 902.2 | 540.5 | 1.67× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 1,395.5 | 835.6 | 1.67× faster |
| Output reuse: log | 512 × 3, float64 | 8,807.6 | 5,249.1 | 1.68× faster |
| Arguments: round decimals | 8 × 3, float64 | 2,174.2 | 1,294.8 | 1.68× faster |
| Output reuse: right shift | 512 × 3, int64 | 1,224.9 | 728.0 | 1.68× faster |
| multiply | 3 elements | 368.7 | 218.9 | 1.68× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 17,150.5 | 10,150.5 | 1.69× faster |
| ndim | 1,024 elements | 179.7 | 106.3 | 1.69× faster |
| ndim | 3 elements | 179.9 | 106.4 | 1.69× faster |
| Output reuse: rint | 512 × 3, float64 | 748.0 | 438.9 | 1.70× faster |
| array | 3 elements | 318.8 | 186.6 | 1.71× faster |
| vector norm: ord=2, axis=0 | 512 elements | 2,310.0 | 1,347.2 | 1.71× faster |
| Array protocol: unpickle | 3 int64 elements | 2,762.6 | 1,602.7 | 1.72× faster |
| greater equal | 1,024 elements | 551.9 | 319.8 | 1.73× faster |
| random.rand | 1,024 elements | 6,268.1 | 3,626.4 | 1.73× faster |
| Output reuse: clip | 512 × 3, float64 | 2,506.3 | 1,449.9 | 1.73× faster |
| not equal | 1,024 elements | 551.1 | 317.4 | 1.74× faster |
| nvarray | 1,024 elements | 291.7 | 167.6 | 1.74× faster |
| less equal | 1,024 elements | 557.5 | 319.8 | 1.74× faster |
| Array method: astype | 1,024 elements | 806.9 | 462.4 | 1.75× faster |
| less | 1,024 elements | 561.3 | 321.0 | 1.75× faster |
| Array method: min | 1,024 elements | 715.2 | 407.8 | 1.75× faster |
| Output reuse: add | 512 × 3, float64 | 1,021.6 | 580.7 | 1.76× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 1,644.5 | 932.5 | 1.76× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 958.5 | 543.0 | 1.77× faster |
| empty like | 3 elements | 281.0 | 159.1 | 1.77× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 1,240.1 | 702.1 | 1.77× faster |
| subtract | 3 elements | 368.5 | 208.2 | 1.77× faster |
| Output reuse: signbit | 512 × 3, float64 | 600.2 | 337.2 | 1.78× faster |
| Output reuse: exp | 512 × 3, float64 | 8,643.1 | 4,849.3 | 1.78× faster |
| Arguments: empty like shape | 512 × 3, float64 | 438.0 | 245.6 | 1.78× faster |
| fromiter | 3 elements | 528.7 | 296.3 | 1.78× faster |
| exp | 1,024 elements | 6,203.7 | 3,461.4 | 1.79× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 16,913.5 | 9,421.5 | 1.80× faster |
| equal | 1,024 elements | 574.4 | 319.5 | 1.80× faster |
| size | 1,024 elements | 219.6 | 121.9 | 1.80× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 887.5 | 491.5 | 1.81× faster |
| rint | 3 elements | 358.7 | 198.6 | 1.81× faster |
| Output reuse: multiply | 512 × 3, float64 | 1,019.7 | 564.5 | 1.81× faster |
| fabs | 3 elements | 360.7 | 199.5 | 1.81× faster |
| Array method: max | 1,024 elements | 723.3 | 399.9 | 1.81× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 377.2 | 208.4 | 1.81× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 3,745.0 | 2,067.5 | 1.81× faster |
| Output reuse: arctan | 8 × 3, float64 | 516.6 | 284.9 | 1.81× faster |
| isinf | 1,024 elements | 587.8 | 323.8 | 1.82× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,691.0 | 931.0 | 1.82× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,710.5 | 941.5 | 1.82× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 894.5 | 492.0 | 1.82× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 4,084.0 | 2,244.5 | 1.82× faster |
| size | 3 elements | 221.1 | 121.5 | 1.82× faster |
| 3D vector addition | pre-existing rows | 399.2 | 219.1 | 1.82× faster |
| greater | 1,024 elements | 578.2 | 317.2 | 1.82× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 2,308.0 | 1,266.0 | 1.82× faster |
| Arguments: astype dtype | 512 × 3, float64 | 1,054.9 | 577.8 | 1.83× faster |
| 2D vector addition | pre-existing rows | 399.0 | 218.1 | 1.83× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,535.0 | 839.0 | 1.83× faster |
| arcsinh | 3 elements | 401.6 | 219.2 | 1.83× faster |
| Arguments: stack dtype | 512 × 3, float64 | 3,992.8 | 2,163.4 | 1.85× faster |
| empty | 1,024 elements | 220.1 | 118.9 | 1.85× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,518.5 | 819.5 | 1.85× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 476.1 | 256.5 | 1.86× faster |
| frombuffer.writable | 3 elements | 238.4 | 128.4 | 1.86× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 3,832.0 | 2,059.5 | 1.86× faster |
| Output reuse: isinf | 512 × 3, float64 | 668.0 | 357.5 | 1.87× faster |
| where | 1,024 elements | 1,739.4 | 930.0 | 1.87× faster |
| signbit | 1,024 elements | 534.6 | 284.9 | 1.88× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 2,235.5 | 1,190.0 | 1.88× faster |
| frombuffer.writable | 1,024 elements | 242.1 | 128.6 | 1.88× faster |
| searchsorted | 1,024 elements | 13,617.1 | 7,217.3 | 1.89× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,506.5 | 796.5 | 1.89× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 17,490.5 | 9,238.0 | 1.89× faster |
| Output reuse: log2 | 8 × 3, float64 | 543.3 | 286.8 | 1.89× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 1,776.5 | 936.5 | 1.90× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 3,846.0 | 2,026.5 | 1.90× faster |
| Output reuse: arcsin | 8 × 3, float64 | 532.8 | 280.6 | 1.90× faster |
| integer operator.add | 1,024 elements, int64 | 732.3 | 385.4 | 1.90× faster |
| Output reuse: log1p | 8 × 3, float64 | 570.8 | 299.0 | 1.91× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 2,381.0 | 1,245.9 | 1.91× faster |
| sinh | 3 elements | 414.5 | 216.7 | 1.91× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 4,270.0 | 2,224.5 | 1.92× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 783.1 | 407.6 | 1.92× faster |
| expm1 | 3 elements | 375.6 | 195.2 | 1.92× faster |
| Array protocol: pickle | 1,024 int64 elements | 4,599.8 | 2,382.7 | 1.93× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 3,922.5 | 2,028.5 | 1.93× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,525.0 | 788.0 | 1.94× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 2,301.0 | 1,188.0 | 1.94× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,296.0 | 668.5 | 1.94× faster |
| log1p | 3 elements | 379.2 | 195.5 | 1.94× faster |
| column stack | 1,024 elements | 2,587.5 | 1,333.9 | 1.94× faster |
| logical xor | 3 elements | 369.7 | 190.3 | 1.94× faster |
| Arguments: fromiter count | 8 Python integers | 708.7 | 364.0 | 1.95× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 518.9 | 266.4 | 1.95× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,582.0 | 812.0 | 1.95× faster |
| arctan2 | 3 elements | 402.0 | 205.8 | 1.95× faster |
| 2D vector component-wise multiplication | pre-existing rows | 399.4 | 204.4 | 1.95× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 26,430.2 | 13,509.8 | 1.96× faster |
| where(condition): 1d | 512 elements | 1,452.0 | 739.8 | 1.96× faster |
| 3D vector subtraction | pre-existing rows | 397.0 | 201.8 | 1.97× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,512.5 | 768.5 | 1.97× faster |
| 2D vector subtraction | pre-existing rows | 396.2 | 201.1 | 1.97× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,643.0 | 833.5 | 1.97× faster |
| 3D vector component-wise multiplication | pre-existing rows | 406.2 | 206.0 | 1.97× faster |
| logical or | 3 elements | 373.6 | 189.4 | 1.97× faster |
| Output reuse: expm1 | 8 × 3, float64 | 552.7 | 280.0 | 1.97× faster |
| sin out | 8 elements | 429.5 | 217.5 | 1.97× faster |
| arctan | 3 elements | 373.6 | 189.0 | 1.98× faster |
| Array method: copy | 3 elements | 241.4 | 122.1 | 1.98× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 440.3 | 222.7 | 1.98× faster |
| integer less | 1,024 elements, int64 | 664.3 | 335.3 | 1.98× faster |
| integer multiply | 3 elements, int64 | 364.3 | 183.7 | 1.98× faster |
| squeeze | 1 × 16 × 64 | 288.8 | 145.6 | 1.98× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 504.0 | 1.98× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 27,262.7 | 13,724.7 | 1.99× faster |
| Output reuse: isfinite | 512 × 3, float64 | 715.5 | 360.1 | 1.99× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,525.0 | 767.5 | 1.99× faster |
| log2 | 3 elements | 375.2 | 188.7 | 1.99× faster |
| arcsin | 3 elements | 373.8 | 187.9 | 1.99× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 959.0 | 482.0 | 1.99× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 26,923.3 | 13,524.2 | 1.99× faster |
| log | 3 elements | 377.7 | 189.7 | 1.99× faster |
| integer greater | 1,024 elements, int64 | 665.3 | 333.4 | 2.00× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 5,234.5 | 2,620.5 | 2.00× faster |
| empty like | 1,024 elements | 314.6 | 157.4 | 2.00× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,170.0 | 2,086.0 | 2.00× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 1,005.0 | 502.7 | 2.00× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,556.0 | 777.5 | 2.00× faster |
| integer add | 3 elements, int64 | 379.8 | 189.3 | 2.01× faster |
| interp.periodic | 1,024 elements | 37,761.4 | 18,815.7 | 2.01× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,203.0 | 2,091.5 | 2.01× faster |
| abs | 1,024 elements | 591.2 | 294.1 | 2.01× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 5,342.0 | 2,653.0 | 2.01× faster |
| concatenate | 3 elements | 576.6 | 286.0 | 2.02× faster |
| log10 | 3 elements | 398.7 | 197.3 | 2.02× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,156.0 | 2,050.0 | 2.03× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 445.3 | 219.4 | 2.03× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 1,421.8 | 700.5 | 2.03× faster |
| integer remainder | 3 elements, int64 | 384.9 | 188.9 | 2.04× faster |
| integer floor divide | 3 elements, int64 | 384.5 | 188.7 | 2.04× faster |
| deg2rad | 3 elements | 326.8 | 160.3 | 2.04× faster |
| Array method: flatten | 3 elements | 246.7 | 121.0 | 2.04× faster |
| integer mod | 3 elements, int64 | 384.7 | 188.6 | 2.04× faster |
| fmax | 1,024 elements | 745.0 | 364.9 | 2.04× faster |
| radians | 3 elements | 327.5 | 160.4 | 2.04× faster |
| exp | 3 elements | 380.8 | 186.3 | 2.04× faster |
| cumprod | 1,024 elements | 5,193.7 | 2,537.4 | 2.05× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,204.0 | 2,052.5 | 2.05× faster |
| Arguments: tobytes order | 512 × 3, float64 | 967.8 | 471.8 | 2.05× faster |
| Output reuse: radians | 8 × 3, float64 | 407.1 | 198.0 | 2.06× faster |
| fmin | 1,024 elements | 749.2 | 363.8 | 2.06× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,666.5 | 809.0 | 2.06× faster |
| Output reuse: greater | 512 × 3, float64 | 835.8 | 403.8 | 2.07× faster |
| Output reuse: greater equal | 512 × 3, float64 | 843.9 | 407.0 | 2.07× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,862.5 | 897.9 | 2.07× faster |
| integer subtract | 3 elements, int64 | 362.8 | 174.7 | 2.08× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,406.5 | 675.5 | 2.08× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,236.5 | 1,551.0 | 2.09× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,441.0 | 690.5 | 2.09× faster |
| absolute | 1,024 elements | 615.4 | 294.6 | 2.09× faster |
| square | 1,024 elements | 622.3 | 297.9 | 2.09× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 3,879.6 | 1,855.5 | 2.09× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,585.0 | 758.0 | 2.09× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 9,146.5 | 4,372.0 | 2.09× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 1,057.5 | 505.0 | 2.09× faster |
| integer less equal | 1,024 elements, int64 | 692.8 | 330.5 | 2.10× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,616.0 | 770.5 | 2.10× faster |
| where(condition): 1d | 8 elements | 375.5 | 178.9 | 2.10× faster |
| integer greater equal | 1,024 elements, int64 | 697.3 | 332.1 | 2.10× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,608.0 | 765.5 | 2.10× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 2,078.5 | 988.5 | 2.10× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 428.0 | 203.5 | 2.10× faster |
| random.uniform | 1,024 elements | 7,865.8 | 3,733.2 | 2.11× faster |
| rad2deg | 3 elements | 326.2 | 154.3 | 2.11× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,652.5 | 2,669.0 | 2.12× faster |
| integer power | 3 elements, int64 | 365.2 | 172.4 | 2.12× faster |
| degrees | 3 elements | 326.9 | 154.3 | 2.12× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 9,356.0 | 4,416.0 | 2.12× faster |
| integer pow | 3 elements, int64 | 365.5 | 172.2 | 2.12× faster |
| Arguments: astype dtype | 8 × 3, float64 | 348.4 | 164.0 | 2.12× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,284.0 | 603.5 | 2.13× faster |
| Output reuse: log10 | 8 × 3, float64 | 613.5 | 288.1 | 2.13× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 412.5 | 193.0 | 2.14× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,682.5 | 787.0 | 2.14× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,620.0 | 755.5 | 2.14× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,038.9 | 484.4 | 2.14× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,281.5 | 1,527.5 | 2.15× faster |
| Output reuse: divide | 8 × 3, float64 | 653.9 | 304.2 | 2.15× faster |
| floor divide | 1,024 elements | 8,964.5 | 4,161.9 | 2.15× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 3,236.0 | 1,501.5 | 2.16× faster |
| integer equal | 1,024 elements, int64 | 593.0 | 274.5 | 2.16× faster |
| operator.divmod | 3 elements | 1,027.7 | 475.7 | 2.16× faster |
| Arguments: interp period | 512 elements | 16,455.5 | 7,611.2 | 2.16× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,226.0 | 566.5 | 2.16× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 1,415.7 | 653.7 | 2.17× faster |
| right shift | 3 elements | 365.5 | 168.7 | 2.17× faster |
| hypot | 3 elements | 375.6 | 173.3 | 2.17× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 947.0 | 436.5 | 2.17× faster |
| Arguments: bincount weights | 8 elements | 499.6 | 230.0 | 2.17× faster |
| integer divmod | 3 elements, int64 | 988.0 | 454.8 | 2.17× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,406.0 | 647.0 | 2.17× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,297.5 | 597.0 | 2.17× faster |
| fmin.different | 1,024 elements | 696.4 | 320.3 | 2.17× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 1,129.5 | 519.1 | 2.18× faster |
| arcsinh | 1,024 elements | 17,010.3 | 7,798.4 | 2.18× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,267.0 | 580.5 | 2.18× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 3,355.0 | 1,536.0 | 2.18× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,894.0 | 865.5 | 2.19× faster |
| left shift | 3 elements | 371.2 | 169.6 | 2.19× faster |
| frombuffer | 1,024 elements | 255.2 | 116.6 | 2.19× faster |
| Arguments: transpose axes | 512 × 3, float64 | 480.5 | 219.4 | 2.19× faster |
| pow | 1,024 elements | 17,004.3 | 7,758.8 | 2.19× faster |
| power | 1,024 elements | 17,021.1 | 7,764.4 | 2.19× faster |
| Output reuse: concatenate | 512 × 3, float64 | 5,399.9 | 2,457.8 | 2.20× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 945.0 | 429.5 | 2.20× faster |
| Arguments: transpose axes | 8 × 3, float64 | 484.6 | 219.8 | 2.20× faster |
| ceil | 3 elements | 338.0 | 153.1 | 2.21× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 3,971.5 | 1,798.5 | 2.21× faster |
| integer operator.greater | 1,024 elements, int64 | 723.1 | 327.3 | 2.21× faster |
| Output reuse: add | 8 × 3, float64 | 660.3 | 298.6 | 2.21× faster |
| frombuffer | 3 elements | 257.9 | 116.4 | 2.22× faster |
| Output reuse: concatenate | 8 × 3, float64 | 846.4 | 381.9 | 2.22× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 1,116.0 | 503.5 | 2.22× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,419.5 | 1,541.0 | 2.22× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,199.0 | 540.0 | 2.22× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,510.0 | 679.5 | 2.22× faster |
| bitwise and | 3 elements | 362.9 | 163.2 | 2.22× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 50,325.5 | 22,628.5 | 2.22× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,353.0 | 608.0 | 2.23× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 50,621.0 | 22,739.0 | 2.23× faster |
| integer operator.less | 1,024 elements, int64 | 726.0 | 326.1 | 2.23× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 1,024.5 | 460.0 | 2.23× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,300.5 | 582.5 | 2.23× faster |
| copy | 3 elements | 427.6 | 191.5 | 2.23× faster |
| argmax | 1,024 elements | 1,153.7 | 515.5 | 2.24× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,307.0 | 583.5 | 2.24× faster |
| Array method: astype | 3 elements | 326.6 | 145.7 | 2.24× faster |
| floor | 3 elements | 337.9 | 150.6 | 2.24× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,250.5 | 557.0 | 2.25× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,625.0 | 2,059.0 | 2.25× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 413.5 | 184.0 | 2.25× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,948.0 | 2,644.5 | 2.25× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,325.0 | 589.0 | 2.25× faster |
| reshape | 1,024 elements | 625.1 | 277.6 | 2.25× faster |
| bitwise or | 3 elements | 364.0 | 161.5 | 2.25× faster |
| multiply | 1,024 elements | 797.5 | 352.6 | 2.26× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 4,118.0 | 1,820.0 | 2.26× faster |
| bitwise xor | 3 elements | 366.4 | 161.9 | 2.26× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 3,474.0 | 1,535.0 | 2.26× faster |
| integer operator.remainder | 3 elements, int64 | 406.6 | 179.4 | 2.27× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,891.5 | 834.5 | 2.27× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 666.0 | 293.0 | 2.27× faster |
| Output reuse: multiply | 8 × 3, float64 | 664.5 | 291.9 | 2.28× faster |
| Output reuse: subtract | 8 × 3, float64 | 664.0 | 291.5 | 2.28× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,350.0 | 592.0 | 2.28× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,363.5 | 597.0 | 2.28× faster |
| integer not equal | 1,024 elements, int64 | 624.9 | 273.5 | 2.28× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,298.0 | 568.0 | 2.29× faster |
| integer operator.multiply | 3 elements, int64 | 394.1 | 172.4 | 2.29× faster |
| integer operator.greater equal | 1,024 elements, int64 | 744.8 | 325.7 | 2.29× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 430.0 | 188.0 | 2.29× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,280.5 | 1,434.0 | 2.29× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,611.0 | 704.0 | 2.29× faster |
| Array protocol: pickle | 3 int64 elements | 4,172.2 | 1,821.8 | 2.29× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,408.0 | 614.5 | 2.29× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,360.0 | 593.0 | 2.29× faster |
| integer operator.less equal | 1,024 elements, int64 | 748.3 | 326.2 | 2.29× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 668.5 | 291.0 | 2.30× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,332.5 | 580.0 | 2.30× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 17,039.5 | 7,412.0 | 2.30× faster |
| 3D vector component-wise division | pre-existing rows | 385.9 | 167.8 | 2.30× faster |
| Arguments: take clip | 512 × 3, float64 | 2,546.0 | 1,106.6 | 2.30× faster |
| copysign | 3 elements | 395.7 | 171.9 | 2.30× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 17,139.5 | 7,441.0 | 2.30× faster |
| signbit | 3 elements | 363.1 | 157.6 | 2.30× faster |
| Output reuse: square | 512 × 3, float64 | 787.4 | 341.6 | 2.31× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 3,535.0 | 1,532.5 | 2.31× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 4,058.5 | 1,759.0 | 2.31× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 4,567.5 | 1,979.5 | 2.31× faster |
| integer add | 1,024 elements, int64 | 721.5 | 312.5 | 2.31× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 4,461.5 | 1,926.0 | 2.32× faster |
| bitwise xor | 1,024 elements | 700.6 | 302.1 | 2.32× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 26,493.5 | 11,418.1 | 2.32× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 4,662.5 | 2,007.5 | 2.32× faster |
| 2D vector component-wise division | pre-existing rows | 385.8 | 166.1 | 2.32× faster |
| Output reuse: not equal | 512 × 3, float64 | 831.9 | 357.8 | 2.33× faster |
| Output reuse: less equal | 512 × 3, float64 | 834.5 | 358.6 | 2.33× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 988.5 | 424.5 | 2.33× faster |
| logical and | 3 elements | 372.9 | 160.1 | 2.33× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,380.5 | 592.5 | 2.33× faster |
| Output reuse: logical not | 8 × 3, float64 | 406.5 | 174.2 | 2.33× faster |
| integer abs | 1,024 elements, int64 | 611.3 | 261.7 | 2.34× faster |
| operator.floordiv | 3 elements | 412.8 | 176.3 | 2.34× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 2,403.4 | 1,026.1 | 2.34× faster |
| Array method: flatten | 1,024 elements | 417.0 | 178.0 | 2.34× faster |
| squared distance | 1,024 elements | 1,523.4 | 650.2 | 2.34× faster |
| integer absolute | 1,024 elements, int64 | 611.6 | 260.6 | 2.35× faster |
| Output reuse: less | 512 × 3, float64 | 842.2 | 358.7 | 2.35× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 423.0 | 180.0 | 2.35× faster |
| integer maximum | 1,024 elements, int64 | 694.3 | 295.4 | 2.35× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,352.0 | 1,426.0 | 2.35× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,476.5 | 627.5 | 2.35× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 433.0 | 184.0 | 2.35× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,440.5 | 612.0 | 2.35× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 584.7 | 248.4 | 2.35× faster |
| vstack | 1,024 elements | 2,329.7 | 989.1 | 2.36× faster |
| isnan | 3 elements | 376.8 | 159.8 | 2.36× faster |
| sqrt out | 8 elements | 379.9 | 161.1 | 2.36× faster |
| bitwise or | 1,024 elements | 696.6 | 295.1 | 2.36× faster |
| trunc | 3 elements | 372.4 | 157.3 | 2.37× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,921.0 | 1,233.5 | 2.37× faster |
| Output reuse: equal | 512 × 3, float64 | 846.2 | 357.1 | 2.37× faster |
| nonzero | 3 elements | 505.3 | 213.0 | 2.37× faster |
| bitwise and | 1,024 elements | 694.4 | 292.6 | 2.37× faster |
| integer not equal | 3 elements, int64 | 366.1 | 154.2 | 2.37× faster |
| integer less | 3 elements, int64 | 366.8 | 154.3 | 2.38× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,399.0 | 588.5 | 2.38× faster |
| sin | 3 elements | 340.9 | 143.4 | 2.38× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 4,943.5 | 2,079.0 | 2.38× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 4,086.0 | 1,717.0 | 2.38× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,429.0 | 600.0 | 2.38× faster |
| atleast 1d | 3 elements | 244.7 | 102.7 | 2.38× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,396.0 | 1,424.5 | 2.38× faster |
| integer equal | 3 elements, int64 | 366.7 | 153.8 | 2.38× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,349.5 | 566.0 | 2.38× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 692.0 | 290.0 | 2.39× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,317.5 | 552.0 | 2.39× faster |
| integer operator.add | 3 elements, int64 | 413.7 | 173.3 | 2.39× faster |
| integer operator.subtract | 3 elements, int64 | 391.8 | 164.1 | 2.39× faster |
| atleast 1d | 1,024 elements | 244.3 | 102.3 | 2.39× faster |
| Output reuse: invert | 512 × 3, int64 | 737.3 | 308.6 | 2.39× faster |
| integer less equal | 3 elements, int64 | 366.3 | 153.3 | 2.39× faster |
| isinf | 3 elements | 379.9 | 158.8 | 2.39× faster |
| integer greater | 3 elements, int64 | 368.2 | 153.9 | 2.39× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,775.5 | 1,996.0 | 2.39× faster |
| integer greater equal | 3 elements, int64 | 367.5 | 153.5 | 2.39× faster |
| atleast 2d | 1,024 elements | 465.4 | 194.3 | 2.40× faster |
| Output reuse: isnan | 512 × 3, float64 | 652.0 | 272.2 | 2.40× faster |
| atleast 2d | 3 elements | 465.0 | 194.1 | 2.40× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,846.5 | 2,022.5 | 2.40× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,231.0 | 1,765.0 | 2.40× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,396.5 | 582.0 | 2.40× faster |
| isnan | 1,024 elements | 564.5 | 235.0 | 2.40× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 12,908.5 | 5,372.5 | 2.40× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 17,126.5 | 7,126.0 | 2.40× faster |
| integer multiply | 1,024 elements, int64 | 743.3 | 309.2 | 2.40× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 3,501.0 | 1,454.0 | 2.41× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,331.0 | 552.5 | 2.41× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 17,194.5 | 7,132.5 | 2.41× faster |
| Array method: copy | 1,024 elements | 434.1 | 180.0 | 2.41× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,320.5 | 547.5 | 2.41× faster |
| integer operator.equal | 1,024 elements, int64 | 649.9 | 269.3 | 2.41× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 4,457.5 | 1,846.5 | 2.41× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,213.5 | 1,745.0 | 2.41× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 17,854.5 | 7,390.5 | 2.42× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 19,477.5 | 8,039.0 | 2.42× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,242.0 | 1,338.0 | 2.42× faster |
| transpose | 16 × 64 | 366.1 | 151.0 | 2.42× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,910.5 | 2,023.5 | 2.43× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 4,944.5 | 2,037.5 | 2.43× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 998.0 | 411.0 | 2.43× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,967.5 | 810.0 | 2.43× faster |
| Output reuse: sign | 8 × 3, float64 | 412.9 | 169.9 | 2.43× faster |
| Output reuse: vecdot | 8 × 3, float64 | 901.8 | 371.0 | 2.43× faster |
| transpose | 1 × 3 | 366.1 | 150.6 | 2.43× faster |
| integer operator.power | 3 elements, int64 | 387.2 | 159.1 | 2.43× faster |
| arctan | 1,024 elements | 6,190.7 | 2,542.3 | 2.44× faster |
| equal | 3 elements | 379.7 | 155.9 | 2.44× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 4,955.5 | 2,034.5 | 2.44× faster |
| bincount | 3 elements | 367.4 | 150.8 | 2.44× faster |
| shape | 1,024 elements | 203.0 | 83.3 | 2.44× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 18,751.0 | 7,694.0 | 2.44× faster |
| tan | 3 elements | 358.6 | 147.1 | 2.44× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 19,548.0 | 8,018.5 | 2.44× faster |
| less equal | 3 elements | 376.5 | 154.4 | 2.44× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 716.0 | 293.5 | 2.44× faster |
| greater | 3 elements | 378.5 | 155.0 | 2.44× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 19,071.0 | 7,806.5 | 2.44× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 919.6 | 376.4 | 2.44× faster |
| log1p | 1,024 elements | 8,348.2 | 3,416.2 | 2.44× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,268.5 | 519.0 | 2.44× faster |
| arccos | 3 elements | 336.8 | 137.7 | 2.45× faster |
| shape | 3 elements | 203.6 | 83.2 | 2.45× faster |
| greater equal | 3 elements | 377.4 | 154.2 | 2.45× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 17,955.0 | 7,333.0 | 2.45× faster |
| isfinite | 3 elements | 385.7 | 157.5 | 2.45× faster |
| random.randint | 1,024 elements | 11,641.5 | 4,750.6 | 2.45× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 19,419.5 | 7,922.5 | 2.45× faster |
| bitwise not | 3 elements | 329.5 | 134.3 | 2.45× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,962.0 | 799.5 | 2.45× faster |
| bitwise invert | 3 elements | 329.6 | 134.3 | 2.45× faster |
| invert | 3 elements | 329.6 | 134.3 | 2.45× faster |
| integer minimum | 1,024 elements, int64 | 734.2 | 298.7 | 2.46× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,385.5 | 563.5 | 2.46× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 3,558.1 | 1,445.6 | 2.46× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 1,002.5 | 407.0 | 2.46× faster |
| Output reuse: rint | 8 × 3, float64 | 381.1 | 154.7 | 2.46× faster |
| less | 3 elements | 377.9 | 153.4 | 2.46× faster |
| Arguments: tobytes order | 8 × 3, float64 | 381.7 | 154.7 | 2.47× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,392.0 | 564.0 | 2.47× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 25,918.0 | 10,492.5 | 2.47× faster |
| Output reuse: left shift | 512 × 3, int64 | 1,124.8 | 455.3 | 2.47× faster |
| logical and | 1,024 elements | 1,620.0 | 655.5 | 2.47× faster |
| not equal | 3 elements | 376.3 | 152.2 | 2.47× faster |
| Output reuse: floor | 8 × 3, float64 | 387.4 | 156.6 | 2.47× faster |
| arcsin | 1,024 elements | 6,207.1 | 2,509.1 | 2.47× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,344.0 | 543.0 | 2.48× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 19,616.0 | 7,908.0 | 2.48× faster |
| integer minimum | 3 elements, int64 | 372.7 | 150.2 | 2.48× faster |
| divmod | 3 elements | 965.3 | 388.9 | 2.48× faster |
| cos | 3 elements | 359.2 | 144.6 | 2.48× faster |
| power | 3 elements | 412.7 | 166.1 | 2.48× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 1,724.5 | 693.5 | 2.49× faster |
| integer maximum | 3 elements, int64 | 372.5 | 149.7 | 2.49× faster |
| isscalar | 3 elements | 680.1 | 272.8 | 2.49× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,865.3 | 748.0 | 2.49× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 19,077.0 | 7,646.0 | 2.50× faster |
| diagonal | 32 × 32 | 611.3 | 245.0 | 2.50× faster |
| minimum | 1,024 elements | 709.6 | 284.3 | 2.50× faster |
| pow | 3 elements | 413.1 | 165.4 | 2.50× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 1,321.5 | 529.0 | 2.50× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 19,945.0 | 7,968.0 | 2.50× faster |
| sign | 3 elements | 341.3 | 136.1 | 2.51× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,340.5 | 534.5 | 2.51× faster |
| Output reuse: ceil | 8 × 3, float64 | 396.0 | 157.8 | 2.51× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 18,992.0 | 7,564.5 | 2.51× faster |
| operator.xor | 3 elements | 397.7 | 158.3 | 2.51× faster |
| isscalar | 1,024 elements | 680.1 | 270.7 | 2.51× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 1,509.2 | 600.5 | 2.51× faster |
| flip | 1,024 elements | 413.7 | 164.5 | 2.51× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,395.5 | 554.5 | 2.52× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 1,958.0 | 778.0 | 2.52× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,437.0 | 570.5 | 2.52× faster |
| where(condition): 2d | 512 × 2 | 5,556.1 | 2,203.4 | 2.52× faster |
| copy | 1,024 elements | 638.6 | 253.2 | 2.52× faster |
| diagonal | 1 × 3 | 616.2 | 244.3 | 2.52× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 1,198.5 | 475.0 | 2.52× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 3,869.5 | 1,533.5 | 2.52× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 26,787.5 | 10,613.5 | 2.52× faster |
| reshape | 3 elements | 647.2 | 255.8 | 2.53× faster |
| Output reuse: sqrt | 8 × 3, float64 | 384.2 | 151.7 | 2.53× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 3,852.5 | 1,521.0 | 2.53× faster |
| right shift | 1,024 elements | 779.4 | 307.6 | 2.53× faster |
| integer operator.bitwise or | 3 elements, int64 | 394.1 | 155.4 | 2.54× faster |
| Output reuse: signbit | 8 × 3, float64 | 380.5 | 150.0 | 2.54× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 5,692.5 | 2,242.5 | 2.54× faster |
| integer abs | 3 elements, int64 | 330.8 | 130.3 | 2.54× faster |
| integer operator.not equal | 1,024 elements, int64 | 678.3 | 267.1 | 2.54× faster |
| unravel index | 3 elements | 808.3 | 318.2 | 2.54× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 19,685.5 | 7,749.0 | 2.54× faster |
| Output reuse: arctan | 512 × 3, float64 | 8,895.6 | 3,500.8 | 2.54× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,432.5 | 563.5 | 2.54× faster |
| copysign | 1,024 elements | 1,270.6 | 499.6 | 2.54× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,401.5 | 551.0 | 2.54× faster |
| maximum | 1,024 elements | 725.9 | 285.2 | 2.55× faster |
| result type | 3 elements | 183.3 | 72.0 | 2.55× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,369.5 | 537.5 | 2.55× faster |
| result type | 1,024 elements | 183.2 | 71.9 | 2.55× faster |
| operator.right shift | 3 elements | 415.4 | 163.0 | 2.55× faster |
| in-place right shift | 1,024 elements | 1,375.0 | 539.5 | 2.55× faster |
| interp.unordered | 3 elements | 795.0 | 311.7 | 2.55× faster |
| minimum | 3 elements | 380.8 | 149.3 | 2.55× faster |
| around.decimals | 3 elements | 2,312.0 | 905.8 | 2.55× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,190.5 | 2,033.5 | 2.55× faster |
| integer absolute | 3 elements, int64 | 332.4 | 130.2 | 2.55× faster |
| integer operator.bitwise and | 3 elements, int64 | 395.1 | 154.7 | 2.55× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 2,438.5 | 953.6 | 2.56× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 26,062.5 | 10,174.5 | 2.56× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 5,095.5 | 1,988.0 | 2.56× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 18,971.0 | 7,401.5 | 2.56× faster |
| all | 1,024 elements | 2,246.1 | 875.9 | 2.56× faster |
| Arguments: round decimals | 512 × 3, float64 | 3,778.3 | 1,473.1 | 2.56× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 926.0 | 360.5 | 2.57× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 5,115.5 | 1,991.5 | 2.57× faster |
| fmax | 3 elements | 427.8 | 166.5 | 2.57× faster |
| log2 | 1,024 elements | 7,418.5 | 2,886.7 | 2.57× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,303.5 | 507.0 | 2.57× faster |
| column stack | 3 elements | 1,616.1 | 627.7 | 2.57× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,746.5 | 2,231.0 | 2.58× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 26,359.5 | 10,216.5 | 2.58× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 5,734.0 | 2,221.0 | 2.58× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 741.0 | 287.0 | 2.58× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 21,019.5 | 8,136.5 | 2.58× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 934.0 | 361.5 | 2.58× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 25,854.5 | 10,003.5 | 2.58× faster |
| maximum | 3 elements | 380.3 | 147.0 | 2.59× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 17,997.0 | 6,955.0 | 2.59× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 991.5 | 383.0 | 2.59× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 17,999.0 | 6,952.5 | 2.59× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,478.5 | 571.0 | 2.59× faster |
| interp | 3 elements | 789.5 | 304.8 | 2.59× faster |
| fmin | 3 elements | 428.5 | 165.4 | 2.59× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 1,366.0 | 526.0 | 2.60× faster |
| where(condition): 2d | 8 × 2 | 693.1 | 266.8 | 2.60× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 19,545.0 | 7,517.0 | 2.60× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,209.5 | 465.0 | 2.60× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,830.0 | 2,239.0 | 2.60× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 25,365.0 | 9,735.5 | 2.61× faster |
| operator.left shift | 3 elements | 420.4 | 161.3 | 2.61× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 3,038.5 | 1,165.5 | 2.61× faster |
| flip | 3 elements | 414.0 | 158.8 | 2.61× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,289.0 | 494.0 | 2.61× faster |
| integer negative | 3 elements, int64 | 357.1 | 136.8 | 2.61× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 19,618.0 | 7,510.0 | 2.61× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 24,935.5 | 9,538.5 | 2.61× faster |
| round.decimals | 3 elements | 2,332.6 | 892.2 | 2.61× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,454.0 | 2,084.0 | 2.62× faster |
| integer divide | 3 elements, int64 | 804.5 | 306.9 | 2.62× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 18,548.5 | 7,074.0 | 2.62× faster |
| unique: return counts | 512 elements | 13,186.3 | 5,020.8 | 2.63× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 26,201.0 | 9,972.5 | 2.63× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,247.0 | 474.5 | 2.63× faster |
| matmul | 1,024 elements | 873.4 | 332.2 | 2.63× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,365.0 | 519.0 | 2.63× faster |
| logical xor | 1,024 elements | 1,605.0 | 610.1 | 2.63× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,418.0 | 2,059.5 | 2.63× faster |
| Output reuse: invert | 8 × 3, int64 | 382.6 | 145.4 | 2.63× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 5,083.5 | 1,931.5 | 2.63× faster |
| Output reuse: isneginf | 512 × 3, float64 | 1,976.9 | 750.9 | 2.63× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,287.0 | 488.0 | 2.64× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,402.0 | 531.5 | 2.64× faster |
| operator.xor | 1,024 elements | 712.1 | 269.2 | 2.65× faster |
| Arguments: diff order axis | 512 × 3, float64 | 9,833.7 | 3,717.2 | 2.65× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,243.0 | 1,601.5 | 2.65× faster |
| Output reuse: negative | 8 × 3, float64 | 397.7 | 150.0 | 2.65× faster |
| positive | 3 elements | 334.2 | 126.0 | 2.65× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,213.5 | 1,588.5 | 2.65× faster |
| frombuffer.offset | 1,024 elements | 489.7 | 184.6 | 2.65× faster |
| integer operator.absolute | 1,024 elements, int64 | 670.1 | 252.6 | 2.65× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 732.7 | 275.7 | 2.66× faster |
| frombuffer.offset | 3 elements | 493.1 | 185.5 | 2.66× faster |
| Output reuse: abs | 8 × 3, float64 | 396.8 | 149.2 | 2.66× faster |
| integer operator.equal | 3 elements, int64 | 395.1 | 148.5 | 2.66× faster |
| integer operator.not equal | 3 elements, int64 | 394.4 | 148.1 | 2.66× faster |
| integer operator.less | 3 elements, int64 | 394.7 | 148.2 | 2.66× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,566.0 | 2,089.5 | 2.66× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,328.0 | 498.5 | 2.66× faster |
| Output reuse: isnan | 8 × 3, float64 | 400.9 | 150.4 | 2.67× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 758.5 | 284.5 | 2.67× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,525.0 | 2,072.0 | 2.67× faster |
| integer operator.less equal | 3 elements, int64 | 394.4 | 147.9 | 2.67× faster |
| integer positive | 3 elements, int64 | 336.9 | 126.3 | 2.67× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 1,044.5 | 391.5 | 2.67× faster |
| integer operator.greater equal | 3 elements, int64 | 395.1 | 148.0 | 2.67× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 25,732.5 | 9,635.5 | 2.67× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,446.0 | 541.0 | 2.67× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,341.5 | 1,249.5 | 2.67× faster |
| integer operator.greater | 3 elements, int64 | 395.3 | 147.8 | 2.67× faster |
| squeeze | 1 × 3 | 281.1 | 105.1 | 2.67× faster |
| Output reuse: positive | 8 × 3, float64 | 393.8 | 147.2 | 2.68× faster |
| divide | 3 elements | 356.9 | 133.4 | 2.68× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 959.5 | 358.5 | 2.68× faster |
| true divide | 3 elements | 356.9 | 133.3 | 2.68× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 3,932.5 | 1,468.5 | 2.68× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,413.5 | 527.5 | 2.68× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,549.5 | 2,066.5 | 2.69× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 25,805.0 | 9,604.0 | 2.69× faster |
| Output reuse: log1p | 512 × 3, float64 | 12,816.2 | 4,763.6 | 2.69× faster |
| Output reuse: arcsin | 512 × 3, float64 | 9,213.6 | 3,423.6 | 2.69× faster |
| sqrt | 3 elements | 326.6 | 121.3 | 2.69× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 405.4 | 150.3 | 2.70× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,516.0 | 2,043.5 | 2.70× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 777.5 | 288.0 | 2.70× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,484.0 | 549.4 | 2.70× faster |
| Output reuse: log2 | 512 × 3, float64 | 10,798.3 | 3,995.7 | 2.70× faster |
| integer true divide | 3 elements, int64 | 817.3 | 302.4 | 2.70× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 13,210.5 | 4,887.5 | 2.70× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,807.5 | 2,148.0 | 2.70× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,425.5 | 526.5 | 2.71× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,412.5 | 521.5 | 2.71× faster |
| arccos | 1,024 elements | 6,391.6 | 2,358.5 | 2.71× faster |
| arange | 3 elements | 354.1 | 130.6 | 2.71× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,740.5 | 2,114.5 | 2.71× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 18,827.5 | 6,932.0 | 2.72× faster |
| floor divide | 3 elements | 392.1 | 144.2 | 2.72× faster |
| argwhere | 1,024 elements | 5,097.9 | 1,874.7 | 2.72× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 898.9 | 330.5 | 2.72× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,465.5 | 538.8 | 2.72× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,998.0 | 734.0 | 2.72× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,477.0 | 542.5 | 2.72× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,283.5 | 1,572.5 | 2.72× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,467.5 | 1,638.5 | 2.73× faster |
| operator.right shift | 1,024 elements | 820.0 | 299.9 | 2.73× faster |
| vstack | 3 elements | 1,783.3 | 650.9 | 2.74× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 961.0 | 350.5 | 2.74× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 3,854.5 | 1,405.5 | 2.74× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 719.5 | 262.0 | 2.75× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,365.0 | 496.5 | 2.75× faster |
| dot | 1,024 elements | 644.2 | 234.2 | 2.75× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 19,146.0 | 6,958.0 | 2.75× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 18,641.5 | 6,771.0 | 2.75× faster |
| vector norm: ord=0, axis=0 | 512 elements | 3,196.7 | 1,160.0 | 2.76× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 5,196.0 | 1,884.5 | 2.76× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 24,893.0 | 9,012.5 | 2.76× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,694.0 | 2,060.0 | 2.76× faster |
| integer operator.invert | 3 elements, int64 | 349.8 | 126.5 | 2.77× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,468.7 | 531.1 | 2.77× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 3,827.5 | 1,384.0 | 2.77× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,737.0 | 2,071.0 | 2.77× faster |
| array equiv | 1,024 elements | 1,818.0 | 654.8 | 2.78× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,870.0 | 2,113.0 | 2.78× faster |
| Output reuse: fabs | 8 × 3, float64 | 408.2 | 146.9 | 2.78× faster |
| Output reuse: hypot | 8 × 3, float64 | 841.2 | 302.4 | 2.78× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,282.5 | 461.0 | 2.78× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1,241.0 | 446.0 | 2.78× faster |
| Output reuse: isinf | 8 × 3, float64 | 403.2 | 144.6 | 2.79× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,382.0 | 495.0 | 2.79× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 692.5 | 248.0 | 2.79× faster |
| negative | 3 elements | 343.4 | 122.9 | 2.79× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 4,768.0 | 1,702.0 | 2.80× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 24,445.0 | 8,715.0 | 2.80× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 25,364.0 | 9,038.5 | 2.81× faster |
| sort | 3 elements, non-monotonic | 792.8 | 282.0 | 2.81× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 24,507.0 | 8,715.0 | 2.81× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,480.5 | 1,237.5 | 2.81× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 1,028.0 | 365.5 | 2.81× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 7,005.3 | 2,490.6 | 2.81× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,314.0 | 467.0 | 2.81× faster |
| Arguments: reshape copy | 8 × 3, float64 | 1,084.8 | 385.0 | 2.82× faster |
| remainder | 3 elements | 388.4 | 137.8 | 2.82× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,211.0 | 429.5 | 2.82× faster |
| Arguments: stack dtype | 8 × 3, float64 | 2,363.6 | 838.2 | 2.82× faster |
| mod | 3 elements | 389.1 | 137.7 | 2.83× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 1,005.0 | 355.5 | 2.83× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,528.9 | 540.8 | 2.83× faster |
| diff | 1,024 elements | 2,259.6 | 798.9 | 2.83× faster |
| diag | 32 elements | 1,263.5 | 446.7 | 2.83× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 19,143.5 | 6,762.5 | 2.83× faster |
| logical not | 3 elements | 335.7 | 118.4 | 2.84× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 701.0 | 247.0 | 2.84× faster |
| Output reuse: sign | 512 × 3, float64 | 1,621.7 | 570.9 | 2.84× faster |
| abs | 3 elements | 342.6 | 120.6 | 2.84× faster |
| Output reuse: isfinite | 8 × 3, float64 | 423.8 | 149.1 | 2.84× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,417.0 | 498.5 | 2.84× faster |
| arange | 1,024 elements | 658.6 | 231.5 | 2.84× faster |
| invert | 1,024 elements | 569.5 | 200.1 | 2.85× faster |
| 3D vector absolute value | pre-existing rows | 343.4 | 120.6 | 2.85× faster |
| diag | 3 elements | 1,012.1 | 355.3 | 2.85× faster |
| absolute | 3 elements | 342.8 | 120.2 | 2.85× faster |
| integer operator.absolute | 3 elements, int64 | 350.9 | 123.0 | 2.85× faster |
| count nonzero | 3 elements | 282.0 | 98.7 | 2.86× faster |
| 2D vector absolute value | pre-existing rows | 343.6 | 120.2 | 2.86× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,590.0 | 1,255.5 | 2.86× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,419.0 | 1,544.5 | 2.86× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,190.5 | 415.5 | 2.87× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 4,433.5 | 1,547.0 | 2.87× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 703.0 | 245.0 | 2.87× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 4,745.0 | 1,652.5 | 2.87× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,182.0 | 411.5 | 2.87× faster |
| integer operator.multiply | 1,024 elements, int64 | 860.6 | 299.6 | 2.87× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,528.5 | 1,228.0 | 2.87× faster |
| Output reuse: arccos | 512 × 3, float64 | 9,585.6 | 3,333.8 | 2.88× faster |
| inner | 1,024 elements | 845.9 | 293.7 | 2.88× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,432.0 | 497.0 | 2.88× faster |
| hypot | 1,024 elements | 9,071.4 | 3,145.7 | 2.88× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,676.5 | 2,313.0 | 2.89× faster |
| fliplr | 3 elements | 346.8 | 120.0 | 2.89× faster |
| fliplr | 1,024 elements | 348.3 | 120.4 | 2.89× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 24,238.0 | 8,377.0 | 2.89× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,433.5 | 495.0 | 2.90× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,132.5 | 391.0 | 2.90× faster |
| round.decimals | 1,024 elements | 3,644.3 | 1,256.6 | 2.90× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,185.0 | 408.5 | 2.90× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,182.5 | 407.5 | 2.90× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 24,586.0 | 8,472.0 | 2.90× faster |
| bitwise not | 1,024 elements | 584.8 | 201.5 | 2.90× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,917.6 | 660.3 | 2.90× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,647.0 | 1,255.5 | 2.90× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 1,216.2 | 418.6 | 2.91× faster |
| around.decimals | 1,024 elements | 3,676.4 | 1,264.4 | 2.91× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,202.5 | 413.5 | 2.91× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,793.5 | 2,330.5 | 2.92× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,467.5 | 1,532.5 | 2.92× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,613.0 | 1,582.0 | 2.92× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,575.5 | 1,568.0 | 2.92× faster |
| flatnonzero | 3 elements | 876.5 | 300.3 | 2.92× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,982.0 | 1,021.5 | 2.92× faster |
| Arguments: take wrap | 512 × 3, float64 | 3,240.5 | 1,109.9 | 2.92× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 18,387.5 | 6,297.0 | 2.92× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,491.5 | 1,536.0 | 2.92× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,475.5 | 504.5 | 2.92× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 755.5 | 258.0 | 2.93× faster |
| array equal | 1,024 elements | 1,635.4 | 557.9 | 2.93× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,530.5 | 1,544.5 | 2.93× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 1,458.0 | 497.0 | 2.93× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 5,189.3 | 1,767.9 | 2.94× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,913.0 | 2,354.0 | 2.94× faster |
| Output reuse: isposinf | 512 × 3, float64 | 2,470.7 | 840.7 | 2.94× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,292.0 | 1,120.0 | 2.94× faster |
| add | 1,024 elements | 757.4 | 257.2 | 2.94× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 18,435.5 | 6,259.5 | 2.95× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,595.5 | 1,559.5 | 2.95× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,357.5 | 460.5 | 2.95× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 1,185.5 | 401.5 | 2.95× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 4,525.5 | 1,530.5 | 2.96× faster |
| integer operator.negative | 3 elements, int64 | 378.5 | 128.0 | 2.96× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,272.0 | 429.5 | 2.96× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,481.0 | 500.0 | 2.96× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,513.0 | 510.5 | 2.96× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 13,383.0 | 4,514.5 | 2.96× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,575.5 | 1,541.0 | 2.97× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,552.5 | 1,196.0 | 2.97× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 4,583.5 | 1,543.0 | 2.97× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 8,207.0 | 2,762.0 | 2.97× faster |
| Output reuse: clip | 8 × 3, float64 | 1,834.2 | 617.1 | 2.97× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,848.5 | 2,303.5 | 2.97× faster |
| linspace: dtype=float64 | 512 samples | 5,507.2 | 1,851.0 | 2.98× faster |
| random.rand | 3 elements | 522.7 | 175.6 | 2.98× faster |
| sign | 1,024 elements | 1,200.9 | 403.2 | 2.98× faster |
| operator.matmul | 1,024 elements | 888.4 | 298.1 | 2.98× faster |
| expm1 | 1,024 elements | 7,470.3 | 2,506.3 | 2.98× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,566.5 | 1,531.0 | 2.98× faster |
| broadcast arrays | 3 elements | 1,054.7 | 353.6 | 2.98× faster |
| broadcast arrays | 1,024 elements | 1,056.5 | 353.8 | 2.99× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,303.5 | 436.5 | 2.99× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,400.0 | 468.5 | 2.99× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,152.0 | 385.5 | 2.99× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 2,228.3 | 745.6 | 2.99× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,345.5 | 1,453.5 | 2.99× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,166.0 | 390.0 | 2.99× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,412.0 | 472.0 | 2.99× faster |
| Arguments: index range | 512 × 3, float64 | 27,370.6 | 9,147.5 | 2.99× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,168.5 | 390.5 | 2.99× faster |
| linspace: dtype=bool | 512 samples | 6,247.8 | 2,087.4 | 2.99× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 4,540.0 | 1,516.0 | 2.99× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 1,154.0 | 385.0 | 3.00× faster |
| vecdot | 1,024 elements | 805.4 | 268.5 | 3.00× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,326.0 | 442.0 | 3.00× faster |
| 3D vector unary plus | pre-existing rows | 354.7 | 118.2 | 3.00× faster |
| in-place floor divide | 3 elements | 990.5 | 330.0 | 3.00× faster |
| integer operator.true divide | 3 elements, int64 | 826.8 | 275.2 | 3.00× faster |
| Arguments: take wrap | 8 × 3, float64 | 1,035.0 | 344.3 | 3.01× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 1,002.0 | 333.0 | 3.01× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,293.5 | 1,425.5 | 3.01× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,767.0 | 1,250.5 | 3.01× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,770.0 | 1,250.5 | 3.01× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,342.5 | 445.0 | 3.02× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 24,071.0 | 7,967.0 | 3.02× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,168.0 | 386.5 | 3.02× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,345.5 | 445.0 | 3.02× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,727.0 | 1,232.0 | 3.03× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 999.0 | 330.0 | 3.03× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,201.0 | 1,057.0 | 3.03× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 772.5 | 255.0 | 3.03× faster |
| left shift | 1,024 elements | 684.3 | 225.8 | 3.03× faster |
| Array protocol: reversed | 1,024 int64 elements | 26,423.4 | 8,712.6 | 3.03× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 3,771.5 | 1,243.0 | 3.03× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,977.0 | 981.0 | 3.03× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,381.0 | 455.0 | 3.04× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 613.8 | 202.2 | 3.04× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,477.0 | 486.3 | 3.04× faster |
| Output reuse: radians | 512 × 3, float64 | 2,408.9 | 793.1 | 3.04× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,736.5 | 1,229.0 | 3.04× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,327.5 | 436.5 | 3.04× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 1,172.5 | 385.5 | 3.04× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 1,206.5 | 396.5 | 3.04× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 4,580.5 | 1,505.0 | 3.04× faster |
| bitwise invert | 1,024 elements | 586.1 | 192.5 | 3.04× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,579.5 | 1,175.0 | 3.05× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 705.5 | 231.5 | 3.05× faster |
| fmin.different | 3 elements | 389.3 | 127.7 | 3.05× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,736.5 | 1,225.0 | 3.05× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 8,538.0 | 2,795.0 | 3.05× faster |
| Output reuse: divmod | 512 × 3, float64 | 14,908.2 | 4,880.1 | 3.05× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 24,413.5 | 7,991.5 | 3.05× faster |
| Arguments: unique equal nan | 512 elements | 11,661.0 | 3,814.3 | 3.06× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 3,771.5 | 1,233.5 | 3.06× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 1,170.0 | 382.5 | 3.06× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,899.5 | 2,255.5 | 3.06× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,423.0 | 465.0 | 3.06× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,189.0 | 388.5 | 3.06× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,793.5 | 1,238.0 | 3.06× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,698.5 | 2,186.0 | 3.06× faster |
| bool | scalar 3 | 255.4 | 83.2 | 3.07× faster |
| logical not | 1,024 elements | 1,088.0 | 354.4 | 3.07× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,549.0 | 1,480.0 | 3.07× faster |
| variable-count repeat | 512 elements, float64, reversed | 15,454.5 | 5,025.5 | 3.08× faster |
| eye | 2 × 2 | 1,026.6 | 333.6 | 3.08× faster |
| Output reuse: floor divide | 512 × 3, float64 | 13,655.4 | 4,433.5 | 3.08× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 2,254.7 | 731.6 | 3.08× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 21,681.5 | 7,035.0 | 3.08× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 18,022.0 | 5,840.0 | 3.09× faster |
| Arguments: stack axis | 8 × 3, float64 | 2,469.0 | 799.8 | 3.09× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 779.5 | 252.5 | 3.09× faster |
| trace | 1 × 3 | 969.1 | 313.6 | 3.09× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 18,092.0 | 5,851.0 | 3.09× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,404.0 | 454.0 | 3.09× faster |
| bool | scalar 1,024 | 255.6 | 82.6 | 3.09× faster |
| array equal | 3 elements | 1,243.4 | 401.6 | 3.10× faster |
| ix  | 1,024 elements | 1,896.7 | 612.4 | 3.10× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,318.5 | 424.5 | 3.11× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 1,767.5 | 569.0 | 3.11× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,336.0 | 430.0 | 3.11× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,362.5 | 438.5 | 3.11× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 4,597.0 | 1,478.5 | 3.11× faster |
| Array method: prod | 3 elements | 659.8 | 212.2 | 3.11× faster |
| array equiv | 3 elements | 1,477.5 | 475.0 | 3.11× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 21,411.5 | 6,881.0 | 3.11× faster |
| ptp | 1,024 elements | 2,447.6 | 785.9 | 3.11× faster |
| Output reuse: round | 512 × 3, float64 | 1,390.0 | 446.3 | 3.11× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 4,594.5 | 1,473.5 | 3.12× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,404.0 | 450.0 | 3.12× faster |
| squared length | 1,024 elements | 711.1 | 227.8 | 3.12× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,196.0 | 383.0 | 3.12× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,844.5 | 1,230.5 | 3.12× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,368.0 | 437.5 | 3.13× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,894.0 | 1,245.0 | 3.13× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,453.5 | 1,422.0 | 3.13× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,383.0 | 441.0 | 3.14× faster |
| integer operator.positive | 3 elements, int64 | 370.2 | 117.9 | 3.14× faster |
| trace | 32 × 32 | 986.3 | 314.1 | 3.14× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,071.5 | 1,613.0 | 3.14× faster |
| Array method: prod | 1,024 elements | 1,708.9 | 543.5 | 3.14× faster |
| Arguments: clip bounds | 512 × 3, float64 | 2,595.4 | 824.9 | 3.15× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,330.0 | 422.5 | 3.15× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 708.5 | 225.0 | 3.15× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,855.5 | 1,540.0 | 3.15× faster |
| 2D vector unary plus | pre-existing rows | 372.7 | 118.2 | 3.15× faster |
| variable-count repeat | 512 elements, float64, contiguous | 15,013.0 | 4,760.5 | 3.15× faster |
| Arguments: take clip | 8 × 3, float64 | 1,074.0 | 340.2 | 3.16× faster |
| 3D vector negation | pre-existing rows | 364.0 | 115.2 | 3.16× faster |
| linspace: dtype=int64 | 512 samples | 7,058.3 | 2,232.5 | 3.16× faster |
| nanmax | 1,024 elements, finite/NaN | 2,833.2 | 895.9 | 3.16× faster |
| 2D vector negation | pre-existing rows | 363.1 | 114.8 | 3.16× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,921.5 | 1,555.5 | 3.16× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,402.0 | 1,075.0 | 3.16× faster |
| isneginf | 1,024 elements | 1,764.3 | 557.4 | 3.17× faster |
| moveaxis | 1 × 3 | 2,152.9 | 679.3 | 3.17× faster |
| operator.left shift | 1,024 elements | 771.2 | 243.2 | 3.17× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,386.5 | 436.5 | 3.18× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 3,799.0 | 1,196.0 | 3.18× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 1,066.9 | 335.2 | 3.18× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 369.0 | 115.9 | 3.18× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,430.5 | 449.0 | 3.19× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,336.4 | 419.3 | 3.19× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 741.5 | 232.5 | 3.19× faster |
| argmin | 1,024 elements | 1,179.2 | 368.6 | 3.20× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,232.5 | 1,321.5 | 3.20× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 3,692.0 | 1,152.5 | 3.20× faster |
| Arguments: searchsorted right | 512 elements | 973.9 | 304.0 | 3.20× faster |
| Output reuse: fmin | 8 × 3, float64 | 676.0 | 211.0 | 3.20× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,260.5 | 1,017.5 | 3.20× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 1,082.0 | 337.6 | 3.20× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,360.5 | 423.5 | 3.21× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,618.5 | 1,434.5 | 3.22× faster |
| Array protocol: contains | 1,024 int64 elements | 1,768.1 | 549.0 | 3.22× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,206.5 | 1,305.5 | 3.22× faster |
| log10 | 1,024 elements | 9,350.7 | 2,896.1 | 3.23× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,467.5 | 454.5 | 3.23× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 3,813.5 | 1,181.0 | 3.23× faster |
| integer operator.invert | 1,024 elements, int64 | 601.6 | 186.2 | 3.23× faster |
| diff | 3 elements | 1,687.6 | 520.9 | 3.24× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 688.7 | 212.2 | 3.25× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,465.5 | 451.0 | 3.25× faster |
| deg2rad | 1,024 elements | 1,752.3 | 539.2 | 3.25× faster |
| full like | 1,024 elements | 1,127.1 | 346.6 | 3.25× faster |
| Arguments: clip aliases | 512 × 3, float64 | 2,943.9 | 905.2 | 3.25× faster |
| ix  | 3 elements | 1,900.2 | 584.2 | 3.25× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,437.0 | 441.5 | 3.25× faster |
| cumsum | 1,024 elements | 3,813.5 | 1,169.2 | 3.26× faster |
| moveaxis | 16 × 64 | 2,109.5 | 645.6 | 3.27× faster |
| degrees | 1,024 elements | 1,756.0 | 536.1 | 3.28× faster |
| radians | 1,024 elements | 1,763.0 | 537.3 | 3.28× faster |
| rad2deg | 1,024 elements | 1,759.1 | 536.0 | 3.28× faster |
| full | 1,024 elements | 993.2 | 301.8 | 3.29× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,977.3 | 600.8 | 3.29× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,421.0 | 431.5 | 3.29× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,526.0 | 462.5 | 3.30× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,410.0 | 1,334.5 | 3.30× faster |
| Output reuse: fmax | 8 × 3, float64 | 676.9 | 204.5 | 3.31× faster |
| variable-count repeat | 512 elements, int64, contiguous | 14,783.0 | 4,464.5 | 3.31× faster |
| distance | 1,024 elements | 2,329.1 | 702.7 | 3.31× faster |
| stack | 1,024 elements | 2,802.5 | 845.0 | 3.32× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 4,068.0 | 1,226.0 | 3.32× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 679.0 | 204.6 | 3.32× faster |
| Output reuse: degrees | 512 × 3, float64 | 2,399.5 | 722.5 | 3.32× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,435.0 | 432.0 | 3.32× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,420.5 | 427.5 | 3.32× faster |
| variable-count repeat | 512 elements, int64, reversed | 15,627.5 | 4,699.5 | 3.33× faster |
| Output reuse: maximum | 512 × 3, float64 | 1,406.6 | 422.7 | 3.33× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,443.5 | 433.5 | 3.33× faster |
| integer positive | 1,024 elements, int64 | 610.0 | 183.1 | 3.33× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,448.0 | 434.5 | 3.33× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,425.0 | 427.5 | 3.33× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,408.0 | 421.5 | 3.34× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,287.5 | 1,281.0 | 3.35× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,464.5 | 437.5 | 3.35× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 4,309.5 | 1,286.5 | 3.35× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 3,763.0 | 1,122.0 | 3.35× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,435.0 | 1,322.0 | 3.35× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,462.5 | 1,627.5 | 3.36× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,492.0 | 444.5 | 3.36× faster |
| in-place power | 1,024 elements | 816.5 | 243.0 | 3.36× faster |
| Output reuse: logical not | 512 × 3, float64 | 1,500.6 | 446.5 | 3.36× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,459.0 | 434.0 | 3.36× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 3,868.0 | 1,149.0 | 3.37× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,336.0 | 1,288.0 | 3.37× faster |
| Array protocol: iter | 1,024 int64 elements | 28,841.2 | 8,566.9 | 3.37× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,451.0 | 431.0 | 3.37× faster |
| Output reuse: expm1 | 512 × 3, float64 | 11,562.3 | 3,433.3 | 3.37× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,509.5 | 448.0 | 3.37× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 814.0 | 241.5 | 3.37× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 18,523.5 | 5,489.5 | 3.37× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,434.5 | 1,312.5 | 3.38× faster |
| Array method: sum | 1,024 elements | 770.8 | 227.7 | 3.39× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 3,996.5 | 1,180.5 | 3.39× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,358.0 | 1,578.0 | 3.40× faster |
| take | 3 elements | 870.3 | 256.3 | 3.40× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,817.5 | 1,418.5 | 3.40× faster |
| in-place power | 3 elements | 491.0 | 144.5 | 3.40× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,474.0 | 433.5 | 3.40× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,325.5 | 1,564.5 | 3.40× faster |
| Array method: min | 3 elements | 547.5 | 160.6 | 3.41× faster |
| linspace: retstep=True | 512 samples | 5,230.3 | 1,533.6 | 3.41× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,151.0 | 1,216.0 | 3.41× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,571.0 | 460.0 | 3.42× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 725.3 | 212.3 | 3.42× faster |
| Output reuse: log10 | 512 × 3, float64 | 13,662.5 | 3,997.2 | 3.42× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,311.5 | 968.0 | 3.42× faster |
| Array method: max | 3 elements | 544.7 | 159.1 | 3.42× faster |
| eye | 32 × 32 | 1,456.7 | 424.3 | 3.43× faster |
| nanmin | 1,024 elements, finite/NaN | 2,829.4 | 824.0 | 3.43× faster |
| Output reuse: fmin | 512 × 3, float64 | 1,426.9 | 415.5 | 3.43× faster |
| Output reuse: ptp | 8 × 3, float64 | 3,235.3 | 941.3 | 3.44× faster |
| Output reuse: fmax | 512 × 3, float64 | 1,420.6 | 412.7 | 3.44× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,372.5 | 397.5 | 3.45× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,417.5 | 410.5 | 3.45× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,180.5 | 1,208.5 | 3.46× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 1,146.8 | 331.5 | 3.46× faster |
| Array method: any | 3 elements | 1,228.8 | 354.4 | 3.47× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 1,090.5 | 314.0 | 3.47× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,508.5 | 434.0 | 3.48× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 2,018.4 | 579.8 | 3.48× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,841.0 | 1,390.5 | 3.48× faster |
| sum method: out | 8 × 4 × 3, float64 | 1,889.9 | 541.6 | 3.49× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 19,657.0 | 5,622.0 | 3.50× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 13,069.5 | 3,737.0 | 3.50× faster |
| take | 1,024 elements | 2,276.6 | 650.8 | 3.50× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,421.0 | 406.0 | 3.50× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,205.0 | 1,487.0 | 3.50× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 1,104.0 | 314.5 | 3.51× faster |
| cross | 1,024 × 3 | 22,852.5 | 6,491.4 | 3.52× faster |
| isposinf | 1,024 elements | 2,188.5 | 621.4 | 3.52× faster |
| Output reuse: copysign | 8 × 3, float64 | 656.9 | 186.5 | 3.52× faster |
| Output reuse: minimum | 512 × 3, float64 | 1,430.3 | 405.8 | 3.52× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 19,229.5 | 5,449.5 | 3.53× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,221.0 | 346.0 | 3.53× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 4,200.0 | 1,188.0 | 3.54× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 21,065.5 | 5,958.5 | 3.54× faster |
| Output reuse: argmin | 8 × 3, float64 | 922.2 | 260.2 | 3.54× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 13,294.0 | 3,750.0 | 3.55× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 12,149.0 | 3,426.0 | 3.55× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,251.5 | 1,193.5 | 3.56× faster |
| rollaxis | 16 × 64 | 619.8 | 173.7 | 3.57× faster |
| integer operator.positive | 1,024 elements, int64 | 645.9 | 181.0 | 3.57× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 3,798.0 | 1,062.0 | 3.58× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 21,550.5 | 6,021.5 | 3.58× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,478.5 | 413.0 | 3.58× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 20,041.5 | 5,593.0 | 3.58× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,473.5 | 411.0 | 3.59× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 12,384.0 | 3,449.5 | 3.59× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 6,132.0 | 1,707.0 | 3.59× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,661.0 | 1,297.0 | 3.59× faster |
| sin out | 512 elements | 4,039.9 | 1,123.7 | 3.60× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 13,220.5 | 3,677.0 | 3.60× faster |
| Output reuse: less | 8 × 3, float64 | 656.8 | 182.4 | 3.60× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,445.5 | 1,234.0 | 3.60× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 27,715.5 | 7,687.0 | 3.61× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,393.5 | 941.0 | 3.61× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,560.5 | 1,263.0 | 3.61× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,495.0 | 414.0 | 3.61× faster |
| logical or | 1,024 elements | 1,608.6 | 445.4 | 3.61× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 22,024.0 | 6,092.5 | 3.61× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 12,113.5 | 3,347.0 | 3.62× faster |
| Output reuse: maximum | 8 × 3, float64 | 675.3 | 186.4 | 3.62× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,266.0 | 349.0 | 3.63× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 6,176.0 | 1,701.5 | 3.63× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,424.0 | 1,218.5 | 3.63× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,996.5 | 1,375.5 | 3.63× faster |
| Output reuse: argmax | 8 × 3, float64 | 939.0 | 258.4 | 3.63× faster |
| Output reuse: cos | 512 × 3, float64 | 10,690.0 | 2,941.5 | 3.63× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 12,404.5 | 3,405.0 | 3.64× faster |
| in-place left shift | 1,024 elements | 1,282.0 | 351.5 | 3.65× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 13,389.5 | 3,664.5 | 3.65× faster |
| Output reuse: copysign | 512 × 3, float64 | 1,903.9 | 521.0 | 3.65× faster |
| around | 1,024 elements | 1,369.1 | 374.6 | 3.65× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,530.0 | 418.5 | 3.66× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,462.5 | 400.0 | 3.66× faster |
| Arguments: index range | 8 × 3, float64 | 2,231.2 | 609.4 | 3.66× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 12,248.0 | 3,338.5 | 3.67× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,914.5 | 1,339.5 | 3.67× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,831.0 | 1,316.5 | 3.67× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 3,198.8 | 871.4 | 3.67× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,422.5 | 387.0 | 3.68× faster |
| Output reuse: minimum | 8 × 3, float64 | 685.7 | 186.2 | 3.68× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 19,852.0 | 5,385.5 | 3.69× faster |
| rollaxis | 1 × 3 | 640.5 | 173.7 | 3.69× faster |
| Arguments: fromiter count | 512 Python integers | 10,335.8 | 2,802.5 | 3.69× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 807.2 | 218.7 | 3.69× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,617.0 | 1,248.5 | 3.70× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,626.5 | 1,249.0 | 3.70× faster |
| hstack | 1,024 elements | 2,099.9 | 566.4 | 3.71× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,957.0 | 1,337.0 | 3.71× faster |
| linalg.norm | 1,024 elements | 1,159.2 | 312.5 | 3.71× faster |
| Output reuse: stack | 8 × 3, float64 | 2,433.9 | 656.1 | 3.71× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 12,264.0 | 3,301.5 | 3.71× faster |
| linspace: endpoint=False | 512 samples | 4,688.1 | 1,260.0 | 3.72× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,744.5 | 1,542.5 | 3.72× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 3,250.3 | 872.5 | 3.73× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 21,659.0 | 5,814.0 | 3.73× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,771.0 | 1,549.0 | 3.73× faster |
| sin | 1,024 elements | 7,035.4 | 1,887.6 | 3.73× faster |
| Output reuse: positive | 512 × 3, float64 | 1,007.1 | 270.2 | 3.73× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,245.5 | 334.0 | 3.73× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 14,016.5 | 3,750.0 | 3.74× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,772.5 | 1,543.5 | 3.74× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,661.0 | 1,243.0 | 3.75× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 831.7 | 221.6 | 3.75× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,939.5 | 1,049.5 | 3.75× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,777.0 | 1,538.5 | 3.75× faster |
| cos | 1,024 elements | 7,605.2 | 2,022.0 | 3.76× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 2,705.2 | 719.2 | 3.76× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,879.0 | 1,297.0 | 3.76× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,696.5 | 1,248.0 | 3.76× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 4,122.7 | 1,093.6 | 3.77× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,722.0 | 1,249.5 | 3.78× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 4,007.4 | 1,058.7 | 3.79× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 2,051.0 | 541.2 | 3.79× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,272.5 | 335.5 | 3.79× faster |
| fromiter | 1,024 elements | 19,701.8 | 5,188.3 | 3.80× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 1,861.0 | 490.0 | 3.80× faster |
| Output reuse: sin | 512 × 3, float64 | 10,352.3 | 2,725.3 | 3.80× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,019.5 | 1,319.0 | 3.81× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 2,440.8 | 640.9 | 3.81× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 11,735.5 | 3,076.5 | 3.81× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 12,553.0 | 3,290.0 | 3.82× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,211.0 | 1,364.0 | 3.82× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,952.0 | 1,293.0 | 3.83× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 836.1 | 218.1 | 3.83× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,179.5 | 1,350.5 | 3.84× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 12,870.0 | 3,354.5 | 3.84× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,063.0 | 1,059.0 | 3.84× faster |
| int64 | scalar 1,024 | 311.2 | 81.1 | 3.84× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,977.5 | 1,297.0 | 3.84× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,666.5 | 1,476.5 | 3.84× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 843.7 | 219.8 | 3.84× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 6,736.5 | 1,752.5 | 3.84× faster |
| 2D vector addition | indexed row, tuple as right operand | 857.8 | 222.8 | 3.85× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,340.5 | 1,385.0 | 3.86× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 11,634.5 | 3,014.5 | 3.86× faster |
| intp | scalar 1,024 | 314.9 | 81.4 | 3.87× faster |
| 2D vector addition | indexed row, tuple as left operand | 856.0 | 221.0 | 3.87× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 1,576.5 | 407.0 | 3.87× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,261.5 | 1,357.5 | 3.88× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 14,302.0 | 3,689.5 | 3.88× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 12,771.0 | 3,294.0 | 3.88× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 12,688.0 | 3,272.0 | 3.88× faster |
| Output reuse: less equal | 8 × 3, float64 | 656.7 | 169.3 | 3.88× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 14,234.5 | 3,668.5 | 3.88× faster |
| int64 | scalar 3 | 313.7 | 80.8 | 3.88× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 13,885.5 | 3,576.5 | 3.88× faster |
| expand dims | 3 elements | 1,263.4 | 324.6 | 3.89× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,661.0 | 1,454.0 | 3.89× faster |
| 3D vector addition | indexed row, tuple as right operand | 876.7 | 225.0 | 3.90× faster |
| Output reuse: equal | 8 × 3, float64 | 659.7 | 169.3 | 3.90× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 2,428.3 | 621.1 | 3.91× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,893.0 | 1,250.5 | 3.91× faster |
| intp | scalar 3 | 317.1 | 81.0 | 3.91× faster |
| Output reuse: tan | 512 × 3, float64 | 11,100.5 | 2,835.5 | 3.91× faster |
| Output reuse: greater equal | 8 × 3, float64 | 667.2 | 170.4 | 3.92× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 867.3 | 221.4 | 3.92× faster |
| full like | 3 elements | 839.9 | 214.3 | 3.92× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,212.5 | 1,328.5 | 3.92× faster |
| Arguments: searchsorted right | 8 elements | 950.7 | 242.1 | 3.93× faster |
| Output reuse: not equal | 8 × 3, float64 | 666.2 | 169.6 | 3.93× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 848.6 | 215.7 | 3.93× faster |
| Arguments: full like shape | 8 × 3, float64 | 1,161.2 | 294.5 | 3.94× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 11,834.0 | 2,998.5 | 3.95× faster |
| 3D vector addition | indexed row, tuple as left operand | 881.6 | 223.2 | 3.95× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,220.5 | 1,321.5 | 3.95× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 1,264.6 | 319.6 | 3.96× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 5,566.0 | 1,406.0 | 3.96× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 842.5 | 212.7 | 3.96× faster |
| Output reuse: greater | 8 × 3, float64 | 665.5 | 168.0 | 3.96× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,386.5 | 349.5 | 3.97× faster |
| Arguments: stack axis | 512 × 3, float64 | 5,761.5 | 1,450.9 | 3.97× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,261.0 | 317.5 | 3.97× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 888.2 | 223.5 | 3.97× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 11,774.5 | 2,951.0 | 3.99× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 1,279.1 | 320.5 | 3.99× faster |
| identity | 2 × 2 | 1,418.3 | 355.3 | 3.99× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,040.0 | 1,012.0 | 3.99× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 5,089.0 | 1,274.5 | 3.99× faster |
| Arguments: index tuple | 8 × 3, float64 | 1,697.4 | 424.2 | 4.00× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 873.2 | 218.2 | 4.00× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,980.5 | 1,244.5 | 4.00× faster |
| stack | 3 elements | 2,043.4 | 510.5 | 4.00× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 11,560.5 | 2,888.0 | 4.00× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 891.5 | 222.5 | 4.01× faster |
| full | 3 elements | 676.2 | 168.7 | 4.01× faster |
| expand dims | 1,024 elements | 1,299.0 | 323.6 | 4.01× faster |
| round | 1,024 elements | 1,295.4 | 322.2 | 4.02× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 885.5 | 220.2 | 4.02× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 5,342.5 | 1,327.0 | 4.03× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,047.5 | 1,253.5 | 4.03× faster |
| outer | 1,024 elements | 12,544.8 | 3,112.8 | 4.03× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 4,118.5 | 1,021.5 | 4.03× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 3,288.0 | 814.0 | 4.04× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 5,652.0 | 1,398.5 | 4.04× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,879.5 | 1,204.5 | 4.05× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 5,493.0 | 1,354.5 | 4.06× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 3,963.2 | 973.9 | 4.07× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 4,095.0 | 1,005.5 | 4.07× faster |
| meshgrid | two 32-element vectors | 11,481.9 | 2,811.0 | 4.08× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 877.7 | 214.8 | 4.09× faster |
| Array protocol: iter | 3 int64 elements | 581.6 | 142.3 | 4.09× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 19,672.5 | 4,808.5 | 4.09× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,275.5 | 311.5 | 4.09× faster |
| Output reuse: argmin | 512 × 3, float64 | 4,052.7 | 989.5 | 4.10× faster |
| ravel multi index | 3 elements | 1,085.9 | 265.1 | 4.10× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 3,678.5 | 897.9 | 4.10× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 7,104.5 | 1,734.0 | 4.10× faster |
| amin | 1,024 elements | 1,439.1 | 351.0 | 4.10× faster |
| Arguments: ones like shape | 8 × 3, float64 | 1,160.3 | 282.8 | 4.10× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 13,482.5 | 3,279.0 | 4.11× faster |
| clip | 1,024 elements | 2,316.6 | 562.7 | 4.12× faster |
| Arguments: index tuple | 512 × 3, float64 | 1,727.4 | 419.5 | 4.12× faster |
| broadcast shapes | 1,024 elements | 1,131.3 | 274.6 | 4.12× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 13,360.0 | 3,240.5 | 4.12× faster |
| tan | 1,024 elements | 8,145.3 | 1,972.7 | 4.13× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 5,182.5 | 1,253.5 | 4.13× faster |
| amax | 1,024 elements | 1,450.6 | 350.3 | 4.14× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,259.0 | 1,028.0 | 4.14× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,950.0 | 1,677.5 | 4.14× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 1,166.4 | 281.5 | 4.14× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,400.0 | 337.5 | 4.15× faster |
| broadcast shapes | 3 elements | 1,139.7 | 274.7 | 4.15× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 13,539.5 | 3,258.0 | 4.16× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 21,820.5 | 5,248.0 | 4.16× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 4,222.0 | 1,013.5 | 4.17× faster |
| ones | 1,024 elements | 1,074.4 | 257.5 | 4.17× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,513.0 | 1,081.5 | 4.17× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,365.0 | 1,045.5 | 4.18× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 12,047.0 | 2,882.5 | 4.18× faster |
| unique: return index | 512 elements | 14,681.2 | 3,507.7 | 4.19× faster |
| identity | 32 × 32 | 1,886.1 | 450.2 | 4.19× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,481.0 | 353.0 | 4.20× faster |
| linalg.det | 32 × 32 | 9,852.5 | 2,331.9 | 4.23× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,502.5 | 355.5 | 4.23× faster |
| determinant | 32 × 32 | 9,862.6 | 2,333.2 | 4.23× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 13,801.0 | 3,250.0 | 4.25× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,561.0 | 367.0 | 4.25× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 22,152.0 | 5,190.5 | 4.27× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,429.0 | 1,036.0 | 4.28× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 23,055.5 | 5,386.0 | 4.28× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,546.0 | 1,293.5 | 4.29× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,618.0 | 1,074.5 | 4.30× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,862.5 | 1,590.5 | 4.31× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 22,590.5 | 5,235.0 | 4.32× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,305.0 | 1,224.0 | 4.33× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 8,553.0 | 1,972.0 | 4.34× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 4,349.5 | 1,001.5 | 4.34× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,084.0 | 249.5 | 4.34× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,550.0 | 1,047.0 | 4.35× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 6,071.5 | 1,396.5 | 4.35× faster |
| Array method: any | 1,024 elements | 1,550.0 | 355.8 | 4.36× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 23,247.0 | 5,330.0 | 4.36× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 5,600.5 | 1,282.0 | 4.37× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,403.5 | 321.0 | 4.37× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 5,544.5 | 1,267.5 | 4.37× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 7,756.0 | 1,773.0 | 4.37× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,434.0 | 1,241.5 | 4.38× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 8,779.5 | 2,004.0 | 4.38× faster |
| broadcast to | 1,024 elements | 2,036.4 | 464.8 | 4.38× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 7,692.5 | 1,751.5 | 4.39× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 810.5 | 184.0 | 4.40× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,435.0 | 1,232.0 | 4.41× faster |
| Output reuse: std | 512 × 3, float64 | 29,990.2 | 6,788.2 | 4.42× faster |
| positive | 1,024 elements | 826.1 | 186.7 | 4.42× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,420.5 | 321.0 | 4.43× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,499.5 | 338.5 | 4.43× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 4,252.0 | 959.5 | 4.43× faster |
| interp | 1,024 elements | 7,291.3 | 1,643.2 | 4.44× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,553.5 | 1,251.5 | 4.44× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,409.5 | 317.0 | 4.45× faster |
| Output reuse: sum | 512 × 3, float64 | 9,291.3 | 2,089.0 | 4.45× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 6,210.5 | 1,394.5 | 4.45× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 6,810.5 | 1,528.5 | 4.46× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,547.0 | 346.5 | 4.46× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,417.0 | 1,212.5 | 4.47× faster |
| Output reuse: logical xor | 512 × 3, float64 | 2,174.4 | 486.2 | 4.47× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 9,014.5 | 2,011.5 | 4.48× faster |
| Output reuse: cumsum | 512 × 3, float64 | 8,770.3 | 1,956.3 | 4.48× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 23,115.5 | 5,156.0 | 4.48× faster |
| Output reuse: right shift | 8 × 3, int64 | 761.4 | 169.7 | 4.49× faster |
| repeat | 3 elements | 887.2 | 197.6 | 4.49× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 8,718.0 | 1,937.5 | 4.50× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 2,572.5 | 571.5 | 4.50× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,757.5 | 612.5 | 4.50× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,829.5 | 627.0 | 4.51× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 22,845.5 | 5,057.5 | 4.52× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 750.3 | 166.1 | 4.52× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,499.0 | 331.5 | 4.52× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 671.0 | 148.0 | 4.53× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 749.2 | 165.2 | 4.54× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 750.7 | 165.3 | 4.54× faster |
| integer power | 1,024 elements, int64 | 2,397.9 | 527.6 | 4.54× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,654.5 | 584.0 | 4.55× faster |
| bincount | 1,024 elements | 1,275.8 | 280.4 | 4.55× faster |
| integer pow | 1,024 elements, int64 | 2,395.6 | 526.3 | 4.55× faster |
| ones like | 1,024 elements | 1,355.2 | 297.6 | 4.55× faster |
| broadcast to | 3 elements | 2,093.5 | 459.1 | 4.56× faster |
| Output reuse: cumprod | 512 × 3, float64 | 8,952.0 | 1,962.0 | 4.56× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,207.0 | 264.5 | 4.56× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 22,776.0 | 4,990.5 | 4.56× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,995.5 | 874.5 | 4.57× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,835.5 | 620.5 | 4.57× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,578.0 | 345.0 | 4.57× faster |
| 2D vector addition | existing row, tuple as right operand | 700.3 | 153.0 | 4.58× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,666.0 | 582.0 | 4.58× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,726.0 | 595.0 | 4.58× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,193.5 | 260.5 | 4.58× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,691.5 | 587.0 | 4.59× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 6,825.0 | 1,488.0 | 4.59× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,418.5 | 309.0 | 4.59× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,507.5 | 328.0 | 4.60× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,824.5 | 612.5 | 4.61× faster |
| Output reuse: var | 512 × 3, float64 | 29,038.2 | 6,295.5 | 4.61× faster |
| 2D vector addition | existing row, tuple as left operand | 691.2 | 149.8 | 4.61× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 10,115.0 | 2,187.7 | 4.62× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 27,112.0 | 5,850.5 | 4.63× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,881.5 | 406.0 | 4.63× faster |
| Output reuse: left shift | 8 × 3, int64 | 762.9 | 164.6 | 4.63× faster |
| Output reuse: remainder | 512 × 3, float64 | 12,145.7 | 2,619.5 | 4.64× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 5,759.9 | 1,241.6 | 4.64× faster |
| prod | 1,024 elements | 2,333.8 | 502.3 | 4.65× faster |
| where | 3 elements | 844.0 | 181.5 | 4.65× faster |
| Arguments: std ddof | 512 × 3, float64 | 30,394.3 | 6,527.5 | 4.66× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 692.2 | 148.6 | 4.66× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,822.5 | 605.5 | 4.66× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 41,467.0 | 8,886.0 | 4.67× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 987.5 | 211.5 | 4.67× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 4,256.0 | 911.5 | 4.67× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 10,150.7 | 2,173.2 | 4.67× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,532.0 | 327.5 | 4.68× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 6,804.5 | 1,453.5 | 4.68× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 27,548.0 | 5,883.0 | 4.68× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 5,889.5 | 1,257.0 | 4.69× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 704.1 | 150.2 | 4.69× faster |
| 2D vector subtraction | existing row, tuple as left operand | 698.7 | 149.0 | 4.69× faster |
| matmul | 3 elements | 768.3 | 163.8 | 4.69× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 946.7 | 201.7 | 4.69× faster |
| 3D vector addition | existing row, tuple as right operand | 725.7 | 154.6 | 4.69× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 4,703.0 | 1,001.5 | 4.70× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 1,179.5 | 251.0 | 4.70× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 41,001.5 | 8,722.5 | 4.70× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 1,191.0 | 253.0 | 4.71× faster |
| integer operator.power | 1,024 elements, int64 | 2,451.3 | 520.7 | 4.71× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,437.5 | 305.0 | 4.71× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,488.0 | 315.5 | 4.72× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 3,297.0 | 699.0 | 4.72× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,713.0 | 575.0 | 4.72× faster |
| fabs | 1,024 elements | 1,767.6 | 374.6 | 4.72× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,337.5 | 283.0 | 4.73× faster |
| 2D vector subtraction | existing row, tuple as right operand | 685.3 | 144.9 | 4.73× faster |
| count nonzero | 1,024 elements | 782.4 | 165.4 | 4.73× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 674.9 | 142.5 | 4.74× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,873.0 | 604.5 | 4.75× faster |
| Arguments: std dtype | 512 × 3, float64 | 30,747.2 | 6,468.2 | 4.75× faster |
| vecdot | 3 elements | 731.7 | 153.9 | 4.75× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 4,363.5 | 917.0 | 4.76× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,819.5 | 592.5 | 4.76× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,159.5 | 874.0 | 4.76× faster |
| Arguments: std correction | 512 × 3, float64 | 30,828.4 | 6,474.1 | 4.76× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 5,902.5 | 1,238.5 | 4.77× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 699.8 | 146.7 | 4.77× faster |
| Arguments: var ddof | 512 × 3, float64 | 29,167.7 | 6,090.2 | 4.79× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,910.5 | 607.5 | 4.79× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 26,308.5 | 5,487.5 | 4.79× faster |
| in-place bitwise xor | 1,024 elements | 1,218.0 | 254.0 | 4.80× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 26,310.0 | 5,485.5 | 4.80× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 21,891.0 | 4,559.5 | 4.80× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,335.0 | 278.0 | 4.80× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 22,018.0 | 4,585.0 | 4.80× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,751.0 | 572.5 | 4.81× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,990.5 | 1,038.5 | 4.81× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 1,046.0 | 217.5 | 4.81× faster |
| Output reuse: sinh | 512 × 3, float64 | 21,035.3 | 4,373.9 | 4.81× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 5,789.0 | 1,203.5 | 4.81× faster |
| in-place bitwise or | 1,024 elements | 1,208.0 | 251.0 | 4.81× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,964.5 | 1,031.5 | 4.81× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 2,682.0 | 557.0 | 4.82× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,738.0 | 568.0 | 4.82× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 13,576.8 | 2,815.7 | 4.82× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,425.5 | 295.5 | 4.82× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,776.5 | 575.5 | 4.82× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 6,738.0 | 1,396.0 | 4.83× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 945.5 | 195.5 | 4.84× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 726.7 | 150.2 | 4.84× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,781.0 | 574.5 | 4.84× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 5,583.5 | 1,153.0 | 4.84× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 1,182.5 | 244.0 | 4.85× faster |
| array split | 1,024 elements | 5,584.1 | 1,152.1 | 4.85× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 8,556.5 | 1,765.0 | 4.85× faster |
| in-place bitwise and | 1,024 elements | 1,232.5 | 254.0 | 4.85× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 2,858.0 | 588.5 | 4.86× faster |
| 3D vector addition | existing row, tuple as left operand | 736.1 | 151.5 | 4.86× faster |
| 3D vector subtraction | existing row, tuple as left operand | 733.5 | 150.6 | 4.87× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,218.0 | 250.0 | 4.87× faster |
| Arguments: var correction | 512 × 3, float64 | 29,662.1 | 6,085.5 | 4.87× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 724.2 | 148.4 | 4.88× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 22,176.0 | 4,544.0 | 4.88× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,217.0 | 863.0 | 4.89× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 21,873.0 | 4,475.5 | 4.89× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,047.0 | 1,030.0 | 4.90× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 22,636.5 | 4,618.5 | 4.90× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,083.0 | 629.0 | 4.90× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,360.5 | 277.5 | 4.90× faster |
| 3D vector subtraction | existing row, tuple as right operand | 718.9 | 146.5 | 4.91× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 8,386.5 | 1,709.0 | 4.91× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 1,036.5 | 211.0 | 4.91× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,793.0 | 568.5 | 4.91× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,326.5 | 270.0 | 4.91× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 708.5 | 144.1 | 4.92× faster |
| array | 1,024 elements | 30,273.7 | 6,150.9 | 4.92× faster |
| Output reuse: stack | 512 × 3, float64 | 7,159.8 | 1,454.3 | 4.92× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,065.5 | 1,231.5 | 4.93× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 21,945.5 | 4,455.0 | 4.93× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 22,515.0 | 4,560.5 | 4.94× faster |
| array split | 3 elements | 4,839.2 | 979.6 | 4.94× faster |
| Arguments: var dtype | 512 × 3, float64 | 29,854.6 | 6,038.9 | 4.94× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 966.5 | 195.5 | 4.94× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,217.0 | 246.0 | 4.95× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 22,933.5 | 4,626.5 | 4.96× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 5,816.0 | 1,172.0 | 4.96× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,100.0 | 1,026.5 | 4.97× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,377.0 | 277.0 | 4.97× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 5,697.0 | 1,145.0 | 4.98× faster |
| interp.unordered | 1,024 elements | 61,820.0 | 12,424.3 | 4.98× faster |
| Output reuse: cumsum | 8 × 3, float64 | 2,212.2 | 444.3 | 4.98× faster |
| Arguments: array split axis | 512 × 3, float64 | 5,257.0 | 1,053.5 | 4.99× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 3,718.7 | 745.1 | 4.99× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,234.0 | 247.0 | 5.00× faster |
| nonzero | 1,024 elements | 2,903.8 | 581.2 | 5.00× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,340.0 | 1,268.5 | 5.00× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 3,885.0 | 776.6 | 5.00× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 3,161.6 | 631.7 | 5.00× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 976.5 | 195.0 | 5.01× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 3,151.5 | 629.2 | 5.01× faster |
| split | 1,024 elements | 6,255.9 | 1,247.0 | 5.02× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,124.0 | 822.0 | 5.02× faster |
| flatnonzero | 1,024 elements | 3,407.8 | 678.7 | 5.02× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 5,863.0 | 1,167.0 | 5.02× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 5,701.0 | 1,131.0 | 5.04× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,225.5 | 243.0 | 5.04× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,307.0 | 1,250.5 | 5.04× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,276.0 | 1,242.0 | 5.05× faster |
| repeat | 1,024 elements | 2,956.5 | 584.8 | 5.06× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 5,799.0 | 1,147.0 | 5.06× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,912.0 | 575.5 | 5.06× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,908.5 | 573.0 | 5.08× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,017.0 | 594.0 | 5.08× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 1,231.5 | 242.0 | 5.09× faster |
| Arguments: array split axis | 8 × 3, float64 | 5,340.3 | 1,047.4 | 5.10× faster |
| meshgrid | two 3-element vectors | 10,382.1 | 2,035.4 | 5.10× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,250.5 | 244.5 | 5.11× faster |
| split | 3 elements | 5,384.4 | 1,051.0 | 5.12× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,704.0 | 527.5 | 5.13× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,857.0 | 557.0 | 5.13× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,696.5 | 525.0 | 5.14× faster |
| Arguments: diff order axis | 8 × 3, float64 | 4,244.0 | 825.0 | 5.14× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,071.0 | 984.5 | 5.15× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,890.5 | 561.0 | 5.15× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,237.0 | 240.0 | 5.15× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,810.0 | 544.5 | 5.16× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,822.0 | 546.0 | 5.17× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 5,806.0 | 1,121.5 | 5.18× faster |
| Array protocol: repr | 1,024 int64 elements | 30,263.3 | 5,841.3 | 5.18× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 2,855.0 | 551.0 | 5.18× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,839.5 | 548.0 | 5.18× faster |
| sinh | 1,024 elements | 13,896.1 | 2,679.5 | 5.19× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,778.0 | 535.0 | 5.19× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,958.0 | 953.5 | 5.20× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,908.5 | 558.5 | 5.21× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 5,689.5 | 1,091.0 | 5.21× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,665.5 | 510.5 | 5.22× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 1,243.5 | 238.0 | 5.22× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,678.5 | 512.5 | 5.23× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 4,885.5 | 934.0 | 5.23× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 5,844.0 | 1,116.5 | 5.23× faster |
| Array method: sum | 3 elements | 546.3 | 104.1 | 5.25× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,745.0 | 523.0 | 5.25× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 2,656.0 | 506.0 | 5.25× faster |
| linspace | 1,024 elements | 5,264.8 | 1,002.7 | 5.25× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,830.5 | 539.0 | 5.25× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,303.5 | 818.5 | 5.26× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,660.5 | 505.5 | 5.26× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 2,548.5 | 484.0 | 5.27× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 6,454.0 | 1,224.0 | 5.27× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 5,536.5 | 1,049.0 | 5.28× faster |
| Output reuse: cumprod | 8 × 3, float64 | 2,200.3 | 416.6 | 5.28× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 3,730.1 | 705.9 | 5.28× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 5,794.0 | 1,095.0 | 5.29× faster |
| around | 3 elements | 996.1 | 188.0 | 5.30× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,875.5 | 541.5 | 5.31× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,735.5 | 515.0 | 5.31× faster |
| Array method: mean | 1,024 elements | 2,273.8 | 427.5 | 5.32× faster |
| zeros like: dtype=bool | 8 elements | 1,070.8 | 201.2 | 5.32× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 5,988.5 | 1,125.0 | 5.32× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 5,129.5 | 963.0 | 5.33× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,834.0 | 532.0 | 5.33× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 5,965.5 | 1,119.5 | 5.33× faster |
| arctan2 | 1,024 elements | 16,695.6 | 3,130.3 | 5.33× faster |
| outer | 3 elements | 1,833.7 | 343.7 | 5.34× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,323.5 | 247.5 | 5.35× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,262.5 | 236.0 | 5.35× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,747.0 | 512.5 | 5.36× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 5,415.5 | 1,009.5 | 5.36× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,875.5 | 536.0 | 5.36× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 5,763.0 | 1,074.0 | 5.37× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 9,183.5 | 1,711.0 | 5.37× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,969.0 | 552.0 | 5.38× faster |
| Arguments: index memoryview | 512 × 3, float64 | 7,755.2 | 1,440.4 | 5.38× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,989.0 | 554.5 | 5.39× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 5,623.5 | 1,043.0 | 5.39× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,338.0 | 248.0 | 5.40× faster |
| integer operator.matmul | 3 elements, int64 | 774.1 | 143.3 | 5.40× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,812.0 | 520.5 | 5.40× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,715.0 | 502.5 | 5.40× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,971.0 | 549.5 | 5.41× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 9,586.5 | 1,773.0 | 5.41× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,759.5 | 509.5 | 5.42× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,856.0 | 526.5 | 5.42× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 2,799.0 | 515.0 | 5.43× faster |
| searchsorted | 3 elements | 908.9 | 167.2 | 5.44× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 5,011.5 | 920.0 | 5.45× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,009.0 | 551.0 | 5.46× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,264.5 | 231.5 | 5.46× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,896.0 | 530.0 | 5.46× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,924.0 | 535.0 | 5.47× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,987.5 | 546.5 | 5.47× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 1,326.5 | 242.6 | 5.47× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,818.0 | 515.0 | 5.47× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 4,389.5 | 802.0 | 5.47× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,822.0 | 515.5 | 5.47× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,042.0 | 554.5 | 5.49× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,859.0 | 520.5 | 5.49× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 4,424.5 | 804.5 | 5.50× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,970.0 | 540.0 | 5.50× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 5,908.5 | 1,074.0 | 5.50× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 2,545.0 | 462.0 | 5.51× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,840.0 | 515.0 | 5.51× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,808.5 | 508.5 | 5.52× faster |
| Output reuse: mean | 512 × 3, float64 | 11,658.3 | 2,110.8 | 5.52× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,043.5 | 551.0 | 5.52× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,005.0 | 543.0 | 5.53× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,795.0 | 505.0 | 5.53× faster |
| Arguments: interp period | 8 elements | 9,398.2 | 1,691.5 | 5.56× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 3,108.5 | 559.2 | 5.56× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,789.0 | 501.5 | 5.56× faster |
| Arguments: sort descending | 512 × 3, float64 | 11,868.2 | 2,119.2 | 5.60× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,299.0 | 1,124.5 | 5.60× faster |
| in-place left shift | 3 elements | 946.5 | 168.5 | 5.62× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,803.0 | 499.0 | 5.62× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 3,907.7 | 695.5 | 5.62× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,403.5 | 1,138.0 | 5.63× faster |
| interp.periodic | 3 elements | 8,747.3 | 1,552.2 | 5.64× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,731.5 | 484.5 | 5.64× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,850.0 | 504.5 | 5.65× faster |
| argsort | 3 elements, non-monotonic | 1,153.2 | 204.0 | 5.65× faster |
| zeros like: dtype=int | 8 elements | 1,068.4 | 188.8 | 5.66× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,770.5 | 489.5 | 5.66× faster |
| in-place bitwise xor | 3 elements | 923.5 | 163.0 | 5.67× faster |
| Output reuse: vecdot | 512 × 3, float64 | 4,745.5 | 836.5 | 5.67× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 4,870.5 | 858.0 | 5.68× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 8,927.2 | 1,572.2 | 5.68× faster |
| zeros like: dtype=float | 8 elements | 1,071.9 | 188.4 | 5.69× faster |
| Output reuse: argmax | 512 × 3, float64 | 4,963.7 | 869.8 | 5.71× faster |
| Output reuse: round | 8 × 3, float64 | 925.8 | 162.2 | 5.71× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,846.5 | 498.5 | 5.71× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,921.0 | 511.5 | 5.71× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,950.5 | 516.5 | 5.71× faster |
| Output reuse: fabs | 512 × 3, float64 | 2,413.0 | 421.6 | 5.72× faster |
| zeros like: dtype=bool | 512 elements | 1,168.9 | 203.7 | 5.74× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,169.5 | 899.0 | 5.75× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,795.0 | 484.5 | 5.77× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,727.0 | 471.5 | 5.78× faster |
| Arguments: prod dtype | 8 × 3, float64 | 2,550.7 | 441.0 | 5.78× faster |
| inner | 3 elements | 729.9 | 125.9 | 5.80× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,782.5 | 479.0 | 5.81× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,748.0 | 471.5 | 5.83× faster |
| isclose | 1,024 elements | 16,458.9 | 2,819.4 | 5.84× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,216.0 | 893.0 | 5.84× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 5,447.5 | 931.5 | 5.85× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,964.0 | 506.5 | 5.85× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 3,990.0 | 680.0 | 5.87× faster |
| in-place mod | 3 elements | 936.5 | 159.5 | 5.87× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,640.5 | 449.5 | 5.87× faster |
| in-place right shift | 3 elements | 950.5 | 161.5 | 5.89× faster |
| in-place bitwise and | 3 elements | 942.5 | 160.0 | 5.89× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,832.5 | 480.5 | 5.89× faster |
| Output reuse: hypot | 512 × 3, float64 | 12,598.1 | 2,134.5 | 5.90× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,919.5 | 493.5 | 5.92× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,773.5 | 468.5 | 5.92× faster |
| Arguments: prod dtype | 512 × 3, float64 | 9,647.3 | 1,626.2 | 5.93× faster |
| zeros like: dtype=float | 512 elements | 1,316.5 | 221.9 | 5.93× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,369.5 | 904.5 | 5.94× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 5,901.7 | 990.9 | 5.96× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 4,401.5 | 738.5 | 5.96× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,615.0 | 438.5 | 5.96× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 5,529.0 | 926.0 | 5.97× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 5,688.5 | 952.0 | 5.98× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 5,009.5 | 836.0 | 5.99× faster |
| Array method: all | 3 elements | 1,053.7 | 175.8 | 5.99× faster |
| zeros like: dtype=int | 512 elements | 1,321.5 | 220.4 | 6.00× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,815.5 | 469.5 | 6.00× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,103.5 | 850.5 | 6.00× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,679.5 | 445.0 | 6.02× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,708.0 | 448.5 | 6.04× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,326.5 | 881.5 | 6.04× faster |
| sum function: out | 8 × 4 × 3, float64 | 3,028.8 | 501.0 | 6.05× faster |
| argmax | 3 elements | 937.2 | 154.3 | 6.07× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,879.5 | 473.5 | 6.08× faster |
| Output reuse: take | 512 × 3, float64 | 3,536.1 | 581.3 | 6.08× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,718.5 | 446.0 | 6.10× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,938.5 | 482.0 | 6.10× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,899.0 | 475.5 | 6.10× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,186.5 | 849.5 | 6.11× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,925.0 | 478.5 | 6.11× faster |
| operator.matmul | 3 elements | 798.2 | 129.9 | 6.14× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 4,514.1 | 733.3 | 6.16× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,782.0 | 451.5 | 6.16× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,720.5 | 441.0 | 6.17× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 3,601.5 | 583.7 | 6.17× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,751.5 | 445.5 | 6.18× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,948.0 | 476.0 | 6.19× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,358.0 | 862.5 | 6.21× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,597.5 | 417.5 | 6.22× faster |
| argmin | 3 elements | 937.7 | 150.6 | 6.23× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,226.5 | 839.0 | 6.23× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,765.0 | 443.5 | 6.23× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,112.5 | 819.0 | 6.24× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 6,921.0 | 1,108.0 | 6.25× faster |
| Array method: mean | 3 elements | 1,896.4 | 303.5 | 6.25× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,637.5 | 422.0 | 6.25× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,839.5 | 452.5 | 6.28× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 18,438.6 | 2,931.9 | 6.29× faster |
| Arguments: clip aliases | 8 × 3, float64 | 2,222.5 | 350.7 | 6.34× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 4,064.5 | 638.5 | 6.37× faster |
| Output reuse: nansum | 512 × 3, float64 | 13,242.9 | 2,071.9 | 6.39× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 6,606.5 | 1,033.5 | 6.39× faster |
| ones like | 3 elements | 1,061.2 | 165.8 | 6.40× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,801.5 | 436.5 | 6.42× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,673.5 | 416.5 | 6.42× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,706.0 | 420.5 | 6.44× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,876.5 | 446.0 | 6.45× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,709.0 | 420.0 | 6.45× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,724.0 | 422.0 | 6.45× faster |
| sum | 1,024 elements | 1,525.2 | 235.9 | 6.47× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 67,706.4 | 10,463.8 | 6.47× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 6,913.5 | 1,064.0 | 6.50× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,689.0 | 413.0 | 6.51× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,803.5 | 429.5 | 6.53× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 2,451.5 | 375.0 | 6.54× faster |
| in-place bitwise or | 3 elements | 935.0 | 143.0 | 6.54× faster |
| allclose | 1,024 elements | 18,716.4 | 2,862.3 | 6.54× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 3,266.0 | 498.4 | 6.55× faster |
| round | 3 elements | 873.0 | 132.9 | 6.57× faster |
| ptp | 3 elements | 1,992.9 | 302.7 | 6.58× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 68,719.9 | 10,372.8 | 6.63× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,606.0 | 393.0 | 6.63× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 9,028.0 | 1,361.0 | 6.63× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,824.5 | 425.5 | 6.64× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 8,657.5 | 1,300.0 | 6.66× faster |
| Output reuse: ptp | 512 × 3, float64 | 36,963.0 | 5,539.1 | 6.67× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 7,809.5 | 1,168.5 | 6.68× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,796.0 | 268.6 | 6.69× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 7,797.5 | 1,163.5 | 6.70× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 4,044.0 | 603.0 | 6.71× faster |
| 2D vector cross product | pre-existing rows | 472.9 | 70.4 | 6.72× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 8,582.0 | 1,273.0 | 6.74× faster |
| tile | 1,024 elements | 2,807.3 | 416.3 | 6.74× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 9,026.5 | 1,338.0 | 6.75× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,251.5 | 778.0 | 6.75× faster |
| nansum | 1,024 elements, finite/NaN | 6,863.4 | 1,015.8 | 6.76× faster |
| zeros like | 1,024 elements | 1,234.0 | 179.6 | 6.87× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 10,282.4 | 1,491.9 | 6.89× faster |
| mod | 1,024 elements | 8,098.4 | 1,174.2 | 6.90× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 7,295.5 | 1,056.5 | 6.91× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 6,654.9 | 963.3 | 6.91× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 5,558.4 | 803.1 | 6.92× faster |
| ravel multi index | 1,024 elements | 5,911.6 | 851.7 | 6.94× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 2,609.0 | 373.0 | 6.99× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,440.7 | 205.4 | 7.01× faster |
| Output reuse: logical and | 512 × 3, float64 | 3,720.0 | 529.6 | 7.02× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 4,186.0 | 595.5 | 7.03× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 7,202.0 | 1,024.5 | 7.03× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 11,949.5 | 1,690.5 | 7.07× faster |
| remainder | 1,024 elements | 8,407.8 | 1,185.4 | 7.09× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,855.5 | 402.0 | 7.10× faster |
| hstack | 3 elements | 1,392.3 | 196.0 | 7.10× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 30,014.8 | 4,212.6 | 7.13× faster |
| indices | 2 × 2 | 2,230.5 | 312.8 | 7.13× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 61,740.0 | 8,648.2 | 7.14× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 2,121.5 | 294.0 | 7.22× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 2,546.0 | 352.5 | 7.22× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 4,514.4 | 623.9 | 7.24× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 3,150.2 | 434.6 | 7.25× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,784.0 | 244.3 | 7.30× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 17,800.0 | 2,428.5 | 7.33× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 63,201.2 | 8,620.6 | 7.33× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 3,183.1 | 434.1 | 7.33× faster |
| clip | 3 elements | 1,696.7 | 229.5 | 7.39× faster |
| cumsum | 3 elements | 1,355.1 | 182.7 | 7.42× faster |
| ones | 3 elements | 794.4 | 106.4 | 7.47× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,527.0 | 336.0 | 7.52× faster |
| Arguments: unique options | 512 elements | 32,726.6 | 4,350.0 | 7.52× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 4,723.3 | 627.3 | 7.53× faster |
| diagflat | 32 elements | 4,049.5 | 536.8 | 7.54× faster |
| Output reuse: amin | 512 × 3, float64 | 19,238.7 | 2,547.1 | 7.55× faster |
| unique: return index, return counts, return inverse | 512 elements | 33,339.0 | 4,404.3 | 7.57× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,981.0 | 392.0 | 7.60× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 3,254.5 | 426.0 | 7.64× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,662.5 | 347.0 | 7.67× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,714.0 | 353.0 | 7.69× faster |
| Arguments: argsort descending | 512 × 3, float64 | 12,643.8 | 1,642.0 | 7.70× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,705.5 | 350.0 | 7.73× faster |
| 3D vector dot product | pre-existing rows | 541.9 | 69.9 | 7.75× faster |
| Output reuse: logical and | 8 × 3, float64 | 1,695.1 | 218.6 | 7.75× faster |
| dot | 3 elements | 541.6 | 69.7 | 7.77× faster |
| prod | 3 elements | 1,268.6 | 163.2 | 7.77× faster |
| Output reuse: take | 8 × 3, float64 | 1,566.0 | 201.0 | 7.79× faster |
| 2D vector dot product | pre-existing rows | 542.5 | 69.5 | 7.81× faster |
| zeros like | 3 elements | 921.3 | 118.0 | 7.81× faster |
| mean method: out | 8 × 4 × 3, float64 | 4,631.9 | 592.8 | 7.81× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 7,884.0 | 1,007.5 | 7.83× faster |
| random.uniform | 3 elements | 1,681.1 | 214.7 | 7.83× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,597.5 | 331.5 | 7.84× faster |
| Output reuse: logical xor | 8 × 3, float64 | 1,680.6 | 214.1 | 7.85× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 21,723.5 | 2,764.0 | 7.86× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,497.0 | 316.5 | 7.89× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,695.0 | 341.5 | 7.89× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 2,520.5 | 319.0 | 7.90× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,502.0 | 314.5 | 7.96× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,104.5 | 389.5 | 7.97× faster |
| var | 1,024 elements | 10,613.9 | 1,328.3 | 7.99× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 2,185.7 | 273.4 | 7.99× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,334.0 | 415.0 | 8.03× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,283.0 | 407.5 | 8.06× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,418.8 | 175.9 | 8.07× faster |
| isneginf | 3 elements | 1,239.1 | 153.5 | 8.07× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,064.0 | 379.5 | 8.07× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,697.5 | 334.0 | 8.08× faster |
| Output reuse: sum | 8 × 3, float64 | 2,180.3 | 269.7 | 8.08× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 4,709.3 | 582.1 | 8.09× faster |
| mean | 1,024 elements | 2,490.9 | 306.6 | 8.12× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,160.0 | 388.5 | 8.13× faster |
| diagflat | 3 elements | 3,584.2 | 440.6 | 8.13× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,642.5 | 323.5 | 8.17× faster |
| std | 1,024 elements | 11,203.8 | 1,369.7 | 8.18× faster |
| integer divmod | 1,024 elements, int64 | 10,160.4 | 1,235.6 | 8.22× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,879.5 | 349.5 | 8.24× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,581.0 | 312.5 | 8.26× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,383.5 | 409.0 | 8.27× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,552.5 | 306.5 | 8.33× faster |
| Output reuse: isneginf | 8 × 3, float64 | 1,240.4 | 148.9 | 8.33× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,615.0 | 311.5 | 8.39× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,019.0 | 359.5 | 8.40× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,226.0 | 383.5 | 8.41× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,561.0 | 304.0 | 8.42× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 17,756.2 | 2,096.8 | 8.47× faster |
| operator.divmod | 1,024 elements | 10,200.7 | 1,203.2 | 8.48× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,743.5 | 323.5 | 8.48× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,939.5 | 344.0 | 8.55× faster |
| linspace: dtype=int64 | 8 samples | 5,573.3 | 651.5 | 8.55× faster |
| sort | 1,024 elements, non-monotonic, repeated | 20,278.8 | 2,369.8 | 8.56× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 5,063.8 | 588.3 | 8.61× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,889.0 | 335.5 | 8.61× faster |
| unique with inverse indices | 512 elements, int64, reversed | 29,521.0 | 3,424.5 | 8.62× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,726.5 | 316.0 | 8.63× faster |
| unique: return index | 8 elements | 4,849.9 | 562.0 | 8.63× faster |
| Output reuse: amax | 512 × 3, float64 | 19,203.6 | 2,222.2 | 8.64× faster |
| Output reuse: logical or | 8 × 3, float64 | 1,669.2 | 193.0 | 8.65× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,290.0 | 379.5 | 8.67× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,511.0 | 288.0 | 8.72× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,263.5 | 373.0 | 8.75× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,235.0 | 369.0 | 8.77× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,616.5 | 298.0 | 8.78× faster |
| Output reuse: prod | 8 × 3, float64 | 2,112.2 | 239.5 | 8.82× faster |
| Output reuse: amax | 8 × 3, float64 | 2,318.8 | 262.7 | 8.83× faster |
| any | 3 elements | 1,886.9 | 212.5 | 8.88× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,836.0 | 316.5 | 8.96× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,905.0 | 323.5 | 8.98× faster |
| Output reuse: all | 8 × 3, float64 | 2,189.5 | 243.0 | 9.01× faster |
| squared length | 3 elements | 580.8 | 64.4 | 9.02× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,598.0 | 287.5 | 9.04× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,808.0 | 309.0 | 9.09× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 15,577.0 | 1,713.0 | 9.09× faster |
| 3D vector squared length | pre-existing rows | 586.7 | 64.5 | 9.10× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,837.5 | 311.5 | 9.11× faster |
| Output reuse: amin | 8 × 3, float64 | 2,413.1 | 264.3 | 9.13× faster |
| 2D vector squared length | pre-existing rows | 584.5 | 63.9 | 9.15× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 26,616.9 | 2,907.6 | 9.15× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,820.0 | 308.0 | 9.16× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 15,345.5 | 1,666.5 | 9.21× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,499.5 | 270.0 | 9.26× faster |
| Arguments: index memoryview | 8 × 3, float64 | 1,722.4 | 185.4 | 9.29× faster |
| cumprod | 3 elements | 1,289.9 | 138.8 | 9.29× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 15,351.0 | 1,648.0 | 9.31× faster |
| linspace: dtype=float64 | 8 samples | 4,787.0 | 513.4 | 9.32× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 14,939.0 | 1,600.5 | 9.33× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 5,325.7 | 570.2 | 9.34× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,659.5 | 284.5 | 9.35× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,167.0 | 334.5 | 9.47× faster |
| mean function: out | 8 × 4 × 3, float64 | 5,148.3 | 543.0 | 9.48× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 28,326.5 | 2,982.0 | 9.50× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 15,281.5 | 1,605.5 | 9.52× faster |
| Output reuse: any | 8 × 3, float64 | 2,201.2 | 231.0 | 9.53× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 27,184.0 | 2,848.5 | 9.54× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,550.5 | 266.0 | 9.59× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,854.0 | 297.5 | 9.59× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 5,241.8 | 545.3 | 9.61× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,274.0 | 340.5 | 9.62× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,551.5 | 368.5 | 9.64× faster |
| Arguments: sort descending | 8 × 3, float64 | 2,620.5 | 271.3 | 9.66× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 21,575.3 | 2,226.4 | 9.69× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,810.5 | 289.5 | 9.71× faster |
| Output reuse: all | 512 × 3, float64 | 8,684.5 | 892.8 | 9.73× faster |
| Output reuse: nanmin | 512 × 3, float64 | 20,283.5 | 2,081.1 | 9.75× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 20,948.6 | 2,145.5 | 9.76× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,550.5 | 261.0 | 9.77× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 20,966.8 | 2,132.2 | 9.83× faster |
| linalg.det | 3 × 3 | 2,535.4 | 257.6 | 9.84× faster |
| linspace: dtype=bool | 8 samples | 5,507.3 | 557.4 | 9.88× faster |
| determinant | 3 × 3 | 2,548.0 | 257.7 | 9.89× faster |
| linspace: endpoint=False | 8 samples | 3,884.5 | 391.3 | 9.93× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,686.5 | 370.0 | 9.96× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,798.2 | 178.2 | 10.09× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 6,041.9 | 597.4 | 10.11× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,678.0 | 263.5 | 10.16× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,226.5 | 317.0 | 10.18× faster |
| any | 1,024 elements | 2,169.2 | 213.0 | 10.18× faster |
| vector norm: ord=3, axis=0 | 8 elements | 3,631.9 | 354.9 | 10.23× faster |
| isposinf | 3 elements | 1,584.2 | 154.8 | 10.23× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,398.0 | 331.5 | 10.25× faster |
| Output reuse: prod | 512 × 3, float64 | 9,001.5 | 876.2 | 10.27× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,728.5 | 264.0 | 10.34× faster |
| Output reuse: nanmax | 512 × 3, float64 | 20,306.8 | 1,950.9 | 10.41× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 15,323.5 | 1,466.0 | 10.45× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,697.0 | 258.0 | 10.45× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 3,632.6 | 345.7 | 10.51× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 9,545.4 | 904.6 | 10.55× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,775.0 | 259.0 | 10.71× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,622.6 | 151.4 | 10.72× faster |
| linspace: retstep=True | 8 samples | 4,553.6 | 418.6 | 10.88× faster |
| amin | 3 elements | 1,199.8 | 109.6 | 10.95× faster |
| sum | 3 elements | 1,249.5 | 112.6 | 11.10× faster |
| amax | 3 elements | 1,207.2 | 107.9 | 11.19× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 2,240.0 | 196.6 | 11.39× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 6,749.8 | 589.8 | 11.44× faster |
| nansum | 3 elements, finite/NaN | 3,447.6 | 294.6 | 11.70× faster |
| roll | 1,024 elements | 6,175.0 | 525.6 | 11.75× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 2,282.7 | 191.7 | 11.91× faster |
| Output reuse: nanmax | 8 × 3, float64 | 3,218.8 | 268.3 | 12.00× faster |
| mean | 3 elements | 2,170.5 | 179.7 | 12.08× faster |
| tile | 3 elements | 2,340.5 | 192.3 | 12.17× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 13,315.0 | 1,089.0 | 12.23× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 13,327.5 | 1,089.5 | 12.23× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 3,157.7 | 255.2 | 12.37× faster |
| Output reuse: nanmin | 8 × 3, float64 | 3,292.9 | 265.6 | 12.40× faster |
| integer remainder | 1,024 elements, int64 | 8,487.2 | 677.0 | 12.54× faster |
| integer operator.remainder | 1,024 elements, int64 | 8,445.3 | 673.1 | 12.55× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 13,238.0 | 1,047.0 | 12.64× faster |
| integer mod | 1,024 elements, int64 | 8,492.4 | 670.2 | 12.67× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 13,119.5 | 1,024.0 | 12.81× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 60,555.5 | 4,712.0 | 12.85× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 13,875.0 | 1,076.0 | 12.89× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 60,673.6 | 4,692.9 | 12.93× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,926.0 | 380.0 | 12.96× faster |
| integer floor divide | 1,024 elements, int64 | 8,298.2 | 631.4 | 13.14× faster |
| linalg.norm | 3 elements | 1,067.2 | 80.8 | 13.21× faster |
| 3D vector length (norm) | pre-existing rows | 1,071.5 | 81.0 | 13.23× faster |
| argwhere | 3 elements | 1,929.6 | 145.8 | 13.23× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 61,826.4 | 4,652.7 | 13.29× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 14,201.5 | 1,066.0 | 13.32× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 63,542.7 | 4,751.5 | 13.37× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 64,053.6 | 4,788.9 | 13.38× faster |
| 2D vector length (norm) | pre-existing rows | 1,076.5 | 79.9 | 13.47× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,049.5 | 373.5 | 13.52× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 14,089.5 | 1,042.0 | 13.52× faster |
| operator.floordiv | 1,024 elements | 8,384.8 | 617.8 | 13.57× faster |
| distance | 3 elements | 1,545.2 | 113.4 | 13.63× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 64,028.6 | 4,688.4 | 13.66× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 64,471.0 | 4,712.5 | 13.68× faster |
| unique: axis=0, return counts | 512 × 2 | 199,609.2 | 14,590.0 | 13.68× faster |
| 3D vector distance | pre-existing rows | 1,555.2 | 113.5 | 13.70× faster |
| random.seed | seed value | 1,398.0 | 102.0 | 13.71× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 63,054.9 | 4,599.1 | 13.71× faster |
| 2D vector distance | pre-existing rows | 1,542.5 | 112.3 | 13.74× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 14,056.5 | 1,017.0 | 13.82× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,266.5 | 381.0 | 13.82× faster |
| 3D vector squared distance | pre-existing rows | 1,001.5 | 72.3 | 13.85× faster |
| squared distance | 3 elements | 1,001.9 | 72.3 | 13.86× faster |
| 2D vector squared distance | pre-existing rows | 999.2 | 71.6 | 13.96× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 16,717.3 | 1,195.4 | 13.98× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,002.0 | 357.0 | 14.01× faster |
| Output reuse: any | 512 × 3, float64 | 7,939.2 | 563.9 | 14.08× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 28,949.5 | 2,051.0 | 14.11× faster |
| unique with inverse indices | 512 elements, float64, reversed | 29,851.0 | 2,114.0 | 14.12× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 64,544.6 | 4,543.3 | 14.21× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 277,909.4 | 19,425.2 | 14.31× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 27,828.5 | 1,942.5 | 14.33× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,773.0 | 333.0 | 14.33× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 28,946.0 | 2,012.5 | 14.38× faster |
| unique: axis=0, return index | 512 × 2 | 207,655.8 | 14,411.0 | 14.41× faster |
| normalize | 3 elements | 1,738.1 | 118.1 | 14.72× faster |
| vector norm: ord=0, axis=0 | 8 elements | 2,523.4 | 170.6 | 14.79× faster |
| unravel index | 1,024 elements | 15,421.9 | 1,041.2 | 14.81× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 69,018.8 | 4,650.6 | 14.84× faster |
| roll | 3 elements | 5,502.5 | 366.8 | 15.00× faster |
| all | 3 elements | 1,894.4 | 125.7 | 15.07× faster |
| Output reuse: logical or | 512 × 3, float64 | 3,042.9 | 201.8 | 15.08× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 69,487.2 | 4,554.8 | 15.26× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 14,291.2 | 932.8 | 15.32× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 4,988.5 | 325.5 | 15.33× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 232,478.4 | 15,127.2 | 15.37× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 4,167.5 | 269.5 | 15.46× faster |
| linspace: array endpoints, axis=1 | 512 samples | 24,177.6 | 1,563.0 | 15.47× faster |
| 3D vector normalization | pre-existing rows | 1,828.6 | 118.2 | 15.47× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 2,992.0 | 191.8 | 15.60× faster |
| random.randint | 3 elements | 4,293.4 | 275.1 | 15.61× faster |
| Output reuse: mean | 8 × 3, float64 | 4,253.4 | 272.3 | 15.62× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 12,498.0 | 799.5 | 15.63× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 12,669.0 | 806.5 | 15.71× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 73,528.2 | 4,651.6 | 15.81× faster |
| 2D vector normalization | pre-existing rows | 1,850.4 | 116.8 | 15.84× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 3,981.5 | 247.0 | 16.12× faster |
| linspace | 3 elements | 4,112.6 | 254.3 | 16.17× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 4,056.5 | 248.5 | 16.32× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 12,624.5 | 773.0 | 16.33× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,091.5 | 367.0 | 16.60× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 12,590.0 | 748.0 | 16.83× faster |
| Output reuse: var | 8 × 3, float64 | 10,371.4 | 608.1 | 17.06× faster |
| mean method: out | 512 × 4 × 3, float64 | 61,450.2 | 3,593.9 | 17.10× faster |
| unique | 1,024 elements | 10,243.6 | 598.6 | 17.11× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 13,352.0 | 778.0 | 17.16× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 13,506.5 | 781.5 | 17.28× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 61,612.6 | 3,560.1 | 17.31× faster |
| nanmax | 3 elements, finite/NaN | 2,401.4 | 136.9 | 17.54× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 62,120.7 | 3,485.7 | 17.82× faster |
| nanmin | 3 elements, finite/NaN | 2,386.6 | 133.8 | 17.84× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,359.5 | 352.5 | 18.04× faster |
| mean function: out | 512 × 4 × 3, float64 | 62,627.5 | 3,468.2 | 18.06× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 13,575.0 | 745.5 | 18.21× faster |
| Output reuse: std | 8 × 3, float64 | 10,976.4 | 601.1 | 18.26× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 13,584.5 | 730.0 | 18.61× faster |
| unique: return counts | 8 elements | 9,491.9 | 501.9 | 18.91× faster |
| Output reuse: nansum | 8 × 3, float64 | 5,075.4 | 263.2 | 19.28× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,023.5 | 310.5 | 19.40× faster |
| Arguments: unique equal nan | 8 elements | 9,158.4 | 469.3 | 19.52× faster |
| linspace: array endpoints, axis=1 | 8 samples | 15,447.7 | 776.9 | 19.88× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,246.5 | 305.5 | 20.45× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 11,446.0 | 554.5 | 20.64× faster |
| Arguments: var ddof | 8 × 3, float64 | 10,699.0 | 515.8 | 20.74× faster |
| sum function: out | 512 × 4 × 3, float64 | 59,078.7 | 2,832.5 | 20.86× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 24,356.0 | 1,164.5 | 20.92× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 25,060.0 | 1,167.5 | 21.46× faster |
| Array protocol: contains | 3 int64 elements | 1,417.0 | 65.7 | 21.57× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 11,652.5 | 527.0 | 22.11× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 12,028.5 | 538.0 | 22.36× faster |
| Arguments: var correction | 8 × 3, float64 | 10,523.0 | 470.0 | 22.39× faster |
| Arguments: std ddof | 8 × 3, float64 | 11,270.7 | 478.3 | 23.56× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 12,103.0 | 508.5 | 23.80× faster |
| unique: return index, return counts, return inverse | 8 elements | 19,422.9 | 806.6 | 24.08× faster |
| Arguments: var dtype | 8 × 3, float64 | 10,565.2 | 423.0 | 24.98× faster |
| Arguments: std dtype | 8 × 3, float64 | 11,131.7 | 436.3 | 25.51× faster |
| Arguments: std correction | 8 × 3, float64 | 11,314.7 | 441.4 | 25.63× faster |
| unique with inverse indices | 8 elements, int64, reversed | 13,419.5 | 522.5 | 25.68× faster |
| in-place mod | 1,024 elements | 9,098.5 | 351.5 | 25.88× faster |
| Arguments: unique options | 8 elements | 19,823.7 | 757.9 | 26.16× faster |
| isclose | 3 elements | 13,493.0 | 503.9 | 26.78× faster |
| unique | 3 elements | 7,474.0 | 273.0 | 27.38× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 13,529.5 | 489.5 | 27.64× faster |
| unique with inverse indices | 8 elements, float64, reversed | 14,849.0 | 536.5 | 27.68× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 14,673.5 | 511.5 | 28.69× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 57,925.0 | 2,014.0 | 28.76× faster |
| sum method: out | 512 × 4 × 3, float64 | 57,490.6 | 1,990.4 | 28.88× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 59,141.0 | 1,956.6 | 30.23× faster |
| allclose | 3 elements | 15,098.9 | 351.2 | 42.99× faster |
| std | 3 elements | 9,308.8 | 205.2 | 45.36× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 43,789.3 | 865.5 | 50.59× faster |
| unique: axis=0, return index | 8 × 2 | 33,590.4 | 654.5 | 51.32× faster |
| var | 3 elements | 8,719.9 | 157.1 | 55.51× faster |
| unique: axis=0, return counts | 8 × 2 | 40,326.0 | 691.5 | 58.32× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 53,327.2 | 893.1 | 59.71× faster |
| 3D vector cross product | pre-existing rows | 14,986.1 | 123.5 | 121.34× faster |
| cross | 3 elements | 15,083.4 | 123.4 | 122.23× faster |
| Array protocol: repr | 3 int64 elements | 19,510.6 | 100.5 | 194.14× faster |
| coplanar | 4 points | 20,285.5 | 67.8 | 299.20× faster |
| coplanar | 1,024 points | 1,100,979.1 | 1,703.4 | 646.34× faster |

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
