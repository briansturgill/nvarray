# nvarray full benchmark (x86_64, linux)

**2026-12-16 07:25 MST** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1992/1997**
Median nvarray vs NumPy: **3.17× faster** · Average nvarray vs NumPy: **5.18× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| Array method: tobytes **NumPy wins** | 1,024 elements | 221.8 | 258.4 | 1.17× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 82.6 | 88.0 | 1.07× slower |
| asarray **NumPy wins** | 3 elements | 82.1 | 87.0 | 1.06× slower |
| asarray **NumPy wins** | 1,024 elements | 83.0 | 86.5 | 1.04× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 83.4 | 86.9 | 1.04× slower |
| Output reuse: power | 512 × 3, float64 | 25,109.7 | 24,876.8 | 1.01× faster |
| Array protocol: len | 1,024 int64 elements | 47.8 | 47.0 | 1.02× faster |
| Array protocol: len | 3 int64 elements | 48.4 | 47.2 | 1.03× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 62,751.8 | 60,395.5 | 1.04× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 70,107.1 | 66,726.1 | 1.05× faster |
| Arguments: bincount weights | 512 elements | 1,092.2 | 1,032.8 | 1.06× faster |
| divmod | 1,024 elements | 9,924.4 | 9,351.8 | 1.06× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 22,658.1 | 21,321.6 | 1.06× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 139.9 | 129.6 | 1.08× faster |
| Array method: tolist | 1,024 elements | 13,803.2 | 12,713.9 | 1.09× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 2,719.2 | 2,487.3 | 1.09× faster |
| Array method: reshape | 1,024 elements | 206.6 | 187.8 | 1.10× faster |
| floor divide | 1,024 elements | 9,049.5 | 8,005.9 | 1.13× faster |
| Array method: tolist | 3 elements | 127.5 | 112.6 | 1.13× faster |
| Arguments: asarray copy | 8 × 3, float64 | 136.2 | 119.9 | 1.14× faster |
| Arguments: array copy | 512 × 3, float64 | 138.2 | 121.5 | 1.14× faster |
| Arguments: asarray copy | 512 × 3, float64 | 138.7 | 119.6 | 1.16× faster |
| Arguments: array copy | 8 × 3, float64 | 141.7 | 121.8 | 1.16× faster |
| integer maximum | 1,024 elements, int64 | 669.3 | 573.9 | 1.17× faster |
| Array method: transpose | 3 elements | 243.9 | 207.0 | 1.18× faster |
| Array method: tolist.rows | 3 × 3 float64 | 174.9 | 148.0 | 1.18× faster |
| Array method: transpose | 1,024 elements | 245.0 | 205.8 | 1.19× faster |
| subtract | 1,024 elements | 657.2 | 546.0 | 1.20× faster |
| Array method: tobytes | 3 elements | 107.0 | 88.4 | 1.21× faster |
| Array protocol: reversed | 3 int64 elements | 305.2 | 248.0 | 1.23× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 3,088.6 | 2,488.9 | 1.24× faster |
| Output reuse: sqrt | 512 × 3, float64 | 1,586.8 | 1,274.1 | 1.25× faster |
| trunc | 3 elements | 396.5 | 317.0 | 1.25× faster |
| floor divide | 3 elements | 391.6 | 310.2 | 1.26× faster |
| Output reuse: degrees | 8 × 3, float64 | 401.8 | 315.5 | 1.27× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 58,573.7 | 45,969.9 | 1.27× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 65,158.8 | 50,872.2 | 1.28× faster |
| logical not | 1,024 elements | 1,075.1 | 838.3 | 1.28× faster |
| vector norm: ord=3, axis=0 | 512 elements | 12,610.4 | 9,700.7 | 1.30× faster |
| Arguments: astype copy | 8 × 3, float64 | 156.1 | 119.5 | 1.31× faster |
| Array method: reshape | 3 elements | 208.1 | 157.6 | 1.32× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 12,662.6 | 9,553.8 | 1.33× faster |
| Arguments: astype copy | 512 × 3, float64 | 155.8 | 117.3 | 1.33× faster |
| Output reuse: square | 8 × 3, float64 | 384.7 | 289.5 | 1.33× faster |
| sqrt | 1,024 elements | 1,154.1 | 859.1 | 1.34× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 924.5 | 678.5 | 1.36× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 919.5 | 673.5 | 1.37× faster |
| square | 3 elements | 393.3 | 285.6 | 1.38× faster |
| Output reuse: ceil | 512 × 3, float64 | 778.3 | 564.5 | 1.38× faster |
| integer minimum | 1,024 elements, int64 | 786.7 | 568.9 | 1.38× faster |
| Array method: ravel | 1,024 elements | 138.0 | 99.7 | 1.38× faster |
| Output reuse: floor | 512 × 3, float64 | 782.0 | 563.7 | 1.39× faster |
| Output reuse: trunc | 8 × 3, float64 | 404.2 | 291.1 | 1.39× faster |
| Output reuse: hypot | 512 × 3, float64 | 12,546.7 | 9,027.8 | 1.39× faster |
| Output reuse: divide | 512 × 3, float64 | 1,461.4 | 1,048.8 | 1.39× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,593.5 | 1,122.5 | 1.42× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 962.5 | 675.0 | 1.43× faster |
| hypot | 1,024 elements | 9,154.6 | 6,410.8 | 1.43× faster |
| Output reuse: arccos | 8 × 3, float64 | 533.0 | 368.0 | 1.45× faster |
| ceil | 1,024 elements | 615.0 | 423.7 | 1.45× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 1,094.5 | 752.5 | 1.45× faster |
| Output reuse: cos | 8 × 3, float64 | 531.2 | 364.7 | 1.46× faster |
| Output reuse: sinh | 8 × 3, float64 | 729.4 | 500.5 | 1.46× faster |
| Output reuse: divmod | 8 × 3, float64 | 1,311.8 | 899.3 | 1.46× faster |
| isfinite | 1,024 elements | 632.2 | 430.6 | 1.47× faster |
| sqrt out | 512 elements | 773.7 | 523.0 | 1.48× faster |
| Arguments: stack axis | 512 × 3, float64 | 5,200.7 | 3,514.8 | 1.48× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,379.0 | 931.5 | 1.48× faster |
| floor | 1,024 elements | 624.6 | 421.1 | 1.48× faster |
| negative | 1,024 elements | 573.7 | 383.9 | 1.49× faster |
| float64 | scalar 3 | 136.2 | 90.9 | 1.50× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 812.6 | 540.8 | 1.50× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,250.5 | 832.0 | 1.50× faster |
| float64 | scalar 1,024 | 135.9 | 90.4 | 1.50× faster |
| Array protocol: unpickle | 1,024 int64 elements | 3,157.8 | 2,095.7 | 1.51× faster |
| Output reuse: tan | 8 × 3, float64 | 548.2 | 363.1 | 1.51× faster |
| integer true divide | 1,024 elements, int64 | 2,385.5 | 1,575.6 | 1.51× faster |
| Output reuse: floor divide | 8 × 3, float64 | 849.0 | 557.8 | 1.52× faster |
| abs | 1,024 elements | 580.7 | 381.2 | 1.52× faster |
| integer divide | 1,024 elements, int64 | 2,397.7 | 1,572.2 | 1.53× faster |
| Array method: astype | 1,024 elements | 791.0 | 516.3 | 1.53× faster |
| iterable | 1,024 elements | 128.7 | 84.0 | 1.53× faster |
| Output reuse: sin | 8 × 3, float64 | 549.4 | 357.3 | 1.54× faster |
| Array method: ravel | 3 elements | 154.4 | 100.4 | 1.54× faster |
| normalize | 1,024 elements | 2,658.1 | 1,726.7 | 1.54× faster |
| Output reuse: power | 8 × 3, float64 | 1,051.2 | 682.8 | 1.54× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 1,817.0 | 1,172.5 | 1.55× faster |
| iterable | 3 elements | 129.6 | 83.4 | 1.55× faster |
| integer negative | 1,024 elements, int64 | 518.5 | 331.1 | 1.57× faster |
| true divide | 1,024 elements | 980.9 | 619.9 | 1.58× faster |
| integer operator.true divide | 1,024 elements, int64 | 2,449.0 | 1,546.1 | 1.58× faster |
| divide | 1,024 elements | 982.6 | 619.7 | 1.59× faster |
| Output reuse: multiply | 512 × 3, float64 | 1,058.0 | 667.2 | 1.59× faster |
| Output reuse: invert | 512 × 3, int64 | 656.9 | 413.5 | 1.59× faster |
| absolute | 1,024 elements | 607.0 | 381.5 | 1.59× faster |
| zeros | 3 elements | 169.6 | 105.9 | 1.60× faster |
| add | 3 elements | 370.0 | 230.9 | 1.60× faster |
| Arguments: empty like shape | 8 × 3, float64 | 386.9 | 241.4 | 1.60× faster |
| empty | 3 elements | 167.5 | 103.5 | 1.62× faster |
| nvarray | 3 elements | 170.0 | 104.6 | 1.63× faster |
| random.rand | 1,024 elements | 6,208.1 | 3,810.8 | 1.63× faster |
| Arguments: round decimals | 8 × 3, float64 | 2,125.5 | 1,304.0 | 1.63× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 938.0 | 574.5 | 1.63× faster |
| equal | 1,024 elements | 569.0 | 348.3 | 1.63× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 1,255.2 | 763.2 | 1.64× faster |
| Output reuse: abs | 512 × 3, float64 | 782.7 | 472.7 | 1.66× faster |
| Arguments: astype dtype | 512 × 3, float64 | 1,076.3 | 649.6 | 1.66× faster |
| integer operator.subtract | 1,024 elements, int64 | 742.9 | 448.0 | 1.66× faster |
| Output reuse: log | 8 × 3, float64 | 509.6 | 307.3 | 1.66× faster |
| log | 1,024 elements | 6,084.6 | 3,667.9 | 1.66× faster |
| ndim | 1,024 elements | 179.2 | 107.6 | 1.67× faster |
| ndim | 3 elements | 180.2 | 107.9 | 1.67× faster |
| Output reuse: remainder | 8 × 3, float64 | 824.8 | 493.8 | 1.67× faster |
| Output reuse: trunc | 512 × 3, float64 | 791.8 | 473.4 | 1.67× faster |
| Output reuse: log | 512 × 3, float64 | 8,807.6 | 5,241.1 | 1.68× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 870.5 | 518.0 | 1.68× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 870.0 | 517.5 | 1.68× faster |
| Arguments: stack dtype | 512 × 3, float64 | 3,628.2 | 2,145.5 | 1.69× faster |
| less equal | 1,024 elements | 584.4 | 345.4 | 1.69× faster |
| in-place power | 1,024 elements | 807.5 | 477.0 | 1.69× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 1,095.6 | 647.0 | 1.69× faster |
| concatenate | 1,024 elements | 1,065.1 | 627.9 | 1.70× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 17,173.5 | 10,107.0 | 1.70× faster |
| multiply | 3 elements | 369.3 | 217.1 | 1.70× faster |
| Output reuse: subtract | 512 × 3, float64 | 1,014.1 | 595.2 | 1.70× faster |
| array | 3 elements | 319.1 | 186.6 | 1.71× faster |
| in-place floor divide | 1,024 elements | 2,002.0 | 1,166.5 | 1.72× faster |
| Array protocol: unpickle | 3 int64 elements | 2,707.6 | 1,576.0 | 1.72× faster |
| indices | 32 × 32 | 3,507.1 | 2,032.4 | 1.73× faster |
| greater | 1,024 elements | 547.3 | 316.1 | 1.73× faster |
| zeros | 1,024 elements | 322.3 | 186.0 | 1.73× faster |
| trunc | 1,024 elements | 680.9 | 392.4 | 1.74× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 1,617.0 | 930.5 | 1.74× faster |
| Output reuse: exp | 512 × 3, float64 | 8,644.7 | 4,962.0 | 1.74× faster |
| exp | 1,024 elements | 6,083.3 | 3,466.5 | 1.75× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 8,609.0 | 4,887.0 | 1.76× faster |
| Array method: min | 1,024 elements | 731.2 | 414.5 | 1.76× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,224.5 | 692.5 | 1.77× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 16,937.5 | 9,564.5 | 1.77× faster |
| subtract | 3 elements | 368.4 | 207.8 | 1.77× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 967.5 | 545.0 | 1.78× faster |
| Output reuse: clip | 512 × 3, float64 | 2,503.9 | 1,410.1 | 1.78× faster |
| Output reuse: exp | 8 × 3, float64 | 538.1 | 303.0 | 1.78× faster |
| bincount | 3 elements | 350.6 | 197.4 | 1.78× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 4,998.5 | 2,809.5 | 1.78× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,479.5 | 831.5 | 1.78× faster |
| Output reuse: signbit | 512 × 3, float64 | 604.5 | 339.5 | 1.78× faster |
| isinf | 1,024 elements | 611.4 | 342.2 | 1.79× faster |
| empty like | 3 elements | 281.9 | 157.6 | 1.79× faster |
| less | 1,024 elements | 574.8 | 321.3 | 1.79× faster |
| Output reuse: right shift | 512 × 3, int64 | 1,235.8 | 689.5 | 1.79× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,664.0 | 927.0 | 1.80× faster |
| 3D vector addition | pre-existing rows | 399.2 | 222.3 | 1.80× faster |
| Arguments: bincount weights | 8 elements | 498.7 | 277.7 | 1.80× faster |
| Arguments: empty like shape | 512 × 3, float64 | 437.3 | 242.9 | 1.80× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,425.0 | 789.0 | 1.81× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 8,916.0 | 4,934.5 | 1.81× faster |
| frombuffer.writable | 1,024 elements | 238.3 | 131.8 | 1.81× faster |
| where | 1,024 elements | 1,692.5 | 935.3 | 1.81× faster |
| not equal | 1,024 elements | 577.6 | 318.1 | 1.82× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,477.5 | 813.0 | 1.82× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 1,373.6 | 755.4 | 1.82× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 1,693.0 | 931.0 | 1.82× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 984.5 | 541.0 | 1.82× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,445.0 | 792.5 | 1.82× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 376.8 | 206.5 | 1.82× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,442.5 | 790.5 | 1.82× faster |
| Output reuse: negative | 512 × 3, float64 | 758.7 | 415.7 | 1.83× faster |
| Output reuse: arctan | 8 × 3, float64 | 515.1 | 281.5 | 1.83× faster |
| fromiter | 3 elements | 537.6 | 293.4 | 1.83× faster |
| empty | 1,024 elements | 218.7 | 119.3 | 1.83× faster |
| Output reuse: add | 512 × 3, float64 | 1,036.3 | 564.7 | 1.84× faster |
| signbit | 1,024 elements | 554.2 | 301.5 | 1.84× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 3,731.5 | 2,029.5 | 1.84× faster |
| 2D vector addition | pre-existing rows | 398.7 | 216.8 | 1.84× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 20,644.0 | 11,199.5 | 1.84× faster |
| Array method: max | 1,024 elements | 742.0 | 402.1 | 1.85× faster |
| Output reuse: isinf | 512 × 3, float64 | 667.3 | 361.4 | 1.85× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 8,597.0 | 4,653.5 | 1.85× faster |
| frombuffer.writable | 3 elements | 241.5 | 130.7 | 1.85× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 2,181.0 | 1,179.5 | 1.85× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,452.5 | 785.5 | 1.85× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 5,224.0 | 2,821.5 | 1.85× faster |
| greater equal | 1,024 elements | 587.1 | 316.7 | 1.85× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,849.0 | 2,613.5 | 1.86× faster |
| Array method: copy | 3 elements | 241.7 | 130.2 | 1.86× faster |
| Output reuse: arcsin | 8 × 3, float64 | 522.5 | 281.3 | 1.86× faster |
| size | 3 elements | 223.5 | 120.2 | 1.86× faster |
| Output reuse: log2 | 8 × 3, float64 | 535.4 | 287.8 | 1.86× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,713.0 | 920.5 | 1.86× faster |
| integer operator.negative | 1,024 elements, int64 | 599.1 | 321.9 | 1.86× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,954.0 | 2,661.5 | 1.86× faster |
| Output reuse: isnan | 512 × 3, float64 | 635.3 | 340.9 | 1.86× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 3,758.5 | 2,014.5 | 1.87× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,231.0 | 659.0 | 1.87× faster |
| Array method: flatten | 3 elements | 246.8 | 132.0 | 1.87× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 5,306.0 | 2,835.5 | 1.87× faster |
| size | 1,024 elements | 223.6 | 119.3 | 1.87× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,136.0 | 606.0 | 1.87× faster |
| integer subtract | 1,024 elements, int64 | 717.5 | 381.6 | 1.88× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 1,031.5 | 548.0 | 1.88× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 3,835.5 | 2,037.5 | 1.88× faster |
| Output reuse: isfinite | 512 × 3, float64 | 691.4 | 366.8 | 1.88× faster |
| Output reuse: log1p | 8 × 3, float64 | 565.5 | 299.6 | 1.89× faster |
| Array method: all | 1,024 elements | 1,295.4 | 686.0 | 1.89× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 2,238.5 | 1,184.3 | 1.89× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 25,463.4 | 13,446.7 | 1.89× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 17,430.5 | 9,200.0 | 1.89× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 8,725.5 | 4,591.0 | 1.90× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 21,579.0 | 11,325.0 | 1.91× faster |
| integer operator.add | 1,024 elements, int64 | 744.1 | 390.2 | 1.91× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 25,652.7 | 13,442.8 | 1.91× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 3,822.5 | 2,002.0 | 1.91× faster |
| squeeze | 1 × 16 × 64 | 286.1 | 149.8 | 1.91× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,299.5 | 679.0 | 1.91× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 2,288.5 | 1,194.5 | 1.92× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,556.0 | 812.0 | 1.92× faster |
| Arguments: fromiter count | 8 Python integers | 699.8 | 364.5 | 1.92× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,325.0 | 690.0 | 1.92× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,518.5 | 789.5 | 1.92× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 26,260.8 | 13,607.4 | 1.93× faster |
| Output reuse: expm1 | 8 × 3, float64 | 547.9 | 283.9 | 1.93× faster |
| bitwise invert | 1,024 elements | 570.6 | 295.4 | 1.93× faster |
| Array protocol: pickle | 1,024 int64 elements | 4,613.5 | 2,387.2 | 1.93× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,521.0 | 785.5 | 1.94× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,481.5 | 765.0 | 1.94× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,855.0 | 1,474.0 | 1.94× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 782.5 | 403.9 | 1.94× faster |
| rint | 1,024 elements | 646.5 | 333.1 | 1.94× faster |
| where(condition): 1d | 512 elements | 1,450.0 | 747.0 | 1.94× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,520.0 | 782.5 | 1.94× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,370.5 | 705.5 | 1.94× faster |
| bitwise not | 1,024 elements | 574.3 | 295.5 | 1.94× faster |
| 3D vector component-wise multiplication | pre-existing rows | 399.3 | 205.4 | 1.94× faster |
| integer add | 3 elements, int64 | 362.6 | 186.5 | 1.94× faster |
| logical xor | 3 elements | 370.5 | 190.3 | 1.95× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,881.5 | 1,478.5 | 1.95× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,059.5 | 542.5 | 1.95× faster |
| 2D vector component-wise multiplication | pre-existing rows | 398.6 | 204.0 | 1.95× faster |
| fabs | 3 elements | 385.4 | 197.2 | 1.95× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,524.5 | 780.0 | 1.95× faster |
| sin out | 8 elements | 429.0 | 219.3 | 1.96× faster |
| Arguments: sort descending | 512 × 3, float64 | 11,601.9 | 5,917.5 | 1.96× faster |
| isnan | 1,024 elements | 582.8 | 297.0 | 1.96× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 20,715.5 | 10,556.0 | 1.96× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 991.7 | 505.2 | 1.96× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 2,292.0 | 1,167.0 | 1.96× faster |
| arcsinh | 3 elements | 423.4 | 215.5 | 1.96× faster |
| Arguments: tobytes order | 512 × 3, float64 | 926.9 | 471.3 | 1.97× faster |
| radians | 3 elements | 326.8 | 166.1 | 1.97× faster |
| sinh | 3 elements | 417.7 | 212.3 | 1.97× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 20,970.5 | 10,656.5 | 1.97× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,535.5 | 779.5 | 1.97× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 503.6 | 255.6 | 1.97× faster |
| column stack | 1,024 elements | 2,822.6 | 1,432.4 | 1.97× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 523.0 | 265.3 | 1.97× faster |
| nvarray | 1,024 elements | 330.6 | 167.6 | 1.97× faster |
| Output reuse: rint | 512 × 3, float64 | 762.8 | 386.5 | 1.97× faster |
| invert | 1,024 elements | 582.5 | 295.0 | 1.97× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,625.5 | 823.0 | 1.98× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,154.5 | 583.0 | 1.98× faster |
| 3D vector subtraction | pre-existing rows | 396.4 | 199.8 | 1.98× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,217.5 | 1,620.5 | 1.99× faster |
| arctan2 | 3 elements | 402.8 | 202.7 | 1.99× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 3,126.5 | 1,571.5 | 1.99× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 1,406.6 | 706.6 | 1.99× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 2,021.0 | 1,015.0 | 1.99× faster |
| logical or | 3 elements | 373.8 | 187.2 | 2.00× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,566.5 | 784.0 | 2.00× faster |
| 2D vector subtraction | pre-existing rows | 396.2 | 198.0 | 2.00× faster |
| deg2rad | 3 elements | 326.9 | 163.3 | 2.00× faster |
| operator.divmod | 3 elements | 958.7 | 478.4 | 2.00× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 444.1 | 221.6 | 2.00× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,137.5 | 2,064.0 | 2.00× faster |
| empty like | 1,024 elements | 313.7 | 156.4 | 2.01× faster |
| integer less equal | 1,024 elements, int64 | 671.2 | 334.6 | 2.01× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,987.0 | 1,487.0 | 2.01× faster |
| Output reuse: greater equal | 512 × 3, float64 | 815.4 | 404.5 | 2.02× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,585.0 | 786.0 | 2.02× faster |
| random.uniform | 1,024 elements | 7,906.3 | 3,918.7 | 2.02× faster |
| take | 1,024 elements | 2,277.8 | 1,124.4 | 2.03× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,198.0 | 590.5 | 2.03× faster |
| integer greater equal | 1,024 elements, int64 | 674.5 | 332.1 | 2.03× faster |
| integer operator.invert | 1,024 elements, int64 | 583.7 | 287.3 | 2.03× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,361.0 | 669.0 | 2.03× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,107.5 | 2,019.0 | 2.03× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 20,653.5 | 10,148.0 | 2.04× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,172.5 | 2,045.5 | 2.04× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,153.0 | 2,034.5 | 2.04× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 637.0 | 312.0 | 2.04× faster |
| Output reuse: greater | 512 × 3, float64 | 818.3 | 400.6 | 2.04× faster |
| rint | 3 elements | 384.5 | 188.2 | 2.04× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,223.5 | 1,575.5 | 2.05× faster |
| integer less | 1,024 elements, int64 | 685.1 | 334.5 | 2.05× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 1,003.5 | 489.0 | 2.05× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 4,499.0 | 2,188.0 | 2.06× faster |
| interp.periodic | 1,024 elements | 38,588.0 | 18,740.5 | 2.06× faster |
| Output reuse: radians | 8 × 3, float64 | 405.1 | 196.7 | 2.06× faster |
| log1p | 3 elements | 399.2 | 193.8 | 2.06× faster |
| cumprod | 1,024 elements | 5,246.0 | 2,544.1 | 2.06× faster |
| integer mod | 3 elements, int64 | 388.4 | 188.3 | 2.06× faster |
| log10 | 3 elements | 403.7 | 195.7 | 2.06× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,417.0 | 2,625.5 | 2.06× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 3,998.0 | 1,936.5 | 2.06× faster |
| integer remainder | 3 elements, int64 | 388.8 | 188.3 | 2.06× faster |
| integer divmod | 3 elements, int64 | 941.6 | 456.0 | 2.06× faster |
| integer multiply | 3 elements, int64 | 370.4 | 179.3 | 2.07× faster |
| fmin | 1,024 elements | 771.3 | 373.3 | 2.07× faster |
| integer greater | 1,024 elements, int64 | 688.3 | 332.9 | 2.07× faster |
| where(condition): 1d | 8 elements | 374.3 | 180.9 | 2.07× faster |
| frombuffer | 1,024 elements | 252.0 | 121.4 | 2.08× faster |
| Arguments: argsort descending | 512 × 3, float64 | 12,438.4 | 5,991.3 | 2.08× faster |
| rad2deg | 3 elements | 327.2 | 157.6 | 2.08× faster |
| expm1 | 3 elements | 397.5 | 191.4 | 2.08× faster |
| Output reuse: log10 | 8 × 3, float64 | 599.2 | 288.5 | 2.08× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 446.5 | 214.6 | 2.08× faster |
| Output reuse: concatenate | 8 × 3, float64 | 797.4 | 383.2 | 2.08× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,423.5 | 682.0 | 2.09× faster |
| log2 | 3 elements | 396.7 | 189.8 | 2.09× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,897.0 | 903.3 | 2.10× faster |
| degrees | 3 elements | 327.2 | 155.7 | 2.10× faster |
| integer operator.less | 1,024 elements, int64 | 695.8 | 330.8 | 2.10× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,156.0 | 1,497.0 | 2.11× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 21,781.5 | 10,321.5 | 2.11× faster |
| arctan | 3 elements | 394.3 | 186.8 | 2.11× faster |
| Output reuse: square | 512 × 3, float64 | 777.2 | 368.0 | 2.11× faster |
| Array method: astype | 3 elements | 309.3 | 146.4 | 2.11× faster |
| Output reuse: divide | 8 × 3, float64 | 644.6 | 305.1 | 2.11× faster |
| integer operator.less equal | 1,024 elements, int64 | 697.2 | 329.9 | 2.11× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,151.5 | 1,491.0 | 2.11× faster |
| Arguments: astype dtype | 8 × 3, float64 | 347.5 | 164.3 | 2.12× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,027.5 | 485.4 | 2.12× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,228.5 | 1,525.0 | 2.12× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,121.5 | 1,474.0 | 2.12× faster |
| right shift | 3 elements | 362.6 | 171.0 | 2.12× faster |
| frombuffer | 3 elements | 252.9 | 119.2 | 2.12× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,209.5 | 570.0 | 2.12× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 3,792.0 | 1,784.5 | 2.12× faster |
| fmax | 1,024 elements | 733.7 | 344.6 | 2.13× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 3,020.5 | 1,418.5 | 2.13× faster |
| log | 3 elements | 396.3 | 186.1 | 2.13× faster |
| integer operator.greater | 1,024 elements, int64 | 694.3 | 325.9 | 2.13× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,385.5 | 649.5 | 2.13× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 3,300.0 | 1,546.5 | 2.13× faster |
| integer subtract | 3 elements, int64 | 365.3 | 171.1 | 2.14× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,753.5 | 2,223.5 | 2.14× faster |
| power | 1,024 elements | 16,736.6 | 7,809.9 | 2.14× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,781.0 | 831.0 | 2.14× faster |
| pow | 1,024 elements | 16,755.7 | 7,812.5 | 2.14× faster |
| arcsin | 3 elements | 393.3 | 183.3 | 2.15× faster |
| Output reuse: left shift | 512 × 3, int64 | 1,162.0 | 541.5 | 2.15× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 420.0 | 195.5 | 2.15× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,328.0 | 1,547.5 | 2.15× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,211.0 | 563.0 | 2.15× faster |
| fmin.different | 1,024 elements | 728.1 | 338.3 | 2.15× faster |
| exp | 3 elements | 393.2 | 182.6 | 2.15× faster |
| Arguments: transpose axes | 512 × 3, float64 | 472.4 | 219.1 | 2.16× faster |
| Arguments: transpose axes | 8 × 3, float64 | 466.0 | 216.1 | 2.16× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,902.5 | 1,344.0 | 2.16× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 3,326.5 | 1,540.0 | 2.16× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,743.0 | 2,655.5 | 2.16× faster |
| integer power | 3 elements, int64 | 368.5 | 170.3 | 2.16× faster |
| integer pow | 3 elements, int64 | 368.3 | 170.2 | 2.16× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 20,986.0 | 9,698.0 | 2.16× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,211.5 | 559.5 | 2.17× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,206.5 | 557.0 | 2.17× faster |
| Array method: flatten | 1,024 elements | 435.3 | 200.9 | 2.17× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,221.0 | 563.5 | 2.17× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 425.0 | 196.0 | 2.17× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,256.5 | 578.5 | 2.17× faster |
| left shift | 3 elements | 368.6 | 169.6 | 2.17× faster |
| Arguments: interp period | 512 elements | 16,360.6 | 7,521.9 | 2.18× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 1,436.7 | 660.4 | 2.18× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 4,231.0 | 1,942.0 | 2.18× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 18,293.5 | 8,392.5 | 2.18× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,779.5 | 2,190.5 | 2.18× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 650.5 | 298.0 | 2.18× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 3,633.5 | 1,663.5 | 2.18× faster |
| Output reuse: add | 8 × 3, float64 | 649.0 | 296.9 | 2.19× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 4,475.0 | 2,046.0 | 2.19× faster |
| integer floor divide | 3 elements, int64 | 390.0 | 178.1 | 2.19× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,239.5 | 566.0 | 2.19× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 3,091.7 | 1,411.6 | 2.19× faster |
| signbit | 3 elements | 384.4 | 175.2 | 2.19× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 641.0 | 292.0 | 2.20× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 3,377.5 | 1,538.0 | 2.20× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,366.0 | 1,532.0 | 2.20× faster |
| arcsinh | 1,024 elements | 17,024.0 | 7,742.5 | 2.20× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,244.0 | 564.5 | 2.20× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,994.0 | 1,358.5 | 2.20× faster |
| Output reuse: concatenate | 512 × 3, float64 | 5,429.1 | 2,461.2 | 2.21× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 430.5 | 195.0 | 2.21× faster |
| integer operator.greater equal | 1,024 elements, int64 | 726.8 | 329.0 | 2.21× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,282.5 | 580.5 | 2.21× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,790.5 | 1,714.5 | 2.21× faster |
| isinf | 3 elements | 397.7 | 179.8 | 2.21× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,412.5 | 638.0 | 2.21× faster |
| argmax | 1,024 elements | 1,141.6 | 515.6 | 2.21× faster |
| frombuffer.offset | 1,024 elements | 497.5 | 224.6 | 2.22× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 395.5 | 178.5 | 2.22× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 18,271.5 | 8,237.0 | 2.22× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 402.0 | 181.0 | 2.22× faster |
| integer equal | 1,024 elements, int64 | 610.6 | 274.8 | 2.22× faster |
| searchsorted | 1,024 elements | 13,708.5 | 6,169.1 | 2.22× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 21,459.0 | 9,649.5 | 2.22× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 50,119.5 | 22,535.5 | 2.22× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,252.0 | 562.5 | 2.23× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 3,802.0 | 1,708.0 | 2.23× faster |
| hypot | 3 elements | 378.7 | 170.1 | 2.23× faster |
| floor | 3 elements | 338.6 | 152.0 | 2.23× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 3,724.0 | 1,664.5 | 2.24× faster |
| Arguments: take clip | 512 × 3, float64 | 2,445.2 | 1,091.9 | 2.24× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,262.5 | 563.5 | 2.24× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,245.5 | 555.5 | 2.24× faster |
| bitwise xor | 3 elements | 363.8 | 162.2 | 2.24× faster |
| Output reuse: less | 512 × 3, float64 | 815.0 | 363.3 | 2.24× faster |
| Output reuse: subtract | 8 × 3, float64 | 651.7 | 290.1 | 2.25× faster |
| frombuffer.offset | 3 elements | 501.7 | 222.9 | 2.25× faster |
| bitwise and | 3 elements | 363.3 | 161.4 | 2.25× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,277.5 | 567.0 | 2.25× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 885.5 | 392.5 | 2.26× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,284.0 | 569.0 | 2.26× faster |
| square | 1,024 elements | 657.6 | 291.1 | 2.26× faster |
| Output reuse: not equal | 512 × 3, float64 | 812.9 | 359.6 | 2.26× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,283.5 | 567.5 | 2.26× faster |
| bitwise or | 3 elements | 364.4 | 161.1 | 2.26× faster |
| concatenate | 3 elements | 599.8 | 265.0 | 2.26× faster |
| Output reuse: multiply | 8 × 3, float64 | 660.7 | 291.9 | 2.26× faster |
| nonzero | 3 elements | 554.0 | 244.5 | 2.27× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,868.5 | 1,265.5 | 2.27× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,259.5 | 555.5 | 2.27× faster |
| isnan | 3 elements | 400.6 | 176.6 | 2.27× faster |
| Array protocol: pickle | 3 int64 elements | 4,118.5 | 1,815.3 | 2.27× faster |
| integer add | 1,024 elements, int64 | 719.8 | 317.1 | 2.27× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 51,331.5 | 22,601.5 | 2.27× faster |
| Array method: copy | 1,024 elements | 450.2 | 198.2 | 2.27× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 17,780.5 | 7,815.5 | 2.28× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 17,778.0 | 7,803.0 | 2.28× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 18,686.5 | 8,197.0 | 2.28× faster |
| integer operator.remainder | 3 elements, int64 | 409.8 | 179.6 | 2.28× faster |
| integer operator.add | 3 elements, int64 | 396.5 | 173.5 | 2.29× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,209.5 | 528.0 | 2.29× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,338.5 | 1,455.5 | 2.29× faster |
| Output reuse: less equal | 512 × 3, float64 | 818.4 | 356.5 | 2.30× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 4,716.5 | 2,053.0 | 2.30× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 4,542.0 | 1,976.0 | 2.30× faster |
| vector norm: ord=2, axis=0 | 512 elements | 2,408.6 | 1,047.7 | 2.30× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,270.5 | 552.0 | 2.30× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 4,673.0 | 2,027.0 | 2.31× faster |
| tan | 3 elements | 341.5 | 148.0 | 2.31× faster |
| Output reuse: equal | 512 × 3, float64 | 824.8 | 357.3 | 2.31× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,359.0 | 1,888.0 | 2.31× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,291.0 | 559.0 | 2.31× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 4,572.0 | 1,979.0 | 2.31× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,384.0 | 599.0 | 2.31× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,307.0 | 565.5 | 2.31× faster |
| atleast 1d | 3 elements | 244.1 | 105.5 | 2.31× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 420.0 | 181.5 | 2.31× faster |
| integer abs | 1,024 elements, int64 | 611.6 | 264.2 | 2.31× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,311.5 | 565.0 | 2.32× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,290.0 | 555.5 | 2.32× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,352.5 | 582.0 | 2.32× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,220.0 | 1,815.5 | 2.32× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,374.0 | 591.0 | 2.32× faster |
| atleast 1d | 1,024 elements | 244.0 | 104.9 | 2.33× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 18,568.0 | 7,981.5 | 2.33× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,924.0 | 1,686.5 | 2.33× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 26,486.2 | 11,352.3 | 2.33× faster |
| integer operator.equal | 1,024 elements, int64 | 630.0 | 269.9 | 2.33× faster |
| ceil | 3 elements | 356.0 | 152.5 | 2.33× faster |
| 3D vector component-wise division | pre-existing rows | 386.0 | 165.3 | 2.34× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 1,306.0 | 558.0 | 2.34× faster |
| integer absolute | 1,024 elements, int64 | 617.5 | 263.8 | 2.34× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,336.5 | 1,424.5 | 2.34× faster |
| isfinite | 3 elements | 407.6 | 174.0 | 2.34× faster |
| Output reuse: logical not | 8 × 3, float64 | 403.4 | 171.9 | 2.35× faster |
| sqrt out | 8 elements | 371.6 | 158.3 | 2.35× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,878.0 | 1,226.0 | 2.35× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,192.5 | 1,357.0 | 2.35× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 18,102.0 | 7,692.0 | 2.35× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,330.0 | 565.0 | 2.35× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 897.5 | 381.0 | 2.36× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 12,397.0 | 5,257.0 | 2.36× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,869.0 | 1,638.0 | 2.36× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,162.5 | 492.0 | 2.36× faster |
| integer not equal | 1,024 elements, int64 | 653.3 | 276.1 | 2.37× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,624.5 | 686.5 | 2.37× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,678.5 | 2,399.0 | 2.37× faster |
| copysign | 1,024 elements | 1,263.8 | 533.4 | 2.37× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,889.0 | 797.0 | 2.37× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 7,981.0 | 3,367.0 | 2.37× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 582.2 | 245.5 | 2.37× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 1,302.0 | 549.0 | 2.37× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 2,189.8 | 922.8 | 2.37× faster |
| 2D vector component-wise division | pre-existing rows | 385.5 | 162.4 | 2.37× faster |
| integer operator.multiply | 3 elements, int64 | 401.5 | 169.1 | 2.37× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,224.0 | 515.0 | 2.38× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 7,791.0 | 3,273.0 | 2.38× faster |
| matmul | 1,024 elements | 850.0 | 357.0 | 2.38× faster |
| logical and | 3 elements | 373.9 | 157.0 | 2.38× faster |
| Arguments: stack dtype | 8 × 3, float64 | 2,044.3 | 857.8 | 2.38× faster |
| divmod | 3 elements | 929.1 | 389.7 | 2.38× faster |
| copysign | 3 elements | 411.5 | 172.5 | 2.39× faster |
| squared distance | 1,024 elements | 1,730.4 | 724.8 | 2.39× faster |
| transpose | 16 × 64 | 386.9 | 162.0 | 2.39× faster |
| operator.right shift | 3 elements | 392.4 | 164.2 | 2.39× faster |
| cos | 3 elements | 343.0 | 143.5 | 2.39× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,894.0 | 792.0 | 2.39× faster |
| sin | 3 elements | 345.7 | 144.5 | 2.39× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 907.6 | 379.3 | 2.39× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,100.0 | 1,713.0 | 2.39× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 18,654.5 | 7,765.5 | 2.40× faster |
| dot | 1,024 elements | 638.9 | 265.7 | 2.40× faster |
| bitwise not | 3 elements | 329.9 | 137.0 | 2.41× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,874.5 | 1,192.5 | 2.41× faster |
| invert | 3 elements | 330.2 | 136.9 | 2.41× faster |
| where(condition): 2d | 8 × 2 | 663.8 | 275.2 | 2.41× faster |
| bitwise invert | 3 elements | 330.0 | 136.8 | 2.41× faster |
| bitwise or | 1,024 elements | 707.1 | 293.1 | 2.41× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 17,759.5 | 7,359.0 | 2.41× faster |
| arccos | 3 elements | 337.6 | 139.8 | 2.41× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 25,503.0 | 10,557.5 | 2.42× faster |
| unravel index | 3 elements | 774.0 | 320.3 | 2.42× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 3,682.0 | 1,523.5 | 2.42× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,356.0 | 561.0 | 2.42× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,310.5 | 542.0 | 2.42× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 841.5 | 348.0 | 2.42× faster |
| integer operator.subtract | 3 elements, int64 | 396.2 | 163.8 | 2.42× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 4,872.0 | 2,014.0 | 2.42× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,840.5 | 1,999.5 | 2.42× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,900.5 | 1,196.5 | 2.42× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 831.5 | 343.0 | 2.42× faster |
| integer not equal | 3 elements, int64 | 366.1 | 151.0 | 2.42× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 17,742.5 | 7,308.0 | 2.43× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,323.5 | 544.5 | 2.43× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,294.5 | 532.5 | 2.43× faster |
| Output reuse: vecdot | 8 × 3, float64 | 940.1 | 386.7 | 2.43× faster |
| shape | 1,024 elements | 204.0 | 83.9 | 2.43× faster |
| shape | 3 elements | 203.8 | 83.8 | 2.43× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 4,486.0 | 1,844.0 | 2.43× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 854.0 | 351.0 | 2.43× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 17,803.0 | 7,313.5 | 2.43× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 18,614.0 | 7,646.0 | 2.43× faster |
| integer less | 3 elements, int64 | 367.4 | 150.8 | 2.44× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,343.0 | 551.0 | 2.44× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,873.0 | 1,178.0 | 2.44× faster |
| integer equal | 3 elements, int64 | 366.7 | 150.3 | 2.44× faster |
| integer less equal | 3 elements, int64 | 367.4 | 150.5 | 2.44× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,818.0 | 1,561.5 | 2.45× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,874.0 | 1,993.0 | 2.45× faster |
| integer greater | 3 elements, int64 | 368.1 | 150.4 | 2.45× faster |
| Output reuse: sign | 8 × 3, float64 | 417.5 | 170.2 | 2.45× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,272.5 | 1,334.0 | 2.45× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 24,783.5 | 10,092.5 | 2.46× faster |
| isscalar | 1,024 elements | 677.3 | 275.8 | 2.46× faster |
| integer greater equal | 3 elements, int64 | 368.7 | 150.1 | 2.46× faster |
| power | 3 elements | 413.1 | 168.1 | 2.46× faster |
| result type | 1,024 elements | 183.8 | 74.7 | 2.46× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,231.5 | 500.5 | 2.46× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,378.5 | 560.0 | 2.46× faster |
| integer negative | 3 elements, int64 | 333.8 | 135.6 | 2.46× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 1,189.0 | 483.0 | 2.46× faster |
| integer positive | 3 elements, int64 | 327.9 | 133.2 | 2.46× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 16,720.0 | 6,791.0 | 2.46× faster |
| pow | 3 elements | 413.5 | 167.8 | 2.46× faster |
| logical not | 3 elements | 336.4 | 136.5 | 2.46× faster |
| copy | 3 elements | 496.6 | 201.5 | 2.46× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,795.5 | 1,134.0 | 2.47× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 25,798.0 | 10,464.5 | 2.47× faster |
| bitwise and | 1,024 elements | 711.2 | 288.4 | 2.47× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 690.5 | 280.0 | 2.47× faster |
| isscalar | 3 elements | 679.2 | 275.4 | 2.47× faster |
| not equal | 3 elements | 377.8 | 153.0 | 2.47× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,967.0 | 1,201.5 | 2.47× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 18,573.5 | 7,519.5 | 2.47× faster |
| result type | 3 elements | 183.8 | 74.3 | 2.47× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 18,266.0 | 7,377.0 | 2.48× faster |
| Output reuse: sqrt | 8 × 3, float64 | 373.6 | 150.8 | 2.48× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,962.5 | 1,599.0 | 2.48× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,243.0 | 501.5 | 2.48× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 3,676.5 | 1,483.0 | 2.48× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 25,026.5 | 10,093.5 | 2.48× faster |
| add | 1,024 elements | 791.8 | 319.1 | 2.48× faster |
| operator.left shift | 3 elements | 397.8 | 159.9 | 2.49× faster |
| integer operator.power | 3 elements, int64 | 388.8 | 156.2 | 2.49× faster |
| less | 3 elements | 379.1 | 152.2 | 2.49× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,858.7 | 745.6 | 2.49× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 24,966.0 | 10,014.0 | 2.49× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,904.0 | 763.5 | 2.49× faster |
| less equal | 3 elements | 377.5 | 151.3 | 2.50× faster |
| in-place right shift | 1,024 elements | 1,270.0 | 509.0 | 2.50× faster |
| greater | 3 elements | 379.6 | 152.1 | 2.50× faster |
| equal | 3 elements | 379.0 | 151.8 | 2.50× faster |
| arctan | 1,024 elements | 6,225.6 | 2,492.9 | 2.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 902.5 | 361.0 | 2.50× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 5,007.0 | 2,002.5 | 2.50× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 4,989.5 | 1,994.0 | 2.50× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 4,430.5 | 1,770.5 | 2.50× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,214.0 | 485.0 | 2.50× faster |
| positive | 3 elements | 334.8 | 133.7 | 2.50× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 25,403.5 | 10,142.5 | 2.50× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,190.0 | 1,273.0 | 2.51× faster |
| integer minimum | 3 elements, int64 | 372.8 | 148.6 | 2.51× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,033.5 | 1,208.5 | 2.51× faster |
| integer operator.absolute | 1,024 elements, int64 | 637.5 | 253.8 | 2.51× faster |
| integer multiply | 1,024 elements, int64 | 789.6 | 314.1 | 2.51× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,339.0 | 2,123.0 | 2.51× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 820.6 | 326.2 | 2.52× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,307.0 | 1,314.5 | 2.52× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 18,096.0 | 7,189.5 | 2.52× faster |
| logical and | 1,024 elements | 1,631.2 | 647.6 | 2.52× faster |
| random.randint | 1,024 elements | 11,505.3 | 4,566.4 | 2.52× faster |
| Arguments: tobytes order | 8 × 3, float64 | 383.8 | 152.3 | 2.52× faster |
| Output reuse: rint | 8 × 3, float64 | 384.7 | 152.6 | 2.52× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,496.5 | 2,180.0 | 2.52× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,365.5 | 541.5 | 2.52× faster |
| Output reuse: floor | 8 × 3, float64 | 401.3 | 159.1 | 2.52× faster |
| bitwise xor | 1,024 elements | 723.1 | 286.3 | 2.53× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 861.5 | 341.0 | 2.53× faster |
| integer maximum | 3 elements, int64 | 371.7 | 147.1 | 2.53× faster |
| sign | 3 elements | 341.9 | 135.3 | 2.53× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,270.0 | 502.0 | 2.53× faster |
| log1p | 1,024 elements | 8,395.3 | 3,315.3 | 2.53× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 1,501.4 | 592.9 | 2.53× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,242.5 | 490.5 | 2.53× faster |
| operator.xor | 3 elements | 395.8 | 156.2 | 2.53× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,876.0 | 1,529.5 | 2.53× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 2,494.7 | 984.3 | 2.53× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 1,707.0 | 673.5 | 2.53× faster |
| atleast 2d | 1,024 elements | 493.5 | 194.6 | 2.54× faster |
| arcsin | 1,024 elements | 6,237.4 | 2,459.3 | 2.54× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 5,616.5 | 2,212.5 | 2.54× faster |
| integer operator.multiply | 1,024 elements, int64 | 841.7 | 331.5 | 2.54× faster |
| minimum | 3 elements | 381.1 | 150.0 | 2.54× faster |
| Output reuse: invert | 8 × 3, int64 | 378.6 | 149.0 | 2.54× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 7,803.5 | 3,070.0 | 2.54× faster |
| greater equal | 3 elements | 384.2 | 151.1 | 2.54× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 24,593.0 | 9,666.0 | 2.54× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,288.5 | 2,076.0 | 2.55× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 918.5 | 360.5 | 2.55× faster |
| integer operator.bitwise and | 3 elements, int64 | 393.6 | 154.3 | 2.55× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,403.0 | 550.0 | 2.55× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 5,662.5 | 2,219.0 | 2.55× faster |
| minimum | 1,024 elements | 724.0 | 283.6 | 2.55× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 24,502.5 | 9,595.0 | 2.55× faster |
| integer operator.not equal | 1,024 elements, int64 | 682.7 | 267.3 | 2.55× faster |
| Output reuse: arctan | 512 × 3, float64 | 8,884.1 | 3,474.4 | 2.56× faster |
| squared length | 1,024 elements | 664.3 | 259.7 | 2.56× faster |
| integer operator.bitwise or | 3 elements, int64 | 393.8 | 153.9 | 2.56× faster |
| atleast 2d | 3 elements | 495.3 | 193.5 | 2.56× faster |
| Output reuse: signbit | 8 × 3, float64 | 381.2 | 148.9 | 2.56× faster |
| maximum | 1,024 elements | 723.8 | 282.7 | 2.56× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 17,647.5 | 6,891.5 | 2.56× faster |
| integer abs | 3 elements, int64 | 330.1 | 128.9 | 2.56× faster |
| maximum | 3 elements | 381.5 | 148.6 | 2.57× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,164.0 | 1,232.0 | 2.57× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,387.0 | 539.5 | 2.57× faster |
| integer absolute | 3 elements, int64 | 331.7 | 129.0 | 2.57× faster |
| operator.floordiv | 3 elements | 441.8 | 171.6 | 2.57× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1,219.0 | 473.0 | 2.58× faster |
| interp.unordered | 3 elements | 802.7 | 311.4 | 2.58× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 7,677.0 | 2,972.0 | 2.58× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,128.5 | 1,210.0 | 2.59× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 693.6 | 267.9 | 2.59× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 5,081.5 | 1,961.5 | 2.59× faster |
| transpose | 1 × 3 | 393.5 | 151.8 | 2.59× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 1,138.0 | 439.0 | 2.59× faster |
| diagonal | 32 × 32 | 636.1 | 245.1 | 2.60× faster |
| reshape | 1,024 elements | 724.8 | 279.2 | 2.60× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,315.5 | 506.5 | 2.60× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 710.3 | 273.4 | 2.60× faster |
| Output reuse: ceil | 8 × 3, float64 | 407.9 | 157.0 | 2.60× faster |
| copy | 1,024 elements | 731.2 | 281.3 | 2.60× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,296.0 | 497.5 | 2.61× faster |
| interp | 3 elements | 799.9 | 306.6 | 2.61× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,380.0 | 2,061.0 | 2.61× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 3,983.5 | 1,525.5 | 2.61× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,388.5 | 2,061.0 | 2.61× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,101.0 | 421.0 | 2.62× faster |
| Output reuse: positive | 8 × 3, float64 | 387.6 | 148.2 | 2.62× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 1,957.5 | 748.0 | 2.62× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 18,061.5 | 6,899.0 | 2.62× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 1,115.0 | 425.5 | 2.62× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 16,960.0 | 6,471.5 | 2.62× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,316.5 | 2,028.0 | 2.62× faster |
| log2 | 1,024 elements | 7,432.7 | 2,833.3 | 2.62× faster |
| diagonal | 1 × 3 | 642.1 | 244.7 | 2.62× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 16,947.0 | 6,456.0 | 2.62× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,380.0 | 2,049.0 | 2.63× faster |
| Output reuse: isnan | 8 × 3, float64 | 394.0 | 150.0 | 2.63× faster |
| squeeze | 1 × 3 | 282.5 | 107.5 | 2.63× faster |
| fmin | 3 elements | 445.4 | 169.4 | 2.63× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 895.5 | 340.5 | 2.63× faster |
| count nonzero | 3 elements | 271.2 | 103.1 | 2.63× faster |
| Arguments: round decimals | 512 × 3, float64 | 3,906.3 | 1,484.7 | 2.63× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 25,275.5 | 9,598.5 | 2.63× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,599.0 | 2,125.5 | 2.63× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 21,140.0 | 8,019.5 | 2.64× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,356.5 | 2,031.0 | 2.64× faster |
| true divide | 3 elements | 357.1 | 135.3 | 2.64× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,298.0 | 1,249.5 | 2.64× faster |
| operator.xor | 1,024 elements | 725.4 | 274.8 | 2.64× faster |
| divide | 3 elements | 357.0 | 135.2 | 2.64× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,394.5 | 527.5 | 2.64× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,356.0 | 512.5 | 2.65× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 4,007.5 | 1,514.0 | 2.65× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,129.5 | 426.5 | 2.65× faster |
| unique: return counts | 512 elements | 12,346.9 | 4,661.7 | 2.65× faster |
| logical xor | 1,024 elements | 1,632.7 | 616.3 | 2.65× faster |
| Output reuse: fabs | 8 × 3, float64 | 398.0 | 150.2 | 2.65× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,342.5 | 506.5 | 2.65× faster |
| Output reuse: abs | 8 × 3, float64 | 400.4 | 150.4 | 2.66× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 4,592.0 | 1,724.0 | 2.66× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 23,716.0 | 8,897.0 | 2.67× faster |
| arccos | 1,024 elements | 6,346.9 | 2,380.3 | 2.67× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 24,924.5 | 9,347.0 | 2.67× faster |
| fmax | 3 elements | 446.3 | 167.3 | 2.67× faster |
| right shift | 1,024 elements | 769.1 | 288.0 | 2.67× faster |
| mod | 3 elements | 389.5 | 145.7 | 2.67× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 1,115.0 | 417.0 | 2.67× faster |
| Output reuse: isfinite | 8 × 3, float64 | 395.3 | 147.8 | 2.67× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 18,617.0 | 6,949.0 | 2.68× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,437.5 | 2,402.5 | 2.68× faster |
| remainder | 3 elements | 390.5 | 145.7 | 2.68× faster |
| Output reuse: arcsin | 512 × 3, float64 | 9,231.1 | 3,444.2 | 2.68× faster |
| diff | 1,024 elements | 2,336.2 | 871.2 | 2.68× faster |
| inner | 1,024 elements | 795.3 | 296.5 | 2.68× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 699.5 | 260.5 | 2.69× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 894.5 | 333.0 | 2.69× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,334.5 | 496.5 | 2.69× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 867.0 | 322.0 | 2.69× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,342.0 | 1,241.0 | 2.69× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 18,681.0 | 6,926.0 | 2.70× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 17,087.0 | 6,331.0 | 2.70× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,330.5 | 492.5 | 2.70× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 22,885.0 | 8,466.5 | 2.70× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,136.0 | 420.0 | 2.70× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 17,075.0 | 6,307.5 | 2.71× faster |
| Output reuse: log2 | 512 × 3, float64 | 10,838.3 | 4,002.2 | 2.71× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,046.0 | 1,863.0 | 2.71× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,117.5 | 412.0 | 2.71× faster |
| Arguments: stack axis | 8 × 3, float64 | 2,122.3 | 782.3 | 2.71× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 23,971.5 | 8,834.5 | 2.71× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 13,027.5 | 4,799.0 | 2.71× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 665.5 | 245.0 | 2.72× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,087.0 | 400.0 | 2.72× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,417.5 | 521.5 | 2.72× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,370.0 | 503.5 | 2.72× faster |
| integer operator.less equal | 3 elements, int64 | 393.8 | 144.7 | 2.72× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,116.5 | 410.0 | 2.72× faster |
| integer divide | 3 elements, int64 | 831.7 | 305.4 | 2.72× faster |
| Output reuse: isinf | 8 × 3, float64 | 396.0 | 145.3 | 2.73× faster |
| Output reuse: log1p | 512 × 3, float64 | 12,852.0 | 4,715.3 | 2.73× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 23,027.0 | 8,446.0 | 2.73× faster |
| sqrt | 3 elements | 327.2 | 120.0 | 2.73× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 19,064.0 | 6,989.5 | 2.73× faster |
| left shift | 1,024 elements | 670.6 | 245.6 | 2.73× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,387.5 | 2,338.5 | 2.73× faster |
| where(condition): 2d | 512 × 2 | 5,481.9 | 2,006.4 | 2.73× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 23,217.5 | 8,497.5 | 2.73× faster |
| integer operator.negative | 3 elements, int64 | 353.1 | 129.2 | 2.73× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,078.0 | 1,126.0 | 2.73× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,133.5 | 414.5 | 2.73× faster |
| integer operator.less | 3 elements, int64 | 393.6 | 143.9 | 2.74× faster |
| integer operator.greater equal | 3 elements, int64 | 394.3 | 144.0 | 2.74× faster |
| integer operator.equal | 3 elements, int64 | 393.5 | 143.7 | 2.74× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 3,850.0 | 1,405.5 | 2.74× faster |
| integer operator.not equal | 3 elements, int64 | 394.2 | 143.9 | 2.74× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 4,622.0 | 1,684.5 | 2.74× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,132.0 | 412.5 | 2.74× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,357.5 | 2,316.0 | 2.75× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,145.0 | 417.0 | 2.75× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,373.0 | 499.5 | 2.75× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 4,121.5 | 1,499.0 | 2.75× faster |
| integer operator.greater | 3 elements, int64 | 393.9 | 143.2 | 2.75× faster |
| array equal | 1,024 elements | 1,600.1 | 581.6 | 2.75× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,233.5 | 1,901.5 | 2.75× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 1,116.5 | 405.5 | 2.75× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 907.0 | 329.0 | 2.76× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,322.0 | 479.5 | 2.76× faster |
| Output reuse: hypot | 8 × 3, float64 | 822.2 | 298.2 | 2.76× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,418.0 | 1,239.0 | 2.76× faster |
| multiply | 1,024 elements | 815.6 | 295.6 | 2.76× faster |
| argwhere | 1,024 elements | 5,177.2 | 1,874.3 | 2.76× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,482.2 | 536.5 | 2.76× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,111.0 | 402.0 | 2.76× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,376.5 | 498.0 | 2.76× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,369.5 | 495.0 | 2.77× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 23,618.0 | 8,531.5 | 2.77× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,129.5 | 408.0 | 2.77× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 700.5 | 253.0 | 2.77× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,119.0 | 403.5 | 2.77× faster |
| arange | 3 elements | 365.4 | 131.7 | 2.77× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,137.0 | 409.5 | 2.78× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,120.5 | 403.5 | 2.78× faster |
| Output reuse: negative | 8 × 3, float64 | 408.2 | 146.9 | 2.78× faster |
| integer true divide | 3 elements, int64 | 845.6 | 304.3 | 2.78× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 670.0 | 241.0 | 2.78× faster |
| vstack | 1,024 elements | 2,534.0 | 910.8 | 2.78× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,477.0 | 1,249.0 | 2.78× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,543.5 | 2,345.0 | 2.79× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,252.5 | 1,164.0 | 2.79× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,184.5 | 1,139.0 | 2.80× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,495.4 | 534.3 | 2.80× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,393.0 | 1,211.5 | 2.80× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,685.0 | 1,315.5 | 2.80× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,308.0 | 466.5 | 2.80× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,498.7 | 534.4 | 2.80× faster |
| ix  | 1,024 elements | 1,858.8 | 662.8 | 2.80× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 416.2 | 148.4 | 2.80× faster |
| Output reuse: isneginf | 512 × 3, float64 | 2,097.6 | 747.1 | 2.81× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,343.0 | 478.0 | 2.81× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 732.0 | 260.5 | 2.81× faster |
| fliplr | 1,024 elements | 371.8 | 132.3 | 2.81× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,522.0 | 1,252.5 | 2.81× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,297.5 | 1,528.0 | 2.81× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,409.5 | 1,211.0 | 2.82× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,366.5 | 2,256.5 | 2.82× faster |
| negative | 3 elements | 344.3 | 122.0 | 2.82× faster |
| array equiv | 1,024 elements | 1,921.6 | 680.0 | 2.83× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,950.5 | 690.0 | 2.83× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,467.8 | 518.6 | 2.83× faster |
| Arguments: reshape copy | 8 × 3, float64 | 1,064.5 | 375.8 | 2.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 1,404.5 | 494.5 | 2.84× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 19,202.5 | 6,755.5 | 2.84× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,419.5 | 1,551.0 | 2.85× faster |
| 3D vector absolute value | pre-existing rows | 346.0 | 121.4 | 2.85× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,404.0 | 492.5 | 2.85× faster |
| Output reuse: arccos | 512 × 3, float64 | 9,570.9 | 3,356.7 | 2.85× faster |
| flip | 1,024 elements | 453.8 | 159.0 | 2.85× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,253.0 | 439.0 | 2.85× faster |
| absolute | 3 elements | 346.5 | 121.1 | 2.86× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 4,427.5 | 1,547.0 | 2.86× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,424.0 | 1,545.0 | 2.86× faster |
| 2D vector absolute value | pre-existing rows | 346.2 | 120.9 | 2.86× faster |
| integer operator.invert | 3 elements, int64 | 366.9 | 128.1 | 2.86× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,289.0 | 450.0 | 2.86× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,403.0 | 1,537.0 | 2.86× faster |
| around.decimals | 3 elements | 2,486.3 | 867.8 | 2.87× faster |
| Arguments: take wrap | 512 × 3, float64 | 3,133.1 | 1,093.4 | 2.87× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,363.0 | 1,521.0 | 2.87× faster |
| abs | 3 elements | 346.9 | 120.9 | 2.87× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 4,389.0 | 1,529.0 | 2.87× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 704.0 | 245.0 | 2.87× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 4,415.5 | 1,536.5 | 2.87× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 23,218.5 | 8,079.5 | 2.87× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,240.0 | 431.0 | 2.88× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 1,136.0 | 394.5 | 2.88× faster |
| in-place left shift | 1,024 elements | 1,187.5 | 412.0 | 2.88× faster |
| flip | 3 elements | 459.0 | 159.1 | 2.88× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,093.0 | 1,072.0 | 2.89× faster |
| integer positive | 1,024 elements, int64 | 589.0 | 204.1 | 2.89× faster |
| stack | 1,024 elements | 2,584.1 | 895.3 | 2.89× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,565.0 | 1,581.5 | 2.89× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,420.0 | 491.0 | 2.89× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,258.5 | 435.0 | 2.89× faster |
| arange | 1,024 elements | 689.9 | 238.3 | 2.90× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,259.5 | 435.0 | 2.90× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,388.0 | 2,205.0 | 2.90× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,309.5 | 452.0 | 2.90× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,596.5 | 1,586.5 | 2.90× faster |
| reshape | 3 elements | 749.0 | 258.5 | 2.90× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,266.5 | 437.0 | 2.90× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,462.0 | 1,539.5 | 2.90× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 5,203.4 | 1,794.5 | 2.90× faster |
| column stack | 3 elements | 1,719.7 | 593.0 | 2.90× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 4,457.0 | 1,536.0 | 2.90× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,414.5 | 486.5 | 2.91× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 581.4 | 199.8 | 2.91× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 4,029.0 | 1,384.5 | 2.91× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 4,530.0 | 1,555.5 | 2.91× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,582.0 | 1,573.0 | 2.91× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,328.5 | 456.0 | 2.91× faster |
| Arguments: take wrap | 8 × 3, float64 | 976.9 | 335.1 | 2.92× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 23,419.5 | 8,032.0 | 2.92× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,473.0 | 1,191.0 | 2.92× faster |
| fliplr | 3 elements | 365.7 | 125.4 | 2.92× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 1,219.3 | 418.1 | 2.92× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 729.5 | 250.0 | 2.92× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,275.5 | 436.0 | 2.93× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,349.0 | 460.5 | 2.93× faster |
| round.decimals | 3 elements | 2,507.5 | 855.9 | 2.93× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,279.5 | 1,459.0 | 2.93× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 13,033.5 | 4,443.0 | 2.93× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,329.5 | 453.0 | 2.93× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 17,884.5 | 6,092.0 | 2.94× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,688.5 | 1,937.5 | 2.94× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,256.0 | 427.5 | 2.94× faster |
| operator.right shift | 1,024 elements | 811.9 | 276.3 | 2.94× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,291.5 | 439.5 | 2.94× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 4,018.0 | 1,367.0 | 2.94× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,259.5 | 428.5 | 2.94× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,675.0 | 1,929.5 | 2.94× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,932.0 | 1,334.0 | 2.95× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,295.5 | 439.0 | 2.95× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 4,601.0 | 1,555.5 | 2.96× faster |
| integer operator.positive | 3 elements, int64 | 372.6 | 125.9 | 2.96× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 17,864.0 | 6,036.0 | 2.96× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,401.0 | 1,486.5 | 2.96× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,567.0 | 1,542.0 | 2.96× faster |
| random.rand | 3 elements | 524.6 | 177.1 | 2.96× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,053.5 | 1,367.5 | 2.96× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 3,569.0 | 1,203.5 | 2.97× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 740.0 | 249.0 | 2.97× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,459.5 | 490.5 | 2.98× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,521.0 | 1,517.5 | 2.98× faster |
| Arguments: take clip | 8 × 3, float64 | 975.7 | 327.2 | 2.98× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 4,087.5 | 1,369.9 | 2.98× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,289.0 | 432.0 | 2.98× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,918.3 | 642.2 | 2.99× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,319.0 | 441.5 | 2.99× faster |
| ix  | 3 elements | 1,891.8 | 632.8 | 2.99× faster |
| linspace: dtype=float64 | 512 samples | 5,523.0 | 1,847.0 | 2.99× faster |
| Arguments: index range | 512 × 3, float64 | 26,878.6 | 8,987.2 | 2.99× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,747.0 | 1,252.0 | 2.99× faster |
| 3D vector unary plus | pre-existing rows | 378.3 | 126.3 | 3.00× faster |
| linspace: dtype=bool | 512 samples | 6,169.2 | 2,058.3 | 3.00× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 2,145.1 | 714.6 | 3.00× faster |
| argmin | 1,024 elements | 1,156.2 | 384.7 | 3.01× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 3,732.5 | 1,241.5 | 3.01× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,685.5 | 1,558.0 | 3.01× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,343.0 | 446.0 | 3.01× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,271.0 | 1,085.0 | 3.01× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,305.5 | 433.0 | 3.02× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,307.0 | 1,428.5 | 3.02× faster |
| Output reuse: divmod | 512 × 3, float64 | 14,834.4 | 4,916.6 | 3.02× faster |
| broadcast arrays | 3 elements | 1,068.1 | 353.8 | 3.02× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,663.0 | 1,211.0 | 3.02× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 2,168.2 | 716.2 | 3.03× faster |
| ptp | 1,024 elements | 2,401.9 | 793.3 | 3.03× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 3,787.5 | 1,249.0 | 3.03× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 784.0 | 258.5 | 3.03× faster |
| 2D vector unary plus | pre-existing rows | 382.4 | 126.0 | 3.03× faster |
| Output reuse: sign | 512 × 3, float64 | 1,719.9 | 566.5 | 3.04× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,781.0 | 1,245.0 | 3.04× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 1,762.5 | 580.0 | 3.04× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,327.0 | 436.5 | 3.04× faster |
| expm1 | 1,024 elements | 7,485.2 | 2,459.3 | 3.04× faster |
| diag | 3 elements | 1,088.5 | 357.4 | 3.05× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,990.0 | 1,638.0 | 3.05× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 671.5 | 220.0 | 3.05× faster |
| integer operator.true divide | 3 elements, int64 | 853.4 | 279.3 | 3.06× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,483.0 | 1,466.5 | 3.06× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,359.0 | 444.0 | 3.06× faster |
| bool | scalar 1,024 | 255.9 | 83.6 | 3.06× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,465.0 | 478.5 | 3.06× faster |
| vstack | 3 elements | 1,864.2 | 608.8 | 3.06× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,867.5 | 1,263.0 | 3.06× faster |
| Array protocol: contains | 1,024 int64 elements | 1,746.0 | 569.8 | 3.06× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 705.0 | 230.0 | 3.07× faster |
| Output reuse: radians | 512 × 3, float64 | 2,411.4 | 786.0 | 3.07× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,332.0 | 434.0 | 3.07× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,791.5 | 1,235.0 | 3.07× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,373.0 | 447.0 | 3.07× faster |
| Output reuse: floor divide | 512 × 3, float64 | 13,647.6 | 4,441.9 | 3.07× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,280.0 | 416.6 | 3.07× faster |
| bool | scalar 3 | 255.6 | 83.1 | 3.08× faster |
| sign | 1,024 elements | 1,247.1 | 405.4 | 3.08× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,143.0 | 1,021.5 | 3.08× faster |
| operator.left shift | 1,024 elements | 734.4 | 238.6 | 3.08× faster |
| Arguments: clip bounds | 512 × 3, float64 | 2,519.7 | 817.4 | 3.08× faster |
| integer operator.absolute | 3 elements, int64 | 376.7 | 122.2 | 3.08× faster |
| operator.matmul | 1,024 elements | 917.5 | 297.2 | 3.09× faster |
| around.decimals | 1,024 elements | 3,784.7 | 1,224.9 | 3.09× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 21,562.5 | 6,965.5 | 3.10× faster |
| broadcast arrays | 1,024 elements | 1,094.5 | 353.5 | 3.10× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,341.5 | 433.0 | 3.10× faster |
| Arguments: diff order axis | 512 × 3, float64 | 9,342.3 | 3,010.8 | 3.10× faster |
| vecdot | 1,024 elements | 855.5 | 275.3 | 3.11× faster |
| isneginf | 1,024 elements | 1,776.3 | 571.6 | 3.11× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 699.5 | 225.0 | 3.11× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,382.0 | 444.5 | 3.11× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,457.5 | 1,433.0 | 3.11× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,352.0 | 434.5 | 3.11× faster |
| fmin.different | 3 elements | 408.6 | 131.3 | 3.11× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 3,664.5 | 1,177.0 | 3.11× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,143.0 | 367.0 | 3.11× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,865.4 | 598.4 | 3.12× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,353.0 | 434.0 | 3.12× faster |
| distance | 1,024 elements | 2,411.4 | 771.7 | 3.12× faster |
| Output reuse: fmin | 8 × 3, float64 | 669.2 | 213.9 | 3.13× faster |
| 2D vector negation | pre-existing rows | 362.1 | 115.7 | 3.13× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,355.5 | 433.0 | 3.13× faster |
| Output reuse: isposinf | 512 × 3, float64 | 2,620.2 | 836.7 | 3.13× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 676.3 | 215.9 | 3.13× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,738.5 | 1,511.5 | 3.13× faster |
| in-place floor divide | 3 elements | 935.5 | 298.0 | 3.14× faster |
| array equiv | 3 elements | 1,506.0 | 479.3 | 3.14× faster |
| Array method: prod | 3 elements | 656.1 | 208.6 | 3.15× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 21,523.0 | 6,837.5 | 3.15× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,980.0 | 1,262.5 | 3.15× faster |
| Output reuse: clip | 8 × 3, float64 | 1,864.1 | 589.5 | 3.16× faster |
| Output reuse: stack | 8 × 3, float64 | 2,180.3 | 689.3 | 3.16× faster |
| linspace: dtype=int64 | 512 samples | 6,956.5 | 2,198.8 | 3.16× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,119.0 | 1,616.5 | 3.17× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,518.5 | 479.5 | 3.17× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,846.5 | 1,528.0 | 3.17× faster |
| rad2deg | 1,024 elements | 1,730.0 | 545.4 | 3.17× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,935.0 | 1,240.5 | 3.17× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 11,224.0 | 3,535.5 | 3.17× faster |
| round.decimals | 1,024 elements | 3,923.1 | 1,235.4 | 3.18× faster |
| flatnonzero | 3 elements | 1,008.5 | 317.4 | 3.18× faster |
| deg2rad | 1,024 elements | 1,726.4 | 543.1 | 3.18× faster |
| radians | 1,024 elements | 1,727.9 | 542.9 | 3.18× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,339.5 | 420.5 | 3.19× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 1,150.0 | 361.0 | 3.19× faster |
| Output reuse: fmax | 8 × 3, float64 | 670.7 | 210.3 | 3.19× faster |
| Arguments: searchsorted right | 512 elements | 952.2 | 298.1 | 3.19× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 18,306.0 | 5,730.5 | 3.19× faster |
| degrees | 1,024 elements | 1,743.5 | 545.7 | 3.19× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,336.5 | 417.5 | 3.20× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,365.5 | 426.0 | 3.21× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,043.0 | 1,570.5 | 3.21× faster |
| sort | 3 elements, non-monotonic | 915.3 | 284.9 | 3.21× faster |
| nanmax | 1,024 elements, finite/NaN | 2,871.5 | 893.7 | 3.21× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,376.0 | 428.0 | 3.21× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 18,347.5 | 5,706.5 | 3.22× faster |
| cross | 1,024 × 3 | 22,980.5 | 7,144.0 | 3.22× faster |
| 3D vector negation | pre-existing rows | 373.2 | 116.0 | 3.22× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,984.0 | 1,236.5 | 3.22× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 6,247.5 | 1,939.0 | 3.22× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,340.5 | 415.5 | 3.23× faster |
| all | 1,024 elements | 2,028.7 | 627.9 | 3.23× faster |
| diag | 32 elements | 1,439.2 | 445.2 | 3.23× faster |
| Array protocol: reversed | 1,024 int64 elements | 26,391.6 | 8,160.5 | 3.23× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 2,836.9 | 876.9 | 3.24× faster |
| Arguments: unique equal nan | 512 elements | 10,780.7 | 3,330.3 | 3.24× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,398.5 | 432.0 | 3.24× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 677.4 | 209.2 | 3.24× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 12,211.5 | 3,766.5 | 3.24× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,234.0 | 380.5 | 3.24× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 1,033.0 | 318.5 | 3.24× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 381.2 | 117.5 | 3.24× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 2,852.5 | 878.4 | 3.25× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 3,608.0 | 1,109.5 | 3.25× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 11,972.5 | 3,677.0 | 3.26× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 3,846.5 | 1,181.0 | 3.26× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 11,215.0 | 3,443.0 | 3.26× faster |
| array equal | 3 elements | 1,262.0 | 387.1 | 3.26× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 7,269.0 | 2,225.0 | 3.27× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,071.0 | 1,245.5 | 3.27× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,008.5 | 1,226.0 | 3.27× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,799.0 | 1,466.5 | 3.27× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,045.0 | 1,236.0 | 3.27× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,818.0 | 1,164.0 | 3.28× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,617.0 | 1,404.5 | 3.29× faster |
| integer operator.positive | 1,024 elements, int64 | 621.7 | 189.1 | 3.29× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 6,052.5 | 1,840.5 | 3.29× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 1,080.3 | 327.7 | 3.30× faster |
| Arguments: clip aliases | 512 × 3, float64 | 3,074.0 | 932.3 | 3.30× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,224.0 | 370.0 | 3.31× faster |
| nanmin | 1,024 elements, finite/NaN | 2,860.3 | 864.6 | 3.31× faster |
| log10 | 1,024 elements | 9,391.0 | 2,836.9 | 3.31× faster |
| Output reuse: argmin | 8 × 3, float64 | 891.1 | 268.0 | 3.33× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,494.5 | 1,351.0 | 3.33× faster |
| sum method: out | 8 × 4 × 3, float64 | 1,811.0 | 544.1 | 3.33× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 3,911.5 | 1,175.0 | 3.33× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,824.5 | 1,146.5 | 3.34× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 11,447.0 | 3,430.5 | 3.34× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,416.5 | 424.5 | 3.34× faster |
| moveaxis | 1 × 3 | 2,159.3 | 647.1 | 3.34× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,903.5 | 570.4 | 3.34× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,612.5 | 1,382.0 | 3.34× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,421.0 | 425.5 | 3.34× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 786.5 | 235.5 | 3.34× faster |
| Array method: prod | 1,024 elements | 1,704.9 | 510.2 | 3.34× faster |
| variable-count repeat | 512 elements, float64, reversed | 15,558.5 | 4,655.5 | 3.34× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 12,315.0 | 3,682.0 | 3.34× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 2,415.1 | 721.4 | 3.35× faster |
| Output reuse: logical not | 512 × 3, float64 | 1,500.7 | 447.3 | 3.36× faster |
| Output reuse: expm1 | 512 × 3, float64 | 11,579.9 | 3,450.2 | 3.36× faster |
| Array method: max | 3 elements | 548.8 | 163.5 | 3.36× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 12,418.0 | 3,697.0 | 3.36× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 1,120.7 | 332.6 | 3.37× faster |
| moveaxis | 16 × 64 | 2,179.2 | 646.4 | 3.37× faster |
| Output reuse: degrees | 512 × 3, float64 | 2,408.1 | 713.8 | 3.37× faster |
| Output reuse: log10 | 512 × 3, float64 | 13,640.0 | 4,041.4 | 3.38× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 11,317.5 | 3,353.0 | 3.38× faster |
| Array method: min | 3 elements | 545.5 | 161.6 | 3.38× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 1,046.0 | 309.0 | 3.39× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 18,502.5 | 5,465.5 | 3.39× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,368.0 | 404.0 | 3.39× faster |
| variable-count repeat | 512 elements, float64, contiguous | 14,826.5 | 4,378.0 | 3.39× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,053.5 | 1,196.0 | 3.39× faster |
| Arguments: index range | 8 × 3, float64 | 2,099.1 | 618.4 | 3.39× faster |
| in-place power | 3 elements | 468.5 | 138.0 | 3.39× faster |
| Output reuse: copysign | 8 × 3, float64 | 646.7 | 190.1 | 3.40× faster |
| cumsum | 1,024 elements | 3,988.3 | 1,172.3 | 3.40× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,090.5 | 1,202.0 | 3.40× faster |
| Output reuse: argmax | 8 × 3, float64 | 902.2 | 265.1 | 3.40× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,935.0 | 1,448.5 | 3.41× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,290.0 | 1,259.0 | 3.41× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 11,147.0 | 3,265.0 | 3.41× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,473.0 | 1,308.5 | 3.42× faster |
| vector norm: ord=0, axis=0 | 512 elements | 3,122.7 | 911.3 | 3.43× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 2,145.0 | 624.5 | 3.43× faster |
| take | 3 elements | 878.4 | 255.7 | 3.44× faster |
| Output reuse: ptp | 8 × 3, float64 | 3,253.0 | 946.3 | 3.44× faster |
| Output reuse: maximum | 512 × 3, float64 | 1,405.1 | 408.4 | 3.44× faster |
| diff | 3 elements | 1,791.3 | 520.2 | 3.44× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 13,152.0 | 3,818.0 | 3.44× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,550.5 | 1,320.0 | 3.45× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,506.0 | 1,307.0 | 3.45× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 729.2 | 211.1 | 3.45× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,878.0 | 1,411.0 | 3.46× faster |
| eye | 2 × 2 | 1,154.4 | 333.8 | 3.46× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,539.5 | 445.0 | 3.46× faster |
| sin out | 512 elements | 4,030.5 | 1,163.3 | 3.46× faster |
| full | 1,024 elements | 1,053.0 | 303.1 | 3.47× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 6,143.0 | 1,766.0 | 3.48× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 6,131.5 | 1,761.5 | 3.48× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,831.0 | 1,387.5 | 3.48× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 3,626.9 | 1,040.6 | 3.49× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 11,131.5 | 3,192.5 | 3.49× faster |
| trace | 32 × 32 | 1,076.3 | 308.6 | 3.49× faster |
| Output reuse: fmax | 512 × 3, float64 | 1,395.3 | 399.7 | 3.49× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 3,408.0 | 975.5 | 3.49× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,224.0 | 1,209.0 | 3.49× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 11,617.0 | 3,322.0 | 3.50× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 10,691.0 | 3,056.5 | 3.50× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 19,794.0 | 5,653.5 | 3.50× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,739.0 | 1,353.0 | 3.50× faster |
| Array method: sum | 1,024 elements | 796.1 | 227.2 | 3.50× faster |
| linspace: retstep=True | 512 samples | 5,277.5 | 1,505.7 | 3.51× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,370.0 | 390.5 | 3.51× faster |
| isposinf | 1,024 elements | 2,246.0 | 639.5 | 3.51× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 21,056.5 | 5,993.5 | 3.51× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,370.5 | 390.0 | 3.51× faster |
| Output reuse: round | 512 × 3, float64 | 1,384.2 | 393.1 | 3.52× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,258.0 | 356.5 | 3.53× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 13,153.0 | 3,726.0 | 3.53× faster |
| sin | 1,024 elements | 6,789.6 | 1,922.0 | 3.53× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 11,598.0 | 3,282.5 | 3.53× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 11,954.0 | 3,381.0 | 3.54× faster |
| stack | 3 elements | 1,745.5 | 493.1 | 3.54× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,558.5 | 1,284.5 | 3.55× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 21,552.0 | 6,056.0 | 3.56× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,826.5 | 1,355.5 | 3.56× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,583.0 | 1,005.5 | 3.56× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,657.5 | 1,307.0 | 3.56× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 3,654.9 | 1,023.5 | 3.57× faster |
| variable-count repeat | 512 elements, int64, contiguous | 14,998.5 | 4,199.5 | 3.57× faster |
| int64 | scalar 3 | 290.5 | 81.3 | 3.57× faster |
| Output reuse: minimum | 8 × 3, float64 | 663.5 | 185.6 | 3.57× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 19,930.0 | 5,573.5 | 3.58× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 3,625.9 | 1,013.9 | 3.58× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 2,173.8 | 607.6 | 3.58× faster |
| variable-count repeat | 512 elements, int64, reversed | 15,774.0 | 4,408.5 | 3.58× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 13,039.5 | 3,641.0 | 3.58× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 27,718.0 | 7,735.5 | 3.58× faster |
| intp | scalar 1,024 | 290.6 | 81.0 | 3.59× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 19,097.5 | 5,322.0 | 3.59× faster |
| logical or | 1,024 elements | 1,608.8 | 448.3 | 3.59× faster |
| Output reuse: maximum | 8 × 3, float64 | 668.9 | 186.0 | 3.60× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,438.5 | 400.0 | 3.60× faster |
| intp | scalar 3 | 290.7 | 80.8 | 3.60× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 10,963.0 | 3,045.5 | 3.60× faster |
| Output reuse: fmin | 512 × 3, float64 | 1,446.9 | 401.5 | 3.60× faster |
| full like | 1,024 elements | 1,242.2 | 344.6 | 3.60× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 21,980.5 | 6,092.0 | 3.61× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,617.5 | 1,002.5 | 3.61× faster |
| Output reuse: cos | 512 × 3, float64 | 10,671.8 | 2,953.7 | 3.61× faster |
| int64 | scalar 1,024 | 290.5 | 80.4 | 3.61× faster |
| Output reuse: copysign | 512 × 3, float64 | 1,906.4 | 527.5 | 3.61× faster |
| eye | 32 × 32 | 1,541.8 | 426.6 | 3.61× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,237.0 | 342.0 | 3.62× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,872.5 | 1,346.5 | 3.62× faster |
| Array protocol: iter | 1,024 int64 elements | 29,098.4 | 8,035.0 | 3.62× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 2,542.5 | 702.0 | 3.62× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,848.0 | 1,338.5 | 3.62× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,624.5 | 1,274.0 | 3.63× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 13,278.0 | 3,657.0 | 3.63× faster |
| Output reuse: sin | 512 × 3, float64 | 10,378.2 | 2,851.6 | 3.64× faster |
| linspace: endpoint=False | 512 samples | 4,613.4 | 1,267.5 | 3.64× faster |
| trace | 1 × 3 | 1,053.5 | 289.0 | 3.65× faster |
| Output reuse: minimum | 512 × 3, float64 | 1,399.4 | 383.6 | 3.65× faster |
| Output reuse: positive | 512 × 3, float64 | 1,007.5 | 276.0 | 3.65× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 3,274.5 | 896.3 | 3.65× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,643.5 | 1,270.0 | 3.66× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 11,639.5 | 3,180.5 | 3.66× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 1,188.6 | 324.3 | 3.67× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 11,182.0 | 3,049.5 | 3.67× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 1,182.2 | 322.2 | 3.67× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,947.5 | 1,075.0 | 3.67× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 7,156.5 | 1,947.0 | 3.68× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,627.5 | 1,258.0 | 3.68× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,653.5 | 1,536.0 | 3.68× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 5,005.0 | 1,359.0 | 3.68× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,642.5 | 1,260.5 | 3.68× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,669.0 | 1,534.5 | 3.69× faster |
| ravel multi index | 3 elements | 980.2 | 265.2 | 3.70× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 1,846.5 | 499.5 | 3.70× faster |
| hstack | 1,024 elements | 1,950.0 | 526.7 | 3.70× faster |
| Arguments: fromiter count | 512 Python integers | 10,266.8 | 2,772.5 | 3.70× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,967.0 | 1,339.0 | 3.71× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,739.0 | 1,546.0 | 3.71× faster |
| rollaxis | 16 × 64 | 646.2 | 174.0 | 3.71× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,596.0 | 1,237.5 | 3.71× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 3,667.3 | 986.3 | 3.72× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 807.7 | 216.9 | 3.72× faster |
| Arguments: index memoryview | 512 × 3, float64 | 7,414.8 | 1,988.6 | 3.73× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 10,927.5 | 2,929.5 | 3.73× faster |
| cos | 1,024 elements | 7,574.1 | 2,029.2 | 3.73× faster |
| linalg.norm | 1,024 elements | 1,193.9 | 319.3 | 3.74× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,693.5 | 1,521.5 | 3.74× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,231.5 | 1,665.0 | 3.74× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,567.5 | 1,218.5 | 3.75× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 19,642.5 | 5,237.5 | 3.75× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 5,119.5 | 1,365.0 | 3.75× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,199.0 | 586.0 | 3.75× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,644.5 | 1,236.5 | 3.76× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 21,762.5 | 5,793.5 | 3.76× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,639.0 | 1,234.5 | 3.76× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 1,942.2 | 516.2 | 3.76× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,206.0 | 1,648.5 | 3.76× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 12,538.5 | 3,322.5 | 3.77× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,521.5 | 1,461.0 | 3.78× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 6,975.5 | 1,845.5 | 3.78× faster |
| Arguments: index tuple | 8 × 3, float64 | 1,598.1 | 421.9 | 3.79× faster |
| 2D vector addition | indexed row, tuple as right operand | 850.8 | 224.4 | 3.79× faster |
| rollaxis | 1 × 3 | 664.0 | 175.1 | 3.79× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,696.5 | 1,237.5 | 3.80× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,740.0 | 1,246.0 | 3.80× faster |
| Arguments: index tuple | 512 × 3, float64 | 1,607.3 | 422.3 | 3.81× faster |
| bincount | 1,024 elements | 1,276.5 | 335.3 | 3.81× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,877.0 | 1,278.5 | 3.81× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,770.5 | 1,511.0 | 3.82× faster |
| Array method: any | 3 elements | 1,235.5 | 321.9 | 3.84× faster |
| Output reuse: equal | 8 × 3, float64 | 647.0 | 168.3 | 3.84× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,667.5 | 1,214.0 | 3.84× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,642.0 | 1,467.0 | 3.85× faster |
| Output reuse: tan | 512 × 3, float64 | 11,127.3 | 2,886.6 | 3.85× faster |
| Output reuse: not equal | 8 × 3, float64 | 649.4 | 168.4 | 3.86× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,906.0 | 1,010.5 | 3.87× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,565.5 | 405.0 | 3.87× faster |
| 2D vector addition | indexed row, tuple as left operand | 849.3 | 219.7 | 3.87× faster |
| in-place bitwise or | 1,024 elements | 1,123.5 | 290.5 | 3.87× faster |
| Output reuse: less | 8 × 3, float64 | 649.8 | 167.9 | 3.87× faster |
| Arguments: searchsorted right | 8 elements | 918.5 | 237.3 | 3.87× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 849.7 | 219.1 | 3.88× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 1,492.0 | 384.5 | 3.88× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 12,541.5 | 3,230.0 | 3.88× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 12,597.0 | 3,242.0 | 3.89× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 831.4 | 213.9 | 3.89× faster |
| Output reuse: greater | 8 × 3, float64 | 650.5 | 167.3 | 3.89× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,919.0 | 1,521.0 | 3.89× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 10,857.0 | 2,786.5 | 3.90× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,577.0 | 1,430.0 | 3.90× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 5,004.0 | 1,283.0 | 3.90× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 851.6 | 218.3 | 3.90× faster |
| fromiter | 1,024 elements | 19,980.8 | 5,114.1 | 3.91× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 851.6 | 217.9 | 3.91× faster |
| Output reuse: less equal | 8 × 3, float64 | 653.7 | 167.2 | 3.91× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 12,945.5 | 3,311.0 | 3.91× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 5,514.5 | 1,407.0 | 3.92× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 825.7 | 210.6 | 3.92× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 860.9 | 219.4 | 3.92× faster |
| Output reuse: greater equal | 8 × 3, float64 | 648.3 | 164.8 | 3.93× faster |
| fabs | 1,024 elements | 1,792.5 | 455.4 | 3.94× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,860.5 | 1,488.5 | 3.94× faster |
| 3D vector addition | indexed row, tuple as left operand | 874.2 | 221.6 | 3.94× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,268.5 | 574.5 | 3.95× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 10,693.5 | 2,698.5 | 3.96× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 877.8 | 220.6 | 3.98× faster |
| 3D vector addition | indexed row, tuple as right operand | 898.1 | 225.5 | 3.98× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 5,599.0 | 1,402.5 | 3.99× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,267.0 | 565.0 | 4.01× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 3,229.0 | 804.5 | 4.01× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 2,282.5 | 566.0 | 4.03× faster |
| broadcast shapes | 3 elements | 1,113.9 | 275.9 | 4.04× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 3,955.5 | 979.5 | 4.04× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 1,140.3 | 282.3 | 4.04× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,243.5 | 1,050.0 | 4.04× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,203.0 | 545.0 | 4.04× faster |
| Output reuse: argmin | 512 × 3, float64 | 4,020.9 | 994.7 | 4.04× faster |
| outer | 1,024 elements | 12,597.8 | 3,109.3 | 4.05× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 891.4 | 219.7 | 4.06× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,481.5 | 610.0 | 4.07× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,932.0 | 1,212.0 | 4.07× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,419.0 | 594.0 | 4.07× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,224.0 | 1,036.5 | 4.08× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 878.9 | 215.5 | 4.08× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,429.0 | 350.0 | 4.08× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 897.5 | 219.4 | 4.09× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 19,949.0 | 4,873.0 | 4.09× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,484.0 | 606.5 | 4.10× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 5,103.5 | 1,246.0 | 4.10× faster |
| Array protocol: iter | 3 int64 elements | 572.5 | 139.7 | 4.10× faster |
| amin | 1,024 elements | 1,486.2 | 362.3 | 4.10× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,711.5 | 1,392.0 | 4.10× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 2,844.6 | 692.5 | 4.11× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,073.0 | 1,234.0 | 4.11× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,596.5 | 631.5 | 4.11× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 4,208.5 | 1,023.5 | 4.11× faster |
| positive | 1,024 elements | 828.3 | 201.4 | 4.11× faster |
| Arguments: ones like shape | 8 × 3, float64 | 1,163.9 | 282.9 | 4.11× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,407.0 | 584.5 | 4.12× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 5,184.0 | 1,257.0 | 4.12× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,470.5 | 599.0 | 4.12× faster |
| unique: return index | 512 elements | 14,415.5 | 3,493.3 | 4.13× faster |
| Arguments: full like shape | 8 × 3, float64 | 1,172.4 | 283.9 | 4.13× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,498.0 | 362.5 | 4.13× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,352.0 | 568.0 | 4.14× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 22,157.5 | 5,349.5 | 4.14× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 21,448.0 | 5,176.0 | 4.14× faster |
| tan | 1,024 elements | 8,125.4 | 1,958.5 | 4.15× faster |
| in-place bitwise xor | 1,024 elements | 1,128.5 | 272.0 | 4.15× faster |
| expand dims | 1,024 elements | 1,359.3 | 327.5 | 4.15× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 22,069.0 | 5,316.5 | 4.15× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,174.5 | 1,246.5 | 4.15× faster |
| clip | 1,024 elements | 2,320.1 | 558.6 | 4.15× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,296.0 | 552.5 | 4.16× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,161.0 | 1,001.0 | 4.16× faster |
| broadcast shapes | 1,024 elements | 1,144.2 | 275.1 | 4.16× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,366.5 | 1,049.5 | 4.16× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 21,318.5 | 5,115.0 | 4.17× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 5,200.0 | 1,247.0 | 4.17× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,317.0 | 555.0 | 4.17× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,359.5 | 564.0 | 4.18× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,433.5 | 581.5 | 4.18× faster |
| amax | 1,024 elements | 1,462.0 | 349.0 | 4.19× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,511.5 | 599.0 | 4.19× faster |
| linalg.det | 32 × 32 | 9,655.9 | 2,302.8 | 4.19× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 888.7 | 211.9 | 4.19× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,469.0 | 588.5 | 4.20× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,620.5 | 624.5 | 4.20× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,398.5 | 571.5 | 4.20× faster |
| expand dims | 3 elements | 1,381.2 | 329.0 | 4.20× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,647.5 | 630.0 | 4.20× faster |
| Output reuse: logical xor | 512 × 3, float64 | 2,049.8 | 487.7 | 4.20× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,370.5 | 326.0 | 4.20× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,224.0 | 1,242.0 | 4.21× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 20,984.5 | 4,984.0 | 4.21× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 21,927.0 | 5,191.5 | 4.22× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 5,155.5 | 1,220.5 | 4.22× faster |
| Output reuse: cumprod | 512 × 3, float64 | 8,724.8 | 2,063.6 | 4.23× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,387.0 | 564.5 | 4.23× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 5,288.5 | 1,250.5 | 4.23× faster |
| determinant | 32 × 32 | 9,659.0 | 2,283.8 | 4.23× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,381.5 | 563.0 | 4.23× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,228.0 | 526.0 | 4.24× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,216.5 | 1,231.0 | 4.24× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,394.5 | 564.5 | 4.24× faster |
| ones | 1,024 elements | 1,103.4 | 260.0 | 4.24× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,371.0 | 557.5 | 4.25× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,561.0 | 602.0 | 4.25× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 2,367.5 | 556.0 | 4.26× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,439.5 | 338.0 | 4.26× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 27,116.0 | 6,364.0 | 4.26× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,419.0 | 333.0 | 4.26× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,521.0 | 588.5 | 4.28× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,438.5 | 335.5 | 4.29× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,376.5 | 321.0 | 4.29× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 21,193.5 | 4,942.0 | 4.29× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 27,504.5 | 6,412.5 | 4.29× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,438.0 | 335.0 | 4.29× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,484.0 | 577.0 | 4.31× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 5,093.5 | 1,183.0 | 4.31× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 5,261.5 | 1,222.0 | 4.31× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,368.5 | 550.0 | 4.31× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 2,749.6 | 636.4 | 4.32× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,151.5 | 266.5 | 4.32× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 22,223.0 | 5,143.0 | 4.32× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,292.0 | 530.0 | 4.32× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,483.5 | 343.0 | 4.33× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 5,442.8 | 1,254.9 | 4.34× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,557.0 | 589.5 | 4.34× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,276.0 | 524.5 | 4.34× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,643.5 | 1,070.0 | 4.34× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,372.5 | 545.5 | 4.35× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,199.0 | 505.5 | 4.35× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,715.7 | 394.1 | 4.35× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 4,977.5 | 1,142.5 | 4.36× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,222.0 | 1,198.5 | 4.36× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,457.0 | 334.0 | 4.36× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,462.5 | 335.0 | 4.37× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,415.0 | 552.5 | 4.37× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,182.0 | 499.0 | 4.37× faster |
| Output reuse: sum | 512 × 3, float64 | 8,984.7 | 2,053.7 | 4.37× faster |
| full like | 3 elements | 940.6 | 214.8 | 4.38× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 5,091.5 | 1,162.0 | 4.38× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,529.5 | 577.0 | 4.38× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 9,538.7 | 2,175.1 | 4.39× faster |
| Output reuse: cumsum | 512 × 3, float64 | 8,547.2 | 1,946.3 | 4.39× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 2,798.4 | 636.8 | 4.39× faster |
| Output reuse: std | 512 × 3, float64 | 29,352.0 | 6,672.1 | 4.40× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 6,739.0 | 1,531.0 | 4.40× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 5,253.0 | 1,192.5 | 4.41× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,565.5 | 582.0 | 4.41× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,610.0 | 591.5 | 4.41× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 3,448.9 | 781.5 | 4.41× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 9,650.6 | 2,186.2 | 4.41× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,541.5 | 349.0 | 4.42× faster |
| broadcast to | 1,024 elements | 2,176.3 | 492.7 | 4.42× faster |
| repeat | 3 elements | 866.4 | 196.1 | 4.42× faster |
| where | 3 elements | 816.2 | 184.7 | 4.42× faster |
| interp | 1,024 elements | 7,296.6 | 1,650.0 | 4.42× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,470.5 | 332.5 | 4.42× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 2,505.5 | 566.5 | 4.42× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,759.0 | 849.5 | 4.42× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 5,317.0 | 1,201.0 | 4.43× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,311.5 | 522.0 | 4.43× faster |
| nonzero | 1,024 elements | 2,949.2 | 665.6 | 4.43× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 5,263.0 | 1,187.0 | 4.43× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,278.0 | 513.5 | 4.44× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 5,087.5 | 1,146.5 | 4.44× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 5,428.0 | 1,223.0 | 4.44× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,650.0 | 597.0 | 4.44× faster |
| Output reuse: right shift | 8 × 3, int64 | 745.8 | 168.0 | 4.44× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 4,571.0 | 1,028.5 | 4.44× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,484.0 | 558.5 | 4.45× faster |
| full | 3 elements | 753.2 | 169.3 | 4.45× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 3,389.0 | 761.7 | 4.45× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,081.5 | 916.5 | 4.45× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,897.0 | 875.0 | 4.45× faster |
| broadcast to | 3 elements | 2,152.2 | 483.1 | 4.45× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 751.6 | 168.7 | 4.46× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,751.0 | 393.0 | 4.46× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 2,465.5 | 553.2 | 4.46× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,584.5 | 579.0 | 4.46× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,708.5 | 1,054.5 | 4.47× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 5,261.5 | 1,177.5 | 4.47× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,438.5 | 544.0 | 4.48× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 6,128.5 | 1,366.5 | 4.48× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,386.5 | 309.0 | 4.49× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,594.0 | 578.0 | 4.49× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,295.5 | 510.5 | 4.50× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 5,110.0 | 1,135.5 | 4.50× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 5,139.5 | 1,142.0 | 4.50× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 4,294.5 | 952.0 | 4.51× faster |
| identity | 2 × 2 | 1,601.8 | 354.7 | 4.52× faster |
| Output reuse: remainder | 512 × 3, float64 | 12,125.8 | 2,684.4 | 4.52× faster |
| Array protocol: repr | 1,024 int64 elements | 29,944.5 | 6,626.8 | 4.52× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,456.5 | 543.5 | 4.52× faster |
| meshgrid | two 32-element vectors | 12,390.2 | 2,740.3 | 4.52× faster |
| Arguments: diff order axis | 8 × 3, float64 | 3,837.4 | 848.5 | 4.52× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,878.9 | 415.0 | 4.53× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 5,159.0 | 1,139.0 | 4.53× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,494.5 | 550.5 | 4.53× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 750.2 | 165.4 | 4.54× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 5,073.5 | 1,118.5 | 4.54× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,473.5 | 545.0 | 4.54× faster |
| integer pow | 1,024 elements, int64 | 2,402.4 | 528.7 | 4.54× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 754.8 | 166.1 | 4.54× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,779.0 | 831.5 | 4.54× faster |
| identity | 32 × 32 | 2,062.6 | 453.6 | 4.55× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 910.0 | 200.0 | 4.55× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 13,080.1 | 2,873.3 | 4.55× faster |
| Output reuse: var | 512 × 3, float64 | 28,247.9 | 6,204.6 | 4.55× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,273.5 | 498.5 | 4.56× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,612.0 | 572.0 | 4.57× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,437.0 | 533.5 | 4.57× faster |
| matmul | 3 elements | 758.4 | 166.0 | 4.57× faster |
| Output reuse: stack | 512 × 3, float64 | 6,937.8 | 1,517.3 | 4.57× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 1,166.0 | 255.0 | 4.57× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,477.5 | 323.0 | 4.57× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,128.5 | 246.5 | 4.58× faster |
| integer power | 1,024 elements, int64 | 2,400.7 | 524.2 | 4.58× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,412.0 | 307.5 | 4.59× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,546.5 | 554.5 | 4.59× faster |
| in-place bitwise and | 1,024 elements | 1,217.0 | 265.0 | 4.59× faster |
| Output reuse: left shift | 8 × 3, int64 | 763.5 | 165.8 | 4.60× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,382.5 | 517.0 | 4.61× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,512.5 | 545.0 | 4.61× faster |
| 2D vector addition | existing row, tuple as right operand | 689.3 | 149.4 | 4.61× faster |
| count nonzero | 1,024 elements | 784.1 | 169.9 | 4.62× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,339.0 | 290.0 | 4.62× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,325.0 | 286.5 | 4.62× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 1,172.5 | 253.5 | 4.63× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,418.0 | 522.5 | 4.63× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,517.5 | 544.0 | 4.63× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,920.6 | 414.5 | 4.63× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,391.0 | 516.0 | 4.63× faster |
| Arguments: std correction | 512 × 3, float64 | 29,154.6 | 6,291.2 | 4.63× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,349.0 | 506.5 | 4.64× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,490.5 | 537.0 | 4.64× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,824.5 | 824.5 | 4.64× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,425.0 | 522.5 | 4.64× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,354.5 | 507.0 | 4.64× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,551.5 | 549.0 | 4.65× faster |
| Arguments: std dtype | 512 × 3, float64 | 29,783.6 | 6,408.4 | 4.65× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 6,782.5 | 1,458.5 | 4.65× faster |
| Arguments: std ddof | 512 × 3, float64 | 29,494.5 | 6,341.0 | 4.65× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,165.0 | 250.0 | 4.66× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 6,778.0 | 1,454.5 | 4.66× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 673.1 | 144.4 | 4.66× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 4,218.0 | 904.5 | 4.66× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,288.5 | 489.5 | 4.68× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,536.0 | 542.0 | 4.68× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,682.0 | 1,000.5 | 4.68× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 866.5 | 185.0 | 4.68× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,517.0 | 535.5 | 4.70× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,060.0 | 1,075.5 | 4.70× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 809.5 | 172.0 | 4.71× faster |
| integer operator.power | 1,024 elements, int64 | 2,441.3 | 518.4 | 4.71× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 1,185.0 | 251.5 | 4.71× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,149.0 | 880.5 | 4.71× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,630.0 | 558.0 | 4.71× faster |
| flatnonzero | 1,024 elements | 3,562.4 | 755.8 | 4.71× faster |
| 2D vector addition | existing row, tuple as left operand | 691.1 | 146.6 | 4.71× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,717.5 | 1,211.5 | 4.72× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 2,532.0 | 536.5 | 4.72× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 9,930.4 | 2,103.7 | 4.72× faster |
| Arguments: var ddof | 512 × 3, float64 | 28,434.0 | 6,018.8 | 4.72× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 874.5 | 185.0 | 4.73× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 3,453.1 | 730.4 | 4.73× faster |
| Arguments: var correction | 512 × 3, float64 | 28,385.9 | 6,001.7 | 4.73× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,406.0 | 508.5 | 4.73× faster |
| round | 1,024 elements | 1,299.6 | 274.1 | 4.74× faster |
| 2D vector subtraction | existing row, tuple as left operand | 689.9 | 145.5 | 4.74× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,148.5 | 242.0 | 4.75× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,585.0 | 544.5 | 4.75× faster |
| around | 1,024 elements | 1,517.3 | 319.4 | 4.75× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,579.0 | 542.5 | 4.75× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 5,771.5 | 1,213.5 | 4.76× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,528.5 | 531.5 | 4.76× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 5,254.0 | 1,104.0 | 4.76× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 960.0 | 201.5 | 4.76× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 684.8 | 143.7 | 4.77× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,421.0 | 298.0 | 4.77× faster |
| Arguments: array split axis | 8 × 3, float64 | 5,122.7 | 1,073.3 | 4.77× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,705.0 | 566.5 | 4.77× faster |
| Arguments: array split axis | 512 × 3, float64 | 5,133.4 | 1,074.3 | 4.78× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,568.5 | 536.5 | 4.79× faster |
| 3D vector addition | existing row, tuple as right operand | 723.9 | 151.2 | 4.79× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,549.0 | 532.0 | 4.79× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 1,155.0 | 241.0 | 4.79× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 696.1 | 145.0 | 4.80× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 2,288.0 | 476.5 | 4.80× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,426.5 | 505.0 | 4.80× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,089.5 | 1,059.0 | 4.81× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 5,807.5 | 1,208.0 | 4.81× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,534.0 | 527.0 | 4.81× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,974.0 | 1,241.0 | 4.81× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,431.0 | 505.0 | 4.81× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 5,258.0 | 1,092.0 | 4.82× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 969.9 | 201.3 | 4.82× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 707.1 | 146.7 | 4.82× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,521.0 | 521.0 | 4.84× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,434.5 | 502.5 | 4.84× faster |
| vecdot | 3 elements | 755.7 | 155.8 | 4.85× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 671.1 | 138.1 | 4.86× faster |
| 2D vector subtraction | existing row, tuple as right operand | 685.0 | 140.9 | 4.86× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,627.5 | 539.5 | 4.87× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 6,663.0 | 1,367.0 | 4.87× faster |
| 3D vector addition | existing row, tuple as left operand | 724.5 | 148.5 | 4.88× faster |
| Arguments: var dtype | 512 × 3, float64 | 29,020.2 | 5,945.7 | 4.88× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,619.5 | 535.5 | 4.89× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,125.0 | 1,252.0 | 4.89× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,860.0 | 1,197.5 | 4.89× faster |
| interp.unordered | 1,024 elements | 61,457.4 | 12,549.2 | 4.90× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,507.5 | 512.0 | 4.90× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 2,432.5 | 496.5 | 4.90× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,439.5 | 497.5 | 4.90× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 2,526.0 | 515.0 | 4.90× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,549.0 | 519.5 | 4.91× faster |
| Array method: any | 1,024 elements | 1,593.2 | 324.5 | 4.91× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,164.0 | 237.0 | 4.91× faster |
| 3D vector subtraction | existing row, tuple as left operand | 724.7 | 147.3 | 4.92× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,176.5 | 238.5 | 4.93× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 4,753.0 | 963.5 | 4.93× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 3,455.2 | 699.3 | 4.94× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 720.0 | 145.3 | 4.96× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 726.9 | 146.3 | 4.97× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,504.5 | 504.0 | 4.97× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 995.0 | 200.0 | 4.97× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,186.0 | 238.0 | 4.98× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 922.5 | 185.0 | 4.99× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,613.0 | 924.5 | 4.99× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,213.5 | 242.5 | 5.00× faster |
| 3D vector subtraction | existing row, tuple as right operand | 715.0 | 142.7 | 5.01× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,377.5 | 473.5 | 5.02× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,506.0 | 498.5 | 5.03× faster |
| Arguments: prod dtype | 8 × 3, float64 | 2,224.0 | 442.4 | 5.03× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,436.0 | 484.0 | 5.03× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,168.5 | 232.0 | 5.04× faster |
| ones like | 1,024 elements | 1,499.4 | 297.1 | 5.05× faster |
| integer operator.matmul | 3 elements, int64 | 733.9 | 145.4 | 5.05× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 4,788.5 | 948.5 | 5.05× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,854.8 | 563.6 | 5.07× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 1,175.5 | 232.0 | 5.07× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 4,818.0 | 950.5 | 5.07× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,184.0 | 233.5 | 5.07× faster |
| repeat | 1,024 elements | 2,888.3 | 569.0 | 5.08× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 710.1 | 139.8 | 5.08× faster |
| zeros like: dtype=bool | 8 elements | 1,048.0 | 205.8 | 5.09× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,533.5 | 496.5 | 5.10× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,553.5 | 500.0 | 5.11× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,423.5 | 474.5 | 5.11× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,496.0 | 487.5 | 5.12× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,276.0 | 248.0 | 5.15× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,412.0 | 468.5 | 5.15× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,418.0 | 275.0 | 5.16× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 4,476.0 | 868.0 | 5.16× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 4,184.5 | 809.5 | 5.17× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,562.5 | 495.5 | 5.17× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,342.0 | 452.5 | 5.18× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,576.5 | 497.5 | 5.18× faster |
| Array method: sum | 3 elements | 537.8 | 103.6 | 5.19× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,287.5 | 248.0 | 5.19× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,567.0 | 493.0 | 5.21× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,344.5 | 450.0 | 5.21× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,558.5 | 491.0 | 5.21× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,733.5 | 908.0 | 5.21× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 6,476.5 | 1,239.5 | 5.23× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,580.5 | 492.0 | 5.24× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,580.5 | 492.0 | 5.24× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,457.0 | 468.0 | 5.25× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,467.5 | 470.0 | 5.25× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 4,843.5 | 922.0 | 5.25× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,511.5 | 476.0 | 5.28× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,256.5 | 424.0 | 5.32× faster |
| outer | 3 elements | 1,870.3 | 351.4 | 5.32× faster |
| arctan2 | 1,024 elements | 16,664.3 | 3,129.8 | 5.32× faster |
| prod | 1,024 elements | 2,470.7 | 462.9 | 5.34× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 5,878.5 | 1,101.0 | 5.34× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 4,370.5 | 817.0 | 5.35× faster |
| meshgrid | two 3-element vectors | 10,966.8 | 2,050.0 | 5.35× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,392.0 | 447.0 | 5.35× faster |
| array split | 1,024 elements | 6,173.2 | 1,152.8 | 5.35× faster |
| inner | 3 elements | 700.7 | 130.7 | 5.36× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,334.5 | 435.0 | 5.37× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,506.5 | 467.0 | 5.37× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 5,408.3 | 1,007.4 | 5.37× faster |
| array | 1,024 elements | 29,820.6 | 5,551.7 | 5.37× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,401.5 | 446.5 | 5.38× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,381.5 | 442.5 | 5.38× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 41,207.5 | 7,652.0 | 5.39× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,455.0 | 455.0 | 5.40× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,498.5 | 463.0 | 5.40× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,012.5 | 1,113.5 | 5.40× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,373.0 | 439.0 | 5.41× faster |
| split | 1,024 elements | 6,782.1 | 1,252.5 | 5.41× faster |
| Output reuse: mean | 512 × 3, float64 | 11,282.1 | 2,081.8 | 5.42× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,388.5 | 256.0 | 5.42× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,479.0 | 456.5 | 5.43× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,433.5 | 448.0 | 5.43× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,829.0 | 887.5 | 5.44× faster |
| sinh | 1,024 elements | 13,922.2 | 2,553.7 | 5.45× faster |
| Array method: mean | 1,024 elements | 2,355.6 | 431.6 | 5.46× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,522.5 | 462.0 | 5.46× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 4,401.0 | 806.0 | 5.46× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 1,326.1 | 242.8 | 5.46× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 4,763.0 | 870.0 | 5.47× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,327.5 | 425.0 | 5.48× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 26,160.5 | 4,763.0 | 5.49× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 4,776.5 | 869.5 | 5.49× faster |
| Arguments: interp period | 8 elements | 9,168.6 | 1,667.9 | 5.50× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,625.5 | 477.5 | 5.50× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,523.5 | 457.5 | 5.52× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 4,562.0 | 826.5 | 5.52× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,322.5 | 420.5 | 5.52× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 26,251.5 | 4,748.0 | 5.53× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,693.5 | 848.5 | 5.53× faster |
| zeros like: dtype=bool | 512 elements | 1,106.9 | 200.1 | 5.53× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 8,667.0 | 1,566.3 | 5.53× faster |
| array split | 3 elements | 5,369.6 | 967.1 | 5.55× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,317.5 | 417.0 | 5.56× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,405.5 | 432.5 | 5.56× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,487.5 | 447.0 | 5.56× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,903.0 | 880.5 | 5.57× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,370.0 | 425.5 | 5.57× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,691.5 | 482.0 | 5.58× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,487.5 | 445.0 | 5.59× faster |
| split | 3 elements | 5,942.7 | 1,062.6 | 5.59× faster |
| zeros like: dtype=float | 8 elements | 1,051.0 | 187.5 | 5.61× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,748.0 | 847.0 | 5.61× faster |
| searchsorted | 3 elements | 962.6 | 171.3 | 5.62× faster |
| argsort | 3 elements, non-monotonic | 1,165.3 | 207.2 | 5.62× faster |
| zeros like: dtype=int | 8 elements | 1,055.6 | 187.6 | 5.63× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,268.0 | 401.5 | 5.65× faster |
| sum function: out | 8 × 4 × 3, float64 | 2,825.2 | 499.9 | 5.65× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,400.5 | 424.5 | 5.65× faster |
| Output reuse: argmax | 512 × 3, float64 | 4,943.1 | 873.4 | 5.66× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 2,368.5 | 415.5 | 5.70× faster |
| zeros like: dtype=int | 512 elements | 1,275.3 | 221.8 | 5.75× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 7,891.5 | 1,369.0 | 5.76× faster |
| zeros like: dtype=float | 512 elements | 1,278.4 | 221.5 | 5.77× faster |
| Output reuse: round | 8 × 3, float64 | 923.2 | 159.9 | 5.77× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 3,253.0 | 563.2 | 5.78× faster |
| Output reuse: fabs | 512 × 3, float64 | 2,415.3 | 415.8 | 5.81× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 4,227.1 | 724.6 | 5.83× faster |
| Arguments: prod dtype | 512 × 3, float64 | 9,410.5 | 1,610.7 | 5.84× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 7,912.0 | 1,352.0 | 5.85× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,336.0 | 398.0 | 5.87× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 42,246.0 | 7,167.0 | 5.89× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 4,327.0 | 733.0 | 5.90× faster |
| Array method: all | 3 elements | 1,029.7 | 174.3 | 5.91× faster |
| in-place left shift | 3 elements | 919.5 | 155.0 | 5.93× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 6,881.5 | 1,150.0 | 5.98× faster |
| interp.periodic | 3 elements | 9,299.8 | 1,551.9 | 5.99× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 8,032.0 | 1,336.0 | 6.01× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 2,653.2 | 439.3 | 6.04× faster |
| around | 3 elements | 1,062.5 | 175.7 | 6.05× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 6,263.5 | 1,033.5 | 6.06× faster |
| Output reuse: sinh | 512 × 3, float64 | 21,990.3 | 3,605.5 | 6.10× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 2,691.0 | 440.6 | 6.11× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 8,137.0 | 1,331.0 | 6.11× faster |
| hstack | 3 elements | 1,217.4 | 199.1 | 6.11× faster |
| argmin | 3 elements | 932.8 | 152.4 | 6.12× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 7,918.0 | 1,293.5 | 6.12× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 7,998.0 | 1,306.0 | 6.12× faster |
| in-place right shift | 3 elements | 873.5 | 142.0 | 6.15× faster |
| argmax | 3 elements | 948.0 | 153.9 | 6.16× faster |
| isclose | 1,024 elements | 17,375.2 | 2,804.4 | 6.20× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 7,928.5 | 1,278.0 | 6.20× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 3,739.5 | 602.5 | 6.21× faster |
| Arguments: sort descending | 8 × 3, float64 | 2,509.8 | 404.3 | 6.21× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 8,340.0 | 1,337.5 | 6.24× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 6,483.0 | 1,039.5 | 6.24× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 3,613.5 | 579.0 | 6.24× faster |
| in-place bitwise xor | 3 elements | 889.5 | 142.0 | 6.26× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 18,364.5 | 2,925.5 | 6.28× faster |
| 2D vector cross product | pre-existing rows | 449.0 | 71.4 | 6.29× faster |
| Output reuse: nansum | 512 × 3, float64 | 12,934.5 | 2,053.9 | 6.30× faster |
| Output reuse: vecdot | 512 × 3, float64 | 4,748.1 | 752.1 | 6.31× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 3,661.0 | 579.5 | 6.32× faster |
| in-place bitwise and | 3 elements | 892.5 | 141.0 | 6.33× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 3,018.9 | 475.0 | 6.36× faster |
| Output reuse: take | 512 × 3, float64 | 3,704.5 | 582.0 | 6.37× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 26,557.1 | 4,169.0 | 6.37× faster |
| sort | 1,024 elements, non-monotonic, repeated | 20,439.9 | 3,192.4 | 6.40× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 5,224.2 | 810.4 | 6.45× faster |
| in-place mod | 3 elements | 907.5 | 140.5 | 6.46× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 6,056.6 | 934.5 | 6.48× faster |
| Arguments: clip aliases | 8 × 3, float64 | 2,260.3 | 347.5 | 6.50× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 67,925.9 | 10,438.0 | 6.51× faster |
| in-place bitwise or | 3 elements | 919.0 | 141.0 | 6.52× faster |
| sum | 1,024 elements | 1,566.1 | 239.6 | 6.54× faster |
| mod | 1,024 elements | 8,106.0 | 1,238.5 | 6.55× faster |
| remainder | 1,024 elements | 8,112.7 | 1,238.2 | 6.55× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 11,223.5 | 1,697.5 | 6.61× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 4,111.5 | 620.6 | 6.63× faster |
| ptp | 3 elements | 2,004.9 | 302.5 | 6.63× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 69,687.0 | 10,489.7 | 6.64× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,819.5 | 272.4 | 6.68× faster |
| Array method: mean | 3 elements | 2,015.5 | 300.3 | 6.71× faster |
| Output reuse: ptp | 512 × 3, float64 | 37,105.5 | 5,524.3 | 6.72× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 2,463.5 | 366.0 | 6.73× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 7,753.0 | 1,150.0 | 6.74× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 7,093.0 | 1,048.5 | 6.76× faster |
| ravel multi index | 1,024 elements | 5,735.0 | 845.7 | 6.78× faster |
| Output reuse: logical and | 512 × 3, float64 | 3,552.5 | 523.6 | 6.78× faster |
| round | 3 elements | 901.1 | 132.8 | 6.79× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 7,736.5 | 1,140.0 | 6.79× faster |
| operator.matmul | 3 elements | 884.5 | 129.8 | 6.81× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,769.0 | 405.0 | 6.84× faster |
| zeros like | 1,024 elements | 1,245.3 | 181.6 | 6.86× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 6,929.0 | 1,006.5 | 6.88× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 2,292.0 | 331.0 | 6.92× faster |
| linspace | 1,024 elements | 5,270.3 | 758.2 | 6.95× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,427.1 | 204.9 | 6.96× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 2,502.5 | 357.5 | 7.00× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 9,194.3 | 1,311.7 | 7.01× faster |
| tile | 1,024 elements | 3,047.7 | 431.7 | 7.06× faster |
| Output reuse: sum | 8 × 3, float64 | 1,912.6 | 270.6 | 7.07× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 17,655.0 | 2,496.0 | 7.07× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,443.5 | 344.5 | 7.09× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,637.5 | 371.5 | 7.10× faster |
| allclose | 1,024 elements | 19,806.0 | 2,777.3 | 7.13× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,438.5 | 340.0 | 7.17× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,579.0 | 359.5 | 7.17× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,882.5 | 400.0 | 7.21× faster |
| ones like | 3 elements | 1,194.6 | 165.3 | 7.23× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 62,835.4 | 8,689.2 | 7.23× faster |
| mean method: out | 8 × 4 × 3, float64 | 4,242.5 | 584.0 | 7.26× faster |
| ones | 3 elements | 793.9 | 109.0 | 7.28× faster |
| Output reuse: logical and | 8 × 3, float64 | 1,565.3 | 214.3 | 7.30× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 4,370.7 | 594.0 | 7.36× faster |
| Output reuse: amin | 512 × 3, float64 | 19,019.6 | 2,578.2 | 7.38× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,383.5 | 323.0 | 7.38× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 2,907.0 | 393.5 | 7.39× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,394.0 | 324.0 | 7.39× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,363.0 | 316.5 | 7.47× faster |
| unique: return index, return counts, return inverse | 512 elements | 31,866.7 | 4,258.8 | 7.48× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,507.5 | 334.5 | 7.50× faster |
| isneginf | 3 elements | 1,283.3 | 170.6 | 7.52× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,837.4 | 244.2 | 7.52× faster |
| Output reuse: prod | 8 × 3, float64 | 1,846.4 | 245.0 | 7.54× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 65,044.5 | 8,587.3 | 7.57× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 4,245.0 | 558.9 | 7.60× faster |
| Output reuse: logical xor | 8 × 3, float64 | 1,636.7 | 215.2 | 7.61× faster |
| Arguments: unique options | 512 elements | 31,562.2 | 4,129.2 | 7.64× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,499.5 | 326.0 | 7.67× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,343.0 | 305.0 | 7.68× faster |
| cumsum | 3 elements | 1,418.8 | 183.3 | 7.74× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 21,650.0 | 2,791.0 | 7.76× faster |
| random.uniform | 3 elements | 1,701.1 | 218.5 | 7.79× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,310.0 | 296.0 | 7.80× faster |
| Output reuse: take | 8 × 3, float64 | 1,566.4 | 199.9 | 7.84× faster |
| 3D vector dot product | pre-existing rows | 541.1 | 68.6 | 7.89× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,327.0 | 295.0 | 7.89× faster |
| dot | 3 elements | 543.7 | 68.9 | 7.89× faster |
| Output reuse: amin | 8 × 3, float64 | 2,113.1 | 267.4 | 7.90× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 26,996.5 | 3,414.0 | 7.91× faster |
| zeros like | 3 elements | 930.5 | 117.3 | 7.93× faster |
| clip | 3 elements | 1,778.2 | 224.0 | 7.94× faster |
| Output reuse: all | 8 × 3, float64 | 1,937.0 | 244.0 | 7.94× faster |
| nansum | 1,024 elements, finite/NaN | 7,951.3 | 1,001.3 | 7.94× faster |
| 2D vector dot product | pre-existing rows | 540.0 | 67.9 | 7.95× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 8,070.0 | 1,010.5 | 7.99× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 4,713.4 | 587.0 | 8.03× faster |
| indices | 2 × 2 | 2,534.8 | 314.8 | 8.05× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,380.1 | 171.2 | 8.06× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,505.5 | 310.0 | 8.08× faster |
| operator.divmod | 1,024 elements | 10,123.6 | 1,246.8 | 8.12× faster |
| unique: return index | 8 elements | 4,705.1 | 577.6 | 8.15× faster |
| Output reuse: amax | 8 × 3, float64 | 2,139.9 | 262.6 | 8.15× faster |
| integer divmod | 1,024 elements, int64 | 10,120.6 | 1,221.1 | 8.29× faster |
| std | 1,024 elements | 11,419.1 | 1,370.4 | 8.33× faster |
| diagflat | 32 elements | 4,791.8 | 575.0 | 8.33× faster |
| Output reuse: logical or | 8 × 3, float64 | 1,616.8 | 193.4 | 8.36× faster |
| Arguments: index memoryview | 8 × 3, float64 | 1,617.6 | 193.1 | 8.38× faster |
| linspace: dtype=int64 | 8 samples | 5,649.7 | 674.4 | 8.38× faster |
| Output reuse: any | 8 × 3, float64 | 1,961.4 | 234.0 | 8.38× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,450.5 | 292.0 | 8.39× faster |
| var | 1,024 elements | 11,166.6 | 1,318.3 | 8.47× faster |
| Output reuse: isneginf | 8 × 3, float64 | 1,260.0 | 147.6 | 8.54× faster |
| mean function: out | 8 × 4 × 3, float64 | 4,836.4 | 561.8 | 8.61× faster |
| mean | 1,024 elements | 2,653.1 | 308.1 | 8.61× faster |
| Output reuse: amax | 512 × 3, float64 | 19,048.3 | 2,209.6 | 8.62× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 4,867.3 | 564.2 | 8.63× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 25,563.0 | 2,946.2 | 8.68× faster |
| diagflat | 3 elements | 4,164.6 | 477.1 | 8.73× faster |
| prod | 3 elements | 1,370.7 | 154.1 | 8.89× faster |
| determinant | 3 × 3 | 2,317.5 | 260.4 | 8.90× faster |
| squared length | 3 elements | 580.8 | 64.8 | 8.96× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 15,626.5 | 1,721.0 | 9.08× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 5,589.9 | 615.6 | 9.08× faster |
| 3D vector squared length | pre-existing rows | 587.1 | 64.6 | 9.09× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 4,777.6 | 525.2 | 9.10× faster |
| 2D vector squared length | pre-existing rows | 588.5 | 64.5 | 9.12× faster |
| linalg.det | 3 × 3 | 2,378.1 | 260.1 | 9.14× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 19,989.2 | 2,163.1 | 9.24× faster |
| cumprod | 3 elements | 1,273.1 | 137.5 | 9.26× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 15,298.5 | 1,652.0 | 9.26× faster |
| linspace: dtype=float64 | 8 samples | 4,874.9 | 526.4 | 9.26× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 14,925.0 | 1,611.0 | 9.26× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 28,057.5 | 3,018.5 | 9.30× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 20,208.0 | 2,169.7 | 9.31× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 15,374.5 | 1,648.0 | 9.33× faster |
| any | 3 elements | 1,973.5 | 210.0 | 9.40× faster |
| unique with inverse indices | 512 elements, int64, reversed | 29,002.0 | 3,080.5 | 9.41× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 15,260.5 | 1,614.5 | 9.45× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 21,082.0 | 2,228.2 | 9.46× faster |
| isposinf | 3 elements | 1,643.5 | 173.7 | 9.46× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,897.9 | 200.4 | 9.47× faster |
| linspace: dtype=bool | 8 samples | 5,285.8 | 554.7 | 9.53× faster |
| Output reuse: all | 512 × 3, float64 | 8,437.6 | 881.9 | 9.57× faster |
| Output reuse: nanmin | 512 × 3, float64 | 20,030.7 | 2,070.8 | 9.67× faster |
| linspace: endpoint=False | 8 samples | 3,911.1 | 397.1 | 9.85× faster |
| Output reuse: prod | 512 × 3, float64 | 8,782.0 | 869.0 | 10.11× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,774.7 | 174.4 | 10.18× faster |
| Output reuse: nanmax | 512 × 3, float64 | 20,013.1 | 1,963.1 | 10.19× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 2,025.8 | 195.3 | 10.37× faster |
| linspace: retstep=True | 8 samples | 4,466.1 | 422.7 | 10.57× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,581.9 | 149.3 | 10.60× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 15,269.5 | 1,429.0 | 10.69× faster |
| vector norm: ord=3, axis=0 | 8 elements | 3,782.7 | 346.4 | 10.92× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 3,776.4 | 344.6 | 10.96× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 12,212.0 | 1,114.0 | 10.96× faster |
| any | 1,024 elements | 2,319.2 | 209.1 | 11.09× faster |
| Output reuse: nanmax | 8 × 3, float64 | 3,025.6 | 272.6 | 11.10× faster |
| Output reuse: nanmin | 8 × 3, float64 | 3,006.0 | 269.9 | 11.14× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 12,168.5 | 1,072.0 | 11.35× faster |
| amax | 3 elements | 1,262.7 | 110.4 | 11.44× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 6,350.4 | 553.9 | 11.46× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 11,957.0 | 1,042.0 | 11.48× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 2,982.4 | 258.7 | 11.53× faster |
| amin | 3 elements | 1,272.3 | 110.2 | 11.55× faster |
| sum | 3 elements | 1,296.3 | 111.8 | 11.59× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 12,288.5 | 1,050.5 | 11.70× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 17,685.2 | 1,476.5 | 11.98× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 26,164.0 | 2,164.0 | 12.09× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 13,079.5 | 1,070.0 | 12.22× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 271,033.7 | 21,840.1 | 12.41× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 13,314.0 | 1,071.5 | 12.43× faster |
| unique with inverse indices | 512 elements, float64, reversed | 28,413.0 | 2,272.0 | 12.51× faster |
| mean | 3 elements | 2,286.9 | 182.7 | 12.52× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 12,978.5 | 1,031.5 | 12.58× faster |
| integer remainder | 1,024 elements, int64 | 8,415.4 | 662.0 | 12.71× faster |
| integer mod | 1,024 elements, int64 | 8,432.0 | 661.2 | 12.75× faster |
| argwhere | 3 elements | 1,869.0 | 146.5 | 12.76× faster |
| 2D vector length (norm) | pre-existing rows | 1,033.6 | 80.8 | 12.79× faster |
| 3D vector length (norm) | pre-existing rows | 1,031.5 | 80.6 | 12.80× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 15,831.3 | 1,236.7 | 12.80× faster |
| linalg.norm | 3 elements | 1,041.0 | 80.6 | 12.92× faster |
| tile | 3 elements | 2,511.8 | 193.6 | 12.97× faster |
| integer operator.remainder | 1,024 elements, int64 | 8,506.7 | 651.6 | 13.06× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 13,408.5 | 1,024.0 | 13.09× faster |
| unique: axis=0, return counts | 512 × 2 | 196,262.7 | 14,935.2 | 13.14× faster |
| random.seed | seed value | 1,378.2 | 103.9 | 13.26× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 62,133.2 | 4,665.8 | 13.32× faster |
| nansum | 3 elements, finite/NaN | 4,003.6 | 297.6 | 13.45× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 62,277.2 | 4,626.8 | 13.46× faster |
| Output reuse: any | 512 × 3, float64 | 7,644.7 | 567.1 | 13.48× faster |
| integer floor divide | 1,024 elements, int64 | 8,305.9 | 612.5 | 13.56× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 4,749.5 | 349.5 | 13.59× faster |
| roll | 1,024 elements | 6,896.2 | 504.4 | 13.67× faster |
| operator.floordiv | 1,024 elements | 8,372.3 | 610.4 | 13.72× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 63,638.6 | 4,638.5 | 13.72× faster |
| unique: axis=0, return index | 512 × 2 | 205,158.2 | 14,825.3 | 13.84× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 12,426.7 | 896.1 | 13.87× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 64,885.1 | 4,676.4 | 13.88× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 63,945.5 | 4,594.7 | 13.92× faster |
| 3D vector distance | pre-existing rows | 1,583.2 | 113.2 | 13.99× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 64,353.1 | 4,600.2 | 13.99× faster |
| 2D vector distance | pre-existing rows | 1,558.9 | 111.4 | 13.99× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 65,030.0 | 4,645.0 | 14.00× faster |
| all | 3 elements | 1,722.0 | 122.9 | 14.01× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 63,892.1 | 4,551.5 | 14.04× faster |
| distance | 3 elements | 1,587.1 | 113.0 | 14.05× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 4,599.5 | 325.0 | 14.15× faster |
| Output reuse: mean | 8 × 3, float64 | 3,880.8 | 273.8 | 14.17× faster |
| unravel index | 1,024 elements | 15,401.1 | 1,082.9 | 14.22× faster |
| squared distance | 3 elements | 1,031.9 | 72.0 | 14.33× faster |
| 2D vector squared distance | pre-existing rows | 1,017.8 | 70.7 | 14.40× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 11,553.0 | 801.0 | 14.42× faster |
| Output reuse: logical or | 512 × 3, float64 | 2,883.0 | 199.6 | 14.44× faster |
| linspace: array endpoints, axis=1 | 512 samples | 23,157.9 | 1,594.4 | 14.52× faster |
| 3D vector squared distance | pre-existing rows | 1,041.3 | 71.6 | 14.54× faster |
| normalize | 3 elements | 1,717.7 | 116.3 | 14.77× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 11,787.0 | 797.5 | 14.78× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 66,372.0 | 4,471.0 | 14.85× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 228,143.9 | 15,322.8 | 14.89× faster |
| vector norm: ord=0, axis=0 | 8 elements | 2,473.2 | 165.6 | 14.93× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 11,625.0 | 768.0 | 15.14× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 28,759.0 | 1,898.0 | 15.15× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 11,386.5 | 745.0 | 15.28× faster |
| random.randint | 3 elements | 4,242.4 | 276.1 | 15.37× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 4,004.0 | 260.5 | 15.37× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 28,783.5 | 1,871.0 | 15.38× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 68,953.8 | 4,481.0 | 15.39× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 70,152.2 | 4,546.0 | 15.43× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 12,528.5 | 791.5 | 15.83× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 4,235.0 | 267.0 | 15.86× faster |
| 2D vector normalization | pre-existing rows | 1,854.0 | 116.2 | 15.96× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 12,539.0 | 781.5 | 16.04× faster |
| Output reuse: var | 8 × 3, float64 | 9,553.2 | 595.0 | 16.06× faster |
| 3D vector normalization | pre-existing rows | 1,877.8 | 116.9 | 16.06× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 3,021.0 | 187.6 | 16.10× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 3,958.5 | 245.5 | 16.12× faster |
| linspace | 3 elements | 4,073.5 | 251.6 | 16.19× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 74,643.2 | 4,576.9 | 16.31× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 12,607.0 | 750.5 | 16.80× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 12,686.0 | 753.5 | 16.84× faster |
| Output reuse: std | 8 × 3, float64 | 10,054.4 | 594.7 | 16.91× faster |
| roll | 3 elements | 6,186.1 | 365.2 | 16.94× faster |
| mean function: out | 512 × 4 × 3, float64 | 62,072.6 | 3,643.8 | 17.04× faster |
| mean method: out | 512 × 4 × 3, float64 | 62,776.2 | 3,680.8 | 17.06× faster |
| unique | 1,024 elements | 10,084.2 | 587.6 | 17.16× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 62,327.2 | 3,615.7 | 17.24× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 63,296.4 | 3,656.0 | 17.31× faster |
| Output reuse: nansum | 8 × 3, float64 | 4,690.9 | 266.6 | 17.60× faster |
| unique: return counts | 8 elements | 8,720.8 | 495.4 | 17.60× faster |
| Arguments: unique equal nan | 8 elements | 8,368.5 | 473.4 | 17.68× faster |
| linspace: array endpoints, axis=1 | 8 samples | 14,740.6 | 813.8 | 18.11× faster |
| nanmin | 3 elements, finite/NaN | 2,526.6 | 135.4 | 18.66× faster |
| nanmax | 3 elements, finite/NaN | 2,551.2 | 133.9 | 19.05× faster |
| Arguments: var ddof | 8 × 3, float64 | 9,764.7 | 498.3 | 19.60× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 10,847.0 | 551.0 | 19.69× faster |
| sum function: out | 512 × 4 × 3, float64 | 61,587.8 | 2,987.4 | 20.62× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 11,266.5 | 543.5 | 20.73× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 10,725.5 | 513.0 | 20.91× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 24,297.0 | 1,158.5 | 20.97× faster |
| Arguments: var correction | 8 × 3, float64 | 9,756.5 | 463.4 | 21.05× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 24,994.0 | 1,167.0 | 21.42× faster |
| unique: return index, return counts, return inverse | 8 elements | 17,721.2 | 824.9 | 21.48× faster |
| Array protocol: contains | 3 int64 elements | 1,449.1 | 67.2 | 21.56× faster |
| Arguments: std ddof | 8 × 3, float64 | 10,294.7 | 471.2 | 21.85× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 11,110.5 | 507.0 | 21.91× faster |
| in-place mod | 1,024 elements | 9,035.0 | 399.0 | 22.64× faster |
| Arguments: unique options | 8 elements | 17,822.8 | 786.3 | 22.67× faster |
| Arguments: std correction | 8 × 3, float64 | 10,082.1 | 439.1 | 22.96× faster |
| Arguments: std dtype | 8 × 3, float64 | 10,268.3 | 432.9 | 23.72× faster |
| Arguments: var dtype | 8 × 3, float64 | 10,023.1 | 421.0 | 23.81× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 12,232.0 | 500.0 | 24.46× faster |
| unique with inverse indices | 8 elements, int64, reversed | 12,387.0 | 501.5 | 24.70× faster |
| unique with inverse indices | 8 elements, float64, reversed | 13,988.0 | 546.5 | 25.60× faster |
| unique | 3 elements | 7,166.0 | 273.9 | 26.16× faster |
| sum method: out | 512 × 4 × 3, float64 | 59,164.7 | 2,185.5 | 27.07× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 14,000.0 | 514.0 | 27.24× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 59,276.0 | 2,128.9 | 27.84× faster |
| isclose | 3 elements | 14,031.9 | 501.1 | 28.00× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 61,898.6 | 2,085.9 | 29.67× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 40,974.5 | 926.8 | 44.21× faster |
| allclose | 3 elements | 15,866.1 | 352.8 | 44.97× faster |
| unique: axis=0, return index | 8 × 2 | 32,050.0 | 708.2 | 45.26× faster |
| std | 3 elements | 9,824.5 | 201.2 | 48.83× faster |
| unique: axis=0, return counts | 8 × 2 | 38,627.0 | 744.4 | 51.89× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 50,844.9 | 941.7 | 53.99× faster |
| var | 3 elements | 9,249.7 | 155.7 | 59.41× faster |
| 3D vector cross product | pre-existing rows | 14,670.1 | 126.3 | 116.15× faster |
| cross | 3 elements | 14,658.5 | 126.0 | 116.34× faster |
| Array protocol: repr | 3 int64 elements | 19,466.6 | 101.1 | 192.55× faster |
| coplanar | 4 points | 21,409.9 | 69.2 | 309.39× faster |
| coplanar | 1,024 points | 1,137,869.6 | 1,702.2 | 668.47× faster |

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
