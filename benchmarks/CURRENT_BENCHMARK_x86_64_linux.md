# nvarray full benchmark (x86_64, linux)

**2026-12-16 06:21 MST** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1990/1997**
Median nvarray vs NumPy: **3.07× faster** · Average nvarray vs NumPy: **5.08× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| asarray **NumPy wins** | 1,024 elements | 82.1 | 86.2 | 1.05× slower |
| asarray **NumPy wins** | 3 elements | 82.7 | 86.5 | 1.05× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 83.7 | 87.3 | 1.04× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 84.6 | 87.8 | 1.04× slower |
| divmod **NumPy wins** | 1,024 elements | 10,164.8 | 10,523.0 | 1.04× slower |
| Array protocol: len **NumPy wins** | 3 int64 elements | 47.0 | 47.2 | 1.00× slower |
| Array protocol: len **NumPy wins** | 1,024 int64 elements | 47.3 | 47.4 | 1.00× slower |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 63,624.6 | 63,326.6 | 1.00× faster |
| Array method: astype | 1,024 elements | 782.4 | 772.1 | 1.01× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 70,376.5 | 67,982.5 | 1.04× faster |
| Output reuse: power | 512 × 3, float64 | 25,135.4 | 24,098.0 | 1.04× faster |
| Arguments: astype dtype | 512 × 3, float64 | 1,059.5 | 1,015.4 | 1.04× faster |
| Array method: tobytes | 1,024 elements | 215.1 | 203.1 | 1.06× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 22,662.2 | 21,357.5 | 1.06× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 2,701.7 | 2,484.2 | 1.09× faster |
| Array method: tolist | 3 elements | 127.1 | 116.0 | 1.10× faster |
| Array method: tolist | 1,024 elements | 13,758.2 | 12,512.2 | 1.10× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 142.0 | 129.0 | 1.10× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 1,255.4 | 1,121.5 | 1.12× faster |
| Arguments: array copy | 512 × 3, float64 | 139.3 | 123.6 | 1.13× faster |
| Arguments: array copy | 8 × 3, float64 | 140.4 | 123.7 | 1.14× faster |
| floor divide | 1,024 elements | 9,029.0 | 7,925.7 | 1.14× faster |
| Arguments: asarray copy | 8 × 3, float64 | 136.8 | 119.8 | 1.14× faster |
| Array protocol: reversed | 3 int64 elements | 284.0 | 247.7 | 1.15× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 18,009.8 | 15,651.6 | 1.15× faster |
| Arguments: asarray copy | 512 × 3, float64 | 139.2 | 120.2 | 1.16× faster |
| Array method: reshape | 1,024 elements | 208.0 | 177.0 | 1.18× faster |
| trunc | 3 elements | 373.8 | 317.1 | 1.18× faster |
| Array method: tolist.rows | 3 × 3 float64 | 180.8 | 153.1 | 1.18× faster |
| Array method: transpose | 1,024 elements | 245.9 | 207.7 | 1.18× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 65,084.9 | 54,909.8 | 1.19× faster |
| isnan | 1,024 elements | 568.5 | 477.9 | 1.19× faster |
| multiply | 1,024 elements | 786.9 | 657.2 | 1.20× faster |
| square | 3 elements | 372.0 | 309.7 | 1.20× faster |
| Array method: tobytes | 3 elements | 107.3 | 89.1 | 1.20× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 58,388.4 | 47,733.5 | 1.22× faster |
| Array method: transpose | 3 elements | 247.9 | 202.5 | 1.22× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 1,395.3 | 1,118.2 | 1.25× faster |
| floor divide | 3 elements | 391.5 | 312.5 | 1.25× faster |
| vector norm: ord=3, axis=0 | 512 elements | 12,397.8 | 9,891.8 | 1.25× faster |
| Output reuse: sqrt | 512 × 3, float64 | 1,599.6 | 1,275.0 | 1.25× faster |
| logical not | 1,024 elements | 1,070.9 | 852.1 | 1.26× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 3,135.6 | 2,486.4 | 1.26× faster |
| Arguments: bincount weights | 512 elements | 1,035.2 | 806.7 | 1.28× faster |
| integer true divide | 1,024 elements, int64 | 2,306.0 | 1,793.5 | 1.29× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 927.0 | 707.5 | 1.31× faster |
| square | 1,024 elements | 640.6 | 488.1 | 1.31× faster |
| Output reuse: degrees | 8 × 3, float64 | 417.8 | 318.2 | 1.31× faster |
| divide | 1,024 elements | 940.3 | 715.4 | 1.31× faster |
| true divide | 1,024 elements | 941.1 | 715.8 | 1.31× faster |
| Arguments: astype copy | 8 × 3, float64 | 156.1 | 118.5 | 1.32× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 926.0 | 701.5 | 1.32× faster |
| integer maximum | 1,024 elements, int64 | 750.3 | 566.9 | 1.32× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 12,471.5 | 9,415.7 | 1.32× faster |
| Array method: reshape | 3 elements | 208.0 | 156.9 | 1.33× faster |
| sqrt | 1,024 elements | 1,151.1 | 866.7 | 1.33× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,589.5 | 1,188.0 | 1.34× faster |
| integer minimum | 1,024 elements, int64 | 766.0 | 567.0 | 1.35× faster |
| integer operator.true divide | 1,024 elements, int64 | 2,413.3 | 1,777.7 | 1.36× faster |
| Output reuse: negative | 512 × 3, float64 | 721.1 | 528.3 | 1.36× faster |
| Arguments: astype copy | 512 × 3, float64 | 159.3 | 116.6 | 1.37× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 971.5 | 701.0 | 1.39× faster |
| isfinite | 1,024 elements | 605.0 | 436.4 | 1.39× faster |
| Output reuse: floor | 512 × 3, float64 | 802.1 | 578.0 | 1.39× faster |
| Array method: ravel | 1,024 elements | 138.4 | 99.5 | 1.39× faster |
| Output reuse: hypot | 512 × 3, float64 | 12,551.1 | 9,013.1 | 1.39× faster |
| Array method: ravel | 3 elements | 138.1 | 99.1 | 1.39× faster |
| greater | 1,024 elements | 533.2 | 382.3 | 1.39× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,242.5 | 890.0 | 1.40× faster |
| Output reuse: divide | 512 × 3, float64 | 1,476.9 | 1,052.7 | 1.40× faster |
| Output reuse: square | 8 × 3, float64 | 404.6 | 288.0 | 1.40× faster |
| ceil | 1,024 elements | 607.2 | 431.4 | 1.41× faster |
| hypot | 1,024 elements | 9,176.4 | 6,518.5 | 1.41× faster |
| floor | 1,024 elements | 603.8 | 428.8 | 1.41× faster |
| Output reuse: trunc | 8 × 3, float64 | 405.6 | 284.7 | 1.42× faster |
| Output reuse: ceil | 512 × 3, float64 | 809.9 | 567.0 | 1.43× faster |
| Arguments: stack axis | 512 × 3, float64 | 5,418.3 | 3,789.9 | 1.43× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 1,096.5 | 764.5 | 1.43× faster |
| subtract | 1,024 elements | 761.5 | 528.0 | 1.44× faster |
| Output reuse: isnan | 512 × 3, float64 | 648.8 | 449.8 | 1.44× faster |
| Output reuse: arccos | 8 × 3, float64 | 538.7 | 371.6 | 1.45× faster |
| Output reuse: sinh | 8 × 3, float64 | 728.3 | 501.3 | 1.45× faster |
| Output reuse: cos | 8 × 3, float64 | 536.8 | 363.4 | 1.48× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,393.0 | 943.0 | 1.48× faster |
| zeros | 1,024 elements | 285.6 | 192.0 | 1.49× faster |
| float64 | scalar 3 | 135.5 | 90.8 | 1.49× faster |
| float64 | scalar 1,024 | 135.4 | 90.4 | 1.50× faster |
| Output reuse: divmod | 8 × 3, float64 | 1,329.9 | 887.1 | 1.50× faster |
| Output reuse: square | 512 × 3, float64 | 826.3 | 550.9 | 1.50× faster |
| normalize | 1,024 elements | 2,594.6 | 1,721.9 | 1.51× faster |
| in-place floor divide | 1,024 elements | 1,934.0 | 1,278.5 | 1.51× faster |
| Output reuse: floor divide | 8 × 3, float64 | 863.7 | 570.8 | 1.51× faster |
| Output reuse: multiply | 512 × 3, float64 | 1,019.0 | 671.5 | 1.52× faster |
| indices | 32 × 32 | 3,150.6 | 2,070.1 | 1.52× faster |
| Output reuse: tan | 8 × 3, float64 | 555.4 | 364.9 | 1.52× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 1,832.0 | 1,202.0 | 1.52× faster |
| Output reuse: sin | 8 × 3, float64 | 559.4 | 365.9 | 1.53× faster |
| iterable | 3 elements | 128.6 | 84.0 | 1.53× faster |
| sqrt out | 512 elements | 804.2 | 524.6 | 1.53× faster |
| iterable | 1,024 elements | 129.5 | 84.3 | 1.54× faster |
| Output reuse: power | 8 × 3, float64 | 1,060.1 | 686.4 | 1.54× faster |
| less | 1,024 elements | 531.7 | 343.8 | 1.55× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 847.4 | 543.5 | 1.56× faster |
| integer operator.subtract | 1,024 elements, int64 | 702.8 | 446.2 | 1.58× faster |
| integer divide | 1,024 elements, int64 | 2,847.2 | 1,792.9 | 1.59× faster |
| nvarray | 3 elements | 170.1 | 107.1 | 1.59× faster |
| zeros | 3 elements | 169.9 | 106.5 | 1.60× faster |
| Arguments: empty like shape | 8 × 3, float64 | 394.2 | 246.6 | 1.60× faster |
| isinf | 1,024 elements | 590.2 | 368.9 | 1.60× faster |
| Output reuse: isinf | 512 × 3, float64 | 692.2 | 432.4 | 1.60× faster |
| greater equal | 1,024 elements | 559.5 | 347.6 | 1.61× faster |
| in-place power | 1,024 elements | 764.5 | 473.5 | 1.61× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 943.5 | 583.5 | 1.62× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 876.5 | 541.5 | 1.62× faster |
| random.rand | 1,024 elements | 6,187.1 | 3,816.3 | 1.62× faster |
| Arguments: round decimals | 8 × 3, float64 | 2,181.0 | 1,340.1 | 1.63× faster |
| rint | 1,024 elements | 619.0 | 379.8 | 1.63× faster |
| integer negative | 1,024 elements, int64 | 542.0 | 331.9 | 1.63× faster |
| empty | 3 elements | 167.4 | 102.5 | 1.63× faster |
| Output reuse: right shift | 512 × 3, int64 | 1,220.8 | 746.5 | 1.64× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 2,240.5 | 1,369.5 | 1.64× faster |
| Array protocol: unpickle | 1,024 int64 elements | 3,338.3 | 2,039.2 | 1.64× faster |
| log | 1,024 elements | 6,096.8 | 3,714.8 | 1.64× faster |
| add | 3 elements | 369.7 | 225.1 | 1.64× faster |
| Output reuse: isfinite | 512 × 3, float64 | 712.9 | 433.7 | 1.64× faster |
| trunc | 1,024 elements | 648.2 | 394.0 | 1.65× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 894.0 | 537.0 | 1.66× faster |
| not equal | 1,024 elements | 548.5 | 328.3 | 1.67× faster |
| var | 1,024 elements | 10,195.8 | 6,096.4 | 1.67× faster |
| Output reuse: log | 512 × 3, float64 | 8,828.7 | 5,257.5 | 1.68× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 1,569.0 | 934.0 | 1.68× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 17,162.5 | 10,206.5 | 1.68× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,604.0 | 951.0 | 1.69× faster |
| equal | 1,024 elements | 533.4 | 315.7 | 1.69× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,209.5 | 1,896.0 | 1.69× faster |
| Arguments: stack dtype | 512 × 3, float64 | 3,690.6 | 2,175.9 | 1.70× faster |
| Output reuse: remainder | 8 × 3, float64 | 842.2 | 494.2 | 1.70× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 1,069.6 | 623.4 | 1.72× faster |
| Output reuse: abs | 512 × 3, float64 | 806.1 | 469.4 | 1.72× faster |
| array | 3 elements | 319.1 | 185.1 | 1.72× faster |
| Arguments: empty like shape | 512 × 3, float64 | 419.8 | 243.4 | 1.72× faster |
| exp | 1,024 elements | 6,009.4 | 3,482.1 | 1.73× faster |
| multiply | 3 elements | 369.3 | 213.9 | 1.73× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,220.0 | 706.5 | 1.73× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,470.0 | 851.0 | 1.73× faster |
| Output reuse: clip | 512 × 3, float64 | 2,483.1 | 1,435.4 | 1.73× faster |
| vector norm: ord=2, axis=0 | 512 elements | 2,337.0 | 1,350.1 | 1.73× faster |
| Output reuse: log | 8 × 3, float64 | 541.1 | 311.0 | 1.74× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 4,959.5 | 2,847.5 | 1.74× faster |
| Output reuse: invert | 512 × 3, int64 | 735.1 | 420.3 | 1.75× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,303.5 | 745.0 | 1.75× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 1,658.5 | 947.5 | 1.75× faster |
| Arguments: take clip | 512 × 3, float64 | 2,398.2 | 1,366.5 | 1.75× faster |
| absolute | 1,024 elements | 602.5 | 343.3 | 1.76× faster |
| ndim | 3 elements | 189.5 | 107.9 | 1.76× faster |
| empty like | 3 elements | 281.6 | 160.2 | 1.76× faster |
| ndim | 1,024 elements | 189.0 | 107.5 | 1.76× faster |
| Array protocol: unpickle | 3 int64 elements | 2,803.8 | 1,591.7 | 1.76× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 451.4 | 256.2 | 1.76× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 3,780.0 | 2,140.5 | 1.77× faster |
| Output reuse: exp | 512 × 3, float64 | 8,687.8 | 4,910.9 | 1.77× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 8,692.0 | 4,907.0 | 1.77× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,258.0 | 709.0 | 1.77× faster |
| Output reuse: exp | 8 × 3, float64 | 539.5 | 304.0 | 1.77× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 4,970.0 | 2,800.0 | 1.77× faster |
| integer greater | 1,024 elements, int64 | 653.3 | 367.8 | 1.78× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,692.5 | 951.5 | 1.78× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,215.0 | 1,806.5 | 1.78× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 16,955.0 | 9,526.5 | 1.78× faster |
| Array method: max | 1,024 elements | 716.0 | 401.8 | 1.78× faster |
| var | 3 elements | 8,494.8 | 4,759.3 | 1.78× faster |
| less equal | 1,024 elements | 562.0 | 314.7 | 1.79× faster |
| Output reuse: add | 512 × 3, float64 | 1,018.0 | 568.8 | 1.79× faster |
| signbit | 1,024 elements | 538.0 | 299.5 | 1.80× faster |
| subtract | 3 elements | 368.5 | 204.9 | 1.80× faster |
| fromiter | 3 elements | 531.0 | 295.1 | 1.80× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,481.0 | 822.5 | 1.80× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,146.5 | 636.5 | 1.80× faster |
| Array method: min | 1,024 elements | 725.5 | 402.7 | 1.80× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,508.0 | 837.0 | 1.80× faster |
| integer subtract | 1,024 elements, int64 | 664.0 | 368.5 | 1.80× faster |
| bincount | 3 elements | 352.9 | 195.4 | 1.81× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,508.5 | 831.0 | 1.82× faster |
| fabs | 3 elements | 369.1 | 203.1 | 1.82× faster |
| maximum | 1,024 elements | 731.9 | 402.6 | 1.82× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,051.0 | 577.0 | 1.82× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 377.3 | 207.0 | 1.82× faster |
| Output reuse: signbit | 512 × 3, float64 | 611.8 | 334.9 | 1.83× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 452.0 | 247.4 | 1.83× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,404.0 | 768.0 | 1.83× faster |
| empty | 1,024 elements | 218.9 | 119.6 | 1.83× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 1,504.6 | 822.0 | 1.83× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,259.0 | 687.0 | 1.83× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,292.0 | 705.0 | 1.83× faster |
| column stack | 1,024 elements | 2,645.0 | 1,440.4 | 1.84× faster |
| concatenate | 1,024 elements | 1,031.7 | 561.8 | 1.84× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 995.0 | 541.0 | 1.84× faster |
| Output reuse: arctan | 8 × 3, float64 | 522.6 | 284.1 | 1.84× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,260.5 | 1,771.5 | 1.84× faster |
| frombuffer.writable | 3 elements | 242.7 | 131.8 | 1.84× faster |
| Array method: flatten | 3 elements | 248.0 | 134.6 | 1.84× faster |
| Output reuse: subtract | 512 × 3, float64 | 1,030.7 | 559.4 | 1.84× faster |
| Array method: copy | 3 elements | 242.0 | 131.3 | 1.84× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,862.5 | 2,636.5 | 1.84× faster |
| integer add | 3 elements, int64 | 367.3 | 199.0 | 1.85× faster |
| Output reuse: trunc | 512 × 3, float64 | 813.1 | 440.1 | 1.85× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,783.5 | 2,588.5 | 1.85× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 9,030.5 | 4,885.0 | 1.85× faster |
| size | 3 elements | 224.4 | 121.3 | 1.85× faster |
| where(condition): 1d | 8 elements | 409.9 | 221.3 | 1.85× faster |
| integer operator.add | 1,024 elements, int64 | 723.9 | 390.0 | 1.86× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 21,030.5 | 11,318.0 | 1.86× faster |
| sinh | 3 elements | 401.0 | 215.7 | 1.86× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 17,422.0 | 9,363.5 | 1.86× faster |
| arcsinh | 3 elements | 404.2 | 217.1 | 1.86× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,555.0 | 835.0 | 1.86× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 993.0 | 533.0 | 1.86× faster |
| size | 1,024 elements | 226.3 | 121.2 | 1.87× faster |
| Arguments: bincount weights | 8 elements | 521.6 | 279.3 | 1.87× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,534.0 | 818.5 | 1.87× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,823.5 | 1,506.5 | 1.87× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,148.5 | 612.5 | 1.88× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,751.0 | 1,466.0 | 1.88× faster |
| 3D vector addition | pre-existing rows | 399.6 | 212.9 | 1.88× faster |
| searchsorted | 1,024 elements | 13,600.8 | 7,239.0 | 1.88× faster |
| Output reuse: arcsin | 8 × 3, float64 | 540.0 | 287.3 | 1.88× faster |
| negative | 1,024 elements | 573.7 | 304.8 | 1.88× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,439.0 | 764.0 | 1.88× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,337.0 | 707.5 | 1.89× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,433.0 | 758.0 | 1.89× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 2,276.5 | 1,204.0 | 1.89× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 20,466.5 | 10,789.0 | 1.90× faster |
| where | 1,024 elements | 1,702.6 | 896.5 | 1.90× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,461.0 | 768.5 | 1.90× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 25,685.8 | 13,474.0 | 1.91× faster |
| Array method: all | 1,024 elements | 1,310.2 | 684.9 | 1.91× faster |
| Output reuse: rint | 512 × 3, float64 | 836.7 | 437.2 | 1.91× faster |
| abs | 1,024 elements | 580.3 | 303.2 | 1.91× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,470.5 | 767.5 | 1.92× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 4,334.5 | 2,261.0 | 1.92× faster |
| logical xor | 3 elements | 370.5 | 193.2 | 1.92× faster |
| integer greater | 3 elements, int64 | 367.9 | 191.6 | 1.92× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,473.0 | 766.5 | 1.92× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 21,609.0 | 11,242.0 | 1.92× faster |
| frombuffer.writable | 1,024 elements | 253.1 | 131.6 | 1.92× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,491.0 | 774.5 | 1.93× faster |
| Output reuse: log1p | 8 × 3, float64 | 580.1 | 301.3 | 1.93× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,193.0 | 619.0 | 1.93× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 671.0 | 348.0 | 1.93× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 21,021.5 | 10,886.0 | 1.93× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,914.0 | 1,507.0 | 1.93× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 3,836.5 | 1,983.5 | 1.93× faster |
| nvarray | 1,024 elements | 327.1 | 169.1 | 1.93× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 25,994.7 | 13,431.2 | 1.94× faster |
| Arguments: tobytes order | 512 × 3, float64 | 916.2 | 473.0 | 1.94× faster |
| Output reuse: log2 | 8 × 3, float64 | 560.3 | 289.2 | 1.94× faster |
| rint | 3 elements | 362.5 | 187.1 | 1.94× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 3,867.0 | 1,995.0 | 1.94× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 2,277.7 | 1,173.2 | 1.94× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 2,246.0 | 1,156.0 | 1.94× faster |
| arctan2 | 3 elements | 403.3 | 207.5 | 1.94× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 26,538.1 | 13,645.5 | 1.94× faster |
| Arguments: fromiter count | 8 Python integers | 716.5 | 368.4 | 1.94× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 791.2 | 406.7 | 1.95× faster |
| expm1 | 3 elements | 377.6 | 194.0 | 1.95× faster |
| integer operator.negative | 1,024 elements, int64 | 627.0 | 322.0 | 1.95× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 20,918.5 | 10,725.0 | 1.95× faster |
| integer greater equal | 1,024 elements, int64 | 655.2 | 335.2 | 1.95× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,481.0 | 757.5 | 1.96× faster |
| Output reuse: concatenate | 512 × 3, float64 | 5,339.3 | 2,730.9 | 1.96× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,338.5 | 684.5 | 1.96× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 667.5 | 341.0 | 1.96× faster |
| log10 | 3 elements | 384.5 | 196.0 | 1.96× faster |
| log1p | 3 elements | 380.9 | 194.0 | 1.96× faster |
| greater | 3 elements | 378.8 | 192.7 | 1.97× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 1,014.5 | 515.5 | 1.97× faster |
| integer subtract | 3 elements, int64 | 363.3 | 184.6 | 1.97× faster |
| 2D vector addition | pre-existing rows | 417.4 | 211.9 | 1.97× faster |
| Array protocol: pickle | 1,024 int64 elements | 4,777.6 | 2,420.1 | 1.97× faster |
| squeeze | 1 × 16 × 64 | 293.9 | 148.7 | 1.98× faster |
| Output reuse: expm1 | 8 × 3, float64 | 565.6 | 285.8 | 1.98× faster |
| integer less equal | 1,024 elements, int64 | 655.5 | 331.1 | 1.98× faster |
| random.uniform | 1,024 elements | 7,776.3 | 3,927.7 | 1.98× faster |
| integer less | 1,024 elements, int64 | 651.8 | 329.1 | 1.98× faster |
| logical or | 3 elements | 374.3 | 188.9 | 1.98× faster |
| true divide | 3 elements | 357.2 | 179.9 | 1.99× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 1,037.5 | 522.5 | 1.99× faster |
| arctan | 3 elements | 375.6 | 189.1 | 1.99× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 4,386.5 | 2,208.0 | 1.99× faster |
| arcsin | 3 elements | 374.2 | 188.3 | 1.99× faster |
| divide | 3 elements | 357.2 | 179.7 | 1.99× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,017.5 | 2,019.5 | 1.99× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 4,681.0 | 2,351.5 | 1.99× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 529.7 | 266.0 | 1.99× faster |
| deg2rad | 3 elements | 328.6 | 164.8 | 1.99× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 505.2 | 253.0 | 2.00× faster |
| exp | 3 elements | 374.8 | 187.6 | 2.00× faster |
| radians | 3 elements | 327.0 | 163.4 | 2.00× faster |
| fmin | 1,024 elements | 738.2 | 368.8 | 2.00× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,106.0 | 2,051.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 4,646.5 | 2,315.5 | 2.01× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,606.5 | 799.5 | 2.01× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,249.5 | 1,610.5 | 2.02× faster |
| Arguments: sort descending | 512 × 3, float64 | 11,731.6 | 5,813.5 | 2.02× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,096.0 | 1,533.0 | 2.02× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,446.0 | 1,704.5 | 2.02× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,930.0 | 1,448.5 | 2.02× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,984.5 | 1,475.0 | 2.02× faster |
| log2 | 3 elements | 377.4 | 186.5 | 2.02× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,013.0 | 1,488.5 | 2.02× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 1,711.5 | 845.5 | 2.02× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 1,411.9 | 697.4 | 2.02× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,519.0 | 749.5 | 2.03× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,188.5 | 2,065.0 | 2.03× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 8,954.5 | 4,406.0 | 2.03× faster |
| Arguments: interp period | 512 elements | 16,326.4 | 8,027.6 | 2.03× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,343.0 | 2,627.0 | 2.03× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 1,017.6 | 499.7 | 2.04× faster |
| Array method: astype | 3 elements | 309.1 | 151.6 | 2.04× faster |
| integer multiply | 1,024 elements, int64 | 762.8 | 373.9 | 2.04× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 9,042.0 | 4,432.0 | 2.04× faster |
| fmax | 1,024 elements | 757.1 | 371.0 | 2.04× faster |
| log | 3 elements | 381.2 | 186.7 | 2.04× faster |
| Output reuse: greater | 512 × 3, float64 | 863.2 | 422.3 | 2.04× faster |
| sin out | 8 elements | 444.0 | 217.2 | 2.04× faster |
| integer multiply | 3 elements, int64 | 368.0 | 180.0 | 2.04× faster |
| cumprod | 1,024 elements | 5,186.5 | 2,533.8 | 2.05× faster |
| signbit | 3 elements | 363.6 | 177.3 | 2.05× faster |
| Arguments: argsort descending | 512 × 3, float64 | 12,347.0 | 6,012.5 | 2.05× faster |
| 3D vector component-wise multiplication | pre-existing rows | 417.3 | 203.0 | 2.06× faster |
| integer remainder | 3 elements, int64 | 385.3 | 187.4 | 2.06× faster |
| integer mod | 3 elements, int64 | 385.9 | 187.5 | 2.06× faster |
| where(condition): 2d | 8 × 2 | 679.4 | 329.8 | 2.06× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 21,720.5 | 10,535.5 | 2.06× faster |
| 2D vector component-wise multiplication | pre-existing rows | 416.6 | 202.0 | 2.06× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,469.5 | 1,676.5 | 2.07× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 2,048.0 | 989.5 | 2.07× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 21,055.0 | 10,167.0 | 2.07× faster |
| Output reuse: greater equal | 512 × 3, float64 | 846.4 | 408.5 | 2.07× faster |
| operator.divmod | 3 elements | 991.0 | 478.0 | 2.07× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,869.4 | 900.4 | 2.08× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 819.5 | 394.0 | 2.08× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 870.0 | 418.0 | 2.08× faster |
| frombuffer | 1,024 elements | 250.6 | 120.3 | 2.08× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 17,899.0 | 8,589.0 | 2.08× faster |
| Output reuse: concatenate | 8 × 3, float64 | 801.5 | 384.6 | 2.08× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 665.0 | 319.0 | 2.08× faster |
| empty like | 1,024 elements | 332.0 | 159.2 | 2.09× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 18,922.5 | 9,068.5 | 2.09× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 3,976.5 | 1,905.5 | 2.09× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,234.5 | 1,548.5 | 2.09× faster |
| integer divmod | 3 elements, int64 | 946.0 | 452.5 | 2.09× faster |
| interp.periodic | 1,024 elements | 38,151.6 | 18,230.7 | 2.09× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 876.0 | 418.0 | 2.10× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,233.0 | 588.0 | 2.10× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 440.5 | 210.0 | 2.10× faster |
| 3D vector subtraction | pre-existing rows | 414.4 | 197.5 | 2.10× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 5,033.5 | 2,391.5 | 2.10× faster |
| frombuffer | 3 elements | 252.6 | 120.0 | 2.10× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 3,206.5 | 1,521.0 | 2.11× faster |
| degrees | 3 elements | 327.3 | 155.2 | 2.11× faster |
| Output reuse: radians | 8 × 3, float64 | 412.8 | 195.6 | 2.11× faster |
| rad2deg | 3 elements | 327.2 | 155.0 | 2.11× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,356.5 | 642.5 | 2.11× faster |
| Array method: copy | 1,024 elements | 409.6 | 194.0 | 2.11× faster |
| Array method: flatten | 1,024 elements | 425.9 | 201.7 | 2.11× faster |
| right shift | 3 elements | 363.4 | 172.1 | 2.11× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 17,936.5 | 8,490.5 | 2.11× faster |
| integer add | 1,024 elements, int64 | 669.1 | 316.6 | 2.11× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 18,006.5 | 8,516.5 | 2.11× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 3,593.0 | 1,699.0 | 2.11× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 21,230.5 | 10,023.5 | 2.12× faster |
| integer floor divide | 3 elements, int64 | 385.4 | 181.7 | 2.12× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 3,902.8 | 1,840.0 | 2.12× faster |
| left shift | 3 elements | 368.5 | 173.7 | 2.12× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 3,102.5 | 1,461.5 | 2.12× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,446.5 | 2,094.0 | 2.12× faster |
| isnan | 3 elements | 376.5 | 177.3 | 2.12× faster |
| 2D vector subtraction | pre-existing rows | 413.6 | 194.7 | 2.12× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 3,779.5 | 1,777.0 | 2.13× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,609.0 | 2,637.0 | 2.13× faster |
| pow | 1,024 elements | 16,730.6 | 7,862.1 | 2.13× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,515.5 | 2,120.0 | 2.13× faster |
| integer pow | 3 elements, int64 | 364.9 | 171.2 | 2.13× faster |
| take | 1,024 elements | 2,259.9 | 1,060.2 | 2.13× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,174.0 | 1,489.0 | 2.13× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,387.0 | 650.0 | 2.13× faster |
| power | 1,024 elements | 16,723.0 | 7,836.1 | 2.13× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 18,420.0 | 8,630.5 | 2.13× faster |
| integer equal | 1,024 elements, int64 | 582.9 | 273.1 | 2.13× faster |
| integer power | 3 elements, int64 | 365.3 | 171.1 | 2.14× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 18,997.0 | 8,896.0 | 2.14× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,648.0 | 2,176.5 | 2.14× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,671.5 | 2,187.0 | 2.14× faster |
| isfinite | 3 elements | 376.3 | 176.1 | 2.14× faster |
| integer operator.less | 1,024 elements, int64 | 703.6 | 328.8 | 2.14× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 3,263.0 | 1,524.5 | 2.14× faster |
| isinf | 3 elements | 380.9 | 177.9 | 2.14× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,527.5 | 2,114.5 | 2.14× faster |
| integer not equal | 1,024 elements, int64 | 606.2 | 283.1 | 2.14× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,262.5 | 1,522.0 | 2.14× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,233.5 | 1,508.0 | 2.14× faster |
| integer operator.greater | 1,024 elements, int64 | 702.6 | 327.6 | 2.14× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 3,271.5 | 1,525.0 | 2.15× faster |
| bitwise invert | 1,024 elements | 581.1 | 270.7 | 2.15× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,039.2 | 484.0 | 2.15× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,256.5 | 585.0 | 2.15× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,659.0 | 1,703.0 | 2.15× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 425.5 | 198.0 | 2.15× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,384.0 | 644.0 | 2.15× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,791.5 | 833.5 | 2.15× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,226.5 | 570.5 | 2.15× faster |
| floor | 3 elements | 338.7 | 157.5 | 2.15× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 798.0 | 370.5 | 2.15× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,821.5 | 1,308.5 | 2.16× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 423.0 | 196.0 | 2.16× faster |
| integer operator.less equal | 1,024 elements, int64 | 710.8 | 329.3 | 2.16× faster |
| ceil | 3 elements | 338.8 | 156.9 | 2.16× faster |
| integer operator.greater equal | 1,024 elements, int64 | 707.9 | 327.6 | 2.16× faster |
| bitwise not | 1,024 elements | 581.6 | 268.8 | 2.16× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 3,070.3 | 1,418.7 | 2.16× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,683.0 | 2,161.0 | 2.17× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,353.5 | 1,547.0 | 2.17× faster |
| copy | 3 elements | 432.9 | 199.7 | 2.17× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,704.0 | 1,247.0 | 2.17× faster |
| fmin.different | 1,024 elements | 692.9 | 319.2 | 2.17× faster |
| hypot | 3 elements | 376.2 | 173.3 | 2.17× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,370.0 | 2,012.0 | 2.17× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,665.5 | 1,227.0 | 2.17× faster |
| integer greater equal | 3 elements, int64 | 367.7 | 169.2 | 2.17× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 1,433.4 | 659.3 | 2.17× faster |
| Output reuse: log10 | 8 × 3, float64 | 631.3 | 290.1 | 2.18× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,873.5 | 1,317.5 | 2.18× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,245.5 | 571.0 | 2.18× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,302.5 | 597.0 | 2.18× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,615.0 | 2,109.5 | 2.19× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,251.5 | 572.0 | 2.19× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,335.0 | 1,522.0 | 2.19× faster |
| argmax | 1,024 elements | 1,125.4 | 513.3 | 2.19× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,571.0 | 716.5 | 2.19× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,720.5 | 2,148.0 | 2.20× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 17,932.5 | 8,154.0 | 2.20× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,197.5 | 1,908.0 | 2.20× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,939.0 | 2,244.0 | 2.20× faster |
| Output reuse: divide | 8 × 3, float64 | 667.6 | 303.1 | 2.20× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 4,227.5 | 1,918.0 | 2.20× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,239.0 | 562.0 | 2.20× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,810.0 | 1,724.0 | 2.21× faster |
| integer operator.multiply | 1,024 elements, int64 | 803.4 | 363.3 | 2.21× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 17,342.0 | 7,842.0 | 2.21× faster |
| Arguments: transpose axes | 8 × 3, float64 | 480.2 | 217.0 | 2.21× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 17,996.0 | 8,130.5 | 2.21× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 5,320.5 | 2,400.5 | 2.22× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,232.0 | 555.0 | 2.22× faster |
| arcsinh | 1,024 elements | 17,184.6 | 7,740.8 | 2.22× faster |
| bitwise xor | 3 elements | 364.8 | 164.3 | 2.22× faster |
| tan | 3 elements | 341.8 | 153.8 | 2.22× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 451.5 | 203.0 | 2.22× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,293.5 | 580.5 | 2.23× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 820.0 | 368.0 | 2.23× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,258.0 | 1,461.0 | 2.23× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 861.0 | 386.0 | 2.23× faster |
| Arguments: transpose axes | 512 × 3, float64 | 484.6 | 216.8 | 2.24× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 50,467.0 | 22,577.0 | 2.24× faster |
| bitwise and | 3 elements | 363.8 | 162.7 | 2.24× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 5,082.2 | 2,272.8 | 2.24× faster |
| concatenate | 3 elements | 594.3 | 265.6 | 2.24× faster |
| Arguments: take wrap | 512 × 3, float64 | 3,101.0 | 1,385.7 | 2.24× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,872.5 | 2,174.0 | 2.24× faster |
| invert | 1,024 elements | 597.8 | 266.7 | 2.24× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 5,296.0 | 2,361.5 | 2.24× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,330.0 | 592.0 | 2.25× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 24,368.0 | 10,840.5 | 2.25× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,054.0 | 1,356.5 | 2.25× faster |
| cos | 3 elements | 342.2 | 151.9 | 2.25× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,372.5 | 609.0 | 2.25× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,235.0 | 547.5 | 2.26× faster |
| bitwise or | 3 elements | 364.9 | 161.5 | 2.26× faster |
| integer operator.remainder | 3 elements, int64 | 407.3 | 180.2 | 2.26× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 19,574.5 | 8,656.0 | 2.26× faster |
| where(condition): 1d | 512 elements | 1,485.5 | 656.4 | 2.26× faster |
| squared distance | 1,024 elements | 1,617.1 | 714.4 | 2.26× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 441.5 | 195.0 | 2.26× faster |
| integer operator.add | 3 elements, int64 | 421.4 | 186.1 | 2.26× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 1,750.5 | 773.0 | 2.26× faster |
| Output reuse: add | 8 × 3, float64 | 680.7 | 299.6 | 2.27× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,260.0 | 554.5 | 2.27× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,205.5 | 530.5 | 2.27× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,302.5 | 1,891.0 | 2.28× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,220.0 | 536.0 | 2.28× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 847.0 | 372.0 | 2.28× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,252.5 | 549.5 | 2.28× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 900.5 | 395.0 | 2.28× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,607.0 | 704.5 | 2.28× faster |
| integer not equal | 3 elements, int64 | 366.9 | 160.4 | 2.29× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,129.5 | 493.5 | 2.29× faster |
| bitwise or | 1,024 elements | 683.3 | 298.2 | 2.29× faster |
| copysign | 3 elements | 403.1 | 175.9 | 2.29× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 25,917.5 | 11,307.5 | 2.29× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 4,518.5 | 1,970.0 | 2.29× faster |
| Arguments: astype dtype | 8 × 3, float64 | 371.6 | 162.0 | 2.29× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 25,939.5 | 11,303.5 | 2.29× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,300.5 | 566.5 | 2.30× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,083.5 | 1,778.5 | 2.30× faster |
| integer abs | 1,024 elements, int64 | 617.1 | 268.6 | 2.30× faster |
| Output reuse: subtract | 8 × 3, float64 | 675.9 | 294.1 | 2.30× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 3,627.0 | 1,578.0 | 2.30× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 4,524.5 | 1,966.0 | 2.30× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 3,411.0 | 1,482.0 | 2.30× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,300.5 | 565.0 | 2.30× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,306.5 | 567.5 | 2.30× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 18,838.0 | 8,173.5 | 2.30× faster |
| integer absolute | 1,024 elements, int64 | 618.3 | 268.0 | 2.31× faster |
| integer operator.subtract | 3 elements, int64 | 409.8 | 177.6 | 2.31× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 12,270.5 | 5,314.0 | 2.31× faster |
| diff | 1,024 elements | 2,294.7 | 993.3 | 2.31× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,331.0 | 576.0 | 2.31× faster |
| Output reuse: not equal | 512 × 3, float64 | 839.6 | 363.3 | 2.31× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,327.5 | 574.0 | 2.31× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,275.5 | 551.5 | 2.31× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 878.0 | 379.5 | 2.31× faster |
| Array protocol: pickle | 3 int64 elements | 4,244.2 | 1,830.6 | 2.32× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 3,615.0 | 1,557.5 | 2.32× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,285.0 | 553.5 | 2.32× faster |
| arccos | 3 elements | 337.7 | 145.4 | 2.32× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,825.5 | 1,646.5 | 2.32× faster |
| in-place right shift | 1,024 elements | 1,273.0 | 547.0 | 2.33× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 1,155.0 | 496.0 | 2.33× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 52,491.0 | 22,540.5 | 2.33× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 425.0 | 182.5 | 2.33× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 25,357.5 | 10,886.0 | 2.33× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 26,480.4 | 11,362.6 | 2.33× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,910.5 | 818.0 | 2.34× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,079.0 | 1,745.0 | 2.34× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,774.5 | 1,614.5 | 2.34× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 2,347.6 | 1,004.0 | 2.34× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,824.0 | 1,207.0 | 2.34× faster |
| not equal | 3 elements | 377.4 | 161.3 | 2.34× faster |
| bitwise and | 1,024 elements | 684.9 | 292.6 | 2.34× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,386.5 | 592.0 | 2.34× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,279.5 | 546.0 | 2.34× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,159.0 | 1,774.0 | 2.34× faster |
| logical and | 3 elements | 373.9 | 159.4 | 2.35× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,923.5 | 820.0 | 2.35× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 809.5 | 345.0 | 2.35× faster |
| unique: return counts | 512 elements | 12,513.3 | 5,331.3 | 2.35× faster |
| vstack | 1,024 elements | 2,282.3 | 971.7 | 2.35× faster |
| Output reuse: multiply | 8 × 3, float64 | 683.7 | 291.0 | 2.35× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 19,856.5 | 8,447.0 | 2.35× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,697.0 | 2,420.0 | 2.35× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,274.0 | 541.0 | 2.35× faster |
| unravel index | 3 elements | 752.1 | 319.3 | 2.36× faster |
| 3D vector component-wise division | pre-existing rows | 386.7 | 164.0 | 2.36× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,207.0 | 1,359.5 | 2.36× faster |
| nonzero | 3 elements | 509.0 | 215.7 | 2.36× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,274.5 | 540.0 | 2.36× faster |
| full | 1,024 elements | 999.4 | 423.4 | 2.36× faster |
| Output reuse: less | 512 × 3, float64 | 854.2 | 361.5 | 2.36× faster |
| bitwise xor | 1,024 elements | 686.2 | 290.4 | 2.36× faster |
| integer operator.equal | 1,024 elements, int64 | 636.9 | 269.4 | 2.36× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 23,803.0 | 10,053.0 | 2.37× faster |
| integer operator.multiply | 3 elements, int64 | 405.4 | 171.2 | 2.37× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 871.5 | 367.0 | 2.37× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 4,352.0 | 1,832.5 | 2.37× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,825.0 | 1,189.5 | 2.37× faster |
| reshape | 1,024 elements | 654.8 | 275.6 | 2.38× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 18,294.0 | 7,695.0 | 2.38× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,760.0 | 739.0 | 2.38× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 1,253.0 | 526.0 | 2.38× faster |
| sin | 3 elements | 358.9 | 150.6 | 2.38× faster |
| random.randint | 1,024 elements | 11,474.0 | 4,810.0 | 2.39× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,787.0 | 2,005.5 | 2.39× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 4,289.5 | 1,792.5 | 2.39× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,289.0 | 538.5 | 2.39× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 23,403.5 | 9,774.5 | 2.39× faster |
| isscalar | 1,024 elements | 680.3 | 283.7 | 2.40× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 815.5 | 340.0 | 2.40× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,325.5 | 552.5 | 2.40× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 25,096.5 | 10,451.5 | 2.40× faster |
| isscalar | 3 elements | 681.1 | 283.3 | 2.40× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 17,575.0 | 7,306.0 | 2.41× faster |
| Output reuse: logical not | 8 × 3, float64 | 421.7 | 175.3 | 2.41× faster |
| divmod | 3 elements | 935.1 | 388.7 | 2.41× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 2,334.7 | 970.3 | 2.41× faster |
| transpose | 1 × 3 | 373.5 | 155.1 | 2.41× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,313.0 | 544.5 | 2.41× faster |
| Output reuse: vecdot | 8 × 3, float64 | 919.0 | 381.1 | 2.41× faster |
| bitwise invert | 3 elements | 333.9 | 138.4 | 2.41× faster |
| atleast 1d | 3 elements | 244.9 | 101.5 | 2.41× faster |
| Output reuse: less equal | 512 × 3, float64 | 864.8 | 358.4 | 2.41× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,840.0 | 2,004.5 | 2.41× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 923.7 | 382.5 | 2.41× faster |
| bitwise not | 3 elements | 334.0 | 138.3 | 2.42× faster |
| invert | 3 elements | 333.8 | 138.2 | 2.42× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 1,752.5 | 725.5 | 2.42× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 7,889.5 | 3,266.0 | 2.42× faster |
| atleast 1d | 1,024 elements | 246.0 | 101.8 | 2.42× faster |
| integer negative | 3 elements, int64 | 338.1 | 139.9 | 2.42× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,167.5 | 483.0 | 2.42× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 4,372.0 | 1,808.5 | 2.42× faster |
| sqrt out | 8 elements | 387.3 | 160.2 | 2.42× faster |
| integer less | 3 elements, int64 | 367.5 | 152.0 | 2.42× faster |
| integer equal | 3 elements, int64 | 367.3 | 151.9 | 2.42× faster |
| integer operator.power | 3 elements, int64 | 385.5 | 159.4 | 2.42× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 19,413.0 | 8,019.5 | 2.42× faster |
| Output reuse: equal | 512 × 3, float64 | 866.8 | 358.0 | 2.42× faster |
| greater equal | 3 elements | 378.6 | 156.1 | 2.43× faster |
| atleast 2d | 1,024 elements | 474.9 | 195.6 | 2.43× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,742.5 | 1,541.0 | 2.43× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 18,003.5 | 7,408.0 | 2.43× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,161.0 | 477.5 | 2.43× faster |
| atleast 2d | 3 elements | 475.6 | 195.5 | 2.43× faster |
| integer operator.not equal | 1,024 elements, int64 | 658.7 | 270.7 | 2.43× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,305.5 | 536.5 | 2.43× faster |
| integer less equal | 3 elements, int64 | 367.2 | 150.9 | 2.43× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 1,335.0 | 548.0 | 2.44× faster |
| arcsin | 1,024 elements | 6,194.4 | 2,535.0 | 2.44× faster |
| integer operator.invert | 1,024 elements, int64 | 629.1 | 257.2 | 2.45× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 23,736.0 | 9,700.5 | 2.45× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 3,396.5 | 1,388.0 | 2.45× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,307.0 | 534.0 | 2.45× faster |
| integer positive | 3 elements, int64 | 332.2 | 135.5 | 2.45× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,027.5 | 2,050.0 | 2.45× faster |
| Arguments: diff order axis | 512 × 3, float64 | 9,040.2 | 3,681.4 | 2.46× faster |
| transpose | 16 × 64 | 370.6 | 150.9 | 2.46× faster |
| integer maximum | 3 elements, int64 | 376.4 | 153.1 | 2.46× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 24,551.5 | 9,975.5 | 2.46× faster |
| logical not | 3 elements | 339.9 | 138.1 | 2.46× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,233.5 | 501.0 | 2.46× faster |
| power | 3 elements | 410.2 | 166.6 | 2.46× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 8,107.5 | 3,291.5 | 2.46× faster |
| copy | 1,024 elements | 660.3 | 267.9 | 2.46× faster |
| pow | 3 elements | 410.9 | 166.7 | 2.46× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 707.8 | 286.9 | 2.47× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,130.0 | 1,268.5 | 2.47× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,972.0 | 2,015.0 | 2.47× faster |
| diagonal | 1 × 3 | 610.3 | 247.1 | 2.47× faster |
| arctan | 1,024 elements | 6,197.5 | 2,508.8 | 2.47× faster |
| logical and | 1,024 elements | 1,586.0 | 642.0 | 2.47× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,883.5 | 1,572.0 | 2.47× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 25,627.0 | 10,371.0 | 2.47× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,995.5 | 1,211.5 | 2.47× faster |
| integer abs | 3 elements, int64 | 330.7 | 133.7 | 2.47× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 816.4 | 329.5 | 2.48× faster |
| equal | 3 elements | 379.6 | 153.1 | 2.48× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,317.0 | 531.0 | 2.48× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 753.5 | 303.7 | 2.48× faster |
| less equal | 3 elements | 378.4 | 152.5 | 2.48× faster |
| less | 3 elements | 379.7 | 153.0 | 2.48× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,179.5 | 475.0 | 2.48× faster |
| positive | 3 elements | 336.7 | 135.5 | 2.48× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 4,955.0 | 1,991.5 | 2.49× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,390.0 | 558.5 | 2.49× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,215.0 | 488.0 | 2.49× faster |
| Arguments: stack dtype | 8 × 3, float64 | 2,099.0 | 842.8 | 2.49× faster |
| Output reuse: sign | 8 × 3, float64 | 421.7 | 169.3 | 2.49× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 23,142.0 | 9,290.0 | 2.49× faster |
| Output reuse: left shift | 512 × 3, int64 | 1,144.8 | 459.3 | 2.49× faster |
| log1p | 1,024 elements | 8,369.5 | 3,355.2 | 2.49× faster |
| right shift | 1,024 elements | 777.7 | 311.5 | 2.50× faster |
| diagonal | 32 × 32 | 613.6 | 245.6 | 2.50× faster |
| operator.right shift | 3 elements | 410.5 | 164.1 | 2.50× faster |
| operator.floordiv | 3 elements | 433.8 | 173.4 | 2.50× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,342.5 | 536.5 | 2.50× faster |
| 2D vector component-wise division | pre-existing rows | 403.9 | 161.4 | 2.50× faster |
| integer absolute | 3 elements, int64 | 332.1 | 132.7 | 2.50× faster |
| shape | 1,024 elements | 207.5 | 82.9 | 2.50× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,791.5 | 1,114.5 | 2.50× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 4,988.5 | 1,991.5 | 2.50× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,866.2 | 745.0 | 2.50× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 4,316.0 | 1,720.0 | 2.51× faster |
| shape | 3 elements | 207.9 | 82.8 | 2.51× faster |
| integer minimum | 3 elements, int64 | 376.4 | 149.9 | 2.51× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 2,021.5 | 805.0 | 2.51× faster |
| full like | 1,024 elements | 1,175.6 | 468.0 | 2.51× faster |
| copysign | 1,024 elements | 1,263.8 | 503.0 | 2.51× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 21,020.0 | 8,363.0 | 2.51× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,121.0 | 446.0 | 2.51× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 23,283.5 | 9,247.5 | 2.52× faster |
| result type | 3 elements | 183.6 | 72.9 | 2.52× faster |
| interp.unordered | 3 elements | 787.4 | 312.1 | 2.52× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 5,480.0 | 2,172.0 | 2.52× faster |
| operator.xor | 1,024 elements | 698.5 | 276.7 | 2.52× faster |
| minimum | 3 elements | 381.7 | 151.2 | 2.52× faster |
| Output reuse: arctan | 512 × 3, float64 | 8,905.6 | 3,526.3 | 2.53× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,735.5 | 1,082.5 | 2.53× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,322.0 | 521.5 | 2.53× faster |
| result type | 1,024 elements | 183.8 | 72.5 | 2.54× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,023.5 | 1,192.5 | 2.54× faster |
| maximum | 3 elements | 380.6 | 150.1 | 2.54× faster |
| around.decimals | 3 elements | 2,306.8 | 905.6 | 2.55× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,152.0 | 1,237.0 | 2.55× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,381.0 | 541.0 | 2.55× faster |
| frombuffer.offset | 3 elements | 480.9 | 188.3 | 2.55× faster |
| interp | 3 elements | 780.5 | 305.6 | 2.55× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1,235.0 | 483.0 | 2.56× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,362.0 | 2,095.5 | 2.56× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,214.0 | 1,253.0 | 2.57× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,123.5 | 438.0 | 2.57× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 633.2 | 246.7 | 2.57× faster |
| Output reuse: floor | 8 × 3, float64 | 403.8 | 157.3 | 2.57× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,319.0 | 2,072.0 | 2.57× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,115.0 | 1,211.0 | 2.57× faster |
| matmul | 1,024 elements | 854.2 | 331.5 | 2.58× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,279.5 | 496.5 | 2.58× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 1,091.5 | 423.5 | 2.58× faster |
| log2 | 1,024 elements | 7,381.3 | 2,861.3 | 2.58× faster |
| operator.left shift | 3 elements | 415.9 | 161.2 | 2.58× faster |
| sign | 3 elements | 359.5 | 139.3 | 2.58× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,359.5 | 2,074.0 | 2.58× faster |
| Output reuse: sqrt | 8 × 3, float64 | 387.9 | 150.1 | 2.58× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,082.0 | 418.5 | 2.59× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,087.5 | 1,194.0 | 2.59× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,307.0 | 505.0 | 2.59× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,288.5 | 1,270.0 | 2.59× faster |
| logical xor | 1,024 elements | 1,588.9 | 613.3 | 2.59× faster |
| frombuffer.offset | 1,024 elements | 483.7 | 186.6 | 2.59× faster |
| Output reuse: ceil | 8 × 3, float64 | 404.6 | 155.9 | 2.60× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,326.5 | 2,051.0 | 2.60× faster |
| Output reuse: positive | 8 × 3, float64 | 399.2 | 153.7 | 2.60× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 5,566.5 | 2,139.5 | 2.60× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,106.0 | 425.0 | 2.60× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 17,989.0 | 6,908.5 | 2.60× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 1,099.0 | 421.0 | 2.61× faster |
| Arguments: tobytes order | 8 × 3, float64 | 403.1 | 154.4 | 2.61× faster |
| round.decimals | 3 elements | 2,356.3 | 902.4 | 2.61× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 680.0 | 260.0 | 2.62× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,331.0 | 508.5 | 2.62× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 750.0 | 286.5 | 2.62× faster |
| Output reuse: signbit | 8 × 3, float64 | 389.6 | 148.7 | 2.62× faster |
| flip | 1,024 elements | 414.8 | 158.2 | 2.62× faster |
| Arguments: round decimals | 512 × 3, float64 | 3,879.3 | 1,478.8 | 2.62× faster |
| operator.xor | 3 elements | 411.9 | 156.9 | 2.63× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,083.5 | 412.5 | 2.63× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 16,986.0 | 6,462.0 | 2.63× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 16,935.5 | 6,438.0 | 2.63× faster |
| integer operator.less equal | 3 elements, int64 | 394.5 | 149.9 | 2.63× faster |
| integer operator.absolute | 1,024 elements, int64 | 666.0 | 253.0 | 2.63× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 24,904.0 | 9,459.0 | 2.63× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,079.5 | 410.0 | 2.63× faster |
| integer operator.bitwise or | 3 elements, int64 | 411.9 | 156.4 | 2.63× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 23,328.5 | 8,856.0 | 2.63× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,122.5 | 426.0 | 2.63× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 3,734.5 | 1,416.5 | 2.64× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 25,234.0 | 9,567.5 | 2.64× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 22,180.0 | 8,408.0 | 2.64× faster |
| integer operator.equal | 3 elements, int64 | 395.0 | 149.6 | 2.64× faster |
| Output reuse: rint | 8 × 3, float64 | 407.4 | 154.1 | 2.64× faster |
| integer operator.not equal | 3 elements, int64 | 394.6 | 149.2 | 2.64× faster |
| add | 1,024 elements | 722.2 | 272.9 | 2.65× faster |
| integer operator.bitwise and | 3 elements, int64 | 414.2 | 156.5 | 2.65× faster |
| Output reuse: invert | 8 × 3, int64 | 388.4 | 146.7 | 2.65× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,376.5 | 2,029.5 | 2.65× faster |
| fmax | 3 elements | 446.8 | 168.5 | 2.65× faster |
| reshape | 3 elements | 674.2 | 254.2 | 2.65× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,143.5 | 430.5 | 2.66× faster |
| integer operator.greater | 3 elements, int64 | 395.3 | 148.8 | 2.66× faster |
| sqrt | 3 elements | 327.5 | 123.1 | 2.66× faster |
| integer operator.less | 3 elements, int64 | 396.2 | 148.9 | 2.66× faster |
| Output reuse: negative | 8 × 3, float64 | 419.6 | 157.5 | 2.66× faster |
| fmin | 3 elements | 447.8 | 168.0 | 2.67× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,437.0 | 2,038.5 | 2.67× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,248.5 | 468.0 | 2.67× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 679.0 | 254.5 | 2.67× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 682.0 | 255.5 | 2.67× faster |
| integer operator.greater equal | 3 elements, int64 | 395.3 | 148.0 | 2.67× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 3,882.0 | 1,453.0 | 2.67× faster |
| Output reuse: log2 | 512 × 3, float64 | 10,796.1 | 4,033.8 | 2.68× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,326.5 | 1,242.0 | 2.68× faster |
| Output reuse: isnan | 8 × 3, float64 | 408.8 | 152.6 | 2.68× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 714.0 | 266.5 | 2.68× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,302.5 | 486.0 | 2.68× faster |
| array equiv | 1,024 elements | 1,927.6 | 719.1 | 2.68× faster |
| Output reuse: arcsin | 512 × 3, float64 | 9,242.9 | 3,447.0 | 2.68× faster |
| array equal | 1,024 elements | 1,506.9 | 561.9 | 2.68× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,228.5 | 457.5 | 2.69× faster |
| flip | 3 elements | 415.9 | 154.8 | 2.69× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 725.5 | 270.0 | 2.69× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 3,781.0 | 1,403.5 | 2.69× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 19,073.5 | 7,080.0 | 2.69× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,090.0 | 404.5 | 2.69× faster |
| mod | 3 elements | 389.5 | 144.5 | 2.70× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,309.0 | 485.0 | 2.70× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 1,349.0 | 499.5 | 2.70× faster |
| Output reuse: abs | 8 × 3, float64 | 400.0 | 148.0 | 2.70× faster |
| remainder | 3 elements | 389.4 | 144.0 | 2.70× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 17,044.5 | 6,302.0 | 2.70× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 17,007.5 | 6,286.0 | 2.71× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,297.5 | 479.0 | 2.71× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 18,629.0 | 6,875.5 | 2.71× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,457.9 | 537.8 | 2.71× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,292.5 | 1,214.5 | 2.71× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 18,811.5 | 6,935.5 | 2.71× faster |
| Output reuse: isneginf | 512 × 3, float64 | 2,016.3 | 743.3 | 2.71× faster |
| squeeze | 1 × 3 | 286.2 | 105.5 | 2.71× faster |
| count nonzero | 3 elements | 270.5 | 99.6 | 2.72× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 751.0 | 276.5 | 2.72× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 412.2 | 151.5 | 2.72× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,339.0 | 492.0 | 2.72× faster |
| 3D vector absolute value | pre-existing rows | 343.2 | 126.1 | 2.72× faster |
| negative | 3 elements | 344.1 | 126.4 | 2.72× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 1,182.2 | 434.1 | 2.72× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,406.5 | 1,250.5 | 2.72× faster |
| abs | 3 elements | 343.3 | 126.0 | 2.72× faster |
| Output reuse: isfinite | 8 × 3, float64 | 417.7 | 153.2 | 2.73× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 730.0 | 267.5 | 2.73× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,463.2 | 535.6 | 2.73× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,338.5 | 489.5 | 2.73× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,112.0 | 406.5 | 2.74× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,170.0 | 427.5 | 2.74× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 22,746.0 | 8,304.5 | 2.74× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,387.5 | 2,331.5 | 2.74× faster |
| absolute | 3 elements | 343.1 | 125.2 | 2.74× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,348.5 | 492.0 | 2.74× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,095.5 | 1,128.5 | 2.74× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 23,999.5 | 8,745.5 | 2.74× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,399.0 | 2,325.5 | 2.75× faster |
| Output reuse: log1p | 512 × 3, float64 | 12,870.8 | 4,675.3 | 2.75× faster |
| expm1 | 1,024 elements | 7,480.3 | 2,716.0 | 2.75× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 3,822.5 | 1,386.5 | 2.76× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,388.5 | 2,317.0 | 2.76× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 735.0 | 266.5 | 2.76× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 4,084.0 | 1,480.5 | 2.76× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,099.0 | 398.0 | 2.76× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,373.0 | 1,581.5 | 2.77× faster |
| arccos | 1,024 elements | 6,322.6 | 2,284.4 | 2.77× faster |
| vector norm: ord=0, axis=0 | 512 elements | 3,207.3 | 1,158.3 | 2.77× faster |
| 2D vector absolute value | pre-existing rows | 343.0 | 123.8 | 2.77× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 708.0 | 255.5 | 2.77× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 19,073.0 | 6,881.5 | 2.77× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,393.5 | 502.5 | 2.77× faster |
| integer true divide | 3 elements, int64 | 807.2 | 290.8 | 2.78× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 1,109.0 | 399.5 | 2.78× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 3,401.0 | 1,223.0 | 2.78× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,492.6 | 536.0 | 2.78× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,379.0 | 1,572.0 | 2.79× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,480.5 | 1,608.0 | 2.79× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,314.0 | 2,266.0 | 2.79× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 1,090.5 | 391.0 | 2.79× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,473.0 | 1,603.0 | 2.79× faster |
| Output reuse: fabs | 8 × 3, float64 | 417.5 | 149.6 | 2.79× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,351.5 | 484.0 | 2.79× faster |
| dot | 1,024 elements | 649.0 | 232.3 | 2.79× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,464.0 | 524.0 | 2.79× faster |
| operator.matmul | 1,024 elements | 824.5 | 295.0 | 2.79× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,322.0 | 473.0 | 2.79× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 706.0 | 252.5 | 2.80× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,549.5 | 1,627.0 | 2.80× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 776.5 | 277.5 | 2.80× faster |
| sort | 3 elements, non-monotonic | 800.6 | 285.4 | 2.81× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,362.0 | 485.5 | 2.81× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,249.0 | 445.0 | 2.81× faster |
| arange | 3 elements | 374.5 | 133.4 | 2.81× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,853.5 | 660.1 | 2.81× faster |
| in-place floor divide | 3 elements | 906.0 | 322.5 | 2.81× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 1,082.0 | 385.0 | 2.81× faster |
| diag | 3 elements | 977.8 | 347.3 | 2.82× faster |
| vstack | 3 elements | 1,788.0 | 634.9 | 2.82× faster |
| variable-count repeat | 512 elements, float64, reversed | 15,354.0 | 5,441.0 | 2.82× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,115.0 | 395.0 | 2.82× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,376.0 | 1,547.5 | 2.83× faster |
| Output reuse: isinf | 8 × 3, float64 | 412.8 | 145.9 | 2.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,405.5 | 496.5 | 2.83× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,329.0 | 469.0 | 2.83× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,341.5 | 1,531.0 | 2.84× faster |
| variable-count repeat | 512 elements, int64, reversed | 15,294.0 | 5,393.0 | 2.84× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,336.0 | 1,528.5 | 2.84× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 8,032.5 | 2,831.0 | 2.84× faster |
| Output reuse: hypot | 8 × 3, float64 | 847.7 | 298.4 | 2.84× faster |
| Arguments: take wrap | 8 × 3, float64 | 985.1 | 346.5 | 2.84× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,462.2 | 514.3 | 2.84× faster |
| around.decimals | 1,024 elements | 3,603.1 | 1,267.3 | 2.84× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 4,358.0 | 1,532.0 | 2.84× faster |
| operator.right shift | 1,024 elements | 860.0 | 302.2 | 2.85× faster |
| Arguments: stack axis | 8 × 3, float64 | 2,265.7 | 795.1 | 2.85× faster |
| column stack | 3 elements | 1,627.2 | 570.6 | 2.85× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,261.0 | 442.0 | 2.85× faster |
| arange | 1,024 elements | 682.6 | 239.0 | 2.86× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,532.0 | 1,586.0 | 2.86× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,366.5 | 478.0 | 2.86× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,390.0 | 1,535.0 | 2.86× faster |
| linspace: dtype=int64 | 512 samples | 6,898.5 | 2,412.0 | 2.86× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,343.5 | 469.5 | 2.86× faster |
| integer divide | 3 elements, int64 | 832.9 | 291.0 | 2.86× faster |
| fliplr | 1,024 elements | 350.7 | 122.5 | 2.86× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 2,024.5 | 707.0 | 2.86× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 4,465.5 | 1,558.5 | 2.87× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,515.0 | 1,573.5 | 2.87× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,392.5 | 1,530.5 | 2.87× faster |
| Output reuse: arccos | 512 × 3, float64 | 9,526.4 | 3,318.2 | 2.87× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,114.5 | 388.0 | 2.87× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 12,839.0 | 4,469.5 | 2.87× faster |
| stack | 1,024 elements | 2,592.3 | 902.0 | 2.87× faster |
| minimum | 1,024 elements | 738.9 | 257.0 | 2.88× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,271.0 | 441.5 | 2.88× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 13,001.5 | 4,516.0 | 2.88× faster |
| Arguments: take clip | 8 × 3, float64 | 985.0 | 341.9 | 2.88× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,140.5 | 1,090.0 | 2.88× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,401.0 | 486.0 | 2.88× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,290.0 | 1,488.0 | 2.88× faster |
| integer operator.negative | 3 elements, int64 | 375.7 | 130.3 | 2.88× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,836.0 | 1,325.5 | 2.89× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,229.5 | 424.5 | 2.90× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,277.5 | 441.0 | 2.90× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 7,987.0 | 2,756.0 | 2.90× faster |
| fliplr | 3 elements | 352.8 | 121.7 | 2.90× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,421.5 | 1,524.0 | 2.90× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 596.4 | 205.2 | 2.91× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,262.0 | 434.0 | 2.91× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 3,700.0 | 1,271.0 | 2.91× faster |
| variable-count repeat | 512 elements, int64, contiguous | 14,940.0 | 5,124.5 | 2.92× faster |
| integer operator.positive | 3 elements, int64 | 370.7 | 127.1 | 2.92× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,260.0 | 432.0 | 2.92× faster |
| variable-count repeat | 512 elements, float64, contiguous | 15,153.5 | 5,194.5 | 2.92× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,726.0 | 1,275.5 | 2.92× faster |
| vecdot | 1,024 elements | 786.2 | 268.9 | 2.92× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,297.0 | 443.5 | 2.92× faster |
| Arguments: reshape copy | 8 × 3, float64 | 1,054.3 | 360.5 | 2.92× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,234.5 | 422.0 | 2.93× faster |
| round.decimals | 1,024 elements | 3,657.2 | 1,249.9 | 2.93× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,347.0 | 460.0 | 2.93× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,864.5 | 1,318.0 | 2.93× faster |
| broadcast arrays | 1,024 elements | 1,054.0 | 359.0 | 2.94× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,101.0 | 375.0 | 2.94× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,408.0 | 820.0 | 2.94× faster |
| random.rand | 3 elements | 521.9 | 177.7 | 2.94× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,568.5 | 1,895.5 | 2.94× faster |
| broadcast arrays | 3 elements | 1,054.6 | 358.7 | 2.94× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,646.5 | 1,920.0 | 2.94× faster |
| integer operator.invert | 3 elements, int64 | 377.4 | 128.3 | 2.94× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,331.5 | 452.5 | 2.94× faster |
| 3D vector unary plus | pre-existing rows | 378.5 | 128.5 | 2.95× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,579.0 | 1,215.0 | 2.95× faster |
| sign | 1,024 elements | 1,206.9 | 409.4 | 2.95× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,046.5 | 1,033.0 | 2.95× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,435.2 | 485.7 | 2.95× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 17,936.5 | 6,063.0 | 2.96× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,657.5 | 1,235.0 | 2.96× faster |
| flatnonzero | 3 elements | 886.1 | 299.2 | 2.96× faster |
| 2D vector unary plus | pre-existing rows | 378.6 | 127.8 | 2.96× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,245.0 | 420.0 | 2.96× faster |
| Output reuse: isposinf | 512 × 3, float64 | 2,495.1 | 840.5 | 2.97× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,742.0 | 1,260.5 | 2.97× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,769.5 | 1,269.5 | 2.97× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,648.0 | 1,228.0 | 2.97× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 4,542.0 | 1,527.0 | 2.97× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 17,870.5 | 6,005.5 | 2.98× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,282.5 | 1,438.5 | 2.98× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,484.5 | 2,176.5 | 2.98× faster |
| integer positive | 1,024 elements, int64 | 583.1 | 195.7 | 2.98× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,647.5 | 1,224.0 | 2.98× faster |
| inner | 1,024 elements | 852.9 | 286.1 | 2.98× faster |
| integer operator.true divide | 3 elements, int64 | 827.9 | 277.3 | 2.99× faster |
| diag | 32 elements | 1,349.6 | 451.9 | 2.99× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 4,587.0 | 1,535.5 | 2.99× faster |
| Arguments: clip bounds | 512 × 3, float64 | 2,473.5 | 828.0 | 2.99× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 4,022.0 | 1,345.5 | 2.99× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,792.5 | 1,268.5 | 2.99× faster |
| ptp | 1,024 elements | 2,381.3 | 795.7 | 2.99× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,341.5 | 448.0 | 2.99× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,743.5 | 1,918.0 | 2.99× faster |
| squared length | 1,024 elements | 679.5 | 226.7 | 3.00× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,348.0 | 1,783.0 | 3.00× faster |
| linspace: dtype=bool | 512 samples | 6,292.8 | 2,094.8 | 3.00× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,353.0 | 1,781.0 | 3.01× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 3,698.0 | 1,229.0 | 3.01× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,267.5 | 421.0 | 3.01× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,331.5 | 441.0 | 3.02× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,362.5 | 451.0 | 3.02× faster |
| integer operator.absolute | 3 elements, int64 | 374.4 | 123.9 | 3.02× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,808.0 | 1,259.5 | 3.02× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,298.0 | 429.0 | 3.03× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,333.0 | 440.5 | 3.03× faster |
| linspace: dtype=float64 | 512 samples | 5,685.6 | 1,878.2 | 3.03× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,334.5 | 440.5 | 3.03× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,578.5 | 2,170.0 | 3.03× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,351.0 | 445.5 | 3.03× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,634.5 | 1,528.0 | 3.03× faster |
| distance | 1,024 elements | 2,294.9 | 755.8 | 3.04× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,873.5 | 1,604.0 | 3.04× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,999.0 | 1,645.0 | 3.04× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,878.5 | 1,275.5 | 3.04× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 2,256.8 | 740.8 | 3.05× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 4,433.5 | 1,455.0 | 3.05× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 21,618.5 | 7,093.0 | 3.05× faster |
| isneginf | 1,024 elements | 1,763.2 | 577.4 | 3.05× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 21,430.0 | 7,012.0 | 3.06× faster |
| Output reuse: clip | 8 × 3, float64 | 1,836.2 | 600.7 | 3.06× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,301.5 | 425.5 | 3.06× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,388.5 | 453.5 | 3.06× faster |
| Arguments: unique equal nan | 512 elements | 11,119.2 | 3,630.6 | 3.06× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,300.2 | 424.3 | 3.06× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 3,554.0 | 1,159.0 | 3.07× faster |
| Output reuse: sign | 512 × 3, float64 | 1,742.3 | 567.8 | 3.07× faster |
| bool | scalar 1,024 | 256.3 | 83.5 | 3.07× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,793.0 | 1,235.5 | 3.07× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,336.5 | 435.0 | 3.07× faster |
| bool | scalar 3 | 256.6 | 83.5 | 3.07× faster |
| argmin | 1,024 elements | 1,138.1 | 370.3 | 3.07× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 1,115.8 | 362.3 | 3.08× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,145.5 | 371.5 | 3.08× faster |
| left shift | 1,024 elements | 688.6 | 223.2 | 3.09× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 4,460.0 | 1,445.5 | 3.09× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 3,626.0 | 1,174.5 | 3.09× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,349.5 | 437.0 | 3.09× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,545.5 | 1,471.0 | 3.09× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 4,391.0 | 1,420.0 | 3.09× faster |
| Arguments: clip aliases | 512 × 3, float64 | 2,937.2 | 949.6 | 3.09× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,450.0 | 1,758.5 | 3.10× faster |
| array equal | 3 elements | 1,185.0 | 382.0 | 3.10× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 4,332.5 | 1,394.5 | 3.11× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,402.5 | 451.0 | 3.11× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,886.4 | 605.3 | 3.12× faster |
| array equiv | 3 elements | 1,545.5 | 495.5 | 3.12× faster |
| eye | 2 × 2 | 1,029.7 | 329.9 | 3.12× faster |
| fmin.different | 3 elements | 404.0 | 129.3 | 3.12× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 820.5 | 262.5 | 3.13× faster |
| Array method: prod | 1,024 elements | 1,711.4 | 547.3 | 3.13× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,849.0 | 1,549.5 | 3.13× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 7,025.8 | 2,241.1 | 3.13× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 378.7 | 120.7 | 3.14× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,067.5 | 1,295.5 | 3.14× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,875.0 | 1,234.0 | 3.14× faster |
| Arguments: index range | 512 × 3, float64 | 27,020.2 | 8,579.0 | 3.15× faster |
| Output reuse: round | 512 × 3, float64 | 1,414.1 | 448.7 | 3.15× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,338.5 | 424.5 | 3.15× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,349.0 | 427.5 | 3.16× faster |
| Output reuse: floor divide | 512 × 3, float64 | 13,672.4 | 4,329.3 | 3.16× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,330.5 | 420.0 | 3.17× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,313.5 | 414.5 | 3.17× faster |
| nanmin | 1,024 elements, finite/NaN | 2,825.4 | 890.8 | 3.17× faster |
| Output reuse: divmod | 512 × 3, float64 | 14,882.0 | 4,689.1 | 3.17× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 2,799.7 | 879.5 | 3.18× faster |
| ix  | 1,024 elements | 1,935.7 | 607.6 | 3.19× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 2,259.1 | 708.6 | 3.19× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,341.0 | 420.5 | 3.19× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 18,300.5 | 5,737.0 | 3.19× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 18,309.0 | 5,732.5 | 3.19× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 3,767.5 | 1,179.5 | 3.19× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,958.0 | 1,239.0 | 3.19× faster |
| ix  | 3 elements | 1,925.3 | 602.2 | 3.20× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,399.5 | 437.5 | 3.20× faster |
| in-place power | 3 elements | 451.5 | 141.0 | 3.20× faster |
| Array method: prod | 3 elements | 669.9 | 209.2 | 3.20× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 691.3 | 215.8 | 3.20× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 3,653.0 | 1,139.5 | 3.21× faster |
| Array method: sum | 1,024 elements | 786.3 | 244.9 | 3.21× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,899.5 | 1,214.5 | 3.21× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,017.5 | 1,251.0 | 3.21× faster |
| all | 1,024 elements | 2,024.3 | 630.3 | 3.21× faster |
| degrees | 1,024 elements | 1,735.2 | 539.1 | 3.22× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 1,168.2 | 362.6 | 3.22× faster |
| nanmax | 1,024 elements, finite/NaN | 2,932.2 | 909.4 | 3.22× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 803.5 | 249.0 | 3.23× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,789.0 | 1,482.5 | 3.23× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 2,864.9 | 886.2 | 3.23× faster |
| Output reuse: expm1 | 512 × 3, float64 | 11,571.0 | 3,569.9 | 3.24× faster |
| diff | 3 elements | 1,702.8 | 524.4 | 3.25× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 1,057.0 | 325.5 | 3.25× faster |
| Arguments: searchsorted right | 512 elements | 986.5 | 303.5 | 3.25× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 687.5 | 211.5 | 3.25× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 2,060.0 | 633.5 | 3.25× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,859.0 | 1,186.5 | 3.25× faster |
| Output reuse: fmax | 8 × 3, float64 | 686.1 | 210.7 | 3.26× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 3,524.9 | 1,081.4 | 3.26× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 1,041.5 | 319.5 | 3.26× faster |
| Output reuse: fmin | 8 × 3, float64 | 694.4 | 212.9 | 3.26× faster |
| log10 | 1,024 elements | 9,368.1 | 2,871.2 | 3.26× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,922.0 | 588.4 | 3.27× faster |
| stack | 3 elements | 1,766.3 | 540.4 | 3.27× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,705.0 | 1,133.5 | 3.27× faster |
| cumsum | 1,024 elements | 3,842.8 | 1,174.4 | 3.27× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,341.0 | 408.5 | 3.28× faster |
| Array protocol: contains | 1,024 int64 elements | 1,803.7 | 549.3 | 3.28× faster |
| Output reuse: minimum | 512 × 3, float64 | 1,438.5 | 438.0 | 3.28× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,195.5 | 363.5 | 3.29× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,369.5 | 415.5 | 3.30× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 3,812.0 | 1,156.0 | 3.30× faster |
| rad2deg | 1,024 elements | 1,764.4 | 534.8 | 3.30× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,350.0 | 409.0 | 3.30× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,353.5 | 409.5 | 3.31× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,640.0 | 1,403.0 | 3.31× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,779.0 | 1,141.0 | 3.31× faster |
| Array method: any | 3 elements | 1,107.4 | 334.3 | 3.31× faster |
| moveaxis | 16 × 64 | 2,140.5 | 646.1 | 3.31× faster |
| Output reuse: maximum | 512 × 3, float64 | 1,438.2 | 432.8 | 3.32× faster |
| Output reuse: fmax | 512 × 3, float64 | 1,421.2 | 427.3 | 3.33× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 3,970.0 | 1,193.5 | 3.33× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,170.5 | 1,251.5 | 3.33× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 3,915.5 | 1,172.0 | 3.34× faster |
| sum method: out | 8 × 4 × 3, float64 | 1,807.6 | 540.4 | 3.34× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 3,677.8 | 1,098.7 | 3.35× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,800.5 | 1,434.0 | 3.35× faster |
| moveaxis | 1 × 3 | 2,163.6 | 645.1 | 3.35× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,557.0 | 1,355.5 | 3.36× faster |
| in-place left shift | 1,024 elements | 1,202.0 | 357.5 | 3.36× faster |
| integer operator.positive | 1,024 elements, int64 | 649.7 | 193.2 | 3.36× faster |
| take | 3 elements | 857.4 | 254.6 | 3.37× faster |
| Array protocol: reversed | 1,024 int64 elements | 26,475.5 | 7,857.7 | 3.37× faster |
| Output reuse: fmin | 512 × 3, float64 | 1,442.9 | 427.9 | 3.37× faster |
| Output reuse: argmax | 8 × 3, float64 | 907.6 | 268.8 | 3.38× faster |
| 3D vector negation | pre-existing rows | 385.6 | 114.1 | 3.38× faster |
| 2D vector negation | pre-existing rows | 385.5 | 113.8 | 3.39× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,474.0 | 1,319.5 | 3.39× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 18,499.0 | 5,451.0 | 3.39× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 1,128.4 | 332.4 | 3.39× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,799.0 | 1,412.5 | 3.40× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 829.4 | 244.0 | 3.40× faster |
| Output reuse: degrees | 512 × 3, float64 | 2,424.4 | 712.8 | 3.40× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,954.0 | 1,162.5 | 3.40× faster |
| trace | 32 × 32 | 1,053.8 | 309.7 | 3.40× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,509.0 | 1,321.5 | 3.41× faster |
| Output reuse: stack | 8 × 3, float64 | 2,221.6 | 650.1 | 3.42× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,545.0 | 1,329.5 | 3.42× faster |
| Output reuse: ptp | 8 × 3, float64 | 3,131.8 | 915.6 | 3.42× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 12,525.0 | 3,660.5 | 3.42× faster |
| Output reuse: log10 | 512 × 3, float64 | 13,657.7 | 3,987.4 | 3.43× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 719.1 | 209.7 | 3.43× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 6,145.5 | 1,789.5 | 3.43× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 11,627.5 | 3,379.5 | 3.44× faster |
| isposinf | 1,024 elements | 2,213.8 | 643.4 | 3.44× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 6,207.5 | 1,804.0 | 3.44× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 2,474.3 | 718.5 | 3.44× faster |
| operator.left shift | 1,024 elements | 757.1 | 219.5 | 3.45× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,142.0 | 1,200.5 | 3.45× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 11,764.0 | 3,400.0 | 3.46× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,424.5 | 1,277.5 | 3.46× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 12,629.5 | 3,646.0 | 3.46× faster |
| where(condition): 2d | 512 × 2 | 5,481.9 | 1,582.1 | 3.46× faster |
| hstack | 1,024 elements | 1,885.1 | 542.6 | 3.47× faster |
| Output reuse: greater | 8 × 3, float64 | 657.8 | 189.3 | 3.47× faster |
| Output reuse: argmin | 8 × 3, float64 | 901.1 | 259.1 | 3.48× faster |
| rollaxis | 16 × 64 | 626.8 | 179.9 | 3.48× faster |
| eye | 32 × 32 | 1,474.9 | 423.1 | 3.49× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 21,071.0 | 6,043.5 | 3.49× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 9,449.1 | 2,708.4 | 3.49× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 11,480.0 | 3,288.5 | 3.49× faster |
| Array method: max | 3 elements | 563.4 | 161.1 | 3.50× faster |
| linspace: retstep=True | 512 samples | 5,385.7 | 1,537.3 | 3.50× faster |
| Array method: min | 3 elements | 566.9 | 161.7 | 3.51× faster |
| cross | 1,024 × 3 | 22,609.6 | 6,447.1 | 3.51× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,246.0 | 354.5 | 3.51× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,444.5 | 410.5 | 3.52× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 6,324.5 | 1,797.0 | 3.52× faster |
| linalg.norm | 1,024 elements | 1,126.8 | 319.2 | 3.53× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,468.5 | 415.5 | 3.53× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,534.0 | 1,280.5 | 3.54× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 27,575.0 | 7,787.5 | 3.54× faster |
| logical or | 1,024 elements | 1,591.7 | 449.1 | 3.54× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,538.5 | 1,280.5 | 3.54× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,503.5 | 1,268.5 | 3.55× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 5,037.5 | 1,416.5 | 3.56× faster |
| Output reuse: copysign | 8 × 3, float64 | 663.6 | 185.9 | 3.57× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,606.5 | 1,569.5 | 3.57× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 12,508.5 | 3,501.0 | 3.57× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 20,021.5 | 5,596.0 | 3.58× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,290.5 | 360.5 | 3.58× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 20,122.0 | 5,620.0 | 3.58× faster |
| ravel multi index | 3 elements | 946.1 | 264.1 | 3.58× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,158.0 | 323.0 | 3.59× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 11,795.0 | 3,282.5 | 3.59× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,477.0 | 1,524.0 | 3.59× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 21,698.0 | 6,037.5 | 3.59× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 11,551.5 | 3,210.5 | 3.60× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,190.0 | 608.5 | 3.60× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,561.5 | 1,267.0 | 3.60× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 2,511.5 | 696.5 | 3.61× faster |
| rollaxis | 1 × 3 | 629.2 | 174.4 | 3.61× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,428.5 | 395.0 | 3.62× faster |
| trace | 1 × 3 | 1,050.2 | 289.2 | 3.63× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 12,720.0 | 3,502.5 | 3.63× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 19,131.5 | 5,266.5 | 3.63× faster |
| sin out | 512 elements | 4,087.8 | 1,125.0 | 3.63× faster |
| 2D vector addition | indexed row, tuple as right operand | 828.2 | 227.8 | 3.64× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,685.0 | 1,563.5 | 3.64× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,551.5 | 1,249.0 | 3.64× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 3,640.4 | 998.9 | 3.64× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 5,026.5 | 1,378.0 | 3.65× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 4,975.5 | 1,364.0 | 3.65× faster |
| Arguments: fromiter count | 512 Python integers | 10,335.3 | 2,832.5 | 3.65× faster |
| Output reuse: cos | 512 × 3, float64 | 10,724.5 | 2,934.1 | 3.66× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 11,693.5 | 3,199.0 | 3.66× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 3,245.0 | 887.2 | 3.66× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 6,297.5 | 1,721.0 | 3.66× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 3,686.2 | 1,006.5 | 3.66× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 11,946.0 | 3,260.0 | 3.66× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,576.5 | 1,248.5 | 3.67× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,525.0 | 1,233.0 | 3.67× faster |
| sin | 1,024 elements | 6,927.2 | 1,887.3 | 3.67× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,626.5 | 1,532.5 | 3.67× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,570.0 | 1,243.5 | 3.68× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 21,800.0 | 5,927.5 | 3.68× faster |
| Arguments: index range | 8 × 3, float64 | 2,244.2 | 610.1 | 3.68× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,624.0 | 1,525.5 | 3.69× faster |
| bincount | 1,024 elements | 1,288.3 | 348.8 | 3.69× faster |
| Output reuse: minimum | 8 × 3, float64 | 688.3 | 186.1 | 3.70× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,574.0 | 1,236.0 | 3.70× faster |
| around | 1,024 elements | 1,346.4 | 363.7 | 3.70× faster |
| linspace: endpoint=False | 512 samples | 4,689.4 | 1,264.7 | 3.71× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 10,997.5 | 2,951.5 | 3.73× faster |
| Output reuse: maximum | 8 × 3, float64 | 695.6 | 186.0 | 3.74× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 12,064.0 | 3,225.5 | 3.74× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 11,812.0 | 3,156.0 | 3.74× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 11,197.5 | 2,987.0 | 3.75× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 830.0 | 221.2 | 3.75× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,362.0 | 628.5 | 3.76× faster |
| Arguments: index tuple | 8 × 3, float64 | 1,680.3 | 446.6 | 3.76× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 2,237.9 | 594.7 | 3.76× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,410.5 | 640.5 | 3.76× faster |
| cos | 1,024 elements | 7,609.5 | 2,021.2 | 3.76× faster |
| 3D vector addition | indexed row, tuple as right operand | 862.7 | 229.1 | 3.77× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 10,942.5 | 2,897.0 | 3.78× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 13,399.5 | 3,541.0 | 3.78× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,663.5 | 1,496.5 | 3.78× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,497.0 | 1,188.0 | 3.79× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,075.0 | 547.5 | 3.79× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,914.5 | 1,296.0 | 3.79× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,273.0 | 335.5 | 3.79× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,209.5 | 318.5 | 3.80× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 19,796.0 | 5,210.5 | 3.80× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,321.5 | 611.0 | 3.80× faster |
| Array protocol: iter | 1,024 int64 elements | 29,104.7 | 7,657.0 | 3.80× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 1,216.1 | 319.9 | 3.80× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,640.5 | 1,482.0 | 3.81× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 12,994.0 | 3,408.9 | 3.81× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,375.5 | 623.0 | 3.81× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 1,547.0 | 405.0 | 3.82× faster |
| fromiter | 1,024 elements | 19,849.7 | 5,196.2 | 3.82× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 28,323.0 | 7,413.5 | 3.82× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,825.5 | 1,263.0 | 3.82× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,250.5 | 589.0 | 3.82× faster |
| Output reuse: sum | 512 × 3, float64 | 8,852.5 | 2,316.7 | 3.82× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 816.0 | 213.0 | 3.83× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,808.5 | 1,516.0 | 3.83× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,409.5 | 628.5 | 3.83× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 12,098.5 | 3,155.0 | 3.83× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 849.8 | 221.5 | 3.84× faster |
| expand dims | 1,024 elements | 1,287.2 | 335.5 | 3.84× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 13,583.0 | 3,538.0 | 3.84× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 848.8 | 221.0 | 3.84× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,833.0 | 995.5 | 3.85× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 1,238.8 | 321.7 | 3.85× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 11,105.5 | 2,881.0 | 3.85× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,104.0 | 545.5 | 3.86× faster |
| 2D vector addition | indexed row, tuple as left operand | 850.5 | 220.5 | 3.86× faster |
| Output reuse: greater equal | 8 × 3, float64 | 664.6 | 172.3 | 3.86× faster |
| Output reuse: positive | 512 × 3, float64 | 1,049.8 | 272.0 | 3.86× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 864.0 | 223.8 | 3.86× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,364.0 | 612.0 | 3.86× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 1,995.5 | 516.5 | 3.86× faster |
| argwhere | 1,024 elements | 5,306.4 | 1,372.9 | 3.87× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,909.0 | 1,009.0 | 3.87× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 10,954.0 | 2,826.0 | 3.88× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 843.2 | 217.3 | 3.88× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 852.2 | 219.6 | 3.88× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 859.4 | 220.9 | 3.89× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,647.5 | 1,194.0 | 3.89× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,261.5 | 581.0 | 3.89× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 5,116.5 | 1,314.0 | 3.89× faster |
| outer | 1,024 elements | 12,078.2 | 3,098.1 | 3.90× faster |
| Output reuse: tan | 512 × 3, float64 | 11,257.6 | 2,886.8 | 3.90× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,996.5 | 1,279.5 | 3.91× faster |
| expand dims | 3 elements | 1,309.5 | 335.3 | 3.91× faster |
| intp | scalar 1,024 | 319.1 | 81.5 | 3.92× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,765.0 | 1,472.0 | 3.92× faster |
| in-place bitwise and | 1,024 elements | 1,108.5 | 283.0 | 3.92× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,902.0 | 996.0 | 3.92× faster |
| Output reuse: sin | 512 × 3, float64 | 10,657.8 | 2,720.1 | 3.92× faster |
| intp | scalar 3 | 319.0 | 81.3 | 3.92× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 2,391.0 | 608.5 | 3.93× faster |
| Output reuse: not equal | 8 × 3, float64 | 668.5 | 170.1 | 3.93× faster |
| int64 | scalar 1,024 | 322.9 | 82.1 | 3.93× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 4,914.5 | 1,249.0 | 3.93× faster |
| meshgrid | two 32-element vectors | 11,376.0 | 2,889.9 | 3.94× faster |
| Arguments: index tuple | 512 × 3, float64 | 1,693.8 | 430.0 | 3.94× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,289.0 | 581.0 | 3.94× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 12,809.5 | 3,251.0 | 3.94× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 23,774.0 | 6,021.5 | 3.95× faster |
| Output reuse: equal | 8 × 3, float64 | 680.7 | 172.3 | 3.95× faster |
| Arguments: searchsorted right | 8 elements | 957.5 | 242.3 | 3.95× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 882.6 | 223.1 | 3.96× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 11,476.0 | 2,900.5 | 3.96× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,840.5 | 970.5 | 3.96× faster |
| identity | 2 × 2 | 1,420.3 | 358.7 | 3.96× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,311.5 | 583.5 | 3.96× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 883.9 | 223.0 | 3.96× faster |
| Output reuse: less | 8 × 3, float64 | 670.3 | 169.0 | 3.97× faster |
| 3D vector addition | indexed row, tuple as left operand | 883.8 | 222.8 | 3.97× faster |
| broadcast shapes | 3 elements | 1,092.3 | 275.3 | 3.97× faster |
| Output reuse: logical not | 512 × 3, float64 | 1,513.5 | 380.7 | 3.98× faster |
| int64 | scalar 3 | 323.3 | 81.3 | 3.98× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 12,826.5 | 3,222.0 | 3.98× faster |
| Output reuse: less equal | 8 × 3, float64 | 656.9 | 165.0 | 3.98× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 13,658.5 | 3,430.5 | 3.98× faster |
| in-place bitwise xor | 1,024 elements | 1,143.0 | 287.0 | 3.98× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,562.5 | 1,647.5 | 3.98× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,013.0 | 1,258.0 | 3.98× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,045.5 | 512.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,347.5 | 587.5 | 4.00× faster |
| round | 1,024 elements | 1,293.6 | 323.7 | 4.00× faster |
| clip | 1,024 elements | 2,272.9 | 568.4 | 4.00× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 13,764.5 | 3,441.5 | 4.00× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 21,159.0 | 5,284.0 | 4.00× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,115.5 | 528.0 | 4.01× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 21,314.5 | 5,317.0 | 4.01× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,423.5 | 604.5 | 4.01× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,266.5 | 565.0 | 4.01× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 3,251.5 | 810.5 | 4.01× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 12,665.0 | 3,156.5 | 4.01× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,481.5 | 1,614.0 | 4.02× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,986.0 | 1,241.5 | 4.02× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,318.0 | 576.5 | 4.02× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,025.0 | 1,249.0 | 4.02× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 21,498.0 | 5,342.5 | 4.02× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,439.5 | 605.5 | 4.03× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,257.0 | 560.0 | 4.03× faster |
| broadcast shapes | 1,024 elements | 1,114.9 | 276.6 | 4.03× faster |
| Array method: any | 1,024 elements | 1,373.0 | 340.4 | 4.03× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,372.5 | 588.0 | 4.03× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,194.5 | 543.0 | 4.04× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,703.0 | 1,410.0 | 4.04× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 19,785.0 | 4,883.5 | 4.05× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,336.5 | 576.5 | 4.05× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,047.0 | 1,245.0 | 4.05× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,446.0 | 356.5 | 4.06× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,417.0 | 595.0 | 4.06× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 872.6 | 214.4 | 4.07× faster |
| tan | 1,024 elements | 8,163.9 | 2,005.8 | 4.07× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 1,156.5 | 284.0 | 4.07× faster |
| radians | 1,024 elements | 1,742.5 | 427.9 | 4.07× faster |
| Output reuse: copysign | 512 × 3, float64 | 1,929.7 | 473.3 | 4.08× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,097.0 | 269.0 | 4.08× faster |
| positive | 1,024 elements | 831.2 | 203.6 | 4.08× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,302.0 | 563.5 | 4.09× faster |
| Output reuse: radians | 512 × 3, float64 | 2,427.6 | 593.1 | 4.09× faster |
| Arguments: ones like shape | 8 × 3, float64 | 1,176.1 | 286.5 | 4.11× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 2,844.8 | 692.9 | 4.11× faster |
| ones | 1,024 elements | 1,060.5 | 258.3 | 4.11× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,499.5 | 364.5 | 4.11× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,115.5 | 514.0 | 4.12× faster |
| Arguments: full like shape | 8 × 3, float64 | 1,181.7 | 286.9 | 4.12× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 2,224.5 | 540.0 | 4.12× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 12,849.5 | 3,119.0 | 4.12× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,046.0 | 1,224.5 | 4.12× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 4,991.5 | 1,211.0 | 4.12× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 22,046.5 | 5,341.0 | 4.13× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,403.5 | 340.0 | 4.13× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 830.0 | 201.0 | 4.13× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,119.5 | 271.0 | 4.13× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 5,501.5 | 1,331.5 | 4.13× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,325.0 | 320.5 | 4.13× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 6,716.5 | 1,624.0 | 4.14× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,371.5 | 331.5 | 4.14× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 828.5 | 200.0 | 4.14× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 21,499.0 | 5,185.0 | 4.15× faster |
| deg2rad | 1,024 elements | 1,755.1 | 423.2 | 4.15× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 7,556.0 | 1,821.5 | 4.15× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,367.0 | 570.5 | 4.15× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,710.0 | 412.0 | 4.15× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 4,179.5 | 1,006.5 | 4.15× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,764.0 | 906.0 | 4.15× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,127.0 | 271.0 | 4.16× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,929.0 | 944.5 | 4.16× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,349.0 | 564.5 | 4.16× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,111.5 | 267.0 | 4.16× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,134.0 | 512.5 | 4.16× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 21,564.0 | 5,178.0 | 4.16× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,296.5 | 1,271.5 | 4.17× faster |
| Array protocol: iter | 3 int64 elements | 583.6 | 139.8 | 4.17× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,271.5 | 544.0 | 4.18× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,427.5 | 580.5 | 4.18× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,138.5 | 511.0 | 4.18× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 5,520.0 | 1,319.0 | 4.18× faster |
| Output reuse: right shift | 8 × 3, int64 | 768.2 | 183.4 | 4.19× faster |
| identity | 32 × 32 | 1,892.9 | 451.8 | 4.19× faster |
| full like | 3 elements | 902.6 | 215.3 | 4.19× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,106.5 | 263.5 | 4.20× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 3,315.2 | 788.5 | 4.20× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,475.0 | 350.5 | 4.21× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,334.0 | 554.0 | 4.21× faster |
| amax | 1,024 elements | 1,466.5 | 347.8 | 4.22× faster |
| in-place bitwise or | 1,024 elements | 1,119.0 | 265.0 | 4.22× faster |
| amin | 1,024 elements | 1,478.7 | 349.8 | 4.23× faster |
| full | 3 elements | 719.5 | 169.7 | 4.24× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,408.5 | 568.0 | 4.24× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,429.0 | 337.0 | 4.24× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,321.0 | 547.0 | 4.24× faster |
| fabs | 1,024 elements | 1,780.3 | 419.1 | 4.25× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,281.5 | 537.0 | 4.25× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,084.0 | 255.0 | 4.25× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 923.5 | 217.0 | 4.26× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 21,168.5 | 4,974.0 | 4.26× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,202.5 | 282.5 | 4.26× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,194.5 | 514.5 | 4.27× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,088.0 | 489.5 | 4.27× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,563.5 | 600.0 | 4.27× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,472.5 | 344.5 | 4.27× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 2,387.1 | 557.8 | 4.28× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 899.0 | 210.0 | 4.28× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,438.5 | 336.0 | 4.28× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 2,775.5 | 648.0 | 4.28× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,495.0 | 582.5 | 4.28× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 9,465.6 | 2,208.3 | 4.29× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 2,760.0 | 643.8 | 4.29× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 1,102.0 | 257.0 | 4.29× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,225.0 | 1,217.0 | 4.29× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,462.5 | 573.0 | 4.30× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,441.5 | 1,030.5 | 4.31× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,021.0 | 1,164.0 | 4.31× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,204.0 | 510.5 | 4.32× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,367.5 | 548.0 | 4.32× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 21,647.5 | 5,009.5 | 4.32× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,314.0 | 534.0 | 4.33× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 791.0 | 182.5 | 4.33× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,232.0 | 284.0 | 4.34× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,490.5 | 573.5 | 4.34× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,476.0 | 569.5 | 4.35× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,333.5 | 536.5 | 4.35× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 7,596.5 | 1,746.0 | 4.35× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,453.0 | 563.5 | 4.35× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 4,292.5 | 986.0 | 4.35× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,364.5 | 543.0 | 4.35× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,524.5 | 579.5 | 4.36× faster |
| integer power | 1,024 elements, int64 | 2,354.0 | 540.3 | 4.36× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,093.5 | 250.5 | 4.37× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,637.0 | 1,289.5 | 4.37× faster |
| repeat | 3 elements | 854.1 | 195.3 | 4.37× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,268.5 | 289.5 | 4.38× faster |
| Arguments: prod dtype | 512 × 3, float64 | 9,338.9 | 2,130.6 | 4.38× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,403.5 | 320.0 | 4.39× faster |
| integer pow | 1,024 elements, int64 | 2,362.4 | 538.6 | 4.39× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,420.0 | 551.5 | 4.39× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,260.0 | 515.0 | 4.39× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,376.5 | 541.5 | 4.39× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,330.5 | 530.5 | 4.39× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,120.5 | 255.0 | 4.39× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,234.5 | 507.5 | 4.40× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,206.0 | 273.0 | 4.42× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,673.5 | 604.5 | 4.42× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 3,414.1 | 771.7 | 4.42× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 925.5 | 209.0 | 4.43× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,130.0 | 255.0 | 4.43× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,547.0 | 574.5 | 4.43× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,441.5 | 325.0 | 4.44× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,789.9 | 403.3 | 4.44× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,507.5 | 1,015.0 | 4.44× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 2,163.5 | 487.0 | 4.44× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,417.5 | 319.0 | 4.44× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,422.5 | 320.0 | 4.45× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 2,270.5 | 510.0 | 4.45× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,331.5 | 523.0 | 4.46× faster |
| broadcast to | 3 elements | 2,081.0 | 466.0 | 4.47× faster |
| broadcast to | 1,024 elements | 2,084.3 | 466.1 | 4.47× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 3,364.3 | 751.1 | 4.48× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,424.0 | 540.5 | 4.48× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 5,071.5 | 1,129.5 | 4.49× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 5,569.5 | 1,239.8 | 4.49× faster |
| interp | 1,024 elements | 7,284.6 | 1,621.0 | 4.49× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,494.5 | 555.0 | 4.49× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,529.0 | 562.5 | 4.50× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,816.5 | 1,293.5 | 4.50× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,331.5 | 518.0 | 4.50× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,436.5 | 541.0 | 4.50× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 5,387.5 | 1,195.5 | 4.51× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,553.0 | 566.5 | 4.51× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 5,424.0 | 1,203.0 | 4.51× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,690.5 | 817.5 | 4.51× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,289.5 | 507.0 | 4.52× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 1,124.5 | 249.0 | 4.52× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,122.5 | 248.5 | 4.52× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,335.5 | 517.0 | 4.52× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 5,180.0 | 1,146.5 | 4.52× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,390.5 | 307.5 | 4.52× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 930.5 | 205.4 | 4.53× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,311.0 | 509.0 | 4.54× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,340.5 | 514.5 | 4.55× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 753.0 | 165.3 | 4.56× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 5,724.0 | 1,256.5 | 4.56× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,490.0 | 546.5 | 4.56× faster |
| linalg.det | 32 × 32 | 9,723.3 | 2,133.7 | 4.56× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 6,326.5 | 1,386.0 | 4.56× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,497.0 | 547.0 | 4.56× faster |
| Output reuse: std | 512 × 3, float64 | 29,407.4 | 6,438.9 | 4.57× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,508.5 | 549.0 | 4.57× faster |
| unique: return index | 512 elements | 14,462.3 | 3,165.0 | 4.57× faster |
| vecdot | 3 elements | 708.5 | 155.0 | 4.57× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 5,918.0 | 1,293.5 | 4.58× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,412.0 | 526.5 | 4.58× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,387.0 | 520.5 | 4.59× faster |
| Output reuse: remainder | 512 × 3, float64 | 12,158.9 | 2,647.9 | 4.59× faster |
| 2D vector addition | existing row, tuple as right operand | 698.3 | 151.9 | 4.60× faster |
| integer operator.power | 1,024 elements, int64 | 2,411.7 | 524.1 | 4.60× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 669.1 | 145.3 | 4.60× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 5,486.5 | 1,190.5 | 4.61× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 3,423.7 | 742.3 | 4.61× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 27,104.0 | 5,875.5 | 4.61× faster |
| Output reuse: argmin | 512 × 3, float64 | 4,016.1 | 869.7 | 4.62× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,286.5 | 495.0 | 4.62× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 871.5 | 188.5 | 4.62× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 766.5 | 165.6 | 4.63× faster |
| determinant | 32 × 32 | 9,758.3 | 2,106.9 | 4.63× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,401.5 | 518.5 | 4.63× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,434.5 | 309.5 | 4.63× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,945.0 | 851.0 | 4.64× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 1,125.0 | 242.0 | 4.65× faster |
| Output reuse: left shift | 8 × 3, int64 | 767.6 | 165.0 | 4.65× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,902.5 | 408.6 | 4.66× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,855.5 | 828.0 | 4.66× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 4,322.0 | 927.5 | 4.66× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,075.0 | 874.0 | 4.66× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 5,413.5 | 1,160.5 | 4.66× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 5,176.0 | 1,109.5 | 4.67× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 764.2 | 163.8 | 4.67× faster |
| 2D vector subtraction | existing row, tuple as left operand | 690.2 | 147.8 | 4.67× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 5,152.5 | 1,103.0 | 4.67× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,915.1 | 409.8 | 4.67× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 6,008.5 | 1,285.5 | 4.67× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,569.5 | 549.5 | 4.68× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 27,557.0 | 5,883.5 | 4.68× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,373.0 | 292.5 | 4.69× faster |
| 2D vector addition | existing row, tuple as left operand | 697.6 | 148.6 | 4.69× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 695.6 | 148.1 | 4.70× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 4,171.0 | 888.0 | 4.70× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,655.0 | 565.0 | 4.70× faster |
| where | 3 elements | 821.9 | 174.7 | 4.70× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,294.5 | 487.0 | 4.71× faster |
| ones like | 1,024 elements | 1,402.4 | 297.3 | 4.72× faster |
| outer | 3 elements | 1,663.0 | 352.3 | 4.72× faster |
| count nonzero | 1,024 elements | 784.3 | 165.7 | 4.73× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 5,442.5 | 1,149.5 | 4.73× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,384.5 | 503.5 | 4.74× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 26,134.5 | 5,517.5 | 4.74× faster |
| matmul | 3 elements | 764.9 | 161.4 | 4.74× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 2,487.5 | 524.0 | 4.75× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 696.2 | 146.6 | 4.75× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 5,324.0 | 1,119.0 | 4.76× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 5,418.0 | 1,138.0 | 4.76× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 1,123.0 | 235.5 | 4.77× faster |
| Arguments: diff order axis | 8 × 3, float64 | 3,910.2 | 819.5 | 4.77× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,589.5 | 961.5 | 4.77× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,300.0 | 481.5 | 4.78× faster |
| 2D vector subtraction | existing row, tuple as right operand | 690.7 | 144.5 | 4.78× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,486.0 | 520.0 | 4.78× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,396.0 | 501.0 | 4.78× faster |
| 3D vector addition | existing row, tuple as right operand | 731.2 | 152.6 | 4.79× faster |
| Arguments: std dtype | 512 × 3, float64 | 29,920.6 | 6,243.4 | 4.79× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 26,293.0 | 5,485.0 | 4.79× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 708.4 | 147.7 | 4.80× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,366.0 | 492.5 | 4.80× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,463.0 | 511.5 | 4.82× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,357.0 | 489.0 | 4.82× faster |
| repeat | 1,024 elements | 2,817.3 | 583.3 | 4.83× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,502.0 | 518.0 | 4.83× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,405.5 | 498.0 | 4.83× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 2,279.0 | 471.5 | 4.83× faster |
| 3D vector addition | existing row, tuple as left operand | 726.4 | 150.1 | 4.84× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,418.5 | 499.5 | 4.84× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,362.5 | 487.5 | 4.85× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 5,330.0 | 1,098.5 | 4.85× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 677.4 | 139.3 | 4.86× faster |
| 3D vector subtraction | existing row, tuple as left operand | 724.6 | 148.9 | 4.87× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 729.8 | 149.6 | 4.88× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 5,511.5 | 1,128.5 | 4.88× faster |
| Output reuse: stack | 512 × 3, float64 | 7,082.2 | 1,447.2 | 4.89× faster |
| prod | 1,024 elements | 2,436.0 | 497.5 | 4.90× faster |
| Arguments: index memoryview | 512 × 3, float64 | 7,381.9 | 1,505.3 | 4.90× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 726.5 | 147.9 | 4.91× faster |
| interp.unordered | 1,024 elements | 61,367.8 | 12,477.6 | 4.92× faster |
| Output reuse: mean | 512 × 3, float64 | 11,352.3 | 2,307.5 | 4.92× faster |
| Arguments: std ddof | 512 × 3, float64 | 29,606.6 | 6,011.1 | 4.93× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,493.0 | 506.0 | 4.93× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,337.0 | 473.0 | 4.94× faster |
| Array method: mean | 1,024 elements | 2,273.3 | 459.7 | 4.95× faster |
| Output reuse: logical xor | 512 × 3, float64 | 2,049.4 | 414.2 | 4.95× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 2,443.5 | 493.5 | 4.95× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,372.0 | 479.0 | 4.95× faster |
| Arguments: std correction | 512 × 3, float64 | 29,619.1 | 5,980.9 | 4.95× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 1,210.0 | 244.0 | 4.96× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,809.3 | 566.5 | 4.96× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,519.0 | 507.5 | 4.96× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,528.0 | 509.0 | 4.97× faster |
| 3D vector subtraction | existing row, tuple as right operand | 724.9 | 145.8 | 4.97× faster |
| Output reuse: var | 512 × 3, float64 | 28,467.5 | 5,724.5 | 4.97× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 5,267.0 | 1,059.0 | 4.97× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,540.5 | 510.0 | 4.98× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 4,945.5 | 991.0 | 4.99× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,484.5 | 494.5 | 5.02× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 712.5 | 141.6 | 5.03× faster |
| nonzero | 1,024 elements | 2,906.8 | 576.0 | 5.05× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 5,605.5 | 1,108.0 | 5.06× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,297.0 | 454.0 | 5.06× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,579.5 | 509.5 | 5.06× faster |
| flatnonzero | 1,024 elements | 3,390.0 | 669.4 | 5.06× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 6,494.5 | 1,281.0 | 5.07× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,616.0 | 514.5 | 5.08× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,909.5 | 1,160.0 | 5.09× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,251.0 | 440.5 | 5.11× faster |
| Output reuse: cumprod | 512 × 3, float64 | 8,655.6 | 1,693.7 | 5.11× faster |
| Arguments: array split axis | 512 × 3, float64 | 5,360.7 | 1,048.2 | 5.11× faster |
| zeros like: dtype=bool | 8 elements | 1,034.4 | 202.2 | 5.12× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,597.5 | 507.5 | 5.12× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 4,255.5 | 830.5 | 5.12× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 2,230.5 | 434.5 | 5.13× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 5,882.5 | 1,145.0 | 5.14× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 5,397.0 | 1,050.0 | 5.14× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,607.0 | 896.0 | 5.14× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,443.0 | 475.0 | 5.14× faster |
| Arguments: array split axis | 8 × 3, float64 | 5,409.6 | 1,051.3 | 5.15× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 5,915.0 | 1,149.5 | 5.15× faster |
| Arguments: var correction | 512 × 3, float64 | 28,475.9 | 5,522.1 | 5.16× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,259.5 | 437.5 | 5.16× faster |
| meshgrid | two 3-element vectors | 10,279.4 | 1,985.6 | 5.18× faster |
| Arguments: prod dtype | 8 × 3, float64 | 2,200.5 | 424.7 | 5.18× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,387.0 | 460.5 | 5.18× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 4,779.5 | 921.5 | 5.19× faster |
| split | 1,024 elements | 6,505.3 | 1,253.6 | 5.19× faster |
| Arguments: var ddof | 512 × 3, float64 | 28,785.0 | 5,546.4 | 5.19× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,253.5 | 432.0 | 5.22× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,438.5 | 466.5 | 5.23× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,301.5 | 440.0 | 5.23× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 5,156.0 | 985.5 | 5.23× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,285.5 | 436.0 | 5.24× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,259.5 | 431.0 | 5.24× faster |
| Arguments: var dtype | 512 × 3, float64 | 28,999.5 | 5,526.5 | 5.25× faster |
| std | 1,024 elements | 10,664.1 | 2,032.2 | 5.25× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,536.5 | 481.5 | 5.27× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,422.0 | 458.0 | 5.29× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,486.0 | 469.0 | 5.30× faster |
| array split | 1,024 elements | 5,982.8 | 1,127.6 | 5.31× faster |
| linspace | 1,024 elements | 5,338.8 | 1,006.2 | 5.31× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 4,863.5 | 916.5 | 5.31× faster |
| sinh | 1,024 elements | 13,892.3 | 2,617.6 | 5.31× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,765.5 | 897.5 | 5.31× faster |
| arctan2 | 1,024 elements | 16,660.0 | 3,136.9 | 5.31× faster |
| Array method: sum | 3 elements | 555.2 | 104.3 | 5.32× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,260.0 | 423.5 | 5.34× faster |
| sum function: out | 8 × 4 × 3, float64 | 2,665.5 | 498.6 | 5.35× faster |
| array | 1,024 elements | 29,859.8 | 5,579.6 | 5.35× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,848.0 | 1,092.5 | 5.35× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,464.0 | 460.0 | 5.36× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,002.0 | 933.5 | 5.36× faster |
| array split | 3 elements | 5,229.3 | 973.0 | 5.37× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,292.0 | 426.0 | 5.38× faster |
| searchsorted | 3 elements | 909.3 | 169.0 | 5.38× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,366.0 | 439.5 | 5.38× faster |
| Array protocol: repr | 1,024 int64 elements | 29,600.2 | 5,481.1 | 5.40× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,482.5 | 459.0 | 5.41× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 1,306.9 | 241.6 | 5.41× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,508.0 | 463.0 | 5.42× faster |
| integer operator.matmul | 3 elements, int64 | 765.3 | 140.8 | 5.44× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,772.5 | 877.0 | 5.44× faster |
| zeros like: dtype=int | 8 elements | 1,034.0 | 190.0 | 5.44× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 4,013.9 | 735.4 | 5.46× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,303.0 | 421.5 | 5.46× faster |
| argsort | 3 elements, non-monotonic | 1,129.0 | 205.8 | 5.49× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,626.0 | 842.5 | 5.49× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,330.0 | 424.0 | 5.50× faster |
| zeros like: dtype=float | 8 elements | 1,036.4 | 187.9 | 5.52× faster |
| Arguments: interp period | 8 elements | 9,025.7 | 1,635.9 | 5.52× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 42,113.0 | 7,625.5 | 5.52× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,389.0 | 431.5 | 5.54× faster |
| Output reuse: vecdot | 512 × 3, float64 | 4,677.7 | 841.7 | 5.56× faster |
| zeros like: dtype=bool | 512 elements | 1,116.5 | 200.7 | 5.56× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,383.5 | 427.5 | 5.58× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,448.5 | 439.0 | 5.58× faster |
| split | 3 elements | 5,778.6 | 1,030.2 | 5.61× faster |
| around | 3 elements | 991.3 | 176.4 | 5.62× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,729.0 | 840.0 | 5.63× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,275.5 | 404.0 | 5.63× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 4,712.0 | 836.0 | 5.64× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,367.5 | 420.0 | 5.64× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,390.5 | 419.5 | 5.70× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 40,816.5 | 7,154.5 | 5.71× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 6,786.0 | 1,188.5 | 5.71× faster |
| in-place right shift | 3 elements | 868.0 | 152.0 | 5.71× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 67,659.4 | 11,847.5 | 5.71× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 4,915.5 | 860.5 | 5.71× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,300.0 | 402.5 | 5.71× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 5,757.5 | 1,006.7 | 5.72× faster |
| hstack | 3 elements | 1,198.6 | 209.1 | 5.73× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 6,782.5 | 1,181.5 | 5.74× faster |
| Output reuse: fabs | 512 × 3, float64 | 2,418.0 | 420.7 | 5.75× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 4,792.0 | 829.5 | 5.78× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 68,083.7 | 11,760.0 | 5.79× faster |
| interp.periodic | 3 elements | 8,861.1 | 1,529.1 | 5.79× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,345.0 | 404.5 | 5.80× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 3,224.8 | 551.5 | 5.85× faster |
| Output reuse: sinh | 512 × 3, float64 | 21,074.0 | 3,593.6 | 5.86× faster |
| Output reuse: round | 8 × 3, float64 | 949.5 | 161.5 | 5.88× faster |
| Array method: all | 3 elements | 1,018.9 | 173.1 | 5.89× faster |
| in-place bitwise or | 3 elements | 842.0 | 143.0 | 5.89× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 4,847.5 | 822.0 | 5.90× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 4,669.0 | 788.0 | 5.93× faster |
| zeros like: dtype=int | 512 elements | 1,314.1 | 221.4 | 5.94× faster |
| in-place bitwise xor | 3 elements | 876.0 | 147.5 | 5.94× faster |
| operator.matmul | 3 elements | 758.9 | 127.7 | 5.94× faster |
| Output reuse: argmax | 512 × 3, float64 | 4,918.2 | 825.9 | 5.95× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 6,359.5 | 1,066.0 | 5.97× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 3,600.5 | 603.5 | 5.97× faster |
| zeros like: dtype=float | 512 elements | 1,320.7 | 220.6 | 5.99× faster |
| Output reuse: cumsum | 512 × 3, float64 | 8,445.1 | 1,405.9 | 6.01× faster |
| in-place bitwise and | 3 elements | 859.0 | 143.0 | 6.01× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 8,194.0 | 1,363.5 | 6.01× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 2,622.9 | 436.0 | 6.02× faster |
| isclose | 1,024 elements | 16,998.3 | 2,821.2 | 6.03× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 6,279.0 | 1,037.5 | 6.05× faster |
| argmax | 3 elements | 922.7 | 152.1 | 6.07× faster |
| argmin | 3 elements | 927.5 | 151.7 | 6.11× faster |
| sum | 1,024 elements | 1,540.6 | 251.6 | 6.12× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 61,637.0 | 10,052.4 | 6.13× faster |
| Output reuse: take | 512 × 3, float64 | 3,482.0 | 566.1 | 6.15× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 2,938.5 | 477.3 | 6.16× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 8,465.0 | 1,374.0 | 6.16× faster |
| sort | 1,024 elements, non-monotonic, repeated | 20,140.8 | 3,265.5 | 6.17× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 2,400.5 | 388.5 | 6.18× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 2,655.9 | 429.1 | 6.19× faster |
| in-place left shift | 3 elements | 899.5 | 145.0 | 6.20× faster |
| Arguments: clip aliases | 8 × 3, float64 | 2,172.3 | 349.6 | 6.21× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 6,913.5 | 1,112.5 | 6.21× faster |
| tile | 1,024 elements | 2,798.9 | 449.2 | 6.23× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 3,677.5 | 589.5 | 6.24× faster |
| 2D vector cross product | pre-existing rows | 446.9 | 71.4 | 6.26× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 8,378.5 | 1,335.0 | 6.28× faster |
| Output reuse: ptp | 512 × 3, float64 | 36,724.5 | 5,839.2 | 6.29× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 62,658.3 | 9,933.0 | 6.31× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 8,252.0 | 1,307.0 | 6.31× faster |
| Array method: mean | 3 elements | 1,947.4 | 307.8 | 6.33× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 8,319.5 | 1,313.5 | 6.33× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 8,387.5 | 1,323.5 | 6.34× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 18,441.9 | 2,909.6 | 6.34× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 2,211.5 | 347.5 | 6.36× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 8,131.0 | 1,276.0 | 6.37× faster |
| inner | 3 elements | 740.8 | 116.1 | 6.38× faster |
| in-place mod | 3 elements | 896.5 | 140.5 | 6.38× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 3,692.0 | 578.5 | 6.38× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 8,377.5 | 1,311.5 | 6.39× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 6,948.0 | 1,081.0 | 6.43× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 5,179.3 | 804.1 | 6.44× faster |
| Arguments: sort descending | 8 × 3, float64 | 2,645.4 | 409.8 | 6.46× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 9,927.5 | 1,527.1 | 6.50× faster |
| ones like | 3 elements | 1,073.5 | 164.7 | 6.52× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 7,753.0 | 1,186.0 | 6.54× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 6,185.0 | 943.7 | 6.55× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 27,006.3 | 4,104.0 | 6.58× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 7,805.0 | 1,179.0 | 6.62× faster |
| Output reuse: nansum | 512 × 3, float64 | 12,817.8 | 1,932.1 | 6.63× faster |
| ptp | 3 elements | 2,013.3 | 302.7 | 6.65× faster |
| allclose | 1,024 elements | 18,941.9 | 2,847.2 | 6.65× faster |
| round | 3 elements | 900.4 | 135.2 | 6.66× faster |
| Output reuse: amin | 512 × 3, float64 | 18,850.1 | 2,812.2 | 6.70× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 6,947.5 | 1,031.5 | 6.74× faster |
| Output reuse: all | 512 × 3, float64 | 8,336.6 | 1,236.0 | 6.74× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,794.6 | 265.1 | 6.77× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,396.5 | 352.5 | 6.80× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 2,889.5 | 424.5 | 6.81× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 4,301.0 | 630.2 | 6.82× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,474.5 | 361.5 | 6.85× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,390.5 | 348.0 | 6.87× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,868.5 | 417.5 | 6.87× faster |
| cumsum | 3 elements | 1,272.2 | 184.2 | 6.91× faster |
| remainder | 1,024 elements | 8,108.2 | 1,172.2 | 6.92× faster |
| mod | 1,024 elements | 8,113.8 | 1,172.7 | 6.92× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 9,019.6 | 1,302.0 | 6.93× faster |
| ravel multi index | 1,024 elements | 5,852.9 | 843.5 | 6.94× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,283.5 | 328.5 | 6.95× faster |
| ones | 3 elements | 771.2 | 110.3 | 6.99× faster |
| Output reuse: sum | 8 × 3, float64 | 1,882.8 | 268.5 | 7.01× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 2,521.0 | 358.0 | 7.04× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 7,915.0 | 1,121.0 | 7.06× faster |
| zeros like | 1,024 elements | 1,265.3 | 179.1 | 7.06× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,452.0 | 204.8 | 7.09× faster |
| indices | 2 × 2 | 2,229.2 | 312.6 | 7.13× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,549.0 | 357.0 | 7.14× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,860.0 | 400.5 | 7.14× faster |
| random.uniform | 3 elements | 1,613.9 | 225.5 | 7.16× faster |
| isneginf | 3 elements | 1,249.8 | 172.8 | 7.23× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,816.9 | 250.6 | 7.25× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 17,679.0 | 2,436.5 | 7.26× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 11,372.5 | 1,562.0 | 7.28× faster |
| nansum | 1,024 elements, finite/NaN | 7,395.3 | 1,013.4 | 7.30× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 4,443.2 | 608.7 | 7.30× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,365.5 | 324.0 | 7.30× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,311.5 | 316.0 | 7.31× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,345.5 | 319.0 | 7.35× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,285.5 | 308.5 | 7.41× faster |
| Output reuse: take | 8 × 3, float64 | 1,493.7 | 201.5 | 7.41× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,438.0 | 328.5 | 7.42× faster |
| mean method: out | 8 × 4 × 3, float64 | 4,329.0 | 581.7 | 7.44× faster |
| clip | 3 elements | 1,712.9 | 228.0 | 7.51× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 25,407.2 | 3,378.0 | 7.52× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,399.0 | 318.0 | 7.54× faster |
| Output reuse: prod | 8 × 3, float64 | 1,803.7 | 238.0 | 7.58× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,506.0 | 327.0 | 7.66× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,289.0 | 297.5 | 7.69× faster |
| Output reuse: logical and | 8 × 3, float64 | 1,672.2 | 217.0 | 7.71× faster |
| unique: return index, return counts, return inverse | 512 elements | 32,371.8 | 4,200.1 | 7.71× faster |
| Output reuse: logical and | 512 × 3, float64 | 3,559.8 | 457.8 | 7.78× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 21,497.5 | 2,763.0 | 7.78× faster |
| Arguments: unique options | 512 elements | 31,633.3 | 4,064.6 | 7.78× faster |
| Output reuse: all | 8 × 3, float64 | 1,878.7 | 240.7 | 7.81× faster |
| mean | 1,024 elements | 2,553.7 | 326.9 | 7.81× faster |
| Output reuse: logical xor | 8 × 3, float64 | 1,665.3 | 213.0 | 7.82× faster |
| Output reuse: amax | 512 × 3, float64 | 18,829.7 | 2,371.5 | 7.94× faster |
| linspace: dtype=int64 | 8 samples | 5,552.9 | 691.1 | 8.03× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,455.0 | 305.5 | 8.04× faster |
| Output reuse: amax | 8 × 3, float64 | 2,099.9 | 261.3 | 8.04× faster |
| Output reuse: amin | 8 × 3, float64 | 2,143.8 | 266.7 | 8.04× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 4,498.8 | 558.6 | 8.05× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 4,845.8 | 601.6 | 8.05× faster |
| 3D vector dot product | pre-existing rows | 544.6 | 67.3 | 8.09× faster |
| zeros like | 3 elements | 954.2 | 117.7 | 8.11× faster |
| unique: return index | 8 elements | 4,562.2 | 562.1 | 8.12× faster |
| Output reuse: nanmin | 512 × 3, float64 | 19,969.0 | 2,458.4 | 8.12× faster |
| diagflat | 32 elements | 4,343.4 | 533.9 | 8.14× faster |
| operator.divmod | 1,024 elements | 10,113.5 | 1,241.1 | 8.15× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 28,110.0 | 3,417.5 | 8.23× faster |
| Output reuse: nanmax | 512 × 3, float64 | 19,969.8 | 2,426.1 | 8.23× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 8,534.1 | 1,034.4 | 8.25× faster |
| dot | 3 elements | 548.6 | 66.2 | 8.29× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,453.3 | 175.0 | 8.30× faster |
| Output reuse: any | 8 × 3, float64 | 1,912.3 | 229.9 | 8.32× faster |
| 2D vector dot product | pre-existing rows | 550.1 | 66.1 | 8.32× faster |
| Output reuse: isneginf | 8 × 3, float64 | 1,244.1 | 147.6 | 8.43× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 15,612.5 | 1,847.0 | 8.45× faster |
| integer divmod | 1,024 elements, int64 | 10,123.2 | 1,193.9 | 8.48× faster |
| Output reuse: logical or | 8 × 3, float64 | 1,638.4 | 192.8 | 8.50× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 4,909.0 | 569.6 | 8.62× faster |
| Output reuse: prod | 512 × 3, float64 | 8,587.4 | 991.9 | 8.66× faster |
| prod | 3 elements | 1,352.6 | 156.0 | 8.67× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 15,208.5 | 1,747.5 | 8.70× faster |
| cumprod | 3 elements | 1,227.8 | 139.3 | 8.81× faster |
| any | 3 elements | 1,866.2 | 210.1 | 8.88× faster |
| mean function: out | 8 × 4 × 3, float64 | 4,887.5 | 547.6 | 8.93× faster |
| diagflat | 3 elements | 3,945.5 | 432.1 | 9.13× faster |
| isposinf | 3 elements | 1,579.1 | 172.8 | 9.14× faster |
| linspace: dtype=float64 | 8 samples | 4,903.3 | 531.8 | 9.22× faster |
| Arguments: index memoryview | 8 × 3, float64 | 1,726.9 | 187.1 | 9.23× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,867.7 | 202.0 | 9.25× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 20,885.7 | 2,254.6 | 9.26× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 19,962.0 | 2,152.8 | 9.27× faster |
| linalg.det | 3 × 3 | 2,441.8 | 262.8 | 9.29× faster |
| determinant | 3 × 3 | 2,460.1 | 262.3 | 9.38× faster |
| 3D vector squared length | pre-existing rows | 588.9 | 62.5 | 9.42× faster |
| 2D vector squared length | pre-existing rows | 590.7 | 62.6 | 9.44× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 20,486.1 | 2,170.7 | 9.44× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 28,258.0 | 2,979.0 | 9.49× faster |
| squared length | 3 elements | 598.6 | 62.8 | 9.53× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 5,668.1 | 594.1 | 9.54× faster |
| linspace: dtype=bool | 8 samples | 5,306.8 | 556.1 | 9.54× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 4,989.3 | 521.0 | 9.58× faster |
| unique with inverse indices | 512 elements, int64, reversed | 30,344.5 | 3,084.0 | 9.84× faster |
| linspace: endpoint=False | 8 samples | 3,900.6 | 394.1 | 9.90× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,809.5 | 178.5 | 10.14× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 1,979.7 | 194.6 | 10.17× faster |
| vector norm: ord=3, axis=0 | 8 elements | 3,594.2 | 350.4 | 10.26× faster |
| linspace: retstep=True | 8 samples | 4,612.8 | 443.2 | 10.41× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 3,595.3 | 343.3 | 10.47× faster |
| any | 1,024 elements | 2,227.2 | 210.6 | 10.58× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,592.1 | 150.5 | 10.58× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 12,388.0 | 1,148.0 | 10.79× faster |
| Output reuse: nanmin | 8 × 3, float64 | 2,976.5 | 271.7 | 10.96× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 2,890.8 | 259.7 | 11.13× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 12,474.5 | 1,115.5 | 11.18× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 15,220.5 | 1,360.5 | 11.19× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 60,497.4 | 5,383.3 | 11.24× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 15,243.0 | 1,356.0 | 11.24× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 60,568.5 | 5,366.6 | 11.29× faster |
| sum | 3 elements | 1,267.5 | 111.5 | 11.37× faster |
| amin | 3 elements | 1,249.8 | 109.1 | 11.46× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 61,460.3 | 5,341.1 | 11.51× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 12,288.5 | 1,067.5 | 11.51× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 13,204.5 | 1,147.0 | 11.51× faster |
| Output reuse: nanmax | 8 × 3, float64 | 3,102.2 | 268.9 | 11.54× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 12,422.5 | 1,076.0 | 11.55× faster |
| amax | 3 elements | 1,238.4 | 107.0 | 11.57× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 62,984.3 | 5,420.9 | 11.62× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 6,461.6 | 553.4 | 11.68× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 63,237.3 | 5,415.3 | 11.68× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 27,045.5 | 2,310.5 | 11.71× faster |
| mean | 3 elements | 2,242.0 | 191.3 | 11.72× faster |
| roll | 1,024 elements | 6,317.5 | 538.7 | 11.73× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 63,606.4 | 5,403.2 | 11.77× faster |
| unique with inverse indices | 512 elements, float64, reversed | 28,953.0 | 2,433.0 | 11.90× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 64,081.8 | 5,336.8 | 12.01× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 13,482.5 | 1,114.5 | 12.10× faster |
| nansum | 3 elements, finite/NaN | 3,600.5 | 297.5 | 12.10× faster |
| tile | 3 elements | 2,357.3 | 193.6 | 12.18× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 13,183.0 | 1,065.5 | 12.37× faster |
| random.seed | seed value | 1,369.7 | 109.9 | 12.46× faster |
| linalg.norm | 3 elements | 1,021.5 | 81.3 | 12.56× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 13,261.0 | 1,050.0 | 12.63× faster |
| integer mod | 1,024 elements, int64 | 8,465.3 | 668.0 | 12.67× faster |
| integer remainder | 1,024 elements, int64 | 8,466.1 | 666.0 | 12.71× faster |
| integer operator.remainder | 1,024 elements, int64 | 8,412.9 | 661.1 | 12.73× faster |
| 3D vector length (norm) | pre-existing rows | 1,043.2 | 81.5 | 12.80× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 15,449.7 | 1,199.8 | 12.88× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 273,589.0 | 20,977.7 | 13.04× faster |
| 2D vector length (norm) | pre-existing rows | 1,047.4 | 80.3 | 13.04× faster |
| integer floor divide | 1,024 elements, int64 | 8,299.1 | 629.5 | 13.18× faster |
| unique: axis=0, return counts | 512 × 2 | 195,547.4 | 14,667.0 | 13.33× faster |
| 3D vector squared distance | pre-existing rows | 989.1 | 74.1 | 13.35× faster |
| Output reuse: any | 512 × 3, float64 | 7,555.4 | 563.8 | 13.40× faster |
| operator.floordiv | 1,024 elements | 8,351.3 | 622.3 | 13.42× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 4,830.0 | 358.5 | 13.47× faster |
| 3D vector distance | pre-existing rows | 1,536.9 | 113.7 | 13.52× faster |
| 2D vector distance | pre-existing rows | 1,536.8 | 113.6 | 13.53× faster |
| squared distance | 3 elements | 974.9 | 71.8 | 13.58× faster |
| argwhere | 3 elements | 2,014.9 | 146.7 | 13.73× faster |
| all | 3 elements | 1,689.4 | 121.3 | 13.93× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 63,073.3 | 4,527.5 | 13.93× faster |
| 2D vector squared distance | pre-existing rows | 992.3 | 71.2 | 13.94× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 64,623.1 | 4,626.1 | 13.97× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 14,926.5 | 1,065.5 | 14.01× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 74,361.4 | 5,304.5 | 14.02× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 12,716.0 | 897.8 | 14.16× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 15,187.5 | 1,070.0 | 14.19× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 11,884.5 | 836.5 | 14.21× faster |
| roll | 3 elements | 5,680.2 | 399.4 | 14.22× faster |
| unique: axis=0, return index | 512 × 2 | 205,548.0 | 14,445.9 | 14.23× faster |
| linspace: array endpoints, axis=1 | 512 samples | 22,867.3 | 1,599.3 | 14.30× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 11,997.5 | 833.0 | 14.40× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 4,573.5 | 317.0 | 14.43× faster |
| vector norm: ord=0, axis=0 | 8 elements | 2,479.4 | 170.4 | 14.55× faster |
| normalize | 3 elements | 1,756.4 | 120.0 | 14.64× faster |
| Output reuse: mean | 8 × 3, float64 | 4,003.9 | 272.7 | 14.68× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 11,612.5 | 788.5 | 14.73× faster |
| 3D vector normalization | pre-existing rows | 1,785.9 | 120.2 | 14.86× faster |
| unravel index | 1,024 elements | 15,429.3 | 1,036.7 | 14.88× faster |
| Output reuse: logical or | 512 × 3, float64 | 2,936.8 | 196.9 | 14.92× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 68,577.3 | 4,550.9 | 15.07× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 11,764.5 | 779.0 | 15.10× faster |
| random.randint | 3 elements | 4,193.8 | 276.6 | 15.16× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 28,786.5 | 1,893.0 | 15.21× faster |
| 2D vector normalization | pre-existing rows | 1,795.3 | 118.0 | 15.21× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 228,612.4 | 14,979.3 | 15.26× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 28,797.0 | 1,877.5 | 15.34× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 69,227.8 | 4,458.8 | 15.53× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 12,891.5 | 827.5 | 15.58× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 12,589.5 | 807.5 | 15.59× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 2,987.8 | 191.4 | 15.61× faster |
| linspace | 3 elements | 4,153.0 | 257.1 | 16.15× faster |
| Output reuse: var | 8 × 3, float64 | 9,760.0 | 599.0 | 16.29× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 12,571.5 | 758.5 | 16.57× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 3,995.5 | 239.5 | 16.68× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 4,014.0 | 239.5 | 16.76× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 12,691.0 | 756.0 | 16.79× faster |
| mean method: out | 512 × 4 × 3, float64 | 60,933.3 | 3,616.1 | 16.85× faster |
| unique | 1,024 elements | 10,098.9 | 585.9 | 17.24× faster |
| mean function: out | 512 × 4 × 3, float64 | 62,073.9 | 3,597.7 | 17.25× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 61,805.5 | 3,566.6 | 17.33× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 4,178.5 | 240.5 | 17.37× faster |
| Arguments: unique equal nan | 8 elements | 8,319.7 | 471.8 | 17.63× faster |
| linspace: array endpoints, axis=1 | 8 samples | 14,295.3 | 809.0 | 17.67× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 62,671.1 | 3,535.9 | 17.72× faster |
| unique: return counts | 8 elements | 8,897.6 | 501.5 | 17.74× faster |
| Output reuse: nansum | 8 × 3, float64 | 4,732.2 | 265.8 | 17.80× faster |
| Output reuse: std | 8 × 3, float64 | 10,335.2 | 579.9 | 17.82× faster |
| nanmax | 3 elements, finite/NaN | 2,470.7 | 137.3 | 17.99× faster |
| nanmin | 3 elements, finite/NaN | 2,507.8 | 138.0 | 18.17× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 10,942.5 | 568.5 | 19.25× faster |
| Arguments: var ddof | 8 × 3, float64 | 10,097.0 | 513.4 | 19.67× faster |
| sum function: out | 512 × 4 × 3, float64 | 58,988.9 | 2,953.0 | 19.98× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 10,808.5 | 528.5 | 20.45× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 24,272.0 | 1,163.0 | 20.87× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 11,405.0 | 535.5 | 21.30× faster |
| Array protocol: contains | 3 int64 elements | 1,441.5 | 67.4 | 21.39× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 24,922.5 | 1,161.5 | 21.46× faster |
| Arguments: var correction | 8 × 3, float64 | 10,220.3 | 472.3 | 21.64× faster |
| unique: return index, return counts, return inverse | 8 elements | 18,250.2 | 815.3 | 22.38× faster |
| Arguments: unique options | 8 elements | 17,670.1 | 787.9 | 22.43× faster |
| Arguments: var dtype | 8 × 3, float64 | 10,134.6 | 432.0 | 23.46× faster |
| Arguments: std ddof | 8 × 3, float64 | 10,791.3 | 458.1 | 23.56× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 11,466.0 | 472.5 | 24.27× faster |
| Arguments: std correction | 8 × 3, float64 | 10,573.4 | 427.2 | 24.75× faster |
| unique with inverse indices | 8 elements, int64, reversed | 13,041.0 | 522.0 | 24.98× faster |
| Arguments: std dtype | 8 × 3, float64 | 10,641.1 | 421.0 | 25.28× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 12,722.0 | 496.0 | 25.65× faster |
| unique | 3 elements | 7,235.0 | 278.3 | 26.00× faster |
| isclose | 3 elements | 13,457.7 | 506.4 | 26.58× faster |
| unique with inverse indices | 8 elements, float64, reversed | 13,890.5 | 521.0 | 26.66× faster |
| in-place mod | 1,024 elements | 9,024.0 | 335.0 | 26.94× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 57,651.0 | 2,129.3 | 27.08× faster |
| sum method: out | 512 × 4 × 3, float64 | 57,500.4 | 2,103.5 | 27.34× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 14,154.0 | 508.5 | 27.83× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 58,785.4 | 2,032.4 | 28.92× faster |
| std | 3 elements | 9,135.6 | 293.7 | 31.11× faster |
| distance | 3 elements | 4,038.6 | 113.7 | 35.52× faster |
| allclose | 3 elements | 15,380.2 | 348.8 | 44.09× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 42,153.8 | 866.2 | 48.67× faster |
| unique: axis=0, return index | 8 × 2 | 32,960.4 | 660.8 | 49.88× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 50,837.8 | 926.5 | 54.87× faster |
| unique: axis=0, return counts | 8 × 2 | 39,052.5 | 701.1 | 55.70× faster |
| 3D vector cross product | pre-existing rows | 14,999.5 | 127.7 | 117.46× faster |
| cross | 3 elements | 15,144.1 | 125.6 | 120.57× faster |
| Array protocol: repr | 3 int64 elements | 19,555.0 | 101.9 | 191.90× faster |
| coplanar | 4 points | 20,219.2 | 67.1 | 301.33× faster |
| coplanar | 1,024 points | 1,134,784.8 | 1,697.8 | 668.39× faster |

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
