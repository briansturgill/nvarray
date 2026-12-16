# nvarray full benchmark (x86_64, linux)

**2026-12-16 04:32 MST** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1993/1997**
Median nvarray vs NumPy: **3.02× faster** · Average nvarray vs NumPy: **4.97× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| ascontiguousarray **NumPy wins** | 1,024 elements | 82.8 | 87.9 | 1.06× slower |
| asarray **NumPy wins** | 3 elements | 82.6 | 87.2 | 1.06× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 82.9 | 87.3 | 1.05× slower |
| asarray **NumPy wins** | 1,024 elements | 82.8 | 86.5 | 1.04× slower |
| Array protocol: len | 1,024 int64 elements | 47.2 | 47.0 | 1.00× faster |
| Output reuse: power | 512 × 3, float64 | 25,056.1 | 24,947.6 | 1.00× faster |
| divmod | 1,024 elements | 10,279.1 | 10,141.0 | 1.01× faster |
| Array protocol: len | 3 int64 elements | 47.5 | 46.7 | 1.02× faster |
| trunc | 1,024 elements | 628.5 | 613.3 | 1.02× faster |
| Array method: tobytes | 1,024 elements | 216.2 | 208.9 | 1.03× faster |
| Output reuse: arctan | 8 × 3, float64 | 513.5 | 494.9 | 1.04× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 70,532.1 | 66,873.0 | 1.05× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 63,781.2 | 60,436.5 | 1.06× faster |
| Arguments: round decimals | 512 × 3, float64 | 3,869.8 | 3,656.5 | 1.06× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 22,664.5 | 21,361.6 | 1.06× faster |
| Output reuse: arcsin | 8 × 3, float64 | 523.9 | 493.2 | 1.06× faster |
| Array method: tolist | 1,024 elements | 13,711.0 | 12,724.7 | 1.08× faster |
| power | 3 elements | 413.2 | 382.7 | 1.08× faster |
| pow | 3 elements | 412.5 | 380.8 | 1.08× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 17,634.6 | 16,231.2 | 1.09× faster |
| in-place mod | 1,024 elements | 9,086.5 | 8,342.0 | 1.09× faster |
| Output reuse: trunc | 512 × 3, float64 | 767.7 | 700.7 | 1.10× faster |
| Array method: tolist | 3 elements | 125.6 | 114.4 | 1.10× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 2,733.1 | 2,486.2 | 1.10× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 146.8 | 132.6 | 1.11× faster |
| Arguments: asarray copy | 512 × 3, float64 | 136.8 | 122.1 | 1.12× faster |
| remainder | 3 elements | 390.1 | 347.7 | 1.12× faster |
| mod | 3 elements | 390.3 | 345.3 | 1.13× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 885.5 | 781.0 | 1.13× faster |
| floor divide | 1,024 elements | 9,033.2 | 7,924.9 | 1.14× faster |
| mod | 1,024 elements | 8,082.5 | 7,089.5 | 1.14× faster |
| Array protocol: reversed | 3 int64 elements | 283.7 | 248.4 | 1.14× faster |
| Array method: transpose | 1,024 elements | 239.4 | 209.5 | 1.14× faster |
| Arguments: asarray copy | 8 × 3, float64 | 138.4 | 121.1 | 1.14× faster |
| remainder | 1,024 elements | 8,089.1 | 7,075.9 | 1.14× faster |
| Arguments: array copy | 512 × 3, float64 | 140.0 | 122.2 | 1.15× faster |
| fmin | 1,024 elements | 736.6 | 641.5 | 1.15× faster |
| Arguments: array copy | 8 × 3, float64 | 139.8 | 121.6 | 1.15× faster |
| Array method: transpose | 3 elements | 237.0 | 205.2 | 1.15× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 872.0 | 745.0 | 1.17× faster |
| sign | 1,024 elements | 1,231.2 | 1,044.8 | 1.18× faster |
| trunc | 3 elements | 373.1 | 315.3 | 1.18× faster |
| Array method: tolist.rows | 3 × 3 float64 | 179.8 | 150.6 | 1.19× faster |
| fmin.different | 1,024 elements | 702.5 | 584.7 | 1.20× faster |
| fmax | 1,024 elements | 765.2 | 635.6 | 1.20× faster |
| Array method: astype | 1,024 elements | 781.4 | 646.7 | 1.21× faster |
| multiply | 1,024 elements | 796.0 | 657.9 | 1.21× faster |
| round.decimals | 1,024 elements | 3,685.7 | 3,039.5 | 1.21× faster |
| square | 3 elements | 374.6 | 308.1 | 1.22× faster |
| around.decimals | 1,024 elements | 3,699.0 | 3,037.7 | 1.22× faster |
| Arguments: astype dtype | 512 × 3, float64 | 1,060.3 | 865.9 | 1.22× faster |
| Output reuse: degrees | 8 × 3, float64 | 396.9 | 324.1 | 1.22× faster |
| isnan | 1,024 elements | 585.5 | 477.4 | 1.23× faster |
| logical xor | 1,024 elements | 1,607.1 | 1,305.9 | 1.23× faster |
| integer minimum | 1,024 elements, int64 | 783.1 | 633.3 | 1.24× faster |
| Array method: tobytes | 3 elements | 109.0 | 87.9 | 1.24× faster |
| Output reuse: sqrt | 512 × 3, float64 | 1,579.8 | 1,271.8 | 1.24× faster |
| logical not | 1,024 elements | 1,075.0 | 859.5 | 1.25× faster |
| floor divide | 3 elements | 391.8 | 311.7 | 1.26× faster |
| Output reuse: divmod | 8 × 3, float64 | 1,319.4 | 1,047.2 | 1.26× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 3,146.8 | 2,486.4 | 1.27× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 779.4 | 615.2 | 1.27× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 58,236.9 | 45,828.9 | 1.27× faster |
| Output reuse: square | 8 × 3, float64 | 382.4 | 299.7 | 1.28× faster |
| Array method: reshape | 1,024 elements | 226.5 | 177.5 | 1.28× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 12,499.8 | 9,781.8 | 1.28× faster |
| square | 1,024 elements | 620.3 | 483.9 | 1.28× faster |
| integer maximum | 1,024 elements, int64 | 817.0 | 637.2 | 1.28× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 65,146.9 | 50,752.9 | 1.28× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 1,219.1 | 946.6 | 1.29× faster |
| vector norm: ord=3, axis=0 | 512 elements | 12,532.6 | 9,681.6 | 1.29× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 1,378.2 | 1,049.6 | 1.31× faster |
| Output reuse: ceil | 512 × 3, float64 | 752.0 | 570.7 | 1.32× faster |
| integer true divide | 1,024 elements, int64 | 2,373.3 | 1,794.3 | 1.32× faster |
| Arguments: bincount weights | 512 elements | 1,045.8 | 790.3 | 1.32× faster |
| Output reuse: square | 512 × 3, float64 | 766.6 | 578.1 | 1.33× faster |
| integer divide | 1,024 elements, int64 | 2,385.7 | 1,794.6 | 1.33× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,683.0 | 1,261.5 | 1.33× faster |
| Array method: reshape | 3 elements | 209.0 | 156.3 | 1.34× faster |
| Output reuse: floor | 512 × 3, float64 | 765.1 | 569.7 | 1.34× faster |
| Arguments: astype copy | 512 × 3, float64 | 157.4 | 116.9 | 1.35× faster |
| Output reuse: trunc | 8 × 3, float64 | 386.0 | 286.6 | 1.35× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 924.5 | 686.0 | 1.35× faster |
| divide | 1,024 elements | 966.3 | 716.6 | 1.35× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 915.5 | 678.0 | 1.35× faster |
| Arguments: astype copy | 8 × 3, float64 | 157.9 | 116.2 | 1.36× faster |
| Output reuse: divide | 512 × 3, float64 | 1,454.2 | 1,069.5 | 1.36× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 1,458.7 | 1,065.2 | 1.37× faster |
| true divide | 1,024 elements | 978.8 | 713.9 | 1.37× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,534.5 | 2,559.5 | 1.38× faster |
| integer operator.true divide | 1,024 elements, int64 | 2,465.2 | 1,780.9 | 1.38× faster |
| Output reuse: hypot | 512 × 3, float64 | 12,548.8 | 9,064.4 | 1.38× faster |
| Output reuse: isnan | 512 × 3, float64 | 628.9 | 453.9 | 1.39× faster |
| sqrt | 1,024 elements | 1,199.8 | 858.1 | 1.40× faster |
| hypot | 1,024 elements | 9,078.7 | 6,477.2 | 1.40× faster |
| Array method: ravel | 1,024 elements | 139.7 | 99.5 | 1.40× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,594.5 | 1,133.0 | 1.41× faster |
| Array method: ravel | 3 elements | 139.8 | 98.6 | 1.42× faster |
| Output reuse: arccos | 8 × 3, float64 | 526.3 | 370.7 | 1.42× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 1,010.0 | 711.0 | 1.42× faster |
| Output reuse: sinh | 8 × 3, float64 | 701.4 | 493.0 | 1.42× faster |
| frombuffer.writable | 1,024 elements | 239.2 | 168.1 | 1.42× faster |
| Output reuse: cos | 8 × 3, float64 | 521.8 | 366.6 | 1.42× faster |
| frombuffer.writable | 3 elements | 238.7 | 167.7 | 1.42× faster |
| integer negative | 1,024 elements, int64 | 552.6 | 386.7 | 1.43× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 970.5 | 677.5 | 1.43× faster |
| Arguments: stack axis | 512 × 3, float64 | 5,278.5 | 3,649.3 | 1.45× faster |
| Output reuse: multiply | 512 × 3, float64 | 1,013.1 | 694.8 | 1.46× faster |
| float64 | scalar 1,024 | 134.1 | 91.9 | 1.46× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 1,091.5 | 748.0 | 1.46× faster |
| floor | 1,024 elements | 614.7 | 419.8 | 1.46× faster |
| Output reuse: floor divide | 8 × 3, float64 | 841.6 | 573.8 | 1.47× faster |
| sqrt out | 512 elements | 774.7 | 527.0 | 1.47× faster |
| float64 | scalar 3 | 132.2 | 89.8 | 1.47× faster |
| atleast 1d | 3 elements | 244.0 | 165.5 | 1.47× faster |
| atleast 1d | 1,024 elements | 244.2 | 165.1 | 1.48× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 3,420.5 | 2,310.5 | 1.48× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,236.5 | 834.5 | 1.48× faster |
| Output reuse: power | 8 × 3, float64 | 1,059.0 | 713.2 | 1.48× faster |
| isfinite | 1,024 elements | 639.9 | 430.4 | 1.49× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,388.5 | 930.5 | 1.49× faster |
| Output reuse: sin | 8 × 3, float64 | 541.4 | 362.0 | 1.50× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,881.5 | 2,592.0 | 1.50× faster |
| Output reuse: tan | 8 × 3, float64 | 545.0 | 363.7 | 1.50× faster |
| ceil | 1,024 elements | 635.7 | 420.5 | 1.51× faster |
| Output reuse: isinf | 512 × 3, float64 | 658.1 | 433.2 | 1.52× faster |
| iterable | 1,024 elements | 126.1 | 82.9 | 1.52× faster |
| integer operator.add | 1,024 elements, int64 | 746.1 | 489.9 | 1.52× faster |
| subtract | 1,024 elements | 840.3 | 550.7 | 1.53× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 824.2 | 538.3 | 1.53× faster |
| integer subtract | 1,024 elements, int64 | 699.8 | 456.9 | 1.53× faster |
| iterable | 3 elements | 127.1 | 82.9 | 1.53× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,594.0 | 2,334.5 | 1.54× faster |
| normalize | 1,024 elements | 2,632.4 | 1,709.7 | 1.54× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 2,178.0 | 1,413.5 | 1.54× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,527.5 | 2,286.5 | 1.54× faster |
| equal | 1,024 elements | 536.1 | 345.8 | 1.55× faster |
| Output reuse: round | 512 × 3, float64 | 1,399.5 | 902.1 | 1.55× faster |
| Output reuse: remainder | 8 × 3, float64 | 815.1 | 525.4 | 1.55× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 1,819.5 | 1,169.0 | 1.56× faster |
| integer operator.negative | 1,024 elements, int64 | 597.5 | 381.2 | 1.57× faster |
| Output reuse: invert | 512 × 3, int64 | 650.2 | 414.7 | 1.57× faster |
| Arguments: transpose axes | 8 × 3, float64 | 466.6 | 296.7 | 1.57× faster |
| Output reuse: subtract | 512 × 3, float64 | 1,020.9 | 648.4 | 1.57× faster |
| Array protocol: unpickle | 1,024 int64 elements | 3,339.3 | 2,114.2 | 1.58× faster |
| flip | 1,024 elements | 414.4 | 262.1 | 1.58× faster |
| Arguments: transpose axes | 512 × 3, float64 | 470.3 | 297.3 | 1.58× faster |
| flip | 3 elements | 416.1 | 261.9 | 1.59× faster |
| less equal | 1,024 elements | 549.6 | 344.5 | 1.60× faster |
| empty | 3 elements | 167.3 | 104.6 | 1.60× faster |
| var | 1,024 elements | 10,008.9 | 6,229.0 | 1.61× faster |
| nvarray | 3 elements | 168.9 | 105.1 | 1.61× faster |
| Output reuse: abs | 512 × 3, float64 | 775.3 | 479.7 | 1.62× faster |
| zeros | 3 elements | 169.9 | 104.9 | 1.62× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 4,923.0 | 3,031.0 | 1.62× faster |
| Output reuse: log | 8 × 3, float64 | 501.2 | 307.0 | 1.63× faster |
| Output reuse: right shift | 512 × 3, int64 | 1,210.8 | 739.6 | 1.64× faster |
| log | 1,024 elements | 6,051.8 | 3,678.6 | 1.65× faster |
| Output reuse: isfinite | 512 × 3, float64 | 714.1 | 434.0 | 1.65× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 5,051.5 | 3,059.5 | 1.65× faster |
| in-place power | 1,024 elements | 777.0 | 470.5 | 1.65× faster |
| diagonal | 1 × 3 | 627.6 | 379.3 | 1.65× faster |
| repeat | 1,024 elements | 2,919.6 | 1,759.3 | 1.66× faster |
| integer operator.subtract | 1,024 elements, int64 | 743.5 | 447.4 | 1.66× faster |
| rint | 1,024 elements | 627.4 | 377.1 | 1.66× faster |
| add | 1,024 elements | 809.6 | 486.5 | 1.66× faster |
| Output reuse: exp | 8 × 3, float64 | 498.7 | 299.2 | 1.67× faster |
| diagonal | 32 × 32 | 624.5 | 374.3 | 1.67× faster |
| isinf | 1,024 elements | 608.6 | 364.5 | 1.67× faster |
| where(condition): 1d | 8 elements | 370.9 | 222.0 | 1.67× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,257.0 | 752.0 | 1.67× faster |
| Output reuse: rint | 512 × 3, float64 | 738.0 | 440.3 | 1.68× faster |
| Arguments: empty like shape | 8 × 3, float64 | 411.6 | 245.5 | 1.68× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 1,558.5 | 927.5 | 1.68× faster |
| Output reuse: log | 512 × 3, float64 | 8,811.2 | 5,220.7 | 1.69× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 945.0 | 559.5 | 1.69× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,578.5 | 934.5 | 1.69× faster |
| not equal | 1,024 elements | 531.6 | 314.6 | 1.69× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 17,152.0 | 10,137.0 | 1.69× faster |
| Arguments: stack dtype | 512 × 3, float64 | 3,753.5 | 2,218.3 | 1.69× faster |
| Output reuse: add | 512 × 3, float64 | 1,015.5 | 600.0 | 1.69× faster |
| greater | 1,024 elements | 543.4 | 320.2 | 1.70× faster |
| Arguments: round decimals | 8 × 3, float64 | 2,133.1 | 1,255.4 | 1.70× faster |
| add | 3 elements | 369.2 | 216.4 | 1.71× faster |
| Output reuse: radians | 8 × 3, float64 | 398.5 | 233.4 | 1.71× faster |
| Output reuse: negative | 512 × 3, float64 | 729.3 | 422.7 | 1.73× faster |
| logical or | 1,024 elements | 1,638.8 | 948.8 | 1.73× faster |
| Output reuse: clip | 512 × 3, float64 | 2,511.0 | 1,452.4 | 1.73× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 440.3 | 254.5 | 1.73× faster |
| zeros | 1,024 elements | 321.1 | 185.2 | 1.73× faster |
| Output reuse: exp | 512 × 3, float64 | 8,629.7 | 4,971.8 | 1.74× faster |
| multiply | 3 elements | 369.0 | 212.5 | 1.74× faster |
| greater equal | 1,024 elements | 547.6 | 314.6 | 1.74× faster |
| exp | 1,024 elements | 5,981.7 | 3,424.4 | 1.75× faster |
| random.rand | 1,024 elements | 6,215.6 | 3,558.3 | 1.75× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,837.0 | 1,049.9 | 1.75× faster |
| integer add | 1,024 elements, int64 | 699.4 | 399.1 | 1.75× faster |
| Array protocol: unpickle | 3 int64 elements | 2,814.4 | 1,605.4 | 1.75× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 440.3 | 250.8 | 1.76× faster |
| ndim | 3 elements | 183.9 | 104.5 | 1.76× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,660.0 | 943.0 | 1.76× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 16,932.5 | 9,615.5 | 1.76× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 3,209.5 | 1,817.5 | 1.77× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,368.0 | 1,907.0 | 1.77× faster |
| Output reuse: signbit | 512 × 3, float64 | 596.0 | 337.0 | 1.77× faster |
| in-place floor divide | 1,024 elements | 2,052.5 | 1,157.5 | 1.77× faster |
| less | 1,024 elements | 561.0 | 316.2 | 1.77× faster |
| empty | 1,024 elements | 218.3 | 122.9 | 1.78× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 4,605.0 | 2,591.5 | 1.78× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 3,957.5 | 2,225.0 | 1.78× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,484.0 | 832.5 | 1.78× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,578.0 | 2,567.5 | 1.78× faster |
| ndim | 1,024 elements | 184.3 | 103.3 | 1.78× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 1,116.9 | 626.0 | 1.78× faster |
| Array method: min | 1,024 elements | 726.4 | 406.6 | 1.79× faster |
| indices | 32 × 32 | 3,309.5 | 1,852.1 | 1.79× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,259.0 | 1,822.5 | 1.79× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 377.1 | 210.8 | 1.79× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1,231.0 | 688.0 | 1.79× faster |
| empty like | 3 elements | 279.7 | 156.3 | 1.79× faster |
| bincount | 3 elements | 348.7 | 194.8 | 1.79× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,218.5 | 1,791.0 | 1.80× faster |
| Arguments: empty like shape | 512 × 3, float64 | 437.3 | 243.3 | 1.80× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 21,786.5 | 12,100.5 | 1.80× faster |
| subtract | 3 elements | 367.7 | 204.2 | 1.80× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,411.0 | 783.0 | 1.80× faster |
| array | 3 elements | 339.9 | 188.5 | 1.80× faster |
| fromiter | 3 elements | 530.2 | 293.6 | 1.81× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,628.5 | 2,562.5 | 1.81× faster |
| var | 3 elements | 8,553.1 | 4,721.3 | 1.81× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,503.0 | 828.5 | 1.81× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 3,910.0 | 2,154.0 | 1.82× faster |
| column stack | 1,024 elements | 2,634.4 | 1,450.8 | 1.82× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,238.5 | 682.0 | 1.82× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,764.0 | 2,613.5 | 1.82× faster |
| fmin | 3 elements | 426.6 | 233.7 | 1.83× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 21,353.0 | 11,697.0 | 1.83× faster |
| signbit | 1,024 elements | 554.0 | 303.4 | 1.83× faster |
| size | 1,024 elements | 219.5 | 120.1 | 1.83× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,047.0 | 572.5 | 1.83× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,414.0 | 772.5 | 1.83× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,770.5 | 2,604.5 | 1.83× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,439.5 | 785.0 | 1.83× faster |
| sin out | 8 elements | 425.1 | 231.0 | 1.84× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,730.0 | 2,568.0 | 1.84× faster |
| fmax | 3 elements | 433.8 | 235.5 | 1.84× faster |
| fabs | 3 elements | 366.1 | 198.3 | 1.85× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 1,731.5 | 937.0 | 1.85× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,289.0 | 697.5 | 1.85× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,465.5 | 793.0 | 1.85× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 2,194.0 | 1,185.5 | 1.85× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 2,198.0 | 1,185.0 | 1.85× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,907.0 | 2,638.5 | 1.86× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 24,970.8 | 13,422.2 | 1.86× faster |
| Array method: max | 1,024 elements | 745.4 | 400.2 | 1.86× faster |
| Output reuse: log2 | 8 × 3, float64 | 532.2 | 285.3 | 1.87× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 985.0 | 528.0 | 1.87× faster |
| sinh | 3 elements | 402.4 | 215.6 | 1.87× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 21,263.0 | 11,368.0 | 1.87× faster |
| where | 1,024 elements | 1,672.3 | 893.1 | 1.87× faster |
| Array method: all | 1,024 elements | 1,280.0 | 683.2 | 1.87× faster |
| Array protocol: pickle | 1,024 int64 elements | 4,579.1 | 2,442.2 | 1.87× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 21,507.5 | 11,462.5 | 1.88× faster |
| deg2rad | 3 elements | 327.5 | 174.5 | 1.88× faster |
| arcsinh | 3 elements | 402.7 | 214.4 | 1.88× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 20,657.0 | 10,994.5 | 1.88× faster |
| Array method: copy | 3 elements | 242.8 | 129.1 | 1.88× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 22,696.5 | 12,057.0 | 1.88× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 4,174.5 | 2,217.0 | 1.88× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 17,421.5 | 9,241.0 | 1.89× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 25,256.0 | 13,389.8 | 1.89× faster |
| Array method: flatten | 3 elements | 248.5 | 131.5 | 1.89× faster |
| Output reuse: log1p | 8 × 3, float64 | 561.8 | 297.1 | 1.89× faster |
| atleast 2d | 3 elements | 477.1 | 252.3 | 1.89× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 22,006.0 | 11,625.0 | 1.89× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 1,000.5 | 528.5 | 1.89× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 22,048.0 | 11,641.5 | 1.89× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,571.0 | 829.0 | 1.90× faster |
| Arguments: tobytes order | 512 × 3, float64 | 973.3 | 513.4 | 1.90× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,336.5 | 704.5 | 1.90× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 998.5 | 526.0 | 1.90× faster |
| atleast 2d | 1,024 elements | 478.8 | 252.0 | 1.90× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,455.0 | 765.0 | 1.90× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 25,756.9 | 13,534.8 | 1.90× faster |
| Arguments: bincount weights | 8 elements | 525.5 | 276.1 | 1.90× faster |
| size | 3 elements | 229.8 | 120.7 | 1.90× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,459.5 | 766.0 | 1.91× faster |
| concatenate | 1,024 elements | 1,063.6 | 558.0 | 1.91× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 21,657.0 | 11,360.5 | 1.91× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 2,253.8 | 1,179.5 | 1.91× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,373.0 | 718.5 | 1.91× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 4,408.5 | 2,304.0 | 1.91× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 4,528.5 | 2,365.0 | 1.91× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 4,415.5 | 2,302.5 | 1.92× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,130.0 | 1,632.0 | 1.92× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,566.0 | 815.5 | 1.92× faster |
| Output reuse: greater | 512 × 3, float64 | 817.0 | 425.0 | 1.92× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,601.5 | 833.0 | 1.92× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 3,851.5 | 2,002.5 | 1.92× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,124.0 | 583.5 | 1.93× faster |
| rint | 3 elements | 363.1 | 188.2 | 1.93× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 21,747.5 | 11,271.5 | 1.93× faster |
| Arguments: sort descending | 512 × 3, float64 | 11,896.2 | 6,163.6 | 1.93× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,814.0 | 1,457.5 | 1.93× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 9,133.5 | 4,723.5 | 1.93× faster |
| Output reuse: greater equal | 512 × 3, float64 | 823.0 | 425.1 | 1.94× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 3,864.5 | 1,995.0 | 1.94× faster |
| nvarray | 1,024 elements | 326.6 | 168.6 | 1.94× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,477.0 | 762.0 | 1.94× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,775.0 | 1,430.5 | 1.94× faster |
| negative | 1,024 elements | 579.6 | 298.7 | 1.94× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 22,321.0 | 11,500.5 | 1.94× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,764.5 | 908.5 | 1.94× faster |
| squeeze | 1 × 16 × 64 | 288.3 | 148.3 | 1.94× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,513.0 | 2,318.5 | 1.95× faster |
| logical xor | 3 elements | 369.6 | 189.7 | 1.95× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,503.5 | 771.0 | 1.95× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 9,344.5 | 4,788.5 | 1.95× faster |
| searchsorted | 1,024 elements | 13,560.3 | 6,947.3 | 1.95× faster |
| logical or | 3 elements | 373.5 | 191.3 | 1.95× faster |
| Output reuse: expm1 | 8 × 3, float64 | 545.0 | 279.1 | 1.95× faster |
| Arguments: fromiter count | 8 Python integers | 715.0 | 365.4 | 1.96× faster |
| integer add | 3 elements, int64 | 364.2 | 186.1 | 1.96× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,377.0 | 1,722.5 | 1.96× faster |
| integer less | 1,024 elements, int64 | 651.3 | 332.0 | 1.96× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,506.5 | 766.5 | 1.97× faster |
| 3D vector addition | pre-existing rows | 398.8 | 202.4 | 1.97× faster |
| arctan2 | 3 elements | 402.6 | 204.3 | 1.97× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,761.5 | 893.0 | 1.97× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,628.0 | 2,345.0 | 1.97× faster |
| diff | 1,024 elements | 2,159.9 | 1,094.2 | 1.97× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,152.0 | 1,595.0 | 1.98× faster |
| log10 | 3 elements | 382.8 | 193.7 | 1.98× faster |
| integer greater | 1,024 elements, int64 | 651.4 | 329.4 | 1.98× faster |
| 2D vector addition | pre-existing rows | 398.2 | 201.3 | 1.98× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,517.5 | 767.0 | 1.98× faster |
| Output reuse: divide | 8 × 3, float64 | 636.9 | 321.9 | 1.98× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,247.5 | 630.0 | 1.98× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 21,901.0 | 11,047.5 | 1.98× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 4,695.5 | 2,368.5 | 1.98× faster |
| 3D vector component-wise multiplication | pre-existing rows | 401.1 | 202.3 | 1.98× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,350.0 | 680.0 | 1.99× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,932.0 | 1,476.5 | 1.99× faster |
| integer less equal | 1,024 elements, int64 | 655.0 | 329.8 | 1.99× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,035.5 | 2,534.5 | 1.99× faster |
| log1p | 3 elements | 382.7 | 192.4 | 1.99× faster |
| expm1 | 3 elements | 376.6 | 189.2 | 1.99× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 1,031.5 | 518.0 | 1.99× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,350.5 | 1,682.5 | 1.99× faster |
| degrees | 3 elements | 327.4 | 164.4 | 1.99× faster |
| empty like | 1,024 elements | 311.6 | 156.4 | 1.99× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 3,170.5 | 1,590.5 | 1.99× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,071.5 | 2,042.0 | 1.99× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 3,258.0 | 1,634.0 | 1.99× faster |
| 2D vector component-wise multiplication | pre-existing rows | 400.9 | 201.0 | 1.99× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 1,394.6 | 699.0 | 2.00× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,353.0 | 678.0 | 2.00× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 418.5 | 209.5 | 2.00× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 4,608.5 | 2,307.0 | 2.00× faster |
| fmin.different | 3 elements | 389.0 | 194.7 | 2.00× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,310.0 | 655.5 | 2.00× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,104.0 | 2,051.5 | 2.00× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,197.0 | 2,597.0 | 2.00× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,097.0 | 2,543.5 | 2.00× faster |
| radians | 3 elements | 343.5 | 171.4 | 2.00× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,108.5 | 553.0 | 2.00× faster |
| divide | 3 elements | 361.0 | 180.0 | 2.01× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,252.0 | 2,617.0 | 2.01× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 6,798.0 | 3,383.0 | 2.01× faster |
| true divide | 3 elements | 356.7 | 177.5 | 2.01× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 26,967.7 | 13,402.2 | 2.01× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 6,812.0 | 3,382.5 | 2.01× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 21,807.5 | 10,819.0 | 2.02× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 701.5 | 347.5 | 2.02× faster |
| arcsin | 3 elements | 374.0 | 185.2 | 2.02× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 513.7 | 254.2 | 2.02× faster |
| log | 3 elements | 371.9 | 183.8 | 2.02× faster |
| 2D vector subtraction | pre-existing rows | 395.3 | 194.6 | 2.03× faster |
| signbit | 3 elements | 362.9 | 178.5 | 2.03× faster |
| 3D vector subtraction | pre-existing rows | 398.3 | 195.9 | 2.03× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 22,104.0 | 10,864.5 | 2.03× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 756.0 | 371.5 | 2.03× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,294.0 | 2,600.0 | 2.04× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,182.5 | 580.5 | 2.04× faster |
| vector norm: ord=2, axis=0 | 512 elements | 2,290.4 | 1,123.8 | 2.04× faster |
| where(condition): 2d | 8 × 2 | 668.8 | 328.0 | 2.04× faster |
| integer greater equal | 1,024 elements, int64 | 675.9 | 331.1 | 2.04× faster |
| take | 1,024 elements | 2,275.7 | 1,112.7 | 2.05× faster |
| Array method: flatten | 1,024 elements | 419.1 | 204.8 | 2.05× faster |
| log2 | 3 elements | 375.9 | 183.6 | 2.05× faster |
| arctan | 3 elements | 374.8 | 183.0 | 2.05× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 6,857.5 | 3,347.0 | 2.05× faster |
| Output reuse: add | 8 × 3, float64 | 647.5 | 315.9 | 2.05× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 1,724.0 | 840.5 | 2.05× faster |
| integer multiply | 3 elements, int64 | 373.3 | 181.9 | 2.05× faster |
| exp | 3 elements | 374.0 | 182.1 | 2.05× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 3,601.0 | 1,751.0 | 2.06× faster |
| cumprod | 1,024 elements | 5,216.6 | 2,532.5 | 2.06× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,558.5 | 755.5 | 2.06× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 1,990.0 | 964.5 | 2.06× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 438.0 | 212.0 | 2.07× faster |
| integer operator.less | 1,024 elements, int64 | 680.9 | 328.8 | 2.07× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 436.0 | 210.5 | 2.07× faster |
| integer operator.greater | 1,024 elements, int64 | 679.0 | 327.6 | 2.07× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,967.0 | 1,430.5 | 2.07× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 440.0 | 212.0 | 2.08× faster |
| abs | 1,024 elements | 618.2 | 297.8 | 2.08× faster |
| Output reuse: log10 | 8 × 3, float64 | 591.9 | 285.0 | 2.08× faster |
| integer operator.greater equal | 1,024 elements, int64 | 685.2 | 329.7 | 2.08× faster |
| Output reuse: multiply | 8 × 3, float64 | 648.9 | 312.2 | 2.08× faster |
| frombuffer | 1,024 elements | 248.4 | 119.3 | 2.08× faster |
| absolute | 1,024 elements | 620.3 | 297.8 | 2.08× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 18,724.5 | 8,984.5 | 2.08× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 536.4 | 257.3 | 2.08× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,223.0 | 1,545.0 | 2.09× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 727.5 | 348.5 | 2.09× faster |
| integer multiply | 1,024 elements, int64 | 786.0 | 376.4 | 2.09× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,193.0 | 571.0 | 2.09× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 1,386.4 | 663.5 | 2.09× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,098.5 | 1,482.5 | 2.09× faster |
| rad2deg | 3 elements | 343.7 | 164.4 | 2.09× faster |
| frombuffer | 3 elements | 249.7 | 119.4 | 2.09× faster |
| integer subtract | 3 elements, int64 | 363.9 | 173.9 | 2.09× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,184.0 | 565.5 | 2.09× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,994.0 | 1,428.5 | 2.10× faster |
| Output reuse: concatenate | 8 × 3, float64 | 806.0 | 384.5 | 2.10× faster |
| right shift | 3 elements | 363.5 | 173.3 | 2.10× faster |
| interp.periodic | 1,024 elements | 37,849.7 | 18,030.9 | 2.10× faster |
| integer remainder | 3 elements, int64 | 384.1 | 182.8 | 2.10× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,204.0 | 573.0 | 2.10× faster |
| integer mod | 3 elements, int64 | 384.4 | 182.5 | 2.11× faster |
| operator.divmod | 3 elements | 990.3 | 469.3 | 2.11× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,165.5 | 1,498.5 | 2.11× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 18,968.5 | 8,961.0 | 2.12× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,274.0 | 1,545.0 | 2.12× faster |
| Array method: astype | 3 elements | 308.5 | 145.3 | 2.12× faster |
| Output reuse: subtract | 8 × 3, float64 | 671.7 | 316.3 | 2.12× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,300.0 | 1,552.0 | 2.13× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,765.5 | 1,298.5 | 2.13× faster |
| isnan | 3 elements | 377.3 | 177.1 | 2.13× faster |
| Output reuse: less equal | 512 × 3, float64 | 817.1 | 383.1 | 2.13× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,676.5 | 1,723.0 | 2.13× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,615.0 | 2,630.5 | 2.13× faster |
| integer divmod | 3 elements, int64 | 963.3 | 451.2 | 2.13× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,579.5 | 2,144.5 | 2.14× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 415.5 | 194.5 | 2.14× faster |
| Output reuse: less | 512 × 3, float64 | 821.7 | 384.6 | 2.14× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 3,289.0 | 1,539.0 | 2.14× faster |
| Output reuse: equal | 512 × 3, float64 | 815.6 | 381.2 | 2.14× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 18,248.5 | 8,528.5 | 2.14× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 3,864.5 | 1,805.5 | 2.14× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,035.3 | 483.6 | 2.14× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,213.0 | 566.5 | 2.14× faster |
| left shift | 3 elements | 368.3 | 172.0 | 2.14× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,519.0 | 2,108.5 | 2.14× faster |
| integer floor divide | 3 elements, int64 | 385.2 | 179.5 | 2.15× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,134.0 | 1,460.0 | 2.15× faster |
| Arguments: argsort descending | 512 × 3, float64 | 12,447.5 | 5,796.5 | 2.15× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,094.5 | 1,441.0 | 2.15× faster |
| power | 1,024 elements | 16,711.6 | 7,779.6 | 2.15× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 7,867.0 | 3,662.0 | 2.15× faster |
| isinf | 3 elements | 379.7 | 176.5 | 2.15× faster |
| pow | 1,024 elements | 16,727.2 | 7,773.7 | 2.15× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,230.0 | 571.5 | 2.15× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,215.0 | 564.5 | 2.15× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 5,153.0 | 2,390.5 | 2.16× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 644.0 | 297.5 | 2.16× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,209.0 | 558.5 | 2.16× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 3,319.0 | 1,532.0 | 2.17× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 422.5 | 195.0 | 2.17× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,524.0 | 2,087.0 | 2.17× faster |
| integer operator.less equal | 1,024 elements, int64 | 710.2 | 327.6 | 2.17× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,774.5 | 1,741.0 | 2.17× faster |
| isfinite | 3 elements | 380.8 | 175.6 | 2.17× faster |
| Output reuse: concatenate | 512 × 3, float64 | 5,318.8 | 2,451.0 | 2.17× faster |
| copy | 3 elements | 434.7 | 200.2 | 2.17× faster |
| bitwise not | 1,024 elements | 572.9 | 263.2 | 2.18× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 18,383.5 | 8,433.0 | 2.18× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 9,143.5 | 4,180.0 | 2.19× faster |
| bitwise invert | 1,024 elements | 576.7 | 263.4 | 2.19× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,244.0 | 568.0 | 2.19× faster |
| arcsinh | 1,024 elements | 16,974.0 | 7,741.7 | 2.19× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,232.5 | 562.0 | 2.19× faster |
| argmax | 1,024 elements | 1,123.6 | 512.3 | 2.19× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 17,558.0 | 8,000.5 | 2.19× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 9,349.5 | 4,259.5 | 2.19× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 757.5 | 344.5 | 2.20× faster |
| integer equal | 1,024 elements, int64 | 601.7 | 273.6 | 2.20× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,631.5 | 2,105.0 | 2.20× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,793.0 | 814.5 | 2.20× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,413.5 | 642.0 | 2.20× faster |
| Output reuse: not equal | 512 × 3, float64 | 840.2 | 381.0 | 2.21× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,763.5 | 2,160.0 | 2.21× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 19,295.5 | 8,743.5 | 2.21× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 18,480.0 | 8,373.5 | 2.21× faster |
| hypot | 3 elements | 375.5 | 170.1 | 2.21× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 808.0 | 366.0 | 2.21× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 18,804.5 | 8,496.0 | 2.21× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 1,728.0 | 780.0 | 2.22× faster |
| integer not equal | 1,024 elements, int64 | 605.3 | 273.1 | 2.22× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 50,130.0 | 22,590.5 | 2.22× faster |
| invert | 1,024 elements | 585.4 | 263.6 | 2.22× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,036.0 | 1,367.0 | 2.22× faster |
| Output reuse: logical not | 8 × 3, float64 | 396.9 | 178.5 | 2.22× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,283.0 | 577.0 | 2.22× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,404.5 | 630.5 | 2.23× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 5,254.5 | 2,357.5 | 2.23× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 869.0 | 389.5 | 2.23× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 50,479.0 | 22,610.5 | 2.23× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,303.0 | 583.5 | 2.23× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,271.0 | 1,912.5 | 2.23× faster |
| Arguments: interp period | 512 elements | 16,327.6 | 7,309.1 | 2.23× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,279.0 | 572.0 | 2.24× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,274.0 | 569.0 | 2.24× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 5,340.5 | 2,384.5 | 2.24× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,016.5 | 1,346.0 | 2.24× faster |
| bitwise xor | 3 elements | 363.9 | 162.2 | 2.24× faster |
| Array method: copy | 1,024 elements | 454.5 | 202.5 | 2.24× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,908.5 | 2,186.0 | 2.25× faster |
| Arguments: take clip | 512 × 3, float64 | 2,451.7 | 1,091.5 | 2.25× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 17,452.5 | 7,766.0 | 2.25× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,327.5 | 590.5 | 2.25× faster |
| bitwise or | 3 elements | 364.4 | 161.9 | 2.25× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 3,866.7 | 1,717.2 | 2.25× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,157.0 | 1,401.5 | 2.25× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,295.5 | 575.0 | 2.25× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,253.0 | 556.0 | 2.25× faster |
| bitwise and | 3 elements | 363.4 | 161.0 | 2.26× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 19,444.0 | 8,609.0 | 2.26× faster |
| where(condition): 1d | 512 elements | 1,478.7 | 654.4 | 2.26× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,310.5 | 579.0 | 2.26× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,892.0 | 2,160.5 | 2.26× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,259.0 | 554.0 | 2.27× faster |
| sqrt out | 8 elements | 368.4 | 162.1 | 2.27× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,297.0 | 570.5 | 2.27× faster |
| ceil | 3 elements | 339.0 | 149.1 | 2.27× faster |
| integer operator.equal | 1,024 elements, int64 | 618.0 | 271.8 | 2.27× faster |
| Array protocol: pickle | 3 int64 elements | 4,187.7 | 1,841.1 | 2.27× faster |
| integer operator.multiply | 1,024 elements, int64 | 832.7 | 365.0 | 2.28× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 16,781.5 | 7,354.5 | 2.28× faster |
| integer power | 3 elements, int64 | 364.7 | 159.5 | 2.29× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 16,963.5 | 7,417.5 | 2.29× faster |
| cos | 3 elements | 341.8 | 149.4 | 2.29× faster |
| integer pow | 3 elements, int64 | 364.5 | 159.2 | 2.29× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 827.7 | 361.5 | 2.29× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,321.0 | 576.5 | 2.29× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 16,980.5 | 7,408.0 | 2.29× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 16,713.0 | 7,290.5 | 2.29× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,245.5 | 543.0 | 2.29× faster |
| concatenate | 3 elements | 610.8 | 265.9 | 2.30× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,832.5 | 2,102.0 | 2.30× faster |
| random.uniform | 1,024 elements | 8,463.0 | 3,677.6 | 2.30× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,210.0 | 525.5 | 2.30× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,305.5 | 566.5 | 2.30× faster |
| copy | 1,024 elements | 646.3 | 280.0 | 2.31× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 17,890.0 | 7,744.0 | 2.31× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 18,933.5 | 8,195.5 | 2.31× faster |
| tan | 3 elements | 341.3 | 147.5 | 2.31× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,602.0 | 691.0 | 2.32× faster |
| integer operator.remainder | 3 elements, int64 | 407.1 | 175.4 | 2.32× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,728.5 | 1,175.0 | 2.32× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,742.0 | 1,179.5 | 2.32× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,443.0 | 1,910.5 | 2.33× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 4,559.0 | 1,958.0 | 2.33× faster |
| vstack | 1,024 elements | 2,278.9 | 978.4 | 2.33× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,280.0 | 549.5 | 2.33× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 681.5 | 292.5 | 2.33× faster |
| Arguments: astype dtype | 8 × 3, float64 | 371.0 | 159.2 | 2.33× faster |
| integer operator.multiply | 3 elements, int64 | 402.0 | 172.5 | 2.33× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 18,825.5 | 8,077.5 | 2.33× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,325.5 | 1,426.0 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 838.5 | 359.5 | 2.33× faster |
| integer operator.subtract | 3 elements, int64 | 391.3 | 167.7 | 2.33× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 24,820.5 | 10,636.5 | 2.33× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,352.5 | 579.5 | 2.33× faster |
| floor | 3 elements | 352.5 | 151.0 | 2.33× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,825.0 | 1,209.5 | 2.34× faster |
| logical and | 3 elements | 373.0 | 159.6 | 2.34× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 3,239.7 | 1,386.1 | 2.34× faster |
| bitwise xor | 1,024 elements | 694.0 | 296.8 | 2.34× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 17,075.5 | 7,300.5 | 2.34× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 26,542.1 | 11,343.9 | 2.34× faster |
| Output reuse: vecdot | 8 × 3, float64 | 898.2 | 383.8 | 2.34× faster |
| Output reuse: sign | 8 × 3, float64 | 402.3 | 171.9 | 2.34× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 4,597.5 | 1,961.0 | 2.34× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 3,819.5 | 1,629.0 | 2.34× faster |
| integer abs | 1,024 elements, int64 | 620.6 | 264.6 | 2.35× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,345.5 | 573.5 | 2.35× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,072.0 | 1,735.5 | 2.35× faster |
| bitwise and | 1,024 elements | 686.9 | 292.4 | 2.35× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,287.0 | 547.5 | 2.35× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 5,736.9 | 2,440.4 | 2.35× faster |
| integer operator.invert | 1,024 elements, int64 | 606.4 | 257.8 | 2.35× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,269.5 | 539.0 | 2.36× faster |
| copysign | 3 elements | 396.0 | 168.0 | 2.36× faster |
| 3D vector component-wise division | pre-existing rows | 385.7 | 163.6 | 2.36× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 12,476.0 | 5,286.5 | 2.36× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,711.5 | 2,417.0 | 2.36× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 672.5 | 284.5 | 2.36× faster |
| integer operator.add | 3 elements, int64 | 410.6 | 173.5 | 2.37× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 2,453.6 | 1,034.5 | 2.37× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 19,158.5 | 8,075.0 | 2.37× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,774.5 | 2,012.0 | 2.37× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 1,111.5 | 468.0 | 2.38× faster |
| arctan | 1,024 elements | 6,210.6 | 2,614.0 | 2.38× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,289.0 | 542.5 | 2.38× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 3,749.5 | 1,578.0 | 2.38× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,322.5 | 556.5 | 2.38× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,376.5 | 579.0 | 2.38× faster |
| arccos | 3 elements | 339.1 | 142.5 | 2.38× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,110.5 | 1,727.0 | 2.38× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 791.5 | 332.5 | 2.38× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 26,321.0 | 11,046.5 | 2.38× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 26,029.0 | 10,923.5 | 2.38× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,128.5 | 473.5 | 2.38× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,777.0 | 2,003.5 | 2.38× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,031.0 | 1,687.5 | 2.39× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,763.0 | 737.5 | 2.39× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,289.0 | 539.0 | 2.39× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 635.0 | 265.5 | 2.39× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 841.0 | 351.5 | 2.39× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 1,314.0 | 549.0 | 2.39× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 588.6 | 245.8 | 2.39× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 17,831.5 | 7,445.5 | 2.39× faster |
| integer less | 3 elements, int64 | 367.0 | 152.7 | 2.40× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 849.0 | 353.0 | 2.41× faster |
| operator.floordiv | 3 elements | 414.4 | 172.3 | 2.41× faster |
| integer equal | 3 elements, int64 | 365.6 | 152.0 | 2.41× faster |
| integer less equal | 3 elements, int64 | 366.4 | 152.2 | 2.41× faster |
| Output reuse: rint | 8 × 3, float64 | 371.7 | 154.4 | 2.41× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 540.0 | 2.41× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 7,740.5 | 3,211.0 | 2.41× faster |
| integer absolute | 1,024 elements, int64 | 639.4 | 265.0 | 2.41× faster |
| maximum | 1,024 elements | 698.3 | 289.3 | 2.41× faster |
| transpose | 1 × 3 | 361.7 | 149.8 | 2.41× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 25,519.5 | 10,567.0 | 2.42× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 920.7 | 381.1 | 2.42× faster |
| integer greater equal | 3 elements, int64 | 367.0 | 151.9 | 2.42× faster |
| Arguments: stack dtype | 8 × 3, float64 | 2,080.5 | 860.0 | 2.42× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,847.0 | 1,176.5 | 2.42× faster |
| integer greater | 3 elements, int64 | 366.8 | 151.2 | 2.43× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 23,474.5 | 9,673.5 | 2.43× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,380.0 | 568.5 | 2.43× faster |
| Output reuse: ceil | 8 × 3, float64 | 385.3 | 158.7 | 2.43× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 7,770.5 | 3,199.5 | 2.43× faster |
| transpose | 16 × 64 | 363.6 | 149.7 | 2.43× faster |
| minimum | 1,024 elements | 699.6 | 288.0 | 2.43× faster |
| integer not equal | 3 elements, int64 | 366.6 | 150.8 | 2.43× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 704.6 | 289.7 | 2.43× faster |
| Output reuse: abs | 8 × 3, float64 | 388.2 | 159.2 | 2.44× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 1,777.0 | 728.5 | 2.44× faster |
| sin | 3 elements | 357.4 | 146.5 | 2.44× faster |
| isscalar | 3 elements | 677.1 | 277.5 | 2.44× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 23,523.0 | 9,630.0 | 2.44× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,931.0 | 1,197.0 | 2.45× faster |
| 2D vector component-wise division | pre-existing rows | 395.8 | 161.4 | 2.45× faster |
| Output reuse: left shift | 512 × 3, int64 | 1,124.5 | 458.5 | 2.45× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 18,144.5 | 7,388.5 | 2.46× faster |
| Output reuse: negative | 8 × 3, float64 | 388.8 | 158.3 | 2.46× faster |
| log1p | 1,024 elements | 8,344.9 | 3,397.2 | 2.46× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,305.9 | 531.6 | 2.46× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 661.0 | 269.0 | 2.46× faster |
| arcsin | 1,024 elements | 6,183.8 | 2,514.5 | 2.46× faster |
| Output reuse: positive | 8 × 3, float64 | 386.2 | 157.0 | 2.46× faster |
| invert | 3 elements | 344.2 | 139.9 | 2.46× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 2,368.9 | 962.2 | 2.46× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,397.5 | 567.5 | 2.46× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,784.0 | 1,129.5 | 2.46× faster |
| isscalar | 1,024 elements | 676.9 | 274.5 | 2.47× faster |
| less equal | 3 elements | 377.4 | 153.0 | 2.47× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,196.0 | 1,701.0 | 2.47× faster |
| divmod | 3 elements | 945.5 | 383.2 | 2.47× faster |
| Output reuse: floor | 8 × 3, float64 | 385.9 | 156.4 | 2.47× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 3,641.0 | 1,475.0 | 2.47× faster |
| copysign | 1,024 elements | 1,247.6 | 504.7 | 2.47× faster |
| Output reuse: sqrt | 8 × 3, float64 | 376.2 | 152.1 | 2.47× faster |
| integer minimum | 3 elements, int64 | 372.0 | 150.4 | 2.47× faster |
| integer operator.absolute | 1,024 elements, int64 | 643.9 | 260.2 | 2.47× faster |
| integer operator.not equal | 1,024 elements, int64 | 663.3 | 268.0 | 2.47× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,306.0 | 527.0 | 2.48× faster |
| integer maximum | 3 elements, int64 | 372.8 | 150.4 | 2.48× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 25,494.0 | 10,267.5 | 2.48× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 745.0 | 300.0 | 2.48× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 22,926.0 | 9,218.5 | 2.49× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 669.5 | 269.0 | 2.49× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,164.0 | 1,673.0 | 2.49× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 748.0 | 300.5 | 2.49× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,276.0 | 1,315.0 | 2.49× faster |
| equal | 3 elements | 382.6 | 153.5 | 2.49× faster |
| logical not | 3 elements | 343.1 | 137.4 | 2.50× faster |
| matmul | 1,024 elements | 839.3 | 336.1 | 2.50× faster |
| not equal | 3 elements | 380.5 | 152.3 | 2.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 897.0 | 359.0 | 2.50× faster |
| right shift | 1,024 elements | 779.0 | 311.4 | 2.50× faster |
| shape | 3 elements | 207.7 | 83.0 | 2.50× faster |
| bitwise or | 1,024 elements | 697.9 | 278.8 | 2.50× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,293.0 | 516.5 | 2.50× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,853.3 | 740.2 | 2.50× faster |
| sign | 3 elements | 341.4 | 136.3 | 2.50× faster |
| integer operator.power | 3 elements, int64 | 388.9 | 155.2 | 2.51× faster |
| nonzero | 3 elements | 529.4 | 211.2 | 2.51× faster |
| Output reuse: invert | 8 × 3, int64 | 374.4 | 149.3 | 2.51× faster |
| shape | 1,024 elements | 207.7 | 82.8 | 2.51× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 694.3 | 276.7 | 2.51× faster |
| in-place right shift | 1,024 elements | 1,348.5 | 537.0 | 2.51× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,976.5 | 1,582.5 | 2.51× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 5,550.5 | 2,207.5 | 2.51× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,912.0 | 1,555.5 | 2.51× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 8,293.5 | 3,297.0 | 2.52× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 25,834.5 | 10,269.5 | 2.52× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 5,530.5 | 2,198.0 | 2.52× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,256.0 | 499.0 | 2.52× faster |
| integer abs | 3 elements, int64 | 330.0 | 131.1 | 2.52× faster |
| log2 | 1,024 elements | 7,411.7 | 2,944.2 | 2.52× faster |
| result type | 1,024 elements | 183.6 | 72.9 | 2.52× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 894.5 | 355.0 | 2.52× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 889.5 | 353.0 | 2.52× faster |
| squared distance | 1,024 elements | 1,652.3 | 655.5 | 2.52× faster |
| logical and | 1,024 elements | 1,620.9 | 643.0 | 2.52× faster |
| operator.xor | 3 elements | 396.9 | 157.4 | 2.52× faster |
| integer operator.bitwise or | 3 elements, int64 | 394.5 | 156.3 | 2.52× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,077.0 | 426.5 | 2.53× faster |
| result type | 3 elements | 183.6 | 72.7 | 2.53× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,678.0 | 2,248.0 | 2.53× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,067.5 | 1,214.0 | 2.53× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,313.0 | 519.0 | 2.53× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,235.5 | 488.0 | 2.53× faster |
| less | 3 elements | 390.2 | 154.1 | 2.53× faster |
| integer operator.bitwise and | 3 elements, int64 | 398.0 | 157.0 | 2.54× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,671.0 | 2,237.0 | 2.54× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 895.5 | 353.0 | 2.54× faster |
| operator.left shift | 3 elements | 406.8 | 160.3 | 2.54× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 4,359.5 | 1,717.5 | 2.54× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,313.0 | 517.0 | 2.54× faster |
| minimum | 3 elements | 381.8 | 150.3 | 2.54× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 4,464.5 | 1,755.0 | 2.54× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 4,378.5 | 1,720.5 | 2.54× faster |
| Output reuse: arctan | 512 × 3, float64 | 8,914.8 | 3,500.9 | 2.55× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 5,603.5 | 2,200.5 | 2.55× faster |
| Output reuse: signbit | 8 × 3, float64 | 377.6 | 148.2 | 2.55× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 5,607.0 | 2,200.0 | 2.55× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,094.0 | 429.0 | 2.55× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 5,086.5 | 1,994.0 | 2.55× faster |
| operator.right shift | 3 elements | 414.5 | 162.4 | 2.55× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,913.0 | 1,532.0 | 2.55× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 1,371.0 | 536.5 | 2.56× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 5,103.0 | 1,995.5 | 2.56× faster |
| maximum | 3 elements | 381.3 | 149.1 | 2.56× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 13,081.5 | 5,114.5 | 2.56× faster |
| greater | 3 elements | 391.4 | 153.0 | 2.56× faster |
| reshape | 1,024 elements | 703.6 | 274.4 | 2.56× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,325.0 | 516.0 | 2.57× faster |
| operator.xor | 1,024 elements | 736.1 | 286.5 | 2.57× faster |
| bitwise not | 3 elements | 343.9 | 133.8 | 2.57× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 25,203.0 | 9,804.0 | 2.57× faster |
| Output reuse: fabs | 8 × 3, float64 | 397.8 | 154.7 | 2.57× faster |
| unique: return counts | 512 elements | 12,201.6 | 4,744.3 | 2.57× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 2,130.0 | 828.0 | 2.57× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,032.0 | 1,178.0 | 2.57× faster |
| bitwise invert | 3 elements | 344.2 | 133.7 | 2.57× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 23,773.5 | 9,227.5 | 2.58× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 25,231.0 | 9,787.0 | 2.58× faster |
| Output reuse: round | 8 × 3, float64 | 934.5 | 362.4 | 2.58× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,322.0 | 2,063.5 | 2.58× faster |
| interp.unordered | 3 elements | 797.9 | 309.2 | 2.58× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 4,437.5 | 1,718.5 | 2.58× faster |
| greater equal | 3 elements | 390.6 | 151.2 | 2.58× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 4,316.0 | 1,670.5 | 2.58× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,309.0 | 506.5 | 2.58× faster |
| unravel index | 3 elements | 814.2 | 315.0 | 2.58× faster |
| squeeze | 1 × 3 | 282.3 | 109.1 | 2.59× faster |
| Output reuse: isnan | 8 × 3, float64 | 391.4 | 151.2 | 2.59× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 8,404.0 | 3,244.5 | 2.59× faster |
| round.decimals | 3 elements | 2,253.9 | 869.6 | 2.59× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 877.5 | 338.5 | 2.59× faster |
| integer negative | 3 elements, int64 | 350.0 | 135.0 | 2.59× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 19,077.5 | 7,341.5 | 2.60× faster |
| frombuffer.offset | 1,024 elements | 479.5 | 184.3 | 2.60× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 18,143.5 | 6,968.0 | 2.60× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,083.0 | 415.5 | 2.61× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 3,618.0 | 1,387.5 | 2.61× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,313.0 | 503.5 | 2.61× faster |
| Output reuse: hypot | 8 × 3, float64 | 818.8 | 313.9 | 2.61× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,442.5 | 553.0 | 2.61× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,313.5 | 2,036.5 | 2.61× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 1,190.9 | 456.3 | 2.61× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,128.5 | 1,198.0 | 2.61× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,925.0 | 1,502.0 | 2.61× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,425.0 | 2,075.5 | 2.61× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 21,074.0 | 8,061.5 | 2.61× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,082.5 | 414.0 | 2.61× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 939.0 | 359.0 | 2.62× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,087.0 | 415.5 | 2.62× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,349.0 | 2,044.0 | 2.62× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,356.5 | 2,043.5 | 2.62× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,194.0 | 1,216.5 | 2.63× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,111.0 | 1,184.5 | 2.63× faster |
| integer absolute | 3 elements, int64 | 344.4 | 131.1 | 2.63× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,067.5 | 406.0 | 2.63× faster |
| interp | 3 elements | 803.1 | 305.4 | 2.63× faster |
| Arguments: tobytes order | 8 × 3, float64 | 400.7 | 152.3 | 2.63× faster |
| in-place mod | 3 elements | 923.5 | 351.0 | 2.63× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 19,069.0 | 7,245.5 | 2.63× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,389.0 | 2,044.5 | 2.64× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,346.0 | 510.5 | 2.64× faster |
| integer positive | 3 elements, int64 | 346.3 | 131.3 | 2.64× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,397.5 | 528.5 | 2.64× faster |
| Output reuse: isfinite | 8 × 3, float64 | 395.6 | 149.6 | 2.64× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 23,725.0 | 8,971.5 | 2.64× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 686.5 | 259.5 | 2.65× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 25,339.5 | 9,573.0 | 2.65× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 18,589.0 | 6,993.0 | 2.66× faster |
| positive | 3 elements | 348.5 | 131.1 | 2.66× faster |
| count nonzero | 3 elements | 269.1 | 101.2 | 2.66× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 699.5 | 263.0 | 2.66× faster |
| array equal | 1,024 elements | 1,571.7 | 590.8 | 2.66× faster |
| frombuffer.offset | 3 elements | 485.1 | 182.1 | 2.66× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 24,950.0 | 9,356.5 | 2.67× faster |
| Output reuse: isinf | 8 × 3, float64 | 394.2 | 147.6 | 2.67× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,257.0 | 470.0 | 2.67× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,256.5 | 469.5 | 2.68× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 18,781.5 | 7,008.0 | 2.68× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 18,268.0 | 6,799.0 | 2.69× faster |
| around.decimals | 3 elements | 2,358.0 | 876.6 | 2.69× faster |
| integer operator.less | 3 elements, int64 | 394.4 | 146.6 | 2.69× faster |
| sort | 3 elements, non-monotonic | 760.6 | 282.6 | 2.69× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,098.0 | 407.5 | 2.69× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,105.5 | 410.0 | 2.70× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 3,803.0 | 1,409.5 | 2.70× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,293.5 | 1,219.0 | 2.70× faster |
| integer operator.greater equal | 3 elements, int64 | 396.3 | 146.6 | 2.70× faster |
| dot | 1,024 elements | 640.0 | 236.5 | 2.71× faster |
| Output reuse: log2 | 512 × 3, float64 | 10,812.2 | 3,992.3 | 2.71× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,299.5 | 479.5 | 2.71× faster |
| Output reuse: arcsin | 512 × 3, float64 | 9,227.1 | 3,403.0 | 2.71× faster |
| Output reuse: isneginf | 512 × 3, float64 | 2,029.2 | 747.8 | 2.71× faster |
| integer operator.equal | 3 elements, int64 | 401.5 | 147.8 | 2.72× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,315.0 | 484.0 | 2.72× faster |
| fliplr | 1,024 elements | 345.1 | 127.0 | 2.72× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,174.0 | 432.0 | 2.72× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,298.0 | 477.5 | 2.72× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 24,180.0 | 8,893.0 | 2.72× faster |
| integer operator.less equal | 3 elements, int64 | 396.3 | 145.7 | 2.72× faster |
| integer operator.greater | 3 elements, int64 | 395.6 | 145.4 | 2.72× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,340.5 | 492.5 | 2.72× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 13,054.5 | 4,796.0 | 2.72× faster |
| integer operator.not equal | 3 elements, int64 | 395.3 | 145.2 | 2.72× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 18,245.0 | 6,698.0 | 2.72× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,088.0 | 399.0 | 2.73× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 1,106.0 | 405.5 | 2.73× faster |
| linspace: dtype=bool | 512 samples | 6,057.2 | 2,219.9 | 2.73× faster |
| integer operator.invert | 3 elements, int64 | 349.6 | 128.1 | 2.73× faster |
| reshape | 3 elements | 688.6 | 252.3 | 2.73× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,058.0 | 1,119.5 | 2.73× faster |
| Output reuse: log1p | 512 × 3, float64 | 12,850.2 | 4,703.1 | 2.73× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,207.0 | 441.0 | 2.74× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 1,063.5 | 388.5 | 2.74× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,300.0 | 1,205.0 | 2.74× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.5 | 401.5 | 2.74× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,339.5 | 2,312.0 | 2.74× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,090.0 | 397.5 | 2.74× faster |
| linspace: dtype=float64 | 512 samples | 5,482.6 | 1,999.2 | 2.74× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,211.5 | 441.5 | 2.74× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 23,269.5 | 8,476.0 | 2.75× faster |
| operator.right shift | 1,024 elements | 831.2 | 302.7 | 2.75× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,305.5 | 475.0 | 2.75× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,258.5 | 457.5 | 2.75× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 690.5 | 251.0 | 2.75× faster |
| diag | 3 elements | 976.5 | 354.9 | 2.75× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,102.0 | 400.5 | 2.75× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,964.5 | 713.5 | 2.75× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 407.1 | 147.8 | 2.75× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 3,876.0 | 1,407.0 | 2.75× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 4,532.5 | 1,642.0 | 2.76× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 4,125.5 | 1,494.0 | 2.76× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,319.0 | 477.0 | 2.77× faster |
| linspace: dtype=int64 | 512 samples | 6,814.0 | 2,463.9 | 2.77× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,218.0 | 1,524.5 | 2.77× faster |
| integer operator.negative | 3 elements, int64 | 357.2 | 129.1 | 2.77× faster |
| arccos | 1,024 elements | 6,329.1 | 2,285.5 | 2.77× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,147.5 | 1,497.0 | 2.77× faster |
| 3D vector absolute value | pre-existing rows | 343.0 | 123.7 | 2.77× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,426.5 | 2,317.0 | 2.77× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,300.0 | 1,549.0 | 2.78× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 4,431.0 | 1,595.5 | 2.78× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,973.5 | 1,068.5 | 2.78× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 3,846.0 | 1,382.0 | 2.78× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,224.5 | 440.0 | 2.78× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 1,109.5 | 397.5 | 2.79× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,238.0 | 443.5 | 2.79× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,303.0 | 466.5 | 2.79× faster |
| array equiv | 1,024 elements | 1,907.1 | 682.7 | 2.79× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,361.0 | 1,202.0 | 2.80× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,086.0 | 1,103.0 | 2.80× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,287.0 | 1,174.0 | 2.80× faster |
| inner | 1,024 elements | 796.0 | 284.3 | 2.80× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,231.0 | 439.5 | 2.80× faster |
| fliplr | 3 elements | 344.1 | 122.8 | 2.80× faster |
| integer operator.positive | 3 elements, int64 | 352.3 | 125.7 | 2.80× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,069.5 | 381.5 | 2.80× faster |
| sqrt | 3 elements | 341.3 | 121.7 | 2.80× faster |
| Arguments: unique equal nan | 512 elements | 11,111.1 | 3,959.3 | 2.81× faster |
| integer operator.absolute | 3 elements, int64 | 350.6 | 124.9 | 2.81× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,432.5 | 2,290.0 | 2.81× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 3,587.0 | 1,275.0 | 2.81× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,333.0 | 1,539.0 | 2.82× faster |
| 2D vector unary plus | pre-existing rows | 353.9 | 125.6 | 2.82× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,424.5 | 505.5 | 2.82× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,295.0 | 459.5 | 2.82× faster |
| 2D vector absolute value | pre-existing rows | 347.6 | 123.3 | 2.82× faster |
| Arguments: stack axis | 8 × 3, float64 | 2,213.2 | 784.9 | 2.82× faster |
| 3D vector unary plus | pre-existing rows | 354.3 | 125.6 | 2.82× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,263.0 | 446.5 | 2.83× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 21,557.5 | 7,621.0 | 2.83× faster |
| Output reuse: arccos | 512 × 3, float64 | 9,519.1 | 3,364.4 | 2.83× faster |
| Arguments: index range | 512 × 3, float64 | 26,745.9 | 9,452.4 | 2.83× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 17,795.5 | 6,289.0 | 2.83× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,484.5 | 2,291.5 | 2.83× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,333.5 | 1,530.0 | 2.83× faster |
| arange | 3 elements | 372.2 | 131.4 | 2.83× faster |
| Output reuse: sign | 512 × 3, float64 | 1,712.1 | 604.4 | 2.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,325.5 | 467.5 | 2.84× faster |
| Arguments: take wrap | 512 × 3, float64 | 3,114.2 | 1,097.8 | 2.84× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,387.5 | 489.0 | 2.84× faster |
| stack | 1,024 elements | 2,582.8 | 910.1 | 2.84× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,238.0 | 436.0 | 2.84× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 570.3 | 200.7 | 2.84× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,447.0 | 1,213.0 | 2.84× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 5,095.3 | 1,791.5 | 2.84× faster |
| variable-count repeat | 512 elements, float64, reversed | 15,594.5 | 5,482.5 | 2.84× faster |
| vstack | 3 elements | 1,825.1 | 641.5 | 2.85× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,330.5 | 467.0 | 2.85× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 4,412.5 | 1,548.0 | 2.85× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,371.5 | 1,533.5 | 2.85× faster |
| integer true divide | 3 elements, int64 | 831.7 | 291.7 | 2.85× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 17,933.5 | 6,282.5 | 2.85× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,244.0 | 435.0 | 2.86× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,410.0 | 1,542.0 | 2.86× faster |
| in-place floor divide | 3 elements | 908.0 | 317.0 | 2.86× faster |
| integer divide | 3 elements, int64 | 834.4 | 291.3 | 2.86× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,307.5 | 455.0 | 2.87× faster |
| variable-count repeat | 512 elements, float64, contiguous | 15,006.0 | 5,210.0 | 2.88× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,442.0 | 500.5 | 2.88× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 1,111.0 | 385.5 | 2.88× faster |
| column stack | 3 elements | 1,641.5 | 568.8 | 2.89× faster |
| absolute | 3 elements | 356.6 | 123.5 | 2.89× faster |
| abs | 3 elements | 356.7 | 123.5 | 2.89× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 24,210.0 | 8,382.0 | 2.89× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,120.0 | 387.5 | 2.89× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,364.5 | 472.0 | 2.89× faster |
| arange | 1,024 elements | 683.8 | 236.5 | 2.89× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,435.0 | 495.5 | 2.90× faster |
| vecdot | 1,024 elements | 820.3 | 283.2 | 2.90× faster |
| variable-count repeat | 512 elements, int64, contiguous | 14,826.5 | 5,115.0 | 2.90× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,299.5 | 448.0 | 2.90× faster |
| variable-count repeat | 512 elements, int64, reversed | 15,509.5 | 5,337.0 | 2.91× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,282.5 | 441.0 | 2.91× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,340.0 | 460.5 | 2.91× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 13,105.9 | 4,500.1 | 2.91× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,254.0 | 430.0 | 2.92× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,885.5 | 1,674.5 | 2.92× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,994.5 | 1,707.5 | 2.93× faster |
| negative | 3 elements | 359.5 | 122.9 | 2.93× faster |
| squared length | 1,024 elements | 666.6 | 227.6 | 2.93× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,574.0 | 1,900.0 | 2.93× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,287.0 | 438.5 | 2.94× faster |
| diag | 32 elements | 1,317.2 | 448.7 | 2.94× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,865.1 | 634.9 | 2.94× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,295.0 | 440.0 | 2.94× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 1,053.2 | 357.6 | 2.95× faster |
| Output reuse: clip | 8 × 3, float64 | 1,863.8 | 632.2 | 2.95× faster |
| random.randint | 1,024 elements | 11,650.4 | 3,950.9 | 2.95× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,494.5 | 506.6 | 2.95× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,252.0 | 1,441.0 | 2.95× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,649.5 | 1,236.5 | 2.95× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,564.5 | 1,545.0 | 2.95× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,683.5 | 1,245.0 | 2.96× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 4,529.0 | 1,530.0 | 2.96× faster |
| broadcast arrays | 1,024 elements | 1,048.4 | 353.9 | 2.96× faster |
| Output reuse: divmod | 512 × 3, float64 | 14,955.7 | 5,037.2 | 2.97× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 8,290.0 | 2,792.0 | 2.97× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,481.5 | 2,181.0 | 2.97× faster |
| broadcast arrays | 3 elements | 1,055.2 | 354.4 | 2.98× faster |
| expm1 | 1,024 elements | 7,459.4 | 2,500.0 | 2.98× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,102.0 | 369.0 | 2.99× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,335.0 | 447.0 | 2.99× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,623.0 | 1,546.5 | 2.99× faster |
| Arguments: diff order axis | 512 × 3, float64 | 9,471.4 | 3,158.3 | 3.00× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,709.0 | 1,236.0 | 3.00× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 3,997.0 | 1,331.5 | 3.00× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,129.0 | 376.0 | 3.00× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,296.5 | 431.5 | 3.00× faster |
| Output reuse: isposinf | 512 × 3, float64 | 2,539.5 | 844.8 | 3.01× faster |
| Output reuse: radians | 512 × 3, float64 | 2,398.4 | 796.5 | 3.01× faster |
| left shift | 1,024 elements | 710.8 | 236.0 | 3.01× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 2,178.6 | 722.9 | 3.01× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,771.0 | 1,250.5 | 3.02× faster |
| linspace: retstep=True | 512 samples | 5,148.7 | 1,706.8 | 3.02× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 2,169.5 | 719.0 | 3.02× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 1,040.9 | 344.9 | 3.02× faster |
| operator.matmul | 1,024 elements | 885.4 | 293.3 | 3.02× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,426.5 | 472.5 | 3.02× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 3,741.0 | 1,239.0 | 3.02× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,475.0 | 488.5 | 3.02× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 8,261.5 | 2,733.5 | 3.02× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,339.0 | 442.0 | 3.03× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,580.5 | 1,511.0 | 3.03× faster |
| Arguments: take wrap | 8 × 3, float64 | 1,002.3 | 330.5 | 3.03× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 3,773.5 | 1,243.0 | 3.04× faster |
| Arguments: reshape copy | 8 × 3, float64 | 1,089.0 | 358.7 | 3.04× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,714.5 | 1,223.0 | 3.04× faster |
| ptp | 1,024 elements | 2,386.0 | 785.5 | 3.04× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 1,090.6 | 359.0 | 3.04× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,467.5 | 483.0 | 3.04× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,700.0 | 2,205.0 | 3.04× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,144.5 | 376.5 | 3.04× faster |
| Arguments: index range | 8 × 3, float64 | 2,071.2 | 680.9 | 3.04× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,729.5 | 1,225.5 | 3.04× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,435.0 | 471.5 | 3.04× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,358.5 | 446.0 | 3.05× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,333.5 | 437.0 | 3.05× faster |
| integer operator.true divide | 3 elements, int64 | 857.5 | 280.9 | 3.05× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,913.5 | 1,281.5 | 3.05× faster |
| integer positive | 1,024 elements, int64 | 597.3 | 195.5 | 3.06× faster |
| flatnonzero | 3 elements | 913.1 | 298.6 | 3.06× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,582.5 | 1,498.5 | 3.06× faster |
| bool | scalar 1,024 | 255.8 | 83.6 | 3.06× faster |
| bool | scalar 3 | 255.5 | 83.5 | 3.06× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,840.5 | 1,254.0 | 3.06× faster |
| operator.divmod | 1,024 elements | 10,140.7 | 3,310.6 | 3.06× faster |
| Output reuse: floor divide | 512 × 3, float64 | 13,661.2 | 4,459.9 | 3.06× faster |
| random.rand | 3 elements | 539.1 | 175.9 | 3.06× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,594.0 | 1,498.5 | 3.07× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,728.0 | 1,537.0 | 3.08× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,427.0 | 1,439.0 | 3.08× faster |
| nanmin | 1,024 elements, finite/NaN | 2,750.1 | 893.2 | 3.08× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,352.0 | 439.0 | 3.08× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 3,560.5 | 1,155.5 | 3.08× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 3,672.5 | 1,191.5 | 3.08× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,330.0 | 431.5 | 3.08× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,359.0 | 440.5 | 3.09× faster |
| integer divmod | 1,024 elements, int64 | 10,166.4 | 3,292.6 | 3.09× faster |
| isneginf | 1,024 elements | 1,764.5 | 571.0 | 3.09× faster |
| argmin | 1,024 elements | 1,140.6 | 368.8 | 3.09× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,812.0 | 1,232.0 | 3.09× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,870.1 | 603.7 | 3.10× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 21,633.0 | 6,978.5 | 3.10× faster |
| Output reuse: maximum | 512 × 3, float64 | 1,391.9 | 449.0 | 3.10× faster |
| Arguments: take clip | 8 × 3, float64 | 997.9 | 321.8 | 3.10× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 21,632.0 | 6,969.5 | 3.10× faster |
| integer floor divide | 1,024 elements, int64 | 8,282.7 | 2,668.5 | 3.10× faster |
| Arguments: clip bounds | 512 × 3, float64 | 2,531.4 | 815.5 | 3.10× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,334.5 | 429.5 | 3.11× faster |
| diff | 3 elements | 1,645.7 | 529.1 | 3.11× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,305.5 | 419.5 | 3.11× faster |
| ix  | 1,024 elements | 1,877.2 | 602.9 | 3.11× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 363.7 | 116.8 | 3.11× faster |
| 3D vector negation | pre-existing rows | 363.0 | 116.5 | 3.12× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,344.5 | 431.0 | 3.12× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,015.0 | 1,285.5 | 3.12× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,658.5 | 1,171.0 | 3.12× faster |
| operator.floordiv | 1,024 elements | 8,309.6 | 2,659.4 | 3.12× faster |
| Output reuse: minimum | 512 × 3, float64 | 1,397.7 | 446.3 | 3.13× faster |
| 2D vector negation | pre-existing rows | 362.9 | 115.8 | 3.13× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 21,404.0 | 6,815.0 | 3.14× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,444.0 | 1,733.0 | 3.14× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,332.5 | 424.0 | 3.14× faster |
| Output reuse: fmax | 8 × 3, float64 | 662.3 | 210.0 | 3.15× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 661.4 | 209.6 | 3.16× faster |
| integer operator.positive | 1,024 elements, int64 | 622.6 | 197.3 | 3.16× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,396.5 | 442.5 | 3.16× faster |
| Array method: prod | 1,024 elements | 1,710.1 | 541.0 | 3.16× faster |
| Array method: prod | 3 elements | 636.5 | 201.3 | 3.16× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 760.0 | 240.0 | 3.17× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 22,276.5 | 7,019.0 | 3.17× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,799.0 | 1,512.0 | 3.17× faster |
| array equiv | 3 elements | 1,513.8 | 476.8 | 3.17× faster |
| array equal | 3 elements | 1,232.8 | 387.9 | 3.18× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,055.5 | 1,589.5 | 3.18× faster |
| Array protocol: contains | 1,024 int64 elements | 1,814.2 | 569.2 | 3.19× faster |
| deg2rad | 1,024 elements | 1,759.3 | 551.7 | 3.19× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,981.0 | 1,561.5 | 3.19× faster |
| distance | 1,024 elements | 2,227.3 | 697.8 | 3.19× faster |
| nanmax | 1,024 elements, finite/NaN | 2,826.1 | 885.3 | 3.19× faster |
| radians | 1,024 elements | 1,751.2 | 548.1 | 3.20× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,972.0 | 1,556.0 | 3.20× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,381.5 | 1,683.5 | 3.20× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,809.0 | 1,191.5 | 3.20× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,421.0 | 1,695.5 | 3.20× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 664.0 | 207.4 | 3.20× faster |
| Arguments: searchsorted right | 512 elements | 967.8 | 301.7 | 3.21× faster |
| log10 | 1,024 elements | 9,352.1 | 2,912.2 | 3.21× faster |
| full | 1,024 elements | 974.0 | 301.8 | 3.23× faster |
| ix  | 3 elements | 1,874.8 | 580.2 | 3.23× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,317.5 | 407.5 | 3.23× faster |
| all | 1,024 elements | 2,024.3 | 626.1 | 3.23× faster |
| Output reuse: fmax | 512 × 3, float64 | 1,391.2 | 430.0 | 3.24× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 3,806.5 | 1,176.0 | 3.24× faster |
| eye | 2 × 2 | 1,075.5 | 331.6 | 3.24× faster |
| Output reuse: maximum | 8 × 3, float64 | 667.7 | 205.8 | 3.24× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,870.5 | 1,191.5 | 3.25× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,351.0 | 415.0 | 3.26× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,007.5 | 1,230.0 | 3.26× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,941.0 | 1,209.0 | 3.26× faster |
| in-place power | 3 elements | 457.5 | 140.0 | 3.27× faster |
| Output reuse: fmin | 512 × 3, float64 | 1,390.9 | 425.6 | 3.27× faster |
| Output reuse: fmin | 8 × 3, float64 | 664.1 | 203.2 | 3.27× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 6,906.2 | 2,112.6 | 3.27× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 1,062.5 | 325.0 | 3.27× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,964.0 | 1,211.0 | 3.27× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,482.3 | 452.8 | 3.27× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,035.5 | 1,231.0 | 3.28× faster |
| trace | 32 × 32 | 1,008.7 | 307.0 | 3.29× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,504.3 | 457.8 | 3.29× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,496.5 | 454.5 | 3.29× faster |
| Output reuse: minimum | 8 × 3, float64 | 670.5 | 203.2 | 3.30× faster |
| moveaxis | 1 × 3 | 2,080.9 | 629.1 | 3.31× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,087.5 | 1,235.5 | 3.31× faster |
| moveaxis | 16 × 64 | 2,081.3 | 628.5 | 3.31× faster |
| operator.left shift | 1,024 elements | 728.3 | 219.8 | 3.31× faster |
| Array method: min | 3 elements | 542.8 | 163.6 | 3.32× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 703.8 | 211.6 | 3.33× faster |
| Arguments: clip aliases | 512 × 3, float64 | 3,041.6 | 913.9 | 3.33× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,190.5 | 357.5 | 3.33× faster |
| cumsum | 1,024 elements | 3,895.2 | 1,169.0 | 3.33× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 2,104.0 | 630.5 | 3.34× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,906.8 | 570.6 | 3.34× faster |
| full like | 1,024 elements | 1,152.9 | 344.9 | 3.34× faster |
| Output reuse: expm1 | 512 × 3, float64 | 11,573.1 | 3,462.0 | 3.34× faster |
| Array protocol: reversed | 1,024 int64 elements | 26,267.8 | 7,857.1 | 3.34× faster |
| Output reuse: equal | 8 × 3, float64 | 647.0 | 193.2 | 3.35× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 3,865.0 | 1,154.0 | 3.35× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 2,944.0 | 877.5 | 3.35× faster |
| Array method: sum | 1,024 elements | 768.1 | 228.7 | 3.36× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,888.5 | 1,455.0 | 3.36× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,067.5 | 1,210.5 | 3.36× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,952.5 | 1,175.0 | 3.36× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,817.0 | 1,424.0 | 3.38× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 2,962.4 | 875.3 | 3.38× faster |
| hstack | 1,024 elements | 1,907.4 | 561.6 | 3.40× faster |
| Array method: max | 3 elements | 549.7 | 161.7 | 3.40× faster |
| Output reuse: argmax | 8 × 3, float64 | 911.7 | 268.0 | 3.40× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,431.5 | 420.5 | 3.40× faster |
| Output reuse: log10 | 512 × 3, float64 | 13,657.0 | 4,011.7 | 3.40× faster |
| Output reuse: less | 8 × 3, float64 | 651.7 | 191.4 | 3.40× faster |
| Output reuse: stack | 8 × 3, float64 | 2,240.2 | 656.4 | 3.41× faster |
| take | 3 elements | 865.4 | 253.1 | 3.42× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 19,523.5 | 5,701.5 | 3.42× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,845.5 | 1,415.0 | 3.42× faster |
| sum method: out | 8 × 4 × 3, float64 | 1,826.9 | 533.4 | 3.43× faster |
| vector norm: ord=0, axis=0 | 512 elements | 3,108.6 | 907.6 | 3.43× faster |
| Array method: any | 3 elements | 1,129.9 | 329.8 | 3.43× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 21,054.0 | 6,143.5 | 3.43× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 6,115.0 | 1,784.0 | 3.43× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 1,065.5 | 310.5 | 3.43× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 6,147.0 | 1,790.5 | 3.43× faster |
| Output reuse: not equal | 8 × 3, float64 | 668.0 | 194.4 | 3.44× faster |
| Output reuse: ptp | 8 × 3, float64 | 3,217.4 | 935.3 | 3.44× faster |
| Output reuse: greater | 8 × 3, float64 | 653.6 | 190.0 | 3.44× faster |
| Output reuse: greater equal | 8 × 3, float64 | 654.8 | 189.9 | 3.45× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 4,841.5 | 1,404.0 | 3.45× faster |
| trace | 1 × 3 | 988.2 | 285.8 | 3.46× faster |
| in-place left shift | 1,024 elements | 1,215.5 | 351.5 | 3.46× faster |
| where(condition): 2d | 512 × 2 | 5,457.1 | 1,575.5 | 3.46× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 18,486.0 | 5,332.5 | 3.47× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 811.5 | 234.0 | 3.47× faster |
| Output reuse: argmin | 8 × 3, float64 | 913.1 | 263.0 | 3.47× faster |
| eye | 32 × 32 | 1,471.3 | 423.7 | 3.47× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 4,902.5 | 1,409.5 | 3.48× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 4,856.5 | 1,395.5 | 3.48× faster |
| sin out | 512 elements | 4,006.4 | 1,147.1 | 3.49× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,345.5 | 385.0 | 3.49× faster |
| isposinf | 1,024 elements | 2,205.7 | 630.9 | 3.50× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 11,706.0 | 3,347.0 | 3.50× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,866.0 | 1,388.0 | 3.51× faster |
| Output reuse: less equal | 8 × 3, float64 | 658.7 | 187.8 | 3.51× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,583.0 | 1,304.0 | 3.51× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 4,116.5 | 1,169.5 | 3.52× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,860.5 | 1,380.5 | 3.52× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 19,940.5 | 5,655.0 | 3.53× faster |
| rollaxis | 16 × 64 | 621.8 | 176.3 | 3.53× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,466.5 | 1,266.0 | 3.53× faster |
| Output reuse: copysign | 8 × 3, float64 | 648.4 | 183.6 | 3.53× faster |
| rollaxis | 1 × 3 | 616.8 | 173.9 | 3.55× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 11,728.5 | 3,295.5 | 3.56× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 21,705.0 | 6,091.5 | 3.56× faster |
| intp | scalar 3 | 289.7 | 81.2 | 3.57× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 21,966.5 | 6,151.0 | 3.57× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 27,746.5 | 7,769.0 | 3.57× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,622.0 | 1,294.0 | 3.57× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,192.0 | 333.5 | 3.57× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 2,555.1 | 714.8 | 3.57× faster |
| intp | scalar 1,024 | 289.8 | 80.9 | 3.58× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 12,879.5 | 3,592.0 | 3.59× faster |
| int64 | scalar 3 | 292.0 | 81.4 | 3.59× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,286.0 | 358.0 | 3.59× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 3,778.4 | 1,051.7 | 3.59× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,570.0 | 1,271.0 | 3.60× faster |
| cross | 1,024 × 3 | 22,959.4 | 6,383.1 | 3.60× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,743.0 | 1,318.5 | 3.60× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,732.5 | 1,313.5 | 3.60× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,435.0 | 1,230.5 | 3.60× faster |
| degrees | 1,024 elements | 1,747.7 | 483.7 | 3.61× faster |
| Output reuse: cos | 512 × 3, float64 | 10,697.0 | 2,958.7 | 3.62× faster |
| sin | 1,024 elements | 6,838.5 | 1,887.7 | 3.62× faster |
| rad2deg | 1,024 elements | 1,749.5 | 482.5 | 3.63× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 3,349.7 | 923.7 | 3.63× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,490.5 | 411.0 | 3.63× faster |
| ravel multi index | 3 elements | 949.7 | 261.8 | 3.63× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 13,056.0 | 3,596.0 | 3.63× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 11,828.5 | 3,246.0 | 3.64× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,546.5 | 1,247.0 | 3.65× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,121.0 | 307.0 | 3.65× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 11,654.0 | 3,190.0 | 3.65× faster |
| Arguments: fromiter count | 512 Python integers | 10,345.0 | 2,826.5 | 3.66× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,641.5 | 1,268.0 | 3.66× faster |
| stack | 3 elements | 1,792.5 | 489.5 | 3.66× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 6,615.0 | 1,805.0 | 3.66× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,646.5 | 1,537.5 | 3.67× faster |
| Output reuse: positive | 512 × 3, float64 | 1,003.5 | 273.0 | 3.68× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 13,025.0 | 3,543.0 | 3.68× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 2,530.5 | 688.0 | 3.68× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 3,765.5 | 1,023.2 | 3.68× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,675.0 | 1,542.0 | 3.68× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 12,733.0 | 3,456.0 | 3.68× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 11,856.5 | 3,217.5 | 3.69× faster |
| argwhere | 1,024 elements | 5,242.9 | 1,419.8 | 3.69× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,604.0 | 1,245.5 | 3.70× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,576.5 | 1,238.0 | 3.70× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,737.5 | 1,280.0 | 3.70× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 11,652.0 | 3,148.0 | 3.70× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,689.0 | 1,535.5 | 3.70× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 4,980.5 | 1,342.5 | 3.71× faster |
| Array protocol: iter | 1,024 int64 elements | 28,712.1 | 7,738.1 | 3.71× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,716.0 | 1,540.0 | 3.71× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,595.0 | 1,237.5 | 3.71× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,658.5 | 1,252.5 | 3.72× faster |
| cos | 1,024 elements | 7,595.4 | 2,039.8 | 3.72× faster |
| Output reuse: sin | 512 × 3, float64 | 10,187.0 | 2,735.2 | 3.72× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,579.5 | 1,227.0 | 3.73× faster |
| linspace: endpoint=False | 512 samples | 4,725.5 | 1,264.1 | 3.74× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 3,232.5 | 862.0 | 3.75× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 19,792.0 | 5,277.0 | 3.75× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,643.5 | 1,237.0 | 3.75× faster |
| Arguments: index tuple | 8 × 3, float64 | 1,594.5 | 424.3 | 3.76× faster |
| Output reuse: degrees | 512 × 3, float64 | 2,412.4 | 640.6 | 3.77× faster |
| int64 | scalar 1,024 | 306.7 | 81.4 | 3.77× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,704.5 | 1,247.0 | 3.77× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 850.5 | 225.4 | 3.77× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 860.1 | 227.6 | 3.78× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 1,130.5 | 299.0 | 3.78× faster |
| around | 1,024 elements | 1,372.9 | 363.0 | 3.78× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 2,427.2 | 641.4 | 3.78× faster |
| Arguments: index tuple | 512 × 3, float64 | 1,579.9 | 417.2 | 3.79× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 1,215.1 | 320.8 | 3.79× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 3,757.2 | 990.9 | 3.79× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 1,490.0 | 392.5 | 3.80× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 5,031.0 | 1,324.0 | 3.80× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,625.5 | 1,215.0 | 3.81× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 19,146.5 | 5,016.5 | 3.82× faster |
| linalg.norm | 1,024 elements | 1,198.1 | 313.4 | 3.82× faster |
| Arguments: searchsorted right | 8 elements | 919.3 | 240.1 | 3.83× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 1,221.9 | 319.1 | 3.83× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 5,149.0 | 1,342.5 | 3.84× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 5,074.0 | 1,322.5 | 3.84× faster |
| fromiter | 1,024 elements | 19,902.4 | 5,187.1 | 3.84× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,441.5 | 375.0 | 3.84× faster |
| Output reuse: tan | 512 × 3, float64 | 11,023.2 | 2,864.6 | 3.85× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,287.0 | 592.5 | 3.86× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 6,664.5 | 1,725.5 | 3.86× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 12,393.0 | 3,207.5 | 3.86× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 878.6 | 227.3 | 3.87× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,315.5 | 599.0 | 3.87× faster |
| Output reuse: copysign | 512 × 3, float64 | 1,873.5 | 484.2 | 3.87× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,030.0 | 1,041.5 | 3.87× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 1,978.2 | 510.6 | 3.87× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 11,552.0 | 2,979.5 | 3.88× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 13,861.0 | 3,572.0 | 3.88× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 11,369.0 | 2,929.5 | 3.88× faster |
| expand dims | 3 elements | 1,252.4 | 322.6 | 3.88× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 12,592.5 | 3,238.5 | 3.89× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,231.0 | 316.5 | 3.89× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 12,189.0 | 3,132.5 | 3.89× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,767.5 | 1,482.0 | 3.89× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,021.5 | 1,032.5 | 3.89× faster |
| round | 1,024 elements | 1,254.3 | 321.7 | 3.90× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,747.5 | 1,473.0 | 3.90× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 889.8 | 227.7 | 3.91× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,233.0 | 571.0 | 3.91× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,300.0 | 588.0 | 3.91× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 9,803.8 | 2,505.8 | 3.91× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 904.9 | 231.0 | 3.92× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 14,093.0 | 3,596.5 | 3.92× faster |
| expand dims | 1,024 elements | 1,266.3 | 322.9 | 3.92× faster |
| outer | 1,024 elements | 12,110.0 | 3,087.0 | 3.92× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 13,704.0 | 3,493.0 | 3.92× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,633.0 | 1,434.5 | 3.93× faster |
| unique: return index | 512 elements | 14,570.2 | 3,702.6 | 3.94× faster |
| Output reuse: logical not | 512 × 3, float64 | 1,494.4 | 379.7 | 3.94× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 5,587.5 | 1,418.5 | 3.94× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 11,405.0 | 2,895.0 | 3.94× faster |
| 2D vector addition | indexed row, tuple as left operand | 896.7 | 227.5 | 3.94× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,411.5 | 358.0 | 3.94× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 5,132.0 | 1,299.5 | 3.95× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,618.0 | 1,413.5 | 3.97× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,429.5 | 358.5 | 3.99× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,991.5 | 1,250.5 | 3.99× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 915.7 | 229.4 | 3.99× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,890.5 | 1,475.5 | 3.99× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 3,887.9 | 973.8 | 3.99× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 12,536.5 | 3,136.5 | 4.00× faster |
| full like | 3 elements | 854.7 | 213.8 | 4.00× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,193.5 | 548.5 | 4.00× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 4,013.0 | 1,003.0 | 4.00× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,305.0 | 575.5 | 4.01× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,978.0 | 993.0 | 4.01× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,316.5 | 577.0 | 4.01× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 11,339.5 | 2,824.0 | 4.02× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 5,366.0 | 1,336.0 | 4.02× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,452.5 | 361.5 | 4.02× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 2,374.5 | 590.9 | 4.02× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 14,076.0 | 3,499.5 | 4.02× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 5,625.5 | 1,398.5 | 4.02× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,440.0 | 606.5 | 4.02× faster |
| 3D vector addition | indexed row, tuple as left operand | 928.8 | 230.8 | 4.02× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 11,245.5 | 2,793.5 | 4.03× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,062.0 | 1,254.0 | 4.04× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,196.5 | 543.5 | 4.04× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 7,576.5 | 1,873.5 | 4.04× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,346.5 | 579.5 | 4.05× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 871.0 | 215.0 | 4.05× faster |
| 2D vector addition | indexed row, tuple as right operand | 871.6 | 215.1 | 4.05× faster |
| Array protocol: iter | 3 int64 elements | 570.7 | 140.6 | 4.06× faster |
| Arguments: full like shape | 8 × 3, float64 | 1,172.8 | 288.8 | 4.06× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 847.3 | 208.6 | 4.06× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,447.0 | 601.0 | 4.07× faster |
| bincount | 1,024 elements | 1,277.1 | 313.5 | 4.07× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 1,155.1 | 283.4 | 4.08× faster |
| identity | 2 × 2 | 1,468.9 | 359.2 | 4.09× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 2,264.5 | 553.5 | 4.09× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,524.0 | 615.5 | 4.10× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,706.5 | 1,390.5 | 4.10× faster |
| Output reuse: std | 512 × 3, float64 | 29,567.9 | 7,193.6 | 4.11× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 871.0 | 211.6 | 4.12× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,459.5 | 597.5 | 4.12× faster |
| ones | 1,024 elements | 1,067.1 | 259.2 | 4.12× faster |
| amin | 1,024 elements | 1,459.0 | 353.4 | 4.13× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,633.0 | 1,605.5 | 4.13× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 11,346.0 | 2,745.0 | 4.13× faster |
| Arguments: ones like shape | 8 × 3, float64 | 1,173.1 | 283.7 | 4.14× faster |
| in-place bitwise and | 1,024 elements | 1,160.5 | 280.5 | 4.14× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 4,216.5 | 1,019.0 | 4.14× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 19,733.0 | 4,758.5 | 4.15× faster |
| tan | 1,024 elements | 8,111.6 | 1,953.9 | 4.15× faster |
| Output reuse: sum | 512 × 3, float64 | 8,901.6 | 2,142.8 | 4.15× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,436.5 | 345.5 | 4.16× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,501.0 | 601.5 | 4.16× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,511.5 | 604.0 | 4.16× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,192.0 | 1,246.5 | 4.17× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,104.0 | 265.0 | 4.17× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,508.0 | 602.0 | 4.17× faster |
| amax | 1,024 elements | 1,449.0 | 347.7 | 4.17× faster |
| broadcast shapes | 3 elements | 1,142.3 | 274.0 | 4.17× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,417.0 | 579.0 | 4.17× faster |
| clip | 1,024 elements | 2,336.5 | 559.3 | 4.18× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 7,389.0 | 1,768.0 | 4.18× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 904.9 | 216.3 | 4.18× faster |
| broadcast shapes | 1,024 elements | 1,147.4 | 274.2 | 4.18× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,484.0 | 593.5 | 4.19× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,519.5 | 363.0 | 4.19× faster |
| 3D vector addition | indexed row, tuple as right operand | 907.0 | 216.6 | 4.19× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,744.5 | 1,610.0 | 4.19× faster |
| identity | 32 × 32 | 1,895.9 | 451.8 | 4.20× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 896.0 | 213.3 | 4.20× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,304.5 | 310.5 | 4.20× faster |
| Arguments: var correction | 512 × 3, float64 | 28,841.5 | 6,854.5 | 4.21× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 1,103.5 | 262.0 | 4.21× faster |
| fabs | 1,024 elements | 1,761.6 | 418.2 | 4.21× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 13,525.5 | 3,209.0 | 4.21× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,349.0 | 320.0 | 4.22× faster |
| Arguments: var dtype | 512 × 3, float64 | 28,824.7 | 6,833.2 | 4.22× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,214.5 | 524.5 | 4.22× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,554.5 | 604.0 | 4.23× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,386.0 | 563.5 | 4.23× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,614.0 | 617.0 | 4.24× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,366.5 | 558.5 | 4.24× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 4,329.5 | 1,021.0 | 4.24× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,331.0 | 549.5 | 4.24× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,112.5 | 262.0 | 4.25× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,378.0 | 560.0 | 4.25× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,394.5 | 563.0 | 4.25× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,216.5 | 521.0 | 4.25× faster |
| Output reuse: var | 512 × 3, float64 | 28,703.1 | 6,742.6 | 4.26× faster |
| positive | 1,024 elements | 844.0 | 198.0 | 4.26× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 897.1 | 210.2 | 4.27× faster |
| Arguments: var ddof | 512 × 3, float64 | 29,335.4 | 6,863.6 | 4.27× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,516.0 | 354.5 | 4.28× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,441.5 | 337.0 | 4.28× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 4,193.0 | 980.0 | 4.28× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,506.5 | 585.5 | 4.28× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,465.5 | 575.5 | 4.28× faster |
| broadcast to | 1,024 elements | 2,094.9 | 488.7 | 4.29× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 13,754.5 | 3,202.5 | 4.29× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,789.0 | 881.5 | 4.30× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,275.0 | 528.0 | 4.31× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,398.5 | 556.0 | 4.31× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,549.5 | 591.0 | 4.31× faster |
| Arguments: std correction | 512 × 3, float64 | 29,379.7 | 6,809.0 | 4.31× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,444.0 | 334.0 | 4.32× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 13,535.0 | 3,128.0 | 4.33× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,350.5 | 542.0 | 4.34× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,432.0 | 560.5 | 4.34× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,374.0 | 547.0 | 4.34× faster |
| full | 3 elements | 728.4 | 167.8 | 4.34× faster |
| Arguments: std dtype | 512 × 3, float64 | 29,848.6 | 6,870.7 | 4.34× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,115.0 | 1,176.5 | 4.35× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,140.0 | 492.0 | 4.35× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,122.0 | 486.5 | 4.36× faster |
| Array method: any | 1,024 elements | 1,436.6 | 329.2 | 4.36× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 775.5 | 177.5 | 4.37× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,516.0 | 346.5 | 4.38× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 3,070.7 | 701.4 | 4.38× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,445.5 | 330.0 | 4.38× faster |
| Arguments: std ddof | 512 × 3, float64 | 29,971.1 | 6,840.0 | 4.38× faster |
| matmul | 3 elements | 737.6 | 168.2 | 4.39× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,799.5 | 865.5 | 4.39× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,435.5 | 554.5 | 4.39× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 883.0 | 201.0 | 4.39× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,316.5 | 527.0 | 4.40× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,734.2 | 394.4 | 4.40× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,395.5 | 544.0 | 4.40× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,682.5 | 835.5 | 4.41× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,485.5 | 563.5 | 4.41× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 13,652.0 | 3,095.0 | 4.41× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 2,303.0 | 521.5 | 4.42× faster |
| meshgrid | two 32-element vectors | 11,738.9 | 2,652.7 | 4.43× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 2,518.0 | 568.5 | 4.43× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,238.5 | 505.0 | 4.43× faster |
| repeat | 3 elements | 862.4 | 193.9 | 4.45× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 1,132.0 | 254.5 | 4.45× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 2,828.5 | 635.2 | 4.45× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 6,766.5 | 1,519.0 | 4.45× faster |
| Output reuse: right shift | 8 × 3, int64 | 761.5 | 170.7 | 4.46× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,509.5 | 562.5 | 4.46× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,808.5 | 852.5 | 4.47× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,465.5 | 327.5 | 4.47× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,214.0 | 494.0 | 4.48× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,728.0 | 1,277.5 | 4.48× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 913.0 | 203.5 | 4.49× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,855.7 | 413.4 | 4.49× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,865.0 | 1,306.5 | 4.49× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 743.5 | 165.6 | 4.49× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,312.5 | 515.0 | 4.49× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 13,209.7 | 2,939.6 | 4.49× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 1,096.0 | 243.0 | 4.51× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,853.0 | 410.6 | 4.51× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,543.0 | 563.0 | 4.52× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 742.2 | 164.0 | 4.53× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 2,239.5 | 494.5 | 4.53× faster |
| determinant | 32 × 32 | 9,605.5 | 2,120.9 | 4.53× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,567.0 | 566.5 | 4.53× faster |
| ravel multi index | 1,024 elements | 5,745.1 | 1,266.3 | 4.54× faster |
| vecdot | 3 elements | 700.2 | 154.2 | 4.54× faster |
| Output reuse: remainder | 512 × 3, float64 | 12,147.7 | 2,673.3 | 4.54× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 898.0 | 197.5 | 4.55× faster |
| linalg.det | 32 × 32 | 9,666.4 | 2,124.1 | 4.55× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 891.0 | 195.5 | 4.56× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,723.5 | 597.0 | 4.56× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,366.5 | 299.5 | 4.56× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,523.0 | 552.5 | 4.57× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 745.8 | 163.3 | 4.57× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,580.5 | 565.0 | 4.57× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,530.5 | 554.0 | 4.57× faster |
| broadcast to | 3 elements | 2,098.6 | 458.9 | 4.57× faster |
| interp | 1,024 elements | 7,344.9 | 1,605.6 | 4.57× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 2,891.7 | 632.0 | 4.58× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 5,450.0 | 1,191.0 | 4.58× faster |
| ones like | 1,024 elements | 1,358.0 | 296.7 | 4.58× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,724.5 | 1,032.0 | 4.58× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,427.0 | 530.0 | 4.58× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,248.0 | 272.0 | 4.59× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,345.5 | 511.0 | 4.59× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,743.0 | 596.5 | 4.60× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 5,661.5 | 1,231.0 | 4.60× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,473.5 | 537.5 | 4.60× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,166.5 | 470.5 | 4.60× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 3,537.6 | 768.2 | 4.61× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,495.0 | 541.0 | 4.61× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 3,440.3 | 745.1 | 4.62× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,442.0 | 528.0 | 4.62× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 2,516.0 | 544.0 | 4.62× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,582.0 | 557.5 | 4.63× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,125.5 | 243.0 | 4.63× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,594.5 | 991.5 | 4.63× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,335.0 | 503.5 | 4.64× faster |
| where | 3 elements | 790.2 | 170.3 | 4.64× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 27,076.5 | 5,834.5 | 4.64× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,429.5 | 523.5 | 4.64× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 4,377.0 | 943.0 | 4.64× faster |
| integer power | 1,024 elements, int64 | 2,383.0 | 513.4 | 4.64× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,332.5 | 502.0 | 4.65× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,360.5 | 508.0 | 4.65× faster |
| in-place bitwise or | 1,024 elements | 1,164.5 | 250.5 | 4.65× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,309.0 | 281.5 | 4.65× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,492.5 | 536.0 | 4.65× faster |
| Output reuse: left shift | 8 × 3, int64 | 765.5 | 164.6 | 4.65× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,256.0 | 270.0 | 4.65× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 27,367.5 | 5,872.0 | 4.66× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,511.0 | 538.5 | 4.66× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 5,557.5 | 1,189.0 | 4.67× faster |
| integer pow | 1,024 elements, int64 | 2,391.5 | 511.4 | 4.68× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,388.0 | 510.0 | 4.68× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 5,603.5 | 1,196.0 | 4.69× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,616.5 | 558.0 | 4.69× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 941.8 | 200.7 | 4.69× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 5,407.0 | 1,152.0 | 4.69× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,470.5 | 525.5 | 4.70× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,136.5 | 241.5 | 4.71× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,332.5 | 495.5 | 4.71× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 5,948.0 | 1,263.0 | 4.71× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 2,264.0 | 480.5 | 4.71× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,357.0 | 500.0 | 4.71× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 972.0 | 206.0 | 4.72× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,471.5 | 523.5 | 4.72× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 26,098.5 | 5,527.0 | 4.72× faster |
| interp.unordered | 1,024 elements | 61,480.5 | 13,016.4 | 4.72× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 25,884.0 | 5,475.5 | 4.73× faster |
| in-place bitwise xor | 1,024 elements | 1,320.0 | 279.0 | 4.73× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 4,218.5 | 890.5 | 4.74× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,120.5 | 236.5 | 4.74× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 681.1 | 143.4 | 4.75× faster |
| 2D vector addition | existing row, tuple as left operand | 692.7 | 145.8 | 4.75× faster |
| integer operator.power | 1,024 elements, int64 | 2,431.3 | 511.4 | 4.75× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,486.0 | 522.5 | 4.76× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,128.5 | 237.0 | 4.76× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,478.5 | 520.5 | 4.76× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 5,589.0 | 1,173.5 | 4.76× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 979.0 | 205.5 | 4.76× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,509.0 | 526.5 | 4.77× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 5,701.0 | 1,195.5 | 4.77× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 1,106.5 | 232.0 | 4.77× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,108.0 | 231.5 | 4.79× faster |
| Output reuse: stack | 512 × 3, float64 | 6,934.5 | 1,448.4 | 4.79× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,336.5 | 487.5 | 4.79× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,448.0 | 510.5 | 4.80× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 695.4 | 144.9 | 4.80× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 5,470.0 | 1,138.0 | 4.81× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,636.5 | 548.0 | 4.81× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,135.5 | 236.0 | 4.81× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,373.0 | 492.0 | 4.82× faster |
| 2D vector addition | existing row, tuple as right operand | 695.6 | 144.2 | 4.82× faster |
| count nonzero | 1,024 elements | 785.9 | 162.7 | 4.83× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,148.0 | 237.5 | 4.83× faster |
| Arguments: prod dtype | 512 × 3, float64 | 9,466.0 | 1,957.7 | 4.84× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,439.5 | 504.5 | 4.84× faster |
| Output reuse: argmin | 512 × 3, float64 | 4,017.4 | 830.5 | 4.84× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 3,587.0 | 741.4 | 4.84× faster |
| 2D vector subtraction | existing row, tuple as left operand | 694.6 | 143.5 | 4.84× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,671.0 | 551.5 | 4.84× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,473.0 | 510.0 | 4.85× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 5,340.5 | 1,100.5 | 4.85× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 697.7 | 143.7 | 4.86× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,530.0 | 520.5 | 4.86× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,386.0 | 285.0 | 4.86× faster |
| prod | 1,024 elements | 2,390.5 | 490.3 | 4.88× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 9,758.7 | 1,996.1 | 4.89× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 5,150.0 | 1,051.0 | 4.90× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,458.0 | 501.5 | 4.90× faster |
| 2D vector subtraction | existing row, tuple as right operand | 691.1 | 141.0 | 4.90× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,673.0 | 544.0 | 4.91× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 712.2 | 144.7 | 4.92× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,626.0 | 533.0 | 4.93× faster |
| Output reuse: logical xor | 512 × 3, float64 | 2,059.0 | 417.6 | 4.93× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,614.0 | 530.0 | 4.93× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 5,721.5 | 1,158.0 | 4.94× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 5,595.0 | 1,131.5 | 4.94× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 685.0 | 138.1 | 4.96× faster |
| 3D vector addition | existing row, tuple as left operand | 730.7 | 147.3 | 4.96× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,403.5 | 282.5 | 4.97× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,490.5 | 500.5 | 4.98× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,214.5 | 244.0 | 4.98× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 728.8 | 145.8 | 5.00× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 5,604.5 | 1,120.0 | 5.00× faster |
| 3D vector addition | existing row, tuple as right operand | 728.5 | 145.4 | 5.01× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,836.6 | 566.0 | 5.01× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 2,267.5 | 451.5 | 5.02× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 25,523.4 | 5,074.9 | 5.03× faster |
| Arguments: diff order axis | 8 × 3, float64 | 3,948.8 | 784.5 | 5.03× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,387.0 | 474.0 | 5.04× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,708.0 | 537.5 | 5.04× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,709.5 | 537.0 | 5.05× faster |
| outer | 3 elements | 1,729.9 | 342.7 | 5.05× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 2,478.5 | 491.0 | 5.05× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 729.5 | 144.5 | 5.05× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,568.0 | 508.0 | 5.06× faster |
| 3D vector subtraction | existing row, tuple as left operand | 730.4 | 144.4 | 5.06× faster |
| Arguments: array split axis | 8 × 3, float64 | 5,251.0 | 1,037.2 | 5.06× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,703.5 | 534.0 | 5.06× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 18,455.8 | 3,639.3 | 5.07× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,241.0 | 244.5 | 5.08× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 5,819.5 | 1,146.0 | 5.08× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 3,609.3 | 709.1 | 5.09× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 5,960.0 | 1,168.0 | 5.10× faster |
| array | 1,024 elements | 29,995.6 | 5,865.3 | 5.11× faster |
| nonzero | 1,024 elements | 2,930.6 | 572.8 | 5.12× faster |
| 3D vector subtraction | existing row, tuple as right operand | 728.1 | 142.2 | 5.12× faster |
| flatnonzero | 1,024 elements | 3,418.1 | 667.1 | 5.12× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,627.0 | 512.5 | 5.13× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,669.0 | 520.5 | 5.13× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 715.0 | 139.4 | 5.13× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,420.0 | 471.5 | 5.13× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 5,578.0 | 1,084.5 | 5.14× faster |
| array split | 1,024 elements | 5,805.3 | 1,127.5 | 5.15× faster |
| zeros like: dtype=bool | 8 elements | 1,061.7 | 206.2 | 5.15× faster |
| Array method: mean | 1,024 elements | 2,286.1 | 443.5 | 5.15× faster |
| split | 1,024 elements | 6,290.8 | 1,220.1 | 5.16× faster |
| Arguments: index memoryview | 512 × 3, float64 | 7,301.2 | 1,415.3 | 5.16× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 5,124.0 | 991.5 | 5.17× faster |
| integer operator.matmul | 3 elements, int64 | 736.2 | 142.4 | 5.17× faster |
| Output reuse: mean | 512 × 3, float64 | 11,317.8 | 2,187.3 | 5.17× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,559.0 | 494.5 | 5.17× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,015.0 | 1,161.5 | 5.18× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,343.5 | 452.5 | 5.18× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,500.0 | 482.0 | 5.19× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,940.0 | 1,144.0 | 5.19× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,924.5 | 1,140.0 | 5.20× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 4,760.0 | 915.0 | 5.20× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,567.5 | 492.5 | 5.21× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 6,489.5 | 1,244.5 | 5.21× faster |
| sinh | 1,024 elements | 13,921.5 | 2,669.2 | 5.22× faster |
| Output reuse: cumprod | 512 × 3, float64 | 8,923.1 | 1,710.1 | 5.22× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,586.0 | 494.5 | 5.23× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,565.0 | 490.0 | 5.23× faster |
| searchsorted | 3 elements | 881.2 | 168.2 | 5.24× faster |
| Output reuse: argmax | 512 × 3, float64 | 4,928.9 | 938.6 | 5.25× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,589.5 | 493.0 | 5.25× faster |
| Array method: sum | 3 elements | 538.9 | 102.5 | 5.26× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 5,570.5 | 1,050.5 | 5.30× faster |
| arctan2 | 1,024 elements | 16,638.8 | 3,135.5 | 5.31× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,575.5 | 485.0 | 5.31× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 41,227.5 | 7,754.0 | 5.32× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,800.5 | 901.0 | 5.33× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,280.5 | 427.5 | 5.33× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,649.5 | 871.5 | 5.34× faster |
| Arguments: array split axis | 512 × 3, float64 | 5,531.3 | 1,035.9 | 5.34× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 6,472.5 | 1,210.0 | 5.35× faster |
| Arguments: prod dtype | 8 × 3, float64 | 2,285.3 | 426.4 | 5.36× faster |
| Array protocol: repr | 1,024 int64 elements | 29,425.3 | 5,490.1 | 5.36× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,370.0 | 442.0 | 5.36× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,564.0 | 477.0 | 5.38× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,382.0 | 442.5 | 5.38× faster |
| array split | 3 elements | 5,023.2 | 931.2 | 5.39× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,581.5 | 478.5 | 5.39× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,466.5 | 457.0 | 5.40× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,570.0 | 476.0 | 5.40× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,339.0 | 432.0 | 5.41× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 5,954.5 | 1,097.0 | 5.43× faster |
| meshgrid | two 3-element vectors | 10,500.9 | 1,933.9 | 5.43× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,569.0 | 473.0 | 5.43× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,694.0 | 864.0 | 5.43× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,255.0 | 414.5 | 5.44× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,512.5 | 460.5 | 5.46× faster |
| split | 3 elements | 5,593.5 | 1,024.6 | 5.46× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,283.0 | 417.5 | 5.47× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,335.5 | 426.5 | 5.48× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,350.5 | 428.0 | 5.49× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,323.0 | 422.5 | 5.50× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,055.0 | 918.5 | 5.50× faster |
| zeros like: dtype=bool | 512 elements | 1,097.1 | 199.0 | 5.51× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,444.5 | 443.0 | 5.52× faster |
| Output reuse: fabs | 512 × 3, float64 | 2,400.5 | 434.7 | 5.52× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,814.0 | 871.0 | 5.53× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,696.0 | 487.5 | 5.53× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,393.5 | 431.0 | 5.55× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,539.5 | 457.0 | 5.56× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,534.0 | 456.0 | 5.56× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 4,776.0 | 858.5 | 5.56× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,118.0 | 918.5 | 5.57× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,525.5 | 453.0 | 5.58× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,414.0 | 432.5 | 5.58× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 4,064.2 | 725.9 | 5.60× faster |
| zeros like: dtype=float | 8 elements | 1,072.7 | 191.1 | 5.61× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,374.5 | 423.0 | 5.61× faster |
| sum function: out | 8 × 4 × 3, float64 | 2,778.7 | 494.8 | 5.62× faster |
| around | 3 elements | 977.3 | 173.8 | 5.62× faster |
| argsort | 3 elements, non-monotonic | 1,146.7 | 203.8 | 5.63× faster |
| zeros like: dtype=int | 8 elements | 1,060.0 | 187.7 | 5.65× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,628.5 | 465.0 | 5.65× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 5,723.0 | 1,012.3 | 5.65× faster |
| Array method: all | 3 elements | 998.7 | 176.4 | 5.66× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 40,736.0 | 7,182.0 | 5.67× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,558.0 | 448.0 | 5.71× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 1,319.5 | 230.8 | 5.72× faster |
| Arguments: interp period | 8 elements | 9,359.4 | 1,628.4 | 5.75× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,442.0 | 423.5 | 5.77× faster |
| linspace: array endpoints, axis=1 | 512 samples | 22,404.8 | 3,880.5 | 5.77× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 68,067.1 | 11,740.5 | 5.80× faster |
| interp.periodic | 3 elements | 8,792.7 | 1,506.7 | 5.84× faster |
| zeros like: dtype=int | 512 elements | 1,263.7 | 215.9 | 5.85× faster |
| zeros like: dtype=float | 512 elements | 1,272.6 | 217.3 | 5.86× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 4,909.0 | 835.0 | 5.88× faster |
| Output reuse: sinh | 512 × 3, float64 | 21,065.9 | 3,572.7 | 5.90× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,336.0 | 395.0 | 5.91× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 4,941.0 | 834.0 | 5.92× faster |
| in-place bitwise or | 3 elements | 842.5 | 142.0 | 5.93× faster |
| isclose | 1,024 elements | 16,714.1 | 2,814.8 | 5.94× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 6,520.5 | 1,093.5 | 5.96× faster |
| inner | 3 elements | 697.7 | 117.0 | 5.96× faster |
| Output reuse: take | 512 × 3, float64 | 3,509.2 | 586.5 | 5.98× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 68,477.8 | 11,434.4 | 5.99× faster |
| argmin | 3 elements | 904.8 | 150.7 | 6.00× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 4,872.0 | 806.0 | 6.04× faster |
| argmax | 3 elements | 914.6 | 150.7 | 6.07× faster |
| Output reuse: cumsum | 512 × 3, float64 | 8,746.6 | 1,431.3 | 6.11× faster |
| hstack | 3 elements | 1,192.9 | 194.8 | 6.12× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 3,362.3 | 546.9 | 6.15× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 8,387.0 | 1,359.0 | 6.17× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 8,770.0 | 1,420.0 | 6.18× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 6,516.0 | 1,052.0 | 6.19× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 61,611.2 | 9,934.0 | 6.20× faster |
| in-place bitwise and | 3 elements | 885.5 | 142.5 | 6.21× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 8,813.5 | 1,414.5 | 6.23× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 8,456.0 | 1,352.0 | 6.25× faster |
| in-place left shift | 3 elements | 898.0 | 143.5 | 6.26× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 2,680.2 | 427.6 | 6.27× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 8,364.0 | 1,332.5 | 6.28× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,045.0 | 803.0 | 6.28× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 2,674.4 | 425.3 | 6.29× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 8,581.0 | 1,364.0 | 6.29× faster |
| 2D vector cross product | pre-existing rows | 451.6 | 71.5 | 6.32× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 2,978.3 | 470.6 | 6.33× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 8,362.5 | 1,320.0 | 6.34× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 2,461.0 | 387.5 | 6.35× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 6,983.0 | 1,099.5 | 6.35× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 8,626.5 | 1,355.5 | 6.36× faster |
| in-place bitwise xor | 3 elements | 918.0 | 144.0 | 6.38× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 2,295.0 | 359.5 | 6.38× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 3,805.0 | 594.5 | 6.40× faster |
| ones like | 3 elements | 1,047.2 | 163.4 | 6.41× faster |
| Array method: mean | 3 elements | 1,966.3 | 306.3 | 6.42× faster |
| operator.matmul | 3 elements | 817.0 | 126.9 | 6.44× faster |
| std | 1,024 elements | 10,636.0 | 1,649.0 | 6.45× faster |
| Output reuse: nansum | 512 × 3, float64 | 12,869.5 | 1,983.7 | 6.49× faster |
| sum | 1,024 elements | 1,544.9 | 237.1 | 6.52× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 62,704.9 | 9,622.4 | 6.52× faster |
| in-place right shift | 3 elements | 939.0 | 144.0 | 6.52× faster |
| Arguments: clip aliases | 8 × 3, float64 | 2,280.8 | 349.5 | 6.53× faster |
| tile | 1,024 elements | 2,913.4 | 446.0 | 6.53× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 7,048.0 | 1,072.0 | 6.57× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,753.8 | 266.2 | 6.59× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 10,034.2 | 1,521.7 | 6.59× faster |
| Output reuse: vecdot | 512 × 3, float64 | 4,834.2 | 730.7 | 6.62× faster |
| Arguments: unique options | 512 elements | 30,589.1 | 4,609.8 | 6.64× faster |
| allclose | 1,024 elements | 18,893.0 | 2,846.4 | 6.64× faster |
| ptp | 3 elements | 1,990.7 | 299.9 | 6.64× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 6,492.4 | 975.2 | 6.66× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 3,874.0 | 581.5 | 6.66× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 4,264.3 | 636.6 | 6.70× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,371.0 | 353.0 | 6.72× faster |
| round | 3 elements | 888.7 | 132.3 | 6.72× faster |
| Output reuse: all | 512 × 3, float64 | 8,393.6 | 1,240.0 | 6.77× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 3,844.0 | 567.5 | 6.77× faster |
| Output reuse: ptp | 512 × 3, float64 | 36,847.9 | 5,406.8 | 6.82× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,349.5 | 344.5 | 6.82× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 5,191.4 | 758.3 | 6.85× faster |
| unique: return index, return counts, return inverse | 512 elements | 31,175.2 | 4,551.9 | 6.85× faster |
| zeros like | 1,024 elements | 1,225.2 | 178.2 | 6.88× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,351.5 | 341.5 | 6.89× faster |
| Arguments: sort descending | 8 × 3, float64 | 2,733.3 | 396.7 | 6.89× faster |
| Output reuse: sum | 8 × 3, float64 | 1,884.9 | 268.9 | 7.01× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,480.0 | 353.0 | 7.03× faster |
| Output reuse: nanmin | 512 × 3, float64 | 19,816.8 | 2,814.8 | 7.04× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,542.5 | 359.5 | 7.07× faster |
| nansum | 1,024 elements, finite/NaN | 7,106.5 | 1,002.3 | 7.09× faster |
| linspace | 1,024 elements | 5,346.8 | 750.7 | 7.12× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,877.0 | 401.5 | 7.17× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 4,441.4 | 619.3 | 7.17× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 11,588.5 | 1,615.0 | 7.18× faster |
| isneginf | 3 elements | 1,273.7 | 177.1 | 7.19× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 17,686.0 | 2,455.5 | 7.20× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 2,483.5 | 340.5 | 7.29× faster |
| ones | 3 elements | 796.4 | 108.9 | 7.31× faster |
| Output reuse: nanmax | 512 × 3, float64 | 19,802.4 | 2,699.6 | 7.34× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,803.8 | 245.5 | 7.35× faster |
| random.uniform | 3 elements | 1,637.0 | 222.3 | 7.36× faster |
| cumsum | 3 elements | 1,352.4 | 183.3 | 7.38× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,457.2 | 197.5 | 7.38× faster |
| Output reuse: take | 8 × 3, float64 | 1,508.2 | 203.3 | 7.42× faster |
| indices | 2 × 2 | 2,343.2 | 314.8 | 7.44× faster |
| Output reuse: prod | 8 × 3, float64 | 1,813.2 | 242.7 | 7.47× faster |
| mean method: out | 8 × 4 × 3, float64 | 4,482.1 | 597.8 | 7.50× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,387.5 | 318.0 | 7.51× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 4,372.7 | 580.6 | 7.53× faster |
| Output reuse: logical and | 512 × 3, float64 | 3,566.1 | 473.5 | 7.53× faster |
| Output reuse: logical and | 8 × 3, float64 | 1,662.3 | 219.7 | 7.57× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,297.0 | 303.0 | 7.58× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 3,024.0 | 398.5 | 7.59× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,455.5 | 323.0 | 7.60× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,597.5 | 341.0 | 7.62× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 4,733.9 | 619.0 | 7.65× faster |
| clip | 3 elements | 1,728.7 | 224.8 | 7.69× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,962.5 | 385.0 | 7.69× faster |
| Output reuse: any | 512 × 3, float64 | 7,583.4 | 983.0 | 7.71× faster |
| diagflat | 32 elements | 4,125.7 | 534.2 | 7.72× faster |
| 2D vector dot product | pre-existing rows | 540.3 | 69.9 | 7.73× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 21,723.0 | 2,797.0 | 7.77× faster |
| 3D vector dot product | pre-existing rows | 544.5 | 70.0 | 7.78× faster |
| dot | 3 elements | 544.1 | 69.8 | 7.80× faster |
| Output reuse: logical xor | 8 × 3, float64 | 1,677.2 | 213.6 | 7.85× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,299.0 | 292.5 | 7.86× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,647.5 | 336.0 | 7.88× faster |
| Output reuse: amax | 8 × 3, float64 | 2,094.7 | 264.3 | 7.93× faster |
| unique: return index | 8 elements | 4,535.6 | 569.5 | 7.96× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,285.0 | 285.5 | 8.00× faster |
| Output reuse: amin | 512 × 3, float64 | 18,908.3 | 2,354.9 | 8.03× faster |
| Output reuse: all | 8 × 3, float64 | 1,949.8 | 242.1 | 8.05× faster |
| diagflat | 3 elements | 3,556.9 | 440.6 | 8.07× faster |
| Output reuse: amin | 8 × 3, float64 | 2,166.7 | 265.5 | 8.16× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,496.5 | 305.5 | 8.17× faster |
| zeros like | 3 elements | 955.2 | 115.8 | 8.25× faster |
| any | 3 elements | 1,756.3 | 212.5 | 8.26× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 8,587.1 | 1,034.8 | 8.30× faster |
| linspace: dtype=int64 | 8 samples | 5,644.0 | 679.1 | 8.31× faster |
| Output reuse: isneginf | 8 × 3, float64 | 1,245.2 | 149.8 | 8.31× faster |
| sort | 1,024 elements, non-monotonic, repeated | 20,238.3 | 2,423.2 | 8.35× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,541.0 | 304.0 | 8.36× faster |
| Output reuse: amax | 512 × 3, float64 | 18,831.4 | 2,250.4 | 8.37× faster |
| Arguments: index memoryview | 8 × 3, float64 | 1,536.1 | 183.4 | 8.38× faster |
| Output reuse: any | 8 × 3, float64 | 1,974.5 | 234.6 | 8.42× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,444.8 | 171.5 | 8.42× faster |
| mean | 1,024 elements | 2,606.7 | 308.7 | 8.44× faster |
| Output reuse: logical or | 8 × 3, float64 | 1,684.7 | 199.4 | 8.45× faster |
| prod | 3 elements | 1,283.2 | 151.1 | 8.49× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 4,967.3 | 566.1 | 8.77× faster |
| linalg.det | 3 × 3 | 2,343.3 | 264.7 | 8.85× faster |
| linspace: dtype=float64 | 8 samples | 4,741.8 | 531.7 | 8.92× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 19,592.2 | 2,171.3 | 9.02× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 19,664.6 | 2,177.4 | 9.03× faster |
| determinant | 3 × 3 | 2,380.1 | 263.4 | 9.04× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 20,134.3 | 2,226.0 | 9.05× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 4,887.4 | 538.2 | 9.08× faster |
| mean function: out | 8 × 4 × 3, float64 | 4,997.2 | 541.7 | 9.23× faster |
| 2D vector squared length | pre-existing rows | 603.4 | 65.1 | 9.27× faster |
| isposinf | 3 elements | 1,588.2 | 171.2 | 9.28× faster |
| cumprod | 3 elements | 1,271.1 | 136.9 | 9.28× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 15,263.0 | 1,641.0 | 9.30× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 14,949.0 | 1,601.5 | 9.33× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 15,695.5 | 1,681.0 | 9.34× faster |
| 3D vector squared length | pre-existing rows | 590.8 | 63.2 | 9.35× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 28,240.0 | 3,010.5 | 9.38× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 29,298.0 | 3,122.0 | 9.38× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 15,301.0 | 1,629.0 | 9.39× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 15,010.0 | 1,592.0 | 9.43× faster |
| squared length | 3 elements | 596.4 | 63.1 | 9.45× faster |
| linspace: dtype=bool | 8 samples | 5,320.9 | 554.4 | 9.60× faster |
| Output reuse: prod | 512 × 3, float64 | 8,601.1 | 883.4 | 9.74× faster |
| unique with inverse indices | 512 elements, int64, reversed | 31,874.5 | 3,247.5 | 9.82× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 5,901.4 | 595.2 | 9.91× faster |
| any | 1,024 elements | 2,107.6 | 211.9 | 9.95× faster |
| linspace: endpoint=False | 8 samples | 3,952.9 | 395.5 | 9.99× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 15,550.0 | 1,551.5 | 10.02× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 9,139.0 | 910.8 | 10.03× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,782.3 | 177.2 | 10.06× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,948.8 | 190.6 | 10.22× faster |
| linspace: retstep=True | 8 samples | 4,430.4 | 423.4 | 10.46× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,578.4 | 150.8 | 10.47× faster |
| vector norm: ord=3, axis=0 | 8 elements | 3,707.3 | 342.8 | 10.81× faster |
| Output reuse: nanmax | 8 × 3, float64 | 2,944.9 | 271.4 | 10.85× faster |
| Output reuse: nanmin | 8 × 3, float64 | 2,910.2 | 266.8 | 10.91× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 3,754.5 | 341.6 | 10.99× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 2,100.0 | 190.2 | 11.04× faster |
| amax | 3 elements | 1,208.2 | 109.3 | 11.05× faster |
| sum | 3 elements | 1,239.1 | 111.0 | 11.16× faster |
| amin | 3 elements | 1,226.8 | 109.1 | 11.24× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 12,594.0 | 1,110.5 | 11.34× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 12,847.0 | 1,127.5 | 11.39× faster |
| nansum | 3 elements, finite/NaN | 3,442.1 | 299.9 | 11.48× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 2,972.3 | 258.0 | 11.52× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 12,741.5 | 1,087.0 | 11.72× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 6,602.4 | 555.0 | 11.90× faster |
| mean | 3 elements | 2,197.6 | 181.9 | 12.08× faster |
| unique with inverse indices | 512 elements, float64, reversed | 28,909.5 | 2,342.5 | 12.34× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 13,841.0 | 1,114.5 | 12.42× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 12,682.5 | 1,020.5 | 12.43× faster |
| tile | 3 elements | 2,395.8 | 192.1 | 12.47× faster |
| roll | 1,024 elements | 6,181.6 | 489.9 | 12.62× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 13,855.5 | 1,095.5 | 12.65× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 13,491.0 | 1,045.0 | 12.91× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 60,533.4 | 4,672.2 | 12.96× faster |
| integer operator.remainder | 1,024 elements, int64 | 8,446.3 | 650.5 | 12.98× faster |
| integer mod | 1,024 elements, int64 | 8,487.8 | 652.6 | 13.01× faster |
| integer remainder | 1,024 elements, int64 | 8,477.6 | 651.2 | 13.02× faster |
| random.seed | seed value | 1,379.1 | 105.2 | 13.11× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 60,665.6 | 4,616.4 | 13.14× faster |
| distance | 3 elements | 1,523.3 | 115.7 | 13.17× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 13,794.5 | 1,047.0 | 13.18× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 61,583.2 | 4,638.4 | 13.28× faster |
| 3D vector length (norm) | pre-existing rows | 1,067.2 | 80.2 | 13.31× faster |
| 3D vector distance | pre-existing rows | 1,496.4 | 111.9 | 13.37× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 63,381.1 | 4,737.2 | 13.38× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 63,263.6 | 4,724.8 | 13.39× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 27,048.0 | 2,019.5 | 13.39× faster |
| linalg.norm | 3 elements | 1,076.5 | 80.3 | 13.41× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 16,133.7 | 1,202.3 | 13.42× faster |
| argwhere | 3 elements | 1,947.7 | 144.9 | 13.44× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 4,919.0 | 365.0 | 13.48× faster |
| unique: axis=0, return counts | 512 × 2 | 194,661.1 | 14,420.3 | 13.50× faster |
| squared distance | 3 elements | 987.9 | 73.0 | 13.53× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 63,569.5 | 4,669.9 | 13.61× faster |
| 2D vector distance | pre-existing rows | 1,514.0 | 111.0 | 13.64× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 63,839.6 | 4,672.0 | 13.66× faster |
| all | 3 elements | 1,658.0 | 121.2 | 13.68× faster |
| 2D vector length (norm) | pre-existing rows | 1,079.9 | 78.8 | 13.70× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 64,503.7 | 4,694.9 | 13.74× faster |
| 3D vector squared distance | pre-existing rows | 980.0 | 71.2 | 13.76× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 64,187.8 | 4,627.0 | 13.87× faster |
| 2D vector squared distance | pre-existing rows | 998.3 | 70.7 | 14.12× faster |
| Output reuse: logical or | 512 × 3, float64 | 2,899.3 | 203.3 | 14.26× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 271,131.5 | 18,895.3 | 14.35× faster |
| unique: axis=0, return index | 512 × 2 | 204,251.1 | 14,212.6 | 14.37× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 68,404.1 | 4,737.6 | 14.44× faster |
| unravel index | 1,024 elements | 15,495.2 | 1,068.4 | 14.50× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 28,648.0 | 1,971.0 | 14.53× faster |
| Output reuse: mean | 8 × 3, float64 | 3,996.5 | 272.6 | 14.66× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 69,241.1 | 4,701.7 | 14.73× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 28,681.5 | 1,943.0 | 14.76× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 12,560.0 | 850.0 | 14.78× faster |
| normalize | 3 elements | 1,737.5 | 117.4 | 14.80× faster |
| vector norm: ord=0, axis=0 | 8 elements | 2,449.4 | 165.1 | 14.84× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 4,834.0 | 325.0 | 14.87× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 12,129.0 | 807.5 | 15.02× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 12,309.5 | 812.0 | 15.16× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 227,279.4 | 14,932.0 | 15.22× faster |
| 3D vector normalization | pre-existing rows | 1,800.8 | 118.2 | 15.24× faster |
| random.randint | 3 elements | 4,231.5 | 273.7 | 15.46× faster |
| roll | 3 elements | 5,680.5 | 366.7 | 15.49× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 3,768.0 | 243.0 | 15.51× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 12,182.5 | 783.5 | 15.55× faster |
| 2D vector normalization | pre-existing rows | 1,833.6 | 116.5 | 15.74× faster |
| Output reuse: var | 8 × 3, float64 | 9,999.6 | 611.1 | 16.36× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 74,775.8 | 4,569.2 | 16.37× faster |
| linspace | 3 elements | 4,102.8 | 249.7 | 16.43× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 13,343.5 | 811.5 | 16.44× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 13,376.0 | 812.5 | 16.46× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 3,988.5 | 240.5 | 16.58× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 3,051.9 | 183.9 | 16.60× faster |
| unique | 1,024 elements | 10,041.9 | 595.2 | 16.87× faster |
| linspace: array endpoints, axis=1 | 8 samples | 14,200.0 | 820.8 | 17.30× faster |
| Output reuse: std | 8 × 3, float64 | 10,569.2 | 610.4 | 17.32× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 13,195.5 | 759.5 | 17.37× faster |
| mean method: out | 512 × 4 × 3, float64 | 61,662.0 | 3,533.1 | 17.45× faster |
| nanmin | 3 elements, finite/NaN | 2,415.2 | 137.4 | 17.58× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 4,251.0 | 241.0 | 17.64× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 61,778.8 | 3,496.9 | 17.67× faster |
| nanmax | 3 elements, finite/NaN | 2,430.2 | 136.6 | 17.79× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 61,887.2 | 3,458.4 | 17.89× faster |
| mean function: out | 512 × 4 × 3, float64 | 61,916.2 | 3,455.0 | 17.92× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 13,320.0 | 742.5 | 17.94× faster |
| unique: return counts | 8 elements | 8,959.8 | 495.4 | 18.09× faster |
| Output reuse: nansum | 8 × 3, float64 | 4,827.5 | 266.5 | 18.11× faster |
| Arguments: unique equal nan | 8 elements | 8,860.6 | 466.2 | 19.01× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 24,274.5 | 1,229.5 | 19.74× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 24,877.5 | 1,257.0 | 19.79× faster |
| sum function: out | 512 × 4 × 3, float64 | 58,483.0 | 2,836.4 | 20.62× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 11,182.0 | 540.5 | 20.69× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 11,028.5 | 533.0 | 20.69× faster |
| Arguments: var ddof | 8 × 3, float64 | 10,520.2 | 497.4 | 21.15× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 11,586.0 | 543.0 | 21.34× faster |
| Arguments: var correction | 8 × 3, float64 | 10,026.0 | 466.8 | 21.48× faster |
| unique: return index, return counts, return inverse | 8 elements | 18,343.1 | 819.2 | 22.39× faster |
| Array protocol: contains | 3 int64 elements | 1,494.5 | 66.7 | 22.41× faster |
| Arguments: std ddof | 8 × 3, float64 | 10,905.5 | 473.5 | 23.03× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 11,642.0 | 500.5 | 23.26× faster |
| Arguments: var dtype | 8 × 3, float64 | 10,127.7 | 432.0 | 23.44× faster |
| Arguments: unique options | 8 elements | 18,419.8 | 764.4 | 24.10× faster |
| Arguments: std correction | 8 × 3, float64 | 10,722.5 | 443.2 | 24.19× faster |
| unique with inverse indices | 8 elements, int64, reversed | 12,452.5 | 505.5 | 24.63× faster |
| Arguments: std dtype | 8 × 3, float64 | 10,748.8 | 434.4 | 24.74× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 12,589.0 | 492.0 | 25.59× faster |
| unique with inverse indices | 8 elements, float64, reversed | 13,718.0 | 517.0 | 26.53× faster |
| isclose | 3 elements | 13,602.7 | 509.9 | 26.68× faster |
| unique | 3 elements | 7,356.0 | 268.8 | 27.37× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 13,826.5 | 497.5 | 27.79× faster |
| sum method: out | 512 × 4 × 3, float64 | 57,365.7 | 1,996.7 | 28.73× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 57,806.7 | 1,982.2 | 29.16× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 58,739.2 | 1,923.7 | 30.53× faster |
| std | 3 elements | 9,062.0 | 290.0 | 31.25× faster |
| allclose | 3 elements | 15,486.7 | 355.6 | 43.55× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 41,325.2 | 901.4 | 45.85× faster |
| unique: axis=0, return index | 8 × 2 | 32,060.6 | 679.9 | 47.15× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 50,856.2 | 918.6 | 55.36× faster |
| unique: axis=0, return counts | 8 × 2 | 38,477.3 | 693.3 | 55.50× faster |
| 3D vector cross product | pre-existing rows | 14,514.0 | 124.8 | 116.30× faster |
| cross | 3 elements | 14,749.4 | 126.8 | 116.32× faster |
| Array protocol: repr | 3 int64 elements | 18,598.5 | 103.3 | 180.04× faster |
| coplanar | 4 points | 19,991.1 | 68.7 | 290.99× faster |
| coplanar | 1,024 points | 1,104,208.2 | 1,700.6 | 649.31× faster |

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
