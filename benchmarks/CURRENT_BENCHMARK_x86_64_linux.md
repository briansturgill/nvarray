# nvarray full benchmark (x86_64, linux)

**2026-12-16 08:05 MST** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1990/1997**
Median nvarray vs NumPy: **3.27× faster** · Average nvarray vs NumPy: **5.21× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| Array method: reshape **NumPy wins** | 1,024 elements | 210.7 | 302.8 | 1.44× slower |
| asarray **NumPy wins** | 1,024 elements | 82.0 | 86.6 | 1.06× slower |
| asarray **NumPy wins** | 3 elements | 82.3 | 86.7 | 1.05× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 82.9 | 86.4 | 1.04× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 83.7 | 86.1 | 1.03× slower |
| Array protocol: len **NumPy wins** | 1,024 int64 elements | 47.0 | 48.2 | 1.03× slower |
| Array protocol: len | 3 int64 elements | 46.9 | 46.9 | same speed |
| divmod | 1,024 elements | 10,318.7 | 10,213.9 | 1.01× faster |
| Output reuse: power | 512 × 3, float64 | 25,070.3 | 24,800.1 | 1.01× faster |
| Arguments: bincount weights | 512 elements | 1,055.5 | 1,033.9 | 1.02× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 63,454.1 | 60,547.4 | 1.05× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 22,607.8 | 21,365.2 | 1.06× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 71,257.2 | 65,855.0 | 1.08× faster |
| Array method: tobytes | 1,024 elements | 217.6 | 201.0 | 1.08× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 141.5 | 128.3 | 1.10× faster |
| Array method: tolist | 1,024 elements | 13,730.4 | 12,434.4 | 1.10× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 2,746.5 | 2,483.7 | 1.11× faster |
| Arguments: asarray copy | 8 × 3, float64 | 136.7 | 122.5 | 1.12× faster |
| Array method: tolist | 3 elements | 127.5 | 114.0 | 1.12× faster |
| Arguments: asarray copy | 512 × 3, float64 | 135.7 | 120.7 | 1.12× faster |
| Array method: transpose | 3 elements | 240.8 | 210.8 | 1.14× faster |
| Arguments: array copy | 8 × 3, float64 | 139.8 | 122.2 | 1.14× faster |
| Array protocol: reversed | 3 int64 elements | 285.0 | 248.2 | 1.15× faster |
| Arguments: array copy | 512 × 3, float64 | 140.0 | 121.9 | 1.15× faster |
| Array method: transpose | 1,024 elements | 239.4 | 207.7 | 1.15× faster |
| Array method: tolist.rows | 3 × 3 float64 | 177.5 | 150.4 | 1.18× faster |
| trunc | 3 elements | 374.8 | 315.5 | 1.19× faster |
| Array method: tobytes | 3 elements | 110.2 | 89.8 | 1.23× faster |
| vector norm: ord=3, axis=0 | 512 elements | 12,508.7 | 10,024.9 | 1.25× faster |
| Output reuse: sqrt | 512 × 3, float64 | 1,582.9 | 1,268.2 | 1.25× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 64,894.3 | 51,383.6 | 1.26× faster |
| floor divide | 3 elements | 395.1 | 312.1 | 1.27× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 3,166.8 | 2,491.5 | 1.27× faster |
| Output reuse: degrees | 8 × 3, float64 | 399.3 | 314.1 | 1.27× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 57,943.7 | 45,211.3 | 1.28× faster |
| Arguments: astype copy | 8 × 3, float64 | 158.0 | 122.5 | 1.29× faster |
| where | 1,024 elements | 1,736.6 | 1,346.1 | 1.29× faster |
| square | 3 elements | 376.7 | 287.8 | 1.31× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 918.5 | 701.5 | 1.31× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 3,477.0 | 2,655.0 | 1.31× faster |
| Array method: reshape | 3 elements | 209.5 | 158.8 | 1.32× faster |
| Output reuse: square | 8 × 3, float64 | 384.3 | 290.8 | 1.32× faster |
| Output reuse: trunc | 8 × 3, float64 | 388.7 | 291.5 | 1.33× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 12,587.6 | 9,404.2 | 1.34× faster |
| Arguments: astype copy | 512 × 3, float64 | 156.6 | 116.4 | 1.35× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 931.0 | 687.5 | 1.35× faster |
| sqrt | 1,024 elements | 1,161.1 | 856.8 | 1.36× faster |
| Output reuse: ceil | 512 × 3, float64 | 768.5 | 565.8 | 1.36× faster |
| isfinite | 1,024 elements | 601.8 | 441.7 | 1.36× faster |
| Output reuse: arccos | 8 × 3, float64 | 526.4 | 385.1 | 1.37× faster |
| Output reuse: floor | 512 × 3, float64 | 776.1 | 565.5 | 1.37× faster |
| Output reuse: hypot | 512 × 3, float64 | 12,552.9 | 9,099.0 | 1.38× faster |
| hypot | 1,024 elements | 9,118.6 | 6,590.4 | 1.38× faster |
| Output reuse: sinh | 8 × 3, float64 | 702.6 | 507.0 | 1.39× faster |
| Output reuse: divide | 512 × 3, float64 | 1,458.6 | 1,047.4 | 1.39× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,603.0 | 1,139.5 | 1.41× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 1,095.5 | 776.5 | 1.41× faster |
| Array method: ravel | 3 elements | 140.7 | 99.4 | 1.42× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 964.0 | 678.5 | 1.42× faster |
| Output reuse: cos | 8 × 3, float64 | 523.6 | 368.3 | 1.42× faster |
| Array method: ravel | 1,024 elements | 140.7 | 98.8 | 1.42× faster |
| Array method: all | 1,024 elements | 1,323.8 | 925.4 | 1.43× faster |
| float64 | scalar 3 | 131.9 | 91.8 | 1.44× faster |
| integer negative | 1,024 elements, int64 | 566.0 | 389.5 | 1.45× faster |
| float64 | scalar 1,024 | 132.5 | 90.8 | 1.46× faster |
| subtract | 1,024 elements | 768.4 | 525.5 | 1.46× faster |
| floor | 1,024 elements | 614.7 | 420.3 | 1.46× faster |
| ceil | 1,024 elements | 625.5 | 425.1 | 1.47× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,256.0 | 853.0 | 1.47× faster |
| iterable | 1,024 elements | 123.7 | 84.0 | 1.47× faster |
| Output reuse: divmod | 8 × 3, float64 | 1,355.2 | 912.7 | 1.48× faster |
| sqrt out | 512 elements | 775.0 | 521.9 | 1.48× faster |
| integer true divide | 1,024 elements, int64 | 2,330.1 | 1,566.0 | 1.49× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,380.5 | 925.5 | 1.49× faster |
| iterable | 3 elements | 124.5 | 83.3 | 1.49× faster |
| Output reuse: add | 512 × 3, float64 | 1,016.3 | 678.9 | 1.50× faster |
| Output reuse: tan | 8 × 3, float64 | 546.1 | 362.5 | 1.51× faster |
| Output reuse: power | 8 × 3, float64 | 1,027.7 | 682.0 | 1.51× faster |
| Output reuse: floor divide | 8 × 3, float64 | 839.4 | 555.5 | 1.51× faster |
| Output reuse: sin | 8 × 3, float64 | 539.0 | 355.5 | 1.52× faster |
| abs | 1,024 elements | 580.6 | 381.4 | 1.52× faster |
| true divide | 1,024 elements | 945.5 | 618.8 | 1.53× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 1,815.0 | 1,187.5 | 1.53× faster |
| integer divide | 1,024 elements, int64 | 2,396.0 | 1,564.9 | 1.53× faster |
| normalize | 1,024 elements | 2,643.4 | 1,713.0 | 1.54× faster |
| divide | 1,024 elements | 954.5 | 617.6 | 1.55× faster |
| Output reuse: isinf | 512 × 3, float64 | 667.1 | 431.5 | 1.55× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 840.1 | 542.4 | 1.55× faster |
| less | 1,024 elements | 538.1 | 345.4 | 1.56× faster |
| integer operator.negative | 1,024 elements, int64 | 598.0 | 380.1 | 1.57× faster |
| Arguments: empty like shape | 8 × 3, float64 | 386.8 | 245.5 | 1.58× faster |
| empty | 3 elements | 169.3 | 106.8 | 1.59× faster |
| integer operator.true divide | 1,024 elements, int64 | 2,442.4 | 1,536.2 | 1.59× faster |
| trunc | 1,024 elements | 637.9 | 399.8 | 1.60× faster |
| zeros | 3 elements | 172.1 | 107.5 | 1.60× faster |
| Array protocol: unpickle | 1,024 int64 elements | 3,309.4 | 2,063.5 | 1.60× faster |
| integer operator.subtract | 1,024 elements, int64 | 692.6 | 430.5 | 1.61× faster |
| add | 3 elements | 371.3 | 229.5 | 1.62× faster |
| Arguments: stack axis | 512 × 3, float64 | 5,479.5 | 3,385.3 | 1.62× faster |
| greater equal | 1,024 elements | 560.8 | 345.5 | 1.62× faster |
| greater | 1,024 elements | 559.3 | 344.5 | 1.62× faster |
| Output reuse: trunc | 512 × 3, float64 | 771.1 | 474.2 | 1.63× faster |
| Output reuse: log | 8 × 3, float64 | 502.3 | 308.7 | 1.63× faster |
| absolute | 1,024 elements | 621.7 | 382.0 | 1.63× faster |
| nvarray | 3 elements | 171.6 | 105.4 | 1.63× faster |
| Array method: min | 1,024 elements | 724.3 | 444.7 | 1.63× faster |
| Output reuse: right shift | 512 × 3, int64 | 1,202.0 | 736.3 | 1.63× faster |
| random.rand | 1,024 elements | 6,247.4 | 3,810.8 | 1.64× faster |
| indices | 32 × 32 | 3,348.4 | 2,035.4 | 1.65× faster |
| Output reuse: remainder | 8 × 3, float64 | 815.1 | 492.9 | 1.65× faster |
| Output reuse: isfinite | 512 × 3, float64 | 713.6 | 431.2 | 1.65× faster |
| log | 1,024 elements | 6,077.2 | 3,665.5 | 1.66× faster |
| ndim | 1,024 elements | 179.5 | 108.2 | 1.66× faster |
| less equal | 1,024 elements | 530.6 | 318.2 | 1.67× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 871.0 | 521.0 | 1.67× faster |
| Output reuse: negative | 512 × 3, float64 | 692.9 | 414.2 | 1.67× faster |
| Output reuse: log | 512 × 3, float64 | 8,836.5 | 5,271.2 | 1.68× faster |
| Output reuse: exp | 8 × 3, float64 | 500.7 | 298.3 | 1.68× faster |
| Output reuse: abs | 512 × 3, float64 | 792.4 | 469.7 | 1.69× faster |
| Arguments: stack dtype | 512 × 3, float64 | 3,694.5 | 2,185.2 | 1.69× faster |
| vector norm: ord=2, axis=0 | 512 elements | 2,286.0 | 1,350.3 | 1.69× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 17,120.0 | 10,097.5 | 1.70× faster |
| not equal | 1,024 elements | 549.5 | 323.2 | 1.70× faster |
| in-place floor divide | 1,024 elements | 1,992.5 | 1,164.5 | 1.71× faster |
| zeros | 1,024 elements | 322.6 | 188.2 | 1.71× faster |
| Array method: astype | 1,024 elements | 802.8 | 467.8 | 1.72× faster |
| Arguments: round decimals | 8 × 3, float64 | 2,164.6 | 1,259.7 | 1.72× faster |
| multiply | 3 elements | 370.8 | 215.3 | 1.72× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 888.5 | 515.0 | 1.73× faster |
| Output reuse: invert | 512 × 3, int64 | 718.1 | 414.1 | 1.73× faster |
| nvarray | 1,024 elements | 294.3 | 169.0 | 1.74× faster |
| Output reuse: clip | 512 × 3, float64 | 2,467.7 | 1,414.3 | 1.74× faster |
| subtract | 3 elements | 371.4 | 212.1 | 1.75× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 1,236.5 | 705.5 | 1.75× faster |
| array | 3 elements | 327.7 | 186.5 | 1.76× faster |
| exp | 1,024 elements | 6,003.2 | 3,407.8 | 1.76× faster |
| size | 1,024 elements | 219.5 | 123.7 | 1.77× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,344.5 | 1,881.5 | 1.78× faster |
| empty like | 3 elements | 280.0 | 157.5 | 1.78× faster |
| size | 3 elements | 218.3 | 122.7 | 1.78× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 16,931.5 | 9,503.0 | 1.78× faster |
| Output reuse: exp | 512 × 3, float64 | 8,647.1 | 4,838.2 | 1.79× faster |
| integer subtract | 1,024 elements, int64 | 661.2 | 369.9 | 1.79× faster |
| Arguments: empty like shape | 512 × 3, float64 | 437.8 | 244.7 | 1.79× faster |
| Array protocol: unpickle | 3 int64 elements | 2,847.4 | 1,591.2 | 1.79× faster |
| Output reuse: signbit | 512 × 3, float64 | 596.9 | 332.7 | 1.79× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 5,092.0 | 2,832.0 | 1.80× faster |
| ndim | 3 elements | 194.1 | 107.7 | 1.80× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,145.5 | 633.5 | 1.81× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 943.0 | 521.0 | 1.81× faster |
| equal | 1,024 elements | 578.6 | 319.5 | 1.81× faster |
| Array method: max | 1,024 elements | 723.9 | 398.7 | 1.82× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 1,125.8 | 619.9 | 1.82× faster |
| Arguments: astype dtype | 512 × 3, float64 | 1,059.9 | 582.1 | 1.82× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 5,057.5 | 2,777.0 | 1.82× faster |
| Output reuse: arctan | 8 × 3, float64 | 514.3 | 281.9 | 1.82× faster |
| Output reuse: multiply | 512 × 3, float64 | 1,026.6 | 561.1 | 1.83× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,248.5 | 681.5 | 1.83× faster |
| isinf | 1,024 elements | 588.5 | 320.7 | 1.84× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 3,839.5 | 2,092.0 | 1.84× faster |
| fabs | 3 elements | 365.1 | 198.8 | 1.84× faster |
| empty | 1,024 elements | 221.3 | 120.1 | 1.84× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 1,402.7 | 759.7 | 1.85× faster |
| Output reuse: arcsin | 8 × 3, float64 | 524.7 | 283.7 | 1.85× faster |
| Output reuse: log2 | 8 × 3, float64 | 534.6 | 289.0 | 1.85× faster |
| arcsinh | 3 elements | 402.4 | 217.3 | 1.85× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 2,243.5 | 1,211.0 | 1.85× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,152.0 | 621.5 | 1.85× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,681.5 | 906.0 | 1.86× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 1,685.0 | 907.0 | 1.86× faster |
| bincount | 3 elements | 398.0 | 213.9 | 1.86× faster |
| 3D vector addition | pre-existing rows | 400.7 | 215.3 | 1.86× faster |
| Output reuse: subtract | 512 × 3, float64 | 1,024.6 | 550.5 | 1.86× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 379.5 | 203.8 | 1.86× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,264.0 | 677.5 | 1.87× faster |
| 2D vector addition | pre-existing rows | 400.5 | 214.6 | 1.87× faster |
| sinh | 3 elements | 395.7 | 211.6 | 1.87× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,301.5 | 694.0 | 1.88× faster |
| signbit | 1,024 elements | 534.0 | 284.4 | 1.88× faster |
| Output reuse: log1p | 8 × 3, float64 | 563.5 | 300.1 | 1.88× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,462.0 | 778.0 | 1.88× faster |
| Array method: copy | 3 elements | 242.8 | 129.2 | 1.88× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 2,240.4 | 1,190.2 | 1.88× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,513.0 | 803.0 | 1.88× faster |
| integer operator.add | 1,024 elements, int64 | 707.1 | 374.8 | 1.89× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 2,223.0 | 1,178.0 | 1.89× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 17,537.0 | 9,281.0 | 1.89× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,990.0 | 2,635.0 | 1.89× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,518.0 | 801.5 | 1.89× faster |
| Arguments: bincount weights | 8 elements | 531.8 | 280.5 | 1.90× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 25,370.4 | 13,359.1 | 1.90× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 25,547.3 | 13,433.4 | 1.90× faster |
| Array method: flatten | 3 elements | 248.9 | 130.8 | 1.90× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 9,162.0 | 4,790.5 | 1.91× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,086.0 | 567.5 | 1.91× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 26,067.8 | 13,591.2 | 1.92× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,332.0 | 694.0 | 1.92× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 9,244.5 | 4,814.0 | 1.92× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,751.0 | 911.5 | 1.92× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 5,024.0 | 2,613.0 | 1.92× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 781.5 | 406.0 | 1.92× faster |
| negative | 1,024 elements | 589.7 | 306.1 | 1.93× faster |
| Array protocol: pickle | 1,024 int64 elements | 4,570.9 | 2,372.5 | 1.93× faster |
| Output reuse: expm1 | 8 × 3, float64 | 548.3 | 284.1 | 1.93× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 1,769.0 | 916.5 | 1.93× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,551.5 | 803.0 | 1.93× faster |
| log1p | 3 elements | 380.2 | 195.5 | 1.94× faster |
| frombuffer.writable | 1,024 elements | 246.3 | 126.5 | 1.95× faster |
| 3D vector component-wise multiplication | pre-existing rows | 400.7 | 205.4 | 1.95× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 975.4 | 499.7 | 1.95× faster |
| integer add | 3 elements, int64 | 364.5 | 186.6 | 1.95× faster |
| squeeze | 1 × 16 × 64 | 286.7 | 146.7 | 1.95× faster |
| 2D vector component-wise multiplication | pre-existing rows | 400.8 | 204.5 | 1.96× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 1,007.0 | 513.5 | 1.96× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,563.5 | 797.0 | 1.96× faster |
| sin out | 8 elements | 426.3 | 217.3 | 1.96× faster |
| radians | 3 elements | 328.8 | 167.6 | 1.96× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 952.5 | 484.5 | 1.97× faster |
| log10 | 3 elements | 382.1 | 194.3 | 1.97× faster |
| empty like | 1,024 elements | 312.7 | 159.0 | 1.97× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,529.0 | 777.0 | 1.97× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,196.5 | 1,624.0 | 1.97× faster |
| expm1 | 3 elements | 377.6 | 191.8 | 1.97× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 3,941.5 | 2,002.0 | 1.97× faster |
| integer greater | 1,024 elements, int64 | 651.0 | 330.2 | 1.97× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,531.0 | 776.5 | 1.97× faster |
| Output reuse: rint | 512 × 3, float64 | 761.6 | 385.3 | 1.98× faster |
| where(condition): 1d | 512 elements | 1,453.8 | 734.4 | 1.98× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 3,946.5 | 1,993.0 | 1.98× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 1,376.9 | 695.2 | 1.98× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 2,294.5 | 1,158.0 | 1.98× faster |
| logical or | 3 elements | 387.2 | 195.0 | 1.99× faster |
| integer less | 1,024 elements, int64 | 654.8 | 329.0 | 1.99× faster |
| frombuffer.writable | 3 elements | 252.2 | 126.6 | 1.99× faster |
| rint | 3 elements | 368.3 | 184.8 | 1.99× faster |
| integer greater equal | 1,024 elements, int64 | 656.5 | 329.4 | 1.99× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,946.0 | 1,476.5 | 2.00× faster |
| log | 3 elements | 372.3 | 186.5 | 2.00× faster |
| Output reuse: concatenate | 512 × 3, float64 | 5,379.2 | 2,694.4 | 2.00× faster |
| arctan2 | 3 elements | 404.9 | 202.8 | 2.00× faster |
| Arguments: tobytes order | 512 × 3, float64 | 965.5 | 483.3 | 2.00× faster |
| arctan | 3 elements | 374.8 | 187.4 | 2.00× faster |
| fmin | 1,024 elements | 740.1 | 370.0 | 2.00× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,355.5 | 676.0 | 2.01× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,402.5 | 699.0 | 2.01× faster |
| Output reuse: radians | 8 × 3, float64 | 398.1 | 198.4 | 2.01× faster |
| rint | 1,024 elements | 669.3 | 333.1 | 2.01× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 3,242.0 | 1,613.0 | 2.01× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,974.0 | 1,479.0 | 2.01× faster |
| 3D vector subtraction | pre-existing rows | 398.4 | 198.1 | 2.01× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 8,969.0 | 4,457.5 | 2.01× faster |
| Output reuse: greater equal | 512 × 3, float64 | 805.2 | 399.9 | 2.01× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,110.5 | 2,039.0 | 2.02× faster |
| integer multiply | 3 elements, int64 | 365.9 | 181.2 | 2.02× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,530.0 | 757.5 | 2.02× faster |
| 2D vector subtraction | pre-existing rows | 397.8 | 196.9 | 2.02× faster |
| random.uniform | 1,024 elements | 7,923.6 | 3,918.7 | 2.02× faster |
| column stack | 1,024 elements | 2,857.7 | 1,412.5 | 2.02× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,549.5 | 764.5 | 2.03× faster |
| log2 | 3 elements | 376.9 | 185.9 | 2.03× faster |
| arcsin | 3 elements | 373.9 | 184.3 | 2.03× faster |
| fmax | 1,024 elements | 751.2 | 370.2 | 2.03× faster |
| integer less equal | 1,024 elements, int64 | 674.1 | 331.5 | 2.03× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,583.0 | 778.0 | 2.03× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,838.6 | 903.6 | 2.03× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 995.5 | 488.5 | 2.04× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,433.0 | 702.5 | 2.04× faster |
| Arguments: fromiter count | 8 Python integers | 737.6 | 361.5 | 2.04× faster |
| logical xor | 3 elements | 397.9 | 195.0 | 2.04× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 538.5 | 263.7 | 2.04× faster |
| degrees | 3 elements | 329.5 | 161.3 | 2.04× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,173.0 | 2,041.0 | 2.04× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,644.0 | 803.5 | 2.05× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 513.8 | 250.8 | 2.05× faster |
| exp | 3 elements | 377.4 | 184.0 | 2.05× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,213.5 | 1,563.5 | 2.06× faster |
| cumprod | 1,024 elements | 5,224.5 | 2,540.7 | 2.06× faster |
| Output reuse: log10 | 8 × 3, float64 | 593.8 | 288.5 | 2.06× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 3,275.5 | 1,588.5 | 2.06× faster |
| integer multiply | 1,024 elements, int64 | 778.4 | 377.4 | 2.06× faster |
| Output reuse: greater | 512 × 3, float64 | 825.7 | 399.5 | 2.07× faster |
| fromiter | 3 elements | 603.6 | 292.0 | 2.07× faster |
| interp.periodic | 1,024 elements | 38,829.4 | 18,769.7 | 2.07× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,279.0 | 617.5 | 2.07× faster |
| Arguments: argsort descending | 512 × 3, float64 | 12,430.4 | 5,994.9 | 2.07× faster |
| integer add | 1,024 elements, int64 | 663.7 | 319.9 | 2.07× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 1,029.5 | 496.0 | 2.08× faster |
| integer remainder | 3 elements, int64 | 390.7 | 188.0 | 2.08× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 1,383.0 | 664.7 | 2.08× faster |
| integer mod | 3 elements, int64 | 391.6 | 188.1 | 2.08× faster |
| integer operator.greater | 1,024 elements, int64 | 680.1 | 326.3 | 2.08× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,668.5 | 800.0 | 2.09× faster |
| Arguments: sort descending | 512 × 3, float64 | 12,006.3 | 5,753.9 | 2.09× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 2,029.0 | 967.5 | 2.10× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,491.0 | 2,618.0 | 2.10× faster |
| integer operator.less | 1,024 elements, int64 | 682.3 | 325.1 | 2.10× faster |
| integer operator.less equal | 1,024 elements, int64 | 684.4 | 325.6 | 2.10× faster |
| frombuffer | 3 elements | 249.3 | 118.6 | 2.10× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 4,065.0 | 1,932.0 | 2.10× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,585.5 | 753.5 | 2.10× faster |
| Output reuse: divide | 8 × 3, float64 | 636.0 | 302.0 | 2.11× faster |
| Output reuse: concatenate | 8 × 3, float64 | 807.0 | 383.1 | 2.11× faster |
| floor divide | 1,024 elements | 8,981.3 | 4,257.5 | 2.11× faster |
| Array method: astype | 3 elements | 310.1 | 146.9 | 2.11× faster |
| deg2rad | 3 elements | 349.9 | 165.5 | 2.11× faster |
| integer equal | 1,024 elements, int64 | 578.4 | 273.5 | 2.11× faster |
| frombuffer | 1,024 elements | 250.4 | 118.4 | 2.11× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 8,956.5 | 4,233.0 | 2.12× faster |
| squared distance | 1,024 elements | 1,509.7 | 712.6 | 2.12× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,618.0 | 2,650.0 | 2.12× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,614.5 | 761.0 | 2.12× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,456.5 | 686.5 | 2.12× faster |
| fmin.different | 1,024 elements | 700.2 | 329.7 | 2.12× faster |
| operator.divmod | 3 elements | 1,013.0 | 476.8 | 2.12× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 3,911.3 | 1,840.0 | 2.13× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,210.0 | 1,507.5 | 2.13× faster |
| Output reuse: add | 8 × 3, float64 | 639.2 | 300.1 | 2.13× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,596.0 | 748.5 | 2.13× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 460.6 | 215.9 | 2.13× faster |
| Array method: copy | 1,024 elements | 421.5 | 197.3 | 2.14× faster |
| right shift | 3 elements | 368.6 | 172.5 | 2.14× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 3,868.0 | 1,806.5 | 2.14× faster |
| integer subtract | 3 elements, int64 | 367.7 | 171.6 | 2.14× faster |
| concatenate | 1,024 elements | 1,189.6 | 554.0 | 2.15× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,799.0 | 2,233.5 | 2.15× faster |
| where(condition): 1d | 8 elements | 370.9 | 172.6 | 2.15× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 455.6 | 211.7 | 2.15× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,043.7 | 484.9 | 2.15× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 3,713.0 | 1,725.0 | 2.15× faster |
| Arguments: transpose axes | 512 × 3, float64 | 466.6 | 216.7 | 2.15× faster |
| integer pow | 3 elements, int64 | 367.4 | 170.4 | 2.16× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 3,212.5 | 1,487.0 | 2.16× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,104.0 | 1,436.5 | 2.16× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 4,753.0 | 2,199.5 | 2.16× faster |
| integer power | 3 elements, int64 | 368.9 | 170.5 | 2.16× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,157.0 | 1,458.5 | 2.16× faster |
| integer floor divide | 3 elements, int64 | 387.6 | 178.8 | 2.17× faster |
| pow | 1,024 elements | 16,791.8 | 7,744.7 | 2.17× faster |
| Arguments: transpose axes | 8 × 3, float64 | 469.3 | 216.3 | 2.17× faster |
| bitwise not | 1,024 elements | 571.8 | 263.5 | 2.17× faster |
| integer operator.greater equal | 1,024 elements, int64 | 707.9 | 326.1 | 2.17× faster |
| rad2deg | 3 elements | 350.9 | 161.5 | 2.17× faster |
| power | 1,024 elements | 16,795.6 | 7,721.0 | 2.18× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 5,210.5 | 2,393.5 | 2.18× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 3,393.5 | 1,557.5 | 2.18× faster |
| integer divmod | 3 elements, int64 | 993.5 | 455.4 | 2.18× faster |
| add | 1,024 elements | 701.7 | 321.1 | 2.19× faster |
| bitwise invert | 1,024 elements | 575.1 | 263.1 | 2.19× faster |
| invert | 1,024 elements | 576.4 | 263.5 | 2.19× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,295.5 | 1,505.5 | 2.19× faster |
| arcsinh | 1,024 elements | 17,014.9 | 7,761.8 | 2.19× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,890.0 | 1,318.0 | 2.19× faster |
| Arguments: interp period | 512 elements | 16,545.3 | 7,544.5 | 2.19× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,396.0 | 635.5 | 2.20× faster |
| argmax | 1,024 elements | 1,133.9 | 515.1 | 2.20× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 652.0 | 296.0 | 2.20× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,810.0 | 821.0 | 2.20× faster |
| left shift | 3 elements | 374.8 | 169.9 | 2.21× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 50,463.0 | 22,840.5 | 2.21× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,647.5 | 745.5 | 2.21× faster |
| bitwise and | 1,024 elements | 656.1 | 296.8 | 2.21× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,855.5 | 1,291.5 | 2.21× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 3,788.0 | 1,710.0 | 2.22× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 50,187.0 | 22,638.5 | 2.22× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 4,296.0 | 1,935.5 | 2.22× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 817.0 | 368.0 | 2.22× faster |
| Arguments: astype dtype | 8 × 3, float64 | 367.4 | 165.4 | 2.22× faster |
| searchsorted | 1,024 elements | 13,679.1 | 6,147.9 | 2.23× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 18,931.5 | 8,506.0 | 2.23× faster |
| integer not equal | 1,024 elements, int64 | 608.9 | 273.4 | 2.23× faster |
| Arguments: take clip | 512 × 3, float64 | 2,452.8 | 1,100.2 | 2.23× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,894.5 | 2,192.5 | 2.23× faster |
| floor | 3 elements | 340.3 | 152.3 | 2.23× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 830.5 | 371.5 | 2.24× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 18,961.5 | 8,478.5 | 2.24× faster |
| ceil | 3 elements | 341.3 | 152.5 | 2.24× faster |
| Output reuse: subtract | 8 × 3, float64 | 646.0 | 288.4 | 2.24× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,420.0 | 1,526.5 | 2.24× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,884.0 | 840.0 | 2.24× faster |
| take | 1,024 elements | 2,373.9 | 1,058.2 | 2.24× faster |
| bitwise or | 3 elements | 366.1 | 163.1 | 2.24× faster |
| Array method: flatten | 1,024 elements | 425.9 | 189.7 | 2.25× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,496.0 | 1,556.5 | 2.25× faster |
| Output reuse: multiply | 8 × 3, float64 | 650.6 | 289.6 | 2.25× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 812.0 | 361.0 | 2.25× faster |
| bitwise and | 3 elements | 365.2 | 162.2 | 2.25× faster |
| bitwise xor | 3 elements | 369.6 | 164.0 | 2.25× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,234.5 | 547.0 | 2.26× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,355.0 | 600.0 | 2.26× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,437.5 | 1,521.5 | 2.26× faster |
| integer operator.equal | 1,024 elements, int64 | 610.1 | 269.8 | 2.26× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,796.5 | 1,677.0 | 2.26× faster |
| tan | 3 elements | 343.0 | 151.5 | 2.26× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 873.0 | 385.5 | 2.26× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,084.5 | 1,361.5 | 2.27× faster |
| bitwise or | 1,024 elements | 677.9 | 299.2 | 2.27× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,308.5 | 1,900.5 | 2.27× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,894.5 | 1,716.0 | 2.27× faster |
| Output reuse: less equal | 512 × 3, float64 | 805.1 | 354.6 | 2.27× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 5,397.5 | 2,377.0 | 2.27× faster |
| Output reuse: square | 512 × 3, float64 | 772.6 | 340.0 | 2.27× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,268.5 | 558.0 | 2.27× faster |
| integer operator.remainder | 3 elements, int64 | 411.7 | 181.0 | 2.27× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 3,464.5 | 1,523.0 | 2.27× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 18,250.5 | 8,022.0 | 2.28× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 18,080.5 | 7,945.0 | 2.28× faster |
| bitwise xor | 1,024 elements | 695.8 | 305.2 | 2.28× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,457.5 | 1,516.0 | 2.28× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,757.5 | 1,209.0 | 2.28× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 5,508.5 | 2,413.0 | 2.28× faster |
| Output reuse: equal | 512 × 3, float64 | 810.4 | 354.7 | 2.28× faster |
| signbit | 3 elements | 363.4 | 159.0 | 2.29× faster |
| integer operator.invert | 1,024 elements, int64 | 583.8 | 255.4 | 2.29× faster |
| Output reuse: less | 512 × 3, float64 | 808.7 | 353.7 | 2.29× faster |
| Output reuse: vecdot | 8 × 3, float64 | 904.0 | 395.3 | 2.29× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,381.5 | 603.0 | 2.29× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,291.5 | 563.0 | 2.29× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,594.5 | 694.5 | 2.30× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 3,239.7 | 1,410.7 | 2.30× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 668.5 | 291.0 | 2.30× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 833.5 | 362.5 | 2.30× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,496.0 | 650.5 | 2.30× faster |
| integer operator.multiply | 1,024 elements, int64 | 844.0 | 366.8 | 2.30× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,819.0 | 1,224.0 | 2.30× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,298.0 | 563.5 | 2.30× faster |
| integer operator.multiply | 3 elements, int64 | 395.1 | 171.5 | 2.30× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,489.0 | 1,513.0 | 2.31× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,856.5 | 804.5 | 2.31× faster |
| Output reuse: not equal | 512 × 3, float64 | 819.6 | 355.0 | 2.31× faster |
| all | 1,024 elements | 2,018.8 | 874.0 | 2.31× faster |
| Output reuse: logical not | 8 × 3, float64 | 399.2 | 172.7 | 2.31× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,311.0 | 567.0 | 2.31× faster |
| isscalar | 3 elements | 672.4 | 290.8 | 2.31× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,213.0 | 1,389.5 | 2.31× faster |
| integer absolute | 1,024 elements, int64 | 598.8 | 258.9 | 2.31× faster |
| integer operator.add | 3 elements, int64 | 398.6 | 172.3 | 2.31× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 26,485.9 | 11,396.2 | 2.32× faster |
| logical and | 3 elements | 376.7 | 162.0 | 2.33× faster |
| 3D vector component-wise division | pre-existing rows | 387.4 | 166.6 | 2.33× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,298.5 | 558.0 | 2.33× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 675.0 | 290.0 | 2.33× faster |
| sin | 3 elements | 343.6 | 147.6 | 2.33× faster |
| square | 1,024 elements | 631.3 | 270.7 | 2.33× faster |
| Output reuse: isnan | 512 × 3, float64 | 630.7 | 270.4 | 2.33× faster |
| hypot | 3 elements | 400.9 | 171.8 | 2.33× faster |
| copysign | 3 elements | 397.9 | 170.5 | 2.33× faster |
| Array protocol: pickle | 3 int64 elements | 4,087.8 | 1,751.5 | 2.33× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 4,610.5 | 1,975.0 | 2.33× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,300.5 | 557.0 | 2.33× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,288.5 | 551.5 | 2.34× faster |
| sqrt out | 8 elements | 369.3 | 157.9 | 2.34× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,117.5 | 1,759.0 | 2.34× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 17,442.5 | 7,444.0 | 2.34× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,889.5 | 805.5 | 2.35× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 464.5 | 198.0 | 2.35× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 4,624.0 | 1,964.0 | 2.35× faster |
| integer operator.not equal | 1,024 elements, int64 | 637.0 | 270.5 | 2.35× faster |
| operator.floordiv | 3 elements | 414.8 | 176.0 | 2.36× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 861.5 | 365.5 | 2.36× faster |
| cos | 3 elements | 344.4 | 146.1 | 2.36× faster |
| copy | 3 elements | 471.4 | 199.8 | 2.36× faster |
| atleast 1d | 3 elements | 245.5 | 103.9 | 2.36× faster |
| 2D vector component-wise division | pre-existing rows | 387.8 | 163.8 | 2.37× faster |
| integer abs | 1,024 elements, int64 | 613.0 | 258.8 | 2.37× faster |
| atleast 1d | 1,024 elements | 246.9 | 103.8 | 2.38× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 19,580.0 | 8,231.5 | 2.38× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,328.0 | 557.5 | 2.38× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,464.0 | 614.5 | 2.38× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 18,635.0 | 7,820.0 | 2.38× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 18,918.5 | 7,929.5 | 2.39× faster |
| arccos | 3 elements | 339.1 | 142.1 | 2.39× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 860.5 | 360.0 | 2.39× faster |
| isnan | 3 elements | 377.5 | 157.8 | 2.39× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,331.5 | 556.5 | 2.39× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 25,459.0 | 10,614.5 | 2.40× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 16,823.0 | 7,011.0 | 2.40× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 1,654.5 | 689.5 | 2.40× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 5,285.4 | 2,199.8 | 2.40× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,174.5 | 1,733.5 | 2.41× faster |
| integer not equal | 3 elements, int64 | 368.7 | 153.0 | 2.41× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 19,647.5 | 8,152.0 | 2.41× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 12,599.5 | 5,227.0 | 2.41× faster |
| isinf | 3 elements | 378.8 | 156.9 | 2.41× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 471.0 | 195.0 | 2.42× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 593.3 | 245.3 | 2.42× faster |
| integer operator.subtract | 3 elements, int64 | 398.4 | 164.6 | 2.42× faster |
| random.randint | 1,024 elements | 11,609.7 | 4,795.4 | 2.42× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,372.0 | 566.0 | 2.42× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 18,642.0 | 7,690.5 | 2.42× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,911.5 | 1,200.5 | 2.43× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 906.0 | 373.5 | 2.43× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,936.5 | 1,210.5 | 2.43× faster |
| isfinite | 3 elements | 382.3 | 157.5 | 2.43× faster |
| in-place right shift | 1,024 elements | 1,286.5 | 530.0 | 2.43× faster |
| right shift | 1,024 elements | 763.9 | 314.7 | 2.43× faster |
| Output reuse: rint | 8 × 3, float64 | 372.9 | 153.5 | 2.43× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,370.0 | 563.5 | 2.43× faster |
| integer less equal | 3 elements, int64 | 369.4 | 151.9 | 2.43× faster |
| concatenate | 3 elements | 645.2 | 265.2 | 2.43× faster |
| bitwise invert | 3 elements | 331.9 | 136.4 | 2.43× faster |
| integer equal | 3 elements, int64 | 368.7 | 151.5 | 2.43× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,363.0 | 560.0 | 2.43× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,301.5 | 534.0 | 2.44× faster |
| invert | 3 elements | 332.2 | 136.3 | 2.44× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,083.5 | 444.5 | 2.44× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,914.0 | 2,015.5 | 2.44× faster |
| transpose | 1 × 3 | 362.7 | 148.6 | 2.44× faster |
| integer greater | 3 elements, int64 | 370.0 | 151.4 | 2.44× faster |
| pow | 3 elements | 413.3 | 169.1 | 2.44× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 679.9 | 278.1 | 2.44× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,227.5 | 1,320.0 | 2.45× faster |
| operator.right shift | 3 elements | 397.1 | 162.4 | 2.45× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 836.8 | 342.2 | 2.45× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,604.5 | 1,882.0 | 2.45× faster |
| power | 3 elements | 415.9 | 169.9 | 2.45× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 2,591.7 | 1,058.7 | 2.45× faster |
| not equal | 3 elements | 379.0 | 154.8 | 2.45× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 18,016.5 | 7,358.0 | 2.45× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 8,124.5 | 3,318.0 | 2.45× faster |
| less | 3 elements | 382.4 | 156.1 | 2.45× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,276.5 | 521.0 | 2.45× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,901.5 | 2,000.0 | 2.45× faster |
| Output reuse: left shift | 512 × 3, int64 | 1,118.5 | 456.3 | 2.45× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,369.5 | 558.0 | 2.45× faster |
| bitwise not | 3 elements | 332.6 | 135.5 | 2.45× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 712.1 | 290.1 | 2.45× faster |
| equal | 3 elements | 381.5 | 155.3 | 2.46× faster |
| transpose | 16 × 64 | 365.6 | 148.8 | 2.46× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 8,312.0 | 3,383.0 | 2.46× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 18,279.5 | 7,439.5 | 2.46× faster |
| sign | 3 elements | 343.3 | 139.7 | 2.46× faster |
| logical and | 1,024 elements | 1,586.8 | 645.6 | 2.46× faster |
| integer operator.power | 3 elements, int64 | 388.1 | 157.9 | 2.46× faster |
| integer less | 3 elements, int64 | 372.4 | 151.5 | 2.46× faster |
| greater | 3 elements | 380.9 | 154.9 | 2.46× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,391.0 | 565.5 | 2.46× faster |
| isscalar | 1,024 elements | 672.8 | 273.4 | 2.46× faster |
| Output reuse: sign | 8 × 3, float64 | 404.0 | 164.0 | 2.46× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 475.5 | 193.0 | 2.46× faster |
| reshape | 1,024 elements | 670.5 | 272.1 | 2.46× faster |
| greater equal | 3 elements | 381.0 | 154.6 | 2.46× faster |
| atleast 2d | 1,024 elements | 475.2 | 192.6 | 2.47× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 18,844.0 | 7,635.0 | 2.47× faster |
| atleast 2d | 3 elements | 475.9 | 192.8 | 2.47× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 1,929.0 | 781.0 | 2.47× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 4,973.0 | 2,013.0 | 2.47× faster |
| divmod | 3 elements | 963.7 | 389.8 | 2.47× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 892.5 | 361.0 | 2.47× faster |
| less equal | 3 elements | 379.3 | 153.4 | 2.47× faster |
| arctan | 1,024 elements | 6,173.1 | 2,496.2 | 2.47× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,348.5 | 545.0 | 2.47× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,379.5 | 557.5 | 2.47× faster |
| count nonzero | 3 elements | 270.5 | 109.3 | 2.47× faster |
| Output reuse: sqrt | 8 × 3, float64 | 375.2 | 151.5 | 2.48× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,457.0 | 588.0 | 2.48× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 18,782.5 | 7,579.5 | 2.48× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,272.0 | 513.0 | 2.48× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,286.5 | 518.5 | 2.48× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 946.4 | 381.4 | 2.48× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,422.0 | 573.0 | 2.48× faster |
| Arguments: stack dtype | 8 × 3, float64 | 2,111.4 | 850.2 | 2.48× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,248.5 | 1,710.5 | 2.48× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,335.5 | 1,342.0 | 2.49× faster |
| isnan | 1,024 elements | 581.7 | 233.8 | 2.49× faster |
| integer greater equal | 3 elements, int64 | 377.0 | 151.5 | 2.49× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 26,271.5 | 10,534.0 | 2.49× faster |
| log1p | 1,024 elements | 8,330.7 | 3,339.9 | 2.49× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 1,493.1 | 598.6 | 2.49× faster |
| integer positive | 3 elements, int64 | 330.2 | 132.3 | 2.50× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,984.5 | 1,195.0 | 2.50× faster |
| integer minimum | 3 elements, int64 | 374.9 | 150.1 | 2.50× faster |
| Output reuse: ceil | 8 × 3, float64 | 392.4 | 157.1 | 2.50× faster |
| copy | 1,024 elements | 702.3 | 281.1 | 2.50× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,388.0 | 555.0 | 2.50× faster |
| matmul | 1,024 elements | 840.2 | 335.8 | 2.50× faster |
| integer maximum | 3 elements, int64 | 374.2 | 149.4 | 2.50× faster |
| unravel index | 3 elements | 796.5 | 317.2 | 2.51× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 870.5 | 346.5 | 2.51× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,370.5 | 545.5 | 2.51× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,315.5 | 1,318.0 | 2.52× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,385.0 | 550.5 | 2.52× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 4,500.0 | 1,788.0 | 2.52× faster |
| operator.left shift | 3 elements | 402.6 | 159.9 | 2.52× faster |
| multiply | 1,024 elements | 778.1 | 309.0 | 2.52× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 3,905.5 | 1,550.5 | 2.52× faster |
| Output reuse: floor | 8 × 3, float64 | 390.6 | 154.9 | 2.52× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,397.0 | 554.0 | 2.52× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,043.5 | 1,603.5 | 2.52× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,876.6 | 743.3 | 2.52× faster |
| Output reuse: arctan | 512 × 3, float64 | 8,886.9 | 3,519.9 | 2.52× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 1,341.0 | 531.0 | 2.53× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 1,206.0 | 477.5 | 2.53× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 18,873.5 | 7,471.5 | 2.53× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 17,696.5 | 7,005.5 | 2.53× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 17,038.5 | 6,743.0 | 2.53× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,338.0 | 529.5 | 2.53× faster |
| copysign | 1,024 elements | 1,264.6 | 500.3 | 2.53× faster |
| unique: return counts | 512 elements | 12,062.1 | 4,770.5 | 2.53× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 17,064.5 | 6,746.5 | 2.53× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 2,397.4 | 947.5 | 2.53× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,992.5 | 1,575.0 | 2.53× faster |
| integer negative | 3 elements, int64 | 350.9 | 138.4 | 2.54× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 905.5 | 357.0 | 2.54× faster |
| arcsin | 1,024 elements | 6,194.5 | 2,441.7 | 2.54× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,445.0 | 569.5 | 2.54× faster |
| fmin | 3 elements | 428.3 | 168.8 | 2.54× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 25,954.0 | 10,226.5 | 2.54× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,259.5 | 496.0 | 2.54× faster |
| positive | 3 elements | 337.2 | 132.7 | 2.54× faster |
| integer operator.bitwise and | 3 elements, int64 | 396.8 | 155.9 | 2.55× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,250.0 | 2,062.0 | 2.55× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 5,074.5 | 1,993.0 | 2.55× faster |
| diagonal | 1 × 3 | 617.5 | 242.2 | 2.55× faster |
| log2 | 1,024 elements | 7,400.2 | 2,901.4 | 2.55× faster |
| operator.xor | 3 elements | 400.7 | 157.1 | 2.55× faster |
| integer abs | 3 elements, int64 | 332.2 | 130.2 | 2.55× faster |
| where(condition): 2d | 8 × 2 | 666.0 | 260.8 | 2.55× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 23,825.0 | 9,320.5 | 2.56× faster |
| integer operator.absolute | 1,024 elements, int64 | 647.0 | 253.1 | 2.56× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 25,998.5 | 10,168.0 | 2.56× faster |
| integer operator.bitwise or | 3 elements, int64 | 400.8 | 156.5 | 2.56× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,392.5 | 543.5 | 2.56× faster |
| integer absolute | 3 elements, int64 | 333.4 | 130.1 | 2.56× faster |
| operator.xor | 1,024 elements | 698.3 | 272.4 | 2.56× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1,223.0 | 477.0 | 2.56× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,386.0 | 1,706.0 | 2.57× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,263.0 | 1,656.5 | 2.57× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 682.0 | 265.0 | 2.57× faster |
| minimum | 3 elements | 383.8 | 149.1 | 2.57× faster |
| Output reuse: abs | 8 × 3, float64 | 392.0 | 152.2 | 2.58× faster |
| result type | 1,024 elements | 185.0 | 71.8 | 2.58× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,832.0 | 1,099.0 | 2.58× faster |
| Output reuse: signbit | 8 × 3, float64 | 380.1 | 147.5 | 2.58× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 25,588.5 | 9,929.0 | 2.58× faster |
| flip | 1,024 elements | 416.8 | 161.7 | 2.58× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 18,005.5 | 6,983.5 | 2.58× faster |
| fmax | 3 elements | 426.8 | 165.5 | 2.58× faster |
| result type | 3 elements | 185.0 | 71.7 | 2.58× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 4,508.0 | 1,747.0 | 2.58× faster |
| diagonal | 32 × 32 | 626.1 | 242.4 | 2.58× faster |
| Output reuse: invert | 8 × 3, int64 | 375.6 | 145.4 | 2.58× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 25,825.5 | 9,997.0 | 2.58× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 23,830.0 | 9,222.0 | 2.58× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,220.0 | 472.0 | 2.58× faster |
| maximum | 3 elements | 383.1 | 148.1 | 2.59× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,302.5 | 503.5 | 2.59× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 5,541.5 | 2,137.5 | 2.59× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,051.0 | 1,561.0 | 2.60× faster |
| nonzero | 3 elements | 552.4 | 212.6 | 2.60× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,961.0 | 1,139.0 | 2.60× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,069.5 | 1,562.5 | 2.60× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 25,398.0 | 9,746.5 | 2.61× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 5,526.0 | 2,120.5 | 2.61× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,418.5 | 2,079.0 | 2.61× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 1,405.0 | 539.0 | 2.61× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,412.0 | 541.5 | 2.61× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,446.0 | 554.5 | 2.61× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 20,970.5 | 8,030.5 | 2.61× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,321.5 | 506.0 | 2.61× faster |
| Arguments: round decimals | 512 × 3, float64 | 3,830.2 | 1,465.5 | 2.61× faster |
| Arguments: tobytes order | 8 × 3, float64 | 400.7 | 153.2 | 2.62× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 479.0 | 183.0 | 2.62× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,277.5 | 1,251.5 | 2.62× faster |
| logical xor | 1,024 elements | 1,608.9 | 612.4 | 2.63× faster |
| shape | 3 elements | 220.2 | 83.8 | 2.63× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 24,991.0 | 9,498.5 | 2.63× faster |
| shape | 1,024 elements | 219.7 | 83.5 | 2.63× faster |
| frombuffer.offset | 1,024 elements | 477.9 | 181.5 | 2.63× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 24,875.0 | 9,444.0 | 2.63× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 873.5 | 331.0 | 2.64× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 17,121.5 | 6,484.0 | 2.64× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,077.0 | 1,165.0 | 2.64× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 17,169.5 | 6,499.5 | 2.64× faster |
| Output reuse: positive | 8 × 3, float64 | 389.2 | 147.3 | 2.64× faster |
| Output reuse: negative | 8 × 3, float64 | 389.1 | 147.2 | 2.64× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,536.5 | 2,094.5 | 2.64× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,398.5 | 529.0 | 2.64× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,373.5 | 2,031.0 | 2.65× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 25,113.0 | 9,481.5 | 2.65× faster |
| frombuffer.offset | 3 elements | 481.5 | 181.7 | 2.65× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 23,323.5 | 8,799.5 | 2.65× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,264.0 | 1,229.0 | 2.66× faster |
| vector norm: ord=0, axis=0 | 512 elements | 3,080.6 | 1,159.8 | 2.66× faster |
| Output reuse: isnan | 8 × 3, float64 | 392.9 | 147.9 | 2.66× faster |
| squeeze | 1 × 3 | 281.2 | 105.6 | 2.66× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 709.5 | 266.0 | 2.67× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 3,933.5 | 1,473.5 | 2.67× faster |
| interp.unordered | 3 elements | 831.5 | 311.2 | 2.67× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 408.1 | 152.7 | 2.67× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,464.0 | 547.0 | 2.68× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 677.5 | 253.0 | 2.68× faster |
| Output reuse: isfinite | 8 × 3, float64 | 394.5 | 147.3 | 2.68× faster |
| operator.right shift | 1,024 elements | 816.8 | 304.8 | 2.68× faster |
| flip | 3 elements | 417.3 | 155.7 | 2.68× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,507.5 | 2,053.5 | 2.68× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,459.5 | 2,032.5 | 2.69× faster |
| vstack | 1,024 elements | 2,542.6 | 946.2 | 2.69× faster |
| divide | 3 elements | 359.3 | 133.7 | 2.69× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,313.0 | 488.5 | 2.69× faster |
| mod | 3 elements | 391.1 | 145.5 | 2.69× faster |
| sqrt | 3 elements | 328.8 | 122.3 | 2.69× faster |
| Output reuse: log2 | 512 × 3, float64 | 10,768.6 | 4,001.6 | 2.69× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 18,853.0 | 7,001.0 | 2.69× faster |
| true divide | 3 elements | 359.9 | 133.6 | 2.69× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,405.0 | 521.5 | 2.69× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 13,045.0 | 4,840.5 | 2.69× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,388.0 | 515.0 | 2.70× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,210.0 | 1,189.5 | 2.70× faster |
| dot | 1,024 elements | 643.7 | 238.5 | 2.70× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 1,236.0 | 457.9 | 2.70× faster |
| Output reuse: log1p | 512 × 3, float64 | 12,847.6 | 4,752.2 | 2.70× faster |
| integer divide | 3 elements, int64 | 835.6 | 308.7 | 2.71× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 4,163.0 | 1,537.0 | 2.71× faster |
| Output reuse: arcsin | 512 × 3, float64 | 9,213.4 | 3,399.7 | 2.71× faster |
| Output reuse: fabs | 8 × 3, float64 | 397.5 | 146.6 | 2.71× faster |
| minimum | 1,024 elements | 694.6 | 256.0 | 2.71× faster |
| integer operator.not equal | 3 elements, int64 | 395.4 | 145.6 | 2.72× faster |
| diff | 1,024 elements | 2,288.1 | 842.4 | 2.72× faster |
| integer operator.less equal | 3 elements, int64 | 395.8 | 145.7 | 2.72× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 18,614.5 | 6,849.0 | 2.72× faster |
| Output reuse: isneginf | 512 × 3, float64 | 2,001.2 | 735.7 | 2.72× faster |
| integer operator.equal | 3 elements, int64 | 397.2 | 145.9 | 2.72× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,410.5 | 518.0 | 2.72× faster |
| integer operator.invert | 3 elements, int64 | 351.8 | 129.1 | 2.73× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,224.0 | 1,183.0 | 2.73× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 23,450.5 | 8,601.0 | 2.73× faster |
| where(condition): 2d | 512 × 2 | 5,477.9 | 2,009.1 | 2.73× faster |
| integer minimum | 1,024 elements, int64 | 822.0 | 301.2 | 2.73× faster |
| remainder | 3 elements | 391.4 | 143.2 | 2.73× faster |
| Output reuse: hypot | 8 × 3, float64 | 815.3 | 298.2 | 2.73× faster |
| interp | 3 elements | 832.0 | 304.2 | 2.74× faster |
| integer true divide | 3 elements, int64 | 844.9 | 308.9 | 2.74× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,440.5 | 526.5 | 2.74× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,406.5 | 514.0 | 2.74× faster |
| integer operator.greater equal | 3 elements, int64 | 396.5 | 144.8 | 2.74× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,383.0 | 504.5 | 2.74× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,118.5 | 1,498.0 | 2.75× faster |
| integer operator.less | 3 elements, int64 | 399.9 | 145.4 | 2.75× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 3,848.0 | 1,399.0 | 2.75× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 4,700.0 | 1,708.0 | 2.75× faster |
| Output reuse: isinf | 8 × 3, float64 | 396.0 | 143.9 | 2.75× faster |
| argwhere | 1,024 elements | 5,161.4 | 1,875.5 | 2.75× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 519.0 | 188.5 | 2.75× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 19,143.0 | 6,949.0 | 2.75× faster |
| integer operator.greater | 3 elements, int64 | 400.4 | 145.2 | 2.76× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 23,978.0 | 8,694.5 | 2.76× faster |
| arccos | 1,024 elements | 6,343.4 | 2,297.2 | 2.76× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 4,185.5 | 1,514.5 | 2.76× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 501.0 | 181.0 | 2.77× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 706.0 | 255.0 | 2.77× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,332.5 | 2,282.5 | 2.77× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 24,063.5 | 8,669.0 | 2.78× faster |
| maximum | 1,024 elements | 708.9 | 255.0 | 2.78× faster |
| in-place floor divide | 3 elements | 933.5 | 335.5 | 2.78× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,363.5 | 1,208.5 | 2.78× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,441.0 | 2,312.0 | 2.79× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,411.5 | 506.5 | 2.79× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 3,888.5 | 1,395.0 | 2.79× faster |
| argmin | 1,024 elements | 1,143.2 | 410.1 | 2.79× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 714.0 | 256.0 | 2.79× faster |
| integer operator.positive | 3 elements, int64 | 350.5 | 125.6 | 2.79× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,344.5 | 2,269.5 | 2.80× faster |
| reshape | 3 elements | 703.2 | 251.5 | 2.80× faster |
| round.decimals | 3 elements | 2,398.1 | 857.4 | 2.80× faster |
| 2D vector unary plus | pre-existing rows | 355.6 | 127.1 | 2.80× faster |
| around.decimals | 3 elements | 2,395.6 | 855.9 | 2.80× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,184.0 | 423.0 | 2.80× faster |
| integer maximum | 1,024 elements, int64 | 842.4 | 300.5 | 2.80× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 722.0 | 257.5 | 2.80× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,264.5 | 1,162.5 | 2.81× faster |
| Output reuse: arccos | 512 × 3, float64 | 9,568.8 | 3,406.6 | 2.81× faster |
| abs | 3 elements | 346.6 | 123.3 | 2.81× faster |
| 3D vector absolute value | pre-existing rows | 348.4 | 123.9 | 2.81× faster |
| 2D vector absolute value | pre-existing rows | 346.5 | 123.1 | 2.81× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,486.0 | 2,304.0 | 2.82× faster |
| Arguments: take wrap | 512 × 3, float64 | 3,130.0 | 1,110.1 | 2.82× faster |
| 3D vector unary plus | pre-existing rows | 356.5 | 126.4 | 2.82× faster |
| arange | 3 elements | 373.2 | 132.3 | 2.82× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 4,514.0 | 1,599.5 | 2.82× faster |
| negative | 3 elements | 346.3 | 122.6 | 2.82× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 4,684.5 | 1,658.0 | 2.83× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,982.5 | 701.5 | 2.83× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,114.5 | 1,102.0 | 2.83× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 19,094.0 | 6,752.0 | 2.83× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,959.5 | 1,046.0 | 2.83× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 8,248.5 | 2,914.0 | 2.83× faster |
| integer operator.absolute | 3 elements, int64 | 352.7 | 124.5 | 2.83× faster |
| absolute | 3 elements | 349.0 | 123.1 | 2.84× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,493.0 | 2,289.5 | 2.84× faster |
| Arguments: index range | 512 × 3, float64 | 26,903.3 | 9,472.8 | 2.84× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,364.5 | 1,183.5 | 2.84× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,514.5 | 1,236.0 | 2.84× faster |
| vecdot | 1,024 elements | 787.8 | 276.7 | 2.85× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 1,438.5 | 505.0 | 2.85× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 1,189.5 | 417.5 | 2.85× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,495.5 | 1,226.0 | 2.85× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 1,774.0 | 622.0 | 2.85× faster |
| arange | 1,024 elements | 685.7 | 240.3 | 2.85× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,156.0 | 404.5 | 2.86× faster |
| fliplr | 3 elements | 344.6 | 120.5 | 2.86× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,321.5 | 2,210.5 | 2.86× faster |
| fliplr | 1,024 elements | 343.9 | 120.2 | 2.86× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,404.0 | 490.5 | 2.86× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,349.0 | 1,516.0 | 2.87× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 721.0 | 251.0 | 2.87× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,457.0 | 1,550.5 | 2.87× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,448.5 | 503.5 | 2.88× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,878.0 | 1,693.5 | 2.88× faster |
| operator.matmul | 1,024 elements | 837.2 | 290.6 | 2.88× faster |
| integer operator.negative | 3 elements, int64 | 373.1 | 129.2 | 2.89× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 643.5 | 222.8 | 2.89× faster |
| linspace: dtype=bool | 512 samples | 5,934.5 | 2,054.4 | 2.89× faster |
| ones | 1,024 elements | 1,099.0 | 380.3 | 2.89× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,993.5 | 1,726.5 | 2.89× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 4,548.0 | 1,572.0 | 2.89× faster |
| logical not | 3 elements | 348.5 | 120.4 | 2.89× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,183.0 | 408.5 | 2.90× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,411.5 | 1,522.0 | 2.90× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,640.0 | 1,600.0 | 2.90× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,178.0 | 406.0 | 2.90× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,346.0 | 1,497.5 | 2.90× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 2,155.2 | 742.2 | 2.90× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,393.5 | 1,512.0 | 2.91× faster |
| Output reuse: sign | 512 × 3, float64 | 1,633.5 | 561.8 | 2.91× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 8,075.5 | 2,777.0 | 2.91× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,444.5 | 496.5 | 2.91× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 2,158.6 | 741.6 | 2.91× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,459.5 | 1,530.5 | 2.91× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 23,253.5 | 7,959.0 | 2.92× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,461.5 | 1,525.5 | 2.92× faster |
| Arguments: unique equal nan | 512 elements | 11,100.9 | 3,794.9 | 2.93× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 23,484.5 | 8,027.5 | 2.93× faster |
| left shift | 1,024 elements | 688.9 | 235.1 | 2.93× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 4,081.5 | 1,392.5 | 2.93× faster |
| array equiv | 1,024 elements | 1,972.6 | 671.7 | 2.94× faster |
| Output reuse: isposinf | 512 × 3, float64 | 2,461.5 | 837.6 | 2.94× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,115.5 | 1,058.0 | 2.94× faster |
| Output reuse: fmin | 8 × 3, float64 | 643.8 | 218.5 | 2.95× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,508.0 | 1,527.0 | 2.95× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,746.5 | 1,943.5 | 2.96× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,467.5 | 496.0 | 2.96× faster |
| linspace: dtype=float64 | 512 samples | 5,449.2 | 1,839.6 | 2.96× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,656.5 | 1,570.0 | 2.97× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 17,946.5 | 6,048.0 | 2.97× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 17,939.5 | 6,041.5 | 2.97× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,437.5 | 484.0 | 2.97× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,186.0 | 399.0 | 2.97× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 4,533.0 | 1,524.5 | 2.97× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,191.0 | 400.0 | 2.98× faster |
| Arguments: reshape copy | 8 × 3, float64 | 1,077.6 | 361.5 | 2.98× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,971.1 | 660.6 | 2.98× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,969.0 | 995.0 | 2.98× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 595.0 | 199.3 | 2.99× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,503.1 | 503.3 | 2.99× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,270.0 | 1,094.0 | 2.99× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,191.5 | 398.5 | 2.99× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,720.0 | 1,578.5 | 2.99× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,223.0 | 409.0 | 2.99× faster |
| sign | 1,024 elements | 1,210.6 | 404.7 | 2.99× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,511.0 | 1,505.5 | 3.00× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 748.0 | 249.5 | 3.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,524.0 | 508.0 | 3.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,395.0 | 465.0 | 3.00× faster |
| integer positive | 1,024 elements, int64 | 599.5 | 199.8 | 3.00× faster |
| Arguments: stack axis | 8 × 3, float64 | 2,248.9 | 749.3 | 3.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,408.0 | 469.0 | 3.00× faster |
| column stack | 3 elements | 1,692.5 | 563.2 | 3.01× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 4,607.0 | 1,530.5 | 3.01× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 1,199.5 | 398.0 | 3.01× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,716.5 | 1,232.5 | 3.02× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,713.0 | 1,562.5 | 3.02× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,331.0 | 441.0 | 3.02× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,717.0 | 1,893.5 | 3.02× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 4,559.0 | 1,509.5 | 3.02× faster |
| Arguments: take wrap | 8 × 3, float64 | 1,008.1 | 333.2 | 3.03× faster |
| around.decimals | 1,024 elements | 3,747.3 | 1,238.5 | 3.03× faster |
| stack | 1,024 elements | 2,545.1 | 841.0 | 3.03× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 711.5 | 235.0 | 3.03× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 751.0 | 248.0 | 3.03× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,392.0 | 459.5 | 3.03× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,225.5 | 404.5 | 3.03× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,218.5 | 402.0 | 3.03× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 1,328.5 | 438.0 | 3.03× faster |
| ptp | 1,024 elements | 2,507.0 | 826.3 | 3.03× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,809.0 | 1,255.0 | 3.04× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 747.0 | 246.0 | 3.04× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,784.5 | 1,575.5 | 3.04× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 21,059.0 | 6,933.5 | 3.04× faster |
| fmin.different | 3 elements | 388.5 | 127.9 | 3.04× faster |
| array equal | 1,024 elements | 1,695.0 | 557.5 | 3.04× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,285.1 | 421.5 | 3.05× faster |
| vstack | 3 elements | 1,912.0 | 626.8 | 3.05× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 13,085.5 | 4,289.5 | 3.05× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 1,194.5 | 391.5 | 3.05× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,091.0 | 1,012.0 | 3.05× faster |
| round.decimals | 1,024 elements | 3,769.0 | 1,232.7 | 3.06× faster |
| expm1 | 1,024 elements | 7,463.8 | 2,439.8 | 3.06× faster |
| flatnonzero | 3 elements | 925.8 | 302.6 | 3.06× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 1,221.0 | 399.0 | 3.06× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 21,644.5 | 7,062.5 | 3.06× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,947.0 | 1,285.5 | 3.07× faster |
| diag | 3 elements | 1,072.6 | 349.2 | 3.07× faster |
| ix  | 1,024 elements | 1,865.8 | 606.6 | 3.08× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 3,835.5 | 1,246.0 | 3.08× faster |
| integer operator.true divide | 3 elements, int64 | 860.9 | 279.6 | 3.08× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,524.5 | 495.0 | 3.08× faster |
| Output reuse: floor divide | 512 × 3, float64 | 13,663.5 | 4,435.5 | 3.08× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,320.5 | 428.5 | 3.08× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,319.5 | 428.0 | 3.08× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,408.5 | 456.5 | 3.09× faster |
| Output reuse: radians | 512 × 3, float64 | 2,414.9 | 782.6 | 3.09× faster |
| Output reuse: divmod | 512 × 3, float64 | 14,955.4 | 4,844.9 | 3.09× faster |
| Output reuse: cos | 512 × 3, float64 | 10,699.6 | 3,465.2 | 3.09× faster |
| 3D vector negation | pre-existing rows | 365.2 | 118.2 | 3.09× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 701.5 | 227.0 | 3.09× faster |
| random.rand | 3 elements | 540.6 | 174.9 | 3.09× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,329.5 | 430.0 | 3.09× faster |
| distance | 1,024 elements | 2,343.3 | 757.5 | 3.09× faster |
| inner | 1,024 elements | 868.1 | 280.6 | 3.09× faster |
| 2D vector negation | pre-existing rows | 365.1 | 118.0 | 3.09× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 3,560.0 | 1,150.5 | 3.09× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,885.5 | 1,255.5 | 3.09× faster |
| Arguments: take clip | 8 × 3, float64 | 1,009.4 | 326.1 | 3.10× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 3,831.0 | 1,236.5 | 3.10× faster |
| logical not | 1,024 elements | 1,096.8 | 354.0 | 3.10× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 656.0 | 211.5 | 3.10× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,881.0 | 1,250.5 | 3.10× faster |
| Output reuse: fmax | 8 × 3, float64 | 649.0 | 209.1 | 3.10× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,886.0 | 1,252.0 | 3.10× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 754.5 | 243.0 | 3.10× faster |
| Output reuse: clip | 8 × 3, float64 | 1,817.8 | 584.5 | 3.11× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,166.0 | 374.5 | 3.11× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 4,658.5 | 1,496.0 | 3.11× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,339.0 | 429.5 | 3.12× faster |
| squared length | 1,024 elements | 724.7 | 232.4 | 3.12× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,540.0 | 1,771.5 | 3.13× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,287.0 | 411.5 | 3.13× faster |
| sort | 3 elements, non-monotonic | 876.4 | 280.2 | 3.13× faster |
| linspace: dtype=int64 | 512 samples | 6,832.4 | 2,182.4 | 3.13× faster |
| Arguments: diff order axis | 512 × 3, float64 | 9,392.4 | 2,991.3 | 3.14× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,488.5 | 474.0 | 3.14× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,508.9 | 480.2 | 3.14× faster |
| variable-count repeat | 512 elements, float64, reversed | 15,624.5 | 4,972.0 | 3.14× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,818.5 | 1,215.0 | 3.14× faster |
| Array method: prod | 3 elements | 650.8 | 207.0 | 3.14× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 21,475.0 | 6,826.0 | 3.15× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 6,118.5 | 1,940.5 | 3.15× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,317.0 | 417.5 | 3.15× faster |
| diag | 32 elements | 1,417.5 | 449.0 | 3.16× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,479.0 | 468.0 | 3.16× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,171.0 | 370.5 | 3.16× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,479.5 | 468.0 | 3.16× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,355.0 | 428.5 | 3.16× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,388.5 | 439.0 | 3.16× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,714.0 | 1,488.5 | 3.17× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,962.5 | 1,250.5 | 3.17× faster |
| ix  | 3 elements | 1,849.4 | 583.3 | 3.17× faster |
| isneginf | 1,024 elements | 1,758.0 | 554.1 | 3.17× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 4,068.5 | 1,282.0 | 3.17× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,489.0 | 468.5 | 3.18× faster |
| Arguments: clip aliases | 512 × 3, float64 | 2,968.7 | 933.3 | 3.18× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 3,619.0 | 1,135.5 | 3.19× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,464.0 | 459.0 | 3.19× faster |
| broadcast arrays | 3 elements | 1,113.9 | 348.9 | 3.19× faster |
| Arguments: clip bounds | 512 × 3, float64 | 2,574.7 | 805.9 | 3.19× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 1,094.3 | 342.4 | 3.20× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 366.7 | 114.7 | 3.20× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,335.0 | 417.5 | 3.20× faster |
| broadcast arrays | 1,024 elements | 1,116.8 | 349.2 | 3.20× faster |
| Arguments: searchsorted right | 512 elements | 954.1 | 298.3 | 3.20× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,081.0 | 1,275.5 | 3.20× faster |
| in-place power | 3 elements | 445.0 | 139.0 | 3.20× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,139.0 | 1,292.0 | 3.20× faster |
| variable-count repeat | 512 elements, float64, contiguous | 15,150.5 | 4,725.5 | 3.21× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 18,476.5 | 5,758.5 | 3.21× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 18,430.0 | 5,738.5 | 3.21× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,594.5 | 1,429.0 | 3.22× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,396.0 | 433.5 | 3.22× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,501.0 | 1,708.0 | 3.22× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,554.5 | 1,723.0 | 3.22× faster |
| deg2rad | 1,024 elements | 1,746.3 | 541.7 | 3.22× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,325.0 | 411.0 | 3.22× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,968.5 | 1,540.5 | 3.23× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 3,904.0 | 1,209.5 | 3.23× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 5,197.5 | 1,610.0 | 3.23× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,392.5 | 431.0 | 3.23× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 7,268.3 | 2,249.3 | 3.23× faster |
| radians | 1,024 elements | 1,760.5 | 542.4 | 3.25× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,818.0 | 1,176.0 | 3.25× faster |
| trace | 32 × 32 | 1,008.3 | 310.3 | 3.25× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,316.5 | 405.0 | 3.25× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,437.0 | 442.0 | 3.25× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,325.0 | 407.5 | 3.25× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,148.5 | 1,581.0 | 3.26× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,422.0 | 436.0 | 3.26× faster |
| Output reuse: fmax | 512 × 3, float64 | 1,394.2 | 427.4 | 3.26× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,486.9 | 455.8 | 3.26× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,944.7 | 595.9 | 3.26× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,202.0 | 368.0 | 3.27× faster |
| integer operator.positive | 1,024 elements, int64 | 621.5 | 190.2 | 3.27× faster |
| degrees | 1,024 elements | 1,745.8 | 533.8 | 3.27× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,354.0 | 414.0 | 3.27× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,049.0 | 1,238.0 | 3.27× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,486.4 | 453.9 | 3.27× faster |
| rad2deg | 1,024 elements | 1,748.9 | 533.9 | 3.28× faster |
| Array protocol: contains | 1,024 int64 elements | 1,870.1 | 570.7 | 3.28× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,198.0 | 1,281.0 | 3.28× faster |
| Output reuse: minimum | 512 × 3, float64 | 1,396.3 | 426.0 | 3.28× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,436.0 | 438.0 | 3.28× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,224.5 | 1,591.5 | 3.28× faster |
| bool | scalar 1,024 | 275.7 | 83.9 | 3.29× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,434.0 | 436.0 | 3.29× faster |
| Output reuse: fmin | 512 × 3, float64 | 1,398.4 | 425.1 | 3.29× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 756.0 | 229.5 | 3.29× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 3,675.5 | 1,114.0 | 3.30× faster |
| log10 | 1,024 elements | 9,323.7 | 2,825.8 | 3.30× faster |
| bool | scalar 3 | 276.3 | 83.7 | 3.30× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,517.5 | 459.6 | 3.30× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,422.0 | 430.5 | 3.30× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,874.5 | 1,475.5 | 3.30× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 18,597.5 | 5,627.0 | 3.31× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 1,108.9 | 335.0 | 3.31× faster |
| Array protocol: reversed | 1,024 int64 elements | 26,428.7 | 7,981.2 | 3.31× faster |
| eye | 2 × 2 | 1,097.8 | 331.2 | 3.31× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 1,105.8 | 333.3 | 3.32× faster |
| Array method: sum | 1,024 elements | 776.2 | 233.5 | 3.32× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,098.5 | 1,231.5 | 3.33× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 3,911.5 | 1,174.0 | 3.33× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,293.5 | 388.0 | 3.33× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,449.0 | 434.5 | 3.33× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,434.5 | 429.0 | 3.34× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 11,992.5 | 3,584.5 | 3.35× faster |
| array equiv | 3 elements | 1,580.5 | 472.4 | 3.35× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,050.0 | 1,210.5 | 3.35× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,433.5 | 427.5 | 3.35× faster |
| Array method: min | 3 elements | 547.6 | 163.2 | 3.36× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,176.0 | 1,244.5 | 3.36× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,214.5 | 361.5 | 3.36× faster |
| in-place power | 1,024 elements | 783.0 | 233.0 | 3.36× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 12,850.0 | 3,820.0 | 3.36× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,399.5 | 415.5 | 3.37× faster |
| in-place left shift | 1,024 elements | 1,173.0 | 348.0 | 3.37× faster |
| ones like | 1,024 elements | 1,407.0 | 417.4 | 3.37× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,964.3 | 582.5 | 3.37× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,505.5 | 1,334.5 | 3.38× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 703.7 | 208.4 | 3.38× faster |
| Output reuse: degrees | 512 × 3, float64 | 2,408.6 | 713.1 | 3.38× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,625.0 | 1,368.0 | 3.38× faster |
| sum method: out | 8 × 4 × 3, float64 | 1,881.0 | 556.0 | 3.38× faster |
| Array method: prod | 1,024 elements | 1,721.0 | 508.2 | 3.39× faster |
| Output reuse: expm1 | 512 × 3, float64 | 11,563.4 | 3,414.3 | 3.39× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 12,798.5 | 3,778.5 | 3.39× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,463.0 | 431.5 | 3.39× faster |
| cumsum | 1,024 elements | 3,973.6 | 1,171.6 | 3.39× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 2,135.5 | 629.5 | 3.39× faster |
| variable-count repeat | 512 elements, int64, contiguous | 14,953.5 | 4,404.5 | 3.40× faster |
| variable-count repeat | 512 elements, int64, reversed | 15,655.5 | 4,605.5 | 3.40× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 11,769.5 | 3,460.5 | 3.40× faster |
| Arguments: index range | 8 × 3, float64 | 2,155.4 | 633.0 | 3.41× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 2,985.4 | 876.7 | 3.41× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,444.0 | 424.0 | 3.41× faster |
| moveaxis | 1 × 3 | 2,131.5 | 625.4 | 3.41× faster |
| Output reuse: maximum | 512 × 3, float64 | 1,400.1 | 410.7 | 3.41× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,776.0 | 1,107.5 | 3.41× faster |
| Array method: max | 3 elements | 546.6 | 160.3 | 3.41× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,461.5 | 428.5 | 3.41× faster |
| operator.left shift | 1,024 elements | 720.2 | 210.9 | 3.41× faster |
| moveaxis | 16 × 64 | 2,134.2 | 624.3 | 3.42× faster |
| Output reuse: copysign | 8 × 3, float64 | 635.9 | 185.9 | 3.42× faster |
| Output reuse: log10 | 512 × 3, float64 | 13,668.4 | 3,991.7 | 3.42× faster |
| trace | 1 × 3 | 992.3 | 289.7 | 3.43× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 1,813.0 | 529.0 | 3.43× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,116.5 | 1,200.0 | 3.43× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 3,669.1 | 1,068.4 | 3.43× faster |
| Output reuse: sum | 512 × 3, float64 | 8,925.3 | 2,598.8 | 3.43× faster |
| linspace: retstep=True | 512 samples | 5,151.4 | 1,497.3 | 3.44× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,413.0 | 410.5 | 3.44× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,412.0 | 410.0 | 3.44× faster |
| Output reuse: stack | 8 × 3, float64 | 2,256.0 | 654.9 | 3.44× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,354.5 | 392.5 | 3.45× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,477.5 | 428.0 | 3.45× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 3,035.6 | 877.0 | 3.46× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,340.0 | 386.5 | 3.47× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 11,867.0 | 3,419.5 | 3.47× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 6,176.0 | 1,779.0 | 3.47× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 11,886.5 | 3,420.5 | 3.48× faster |
| full | 1,024 elements | 1,049.7 | 301.7 | 3.48× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,217.0 | 349.5 | 3.48× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 3,518.5 | 1,009.5 | 3.49× faster |
| full like | 1,024 elements | 1,204.7 | 345.2 | 3.49× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 11,716.5 | 3,355.5 | 3.49× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,916.0 | 1,407.5 | 3.49× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 19,613.5 | 5,614.5 | 3.49× faster |
| eye | 32 × 32 | 1,495.7 | 427.7 | 3.50× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,754.5 | 1,645.5 | 3.50× faster |
| cross | 1,024 × 3 | 22,439.8 | 6,416.6 | 3.50× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,507.5 | 1,287.5 | 3.50× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 3,791.2 | 1,082.8 | 3.50× faster |
| array equal | 3 elements | 1,332.0 | 380.3 | 3.50× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 19,222.5 | 5,483.5 | 3.51× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 1,082.0 | 308.5 | 3.51× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 6,169.5 | 1,758.0 | 3.51× faster |
| diff | 3 elements | 1,816.8 | 517.3 | 3.51× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,179.5 | 1,190.0 | 3.51× faster |
| nanmax | 1,024 elements, finite/NaN | 3,134.8 | 892.1 | 3.51× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,946.0 | 1,407.5 | 3.51× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,629.5 | 1,032.5 | 3.52× faster |
| Output reuse: argmax | 8 × 3, float64 | 943.5 | 268.3 | 3.52× faster |
| rollaxis | 16 × 64 | 619.7 | 175.8 | 3.53× faster |
| Output reuse: round | 512 × 3, float64 | 1,371.9 | 389.1 | 3.53× faster |
| isposinf | 1,024 elements | 2,196.2 | 622.6 | 3.53× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,505.0 | 426.5 | 3.53× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 5,025.0 | 1,423.5 | 3.53× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 11,820.5 | 3,346.5 | 3.53× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 13,058.0 | 3,695.5 | 3.53× faster |
| Output reuse: maximum | 8 × 3, float64 | 657.9 | 186.1 | 3.54× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 19,965.5 | 5,647.5 | 3.54× faster |
| rollaxis | 1 × 3 | 615.2 | 174.0 | 3.54× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,589.0 | 1,296.0 | 3.54× faster |
| hstack | 1,024 elements | 1,857.0 | 524.2 | 3.54× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 12,804.5 | 3,612.0 | 3.54× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,449.0 | 408.5 | 3.55× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,724.0 | 1,331.5 | 3.55× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,455.0 | 410.0 | 3.55× faster |
| Output reuse: minimum | 8 × 3, float64 | 659.4 | 185.7 | 3.55× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,665.0 | 1,311.5 | 3.56× faster |
| Output reuse: ptp | 8 × 3, float64 | 3,231.3 | 908.3 | 3.56× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 21,624.0 | 6,070.5 | 3.56× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 6,532.0 | 1,827.5 | 3.57× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 1,077.5 | 301.0 | 3.58× faster |
| Output reuse: copysign | 512 × 3, float64 | 1,881.4 | 524.5 | 3.59× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 5,054.0 | 1,407.5 | 3.59× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 19,771.5 | 5,502.0 | 3.59× faster |
| sin out | 512 elements | 4,029.1 | 1,120.1 | 3.60× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 2,580.5 | 717.1 | 3.60× faster |
| logical or | 1,024 elements | 1,618.8 | 449.4 | 3.60× faster |
| Output reuse: argmin | 8 × 3, float64 | 928.5 | 257.7 | 3.60× faster |
| sin | 1,024 elements | 6,828.3 | 1,893.9 | 3.61× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,808.0 | 1,332.5 | 3.61× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,259.5 | 349.0 | 3.61× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,366.0 | 378.0 | 3.61× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 13,701.0 | 3,790.5 | 3.61× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,572.5 | 1,264.0 | 3.62× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 22,044.0 | 6,089.0 | 3.62× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 11,195.5 | 3,089.0 | 3.62× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,796.0 | 1,322.5 | 3.63× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,693.5 | 1,293.5 | 3.63× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,627.5 | 999.5 | 3.63× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,470.5 | 405.0 | 3.63× faster |
| linalg.norm | 1,024 elements | 1,147.7 | 315.8 | 3.63× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 27,701.5 | 7,610.5 | 3.64× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 13,835.0 | 3,797.5 | 3.64× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 11,199.0 | 3,070.5 | 3.65× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 6,315.5 | 1,729.5 | 3.65× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,685.5 | 1,283.0 | 3.65× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,606.0 | 1,259.0 | 3.66× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 12,380.0 | 3,382.5 | 3.66× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,953.0 | 1,353.0 | 3.66× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 11,439.0 | 3,120.5 | 3.67× faster |
| cos | 1,024 elements | 7,582.2 | 2,065.5 | 3.67× faster |
| amin | 1,024 elements | 1,448.6 | 393.7 | 3.68× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 12,254.0 | 3,329.5 | 3.68× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,664.0 | 1,266.5 | 3.68× faster |
| nanmin | 1,024 elements, finite/NaN | 3,087.2 | 835.8 | 3.69× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 12,264.5 | 3,317.5 | 3.70× faster |
| Arguments: fromiter count | 512 Python integers | 10,265.7 | 2,775.5 | 3.70× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,638.0 | 1,252.0 | 3.70× faster |
| Array protocol: iter | 1,024 int64 elements | 29,049.2 | 7,828.0 | 3.71× faster |
| stack | 3 elements | 1,797.6 | 483.2 | 3.72× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,773.0 | 1,282.5 | 3.72× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 11,966.5 | 3,209.5 | 3.73× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,724.0 | 1,534.5 | 3.73× faster |
| Output reuse: positive | 512 × 3, float64 | 1,006.1 | 269.7 | 3.73× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 21,673.5 | 5,799.5 | 3.74× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,545.0 | 1,215.0 | 3.74× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,714.5 | 1,260.0 | 3.74× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,716.5 | 1,527.5 | 3.74× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 13,735.0 | 3,669.5 | 3.74× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,720.5 | 1,261.0 | 3.74× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 2,011.6 | 536.7 | 3.75× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,616.5 | 1,231.5 | 3.75× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 11,435.0 | 3,048.5 | 3.75× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 11,349.5 | 3,024.5 | 3.75× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,750.5 | 1,529.5 | 3.76× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,743.5 | 1,261.5 | 3.76× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 2,554.5 | 679.0 | 3.76× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,748.0 | 1,527.0 | 3.76× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 3,708.2 | 984.9 | 3.77× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 13,947.5 | 3,696.5 | 3.77× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,576.5 | 1,210.0 | 3.78× faster |
| linspace: endpoint=False | 512 samples | 4,746.8 | 1,254.8 | 3.78× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,758.0 | 1,256.0 | 3.79× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,726.5 | 1,246.5 | 3.79× faster |
| ravel multi index | 3 elements | 999.6 | 263.4 | 3.79× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,774.0 | 1,521.0 | 3.80× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,751.5 | 1,247.5 | 3.81× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 1,217.9 | 319.7 | 3.81× faster |
| int64 | scalar 3 | 310.1 | 81.4 | 3.81× faster |
| take | 3 elements | 964.1 | 252.9 | 3.81× faster |
| Output reuse: sin | 512 × 3, float64 | 10,353.1 | 2,709.9 | 3.82× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,413.5 | 1,678.5 | 3.82× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 19,964.0 | 5,211.0 | 3.83× faster |
| Output reuse: equal | 8 × 3, float64 | 642.1 | 167.5 | 3.83× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,702.0 | 1,486.5 | 3.84× faster |
| Output reuse: greater | 8 × 3, float64 | 640.2 | 166.6 | 3.84× faster |
| Output reuse: less equal | 8 × 3, float64 | 641.9 | 167.0 | 3.84× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 1,225.8 | 318.7 | 3.85× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 11,302.0 | 2,938.0 | 3.85× faster |
| Output reuse: not equal | 8 × 3, float64 | 645.1 | 167.1 | 3.86× faster |
| fabs | 1,024 elements | 1,773.3 | 459.0 | 3.86× faster |
| Output reuse: less | 8 × 3, float64 | 640.8 | 165.8 | 3.86× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 1,489.0 | 385.0 | 3.87× faster |
| Array method: any | 3 elements | 1,243.4 | 321.0 | 3.87× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 5,138.0 | 1,321.0 | 3.89× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,376.5 | 1,636.0 | 3.90× faster |
| Arguments: searchsorted right | 8 elements | 931.3 | 238.8 | 3.90× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 2,396.9 | 614.6 | 3.90× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 3,191.5 | 818.0 | 3.90× faster |
| fromiter | 1,024 elements | 20,055.6 | 5,140.0 | 3.90× faster |
| Output reuse: greater equal | 8 × 3, float64 | 642.5 | 164.6 | 3.90× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,691.5 | 1,452.0 | 3.92× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 5,128.5 | 1,308.0 | 3.92× faster |
| Output reuse: tan | 512 × 3, float64 | 11,066.2 | 2,821.2 | 3.92× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 3,481.1 | 886.0 | 3.93× faster |
| bincount | 1,024 elements | 1,321.4 | 335.7 | 3.94× faster |
| Arguments: index tuple | 8 × 3, float64 | 1,690.4 | 429.2 | 3.94× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 7,347.5 | 1,861.0 | 3.95× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 5,516.5 | 1,397.0 | 3.95× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,832.5 | 1,475.5 | 3.95× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,923.5 | 1,498.5 | 3.95× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 5,229.5 | 1,320.0 | 3.96× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,180.5 | 1,306.0 | 3.97× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 13,054.5 | 3,285.5 | 3.97× faster |
| intp | scalar 3 | 321.1 | 80.8 | 3.97× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,735.5 | 1,190.0 | 3.98× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 5,606.5 | 1,401.5 | 4.00× faster |
| Arguments: index tuple | 512 × 3, float64 | 1,681.7 | 420.3 | 4.00× faster |
| outer | 1,024 elements | 12,336.3 | 3,082.3 | 4.00× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,087.5 | 1,019.0 | 4.01× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 3,906.2 | 971.6 | 4.02× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 869.9 | 216.1 | 4.03× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,177.5 | 1,036.5 | 4.03× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,708.0 | 1,415.5 | 4.03× faster |
| positive | 1,024 elements | 817.5 | 202.6 | 4.04× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,344.0 | 333.0 | 4.04× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,098.0 | 1,262.5 | 4.04× faster |
| linalg.det | 32 × 32 | 9,547.7 | 2,363.4 | 4.04× faster |
| Output reuse: logical not | 512 × 3, float64 | 1,498.0 | 370.5 | 4.04× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,318.5 | 573.0 | 4.05× faster |
| Array protocol: iter | 3 int64 elements | 572.2 | 141.0 | 4.06× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,260.5 | 310.5 | 4.06× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,192.0 | 1,031.0 | 4.07× faster |
| 2D vector addition | indexed row, tuple as right operand | 902.9 | 222.0 | 4.07× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,119.0 | 1,258.5 | 4.07× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,280.0 | 560.5 | 4.07× faster |
| intp | scalar 1,024 | 332.0 | 81.6 | 4.07× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 21,699.5 | 5,333.0 | 4.07× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 4,071.5 | 999.5 | 4.07× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 13,526.0 | 3,320.0 | 4.07× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 1,150.6 | 282.3 | 4.08× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,242.5 | 549.5 | 4.08× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 893.4 | 218.7 | 4.09× faster |
| 2D vector addition | indexed row, tuple as left operand | 890.7 | 217.9 | 4.09× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 888.5 | 217.3 | 4.09× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 13,506.5 | 3,298.5 | 4.09× faster |
| determinant | 32 × 32 | 9,630.4 | 2,348.8 | 4.10× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 887.0 | 216.1 | 4.10× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 21,264.5 | 5,179.0 | 4.11× faster |
| tan | 1,024 elements | 8,107.5 | 1,974.3 | 4.11× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 7,229.0 | 1,757.5 | 4.11× faster |
| amax | 1,024 elements | 1,435.0 | 348.6 | 4.12× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 899.7 | 218.2 | 4.12× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,276.0 | 1,036.5 | 4.13× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 20,761.0 | 5,030.0 | 4.13× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,512.0 | 608.5 | 4.13× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 21,179.0 | 5,129.5 | 4.13× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 901.0 | 218.2 | 4.13× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 13,368.5 | 3,237.0 | 4.13× faster |
| Arguments: full like shape | 8 × 3, float64 | 1,178.6 | 284.9 | 4.14× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 20,820.5 | 5,025.0 | 4.14× faster |
| int64 | scalar 1,024 | 334.4 | 80.7 | 4.14× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,030.5 | 1,212.5 | 4.15× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 4,106.0 | 989.5 | 4.15× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,427.5 | 584.5 | 4.15× faster |
| Arguments: ones like shape | 8 × 3, float64 | 1,182.8 | 284.4 | 4.16× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,137.0 | 1,232.0 | 4.17× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,555.0 | 612.5 | 4.17× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 915.8 | 219.3 | 4.18× faster |
| 3D vector addition | indexed row, tuple as left operand | 919.3 | 219.8 | 4.18× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,252.0 | 538.0 | 4.19× faster |
| 3D vector addition | indexed row, tuple as right operand | 939.0 | 224.3 | 4.19× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,313.5 | 552.0 | 4.19× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,676.0 | 399.5 | 4.20× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 893.6 | 213.0 | 4.20× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 878.2 | 209.2 | 4.20× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 928.3 | 220.5 | 4.21× faster |
| expand dims | 3 elements | 1,362.5 | 323.6 | 4.21× faster |
| clip | 1,024 elements | 2,361.9 | 560.5 | 4.21× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 5,219.5 | 1,237.5 | 4.22× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,724.5 | 882.5 | 4.22× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 5,261.5 | 1,246.0 | 4.22× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,519.5 | 596.5 | 4.22× faster |
| expand dims | 1,024 elements | 1,368.1 | 323.7 | 4.23× faster |
| broadcast shapes | 3 elements | 1,158.5 | 274.1 | 4.23× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 21,783.0 | 5,151.0 | 4.23× faster |
| unique: return index | 512 elements | 14,391.4 | 3,402.5 | 4.23× faster |
| full like | 3 elements | 900.2 | 212.6 | 4.23× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,386.5 | 563.0 | 4.24× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 2,317.0 | 545.0 | 4.25× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 4,279.5 | 1,004.5 | 4.26× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,506.5 | 353.5 | 4.26× faster |
| Output reuse: take | 512 × 3, float64 | 3,506.5 | 821.6 | 4.27× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,244.5 | 1,228.5 | 4.27× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,422.5 | 566.5 | 4.28× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,195.5 | 1,214.5 | 4.28× faster |
| broadcast shapes | 1,024 elements | 1,170.8 | 273.6 | 4.28× faster |
| meshgrid | two 32-element vectors | 11,692.9 | 2,730.1 | 4.28× faster |
| Output reuse: right shift | 8 × 3, int64 | 728.7 | 170.1 | 4.28× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,518.0 | 587.5 | 4.29× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 21,967.0 | 5,121.0 | 4.29× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 2,359.0 | 549.5 | 4.29× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 22,086.0 | 5,140.0 | 4.30× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 4,292.5 | 997.5 | 4.30× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 21,588.5 | 5,015.5 | 4.30× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 22,728.0 | 5,280.0 | 4.30× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 929.1 | 215.8 | 4.31× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 21,615.5 | 5,019.0 | 4.31× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 909.6 | 211.2 | 4.31× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,250.0 | 521.5 | 4.31× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 22,282.5 | 5,163.5 | 4.32× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,269.5 | 1,220.5 | 4.32× faster |
| identity | 2 × 2 | 1,541.8 | 357.0 | 4.32× faster |
| broadcast to | 3 elements | 2,089.5 | 483.3 | 4.32× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,768.0 | 871.5 | 4.32× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 22,164.0 | 5,102.5 | 4.34× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,590.5 | 595.0 | 4.35× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,489.5 | 571.5 | 4.36× faster |
| around | 1,024 elements | 1,407.4 | 322.9 | 4.36× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 22,750.5 | 5,209.0 | 4.37× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 726.8 | 166.4 | 4.37× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 22,228.0 | 5,085.0 | 4.37× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,531.0 | 578.0 | 4.38× faster |
| Output reuse: cumsum | 512 × 3, float64 | 8,479.3 | 1,935.9 | 4.38× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,552.0 | 582.5 | 4.38× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 5,455.0 | 1,245.0 | 4.38× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 726.6 | 165.7 | 4.39× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 22,540.5 | 5,137.5 | 4.39× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 6,870.5 | 1,565.0 | 4.39× faster |
| matmul | 3 elements | 742.0 | 169.0 | 4.39× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,218.5 | 1,188.0 | 4.39× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,520.5 | 573.5 | 4.39× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,161.5 | 491.0 | 4.40× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 9,568.7 | 2,172.7 | 4.40× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,226.0 | 959.5 | 4.40× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,228.0 | 505.0 | 4.41× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,482.0 | 562.5 | 4.41× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 970.0 | 219.5 | 4.42× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,582.0 | 584.0 | 4.42× faster |
| identity | 32 × 32 | 2,000.0 | 452.1 | 4.42× faster |
| full | 3 elements | 750.4 | 169.6 | 4.42× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,510.0 | 567.0 | 4.43× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 3,065.8 | 691.8 | 4.43× faster |
| broadcast to | 1,024 elements | 2,138.2 | 482.2 | 4.43× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 9,637.8 | 2,172.0 | 4.44× faster |
| Output reuse: cumprod | 512 × 3, float64 | 8,699.1 | 1,960.1 | 4.44× faster |
| in-place bitwise and | 1,024 elements | 1,143.0 | 257.5 | 4.44× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,444.0 | 550.5 | 4.44× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 5,586.0 | 1,257.5 | 4.44× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 726.8 | 163.6 | 4.44× faster |
| vecdot | 3 elements | 698.5 | 156.5 | 4.46× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,429.5 | 544.0 | 4.47× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 791.0 | 177.0 | 4.47× faster |
| integer power | 1,024 elements, int64 | 2,358.5 | 527.6 | 4.47× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 5,568.5 | 1,245.0 | 4.47× faster |
| Output reuse: mean | 512 × 3, float64 | 11,454.3 | 2,560.8 | 4.47× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,612.5 | 360.5 | 4.47× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 5,348.5 | 1,195.5 | 4.47× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,394.5 | 311.5 | 4.48× faster |
| integer pow | 1,024 elements, int64 | 2,380.3 | 531.7 | 4.48× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,774.2 | 396.2 | 4.48× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,858.4 | 415.0 | 4.48× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,145.5 | 478.5 | 4.48× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 5,556.0 | 1,239.0 | 4.48× faster |
| Output reuse: left shift | 8 × 3, int64 | 732.2 | 163.1 | 4.49× faster |
| count nonzero | 1,024 elements | 782.5 | 174.3 | 4.49× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,378.5 | 307.0 | 4.49× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,648.5 | 366.5 | 4.50× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 5,581.0 | 1,240.5 | 4.50× faster |
| Array protocol: repr | 1,024 int64 elements | 29,713.1 | 6,585.6 | 4.51× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,413.5 | 534.5 | 4.52× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 5,442.0 | 1,203.5 | 4.52× faster |
| Output reuse: std | 512 × 3, float64 | 29,669.7 | 6,559.9 | 4.52× faster |
| interp | 1,024 elements | 7,322.1 | 1,617.9 | 4.53× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,526.0 | 337.0 | 4.53× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 5,271.0 | 1,164.0 | 4.53× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,453.5 | 541.0 | 4.54× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,536.0 | 338.5 | 4.54× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 4,335.5 | 953.5 | 4.55× faster |
| ravel multi index | 1,024 elements | 5,773.8 | 1,269.2 | 4.55× faster |
| Output reuse: var | 512 × 3, float64 | 28,620.6 | 6,287.5 | 4.55× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 2,614.0 | 574.0 | 4.55× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,267.5 | 497.5 | 4.56× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 2,516.1 | 551.5 | 4.56× faster |
| in-place bitwise xor | 1,024 elements | 1,170.5 | 256.5 | 4.56× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,687.5 | 808.0 | 4.56× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,883.2 | 412.2 | 4.57× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 5,588.5 | 1,222.5 | 4.57× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,269.5 | 495.5 | 4.58× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 4,253.5 | 928.5 | 4.58× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,378.5 | 518.5 | 4.59× faster |
| Output reuse: remainder | 512 × 3, float64 | 12,130.5 | 2,644.2 | 4.59× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,370.0 | 516.0 | 4.59× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 5,343.5 | 1,162.5 | 4.60× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,390.5 | 519.5 | 4.60× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,302.0 | 500.0 | 4.60× faster |
| Array method: any | 1,024 elements | 1,508.2 | 327.5 | 4.61× faster |
| in-place bitwise or | 1,024 elements | 1,170.5 | 254.0 | 4.61× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,531.5 | 549.0 | 4.61× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,176.5 | 255.0 | 4.61× faster |
| where | 3 elements | 800.7 | 173.5 | 4.61× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,940.0 | 853.5 | 4.62× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 3,561.9 | 770.6 | 4.62× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 3,472.5 | 751.0 | 4.62× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,205.5 | 260.5 | 4.63× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 27,193.5 | 5,871.0 | 4.63× faster |
| integer operator.power | 1,024 elements, int64 | 2,392.7 | 516.4 | 4.63× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 5,612.5 | 1,210.0 | 4.64× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,777.0 | 1,029.5 | 4.64× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 2,960.3 | 637.7 | 4.64× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,538.5 | 546.5 | 4.65× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,407.0 | 517.5 | 4.65× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,582.5 | 340.0 | 4.65× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,493.5 | 535.5 | 4.66× faster |
| 2D vector addition | existing row, tuple as right operand | 706.3 | 151.6 | 4.66× faster |
| round | 1,024 elements | 1,294.3 | 277.6 | 4.66× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,935.5 | 1,271.5 | 4.67× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 5,369.5 | 1,149.5 | 4.67× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,371.5 | 293.0 | 4.68× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,519.5 | 324.5 | 4.68× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 13,368.5 | 2,854.4 | 4.68× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,537.0 | 541.5 | 4.69× faster |
| Output reuse: argmin | 512 × 3, float64 | 4,065.5 | 867.4 | 4.69× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,753.5 | 587.0 | 4.69× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,558.0 | 332.0 | 4.69× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,308.0 | 278.5 | 4.70× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 6,519.5 | 1,388.0 | 4.70× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 27,600.0 | 5,868.5 | 4.70× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 2,995.4 | 635.5 | 4.71× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 5,839.5 | 1,235.7 | 4.73× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 5,716.0 | 1,208.5 | 4.73× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 5,983.0 | 1,264.0 | 4.73× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 685.1 | 144.7 | 4.73× faster |
| Arguments: var correction | 512 × 3, float64 | 28,868.6 | 6,089.6 | 4.74× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,510.5 | 318.5 | 4.74× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,318.5 | 277.5 | 4.75× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,360.5 | 496.5 | 4.75× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,569.0 | 330.0 | 4.75× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,751.0 | 578.5 | 4.76× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 26,213.0 | 5,507.0 | 4.76× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,872.0 | 1,023.5 | 4.76× faster |
| Arguments: std correction | 512 × 3, float64 | 29,683.0 | 6,235.7 | 4.76× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,846.0 | 1,228.0 | 4.76× faster |
| Arguments: std dtype | 512 × 3, float64 | 29,825.1 | 6,258.0 | 4.77× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,459.5 | 516.0 | 4.77× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 704.7 | 147.8 | 4.77× faster |
| Arguments: var ddof | 512 × 3, float64 | 29,140.8 | 6,108.1 | 4.77× faster |
| 2D vector addition | existing row, tuple as left operand | 702.7 | 147.2 | 4.77× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 26,335.5 | 5,514.0 | 4.78× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,003.0 | 838.0 | 4.78× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 953.1 | 199.3 | 4.78× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,859.5 | 807.0 | 4.78× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,344.5 | 490.0 | 4.78× faster |
| Output reuse: stack | 512 × 3, float64 | 7,025.4 | 1,467.0 | 4.79× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 5,667.0 | 1,182.5 | 4.79× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 5,748.0 | 1,199.0 | 4.79× faster |
| Arguments: std ddof | 512 × 3, float64 | 30,012.4 | 6,256.9 | 4.80× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,566.5 | 535.0 | 4.80× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,212.5 | 252.5 | 4.80× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 1,044.5 | 217.0 | 4.81× faster |
| Arguments: var dtype | 512 × 3, float64 | 29,082.6 | 6,041.5 | 4.81× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,418.5 | 294.5 | 4.82× faster |
| repeat | 3 elements | 944.8 | 196.1 | 4.82× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 10,081.6 | 2,091.9 | 4.82× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,405.5 | 499.0 | 4.82× faster |
| 2D vector subtraction | existing row, tuple as left operand | 701.7 | 145.4 | 4.83× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 5,440.0 | 1,126.0 | 4.83× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 704.4 | 145.8 | 4.83× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,477.0 | 512.0 | 4.84× faster |
| Arguments: diff order axis | 8 × 3, float64 | 3,931.6 | 812.3 | 4.84× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,194.5 | 246.5 | 4.85× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,412.0 | 497.5 | 4.85× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 960.0 | 198.0 | 4.85× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 4,508.5 | 929.5 | 4.85× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 2,648.5 | 546.0 | 4.85× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,569.0 | 529.5 | 4.85× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,440.0 | 502.0 | 4.86× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 5,481.5 | 1,124.0 | 4.88× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,549.5 | 317.5 | 4.88× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 957.0 | 196.0 | 4.88× faster |
| 2D vector subtraction | existing row, tuple as right operand | 697.7 | 142.6 | 4.89× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,541.0 | 519.0 | 4.90× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 718.0 | 146.6 | 4.90× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,212.5 | 247.0 | 4.91× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,543.5 | 518.0 | 4.91× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 1,185.5 | 241.0 | 4.92× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 3,528.7 | 717.0 | 4.92× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 5,373.0 | 1,091.5 | 4.92× faster |
| 3D vector addition | existing row, tuple as right operand | 753.4 | 153.0 | 4.92× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,409.0 | 286.0 | 4.93× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 687.9 | 139.5 | 4.93× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,633.5 | 534.0 | 4.93× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,523.5 | 511.5 | 4.93× faster |
| interp.unordered | 1,024 elements | 61,708.1 | 12,497.2 | 4.94× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 739.5 | 149.5 | 4.95× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,617.0 | 529.0 | 4.95× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 1,190.0 | 240.5 | 4.95× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,493.0 | 503.5 | 4.95× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,514.5 | 507.5 | 4.95× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,516.5 | 507.5 | 4.96× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,655.5 | 535.5 | 4.96× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 1,054.0 | 212.5 | 4.96× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 1,191.0 | 240.0 | 4.96× faster |
| integer operator.matmul | 3 elements, int64 | 735.4 | 148.1 | 4.97× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,502.5 | 503.5 | 4.97× faster |
| 3D vector subtraction | existing row, tuple as left operand | 734.9 | 147.6 | 4.98× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 734.9 | 147.2 | 4.99× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,305.0 | 461.0 | 5.00× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,561.5 | 511.5 | 5.01× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,739.5 | 547.0 | 5.01× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,423.0 | 483.5 | 5.01× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,456.5 | 290.5 | 5.01× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,523.0 | 502.5 | 5.02× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,720.0 | 541.5 | 5.02× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 1,231.0 | 245.0 | 5.02× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,632.5 | 523.0 | 5.03× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 18,370.5 | 3,646.1 | 5.04× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,247.5 | 247.5 | 5.04× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,463.0 | 488.5 | 5.04× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,458.5 | 487.5 | 5.04× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 2,338.0 | 463.5 | 5.04× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 2,634.5 | 522.0 | 5.05× faster |
| Arguments: array split axis | 512 × 3, float64 | 5,266.6 | 1,043.0 | 5.05× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 5,192.5 | 1,027.5 | 5.05× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,544.0 | 305.5 | 5.05× faster |
| Arguments: array split axis | 8 × 3, float64 | 5,234.5 | 1,035.4 | 5.06× faster |
| 3D vector subtraction | existing row, tuple as right operand | 732.4 | 144.8 | 5.06× faster |
| flatnonzero | 1,024 elements | 3,434.1 | 678.5 | 5.06× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,504.0 | 494.5 | 5.06× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 996.5 | 196.5 | 5.07× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,725.0 | 931.5 | 5.07× faster |
| nonzero | 1,024 elements | 2,976.2 | 586.7 | 5.07× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,494.5 | 491.5 | 5.08× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,251.5 | 246.0 | 5.09× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 6,455.0 | 1,268.5 | 5.09× faster |
| 3D vector addition | existing row, tuple as left operand | 756.0 | 148.5 | 5.09× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,677.5 | 525.5 | 5.10× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,930.5 | 575.1 | 5.10× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,709.0 | 530.5 | 5.11× faster |
| Output reuse: logical xor | 512 × 3, float64 | 2,115.0 | 413.9 | 5.11× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,341.5 | 262.5 | 5.11× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 2,337.5 | 456.5 | 5.12× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,512.0 | 490.5 | 5.12× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 721.6 | 140.9 | 5.12× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,682.5 | 523.5 | 5.12× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 5,579.5 | 1,086.5 | 5.14× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,220.0 | 237.5 | 5.14× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,016.5 | 976.0 | 5.14× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,774.0 | 539.5 | 5.14× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,517.0 | 489.5 | 5.14× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,516.5 | 488.5 | 5.15× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,396.5 | 465.0 | 5.15× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,678.5 | 518.5 | 5.17× faster |
| array | 1,024 elements | 30,220.3 | 5,845.7 | 5.17× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,370.5 | 458.5 | 5.17× faster |
| zeros like: dtype=bool | 8 elements | 1,051.9 | 203.3 | 5.17× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,447.5 | 473.0 | 5.17× faster |
| outer | 3 elements | 1,792.6 | 346.4 | 5.17× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,873.0 | 1,134.0 | 5.18× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 4,868.5 | 938.5 | 5.19× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 1,213.5 | 233.5 | 5.20× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,243.0 | 239.0 | 5.20× faster |
| array split | 1,024 elements | 6,030.1 | 1,158.9 | 5.20× faster |
| repeat | 1,024 elements | 2,918.0 | 560.3 | 5.21× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 5,272.5 | 1,010.5 | 5.22× faster |
| prod | 1,024 elements | 2,392.8 | 458.2 | 5.22× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,640.5 | 505.0 | 5.23× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 3,691.4 | 702.4 | 5.26× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,209.0 | 230.0 | 5.26× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 4,819.0 | 915.0 | 5.27× faster |
| Arguments: index memoryview | 512 × 3, float64 | 7,429.9 | 1,407.6 | 5.28× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,038.5 | 1,141.5 | 5.29× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,563.0 | 483.5 | 5.30× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,705.5 | 510.0 | 5.30× faster |
| arctan2 | 1,024 elements | 16,649.2 | 3,134.6 | 5.31× faster |
| split | 1,024 elements | 6,645.8 | 1,249.4 | 5.32× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,648.5 | 497.0 | 5.33× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 41,340.0 | 7,748.0 | 5.34× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 8,511.6 | 1,589.0 | 5.36× faster |
| Arguments: prod dtype | 8 × 3, float64 | 2,277.7 | 425.1 | 5.36× faster |
| meshgrid | two 3-element vectors | 10,814.0 | 2,014.1 | 5.37× faster |
| sinh | 1,024 elements | 13,909.3 | 2,589.7 | 5.37× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,822.0 | 524.5 | 5.38× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 5,888.0 | 1,090.0 | 5.40× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 5,978.5 | 1,104.5 | 5.41× faster |
| zeros like: dtype=bool | 512 elements | 1,103.3 | 203.8 | 5.41× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,339.0 | 247.0 | 5.42× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 6,898.0 | 1,271.0 | 5.43× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,678.5 | 493.5 | 5.43× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,643.0 | 852.0 | 5.45× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,356.5 | 432.0 | 5.45× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,551.5 | 466.5 | 5.47× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,721.5 | 861.5 | 5.48× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,577.0 | 469.5 | 5.49× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,775.0 | 869.5 | 5.49× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,441.5 | 444.5 | 5.49× faster |
| array split | 3 elements | 5,333.3 | 970.0 | 5.50× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 4,379.5 | 794.5 | 5.51× faster |
| sum function: out | 8 × 4 × 3, float64 | 2,821.6 | 511.8 | 5.51× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,606.5 | 472.5 | 5.52× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,648.0 | 480.0 | 5.52× faster |
| Array method: mean | 1,024 elements | 2,432.3 | 440.9 | 5.52× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,601.5 | 469.5 | 5.54× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,487.0 | 448.5 | 5.55× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,874.0 | 878.5 | 5.55× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,552.5 | 460.0 | 5.55× faster |
| zeros like: dtype=float | 8 elements | 1,064.1 | 191.3 | 5.56× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,529.5 | 454.5 | 5.57× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,694.5 | 483.5 | 5.57× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 40,725.0 | 7,299.5 | 5.58× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,423.5 | 434.0 | 5.58× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 4,406.0 | 786.5 | 5.60× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,526.0 | 450.0 | 5.61× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 4,874.0 | 868.0 | 5.62× faster |
| Arguments: prod dtype | 512 × 3, float64 | 9,446.2 | 1,681.6 | 5.62× faster |
| zeros like: dtype=int | 8 elements | 1,055.9 | 187.8 | 5.62× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 1,343.9 | 239.0 | 5.62× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,740.5 | 842.5 | 5.63× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 2,390.0 | 424.5 | 5.63× faster |
| Array method: all | 3 elements | 979.7 | 173.8 | 5.64× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,630.0 | 466.0 | 5.64× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,445.5 | 433.0 | 5.65× faster |
| split | 3 elements | 6,050.3 | 1,071.1 | 5.65× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,767.5 | 489.0 | 5.66× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 4,799.5 | 847.5 | 5.66× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,510.5 | 442.5 | 5.67× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 4,275.8 | 752.9 | 5.68× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,638.5 | 464.5 | 5.68× faster |
| Arguments: interp period | 8 elements | 9,289.8 | 1,635.3 | 5.68× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 4,799.5 | 842.0 | 5.70× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 4,724.0 | 828.5 | 5.70× faster |
| around | 3 elements | 987.4 | 173.0 | 5.71× faster |
| zeros like: dtype=float | 512 elements | 1,259.0 | 219.3 | 5.74× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,686.0 | 467.0 | 5.75× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,421.0 | 420.5 | 5.76× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,564.5 | 444.5 | 5.77× faster |
| zeros like: dtype=int | 512 elements | 1,274.5 | 220.8 | 5.77× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 5,790.2 | 1,002.4 | 5.78× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,507.0 | 434.0 | 5.78× faster |
| Output reuse: round | 8 × 3, float64 | 927.6 | 160.5 | 5.78× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,356.5 | 407.0 | 5.79× faster |
| searchsorted | 3 elements | 964.6 | 166.4 | 5.80× faster |
| Output reuse: sinh | 512 × 3, float64 | 21,053.8 | 3,629.3 | 5.80× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,567.5 | 442.5 | 5.80× faster |
| in-place bitwise or | 3 elements | 833.5 | 143.5 | 5.81× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,387.5 | 410.0 | 5.82× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,443.0 | 419.0 | 5.83× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,519.0 | 431.5 | 5.84× faster |
| Output reuse: fabs | 512 × 3, float64 | 2,427.2 | 415.7 | 5.84× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 4,858.0 | 830.5 | 5.85× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,703.0 | 462.0 | 5.85× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,472.0 | 421.5 | 5.86× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 6,800.5 | 1,159.5 | 5.87× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 6,807.0 | 1,155.5 | 5.89× faster |
| 2D vector cross product | pre-existing rows | 445.5 | 75.6 | 5.89× faster |
| Output reuse: vecdot | 512 × 3, float64 | 4,704.9 | 795.3 | 5.92× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,634.0 | 445.0 | 5.92× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,374.5 | 400.0 | 5.94× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,578.0 | 433.5 | 5.95× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,419.0 | 406.5 | 5.95× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,416.5 | 405.0 | 5.97× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 3,397.8 | 566.9 | 5.99× faster |
| Output reuse: argmax | 512 × 3, float64 | 4,968.9 | 826.7 | 6.01× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,392.0 | 397.5 | 6.02× faster |
| in-place right shift | 3 elements | 869.0 | 144.0 | 6.03× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 4,070.5 | 674.0 | 6.04× faster |
| operator.matmul | 3 elements | 761.6 | 126.0 | 6.04× faster |
| in-place bitwise xor | 3 elements | 873.0 | 144.0 | 6.06× faster |
| argmax | 3 elements | 915.2 | 150.5 | 6.08× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,443.5 | 399.0 | 6.12× faster |
| in-place bitwise and | 3 elements | 870.0 | 142.0 | 6.13× faster |
| in-place left shift | 3 elements | 878.0 | 143.0 | 6.14× faster |
| argmin | 3 elements | 914.8 | 148.3 | 6.17× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 8,676.5 | 1,404.5 | 6.18× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,332.5 | 377.0 | 6.19× faster |
| hstack | 3 elements | 1,208.5 | 195.1 | 6.19× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 4,378.5 | 704.0 | 6.22× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,379.5 | 382.5 | 6.22× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,502.0 | 401.0 | 6.24× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 8,510.0 | 1,357.5 | 6.27× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,407.5 | 384.0 | 6.27× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 8,487.0 | 1,351.5 | 6.28× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,365.5 | 376.5 | 6.28× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,517.5 | 400.5 | 6.29× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 3,837.0 | 609.5 | 6.30× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 2,701.8 | 429.0 | 6.30× faster |
| in-place mod | 3 elements | 888.5 | 141.0 | 6.30× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 3,797.5 | 602.5 | 6.30× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 2,710.7 | 429.4 | 6.31× faster |
| interp.periodic | 3 elements | 9,536.7 | 1,503.4 | 6.34× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 8,477.0 | 1,335.0 | 6.35× faster |
| argsort | 3 elements, non-monotonic | 1,287.3 | 202.5 | 6.36× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 6,631.5 | 1,043.0 | 6.36× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 8,513.0 | 1,336.0 | 6.37× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 6,571.0 | 1,030.0 | 6.38× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 3,024.7 | 473.1 | 6.39× faster |
| isclose | 1,024 elements | 18,053.7 | 2,809.9 | 6.43× faster |
| sum | 1,024 elements | 1,522.6 | 236.2 | 6.45× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 8,464.5 | 1,309.0 | 6.47× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 8,504.5 | 1,312.5 | 6.48× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,767.1 | 270.6 | 6.53× faster |
| Arguments: clip aliases | 8 × 3, float64 | 2,260.1 | 345.9 | 6.53× faster |
| inner | 3 elements | 767.8 | 117.5 | 6.53× faster |
| round | 3 elements | 871.7 | 133.1 | 6.55× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 68,611.0 | 10,431.6 | 6.58× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 68,547.5 | 10,364.1 | 6.61× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 2,450.5 | 369.0 | 6.64× faster |
| Arguments: sort descending | 8 × 3, float64 | 2,688.4 | 404.6 | 6.64× faster |
| Output reuse: nansum | 512 × 3, float64 | 12,955.8 | 1,931.5 | 6.71× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 5,231.7 | 774.2 | 6.76× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 3,832.0 | 567.0 | 6.76× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 6,485.7 | 958.3 | 6.77× faster |
| Array method: mean | 3 elements | 2,050.2 | 302.9 | 6.77× faster |
| ones like | 3 elements | 1,107.5 | 163.6 | 6.77× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 8,659.5 | 1,276.0 | 6.79× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 7,187.5 | 1,058.5 | 6.79× faster |
| linspace | 1,024 elements | 5,122.0 | 753.3 | 6.80× faster |
| Output reuse: ptp | 512 × 3, float64 | 36,790.5 | 5,396.1 | 6.82× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 4,234.3 | 620.7 | 6.82× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 11,615.5 | 1,694.5 | 6.85× faster |
| Output reuse: all | 512 × 3, float64 | 8,477.7 | 1,232.0 | 6.88× faster |
| zeros like | 1,024 elements | 1,232.9 | 179.0 | 6.89× faster |
| remainder | 1,024 elements | 8,091.1 | 1,169.0 | 6.92× faster |
| mod | 1,024 elements | 8,086.5 | 1,167.8 | 6.92× faster |
| ptp | 3 elements | 2,084.5 | 300.7 | 6.93× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 7,010.5 | 1,006.5 | 6.97× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,844.5 | 404.5 | 7.03× faster |
| ones | 3 elements | 794.2 | 112.1 | 7.08× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 17,726.5 | 2,499.0 | 7.09× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 9,143.4 | 1,277.4 | 7.16× faster |
| unique: return index, return counts, return inverse | 512 elements | 31,476.5 | 4,395.7 | 7.16× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 8,055.5 | 1,123.0 | 7.17× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 4,423.7 | 616.5 | 7.18× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 61,963.9 | 8,626.1 | 7.18× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 7,751.5 | 1,078.0 | 7.19× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 7,784.0 | 1,081.0 | 7.20× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,891.5 | 401.5 | 7.20× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,648.5 | 367.0 | 7.22× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,471.9 | 202.8 | 7.26× faster |
| dot | 3 elements | 546.6 | 74.9 | 7.30× faster |
| Output reuse: sum | 8 × 3, float64 | 1,961.6 | 268.7 | 7.30× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,782.0 | 242.7 | 7.34× faster |
| 2D vector dot product | pre-existing rows | 549.8 | 74.8 | 7.35× faster |
| 3D vector dot product | pre-existing rows | 552.4 | 75.0 | 7.37× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 62,934.4 | 8,507.0 | 7.40× faster |
| tile | 1,024 elements | 3,014.8 | 407.2 | 7.40× faster |
| nansum | 1,024 elements, finite/NaN | 7,360.9 | 994.2 | 7.40× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 2,429.0 | 327.5 | 7.42× faster |
| cumsum | 3 elements | 1,353.4 | 182.3 | 7.42× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,452.0 | 327.0 | 7.50× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 2,564.0 | 339.0 | 7.56× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 4,390.4 | 580.0 | 7.57× faster |
| mean method: out | 8 × 4 × 3, float64 | 4,536.7 | 599.2 | 7.57× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 21,755.0 | 2,831.5 | 7.68× faster |
| clip | 3 elements | 1,731.9 | 224.8 | 7.70× faster |
| Output reuse: take | 8 × 3, float64 | 1,537.1 | 199.5 | 7.70× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,597.0 | 336.0 | 7.73× faster |
| indices | 2 × 2 | 2,427.1 | 311.0 | 7.80× faster |
| Output reuse: logical and | 512 × 3, float64 | 3,643.2 | 465.9 | 7.82× faster |
| Output reuse: prod | 8 × 3, float64 | 1,866.9 | 238.5 | 7.83× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 27,827.5 | 3,553.8 | 7.83× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,441.0 | 309.5 | 7.89× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,469.5 | 313.0 | 7.89× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 3,098.5 | 389.5 | 7.96× faster |
| Output reuse: logical and | 8 × 3, float64 | 1,728.8 | 217.2 | 7.96× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,601.5 | 326.5 | 7.97× faster |
| zeros like | 3 elements | 933.0 | 116.9 | 7.98× faster |
| Arguments: unique options | 512 elements | 30,920.0 | 3,866.5 | 8.00× faster |
| unique: return index | 8 elements | 4,527.4 | 564.2 | 8.02× faster |
| isneginf | 3 elements | 1,246.1 | 155.0 | 8.04× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 26,478.5 | 3,274.0 | 8.09× faster |
| Output reuse: nanmin | 512 × 3, float64 | 19,895.8 | 2,451.9 | 8.11× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,432.3 | 176.5 | 8.12× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,459.5 | 303.0 | 8.12× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,380.5 | 293.0 | 8.12× faster |
| Output reuse: all | 8 × 3, float64 | 1,951.5 | 239.8 | 8.14× faster |
| var | 1,024 elements | 10,842.4 | 1,326.1 | 8.18× faster |
| random.uniform | 3 elements | 1,765.6 | 215.8 | 8.18× faster |
| Output reuse: nanmax | 512 × 3, float64 | 19,990.5 | 2,441.0 | 8.19× faster |
| std | 1,024 elements | 11,493.6 | 1,393.6 | 8.25× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,549.0 | 306.0 | 8.33× faster |
| operator.divmod | 1,024 elements | 10,226.7 | 1,224.1 | 8.35× faster |
| Output reuse: logical xor | 8 × 3, float64 | 1,776.3 | 212.5 | 8.36× faster |
| Output reuse: amax | 8 × 3, float64 | 2,165.8 | 258.9 | 8.37× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 15,764.0 | 1,875.5 | 8.41× faster |
| sort | 1,024 elements, non-monotonic, repeated | 20,278.5 | 2,406.2 | 8.43× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 4,907.0 | 582.2 | 8.43× faster |
| Output reuse: isneginf | 8 × 3, float64 | 1,231.1 | 146.0 | 8.43× faster |
| Output reuse: amin | 8 × 3, float64 | 2,233.2 | 264.1 | 8.46× faster |
| linspace: dtype=int64 | 8 samples | 5,549.0 | 650.3 | 8.53× faster |
| Output reuse: amin | 512 × 3, float64 | 18,934.1 | 2,215.6 | 8.55× faster |
| Output reuse: any | 8 × 3, float64 | 1,995.1 | 233.2 | 8.56× faster |
| integer divmod | 1,024 elements, int64 | 10,173.0 | 1,183.5 | 8.60× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,386.0 | 277.0 | 8.61× faster |
| unique with inverse indices | 512 elements, int64, reversed | 28,641.5 | 3,324.5 | 8.62× faster |
| diagflat | 32 elements | 4,585.2 | 531.7 | 8.62× faster |
| prod | 3 elements | 1,305.5 | 151.3 | 8.63× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,365.0 | 273.0 | 8.66× faster |
| Output reuse: prod | 512 × 3, float64 | 8,582.3 | 983.9 | 8.72× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,464.5 | 282.5 | 8.72× faster |
| Output reuse: amax | 512 × 3, float64 | 18,854.3 | 2,154.7 | 8.75× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,682.0 | 306.5 | 8.75× faster |
| determinant | 3 × 3 | 2,350.3 | 267.8 | 8.78× faster |
| 3D vector squared length | pre-existing rows | 600.9 | 68.4 | 8.79× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 20,347.5 | 2,311.3 | 8.80× faster |
| linalg.det | 3 × 3 | 2,337.5 | 265.4 | 8.81× faster |
| 2D vector squared length | pre-existing rows | 599.8 | 67.9 | 8.83× faster |
| cumprod | 3 elements | 1,237.7 | 140.0 | 8.84× faster |
| mean function: out | 8 × 4 × 3, float64 | 5,008.2 | 564.1 | 8.88× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 5,036.7 | 566.4 | 8.89× faster |
| squared length | 3 elements | 606.6 | 68.2 | 8.89× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 15,448.5 | 1,735.5 | 8.90× faster |
| Array method: sum | 3 elements | 1,218.1 | 136.6 | 8.92× faster |
| Arguments: index memoryview | 8 × 3, float64 | 1,656.2 | 183.0 | 9.05× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 19,611.9 | 2,161.4 | 9.07× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 26,267.8 | 2,883.9 | 9.11× faster |
| Output reuse: logical or | 8 × 3, float64 | 1,744.5 | 191.5 | 9.11× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 4,907.3 | 538.6 | 9.11× faster |
| linspace: dtype=float64 | 8 samples | 4,761.0 | 521.9 | 9.12× faster |
| mean | 1,024 elements | 2,847.5 | 312.1 | 9.12× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 28,302.5 | 3,072.5 | 9.21× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,582.5 | 280.0 | 9.22× faster |
| linspace: dtype=bool | 8 samples | 5,133.9 | 553.9 | 9.27× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 20,010.5 | 2,158.6 | 9.27× faster |
| diagflat | 3 elements | 4,094.5 | 430.0 | 9.52× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 5,957.8 | 621.7 | 9.58× faster |
| any | 3 elements | 2,026.7 | 207.5 | 9.77× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,758.2 | 177.6 | 9.90× faster |
| linspace: endpoint=False | 8 samples | 3,945.9 | 388.8 | 10.15× faster |
| isposinf | 3 elements | 1,561.1 | 153.8 | 10.15× faster |
| vector norm: ord=3, axis=0 | 8 elements | 3,661.6 | 350.2 | 10.46× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 2,062.8 | 196.4 | 10.50× faster |
| allclose | 1,024 elements | 19,713.6 | 1,868.1 | 10.55× faster |
| amin | 3 elements | 1,208.1 | 113.3 | 10.66× faster |
| amax | 3 elements | 1,198.1 | 112.0 | 10.70× faster |
| linspace: retstep=True | 8 samples | 4,472.7 | 415.5 | 10.76× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 3,715.3 | 344.6 | 10.78× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,621.0 | 149.1 | 10.87× faster |
| sum | 3 elements | 1,272.4 | 114.4 | 11.12× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 2,162.8 | 193.8 | 11.16× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 15,385.5 | 1,374.5 | 11.19× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 17,691.4 | 1,576.0 | 11.23× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 15,416.5 | 1,371.0 | 11.24× faster |
| any | 1,024 elements | 2,346.9 | 207.6 | 11.30× faster |
| Output reuse: nanmax | 8 × 3, float64 | 3,014.1 | 266.4 | 11.31× faster |
| Output reuse: nanmin | 8 × 3, float64 | 3,019.8 | 265.2 | 11.39× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 2,981.5 | 258.4 | 11.54× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 6,656.3 | 570.6 | 11.67× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 12,593.5 | 1,078.0 | 11.68× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 12,876.0 | 1,092.5 | 11.79× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 27,216.0 | 2,308.5 | 11.79× faster |
| unique with inverse indices | 512 elements, float64, reversed | 29,156.0 | 2,425.5 | 12.02× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 12,506.0 | 1,036.0 | 12.07× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 12,653.0 | 1,041.5 | 12.15× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 13,639.5 | 1,115.5 | 12.23× faster |
| 2D vector squared distance | pre-existing rows | 966.9 | 77.0 | 12.56× faster |
| 3D vector squared distance | pre-existing rows | 981.3 | 77.9 | 12.60× faster |
| 2D vector length (norm) | pre-existing rows | 1,049.7 | 82.8 | 12.68× faster |
| linalg.norm | 3 elements | 1,061.8 | 83.7 | 12.69× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 13,702.5 | 1,077.5 | 12.72× faster |
| integer remainder | 1,024 elements, int64 | 8,479.8 | 662.7 | 12.80× faster |
| integer mod | 1,024 elements, int64 | 8,479.5 | 662.6 | 12.80× faster |
| squared distance | 3 elements | 1,005.4 | 78.2 | 12.86× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 13,399.5 | 1,040.0 | 12.88× faster |
| 3D vector length (norm) | pre-existing rows | 1,084.0 | 83.9 | 12.92× faster |
| integer operator.remainder | 1,024 elements, int64 | 8,451.8 | 647.8 | 13.05× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 13,603.0 | 1,036.5 | 13.12× faster |
| nansum | 3 elements, finite/NaN | 3,846.0 | 291.6 | 13.19× faster |
| argwhere | 3 elements | 1,939.1 | 146.8 | 13.21× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 61,744.4 | 4,647.1 | 13.29× faster |
| tile | 3 elements | 2,541.9 | 191.2 | 13.29× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 61,766.0 | 4,635.1 | 13.33× faster |
| mean | 3 elements | 2,449.6 | 183.5 | 13.35× faster |
| operator.floordiv | 1,024 elements | 8,314.7 | 622.3 | 13.36× faster |
| integer floor divide | 1,024 elements, int64 | 8,275.1 | 618.8 | 13.37× faster |
| random.seed | seed value | 1,374.0 | 102.5 | 13.40× faster |
| unique: axis=0, return counts | 512 × 2 | 196,302.0 | 14,625.2 | 13.42× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 61,812.7 | 4,603.0 | 13.43× faster |
| distance | 3 elements | 1,539.0 | 113.2 | 13.60× faster |
| 3D vector distance | pre-existing rows | 1,533.0 | 112.4 | 13.64× faster |
| all | 3 elements | 1,689.3 | 123.6 | 13.67× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 64,345.9 | 4,677.4 | 13.76× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 63,752.7 | 4,626.8 | 13.78× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 15,930.0 | 1,155.4 | 13.79× faster |
| roll | 1,024 elements | 6,892.2 | 499.8 | 13.79× faster |
| Output reuse: any | 512 × 3, float64 | 7,774.5 | 562.9 | 13.81× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 15,082.5 | 1,092.0 | 13.81× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 64,611.1 | 4,676.1 | 13.82× faster |
| 2D vector distance | pre-existing rows | 1,537.6 | 111.0 | 13.85× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 64,245.8 | 4,608.9 | 13.94× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 15,313.0 | 1,087.0 | 14.09× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 63,930.6 | 4,508.3 | 14.18× faster |
| unique: axis=0, return index | 512 × 2 | 207,176.6 | 14,469.8 | 14.32× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 64,896.2 | 4,470.6 | 14.52× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 276,764.1 | 19,060.7 | 14.52× faster |
| vector norm: ord=0, axis=0 | 8 elements | 2,465.7 | 167.6 | 14.71× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 4,929.0 | 335.0 | 14.71× faster |
| normalize | 3 elements | 1,761.4 | 118.9 | 14.81× faster |
| linspace: array endpoints, axis=1 | 512 samples | 23,256.9 | 1,566.5 | 14.85× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 13,110.4 | 882.9 | 14.85× faster |
| 3D vector normalization | pre-existing rows | 1,817.3 | 121.0 | 15.02× faster |
| unravel index | 1,024 elements | 15,430.0 | 1,024.3 | 15.06× faster |
| Output reuse: logical or | 512 × 3, float64 | 2,992.6 | 198.3 | 15.09× faster |
| Output reuse: mean | 8 × 3, float64 | 4,108.3 | 271.8 | 15.12× faster |
| random.randint | 3 elements | 4,149.7 | 273.3 | 15.18× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 28,761.0 | 1,889.5 | 15.22× faster |
| 2D vector normalization | pre-existing rows | 1,824.6 | 119.8 | 15.23× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 28,902.5 | 1,893.5 | 15.26× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 12,277.5 | 796.5 | 15.41× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 229,637.5 | 14,867.3 | 15.45× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 4,645.5 | 299.0 | 15.54× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 11,992.5 | 770.0 | 15.57× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 69,560.8 | 4,459.9 | 15.60× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 70,296.5 | 4,502.3 | 15.61× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 3,014.1 | 192.9 | 15.63× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 12,181.5 | 771.0 | 15.80× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 73,839.2 | 4,578.0 | 16.13× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 12,995.5 | 803.0 | 16.18× faster |
| linspace | 3 elements | 4,073.3 | 251.6 | 16.19× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 12,964.5 | 779.5 | 16.63× faster |
| mean method: out | 512 × 4 × 3, float64 | 62,437.9 | 3,736.3 | 16.71× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 62,647.5 | 3,740.9 | 16.75× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 12,128.5 | 716.5 | 16.93× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 13,200.5 | 778.0 | 16.97× faster |
| mean function: out | 512 × 4 × 3, float64 | 62,425.5 | 3,674.6 | 16.99× faster |
| Output reuse: var | 8 × 3, float64 | 10,033.9 | 588.2 | 17.06× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 62,543.9 | 3,655.3 | 17.11× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 3,949.0 | 227.0 | 17.40× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 4,036.5 | 230.0 | 17.55× faster |
| unique: return counts | 8 elements | 8,705.1 | 494.6 | 17.60× faster |
| roll | 3 elements | 6,425.9 | 364.6 | 17.62× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 13,246.0 | 751.5 | 17.63× faster |
| unique | 1,024 elements | 10,299.6 | 581.6 | 17.71× faster |
| Output reuse: std | 8 × 3, float64 | 10,424.2 | 580.8 | 17.95× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 4,300.5 | 239.5 | 17.96× faster |
| Arguments: unique equal nan | 8 elements | 8,591.6 | 467.3 | 18.39× faster |
| Output reuse: nansum | 8 × 3, float64 | 4,835.5 | 261.8 | 18.47× faster |
| linspace: array endpoints, axis=1 | 8 samples | 14,569.5 | 777.5 | 18.74× faster |
| sum function: out | 512 × 4 × 3, float64 | 59,019.8 | 3,100.4 | 19.04× faster |
| nanmin | 3 elements, finite/NaN | 2,760.8 | 138.5 | 19.93× faster |
| nanmax | 3 elements, finite/NaN | 2,701.3 | 135.4 | 19.95× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 11,018.5 | 547.5 | 20.13× faster |
| Arguments: var ddof | 8 × 3, float64 | 10,304.3 | 495.3 | 20.80× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 24,233.5 | 1,146.0 | 21.15× faster |
| Arguments: var correction | 8 × 3, float64 | 9,883.7 | 465.0 | 21.26× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 11,107.5 | 520.5 | 21.34× faster |
| unique: return index, return counts, return inverse | 8 elements | 17,598.7 | 803.1 | 21.91× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 24,920.0 | 1,134.0 | 21.98× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 11,460.0 | 516.5 | 22.19× faster |
| Array protocol: contains | 3 int64 elements | 1,531.5 | 67.9 | 22.56× faster |
| Arguments: std ddof | 8 × 3, float64 | 10,891.6 | 466.5 | 23.35× faster |
| Arguments: var dtype | 8 × 3, float64 | 10,008.8 | 419.6 | 23.85× faster |
| Arguments: unique options | 8 elements | 18,047.3 | 753.2 | 23.96× faster |
| Arguments: std correction | 8 × 3, float64 | 10,422.1 | 429.3 | 24.28× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 11,648.0 | 478.5 | 24.34× faster |
| Arguments: std dtype | 8 × 3, float64 | 10,484.2 | 423.2 | 24.77× faster |
| unique | 3 elements | 7,300.0 | 286.9 | 25.44× faster |
| unique with inverse indices | 8 elements, int64, reversed | 12,549.0 | 490.0 | 25.61× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 12,618.0 | 481.5 | 26.21× faster |
| sum method: out | 512 × 4 × 3, float64 | 59,224.7 | 2,213.7 | 26.75× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 59,562.7 | 2,226.3 | 26.75× faster |
| in-place mod | 1,024 elements | 9,058.0 | 337.5 | 26.84× faster |
| isclose | 3 elements | 13,713.0 | 507.2 | 27.04× faster |
| unique with inverse indices | 8 elements, float64, reversed | 14,148.5 | 520.5 | 27.18× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 59,576.8 | 2,150.6 | 27.70× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 14,024.0 | 491.5 | 28.53× faster |
| allclose | 3 elements | 15,535.8 | 352.5 | 44.07× faster |
| std | 3 elements | 10,048.4 | 222.2 | 45.22× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 41,248.7 | 856.2 | 48.18× faster |
| unique: axis=0, return index | 8 × 2 | 31,795.9 | 657.5 | 48.36× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 50,175.2 | 895.9 | 56.01× faster |
| unique: axis=0, return counts | 8 × 2 | 38,456.4 | 669.9 | 57.41× faster |
| var | 3 elements | 9,340.9 | 156.8 | 59.57× faster |
| 3D vector cross product | pre-existing rows | 14,590.9 | 127.4 | 114.53× faster |
| cross | 3 elements | 14,739.4 | 126.7 | 116.33× faster |
| Array protocol: repr | 3 int64 elements | 18,947.3 | 99.0 | 191.39× faster |
| coplanar | 4 points | 20,946.8 | 68.7 | 304.90× faster |
| coplanar | 1,024 points | 1,187,418.3 | 2,328.6 | 509.93× faster |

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
