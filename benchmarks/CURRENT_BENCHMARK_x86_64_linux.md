# nvarray full benchmark (x86_64, linux)

**2026-12-16 13:53 MST** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1992/1997**
Median nvarray vs NumPy: **3.24× faster** · Average nvarray vs NumPy: **5.44× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| asarray **NumPy wins** | 1,024 elements | 82.3 | 86.7 | 1.05× slower |
| asarray **NumPy wins** | 3 elements | 83.1 | 86.9 | 1.05× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 83.2 | 86.8 | 1.04× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 83.6 | 87.1 | 1.04× slower |
| Array protocol: len **NumPy wins** | 1,024 int64 elements | 47.0 | 47.1 | 1.00× slower |
| Output reuse: power | 512 × 3, float64 | 25,093.8 | 24,787.2 | 1.01× faster |
| Array protocol: len | 3 int64 elements | 48.9 | 46.7 | 1.05× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 22,638.6 | 21,507.8 | 1.05× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 62,180.7 | 58,974.8 | 1.05× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 69,777.1 | 65,981.9 | 1.06× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 140.0 | 130.8 | 1.07× faster |
| Array method: tolist | 1,024 elements | 13,818.2 | 12,801.8 | 1.08× faster |
| Array method: tolist | 3 elements | 125.6 | 116.2 | 1.08× faster |
| divmod | 1,024 elements | 10,155.4 | 9,313.1 | 1.09× faster |
| Array method: tobytes | 1,024 elements | 218.1 | 197.7 | 1.10× faster |
| Array method: transpose | 3 elements | 232.1 | 206.1 | 1.13× faster |
| Arguments: array copy | 512 × 3, float64 | 138.6 | 121.8 | 1.14× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 2,720.5 | 2,383.5 | 1.14× faster |
| Arguments: asarray copy | 512 × 3, float64 | 136.5 | 119.3 | 1.14× faster |
| Arguments: asarray copy | 8 × 3, float64 | 137.0 | 119.2 | 1.15× faster |
| Array protocol: reversed | 3 int64 elements | 284.6 | 247.4 | 1.15× faster |
| Arguments: array copy | 8 × 3, float64 | 139.5 | 121.2 | 1.15× faster |
| Array method: transpose | 1,024 elements | 236.4 | 201.9 | 1.17× faster |
| Array method: reshape | 1,024 elements | 208.0 | 176.1 | 1.18× faster |
| Array method: tolist.rows | 3 × 3 float64 | 174.9 | 148.0 | 1.18× faster |
| Array method: tobytes | 3 elements | 107.0 | 87.9 | 1.22× faster |
| Arguments: tobytes order | 512 × 3, float64 | 945.3 | 760.3 | 1.24× faster |
| Output reuse: sqrt | 512 × 3, float64 | 1,581.7 | 1,268.7 | 1.25× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 3,120.0 | 2,470.2 | 1.26× faster |
| Output reuse: ceil | 512 × 3, float64 | 767.4 | 602.4 | 1.27× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 65,219.9 | 50,941.5 | 1.28× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 58,114.4 | 45,173.1 | 1.29× faster |
| Output reuse: floor | 512 × 3, float64 | 775.8 | 602.9 | 1.29× faster |
| square | 3 elements | 371.1 | 283.4 | 1.31× faster |
| Output reuse: square | 8 × 3, float64 | 385.5 | 292.9 | 1.32× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 12,606.5 | 9,577.8 | 1.32× faster |
| vector norm: ord=3, axis=0 | 512 elements | 12,574.3 | 9,479.2 | 1.33× faster |
| Arguments: astype copy | 512 × 3, float64 | 156.2 | 117.1 | 1.33× faster |
| Arguments: astype copy | 8 × 3, float64 | 156.4 | 116.9 | 1.34× faster |
| Array method: reshape | 3 elements | 207.7 | 154.8 | 1.34× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,589.5 | 1,181.0 | 1.35× faster |
| sqrt | 1,024 elements | 1,167.2 | 858.6 | 1.36× faster |
| isfinite | 1,024 elements | 610.5 | 444.1 | 1.37× faster |
| Output reuse: divide | 512 × 3, float64 | 1,450.0 | 1,051.7 | 1.38× faster |
| log | 1,024 elements | 6,082.5 | 4,360.7 | 1.39× faster |
| Output reuse: trunc | 8 × 3, float64 | 403.0 | 288.4 | 1.40× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,240.0 | 886.5 | 1.40× faster |
| Arguments: index tuple | 512 × 3, float64 | 1,627.4 | 1,163.3 | 1.40× faster |
| Output reuse: log | 512 × 3, float64 | 8,818.1 | 6,276.5 | 1.40× faster |
| Array method: ravel | 1,024 elements | 139.6 | 99.1 | 1.41× faster |
| Array method: ravel | 3 elements | 140.0 | 99.3 | 1.41× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 17,147.5 | 12,161.0 | 1.41× faster |
| Output reuse: sinh | 8 × 3, float64 | 704.3 | 498.4 | 1.41× faster |
| Arguments: bincount weights | 512 elements | 1,062.5 | 744.2 | 1.43× faster |
| integer subtract | 1,024 elements, int64 | 648.3 | 453.1 | 1.43× faster |
| Output reuse: negative | 512 × 3, float64 | 682.9 | 476.7 | 1.43× faster |
| ceil | 1,024 elements | 606.8 | 422.8 | 1.44× faster |
| Output reuse: arccos | 8 × 3, float64 | 528.0 | 366.1 | 1.44× faster |
| Output reuse: exp | 512 × 3, float64 | 8,622.1 | 5,973.5 | 1.44× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,395.0 | 963.0 | 1.45× faster |
| floor | 1,024 elements | 614.3 | 423.8 | 1.45× faster |
| exp | 1,024 elements | 6,038.7 | 4,140.8 | 1.46× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 16,960.5 | 11,600.0 | 1.46× faster |
| negative | 1,024 elements | 565.2 | 385.5 | 1.47× faster |
| float64 | scalar 1,024 | 132.4 | 90.0 | 1.47× faster |
| float64 | scalar 3 | 132.7 | 90.1 | 1.47× faster |
| Output reuse: divmod | 8 × 3, float64 | 1,330.0 | 900.9 | 1.48× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 17,363.5 | 11,711.5 | 1.48× faster |
| integer divide | 1,024 elements, int64 | 2,328.5 | 1,563.9 | 1.49× faster |
| sqrt out | 512 elements | 784.7 | 523.3 | 1.50× faster |
| Output reuse: cos | 8 × 3, float64 | 540.3 | 359.6 | 1.50× faster |
| Array protocol: unpickle | 1,024 int64 elements | 3,194.6 | 2,117.2 | 1.51× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 5,345.0 | 3,541.0 | 1.51× faster |
| true divide | 1,024 elements | 937.4 | 619.4 | 1.51× faster |
| Output reuse: floor divide | 8 × 3, float64 | 852.1 | 561.1 | 1.52× faster |
| divide | 1,024 elements | 944.7 | 620.9 | 1.52× faster |
| integer true divide | 1,024 elements, int64 | 2,380.8 | 1,563.8 | 1.52× faster |
| in-place floor divide | 1,024 elements | 1,992.5 | 1,307.0 | 1.52× faster |
| Output reuse: isinf | 512 × 3, float64 | 664.2 | 433.6 | 1.53× faster |
| Output reuse: exp | 8 × 3, float64 | 509.7 | 332.0 | 1.54× faster |
| less | 1,024 elements | 534.0 | 347.6 | 1.54× faster |
| zeros | 1,024 elements | 286.1 | 185.9 | 1.54× faster |
| abs | 1,024 elements | 590.0 | 382.5 | 1.54× faster |
| zeros | 3 elements | 168.9 | 109.4 | 1.54× faster |
| Output reuse: power | 8 × 3, float64 | 1,054.7 | 682.4 | 1.55× faster |
| greater | 1,024 elements | 537.8 | 346.2 | 1.55× faster |
| absolute | 1,024 elements | 594.9 | 382.5 | 1.56× faster |
| Output reuse: log | 8 × 3, float64 | 504.6 | 324.1 | 1.56× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 1,830.0 | 1,175.0 | 1.56× faster |
| normalize | 1,024 elements | 2,682.0 | 1,710.9 | 1.57× faster |
| iterable | 3 elements | 132.2 | 84.0 | 1.57× faster |
| integer add | 1,024 elements, int64 | 621.9 | 394.8 | 1.58× faster |
| Arguments: empty like shape | 8 × 3, float64 | 387.8 | 246.0 | 1.58× faster |
| integer negative | 1,024 elements, int64 | 521.4 | 330.5 | 1.58× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 885.7 | 561.2 | 1.58× faster |
| Output reuse: tan | 8 × 3, float64 | 561.9 | 356.0 | 1.58× faster |
| integer operator.true divide | 1,024 elements, int64 | 2,427.5 | 1,531.6 | 1.58× faster |
| iterable | 1,024 elements | 133.8 | 84.4 | 1.59× faster |
| empty | 3 elements | 167.0 | 105.2 | 1.59× faster |
| subtract | 1,024 elements | 754.0 | 474.6 | 1.59× faster |
| greater equal | 1,024 elements | 548.7 | 345.0 | 1.59× faster |
| Output reuse: isfinite | 512 × 3, float64 | 686.7 | 430.5 | 1.60× faster |
| Output reuse: abs | 512 × 3, float64 | 752.5 | 469.0 | 1.60× faster |
| nvarray | 3 elements | 169.0 | 104.2 | 1.62× faster |
| add | 3 elements | 369.4 | 227.5 | 1.62× faster |
| Array method: min | 1,024 elements | 722.4 | 443.2 | 1.63× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 9,084.0 | 5,545.5 | 1.64× faster |
| Arguments: round decimals | 8 × 3, float64 | 2,150.2 | 1,309.8 | 1.64× faster |
| empty | 1,024 elements | 197.4 | 120.2 | 1.64× faster |
| random.rand | 1,024 elements | 6,263.4 | 3,813.5 | 1.64× faster |
| Output reuse: remainder | 8 × 3, float64 | 821.2 | 497.5 | 1.65× faster |
| equal | 1,024 elements | 531.5 | 319.9 | 1.66× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 1,563.5 | 940.0 | 1.66× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,580.0 | 946.5 | 1.67× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 1,284.6 | 765.8 | 1.68× faster |
| Output reuse: clip | 512 × 3, float64 | 2,509.8 | 1,490.9 | 1.68× faster |
| Array method: astype | 1,024 elements | 794.6 | 471.9 | 1.68× faster |
| not equal | 1,024 elements | 538.0 | 318.6 | 1.69× faster |
| Array protocol: unpickle | 3 int64 elements | 2,771.1 | 1,639.9 | 1.69× faster |
| Arguments: astype dtype | 512 × 3, float64 | 1,104.2 | 653.1 | 1.69× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,293.0 | 759.5 | 1.70× faster |
| trunc | 1,024 elements | 634.0 | 372.2 | 1.70× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,482.2 | 867.7 | 1.71× faster |
| Arguments: empty like shape | 512 × 3, float64 | 421.4 | 246.3 | 1.71× faster |
| Output reuse: rint | 512 × 3, float64 | 733.2 | 427.8 | 1.71× faster |
| multiply | 3 elements | 368.7 | 214.8 | 1.72× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 878.0 | 511.5 | 1.72× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,245.0 | 1,880.0 | 1.73× faster |
| indices | 32 × 32 | 3,512.6 | 2,032.0 | 1.73× faster |
| Output reuse: trunc | 512 × 3, float64 | 783.1 | 451.3 | 1.74× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 1,635.0 | 941.0 | 1.74× faster |
| integer operator.negative | 1,024 elements, int64 | 557.2 | 320.4 | 1.74× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 885.5 | 506.0 | 1.75× faster |
| integer operator.subtract | 1,024 elements, int64 | 739.6 | 420.8 | 1.76× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 8,632.0 | 4,876.5 | 1.77× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 5,003.5 | 2,826.5 | 1.77× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,450.0 | 819.0 | 1.77× faster |
| less equal | 1,024 elements | 567.5 | 320.0 | 1.77× faster |
| Arguments: stack dtype | 512 × 3, float64 | 3,775.2 | 2,121.4 | 1.78× faster |
| subtract | 3 elements | 367.7 | 206.4 | 1.78× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 930.5 | 519.0 | 1.79× faster |
| Arguments: take clip | 512 × 3, float64 | 2,403.9 | 1,340.5 | 1.79× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,368.5 | 761.5 | 1.80× faster |
| Output reuse: add | 512 × 3, float64 | 1,021.7 | 566.5 | 1.80× faster |
| Output reuse: signbit | 512 × 3, float64 | 605.0 | 334.8 | 1.81× faster |
| concatenate | 1,024 elements | 1,079.1 | 596.3 | 1.81× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 5,037.5 | 2,783.0 | 1.81× faster |
| integer maximum | 1,024 elements, int64 | 765.6 | 422.4 | 1.81× faster |
| array | 3 elements | 341.4 | 188.1 | 1.81× faster |
| Output reuse: right shift | 512 × 3, int64 | 1,247.3 | 686.4 | 1.82× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,505.5 | 827.5 | 1.82× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,394.0 | 766.0 | 1.82× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,769.0 | 2,620.5 | 1.82× faster |
| fromiter | 3 elements | 531.9 | 292.1 | 1.82× faster |
| Output reuse: arctan | 8 × 3, float64 | 513.7 | 282.1 | 1.82× faster |
| Output reuse: subtract | 512 × 3, float64 | 1,023.5 | 561.5 | 1.82× faster |
| Array method: max | 1,024 elements | 729.7 | 399.8 | 1.83× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,393.5 | 762.5 | 1.83× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 2,223.0 | 1,215.5 | 1.83× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,402.5 | 765.0 | 1.83× faster |
| 3D vector addition | pre-existing rows | 399.7 | 217.7 | 1.84× faster |
| fabs | 3 elements | 360.4 | 196.1 | 1.84× faster |
| sinh | 3 elements | 397.7 | 216.0 | 1.84× faster |
| column stack | 1,024 elements | 2,627.5 | 1,421.2 | 1.85× faster |
| 2D vector addition | pre-existing rows | 399.0 | 215.5 | 1.85× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,702.0 | 918.5 | 1.85× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,894.5 | 2,640.5 | 1.85× faster |
| arcsinh | 3 elements | 403.1 | 217.2 | 1.86× faster |
| Output reuse: multiply | 512 × 3, float64 | 1,036.6 | 557.9 | 1.86× faster |
| Array protocol: pickle | 1,024 int64 elements | 4,423.7 | 2,380.6 | 1.86× faster |
| frombuffer.writable | 1,024 elements | 239.0 | 128.6 | 1.86× faster |
| Array method: all | 1,024 elements | 1,292.0 | 694.8 | 1.86× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 1,410.2 | 758.3 | 1.86× faster |
| Output reuse: log2 | 8 × 3, float64 | 536.5 | 287.7 | 1.86× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,514.5 | 811.5 | 1.87× faster |
| frombuffer.writable | 3 elements | 239.7 | 127.9 | 1.87× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,441.5 | 765.5 | 1.88× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,541.5 | 815.5 | 1.89× faster |
| array equal | 3 elements | 1,719.9 | 909.3 | 1.89× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 25,437.2 | 13,443.8 | 1.89× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 25,356.9 | 13,394.9 | 1.89× faster |
| Output reuse: arcsin | 8 × 3, float64 | 530.6 | 279.9 | 1.90× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 3,803.0 | 2,002.0 | 1.90× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,471.0 | 773.5 | 1.90× faster |
| isinf | 1,024 elements | 607.8 | 319.6 | 1.90× faster |
| Output reuse: log1p | 8 × 3, float64 | 567.0 | 298.0 | 1.90× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,278.5 | 669.5 | 1.91× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,467.0 | 768.0 | 1.91× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 2,278.0 | 1,192.5 | 1.91× faster |
| Arguments: fromiter count | 8 Python integers | 701.2 | 366.0 | 1.92× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 2,250.5 | 1,174.5 | 1.92× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 781.7 | 407.6 | 1.92× faster |
| logical xor | 3 elements | 369.6 | 192.6 | 1.92× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 3,795.0 | 1,975.5 | 1.92× faster |
| nvarray | 1,024 elements | 326.8 | 169.5 | 1.93× faster |
| integer less | 1,024 elements, int64 | 645.3 | 333.9 | 1.93× faster |
| 3D vector component-wise multiplication | pre-existing rows | 400.4 | 206.5 | 1.94× faster |
| Output reuse: expm1 | 8 × 3, float64 | 548.2 | 282.7 | 1.94× faster |
| integer less equal | 1,024 elements, int64 | 649.1 | 334.5 | 1.94× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,510.5 | 778.0 | 1.94× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 26,303.1 | 13,542.4 | 1.94× faster |
| integer multiply | 1,024 elements, int64 | 724.0 | 372.6 | 1.94× faster |
| log10 | 3 elements | 382.4 | 196.6 | 1.95× faster |
| 2D vector component-wise multiplication | pre-existing rows | 399.4 | 205.2 | 1.95× faster |
| integer greater | 1,024 elements, int64 | 648.8 | 333.3 | 1.95× faster |
| expm1 | 3 elements | 379.6 | 195.0 | 1.95× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,983.5 | 2,044.0 | 1.95× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,619.5 | 830.5 | 1.95× faster |
| integer add | 3 elements, int64 | 364.5 | 186.9 | 1.95× faster |
| log1p | 3 elements | 380.4 | 194.9 | 1.95× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 2,277.9 | 1,166.8 | 1.95× faster |
| integer operator.multiply | 3 elements, int64 | 393.3 | 200.7 | 1.96× faster |
| empty like | 3 elements | 309.1 | 157.5 | 1.96× faster |
| integer minimum | 1,024 elements, int64 | 794.6 | 404.6 | 1.96× faster |
| logical or | 3 elements | 373.4 | 190.1 | 1.96× faster |
| integer greater equal | 1,024 elements, int64 | 654.7 | 333.0 | 1.97× faster |
| ndim | 1,024 elements | 210.2 | 106.9 | 1.97× faster |
| arctan2 | 3 elements | 400.7 | 203.7 | 1.97× faster |
| squeeze | 1 × 16 × 64 | 290.2 | 147.1 | 1.97× faster |
| signbit | 1,024 elements | 554.5 | 280.7 | 1.98× faster |
| sin out | 8 elements | 435.1 | 220.2 | 1.98× faster |
| where(condition): 1d | 512 elements | 1,463.7 | 740.7 | 1.98× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,281.5 | 648.0 | 1.98× faster |
| Output reuse: degrees | 8 × 3, float64 | 400.0 | 202.1 | 1.98× faster |
| interp.periodic | 1,024 elements | 38,330.0 | 19,361.3 | 1.98× faster |
| log2 | 3 elements | 379.3 | 191.2 | 1.98× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 2,063.0 | 1,039.0 | 1.99× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 975.0 | 489.5 | 1.99× faster |
| where | 1,024 elements | 1,710.3 | 857.4 | 1.99× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,122.0 | 1,565.0 | 1.99× faster |
| integer operator.add | 1,024 elements, int64 | 732.2 | 367.0 | 2.00× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,689.7 | 846.7 | 2.00× faster |
| log | 3 elements | 377.1 | 188.7 | 2.00× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,192.0 | 1,596.5 | 2.00× faster |
| arcsin | 3 elements | 373.8 | 186.6 | 2.00× faster |
| 2D vector subtraction | pre-existing rows | 396.3 | 197.8 | 2.00× faster |
| integer multiply | 3 elements, int64 | 363.5 | 181.4 | 2.00× faster |
| Array method: copy | 3 elements | 242.8 | 121.1 | 2.00× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,399.0 | 697.5 | 2.01× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 439.0 | 218.8 | 2.01× faster |
| 3D vector subtraction | pre-existing rows | 400.5 | 199.4 | 2.01× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,193.5 | 594.0 | 2.01× faster |
| rint | 1,024 elements | 613.0 | 304.9 | 2.01× faster |
| ndim | 3 elements | 214.3 | 106.4 | 2.01× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,097.0 | 2,034.0 | 2.01× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 992.5 | 492.5 | 2.02× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 527.6 | 261.5 | 2.02× faster |
| integer remainder | 3 elements, int64 | 383.2 | 189.9 | 2.02× faster |
| fmin | 1,024 elements | 746.0 | 369.3 | 2.02× faster |
| integer mod | 3 elements, int64 | 383.3 | 189.7 | 2.02× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 440.8 | 217.9 | 2.02× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 1,018.7 | 503.5 | 2.02× faster |
| Array method: flatten | 3 elements | 248.0 | 122.5 | 2.02× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 1,398.9 | 690.0 | 2.03× faster |
| exp | 3 elements | 374.8 | 184.7 | 2.03× faster |
| arctan | 3 elements | 375.1 | 184.7 | 2.03× faster |
| Output reuse: greater equal | 512 × 3, float64 | 823.8 | 404.6 | 2.04× faster |
| integer floor divide | 3 elements, int64 | 384.8 | 188.4 | 2.04× faster |
| Output reuse: greater | 512 × 3, float64 | 819.9 | 401.3 | 2.04× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,161.5 | 568.0 | 2.04× faster |
| deg2rad | 3 elements | 327.8 | 160.3 | 2.04× faster |
| cumprod | 1,024 elements | 5,226.8 | 2,555.5 | 2.05× faster |
| Output reuse: radians | 8 × 3, float64 | 399.7 | 195.1 | 2.05× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,420.0 | 2,644.0 | 2.05× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 914.5 | 445.0 | 2.06× faster |
| Arguments: interp period | 512 elements | 16,123.6 | 7,825.1 | 2.06× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,590.0 | 770.0 | 2.06× faster |
| Output reuse: logical not | 8 × 3, float64 | 405.0 | 196.0 | 2.07× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,767.5 | 854.5 | 2.07× faster |
| integer operator.less equal | 1,024 elements, int64 | 682.1 | 329.6 | 2.07× faster |
| integer operator.less | 1,024 elements, int64 | 681.3 | 329.2 | 2.07× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,393.0 | 2,603.5 | 2.07× faster |
| operator.divmod | 3 elements | 979.7 | 472.9 | 2.07× faster |
| radians | 3 elements | 332.0 | 160.0 | 2.08× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 1,006.5 | 484.5 | 2.08× faster |
| Output reuse: log10 | 8 × 3, float64 | 600.8 | 288.4 | 2.08× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 649.0 | 311.5 | 2.08× faster |
| right shift | 3 elements | 362.5 | 173.9 | 2.08× faster |
| integer subtract | 3 elements, int64 | 362.2 | 173.7 | 2.09× faster |
| size | 3 elements | 252.6 | 121.1 | 2.09× faster |
| size | 1,024 elements | 252.7 | 121.1 | 2.09× faster |
| Output reuse: concatenate | 512 × 3, float64 | 5,660.7 | 2,702.7 | 2.09× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,154.0 | 548.5 | 2.10× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,206.0 | 573.0 | 2.10× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 3,244.5 | 1,540.0 | 2.11× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 1,382.1 | 655.8 | 2.11× faster |
| Output reuse: left shift | 512 × 3, int64 | 1,138.1 | 539.9 | 2.11× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,172.5 | 555.0 | 2.11× faster |
| Output reuse: divide | 8 × 3, float64 | 644.2 | 304.7 | 2.11× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,183.0 | 559.5 | 2.11× faster |
| integer divmod | 3 elements, int64 | 956.7 | 452.4 | 2.11× faster |
| Output reuse: square | 512 × 3, float64 | 761.2 | 359.5 | 2.12× faster |
| Array method: astype | 3 elements | 308.3 | 145.4 | 2.12× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,898.6 | 895.1 | 2.12× faster |
| Arguments: clip aliases | 512 × 3, float64 | 3,285.3 | 1,548.7 | 2.12× faster |
| integer operator.greater | 1,024 elements, int64 | 700.5 | 330.2 | 2.12× faster |
| Output reuse: invert | 512 × 3, int64 | 689.0 | 324.6 | 2.12× faster |
| where(condition): 1d | 8 elements | 375.2 | 176.6 | 2.12× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 1,052.5 | 495.0 | 2.13× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 3,654.0 | 1,718.5 | 2.13× faster |
| fmax | 1,024 elements | 784.5 | 368.9 | 2.13× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,777.5 | 1,305.5 | 2.13× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 935.5 | 439.5 | 2.13× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 554.2 | 260.2 | 2.13× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,216.5 | 570.5 | 2.13× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 1,086.5 | 509.5 | 2.13× faster |
| integer equal | 1,024 elements, int64 | 588.0 | 275.6 | 2.13× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,269.0 | 1,532.0 | 2.13× faster |
| vector norm: ord=2, axis=0 | 512 elements | 2,244.8 | 1,052.0 | 2.13× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,646.5 | 771.5 | 2.13× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,149.0 | 538.0 | 2.14× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,300.0 | 608.0 | 2.14× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,368.0 | 639.5 | 2.14× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,294.0 | 1,539.0 | 2.14× faster |
| integer power | 3 elements, int64 | 363.1 | 169.6 | 2.14× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 3,340.5 | 1,560.0 | 2.14× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 1,099.9 | 513.0 | 2.14× faster |
| integer operator.greater equal | 1,024 elements, int64 | 707.2 | 329.8 | 2.14× faster |
| integer pow | 3 elements, int64 | 363.5 | 169.4 | 2.15× faster |
| degrees | 3 elements | 328.5 | 153.0 | 2.15× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,198.5 | 558.0 | 2.15× faster |
| frombuffer | 1,024 elements | 249.8 | 116.0 | 2.15× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,198.5 | 556.0 | 2.16× faster |
| rad2deg | 3 elements | 329.9 | 153.0 | 2.16× faster |
| random.uniform | 1,024 elements | 8,478.9 | 3,930.8 | 2.16× faster |
| Arguments: transpose axes | 512 × 3, float64 | 466.7 | 216.3 | 2.16× faster |
| pow | 1,024 elements | 16,681.0 | 7,730.8 | 2.16× faster |
| power | 1,024 elements | 16,668.0 | 7,723.6 | 2.16× faster |
| Output reuse: add | 8 × 3, float64 | 647.9 | 299.8 | 2.16× faster |
| left shift | 3 elements | 369.2 | 170.5 | 2.17× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,220.5 | 563.0 | 2.17× faster |
| Arguments: transpose axes | 8 × 3, float64 | 468.0 | 215.5 | 2.17× faster |
| empty like | 1,024 elements | 341.2 | 157.0 | 2.17× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 3,167.0 | 1,456.5 | 2.17× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 437.5 | 201.0 | 2.18× faster |
| Arguments: std correction | 512 × 3, float64 | 29,317.5 | 13,468.7 | 2.18× faster |
| Arguments: bincount weights | 8 elements | 498.7 | 229.1 | 2.18× faster |
| fmin.different | 1,024 elements | 684.9 | 313.9 | 2.18× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,907.0 | 1,789.5 | 2.18× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,227.5 | 562.0 | 2.18× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,202.5 | 549.5 | 2.19× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,086.5 | 496.0 | 2.19× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 378.6 | 172.6 | 2.19× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 1,102.0 | 502.0 | 2.20× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,334.0 | 607.5 | 2.20× faster |
| hypot | 3 elements | 376.0 | 171.2 | 2.20× faster |
| floor divide | 1,024 elements | 9,021.4 | 4,104.7 | 2.20× faster |
| Output reuse: concatenate | 8 × 3, float64 | 842.8 | 382.8 | 2.20× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 18,213.5 | 8,251.5 | 2.21× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,450.0 | 1,562.5 | 2.21× faster |
| arcsinh | 1,024 elements | 17,042.8 | 7,717.5 | 2.21× faster |
| bitwise or | 3 elements | 363.8 | 164.7 | 2.21× faster |
| bitwise and | 3 elements | 363.4 | 164.5 | 2.21× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,214.0 | 549.5 | 2.21× faster |
| bitwise xor | 3 elements | 364.1 | 164.8 | 2.21× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,395.0 | 1,533.5 | 2.21× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,279.0 | 577.5 | 2.21× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 50,139.0 | 22,627.0 | 2.22× faster |
| frombuffer | 3 elements | 254.4 | 114.7 | 2.22× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 442.5 | 199.5 | 2.22× faster |
| Array method: copy | 1,024 elements | 415.3 | 187.1 | 2.22× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,833.0 | 1,725.5 | 2.22× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 18,032.5 | 8,105.5 | 2.22× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,783.0 | 800.0 | 2.23× faster |
| ceil | 3 elements | 338.3 | 151.7 | 2.23× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 3,736.5 | 1,673.0 | 2.23× faster |
| floor | 3 elements | 338.4 | 151.5 | 2.23× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 24,531.0 | 10,972.5 | 2.24× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,520.5 | 680.0 | 2.24× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 970.5 | 434.0 | 2.24× faster |
| searchsorted | 1,024 elements | 13,753.3 | 6,148.5 | 2.24× faster |
| integer operator.remainder | 3 elements, int64 | 406.7 | 181.8 | 2.24× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,633.0 | 2,516.5 | 2.24× faster |
| Output reuse: subtract | 8 × 3, float64 | 655.0 | 291.9 | 2.24× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,241.0 | 552.5 | 2.25× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,375.0 | 612.0 | 2.25× faster |
| integer not equal | 1,024 elements, int64 | 618.5 | 275.1 | 2.25× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 17,358.0 | 7,717.0 | 2.25× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,370.5 | 609.0 | 2.25× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,276.0 | 567.0 | 2.25× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,305.5 | 580.0 | 2.25× faster |
| multiply | 1,024 elements | 669.8 | 297.5 | 2.25× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,328.0 | 589.5 | 2.25× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 16,534.0 | 7,337.0 | 2.25× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 3,108.3 | 1,378.0 | 2.26× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 3,408.5 | 1,510.5 | 2.26× faster |
| integer operator.equal | 1,024 elements, int64 | 609.2 | 269.9 | 2.26× faster |
| Array method: flatten | 1,024 elements | 414.0 | 183.4 | 2.26× faster |
| rint | 3 elements | 360.5 | 159.5 | 2.26× faster |
| argmax | 1,024 elements | 1,183.9 | 523.6 | 2.26× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 23,639.5 | 10,454.0 | 2.26× faster |
| Output reuse: multiply | 8 × 3, float64 | 659.4 | 291.4 | 2.26× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,179.5 | 521.0 | 2.26× faster |
| Array protocol: pickle | 3 int64 elements | 4,055.0 | 1,790.3 | 2.26× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,270.0 | 560.5 | 2.27× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 4,422.0 | 1,951.0 | 2.27× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 17,470.5 | 7,702.5 | 2.27× faster |
| bitwise or | 1,024 elements | 680.9 | 300.0 | 2.27× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,338.5 | 1,911.5 | 2.27× faster |
| integer operator.add | 3 elements, int64 | 393.8 | 173.4 | 2.27× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 23,665.0 | 10,416.0 | 2.27× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,779.0 | 1,223.0 | 2.27× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 51,225.5 | 22,540.5 | 2.27× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 3,932.9 | 1,728.9 | 2.27× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,237.0 | 543.0 | 2.28× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 933.5 | 409.5 | 2.28× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 4,475.5 | 1,962.5 | 2.28× faster |
| add | 1,024 elements | 728.4 | 319.1 | 2.28× faster |
| Output reuse: equal | 512 × 3, float64 | 819.8 | 359.0 | 2.28× faster |
| Output reuse: not equal | 512 × 3, float64 | 815.1 | 356.6 | 2.29× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,252.5 | 547.5 | 2.29× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,995.5 | 1,744.0 | 2.29× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 1,710.5 | 746.0 | 2.29× faster |
| Output reuse: less | 512 × 3, float64 | 826.3 | 360.3 | 2.29× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 12,170.0 | 5,302.0 | 2.30× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 7,608.0 | 3,312.0 | 2.30× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,161.5 | 1,376.0 | 2.30× faster |
| Arguments: diff order axis | 512 × 3, float64 | 9,212.8 | 4,009.0 | 2.30× faster |
| Arguments: take wrap | 512 × 3, float64 | 3,091.4 | 1,343.4 | 2.30× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 23,841.5 | 10,347.0 | 2.30× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,329.0 | 576.5 | 2.31× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,253.0 | 543.5 | 2.31× faster |
| bitwise and | 1,024 elements | 670.8 | 290.9 | 2.31× faster |
| 3D vector component-wise division | pre-existing rows | 386.5 | 167.5 | 2.31× faster |
| in-place right shift | 1,024 elements | 1,230.0 | 533.0 | 2.31× faster |
| tan | 3 elements | 340.9 | 147.7 | 2.31× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,295.0 | 559.0 | 2.32× faster |
| squared distance | 1,024 elements | 1,682.9 | 726.3 | 2.32× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,231.5 | 531.0 | 2.32× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,270.0 | 547.5 | 2.32× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 25,161.5 | 10,844.5 | 2.32× faster |
| Arguments: astype dtype | 8 × 3, float64 | 370.5 | 159.6 | 2.32× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,294.5 | 1,418.0 | 2.32× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 1,221.5 | 525.0 | 2.33× faster |
| copysign | 3 elements | 395.7 | 170.0 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 940.5 | 404.0 | 2.33× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,236.0 | 530.5 | 2.33× faster |
| Arguments: index range | 512 × 3, float64 | 26,711.4 | 11,461.3 | 2.33× faster |
| signbit | 3 elements | 364.8 | 156.5 | 2.33× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,440.0 | 1,903.0 | 2.33× faster |
| Output reuse: isnan | 512 × 3, float64 | 636.4 | 272.7 | 2.33× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 18,151.0 | 7,776.0 | 2.33× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 3,429.5 | 1,469.0 | 2.33× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,966.5 | 1,696.0 | 2.34× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,841.0 | 1,642.0 | 2.34× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 2,166.5 | 925.3 | 2.34× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 466.0 | 199.0 | 2.34× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 26,477.9 | 11,300.3 | 2.34× faster |
| cos | 3 elements | 342.1 | 145.8 | 2.35× faster |
| Output reuse: less equal | 512 × 3, float64 | 834.9 | 355.8 | 2.35× faster |
| 2D vector component-wise division | pre-existing rows | 386.0 | 164.4 | 2.35× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 18,460.5 | 7,860.5 | 2.35× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 3,584.0 | 1,525.5 | 2.35× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 416.0 | 177.0 | 2.35× faster |
| logical and | 3 elements | 373.3 | 158.7 | 2.35× faster |
| sqrt out | 8 elements | 373.8 | 158.8 | 2.35× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,270.5 | 539.5 | 2.35× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 18,326.0 | 7,779.0 | 2.36× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,597.5 | 678.0 | 2.36× faster |
| integer equal | 3 elements, int64 | 364.3 | 154.6 | 2.36× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,301.0 | 552.0 | 2.36× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 704.9 | 298.7 | 2.36× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 452.0 | 191.5 | 2.36× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,252.5 | 529.0 | 2.37× faster |
| integer operator.subtract | 3 elements, int64 | 390.2 | 164.8 | 2.37× faster |
| bitwise xor | 1,024 elements | 695.0 | 293.4 | 2.37× faster |
| integer less equal | 3 elements, int64 | 363.9 | 153.6 | 2.37× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,176.0 | 496.0 | 2.37× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 1,257.5 | 530.0 | 2.37× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 876.5 | 369.0 | 2.38× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 18,810.5 | 7,917.0 | 2.38× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,241.0 | 1,364.0 | 2.38× faster |
| integer less | 3 elements, int64 | 364.8 | 153.5 | 2.38× faster |
| integer not equal | 3 elements, int64 | 365.4 | 153.7 | 2.38× faster |
| sin | 3 elements | 341.4 | 143.5 | 2.38× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 23,494.5 | 9,847.0 | 2.39× faster |
| Arguments: var correction | 512 × 3, float64 | 28,034.8 | 11,740.4 | 2.39× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,802.5 | 2,010.5 | 2.39× faster |
| integer greater | 3 elements, int64 | 366.3 | 153.3 | 2.39× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,789.2 | 748.6 | 2.39× faster |
| arccos | 3 elements | 336.8 | 140.8 | 2.39× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 17,738.0 | 7,408.0 | 2.39× faster |
| trunc | 3 elements | 373.6 | 155.7 | 2.40× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,266.0 | 527.0 | 2.40× faster |
| Output reuse: sign | 8 × 3, float64 | 405.3 | 168.7 | 2.40× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,051.5 | 437.3 | 2.40× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 436.5 | 181.5 | 2.40× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 17,954.0 | 7,460.0 | 2.41× faster |
| operator.right shift | 3 elements | 396.9 | 164.8 | 2.41× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 17,445.5 | 7,243.5 | 2.41× faster |
| integer operator.power | 3 elements, int64 | 385.5 | 160.0 | 2.41× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 658.5 | 273.0 | 2.41× faster |
| integer greater equal | 3 elements, int64 | 366.7 | 152.0 | 2.41× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 888.0 | 368.0 | 2.41× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,272.5 | 526.5 | 2.42× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 23,728.0 | 9,803.0 | 2.42× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 25,020.0 | 10,335.0 | 2.42× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,819.5 | 1,990.5 | 2.42× faster |
| bitwise not | 3 elements | 329.6 | 136.1 | 2.42× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,866.0 | 1,595.5 | 2.42× faster |
| invert | 3 elements | 329.8 | 136.1 | 2.42× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 929.5 | 383.5 | 2.42× faster |
| less | 3 elements | 378.0 | 155.8 | 2.43× faster |
| bitwise invert | 3 elements | 329.6 | 135.8 | 2.43× faster |
| integer operator.not equal | 1,024 elements, int64 | 655.0 | 269.7 | 2.43× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,066.5 | 1,673.5 | 2.43× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 1,469.9 | 604.9 | 2.43× faster |
| not equal | 3 elements | 376.7 | 155.0 | 2.43× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 18,007.0 | 7,400.0 | 2.43× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 920.0 | 378.0 | 2.43× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 4,851.5 | 1,993.0 | 2.43× faster |
| equal | 3 elements | 378.7 | 155.5 | 2.44× faster |
| integer negative | 3 elements, int64 | 333.9 | 137.0 | 2.44× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,099.5 | 451.0 | 2.44× faster |
| isinf | 3 elements | 378.6 | 155.2 | 2.44× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 17,615.0 | 7,219.5 | 2.44× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 3,402.0 | 1,393.5 | 2.44× faster |
| integer absolute | 1,024 elements, int64 | 635.9 | 259.9 | 2.45× faster |
| greater | 3 elements | 379.5 | 154.9 | 2.45× faster |
| isfinite | 3 elements | 389.8 | 159.1 | 2.45× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 616.8 | 251.6 | 2.45× faster |
| integer abs | 1,024 elements, int64 | 638.0 | 260.1 | 2.45× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 942.7 | 384.2 | 2.45× faster |
| divmod | 3 elements | 945.4 | 385.2 | 2.45× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 728.7 | 296.7 | 2.46× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 2,406.4 | 976.2 | 2.47× faster |
| operator.left shift | 3 elements | 399.6 | 161.7 | 2.47× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,283.5 | 519.0 | 2.47× faster |
| diff | 1,024 elements | 2,139.2 | 863.9 | 2.48× faster |
| operator.floordiv | 3 elements | 432.6 | 174.6 | 2.48× faster |
| Output reuse: rint | 8 × 3, float64 | 380.2 | 153.4 | 2.48× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 17,842.0 | 7,197.0 | 2.48× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 912.5 | 367.0 | 2.49× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,188.5 | 477.5 | 2.49× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,259.0 | 1,309.0 | 2.49× faster |
| copysign | 1,024 elements | 1,260.8 | 505.6 | 2.49× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,818.0 | 1,531.0 | 2.49× faster |
| integer minimum | 3 elements, int64 | 374.9 | 150.3 | 2.49× faster |
| sign | 3 elements | 341.5 | 136.9 | 2.49× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 22,572.0 | 9,048.0 | 2.49× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 16,915.5 | 6,779.0 | 2.50× faster |
| power | 3 elements | 409.4 | 164.0 | 2.50× faster |
| integer operator.bitwise or | 3 elements, int64 | 394.2 | 157.9 | 2.50× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,340.5 | 536.5 | 2.50× faster |
| pow | 3 elements | 409.7 | 163.9 | 2.50× faster |
| where(condition): 2d | 8 × 2 | 663.8 | 265.4 | 2.50× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,247.0 | 498.5 | 2.50× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,052.0 | 420.0 | 2.50× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,228.5 | 2,087.0 | 2.51× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 904.5 | 361.0 | 2.51× faster |
| integer operator.bitwise and | 3 elements, int64 | 394.7 | 157.5 | 2.51× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,967.0 | 1,582.5 | 2.51× faster |
| Arguments: stack dtype | 8 × 3, float64 | 2,153.6 | 859.1 | 2.51× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 3,803.5 | 1,517.0 | 2.51× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,119.0 | 446.0 | 2.51× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 16,926.5 | 6,744.0 | 2.51× faster |
| isscalar | 1,024 elements | 683.7 | 272.4 | 2.51× faster |
| operator.xor | 3 elements | 396.9 | 158.0 | 2.51× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,125.5 | 1,641.5 | 2.51× faster |
| isscalar | 3 elements | 682.0 | 271.3 | 2.51× faster |
| logical and | 1,024 elements | 1,609.1 | 640.0 | 2.51× faster |
| isnan | 1,024 elements | 590.7 | 234.7 | 2.52× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 1,057.5 | 420.0 | 2.52× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 16,771.0 | 6,658.0 | 2.52× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 660.0 | 262.0 | 2.52× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,054.5 | 418.5 | 2.52× faster |
| integer operator.absolute | 1,024 elements, int64 | 640.5 | 253.5 | 2.53× faster |
| integer absolute | 3 elements, int64 | 331.0 | 131.0 | 2.53× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,276.0 | 505.0 | 2.53× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 5,016.5 | 1,984.5 | 2.53× faster |
| integer abs | 3 elements, int64 | 331.0 | 130.8 | 2.53× faster |
| integer maximum | 3 elements, int64 | 375.4 | 148.3 | 2.53× faster |
| vstack | 1,024 elements | 2,449.8 | 967.7 | 2.53× faster |
| arctan | 1,024 elements | 6,231.4 | 2,460.5 | 2.53× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,268.0 | 500.5 | 2.53× faster |
| log1p | 1,024 elements | 8,327.8 | 3,286.9 | 2.53× faster |
| matmul | 1,024 elements | 845.5 | 333.4 | 2.54× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,089.5 | 429.5 | 2.54× faster |
| concatenate | 3 elements | 666.4 | 262.6 | 2.54× faster |
| arcsin | 1,024 elements | 6,197.6 | 2,440.6 | 2.54× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 21,730.0 | 8,555.5 | 2.54× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,146.5 | 1,238.0 | 2.54× faster |
| unique: return counts | 512 elements | 11,943.8 | 4,693.5 | 2.54× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 2,063.5 | 810.5 | 2.55× faster |
| Output reuse: vecdot | 8 × 3, float64 | 950.1 | 372.9 | 2.55× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 17,036.5 | 6,681.0 | 2.55× faster |
| minimum | 1,024 elements | 720.9 | 282.6 | 2.55× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,315.5 | 515.5 | 2.55× faster |
| reshape | 1,024 elements | 697.2 | 273.2 | 2.55× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,382.0 | 541.5 | 2.55× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,310.0 | 513.0 | 2.55× faster |
| copy | 3 elements | 488.6 | 191.3 | 2.55× faster |
| square | 1,024 elements | 648.1 | 253.4 | 2.56× faster |
| Output reuse: arctan | 512 × 3, float64 | 8,890.0 | 3,475.0 | 2.56× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 877.5 | 343.0 | 2.56× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,114.5 | 435.5 | 2.56× faster |
| less equal | 3 elements | 396.3 | 154.7 | 2.56× faster |
| minimum | 3 elements | 383.3 | 149.3 | 2.57× faster |
| Arguments: round decimals | 512 × 3, float64 | 3,844.5 | 1,495.7 | 2.57× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 8,908.0 | 3,458.5 | 2.58× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,341.0 | 2,073.0 | 2.58× faster |
| result type | 3 elements | 183.5 | 71.2 | 2.58× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 2,026.0 | 786.0 | 2.58× faster |
| Output reuse: signbit | 8 × 3, float64 | 381.0 | 147.8 | 2.58× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 16,716.0 | 6,481.5 | 2.58× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 1,084.0 | 420.0 | 2.58× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 21,044.0 | 8,149.5 | 2.58× faster |
| Output reuse: floor | 8 × 3, float64 | 403.6 | 156.2 | 2.58× faster |
| transpose | 16 × 64 | 405.9 | 157.0 | 2.59× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1,227.5 | 474.5 | 2.59× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,235.5 | 477.5 | 2.59× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,387.5 | 1,695.5 | 2.59× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,165.5 | 1,221.5 | 2.59× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 12,691.5 | 4,897.0 | 2.59× faster |
| greater equal | 3 elements | 399.1 | 153.9 | 2.59× faster |
| Output reuse: ceil | 8 × 3, float64 | 403.1 | 155.4 | 2.59× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 23,716.5 | 9,139.5 | 2.59× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,293.5 | 498.0 | 2.60× faster |
| atleast 2d | 3 elements | 498.2 | 191.8 | 2.60× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,351.5 | 1,290.0 | 2.60× faster |
| bincount | 3 elements | 398.2 | 153.1 | 2.60× faster |
| maximum | 3 elements | 383.9 | 147.6 | 2.60× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,579.0 | 2,144.5 | 2.60× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 22,282.0 | 8,558.0 | 2.60× faster |
| Arguments: tobytes order | 8 × 3, float64 | 400.1 | 153.6 | 2.60× faster |
| nonzero | 3 elements | 547.8 | 210.3 | 2.60× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,134.5 | 435.0 | 2.61× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 936.5 | 358.5 | 2.61× faster |
| operator.xor | 1,024 elements | 694.4 | 265.6 | 2.61× faster |
| atleast 2d | 1,024 elements | 500.8 | 191.5 | 2.62× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,301.5 | 1,262.0 | 2.62× faster |
| Output reuse: invert | 8 × 3, int64 | 378.7 | 144.7 | 2.62× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,422.5 | 543.5 | 2.62× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,378.5 | 526.5 | 2.62× faster |
| Output reuse: isnan | 8 × 3, float64 | 393.8 | 150.4 | 2.62× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 18,112.0 | 6,911.5 | 2.62× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,356.0 | 2,043.5 | 2.62× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 22,091.0 | 8,423.5 | 2.62× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,390.5 | 2,054.5 | 2.62× faster |
| integer positive | 3 elements, int64 | 328.0 | 125.0 | 2.62× faster |
| maximum | 1,024 elements | 719.0 | 274.0 | 2.62× faster |
| unravel index | 3 elements | 826.5 | 314.7 | 2.63× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 866.7 | 329.7 | 2.63× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 16,961.0 | 6,448.5 | 2.63× faster |
| isnan | 3 elements | 407.6 | 154.9 | 2.63× faster |
| fmin | 3 elements | 430.5 | 163.5 | 2.63× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 1,068.0 | 405.5 | 2.63× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,313.0 | 498.5 | 2.63× faster |
| log2 | 1,024 elements | 7,421.6 | 2,817.6 | 2.63× faster |
| frombuffer.offset | 1,024 elements | 482.1 | 183.0 | 2.63× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 707.0 | 268.0 | 2.64× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,996.5 | 756.5 | 2.64× faster |
| logical xor | 1,024 elements | 1,612.7 | 610.5 | 2.64× faster |
| frombuffer.offset | 3 elements | 485.3 | 183.5 | 2.64× faster |
| copy | 1,024 elements | 710.8 | 268.6 | 2.65× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,249.5 | 472.0 | 2.65× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,275.0 | 481.5 | 2.65× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 12,630.0 | 4,769.5 | 2.65× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 22,633.0 | 8,543.5 | 2.65× faster |
| sign | 1,024 elements | 1,220.4 | 460.6 | 2.65× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 25,246.5 | 9,514.0 | 2.65× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 18,695.0 | 7,042.5 | 2.65× faster |
| Output reuse: sign | 512 × 3, float64 | 1,717.6 | 646.0 | 2.66× faster |
| atleast 1d | 1,024 elements | 273.9 | 103.0 | 2.66× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 1,058.5 | 398.0 | 2.66× faster |
| integer operator.less equal | 3 elements, int64 | 394.2 | 148.2 | 2.66× faster |
| integer operator.greater | 3 elements, int64 | 394.7 | 148.3 | 2.66× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,051.5 | 395.0 | 2.66× faster |
| positive | 3 elements | 334.4 | 125.5 | 2.66× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 4,630.0 | 1,737.5 | 2.66× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,194.5 | 447.5 | 2.67× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,098.5 | 411.5 | 2.67× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,406.5 | 2,023.5 | 2.67× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,266.5 | 1,596.5 | 2.67× faster |
| diagonal | 32 × 32 | 640.5 | 239.6 | 2.67× faster |
| integer operator.less | 3 elements, int64 | 394.0 | 147.2 | 2.68× faster |
| diagonal | 1 × 3 | 642.1 | 239.8 | 2.68× faster |
| where(condition): 2d | 512 × 2 | 5,434.7 | 2,029.4 | 2.68× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,374.0 | 513.0 | 2.68× faster |
| integer divide | 3 elements, int64 | 819.6 | 305.9 | 2.68× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,327.0 | 494.5 | 2.68× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 18,981.0 | 7,073.0 | 2.68× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 5,666.5 | 2,111.0 | 2.68× faster |
| true divide | 3 elements | 356.4 | 132.7 | 2.69× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,074.5 | 400.0 | 2.69× faster |
| Output reuse: sqrt | 8 × 3, float64 | 403.8 | 150.3 | 2.69× faster |
| Output reuse: arcsin | 512 × 3, float64 | 9,209.3 | 3,427.4 | 2.69× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,643.5 | 2,100.0 | 2.69× faster |
| integer operator.greater equal | 3 elements, int64 | 396.8 | 147.6 | 2.69× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 21,473.0 | 7,986.5 | 2.69× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,069.0 | 397.5 | 2.69× faster |
| divide | 3 elements | 357.0 | 132.7 | 2.69× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,338.0 | 1,240.5 | 2.69× faster |
| atleast 1d | 3 elements | 276.9 | 102.9 | 2.69× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 4,324.0 | 1,605.5 | 2.69× faster |
| sqrt | 3 elements | 326.9 | 121.3 | 2.69× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,350.5 | 1,242.5 | 2.70× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 396.0 | 146.8 | 2.70× faster |
| random.randint | 1,024 elements | 11,784.0 | 4,367.9 | 2.70× faster |
| Output reuse: isfinite | 8 × 3, float64 | 400.7 | 148.4 | 2.70× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,312.5 | 486.0 | 2.70× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 1,349.0 | 499.5 | 2.70× faster |
| integer true divide | 3 elements, int64 | 827.1 | 306.2 | 2.70× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 18,552.5 | 6,866.0 | 2.70× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 1,056.0 | 390.5 | 2.70× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 5,705.5 | 2,109.5 | 2.70× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 921.5 | 340.5 | 2.71× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,176.0 | 434.5 | 2.71× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 24,912.5 | 9,202.0 | 2.71× faster |
| right shift | 1,024 elements | 755.9 | 279.1 | 2.71× faster |
| squeeze | 1 × 3 | 282.6 | 104.3 | 2.71× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 3,800.0 | 1,402.0 | 2.71× faster |
| Output reuse: fabs | 8 × 3, float64 | 400.5 | 147.5 | 2.72× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 934.5 | 344.0 | 2.72× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 21,691.0 | 7,983.0 | 2.72× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 3,897.5 | 1,434.0 | 2.72× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 5,104.0 | 1,876.0 | 2.72× faster |
| integer operator.equal | 3 elements, int64 | 406.5 | 149.4 | 2.72× faster |
| Output reuse: log2 | 512 × 3, float64 | 10,801.0 | 3,963.5 | 2.73× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,235.5 | 453.0 | 2.73× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,287.0 | 471.5 | 2.73× faster |
| fmax | 3 elements | 450.5 | 165.0 | 2.73× faster |
| argwhere | 1,024 elements | 5,134.4 | 1,879.3 | 2.73× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 3,435.0 | 1,257.0 | 2.73× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 3,829.5 | 1,401.0 | 2.73× faster |
| in-place floor divide | 3 elements | 933.0 | 341.0 | 2.74× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,201.0 | 1,167.0 | 2.74× faster |
| Output reuse: isneginf | 512 × 3, float64 | 2,030.6 | 740.3 | 2.74× faster |
| integer operator.negative | 3 elements, int64 | 353.3 | 128.8 | 2.74× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,890.7 | 689.2 | 2.74× faster |
| Output reuse: log1p | 512 × 3, float64 | 12,806.7 | 4,663.3 | 2.75× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 6,923.0 | 2,520.0 | 2.75× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,307.0 | 1,567.5 | 2.75× faster |
| result type | 1,024 elements | 197.3 | 71.8 | 2.75× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 3,816.5 | 1,388.0 | 2.75× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 741.5 | 269.5 | 2.75× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,124.0 | 408.5 | 2.75× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,279.0 | 1,191.0 | 2.75× faster |
| floor divide | 3 elements | 390.9 | 141.8 | 2.76× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 4,138.0 | 1,501.0 | 2.76× faster |
| invert | 1,024 elements | 562.6 | 203.8 | 2.76× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 733.0 | 265.5 | 2.76× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,169.0 | 2,233.5 | 2.76× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,479.5 | 1,259.0 | 2.76× faster |
| transpose | 1 × 3 | 416.8 | 150.7 | 2.77× faster |
| 3D vector absolute value | pre-existing rows | 343.7 | 124.2 | 2.77× faster |
| array equiv | 1,024 elements | 1,920.6 | 693.7 | 2.77× faster |
| 2D vector absolute value | pre-existing rows | 343.5 | 124.0 | 2.77× faster |
| arccos | 1,024 elements | 6,331.6 | 2,283.8 | 2.77× faster |
| in-place left shift | 1,024 elements | 1,138.0 | 410.0 | 2.78× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,326.5 | 1,556.5 | 2.78× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 4,653.5 | 1,674.0 | 2.78× faster |
| absolute | 3 elements | 342.8 | 123.3 | 2.78× faster |
| abs | 3 elements | 343.2 | 123.4 | 2.78× faster |
| integer operator.not equal | 3 elements, int64 | 412.6 | 148.3 | 2.78× faster |
| reshape | 3 elements | 699.5 | 251.4 | 2.78× faster |
| Output reuse: isinf | 8 × 3, float64 | 401.0 | 144.1 | 2.78× faster |
| Arguments: unique equal nan | 512 elements | 10,275.5 | 3,691.5 | 2.78× faster |
| fliplr | 1,024 elements | 345.3 | 124.0 | 2.78× faster |
| ones | 1,024 elements | 1,060.5 | 380.2 | 2.79× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 3,986.5 | 1,428.5 | 2.79× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,039.5 | 1,089.0 | 2.79× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 394.0 | 2.79× faster |
| left shift | 1,024 elements | 695.4 | 249.0 | 2.79× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,286.5 | 460.0 | 2.80× faster |
| Output reuse: hypot | 8 × 3, float64 | 843.5 | 301.6 | 2.80× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,243.5 | 444.5 | 2.80× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,286.5 | 1,531.5 | 2.80× faster |
| logical not | 3 elements | 335.9 | 119.9 | 2.80× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,829.0 | 1,365.0 | 2.81× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,486.5 | 2,308.5 | 2.81× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 718.0 | 255.5 | 2.81× faster |
| ptp | 1,024 elements | 2,396.0 | 852.0 | 2.81× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,420.5 | 2,281.5 | 2.81× faster |
| count nonzero | 3 elements | 305.7 | 108.5 | 2.82× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,514.5 | 1,602.0 | 2.82× faster |
| arange | 3 elements | 365.8 | 129.7 | 2.82× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,261.0 | 447.0 | 2.82× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,496.0 | 1,592.5 | 2.82× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 4,362.5 | 1,545.0 | 2.82× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,935.5 | 1,038.5 | 2.83× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 702.5 | 248.5 | 2.83× faster |
| vecdot | 1,024 elements | 764.9 | 270.4 | 2.83× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,540.5 | 1,251.5 | 2.83× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,366.0 | 1,543.0 | 2.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,374.0 | 485.0 | 2.83× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,370.0 | 1,542.0 | 2.83× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 733.0 | 258.5 | 2.84× faster |
| shape | 3 elements | 237.1 | 83.6 | 2.84× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,235.0 | 435.0 | 2.84× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,264.5 | 445.0 | 2.84× faster |
| interp.unordered | 3 elements | 883.8 | 310.7 | 2.84× faster |
| shape | 1,024 elements | 236.2 | 83.0 | 2.85× faster |
| Arguments: stack axis | 8 × 3, float64 | 2,258.5 | 793.2 | 2.85× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,481.5 | 1,222.5 | 2.85× faster |
| fliplr | 3 elements | 347.8 | 122.1 | 2.85× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,231.5 | 432.0 | 2.85× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,210.5 | 424.5 | 2.85× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,640.0 | 2,326.5 | 2.85× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,413.5 | 1,546.0 | 2.85× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 19,384.0 | 6,785.0 | 2.86× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,623.5 | 2,316.5 | 2.86× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 721.0 | 252.0 | 2.86× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,438.0 | 1,550.0 | 2.86× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 4,398.0 | 1,534.5 | 2.87× faster |
| integer positive | 1,024 elements, int64 | 568.5 | 198.3 | 2.87× faster |
| round.decimals | 3 elements | 2,587.3 | 902.3 | 2.87× faster |
| around.decimals | 3 elements | 2,570.6 | 896.4 | 2.87× faster |
| bitwise invert | 1,024 elements | 560.1 | 195.3 | 2.87× faster |
| flip | 3 elements | 439.8 | 153.3 | 2.87× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,698.5 | 1,288.5 | 2.87× faster |
| mod | 3 elements | 388.5 | 135.3 | 2.87× faster |
| Output reuse: arccos | 512 × 3, float64 | 9,507.3 | 3,310.3 | 2.87× faster |
| argmin | 1,024 elements | 1,177.0 | 409.8 | 2.87× faster |
| remainder | 3 elements | 388.2 | 135.1 | 2.87× faster |
| fabs | 1,024 elements | 1,756.2 | 610.7 | 2.88× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 9,692.3 | 3,368.7 | 2.88× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,296.0 | 450.0 | 2.88× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,248.5 | 433.5 | 2.88× faster |
| linspace: dtype=float64 | 512 samples | 5,292.8 | 1,836.3 | 2.88× faster |
| squared length | 1,024 elements | 662.4 | 229.8 | 2.88× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,289.5 | 446.5 | 2.89× faster |
| flip | 1,024 elements | 455.5 | 157.6 | 2.89× faster |
| hypot | 1,024 elements | 9,061.2 | 3,134.8 | 2.89× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 3,661.0 | 1,265.0 | 2.89× faster |
| interp | 3 elements | 875.3 | 302.3 | 2.90× faster |
| bitwise not | 1,024 elements | 563.9 | 194.7 | 2.90× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,361.0 | 1,505.0 | 2.90× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 696.0 | 240.0 | 2.90× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,440.0 | 496.5 | 2.90× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 699.0 | 241.0 | 2.90× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,363.5 | 470.0 | 2.90× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,323.0 | 456.0 | 2.90× faster |
| dot | 1,024 elements | 679.1 | 234.0 | 2.90× faster |
| Arguments: reshape copy | 8 × 3, float64 | 1,069.8 | 368.6 | 2.90× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,294.5 | 446.0 | 2.90× faster |
| Output reuse: isposinf | 512 × 3, float64 | 2,455.9 | 845.6 | 2.90× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 2,065.0 | 710.5 | 2.91× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,385.5 | 476.5 | 2.91× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,597.5 | 1,580.5 | 2.91× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,884.5 | 1,334.5 | 2.91× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,193.5 | 409.5 | 2.91× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,296.5 | 444.5 | 2.92× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,342.0 | 459.5 | 2.92× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 4,146.0 | 1,419.5 | 2.92× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 17,782.5 | 6,083.0 | 2.92× faster |
| arange | 1,024 elements | 675.2 | 230.8 | 2.93× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,483.7 | 507.0 | 2.93× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,300.0 | 443.5 | 2.93× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 705.5 | 240.5 | 2.93× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,245.5 | 424.5 | 2.93× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 1,229.1 | 418.9 | 2.93× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,088.5 | 1,052.0 | 2.94× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,923.0 | 1,676.5 | 2.94× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 758.0 | 258.0 | 2.94× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,653.5 | 1,243.5 | 2.94× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,675.5 | 1,250.0 | 2.94× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,261.5 | 429.0 | 2.94× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 4,635.0 | 1,576.0 | 2.94× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,210.5 | 411.0 | 2.95× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,287.5 | 437.0 | 2.95× faster |
| negative | 3 elements | 364.6 | 123.7 | 2.95× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 17,891.0 | 6,069.5 | 2.95× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 4,501.5 | 1,527.0 | 2.95× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,291.5 | 437.5 | 2.95× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,579.5 | 1,890.0 | 2.95× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,327.0 | 449.5 | 2.95× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,796.5 | 1,285.0 | 2.95× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,534.5 | 1,534.0 | 2.96× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 1,721.0 | 582.0 | 2.96× faster |
| linspace: dtype=bool | 512 samples | 6,064.2 | 2,049.4 | 2.96× faster |
| integer operator.invert | 3 elements, int64 | 376.1 | 127.1 | 2.96× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,910.0 | 982.5 | 2.96× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,497.5 | 505.5 | 2.96× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,314.0 | 443.0 | 2.97× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,229.0 | 414.0 | 2.97× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,344.0 | 452.5 | 2.97× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,747.0 | 1,261.0 | 2.97× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,313.5 | 442.0 | 2.97× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 3,527.0 | 1,185.5 | 2.98× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,493.0 | 501.5 | 2.98× faster |
| variable-count repeat | 512 elements, int64, reversed | 15,388.5 | 5,165.0 | 2.98× faster |
| variable-count repeat | 512 elements, int64, contiguous | 14,772.5 | 4,954.0 | 2.98× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 4,502.5 | 1,507.5 | 2.99× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,428.5 | 477.5 | 2.99× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,257.5 | 1,423.0 | 2.99× faster |
| Array method: prod | 3 elements | 616.0 | 205.8 | 2.99× faster |
| column stack | 3 elements | 1,697.3 | 566.9 | 2.99× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,284.5 | 1,096.5 | 3.00× faster |
| broadcast arrays | 1,024 elements | 1,062.5 | 353.9 | 3.00× faster |
| stack | 1,024 elements | 2,642.4 | 879.5 | 3.00× faster |
| sort | 3 elements, non-monotonic | 848.5 | 282.3 | 3.01× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,740.5 | 1,244.0 | 3.01× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,126.0 | 1,702.0 | 3.01× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,969.5 | 1,649.5 | 3.01× faster |
| random.rand | 3 elements | 525.5 | 174.4 | 3.01× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,915.5 | 1,630.0 | 3.02× faster |
| Arguments: clip bounds | 512 × 3, float64 | 2,522.6 | 836.3 | 3.02× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,542.0 | 1,505.0 | 3.02× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 4,423.5 | 1,465.0 | 3.02× faster |
| logical not | 1,024 elements | 1,068.5 | 353.6 | 3.02× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 3,801.5 | 1,258.0 | 3.02× faster |
| operator.matmul | 1,024 elements | 897.4 | 296.4 | 3.03× faster |
| Arguments: take clip | 8 × 3, float64 | 977.2 | 322.5 | 3.03× faster |
| integer operator.true divide | 3 elements, int64 | 845.3 | 278.7 | 3.03× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 3,581.5 | 1,180.5 | 3.03× faster |
| broadcast arrays | 3 elements | 1,075.3 | 353.8 | 3.04× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 748.0 | 246.0 | 3.04× faster |
| variable-count repeat | 512 elements, float64, contiguous | 14,740.5 | 4,843.5 | 3.04× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,838.5 | 1,260.0 | 3.05× faster |
| integer operator.invert | 1,024 elements, int64 | 591.7 | 194.2 | 3.05× faster |
| linspace: dtype=int64 | 512 samples | 6,772.1 | 2,221.1 | 3.05× faster |
| integer operator.absolute | 3 elements, int64 | 379.3 | 124.4 | 3.05× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,980.5 | 1,304.5 | 3.05× faster |
| variable-count repeat | 512 elements, float64, reversed | 15,605.5 | 5,114.0 | 3.05× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,309.5 | 429.0 | 3.05× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,371.5 | 449.0 | 3.05× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,351.0 | 442.0 | 3.06× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,879.5 | 1,268.0 | 3.06× faster |
| operator.right shift | 1,024 elements | 833.9 | 272.5 | 3.06× faster |
| expm1 | 1,024 elements | 7,443.7 | 2,432.3 | 3.06× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,260.0 | 411.5 | 3.06× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 1,118.9 | 364.8 | 3.07× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 4,430.0 | 1,443.5 | 3.07× faster |
| operator.left shift | 1,024 elements | 734.6 | 239.3 | 3.07× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 2,195.3 | 714.1 | 3.07× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 669.0 | 217.5 | 3.08× faster |
| Output reuse: floor divide | 512 × 3, float64 | 13,665.8 | 4,442.7 | 3.08× faster |
| integer operator.positive | 3 elements, int64 | 366.4 | 119.1 | 3.08× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 712.0 | 231.0 | 3.08× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 2,199.8 | 713.1 | 3.08× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,926.0 | 1,272.5 | 3.09× faster |
| Output reuse: divmod | 512 × 3, float64 | 14,938.1 | 4,841.4 | 3.09× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,951.5 | 1,280.0 | 3.09× faster |
| Array protocol: contains | 1,024 int64 elements | 1,753.4 | 567.9 | 3.09× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,991.0 | 1,291.5 | 3.09× faster |
| Output reuse: radians | 512 × 3, float64 | 2,390.2 | 773.4 | 3.09× faster |
| vstack | 3 elements | 1,941.4 | 627.9 | 3.09× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,864.5 | 1,249.5 | 3.09× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,271.5 | 411.0 | 3.09× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,940.0 | 1,271.5 | 3.10× faster |
| around.decimals | 1,024 elements | 3,869.6 | 1,248.1 | 3.10× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,327.0 | 428.0 | 3.10× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 21,567.5 | 6,950.0 | 3.10× faster |
| Arguments: take wrap | 8 × 3, float64 | 991.9 | 319.0 | 3.11× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,321.0 | 1,708.5 | 3.11× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 1,122.7 | 360.4 | 3.12× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 4,402.5 | 1,412.5 | 3.12× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,369.5 | 1,722.5 | 3.12× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 373.2 | 119.6 | 3.12× faster |
| round.decimals | 1,024 elements | 3,942.1 | 1,261.9 | 3.12× faster |
| flatnonzero | 3 elements | 929.0 | 296.9 | 3.13× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,096.0 | 1,309.0 | 3.13× faster |
| distance | 1,024 elements | 2,192.6 | 700.4 | 3.13× faster |
| in-place power | 1,024 elements | 809.0 | 258.0 | 3.14× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 7,391.0 | 2,357.0 | 3.14× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,294.1 | 412.3 | 3.14× faster |
| 2D vector negation | pre-existing rows | 363.9 | 115.9 | 3.14× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,374.0 | 1,711.0 | 3.14× faster |
| 3D vector unary plus | pre-existing rows | 377.9 | 120.2 | 3.14× faster |
| all | 1,024 elements | 1,983.9 | 630.2 | 3.15× faster |
| Array method: prod | 1,024 elements | 1,654.7 | 525.2 | 3.15× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,332.5 | 422.5 | 3.15× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 21,451.5 | 6,794.0 | 3.16× faster |
| 2D vector unary plus | pre-existing rows | 378.3 | 119.6 | 3.16× faster |
| fmin.different | 3 elements | 388.9 | 122.9 | 3.16× faster |
| Arguments: searchsorted right | 512 elements | 954.3 | 301.5 | 3.17× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,934.0 | 1,242.5 | 3.17× faster |
| isneginf | 1,024 elements | 1,749.1 | 552.3 | 3.17× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,904.8 | 601.3 | 3.17× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 18,262.0 | 5,761.5 | 3.17× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 18,289.0 | 5,765.0 | 3.17× faster |
| ix  | 1,024 elements | 1,922.4 | 605.5 | 3.17× faster |
| diag | 3 elements | 1,125.5 | 354.4 | 3.18× faster |
| nanmin | 1,024 elements, finite/NaN | 2,833.8 | 892.0 | 3.18× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,340.0 | 421.5 | 3.18× faster |
| array equiv | 3 elements | 1,524.7 | 478.5 | 3.19× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,813.0 | 1,193.5 | 3.19× faster |
| Output reuse: fmin | 8 × 3, float64 | 670.7 | 209.9 | 3.20× faster |
| array equal | 1,024 elements | 1,831.8 | 572.7 | 3.20× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 12,187.0 | 3,810.0 | 3.20× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 671.0 | 209.4 | 3.20× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 11,125.0 | 3,468.5 | 3.21× faster |
| deg2rad | 1,024 elements | 1,728.5 | 537.5 | 3.22× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 21,962.5 | 6,827.0 | 3.22× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,322.5 | 411.0 | 3.22× faster |
| Array method: sum | 1,024 elements | 793.8 | 246.4 | 3.22× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,210.0 | 375.5 | 3.22× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 11,333.0 | 3,516.0 | 3.22× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 3,651.5 | 1,132.0 | 3.23× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 2,854.4 | 884.1 | 3.23× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 2,340.6 | 724.8 | 3.23× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,349.0 | 417.5 | 3.23× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 11,237.5 | 3,477.0 | 3.23× faster |
| ix  | 3 elements | 1,891.1 | 585.1 | 3.23× faster |
| inner | 1,024 elements | 919.4 | 284.4 | 3.23× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 12,025.5 | 3,714.0 | 3.24× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 11,395.5 | 3,513.5 | 3.24× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 2,857.5 | 880.8 | 3.24× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,806.0 | 1,173.0 | 3.24× faster |
| linspace: retstep=True | 512 samples | 4,990.2 | 1,536.8 | 3.25× faster |
| radians | 1,024 elements | 1,745.9 | 537.6 | 3.25× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 669.0 | 205.6 | 3.25× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 11,116.0 | 3,413.0 | 3.26× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 11,075.0 | 3,398.5 | 3.26× faster |
| in-place power | 3 elements | 456.5 | 140.0 | 3.26× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 3,864.5 | 1,184.5 | 3.26× faster |
| bool | scalar 1,024 | 273.5 | 83.7 | 3.27× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 12,182.5 | 3,727.5 | 3.27× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,995.5 | 1,222.0 | 3.27× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 12,420.0 | 3,792.0 | 3.28× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 18,469.5 | 5,636.0 | 3.28× faster |
| diag | 32 elements | 1,455.5 | 443.6 | 3.28× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 6,256.0 | 1,906.0 | 3.28× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,931.0 | 1,501.5 | 3.28× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 4,003.0 | 1,217.0 | 3.29× faster |
| eye | 2 × 2 | 1,090.2 | 331.4 | 3.29× faster |
| Arguments: prod dtype | 512 × 3, float64 | 9,692.2 | 2,944.4 | 3.29× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,018.0 | 1,524.0 | 3.29× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,899.9 | 576.9 | 3.29× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,191.5 | 1,272.5 | 3.29× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,336.0 | 405.0 | 3.30× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 1,701.0 | 515.5 | 3.30× faster |
| bool | scalar 3 | 273.6 | 82.9 | 3.30× faster |
| log10 | 1,024 elements | 9,346.2 | 2,830.5 | 3.30× faster |
| 3D vector negation | pre-existing rows | 386.0 | 116.9 | 3.30× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,242.0 | 376.0 | 3.30× faster |
| cumsum | 1,024 elements | 3,871.9 | 1,169.7 | 3.31× faster |
| Output reuse: fmin | 512 × 3, float64 | 1,411.3 | 426.3 | 3.31× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,273.0 | 383.5 | 3.32× faster |
| moveaxis | 1 × 3 | 2,088.6 | 629.2 | 3.32× faster |
| integer operator.positive | 1,024 elements, int64 | 621.2 | 187.0 | 3.32× faster |
| vector norm: ord=0, axis=0 | 512 elements | 3,055.8 | 918.3 | 3.33× faster |
| Output reuse: fmax | 512 × 3, float64 | 1,408.6 | 422.9 | 3.33× faster |
| Array protocol: reversed | 1,024 int64 elements | 26,485.2 | 7,923.3 | 3.34× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 3,916.0 | 1,170.5 | 3.35× faster |
| moveaxis | 16 × 64 | 2,111.4 | 630.1 | 3.35× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,889.5 | 1,159.0 | 3.36× faster |
| Output reuse: fmax | 8 × 3, float64 | 686.0 | 204.2 | 3.36× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 4,710.0 | 1,401.5 | 3.36× faster |
| diff | 3 elements | 1,723.7 | 512.1 | 3.37× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,612.6 | 478.8 | 3.37× faster |
| Arguments: index range | 8 × 3, float64 | 2,129.2 | 631.6 | 3.37× faster |
| trace | 32 × 32 | 1,041.7 | 308.6 | 3.38× faster |
| Array method: min | 3 elements | 543.5 | 160.9 | 3.38× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,749.0 | 1,404.0 | 3.38× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 11,412.5 | 3,363.5 | 3.39× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 1,116.2 | 328.7 | 3.40× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,486.1 | 437.5 | 3.40× faster |
| Output reuse: expm1 | 512 × 3, float64 | 11,558.2 | 3,387.2 | 3.41× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 4,841.0 | 1,418.0 | 3.41× faster |
| Arguments: sort descending | 512 × 3, float64 | 11,623.4 | 3,399.6 | 3.42× faster |
| sum method: out | 8 × 4 × 3, float64 | 1,854.8 | 542.3 | 3.42× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,377.5 | 401.5 | 3.43× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 6,119.5 | 1,783.0 | 3.43× faster |
| Output reuse: log10 | 512 × 3, float64 | 13,631.9 | 3,960.6 | 3.44× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 11,326.5 | 3,283.0 | 3.45× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,870.0 | 1,411.5 | 3.45× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,470.5 | 1,295.5 | 3.45× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,697.0 | 1,360.0 | 3.45× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 10,531.0 | 3,047.0 | 3.46× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 11,532.0 | 3,335.5 | 3.46× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 10,731.5 | 3,103.5 | 3.46× faster |
| nanmax | 1,024 elements, finite/NaN | 2,851.3 | 824.4 | 3.46× faster |
| hstack | 1,024 elements | 1,926.6 | 556.9 | 3.46× faster |
| Output reuse: stack | 8 × 3, float64 | 2,268.3 | 655.1 | 3.46× faster |
| Output reuse: copysign | 8 × 3, float64 | 645.6 | 186.3 | 3.47× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 19,140.0 | 5,516.5 | 3.47× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,388.0 | 400.0 | 3.47× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,570.0 | 1,313.5 | 3.48× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,448.5 | 1,278.0 | 3.48× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 6,112.0 | 1,755.5 | 3.48× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 10,587.5 | 3,038.5 | 3.48× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 13,074.5 | 3,747.0 | 3.49× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 19,582.0 | 5,586.0 | 3.51× faster |
| Output reuse: round | 512 × 3, float64 | 1,374.8 | 392.0 | 3.51× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 13,210.0 | 3,766.0 | 3.51× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 13,042.5 | 3,718.0 | 3.51× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 5,000.0 | 1,423.0 | 3.51× faster |
| trace | 1 × 3 | 1,014.4 | 288.3 | 3.52× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 21,008.5 | 5,970.5 | 3.52× faster |
| sin | 1,024 elements | 6,831.0 | 1,940.1 | 3.52× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 11,664.5 | 3,312.0 | 3.52× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 10,748.0 | 3,048.5 | 3.53× faster |
| rollaxis | 16 × 64 | 621.7 | 176.3 | 3.53× faster |
| stack | 3 elements | 1,834.2 | 519.1 | 3.53× faster |
| Output reuse: argmax | 8 × 3, float64 | 925.5 | 261.8 | 3.54× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 13,321.0 | 3,764.5 | 3.54× faster |
| cross | 1,024 × 3 | 22,709.3 | 6,414.8 | 3.54× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,647.0 | 1,312.0 | 3.54× faster |
| Arguments: fromiter count | 512 Python integers | 10,267.8 | 2,896.1 | 3.55× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 19,870.0 | 5,602.5 | 3.55× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,807.5 | 1,919.0 | 3.55× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 3,539.5 | 996.6 | 3.55× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 21,449.0 | 6,036.5 | 3.55× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 10,981.0 | 3,089.5 | 3.55× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 19,633.0 | 5,523.5 | 3.55× faster |
| Output reuse: sin | 8 × 3, float64 | 1,257.2 | 353.6 | 3.56× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,546.0 | 1,278.0 | 3.56× faster |
| linspace: endpoint=False | 512 samples | 4,477.7 | 1,258.6 | 3.56× faster |
| rollaxis | 1 × 3 | 618.4 | 173.8 | 3.56× faster |
| sin out | 512 elements | 3,997.1 | 1,121.5 | 3.56× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,317.5 | 369.5 | 3.57× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,655.0 | 1,304.5 | 3.57× faster |
| logical or | 1,024 elements | 1,595.0 | 446.4 | 3.57× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 10,871.5 | 3,041.5 | 3.57× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 739.4 | 206.6 | 3.58× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 3,938.0 | 1,100.0 | 3.58× faster |
| Output reuse: minimum | 8 × 3, float64 | 668.8 | 186.8 | 3.58× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,564.0 | 1,272.0 | 3.59× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 2,169.1 | 604.5 | 3.59× faster |
| isposinf | 1,024 elements | 2,223.4 | 619.6 | 3.59× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,751.5 | 1,324.0 | 3.59× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,817.0 | 1,063.0 | 3.59× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 4,950.5 | 1,378.5 | 3.59× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 3,662.4 | 1,019.0 | 3.59× faster |
| Output reuse: minimum | 512 × 3, float64 | 1,406.2 | 391.2 | 3.59× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,590.0 | 1,274.0 | 3.60× faster |
| eye | 32 × 32 | 1,539.5 | 427.1 | 3.60× faster |
| ones like | 1,024 elements | 1,502.8 | 416.9 | 3.60× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 27,715.0 | 7,687.0 | 3.61× faster |
| Output reuse: maximum | 8 × 3, float64 | 668.6 | 185.4 | 3.61× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 1,164.0 | 322.3 | 3.61× faster |
| full like | 1,024 elements | 1,248.3 | 345.6 | 3.61× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,898.0 | 1,355.5 | 3.61× faster |
| Array method: max | 3 elements | 577.9 | 159.9 | 3.61× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 1,173.4 | 324.3 | 3.62× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,575.0 | 1,264.0 | 3.62× faster |
| cos | 1,024 elements | 7,578.6 | 2,091.1 | 3.62× faster |
| full | 1,024 elements | 1,097.5 | 302.8 | 3.62× faster |
| Output reuse: positive | 512 × 3, float64 | 1,015.5 | 280.1 | 3.63× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,853.0 | 1,062.5 | 3.63× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,575.0 | 1,259.5 | 3.63× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,837.0 | 1,331.0 | 3.63× faster |
| Output reuse: cos | 512 × 3, float64 | 10,660.2 | 2,932.4 | 3.64× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,593.0 | 1,538.5 | 3.64× faster |
| Output reuse: maximum | 512 × 3, float64 | 1,399.9 | 385.0 | 3.64× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,770.5 | 1,309.5 | 3.64× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,653.5 | 1,551.5 | 3.64× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,673.5 | 1,554.0 | 3.65× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 3,235.8 | 884.4 | 3.66× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,662.5 | 1,547.0 | 3.66× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 12,345.5 | 3,372.0 | 3.66× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,651.5 | 1,269.5 | 3.66× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 1,009.0 | 275.0 | 3.67× faster |
| Arguments: index tuple | 8 × 3, float64 | 1,655.8 | 450.5 | 3.68× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 3,556.7 | 963.7 | 3.69× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 21,752.0 | 5,888.5 | 3.69× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,612.5 | 1,248.0 | 3.70× faster |
| integer operator.multiply | 1,024 elements, int64 | 1,344.5 | 362.3 | 3.71× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 7,654.0 | 2,062.5 | 3.71× faster |
| fromiter | 1,024 elements | 19,882.4 | 5,356.4 | 3.71× faster |
| Array method: any | 3 elements | 1,190.7 | 320.7 | 3.71× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 7,341.0 | 1,977.0 | 3.71× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 1,934.7 | 520.9 | 3.71× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,639.5 | 1,516.0 | 3.72× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,522.5 | 1,211.0 | 3.73× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 12,355.5 | 3,308.0 | 3.74× faster |
| Array protocol: iter | 1,024 int64 elements | 29,464.7 | 7,883.3 | 3.74× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,693.5 | 1,253.5 | 3.74× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,158.5 | 1,642.0 | 3.75× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,065.5 | 1,347.0 | 3.76× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,256.5 | 334.0 | 3.76× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 12,483.5 | 3,307.5 | 3.77× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 12,532.5 | 3,318.0 | 3.78× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 861.7 | 228.1 | 3.78× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 807.2 | 213.4 | 3.78× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 1,544.5 | 408.0 | 3.79× faster |
| amin | 1,024 elements | 1,482.3 | 391.2 | 3.79× faster |
| linalg.norm | 1,024 elements | 1,209.4 | 318.8 | 3.79× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,745.0 | 1,250.5 | 3.79× faster |
| take | 1,024 elements | 2,420.2 | 636.3 | 3.80× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 19,843.0 | 5,209.5 | 3.81× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 20,097.5 | 5,274.5 | 3.81× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,677.0 | 1,227.0 | 3.81× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 605.6 | 158.7 | 3.82× faster |
| Output reuse: sin | 512 × 3, float64 | 10,311.2 | 2,698.7 | 3.82× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 8,216.5 | 2,150.0 | 3.82× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,090.0 | 1,331.0 | 3.82× faster |
| in-place bitwise and | 1,024 elements | 1,137.0 | 297.0 | 3.83× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 3,235.5 | 845.0 | 3.83× faster |
| Output reuse: degrees | 512 × 3, float64 | 2,384.4 | 622.4 | 3.83× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 5,078.5 | 1,325.0 | 3.83× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 4,896.0 | 1,276.5 | 3.84× faster |
| Output reuse: less equal | 8 × 3, float64 | 649.4 | 169.2 | 3.84× faster |
| Output reuse: not equal | 8 × 3, float64 | 648.0 | 168.7 | 3.84× faster |
| Arguments: searchsorted right | 8 elements | 931.6 | 242.3 | 3.84× faster |
| Output reuse: less | 8 × 3, float64 | 651.6 | 169.4 | 3.85× faster |
| clip | 1,024 elements | 2,287.8 | 593.9 | 3.85× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,188.0 | 1,086.5 | 3.85× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 3,640.2 | 943.3 | 3.86× faster |
| 2D vector addition | indexed row, tuple as right operand | 854.1 | 221.0 | 3.86× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,078.0 | 1,054.5 | 3.87× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 1,018.5 | 263.0 | 3.87× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,904.5 | 1,265.5 | 3.88× faster |
| Output reuse: logical not | 512 × 3, float64 | 1,497.2 | 385.6 | 3.88× faster |
| Output reuse: equal | 8 × 3, float64 | 649.6 | 167.3 | 3.88× faster |
| Output reuse: greater | 8 × 3, float64 | 643.4 | 165.6 | 3.89× faster |
| take | 3 elements | 994.9 | 255.4 | 3.90× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 5,637.5 | 1,446.0 | 3.90× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 20,649.0 | 5,295.0 | 3.90× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,048.0 | 1,294.0 | 3.90× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 19,676.0 | 5,040.0 | 3.90× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 815.6 | 208.7 | 3.91× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 842.3 | 215.2 | 3.91× faster |
| int64 | scalar 3 | 319.8 | 81.7 | 3.91× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 21,334.5 | 5,447.0 | 3.92× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,470.0 | 629.0 | 3.93× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,027.5 | 1,279.0 | 3.93× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 8,457.0 | 2,149.0 | 3.94× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,448.5 | 367.5 | 3.94× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,297.0 | 582.5 | 3.94× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,389.0 | 351.0 | 3.96× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,403.0 | 607.0 | 3.96× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 854.8 | 215.9 | 3.96× faster |
| Output reuse: tan | 512 × 3, float64 | 11,114.6 | 2,805.2 | 3.96× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 861.7 | 217.2 | 3.97× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 21,917.5 | 5,508.0 | 3.98× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 860.8 | 216.2 | 3.98× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,620.0 | 1,411.0 | 3.98× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,378.5 | 597.0 | 3.98× faster |
| in-place bitwise xor | 1,024 elements | 1,106.0 | 277.5 | 3.99× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,075.5 | 269.5 | 3.99× faster |
| degrees | 1,024 elements | 1,741.9 | 436.3 | 3.99× faster |
| 3D vector addition | indexed row, tuple as right operand | 891.8 | 223.1 | 4.00× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 8,148.0 | 2,034.0 | 4.01× faster |
| Output reuse: copysign | 512 × 3, float64 | 1,882.4 | 469.8 | 4.01× faster |
| outer | 1,024 elements | 12,468.6 | 3,110.1 | 4.01× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 7,622.0 | 1,900.0 | 4.01× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 871.7 | 217.0 | 4.02× faster |
| 3D vector addition | indexed row, tuple as left operand | 878.5 | 218.6 | 4.02× faster |
| rad2deg | 1,024 elements | 1,737.5 | 432.2 | 4.02× faster |
| Output reuse: greater equal | 8 × 3, float64 | 667.8 | 166.0 | 4.02× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 9,407.5 | 2,338.0 | 4.02× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,608.0 | 1,393.5 | 4.02× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 21,264.0 | 5,282.0 | 4.03× faster |
| 2D vector addition | indexed row, tuple as left operand | 872.0 | 216.6 | 4.03× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 872.7 | 216.5 | 4.03× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,466.5 | 611.5 | 4.03× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 13,453.8 | 3,331.7 | 4.04× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 20,440.0 | 5,061.5 | 4.04× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 20,770.5 | 5,137.5 | 4.04× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,375.0 | 340.0 | 4.04× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,322.0 | 573.5 | 4.05× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 5,468.5 | 1,350.5 | 4.05× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,375.0 | 585.5 | 4.06× faster |
| expand dims | 1,024 elements | 1,314.2 | 323.8 | 4.06× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 5,001.5 | 1,231.5 | 4.06× faster |
| broadcast shapes | 1,024 elements | 1,106.9 | 272.5 | 4.06× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,275.0 | 560.0 | 4.06× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 20,640.5 | 5,077.0 | 4.07× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,038.0 | 1,238.0 | 4.07× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 21,408.0 | 5,257.0 | 4.07× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 885.1 | 217.3 | 4.07× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 2,261.5 | 555.0 | 4.07× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 20,551.0 | 5,042.0 | 4.08× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 4,113.0 | 1,008.5 | 4.08× faster |
| expand dims | 3 elements | 1,320.8 | 323.8 | 4.08× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 21,018.5 | 5,149.5 | 4.08× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 21,158.0 | 5,181.5 | 4.08× faster |
| Output reuse: sum | 512 × 3, float64 | 8,925.2 | 2,183.0 | 4.09× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 21,061.5 | 5,145.5 | 4.09× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,750.5 | 915.5 | 4.10× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 873.5 | 213.0 | 4.10× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 5,506.0 | 1,342.5 | 4.10× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,371.0 | 334.0 | 4.10× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 21,069.5 | 5,126.5 | 4.11× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 900.0 | 218.9 | 4.11× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,869.5 | 941.0 | 4.11× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 2,493.2 | 605.6 | 4.12× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 2,826.7 | 686.5 | 4.12× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 22,052.0 | 5,352.0 | 4.12× faster |
| Array protocol: iter | 3 int64 elements | 572.1 | 138.8 | 4.12× faster |
| Arguments: stack axis | 512 × 3, float64 | 5,429.9 | 1,315.4 | 4.13× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 768.0 | 186.0 | 4.13× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 5,318.0 | 1,284.5 | 4.14× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,404.5 | 338.5 | 4.15× faster |
| broadcast shapes | 3 elements | 1,136.7 | 273.5 | 4.16× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 2,310.5 | 554.5 | 4.17× faster |
| amax | 1,024 elements | 1,452.4 | 348.5 | 4.17× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,451.0 | 588.0 | 4.17× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,343.5 | 562.0 | 4.17× faster |
| identity | 2 × 2 | 1,482.1 | 355.0 | 4.17× faster |
| Arguments: ones like shape | 8 × 3, float64 | 1,178.4 | 282.2 | 4.18× faster |
| Arguments: full like shape | 8 × 3, float64 | 1,203.2 | 288.0 | 4.18× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 1,180.7 | 282.6 | 4.18× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,840.2 | 440.3 | 4.18× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,386.0 | 331.5 | 4.18× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,519.5 | 602.5 | 4.18× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,389.5 | 332.0 | 4.19× faster |
| intp | scalar 1,024 | 339.8 | 81.1 | 4.19× faster |
| ravel multi index | 3 elements | 1,095.2 | 261.3 | 4.19× faster |
| tan | 1,024 elements | 8,148.8 | 1,944.1 | 4.19× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 891.5 | 212.5 | 4.20× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 6,694.5 | 1,595.5 | 4.20× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 4,973.0 | 1,184.0 | 4.20× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,398.5 | 332.5 | 4.21× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,393.0 | 568.5 | 4.21× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,398.5 | 569.5 | 4.21× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,360.0 | 560.0 | 4.21× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,409.5 | 571.5 | 4.22× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,159.5 | 1,223.5 | 4.22× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 917.5 | 217.5 | 4.22× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 724.6 | 171.7 | 4.22× faster |
| intp | scalar 3 | 346.1 | 81.9 | 4.23× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 889.7 | 209.6 | 4.24× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 2,693.7 | 633.4 | 4.25× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 1,090.5 | 256.0 | 4.26× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,460.0 | 342.5 | 4.26× faster |
| int64 | scalar 1,024 | 347.7 | 81.5 | 4.27× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,107.0 | 258.5 | 4.28× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,376.0 | 321.0 | 4.29× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,799.0 | 419.0 | 4.29× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 5,256.5 | 1,224.0 | 4.29× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,537.0 | 1,052.5 | 4.31× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,272.5 | 525.5 | 4.32× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 5,173.0 | 1,194.5 | 4.33× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 1,098.5 | 253.5 | 4.33× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,397.5 | 322.5 | 4.33× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,605.0 | 601.0 | 4.33× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,980.0 | 1,608.0 | 4.34× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,576.5 | 593.5 | 4.34× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,626.0 | 603.5 | 4.35× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 2,774.2 | 636.5 | 4.36× faster |
| full like | 3 elements | 936.7 | 214.9 | 4.36× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,376.0 | 315.0 | 4.37× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,417.0 | 552.0 | 4.38× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,635.5 | 601.0 | 4.39× faster |
| Arguments: std dtype | 512 × 3, float64 | 29,438.8 | 6,707.6 | 4.39× faster |
| identity | 32 × 32 | 1,975.5 | 449.1 | 4.40× faster |
| round | 1,024 elements | 1,221.7 | 277.1 | 4.41× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,432.5 | 551.0 | 4.41× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 1,084.5 | 245.5 | 4.42× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,407.0 | 544.5 | 4.42× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 3,281.1 | 742.0 | 4.42× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,105.5 | 250.0 | 4.42× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 5,581.0 | 1,260.0 | 4.43× faster |
| array | 1,024 elements | 30,104.4 | 6,792.5 | 4.43× faster |
| vecdot | 3 elements | 691.1 | 155.8 | 4.44× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,208.0 | 272.0 | 4.44× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 5,851.5 | 1,316.5 | 4.44× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 3,389.6 | 761.6 | 4.45× faster |
| Array method: any | 1,024 elements | 1,446.9 | 325.1 | 4.45× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 2,461.5 | 553.0 | 4.45× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 6,263.0 | 1,407.0 | 4.45× faster |
| around | 1,024 elements | 1,429.1 | 321.0 | 4.45× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 5,012.5 | 1,125.0 | 4.46× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,663.5 | 1,270.5 | 4.46× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,529.0 | 567.0 | 4.46× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 4,946.5 | 1,107.0 | 4.47× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 5,558.0 | 1,242.7 | 4.47× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,400.0 | 312.5 | 4.48× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,727.5 | 1,054.5 | 4.48× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 743.4 | 165.8 | 4.48× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,697.0 | 601.0 | 4.49× faster |
| Arguments: diff order axis | 8 × 3, float64 | 3,858.8 | 859.1 | 4.49× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,485.5 | 553.0 | 4.49× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,609.5 | 580.5 | 4.50× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 7,660.0 | 1,702.5 | 4.50× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,597.0 | 1,021.0 | 4.50× faster |
| integer pow | 1,024 elements, int64 | 2,386.3 | 529.8 | 4.50× faster |
| interp | 1,024 elements | 7,334.9 | 1,627.8 | 4.51× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,901.0 | 865.5 | 4.51× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 753.2 | 167.1 | 4.51× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,325.0 | 515.5 | 4.51× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 4,296.0 | 952.5 | 4.51× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,484.0 | 550.0 | 4.52× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,409.0 | 532.5 | 4.52× faster |
| determinant | 32 × 32 | 9,442.2 | 2,086.7 | 4.52× faster |
| in-place bitwise or | 1,024 elements | 1,118.0 | 247.0 | 4.53× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,471.0 | 545.5 | 4.53× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,420.5 | 533.5 | 4.54× faster |
| Output reuse: right shift | 8 × 3, int64 | 762.1 | 167.9 | 4.54× faster |
| integer power | 1,024 elements, int64 | 2,393.9 | 527.3 | 4.54× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 27,366.5 | 6,022.5 | 4.54× faster |
| linalg.det | 32 × 32 | 9,451.4 | 2,079.9 | 4.54× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,446.5 | 538.0 | 4.55× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 8,088.5 | 1,776.0 | 4.55× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,920.0 | 1,298.0 | 4.56× faster |
| Output reuse: remainder | 512 × 3, float64 | 12,087.0 | 2,649.3 | 4.56× faster |
| Output reuse: std | 512 × 3, float64 | 29,023.7 | 6,360.3 | 4.56× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,517.0 | 551.5 | 4.56× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,579.5 | 564.5 | 4.57× faster |
| 2D vector addition | existing row, tuple as right operand | 689.4 | 150.8 | 4.57× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 27,691.0 | 6,047.5 | 4.58× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,775.5 | 824.5 | 4.58× faster |
| matmul | 3 elements | 752.1 | 164.2 | 4.58× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,392.5 | 522.0 | 4.58× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,446.0 | 533.5 | 4.58× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 759.3 | 165.5 | 4.59× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,443.0 | 314.5 | 4.59× faster |
| positive | 1,024 elements | 842.9 | 183.7 | 4.59× faster |
| Output reuse: logical xor | 512 × 3, float64 | 1,988.0 | 432.7 | 4.59× faster |
| where | 3 elements | 791.6 | 172.2 | 4.60× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,517.0 | 547.5 | 4.60× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,423.5 | 526.5 | 4.60× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,520.5 | 547.5 | 4.60× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,599.5 | 564.5 | 4.60× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 5,091.5 | 1,105.0 | 4.61× faster |
| meshgrid | two 32-element vectors | 12,091.1 | 2,624.1 | 4.61× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,839.5 | 831.0 | 4.62× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,507.5 | 542.0 | 4.63× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 690.8 | 149.3 | 4.63× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,287.5 | 494.0 | 4.63× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,395.0 | 517.0 | 4.63× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,486.0 | 536.0 | 4.64× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 5,059.5 | 1,090.5 | 4.64× faster |
| nonzero | 1,024 elements | 2,966.4 | 638.7 | 4.64× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,348.0 | 505.0 | 4.65× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,456.0 | 528.0 | 4.65× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,443.5 | 525.0 | 4.65× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,558.0 | 549.5 | 4.66× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,505.5 | 538.0 | 4.66× faster |
| broadcast to | 1,024 elements | 2,136.2 | 458.6 | 4.66× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,539.0 | 545.0 | 4.66× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 5,801.5 | 1,244.5 | 4.66× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,306.0 | 280.0 | 4.66× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 5,689.5 | 1,219.0 | 4.67× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,488.0 | 532.5 | 4.67× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 3,319.1 | 710.2 | 4.67× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,599.0 | 555.5 | 4.68× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 943.0 | 201.5 | 4.68× faster |
| broadcast to | 3 elements | 2,147.0 | 458.2 | 4.69× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,646.0 | 564.5 | 4.69× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,137.0 | 242.5 | 4.69× faster |
| Output reuse: left shift | 8 × 3, int64 | 762.7 | 162.6 | 4.69× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,955.5 | 843.0 | 4.69× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,602.0 | 554.5 | 4.69× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 7,986.5 | 1,699.5 | 4.70× faster |
| 3D vector addition | existing row, tuple as right operand | 722.4 | 153.4 | 4.71× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,514.5 | 533.5 | 4.71× faster |
| flatnonzero | 1,024 elements | 3,440.8 | 729.9 | 4.71× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,398.0 | 508.0 | 4.72× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 4,978.0 | 1,054.0 | 4.72× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,493.0 | 527.5 | 4.73× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,430.5 | 514.0 | 4.73× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 3,759.5 | 794.5 | 4.73× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 4,150.0 | 877.0 | 4.73× faster |
| unique: return index | 512 elements | 14,322.2 | 3,026.5 | 4.73× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 688.7 | 145.5 | 4.73× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,452.0 | 518.0 | 4.73× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 4,885.0 | 1,031.5 | 4.74× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 4,446.5 | 938.5 | 4.74× faster |
| count nonzero | 1,024 elements | 822.6 | 173.6 | 4.74× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 990.0 | 208.5 | 4.75× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 2,298.5 | 484.0 | 4.75× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 9,885.3 | 2,081.2 | 4.75× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,362.0 | 497.0 | 4.75× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 5,756.0 | 1,210.0 | 4.76× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 6,083.0 | 1,278.5 | 4.76× faster |
| 2D vector addition | existing row, tuple as left operand | 690.9 | 144.9 | 4.77× faster |
| Arguments: index memoryview | 512 × 3, float64 | 7,493.4 | 1,567.6 | 4.78× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,536.0 | 530.5 | 4.78× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 2,554.0 | 534.0 | 4.78× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,035.5 | 216.5 | 4.78× faster |
| Output reuse: mean | 512 × 3, float64 | 11,042.7 | 2,308.6 | 4.78× faster |
| 2D vector subtraction | existing row, tuple as left operand | 689.7 | 144.1 | 4.79× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 26,267.3 | 5,469.4 | 4.80× faster |
| full | 3 elements | 815.4 | 169.7 | 4.80× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,090.5 | 1,265.5 | 4.81× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,377.5 | 494.0 | 4.81× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 4,449.5 | 924.5 | 4.81× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 7,178.5 | 1,490.0 | 4.82× faster |
| 2D vector subtraction | existing row, tuple as right operand | 686.1 | 142.2 | 4.82× faster |
| Output reuse: argmin | 512 × 3, float64 | 4,008.1 | 829.6 | 4.83× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 2,473.5 | 511.5 | 4.84× faster |
| integer operator.power | 1,024 elements, int64 | 2,521.2 | 520.8 | 4.84× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,161.0 | 239.5 | 4.85× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 696.9 | 143.7 | 4.85× faster |
| interp.unordered | 1,024 elements | 61,654.9 | 12,705.7 | 4.85× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,585.0 | 532.5 | 4.85× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,935.5 | 1,016.5 | 4.86× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 712.3 | 146.7 | 4.86× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 5,193.5 | 1,069.0 | 4.86× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,922.0 | 1,012.5 | 4.86× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,388.5 | 491.0 | 4.86× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,372.0 | 281.5 | 4.87× faster |
| Arguments: argsort descending | 512 × 3, float64 | 12,489.5 | 2,560.5 | 4.88× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,656.5 | 544.0 | 4.88× faster |
| 3D vector addition | existing row, tuple as left operand | 724.2 | 148.2 | 4.89× faster |
| Arguments: std ddof | 512 × 3, float64 | 29,119.6 | 5,954.8 | 4.89× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 722.0 | 147.6 | 4.89× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,174.0 | 240.0 | 4.89× faster |
| Output reuse: var | 512 × 3, float64 | 28,075.8 | 5,722.8 | 4.91× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,153.0 | 235.0 | 4.91× faster |
| 3D vector subtraction | existing row, tuple as left operand | 723.0 | 147.1 | 4.92× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 3,384.7 | 688.4 | 4.92× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 684.0 | 139.1 | 4.92× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 8,546.0 | 1,737.5 | 4.92× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 5,700.0 | 1,157.0 | 4.93× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 8,710.5 | 1,767.5 | 4.93× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,763.7 | 559.3 | 4.94× faster |
| outer | 3 elements | 1,740.3 | 351.7 | 4.95× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,629.5 | 932.0 | 4.97× faster |
| Arguments: var dtype | 512 × 3, float64 | 28,390.5 | 5,714.6 | 4.97× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,524.5 | 507.5 | 4.97× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 1,211.5 | 243.5 | 4.98× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,211.5 | 243.5 | 4.98× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 4,759.5 | 956.0 | 4.98× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,564.0 | 515.0 | 4.98× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,478.0 | 497.0 | 4.99× faster |
| Arguments: array split axis | 512 × 3, float64 | 5,185.2 | 1,037.4 | 5.00× faster |
| 3D vector subtraction | existing row, tuple as right operand | 721.3 | 144.2 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,532.0 | 506.0 | 5.00× faster |
| Output reuse: stack | 512 × 3, float64 | 7,183.2 | 1,435.5 | 5.00× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,479.5 | 495.5 | 5.00× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 5,870.0 | 1,172.5 | 5.01× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,652.5 | 1,127.5 | 5.01× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 4,187.5 | 833.0 | 5.03× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,370.0 | 272.5 | 5.03× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,576.5 | 909.5 | 5.03× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,284.5 | 255.0 | 5.04× faster |
| Output reuse: cumprod | 512 × 3, float64 | 8,609.2 | 1,709.0 | 5.04× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 982.5 | 195.0 | 5.04× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 708.5 | 140.6 | 5.04× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,592.0 | 514.0 | 5.04× faster |
| Arguments: array split axis | 8 × 3, float64 | 5,217.1 | 1,033.3 | 5.05× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,406.0 | 476.5 | 5.05× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,197.0 | 237.0 | 5.05× faster |
| Array protocol: repr | 1,024 int64 elements | 29,541.5 | 5,848.8 | 5.05× faster |
| repeat | 3 elements | 990.5 | 196.0 | 5.05× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,428.0 | 282.5 | 5.05× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 4,768.5 | 942.5 | 5.06× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,734.0 | 935.5 | 5.06× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,513.5 | 496.5 | 5.06× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 5,998.5 | 1,184.0 | 5.07× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,171.5 | 230.5 | 5.08× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 7,946.5 | 1,563.5 | 5.08× faster |
| integer operator.matmul | 3 elements, int64 | 738.4 | 144.9 | 5.10× faster |
| linspace | 1,024 elements | 5,112.2 | 1,002.8 | 5.10× faster |
| Arguments: var ddof | 512 × 3, float64 | 27,971.0 | 5,484.0 | 5.10× faster |
| Arguments: prod dtype | 8 × 3, float64 | 2,171.7 | 425.7 | 5.10× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 1,199.5 | 235.0 | 5.10× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,848.0 | 1,142.5 | 5.12× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,395.0 | 467.5 | 5.12× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,352.5 | 459.0 | 5.13× faster |
| prod | 1,024 elements | 2,368.3 | 460.8 | 5.14× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 4,941.0 | 960.5 | 5.14× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 6,592.0 | 1,274.0 | 5.17× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 4,937.5 | 948.0 | 5.21× faster |
| bincount | 1,024 elements | 1,404.9 | 269.6 | 5.21× faster |
| Array method: mean | 1,024 elements | 2,293.4 | 439.2 | 5.22× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,486.0 | 474.0 | 5.24× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 2,291.5 | 436.5 | 5.25× faster |
| zeros like: dtype=bool | 8 elements | 1,056.0 | 200.9 | 5.26× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,311.5 | 249.0 | 5.27× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 4,039.6 | 764.5 | 5.28× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,384.0 | 451.0 | 5.29× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,374.5 | 449.0 | 5.29× faster |
| Output reuse: argmax | 512 × 3, float64 | 4,928.2 | 930.9 | 5.29× faster |
| arctan2 | 1,024 elements | 16,698.3 | 3,148.6 | 5.30× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,979.5 | 1,119.5 | 5.34× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,275.5 | 426.0 | 5.34× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 7,216.5 | 1,345.5 | 5.36× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 4,324.0 | 805.0 | 5.37× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,342.0 | 435.5 | 5.38× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 41,220.0 | 7,654.0 | 5.39× faster |
| sum function: out | 8 × 4 × 3, float64 | 2,719.0 | 504.8 | 5.39× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,397.5 | 444.0 | 5.40× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 5,298.3 | 980.9 | 5.40× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,416.5 | 261.5 | 5.42× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,417.5 | 261.5 | 5.42× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,480.5 | 457.5 | 5.42× faster |
| zeros like: dtype=bool | 512 elements | 1,121.0 | 206.6 | 5.43× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,462.0 | 453.0 | 5.43× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 4,815.0 | 885.0 | 5.44× faster |
| repeat | 1,024 elements | 3,010.0 | 552.5 | 5.45× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,365.5 | 434.0 | 5.45× faster |
| in-place bitwise and | 3 elements | 872.5 | 160.0 | 5.45× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,394.0 | 439.0 | 5.45× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,380.5 | 436.5 | 5.45× faster |
| split | 1,024 elements | 6,616.2 | 1,211.7 | 5.46× faster |
| meshgrid | two 3-element vectors | 10,820.4 | 1,981.5 | 5.46× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,262.0 | 414.0 | 5.46× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 5,262.0 | 961.5 | 5.47× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 5,041.0 | 921.0 | 5.47× faster |
| array split | 1,024 elements | 6,096.8 | 1,111.4 | 5.49× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,325.0 | 423.5 | 5.49× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,271.5 | 413.5 | 5.49× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 4,381.0 | 797.0 | 5.50× faster |
| Arguments: interp period | 8 elements | 9,093.6 | 1,654.0 | 5.50× faster |
| sinh | 1,024 elements | 13,993.1 | 2,545.1 | 5.50× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 11,481.0 | 2,082.5 | 5.51× faster |
| Array method: sum | 3 elements | 570.7 | 103.1 | 5.54× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,512.0 | 453.5 | 5.54× faster |
| zeros like: dtype=int | 8 elements | 1,057.6 | 190.7 | 5.55× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,383.5 | 429.5 | 5.55× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 6,780.5 | 1,221.0 | 5.55× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 4,688.0 | 842.5 | 5.56× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,320.5 | 415.5 | 5.58× faster |
| in-place left shift | 3 elements | 894.0 | 160.0 | 5.59× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 3,989.0 | 713.5 | 5.59× faster |
| zeros like: dtype=float | 8 elements | 1,076.6 | 192.4 | 5.60× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,408.5 | 430.0 | 5.60× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,548.5 | 453.0 | 5.63× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,430.5 | 431.5 | 5.63× faster |
| Array method: all | 3 elements | 994.5 | 176.5 | 5.63× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,754.5 | 842.0 | 5.65× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 3,213.2 | 568.3 | 5.65× faster |
| in-place mod | 3 elements | 878.5 | 155.0 | 5.67× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,776.0 | 842.5 | 5.67× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,632.5 | 464.0 | 5.67× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 40,778.0 | 7,154.5 | 5.70× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 5,266.5 | 924.0 | 5.70× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 6,779.0 | 1,187.0 | 5.71× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,906.5 | 859.0 | 5.71× faster |
| Output reuse: round | 8 × 3, float64 | 934.2 | 163.4 | 5.72× faster |
| array split | 3 elements | 5,280.2 | 920.9 | 5.73× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 1,380.0 | 240.3 | 5.74× faster |
| split | 3 elements | 5,852.0 | 1,015.5 | 5.76× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 2,599.1 | 448.5 | 5.80× faster |
| zeros like: dtype=int | 512 elements | 1,291.7 | 222.8 | 5.80× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 2,331.0 | 402.0 | 5.80× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,434.5 | 247.0 | 5.81× faster |
| Output reuse: fabs | 512 × 3, float64 | 2,400.4 | 413.2 | 5.81× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,497.0 | 426.5 | 5.85× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,298.5 | 392.5 | 5.86× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,339.5 | 399.0 | 5.86× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,610.5 | 445.0 | 5.87× faster |
| zeros like: dtype=float | 512 elements | 1,318.8 | 224.7 | 5.87× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,967.5 | 846.0 | 5.87× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,380.0 | 235.0 | 5.87× faster |
| Output reuse: sinh | 512 × 3, float64 | 21,045.3 | 3,581.2 | 5.88× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,387.0 | 405.0 | 5.89× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,302.0 | 390.0 | 5.90× faster |
| Output reuse: hypot | 512 × 3, float64 | 12,540.8 | 2,123.9 | 5.90× faster |
| Output reuse: cumsum | 512 × 3, float64 | 8,376.6 | 1,411.7 | 5.93× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 2,858.7 | 481.5 | 5.94× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,389.0 | 233.5 | 5.95× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 7,970.0 | 1,338.5 | 5.95× faster |
| argsort | 3 elements, non-monotonic | 1,207.0 | 202.7 | 5.95× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 6,212.0 | 1,042.0 | 5.96× faster |
| searchsorted | 3 elements | 1,006.7 | 167.3 | 6.02× faster |
| around | 3 elements | 1,049.4 | 174.3 | 6.02× faster |
| in-place bitwise xor | 3 elements | 862.0 | 143.0 | 6.03× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 9,188.5 | 1,522.5 | 6.04× faster |
| operator.matmul | 3 elements | 784.6 | 129.5 | 6.06× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 2,316.0 | 382.0 | 6.06× faster |
| in-place right shift | 3 elements | 870.5 | 143.5 | 6.07× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 4,322.0 | 711.0 | 6.08× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 962.6 | 158.3 | 6.08× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 3,544.5 | 582.0 | 6.09× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 2,648.5 | 434.6 | 6.09× faster |
| Output reuse: positive | 8 × 3, float64 | 892.0 | 146.2 | 6.10× faster |
| Output reuse: abs | 8 × 3, float64 | 904.0 | 148.0 | 6.11× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 7,972.5 | 1,301.5 | 6.13× faster |
| Arguments: clip aliases | 8 × 3, float64 | 2,208.4 | 359.7 | 6.14× faster |
| sum | 1,024 elements | 1,576.1 | 256.0 | 6.16× faster |
| in-place bitwise or | 3 elements | 874.5 | 142.0 | 6.16× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 3,656.5 | 593.5 | 6.16× faster |
| argmax | 3 elements | 945.2 | 153.3 | 6.17× faster |
| ptp | 3 elements | 2,043.7 | 330.2 | 6.19× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 26,267.0 | 4,241.0 | 6.19× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 4,938.9 | 794.6 | 6.22× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 6,876.0 | 1,106.0 | 6.22× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 3,528.5 | 567.0 | 6.22× faster |
| Output reuse: take | 512 × 3, float64 | 3,642.4 | 584.6 | 6.23× faster |
| 2D vector cross product | pre-existing rows | 452.4 | 72.5 | 6.24× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 26,429.5 | 4,224.5 | 6.26× faster |
| Output reuse: negative | 8 × 3, float64 | 938.9 | 149.7 | 6.27× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,811.9 | 288.6 | 6.28× faster |
| isclose | 1,024 elements | 17,703.5 | 2,816.4 | 6.29× faster |
| interp.periodic | 3 elements | 9,649.6 | 1,532.6 | 6.30× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 5,990.9 | 944.0 | 6.35× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 18,520.5 | 2,904.6 | 6.38× faster |
| Output reuse: vecdot | 512 × 3, float64 | 4,743.8 | 743.6 | 6.38× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,734.1 | 271.7 | 6.38× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,217.5 | 347.0 | 6.39× faster |
| hstack | 3 elements | 1,221.9 | 191.0 | 6.40× faster |
| argmin | 3 elements | 949.1 | 148.2 | 6.40× faster |
| Array method: mean | 3 elements | 1,935.2 | 300.5 | 6.44× faster |
| Output reuse: clip | 8 × 3, float64 | 4,340.2 | 673.8 | 6.44× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 67,838.9 | 10,530.2 | 6.44× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,434.5 | 375.0 | 6.49× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 67,682.4 | 10,377.0 | 6.52× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 4,066.5 | 622.3 | 6.53× faster |
| tile | 1,024 elements | 2,924.0 | 447.2 | 6.54× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 6,862.5 | 1,040.5 | 6.60× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 7,742.5 | 1,173.5 | 6.60× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 7,753.5 | 1,165.5 | 6.65× faster |
| round | 3 elements | 896.2 | 133.6 | 6.71× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 11,365.0 | 1,692.0 | 6.72× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,218.0 | 329.0 | 6.74× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,901.5 | 430.0 | 6.75× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 9,481.5 | 1,404.0 | 6.75× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,288.5 | 335.0 | 6.83× faster |
| Output reuse: amin | 512 × 3, float64 | 18,899.4 | 2,759.0 | 6.85× faster |
| mod | 1,024 elements | 8,079.1 | 1,174.2 | 6.88× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,856.1 | 269.4 | 6.89× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 2,812.5 | 408.0 | 6.89× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,575.0 | 373.5 | 6.89× faster |
| zeros like | 1,024 elements | 1,245.4 | 179.8 | 6.93× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,404.0 | 347.0 | 6.93× faster |
| ravel multi index | 1,024 elements | 5,817.3 | 838.5 | 6.94× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 4,174.2 | 599.0 | 6.97× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,428.7 | 204.7 | 6.98× faster |
| remainder | 1,024 elements | 8,075.9 | 1,154.9 | 6.99× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,286.5 | 325.5 | 7.02× faster |
| mean method: out | 8 × 4 × 3, float64 | 4,143.2 | 588.6 | 7.04× faster |
| Output reuse: logical and | 8 × 3, float64 | 1,765.2 | 250.5 | 7.05× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,143.0 | 303.0 | 7.07× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 17,646.5 | 2,485.5 | 7.10× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,356.5 | 331.5 | 7.11× faster |
| Output reuse: logical and | 512 × 3, float64 | 3,583.0 | 503.0 | 7.12× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 61,544.8 | 8,631.0 | 7.13× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,338.5 | 326.0 | 7.17× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 9,010.0 | 1,253.0 | 7.19× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,768.0 | 384.5 | 7.20× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,258.5 | 313.0 | 7.22× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 62,575.1 | 8,634.5 | 7.25× faster |
| ones | 3 elements | 800.2 | 110.3 | 7.25× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,787.0 | 384.0 | 7.26× faster |
| inner | 3 elements | 847.1 | 116.2 | 7.29× faster |
| cumsum | 3 elements | 1,325.1 | 181.6 | 7.30× faster |
| Output reuse: take | 8 × 3, float64 | 1,602.4 | 219.2 | 7.31× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,935.5 | 401.5 | 7.31× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,220.0 | 301.5 | 7.36× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,948.5 | 399.5 | 7.38× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 4,172.2 | 564.5 | 7.39× faster |
| var | 1,024 elements | 10,455.5 | 1,409.7 | 7.42× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 2,505.5 | 337.0 | 7.43× faster |
| nansum | 1,024 elements, finite/NaN | 7,541.8 | 1,011.4 | 7.46× faster |
| clip | 3 elements | 1,794.4 | 240.4 | 7.46× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,433.5 | 325.0 | 7.49× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,226.0 | 297.0 | 7.49× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,898.0 | 386.5 | 7.50× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,365.0 | 315.0 | 7.51× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,204.0 | 293.5 | 7.51× faster |
| ones like | 3 elements | 1,219.8 | 161.8 | 7.54× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,526.0 | 333.0 | 7.59× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,290.5 | 301.5 | 7.60× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,304.0 | 302.0 | 7.63× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,670.0 | 348.0 | 7.67× faster |
| 3D vector dot product | pre-existing rows | 540.5 | 70.2 | 7.70× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,681.5 | 348.0 | 7.71× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,289.5 | 297.0 | 7.71× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,424.5 | 314.5 | 7.71× faster |
| std | 1,024 elements | 11,297.8 | 1,459.7 | 7.74× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 4,560.1 | 587.3 | 7.76× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 15,554.5 | 2,000.5 | 7.78× faster |
| Output reuse: argmin | 8 × 3, float64 | 2,041.1 | 262.3 | 7.78× faster |
| 2D vector dot product | pre-existing rows | 543.2 | 69.6 | 7.80× faster |
| unique: return index, return counts, return inverse | 512 elements | 31,430.9 | 4,020.1 | 7.82× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,821.5 | 359.5 | 7.85× faster |
| dot | 3 elements | 540.8 | 68.9 | 7.85× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,968.0 | 377.0 | 7.87× faster |
| zeros like | 3 elements | 928.3 | 117.8 | 7.88× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,322.0 | 294.0 | 7.90× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,446.5 | 309.0 | 7.92× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,921.5 | 368.5 | 7.93× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,417.3 | 178.7 | 7.93× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 26,186.0 | 3,294.0 | 7.95× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 21,592.5 | 2,714.5 | 7.95× faster |
| unique: return index | 8 elements | 4,500.3 | 565.5 | 7.96× faster |
| mean | 1,024 elements | 2,607.6 | 327.5 | 7.96× faster |
| Output reuse: logical xor | 8 × 3, float64 | 1,891.7 | 236.4 | 8.00× faster |
| Arguments: unique options | 512 elements | 30,956.0 | 3,868.0 | 8.00× faster |
| Output reuse: nansum | 512 × 3, float64 | 12,929.8 | 1,614.5 | 8.01× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,897.0 | 360.5 | 8.04× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,954.0 | 367.5 | 8.04× faster |
| Output reuse: amax | 512 × 3, float64 | 18,868.9 | 2,343.2 | 8.05× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 10,319.0 | 1,280.0 | 8.06× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,356.0 | 292.0 | 8.07× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 15,222.5 | 1,880.5 | 8.09× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 2,500.5 | 308.5 | 8.11× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 8,084.5 | 996.0 | 8.12× faster |
| Output reuse: all | 8 × 3, float64 | 1,995.1 | 244.2 | 8.17× faster |
| indices | 2 × 2 | 2,565.7 | 313.4 | 8.19× faster |
| random.uniform | 3 elements | 1,759.8 | 214.1 | 8.22× faster |
| Output reuse: amax | 8 × 3, float64 | 2,215.8 | 269.2 | 8.23× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,895.5 | 351.5 | 8.24× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 4,699.0 | 567.0 | 8.29× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,269.0 | 273.5 | 8.30× faster |
| Output reuse: nanmin | 512 × 3, float64 | 19,874.3 | 2,392.5 | 8.31× faster |
| operator.divmod | 1,024 elements | 10,136.3 | 1,218.0 | 8.32× faster |
| linspace: dtype=int64 | 8 samples | 5,446.9 | 650.0 | 8.38× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,325.5 | 277.0 | 8.40× faster |
| sort | 1,024 elements, non-monotonic, repeated | 20,319.9 | 2,413.7 | 8.42× faster |
| isneginf | 3 elements | 1,292.2 | 153.3 | 8.43× faster |
| Output reuse: isneginf | 8 × 3, float64 | 1,259.4 | 149.3 | 8.44× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,154.0 | 255.0 | 8.45× faster |
| mean function: out | 8 × 4 × 3, float64 | 4,647.1 | 549.8 | 8.45× faster |
| integer divmod | 1,024 elements, int64 | 10,129.2 | 1,197.1 | 8.46× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,195.5 | 377.5 | 8.46× faster |
| linalg.det | 3 × 3 | 2,233.4 | 262.9 | 8.50× faster |
| determinant | 3 × 3 | 2,235.3 | 263.1 | 8.50× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,546.0 | 299.0 | 8.52× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 8,583.3 | 1,004.1 | 8.55× faster |
| Output reuse: nanmax | 512 × 3, float64 | 19,857.5 | 2,321.4 | 8.55× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,536.0 | 296.0 | 8.57× faster |
| diagflat | 32 elements | 4,533.4 | 528.2 | 8.58× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,494.5 | 290.0 | 8.60× faster |
| unique with inverse indices | 512 elements, int64, reversed | 28,547.0 | 3,306.5 | 8.63× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 2,192.0 | 253.0 | 8.66× faster |
| any | 3 elements | 1,834.0 | 211.6 | 8.67× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,513.5 | 289.0 | 8.70× faster |
| Output reuse: sum | 8 × 3, float64 | 2,332.6 | 267.7 | 8.71× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,156.0 | 362.0 | 8.72× faster |
| Arguments: index memoryview | 8 × 3, float64 | 1,632.4 | 187.0 | 8.73× faster |
| prod | 3 elements | 1,312.6 | 149.6 | 8.77× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,234.0 | 254.0 | 8.80× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 25,419.7 | 2,889.6 | 8.80× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 5,342.7 | 606.4 | 8.81× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,943.5 | 330.5 | 8.91× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,999.5 | 335.0 | 8.95× faster |
| diagflat | 3 elements | 3,939.6 | 437.5 | 9.00× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 4,750.0 | 526.1 | 9.03× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 9,821.0 | 1,086.5 | 9.04× faster |
| squared length | 3 elements | 580.2 | 64.0 | 9.07× faster |
| linspace: dtype=bool | 8 samples | 5,028.1 | 550.0 | 9.14× faster |
| linspace: dtype=float64 | 8 samples | 4,708.2 | 515.0 | 9.14× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,365.0 | 258.5 | 9.15× faster |
| 3D vector squared length | pre-existing rows | 594.6 | 64.9 | 9.16× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 2,536.0 | 275.5 | 9.21× faster |
| cumprod | 3 elements | 1,279.5 | 138.9 | 9.21× faster |
| Output reuse: cumsum | 8 × 3, float64 | 4,370.5 | 473.7 | 9.23× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 20,614.3 | 2,230.6 | 9.24× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 20,015.9 | 2,163.7 | 9.25× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 9,049.7 | 977.7 | 9.26× faster |
| 2D vector squared length | pre-existing rows | 597.1 | 64.5 | 9.26× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 28,016.0 | 3,018.0 | 9.28× faster |
| Arguments: sort descending | 8 × 3, float64 | 2,499.0 | 268.9 | 9.29× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,385.0 | 255.5 | 9.33× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,410.5 | 258.0 | 9.34× faster |
| Output reuse: all | 512 × 3, float64 | 8,300.5 | 887.3 | 9.35× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 19,992.6 | 2,136.7 | 9.36× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,805.6 | 192.7 | 9.37× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,427.0 | 255.5 | 9.50× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,104.0 | 326.0 | 9.52× faster |
| linspace: endpoint=False | 8 samples | 3,770.5 | 390.5 | 9.66× faster |
| Output reuse: prod | 512 × 3, float64 | 8,585.2 | 886.8 | 9.68× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 1,928.2 | 194.7 | 9.90× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,762.3 | 177.8 | 9.91× faster |
| any | 1,024 elements | 2,143.9 | 211.7 | 10.13× faster |
| Output reuse: any | 512 × 3, float64 | 7,497.7 | 735.1 | 10.20× faster |
| linspace: retstep=True | 8 samples | 4,342.1 | 416.4 | 10.43× faster |
| allclose | 1,024 elements | 19,648.6 | 1,878.4 | 10.46× faster |
| isposinf | 3 elements | 1,592.3 | 151.7 | 10.50× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 10,123.0 | 962.0 | 10.52× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,586.3 | 150.7 | 10.53× faster |
| vector norm: ord=3, axis=0 | 8 elements | 3,690.0 | 350.4 | 10.53× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 6,089.6 | 573.6 | 10.62× faster |
| linalg.norm | 3 elements | 1,054.7 | 98.2 | 10.74× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 2,777.0 | 258.1 | 10.76× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 3,724.1 | 344.1 | 10.82× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,205.5 | 569.0 | 10.91× faster |
| Output reuse: nanmax | 8 × 3, float64 | 3,005.8 | 273.7 | 10.98× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 63,089.1 | 5,717.2 | 11.03× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 64,154.5 | 5,749.6 | 11.16× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 26,096.5 | 2,335.5 | 11.17× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 15,252.0 | 1,353.0 | 11.27× faster |
| amax | 3 elements | 1,256.1 | 110.5 | 11.37× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 12,125.0 | 1,066.0 | 11.37× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 12,318.5 | 1,079.0 | 11.42× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 15,253.0 | 1,336.0 | 11.42× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 12,071.0 | 1,055.0 | 11.44× faster |
| sum | 3 elements | 1,306.4 | 113.4 | 11.52× faster |
| amin | 3 elements | 1,261.0 | 108.9 | 11.58× faster |
| unique with inverse indices | 512 elements, float64, reversed | 27,995.0 | 2,411.0 | 11.61× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 18,039.4 | 1,535.0 | 11.75× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 11,879.5 | 1,008.0 | 11.79× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,538.0 | 384.0 | 11.82× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 68,877.8 | 5,728.4 | 12.02× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,791.0 | 398.0 | 12.04× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 69,155.7 | 5,717.4 | 12.10× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 12,907.0 | 1,058.5 | 12.19× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 12,878.0 | 1,056.0 | 12.20× faster |
| mean | 3 elements | 2,272.9 | 185.5 | 12.25× faster |
| tile | 3 elements | 2,436.2 | 194.6 | 12.52× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 13,034.0 | 1,035.0 | 12.59× faster |
| integer remainder | 1,024 elements, int64 | 8,397.7 | 658.7 | 12.75× faster |
| argwhere | 3 elements | 1,867.9 | 146.4 | 12.76× faster |
| integer mod | 1,024 elements, int64 | 8,414.8 | 659.3 | 12.76× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 4,480.5 | 350.0 | 12.80× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 13,027.0 | 1,017.0 | 12.81× faster |
| unique: axis=0, return counts | 512 × 2 | 194,322.0 | 15,095.8 | 12.87× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 15,427.2 | 1,185.7 | 13.01× faster |
| 2D vector length (norm) | pre-existing rows | 1,035.9 | 79.5 | 13.03× faster |
| integer floor divide | 1,024 elements, int64 | 8,359.2 | 637.1 | 13.12× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 60,879.5 | 4,639.3 | 13.12× faster |
| integer operator.remainder | 1,024 elements, int64 | 8,513.9 | 646.6 | 13.17× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 60,952.4 | 4,626.1 | 13.18× faster |
| 3D vector length (norm) | pre-existing rows | 1,064.2 | 80.6 | 13.20× faster |
| nansum | 3 elements, finite/NaN | 3,930.2 | 295.4 | 13.30× faster |
| all | 3 elements | 1,657.9 | 124.6 | 13.31× faster |
| roll | 1,024 elements | 6,998.4 | 524.8 | 13.34× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 61,450.3 | 4,594.9 | 13.37× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,068.5 | 378.5 | 13.39× faster |
| operator.floordiv | 1,024 elements | 8,309.6 | 613.4 | 13.55× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,606.0 | 338.5 | 13.61× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 63,687.0 | 4,679.2 | 13.61× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 12,361.1 | 908.0 | 13.61× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,567.5 | 334.0 | 13.68× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 63,879.0 | 4,649.4 | 13.74× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 14,878.5 | 1,079.5 | 13.78× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 63,696.3 | 4,617.9 | 13.79× faster |
| unique: axis=0, return index | 512 × 2 | 205,470.5 | 14,845.4 | 13.84× faster |
| 3D vector distance | pre-existing rows | 1,556.6 | 112.4 | 13.85× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 63,695.2 | 4,592.1 | 13.87× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 14,936.0 | 1,072.0 | 13.93× faster |
| 3D vector squared distance | pre-existing rows | 1,022.5 | 73.0 | 14.01× faster |
| distance | 3 elements | 1,563.9 | 111.6 | 14.01× faster |
| 2D vector squared distance | pre-existing rows | 1,018.6 | 72.6 | 14.03× faster |
| random.seed | seed value | 1,381.6 | 98.3 | 14.05× faster |
| 2D vector distance | pre-existing rows | 1,575.0 | 110.9 | 14.20× faster |
| Output reuse: logical or | 512 × 3, float64 | 2,865.9 | 201.6 | 14.22× faster |
| vector norm: ord=0, axis=0 | 8 elements | 2,406.9 | 169.3 | 14.22× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 11,233.5 | 788.0 | 14.26× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 270,635.4 | 18,951.6 | 14.28× faster |
| squared distance | 3 elements | 1,022.7 | 71.6 | 14.28× faster |
| linspace: array endpoints, axis=1 | 512 samples | 22,563.8 | 1,577.7 | 14.30× faster |
| unravel index | 1,024 elements | 15,453.1 | 1,067.2 | 14.48× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 11,760.0 | 809.0 | 14.54× faster |
| Output reuse: ptp | 512 × 3, float64 | 36,729.1 | 2,492.6 | 14.74× faster |
| normalize | 3 elements | 1,745.6 | 118.4 | 14.74× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 227,594.7 | 15,339.3 | 14.84× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 28,778.5 | 1,935.5 | 14.87× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 28,779.0 | 1,926.0 | 14.94× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 11,286.5 | 754.5 | 14.96× faster |
| mean method: out | 512 × 4 × 3, float64 | 61,836.4 | 4,120.5 | 15.01× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 61,956.9 | 4,109.7 | 15.08× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 11,282.0 | 739.5 | 15.26× faster |
| mean function: out | 512 × 4 × 3, float64 | 62,077.9 | 4,065.7 | 15.27× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 62,179.4 | 4,053.5 | 15.34× faster |
| 3D vector normalization | pre-existing rows | 1,833.5 | 119.4 | 15.36× faster |
| 2D vector normalization | pre-existing rows | 1,817.4 | 118.3 | 15.36× faster |
| sum function: out | 512 × 4 × 3, float64 | 58,469.5 | 3,747.3 | 15.60× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 12,222.0 | 783.0 | 15.61× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 2,988.2 | 190.8 | 15.66× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,764.0 | 366.5 | 15.73× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 5,276.0 | 333.5 | 15.82× faster |
| random.randint | 3 elements | 4,330.4 | 273.6 | 15.83× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,006.5 | 379.0 | 15.85× faster |
| linspace | 3 elements | 4,023.0 | 253.5 | 15.87× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 74,525.2 | 4,689.7 | 15.89× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 3,966.5 | 249.0 | 15.93× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 12,386.5 | 774.5 | 15.99× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 3,844.0 | 233.5 | 16.46× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 4,109.5 | 249.5 | 16.47× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 12,236.5 | 741.5 | 16.50× faster |
| unique: return counts | 8 elements | 8,433.3 | 498.2 | 16.93× faster |
| unique | 1,024 elements | 9,999.6 | 588.7 | 16.99× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 12,427.5 | 731.5 | 16.99× faster |
| roll | 3 elements | 6,290.3 | 364.8 | 17.24× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,618.0 | 324.0 | 17.34× faster |
| Arguments: unique equal nan | 8 elements | 8,136.1 | 468.3 | 17.37× faster |
| Output reuse: amin | 8 × 3, float64 | 4,865.8 | 273.9 | 17.76× faster |
| linspace: array endpoints, axis=1 | 8 samples | 14,112.2 | 793.8 | 17.78× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 10,491.5 | 588.5 | 17.83× faster |
| nanmax | 3 elements, finite/NaN | 2,450.7 | 136.0 | 18.02× faster |
| nanmin | 3 elements, finite/NaN | 2,453.0 | 134.5 | 18.24× faster |
| Output reuse: prod | 8 × 3, float64 | 4,481.7 | 240.8 | 18.61× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,881.0 | 315.5 | 18.64× faster |
| Output reuse: any | 8 × 3, float64 | 4,525.5 | 235.1 | 19.25× faster |
| Arguments: var ddof | 8 × 3, float64 | 9,619.8 | 488.4 | 19.70× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 10,981.5 | 542.5 | 20.24× faster |
| Output reuse: nansum | 8 × 3, float64 | 5,259.8 | 258.3 | 20.36× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 24,286.5 | 1,191.0 | 20.39× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 10,529.0 | 511.0 | 20.60× faster |
| Arguments: var correction | 8 × 3, float64 | 9,505.3 | 457.4 | 20.78× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 24,921.0 | 1,190.5 | 20.93× faster |
| Output reuse: logical or | 8 × 3, float64 | 4,171.5 | 196.4 | 21.24× faster |
| Arguments: std ddof | 8 × 3, float64 | 10,090.6 | 468.7 | 21.53× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 11,047.0 | 513.0 | 21.53× faster |
| Array protocol: contains | 3 int64 elements | 1,440.2 | 65.6 | 21.95× faster |
| unique: return index, return counts, return inverse | 8 elements | 17,693.9 | 803.1 | 22.03× faster |
| sum method: out | 512 × 4 × 3, float64 | 58,508.4 | 2,607.7 | 22.44× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 58,703.5 | 2,589.9 | 22.67× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 58,791.9 | 2,576.8 | 22.82× faster |
| Arguments: unique options | 8 elements | 17,696.8 | 760.7 | 23.26× faster |
| Arguments: std correction | 8 × 3, float64 | 10,022.3 | 427.5 | 23.44× faster |
| Arguments: var dtype | 8 × 3, float64 | 9,757.2 | 412.8 | 23.64× faster |
| unique with inverse indices | 8 elements, int64, reversed | 12,061.0 | 500.5 | 24.10× faster |
| Arguments: std dtype | 8 × 3, float64 | 10,230.6 | 423.2 | 24.17× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 12,045.5 | 488.0 | 24.68× faster |
| in-place mod | 1,024 elements | 8,996.5 | 359.5 | 25.03× faster |
| unique with inverse indices | 8 elements, float64, reversed | 13,857.0 | 546.5 | 25.36× faster |
| Output reuse: nanmin | 8 × 3, float64 | 6,881.8 | 270.9 | 25.40× faster |
| unique | 3 elements | 7,116.0 | 274.8 | 25.90× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 13,716.0 | 513.0 | 26.74× faster |
| Output reuse: ptp | 8 × 3, float64 | 7,661.1 | 274.1 | 27.95× faster |
| isclose | 3 elements | 13,960.7 | 499.1 | 27.97× faster |
| Output reuse: var | 8 × 3, float64 | 21,094.8 | 638.3 | 33.05× faster |
| Output reuse: std | 8 × 3, float64 | 22,762.5 | 634.2 | 35.89× faster |
| Output reuse: mean | 8 × 3, float64 | 10,423.8 | 272.6 | 38.24× faster |
| allclose | 3 elements | 15,809.6 | 355.8 | 44.43× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 41,158.4 | 897.3 | 45.87× faster |
| std | 3 elements | 9,357.4 | 202.8 | 46.14× faster |
| unique: axis=0, return index | 8 × 2 | 31,865.4 | 658.0 | 48.43× faster |
| unique: axis=0, return counts | 8 × 2 | 38,097.2 | 674.7 | 56.47× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 50,669.3 | 888.1 | 57.05× faster |
| var | 3 elements | 8,843.5 | 154.9 | 57.09× faster |
| 3D vector cross product | pre-existing rows | 14,749.5 | 128.0 | 115.23× faster |
| cross | 3 elements | 14,796.5 | 128.0 | 115.60× faster |
| Array protocol: repr | 3 int64 elements | 19,155.8 | 101.4 | 188.91× faster |
| coplanar | 4 points | 20,639.5 | 68.3 | 302.19× faster |
| coplanar | 1,024 points | 1,176,884.0 | 1,694.3 | 694.61× faster |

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
