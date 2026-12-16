# nvarray full benchmark (x86_64, linux)

**2026-12-16 04:00 MST** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1976/1997**
Median nvarray vs NumPy: **2.93× faster** · Average nvarray vs NumPy: **4.88× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| Output reuse: cos **NumPy wins** | 8 × 3, float64 | 524.4 | 786.1 | 1.50× slower |
| integer operator.remainder **NumPy wins** | 1,024 elements, int64 | 8,400.4 | 12,531.8 | 1.49× slower |
| integer remainder **NumPy wins** | 1,024 elements, int64 | 8,598.0 | 12,571.0 | 1.46× slower |
| Output reuse: arccos **NumPy wins** | 8 × 3, float64 | 545.7 | 779.9 | 1.43× slower |
| Output reuse: tan **NumPy wins** | 8 × 3, float64 | 546.3 | 776.3 | 1.42× slower |
| Output reuse: log **NumPy wins** | 8 × 3, float64 | 503.7 | 678.0 | 1.35× slower |
| Output reuse: log2 **NumPy wins** | 8 × 3, float64 | 535.1 | 695.5 | 1.30× slower |
| integer mod **NumPy wins** | 3 elements, int64 | 405.5 | 517.3 | 1.28× slower |
| Output reuse: abs **NumPy wins** | 8 × 3, float64 | 390.8 | 487.5 | 1.25× slower |
| Output reuse: negative **NumPy wins** | 8 × 3, float64 | 389.5 | 455.9 | 1.17× slower |
| Output reuse: sin **NumPy wins** | 8 × 3, float64 | 543.9 | 628.1 | 1.15× slower |
| asarray **NumPy wins** | 1,024 elements | 81.5 | 89.7 | 1.10× slower |
| Output reuse: arctan **NumPy wins** | 8 × 3, float64 | 514.5 | 547.2 | 1.06× slower |
| Array method: tolist **NumPy wins** | 3 elements | 125.6 | 133.5 | 1.06× slower |
| asarray **NumPy wins** | 3 elements | 82.4 | 86.1 | 1.04× slower |
| Array protocol: len **NumPy wins** | 3 int64 elements | 47.1 | 48.3 | 1.03× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 84.4 | 86.4 | 1.02× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 84.3 | 86.0 | 1.02× slower |
| integer mod **NumPy wins** | 1,024 elements, int64 | 13,108.8 | 13,312.7 | 1.02× slower |
| Output reuse: power **NumPy wins** | 512 × 3, float64 | 25,145.9 | 25,536.1 | 1.02× slower |
| Output reuse: arcsin **NumPy wins** | 8 × 3, float64 | 540.1 | 547.2 | 1.01× slower |
| Output reuse: arctan2 | 512 × 3, float64 | 22,663.8 | 22,603.7 | 1.00× faster |
| Array protocol: len | 1,024 int64 elements | 48.6 | 48.1 | 1.01× faster |
| divmod | 1,024 elements | 10,272.2 | 9,868.6 | 1.04× faster |
| fmin.different | 1,024 elements | 699.9 | 671.0 | 1.04× faster |
| fmin | 1,024 elements | 765.5 | 730.4 | 1.05× faster |
| trunc | 1,024 elements | 637.9 | 608.6 | 1.05× faster |
| Array method: transpose | 1,024 elements | 233.9 | 222.7 | 1.05× faster |
| Arguments: array copy | 512 × 3, float64 | 138.6 | 131.7 | 1.05× faster |
| Array method: transpose | 3 elements | 232.8 | 220.4 | 1.06× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 66,117.7 | 62,576.7 | 1.06× faster |
| Output reuse: log1p | 8 × 3, float64 | 564.6 | 532.5 | 1.06× faster |
| Arguments: round decimals | 512 × 3, float64 | 3,771.4 | 3,531.6 | 1.07× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 2,732.9 | 2,535.8 | 1.08× faster |
| Output reuse: positive | 8 × 3, float64 | 387.6 | 357.2 | 1.09× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 73,538.8 | 67,399.3 | 1.09× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 143.4 | 131.3 | 1.09× faster |
| Array method: tolist | 1,024 elements | 14,364.1 | 13,099.5 | 1.10× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,651.0 | 1,500.0 | 1.10× faster |
| Array protocol: reversed | 3 int64 elements | 285.5 | 259.2 | 1.10× faster |
| power | 3 elements | 410.7 | 370.3 | 1.11× faster |
| pow | 3 elements | 413.0 | 369.0 | 1.12× faster |
| floor divide | 1,024 elements | 8,992.8 | 8,027.8 | 1.12× faster |
| Output reuse: log10 | 8 × 3, float64 | 592.4 | 528.6 | 1.12× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 880.0 | 783.0 | 1.12× faster |
| Arguments: asarray copy | 512 × 3, float64 | 136.9 | 121.0 | 1.13× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 18,067.4 | 15,942.3 | 1.13× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 877.0 | 770.5 | 1.14× faster |
| mod | 1,024 elements | 8,057.8 | 7,035.4 | 1.15× faster |
| Arguments: asarray copy | 8 × 3, float64 | 138.4 | 120.7 | 1.15× faster |
| Output reuse: square | 8 × 3, float64 | 385.9 | 336.5 | 1.15× faster |
| Array method: tobytes | 1,024 elements | 237.0 | 206.3 | 1.15× faster |
| remainder | 1,024 elements | 8,079.4 | 7,031.9 | 1.15× faster |
| Arguments: array copy | 8 × 3, float64 | 140.7 | 122.3 | 1.15× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 786.1 | 681.9 | 1.15× faster |
| trunc | 3 elements | 386.6 | 332.4 | 1.16× faster |
| mod | 3 elements | 389.4 | 332.8 | 1.17× faster |
| Array method: reshape | 1,024 elements | 210.1 | 179.3 | 1.17× faster |
| remainder | 3 elements | 389.8 | 332.6 | 1.17× faster |
| Output reuse: trunc | 512 × 3, float64 | 825.3 | 703.8 | 1.17× faster |
| square | 3 elements | 385.8 | 328.6 | 1.17× faster |
| isnan | 1,024 elements | 581.5 | 494.9 | 1.17× faster |
| multiply | 1,024 elements | 764.4 | 650.4 | 1.18× faster |
| in-place mod | 1,024 elements | 9,976.0 | 8,372.5 | 1.19× faster |
| Array method: tolist.rows | 3 × 3 float64 | 177.5 | 147.2 | 1.21× faster |
| Output reuse: square | 512 × 3, float64 | 773.0 | 640.5 | 1.21× faster |
| Output reuse: sqrt | 512 × 3, float64 | 1,668.7 | 1,371.4 | 1.22× faster |
| logical xor | 1,024 elements | 1,586.5 | 1,303.1 | 1.22× faster |
| Array method: tobytes | 3 elements | 107.4 | 87.5 | 1.23× faster |
| around.decimals | 1,024 elements | 3,682.0 | 2,995.2 | 1.23× faster |
| fmax | 1,024 elements | 796.7 | 646.9 | 1.23× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 1,382.2 | 1,114.1 | 1.24× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 2,243.5 | 1,807.2 | 1.24× faster |
| square | 1,024 elements | 648.0 | 519.4 | 1.25× faster |
| Array method: astype | 1,024 elements | 807.2 | 646.2 | 1.25× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 67,847.2 | 54,095.2 | 1.25× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 3,122.2 | 2,487.6 | 1.26× faster |
| floor divide | 3 elements | 392.7 | 312.3 | 1.26× faster |
| round.decimals | 1,024 elements | 3,796.9 | 3,011.3 | 1.26× faster |
| Output reuse: divmod | 8 × 3, float64 | 1,322.5 | 1,048.7 | 1.26× faster |
| Arguments: astype dtype | 512 × 3, float64 | 1,079.0 | 855.5 | 1.26× faster |
| logical not | 1,024 elements | 1,060.9 | 839.6 | 1.26× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 60,709.7 | 47,797.6 | 1.27× faster |
| Output reuse: hypot | 512 × 3, float64 | 12,525.8 | 9,793.8 | 1.28× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 901.0 | 703.5 | 1.28× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 12,564.6 | 9,744.7 | 1.29× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 929.5 | 720.0 | 1.29× faster |
| integer multiply | 1,024 elements, int64 | 744.6 | 576.4 | 1.29× faster |
| vector norm: ord=3, axis=0 | 512 elements | 12,502.2 | 9,626.9 | 1.30× faster |
| Arguments: bincount weights | 512 elements | 1,035.3 | 796.4 | 1.30× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 4,830.5 | 3,708.0 | 1.30× faster |
| add | 1,024 elements | 643.6 | 492.8 | 1.31× faster |
| true divide | 1,024 elements | 958.8 | 728.3 | 1.32× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 1,279.1 | 970.2 | 1.32× faster |
| divide | 1,024 elements | 943.1 | 713.9 | 1.32× faster |
| sign | 1,024 elements | 1,189.4 | 892.2 | 1.33× faster |
| Array method: reshape | 3 elements | 210.4 | 157.7 | 1.33× faster |
| Output reuse: floor | 512 × 3, float64 | 767.6 | 574.6 | 1.34× faster |
| isfinite | 1,024 elements | 615.9 | 460.4 | 1.34× faster |
| Arguments: astype copy | 8 × 3, float64 | 156.4 | 116.1 | 1.35× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 989.0 | 732.0 | 1.35× faster |
| Output reuse: degrees | 8 × 3, float64 | 433.5 | 320.0 | 1.35× faster |
| sqrt | 1,024 elements | 1,168.7 | 858.2 | 1.36× faster |
| Output reuse: trunc | 8 × 3, float64 | 389.6 | 284.6 | 1.37× faster |
| float64 | scalar 3 | 132.2 | 95.1 | 1.39× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,664.0 | 1,197.0 | 1.39× faster |
| Output reuse: isnan | 512 × 3, float64 | 629.2 | 450.5 | 1.40× faster |
| float64 | scalar 1,024 | 132.6 | 94.5 | 1.40× faster |
| Array method: ravel | 1,024 elements | 139.4 | 99.0 | 1.41× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 1,105.0 | 784.0 | 1.41× faster |
| Output reuse: ceil | 512 × 3, float64 | 806.6 | 571.9 | 1.41× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 1,501.1 | 1,062.2 | 1.41× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 966.0 | 682.5 | 1.42× faster |
| Output reuse: divide | 512 × 3, float64 | 1,480.3 | 1,045.6 | 1.42× faster |
| floor | 1,024 elements | 597.5 | 419.9 | 1.42× faster |
| ceil | 1,024 elements | 596.7 | 417.7 | 1.43× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,617.5 | 2,532.0 | 1.43× faster |
| Array method: ravel | 3 elements | 141.7 | 99.0 | 1.43× faster |
| hypot | 1,024 elements | 9,149.2 | 6,389.3 | 1.43× faster |
| flip | 1,024 elements | 411.1 | 286.1 | 1.44× faster |
| frombuffer.writable | 3 elements | 239.1 | 165.2 | 1.45× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 3,656.5 | 2,524.0 | 1.45× faster |
| Array method: all | 1,024 elements | 1,342.6 | 924.5 | 1.45× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,733.0 | 2,570.5 | 1.45× faster |
| flip | 3 elements | 414.3 | 283.9 | 1.46× faster |
| Output reuse: sinh | 8 × 3, float64 | 722.6 | 493.9 | 1.46× faster |
| atleast 1d | 1,024 elements | 243.4 | 165.5 | 1.47× faster |
| atleast 1d | 3 elements | 243.6 | 165.5 | 1.47× faster |
| sqrt out | 512 elements | 778.2 | 522.6 | 1.49× faster |
| negative | 1,024 elements | 575.0 | 385.1 | 1.49× faster |
| integer minimum | 1,024 elements, int64 | 824.6 | 552.2 | 1.49× faster |
| diagonal | 1 × 3 | 613.1 | 410.5 | 1.49× faster |
| Arguments: stack axis | 512 × 3, float64 | 5,232.6 | 3,503.2 | 1.49× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,314.0 | 879.0 | 1.49× faster |
| iterable | 1,024 elements | 126.6 | 84.3 | 1.50× faster |
| Output reuse: round | 512 × 3, float64 | 1,360.1 | 904.1 | 1.50× faster |
| iterable | 3 elements | 126.6 | 83.9 | 1.51× faster |
| frombuffer.writable | 1,024 elements | 248.9 | 164.7 | 1.51× faster |
| Output reuse: floor divide | 8 × 3, float64 | 856.6 | 565.7 | 1.51× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,848.5 | 2,538.5 | 1.52× faster |
| in-place floor divide | 1,024 elements | 1,967.5 | 1,292.5 | 1.52× faster |
| normalize | 1,024 elements | 2,667.4 | 1,752.2 | 1.52× faster |
| diagonal | 32 × 32 | 615.2 | 402.1 | 1.53× faster |
| Output reuse: isinf | 512 × 3, float64 | 662.6 | 431.0 | 1.54× faster |
| less equal | 1,024 elements | 528.5 | 343.3 | 1.54× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,021.5 | 2,610.5 | 1.54× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 822.0 | 533.5 | 1.54× faster |
| integer operator.multiply | 1,024 elements, int64 | 836.7 | 541.1 | 1.55× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 1,823.5 | 1,178.0 | 1.55× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,447.0 | 934.5 | 1.55× faster |
| isinf | 1,024 elements | 600.4 | 387.3 | 1.55× faster |
| frombuffer | 1,024 elements | 251.4 | 162.1 | 1.55× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,517.0 | 977.0 | 1.55× faster |
| equal | 1,024 elements | 535.0 | 344.5 | 1.55× faster |
| frombuffer | 3 elements | 251.8 | 161.9 | 1.56× faster |
| Arguments: transpose axes | 8 × 3, float64 | 466.8 | 299.4 | 1.56× faster |
| integer maximum | 1,024 elements, int64 | 800.8 | 512.6 | 1.56× faster |
| Arguments: transpose axes | 512 × 3, float64 | 468.7 | 298.7 | 1.57× faster |
| Arguments: empty like shape | 8 × 3, float64 | 389.1 | 246.8 | 1.58× faster |
| integer true divide | 1,024 elements, int64 | 2,447.6 | 1,550.8 | 1.58× faster |
| Output reuse: power | 8 × 3, float64 | 1,077.8 | 682.5 | 1.58× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 1,119.1 | 707.6 | 1.58× faster |
| integer divide | 1,024 elements, int64 | 2,526.5 | 1,588.1 | 1.59× faster |
| bitwise xor | 1,024 elements | 668.3 | 419.8 | 1.59× faster |
| where(condition): 1d | 8 elements | 373.0 | 234.1 | 1.59× faster |
| integer operator.true divide | 1,024 elements, int64 | 2,442.3 | 1,531.6 | 1.59× faster |
| empty | 3 elements | 167.0 | 104.3 | 1.60× faster |
| empty like | 3 elements | 281.9 | 176.0 | 1.60× faster |
| Array protocol: unpickle | 1,024 int64 elements | 3,338.9 | 2,075.1 | 1.61× faster |
| nvarray | 3 elements | 170.8 | 106.0 | 1.61× faster |
| Output reuse: negative | 512 × 3, float64 | 712.9 | 440.5 | 1.62× faster |
| log | 1,024 elements | 6,321.2 | 3,898.8 | 1.62× faster |
| copysign | 1,024 elements | 1,251.8 | 769.0 | 1.63× faster |
| zeros | 3 elements | 172.7 | 105.9 | 1.63× faster |
| not equal | 1,024 elements | 525.3 | 320.4 | 1.64× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 2,314.0 | 1,407.0 | 1.64× faster |
| indices | 32 × 32 | 3,282.4 | 1,995.7 | 1.64× faster |
| Output reuse: abs | 512 × 3, float64 | 780.6 | 474.2 | 1.65× faster |
| copysign | 3 elements | 406.7 | 247.0 | 1.65× faster |
| operator.xor | 1,024 elements | 687.1 | 417.2 | 1.65× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 1,100.7 | 667.7 | 1.65× faster |
| Output reuse: exp | 8 × 3, float64 | 505.5 | 306.3 | 1.65× faster |
| Output reuse: log | 512 × 3, float64 | 8,799.8 | 5,326.9 | 1.65× faster |
| Output reuse: isfinite | 512 × 3, float64 | 716.3 | 433.6 | 1.65× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 5,575.0 | 3,367.0 | 1.66× faster |
| bitwise and | 1,024 elements | 692.2 | 417.9 | 1.66× faster |
| empty | 1,024 elements | 201.1 | 121.4 | 1.66× faster |
| integer negative | 1,024 elements, int64 | 563.3 | 339.8 | 1.66× faster |
| ndim | 1,024 elements | 181.2 | 109.0 | 1.66× faster |
| bitwise or | 1,024 elements | 692.2 | 416.1 | 1.66× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 3,452.5 | 2,072.5 | 1.67× faster |
| ndim | 3 elements | 181.0 | 108.4 | 1.67× faster |
| Output reuse: remainder | 8 × 3, float64 | 823.8 | 493.1 | 1.67× faster |
| Output reuse: expm1 | 8 × 3, float64 | 577.5 | 344.4 | 1.68× faster |
| Output reuse: clip | 512 × 3, float64 | 2,435.3 | 1,450.9 | 1.68× faster |
| greater | 1,024 elements | 534.5 | 318.3 | 1.68× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 17,116.0 | 10,191.0 | 1.68× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,316.0 | 782.5 | 1.68× faster |
| greater equal | 1,024 elements | 537.4 | 319.3 | 1.68× faster |
| var | 1,024 elements | 10,547.4 | 6,247.5 | 1.69× faster |
| in-place power | 1,024 elements | 785.5 | 465.0 | 1.69× faster |
| logical or | 1,024 elements | 1,594.0 | 942.3 | 1.69× faster |
| less | 1,024 elements | 533.5 | 314.9 | 1.69× faster |
| Arguments: take clip | 512 × 3, float64 | 2,442.2 | 1,438.3 | 1.70× faster |
| Array method: min | 1,024 elements | 690.7 | 406.5 | 1.70× faster |
| Array method: max | 1,024 elements | 683.4 | 402.0 | 1.70× faster |
| Arguments: round decimals | 8 × 3, float64 | 2,159.5 | 1,267.8 | 1.70× faster |
| atleast 2d | 3 elements | 468.5 | 275.0 | 1.70× faster |
| atleast 2d | 1,024 elements | 469.6 | 275.5 | 1.70× faster |
| random.rand | 1,024 elements | 6,231.2 | 3,646.4 | 1.71× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 721.7 | 421.6 | 1.71× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 970.0 | 564.5 | 1.72× faster |
| fromiter | 3 elements | 578.1 | 336.4 | 1.72× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 723.4 | 420.9 | 1.72× faster |
| fabs | 3 elements | 373.7 | 216.9 | 1.72× faster |
| Arguments: stack dtype | 512 × 3, float64 | 3,781.0 | 2,194.4 | 1.72× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 1,602.5 | 929.0 | 1.72× faster |
| signbit | 1,024 elements | 596.6 | 345.7 | 1.73× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,408.0 | 814.0 | 1.73× faster |
| add | 3 elements | 370.4 | 214.0 | 1.73× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,665.0 | 959.0 | 1.74× faster |
| subtract | 1,024 elements | 822.8 | 473.9 | 1.74× faster |
| integer subtract | 1,024 elements, int64 | 711.8 | 409.8 | 1.74× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 942.0 | 542.0 | 1.74× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 5,639.5 | 3,237.0 | 1.74× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,725.0 | 987.0 | 1.75× faster |
| Output reuse: signbit | 512 × 3, float64 | 593.7 | 339.2 | 1.75× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1,224.5 | 699.5 | 1.75× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,674.5 | 956.0 | 1.75× faster |
| nvarray | 1,024 elements | 294.3 | 167.7 | 1.75× faster |
| zeros | 1,024 elements | 325.9 | 185.6 | 1.76× faster |
| empty like | 1,024 elements | 313.8 | 178.7 | 1.76× faster |
| fmax | 3 elements | 447.6 | 254.7 | 1.76× faster |
| fmin | 3 elements | 444.5 | 252.2 | 1.76× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,862.2 | 1,056.4 | 1.76× faster |
| concatenate | 1,024 elements | 1,042.5 | 590.5 | 1.77× faster |
| size | 1,024 elements | 217.5 | 123.1 | 1.77× faster |
| size | 3 elements | 217.9 | 123.1 | 1.77× faster |
| Output reuse: right shift | 512 × 3, int64 | 1,226.9 | 692.9 | 1.77× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 1,695.0 | 955.5 | 1.77× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,465.5 | 824.5 | 1.78× faster |
| var | 3 elements | 8,641.6 | 4,859.9 | 1.78× faster |
| sinh | 3 elements | 456.6 | 256.6 | 1.78× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 5,082.0 | 2,854.0 | 1.78× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 399.0 | 224.0 | 1.78× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 16,838.5 | 9,447.5 | 1.78× faster |
| Arguments: empty like shape | 512 × 3, float64 | 438.6 | 245.4 | 1.79× faster |
| Arguments: fromiter count | 8 Python integers | 686.6 | 383.2 | 1.79× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,054.3 | 587.9 | 1.79× faster |
| exp | 1,024 elements | 6,233.8 | 3,465.3 | 1.80× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 4,175.0 | 2,318.0 | 1.80× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 440.2 | 244.3 | 1.80× faster |
| integer operator.negative | 1,024 elements, int64 | 579.6 | 321.2 | 1.80× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 3,749.5 | 2,076.5 | 1.81× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,465.5 | 809.5 | 1.81× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,740.0 | 2,618.0 | 1.81× faster |
| Array protocol: unpickle | 3 int64 elements | 2,872.0 | 1,585.6 | 1.81× faster |
| bincount | 3 elements | 353.8 | 194.8 | 1.82× faster |
| subtract | 3 elements | 369.3 | 203.1 | 1.82× faster |
| Output reuse: multiply | 512 × 3, float64 | 1,019.4 | 560.4 | 1.82× faster |
| multiply | 3 elements | 369.7 | 203.2 | 1.82× faster |
| log10 | 3 elements | 396.7 | 218.0 | 1.82× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,521.5 | 835.5 | 1.82× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 376.6 | 206.3 | 1.83× faster |
| array | 3 elements | 345.8 | 188.8 | 1.83× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,157.5 | 2,269.5 | 1.83× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 1,010.0 | 551.0 | 1.83× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,301.5 | 1,798.5 | 1.84× faster |
| Output reuse: add | 512 × 3, float64 | 1,034.8 | 563.7 | 1.84× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,479.0 | 805.5 | 1.84× faster |
| Arguments: bincount weights | 8 elements | 517.7 | 281.4 | 1.84× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 4,738.0 | 2,574.5 | 1.84× faster |
| expm1 | 3 elements | 390.3 | 211.7 | 1.84× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,240.5 | 2,298.0 | 1.85× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 5,218.5 | 2,824.0 | 1.85× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,671.5 | 2,525.5 | 1.85× faster |
| rint | 1,024 elements | 645.6 | 349.0 | 1.85× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 449.1 | 242.5 | 1.85× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,549.0 | 836.0 | 1.85× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,803.5 | 2,588.0 | 1.86× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,253.0 | 675.0 | 1.86× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,280.0 | 1,764.5 | 1.86× faster |
| where(condition): 2d | 8 × 2 | 678.0 | 364.7 | 1.86× faster |
| Array protocol: pickle | 1,024 int64 elements | 4,577.7 | 2,460.4 | 1.86× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,489.5 | 800.5 | 1.86× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 718.7 | 385.3 | 1.87× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 22,036.5 | 11,801.5 | 1.87× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 21,963.5 | 11,760.5 | 1.87× faster |
| Arguments: tobytes order | 512 × 3, float64 | 954.8 | 510.9 | 1.87× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 411.5 | 220.0 | 1.87× faster |
| Output reuse: subtract | 512 × 3, float64 | 1,042.3 | 557.2 | 1.87× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 721.8 | 385.3 | 1.87× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 3,840.5 | 2,047.5 | 1.88× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,184.0 | 630.5 | 1.88× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 4,290.5 | 2,280.5 | 1.88× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 4,046.0 | 2,145.5 | 1.89× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 2,248.0 | 1,192.0 | 1.89× faster |
| log | 3 elements | 388.4 | 205.8 | 1.89× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 17,459.5 | 9,251.0 | 1.89× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,859.5 | 2,565.0 | 1.89× faster |
| rint | 3 elements | 383.0 | 202.1 | 1.90× faster |
| Array method: copy | 3 elements | 246.5 | 129.7 | 1.90× faster |
| log1p | 3 elements | 394.3 | 207.2 | 1.90× faster |
| Output reuse: exp | 512 × 3, float64 | 9,563.6 | 5,025.2 | 1.90× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 978.6 | 514.1 | 1.90× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 426.0 | 223.5 | 1.91× faster |
| log2 | 3 elements | 389.1 | 203.8 | 1.91× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,505.5 | 788.0 | 1.91× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 21,306.5 | 11,148.5 | 1.91× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,837.5 | 961.0 | 1.91× faster |
| Array method: flatten | 3 elements | 254.0 | 132.8 | 1.91× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 20,791.5 | 10,854.0 | 1.92× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 21,943.0 | 11,454.0 | 1.92× faster |
| arcsin | 3 elements | 388.5 | 202.4 | 1.92× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,363.0 | 710.0 | 1.92× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 5,053.0 | 2,630.0 | 1.92× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 733.8 | 381.7 | 1.92× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 4,230.5 | 2,197.0 | 1.93× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,597.5 | 828.5 | 1.93× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,397.5 | 724.5 | 1.93× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,532.0 | 794.0 | 1.93× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,554.0 | 804.5 | 1.93× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 4,591.0 | 2,376.5 | 1.93× faster |
| arctan | 3 elements | 390.7 | 202.2 | 1.93× faster |
| Output reuse: concatenate | 8 × 3, float64 | 772.1 | 398.6 | 1.94× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 22,204.5 | 11,457.0 | 1.94× faster |
| signbit | 3 elements | 388.6 | 200.1 | 1.94× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 3,922.0 | 2,018.5 | 1.94× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 3,971.0 | 2,042.5 | 1.94× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 26,114.7 | 13,424.6 | 1.95× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 26,129.3 | 13,428.3 | 1.95× faster |
| vector norm: ord=2, axis=0 | 512 elements | 2,190.6 | 1,124.7 | 1.95× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,624.5 | 834.0 | 1.95× faster |
| sin out | 8 elements | 426.5 | 218.6 | 1.95× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 9,248.5 | 4,740.0 | 1.95× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,166.5 | 597.0 | 1.95× faster |
| squeeze | 1 × 16 × 64 | 287.5 | 146.8 | 1.96× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 9,457.0 | 4,825.0 | 1.96× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 6,880.5 | 3,510.0 | 1.96× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,149.5 | 1,605.5 | 1.96× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 21,865.5 | 11,137.0 | 1.96× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,566.0 | 797.5 | 1.96× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 1,189.1 | 605.5 | 1.96× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 22,503.0 | 11,439.0 | 1.97× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 26,779.3 | 13,607.0 | 1.97× faster |
| arctan2 | 3 elements | 400.8 | 203.6 | 1.97× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 5,137.5 | 2,606.0 | 1.97× faster |
| integer greater | 1,024 elements, int64 | 653.4 | 331.1 | 1.97× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 21,741.5 | 11,011.0 | 1.97× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 421.0 | 213.0 | 1.98× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,925.0 | 1,479.5 | 1.98× faster |
| logical or | 3 elements | 374.7 | 189.4 | 1.98× faster |
| integer greater equal | 1,024 elements, int64 | 656.7 | 331.9 | 1.98× faster |
| integer less equal | 1,024 elements, int64 | 655.1 | 331.0 | 1.98× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 21,171.0 | 10,687.5 | 1.98× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,518.5 | 766.5 | 1.98× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,573.5 | 793.0 | 1.98× faster |
| degrees | 3 elements | 326.3 | 164.4 | 1.98× faster |
| copy | 3 elements | 453.3 | 227.9 | 1.99× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 4,604.0 | 2,313.5 | 1.99× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 22,301.5 | 11,199.5 | 1.99× faster |
| Output reuse: greater equal | 512 × 3, float64 | 796.8 | 400.1 | 1.99× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,814.5 | 1,413.0 | 1.99× faster |
| cumprod | 1,024 elements | 5,170.9 | 2,594.7 | 1.99× faster |
| integer subtract | 3 elements, int64 | 382.3 | 191.8 | 1.99× faster |
| 3D vector addition | pre-existing rows | 398.7 | 200.0 | 1.99× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 2,315.5 | 1,161.5 | 1.99× faster |
| 2D vector addition | pre-existing rows | 398.7 | 199.9 | 1.99× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 1,033.5 | 518.0 | 2.00× faster |
| integer operator.subtract | 1,024 elements, int64 | 746.2 | 374.0 | 2.00× faster |
| abs | 1,024 elements | 595.0 | 298.2 | 2.00× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 22,582.0 | 11,308.0 | 2.00× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 4,006.0 | 2,006.0 | 2.00× faster |
| integer add | 3 elements, int64 | 380.6 | 190.5 | 2.00× faster |
| rad2deg | 3 elements | 326.7 | 163.5 | 2.00× faster |
| searchsorted | 1,024 elements | 14,003.1 | 7,004.0 | 2.00× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 6,806.5 | 3,403.5 | 2.00× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,965.0 | 1,481.0 | 2.00× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,136.5 | 2,066.0 | 2.00× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,178.0 | 2,086.5 | 2.00× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 27,900.6 | 13,927.2 | 2.00× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 4,789.0 | 2,389.5 | 2.00× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,061.0 | 2,523.5 | 2.01× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 22,051.0 | 10,990.0 | 2.01× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 6,783.0 | 3,380.0 | 2.01× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 421.0 | 209.5 | 2.01× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 1,389.2 | 691.3 | 2.01× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,250.5 | 2,612.5 | 2.01× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 4,690.5 | 2,333.5 | 2.01× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 511.4 | 254.4 | 2.01× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 526.6 | 261.8 | 2.01× faster |
| Output reuse: greater | 512 × 3, float64 | 800.9 | 398.0 | 2.01× faster |
| deg2rad | 3 elements | 325.9 | 161.7 | 2.02× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,243.5 | 2,105.0 | 2.02× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,188.5 | 1,580.5 | 2.02× faster |
| radians | 3 elements | 326.1 | 161.6 | 2.02× faster |
| integer operator.add | 1,024 elements, int64 | 742.6 | 367.8 | 2.02× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,131.0 | 2,541.0 | 2.02× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 413.0 | 204.5 | 2.02× faster |
| isnan | 3 elements | 389.5 | 192.8 | 2.02× faster |
| isfinite | 3 elements | 389.6 | 192.8 | 2.02× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 5,444.1 | 2,690.0 | 2.02× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,108.0 | 547.0 | 2.03× faster |
| arcsinh | 3 elements | 461.9 | 227.5 | 2.03× faster |
| exp | 3 elements | 408.1 | 200.8 | 2.03× faster |
| isinf | 3 elements | 393.2 | 193.4 | 2.03× faster |
| divide | 3 elements | 357.5 | 175.8 | 2.03× faster |
| logical xor | 3 elements | 396.2 | 194.8 | 2.03× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,158.5 | 2,044.0 | 2.03× faster |
| Output reuse: rint | 512 × 3, float64 | 769.7 | 378.0 | 2.04× faster |
| true divide | 3 elements | 358.0 | 175.7 | 2.04× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 3,306.0 | 1,622.0 | 2.04× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,343.0 | 2,620.5 | 2.04× faster |
| 2D vector subtraction | pre-existing rows | 395.5 | 193.8 | 2.04× faster |
| concatenate | 3 elements | 584.0 | 285.9 | 2.04× faster |
| 3D vector subtraction | pre-existing rows | 396.5 | 194.0 | 2.04× faster |
| 3D vector component-wise multiplication | pre-existing rows | 398.6 | 194.9 | 2.05× faster |
| 2D vector component-wise multiplication | pre-existing rows | 398.2 | 194.6 | 2.05× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,424.5 | 694.0 | 2.05× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,225.5 | 597.0 | 2.05× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,218.5 | 593.5 | 2.05× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,258.0 | 612.0 | 2.06× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 718.5 | 349.0 | 2.06× faster |
| integer less | 1,024 elements, int64 | 686.0 | 332.3 | 2.06× faster |
| absolute | 1,024 elements | 615.2 | 297.9 | 2.07× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 21,713.0 | 10,506.5 | 2.07× faster |
| Arguments: sort descending | 512 × 3, float64 | 11,825.7 | 5,719.7 | 2.07× faster |
| Output reuse: radians | 8 × 3, float64 | 401.1 | 193.9 | 2.07× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,426.5 | 689.0 | 2.07× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,258.0 | 607.5 | 2.07× faster |
| integer operator.greater | 1,024 elements, int64 | 678.6 | 327.7 | 2.07× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,986.5 | 1,440.5 | 2.07× faster |
| fmin.different | 3 elements | 404.7 | 195.2 | 2.07× faster |
| Output reuse: divide | 8 × 3, float64 | 625.8 | 301.8 | 2.07× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,451.5 | 1,664.5 | 2.07× faster |
| Output reuse: add | 8 × 3, float64 | 631.6 | 304.2 | 2.08× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,008.5 | 1,448.0 | 2.08× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,501.5 | 2,646.0 | 2.08× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,178.0 | 566.0 | 2.08× faster |
| integer operator.less | 1,024 elements, int64 | 685.7 | 329.0 | 2.08× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 1,764.5 | 846.0 | 2.09× faster |
| where(condition): 1d | 512 elements | 1,468.5 | 703.8 | 2.09× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,994.0 | 1,434.5 | 2.09× faster |
| right shift | 3 elements | 363.5 | 174.0 | 2.09× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 726.5 | 347.0 | 2.09× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 2,059.0 | 982.5 | 2.10× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 1,386.0 | 659.4 | 2.10× faster |
| interp.periodic | 1,024 elements | 38,415.3 | 18,257.8 | 2.10× faster |
| integer divmod | 3 elements, int64 | 999.3 | 474.2 | 2.11× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,144.5 | 1,490.0 | 2.11× faster |
| random.uniform | 1,024 elements | 7,774.9 | 3,683.5 | 2.11× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 3,365.0 | 1,592.0 | 2.11× faster |
| take | 1,024 elements | 2,346.8 | 1,109.8 | 2.11× faster |
| bitwise not | 1,024 elements | 553.1 | 261.0 | 2.12× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 5,115.5 | 2,413.5 | 2.12× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 740.0 | 349.0 | 2.12× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,284.0 | 1,546.5 | 2.12× faster |
| column stack | 1,024 elements | 2,847.7 | 1,339.4 | 2.13× faster |
| bitwise invert | 1,024 elements | 553.7 | 260.3 | 2.13× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,679.5 | 2,669.5 | 2.13× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,169.5 | 549.0 | 2.13× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,356.5 | 1,575.5 | 2.13× faster |
| operator.divmod | 3 elements | 1,016.3 | 477.0 | 2.13× faster |
| Array method: copy | 1,024 elements | 424.8 | 199.2 | 2.13× faster |
| integer equal | 1,024 elements, int64 | 589.6 | 276.3 | 2.13× faster |
| integer absolute | 1,024 elements, int64 | 633.9 | 296.2 | 2.14× faster |
| Array method: astype | 3 elements | 312.7 | 146.1 | 2.14× faster |
| left shift | 3 elements | 369.5 | 172.6 | 2.14× faster |
| integer operator.less equal | 1,024 elements, int64 | 710.7 | 331.5 | 2.14× faster |
| integer operator.greater equal | 1,024 elements, int64 | 705.6 | 329.1 | 2.14× faster |
| nonzero | 3 elements | 513.2 | 239.1 | 2.15× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 3,976.5 | 1,848.0 | 2.15× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,557.0 | 1,652.5 | 2.15× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,362.0 | 1,559.5 | 2.16× faster |
| power | 1,024 elements | 16,674.8 | 7,733.8 | 2.16× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 792.5 | 367.5 | 2.16× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 18,763.0 | 8,698.5 | 2.16× faster |
| integer add | 1,024 elements, int64 | 707.4 | 327.8 | 2.16× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 835.0 | 386.9 | 2.16× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 808.0 | 374.0 | 2.16× faster |
| integer multiply | 3 elements, int64 | 387.7 | 179.4 | 2.16× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,252.5 | 579.0 | 2.16× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,291.5 | 597.0 | 2.16× faster |
| integer remainder | 3 elements, int64 | 437.4 | 202.1 | 2.16× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 3,682.0 | 1,701.0 | 2.16× faster |
| pow | 1,024 elements | 16,709.4 | 7,719.0 | 2.16× faster |
| Arguments: take wrap | 512 × 3, float64 | 3,161.0 | 1,460.2 | 2.16× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,532.0 | 2,091.5 | 2.17× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 9,369.0 | 4,320.5 | 2.17× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,273.5 | 1,506.5 | 2.17× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,434.0 | 659.5 | 2.17× faster |
| integer floor divide | 3 elements, int64 | 408.4 | 187.8 | 2.17× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 1,112.5 | 511.0 | 2.18× faster |
| Array method: flatten | 1,024 elements | 442.7 | 203.3 | 2.18× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,155.5 | 529.5 | 2.18× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,258.5 | 575.5 | 2.19× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,729.5 | 2,618.5 | 2.19× faster |
| invert | 1,024 elements | 576.0 | 262.8 | 2.19× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,271.0 | 579.0 | 2.20× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,230.0 | 560.0 | 2.20× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 1,160.5 | 528.0 | 2.20× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 19,292.0 | 8,772.5 | 2.20× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,669.5 | 2,120.5 | 2.20× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,245.5 | 565.5 | 2.20× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,223.5 | 555.5 | 2.20× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 3,394.5 | 1,541.0 | 2.20× faster |
| Output reuse: subtract | 8 × 3, float64 | 644.9 | 292.6 | 2.20× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 650.5 | 295.0 | 2.21× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 9,361.0 | 4,241.0 | 2.21× faster |
| Output reuse: equal | 512 × 3, float64 | 784.7 | 355.3 | 2.21× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 18,505.5 | 8,374.0 | 2.21× faster |
| Arguments: astype dtype | 8 × 3, float64 | 349.4 | 158.0 | 2.21× faster |
| repeat | 1,024 elements | 2,809.5 | 1,269.9 | 2.21× faster |
| hypot | 3 elements | 376.2 | 169.9 | 2.21× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 50,177.0 | 22,651.0 | 2.22× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,839.0 | 1,732.5 | 2.22× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 18,353.0 | 8,282.5 | 2.22× faster |
| arcsinh | 1,024 elements | 17,244.6 | 7,778.4 | 2.22× faster |
| argmax | 1,024 elements | 1,133.4 | 511.1 | 2.22× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,249.5 | 1,464.5 | 2.22× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,630.5 | 2,080.5 | 2.23× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 18,231.0 | 8,188.0 | 2.23× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,231.5 | 553.0 | 2.23× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,309.0 | 587.5 | 2.23× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 5,190.5 | 2,324.5 | 2.23× faster |
| floor | 3 elements | 338.4 | 151.5 | 2.23× faster |
| Output reuse: not equal | 512 × 3, float64 | 799.3 | 357.8 | 2.23× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,340.5 | 599.0 | 2.24× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 1,145.0 | 511.5 | 2.24× faster |
| where | 1,024 elements | 1,715.2 | 766.0 | 2.24× faster |
| Output reuse: less equal | 512 × 3, float64 | 802.4 | 357.7 | 2.24× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,807.5 | 2,143.0 | 2.24× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,780.5 | 1,685.0 | 2.24× faster |
| integer not equal | 1,024 elements, int64 | 630.4 | 280.9 | 2.24× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,309.0 | 582.5 | 2.25× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 7,719.5 | 3,435.0 | 2.25× faster |
| copy | 1,024 elements | 658.7 | 292.9 | 2.25× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,727.5 | 2,099.0 | 2.25× faster |
| bitwise xor | 3 elements | 365.4 | 162.1 | 2.25× faster |
| Output reuse: less | 512 × 3, float64 | 805.3 | 357.2 | 2.25× faster |
| Array protocol: pickle | 3 int64 elements | 4,099.5 | 1,818.2 | 2.25× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 5,330.0 | 2,362.5 | 2.26× faster |
| unique: return counts | 512 elements | 12,251.5 | 5,426.5 | 2.26× faster |
| Arguments: interp period | 512 elements | 16,837.7 | 7,456.0 | 2.26× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 3,463.5 | 1,533.5 | 2.26× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,284.0 | 568.5 | 2.26× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 4,585.5 | 2,028.5 | 2.26× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 5,332.0 | 2,358.0 | 2.26× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 4,675.0 | 2,066.5 | 2.26× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 791.0 | 349.5 | 2.26× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,222.5 | 540.0 | 2.26× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 18,668.5 | 8,243.5 | 2.26× faster |
| ceil | 3 elements | 338.4 | 149.4 | 2.27× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 864.5 | 381.0 | 2.27× faster |
| squared distance | 1,024 elements | 1,475.3 | 650.1 | 2.27× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,804.5 | 795.0 | 2.27× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,030.0 | 1,334.0 | 2.27× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 7,785.5 | 3,426.5 | 2.27× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,647.0 | 724.5 | 2.27× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,402.0 | 616.5 | 2.27× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 51,318.0 | 22,559.0 | 2.27× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 3,911.8 | 1,719.3 | 2.28× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 870.5 | 382.5 | 2.28× faster |
| Arguments: argsort descending | 512 × 3, float64 | 12,659.6 | 5,552.5 | 2.28× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,935.5 | 2,164.5 | 2.28× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,365.5 | 598.5 | 2.28× faster |
| bitwise and | 3 elements | 368.7 | 161.5 | 2.28× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,289.0 | 564.0 | 2.29× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 16,975.0 | 7,426.0 | 2.29× faster |
| bitwise or | 3 elements | 367.8 | 160.9 | 2.29× faster |
| reshape | 1,024 elements | 657.7 | 287.3 | 2.29× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,197.0 | 522.5 | 2.29× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,397.0 | 1,482.5 | 2.29× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 872.5 | 380.5 | 2.29× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 5,462.5 | 2,382.0 | 2.29× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,327.0 | 578.5 | 2.29× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,330.0 | 1,451.0 | 2.29× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,770.5 | 1,207.0 | 2.30× faster |
| integer power | 3 elements, int64 | 387.3 | 168.6 | 2.30× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 4,445.0 | 1,933.5 | 2.30× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,341.5 | 583.0 | 2.30× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,320.0 | 573.5 | 2.30× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 4,556.0 | 1,978.5 | 2.30× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,313.0 | 570.0 | 2.30× faster |
| full | 1,024 elements | 974.5 | 423.0 | 2.30× faster |
| integer abs | 1,024 elements, int64 | 612.4 | 265.5 | 2.31× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 19,409.5 | 8,411.0 | 2.31× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,950.5 | 2,144.5 | 2.31× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 17,143.0 | 7,425.5 | 2.31× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 18,162.0 | 7,852.0 | 2.31× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,964.0 | 2,145.5 | 2.31× faster |
| integer operator.invert | 1,024 elements, int64 | 598.9 | 258.8 | 2.31× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,343.5 | 1,442.0 | 2.32× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,447.0 | 624.0 | 2.32× faster |
| tan | 3 elements | 340.9 | 147.0 | 2.32× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 822.5 | 354.5 | 2.32× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,824.5 | 1,215.0 | 2.32× faster |
| integer pow | 3 elements, int64 | 390.2 | 167.8 | 2.33× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 26,525.2 | 11,404.4 | 2.33× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 4,462.5 | 1,918.5 | 2.33× faster |
| vstack | 1,024 elements | 2,437.2 | 1,046.0 | 2.33× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 3,265.4 | 1,400.2 | 2.33× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 2,282.5 | 978.6 | 2.33× faster |
| minimum | 3 elements | 385.2 | 165.1 | 2.33× faster |
| Output reuse: logical not | 8 × 3, float64 | 400.1 | 171.4 | 2.33× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,199.5 | 513.5 | 2.34× faster |
| sqrt out | 8 elements | 371.5 | 159.0 | 2.34× faster |
| integer operator.multiply | 3 elements, int64 | 399.1 | 170.7 | 2.34× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,187.0 | 1,363.0 | 2.34× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,826.5 | 2,061.5 | 2.34× faster |
| logical and | 3 elements | 373.9 | 159.7 | 2.34× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 18,599.0 | 7,943.5 | 2.34× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 25,492.5 | 10,884.5 | 2.34× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,345.0 | 574.0 | 2.34× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,364.0 | 582.0 | 2.34× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 654.0 | 279.0 | 2.34× faster |
| all | 1,024 elements | 2,063.7 | 876.6 | 2.35× faster |
| arctan | 1,024 elements | 6,566.6 | 2,786.7 | 2.36× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 18,590.0 | 7,882.0 | 2.36× faster |
| Output reuse: multiply | 8 × 3, float64 | 688.7 | 292.0 | 2.36× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 17,180.5 | 7,280.5 | 2.36× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 1,856.0 | 785.5 | 2.36× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 17,213.5 | 7,274.5 | 2.37× faster |
| cos | 3 elements | 341.5 | 144.3 | 2.37× faster |
| integer operator.not equal | 1,024 elements, int64 | 635.1 | 268.2 | 2.37× faster |
| integer not equal | 3 elements, int64 | 374.0 | 157.8 | 2.37× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,207.0 | 509.0 | 2.37× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,441.0 | 1,449.5 | 2.37× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 19,788.5 | 8,334.0 | 2.37× faster |
| minimum | 1,024 elements | 709.8 | 298.8 | 2.38× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,173.0 | 1,755.0 | 2.38× faster |
| arccos | 3 elements | 336.8 | 141.6 | 2.38× faster |
| Output reuse: round | 8 × 3, float64 | 930.0 | 390.7 | 2.38× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 25,084.0 | 10,528.0 | 2.38× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 17,852.5 | 7,492.5 | 2.38× faster |
| integer power | 1,024 elements, int64 | 2,480.3 | 1,040.7 | 2.38× faster |
| integer operator.subtract | 3 elements, int64 | 394.6 | 165.5 | 2.38× faster |
| maximum | 3 elements | 393.9 | 165.2 | 2.38× faster |
| sin | 3 elements | 345.3 | 144.8 | 2.38× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 18,720.0 | 7,849.5 | 2.38× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,917.5 | 1,222.5 | 2.39× faster |
| 3D vector component-wise division | pre-existing rows | 385.8 | 161.6 | 2.39× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,383.5 | 579.5 | 2.39× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,465.0 | 613.0 | 2.39× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,424.5 | 596.0 | 2.39× faster |
| result type | 1,024 elements | 183.6 | 76.8 | 2.39× faster |
| 2D vector component-wise division | pre-existing rows | 385.4 | 161.1 | 2.39× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 12,544.0 | 5,236.5 | 2.40× faster |
| integer operator.power | 1,024 elements, int64 | 2,408.3 | 1,004.7 | 2.40× faster |
| integer operator.remainder | 3 elements, int64 | 410.5 | 171.0 | 2.40× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 671.0 | 279.5 | 2.40× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 910.7 | 379.1 | 2.40× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 26,587.5 | 11,064.0 | 2.40× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 4,210.0 | 1,751.5 | 2.40× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 585.6 | 243.6 | 2.40× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,369.5 | 569.5 | 2.40× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,357.5 | 564.5 | 2.40× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 4,917.0 | 2,043.0 | 2.41× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 852.0 | 354.0 | 2.41× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 874.0 | 363.0 | 2.41× faster |
| transpose | 16 × 64 | 360.9 | 149.8 | 2.41× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,330.0 | 552.0 | 2.41× faster |
| Arguments: stack dtype | 8 × 3, float64 | 2,116.1 | 878.1 | 2.41× faster |
| maximum | 1,024 elements | 704.5 | 292.3 | 2.41× faster |
| in-place right shift | 1,024 elements | 1,283.0 | 532.0 | 2.41× faster |
| Array method: sum | 1,024 elements | 807.6 | 334.8 | 2.41× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 19,387.0 | 8,037.0 | 2.41× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 4,758.0 | 1,970.5 | 2.41× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 893.5 | 370.0 | 2.41× faster |
| Output reuse: sign | 8 × 3, float64 | 405.7 | 168.0 | 2.41× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,869.5 | 2,015.5 | 2.42× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 3,956.0 | 1,635.5 | 2.42× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,350.0 | 558.0 | 2.42× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 2,405.2 | 993.7 | 2.42× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,884.0 | 2,017.0 | 2.42× faster |
| array equiv | 3 elements | 1,511.9 | 624.3 | 2.42× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 17,850.0 | 7,356.0 | 2.43× faster |
| isscalar | 1,024 elements | 670.3 | 275.9 | 2.43× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,326.0 | 545.5 | 2.43× faster |
| Output reuse: left shift | 512 × 3, int64 | 1,111.0 | 456.6 | 2.43× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,323.5 | 543.0 | 2.44× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,225.5 | 502.5 | 2.44× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,939.5 | 1,205.0 | 2.44× faster |
| integer pow | 1,024 elements, int64 | 2,493.2 | 1,021.4 | 2.44× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 19,342.5 | 7,921.5 | 2.44× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 3,949.5 | 1,615.0 | 2.45× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 1,680.5 | 687.0 | 2.45× faster |
| isscalar | 3 elements | 674.0 | 275.5 | 2.45× faster |
| shape | 1,024 elements | 205.1 | 83.7 | 2.45× faster |
| integer less equal | 3 elements, int64 | 368.5 | 150.3 | 2.45× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,420.0 | 578.5 | 2.45× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 864.5 | 352.0 | 2.46× faster |
| not equal | 3 elements | 377.3 | 153.4 | 2.46× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 841.5 | 342.0 | 2.46× faster |
| shape | 3 elements | 205.0 | 83.3 | 2.46× faster |
| logical not | 3 elements | 335.8 | 136.4 | 2.46× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,820.3 | 739.3 | 2.46× faster |
| Output reuse: rint | 8 × 3, float64 | 375.4 | 152.3 | 2.46× faster |
| logical and | 1,024 elements | 1,589.9 | 644.7 | 2.47× faster |
| Output reuse: vecdot | 8 × 3, float64 | 938.9 | 380.5 | 2.47× faster |
| result type | 3 elements | 183.6 | 74.4 | 2.47× faster |
| integer less | 3 elements, int64 | 388.7 | 157.5 | 2.47× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 18,110.5 | 7,327.5 | 2.47× faster |
| divmod | 3 elements | 954.8 | 386.1 | 2.47× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,339.5 | 541.0 | 2.48× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 24,374.0 | 9,840.5 | 2.48× faster |
| bitwise not | 3 elements | 329.4 | 132.9 | 2.48× faster |
| operator.right shift | 3 elements | 398.8 | 160.9 | 2.48× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,344.4 | 542.3 | 2.48× faster |
| count nonzero | 3 elements | 270.5 | 109.1 | 2.48× faster |
| bitwise invert | 3 elements | 329.6 | 132.8 | 2.48× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,452.0 | 585.0 | 2.48× faster |
| invert | 3 elements | 329.4 | 132.7 | 2.48× faster |
| integer greater equal | 3 elements, int64 | 369.9 | 148.8 | 2.49× faster |
| integer greater | 3 elements, int64 | 370.5 | 148.9 | 2.49× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 3,697.0 | 1,485.5 | 2.49× faster |
| equal | 3 elements | 379.9 | 152.5 | 2.49× faster |
| full like | 1,024 elements | 1,166.3 | 468.0 | 2.49× faster |
| transpose | 1 × 3 | 374.2 | 150.1 | 2.49× faster |
| greater equal | 3 elements | 378.4 | 151.7 | 2.49× faster |
| Output reuse: floor | 8 × 3, float64 | 386.9 | 155.1 | 2.49× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,819.5 | 1,129.5 | 2.50× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 4,159.0 | 1,664.0 | 2.50× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 757.5 | 303.0 | 2.50× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 1,212.0 | 484.5 | 2.50× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,142.5 | 456.5 | 2.50× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 25,861.5 | 10,332.0 | 2.50× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 3,194.5 | 1,275.5 | 2.50× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 26,293.5 | 10,491.0 | 2.51× faster |
| less equal | 3 elements | 377.5 | 150.6 | 2.51× faster |
| log1p | 1,024 elements | 8,564.6 | 3,415.8 | 2.51× faster |
| Output reuse: ceil | 8 × 3, float64 | 388.7 | 155.0 | 2.51× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 751.5 | 299.5 | 2.51× faster |
| greater | 3 elements | 379.7 | 151.3 | 2.51× faster |
| arcsin | 1,024 elements | 6,348.4 | 2,529.1 | 2.51× faster |
| operator.left shift | 3 elements | 405.9 | 161.7 | 2.51× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,852.0 | 737.5 | 2.51× faster |
| in-place mod | 3 elements | 881.5 | 351.0 | 2.51× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,903.5 | 1,156.0 | 2.51× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 1,359.0 | 541.0 | 2.51× faster |
| unravel index | 3 elements | 807.2 | 321.3 | 2.51× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 26,322.5 | 10,474.0 | 2.51× faster |
| Output reuse: sqrt | 8 × 3, float64 | 377.2 | 150.0 | 2.51× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,230.0 | 1,681.0 | 2.52× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 5,053.5 | 2,006.0 | 2.52× faster |
| positive | 3 elements | 334.5 | 132.7 | 2.52× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,905.5 | 1,152.5 | 2.52× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,054.5 | 1,606.0 | 2.52× faster |
| less | 3 elements | 379.7 | 150.2 | 2.53× faster |
| integer operator.absolute | 1,024 elements, int64 | 657.0 | 259.8 | 2.53× faster |
| Output reuse: invert | 8 × 3, int64 | 375.6 | 148.2 | 2.53× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,355.5 | 534.5 | 2.54× faster |
| integer operator.power | 3 elements, int64 | 391.8 | 154.0 | 2.54× faster |
| integer absolute | 3 elements, int64 | 333.7 | 131.1 | 2.55× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,502.1 | 590.0 | 2.55× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,352.0 | 1,709.0 | 2.55× faster |
| interp.unordered | 3 elements | 794.3 | 311.9 | 2.55× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,143.5 | 449.0 | 2.55× faster |
| sort | 3 elements, non-monotonic | 797.8 | 313.2 | 2.55× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 8,449.0 | 3,315.5 | 2.55× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 675.5 | 264.5 | 2.55× faster |
| reshape | 3 elements | 644.4 | 251.9 | 2.56× faster |
| matmul | 1,024 elements | 857.5 | 335.1 | 2.56× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 4,327.5 | 1,691.0 | 2.56× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,350.5 | 2,087.5 | 2.56× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 25,541.5 | 9,962.0 | 2.56× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 18,907.5 | 7,371.5 | 2.56× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 1,381.5 | 538.5 | 2.57× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,083.0 | 422.0 | 2.57× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,646.5 | 2,197.5 | 2.57× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 24,183.5 | 9,411.0 | 2.57× faster |
| integer abs | 3 elements, int64 | 339.5 | 132.1 | 2.57× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,153.5 | 448.5 | 2.57× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 770.0 | 299.0 | 2.58× faster |
| integer positive | 3 elements, int64 | 342.4 | 132.9 | 2.58× faster |
| Output reuse: fabs | 8 × 3, float64 | 400.6 | 155.4 | 2.58× faster |
| sign | 3 elements | 341.3 | 132.3 | 2.58× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,433.0 | 2,105.0 | 2.58× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 8,415.0 | 3,258.0 | 2.58× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 655.0 | 253.5 | 2.58× faster |
| integer equal | 3 elements, int64 | 385.6 | 149.2 | 2.58× faster |
| integer minimum | 3 elements, int64 | 374.7 | 144.8 | 2.59× faster |
| operator.floordiv | 3 elements | 438.7 | 169.5 | 2.59× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 18,077.5 | 6,980.0 | 2.59× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 21,107.5 | 8,145.5 | 2.59× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 12,912.5 | 4,980.0 | 2.59× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 4,380.5 | 1,689.0 | 2.59× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,530.5 | 590.0 | 2.59× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 4,375.5 | 1,686.5 | 2.59× faster |
| integer maximum | 3 elements, int64 | 376.0 | 144.7 | 2.60× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,047.0 | 1,556.5 | 2.60× faster |
| Output reuse: signbit | 8 × 3, float64 | 383.9 | 147.6 | 2.60× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 5,518.5 | 2,121.0 | 2.60× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,879.0 | 1,105.0 | 2.61× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 5,227.5 | 2,004.5 | 2.61× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 25,353.0 | 9,715.0 | 2.61× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,134.5 | 434.5 | 2.61× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,136.0 | 435.0 | 2.61× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 1,114.0 | 426.5 | 2.61× faster |
| integer operator.bitwise or | 3 elements, int64 | 400.2 | 153.2 | 2.61× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,460.0 | 2,088.5 | 2.61× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,166.0 | 446.0 | 2.61× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 23,863.5 | 9,127.0 | 2.61× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,152.0 | 440.5 | 2.62× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,649.5 | 2,159.0 | 2.62× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,463.0 | 2,084.5 | 2.62× faster |
| interp | 3 elements | 793.0 | 302.2 | 2.62× faster |
| array equiv | 1,024 elements | 2,062.8 | 785.9 | 2.62× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,470.0 | 559.5 | 2.63× faster |
| Arguments: tobytes order | 8 × 3, float64 | 396.3 | 150.8 | 2.63× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,485.1 | 565.1 | 2.63× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,134.0 | 1,192.5 | 2.63× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,265.5 | 481.5 | 2.63× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 664.0 | 252.5 | 2.63× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,440.5 | 2,068.5 | 2.63× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,405.5 | 2,054.5 | 2.63× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 2,033.0 | 772.5 | 2.63× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,159.5 | 440.5 | 2.63× faster |
| integer operator.bitwise and | 3 elements, int64 | 402.0 | 152.7 | 2.63× faster |
| Output reuse: isnan | 8 × 3, float64 | 394.1 | 149.6 | 2.63× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 23,456.5 | 8,886.0 | 2.64× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,386.5 | 525.0 | 2.64× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,506.5 | 2,084.5 | 2.64× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 24,897.5 | 9,421.0 | 2.64× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,515.0 | 573.0 | 2.64× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 24,904.0 | 9,418.0 | 2.64× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 5,600.0 | 2,116.5 | 2.65× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 22,566.5 | 8,519.5 | 2.65× faster |
| log2 | 1,024 elements | 7,701.4 | 2,906.5 | 2.65× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 5,571.0 | 2,102.0 | 2.65× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,308.0 | 493.5 | 2.65× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,177.0 | 444.0 | 2.65× faster |
| integer negative | 3 elements, int64 | 360.3 | 135.8 | 2.65× faster |
| integer operator.add | 3 elements, int64 | 450.0 | 169.5 | 2.65× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 1,170.5 | 440.5 | 2.66× faster |
| 2D vector unary plus | pre-existing rows | 353.7 | 133.0 | 2.66× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 5,626.0 | 2,112.5 | 2.66× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,078.5 | 1,530.0 | 2.67× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 24,218.5 | 9,081.0 | 2.67× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,442.5 | 540.5 | 2.67× faster |
| operator.xor | 3 elements | 422.7 | 158.3 | 2.67× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 400.3 | 149.9 | 2.67× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,565.0 | 586.0 | 2.67× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,563.5 | 585.0 | 2.67× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,462.0 | 2,043.5 | 2.67× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,475.0 | 2,048.0 | 2.67× faster |
| squeeze | 1 × 3 | 288.5 | 107.8 | 2.68× faster |
| frombuffer.offset | 1,024 elements | 501.9 | 187.3 | 2.68× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,405.5 | 524.5 | 2.68× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 7,905.5 | 2,948.5 | 2.68× faster |
| Output reuse: arctan | 512 × 3, float64 | 9,581.5 | 3,567.9 | 2.69× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,259.5 | 469.0 | 2.69× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 1,159.0 | 431.5 | 2.69× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,363.5 | 507.5 | 2.69× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,292.0 | 1,223.0 | 2.69× faster |
| diag | 32 elements | 1,294.8 | 480.6 | 2.69× faster |
| round.decimals | 3 elements | 2,373.5 | 880.9 | 2.69× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,166.5 | 1,173.5 | 2.70× faster |
| Arguments: unique equal nan | 512 elements | 11,122.0 | 4,120.3 | 2.70× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,455.5 | 539.0 | 2.70× faster |
| integer operator.less equal | 3 elements, int64 | 398.2 | 147.4 | 2.70× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,292.0 | 1,218.0 | 2.70× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,492.0 | 551.5 | 2.71× faster |
| vstack | 3 elements | 1,801.0 | 665.4 | 2.71× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,403.0 | 1,256.0 | 2.71× faster |
| Output reuse: hypot | 8 × 3, float64 | 833.0 | 306.8 | 2.72× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 18,579.5 | 6,841.5 | 2.72× faster |
| integer operator.greater | 3 elements, int64 | 400.3 | 147.4 | 2.72× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,397.5 | 514.5 | 2.72× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,508.0 | 555.0 | 2.72× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 3,091.0 | 1,137.5 | 2.72× faster |
| Output reuse: isfinite | 8 × 3, float64 | 401.6 | 147.7 | 2.72× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,363.5 | 501.0 | 2.72× faster |
| frombuffer.offset | 3 elements | 484.5 | 177.9 | 2.72× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,430.0 | 525.0 | 2.72× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,368.5 | 502.0 | 2.73× faster |
| column stack | 3 elements | 1,632.7 | 598.9 | 2.73× faster |
| integer divide | 3 elements, int64 | 811.9 | 297.7 | 2.73× faster |
| Output reuse: isinf | 8 × 3, float64 | 394.0 | 144.4 | 2.73× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,013.5 | 1,470.5 | 2.73× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 5,195.7 | 1,901.9 | 2.73× faster |
| integer operator.equal | 3 elements, int64 | 404.6 | 147.9 | 2.74× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,494.0 | 546.0 | 2.74× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 2,030.0 | 741.5 | 2.74× faster |
| integer operator.less | 3 elements, int64 | 407.3 | 148.7 | 2.74× faster |
| integer operator.invert | 3 elements, int64 | 353.7 | 129.1 | 2.74× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 18,366.5 | 6,696.0 | 2.74× faster |
| in-place floor divide | 3 elements | 916.5 | 334.0 | 2.74× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 24,323.5 | 8,862.5 | 2.74× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,499.1 | 545.7 | 2.75× faster |
| linspace: dtype=bool | 512 samples | 6,125.0 | 2,226.8 | 2.75× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,363.0 | 495.5 | 2.75× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 19,176.5 | 6,967.0 | 2.75× faster |
| integer operator.greater equal | 3 elements, int64 | 406.7 | 147.4 | 2.76× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,325.5 | 2,292.0 | 2.76× faster |
| flatnonzero | 3 elements | 893.2 | 323.6 | 2.76× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,362.5 | 1,579.5 | 2.76× faster |
| sqrt | 3 elements | 326.8 | 118.3 | 2.76× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,289.5 | 466.5 | 2.76× faster |
| dot | 1,024 elements | 664.0 | 240.1 | 2.77× faster |
| arccos | 1,024 elements | 6,355.7 | 2,297.6 | 2.77× faster |
| Output reuse: log2 | 512 × 3, float64 | 11,335.3 | 4,096.7 | 2.77× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,180.0 | 1,149.0 | 2.77× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,489.6 | 537.9 | 2.77× faster |
| linspace: dtype=float64 | 512 samples | 5,523.2 | 1,990.4 | 2.77× faster |
| 2D vector absolute value | pre-existing rows | 342.1 | 123.2 | 2.78× faster |
| broadcast arrays | 1,024 elements | 1,054.1 | 379.6 | 2.78× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 18,300.5 | 6,588.0 | 2.78× faster |
| array equal | 1,024 elements | 1,684.3 | 606.1 | 2.78× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,377.0 | 1,574.5 | 2.78× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,251.5 | 450.0 | 2.78× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,441.5 | 518.0 | 2.78× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 18,990.0 | 6,816.5 | 2.79× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 1,170.5 | 419.0 | 2.79× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,144.0 | 409.5 | 2.79× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,369.0 | 490.0 | 2.79× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,364.5 | 1,204.0 | 2.79× faster |
| Output reuse: log1p | 512 × 3, float64 | 13,512.7 | 4,832.5 | 2.80× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,506.5 | 538.5 | 2.80× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,162.5 | 415.5 | 2.80× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,417.5 | 506.5 | 2.80× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,456.5 | 520.0 | 2.80× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,496.0 | 2,319.0 | 2.80× faster |
| variable-count repeat | 512 elements, int64, contiguous | 14,808.5 | 5,283.5 | 2.80× faster |
| Output reuse: arcsin | 512 × 3, float64 | 9,692.9 | 3,456.1 | 2.80× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,523.5 | 543.0 | 2.81× faster |
| absolute | 3 elements | 342.5 | 122.0 | 2.81× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,356.0 | 483.0 | 2.81× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,477.0 | 526.0 | 2.81× faster |
| linspace: dtype=int64 | 512 samples | 6,839.6 | 2,435.1 | 2.81× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,431.0 | 2,289.5 | 2.81× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,135.0 | 404.0 | 2.81× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,521.0 | 2,316.5 | 2.82× faster |
| 3D vector absolute value | pre-existing rows | 342.9 | 121.8 | 2.82× faster |
| eye | 2 × 2 | 1,003.5 | 356.3 | 2.82× faster |
| abs | 3 elements | 342.5 | 121.6 | 2.82× faster |
| left shift | 1,024 elements | 693.4 | 245.9 | 2.82× faster |
| negative | 3 elements | 343.5 | 121.7 | 2.82× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 762.5 | 270.0 | 2.82× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 23,706.0 | 8,390.0 | 2.83× faster |
| Output reuse: arccos | 512 × 3, float64 | 9,571.5 | 3,387.3 | 2.83× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 712.5 | 252.0 | 2.83× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,370.0 | 1,543.5 | 2.83× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,490.0 | 526.0 | 2.83× faster |
| integer operator.not equal | 3 elements, int64 | 407.2 | 143.7 | 2.83× faster |
| arange | 3 elements | 372.5 | 131.4 | 2.83× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,613.0 | 1,625.0 | 2.84× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,483.0 | 1,578.0 | 2.84× faster |
| Arguments: stack axis | 8 × 3, float64 | 2,237.0 | 786.7 | 2.84× faster |
| right shift | 1,024 elements | 803.3 | 282.5 | 2.84× faster |
| integer true divide | 3 elements, int64 | 845.7 | 297.1 | 2.85× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,435.0 | 504.0 | 2.85× faster |
| 3D vector unary plus | pre-existing rows | 354.2 | 124.3 | 2.85× faster |
| Arguments: take wrap | 8 × 3, float64 | 989.1 | 346.2 | 2.86× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,382.0 | 483.5 | 2.86× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,448.0 | 506.5 | 2.86× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 4,471.0 | 1,563.5 | 2.86× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,278.5 | 447.0 | 2.86× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 725.5 | 253.5 | 2.86× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,275.5 | 445.5 | 2.86× faster |
| random.randint | 1,024 elements | 11,657.6 | 4,070.8 | 2.86× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,309.0 | 457.0 | 2.86× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,341.5 | 467.5 | 2.87× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,807.5 | 1,325.0 | 2.87× faster |
| Arguments: diff order axis | 512 × 3, float64 | 9,354.8 | 3,255.1 | 2.87× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 1,443.5 | 502.0 | 2.88× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,510.0 | 1,568.0 | 2.88× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,321.0 | 458.0 | 2.88× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,629.5 | 1,604.5 | 2.89× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 17,863.0 | 6,190.5 | 2.89× faster |
| around.decimals | 3 elements | 2,528.4 | 876.2 | 2.89× faster |
| integer operator.positive | 3 elements, int64 | 358.4 | 124.2 | 2.89× faster |
| variable-count repeat | 512 elements, int64, reversed | 15,689.5 | 5,435.0 | 2.89× faster |
| Arguments: reshape copy | 8 × 3, float64 | 1,045.3 | 362.0 | 2.89× faster |
| fliplr | 1,024 elements | 349.7 | 121.1 | 2.89× faster |
| integer positive | 1,024 elements, int64 | 579.8 | 200.3 | 2.89× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 4,275.5 | 1,477.0 | 2.89× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 12,954.0 | 4,473.0 | 2.90× faster |
| arange | 1,024 elements | 681.9 | 235.4 | 2.90× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,407.0 | 2,210.5 | 2.90× faster |
| Arguments: take clip | 8 × 3, float64 | 981.9 | 338.6 | 2.90× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,453.0 | 501.0 | 2.90× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,463.5 | 504.0 | 2.90× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,413.0 | 1,175.0 | 2.90× faster |
| integer operator.absolute | 3 elements, int64 | 353.8 | 121.8 | 2.90× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 1,211.5 | 417.0 | 2.91× faster |
| Arguments: index range | 512 × 3, float64 | 26,825.6 | 9,231.4 | 2.91× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 758.5 | 261.0 | 2.91× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,311.0 | 451.0 | 2.91× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 18,111.0 | 6,224.5 | 2.91× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,391.0 | 478.0 | 2.91× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,350.0 | 463.5 | 2.91× faster |
| diag | 3 elements | 1,112.7 | 381.9 | 2.91× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 4,659.5 | 1,597.5 | 2.92× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,568.0 | 2,251.0 | 2.92× faster |
| Output reuse: sign | 512 × 3, float64 | 1,758.0 | 602.5 | 2.92× faster |
| diff | 1,024 elements | 2,397.6 | 821.5 | 2.92× faster |
| variable-count repeat | 512 elements, float64, reversed | 15,418.0 | 5,273.5 | 2.92× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 1,182.5 | 404.0 | 2.93× faster |
| Output reuse: clip | 8 × 3, float64 | 1,812.9 | 618.4 | 2.93× faster |
| ptp | 1,024 elements | 2,547.6 | 869.0 | 2.93× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,325.0 | 451.5 | 2.93× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,575.0 | 1,558.5 | 2.94× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,181.5 | 402.0 | 2.94× faster |
| ones | 1,024 elements | 1,128.9 | 383.5 | 2.94× faster |
| broadcast arrays | 3 elements | 1,048.1 | 355.8 | 2.95× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 776.5 | 263.5 | 2.95× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 4,642.0 | 1,574.5 | 2.95× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,149.0 | 1,068.0 | 2.95× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,302.0 | 441.5 | 2.95× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,906.0 | 1,324.5 | 2.95× faster |
| integer divmod | 1,024 elements, int64 | 10,165.6 | 3,445.7 | 2.95× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,413.0 | 478.5 | 2.95× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,530.0 | 1,193.0 | 2.96× faster |
| expm1 | 1,024 elements | 7,464.1 | 2,521.3 | 2.96× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,496.0 | 1,518.5 | 2.96× faster |
| linspace: retstep=True | 512 samples | 5,074.2 | 1,713.5 | 2.96× faster |
| in-place power | 3 elements | 460.5 | 155.5 | 2.96× faster |
| variable-count repeat | 512 elements, float64, contiguous | 14,765.5 | 4,985.5 | 2.96× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,367.5 | 461.0 | 2.97× faster |
| tan | 1,024 elements | 8,103.2 | 2,731.5 | 2.97× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,362.5 | 1,470.5 | 2.97× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,394.5 | 470.0 | 2.97× faster |
| random.rand | 3 elements | 525.5 | 177.1 | 2.97× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,595.5 | 1,548.5 | 2.97× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,302.5 | 1,449.0 | 2.97× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,343.5 | 452.0 | 2.97× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 3,844.0 | 1,292.0 | 2.98× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,413.0 | 474.0 | 2.98× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 8,374.0 | 2,808.5 | 2.98× faster |
| inner | 1,024 elements | 875.2 | 293.3 | 2.98× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,345.0 | 450.0 | 2.99× faster |
| trace | 32 × 32 | 1,021.4 | 341.0 | 3.00× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 645.6 | 215.1 | 3.00× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,067.5 | 1,686.5 | 3.00× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,314.0 | 437.0 | 3.01× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,349.0 | 448.5 | 3.01× faster |
| Array protocol: reversed | 1,024 int64 elements | 26,426.0 | 8,780.1 | 3.01× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 2,206.7 | 732.8 | 3.01× faster |
| argmin | 1,024 elements | 1,142.9 | 378.9 | 3.02× faster |
| operator.divmod | 1,024 elements | 10,212.2 | 3,384.0 | 3.02× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,126.5 | 1,697.0 | 3.02× faster |
| nanmax | 1,024 elements, finite/NaN | 2,810.2 | 930.0 | 3.02× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,403.5 | 464.0 | 3.02× faster |
| integer floor divide | 1,024 elements, int64 | 8,362.7 | 2,762.5 | 3.03× faster |
| operator.right shift | 1,024 elements | 841.3 | 277.4 | 3.03× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 13,485.9 | 4,435.6 | 3.04× faster |
| operator.floordiv | 1,024 elements | 8,372.2 | 2,752.5 | 3.04× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,379.0 | 1,439.5 | 3.04× faster |
| integer operator.true divide | 3 elements, int64 | 845.5 | 277.8 | 3.04× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,411.5 | 463.0 | 3.05× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,751.0 | 1,229.0 | 3.05× faster |
| stack | 1,024 elements | 2,543.7 | 832.0 | 3.06× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 2,030.8 | 664.0 | 3.06× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 4,004.5 | 1,308.0 | 3.06× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,646.0 | 1,517.0 | 3.06× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,902.5 | 1,274.0 | 3.06× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,007.0 | 1,308.0 | 3.06× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,893.7 | 617.9 | 3.06× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,394.0 | 454.5 | 3.07× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,459.0 | 475.5 | 3.07× faster |
| bool | scalar 1,024 | 255.6 | 83.3 | 3.07× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,766.5 | 1,553.0 | 3.07× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 366.8 | 119.4 | 3.07× faster |
| Arguments: clip bounds | 512 × 3, float64 | 2,476.4 | 806.1 | 3.07× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,879.5 | 1,261.5 | 3.08× faster |
| integer operator.negative | 3 elements, int64 | 392.6 | 127.4 | 3.08× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,364.5 | 442.0 | 3.09× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,077.5 | 1,319.0 | 3.09× faster |
| fliplr | 3 elements | 373.4 | 120.7 | 3.09× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 4,760.5 | 1,538.0 | 3.10× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,659.0 | 1,504.5 | 3.10× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 8,259.0 | 2,667.0 | 3.10× faster |
| ones like | 1,024 elements | 1,396.3 | 450.3 | 3.10× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 21,687.0 | 6,992.0 | 3.10× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,166.5 | 376.0 | 3.10× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 21,711.0 | 6,991.0 | 3.11× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,254.0 | 1,046.0 | 3.11× faster |
| ix  | 1,024 elements | 1,881.6 | 604.7 | 3.11× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,532.5 | 1,456.0 | 3.11× faster |
| Output reuse: argmax | 8 × 3, float64 | 894.5 | 287.3 | 3.11× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,454.5 | 467.0 | 3.11× faster |
| trace | 1 × 3 | 1,022.7 | 328.3 | 3.12× faster |
| isneginf | 1,024 elements | 1,854.6 | 595.0 | 3.12× faster |
| log10 | 1,024 elements | 9,565.5 | 3,068.3 | 3.12× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 651.3 | 208.9 | 3.12× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 2,170.8 | 695.6 | 3.12× faster |
| Arguments: searchsorted right | 512 elements | 964.4 | 308.9 | 3.12× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,327.5 | 425.0 | 3.12× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 644.6 | 206.3 | 3.12× faster |
| Output reuse: fmax | 8 × 3, float64 | 653.6 | 209.1 | 3.13× faster |
| Output reuse: fmin | 8 × 3, float64 | 654.1 | 208.6 | 3.14× faster |
| squared length | 1,024 elements | 735.1 | 234.1 | 3.14× faster |
| nanmin | 1,024 elements, finite/NaN | 2,887.4 | 918.8 | 3.14× faster |
| 2D vector negation | pre-existing rows | 363.1 | 115.5 | 3.14× faster |
| Output reuse: floor divide | 512 × 3, float64 | 13,979.2 | 4,439.5 | 3.15× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 3,983.0 | 1,262.0 | 3.16× faster |
| moveaxis | 16 × 64 | 2,083.1 | 659.6 | 3.16× faster |
| Array method: prod | 1,024 elements | 1,776.9 | 562.4 | 3.16× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 4,089.5 | 1,291.5 | 3.17× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 22,314.5 | 7,047.0 | 3.17× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,165.5 | 368.0 | 3.17× faster |
| 3D vector negation | pre-existing rows | 363.3 | 114.7 | 3.17× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,404.0 | 443.0 | 3.17× faster |
| vecdot | 1,024 elements | 861.1 | 271.5 | 3.17× faster |
| in-place left shift | 1,024 elements | 1,110.5 | 349.5 | 3.18× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 2,882.5 | 906.4 | 3.18× faster |
| in-place bitwise and | 1,024 elements | 1,119.5 | 352.0 | 3.18× faster |
| Array method: any | 3 elements | 1,136.6 | 356.6 | 3.19× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,401.0 | 439.5 | 3.19× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 4,014.5 | 1,259.0 | 3.19× faster |
| operator.left shift | 1,024 elements | 739.8 | 231.9 | 3.19× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,095.5 | 1,283.0 | 3.19× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,619.0 | 1,444.0 | 3.20× faster |
| Output reuse: copysign | 8 × 3, float64 | 630.7 | 197.0 | 3.20× faster |
| array equal | 3 elements | 1,312.4 | 409.8 | 3.20× faster |
| Output reuse: maximum | 512 × 3, float64 | 1,385.5 | 432.3 | 3.20× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,662.5 | 1,453.5 | 3.21× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 3,626.5 | 1,130.0 | 3.21× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,054.0 | 1,261.0 | 3.21× faster |
| Output reuse: argmin | 8 × 3, float64 | 894.9 | 278.3 | 3.22× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 7,202.9 | 2,239.4 | 3.22× faster |
| diff | 3 elements | 1,781.4 | 553.7 | 3.22× faster |
| Output reuse: ptp | 8 × 3, float64 | 3,325.4 | 1,033.3 | 3.22× faster |
| bool | scalar 3 | 268.6 | 83.4 | 3.22× faster |
| operator.matmul | 1,024 elements | 951.3 | 295.1 | 3.22× faster |
| Arguments: clip aliases | 512 × 3, float64 | 2,991.0 | 927.8 | 3.22× faster |
| Output reuse: copysign | 512 × 3, float64 | 1,882.5 | 583.4 | 3.23× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 3,963.5 | 1,227.5 | 3.23× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,982.0 | 613.8 | 3.23× faster |
| Array method: min | 3 elements | 524.9 | 162.2 | 3.24× faster |
| cumsum | 1,024 elements | 3,852.5 | 1,189.0 | 3.24× faster |
| ix  | 3 elements | 1,898.2 | 581.7 | 3.26× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,160.5 | 1,581.0 | 3.26× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,086.5 | 1,558.0 | 3.26× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 3,719.0 | 1,138.5 | 3.27× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,073.5 | 1,245.0 | 3.27× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 2,114.5 | 646.0 | 3.27× faster |
| Output reuse: fmax | 512 × 3, float64 | 1,387.2 | 423.2 | 3.28× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 3,897.5 | 1,188.5 | 3.28× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,931.5 | 1,503.0 | 3.28× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,025.0 | 1,226.0 | 3.28× faster |
| eye | 32 × 32 | 1,488.6 | 453.1 | 3.29× faster |
| where(condition): 2d | 512 × 2 | 5,507.7 | 1,674.0 | 3.29× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 4,191.5 | 1,273.0 | 3.29× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 4,193.5 | 1,272.0 | 3.30× faster |
| Array method: max | 3 elements | 525.7 | 159.4 | 3.30× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,433.0 | 433.5 | 3.31× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 22,572.5 | 6,823.5 | 3.31× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,412.0 | 426.5 | 3.31× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,548.5 | 467.5 | 3.31× faster |
| take | 3 elements | 842.1 | 253.9 | 3.32× faster |
| Array method: prod | 3 elements | 669.4 | 201.8 | 3.32× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,013.0 | 1,209.5 | 3.32× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 3,694.5 | 1,113.0 | 3.32× faster |
| distance | 1,024 elements | 2,337.2 | 702.9 | 3.33× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,417.0 | 426.0 | 3.33× faster |
| Output reuse: fmin | 512 × 3, float64 | 1,411.0 | 423.7 | 3.33× faster |
| Array protocol: contains | 1,024 int64 elements | 1,826.2 | 548.2 | 3.33× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,137.0 | 1,540.5 | 3.33× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 2,987.0 | 893.3 | 3.34× faster |
| Output reuse: stack | 8 × 3, float64 | 2,242.3 | 670.4 | 3.34× faster |
| sum method: out | 8 × 4 × 3, float64 | 1,838.1 | 549.2 | 3.35× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 1,060.5 | 316.5 | 3.35× faster |
| Array protocol: iter | 1,024 int64 elements | 29,065.0 | 8,635.5 | 3.37× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 6,114.5 | 1,816.0 | 3.37× faster |
| Output reuse: logical not | 512 × 3, float64 | 1,489.5 | 442.0 | 3.37× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,719.0 | 1,397.0 | 3.38× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,122.5 | 1,220.0 | 3.38× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,049.0 | 1,196.0 | 3.39× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,191.0 | 351.5 | 3.39× faster |
| in-place bitwise or | 1,024 elements | 1,119.5 | 330.0 | 3.39× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,101.0 | 1,205.5 | 3.40× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,793.5 | 1,114.5 | 3.40× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,497.0 | 1,321.0 | 3.40× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,368.0 | 401.5 | 3.41× faster |
| isposinf | 1,024 elements | 2,244.0 | 658.2 | 3.41× faster |
| integer operator.positive | 1,024 elements, int64 | 625.6 | 183.4 | 3.41× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 6,160.0 | 1,804.5 | 3.41× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,254.5 | 367.0 | 3.42× faster |
| sin out | 512 elements | 3,976.4 | 1,158.0 | 3.43× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,468.5 | 427.5 | 3.44× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,256.5 | 1,238.0 | 3.44× faster |
| vector norm: ord=0, axis=0 | 512 elements | 3,138.8 | 909.9 | 3.45× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 720.9 | 208.9 | 3.45× faster |
| Output reuse: minimum | 8 × 3, float64 | 649.1 | 187.8 | 3.46× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,401.5 | 404.0 | 3.47× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,948.0 | 1,137.0 | 3.47× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,415.5 | 407.5 | 3.47× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 19,548.5 | 5,612.0 | 3.48× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 18,567.0 | 5,321.0 | 3.49× faster |
| rollaxis | 16 × 64 | 611.7 | 174.8 | 3.50× faster |
| hstack | 1,024 elements | 1,920.2 | 547.8 | 3.51× faster |
| sin | 1,024 elements | 6,821.6 | 1,945.2 | 3.51× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 3,790.4 | 1,080.0 | 3.51× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 21,035.0 | 5,992.0 | 3.51× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 1,055.0 | 300.5 | 3.51× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,698.5 | 1,336.0 | 3.52× faster |
| intp | scalar 3 | 289.3 | 82.2 | 3.52× faster |
| Arguments: astype copy | 512 × 3, float64 | 429.5 | 121.8 | 3.53× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,387.0 | 393.0 | 3.53× faster |
| Output reuse: maximum | 8 × 3, float64 | 657.8 | 186.3 | 3.53× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 2,526.6 | 715.2 | 3.53× faster |
| in-place bitwise xor | 1,024 elements | 1,176.5 | 332.0 | 3.54× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,495.5 | 421.5 | 3.55× faster |
| outer | 1,024 elements | 12,421.9 | 3,491.4 | 3.56× faster |
| intp | scalar 1,024 | 304.2 | 85.5 | 3.56× faster |
| argwhere | 1,024 elements | 5,150.0 | 1,447.4 | 3.56× faster |
| int64 | scalar 3 | 289.5 | 81.3 | 3.56× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 6,480.0 | 1,819.5 | 3.56× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 2,486.5 | 697.5 | 3.56× faster |
| Output reuse: equal | 8 × 3, float64 | 624.2 | 175.0 | 3.57× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,453.5 | 407.5 | 3.57× faster |
| int64 | scalar 1,024 | 289.3 | 81.1 | 3.57× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 3,776.2 | 1,058.1 | 3.57× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 20,001.5 | 5,597.5 | 3.57× faster |
| stack | 3 elements | 1,812.1 | 506.8 | 3.58× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 21,581.0 | 6,029.0 | 3.58× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 27,670.5 | 7,719.5 | 3.58× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 3,729.9 | 1,038.7 | 3.59× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,644.5 | 1,292.5 | 3.59× faster |
| Arguments: index range | 8 × 3, float64 | 2,183.5 | 606.8 | 3.60× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,559.5 | 1,263.5 | 3.61× faster |
| Output reuse: minimum | 512 × 3, float64 | 1,390.4 | 385.1 | 3.61× faster |
| Output reuse: log10 | 512 × 3, float64 | 14,703.8 | 4,065.3 | 3.62× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,747.0 | 1,311.5 | 3.62× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,578.5 | 1,264.0 | 3.62× faster |
| moveaxis | 1 × 3 | 2,270.3 | 626.7 | 3.62× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,730.5 | 1,581.0 | 3.62× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,730.0 | 1,580.5 | 3.63× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 2,298.9 | 633.0 | 3.63× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,618.5 | 1,546.5 | 3.63× faster |
| cross | 1,024 × 3 | 23,276.1 | 6,388.2 | 3.64× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,689.5 | 1,286.5 | 3.65× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 22,072.5 | 6,055.0 | 3.65× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,722.5 | 1,569.0 | 3.65× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,649.0 | 1,272.0 | 3.65× faster |
| Output reuse: cos | 512 × 3, float64 | 10,921.4 | 2,986.8 | 3.66× faster |
| Arguments: fromiter count | 512 Python integers | 10,431.5 | 2,836.9 | 3.68× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 1,173.4 | 318.6 | 3.68× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,734.0 | 1,283.0 | 3.69× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,726.0 | 1,280.5 | 3.69× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,673.0 | 1,266.0 | 3.69× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 1,182.2 | 320.2 | 3.69× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,231.5 | 333.5 | 3.69× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 12,912.0 | 3,495.5 | 3.69× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,681.5 | 1,265.0 | 3.70× faster |
| Arguments: searchsorted right | 8 elements | 923.6 | 249.3 | 3.70× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 1,996.3 | 538.2 | 3.71× faster |
| Arguments: index tuple | 512 × 3, float64 | 1,652.8 | 444.9 | 3.71× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 21,730.5 | 5,842.5 | 3.72× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 12,039.5 | 3,234.5 | 3.72× faster |
| fromiter | 1,024 elements | 20,050.5 | 5,383.7 | 3.72× faster |
| cos | 1,024 elements | 7,556.8 | 2,028.8 | 3.72× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 12,981.0 | 3,484.5 | 3.73× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,677.5 | 1,254.0 | 3.73× faster |
| linalg.norm | 1,024 elements | 1,183.7 | 316.8 | 3.74× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 3,378.2 | 903.1 | 3.74× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 12,668.0 | 3,386.5 | 3.74× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,657.0 | 1,244.0 | 3.74× faster |
| linspace: endpoint=False | 512 samples | 4,729.3 | 1,259.6 | 3.75× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 19,827.5 | 5,280.0 | 3.76× faster |
| rollaxis | 1 × 3 | 657.8 | 174.8 | 3.76× faster |
| Output reuse: not equal | 8 × 3, float64 | 633.5 | 168.2 | 3.77× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,150.0 | 570.5 | 3.77× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 11,831.0 | 3,136.0 | 3.77× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,737.0 | 1,254.5 | 3.78× faster |
| Output reuse: less | 8 × 3, float64 | 632.1 | 166.9 | 3.79× faster |
| Output reuse: sum | 512 × 3, float64 | 8,923.7 | 2,354.6 | 3.79× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 1,489.5 | 392.0 | 3.80× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 19,189.5 | 5,047.0 | 3.80× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 12,096.5 | 3,178.5 | 3.81× faster |
| Output reuse: sin | 512 × 3, float64 | 10,928.5 | 2,870.3 | 3.81× faster |
| ravel multi index | 3 elements | 991.4 | 260.1 | 3.81× faster |
| Output reuse: less equal | 8 × 3, float64 | 636.3 | 166.8 | 3.81× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 6,577.0 | 1,722.5 | 3.82× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,624.0 | 1,472.0 | 3.82× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 11,996.5 | 3,139.5 | 3.82× faster |
| identity | 2 × 2 | 1,453.9 | 380.4 | 3.82× faster |
| around | 1,024 elements | 1,408.8 | 368.1 | 3.83× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 12,810.0 | 3,337.5 | 3.84× faster |
| Output reuse: degrees | 512 × 3, float64 | 2,477.6 | 645.5 | 3.84× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 824.1 | 214.7 | 3.84× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,787.0 | 1,247.0 | 3.84× faster |
| Output reuse: positive | 512 × 3, float64 | 1,030.0 | 267.0 | 3.86× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,581.0 | 1,187.5 | 3.86× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,498.0 | 388.0 | 3.86× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,869.0 | 1,261.0 | 3.86× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 11,789.5 | 3,049.0 | 3.87× faster |
| Output reuse: greater equal | 8 × 3, float64 | 649.2 | 167.5 | 3.88× faster |
| degrees | 1,024 elements | 1,729.2 | 443.9 | 3.90× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,704.5 | 1,207.0 | 3.90× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,670.0 | 1,454.0 | 3.90× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,586.0 | 1,686.5 | 3.91× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 9,681.6 | 2,476.8 | 3.91× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,246.5 | 574.0 | 3.91× faster |
| Output reuse: expm1 | 512 × 3, float64 | 13,608.7 | 3,477.0 | 3.91× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 11,853.0 | 3,017.5 | 3.93× faster |
| full like | 3 elements | 840.3 | 213.6 | 3.93× faster |
| expand dims | 3 elements | 1,281.2 | 325.3 | 3.94× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 860.1 | 218.3 | 3.94× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 852.7 | 216.4 | 3.94× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 11,493.0 | 2,912.0 | 3.95× faster |
| Arguments: index tuple | 8 × 3, float64 | 1,665.3 | 421.9 | 3.95× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,795.5 | 1,467.5 | 3.95× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 3,899.6 | 987.2 | 3.95× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 5,125.5 | 1,297.0 | 3.95× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 5,137.5 | 1,299.5 | 3.95× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 5,283.0 | 1,336.0 | 3.95× faster |
| rad2deg | 1,024 elements | 1,756.9 | 443.9 | 3.96× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,088.0 | 1,032.5 | 3.96× faster |
| clip | 1,024 elements | 2,298.2 | 580.3 | 3.96× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,913.0 | 1,492.0 | 3.96× faster |
| Output reuse: tan | 512 × 3, float64 | 11,480.5 | 2,896.1 | 3.96× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 11,200.0 | 2,825.0 | 3.96× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 13,944.0 | 3,514.0 | 3.97× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 13,918.5 | 3,485.0 | 3.99× faster |
| Array protocol: iter | 3 int64 elements | 572.2 | 143.0 | 4.00× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,183.0 | 545.5 | 4.00× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 12,065.0 | 3,011.5 | 4.01× faster |
| expand dims | 1,024 elements | 1,303.6 | 325.1 | 4.01× faster |
| positive | 1,024 elements | 805.0 | 200.6 | 4.01× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,815.0 | 1,448.5 | 4.01× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 12,231.5 | 3,045.0 | 4.02× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 872.1 | 217.1 | 4.02× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,346.5 | 583.5 | 4.02× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,248.0 | 559.0 | 4.02× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 11,414.5 | 2,836.5 | 4.02× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,698.5 | 1,415.5 | 4.03× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 1,150.2 | 285.6 | 4.03× faster |
| Arguments: full like shape | 8 × 3, float64 | 1,162.3 | 288.6 | 4.03× faster |
| Array method: any | 1,024 elements | 1,369.2 | 339.1 | 4.04× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 885.7 | 219.2 | 4.04× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,073.0 | 1,008.0 | 4.04× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 4,190.5 | 1,034.5 | 4.05× faster |
| Arguments: ones like shape | 8 × 3, float64 | 1,170.7 | 289.0 | 4.05× faster |
| 2D vector addition | indexed row, tuple as left operand | 881.8 | 217.4 | 4.06× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 12,311.0 | 3,035.0 | 4.06× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,234.5 | 1,043.5 | 4.06× faster |
| fabs | 1,024 elements | 1,789.6 | 440.5 | 4.06× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 11,311.5 | 2,781.5 | 4.07× faster |
| identity | 32 × 32 | 1,945.7 | 477.4 | 4.08× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 4,960.5 | 1,216.5 | 4.08× faster |
| 2D vector addition | indexed row, tuple as right operand | 880.8 | 215.9 | 4.08× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,470.5 | 605.0 | 4.08× faster |
| repeat | 3 elements | 874.9 | 214.0 | 4.09× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 869.0 | 212.5 | 4.09× faster |
| broadcast shapes | 1,024 elements | 1,124.2 | 274.9 | 4.09× faster |
| broadcast shapes | 3 elements | 1,128.2 | 275.8 | 4.09× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,126.0 | 519.5 | 4.09× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 874.8 | 213.7 | 4.09× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,509.5 | 611.5 | 4.10× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 19,687.0 | 4,787.5 | 4.11× faster |
| Output reuse: greater | 8 × 3, float64 | 689.7 | 167.3 | 4.12× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,851.5 | 448.9 | 4.12× faster |
| bincount | 1,024 elements | 1,282.1 | 310.8 | 4.13× faster |
| 3D vector addition | indexed row, tuple as right operand | 895.3 | 216.9 | 4.13× faster |
| unique: return index | 512 elements | 14,494.3 | 3,506.8 | 4.13× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 7,634.5 | 1,845.0 | 4.14× faster |
| deg2rad | 1,024 elements | 1,735.9 | 419.4 | 4.14× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 903.8 | 218.3 | 4.14× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 14,057.0 | 3,393.5 | 4.14× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 864.7 | 208.7 | 4.14× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,511.5 | 605.5 | 4.15× faster |
| meshgrid | two 32-element vectors | 11,688.5 | 2,812.9 | 4.16× faster |
| Array method: sum | 3 elements | 514.5 | 123.8 | 4.16× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 14,048.5 | 3,366.5 | 4.17× faster |
| amax | 1,024 elements | 1,479.4 | 354.3 | 4.18× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 11,201.0 | 2,682.0 | 4.18× faster |
| amin | 1,024 elements | 1,488.7 | 356.3 | 4.18× faster |
| full | 3 elements | 706.8 | 169.1 | 4.18× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 5,372.5 | 1,285.0 | 4.18× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 11,204.5 | 2,677.0 | 4.19× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,518.0 | 601.5 | 4.19× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,593.5 | 1,575.0 | 4.19× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 12,433.5 | 2,969.5 | 4.19× faster |
| 3D vector addition | indexed row, tuple as left operand | 918.4 | 219.0 | 4.19× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 902.2 | 215.0 | 4.20× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,598.0 | 619.0 | 4.20× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 898.1 | 213.8 | 4.20× faster |
| nonzero | 1,024 elements | 2,921.7 | 694.3 | 4.21× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,561.5 | 608.5 | 4.21× faster |
| radians | 1,024 elements | 1,761.3 | 418.3 | 4.21× faster |
| Output reuse: std | 512 × 3, float64 | 29,786.4 | 7,069.3 | 4.21× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,227.0 | 1,238.5 | 4.22× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,392.0 | 565.5 | 4.23× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,968.0 | 1,174.0 | 4.23× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 892.8 | 210.3 | 4.25× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,539.0 | 597.5 | 4.25× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,238.0 | 526.5 | 4.25× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,459.5 | 578.0 | 4.26× faster |
| Arguments: index memoryview | 512 × 3, float64 | 7,411.0 | 1,740.8 | 4.26× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,367.5 | 556.0 | 4.26× faster |
| Output reuse: var | 512 × 3, float64 | 28,754.0 | 6,749.3 | 4.26× faster |
| Output reuse: radians | 512 × 3, float64 | 2,470.4 | 579.6 | 4.26× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,168.5 | 508.0 | 4.27× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,446.0 | 572.5 | 4.27× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 6,794.5 | 1,588.5 | 4.28× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 3,009.0 | 702.8 | 4.28× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,314.5 | 540.5 | 4.28× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 2,793.5 | 652.1 | 4.28× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,194.0 | 1,211.5 | 4.29× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,369.5 | 319.0 | 4.29× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 27,940.5 | 6,507.5 | 4.29× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,508.5 | 584.0 | 4.30× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,418.5 | 563.0 | 4.30× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,444.0 | 568.0 | 4.30× faster |
| broadcast to | 3 elements | 2,159.4 | 501.7 | 4.30× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,329.0 | 541.0 | 4.30× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,384.5 | 552.0 | 4.32× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 5,901.5 | 1,364.0 | 4.33× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 13,117.0 | 3,031.5 | 4.33× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,393.0 | 552.0 | 4.34× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,555.5 | 589.0 | 4.34× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,406.5 | 553.5 | 4.35× faster |
| Output reuse: right shift | 8 × 3, int64 | 723.5 | 166.4 | 4.35× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,530.5 | 581.0 | 4.36× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 7,476.5 | 1,715.5 | 4.36× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,230.5 | 510.5 | 4.37× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 27,811.5 | 6,363.0 | 4.37× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,458.0 | 562.0 | 4.37× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,455.5 | 561.0 | 4.38× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,905.0 | 890.5 | 4.39× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,498.5 | 569.0 | 4.39× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,531.5 | 576.0 | 4.39× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,482.0 | 564.5 | 4.40× faster |
| Output reuse: logical xor | 512 × 3, float64 | 2,145.2 | 485.5 | 4.42× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 13,314.0 | 3,012.0 | 4.42× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,393.0 | 315.0 | 4.42× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 2,914.1 | 658.4 | 4.43× faster |
| interp | 1,024 elements | 7,464.6 | 1,685.6 | 4.43× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 3,515.2 | 792.9 | 4.43× faster |
| Arguments: std dtype | 512 × 3, float64 | 30,032.9 | 6,765.6 | 4.44× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 778.0 | 175.0 | 4.45× faster |
| broadcast to | 1,024 elements | 2,055.4 | 462.1 | 4.45× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 2,373.0 | 532.5 | 4.46× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 956.5 | 214.6 | 4.46× faster |
| Output reuse: left shift | 8 × 3, int64 | 725.0 | 162.6 | 4.46× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,449.0 | 548.0 | 4.47× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 13,585.0 | 3,039.5 | 4.47× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 2,457.2 | 549.2 | 4.47× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 921.0 | 205.5 | 4.48× faster |
| round | 1,024 elements | 1,239.8 | 276.5 | 4.48× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,578.5 | 575.0 | 4.48× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,379.0 | 307.5 | 4.48× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 13,454.5 | 2,997.5 | 4.49× faster |
| Output reuse: cumprod | 8 × 3, float64 | 2,012.6 | 447.8 | 4.49× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,352.0 | 300.5 | 4.50× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,378.5 | 528.5 | 4.50× faster |
| Arguments: std correction | 512 × 3, float64 | 29,611.1 | 6,579.4 | 4.50× faster |
| linalg.det | 32 × 32 | 9,789.8 | 2,172.9 | 4.51× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 3,462.5 | 768.0 | 4.51× faster |
| Output reuse: invert | 512 × 3, int64 | 1,859.1 | 411.9 | 4.51× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,830.0 | 1,289.5 | 4.52× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,714.5 | 1,042.5 | 4.52× faster |
| Arguments: std ddof | 512 × 3, float64 | 30,016.2 | 6,632.5 | 4.53× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,446.0 | 539.0 | 4.54× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,417.0 | 532.5 | 4.54× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 5,397.0 | 1,189.0 | 4.54× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,723.5 | 1,260.5 | 4.54× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,300.5 | 285.5 | 4.56× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,633.5 | 577.0 | 4.56× faster |
| ravel multi index | 1,024 elements | 5,774.0 | 1,263.7 | 4.57× faster |
| vecdot | 3 elements | 708.3 | 154.7 | 4.58× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,380.5 | 518.5 | 4.59× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,875.5 | 407.5 | 4.60× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,322.5 | 504.5 | 4.60× faster |
| matmul | 3 elements | 754.9 | 163.9 | 4.61× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,411.5 | 523.0 | 4.61× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,415.0 | 523.5 | 4.61× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,642.0 | 572.0 | 4.62× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 5,266.0 | 1,140.0 | 4.62× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,537.0 | 548.5 | 4.63× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 676.9 | 146.3 | 4.63× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,575.0 | 556.5 | 4.63× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 5,530.0 | 1,193.0 | 4.64× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 9,576.0 | 2,065.1 | 4.64× faster |
| where | 3 elements | 822.6 | 177.2 | 4.64× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,721.5 | 586.0 | 4.64× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,424.5 | 522.0 | 4.64× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,156.5 | 1,324.0 | 4.65× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,217.5 | 476.5 | 4.65× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,751.5 | 806.0 | 4.65× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 4,186.0 | 899.0 | 4.66× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,653.5 | 569.0 | 4.66× faster |
| interp.unordered | 1,024 elements | 62,780.1 | 13,456.5 | 4.67× faster |
| Output reuse: remainder | 512 × 3, float64 | 12,487.9 | 2,673.5 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,310.0 | 494.0 | 4.68× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,456.0 | 525.0 | 4.68× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,470.5 | 528.0 | 4.68× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 2,427.5 | 518.5 | 4.68× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,514.5 | 537.0 | 4.68× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,519.5 | 538.0 | 4.68× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 6,455.5 | 1,375.5 | 4.69× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 3,475.7 | 740.2 | 4.70× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,299.0 | 489.5 | 4.70× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,016.5 | 855.0 | 4.70× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 3,186.3 | 678.1 | 4.70× faster |
| array split | 1,024 elements | 5,791.0 | 1,231.0 | 4.70× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,176.5 | 250.0 | 4.71× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,165.0 | 247.5 | 4.71× faster |
| outer | 3 elements | 1,887.9 | 400.8 | 4.71× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,586.5 | 549.0 | 4.71× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 5,560.0 | 1,179.5 | 4.71× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,308.5 | 277.5 | 4.72× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 5,487.5 | 1,163.5 | 4.72× faster |
| 2D vector subtraction | existing row, tuple as left operand | 696.6 | 147.5 | 4.72× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,697.0 | 993.5 | 4.73× faster |
| Output reuse: divmod | 512 × 3, float64 | 23,596.7 | 4,987.2 | 4.73× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 699.6 | 147.8 | 4.73× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,575.0 | 544.0 | 4.73× faster |
| 2D vector addition | existing row, tuple as left operand | 696.4 | 147.1 | 4.73× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,552.0 | 539.0 | 4.73× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,857.5 | 814.5 | 4.74× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,184.0 | 461.0 | 4.74× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 5,339.5 | 1,127.0 | 4.74× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 1,156.5 | 243.5 | 4.75× faster |
| Arguments: var correction | 512 × 3, float64 | 28,576.7 | 6,015.0 | 4.75× faster |
| Output reuse: argmin | 512 × 3, float64 | 4,007.9 | 842.1 | 4.76× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,584.5 | 543.0 | 4.76× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,458.5 | 516.0 | 4.76× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,514.5 | 527.5 | 4.77× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,529.0 | 530.0 | 4.77× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,830.5 | 592.0 | 4.78× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 5,549.5 | 1,160.5 | 4.78× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,539.0 | 530.5 | 4.79× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 985.0 | 205.5 | 4.79× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,502.0 | 521.0 | 4.80× faster |
| determinant | 32 × 32 | 10,330.8 | 2,149.7 | 4.81× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 5,454.5 | 1,135.0 | 4.81× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 5,407.0 | 1,125.0 | 4.81× faster |
| Arguments: var ddof | 512 × 3, float64 | 29,136.9 | 6,060.9 | 4.81× faster |
| 2D vector addition | existing row, tuple as right operand | 695.9 | 144.7 | 4.81× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 2,314.0 | 480.0 | 4.82× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 959.5 | 199.0 | 4.82× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 2,674.5 | 554.5 | 4.82× faster |
| count nonzero | 1,024 elements | 801.9 | 166.1 | 4.83× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,552.0 | 528.0 | 4.83× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 6,812.0 | 1,408.5 | 4.84× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,513.5 | 519.5 | 4.84× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,623.0 | 542.0 | 4.84× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,442.5 | 504.5 | 4.84× faster |
| Arguments: var dtype | 512 × 3, float64 | 29,067.2 | 5,998.0 | 4.85× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,500.5 | 515.5 | 4.85× faster |
| Output reuse: mean | 512 × 3, float64 | 11,543.4 | 2,379.7 | 4.85× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 5,624.5 | 1,159.0 | 4.85× faster |
| flatnonzero | 1,024 elements | 3,506.9 | 722.3 | 4.86× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,734.0 | 563.0 | 4.86× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 713.8 | 146.9 | 4.86× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,824.3 | 580.3 | 4.87× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,357.0 | 278.0 | 4.88× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 5,737.0 | 1,173.5 | 4.89× faster |
| 2D vector subtraction | existing row, tuple as right operand | 694.8 | 142.1 | 4.89× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,174.0 | 240.0 | 4.89× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,391.5 | 284.0 | 4.90× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 985.5 | 201.0 | 4.90× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,548.0 | 519.5 | 4.90× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,191.5 | 242.5 | 4.91× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 13,415.2 | 2,730.0 | 4.91× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 698.3 | 142.1 | 4.91× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,551.0 | 519.0 | 4.92× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,349.0 | 477.0 | 4.92× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 681.7 | 138.4 | 4.93× faster |
| prod | 1,024 elements | 2,479.1 | 502.8 | 4.93× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,563.5 | 518.5 | 4.94× faster |
| zeros like: dtype=bool | 8 elements | 1,064.4 | 215.1 | 4.95× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,404.5 | 485.5 | 4.95× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,574.0 | 518.5 | 4.96× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 729.2 | 146.8 | 4.97× faster |
| Arguments: array split axis | 512 × 3, float64 | 5,141.9 | 1,034.8 | 4.97× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,651.0 | 533.0 | 4.97× faster |
| 3D vector addition | existing row, tuple as left operand | 733.2 | 146.9 | 4.99× faster |
| Output reuse: cumprod | 512 × 3, float64 | 8,704.2 | 1,741.5 | 5.00× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 5,580.5 | 1,116.5 | 5.00× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,425.0 | 485.0 | 5.00× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,435.0 | 487.0 | 5.00× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,437.5 | 287.5 | 5.00× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 1,040.0 | 208.0 | 5.00× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,680.5 | 536.0 | 5.00× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 5,305.0 | 1,060.0 | 5.00× faster |
| meshgrid | two 3-element vectors | 10,354.3 | 2,068.8 | 5.00× faster |
| array | 1,024 elements | 30,535.9 | 6,095.0 | 5.01× faster |
| 3D vector addition | existing row, tuple as right operand | 729.7 | 145.6 | 5.01× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 1,050.5 | 209.5 | 5.01× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 5,548.5 | 1,106.5 | 5.01× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 4,239.5 | 845.0 | 5.02× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 5,453.0 | 1,086.5 | 5.02× faster |
| split | 1,024 elements | 6,492.0 | 1,291.8 | 5.03× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,520.5 | 501.0 | 5.03× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,728.0 | 541.5 | 5.04× faster |
| 3D vector subtraction | existing row, tuple as left operand | 732.5 | 145.0 | 5.05× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,780.5 | 549.5 | 5.06× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 3,648.1 | 720.8 | 5.06× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,169.5 | 231.0 | 5.06× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,193.0 | 235.5 | 5.07× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,743.5 | 541.0 | 5.07× faster |
| array split | 3 elements | 5,191.3 | 1,021.8 | 5.08× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,568.5 | 505.0 | 5.09× faster |
| Arguments: diff order axis | 8 × 3, float64 | 4,147.4 | 814.9 | 5.09× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 1,191.0 | 234.0 | 5.09× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,456.5 | 482.5 | 5.09× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 2,674.5 | 525.0 | 5.09× faster |
| Arguments: array split axis | 8 × 3, float64 | 5,112.8 | 1,001.8 | 5.10× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,749.5 | 538.0 | 5.11× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,608.5 | 510.0 | 5.11× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 5,112.5 | 999.5 | 5.12× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,268.5 | 247.5 | 5.13× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,655.5 | 518.0 | 5.13× faster |
| Arguments: prod dtype | 512 × 3, float64 | 9,415.1 | 1,832.6 | 5.14× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 732.0 | 142.4 | 5.14× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 5,841.0 | 1,133.5 | 5.15× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 26,295.5 | 5,099.9 | 5.16× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 5,330.0 | 1,030.5 | 5.17× faster |
| 3D vector subtraction | existing row, tuple as right operand | 727.5 | 140.6 | 5.17× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,564.0 | 495.5 | 5.17× faster |
| Array method: mean | 1,024 elements | 2,283.6 | 441.3 | 5.17× faster |
| split | 3 elements | 5,695.1 | 1,099.7 | 5.18× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,619.5 | 504.5 | 5.19× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 4,124.1 | 794.2 | 5.19× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,655.0 | 509.5 | 5.21× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 720.3 | 138.2 | 5.21× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,229.5 | 235.5 | 5.22× faster |
| argsort | 3 elements, non-monotonic | 1,145.0 | 219.3 | 5.22× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,444.0 | 467.5 | 5.23× faster |
| integer operator.matmul | 3 elements, int64 | 762.8 | 145.9 | 5.23× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 2,455.0 | 466.0 | 5.27× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,571.0 | 486.5 | 5.28× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,478.5 | 468.0 | 5.30× faster |
| arctan2 | 1,024 elements | 16,682.0 | 3,142.7 | 5.31× faster |
| Arguments: prod dtype | 8 × 3, float64 | 2,279.8 | 428.4 | 5.32× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,516.0 | 472.0 | 5.33× faster |
| sum function: out | 8 × 4 × 3, float64 | 2,719.8 | 510.2 | 5.33× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 41,269.5 | 7,733.5 | 5.34× faster |
| sinh | 1,024 elements | 14,185.1 | 2,657.1 | 5.34× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 5,885.5 | 1,099.5 | 5.35× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,023.0 | 1,124.5 | 5.36× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,598.0 | 484.0 | 5.37× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,958.5 | 1,109.5 | 5.37× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,062.0 | 1,127.0 | 5.38× faster |
| searchsorted | 3 elements | 908.9 | 168.9 | 5.38× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,030.0 | 933.0 | 5.39× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,503.0 | 464.0 | 5.39× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,590.5 | 479.5 | 5.40× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,413.5 | 446.0 | 5.41× faster |
| around | 3 elements | 1,053.2 | 194.4 | 5.42× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,330.5 | 245.0 | 5.43× faster |
| in-place left shift | 3 elements | 872.0 | 160.5 | 5.43× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,879.0 | 896.5 | 5.44× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,462.0 | 452.0 | 5.45× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 4,823.0 | 885.0 | 5.45× faster |
| zeros like: dtype=bool | 512 elements | 1,112.3 | 203.5 | 5.47× faster |
| in-place right shift | 3 elements | 883.0 | 161.5 | 5.47× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,452.0 | 448.0 | 5.47× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 5,703.2 | 1,041.6 | 5.48× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,587.5 | 472.5 | 5.48× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 2,606.5 | 475.0 | 5.49× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,541.5 | 463.0 | 5.49× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,487.0 | 452.5 | 5.50× faster |
| Array protocol: repr | 1,024 int64 elements | 29,887.5 | 5,429.4 | 5.50× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,434.0 | 441.5 | 5.51× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 4,962.5 | 896.5 | 5.54× faster |
| zeros like: dtype=float | 8 elements | 1,064.9 | 192.1 | 5.54× faster |
| Output reuse: argmax | 512 × 3, float64 | 4,914.4 | 882.4 | 5.57× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 26,684.5 | 4,781.0 | 5.58× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,746.0 | 848.5 | 5.59× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,920.0 | 879.0 | 5.60× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,561.0 | 457.0 | 5.60× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,683.5 | 478.5 | 5.61× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,447.0 | 436.0 | 5.61× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,789.5 | 496.0 | 5.62× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,397.0 | 425.0 | 5.64× faster |
| Arguments: interp period | 8 elements | 9,449.2 | 1,674.4 | 5.64× faster |
| Output reuse: fabs | 512 × 3, float64 | 2,411.3 | 426.6 | 5.65× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 26,901.5 | 4,757.5 | 5.65× faster |
| Output reuse: sinh | 512 × 3, float64 | 21,998.2 | 3,887.3 | 5.66× faster |
| zeros like: dtype=int | 8 elements | 1,067.3 | 188.4 | 5.67× faster |
| Output reuse: vecdot | 512 × 3, float64 | 4,794.8 | 842.7 | 5.69× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,353.5 | 413.0 | 5.70× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 1,330.5 | 233.3 | 5.70× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,567.5 | 450.0 | 5.71× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,643.5 | 462.0 | 5.72× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,458.0 | 429.5 | 5.72× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,630.5 | 456.5 | 5.76× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,781.0 | 829.5 | 5.76× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 4,882.0 | 846.0 | 5.77× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 42,153.0 | 7,301.0 | 5.77× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,535.0 | 438.5 | 5.78× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,455.0 | 424.0 | 5.79× faster |
| zeros like: dtype=int | 512 elements | 1,272.8 | 219.5 | 5.80× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,321.0 | 400.0 | 5.80× faster |
| Array method: all | 3 elements | 1,026.1 | 176.7 | 5.81× faster |
| zeros like: dtype=float | 512 elements | 1,270.6 | 218.7 | 5.81× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,410.5 | 414.0 | 5.82× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,483.5 | 426.0 | 5.83× faster |
| std | 1,024 elements | 10,751.7 | 1,842.7 | 5.83× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,402.0 | 410.5 | 5.85× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,034.0 | 860.0 | 5.85× faster |
| argmax | 3 elements | 892.9 | 151.6 | 5.89× faster |
| ones like | 3 elements | 1,059.7 | 179.6 | 5.90× faster |
| argmin | 3 elements | 893.2 | 151.3 | 5.90× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 3,334.3 | 564.3 | 5.91× faster |
| interp.periodic | 3 elements | 8,782.8 | 1,485.3 | 5.91× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 67,529.9 | 11,420.1 | 5.91× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,444.5 | 412.0 | 5.93× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 4,863.0 | 815.5 | 5.96× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 6,390.0 | 1,071.0 | 5.97× faster |
| hstack | 3 elements | 1,185.7 | 198.0 | 5.99× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,391.5 | 399.0 | 5.99× faster |
| inner | 3 elements | 727.8 | 121.4 | 6.00× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 2,958.3 | 493.3 | 6.00× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 68,418.9 | 11,340.2 | 6.03× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,066.0 | 839.5 | 6.03× faster |
| sum | 1,024 elements | 1,559.7 | 257.3 | 6.06× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 2,345.5 | 385.0 | 6.09× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,392.5 | 392.0 | 6.10× faster |
| Output reuse: cumsum | 512 × 3, float64 | 8,581.8 | 1,405.3 | 6.11× faster |
| linspace: array endpoints, axis=1 | 512 samples | 23,889.9 | 3,908.9 | 6.11× faster |
| tile | 1,024 elements | 2,838.7 | 464.3 | 6.11× faster |
| isclose | 1,024 elements | 17,607.6 | 2,869.2 | 6.14× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 18,799.8 | 3,063.4 | 6.14× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 8,589.5 | 1,397.5 | 6.15× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 6,623.0 | 1,075.0 | 6.16× faster |
| Arguments: sort descending | 8 × 3, float64 | 2,586.3 | 418.2 | 6.18× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 4,142.5 | 669.1 | 6.19× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 2,643.0 | 424.3 | 6.23× faster |
| 2D vector cross product | pre-existing rows | 444.1 | 71.0 | 6.25× faster |
| in-place bitwise and | 3 elements | 880.5 | 140.5 | 6.27× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 8,600.0 | 1,370.0 | 6.28× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 3,798.5 | 605.0 | 6.28× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,484.0 | 395.5 | 6.28× faster |
| Arguments: clip aliases | 8 × 3, float64 | 2,219.9 | 353.3 | 6.28× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 8,629.5 | 1,372.0 | 6.29× faster |
| sort | 1,024 elements, non-monotonic, repeated | 20,270.0 | 3,219.6 | 6.30× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 2,687.4 | 425.6 | 6.31× faster |
| in-place bitwise or | 3 elements | 885.5 | 140.0 | 6.33× faster |
| in-place bitwise xor | 3 elements | 890.0 | 140.5 | 6.33× faster |
| Array method: mean | 3 elements | 1,915.7 | 302.0 | 6.34× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 4,949.0 | 780.0 | 6.34× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 3,872.5 | 609.5 | 6.35× faster |
| Output reuse: ptp | 512 × 3, float64 | 36,841.5 | 5,764.5 | 6.39× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 61,525.5 | 9,584.1 | 6.42× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 7,105.5 | 1,102.5 | 6.44× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 8,628.0 | 1,336.0 | 6.46× faster |
| operator.matmul | 3 elements | 826.7 | 127.9 | 6.46× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,745.0 | 268.3 | 6.50× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 8,861.0 | 1,357.5 | 6.53× faster |
| Output reuse: prod | 512 × 3, float64 | 8,575.5 | 1,313.6 | 6.53× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 62,696.2 | 9,589.1 | 6.54× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 8,690.5 | 1,325.0 | 6.56× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 2,479.0 | 375.5 | 6.60× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 6,350.8 | 961.6 | 6.60× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 7,095.0 | 1,070.5 | 6.63× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 8,659.5 | 1,303.0 | 6.65× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 5,248.0 | 788.0 | 6.66× faster |
| zeros like | 1,024 elements | 1,226.7 | 183.3 | 6.69× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 3,827.5 | 569.5 | 6.72× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 10,134.5 | 1,507.9 | 6.72× faster |
| isneginf | 3 elements | 1,275.1 | 189.3 | 6.74× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 8,760.0 | 1,300.0 | 6.74× faster |
| round | 3 elements | 876.4 | 130.0 | 6.74× faster |
| Output reuse: sum | 8 × 3, float64 | 1,895.0 | 280.9 | 6.75× faster |
| Output reuse: nansum | 512 × 3, float64 | 13,169.1 | 1,939.2 | 6.79× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 4,370.7 | 638.4 | 6.85× faster |
| linspace | 1,024 elements | 5,187.0 | 751.4 | 6.90× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,414.5 | 348.5 | 6.93× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 4,304.1 | 618.2 | 6.96× faster |
| integer operator.equal | 1,024 elements, int64 | 2,121.9 | 304.3 | 6.97× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,442.5 | 349.0 | 7.00× faster |
| mean method: out | 8 × 4 × 3, float64 | 4,338.7 | 618.0 | 7.02× faster |
| indices | 2 × 2 | 2,228.3 | 314.9 | 7.08× faster |
| Output reuse: amin | 512 × 3, float64 | 18,904.6 | 2,671.5 | 7.08× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 2,536.0 | 357.5 | 7.09× faster |
| ptp | 3 elements | 2,138.6 | 300.9 | 7.11× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,923.0 | 411.0 | 7.11× faster |
| mean | 1,024 elements | 2,628.9 | 367.8 | 7.15× faster |
| Output reuse: prod | 8 × 3, float64 | 1,844.7 | 257.5 | 7.16× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 2,402.0 | 334.0 | 7.19× faster |
| cumsum | 3 elements | 1,490.6 | 207.1 | 7.20× faster |
| Output reuse: logical and | 512 × 3, float64 | 3,791.2 | 524.7 | 7.23× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,577.5 | 356.0 | 7.24× faster |
| any | 3 elements | 1,736.8 | 239.2 | 7.26× faster |
| unique: return index, return counts, return inverse | 512 elements | 32,041.8 | 4,410.4 | 7.27× faster |
| diagflat | 32 elements | 4,103.1 | 564.6 | 7.27× faster |
| Arguments: unique options | 512 elements | 31,473.2 | 4,324.3 | 7.28× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,464.1 | 200.3 | 7.31× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 17,740.5 | 2,423.0 | 7.32× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,421.5 | 330.5 | 7.33× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,792.5 | 243.5 | 7.36× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,975.5 | 401.0 | 7.42× faster |
| random.uniform | 3 elements | 1,645.9 | 221.7 | 7.42× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,358.5 | 317.5 | 7.43× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,698.5 | 362.0 | 7.45× faster |
| ones | 3 elements | 804.7 | 107.8 | 7.46× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 11,736.5 | 1,572.0 | 7.47× faster |
| Output reuse: take | 8 × 3, float64 | 1,495.1 | 198.1 | 7.55× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 3,015.5 | 397.0 | 7.60× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,351.5 | 308.0 | 7.63× faster |
| dot | 3 elements | 545.3 | 71.2 | 7.66× faster |
| clip | 3 elements | 1,740.1 | 227.1 | 7.66× faster |
| Output reuse: amax | 8 × 3, float64 | 2,118.5 | 274.3 | 7.72× faster |
| Output reuse: logical and | 8 × 3, float64 | 1,665.7 | 215.4 | 7.73× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 4,716.2 | 609.6 | 7.74× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 15,675.0 | 2,019.5 | 7.76× faster |
| diagflat | 3 elements | 3,805.9 | 486.8 | 7.82× faster |
| Output reuse: all | 8 × 3, float64 | 1,978.2 | 251.4 | 7.87× faster |
| nansum | 1,024 elements, finite/NaN | 7,217.8 | 911.7 | 7.92× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,483.0 | 313.5 | 7.92× faster |
| Output reuse: logical xor | 8 × 3, float64 | 1,687.4 | 212.6 | 7.94× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 21,742.0 | 2,734.0 | 7.95× faster |
| Output reuse: isneginf | 512 × 3, float64 | 5,965.8 | 750.1 | 7.95× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,602.0 | 327.0 | 7.96× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,442.0 | 306.5 | 7.97× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,563.0 | 321.0 | 7.98× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,513.0 | 314.5 | 7.99× faster |
| unique: return index | 8 elements | 4,669.2 | 580.6 | 8.04× faster |
| Output reuse: amax | 512 × 3, float64 | 18,870.8 | 2,341.3 | 8.06× faster |
| 3D vector dot product | pre-existing rows | 549.1 | 68.1 | 8.06× faster |
| zeros like | 3 elements | 936.8 | 116.1 | 8.07× faster |
| isposinf | 3 elements | 1,618.1 | 200.1 | 8.09× faster |
| Output reuse: nanmax | 512 × 3, float64 | 19,817.3 | 2,442.8 | 8.11× faster |
| 2D vector dot product | pre-existing rows | 551.0 | 67.9 | 8.11× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,419.4 | 172.8 | 8.21× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 4,870.7 | 591.1 | 8.24× faster |
| Output reuse: nanmin | 512 × 3, float64 | 19,790.9 | 2,383.4 | 8.30× faster |
| unique with inverse indices | 512 elements, int64, reversed | 29,471.5 | 3,546.0 | 8.31× faster |
| linspace: dtype=int64 | 8 samples | 5,555.1 | 667.3 | 8.32× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 15,682.5 | 1,878.5 | 8.35× faster |
| Output reuse: any | 8 × 3, float64 | 2,046.7 | 244.3 | 8.38× faster |
| Output reuse: isneginf | 8 × 3, float64 | 1,238.4 | 147.3 | 8.41× faster |
| prod | 3 elements | 1,344.3 | 159.2 | 8.44× faster |
| Output reuse: amin | 8 × 3, float64 | 2,370.3 | 278.1 | 8.52× faster |
| Arguments: index memoryview | 8 × 3, float64 | 1,588.5 | 185.1 | 8.58× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 3,877.5 | 448.5 | 8.65× faster |
| nansum | 3 elements, finite/NaN | 3,411.9 | 393.2 | 8.68× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 4,748.1 | 540.2 | 8.79× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 4,018.0 | 456.0 | 8.81× faster |
| Output reuse: logical or | 8 × 3, float64 | 1,687.5 | 191.5 | 8.81× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 5,876.1 | 661.0 | 8.89× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,462.0 | 276.5 | 8.90× faster |
| Output reuse: isposinf | 512 × 3, float64 | 7,570.7 | 847.9 | 8.93× faster |
| mean function: out | 8 × 4 × 3, float64 | 4,998.2 | 558.2 | 8.95× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 4,179.0 | 466.0 | 8.97× faster |
| squared length | 3 elements | 595.9 | 65.9 | 9.04× faster |
| determinant | 3 × 3 | 2,569.8 | 281.6 | 9.13× faster |
| linalg.det | 3 × 3 | 2,571.2 | 281.6 | 9.13× faster |
| linspace: dtype=float64 | 8 samples | 4,775.3 | 519.4 | 9.19× faster |
| Output reuse: all | 512 × 3, float64 | 8,412.4 | 914.8 | 9.20× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 9,075.5 | 983.4 | 9.23× faster |
| cumprod | 3 elements | 1,268.5 | 136.9 | 9.27× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 27,053.0 | 2,902.0 | 9.32× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 20,480.3 | 2,171.9 | 9.43× faster |
| linspace: dtype=bool | 8 samples | 5,257.0 | 557.2 | 9.43× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 20,703.1 | 2,186.9 | 9.47× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 28,303.5 | 2,987.5 | 9.47× faster |
| 2D vector squared length | pre-existing rows | 607.1 | 63.9 | 9.50× faster |
| 3D vector squared length | pre-existing rows | 608.0 | 63.7 | 9.54× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,710.9 | 179.2 | 9.55× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 21,578.2 | 2,258.4 | 9.55× faster |
| Output reuse: any | 512 × 3, float64 | 7,554.4 | 744.3 | 10.15× faster |
| Output reuse: nanmin | 8 × 3, float64 | 2,871.4 | 282.5 | 10.16× faster |
| linspace: endpoint=False | 8 samples | 3,960.8 | 387.9 | 10.21× faster |
| allclose | 1,024 elements | 19,302.8 | 1,871.1 | 10.32× faster |
| any | 1,024 elements | 2,260.6 | 216.8 | 10.43× faster |
| linspace: retstep=True | 8 samples | 4,410.1 | 420.7 | 10.48× faster |
| tile | 3 elements | 2,364.0 | 224.7 | 10.52× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 2,109.3 | 197.4 | 10.69× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 3,669.8 | 342.6 | 10.71× faster |
| Output reuse: nanmax | 8 × 3, float64 | 3,073.4 | 283.4 | 10.84× faster |
| vector norm: ord=3, axis=0 | 8 elements | 3,765.0 | 345.0 | 10.91× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 6,514.4 | 596.4 | 10.92× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 15,371.5 | 1,400.0 | 10.98× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 15,385.5 | 1,389.5 | 11.07× faster |
| sum | 3 elements | 1,247.0 | 111.9 | 11.14× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 2,924.7 | 259.9 | 11.25× faster |
| amin | 3 elements | 1,244.3 | 110.5 | 11.26× faster |
| amax | 3 elements | 1,254.6 | 111.0 | 11.30× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,744.2 | 153.6 | 11.36× faster |
| Output reuse: concatenate | 512 × 3, float64 | 31,168.3 | 2,720.8 | 11.46× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 2,197.4 | 190.0 | 11.57× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 12,684.0 | 1,089.0 | 11.65× faster |
| roll | 1,024 elements | 6,299.5 | 537.0 | 11.73× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 12,898.5 | 1,060.5 | 12.16× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 60,702.5 | 4,947.4 | 12.27× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 60,758.7 | 4,908.0 | 12.38× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 277,978.1 | 22,170.4 | 12.54× faster |
| unique with inverse indices | 512 elements, float64, reversed | 28,403.0 | 2,258.5 | 12.58× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 61,652.7 | 4,881.9 | 12.63× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 12,559.0 | 991.5 | 12.67× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 63,332.7 | 4,971.8 | 12.74× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 63,528.3 | 4,947.8 | 12.84× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 12,761.5 | 991.0 | 12.88× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 63,951.3 | 4,941.4 | 12.94× faster |
| linalg.norm | 3 elements | 1,034.2 | 79.7 | 12.98× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 63,945.4 | 4,908.8 | 13.03× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 13,930.0 | 1,068.5 | 13.04× faster |
| distance | 3 elements | 1,520.0 | 116.1 | 13.09× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 63,064.9 | 4,807.6 | 13.12× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 13,697.5 | 1,042.5 | 13.14× faster |
| mean | 3 elements | 2,416.1 | 183.2 | 13.19× faster |
| 3D vector distance | pre-existing rows | 1,523.2 | 113.9 | 13.37× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 26,283.0 | 1,963.5 | 13.39× faster |
| 3D vector length (norm) | pre-existing rows | 1,036.3 | 77.4 | 13.39× faster |
| 2D vector length (norm) | pre-existing rows | 1,032.9 | 77.0 | 13.41× faster |
| 2D vector distance | pre-existing rows | 1,519.2 | 112.4 | 13.52× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 64,172.3 | 4,728.9 | 13.57× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 4,850.5 | 356.5 | 13.61× faster |
| argwhere | 3 elements | 1,977.3 | 145.1 | 13.63× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 16,636.4 | 1,219.6 | 13.64× faster |
| unique: axis=0, return counts | 512 × 2 | 195,579.9 | 14,161.4 | 13.81× faster |
| 3D vector squared distance | pre-existing rows | 1,000.1 | 72.4 | 13.81× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 13,703.0 | 989.0 | 13.86× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 13,707.5 | 989.0 | 13.86× faster |
| random.seed | seed value | 1,436.2 | 103.6 | 13.86× faster |
| all | 3 elements | 1,768.0 | 126.6 | 13.97× faster |
| Output reuse: mean | 8 × 3, float64 | 4,002.9 | 285.0 | 14.05× faster |
| 2D vector squared distance | pre-existing rows | 1,000.2 | 71.2 | 14.05× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 68,696.1 | 4,830.5 | 14.22× faster |
| squared distance | 3 elements | 1,041.5 | 72.5 | 14.37× faster |
| vector norm: ord=0, axis=0 | 8 elements | 2,400.3 | 164.7 | 14.57× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 15,413.5 | 1,056.0 | 14.60× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 4,747.5 | 325.0 | 14.61× faster |
| unravel index | 1,024 elements | 15,599.0 | 1,066.8 | 14.62× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 69,537.6 | 4,725.1 | 14.72× faster |
| unique: axis=0, return index | 512 × 2 | 206,856.0 | 13,928.0 | 14.85× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 15,596.5 | 1,047.5 | 14.89× faster |
| random.randint | 3 elements | 4,028.2 | 270.1 | 14.91× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 28,884.0 | 1,936.5 | 14.92× faster |
| Output reuse: logical or | 512 × 3, float64 | 2,959.8 | 198.0 | 14.95× faster |
| normalize | 3 elements | 1,773.0 | 118.2 | 15.00× faster |
| 2D vector normalization | pre-existing rows | 1,796.3 | 118.9 | 15.11× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 74,426.2 | 4,880.6 | 15.25× faster |
| Output reuse: take | 512 × 3, float64 | 8,547.4 | 556.8 | 15.35× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 28,791.0 | 1,866.0 | 15.43× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 12,221.0 | 790.5 | 15.46× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 12,059.0 | 779.5 | 15.47× faster |
| 3D vector normalization | pre-existing rows | 1,828.1 | 118.1 | 15.48× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 228,696.2 | 14,689.9 | 15.57× faster |
| roll | 3 elements | 5,764.6 | 368.6 | 15.64× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 11,928.5 | 757.5 | 15.75× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 12,178.5 | 743.0 | 16.39× faster |
| linspace | 3 elements | 4,176.8 | 254.2 | 16.43× faster |
| Output reuse: var | 8 × 3, float64 | 9,968.9 | 600.9 | 16.59× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 13,066.5 | 765.0 | 17.08× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 3,143.1 | 183.8 | 17.10× faster |
| Output reuse: std | 8 × 3, float64 | 10,591.6 | 617.7 | 17.15× faster |
| unique: return counts | 8 elements | 9,041.5 | 524.3 | 17.24× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 61,989.1 | 3,585.0 | 17.29× faster |
| unique | 1,024 elements | 10,275.2 | 591.6 | 17.37× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 13,452.5 | 772.5 | 17.41× faster |
| nanmin | 3 elements, finite/NaN | 2,449.7 | 140.6 | 17.42× faster |
| mean method: out | 512 × 4 × 3, float64 | 61,538.6 | 3,521.2 | 17.48× faster |
| mean function: out | 512 × 4 × 3, float64 | 61,725.2 | 3,493.2 | 17.67× faster |
| Output reuse: nansum | 8 × 3, float64 | 4,886.0 | 275.5 | 17.74× faster |
| nanmax | 3 elements, finite/NaN | 2,403.5 | 134.6 | 17.86× faster |
| Arguments: unique equal nan | 8 elements | 8,929.8 | 499.9 | 17.86× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 62,481.9 | 3,495.8 | 17.87× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 13,108.0 | 723.0 | 18.13× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 13,188.5 | 722.0 | 18.27× faster |
| linspace: array endpoints, axis=1 | 8 samples | 15,248.6 | 831.5 | 18.34× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 11,075.5 | 550.0 | 20.14× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 28,006.7 | 1,369.2 | 20.45× faster |
| sum function: out | 512 × 4 × 3, float64 | 59,019.1 | 2,839.7 | 20.78× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 24,316.5 | 1,148.0 | 21.18× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 25,076.0 | 1,176.0 | 21.32× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 11,711.5 | 548.0 | 21.37× faster |
| Array protocol: contains | 3 int64 elements | 1,451.3 | 67.8 | 21.41× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 11,012.0 | 512.0 | 21.51× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 11,561.0 | 522.0 | 22.15× faster |
| Output reuse: stack | 512 × 3, float64 | 32,099.9 | 1,446.1 | 22.20× faster |
| Arguments: var correction | 8 × 3, float64 | 9,970.3 | 445.7 | 22.37× faster |
| unique: return index, return counts, return inverse | 8 elements | 18,681.5 | 831.1 | 22.48× faster |
| Arguments: unique options | 8 elements | 18,017.8 | 799.8 | 22.53× faster |
| Arguments: std ddof | 8 × 3, float64 | 10,854.8 | 481.5 | 22.54× faster |
| Arguments: var ddof | 8 × 3, float64 | 10,891.5 | 480.3 | 22.68× faster |
| Arguments: var dtype | 8 × 3, float64 | 9,979.1 | 421.7 | 23.66× faster |
| Arguments: std dtype | 8 × 3, float64 | 10,512.9 | 435.0 | 24.17× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 12,649.5 | 519.5 | 24.35× faster |
| Arguments: std correction | 8 × 3, float64 | 10,836.5 | 440.6 | 24.59× faster |
| unique with inverse indices | 8 elements, int64, reversed | 12,856.5 | 521.5 | 24.65× faster |
| unique | 3 elements | 7,052.0 | 283.6 | 24.87× faster |
| isclose | 3 elements | 13,683.5 | 532.8 | 25.68× faster |
| unique with inverse indices | 8 elements, float64, reversed | 13,969.5 | 543.5 | 25.70× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 14,110.0 | 531.5 | 26.55× faster |
| std | 3 elements | 9,170.4 | 333.4 | 27.51× faster |
| sum method: out | 512 × 4 × 3, float64 | 57,885.8 | 1,999.6 | 28.95× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 58,161.0 | 1,994.7 | 29.16× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 59,376.6 | 1,926.8 | 30.82× faster |
| allclose | 3 elements | 15,277.4 | 352.8 | 43.30× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 42,167.9 | 914.6 | 46.11× faster |
| unique: axis=0, return index | 8 × 2 | 33,077.1 | 679.5 | 48.68× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 51,498.4 | 930.3 | 55.36× faster |
| unique: axis=0, return counts | 8 × 2 | 39,288.9 | 697.2 | 56.35× faster |
| cross | 3 elements | 14,897.0 | 125.4 | 118.80× faster |
| 3D vector cross product | pre-existing rows | 14,914.0 | 125.3 | 119.03× faster |
| Array protocol: repr | 3 int64 elements | 18,733.5 | 105.1 | 178.24× faster |
| coplanar | 4 points | 21,107.2 | 67.2 | 314.10× faster |
| coplanar | 1,024 points | 1,137,697.0 | 2,325.4 | 489.25× faster |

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
