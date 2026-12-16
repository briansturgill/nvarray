# nvarray full benchmark (x86_64, linux)

**2026-12-16 08:43 MST** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1992/1997**
Median nvarray vs NumPy: **3.24× faster** · Average nvarray vs NumPy: **5.22× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| Array method: tobytes **NumPy wins** | 1,024 elements | 226.6 | 269.8 | 1.19× slower |
| asarray **NumPy wins** | 3 elements | 82.4 | 87.1 | 1.06× slower |
| asarray **NumPy wins** | 1,024 elements | 82.3 | 86.2 | 1.05× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 83.4 | 86.7 | 1.04× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 83.8 | 86.5 | 1.03× slower |
| divmod | 1,024 elements | 10,273.7 | 10,226.0 | 1.00× faster |
| Output reuse: power | 512 × 3, float64 | 25,084.5 | 24,896.3 | 1.01× faster |
| Array protocol: len | 1,024 int64 elements | 47.6 | 47.2 | 1.01× faster |
| Array protocol: len | 3 int64 elements | 47.6 | 47.0 | 1.01× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 62,881.3 | 60,358.6 | 1.04× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 22,667.3 | 21,505.9 | 1.05× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 2,693.1 | 2,488.4 | 1.08× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 70,003.4 | 64,657.2 | 1.08× faster |
| Array method: tolist | 1,024 elements | 13,970.7 | 12,694.5 | 1.10× faster |
| Arguments: array copy | 8 × 3, float64 | 139.6 | 125.1 | 1.12× faster |
| Array method: tolist | 3 elements | 125.2 | 111.9 | 1.12× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 139.9 | 124.1 | 1.13× faster |
| Arguments: array copy | 512 × 3, float64 | 139.9 | 123.0 | 1.14× faster |
| Arguments: asarray copy | 512 × 3, float64 | 137.5 | 119.9 | 1.15× faster |
| Arguments: asarray copy | 8 × 3, float64 | 138.0 | 119.7 | 1.15× faster |
| Array protocol: reversed | 3 int64 elements | 286.4 | 247.0 | 1.16× faster |
| Array method: transpose | 1,024 elements | 240.0 | 206.3 | 1.16× faster |
| Array method: tolist.rows | 3 × 3 float64 | 175.3 | 150.6 | 1.16× faster |
| Array method: transpose | 3 elements | 244.3 | 208.8 | 1.17× faster |
| Array method: reshape | 1,024 elements | 208.5 | 177.1 | 1.18× faster |
| Array method: tobytes | 3 elements | 108.2 | 88.3 | 1.23× faster |
| Output reuse: sqrt | 512 × 3, float64 | 1,582.9 | 1,269.8 | 1.25× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 65,058.8 | 51,698.3 | 1.26× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 3,152.4 | 2,486.9 | 1.27× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 58,272.5 | 45,400.8 | 1.28× faster |
| square | 3 elements | 372.8 | 287.2 | 1.30× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 12,749.1 | 9,655.3 | 1.32× faster |
| Output reuse: degrees | 8 × 3, float64 | 409.5 | 309.1 | 1.32× faster |
| integer negative | 1,024 elements, int64 | 512.3 | 384.9 | 1.33× faster |
| vector norm: ord=3, axis=0 | 512 elements | 12,784.2 | 9,564.0 | 1.34× faster |
| sqrt | 1,024 elements | 1,146.1 | 856.7 | 1.34× faster |
| Output reuse: square | 8 × 3, float64 | 390.9 | 291.3 | 1.34× faster |
| Array method: reshape | 3 elements | 209.2 | 155.7 | 1.34× faster |
| Output reuse: ceil | 512 × 3, float64 | 760.0 | 561.0 | 1.35× faster |
| Arguments: astype copy | 8 × 3, float64 | 159.0 | 116.6 | 1.36× faster |
| Arguments: astype copy | 512 × 3, float64 | 158.4 | 115.9 | 1.37× faster |
| Arguments: bincount weights | 512 elements | 1,018.2 | 737.1 | 1.38× faster |
| subtract | 1,024 elements | 725.2 | 524.7 | 1.38× faster |
| Array method: ravel | 1,024 elements | 138.7 | 99.8 | 1.39× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 911.0 | 655.0 | 1.39× faster |
| Output reuse: divide | 512 × 3, float64 | 1,461.6 | 1,047.1 | 1.40× faster |
| Array method: ravel | 3 elements | 138.6 | 99.1 | 1.40× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,597.0 | 1,132.5 | 1.41× faster |
| ceil | 1,024 elements | 597.6 | 423.0 | 1.41× faster |
| Output reuse: floor | 512 × 3, float64 | 799.6 | 563.8 | 1.42× faster |
| floor | 1,024 elements | 598.1 | 419.9 | 1.42× faster |
| Output reuse: sinh | 8 × 3, float64 | 713.7 | 496.0 | 1.44× faster |
| isfinite | 1,024 elements | 599.1 | 415.4 | 1.44× faster |
| Array method: all | 1,024 elements | 1,343.0 | 930.4 | 1.44× faster |
| Output reuse: trunc | 8 × 3, float64 | 411.8 | 284.6 | 1.45× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 1,106.5 | 757.0 | 1.46× faster |
| Output reuse: divmod | 8 × 3, float64 | 1,354.7 | 917.8 | 1.48× faster |
| float64 | scalar 3 | 134.4 | 90.7 | 1.48× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,258.5 | 849.0 | 1.48× faster |
| integer true divide | 1,024 elements, int64 | 2,313.7 | 1,558.2 | 1.48× faster |
| float64 | scalar 1,024 | 134.3 | 90.4 | 1.49× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 959.5 | 645.5 | 1.49× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 961.0 | 646.5 | 1.49× faster |
| iterable | 3 elements | 124.2 | 83.4 | 1.49× faster |
| Output reuse: floor divide | 8 × 3, float64 | 832.7 | 559.1 | 1.49× faster |
| integer divide | 1,024 elements, int64 | 2,324.2 | 1,557.6 | 1.49× faster |
| Output reuse: cos | 8 × 3, float64 | 535.5 | 358.7 | 1.49× faster |
| sqrt out | 512 elements | 786.1 | 523.1 | 1.50× faster |
| iterable | 1,024 elements | 126.8 | 84.1 | 1.51× faster |
| Output reuse: add | 512 × 3, float64 | 1,029.6 | 678.7 | 1.52× faster |
| divide | 1,024 elements | 944.0 | 621.2 | 1.52× faster |
| true divide | 1,024 elements | 946.2 | 620.6 | 1.52× faster |
| Output reuse: arccos | 8 × 3, float64 | 555.5 | 364.3 | 1.52× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,406.0 | 921.5 | 1.53× faster |
| normalize | 1,024 elements | 2,646.1 | 1,729.9 | 1.53× faster |
| Output reuse: tan | 8 × 3, float64 | 551.6 | 358.4 | 1.54× faster |
| not equal | 1,024 elements | 534.2 | 343.4 | 1.56× faster |
| zeros | 3 elements | 169.9 | 108.8 | 1.56× faster |
| Output reuse: power | 8 × 3, float64 | 1,065.9 | 681.9 | 1.56× faster |
| integer operator.negative | 1,024 elements, int64 | 591.8 | 378.2 | 1.56× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 871.6 | 555.5 | 1.57× faster |
| integer operator.true divide | 1,024 elements, int64 | 2,406.6 | 1,529.6 | 1.57× faster |
| Output reuse: sin | 8 × 3, float64 | 554.7 | 352.5 | 1.57× faster |
| nvarray | 3 elements | 171.5 | 108.8 | 1.58× faster |
| Array protocol: unpickle | 1,024 int64 elements | 3,279.6 | 2,057.8 | 1.59× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 1,840.5 | 1,142.0 | 1.61× faster |
| Arguments: round decimals | 8 × 3, float64 | 2,196.9 | 1,356.8 | 1.62× faster |
| add | 3 elements | 370.0 | 226.0 | 1.64× faster |
| empty | 3 elements | 167.5 | 102.0 | 1.64× faster |
| Output reuse: negative | 512 × 3, float64 | 680.2 | 413.9 | 1.64× faster |
| log | 1,024 elements | 6,072.2 | 3,694.6 | 1.64× faster |
| indices | 32 × 32 | 3,333.0 | 2,018.2 | 1.65× faster |
| integer operator.subtract | 1,024 elements, int64 | 735.3 | 443.7 | 1.66× faster |
| Output reuse: log | 8 × 3, float64 | 517.2 | 311.7 | 1.66× faster |
| trunc | 1,024 elements | 655.6 | 394.1 | 1.66× faster |
| Output reuse: abs | 512 × 3, float64 | 779.5 | 468.2 | 1.66× faster |
| Output reuse: trunc | 512 × 3, float64 | 781.4 | 469.1 | 1.67× faster |
| Output reuse: remainder | 8 × 3, float64 | 818.9 | 490.9 | 1.67× faster |
| Output reuse: right shift | 512 × 3, int64 | 1,231.7 | 738.3 | 1.67× faster |
| rint | 1,024 elements | 627.6 | 375.1 | 1.67× faster |
| Output reuse: log | 512 × 3, float64 | 8,803.6 | 5,260.5 | 1.67× faster |
| Arguments: empty like shape | 8 × 3, float64 | 411.8 | 245.2 | 1.68× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 1,288.2 | 761.9 | 1.69× faster |
| Arguments: stack dtype | 512 × 3, float64 | 3,717.8 | 2,197.3 | 1.69× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 1,413.0 | 833.8 | 1.69× faster |
| ndim | 1,024 elements | 180.0 | 106.2 | 1.69× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 17,160.5 | 10,123.5 | 1.70× faster |
| Output reuse: exp | 8 × 3, float64 | 512.5 | 302.0 | 1.70× faster |
| random.rand | 1,024 elements | 6,158.9 | 3,623.0 | 1.70× faster |
| greater equal | 1,024 elements | 535.8 | 315.1 | 1.70× faster |
| Output reuse: invert | 512 × 3, int64 | 707.3 | 415.8 | 1.70× faster |
| zeros | 1,024 elements | 319.5 | 187.2 | 1.71× faster |
| Array method: min | 1,024 elements | 733.3 | 429.5 | 1.71× faster |
| ndim | 3 elements | 180.3 | 105.2 | 1.71× faster |
| nvarray | 1,024 elements | 291.9 | 170.2 | 1.72× faster |
| Arguments: astype dtype | 512 × 3, float64 | 1,115.3 | 649.4 | 1.72× faster |
| Output reuse: rint | 512 × 3, float64 | 750.8 | 437.0 | 1.72× faster |
| less | 1,024 elements | 541.0 | 314.6 | 1.72× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 865.0 | 502.5 | 1.72× faster |
| greater | 1,024 elements | 547.4 | 317.8 | 1.72× faster |
| equal | 1,024 elements | 547.7 | 317.4 | 1.73× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 871.0 | 504.5 | 1.73× faster |
| array | 3 elements | 319.0 | 184.4 | 1.73× faster |
| multiply | 3 elements | 369.3 | 213.3 | 1.73× faster |
| less equal | 1,024 elements | 552.1 | 317.6 | 1.74× faster |
| signbit | 1,024 elements | 535.0 | 303.9 | 1.76× faster |
| exp | 1,024 elements | 6,026.1 | 3,416.4 | 1.76× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 5,098.0 | 2,890.0 | 1.76× faster |
| in-place floor divide | 1,024 elements | 2,004.5 | 1,135.0 | 1.77× faster |
| size | 3 elements | 217.3 | 121.8 | 1.78× faster |
| integer maximum | 1,024 elements, int64 | 644.1 | 360.7 | 1.79× faster |
| Output reuse: exp | 512 × 3, float64 | 8,656.2 | 4,845.6 | 1.79× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,309.5 | 733.0 | 1.79× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 2,252.5 | 1,258.0 | 1.79× faster |
| Array protocol: unpickle | 3 int64 elements | 2,759.3 | 1,540.9 | 1.79× faster |
| empty like | 3 elements | 278.9 | 155.5 | 1.79× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,430.0 | 1,911.0 | 1.79× faster |
| column stack | 1,024 elements | 2,562.9 | 1,422.1 | 1.80× faster |
| subtract | 3 elements | 368.7 | 204.1 | 1.81× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 5,125.0 | 2,829.0 | 1.81× faster |
| size | 1,024 elements | 220.4 | 121.6 | 1.81× faster |
| concatenate | 1,024 elements | 1,016.8 | 558.6 | 1.82× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 975.0 | 535.5 | 1.82× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 377.4 | 207.2 | 1.82× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 4,038.0 | 2,216.0 | 1.82× faster |
| Array method: max | 1,024 elements | 741.0 | 406.6 | 1.82× faster |
| Output reuse: clip | 512 × 3, float64 | 2,560.8 | 1,404.1 | 1.82× faster |
| integer subtract | 1,024 elements, int64 | 681.1 | 373.0 | 1.83× faster |
| fromiter | 3 elements | 531.3 | 290.1 | 1.83× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 1,694.5 | 924.5 | 1.83× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,504.0 | 820.5 | 1.83× faster |
| isinf | 1,024 elements | 592.4 | 322.9 | 1.83× faster |
| Array method: astype | 1,024 elements | 850.5 | 463.5 | 1.83× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,661.5 | 904.0 | 1.84× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,524.5 | 829.0 | 1.84× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,327.0 | 720.0 | 1.84× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 2,202.0 | 1,193.0 | 1.85× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 17,304.5 | 9,371.0 | 1.85× faster |
| fabs | 3 elements | 361.3 | 195.4 | 1.85× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 1,720.5 | 928.5 | 1.85× faster |
| arcsinh | 3 elements | 401.6 | 216.7 | 1.85× faster |
| integer add | 1,024 elements, int64 | 685.2 | 369.5 | 1.85× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,850.0 | 2,614.5 | 1.86× faster |
| Output reuse: isinf | 512 × 3, float64 | 664.3 | 357.3 | 1.86× faster |
| Array protocol: pickle | 1,024 int64 elements | 4,524.3 | 2,433.4 | 1.86× faster |
| Output reuse: signbit | 512 × 3, float64 | 616.6 | 331.4 | 1.86× faster |
| Output reuse: log1p | 8 × 3, float64 | 574.2 | 308.1 | 1.86× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,248.5 | 669.5 | 1.86× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,954.5 | 2,654.0 | 1.87× faster |
| Output reuse: subtract | 512 × 3, float64 | 1,025.2 | 548.7 | 1.87× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,140.0 | 610.0 | 1.87× faster |
| sinh | 3 elements | 396.4 | 212.1 | 1.87× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,476.0 | 789.5 | 1.87× faster |
| integer minimum | 1,024 elements, int64 | 639.8 | 341.5 | 1.87× faster |
| Output reuse: arctan | 8 × 3, float64 | 520.3 | 277.7 | 1.87× faster |
| 3D vector addition | pre-existing rows | 399.0 | 212.6 | 1.88× faster |
| Output reuse: multiply | 512 × 3, float64 | 1,031.0 | 548.9 | 1.88× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,102.0 | 586.5 | 1.88× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,566.5 | 832.0 | 1.88× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 4,214.0 | 2,237.0 | 1.88× faster |
| 2D vector addition | pre-existing rows | 398.4 | 211.3 | 1.89× faster |
| Array method: copy | 3 elements | 241.8 | 128.1 | 1.89× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 2,195.1 | 1,162.5 | 1.89× faster |
| integer operator.add | 1,024 elements, int64 | 737.2 | 389.4 | 1.89× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,719.0 | 907.0 | 1.90× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 17,439.0 | 9,185.5 | 1.90× faster |
| Output reuse: log2 | 8 × 3, float64 | 541.9 | 285.2 | 1.90× faster |
| Arguments: fromiter count | 8 Python integers | 679.8 | 357.7 | 1.90× faster |
| frombuffer.writable | 1,024 elements | 239.4 | 125.7 | 1.90× faster |
| frombuffer.writable | 3 elements | 245.6 | 128.8 | 1.91× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,543.0 | 809.0 | 1.91× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 25,538.5 | 13,387.6 | 1.91× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 2,231.5 | 1,168.0 | 1.91× faster |
| Array method: flatten | 3 elements | 247.8 | 129.7 | 1.91× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,314.0 | 687.0 | 1.91× faster |
| arcsin | 1,024 elements | 6,198.6 | 3,234.7 | 1.92× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,569.0 | 818.5 | 1.92× faster |
| Arguments: empty like shape | 512 × 3, float64 | 468.8 | 244.3 | 1.92× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 789.2 | 411.0 | 1.92× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 25,697.1 | 13,378.4 | 1.92× faster |
| logical xor | 3 elements | 370.5 | 192.6 | 1.92× faster |
| Arguments: tobytes order | 512 × 3, float64 | 923.6 | 479.1 | 1.93× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 26,406.5 | 13,628.4 | 1.94× faster |
| Output reuse: isfinite | 512 × 3, float64 | 694.6 | 358.3 | 1.94× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 3,915.0 | 2,013.5 | 1.94× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 3,888.5 | 1,997.0 | 1.95× faster |
| log1p | 3 elements | 379.4 | 193.8 | 1.96× faster |
| squeeze | 1 × 16 × 64 | 284.0 | 145.0 | 1.96× faster |
| abs | 1,024 elements | 574.8 | 293.4 | 1.96× faster |
| expm1 | 3 elements | 374.6 | 191.2 | 1.96× faster |
| integer less | 1,024 elements, int64 | 647.3 | 330.2 | 1.96× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,189.0 | 606.0 | 1.96× faster |
| integer add | 3 elements, int64 | 363.6 | 185.1 | 1.96× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,482.5 | 754.5 | 1.96× faster |
| logical or | 3 elements | 374.2 | 190.4 | 1.97× faster |
| rint | 3 elements | 363.8 | 184.9 | 1.97× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,479.5 | 751.0 | 1.97× faster |
| Output reuse: arcsin | 8 × 3, float64 | 551.4 | 279.6 | 1.97× faster |
| 3D vector component-wise multiplication | pre-existing rows | 399.0 | 202.3 | 1.97× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,534.5 | 776.0 | 1.98× faster |
| 2D vector component-wise multiplication | pre-existing rows | 398.3 | 201.2 | 1.98× faster |
| log10 | 3 elements | 384.5 | 194.2 | 1.98× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 2,002.0 | 1,010.5 | 1.98× faster |
| empty | 1,024 elements | 235.0 | 118.6 | 1.98× faster |
| integer less equal | 1,024 elements, int64 | 653.4 | 329.4 | 1.98× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,291.5 | 651.0 | 1.98× faster |
| integer greater | 1,024 elements, int64 | 651.2 | 328.0 | 1.99× faster |
| integer greater equal | 1,024 elements, int64 | 655.5 | 329.7 | 1.99× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,496.0 | 750.0 | 1.99× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 8,948.5 | 4,483.0 | 2.00× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,495.5 | 749.0 | 2.00× faster |
| sin out | 8 elements | 434.3 | 217.2 | 2.00× faster |
| negative | 1,024 elements | 592.5 | 296.3 | 2.00× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 998.6 | 499.2 | 2.00× faster |
| Output reuse: concatenate | 512 × 3, float64 | 5,402.0 | 2,700.3 | 2.00× faster |
| squared distance | 1,024 elements | 1,460.8 | 728.8 | 2.00× faster |
| arcsin | 3 elements | 373.0 | 185.6 | 2.01× faster |
| Output reuse: expm1 | 8 × 3, float64 | 559.5 | 278.3 | 2.01× faster |
| integer mod | 3 elements, int64 | 385.4 | 191.7 | 2.01× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,907.5 | 948.5 | 2.01× faster |
| arctan2 | 3 elements | 401.3 | 199.2 | 2.01× faster |
| integer remainder | 3 elements, int64 | 385.8 | 191.4 | 2.02× faster |
| Output reuse: greater equal | 512 × 3, float64 | 813.0 | 403.3 | 2.02× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,353.0 | 671.0 | 2.02× faster |
| log | 3 elements | 373.3 | 184.9 | 2.02× faster |
| interp.periodic | 1,024 elements | 38,754.3 | 19,186.2 | 2.02× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 534.6 | 264.6 | 2.02× faster |
| log2 | 3 elements | 376.1 | 186.1 | 2.02× faster |
| integer floor divide | 3 elements, int64 | 385.5 | 190.5 | 2.02× faster |
| integer multiply | 3 elements, int64 | 363.3 | 179.5 | 2.02× faster |
| arctan | 3 elements | 373.4 | 184.4 | 2.02× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 968.0 | 477.5 | 2.03× faster |
| empty like | 1,024 elements | 311.2 | 153.5 | 2.03× faster |
| 3D vector subtraction | pre-existing rows | 396.4 | 195.5 | 2.03× faster |
| absolute | 1,024 elements | 594.9 | 293.3 | 2.03× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,125.5 | 2,032.0 | 2.03× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 8,875.5 | 4,369.0 | 2.03× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,125.0 | 2,029.0 | 2.03× faster |
| 2D vector subtraction | pre-existing rows | 396.4 | 194.9 | 2.03× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,537.0 | 755.0 | 2.04× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 907.5 | 445.5 | 2.04× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 1,428.1 | 699.2 | 2.04× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,046.5 | 1,491.5 | 2.04× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,288.5 | 1,609.5 | 2.04× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 1,002.5 | 490.0 | 2.05× faster |
| radians | 3 elements | 326.5 | 159.4 | 2.05× faster |
| Array method: copy | 1,024 elements | 393.0 | 191.1 | 2.06× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 1,414.1 | 687.5 | 2.06× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,463.5 | 711.5 | 2.06× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 438.8 | 213.3 | 2.06× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 4,169.0 | 2,026.2 | 2.06× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,593.5 | 773.0 | 2.06× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,325.0 | 1,610.5 | 2.06× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 521.8 | 252.5 | 2.07× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 3,862.5 | 1,869.0 | 2.07× faster |
| deg2rad | 3 elements | 330.7 | 159.7 | 2.07× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,554.5 | 749.0 | 2.08× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,547.0 | 745.0 | 2.08× faster |
| exp | 3 elements | 381.0 | 182.7 | 2.09× faster |
| random.uniform | 1,024 elements | 7,806.4 | 3,742.2 | 2.09× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,568.0 | 750.5 | 2.09× faster |
| bitwise invert | 1,024 elements | 552.4 | 263.9 | 2.09× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,547.5 | 2,649.0 | 2.09× faster |
| bitwise not | 1,024 elements | 552.4 | 263.6 | 2.10× faster |
| cumprod | 1,024 elements | 5,319.4 | 2,535.1 | 2.10× faster |
| where(condition): 1d | 8 elements | 373.1 | 177.8 | 2.10× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,170.5 | 1,986.5 | 2.10× faster |
| operator.divmod | 3 elements | 996.6 | 473.6 | 2.10× faster |
| floor divide | 1,024 elements | 9,045.9 | 4,297.8 | 2.10× faster |
| integer subtract | 3 elements, int64 | 362.0 | 171.6 | 2.11× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,101.5 | 1,470.0 | 2.11× faster |
| integer equal | 1,024 elements, int64 | 578.0 | 273.6 | 2.11× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 3,946.5 | 1,865.0 | 2.12× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,264.0 | 597.0 | 2.12× faster |
| integer divmod | 3 elements, int64 | 960.1 | 453.2 | 2.12× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 448.7 | 211.8 | 2.12× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 429.0 | 202.5 | 2.12× faster |
| pow | 1,024 elements | 16,729.1 | 7,883.2 | 2.12× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,890.7 | 890.7 | 2.12× faster |
| right shift | 3 elements | 368.6 | 173.5 | 2.12× faster |
| integer operator.greater | 1,024 elements, int64 | 699.6 | 328.2 | 2.13× faster |
| Output reuse: concatenate | 8 × 3, float64 | 815.7 | 382.6 | 2.13× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,595.5 | 2,624.0 | 2.13× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,456.5 | 683.0 | 2.13× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,216.0 | 1,505.0 | 2.14× faster |
| power | 1,024 elements | 16,815.9 | 7,865.3 | 2.14× faster |
| copy | 3 elements | 426.8 | 199.3 | 2.14× faster |
| invert | 1,024 elements | 567.8 | 265.1 | 2.14× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 993.0 | 463.5 | 2.14× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,256.5 | 1,519.0 | 2.14× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 667.0 | 311.0 | 2.14× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,396.5 | 2,048.5 | 2.15× faster |
| Arguments: take clip | 512 × 3, float64 | 2,447.2 | 1,137.1 | 2.15× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 3,433.0 | 1,594.5 | 2.15× faster |
| integer pow | 3 elements, int64 | 365.3 | 169.4 | 2.16× faster |
| Output reuse: greater | 512 × 3, float64 | 859.4 | 398.4 | 2.16× faster |
| Output reuse: add | 8 × 3, float64 | 645.2 | 299.1 | 2.16× faster |
| Output reuse: divide | 8 × 3, float64 | 653.9 | 303.1 | 2.16× faster |
| diff | 1,024 elements | 2,120.2 | 981.9 | 2.16× faster |
| integer power | 3 elements, int64 | 365.9 | 169.4 | 2.16× faster |
| degrees | 3 elements | 327.1 | 151.2 | 2.16× faster |
| rad2deg | 3 elements | 327.1 | 151.2 | 2.16× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,266.5 | 585.0 | 2.16× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 1,059.5 | 489.0 | 2.17× faster |
| Output reuse: log10 | 8 × 3, float64 | 620.6 | 286.3 | 2.17× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,395.0 | 1,565.5 | 2.17× faster |
| frombuffer | 3 elements | 251.5 | 115.9 | 2.17× faster |
| Arguments: transpose axes | 512 × 3, float64 | 473.4 | 217.9 | 2.17× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,357.0 | 623.5 | 2.18× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,423.0 | 1,571.0 | 2.18× faster |
| Output reuse: radians | 8 × 3, float64 | 422.8 | 194.0 | 2.18× faster |
| hypot | 3 elements | 376.1 | 172.5 | 2.18× faster |
| integer operator.less equal | 1,024 elements, int64 | 705.8 | 323.5 | 2.18× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 50,112.5 | 22,966.5 | 2.18× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,257.5 | 576.0 | 2.18× faster |
| concatenate | 3 elements | 576.6 | 264.1 | 2.18× faster |
| Arguments: bincount weights | 8 elements | 503.7 | 230.6 | 2.18× faster |
| integer operator.greater equal | 1,024 elements, int64 | 705.3 | 322.3 | 2.19× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,259.0 | 574.5 | 2.19× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 905.0 | 412.5 | 2.19× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 3,382.5 | 1,541.0 | 2.20× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 663.0 | 302.0 | 2.20× faster |
| multiply | 1,024 elements | 771.5 | 351.4 | 2.20× faster |
| arcsinh | 1,024 elements | 16,995.7 | 7,739.7 | 2.20× faster |
| bitwise xor | 3 elements | 364.1 | 165.8 | 2.20× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 3,746.0 | 1,704.5 | 2.20× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,244.0 | 566.0 | 2.20× faster |
| Array method: flatten | 1,024 elements | 428.5 | 194.5 | 2.20× faster |
| left shift | 3 elements | 369.3 | 167.6 | 2.20× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,921.5 | 1,325.0 | 2.20× faster |
| Arguments: transpose axes | 8 × 3, float64 | 475.9 | 215.7 | 2.21× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 440.5 | 199.5 | 2.21× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,058.1 | 478.9 | 2.21× faster |
| searchsorted | 1,024 elements | 13,650.0 | 6,173.1 | 2.21× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,268.0 | 573.0 | 2.21× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,844.0 | 1,737.0 | 2.21× faster |
| Array protocol: pickle | 3 int64 elements | 4,073.2 | 1,840.3 | 2.21× faster |
| frombuffer | 1,024 elements | 257.1 | 116.1 | 2.21× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,461.5 | 1,563.0 | 2.21× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 3,318.0 | 1,497.5 | 2.22× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,498.0 | 676.0 | 2.22× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 3,796.0 | 1,710.5 | 2.22× faster |
| signbit | 3 elements | 363.6 | 163.8 | 2.22× faster |
| integer operator.remainder | 3 elements, int64 | 406.8 | 183.0 | 2.22× faster |
| transpose | 16 × 64 | 358.8 | 161.4 | 2.22× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,286.5 | 1,927.0 | 2.22× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 3,148.8 | 1,415.3 | 2.22× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 671.0 | 301.5 | 2.23× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 3,415.5 | 1,534.5 | 2.23× faster |
| Output reuse: subtract | 8 × 3, float64 | 644.7 | 289.4 | 2.23× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,272.5 | 571.0 | 2.23× faster |
| where(condition): 1d | 512 elements | 1,450.1 | 649.9 | 2.23× faster |
| floor | 3 elements | 338.3 | 151.5 | 2.23× faster |
| Output reuse: square | 512 × 3, float64 | 757.9 | 339.2 | 2.23× faster |
| Arguments: interp period | 512 elements | 16,730.6 | 7,485.7 | 2.24× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,779.0 | 1,684.5 | 2.24× faster |
| vector norm: ord=2, axis=0 | 512 elements | 2,368.9 | 1,055.3 | 2.24× faster |
| argmax | 1,024 elements | 1,153.2 | 513.7 | 2.24× faster |
| bitwise or | 3 elements | 363.8 | 161.8 | 2.25× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 895.0 | 397.5 | 2.25× faster |
| ceil | 3 elements | 338.8 | 150.4 | 2.25× faster |
| integer operator.less | 1,024 elements, int64 | 730.4 | 323.9 | 2.26× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 50,837.0 | 22,531.0 | 2.26× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,253.5 | 555.5 | 2.26× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,263.0 | 559.0 | 2.26× faster |
| bitwise and | 3 elements | 363.7 | 160.8 | 2.26× faster |
| bitwise or | 1,024 elements | 683.2 | 301.6 | 2.27× faster |
| fmax | 1,024 elements | 785.5 | 346.5 | 2.27× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 442.5 | 195.0 | 2.27× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,585.0 | 1,577.5 | 2.27× faster |
| Array method: astype | 3 elements | 329.9 | 145.0 | 2.28× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,909.5 | 839.0 | 2.28× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,331.5 | 585.0 | 2.28× faster |
| integer not equal | 1,024 elements, int64 | 620.0 | 272.2 | 2.28× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,443.0 | 633.5 | 2.28× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 18,606.0 | 8,167.0 | 2.28× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,126.0 | 1,372.0 | 2.28× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,429.0 | 627.0 | 2.28× faster |
| Arguments: astype dtype | 8 × 3, float64 | 371.8 | 163.1 | 2.28× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 12,399.5 | 5,436.0 | 2.28× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 16,925.0 | 7,415.5 | 2.28× faster |
| tan | 3 elements | 341.2 | 149.4 | 2.28× faster |
| integer operator.invert | 1,024 elements, int64 | 582.2 | 254.7 | 2.29× faster |
| fmin | 1,024 elements | 791.7 | 346.3 | 2.29× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 863.0 | 377.0 | 2.29× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,039.5 | 1,327.5 | 2.29× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 18,873.0 | 8,242.5 | 2.29× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 4,480.5 | 1,956.5 | 2.29× faster |
| copysign | 3 elements | 396.6 | 173.1 | 2.29× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 869.5 | 379.5 | 2.29× faster |
| logical and | 3 elements | 373.5 | 162.9 | 2.29× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 16,992.5 | 7,399.5 | 2.30× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 18,042.0 | 7,841.5 | 2.30× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,351.5 | 587.0 | 2.30× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,061.0 | 1,762.5 | 2.30× faster |
| Output reuse: multiply | 8 × 3, float64 | 670.7 | 291.0 | 2.30× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,279.0 | 1,420.0 | 2.31× faster |
| operator.xor | 1,024 elements | 681.4 | 295.0 | 2.31× faster |
| all | 1,024 elements | 2,038.6 | 882.5 | 2.31× faster |
| integer abs | 1,024 elements, int64 | 595.3 | 257.7 | 2.31× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,320.5 | 571.5 | 2.31× faster |
| integer multiply | 1,024 elements, int64 | 716.1 | 309.9 | 2.31× faster |
| Output reuse: equal | 512 × 3, float64 | 824.2 | 356.6 | 2.31× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 2,353.4 | 1,018.2 | 2.31× faster |
| square | 1,024 elements | 635.5 | 274.7 | 2.31× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 423.5 | 182.5 | 2.32× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 905.0 | 389.5 | 2.32× faster |
| where | 1,024 elements | 1,692.7 | 727.7 | 2.33× faster |
| integer absolute | 1,024 elements, int64 | 598.1 | 257.1 | 2.33× faster |
| integer operator.add | 3 elements, int64 | 395.4 | 169.9 | 2.33× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 18,278.0 | 7,850.0 | 2.33× faster |
| integer operator.multiply | 3 elements, int64 | 393.8 | 169.0 | 2.33× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 26,489.6 | 11,333.9 | 2.34× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,256.5 | 537.5 | 2.34× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,388.0 | 1,448.5 | 2.34× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,887.5 | 1,234.5 | 2.34× faster |
| Output reuse: less equal | 512 × 3, float64 | 831.5 | 355.3 | 2.34× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,373.0 | 586.5 | 2.34× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,342.0 | 573.0 | 2.34× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 17,040.0 | 7,271.5 | 2.34× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 17,986.0 | 7,665.5 | 2.35× faster |
| Output reuse: isnan | 512 × 3, float64 | 634.5 | 270.2 | 2.35× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 4,649.5 | 1,979.0 | 2.35× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,133.0 | 1,758.5 | 2.35× faster |
| Output reuse: left shift | 512 × 3, int64 | 1,127.2 | 479.4 | 2.35× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,323.0 | 562.5 | 2.35× faster |
| operator.floordiv | 3 elements | 413.5 | 175.8 | 2.35× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 888.0 | 377.5 | 2.35× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 3,380.5 | 1,437.0 | 2.35× faster |
| reshape | 1,024 elements | 663.9 | 282.1 | 2.35× faster |
| sin | 3 elements | 341.8 | 145.2 | 2.35× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 17,864.5 | 7,589.0 | 2.35× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,299.0 | 550.5 | 2.36× faster |
| bitwise and | 1,024 elements | 698.3 | 295.9 | 2.36× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 17,126.5 | 7,251.5 | 2.36× faster |
| cos | 3 elements | 342.3 | 144.8 | 2.36× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,476.5 | 1,892.0 | 2.37× faster |
| bincount | 3 elements | 351.6 | 148.4 | 2.37× faster |
| 3D vector component-wise division | pre-existing rows | 385.8 | 162.7 | 2.37× faster |
| Output reuse: not equal | 512 × 3, float64 | 845.6 | 356.6 | 2.37× faster |
| copy | 1,024 elements | 650.9 | 274.4 | 2.37× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,308.0 | 550.5 | 2.38× faster |
| transpose | 1 × 3 | 360.3 | 151.5 | 2.38× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,863.0 | 1,203.5 | 2.38× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,807.0 | 2,015.0 | 2.39× faster |
| bitwise xor | 1,024 elements | 703.1 | 294.4 | 2.39× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 585.1 | 244.8 | 2.39× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,290.5 | 539.5 | 2.39× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 431.0 | 180.0 | 2.39× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,488.5 | 621.5 | 2.40× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,950.5 | 2,066.0 | 2.40× faster |
| trunc | 3 elements | 371.9 | 155.2 | 2.40× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,340.0 | 558.5 | 2.40× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,394.5 | 581.0 | 2.40× faster |
| sqrt out | 8 elements | 382.9 | 159.5 | 2.40× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,294.0 | 539.0 | 2.40× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 25,258.0 | 10,519.0 | 2.40× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,078.0 | 1,697.5 | 2.40× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,890.0 | 2,035.0 | 2.40× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 903.2 | 375.8 | 2.40× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 1,149.6 | 478.2 | 2.40× faster |
| nonzero | 3 elements | 504.4 | 209.7 | 2.41× faster |
| Output reuse: less | 512 × 3, float64 | 853.5 | 354.4 | 2.41× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 25,191.5 | 10,458.5 | 2.41× faster |
| isnan | 3 elements | 377.7 | 156.8 | 2.41× faster |
| atleast 2d | 1,024 elements | 464.8 | 192.9 | 2.41× faster |
| divmod | 3 elements | 929.2 | 385.5 | 2.41× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,279.0 | 530.5 | 2.41× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 881.0 | 365.0 | 2.41× faster |
| isnan | 1,024 elements | 564.2 | 233.7 | 2.41× faster |
| arccos | 3 elements | 336.9 | 139.5 | 2.42× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,904.0 | 788.0 | 2.42× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,439.0 | 595.5 | 2.42× faster |
| isfinite | 3 elements | 377.2 | 156.0 | 2.42× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 916.5 | 379.0 | 2.42× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,298.5 | 1,363.0 | 2.42× faster |
| integer operator.subtract | 3 elements, int64 | 393.0 | 162.3 | 2.42× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 24,913.5 | 10,286.5 | 2.42× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 17,636.5 | 7,280.5 | 2.42× faster |
| unravel index | 3 elements | 771.7 | 318.4 | 2.42× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 19,248.5 | 7,936.0 | 2.43× faster |
| operator.right shift | 3 elements | 392.6 | 161.8 | 2.43× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,595.5 | 657.5 | 2.43× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 4,885.0 | 2,012.0 | 2.43× faster |
| invert | 3 elements | 330.1 | 135.9 | 2.43× faster |
| atleast 1d | 3 elements | 245.6 | 101.1 | 2.43× faster |
| atleast 1d | 1,024 elements | 245.6 | 101.1 | 2.43× faster |
| isscalar | 1,024 elements | 675.1 | 277.9 | 2.43× faster |
| bitwise not | 3 elements | 330.2 | 135.9 | 2.43× faster |
| bitwise invert | 3 elements | 330.0 | 135.8 | 2.43× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 17,900.5 | 7,364.5 | 2.43× faster |
| atleast 2d | 3 elements | 469.5 | 193.0 | 2.43× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,855.5 | 1,995.0 | 2.43× faster |
| integer less equal | 3 elements, int64 | 367.1 | 150.8 | 2.43× faster |
| in-place right shift | 1,024 elements | 1,294.0 | 531.5 | 2.43× faster |
| where(condition): 2d | 8 × 2 | 643.5 | 264.1 | 2.44× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 19,022.5 | 7,806.5 | 2.44× faster |
| shape | 3 elements | 203.5 | 83.5 | 2.44× faster |
| isscalar | 3 elements | 674.6 | 276.8 | 2.44× faster |
| isinf | 3 elements | 380.9 | 156.2 | 2.44× faster |
| shape | 1,024 elements | 203.4 | 83.4 | 2.44× faster |
| fmin.different | 1,024 elements | 732.5 | 300.3 | 2.44× faster |
| integer equal | 3 elements, int64 | 366.4 | 150.2 | 2.44× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 25,722.0 | 10,509.0 | 2.45× faster |
| integer less | 3 elements, int64 | 367.1 | 149.9 | 2.45× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 695.4 | 283.8 | 2.45× faster |
| integer greater equal | 3 elements, int64 | 367.6 | 150.0 | 2.45× faster |
| integer greater | 3 elements, int64 | 367.9 | 150.0 | 2.45× faster |
| integer operator.equal | 1,024 elements, int64 | 651.9 | 265.7 | 2.45× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,351.0 | 550.5 | 2.45× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,372.0 | 559.0 | 2.45× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 451.0 | 183.5 | 2.46× faster |
| not equal | 3 elements | 376.8 | 153.1 | 2.46× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,941.0 | 788.0 | 2.46× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,979.5 | 1,208.5 | 2.47× faster |
| power | 3 elements | 412.8 | 167.4 | 2.47× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,326.0 | 537.5 | 2.47× faster |
| vstack | 1,024 elements | 2,391.4 | 968.7 | 2.47× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,933.0 | 1,593.0 | 2.47× faster |
| equal | 3 elements | 379.5 | 153.7 | 2.47× faster |
| integer not equal | 3 elements, int64 | 372.1 | 150.7 | 2.47× faster |
| pow | 3 elements | 413.7 | 167.4 | 2.47× faster |
| integer operator.power | 3 elements, int64 | 386.2 | 156.2 | 2.47× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,361.5 | 1,359.5 | 2.47× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,306.5 | 528.0 | 2.47× faster |
| logical and | 1,024 elements | 1,584.4 | 640.2 | 2.47× faster |
| less equal | 3 elements | 377.7 | 152.6 | 2.48× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 645.0 | 260.5 | 2.48× faster |
| random.randint | 1,024 elements | 11,745.3 | 4,739.7 | 2.48× faster |
| arctan | 1,024 elements | 6,202.0 | 2,501.8 | 2.48× faster |
| greater equal | 3 elements | 378.9 | 152.8 | 2.48× faster |
| right shift | 1,024 elements | 772.8 | 311.5 | 2.48× faster |
| copysign | 1,024 elements | 1,244.1 | 501.2 | 2.48× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,051.0 | 1,228.5 | 2.48× faster |
| Output reuse: log1p | 512 × 3, float64 | 12,874.4 | 5,181.5 | 2.48× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,343.0 | 540.0 | 2.49× faster |
| Output reuse: rint | 8 × 3, float64 | 379.6 | 152.6 | 2.49× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,031.5 | 1,620.0 | 2.49× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,306.5 | 1,328.5 | 2.49× faster |
| Arguments: stack dtype | 8 × 3, float64 | 2,166.3 | 870.3 | 2.49× faster |
| operator.left shift | 3 elements | 397.6 | 159.7 | 2.49× faster |
| Output reuse: logical not | 8 × 3, float64 | 430.1 | 172.6 | 2.49× faster |
| log1p | 1,024 elements | 8,359.8 | 3,354.2 | 2.49× faster |
| Arguments: tobytes order | 8 × 3, float64 | 380.6 | 152.6 | 2.49× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,338.5 | 536.5 | 2.49× faster |
| Output reuse: sign | 8 × 3, float64 | 409.3 | 164.0 | 2.50× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,942.5 | 1,579.0 | 2.50× faster |
| 2D vector component-wise division | pre-existing rows | 401.6 | 160.8 | 2.50× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,135.5 | 454.5 | 2.50× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 2,286.6 | 913.7 | 2.50× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 18,270.5 | 7,294.5 | 2.50× faster |
| interp.unordered | 3 elements | 779.2 | 310.9 | 2.51× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,864.0 | 743.5 | 2.51× faster |
| integer maximum | 3 elements, int64 | 371.6 | 148.1 | 2.51× faster |
| less | 3 elements | 378.5 | 150.8 | 2.51× faster |
| integer operator.not equal | 1,024 elements, int64 | 668.2 | 266.1 | 2.51× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 903.0 | 359.5 | 2.51× faster |
| result type | 3 elements | 184.4 | 73.4 | 2.51× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 18,181.0 | 7,236.5 | 2.51× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,347.5 | 536.0 | 2.51× faster |
| integer minimum | 3 elements, int64 | 372.5 | 148.0 | 2.52× faster |
| greater | 3 elements | 384.6 | 152.7 | 2.52× faster |
| result type | 1,024 elements | 184.4 | 73.1 | 2.52× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 18,639.5 | 7,386.5 | 2.52× faster |
| Output reuse: floor | 8 × 3, float64 | 392.2 | 155.3 | 2.53× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,384.0 | 548.0 | 2.53× faster |
| sign | 3 elements | 341.5 | 135.2 | 2.53× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 25,306.0 | 10,007.5 | 2.53× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 1,311.5 | 518.5 | 2.53× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 1,733.0 | 685.0 | 2.53× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 18,759.5 | 7,410.0 | 2.53× faster |
| Output reuse: vecdot | 8 × 3, float64 | 947.6 | 374.3 | 2.53× faster |
| positive | 3 elements | 334.7 | 132.2 | 2.53× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 4,523.5 | 1,785.0 | 2.53× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,924.5 | 1,154.0 | 2.53× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,431.5 | 564.5 | 2.54× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,650.0 | 2,227.5 | 2.54× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 1,182.0 | 465.5 | 2.54× faster |
| operator.xor | 3 elements | 395.2 | 155.6 | 2.54× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 710.5 | 279.5 | 2.54× faster |
| fmin | 3 elements | 430.4 | 169.3 | 2.54× faster |
| integer positive | 3 elements, int64 | 336.4 | 132.3 | 2.54× faster |
| integer negative | 3 elements, int64 | 342.0 | 134.5 | 2.54× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 18,415.5 | 7,240.0 | 2.54× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,041.5 | 1,588.5 | 2.54× faster |
| Output reuse: arctan | 512 × 3, float64 | 8,899.2 | 3,494.5 | 2.55× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,990.0 | 1,173.5 | 2.55× faster |
| integer operator.bitwise or | 3 elements, int64 | 393.4 | 154.3 | 2.55× faster |
| integer operator.multiply | 1,024 elements, int64 | 834.5 | 327.3 | 2.55× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,433.5 | 2,130.0 | 2.55× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 5,088.0 | 1,993.0 | 2.55× faster |
| integer operator.absolute | 1,024 elements, int64 | 639.6 | 250.1 | 2.56× faster |
| round.decimals | 3 elements | 2,315.9 | 905.0 | 2.56× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,348.5 | 526.5 | 2.56× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 5,573.0 | 2,172.5 | 2.57× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 1,491.3 | 580.7 | 2.57× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 17,237.0 | 6,708.5 | 2.57× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 25,486.5 | 9,916.0 | 2.57× faster |
| Output reuse: signbit | 8 × 3, float64 | 384.7 | 149.5 | 2.57× faster |
| integer operator.bitwise and | 3 elements, int64 | 394.9 | 153.4 | 2.57× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,354.0 | 525.5 | 2.58× faster |
| interp | 3 elements | 778.2 | 301.9 | 2.58× faster |
| integer abs | 3 elements, int64 | 330.5 | 128.2 | 2.58× faster |
| diagonal | 1 × 3 | 625.5 | 242.5 | 2.58× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 12,628.0 | 4,892.5 | 2.58× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,400.0 | 2,092.0 | 2.58× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,147.5 | 444.5 | 2.58× faster |
| Output reuse: sqrt | 8 × 3, float64 | 386.5 | 149.7 | 2.58× faster |
| minimum | 3 elements | 381.6 | 147.8 | 2.58× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 25,419.0 | 9,844.5 | 2.58× faster |
| around.decimals | 3 elements | 2,327.9 | 901.4 | 2.58× faster |
| fmax | 3 elements | 432.2 | 167.3 | 2.58× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 3,764.0 | 1,457.0 | 2.58× faster |
| maximum | 3 elements | 380.7 | 147.3 | 2.58× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,325.0 | 512.5 | 2.59× faster |
| integer absolute | 3 elements, int64 | 332.0 | 128.3 | 2.59× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 1,325.5 | 512.0 | 2.59× faster |
| array equiv | 1,024 elements | 1,833.0 | 707.9 | 2.59× faster |
| diagonal | 32 × 32 | 629.9 | 243.2 | 2.59× faster |
| log2 | 1,024 elements | 7,383.9 | 2,847.3 | 2.59× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 5,614.0 | 2,164.5 | 2.59× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,342.5 | 517.5 | 2.59× faster |
| reshape | 3 elements | 658.1 | 253.6 | 2.60× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 854.3 | 327.9 | 2.61× faster |
| logical xor | 1,024 elements | 1,589.1 | 609.9 | 2.61× faster |
| Arguments: round decimals | 512 × 3, float64 | 3,848.2 | 1,476.6 | 2.61× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,506.5 | 578.0 | 2.61× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 24,963.0 | 9,572.5 | 2.61× faster |
| flip | 1,024 elements | 412.9 | 158.3 | 2.61× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,200.0 | 459.0 | 2.61× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,795.0 | 2,213.0 | 2.62× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,144.0 | 436.5 | 2.62× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,123.5 | 1,191.5 | 2.62× faster |
| flip | 3 elements | 410.1 | 156.4 | 2.62× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 4,068.0 | 1,548.5 | 2.63× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,229.5 | 1,229.0 | 2.63× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 25,367.0 | 9,650.5 | 2.63× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 716.5 | 272.5 | 2.63× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 21,054.0 | 8,003.5 | 2.63× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,565.5 | 2,114.5 | 2.63× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 636.5 | 241.5 | 2.64× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,355.0 | 514.0 | 2.64× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,504.0 | 570.5 | 2.64× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 913.5 | 346.5 | 2.64× faster |
| maximum | 1,024 elements | 679.0 | 257.3 | 2.64× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 706.0 | 267.5 | 2.64× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 2,030.0 | 768.0 | 2.64× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,441.0 | 2,058.0 | 2.64× faster |
| frombuffer.offset | 1,024 elements | 485.6 | 183.6 | 2.64× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,401.5 | 529.5 | 2.65× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 18,177.0 | 6,866.5 | 2.65× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,458.0 | 2,060.0 | 2.65× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,392.5 | 525.5 | 2.65× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,410.5 | 2,039.0 | 2.65× faster |
| floor divide | 3 elements | 390.9 | 147.2 | 2.66× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 715.0 | 269.1 | 2.66× faster |
| Output reuse: positive | 8 × 3, float64 | 393.9 | 148.1 | 2.66× faster |
| unique: return counts | 512 elements | 12,843.6 | 4,828.2 | 2.66× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,441.0 | 540.5 | 2.67× faster |
| minimum | 1,024 elements | 686.7 | 257.5 | 2.67× faster |
| dot | 1,024 elements | 620.6 | 232.7 | 2.67× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 4,424.5 | 1,658.5 | 2.67× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 3,703.5 | 1,386.5 | 2.67× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,373.0 | 514.0 | 2.67× faster |
| operator.right shift | 1,024 elements | 806.8 | 301.5 | 2.68× faster |
| Output reuse: invert | 8 × 3, int64 | 393.1 | 146.9 | 2.68× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,292.0 | 1,230.0 | 2.68× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,450.0 | 541.5 | 2.68× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,204.0 | 1,196.5 | 2.68× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 675.0 | 252.0 | 2.68× faster |
| Output reuse: ceil | 8 × 3, float64 | 411.9 | 153.7 | 2.68× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 19,077.0 | 7,111.5 | 2.68× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 23,757.0 | 8,853.0 | 2.68× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 25,036.0 | 9,326.5 | 2.68× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,982.5 | 1,110.5 | 2.69× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,390.0 | 517.0 | 2.69× faster |
| Output reuse: abs | 8 × 3, float64 | 401.4 | 149.0 | 2.69× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,301.5 | 1,225.5 | 2.69× faster |
| true divide | 3 elements | 357.0 | 132.5 | 2.69× faster |
| divide | 3 elements | 357.3 | 132.6 | 2.69× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,360.5 | 504.0 | 2.70× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 410.6 | 152.0 | 2.70× faster |
| Output reuse: log2 | 512 × 3, float64 | 10,818.7 | 4,003.2 | 2.70× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 937.0 | 346.5 | 2.70× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 18,692.0 | 6,908.0 | 2.71× faster |
| arange | 3 elements | 354.3 | 130.9 | 2.71× faster |
| integer true divide | 3 elements, int64 | 824.9 | 304.7 | 2.71× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,139.5 | 1,159.0 | 2.71× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,420.0 | 524.0 | 2.71× faster |
| array equal | 1,024 elements | 1,554.8 | 573.7 | 2.71× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 18,796.5 | 6,932.5 | 2.71× faster |
| sqrt | 3 elements | 327.0 | 120.5 | 2.71× faster |
| Output reuse: arcsin | 512 × 3, float64 | 9,247.3 | 3,403.7 | 2.72× faster |
| frombuffer.offset | 3 elements | 495.3 | 182.3 | 2.72× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,654.5 | 2,081.0 | 2.72× faster |
| Output reuse: isnan | 8 × 3, float64 | 406.9 | 149.6 | 2.72× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 23,981.0 | 8,815.5 | 2.72× faster |
| mod | 3 elements | 389.3 | 143.1 | 2.72× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 3,812.0 | 1,401.0 | 2.72× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 4,765.0 | 1,751.0 | 2.72× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,421.5 | 521.5 | 2.73× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 3,821.0 | 1,401.5 | 2.73× faster |
| squeeze | 1 × 3 | 285.9 | 104.7 | 2.73× faster |
| integer operator.less | 3 elements, int64 | 393.3 | 144.0 | 2.73× faster |
| integer divide | 3 elements, int64 | 834.1 | 305.2 | 2.73× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 4,701.0 | 1,720.0 | 2.73× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,469.0 | 1,269.0 | 2.73× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 18,274.0 | 6,684.0 | 2.73× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,169.5 | 427.5 | 2.74× faster |
| Output reuse: fabs | 8 × 3, float64 | 403.5 | 147.4 | 2.74× faster |
| logical not | 3 elements | 336.2 | 122.8 | 2.74× faster |
| integer operator.equal | 3 elements, int64 | 394.3 | 144.0 | 2.74× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 18,254.0 | 6,663.0 | 2.74× faster |
| integer operator.invert | 3 elements, int64 | 349.2 | 127.4 | 2.74× faster |
| column stack | 3 elements | 1,561.5 | 569.6 | 2.74× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,471.0 | 2,360.0 | 2.74× faster |
| integer operator.greater equal | 3 elements, int64 | 394.3 | 143.8 | 2.74× faster |
| integer operator.not equal | 3 elements, int64 | 393.5 | 143.4 | 2.74× faster |
| matmul | 1,024 elements | 907.8 | 330.7 | 2.75× faster |
| arange | 1,024 elements | 662.2 | 241.2 | 2.75× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,150.5 | 419.0 | 2.75× faster |
| add | 1,024 elements | 711.8 | 259.0 | 2.75× faster |
| Arguments: take wrap | 8 × 3, float64 | 994.0 | 361.4 | 2.75× faster |
| Output reuse: isneginf | 512 × 3, float64 | 2,040.0 | 741.0 | 2.75× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,370.0 | 497.5 | 2.75× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,106.0 | 401.5 | 2.75× faster |
| remainder | 3 elements | 393.5 | 142.8 | 2.76× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 18,541.0 | 6,724.0 | 2.76× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,390.0 | 504.0 | 2.76× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,485.5 | 1,626.0 | 2.76× faster |
| arccos | 1,024 elements | 6,318.5 | 2,289.9 | 2.76× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,498.5 | 1,630.0 | 2.76× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 742.5 | 269.0 | 2.76× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 4,185.0 | 1,516.0 | 2.76× faster |
| integer operator.less equal | 3 elements, int64 | 397.4 | 143.8 | 2.76× faster |
| integer operator.greater | 3 elements, int64 | 394.2 | 142.5 | 2.77× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,500.5 | 541.0 | 2.77× faster |
| Arguments: take wrap | 512 × 3, float64 | 3,169.1 | 1,142.5 | 2.77× faster |
| Output reuse: hypot | 8 × 3, float64 | 831.7 | 299.7 | 2.78× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,431.0 | 515.0 | 2.78× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,146.0 | 412.0 | 2.78× faster |
| Output reuse: isinf | 8 × 3, float64 | 401.4 | 144.1 | 2.79× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 19,410.0 | 6,958.5 | 2.79× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,205.5 | 1,147.5 | 2.79× faster |
| flatnonzero | 3 elements | 922.1 | 330.0 | 2.79× faster |
| sort | 3 elements, non-monotonic | 784.4 | 280.7 | 2.79× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1,259.5 | 450.5 | 2.80× faster |
| Output reuse: isfinite | 8 × 3, float64 | 409.9 | 146.6 | 2.80× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 23,377.5 | 8,357.0 | 2.80× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 1,470.5 | 525.0 | 2.80× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,339.5 | 1,547.0 | 2.81× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 3,893.0 | 1,386.0 | 2.81× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,522.9 | 542.1 | 2.81× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,480.0 | 1,594.5 | 2.81× faster |
| random.rand | 3 elements | 494.3 | 175.9 | 2.81× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,148.0 | 408.5 | 2.81× faster |
| Arguments: take clip | 8 × 3, float64 | 990.3 | 352.3 | 2.81× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,968.5 | 1,055.5 | 2.81× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,115.5 | 396.5 | 2.81× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,526.5 | 2,319.5 | 2.81× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,410.5 | 1,566.5 | 2.82× faster |
| 3D vector absolute value | pre-existing rows | 342.6 | 121.6 | 2.82× faster |
| integer operator.negative | 3 elements, int64 | 361.2 | 128.1 | 2.82× faster |
| Arguments: index range | 512 × 3, float64 | 26,913.4 | 9,532.5 | 2.82× faster |
| count nonzero | 3 elements | 277.6 | 98.3 | 2.82× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,549.0 | 1,256.0 | 2.83× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 770.0 | 272.0 | 2.83× faster |
| 2D vector unary plus | pre-existing rows | 353.7 | 124.9 | 2.83× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,353.5 | 1,183.0 | 2.83× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 751.5 | 265.0 | 2.84× faster |
| 2D vector absolute value | pre-existing rows | 342.3 | 120.7 | 2.84× faster |
| Arguments: stack axis | 8 × 3, float64 | 2,280.5 | 803.8 | 2.84× faster |
| absolute | 3 elements | 343.1 | 120.9 | 2.84× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 23,578.0 | 8,303.5 | 2.84× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,473.5 | 1,573.5 | 2.84× faster |
| fliplr | 1,024 elements | 350.3 | 123.2 | 2.84× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,559.0 | 1,602.5 | 2.84× faster |
| fliplr | 3 elements | 348.8 | 122.6 | 2.85× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,361.5 | 1,533.0 | 2.85× faster |
| abs | 3 elements | 343.7 | 120.8 | 2.85× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,505.5 | 1,583.5 | 2.85× faster |
| array equiv | 3 elements | 1,471.0 | 516.9 | 2.85× faster |
| 3D vector unary plus | pre-existing rows | 354.9 | 124.5 | 2.85× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 7,909.0 | 2,769.5 | 2.86× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 1,161.0 | 406.5 | 2.86× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 23,512.0 | 8,221.0 | 2.86× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 761.0 | 266.0 | 2.86× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 1,098.0 | 383.5 | 2.86× faster |
| Output reuse: negative | 8 × 3, float64 | 423.1 | 147.7 | 2.86× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,526.7 | 532.7 | 2.87× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,995.0 | 696.0 | 2.87× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,126.5 | 393.0 | 2.87× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 1,191.7 | 415.7 | 2.87× faster |
| Output reuse: arccos | 512 × 3, float64 | 9,583.7 | 3,341.1 | 2.87× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,524.5 | 2,274.5 | 2.87× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,432.5 | 1,196.5 | 2.87× faster |
| integer operator.absolute | 3 elements, int64 | 350.4 | 122.1 | 2.87× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 8,122.5 | 2,830.0 | 2.87× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,499.5 | 522.0 | 2.87× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 4,422.0 | 1,539.0 | 2.87× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 17,778.0 | 6,179.0 | 2.88× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,466.5 | 1,204.5 | 2.88× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 23,697.5 | 8,233.5 | 2.88× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 17,949.5 | 6,235.5 | 2.88× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,698.5 | 1,630.0 | 2.88× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,451.8 | 503.6 | 2.88× faster |
| integer positive | 1,024 elements, int64 | 574.9 | 199.4 | 2.88× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 1,145.5 | 397.0 | 2.89× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,385.5 | 480.0 | 2.89× faster |
| Arguments: reshape copy | 8 × 3, float64 | 1,036.2 | 358.9 | 2.89× faster |
| hypot | 1,024 elements | 9,126.7 | 3,160.1 | 2.89× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,703.5 | 2,321.0 | 2.89× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 2,238.0 | 772.4 | 2.90× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 4,456.5 | 1,536.0 | 2.90× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,596.5 | 1,927.5 | 2.90× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,472.5 | 506.5 | 2.91× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,332.0 | 458.0 | 2.91× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,304.0 | 1,479.5 | 2.91× faster |
| diag | 3 elements | 1,010.1 | 346.6 | 2.91× faster |
| negative | 3 elements | 347.2 | 118.8 | 2.92× faster |
| vstack | 3 elements | 1,832.9 | 626.8 | 2.92× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,132.5 | 387.0 | 2.93× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,620.5 | 1,577.0 | 2.93× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,490.0 | 508.5 | 2.93× faster |
| round.decimals | 1,024 elements | 3,671.2 | 1,251.8 | 2.93× faster |
| ones | 1,024 elements | 1,135.9 | 387.0 | 2.94× faster |
| Array method: prod | 3 elements | 613.7 | 209.0 | 2.94× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,195.0 | 1,088.0 | 2.94× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,667.0 | 1,247.5 | 2.94× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 23,130.0 | 7,867.0 | 2.94× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,483.5 | 504.5 | 2.94× faster |
| around.decimals | 1,024 elements | 3,626.2 | 1,233.0 | 2.94× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 1,129.5 | 384.0 | 2.94× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 4,600.5 | 1,564.0 | 2.94× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,302.0 | 442.5 | 2.94× faster |
| Arguments: unique equal nan | 512 elements | 11,198.7 | 3,803.4 | 2.94× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,945.7 | 660.4 | 2.95× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,303.0 | 1,121.0 | 2.95× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,743.5 | 1,270.5 | 2.95× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,415.5 | 1,497.0 | 2.95× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,304.0 | 441.5 | 2.95× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 23,003.0 | 7,787.5 | 2.95× faster |
| distance | 1,024 elements | 2,247.7 | 759.8 | 2.96× faster |
| operator.matmul | 1,024 elements | 878.4 | 296.9 | 2.96× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 597.5 | 201.7 | 2.96× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,754.5 | 1,267.0 | 2.96× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,299.5 | 438.5 | 2.96× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,325.5 | 1,795.5 | 2.97× faster |
| diag | 32 elements | 1,311.8 | 441.8 | 2.97× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 12,732.5 | 4,278.5 | 2.98× faster |
| broadcast arrays | 1,024 elements | 1,054.7 | 354.3 | 2.98× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,764.0 | 1,598.5 | 2.98× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,443.5 | 483.0 | 2.99× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,779.5 | 1,264.0 | 2.99× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 2,199.2 | 735.1 | 2.99× faster |
| broadcast arrays | 3 elements | 1,054.7 | 352.5 | 2.99× faster |
| logical not | 1,024 elements | 1,065.7 | 356.0 | 2.99× faster |
| left shift | 1,024 elements | 676.9 | 226.1 | 2.99× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 3,690.5 | 1,232.0 | 3.00× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,149.5 | 383.5 | 3.00× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,161.5 | 387.5 | 3.00× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,317.0 | 1,439.5 | 3.00× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,592.1 | 530.7 | 3.00× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,324.0 | 441.0 | 3.00× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,414.5 | 471.0 | 3.00× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 5,203.6 | 1,732.6 | 3.00× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,332.0 | 443.5 | 3.00× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,313.0 | 437.0 | 3.00× faster |
| eye | 2 × 2 | 1,008.5 | 335.6 | 3.01× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,564.0 | 2,179.0 | 3.01× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,498.5 | 496.5 | 3.02× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 4,623.0 | 1,530.5 | 3.02× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,848.5 | 1,273.5 | 3.02× faster |
| squared length | 1,024 elements | 688.7 | 227.8 | 3.02× faster |
| operator.left shift | 1,024 elements | 725.8 | 239.9 | 3.03× faster |
| Output reuse: isposinf | 512 × 3, float64 | 2,525.8 | 834.8 | 3.03× faster |
| ptp | 1,024 elements | 2,384.0 | 787.7 | 3.03× faster |
| integer operator.positive | 3 elements, int64 | 377.3 | 124.6 | 3.03× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 3,044.5 | 1,005.0 | 3.03× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,744.0 | 1,233.0 | 3.04× faster |
| expm1 | 1,024 elements | 7,455.5 | 2,454.7 | 3.04× faster |
| trace | 1 × 3 | 994.9 | 326.9 | 3.04× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,354.5 | 445.0 | 3.04× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 701.5 | 230.0 | 3.05× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,382.0 | 453.0 | 3.05× faster |
| fmin.different | 3 elements | 388.7 | 127.4 | 3.05× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,357.0 | 1,425.5 | 3.06× faster |
| inner | 1,024 elements | 868.2 | 284.0 | 3.06× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,348.0 | 440.5 | 3.06× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,486.0 | 485.5 | 3.06× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,552.5 | 2,140.5 | 3.06× faster |
| bool | scalar 1,024 | 255.5 | 83.3 | 3.07× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,422.0 | 463.5 | 3.07× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,480.4 | 482.4 | 3.07× faster |
| moveaxis | 1 × 3 | 2,075.3 | 675.3 | 3.07× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,168.0 | 380.0 | 3.07× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 3,774.0 | 1,227.0 | 3.08× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 709.5 | 230.5 | 3.08× faster |
| Arguments: diff order axis | 512 × 3, float64 | 9,357.9 | 3,039.9 | 3.08× faster |
| Output reuse: floor divide | 512 × 3, float64 | 13,655.9 | 4,430.7 | 3.08× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,393.5 | 1,749.5 | 3.08× faster |
| bool | scalar 3 | 255.6 | 82.9 | 3.08× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,159.5 | 376.0 | 3.08× faster |
| Output reuse: sign | 512 × 3, float64 | 1,726.7 | 559.7 | 3.09× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,414.5 | 458.5 | 3.09× faster |
| moveaxis | 16 × 64 | 2,095.6 | 679.0 | 3.09× faster |
| in-place floor divide | 3 elements | 941.5 | 305.0 | 3.09× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,086.0 | 1,322.5 | 3.09× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,952.5 | 1,278.5 | 3.09× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 21,636.5 | 6,996.5 | 3.09× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 1,838.5 | 594.5 | 3.09× faster |
| integer operator.true divide | 3 elements, int64 | 847.9 | 274.0 | 3.09× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 1,161.0 | 375.0 | 3.10× faster |
| argmin | 1,024 elements | 1,176.8 | 380.1 | 3.10× faster |
| Output reuse: divmod | 512 × 3, float64 | 14,951.9 | 4,828.4 | 3.10× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 3,635.5 | 1,173.0 | 3.10× faster |
| variable-count repeat | 512 elements, float64, reversed | 15,493.5 | 4,993.0 | 3.10× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 364.0 | 117.3 | 3.10× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 7,112.5 | 2,292.0 | 3.10× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,462.0 | 471.0 | 3.10× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,192.0 | 384.0 | 3.10× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,428.0 | 460.0 | 3.10× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,328.5 | 427.5 | 3.11× faster |
| array equal | 3 elements | 1,203.3 | 387.1 | 3.11× faster |
| vecdot | 1,024 elements | 844.0 | 271.5 | 3.11× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,303.0 | 419.0 | 3.11× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 3,595.5 | 1,156.0 | 3.11× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,377.5 | 442.5 | 3.11× faster |
| Arguments: clip bounds | 512 × 3, float64 | 2,560.6 | 821.3 | 3.12× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,916.0 | 1,256.0 | 3.12× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,364.0 | 437.0 | 3.12× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,318.4 | 421.6 | 3.13× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,120.5 | 1,316.5 | 3.13× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,389.0 | 443.5 | 3.13× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,425.0 | 454.5 | 3.14× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,456.5 | 464.5 | 3.14× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,354.0 | 431.0 | 3.14× faster |
| Array method: prod | 1,024 elements | 1,706.8 | 541.7 | 3.15× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,934.0 | 1,248.0 | 3.15× faster |
| variable-count repeat | 512 elements, float64, contiguous | 14,967.0 | 4,748.0 | 3.15× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 810.5 | 257.0 | 3.15× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,087.0 | 1,610.5 | 3.16× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,191.0 | 377.0 | 3.16× faster |
| ix  | 1,024 elements | 1,899.0 | 600.7 | 3.16× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,746.5 | 1,500.0 | 3.16× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,676.0 | 1,477.5 | 3.16× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 21,481.0 | 6,786.0 | 3.17× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 3,701.5 | 1,169.0 | 3.17× faster |
| Output reuse: radians | 512 × 3, float64 | 2,436.8 | 767.9 | 3.17× faster |
| Output reuse: round | 512 × 3, float64 | 1,412.8 | 444.9 | 3.18× faster |
| Array protocol: contains | 1,024 int64 elements | 1,813.1 | 569.8 | 3.18× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,102.5 | 1,601.5 | 3.19× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,313.0 | 412.0 | 3.19× faster |
| sign | 1,024 elements | 1,281.8 | 402.2 | 3.19× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,302.5 | 408.5 | 3.19× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,288.5 | 404.0 | 3.19× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,415.0 | 1,696.5 | 3.19× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,276.0 | 399.5 | 3.19× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 3,815.0 | 1,194.0 | 3.20× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,465.0 | 458.5 | 3.20× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 708.5 | 221.5 | 3.20× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,017.0 | 1,255.5 | 3.20× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,540.5 | 480.5 | 3.21× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,997.0 | 1,556.5 | 3.21× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 1,074.8 | 334.7 | 3.21× faster |
| isneginf | 1,024 elements | 1,769.5 | 551.0 | 3.21× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,235.0 | 384.5 | 3.21× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 3,653.0 | 1,137.0 | 3.21× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,134.0 | 1,286.0 | 3.21× faster |
| 3D vector negation | pre-existing rows | 363.6 | 113.1 | 3.21× faster |
| ix  | 3 elements | 1,886.6 | 586.4 | 3.22× faster |
| Output reuse: clip | 8 × 3, float64 | 1,898.3 | 589.9 | 3.22× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,917.7 | 595.5 | 3.22× faster |
| Arguments: clip aliases | 512 × 3, float64 | 2,994.8 | 929.4 | 3.22× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,379.0 | 427.5 | 3.23× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 685.0 | 212.1 | 3.23× faster |
| 2D vector negation | pre-existing rows | 362.5 | 112.2 | 3.23× faster |
| deg2rad | 1,024 elements | 1,728.8 | 533.7 | 3.24× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,475.5 | 455.5 | 3.24× faster |
| Array method: min | 3 elements | 523.6 | 161.3 | 3.25× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,102.0 | 1,263.0 | 3.25× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 4,727.5 | 1,455.5 | 3.25× faster |
| Array method: max | 3 elements | 522.8 | 160.3 | 3.26× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 675.9 | 206.8 | 3.27× faster |
| trace | 32 × 32 | 1,002.8 | 306.8 | 3.27× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 2,136.5 | 653.5 | 3.27× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,946.0 | 1,512.5 | 3.27× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,045.5 | 1,236.0 | 3.27× faster |
| log10 | 1,024 elements | 9,334.1 | 2,851.5 | 3.27× faster |
| take | 3 elements | 835.9 | 255.3 | 3.27× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,057.0 | 1,238.5 | 3.28× faster |
| rad2deg | 1,024 elements | 1,750.2 | 533.9 | 3.28× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,970.3 | 599.7 | 3.29× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 4,683.0 | 1,425.0 | 3.29× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,384.0 | 421.0 | 3.29× faster |
| nanmax | 1,024 elements, finite/NaN | 2,939.3 | 893.6 | 3.29× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 1,082.5 | 329.0 | 3.29× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 2,868.5 | 871.5 | 3.29× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,983.0 | 1,210.0 | 3.29× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 3,850.0 | 1,166.5 | 3.30× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 2,890.2 | 875.2 | 3.30× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 1,070.4 | 324.0 | 3.30× faster |
| stack | 1,024 elements | 2,740.2 | 829.2 | 3.30× faster |
| radians | 1,024 elements | 1,763.3 | 533.4 | 3.31× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,413.5 | 427.5 | 3.31× faster |
| cumsum | 1,024 elements | 3,864.7 | 1,168.8 | 3.31× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,379.0 | 417.0 | 3.31× faster |
| degrees | 1,024 elements | 1,760.2 | 531.8 | 3.31× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,359.0 | 410.5 | 3.31× faster |
| variable-count repeat | 512 elements, int64, reversed | 15,523.0 | 4,686.0 | 3.31× faster |
| Arguments: index range | 8 × 3, float64 | 2,151.1 | 648.5 | 3.32× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,834.5 | 1,153.5 | 3.32× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,347.0 | 404.5 | 3.33× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 704.2 | 211.4 | 3.33× faster |
| Array protocol: reversed | 1,024 int64 elements | 26,453.7 | 7,937.2 | 3.33× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 11,696.0 | 3,509.0 | 3.33× faster |
| Arguments: searchsorted right | 512 elements | 991.5 | 297.2 | 3.34× faster |
| diff | 3 elements | 1,743.6 | 522.5 | 3.34× faster |
| nanmin | 1,024 elements, finite/NaN | 2,935.6 | 879.3 | 3.34× faster |
| Output reuse: fmax | 512 × 3, float64 | 1,376.8 | 412.3 | 3.34× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 2,396.3 | 717.6 | 3.34× faster |
| linspace: dtype=bool | 512 samples | 6,451.8 | 1,930.1 | 3.34× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,477.0 | 441.0 | 3.35× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,525.5 | 1,349.5 | 3.35× faster |
| Output reuse: fmin | 8 × 3, float64 | 706.0 | 210.5 | 3.35× faster |
| Output reuse: ptp | 8 × 3, float64 | 3,124.1 | 928.9 | 3.36× faster |
| Output reuse: fmax | 8 × 3, float64 | 686.5 | 204.0 | 3.37× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 4,760.5 | 1,413.5 | 3.37× faster |
| eye | 32 × 32 | 1,447.7 | 429.6 | 3.37× faster |
| Output reuse: expm1 | 512 × 3, float64 | 11,589.7 | 3,432.3 | 3.38× faster |
| in-place power | 3 elements | 472.5 | 139.5 | 3.39× faster |
| sin out | 512 elements | 4,114.7 | 1,211.2 | 3.40× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,679.0 | 1,375.5 | 3.40× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,753.0 | 1,396.0 | 3.40× faster |
| variable-count repeat | 512 elements, int64, contiguous | 14,897.0 | 4,370.0 | 3.41× faster |
| in-place left shift | 1,024 elements | 1,183.0 | 347.0 | 3.41× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,523.0 | 446.5 | 3.41× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 2,512.5 | 736.5 | 3.41× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,585.5 | 1,344.0 | 3.41× faster |
| full | 1,024 elements | 1,016.5 | 297.0 | 3.42× faster |
| Output reuse: sin | 512 × 3, float64 | 10,255.6 | 2,995.5 | 3.42× faster |
| Output reuse: log10 | 512 × 3, float64 | 13,675.6 | 3,994.2 | 3.42× faster |
| Output reuse: fmin | 512 × 3, float64 | 1,411.4 | 411.9 | 3.43× faster |
| sum method: out | 8 × 4 × 3, float64 | 1,845.6 | 538.6 | 3.43× faster |
| in-place power | 1,024 elements | 809.5 | 236.0 | 3.43× faster |
| Output reuse: degrees | 512 × 3, float64 | 2,418.2 | 704.2 | 3.43× faster |
| linspace: dtype=int64 | 512 samples | 7,138.1 | 2,073.6 | 3.44× faster |
| Output reuse: stack | 8 × 3, float64 | 2,283.6 | 662.8 | 3.45× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,595.0 | 1,043.0 | 3.45× faster |
| Array method: sum | 1,024 elements | 775.0 | 224.5 | 3.45× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 1,930.0 | 559.0 | 3.45× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 4,890.5 | 1,414.5 | 3.46× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,941.5 | 1,428.0 | 3.46× faster |
| where(condition): 2d | 512 × 2 | 5,483.2 | 1,575.5 | 3.48× faster |
| rollaxis | 1 × 3 | 610.0 | 175.2 | 3.48× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,805.0 | 1,380.0 | 3.48× faster |
| linspace: dtype=float64 | 512 samples | 5,681.2 | 1,631.2 | 3.48× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 6,191.0 | 1,777.0 | 3.48× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 12,898.5 | 3,696.0 | 3.49× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 11,768.0 | 3,370.0 | 3.49× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 18,529.5 | 5,304.5 | 3.49× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 3,560.0 | 1,018.8 | 3.49× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 6,240.0 | 1,785.5 | 3.49× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,218.0 | 348.5 | 3.49× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 3,674.1 | 1,049.2 | 3.50× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,647.0 | 1,327.0 | 3.50× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 4,875.0 | 1,392.0 | 3.50× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,644.0 | 1,040.5 | 3.50× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 6,435.5 | 1,836.0 | 3.51× faster |
| rollaxis | 16 × 64 | 611.3 | 174.1 | 3.51× faster |
| integer operator.positive | 1,024 elements, int64 | 644.4 | 183.2 | 3.52× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,172.0 | 1,184.5 | 3.52× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 3,581.0 | 1,016.5 | 3.52× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 11,852.5 | 3,361.0 | 3.53× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 12,028.5 | 3,410.5 | 3.53× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,184.5 | 1,186.0 | 3.53× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,680.5 | 1,325.5 | 3.53× faster |
| isposinf | 1,024 elements | 2,181.9 | 616.9 | 3.54× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 19,605.5 | 5,538.5 | 3.54× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 20,993.5 | 5,930.5 | 3.54× faster |
| ones like | 1,024 elements | 1,470.1 | 415.1 | 3.54× faster |
| Output reuse: argmax | 8 × 3, float64 | 939.7 | 265.2 | 3.54× faster |
| Output reuse: sum | 512 × 3, float64 | 9,097.5 | 2,564.1 | 3.55× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 1,123.5 | 316.0 | 3.56× faster |
| cross | 1,024 × 3 | 22,767.8 | 6,402.4 | 3.56× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 13,014.5 | 3,657.5 | 3.56× faster |
| Output reuse: maximum | 8 × 3, float64 | 658.3 | 184.9 | 3.56× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 21,469.5 | 6,027.5 | 3.56× faster |
| logical or | 1,024 elements | 1,589.4 | 445.8 | 3.57× faster |
| int64 | scalar 1,024 | 290.6 | 81.5 | 3.57× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 19,864.5 | 5,568.5 | 3.57× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,743.5 | 1,329.0 | 3.57× faster |
| int64 | scalar 3 | 290.9 | 81.4 | 3.57× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,706.0 | 1,595.5 | 3.58× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,423.5 | 398.0 | 3.58× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 11,779.5 | 3,293.0 | 3.58× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,654.5 | 1,299.0 | 3.58× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 11,887.5 | 3,311.0 | 3.59× faster |
| full like | 1,024 elements | 1,228.7 | 341.5 | 3.60× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 12,860.0 | 3,569.5 | 3.60× faster |
| sin | 1,024 elements | 6,777.6 | 1,879.4 | 3.61× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,714.0 | 1,305.0 | 3.61× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,611.0 | 1,552.5 | 3.61× faster |
| Output reuse: copysign | 8 × 3, float64 | 668.7 | 185.0 | 3.61× faster |
| Output reuse: maximum | 512 × 3, float64 | 1,406.1 | 389.0 | 3.61× faster |
| Output reuse: minimum | 512 × 3, float64 | 1,413.7 | 390.8 | 3.62× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 13,046.5 | 3,606.0 | 3.62× faster |
| Output reuse: argmin | 8 × 3, float64 | 932.7 | 257.6 | 3.62× faster |
| intp | scalar 3 | 296.4 | 81.8 | 3.62× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 1,167.4 | 322.0 | 3.63× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,048.5 | 1,392.0 | 3.63× faster |
| linspace: endpoint=False | 512 samples | 4,623.5 | 1,274.8 | 3.63× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,585.5 | 1,263.5 | 3.63× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 3,612.4 | 994.2 | 3.63× faster |
| Output reuse: cos | 512 × 3, float64 | 10,674.7 | 2,934.8 | 3.64× faster |
| hstack | 1,024 elements | 1,957.4 | 538.0 | 3.64× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 27,701.0 | 7,611.5 | 3.64× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 21,944.5 | 6,022.5 | 3.64× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,630.5 | 1,270.0 | 3.65× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,611.0 | 1,264.0 | 3.65× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,727.5 | 1,570.0 | 3.65× faster |
| Array protocol: iter | 1,024 int64 elements | 28,479.9 | 7,787.4 | 3.66× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,654.0 | 1,544.5 | 3.66× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,634.5 | 1,266.0 | 3.66× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,570.5 | 1,248.5 | 3.66× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 6,251.5 | 1,707.0 | 3.66× faster |
| intp | scalar 1,024 | 296.4 | 80.9 | 3.66× faster |
| Arguments: index tuple | 8 × 3, float64 | 1,636.8 | 446.5 | 3.67× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,555.5 | 1,241.0 | 3.67× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,590.5 | 1,249.5 | 3.67× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,738.0 | 1,289.5 | 3.67× faster |
| vector norm: ord=0, axis=0 | 512 elements | 3,363.8 | 914.6 | 3.68× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 11,159.5 | 3,032.0 | 3.68× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,798.5 | 1,300.5 | 3.69× faster |
| Array method: any | 3 elements | 1,298.7 | 351.7 | 3.69× faster |
| cos | 1,024 elements | 7,548.9 | 2,042.4 | 3.70× faster |
| Output reuse: minimum | 8 × 3, float64 | 682.1 | 184.5 | 3.70× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 1,500.0 | 405.5 | 3.70× faster |
| Output reuse: copysign | 512 × 3, float64 | 1,914.7 | 517.3 | 3.70× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 11,957.0 | 3,229.5 | 3.70× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,036.5 | 1,358.0 | 3.71× faster |
| Arguments: fromiter count | 512 Python integers | 10,285.3 | 2,768.3 | 3.72× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 1,187.5 | 319.3 | 3.72× faster |
| meshgrid | two 32-element vectors | 11,417.5 | 3,062.7 | 3.73× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 1,194.3 | 319.4 | 3.74× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 13,651.0 | 3,643.5 | 3.75× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 11,356.0 | 3,030.0 | 3.75× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 19,851.0 | 5,287.5 | 3.75× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 11,068.5 | 2,944.5 | 3.76× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,982.0 | 1,322.5 | 3.77× faster |
| around | 1,024 elements | 1,363.2 | 361.2 | 3.77× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 21,714.0 | 5,751.5 | 3.78× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,709.5 | 1,247.0 | 3.78× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,642.5 | 1,229.0 | 3.78× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 12,319.5 | 3,261.0 | 3.78× faster |
| argwhere | 1,024 elements | 5,183.2 | 1,371.3 | 3.78× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 3,686.1 | 973.3 | 3.79× faster |
| outer | 1,024 elements | 11,704.8 | 3,089.7 | 3.79× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 11,127.5 | 2,937.0 | 3.79× faster |
| Output reuse: positive | 512 × 3, float64 | 1,013.8 | 267.4 | 3.79× faster |
| stack | 3 elements | 1,888.5 | 497.3 | 3.80× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 5,017.5 | 1,319.0 | 3.80× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 13,615.5 | 3,574.5 | 3.81× faster |
| ravel multi index | 3 elements | 1,009.3 | 264.6 | 3.81× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,732.0 | 1,240.0 | 3.82× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 2,250.6 | 589.0 | 3.82× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 14,052.0 | 3,674.5 | 3.82× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 19,272.0 | 5,039.0 | 3.82× faster |
| expand dims | 1,024 elements | 1,286.9 | 335.8 | 3.83× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 5,183.0 | 1,351.0 | 3.84× faster |
| Output reuse: not equal | 8 × 3, float64 | 653.1 | 170.0 | 3.84× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 11,267.0 | 2,931.5 | 3.84× faster |
| Output reuse: greater equal | 8 × 3, float64 | 643.1 | 167.1 | 3.85× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 3,349.7 | 869.0 | 3.85× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,756.0 | 1,233.5 | 3.86× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 1,995.6 | 517.2 | 3.86× faster |
| linalg.norm | 1,024 elements | 1,220.5 | 316.1 | 3.86× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,281.0 | 331.5 | 3.86× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,589.5 | 1,446.0 | 3.87× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 13,755.0 | 3,552.5 | 3.87× faster |
| linspace: retstep=True | 512 samples | 5,264.5 | 1,352.7 | 3.89× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 12,352.5 | 3,171.5 | 3.89× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,669.5 | 1,711.5 | 3.90× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,227.0 | 1,084.0 | 3.90× faster |
| Output reuse: less | 8 × 3, float64 | 650.1 | 166.4 | 3.91× faster |
| fromiter | 1,024 elements | 20,043.4 | 5,127.7 | 3.91× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,353.0 | 346.0 | 3.91× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 11,328.0 | 2,891.0 | 3.92× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 833.9 | 212.8 | 3.92× faster |
| 2D vector addition | indexed row, tuple as right operand | 858.4 | 219.0 | 3.92× faster |
| Output reuse: tan | 512 × 3, float64 | 11,168.3 | 2,848.9 | 3.92× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,983.5 | 1,526.0 | 3.92× faster |
| full | 3 elements | 763.6 | 194.7 | 3.92× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 12,105.5 | 3,086.5 | 3.92× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,871.5 | 1,493.5 | 3.93× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 2,490.5 | 633.3 | 3.93× faster |
| Output reuse: equal | 8 × 3, float64 | 660.7 | 168.0 | 3.93× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,937.0 | 999.5 | 3.94× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 5,555.5 | 1,407.0 | 3.95× faster |
| Arguments: index tuple | 512 × 3, float64 | 1,663.7 | 421.2 | 3.95× faster |
| Output reuse: less equal | 8 × 3, float64 | 669.6 | 169.5 | 3.95× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 5,601.0 | 1,417.5 | 3.95× faster |
| 2D vector addition | indexed row, tuple as left operand | 857.7 | 216.7 | 3.96× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,526.0 | 1,138.5 | 3.98× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,321.0 | 332.0 | 3.98× faster |
| broadcast shapes | 3 elements | 1,095.8 | 275.1 | 3.98× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 5,116.0 | 1,284.0 | 3.98× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,191.5 | 1,050.0 | 3.99× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 862.1 | 215.9 | 3.99× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,010.0 | 1,003.5 | 4.00× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,746.0 | 937.0 | 4.00× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 859.2 | 214.9 | 4.00× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,357.5 | 339.5 | 4.00× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 860.7 | 214.8 | 4.01× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 857.5 | 214.0 | 4.01× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 866.2 | 215.8 | 4.01× faster |
| fabs | 1,024 elements | 1,759.8 | 438.1 | 4.02× faster |
| 3D vector addition | indexed row, tuple as right operand | 888.0 | 220.8 | 4.02× faster |
| expand dims | 3 elements | 1,293.2 | 321.5 | 4.02× faster |
| amin | 1,024 elements | 1,505.0 | 373.3 | 4.03× faster |
| broadcast shapes | 1,024 elements | 1,111.0 | 275.1 | 4.04× faster |
| Output reuse: logical not | 512 × 3, float64 | 1,501.5 | 370.5 | 4.05× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,483.0 | 611.5 | 4.06× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 842.6 | 207.5 | 4.06× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 863.8 | 212.6 | 4.06× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 856.3 | 210.7 | 4.06× faster |
| Output reuse: greater | 8 × 3, float64 | 683.5 | 168.0 | 4.07× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 3,204.0 | 787.5 | 4.07× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,654.0 | 1,388.0 | 4.07× faster |
| Array protocol: iter | 3 int64 elements | 570.7 | 140.0 | 4.08× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,187.0 | 1,026.5 | 4.08× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 2,305.0 | 565.0 | 4.08× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 5,144.0 | 1,259.5 | 4.08× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 7,635.5 | 1,869.0 | 4.09× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 13,003.0 | 3,180.5 | 4.09× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 5,166.0 | 1,263.5 | 4.09× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,596.5 | 1,609.5 | 4.10× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 19,620.0 | 4,785.0 | 4.10× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 2,404.0 | 586.0 | 4.10× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 21,283.0 | 5,187.5 | 4.10× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 4,178.0 | 1,016.0 | 4.11× faster |
| positive | 1,024 elements | 805.6 | 195.8 | 4.11× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 889.0 | 215.8 | 4.12× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 21,860.0 | 5,304.0 | 4.12× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 896.3 | 217.4 | 4.12× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,393.5 | 580.5 | 4.12× faster |
| Arguments: searchsorted right | 8 elements | 973.7 | 236.1 | 4.12× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,410.0 | 341.5 | 4.13× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,283.5 | 1,036.5 | 4.13× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 5,146.5 | 1,245.0 | 4.13× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 13,061.5 | 3,153.0 | 4.14× faster |
| 3D vector addition | indexed row, tuple as left operand | 906.0 | 218.6 | 4.14× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 4,210.0 | 1,015.5 | 4.15× faster |
| tan | 1,024 elements | 8,115.0 | 1,956.4 | 4.15× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,561.5 | 616.5 | 4.15× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 4,190.0 | 1,008.0 | 4.16× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 13,384.0 | 3,219.5 | 4.16× faster |
| Arguments: stack axis | 512 × 3, float64 | 5,446.0 | 1,309.6 | 4.16× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 21,660.0 | 5,208.0 | 4.16× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,599.0 | 624.5 | 4.16× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 13,135.5 | 3,156.0 | 4.16× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,380.0 | 331.5 | 4.16× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,420.5 | 580.5 | 4.17× faster |
| amax | 1,024 elements | 1,481.5 | 355.2 | 4.17× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 6,690.0 | 1,603.5 | 4.17× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,124.5 | 1,226.0 | 4.18× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,488.5 | 356.0 | 4.18× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,570.5 | 614.5 | 4.18× faster |
| determinant | 32 × 32 | 9,738.8 | 2,326.1 | 4.19× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 21,608.0 | 5,159.5 | 4.19× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,197.0 | 1,240.5 | 4.19× faster |
| linalg.det | 32 × 32 | 9,765.5 | 2,328.1 | 4.19× faster |
| Output reuse: cumprod | 512 × 3, float64 | 8,672.4 | 2,065.6 | 4.20× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,595.0 | 618.0 | 4.20× faster |
| unique: return index | 512 elements | 14,747.8 | 3,507.8 | 4.20× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,732.0 | 411.5 | 4.21× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,218.0 | 1,239.5 | 4.21× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,198.5 | 1,233.5 | 4.21× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,589.0 | 614.0 | 4.22× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 882.5 | 208.9 | 4.22× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 22,638.0 | 5,357.0 | 4.23× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,545.0 | 601.5 | 4.23× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,403.0 | 331.5 | 4.23× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 7,331.0 | 1,729.5 | 4.24× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 2,518.0 | 593.5 | 4.24× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,644.5 | 623.0 | 4.24× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 8,461.0 | 1,993.0 | 4.25× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 21,883.5 | 5,150.0 | 4.25× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,266.5 | 298.0 | 4.25× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,199.0 | 1,223.0 | 4.25× faster |
| Output reuse: take | 512 × 3, float64 | 3,507.1 | 823.0 | 4.26× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,506.0 | 588.0 | 4.26× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,519.0 | 591.0 | 4.26× faster |
| round | 1,024 elements | 1,367.3 | 320.7 | 4.26× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 21,967.5 | 5,146.5 | 4.27× faster |
| Arguments: full like shape | 8 × 3, float64 | 1,209.6 | 283.3 | 4.27× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 21,860.0 | 5,109.0 | 4.28× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 8,453.0 | 1,975.5 | 4.28× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 4,445.0 | 1,038.0 | 4.28× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 8,354.0 | 1,949.5 | 4.29× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 2,715.5 | 633.4 | 4.29× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,292.0 | 533.5 | 4.30× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 8,303.0 | 1,931.0 | 4.30× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 1,212.2 | 281.7 | 4.30× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,365.0 | 549.5 | 4.30× faster |
| Arguments: ones like shape | 8 × 3, float64 | 1,205.1 | 279.7 | 4.31× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 5,274.5 | 1,223.5 | 4.31× faster |
| clip | 1,024 elements | 2,414.2 | 559.5 | 4.31× faster |
| repeat | 3 elements | 848.6 | 196.6 | 4.32× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,486.5 | 576.0 | 4.32× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,181.5 | 503.5 | 4.33× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,364.0 | 545.5 | 4.33× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,688.0 | 619.5 | 4.34× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,639.0 | 608.0 | 4.34× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,470.0 | 569.0 | 4.34× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,259.5 | 1,211.5 | 4.34× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,421.5 | 557.5 | 4.34× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,247.5 | 286.5 | 4.35× faster |
| identity | 2 × 2 | 1,559.4 | 358.1 | 4.35× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 2,994.0 | 687.5 | 4.35× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,490.5 | 571.5 | 4.36× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,114.5 | 255.5 | 4.36× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 4,951.0 | 1,134.0 | 4.37× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,496.0 | 571.5 | 4.37× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 782.0 | 179.0 | 4.37× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,456.0 | 562.0 | 4.37× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,511.0 | 574.5 | 4.37× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 910.0 | 208.0 | 4.38× faster |
| Output reuse: right shift | 8 × 3, int64 | 742.6 | 169.7 | 4.38× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 21,205.5 | 4,845.0 | 4.38× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 5,568.0 | 1,272.0 | 4.38× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,500.0 | 571.0 | 4.38× faster |
| broadcast to | 3 elements | 2,016.5 | 460.0 | 4.38× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,604.0 | 593.5 | 4.39× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 929.0 | 211.5 | 4.39× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,531.0 | 576.0 | 4.39× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,241.5 | 510.0 | 4.40× faster |
| take | 1,024 elements | 2,843.8 | 647.0 | 4.40× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,454.0 | 330.5 | 4.40× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,508.0 | 570.0 | 4.40× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 21,371.0 | 4,857.0 | 4.40× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 9,635.5 | 2,187.8 | 4.40× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,949.0 | 896.0 | 4.41× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 5,437.0 | 1,233.5 | 4.41× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 3,317.5 | 751.8 | 4.41× faster |
| Output reuse: cumsum | 512 × 3, float64 | 8,559.8 | 1,939.3 | 4.41× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,144.0 | 259.0 | 4.42× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 5,515.1 | 1,247.3 | 4.42× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 20,795.0 | 4,703.0 | 4.42× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 21,011.5 | 4,742.0 | 4.43× faster |
| broadcast to | 1,024 elements | 2,037.4 | 459.8 | 4.43× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 958.5 | 216.0 | 4.44× faster |
| identity | 32 × 32 | 2,011.1 | 452.8 | 4.44× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,425.0 | 320.5 | 4.45× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,322.5 | 521.5 | 4.45× faster |
| integer power | 1,024 elements, int64 | 2,352.9 | 528.2 | 4.45× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,560.5 | 574.5 | 4.46× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,281.5 | 287.5 | 4.46× faster |
| integer pow | 1,024 elements, int64 | 2,352.2 | 527.4 | 4.46× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 6,250.0 | 1,401.0 | 4.46× faster |
| full like | 3 elements | 951.7 | 213.0 | 4.47× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 9,699.5 | 2,170.3 | 4.47× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 740.4 | 165.3 | 4.48× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 21,128.5 | 4,715.0 | 4.48× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 3,480.4 | 776.4 | 4.48× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 4,320.0 | 962.5 | 4.49× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,448.5 | 322.5 | 4.49× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,930.0 | 874.5 | 4.49× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 2,635.0 | 586.0 | 4.50× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,509.0 | 335.5 | 4.50× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 4,327.0 | 961.5 | 4.50× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 21,309.5 | 4,729.0 | 4.51× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 2,865.8 | 635.0 | 4.51× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,776.0 | 615.0 | 4.51× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,156.5 | 256.0 | 4.52× faster |
| in-place bitwise and | 1,024 elements | 1,130.0 | 250.0 | 4.52× faster |
| 2D vector addition | existing row, tuple as right operand | 670.0 | 148.2 | 4.52× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,437.0 | 317.5 | 4.53× faster |
| interp | 1,024 elements | 7,372.2 | 1,628.5 | 4.53× faster |
| in-place bitwise xor | 1,024 elements | 1,134.5 | 250.5 | 4.53× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,717.0 | 1,040.5 | 4.53× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,147.5 | 253.0 | 4.54× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 5,347.0 | 1,178.5 | 4.54× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,427.0 | 314.5 | 4.54× faster |
| Output reuse: left shift | 8 × 3, int64 | 746.3 | 164.1 | 4.55× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,347.5 | 516.0 | 4.55× faster |
| Output reuse: mean | 512 × 3, float64 | 11,695.0 | 2,568.9 | 4.55× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,662.5 | 1,239.0 | 4.57× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 21,755.5 | 4,754.5 | 4.58× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 874.5 | 191.0 | 4.58× faster |
| Output reuse: std | 512 × 3, float64 | 29,986.3 | 6,545.7 | 4.58× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,375.0 | 518.0 | 4.58× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,471.0 | 320.5 | 4.59× faster |
| integer operator.power | 1,024 elements, int64 | 2,403.6 | 523.4 | 4.59× faster |
| where | 3 elements | 820.4 | 178.6 | 4.59× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 26,941.5 | 5,862.5 | 4.60× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,003.0 | 871.0 | 4.60× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,471.0 | 320.0 | 4.60× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,808.5 | 1,263.5 | 4.60× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,495.5 | 542.5 | 4.60× faster |
| Output reuse: var | 512 × 3, float64 | 28,968.5 | 6,295.9 | 4.60× faster |
| bincount | 1,024 elements | 1,285.7 | 279.1 | 4.61× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 5,605.5 | 1,216.5 | 4.61× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,818.5 | 1,045.0 | 4.61× faster |
| in-place bitwise or | 1,024 elements | 1,166.5 | 252.5 | 4.62× faster |
| 2D vector addition | existing row, tuple as left operand | 671.4 | 145.2 | 4.62× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 2,303.0 | 498.0 | 4.62× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,670.5 | 577.0 | 4.63× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,547.5 | 550.0 | 4.63× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 759.7 | 164.0 | 4.63× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,458.0 | 314.5 | 4.64× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,585.0 | 557.0 | 4.64× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,442.5 | 526.0 | 4.64× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 22,253.5 | 4,792.0 | 4.64× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 670.5 | 144.3 | 4.65× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 27,440.0 | 5,899.0 | 4.65× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,167.0 | 250.5 | 4.66× faster |
| Output reuse: remainder | 512 × 3, float64 | 12,111.7 | 2,599.1 | 4.66× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,531.5 | 543.0 | 4.66× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 5,284.0 | 1,133.0 | 4.66× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,297.0 | 492.5 | 4.66× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 6,030.5 | 1,293.0 | 4.66× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 1,187.0 | 254.5 | 4.66× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,560.5 | 548.5 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,355.5 | 504.5 | 4.67× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,540.5 | 544.0 | 4.67× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,672.0 | 572.0 | 4.67× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 669.7 | 143.3 | 4.67× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,556.0 | 546.0 | 4.68× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 889.5 | 190.0 | 4.68× faster |
| Output reuse: argmin | 512 × 3, float64 | 4,054.8 | 865.8 | 4.68× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 760.6 | 162.2 | 4.69× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,657.0 | 566.5 | 4.69× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,147.5 | 244.5 | 4.69× faster |
| 3D vector addition | existing row, tuple as right operand | 703.0 | 149.7 | 4.70× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 5,536.5 | 1,178.5 | 4.70× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 3,388.8 | 721.0 | 4.70× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,173.0 | 249.5 | 4.70× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 2,422.0 | 514.5 | 4.71× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,147.5 | 243.5 | 4.71× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,831.5 | 812.5 | 4.72× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,947.4 | 412.4 | 4.72× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 8,191.5 | 1,734.5 | 4.72× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,564.5 | 543.0 | 4.72× faster |
| vecdot | 3 elements | 719.4 | 152.3 | 4.72× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,446.0 | 517.5 | 4.73× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 5,594.5 | 1,183.5 | 4.73× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 894.0 | 189.0 | 4.73× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,952.1 | 412.5 | 4.73× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,195.0 | 252.5 | 4.73× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,471.5 | 522.0 | 4.73× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,476.5 | 523.0 | 4.74× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,203.5 | 254.0 | 4.74× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 13,186.1 | 2,781.4 | 4.74× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,437.0 | 514.0 | 4.74× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 674.0 | 142.1 | 4.74× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,671.0 | 563.0 | 4.74× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 7,942.5 | 1,674.0 | 4.74× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,447.0 | 515.5 | 4.75× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 26,158.5 | 5,510.5 | 4.75× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,510.0 | 528.0 | 4.75× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 5,860.5 | 1,232.5 | 4.75× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 5,349.0 | 1,124.5 | 4.76× faster |
| Arguments: std correction | 512 × 3, float64 | 30,109.2 | 6,329.1 | 4.76× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,523.5 | 530.0 | 4.76× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,917.0 | 822.0 | 4.77× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,325.0 | 278.0 | 4.77× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,526.0 | 529.0 | 4.78× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,620.5 | 548.5 | 4.78× faster |
| Array method: any | 1,024 elements | 1,651.3 | 345.5 | 4.78× faster |
| Arguments: var dtype | 512 × 3, float64 | 28,750.2 | 6,013.7 | 4.78× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 10,062.2 | 2,103.8 | 4.78× faster |
| flatnonzero | 1,024 elements | 3,400.8 | 710.1 | 4.79× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 26,340.0 | 5,498.0 | 4.79× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,613.5 | 545.0 | 4.80× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,345.0 | 489.0 | 4.80× faster |
| 3D vector addition | existing row, tuple as left operand | 704.9 | 146.6 | 4.81× faster |
| Arguments: std dtype | 512 × 3, float64 | 30,351.9 | 6,306.6 | 4.81× faster |
| Arguments: var ddof | 512 × 3, float64 | 29,351.3 | 6,093.0 | 4.82× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 1,168.5 | 242.5 | 4.82× faster |
| prod | 1,024 elements | 2,384.4 | 494.8 | 4.82× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 5,636.5 | 1,169.5 | 4.82× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 977.9 | 202.9 | 4.82× faster |
| Arguments: std ddof | 512 × 3, float64 | 30,460.1 | 6,318.3 | 4.82× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 1,159.5 | 240.5 | 4.82× faster |
| Arguments: var correction | 512 × 3, float64 | 29,242.1 | 6,061.2 | 4.82× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 1,163.0 | 241.0 | 4.83× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,623.5 | 542.0 | 4.84× faster |
| count nonzero | 1,024 elements | 790.2 | 163.2 | 4.84× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 704.6 | 145.4 | 4.85× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 5,867.0 | 1,210.5 | 4.85× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,581.5 | 532.5 | 4.85× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,572.5 | 530.5 | 4.85× faster |
| ravel multi index | 1,024 elements | 6,149.3 | 1,268.1 | 4.85× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,417.5 | 498.5 | 4.85× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 3,424.7 | 705.1 | 4.86× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,467.5 | 508.0 | 4.86× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,624.0 | 539.0 | 4.87× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 703.7 | 144.5 | 4.87× faster |
| repeat | 1,024 elements | 2,863.0 | 587.4 | 4.87× faster |
| 2D vector subtraction | existing row, tuple as left operand | 695.4 | 142.5 | 4.88× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 5,379.0 | 1,101.5 | 4.88× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,301.5 | 266.5 | 4.88× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,697.5 | 551.5 | 4.89× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 705.8 | 144.2 | 4.89× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 4,589.0 | 937.0 | 4.90× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 2,613.0 | 532.5 | 4.91× faster |
| matmul | 3 elements | 801.4 | 162.8 | 4.92× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,558.5 | 519.0 | 4.93× faster |
| Output reuse: stack | 512 × 3, float64 | 7,090.9 | 1,437.8 | 4.93× faster |
| 2D vector subtraction | existing row, tuple as right operand | 691.0 | 140.1 | 4.93× faster |
| 3D vector subtraction | existing row, tuple as right operand | 698.9 | 141.4 | 4.94× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 1,145.5 | 231.0 | 4.96× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,407.0 | 485.0 | 4.96× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,693.0 | 542.0 | 4.97× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,727.0 | 548.5 | 4.97× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 5,459.0 | 1,097.0 | 4.98× faster |
| Output reuse: logical xor | 512 × 3, float64 | 2,057.9 | 412.9 | 4.98× faster |
| Arguments: array split axis | 512 × 3, float64 | 5,362.8 | 1,075.7 | 4.99× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,630.5 | 526.5 | 5.00× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 5,116.5 | 1,023.0 | 5.00× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 6,487.5 | 1,297.0 | 5.00× faster |
| Arguments: diff order axis | 8 × 3, float64 | 4,043.7 | 807.9 | 5.01× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,713.5 | 542.0 | 5.01× faster |
| Arguments: array split axis | 8 × 3, float64 | 5,332.6 | 1,064.1 | 5.01× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,577.0 | 514.0 | 5.01× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,599.0 | 518.0 | 5.02× faster |
| nonzero | 1,024 elements | 2,890.7 | 575.6 | 5.02× faster |
| 3D vector subtraction | existing row, tuple as left operand | 723.3 | 143.9 | 5.03× faster |
| interp.unordered | 1,024 elements | 61,788.2 | 12,286.0 | 5.03× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,625.5 | 521.5 | 5.03× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 5,461.5 | 1,084.5 | 5.04× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,611.5 | 518.5 | 5.04× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,621.0 | 520.0 | 5.04× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,580.5 | 511.5 | 5.04× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 18,396.7 | 3,641.2 | 5.05× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,750.5 | 937.5 | 5.07× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,707.0 | 532.5 | 5.08× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 5,344.0 | 1,050.5 | 5.09× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 693.4 | 136.2 | 5.09× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,741.5 | 537.5 | 5.10× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,735.5 | 535.5 | 5.11× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,468.5 | 483.0 | 5.11× faster |
| array | 1,024 elements | 30,123.2 | 5,884.9 | 5.12× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,729.0 | 923.0 | 5.12× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,871.5 | 950.5 | 5.13× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,840.4 | 554.0 | 5.13× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,360.5 | 459.5 | 5.14× faster |
| Array protocol: repr | 1,024 int64 elements | 29,936.6 | 5,825.7 | 5.14× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 2,360.5 | 458.5 | 5.15× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 5,325.0 | 1,034.0 | 5.15× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 5,172.5 | 1,004.0 | 5.15× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,834.0 | 937.5 | 5.16× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,637.5 | 511.5 | 5.16× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 4,837.0 | 937.0 | 5.16× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,501.5 | 484.5 | 5.16× faster |
| meshgrid | two 3-element vectors | 10,429.3 | 2,019.6 | 5.16× faster |
| Arguments: prod dtype | 8 × 3, float64 | 2,200.3 | 426.0 | 5.17× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 6,862.0 | 1,324.0 | 5.18× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,501.0 | 482.5 | 5.18× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,811.0 | 541.0 | 5.20× faster |
| Array method: mean | 1,024 elements | 2,238.2 | 430.7 | 5.20× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 41,233.5 | 7,933.0 | 5.20× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,513.5 | 483.5 | 5.20× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,013.5 | 1,156.5 | 5.20× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,009.0 | 962.5 | 5.20× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 714.6 | 137.3 | 5.20× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 5,620.0 | 1,077.0 | 5.22× faster |
| Array method: sum | 3 elements | 541.2 | 103.4 | 5.23× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,981.0 | 1,139.5 | 5.25× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 5,987.5 | 1,140.0 | 5.25× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,440.5 | 464.5 | 5.25× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 4,309.5 | 820.0 | 5.26× faster |
| array split | 1,024 elements | 6,173.1 | 1,173.7 | 5.26× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 9,069.0 | 1,723.0 | 5.26× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,611.0 | 496.0 | 5.26× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,683.5 | 509.0 | 5.27× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 4,919.5 | 933.0 | 5.27× faster |
| split | 1,024 elements | 6,670.1 | 1,264.0 | 5.28× faster |
| Arguments: index memoryview | 512 × 3, float64 | 7,450.4 | 1,407.7 | 5.29× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 4,361.0 | 820.5 | 5.32× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,669.0 | 502.0 | 5.32× faster |
| arctan2 | 1,024 elements | 16,644.8 | 3,128.2 | 5.32× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,054.5 | 949.5 | 5.32× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 9,014.5 | 1,693.0 | 5.32× faster |
| sinh | 1,024 elements | 13,881.9 | 2,597.8 | 5.34× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,467.5 | 274.0 | 5.36× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,600.0 | 484.5 | 5.37× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,476.5 | 461.0 | 5.37× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,532.5 | 471.0 | 5.38× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,928.0 | 1,101.0 | 5.38× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,608.5 | 484.0 | 5.39× faster |
| searchsorted | 3 elements | 883.4 | 163.9 | 5.39× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,617.5 | 485.5 | 5.39× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,776.5 | 885.0 | 5.40× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,516.0 | 466.0 | 5.40× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,551.5 | 472.5 | 5.40× faster |
| integer operator.matmul | 3 elements, int64 | 769.8 | 142.5 | 5.40× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,471.0 | 457.0 | 5.41× faster |
| array split | 3 elements | 5,344.5 | 985.9 | 5.42× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,786.5 | 879.0 | 5.45× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,573.0 | 472.5 | 5.45× faster |
| zeros like: dtype=bool | 8 elements | 1,090.4 | 200.1 | 5.45× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,756.5 | 872.0 | 5.45× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,452.5 | 449.5 | 5.46× faster |
| split | 3 elements | 5,817.2 | 1,064.7 | 5.46× faster |
| sum function: out | 8 × 4 × 3, float64 | 2,733.6 | 496.5 | 5.51× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,725.5 | 495.0 | 5.51× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,529.0 | 458.0 | 5.52× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,580.0 | 467.0 | 5.52× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,468.5 | 446.5 | 5.53× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,738.0 | 855.0 | 5.54× faster |
| around | 3 elements | 963.8 | 173.3 | 5.56× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 1,345.3 | 241.6 | 5.57× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,514.5 | 451.0 | 5.58× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 4,121.3 | 739.0 | 5.58× faster |
| argsort | 3 elements, non-monotonic | 1,142.8 | 204.3 | 5.59× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 5,208.5 | 930.5 | 5.60× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 5,330.0 | 951.0 | 5.60× faster |
| Arguments: sort descending | 512 × 3, float64 | 11,903.3 | 2,116.9 | 5.62× faster |
| Arguments: prod dtype | 512 × 3, float64 | 9,459.5 | 1,679.7 | 5.63× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 4,861.0 | 862.5 | 5.64× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,629.5 | 465.0 | 5.65× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 8,842.3 | 1,558.9 | 5.67× faster |
| Output reuse: vecdot | 512 × 3, float64 | 4,851.7 | 850.9 | 5.70× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,548.5 | 446.5 | 5.71× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,476.5 | 433.5 | 5.71× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 5,366.5 | 937.0 | 5.73× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 4,943.5 | 861.0 | 5.74× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 6,766.0 | 1,178.0 | 5.74× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 4,794.5 | 833.5 | 5.75× faster |
| Arguments: interp period | 8 elements | 9,464.6 | 1,641.0 | 5.77× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,434.0 | 421.5 | 5.77× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 6,760.0 | 1,170.5 | 5.78× faster |
| outer | 3 elements | 1,979.6 | 342.7 | 5.78× faster |
| zeros like: dtype=float | 8 elements | 1,077.5 | 186.5 | 5.78× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,486.5 | 429.5 | 5.79× faster |
| Output reuse: sinh | 512 × 3, float64 | 21,073.9 | 3,628.6 | 5.81× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,454.0 | 422.0 | 5.82× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,405.5 | 413.5 | 5.82× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 4,873.5 | 836.0 | 5.83× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,584.5 | 443.0 | 5.83× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 4,835.5 | 828.0 | 5.84× faster |
| argmin | 3 elements | 925.1 | 158.3 | 5.84× faster |
| zeros like: dtype=int | 8 elements | 1,092.9 | 186.8 | 5.85× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,589.0 | 442.5 | 5.85× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,514.0 | 429.5 | 5.85× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,513.5 | 428.0 | 5.87× faster |
| operator.matmul | 3 elements | 772.1 | 131.1 | 5.89× faster |
| Output reuse: round | 8 × 3, float64 | 951.2 | 161.2 | 5.90× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 42,655.0 | 7,228.0 | 5.90× faster |
| Output reuse: fabs | 512 × 3, float64 | 2,425.4 | 410.8 | 5.90× faster |
| Output reuse: hypot | 512 × 3, float64 | 12,556.1 | 2,119.7 | 5.92× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 4,339.5 | 727.0 | 5.97× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 2,912.5 | 487.4 | 5.98× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 5,781.6 | 966.9 | 5.98× faster |
| Output reuse: argmax | 512 × 3, float64 | 4,936.0 | 824.2 | 5.99× faster |
| zeros like: dtype=bool | 512 elements | 1,196.0 | 199.5 | 5.99× faster |
| Array method: all | 3 elements | 1,076.0 | 179.2 | 6.00× faster |
| Array method: mean | 3 elements | 1,818.0 | 302.4 | 6.01× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,540.5 | 422.0 | 6.02× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 3,975.0 | 659.0 | 6.03× faster |
| interp.periodic | 3 elements | 9,132.0 | 1,512.7 | 6.04× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,412.0 | 399.5 | 6.04× faster |
| isclose | 1,024 elements | 17,012.3 | 2,798.3 | 6.08× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,509.0 | 412.5 | 6.08× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 3,333.2 | 548.0 | 6.08× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 6,475.5 | 1,064.0 | 6.09× faster |
| in-place bitwise and | 3 elements | 861.5 | 141.0 | 6.11× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,451.0 | 401.0 | 6.11× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,326.5 | 380.0 | 6.12× faster |
| in-place left shift | 3 elements | 877.0 | 143.0 | 6.13× faster |
| argmax | 3 elements | 935.1 | 152.3 | 6.14× faster |
| in-place mod | 3 elements | 860.5 | 140.0 | 6.15× faster |
| zeros like: dtype=float | 512 elements | 1,365.4 | 221.1 | 6.18× faster |
| in-place right shift | 3 elements | 884.5 | 143.0 | 6.19× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 6,388.5 | 1,027.5 | 6.22× faster |
| inner | 3 elements | 733.8 | 117.4 | 6.25× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 2,698.5 | 431.6 | 6.25× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 8,500.0 | 1,355.0 | 6.27× faster |
| in-place bitwise or | 3 elements | 885.0 | 141.0 | 6.28× faster |
| zeros like: dtype=int | 512 elements | 1,373.6 | 218.2 | 6.30× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,447.5 | 388.5 | 6.30× faster |
| in-place bitwise xor | 3 elements | 897.5 | 142.0 | 6.32× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 8,439.0 | 1,334.0 | 6.33× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 3,879.5 | 610.0 | 6.36× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 8,425.5 | 1,320.0 | 6.38× faster |
| Arguments: clip aliases | 8 × 3, float64 | 2,217.4 | 347.2 | 6.39× faster |
| hstack | 3 elements | 1,221.8 | 191.3 | 6.39× faster |
| 2D vector cross product | pre-existing rows | 446.4 | 69.2 | 6.45× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 3,917.0 | 603.5 | 6.49× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 8,439.5 | 1,298.0 | 6.50× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 2,781.5 | 427.2 | 6.51× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 68,016.1 | 10,430.5 | 6.52× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 2,455.0 | 373.5 | 6.57× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 68,104.8 | 10,360.5 | 6.57× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 2,333.0 | 354.0 | 6.59× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 3,811.0 | 577.5 | 6.60× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 5,190.4 | 784.7 | 6.61× faster |
| sum | 1,024 elements | 1,594.7 | 238.0 | 6.70× faster |
| ptp | 3 elements | 2,017.6 | 301.1 | 6.70× faster |
| nansum | 1,024 elements, finite/NaN | 7,006.5 | 1,041.5 | 6.73× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 7,010.0 | 1,040.5 | 6.74× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 28,013.4 | 4,157.2 | 6.74× faster |
| round | 3 elements | 885.1 | 130.8 | 6.77× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 7,036.5 | 1,038.0 | 6.78× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,476.5 | 363.5 | 6.81× faster |
| Output reuse: nansum | 512 × 3, float64 | 13,130.0 | 1,925.4 | 6.82× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,824.5 | 267.1 | 6.83× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 6,339.2 | 922.8 | 6.87× faster |
| Output reuse: sum | 8 × 3, float64 | 1,866.1 | 271.0 | 6.89× faster |
| remainder | 1,024 elements | 8,069.8 | 1,171.3 | 6.89× faster |
| mod | 1,024 elements | 8,079.4 | 1,170.8 | 6.90× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 11,723.0 | 1,698.5 | 6.90× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 7,681.5 | 1,110.5 | 6.92× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,874.1 | 270.3 | 6.93× faster |
| tile | 1,024 elements | 2,874.1 | 413.8 | 6.95× faster |
| Output reuse: all | 512 × 3, float64 | 8,573.2 | 1,231.6 | 6.96× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,419.4 | 203.5 | 6.97× faster |
| linspace | 1,024 elements | 5,433.0 | 778.7 | 6.98× faster |
| Output reuse: ptp | 512 × 3, float64 | 36,833.2 | 5,276.3 | 6.98× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 7,716.5 | 1,101.0 | 7.01× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 17,627.5 | 2,510.5 | 7.02× faster |
| cumsum | 3 elements | 1,293.8 | 182.6 | 7.09× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 4,413.0 | 620.4 | 7.11× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 8,058.5 | 1,132.0 | 7.12× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,920.5 | 408.0 | 7.16× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 61,550.9 | 8,579.9 | 7.17× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 9,128.3 | 1,262.7 | 7.23× faster |
| ones like | 3 elements | 1,170.1 | 160.8 | 7.28× faster |
| zeros like | 1,024 elements | 1,298.8 | 177.8 | 7.30× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 2,489.5 | 340.5 | 7.31× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,934.5 | 399.5 | 7.35× faster |
| unique: return index, return counts, return inverse | 512 elements | 32,737.5 | 4,450.8 | 7.36× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 63,093.6 | 8,543.6 | 7.38× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,442.0 | 329.5 | 7.41× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,542.5 | 342.5 | 7.42× faster |
| random.uniform | 3 elements | 1,620.2 | 218.0 | 7.43× faster |
| Arguments: unique options | 512 elements | 32,071.1 | 4,298.5 | 7.46× faster |
| diagflat | 32 elements | 4,221.9 | 565.7 | 7.46× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,578.0 | 344.5 | 7.48× faster |
| 3D vector dot product | pre-existing rows | 521.4 | 69.6 | 7.49× faster |
| 2D vector dot product | pre-existing rows | 522.2 | 69.4 | 7.52× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,838.8 | 243.9 | 7.54× faster |
| Arguments: argsort descending | 512 × 3, float64 | 12,460.9 | 1,650.6 | 7.55× faster |
| dot | 3 elements | 523.2 | 69.3 | 7.55× faster |
| mean method: out | 8 × 4 × 3, float64 | 4,406.8 | 581.1 | 7.58× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 4,511.8 | 594.0 | 7.60× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,586.0 | 340.0 | 7.61× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,426.5 | 318.5 | 7.62× faster |
| indices | 2 × 2 | 2,375.0 | 311.6 | 7.62× faster |
| Output reuse: prod | 8 × 3, float64 | 1,805.9 | 236.6 | 7.63× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,451.0 | 320.5 | 7.65× faster |
| ones | 3 elements | 845.3 | 110.5 | 7.65× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,518.0 | 327.5 | 7.69× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,356.5 | 306.0 | 7.70× faster |
| Output reuse: take | 8 × 3, float64 | 1,538.3 | 199.7 | 7.70× faster |
| Output reuse: logical xor | 8 × 3, float64 | 1,642.4 | 212.8 | 7.72× faster |
| Output reuse: logical and | 8 × 3, float64 | 1,681.3 | 217.4 | 7.73× faster |
| clip | 3 elements | 1,749.4 | 224.1 | 7.81× faster |
| Output reuse: logical and | 512 × 3, float64 | 3,607.5 | 461.8 | 7.81× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,497.0 | 319.5 | 7.82× faster |
| isneginf | 3 elements | 1,209.6 | 153.5 | 7.88× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 3,139.0 | 395.5 | 7.94× faster |
| Output reuse: amin | 8 × 3, float64 | 2,088.9 | 263.1 | 7.94× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 21,793.0 | 2,733.5 | 7.97× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,629.5 | 329.5 | 7.98× faster |
| diagflat | 3 elements | 3,749.7 | 469.7 | 7.98× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,345.5 | 293.0 | 8.01× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 4,490.8 | 557.8 | 8.05× faster |
| prod | 3 elements | 1,269.9 | 156.3 | 8.12× faster |
| Output reuse: nanmin | 512 × 3, float64 | 20,030.5 | 2,462.5 | 8.13× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,372.0 | 291.0 | 8.15× faster |
| Output reuse: amax | 8 × 3, float64 | 2,106.1 | 258.3 | 8.15× faster |
| operator.divmod | 1,024 elements | 10,208.3 | 1,250.7 | 8.16× faster |
| integer divmod | 1,024 elements, int64 | 10,127.0 | 1,238.8 | 8.17× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,943.0 | 360.0 | 8.18× faster |
| Output reuse: all | 8 × 3, float64 | 1,958.1 | 239.2 | 8.19× faster |
| unique: return index | 8 elements | 4,803.9 | 584.6 | 8.22× faster |
| Output reuse: nanmax | 512 × 3, float64 | 20,089.4 | 2,438.8 | 8.24× faster |
| std | 1,024 elements | 11,501.4 | 1,392.5 | 8.26× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 15,567.5 | 1,860.5 | 8.37× faster |
| Output reuse: isneginf | 8 × 3, float64 | 1,233.1 | 146.8 | 8.40× faster |
| mean | 1,024 elements | 2,602.9 | 309.3 | 8.42× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 4,905.4 | 582.4 | 8.42× faster |
| Output reuse: logical or | 8 × 3, float64 | 1,642.5 | 195.0 | 8.42× faster |
| var | 1,024 elements | 11,148.4 | 1,322.1 | 8.43× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,450.9 | 172.0 | 8.44× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,592.0 | 307.0 | 8.44× faster |
| Output reuse: any | 8 × 3, float64 | 1,963.9 | 231.2 | 8.49× faster |
| Output reuse: amax | 512 × 3, float64 | 18,847.2 | 2,206.3 | 8.54× faster |
| sort | 1,024 elements, non-monotonic, repeated | 20,272.7 | 2,371.0 | 8.55× faster |
| zeros like | 3 elements | 996.2 | 116.4 | 8.56× faster |
| linspace: dtype=int64 | 8 samples | 5,729.6 | 668.2 | 8.57× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,443.5 | 284.0 | 8.60× faster |
| unique with inverse indices | 512 elements, int64, reversed | 29,776.5 | 3,454.5 | 8.62× faster |
| Output reuse: amin | 512 × 3, float64 | 18,867.2 | 2,186.1 | 8.63× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,306.5 | 266.5 | 8.65× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 25,360.4 | 2,922.9 | 8.68× faster |
| Arguments: index memoryview | 8 × 3, float64 | 1,649.0 | 189.7 | 8.69× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,594.0 | 298.0 | 8.70× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 15,329.5 | 1,755.5 | 8.73× faster |
| squared length | 3 elements | 564.2 | 64.5 | 8.75× faster |
| 3D vector squared length | pre-existing rows | 567.3 | 64.5 | 8.80× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,992.5 | 339.5 | 8.81× faster |
| Output reuse: prod | 512 × 3, float64 | 8,671.4 | 982.5 | 8.83× faster |
| 2D vector squared length | pre-existing rows | 566.3 | 64.1 | 8.83× faster |
| any | 3 elements | 1,983.7 | 223.5 | 8.88× faster |
| linspace: dtype=float64 | 8 samples | 4,869.8 | 536.9 | 9.07× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,330.5 | 254.0 | 9.18× faster |
| mean function: out | 8 × 4 × 3, float64 | 5,016.0 | 544.4 | 9.21× faster |
| linalg.det | 3 × 3 | 2,417.8 | 261.2 | 9.26× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 20,996.3 | 2,263.9 | 9.27× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 28,240.0 | 3,033.0 | 9.31× faster |
| determinant | 3 × 3 | 2,458.0 | 261.9 | 9.39× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 20,260.8 | 2,156.9 | 9.39× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 5,213.6 | 552.8 | 9.43× faster |
| cumprod | 3 elements | 1,285.2 | 136.2 | 9.44× faster |
| linspace: dtype=bool | 8 samples | 5,305.6 | 558.9 | 9.49× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 20,441.4 | 2,146.6 | 9.52× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,884.8 | 196.7 | 9.58× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 4,998.6 | 518.4 | 9.64× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 27,761.5 | 2,858.0 | 9.71× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 5,817.5 | 592.0 | 9.83× faster |
| linspace: endpoint=False | 8 samples | 3,982.5 | 404.5 | 9.85× faster |
| isposinf | 3 elements | 1,582.5 | 155.3 | 10.19× faster |
| allclose | 1,024 elements | 19,075.8 | 1,870.1 | 10.20× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 1,962.6 | 191.8 | 10.23× faster |
| Arguments: sort descending | 8 × 3, float64 | 2,743.4 | 265.1 | 10.35× faster |
| any | 1,024 elements | 2,325.3 | 221.1 | 10.52× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,579.2 | 149.4 | 10.57× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,841.5 | 173.6 | 10.61× faster |
| linspace: retstep=True | 8 samples | 4,654.2 | 431.5 | 10.79× faster |
| vector norm: ord=3, axis=0 | 8 elements | 3,817.1 | 347.8 | 10.97× faster |
| amax | 3 elements | 1,242.8 | 110.8 | 11.22× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 3,866.5 | 344.4 | 11.23× faster |
| Output reuse: nanmin | 8 × 3, float64 | 3,002.8 | 266.5 | 11.27× faster |
| Output reuse: nanmax | 8 × 3, float64 | 3,037.1 | 269.2 | 11.28× faster |
| sum | 3 elements | 1,292.0 | 114.3 | 11.30× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 2,964.4 | 260.5 | 11.38× faster |
| amin | 3 elements | 1,248.6 | 109.3 | 11.42× faster |
| unravel index | 1,024 elements | 15,538.0 | 1,359.6 | 11.43× faster |
| nansum | 3 elements, finite/NaN | 3,668.6 | 319.4 | 11.49× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 15,266.5 | 1,324.5 | 11.53× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 12,834.5 | 1,103.5 | 11.63× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 12,624.5 | 1,085.0 | 11.64× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 17,638.1 | 1,514.9 | 11.64× faster |
| mean | 3 elements | 2,140.8 | 182.4 | 11.74× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 15,329.5 | 1,303.0 | 11.76× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 6,553.1 | 552.0 | 11.87× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 12,626.0 | 1,053.5 | 11.98× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 12,739.5 | 1,051.0 | 12.12× faster |
| tile | 3 elements | 2,379.1 | 193.7 | 12.28× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 13,662.0 | 1,100.0 | 12.42× faster |
| integer remainder | 1,024 elements, int64 | 8,358.8 | 655.0 | 12.76× faster |
| integer mod | 1,024 elements, int64 | 8,357.1 | 654.4 | 12.77× faster |
| integer operator.remainder | 1,024 elements, int64 | 8,491.6 | 662.0 | 12.83× faster |
| integer floor divide | 1,024 elements, int64 | 8,333.4 | 643.4 | 12.95× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 60,495.1 | 4,648.4 | 13.01× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 13,909.0 | 1,065.5 | 13.05× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 13,580.5 | 1,038.0 | 13.08× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 60,535.6 | 4,620.6 | 13.10× faster |
| roll | 1,024 elements | 6,456.2 | 492.3 | 13.11× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 16,105.7 | 1,226.5 | 13.13× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 13,592.5 | 1,034.5 | 13.14× faster |
| unique: axis=0, return counts | 512 × 2 | 196,807.7 | 14,650.3 | 13.43× faster |
| linalg.norm | 3 elements | 1,081.0 | 79.9 | 13.53× faster |
| operator.floordiv | 1,024 elements | 8,436.4 | 622.6 | 13.55× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 62,287.0 | 4,591.7 | 13.57× faster |
| all | 3 elements | 1,777.7 | 131.0 | 13.57× faster |
| argwhere | 3 elements | 1,971.4 | 144.6 | 13.63× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 64,285.1 | 4,700.3 | 13.68× faster |
| Output reuse: any | 512 × 3, float64 | 7,679.6 | 559.5 | 13.73× faster |
| 3D vector length (norm) | pre-existing rows | 1,093.5 | 79.6 | 13.74× faster |
| unique with inverse indices | 512 elements, float64, reversed | 29,271.5 | 2,128.5 | 13.75× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 26,967.5 | 1,956.5 | 13.78× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 64,460.0 | 4,674.3 | 13.79× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 63,965.7 | 4,636.1 | 13.80× faster |
| 3D vector squared distance | pre-existing rows | 998.5 | 72.3 | 13.81× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 63,882.0 | 4,609.8 | 13.86× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 14,928.0 | 1,076.5 | 13.87× faster |
| squared distance | 3 elements | 994.3 | 71.7 | 13.87× faster |
| random.seed | seed value | 1,377.6 | 99.0 | 13.92× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 62,892.5 | 4,517.3 | 13.92× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 271,736.7 | 19,449.0 | 13.97× faster |
| distance | 3 elements | 1,573.3 | 112.5 | 13.98× faster |
| 2D vector squared distance | pre-existing rows | 993.9 | 70.4 | 14.12× faster |
| 3D vector distance | pre-existing rows | 1,579.6 | 111.7 | 14.14× faster |
| linspace: array endpoints, axis=1 | 512 samples | 22,955.9 | 1,622.3 | 14.15× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 4,947.0 | 348.5 | 14.20× faster |
| unique: axis=0, return index | 512 × 2 | 206,037.4 | 14,487.4 | 14.22× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 15,223.5 | 1,068.5 | 14.25× faster |
| 2D vector length (norm) | pre-existing rows | 1,116.5 | 78.2 | 14.28× faster |
| 2D vector distance | pre-existing rows | 1,591.5 | 110.2 | 14.44× faster |
| Output reuse: logical or | 512 × 3, float64 | 2,873.2 | 197.5 | 14.55× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 65,146.9 | 4,473.0 | 14.56× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 28,818.5 | 1,941.0 | 14.85× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 28,866.0 | 1,936.0 | 14.91× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 12,170.0 | 815.5 | 14.92× faster |
| Output reuse: mean | 8 × 3, float64 | 4,112.3 | 274.6 | 14.98× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 68,812.6 | 4,589.3 | 14.99× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 13,316.3 | 887.2 | 15.01× faster |
| normalize | 3 elements | 1,782.0 | 118.5 | 15.04× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 4,770.0 | 314.5 | 15.17× faster |
| roll | 3 elements | 5,729.3 | 374.5 | 15.30× faster |
| 3D vector normalization | pre-existing rows | 1,820.3 | 118.6 | 15.35× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 231,985.7 | 15,025.6 | 15.44× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 69,499.0 | 4,499.8 | 15.44× faster |
| random.randint | 3 elements | 4,189.3 | 270.0 | 15.52× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 12,120.5 | 778.5 | 15.57× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 11,953.0 | 764.5 | 15.64× faster |
| 2D vector normalization | pre-existing rows | 1,835.9 | 116.7 | 15.73× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 12,115.5 | 770.0 | 15.73× faster |
| vector norm: ord=0, axis=0 | 8 elements | 2,626.2 | 164.8 | 15.94× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 13,154.0 | 821.0 | 16.02× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 3,764.0 | 233.5 | 16.12× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 74,163.9 | 4,593.2 | 16.15× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 4,049.0 | 249.5 | 16.23× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,831.0 | 352.5 | 16.54× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 4,193.5 | 252.5 | 16.61× faster |
| linspace | 3 elements | 4,180.7 | 251.2 | 16.64× faster |
| Output reuse: var | 8 × 3, float64 | 10,014.2 | 597.9 | 16.75× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 3,236.9 | 192.4 | 16.82× faster |
| nanmin | 3 elements, finite/NaN | 2,529.4 | 149.7 | 16.90× faster |
| mean function: out | 512 × 4 × 3, float64 | 61,534.4 | 3,640.2 | 16.90× faster |
| mean method: out | 512 × 4 × 3, float64 | 62,409.4 | 3,679.4 | 16.96× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 12,900.5 | 759.5 | 16.99× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 13,100.0 | 769.0 | 17.04× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 61,891.2 | 3,598.0 | 17.20× faster |
| unique | 1,024 elements | 10,286.6 | 597.5 | 17.22× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 62,568.9 | 3,629.5 | 17.24× faster |
| Output reuse: std | 8 × 3, float64 | 10,472.5 | 605.2 | 17.30× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 13,154.5 | 725.5 | 18.13× faster |
| linspace: array endpoints, axis=1 | 8 samples | 14,862.0 | 817.4 | 18.18× faster |
| Output reuse: nansum | 8 × 3, float64 | 4,762.3 | 259.9 | 18.32× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,774.5 | 306.5 | 18.84× faster |
| unique: return counts | 8 elements | 9,242.8 | 487.4 | 18.96× faster |
| nanmax | 3 elements, finite/NaN | 2,537.8 | 133.4 | 19.02× faster |
| Arguments: unique equal nan | 8 elements | 8,780.4 | 460.9 | 19.05× faster |
| sum function: out | 512 × 4 × 3, float64 | 59,703.0 | 3,060.5 | 19.51× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 11,111.0 | 556.0 | 19.98× faster |
| Arguments: var ddof | 8 × 3, float64 | 10,251.5 | 497.7 | 20.60× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 24,244.5 | 1,173.0 | 20.67× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 11,665.0 | 562.5 | 20.74× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 24,832.5 | 1,188.0 | 20.90× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 11,081.5 | 520.0 | 21.31× faster |
| Arguments: var correction | 8 × 3, float64 | 10,066.2 | 462.8 | 21.75× faster |
| Array protocol: contains | 3 int64 elements | 1,478.4 | 66.9 | 22.10× faster |
| unique: return index, return counts, return inverse | 8 elements | 18,710.1 | 831.2 | 22.51× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 11,781.0 | 515.5 | 22.85× faster |
| Arguments: std ddof | 8 × 3, float64 | 10,974.2 | 473.3 | 23.19× faster |
| Arguments: unique options | 8 elements | 18,942.8 | 770.1 | 24.60× faster |
| Arguments: std correction | 8 × 3, float64 | 10,643.6 | 432.5 | 24.61× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 13,082.0 | 527.0 | 24.82× faster |
| Arguments: var dtype | 8 × 3, float64 | 10,324.8 | 415.2 | 24.87× faster |
| unique with inverse indices | 8 elements, int64, reversed | 13,100.0 | 522.0 | 25.10× faster |
| in-place mod | 1,024 elements | 9,069.0 | 353.5 | 25.65× faster |
| Arguments: std dtype | 8 × 3, float64 | 10,918.2 | 423.0 | 25.81× faster |
| sum method: out | 512 × 4 × 3, float64 | 57,392.1 | 2,151.7 | 26.67× faster |
| isclose | 3 elements | 13,492.0 | 500.1 | 26.98× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 57,589.4 | 2,126.1 | 27.09× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 14,464.5 | 529.5 | 27.32× faster |
| unique with inverse indices | 8 elements, float64, reversed | 14,788.5 | 539.5 | 27.41× faster |
| unique | 3 elements | 7,431.0 | 269.5 | 27.57× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 60,018.1 | 2,077.9 | 28.88× faster |
| allclose | 3 elements | 15,291.2 | 350.7 | 43.60× faster |
| std | 3 elements | 10,025.3 | 208.6 | 48.06× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 42,085.3 | 869.2 | 48.42× faster |
| unique: axis=0, return index | 8 × 2 | 33,028.3 | 656.9 | 50.28× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 51,580.6 | 878.7 | 58.70× faster |
| unique: axis=0, return counts | 8 × 2 | 39,321.7 | 661.2 | 59.47× faster |
| var | 3 elements | 9,373.6 | 154.7 | 60.59× faster |
| 3D vector cross product | pre-existing rows | 15,164.9 | 123.7 | 122.59× faster |
| cross | 3 elements | 15,030.1 | 122.6 | 122.59× faster |
| Array protocol: repr | 3 int64 elements | 20,122.6 | 102.9 | 195.55× faster |
| coplanar | 4 points | 20,815.3 | 66.1 | 314.91× faster |
| coplanar | 1,024 points | 1,092,856.1 | 2,326.3 | 469.78× faster |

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
