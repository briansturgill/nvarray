# nvarray full benchmark (x86_64, linux)

**2026-12-16 06:16 MST** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1992/1997**
Median nvarray vs NumPy: **3.04× faster** · Average nvarray vs NumPy: **5.03× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| ascontiguousarray **NumPy wins** | 1,024 elements | 83.4 | 87.6 | 1.05× slower |
| asarray **NumPy wins** | 1,024 elements | 82.0 | 86.0 | 1.05× slower |
| asarray **NumPy wins** | 3 elements | 82.6 | 86.3 | 1.04× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 83.7 | 86.2 | 1.03× slower |
| 2D operator less-than with reversed rows **NumPy wins** | 48 × 64 source, float64, reversed | 5,032.5 | 5,176.0 | 1.03× slower |
| Array protocol: len | 1,024 int64 elements | 47.3 | 47.2 | 1.00× faster |
| divmod | 1,024 elements | 10,007.1 | 9,975.5 | 1.00× faster |
| Output reuse: power | 512 × 3, float64 | 25,080.8 | 24,945.8 | 1.01× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 62,441.8 | 61,983.8 | 1.01× faster |
| Array protocol: len | 3 int64 elements | 47.4 | 46.9 | 1.01× faster |
| Arguments: bincount weights | 512 elements | 1,068.3 | 1,041.6 | 1.03× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 22,656.5 | 21,323.8 | 1.06× faster |
| Array method: astype | 1,024 elements | 822.8 | 768.2 | 1.07× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 69,974.5 | 65,299.4 | 1.07× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 139.4 | 128.7 | 1.08× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 2,699.8 | 2,486.5 | 1.09× faster |
| Arguments: astype dtype | 512 × 3, float64 | 1,110.5 | 1,019.5 | 1.09× faster |
| Array method: tobytes | 1,024 elements | 227.2 | 208.1 | 1.09× faster |
| Array method: tolist | 1,024 elements | 13,702.5 | 12,432.8 | 1.10× faster |
| Array method: tolist | 3 elements | 126.2 | 114.3 | 1.10× faster |
| Array method: transpose | 1,024 elements | 236.8 | 213.6 | 1.11× faster |
| Arguments: asarray copy | 512 × 3, float64 | 136.2 | 122.7 | 1.11× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 1,253.4 | 1,120.7 | 1.12× faster |
| Array method: transpose | 3 elements | 237.6 | 211.5 | 1.12× faster |
| Arguments: array copy | 512 × 3, float64 | 138.9 | 123.6 | 1.12× faster |
| square | 1,024 elements | 623.5 | 554.1 | 1.13× faster |
| Arguments: asarray copy | 8 × 3, float64 | 137.3 | 121.3 | 1.13× faster |
| subtract | 1,024 elements | 736.2 | 649.9 | 1.13× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 18,127.8 | 15,936.6 | 1.14× faster |
| sign | 1,024 elements | 1,190.6 | 1,045.8 | 1.14× faster |
| floor divide | 1,024 elements | 8,988.3 | 7,874.7 | 1.14× faster |
| Array protocol: reversed | 3 int64 elements | 284.1 | 248.6 | 1.14× faster |
| Arguments: array copy | 8 × 3, float64 | 140.5 | 122.2 | 1.15× faster |
| Array method: tobytes | 3 elements | 107.3 | 90.8 | 1.18× faster |
| trunc | 3 elements | 373.7 | 315.9 | 1.18× faster |
| Array method: tolist.rows | 3 × 3 float64 | 175.5 | 148.2 | 1.18× faster |
| Array method: reshape | 1,024 elements | 210.5 | 175.9 | 1.20× faster |
| isnan | 1,024 elements | 567.9 | 474.5 | 1.20× faster |
| square | 3 elements | 372.5 | 304.8 | 1.22× faster |
| floor divide | 3 elements | 392.0 | 314.1 | 1.25× faster |
| logical not | 1,024 elements | 1,059.3 | 847.5 | 1.25× faster |
| Output reuse: sqrt | 512 × 3, float64 | 1,588.6 | 1,270.8 | 1.25× faster |
| Output reuse: degrees | 8 × 3, float64 | 399.8 | 318.8 | 1.25× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 65,419.9 | 52,140.8 | 1.25× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 1,405.3 | 1,118.2 | 1.26× faster |
| vector norm: ord=3, axis=0 | 512 elements | 12,468.7 | 9,897.4 | 1.26× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 3,143.0 | 2,488.7 | 1.26× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 58,349.2 | 46,111.7 | 1.27× faster |
| integer minimum | 1,024 elements, int64 | 768.5 | 601.1 | 1.28× faster |
| integer maximum | 1,024 elements, int64 | 768.8 | 598.9 | 1.28× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 890.5 | 690.5 | 1.29× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 903.0 | 686.5 | 1.32× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 12,518.4 | 9,397.4 | 1.33× faster |
| Output reuse: square | 8 × 3, float64 | 383.6 | 287.4 | 1.33× faster |
| Arguments: astype copy | 512 × 3, float64 | 158.8 | 118.9 | 1.34× faster |
| Array method: reshape | 3 elements | 207.1 | 154.9 | 1.34× faster |
| sqrt | 1,024 elements | 1,152.6 | 861.0 | 1.34× faster |
| Output reuse: trunc | 8 × 3, float64 | 385.7 | 287.6 | 1.34× faster |
| divide | 1,024 elements | 956.4 | 711.8 | 1.34× faster |
| Output reuse: square | 512 × 3, float64 | 764.5 | 567.3 | 1.35× faster |
| true divide | 1,024 elements | 966.3 | 714.6 | 1.35× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 1,441.3 | 1,064.0 | 1.35× faster |
| Arguments: astype copy | 8 × 3, float64 | 158.6 | 117.0 | 1.36× faster |
| Output reuse: floor | 512 × 3, float64 | 774.0 | 570.1 | 1.36× faster |
| Output reuse: ceil | 512 × 3, float64 | 769.9 | 566.4 | 1.36× faster |
| Array method: ravel | 1,024 elements | 138.3 | 100.8 | 1.37× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,588.0 | 1,155.0 | 1.37× faster |
| Output reuse: hypot | 512 × 3, float64 | 12,554.9 | 9,095.7 | 1.38× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 944.5 | 683.5 | 1.38× faster |
| Output reuse: sinh | 8 × 3, float64 | 701.1 | 507.3 | 1.38× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,747.5 | 3,428.0 | 1.38× faster |
| Output reuse: divide | 512 × 3, float64 | 1,454.7 | 1,050.1 | 1.39× faster |
| negative | 1,024 elements | 534.9 | 385.9 | 1.39× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,865.5 | 3,508.5 | 1.39× faster |
| integer operator.negative | 1,024 elements, int64 | 535.7 | 382.5 | 1.40× faster |
| isfinite | 1,024 elements | 611.8 | 435.4 | 1.41× faster |
| hypot | 1,024 elements | 9,101.6 | 6,468.5 | 1.41× faster |
| ceil | 1,024 elements | 598.0 | 424.5 | 1.41× faster |
| Array method: ravel | 3 elements | 138.2 | 97.9 | 1.41× faster |
| multiply | 1,024 elements | 787.2 | 557.1 | 1.41× faster |
| floor | 1,024 elements | 598.5 | 421.9 | 1.42× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,249.5 | 876.5 | 1.43× faster |
| Output reuse: cos | 8 × 3, float64 | 520.9 | 365.3 | 1.43× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,228.0 | 2,259.5 | 1.43× faster |
| integer negative | 1,024 elements, int64 | 560.0 | 389.2 | 1.44× faster |
| indices | 32 × 32 | 3,231.6 | 2,245.4 | 1.44× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 1,088.5 | 754.0 | 1.44× faster |
| integer subtract | 1,024 elements, int64 | 661.4 | 453.6 | 1.46× faster |
| Output reuse: multiply | 512 × 3, float64 | 990.7 | 670.2 | 1.48× faster |
| Output reuse: power | 8 × 3, float64 | 1,020.2 | 685.8 | 1.49× faster |
| sqrt out | 512 elements | 781.3 | 525.0 | 1.49× faster |
| Output reuse: tan | 8 × 3, float64 | 544.2 | 365.4 | 1.49× faster |
| float64 | scalar 3 | 134.7 | 90.4 | 1.49× faster |
| Output reuse: subtract | 512 × 3, float64 | 993.8 | 666.9 | 1.49× faster |
| Output reuse: arccos | 8 × 3, float64 | 550.5 | 369.4 | 1.49× faster |
| Output reuse: floor divide | 8 × 3, float64 | 832.9 | 556.5 | 1.50× faster |
| abs | 1,024 elements | 578.4 | 384.3 | 1.51× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,257.5 | 2,161.5 | 1.51× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,408.5 | 934.0 | 1.51× faster |
| Output reuse: abs | 512 × 3, float64 | 798.8 | 529.2 | 1.51× faster |
| Arguments: stack axis | 512 × 3, float64 | 5,260.1 | 3,467.7 | 1.52× faster |
| integer true divide | 1,024 elements, int64 | 2,362.3 | 1,548.5 | 1.53× faster |
| Output reuse: sin | 8 × 3, float64 | 543.0 | 355.4 | 1.53× faster |
| Output reuse: divmod | 8 × 3, float64 | 1,323.5 | 866.0 | 1.53× faster |
| integer divide | 1,024 elements, int64 | 2,375.2 | 1,547.8 | 1.53× faster |
| normalize | 1,024 elements | 2,626.0 | 1,706.2 | 1.54× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 844.3 | 548.5 | 1.54× faster |
| float64 | scalar 1,024 | 139.0 | 90.2 | 1.54× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 1,821.0 | 1,178.5 | 1.55× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,382.5 | 3,480.0 | 1.55× faster |
| absolute | 1,024 elements | 595.5 | 384.8 | 1.55× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 5,099.0 | 3,289.5 | 1.55× faster |
| empty | 3 elements | 167.6 | 107.4 | 1.56× faster |
| iterable | 3 elements | 132.0 | 84.2 | 1.57× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,407.0 | 3,438.5 | 1.57× faster |
| zeros | 3 elements | 170.8 | 108.3 | 1.58× faster |
| integer operator.subtract | 1,024 elements, int64 | 682.1 | 431.3 | 1.58× faster |
| Output reuse: trunc | 512 × 3, float64 | 772.6 | 488.4 | 1.58× faster |
| integer operator.true divide | 1,024 elements, int64 | 2,441.9 | 1,539.4 | 1.59× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 1,090.5 | 682.5 | 1.60× faster |
| Arguments: empty like shape | 8 × 3, float64 | 391.8 | 244.3 | 1.60× faster |
| Output reuse: log | 8 × 3, float64 | 502.3 | 313.1 | 1.60× faster |
| Array method: min | 1,024 elements | 708.9 | 441.8 | 1.60× faster |
| Arguments: round decimals | 8 × 3, float64 | 2,101.3 | 1,307.7 | 1.61× faster |
| nvarray | 3 elements | 169.6 | 105.3 | 1.61× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 5,273.0 | 3,273.0 | 1.61× faster |
| Output reuse: remainder | 8 × 3, float64 | 804.5 | 498.3 | 1.61× faster |
| iterable | 1,024 elements | 134.8 | 83.3 | 1.62× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 4,392.5 | 2,713.5 | 1.62× faster |
| add | 3 elements | 370.1 | 228.3 | 1.62× faster |
| Array protocol: unpickle | 1,024 int64 elements | 3,276.3 | 2,019.9 | 1.62× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 5,240.5 | 3,230.0 | 1.62× faster |
| Output reuse: right shift | 512 × 3, int64 | 1,211.0 | 746.2 | 1.62× faster |
| in-place floor divide | 1,024 elements | 2,061.0 | 1,269.5 | 1.62× faster |
| trunc | 1,024 elements | 639.0 | 393.6 | 1.62× faster |
| random.rand | 1,024 elements | 6,224.5 | 3,808.2 | 1.63× faster |
| Output reuse: exp | 8 × 3, float64 | 499.8 | 305.1 | 1.64× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 873.0 | 531.0 | 1.64× faster |
| Output reuse: clip | 512 × 3, float64 | 2,464.9 | 1,497.4 | 1.65× faster |
| not equal | 1,024 elements | 566.3 | 343.8 | 1.65× faster |
| log | 1,024 elements | 6,061.1 | 3,678.4 | 1.65× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 874.0 | 529.5 | 1.65× faster |
| where(condition): 1d | 8 elements | 374.2 | 226.1 | 1.66× faster |
| Output reuse: isnan | 512 × 3, float64 | 642.4 | 388.0 | 1.66× faster |
| Output reuse: log | 512 × 3, float64 | 8,827.5 | 5,295.2 | 1.67× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 1,533.5 | 919.5 | 1.67× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,191.0 | 709.5 | 1.68× faster |
| integer add | 1,024 elements, int64 | 666.6 | 396.3 | 1.68× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,412.0 | 838.5 | 1.68× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 4,921.0 | 2,911.5 | 1.69× faster |
| in-place power | 1,024 elements | 810.0 | 479.0 | 1.69× faster |
| Output reuse: invert | 512 × 3, int64 | 684.9 | 404.9 | 1.69× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 17,176.5 | 10,149.0 | 1.69× faster |
| zeros | 1,024 elements | 316.7 | 187.1 | 1.69× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,648.5 | 2,730.0 | 1.70× faster |
| Array protocol: unpickle | 3 int64 elements | 2,739.7 | 1,607.9 | 1.70× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,422.5 | 833.0 | 1.71× faster |
| ndim | 3 elements | 182.6 | 106.7 | 1.71× faster |
| ndim | 1,024 elements | 181.8 | 106.0 | 1.72× faster |
| Arguments: stack dtype | 512 × 3, float64 | 3,781.9 | 2,200.7 | 1.72× faster |
| nvarray | 1,024 elements | 292.3 | 169.6 | 1.72× faster |
| isinf | 1,024 elements | 592.2 | 343.5 | 1.72× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 982.0 | 569.5 | 1.72× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,593.0 | 922.5 | 1.73× faster |
| less equal | 1,024 elements | 549.4 | 317.4 | 1.73× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,662.0 | 2,676.5 | 1.74× faster |
| exp | 1,024 elements | 6,000.8 | 3,439.7 | 1.74× faster |
| multiply | 3 elements | 369.5 | 211.6 | 1.75× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 986.0 | 563.5 | 1.75× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,350.5 | 1,909.5 | 1.75× faster |
| Output reuse: exp | 512 × 3, float64 | 8,683.3 | 4,935.2 | 1.76× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,451.5 | 824.5 | 1.76× faster |
| empty like | 3 elements | 280.7 | 159.0 | 1.77× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,274.5 | 1,850.0 | 1.77× faster |
| signbit | 1,024 elements | 538.2 | 303.6 | 1.77× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,465.0 | 826.0 | 1.77× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,022.9 | 576.4 | 1.77× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,460.0 | 822.0 | 1.78× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 16,986.5 | 9,560.0 | 1.78× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 452.6 | 254.6 | 1.78× faster |
| var | 1,024 elements | 10,595.0 | 5,957.8 | 1.78× faster |
| greater | 1,024 elements | 567.7 | 319.0 | 1.78× faster |
| Array method: max | 1,024 elements | 716.4 | 401.7 | 1.78× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,405.0 | 786.5 | 1.79× faster |
| Output reuse: arctan | 8 × 3, float64 | 507.8 | 283.7 | 1.79× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,372.0 | 766.5 | 1.79× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 1,638.0 | 913.0 | 1.79× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 8,952.5 | 4,989.5 | 1.79× faster |
| Arguments: empty like shape | 512 × 3, float64 | 441.3 | 245.9 | 1.79× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 448.3 | 249.8 | 1.79× faster |
| vector norm: ord=2, axis=0 | 512 elements | 2,421.9 | 1,348.0 | 1.80× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,430.0 | 794.5 | 1.80× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,666.5 | 924.0 | 1.80× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 8,914.5 | 4,941.5 | 1.80× faster |
| Output reuse: negative | 512 × 3, float64 | 760.7 | 421.3 | 1.81× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,019.5 | 564.5 | 1.81× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,414.5 | 782.5 | 1.81× faster |
| Output reuse: add | 512 × 3, float64 | 1,020.3 | 564.3 | 1.81× faster |
| Arguments: bincount weights | 8 elements | 503.8 | 278.6 | 1.81× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,389.0 | 767.0 | 1.81× faster |
| sinh | 3 elements | 397.1 | 219.1 | 1.81× faster |
| empty | 1,024 elements | 218.3 | 120.3 | 1.81× faster |
| greater equal | 1,024 elements | 574.8 | 316.2 | 1.82× faster |
| fabs | 3 elements | 361.8 | 197.9 | 1.83× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,418.0 | 775.5 | 1.83× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 379.0 | 207.2 | 1.83× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 940.5 | 514.0 | 1.83× faster |
| fromiter | 3 elements | 537.5 | 293.5 | 1.83× faster |
| array | 3 elements | 346.8 | 189.0 | 1.83× faster |
| Output reuse: signbit | 512 × 3, float64 | 615.8 | 335.4 | 1.84× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,286.5 | 1,788.5 | 1.84× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,302.0 | 708.5 | 1.84× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,256.5 | 682.0 | 1.84× faster |
| Array method: copy | 3 elements | 243.6 | 132.2 | 1.84× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,429.5 | 775.0 | 1.84× faster |
| less | 1,024 elements | 584.3 | 316.7 | 1.84× faster |
| subtract | 3 elements | 378.2 | 204.7 | 1.85× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 2,196.0 | 1,188.5 | 1.85× faster |
| arcsinh | 3 elements | 403.3 | 218.1 | 1.85× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 686.5 | 371.0 | 1.85× faster |
| concatenate | 1,024 elements | 1,022.9 | 552.5 | 1.85× faster |
| Output reuse: log2 | 8 × 3, float64 | 534.7 | 288.8 | 1.85× faster |
| var | 3 elements | 8,942.6 | 4,823.7 | 1.85× faster |
| Array method: flatten | 3 elements | 248.3 | 133.9 | 1.85× faster |
| Output reuse: concatenate | 8 × 3, float64 | 775.7 | 418.3 | 1.85× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 17,533.5 | 9,455.0 | 1.85× faster |
| Arguments: fromiter count | 8 Python integers | 690.1 | 371.0 | 1.86× faster |
| size | 3 elements | 228.1 | 122.6 | 1.86× faster |
| 2D vector addition | pre-existing rows | 399.3 | 214.4 | 1.86× faster |
| 3D vector addition | pre-existing rows | 399.6 | 214.2 | 1.87× faster |
| Array method: all | 1,024 elements | 1,283.7 | 685.8 | 1.87× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,108.5 | 590.5 | 1.88× faster |
| size | 1,024 elements | 226.9 | 120.8 | 1.88× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,150.0 | 611.0 | 1.88× faster |
| integer operator.add | 1,024 elements, int64 | 704.3 | 373.9 | 1.88× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 25,317.4 | 13,434.5 | 1.88× faster |
| Output reuse: isinf | 512 × 3, float64 | 676.9 | 359.1 | 1.88× faster |
| frombuffer.writable | 1,024 elements | 237.7 | 126.1 | 1.89× faster |
| Output reuse: log1p | 8 × 3, float64 | 564.4 | 299.4 | 1.89× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 4,656.0 | 2,467.5 | 1.89× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,745.0 | 1,454.0 | 1.89× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 701.0 | 371.0 | 1.89× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,095.0 | 579.5 | 1.89× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,819.5 | 1,491.0 | 1.89× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 25,465.0 | 13,462.2 | 1.89× faster |
| bincount | 3 elements | 367.7 | 194.3 | 1.89× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 3,906.0 | 2,063.0 | 1.89× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 2,220.0 | 1,172.5 | 1.89× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,381.0 | 727.5 | 1.90× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 3,855.0 | 2,030.5 | 1.90× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,313.0 | 691.5 | 1.90× faster |
| squared distance | 1,024 elements | 1,587.5 | 835.8 | 1.90× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 778.4 | 409.2 | 1.90× faster |
| where | 1,024 elements | 1,714.6 | 900.8 | 1.90× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 21,369.5 | 11,226.5 | 1.90× faster |
| arctan2 | 3 elements | 402.1 | 211.2 | 1.90× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,470.0 | 771.0 | 1.91× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 2,273.5 | 1,191.1 | 1.91× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 26,031.1 | 13,604.0 | 1.91× faster |
| Output reuse: arcsin | 8 × 3, float64 | 545.6 | 284.7 | 1.92× faster |
| frombuffer.writable | 3 elements | 244.8 | 127.6 | 1.92× faster |
| equal | 1,024 elements | 601.0 | 313.1 | 1.92× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,535.5 | 799.5 | 1.92× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 1,019.5 | 530.5 | 1.92× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 716.5 | 372.5 | 1.92× faster |
| operator.divmod | 3 elements | 934.0 | 485.5 | 1.92× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 6,687.0 | 3,474.5 | 1.92× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 964.2 | 500.1 | 1.93× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,158.5 | 600.0 | 1.93× faster |
| Output reuse: isfinite | 512 × 3, float64 | 696.9 | 360.9 | 1.93× faster |
| interp.periodic | 1,024 elements | 38,372.3 | 19,856.3 | 1.93× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 21,988.0 | 11,373.5 | 1.93× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 6,735.0 | 3,476.0 | 1.94× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 2,257.5 | 1,164.5 | 1.94× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,163.5 | 600.0 | 1.94× faster |
| Output reuse: expm1 | 8 × 3, float64 | 545.6 | 281.0 | 1.94× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,042.5 | 2,080.5 | 1.94× faster |
| rint | 3 elements | 362.6 | 186.5 | 1.94× faster |
| integer add | 3 elements, int64 | 363.2 | 186.6 | 1.95× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,485.5 | 761.0 | 1.95× faster |
| logical xor | 3 elements | 374.1 | 191.4 | 1.95× faster |
| Array protocol: pickle | 1,024 int64 elements | 4,750.3 | 2,425.6 | 1.96× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,337.0 | 682.5 | 1.96× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 21,204.0 | 10,811.5 | 1.96× faster |
| expm1 | 3 elements | 376.3 | 191.8 | 1.96× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,532.0 | 1,799.0 | 1.96× faster |
| where(condition): 2d | 8 × 2 | 658.7 | 335.5 | 1.96× faster |
| Output reuse: rint | 512 × 3, float64 | 760.7 | 387.2 | 1.96× faster |
| where(condition): 1d | 512 elements | 1,446.3 | 735.6 | 1.97× faster |
| Arguments: tobytes order | 512 × 3, float64 | 884.2 | 449.7 | 1.97× faster |
| log1p | 3 elements | 385.1 | 195.8 | 1.97× faster |
| 2D vector component-wise multiplication | pre-existing rows | 399.4 | 203.0 | 1.97× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 3,180.0 | 1,616.0 | 1.97× faster |
| sin out | 8 elements | 426.9 | 216.5 | 1.97× faster |
| 3D vector component-wise multiplication | pre-existing rows | 399.6 | 202.6 | 1.97× faster |
| squeeze | 1 × 16 × 64 | 293.1 | 148.3 | 1.98× faster |
| column stack | 1,024 elements | 2,627.4 | 1,329.3 | 1.98× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 8,636.5 | 4,363.0 | 1.98× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 501.7 | 253.2 | 1.98× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,206.5 | 608.5 | 1.98× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,288.0 | 649.0 | 1.98× faster |
| Arguments: sort descending | 512 × 3, float64 | 11,620.5 | 5,848.7 | 1.99× faster |
| log | 3 elements | 375.4 | 188.8 | 1.99× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,270.5 | 1,644.0 | 1.99× faster |
| rint | 1,024 elements | 664.0 | 333.7 | 1.99× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,178.0 | 591.0 | 1.99× faster |
| random.uniform | 1,024 elements | 7,832.4 | 3,928.4 | 1.99× faster |
| log10 | 3 elements | 387.4 | 194.2 | 1.99× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 4,697.5 | 2,353.0 | 2.00× faster |
| 2D vector subtraction | pre-existing rows | 396.3 | 198.2 | 2.00× faster |
| logical or | 3 elements | 378.0 | 189.0 | 2.00× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,911.5 | 1,455.5 | 2.00× faster |
| radians | 3 elements | 327.5 | 163.7 | 2.00× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 526.2 | 263.0 | 2.00× faster |
| deg2rad | 3 elements | 328.2 | 164.0 | 2.00× faster |
| arcsin | 3 elements | 373.8 | 186.7 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 790.0 | 394.5 | 2.00× faster |
| 3D vector subtraction | pre-existing rows | 396.9 | 197.9 | 2.01× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 20,149.0 | 10,045.5 | 2.01× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,577.0 | 786.0 | 2.01× faster |
| Output reuse: radians | 8 × 3, float64 | 397.9 | 197.9 | 2.01× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,197.0 | 2,086.5 | 2.01× faster |
| arctan | 3 elements | 375.6 | 186.7 | 2.01× faster |
| divide | 3 elements | 357.5 | 177.7 | 2.01× faster |
| fmin | 1,024 elements | 748.3 | 371.9 | 2.01× faster |
| Output reuse: log10 | 8 × 3, float64 | 592.3 | 294.1 | 2.01× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 989.0 | 490.5 | 2.02× faster |
| true divide | 3 elements | 358.0 | 177.1 | 2.02× faster |
| log2 | 3 elements | 376.3 | 185.9 | 2.02× faster |
| integer less | 1,024 elements, int64 | 673.0 | 332.3 | 2.03× faster |
| integer multiply | 3 elements, int64 | 363.8 | 179.6 | 2.03× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 6,834.5 | 3,372.5 | 2.03× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 21,679.5 | 10,693.0 | 2.03× faster |
| empty like | 1,024 elements | 319.0 | 157.3 | 2.03× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 3,172.0 | 1,562.5 | 2.03× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 9,008.5 | 4,436.5 | 2.03× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 3,514.5 | 1,729.0 | 2.03× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,464.5 | 1,703.0 | 2.03× faster |
| integer greater | 1,024 elements, int64 | 674.0 | 330.3 | 2.04× faster |
| integer less equal | 1,024 elements, int64 | 674.4 | 330.4 | 2.04× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,113.0 | 1,524.5 | 2.04× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 1,435.0 | 702.6 | 2.04× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 2,000.5 | 978.5 | 2.04× faster |
| cumprod | 1,024 elements | 5,184.7 | 2,535.7 | 2.04× faster |
| integer divmod | 3 elements, int64 | 933.3 | 455.3 | 2.05× faster |
| fmin.different | 1,024 elements | 705.7 | 344.1 | 2.05× faster |
| fmax | 1,024 elements | 753.8 | 367.4 | 2.05× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 3,695.0 | 1,800.5 | 2.05× faster |
| integer remainder | 3 elements, int64 | 385.6 | 187.8 | 2.05× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,049.5 | 1,485.0 | 2.05× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,781.5 | 1,354.0 | 2.05× faster |
| signbit | 3 elements | 364.7 | 177.4 | 2.06× faster |
| integer mod | 3 elements, int64 | 385.9 | 187.7 | 2.06× faster |
| Output reuse: divide | 8 × 3, float64 | 627.8 | 305.2 | 2.06× faster |
| Output reuse: greater equal | 512 × 3, float64 | 839.5 | 407.4 | 2.06× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,995.5 | 1,451.5 | 2.06× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,174.5 | 568.0 | 2.07× faster |
| integer greater equal | 1,024 elements, int64 | 681.5 | 329.4 | 2.07× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 21,177.5 | 10,225.5 | 2.07× faster |
| Arguments: argsort descending | 512 × 3, float64 | 12,401.5 | 5,984.1 | 2.07× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 21,884.0 | 10,552.5 | 2.07× faster |
| rad2deg | 3 elements | 329.5 | 158.8 | 2.07× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,183.5 | 569.0 | 2.08× faster |
| Output reuse: subtract | 8 × 3, float64 | 606.3 | 291.4 | 2.08× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,241.5 | 596.0 | 2.08× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,388.5 | 666.5 | 2.08× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 881.5 | 423.0 | 2.08× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 21,592.0 | 10,355.5 | 2.09× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,416.0 | 679.0 | 2.09× faster |
| Array method: flatten | 1,024 elements | 418.9 | 200.7 | 2.09× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 643.0 | 308.0 | 2.09× faster |
| Array method: astype | 3 elements | 310.0 | 148.4 | 2.09× faster |
| frombuffer | 1,024 elements | 247.6 | 118.4 | 2.09× faster |
| degrees | 3 elements | 329.9 | 157.6 | 2.09× faster |
| invert | 1,024 elements | 558.7 | 266.6 | 2.10× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,160.0 | 553.5 | 2.10× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,159.0 | 553.0 | 2.10× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,356.5 | 2,076.0 | 2.10× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 656.0 | 312.5 | 2.10× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,503.0 | 2,144.0 | 2.10× faster |
| integer subtract | 3 elements, int64 | 362.2 | 172.4 | 2.10× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,973.0 | 1,414.5 | 2.10× faster |
| frombuffer | 3 elements | 248.7 | 118.2 | 2.10× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 4,040.0 | 1,920.0 | 2.10× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,159.5 | 551.0 | 2.10× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,896.3 | 900.9 | 2.10× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,269.5 | 602.0 | 2.11× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,238.5 | 587.0 | 2.11× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,794.0 | 849.5 | 2.11× faster |
| right shift | 3 elements | 363.6 | 172.1 | 2.11× faster |
| integer operator.less | 1,024 elements, int64 | 698.9 | 330.4 | 2.12× faster |
| Output reuse: multiply | 8 × 3, float64 | 615.1 | 290.6 | 2.12× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 798.5 | 376.5 | 2.12× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,186.0 | 559.0 | 2.12× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,262.0 | 594.0 | 2.12× faster |
| integer operator.greater equal | 1,024 elements, int64 | 703.4 | 330.9 | 2.13× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,505.5 | 2,119.5 | 2.13× faster |
| integer operator.less equal | 1,024 elements, int64 | 701.4 | 329.8 | 2.13× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 3,093.6 | 1,452.4 | 2.13× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,545.0 | 2,133.5 | 2.13× faster |
| integer floor divide | 3 elements, int64 | 385.4 | 180.9 | 2.13× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 657.5 | 308.0 | 2.13× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 1,404.5 | 657.7 | 2.14× faster |
| bitwise not | 1,024 elements | 569.0 | 266.2 | 2.14× faster |
| Arguments: astype dtype | 8 × 3, float64 | 348.0 | 162.8 | 2.14× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 3,938.9 | 1,841.8 | 2.14× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 407.5 | 190.5 | 2.14× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 398.0 | 186.0 | 2.14× faster |
| Output reuse: add | 8 × 3, float64 | 639.5 | 298.8 | 2.14× faster |
| copy | 3 elements | 431.1 | 201.2 | 2.14× faster |
| integer operator.greater | 1,024 elements, int64 | 698.3 | 325.9 | 2.14× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,257.5 | 586.5 | 2.14× faster |
| isinf | 3 elements | 379.0 | 176.7 | 2.14× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,661.5 | 2,172.0 | 2.15× faster |
| power | 1,024 elements | 16,771.3 | 7,807.7 | 2.15× faster |
| bitwise invert | 1,024 elements | 572.3 | 266.1 | 2.15× faster |
| integer greater | 3 elements, int64 | 368.0 | 171.1 | 2.15× faster |
| pow | 1,024 elements | 16,791.4 | 7,805.0 | 2.15× faster |
| isnan | 3 elements | 378.0 | 175.7 | 2.15× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 891.0 | 414.0 | 2.15× faster |
| diff | 1,024 elements | 2,128.5 | 987.9 | 2.15× faster |
| exp | 3 elements | 402.2 | 186.6 | 2.16× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,321.5 | 1,540.0 | 2.16× faster |
| left shift | 3 elements | 368.8 | 170.8 | 2.16× faster |
| Arguments: transpose axes | 8 × 3, float64 | 472.1 | 218.6 | 2.16× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 843.0 | 390.0 | 2.16× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 19,127.0 | 8,845.0 | 2.16× faster |
| Arguments: transpose axes | 512 × 3, float64 | 470.3 | 217.4 | 2.16× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,244.0 | 575.0 | 2.16× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,197.5 | 553.0 | 2.17× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,344.0 | 1,544.0 | 2.17× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 4,151.0 | 1,916.0 | 2.17× faster |
| take | 1,024 elements | 2,306.8 | 1,064.7 | 2.17× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,681.0 | 1,698.5 | 2.17× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,130.5 | 1,443.5 | 2.17× faster |
| Array method: copy | 1,024 elements | 418.6 | 193.0 | 2.17× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 789.5 | 364.0 | 2.17× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,258.5 | 579.5 | 2.17× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 3,331.5 | 1,534.0 | 2.17× faster |
| Arguments: interp period | 512 elements | 16,360.2 | 7,530.3 | 2.17× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 19,062.5 | 8,754.5 | 2.18× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 1,755.5 | 804.0 | 2.18× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 18,149.5 | 8,305.5 | 2.19× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 399.5 | 182.5 | 2.19× faster |
| hypot | 3 elements | 376.7 | 171.6 | 2.20× faster |
| Output reuse: concatenate | 512 × 3, float64 | 5,484.0 | 2,497.2 | 2.20× faster |
| Output reuse: greater | 512 × 3, float64 | 879.0 | 400.2 | 2.20× faster |
| integer pow | 3 elements, int64 | 382.3 | 174.0 | 2.20× faster |
| bitwise xor | 1,024 elements | 691.5 | 314.7 | 2.20× faster |
| integer equal | 1,024 elements, int64 | 601.5 | 273.7 | 2.20× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,844.0 | 2,204.0 | 2.20× faster |
| integer power | 3 elements, int64 | 382.9 | 174.0 | 2.20× faster |
| isfinite | 3 elements | 386.1 | 175.3 | 2.20× faster |
| arcsinh | 1,024 elements | 16,998.9 | 7,716.2 | 2.20× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 7,691.0 | 3,490.0 | 2.20× faster |
| bitwise xor | 3 elements | 363.9 | 165.1 | 2.20× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 3,461.5 | 1,568.5 | 2.21× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 808.5 | 365.5 | 2.21× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,811.5 | 1,719.5 | 2.22× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,751.5 | 2,141.5 | 2.22× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 7,661.5 | 3,453.0 | 2.22× faster |
| floor | 3 elements | 338.4 | 152.4 | 2.22× faster |
| searchsorted | 1,024 elements | 13,678.3 | 6,151.6 | 2.22× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 50,130.0 | 22,539.5 | 2.22× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,247.0 | 560.5 | 2.22× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,334.0 | 1,945.5 | 2.23× faster |
| Arguments: take clip | 512 × 3, float64 | 2,443.3 | 1,095.8 | 2.23× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,246.5 | 1,455.0 | 2.23× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 3,115.5 | 1,396.0 | 2.23× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,279.5 | 573.0 | 2.23× faster |
| concatenate | 3 elements | 587.2 | 262.8 | 2.23× faster |
| bitwise and | 3 elements | 363.8 | 162.7 | 2.24× faster |
| ceil | 3 elements | 338.9 | 151.5 | 2.24× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 50,474.0 | 22,560.0 | 2.24× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,297.0 | 1,473.5 | 2.24× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 4,313.5 | 1,926.0 | 2.24× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 728.0 | 325.0 | 2.24× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,243.0 | 554.5 | 2.24× faster |
| bitwise or | 3 elements | 364.2 | 162.4 | 2.24× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,823.5 | 2,150.0 | 2.24× faster |
| tan | 3 elements | 342.1 | 152.4 | 2.24× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,891.5 | 1,288.0 | 2.24× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 739.0 | 329.0 | 2.25× faster |
| integer multiply | 1,024 elements, int64 | 747.3 | 332.2 | 2.25× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,065.5 | 473.5 | 2.25× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,208.0 | 536.5 | 2.25× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,233.5 | 547.5 | 2.25× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 412.5 | 183.0 | 2.25× faster |
| argmax | 1,024 elements | 1,164.8 | 516.2 | 2.26× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,576.5 | 698.5 | 2.26× faster |
| integer operator.remainder | 3 elements, int64 | 406.4 | 180.0 | 2.26× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,248.0 | 552.0 | 2.26× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,701.0 | 1,194.0 | 2.26× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 3,869.0 | 1,710.0 | 2.26× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 819.5 | 362.0 | 2.26× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 4,545.0 | 2,006.5 | 2.27× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 873.5 | 385.5 | 2.27× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,191.0 | 525.0 | 2.27× faster |
| Output reuse: vecdot | 8 × 3, float64 | 882.5 | 388.5 | 2.27× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,781.0 | 1,224.0 | 2.27× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 4,551.5 | 2,003.0 | 2.27× faster |
| integer abs | 1,024 elements, int64 | 596.1 | 262.3 | 2.27× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 3,593.0 | 1,580.0 | 2.27× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 17,259.5 | 7,577.5 | 2.28× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,106.5 | 485.5 | 2.28× faster |
| integer not equal | 1,024 elements, int64 | 625.0 | 273.9 | 2.28× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,244.0 | 544.0 | 2.29× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 12,351.5 | 5,400.5 | 2.29× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 18,268.0 | 7,987.0 | 2.29× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 16,989.5 | 7,425.0 | 2.29× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 17,038.0 | 7,439.0 | 2.29× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 25,805.0 | 11,265.5 | 2.29× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 19,349.5 | 8,444.0 | 2.29× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 701.7 | 306.1 | 2.29× faster |
| integer absolute | 1,024 elements, int64 | 601.4 | 262.1 | 2.29× faster |
| integer operator.add | 3 elements, int64 | 396.6 | 172.7 | 2.30× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,139.5 | 496.0 | 2.30× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 417.0 | 181.5 | 2.30× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 886.0 | 385.5 | 2.30× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,874.0 | 814.0 | 2.30× faster |
| cos | 3 elements | 342.4 | 148.7 | 2.30× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 763.5 | 331.5 | 2.30× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,416.5 | 1,916.0 | 2.31× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 2,174.8 | 942.6 | 2.31× faster |
| integer operator.equal | 1,024 elements, int64 | 629.6 | 272.7 | 2.31× faster |
| Output reuse: logical not | 8 × 3, float64 | 398.7 | 172.6 | 2.31× faster |
| integer operator.multiply | 3 elements, int64 | 393.6 | 170.3 | 2.31× faster |
| sqrt out | 8 elements | 367.8 | 159.1 | 2.31× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,715.5 | 1,174.5 | 2.31× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 421.5 | 182.0 | 2.32× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 872.9 | 376.2 | 2.32× faster |
| divmod | 3 elements | 896.8 | 386.2 | 2.32× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,345.0 | 579.0 | 2.32× faster |
| add | 1,024 elements | 737.8 | 317.6 | 2.32× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 19,537.5 | 8,410.0 | 2.32× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 711.5 | 306.1 | 2.32× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,785.5 | 1,197.5 | 2.33× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,393.5 | 599.0 | 2.33× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,382.0 | 1,453.0 | 2.33× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 19,352.5 | 8,313.5 | 2.33× faster |
| Output reuse: isposinf | 512 × 3, float64 | 2,521.1 | 1,082.9 | 2.33× faster |
| 3D vector component-wise division | pre-existing rows | 386.4 | 165.9 | 2.33× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,809.5 | 1,633.0 | 2.33× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,262.5 | 540.0 | 2.34× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 17,454.0 | 7,458.5 | 2.34× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 1,088.5 | 465.0 | 2.34× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 19,745.5 | 8,434.0 | 2.34× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,168.0 | 1,779.5 | 2.34× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,197.0 | 511.0 | 2.34× faster |
| sin | 3 elements | 342.0 | 146.0 | 2.34× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 26,509.4 | 11,312.7 | 2.34× faster |
| 2D vector component-wise division | pre-existing rows | 386.0 | 164.7 | 2.34× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 664.5 | 283.5 | 2.34× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 26,280.5 | 11,201.0 | 2.35× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 5,158.3 | 2,196.6 | 2.35× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 18,306.5 | 7,786.0 | 2.35× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 581.3 | 247.2 | 2.35× faster |
| copysign | 3 elements | 401.8 | 170.5 | 2.36× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,830.5 | 2,048.5 | 2.36× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 16,367.0 | 6,939.0 | 2.36× faster |
| operator.right shift | 3 elements | 392.6 | 166.4 | 2.36× faster |
| Arguments: tobytes order | 8 × 3, float64 | 372.8 | 158.0 | 2.36× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,080.0 | 457.5 | 2.36× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,387.0 | 587.0 | 2.36× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,286.5 | 544.0 | 2.36× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,895.0 | 800.5 | 2.37× faster |
| bitwise and | 1,024 elements | 693.9 | 292.8 | 2.37× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 16,978.0 | 7,163.5 | 2.37× faster |
| Output reuse: equal | 512 × 3, float64 | 846.9 | 357.1 | 2.37× faster |
| integer operator.invert | 1,024 elements, int64 | 610.3 | 257.3 | 2.37× faster |
| arccos | 3 elements | 337.6 | 142.3 | 2.37× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,333.0 | 561.5 | 2.37× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 679.0 | 286.0 | 2.37× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 25,199.5 | 10,610.0 | 2.38× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,795.0 | 1,176.5 | 2.38× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,903.5 | 2,063.5 | 2.38× faster |
| Output reuse: less equal | 512 × 3, float64 | 858.1 | 361.0 | 2.38× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 24,795.0 | 10,421.0 | 2.38× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,901.5 | 1,219.0 | 2.38× faster |
| Output reuse: not equal | 512 × 3, float64 | 856.2 | 359.6 | 2.38× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,087.5 | 456.5 | 2.38× faster |
| Output reuse: sign | 8 × 3, float64 | 402.4 | 168.9 | 2.38× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 893.5 | 375.0 | 2.38× faster |
| bitwise or | 1,024 elements | 691.6 | 290.2 | 2.38× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,811.0 | 1,598.5 | 2.38× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 2,419.0 | 1,014.5 | 2.38× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 25,368.5 | 10,631.5 | 2.39× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 17,017.5 | 7,131.0 | 2.39× faster |
| atleast 1d | 1,024 elements | 243.6 | 101.9 | 2.39× faster |
| copy | 1,024 elements | 639.7 | 267.5 | 2.39× faster |
| operator.xor | 1,024 elements | 692.0 | 289.3 | 2.39× faster |
| Array protocol: pickle | 3 int64 elements | 4,233.7 | 1,769.9 | 2.39× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 1,857.0 | 776.0 | 2.39× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 7,994.5 | 3,340.0 | 2.39× faster |
| Output reuse: less | 512 × 3, float64 | 866.0 | 361.8 | 2.39× faster |
| integer operator.subtract | 3 elements, int64 | 393.5 | 164.3 | 2.40× faster |
| atleast 2d | 3 elements | 468.1 | 195.2 | 2.40× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 4,269.5 | 1,780.0 | 2.40× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,852.0 | 1,189.0 | 2.40× faster |
| logical and | 3 elements | 377.9 | 157.5 | 2.40× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 1,291.0 | 538.0 | 2.40× faster |
| integer less equal | 3 elements, int64 | 366.2 | 152.6 | 2.40× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 1,285.0 | 535.0 | 2.40× faster |
| isscalar | 1,024 elements | 684.6 | 284.6 | 2.41× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 663.5 | 275.5 | 2.41× faster |
| integer less | 3 elements, int64 | 367.3 | 152.5 | 2.41× faster |
| integer not equal | 3 elements, int64 | 366.1 | 152.0 | 2.41× faster |
| logical not | 3 elements | 336.5 | 139.7 | 2.41× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,804.0 | 1,163.5 | 2.41× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,299.0 | 539.0 | 2.41× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 19,090.5 | 7,919.5 | 2.41× faster |
| atleast 1d | 3 elements | 244.5 | 101.4 | 2.41× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 3,402.0 | 1,410.0 | 2.41× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,179.5 | 1,732.0 | 2.41× faster |
| vstack | 1,024 elements | 2,349.9 | 973.8 | 2.41× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,292.5 | 535.5 | 2.41× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,852.5 | 767.0 | 2.42× faster |
| atleast 2d | 1,024 elements | 470.6 | 194.8 | 2.42× faster |
| unique: return counts | 512 elements | 12,109.0 | 5,011.4 | 2.42× faster |
| integer equal | 3 elements, int64 | 367.4 | 152.0 | 2.42× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,100.0 | 1,696.0 | 2.42× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,313.5 | 543.0 | 2.42× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,087.0 | 449.0 | 2.42× faster |
| nonzero | 3 elements | 522.2 | 215.7 | 2.42× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,022.5 | 1,661.5 | 2.42× faster |
| invert | 3 elements | 330.0 | 136.3 | 2.42× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 7,980.5 | 3,295.5 | 2.42× faster |
| bitwise not | 3 elements | 329.9 | 136.2 | 2.42× faster |
| bitwise invert | 3 elements | 330.2 | 136.3 | 2.42× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 1,054.0 | 434.5 | 2.43× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 18,902.5 | 7,791.0 | 2.43× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 18,178.0 | 7,485.0 | 2.43× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,416.0 | 583.0 | 2.43× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,078.5 | 444.0 | 2.43× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,808.1 | 744.2 | 2.43× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 24,367.0 | 10,027.0 | 2.43× faster |
| integer operator.absolute | 1,024 elements, int64 | 617.3 | 254.0 | 2.43× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,689.5 | 2,340.5 | 2.43× faster |
| integer positive | 3 elements, int64 | 327.9 | 134.8 | 2.43× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,058.5 | 435.0 | 2.43× faster |
| integer greater equal | 3 elements, int64 | 368.9 | 151.6 | 2.43× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,783.0 | 1,552.5 | 2.44× faster |
| Arguments: stack dtype | 8 × 3, float64 | 2,114.3 | 866.6 | 2.44× faster |
| Output reuse: rint | 8 × 3, float64 | 374.4 | 153.4 | 2.44× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,356.0 | 555.5 | 2.44× faster |
| integer operator.not equal | 1,024 elements, int64 | 656.1 | 268.6 | 2.44× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,430.5 | 585.0 | 2.45× faster |
| operator.floordiv | 3 elements | 425.6 | 173.9 | 2.45× faster |
| transpose | 16 × 64 | 375.7 | 153.3 | 2.45× faster |
| not equal | 3 elements | 377.6 | 154.0 | 2.45× faster |
| Output reuse: left shift | 512 × 3, int64 | 1,143.2 | 465.1 | 2.46× faster |
| operator.left shift | 3 elements | 398.2 | 162.0 | 2.46× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,931.5 | 1,192.0 | 2.46× faster |
| integer operator.multiply | 1,024 elements, int64 | 803.2 | 326.5 | 2.46× faster |
| isscalar | 3 elements | 684.7 | 278.3 | 2.46× faster |
| Output reuse: floor | 8 × 3, float64 | 385.2 | 156.5 | 2.46× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 4,314.0 | 1,752.0 | 2.46× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 5,048.5 | 2,049.5 | 2.46× faster |
| unravel index | 3 elements | 785.1 | 318.5 | 2.46× faster |
| Output reuse: ceil | 8 × 3, float64 | 385.1 | 156.2 | 2.47× faster |
| less equal | 3 elements | 377.9 | 153.2 | 2.47× faster |
| greater equal | 3 elements | 378.0 | 153.2 | 2.47× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 4,397.0 | 1,782.0 | 2.47× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,299.5 | 526.5 | 2.47× faster |
| equal | 3 elements | 379.6 | 153.6 | 2.47× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 5,014.0 | 2,023.5 | 2.48× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,767.0 | 1,520.0 | 2.48× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 4,304.0 | 1,736.5 | 2.48× faster |
| where(condition): 2d | 512 × 2 | 5,450.1 | 2,198.7 | 2.48× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,042.5 | 420.5 | 2.48× faster |
| less | 3 elements | 379.0 | 152.7 | 2.48× faster |
| arcsin | 1,024 elements | 6,163.8 | 2,481.0 | 2.48× faster |
| copysign | 1,024 elements | 1,248.8 | 502.3 | 2.49× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 18,913.5 | 7,607.0 | 2.49× faster |
| Output reuse: sqrt | 8 × 3, float64 | 373.0 | 150.0 | 2.49× faster |
| reshape | 1,024 elements | 685.5 | 275.6 | 2.49× faster |
| positive | 3 elements | 335.2 | 134.7 | 2.49× faster |
| pow | 3 elements | 420.9 | 169.0 | 2.49× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,042.0 | 1,220.0 | 2.49× faster |
| logical and | 1,024 elements | 1,614.8 | 647.1 | 2.50× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,042.0 | 417.5 | 2.50× faster |
| count nonzero | 3 elements | 269.8 | 108.1 | 2.50× faster |
| in-place right shift | 1,024 elements | 1,350.5 | 541.0 | 2.50× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,314.5 | 2,128.5 | 2.50× faster |
| arctan | 1,024 elements | 6,196.5 | 2,479.2 | 2.50× faster |
| minimum | 1,024 elements | 714.6 | 285.5 | 2.50× faster |
| power | 3 elements | 421.6 | 168.4 | 2.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 876.5 | 350.0 | 2.50× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,216.0 | 485.5 | 2.50× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 838.2 | 334.3 | 2.51× faster |
| integer maximum | 3 elements, int64 | 374.8 | 149.3 | 2.51× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 4,320.5 | 1,721.0 | 2.51× faster |
| greater | 3 elements | 385.2 | 153.4 | 2.51× faster |
| diagonal | 32 × 32 | 614.0 | 244.5 | 2.51× faster |
| integer minimum | 3 elements, int64 | 377.3 | 150.2 | 2.51× faster |
| shape | 3 elements | 208.5 | 83.0 | 2.51× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,351.5 | 538.0 | 2.51× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,267.5 | 504.5 | 2.51× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,374.0 | 546.5 | 2.51× faster |
| transpose | 1 × 3 | 379.2 | 150.8 | 2.51× faster |
| shape | 1,024 elements | 207.5 | 82.5 | 2.52× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 26,093.5 | 10,368.0 | 2.52× faster |
| result type | 3 elements | 183.6 | 72.9 | 2.52× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,252.0 | 497.0 | 2.52× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 3,929.0 | 1,559.5 | 2.52× faster |
| operator.xor | 3 elements | 395.9 | 156.9 | 2.52× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1,206.5 | 478.0 | 2.52× faster |
| integer operator.power | 3 elements, int64 | 404.1 | 160.0 | 2.53× faster |
| random.randint | 1,024 elements | 11,556.7 | 4,574.9 | 2.53× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,032.0 | 408.5 | 2.53× faster |
| matmul | 1,024 elements | 840.8 | 332.7 | 2.53× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,331.5 | 2,109.0 | 2.53× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,194.0 | 2,054.5 | 2.53× faster |
| interp.unordered | 3 elements | 788.5 | 311.8 | 2.53× faster |
| integer operator.bitwise or | 3 elements, int64 | 394.2 | 155.8 | 2.53× faster |
| Output reuse: signbit | 8 × 3, float64 | 378.1 | 149.3 | 2.53× faster |
| integer operator.bitwise and | 3 elements, int64 | 394.5 | 155.7 | 2.53× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 22,649.0 | 8,938.5 | 2.53× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 24,480.0 | 9,654.5 | 2.54× faster |
| result type | 1,024 elements | 183.6 | 72.4 | 2.54× faster |
| around.decimals | 3 elements | 2,251.1 | 887.0 | 2.54× faster |
| Arguments: diff order axis | 512 × 3, float64 | 9,432.5 | 3,713.9 | 2.54× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,251.5 | 2,067.5 | 2.54× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 25,044.0 | 9,859.5 | 2.54× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,169.0 | 1,247.5 | 2.54× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 1,057.5 | 416.0 | 2.54× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,314.5 | 516.5 | 2.55× faster |
| integer abs | 3 elements, int64 | 330.2 | 129.7 | 2.55× faster |
| integer negative | 3 elements, int64 | 347.9 | 136.6 | 2.55× faster |
| log1p | 1,024 elements | 8,366.8 | 3,284.2 | 2.55× faster |
| sign | 3 elements | 351.0 | 137.7 | 2.55× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,158.0 | 1,238.5 | 2.55× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 24,356.0 | 9,546.0 | 2.55× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,087.0 | 426.0 | 2.55× faster |
| round.decimals | 3 elements | 2,261.1 | 884.7 | 2.56× faster |
| minimum | 3 elements | 381.9 | 149.4 | 2.56× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,334.0 | 1,695.0 | 2.56× faster |
| operator.right shift | 1,024 elements | 785.6 | 307.2 | 2.56× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,044.0 | 408.0 | 2.56× faster |
| maximum | 3 elements | 381.1 | 148.9 | 2.56× faster |
| Output reuse: invert | 8 × 3, int64 | 376.0 | 146.9 | 2.56× faster |
| maximum | 1,024 elements | 725.9 | 283.6 | 2.56× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 21,021.5 | 8,212.5 | 2.56× faster |
| integer absolute | 3 elements, int64 | 332.3 | 129.8 | 2.56× faster |
| frombuffer.offset | 1,024 elements | 478.0 | 186.6 | 2.56× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 1,096.5 | 428.0 | 2.56× faster |
| diagonal | 1 × 3 | 621.2 | 242.4 | 2.56× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 1,772.5 | 691.5 | 2.56× faster |
| fmax | 3 elements | 431.9 | 168.4 | 2.56× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 23,109.5 | 9,010.0 | 2.56× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,061.5 | 413.5 | 2.57× faster |
| Output reuse: arctan | 512 × 3, float64 | 8,921.8 | 3,474.6 | 2.57× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,080.0 | 1,196.5 | 2.57× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,342.0 | 2,075.0 | 2.57× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 3,938.5 | 1,527.0 | 2.58× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 18,039.0 | 6,985.0 | 2.58× faster |
| Output reuse: abs | 8 × 3, float64 | 387.2 | 149.8 | 2.58× faster |
| right shift | 1,024 elements | 805.5 | 311.6 | 2.59× faster |
| flip | 1,024 elements | 415.3 | 160.6 | 2.59× faster |
| Output reuse: negative | 8 × 3, float64 | 389.8 | 150.7 | 2.59× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,217.0 | 470.5 | 2.59× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,071.0 | 414.0 | 2.59× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 3,831.5 | 1,480.5 | 2.59× faster |
| fmin | 3 elements | 432.7 | 167.1 | 2.59× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,322.0 | 510.5 | 2.59× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 1,079.0 | 416.0 | 2.59× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 2,011.0 | 775.0 | 2.59× faster |
| Output reuse: positive | 8 × 3, float64 | 386.4 | 148.8 | 2.60× faster |
| interp | 3 elements | 790.3 | 303.7 | 2.60× faster |
| reshape | 3 elements | 673.2 | 258.6 | 2.60× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 692.5 | 266.0 | 2.60× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,182.0 | 454.0 | 2.60× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,399.5 | 2,073.0 | 2.60× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,422.5 | 1,311.5 | 2.61× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,288.5 | 493.5 | 2.61× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 1,044.5 | 399.5 | 2.61× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 18,204.5 | 6,961.0 | 2.62× faster |
| log2 | 1,024 elements | 7,383.6 | 2,823.3 | 2.62× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 661.5 | 252.5 | 2.62× faster |
| distance | 1,024 elements | 2,312.7 | 880.0 | 2.63× faster |
| sqrt | 3 elements | 327.5 | 124.6 | 2.63× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,375.0 | 522.5 | 2.63× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,325.0 | 1,263.0 | 2.63× faster |
| frombuffer.offset | 3 elements | 490.5 | 186.3 | 2.63× faster |
| logical xor | 1,024 elements | 1,609.9 | 611.2 | 2.63× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 3,878.0 | 1,471.0 | 2.64× faster |
| Output reuse: isneginf | 512 × 3, float64 | 2,007.7 | 760.4 | 2.64× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,273.5 | 482.0 | 2.64× faster |
| Output reuse: isnan | 8 × 3, float64 | 391.7 | 148.2 | 2.64× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 18,786.0 | 7,094.5 | 2.65× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 22,725.5 | 8,577.5 | 2.65× faster |
| Output reuse: fabs | 8 × 3, float64 | 398.3 | 150.2 | 2.65× faster |
| arccos | 1,024 elements | 6,322.0 | 2,381.9 | 2.65× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 25,305.5 | 9,532.0 | 2.65× faster |
| Output reuse: log2 | 512 × 3, float64 | 10,799.5 | 4,062.3 | 2.66× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 7,858.5 | 2,947.0 | 2.67× faster |
| Output reuse: arcsin | 512 × 3, float64 | 9,272.1 | 3,476.2 | 2.67× faster |
| Output reuse: hypot | 8 × 3, float64 | 797.7 | 298.8 | 2.67× faster |
| flip | 3 elements | 416.8 | 156.0 | 2.67× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,262.5 | 472.5 | 2.67× faster |
| vecdot | 1,024 elements | 767.1 | 286.8 | 2.67× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 24,912.0 | 9,295.0 | 2.68× faster |
| integer operator.less equal | 3 elements, int64 | 394.3 | 147.1 | 2.68× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 19,074.0 | 7,115.5 | 2.68× faster |
| Output reuse: isfinite | 8 × 3, float64 | 393.6 | 146.8 | 2.68× faster |
| squeeze | 1 × 3 | 287.8 | 107.3 | 2.68× faster |
| integer operator.equal | 3 elements, int64 | 394.7 | 147.1 | 2.68× faster |
| integer operator.less | 3 elements, int64 | 393.9 | 146.8 | 2.68× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,552.6 | 577.9 | 2.69× faster |
| integer operator.greater equal | 3 elements, int64 | 394.9 | 146.9 | 2.69× faster |
| integer operator.not equal | 3 elements, int64 | 393.9 | 146.4 | 2.69× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 18,572.5 | 6,902.5 | 2.69× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,349.5 | 501.5 | 2.69× faster |
| integer operator.greater | 3 elements, int64 | 394.0 | 146.3 | 2.69× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,277.5 | 1,215.0 | 2.70× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 5,518.0 | 2,045.0 | 2.70× faster |
| Arguments: round decimals | 512 × 3, float64 | 3,960.8 | 1,467.5 | 2.70× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,395.5 | 517.0 | 2.70× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,417.4 | 525.0 | 2.70× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,177.5 | 436.0 | 2.70× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,358.0 | 502.5 | 2.70× faster |
| Output reuse: sign | 512 × 3, float64 | 1,635.5 | 605.0 | 2.70× faster |
| remainder | 3 elements | 390.8 | 144.4 | 2.71× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,382.5 | 2,358.0 | 2.71× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 5,546.5 | 2,044.5 | 2.71× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,398.5 | 515.5 | 2.71× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,089.5 | 401.5 | 2.71× faster |
| arange | 3 elements | 354.5 | 130.6 | 2.71× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,230.5 | 453.0 | 2.72× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,377.5 | 2,346.5 | 2.72× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,392.5 | 512.0 | 2.72× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,085.0 | 1,133.5 | 2.72× faster |
| Output reuse: log1p | 512 × 3, float64 | 12,841.1 | 4,718.0 | 2.72× faster |
| Output reuse: isinf | 8 × 3, float64 | 392.9 | 144.3 | 2.72× faster |
| integer operator.invert | 3 elements, int64 | 350.1 | 128.5 | 2.72× faster |
| absolute | 3 elements | 342.9 | 125.8 | 2.73× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 24,184.5 | 8,858.0 | 2.73× faster |
| integer operator.positive | 3 elements, int64 | 348.2 | 127.4 | 2.73× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,250.0 | 2,286.5 | 2.73× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 410.5 | 150.1 | 2.73× faster |
| vector norm: ord=0, axis=0 | 512 elements | 3,178.9 | 1,157.8 | 2.75× faster |
| 2D vector absolute value | pre-existing rows | 343.1 | 124.9 | 2.75× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 3,798.0 | 1,382.0 | 2.75× faster |
| Arguments: stack axis | 8 × 3, float64 | 2,149.1 | 782.0 | 2.75× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,208.0 | 439.5 | 2.75× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,398.0 | 1,598.5 | 2.75× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 8,017.0 | 2,911.5 | 2.75× faster |
| mod | 3 elements | 398.2 | 144.6 | 2.75× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,311.0 | 2,290.0 | 2.76× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 22,921.0 | 8,307.5 | 2.76× faster |
| argwhere | 1,024 elements | 5,173.8 | 1,873.1 | 2.76× faster |
| isposinf | 1,024 elements | 2,225.8 | 805.4 | 2.76× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 18,995.0 | 6,864.5 | 2.77× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 1,194.4 | 431.2 | 2.77× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,176.0 | 424.5 | 2.77× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 719.0 | 259.5 | 2.77× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,241.5 | 448.0 | 2.77× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,234.0 | 444.5 | 2.78× faster |
| 3D vector unary plus | pre-existing rows | 354.8 | 127.7 | 2.78× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 12,898.0 | 4,641.5 | 2.78× faster |
| dot | 1,024 elements | 643.7 | 231.6 | 2.78× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,216.5 | 437.5 | 2.78× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,254.0 | 450.5 | 2.78× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,226.5 | 440.0 | 2.79× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,355.0 | 1,202.0 | 2.79× faster |
| 2D vector unary plus | pre-existing rows | 360.9 | 129.1 | 2.80× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,336.5 | 478.0 | 2.80× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 13,048.0 | 4,665.5 | 2.80× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,959.5 | 700.5 | 2.80× faster |
| diag | 3 elements | 985.5 | 352.2 | 2.80× faster |
| arange | 1,024 elements | 657.7 | 235.0 | 2.80× faster |
| argmin | 1,024 elements | 1,152.7 | 410.5 | 2.81× faster |
| Output reuse: divmod | 512 × 3, float64 | 14,951.6 | 5,323.1 | 2.81× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,295.0 | 1,529.0 | 2.81× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 675.3 | 240.4 | 2.81× faster |
| column stack | 3 elements | 1,595.2 | 567.7 | 2.81× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,466.5 | 1,233.5 | 2.81× faster |
| Output reuse: arccos | 512 × 3, float64 | 9,613.2 | 3,412.9 | 2.82× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,409.5 | 500.0 | 2.82× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,211.0 | 429.5 | 2.82× faster |
| operator.matmul | 1,024 elements | 839.7 | 297.6 | 2.82× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,387.5 | 1,553.5 | 2.82× faster |
| abs | 3 elements | 355.6 | 125.9 | 2.82× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 23,534.0 | 8,329.0 | 2.83× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 4,467.5 | 1,580.5 | 2.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,392.5 | 492.5 | 2.83× faster |
| integer operator.absolute | 3 elements, int64 | 350.6 | 123.9 | 2.83× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,168.0 | 1,472.5 | 2.83× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,350.0 | 1,535.5 | 2.83× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,599.5 | 1,623.5 | 2.83× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,283.5 | 453.0 | 2.83× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,371.0 | 1,542.0 | 2.83× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 3,952.5 | 1,393.5 | 2.84× faster |
| fliplr | 1,024 elements | 348.4 | 122.8 | 2.84× faster |
| sort | 3 elements, non-monotonic | 807.2 | 284.4 | 2.84× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,406.0 | 1,549.0 | 2.84× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 4,497.0 | 1,579.5 | 2.85× faster |
| integer operator.negative | 3 elements, int64 | 368.7 | 129.5 | 2.85× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 3,916.5 | 1,374.5 | 2.85× faster |
| integer divide | 3 elements, int64 | 823.5 | 288.9 | 2.85× faster |
| Arguments: take wrap | 512 × 3, float64 | 3,155.2 | 1,106.6 | 2.85× faster |
| negative | 3 elements | 354.5 | 124.3 | 2.85× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,419.5 | 1,549.5 | 2.85× faster |
| integer true divide | 3 elements, int64 | 824.1 | 288.8 | 2.85× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,277.0 | 447.5 | 2.85× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,538.0 | 1,940.5 | 2.85× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 1,397.0 | 489.5 | 2.85× faster |
| ptp | 1,024 elements | 2,352.5 | 823.8 | 2.86× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,917.5 | 1,720.5 | 2.86× faster |
| fliplr | 3 elements | 350.7 | 122.7 | 2.86× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,303.0 | 455.5 | 2.86× faster |
| vstack | 3 elements | 1,809.2 | 632.3 | 2.86× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,670.0 | 1,282.0 | 2.86× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 579.5 | 202.2 | 2.87× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,308.0 | 456.0 | 2.87× faster |
| 3D vector absolute value | pre-existing rows | 355.9 | 124.0 | 2.87× faster |
| array equiv | 1,024 elements | 1,904.6 | 662.8 | 2.87× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,327.5 | 2,201.5 | 2.87× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,659.5 | 1,619.5 | 2.88× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,831.0 | 1,678.0 | 2.88× faster |
| inner | 1,024 elements | 818.1 | 284.1 | 2.88× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,269.0 | 440.5 | 2.88× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,266.5 | 439.5 | 2.88× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 3,782.0 | 1,309.5 | 2.89× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 7,971.5 | 2,758.0 | 2.89× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 4,524.0 | 1,563.5 | 2.89× faster |
| Arguments: reshape copy | 8 × 3, float64 | 1,056.7 | 365.1 | 2.89× faster |
| around.decimals | 1,024 elements | 3,625.6 | 1,250.3 | 2.90× faster |
| Output reuse: clip | 8 × 3, float64 | 1,779.1 | 613.0 | 2.90× faster |
| diag | 32 elements | 1,311.1 | 451.3 | 2.91× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,364.5 | 469.5 | 2.91× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 2,144.3 | 736.9 | 2.91× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,317.0 | 452.5 | 2.91× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,589.0 | 1,576.5 | 2.91× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,367.0 | 2,186.0 | 2.91× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 4,470.0 | 1,533.0 | 2.92× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 18,343.0 | 6,283.0 | 2.92× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,284.5 | 439.5 | 2.92× faster |
| left shift | 1,024 elements | 682.0 | 233.3 | 2.92× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,683.5 | 1,260.0 | 2.92× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 2,201.2 | 751.9 | 2.93× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,303.0 | 1,467.0 | 2.93× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 7,244.6 | 2,469.4 | 2.93× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 18,386.0 | 6,264.5 | 2.93× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,581.5 | 1,557.5 | 2.94× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,615.0 | 1,227.5 | 2.95× faster |
| round.decimals | 1,024 elements | 3,644.6 | 1,237.5 | 2.95× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,355.5 | 460.0 | 2.95× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,322.0 | 448.5 | 2.95× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,814.0 | 1,293.5 | 2.95× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,685.0 | 1,248.5 | 2.95× faster |
| Arguments: clip aliases | 512 × 3, float64 | 2,914.5 | 986.1 | 2.96× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 4,499.0 | 1,520.5 | 2.96× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 730.0 | 246.5 | 2.96× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,761.5 | 1,269.5 | 2.96× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,329.0 | 448.5 | 2.96× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 4,457.5 | 1,502.5 | 2.97× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 634.5 | 213.8 | 2.97× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 4,062.0 | 1,367.5 | 2.97× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,118.5 | 1,048.5 | 2.97× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,239.0 | 416.5 | 2.97× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,842.5 | 1,291.5 | 2.98× faster |
| eye | 2 × 2 | 1,002.3 | 336.7 | 2.98× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,759.0 | 1,933.0 | 2.98× faster |
| linspace: dtype=int64 | 512 samples | 6,939.5 | 2,328.0 | 2.98× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,754.0 | 1,256.5 | 2.99× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,710.5 | 1,241.5 | 2.99× faster |
| bool | scalar 1,024 | 255.7 | 85.5 | 2.99× faster |
| Arguments: take wrap | 8 × 3, float64 | 1,012.2 | 338.3 | 2.99× faster |
| bool | scalar 3 | 255.2 | 85.2 | 3.00× faster |
| Output reuse: fmin | 8 × 3, float64 | 628.8 | 209.7 | 3.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,420.0 | 473.5 | 3.00× faster |
| integer positive | 1,024 elements, int64 | 584.9 | 194.9 | 3.00× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 770.0 | 256.5 | 3.00× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,834.0 | 1,276.0 | 3.00× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,385.5 | 461.0 | 3.01× faster |
| isneginf | 1,024 elements | 1,766.4 | 587.6 | 3.01× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,839.0 | 1,276.0 | 3.01× faster |
| Arguments: index range | 512 × 3, float64 | 26,907.7 | 8,942.8 | 3.01× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,329.0 | 440.5 | 3.02× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,691.5 | 1,223.0 | 3.02× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,838.0 | 1,271.5 | 3.02× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,821.5 | 1,266.0 | 3.02× faster |
| fmin.different | 3 elements | 389.6 | 129.0 | 3.02× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,306.5 | 432.5 | 3.02× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,394.0 | 461.0 | 3.02× faster |
| linspace: dtype=bool | 512 samples | 6,211.0 | 2,053.9 | 3.02× faster |
| Array protocol: contains | 1,024 int64 elements | 1,725.8 | 570.5 | 3.03× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,142.5 | 377.5 | 3.03× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,859.5 | 1,936.0 | 3.03× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 1,102.7 | 364.2 | 3.03× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 3,822.0 | 1,261.5 | 3.03× faster |
| array equal | 1,024 elements | 1,698.8 | 560.5 | 3.03× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,991.0 | 1,646.0 | 3.03× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 3,687.0 | 1,215.0 | 3.03× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 627.1 | 206.5 | 3.04× faster |
| broadcast arrays | 3 elements | 1,077.3 | 354.3 | 3.04× faster |
| stack | 1,024 elements | 2,581.0 | 848.2 | 3.04× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,599.5 | 1,511.5 | 3.04× faster |
| integer operator.true divide | 3 elements, int64 | 848.5 | 278.8 | 3.04× faster |
| in-place floor divide | 3 elements | 935.0 | 307.0 | 3.05× faster |
| broadcast arrays | 1,024 elements | 1,078.2 | 353.7 | 3.05× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,826.0 | 1,255.0 | 3.05× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,940.7 | 636.1 | 3.05× faster |
| variable-count repeat | 512 elements, float64, reversed | 15,398.0 | 5,042.5 | 3.05× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 17,942.0 | 5,871.5 | 3.06× faster |
| expm1 | 1,024 elements | 7,443.8 | 2,435.3 | 3.06× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 17,945.0 | 5,868.5 | 3.06× faster |
| 2D vector negation | pre-existing rows | 364.4 | 119.1 | 3.06× faster |
| in-place power | 3 elements | 425.5 | 139.0 | 3.06× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 1,123.8 | 367.0 | 3.06× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,173.5 | 382.5 | 3.07× faster |
| Output reuse: floor divide | 512 × 3, float64 | 13,656.5 | 4,449.5 | 3.07× faster |
| variable-count repeat | 512 elements, float64, contiguous | 14,766.0 | 4,808.0 | 3.07× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,318.5 | 429.0 | 3.07× faster |
| Output reuse: radians | 512 × 3, float64 | 2,427.0 | 789.6 | 3.07× faster |
| Arguments: clip bounds | 512 × 3, float64 | 2,540.9 | 826.0 | 3.08× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,375.5 | 447.0 | 3.08× faster |
| Output reuse: fmax | 8 × 3, float64 | 629.0 | 204.2 | 3.08× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,877.5 | 1,256.5 | 3.09× faster |
| linspace: dtype=float64 | 512 samples | 5,650.9 | 1,831.1 | 3.09× faster |
| Arguments: take clip | 8 × 3, float64 | 1,018.8 | 330.1 | 3.09× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,422.0 | 1,755.0 | 3.09× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 21,650.5 | 7,006.0 | 3.09× faster |
| 3D vector negation | pre-existing rows | 363.3 | 117.5 | 3.09× faster |
| integer operator.positive | 1,024 elements, int64 | 594.2 | 192.0 | 3.09× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,365.0 | 441.0 | 3.10× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,972.5 | 1,602.0 | 3.10× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,276.1 | 411.1 | 3.10× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,604.5 | 1,482.5 | 3.11× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 3,633.0 | 1,168.0 | 3.11× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 375.6 | 120.7 | 3.11× faster |
| squared length | 1,024 elements | 707.4 | 227.1 | 3.11× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 21,445.0 | 6,878.5 | 3.12× faster |
| flatnonzero | 3 elements | 952.2 | 305.3 | 3.12× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 3,520.5 | 1,128.5 | 3.12× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,513.5 | 1,762.0 | 3.13× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,539.0 | 1,449.5 | 3.13× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,291.5 | 410.5 | 3.15× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,895.5 | 1,553.0 | 3.15× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,889.5 | 1,231.5 | 3.16× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,451.5 | 1,723.5 | 3.16× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,771.5 | 1,504.0 | 3.17× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 2,872.7 | 905.0 | 3.17× faster |
| all | 1,024 elements | 2,009.2 | 632.9 | 3.17× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,839.5 | 1,209.0 | 3.18× faster |
| Arguments: searchsorted right | 512 elements | 954.6 | 300.4 | 3.18× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,900.0 | 597.9 | 3.18× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,444.0 | 454.0 | 3.18× faster |
| ix  | 1,024 elements | 1,927.4 | 605.4 | 3.18× faster |
| array equiv | 3 elements | 1,511.3 | 474.7 | 3.18× faster |
| degrees | 1,024 elements | 1,725.8 | 541.9 | 3.18× faster |
| rad2deg | 1,024 elements | 1,729.3 | 542.8 | 3.19× faster |
| radians | 1,024 elements | 1,728.2 | 541.3 | 3.19× faster |
| Array method: prod | 3 elements | 636.1 | 198.6 | 3.20× faster |
| operator.left shift | 1,024 elements | 719.1 | 224.5 | 3.20× faster |
| Output reuse: stack | 8 × 3, float64 | 2,220.6 | 692.8 | 3.21× faster |
| random.rand | 3 elements | 563.0 | 175.6 | 3.21× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 2,943.0 | 917.3 | 3.21× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,231.0 | 383.0 | 3.21× faster |
| deg2rad | 1,024 elements | 1,741.9 | 540.5 | 3.22× faster |
| variable-count repeat | 512 elements, int64, reversed | 15,421.0 | 4,776.5 | 3.23× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,356.0 | 419.5 | 3.23× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 1,005.5 | 311.0 | 3.23× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,735.5 | 1,153.5 | 3.24× faster |
| variable-count repeat | 512 elements, int64, contiguous | 14,809.5 | 4,571.0 | 3.24× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 3,598.9 | 1,110.5 | 3.24× faster |
| ix  | 3 elements | 1,880.8 | 579.7 | 3.24× faster |
| trace | 32 × 32 | 1,010.3 | 311.3 | 3.25× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 2,022.0 | 621.0 | 3.26× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 3,886.0 | 1,192.0 | 3.26× faster |
| Arguments: unique equal nan | 512 elements | 10,732.7 | 3,288.4 | 3.26× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,483.5 | 454.5 | 3.26× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,517.0 | 464.6 | 3.27× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,382.0 | 423.0 | 3.27× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,902.0 | 1,500.0 | 3.27× faster |
| Array protocol: reversed | 1,024 int64 elements | 26,505.5 | 8,105.3 | 3.27× faster |
| cumsum | 1,024 elements | 3,835.2 | 1,172.3 | 3.27× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,508.5 | 460.3 | 3.28× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,131.0 | 344.0 | 3.29× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,512.6 | 459.5 | 3.29× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 3,357.5 | 1,017.0 | 3.30× faster |
| Array method: sum | 1,024 elements | 764.7 | 231.6 | 3.30× faster |
| Array method: prod | 1,024 elements | 1,702.6 | 515.4 | 3.30× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,789.0 | 1,449.0 | 3.31× faster |
| nanmax | 1,024 elements, finite/NaN | 2,950.1 | 892.1 | 3.31× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 1,127.8 | 340.9 | 3.31× faster |
| log10 | 1,024 elements | 9,344.9 | 2,819.5 | 3.31× faster |
| Output reuse: minimum | 8 × 3, float64 | 627.1 | 189.2 | 3.31× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 11,399.5 | 3,438.5 | 3.32× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,722.0 | 1,116.5 | 3.33× faster |
| full | 1,024 elements | 1,005.8 | 301.6 | 3.33× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,400.0 | 419.5 | 3.34× faster |
| sum method: out | 8 × 4 × 3, float64 | 1,806.3 | 541.1 | 3.34× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,500.0 | 449.0 | 3.34× faster |
| array equal | 3 elements | 1,273.6 | 380.2 | 3.35× faster |
| Output reuse: expm1 | 512 × 3, float64 | 11,586.3 | 3,457.5 | 3.35× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,272.0 | 379.5 | 3.35× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,381.0 | 412.0 | 3.35× faster |
| Output reuse: ptp | 8 × 3, float64 | 3,145.1 | 937.7 | 3.35× faster |
| Output reuse: maximum | 8 × 3, float64 | 623.3 | 185.6 | 3.36× faster |
| diff | 3 elements | 1,764.6 | 525.4 | 3.36× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 12,338.0 | 3,673.5 | 3.36× faster |
| Array method: max | 3 elements | 544.5 | 162.0 | 3.36× faster |
| Output reuse: degrees | 512 × 3, float64 | 2,428.3 | 722.1 | 3.36× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 3,905.5 | 1,161.0 | 3.36× faster |
| Array method: min | 3 elements | 544.2 | 161.7 | 3.37× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 11,557.0 | 3,429.5 | 3.37× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,365.0 | 404.5 | 3.37× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,318.0 | 390.5 | 3.38× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 6,150.0 | 1,821.0 | 3.38× faster |
| Output reuse: copysign | 8 × 3, float64 | 625.1 | 184.9 | 3.38× faster |
| eye | 32 × 32 | 1,450.4 | 429.0 | 3.38× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 18,475.0 | 5,464.0 | 3.38× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,947.8 | 575.2 | 3.39× faster |
| Output reuse: log10 | 512 × 3, float64 | 13,629.2 | 4,016.0 | 3.39× faster |
| hstack | 1,024 elements | 1,915.5 | 563.9 | 3.40× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 12,369.5 | 3,630.5 | 3.41× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 983.0 | 288.0 | 3.41× faster |
| Output reuse: argmin | 8 × 3, float64 | 897.0 | 262.8 | 3.41× faster |
| full like | 1,024 elements | 1,177.3 | 344.7 | 3.42× faster |
| Arguments: index range | 8 × 3, float64 | 2,147.7 | 628.2 | 3.42× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,454.5 | 1,010.0 | 3.42× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 11,473.0 | 3,349.0 | 3.43× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,694.0 | 1,368.5 | 3.43× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,811.5 | 1,402.0 | 3.43× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 3,183.1 | 927.1 | 3.43× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,840.0 | 1,408.5 | 3.44× faster |
| take | 3 elements | 881.6 | 255.8 | 3.45× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 20,058.5 | 5,818.0 | 3.45× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,110.0 | 1,481.0 | 3.45× faster |
| trace | 1 × 3 | 1,003.5 | 290.8 | 3.45× faster |
| Output reuse: argmax | 8 × 3, float64 | 917.3 | 265.7 | 3.45× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 11,346.5 | 3,286.5 | 3.45× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 3,769.9 | 1,090.6 | 3.46× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 12,715.5 | 3,675.5 | 3.46× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 12,276.5 | 3,536.0 | 3.47× faster |
| Output reuse: fmax | 512 × 3, float64 | 1,403.3 | 403.8 | 3.48× faster |
| in-place left shift | 1,024 elements | 1,221.0 | 351.0 | 3.48× faster |
| rollaxis | 16 × 64 | 615.5 | 176.9 | 3.48× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,414.5 | 981.0 | 3.48× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 21,004.5 | 6,027.0 | 3.49× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 6,098.5 | 1,748.0 | 3.49× faster |
| cross | 1,024 × 3 | 22,521.7 | 6,446.3 | 3.49× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,520.0 | 1,293.5 | 3.49× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 19,869.0 | 5,675.5 | 3.50× faster |
| rollaxis | 1 × 3 | 621.7 | 177.5 | 3.50× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 2,524.6 | 720.2 | 3.51× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,483.0 | 1,274.0 | 3.52× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,460.0 | 1,266.5 | 3.52× faster |
| stack | 3 elements | 1,862.4 | 527.8 | 3.53× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 19,214.0 | 5,442.5 | 3.53× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 4,975.0 | 1,407.5 | 3.53× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 11,357.0 | 3,212.0 | 3.54× faster |
| linalg.norm | 1,024 elements | 1,121.4 | 317.1 | 3.54× faster |
| Output reuse: fmin | 512 × 3, float64 | 1,430.8 | 404.2 | 3.54× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,576.0 | 1,291.5 | 3.54× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 10,763.5 | 3,034.0 | 3.55× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 21,593.5 | 6,082.5 | 3.55× faster |
| Output reuse: round | 512 × 3, float64 | 1,399.0 | 393.9 | 3.55× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,927.5 | 1,387.0 | 3.55× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 5,084.5 | 1,429.0 | 3.56× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 5,017.0 | 1,410.0 | 3.56× faster |
| Array method: any | 3 elements | 1,165.6 | 327.1 | 3.56× faster |
| linspace: retstep=True | 512 samples | 5,361.4 | 1,504.2 | 3.56× faster |
| ravel multi index | 3 elements | 944.2 | 264.8 | 3.57× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 6,454.0 | 1,806.0 | 3.57× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,777.5 | 1,056.0 | 3.58× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 3,660.4 | 1,023.1 | 3.58× faster |
| intp | scalar 3 | 290.2 | 81.1 | 3.58× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,545.0 | 1,270.0 | 3.58× faster |
| Output reuse: cos | 512 × 3, float64 | 10,680.3 | 2,981.5 | 3.58× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 5,011.0 | 1,398.0 | 3.58× faster |
| int64 | scalar 3 | 292.5 | 81.6 | 3.58× faster |
| Output reuse: not equal | 8 × 3, float64 | 611.9 | 170.7 | 3.58× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 11,460.5 | 3,193.0 | 3.59× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,700.0 | 1,587.5 | 3.59× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 11,002.5 | 3,064.0 | 3.59× faster |
| Output reuse: equal | 8 × 3, float64 | 608.3 | 169.4 | 3.59× faster |
| sin | 1,024 elements | 6,798.4 | 1,892.1 | 3.59× faster |
| sin out | 512 elements | 4,046.3 | 1,126.0 | 3.59× faster |
| nanmin | 1,024 elements, finite/NaN | 2,916.2 | 811.3 | 3.59× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 2,512.0 | 698.5 | 3.60× faster |
| Output reuse: less | 8 × 3, float64 | 608.1 | 169.0 | 3.60× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,589.0 | 441.5 | 3.60× faster |
| Output reuse: less equal | 8 × 3, float64 | 601.9 | 166.9 | 3.61× faster |
| Output reuse: minimum | 512 × 3, float64 | 1,408.3 | 390.1 | 3.61× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 10,781.5 | 2,985.5 | 3.61× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 11,672.0 | 3,229.0 | 3.61× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 21,969.5 | 6,076.5 | 3.62× faster |
| intp | scalar 1,024 | 290.1 | 80.2 | 3.62× faster |
| int64 | scalar 1,024 | 293.0 | 81.0 | 3.62× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 11,944.5 | 3,301.5 | 3.62× faster |
| logical or | 1,024 elements | 1,615.5 | 446.4 | 3.62× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 21,638.5 | 5,975.5 | 3.62× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 19,836.0 | 5,465.5 | 3.63× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 27,682.0 | 7,623.0 | 3.63× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 11,621.5 | 3,200.0 | 3.63× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,771.5 | 1,038.0 | 3.63× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 1,172.5 | 322.6 | 3.63× faster |
| Array protocol: iter | 1,024 int64 elements | 28,700.1 | 7,892.4 | 3.64× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,624.0 | 1,271.5 | 3.64× faster |
| amin | 1,024 elements | 1,429.1 | 392.8 | 3.64× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 11,747.0 | 3,228.5 | 3.64× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,433.5 | 1,218.0 | 3.64× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,622.0 | 1,269.5 | 3.64× faster |
| Arguments: fromiter count | 512 Python integers | 10,311.7 | 2,830.0 | 3.64× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,702.5 | 1,564.5 | 3.64× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,669.5 | 1,554.5 | 3.65× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,704.5 | 1,289.0 | 3.65× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,641.5 | 1,271.0 | 3.65× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,627.5 | 1,541.0 | 3.65× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 13,427.0 | 3,674.5 | 3.65× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 6,201.5 | 1,697.0 | 3.65× faster |
| Output reuse: maximum | 512 × 3, float64 | 1,422.7 | 389.2 | 3.66× faster |
| Output reuse: copysign | 512 × 3, float64 | 1,913.3 | 523.3 | 3.66× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 3,712.1 | 1,014.8 | 3.66× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 9,346.1 | 2,551.0 | 3.66× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,686.0 | 1,279.0 | 3.66× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,561.0 | 1,244.5 | 3.66× faster |
| 2D vector addition | indexed row, tuple as right operand | 822.5 | 224.3 | 3.67× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 2,185.9 | 596.0 | 3.67× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 13,453.0 | 3,668.0 | 3.67× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 13,316.0 | 3,625.0 | 3.67× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 1,178.1 | 320.6 | 3.67× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,926.5 | 1,068.0 | 3.68× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 13,206.0 | 3,590.0 | 3.68× faster |
| 2D vector addition | indexed row, tuple as left operand | 808.8 | 219.8 | 3.68× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,900.5 | 1,330.5 | 3.68× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 4,942.0 | 1,337.5 | 3.69× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,994.0 | 1,079.5 | 3.70× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,639.5 | 1,253.5 | 3.70× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 10,735.5 | 2,896.5 | 3.71× faster |
| linspace: endpoint=False | 512 samples | 4,692.3 | 1,263.0 | 3.72× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 9,393.6 | 2,527.5 | 3.72× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 818.1 | 220.0 | 3.72× faster |
| cos | 1,024 elements | 7,549.1 | 2,029.5 | 3.72× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,495.5 | 1,206.5 | 3.73× faster |
| moveaxis | 16 × 64 | 2,362.1 | 632.5 | 3.73× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 822.5 | 219.7 | 3.74× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 823.8 | 220.0 | 3.74× faster |
| clip | 1,024 elements | 2,188.8 | 583.0 | 3.75× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 818.8 | 217.8 | 3.76× faster |
| Output reuse: greater equal | 8 × 3, float64 | 628.0 | 166.8 | 3.76× faster |
| Output reuse: positive | 512 × 3, float64 | 1,027.6 | 271.4 | 3.79× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,262.0 | 333.0 | 3.79× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 11,102.5 | 2,929.5 | 3.79× faster |
| fromiter | 1,024 elements | 19,757.7 | 5,196.1 | 3.80× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 12,645.0 | 3,305.5 | 3.83× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 826.3 | 216.0 | 3.83× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,582.5 | 1,458.0 | 3.83× faster |
| Output reuse: sin | 512 × 3, float64 | 10,547.3 | 2,753.2 | 3.83× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 1,516.0 | 395.5 | 3.83× faster |
| moveaxis | 1 × 3 | 2,422.8 | 631.9 | 3.83× faster |
| Output reuse: tan | 512 × 3, float64 | 11,260.1 | 2,935.9 | 3.84× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 1,982.1 | 516.6 | 3.84× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,587.5 | 1,454.0 | 3.84× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,182.0 | 567.5 | 3.84× faster |
| Arguments: index tuple | 8 × 3, float64 | 1,625.8 | 422.7 | 3.85× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 854.8 | 222.1 | 3.85× faster |
| Arguments: searchsorted right | 8 elements | 926.2 | 240.6 | 3.85× faster |
| Arguments: index tuple | 512 × 3, float64 | 1,626.7 | 422.4 | 3.85× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,691.0 | 1,477.5 | 3.85× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,880.5 | 1,267.0 | 3.85× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,303.5 | 1,630.5 | 3.87× faster |
| 3D vector addition | indexed row, tuple as left operand | 855.6 | 221.3 | 3.87× faster |
| fabs | 1,024 elements | 1,768.4 | 457.2 | 3.87× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 856.2 | 221.3 | 3.87× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,970.0 | 1,283.5 | 3.87× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,055.5 | 272.5 | 3.87× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 853.1 | 220.0 | 3.88× faster |
| identity | 2 × 2 | 1,418.6 | 364.6 | 3.89× faster |
| outer | 1,024 elements | 12,099.2 | 3,108.5 | 3.89× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 849.5 | 218.2 | 3.89× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 12,621.5 | 3,239.5 | 3.90× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 2,865.3 | 735.2 | 3.90× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 2,494.2 | 639.6 | 3.90× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 5,054.0 | 1,294.0 | 3.91× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,844.5 | 1,495.0 | 3.91× faster |
| 3D vector addition | indexed row, tuple as right operand | 884.9 | 226.2 | 3.91× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,764.0 | 1,471.5 | 3.92× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 12,721.5 | 3,242.0 | 3.92× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 10,831.0 | 2,759.5 | 3.92× faster |
| broadcast shapes | 1,024 elements | 1,095.2 | 278.9 | 3.93× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,529.0 | 1,660.5 | 3.93× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,298.0 | 330.0 | 3.93× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 872.6 | 221.8 | 3.93× faster |
| Output reuse: greater | 8 × 3, float64 | 655.3 | 166.5 | 3.94× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 834.8 | 212.1 | 3.94× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,094.5 | 1,293.0 | 3.94× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 12,809.5 | 3,251.0 | 3.94× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,007.5 | 1,270.5 | 3.94× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,091.5 | 1,289.5 | 3.95× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 5,431.0 | 1,373.0 | 3.96× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,457.5 | 367.5 | 3.97× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 19,608.5 | 4,940.0 | 3.97× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,290.0 | 576.0 | 3.98× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,584.5 | 900.5 | 3.98× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 20,936.5 | 5,256.5 | 3.98× faster |
| expand dims | 1,024 elements | 1,307.8 | 328.1 | 3.99× faster |
| expand dims | 3 elements | 1,306.2 | 327.2 | 3.99× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,153.0 | 539.0 | 3.99× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 3,265.0 | 816.0 | 4.00× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 5,477.5 | 1,365.0 | 4.01× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 20,807.0 | 5,169.0 | 4.03× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 3,909.0 | 970.5 | 4.03× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,022.5 | 1,246.0 | 4.03× faster |
| Output reuse: argmin | 512 × 3, float64 | 4,016.1 | 993.9 | 4.04× faster |
| tan | 1,024 elements | 8,118.4 | 2,003.8 | 4.05× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,443.0 | 356.0 | 4.05× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 776.5 | 191.5 | 4.05× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 867.3 | 213.8 | 4.06× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,011.0 | 1,235.0 | 4.06× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,371.5 | 583.0 | 4.07× faster |
| Output reuse: logical not | 512 × 3, float64 | 1,508.0 | 370.7 | 4.07× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 4,993.5 | 1,226.0 | 4.07× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 2,210.0 | 541.5 | 4.08× faster |
| broadcast shapes | 3 elements | 1,133.3 | 277.5 | 4.08× faster |
| linalg.det | 32 × 32 | 9,565.6 | 2,340.1 | 4.09× faster |
| meshgrid | two 32-element vectors | 11,062.2 | 2,705.7 | 4.09× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,503.5 | 612.0 | 4.09× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,382.0 | 581.5 | 4.10× faster |
| Array protocol: iter | 3 int64 elements | 572.6 | 139.6 | 4.10× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,419.0 | 345.5 | 4.11× faster |
| amax | 1,024 elements | 1,426.7 | 347.2 | 4.11× faster |
| determinant | 32 × 32 | 9,567.6 | 2,327.2 | 4.11× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,465.0 | 599.5 | 4.11× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,413.0 | 586.5 | 4.11× faster |
| Output reuse: right shift | 8 × 3, int64 | 721.9 | 175.4 | 4.12× faster |
| identity | 32 × 32 | 1,904.5 | 462.2 | 4.12× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,436.5 | 591.0 | 4.12× faster |
| full like | 3 elements | 887.6 | 215.2 | 4.12× faster |
| bincount | 1,024 elements | 1,314.7 | 318.6 | 4.13× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,479.0 | 599.5 | 4.14× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 21,655.0 | 5,221.0 | 4.15× faster |
| Output reuse: cumprod | 512 × 3, float64 | 8,608.8 | 2,074.7 | 4.15× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,281.0 | 549.0 | 4.15× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,133.5 | 1,235.5 | 4.15× faster |
| positive | 1,024 elements | 805.8 | 193.9 | 4.16× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,421.0 | 341.5 | 4.16× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,108.0 | 1,226.0 | 4.17× faster |
| around | 1,024 elements | 1,351.8 | 323.9 | 4.17× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,152.0 | 515.5 | 4.17× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 5,003.5 | 1,198.5 | 4.17× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,180.0 | 1,001.0 | 4.18× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,353.5 | 563.5 | 4.18× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,430.5 | 342.5 | 4.18× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 1,192.4 | 285.3 | 4.18× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,141.5 | 990.5 | 4.18× faster |
| in-place bitwise xor | 1,024 elements | 1,180.5 | 282.0 | 4.19× faster |
| 2D vector subtraction | existing row, tuple as left operand | 668.9 | 159.7 | 4.19× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 21,863.0 | 5,210.0 | 4.20× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,418.0 | 576.0 | 4.20× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 4,243.0 | 1,010.5 | 4.20× faster |
| ones | 1,024 elements | 1,083.0 | 257.8 | 4.20× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 2,827.6 | 672.8 | 4.20× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 7,697.0 | 1,830.0 | 4.21× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 12,889.1 | 3,062.1 | 4.21× faster |
| Arguments: ones like shape | 8 × 3, float64 | 1,201.6 | 285.3 | 4.21× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,578.0 | 849.5 | 4.21× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 22,396.5 | 5,311.0 | 4.22× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 3,345.7 | 792.7 | 4.22× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 22,507.0 | 5,326.0 | 4.23× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,441.5 | 1,051.0 | 4.23× faster |
| Arguments: full like shape | 8 × 3, float64 | 1,205.3 | 284.9 | 4.23× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,359.0 | 557.5 | 4.23× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 7,347.0 | 1,735.5 | 4.23× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 2,227.0 | 525.5 | 4.24× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,454.0 | 343.0 | 4.24× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,221.5 | 288.0 | 4.24× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 2,526.0 | 595.5 | 4.24× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,180.5 | 514.0 | 4.24× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,352.5 | 554.5 | 4.24× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,367.5 | 558.0 | 4.24× faster |
| full | 3 elements | 717.6 | 169.1 | 4.24× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 5,232.0 | 1,230.0 | 4.25× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,327.0 | 547.0 | 4.25× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 722.0 | 169.6 | 4.26× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 724.7 | 169.7 | 4.27× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,568.0 | 1,069.5 | 4.27× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,422.5 | 333.0 | 4.27× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,427.0 | 334.0 | 4.27× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 1,081.0 | 253.0 | 4.27× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 4,366.5 | 1,021.5 | 4.27× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,215.5 | 283.5 | 4.29× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,526.0 | 589.0 | 4.29× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 2,822.9 | 657.8 | 4.29× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 22,263.0 | 5,181.5 | 4.30× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 1,070.5 | 249.0 | 4.30× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 726.4 | 168.6 | 4.31× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,390.0 | 322.5 | 4.31× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,494.5 | 578.5 | 4.31× faster |
| Output reuse: left shift | 8 × 3, int64 | 730.2 | 169.3 | 4.31× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,214.0 | 513.0 | 4.32× faster |
| in-place bitwise and | 1,024 elements | 1,200.0 | 278.0 | 4.32× faster |
| vecdot | 3 elements | 683.0 | 158.2 | 4.32× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,331.5 | 540.0 | 4.32× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,342.0 | 310.5 | 4.32× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,422.5 | 560.0 | 4.33× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,452.0 | 566.5 | 4.33× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,477.0 | 571.0 | 4.34× faster |
| Output reuse: cumsum | 512 × 3, float64 | 8,441.2 | 1,942.3 | 4.35× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,325.0 | 534.5 | 4.35× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 6,073.5 | 1,395.5 | 4.35× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 5,503.2 | 1,263.9 | 4.35× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,219.5 | 509.0 | 4.36× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,724.3 | 395.2 | 4.36× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,275.0 | 521.0 | 4.37× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 5,140.0 | 1,177.0 | 4.37× faster |
| Output reuse: sum | 512 × 3, float64 | 9,081.6 | 2,079.4 | 4.37× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 5,245.0 | 1,196.5 | 4.38× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 22,737.5 | 5,185.5 | 4.38× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 1,118.0 | 254.5 | 4.39× faster |
| Output reuse: std | 512 × 3, float64 | 29,468.3 | 6,705.0 | 4.39× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 5,150.0 | 1,170.5 | 4.40× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 2,237.5 | 508.5 | 4.40× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,090.0 | 247.5 | 4.40× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,317.5 | 299.0 | 4.41× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,393.0 | 315.5 | 4.42× faster |
| repeat | 3 elements | 860.4 | 194.8 | 4.42× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 5,184.0 | 1,173.5 | 4.42× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,255.5 | 510.5 | 4.42× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,118.0 | 253.0 | 4.42× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,587.0 | 1,264.0 | 4.42× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,699.0 | 1,288.5 | 4.42× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,856.0 | 871.0 | 4.43× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 5,457.5 | 1,231.5 | 4.43× faster |
| where | 3 elements | 786.0 | 177.3 | 4.43× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,412.5 | 544.0 | 4.43× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 5,284.5 | 1,191.0 | 4.44× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 4,198.5 | 946.0 | 4.44× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,823.5 | 861.5 | 4.44× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,137.5 | 481.5 | 4.44× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,409.5 | 542.5 | 4.44× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 4,188.0 | 942.0 | 4.45× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 2,438.0 | 547.5 | 4.45× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 3,603.2 | 808.6 | 4.46× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 5,478.0 | 1,229.0 | 4.46× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,402.0 | 538.5 | 4.46× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,489.0 | 558.0 | 4.46× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,109.0 | 248.5 | 4.46× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,142.5 | 480.0 | 4.46× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,436.0 | 321.5 | 4.47× faster |
| Array method: any | 1,024 elements | 1,452.2 | 325.1 | 4.47× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 1,144.0 | 256.0 | 4.47× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,648.0 | 592.0 | 4.47× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,381.0 | 531.5 | 4.48× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 652.8 | 145.7 | 4.48× faster |
| Output reuse: remainder | 512 × 3, float64 | 12,112.1 | 2,700.3 | 4.49× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 6,817.0 | 1,519.5 | 4.49× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,535.5 | 565.0 | 4.49× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,504.0 | 557.5 | 4.49× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 5,207.0 | 1,159.0 | 4.49× faster |
| interp | 1,024 elements | 7,314.4 | 1,627.8 | 4.49× faster |
| unique: return index | 512 elements | 14,585.5 | 3,245.9 | 4.49× faster |
| count nonzero | 1,024 elements | 786.4 | 175.0 | 4.49× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,638.0 | 587.0 | 4.49× faster |
| integer pow | 1,024 elements, int64 | 2,391.9 | 532.2 | 4.49× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,697.0 | 822.5 | 4.49× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 3,405.4 | 756.5 | 4.50× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,127.5 | 250.0 | 4.51× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,402.0 | 532.5 | 4.51× faster |
| round | 1,024 elements | 1,273.4 | 282.3 | 4.51× faster |
| Array protocol: repr | 1,024 int64 elements | 29,603.4 | 6,557.9 | 4.51× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,547.5 | 564.0 | 4.52× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,408.5 | 533.0 | 4.52× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,320.5 | 513.5 | 4.52× faster |
| 2D vector addition | existing row, tuple as right operand | 688.4 | 152.3 | 4.52× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 5,731.5 | 1,267.0 | 4.52× faster |
| matmul | 3 elements | 741.2 | 163.8 | 4.53× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,407.5 | 311.0 | 4.53× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,547.5 | 562.5 | 4.53× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,424.5 | 535.0 | 4.53× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 5,796.5 | 1,279.0 | 4.53× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,532.0 | 558.0 | 4.54× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 671.0 | 147.7 | 4.54× faster |
| ravel multi index | 1,024 elements | 5,779.1 | 1,271.3 | 4.55× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,170.0 | 257.0 | 4.55× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,885.1 | 414.0 | 4.55× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,129.5 | 248.0 | 4.55× faster |
| Output reuse: fabs | 512 × 3, float64 | 2,399.3 | 526.4 | 4.56× faster |
| 2D vector addition | existing row, tuple as left operand | 672.8 | 147.6 | 4.56× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,193.5 | 481.0 | 4.56× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 1,136.5 | 249.0 | 4.56× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 670.6 | 146.9 | 4.57× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,456.0 | 538.0 | 4.57× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 5,382.0 | 1,177.5 | 4.57× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,898.6 | 414.2 | 4.58× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 2,203.5 | 480.0 | 4.59× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 932.0 | 203.0 | 4.59× faster |
| Output reuse: var | 512 × 3, float64 | 28,510.2 | 6,209.5 | 4.59× faster |
| Arguments: std ddof | 512 × 3, float64 | 29,656.7 | 6,459.0 | 4.59× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,316.5 | 504.5 | 4.59× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,148.0 | 250.0 | 4.59× faster |
| integer power | 1,024 elements, int64 | 2,421.6 | 527.2 | 4.59× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 5,916.0 | 1,287.5 | 4.59× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,394.5 | 521.0 | 4.60× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,580.0 | 561.0 | 4.60× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 5,490.0 | 1,193.5 | 4.60× faster |
| integer operator.power | 1,024 elements, int64 | 2,414.0 | 524.7 | 4.60× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,142.5 | 248.0 | 4.61× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,312.0 | 284.5 | 4.61× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,637.5 | 571.0 | 4.62× faster |
| Arguments: std correction | 512 × 3, float64 | 29,723.8 | 6,418.4 | 4.63× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 27,127.0 | 5,851.5 | 4.64× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 5,040.0 | 1,087.0 | 4.64× faster |
| broadcast to | 3 elements | 2,145.3 | 462.1 | 4.64× faster |
| broadcast to | 1,024 elements | 2,151.1 | 462.6 | 4.65× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,495.0 | 536.5 | 4.65× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,498.0 | 537.0 | 4.65× faster |
| Arguments: std dtype | 512 × 3, float64 | 30,107.4 | 6,467.2 | 4.66× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,393.5 | 514.0 | 4.66× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 943.7 | 202.6 | 4.66× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 686.6 | 147.4 | 4.66× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 5,096.5 | 1,093.5 | 4.66× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,200.0 | 472.0 | 4.66× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,410.0 | 517.0 | 4.66× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,493.0 | 534.5 | 4.66× faster |
| ones like | 1,024 elements | 1,387.3 | 297.2 | 4.67× faster |
| sinh | 1,024 elements | 13,889.5 | 2,972.8 | 4.67× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 3,456.2 | 739.6 | 4.67× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,451.5 | 524.5 | 4.67× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 994.0 | 212.5 | 4.68× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,487.0 | 531.5 | 4.68× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 656.7 | 140.3 | 4.68× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 27,493.0 | 5,871.5 | 4.68× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 5,441.5 | 1,161.5 | 4.68× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,531.0 | 540.0 | 4.69× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,731.0 | 795.0 | 4.69× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,396.0 | 510.5 | 4.69× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,206.0 | 256.5 | 4.70× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 5,212.5 | 1,108.5 | 4.70× faster |
| 3D vector addition | existing row, tuple as right operand | 722.7 | 153.5 | 4.71× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 4,879.0 | 1,035.5 | 4.71× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 5,241.5 | 1,112.0 | 4.71× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 10,065.6 | 2,133.6 | 4.72× faster |
| Arguments: prod dtype | 512 × 3, float64 | 9,540.0 | 2,021.3 | 4.72× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,427.5 | 514.0 | 4.72× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,150.5 | 243.5 | 4.72× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,147.5 | 242.5 | 4.73× faster |
| Arguments: diff order axis | 8 × 3, float64 | 3,928.0 | 829.8 | 4.73× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,402.5 | 507.5 | 4.73× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 26,158.5 | 5,525.5 | 4.73× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 705.9 | 149.0 | 4.74× faster |
| 3D vector addition | existing row, tuple as left operand | 706.3 | 149.0 | 4.74× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,495.0 | 525.5 | 4.75× faster |
| Arguments: var correction | 512 × 3, float64 | 28,563.8 | 6,002.2 | 4.76× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 999.5 | 210.0 | 4.76× faster |
| 3D vector subtraction | existing row, tuple as left operand | 702.7 | 147.6 | 4.76× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,440.0 | 512.5 | 4.76× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 703.9 | 147.8 | 4.76× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 6,514.5 | 1,366.0 | 4.77× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,413.5 | 506.0 | 4.77× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 26,330.5 | 5,512.5 | 4.78× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,477.0 | 518.5 | 4.78× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 5,225.5 | 1,092.0 | 4.79× faster |
| Arguments: array split axis | 512 × 3, float64 | 5,024.7 | 1,048.5 | 4.79× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,463.5 | 513.5 | 4.80× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,390.5 | 498.0 | 4.80× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 4,300.5 | 895.5 | 4.80× faster |
| Arguments: var ddof | 512 × 3, float64 | 28,930.4 | 6,019.1 | 4.81× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 2,524.5 | 525.0 | 4.81× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,500.5 | 519.5 | 4.81× faster |
| Output reuse: stack | 512 × 3, float64 | 7,147.8 | 1,485.0 | 4.81× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 901.5 | 187.0 | 4.82× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 897.0 | 186.0 | 4.82× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,320.0 | 273.5 | 4.83× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 903.0 | 187.0 | 4.83× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,670.0 | 552.5 | 4.83× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,368.5 | 489.0 | 4.84× faster |
| Arguments: var dtype | 512 × 3, float64 | 28,815.3 | 5,943.2 | 4.85× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,589.5 | 534.0 | 4.85× faster |
| 2D vector subtraction | existing row, tuple as right operand | 698.3 | 143.6 | 4.86× faster |
| Arguments: array split axis | 8 × 3, float64 | 5,122.5 | 1,053.0 | 4.86× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,499.0 | 512.0 | 4.88× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 690.2 | 141.1 | 4.89× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,385.0 | 283.0 | 4.89× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,744.6 | 560.6 | 4.90× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,404.0 | 491.0 | 4.90× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,461.5 | 502.5 | 4.90× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,509.5 | 918.5 | 4.91× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,646.0 | 538.5 | 4.91× faster |
| Arguments: index memoryview | 512 × 3, float64 | 7,482.5 | 1,521.4 | 4.92× faster |
| interp.unordered | 1,024 elements | 61,748.8 | 12,551.7 | 4.92× faster |
| in-place bitwise or | 1,024 elements | 1,236.5 | 251.0 | 4.93× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,605.0 | 528.5 | 4.93× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,435.5 | 494.0 | 4.93× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,499.5 | 506.5 | 4.93× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,414.5 | 487.5 | 4.95× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,405.0 | 485.5 | 4.95× faster |
| 3D vector subtraction | existing row, tuple as right operand | 721.1 | 145.2 | 4.97× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,503.0 | 503.0 | 4.98× faster |
| prod | 1,024 elements | 2,452.6 | 491.4 | 4.99× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,415.5 | 483.5 | 5.00× faster |
| outer | 3 elements | 1,732.3 | 343.8 | 5.04× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 6,370.0 | 1,264.0 | 5.04× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,656.5 | 923.5 | 5.04× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,435.5 | 482.0 | 5.05× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 5,953.5 | 1,177.5 | 5.06× faster |
| Array method: sum | 3 elements | 534.7 | 105.7 | 5.06× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,556.0 | 505.0 | 5.06× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,533.0 | 500.0 | 5.07× faster |
| integer operator.matmul | 3 elements, int64 | 716.1 | 141.1 | 5.08× faster |
| repeat | 1,024 elements | 2,866.6 | 564.5 | 5.08× faster |
| flatnonzero | 1,024 elements | 3,441.0 | 677.4 | 5.08× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,492.0 | 489.5 | 5.09× faster |
| meshgrid | two 3-element vectors | 10,141.3 | 1,980.7 | 5.12× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,602.5 | 507.0 | 5.13× faster |
| Output reuse: logical xor | 512 × 3, float64 | 2,123.3 | 413.0 | 5.14× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,545.5 | 495.0 | 5.14× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 4,737.0 | 920.5 | 5.15× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,553.0 | 496.0 | 5.15× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 4,858.0 | 943.0 | 5.15× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 1,247.4 | 242.1 | 5.15× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,410.5 | 467.5 | 5.16× faster |
| Arguments: prod dtype | 8 × 3, float64 | 2,227.8 | 430.2 | 5.18× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 5,956.5 | 1,140.5 | 5.22× faster |
| nonzero | 1,024 elements | 3,017.5 | 576.8 | 5.23× faster |
| array split | 1,024 elements | 5,912.1 | 1,129.3 | 5.24× faster |
| zeros like: dtype=bool | 8 elements | 1,085.1 | 206.8 | 5.25× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,564.5 | 487.5 | 5.26× faster |
| Array method: mean | 1,024 elements | 2,301.1 | 437.3 | 5.26× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 5,453.0 | 1,035.0 | 5.27× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 2,226.0 | 422.0 | 5.27× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,924.5 | 1,121.0 | 5.29× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,445.5 | 462.5 | 5.29× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,409.5 | 454.5 | 5.30× faster |
| split | 1,024 elements | 6,489.3 | 1,222.3 | 5.31× faster |
| arctan2 | 1,024 elements | 16,733.7 | 3,149.6 | 5.31× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,357.0 | 442.5 | 5.33× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,739.0 | 888.5 | 5.33× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,412.0 | 452.0 | 5.34× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,417.5 | 452.5 | 5.34× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 41,282.0 | 7,697.5 | 5.36× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,363.0 | 440.5 | 5.36× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,716.5 | 879.0 | 5.37× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,462.5 | 458.5 | 5.37× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 4,067.2 | 756.8 | 5.37× faster |
| sum function: out | 8 × 4 × 3, float64 | 2,697.5 | 501.7 | 5.38× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 4,912.5 | 912.0 | 5.39× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,411.5 | 447.0 | 5.39× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,328.5 | 430.0 | 5.42× faster |
| Output reuse: mean | 512 × 3, float64 | 11,234.4 | 2,074.3 | 5.42× faster |
| Arguments: clip aliases | 8 × 3, float64 | 2,164.2 | 398.7 | 5.43× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,533.0 | 466.5 | 5.43× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,453.5 | 451.5 | 5.43× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 8,521.3 | 1,567.0 | 5.44× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,582.5 | 842.5 | 5.44× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,416.5 | 444.0 | 5.44× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,324.5 | 426.5 | 5.45× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,936.5 | 1,089.0 | 5.45× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,358.5 | 432.0 | 5.46× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,412.5 | 441.5 | 5.46× faster |
| array | 1,024 elements | 30,362.2 | 5,551.9 | 5.47× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,515.0 | 457.5 | 5.50× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,525.0 | 459.0 | 5.50× faster |
| split | 3 elements | 5,673.7 | 1,031.2 | 5.50× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,518.5 | 456.0 | 5.52× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,594.0 | 831.5 | 5.52× faster |
| array split | 3 elements | 5,160.5 | 933.5 | 5.53× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,287.5 | 413.0 | 5.54× faster |
| around | 3 elements | 979.9 | 176.9 | 5.54× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,564.0 | 462.0 | 5.55× faster |
| zeros like: dtype=bool | 512 elements | 1,137.2 | 204.6 | 5.56× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,422.0 | 435.5 | 5.56× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,326.5 | 417.5 | 5.57× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 40,750.0 | 7,271.0 | 5.60× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 4,675.5 | 834.0 | 5.61× faster |
| Output reuse: argmax | 512 × 3, float64 | 4,925.3 | 874.6 | 5.63× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 4,811.5 | 853.0 | 5.64× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 4,773.5 | 843.5 | 5.66× faster |
| Array method: all | 3 elements | 994.6 | 175.4 | 5.67× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,288.0 | 403.0 | 5.68× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,288.5 | 403.0 | 5.68× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 4,616.5 | 812.5 | 5.68× faster |
| Output reuse: round | 8 × 3, float64 | 923.9 | 162.5 | 5.69× faster |
| argsort | 3 elements, non-monotonic | 1,155.0 | 202.7 | 5.70× faster |
| Arguments: interp period | 8 elements | 9,314.7 | 1,633.0 | 5.70× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 67,658.5 | 11,840.1 | 5.71× faster |
| searchsorted | 3 elements | 954.6 | 166.8 | 5.72× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,555.0 | 446.0 | 5.73× faster |
| zeros like: dtype=int | 8 elements | 1,089.7 | 190.2 | 5.73× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,375.0 | 414.5 | 5.73× faster |
| zeros like: dtype=float | 8 elements | 1,091.1 | 190.1 | 5.74× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,380.0 | 413.5 | 5.76× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 3,186.4 | 553.6 | 5.76× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,371.5 | 411.5 | 5.76× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 4,903.5 | 848.5 | 5.78× faster |
| in-place left shift | 3 elements | 914.5 | 158.0 | 5.79× faster |
| interp.periodic | 3 elements | 8,910.7 | 1,535.6 | 5.80× faster |
| Output reuse: sinh | 512 × 3, float64 | 21,049.4 | 3,627.2 | 5.80× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,495.5 | 429.5 | 5.81× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,418.0 | 416.0 | 5.81× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 68,157.2 | 11,681.1 | 5.83× faster |
| zeros like: dtype=float | 512 elements | 1,296.4 | 221.9 | 5.84× faster |
| operator.matmul | 3 elements | 760.1 | 130.1 | 5.84× faster |
| zeros like: dtype=int | 512 elements | 1,295.5 | 221.3 | 5.85× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,359.5 | 402.0 | 5.87× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,354.5 | 401.0 | 5.87× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 6,268.5 | 1,064.0 | 5.89× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 2,548.7 | 432.0 | 5.90× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,371.0 | 399.5 | 5.93× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,480.0 | 416.0 | 5.96× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 2,592.5 | 432.6 | 5.99× faster |
| in-place bitwise xor | 3 elements | 858.5 | 143.0 | 6.00× faster |
| Output reuse: take | 512 × 3, float64 | 3,506.5 | 583.1 | 6.01× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 8,447.0 | 1,402.5 | 6.02× faster |
| Output reuse: nansum | 512 × 3, float64 | 12,643.3 | 2,098.2 | 6.03× faster |
| in-place right shift | 3 elements | 868.0 | 143.5 | 6.05× faster |
| in-place bitwise and | 3 elements | 856.5 | 141.5 | 6.05× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 2,901.8 | 476.9 | 6.08× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 61,692.4 | 10,061.9 | 6.13× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 3,752.5 | 612.0 | 6.13× faster |
| Array method: mean | 3 elements | 1,895.9 | 307.5 | 6.17× faster |
| isclose | 1,024 elements | 17,397.0 | 2,821.2 | 6.17× faster |
| sort | 1,024 elements, non-monotonic, repeated | 20,172.0 | 3,253.0 | 6.20× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 8,156.5 | 1,313.5 | 6.21× faster |
| inner | 3 elements | 729.2 | 117.4 | 6.21× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 6,358.0 | 1,023.0 | 6.22× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 8,363.5 | 1,341.5 | 6.23× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 6,153.1 | 985.6 | 6.24× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 8,338.0 | 1,335.5 | 6.24× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 2,208.0 | 353.5 | 6.25× faster |
| Arguments: sort descending | 8 × 3, float64 | 2,536.8 | 405.7 | 6.25× faster |
| in-place mod | 3 elements | 888.0 | 142.0 | 6.25× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 8,352.5 | 1,333.0 | 6.27× faster |
| hstack | 3 elements | 1,212.5 | 193.1 | 6.28× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 8,147.0 | 1,294.0 | 6.30× faster |
| in-place bitwise or | 3 elements | 888.5 | 141.0 | 6.30× faster |
| 2D vector cross product | pre-existing rows | 444.9 | 70.6 | 6.30× faster |
| argmin | 3 elements | 936.6 | 148.6 | 6.30× faster |
| sum | 1,024 elements | 1,517.3 | 240.7 | 6.30× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 18,218.4 | 2,886.7 | 6.31× faster |
| argmax | 3 elements | 951.1 | 150.5 | 6.32× faster |
| Output reuse: vecdot | 512 × 3, float64 | 4,714.6 | 745.6 | 6.32× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 3,690.5 | 583.5 | 6.32× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 8,191.5 | 1,293.5 | 6.33× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 63,428.3 | 9,999.1 | 6.34× faster |
| Output reuse: ptp | 512 × 3, float64 | 37,021.5 | 5,831.2 | 6.35× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 3,540.5 | 552.5 | 6.41× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 5,007.3 | 780.7 | 6.41× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 6,977.0 | 1,082.0 | 6.45× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,418.5 | 375.0 | 6.45× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 2,317.5 | 359.0 | 6.46× faster |
| ptp | 3 elements | 1,977.1 | 304.8 | 6.49× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 11,186.5 | 1,724.5 | 6.49× faster |
| ones like | 3 elements | 1,072.7 | 164.4 | 6.52× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 8,881.5 | 1,356.5 | 6.55× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 6,870.5 | 1,037.0 | 6.63× faster |
| std | 1,024 elements | 11,236.1 | 1,695.4 | 6.63× faster |
| round | 3 elements | 892.7 | 134.5 | 6.64× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,826.5 | 273.7 | 6.67× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 4,214.7 | 628.7 | 6.70× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,358.5 | 348.0 | 6.78× faster |
| mod | 1,024 elements | 8,064.0 | 1,182.1 | 6.82× faster |
| remainder | 1,024 elements | 8,068.7 | 1,181.9 | 6.83× faster |
| zeros like | 1,024 elements | 1,252.0 | 182.1 | 6.88× faster |
| Output reuse: amin | 512 × 3, float64 | 18,854.5 | 2,734.1 | 6.90× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 26,584.3 | 3,836.4 | 6.93× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,799.0 | 403.5 | 6.94× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,525.5 | 363.0 | 6.96× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,779.2 | 253.5 | 7.02× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,613.5 | 372.0 | 7.03× faster |
| Output reuse: sum | 8 × 3, float64 | 1,903.3 | 270.7 | 7.03× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,392.0 | 339.5 | 7.05× faster |
| tile | 1,024 elements | 2,859.1 | 404.7 | 7.06× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,444.4 | 203.9 | 7.08× faster |
| linspace | 1,024 elements | 5,355.4 | 754.2 | 7.10× faster |
| cumsum | 3 elements | 1,320.3 | 185.7 | 7.11× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 2,402.0 | 336.5 | 7.14× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 17,760.0 | 2,487.5 | 7.14× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,458.5 | 343.0 | 7.17× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,836.5 | 395.5 | 7.17× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,294.0 | 319.5 | 7.18× faster |
| mean method: out | 8 × 4 × 3, float64 | 4,259.6 | 587.5 | 7.25× faster |
| ones | 3 elements | 809.6 | 111.6 | 7.25× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 4,375.4 | 602.6 | 7.26× faster |
| indices | 2 × 2 | 2,293.0 | 315.5 | 7.27× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,483.0 | 341.0 | 7.28× faster |
| isneginf | 3 elements | 1,260.2 | 172.7 | 7.30× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,350.0 | 320.5 | 7.33× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 2,932.5 | 398.0 | 7.37× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,418.5 | 327.0 | 7.40× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,472.0 | 332.0 | 7.45× faster |
| clip | 3 elements | 1,673.1 | 224.7 | 7.45× faster |
| Output reuse: take | 8 × 3, float64 | 1,481.5 | 198.0 | 7.48× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,289.0 | 305.5 | 7.49× faster |
| unique: return index, return counts, return inverse | 512 elements | 31,468.6 | 4,181.1 | 7.53× faster |
| allclose | 1,024 elements | 19,519.2 | 2,591.4 | 7.53× faster |
| random.uniform | 3 elements | 1,656.6 | 219.4 | 7.55× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,331.5 | 307.5 | 7.58× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 4,285.2 | 563.5 | 7.60× faster |
| Arguments: unique options | 512 elements | 31,185.8 | 4,099.5 | 7.61× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 25,607.4 | 3,347.7 | 7.65× faster |
| Output reuse: logical and | 8 × 3, float64 | 1,666.0 | 216.9 | 7.68× faster |
| Output reuse: prod | 8 × 3, float64 | 1,863.4 | 241.2 | 7.73× faster |
| Output reuse: amin | 8 × 3, float64 | 2,076.4 | 268.6 | 7.73× faster |
| Output reuse: amax | 8 × 3, float64 | 2,046.5 | 264.1 | 7.75× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 26,728.5 | 3,449.0 | 7.75× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 15,619.5 | 2,008.0 | 7.78× faster |
| Output reuse: logical xor | 8 × 3, float64 | 1,660.0 | 212.5 | 7.81× faster |
| dot | 3 elements | 538.6 | 68.9 | 7.82× faster |
| Output reuse: logical and | 512 × 3, float64 | 3,639.2 | 462.6 | 7.87× faster |
| Output reuse: all | 8 × 3, float64 | 1,888.7 | 239.3 | 7.89× faster |
| 3D vector dot product | pre-existing rows | 538.0 | 68.1 | 7.90× faster |
| 2D vector dot product | pre-existing rows | 539.3 | 68.0 | 7.93× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 21,565.0 | 2,710.0 | 7.96× faster |
| Output reuse: amax | 512 × 3, float64 | 18,790.6 | 2,360.6 | 7.96× faster |
| diagflat | 32 elements | 4,221.6 | 527.7 | 8.00× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,395.0 | 174.2 | 8.01× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,441.5 | 302.5 | 8.07× faster |
| zeros like | 3 elements | 959.3 | 118.8 | 8.07× faster |
| operator.divmod | 1,024 elements | 10,149.0 | 1,247.8 | 8.13× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 15,337.5 | 1,872.0 | 8.19× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 4,839.2 | 590.4 | 8.20× faster |
| Output reuse: any | 8 × 3, float64 | 1,916.0 | 232.4 | 8.24× faster |
| linspace: dtype=int64 | 8 samples | 5,514.1 | 668.6 | 8.25× faster |
| nansum | 1,024 elements, finite/NaN | 7,275.3 | 879.3 | 8.27× faster |
| Output reuse: isneginf | 8 × 3, float64 | 1,229.7 | 148.2 | 8.30× faster |
| unique: return index | 8 elements | 4,699.9 | 563.7 | 8.34× faster |
| mean | 1,024 elements | 2,572.4 | 306.5 | 8.39× faster |
| diagflat | 3 elements | 3,681.1 | 433.5 | 8.49× faster |
| integer divmod | 1,024 elements, int64 | 10,163.2 | 1,195.8 | 8.50× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 4,857.1 | 567.2 | 8.56× faster |
| Output reuse: logical or | 8 × 3, float64 | 1,642.1 | 191.7 | 8.57× faster |
| prod | 3 elements | 1,326.9 | 153.1 | 8.67× faster |
| any | 3 elements | 1,844.1 | 210.3 | 8.77× faster |
| Arguments: index memoryview | 8 × 3, float64 | 1,625.6 | 185.2 | 8.78× faster |
| mean function: out | 8 × 4 × 3, float64 | 4,838.8 | 548.5 | 8.82× faster |
| isposinf | 3 elements | 1,568.7 | 176.9 | 8.87× faster |
| linalg.det | 3 × 3 | 2,335.9 | 262.1 | 8.91× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 20,382.3 | 2,283.2 | 8.93× faster |
| cumprod | 3 elements | 1,247.4 | 139.6 | 8.94× faster |
| determinant | 3 × 3 | 2,360.2 | 262.1 | 9.00× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 19,931.0 | 2,200.3 | 9.06× faster |
| linspace: dtype=float64 | 8 samples | 4,773.7 | 525.3 | 9.09× faster |
| squared length | 3 elements | 577.7 | 63.3 | 9.13× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 5,564.9 | 607.2 | 9.16× faster |
| linspace: dtype=bool | 8 samples | 5,073.7 | 552.8 | 9.18× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 4,845.4 | 524.5 | 9.24× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 20,224.1 | 2,179.2 | 9.28× faster |
| 3D vector squared length | pre-existing rows | 595.8 | 63.7 | 9.35× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 28,266.5 | 3,008.5 | 9.40× faster |
| 2D vector squared length | pre-existing rows | 598.1 | 63.1 | 9.48× faster |
| Output reuse: nanmin | 512 × 3, float64 | 19,995.4 | 2,091.9 | 9.56× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,874.9 | 195.7 | 9.58× faster |
| unique with inverse indices | 512 elements, int64, reversed | 29,620.0 | 3,078.5 | 9.62× faster |
| Output reuse: all | 512 × 3, float64 | 8,657.5 | 881.7 | 9.82× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,743.8 | 175.4 | 9.94× faster |
| Output reuse: prod | 512 × 3, float64 | 8,707.1 | 874.2 | 9.96× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 9,250.4 | 915.3 | 10.11× faster |
| linspace: endpoint=False | 8 samples | 3,986.8 | 393.3 | 10.14× faster |
| Output reuse: nanmax | 512 × 3, float64 | 19,905.7 | 1,955.8 | 10.18× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,588.3 | 153.6 | 10.34× faster |
| linspace: retstep=True | 8 samples | 4,479.4 | 433.1 | 10.34× faster |
| vector norm: ord=3, axis=0 | 8 elements | 3,632.8 | 348.9 | 10.41× faster |
| any | 1,024 elements | 2,213.0 | 211.0 | 10.49× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 12,487.0 | 1,167.0 | 10.70× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 12,289.5 | 1,143.0 | 10.75× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 3,682.4 | 341.8 | 10.77× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 2,097.4 | 192.0 | 10.92× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 6,174.8 | 564.5 | 10.94× faster |
| sum | 3 elements | 1,250.1 | 113.9 | 10.98× faster |
| Output reuse: nanmin | 8 × 3, float64 | 2,970.5 | 269.0 | 11.04× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 12,164.5 | 1,100.0 | 11.06× faster |
| Output reuse: nanmax | 8 × 3, float64 | 3,019.0 | 271.5 | 11.12× faster |
| amin | 3 elements | 1,248.7 | 111.8 | 11.17× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 2,917.5 | 260.4 | 11.20× faster |
| amax | 3 elements | 1,229.8 | 108.9 | 11.29× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 15,359.5 | 1,353.0 | 11.35× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 12,519.0 | 1,100.5 | 11.38× faster |
| unravel index | 1,024 elements | 15,517.3 | 1,362.3 | 11.39× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 15,392.0 | 1,349.5 | 11.41× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 13,144.0 | 1,137.0 | 11.56× faster |
| roll | 1,024 elements | 6,231.9 | 527.9 | 11.81× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 13,405.5 | 1,119.0 | 11.98× faster |
| mean | 3 elements | 2,189.7 | 180.7 | 12.12× faster |
| tile | 3 elements | 2,372.9 | 194.8 | 12.18× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 26,761.5 | 2,164.5 | 12.36× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 13,220.0 | 1,069.0 | 12.37× faster |
| unique with inverse indices | 512 elements, float64, reversed | 28,556.5 | 2,298.0 | 12.43× faster |
| integer mod | 1,024 elements, int64 | 8,382.7 | 671.9 | 12.48× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 13,396.0 | 1,073.5 | 12.48× faster |
| integer remainder | 1,024 elements, int64 | 8,386.8 | 668.9 | 12.54× faster |
| linalg.norm | 3 elements | 1,017.1 | 80.6 | 12.62× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 4,850.5 | 382.5 | 12.68× faster |
| 3D vector length (norm) | pre-existing rows | 1,016.5 | 79.9 | 12.72× faster |
| nansum | 3 elements, finite/NaN | 3,718.5 | 289.2 | 12.86× faster |
| 2D vector length (norm) | pre-existing rows | 1,022.5 | 79.5 | 12.86× faster |
| integer operator.remainder | 1,024 elements, int64 | 8,504.4 | 659.3 | 12.90× faster |
| argwhere | 3 elements | 1,917.9 | 147.3 | 13.02× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 61,575.6 | 4,728.0 | 13.02× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 61,691.6 | 4,705.7 | 13.11× faster |
| random.seed | seed value | 1,376.9 | 105.0 | 13.11× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 15,648.1 | 1,188.5 | 13.17× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 61,641.5 | 4,678.0 | 13.18× faster |
| integer floor divide | 1,024 elements, int64 | 8,319.6 | 628.5 | 13.24× faster |
| operator.floordiv | 1,024 elements | 8,360.1 | 626.1 | 13.35× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 62,937.9 | 4,708.2 | 13.37× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 64,091.4 | 4,771.9 | 13.43× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 4,559.0 | 339.0 | 13.45× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 276,647.6 | 20,545.3 | 13.47× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 64,213.6 | 4,763.4 | 13.48× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 63,880.7 | 4,728.8 | 13.51× faster |
| unique: axis=0, return counts | 512 × 2 | 197,033.6 | 14,544.6 | 13.55× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 63,950.7 | 4,714.8 | 13.56× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 63,971.2 | 4,697.9 | 13.62× faster |
| 2D vector distance | pre-existing rows | 1,551.6 | 113.7 | 13.65× faster |
| 3D vector distance | pre-existing rows | 1,565.3 | 114.6 | 13.66× faster |
| all | 3 elements | 1,691.3 | 123.3 | 13.72× faster |
| distance | 3 elements | 1,581.0 | 114.3 | 13.83× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 11,943.0 | 859.0 | 13.90× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 11,546.5 | 826.0 | 13.98× faster |
| Output reuse: any | 512 × 3, float64 | 7,941.7 | 563.5 | 14.09× faster |
| unique: axis=0, return index | 512 × 2 | 205,778.2 | 14,592.3 | 14.10× faster |
| 3D vector squared distance | pre-existing rows | 1,021.1 | 72.4 | 14.10× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 12,461.3 | 882.5 | 14.12× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 68,401.5 | 4,821.9 | 14.19× faster |
| Output reuse: mean | 8 × 3, float64 | 3,926.5 | 275.3 | 14.26× faster |
| 2D vector squared distance | pre-existing rows | 1,028.3 | 71.8 | 14.32× faster |
| 2D vector normalization | pre-existing rows | 1,733.3 | 120.5 | 14.38× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 69,480.8 | 4,828.8 | 14.39× faster |
| squared distance | 3 elements | 1,046.6 | 72.6 | 14.42× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 11,664.0 | 802.5 | 14.53× faster |
| linspace: array endpoints, axis=1 | 512 samples | 22,878.3 | 1,572.4 | 14.55× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 15,186.0 | 1,043.0 | 14.56× faster |
| normalize | 3 elements | 1,756.4 | 120.2 | 14.61× faster |
| 3D vector normalization | pre-existing rows | 1,747.6 | 118.6 | 14.74× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 15,309.0 | 1,035.5 | 14.78× faster |
| roll | 3 elements | 5,611.0 | 377.7 | 14.86× faster |
| vector norm: ord=0, axis=0 | 8 elements | 2,495.6 | 167.3 | 14.92× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 12,685.5 | 849.5 | 14.93× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 11,717.0 | 782.0 | 14.98× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 28,897.0 | 1,925.0 | 15.01× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 28,983.0 | 1,913.5 | 15.15× faster |
| Output reuse: logical or | 512 × 3, float64 | 3,015.0 | 196.0 | 15.38× faster |
| random.randint | 3 elements | 4,261.8 | 276.2 | 15.43× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 2,957.7 | 189.7 | 15.59× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 235,440.3 | 14,981.8 | 15.72× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 12,547.0 | 793.0 | 15.82× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 73,425.6 | 4,630.5 | 15.86× faster |
| Output reuse: var | 8 × 3, float64 | 9,659.1 | 592.9 | 16.29× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 12,362.5 | 755.0 | 16.37× faster |
| linspace | 3 elements | 4,221.4 | 252.7 | 16.71× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 3,827.5 | 229.0 | 16.71× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 12,645.0 | 754.5 | 16.76× faster |
| Output reuse: std | 8 × 3, float64 | 10,077.5 | 585.0 | 17.23× faster |
| unique | 1,024 elements | 10,137.6 | 587.8 | 17.25× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 4,043.0 | 233.0 | 17.35× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 4,201.0 | 242.0 | 17.36× faster |
| Output reuse: nansum | 8 × 3, float64 | 4,623.8 | 263.6 | 17.54× faster |
| unique: return counts | 8 elements | 8,781.1 | 500.3 | 17.55× faster |
| mean method: out | 512 × 4 × 3, float64 | 62,676.8 | 3,564.0 | 17.59× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 62,699.0 | 3,557.7 | 17.62× faster |
| mean function: out | 512 × 4 × 3, float64 | 61,690.1 | 3,471.2 | 17.77× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 61,860.7 | 3,480.3 | 17.77× faster |
| Arguments: unique equal nan | 8 elements | 8,364.4 | 464.3 | 18.02× faster |
| nanmin | 3 elements, finite/NaN | 2,475.8 | 136.8 | 18.10× faster |
| linspace: array endpoints, axis=1 | 8 samples | 14,122.8 | 778.1 | 18.15× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 10,671.5 | 580.0 | 18.40× faster |
| nanmax | 3 elements, finite/NaN | 2,482.6 | 134.7 | 18.43× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 10,818.0 | 564.5 | 19.16× faster |
| Arguments: var ddof | 8 × 3, float64 | 10,056.3 | 504.5 | 19.93× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 11,426.5 | 563.0 | 20.30× faster |
| Array protocol: contains | 3 int64 elements | 1,380.0 | 67.9 | 20.32× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 24,341.0 | 1,193.0 | 20.40× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 24,972.5 | 1,219.0 | 20.49× faster |
| sum function: out | 512 × 4 × 3, float64 | 58,928.0 | 2,860.1 | 20.60× faster |
| Arguments: var correction | 8 × 3, float64 | 9,784.5 | 468.0 | 20.91× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 11,295.5 | 532.5 | 21.21× faster |
| unique: return index, return counts, return inverse | 8 elements | 17,661.7 | 819.5 | 21.55× faster |
| Arguments: std ddof | 8 × 3, float64 | 10,601.5 | 477.0 | 22.23× faster |
| Arguments: std correction | 8 × 3, float64 | 10,293.8 | 442.7 | 23.25× faster |
| Arguments: var dtype | 8 × 3, float64 | 9,968.6 | 427.5 | 23.32× faster |
| Arguments: unique options | 8 elements | 17,725.2 | 756.1 | 23.44× faster |
| Arguments: std dtype | 8 × 3, float64 | 10,455.5 | 433.9 | 24.10× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 12,836.0 | 507.5 | 25.29× faster |
| unique with inverse indices | 8 elements, int64, reversed | 12,756.5 | 503.0 | 25.36× faster |
| unique | 3 elements | 6,982.0 | 273.2 | 25.56× faster |
| unique with inverse indices | 8 elements, float64, reversed | 13,716.5 | 516.0 | 26.58× faster |
| in-place mod | 1,024 elements | 9,070.0 | 335.0 | 27.07× faster |
| isclose | 3 elements | 13,749.6 | 505.2 | 27.22× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 14,057.0 | 496.5 | 28.31× faster |
| sum method: out | 512 × 4 × 3, float64 | 58,621.3 | 1,992.1 | 29.43× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 58,940.1 | 1,984.8 | 29.70× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 59,284.8 | 1,921.3 | 30.86× faster |
| std | 3 elements | 9,527.9 | 290.6 | 32.79× faster |
| allclose | 3 elements | 15,283.4 | 350.7 | 43.58× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 41,814.0 | 883.4 | 47.33× faster |
| unique: axis=0, return index | 8 × 2 | 32,218.0 | 680.3 | 47.36× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 50,387.4 | 943.9 | 53.38× faster |
| unique: axis=0, return counts | 8 × 2 | 38,244.4 | 705.8 | 54.19× faster |
| 3D vector cross product | pre-existing rows | 14,840.7 | 127.6 | 116.31× faster |
| cross | 3 elements | 14,818.2 | 127.2 | 116.50× faster |
| Array protocol: repr | 3 int64 elements | 18,826.5 | 103.2 | 182.43× faster |
| coplanar | 4 points | 20,263.4 | 67.4 | 300.64× faster |
| coplanar | 1,024 points | 1,108,778.5 | 1,701.3 | 651.72× faster |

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
