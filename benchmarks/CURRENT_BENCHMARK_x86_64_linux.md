# nvarray full benchmark (x86_64, linux)

**2026-12-16 15:08 MST** · **4022 benchmark measurements** · **2011 NumPy comparisons**

nvarray faster than NumPy: **2004/2011**
Median nvarray vs NumPy: **3.24× faster** · Average nvarray vs NumPy: **5.25× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| asarray **NumPy wins** | 3 elements | 82.1 | 87.7 | 1.07× slower |
| asarray **NumPy wins** | 1,024 elements | 82.3 | 87.8 | 1.07× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 83.2 | 87.2 | 1.05× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 82.9 | 86.7 | 1.05× slower |
| Array method: tolist.rows **NumPy wins** | 1,024 × 3 float64 | 69,825.5 | 71,953.5 | 1.03× slower |
| Array protocol: len | 3 int64 elements | 46.9 | 46.9 | same speed |
| Array protocol: len | 1,024 int64 elements | 47.1 | 47.1 | same speed |
| Output reuse: power | 512 × 3, float64 | 25,086.9 | 24,808.3 | 1.01× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 22,590.6 | 21,536.6 | 1.05× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 62,760.8 | 59,472.8 | 1.06× faster |
| Array method: tolist | 1,024 elements | 13,923.2 | 12,878.2 | 1.08× faster |
| divmod | 1,024 elements | 10,168.8 | 9,349.6 | 1.09× faster |
| Array method: tobytes | 1,024 elements | 222.4 | 204.4 | 1.09× faster |
| Array method: tolist | 3 elements | 124.9 | 113.8 | 1.10× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 139.2 | 125.0 | 1.11× faster |
| Array method: transpose | 1,024 elements | 234.0 | 209.0 | 1.12× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 2,697.2 | 2,379.6 | 1.13× faster |
| Arguments: asarray copy | 8 × 3, float64 | 136.7 | 120.3 | 1.14× faster |
| Arguments: asarray copy | 512 × 3, float64 | 136.6 | 119.9 | 1.14× faster |
| Array method: transpose | 3 elements | 240.1 | 208.9 | 1.15× faster |
| Arguments: array copy | 8 × 3, float64 | 139.2 | 120.1 | 1.16× faster |
| Array protocol: reversed | 3 int64 elements | 287.8 | 247.1 | 1.16× faster |
| Arguments: array copy | 512 × 3, float64 | 140.5 | 120.2 | 1.17× faster |
| Array method: tolist.rows | 3 × 3 float64 | 177.6 | 151.3 | 1.17× faster |
| Array method: reshape | 1,024 elements | 208.2 | 177.1 | 1.18× faster |
| Array method: tobytes | 3 elements | 107.6 | 87.7 | 1.23× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 3,078.9 | 2,469.0 | 1.25× faster |
| Output reuse: sqrt | 512 × 3, float64 | 1,583.8 | 1,265.4 | 1.25× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 65,239.3 | 51,843.8 | 1.26× faster |
| Output reuse: floor | 512 × 3, float64 | 760.3 | 595.8 | 1.28× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 58,149.9 | 45,476.7 | 1.28× faster |
| square | 3 elements | 369.2 | 288.2 | 1.28× faster |
| Output reuse: ceil | 512 × 3, float64 | 769.6 | 599.2 | 1.28× faster |
| vector norm: ord=3, axis=0 | 512 elements | 12,521.3 | 9,701.5 | 1.29× faster |
| integer operator.greater equal | 3 elements, int64 | 468.9 | 362.7 | 1.29× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 12,544.4 | 9,586.1 | 1.31× faster |
| Output reuse: square | 8 × 3, float64 | 381.0 | 289.0 | 1.32× faster |
| Array method: reshape | 3 elements | 208.8 | 157.8 | 1.32× faster |
| sqrt | 1,024 elements | 1,145.8 | 856.5 | 1.34× faster |
| Output reuse: trunc | 8 × 3, float64 | 385.8 | 286.7 | 1.35× faster |
| Arguments: astype copy | 8 × 3, float64 | 156.7 | 115.4 | 1.36× faster |
| isfinite | 1,024 elements | 598.7 | 440.8 | 1.36× faster |
| Arguments: astype copy | 512 × 3, float64 | 156.4 | 114.6 | 1.36× faster |
| fmax | 1,024 elements | 693.1 | 505.6 | 1.37× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,615.5 | 1,174.5 | 1.38× faster |
| Array method: ravel | 1,024 elements | 138.3 | 100.2 | 1.38× faster |
| floor | 1,024 elements | 585.9 | 424.3 | 1.38× faster |
| Array method: ravel | 3 elements | 138.5 | 99.6 | 1.39× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,224.0 | 866.5 | 1.41× faster |
| Arguments: bincount weights | 512 elements | 1,039.4 | 734.2 | 1.42× faster |
| fmin | 1,024 elements | 711.2 | 499.5 | 1.42× faster |
| Output reuse: floor divide | 8 × 3, float64 | 798.5 | 560.0 | 1.43× faster |
| fmin.different | 1,024 elements | 650.5 | 456.1 | 1.43× faster |
| Output reuse: negative | 512 × 3, float64 | 672.7 | 469.8 | 1.43× faster |
| Output reuse: sinh | 8 × 3, float64 | 712.3 | 495.7 | 1.44× faster |
| Output reuse: abs | 512 × 3, float64 | 759.7 | 527.0 | 1.44× faster |
| Output reuse: arccos | 8 × 3, float64 | 523.5 | 362.4 | 1.44× faster |
| Output reuse: power | 8 × 3, float64 | 994.4 | 688.3 | 1.44× faster |
| ceil | 1,024 elements | 613.3 | 423.9 | 1.45× faster |
| integer true divide | 1,024 elements, int64 | 2,312.0 | 1,593.0 | 1.45× faster |
| Output reuse: cos | 8 × 3, float64 | 521.4 | 358.6 | 1.45× faster |
| negative | 1,024 elements | 563.7 | 385.5 | 1.46× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,381.5 | 941.0 | 1.47× faster |
| float64 | scalar 1,024 | 132.6 | 90.2 | 1.47× faster |
| float64 | scalar 3 | 132.9 | 90.1 | 1.48× faster |
| Output reuse: divmod | 8 × 3, float64 | 1,319.2 | 894.2 | 1.48× faster |
| sqrt out | 512 elements | 775.9 | 523.0 | 1.48× faster |
| integer divide | 1,024 elements, int64 | 2,318.0 | 1,561.9 | 1.48× faster |
| normalize | 1,024 elements | 2,611.8 | 1,734.5 | 1.51× faster |
| zeros | 1,024 elements | 286.8 | 190.3 | 1.51× faster |
| divide | 1,024 elements | 938.2 | 618.4 | 1.52× faster |
| true divide | 1,024 elements | 941.7 | 620.2 | 1.52× faster |
| Output reuse: isinf | 512 × 3, float64 | 662.2 | 435.8 | 1.52× faster |
| iterable | 3 elements | 128.0 | 84.1 | 1.52× faster |
| Output reuse: tan | 8 × 3, float64 | 543.3 | 356.4 | 1.52× faster |
| subtract | 1,024 elements | 804.1 | 526.5 | 1.53× faster |
| Output reuse: sin | 8 × 3, float64 | 543.0 | 354.6 | 1.53× faster |
| in-place floor divide | 1,024 elements | 2,017.5 | 1,313.0 | 1.54× faster |
| Arguments: empty like shape | 8 × 3, float64 | 386.7 | 251.2 | 1.54× faster |
| less | 1,024 elements | 532.2 | 344.8 | 1.54× faster |
| log | 1,024 elements | 6,095.8 | 3,941.7 | 1.55× faster |
| Output reuse: log | 512 × 3, float64 | 8,811.2 | 5,687.5 | 1.55× faster |
| Output reuse: remainder | 8 × 3, float64 | 778.1 | 499.5 | 1.56× faster |
| iterable | 1,024 elements | 130.7 | 83.8 | 1.56× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 17,106.5 | 10,962.5 | 1.56× faster |
| greater equal | 1,024 elements | 535.8 | 342.3 | 1.57× faster |
| Array protocol: unpickle | 1,024 int64 elements | 3,298.1 | 2,093.9 | 1.58× faster |
| Output reuse: isfinite | 512 × 3, float64 | 682.4 | 432.3 | 1.58× faster |
| nvarray | 3 elements | 169.6 | 107.4 | 1.58× faster |
| integer operator.true divide | 1,024 elements, int64 | 2,433.9 | 1,534.6 | 1.59× faster |
| zeros | 3 elements | 169.7 | 106.8 | 1.59× faster |
| Output reuse: divide | 512 × 3, float64 | 1,671.3 | 1,050.8 | 1.59× faster |
| Output reuse: log | 8 × 3, float64 | 502.9 | 315.6 | 1.59× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 1,849.5 | 1,157.0 | 1.60× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 881.0 | 547.0 | 1.61× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 882.5 | 546.5 | 1.61× faster |
| add | 3 elements | 370.0 | 228.3 | 1.62× faster |
| 2D repeat, axis 0 | 48 × 64, count 2 | 2,278.3 | 1,400.2 | 1.63× faster |
| empty | 3 elements | 167.5 | 102.9 | 1.63× faster |
| Array method: min | 1,024 elements | 728.9 | 444.6 | 1.64× faster |
| greater | 1,024 elements | 566.7 | 344.8 | 1.64× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,556.5 | 943.0 | 1.65× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 1,268.0 | 766.3 | 1.65× faster |
| empty | 1,024 elements | 198.0 | 119.6 | 1.66× faster |
| Output reuse: nanmax across rows | 512 × 64, float64 | 62,307.1 | 37,629.2 | 1.66× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 1,505.0 | 908.0 | 1.66× faster |
| Output reuse: exp | 8 × 3, float64 | 499.2 | 300.9 | 1.66× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 1,557.5 | 938.0 | 1.66× faster |
| Output reuse: rint | 512 × 3, float64 | 734.1 | 441.3 | 1.66× faster |
| not equal | 1,024 elements | 532.7 | 320.0 | 1.66× faster |
| Output reuse: trunc | 512 × 3, float64 | 769.5 | 458.2 | 1.68× faster |
| less equal | 1,024 elements | 538.2 | 320.3 | 1.68× faster |
| array | 3 elements | 319.4 | 189.6 | 1.68× faster |
| Array method: astype | 1,024 elements | 795.8 | 472.0 | 1.69× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,357.5 | 805.0 | 1.69× faster |
| trunc | 1,024 elements | 652.0 | 385.1 | 1.69× faster |
| Arguments: astype dtype | 512 × 3, float64 | 1,103.8 | 650.7 | 1.70× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 1,437.0 | 845.3 | 1.70× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 915.5 | 537.5 | 1.70× faster |
| Arguments: empty like shape | 512 × 3, float64 | 420.0 | 246.4 | 1.70× faster |
| integer negative | 1,024 elements, int64 | 561.4 | 327.4 | 1.71× faster |
| vector norm: ord=2, axis=0 | 512 elements | 2,312.1 | 1,348.2 | 1.71× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,633.0 | 951.0 | 1.72× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,289.0 | 749.0 | 1.72× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,383.5 | 803.0 | 1.72× faster |
| multiply | 3 elements | 369.9 | 214.0 | 1.73× faster |
| ndim | 3 elements | 180.2 | 104.2 | 1.73× faster |
| integer operator.negative | 1,024 elements, int64 | 554.5 | 319.4 | 1.74× faster |
| ndim | 1,024 elements | 179.7 | 103.3 | 1.74× faster |
| Output reuse: right shift | 512 × 3, int64 | 1,198.9 | 686.3 | 1.75× faster |
| equal | 1,024 elements | 549.0 | 314.2 | 1.75× faster |
| Arguments: stack dtype | 512 × 3, float64 | 3,770.0 | 2,151.2 | 1.75× faster |
| exp | 1,024 elements | 6,054.2 | 3,453.8 | 1.75× faster |
| Arguments: round decimals | 8 × 3, float64 | 2,199.0 | 1,252.6 | 1.76× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,322.5 | 1,887.5 | 1.76× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,560.5 | 885.5 | 1.76× faster |
| Output reuse: exp | 512 × 3, float64 | 8,629.6 | 4,894.1 | 1.76× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 875.0 | 496.0 | 1.76× faster |
| rint | 1,024 elements | 617.8 | 349.7 | 1.77× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,315.5 | 744.0 | 1.77× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,360.0 | 766.5 | 1.77× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 16,893.5 | 9,517.5 | 1.77× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,428.5 | 804.0 | 1.78× faster |
| integer subtract | 1,024 elements, int64 | 661.6 | 371.4 | 1.78× faster |
| column stack | 1,024 elements | 2,715.0 | 1,523.4 | 1.78× faster |
| Array method: max | 1,024 elements | 716.5 | 399.8 | 1.79× faster |
| Output reuse: multiply | 512 × 3, float64 | 1,193.6 | 665.9 | 1.79× faster |
| subtract | 3 elements | 368.8 | 205.5 | 1.79× faster |
| Output reuse: signbit | 512 × 3, float64 | 597.9 | 332.3 | 1.80× faster |
| empty like | 3 elements | 282.3 | 156.6 | 1.80× faster |
| isinf | 1,024 elements | 583.4 | 322.6 | 1.81× faster |
| Array method: all | 1,024 elements | 1,245.8 | 686.2 | 1.82× faster |
| fabs | 3 elements | 360.9 | 198.4 | 1.82× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,406.5 | 768.5 | 1.83× faster |
| random.rand | 1,024 elements | 6,188.6 | 3,380.1 | 1.83× faster |
| size | 3 elements | 217.7 | 118.9 | 1.83× faster |
| fromiter | 3 elements | 530.6 | 289.7 | 1.83× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,480.5 | 807.5 | 1.83× faster |
| integer operator.subtract | 1,024 elements, int64 | 674.3 | 366.9 | 1.84× faster |
| Output reuse: arctan | 8 × 3, float64 | 511.2 | 278.0 | 1.84× faster |
| arcsinh | 3 elements | 404.3 | 219.5 | 1.84× faster |
| where | 1,024 elements | 1,726.2 | 935.9 | 1.84× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 2,185.5 | 1,183.0 | 1.85× faster |
| Output reuse: arcsin | 8 × 3, float64 | 522.2 | 282.6 | 1.85× faster |
| integer multiply | 1,024 elements, int64 | 694.1 | 375.3 | 1.85× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,266.0 | 684.5 | 1.85× faster |
| 3D vector addition | pre-existing rows | 399.2 | 215.1 | 1.86× faster |
| Array protocol: unpickle | 3 int64 elements | 2,896.5 | 1,560.2 | 1.86× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 17,399.0 | 9,367.0 | 1.86× faster |
| signbit | 1,024 elements | 538.1 | 289.6 | 1.86× faster |
| 2D vector addition | pre-existing rows | 398.6 | 214.0 | 1.86× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 943.2 | 505.5 | 1.87× faster |
| sinh | 3 elements | 400.3 | 214.3 | 1.87× faster |
| Output reuse: log2 | 8 × 3, float64 | 533.2 | 284.3 | 1.88× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 25,499.8 | 13,582.6 | 1.88× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 3,750.0 | 1,990.0 | 1.88× faster |
| integer operator.add | 1,024 elements, int64 | 706.1 | 374.6 | 1.88× faster |
| frombuffer.writable | 1,024 elements | 237.1 | 125.3 | 1.89× faster |
| Output reuse: log1p | 8 × 3, float64 | 561.5 | 296.4 | 1.89× faster |
| Arguments: fromiter count | 8 Python integers | 717.7 | 378.3 | 1.90× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 942.5 | 496.0 | 1.90× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 967.0 | 508.5 | 1.90× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,426.5 | 750.0 | 1.90× faster |
| size | 1,024 elements | 225.1 | 118.3 | 1.90× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 8,968.0 | 4,707.0 | 1.91× faster |
| nvarray | 1,024 elements | 322.8 | 169.3 | 1.91× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 2,310.0 | 1,209.0 | 1.91× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 3,810.0 | 1,994.0 | 1.91× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,495.0 | 781.5 | 1.91× faster |
| integer add | 3 elements, int64 | 363.0 | 189.5 | 1.92× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 9,195.0 | 4,799.0 | 1.92× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,295.0 | 675.0 | 1.92× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 779.8 | 406.2 | 1.92× faster |
| Output reuse: subtract | 512 × 3, float64 | 1,197.4 | 622.9 | 1.92× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 25,778.0 | 13,393.6 | 1.92× faster |
| squeeze | 1 × 16 × 64 | 284.7 | 147.4 | 1.93× faster |
| integer maximum | 1,024 elements, int64 | 696.1 | 360.1 | 1.93× faster |
| logical xor | 3 elements | 370.8 | 191.7 | 1.93× faster |
| 3D vector subtraction | pre-existing rows | 395.7 | 204.2 | 1.94× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,448.5 | 747.0 | 1.94× faster |
| log1p | 3 elements | 381.3 | 196.4 | 1.94× faster |
| log10 | 3 elements | 381.6 | 196.5 | 1.94× faster |
| 2D vector subtraction | pre-existing rows | 395.1 | 203.4 | 1.94× faster |
| 3D vector component-wise multiplication | pre-existing rows | 400.0 | 205.9 | 1.94× faster |
| expm1 | 3 elements | 377.1 | 193.9 | 1.94× faster |
| 2D vector component-wise multiplication | pre-existing rows | 398.7 | 204.8 | 1.95× faster |
| frombuffer.writable | 3 elements | 245.5 | 126.1 | 1.95× faster |
| add | 1,024 elements | 619.5 | 318.2 | 1.95× faster |
| Output reuse: expm1 | 8 × 3, float64 | 544.4 | 279.1 | 1.95× faster |
| Output reuse: degrees | 8 × 3, float64 | 396.0 | 203.0 | 1.95× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 26,472.2 | 13,558.9 | 1.95× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 2,266.0 | 1,160.5 | 1.95× faster |
| integer less | 1,024 elements, int64 | 649.2 | 332.3 | 1.95× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,202.0 | 611.5 | 1.97× faster |
| integer less equal | 1,024 elements, int64 | 651.7 | 331.5 | 1.97× faster |
| Output reuse: divide | 8 × 3, float64 | 596.1 | 303.1 | 1.97× faster |
| concatenate | 1,024 elements | 1,040.3 | 528.4 | 1.97× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,362.5 | 692.0 | 1.97× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,038.0 | 2,048.0 | 1.97× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,086.0 | 550.5 | 1.97× faster |
| integer greater equal | 1,024 elements, int64 | 656.4 | 332.4 | 1.97× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 907.5 | 459.5 | 1.97× faster |
| log | 3 elements | 372.4 | 188.3 | 1.98× faster |
| Array method: copy | 3 elements | 242.0 | 122.3 | 1.98× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 3,158.0 | 1,595.0 | 1.98× faster |
| arctan2 | 3 elements | 402.8 | 203.2 | 1.98× faster |
| integer greater | 1,024 elements, int64 | 656.6 | 331.0 | 1.98× faster |
| log2 | 3 elements | 376.3 | 189.6 | 1.98× faster |
| sin out | 8 elements | 425.1 | 214.1 | 1.99× faster |
| logical or | 3 elements | 378.0 | 190.1 | 1.99× faster |
| Array protocol: pickle | 1,024 int64 elements | 4,612.0 | 2,319.2 | 1.99× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,077.5 | 2,048.5 | 1.99× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,107.0 | 556.0 | 1.99× faster |
| Output reuse: left shift | 512 × 3, int64 | 1,080.6 | 542.6 | 1.99× faster |
| arcsin | 3 elements | 373.6 | 187.3 | 1.99× faster |
| absolute | 1,024 elements | 592.9 | 297.2 | 1.99× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,119.0 | 560.0 | 2.00× faster |
| integer multiply | 3 elements, int64 | 363.5 | 181.9 | 2.00× faster |
| arctan | 3 elements | 375.3 | 187.8 | 2.00× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 529.6 | 264.9 | 2.00× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 1,387.5 | 693.2 | 2.00× faster |
| abs | 1,024 elements | 597.5 | 298.5 | 2.00× faster |
| empty like | 1,024 elements | 312.6 | 156.1 | 2.00× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 3,472.5 | 1,730.5 | 2.01× faster |
| Array method: flatten | 3 elements | 246.9 | 123.0 | 2.01× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,106.0 | 550.0 | 2.01× faster |
| exp | 3 elements | 373.4 | 185.6 | 2.01× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 1,026.0 | 508.5 | 2.02× faster |
| Output reuse: greater equal | 512 × 3, float64 | 811.1 | 401.8 | 2.02× faster |
| Output reuse: greater | 512 × 3, float64 | 809.3 | 400.8 | 2.02× faster |
| integer remainder | 3 elements, int64 | 383.8 | 189.5 | 2.03× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,098.0 | 542.0 | 2.03× faster |
| integer mod | 3 elements, int64 | 383.7 | 189.4 | 2.03× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 650.5 | 321.0 | 2.03× faster |
| cumprod | 1,024 elements | 5,179.6 | 2,555.4 | 2.03× faster |
| deg2rad | 3 elements | 327.4 | 161.5 | 2.03× faster |
| radians | 3 elements | 328.0 | 161.7 | 2.03× faster |
| operator.divmod | 3 elements | 952.4 | 469.3 | 2.03× faster |
| integer minimum | 1,024 elements, int64 | 685.9 | 337.6 | 2.03× faster |
| Output reuse: add | 8 × 3, float64 | 604.9 | 297.2 | 2.04× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,613.0 | 791.5 | 2.04× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 994.5 | 487.0 | 2.04× faster |
| integer floor divide | 3 elements, int64 | 384.4 | 188.1 | 2.04× faster |
| Arguments: tobytes order | 512 × 3, float64 | 951.3 | 463.3 | 2.05× faster |
| integer operator.multiply | 1,024 elements, int64 | 752.2 | 366.2 | 2.05× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,129.0 | 549.5 | 2.05× faster |
| interp.periodic | 1,024 elements | 37,877.6 | 18,403.5 | 2.06× faster |
| squared distance | 1,024 elements | 1,463.8 | 711.1 | 2.06× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,115.0 | 541.5 | 2.06× faster |
| Output reuse: radians | 8 × 3, float64 | 396.7 | 192.5 | 2.06× faster |
| integer operator.greater | 1,024 elements, int64 | 680.4 | 330.1 | 2.06× faster |
| integer operator.less equal | 1,024 elements, int64 | 680.3 | 329.5 | 2.06× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,750.5 | 845.5 | 2.07× faster |
| integer operator.less | 1,024 elements, int64 | 677.5 | 327.2 | 2.07× faster |
| Output reuse: log10 | 8 × 3, float64 | 590.5 | 284.9 | 2.07× faster |
| Output reuse: nanmin across rows | 512 × 64, float64 | 62,321.0 | 30,066.4 | 2.07× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 2,059.5 | 993.0 | 2.07× faster |
| where(condition): 1d | 8 elements | 373.1 | 179.7 | 2.08× faster |
| integer divmod | 3 elements, int64 | 934.6 | 449.7 | 2.08× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,617.0 | 778.0 | 2.08× faster |
| Output reuse: add | 512 × 3, float64 | 1,184.7 | 570.0 | 2.08× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,297.0 | 624.0 | 2.08× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,142.5 | 548.0 | 2.08× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 2,385.6 | 1,142.9 | 2.09× faster |
| 2D tile | 48 × 64, reps (2, 3) | 8,907.7 | 4,267.4 | 2.09× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,121.0 | 537.0 | 2.09× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,311.0 | 628.0 | 2.09× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,876.4 | 897.3 | 2.09× faster |
| right shift | 3 elements | 363.0 | 173.4 | 2.09× faster |
| Output reuse: subtract | 8 × 3, float64 | 607.1 | 290.0 | 2.09× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 553.0 | 263.7 | 2.10× faster |
| Output reuse: multiply | 8 × 3, float64 | 605.8 | 288.3 | 2.10× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 916.5 | 435.5 | 2.10× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,162.0 | 552.0 | 2.11× faster |
| integer subtract | 3 elements, int64 | 362.3 | 172.0 | 2.11× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,170.5 | 555.5 | 2.11× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,628.0 | 772.5 | 2.11× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,227.5 | 1,530.0 | 2.11× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 1,101.0 | 520.5 | 2.12× faster |
| integer equal | 1,024 elements, int64 | 579.1 | 273.4 | 2.12× faster |
| integer add | 1,024 elements, int64 | 679.8 | 320.6 | 2.12× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 1,379.5 | 650.5 | 2.12× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,351.0 | 637.0 | 2.12× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 946.0 | 446.0 | 2.12× faster |
| Array method: copy | 1,024 elements | 412.3 | 194.2 | 2.12× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,159.5 | 546.0 | 2.12× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,458.5 | 686.0 | 2.13× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 3,716.0 | 1,745.0 | 2.13× faster |
| rad2deg | 3 elements | 327.5 | 153.7 | 2.13× faster |
| Array method: astype | 3 elements | 309.3 | 145.1 | 2.13× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 3,243.5 | 1,516.0 | 2.14× faster |
| Arguments: transpose axes | 8 × 3, float64 | 462.8 | 216.3 | 2.14× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,256.5 | 1,519.5 | 2.14× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 467.6 | 218.0 | 2.14× faster |
| Array method: flatten | 1,024 elements | 413.6 | 192.8 | 2.15× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 3,290.5 | 1,533.5 | 2.15× faster |
| degrees | 3 elements | 329.2 | 153.2 | 2.15× faster |
| Output reuse: clip | 512 × 3, float64 | 3,050.2 | 1,417.9 | 2.15× faster |
| Arguments: transpose axes | 512 × 3, float64 | 463.9 | 215.2 | 2.16× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 3,281.0 | 1,522.0 | 2.16× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,177.0 | 544.5 | 2.16× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 454.0 | 210.0 | 2.16× faster |
| power | 1,024 elements | 16,686.4 | 7,716.8 | 2.16× faster |
| Output reuse: invert | 512 × 3, int64 | 702.0 | 324.1 | 2.17× faster |
| pow | 1,024 elements | 16,714.7 | 7,716.0 | 2.17× faster |
| Output reuse: square | 512 × 3, float64 | 763.4 | 351.8 | 2.17× faster |
| floor divide | 1,024 elements | 8,995.9 | 4,140.7 | 2.17× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,846.5 | 1,309.5 | 2.17× faster |
| integer power | 3 elements, int64 | 364.1 | 167.3 | 2.18× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,245.5 | 572.0 | 2.18× faster |
| left shift | 3 elements | 369.0 | 169.4 | 2.18× faster |
| integer pow | 3 elements, int64 | 363.7 | 166.9 | 2.18× faster |
| Output reuse: concatenate | 8 × 3, float64 | 844.4 | 386.5 | 2.18× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,325.5 | 606.5 | 2.19× faster |
| trunc | 3 elements | 373.4 | 170.8 | 2.19× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,043.5 | 477.0 | 2.19× faster |
| where(condition): 1d | 512 elements | 1,458.1 | 666.1 | 2.19× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,248.0 | 570.0 | 2.19× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,338.5 | 610.5 | 2.19× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,212.0 | 552.0 | 2.20× faster |
| rint | 3 elements | 358.0 | 163.0 | 2.20× faster |
| frombuffer | 1,024 elements | 251.0 | 114.2 | 2.20× faster |
| diff | 1,024 elements | 2,215.8 | 1,008.1 | 2.20× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,251.0 | 568.5 | 2.20× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,805.5 | 1,729.0 | 2.20× faster |
| Output reuse: less equal | 512 × 3, float64 | 786.3 | 357.0 | 2.20× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,320.5 | 599.5 | 2.20× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,860.5 | 1,752.0 | 2.20× faster |
| Output reuse: not equal | 512 × 3, float64 | 786.2 | 356.2 | 2.21× faster |
| arcsinh | 1,024 elements | 17,016.0 | 7,708.7 | 2.21× faster |
| Output reuse: less | 512 × 3, float64 | 792.2 | 358.8 | 2.21× faster |
| hypot | 3 elements | 376.6 | 170.5 | 2.21× faster |
| searchsorted | 1,024 elements | 13,563.5 | 6,131.3 | 2.21× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 468.6 | 211.7 | 2.21× faster |
| integer operator.remainder | 3 elements, int64 | 406.1 | 183.4 | 2.21× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 50,078.5 | 22,608.0 | 2.22× faster |
| Arguments: bincount weights | 8 elements | 500.9 | 225.9 | 2.22× faster |
| Output reuse: equal | 512 × 3, float64 | 791.5 | 356.9 | 2.22× faster |
| signbit | 3 elements | 367.7 | 165.8 | 2.22× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,203.5 | 542.5 | 2.22× faster |
| bitwise not | 3 elements | 330.5 | 148.7 | 2.22× faster |
| invert | 3 elements | 330.3 | 148.6 | 2.22× faster |
| Output reuse: concatenate | 512 × 3, float64 | 5,471.8 | 2,461.7 | 2.22× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,369.0 | 1,514.5 | 2.22× faster |
| frombuffer | 3 elements | 253.9 | 114.1 | 2.23× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,387.0 | 1,522.0 | 2.23× faster |
| Arguments: interp period | 512 elements | 16,376.6 | 7,350.8 | 2.23× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,219.0 | 547.0 | 2.23× faster |
| random.uniform | 1,024 elements | 7,774.0 | 3,487.5 | 2.23× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 1,054.0 | 472.5 | 2.23× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,811.5 | 1,260.0 | 2.23× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 985.5 | 441.5 | 2.23× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 377.1 | 168.9 | 2.23× faster |
| copy | 3 elements | 427.0 | 191.2 | 2.23× faster |
| argmax | 1,024 elements | 1,133.5 | 507.3 | 2.23× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 4,428.0 | 1,980.0 | 2.24× faster |
| bitwise and | 3 elements | 367.6 | 164.3 | 2.24× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,215.0 | 543.0 | 2.24× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,269.0 | 1,907.0 | 2.24× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 50,486.5 | 22,493.0 | 2.24× faster |
| bitwise or | 3 elements | 368.1 | 163.9 | 2.25× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,267.0 | 563.5 | 2.25× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 1,097.2 | 487.6 | 2.25× faster |
| bitwise xor | 3 elements | 364.5 | 161.9 | 2.25× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,206.0 | 535.5 | 2.25× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 456.5 | 202.5 | 2.25× faster |
| floor | 3 elements | 339.4 | 150.3 | 2.26× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 957.0 | 423.5 | 2.26× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 19,038.0 | 8,423.0 | 2.26× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,253.5 | 554.5 | 2.26× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,224.5 | 541.5 | 2.26× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 4,450.5 | 1,965.5 | 2.26× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 18,775.5 | 8,290.0 | 2.26× faster |
| integer not equal | 1,024 elements, int64 | 614.6 | 271.2 | 2.27× faster |
| operator.xor | 1,024 elements | 655.4 | 289.0 | 2.27× faster |
| Arguments: diff order axis | 512 × 3, float64 | 9,168.4 | 4,038.4 | 2.27× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 17,830.0 | 7,848.5 | 2.27× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,769.0 | 1,657.0 | 2.27× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 16,633.5 | 7,307.0 | 2.28× faster |
| ceil | 3 elements | 340.5 | 149.5 | 2.28× faster |
| integer operator.equal | 1,024 elements, int64 | 612.8 | 269.0 | 2.28× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 16,960.0 | 7,443.5 | 2.28× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 3,168.5 | 1,388.5 | 2.28× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,276.0 | 559.0 | 2.28× faster |
| bitwise xor | 1,024 elements | 677.6 | 296.6 | 2.28× faster |
| copysign | 3 elements | 395.7 | 173.2 | 2.28× faster |
| integer operator.add | 3 elements, int64 | 393.6 | 172.2 | 2.29× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 1,211.5 | 530.0 | 2.29× faster |
| integer operator.subtract | 3 elements, int64 | 390.9 | 170.8 | 2.29× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,189.5 | 519.0 | 2.29× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 17,312.0 | 7,537.5 | 2.30× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,729.0 | 1,621.0 | 2.30× faster |
| concatenate | 3 elements | 613.0 | 266.4 | 2.30× faster |
| Output reuse: logical not | 8 × 3, float64 | 399.8 | 173.5 | 2.30× faster |
| copysign | 1,024 elements | 1,246.7 | 541.0 | 2.30× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,198.5 | 520.0 | 2.30× faster |
| Arguments: take clip | 512 × 3, float64 | 2,462.2 | 1,067.3 | 2.31× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,156.0 | 1,368.0 | 2.31× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,444.0 | 625.5 | 2.31× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,346.5 | 1,882.5 | 2.31× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 690.1 | 298.6 | 2.31× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,229.0 | 531.5 | 2.31× faster |
| integer operator.multiply | 3 elements, int64 | 393.6 | 170.1 | 2.31× faster |
| sqrt out | 8 elements | 367.3 | 158.7 | 2.31× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,886.0 | 1,679.0 | 2.31× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 866.0 | 374.0 | 2.32× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,271.0 | 1,411.0 | 2.32× faster |
| 2D repeat, axis 0 | 8 × 12, count 2 | 953.7 | 411.2 | 2.32× faster |
| Output reuse: vecdot | 8 × 3, float64 | 861.8 | 371.4 | 2.32× faster |
| minimum | 3 elements | 381.9 | 164.3 | 2.32× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 451.0 | 194.0 | 2.32× faster |
| Array protocol: pickle | 3 int64 elements | 4,255.6 | 1,829.1 | 2.33× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 25,460.0 | 10,933.0 | 2.33× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,277.5 | 548.5 | 2.33× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,810.5 | 777.0 | 2.33× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,199.0 | 514.5 | 2.33× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 18,757.5 | 8,045.5 | 2.33× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,219.5 | 523.0 | 2.33× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 16,907.0 | 7,248.0 | 2.33× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 693.5 | 297.1 | 2.33× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 26,462.7 | 11,303.6 | 2.34× faster |
| transpose | 16 × 64 | 361.1 | 154.2 | 2.34× faster |
| tan | 3 elements | 342.0 | 146.0 | 2.34× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 18,378.5 | 7,839.0 | 2.34× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 18,296.5 | 7,801.0 | 2.35× faster |
| 3D vector component-wise division | pre-existing rows | 386.2 | 164.5 | 2.35× faster |
| Output reuse: isnan | 512 × 3, float64 | 635.6 | 270.7 | 2.35× faster |
| cos | 3 elements | 342.7 | 145.7 | 2.35× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 891.5 | 379.0 | 2.35× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 456.5 | 194.0 | 2.35× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,196.5 | 1,782.0 | 2.35× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,753.0 | 1,593.0 | 2.36× faster |
| nonzero | 3 elements | 500.7 | 212.5 | 2.36× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,149.5 | 1,759.0 | 2.36× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,210.0 | 512.5 | 2.36× faster |
| isnan | 1,024 elements | 563.4 | 238.3 | 2.36× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 940.0 | 397.5 | 2.36× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,595.5 | 674.5 | 2.37× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 2,201.2 | 929.9 | 2.37× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,342.5 | 567.0 | 2.37× faster |
| isnan | 3 elements | 377.7 | 159.3 | 2.37× faster |
| bincount | 3 elements | 352.0 | 148.4 | 2.37× faster |
| atleast 1d | 1,024 elements | 245.0 | 103.2 | 2.37× faster |
| bitwise and | 1,024 elements | 700.6 | 295.0 | 2.37× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 26,078.0 | 10,979.5 | 2.38× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,299.5 | 546.5 | 2.38× faster |
| 2D vector component-wise division | pre-existing rows | 385.5 | 162.0 | 2.38× faster |
| sin | 3 elements | 342.6 | 143.9 | 2.38× faster |
| atleast 1d | 3 elements | 245.8 | 103.2 | 2.38× faster |
| Output reuse: sign | 8 × 3, float64 | 401.8 | 168.6 | 2.38× faster |
| logical and | 3 elements | 379.2 | 158.9 | 2.39× faster |
| integer operator.not equal | 1,024 elements, int64 | 636.6 | 266.6 | 2.39× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 18,908.5 | 7,915.0 | 2.39× faster |
| where(condition): 2d | 8 × 2 | 642.9 | 269.0 | 2.39× faster |
| arcsin | 1,024 elements | 6,250.3 | 2,614.2 | 2.39× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 1,447.2 | 605.0 | 2.39× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,813.5 | 2,012.0 | 2.39× faster |
| isscalar | 1,024 elements | 677.5 | 283.1 | 2.39× faster |
| operator.floordiv | 3 elements | 413.3 | 172.7 | 2.39× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 465.5 | 194.5 | 2.39× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,221.0 | 1,345.5 | 2.39× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,424.5 | 594.0 | 2.40× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,846.0 | 2,020.0 | 2.40× faster |
| atleast 2d | 3 elements | 465.0 | 193.7 | 2.40× faster |
| atleast 2d | 1,024 elements | 465.3 | 193.8 | 2.40× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 17,799.5 | 7,412.0 | 2.40× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 3,605.5 | 1,499.5 | 2.40× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,229.0 | 511.0 | 2.41× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,066.0 | 1,688.5 | 2.41× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 471.0 | 195.5 | 2.41× faster |
| integer less | 3 elements, int64 | 366.4 | 152.0 | 2.41× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,052.9 | 436.6 | 2.41× faster |
| integer equal | 3 elements, int64 | 366.6 | 152.0 | 2.41× faster |
| integer less equal | 3 elements, int64 | 365.6 | 151.5 | 2.41× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,233.0 | 510.5 | 2.42× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 19,520.0 | 8,081.5 | 2.42× faster |
| reshape | 1,024 elements | 661.9 | 274.0 | 2.42× faster |
| Arguments: astype dtype | 8 × 3, float64 | 393.9 | 163.0 | 2.42× faster |
| isinf | 3 elements | 377.3 | 156.0 | 2.42× faster |
| maximum | 3 elements | 381.4 | 157.6 | 2.42× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 860.0 | 355.0 | 2.42× faster |
| isscalar | 3 elements | 677.4 | 279.6 | 2.42× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 4,826.5 | 1,991.0 | 2.42× faster |
| isfinite | 3 elements | 377.7 | 155.7 | 2.43× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 2,398.7 | 988.8 | 2.43× faster |
| Output reuse: rint | 8 × 3, float64 | 370.3 | 152.6 | 2.43× faster |
| operator.right shift | 3 elements | 393.6 | 162.2 | 2.43× faster |
| divmod | 3 elements | 938.8 | 386.8 | 2.43× faster |
| copy | 1,024 elements | 658.0 | 271.1 | 2.43× faster |
| arccos | 3 elements | 337.7 | 139.0 | 2.43× faster |
| vstack | 1,024 elements | 2,428.8 | 999.5 | 2.43× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,289.5 | 530.0 | 2.43× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,269.0 | 1,343.5 | 2.43× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,276.0 | 524.0 | 2.44× faster |
| integer absolute | 1,024 elements, int64 | 629.4 | 258.3 | 2.44× faster |
| transpose | 1 × 3 | 359.3 | 147.4 | 2.44× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 18,324.5 | 7,517.0 | 2.44× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 25,773.0 | 10,561.5 | 2.44× faster |
| integer abs | 1,024 elements, int64 | 631.2 | 258.6 | 2.44× faster |
| integer greater | 3 elements, int64 | 369.0 | 151.0 | 2.44× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,204.5 | 1,720.0 | 2.44× faster |
| not equal | 3 elements | 377.8 | 154.5 | 2.45× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,810.1 | 740.2 | 2.45× faster |
| Output reuse: ceil | 8 × 3, float64 | 383.9 | 156.9 | 2.45× faster |
| integer greater equal | 3 elements, int64 | 367.8 | 150.3 | 2.45× faster |
| bitwise or | 1,024 elements | 686.7 | 280.6 | 2.45× faster |
| less equal | 3 elements | 378.4 | 154.6 | 2.45× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 1,023.0 | 417.5 | 2.45× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 1,310.5 | 534.5 | 2.45× faster |
| operator.left shift | 3 elements | 397.8 | 162.0 | 2.46× faster |
| integer operator.absolute | 1,024 elements, int64 | 620.3 | 252.6 | 2.46× faster |
| unique: return counts | 512 elements | 11,938.5 | 4,860.5 | 2.46× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 25,475.5 | 10,360.5 | 2.46× faster |
| integer operator.greater equal | 1,024 elements, int64 | 821.4 | 334.0 | 2.46× faster |
| maximum | 1,024 elements | 685.2 | 278.5 | 2.46× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 18,741.0 | 7,615.0 | 2.46× faster |
| integer operator.power | 3 elements, int64 | 387.4 | 157.4 | 2.46× faster |
| integer not equal | 3 elements, int64 | 369.7 | 150.2 | 2.46× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 874.8 | 355.4 | 2.46× faster |
| shape | 3 elements | 205.6 | 83.5 | 2.46× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 19,566.0 | 7,944.5 | 2.46× faster |
| equal | 3 elements | 379.5 | 154.0 | 2.46× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 614.4 | 249.3 | 2.46× faster |
| bitwise invert | 3 elements | 330.4 | 133.8 | 2.47× faster |
| less | 3 elements | 379.4 | 153.6 | 2.47× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 18,779.5 | 7,601.5 | 2.47× faster |
| unravel index | 3 elements | 780.0 | 315.1 | 2.48× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,013.0 | 409.0 | 2.48× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,290.0 | 1,328.0 | 2.48× faster |
| Arguments: stack dtype | 8 × 3, float64 | 2,149.1 | 866.9 | 2.48× faster |
| logical and | 1,024 elements | 1,593.5 | 642.3 | 2.48× faster |
| Output reuse: arcsin | 512 × 3, float64 | 9,227.1 | 3,719.2 | 2.48× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,249.5 | 503.5 | 2.48× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 901.0 | 363.0 | 2.48× faster |
| greater equal | 3 elements | 379.3 | 152.8 | 2.48× faster |
| in-place right shift | 1,024 elements | 1,268.5 | 511.0 | 2.48× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 18,565.0 | 7,474.5 | 2.48× faster |
| shape | 1,024 elements | 205.8 | 82.8 | 2.49× faster |
| Output reuse: floor | 8 × 3, float64 | 384.4 | 154.4 | 2.49× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,359.5 | 546.0 | 2.49× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,231.5 | 494.0 | 2.49× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,029.5 | 412.5 | 2.50× faster |
| integer minimum | 3 elements, int64 | 371.0 | 148.6 | 2.50× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 4,960.5 | 1,985.5 | 2.50× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,285.5 | 514.5 | 2.50× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 18,585.5 | 7,434.0 | 2.50× faster |
| Output reuse: sqrt | 8 × 3, float64 | 374.1 | 149.6 | 2.50× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 25,990.0 | 10,390.0 | 2.50× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,016.0 | 406.0 | 2.50× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,032.5 | 412.5 | 2.50× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,255.5 | 501.5 | 2.50× faster |
| integer negative | 3 elements, int64 | 338.3 | 135.1 | 2.50× faster |
| result type | 1,024 elements | 183.6 | 73.3 | 2.50× faster |
| diagonal | 1 × 3 | 602.2 | 240.2 | 2.51× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 25,048.5 | 9,986.5 | 2.51× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 878.0 | 350.0 | 2.51× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 5,039.0 | 2,008.5 | 2.51× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 25,062.0 | 9,988.5 | 2.51× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 25,786.0 | 10,267.0 | 2.51× faster |
| arctan | 1,024 elements | 6,226.8 | 2,477.0 | 2.51× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,032.0 | 410.5 | 2.51× faster |
| power | 3 elements | 411.1 | 163.5 | 2.51× faster |
| pow | 3 elements | 411.2 | 163.1 | 2.52× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 12,744.0 | 5,054.5 | 2.52× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 903.0 | 358.0 | 2.52× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,132.0 | 1,241.5 | 2.52× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,029.5 | 408.0 | 2.52× faster |
| result type | 3 elements | 184.0 | 72.9 | 2.52× faster |
| greater | 3 elements | 391.0 | 154.9 | 2.52× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,275.0 | 1,693.5 | 2.52× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 1,022.5 | 404.5 | 2.53× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 17,419.5 | 6,889.0 | 2.53× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,349.0 | 2,112.5 | 2.53× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 3,833.0 | 1,512.0 | 2.54× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,323.5 | 522.0 | 2.54× faster |
| interp.unordered | 3 elements | 792.4 | 311.9 | 2.54× faster |
| minimum | 1,024 elements | 689.8 | 271.4 | 2.54× faster |
| square | 1,024 elements | 634.0 | 249.4 | 2.54× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,248.0 | 490.5 | 2.54× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,111.0 | 1,222.5 | 2.54× faster |
| sign | 3 elements | 342.3 | 134.5 | 2.54× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,300.5 | 511.0 | 2.55× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,328.5 | 2,093.5 | 2.55× faster |
| log1p | 1,024 elements | 8,365.6 | 3,285.7 | 2.55× faster |
| operator.xor | 3 elements | 395.7 | 155.3 | 2.55× faster |
| diagonal | 32 × 32 | 610.9 | 239.6 | 2.55× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,976.5 | 774.5 | 2.55× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,234.0 | 483.5 | 2.55× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,263.5 | 495.0 | 2.55× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,275.5 | 499.5 | 2.55× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,017.5 | 398.0 | 2.56× faster |
| integer maximum | 3 elements, int64 | 371.7 | 145.3 | 2.56× faster |
| invert | 1,024 elements | 522.9 | 204.4 | 2.56× faster |
| integer abs | 3 elements, int64 | 334.5 | 130.7 | 2.56× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 3,967.0 | 1,550.0 | 2.56× faster |
| Output reuse: invert | 8 × 3, int64 | 373.0 | 145.7 | 2.56× faster |
| integer absolute | 3 elements, int64 | 334.7 | 130.6 | 2.56× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 668.5 | 260.5 | 2.57× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 4,350.5 | 1,695.0 | 2.57× faster |
| 2D tile | 2 × 3, reps (2, 2) | 2,687.2 | 1,046.5 | 2.57× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,467.5 | 571.5 | 2.57× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 23,247.0 | 9,045.5 | 2.57× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,423.0 | 2,109.0 | 2.57× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,279.5 | 497.5 | 2.57× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,023.0 | 397.5 | 2.57× faster |
| integer operator.bitwise and | 3 elements, int64 | 397.8 | 154.5 | 2.57× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 970.1 | 376.7 | 2.58× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,297.5 | 2,055.5 | 2.58× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 665.0 | 258.0 | 2.58× faster |
| Output reuse: hypot | 8 × 3, float64 | 772.6 | 299.7 | 2.58× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,219.5 | 1,248.5 | 2.58× faster |
| fmax | 3 elements | 433.8 | 168.2 | 2.58× faster |
| integer operator.bitwise or | 3 elements, int64 | 397.3 | 154.0 | 2.58× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 3,814.5 | 1,476.0 | 2.58× faster |
| Output reuse: abs | 8 × 3, float64 | 387.0 | 149.7 | 2.59× faster |
| Output reuse: negative | 8 × 3, float64 | 388.3 | 150.2 | 2.59× faster |
| flip | 1,024 elements | 408.4 | 157.9 | 2.59× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,375.0 | 531.5 | 2.59× faster |
| Output reuse: signbit | 8 × 3, float64 | 378.8 | 146.4 | 2.59× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 1,007.5 | 389.0 | 2.59× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 3,318.0 | 1,280.5 | 2.59× faster |
| arccos | 1,024 elements | 6,317.8 | 2,435.8 | 2.59× faster |
| matmul | 1,024 elements | 859.1 | 331.2 | 2.59× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 17,956.0 | 6,916.5 | 2.60× faster |
| multiply | 1,024 elements | 768.6 | 295.8 | 2.60× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 729.0 | 280.5 | 2.60× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,489.5 | 573.0 | 2.60× faster |
| fmin | 3 elements | 427.3 | 164.3 | 2.60× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,227.5 | 1,240.5 | 2.60× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,062.0 | 408.0 | 2.60× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,011.5 | 388.5 | 2.60× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 5,079.5 | 1,949.0 | 2.61× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 21,202.0 | 8,131.5 | 2.61× faster |
| logical xor | 1,024 elements | 1,591.4 | 610.1 | 2.61× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 2,002.5 | 767.5 | 2.61× faster |
| dot | 1,024 elements | 616.9 | 236.0 | 2.61× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,269.0 | 1,249.0 | 2.62× faster |
| interp | 3 elements | 792.0 | 302.6 | 2.62× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,467.5 | 1,324.5 | 2.62× faster |
| Output reuse: positive | 8 × 3, float64 | 384.2 | 146.7 | 2.62× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,203.0 | 459.0 | 2.62× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 4,333.0 | 1,651.5 | 2.62× faster |
| Arguments: round decimals | 512 × 3, float64 | 3,867.2 | 1,473.2 | 2.63× faster |
| Output reuse: isfinite | 8 × 3, float64 | 393.8 | 149.8 | 2.63× faster |
| integer true divide | 3 elements, int64 | 804.7 | 306.1 | 2.63× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,264.5 | 481.0 | 2.63× faster |
| log2 | 1,024 elements | 7,396.9 | 2,812.1 | 2.63× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,016.5 | 386.0 | 2.63× faster |
| Output reuse: arctan | 512 × 3, float64 | 9,098.3 | 3,453.8 | 2.63× faster |
| integer operator.not equal | 3 elements, int64 | 398.1 | 151.1 | 2.63× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 25,210.0 | 9,568.5 | 2.63× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1,233.5 | 468.0 | 2.64× faster |
| Output reuse: fabs | 8 × 3, float64 | 396.0 | 150.2 | 2.64× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 18,793.5 | 7,125.5 | 2.64× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,404.5 | 532.5 | 2.64× faster |
| frombuffer.offset | 1,024 elements | 481.2 | 182.4 | 2.64× faster |
| left shift | 1,024 elements | 668.6 | 253.2 | 2.64× faster |
| integer divide | 3 elements, int64 | 802.7 | 303.9 | 2.64× faster |
| column stack | 3 elements | 1,585.1 | 599.3 | 2.64× faster |
| Arguments: stack axis | 8 × 3, float64 | 2,237.0 | 845.3 | 2.65× faster |
| arange | 3 elements | 354.3 | 133.8 | 2.65× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,595.0 | 1,356.0 | 2.65× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,346.0 | 507.0 | 2.65× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 993.5 | 374.0 | 2.66× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 24,628.0 | 9,267.0 | 2.66× faster |
| flip | 3 elements | 410.8 | 154.5 | 2.66× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,368.5 | 1,266.0 | 2.66× faster |
| Output reuse: isnan | 8 × 3, float64 | 393.3 | 147.6 | 2.66× faster |
| frombuffer.offset | 3 elements | 486.3 | 182.5 | 2.66× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 22,813.0 | 8,561.0 | 2.66× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,435.5 | 2,039.5 | 2.67× faster |
| in-place floor divide | 3 elements | 882.5 | 331.0 | 2.67× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 4,092.5 | 1,534.5 | 2.67× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,051.5 | 394.0 | 2.67× faster |
| squeeze | 1 × 3 | 281.1 | 105.3 | 2.67× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 3,729.0 | 1,396.5 | 2.67× faster |
| Output reuse: sign | 512 × 3, float64 | 1,716.4 | 642.3 | 2.67× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 1,015.5 | 380.0 | 2.67× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,098.0 | 410.5 | 2.67× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 401.5 | 150.1 | 2.67× faster |
| Arguments: tobytes order | 8 × 3, float64 | 406.9 | 152.0 | 2.68× faster |
| integer positive | 3 elements, int64 | 333.2 | 124.4 | 2.68× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 980.5 | 366.0 | 2.68× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 18,508.5 | 6,906.0 | 2.68× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 18,232.0 | 6,799.0 | 2.68× faster |
| Output reuse: isinf | 8 × 3, float64 | 395.4 | 147.4 | 2.68× faster |
| reshape | 3 elements | 676.4 | 252.0 | 2.68× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 24,910.0 | 9,275.0 | 2.69× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,466.0 | 2,035.0 | 2.69× faster |
| positive | 3 elements | 335.4 | 124.8 | 2.69× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 3,727.5 | 1,386.5 | 2.69× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 4,603.5 | 1,710.5 | 2.69× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 3,793.5 | 1,409.5 | 2.69× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,179.5 | 438.0 | 2.69× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 1,797.0 | 667.0 | 2.69× faster |
| ptp | 1,024 elements | 2,289.8 | 849.5 | 2.70× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 1,020.5 | 378.5 | 2.70× faster |
| integer operator.less | 3 elements, int64 | 393.9 | 146.0 | 2.70× faster |
| bitwise invert | 1,024 elements | 543.9 | 201.5 | 2.70× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,287.5 | 1,217.5 | 2.70× faster |
| integer operator.equal | 3 elements, int64 | 394.6 | 146.1 | 2.70× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,150.0 | 2,276.5 | 2.70× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 18,644.0 | 6,901.0 | 2.70× faster |
| arange | 1,024 elements | 659.0 | 243.9 | 2.70× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 922.0 | 341.0 | 2.70× faster |
| integer operator.less equal | 3 elements, int64 | 394.3 | 145.5 | 2.71× faster |
| round.decimals | 3 elements | 2,381.7 | 876.8 | 2.72× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 1,376.0 | 506.5 | 2.72× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 19,080.0 | 7,020.5 | 2.72× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 18,231.5 | 6,706.0 | 2.72× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 23,864.5 | 8,768.5 | 2.72× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,160.0 | 426.0 | 2.72× faster |
| fliplr | 1,024 elements | 345.3 | 126.8 | 2.72× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,984.5 | 728.5 | 2.72× faster |
| true divide | 3 elements | 358.0 | 131.4 | 2.72× faster |
| fliplr | 3 elements | 344.5 | 126.3 | 2.73× faster |
| divide | 3 elements | 357.9 | 131.2 | 2.73× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 23,779.0 | 8,701.0 | 2.73× faster |
| Output reuse: isneginf | 512 × 3, float64 | 2,030.4 | 742.7 | 2.73× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,441.5 | 1,258.0 | 2.74× faster |
| Output reuse: log2 | 512 × 3, float64 | 10,839.5 | 3,958.7 | 2.74× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 723.0 | 264.0 | 2.74× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,280.5 | 467.5 | 2.74× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,295.5 | 2,298.0 | 2.74× faster |
| diag | 3 elements | 984.5 | 359.1 | 2.74× faster |
| bitwise not | 1,024 elements | 542.3 | 197.8 | 2.74× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,286.5 | 2,290.0 | 2.75× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 733.5 | 267.0 | 2.75× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,186.5 | 431.5 | 2.75× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,193.5 | 434.0 | 2.75× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,025.0 | 1,100.0 | 2.75× faster |
| Output reuse: log1p | 512 × 3, float64 | 12,851.6 | 4,671.9 | 2.75× faster |
| in-place left shift | 1,024 elements | 1,172.0 | 425.5 | 2.75× faster |
| argmin | 1,024 elements | 1,133.3 | 411.2 | 2.76× faster |
| around.decimals | 3 elements | 2,411.9 | 874.9 | 2.76× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,298.5 | 1,558.5 | 2.76× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 4,317.5 | 1,562.5 | 2.76× faster |
| sqrt | 3 elements | 327.6 | 118.5 | 2.76× faster |
| right shift | 1,024 elements | 786.8 | 284.6 | 2.76× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,188.5 | 429.5 | 2.77× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 5,621.0 | 2,030.5 | 2.77× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,312.5 | 474.0 | 2.77× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 2,091.0 | 754.5 | 2.77× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,437.0 | 2,322.5 | 2.77× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 5,640.5 | 2,034.0 | 2.77× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,415.5 | 2,311.0 | 2.78× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 7,959.5 | 2,866.5 | 2.78× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 974.5 | 350.5 | 2.78× faster |
| integer operator.invert | 3 elements, int64 | 349.5 | 125.7 | 2.78× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,197.0 | 1,149.5 | 2.78× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,119.0 | 1,480.5 | 2.78× faster |
| vector norm: ord=0, axis=0 | 512 elements | 3,230.1 | 1,161.0 | 2.78× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,129.0 | 405.5 | 2.78× faster |
| vstack | 3 elements | 1,784.8 | 640.9 | 2.78× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 4,712.5 | 1,691.5 | 2.79× faster |
| operator.right shift | 1,024 elements | 768.3 | 275.7 | 2.79× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 752.5 | 270.0 | 2.79× faster |
| floor divide | 3 elements | 392.2 | 140.7 | 2.79× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 8,203.5 | 2,941.0 | 2.79× faster |
| count nonzero | 3 elements | 271.4 | 97.2 | 2.79× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,290.5 | 1,536.0 | 2.79× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 1,152.8 | 412.6 | 2.79× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,280.5 | 1,531.5 | 2.79× faster |
| Arguments: index range | 512 × 3, float64 | 27,216.5 | 9,735.4 | 2.80× faster |
| sort | 3 elements, non-monotonic | 788.2 | 281.9 | 2.80× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 3,854.5 | 1,378.0 | 2.80× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,156.0 | 413.0 | 2.80× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,201.5 | 429.0 | 2.80× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 3,907.9 | 1,391.4 | 2.81× faster |
| logical not | 3 elements | 336.8 | 119.9 | 2.81× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,205.5 | 429.0 | 2.81× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 19,037.5 | 6,774.0 | 2.81× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,321.0 | 470.0 | 2.81× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,375.0 | 489.0 | 2.81× faster |
| integer operator.negative | 3 elements, int64 | 357.2 | 126.8 | 2.82× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 17,819.5 | 6,316.5 | 2.82× faster |
| integer operator.greater | 3 elements, int64 | 410.5 | 145.4 | 2.82× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,144.0 | 405.0 | 2.82× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,328.0 | 1,532.0 | 2.83× faster |
| negative | 3 elements | 344.4 | 121.9 | 2.83× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 23,899.5 | 8,446.0 | 2.83× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,159.5 | 409.5 | 2.83× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 17,818.5 | 6,292.0 | 2.83× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,537.5 | 2,306.5 | 2.83× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,512.0 | 1,238.0 | 2.84× faster |
| operator.left shift | 1,024 elements | 686.8 | 241.5 | 2.84× faster |
| remainder | 3 elements | 390.1 | 137.1 | 2.85× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,460.0 | 1,215.5 | 2.85× faster |
| mod | 3 elements | 390.0 | 137.0 | 2.85× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 4,344.0 | 1,523.5 | 2.85× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 3,676.0 | 1,288.5 | 2.85× faster |
| ones | 1,024 elements | 1,084.5 | 380.1 | 2.85× faster |
| 3D vector absolute value | pre-existing rows | 346.4 | 121.4 | 2.85× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,584.0 | 1,606.5 | 2.85× faster |
| hypot | 1,024 elements | 9,077.3 | 3,180.5 | 2.85× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,386.0 | 485.5 | 2.85× faster |
| Arguments: unique equal nan | 512 elements | 10,618.3 | 3,718.0 | 2.86× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,231.5 | 431.0 | 2.86× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,962.0 | 1,036.5 | 2.86× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,328.0 | 464.5 | 2.86× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 23,332.0 | 8,147.5 | 2.86× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,920.5 | 1,717.5 | 2.86× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 725.0 | 253.0 | 2.87× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 4,347.5 | 1,517.0 | 2.87× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,430.0 | 1,545.5 | 2.87× faster |
| absolute | 3 elements | 347.1 | 120.8 | 2.87× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 12,771.0 | 4,444.0 | 2.87× faster |
| integer operator.absolute | 3 elements, int64 | 354.2 | 123.2 | 2.87× faster |
| abs | 3 elements | 346.8 | 120.6 | 2.88× faster |
| array equal | 1,024 elements | 1,634.4 | 568.0 | 2.88× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,210.5 | 420.5 | 2.88× faster |
| 2D repeat, axis 1 | 8 × 12, count 2 | 1,070.9 | 371.6 | 2.88× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,410.5 | 1,529.5 | 2.88× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,110.0 | 1,078.5 | 2.88× faster |
| 2D vector absolute value | pre-existing rows | 346.4 | 120.1 | 2.88× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 665.0 | 230.5 | 2.89× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 23,224.5 | 8,045.0 | 2.89× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,390.0 | 1,520.5 | 2.89× faster |
| Output reuse: arccos | 512 × 3, float64 | 9,548.5 | 3,306.2 | 2.89× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 1,044.8 | 361.4 | 2.89× faster |
| around.decimals | 1,024 elements | 3,623.3 | 1,251.4 | 2.90× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,258.5 | 434.0 | 2.90× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,221.5 | 420.5 | 2.90× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,378.5 | 474.5 | 2.91× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,732.5 | 1,283.5 | 2.91× faster |
| vecdot | 1,024 elements | 795.3 | 273.4 | 2.91× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,626.5 | 1,244.0 | 2.92× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,778.5 | 1,294.5 | 2.92× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,332.5 | 456.0 | 2.92× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,258.0 | 430.5 | 2.92× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,395.0 | 1,504.0 | 2.92× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,507.0 | 1,542.0 | 2.92× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,645.0 | 1,587.5 | 2.93× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,589.0 | 1,568.0 | 2.93× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 4,139.0 | 1,411.0 | 2.93× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,988.0 | 1,359.0 | 2.93× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,380.5 | 470.0 | 2.94× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,562.0 | 1,893.5 | 2.94× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,189.5 | 1,426.0 | 2.94× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,217.0 | 1,094.5 | 2.94× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 4,499.0 | 1,530.0 | 2.94× faster |
| array equiv | 1,024 elements | 1,954.5 | 664.5 | 2.94× faster |
| round.decimals | 1,024 elements | 3,678.1 | 1,249.9 | 2.94× faster |
| Arguments: reshape copy | 8 × 3, float64 | 1,126.3 | 382.6 | 2.94× faster |
| diag | 32 elements | 1,328.0 | 451.1 | 2.94× faster |
| sign | 1,024 elements | 1,191.4 | 404.5 | 2.95× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,256.5 | 426.5 | 2.95× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,557.5 | 528.6 | 2.95× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,856.0 | 1,646.5 | 2.95× faster |
| stack | 1,024 elements | 2,617.4 | 886.5 | 2.95× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 735.5 | 249.0 | 2.95× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,954.0 | 661.0 | 2.96× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,047.5 | 1,706.0 | 2.96× faster |
| broadcast arrays | 1,024 elements | 1,057.9 | 357.4 | 2.96× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,751.0 | 1,267.0 | 2.96× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 1,761.0 | 594.5 | 2.96× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,695.0 | 1,247.0 | 2.96× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,697.0 | 1,247.5 | 2.96× faster |
| in-place power | 3 elements | 412.0 | 139.0 | 2.96× faster |
| expm1 | 1,024 elements | 7,469.4 | 2,516.1 | 2.97× faster |
| Arguments: take wrap | 512 × 3, float64 | 3,170.4 | 1,067.6 | 2.97× faster |
| inner | 1,024 elements | 832.7 | 280.4 | 2.97× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,046.0 | 1,699.0 | 2.97× faster |
| broadcast arrays | 3 elements | 1,051.5 | 353.9 | 2.97× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 725.0 | 244.0 | 2.97× faster |
| variable-count repeat | 512 elements, int64, contiguous | 14,804.0 | 4,981.0 | 2.97× faster |
| random.rand | 3 elements | 520.3 | 174.8 | 2.98× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,314.5 | 441.5 | 2.98× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 625.0 | 209.9 | 2.98× faster |
| variable-count repeat | 512 elements, float64, contiguous | 14,797.5 | 4,969.0 | 2.98× faster |
| distance | 1,024 elements | 2,326.4 | 781.0 | 2.98× faster |
| integer positive | 1,024 elements, int64 | 591.3 | 198.4 | 2.98× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,695.5 | 1,238.5 | 2.98× faster |
| squared length | 1,024 elements | 687.7 | 230.3 | 2.99× faster |
| integer operator.true divide | 3 elements, int64 | 826.4 | 276.5 | 2.99× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,729.0 | 1,246.0 | 2.99× faster |
| Output reuse: isposinf | 512 × 3, float64 | 2,521.3 | 841.5 | 3.00× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 705.0 | 235.0 | 3.00× faster |
| array equiv | 3 elements | 1,444.5 | 481.5 | 3.00× faster |
| logical not | 1,024 elements | 1,063.5 | 354.4 | 3.00× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,727.0 | 1,240.5 | 3.00× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 3,726.0 | 1,239.5 | 3.01× faster |
| nanmin | 1,024 elements, finite/NaN | 2,681.0 | 891.2 | 3.01× faster |
| operator.matmul | 1,024 elements | 886.3 | 294.6 | 3.01× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,951.0 | 1,311.5 | 3.01× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 3,459.0 | 1,148.0 | 3.01× faster |
| random.randint | 1,024 elements | 11,480.0 | 3,809.1 | 3.01× faster |
| integer operator.positive | 3 elements, int64 | 352.6 | 116.9 | 3.02× faster |
| flatnonzero | 3 elements | 889.1 | 294.5 | 3.02× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 1,040.1 | 344.4 | 3.02× faster |
| 3D vector unary plus | pre-existing rows | 354.3 | 117.3 | 3.02× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,184.5 | 392.0 | 3.02× faster |
| Arguments: clip bounds | 512 × 3, float64 | 2,461.5 | 814.6 | 3.02× faster |
| 2D vector unary plus | pre-existing rows | 353.7 | 117.0 | 3.02× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 4,494.0 | 1,486.5 | 3.02× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,243.5 | 411.0 | 3.03× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 4,534.0 | 1,497.0 | 3.03× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 742.5 | 245.0 | 3.03× faster |
| Output reuse: fmin | 8 × 3, float64 | 629.8 | 207.7 | 3.03× faster |
| Output reuse: clip | 8 × 3, float64 | 1,772.0 | 583.4 | 3.04× faster |
| bool | scalar 3 | 258.2 | 85.0 | 3.04× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 764.0 | 251.5 | 3.04× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 1,094.5 | 360.2 | 3.04× faster |
| bool | scalar 1,024 | 258.0 | 84.8 | 3.04× faster |
| variable-count repeat | 512 elements, int64, reversed | 15,670.5 | 5,150.5 | 3.04× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,322.0 | 434.0 | 3.05× faster |
| variable-count repeat | 512 elements, float64, reversed | 15,740.0 | 5,165.5 | 3.05× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,179.5 | 387.0 | 3.05× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,358.0 | 1,429.5 | 3.05× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 619.8 | 203.3 | 3.05× faster |
| moveaxis | 1 × 3 | 2,075.0 | 679.9 | 3.05× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,470.5 | 481.5 | 3.05× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 3,028.0 | 991.0 | 3.06× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 711.5 | 232.5 | 3.06× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,239.5 | 405.0 | 3.06× faster |
| Output reuse: floor divide | 512 × 3, float64 | 13,625.7 | 4,448.4 | 3.06× faster |
| integer operator.invert | 1,024 elements, int64 | 555.3 | 181.2 | 3.06× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,869.3 | 609.5 | 3.07× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 3,947.5 | 1,285.5 | 3.07× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,400.0 | 1,758.0 | 3.07× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,253.5 | 408.0 | 3.07× faster |
| Output reuse: sum Boolean rows | 512 × 64, bool | 23,423.4 | 7,623.7 | 3.07× faster |
| Output reuse: fmax | 8 × 3, float64 | 621.0 | 202.1 | 3.07× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,292.5 | 420.5 | 3.07× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 3,628.0 | 1,180.0 | 3.07× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,137.5 | 1,345.0 | 3.08× faster |
| fmin.different | 3 elements | 388.7 | 126.2 | 3.08× faster |
| Output reuse: divmod | 512 × 3, float64 | 14,898.0 | 4,833.3 | 3.08× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 21,562.5 | 6,985.5 | 3.09× faster |
| array equal | 3 elements | 1,214.3 | 392.4 | 3.09× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,060.0 | 1,310.0 | 3.10× faster |
| moveaxis | 16 × 64 | 2,096.2 | 676.0 | 3.10× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,891.0 | 1,253.0 | 3.11× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,357.5 | 437.0 | 3.11× faster |
| eye | 2 × 2 | 1,036.7 | 333.7 | 3.11× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 2,190.7 | 704.0 | 3.11× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,328.0 | 426.0 | 3.12× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,770.5 | 1,209.5 | 3.12× faster |
| isneginf | 1,024 elements | 1,726.0 | 553.4 | 3.12× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,748.5 | 1,199.5 | 3.13× faster |
| linspace: dtype=bool | 512 samples | 6,372.3 | 2,038.1 | 3.13× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 5,154.7 | 1,646.5 | 3.13× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 3,615.0 | 1,154.5 | 3.13× faster |
| Array method: prod | 3 elements | 619.4 | 197.6 | 3.13× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,776.5 | 1,204.5 | 3.14× faster |
| ones like | 1,024 elements | 1,306.6 | 416.7 | 3.14× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,396.0 | 445.0 | 3.14× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 4,429.5 | 1,411.0 | 3.14× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,926.0 | 1,247.5 | 3.15× faster |
| in-place power | 1,024 elements | 767.5 | 243.5 | 3.15× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 3,770.5 | 1,194.5 | 3.16× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 21,458.0 | 6,796.0 | 3.16× faster |
| diff | 3 elements | 1,677.6 | 531.1 | 3.16× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 3,534.0 | 1,118.7 | 3.16× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,395.5 | 1,707.5 | 3.16× faster |
| Arguments: clip aliases | 512 × 3, float64 | 2,892.2 | 914.8 | 3.16× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 2,219.8 | 700.7 | 3.17× faster |
| Arguments: searchsorted right | 512 elements | 952.7 | 300.6 | 3.17× faster |
| Array protocol: contains | 1,024 int64 elements | 1,741.3 | 548.9 | 3.17× faster |
| Array method: sum | 1,024 elements | 772.2 | 243.4 | 3.17× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,423.5 | 448.0 | 3.18× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,762.0 | 1,181.5 | 3.18× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,791.0 | 1,504.5 | 3.18× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,363.5 | 428.0 | 3.19× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 713.0 | 223.5 | 3.19× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,341.5 | 420.5 | 3.19× faster |
| linspace: dtype=float64 | 512 samples | 5,787.9 | 1,811.8 | 3.19× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,911.0 | 1,218.0 | 3.21× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 3,668.4 | 1,142.1 | 3.21× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 676.0 | 210.4 | 3.21× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 3,784.0 | 1,177.5 | 3.21× faster |
| cos | 1,024 elements | 7,573.7 | 2,356.2 | 3.21× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 3,897.5 | 1,211.5 | 3.22× faster |
| Array method: prod | 1,024 elements | 1,667.4 | 518.0 | 3.22× faster |
| full | 1,024 elements | 980.2 | 304.3 | 3.22× faster |
| all | 1,024 elements | 2,052.0 | 636.9 | 3.22× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 12,583.0 | 3,903.5 | 3.22× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,967.5 | 1,540.0 | 3.23× faster |
| Array method: max | 3 elements | 521.4 | 161.6 | 3.23× faster |
| full like | 1,024 elements | 1,118.0 | 346.3 | 3.23× faster |
| rad2deg | 1,024 elements | 1,723.6 | 533.6 | 3.23× faster |
| degrees | 1,024 elements | 1,731.8 | 535.2 | 3.24× faster |
| 2D vector negation | pre-existing rows | 363.2 | 112.1 | 3.24× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,463.5 | 1,686.0 | 3.24× faster |
| Arguments: take wrap | 8 × 3, float64 | 1,000.8 | 308.6 | 3.24× faster |
| sum method: out | 8 × 4 × 3, float64 | 1,824.6 | 562.5 | 3.24× faster |
| trace | 32 × 32 | 1,007.9 | 310.7 | 3.24× faster |
| 3D vector negation | pre-existing rows | 362.9 | 111.8 | 3.25× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 7,222.3 | 2,223.0 | 3.25× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 12,790.5 | 3,935.5 | 3.25× faster |
| Arguments: index range | 8 × 3, float64 | 2,232.6 | 686.9 | 3.25× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,929.2 | 593.4 | 3.25× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 721.0 | 221.5 | 3.26× faster |
| Output reuse: stack | 8 × 3, float64 | 2,295.8 | 705.1 | 3.26× faster |
| Output reuse: copysign | 8 × 3, float64 | 599.5 | 183.8 | 3.26× faster |
| Array protocol: reversed | 1,024 int64 elements | 26,427.2 | 8,075.9 | 3.27× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,688.5 | 1,126.0 | 3.28× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,428.1 | 435.7 | 3.28× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,607.5 | 1,709.5 | 3.28× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,512.8 | 459.8 | 3.29× faster |
| linspace: dtype=int64 | 512 samples | 7,205.0 | 2,187.1 | 3.29× faster |
| cumsum | 1,024 elements | 3,859.8 | 1,171.0 | 3.30× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,928.0 | 1,189.5 | 3.30× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 2,897.7 | 876.9 | 3.30× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 11,731.0 | 3,547.0 | 3.31× faster |
| log10 | 1,024 elements | 9,373.7 | 2,833.2 | 3.31× faster |
| integer operator.positive | 1,024 elements, int64 | 594.6 | 179.4 | 3.31× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,501.5 | 452.9 | 3.32× faster |
| Arguments: take clip | 8 × 3, float64 | 996.6 | 300.2 | 3.32× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 12,875.0 | 3,875.0 | 3.32× faster |
| Output reuse: minimum | 8 × 3, float64 | 618.0 | 186.0 | 3.32× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 18,477.5 | 5,559.5 | 3.32× faster |
| Output reuse: argmin | 8 × 3, float64 | 881.6 | 264.5 | 3.33× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 380.9 | 114.2 | 3.34× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 11,955.0 | 3,583.5 | 3.34× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 2,951.3 | 883.6 | 3.34× faster |
| Output reuse: maximum | 8 × 3, float64 | 622.4 | 186.2 | 3.34× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,401.1 | 418.9 | 3.34× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,353.0 | 404.5 | 3.34× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,375.0 | 411.0 | 3.35× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,555.0 | 1,361.0 | 3.35× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,435.0 | 428.5 | 3.35× faster |
| nanmax | 1,024 elements, finite/NaN | 2,709.3 | 808.8 | 3.35× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 12,046.0 | 3,591.5 | 3.35× faster |
| Output reuse: argmax | 8 × 3, float64 | 889.5 | 265.2 | 3.35× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,530.6 | 455.4 | 3.36× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,435.0 | 1,318.0 | 3.36× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,753.0 | 1,412.5 | 3.36× faster |
| Array method: min | 3 elements | 545.0 | 161.8 | 3.37× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 11,743.0 | 3,484.5 | 3.37× faster |
| trace | 1 × 3 | 987.3 | 291.7 | 3.38× faster |
| eye | 32 × 32 | 1,444.6 | 426.6 | 3.39× faster |
| ix  | 1,024 elements | 2,048.6 | 604.5 | 3.39× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 11,729.0 | 3,459.5 | 3.39× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 12,899.0 | 3,798.5 | 3.40× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 3,512.6 | 1,033.0 | 3.40× faster |
| isposinf | 1,024 elements | 2,156.4 | 632.9 | 3.41× faster |
| Array method: any | 3 elements | 1,130.1 | 331.3 | 3.41× faster |
| Output reuse: expm1 | 512 × 3, float64 | 11,578.5 | 3,389.1 | 3.42× faster |
| Output reuse: log10 | 512 × 3, float64 | 13,628.2 | 3,988.0 | 3.42× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,482.0 | 1,309.5 | 3.42× faster |
| Output reuse: degrees | 512 × 3, float64 | 2,425.3 | 708.5 | 3.42× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,619.0 | 1,348.0 | 3.43× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 1,023.5 | 298.5 | 3.43× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,691.5 | 1,367.5 | 3.43× faster |
| ix  | 3 elements | 2,005.0 | 583.8 | 3.43× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 1,855.0 | 539.5 | 3.44× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,771.5 | 1,387.5 | 3.44× faster |
| take | 3 elements | 884.4 | 256.8 | 3.44× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 11,749.5 | 3,402.5 | 3.45× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 6,443.0 | 1,861.5 | 3.46× faster |
| outer | 1,024 elements | 12,082.7 | 3,481.5 | 3.47× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 4,992.0 | 1,437.5 | 3.47× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 2,489.2 | 715.9 | 3.48× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 6,083.0 | 1,748.5 | 3.48× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,575.0 | 1,314.5 | 3.48× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,487.0 | 1,287.5 | 3.49× faster |
| where(condition): 2d | 512 × 2 | 5,470.9 | 1,568.2 | 3.49× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 6,104.0 | 1,748.0 | 3.49× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 3,948.0 | 1,128.5 | 3.50× faster |
| sin out | 512 elements | 4,063.8 | 1,159.2 | 3.51× faster |
| take | 1,024 elements | 2,233.8 | 637.1 | 3.51× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,908.5 | 1,399.0 | 3.51× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,829.0 | 1,375.5 | 3.51× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 4,914.0 | 1,399.5 | 3.51× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,404.0 | 399.0 | 3.52× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 21,051.5 | 5,969.5 | 3.53× faster |
| rollaxis | 1 × 3 | 613.6 | 173.6 | 3.53× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 19,980.5 | 5,645.5 | 3.54× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,638.0 | 1,309.5 | 3.54× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 19,836.0 | 5,600.0 | 3.54× faster |
| Arguments: fromiter count | 512 Python integers | 10,411.6 | 2,936.0 | 3.55× faster |
| rollaxis | 16 × 64 | 617.9 | 174.2 | 3.55× faster |
| int64 | scalar 1,024 | 289.8 | 81.7 | 3.55× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,763.0 | 1,341.0 | 3.55× faster |
| Output reuse: positive | 512 × 3, float64 | 1,008.1 | 283.6 | 3.55× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 4,968.0 | 1,397.0 | 3.56× faster |
| stack | 3 elements | 1,878.6 | 528.2 | 3.56× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 1,908.1 | 536.3 | 3.56× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 5,006.5 | 1,407.0 | 3.56× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,577.0 | 1,286.0 | 3.56× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 27,566.0 | 7,739.5 | 3.56× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 12,073.5 | 3,388.0 | 3.56× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,550.0 | 1,276.5 | 3.56× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 21,540.0 | 6,043.0 | 3.56× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 6,339.0 | 1,776.5 | 3.57× faster |
| cross | 1,024 × 3 | 22,988.4 | 6,436.2 | 3.57× faster |
| logical or | 1,024 elements | 1,595.4 | 446.3 | 3.57× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 12,455.5 | 3,472.5 | 3.59× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 11,137.5 | 3,104.0 | 3.59× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,604.0 | 1,283.0 | 3.59× faster |
| intp | scalar 3 | 293.2 | 81.7 | 3.59× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 13,880.5 | 3,867.5 | 3.59× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,209.5 | 337.0 | 3.59× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,737.0 | 1,319.0 | 3.59× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,311.0 | 365.0 | 3.59× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 13,872.5 | 3,860.5 | 3.59× faster |
| Output reuse: less | 8 × 3, float64 | 602.2 | 167.5 | 3.60× faster |
| Output reuse: not equal | 8 × 3, float64 | 605.8 | 168.5 | 3.60× faster |
| sin | 1,024 elements | 6,787.7 | 1,887.5 | 3.60× faster |
| int64 | scalar 3 | 289.8 | 80.5 | 3.60× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 10,816.5 | 3,004.0 | 3.60× faster |
| Output reuse: equal | 8 × 3, float64 | 606.5 | 168.4 | 3.60× faster |
| Array protocol: iter | 1,024 int64 elements | 28,696.3 | 7,948.6 | 3.61× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 12,374.5 | 3,424.5 | 3.61× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 21,987.0 | 6,081.5 | 3.62× faster |
| Output reuse: greater equal | 8 × 3, float64 | 604.3 | 166.8 | 3.62× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 11,284.0 | 3,114.5 | 3.62× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 19,086.0 | 5,267.5 | 3.62× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,581.0 | 1,264.0 | 3.62× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 12,286.5 | 3,387.5 | 3.63× faster |
| hstack | 1,024 elements | 1,912.8 | 526.8 | 3.63× faster |
| fromiter | 1,024 elements | 19,661.0 | 5,401.1 | 3.64× faster |
| Output reuse: cos | 512 × 3, float64 | 10,682.1 | 2,932.8 | 3.64× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 11,516.0 | 3,161.5 | 3.64× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 11,270.5 | 3,088.0 | 3.65× faster |
| ravel multi index | 3 elements | 957.0 | 262.2 | 3.65× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,511.0 | 1,235.0 | 3.65× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 13,952.0 | 3,819.0 | 3.65× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,589.5 | 1,255.0 | 3.66× faster |
| linspace: retstep=True | 512 samples | 5,500.0 | 1,503.0 | 3.66× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,550.5 | 1,243.5 | 3.66× faster |
| Output reuse: less equal | 8 × 3, float64 | 602.9 | 164.1 | 3.67× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 3,216.4 | 874.0 | 3.68× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,639.0 | 1,530.0 | 3.69× faster |
| amin | 1,024 elements | 1,448.2 | 392.7 | 3.69× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,771.0 | 1,022.5 | 3.69× faster |
| Output reuse: greater | 8 × 3, float64 | 617.6 | 166.9 | 3.70× faster |
| Output reuse: sin | 512 × 3, float64 | 10,559.4 | 2,847.5 | 3.71× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,611.5 | 1,242.5 | 3.71× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,606.0 | 1,240.5 | 3.71× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 581.2 | 156.5 | 3.71× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,499.0 | 1,209.0 | 3.72× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,684.5 | 1,527.5 | 3.72× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,623.5 | 1,242.0 | 3.72× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 3,741.8 | 1,002.6 | 3.73× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,704.5 | 1,527.0 | 3.74× faster |
| Output reuse: round | 512 × 3, float64 | 1,672.6 | 447.7 | 3.74× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 2,216.9 | 593.3 | 3.74× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 11,280.0 | 3,017.0 | 3.74× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 1,038.0 | 277.5 | 3.74× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 19,840.0 | 5,296.5 | 3.75× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 14,029.5 | 3,745.0 | 3.75× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,285.5 | 343.0 | 3.75× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,723.0 | 1,526.0 | 3.75× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,853.0 | 1,025.0 | 3.76× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 21,827.0 | 5,804.5 | 3.76× faster |
| linalg.norm | 1,024 elements | 1,183.9 | 314.7 | 3.76× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 4,901.5 | 1,297.0 | 3.78× faster |
| linspace: endpoint=False | 512 samples | 4,791.8 | 1,266.2 | 3.78× faster |
| around | 1,024 elements | 1,375.2 | 362.8 | 3.79× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,112.5 | 1,083.5 | 3.80× faster |
| Output reuse: sum | 512 × 3, float64 | 8,841.4 | 2,328.9 | 3.80× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,503.5 | 1,185.0 | 3.80× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,448.5 | 643.5 | 3.80× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 1,221.0 | 320.5 | 3.81× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,010.0 | 265.0 | 3.81× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 1,224.8 | 321.2 | 3.81× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,374.5 | 360.0 | 3.82× faster |
| expand dims | 3 elements | 1,239.5 | 324.4 | 3.82× faster |
| intp | scalar 1,024 | 311.9 | 81.6 | 3.82× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,373.0 | 1,662.5 | 3.83× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 1,487.5 | 387.0 | 3.84× faster |
| in-place bitwise and | 1,024 elements | 1,102.0 | 286.5 | 3.85× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,118.5 | 1,068.5 | 3.85× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,553.5 | 1,438.5 | 3.86× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,430.5 | 629.0 | 3.86× faster |
| Arguments: searchsorted right | 8 elements | 924.4 | 239.2 | 3.86× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 2,204.0 | 569.5 | 3.87× faster |
| clip | 1,024 elements | 2,180.2 | 561.5 | 3.88× faster |
| expand dims | 1,024 elements | 1,261.5 | 324.8 | 3.88× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 13,190.5 | 3,392.0 | 3.89× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 5,471.5 | 1,401.0 | 3.91× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 7,180.5 | 1,835.5 | 3.91× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,429.5 | 365.0 | 3.92× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 5,036.0 | 1,285.5 | 3.92× faster |
| identity | 2 × 2 | 1,394.3 | 355.4 | 3.92× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,756.5 | 956.5 | 3.93× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 2,505.7 | 637.4 | 3.93× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,324.5 | 590.5 | 3.94× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,566.0 | 1,413.0 | 3.94× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 7,514.5 | 1,906.0 | 3.94× faster |
| argwhere | 1,024 elements | 5,406.0 | 1,371.1 | 3.94× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 850.9 | 215.8 | 3.94× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,343.0 | 340.0 | 3.95× faster |
| 2D vector addition | indexed row, tuple as right operand | 868.8 | 219.7 | 3.95× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 844.5 | 213.5 | 3.96× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,706.5 | 1,695.0 | 3.96× faster |
| Arguments: index tuple | 512 × 3, float64 | 1,679.0 | 423.9 | 3.96× faster |
| full like | 3 elements | 839.4 | 211.9 | 3.96× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 5,484.5 | 1,384.0 | 3.96× faster |
| round | 1,024 elements | 1,277.7 | 322.4 | 3.96× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 852.0 | 214.9 | 3.96× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,451.0 | 618.0 | 3.97× faster |
| positive | 1,024 elements | 804.0 | 202.7 | 3.97× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 4,970.0 | 1,252.0 | 3.97× faster |
| Output reuse: tan | 512 × 3, float64 | 11,188.0 | 2,817.0 | 3.97× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 13,522.5 | 3,404.5 | 3.97× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 2,200.5 | 554.0 | 3.97× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 5,563.5 | 1,400.5 | 3.97× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,975.0 | 1,252.0 | 3.97× faster |
| Output reuse: copysign | 512 × 3, float64 | 2,054.4 | 517.0 | 3.97× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,313.5 | 330.0 | 3.98× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 860.1 | 216.0 | 3.98× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 13,180.5 | 3,309.0 | 3.98× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 853.6 | 214.2 | 3.99× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,347.0 | 338.0 | 3.99× faster |
| 2D vector addition | indexed row, tuple as left operand | 865.1 | 216.9 | 3.99× faster |
| Output reuse: logical not | 512 × 3, float64 | 1,498.8 | 375.7 | 3.99× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,566.0 | 1,393.5 | 3.99× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,021.5 | 1,256.5 | 4.00× faster |
| broadcast shapes | 1,024 elements | 1,094.6 | 273.6 | 4.00× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 13,374.5 | 3,338.5 | 4.01× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,975.5 | 1,241.5 | 4.01× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,379.0 | 593.0 | 4.01× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 837.2 | 208.3 | 4.02× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,657.5 | 660.0 | 4.03× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,292.0 | 320.5 | 4.03× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,481.5 | 615.5 | 4.03× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 851.4 | 210.9 | 4.04× faster |
| Arguments: index tuple | 8 × 3, float64 | 1,733.4 | 428.8 | 4.04× faster |
| Arguments: stack axis | 512 × 3, float64 | 5,362.3 | 1,326.3 | 4.04× faster |
| where | 3 elements | 756.7 | 186.9 | 4.05× faster |
| 3D vector addition | indexed row, tuple as right operand | 894.9 | 221.0 | 4.05× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,416.5 | 595.0 | 4.06× faster |
| broadcast shapes | 3 elements | 1,111.7 | 273.6 | 4.06× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 4,132.0 | 1,016.5 | 4.06× faster |
| Array protocol: iter | 3 int64 elements | 572.9 | 140.8 | 4.07× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 19,605.0 | 4,799.5 | 4.08× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 891.5 | 217.8 | 4.09× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 2,237.0 | 546.5 | 4.09× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 886.3 | 216.5 | 4.09× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 2,398.0 | 585.0 | 4.10× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,320.5 | 565.5 | 4.10× faster |
| in-place bitwise xor | 1,024 elements | 1,156.5 | 281.5 | 4.11× faster |
| 3D vector addition | indexed row, tuple as left operand | 898.6 | 218.7 | 4.11× faster |
| Array method: any | 1,024 elements | 1,370.6 | 333.4 | 4.11× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 887.7 | 215.9 | 4.11× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 6,704.5 | 1,630.5 | 4.11× faster |
| Arguments: full like shape | 8 × 3, float64 | 1,207.0 | 293.5 | 4.11× faster |
| amax | 1,024 elements | 1,428.7 | 347.1 | 4.12× faster |
| full | 3 elements | 699.9 | 170.0 | 4.12× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,394.0 | 338.5 | 4.12× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 1,024.0 | 248.5 | 4.12× faster |
| Output reuse: radians | 512 × 3, float64 | 2,426.4 | 588.5 | 4.12× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,322.5 | 320.5 | 4.13× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,158.0 | 1,247.5 | 4.13× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,398.5 | 579.5 | 4.14× faster |
| tan | 1,024 elements | 8,087.8 | 1,953.0 | 4.14× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,319.5 | 318.5 | 4.14× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,407.5 | 581.0 | 4.14× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,402.0 | 579.5 | 4.14× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,043.5 | 1,216.5 | 4.15× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 871.4 | 210.0 | 4.15× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 21,905.5 | 5,276.5 | 4.15× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,003.5 | 1,204.5 | 4.15× faster |
| unique: return index | 512 elements | 14,690.2 | 3,536.2 | 4.15× faster |
| deg2rad | 1,024 elements | 1,729.5 | 416.3 | 4.15× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 1,016.0 | 244.5 | 4.16× faster |
| radians | 1,024 elements | 1,726.2 | 415.4 | 4.16× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 8,307.0 | 1,999.0 | 4.16× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,724.5 | 896.0 | 4.16× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,363.5 | 328.0 | 4.16× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,478.0 | 596.0 | 4.16× faster |
| identity | 32 × 32 | 1,866.7 | 448.7 | 4.16× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,350.0 | 324.5 | 4.16× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,411.5 | 579.5 | 4.16× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 887.0 | 213.0 | 4.16× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 22,292.5 | 5,347.0 | 4.17× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 3,317.5 | 795.5 | 4.17× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 1,179.1 | 282.7 | 4.17× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 21,145.0 | 5,069.0 | 4.17× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 1,034.0 | 247.5 | 4.18× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 12,491.0 | 2,989.0 | 4.18× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,416.0 | 578.0 | 4.18× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,128.0 | 1,226.0 | 4.18× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,325.0 | 315.5 | 4.20× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,853.2 | 439.9 | 4.21× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,368.0 | 561.5 | 4.22× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,037.0 | 245.5 | 4.22× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 22,660.5 | 5,364.0 | 4.22× faster |
| Output reuse: right shift | 8 × 3, int64 | 701.0 | 165.6 | 4.23× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 702.5 | 165.7 | 4.24× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 9,594.8 | 2,261.5 | 4.24× faster |
| repeat | 3 elements | 841.4 | 198.1 | 4.25× faster |
| Arguments: ones like shape | 8 × 3, float64 | 1,204.9 | 283.4 | 4.25× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,045.5 | 245.5 | 4.26× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,740.0 | 408.0 | 4.26× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 22,129.5 | 5,188.0 | 4.27× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,333.5 | 312.5 | 4.27× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 8,453.0 | 1,978.0 | 4.27× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,500.0 | 584.5 | 4.28× faster |
| in-place bitwise or | 1,024 elements | 1,179.0 | 275.5 | 4.28× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,636.0 | 615.5 | 4.28× faster |
| meshgrid | two 32-element vectors | 11,787.8 | 2,751.3 | 4.28× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 22,246.0 | 5,185.0 | 4.29× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 2,946.4 | 686.4 | 4.29× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 701.2 | 163.3 | 4.29× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 2,452.0 | 571.0 | 4.29× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 776.0 | 180.5 | 4.30× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 704.5 | 163.5 | 4.31× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 22,529.0 | 5,216.0 | 4.32× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,650.0 | 613.5 | 4.32× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 8,821.5 | 2,039.0 | 4.33× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 5,401.5 | 1,247.5 | 4.33× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,511.5 | 580.0 | 4.33× faster |
| Output reuse: left shift | 8 × 3, int64 | 703.8 | 162.5 | 4.33× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 4,297.0 | 988.5 | 4.35× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 12,841.5 | 2,953.7 | 4.35× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 5,590.0 | 1,285.0 | 4.35× faster |
| Output reuse: std | 512 × 3, float64 | 29,372.7 | 6,748.4 | 4.35× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,646.0 | 607.5 | 4.36× faster |
| 2D repeat, axis 1 | 48 × 64, count 2 | 6,828.3 | 1,566.9 | 4.36× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,457.0 | 563.5 | 4.36× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,395.5 | 549.0 | 4.36× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,457.0 | 563.0 | 4.36× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,377.0 | 315.5 | 4.36× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,235.0 | 282.5 | 4.37× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,667.0 | 1,067.5 | 4.37× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 21,943.0 | 5,018.5 | 4.37× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 5,494.5 | 1,256.5 | 4.37× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 5,531.5 | 1,264.0 | 4.38× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,633.5 | 829.0 | 4.38× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 8,815.0 | 2,010.5 | 4.38× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,589.0 | 589.5 | 4.39× faster |
| Output reuse: fmax | 512 × 3, float64 | 1,861.1 | 422.7 | 4.40× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 5,614.0 | 1,274.0 | 4.41× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,521.0 | 1,025.5 | 4.41× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 5,333.5 | 1,208.5 | 4.41× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,688.5 | 609.0 | 4.41× faster |
| integer power | 1,024 elements, int64 | 2,366.4 | 535.9 | 4.42× faster |
| Output reuse: fmin | 512 × 3, float64 | 1,861.4 | 421.5 | 4.42× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,599.5 | 588.5 | 4.42× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,769.5 | 852.5 | 4.42× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 3,338.5 | 754.0 | 4.43× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,720.0 | 1,291.0 | 4.43× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 3,719.5 | 837.5 | 4.44× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,539.5 | 1,022.0 | 4.44× faster |
| integer pow | 1,024 elements, int64 | 2,366.4 | 532.7 | 4.44× faster |
| Output reuse: minimum | 512 × 3, float64 | 1,909.8 | 429.4 | 4.45× faster |
| Output reuse: maximum | 512 × 3, float64 | 1,914.2 | 429.2 | 4.46× faster |
| ravel multi index | 1,024 elements | 5,659.0 | 1,268.3 | 4.46× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 5,622.0 | 1,260.0 | 4.46× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 5,591.0 | 1,252.5 | 4.46× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 4,399.0 | 984.0 | 4.47× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 5,797.5 | 1,296.5 | 4.47× faster |
| vecdot | 3 elements | 718.2 | 160.6 | 4.47× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,552.0 | 570.5 | 4.47× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,606.0 | 582.5 | 4.47× faster |
| 2D vector addition | existing row, tuple as right operand | 669.4 | 149.6 | 4.47× faster |
| interp | 1,024 elements | 7,288.9 | 1,626.5 | 4.48× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,588.5 | 1,246.0 | 4.49× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 3,469.4 | 771.8 | 4.50× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,566.5 | 570.5 | 4.50× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,631.5 | 1,029.5 | 4.50× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,918.0 | 870.5 | 4.50× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 906.0 | 201.0 | 4.51× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,339.5 | 297.0 | 4.51× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 5,363.5 | 1,187.5 | 4.52× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 3,349.4 | 740.8 | 4.52× faster |
| broadcast to | 1,024 elements | 2,089.2 | 461.7 | 4.53× faster |
| Output reuse: fabs | 512 × 3, float64 | 2,420.8 | 534.9 | 4.53× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,552.5 | 564.0 | 4.53× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 2,832.2 | 625.8 | 4.53× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,870.4 | 413.1 | 4.53× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 2,871.5 | 634.2 | 4.53× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,448.0 | 540.5 | 4.53× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 5,328.5 | 1,175.0 | 4.53× faster |
| Arguments: std dtype | 512 × 3, float64 | 29,348.5 | 6,471.2 | 4.54× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 8,424.5 | 1,852.0 | 4.55× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 8,085.5 | 1,776.5 | 4.55× faster |
| bincount | 1,024 elements | 1,276.8 | 280.4 | 4.55× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 4,553.5 | 999.5 | 4.56× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,553.5 | 560.0 | 4.56× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 2,393.5 | 524.0 | 4.57× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,335.0 | 511.0 | 4.57× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,475.0 | 541.5 | 4.57× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 4,205.0 | 919.0 | 4.58× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,644.5 | 577.5 | 4.58× faster |
| broadcast to | 3 elements | 2,116.5 | 462.0 | 4.58× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 6,386.0 | 1,393.0 | 4.58× faster |
| determinant | 32 × 32 | 9,659.5 | 2,107.0 | 4.58× faster |
| 2D vector addition | existing row, tuple as left operand | 672.2 | 146.1 | 4.60× faster |
| Output reuse: stack | 512 × 3, float64 | 6,996.0 | 1,520.5 | 4.60× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,008.5 | 870.5 | 4.60× faster |
| integer operator.matmul | 3 elements, int64 | 748.5 | 162.5 | 4.61× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,621.0 | 569.0 | 4.61× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 4,976.5 | 1,079.5 | 4.61× faster |
| Arguments: diff order axis | 8 × 3, float64 | 3,876.8 | 840.6 | 4.61× faster |
| linalg.det | 32 × 32 | 9,692.3 | 2,100.6 | 4.61× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,497.0 | 540.5 | 4.62× faster |
| matmul | 3 elements | 752.0 | 162.7 | 4.62× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,369.5 | 512.5 | 4.62× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 20,669.0 | 4,468.5 | 4.63× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,890.0 | 1,056.5 | 4.63× faster |
| Output reuse: remainder | 512 × 3, float64 | 12,099.2 | 2,609.7 | 4.64× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 671.2 | 144.7 | 4.64× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,583.0 | 987.5 | 4.64× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 672.6 | 144.9 | 4.64× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 5,161.0 | 1,111.0 | 4.65× faster |
| 3D vector addition | existing row, tuple as right operand | 701.5 | 151.0 | 4.65× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 20,825.5 | 4,482.5 | 4.65× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 27,792.0 | 5,977.0 | 4.65× faster |
| integer operator.power | 1,024 elements, int64 | 2,377.3 | 511.1 | 4.65× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 930.5 | 200.0 | 4.65× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 5,464.5 | 1,174.5 | 4.65× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,752.7 | 591.5 | 4.65× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,605.0 | 559.5 | 4.66× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,532.5 | 543.5 | 4.66× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,500.5 | 536.5 | 4.66× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,488.5 | 533.5 | 4.66× faster |
| Output reuse: sum Boolean rows | 8 × 64, bool | 2,301.5 | 493.1 | 4.67× faster |
| Array protocol: repr | 1,024 int64 elements | 30,538.9 | 6,542.3 | 4.67× faster |
| Arguments: std ddof | 512 × 3, float64 | 29,457.9 | 6,308.4 | 4.67× faster |
| Output reuse: var | 512 × 3, float64 | 28,362.2 | 6,069.0 | 4.67× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 28,341.5 | 6,062.0 | 4.68× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 6,038.0 | 1,289.5 | 4.68× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,410.5 | 513.5 | 4.69× faster |
| fabs | 1,024 elements | 1,783.9 | 380.0 | 4.69× faster |
| count nonzero | 1,024 elements | 780.4 | 166.1 | 4.70× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,160.5 | 247.0 | 4.70× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 671.0 | 142.7 | 4.70× faster |
| Arguments: std correction | 512 × 3, float64 | 29,664.6 | 6,296.9 | 4.71× faster |
| 2D vector subtraction | existing row, tuple as left operand | 694.0 | 147.3 | 4.71× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,578.0 | 546.5 | 4.72× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,625.5 | 556.0 | 4.72× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 5,564.0 | 1,177.5 | 4.73× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,473.0 | 523.0 | 4.73× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 940.0 | 198.5 | 4.74× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,663.5 | 562.0 | 4.74× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,427.0 | 512.0 | 4.74× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,353.5 | 285.5 | 4.74× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,567.5 | 541.5 | 4.74× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,601.0 | 547.5 | 4.75× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,402.5 | 505.5 | 4.75× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 5,857.5 | 1,232.0 | 4.75× faster |
| 2D vector subtraction | existing row, tuple as right operand | 693.8 | 145.8 | 4.76× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,409.0 | 506.0 | 4.76× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,551.0 | 535.5 | 4.76× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 4,851.0 | 1,017.5 | 4.77× faster |
| 3D vector subtraction | existing row, tuple as right operand | 700.4 | 146.9 | 4.77× faster |
| Arguments: var correction | 512 × 3, float64 | 28,092.1 | 5,889.7 | 4.77× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 21,157.0 | 4,435.5 | 4.77× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,410.0 | 505.0 | 4.77× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 1,158.0 | 242.5 | 4.78× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,285.0 | 269.0 | 4.78× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,408.0 | 504.0 | 4.78× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 5,874.0 | 1,229.0 | 4.78× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,468.5 | 515.5 | 4.79× faster |
| 3D vector addition | existing row, tuple as left operand | 706.6 | 147.3 | 4.80× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 10,124.3 | 2,107.5 | 4.80× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 5,380.5 | 1,120.0 | 4.80× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,164.0 | 242.0 | 4.81× faster |
| Arguments: var ddof | 512 × 3, float64 | 28,465.8 | 5,916.4 | 4.81× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 972.5 | 202.0 | 4.81× faster |
| Output reuse: logical xor | 512 × 3, float64 | 1,992.8 | 413.9 | 4.81× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,589.5 | 537.5 | 4.82× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,681.5 | 556.5 | 4.82× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 704.4 | 146.0 | 4.82× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,139.5 | 236.0 | 4.83× faster |
| Arguments: array split axis | 8 × 3, float64 | 5,153.5 | 1,067.0 | 4.83× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 705.8 | 146.1 | 4.83× faster |
| Arguments: var dtype | 512 × 3, float64 | 28,194.3 | 5,827.7 | 4.84× faster |
| Output reuse: argmin | 512 × 3, float64 | 4,023.7 | 831.2 | 4.84× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,450.5 | 506.0 | 4.84× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,179.5 | 243.5 | 4.84× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 22,286.5 | 4,594.0 | 4.85× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,341.5 | 276.5 | 4.85× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 21,465.0 | 4,424.0 | 4.85× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,502.0 | 515.5 | 4.85× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,547.0 | 1,141.5 | 4.86× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 22,320.5 | 4,588.5 | 4.86× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,571.0 | 528.0 | 4.87× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,520.5 | 517.5 | 4.87× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 22,462.0 | 4,610.5 | 4.87× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,420.0 | 496.0 | 4.88× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 8,928.5 | 1,829.0 | 4.88× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 9,187.0 | 1,881.5 | 4.88× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 22,229.0 | 4,547.0 | 4.89× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 5,567.5 | 1,138.0 | 4.89× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,378.5 | 486.0 | 4.89× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,629.0 | 945.5 | 4.90× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,460.0 | 501.0 | 4.91× faster |
| 3D vector subtraction | existing row, tuple as left operand | 730.0 | 148.5 | 4.92× faster |
| repeat | 1,024 elements | 2,870.0 | 583.5 | 4.92× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 713.4 | 144.9 | 4.92× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 1,135.5 | 230.5 | 4.93× faster |
| array | 1,024 elements | 30,132.0 | 6,113.9 | 4.93× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 676.3 | 137.0 | 4.94× faster |
| Arguments: array split axis | 512 × 3, float64 | 5,237.3 | 1,059.9 | 4.94× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,432.5 | 492.0 | 4.94× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 5,246.0 | 1,060.5 | 4.95× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,145.5 | 231.5 | 4.95× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,051.5 | 212.5 | 4.95× faster |
| interp.unordered | 1,024 elements | 61,368.8 | 12,392.9 | 4.95× faster |
| array split | 1,024 elements | 5,562.5 | 1,121.6 | 4.96× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,178.0 | 237.5 | 4.96× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,517.5 | 506.0 | 4.98× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,585.0 | 519.0 | 4.98× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,420.0 | 485.0 | 4.99× faster |
| outer | 3 elements | 1,724.6 | 345.3 | 4.99× faster |
| Arguments: index memoryview | 512 × 3, float64 | 7,468.5 | 1,495.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,486.5 | 496.5 | 5.01× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 3,519.5 | 701.3 | 5.02× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,391.5 | 476.5 | 5.02× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 5,068.0 | 1,008.5 | 5.03× faster |
| meshgrid | two 3-element vectors | 10,486.9 | 2,084.0 | 5.03× faster |
| Arguments: prod dtype | 8 × 3, float64 | 2,176.4 | 432.5 | 5.03× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 4,288.0 | 851.5 | 5.04× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,282.5 | 254.0 | 5.05× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,462.5 | 487.5 | 5.05× faster |
| nonzero | 1,024 elements | 2,902.1 | 573.5 | 5.06× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 5,279.5 | 1,043.0 | 5.06× faster |
| Array method: mean | 1,024 elements | 2,260.2 | 446.5 | 5.06× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,466.0 | 487.0 | 5.06× faster |
| split | 1,024 elements | 6,192.7 | 1,220.2 | 5.08× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,335.0 | 263.0 | 5.08× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,564.5 | 898.5 | 5.08× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 4,819.0 | 948.5 | 5.08× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,095.0 | 1,002.5 | 5.08× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,446.0 | 479.0 | 5.11× faster |
| indices | 32 × 32 | 3,245.7 | 635.1 | 5.11× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,505.0 | 489.5 | 5.12× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 3,978.2 | 777.0 | 5.12× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,173.0 | 229.0 | 5.12× faster |
| flatnonzero | 1,024 elements | 3,396.8 | 662.4 | 5.13× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 6,559.5 | 1,277.5 | 5.13× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 710.2 | 138.1 | 5.14× faster |
| Output reuse: cumprod | 512 × 3, float64 | 8,726.2 | 1,694.6 | 5.15× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,465.0 | 478.0 | 5.16× faster |
| prod | 1,024 elements | 2,370.0 | 459.0 | 5.16× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,312.0 | 447.0 | 5.17× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,479.5 | 479.0 | 5.18× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 1,248.2 | 241.1 | 5.18× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 1,065.0 | 205.5 | 5.18× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,354.0 | 453.0 | 5.20× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 5,217.0 | 1,002.5 | 5.20× faster |
| split | 3 elements | 5,451.3 | 1,046.0 | 5.21× faster |
| array split | 3 elements | 4,850.6 | 930.4 | 5.21× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 2,188.5 | 419.5 | 5.22× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 4,357.0 | 834.0 | 5.22× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 4,845.0 | 926.0 | 5.23× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,023.0 | 960.0 | 5.23× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,481.0 | 473.5 | 5.24× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 4,787.5 | 913.0 | 5.24× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,055.5 | 1,154.0 | 5.25× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,343.5 | 445.5 | 5.26× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,861.5 | 1,112.0 | 5.27× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 4,862.0 | 918.5 | 5.29× faster |
| arctan2 | 1,024 elements | 16,741.8 | 3,152.2 | 5.31× faster |
| zeros like: dtype=bool | 8 elements | 1,059.8 | 199.5 | 5.31× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,936.0 | 1,117.0 | 5.31× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,478.5 | 466.0 | 5.32× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,559.0 | 481.0 | 5.32× faster |
| searchsorted | 3 elements | 877.8 | 164.7 | 5.33× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 2,187.5 | 410.0 | 5.34× faster |
| Array method: sum | 3 elements | 550.9 | 103.2 | 5.34× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,464.5 | 460.0 | 5.36× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 9,598.8 | 1,789.4 | 5.36× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 5,938.0 | 1,103.5 | 5.38× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 41,281.0 | 7,671.5 | 5.38× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,398.5 | 445.0 | 5.39× faster |
| Output reuse: mean | 512 × 3, float64 | 11,225.2 | 2,081.6 | 5.39× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,366.0 | 253.0 | 5.40× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,863.5 | 900.0 | 5.40× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 4,770.0 | 882.5 | 5.41× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,338.0 | 431.5 | 5.42× faster |
| sum function: out | 8 × 4 × 3, float64 | 2,698.2 | 497.9 | 5.42× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 4,368.5 | 805.5 | 5.42× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,423.0 | 262.0 | 5.43× faster |
| sinh | 1,024 elements | 13,921.3 | 2,551.6 | 5.46× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,319.5 | 424.5 | 5.46× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,695.0 | 858.5 | 5.47× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,442.5 | 262.5 | 5.50× faster |
| around | 3 elements | 958.8 | 174.0 | 5.51× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,280.5 | 412.5 | 5.53× faster |
| Arguments: interp period | 8 elements | 9,104.2 | 1,645.8 | 5.53× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,593.0 | 468.5 | 5.53× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,386.5 | 431.0 | 5.54× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,377.5 | 428.0 | 5.55× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,656.5 | 838.0 | 5.56× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 4,958.5 | 890.0 | 5.57× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,436.5 | 436.5 | 5.58× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 6,783.5 | 1,214.0 | 5.59× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 40,783.0 | 7,289.0 | 5.60× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 1,044.5 | 186.5 | 5.60× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,812.5 | 859.0 | 5.60× faster |
| argsort | 3 elements, non-monotonic | 1,137.9 | 203.1 | 5.60× faster |
| Array method: all | 3 elements | 992.9 | 177.1 | 5.61× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 5,542.4 | 988.1 | 5.61× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,532.0 | 451.0 | 5.61× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,424.5 | 430.0 | 5.64× faster |
| zeros like: dtype=float | 8 elements | 1,058.0 | 187.6 | 5.64× faster |
| zeros like: dtype=int | 8 elements | 1,071.5 | 189.7 | 5.65× faster |
| Output reuse: argmax | 512 × 3, float64 | 4,937.8 | 873.4 | 5.65× faster |
| interp.periodic | 3 elements | 8,600.7 | 1,518.2 | 5.67× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,501.0 | 441.0 | 5.67× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,307.0 | 406.0 | 5.68× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,608.0 | 455.5 | 5.73× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,391.0 | 417.0 | 5.73× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 6,775.5 | 1,180.5 | 5.74× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,569.0 | 446.5 | 5.75× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,297.0 | 399.0 | 5.76× faster |
| zeros like: dtype=bool | 512 elements | 1,152.4 | 200.1 | 5.76× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 3,917.5 | 678.0 | 5.78× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,301.0 | 397.5 | 5.79× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,415.0 | 244.0 | 5.80× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,558.0 | 440.0 | 5.81× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 919.8 | 158.2 | 5.81× faster |
| Output reuse: round | 8 × 3, float64 | 939.9 | 161.6 | 5.82× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,394.0 | 411.5 | 5.82× faster |
| in-place right shift | 3 elements | 846.5 | 145.5 | 5.82× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 3,205.2 | 550.4 | 5.82× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,618.0 | 449.5 | 5.82× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,363.0 | 234.0 | 5.82× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 2,822.5 | 483.1 | 5.84× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 6,877.5 | 1,175.0 | 5.85× faster |
| Output reuse: sinh | 512 × 3, float64 | 21,089.9 | 3,596.7 | 5.86× faster |
| zeros like: dtype=int | 512 elements | 1,307.1 | 222.8 | 5.87× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 3,677.0 | 625.5 | 5.88× faster |
| ptp | 3 elements | 1,936.3 | 329.1 | 5.88× faster |
| Output reuse: hypot | 512 × 3, float64 | 12,536.8 | 2,123.5 | 5.90× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 6,246.5 | 1,058.0 | 5.90× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,462.5 | 416.5 | 5.91× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 6,440.5 | 1,084.5 | 5.94× faster |
| Arguments: prod dtype | 512 × 3, float64 | 9,374.3 | 1,575.1 | 5.95× faster |
| argmin | 3 elements | 893.6 | 149.8 | 5.97× faster |
| zeros like: dtype=float | 512 elements | 1,321.5 | 221.2 | 5.97× faster |
| in-place bitwise and | 3 elements | 850.5 | 142.0 | 5.99× faster |
| in-place bitwise or | 3 elements | 852.0 | 142.0 | 6.00× faster |
| in-place bitwise xor | 3 elements | 850.5 | 141.5 | 6.01× faster |
| isclose | 1,024 elements | 16,926.2 | 2,809.6 | 6.02× faster |
| 2D roll | 48 × 64, shifts (1, -1) | 9,458.1 | 1,569.6 | 6.03× faster |
| in-place mod | 3 elements | 844.0 | 140.0 | 6.03× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 3,593.0 | 595.0 | 6.04× faster |
| in-place left shift | 3 elements | 857.5 | 142.0 | 6.04× faster |
| argmax | 3 elements | 895.1 | 148.1 | 6.04× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 2,631.4 | 435.1 | 6.05× faster |
| Arguments: sort descending | 512 × 3, float64 | 11,618.2 | 1,918.8 | 6.05× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,755.2 | 289.5 | 6.06× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 4,959.4 | 817.1 | 6.07× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 3,766.0 | 617.0 | 6.10× faster |
| sum | 1,024 elements | 1,552.1 | 253.3 | 6.13× faster |
| hstack | 3 elements | 1,197.8 | 195.2 | 6.14× faster |
| Array method: mean | 3 elements | 1,871.7 | 303.5 | 6.17× faster |
| Output reuse: nanmax across rows | 8 × 33, float64 | 3,516.0 | 570.1 | 6.17× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 8,342.5 | 1,352.0 | 6.17× faster |
| Arguments: clip aliases | 8 × 3, float64 | 2,149.0 | 347.8 | 6.18× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 4,303.0 | 692.0 | 6.22× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 18,231.0 | 2,908.9 | 6.27× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 27,063.0 | 4,314.5 | 6.27× faster |
| inner | 3 elements | 731.5 | 116.6 | 6.27× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 8,738.5 | 1,392.5 | 6.28× faster |
| 2D vector cross product | pre-existing rows | 444.3 | 70.8 | 6.28× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 2,715.7 | 431.6 | 6.29× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 8,743.5 | 1,385.0 | 6.31× faster |
| Output reuse: cumsum | 512 × 3, float64 | 8,519.7 | 1,348.2 | 6.32× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 8,597.5 | 1,359.5 | 6.32× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 26,705.0 | 4,219.0 | 6.33× faster |
| operator.matmul | 3 elements | 823.2 | 129.6 | 6.35× faster |
| Output reuse: nansum | 512 × 3, float64 | 12,889.9 | 2,026.2 | 6.36× faster |
| Output reuse: vecdot | 512 × 3, float64 | 4,628.5 | 727.5 | 6.36× faster |
| Output reuse: take | 512 × 3, float64 | 3,597.4 | 560.6 | 6.42× faster |
| ones like | 3 elements | 1,051.3 | 162.7 | 6.46× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 6,970.5 | 1,077.5 | 6.47× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 6,913.0 | 1,068.5 | 6.47× faster |
| Output reuse: amin | 512 × 3, float64 | 18,832.6 | 2,879.6 | 6.54× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,403.5 | 367.5 | 6.54× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 68,996.4 | 10,527.7 | 6.55× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 4,206.4 | 641.4 | 6.56× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 26,598.0 | 4,049.5 | 6.57× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,237.5 | 340.5 | 6.57× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 2,271.0 | 341.0 | 6.66× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 68,623.6 | 10,297.1 | 6.66× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,140.0 | 321.0 | 6.67× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 6,315.8 | 945.8 | 6.68× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,134.0 | 319.5 | 6.68× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,822.9 | 271.7 | 6.71× faster |
| Output reuse: all | 512 × 3, float64 | 8,303.8 | 1,233.6 | 6.73× faster |
| Output reuse: sum | 8 × 3, float64 | 1,832.2 | 271.2 | 6.76× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,133.0 | 314.5 | 6.78× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 2,437.5 | 358.0 | 6.81× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,342.0 | 343.0 | 6.83× faster |
| round | 3 elements | 912.1 | 133.0 | 6.86× faster |
| mod | 1,024 elements | 8,051.7 | 1,171.4 | 6.87× faster |
| remainder | 1,024 elements | 8,054.3 | 1,168.9 | 6.89× faster |
| zeros like | 1,024 elements | 1,215.7 | 176.0 | 6.91× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 7,724.0 | 1,115.0 | 6.93× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 7,694.5 | 1,109.5 | 6.94× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,280.5 | 328.0 | 6.95× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,143.0 | 307.5 | 6.97× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 8,066.5 | 1,156.0 | 6.98× faster |
| cumsum | 3 elements | 1,263.4 | 180.5 | 7.00× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,506.0 | 358.0 | 7.00× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 17,598.0 | 2,512.5 | 7.00× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,824.5 | 403.0 | 7.01× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 4,378.0 | 615.8 | 7.11× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,143.0 | 299.0 | 7.17× faster |
| linspace | 1,024 elements | 5,427.7 | 757.0 | 7.17× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,302.0 | 321.0 | 7.17× faster |
| tile | 1,024 elements | 2,853.3 | 397.5 | 7.18× faster |
| ones | 3 elements | 777.3 | 107.8 | 7.21× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,345.0 | 324.5 | 7.23× faster |
| Arguments: unique options | 512 elements | 31,143.5 | 4,308.1 | 7.23× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 62,239.1 | 8,605.6 | 7.23× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,312.0 | 319.5 | 7.24× faster |
| Output reuse: nanmin across rows | 8 × 33, float64 | 3,570.0 | 491.9 | 7.26× faster |
| unique: return index, return counts, return inverse | 512 elements | 32,004.1 | 4,401.5 | 7.27× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,456.1 | 200.1 | 7.28× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,836.5 | 389.5 | 7.28× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,831.0 | 388.5 | 7.29× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,771.1 | 243.0 | 7.29× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,717.5 | 372.0 | 7.31× faster |
| Output reuse: prod | 8 × 3, float64 | 1,777.6 | 242.8 | 7.32× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,754.0 | 375.5 | 7.33× faster |
| 2D vector dot product | pre-existing rows | 517.8 | 70.6 | 7.33× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 62,737.2 | 8,543.3 | 7.34× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,806.0 | 381.5 | 7.36× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 3,026.0 | 411.0 | 7.36× faster |
| indices | 2 × 2 | 2,301.5 | 312.1 | 7.37× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 11,616.5 | 1,574.5 | 7.38× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,170.0 | 294.0 | 7.38× faster |
| var | 1,024 elements | 9,951.5 | 1,346.7 | 7.39× faster |
| clip | 3 elements | 1,667.6 | 224.8 | 7.42× faster |
| Output reuse: all | 8 × 3, float64 | 1,800.0 | 242.3 | 7.43× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,877.0 | 387.0 | 7.43× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,498.0 | 335.5 | 7.45× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,193.5 | 293.5 | 7.47× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,279.5 | 305.0 | 7.47× faster |
| Output reuse: logical and | 8 × 3, float64 | 1,624.2 | 217.3 | 7.47× faster |
| mean method: out | 8 × 4 × 3, float64 | 4,363.8 | 583.6 | 7.48× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,815.0 | 643.5 | 7.48× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,193.0 | 293.0 | 7.48× faster |
| diagflat | 32 elements | 3,973.8 | 530.4 | 7.49× faster |
| random.uniform | 3 elements | 1,651.1 | 219.7 | 7.52× faster |
| Output reuse: amin | 8 × 3, float64 | 2,024.4 | 268.7 | 7.53× faster |
| Output reuse: logical and | 512 × 3, float64 | 3,575.6 | 474.4 | 7.54× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,273.0 | 301.5 | 7.54× faster |
| std | 1,024 elements | 10,511.3 | 1,393.6 | 7.54× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,673.5 | 354.0 | 7.55× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,629.5 | 348.0 | 7.56× faster |
| Output reuse: nanmax | 512 × 3, float64 | 19,873.1 | 2,628.9 | 7.56× faster |
| Output reuse: take | 8 × 3, float64 | 1,553.7 | 205.5 | 7.56× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,815.5 | 371.0 | 7.59× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,436.0 | 320.5 | 7.60× faster |
| Output reuse: logical xor | 8 × 3, float64 | 1,609.9 | 211.8 | 7.60× faster |
| dot | 3 elements | 541.1 | 71.1 | 7.61× faster |
| Arguments: argsort descending | 512 × 3, float64 | 12,502.2 | 1,624.2 | 7.70× faster |
| 3D vector dot product | pre-existing rows | 542.3 | 70.4 | 7.70× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,370.5 | 307.5 | 7.71× faster |
| Output reuse: amax | 8 × 3, float64 | 2,018.6 | 261.6 | 7.72× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,536.0 | 328.5 | 7.72× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 4,353.3 | 563.8 | 7.72× faster |
| Output reuse: prod | 512 × 3, float64 | 8,580.4 | 1,110.6 | 7.73× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,423.0 | 313.5 | 7.73× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,071.5 | 397.0 | 7.74× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,786.0 | 359.5 | 7.75× faster |
| Output reuse: any | 8 × 3, float64 | 1,817.4 | 234.1 | 7.76× faster |
| isneginf | 3 elements | 1,215.6 | 156.4 | 7.77× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 21,664.0 | 2,774.0 | 7.81× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,660.5 | 340.0 | 7.83× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 4,729.2 | 598.8 | 7.90× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,882.0 | 362.0 | 7.96× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 2,480.0 | 310.5 | 7.99× faster |
| mean | 1,024 elements | 2,567.6 | 320.7 | 8.01× faster |
| zeros like | 3 elements | 925.1 | 115.4 | 8.02× faster |
| operator.divmod | 1,024 elements | 10,150.5 | 1,246.0 | 8.15× faster |
| unique with inverse indices | 512 elements, int64, reversed | 29,864.5 | 3,650.5 | 8.18× faster |
| sort | 1,024 elements, non-monotonic, repeated | 20,077.1 | 2,453.4 | 8.18× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,314.0 | 282.0 | 8.21× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,179.0 | 265.5 | 8.21× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,772.0 | 337.5 | 8.21× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,460.1 | 177.6 | 8.22× faster |
| diagflat | 3 elements | 3,611.4 | 438.9 | 8.23× faster |
| Output reuse: amax | 512 × 3, float64 | 18,861.8 | 2,289.2 | 8.24× faster |
| any | 3 elements | 1,746.9 | 211.6 | 8.26× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,467.5 | 297.5 | 8.29× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,505.5 | 302.0 | 8.30× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,163.0 | 260.5 | 8.30× faster |
| Output reuse: logical or | 8 × 3, float64 | 1,591.7 | 191.6 | 8.31× faster |
| Output reuse: isneginf | 8 × 3, float64 | 1,236.7 | 148.7 | 8.32× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 2,143.0 | 257.0 | 8.34× faster |
| prod | 3 elements | 1,264.3 | 151.4 | 8.35× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 15,620.0 | 1,853.0 | 8.43× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,722.0 | 560.0 | 8.43× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 4,894.8 | 579.3 | 8.45× faster |
| integer divmod | 1,024 elements, int64 | 10,175.9 | 1,201.2 | 8.47× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,211.5 | 378.5 | 8.48× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,984.0 | 349.0 | 8.55× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,540.5 | 296.5 | 8.57× faster |
| unique: return index | 8 elements | 4,886.5 | 562.7 | 8.68× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 8,550.0 | 980.6 | 8.72× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,399.0 | 618.5 | 8.73× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,211.0 | 253.0 | 8.74× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 27,586.0 | 3,155.0 | 8.74× faster |
| Arguments: index memoryview | 8 × 3, float64 | 1,692.3 | 193.5 | 8.75× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 15,225.0 | 1,731.0 | 8.80× faster |
| determinant | 3 × 3 | 2,345.5 | 265.9 | 8.82× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,546.0 | 288.5 | 8.82× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,745.5 | 196.9 | 8.86× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,569.5 | 286.0 | 8.98× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,282.5 | 586.5 | 9.01× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,315.0 | 367.5 | 9.02× faster |
| mean function: out | 8 × 4 × 3, float64 | 4,870.8 | 539.8 | 9.02× faster |
| squared length | 3 elements | 585.8 | 64.9 | 9.03× faster |
| linalg.det | 3 × 3 | 2,411.9 | 266.8 | 9.04× faster |
| linspace: dtype=int64 | 8 samples | 5,900.4 | 651.4 | 9.06× faster |
| cumprod | 3 elements | 1,267.3 | 139.9 | 9.06× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 26,154.7 | 2,871.0 | 9.11× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 2,513.5 | 275.5 | 9.12× faster |
| Output reuse: nanmin | 512 × 3, float64 | 19,889.4 | 2,169.9 | 9.17× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 20,035.3 | 2,183.4 | 9.18× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,355.0 | 256.5 | 9.18× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,966.0 | 320.5 | 9.25× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,103.5 | 335.0 | 9.26× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 20,211.5 | 2,179.0 | 9.28× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 20,889.2 | 2,249.9 | 9.28× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 28,234.5 | 3,040.5 | 9.29× faster |
| 2D vector squared length | pre-existing rows | 591.5 | 63.5 | 9.31× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,348.0 | 252.0 | 9.32× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,357.5 | 253.0 | 9.32× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 4,893.1 | 522.0 | 9.37× faster |
| 3D vector squared length | pre-existing rows | 597.3 | 63.4 | 9.42× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,435.5 | 253.5 | 9.61× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 5,757.6 | 596.9 | 9.65× faster |
| isposinf | 3 elements | 1,545.2 | 158.3 | 9.76× faster |
| any | 1,024 elements | 2,092.0 | 212.9 | 9.83× faster |
| linspace: dtype=bool | 8 samples | 5,445.6 | 552.5 | 9.86× faster |
| linspace: dtype=float64 | 8 samples | 5,097.3 | 512.2 | 9.95× faster |
| Arguments: sort descending | 8 × 3, float64 | 2,644.0 | 264.9 | 9.98× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,753.6 | 175.4 | 10.00× faster |
| Output reuse: nanmin | 8 × 3, float64 | 2,799.3 | 273.8 | 10.22× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 9,053.3 | 878.4 | 10.31× faster |
| linspace: endpoint=False | 8 samples | 4,080.4 | 395.2 | 10.32× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,557.5 | 150.7 | 10.34× faster |
| Output reuse: nanmax | 8 × 3, float64 | 2,865.4 | 275.9 | 10.39× faster |
| allclose | 1,024 elements | 19,016.4 | 1,823.1 | 10.43× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 2,034.7 | 192.5 | 10.57× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 61,581.8 | 5,763.8 | 10.68× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 61,694.5 | 5,763.1 | 10.71× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 61,348.6 | 5,727.1 | 10.71× faster |
| vector norm: ord=3, axis=0 | 8 elements | 3,752.0 | 349.7 | 10.73× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 3,692.9 | 343.7 | 10.74× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 15,254.5 | 1,399.0 | 10.90× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 63,548.2 | 5,794.2 | 10.97× faster |
| linspace: retstep=True | 8 samples | 4,628.5 | 421.8 | 10.97× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 12,628.0 | 1,146.0 | 11.02× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 15,258.0 | 1,381.5 | 11.04× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 64,440.6 | 5,823.8 | 11.07× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 64,558.3 | 5,804.5 | 11.12× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 63,915.6 | 5,742.7 | 11.13× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 18,071.6 | 1,614.4 | 11.19× faster |
| amax | 3 elements | 1,217.9 | 108.7 | 11.20× faster |
| sum | 3 elements | 1,273.2 | 113.4 | 11.23× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 12,939.0 | 1,150.5 | 11.25× faster |
| unravel index | 1,024 elements | 15,496.8 | 1,368.5 | 11.32× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,471.5 | 394.5 | 11.33× faster |
| 2D roll | 8 × 12, shifts (1, -1) | 7,735.0 | 681.5 | 11.35× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 6,393.1 | 561.2 | 11.39× faster |
| amin | 3 elements | 1,259.1 | 110.5 | 11.39× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 2,940.3 | 257.5 | 11.42× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 12,363.0 | 1,081.5 | 11.43× faster |
| Output reuse: ptp | 8 × 3, float64 | 3,083.7 | 269.6 | 11.44× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 12,483.0 | 1,084.5 | 11.51× faster |
| mean | 3 elements | 2,149.1 | 180.3 | 11.92× faster |
| tile | 3 elements | 2,303.6 | 192.8 | 11.95× faster |
| nansum | 1,024 elements, finite/NaN | 6,726.3 | 559.4 | 12.02× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 13,656.0 | 1,135.5 | 12.03× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,685.5 | 386.5 | 12.12× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 13,938.5 | 1,130.5 | 12.33× faster |
| integer remainder | 1,024 elements, int64 | 8,357.4 | 671.9 | 12.44× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 13,493.0 | 1,081.0 | 12.48× faster |
| integer mod | 1,024 elements, int64 | 8,360.6 | 669.8 | 12.48× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 13,539.5 | 1,079.0 | 12.55× faster |
| roll | 1,024 elements | 6,523.2 | 515.5 | 12.65× faster |
| 3D vector length (norm) | pre-existing rows | 1,039.8 | 81.8 | 12.71× faster |
| 2D vector length (norm) | pre-existing rows | 1,035.1 | 81.3 | 12.73× faster |
| linalg.norm | 3 elements | 1,042.9 | 81.8 | 12.75× faster |
| integer operator.remainder | 1,024 elements, int64 | 8,475.2 | 658.3 | 12.87× faster |
| Output reuse: any | 512 × 3, float64 | 7,462.3 | 579.4 | 12.88× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,410.5 | 341.0 | 12.93× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 74,105.6 | 5,704.8 | 12.99× faster |
| all | 3 elements | 1,665.9 | 126.8 | 13.14× faster |
| integer floor divide | 1,024 elements, int64 | 8,366.8 | 634.6 | 13.18× faster |
| unique with inverse indices | 512 elements, float64, reversed | 29,926.5 | 2,231.5 | 13.41× faster |
| 3D vector distance | pre-existing rows | 1,514.6 | 112.5 | 13.46× faster |
| squared distance | 3 elements | 978.2 | 72.6 | 13.47× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,606.0 | 341.5 | 13.49× faster |
| distance | 3 elements | 1,518.1 | 112.2 | 13.53× faster |
| 2D vector distance | pre-existing rows | 1,515.6 | 111.4 | 13.61× faster |
| operator.floordiv | 1,024 elements | 8,471.2 | 621.8 | 13.62× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 14,954.5 | 1,093.0 | 13.68× faster |
| 3D vector squared distance | pre-existing rows | 973.3 | 71.0 | 13.71× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 64,042.4 | 4,668.0 | 13.72× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 17,437.5 | 1,267.0 | 13.76× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 28,460.5 | 2,067.0 | 13.77× faster |
| argwhere | 3 elements | 1,994.6 | 144.7 | 13.78× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 16,391.8 | 1,187.7 | 13.80× faster |
| unique: axis=0, return counts | 512 × 2 | 198,954.6 | 14,397.5 | 13.82× faster |
| Output reuse: mean | 8 × 3, float64 | 3,803.9 | 272.4 | 13.96× faster |
| 2D vector squared distance | pre-existing rows | 982.9 | 70.2 | 14.00× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 64,051.7 | 4,565.2 | 14.03× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 12,788.0 | 903.4 | 14.16× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 4,905.0 | 346.5 | 14.16× faster |
| random.seed | seed value | 1,366.6 | 96.4 | 14.18× faster |
| unique: axis=0, return index | 512 × 2 | 205,872.7 | 14,215.0 | 14.48× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 273,028.7 | 18,833.5 | 14.50× faster |
| Output reuse: logical or | 512 × 3, float64 | 2,921.2 | 201.5 | 14.50× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 11,979.0 | 820.0 | 14.61× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 69,005.8 | 4,677.7 | 14.75× faster |
| Output reuse: ptp | 512 × 3, float64 | 36,731.5 | 2,489.7 | 14.75× faster |
| normalize | 3 elements | 1,703.7 | 115.2 | 14.79× faster |
| linspace: array endpoints, axis=1 | 512 samples | 23,280.4 | 1,573.1 | 14.80× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 28,896.5 | 1,951.0 | 14.81× faster |
| vector norm: ord=0, axis=0 | 8 elements | 2,515.4 | 169.2 | 14.87× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 70,063.8 | 4,710.7 | 14.87× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,588.0 | 374.0 | 14.94× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 12,391.0 | 825.0 | 15.02× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 12,069.0 | 799.5 | 15.10× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 28,973.0 | 1,912.5 | 15.15× faster |
| 3D vector normalization | pre-existing rows | 1,736.4 | 114.4 | 15.18× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 4,710.0 | 310.0 | 15.19× faster |
| random.randint | 3 elements | 4,148.6 | 272.7 | 15.21× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 3,758.5 | 245.5 | 15.31× faster |
| 2D vector normalization | pre-existing rows | 1,746.3 | 113.7 | 15.36× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 11,975.0 | 776.5 | 15.42× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 229,524.3 | 14,878.2 | 15.43× faster |
| Output reuse: var | 8 × 3, float64 | 9,553.9 | 604.3 | 15.81× faster |
| roll | 3 elements | 5,873.5 | 369.3 | 15.90× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 12,701.5 | 778.0 | 16.33× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 3,060.7 | 186.7 | 16.39× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 13,082.5 | 795.0 | 16.46× faster |
| nanmax | 3 elements, finite/NaN | 2,253.4 | 135.4 | 16.64× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 13,023.0 | 777.0 | 16.76× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 13,096.5 | 779.0 | 16.81× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,907.5 | 351.0 | 16.83× faster |
| Output reuse: std | 8 × 3, float64 | 10,082.6 | 598.6 | 16.84× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 3,930.5 | 233.0 | 16.87× faster |
| mean method: out | 512 × 4 × 3, float64 | 62,845.3 | 3,713.5 | 16.92× faster |
| mean function: out | 512 × 4 × 3, float64 | 61,815.0 | 3,641.5 | 16.98× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 63,053.0 | 3,706.2 | 17.01× faster |
| nanmin | 3 elements, finite/NaN | 2,285.8 | 134.2 | 17.03× faster |
| linspace | 3 elements | 4,340.5 | 254.4 | 17.06× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 4,095.5 | 239.5 | 17.10× faster |
| unique: return counts | 8 elements | 8,532.3 | 495.0 | 17.24× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 62,905.7 | 3,636.3 | 17.30× faster |
| unique | 1,024 elements | 10,380.4 | 599.0 | 17.33× faster |
| Output reuse: nansum | 8 × 3, float64 | 4,683.3 | 264.5 | 17.71× faster |
| Arguments: unique equal nan | 8 elements | 8,193.4 | 460.7 | 17.78× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,575.5 | 313.5 | 17.78× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,738.5 | 315.0 | 18.22× faster |
| linspace: array endpoints, axis=1 | 8 samples | 14,533.8 | 791.2 | 18.37× faster |
| sum function: out | 512 × 4 × 3, float64 | 58,245.3 | 3,083.4 | 18.89× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 10,919.5 | 559.0 | 19.53× faster |
| Arguments: var ddof | 8 × 3, float64 | 9,997.5 | 498.8 | 20.04× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 10,915.0 | 533.0 | 20.48× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 24,307.0 | 1,186.5 | 20.49× faster |
| Arguments: var correction | 8 × 3, float64 | 9,922.3 | 480.8 | 20.64× faster |
| Array protocol: contains | 3 int64 elements | 1,401.2 | 67.6 | 20.73× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 11,608.5 | 547.5 | 21.20× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 24,987.0 | 1,173.0 | 21.30× faster |
| in-place mod | 1,024 elements | 9,066.0 | 410.0 | 22.11× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 11,409.5 | 513.0 | 22.24× faster |
| unique: return index, return counts, return inverse | 8 elements | 18,108.3 | 800.3 | 22.63× faster |
| Arguments: std ddof | 8 × 3, float64 | 10,629.2 | 468.6 | 22.68× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 12,747.0 | 549.0 | 23.22× faster |
| unique with inverse indices | 8 elements, int64, reversed | 13,009.0 | 558.0 | 23.31× faster |
| Arguments: unique options | 8 elements | 17,951.7 | 762.9 | 23.53× faster |
| nansum | 3 elements, finite/NaN | 3,364.4 | 141.0 | 23.86× faster |
| Arguments: var dtype | 8 × 3, float64 | 9,930.7 | 414.3 | 23.97× faster |
| Arguments: std correction | 8 × 3, float64 | 10,531.5 | 433.4 | 24.30× faster |
| Arguments: std dtype | 8 × 3, float64 | 10,543.2 | 425.7 | 24.77× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 14,073.0 | 541.5 | 25.99× faster |
| isclose | 3 elements | 13,469.1 | 503.2 | 26.77× faster |
| sum method: out | 512 × 4 × 3, float64 | 58,412.6 | 2,182.0 | 26.77× faster |
| unique with inverse indices | 8 elements, float64, reversed | 14,372.0 | 536.0 | 26.81× faster |
| unique | 3 elements | 7,362.0 | 273.1 | 26.96× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 58,762.4 | 2,145.0 | 27.40× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 58,760.4 | 2,113.1 | 27.81× faster |
| allclose | 3 elements | 15,165.1 | 354.3 | 42.80× faster |
| std | 3 elements | 8,848.8 | 199.6 | 44.33× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 42,006.3 | 892.7 | 47.06× faster |
| unique: axis=0, return index | 8 × 2 | 33,235.4 | 684.8 | 48.53× faster |
| var | 3 elements | 8,191.7 | 154.4 | 53.06× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 52,180.2 | 927.1 | 56.28× faster |
| unique: axis=0, return counts | 8 × 2 | 39,558.5 | 696.2 | 56.82× faster |
| 3D vector cross product | pre-existing rows | 14,960.6 | 124.0 | 120.65× faster |
| cross | 3 elements | 14,994.3 | 122.7 | 122.20× faster |
| Array protocol: repr | 3 int64 elements | 19,640.3 | 103.9 | 189.03× faster |
| coplanar | 4 points | 19,910.3 | 67.1 | 296.73× faster |
| coplanar | 1,024 points | 1,089,790.5 | 2,324.3 | 468.87× faster |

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
