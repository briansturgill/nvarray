# nvarray full benchmark (x86_64, linux)

**2026-12-16 03:37 MST** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1990/1997**
Median nvarray vs NumPy: **2.88× faster** · Average nvarray vs NumPy: **4.73× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| Arguments: bincount weights **NumPy wins** | 512 elements | 1,019.7 | 1,202.3 | 1.18× slower |
| asarray **NumPy wins** | 3 elements | 82.5 | 87.2 | 1.06× slower |
| Arguments: add casting unsafe **NumPy wins** | 512 × 3, float64 | 2,421.2 | 2,537.4 | 1.05× slower |
| asarray **NumPy wins** | 1,024 elements | 82.9 | 86.5 | 1.04× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 83.2 | 86.7 | 1.04× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 83.7 | 86.9 | 1.04× slower |
| Array protocol: len **NumPy wins** | 3 int64 elements | 47.3 | 47.6 | 1.01× slower |
| Array protocol: len | 1,024 int64 elements | 47.9 | 47.6 | 1.01× faster |
| pow | 1,024 elements | 16,674.3 | 16,348.0 | 1.02× faster |
| power | 1,024 elements | 16,682.1 | 16,342.4 | 1.02× faster |
| Output reuse: power | 512 × 3, float64 | 25,011.2 | 24,476.5 | 1.02× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 63,014.8 | 61,272.4 | 1.03× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 22,667.4 | 22,024.7 | 1.03× faster |
| divmod | 1,024 elements | 10,245.7 | 9,928.4 | 1.03× faster |
| Array method: tobytes | 1,024 elements | 218.2 | 211.1 | 1.03× faster |
| integer operator.remainder | 1,024 elements, int64 | 8,394.8 | 8,098.7 | 1.04× faster |
| Arguments: round decimals | 512 × 3, float64 | 3,784.4 | 3,650.3 | 1.04× faster |
| Output reuse: arctan | 8 × 3, float64 | 511.4 | 491.9 | 1.04× faster |
| integer remainder | 1,024 elements, int64 | 8,450.3 | 8,101.8 | 1.04× faster |
| integer mod | 1,024 elements, int64 | 8,470.0 | 8,104.2 | 1.05× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 70,646.7 | 67,207.9 | 1.05× faster |
| trunc | 1,024 elements | 633.7 | 600.0 | 1.06× faster |
| Output reuse: arcsin | 8 × 3, float64 | 546.1 | 515.8 | 1.06× faster |
| vector norm: ord=2, axis=0 | 512 elements | 2,253.7 | 2,088.9 | 1.08× faster |
| integer minimum | 1,024 elements, int64 | 726.4 | 672.8 | 1.08× faster |
| in-place mod | 1,024 elements | 9,070.5 | 8,400.5 | 1.08× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 141.3 | 130.7 | 1.08× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,720.5 | 3,435.0 | 1.08× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 2,694.8 | 2,486.2 | 1.08× faster |
| Output reuse: trunc | 512 × 3, float64 | 757.9 | 696.8 | 1.09× faster |
| integer maximum | 1,024 elements, int64 | 734.5 | 673.9 | 1.09× faster |
| Array method: tolist | 1,024 elements | 13,962.3 | 12,794.4 | 1.09× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,886.5 | 3,558.5 | 1.09× faster |
| Array method: tolist | 3 elements | 124.8 | 113.4 | 1.10× faster |
| power | 3 elements | 412.8 | 373.4 | 1.11× faster |
| pow | 3 elements | 413.3 | 373.5 | 1.11× faster |
| Arguments: asarray copy | 512 × 3, float64 | 136.7 | 123.5 | 1.11× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 17,602.5 | 15,886.6 | 1.11× faster |
| add | 1,024 elements | 733.5 | 658.4 | 1.11× faster |
| floor divide | 1,024 elements | 8,964.8 | 8,003.3 | 1.12× faster |
| Arguments: asarray copy | 8 × 3, float64 | 136.4 | 121.2 | 1.13× faster |
| Array method: transpose | 1,024 elements | 242.7 | 215.2 | 1.13× faster |
| Array method: transpose | 3 elements | 244.1 | 215.2 | 1.13× faster |
| Array protocol: reversed | 3 int64 elements | 284.4 | 250.4 | 1.14× faster |
| sign | 1,024 elements | 1,188.6 | 1,043.3 | 1.14× faster |
| remainder | 1,024 elements | 8,037.2 | 7,039.6 | 1.14× faster |
| Arguments: array copy | 8 × 3, float64 | 140.1 | 122.7 | 1.14× faster |
| mod | 1,024 elements | 8,044.8 | 7,039.9 | 1.14× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 896.0 | 774.0 | 1.16× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 4,365.5 | 3,762.5 | 1.16× faster |
| Array method: tolist.rows | 3 × 3 float64 | 175.3 | 150.5 | 1.16× faster |
| Arguments: array copy | 512 × 3, float64 | 144.1 | 123.4 | 1.17× faster |
| Array method: reshape | 1,024 elements | 208.3 | 177.7 | 1.17× faster |
| mod | 3 elements | 389.4 | 332.1 | 1.17× faster |
| remainder | 3 elements | 389.4 | 331.9 | 1.17× faster |
| Arguments: stack axis | 512 × 3, float64 | 5,349.9 | 4,550.2 | 1.18× faster |
| trunc | 3 elements | 372.5 | 313.0 | 1.19× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 913.0 | 758.0 | 1.20× faster |
| around.decimals | 1,024 elements | 3,547.2 | 2,944.3 | 1.20× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 3,818.0 | 3,163.5 | 1.21× faster |
| isnan | 1,024 elements | 571.2 | 473.1 | 1.21× faster |
| Array method: astype | 1,024 elements | 782.4 | 645.7 | 1.21× faster |
| logical xor | 1,024 elements | 1,589.3 | 1,307.1 | 1.22× faster |
| round.decimals | 1,024 elements | 3,589.1 | 2,937.0 | 1.22× faster |
| square | 3 elements | 377.2 | 307.1 | 1.23× faster |
| Output reuse: degrees | 8 × 3, float64 | 400.4 | 325.9 | 1.23× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 3,057.2 | 2,488.0 | 1.23× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 3,978.5 | 3,225.5 | 1.23× faster |
| Array method: tobytes | 3 elements | 108.5 | 87.8 | 1.24× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 3,938.0 | 3,186.5 | 1.24× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 2,235.0 | 1,807.6 | 1.24× faster |
| fmax | 1,024 elements | 776.2 | 626.8 | 1.24× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 1,385.6 | 1,118.8 | 1.24× faster |
| Output reuse: sqrt | 512 × 3, float64 | 1,573.6 | 1,268.1 | 1.24× faster |
| logical not | 1,024 elements | 1,062.5 | 854.2 | 1.24× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 3,878.5 | 3,115.0 | 1.25× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,079.0 | 3,270.5 | 1.25× faster |
| fmin | 1,024 elements | 780.4 | 625.4 | 1.25× faster |
| in-place power | 1,024 elements | 820.0 | 652.0 | 1.26× faster |
| floor divide | 3 elements | 390.9 | 310.1 | 1.26× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,201.0 | 3,329.5 | 1.26× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 782.2 | 619.5 | 1.26× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,868.5 | 4,646.0 | 1.26× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 58,234.4 | 45,954.7 | 1.27× faster |
| vector norm: ord=3, axis=0 | 512 elements | 12,473.5 | 9,833.5 | 1.27× faster |
| Arguments: astype dtype | 512 × 3, float64 | 1,062.1 | 836.5 | 1.27× faster |
| fmin.different | 1,024 elements | 734.5 | 578.1 | 1.27× faster |
| Output reuse: hypot | 512 × 3, float64 | 12,526.4 | 9,790.1 | 1.28× faster |
| square | 1,024 elements | 625.0 | 488.1 | 1.28× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 65,500.3 | 51,007.3 | 1.28× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 4,107.5 | 3,186.0 | 1.29× faster |
| true divide | 1,024 elements | 922.0 | 715.0 | 1.29× faster |
| Output reuse: divmod | 8 × 3, float64 | 1,307.8 | 1,009.6 | 1.30× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 1,229.3 | 948.7 | 1.30× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 12,448.9 | 9,591.7 | 1.30× faster |
| divide | 1,024 elements | 938.4 | 711.0 | 1.32× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 3,328.0 | 2,512.5 | 1.32× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,548.5 | 3,431.0 | 1.33× faster |
| Array method: reshape | 3 elements | 208.6 | 157.0 | 1.33× faster |
| Arguments: astype copy | 512 × 3, float64 | 157.2 | 118.1 | 1.33× faster |
| Output reuse: floor | 512 × 3, float64 | 753.4 | 565.7 | 1.33× faster |
| Output reuse: ceil | 512 × 3, float64 | 757.4 | 567.0 | 1.34× faster |
| Output reuse: square | 8 × 3, float64 | 383.4 | 287.0 | 1.34× faster |
| sqrt | 1,024 elements | 1,147.0 | 858.0 | 1.34× faster |
| multiply | 1,024 elements | 645.2 | 481.7 | 1.34× faster |
| Arguments: astype copy | 8 × 3, float64 | 158.9 | 117.9 | 1.35× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,688.0 | 3,474.0 | 1.35× faster |
| Output reuse: trunc | 8 × 3, float64 | 387.9 | 286.6 | 1.35× faster |
| Array method: all | 1,024 elements | 1,260.9 | 930.4 | 1.36× faster |
| Output reuse: square | 512 × 3, float64 | 750.9 | 553.5 | 1.36× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 924.5 | 681.0 | 1.36× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,837.3 | 1,349.9 | 1.36× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,587.0 | 1,161.0 | 1.37× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,514.0 | 2,557.5 | 1.37× faster |
| Output reuse: divide | 512 × 3, float64 | 1,442.0 | 1,048.7 | 1.38× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,732.5 | 1,253.0 | 1.38× faster |
| subtract | 1,024 elements | 726.6 | 525.3 | 1.38× faster |
| isfinite | 1,024 elements | 599.7 | 433.0 | 1.38× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 929.0 | 669.0 | 1.39× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 1,473.0 | 1,050.5 | 1.40× faster |
| Array method: ravel | 1,024 elements | 139.5 | 99.2 | 1.41× faster |
| integer multiply | 1,024 elements, int64 | 770.6 | 547.5 | 1.41× faster |
| floor | 1,024 elements | 598.3 | 422.4 | 1.42× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 1,009.0 | 709.5 | 1.42× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,585.5 | 2,518.5 | 1.42× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,242.0 | 871.0 | 1.43× faster |
| ceil | 1,024 elements | 602.4 | 422.0 | 1.43× faster |
| hypot | 1,024 elements | 9,231.3 | 6,451.4 | 1.43× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 966.0 | 674.5 | 1.43× faster |
| squeeze | 1 × 3 | 287.6 | 200.7 | 1.43× faster |
| Output reuse: floor divide | 8 × 3, float64 | 797.6 | 555.8 | 1.44× faster |
| Array method: ravel | 3 elements | 139.4 | 97.0 | 1.44× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,364.0 | 943.0 | 1.45× faster |
| Output reuse: abs | 512 × 3, float64 | 774.3 | 533.9 | 1.45× faster |
| Output reuse: cos | 8 × 3, float64 | 525.1 | 361.5 | 1.45× faster |
| frombuffer.writable | 1,024 elements | 241.9 | 165.5 | 1.46× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 1,153.3 | 787.6 | 1.46× faster |
| Output reuse: sinh | 8 × 3, float64 | 723.3 | 493.7 | 1.47× faster |
| frombuffer.writable | 3 elements | 243.1 | 165.2 | 1.47× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 1,110.0 | 751.5 | 1.48× faster |
| sqrt out | 512 elements | 775.6 | 525.1 | 1.48× faster |
| integer operator.multiply | 1,024 elements, int64 | 806.2 | 543.2 | 1.48× faster |
| atleast 1d | 1,024 elements | 243.3 | 163.6 | 1.49× faster |
| float64 | scalar 1,024 | 134.2 | 90.2 | 1.49× faster |
| float64 | scalar 3 | 134.0 | 90.0 | 1.49× faster |
| atleast 1d | 3 elements | 243.4 | 163.3 | 1.49× faster |
| Output reuse: power | 8 × 3, float64 | 1,015.5 | 679.8 | 1.49× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,798.0 | 3,209.0 | 1.50× faster |
| Output reuse: tan | 8 × 3, float64 | 545.8 | 361.8 | 1.51× faster |
| negative | 1,024 elements | 582.1 | 385.4 | 1.51× faster |
| Output reuse: round | 512 × 3, float64 | 1,378.2 | 910.0 | 1.51× faster |
| Arguments: transpose axes | 512 × 3, float64 | 463.7 | 306.0 | 1.52× faster |
| Output reuse: arccos | 8 × 3, float64 | 554.6 | 365.4 | 1.52× faster |
| iterable | 3 elements | 127.5 | 83.4 | 1.53× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,777.5 | 3,104.5 | 1.54× faster |
| arange | 1,024 elements | 654.2 | 423.6 | 1.54× faster |
| Output reuse: sin | 8 × 3, float64 | 544.8 | 351.8 | 1.55× faster |
| integer divide | 1,024 elements, int64 | 2,399.8 | 1,547.3 | 1.55× faster |
| iterable | 1,024 elements | 129.9 | 83.7 | 1.55× faster |
| Arguments: transpose axes | 8 × 3, float64 | 466.3 | 300.2 | 1.55× faster |
| frombuffer | 3 elements | 254.2 | 163.3 | 1.56× faster |
| frombuffer | 1,024 elements | 254.4 | 163.3 | 1.56× faster |
| normalize | 1,024 elements | 2,650.7 | 1,699.3 | 1.56× faster |
| integer true divide | 1,024 elements, int64 | 2,417.5 | 1,547.4 | 1.56× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 2,218.0 | 1,416.5 | 1.57× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 830.1 | 529.3 | 1.57× faster |
| bitwise and | 1,024 elements | 691.3 | 440.0 | 1.57× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 1,833.0 | 1,166.0 | 1.57× faster |
| Output reuse: remainder | 8 × 3, float64 | 774.3 | 491.6 | 1.58× faster |
| Output reuse: logical not | 8 × 3, float64 | 400.9 | 253.9 | 1.58× faster |
| flip | 1,024 elements | 413.2 | 260.9 | 1.58× faster |
| flip | 3 elements | 413.0 | 260.6 | 1.58× faster |
| Array protocol: unpickle | 1,024 int64 elements | 3,413.2 | 2,142.9 | 1.59× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 1,090.4 | 681.2 | 1.60× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 931.5 | 581.0 | 1.60× faster |
| where(condition): 1d | 8 elements | 372.4 | 231.8 | 1.61× faster |
| Array method: min | 1,024 elements | 714.8 | 444.0 | 1.61× faster |
| Output reuse: add | 512 × 3, float64 | 934.6 | 579.3 | 1.61× faster |
| Output reuse: negative | 512 × 3, float64 | 671.6 | 416.1 | 1.61× faster |
| Arguments: empty like shape | 8 × 3, float64 | 391.3 | 241.7 | 1.62× faster |
| integer operator.true divide | 1,024 elements, int64 | 2,487.9 | 1,536.1 | 1.62× faster |
| Output reuse: isnan | 512 × 3, float64 | 630.5 | 388.7 | 1.62× faster |
| integer operator.subtract | 1,024 elements, int64 | 697.8 | 428.2 | 1.63× faster |
| not equal | 1,024 elements | 556.0 | 340.8 | 1.63× faster |
| nvarray | 3 elements | 168.8 | 103.3 | 1.63× faster |
| empty | 1,024 elements | 197.4 | 120.8 | 1.63× faster |
| empty | 3 elements | 166.9 | 102.1 | 1.63× faster |
| Output reuse: multiply | 512 × 3, float64 | 926.9 | 566.8 | 1.64× faster |
| zeros | 3 elements | 168.8 | 103.2 | 1.64× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,263.5 | 772.0 | 1.64× faster |
| bitwise xor | 1,024 elements | 681.8 | 415.7 | 1.64× faster |
| Output reuse: clip | 512 × 3, float64 | 2,364.3 | 1,438.5 | 1.64× faster |
| ndim | 3 elements | 180.1 | 109.2 | 1.65× faster |
| integer negative | 1,024 elements, int64 | 540.3 | 327.3 | 1.65× faster |
| integer add | 1,024 elements, int64 | 663.7 | 401.8 | 1.65× faster |
| bitwise or | 1,024 elements | 687.5 | 416.1 | 1.65× faster |
| ndim | 1,024 elements | 179.6 | 108.4 | 1.66× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 1,089.1 | 657.3 | 1.66× faster |
| Output reuse: log | 8 × 3, float64 | 504.6 | 304.5 | 1.66× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 1,075.9 | 649.1 | 1.66× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 678.9 | 409.4 | 1.66× faster |
| log | 1,024 elements | 6,088.4 | 3,660.0 | 1.66× faster |
| Output reuse: invert | 512 × 3, int64 | 693.0 | 416.2 | 1.67× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 1,100.5 | 659.7 | 1.67× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,639.0 | 981.5 | 1.67× faster |
| in-place floor divide | 1,024 elements | 1,988.0 | 1,190.0 | 1.67× faster |
| Output reuse: log | 512 × 3, float64 | 8,814.8 | 5,274.8 | 1.67× faster |
| Output reuse: subtract | 512 × 3, float64 | 953.2 | 569.7 | 1.67× faster |
| Arguments: searchsorted right | 512 elements | 955.0 | 570.3 | 1.67× faster |
| logical or | 1,024 elements | 1,590.3 | 948.7 | 1.68× faster |
| greater equal | 1,024 elements | 528.7 | 314.5 | 1.68× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 17,154.5 | 10,194.0 | 1.68× faster |
| indices | 32 × 32 | 3,132.7 | 1,852.1 | 1.69× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 1,559.0 | 920.0 | 1.69× faster |
| nvarray | 1,024 elements | 290.5 | 171.4 | 1.69× faster |
| copysign | 1,024 elements | 1,247.8 | 736.1 | 1.70× faster |
| less | 1,024 elements | 532.0 | 313.7 | 1.70× faster |
| operator.xor | 1,024 elements | 696.3 | 410.2 | 1.70× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,585.0 | 932.5 | 1.70× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,613.0 | 948.0 | 1.70× faster |
| diagonal | 32 × 32 | 610.7 | 358.2 | 1.70× faster |
| Output reuse: exp | 8 × 3, float64 | 503.3 | 294.5 | 1.71× faster |
| random.rand | 1,024 elements | 6,198.7 | 3,623.9 | 1.71× faster |
| Arguments: round decimals | 8 × 3, float64 | 2,159.2 | 1,261.7 | 1.71× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 959.5 | 558.5 | 1.72× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 701.1 | 407.9 | 1.72× faster |
| diagonal | 1 × 3 | 616.5 | 358.4 | 1.72× faster |
| Arguments: take clip | 512 × 3, float64 | 2,427.6 | 1,411.2 | 1.72× faster |
| less equal | 1,024 elements | 540.7 | 314.0 | 1.72× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,831.0 | 2,792.5 | 1.73× faster |
| Arguments: stack dtype | 512 × 3, float64 | 3,756.9 | 2,166.9 | 1.73× faster |
| equal | 1,024 elements | 549.6 | 316.7 | 1.74× faster |
| zeros | 1,024 elements | 321.5 | 185.2 | 1.74× faster |
| Output reuse: right shift | 512 × 3, int64 | 1,205.0 | 694.1 | 1.74× faster |
| copysign | 3 elements | 402.2 | 231.0 | 1.74× faster |
| add | 3 elements | 373.0 | 213.8 | 1.74× faster |
| greater | 1,024 elements | 551.2 | 315.5 | 1.75× faster |
| var | 1,024 elements | 10,158.8 | 5,812.7 | 1.75× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 1,620.5 | 927.0 | 1.75× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 992.5 | 567.5 | 1.75× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,295.5 | 1,883.5 | 1.75× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,406.0 | 803.5 | 1.75× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,929.0 | 2,812.0 | 1.75× faster |
| isinf | 1,024 elements | 593.4 | 338.4 | 1.75× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,400.5 | 796.0 | 1.76× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 3,259.0 | 1,849.5 | 1.76× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1,220.5 | 691.5 | 1.77× faster |
| empty like | 3 elements | 278.7 | 157.7 | 1.77× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,625.5 | 3,178.5 | 1.77× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,197.5 | 1,805.5 | 1.77× faster |
| exp | 1,024 elements | 6,026.5 | 3,400.6 | 1.77× faster |
| Output reuse: exp | 512 × 3, float64 | 8,632.7 | 4,855.2 | 1.78× faster |
| size | 3 elements | 218.1 | 122.6 | 1.78× faster |
| signbit | 1,024 elements | 536.3 | 301.4 | 1.78× faster |
| size | 1,024 elements | 218.6 | 122.6 | 1.78× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,677.5 | 3,183.5 | 1.78× faster |
| Arguments: tobytes order | 512 × 3, float64 | 920.3 | 515.9 | 1.78× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,381.5 | 772.0 | 1.79× faster |
| var | 3 elements | 8,370.8 | 4,673.9 | 1.79× faster |
| integer operator.negative | 1,024 elements, int64 | 575.6 | 321.2 | 1.79× faster |
| concatenate | 1,024 elements | 1,041.5 | 580.8 | 1.79× faster |
| bincount | 3 elements | 357.6 | 199.4 | 1.79× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 16,957.0 | 9,445.5 | 1.80× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 5,067.5 | 2,819.0 | 1.80× faster |
| Output reuse: signbit | 512 × 3, float64 | 601.4 | 334.4 | 1.80× faster |
| Array protocol: unpickle | 3 int64 elements | 2,908.3 | 1,616.6 | 1.80× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 3,821.0 | 2,122.0 | 1.80× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 2,213.0 | 1,226.5 | 1.80× faster |
| fromiter | 3 elements | 532.0 | 294.7 | 1.81× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 4,979.0 | 2,757.0 | 1.81× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 5,218.5 | 2,889.5 | 1.81× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 442.7 | 245.1 | 1.81× faster |
| integer subtract | 1,024 elements, int64 | 669.5 | 370.3 | 1.81× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,378.5 | 761.5 | 1.81× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,189.0 | 1,760.5 | 1.81× faster |
| subtract | 3 elements | 367.8 | 202.8 | 1.81× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,470.0 | 810.0 | 1.81× faster |
| Array method: max | 1,024 elements | 726.5 | 400.2 | 1.82× faster |
| Arguments: bincount weights | 8 elements | 503.1 | 276.7 | 1.82× faster |
| fmin | 3 elements | 432.6 | 237.7 | 1.82× faster |
| Arguments: empty like shape | 512 × 3, float64 | 440.3 | 241.9 | 1.82× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,223.0 | 671.5 | 1.82× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 4,251.0 | 2,328.5 | 1.83× faster |
| fmax | 3 elements | 432.8 | 237.0 | 1.83× faster |
| fabs | 3 elements | 362.5 | 198.2 | 1.83× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,283.0 | 700.0 | 1.83× faster |
| Arguments: fromiter count | 8 Python integers | 701.1 | 382.5 | 1.83× faster |
| multiply | 3 elements | 372.2 | 202.3 | 1.84× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 4,961.5 | 2,693.0 | 1.84× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,392.0 | 754.5 | 1.84× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 378.6 | 205.1 | 1.85× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 458.2 | 248.2 | 1.85× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 5,494.7 | 2,976.1 | 1.85× faster |
| sinh | 3 elements | 398.0 | 214.9 | 1.85× faster |
| arcsinh | 3 elements | 403.3 | 217.7 | 1.85× faster |
| Array method: flatten | 3 elements | 247.6 | 133.6 | 1.85× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,479.5 | 793.5 | 1.86× faster |
| integer operator.add | 1,024 elements, int64 | 697.8 | 374.0 | 1.87× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 8,882.5 | 4,753.0 | 1.87× faster |
| Output reuse: isfinite | 512 × 3, float64 | 686.1 | 367.1 | 1.87× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,407.0 | 751.0 | 1.87× faster |
| Output reuse: isinf | 512 × 3, float64 | 679.1 | 361.3 | 1.88× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 5,481.0 | 2,916.0 | 1.88× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 20,842.5 | 11,065.5 | 1.88× faster |
| column stack | 1,024 elements | 2,676.4 | 1,420.6 | 1.88× faster |
| rint | 1,024 elements | 623.6 | 330.8 | 1.89× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 25,425.7 | 13,487.3 | 1.89× faster |
| searchsorted | 1,024 elements | 13,633.6 | 7,213.8 | 1.89× faster |
| Output reuse: log2 | 8 × 3, float64 | 535.1 | 283.1 | 1.89× faster |
| Array method: copy | 3 elements | 242.7 | 128.4 | 1.89× faster |
| atleast 2d | 1,024 elements | 481.3 | 254.6 | 1.89× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 21,489.5 | 11,352.0 | 1.89× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 22,515.5 | 11,892.5 | 1.89× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,049.5 | 554.0 | 1.89× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,447.0 | 763.5 | 1.90× faster |
| array | 3 elements | 351.4 | 185.3 | 1.90× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 9,197.5 | 4,846.0 | 1.90× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 17,475.0 | 9,201.5 | 1.90× faster |
| atleast 2d | 3 elements | 480.8 | 252.9 | 1.90× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 3,843.5 | 2,017.5 | 1.91× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 25,464.3 | 13,351.8 | 1.91× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,440.0 | 754.5 | 1.91× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 3,713.0 | 1,945.0 | 1.91× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 2,188.0 | 1,145.5 | 1.91× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 22,554.5 | 11,799.0 | 1.91× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,736.0 | 1,430.0 | 1.91× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 25,953.2 | 13,563.5 | 1.91× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 4,546.5 | 2,375.5 | 1.91× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,301.0 | 679.5 | 1.91× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 21,854.0 | 11,405.5 | 1.92× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 21,649.0 | 11,297.0 | 1.92× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 980.4 | 510.4 | 1.92× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,476.0 | 765.5 | 1.93× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,452.0 | 753.0 | 1.93× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 3,828.0 | 1,984.0 | 1.93× faster |
| Arguments: array split axis | 512 × 3, float64 | 5,147.3 | 2,660.7 | 1.93× faster |
| abs | 1,024 elements | 573.3 | 296.3 | 1.93× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 3,083.0 | 1,590.0 | 1.94× faster |
| Array protocol: pickle | 1,024 int64 elements | 4,800.8 | 2,474.0 | 1.94× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 21,344.0 | 10,999.0 | 1.94× faster |
| Output reuse: log1p | 8 × 3, float64 | 565.6 | 291.4 | 1.94× faster |
| log10 | 3 elements | 382.2 | 196.9 | 1.94× faster |
| rint | 3 elements | 362.7 | 186.7 | 1.94× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,184.0 | 2,667.5 | 1.94× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,468.0 | 754.5 | 1.95× faster |
| logical xor | 3 elements | 370.0 | 190.0 | 1.95× faster |
| Output reuse: divide | 8 × 3, float64 | 595.7 | 305.9 | 1.95× faster |
| expm1 | 3 elements | 375.6 | 192.7 | 1.95× faster |
| sin out | 8 elements | 425.9 | 218.2 | 1.95× faster |
| integer greater | 1,024 elements, int64 | 650.8 | 333.2 | 1.95× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 3,852.9 | 1,971.2 | 1.95× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 4,984.5 | 2,549.5 | 1.96× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 4,919.5 | 2,512.5 | 1.96× faster |
| squeeze | 1 × 16 × 64 | 290.8 | 148.5 | 1.96× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 1,023.5 | 522.5 | 1.96× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 4,459.5 | 2,276.0 | 1.96× faster |
| integer less | 1,024 elements, int64 | 647.7 | 330.3 | 1.96× faster |
| Output reuse: rint | 512 × 3, float64 | 746.8 | 380.8 | 1.96× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,085.0 | 2,590.5 | 1.96× faster |
| Output reuse: greater equal | 512 × 3, float64 | 795.4 | 404.8 | 1.96× faster |
| log1p | 3 elements | 381.4 | 193.9 | 1.97× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,182.0 | 2,632.5 | 1.97× faster |
| log2 | 3 elements | 376.8 | 191.4 | 1.97× faster |
| fmin.different | 3 elements | 392.6 | 199.3 | 1.97× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 22,345.0 | 11,341.5 | 1.97× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,523.5 | 2,801.0 | 1.97× faster |
| integer less equal | 1,024 elements, int64 | 652.2 | 330.5 | 1.97× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,462.5 | 2,767.0 | 1.97× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,141.5 | 578.0 | 1.97× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,304.5 | 660.5 | 1.98× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 20,317.0 | 10,283.5 | 1.98× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,033.0 | 522.0 | 1.98× faster |
| 3D vector addition | pre-existing rows | 399.4 | 201.5 | 1.98× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 5,456.0 | 2,750.0 | 1.98× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,066.5 | 2,049.0 | 1.98× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,361.0 | 1,693.5 | 1.98× faster |
| deg2rad | 3 elements | 329.9 | 166.0 | 1.99× faster |
| where(condition): 2d | 8 × 2 | 676.3 | 340.3 | 1.99× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 502.1 | 252.6 | 1.99× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 6,829.5 | 3,434.0 | 1.99× faster |
| rad2deg | 3 elements | 330.4 | 166.1 | 1.99× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 21,570.5 | 10,843.5 | 1.99× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 4,384.5 | 2,204.0 | 1.99× faster |
| radians | 3 elements | 326.7 | 164.2 | 1.99× faster |
| degrees | 3 elements | 330.2 | 165.9 | 1.99× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,221.5 | 2,622.5 | 1.99× faster |
| arctan2 | 3 elements | 400.8 | 201.3 | 1.99× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,052.0 | 2,035.0 | 1.99× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,214.0 | 609.5 | 1.99× faster |
| logical or | 3 elements | 373.3 | 187.3 | 1.99× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 21,928.5 | 10,997.5 | 1.99× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,934.5 | 1,471.0 | 1.99× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 6,831.0 | 3,421.5 | 2.00× faster |
| integer add | 3 elements, int64 | 363.8 | 182.2 | 2.00× faster |
| Arguments: sort descending | 512 × 3, float64 | 11,878.6 | 5,948.8 | 2.00× faster |
| Output reuse: radians | 8 × 3, float64 | 400.4 | 200.0 | 2.00× faster |
| integer greater equal | 1,024 elements, int64 | 659.8 | 329.5 | 2.00× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 21,553.5 | 10,763.0 | 2.00× faster |
| Output reuse: expm1 | 8 × 3, float64 | 547.9 | 273.5 | 2.00× faster |
| empty like | 1,024 elements | 312.4 | 155.9 | 2.00× faster |
| 2D vector addition | pre-existing rows | 402.3 | 200.7 | 2.00× faster |
| log | 3 elements | 373.3 | 186.2 | 2.00× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,358.5 | 677.5 | 2.01× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 1,392.1 | 692.6 | 2.01× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 721.4 | 358.8 | 2.01× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 21,701.5 | 10,792.0 | 2.01× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 4,647.0 | 2,308.5 | 2.01× faster |
| cumprod | 1,024 elements | 5,134.1 | 2,548.9 | 2.01× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,213.5 | 1,595.0 | 2.01× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 720.0 | 357.3 | 2.02× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 721.4 | 357.8 | 2.02× faster |
| arctan | 3 elements | 374.8 | 185.8 | 2.02× faster |
| true divide | 3 elements | 356.7 | 176.8 | 2.02× faster |
| absolute | 1,024 elements | 595.0 | 294.9 | 2.02× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 3,166.5 | 1,569.0 | 2.02× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,833.5 | 2,890.0 | 2.02× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,917.0 | 1,444.5 | 2.02× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,555.0 | 768.0 | 2.02× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,210.0 | 597.5 | 2.03× faster |
| divide | 3 elements | 357.1 | 176.3 | 2.03× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,342.5 | 662.0 | 2.03× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,226.5 | 604.5 | 2.03× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 4,627.0 | 2,279.0 | 2.03× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,162.5 | 572.5 | 2.03× faster |
| 2D vector subtraction | pre-existing rows | 395.3 | 194.4 | 2.03× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 21,502.5 | 10,572.0 | 2.03× faster |
| arcsin | 3 elements | 375.2 | 184.4 | 2.03× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,734.5 | 2,818.0 | 2.03× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,143.0 | 561.5 | 2.04× faster |
| exp | 3 elements | 374.3 | 183.8 | 2.04× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,174.0 | 1,558.5 | 2.04× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,407.0 | 2,163.5 | 2.04× faster |
| 3D vector subtraction | pre-existing rows | 396.2 | 194.5 | 2.04× faster |
| integer divmod | 3 elements, int64 | 905.7 | 444.0 | 2.04× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,967.0 | 1,453.0 | 2.04× faster |
| right shift | 3 elements | 366.2 | 179.3 | 2.04× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 26,678.5 | 13,046.7 | 2.04× faster |
| 3D vector component-wise multiplication | pre-existing rows | 399.2 | 195.2 | 2.05× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 526.9 | 257.6 | 2.05× faster |
| Output reuse: greater | 512 × 3, float64 | 822.3 | 402.0 | 2.05× faster |
| 2D vector component-wise multiplication | pre-existing rows | 398.8 | 194.9 | 2.05× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 6,916.0 | 3,378.0 | 2.05× faster |
| interp.periodic | 1,024 elements | 37,817.6 | 18,461.0 | 2.05× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,362.5 | 1,641.0 | 2.05× faster |
| Array method: copy | 1,024 elements | 415.9 | 202.8 | 2.05× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,069.5 | 521.5 | 2.05× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 8,929.5 | 4,354.0 | 2.05× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,559.5 | 760.0 | 2.05× faster |
| signbit | 3 elements | 363.6 | 177.1 | 2.05× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 5,010.0 | 2,437.0 | 2.06× faster |
| Arguments: argsort descending | 512 × 3, float64 | 12,437.9 | 6,043.9 | 2.06× faster |
| operator.divmod | 3 elements | 961.6 | 467.1 | 2.06× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 997.7 | 484.5 | 2.06× faster |
| Output reuse: subtract | 8 × 3, float64 | 605.9 | 293.8 | 2.06× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,142.0 | 1,523.0 | 2.06× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 8,767.5 | 4,243.5 | 2.07× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,196.5 | 2,026.0 | 2.07× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,202.5 | 580.5 | 2.07× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 429.0 | 207.0 | 2.07× faster |
| Output reuse: add | 8 × 3, float64 | 628.6 | 303.0 | 2.07× faster |
| Output reuse: multiply | 8 × 3, float64 | 608.5 | 293.3 | 2.07× faster |
| Array method: flatten | 1,024 elements | 421.0 | 202.8 | 2.08× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 1,364.2 | 656.5 | 2.08× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 1,038.0 | 498.5 | 2.08× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 1,713.0 | 822.5 | 2.08× faster |
| invert | 1,024 elements | 549.7 | 263.9 | 2.08× faster |
| arange | 3 elements | 353.9 | 169.9 | 2.08× faster |
| random.uniform | 1,024 elements | 7,822.7 | 3,747.4 | 2.09× faster |
| integer operator.greater | 1,024 elements, int64 | 677.1 | 324.1 | 2.09× faster |
| integer operator.less | 1,024 elements, int64 | 676.5 | 323.8 | 2.09× faster |
| integer operator.greater equal | 1,024 elements, int64 | 680.3 | 325.6 | 2.09× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 429.5 | 205.5 | 2.09× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,140.5 | 545.5 | 2.09× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 3,801.0 | 1,818.0 | 2.09× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 5,342.0 | 2,552.5 | 2.09× faster |
| Output reuse: log10 | 8 × 3, float64 | 593.1 | 283.3 | 2.09× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,243.5 | 1,548.5 | 2.09× faster |
| take | 1,024 elements | 2,234.8 | 1,065.9 | 2.10× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,227.0 | 584.0 | 2.10× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 5,416.5 | 2,576.5 | 2.10× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,510.0 | 2,145.0 | 2.10× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,832.5 | 871.0 | 2.10× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 3,215.0 | 1,528.0 | 2.10× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,648.0 | 2,209.0 | 2.10× faster |
| Array method: astype | 3 elements | 308.0 | 146.3 | 2.11× faster |
| squared distance | 1,024 elements | 1,506.0 | 713.6 | 2.11× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 3,866.0 | 1,828.5 | 2.11× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,767.0 | 2,247.0 | 2.12× faster |
| integer equal | 1,024 elements, int64 | 579.7 | 273.2 | 2.12× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,008.0 | 1,417.5 | 2.12× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 729.0 | 343.5 | 2.12× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,166.5 | 549.5 | 2.12× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,960.5 | 1,393.0 | 2.13× faster |
| integer operator.less equal | 1,024 elements, int64 | 694.1 | 326.4 | 2.13× faster |
| integer subtract | 3 elements, int64 | 362.6 | 170.5 | 2.13× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,209.5 | 568.5 | 2.13× faster |
| isfinite | 3 elements | 379.3 | 178.1 | 2.13× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,209.5 | 567.5 | 2.13× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,898.0 | 1,359.0 | 2.13× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,186.0 | 1,493.5 | 2.13× faster |
| Output reuse: concatenate | 8 × 3, float64 | 808.1 | 378.8 | 2.13× faster |
| Output reuse: less | 512 × 3, float64 | 776.5 | 363.7 | 2.14× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,981.0 | 1,395.0 | 2.14× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,175.0 | 549.5 | 2.14× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,267.0 | 592.5 | 2.14× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,224.0 | 571.5 | 2.14× faster |
| left shift | 3 elements | 371.1 | 173.1 | 2.14× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,690.5 | 787.0 | 2.15× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 18,835.0 | 8,756.0 | 2.15× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,186.5 | 551.0 | 2.15× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,193.5 | 554.0 | 2.15× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,195.0 | 554.5 | 2.16× faster |
| integer multiply | 3 elements, int64 | 364.3 | 169.0 | 2.16× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,229.0 | 570.0 | 2.16× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,079.0 | 500.0 | 2.16× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,789.0 | 2,217.0 | 2.16× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,631.0 | 2,142.5 | 2.16× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,291.5 | 1,522.5 | 2.16× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,306.0 | 1,529.0 | 2.16× faster |
| arccos | 3 elements | 336.6 | 155.6 | 2.16× faster |
| isnan | 3 elements | 381.5 | 176.3 | 2.16× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 3,632.0 | 1,678.0 | 2.16× faster |
| copy | 3 elements | 431.9 | 199.4 | 2.17× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,230.5 | 1,491.0 | 2.17× faster |
| isinf | 3 elements | 380.2 | 175.4 | 2.17× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 441.5 | 203.5 | 2.17× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 2,012.0 | 926.5 | 2.17× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 50,013.0 | 23,029.0 | 2.17× faster |
| integer mod | 3 elements, int64 | 386.8 | 178.0 | 2.17× faster |
| concatenate | 3 elements | 585.9 | 269.6 | 2.17× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,734.5 | 2,178.5 | 2.17× faster |
| integer remainder | 3 elements, int64 | 387.0 | 178.0 | 2.17× faster |
| where(condition): 1d | 512 elements | 1,448.9 | 665.3 | 2.18× faster |
| integer floor divide | 3 elements, int64 | 384.2 | 176.4 | 2.18× faster |
| bitwise not | 1,024 elements | 569.2 | 261.2 | 2.18× faster |
| Output reuse: not equal | 512 × 3, float64 | 779.6 | 357.6 | 2.18× faster |
| Output reuse: concatenate | 512 × 3, float64 | 5,344.4 | 2,449.9 | 2.18× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,201.0 | 550.0 | 2.18× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,171.5 | 1,451.5 | 2.18× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 760.5 | 348.0 | 2.19× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,459.0 | 2,039.5 | 2.19× faster |
| bitwise invert | 1,024 elements | 565.3 | 258.3 | 2.19× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 1,056.5 | 482.0 | 2.19× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 8,038.0 | 3,661.5 | 2.20× faster |
| argmax | 1,024 elements | 1,147.3 | 522.0 | 2.20× faster |
| arcsinh | 1,024 elements | 17,001.0 | 7,732.3 | 2.20× faster |
| hypot | 3 elements | 375.3 | 170.5 | 2.20× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 3,234.0 | 1,468.5 | 2.20× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,222.5 | 555.0 | 2.20× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 18,787.0 | 8,528.0 | 2.20× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,248.5 | 566.0 | 2.21× faster |
| floor | 3 elements | 338.4 | 153.4 | 2.21× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,199.5 | 543.5 | 2.21× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 3,133.1 | 1,418.1 | 2.21× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,774.0 | 1,707.5 | 2.21× faster |
| integer not equal | 1,024 elements, int64 | 602.7 | 272.5 | 2.21× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 18,132.0 | 8,191.0 | 2.21× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,094.5 | 1,849.0 | 2.21× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 430.0 | 194.0 | 2.22× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,337.0 | 603.0 | 2.22× faster |
| Arguments: interp period | 512 elements | 16,474.3 | 7,426.8 | 2.22× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,259.5 | 567.5 | 2.22× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,187.0 | 1,885.0 | 2.22× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,969.0 | 885.5 | 2.22× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,262.0 | 567.5 | 2.22× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,805.0 | 2,160.0 | 2.22× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 763.5 | 343.0 | 2.23× faster |
| Output reuse: less equal | 512 × 3, float64 | 805.6 | 361.4 | 2.23× faster |
| Output reuse: vecdot | 8 × 3, float64 | 910.7 | 408.5 | 2.23× faster |
| Arguments: astype dtype | 8 × 3, float64 | 350.8 | 157.2 | 2.23× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 50,426.0 | 22,584.5 | 2.23× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,213.0 | 1,436.5 | 2.24× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,192.5 | 533.0 | 2.24× faster |
| Arguments: take wrap | 512 × 3, float64 | 3,130.4 | 1,398.4 | 2.24× faster |
| minimum | 1,024 elements | 666.6 | 297.0 | 2.24× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,268.0 | 564.5 | 2.25× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,067.5 | 2,254.5 | 2.25× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 18,076.5 | 8,040.5 | 2.25× faster |
| Output reuse: equal | 512 × 3, float64 | 803.5 | 357.3 | 2.25× faster |
| ceil | 3 elements | 338.0 | 150.2 | 2.25× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,387.5 | 616.5 | 2.25× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,272.5 | 1,891.0 | 2.26× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,255.5 | 555.5 | 2.26× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,640.5 | 2,494.5 | 2.26× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,680.5 | 1,184.0 | 2.26× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,229.0 | 542.5 | 2.27× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 18,698.0 | 8,238.0 | 2.27× faster |
| maximum | 1,024 elements | 672.4 | 296.2 | 2.27× faster |
| bitwise xor | 3 elements | 366.8 | 161.4 | 2.27× faster |
| integer operator.invert | 1,024 elements, int64 | 591.7 | 260.2 | 2.27× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 19,297.0 | 8,478.0 | 2.28× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,248.5 | 548.5 | 2.28× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,965.5 | 1,740.5 | 2.28× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 18,980.0 | 8,330.5 | 2.28× faster |
| integer pow | 3 elements, int64 | 363.2 | 159.4 | 2.28× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 828.2 | 363.1 | 2.28× faster |
| integer power | 3 elements, int64 | 364.1 | 159.5 | 2.28× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 2,173.5 | 951.6 | 2.28× faster |
| reshape | 1,024 elements | 629.3 | 275.1 | 2.29× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 4,506.5 | 1,969.5 | 2.29× faster |
| diff | 1,024 elements | 2,238.4 | 978.0 | 2.29× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 17,401.0 | 7,602.5 | 2.29× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,347.0 | 588.0 | 2.29× faster |
| tan | 3 elements | 340.7 | 148.7 | 2.29× faster |
| where | 1,024 elements | 1,696.2 | 740.1 | 2.29× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 1,110.0 | 484.0 | 2.29× faster |
| integer power | 1,024 elements, int64 | 2,347.9 | 1,023.1 | 2.29× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,376.0 | 599.5 | 2.30× faster |
| Output reuse: isposinf | 512 × 3, float64 | 2,490.8 | 1,085.1 | 2.30× faster |
| bitwise or | 3 elements | 371.2 | 161.5 | 2.30× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 442.5 | 192.5 | 2.30× faster |
| cos | 3 elements | 341.5 | 148.4 | 2.30× faster |
| bitwise and | 3 elements | 370.5 | 161.0 | 2.30× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 4,518.0 | 1,963.0 | 2.30× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,808.0 | 1,219.5 | 2.30× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 3,318.5 | 1,441.0 | 2.30× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 450.5 | 195.5 | 2.30× faster |
| integer operator.equal | 1,024 elements, int64 | 610.0 | 264.7 | 2.30× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 1,762.5 | 764.5 | 2.31× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,088.0 | 2,205.5 | 2.31× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,983.5 | 1,725.0 | 2.31× faster |
| integer absolute | 1,024 elements, int64 | 598.4 | 259.1 | 2.31× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 18,735.5 | 8,109.0 | 2.31× faster |
| integer abs | 1,024 elements, int64 | 599.6 | 259.2 | 2.31× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,240.0 | 534.5 | 2.32× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,890.0 | 1,244.5 | 2.32× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 25,514.0 | 10,985.0 | 2.32× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,312.0 | 564.0 | 2.33× faster |
| sin | 3 elements | 341.5 | 146.7 | 2.33× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 12,382.0 | 5,314.5 | 2.33× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 26,488.6 | 11,355.5 | 2.33× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 18,049.0 | 7,728.5 | 2.34× faster |
| Array protocol: pickle | 3 int64 elements | 4,199.9 | 1,796.6 | 2.34× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,613.0 | 689.5 | 2.34× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,268.0 | 541.5 | 2.34× faster |
| minimum | 3 elements | 380.7 | 162.5 | 2.34× faster |
| all | 1,024 elements | 2,049.5 | 874.4 | 2.34× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,408.5 | 1,452.5 | 2.35× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,340.0 | 571.0 | 2.35× faster |
| maximum | 3 elements | 380.1 | 161.6 | 2.35× faster |
| logical and | 3 elements | 373.3 | 158.7 | 2.35× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 18,700.5 | 7,948.0 | 2.35× faster |
| full | 1,024 elements | 989.7 | 420.5 | 2.35× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,041.5 | 1,716.0 | 2.36× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 26,098.5 | 11,074.0 | 2.36× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,737.5 | 1,161.0 | 2.36× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 18,185.0 | 7,710.0 | 2.36× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 1,272.5 | 539.5 | 2.36× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 3,953.5 | 1,675.0 | 2.36× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 16,497.5 | 6,988.5 | 2.36× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,372.0 | 580.0 | 2.37× faster |
| 3D vector component-wise division | pre-existing rows | 385.6 | 162.9 | 2.37× faster |
| copy | 1,024 elements | 658.9 | 278.1 | 2.37× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,052.0 | 444.0 | 2.37× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,760.5 | 743.0 | 2.37× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 586.0 | 247.2 | 2.37× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 17,851.0 | 7,527.5 | 2.37× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,314.0 | 554.0 | 2.37× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,259.5 | 531.0 | 2.37× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 18,761.5 | 7,905.5 | 2.37× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 7,858.5 | 3,304.5 | 2.38× faster |
| integer pow | 1,024 elements, int64 | 2,368.3 | 994.6 | 2.38× faster |
| divmod | 3 elements | 922.0 | 386.8 | 2.38× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 689.0 | 289.0 | 2.38× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,886.0 | 2,049.0 | 2.38× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,840.0 | 2,029.0 | 2.39× faster |
| 2D vector component-wise division | pre-existing rows | 385.0 | 161.1 | 2.39× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,098.5 | 459.5 | 2.39× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 1,049.5 | 438.0 | 2.40× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 25,256.5 | 10,518.5 | 2.40× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,985.0 | 2,073.5 | 2.40× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 710.5 | 295.5 | 2.40× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,796.5 | 1,163.0 | 2.40× faster |
| integer operator.subtract | 3 elements, int64 | 391.3 | 162.6 | 2.41× faster |
| transpose | 16 × 64 | 364.1 | 151.1 | 2.41× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 5,060.4 | 2,099.0 | 2.41× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 24,993.5 | 10,362.5 | 2.41× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,906.0 | 1,204.0 | 2.41× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,295.0 | 536.5 | 2.41× faster |
| integer operator.add | 3 elements, int64 | 410.3 | 169.9 | 2.41× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,400.0 | 579.5 | 2.42× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,924.0 | 1,210.0 | 2.42× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 710.5 | 294.0 | 2.42× faster |
| integer operator.remainder | 3 elements, int64 | 411.0 | 170.0 | 2.42× faster |
| integer operator.not equal | 1,024 elements, int64 | 636.5 | 262.9 | 2.42× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 17,824.5 | 7,362.0 | 2.42× faster |
| sqrt out | 8 elements | 390.3 | 161.2 | 2.42× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,362.0 | 561.5 | 2.43× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,267.0 | 522.0 | 2.43× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,863.0 | 2,003.5 | 2.43× faster |
| operator.floordiv | 3 elements | 414.1 | 170.6 | 2.43× faster |
| integer less equal | 3 elements, int64 | 364.9 | 150.3 | 2.43× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 1,309.5 | 539.0 | 2.43× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,819.0 | 1,160.0 | 2.43× faster |
| integer equal | 3 elements, int64 | 365.5 | 150.4 | 2.43× faster |
| nonzero | 3 elements | 520.8 | 214.3 | 2.43× faster |
| integer operator.power | 1,024 elements, int64 | 2,396.1 | 985.8 | 2.43× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 916.0 | 376.8 | 2.43× faster |
| integer not equal | 3 elements, int64 | 364.5 | 149.9 | 2.43× faster |
| Output reuse: round | 8 × 3, float64 | 921.1 | 378.8 | 2.43× faster |
| logical not | 3 elements | 335.8 | 138.0 | 2.43× faster |
| integer less | 3 elements, int64 | 365.1 | 150.0 | 2.43× faster |
| shape | 3 elements | 203.9 | 83.7 | 2.44× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,268.0 | 520.5 | 2.44× faster |
| Output reuse: floor | 8 × 3, float64 | 387.4 | 158.9 | 2.44× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 1,104.5 | 453.0 | 2.44× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,321.5 | 542.0 | 2.44× faster |
| unravel index | 3 elements | 773.2 | 316.8 | 2.44× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,285.2 | 525.8 | 2.44× faster |
| integer operator.multiply | 3 elements, int64 | 394.3 | 161.3 | 2.44× faster |
| operator.right shift | 3 elements | 397.0 | 162.4 | 2.44× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 7,771.0 | 3,178.5 | 2.44× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 702.0 | 287.0 | 2.45× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,396.0 | 570.0 | 2.45× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 25,085.5 | 10,242.5 | 2.45× faster |
| Output reuse: rint | 8 × 3, float64 | 375.8 | 153.3 | 2.45× faster |
| Output reuse: left shift | 512 × 3, int64 | 1,120.2 | 456.7 | 2.45× faster |
| shape | 1,024 elements | 203.1 | 82.8 | 2.45× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 25,675.5 | 10,465.5 | 2.45× faster |
| isscalar | 3 elements | 676.3 | 275.6 | 2.45× faster |
| bitwise not | 3 elements | 329.7 | 134.2 | 2.46× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,983.0 | 1,214.0 | 2.46× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,856.0 | 1,162.0 | 2.46× faster |
| integer greater | 3 elements, int64 | 366.2 | 148.9 | 2.46× faster |
| bitwise invert | 3 elements | 329.6 | 134.0 | 2.46× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 690.0 | 280.0 | 2.46× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,046.5 | 424.5 | 2.47× faster |
| isscalar | 1,024 elements | 680.2 | 275.7 | 2.47× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 4,953.5 | 2,006.5 | 2.47× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 7,842.5 | 3,176.0 | 2.47× faster |
| integer operator.absolute | 1,024 elements, int64 | 625.0 | 253.1 | 2.47× faster |
| logical and | 1,024 elements | 1,589.6 | 642.1 | 2.48× faster |
| Output reuse: ceil | 8 × 3, float64 | 388.0 | 156.7 | 2.48× faster |
| integer greater equal | 3 elements, int64 | 370.5 | 149.5 | 2.48× faster |
| invert | 3 elements | 335.4 | 135.3 | 2.48× faster |
| Output reuse: sqrt | 8 × 3, float64 | 375.7 | 151.5 | 2.48× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 3,650.5 | 1,470.0 | 2.48× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 8,244.0 | 3,318.5 | 2.48× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 849.0 | 341.5 | 2.49× faster |
| equal | 3 elements | 379.0 | 152.4 | 2.49× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 2,456.0 | 987.5 | 2.49× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,333.5 | 2,140.0 | 2.49× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,305.0 | 523.5 | 2.49× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,038.5 | 416.5 | 2.49× faster |
| arctan | 1,024 elements | 6,224.0 | 2,495.6 | 2.49× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,856.7 | 744.2 | 2.49× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 873.5 | 350.0 | 2.50× faster |
| not equal | 3 elements | 376.4 | 150.8 | 2.50× faster |
| full like | 1,024 elements | 1,161.3 | 465.1 | 2.50× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 17,748.5 | 7,105.0 | 2.50× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,294.0 | 2,117.5 | 2.50× faster |
| less equal | 3 elements | 376.3 | 150.5 | 2.50× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,405.0 | 561.5 | 2.50× faster |
| transpose | 1 × 3 | 377.5 | 150.8 | 2.50× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 4,956.0 | 1,979.5 | 2.50× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 17,020.0 | 6,795.0 | 2.50× faster |
| greater equal | 3 elements | 378.0 | 150.7 | 2.51× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,262.5 | 503.0 | 2.51× faster |
| log1p | 1,024 elements | 8,371.3 | 3,332.7 | 2.51× faster |
| result type | 3 elements | 183.4 | 73.0 | 2.51× faster |
| operator.left shift | 3 elements | 403.7 | 160.6 | 2.51× faster |
| integer positive | 3 elements, int64 | 332.7 | 132.2 | 2.52× faster |
| result type | 1,024 elements | 183.3 | 72.8 | 2.52× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,256.5 | 499.0 | 2.52× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 24,247.0 | 9,621.5 | 2.52× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 24,749.5 | 9,818.0 | 2.52× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 16,994.5 | 6,732.0 | 2.52× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 24,644.0 | 9,748.5 | 2.53× faster |
| positive | 3 elements | 334.3 | 132.2 | 2.53× faster |
| Output reuse: arctan | 512 × 3, float64 | 8,883.0 | 3,511.7 | 2.53× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,468.0 | 2,160.0 | 2.53× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,033.5 | 408.0 | 2.53× faster |
| Arguments: stack dtype | 8 × 3, float64 | 2,180.6 | 860.0 | 2.54× faster |
| random.randint | 1,024 elements | 11,367.0 | 4,481.5 | 2.54× faster |
| less | 3 elements | 383.1 | 151.0 | 2.54× faster |
| Output reuse: signbit | 8 × 3, float64 | 379.7 | 149.6 | 2.54× faster |
| sign | 3 elements | 341.0 | 134.3 | 2.54× faster |
| reshape | 3 elements | 644.3 | 253.7 | 2.54× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 1,827.5 | 719.5 | 2.54× faster |
| Output reuse: sign | 8 × 3, float64 | 429.1 | 168.9 | 2.54× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 793.0 | 312.0 | 2.54× faster |
| Arguments: tobytes order | 8 × 3, float64 | 386.6 | 152.1 | 2.54× faster |
| integer abs | 3 elements, int64 | 330.7 | 129.9 | 2.55× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,826.5 | 1,503.0 | 2.55× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,293.0 | 507.5 | 2.55× faster |
| greater | 3 elements | 383.4 | 150.4 | 2.55× faster |
| integer operator.power | 3 elements, int64 | 386.8 | 151.7 | 2.55× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 938.5 | 368.0 | 2.55× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 12,831.0 | 5,029.5 | 2.55× faster |
| integer absolute | 3 elements, int64 | 331.3 | 129.8 | 2.55× faster |
| vstack | 1,024 elements | 2,387.6 | 935.2 | 2.55× faster |
| arcsin | 1,024 elements | 6,221.2 | 2,436.4 | 2.55× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 24,170.5 | 9,444.5 | 2.56× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,101.0 | 430.0 | 2.56× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 920.5 | 359.5 | 2.56× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,234.5 | 482.0 | 2.56× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,283.5 | 501.0 | 2.56× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 4,067.0 | 1,587.5 | 2.56× faster |
| unique: return counts | 512 elements | 12,182.4 | 4,752.7 | 2.56× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,201.5 | 1,248.5 | 2.56× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 801.5 | 312.5 | 2.56× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,056.0 | 411.5 | 2.57× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 17,947.5 | 6,985.5 | 2.57× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 940.5 | 366.0 | 2.57× faster |
| matmul | 1,024 elements | 848.9 | 330.2 | 2.57× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 4,382.0 | 1,702.5 | 2.57× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,509.5 | 2,140.0 | 2.57× faster |
| interp.unordered | 3 elements | 801.9 | 311.2 | 2.58× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 861.0 | 334.0 | 2.58× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,400.0 | 543.0 | 2.58× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 938.5 | 364.0 | 2.58× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,473.5 | 571.5 | 2.58× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 5,608.0 | 2,175.0 | 2.58× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 21,154.0 | 8,203.5 | 2.58× faster |
| integer minimum | 3 elements, int64 | 371.8 | 144.1 | 2.58× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 876.0 | 339.5 | 2.58× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,090.5 | 1,197.0 | 2.58× faster |
| in-place right shift | 1,024 elements | 1,328.5 | 514.5 | 2.58× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 721.0 | 279.0 | 2.58× faster |
| integer maximum | 3 elements, int64 | 371.7 | 143.8 | 2.58× faster |
| Output reuse: invert | 8 × 3, int64 | 377.4 | 146.0 | 2.58× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,071.5 | 414.5 | 2.59× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,936.0 | 1,522.5 | 2.59× faster |
| repeat | 1,024 elements | 2,816.3 | 1,088.1 | 2.59× faster |
| operator.xor | 3 elements | 400.5 | 154.7 | 2.59× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 4,399.5 | 1,699.0 | 2.59× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 5,630.0 | 2,173.0 | 2.59× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,213.0 | 1,239.0 | 2.59× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 956.0 | 368.5 | 2.59× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,783.0 | 1,457.0 | 2.60× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 4,472.5 | 1,722.0 | 2.60× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 774.0 | 298.0 | 2.60× faster |
| log2 | 1,024 elements | 7,398.2 | 2,843.4 | 2.60× faster |
| Output reuse: hypot | 8 × 3, float64 | 816.4 | 313.7 | 2.60× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 17,051.5 | 6,551.0 | 2.60× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 25,276.0 | 9,710.5 | 2.60× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,292.0 | 2,031.5 | 2.60× faster |
| Output reuse: negative | 8 × 3, float64 | 390.5 | 149.9 | 2.61× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 4,399.5 | 1,685.0 | 2.61× faster |
| Output reuse: positive | 8 × 3, float64 | 387.9 | 148.5 | 2.61× faster |
| integer operator.bitwise and | 3 elements, int64 | 402.9 | 154.2 | 2.61× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 4,382.0 | 1,677.0 | 2.61× faster |
| integer operator.bitwise or | 3 elements, int64 | 401.9 | 153.8 | 2.61× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 1,080.0 | 413.0 | 2.62× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 24,931.0 | 9,531.5 | 2.62× faster |
| Output reuse: isnan | 8 × 3, float64 | 392.9 | 150.2 | 2.62× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 1,107.0 | 422.5 | 2.62× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,070.5 | 1,171.5 | 2.62× faster |
| Output reuse: isneginf | 512 × 3, float64 | 1,999.1 | 762.5 | 2.62× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 23,568.5 | 8,987.0 | 2.62× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 724.0 | 276.0 | 2.62× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 3,948.0 | 1,505.0 | 2.62× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 6,945.5 | 2,645.5 | 2.63× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 23,500.0 | 8,950.0 | 2.63× faster |
| left shift | 1,024 elements | 659.0 | 250.9 | 2.63× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 401.1 | 152.7 | 2.63× faster |
| integer negative | 3 elements, int64 | 352.6 | 134.2 | 2.63× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,454.5 | 553.5 | 2.63× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 887.0 | 337.5 | 2.63× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 23,493.0 | 8,936.5 | 2.63× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 17,162.0 | 6,524.0 | 2.63× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,331.5 | 506.0 | 2.63× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 966.0 | 367.0 | 2.63× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,378.0 | 522.5 | 2.64× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,312.5 | 497.0 | 2.64× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,401.5 | 2,039.5 | 2.65× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 878.0 | 331.5 | 2.65× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,067.5 | 403.0 | 2.65× faster |
| interp | 3 elements | 801.9 | 302.7 | 2.65× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,090.5 | 411.5 | 2.65× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 5,796.5 | 2,183.5 | 2.65× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 1,108.0 | 417.0 | 2.66× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,416.5 | 533.0 | 2.66× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 708.5 | 266.5 | 2.66× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,027.5 | 1,513.0 | 2.66× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,344.0 | 504.0 | 2.67× faster |
| Output reuse: fabs | 8 × 3, float64 | 399.6 | 149.7 | 2.67× faster |
| Output reuse: sign | 512 × 3, float64 | 1,616.8 | 605.2 | 2.67× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,306.5 | 489.0 | 2.67× faster |
| Output reuse: arcsin | 512 × 3, float64 | 9,230.3 | 3,452.5 | 2.67× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,304.0 | 487.5 | 2.67× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 18,671.5 | 6,975.0 | 2.68× faster |
| Output reuse: isfinite | 8 × 3, float64 | 398.1 | 148.7 | 2.68× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 7,134.5 | 2,661.5 | 2.68× faster |
| Output reuse: log2 | 512 × 3, float64 | 10,802.4 | 4,029.1 | 2.68× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 5,840.5 | 2,178.0 | 2.68× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,381.0 | 514.5 | 2.68× faster |
| Output reuse: log1p | 512 × 3, float64 | 12,825.3 | 4,774.3 | 2.69× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,053.0 | 391.5 | 2.69× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 12,774.5 | 4,742.5 | 2.69× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 2,148.5 | 797.0 | 2.70× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 19,026.0 | 7,049.0 | 2.70× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,065.5 | 394.5 | 2.70× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,284.5 | 475.5 | 2.70× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,356.5 | 2,351.0 | 2.70× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,314.5 | 2,334.5 | 2.70× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,399.5 | 516.5 | 2.71× faster |
| Output reuse: abs | 8 × 3, float64 | 411.7 | 151.9 | 2.71× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 18,545.5 | 6,828.0 | 2.72× faster |
| dot | 1,024 elements | 638.6 | 235.0 | 2.72× faster |
| around.decimals | 3 elements | 2,263.0 | 831.2 | 2.72× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,313.5 | 1,215.5 | 2.73× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,515.5 | 2,388.5 | 2.73× faster |
| integer operator.less equal | 3 elements, int64 | 394.3 | 144.4 | 2.73× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 23,524.5 | 8,614.5 | 2.73× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,389.0 | 508.5 | 2.73× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 3,806.0 | 1,391.0 | 2.74× faster |
| integer operator.invert | 3 elements, int64 | 349.3 | 127.6 | 2.74× faster |
| count nonzero | 3 elements | 271.6 | 99.1 | 2.74× faster |
| round.decimals | 3 elements | 2,289.1 | 834.2 | 2.74× faster |
| integer operator.equal | 3 elements, int64 | 393.4 | 143.1 | 2.75× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 23,029.0 | 8,375.5 | 2.75× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,501.5 | 1,272.0 | 2.75× faster |
| argmin | 1,024 elements | 1,142.9 | 415.0 | 2.75× faster |
| frombuffer.offset | 3 elements | 488.1 | 177.2 | 2.75× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,498.2 | 543.8 | 2.76× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,545.5 | 2,374.5 | 2.76× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,389.5 | 504.0 | 2.76× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,957.5 | 709.5 | 2.76× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,054.0 | 382.0 | 2.76× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 12,305.6 | 4,457.0 | 2.76× faster |
| integer operator.less | 3 elements, int64 | 393.5 | 142.5 | 2.76× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 18,952.5 | 6,863.0 | 2.76× faster |
| arccos | 1,024 elements | 6,329.1 | 2,291.8 | 2.76× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,127.0 | 408.0 | 2.76× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,303.0 | 471.5 | 2.76× faster |
| right shift | 1,024 elements | 776.2 | 280.6 | 2.77× faster |
| integer operator.not equal | 3 elements, int64 | 394.2 | 142.5 | 2.77× faster |
| integer operator.greater equal | 3 elements, int64 | 394.9 | 142.7 | 2.77× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,233.0 | 445.0 | 2.77× faster |
| negative | 3 elements | 343.6 | 124.0 | 2.77× faster |
| sqrt | 3 elements | 326.5 | 117.7 | 2.77× faster |
| Output reuse: isinf | 8 × 3, float64 | 407.2 | 146.4 | 2.78× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,236.5 | 444.5 | 2.78× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 707.0 | 254.0 | 2.78× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,268.0 | 455.5 | 2.78× faster |
| frombuffer.offset | 1,024 elements | 493.0 | 177.0 | 2.79× faster |
| isposinf | 1,024 elements | 2,226.6 | 799.4 | 2.79× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,231.5 | 442.0 | 2.79× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,472.0 | 528.0 | 2.79× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,306.0 | 1,543.0 | 2.79× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,152.0 | 1,487.5 | 2.79× faster |
| 3D vector absolute value | pre-existing rows | 346.4 | 124.1 | 2.79× faster |
| integer operator.greater | 3 elements, int64 | 394.9 | 141.4 | 2.79× faster |
| vector norm: ord=0, axis=0 | 512 elements | 3,218.7 | 1,152.0 | 2.79× faster |
| in-place mod | 3 elements | 927.5 | 331.0 | 2.80× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,498.6 | 534.4 | 2.80× faster |
| sort | 3 elements, non-monotonic | 788.7 | 281.2 | 2.80× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,502.6 | 535.5 | 2.81× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 1,063.5 | 379.0 | 2.81× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 1,178.1 | 419.5 | 2.81× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,372.0 | 1,556.0 | 2.81× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,382.5 | 492.0 | 2.81× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,293.5 | 460.0 | 2.81× faster |
| absolute | 3 elements | 342.5 | 121.8 | 2.81× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,160.5 | 412.5 | 2.81× faster |
| 3D vector unary plus | pre-existing rows | 354.3 | 125.9 | 2.81× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,377.5 | 2,264.5 | 2.82× faster |
| abs | 3 elements | 342.8 | 121.7 | 2.82× faster |
| ones | 1,024 elements | 1,069.4 | 379.6 | 2.82× faster |
| Arguments: take wrap | 8 × 3, float64 | 975.0 | 345.9 | 2.82× faster |
| 2D vector unary plus | pre-existing rows | 353.8 | 125.4 | 2.82× faster |
| diag | 3 elements | 1,043.2 | 369.7 | 2.82× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 568.9 | 201.6 | 2.82× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,297.5 | 1,522.5 | 2.82× faster |
| array equiv | 1,024 elements | 1,865.2 | 660.6 | 2.82× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,425.0 | 504.5 | 2.82× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,203.5 | 426.0 | 2.83× faster |
| 2D vector absolute value | pre-existing rows | 347.4 | 122.7 | 2.83× faster |
| integer operator.absolute | 3 elements, int64 | 350.6 | 123.8 | 2.83× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,074.0 | 379.0 | 2.83× faster |
| integer true divide | 3 elements, int64 | 823.6 | 290.4 | 2.84× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,342.0 | 1,528.5 | 2.84× faster |
| vstack | 3 elements | 1,832.9 | 644.9 | 2.84× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,364.0 | 1,535.0 | 2.84× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,263.0 | 444.0 | 2.84× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,246.5 | 2,194.5 | 2.85× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,541.0 | 1,595.0 | 2.85× faster |
| integer divide | 3 elements, int64 | 826.0 | 290.1 | 2.85× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,204.0 | 422.5 | 2.85× faster |
| operator.right shift | 1,024 elements | 781.8 | 274.1 | 2.85× faster |
| Output reuse: logical not | 512 × 3, float64 | 1,495.7 | 524.3 | 2.85× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,336.0 | 468.0 | 2.85× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 23,562.0 | 8,253.0 | 2.85× faster |
| Output reuse: arccos | 512 × 3, float64 | 9,568.7 | 3,351.4 | 2.86× faster |
| array equal | 1,024 elements | 1,594.7 | 558.4 | 2.86× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,227.5 | 429.5 | 2.86× faster |
| integer operator.positive | 3 elements, int64 | 352.3 | 123.2 | 2.86× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 4,401.5 | 1,538.5 | 2.86× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,277.5 | 446.5 | 2.86× faster |
| Output reuse: clip | 8 × 3, float64 | 1,797.5 | 628.0 | 2.86× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,293.5 | 451.5 | 2.86× faster |
| in-place bitwise and | 1,024 elements | 1,184.5 | 413.0 | 2.87× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 4,362.5 | 1,518.0 | 2.87× faster |
| integer operator.negative | 3 elements, int64 | 372.5 | 129.6 | 2.87× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,535.5 | 1,577.5 | 2.88× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,329.5 | 462.0 | 2.88× faster |
| fliplr | 1,024 elements | 346.0 | 120.2 | 2.88× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,469.0 | 1,899.5 | 2.88× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,411.0 | 490.0 | 2.88× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,391.0 | 483.0 | 2.88× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,281.5 | 444.0 | 2.89× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,244.0 | 431.0 | 2.89× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,459.5 | 1,544.0 | 2.89× faster |
| in-place floor divide | 3 elements | 936.0 | 324.0 | 2.89× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,303.0 | 451.0 | 2.89× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 7,952.0 | 2,752.0 | 2.89× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 8,208.5 | 2,838.5 | 2.89× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,537.0 | 1,568.5 | 2.89× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,002.0 | 1,036.5 | 2.90× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,269.0 | 438.0 | 2.90× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,282.5 | 442.5 | 2.90× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,465.2 | 504.7 | 2.90× faster |
| ptp | 1,024 elements | 2,395.4 | 824.7 | 2.90× faster |
| Arguments: stack axis | 8 × 3, float64 | 2,225.4 | 765.1 | 2.91× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,348.0 | 1,837.5 | 2.91× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,400.5 | 481.0 | 2.91× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,237.0 | 424.5 | 2.91× faster |
| flatnonzero | 3 elements | 908.5 | 311.5 | 2.92× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,635.5 | 1,246.0 | 2.92× faster |
| Arguments: diff order axis | 512 × 3, float64 | 9,517.5 | 3,260.9 | 2.92× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,470.5 | 1,530.5 | 2.92× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,433.5 | 1,175.0 | 2.92× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,063.0 | 1,047.0 | 2.93× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,335.0 | 456.0 | 2.93× faster |
| Arguments: index range | 512 × 3, float64 | 27,015.7 | 9,221.4 | 2.93× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 1,375.5 | 469.0 | 2.93× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,427.0 | 486.0 | 2.94× faster |
| integer positive | 1,024 elements, int64 | 573.5 | 195.3 | 2.94× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,323.0 | 450.5 | 2.94× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,257.0 | 1,448.5 | 2.94× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,205.0 | 409.5 | 2.94× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,609.5 | 1,226.0 | 2.94× faster |
| Arguments: take clip | 8 × 3, float64 | 987.7 | 335.3 | 2.95× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,666.5 | 1,243.5 | 2.95× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 17,866.5 | 6,056.0 | 2.95× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,277.5 | 432.5 | 2.95× faster |
| fliplr | 3 elements | 351.7 | 119.0 | 2.96× faster |
| vecdot | 1,024 elements | 826.6 | 279.6 | 2.96× faster |
| inner | 1,024 elements | 838.3 | 283.4 | 2.96× faster |
| variable-count repeat | 512 elements, float64, reversed | 15,630.5 | 5,278.0 | 2.96× faster |
| random.rand | 3 elements | 525.8 | 177.5 | 2.96× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,926.5 | 1,325.0 | 2.96× faster |
| Output reuse: divmod | 512 × 3, float64 | 14,940.1 | 5,027.1 | 2.97× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 4,532.5 | 1,525.0 | 2.97× faster |
| column stack | 3 elements | 1,690.5 | 567.7 | 2.98× faster |
| variable-count repeat | 512 elements, float64, contiguous | 14,898.0 | 4,991.5 | 2.98× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 17,979.5 | 6,019.0 | 2.99× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,843.5 | 1,285.0 | 2.99× faster |
| diag | 32 elements | 1,366.5 | 456.3 | 2.99× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,214.5 | 405.0 | 3.00× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,296.0 | 432.0 | 3.00× faster |
| Array protocol: contains | 1,024 int64 elements | 1,718.8 | 572.2 | 3.00× faster |
| Array protocol: reversed | 1,024 int64 elements | 26,493.9 | 8,807.8 | 3.01× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,270.5 | 422.0 | 3.01× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,325.0 | 440.0 | 3.01× faster |
| Arguments: clip bounds | 512 × 3, float64 | 2,453.8 | 814.5 | 3.01× faster |
| Arguments: unique equal nan | 512 elements | 10,724.3 | 3,556.2 | 3.02× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,749.5 | 1,242.0 | 3.02× faster |
| Arguments: reshape copy | 8 × 3, float64 | 1,090.8 | 360.6 | 3.02× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,802.5 | 1,257.0 | 3.03× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 4,410.5 | 1,457.0 | 3.03× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,734.0 | 1,232.0 | 3.03× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,309.5 | 1,420.5 | 3.03× faster |
| eye | 2 × 2 | 1,005.4 | 331.3 | 3.03× faster |
| broadcast arrays | 1,024 elements | 1,067.1 | 351.5 | 3.04× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 3,622.5 | 1,192.5 | 3.04× faster |
| isneginf | 1,024 elements | 1,774.6 | 584.0 | 3.04× faster |
| integer divmod | 1,024 elements, int64 | 10,058.3 | 3,307.3 | 3.04× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,317.0 | 432.5 | 3.05× faster |
| integer operator.true divide | 3 elements, int64 | 850.6 | 278.9 | 3.05× faster |
| broadcast arrays | 3 elements | 1,074.4 | 352.1 | 3.05× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 3,762.5 | 1,233.0 | 3.05× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 3,847.5 | 1,260.5 | 3.05× faster |
| array equiv | 3 elements | 1,470.7 | 481.8 | 3.05× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,775.5 | 1,235.5 | 3.06× faster |
| Output reuse: floor divide | 512 × 3, float64 | 13,585.3 | 4,441.8 | 3.06× faster |
| operator.divmod | 1,024 elements | 10,229.4 | 3,342.4 | 3.06× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 4,389.0 | 1,434.0 | 3.06× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,780.5 | 1,235.0 | 3.06× faster |
| expm1 | 1,024 elements | 7,462.9 | 2,437.7 | 3.06× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 3,808.5 | 1,244.0 | 3.06× faster |
| bool | scalar 1,024 | 255.7 | 83.5 | 3.06× faster |
| bool | scalar 3 | 256.4 | 83.7 | 3.06× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 789.0 | 257.5 | 3.06× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 650.9 | 212.4 | 3.06× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,933.0 | 1,282.0 | 3.07× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,343.0 | 1,741.5 | 3.07× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,359.0 | 442.5 | 3.07× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 22,074.0 | 7,187.0 | 3.07× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,536.5 | 1,475.0 | 3.08× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,629.5 | 1,504.5 | 3.08× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,297.0 | 421.0 | 3.08× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,286.0 | 1,714.0 | 3.08× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,273.0 | 412.5 | 3.09× faster |
| ix  | 1,024 elements | 1,870.2 | 606.0 | 3.09× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,870.5 | 1,254.0 | 3.09× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 372.2 | 120.5 | 3.09× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,881.6 | 608.4 | 3.09× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,958.6 | 633.2 | 3.09× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 2,173.1 | 701.8 | 3.10× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 21,553.5 | 6,960.0 | 3.10× faster |
| distance | 1,024 elements | 2,348.9 | 758.4 | 3.10× faster |
| 3D vector negation | pre-existing rows | 362.7 | 117.1 | 3.10× faster |
| Output reuse: fmax | 8 × 3, float64 | 649.7 | 209.0 | 3.11× faster |
| squared length | 1,024 elements | 711.1 | 228.7 | 3.11× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,366.0 | 439.0 | 3.11× faster |
| variable-count repeat | 512 elements, int64, reversed | 15,524.5 | 4,985.5 | 3.11× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 21,426.5 | 6,878.5 | 3.11× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,683.5 | 1,502.5 | 3.12× faster |
| Arguments: clip aliases | 512 × 3, float64 | 2,896.7 | 929.1 | 3.12× faster |
| linspace: dtype=int64 | 512 samples | 7,047.7 | 2,257.5 | 3.12× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,331.0 | 426.0 | 3.12× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 7,095.2 | 2,270.4 | 3.13× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,907.0 | 1,250.0 | 3.13× faster |
| 2D vector negation | pre-existing rows | 363.2 | 116.2 | 3.13× faster |
| operator.floordiv | 1,024 elements | 8,310.0 | 2,657.3 | 3.13× faster |
| linspace: dtype=bool | 512 samples | 6,206.3 | 1,983.5 | 3.13× faster |
| integer floor divide | 1,024 elements, int64 | 8,334.6 | 2,662.2 | 3.13× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 3,654.0 | 1,167.0 | 3.13× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,988.0 | 1,273.5 | 3.13× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,027.0 | 1,282.0 | 3.14× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,925.5 | 1,568.0 | 3.14× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 3,765.5 | 1,196.5 | 3.15× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 2,190.0 | 695.8 | 3.15× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,906.5 | 1,240.5 | 3.15× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,552.5 | 1,444.0 | 3.15× faster |
| linspace: dtype=float64 | 512 samples | 5,492.3 | 1,740.0 | 3.16× faster |
| nanmin | 1,024 elements, finite/NaN | 2,819.4 | 893.0 | 3.16× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 3,638.5 | 1,151.5 | 3.16× faster |
| Output reuse: copysign | 8 × 3, float64 | 600.2 | 189.9 | 3.16× faster |
| operator.left shift | 1,024 elements | 696.2 | 220.0 | 3.16× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,583.5 | 1,448.0 | 3.17× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,014.0 | 1,267.5 | 3.17× faster |
| Array method: sum | 1,024 elements | 777.3 | 245.0 | 3.17× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,084.5 | 1,602.5 | 3.17× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 18,245.0 | 5,746.0 | 3.18× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 18,366.5 | 5,781.0 | 3.18× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 657.7 | 206.8 | 3.18× faster |
| stack | 1,024 elements | 2,681.3 | 843.0 | 3.18× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,167.5 | 1,305.0 | 3.19× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,867.5 | 1,211.0 | 3.19× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,365.0 | 427.0 | 3.20× faster |
| variable-count repeat | 512 elements, int64, contiguous | 15,122.5 | 4,730.0 | 3.20× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,327.5 | 415.0 | 3.20× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,294.0 | 404.5 | 3.20× faster |
| operator.matmul | 1,024 elements | 946.6 | 295.6 | 3.20× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 22,850.5 | 7,122.5 | 3.21× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,613.5 | 1,434.0 | 3.22× faster |
| in-place power | 3 elements | 465.0 | 144.5 | 3.22× faster |
| Output reuse: copysign | 512 × 3, float64 | 1,859.4 | 577.6 | 3.22× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 673.8 | 208.9 | 3.23× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,888.8 | 585.5 | 3.23× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 3,769.0 | 1,167.5 | 3.23× faster |
| array equal | 3 elements | 1,236.9 | 381.5 | 3.24× faster |
| Output reuse: fmin | 8 × 3, float64 | 664.4 | 204.8 | 3.24× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,796.0 | 1,170.0 | 3.24× faster |
| Output reuse: stack | 8 × 3, float64 | 2,260.9 | 695.8 | 3.25× faster |
| take | 3 elements | 829.2 | 255.1 | 3.25× faster |
| Array method: prod | 3 elements | 677.4 | 207.4 | 3.27× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 2,873.8 | 879.6 | 3.27× faster |
| Output reuse: minimum | 8 × 3, float64 | 623.2 | 190.7 | 3.27× faster |
| Output reuse: ptp | 8 × 3, float64 | 3,075.8 | 940.5 | 3.27× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,859.0 | 1,179.0 | 3.27× faster |
| outer | 1,024 elements | 11,324.7 | 3,459.9 | 3.27× faster |
| ix  | 3 elements | 1,912.9 | 584.4 | 3.27× faster |
| Array method: prod | 1,024 elements | 1,717.7 | 524.4 | 3.28× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,466.0 | 447.5 | 3.28× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 18,471.0 | 5,637.0 | 3.28× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 798.5 | 243.5 | 3.28× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 6,111.5 | 1,862.5 | 3.28× faster |
| moveaxis | 16 × 64 | 2,066.0 | 628.3 | 3.29× faster |
| cumsum | 1,024 elements | 3,847.9 | 1,169.9 | 3.29× faster |
| ones like | 1,024 elements | 1,376.3 | 416.7 | 3.30× faster |
| Array protocol: iter | 1,024 int64 elements | 28,539.1 | 8,639.7 | 3.30× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,344.0 | 406.5 | 3.31× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 1,025.5 | 310.0 | 3.31× faster |
| log10 | 1,024 elements | 9,358.4 | 2,827.3 | 3.31× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 6,138.0 | 1,853.0 | 3.31× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 2,931.4 | 884.7 | 3.31× faster |
| integer operator.positive | 1,024 elements, int64 | 601.7 | 181.5 | 3.32× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,337.5 | 403.0 | 3.32× faster |
| in-place left shift | 1,024 elements | 1,195.0 | 360.0 | 3.32× faster |
| Output reuse: minimum | 512 × 3, float64 | 1,365.2 | 410.9 | 3.32× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 3,559.8 | 1,070.5 | 3.33× faster |
| moveaxis | 1 × 3 | 2,096.6 | 630.4 | 3.33× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 3,630.7 | 1,090.5 | 3.33× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,018.5 | 1,505.5 | 3.33× faster |
| in-place bitwise or | 1,024 elements | 1,180.5 | 353.5 | 3.34× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,995.5 | 1,490.5 | 3.35× faster |
| trace | 32 × 32 | 1,027.2 | 306.3 | 3.35× faster |
| Array method: min | 3 elements | 547.7 | 163.2 | 3.36× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 4,772.5 | 1,417.5 | 3.37× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,215.5 | 361.0 | 3.37× faster |
| sum method: out | 8 × 4 × 3, float64 | 1,799.4 | 534.2 | 3.37× faster |
| Array method: max | 3 elements | 546.7 | 162.2 | 3.37× faster |
| diff | 3 elements | 1,750.0 | 518.1 | 3.38× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,478.5 | 437.5 | 3.38× faster |
| Output reuse: expm1 | 512 × 3, float64 | 11,577.7 | 3,425.2 | 3.38× faster |
| Output reuse: log10 | 512 × 3, float64 | 13,614.1 | 4,026.0 | 3.38× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,217.5 | 359.5 | 3.39× faster |
| nanmax | 1,024 elements, finite/NaN | 2,762.8 | 815.3 | 3.39× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 4,872.5 | 1,435.5 | 3.39× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,327.0 | 390.5 | 3.40× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,577.0 | 1,344.0 | 3.41× faster |
| Output reuse: fmin | 512 × 3, float64 | 1,378.1 | 404.2 | 3.41× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 12,566.0 | 3,683.0 | 3.41× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 11,676.0 | 3,419.0 | 3.42× faster |
| in-place bitwise xor | 1,024 elements | 1,156.0 | 338.5 | 3.42× faster |
| Output reuse: argmax | 8 × 3, float64 | 899.7 | 263.3 | 3.42× faster |
| Output reuse: fmax | 512 × 3, float64 | 1,388.6 | 406.1 | 3.42× faster |
| Array method: any | 3 elements | 1,112.8 | 325.4 | 3.42× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 18,470.5 | 5,394.5 | 3.42× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,652.5 | 1,355.5 | 3.43× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,329.0 | 386.5 | 3.44× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 11,411.5 | 3,315.0 | 3.44× faster |
| Output reuse: maximum | 8 × 3, float64 | 650.2 | 188.8 | 3.44× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 4,146.0 | 1,203.0 | 3.45× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 20,989.0 | 6,085.0 | 3.45× faster |
| Output reuse: argmin | 8 × 3, float64 | 894.5 | 259.2 | 3.45× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,511.0 | 1,306.0 | 3.45× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 11,744.0 | 3,384.5 | 3.47× faster |
| trace | 1 × 3 | 1,004.1 | 289.3 | 3.47× faster |
| where(condition): 2d | 512 × 2 | 5,464.7 | 1,573.7 | 3.47× faster |
| linspace: retstep=True | 512 samples | 5,185.2 | 1,492.7 | 3.47× faster |
| Arguments: index range | 8 × 3, float64 | 2,247.9 | 646.9 | 3.47× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,229.0 | 353.0 | 3.48× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 3,565.2 | 1,024.0 | 3.48× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 21,493.0 | 6,163.5 | 3.49× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 19,615.5 | 5,625.0 | 3.49× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 1,055.5 | 302.0 | 3.50× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 12,704.0 | 3,627.0 | 3.50× faster |
| eye | 32 × 32 | 1,484.5 | 423.2 | 3.51× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 11,464.0 | 3,261.5 | 3.51× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 11,704.0 | 3,329.5 | 3.52× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 19,891.0 | 5,654.0 | 3.52× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,700.0 | 1,335.0 | 3.52× faster |
| cross | 1,024 × 3 | 22,585.6 | 6,414.7 | 3.52× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 12,708.0 | 3,593.0 | 3.54× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 19,499.5 | 5,509.5 | 3.54× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 11,852.5 | 3,345.0 | 3.54× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 3,150.0 | 887.5 | 3.55× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 12,602.5 | 3,550.0 | 3.55× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 6,457.5 | 1,817.0 | 3.55× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,677.5 | 1,315.0 | 3.56× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 2,152.2 | 604.3 | 3.56× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,509.5 | 1,266.0 | 3.56× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,202.5 | 337.5 | 3.56× faster |
| sin out | 512 elements | 3,997.7 | 1,122.0 | 3.56× faster |
| Arguments: fromiter count | 512 Python integers | 10,192.2 | 2,859.0 | 3.56× faster |
| int64 | scalar 3 | 290.6 | 81.5 | 3.57× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,711.0 | 1,320.5 | 3.57× faster |
| int64 | scalar 1,024 | 290.9 | 81.5 | 3.57× faster |
| intp | scalar 1,024 | 290.7 | 81.4 | 3.57× faster |
| intp | scalar 3 | 290.8 | 81.4 | 3.57× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,498.5 | 1,259.0 | 3.57× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,583.5 | 1,562.5 | 3.57× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 2,152.0 | 602.0 | 3.57× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,514.5 | 1,262.0 | 3.58× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 2,570.6 | 718.4 | 3.58× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 6,373.0 | 1,775.5 | 3.59× faster |
| Output reuse: not equal | 8 × 3, float64 | 613.5 | 170.9 | 3.59× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 27,760.5 | 7,721.5 | 3.60× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 21,952.5 | 6,100.0 | 3.60× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 6,255.0 | 1,736.0 | 3.60× faster |
| sin | 1,024 elements | 6,781.2 | 1,880.2 | 3.61× faster |
| Output reuse: less equal | 8 × 3, float64 | 604.1 | 167.3 | 3.61× faster |
| Output reuse: cos | 512 × 3, float64 | 10,652.3 | 2,949.8 | 3.61× faster |
| hstack | 1,024 elements | 1,940.9 | 537.4 | 3.61× faster |
| Output reuse: maximum | 512 × 3, float64 | 1,372.1 | 379.6 | 3.61× faster |
| rollaxis | 16 × 64 | 640.4 | 177.0 | 3.62× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,563.0 | 1,259.5 | 3.62× faster |
| linspace: endpoint=False | 512 samples | 4,551.1 | 1,253.6 | 3.63× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 6,484.0 | 1,786.0 | 3.63× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,611.0 | 1,544.5 | 3.63× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 11,908.0 | 3,275.5 | 3.64× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 1,154.4 | 317.3 | 3.64× faster |
| Arguments: index tuple | 512 × 3, float64 | 1,672.2 | 459.3 | 3.64× faster |
| Output reuse: degrees | 512 × 3, float64 | 2,403.1 | 659.4 | 3.64× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,841.5 | 1,054.0 | 3.64× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,560.5 | 1,524.5 | 3.65× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,630.0 | 1,543.0 | 3.65× faster |
| rollaxis | 1 × 3 | 644.8 | 176.6 | 3.65× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 11,002.5 | 3,007.0 | 3.66× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 12,007.0 | 3,279.5 | 3.66× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,649.0 | 1,269.0 | 3.66× faster |
| stack | 3 elements | 1,917.3 | 523.3 | 3.66× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,513.0 | 1,231.5 | 3.66× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,585.5 | 1,250.5 | 3.67× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 10,813.5 | 2,945.5 | 3.67× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 3,699.0 | 1,007.3 | 3.67× faster |
| amin | 1,024 elements | 1,449.4 | 394.3 | 3.68× faster |
| Output reuse: equal | 8 × 3, float64 | 636.7 | 173.2 | 3.68× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 13,426.0 | 3,643.0 | 3.69× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,045.0 | 1,097.5 | 3.69× faster |
| argwhere | 1,024 elements | 5,066.4 | 1,371.3 | 3.69× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,565.5 | 1,235.5 | 3.70× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,801.0 | 1,028.5 | 3.70× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 12,017.0 | 3,251.0 | 3.70× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,599.5 | 1,244.0 | 3.70× faster |
| ravel multi index | 3 elements | 981.7 | 265.4 | 3.70× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,548.0 | 1,229.5 | 3.70× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,498.5 | 1,214.5 | 3.70× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 11,806.5 | 3,187.5 | 3.70× faster |
| linalg.norm | 1,024 elements | 1,162.8 | 312.9 | 3.72× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 21,694.0 | 5,837.5 | 3.72× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,245.0 | 334.5 | 3.72× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 11,015.5 | 2,958.5 | 3.72× faster |
| cos | 1,024 elements | 7,567.5 | 2,031.6 | 3.72× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 10,903.0 | 2,917.0 | 3.74× faster |
| Output reuse: less | 8 × 3, float64 | 639.6 | 171.1 | 3.74× faster |
| Output reuse: greater equal | 8 × 3, float64 | 634.9 | 169.7 | 3.74× faster |
| degrees | 1,024 elements | 1,725.5 | 458.5 | 3.76× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 1,933.3 | 513.7 | 3.76× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 13,564.5 | 3,600.5 | 3.77× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,975.5 | 1,054.5 | 3.77× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 13,577.0 | 3,596.0 | 3.78× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 13,475.5 | 3,568.5 | 3.78× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,479.0 | 1,446.0 | 3.79× faster |
| 2D vector addition | indexed row, tuple as right operand | 817.4 | 215.1 | 3.80× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 19,844.5 | 5,213.0 | 3.81× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,202.5 | 1,628.0 | 3.81× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 11,006.0 | 2,886.0 | 3.81× faster |
| rad2deg | 1,024 elements | 1,732.4 | 454.1 | 3.82× faster |
| Output reuse: sin | 512 × 3, float64 | 10,338.5 | 2,708.1 | 3.82× faster |
| Output reuse: positive | 512 × 3, float64 | 1,029.0 | 269.2 | 3.82× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,955.5 | 1,295.0 | 3.83× faster |
| fromiter | 1,024 elements | 19,938.0 | 5,193.8 | 3.84× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 829.6 | 215.4 | 3.85× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,060.5 | 1,307.5 | 3.87× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,053.5 | 1,300.5 | 3.89× faster |
| Output reuse: greater | 8 × 3, float64 | 658.0 | 169.3 | 3.89× faster |
| Arguments: searchsorted right | 8 elements | 935.0 | 240.4 | 3.89× faster |
| Output reuse: tan | 512 × 3, float64 | 11,128.4 | 2,852.4 | 3.90× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 6,932.0 | 1,775.5 | 3.90× faster |
| expand dims | 3 elements | 1,261.9 | 322.9 | 3.91× faster |
| full like | 3 elements | 836.3 | 213.9 | 3.91× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 829.9 | 212.1 | 3.91× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 840.7 | 214.7 | 3.92× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 5,058.0 | 1,291.5 | 3.92× faster |
| 2D vector addition | indexed row, tuple as left operand | 844.0 | 215.4 | 3.92× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 12,812.0 | 3,267.0 | 3.92× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 2,602.0 | 663.0 | 3.92× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 837.5 | 213.1 | 3.93× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,588.0 | 1,676.0 | 3.93× faster |
| Arguments: index tuple | 8 × 3, float64 | 1,721.6 | 437.6 | 3.93× faster |
| clip | 1,024 elements | 2,203.2 | 558.3 | 3.95× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 836.3 | 211.7 | 3.95× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 11,107.0 | 2,811.0 | 3.95× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,307.0 | 583.0 | 3.96× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,361.0 | 343.5 | 3.96× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 1,183.1 | 298.4 | 3.96× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 865.0 | 217.9 | 3.97× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,509.0 | 630.5 | 3.98× faster |
| expand dims | 1,024 elements | 1,290.6 | 324.2 | 3.98× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,851.5 | 1,467.0 | 3.99× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,211.5 | 553.5 | 4.00× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 1,539.0 | 385.0 | 4.00× faster |
| 3D vector addition | indexed row, tuple as left operand | 873.4 | 218.4 | 4.00× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 7,346.0 | 1,833.5 | 4.01× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,583.5 | 1,393.5 | 4.01× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 863.8 | 215.2 | 4.01× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 786.5 | 195.5 | 4.02× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,313.5 | 574.5 | 4.03× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,065.5 | 1,257.5 | 4.03× faster |
| Array protocol: iter | 3 int64 elements | 572.1 | 142.0 | 4.03× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 9,639.6 | 2,390.9 | 4.03× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,778.0 | 1,433.0 | 4.03× faster |
| deg2rad | 1,024 elements | 1,726.2 | 427.7 | 4.04× faster |
| tan | 1,024 elements | 8,076.1 | 2,000.5 | 4.04× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 871.2 | 215.2 | 4.05× faster |
| bincount | 1,024 elements | 1,278.3 | 315.4 | 4.05× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,009.0 | 1,482.5 | 4.05× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 4,930.0 | 1,213.0 | 4.06× faster |
| broadcast shapes | 1,024 elements | 1,113.5 | 273.7 | 4.07× faster |
| Output reuse: radians | 512 × 3, float64 | 2,409.7 | 590.9 | 4.08× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 9,694.4 | 2,377.2 | 4.08× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 851.5 | 208.3 | 4.09× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 12,946.0 | 3,166.5 | 4.09× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 12,940.8 | 3,163.7 | 4.09× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,206.0 | 536.5 | 4.11× faster |
| radians | 1,024 elements | 1,737.7 | 422.3 | 4.11× faster |
| amax | 1,024 elements | 1,443.0 | 350.6 | 4.12× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,472.0 | 600.0 | 4.12× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 890.6 | 216.1 | 4.12× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 13,346.0 | 3,237.0 | 4.12× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 12,967.0 | 3,143.0 | 4.13× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,736.4 | 420.3 | 4.13× faster |
| where | 3 elements | 782.1 | 188.9 | 4.14× faster |
| Output reuse: std | 512 × 3, float64 | 29,245.4 | 7,062.2 | 4.14× faster |
| determinant | 32 × 32 | 9,551.4 | 2,304.9 | 4.14× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,287.5 | 552.0 | 4.14× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,351.0 | 325.5 | 4.15× faster |
| linalg.det | 32 × 32 | 9,575.7 | 2,302.0 | 4.16× faster |
| identity | 2 × 2 | 1,481.0 | 355.9 | 4.16× faster |
| broadcast shapes | 3 elements | 1,137.7 | 273.2 | 4.16× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,278.5 | 547.0 | 4.17× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 907.2 | 217.7 | 4.17× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,413.5 | 578.5 | 4.17× faster |
| 3D vector addition | indexed row, tuple as right operand | 912.4 | 218.6 | 4.17× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,155.0 | 515.5 | 4.18× faster |
| Output reuse: logical xor | 512 × 3, float64 | 2,024.8 | 484.2 | 4.18× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 882.0 | 210.8 | 4.18× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,196.0 | 524.0 | 4.19× faster |
| positive | 1,024 elements | 803.6 | 191.7 | 4.19× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,475.0 | 589.5 | 4.20× faster |
| full | 3 elements | 705.9 | 167.9 | 4.20× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,323.0 | 552.5 | 4.20× faster |
| Array method: any | 1,024 elements | 1,368.9 | 325.3 | 4.21× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,384.5 | 566.0 | 4.21× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,496.5 | 591.5 | 4.22× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 2,880.1 | 682.2 | 4.22× faster |
| identity | 32 × 32 | 1,906.2 | 451.4 | 4.22× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,058.5 | 960.0 | 4.23× faster |
| meshgrid | two 32-element vectors | 11,295.6 | 2,668.6 | 4.23× faster |
| Output reuse: cumprod | 512 × 3, float64 | 8,736.2 | 2,062.8 | 4.24× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,829.8 | 432.0 | 4.24× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,351.5 | 554.5 | 4.24× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,415.5 | 569.0 | 4.25× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,586.0 | 1,080.0 | 4.25× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,374.0 | 559.0 | 4.25× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,286.5 | 537.0 | 4.26× faster |
| fabs | 1,024 elements | 1,760.9 | 413.3 | 4.26× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 2,207.5 | 518.0 | 4.26× faster |
| Arguments: ones like shape | 8 × 3, float64 | 1,213.7 | 284.7 | 4.26× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 6,734.0 | 1,579.0 | 4.26× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 26,997.5 | 6,330.0 | 4.27× faster |
| Arguments: full like shape | 8 × 3, float64 | 1,216.9 | 285.0 | 4.27× faster |
| around | 1,024 elements | 1,361.0 | 318.5 | 4.27× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 2,255.5 | 527.5 | 4.28× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,569.0 | 600.5 | 4.28× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,495.0 | 583.0 | 4.28× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 27,363.5 | 6,391.0 | 4.28× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,490.5 | 581.5 | 4.28× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,599.0 | 606.0 | 4.29× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,278.5 | 530.0 | 4.30× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,323.5 | 540.0 | 4.30× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,541.5 | 590.0 | 4.31× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,422.0 | 561.5 | 4.31× faster |
| Output reuse: right shift | 8 × 3, int64 | 729.4 | 168.9 | 4.32× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,481.0 | 574.0 | 4.32× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,501.5 | 577.5 | 4.33× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,419.5 | 558.5 | 4.33× faster |
| repeat | 3 elements | 858.4 | 197.9 | 4.34× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,657.0 | 612.0 | 4.34× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,352.0 | 541.0 | 4.35× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,175.5 | 270.0 | 4.35× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,144.5 | 492.5 | 4.35× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,533.5 | 580.5 | 4.36× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,677.5 | 842.5 | 4.36× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,265.5 | 519.0 | 4.37× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 3,440.7 | 788.1 | 4.37× faster |
| Arguments: diff order axis | 8 × 3, float64 | 3,775.4 | 864.1 | 4.37× faster |
| Arguments: std dtype | 512 × 3, float64 | 29,675.6 | 6,791.6 | 4.37× faster |
| broadcast to | 1,024 elements | 2,090.2 | 476.9 | 4.38× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,110.5 | 481.0 | 4.39× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 5,562.0 | 1,265.5 | 4.40× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 3,325.3 | 756.3 | 4.40× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,293.0 | 293.5 | 4.41× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,539.5 | 576.0 | 4.41× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 2,811.0 | 637.5 | 4.41× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,316.0 | 525.0 | 4.41× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,487.5 | 562.5 | 4.42× faster |
| Output reuse: var | 512 × 3, float64 | 28,256.5 | 6,388.2 | 4.42× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,506.0 | 566.5 | 4.42× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 25,838.0 | 5,830.6 | 4.43× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,154.5 | 486.0 | 4.43× faster |
| Arguments: std correction | 512 × 3, float64 | 29,307.9 | 6,596.5 | 4.44× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,355.5 | 530.0 | 4.44× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,839.8 | 413.9 | 4.45× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,651.5 | 596.5 | 4.45× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,388.5 | 537.0 | 4.45× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 6,356.0 | 1,428.0 | 4.45× faster |
| Output reuse: left shift | 8 × 3, int64 | 729.6 | 163.9 | 4.45× faster |
| Output reuse: cumsum | 512 × 3, float64 | 8,638.2 | 1,940.2 | 4.45× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,539.0 | 1,014.5 | 4.47× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 5,496.5 | 1,228.5 | 4.47× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,360.5 | 527.5 | 4.47× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,718.5 | 607.0 | 4.48× faster |
| broadcast to | 3 elements | 2,073.8 | 463.0 | 4.48× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,589.0 | 577.5 | 4.48× faster |
| Output reuse: remainder | 512 × 3, float64 | 12,050.9 | 2,688.0 | 4.48× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 5,335.0 | 1,189.0 | 4.49× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 2,859.4 | 636.6 | 4.49× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,390.5 | 309.5 | 4.49× faster |
| round | 1,024 elements | 1,264.9 | 281.5 | 4.49× faster |
| Arguments: std ddof | 512 × 3, float64 | 29,902.4 | 6,644.0 | 4.50× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,312.0 | 291.0 | 4.51× faster |
| Output reuse: fabs | 512 × 3, float64 | 2,391.1 | 529.9 | 4.51× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 2,415.5 | 533.5 | 4.53× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,403.5 | 530.5 | 4.53× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,596.0 | 572.5 | 4.53× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 5,234.0 | 1,153.5 | 4.54× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,350.5 | 517.0 | 4.55× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,393.5 | 526.0 | 4.55× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,920.5 | 861.5 | 4.55× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,476.5 | 544.0 | 4.55× faster |
| interp | 1,024 elements | 7,374.2 | 1,619.7 | 4.55× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,493.0 | 547.5 | 4.55× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,514.0 | 551.5 | 4.56× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,162.0 | 472.0 | 4.58× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 5,332.5 | 1,163.0 | 4.59× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,327.5 | 289.5 | 4.59× faster |
| vecdot | 3 elements | 725.1 | 158.1 | 4.59× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,302.0 | 501.5 | 4.59× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,484.5 | 540.5 | 4.60× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,323.0 | 505.0 | 4.60× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,094.5 | 890.0 | 4.60× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,442.5 | 530.5 | 4.60× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 5,584.5 | 1,212.0 | 4.61× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,465.0 | 534.5 | 4.61× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 4,103.0 | 889.5 | 4.61× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 5,228.5 | 1,133.5 | 4.61× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,330.5 | 505.0 | 4.61× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 5,543.5 | 1,201.0 | 4.62× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 10,092.2 | 2,186.3 | 4.62× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 5,423.0 | 1,174.0 | 4.62× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,500.0 | 539.0 | 4.64× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 934.7 | 201.3 | 4.64× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,529.5 | 544.0 | 4.65× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 5,035.0 | 1,082.5 | 4.65× faster |
| interp.unordered | 1,024 elements | 61,356.5 | 13,190.4 | 4.65× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,559.0 | 549.5 | 4.66× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,632.5 | 565.0 | 4.66× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 3,377.4 | 724.6 | 4.66× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,458.0 | 527.0 | 4.66× faster |
| Arguments: var correction | 512 × 3, float64 | 28,665.1 | 6,141.7 | 4.67× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 5,303.0 | 1,136.0 | 4.67× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 1,184.0 | 253.5 | 4.67× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,677.5 | 572.5 | 4.68× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,382.0 | 509.0 | 4.68× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,713.0 | 578.5 | 4.69× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 664.2 | 141.6 | 4.69× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,441.5 | 520.5 | 4.69× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,370.0 | 505.0 | 4.69× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,504.0 | 533.5 | 4.69× faster |
| Arguments: var ddof | 512 × 3, float64 | 28,984.3 | 6,174.9 | 4.69× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,394.0 | 508.5 | 4.71× faster |
| Arguments: var dtype | 512 × 3, float64 | 28,913.2 | 6,134.8 | 4.71× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 5,254.5 | 1,114.5 | 4.71× faster |
| 2D vector subtraction | existing row, tuple as left operand | 679.0 | 143.8 | 4.72× faster |
| 2D vector addition | existing row, tuple as right operand | 683.3 | 144.7 | 4.72× faster |
| Array protocol: repr | 1,024 int64 elements | 30,022.7 | 6,353.0 | 4.73× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,535.5 | 536.5 | 4.73× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,701.4 | 571.2 | 4.73× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,424.5 | 512.0 | 4.74× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,501.0 | 528.0 | 4.74× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,504.5 | 528.0 | 4.74× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 5,608.5 | 1,182.0 | 4.74× faster |
| 2D vector addition | existing row, tuple as left operand | 683.4 | 144.0 | 4.75× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,561.5 | 539.5 | 4.75× faster |
| 2D vector subtraction | existing row, tuple as right operand | 679.4 | 143.0 | 4.75× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,417.0 | 507.5 | 4.76× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,427.0 | 509.5 | 4.76× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 2,241.5 | 470.5 | 4.76× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,410.5 | 296.0 | 4.77× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 4,942.0 | 1,037.0 | 4.77× faster |
| Arguments: array split axis | 8 × 3, float64 | 5,050.5 | 1,058.9 | 4.77× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 5,669.5 | 1,187.0 | 4.78× faster |
| Arguments: prod dtype | 512 × 3, float64 | 9,315.2 | 1,949.1 | 4.78× faster |
| Output reuse: sum | 512 × 3, float64 | 8,788.8 | 1,838.7 | 4.78× faster |
| count nonzero | 1,024 elements | 783.2 | 163.6 | 4.79× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,551.0 | 532.5 | 4.79× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 5,636.0 | 1,175.5 | 4.79× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,401.0 | 500.5 | 4.80× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 6,032.5 | 1,254.5 | 4.81× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,378.0 | 494.5 | 4.81× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 2,436.0 | 506.5 | 4.81× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,406.0 | 499.5 | 4.82× faster |
| Output reuse: argmin | 512 × 3, float64 | 4,013.1 | 832.4 | 4.82× faster |
| matmul | 3 elements | 770.0 | 159.6 | 4.82× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,429.5 | 503.5 | 4.83× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 683.7 | 141.5 | 4.83× faster |
| Output reuse: stack | 512 × 3, float64 | 7,071.9 | 1,463.5 | 4.83× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,482.0 | 513.5 | 4.83× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 683.7 | 141.3 | 4.84× faster |
| 3D vector addition | existing row, tuple as left operand | 715.9 | 147.9 | 4.84× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 5,317.5 | 1,098.5 | 4.84× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,591.5 | 535.0 | 4.84× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 5,846.5 | 1,206.5 | 4.85× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,649.0 | 546.5 | 4.85× faster |
| outer | 3 elements | 1,686.5 | 347.3 | 4.86× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 2,171.5 | 446.5 | 4.86× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,427.5 | 498.5 | 4.87× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,375.0 | 487.5 | 4.87× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 899.5 | 184.5 | 4.88× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,508.5 | 514.5 | 4.88× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 698.7 | 143.3 | 4.88× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 1,179.0 | 241.5 | 4.88× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 3,449.4 | 706.3 | 4.88× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,696.0 | 551.5 | 4.89× faster |
| 3D vector addition | existing row, tuple as right operand | 716.6 | 146.5 | 4.89× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 668.5 | 136.4 | 4.90× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,276.5 | 260.0 | 4.91× faster |
| 3D vector subtraction | existing row, tuple as left operand | 715.6 | 145.5 | 4.92× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,197.0 | 243.0 | 4.93× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,581.5 | 523.5 | 4.93× faster |
| unique: return index | 512 elements | 14,654.6 | 2,970.4 | 4.93× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,968.0 | 1,207.0 | 4.94× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,579.0 | 521.5 | 4.95× faster |
| Array method: mean | 1,024 elements | 2,179.2 | 440.6 | 4.95× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,198.0 | 242.0 | 4.95× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,407.0 | 486.0 | 4.95× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,322.0 | 468.5 | 4.96× faster |
| array split | 1,024 elements | 5,656.8 | 1,140.6 | 4.96× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 1,245.8 | 250.8 | 4.97× faster |
| 3D vector subtraction | existing row, tuple as right operand | 712.5 | 143.2 | 4.98× faster |
| Arguments: prod dtype | 8 × 3, float64 | 2,106.0 | 422.7 | 4.98× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 927.0 | 186.0 | 4.98× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,414.5 | 482.5 | 5.00× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,552.0 | 509.5 | 5.01× faster |
| split | 1,024 elements | 6,146.5 | 1,226.6 | 5.01× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,531.5 | 504.5 | 5.02× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,262.5 | 251.0 | 5.03× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,220.5 | 242.0 | 5.04× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 1,006.5 | 199.5 | 5.05× faster |
| prod | 1,024 elements | 2,337.7 | 462.7 | 5.05× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,673.5 | 528.0 | 5.06× faster |
| meshgrid | two 3-element vectors | 10,018.7 | 1,976.2 | 5.07× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 726.0 | 143.2 | 5.07× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 702.8 | 138.6 | 5.07× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 6,469.5 | 1,275.0 | 5.07× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,200.0 | 236.0 | 5.08× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,838.0 | 950.0 | 5.09× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,652.5 | 913.5 | 5.09× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,479.5 | 290.0 | 5.10× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,533.5 | 494.5 | 5.12× faster |
| Array method: sum | 3 elements | 537.1 | 104.8 | 5.13× faster |
| array | 1,024 elements | 29,946.0 | 5,842.4 | 5.13× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 41,215.0 | 8,032.5 | 5.13× faster |
| array split | 3 elements | 4,829.3 | 939.0 | 5.14× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 946.5 | 184.0 | 5.14× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,001.0 | 1,165.0 | 5.15× faster |
| nonzero | 1,024 elements | 2,948.5 | 571.2 | 5.16× faster |
| flatnonzero | 1,024 elements | 3,389.0 | 656.4 | 5.16× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,054.5 | 1,169.0 | 5.18× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,878.5 | 1,135.0 | 5.18× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 1,024.0 | 197.5 | 5.18× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,236.0 | 238.0 | 5.19× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 743.8 | 143.2 | 5.19× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,468.0 | 474.5 | 5.20× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,413.0 | 463.5 | 5.21× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 1,026.5 | 197.0 | 5.21× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,579.5 | 495.0 | 5.21× faster |
| linspace | 1,024 elements | 5,219.0 | 1,000.0 | 5.22× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,550.0 | 487.5 | 5.23× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 4,864.5 | 928.0 | 5.24× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 3,904.9 | 744.6 | 5.24× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 4,192.5 | 798.5 | 5.25× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 2,448.5 | 466.0 | 5.25× faster |
| integer operator.matmul | 3 elements, int64 | 735.7 | 140.0 | 5.25× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,949.5 | 941.5 | 5.26× faster |
| split | 3 elements | 5,436.3 | 1,032.8 | 5.26× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,553.0 | 485.0 | 5.26× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,578.5 | 489.0 | 5.27× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,474.5 | 279.5 | 5.28× faster |
| Output reuse: argmax | 512 × 3, float64 | 4,917.3 | 931.0 | 5.28× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 4,608.0 | 871.5 | 5.29× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,618.0 | 493.5 | 5.30× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,669.0 | 879.5 | 5.31× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,446.0 | 460.5 | 5.31× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,242.5 | 233.0 | 5.33× faster |
| arctan2 | 1,024 elements | 16,669.8 | 3,125.1 | 5.33× faster |
| Arguments: index memoryview | 512 × 3, float64 | 7,520.1 | 1,408.9 | 5.34× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 4,971.5 | 929.5 | 5.35× faster |
| sum function: out | 8 × 4 × 3, float64 | 2,646.4 | 493.2 | 5.37× faster |
| searchsorted | 3 elements | 915.1 | 170.3 | 5.37× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 5,417.0 | 1,007.4 | 5.38× faster |
| sinh | 1,024 elements | 13,902.2 | 2,580.8 | 5.39× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,396.5 | 443.5 | 5.40× faster |
| Output reuse: vecdot | 512 × 3, float64 | 4,689.8 | 865.3 | 5.42× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,562.5 | 472.0 | 5.43× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 4,685.0 | 860.0 | 5.45× faster |
| Array method: all | 3 elements | 986.4 | 180.6 | 5.46× faster |
| in-place left shift | 3 elements | 919.5 | 168.0 | 5.47× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 4,780.5 | 873.0 | 5.48× faster |
| around | 3 elements | 954.3 | 174.1 | 5.48× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 26,109.0 | 4,753.0 | 5.49× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 3,123.9 | 564.4 | 5.53× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,555.0 | 461.5 | 5.54× faster |
| zeros like: dtype=bool | 8 elements | 1,103.7 | 199.0 | 5.55× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 26,267.5 | 4,735.5 | 5.55× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,547.5 | 458.0 | 5.56× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 40,729.0 | 7,277.0 | 5.60× faster |
| zeros like: dtype=bool | 512 elements | 1,129.1 | 201.3 | 5.61× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,421.0 | 430.0 | 5.63× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 8,868.9 | 1,572.8 | 5.64× faster |
| Arguments: interp period | 8 elements | 9,253.5 | 1,635.6 | 5.66× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,537.0 | 447.5 | 5.67× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,440.0 | 428.5 | 5.69× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,325.5 | 408.0 | 5.70× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,426.5 | 425.5 | 5.70× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,293.0 | 401.0 | 5.72× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,392.0 | 418.0 | 5.72× faster |
| argmax | 3 elements | 899.6 | 157.2 | 5.72× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 4,631.5 | 806.0 | 5.75× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,339.5 | 406.5 | 5.76× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,368.0 | 411.0 | 5.76× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,589.0 | 448.5 | 5.77× faster |
| argmin | 3 elements | 897.9 | 154.8 | 5.80× faster |
| Output reuse: sinh | 512 × 3, float64 | 21,059.4 | 3,628.6 | 5.80× faster |
| argsort | 3 elements, non-monotonic | 1,180.2 | 203.2 | 5.81× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,475.5 | 426.0 | 5.81× faster |
| interp.periodic | 3 elements | 8,798.0 | 1,514.0 | 5.81× faster |
| zeros like: dtype=float | 8 elements | 1,091.2 | 187.6 | 5.82× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,592.0 | 445.5 | 5.82× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 2,259.0 | 388.0 | 5.82× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,432.5 | 417.0 | 5.83× faster |
| in-place bitwise xor | 3 elements | 893.5 | 153.0 | 5.84× faster |
| zeros like: dtype=int | 512 elements | 1,289.9 | 220.6 | 5.85× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 4,969.0 | 847.5 | 5.86× faster |
| in-place bitwise or | 3 elements | 899.0 | 153.0 | 5.88× faster |
| zeros like: dtype=int | 8 elements | 1,101.6 | 187.3 | 5.88× faster |
| in-place bitwise and | 3 elements | 897.0 | 152.5 | 5.88× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,409.5 | 407.5 | 5.91× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,426.5 | 410.0 | 5.92× faster |
| isclose | 1,024 elements | 16,633.5 | 2,808.4 | 5.92× faster |
| sum | 1,024 elements | 1,501.7 | 253.5 | 5.92× faster |
| linspace: array endpoints, axis=1 | 512 samples | 22,968.0 | 3,867.6 | 5.94× faster |
| zeros like: dtype=float | 512 elements | 1,302.3 | 219.1 | 5.94× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,484.0 | 417.0 | 5.96× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 4,824.5 | 807.5 | 5.97× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 67,390.9 | 11,274.7 | 5.98× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 2,816.0 | 470.6 | 5.98× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 68,383.9 | 11,309.3 | 6.05× faster |
| Output reuse: mean | 512 × 3, float64 | 11,119.0 | 1,835.9 | 6.06× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 2,579.1 | 422.8 | 6.10× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 2,600.9 | 425.9 | 6.11× faster |
| Array method: mean | 3 elements | 1,853.5 | 303.3 | 6.11× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,478.5 | 405.0 | 6.12× faster |
| hstack | 3 elements | 1,199.8 | 194.0 | 6.18× faster |
| in-place right shift | 3 elements | 894.0 | 144.0 | 6.21× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 8,203.0 | 1,319.5 | 6.22× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 3,496.5 | 561.5 | 6.23× faster |
| Arguments: clip aliases | 8 × 3, float64 | 2,167.6 | 347.8 | 6.23× faster |
| inner | 3 elements | 726.4 | 116.4 | 6.24× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 3,900.0 | 624.5 | 6.24× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 5,069.5 | 809.5 | 6.26× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 18,379.0 | 2,933.9 | 6.26× faster |
| operator.matmul | 3 elements | 809.6 | 128.9 | 6.28× faster |
| Arguments: sort descending | 8 × 3, float64 | 2,699.0 | 429.1 | 6.29× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 8,637.5 | 1,372.0 | 6.30× faster |
| sort | 1,024 elements, non-monotonic, repeated | 20,172.5 | 3,201.4 | 6.30× faster |
| tile | 1,024 elements | 2,773.5 | 438.8 | 6.32× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 8,166.5 | 1,286.0 | 6.35× faster |
| ones like | 3 elements | 1,037.9 | 163.0 | 6.37× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 3,781.0 | 592.5 | 6.38× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 61,570.5 | 9,597.1 | 6.42× faster |
| 2D vector cross product | pre-existing rows | 444.8 | 69.2 | 6.43× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 8,311.5 | 1,292.5 | 6.43× faster |
| Output reuse: take | 512 × 3, float64 | 3,593.2 | 558.1 | 6.44× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 8,084.0 | 1,254.0 | 6.45× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 4,142.8 | 642.2 | 6.45× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 8,576.5 | 1,329.0 | 6.45× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 6,107.9 | 944.6 | 6.47× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 8,588.0 | 1,318.5 | 6.51× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 8,721.0 | 1,338.5 | 6.52× faster |
| ptp | 3 elements | 1,985.8 | 303.9 | 6.53× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,435.5 | 371.5 | 6.56× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 62,536.4 | 9,455.0 | 6.61× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 2,482.0 | 373.5 | 6.65× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,807.6 | 271.7 | 6.65× faster |
| Output reuse: ptp | 512 × 3, float64 | 36,629.6 | 5,474.3 | 6.69× faster |
| Output reuse: all | 512 × 3, float64 | 8,318.7 | 1,237.8 | 6.72× faster |
| std | 1,024 elements | 10,669.7 | 1,582.3 | 6.74× faster |
| Output reuse: logical and | 512 × 3, float64 | 3,570.8 | 526.1 | 6.79× faster |
| round | 3 elements | 888.6 | 130.3 | 6.82× faster |
| ravel multi index | 1,024 elements | 5,722.5 | 838.0 | 6.83× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,449.0 | 358.0 | 6.84× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,624.0 | 382.0 | 6.87× faster |
| Output reuse: sum | 8 × 3, float64 | 1,863.2 | 267.9 | 6.95× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 3,039.0 | 434.0 | 7.00× faster |
| zeros like | 1,024 elements | 1,258.6 | 179.3 | 7.02× faster |
| indices | 2 × 2 | 2,220.0 | 315.8 | 7.03× faster |
| Output reuse: nansum | 512 × 3, float64 | 12,771.3 | 1,813.0 | 7.04× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 4,338.9 | 613.1 | 7.08× faster |
| Output reuse: nanmin | 512 × 3, float64 | 19,937.7 | 2,816.2 | 7.08× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 11,461.0 | 1,617.0 | 7.09× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,457.2 | 205.3 | 7.10× faster |
| allclose | 1,024 elements | 18,662.2 | 2,628.8 | 7.10× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 2,277.0 | 318.0 | 7.16× faster |
| random.uniform | 3 elements | 1,621.5 | 226.4 | 7.16× faster |
| isneginf | 3 elements | 1,233.4 | 170.9 | 7.22× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,384.5 | 329.5 | 7.24× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,764.1 | 242.9 | 7.26× faster |
| cumsum | 3 elements | 1,323.8 | 182.2 | 7.27× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 17,691.0 | 2,430.0 | 7.28× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,457.5 | 336.5 | 7.30× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,319.0 | 316.0 | 7.34× faster |
| ones | 3 elements | 793.5 | 107.8 | 7.36× faster |
| Output reuse: prod | 8 × 3, float64 | 1,807.4 | 244.2 | 7.40× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,695.5 | 364.0 | 7.41× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,382.0 | 320.0 | 7.44× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 3,013.0 | 403.5 | 7.47× faster |
| mean method: out | 8 × 4 × 3, float64 | 4,326.6 | 578.7 | 7.48× faster |
| Output reuse: nanmax | 512 × 3, float64 | 19,826.0 | 2,650.1 | 7.48× faster |
| Output reuse: amin | 512 × 3, float64 | 18,870.9 | 2,519.9 | 7.49× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 2,575.5 | 343.5 | 7.50× faster |
| clip | 3 elements | 1,685.0 | 224.5 | 7.51× faster |
| Output reuse: logical and | 8 × 3, float64 | 1,634.0 | 216.6 | 7.54× faster |
| Output reuse: logical xor | 8 × 3, float64 | 1,624.6 | 215.2 | 7.55× faster |
| Output reuse: take | 8 × 3, float64 | 1,542.0 | 204.2 | 7.55× faster |
| Output reuse: any | 512 × 3, float64 | 7,461.8 | 985.2 | 7.57× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,364.0 | 312.0 | 7.58× faster |
| Output reuse: all | 8 × 3, float64 | 1,849.9 | 243.7 | 7.59× faster |
| dot | 3 elements | 534.7 | 70.1 | 7.63× faster |
| 3D vector dot product | pre-existing rows | 536.0 | 70.1 | 7.65× faster |
| 2D vector dot product | pre-existing rows | 536.4 | 70.1 | 7.65× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 4,288.2 | 558.5 | 7.68× faster |
| Output reuse: amax | 8 × 3, float64 | 2,049.2 | 265.5 | 7.72× faster |
| mean | 1,024 elements | 2,504.5 | 323.9 | 7.73× faster |
| diagflat | 32 elements | 4,189.8 | 540.8 | 7.75× faster |
| Output reuse: any | 8 × 3, float64 | 1,850.5 | 237.5 | 7.79× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 4,705.8 | 603.7 | 7.79× faster |
| Output reuse: amin | 8 × 3, float64 | 2,091.0 | 267.6 | 7.81× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,604.0 | 333.0 | 7.82× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 15,610.0 | 1,989.5 | 7.85× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 21,505.5 | 2,711.5 | 7.93× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 3,139.0 | 395.5 | 7.94× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,496.5 | 314.5 | 7.94× faster |
| unique: return index, return counts, return inverse | 512 elements | 31,932.4 | 3,962.9 | 8.06× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,425.0 | 175.7 | 8.11× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,346.0 | 288.5 | 8.13× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,339.0 | 287.5 | 8.14× faster |
| nansum | 1,024 elements, finite/NaN | 7,251.3 | 890.0 | 8.15× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 26,517.0 | 3,248.0 | 8.16× faster |
| Arguments: unique options | 512 elements | 31,311.2 | 3,822.7 | 8.19× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 15,282.5 | 1,863.5 | 8.20× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,420.5 | 294.0 | 8.23× faster |
| prod | 3 elements | 1,275.6 | 154.0 | 8.28× faster |
| diagflat | 3 elements | 3,648.4 | 439.8 | 8.30× faster |
| linspace: dtype=int64 | 8 samples | 5,604.7 | 674.5 | 8.31× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 4,841.1 | 578.2 | 8.37× faster |
| any | 3 elements | 1,797.9 | 214.0 | 8.40× faster |
| Output reuse: isneginf | 8 × 3, float64 | 1,253.8 | 148.7 | 8.43× faster |
| unique: return index | 8 elements | 4,704.7 | 557.4 | 8.44× faster |
| Output reuse: amax | 512 × 3, float64 | 18,902.9 | 2,235.2 | 8.46× faster |
| Output reuse: logical or | 8 × 3, float64 | 1,648.5 | 194.6 | 8.47× faster |
| zeros like | 3 elements | 965.8 | 114.0 | 8.47× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 4,784.5 | 552.3 | 8.66× faster |
| unique with inverse indices | 512 elements, int64, reversed | 28,834.5 | 3,309.5 | 8.71× faster |
| linalg.det | 3 × 3 | 2,279.3 | 261.2 | 8.73× faster |
| mean function: out | 8 × 4 × 3, float64 | 4,776.8 | 543.7 | 8.79× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 3,915.0 | 441.5 | 8.87× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 3,829.0 | 430.5 | 8.89× faster |
| squared length | 3 elements | 581.7 | 65.4 | 8.89× faster |
| determinant | 3 × 3 | 2,329.1 | 261.5 | 8.91× faster |
| 3D vector squared length | pre-existing rows | 580.6 | 65.1 | 8.92× faster |
| 2D vector squared length | pre-existing rows | 580.0 | 64.7 | 8.96× faster |
| cumprod | 3 elements | 1,233.0 | 137.4 | 8.97× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 5,563.9 | 615.1 | 9.05× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,724.4 | 188.5 | 9.15× faster |
| isposinf | 3 elements | 1,580.0 | 172.7 | 9.15× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 19,763.7 | 2,159.3 | 9.15× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,798.9 | 196.1 | 9.17× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 19,791.1 | 2,157.2 | 9.17× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 20,638.6 | 2,239.0 | 9.22× faster |
| Arguments: index memoryview | 8 × 3, float64 | 1,668.2 | 180.8 | 9.23× faster |
| linspace: dtype=float64 | 8 samples | 4,739.3 | 512.4 | 9.25× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 8,982.0 | 969.6 | 9.26× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 28,179.0 | 2,995.0 | 9.41× faster |
| linspace: dtype=bool | 8 samples | 5,260.3 | 542.6 | 9.69× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 63,135.2 | 6,511.4 | 9.70× faster |
| any | 1,024 elements | 2,080.4 | 214.0 | 9.72× faster |
| Output reuse: prod | 512 × 3, float64 | 8,583.5 | 881.9 | 9.73× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 64,037.9 | 6,454.9 | 9.92× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 4,189.0 | 421.0 | 9.95× faster |
| linspace: endpoint=False | 8 samples | 3,861.9 | 382.9 | 10.09× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 60,601.0 | 5,753.9 | 10.53× faster |
| Output reuse: nanmax | 8 × 3, float64 | 2,915.4 | 276.6 | 10.54× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 68,455.6 | 6,488.2 | 10.55× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 60,625.5 | 5,731.1 | 10.58× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,606.2 | 151.8 | 10.58× faster |
| vector norm: ord=3, axis=0 | 8 elements | 3,746.4 | 352.5 | 10.63× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 69,263.7 | 6,500.7 | 10.65× faster |
| Output reuse: nanmin | 8 × 3, float64 | 2,920.2 | 272.1 | 10.73× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 61,518.6 | 5,723.3 | 10.75× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 2,083.5 | 193.8 | 10.75× faster |
| linspace: retstep=True | 8 samples | 4,431.6 | 410.3 | 10.80× faster |
| amax | 3 elements | 1,229.5 | 113.7 | 10.81× faster |
| sum | 3 elements | 1,236.1 | 114.2 | 10.82× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 6,221.9 | 572.5 | 10.87× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 3,757.9 | 344.7 | 10.90× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 63,225.1 | 5,789.1 | 10.92× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 63,497.1 | 5,769.9 | 11.00× faster |
| amin | 3 elements | 1,241.8 | 112.3 | 11.06× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 63,761.5 | 5,750.4 | 11.09× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 64,082.7 | 5,716.4 | 11.21× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 2,901.9 | 257.7 | 11.26× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 12,709.0 | 1,127.5 | 11.27× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 12,564.5 | 1,101.0 | 11.41× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 15,264.5 | 1,337.0 | 11.42× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 15,265.0 | 1,331.0 | 11.47× faster |
| tile | 3 elements | 2,302.7 | 197.8 | 11.64× faster |
| nansum | 3 elements, finite/NaN | 3,435.1 | 293.5 | 11.70× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 12,466.0 | 1,064.5 | 11.71× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 12,585.5 | 1,071.0 | 11.75× faster |
| mean | 3 elements | 2,218.7 | 182.9 | 12.13× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 26,587.0 | 2,166.0 | 12.27× faster |
| unique with inverse indices | 512 elements, float64, reversed | 28,477.5 | 2,315.5 | 12.30× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 13,816.0 | 1,110.5 | 12.44× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 13,803.5 | 1,106.5 | 12.47× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 13,444.0 | 1,077.0 | 12.48× faster |
| roll | 1,024 elements | 6,218.4 | 497.4 | 12.50× faster |
| Output reuse: mean | 8 × 3, float64 | 3,894.1 | 306.3 | 12.71× faster |
| linalg.norm | 3 elements | 1,010.1 | 79.3 | 12.74× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 4,819.0 | 377.0 | 12.78× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 276,534.9 | 21,631.8 | 12.78× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 73,954.8 | 5,693.3 | 12.99× faster |
| 3D vector length (norm) | pre-existing rows | 1,019.1 | 78.3 | 13.02× faster |
| 3D vector distance | pre-existing rows | 1,500.0 | 114.5 | 13.10× faster |
| argwhere | 3 elements | 1,903.2 | 144.7 | 13.15× faster |
| 2D vector length (norm) | pre-existing rows | 1,017.7 | 76.9 | 13.23× faster |
| unique: axis=0, return counts | 512 × 2 | 199,098.7 | 15,042.1 | 13.24× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 13,850.5 | 1,045.0 | 13.25× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 15,966.1 | 1,204.6 | 13.25× faster |
| 2D vector distance | pre-existing rows | 1,504.1 | 112.0 | 13.43× faster |
| all | 3 elements | 1,662.7 | 123.7 | 13.44× faster |
| distance | 3 elements | 1,541.7 | 113.4 | 13.60× faster |
| 3D vector squared distance | pre-existing rows | 996.9 | 73.0 | 13.66× faster |
| squared distance | 3 elements | 992.0 | 72.6 | 13.66× faster |
| 2D vector squared distance | pre-existing rows | 986.4 | 71.5 | 13.80× faster |
| unique: axis=0, return index | 512 × 2 | 206,772.1 | 14,976.6 | 13.81× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 4,588.5 | 327.5 | 14.01× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 15,199.0 | 1,071.5 | 14.18× faster |
| random.seed | seed value | 1,373.7 | 96.8 | 14.19× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 15,230.5 | 1,069.5 | 14.24× faster |
| Output reuse: logical or | 512 × 3, float64 | 2,880.4 | 200.1 | 14.39× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 11,859.5 | 819.0 | 14.48× faster |
| random.randint | 3 elements | 4,044.0 | 275.7 | 14.67× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 11,730.5 | 799.5 | 14.67× faster |
| vector norm: ord=0, axis=0 | 8 elements | 2,458.6 | 167.2 | 14.70× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 12,019.5 | 817.0 | 14.71× faster |
| unravel index | 1,024 elements | 15,419.2 | 1,042.6 | 14.79× faster |
| 2D vector normalization | pre-existing rows | 1,752.9 | 118.3 | 14.82× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 28,848.0 | 1,941.5 | 14.86× faster |
| roll | 3 elements | 5,481.0 | 367.2 | 14.93× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 229,928.6 | 15,360.0 | 14.97× faster |
| normalize | 3 elements | 1,762.2 | 117.1 | 15.05× faster |
| 3D vector normalization | pre-existing rows | 1,777.5 | 117.4 | 15.14× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 28,923.5 | 1,907.0 | 15.17× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 11,831.0 | 774.5 | 15.28× faster |
| Output reuse: var | 8 × 3, float64 | 9,690.0 | 630.9 | 15.36× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 12,679.0 | 804.0 | 15.77× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 3,152.1 | 192.2 | 16.40× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 12,827.5 | 780.5 | 16.43× faster |
| linspace | 3 elements | 4,119.1 | 249.7 | 16.50× faster |
| nanmin | 3 elements, finite/NaN | 2,368.0 | 139.2 | 17.01× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 13,035.0 | 762.5 | 17.10× faster |
| nanmax | 3 elements, finite/NaN | 2,398.0 | 139.9 | 17.14× faster |
| Output reuse: std | 8 × 3, float64 | 10,184.5 | 592.5 | 17.19× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 12,989.5 | 753.0 | 17.25× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 61,504.7 | 3,553.0 | 17.31× faster |
| mean method: out | 512 × 4 × 3, float64 | 61,667.3 | 3,545.2 | 17.39× faster |
| linspace: array endpoints, axis=1 | 8 samples | 14,198.6 | 815.2 | 17.42× faster |
| unique | 1,024 elements | 10,167.4 | 580.7 | 17.51× faster |
| Output reuse: nansum | 8 × 3, float64 | 4,685.3 | 266.5 | 17.58× faster |
| unique: return counts | 8 elements | 8,676.4 | 491.7 | 17.65× faster |
| mean function: out | 512 × 4 × 3, float64 | 62,448.3 | 3,482.0 | 17.93× faster |
| Arguments: unique equal nan | 8 elements | 8,245.8 | 458.7 | 17.98× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 62,258.2 | 3,451.4 | 18.04× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 10,864.5 | 596.5 | 18.21× faster |
| Arguments: var ddof | 8 × 3, float64 | 10,020.9 | 519.3 | 19.30× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 10,671.0 | 549.0 | 19.44× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 24,283.0 | 1,211.5 | 20.04× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 24,966.0 | 1,243.0 | 20.09× faster |
| Array protocol: contains | 3 int64 elements | 1,386.7 | 69.0 | 20.10× faster |
| sum function: out | 512 × 4 × 3, float64 | 58,879.9 | 2,883.8 | 20.42× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 11,713.5 | 572.5 | 20.46× faster |
| Arguments: std ddof | 8 × 3, float64 | 10,622.1 | 508.0 | 20.91× faster |
| Arguments: var correction | 8 × 3, float64 | 9,780.3 | 466.5 | 20.97× faster |
| Arguments: std correction | 8 × 3, float64 | 10,284.2 | 477.9 | 21.52× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 11,320.0 | 513.5 | 22.04× faster |
| unique: return index, return counts, return inverse | 8 elements | 17,811.4 | 802.0 | 22.21× faster |
| Arguments: var dtype | 8 × 3, float64 | 9,892.1 | 444.6 | 22.25× faster |
| Arguments: unique options | 8 elements | 17,874.8 | 758.1 | 23.58× faster |
| Arguments: std dtype | 8 × 3, float64 | 10,559.4 | 438.5 | 24.08× faster |
| unique with inverse indices | 8 elements, int64, reversed | 12,689.0 | 507.0 | 25.03× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 12,586.5 | 490.0 | 25.69× faster |
| unique | 3 elements | 7,199.0 | 277.6 | 25.93× faster |
| isclose | 3 elements | 13,163.0 | 501.1 | 26.27× faster |
| unique with inverse indices | 8 elements, float64, reversed | 14,290.5 | 532.0 | 26.86× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 14,252.5 | 501.5 | 28.42× faster |
| sum method: out | 512 × 4 × 3, float64 | 57,697.7 | 2,015.2 | 28.63× faster |
| std | 3 elements | 8,808.6 | 306.6 | 28.73× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 57,989.5 | 1,987.4 | 29.18× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 58,980.3 | 1,939.5 | 30.41× faster |
| allclose | 3 elements | 14,808.7 | 349.5 | 42.37× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 41,907.5 | 872.2 | 48.05× faster |
| unique: axis=0, return index | 8 × 2 | 32,891.1 | 654.3 | 50.27× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 51,773.7 | 886.7 | 58.39× faster |
| unique: axis=0, return counts | 8 × 2 | 39,299.3 | 668.4 | 58.80× faster |
| 3D vector cross product | pre-existing rows | 14,575.6 | 124.9 | 116.70× faster |
| cross | 3 elements | 14,663.8 | 123.3 | 118.93× faster |
| Array protocol: repr | 3 int64 elements | 19,378.7 | 103.8 | 186.69× faster |
| coplanar | 4 points | 19,800.3 | 68.4 | 289.48× faster |
| coplanar | 1,024 points | 1,079,058.7 | 2,327.4 | 463.63× faster |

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
