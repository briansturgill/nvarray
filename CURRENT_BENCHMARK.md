# nvarray full benchmark

**2026-12-05 14:42 MST** · **1040 benchmark measurements** · **519 NumPy comparisons**

nvarray faster than NumPy: **515/519**
Median nvarray vs NumPy: **2.17× faster** · Average nvarray vs NumPy: **3.89× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| asarray **NumPy wins** | 3 elements | 65.5 | 72.0 | 1.10× slower |
| asarray **NumPy wins** | 1,024 elements | 71.5 | 73.0 | 1.02× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 71.5 | 72.5 | 1.01× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 71.0 | 71.5 | 1.01× slower |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 72,950.1 | 71,830.6 | 1.02× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 74,589.2 | 72,440.6 | 1.03× faster |
| Array method: tolist | 3 elements | 133.9 | 128.7 | 1.04× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 89,803.2 | 85,803.2 | 1.05× faster |
| Array method: tolist | 1,024 elements | 17,151.5 | 16,285.0 | 1.05× faster |
| Array method: tobytes | 1,024 elements | 223.7 | 211.4 | 1.06× faster |
| zeros | 1,024 elements | 207.3 | 195.5 | 1.06× faster |
| empty | 3 elements | 131.9 | 124.2 | 1.06× faster |
| arange | 1,024 elements | 649.2 | 602.4 | 1.08× faster |
| empty | 1,024 elements | 150.2 | 139.3 | 1.08× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 149.5 | 138.0 | 1.08× faster |
| arange | 3 elements | 279.3 | 256.6 | 1.09× faster |
| operator.floordiv | 1,024 elements | 1,279.6 | 1,175.5 | 1.09× faster |
| zeros | 3 elements | 135.9 | 124.7 | 1.09× faster |
| Array method: tolist.rows | 3 × 3 float64 | 222.5 | 202.5 | 1.10× faster |
| Array method: reshape | 1,024 elements | 174.6 | 158.4 | 1.10× faster |
| Array method: reshape | 3 elements | 174.4 | 157.9 | 1.10× faster |
| pow | 1,024 elements | 7,175.4 | 6,431.7 | 1.12× faster |
| power | 1,024 elements | 7,170.8 | 6,408.1 | 1.12× faster |
| Array method: tobytes | 3 elements | 99.9 | 88.4 | 1.13× faster |
| in-place floor divide | 3 elements | 800.0 | 700.0 | 1.14× faster |
| in-place mod | 3 elements | 800.0 | 700.0 | 1.14× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 61,654.1 | 53,627.1 | 1.15× faster |
| greater | 1,024 elements | 419.4 | 362.1 | 1.16× faster |
| operator.right shift | 1,024 elements | 597.9 | 510.7 | 1.17× faster |
| not equal | 3 elements | 257.0 | 219.5 | 1.17× faster |
| floor divide | 3 elements | 267.6 | 228.4 | 1.17× faster |
| Array method: transpose | 3 elements | 182.5 | 155.5 | 1.17× faster |
| equal | 1,024 elements | 422.7 | 359.9 | 1.17× faster |
| nvarray | 1,024 elements | 208.5 | 175.9 | 1.19× faster |
| less | 1,024 elements | 433.5 | 364.9 | 1.19× faster |
| less equal | 1,024 elements | 431.4 | 362.4 | 1.19× faster |
| sqrt | 1,024 elements | 582.9 | 488.4 | 1.19× faster |
| right shift | 3 elements | 245.5 | 205.3 | 1.20× faster |
| Array method: transpose | 1,024 elements | 184.5 | 154.0 | 1.20× faster |
| maximum | 1,024 elements | 452.0 | 374.7 | 1.21× faster |
| in-place mod | 1,024 elements | 2,300.0 | 1,900.0 | 1.21× faster |
| greater equal | 1,024 elements | 433.9 | 358.0 | 1.21× faster |
| arctan | 1,024 elements | 3,405.5 | 2,790.0 | 1.22× faster |
| operator.xor | 1,024 elements | 506.7 | 412.7 | 1.23× faster |
| absolute | 1,024 elements | 378.8 | 305.9 | 1.24× faster |
| bitwise xor | 3 elements | 256.9 | 206.7 | 1.24× faster |
| in-place power | 1,024 elements | 1,000.0 | 800.0 | 1.25× faster |
| Array method: prod | 1,024 elements | 1,679.0 | 1,342.0 | 1.25× faster |
| greater | 3 elements | 257.1 | 205.2 | 1.25× faster |
| divide | 1,024 elements | 463.1 | 368.7 | 1.26× faster |
| equal | 3 elements | 262.7 | 207.8 | 1.26× faster |
| minimum | 1,024 elements | 479.6 | 378.6 | 1.27× faster |
| less | 3 elements | 264.1 | 207.9 | 1.27× faster |
| bitwise and | 3 elements | 262.6 | 206.5 | 1.27× faster |
| bitwise or | 3 elements | 261.5 | 205.5 | 1.27× faster |
| sign | 1,024 elements | 728.7 | 572.6 | 1.27× faster |
| less equal | 3 elements | 264.4 | 206.8 | 1.28× faster |
| greater equal | 3 elements | 264.7 | 206.7 | 1.28× faster |
| bitwise and | 1,024 elements | 520.8 | 405.4 | 1.28× faster |
| operator.floordiv | 3 elements | 268.0 | 207.4 | 1.29× faster |
| left shift | 3 elements | 257.3 | 199.0 | 1.29× faster |
| isfinite | 1,024 elements | 356.0 | 274.5 | 1.30× faster |
| left shift | 1,024 elements | 546.9 | 421.1 | 1.30× faster |
| bitwise or | 1,024 elements | 541.6 | 411.7 | 1.32× faster |
| isnan | 1,024 elements | 368.0 | 277.5 | 1.33× faster |
| nvarray | 3 elements | 135.0 | 101.7 | 1.33× faster |
| negative | 1,024 elements | 409.4 | 308.3 | 1.33× faster |
| abs | 1,024 elements | 395.9 | 296.5 | 1.34× faster |
| random.rand | 1,024 elements | 3,902.5 | 2,910.5 | 1.34× faster |
| ceil | 1,024 elements | 399.8 | 297.9 | 1.34× faster |
| isinf | 1,024 elements | 371.5 | 276.5 | 1.34× faster |
| operator.left shift | 1,024 elements | 567.1 | 421.8 | 1.34× faster |
| right shift | 1,024 elements | 572.2 | 425.3 | 1.35× faster |
| Array method: ravel | 1,024 elements | 118.0 | 87.5 | 1.35× faster |
| Array method: ravel | 3 elements | 118.2 | 87.5 | 1.35× faster |
| not equal | 1,024 elements | 487.2 | 360.4 | 1.35× faster |
| multiply | 1,024 elements | 440.9 | 324.7 | 1.36× faster |
| add | 1,024 elements | 422.8 | 311.2 | 1.36× faster |
| bitwise xor | 1,024 elements | 547.7 | 402.6 | 1.36× faster |
| true divide | 1,024 elements | 486.1 | 357.2 | 1.36× faster |
| sort | 1,024 elements | 1,899.0 | 1,394.0 | 1.36× faster |
| floor | 1,024 elements | 390.0 | 285.5 | 1.37× faster |
| divmod | 1,024 elements | 5,288.6 | 3,859.8 | 1.37× faster |
| minimum | 3 elements | 260.8 | 189.3 | 1.38× faster |
| operator.left shift | 3 elements | 284.8 | 206.1 | 1.38× faster |
| arcsinh | 1,024 elements | 6,841.0 | 4,934.0 | 1.39× faster |
| operator.right shift | 3 elements | 285.4 | 205.2 | 1.39× faster |
| operator.xor | 3 elements | 293.5 | 210.4 | 1.39× faster |
| maximum | 3 elements | 267.3 | 190.9 | 1.40× faster |
| subtract | 1,024 elements | 445.3 | 316.2 | 1.41× faster |
| count nonzero | 1,024 elements | 509.0 | 360.0 | 1.41× faster |
| fromiter | 1,024 elements | 13,535.0 | 9,504.0 | 1.42× faster |
| determinant | 32 × 32 | 6,542.5 | 4,589.3 | 1.43× faster |
| interp | 1,024 elements | 3,277.0 | 2,296.0 | 1.43× faster |
| unique | 1,024 elements | 8,650.5 | 5,985.2 | 1.45× faster |
| linalg.det | 32 × 32 | 6,621.9 | 4,572.0 | 1.45× faster |
| random.seed | seed value | 1,380.5 | 951.5 | 1.45× faster |
| array equiv | 1,024 elements | 1,287.5 | 884.5 | 1.46× faster |
| logical not | 1,024 elements | 706.5 | 485.0 | 1.46× faster |
| atleast 1d | 3 elements | 215.5 | 147.5 | 1.46× faster |
| flip | 1,024 elements | 349.5 | 236.5 | 1.48× faster |
| array split | 1,024 elements | 4,431.0 | 2,994.5 | 1.48× faster |
| floor divide | 1,024 elements | 5,094.7 | 3,437.1 | 1.48× faster |
| Array method: copy | 1,024 elements | 339.8 | 229.1 | 1.48× faster |
| split | 1,024 elements | 4,940.0 | 3,329.5 | 1.48× faster |
| hypot | 1,024 elements | 3,539.1 | 2,376.3 | 1.49× faster |
| bitwise not | 1,024 elements | 460.1 | 307.9 | 1.49× faster |
| in-place power | 3 elements | 600.0 | 400.0 | 1.50× faster |
| Array method: astype | 1,024 elements | 479.1 | 318.6 | 1.50× faster |
| cumsum | 1,024 elements | 4,480.5 | 2,972.5 | 1.51× faster |
| flip | 3 elements | 352.0 | 233.5 | 1.51× faster |
| atleast 1d | 1,024 elements | 221.0 | 146.5 | 1.51× faster |
| concatenate | 3 elements | 412.5 | 272.0 | 1.52× faster |
| bitwise invert | 1,024 elements | 471.6 | 309.1 | 1.53× faster |
| float64 | scalar 1,024 | 123.0 | 80.5 | 1.53× faster |
| indices | 32 × 32 | 2,456.5 | 1,605.5 | 1.53× faster |
| invert | 1,024 elements | 470.0 | 306.8 | 1.53× faster |
| float64 | scalar 3 | 123.0 | 80.0 | 1.54× faster |
| concatenate | 1,024 elements | 747.5 | 486.0 | 1.54× faster |
| imag | 1,024 elements | 305.5 | 197.0 | 1.55× faster |
| radians | 3 elements | 226.5 | 145.9 | 1.55× faster |
| Array method: copy | 3 elements | 184.8 | 118.1 | 1.56× faster |
| deg2rad | 3 elements | 227.2 | 144.9 | 1.57× faster |
| bincount | 3 elements | 243.5 | 154.5 | 1.58× faster |
| iterable | 1,024 elements | 112.0 | 71.0 | 1.58× faster |
| iterable | 3 elements | 111.0 | 70.0 | 1.59× faster |
| trunc | 1,024 elements | 384.0 | 241.0 | 1.59× faster |
| array | 3 elements | 231.9 | 144.9 | 1.60× faster |
| round.decimals | 1,024 elements | 2,181.5 | 1,359.0 | 1.61× faster |
| rad2deg | 3 elements | 230.1 | 143.2 | 1.61× faster |
| square | 1,024 elements | 395.5 | 246.0 | 1.61× faster |
| log1p | 1,024 elements | 4,968.0 | 3,089.0 | 1.61× faster |
| around.decimals | 1,024 elements | 2,201.0 | 1,357.0 | 1.62× faster |
| degrees | 3 elements | 237.7 | 146.0 | 1.63× faster |
| var | 1,024 elements | 5,558.0 | 3,412.5 | 1.63× faster |
| logical and | 1,024 elements | 791.8 | 484.5 | 1.63× faster |
| rint | 1,024 elements | 385.0 | 235.5 | 1.63× faster |
| exp | 1,024 elements | 3,150.5 | 1,924.5 | 1.64× faster |
| signbit | 1,024 elements | 332.0 | 202.0 | 1.64× faster |
| array split | 3 elements | 3,900.5 | 2,373.0 | 1.64× faster |
| fmin.different | 1,024 elements | 434.0 | 264.0 | 1.64× faster |
| random.uniform | 1,024 elements | 4,872.0 | 2,962.0 | 1.64× faster |
| argsort | 1,024 elements | 2,527.5 | 1,531.5 | 1.65× faster |
| empty like | 1,024 elements | 233.5 | 140.5 | 1.66× faster |
| fabs | 3 elements | 232.0 | 139.5 | 1.66× faster |
| pow | 3 elements | 273.3 | 162.6 | 1.68× faster |
| mod | 1,024 elements | 5,130.6 | 3,050.0 | 1.68× faster |
| power | 3 elements | 274.4 | 162.7 | 1.69× faster |
| split | 3 elements | 4,452.5 | 2,639.0 | 1.69× faster |
| remainder | 1,024 elements | 5,160.5 | 3,051.8 | 1.69× faster |
| fromiter | 3 elements | 436.5 | 254.5 | 1.72× faster |
| take | 1,024 elements | 1,378.5 | 803.0 | 1.72× faster |
| repeat | 1,024 elements | 1,857.5 | 1,073.5 | 1.73× faster |
| var | 3 elements | 4,838.0 | 2,790.0 | 1.73× faster |
| Array method: all | 1,024 elements | 816.3 | 465.8 | 1.75× faster |
| empty like | 3 elements | 209.5 | 119.5 | 1.75× faster |
| prod | 1,024 elements | 2,243.0 | 1,279.0 | 1.75× faster |
| remainder | 3 elements | 268.9 | 153.0 | 1.76× faster |
| nanmax | 1,024 elements | 1,747.5 | 994.0 | 1.76× faster |
| expm1 | 1,024 elements | 3,794.0 | 2,155.0 | 1.76× faster |
| conjugate | 3 elements | 240.5 | 136.5 | 1.76× faster |
| copy | 1,024 elements | 445.0 | 252.5 | 1.76× faster |
| log2 | 1,024 elements | 3,596.0 | 2,036.5 | 1.77× faster |
| arcsinh | 3 elements | 255.5 | 144.5 | 1.77× faster |
| mod | 3 elements | 270.5 | 152.9 | 1.77× faster |
| fmax | 1,024 elements | 460.0 | 260.0 | 1.77× faster |
| logical or | 1,024 elements | 788.3 | 445.4 | 1.77× faster |
| arcsin | 1,024 elements | 4,101.0 | 2,317.0 | 1.77× faster |
| fmin | 1,024 elements | 460.5 | 259.5 | 1.77× faster |
| log | 1,024 elements | 3,654.0 | 2,044.0 | 1.79× faster |
| column stack | 1,024 elements | 1,662.0 | 929.0 | 1.79× faster |
| sinh | 3 elements | 253.5 | 141.0 | 1.80× faster |
| sort | 3 elements | 703.5 | 388.5 | 1.81× faster |
| logical and | 3 elements | 261.4 | 144.1 | 1.81× faster |
| trunc | 3 elements | 234.5 | 129.0 | 1.82× faster |
| atleast 2d | 1,024 elements | 398.5 | 219.0 | 1.82× faster |
| rint | 3 elements | 236.5 | 129.5 | 1.83× faster |
| in-place bitwise and | 1,024 elements | 1,100.0 | 600.0 | 1.83× faster |
| in-place bitwise or | 1,024 elements | 1,100.0 | 600.0 | 1.83× faster |
| in-place bitwise xor | 1,024 elements | 1,100.0 | 600.0 | 1.83× faster |
| in-place left shift | 1,024 elements | 1,100.0 | 600.0 | 1.83× faster |
| in-place right shift | 1,024 elements | 1,100.0 | 600.0 | 1.83× faster |
| square | 3 elements | 240.5 | 130.5 | 1.84× faster |
| frombuffer.writable | 1,024 elements | 202.0 | 109.0 | 1.85× faster |
| log1p | 3 elements | 245.0 | 132.0 | 1.86× faster |
| Array method: astype | 3 elements | 226.6 | 122.0 | 1.86× faster |
| vecdot | 1,024 elements | 848.0 | 454.5 | 1.87× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 369.0 | 197.5 | 1.87× faster |
| signbit | 3 elements | 235.5 | 126.0 | 1.87× faster |
| log10 | 3 elements | 248.0 | 132.5 | 1.87× faster |
| bincount | 1,024 elements | 1,265.0 | 674.5 | 1.88× faster |
| logical xor | 3 elements | 258.9 | 137.0 | 1.89× faster |
| arctan2 | 3 elements | 271.2 | 143.5 | 1.89× faster |
| atleast 2d | 3 elements | 396.0 | 209.5 | 1.89× faster |
| log2 | 3 elements | 240.0 | 126.5 | 1.90× faster |
| ndim | 1,024 elements | 159.5 | 84.0 | 1.90× faster |
| in-place floor divide | 1,024 elements | 1,900.0 | 1,000.0 | 1.90× faster |
| operator.divmod | 1,024 elements | 1,997.4 | 1,051.0 | 1.90× faster |
| isnan | 3 elements | 242.0 | 127.0 | 1.91× faster |
| expm1 | 3 elements | 244.5 | 128.0 | 1.91× faster |
| arcsin | 3 elements | 248.5 | 130.0 | 1.91× faster |
| arctan | 3 elements | 241.5 | 126.0 | 1.92× faster |
| ndim | 3 elements | 159.5 | 83.0 | 1.92× faster |
| frombuffer.writable | 3 elements | 210.0 | 109.0 | 1.93× faster |
| log | 3 elements | 243.0 | 126.0 | 1.93× faster |
| vecdot | 3 elements | 409.0 | 212.0 | 1.93× faster |
| vstack | 3 elements | 1,316.5 | 682.0 | 1.93× faster |
| diagonal | 32 × 32 | 506.0 | 261.5 | 1.93× faster |
| logical or | 3 elements | 266.6 | 137.5 | 1.94× faster |
| exp | 3 elements | 239.5 | 123.5 | 1.94× faster |
| imag | 3 elements | 213.5 | 110.0 | 1.94× faster |
| isfinite | 3 elements | 243.0 | 125.0 | 1.94× faster |
| iscomplexobj | 3 elements | 195.5 | 100.5 | 1.95× faster |
| diagonal | 1 × 3 | 507.0 | 260.0 | 1.95× faster |
| divide | 3 elements | 239.0 | 122.3 | 1.95× faster |
| true divide | 3 elements | 248.7 | 126.6 | 1.96× faster |
| interp.periodic | 1,024 elements | 25,126.1 | 12,778.0 | 1.97× faster |
| arccos | 3 elements | 231.3 | 117.6 | 1.97× faster |
| isinf | 3 elements | 243.0 | 123.0 | 1.98× faster |
| cos | 3 elements | 233.2 | 117.5 | 1.98× faster |
| tan | 3 elements | 232.6 | 117.0 | 1.99× faster |
| squeeze | 1,024 elements | 205.0 | 103.0 | 1.99× faster |
| sin | 3 elements | 233.5 | 117.2 | 1.99× faster |
| normalize | 1,024 elements | 2,017.7 | 1,010.9 | 2.00× faster |
| bitwise not | 3 elements | 220.6 | 110.4 | 2.00× faster |
| logical not | 3 elements | 232.1 | 116.1 | 2.00× faster |
| operator.divmod | 3 elements | 599.6 | 299.9 | 2.00× faster |
| in-place bitwise or | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place bitwise xor | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place left shift | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place right shift | 3 elements | 800.0 | 400.0 | 2.00× faster |
| iscomplexobj | 1,024 elements | 197.5 | 98.5 | 2.01× faster |
| bitwise invert | 3 elements | 225.2 | 112.0 | 2.01× faster |
| squeeze | 3 elements | 207.5 | 103.0 | 2.01× faster |
| fmin.different | 3 elements | 239.5 | 118.5 | 2.02× faster |
| invert | 3 elements | 227.2 | 111.6 | 2.04× faster |
| multiply | 3 elements | 258.1 | 126.5 | 2.04× faster |
| copy | 3 elements | 301.5 | 147.5 | 2.04× faster |
| add | 3 elements | 258.1 | 126.0 | 2.05× faster |
| subtract | 3 elements | 251.6 | 122.5 | 2.05× faster |
| moveaxis | 1,024 elements | 1,956.5 | 949.0 | 2.06× faster |
| vstack | 1,024 elements | 1,624.0 | 785.0 | 2.07× faster |
| positive | 3 elements | 234.4 | 112.8 | 2.08× faster |
| unravel index | 3 elements | 540.5 | 260.0 | 2.08× faster |
| moveaxis | 3 elements | 1,979.5 | 948.5 | 2.09× faster |
| hypot | 3 elements | 260.4 | 124.7 | 2.09× faster |
| linalg.norm | 1,024 elements | 1,255.7 | 600.8 | 2.09× faster |
| sinh | 1,024 elements | 6,408.5 | 3,060.0 | 2.09× faster |
| diag | 32 elements | 927.5 | 439.0 | 2.11× faster |
| sign | 3 elements | 233.1 | 110.2 | 2.12× faster |
| ceil | 3 elements | 230.8 | 109.0 | 2.12× faster |
| floor | 3 elements | 231.0 | 108.9 | 2.12× faster |
| column stack | 3 elements | 1,119.5 | 523.5 | 2.14× faster |
| copysign | 3 elements | 258.0 | 120.5 | 2.14× faster |
| negative | 3 elements | 231.7 | 108.1 | 2.14× faster |
| isscalar | 3 elements | 522.0 | 243.5 | 2.14× faster |
| sqrt | 3 elements | 223.9 | 104.4 | 2.14× faster |
| frombuffer | 1,024 elements | 233.0 | 108.0 | 2.16× faster |
| absolute | 3 elements | 226.2 | 104.4 | 2.17× faster |
| fmax | 3 elements | 267.0 | 123.0 | 2.17× faster |
| fmin | 3 elements | 267.0 | 123.0 | 2.17× faster |
| isscalar | 1,024 elements | 532.0 | 245.0 | 2.17× faster |
| real | 1,024 elements | 157.0 | 71.5 | 2.20× faster |
| real | 3 elements | 156.0 | 71.0 | 2.20× faster |
| size | 1,024 elements | 196.0 | 89.0 | 2.20× faster |
| 3D vector subtraction | pre-existing rows | 279.0 | 126.2 | 2.21× faster |
| diag | 3 elements | 770.5 | 348.0 | 2.21× faster |
| eye | 2 × 2 | 784.0 | 354.0 | 2.21× faster |
| 2D vector component-wise division | pre-existing rows | 275.4 | 124.1 | 2.22× faster |
| abs | 3 elements | 233.3 | 105.0 | 2.22× faster |
| 2D vector unary plus | pre-existing rows | 248.0 | 111.3 | 2.23× faster |
| iscomplex | 1,024 elements | 423.5 | 190.0 | 2.23× faster |
| 2D vector subtraction | pre-existing rows | 279.5 | 125.2 | 2.23× faster |
| frombuffer | 3 elements | 241.5 | 108.0 | 2.24× faster |
| 3D vector absolute value | pre-existing rows | 235.1 | 104.9 | 2.24× faster |
| in-place bitwise and | 3 elements | 900.0 | 400.0 | 2.25× faster |
| 2D vector absolute value | pre-existing rows | 235.1 | 104.4 | 2.25× faster |
| size | 3 elements | 200.5 | 89.0 | 2.25× faster |
| eye | 32 × 32 | 1,102.0 | 489.0 | 2.25× faster |
| 2D vector addition | pre-existing rows | 280.9 | 124.5 | 2.26× faster |
| 3D vector unary plus | pre-existing rows | 252.5 | 111.5 | 2.26× faster |
| 3D vector addition | pre-existing rows | 283.8 | 125.3 | 2.26× faster |
| iscomplex | 3 elements | 403.5 | 177.0 | 2.28× faster |
| tan | 1,024 elements | 5,156.3 | 2,237.7 | 2.30× faster |
| 3D vector component-wise multiplication | pre-existing rows | 291.7 | 126.5 | 2.31× faster |
| 2D vector component-wise multiplication | pre-existing rows | 281.2 | 120.6 | 2.33× faster |
| 3D vector component-wise division | pre-existing rows | 292.9 | 124.8 | 2.35× faster |
| arccos | 1,024 elements | 4,592.5 | 1,930.6 | 2.38× faster |
| result type | 3 elements | 169.9 | 71.3 | 2.38× faster |
| Array method: min | 1,024 elements | 471.1 | 197.0 | 2.39× faster |
| full like | 1,024 elements | 897.0 | 373.0 | 2.40× faster |
| Array method: max | 1,024 elements | 479.3 | 199.0 | 2.41× faster |
| 3D vector negation | pre-existing rows | 253.8 | 105.2 | 2.41× faster |
| unravel index | 1,024 elements | 1,895.0 | 783.5 | 2.42× faster |
| searchsorted | 1,024 elements | 9,212.0 | 3,785.5 | 2.43× faster |
| 2D vector negation | pre-existing rows | 255.5 | 104.6 | 2.44× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 282.0 | 115.0 | 2.45× faster |
| result type | 1,024 elements | 173.6 | 70.2 | 2.47× faster |
| stack | 1,024 elements | 1,847.1 | 743.5 | 2.48× faster |
| around.decimals | 3 elements | 1,628.5 | 655.5 | 2.48× faster |
| nonzero | 3 elements | 418.5 | 168.0 | 2.49× faster |
| clip | 1,024 elements | 1,733.6 | 693.0 | 2.50× faster |
| log10 | 1,024 elements | 5,295.5 | 2,112.0 | 2.51× faster |
| round.decimals | 3 elements | 1,676.5 | 668.5 | 2.51× faster |
| ones | 1,024 elements | 808.6 | 322.3 | 2.51× faster |
| nanmin | 1,024 elements | 1,785.0 | 702.0 | 2.54× faster |
| array equiv | 3 elements | 1,046.5 | 411.5 | 2.54× faster |
| conjugate | 1,024 elements | 638.0 | 250.0 | 2.55× faster |
| cos | 1,024 elements | 4,479.6 | 1,706.1 | 2.63× faster |
| bool | scalar 1,024 | 189.0 | 71.5 | 2.64× faster |
| Array method: prod | 3 elements | 453.5 | 171.0 | 2.65× faster |
| shape | 1,024 elements | 183.0 | 69.0 | 2.65× faster |
| bool | scalar 3 | 189.0 | 71.0 | 2.66× faster |
| random.rand | 3 elements | 453.0 | 169.5 | 2.67× faster |
| shape | 3 elements | 182.0 | 68.0 | 2.68× faster |
| sin | 1,024 elements | 4,137.8 | 1,542.6 | 2.68× faster |
| broadcast shapes | 1,024 elements | 910.0 | 338.5 | 2.69× faster |
| stack | 3 elements | 1,400.2 | 519.5 | 2.70× faster |
| broadcast shapes | 3 elements | 918.5 | 339.5 | 2.71× faster |
| outer | 1,024 elements | 6,423.5 | 2,358.0 | 2.72× faster |
| nonzero | 1,024 elements | 2,333.0 | 849.5 | 2.75× faster |
| random.randint | 1,024 elements | 8,775.0 | 3,182.0 | 2.76× faster |
| ones like | 1,024 elements | 1,020.0 | 369.5 | 2.76× faster |
| positive | 1,024 elements | 642.9 | 230.2 | 2.79× faster |
| diff | 1,024 elements | 1,669.5 | 597.0 | 2.80× faster |
| identity | 32 × 32 | 1,481.0 | 519.5 | 2.85× faster |
| transpose | 1,024 elements | 334.5 | 116.5 | 2.87× faster |
| isneginf | 1,024 elements | 1,108.0 | 385.0 | 2.88× faster |
| divmod | 3 elements | 568.9 | 197.6 | 2.88× faster |
| transpose | 3 elements | 334.5 | 116.0 | 2.88× faster |
| count nonzero | 3 elements | 218.5 | 75.5 | 2.89× faster |
| full | 1,024 elements | 876.5 | 300.0 | 2.92× faster |
| flatnonzero | 1,024 elements | 2,651.0 | 889.0 | 2.98× faster |
| meshgrid | two 32-element vectors | 8,343.0 | 2,766.5 | 3.02× faster |
| int64 | scalar 1,024 | 215.5 | 71.0 | 3.04× faster |
| copysign | 1,024 elements | 710.5 | 234.0 | 3.04× faster |
| all | 1,024 elements | 1,414.5 | 464.8 | 3.04× faster |
| squared distance | 1,024 elements | 1,349.4 | 438.4 | 3.08× faster |
| int64 | scalar 3 | 215.5 | 69.5 | 3.10× faster |
| intp | scalar 1,024 | 215.5 | 69.5 | 3.10× faster |
| intp | scalar 3 | 217.5 | 70.0 | 3.11× faster |
| fliplr | 3 elements | 272.5 | 87.5 | 3.11× faster |
| identity | 2 × 2 | 1,191.0 | 377.5 | 3.15× faster |
| fliplr | 1,024 elements | 276.5 | 87.5 | 3.16× faster |
| ravel multi index | 3 elements | 658.0 | 208.0 | 3.16× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 512.9 | 161.0 | 3.19× faster |
| Array method: sum | 1,024 elements | 551.0 | 171.0 | 3.22× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 511.6 | 157.9 | 3.24× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 530.7 | 162.5 | 3.27× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 515.4 | 157.7 | 3.27× faster |
| logical xor | 1,024 elements | 901.0 | 275.3 | 3.27× faster |
| argmax | 1,024 elements | 1,040.5 | 317.5 | 3.28× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 419.3 | 127.6 | 3.29× faster |
| trace | 32 × 32 | 747.0 | 226.0 | 3.31× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 539.1 | 161.6 | 3.34× faster |
| reshape | 1,024 elements | 519.5 | 155.5 | 3.34× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 532.4 | 159.3 | 3.34× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 533.5 | 159.6 | 3.34× faster |
| Array method: sum | 3 elements | 371.8 | 111.2 | 3.34× faster |
| 2D vector addition | indexed row, tuple as left operand | 533.1 | 159.2 | 3.35× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 526.1 | 157.0 | 3.35× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 533.3 | 158.3 | 3.37× faster |
| Array method: any | 3 elements | 713.0 | 211.5 | 3.37× faster |
| hstack | 1,024 elements | 1,328.8 | 393.6 | 3.38× faster |
| 2D vector addition | indexed row, tuple as right operand | 529.4 | 155.8 | 3.40× faster |
| 3D vector addition | indexed row, tuple as left operand | 548.5 | 161.4 | 3.40× faster |
| diff | 3 elements | 1,383.0 | 405.5 | 3.41× faster |
| flatnonzero | 3 elements | 752.0 | 219.5 | 3.43× faster |
| reshape | 3 elements | 529.0 | 154.0 | 3.44× faster |
| meshgrid | two 3-element vectors | 7,233.5 | 2,105.5 | 3.44× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 424.3 | 123.5 | 3.44× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 531.9 | 154.8 | 3.44× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 442.9 | 128.1 | 3.46× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 430.5 | 124.5 | 3.46× faster |
| 2D vector addition | existing row, tuple as left operand | 432.0 | 124.8 | 3.46× faster |
| frombuffer.offset | 1,024 elements | 430.0 | 124.0 | 3.47× faster |
| frombuffer.offset | 3 elements | 432.0 | 124.5 | 3.47× faster |
| broadcast to | 3 elements | 1,613.0 | 462.5 | 3.49× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 542.6 | 155.5 | 3.49× faster |
| matmul | 3 elements | 480.6 | 137.4 | 3.50× faster |
| trace | 1 × 3 | 752.5 | 215.0 | 3.50× faster |
| 3D vector addition | existing row, tuple as left operand | 440.1 | 125.5 | 3.51× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 552.3 | 157.4 | 3.51× faster |
| Array method: min | 3 elements | 381.6 | 108.5 | 3.52× faster |
| Array method: max | 3 elements | 378.0 | 107.3 | 3.52× faster |
| broadcast arrays | 1,024 elements | 935.0 | 265.0 | 3.53× faster |
| broadcast to | 1,024 elements | 1,632.0 | 460.0 | 3.55× faster |
| 3D vector addition | indexed row, tuple as right operand | 556.4 | 156.7 | 3.55× faster |
| broadcast arrays | 3 elements | 917.5 | 257.5 | 3.56× faster |
| rad2deg | 1,024 elements | 1,254.3 | 351.4 | 3.57× faster |
| isposinf | 1,024 elements | 1,378.5 | 385.5 | 3.58× faster |
| 2D vector subtraction | existing row, tuple as left operand | 447.4 | 124.9 | 3.58× faster |
| 2D vector addition | existing row, tuple as right operand | 433.8 | 120.0 | 3.61× faster |
| radians | 1,024 elements | 1,247.1 | 344.6 | 3.62× faster |
| 2D vector subtraction | existing row, tuple as right operand | 438.0 | 120.5 | 3.63× faster |
| ix  | 3 elements | 1,745.0 | 478.7 | 3.65× faster |
| ix  | 1,024 elements | 1,748.0 | 478.6 | 3.65× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 453.8 | 124.2 | 3.65× faster |
| 3D vector addition | existing row, tuple as right operand | 442.9 | 121.2 | 3.65× faster |
| expand dims | 3 elements | 1,176.5 | 321.5 | 3.66× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 461.5 | 125.5 | 3.68× faster |
| degrees | 1,024 elements | 1,289.5 | 349.7 | 3.69× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 448.2 | 120.8 | 3.71× faster |
| 3D vector subtraction | existing row, tuple as left operand | 467.1 | 125.5 | 3.72× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 452.4 | 121.4 | 3.73× faster |
| expand dims | 1,024 elements | 1,196.0 | 320.5 | 3.73× faster |
| deg2rad | 1,024 elements | 1,251.7 | 334.4 | 3.74× faster |
| linspace | 1,024 elements | 3,261.6 | 867.0 | 3.76× faster |
| full like | 3 elements | 661.0 | 175.0 | 3.78× faster |
| Array method: any | 1,024 elements | 852.5 | 225.5 | 3.78× faster |
| where | 1,024 elements | 1,113.7 | 294.4 | 3.78× faster |
| around | 1,024 elements | 944.5 | 248.0 | 3.81× faster |
| take | 3 elements | 659.5 | 171.5 | 3.85× faster |
| 3D vector subtraction | existing row, tuple as right operand | 468.9 | 121.2 | 3.87× faster |
| round | 1,024 elements | 890.3 | 226.1 | 3.94× faster |
| argsort | 3 elements | 1,220.0 | 307.0 | 3.97× faster |
| distance | 1,024 elements | 1,824.4 | 459.0 | 3.97× faster |
| full | 3 elements | 484.0 | 119.5 | 4.05× faster |
| interp.unordered | 3 elements | 548.0 | 134.0 | 4.09× faster |
| matmul | 1,024 elements | 933.7 | 226.7 | 4.12× faster |
| where | 3 elements | 497.6 | 119.6 | 4.16× faster |
| interp | 3 elements | 547.5 | 130.0 | 4.21× faster |
| rollaxis | 3 elements | 288.0 | 68.0 | 4.24× faster |
| repeat | 3 elements | 635.0 | 148.5 | 4.28× faster |
| rollaxis | 1,024 elements | 292.5 | 68.0 | 4.30× faster |
| ones like | 3 elements | 774.0 | 176.5 | 4.39× faster |
| outer | 3 elements | 1,101.5 | 248.5 | 4.43× faster |
| ones | 3 elements | 567.5 | 127.2 | 4.46× faster |
| argwhere | 1,024 elements | 3,976.3 | 882.5 | 4.51× faster |
| array | 1,024 elements | 19,375.0 | 4,240.2 | 4.57× faster |
| ptp | 1,024 elements | 1,558.0 | 339.0 | 4.60× faster |
| operator.matmul | 3 elements | 438.0 | 95.0 | 4.61× faster |
| 2D vector cross product | pre-existing rows | 373.4 | 77.0 | 4.85× faster |
| 2D vector dot product | pre-existing rows | 365.8 | 75.3 | 4.86× faster |
| operator.matmul | 1,024 elements | 871.0 | 178.5 | 4.88× faster |
| 3D vector dot product | pre-existing rows | 374.1 | 76.6 | 4.88× faster |
| dot | 3 elements | 371.0 | 75.7 | 4.90× faster |
| inner | 1,024 elements | 940.5 | 188.5 | 4.99× faster |
| inner | 3 elements | 459.5 | 90.5 | 5.08× faster |
| dot | 1,024 elements | 838.2 | 164.8 | 5.09× faster |
| diagflat | 32 elements | 2,520.5 | 491.5 | 5.13× faster |
| 3D vector squared length | pre-existing rows | 385.4 | 74.2 | 5.19× faster |
| zeros like | 1,024 elements | 948.9 | 179.5 | 5.29× faster |
| squared length | 1,024 elements | 867.9 | 163.4 | 5.31× faster |
| std | 1,024 elements | 5,950.5 | 1,117.5 | 5.32× faster |
| hstack | 3 elements | 948.9 | 175.9 | 5.39× faster |
| 2D vector squared length | pre-existing rows | 402.6 | 74.6 | 5.40× faster |
| array equal | 1,024 elements | 1,090.0 | 201.5 | 5.41× faster |
| ravel multi index | 1,024 elements | 3,915.5 | 717.5 | 5.46× faster |
| random.uniform | 3 elements | 1,133.0 | 204.5 | 5.54× faster |
| squared length | 3 elements | 413.1 | 74.1 | 5.57× faster |
| Array method: mean | 1,024 elements | 1,554.5 | 278.0 | 5.59× faster |
| indices | 2 × 2 | 1,759.5 | 311.0 | 5.66× faster |
| diagflat | 3 elements | 2,267.0 | 400.0 | 5.67× faster |
| Array method: all | 3 elements | 632.9 | 111.1 | 5.70× faster |
| searchsorted | 3 elements | 643.0 | 110.0 | 5.85× faster |
| around | 3 elements | 784.5 | 132.0 | 5.94× faster |
| amin | 1,024 elements | 1,090.1 | 181.1 | 6.02× faster |
| amax | 1,024 elements | 1,100.5 | 181.3 | 6.07× faster |
| Array method: mean | 3 elements | 1,405.5 | 225.0 | 6.25× faster |
| round | 3 elements | 699.7 | 110.8 | 6.31× faster |
| argmin | 1,024 elements | 1,062.5 | 168.0 | 6.32× faster |
| isneginf | 3 elements | 823.5 | 127.0 | 6.48× faster |
| fabs | 1,024 elements | 2,196.5 | 325.0 | 6.76× faster |
| tile | 1,024 elements | 2,361.0 | 340.0 | 6.94× faster |
| zeros like | 3 elements | 724.8 | 102.2 | 7.09× faster |
| cumsum | 3 elements | 1,053.0 | 146.5 | 7.19× faster |
| argmax | 3 elements | 773.0 | 104.0 | 7.43× faster |
| argmin | 3 elements | 789.0 | 103.0 | 7.66× faster |
| interp.unordered | 1,024 elements | 43,976.6 | 5,702.5 | 7.71× faster |
| argwhere | 3 elements | 1,653.3 | 207.7 | 7.96× faster |
| isposinf | 3 elements | 1,020.5 | 126.5 | 8.07× faster |
| ptp | 3 elements | 1,365.5 | 167.0 | 8.18× faster |
| sum | 1,024 elements | 1,198.1 | 145.3 | 8.25× faster |
| interp.periodic | 3 elements | 5,729.0 | 694.0 | 8.26× faster |
| any | 3 elements | 1,197.5 | 144.0 | 8.32× faster |
| cross | 1,024 × 3 | 16,907.0 | 2,005.6 | 8.43× faster |
| 2D vector squared distance | pre-existing rows | 650.3 | 77.0 | 8.45× faster |
| 3D vector squared distance | pre-existing rows | 653.5 | 76.9 | 8.50× faster |
| squared distance | 3 elements | 660.0 | 76.2 | 8.66× faster |
| roll | 1,024 elements | 4,536.5 | 508.5 | 8.92× faster |
| mean | 1,024 elements | 1,832.0 | 191.5 | 9.57× faster |
| any | 1,024 elements | 1,348.0 | 139.5 | 9.66× faster |
| array equal | 3 elements | 854.5 | 86.0 | 9.94× faster |
| 3D vector length (norm) | pre-existing rows | 793.5 | 78.9 | 10.06× faster |
| 2D vector length (norm) | pre-existing rows | 801.2 | 79.4 | 10.09× faster |
| linalg.norm | 3 elements | 786.3 | 77.9 | 10.09× faster |
| 3D vector distance | pre-existing rows | 1,084.4 | 107.3 | 10.11× faster |
| 2D vector distance | pre-existing rows | 1,096.0 | 107.9 | 10.16× faster |
| amax | 3 elements | 973.9 | 94.6 | 10.29× faster |
| distance | 3 elements | 1,097.0 | 106.5 | 10.30× faster |
| amin | 3 elements | 974.3 | 91.5 | 10.65× faster |
| sum | 3 elements | 1,008.3 | 91.3 | 11.04× faster |
| normalize | 3 elements | 1,224.8 | 109.1 | 11.23× faster |
| random.randint | 3 elements | 2,673.5 | 236.0 | 11.33× faster |
| clip | 3 elements | 1,387.3 | 122.0 | 11.37× faster |
| 3D vector normalization | pre-existing rows | 1,253.8 | 109.6 | 11.44× faster |
| nansum | 1,024 elements | 3,093.5 | 267.0 | 11.59× faster |
| 2D vector normalization | pre-existing rows | 1,273.2 | 109.0 | 11.68× faster |
| linalg.det | 3 × 3 | 1,545.6 | 132.1 | 11.70× faster |
| determinant | 3 × 3 | 1,580.0 | 132.9 | 11.89× faster |
| mean | 3 elements | 1,702.0 | 133.0 | 12.80× faster |
| all | 3 elements | 1,195.1 | 92.2 | 12.96× faster |
| tile | 3 elements | 1,981.0 | 152.0 | 13.03× faster |
| prod | 3 elements | 1,486.0 | 108.0 | 13.76× faster |
| allclose | 1,024 elements | 11,370.5 | 797.5 | 14.26× faster |
| linspace | 3 elements | 2,560.4 | 162.6 | 15.75× faster |
| roll | 3 elements | 4,838.5 | 302.5 | 16.00× faster |
| arctan2 | 1,024 elements | 7,622.6 | 474.2 | 16.07× faster |
| nanmin | 3 elements | 1,642.5 | 92.5 | 17.76× faster |
| nanmax | 3 elements | 1,639.5 | 91.5 | 17.92× faster |
| unique | 3 elements | 5,200.0 | 232.4 | 22.38× faster |
| nansum | 3 elements | 2,261.5 | 91.5 | 24.72× faster |
| isclose | 1,024 elements | 10,185.5 | 380.5 | 26.77× faster |
| allclose | 3 elements | 9,550.0 | 334.0 | 28.59× faster |
| std | 3 elements | 5,213.5 | 171.0 | 30.49× faster |
| isclose | 3 elements | 8,395.5 | 241.5 | 34.76× faster |
| cross | 3 elements | 11,445.0 | 103.2 | 110.90× faster |
| 3D vector cross product | pre-existing rows | 11,685.0 | 104.4 | 111.93× faster |
| coplanar | 4 points | — | 532.8 | — |
| coplanar | 1,024 points | — | 182,920.4 | — |

**Inputs:** `rows` uses pre-existing vectors. `existing` uses a pre-existing
array row with a tuple; `indexed` includes retrieving that row during the
operation. Tuple left/right identifies its operand position.

Small-array cases use three elements; larger cases use 1,024 elements
(or the listed matrix or point dimensions). The 2D NumPy cross product
uses its scalar formula. NumPy distance, squared distance, squared length,
and normalization use equivalent expressions, not built-in functions.
Should-list additions use medians of five 200-call timeit batches;
`fromiter` includes iterator creation. Random streams differ between libraries.
`tolistoftuples` compares with `struct.iter_unpack` directly on NumPy's
contiguous buffer, using three float64 or int64 values per row.
`nvarray` construction is compared with NumPy `zeros`. The tested `empty` arrays
are uninitialized in both libraries. Coplanarity has no NumPy comparison.
Tests use ordinary nonzero inputs; edge-case behavior can differ. Timings
include benchmark invocation overhead and vary between runs.
