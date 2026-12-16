# nvarray full benchmark (x86_64, linux)

**2026-12-16 05:46 MST** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1992/1997**
Median nvarray vs NumPy: **3.26× faster** · Average nvarray vs NumPy: **5.30× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| ascontiguousarray **NumPy wins** | 3 elements | 82.6 | 87.1 | 1.05× slower |
| asarray **NumPy wins** | 3 elements | 82.8 | 86.9 | 1.05× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 82.9 | 86.8 | 1.05× slower |
| asarray **NumPy wins** | 1,024 elements | 83.5 | 87.2 | 1.04× slower |
| Array protocol: len **NumPy wins** | 1,024 int64 elements | 47.2 | 47.3 | 1.00× slower |
| Output reuse: power | 512 × 3, float64 | 25,114.5 | 24,865.1 | 1.01× faster |
| divmod | 1,024 elements | 10,301.1 | 10,107.0 | 1.02× faster |
| ndim | 3 elements | 180.8 | 176.9 | 1.02× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 70,584.1 | 68,798.9 | 1.03× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 62,918.5 | 61,081.7 | 1.03× faster |
| Array protocol: len | 3 int64 elements | 49.2 | 47.7 | 1.03× faster |
| fmin | 1,024 elements | 740.4 | 715.6 | 1.03× faster |
| fmin.different | 1,024 elements | 699.0 | 673.1 | 1.04× faster |
| Array method: tobytes | 1,024 elements | 214.8 | 202.1 | 1.06× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 22,704.7 | 21,355.6 | 1.06× faster |
| Arguments: astype dtype | 512 × 3, float64 | 1,085.9 | 1,021.3 | 1.06× faster |
| Array method: astype | 1,024 elements | 832.9 | 765.5 | 1.09× faster |
| Array method: tolist | 1,024 elements | 14,046.7 | 12,905.1 | 1.09× faster |
| Array method: tolist | 3 elements | 125.6 | 114.8 | 1.09× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 2,748.4 | 2,486.7 | 1.11× faster |
| floor divide | 1,024 elements | 9,019.8 | 8,117.2 | 1.11× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 142.8 | 127.7 | 1.12× faster |
| fmax | 1,024 elements | 720.0 | 642.5 | 1.12× faster |
| Arguments: asarray copy | 512 × 3, float64 | 137.6 | 122.7 | 1.12× faster |
| Array method: transpose | 3 elements | 236.7 | 210.8 | 1.12× faster |
| Arguments: array copy | 8 × 3, float64 | 141.0 | 125.2 | 1.13× faster |
| Arguments: asarray copy | 8 × 3, float64 | 138.4 | 122.4 | 1.13× faster |
| Array method: tolist.rows | 3 × 3 float64 | 177.6 | 156.5 | 1.13× faster |
| Arguments: array copy | 512 × 3, float64 | 140.8 | 123.6 | 1.14× faster |
| Array method: transpose | 1,024 elements | 234.7 | 205.9 | 1.14× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 1,292.7 | 1,128.5 | 1.15× faster |
| Array protocol: reversed | 3 int64 elements | 284.1 | 247.1 | 1.15× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 18,177.1 | 15,757.0 | 1.15× faster |
| Output reuse: square | 512 × 3, float64 | 775.0 | 669.8 | 1.16× faster |
| trunc | 3 elements | 373.4 | 314.8 | 1.19× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 950.0 | 800.5 | 1.19× faster |
| integer minimum | 1,024 elements, int64 | 755.3 | 633.6 | 1.19× faster |
| Array method: tobytes | 3 elements | 110.1 | 92.1 | 1.20× faster |
| integer maximum | 1,024 elements, int64 | 760.1 | 635.4 | 1.20× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 942.0 | 782.0 | 1.20× faster |
| isnan | 1,024 elements | 567.7 | 470.5 | 1.21× faster |
| subtract | 1,024 elements | 789.1 | 649.9 | 1.21× faster |
| square | 3 elements | 372.4 | 306.2 | 1.22× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 65,108.4 | 52,241.4 | 1.25× faster |
| Output reuse: sqrt | 512 × 3, float64 | 1,589.2 | 1,271.7 | 1.25× faster |
| Output reuse: degrees | 8 × 3, float64 | 401.9 | 319.7 | 1.26× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 58,394.1 | 46,198.1 | 1.26× faster |
| Output reuse: divmod | 8 × 3, float64 | 1,366.6 | 1,074.9 | 1.27× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 1,434.0 | 1,116.3 | 1.28× faster |
| square | 1,024 elements | 624.3 | 485.8 | 1.29× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 3,232.4 | 2,485.4 | 1.30× faster |
| Arguments: bincount weights | 512 elements | 1,063.7 | 815.2 | 1.30× faster |
| Array method: reshape | 1,024 elements | 233.7 | 178.0 | 1.31× faster |
| Output reuse: square | 8 × 3, float64 | 385.5 | 290.2 | 1.33× faster |
| logical not | 1,024 elements | 1,135.2 | 846.9 | 1.34× faster |
| Arguments: astype copy | 512 × 3, float64 | 158.2 | 117.9 | 1.34× faster |
| Arguments: astype copy | 8 × 3, float64 | 157.8 | 117.2 | 1.35× faster |
| vector norm: ord=3, axis=0 | 512 elements | 13,077.9 | 9,627.4 | 1.36× faster |
| Output reuse: ceil | 512 × 3, float64 | 779.0 | 565.1 | 1.38× faster |
| Output reuse: floor | 512 × 3, float64 | 783.0 | 566.7 | 1.38× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 13,027.2 | 9,397.3 | 1.39× faster |
| Output reuse: hypot | 512 × 3, float64 | 12,565.1 | 9,043.3 | 1.39× faster |
| Output reuse: arccos | 8 × 3, float64 | 528.4 | 377.5 | 1.40× faster |
| sqrt | 1,024 elements | 1,203.9 | 859.8 | 1.40× faster |
| multiply | 1,024 elements | 789.5 | 563.6 | 1.40× faster |
| Output reuse: trunc | 8 × 3, float64 | 403.8 | 287.2 | 1.41× faster |
| hypot | 1,024 elements | 9,185.6 | 6,525.5 | 1.41× faster |
| isfinite | 1,024 elements | 606.2 | 429.9 | 1.41× faster |
| Output reuse: sinh | 8 × 3, float64 | 703.4 | 497.6 | 1.41× faster |
| true divide | 1,024 elements | 1,012.5 | 716.2 | 1.41× faster |
| divide | 1,024 elements | 1,015.3 | 717.6 | 1.41× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 978.0 | 689.5 | 1.42× faster |
| sign | 1,024 elements | 1,268.7 | 893.4 | 1.42× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 998.5 | 702.0 | 1.42× faster |
| Output reuse: divide | 512 × 3, float64 | 1,495.0 | 1,045.5 | 1.43× faster |
| var | 3 elements | 8,534.1 | 5,953.0 | 1.43× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,936.5 | 3,436.5 | 1.44× faster |
| Output reuse: cos | 8 × 3, float64 | 530.8 | 366.5 | 1.45× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,667.0 | 1,138.0 | 1.46× faster |
| float64 | scalar 3 | 132.4 | 90.1 | 1.47× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 1,091.0 | 741.0 | 1.47× faster |
| Output reuse: tan | 8 × 3, float64 | 543.6 | 369.2 | 1.47× faster |
| sqrt out | 512 elements | 776.7 | 527.5 | 1.47× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,307.0 | 2,233.5 | 1.48× faster |
| floor divide | 3 elements | 467.4 | 314.8 | 1.48× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,228.5 | 2,174.0 | 1.49× faster |
| Array method: reshape | 3 elements | 233.2 | 157.0 | 1.49× faster |
| float64 | scalar 1,024 | 134.6 | 90.3 | 1.49× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 1,033.0 | 688.5 | 1.50× faster |
| iterable | 1,024 elements | 125.0 | 83.3 | 1.50× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 1,163.5 | 765.5 | 1.52× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,460.5 | 960.0 | 1.52× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 5,317.0 | 3,494.5 | 1.52× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 1,627.7 | 1,065.9 | 1.53× faster |
| Output reuse: sin | 8 × 3, float64 | 545.1 | 356.0 | 1.53× faster |
| iterable | 3 elements | 128.9 | 84.1 | 1.53× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,336.0 | 870.0 | 1.54× faster |
| integer true divide | 1,024 elements, int64 | 2,468.5 | 1,552.2 | 1.59× faster |
| integer divide | 1,024 elements, int64 | 2,465.4 | 1,550.2 | 1.59× faster |
| trunc | 1,024 elements | 632.1 | 396.1 | 1.60× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 1,891.5 | 1,184.5 | 1.60× faster |
| Output reuse: abs | 512 × 3, float64 | 760.1 | 474.5 | 1.60× faster |
| Array protocol: unpickle | 1,024 int64 elements | 3,396.8 | 2,116.7 | 1.60× faster |
| indices | 32 × 32 | 3,257.3 | 2,027.1 | 1.61× faster |
| Output reuse: power | 8 × 3, float64 | 1,104.5 | 683.6 | 1.62× faster |
| ceil | 1,024 elements | 687.9 | 424.5 | 1.62× faster |
| Output reuse: floor divide | 8 × 3, float64 | 891.8 | 549.5 | 1.62× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,588.0 | 3,442.5 | 1.62× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 5,276.5 | 3,249.5 | 1.62× faster |
| Arguments: transpose axes | 512 × 3, float64 | 493.2 | 303.0 | 1.63× faster |
| floor | 1,024 elements | 690.9 | 423.9 | 1.63× faster |
| Arguments: transpose axes | 8 × 3, float64 | 491.5 | 301.2 | 1.63× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,706.0 | 3,495.0 | 1.63× faster |
| integer operator.true divide | 1,024 elements, int64 | 2,523.6 | 1,542.0 | 1.64× faster |
| log | 1,024 elements | 6,068.0 | 3,692.4 | 1.64× faster |
| Array method: ravel | 3 elements | 162.7 | 99.0 | 1.64× faster |
| Array method: ravel | 1,024 elements | 163.0 | 99.1 | 1.64× faster |
| Output reuse: isnan | 512 × 3, float64 | 634.0 | 383.9 | 1.65× faster |
| Output reuse: log | 8 × 3, float64 | 510.2 | 308.7 | 1.65× faster |
| Arguments: stack axis | 512 × 3, float64 | 5,710.8 | 3,445.3 | 1.66× faster |
| Output reuse: exp | 8 × 3, float64 | 508.3 | 305.4 | 1.66× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 5,431.5 | 3,257.5 | 1.67× faster |
| Output reuse: negative | 512 × 3, float64 | 692.5 | 414.2 | 1.67× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 921.6 | 548.0 | 1.68× faster |
| Output reuse: trunc | 512 × 3, float64 | 793.9 | 471.8 | 1.68× faster |
| Output reuse: log | 512 × 3, float64 | 8,821.5 | 5,235.1 | 1.69× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,311.0 | 776.5 | 1.69× faster |
| ndim | 1,024 elements | 181.1 | 107.1 | 1.69× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 17,266.0 | 10,209.0 | 1.69× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 5,601.0 | 3,293.5 | 1.70× faster |
| Output reuse: invert | 512 × 3, int64 | 711.6 | 416.7 | 1.71× faster |
| fromiter | 3 elements | 556.3 | 325.5 | 1.71× faster |
| zeros | 1,024 elements | 329.0 | 191.3 | 1.72× faster |
| isinf | 1,024 elements | 590.0 | 342.3 | 1.72× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 1,575.5 | 907.5 | 1.74× faster |
| Output reuse: remainder | 8 × 3, float64 | 884.9 | 509.6 | 1.74× faster |
| integer operator.subtract | 1,024 elements, int64 | 786.4 | 452.1 | 1.74× faster |
| in-place power | 1,024 elements | 812.0 | 465.0 | 1.75× faster |
| Output reuse: right shift | 512 × 3, int64 | 1,293.4 | 738.5 | 1.75× faster |
| Arguments: empty like shape | 8 × 3, float64 | 430.5 | 245.1 | 1.76× faster |
| empty like | 3 elements | 281.5 | 160.0 | 1.76× faster |
| exp | 1,024 elements | 6,055.7 | 3,441.3 | 1.76× faster |
| normalize | 1,024 elements | 3,006.0 | 1,708.0 | 1.76× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 5,132.5 | 2,916.0 | 1.76× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 1,014.0 | 576.0 | 1.76× faster |
| in-place floor divide | 1,024 elements | 2,044.0 | 1,161.0 | 1.76× faster |
| Output reuse: add | 512 × 3, float64 | 1,025.9 | 582.2 | 1.76× faster |
| Output reuse: exp | 512 × 3, float64 | 8,650.7 | 4,901.7 | 1.76× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 17,001.0 | 9,567.5 | 1.78× faster |
| Arguments: round decimals | 8 × 3, float64 | 2,287.1 | 1,286.6 | 1.78× faster |
| size | 3 elements | 218.2 | 122.7 | 1.78× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 5,132.5 | 2,882.0 | 1.78× faster |
| size | 1,024 elements | 218.7 | 122.8 | 1.78× faster |
| vector norm: ord=2, axis=0 | 512 elements | 2,634.7 | 1,471.9 | 1.79× faster |
| signbit | 1,024 elements | 537.6 | 299.5 | 1.79× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,445.0 | 804.0 | 1.80× faster |
| integer negative | 1,024 elements, int64 | 641.0 | 356.4 | 1.80× faster |
| Output reuse: multiply | 512 × 3, float64 | 1,032.0 | 573.5 | 1.80× faster |
| bincount | 3 elements | 353.5 | 196.4 | 1.80× faster |
| Arguments: bincount weights | 8 elements | 544.4 | 302.4 | 1.80× faster |
| var | 1,024 elements | 10,688.7 | 5,917.3 | 1.81× faster |
| Array protocol: unpickle | 3 int64 elements | 2,942.4 | 1,626.4 | 1.81× faster |
| Output reuse: signbit | 512 × 3, float64 | 605.7 | 333.5 | 1.82× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,670.0 | 919.0 | 1.82× faster |
| fmin | 3 elements | 434.7 | 238.8 | 1.82× faster |
| sinh | 3 elements | 401.4 | 220.5 | 1.82× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 4,018.0 | 2,206.0 | 1.82× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1,288.0 | 705.5 | 1.83× faster |
| fabs | 3 elements | 363.6 | 199.0 | 1.83× faster |
| random.rand | 1,024 elements | 6,200.2 | 3,387.2 | 1.83× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,315.5 | 1,811.0 | 1.83× faster |
| where(condition): 1d | 8 elements | 426.2 | 232.5 | 1.83× faster |
| fmax | 3 elements | 433.2 | 236.3 | 1.83× faster |
| Output reuse: subtract | 512 × 3, float64 | 1,021.1 | 556.5 | 1.83× faster |
| Output reuse: clip | 512 × 3, float64 | 2,608.0 | 1,420.9 | 1.84× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 473.2 | 257.7 | 1.84× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 1,698.0 | 922.5 | 1.84× faster |
| Output reuse: isinf | 512 × 3, float64 | 661.6 | 359.1 | 1.84× faster |
| integer add | 1,024 elements, int64 | 736.1 | 399.3 | 1.84× faster |
| integer subtract | 1,024 elements, int64 | 706.2 | 382.8 | 1.84× faster |
| Arguments: stack dtype | 512 × 3, float64 | 4,027.7 | 2,182.5 | 1.85× faster |
| rint | 1,024 elements | 618.9 | 335.3 | 1.85× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,496.5 | 808.5 | 1.85× faster |
| Output reuse: arctan | 8 × 3, float64 | 519.0 | 280.2 | 1.85× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 8,943.5 | 4,827.5 | 1.85× faster |
| arcsinh | 3 elements | 405.8 | 218.9 | 1.85× faster |
| frombuffer.writable | 1,024 elements | 240.2 | 129.5 | 1.85× faster |
| log1p | 3 elements | 381.3 | 205.1 | 1.86× faster |
| column stack | 1,024 elements | 2,660.7 | 1,430.5 | 1.86× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,697.5 | 911.0 | 1.86× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 4,163.5 | 2,234.0 | 1.86× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 17,521.0 | 9,396.5 | 1.86× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,435.0 | 765.5 | 1.87× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 3,782.5 | 2,017.5 | 1.87× faster |
| frombuffer.writable | 3 elements | 242.3 | 128.8 | 1.88× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 21,565.5 | 11,462.0 | 1.88× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 22,093.0 | 11,725.0 | 1.88× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,454.0 | 770.5 | 1.89× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 21,261.5 | 11,258.0 | 1.89× faster |
| Output reuse: arcsin | 8 × 3, float64 | 531.1 | 281.0 | 1.89× faster |
| Output reuse: log2 | 8 × 3, float64 | 538.3 | 284.4 | 1.89× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 3,869.0 | 2,042.0 | 1.89× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 9,341.0 | 4,922.5 | 1.90× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 2,258.0 | 1,189.5 | 1.90× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 25,832.9 | 13,558.5 | 1.91× faster |
| not equal | 1,024 elements | 610.3 | 319.3 | 1.91× faster |
| rint | 3 elements | 360.6 | 188.3 | 1.92× faster |
| fmin.different | 3 elements | 392.4 | 204.9 | 1.92× faster |
| Array method: min | 1,024 elements | 793.9 | 414.4 | 1.92× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 1,169.9 | 610.2 | 1.92× faster |
| Output reuse: isfinite | 512 × 3, float64 | 688.0 | 358.7 | 1.92× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,469.0 | 763.5 | 1.92× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,401.0 | 1,766.5 | 1.93× faster |
| arctan | 3 elements | 375.2 | 194.7 | 1.93× faster |
| Output reuse: expm1 | 8 × 3, float64 | 546.8 | 283.5 | 1.93× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 25,869.5 | 13,411.2 | 1.93× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,631.5 | 845.5 | 1.93× faster |
| less | 1,024 elements | 611.8 | 316.8 | 1.93× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 493.5 | 255.3 | 1.93× faster |
| sin out | 8 elements | 429.1 | 221.8 | 1.93× faster |
| expm1 | 3 elements | 376.9 | 194.7 | 1.94× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,478.0 | 763.5 | 1.94× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 784.9 | 405.0 | 1.94× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 22,130.5 | 11,414.5 | 1.94× faster |
| Output reuse: log1p | 8 × 3, float64 | 573.7 | 295.6 | 1.94× faster |
| greater | 1,024 elements | 622.5 | 320.5 | 1.94× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,459.0 | 750.5 | 1.94× faster |
| squeeze | 1 × 16 × 64 | 288.8 | 148.5 | 1.94× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 8,829.5 | 4,536.5 | 1.95× faster |
| greater equal | 1,024 elements | 620.5 | 318.7 | 1.95× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 22,902.5 | 11,755.0 | 1.95× faster |
| log10 | 3 elements | 383.2 | 196.5 | 1.95× faster |
| add | 3 elements | 440.9 | 225.9 | 1.95× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 9,075.5 | 4,644.5 | 1.95× faster |
| concatenate | 1,024 elements | 1,042.2 | 533.1 | 1.95× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 21,381.5 | 10,935.0 | 1.96× faster |
| less equal | 1,024 elements | 620.3 | 317.0 | 1.96× faster |
| Array method: max | 1,024 elements | 783.3 | 400.2 | 1.96× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 1,046.0 | 534.0 | 1.96× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,382.0 | 704.0 | 1.96× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 3,923.5 | 1,998.0 | 1.96× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,610.0 | 819.5 | 1.96× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 3,917.0 | 1,993.5 | 1.96× faster |
| empty like | 1,024 elements | 314.2 | 159.8 | 1.97× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,585.0 | 806.0 | 1.97× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 26,830.7 | 13,634.7 | 1.97× faster |
| searchsorted | 1,024 elements | 13,735.0 | 6,970.2 | 1.97× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 2,384.5 | 1,209.5 | 1.97× faster |
| Output reuse: rint | 512 × 3, float64 | 758.6 | 384.5 | 1.97× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 21,601.0 | 10,942.0 | 1.97× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 1,053.0 | 532.0 | 1.98× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,389.5 | 702.0 | 1.98× faster |
| log2 | 3 elements | 378.1 | 190.7 | 1.98× faster |
| Arguments: empty like shape | 512 × 3, float64 | 486.7 | 245.4 | 1.98× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 21,619.0 | 10,899.5 | 1.98× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,578.0 | 795.5 | 1.98× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,055.5 | 2,042.0 | 1.99× faster |
| where | 1,024 elements | 1,806.1 | 908.9 | 1.99× faster |
| arcsin | 3 elements | 375.1 | 188.7 | 1.99× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,115.5 | 2,068.0 | 1.99× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 6,603.5 | 3,315.0 | 1.99× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,530.0 | 1,767.0 | 2.00× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 417.2 | 208.7 | 2.00× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,067.5 | 2,034.5 | 2.00× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,506.5 | 753.5 | 2.00× faster |
| equal | 1,024 elements | 633.9 | 317.0 | 2.00× faster |
| Array method: all | 1,024 elements | 1,358.6 | 679.4 | 2.00× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,065.5 | 2,033.0 | 2.00× faster |
| log | 3 elements | 373.2 | 186.5 | 2.00× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,399.0 | 698.5 | 2.00× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,546.0 | 771.5 | 2.00× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 2,362.3 | 1,178.4 | 2.00× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,516.0 | 1,751.0 | 2.01× faster |
| Array protocol: pickle | 1,024 int64 elements | 4,839.5 | 2,409.0 | 2.01× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 6,974.5 | 3,467.0 | 2.01× faster |
| integer operator.negative | 1,024 elements, int64 | 678.0 | 336.7 | 2.01× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 4,682.0 | 2,321.0 | 2.02× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 1,092.5 | 541.5 | 2.02× faster |
| nvarray | 3 elements | 212.6 | 105.3 | 2.02× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,531.0 | 758.0 | 2.02× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 22,513.5 | 11,117.5 | 2.03× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,575.0 | 777.5 | 2.03× faster |
| integer operator.add | 1,024 elements, int64 | 788.2 | 389.0 | 2.03× faster |
| exp | 3 elements | 374.3 | 184.7 | 2.03× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 2,416.5 | 1,190.0 | 2.03× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,394.5 | 686.5 | 2.03× faster |
| zeros | 3 elements | 218.6 | 107.3 | 2.04× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,544.5 | 756.5 | 2.04× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 6,915.5 | 3,384.5 | 2.04× faster |
| negative | 1,024 elements | 625.2 | 305.6 | 2.05× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 1,033.3 | 504.3 | 2.05× faster |
| vector norm: ord=1, axis=0 | 512 elements | 2,135.6 | 1,042.1 | 2.05× faster |
| Output reuse: radians | 8 × 3, float64 | 407.9 | 198.9 | 2.05× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,982.0 | 1,453.5 | 2.05× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 6,926.5 | 3,375.0 | 2.05× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,191.5 | 579.5 | 2.06× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,988.5 | 1,452.5 | 2.06× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 21,691.0 | 10,522.5 | 2.06× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 22,336.0 | 10,807.0 | 2.07× faster |
| frombuffer | 3 elements | 251.4 | 121.6 | 2.07× faster |
| signbit | 3 elements | 364.5 | 176.3 | 2.07× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 4,860.0 | 2,349.5 | 2.07× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 21,436.0 | 10,355.0 | 2.07× faster |
| Arguments: tobytes order | 512 × 3, float64 | 1,021.1 | 493.2 | 2.07× faster |
| multiply | 3 elements | 440.2 | 212.6 | 2.07× faster |
| interp.periodic | 1,024 elements | 38,018.4 | 18,300.9 | 2.08× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,081.0 | 1,482.0 | 2.08× faster |
| take | 1,024 elements | 2,267.0 | 1,089.8 | 2.08× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,727.0 | 2,746.0 | 2.09× faster |
| Arguments: fromiter count | 8 Python integers | 764.4 | 366.5 | 2.09× faster |
| Output reuse: log10 | 8 × 3, float64 | 601.0 | 287.5 | 2.09× faster |
| Output reuse: concatenate | 8 × 3, float64 | 807.5 | 384.4 | 2.10× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 3,399.0 | 1,615.5 | 2.10× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,389.0 | 660.0 | 2.10× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,249.0 | 592.5 | 2.11× faster |
| cumprod | 1,024 elements | 5,353.6 | 2,538.4 | 2.11× faster |
| frombuffer | 1,024 elements | 252.0 | 119.2 | 2.11× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 21,548.0 | 10,187.0 | 2.12× faster |
| integer greater | 1,024 elements, int64 | 710.6 | 335.7 | 2.12× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 22,171.0 | 10,437.5 | 2.12× faster |
| argmax | 1,024 elements | 1,098.9 | 516.1 | 2.13× faster |
| where(condition): 2d | 8 × 2 | 726.6 | 340.8 | 2.13× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 2,124.0 | 994.0 | 2.14× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 1,478.8 | 692.0 | 2.14× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 3,213.0 | 1,499.5 | 2.14× faster |
| empty | 3 elements | 221.2 | 103.2 | 2.14× faster |
| copy | 3 elements | 431.8 | 201.4 | 2.14× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,237.5 | 577.0 | 2.14× faster |
| nvarray | 1,024 elements | 368.6 | 171.8 | 2.15× faster |
| subtract | 3 elements | 439.6 | 204.8 | 2.15× faster |
| pow | 1,024 elements | 16,796.1 | 7,824.5 | 2.15× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,296.5 | 1,535.5 | 2.15× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,281.5 | 1,528.5 | 2.15× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 912.0 | 424.5 | 2.15× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 4,720.5 | 2,196.5 | 2.15× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 3,030.5 | 1,409.0 | 2.15× faster |
| isnan | 3 elements | 376.8 | 174.6 | 2.16× faster |
| isinf | 3 elements | 378.1 | 175.1 | 2.16× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,198.5 | 555.0 | 2.16× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 576.3 | 266.4 | 2.16× faster |
| power | 1,024 elements | 16,980.8 | 7,838.9 | 2.17× faster |
| array | 3 elements | 406.0 | 187.1 | 2.17× faster |
| integer less | 1,024 elements, int64 | 731.0 | 336.6 | 2.17× faster |
| isfinite | 3 elements | 378.1 | 174.1 | 2.17× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 441.0 | 203.0 | 2.17× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 1,843.5 | 848.5 | 2.17× faster |
| Arguments: interp period | 512 elements | 17,423.5 | 8,018.1 | 2.17× faster |
| bitwise not | 1,024 elements | 640.7 | 294.6 | 2.17× faster |
| bitwise invert | 1,024 elements | 641.0 | 294.7 | 2.18× faster |
| Output reuse: greater equal | 512 × 3, float64 | 873.1 | 401.4 | 2.18× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 3,301.0 | 1,516.0 | 2.18× faster |
| squared distance | 1,024 elements | 1,823.4 | 836.3 | 2.18× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,278.5 | 585.5 | 2.18× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 555.4 | 254.0 | 2.19× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 765.5 | 350.0 | 2.19× faster |
| integer less equal | 1,024 elements, int64 | 731.4 | 334.3 | 2.19× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,444.0 | 658.5 | 2.19× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,771.0 | 2,175.5 | 2.19× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,279.0 | 583.0 | 2.19× faster |
| Arguments: sort descending | 512 × 3, float64 | 11,939.3 | 5,440.7 | 2.19× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,331.5 | 1,518.0 | 2.19× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 969.5 | 441.5 | 2.20× faster |
| concatenate | 3 elements | 583.7 | 265.7 | 2.20× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,235.0 | 1,472.5 | 2.20× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 3,333.5 | 1,515.5 | 2.20× faster |
| integer greater equal | 1,024 elements, int64 | 735.6 | 334.2 | 2.20× faster |
| absolute | 1,024 elements | 657.0 | 298.3 | 2.20× faster |
| operator.divmod | 3 elements | 1,060.4 | 481.4 | 2.20× faster |
| arcsinh | 1,024 elements | 17,001.9 | 7,714.6 | 2.20× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,055.2 | 478.6 | 2.20× faster |
| integer divmod | 3 elements, int64 | 1,003.2 | 454.8 | 2.21× faster |
| Output reuse: greater | 512 × 3, float64 | 885.2 | 401.3 | 2.21× faster |
| invert | 1,024 elements | 650.1 | 294.6 | 2.21× faster |
| abs | 1,024 elements | 659.2 | 298.3 | 2.21× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,484.0 | 671.0 | 2.21× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 3,886.5 | 1,756.0 | 2.21× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 50,219.0 | 22,624.5 | 2.22× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,031.5 | 1,363.0 | 2.22× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,360.0 | 1,510.0 | 2.23× faster |
| random.uniform | 1,024 elements | 7,814.2 | 3,511.1 | 2.23× faster |
| integer operator.greater | 1,024 elements, int64 | 737.4 | 331.2 | 2.23× faster |
| Arguments: argsort descending | 512 × 3, float64 | 12,544.4 | 5,626.8 | 2.23× faster |
| 3D vector addition | pre-existing rows | 476.9 | 213.8 | 2.23× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,226.0 | 549.5 | 2.23× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 3,810.0 | 1,705.5 | 2.23× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,517.0 | 2,020.0 | 2.24× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 50,577.5 | 22,612.0 | 2.24× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,394.0 | 1,516.5 | 2.24× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,240.5 | 554.0 | 2.24× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,797.5 | 802.5 | 2.24× faster |
| integer operator.less equal | 1,024 elements, int64 | 741.0 | 330.7 | 2.24× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,179.0 | 1,418.5 | 2.24× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 17,128.0 | 7,639.5 | 2.24× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,219.5 | 1,434.5 | 2.24× faster |
| diff | 1,024 elements | 2,211.4 | 985.2 | 2.24× faster |
| 2D vector addition | pre-existing rows | 477.8 | 212.6 | 2.25× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 19,191.0 | 8,515.5 | 2.25× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,235.5 | 548.0 | 2.25× faster |
| Output reuse: concatenate | 512 × 3, float64 | 5,541.0 | 2,455.4 | 2.26× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 797.0 | 353.0 | 2.26× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 4,030.0 | 1,784.5 | 2.26× faster |
| Output reuse: divide | 8 × 3, float64 | 686.8 | 304.0 | 2.26× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 4,295.0 | 1,900.5 | 2.26× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,275.0 | 564.0 | 2.26× faster |
| integer operator.less | 1,024 elements, int64 | 750.8 | 331.7 | 2.26× faster |
| copy | 1,024 elements | 641.9 | 283.5 | 2.26× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,405.5 | 1,504.0 | 2.26× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 19,138.0 | 8,449.0 | 2.27× faster |
| where(condition): 1d | 512 elements | 1,527.4 | 672.8 | 2.27× faster |
| logical xor | 3 elements | 440.4 | 193.8 | 2.27× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 17,718.0 | 7,794.5 | 2.27× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 18,432.0 | 8,101.5 | 2.28× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,242.5 | 545.5 | 2.28× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 5,014.0 | 2,199.5 | 2.28× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 16,965.5 | 7,436.0 | 2.28× faster |
| integer operator.invert | 1,024 elements, int64 | 659.4 | 288.4 | 2.29× faster |
| reshape | 1,024 elements | 632.9 | 276.8 | 2.29× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 460.0 | 201.0 | 2.29× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 807.5 | 352.5 | 2.29× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,839.5 | 803.0 | 2.29× faster |
| integer add | 3 elements, int64 | 435.4 | 190.0 | 2.29× faster |
| empty | 1,024 elements | 276.4 | 120.6 | 2.29× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,294.0 | 564.5 | 2.29× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 473.5 | 206.5 | 2.29× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 17,088.0 | 7,436.0 | 2.30× faster |
| Arguments: take clip | 512 × 3, float64 | 2,540.7 | 1,105.0 | 2.30× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,839.5 | 2,103.0 | 2.30× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,244.0 | 540.5 | 2.30× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 1,515.0 | 657.4 | 2.30× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,236.0 | 536.0 | 2.31× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,751.5 | 2,058.5 | 2.31× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,296.5 | 1,426.5 | 2.31× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,814.5 | 2,081.5 | 2.31× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,295.0 | 558.5 | 2.32× faster |
| Output reuse: add | 8 × 3, float64 | 693.6 | 299.1 | 2.32× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,290.5 | 556.5 | 2.32× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,253.0 | 540.0 | 2.32× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 19,494.5 | 8,395.5 | 2.32× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 18,702.0 | 8,053.0 | 2.32× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,014.0 | 2,159.0 | 2.32× faster |
| Array method: copy | 3 elements | 299.7 | 128.8 | 2.33× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 4,602.0 | 1,977.5 | 2.33× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 18,826.0 | 8,083.5 | 2.33× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 697.0 | 299.0 | 2.33× faster |
| copysign | 3 elements | 403.4 | 173.0 | 2.33× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,291.0 | 553.5 | 2.33× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,906.5 | 1,246.0 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 904.5 | 387.5 | 2.33× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 25,261.5 | 10,813.0 | 2.34× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 19,603.5 | 8,390.5 | 2.34× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,662.5 | 711.0 | 2.34× faster |
| integer operator.greater equal | 1,024 elements, int64 | 770.2 | 329.0 | 2.34× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 17,076.0 | 7,292.5 | 2.34× faster |
| Output reuse: multiply | 8 × 3, float64 | 693.3 | 295.8 | 2.34× faster |
| atleast 1d | 1,024 elements | 244.7 | 104.4 | 2.34× faster |
| Arguments: astype dtype | 8 × 3, float64 | 387.0 | 165.1 | 2.34× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 26,482.0 | 11,296.1 | 2.34× faster |
| sqrt out | 8 elements | 378.1 | 161.2 | 2.35× faster |
| 3D vector component-wise multiplication | pre-existing rows | 476.7 | 203.2 | 2.35× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,325.0 | 564.5 | 2.35× faster |
| atleast 1d | 3 elements | 244.1 | 103.9 | 2.35× faster |
| Output reuse: logical not | 8 × 3, float64 | 408.1 | 173.5 | 2.35× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 912.0 | 387.5 | 2.35× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 18,553.0 | 7,882.0 | 2.35× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,369.5 | 1,431.0 | 2.35× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,134.5 | 2,179.5 | 2.36× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,068.0 | 2,148.0 | 2.36× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,029.0 | 1,707.5 | 2.36× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 2,276.2 | 964.2 | 2.36× faster |
| Array method: copy | 1,024 elements | 480.1 | 203.3 | 2.36× faster |
| Array protocol: pickle | 3 int64 elements | 4,331.3 | 1,833.5 | 2.36× faster |
| 2D vector component-wise multiplication | pre-existing rows | 476.9 | 201.7 | 2.36× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,436.5 | 607.5 | 2.36× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,829.5 | 1,196.0 | 2.37× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 870.0 | 367.5 | 2.37× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 26,173.5 | 11,052.5 | 2.37× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 728.5 | 307.5 | 2.37× faster |
| Output reuse: subtract | 8 × 3, float64 | 695.2 | 293.0 | 2.37× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 17,859.0 | 7,526.5 | 2.37× faster |
| logical or | 3 elements | 446.4 | 188.0 | 2.37× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,296.5 | 546.0 | 2.37× faster |
| copysign | 1,024 elements | 1,261.9 | 531.3 | 2.38× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 3,710.5 | 1,561.5 | 2.38× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 4,700.5 | 1,977.0 | 2.38× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,285.5 | 539.5 | 2.38× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 877.0 | 368.0 | 2.38× faster |
| arctan2 | 3 elements | 482.7 | 202.5 | 2.38× faster |
| integer multiply | 3 elements, int64 | 438.0 | 183.7 | 2.38× faster |
| nonzero | 3 elements | 509.9 | 213.7 | 2.39× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 4,845.5 | 2,027.5 | 2.39× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,311.5 | 548.0 | 2.39× faster |
| radians | 3 elements | 403.0 | 168.3 | 2.39× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,989.5 | 1,666.0 | 2.39× faster |
| integer equal | 1,024 elements, int64 | 661.7 | 276.3 | 2.39× faster |
| integer remainder | 3 elements, int64 | 457.0 | 190.7 | 2.40× faster |
| 3D vector subtraction | pre-existing rows | 471.4 | 196.7 | 2.40× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,254.0 | 1,357.5 | 2.40× faster |
| Output reuse: not equal | 512 × 3, float64 | 859.7 | 358.6 | 2.40× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 17,923.5 | 7,474.0 | 2.40× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,343.5 | 560.0 | 2.40× faster |
| shape | 1,024 elements | 204.2 | 85.1 | 2.40× faster |
| integer mod | 3 elements, int64 | 457.7 | 190.7 | 2.40× faster |
| Output reuse: equal | 512 × 3, float64 | 864.8 | 360.1 | 2.40× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,808.5 | 2,001.0 | 2.40× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 961.5 | 400.0 | 2.40× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,190.5 | 2,158.0 | 2.41× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,279.5 | 2,192.5 | 2.41× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,853.5 | 1,185.0 | 2.41× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 1,296.0 | 538.0 | 2.41× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,252.0 | 2,175.5 | 2.41× faster |
| 2D vector subtraction | pre-existing rows | 472.6 | 195.7 | 2.41× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 442.0 | 183.0 | 2.42× faster |
| atleast 2d | 1,024 elements | 471.4 | 195.1 | 2.42× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 18,933.5 | 7,827.5 | 2.42× faster |
| atleast 2d | 3 elements | 472.3 | 195.1 | 2.42× faster |
| Output reuse: less | 512 × 3, float64 | 867.0 | 357.3 | 2.43× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 26,694.5 | 10,997.0 | 2.43× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,099.0 | 1,685.5 | 2.43× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,153.5 | 474.0 | 2.43× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 12,645.5 | 5,196.0 | 2.43× faster |
| divide | 3 elements | 429.7 | 176.2 | 2.44× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 25,402.5 | 10,415.0 | 2.44× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,304.5 | 534.0 | 2.44× faster |
| transpose | 16 × 64 | 366.7 | 150.0 | 2.44× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 25,897.5 | 10,590.0 | 2.45× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 4,921.5 | 2,011.0 | 2.45× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 18,654.0 | 7,615.0 | 2.45× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 19,274.0 | 7,861.5 | 2.45× faster |
| Array method: flatten | 3 elements | 322.4 | 131.5 | 2.45× faster |
| Output reuse: sign | 8 × 3, float64 | 405.9 | 165.5 | 2.45× faster |
| true divide | 3 elements | 432.4 | 176.3 | 2.45× faster |
| shape | 3 elements | 204.4 | 83.3 | 2.45× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,344.0 | 547.5 | 2.45× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 1,283.0 | 522.5 | 2.46× faster |
| transpose | 1 × 3 | 369.3 | 150.3 | 2.46× faster |
| Output reuse: rint | 8 × 3, float64 | 375.8 | 152.9 | 2.46× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 942.0 | 383.0 | 2.46× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 5,036.0 | 2,047.5 | 2.46× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,911.0 | 1,996.0 | 2.46× faster |
| unravel index | 3 elements | 787.3 | 319.9 | 2.46× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 886.0 | 360.0 | 2.46× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 736.0 | 299.0 | 2.46× faster |
| Output reuse: less equal | 512 × 3, float64 | 886.7 | 360.1 | 2.46× faster |
| deg2rad | 3 elements | 402.4 | 163.3 | 2.46× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,427.0 | 578.5 | 2.47× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 25,872.0 | 10,475.0 | 2.47× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,050.0 | 1,234.0 | 2.47× faster |
| Output reuse: sqrt | 8 × 3, float64 | 375.8 | 151.9 | 2.47× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,988.0 | 803.5 | 2.47× faster |
| integer not equal | 1,024 elements, int64 | 685.6 | 277.1 | 2.47× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 435.5 | 176.0 | 2.47× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 25,453.5 | 10,275.0 | 2.48× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 3,885.0 | 1,568.0 | 2.48× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,509.0 | 609.0 | 2.48× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,347.0 | 543.5 | 2.48× faster |
| right shift | 1,024 elements | 771.3 | 311.2 | 2.48× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 894.0 | 360.0 | 2.48× faster |
| arcsin | 1,024 elements | 6,193.2 | 2,487.5 | 2.49× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 8,072.5 | 3,242.0 | 2.49× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 1,912.5 | 767.5 | 2.49× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 2,513.4 | 1,008.6 | 2.49× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 3,425.6 | 1,374.6 | 2.49× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,163.5 | 1,670.5 | 2.49× faster |
| right shift | 3 elements | 434.3 | 174.0 | 2.50× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 664.0 | 266.0 | 2.50× faster |
| reshape | 3 elements | 641.2 | 256.7 | 2.50× faster |
| integer subtract | 3 elements, int64 | 435.0 | 174.1 | 2.50× faster |
| Array method: astype | 3 elements | 370.3 | 148.1 | 2.50× faster |
| interp.unordered | 3 elements | 794.1 | 317.5 | 2.50× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,332.5 | 532.0 | 2.50× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,048.5 | 1,615.0 | 2.51× faster |
| Output reuse: vecdot | 8 × 3, float64 | 936.4 | 373.1 | 2.51× faster |
| bitwise or | 1,024 elements | 762.0 | 303.6 | 2.51× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,311.0 | 522.0 | 2.51× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,342.5 | 534.5 | 2.51× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,359.0 | 541.0 | 2.51× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 461.0 | 183.5 | 2.51× faster |
| log1p | 1,024 elements | 8,367.4 | 3,329.4 | 2.51× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,951.0 | 1,174.0 | 2.51× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,653.5 | 2,248.0 | 2.51× faster |
| arctan | 1,024 elements | 6,236.4 | 2,479.1 | 2.52× faster |
| integer absolute | 1,024 elements, int64 | 678.5 | 269.6 | 2.52× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 674.5 | 268.0 | 2.52× faster |
| isscalar | 1,024 elements | 683.2 | 271.3 | 2.52× faster |
| isscalar | 3 elements | 684.1 | 271.4 | 2.52× faster |
| add | 1,024 elements | 803.2 | 318.6 | 2.52× faster |
| diagonal | 1 × 3 | 613.7 | 243.3 | 2.52× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 25,317.0 | 10,035.0 | 2.52× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,279.5 | 1,299.5 | 2.52× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 18,244.0 | 7,226.0 | 2.52× faster |
| integer power | 3 elements, int64 | 437.6 | 173.3 | 2.53× faster |
| integer abs | 1,024 elements, int64 | 679.4 | 268.9 | 2.53× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 5,606.5 | 2,217.5 | 2.53× faster |
| integer pow | 3 elements, int64 | 438.4 | 173.3 | 2.53× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 18,922.0 | 7,478.0 | 2.53× faster |
| operator.xor | 1,024 elements | 738.0 | 291.2 | 2.53× faster |
| divmod | 3 elements | 988.2 | 389.5 | 2.54× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 1,138.0 | 448.5 | 2.54× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,406.0 | 554.0 | 2.54× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 5,030.0 | 1,981.0 | 2.54× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 2,010.0 | 790.5 | 2.54× faster |
| flip | 1,024 elements | 414.0 | 162.6 | 2.55× faster |
| bitwise xor | 1,024 elements | 764.2 | 299.9 | 2.55× faster |
| Output reuse: signbit | 8 × 3, float64 | 380.6 | 149.3 | 2.55× faster |
| integer floor divide | 3 elements, int64 | 462.7 | 181.5 | 2.55× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,123.5 | 1,225.0 | 2.55× faster |
| Output reuse: isposinf | 512 × 3, float64 | 2,655.4 | 1,040.1 | 2.55× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 5,682.0 | 2,224.5 | 2.55× faster |
| Output reuse: ceil | 8 × 3, float64 | 403.6 | 157.9 | 2.56× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,198.5 | 2,033.5 | 2.56× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,021.5 | 1,181.5 | 2.56× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,475.0 | 576.5 | 2.56× faster |
| diagonal | 32 × 32 | 622.0 | 243.1 | 2.56× faster |
| array equiv | 1,024 elements | 1,880.3 | 734.8 | 2.56× faster |
| left shift | 3 elements | 440.3 | 171.9 | 2.56× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 21,257.0 | 8,298.0 | 2.56× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 4,395.0 | 1,711.5 | 2.57× faster |
| vstack | 1,024 elements | 2,426.8 | 943.9 | 2.57× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 746.0 | 290.0 | 2.57× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 24,294.5 | 9,443.5 | 2.57× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 741.4 | 288.1 | 2.57× faster |
| in-place right shift | 1,024 elements | 1,375.5 | 534.5 | 2.57× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,714.0 | 2,219.5 | 2.57× faster |
| log2 | 1,024 elements | 7,377.3 | 2,864.8 | 2.58× faster |
| Output reuse: left shift | 512 × 3, int64 | 1,186.2 | 460.5 | 2.58× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 3,806.5 | 1,476.0 | 2.58× faster |
| logical and | 1,024 elements | 1,664.5 | 644.8 | 2.58× faster |
| integer operator.equal | 1,024 elements, int64 | 701.6 | 271.3 | 2.59× faster |
| Output reuse: abs | 8 × 3, float64 | 390.8 | 151.1 | 2.59× faster |
| Output reuse: arctan | 512 × 3, float64 | 8,923.0 | 3,449.3 | 2.59× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,173.5 | 1,225.0 | 2.59× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,904.0 | 734.5 | 2.59× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,157.5 | 446.0 | 2.60× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 5,177.0 | 1,992.0 | 2.60× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 23,735.5 | 9,132.5 | 2.60× faster |
| bitwise and | 1,024 elements | 767.2 | 295.0 | 2.60× faster |
| interp | 3 elements | 801.8 | 308.3 | 2.60× faster |
| Output reuse: isnan | 8 × 3, float64 | 394.2 | 151.4 | 2.60× faster |
| integer operator.multiply | 1,024 elements, int64 | 854.0 | 327.9 | 2.60× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,302.0 | 2,035.0 | 2.61× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 24,393.0 | 9,362.0 | 2.61× faster |
| frombuffer.offset | 3 elements | 488.6 | 187.1 | 2.61× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 8,594.0 | 3,288.0 | 2.61× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,121.5 | 1,576.0 | 2.62× faster |
| degrees | 3 elements | 403.2 | 154.0 | 2.62× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 23,923.5 | 9,130.5 | 2.62× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,494.0 | 570.0 | 2.62× faster |
| rad2deg | 3 elements | 403.4 | 153.9 | 2.62× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 874.2 | 333.2 | 2.62× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 925.0 | 352.5 | 2.62× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 4,416.5 | 1,683.0 | 2.62× faster |
| around.decimals | 3 elements | 2,258.2 | 860.4 | 2.62× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,404.5 | 535.0 | 2.63× faster |
| round.decimals | 3 elements | 2,287.9 | 869.6 | 2.63× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 18,839.5 | 7,158.0 | 2.63× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 23,520.0 | 8,934.0 | 2.63× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 25,417.5 | 9,654.0 | 2.63× faster |
| Output reuse: positive | 8 × 3, float64 | 392.0 | 148.8 | 2.63× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,220.0 | 1,222.0 | 2.64× faster |
| hypot | 3 elements | 449.5 | 170.4 | 2.64× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 826.0 | 313.0 | 2.64× faster |
| Output reuse: floor | 8 × 3, float64 | 410.4 | 155.5 | 2.64× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 924.0 | 350.0 | 2.64× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 829.0 | 314.0 | 2.64× faster |
| Array method: flatten | 1,024 elements | 514.1 | 194.5 | 2.64× faster |
| integer operator.remainder | 3 elements, int64 | 480.6 | 181.8 | 2.64× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 4,483.0 | 1,695.0 | 2.64× faster |
| flip | 3 elements | 412.4 | 155.8 | 2.65× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 1,015.3 | 383.5 | 2.65× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 18,804.0 | 7,102.0 | 2.65× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 4,433.5 | 1,673.0 | 2.65× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,117.5 | 421.5 | 2.65× faster |
| repeat | 1,024 elements | 2,902.1 | 1,094.5 | 2.65× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,422.5 | 2,044.5 | 2.65× faster |
| Output reuse: arcsin | 512 × 3, float64 | 9,238.8 | 3,482.3 | 2.65× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,229.0 | 1,216.5 | 2.65× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,990.5 | 1,500.5 | 2.66× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 814.0 | 306.0 | 2.66× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 1,933.0 | 726.5 | 2.66× faster |
| Output reuse: invert | 8 × 3, int64 | 387.2 | 145.5 | 2.66× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,404.0 | 527.5 | 2.66× faster |
| distance | 1,024 elements | 2,353.3 | 883.5 | 2.66× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,417.0 | 2,032.5 | 2.67× faster |
| bitwise and | 3 elements | 435.9 | 163.5 | 2.67× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 3,931.5 | 1,474.5 | 2.67× faster |
| result type | 3 elements | 191.1 | 71.6 | 2.67× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 25,040.0 | 9,380.5 | 2.67× faster |
| result type | 1,024 elements | 191.4 | 71.7 | 2.67× faster |
| bitwise xor | 3 elements | 438.7 | 164.3 | 2.67× faster |
| Arguments: stack dtype | 8 × 3, float64 | 2,312.6 | 866.1 | 2.67× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,465.5 | 2,045.0 | 2.67× faster |
| bitwise or | 3 elements | 436.0 | 162.9 | 2.68× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,344.0 | 501.0 | 2.68× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,139.0 | 424.5 | 2.68× faster |
| frombuffer.offset | 1,024 elements | 490.4 | 182.7 | 2.68× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,313.5 | 489.0 | 2.69× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,509.0 | 2,050.0 | 2.69× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 18,748.5 | 6,968.5 | 2.69× faster |
| Output reuse: isinf | 8 × 3, float64 | 402.3 | 149.5 | 2.69× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,420.0 | 527.5 | 2.69× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,543.0 | 2,057.5 | 2.69× faster |
| Output reuse: log2 | 512 × 3, float64 | 10,788.2 | 4,003.9 | 2.69× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,446.0 | 536.5 | 2.70× faster |
| Output reuse: isfinite | 8 × 3, float64 | 400.1 | 148.4 | 2.70× faster |
| integer multiply | 1,024 elements, int64 | 840.5 | 311.7 | 2.70× faster |
| Output reuse: fabs | 8 × 3, float64 | 402.1 | 149.1 | 2.70× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 401.1 | 148.7 | 2.70× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 18,739.0 | 6,945.0 | 2.70× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 19,163.0 | 7,078.5 | 2.71× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 4,528.5 | 1,670.5 | 2.71× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,356.0 | 500.0 | 2.71× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,334.5 | 492.0 | 2.71× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,363.0 | 502.5 | 2.71× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,398.5 | 515.5 | 2.71× faster |
| arccos | 1,024 elements | 6,405.3 | 2,360.4 | 2.71× faster |
| count nonzero | 3 elements | 269.9 | 99.4 | 2.72× faster |
| logical xor | 1,024 elements | 1,663.9 | 612.3 | 2.72× faster |
| matmul | 1,024 elements | 902.1 | 331.4 | 2.72× faster |
| ceil | 3 elements | 411.1 | 150.6 | 2.73× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,342.0 | 491.5 | 2.73× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,077.5 | 394.5 | 2.73× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 8,136.0 | 2,971.0 | 2.74× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 24,183.5 | 8,829.0 | 2.74× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 788.1 | 287.7 | 2.74× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 8,230.0 | 3,003.5 | 2.74× faster |
| floor | 3 elements | 414.1 | 151.0 | 2.74× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,311.5 | 478.0 | 2.74× faster |
| Arguments: index range | 512 × 3, float64 | 27,114.0 | 9,872.7 | 2.75× faster |
| Output reuse: log1p | 512 × 3, float64 | 12,876.2 | 4,688.2 | 2.75× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,914.5 | 2,152.0 | 2.75× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,614.0 | 2,042.0 | 2.75× faster |
| integer operator.add | 3 elements, int64 | 478.8 | 173.8 | 2.75× faster |
| integer operator.multiply | 3 elements, int64 | 475.0 | 172.4 | 2.76× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,617.5 | 2,038.5 | 2.76× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 18,392.0 | 6,672.5 | 2.76× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 4,402.5 | 1,596.9 | 2.76× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 18,417.0 | 6,675.0 | 2.76× faster |
| squeeze | 1 × 3 | 288.1 | 104.3 | 2.76× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 3,871.5 | 1,401.5 | 2.76× faster |
| integer operator.not equal | 1,024 elements, int64 | 742.1 | 268.6 | 2.76× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,361.0 | 492.0 | 2.77× faster |
| Output reuse: negative | 8 × 3, float64 | 413.7 | 149.5 | 2.77× faster |
| Arguments: round decimals | 512 × 3, float64 | 4,072.1 | 1,466.9 | 2.78× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 8,232.5 | 2,965.5 | 2.78× faster |
| 3D vector component-wise division | pre-existing rows | 459.1 | 165.3 | 2.78× faster |
| integer operator.absolute | 1,024 elements, int64 | 705.7 | 254.0 | 2.78× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,131.0 | 407.0 | 2.78× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 23,900.0 | 8,599.5 | 2.78× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 3,858.0 | 1,388.0 | 2.78× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,383.0 | 497.5 | 2.78× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,447.5 | 520.5 | 2.78× faster |
| cos | 3 elements | 414.9 | 149.0 | 2.78× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 23,859.5 | 8,566.0 | 2.79× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 19,014.5 | 6,815.0 | 2.79× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 1,116.5 | 400.0 | 2.79× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,335.0 | 1,193.5 | 2.79× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,510.5 | 540.5 | 2.79× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,830.5 | 2,086.0 | 2.80× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,136.5 | 406.5 | 2.80× faster |
| tan | 3 elements | 416.4 | 148.7 | 2.80× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,441.5 | 514.5 | 2.80× faster |
| diag | 3 elements | 1,015.6 | 361.4 | 2.81× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,147.0 | 408.0 | 2.81× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,146.5 | 407.5 | 2.81× faster |
| logical and | 3 elements | 444.8 | 158.0 | 2.82× faster |
| sort | 3 elements, non-monotonic | 811.0 | 287.9 | 2.82× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,139.5 | 404.5 | 2.82× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,321.0 | 1,533.0 | 2.82× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 699.7 | 248.1 | 2.82× faster |
| fliplr | 1,024 elements | 352.9 | 125.1 | 2.82× faster |
| fliplr | 3 elements | 358.3 | 127.0 | 2.82× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 1,124.5 | 398.5 | 2.82× faster |
| unique: return counts | 512 elements | 13,345.3 | 4,726.5 | 2.82× faster |
| 2D vector component-wise division | pre-existing rows | 461.7 | 163.4 | 2.83× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,508.5 | 1,241.0 | 2.83× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,348.5 | 1,538.0 | 2.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,385.0 | 489.5 | 2.83× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,107.0 | 391.0 | 2.83× faster |
| sin | 3 elements | 416.7 | 147.0 | 2.83× faster |
| power | 3 elements | 478.5 | 168.8 | 2.83× faster |
| argmin | 1,024 elements | 1,093.4 | 385.5 | 2.84× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 695.5 | 245.0 | 2.84× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 2,098.1 | 739.0 | 2.84× faster |
| Output reuse: hypot | 8 × 3, float64 | 864.8 | 304.5 | 2.84× faster |
| operator.right shift | 3 elements | 467.0 | 164.4 | 2.84× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,481.5 | 1,225.0 | 2.84× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,387.5 | 487.5 | 2.85× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,406.5 | 494.0 | 2.85× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,594.5 | 1,613.0 | 2.85× faster |
| integer less | 3 elements, int64 | 438.8 | 154.0 | 2.85× faster |
| isposinf | 1,024 elements | 2,193.8 | 769.9 | 2.85× faster |
| arccos | 3 elements | 410.5 | 144.0 | 2.85× faster |
| Output reuse: isneginf | 512 × 3, float64 | 2,141.5 | 750.3 | 2.85× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,404.0 | 1,192.5 | 2.85× faster |
| integer less equal | 3 elements, int64 | 438.9 | 153.7 | 2.86× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,379.0 | 1,532.5 | 2.86× faster |
| operator.right shift | 1,024 elements | 869.2 | 304.1 | 2.86× faster |
| integer operator.subtract | 3 elements, int64 | 472.3 | 165.1 | 2.86× faster |
| around.decimals | 1,024 elements | 3,599.0 | 1,257.9 | 2.86× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 2,264.5 | 791.0 | 2.86× faster |
| Output reuse: arccos | 512 × 3, float64 | 9,593.5 | 3,345.2 | 2.87× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,259.0 | 439.0 | 2.87× faster |
| Output reuse: sign | 512 × 3, float64 | 1,726.8 | 601.9 | 2.87× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,399.5 | 1,532.5 | 2.87× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,702.5 | 2,333.0 | 2.87× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 13,522.0 | 4,705.0 | 2.87× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 1,095.0 | 381.0 | 2.87× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,376.5 | 478.5 | 2.88× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,428.5 | 496.5 | 2.88× faster |
| integer greater equal | 3 elements, int64 | 441.5 | 153.4 | 2.88× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,254.0 | 435.5 | 2.88× faster |
| Arguments: take wrap | 512 × 3, float64 | 3,175.6 | 1,102.8 | 2.88× faster |
| integer greater | 3 elements, int64 | 441.9 | 153.4 | 2.88× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,401.5 | 1,526.0 | 2.88× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 2,061.0 | 713.5 | 2.89× faster |
| inner | 1,024 elements | 819.0 | 283.5 | 2.89× faster |
| pow | 3 elements | 484.3 | 167.6 | 2.89× faster |
| integer operator.power | 3 elements, int64 | 462.4 | 160.0 | 2.89× faster |
| greater | 3 elements | 448.7 | 155.2 | 2.89× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,548.5 | 1,227.0 | 2.89× faster |
| integer equal | 3 elements, int64 | 443.3 | 153.2 | 2.89× faster |
| equal | 3 elements | 448.1 | 154.8 | 2.89× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 17,956.5 | 6,202.0 | 2.90× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,579.0 | 1,581.5 | 2.90× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 13,400.0 | 4,625.0 | 2.90× faster |
| round.decimals | 1,024 elements | 3,644.8 | 1,258.0 | 2.90× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 17,898.0 | 6,174.5 | 2.90× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 1,157.0 | 399.0 | 2.90× faster |
| column stack | 3 elements | 1,650.6 | 568.9 | 2.90× faster |
| array equal | 1,024 elements | 1,630.3 | 561.7 | 2.90× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,126.0 | 387.5 | 2.91× faster |
| not equal | 3 elements | 448.6 | 154.2 | 2.91× faster |
| less | 3 elements | 453.1 | 155.7 | 2.91× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,448.5 | 1,528.0 | 2.91× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,207.5 | 414.5 | 2.91× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,705.0 | 2,301.5 | 2.91× faster |
| operator.left shift | 3 elements | 471.9 | 161.9 | 2.91× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,249.5 | 428.0 | 2.92× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,239.5 | 424.5 | 2.92× faster |
| random.randint | 1,024 elements | 11,734.9 | 4,016.7 | 2.92× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 3,940.0 | 1,347.0 | 2.93× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,883.0 | 2,348.0 | 2.93× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 4,474.0 | 1,526.0 | 2.93× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,606.0 | 1,568.0 | 2.94× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 1,104.5 | 376.0 | 2.94× faster |
| dot | 1,024 elements | 688.7 | 233.4 | 2.95× faster |
| broadcast arrays | 1,024 elements | 1,052.2 | 356.4 | 2.95× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,707.0 | 1,255.0 | 2.95× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,256.5 | 425.0 | 2.96× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,276.0 | 431.5 | 2.96× faster |
| greater equal | 3 elements | 450.1 | 152.2 | 2.96× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 701.0 | 237.0 | 2.96× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 702.5 | 237.0 | 2.96× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 5,325.2 | 1,796.3 | 2.96× faster |
| diag | 32 elements | 1,362.4 | 459.2 | 2.97× faster |
| Output reuse: divmod | 512 × 3, float64 | 14,949.3 | 5,034.6 | 2.97× faster |
| operator.floordiv | 3 elements | 516.4 | 173.9 | 2.97× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,240.5 | 1,426.0 | 2.97× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,952.5 | 2,335.0 | 2.98× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,219.5 | 409.5 | 2.98× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 4,468.5 | 1,500.0 | 2.98× faster |
| logical not | 3 elements | 409.2 | 137.3 | 2.98× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,390.5 | 466.5 | 2.98× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,140.5 | 1,053.5 | 2.98× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,780.5 | 1,265.0 | 2.99× faster |
| operator.matmul | 1,024 elements | 876.6 | 293.3 | 2.99× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 4,679.0 | 1,565.0 | 2.99× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 4,518.0 | 1,510.0 | 2.99× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 1,256.7 | 419.5 | 3.00× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 603.5 | 201.4 | 3.00× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,143.5 | 381.5 | 3.00× faster |
| integer maximum | 3 elements, int64 | 447.1 | 149.1 | 3.00× faster |
| integer minimum | 3 elements, int64 | 447.2 | 149.1 | 3.00× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,142.5 | 380.5 | 3.00× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 4,490.0 | 1,495.0 | 3.00× faster |
| integer operator.bitwise or | 3 elements, int64 | 469.6 | 156.3 | 3.00× faster |
| invert | 3 elements | 405.7 | 135.0 | 3.01× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 7,853.0 | 2,612.0 | 3.01× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,268.0 | 1,419.5 | 3.01× faster |
| broadcast arrays | 3 elements | 1,068.0 | 355.1 | 3.01× faster |
| expm1 | 1,024 elements | 7,433.7 | 2,471.3 | 3.01× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 3,751.5 | 1,245.5 | 3.01× faster |
| integer operator.bitwise and | 3 elements, int64 | 470.5 | 156.2 | 3.01× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,779.0 | 1,254.5 | 3.01× faster |
| vstack | 3 elements | 1,838.5 | 610.0 | 3.01× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 7,853.0 | 2,605.5 | 3.01× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 1,508.0 | 500.0 | 3.02× faster |
| integer not equal | 3 elements, int64 | 463.2 | 153.5 | 3.02× faster |
| integer true divide | 3 elements, int64 | 882.4 | 292.4 | 3.02× faster |
| bitwise invert | 3 elements | 406.2 | 134.6 | 3.02× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,139.5 | 377.5 | 3.02× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,751.0 | 1,242.0 | 3.02× faster |
| bitwise not | 3 elements | 406.0 | 134.4 | 3.02× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 4,721.0 | 1,562.5 | 3.02× faster |
| flatnonzero | 3 elements | 907.8 | 300.4 | 3.02× faster |
| variable-count repeat | 512 elements, float64, reversed | 15,500.5 | 5,129.0 | 3.02× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,003.5 | 1,323.5 | 3.02× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,768.5 | 1,245.0 | 3.03× faster |
| integer negative | 3 elements, int64 | 410.5 | 135.6 | 3.03× faster |
| operator.xor | 3 elements | 476.2 | 157.3 | 3.03× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,306.5 | 431.5 | 3.03× faster |
| vecdot | 1,024 elements | 820.4 | 270.6 | 3.03× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,782.5 | 1,245.5 | 3.04× faster |
| integer positive | 3 elements, int64 | 406.6 | 133.8 | 3.04× faster |
| integer divide | 3 elements, int64 | 889.5 | 292.7 | 3.04× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,406.0 | 462.5 | 3.04× faster |
| positive | 3 elements | 405.6 | 133.4 | 3.04× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,454.7 | 478.3 | 3.04× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,308.5 | 430.0 | 3.04× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,498.0 | 1,477.5 | 3.04× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,914.0 | 1,285.5 | 3.04× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,650.5 | 1,198.5 | 3.05× faster |
| ptp | 1,024 elements | 2,440.1 | 801.0 | 3.05× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,264.5 | 415.0 | 3.05× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,516.5 | 2,136.0 | 3.05× faster |
| isneginf | 1,024 elements | 1,757.0 | 575.5 | 3.05× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 21,715.5 | 7,112.5 | 3.05× faster |
| random.rand | 3 elements | 538.7 | 176.3 | 3.06× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 3,764.5 | 1,232.0 | 3.06× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,627.5 | 1,512.5 | 3.06× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,357.0 | 443.5 | 3.06× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,278.0 | 1,070.5 | 3.06× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,832.5 | 2,231.0 | 3.06× faster |
| sign | 3 elements | 414.7 | 135.3 | 3.07× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,485.0 | 484.0 | 3.07× faster |
| minimum | 3 elements | 457.7 | 149.0 | 3.07× faster |
| maximum | 3 elements | 452.5 | 147.3 | 3.07× faster |
| bool | scalar 1,024 | 257.0 | 83.6 | 3.07× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 3,816.5 | 1,241.0 | 3.08× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,864.2 | 606.0 | 3.08× faster |
| bool | scalar 3 | 256.4 | 83.3 | 3.08× faster |
| maximum | 1,024 elements | 841.8 | 272.7 | 3.09× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 21,558.5 | 6,983.5 | 3.09× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,354.0 | 438.0 | 3.09× faster |
| ones | 1,024 elements | 1,181.8 | 381.9 | 3.09× faster |
| Array method: prod | 1,024 elements | 1,722.2 | 556.5 | 3.09× faster |
| integer abs | 3 elements, int64 | 401.8 | 129.8 | 3.10× faster |
| variable-count repeat | 512 elements, int64, reversed | 15,730.0 | 5,079.0 | 3.10× faster |
| Output reuse: floor divide | 512 × 3, float64 | 13,751.1 | 4,433.3 | 3.10× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,385.5 | 446.5 | 3.10× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,280.5 | 412.5 | 3.10× faster |
| Arguments: tobytes order | 8 × 3, float64 | 480.8 | 154.8 | 3.11× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 12,002.5 | 3,864.0 | 3.11× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 3,795.5 | 1,219.5 | 3.11× faster |
| less equal | 3 elements | 476.5 | 153.1 | 3.11× faster |
| eye | 2 × 2 | 1,049.2 | 337.1 | 3.11× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,492.5 | 479.5 | 3.11× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 1,134.2 | 364.3 | 3.11× faster |
| variable-count repeat | 512 elements, int64, contiguous | 15,047.0 | 4,830.0 | 3.12× faster |
| Array method: prod | 3 elements | 658.0 | 211.2 | 3.12× faster |
| in-place floor divide | 3 elements | 991.0 | 318.0 | 3.12× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,325.0 | 425.0 | 3.12× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,405.5 | 449.0 | 3.13× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,971.5 | 1,268.0 | 3.13× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,848.0 | 1,547.5 | 3.13× faster |
| squared length | 1,024 elements | 711.7 | 227.1 | 3.13× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,454.5 | 1,420.5 | 3.14× faster |
| integer absolute | 3 elements, int64 | 408.4 | 130.2 | 3.14× faster |
| remainder | 3 elements | 459.9 | 146.6 | 3.14× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,475.5 | 1,426.0 | 3.14× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 369.9 | 117.8 | 3.14× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 3,788.5 | 1,204.0 | 3.15× faster |
| left shift | 1,024 elements | 750.7 | 238.5 | 3.15× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,320.5 | 419.5 | 3.15× faster |
| variable-count repeat | 512 elements, float64, contiguous | 15,197.0 | 4,824.0 | 3.15× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,596.5 | 506.3 | 3.15× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 2,014.4 | 638.8 | 3.15× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,365.5 | 432.5 | 3.16× faster |
| Arguments: take wrap | 8 × 3, float64 | 1,063.3 | 336.4 | 3.16× faster |
| mod | 3 elements | 463.9 | 146.4 | 3.17× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,941.0 | 1,243.5 | 3.17× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,812.5 | 1,200.5 | 3.18× faster |
| arange | 1,024 elements | 735.9 | 231.5 | 3.18× faster |
| Arguments: stack axis | 8 × 3, float64 | 2,413.8 | 759.3 | 3.18× faster |
| integer operator.less equal | 3 elements, int64 | 469.4 | 147.6 | 3.18× faster |
| array equiv | 3 elements | 1,509.2 | 474.1 | 3.18× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,249.5 | 1,648.5 | 3.18× faster |
| minimum | 1,024 elements | 855.7 | 268.6 | 3.19× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 1,169.2 | 366.8 | 3.19× faster |
| nanmax | 1,024 elements, finite/NaN | 2,847.0 | 892.0 | 3.19× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,379.0 | 432.0 | 3.19× faster |
| array equal | 3 elements | 1,220.7 | 381.6 | 3.20× faster |
| integer operator.greater equal | 3 elements, int64 | 472.8 | 147.6 | 3.20× faster |
| integer operator.greater | 3 elements, int64 | 471.4 | 146.5 | 3.22× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,172.0 | 1,296.5 | 3.22× faster |
| diff | 3 elements | 1,705.6 | 529.9 | 3.22× faster |
| integer operator.equal | 3 elements, int64 | 474.7 | 147.4 | 3.22× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,472.0 | 456.5 | 3.22× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,249.5 | 1,317.5 | 3.23× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,556.0 | 480.5 | 3.24× faster |
| Output reuse: clip | 8 × 3, float64 | 1,921.3 | 593.3 | 3.24× faster |
| integer positive | 1,024 elements, int64 | 633.4 | 195.5 | 3.24× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,881.5 | 1,506.5 | 3.24× faster |
| Arguments: reshape copy | 8 × 3, float64 | 1,181.9 | 363.9 | 3.25× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,336.0 | 411.0 | 3.25× faster |
| linspace: dtype=float64 | 512 samples | 6,134.5 | 1,886.6 | 3.25× faster |
| Arguments: unique equal nan | 512 elements | 12,074.3 | 3,709.7 | 3.25× faster |
| sum method: out | 8 × 4 × 3, float64 | 1,801.6 | 553.3 | 3.26× faster |
| stack | 1,024 elements | 2,924.6 | 897.9 | 3.26× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,336.8 | 410.2 | 3.26× faster |
| integer operator.true divide | 3 elements, int64 | 911.4 | 279.6 | 3.26× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,516.0 | 465.0 | 3.26× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,093.0 | 1,254.5 | 3.26× faster |
| Arguments: diff order axis | 512 × 3, float64 | 9,865.6 | 3,020.8 | 3.27× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 1,110.8 | 340.1 | 3.27× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,409.5 | 431.0 | 3.27× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,058.0 | 1,240.0 | 3.27× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,784.0 | 1,459.5 | 3.28× faster |
| log10 | 1,024 elements | 9,358.5 | 2,846.3 | 3.29× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,338.5 | 407.0 | 3.29× faster |
| linspace: dtype=int64 | 512 samples | 7,848.0 | 2,386.1 | 3.29× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,198.5 | 1,580.5 | 3.29× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,356.5 | 412.0 | 3.29× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,227.0 | 1,283.0 | 3.29× faster |
| full like | 1,024 elements | 1,144.6 | 347.1 | 3.30× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 710.1 | 215.3 | 3.30× faster |
| Arguments: take clip | 8 × 3, float64 | 1,088.8 | 329.9 | 3.30× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,290.0 | 1,297.5 | 3.31× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,350.0 | 407.5 | 3.31× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 3,834.5 | 1,157.0 | 3.31× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,494.0 | 450.5 | 3.32× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 7,379.6 | 2,224.9 | 3.32× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,128.0 | 1,242.5 | 3.32× faster |
| full | 1,024 elements | 1,004.1 | 302.2 | 3.32× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,427.5 | 429.5 | 3.32× faster |
| linspace: dtype=bool | 512 samples | 7,058.1 | 2,121.8 | 3.33× faster |
| Array method: any | 3 elements | 1,110.5 | 333.6 | 3.33× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 4,027.5 | 1,209.5 | 3.33× faster |
| ones like | 1,024 elements | 1,388.3 | 416.8 | 3.33× faster |
| moveaxis | 16 × 64 | 2,089.6 | 627.3 | 3.33× faster |
| eye | 32 × 32 | 1,442.2 | 432.8 | 3.33× faster |
| Output reuse: argmax | 8 × 3, float64 | 896.2 | 268.9 | 3.33× faster |
| Array protocol: reversed | 1,024 int64 elements | 26,468.9 | 7,934.8 | 3.34× faster |
| trace | 32 × 32 | 1,033.3 | 309.4 | 3.34× faster |
| moveaxis | 1 × 3 | 2,101.6 | 629.2 | 3.34× faster |
| sqrt | 3 elements | 400.5 | 119.9 | 3.34× faster |
| in-place power | 3 elements | 468.5 | 140.0 | 3.35× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,431.0 | 427.5 | 3.35× faster |
| Output reuse: log10 | 512 × 3, float64 | 13,631.6 | 4,071.9 | 3.35× faster |
| cumsum | 1,024 elements | 3,928.4 | 1,172.8 | 3.35× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,582.5 | 1,362.5 | 3.36× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 3,755.0 | 1,116.0 | 3.36× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 878.5 | 261.0 | 3.37× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,043.0 | 1,495.0 | 3.37× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 2,346.3 | 694.4 | 3.38× faster |
| integer operator.less | 3 elements, int64 | 500.8 | 148.2 | 3.38× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,473.0 | 1,619.0 | 3.38× faster |
| Output reuse: fmin | 8 × 3, float64 | 712.4 | 210.4 | 3.39× faster |
| Arguments: clip bounds | 512 × 3, float64 | 2,759.6 | 813.8 | 3.39× faster |
| integer operator.negative | 3 elements, int64 | 435.8 | 128.5 | 3.39× faster |
| arange | 3 elements | 444.0 | 130.6 | 3.40× faster |
| integer operator.not equal | 3 elements, int64 | 498.7 | 146.6 | 3.40× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,502.5 | 441.5 | 3.40× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,537.0 | 451.0 | 3.41× faster |
| Output reuse: sum | 512 × 3, float64 | 8,914.3 | 2,615.4 | 3.41× faster |
| Output reuse: expm1 | 512 × 3, float64 | 11,565.6 | 3,391.8 | 3.41× faster |
| Arguments: searchsorted right | 512 elements | 1,076.6 | 315.7 | 3.41× faster |
| absolute | 3 elements | 413.7 | 121.3 | 3.41× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,966.6 | 576.3 | 3.41× faster |
| trace | 1 × 3 | 989.1 | 289.8 | 3.41× faster |
| all | 1,024 elements | 2,141.4 | 627.2 | 3.41× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,404.5 | 411.0 | 3.42× faster |
| Output reuse: argmin | 8 × 3, float64 | 890.4 | 260.2 | 3.42× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,259.5 | 368.0 | 3.42× faster |
| take | 3 elements | 864.7 | 252.5 | 3.42× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,470.5 | 428.5 | 3.43× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,906.0 | 1,138.0 | 3.43× faster |
| abs | 3 elements | 414.0 | 120.5 | 3.44× faster |
| Arguments: clip aliases | 512 × 3, float64 | 3,233.5 | 940.1 | 3.44× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 2,395.7 | 696.1 | 3.44× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 21,088.5 | 6,127.5 | 3.44× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,197.5 | 1,510.0 | 3.44× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,860.5 | 1,412.0 | 3.44× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 890.0 | 258.5 | 3.44× faster |
| 3D vector absolute value | pre-existing rows | 414.6 | 120.4 | 3.44× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 19,844.0 | 5,749.0 | 3.45× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,872.0 | 1,411.0 | 3.45× faster |
| where(condition): 2d | 512 × 2 | 5,526.7 | 1,600.5 | 3.45× faster |
| 2D vector absolute value | pre-existing rows | 413.9 | 119.7 | 3.46× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,268.5 | 366.5 | 3.46× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,590.9 | 458.8 | 3.47× faster |
| rollaxis | 1 × 3 | 623.0 | 179.4 | 3.47× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 6,248.5 | 1,796.0 | 3.48× faster |
| Array protocol: contains | 1,024 int64 elements | 1,980.5 | 569.2 | 3.48× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,598.4 | 458.2 | 3.49× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,842.5 | 1,388.0 | 3.49× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 18,500.5 | 5,294.0 | 3.49× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,436.5 | 411.0 | 3.50× faster |
| rollaxis | 16 × 64 | 618.9 | 176.7 | 3.50× faster |
| outer | 1,024 elements | 12,220.6 | 3,488.1 | 3.50× faster |
| in-place left shift | 1,024 elements | 1,228.0 | 350.5 | 3.50× faster |
| Arguments: index range | 8 × 3, float64 | 2,254.0 | 643.2 | 3.50× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,476.0 | 421.0 | 3.51× faster |
| nanmin | 1,024 elements, finite/NaN | 2,856.4 | 814.5 | 3.51× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,398.0 | 1,253.0 | 3.51× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 6,312.0 | 1,796.0 | 3.51× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,242.0 | 1,206.5 | 3.52× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 27,883.5 | 7,900.0 | 3.53× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 21,689.5 | 6,132.5 | 3.54× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 20,006.0 | 5,656.0 | 3.54× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,629.1 | 460.4 | 3.54× faster |
| int64 | scalar 1,024 | 291.1 | 82.2 | 3.54× faster |
| sin out | 512 elements | 3,988.2 | 1,124.8 | 3.55× faster |
| Output reuse: round | 512 × 3, float64 | 1,410.0 | 395.9 | 3.56× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,442.5 | 405.0 | 3.56× faster |
| Output reuse: fmin | 512 × 3, float64 | 1,462.9 | 409.6 | 3.57× faster |
| ix  | 1,024 elements | 2,160.9 | 605.0 | 3.57× faster |
| sin | 1,024 elements | 6,871.4 | 1,923.4 | 3.57× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 3,149.3 | 881.5 | 3.57× faster |
| Output reuse: ptp | 8 × 3, float64 | 3,304.6 | 924.9 | 3.57× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,875.5 | 1,363.0 | 3.58× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 3,207.0 | 896.4 | 3.58× faster |
| intp | scalar 1,024 | 291.0 | 81.3 | 3.58× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 22,057.0 | 6,161.5 | 3.58× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 4,200.0 | 1,172.0 | 3.58× faster |
| integer operator.invert | 3 elements, int64 | 455.2 | 126.9 | 3.59× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 21,724.5 | 6,015.5 | 3.61× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 6,439.0 | 1,781.5 | 3.61× faster |
| operator.left shift | 1,024 elements | 788.8 | 218.0 | 3.62× faster |
| integer operator.positive | 3 elements, int64 | 454.2 | 125.5 | 3.62× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,508.0 | 415.5 | 3.63× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,467.5 | 403.5 | 3.64× faster |
| Array method: sum | 1,024 elements | 841.9 | 231.2 | 3.64× faster |
| 3D vector unary plus | pre-existing rows | 457.8 | 125.7 | 3.64× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,602.5 | 1,263.5 | 3.64× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 13,087.5 | 3,592.0 | 3.64× faster |
| Output reuse: degrees | 512 × 3, float64 | 2,411.6 | 661.8 | 3.64× faster |
| Output reuse: copysign | 8 × 3, float64 | 686.8 | 188.1 | 3.65× faster |
| Output reuse: cos | 512 × 3, float64 | 10,672.1 | 2,922.4 | 3.65× faster |
| negative | 3 elements | 443.7 | 121.4 | 3.65× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 12,957.0 | 3,543.5 | 3.66× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 2,205.0 | 603.0 | 3.66× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 11,977.0 | 3,269.5 | 3.66× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 12,039.5 | 3,284.5 | 3.67× faster |
| 2D vector unary plus | pre-existing rows | 459.9 | 125.3 | 3.67× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,748.5 | 1,293.5 | 3.67× faster |
| integer operator.positive | 1,024 elements, int64 | 694.8 | 189.2 | 3.67× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 778.0 | 211.6 | 3.68× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 13,065.0 | 3,549.5 | 3.68× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 6,857.5 | 1,860.5 | 3.69× faster |
| Output reuse: maximum | 512 × 3, float64 | 1,466.6 | 397.8 | 3.69× faster |
| Output reuse: stack | 8 × 3, float64 | 2,425.1 | 657.6 | 3.69× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 13,172.5 | 3,570.5 | 3.69× faster |
| integer operator.absolute | 3 elements, int64 | 453.9 | 123.0 | 3.69× faster |
| Arguments: fromiter count | 512 Python integers | 10,317.2 | 2,795.8 | 3.69× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,648.0 | 1,530.5 | 3.69× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,673.5 | 1,536.0 | 3.69× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 12,181.0 | 3,293.0 | 3.70× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,644.0 | 1,524.5 | 3.70× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 3,398.7 | 917.2 | 3.71× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 11,958.0 | 3,226.5 | 3.71× faster |
| ix  | 3 elements | 2,172.3 | 586.0 | 3.71× faster |
| Output reuse: fmax | 512 × 3, float64 | 1,521.9 | 409.9 | 3.71× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 2,649.9 | 713.6 | 3.71× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 775.4 | 208.8 | 3.71× faster |
| ravel multi index | 3 elements | 998.7 | 268.7 | 3.72× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,363.5 | 366.5 | 3.72× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,646.0 | 1,247.0 | 3.73× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,850.5 | 1,301.5 | 3.73× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,662.5 | 1,250.0 | 3.73× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,574.0 | 1,224.5 | 3.74× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,670.0 | 1,517.0 | 3.74× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,698.0 | 988.0 | 3.74× faster |
| logical or | 1,024 elements | 1,663.1 | 444.3 | 3.74× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,651.0 | 1,242.5 | 3.74× faster |
| Array method: max | 3 elements | 600.6 | 160.4 | 3.74× faster |
| int64 | scalar 3 | 312.3 | 83.3 | 3.75× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 19,839.0 | 5,290.5 | 3.75× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,633.0 | 1,234.5 | 3.75× faster |
| Output reuse: positive | 512 × 3, float64 | 1,013.8 | 270.0 | 3.75× faster |
| Array protocol: iter | 1,024 int64 elements | 29,052.8 | 7,733.6 | 3.76× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 12,104.5 | 3,221.5 | 3.76× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,522.0 | 405.0 | 3.76× faster |
| Output reuse: minimum | 512 × 3, float64 | 1,467.3 | 389.9 | 3.76× faster |
| linspace: retstep=True | 512 samples | 5,845.5 | 1,547.1 | 3.78× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,463.5 | 387.0 | 3.78× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 1,150.0 | 304.0 | 3.78× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 4,001.0 | 1,057.5 | 3.78× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,658.0 | 1,231.0 | 3.78× faster |
| cos | 1,024 elements | 7,648.7 | 2,019.5 | 3.79× faster |
| intp | scalar 3 | 308.9 | 81.5 | 3.79× faster |
| Output reuse: fmax | 8 × 3, float64 | 775.7 | 204.3 | 3.80× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 2,276.8 | 598.9 | 3.80× faster |
| Output reuse: minimum | 8 × 3, float64 | 711.7 | 187.0 | 3.81× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 5,307.5 | 1,394.0 | 3.81× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 19,228.0 | 5,049.0 | 3.81× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,749.0 | 1,246.0 | 3.81× faster |
| fromiter | 1,024 elements | 19,804.5 | 5,194.5 | 3.81× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 2,002.0 | 525.0 | 3.81× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 1,176.5 | 308.5 | 3.81× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,747.0 | 1,244.5 | 3.81× faster |
| cross | 1,024 × 3 | 24,601.2 | 6,447.5 | 3.82× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 9,707.6 | 2,542.4 | 3.82× faster |
| Output reuse: sin | 512 × 3, float64 | 10,385.0 | 2,715.3 | 3.82× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,050.5 | 1,058.5 | 3.83× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 3,924.9 | 1,025.5 | 3.83× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 5,220.5 | 1,362.5 | 3.83× faster |
| vector norm: ord=0, axis=0 | 512 elements | 3,484.3 | 907.3 | 3.84× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,019.5 | 1,305.0 | 3.85× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 3,719.5 | 966.0 | 3.85× faster |
| Output reuse: maximum | 8 × 3, float64 | 715.8 | 185.9 | 3.85× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,442.0 | 374.5 | 3.85× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 9,808.2 | 2,546.0 | 3.85× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 3,901.4 | 1,010.7 | 3.86× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,112.5 | 1,323.0 | 3.86× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 22,745.0 | 5,883.5 | 3.87× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 11,961.5 | 3,094.0 | 3.87× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,299.5 | 336.0 | 3.87× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 4,049.6 | 1,045.7 | 3.87× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 5,548.0 | 1,432.5 | 3.87× faster |
| Output reuse: tan | 512 × 3, float64 | 11,164.8 | 2,881.6 | 3.87× faster |
| argwhere | 1,024 elements | 5,334.5 | 1,375.7 | 3.88× faster |
| bincount | 1,024 elements | 1,274.5 | 328.3 | 3.88× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,561.0 | 402.0 | 3.88× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,903.5 | 1,262.5 | 3.88× faster |
| 3D vector negation | pre-existing rows | 442.4 | 113.9 | 3.88× faster |
| Array method: min | 3 elements | 629.3 | 161.6 | 3.89× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 12,262.0 | 3,148.5 | 3.89× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,911.5 | 1,003.5 | 3.90× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,576.5 | 1,427.0 | 3.91× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 22,779.0 | 5,821.0 | 3.91× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 14,028.5 | 3,584.0 | 3.91× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,582.5 | 1,425.5 | 3.92× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,295.0 | 1,095.5 | 3.92× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 6,000.0 | 1,524.5 | 3.94× faster |
| in-place bitwise xor | 1,024 elements | 1,193.5 | 303.0 | 3.94× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 14,148.5 | 3,589.5 | 3.94× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,814.5 | 1,221.0 | 3.94× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,353.5 | 1,104.0 | 3.94× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 11,552.0 | 2,924.0 | 3.95× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 11,406.0 | 2,883.0 | 3.96× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 926.0 | 234.0 | 3.96× faster |
| expand dims | 3 elements | 1,289.7 | 325.5 | 3.96× faster |
| broadcast shapes | 3 elements | 1,115.0 | 280.3 | 3.98× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,951.5 | 1,495.5 | 3.98× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 12,398.5 | 3,115.0 | 3.98× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 12,600.0 | 3,153.5 | 4.00× faster |
| expand dims | 1,024 elements | 1,303.5 | 326.2 | 4.00× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 14,017.5 | 3,502.5 | 4.00× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 3,997.1 | 997.3 | 4.01× faster |
| linspace: endpoint=False | 512 samples | 5,133.9 | 1,280.4 | 4.01× faster |
| full like | 3 elements | 862.3 | 215.0 | 4.01× faster |
| hstack | 1,024 elements | 2,133.9 | 531.9 | 4.01× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 14,258.0 | 3,549.0 | 4.02× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 5,048.0 | 1,256.0 | 4.02× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 7,662.0 | 1,901.5 | 4.03× faster |
| Arguments: index tuple | 512 × 3, float64 | 1,696.1 | 420.4 | 4.03× faster |
| Output reuse: radians | 512 × 3, float64 | 2,424.3 | 600.3 | 4.04× faster |
| Output reuse: copysign | 512 × 3, float64 | 1,934.3 | 478.9 | 4.04× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 5,245.0 | 1,295.0 | 4.05× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,865.0 | 1,448.0 | 4.05× faster |
| broadcast shapes | 1,024 elements | 1,133.3 | 279.5 | 4.05× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 2,680.5 | 661.0 | 4.06× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,723.5 | 425.0 | 4.06× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 11,700.0 | 2,885.0 | 4.06× faster |
| Arguments: searchsorted right | 8 elements | 1,038.5 | 255.5 | 4.06× faster |
| Output reuse: logical not | 512 × 3, float64 | 1,505.4 | 369.9 | 4.07× faster |
| linalg.norm | 1,024 elements | 1,302.4 | 319.6 | 4.08× faster |
| identity | 2 × 2 | 1,463.1 | 359.0 | 4.08× faster |
| unique: return index | 512 elements | 14,994.5 | 3,675.8 | 4.08× faster |
| tan | 1,024 elements | 8,126.7 | 1,990.1 | 4.08× faster |
| full | 3 elements | 705.4 | 172.7 | 4.08× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 12,589.5 | 3,081.0 | 4.09× faster |
| stack | 3 elements | 1,997.3 | 488.7 | 4.09× faster |
| Array protocol: iter | 3 int64 elements | 577.3 | 141.0 | 4.09× faster |
| Output reuse: cumprod | 512 × 3, float64 | 8,646.1 | 2,109.2 | 4.10× faster |
| meshgrid | two 32-element vectors | 11,387.0 | 2,776.7 | 4.10× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,623.5 | 1,613.5 | 4.11× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,740.0 | 423.5 | 4.11× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 11,459.0 | 2,787.5 | 4.11× faster |
| Output reuse: greater equal | 8 × 3, float64 | 698.1 | 169.7 | 4.11× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 5,116.5 | 1,243.0 | 4.12× faster |
| Arguments: index tuple | 8 × 3, float64 | 1,729.9 | 420.2 | 4.12× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 1,389.3 | 336.9 | 4.12× faster |
| Output reuse: greater | 8 × 3, float64 | 695.5 | 168.6 | 4.13× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,712.0 | 1,384.5 | 4.13× faster |
| 2D vector negation | pre-existing rows | 468.7 | 113.6 | 4.13× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 13,437.6 | 3,255.2 | 4.13× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,785.5 | 432.5 | 4.13× faster |
| clip | 1,024 elements | 2,403.6 | 581.2 | 4.14× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 19,748.5 | 4,774.0 | 4.14× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 899.2 | 216.4 | 4.16× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 4,207.0 | 1,011.0 | 4.16× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 2,673.2 | 642.4 | 4.16× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,343.5 | 1,283.5 | 4.16× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,059.5 | 1,453.5 | 4.17× faster |
| rad2deg | 1,024 elements | 1,819.3 | 436.2 | 4.17× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,429.0 | 1,300.5 | 4.17× faster |
| degrees | 1,024 elements | 1,806.4 | 432.6 | 4.18× faster |
| Output reuse: not equal | 8 × 3, float64 | 706.4 | 168.8 | 4.18× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 1,601.5 | 382.5 | 4.19× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 5,696.5 | 1,357.5 | 4.20× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 3,411.5 | 812.5 | 4.20× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,479.0 | 351.5 | 4.21× faster |
| Output reuse: less | 8 × 3, float64 | 708.7 | 168.3 | 4.21× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,451.5 | 581.5 | 4.22× faster |
| Output reuse: equal | 8 × 3, float64 | 706.3 | 167.4 | 4.22× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,328.0 | 1,499.5 | 4.22× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,880.0 | 1,630.0 | 4.22× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 7,471.5 | 1,769.5 | 4.22× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,474.0 | 1,058.0 | 4.23× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,284.5 | 1,249.5 | 4.23× faster |
| linalg.det | 32 × 32 | 9,779.8 | 2,310.7 | 4.23× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,184.0 | 1,224.0 | 4.24× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,540.0 | 363.5 | 4.24× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,244.0 | 1,237.5 | 4.24× faster |
| identity | 32 × 32 | 1,925.3 | 454.3 | 4.24× faster |
| around | 1,024 elements | 1,396.2 | 328.8 | 4.25× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,482.5 | 349.0 | 4.25× faster |
| in-place bitwise and | 1,024 elements | 1,203.0 | 283.0 | 4.25× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,446.5 | 1,281.0 | 4.25× faster |
| fabs | 1,024 elements | 1,769.4 | 415.9 | 4.25× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 4,152.5 | 975.5 | 4.26× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 13,641.5 | 3,203.0 | 4.26× faster |
| determinant | 32 × 32 | 9,835.0 | 2,306.5 | 4.26× faster |
| 2D vector addition | indexed row, tuple as left operand | 927.6 | 217.4 | 4.27× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 1,419.6 | 332.3 | 4.27× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,406.0 | 328.5 | 4.28× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,445.0 | 337.5 | 4.28× faster |
| 2D vector addition | indexed row, tuple as right operand | 951.5 | 221.8 | 4.29× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 13,660.0 | 3,183.0 | 4.29× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,872.2 | 436.0 | 4.29× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 937.2 | 218.2 | 4.30× faster |
| amin | 1,024 elements | 1,557.6 | 362.2 | 4.30× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,426.5 | 331.5 | 4.30× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,405.0 | 326.5 | 4.30× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 944.5 | 219.0 | 4.31× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,311.5 | 998.0 | 4.32× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,432.5 | 331.5 | 4.32× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 13,544.0 | 3,132.0 | 4.32× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 11,522.5 | 2,664.5 | 4.32× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 13,344.0 | 3,084.0 | 4.33× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,115.0 | 950.5 | 4.33× faster |
| Output reuse: less equal | 8 × 3, float64 | 713.9 | 164.6 | 4.34× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 4,261.5 | 980.5 | 4.35× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,885.0 | 433.7 | 4.35× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,449.5 | 333.5 | 4.35× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 949.0 | 218.3 | 4.35× faster |
| deg2rad | 1,024 elements | 1,818.2 | 418.1 | 4.35× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 920.6 | 211.4 | 4.35× faster |
| Output reuse: cumsum | 512 × 3, float64 | 8,518.7 | 1,955.1 | 4.36× faster |
| radians | 1,024 elements | 1,820.2 | 417.5 | 4.36× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 947.8 | 217.2 | 4.36× faster |
| 3D vector addition | indexed row, tuple as left operand | 957.9 | 219.5 | 4.36× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,428.0 | 327.0 | 4.37× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 6,821.0 | 1,557.5 | 4.38× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 952.4 | 217.3 | 4.38× faster |
| Output reuse: std | 512 × 3, float64 | 29,715.0 | 6,771.4 | 4.39× faster |
| 3D vector addition | indexed row, tuple as right operand | 983.9 | 224.0 | 4.39× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 962.3 | 218.7 | 4.40× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,430.5 | 325.0 | 4.40× faster |
| broadcast to | 1,024 elements | 2,083.2 | 472.1 | 4.41× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,323.0 | 526.0 | 4.42× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,511.0 | 341.0 | 4.43× faster |
| Output reuse: take | 512 × 3, float64 | 3,708.1 | 836.5 | 4.43× faster |
| Arguments: full like shape | 8 × 3, float64 | 1,274.8 | 287.4 | 4.44× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,555.0 | 576.0 | 4.44× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 976.3 | 219.8 | 4.44× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,672.0 | 601.5 | 4.44× faster |
| repeat | 3 elements | 877.8 | 197.5 | 4.44× faster |
| broadcast to | 3 elements | 2,079.3 | 467.6 | 4.45× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 5,721.5 | 1,286.5 | 4.45× faster |
| Array method: any | 1,024 elements | 1,462.0 | 328.7 | 4.45× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 983.0 | 221.0 | 4.45× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,419.5 | 319.0 | 4.45× faster |
| interp | 1,024 elements | 7,299.1 | 1,640.0 | 4.45× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 4,477.5 | 1,005.0 | 4.46× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 950.4 | 213.1 | 4.46× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,387.5 | 535.0 | 4.46× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 957.5 | 214.2 | 4.47× faster |
| amax | 1,024 elements | 1,558.0 | 348.2 | 4.47× faster |
| Output reuse: mean | 512 × 3, float64 | 11,632.6 | 2,596.8 | 4.48× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 979.5 | 218.5 | 4.48× faster |
| Arguments: prod dtype | 512 × 3, float64 | 9,479.9 | 2,113.6 | 4.49× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 1,124.5 | 250.5 | 4.49× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,563.5 | 571.0 | 4.49× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 4,409.5 | 982.0 | 4.49× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,605.0 | 579.0 | 4.50× faster |
| positive | 1,024 elements | 879.6 | 195.5 | 4.50× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.5 | 244.5 | 4.50× faster |
| Arguments: ones like shape | 8 × 3, float64 | 1,278.7 | 283.9 | 4.50× faster |
| integer pow | 1,024 elements, int64 | 2,405.4 | 533.8 | 4.51× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 5,720.6 | 1,269.5 | 4.51× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,767.0 | 1,056.5 | 4.51× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,126.0 | 249.0 | 4.52× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,837.0 | 626.5 | 4.53× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,393.5 | 528.0 | 4.53× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,807.5 | 398.7 | 4.53× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 1,299.4 | 286.0 | 4.54× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,974.0 | 872.5 | 4.55× faster |
| ravel multi index | 1,024 elements | 5,816.5 | 1,274.1 | 4.57× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,454.0 | 318.0 | 4.57× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,839.5 | 621.0 | 4.57× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,648.5 | 578.5 | 4.58× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,915.5 | 1,073.5 | 4.58× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 889.5 | 194.0 | 4.59× faster |
| integer power | 1,024 elements, int64 | 2,431.0 | 530.1 | 4.59× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,445.5 | 531.5 | 4.60× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 5,402.5 | 1,174.0 | 4.60× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 1,160.0 | 251.5 | 4.61× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,844.5 | 616.0 | 4.62× faster |
| Output reuse: argmin | 512 × 3, float64 | 4,027.7 | 872.2 | 4.62× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,619.0 | 567.0 | 4.62× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,148.5 | 248.5 | 4.62× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,863.0 | 1,268.5 | 4.62× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 2,688.5 | 581.5 | 4.62× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 27,085.0 | 5,858.0 | 4.62× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 911.0 | 197.0 | 4.62× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,488.5 | 538.0 | 4.63× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,760.0 | 595.5 | 4.63× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 1,000.9 | 215.8 | 4.64× faster |
| nonzero | 1,024 elements | 2,925.0 | 630.1 | 4.64× faster |
| Output reuse: right shift | 8 × 3, int64 | 801.7 | 172.7 | 4.64× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,465.5 | 530.5 | 4.65× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 2,437.5 | 523.5 | 4.66× faster |
| where | 3 elements | 858.3 | 184.3 | 4.66× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,515.5 | 540.0 | 4.66× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,625.0 | 563.5 | 4.66× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,737.0 | 587.0 | 4.66× faster |
| Output reuse: remainder | 512 × 3, float64 | 12,140.3 | 2,603.3 | 4.66× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 5,735.5 | 1,229.5 | 4.66× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 3,211.6 | 688.4 | 4.67× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 5,763.5 | 1,233.0 | 4.67× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,704.5 | 576.5 | 4.69× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,426.5 | 517.0 | 4.69× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 955.5 | 203.1 | 4.70× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 5,615.0 | 1,193.0 | 4.71× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,165.0 | 247.5 | 4.71× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 913.5 | 194.0 | 4.71× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 27,610.0 | 5,861.5 | 4.71× faster |
| vecdot | 3 elements | 727.9 | 154.5 | 4.71× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,626.0 | 980.5 | 4.72× faster |
| Arguments: std correction | 512 × 3, float64 | 30,293.1 | 6,411.8 | 4.72× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 4,295.5 | 909.0 | 4.73× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,094.5 | 1,289.5 | 4.73× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,552.5 | 540.0 | 4.73× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,884.0 | 608.5 | 4.74× faster |
| integer operator.power | 1,024 elements, int64 | 2,445.5 | 515.0 | 4.75× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,771.5 | 583.0 | 4.75× faster |
| Output reuse: var | 512 × 3, float64 | 28,870.9 | 6,072.0 | 4.75× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 26,168.5 | 5,502.5 | 4.76× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,814.0 | 591.5 | 4.76× faster |
| flatnonzero | 1,024 elements | 3,440.6 | 723.2 | 4.76× faster |
| Arguments: std dtype | 512 × 3, float64 | 30,431.4 | 6,394.1 | 4.76× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 26,323.5 | 5,528.5 | 4.76× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,839.0 | 596.0 | 4.76× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 5,838.5 | 1,224.5 | 4.77× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,553.5 | 535.5 | 4.77× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,615.5 | 548.0 | 4.77× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 5,481.0 | 1,147.5 | 4.78× faster |
| count nonzero | 1,024 elements | 787.5 | 164.7 | 4.78× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,561.5 | 535.5 | 4.78× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 794.7 | 166.1 | 4.78× faster |
| Arguments: std ddof | 512 × 3, float64 | 30,381.6 | 6,346.2 | 4.79× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 5,458.5 | 1,139.5 | 4.79× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,652.0 | 552.5 | 4.80× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,341.0 | 487.5 | 4.80× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,824.5 | 587.0 | 4.81× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 879.0 | 182.5 | 4.82× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 2,509.5 | 520.5 | 4.82× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 5,411.0 | 1,122.0 | 4.82× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,660.0 | 551.5 | 4.82× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,282.5 | 472.5 | 4.83× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,781.0 | 575.5 | 4.83× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,619.5 | 542.0 | 4.83× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 5,547.0 | 1,147.5 | 4.83× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,627.5 | 543.5 | 4.83× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,682.5 | 553.5 | 4.85× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,460.0 | 507.5 | 4.85× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,692.5 | 555.0 | 4.85× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 800.0 | 164.6 | 4.86× faster |
| Output reuse: left shift | 8 × 3, int64 | 806.7 | 165.7 | 4.87× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 3,067.0 | 629.9 | 4.87× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,459.5 | 505.0 | 4.87× faster |
| round | 1,024 elements | 1,353.9 | 277.9 | 4.87× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,610.0 | 535.5 | 4.87× faster |
| prod | 1,024 elements | 2,385.8 | 489.4 | 4.87× faster |
| meshgrid | two 3-element vectors | 10,214.4 | 2,094.2 | 4.88× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,640.0 | 540.5 | 4.88× faster |
| Arguments: index memoryview | 512 × 3, float64 | 7,525.6 | 1,540.4 | 4.89× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 10,251.2 | 2,098.1 | 4.89× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,731.0 | 558.5 | 4.89× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 808.0 | 165.2 | 4.89× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 5,218.0 | 1,066.5 | 4.89× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 18,371.6 | 3,754.5 | 4.89× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 5,384.5 | 1,100.0 | 4.89× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,375.5 | 280.0 | 4.91× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 3,672.1 | 747.5 | 4.91× faster |
| interp.unordered | 1,024 elements | 61,658.5 | 12,545.8 | 4.91× faster |
| outer | 3 elements | 1,715.8 | 348.4 | 4.92× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,129.0 | 838.0 | 4.93× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 3,773.4 | 765.7 | 4.93× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 5,839.0 | 1,184.0 | 4.93× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 3,147.7 | 637.9 | 4.93× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,520.5 | 307.5 | 4.94× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,975.5 | 1,206.5 | 4.95× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,608.5 | 526.5 | 4.95× faster |
| Output reuse: stack | 512 × 3, float64 | 7,352.1 | 1,483.4 | 4.96× faster |
| array split | 1,024 elements | 5,747.9 | 1,159.7 | 4.96× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,821.0 | 569.0 | 4.96× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 5,714.5 | 1,152.5 | 4.96× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 5,781.0 | 1,165.5 | 4.96× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,914.5 | 587.5 | 4.96× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,228.0 | 1,254.0 | 4.97× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,407.5 | 484.5 | 4.97× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,757.5 | 554.5 | 4.97× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,686.5 | 538.5 | 4.99× faster |
| matmul | 3 elements | 810.3 | 162.3 | 4.99× faster |
| 2D vector addition | existing row, tuple as right operand | 755.4 | 151.3 | 4.99× faster |
| split | 1,024 elements | 6,184.8 | 1,238.4 | 4.99× faster |
| Arguments: var ddof | 512 × 3, float64 | 29,432.6 | 5,882.6 | 5.00× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,401.5 | 279.5 | 5.01× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 5,594.0 | 1,115.5 | 5.01× faster |
| Arguments: var correction | 512 × 3, float64 | 29,203.7 | 5,822.7 | 5.02× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,827.8 | 563.2 | 5.02× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,496.0 | 497.0 | 5.02× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,761.0 | 549.5 | 5.02× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,675.0 | 532.0 | 5.03× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,537.0 | 503.5 | 5.04× faster |
| Array method: mean | 1,024 elements | 2,220.8 | 440.6 | 5.04× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 5,561.0 | 1,103.0 | 5.04× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,824.0 | 560.0 | 5.04× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,590.0 | 513.5 | 5.04× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,157.0 | 824.0 | 5.04× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,492.5 | 494.0 | 5.05× faster |
| Arguments: var dtype | 512 × 3, float64 | 29,457.4 | 5,828.9 | 5.05× faster |
| Arguments: diff order axis | 8 × 3, float64 | 4,259.5 | 842.1 | 5.06× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,584.5 | 510.5 | 5.06× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,785.0 | 550.0 | 5.06× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,602.5 | 513.5 | 5.07× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,529.0 | 301.5 | 5.07× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 5,883.0 | 1,159.5 | 5.07× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,595.5 | 511.5 | 5.07× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,665.0 | 524.5 | 5.08× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,820.5 | 555.0 | 5.08× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,488.0 | 489.5 | 5.08× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,525.5 | 496.5 | 5.09× faster |
| in-place bitwise or | 1,024 elements | 1,260.5 | 247.5 | 5.09× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 5,910.5 | 1,158.0 | 5.10× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 2,672.0 | 523.5 | 5.10× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,589.0 | 506.5 | 5.11× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,939.5 | 575.0 | 5.11× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,808.0 | 548.5 | 5.12× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 751.1 | 146.7 | 5.12× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,260.5 | 246.0 | 5.12× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 5,981.5 | 1,165.0 | 5.13× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,993.5 | 972.5 | 5.13× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,575.5 | 501.5 | 5.14× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 2,439.0 | 474.5 | 5.14× faster |
| array | 1,024 elements | 30,279.9 | 5,884.7 | 5.15× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 3,683.1 | 715.7 | 5.15× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 6,391.0 | 1,239.5 | 5.16× faster |
| Array protocol: repr | 1,024 int64 elements | 30,794.6 | 5,964.8 | 5.16× faster |
| 2D vector addition | existing row, tuple as left operand | 760.4 | 147.1 | 5.17× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,379.5 | 460.0 | 5.17× faster |
| 3D vector addition | existing row, tuple as right operand | 788.4 | 152.3 | 5.18× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,273.5 | 246.0 | 5.18× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,254.5 | 242.0 | 5.18× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 755.7 | 145.7 | 5.19× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,594.0 | 885.5 | 5.19× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,541.0 | 489.5 | 5.19× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,019.0 | 966.5 | 5.19× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,736.5 | 910.0 | 5.20× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,402.0 | 844.5 | 5.21× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 773.7 | 148.2 | 5.22× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,794.0 | 535.0 | 5.22× faster |
| Output reuse: logical xor | 512 × 3, float64 | 2,161.7 | 413.7 | 5.23× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 1,276.0 | 244.0 | 5.23× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,756.5 | 526.5 | 5.24× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 2,485.5 | 474.5 | 5.24× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 768.9 | 146.7 | 5.24× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 5,577.0 | 1,064.0 | 5.24× faster |
| 2D vector subtraction | existing row, tuple as left operand | 775.9 | 147.9 | 5.25× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,919.5 | 936.0 | 5.26× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,648.0 | 503.5 | 5.26× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,866.5 | 543.0 | 5.28× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,758.5 | 521.5 | 5.29× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,827.5 | 534.0 | 5.29× faster |
| array split | 3 elements | 5,000.4 | 943.3 | 5.30× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,613.5 | 493.0 | 5.30× faster |
| split | 3 elements | 5,504.0 | 1,038.0 | 5.30× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,724.0 | 513.5 | 5.30× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,745.0 | 517.0 | 5.31× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 2,629.0 | 494.0 | 5.32× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 3,722.1 | 699.3 | 5.32× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,768.5 | 520.0 | 5.32× faster |
| arctan2 | 1,024 elements | 17,091.7 | 3,209.2 | 5.33× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,699.0 | 506.0 | 5.33× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 753.1 | 141.1 | 5.34× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,864.0 | 536.5 | 5.34× faster |
| 3D vector addition | existing row, tuple as left operand | 793.0 | 148.5 | 5.34× faster |
| sinh | 1,024 elements | 13,881.7 | 2,598.5 | 5.34× faster |
| Arguments: prod dtype | 8 × 3, float64 | 2,313.6 | 432.0 | 5.36× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,617.5 | 488.0 | 5.36× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,262.0 | 235.0 | 5.37× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,715.0 | 505.5 | 5.37× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,263.0 | 235.0 | 5.37× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,741.0 | 509.5 | 5.38× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 797.2 | 148.1 | 5.38× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,247.5 | 231.5 | 5.39× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,877.5 | 533.5 | 5.39× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,548.5 | 472.5 | 5.39× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 41,377.5 | 7,670.0 | 5.39× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 1,269.0 | 235.0 | 5.40× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,329.0 | 1,170.0 | 5.41× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 775.6 | 143.3 | 5.41× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 797.8 | 147.4 | 5.41× faster |
| 2D vector subtraction | existing row, tuple as right operand | 779.7 | 143.2 | 5.44× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,597.5 | 476.5 | 5.45× faster |
| around | 3 elements | 975.5 | 178.7 | 5.46× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,740.5 | 501.5 | 5.46× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,335.5 | 244.0 | 5.47× faster |
| searchsorted | 3 elements | 923.3 | 168.6 | 5.48× faster |
| 3D vector subtraction | existing row, tuple as left operand | 815.6 | 148.9 | 5.48× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,167.0 | 1,122.5 | 5.49× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,674.5 | 486.5 | 5.50× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,331.5 | 242.0 | 5.50× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 8,643.2 | 1,570.7 | 5.50× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,770.5 | 502.5 | 5.51× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,485.5 | 268.5 | 5.53× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,631.5 | 474.0 | 5.55× faster |
| argsort | 3 elements, non-monotonic | 1,147.6 | 206.6 | 5.55× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,695.0 | 484.0 | 5.57× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,733.5 | 489.5 | 5.58× faster |
| 3D vector subtraction | existing row, tuple as right operand | 809.4 | 144.8 | 5.59× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,284.5 | 229.0 | 5.61× faster |
| Arguments: array split axis | 8 × 3, float64 | 5,840.0 | 1,041.0 | 5.61× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,806.0 | 500.0 | 5.61× faster |
| sum function: out | 8 × 4 × 3, float64 | 2,810.8 | 499.7 | 5.62× faster |
| integer operator.matmul | 3 elements, int64 | 792.6 | 140.7 | 5.63× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,976.0 | 883.0 | 5.64× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,729.0 | 483.0 | 5.65× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 40,870.0 | 7,227.5 | 5.65× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,550.5 | 450.0 | 5.67× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,432.0 | 426.5 | 5.70× faster |
| Arguments: array split axis | 512 × 3, float64 | 5,747.4 | 1,007.5 | 5.70× faster |
| Output reuse: fabs | 512 × 3, float64 | 2,393.0 | 418.2 | 5.72× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,801.5 | 489.5 | 5.72× faster |
| interp.periodic | 3 elements | 8,713.9 | 1,521.4 | 5.73× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,693.0 | 469.5 | 5.74× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,681.0 | 467.0 | 5.74× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 67,625.7 | 11,776.4 | 5.74× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 5,793.2 | 1,008.3 | 5.75× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,488.0 | 433.0 | 5.75× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,581.0 | 449.0 | 5.75× faster |
| zeros like: dtype=bool | 8 elements | 1,179.6 | 205.2 | 5.75× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,265.0 | 914.0 | 5.76× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,656.0 | 461.0 | 5.76× faster |
| argmin | 3 elements | 889.8 | 154.3 | 5.77× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,669.0 | 289.0 | 5.78× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,253.0 | 909.5 | 5.78× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,537.5 | 437.5 | 5.80× faster |
| Output reuse: round | 8 × 3, float64 | 931.6 | 160.5 | 5.80× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,239.0 | 901.0 | 5.81× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,639.0 | 281.5 | 5.82× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 2,409.0 | 413.5 | 5.83× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,976.0 | 853.5 | 5.83× faster |
| isclose | 1,024 elements | 16,502.9 | 2,829.4 | 5.83× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,706.5 | 463.0 | 5.85× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 4,270.8 | 729.4 | 5.86× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,872.0 | 490.5 | 5.86× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,295.5 | 904.0 | 5.86× faster |
| Output reuse: sinh | 512 × 3, float64 | 21,047.8 | 3,591.4 | 5.86× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 4,860.0 | 828.5 | 5.87× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,837.5 | 483.0 | 5.87× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,611.5 | 444.5 | 5.88× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 68,711.6 | 11,688.6 | 5.88× faster |
| linspace | 1,024 elements | 5,936.5 | 1,007.0 | 5.90× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,636.0 | 446.5 | 5.90× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,561.5 | 433.5 | 5.91× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,698.0 | 455.5 | 5.92× faster |
| Output reuse: argmax | 512 × 3, float64 | 4,933.3 | 831.7 | 5.93× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,654.0 | 447.0 | 5.94× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,926.5 | 489.0 | 5.98× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 4,962.0 | 829.0 | 5.99× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,450.5 | 407.0 | 6.02× faster |
| Array method: all | 3 elements | 1,055.3 | 175.0 | 6.03× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,522.5 | 417.5 | 6.04× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,926.0 | 484.0 | 6.05× faster |
| argmax | 3 elements | 928.4 | 153.5 | 6.05× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,523.0 | 417.0 | 6.05× faster |
| zeros like: dtype=bool | 512 elements | 1,256.1 | 207.6 | 6.05× faster |
| Array method: sum | 3 elements | 624.2 | 103.1 | 6.05× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 1,469.0 | 242.5 | 6.06× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,626.5 | 432.5 | 6.07× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,544.5 | 417.5 | 6.09× faster |
| zeros like: dtype=int | 8 elements | 1,179.4 | 193.3 | 6.10× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,634.0 | 431.5 | 6.10× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,722.0 | 444.5 | 6.12× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 8,269.5 | 1,344.5 | 6.15× faster |
| zeros like: dtype=float | 8 elements | 1,183.1 | 192.2 | 6.16× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,683.5 | 435.5 | 6.16× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 61,602.0 | 9,980.9 | 6.17× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 6,766.5 | 1,095.0 | 6.18× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,710.5 | 438.0 | 6.19× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 3,432.8 | 554.0 | 6.20× faster |
| Array method: mean | 3 elements | 1,905.6 | 306.9 | 6.21× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,498.5 | 401.0 | 6.23× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 8,555.0 | 1,373.0 | 6.23× faster |
| Arguments: interp period | 8 elements | 10,299.0 | 1,652.0 | 6.23× faster |
| operator.matmul | 3 elements | 790.3 | 126.5 | 6.25× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,501.0 | 399.5 | 6.26× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,579.0 | 411.0 | 6.27× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 4,901.0 | 780.5 | 6.28× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 8,365.0 | 1,329.5 | 6.29× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 2,870.6 | 455.5 | 6.30× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,848.0 | 451.0 | 6.31× faster |
| zeros like: dtype=int | 512 elements | 1,431.3 | 226.5 | 6.32× faster |
| inner | 3 elements | 740.0 | 117.1 | 6.32× faster |
| 2D vector cross product | pre-existing rows | 444.8 | 70.3 | 6.33× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,069.5 | 801.0 | 6.33× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 3,058.8 | 479.9 | 6.37× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 63,212.1 | 9,915.3 | 6.38× faster |
| zeros like: dtype=float | 512 elements | 1,414.2 | 221.8 | 6.38× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 8,399.5 | 1,317.0 | 6.38× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,135.5 | 805.0 | 6.38× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 8,772.0 | 1,373.0 | 6.39× faster |
| ones like | 3 elements | 1,063.7 | 165.9 | 6.41× faster |
| in-place bitwise xor | 3 elements | 928.0 | 144.5 | 6.42× faster |
| Output reuse: vecdot | 512 × 3, float64 | 4,714.0 | 733.9 | 6.42× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,345.0 | 830.5 | 6.44× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 6,638.5 | 1,030.0 | 6.45× faster |
| mod | 1,024 elements | 8,124.8 | 1,260.5 | 6.45× faster |
| ptp | 3 elements | 1,994.6 | 309.2 | 6.45× faster |
| in-place right shift | 3 elements | 929.5 | 144.0 | 6.45× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 8,872.5 | 1,354.5 | 6.55× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 8,882.0 | 1,353.5 | 6.56× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 6,395.6 | 972.4 | 6.58× faster |
| tile | 1,024 elements | 2,853.3 | 433.5 | 6.58× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 9,043.8 | 1,373.4 | 6.58× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 4,029.5 | 610.0 | 6.61× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 8,596.0 | 1,300.0 | 6.61× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 2,881.0 | 434.0 | 6.64× faster |
| std | 1,024 elements | 11,059.1 | 1,663.8 | 6.65× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 4,397.5 | 660.8 | 6.65× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 4,127.5 | 620.0 | 6.66× faster |
| in-place bitwise and | 3 elements | 967.0 | 144.0 | 6.72× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 7,083.0 | 1,052.0 | 6.73× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 5,523.6 | 816.0 | 6.77× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 7,279.0 | 1,072.5 | 6.79× faster |
| Arguments: sort descending | 8 × 3, float64 | 2,762.9 | 406.8 | 6.79× faster |
| Output reuse: all | 512 × 3, float64 | 8,437.4 | 1,239.0 | 6.81× faster |
| in-place left shift | 3 elements | 987.5 | 145.0 | 6.81× faster |
| in-place mod | 3 elements | 971.0 | 141.5 | 6.86× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 2,571.0 | 374.5 | 6.87× faster |
| sum | 1,024 elements | 1,631.4 | 237.3 | 6.87× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 4,036.5 | 586.5 | 6.88× faster |
| Output reuse: nansum | 512 × 3, float64 | 13,272.1 | 1,924.0 | 6.90× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,955.0 | 425.5 | 6.94× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,908.6 | 274.5 | 6.95× faster |
| in-place bitwise or | 3 elements | 987.5 | 142.0 | 6.95× faster |
| hstack | 3 elements | 1,347.4 | 193.3 | 6.97× faster |
| Output reuse: sum | 8 × 3, float64 | 1,908.5 | 273.6 | 6.98× faster |
| cumsum | 3 elements | 1,295.3 | 185.2 | 6.99× faster |
| Arguments: clip aliases | 8 × 3, float64 | 2,455.1 | 350.3 | 7.01× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 11,574.5 | 1,632.5 | 7.09× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 17,765.0 | 2,504.0 | 7.09× faster |
| remainder | 1,024 elements | 8,458.0 | 1,189.6 | 7.11× faster |
| Output reuse: ptp | 512 × 3, float64 | 36,957.9 | 5,170.2 | 7.15× faster |
| isneginf | 3 elements | 1,235.2 | 172.3 | 7.17× faster |
| nansum | 1,024 elements, finite/NaN | 7,196.9 | 998.9 | 7.20× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 2,460.0 | 339.0 | 7.26× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,627.0 | 361.0 | 7.28× faster |
| round | 3 elements | 967.9 | 133.0 | 7.28× faster |
| random.uniform | 3 elements | 1,637.5 | 223.3 | 7.33× faster |
| mean method: out | 8 × 4 × 3, float64 | 4,546.8 | 615.5 | 7.39× faster |
| unique: return index, return counts, return inverse | 512 elements | 33,836.8 | 4,554.4 | 7.43× faster |
| indices | 2 × 2 | 2,346.3 | 312.8 | 7.50× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,510.5 | 333.0 | 7.54× faster |
| zeros like | 1,024 elements | 1,370.8 | 181.2 | 7.57× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 21,722.5 | 2,866.0 | 7.58× faster |
| Arguments: unique options | 512 elements | 33,525.6 | 4,416.3 | 7.59× faster |
| Output reuse: nanmax | 512 × 3, float64 | 20,106.4 | 2,636.2 | 7.63× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 3,217.0 | 419.0 | 7.68× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,910.5 | 248.7 | 7.68× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,644.0 | 343.0 | 7.71× faster |
| Output reuse: prod | 8 × 3, float64 | 1,862.7 | 240.6 | 7.74× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,621.5 | 338.5 | 7.74× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,444.5 | 314.5 | 7.77× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 27,884.8 | 3,575.0 | 7.80× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 2,663.0 | 341.0 | 7.81× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 3,154.5 | 403.5 | 7.82× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 4,711.6 | 601.5 | 7.83× faster |
| Output reuse: nanmin | 512 × 3, float64 | 20,160.1 | 2,568.4 | 7.85× faster |
| diagflat | 32 elements | 4,215.1 | 536.7 | 7.85× faster |
| Output reuse: logical and | 8 × 3, float64 | 1,739.8 | 219.6 | 7.92× faster |
| Output reuse: logical xor | 8 × 3, float64 | 1,700.3 | 214.2 | 7.94× faster |
| Output reuse: logical and | 512 × 3, float64 | 3,717.0 | 467.9 | 7.94× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,650.5 | 332.5 | 7.97× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,597.6 | 199.6 | 8.00× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 4,486.9 | 559.1 | 8.03× faster |
| Output reuse: all | 8 × 3, float64 | 1,942.7 | 242.0 | 8.03× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,909.5 | 360.5 | 8.07× faster |
| ones | 3 elements | 902.7 | 111.6 | 8.09× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,422.5 | 299.0 | 8.10× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,498.5 | 308.0 | 8.11× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,965.0 | 363.0 | 8.17× faster |
| Output reuse: take | 8 × 3, float64 | 1,667.6 | 203.9 | 8.18× faster |
| clip | 3 elements | 1,851.5 | 225.9 | 8.20× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 27,734.9 | 3,368.7 | 8.23× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,672.0 | 324.0 | 8.25× faster |
| diagflat | 3 elements | 3,614.1 | 435.5 | 8.30× faster |
| operator.divmod | 1,024 elements | 10,208.1 | 1,223.1 | 8.35× faster |
| Output reuse: amax | 8 × 3, float64 | 2,185.5 | 261.7 | 8.35× faster |
| mean | 1,024 elements | 2,586.4 | 309.3 | 8.36× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,768.0 | 331.0 | 8.36× faster |
| Output reuse: amin | 8 × 3, float64 | 2,205.2 | 263.4 | 8.37× faster |
| 2D vector dot product | pre-existing rows | 589.6 | 70.3 | 8.39× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,758.0 | 327.5 | 8.42× faster |
| dot | 3 elements | 594.7 | 70.5 | 8.44× faster |
| Output reuse: any | 8 × 3, float64 | 1,975.6 | 233.2 | 8.47× faster |
| any | 3 elements | 1,800.7 | 212.1 | 8.49× faster |
| 3D vector dot product | pre-existing rows | 590.7 | 69.5 | 8.50× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,500.5 | 294.0 | 8.51× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 4,996.5 | 585.0 | 8.54× faster |
| prod | 3 elements | 1,278.3 | 149.2 | 8.57× faster |
| integer divmod | 1,024 elements, int64 | 10,162.7 | 1,183.2 | 8.59× faster |
| sort | 1,024 elements, non-monotonic, repeated | 20,471.4 | 2,373.1 | 8.63× faster |
| Output reuse: amin | 512 × 3, float64 | 18,998.1 | 2,187.8 | 8.68× faster |
| Output reuse: logical or | 8 × 3, float64 | 1,694.7 | 193.5 | 8.76× faster |
| isposinf | 3 elements | 1,542.1 | 174.2 | 8.85× faster |
| Arguments: index memoryview | 8 × 3, float64 | 1,698.7 | 190.0 | 8.94× faster |
| unique: return index | 8 elements | 5,085.4 | 566.7 | 8.97× faster |
| zeros like | 3 elements | 1,054.1 | 117.2 | 8.99× faster |
| mean function: out | 8 × 4 × 3, float64 | 5,083.1 | 564.1 | 9.01× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,546.4 | 171.3 | 9.03× faster |
| Output reuse: isneginf | 8 × 3, float64 | 1,354.3 | 149.6 | 9.05× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 5,294.8 | 581.4 | 9.11× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 15,565.5 | 1,705.0 | 9.13× faster |
| Output reuse: amax | 512 × 3, float64 | 19,023.3 | 2,082.4 | 9.14× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 27,398.5 | 2,992.0 | 9.16× faster |
| unique with inverse indices | 512 elements, int64, reversed | 29,589.0 | 3,189.5 | 9.28× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 28,378.5 | 3,051.0 | 9.30× faster |
| cumprod | 3 elements | 1,310.4 | 139.0 | 9.43× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 20,427.3 | 2,158.9 | 9.46× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 21,260.5 | 2,238.7 | 9.50× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,894.2 | 198.7 | 9.53× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 20,477.9 | 2,146.8 | 9.54× faster |
| linalg.det | 3 × 3 | 2,510.7 | 263.2 | 9.54× faster |
| linspace: dtype=int64 | 8 samples | 6,362.3 | 664.4 | 9.58× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 5,825.9 | 608.0 | 9.58× faster |
| determinant | 3 × 3 | 2,527.9 | 263.2 | 9.60× faster |
| Output reuse: prod | 512 × 3, float64 | 8,682.0 | 898.5 | 9.66× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 15,282.0 | 1,579.5 | 9.68× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 15,292.0 | 1,577.5 | 9.69× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 15,239.5 | 1,570.5 | 9.70× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 15,242.0 | 1,568.5 | 9.72× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 5,124.8 | 524.0 | 9.78× faster |
| 2D vector squared length | pre-existing rows | 634.1 | 63.7 | 9.95× faster |
| linspace: dtype=float64 | 8 samples | 5,342.0 | 536.1 | 9.96× faster |
| 3D vector squared length | pre-existing rows | 635.8 | 63.8 | 9.97× faster |
| squared length | 3 elements | 635.6 | 63.5 | 10.01× faster |
| allclose | 1,024 elements | 18,737.2 | 1,869.7 | 10.02× faster |
| any | 1,024 elements | 2,202.7 | 212.1 | 10.39× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 15,318.0 | 1,459.5 | 10.50× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,959.6 | 182.8 | 10.72× faster |
| linspace: endpoint=False | 8 samples | 4,403.4 | 405.4 | 10.86× faster |
| linspace: dtype=bool | 8 samples | 6,132.4 | 564.1 | 10.87× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,738.3 | 152.5 | 11.40× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 3,001.5 | 263.1 | 11.41× faster |
| Output reuse: nanmax | 8 × 3, float64 | 3,108.2 | 272.1 | 11.42× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 2,197.9 | 192.3 | 11.43× faster |
| unravel index | 1,024 elements | 15,714.3 | 1,365.0 | 11.51× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 6,494.9 | 563.3 | 11.53× faster |
| nansum | 3 elements, finite/NaN | 3,445.6 | 291.1 | 11.84× faster |
| linspace: retstep=True | 8 samples | 5,098.2 | 430.5 | 11.84× faster |
| Output reuse: nanmin | 8 × 3, float64 | 3,190.7 | 268.6 | 11.88× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 12,667.5 | 1,041.0 | 12.17× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 4,156.3 | 341.1 | 12.18× faster |
| roll | 1,024 elements | 6,172.6 | 506.2 | 12.19× faster |
| mean | 3 elements | 2,217.0 | 181.8 | 12.19× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 12,804.5 | 1,046.0 | 12.24× faster |
| vector norm: ord=3, axis=0 | 8 elements | 4,218.6 | 343.8 | 12.27× faster |
| sum | 3 elements | 1,374.8 | 111.8 | 12.30× faster |
| tile | 3 elements | 2,418.2 | 194.8 | 12.41× faster |
| amax | 3 elements | 1,378.4 | 109.7 | 12.57× faster |
| integer mod | 1,024 elements, int64 | 8,506.2 | 675.3 | 12.60× faster |
| integer operator.remainder | 1,024 elements, int64 | 8,484.4 | 670.5 | 12.65× faster |
| amin | 3 elements | 1,367.7 | 107.7 | 12.70× faster |
| integer remainder | 1,024 elements, int64 | 8,542.4 | 672.2 | 12.71× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 61,020.9 | 4,756.0 | 12.83× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 62,845.5 | 4,888.2 | 12.86× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 60,860.2 | 4,725.8 | 12.88× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 12,882.5 | 998.5 | 12.90× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 12,947.5 | 1,003.5 | 12.90× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 13,916.5 | 1,064.0 | 13.08× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 61,709.6 | 4,711.6 | 13.10× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 63,730.6 | 4,811.3 | 13.25× faster |
| integer floor divide | 1,024 elements, int64 | 8,370.1 | 626.5 | 13.36× faster |
| Output reuse: any | 512 × 3, float64 | 7,585.8 | 564.9 | 13.43× faster |
| random.seed | seed value | 1,364.8 | 101.2 | 13.49× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 64,155.5 | 4,747.5 | 13.51× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 63,911.3 | 4,729.1 | 13.51× faster |
| unique: axis=0, return counts | 512 × 2 | 198,598.1 | 14,669.4 | 13.54× faster |
| operator.floordiv | 1,024 elements | 8,381.3 | 618.6 | 13.55× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 14,010.5 | 1,030.0 | 13.60× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 64,986.3 | 4,710.4 | 13.80× faster |
| argwhere | 3 elements | 2,041.0 | 147.6 | 13.83× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 68,511.5 | 4,942.8 | 13.86× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 65,216.8 | 4,685.5 | 13.92× faster |
| unique with inverse indices | 512 elements, float64, reversed | 29,531.0 | 2,104.0 | 14.04× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 13,805.0 | 983.0 | 14.04× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 275,226.2 | 19,394.0 | 14.19× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,110.5 | 359.5 | 14.22× faster |
| all | 3 elements | 1,756.6 | 122.7 | 14.32× faster |
| roll | 3 elements | 5,453.4 | 380.0 | 14.35× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 28,190.0 | 1,951.5 | 14.45× faster |
| unique: axis=0, return index | 512 × 2 | 209,688.1 | 14,513.5 | 14.45× faster |
| linalg.norm | 3 elements | 1,153.6 | 79.8 | 14.46× faster |
| 3D vector length (norm) | pre-existing rows | 1,157.6 | 79.9 | 14.49× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 17,424.1 | 1,201.3 | 14.50× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 13,894.0 | 954.0 | 14.56× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 69,499.7 | 4,751.2 | 14.63× faster |
| random.randint | 3 elements | 4,088.0 | 278.1 | 14.70× faster |
| Output reuse: mean | 8 × 3, float64 | 4,084.8 | 277.0 | 14.75× faster |
| 2D vector length (norm) | pre-existing rows | 1,158.3 | 78.5 | 14.76× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 29,003.5 | 1,920.5 | 15.10× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 4,946.0 | 325.5 | 15.20× faster |
| Output reuse: logical or | 512 × 3, float64 | 3,038.4 | 198.6 | 15.30× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 29,003.5 | 1,893.0 | 15.32× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 234,131.3 | 15,144.7 | 15.46× faster |
| 3D vector squared distance | pre-existing rows | 1,107.0 | 71.5 | 15.48× faster |
| 3D vector distance | pre-existing rows | 1,732.8 | 111.1 | 15.60× faster |
| squared distance | 3 elements | 1,124.8 | 72.1 | 15.60× faster |
| distance | 3 elements | 1,742.2 | 111.3 | 15.65× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 14,151.8 | 895.0 | 15.81× faster |
| 2D vector squared distance | pre-existing rows | 1,122.7 | 71.0 | 15.81× faster |
| linspace: array endpoints, axis=1 | 512 samples | 24,914.6 | 1,565.3 | 15.92× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 74,583.5 | 4,645.9 | 16.05× faster |
| 2D vector distance | pre-existing rows | 1,775.2 | 109.6 | 16.20× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 3,945.5 | 243.5 | 16.20× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 12,135.0 | 747.5 | 16.23× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 3,804.5 | 231.5 | 16.43× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 12,445.5 | 747.0 | 16.66× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 12,428.0 | 727.5 | 17.08× faster |
| vector norm: ord=0, axis=0 | 8 elements | 2,788.5 | 163.2 | 17.09× faster |
| normalize | 3 elements | 2,003.1 | 117.1 | 17.11× faster |
| 3D vector normalization | pre-existing rows | 2,019.3 | 118.0 | 17.11× faster |
| nanmin | 3 elements, finite/NaN | 2,429.9 | 140.1 | 17.34× faster |
| mean method: out | 512 × 4 × 3, float64 | 62,014.8 | 3,570.1 | 17.37× faster |
| 2D vector normalization | pre-existing rows | 2,018.1 | 115.4 | 17.49× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 62,015.9 | 3,544.9 | 17.49× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 12,444.5 | 711.0 | 17.50× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 4,171.0 | 234.0 | 17.82× faster |
| mean function: out | 512 × 4 × 3, float64 | 62,557.3 | 3,498.7 | 17.88× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 62,783.1 | 3,488.5 | 18.00× faster |
| unique | 1,024 elements | 10,886.1 | 603.0 | 18.05× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 13,275.0 | 731.5 | 18.15× faster |
| Output reuse: var | 8 × 3, float64 | 10,206.4 | 560.2 | 18.22× faster |
| nanmax | 3 elements, finite/NaN | 2,440.0 | 133.6 | 18.26× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 3,393.6 | 183.9 | 18.45× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 13,394.0 | 725.0 | 18.47× faster |
| Output reuse: std | 8 × 3, float64 | 10,751.2 | 581.6 | 18.49× faster |
| linspace | 3 elements | 4,754.0 | 256.4 | 18.54× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 13,405.0 | 705.0 | 19.01× faster |
| Output reuse: nansum | 8 × 3, float64 | 5,035.8 | 261.8 | 19.24× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 13,448.5 | 688.5 | 19.53× faster |
| unique: return counts | 8 elements | 9,949.3 | 499.5 | 19.92× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 25,140.0 | 1,231.5 | 20.41× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 24,405.0 | 1,190.0 | 20.51× faster |
| Arguments: unique equal nan | 8 elements | 9,638.1 | 469.0 | 20.55× faster |
| sum function: out | 512 × 4 × 3, float64 | 59,409.0 | 2,872.4 | 20.68× faster |
| linspace: array endpoints, axis=1 | 8 samples | 16,149.1 | 779.5 | 20.72× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 11,733.0 | 559.0 | 20.99× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 11,382.5 | 529.0 | 21.52× faster |
| Arguments: var ddof | 8 × 3, float64 | 10,811.8 | 475.0 | 22.76× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 11,796.0 | 501.5 | 23.52× faster |
| Arguments: var correction | 8 × 3, float64 | 10,517.9 | 444.6 | 23.66× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 11,425.5 | 480.0 | 23.80× faster |
| Arguments: std ddof | 8 × 3, float64 | 11,368.5 | 470.0 | 24.19× faster |
| unique: return index, return counts, return inverse | 8 elements | 19,962.8 | 811.5 | 24.60× faster |
| Arguments: std correction | 8 × 3, float64 | 10,912.2 | 441.1 | 24.74× faster |
| Arguments: var dtype | 8 × 3, float64 | 10,448.5 | 420.1 | 24.87× faster |
| Arguments: unique options | 8 elements | 19,452.2 | 779.7 | 24.95× faster |
| Array protocol: contains | 3 int64 elements | 1,685.7 | 66.9 | 25.20× faster |
| Arguments: std dtype | 8 × 3, float64 | 11,083.4 | 430.4 | 25.75× faster |
| isclose | 3 elements | 13,149.0 | 508.3 | 25.87× faster |
| unique with inverse indices | 8 elements, int64, reversed | 13,404.0 | 505.5 | 26.52× faster |
| in-place mod | 1,024 elements | 9,101.5 | 336.0 | 27.09× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 13,726.5 | 502.5 | 27.32× faster |
| sum method: out | 512 × 4 × 3, float64 | 57,923.1 | 2,048.2 | 28.28× faster |
| unique | 3 elements | 7,756.0 | 273.9 | 28.32× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 58,232.9 | 2,006.1 | 29.03× faster |
| unique with inverse indices | 8 elements, float64, reversed | 15,240.5 | 519.0 | 29.37× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 15,521.5 | 526.5 | 29.48× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 59,866.9 | 1,932.4 | 30.98× faster |
| std | 3 elements | 9,069.7 | 286.9 | 31.61× faster |
| allclose | 3 elements | 15,263.2 | 349.2 | 43.71× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 45,201.0 | 872.2 | 51.82× faster |
| unique: axis=0, return index | 8 × 2 | 35,541.9 | 655.1 | 54.25× faster |
| unique: axis=0, return counts | 8 × 2 | 42,047.3 | 710.0 | 59.22× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 54,301.0 | 902.0 | 60.20× faster |
| 3D vector cross product | pre-existing rows | 16,026.0 | 122.7 | 130.61× faster |
| cross | 3 elements | 16,129.2 | 123.4 | 130.71× faster |
| Array protocol: repr | 3 int64 elements | 20,356.4 | 104.5 | 194.80× faster |
| coplanar | 4 points | 19,945.9 | 67.9 | 293.75× faster |
| coplanar | 1,024 points | 1,084,625.9 | 1,694.0 | 640.28× faster |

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
