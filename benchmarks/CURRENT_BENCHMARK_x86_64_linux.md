# nvarray full benchmark (x86_64, linux)

**2026-12-16 08:31 MST** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1989/1997**
Median nvarray vs NumPy: **3.20× faster** · Average nvarray vs NumPy: **5.25× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| Arguments: bincount weights **NumPy wins** | 8 elements | 540.0 | 940.7 | 1.74× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 83.5 | 87.2 | 1.04× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 83.4 | 86.9 | 1.04× slower |
| asarray **NumPy wins** | 3 elements | 83.2 | 85.9 | 1.03× slower |
| asarray **NumPy wins** | 1,024 elements | 83.4 | 85.5 | 1.03× slower |
| Array protocol: len **NumPy wins** | 1,024 int64 elements | 46.8 | 47.2 | 1.01× slower |
| Array protocol: len **NumPy wins** | 3 int64 elements | 46.8 | 47.0 | 1.00× slower |
| divmod **NumPy wins** | 1,024 elements | 10,226.7 | 10,240.2 | 1.00× slower |
| Output reuse: power | 512 × 3, float64 | 25,165.8 | 24,916.6 | 1.01× faster |
| Arguments: bincount weights | 512 elements | 1,049.2 | 1,037.9 | 1.01× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 62,892.9 | 60,627.6 | 1.04× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 22,705.2 | 21,515.2 | 1.06× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 70,644.7 | 65,902.1 | 1.07× faster |
| Array method: tobytes | 1,024 elements | 218.8 | 199.6 | 1.10× faster |
| Array method: tolist | 1,024 elements | 13,797.4 | 12,585.4 | 1.10× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 2,731.5 | 2,481.8 | 1.10× faster |
| Arguments: asarray copy | 512 × 3, float64 | 137.3 | 122.3 | 1.12× faster |
| Arguments: asarray copy | 8 × 3, float64 | 136.5 | 121.3 | 1.13× faster |
| Array method: transpose | 1,024 elements | 240.1 | 211.3 | 1.14× faster |
| Arguments: array copy | 8 × 3, float64 | 139.0 | 122.2 | 1.14× faster |
| Array method: tolist | 3 elements | 126.8 | 110.3 | 1.15× faster |
| Array protocol: reversed | 3 int64 elements | 283.8 | 246.7 | 1.15× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 143.9 | 125.0 | 1.15× faster |
| Arguments: array copy | 512 × 3, float64 | 142.8 | 124.0 | 1.15× faster |
| Array method: tolist.rows | 3 × 3 float64 | 178.3 | 152.4 | 1.17× faster |
| Array method: reshape | 1,024 elements | 208.3 | 177.8 | 1.17× faster |
| Array method: transpose | 3 elements | 241.2 | 204.7 | 1.18× faster |
| trunc | 3 elements | 374.3 | 314.5 | 1.19× faster |
| Array method: tobytes | 3 elements | 107.1 | 87.4 | 1.23× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 65,194.4 | 52,367.0 | 1.24× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 3,097.4 | 2,484.8 | 1.25× faster |
| Output reuse: sqrt | 512 × 3, float64 | 1,593.9 | 1,274.5 | 1.25× faster |
| Output reuse: invert | 512 × 3, int64 | 668.4 | 525.4 | 1.27× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 58,356.2 | 45,770.2 | 1.27× faster |
| vector norm: ord=3, axis=0 | 512 elements | 12,664.6 | 9,873.6 | 1.28× faster |
| square | 3 elements | 373.4 | 285.1 | 1.31× faster |
| Arguments: astype copy | 512 × 3, float64 | 157.1 | 119.7 | 1.31× faster |
| Array method: reshape | 3 elements | 208.4 | 157.7 | 1.32× faster |
| Arguments: astype copy | 8 × 3, float64 | 156.5 | 116.8 | 1.34× faster |
| Output reuse: degrees | 8 × 3, float64 | 425.5 | 313.7 | 1.36× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 12,795.9 | 9,425.9 | 1.36× faster |
| Array method: all | 1,024 elements | 1,283.4 | 937.6 | 1.37× faster |
| sqrt | 1,024 elements | 1,185.3 | 857.3 | 1.38× faster |
| Output reuse: square | 8 × 3, float64 | 406.8 | 291.5 | 1.40× faster |
| integer negative | 1,024 elements, int64 | 538.0 | 385.3 | 1.40× faster |
| Array method: ravel | 3 elements | 139.9 | 100.0 | 1.40× faster |
| Array method: ravel | 1,024 elements | 139.9 | 100.0 | 1.40× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,607.0 | 1,140.5 | 1.41× faster |
| subtract | 1,024 elements | 772.2 | 547.0 | 1.41× faster |
| Output reuse: divide | 512 × 3, float64 | 1,499.3 | 1,055.6 | 1.42× faster |
| integer subtract | 1,024 elements, int64 | 644.4 | 453.6 | 1.42× faster |
| Output reuse: floor | 512 × 3, float64 | 804.5 | 566.0 | 1.42× faster |
| Output reuse: sinh | 8 × 3, float64 | 726.8 | 508.3 | 1.43× faster |
| Output reuse: ceil | 512 × 3, float64 | 812.0 | 563.9 | 1.44× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 937.5 | 651.0 | 1.44× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 943.5 | 653.0 | 1.44× faster |
| isfinite | 1,024 elements | 603.4 | 416.1 | 1.45× faster |
| float64 | scalar 1,024 | 132.3 | 90.3 | 1.47× faster |
| Output reuse: trunc | 8 × 3, float64 | 418.6 | 284.7 | 1.47× faster |
| float64 | scalar 3 | 132.5 | 90.0 | 1.47× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,272.5 | 857.0 | 1.48× faster |
| Output reuse: arccos | 8 × 3, float64 | 544.0 | 365.0 | 1.49× faster |
| iterable | 1,024 elements | 123.9 | 82.7 | 1.50× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,412.5 | 936.0 | 1.51× faster |
| Output reuse: cos | 8 × 3, float64 | 541.0 | 358.2 | 1.51× faster |
| ceil | 1,024 elements | 633.9 | 419.1 | 1.51× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 1,104.0 | 729.5 | 1.51× faster |
| floor | 1,024 elements | 638.5 | 420.8 | 1.52× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 985.0 | 648.5 | 1.52× faster |
| normalize | 1,024 elements | 2,641.2 | 1,738.2 | 1.52× faster |
| sqrt out | 512 elements | 794.5 | 521.9 | 1.52× faster |
| iterable | 3 elements | 126.0 | 82.7 | 1.52× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 856.2 | 560.4 | 1.53× faster |
| integer true divide | 1,024 elements, int64 | 2,418.4 | 1,575.3 | 1.54× faster |
| divide | 1,024 elements | 954.7 | 618.1 | 1.54× faster |
| integer divide | 1,024 elements, int64 | 2,436.0 | 1,576.1 | 1.55× faster |
| integer operator.negative | 1,024 elements, int64 | 588.4 | 379.8 | 1.55× faster |
| Output reuse: divmod | 8 × 3, float64 | 1,403.9 | 904.6 | 1.55× faster |
| indices | 32 × 32 | 3,150.6 | 2,027.1 | 1.55× faster |
| Array protocol: unpickle | 1,024 int64 elements | 3,268.9 | 2,095.3 | 1.56× faster |
| not equal | 1,024 elements | 546.8 | 347.8 | 1.57× faster |
| Output reuse: tan | 8 × 3, float64 | 569.9 | 358.4 | 1.59× faster |
| true divide | 1,024 elements | 988.8 | 617.4 | 1.60× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 1,844.5 | 1,149.0 | 1.61× faster |
| integer operator.true divide | 1,024 elements, int64 | 2,469.7 | 1,537.5 | 1.61× faster |
| Output reuse: power | 8 × 3, float64 | 1,105.3 | 687.2 | 1.61× faster |
| trunc | 1,024 elements | 627.4 | 389.3 | 1.61× faster |
| Output reuse: sin | 8 × 3, float64 | 567.6 | 351.1 | 1.62× faster |
| Output reuse: floor divide | 8 × 3, float64 | 909.0 | 559.5 | 1.62× faster |
| zeros | 1,024 elements | 302.4 | 186.0 | 1.63× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 1,262.1 | 771.3 | 1.64× faster |
| log | 1,024 elements | 6,044.7 | 3,689.0 | 1.64× faster |
| Arguments: astype dtype | 512 × 3, float64 | 1,065.1 | 649.4 | 1.64× faster |
| integer add | 1,024 elements, int64 | 649.0 | 395.2 | 1.64× faster |
| Output reuse: add | 512 × 3, float64 | 1,131.9 | 684.8 | 1.65× faster |
| rint | 1,024 elements | 614.7 | 371.5 | 1.65× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,257.0 | 756.0 | 1.66× faster |
| Output reuse: log | 512 × 3, float64 | 8,838.1 | 5,283.3 | 1.67× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 1,406.4 | 837.7 | 1.68× faster |
| integer operator.subtract | 1,024 elements, int64 | 748.4 | 444.4 | 1.68× faster |
| Arguments: empty like shape | 8 × 3, float64 | 414.5 | 245.9 | 1.69× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 17,170.5 | 10,155.5 | 1.69× faster |
| add | 3 elements | 383.9 | 226.6 | 1.69× faster |
| random.rand | 1,024 elements | 6,188.8 | 3,650.1 | 1.70× faster |
| ndim | 1,024 elements | 180.8 | 106.6 | 1.70× faster |
| ndim | 3 elements | 181.2 | 106.5 | 1.70× faster |
| Output reuse: abs | 512 × 3, float64 | 799.9 | 469.8 | 1.70× faster |
| zeros | 3 elements | 182.1 | 106.8 | 1.71× faster |
| Output reuse: trunc | 512 × 3, float64 | 806.0 | 471.8 | 1.71× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 4,916.0 | 2,871.5 | 1.71× faster |
| Array method: astype | 1,024 elements | 801.2 | 465.8 | 1.72× faster |
| Output reuse: log | 8 × 3, float64 | 526.2 | 305.5 | 1.72× faster |
| empty | 3 elements | 179.2 | 104.0 | 1.72× faster |
| less | 1,024 elements | 553.7 | 320.2 | 1.73× faster |
| nvarray | 3 elements | 181.4 | 104.6 | 1.73× faster |
| array | 3 elements | 324.1 | 186.5 | 1.74× faster |
| Output reuse: exp | 8 × 3, float64 | 522.4 | 299.7 | 1.74× faster |
| Arguments: round decimals | 8 × 3, float64 | 2,297.4 | 1,316.4 | 1.75× faster |
| Array protocol: unpickle | 3 int64 elements | 2,752.8 | 1,573.3 | 1.75× faster |
| Arguments: stack dtype | 512 × 3, float64 | 3,786.2 | 2,162.2 | 1.75× faster |
| equal | 1,024 elements | 562.9 | 320.7 | 1.76× faster |
| Output reuse: remainder | 8 × 3, float64 | 875.2 | 497.4 | 1.76× faster |
| exp | 1,024 elements | 6,017.5 | 3,416.6 | 1.76× faster |
| empty like | 3 elements | 279.7 | 158.7 | 1.76× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 8,830.5 | 4,995.5 | 1.77× faster |
| Output reuse: clip | 512 × 3, float64 | 2,536.2 | 1,428.6 | 1.78× faster |
| Output reuse: rint | 512 × 3, float64 | 782.7 | 440.7 | 1.78× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 5,038.5 | 2,833.0 | 1.78× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,099.0 | 617.5 | 1.78× faster |
| Output reuse: exp | 512 × 3, float64 | 8,648.6 | 4,844.5 | 1.79× faster |
| greater | 1,024 elements | 573.6 | 321.3 | 1.79× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 1,636.0 | 914.0 | 1.79× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 16,940.0 | 9,459.5 | 1.79× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 896.0 | 499.5 | 1.79× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,397.0 | 1,885.0 | 1.80× faster |
| concatenate | 1,024 elements | 1,040.1 | 576.6 | 1.80× faster |
| greater equal | 1,024 elements | 579.1 | 320.8 | 1.81× faster |
| multiply | 3 elements | 382.2 | 211.3 | 1.81× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 960.5 | 530.0 | 1.81× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 8,908.0 | 4,915.0 | 1.81× faster |
| size | 1,024 elements | 218.9 | 120.7 | 1.81× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,522.0 | 838.0 | 1.82× faster |
| Output reuse: right shift | 512 × 3, int64 | 1,342.8 | 738.9 | 1.82× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,676.0 | 920.0 | 1.82× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 1,715.5 | 940.5 | 1.82× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 902.5 | 493.0 | 1.83× faster |
| Array protocol: pickle | 1,024 int64 elements | 4,554.5 | 2,487.3 | 1.83× faster |
| in-place floor divide | 1,024 elements | 2,144.5 | 1,171.0 | 1.83× faster |
| size | 3 elements | 219.9 | 120.0 | 1.83× faster |
| fabs | 3 elements | 361.0 | 196.9 | 1.83× faster |
| bincount | 3 elements | 356.2 | 194.2 | 1.83× faster |
| fromiter | 3 elements | 533.6 | 290.7 | 1.84× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 2,190.0 | 1,193.0 | 1.84× faster |
| subtract | 3 elements | 380.3 | 206.8 | 1.84× faster |
| Array method: min | 1,024 elements | 747.8 | 406.5 | 1.84× faster |
| isinf | 1,024 elements | 594.9 | 323.2 | 1.84× faster |
| column stack | 1,024 elements | 2,632.7 | 1,425.5 | 1.85× faster |
| Output reuse: signbit | 512 × 3, float64 | 618.5 | 334.8 | 1.85× faster |
| sinh | 3 elements | 397.2 | 215.0 | 1.85× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,552.5 | 839.5 | 1.85× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,879.0 | 2,631.0 | 1.85× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,310.0 | 705.0 | 1.86× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 2,311.5 | 1,241.5 | 1.86× faster |
| Array method: max | 1,024 elements | 748.1 | 401.6 | 1.86× faster |
| vector norm: ord=2, axis=0 | 512 elements | 2,518.8 | 1,351.5 | 1.86× faster |
| multiply | 1,024 elements | 666.5 | 356.8 | 1.87× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 386.4 | 206.6 | 1.87× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 25,060.2 | 13,379.3 | 1.87× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 3,899.0 | 2,080.5 | 1.87× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 2,269.4 | 1,210.1 | 1.88× faster |
| arcsinh | 3 elements | 403.9 | 215.2 | 1.88× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,311.0 | 698.0 | 1.88× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,281.0 | 680.5 | 1.88× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 17,492.5 | 9,291.0 | 1.88× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 25,167.5 | 13,365.0 | 1.88× faster |
| where | 1,024 elements | 1,734.3 | 920.2 | 1.88× faster |
| less equal | 1,024 elements | 601.9 | 319.1 | 1.89× faster |
| Output reuse: arctan | 8 × 3, float64 | 532.8 | 281.7 | 1.89× faster |
| Output reuse: negative | 512 × 3, float64 | 795.2 | 420.4 | 1.89× faster |
| Arguments: empty like shape | 512 × 3, float64 | 464.4 | 245.5 | 1.89× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,595.5 | 843.0 | 1.89× faster |
| signbit | 1,024 elements | 543.6 | 287.0 | 1.89× faster |
| Output reuse: subtract | 512 × 3, float64 | 1,090.5 | 575.5 | 1.89× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 3,938.5 | 2,071.5 | 1.90× faster |
| frombuffer.writable | 1,024 elements | 238.0 | 125.1 | 1.90× faster |
| Output reuse: isinf | 512 × 3, float64 | 684.2 | 359.3 | 1.90× faster |
| 3D vector addition | pre-existing rows | 412.5 | 215.9 | 1.91× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 5,100.0 | 2,668.0 | 1.91× faster |
| Output reuse: arcsin | 8 × 3, float64 | 543.5 | 284.1 | 1.91× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 25,876.1 | 13,522.0 | 1.91× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,157.5 | 604.0 | 1.92× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,593.5 | 831.5 | 1.92× faster |
| 2D vector addition | pre-existing rows | 411.7 | 214.8 | 1.92× faster |
| Output reuse: isfinite | 512 × 3, float64 | 696.8 | 363.4 | 1.92× faster |
| rint | 3 elements | 360.9 | 187.7 | 1.92× faster |
| frombuffer.writable | 3 elements | 239.1 | 124.3 | 1.92× faster |
| Output reuse: log2 | 8 × 3, float64 | 556.2 | 288.4 | 1.93× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,065.5 | 2,106.0 | 1.93× faster |
| log10 | 3 elements | 384.5 | 199.1 | 1.93× faster |
| empty | 1,024 elements | 231.9 | 120.0 | 1.93× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,074.5 | 2,102.5 | 1.94× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,475.0 | 761.0 | 1.94× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,602.0 | 824.0 | 1.94× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,778.0 | 913.0 | 1.95× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 8,774.0 | 4,500.0 | 1.95× faster |
| Output reuse: log1p | 8 × 3, float64 | 585.5 | 299.9 | 1.95× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 8,593.0 | 4,398.0 | 1.95× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,518.0 | 774.0 | 1.96× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 804.6 | 409.6 | 1.96× faster |
| expm1 | 3 elements | 376.3 | 191.2 | 1.97× faster |
| log1p | 3 elements | 383.1 | 194.6 | 1.97× faster |
| Arguments: tobytes order | 512 × 3, float64 | 938.8 | 476.7 | 1.97× faster |
| integer less equal | 1,024 elements, int64 | 663.5 | 336.5 | 1.97× faster |
| Output reuse: multiply | 512 × 3, float64 | 1,128.7 | 571.9 | 1.97× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,484.5 | 752.0 | 1.97× faster |
| Array method: flatten | 3 elements | 260.2 | 131.6 | 1.98× faster |
| integer greater | 1,024 elements, int64 | 662.0 | 334.5 | 1.98× faster |
| Output reuse: concatenate | 512 × 3, float64 | 5,368.3 | 2,711.5 | 1.98× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,490.0 | 752.5 | 1.98× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,142.0 | 1,585.5 | 1.98× faster |
| integer operator.add | 1,024 elements, int64 | 768.7 | 387.5 | 1.98× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,244.0 | 627.0 | 1.98× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,358.5 | 684.0 | 1.99× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,506.5 | 758.0 | 1.99× faster |
| squeeze | 1 × 16 × 64 | 285.7 | 143.6 | 1.99× faster |
| negative | 1,024 elements | 615.6 | 309.0 | 1.99× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,632.0 | 819.0 | 1.99× faster |
| log | 3 elements | 374.5 | 187.9 | 1.99× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 3,266.0 | 1,638.0 | 1.99× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,185.0 | 1,597.0 | 1.99× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,143.5 | 573.0 | 2.00× faster |
| integer greater equal | 1,024 elements, int64 | 667.3 | 333.6 | 2.00× faster |
| abs | 1,024 elements | 593.1 | 295.9 | 2.00× faster |
| Array method: copy | 3 elements | 258.5 | 128.9 | 2.01× faster |
| arctan2 | 3 elements | 413.4 | 205.9 | 2.01× faster |
| 3D vector component-wise multiplication | pre-existing rows | 411.9 | 204.9 | 2.01× faster |
| logical xor | 3 elements | 385.9 | 191.9 | 2.01× faster |
| Arguments: fromiter count | 8 Python integers | 726.5 | 361.0 | 2.01× faster |
| empty like | 1,024 elements | 314.4 | 156.2 | 2.01× faster |
| integer add | 3 elements, int64 | 374.5 | 185.8 | 2.02× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 4,532.0 | 2,248.0 | 2.02× faster |
| interp.periodic | 1,024 elements | 38,107.6 | 18,899.1 | 2.02× faster |
| integer less | 1,024 elements, int64 | 675.8 | 335.1 | 2.02× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,353.5 | 671.0 | 2.02× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,232.5 | 610.0 | 2.02× faster |
| where(condition): 1d | 512 elements | 1,487.5 | 736.1 | 2.02× faster |
| 2D vector component-wise multiplication | pre-existing rows | 411.7 | 203.5 | 2.02× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,810.0 | 894.0 | 2.02× faster |
| log2 | 3 elements | 380.8 | 187.6 | 2.03× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,253.0 | 616.5 | 2.03× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,112.0 | 1,530.5 | 2.03× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 664.0 | 326.5 | 2.03× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,262.0 | 620.5 | 2.03× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,653.0 | 812.5 | 2.03× faster |
| Output reuse: expm1 | 8 × 3, float64 | 572.6 | 281.4 | 2.03× faster |
| fmin | 1,024 elements | 717.0 | 352.1 | 2.04× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,449.0 | 2,674.5 | 2.04× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,285.5 | 630.5 | 2.04× faster |
| exp | 3 elements | 378.0 | 185.3 | 2.04× faster |
| arcsin | 3 elements | 374.7 | 183.6 | 2.04× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,519.5 | 744.0 | 2.04× faster |
| arctan | 3 elements | 374.5 | 183.2 | 2.04× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 462.5 | 226.0 | 2.05× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 452.7 | 221.2 | 2.05× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 1,003.0 | 490.0 | 2.05× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 3,857.5 | 1,882.0 | 2.05× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,578.0 | 767.5 | 2.06× faster |
| deg2rad | 3 elements | 332.2 | 161.5 | 2.06× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,434.5 | 696.0 | 2.06× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,235.5 | 599.0 | 2.06× faster |
| logical or | 3 elements | 393.8 | 190.9 | 2.06× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,538.5 | 744.5 | 2.07× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 997.3 | 482.5 | 2.07× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 1,046.4 | 505.5 | 2.07× faster |
| 3D vector subtraction | pre-existing rows | 408.4 | 197.2 | 2.07× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 2,357.0 | 1,137.0 | 2.07× faster |
| fmax | 1,024 elements | 723.0 | 348.0 | 2.08× faster |
| absolute | 1,024 elements | 614.0 | 295.4 | 2.08× faster |
| 2D vector subtraction | pre-existing rows | 408.2 | 196.3 | 2.08× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,296.0 | 1,585.0 | 2.08× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,307.0 | 628.5 | 2.08× faster |
| nvarray | 1,024 elements | 347.9 | 166.9 | 2.08× faster |
| sin out | 8 elements | 453.7 | 217.6 | 2.09× faster |
| integer multiply | 3 elements, int64 | 374.8 | 179.7 | 2.09× faster |
| random.uniform | 1,024 elements | 7,815.4 | 3,745.5 | 2.09× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 528.7 | 253.2 | 2.09× faster |
| cumprod | 1,024 elements | 5,309.9 | 2,538.9 | 2.09× faster |
| integer operator.less | 1,024 elements, int64 | 688.2 | 329.0 | 2.09× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 3,992.5 | 1,907.5 | 2.09× faster |
| Arguments: interp period | 512 elements | 16,834.9 | 8,039.8 | 2.09× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 557.1 | 266.0 | 2.09× faster |
| integer mod | 3 elements, int64 | 400.0 | 190.8 | 2.10× faster |
| floor divide | 1,024 elements | 8,997.3 | 4,288.3 | 2.10× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 3,640.5 | 1,735.0 | 2.10× faster |
| radians | 3 elements | 339.1 | 161.5 | 2.10× faster |
| integer remainder | 3 elements, int64 | 400.1 | 190.4 | 2.10× faster |
| integer equal | 1,024 elements, int64 | 586.8 | 278.7 | 2.11× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,249.5 | 2,016.5 | 2.11× faster |
| integer maximum | 1,024 elements, int64 | 706.8 | 335.2 | 2.11× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,390.0 | 659.0 | 2.11× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,280.0 | 1,554.5 | 2.11× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,639.5 | 2,670.5 | 2.11× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 2,067.0 | 978.0 | 2.11× faster |
| Arguments: transpose axes | 512 × 3, float64 | 473.9 | 224.0 | 2.12× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 5,094.0 | 2,407.5 | 2.12× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 1,036.0 | 489.0 | 2.12× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,341.5 | 632.5 | 2.12× faster |
| integer operator.greater | 1,024 elements, int64 | 688.5 | 324.6 | 2.12× faster |
| Output reuse: log10 | 8 × 3, float64 | 611.0 | 287.8 | 2.12× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 672.0 | 316.5 | 2.12× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 428.5 | 201.5 | 2.13× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,786.5 | 2,249.5 | 2.13× faster |
| Output reuse: greater equal | 512 × 3, float64 | 856.4 | 402.4 | 2.13× faster |
| integer operator.greater equal | 1,024 elements, int64 | 691.6 | 324.9 | 2.13× faster |
| Output reuse: concatenate | 8 × 3, float64 | 818.9 | 384.3 | 2.13× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,591.0 | 746.0 | 2.13× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,319.0 | 1,555.5 | 2.13× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 3,316.5 | 1,554.0 | 2.13× faster |
| frombuffer | 3 elements | 249.5 | 116.9 | 2.13× faster |
| operator.divmod | 3 elements | 1,003.1 | 469.6 | 2.14× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 1,495.4 | 699.7 | 2.14× faster |
| integer operator.less equal | 1,024 elements, int64 | 693.5 | 324.4 | 2.14× faster |
| pow | 1,024 elements | 16,719.9 | 7,819.9 | 2.14× faster |
| power | 1,024 elements | 16,785.7 | 7,840.0 | 2.14× faster |
| frombuffer | 1,024 elements | 250.2 | 116.8 | 2.14× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,930.0 | 900.7 | 2.14× faster |
| integer divmod | 3 elements, int64 | 968.5 | 451.6 | 2.14× faster |
| degrees | 3 elements | 333.5 | 155.4 | 2.15× faster |
| integer floor divide | 3 elements, int64 | 402.3 | 187.3 | 2.15× faster |
| rad2deg | 3 elements | 334.3 | 155.5 | 2.15× faster |
| Output reuse: radians | 8 × 3, float64 | 424.3 | 197.1 | 2.15× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,308.0 | 1,536.0 | 2.15× faster |
| right shift | 3 elements | 374.4 | 173.8 | 2.15× faster |
| argmax | 1,024 elements | 1,122.9 | 520.0 | 2.16× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 1,027.0 | 475.0 | 2.16× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,400.0 | 647.0 | 2.16× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 3,783.5 | 1,748.5 | 2.16× faster |
| Output reuse: greater | 512 × 3, float64 | 864.1 | 399.0 | 2.17× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,883.0 | 2,253.5 | 2.17× faster |
| arcsinh | 1,024 elements | 16,581.0 | 7,643.5 | 2.17× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,353.0 | 623.0 | 2.17× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 679.0 | 312.5 | 2.17× faster |
| Arguments: transpose axes | 8 × 3, float64 | 476.4 | 219.2 | 2.17× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 1,024.5 | 471.0 | 2.18× faster |
| copy | 3 elements | 431.9 | 198.1 | 2.18× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,464.5 | 1,587.0 | 2.18× faster |
| Array protocol: pickle | 3 int64 elements | 4,013.2 | 1,838.0 | 2.18× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 3,461.5 | 1,585.0 | 2.18× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 17,829.0 | 8,139.0 | 2.19× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 18,558.5 | 8,464.5 | 2.19× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 4,214.0 | 1,920.0 | 2.19× faster |
| hypot | 3 elements | 387.8 | 176.4 | 2.20× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 4,079.1 | 1,854.5 | 2.20× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,890.5 | 1,766.0 | 2.20× faster |
| fmin.different | 1,024 elements | 661.3 | 300.1 | 2.20× faster |
| integer subtract | 3 elements, int64 | 377.2 | 171.1 | 2.20× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,785.5 | 1,261.0 | 2.21× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,403.0 | 1,540.5 | 2.21× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,249.5 | 1,470.0 | 2.21× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 50,152.0 | 22,679.0 | 2.21× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 18,643.0 | 8,426.5 | 2.21× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,540.5 | 2,051.0 | 2.21× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,251.5 | 565.0 | 2.22× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 436.5 | 197.0 | 2.22× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 912.0 | 411.5 | 2.22× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 4,564.5 | 2,058.0 | 2.22× faster |
| searchsorted | 1,024 elements | 13,625.3 | 6,138.9 | 2.22× faster |
| integer pow | 3 elements, int64 | 380.6 | 171.4 | 2.22× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 1,216.5 | 547.8 | 2.22× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 3,389.5 | 1,525.5 | 2.22× faster |
| left shift | 3 elements | 380.5 | 171.0 | 2.23× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 3,813.5 | 1,713.0 | 2.23× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 5,405.5 | 2,426.0 | 2.23× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,435.0 | 644.0 | 2.23× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,444.5 | 647.5 | 2.23× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 17,084.5 | 7,652.0 | 2.23× faster |
| integer power | 3 elements, int64 | 380.2 | 170.2 | 2.23× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 443.5 | 198.5 | 2.23× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 50,502.5 | 22,602.0 | 2.23× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,916.5 | 1,304.0 | 2.24× faster |
| Array method: astype | 3 elements | 327.1 | 145.8 | 2.24× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,976.0 | 1,772.0 | 2.24× faster |
| Arguments: take clip | 512 × 3, float64 | 2,489.9 | 1,109.2 | 2.24× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 16,545.0 | 7,361.5 | 2.25× faster |
| Output reuse: divide | 8 × 3, float64 | 693.9 | 308.1 | 2.25× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 18,095.0 | 8,027.0 | 2.25× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 3,424.5 | 1,517.0 | 2.26× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 12,393.0 | 5,489.0 | 2.26× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,297.0 | 574.0 | 2.26× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 3,422.5 | 1,511.5 | 2.26× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 4,620.5 | 2,040.5 | 2.26× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 18,626.5 | 8,225.5 | 2.26× faster |
| bitwise invert | 1,024 elements | 594.3 | 262.3 | 2.27× faster |
| bitwise not | 1,024 elements | 593.5 | 261.9 | 2.27× faster |
| bitwise xor | 3 elements | 370.4 | 163.2 | 2.27× faster |
| signbit | 3 elements | 368.0 | 162.1 | 2.27× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,101.0 | 1,365.5 | 2.27× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 932.5 | 410.5 | 2.27× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 1,495.8 | 658.2 | 2.27× faster |
| integer minimum | 1,024 elements, int64 | 728.5 | 320.5 | 2.27× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 19,009.5 | 8,355.0 | 2.28× faster |
| Arguments: astype dtype | 8 × 3, float64 | 369.2 | 161.8 | 2.28× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 16,958.0 | 7,426.0 | 2.28× faster |
| Array method: copy | 1,024 elements | 457.4 | 200.2 | 2.28× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 863.0 | 377.5 | 2.29× faster |
| bitwise xor | 1,024 elements | 685.6 | 299.8 | 2.29× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,039.5 | 1,328.0 | 2.29× faster |
| Output reuse: add | 8 × 3, float64 | 700.0 | 305.5 | 2.29× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 16,997.5 | 7,414.5 | 2.29× faster |
| integer operator.remainder | 3 elements, int64 | 419.7 | 182.9 | 2.29× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,324.5 | 1,884.0 | 2.30× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,405.0 | 612.0 | 2.30× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,855.0 | 806.5 | 2.30× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 5,604.0 | 2,436.0 | 2.30× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,929.0 | 1,273.0 | 2.30× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,613.0 | 700.5 | 2.30× faster |
| where(condition): 1d | 8 elements | 392.7 | 170.4 | 2.30× faster |
| copy | 1,024 elements | 635.7 | 275.7 | 2.31× faster |
| all | 1,024 elements | 2,020.5 | 876.0 | 2.31× faster |
| integer operator.invert | 1,024 elements, int64 | 590.4 | 255.9 | 2.31× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 24,274.0 | 10,511.5 | 2.31× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,803.5 | 2,077.0 | 2.31× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,053.5 | 1,752.0 | 2.31× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,234.5 | 533.0 | 2.32× faster |
| invert | 1,024 elements | 607.4 | 261.9 | 2.32× faster |
| bitwise or | 1,024 elements | 686.7 | 295.5 | 2.32× faster |
| square | 1,024 elements | 626.4 | 269.4 | 2.33× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,261.0 | 542.0 | 2.33× faster |
| integer operator.equal | 1,024 elements, int64 | 624.2 | 267.9 | 2.33× faster |
| concatenate | 3 elements | 612.2 | 262.6 | 2.33× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 26,506.0 | 11,361.8 | 2.33× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,165.5 | 1,356.5 | 2.33× faster |
| Array method: flatten | 1,024 elements | 451.2 | 193.3 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 872.0 | 373.5 | 2.33× faster |
| bitwise or | 3 elements | 379.8 | 162.6 | 2.34× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,865.5 | 1,225.0 | 2.34× faster |
| squared distance | 1,024 elements | 1,668.4 | 713.1 | 2.34× faster |
| unravel index | 3 elements | 746.7 | 319.0 | 2.34× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 17,981.5 | 7,672.5 | 2.34× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,241.0 | 529.5 | 2.34× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,846.0 | 2,067.5 | 2.34× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 17,098.0 | 7,293.0 | 2.34× faster |
| bitwise and | 3 elements | 378.2 | 161.3 | 2.34× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,025.0 | 1,289.0 | 2.35× faster |
| bitwise and | 1,024 elements | 684.9 | 291.8 | 2.35× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 17,074.5 | 7,271.5 | 2.35× faster |
| integer multiply | 1,024 elements, int64 | 773.3 | 329.2 | 2.35× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 861.0 | 366.5 | 2.35× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 18,277.0 | 7,772.0 | 2.35× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 18,487.5 | 7,846.5 | 2.36× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,349.5 | 572.0 | 2.36× faster |
| Output reuse: isnan | 512 × 3, float64 | 647.4 | 274.4 | 2.36× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,277.0 | 1,388.5 | 2.36× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,017.0 | 1,277.5 | 2.36× faster |
| Output reuse: vecdot | 8 × 3, float64 | 977.9 | 414.0 | 2.36× faster |
| integer operator.add | 3 elements, int64 | 408.0 | 172.6 | 2.36× faster |
| Output reuse: subtract | 8 × 3, float64 | 697.9 | 295.1 | 2.36× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,108.0 | 1,737.0 | 2.36× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 25,393.0 | 10,726.0 | 2.37× faster |
| Output reuse: square | 512 × 3, float64 | 796.0 | 336.1 | 2.37× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,365.0 | 1,420.0 | 2.37× faster |
| transpose | 16 × 64 | 361.9 | 152.7 | 2.37× faster |
| diff | 1,024 elements | 2,326.6 | 981.6 | 2.37× faster |
| reshape | 1,024 elements | 646.6 | 272.8 | 2.37× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 431.5 | 182.0 | 2.37× faster |
| copysign | 3 elements | 404.8 | 170.7 | 2.37× faster |
| tan | 3 elements | 354.0 | 149.2 | 2.37× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 19,096.5 | 8,047.5 | 2.37× faster |
| 3D vector component-wise division | pre-existing rows | 396.8 | 167.2 | 2.37× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 18,828.5 | 7,933.5 | 2.37× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 721.9 | 303.8 | 2.38× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 3,322.0 | 1,397.3 | 2.38× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,020.0 | 1,690.0 | 2.38× faster |
| integer less equal | 3 elements, int64 | 378.5 | 159.1 | 2.38× faster |
| integer not equal | 1,024 elements, int64 | 659.1 | 277.0 | 2.38× faster |
| isnan | 1,024 elements | 562.3 | 236.2 | 2.38× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 7,846.0 | 3,294.5 | 2.38× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,292.5 | 542.5 | 2.38× faster |
| Output reuse: logical not | 8 × 3, float64 | 416.2 | 174.6 | 2.38× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 867.0 | 363.5 | 2.39× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,486.5 | 1,881.0 | 2.39× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 946.0 | 396.0 | 2.39× faster |
| integer less | 3 elements, int64 | 379.0 | 158.6 | 2.39× faster |
| isnan | 3 elements | 377.1 | 157.8 | 2.39× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 24,520.0 | 10,259.0 | 2.39× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,426.5 | 596.5 | 2.39× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 25,208.5 | 10,540.0 | 2.39× faster |
| atleast 1d | 1,024 elements | 242.9 | 101.5 | 2.39× faster |
| nonzero | 3 elements | 509.1 | 212.7 | 2.39× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 2,234.7 | 932.1 | 2.40× faster |
| operator.xor | 1,024 elements | 694.9 | 289.7 | 2.40× faster |
| logical and | 3 elements | 393.6 | 164.0 | 2.40× faster |
| cos | 3 elements | 352.9 | 147.0 | 2.40× faster |
| Output reuse: multiply | 8 × 3, float64 | 702.7 | 292.7 | 2.40× faster |
| isfinite | 3 elements | 379.9 | 158.2 | 2.40× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 17,828.0 | 7,420.5 | 2.40× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,008.0 | 1,668.0 | 2.40× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 18,478.0 | 7,689.5 | 2.40× faster |
| integer equal | 3 elements, int64 | 376.8 | 156.8 | 2.40× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,370.5 | 569.5 | 2.41× faster |
| isinf | 3 elements | 383.5 | 159.3 | 2.41× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 26,098.5 | 10,838.5 | 2.41× faster |
| 2D vector component-wise division | pre-existing rows | 396.7 | 164.7 | 2.41× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,123.5 | 1,711.5 | 2.41× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,371.5 | 568.5 | 2.41× faster |
| vstack | 1,024 elements | 2,331.7 | 966.1 | 2.41× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,402.5 | 580.5 | 2.42× faster |
| atleast 2d | 3 elements | 471.4 | 195.1 | 2.42× faster |
| integer greater equal | 3 elements, int64 | 378.6 | 156.5 | 2.42× faster |
| atleast 1d | 3 elements | 243.8 | 100.7 | 2.42× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,293.0 | 534.0 | 2.42× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 890.0 | 367.5 | 2.42× faster |
| integer greater | 3 elements, int64 | 378.8 | 156.4 | 2.42× faster |
| Output reuse: less | 512 × 3, float64 | 870.6 | 359.4 | 2.42× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,371.5 | 565.5 | 2.43× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 2,023.5 | 833.5 | 2.43× faster |
| sin | 3 elements | 353.0 | 145.4 | 2.43× faster |
| maximum | 1,024 elements | 673.3 | 277.3 | 2.43× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 5,048.5 | 2,079.0 | 2.43× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 18,348.5 | 7,549.5 | 2.43× faster |
| random.randint | 1,024 elements | 11,497.4 | 4,729.7 | 2.43× faster |
| arccos | 3 elements | 343.2 | 141.0 | 2.43× faster |
| integer positive | 3 elements, int64 | 334.0 | 137.2 | 2.43× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,249.5 | 513.0 | 2.44× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,327.5 | 545.0 | 2.44× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 740.5 | 303.8 | 2.44× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 456.0 | 187.0 | 2.44× faster |
| shape | 3 elements | 203.2 | 83.3 | 2.44× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 25,350.0 | 10,392.0 | 2.44× faster |
| Output reuse: not equal | 512 × 3, float64 | 875.3 | 358.7 | 2.44× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,338.5 | 548.5 | 2.44× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 17,707.0 | 7,256.0 | 2.44× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,358.5 | 556.5 | 2.44× faster |
| ceil | 3 elements | 373.5 | 153.0 | 2.44× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,169.0 | 1,297.0 | 2.44× faster |
| transpose | 1 × 3 | 364.2 | 149.0 | 2.44× faster |
| shape | 1,024 elements | 203.2 | 83.1 | 2.45× faster |
| isscalar | 1,024 elements | 688.1 | 281.4 | 2.45× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 5,073.0 | 2,074.5 | 2.45× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,995.0 | 2,041.0 | 2.45× faster |
| operator.right shift | 3 elements | 403.6 | 164.7 | 2.45× faster |
| integer minimum | 3 elements, int64 | 387.3 | 157.8 | 2.45× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,352.5 | 551.0 | 2.45× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 8,222.0 | 3,349.5 | 2.45× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 908.5 | 370.0 | 2.46× faster |
| Arguments: stack dtype | 8 × 3, float64 | 2,117.7 | 862.3 | 2.46× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 24,591.5 | 10,010.0 | 2.46× faster |
| floor | 3 elements | 368.4 | 149.9 | 2.46× faster |
| isscalar | 3 elements | 686.6 | 278.7 | 2.46× faster |
| Output reuse: less equal | 512 × 3, float64 | 880.1 | 357.1 | 2.46× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 2,532.9 | 1,027.2 | 2.47× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,346.5 | 546.0 | 2.47× faster |
| less | 3 elements | 391.8 | 158.8 | 2.47× faster |
| equal | 3 elements | 390.0 | 157.9 | 2.47× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,968.0 | 1,606.5 | 2.47× faster |
| Output reuse: equal | 512 × 3, float64 | 886.6 | 358.8 | 2.47× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 453.5 | 183.5 | 2.47× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 942.0 | 381.0 | 2.47× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,335.5 | 540.0 | 2.47× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,394.0 | 563.5 | 2.47× faster |
| in-place right shift | 1,024 elements | 1,362.0 | 550.0 | 2.48× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 3,430.0 | 1,385.0 | 2.48× faster |
| pow | 3 elements | 418.3 | 168.9 | 2.48× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,271.0 | 513.0 | 2.48× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,394.0 | 562.0 | 2.48× faster |
| right shift | 1,024 elements | 767.4 | 309.3 | 2.48× faster |
| not equal | 3 elements | 387.6 | 156.1 | 2.48× faster |
| divmod | 3 elements | 956.3 | 385.0 | 2.48× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 1,740.5 | 700.5 | 2.48× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,056.5 | 1,632.0 | 2.49× faster |
| integer not equal | 3 elements, int64 | 385.5 | 155.0 | 2.49× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 2,041.0 | 820.5 | 2.49× faster |
| log1p | 1,024 elements | 8,358.8 | 3,358.1 | 2.49× faster |
| result type | 3 elements | 183.3 | 73.6 | 2.49× faster |
| atleast 2d | 1,024 elements | 486.0 | 195.1 | 2.49× faster |
| result type | 1,024 elements | 183.4 | 73.6 | 2.49× faster |
| sqrt out | 8 elements | 392.2 | 157.3 | 2.49× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,391.5 | 558.0 | 2.49× faster |
| logical and | 1,024 elements | 1,609.1 | 645.2 | 2.49× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 24,654.0 | 9,883.0 | 2.49× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 949.0 | 380.2 | 2.50× faster |
| greater | 3 elements | 389.7 | 156.1 | 2.50× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 1,324.5 | 530.5 | 2.50× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,314.5 | 1,326.5 | 2.50× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,343.0 | 537.0 | 2.50× faster |
| integer operator.subtract | 3 elements, int64 | 407.8 | 162.9 | 2.50× faster |
| power | 3 elements | 422.6 | 168.8 | 2.50× faster |
| arctan | 1,024 elements | 6,211.7 | 2,480.3 | 2.50× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,227.5 | 490.0 | 2.51× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,331.5 | 531.5 | 2.51× faster |
| integer abs | 1,024 elements, int64 | 646.2 | 257.9 | 2.51× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,182.0 | 2,067.5 | 2.51× faster |
| integer maximum | 3 elements, int64 | 386.4 | 154.1 | 2.51× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,204.0 | 479.0 | 2.51× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 618.8 | 246.1 | 2.51× faster |
| bitwise invert | 3 elements | 340.5 | 135.2 | 2.52× faster |
| arcsin | 1,024 elements | 6,213.8 | 2,466.0 | 2.52× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,328.0 | 527.0 | 2.52× faster |
| bitwise not | 3 elements | 340.7 | 135.2 | 2.52× faster |
| copysign | 1,024 elements | 1,248.4 | 495.3 | 2.52× faster |
| invert | 3 elements | 341.6 | 135.5 | 2.52× faster |
| Output reuse: sign | 8 × 3, float64 | 420.7 | 166.8 | 2.52× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,383.0 | 2,131.5 | 2.53× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,876.0 | 1,138.5 | 2.53× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,271.5 | 1,295.0 | 2.53× faster |
| integer operator.multiply | 3 elements, int64 | 432.0 | 170.9 | 2.53× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 22,317.0 | 8,828.0 | 2.53× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 18,726.5 | 7,402.5 | 2.53× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,328.5 | 525.0 | 2.53× faster |
| integer operator.power | 3 elements, int64 | 402.4 | 159.0 | 2.53× faster |
| operator.xor | 3 elements | 400.5 | 158.1 | 2.53× faster |
| interp.unordered | 3 elements | 778.5 | 307.1 | 2.54× faster |
| Output reuse: arctan | 512 × 3, float64 | 8,907.1 | 3,506.2 | 2.54× faster |
| integer absolute | 1,024 elements, int64 | 655.0 | 257.8 | 2.54× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 848.2 | 333.4 | 2.54× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,233.0 | 484.5 | 2.54× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 901.0 | 353.5 | 2.55× faster |
| interp | 3 elements | 776.8 | 304.4 | 2.55× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 2,044.0 | 800.5 | 2.55× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,321.5 | 517.5 | 2.55× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,595.0 | 2,189.5 | 2.56× faster |
| diagonal | 32 × 32 | 623.4 | 243.6 | 2.56× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,376.0 | 2,100.0 | 2.56× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,403.5 | 2,110.0 | 2.56× faster |
| integer negative | 3 elements, int64 | 345.6 | 134.9 | 2.56× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 22,573.5 | 8,811.0 | 2.56× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,357.5 | 529.5 | 2.56× faster |
| minimum | 3 elements | 392.6 | 153.1 | 2.56× faster |
| operator.left shift | 3 elements | 409.0 | 159.4 | 2.57× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 672.5 | 262.0 | 2.57× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 18,004.5 | 7,005.0 | 2.57× faster |
| operator.floordiv | 3 elements | 442.2 | 172.0 | 2.57× faster |
| count nonzero | 3 elements | 269.7 | 104.7 | 2.58× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 21,136.5 | 8,203.5 | 2.58× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 4,314.5 | 1,674.5 | 2.58× faster |
| integer operator.not equal | 1,024 elements, int64 | 686.0 | 266.2 | 2.58× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,294.0 | 502.0 | 2.58× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,995.0 | 1,158.5 | 2.59× faster |
| log2 | 1,024 elements | 7,424.3 | 2,870.4 | 2.59× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 23,128.0 | 8,938.5 | 2.59× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 25,318.0 | 9,770.0 | 2.59× faster |
| diagonal | 1 × 3 | 629.6 | 242.9 | 2.59× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,293.5 | 499.0 | 2.59× faster |
| maximum | 3 elements | 393.2 | 151.6 | 2.59× faster |
| integer operator.bitwise and | 3 elements, int64 | 406.8 | 156.7 | 2.60× faster |
| fmax | 3 elements | 434.5 | 167.3 | 2.60× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 728.5 | 280.5 | 2.60× faster |
| around.decimals | 3 elements | 2,218.3 | 854.1 | 2.60× faster |
| integer operator.absolute | 1,024 elements, int64 | 652.3 | 251.0 | 2.60× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 12,822.5 | 4,928.0 | 2.60× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,357.5 | 521.5 | 2.60× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 24,911.0 | 9,569.5 | 2.60× faster |
| flip | 1,024 elements | 415.5 | 159.6 | 2.60× faster |
| reshape | 3 elements | 657.6 | 252.3 | 2.61× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 1,348.0 | 517.0 | 2.61× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 24,200.5 | 9,280.0 | 2.61× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 722.0 | 276.0 | 2.62× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 5,647.5 | 2,158.5 | 2.62× faster |
| Output reuse: rint | 8 × 3, float64 | 399.6 | 152.6 | 2.62× faster |
| sign | 3 elements | 353.8 | 135.0 | 2.62× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 24,255.0 | 9,248.5 | 2.62× faster |
| integer operator.multiply | 1,024 elements, int64 | 849.1 | 323.7 | 2.62× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 1,568.9 | 597.9 | 2.62× faster |
| frombuffer.offset | 1,024 elements | 478.8 | 182.4 | 2.62× faster |
| less equal | 3 elements | 417.2 | 158.9 | 2.63× faster |
| positive | 3 elements | 346.8 | 132.0 | 2.63× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,379.5 | 1,286.0 | 2.63× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 1,197.5 | 455.5 | 2.63× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,391.5 | 529.0 | 2.63× faster |
| frombuffer.offset | 3 elements | 479.6 | 182.3 | 2.63× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 676.5 | 257.0 | 2.63× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 23,230.0 | 8,808.5 | 2.64× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 5,684.5 | 2,155.0 | 2.64× faster |
| fmin | 3 elements | 443.9 | 168.1 | 2.64× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 3,857.0 | 1,458.0 | 2.65× faster |
| matmul | 1,024 elements | 880.5 | 332.7 | 2.65× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,425.5 | 538.5 | 2.65× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 4,656.0 | 1,758.5 | 2.65× faster |
| minimum | 1,024 elements | 701.9 | 265.0 | 2.65× faster |
| unique: return counts | 512 elements | 12,533.1 | 4,731.5 | 2.65× faster |
| round.decimals | 3 elements | 2,250.0 | 849.4 | 2.65× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 3,827.5 | 1,443.0 | 2.65× faster |
| integer absolute | 3 elements, int64 | 342.0 | 128.9 | 2.65× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,442.0 | 2,050.0 | 2.65× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,348.0 | 506.5 | 2.66× faster |
| Output reuse: sqrt | 8 × 3, float64 | 397.9 | 149.3 | 2.67× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,588.5 | 2,096.5 | 2.67× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 403.4 | 151.1 | 2.67× faster |
| greater equal | 3 elements | 417.1 | 156.1 | 2.67× faster |
| Arguments: tobytes order | 8 × 3, float64 | 409.7 | 153.3 | 2.67× faster |
| logical xor | 1,024 elements | 1,629.1 | 608.7 | 2.68× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,181.5 | 1,188.5 | 2.68× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 22,885.5 | 8,523.0 | 2.69× faster |
| Output reuse: log1p | 512 × 3, float64 | 12,853.8 | 4,786.8 | 2.69× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,299.0 | 1,228.5 | 2.69× faster |
| divide | 3 elements | 367.0 | 136.4 | 2.69× faster |
| integer abs | 3 elements, int64 | 346.9 | 128.9 | 2.69× faster |
| integer operator.bitwise or | 3 elements, int64 | 433.1 | 160.9 | 2.69× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,232.0 | 457.5 | 2.69× faster |
| Output reuse: arcsin | 512 × 3, float64 | 9,247.1 | 3,431.6 | 2.69× faster |
| Output reuse: log2 | 512 × 3, float64 | 10,831.3 | 4,016.4 | 2.70× faster |
| flip | 3 elements | 416.5 | 154.4 | 2.70× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,119.0 | 1,156.0 | 2.70× faster |
| Output reuse: floor | 8 × 3, float64 | 419.0 | 155.1 | 2.70× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 2,022.3 | 748.0 | 2.70× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,350.5 | 499.5 | 2.70× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 4,370.0 | 1,616.0 | 2.70× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,270.5 | 469.5 | 2.71× faster |
| where(condition): 2d | 8 × 2 | 713.2 | 263.2 | 2.71× faster |
| true divide | 3 elements | 367.7 | 135.5 | 2.71× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,979.5 | 729.0 | 2.72× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 19,096.0 | 7,018.5 | 2.72× faster |
| Arguments: round decimals | 512 × 3, float64 | 4,005.0 | 1,471.9 | 2.72× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,106.5 | 1,141.5 | 2.72× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,463.0 | 537.5 | 2.72× faster |
| sort | 3 elements, non-monotonic | 767.4 | 281.9 | 2.72× faster |
| where(condition): 2d | 512 × 2 | 5,542.0 | 2,032.9 | 2.73× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 692.5 | 254.0 | 2.73× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,175.5 | 431.0 | 2.73× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 4,656.0 | 1,707.0 | 2.73× faster |
| Output reuse: left shift | 512 × 3, int64 | 1,244.4 | 456.1 | 2.73× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 934.5 | 342.5 | 2.73× faster |
| Output reuse: invert | 8 × 3, int64 | 402.6 | 147.5 | 2.73× faster |
| Output reuse: signbit | 8 × 3, float64 | 404.0 | 148.0 | 2.73× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 18,665.0 | 6,833.5 | 2.73× faster |
| integer operator.equal | 3 elements, int64 | 404.0 | 147.7 | 2.74× faster |
| vecdot | 1,024 elements | 788.9 | 288.4 | 2.74× faster |
| Output reuse: positive | 8 × 3, float64 | 403.5 | 147.5 | 2.74× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,411.5 | 515.5 | 2.74× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,407.5 | 514.0 | 2.74× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,160.0 | 423.5 | 2.74× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,165.0 | 425.0 | 2.74× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,187.5 | 433.0 | 2.74× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,451.5 | 1,258.5 | 2.74× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,366.0 | 498.0 | 2.74× faster |
| argwhere | 1,024 elements | 5,128.5 | 1,868.4 | 2.74× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 22,792.0 | 8,303.5 | 2.74× faster |
| operator.right shift | 1,024 elements | 827.9 | 301.6 | 2.75× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,416.5 | 1,608.5 | 2.75× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 18,354.5 | 6,682.0 | 2.75× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 18,378.5 | 6,685.5 | 2.75× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,147.0 | 417.0 | 2.75× faster |
| arccos | 1,024 elements | 6,367.4 | 2,309.9 | 2.76× faster |
| squeeze | 1 × 3 | 289.8 | 105.1 | 2.76× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 7,924.5 | 2,872.0 | 2.76× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 731.5 | 265.0 | 2.76× faster |
| remainder | 3 elements | 396.5 | 143.5 | 2.76× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,075.0 | 1,112.5 | 2.76× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,648.0 | 2,405.0 | 2.76× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 4,173.0 | 1,509.5 | 2.76× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,401.5 | 1,230.0 | 2.77× faster |
| operator.matmul | 1,024 elements | 825.9 | 298.5 | 2.77× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,487.5 | 2,343.5 | 2.77× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 1,178.5 | 425.5 | 2.77× faster |
| integer true divide | 3 elements, int64 | 871.5 | 314.0 | 2.78× faster |
| array equal | 1,024 elements | 1,553.9 | 559.8 | 2.78× faster |
| diag | 3 elements | 977.7 | 352.0 | 2.78× faster |
| integer operator.less equal | 3 elements, int64 | 403.4 | 145.1 | 2.78× faster |
| integer divide | 3 elements, int64 | 872.3 | 313.5 | 2.78× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,478.0 | 1,249.5 | 2.78× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,694.5 | 1,686.0 | 2.78× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 1,138.0 | 408.5 | 2.79× faster |
| Output reuse: isfinite | 8 × 3, float64 | 411.4 | 147.6 | 2.79× faster |
| Output reuse: ceil | 8 × 3, float64 | 431.2 | 154.7 | 2.79× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 7,708.0 | 2,762.0 | 2.79× faster |
| integer operator.less | 3 elements, int64 | 404.3 | 144.8 | 2.79× faster |
| integer operator.greater equal | 3 elements, int64 | 405.5 | 145.2 | 2.79× faster |
| floor divide | 3 elements | 402.9 | 144.2 | 2.79× faster |
| mod | 3 elements | 401.0 | 143.5 | 2.79× faster |
| dot | 1,024 elements | 648.4 | 232.0 | 2.79× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,421.5 | 507.5 | 2.80× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,463.5 | 2,307.5 | 2.80× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,157.0 | 2,198.0 | 2.80× faster |
| Output reuse: floor divide | 512 × 3, float64 | 13,731.6 | 4,901.4 | 2.80× faster |
| Arguments: take wrap | 512 × 3, float64 | 3,161.4 | 1,128.2 | 2.80× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,396.5 | 1,568.5 | 2.80× faster |
| Output reuse: isnan | 8 × 3, float64 | 417.9 | 149.0 | 2.80× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,340.5 | 2,260.5 | 2.80× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,427.5 | 1,577.5 | 2.81× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,587.0 | 2,345.0 | 2.81× faster |
| Output reuse: divmod | 512 × 3, float64 | 15,000.2 | 5,332.8 | 2.81× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,159.5 | 412.0 | 2.81× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 19,230.0 | 6,825.0 | 2.82× faster |
| integer operator.greater | 3 elements, int64 | 405.4 | 143.7 | 2.82× faster |
| sqrt | 3 elements | 338.3 | 119.9 | 2.82× faster |
| Output reuse: abs | 8 × 3, float64 | 414.6 | 146.8 | 2.82× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,388.5 | 1,553.5 | 2.82× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1,256.0 | 444.5 | 2.83× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,613.5 | 1,632.0 | 2.83× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,204.5 | 426.0 | 2.83× faster |
| vector norm: ord=0, axis=0 | 512 elements | 3,283.5 | 1,159.5 | 2.83× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,208.5 | 426.5 | 2.83× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 3,892.5 | 1,373.5 | 2.83× faster |
| Arguments: stack axis | 8 × 3, float64 | 2,255.9 | 796.0 | 2.83× faster |
| column stack | 3 elements | 1,607.7 | 567.2 | 2.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 1,434.5 | 506.0 | 2.83× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 17,834.5 | 6,278.0 | 2.84× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,549.8 | 545.3 | 2.84× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 17,950.0 | 6,314.0 | 2.84× faster |
| Output reuse: negative | 8 × 3, float64 | 422.3 | 148.4 | 2.85× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 1,151.5 | 404.5 | 2.85× faster |
| vstack | 3 elements | 1,762.6 | 619.0 | 2.85× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 3,941.0 | 1,382.5 | 2.85× faster |
| Output reuse: arccos | 512 × 3, float64 | 9,533.1 | 3,338.2 | 2.86× faster |
| around.decimals | 1,024 elements | 3,585.0 | 1,254.7 | 2.86× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,658.5 | 1,280.0 | 2.86× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,435.5 | 502.0 | 2.86× faster |
| inner | 1,024 elements | 821.7 | 287.0 | 2.86× faster |
| integer operator.negative | 3 elements, int64 | 367.1 | 128.1 | 2.87× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,577.5 | 1,596.5 | 2.87× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,538.9 | 536.6 | 2.87× faster |
| linspace: dtype=float64 | 512 samples | 5,669.9 | 1,977.0 | 2.87× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 690.0 | 240.5 | 2.87× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,313.0 | 457.0 | 2.87× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,396.5 | 1,527.5 | 2.88× faster |
| linspace: dtype=bool | 512 samples | 6,289.8 | 2,180.6 | 2.88× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,122.5 | 1,082.5 | 2.88× faster |
| diag | 32 elements | 1,378.3 | 477.7 | 2.89× faster |
| Output reuse: fabs | 8 × 3, float64 | 423.0 | 146.5 | 2.89× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 4,481.0 | 1,551.5 | 2.89× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,286.0 | 445.0 | 2.89× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,453.5 | 1,540.0 | 2.89× faster |
| Output reuse: isneginf | 512 × 3, float64 | 2,154.0 | 744.1 | 2.89× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,863.5 | 1,334.0 | 2.90× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 1,130.0 | 390.0 | 2.90× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,430.0 | 493.0 | 2.90× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,556.6 | 536.6 | 2.90× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,740.0 | 1,289.0 | 2.90× faster |
| fliplr | 1,024 elements | 350.8 | 120.9 | 2.90× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 1,071.0 | 369.0 | 2.90× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 775.0 | 267.0 | 2.90× faster |
| hypot | 1,024 elements | 9,125.3 | 3,142.2 | 2.90× faster |
| round.decimals | 1,024 elements | 3,607.0 | 1,241.7 | 2.90× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,993.5 | 1,030.5 | 2.90× faster |
| Output reuse: hypot | 8 × 3, float64 | 879.9 | 302.8 | 2.91× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 4,462.0 | 1,534.5 | 2.91× faster |
| array equiv | 1,024 elements | 1,919.3 | 659.9 | 2.91× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 591.7 | 203.3 | 2.91× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,384.0 | 475.5 | 2.91× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 775.0 | 266.0 | 2.91× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 1,066.5 | 366.0 | 2.91× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,696.5 | 1,268.5 | 2.91× faster |
| 3D vector absolute value | pre-existing rows | 357.9 | 122.8 | 2.91× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 5,260.6 | 1,804.8 | 2.91× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 4,439.0 | 1,522.5 | 2.92× faster |
| abs | 3 elements | 356.4 | 122.2 | 2.92× faster |
| Arguments: index range | 512 × 3, float64 | 27,026.5 | 9,266.3 | 2.92× faster |
| absolute | 3 elements | 356.6 | 122.2 | 2.92× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,667.0 | 1,255.0 | 2.92× faster |
| Output reuse: isinf | 8 × 3, float64 | 421.1 | 144.1 | 2.92× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,302.5 | 445.5 | 2.92× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,156.5 | 395.5 | 2.92× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,237.5 | 1,107.0 | 2.92× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,289.0 | 440.5 | 2.93× faster |
| Arguments: interp period | 8 elements | 9,650.0 | 3,297.4 | 2.93× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,298.5 | 443.5 | 2.93× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 4,400.5 | 1,502.5 | 2.93× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,484.0 | 1,529.5 | 2.93× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,440.0 | 1,513.5 | 2.93× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,416.0 | 482.0 | 2.94× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,369.5 | 466.0 | 2.94× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,156.5 | 393.5 | 2.94× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 789.5 | 268.5 | 2.94× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 701.5 | 238.5 | 2.94× faster |
| 2D vector absolute value | pre-existing rows | 357.8 | 121.6 | 2.94× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 1,130.0 | 384.0 | 2.94× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,331.0 | 452.0 | 2.94× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,922.5 | 651.8 | 2.95× faster |
| logical not | 3 elements | 347.3 | 117.7 | 2.95× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,576.5 | 1,889.5 | 2.95× faster |
| ones | 1,024 elements | 1,124.9 | 381.0 | 2.95× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,626.0 | 1,566.5 | 2.95× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 4,532.5 | 1,534.5 | 2.95× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,254.0 | 424.5 | 2.95× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 1,730.0 | 585.5 | 2.95× faster |
| squared length | 1,024 elements | 669.6 | 226.6 | 2.95× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,699.0 | 1,928.5 | 2.96× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,729.5 | 1,937.5 | 2.96× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,303.0 | 440.5 | 2.96× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,478.0 | 499.5 | 2.96× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,263.0 | 1,439.5 | 2.96× faster |
| fliplr | 3 elements | 356.9 | 120.5 | 2.96× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,362.5 | 460.0 | 2.96× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,615.0 | 1,558.0 | 2.96× faster |
| in-place floor divide | 3 elements | 989.5 | 334.0 | 2.96× faster |
| Arguments: unique equal nan | 512 elements | 11,194.8 | 3,778.5 | 2.96× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 4,513.5 | 1,521.0 | 2.97× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,506.9 | 507.7 | 2.97× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,721.5 | 1,253.0 | 2.97× faster |
| integer positive | 1,024 elements, int64 | 602.8 | 202.8 | 2.97× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 705.0 | 237.0 | 2.97× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,357.5 | 456.0 | 2.98× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,989.5 | 1,340.0 | 2.98× faster |
| flatnonzero | 3 elements | 892.1 | 299.4 | 2.98× faster |
| arange | 3 elements | 388.0 | 130.2 | 2.98× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,753.5 | 1,259.0 | 2.98× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,085.0 | 1,369.5 | 2.98× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,825.5 | 1,282.5 | 2.98× faster |
| broadcast arrays | 3 elements | 1,052.4 | 352.5 | 2.99× faster |
| Arguments: take wrap | 8 × 3, float64 | 1,016.4 | 340.3 | 2.99× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 3,867.0 | 1,294.0 | 2.99× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 12,859.5 | 4,303.0 | 2.99× faster |
| random.rand | 3 elements | 524.1 | 175.3 | 2.99× faster |
| arange | 1,024 elements | 711.4 | 237.7 | 2.99× faster |
| distance | 1,024 elements | 2,262.5 | 754.7 | 3.00× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,165.0 | 388.5 | 3.00× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,107.5 | 1,367.5 | 3.00× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 12,348.0 | 4,110.0 | 3.00× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,163.0 | 387.0 | 3.01× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,393.0 | 463.5 | 3.01× faster |
| broadcast arrays | 1,024 elements | 1,058.1 | 352.0 | 3.01× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,936.0 | 976.0 | 3.01× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 12,349.5 | 4,105.0 | 3.01× faster |
| sign | 1,024 elements | 1,215.6 | 404.0 | 3.01× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,330.5 | 441.0 | 3.02× faster |
| Arguments: take clip | 8 × 3, float64 | 1,010.4 | 334.4 | 3.02× faster |
| negative | 3 elements | 368.9 | 121.8 | 3.03× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,167.0 | 385.0 | 3.03× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 1,273.5 | 420.1 | 3.03× faster |
| integer operator.not equal | 3 elements, int64 | 434.8 | 143.4 | 3.03× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,394.0 | 459.5 | 3.03× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,205.5 | 397.0 | 3.04× faster |
| argmin | 1,024 elements | 1,128.4 | 371.4 | 3.04× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,903.5 | 1,283.5 | 3.04× faster |
| integer operator.invert | 3 elements, int64 | 387.4 | 127.2 | 3.05× faster |
| Arguments: reshape copy | 8 × 3, float64 | 1,102.9 | 361.8 | 3.05× faster |
| stack | 1,024 elements | 2,634.7 | 864.1 | 3.05× faster |
| bool | scalar 3 | 255.6 | 83.7 | 3.05× faster |
| ix  | 1,024 elements | 1,846.4 | 604.4 | 3.05× faster |
| Output reuse: sign | 512 × 3, float64 | 1,728.3 | 564.9 | 3.06× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 21,610.0 | 7,063.0 | 3.06× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 3,844.5 | 1,256.5 | 3.06× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,401.0 | 457.5 | 3.06× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,294.0 | 422.5 | 3.06× faster |
| Arguments: diff order axis | 512 × 3, float64 | 9,322.4 | 3,041.0 | 3.07× faster |
| logical not | 1,024 elements | 1,091.6 | 355.9 | 3.07× faster |
| bool | scalar 1,024 | 255.7 | 83.3 | 3.07× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,258.0 | 409.5 | 3.07× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,383.5 | 450.0 | 3.07× faster |
| fmin.different | 3 elements | 401.6 | 130.5 | 3.08× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,100.5 | 1,654.5 | 3.08× faster |
| ptp | 1,024 elements | 2,418.2 | 784.4 | 3.08× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,124.0 | 1,337.5 | 3.08× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,194.5 | 1,684.5 | 3.08× faster |
| variable-count repeat | 512 elements, float64, reversed | 15,499.5 | 5,026.0 | 3.08× faster |
| integer operator.positive | 3 elements, int64 | 377.7 | 122.4 | 3.09× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,842.5 | 1,243.0 | 3.09× faster |
| left shift | 1,024 elements | 700.0 | 226.3 | 3.09× faster |
| Output reuse: round | 512 × 3, float64 | 1,407.2 | 454.5 | 3.10× faster |
| expm1 | 1,024 elements | 7,455.1 | 2,407.4 | 3.10× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,404.0 | 1,745.0 | 3.10× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 2,168.6 | 698.9 | 3.10× faster |
| linspace: dtype=int64 | 512 samples | 7,114.9 | 2,291.0 | 3.11× faster |
| array equal | 3 elements | 1,193.0 | 384.1 | 3.11× faster |
| integer operator.true divide | 3 elements, int64 | 884.7 | 284.8 | 3.11× faster |
| eye | 2 × 2 | 1,026.1 | 330.2 | 3.11× faster |
| Output reuse: radians | 512 × 3, float64 | 2,418.8 | 778.2 | 3.11× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 12,303.0 | 3,954.0 | 3.11× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 21,416.5 | 6,881.5 | 3.11× faster |
| integer operator.absolute | 3 elements, int64 | 380.7 | 122.3 | 3.11× faster |
| Array method: prod | 1,024 elements | 1,703.5 | 547.1 | 3.11× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 11,448.0 | 3,676.5 | 3.11× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 868.0 | 278.5 | 3.12× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,342.0 | 430.5 | 3.12× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 12,532.5 | 4,019.5 | 3.12× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,318.1 | 421.3 | 3.13× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,372.0 | 438.5 | 3.13× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 3,671.0 | 1,173.0 | 3.13× faster |
| variable-count repeat | 512 elements, float64, contiguous | 15,079.5 | 4,811.5 | 3.13× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 3,631.0 | 1,158.0 | 3.14× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,478.5 | 471.5 | 3.14× faster |
| 3D vector unary plus | pre-existing rows | 386.7 | 123.2 | 3.14× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,492.0 | 475.0 | 3.14× faster |
| add | 1,024 elements | 803.2 | 255.7 | 3.14× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,335.5 | 425.0 | 3.14× faster |
| Output reuse: isposinf | 512 × 3, float64 | 2,634.6 | 837.0 | 3.15× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,134.0 | 1,631.0 | 3.15× faster |
| linspace: retstep=True | 512 samples | 5,299.6 | 1,682.9 | 3.15× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,890.4 | 599.7 | 3.15× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 2,194.7 | 696.2 | 3.15× faster |
| nanmax | 1,024 elements, finite/NaN | 2,823.9 | 894.5 | 3.16× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,502.5 | 1,426.0 | 3.16× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,299.5 | 411.5 | 3.16× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,457.0 | 1,726.5 | 3.16× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,424.5 | 1,716.0 | 3.16× faster |
| Array method: prod | 3 elements | 658.6 | 208.3 | 3.16× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,818.0 | 1,207.0 | 3.16× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 11,717.5 | 3,703.5 | 3.16× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,989.5 | 1,576.5 | 3.16× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,330.5 | 420.0 | 3.17× faster |
| isneginf | 1,024 elements | 1,770.7 | 558.0 | 3.17× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,386.5 | 436.5 | 3.18× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 3,776.5 | 1,188.0 | 3.18× faster |
| array equiv | 3 elements | 1,507.5 | 473.8 | 3.18× faster |
| 2D vector unary plus | pre-existing rows | 390.1 | 122.6 | 3.18× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,431.0 | 449.5 | 3.18× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 11,529.0 | 3,613.5 | 3.19× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,403.5 | 439.5 | 3.19× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,544.4 | 483.2 | 3.20× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 11,421.5 | 3,571.5 | 3.20× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,222.5 | 381.5 | 3.20× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 11,544.5 | 3,602.0 | 3.21× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 2,235.0 | 696.5 | 3.21× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 11,304.0 | 3,516.5 | 3.21× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 11,838.0 | 3,673.0 | 3.22× faster |
| Array protocol: contains | 1,024 int64 elements | 1,840.4 | 570.7 | 3.22× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,397.0 | 432.0 | 3.23× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 7,191.1 | 2,223.4 | 3.23× faster |
| cumsum | 1,024 elements | 3,785.4 | 1,170.1 | 3.24× faster |
| diff | 3 elements | 1,679.0 | 518.9 | 3.24× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,235.0 | 381.5 | 3.24× faster |
| ix  | 3 elements | 1,885.4 | 582.1 | 3.24× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 11,707.0 | 3,614.0 | 3.24× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 11,976.0 | 3,694.5 | 3.24× faster |
| deg2rad | 1,024 elements | 1,740.9 | 537.0 | 3.24× faster |
| radians | 1,024 elements | 1,741.8 | 537.1 | 3.24× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,974.0 | 1,223.5 | 3.25× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 11,075.5 | 3,405.5 | 3.25× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 11,885.5 | 3,642.5 | 3.26× faster |
| variable-count repeat | 512 elements, int64, reversed | 15,583.0 | 4,771.5 | 3.27× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 373.8 | 114.2 | 3.27× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 1,719.0 | 524.5 | 3.28× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 10,861.5 | 3,313.5 | 3.28× faster |
| log10 | 1,024 elements | 9,360.0 | 2,854.9 | 3.28× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 3,715.5 | 1,133.0 | 3.28× faster |
| Arguments: clip bounds | 512 × 3, float64 | 2,655.0 | 807.9 | 3.29× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,120.5 | 1,253.0 | 3.29× faster |
| Arguments: searchsorted right | 512 elements | 992.1 | 301.6 | 3.29× faster |
| degrees | 1,024 elements | 1,736.6 | 527.9 | 3.29× faster |
| ones like | 1,024 elements | 1,367.8 | 415.6 | 3.29× faster |
| rad2deg | 1,024 elements | 1,771.1 | 536.6 | 3.30× faster |
| full | 1,024 elements | 992.7 | 300.1 | 3.31× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 13,330.0 | 4,025.0 | 3.31× faster |
| moveaxis | 1 × 3 | 2,091.8 | 631.2 | 3.31× faster |
| Array protocol: reversed | 1,024 int64 elements | 26,344.7 | 7,940.9 | 3.32× faster |
| variable-count repeat | 512 elements, int64, contiguous | 15,009.0 | 4,523.0 | 3.32× faster |
| take | 3 elements | 856.7 | 258.1 | 3.32× faster |
| Output reuse: clip | 8 × 3, float64 | 1,962.4 | 590.4 | 3.32× faster |
| Output reuse: ptp | 8 × 3, float64 | 3,256.5 | 979.7 | 3.32× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 13,596.5 | 4,089.5 | 3.32× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,513.0 | 1,054.5 | 3.33× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,355.0 | 406.5 | 3.33× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,375.0 | 412.5 | 3.33× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,417.0 | 425.0 | 3.33× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 11,036.0 | 3,307.0 | 3.34× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 3,428.5 | 1,027.0 | 3.34× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,749.5 | 1,721.0 | 3.34× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,686.5 | 1,402.5 | 3.34× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,928.5 | 1,175.5 | 3.34× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 3,861.5 | 1,154.5 | 3.34× faster |
| 2D vector negation | pre-existing rows | 376.5 | 112.5 | 3.35× faster |
| Output reuse: sum | 512 × 3, float64 | 8,951.8 | 2,673.1 | 3.35× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,140.0 | 1,235.5 | 3.35× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,425.5 | 425.0 | 3.35× faster |
| Output reuse: degrees | 512 × 3, float64 | 2,437.2 | 725.9 | 3.36× faster |
| Output reuse: expm1 | 512 × 3, float64 | 11,571.5 | 3,445.3 | 3.36× faster |
| moveaxis | 16 × 64 | 2,114.9 | 629.1 | 3.36× faster |
| Output reuse: log10 | 512 × 3, float64 | 13,617.0 | 4,047.7 | 3.36× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 717.9 | 213.1 | 3.37× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 3,981.0 | 1,181.5 | 3.37× faster |
| full like | 1,024 elements | 1,158.7 | 343.5 | 3.37× faster |
| Output reuse: argmin | 8 × 3, float64 | 892.6 | 263.9 | 3.38× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 717.3 | 211.7 | 3.39× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,191.0 | 1,236.0 | 3.39× faster |
| trace | 1 × 3 | 1,078.0 | 317.9 | 3.39× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 11,017.5 | 3,248.5 | 3.39× faster |
| sum method: out | 8 × 4 × 3, float64 | 1,826.5 | 538.3 | 3.39× faster |
| Output reuse: fmin | 8 × 3, float64 | 716.4 | 210.9 | 3.40× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 3,047.7 | 895.8 | 3.40× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 21,026.5 | 6,179.5 | 3.40× faster |
| Arguments: clip aliases | 512 × 3, float64 | 3,170.0 | 931.4 | 3.40× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,421.5 | 417.5 | 3.40× faster |
| Output reuse: fmax | 8 × 3, float64 | 716.0 | 210.0 | 3.41× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,017.5 | 1,469.0 | 3.42× faster |
| operator.left shift | 1,024 elements | 736.3 | 215.4 | 3.42× faster |
| integer operator.positive | 1,024 elements, int64 | 654.1 | 191.3 | 3.42× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 13,545.0 | 3,960.5 | 3.42× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,307.5 | 382.0 | 3.42× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,450.0 | 423.5 | 3.42× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 6,246.0 | 1,820.5 | 3.43× faster |
| Array method: min | 3 elements | 561.7 | 163.5 | 3.44× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,648.5 | 1,353.0 | 3.44× faster |
| Output reuse: argmax | 8 × 3, float64 | 918.4 | 267.2 | 3.44× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 6,191.5 | 1,800.0 | 3.44× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,986.4 | 577.1 | 3.44× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,635.0 | 1,346.0 | 3.44× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,708.5 | 1,076.5 | 3.44× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 10,951.5 | 3,178.0 | 3.45× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 6,116.0 | 1,772.5 | 3.45× faster |
| Output reuse: stack | 8 × 3, float64 | 2,259.9 | 654.9 | 3.45× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 13,521.5 | 3,917.0 | 3.45× faster |
| Arguments: index range | 8 × 3, float64 | 2,194.5 | 635.7 | 3.45× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 2,579.0 | 746.5 | 3.45× faster |
| trace | 32 × 32 | 1,063.9 | 307.7 | 3.46× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 3,071.4 | 888.0 | 3.46× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 12,455.0 | 3,598.5 | 3.46× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,111.5 | 1,187.5 | 3.46× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,883.5 | 1,410.0 | 3.46× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,549.0 | 1,313.0 | 3.46× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 2,484.2 | 716.9 | 3.47× faster |
| nanmin | 1,024 elements, finite/NaN | 2,828.8 | 815.2 | 3.47× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 18,530.0 | 5,337.0 | 3.47× faster |
| Output reuse: fmax | 512 × 3, float64 | 1,448.2 | 417.0 | 3.47× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,220.0 | 1,501.0 | 3.48× faster |
| ravel multi index | 3 elements | 913.2 | 262.3 | 3.48× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 6,094.5 | 1,750.5 | 3.48× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,212.5 | 348.0 | 3.48× faster |
| Output reuse: fmin | 512 × 3, float64 | 1,451.7 | 416.5 | 3.49× faster |
| in-place power | 3 elements | 485.5 | 139.0 | 3.49× faster |
| outer | 1,024 elements | 12,164.8 | 3,481.7 | 3.49× faster |
| Array method: max | 3 elements | 562.7 | 161.0 | 3.50× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 4,974.0 | 1,421.0 | 3.50× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,422.0 | 406.0 | 3.50× faster |
| take | 1,024 elements | 2,262.9 | 645.6 | 3.51× faster |
| isposinf | 1,024 elements | 2,183.8 | 622.3 | 3.51× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,857.0 | 1,384.0 | 3.51× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 1,187.9 | 338.4 | 3.51× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 21,542.0 | 6,133.5 | 3.51× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 19,963.0 | 5,680.0 | 3.51× faster |
| in-place power | 1,024 elements | 851.0 | 242.0 | 3.52× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,477.0 | 420.0 | 3.52× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 19,774.5 | 5,617.5 | 3.52× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,120.0 | 1,169.5 | 3.52× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,414.5 | 401.5 | 3.52× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,887.0 | 1,386.5 | 3.52× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 3,772.2 | 1,069.7 | 3.53× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 12,741.0 | 3,603.0 | 3.54× faster |
| eye | 32 × 32 | 1,487.8 | 420.3 | 3.54× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 3,860.5 | 1,090.1 | 3.54× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 738.9 | 208.5 | 3.54× faster |
| rollaxis | 16 × 64 | 611.9 | 172.6 | 3.55× faster |
| Output reuse: minimum | 512 × 3, float64 | 1,462.5 | 412.5 | 3.55× faster |
| rollaxis | 1 × 3 | 613.8 | 173.0 | 3.55× faster |
| Output reuse: maximum | 512 × 3, float64 | 1,462.4 | 411.8 | 3.55× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 12,880.0 | 3,625.0 | 3.55× faster |
| cross | 1,024 × 3 | 22,827.0 | 6,408.5 | 3.56× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,465.0 | 411.0 | 3.56× faster |
| Array method: any | 3 elements | 1,161.7 | 325.9 | 3.56× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,771.5 | 1,335.5 | 3.57× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 4,956.5 | 1,386.5 | 3.57× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 22,010.5 | 6,157.0 | 3.57× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 12,928.0 | 3,615.0 | 3.58× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 10,937.0 | 3,058.0 | 3.58× faster |
| in-place left shift | 1,024 elements | 1,275.5 | 356.5 | 3.58× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,680.0 | 1,308.0 | 3.58× faster |
| 3D vector negation | pre-existing rows | 403.6 | 112.8 | 3.58× faster |
| Array method: sum | 1,024 elements | 807.2 | 225.5 | 3.58× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,562.5 | 436.5 | 3.58× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 888.5 | 248.0 | 3.58× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 27,741.5 | 7,736.5 | 3.59× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,783.0 | 1,332.5 | 3.59× faster |
| Output reuse: cos | 512 × 3, float64 | 10,684.5 | 2,975.8 | 3.59× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,774.5 | 1,328.0 | 3.60× faster |
| sin out | 512 elements | 4,026.9 | 1,118.7 | 3.60× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,897.0 | 1,360.0 | 3.60× faster |
| sin | 1,024 elements | 6,832.3 | 1,893.8 | 3.61× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 1,189.7 | 328.9 | 3.62× faster |
| around | 1,024 elements | 1,319.3 | 363.2 | 3.63× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,912.0 | 1,351.0 | 3.64× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,581.5 | 1,260.0 | 3.64× faster |
| logical or | 1,024 elements | 1,636.0 | 449.9 | 3.64× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,766.0 | 1,310.5 | 3.64× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,647.0 | 1,276.5 | 3.64× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 5,025.0 | 1,380.0 | 3.64× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,702.0 | 1,564.5 | 3.64× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 1,143.1 | 312.4 | 3.66× faster |
| meshgrid | two 32-element vectors | 11,231.9 | 3,065.0 | 3.66× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,004.5 | 1,365.5 | 3.66× faster |
| hstack | 1,024 elements | 1,963.5 | 535.7 | 3.67× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,706.0 | 1,281.5 | 3.67× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 5,058.5 | 1,377.0 | 3.67× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,220.0 | 1,419.0 | 3.68× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,547.5 | 691.5 | 3.68× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 5,109.5 | 1,384.5 | 3.69× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,653.5 | 1,258.0 | 3.70× faster |
| Array protocol: iter | 1,024 int64 elements | 28,821.9 | 7,788.2 | 3.70× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,460.5 | 394.5 | 3.70× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,597.5 | 431.5 | 3.70× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,782.0 | 1,561.0 | 3.70× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,459.5 | 394.0 | 3.70× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,647.5 | 1,254.5 | 3.70× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 1,198.5 | 323.4 | 3.71× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,076.5 | 1,367.0 | 3.71× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 21,698.5 | 5,840.0 | 3.72× faster |
| Arguments: fromiter count | 512 Python integers | 10,338.8 | 2,780.3 | 3.72× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,699.0 | 1,263.5 | 3.72× faster |
| cos | 1,024 elements | 7,626.1 | 2,050.1 | 3.72× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 19,878.0 | 5,343.0 | 3.72× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 1,212.8 | 325.7 | 3.72× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,507.0 | 673.0 | 3.73× faster |
| stack | 3 elements | 1,833.3 | 491.6 | 3.73× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 2,284.4 | 612.5 | 3.73× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 3,252.9 | 872.1 | 3.73× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,698.5 | 1,258.0 | 3.73× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,689.0 | 1,521.5 | 3.74× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,565.0 | 682.5 | 3.76× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,789.0 | 1,273.5 | 3.76× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 19,091.0 | 5,076.5 | 3.76× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,822.5 | 1,546.0 | 3.77× faster |
| Output reuse: positive | 512 × 3, float64 | 1,028.2 | 272.3 | 3.78× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,484.0 | 1,712.0 | 3.79× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 20,438.0 | 5,393.0 | 3.79× faster |
| intp | scalar 3 | 311.8 | 82.2 | 3.79× faster |
| Output reuse: sin | 512 × 3, float64 | 10,338.9 | 2,719.5 | 3.80× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,718.0 | 1,240.0 | 3.80× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 3,777.5 | 992.1 | 3.81× faster |
| int64 | scalar 1,024 | 311.3 | 81.7 | 3.81× faster |
| Output reuse: copysign | 8 × 3, float64 | 701.9 | 184.1 | 3.81× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,530.0 | 663.0 | 3.82× faster |
| Output reuse: minimum | 8 × 3, float64 | 731.3 | 191.5 | 3.82× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,605.0 | 1,202.5 | 3.83× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,330.5 | 347.0 | 3.83× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,789.0 | 987.0 | 3.84× faster |
| linalg.norm | 1,024 elements | 1,237.5 | 322.3 | 3.84× faster |
| int64 | scalar 3 | 312.2 | 81.3 | 3.84× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,037.0 | 1,570.5 | 3.84× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,268.5 | 590.0 | 3.84× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,655.0 | 1,470.0 | 3.85× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,426.0 | 630.5 | 3.85× faster |
| expand dims | 1,024 elements | 1,250.9 | 324.7 | 3.85× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,700.0 | 1,219.5 | 3.85× faster |
| Output reuse: maximum | 8 × 3, float64 | 721.5 | 187.0 | 3.86× faster |
| intp | scalar 1,024 | 311.2 | 80.6 | 3.86× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 1,554.0 | 402.0 | 3.87× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,520.5 | 650.5 | 3.87× faster |
| fromiter | 1,024 elements | 19,898.5 | 5,123.7 | 3.88× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 4,005.5 | 1,029.5 | 3.89× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 7,307.5 | 1,878.0 | 3.89× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,643.5 | 936.0 | 3.89× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 4,012.0 | 1,030.5 | 3.89× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,899.0 | 1,515.0 | 3.89× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,361.0 | 1,632.5 | 3.90× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,267.5 | 581.5 | 3.90× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 2,021.9 | 518.4 | 3.90× faster |
| Output reuse: tan | 512 × 3, float64 | 11,221.8 | 2,877.1 | 3.90× faster |
| Arguments: index tuple | 8 × 3, float64 | 1,663.6 | 426.2 | 3.90× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,450.5 | 626.0 | 3.91× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 5,474.0 | 1,393.5 | 3.93× faster |
| amax | 1,024 elements | 1,448.6 | 368.1 | 3.94× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,229.5 | 1,073.5 | 3.94× faster |
| bincount | 1,024 elements | 1,274.8 | 323.1 | 3.95× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,438.5 | 618.0 | 3.95× faster |
| Arguments: index tuple | 512 × 3, float64 | 1,654.7 | 418.4 | 3.95× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,991.0 | 1,009.0 | 3.96× faster |
| expand dims | 3 elements | 1,291.5 | 326.5 | 3.96× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,214.0 | 559.5 | 3.96× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 2,595.6 | 655.1 | 3.96× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,570.5 | 648.0 | 3.97× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 5,511.5 | 1,388.5 | 3.97× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 2,282.5 | 575.0 | 3.97× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 21,496.5 | 5,410.5 | 3.97× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,253.0 | 1,070.0 | 3.97× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,391.5 | 349.5 | 3.98× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 3,868.4 | 971.0 | 3.98× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,483.0 | 372.0 | 3.99× faster |
| 2D vector addition | indexed row, tuple as right operand | 890.6 | 223.2 | 3.99× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 880.2 | 220.1 | 4.00× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 3,363.5 | 841.0 | 4.00× faster |
| 2D vector addition | indexed row, tuple as left operand | 877.3 | 219.3 | 4.00× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,243.5 | 560.0 | 4.01× faster |
| Arguments: searchsorted right | 8 elements | 962.5 | 239.9 | 4.01× faster |
| Output reuse: copysign | 512 × 3, float64 | 1,929.1 | 480.4 | 4.02× faster |
| determinant | 32 × 32 | 9,625.2 | 2,393.9 | 4.02× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 876.5 | 217.9 | 4.02× faster |
| Arguments: stack axis | 512 × 3, float64 | 5,341.9 | 1,327.0 | 4.03× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,426.5 | 599.5 | 4.05× faster |
| identity | 2 × 2 | 1,432.6 | 353.9 | 4.05× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 873.8 | 215.7 | 4.05× faster |
| Array protocol: iter | 3 int64 elements | 571.3 | 140.8 | 4.06× faster |
| Output reuse: logical not | 512 × 3, float64 | 1,503.2 | 369.7 | 4.07× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,262.5 | 1,046.0 | 4.08× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 19,604.5 | 4,800.0 | 4.08× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 5,122.0 | 1,253.5 | 4.09× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,688.5 | 1,392.0 | 4.09× faster |
| tan | 1,024 elements | 8,118.5 | 1,986.2 | 4.09× faster |
| broadcast shapes | 3 elements | 1,124.8 | 275.1 | 4.09× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,156.0 | 1,261.0 | 4.09× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 2,304.5 | 563.0 | 4.09× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,548.5 | 622.5 | 4.09× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,451.0 | 354.0 | 4.10× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,310.0 | 1,050.5 | 4.10× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 7,257.5 | 1,765.0 | 4.11× faster |
| Output reuse: less | 8 × 3, float64 | 703.3 | 171.0 | 4.11× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 896.4 | 217.7 | 4.12× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,508.5 | 609.0 | 4.12× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,490.5 | 361.5 | 4.12× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 910.6 | 220.7 | 4.13× faster |
| Output reuse: not equal | 8 × 3, float64 | 701.7 | 169.9 | 4.13× faster |
| linalg.det | 32 × 32 | 9,661.0 | 2,337.9 | 4.13× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 21,471.0 | 5,192.0 | 4.14× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,678.0 | 647.5 | 4.14× faster |
| 3D vector addition | indexed row, tuple as right operand | 933.8 | 225.2 | 4.15× faster |
| broadcast shapes | 1,024 elements | 1,143.4 | 275.7 | 4.15× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 970.5 | 234.0 | 4.15× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,552.0 | 615.0 | 4.15× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 22,211.5 | 5,349.0 | 4.15× faster |
| linspace: endpoint=False | 512 samples | 4,776.0 | 1,149.6 | 4.15× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,500.5 | 601.5 | 4.16× faster |
| unique: return index | 512 elements | 14,703.7 | 3,536.9 | 4.16× faster |
| Output reuse: greater | 8 × 3, float64 | 704.5 | 169.3 | 4.16× faster |
| Output reuse: greater equal | 8 × 3, float64 | 696.6 | 167.4 | 4.16× faster |
| Output reuse: less equal | 8 × 3, float64 | 710.6 | 170.4 | 4.17× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 895.0 | 214.6 | 4.17× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 5,168.0 | 1,239.0 | 4.17× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 4,218.0 | 1,011.0 | 4.17× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,240.0 | 1,255.5 | 4.17× faster |
| round | 1,024 elements | 1,341.1 | 321.2 | 4.18× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,220.0 | 1,249.5 | 4.18× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,414.0 | 577.5 | 4.18× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,675.5 | 640.0 | 4.18× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 21,768.0 | 5,206.5 | 4.18× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 19,954.5 | 4,771.5 | 4.18× faster |
| Output reuse: equal | 8 × 3, float64 | 712.7 | 170.3 | 4.18× faster |
| full like | 3 elements | 884.7 | 211.3 | 4.19× faster |
| 3D vector addition | indexed row, tuple as left operand | 929.8 | 221.9 | 4.19× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 917.3 | 218.7 | 4.19× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 22,298.5 | 5,315.5 | 4.19× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 21,673.5 | 5,165.5 | 4.20× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,524.0 | 601.5 | 4.20× faster |
| amin | 1,024 elements | 1,473.8 | 351.2 | 4.20× faster |
| identity | 32 × 32 | 1,873.5 | 445.7 | 4.20× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 5,174.0 | 1,227.0 | 4.22× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 920.7 | 218.0 | 4.22× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 931.4 | 220.2 | 4.23× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,486.0 | 587.0 | 4.24× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,504.0 | 355.0 | 4.24× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 894.6 | 211.0 | 4.24× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,527.0 | 596.0 | 4.24× faster |
| vecdot | 3 elements | 695.0 | 163.9 | 4.24× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 20,023.0 | 4,720.5 | 4.24× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 5,468.9 | 1,287.4 | 4.25× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,743.0 | 645.5 | 4.25× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,298.0 | 1,245.5 | 4.25× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 22,079.5 | 5,187.0 | 4.26× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,650.0 | 622.5 | 4.26× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,541.5 | 597.0 | 4.26× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,279.5 | 534.0 | 4.27× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 5,422.5 | 1,270.0 | 4.27× faster |
| fabs | 1,024 elements | 1,767.0 | 413.6 | 4.27× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,745.5 | 408.5 | 4.27× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 928.5 | 216.9 | 4.28× faster |
| Output reuse: cumsum | 512 × 3, float64 | 8,416.9 | 1,965.1 | 4.28× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,373.5 | 554.0 | 4.28× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,261.0 | 1,227.0 | 4.29× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 1,212.3 | 282.5 | 4.29× faster |
| Arguments: full like shape | 8 × 3, float64 | 1,243.4 | 289.5 | 4.29× faster |
| Output reuse: mean | 512 × 3, float64 | 11,310.0 | 2,632.9 | 4.30× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 5,317.5 | 1,237.5 | 4.30× faster |
| Output reuse: cumprod | 512 × 3, float64 | 8,606.1 | 2,000.1 | 4.30× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,439.0 | 334.0 | 4.31× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,392.0 | 555.0 | 4.31× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,693.0 | 624.5 | 4.31× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 5,179.5 | 1,200.5 | 4.31× faster |
| broadcast to | 3 elements | 2,096.9 | 485.6 | 4.32× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,469.0 | 571.5 | 4.32× faster |
| clip | 1,024 elements | 2,423.7 | 560.3 | 4.33× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 6,761.0 | 1,562.0 | 4.33× faster |
| broadcast to | 1,024 elements | 2,101.6 | 485.5 | 4.33× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,500.0 | 577.5 | 4.33× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,284.0 | 296.5 | 4.33× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,632.0 | 607.0 | 4.34× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,689.5 | 620.0 | 4.34× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,424.0 | 328.0 | 4.34× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 892.5 | 205.5 | 4.34× faster |
| full | 3 elements | 726.6 | 167.2 | 4.35× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 925.3 | 212.9 | 4.35× faster |
| positive | 1,024 elements | 832.6 | 191.5 | 4.35× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,194.5 | 274.5 | 4.35× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 5,342.0 | 1,227.5 | 4.35× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,415.5 | 555.0 | 4.35× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,899.7 | 436.2 | 4.36× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 884.5 | 203.0 | 4.36× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 4,267.0 | 979.0 | 4.36× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 5,373.0 | 1,232.5 | 4.36× faster |
| repeat | 3 elements | 852.1 | 195.3 | 4.36× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,643.5 | 605.5 | 4.37× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 9,545.0 | 2,184.1 | 4.37× faster |
| Arguments: ones like shape | 8 × 3, float64 | 1,224.9 | 280.2 | 4.37× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,502.5 | 571.5 | 4.38× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 2,533.5 | 578.5 | 4.38× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 861.5 | 196.5 | 4.38× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 9,615.0 | 2,188.1 | 4.39× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,517.0 | 344.5 | 4.40× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,210.5 | 1,182.0 | 4.41× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 5,354.0 | 1,214.5 | 4.41× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 21,121.0 | 4,790.0 | 4.41× faster |
| Array method: any | 1,024 elements | 1,436.1 | 325.6 | 4.41× faster |
| Output reuse: std | 512 × 3, float64 | 29,501.7 | 6,684.6 | 4.41× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 5,541.0 | 1,254.5 | 4.42× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,389.0 | 540.5 | 4.42× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,317.5 | 524.0 | 4.42× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,526.0 | 570.5 | 4.43× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,717.0 | 613.5 | 4.43× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,909.2 | 430.7 | 4.43× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 21,152.5 | 4,769.5 | 4.43× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,520.0 | 568.0 | 4.44× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 21,266.5 | 4,786.0 | 4.44× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,160.5 | 261.0 | 4.45× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 908.0 | 204.0 | 4.45× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,207.0 | 271.0 | 4.45× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 5,328.0 | 1,196.0 | 4.45× faster |
| Output reuse: take | 512 × 3, float64 | 3,701.4 | 829.0 | 4.46× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,404.5 | 314.5 | 4.47× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 3,107.4 | 695.7 | 4.47× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,654.0 | 1,041.5 | 4.47× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,355.0 | 527.0 | 4.47× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 21,342.5 | 4,766.5 | 4.48× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,602.0 | 581.0 | 4.48× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 5,115.0 | 1,142.0 | 4.48× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,694.0 | 601.0 | 4.48× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 21,723.0 | 4,845.5 | 4.48× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,727.5 | 1,054.0 | 4.49× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,563.5 | 571.5 | 4.49× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 21,767.5 | 4,852.5 | 4.49× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,114.0 | 917.0 | 4.49× faster |
| integer power | 1,024 elements, int64 | 2,369.1 | 527.8 | 4.49× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,721.0 | 1,051.0 | 4.49× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,262.0 | 503.0 | 4.50× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,464.5 | 325.5 | 4.50× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 1,184.5 | 263.0 | 4.50× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 5,125.5 | 1,138.0 | 4.50× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,473.0 | 327.0 | 4.50× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 5,474.0 | 1,215.0 | 4.51× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 4,403.5 | 977.0 | 4.51× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,616.5 | 579.5 | 4.52× faster |
| Array protocol: repr | 1,024 int64 elements | 29,748.5 | 6,577.7 | 4.52× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,287.5 | 284.5 | 4.53× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,002.5 | 884.0 | 4.53× faster |
| interp | 1,024 elements | 7,350.4 | 1,621.9 | 4.53× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,455.0 | 320.5 | 4.54× faster |
| Output reuse: right shift | 8 × 3, int64 | 793.1 | 174.7 | 4.54× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,547.0 | 340.5 | 4.54× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,629.5 | 578.5 | 4.55× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,595.0 | 570.5 | 4.55× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 5,106.0 | 1,121.5 | 4.55× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,177.0 | 258.5 | 4.55× faster |
| integer pow | 1,024 elements, int64 | 2,388.4 | 524.3 | 4.56× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 5,321.5 | 1,168.0 | 4.56× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 2,358.5 | 517.5 | 4.56× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,575.0 | 564.0 | 4.57× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,160.0 | 254.0 | 4.57× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,540.0 | 554.5 | 4.58× faster |
| Output reuse: argmin | 512 × 3, float64 | 4,014.7 | 875.6 | 4.59× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,169.5 | 255.0 | 4.59× faster |
| integer operator.power | 1,024 elements, int64 | 2,414.0 | 525.4 | 4.59× faster |
| Arguments: std correction | 512 × 3, float64 | 29,385.2 | 6,395.0 | 4.60× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 1,207.0 | 262.5 | 4.60× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,291.0 | 498.0 | 4.60× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,362.0 | 513.0 | 4.60× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 2,531.5 | 549.5 | 4.61× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 5,063.5 | 1,099.0 | 4.61× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,762.5 | 599.5 | 4.61× faster |
| array | 1,024 elements | 30,276.4 | 6,563.6 | 4.61× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,496.0 | 540.5 | 4.62× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,554.0 | 553.0 | 4.62× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 27,043.5 | 5,850.5 | 4.62× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 3,489.5 | 754.4 | 4.63× faster |
| Arguments: std dtype | 512 × 3, float64 | 29,635.8 | 6,405.9 | 4.63× faster |
| count nonzero | 1,024 elements | 782.7 | 169.1 | 4.63× faster |
| Output reuse: remainder | 512 × 3, float64 | 12,181.5 | 2,630.2 | 4.63× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 6,426.5 | 1,387.0 | 4.63× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,501.5 | 323.5 | 4.64× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 930.0 | 200.0 | 4.65× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 322.5 | 4.65× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,665.5 | 573.0 | 4.65× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,680.0 | 576.0 | 4.65× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,514.0 | 540.0 | 4.66× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 5,670.5 | 1,218.0 | 4.66× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,502.5 | 322.5 | 4.66× faster |
| Arguments: std ddof | 512 × 3, float64 | 29,975.3 | 6,431.0 | 4.66× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,473.5 | 530.5 | 4.66× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,625.5 | 563.0 | 4.66× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,641.0 | 566.0 | 4.67× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 2,987.9 | 639.9 | 4.67× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,182.0 | 253.0 | 4.67× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 6,018.0 | 1,287.0 | 4.68× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,624.5 | 561.0 | 4.68× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 4,231.5 | 904.0 | 4.68× faster |
| Arguments: diff order axis | 8 × 3, float64 | 3,950.9 | 843.6 | 4.68× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 2,991.0 | 638.0 | 4.69× faster |
| Output reuse: var | 512 × 3, float64 | 28,414.6 | 6,057.9 | 4.69× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,918.0 | 1,261.5 | 4.69× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,494.5 | 531.5 | 4.69× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 2,379.0 | 506.5 | 4.70× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,162.5 | 247.5 | 4.70× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 27,554.0 | 5,865.0 | 4.70× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,497.0 | 530.0 | 4.71× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 5,821.5 | 1,234.0 | 4.72× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 5,824.5 | 1,234.5 | 4.72× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 3,642.1 | 771.8 | 4.72× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,582.5 | 547.0 | 4.72× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,178.0 | 249.0 | 4.73× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 4,341.0 | 917.5 | 4.73× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,691.0 | 567.0 | 4.75× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,531.0 | 533.0 | 4.75× faster |
| matmul | 3 elements | 779.4 | 164.0 | 4.75× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,160.5 | 244.0 | 4.76× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 26,109.5 | 5,489.5 | 4.76× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 13,168.3 | 2,763.9 | 4.76× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 1,168.5 | 245.0 | 4.77× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 1,004.0 | 210.5 | 4.77× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 26,237.5 | 5,500.0 | 4.77× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,672.0 | 559.0 | 4.78× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,788.5 | 1,210.5 | 4.78× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 5,223.5 | 1,090.0 | 4.79× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 1,202.0 | 250.5 | 4.80× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 801.5 | 167.0 | 4.80× faster |
| outer | 3 elements | 1,656.9 | 344.7 | 4.81× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 5,251.0 | 1,092.0 | 4.81× faster |
| Arguments: var ddof | 512 × 3, float64 | 28,838.0 | 5,995.3 | 4.81× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,603.5 | 540.5 | 4.82× faster |
| 2D vector addition | existing row, tuple as right operand | 736.5 | 152.6 | 4.83× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,579.5 | 534.0 | 4.83× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 1,159.5 | 240.0 | 4.83× faster |
| in-place bitwise or | 1,024 elements | 1,238.0 | 256.0 | 4.84× faster |
| interp.unordered | 1,024 elements | 61,391.5 | 12,680.0 | 4.84× faster |
| where | 3 elements | 832.0 | 171.5 | 4.85× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 40,824.5 | 8,412.5 | 4.85× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,538.0 | 522.0 | 4.86× faster |
| Arguments: var correction | 512 × 3, float64 | 28,533.8 | 5,860.4 | 4.87× faster |
| repeat | 1,024 elements | 2,857.5 | 585.2 | 4.88× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 41,249.5 | 8,444.5 | 4.88× faster |
| in-place bitwise xor | 1,024 elements | 1,237.0 | 253.0 | 4.89× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,445.0 | 500.0 | 4.89× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 802.2 | 163.9 | 4.89× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,231.5 | 864.5 | 4.89× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,321.5 | 269.0 | 4.91× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,615.5 | 531.5 | 4.92× faster |
| flatnonzero | 1,024 elements | 3,373.7 | 685.4 | 4.92× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 3,560.5 | 723.3 | 4.92× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,473.0 | 501.5 | 4.93× faster |
| Arguments: var dtype | 512 × 3, float64 | 28,673.5 | 5,814.1 | 4.93× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,317.0 | 267.0 | 4.93× faster |
| Output reuse: stack | 512 × 3, float64 | 7,102.7 | 1,438.0 | 4.94× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,494.5 | 505.0 | 4.94× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 2,553.0 | 516.5 | 4.94× faster |
| nonzero | 1,024 elements | 2,908.9 | 588.3 | 4.94× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,717.5 | 549.5 | 4.95× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,788.5 | 968.0 | 4.95× faster |
| Output reuse: left shift | 8 × 3, int64 | 811.1 | 163.7 | 4.95× faster |
| prod | 1,024 elements | 2,431.4 | 490.0 | 4.96× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,541.0 | 512.0 | 4.96× faster |
| in-place bitwise and | 1,024 elements | 1,279.5 | 257.5 | 4.97× faster |
| 3D vector addition | existing row, tuple as right operand | 768.9 | 154.7 | 4.97× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,650.0 | 532.0 | 4.98× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 5,165.0 | 1,036.0 | 4.99× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,760.0 | 552.5 | 5.00× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 814.9 | 163.0 | 5.00× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 717.4 | 143.4 | 5.00× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 6,469.5 | 1,292.5 | 5.01× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,595.5 | 518.5 | 5.01× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 5,138.5 | 1,026.0 | 5.01× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,544.5 | 508.0 | 5.01× faster |
| 2D vector addition | existing row, tuple as left operand | 740.5 | 147.8 | 5.01× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,013.0 | 1,000.5 | 5.01× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,647.0 | 527.5 | 5.02× faster |
| Output reuse: sinh | 512 × 3, float64 | 21,087.7 | 4,202.1 | 5.02× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 3,552.4 | 707.0 | 5.02× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,747.0 | 944.0 | 5.03× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 18,336.5 | 3,642.2 | 5.03× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,481.5 | 293.5 | 5.05× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,128.0 | 817.5 | 5.05× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 1,017.0 | 201.1 | 5.06× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,830.8 | 559.3 | 5.06× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 735.0 | 145.2 | 5.06× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,459.0 | 485.5 | 5.06× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,597.0 | 512.5 | 5.07× faster |
| meshgrid | two 3-element vectors | 10,159.9 | 2,001.9 | 5.08× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,046.5 | 1,189.0 | 5.09× faster |
| Arguments: array split axis | 8 × 3, float64 | 5,280.2 | 1,038.3 | 5.09× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 746.3 | 146.5 | 5.09× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,705.5 | 531.0 | 5.10× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,605.5 | 511.0 | 5.10× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,571.0 | 504.0 | 5.10× faster |
| 2D vector subtraction | existing row, tuple as left operand | 741.0 | 145.2 | 5.10× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,444.0 | 478.0 | 5.11× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 764.9 | 149.2 | 5.13× faster |
| 3D vector addition | existing row, tuple as left operand | 771.0 | 150.3 | 5.13× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,547.0 | 496.5 | 5.13× faster |
| split | 1,024 elements | 6,315.1 | 1,230.5 | 5.13× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,598.0 | 505.0 | 5.14× faster |
| Arguments: array split axis | 512 × 3, float64 | 5,287.2 | 1,027.0 | 5.15× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 2,322.5 | 450.5 | 5.16× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 752.4 | 145.9 | 5.16× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 762.4 | 147.6 | 5.17× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,195.5 | 1,198.0 | 5.17× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,441.0 | 472.0 | 5.17× faster |
| Output reuse: fabs | 512 × 3, float64 | 2,421.5 | 467.4 | 5.18× faster |
| array split | 1,024 elements | 5,847.5 | 1,126.7 | 5.19× faster |
| 2D vector subtraction | existing row, tuple as right operand | 735.6 | 141.7 | 5.19× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,590.5 | 499.0 | 5.19× faster |
| Output reuse: logical xor | 512 × 3, float64 | 2,180.1 | 419.3 | 5.20× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 4,854.0 | 932.5 | 5.21× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 724.3 | 139.0 | 5.21× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 4,832.0 | 927.0 | 5.21× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,499.5 | 477.0 | 5.24× faster |
| Array method: mean | 1,024 elements | 2,280.7 | 435.0 | 5.24× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,110.5 | 974.0 | 5.25× faster |
| Arguments: index memoryview | 512 × 3, float64 | 7,439.8 | 1,412.0 | 5.27× faster |
| linspace | 1,024 elements | 5,274.5 | 999.8 | 5.28× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,627.5 | 498.0 | 5.28× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 4,422.5 | 838.0 | 5.28× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,619.0 | 495.5 | 5.29× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 4,342.5 | 821.0 | 5.29× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,523.0 | 477.0 | 5.29× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 745.4 | 140.9 | 5.29× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,946.5 | 1,122.0 | 5.30× faster |
| split | 3 elements | 5,547.2 | 1,046.4 | 5.30× faster |
| arctan2 | 1,024 elements | 16,656.5 | 3,137.8 | 5.31× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 4,827.5 | 908.0 | 5.32× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 6,897.0 | 1,297.0 | 5.32× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,076.5 | 1,141.5 | 5.32× faster |
| 3D vector subtraction | existing row, tuple as left operand | 783.4 | 147.1 | 5.33× faster |
| 3D vector subtraction | existing row, tuple as right operand | 767.6 | 143.7 | 5.34× faster |
| searchsorted | 3 elements | 883.6 | 165.4 | 5.34× faster |
| integer operator.matmul | 3 elements, int64 | 768.9 | 143.9 | 5.34× faster |
| Array method: all | 3 elements | 1,000.8 | 186.8 | 5.36× faster |
| Arguments: prod dtype | 8 × 3, float64 | 2,285.7 | 426.2 | 5.36× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,601.5 | 484.5 | 5.37× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,400.0 | 446.5 | 5.38× faster |
| Output reuse: hypot | 512 × 3, float64 | 12,716.2 | 2,363.0 | 5.38× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,477.0 | 460.0 | 5.38× faster |
| array split | 3 elements | 5,106.1 | 946.6 | 5.39× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 5,390.9 | 996.5 | 5.41× faster |
| Output reuse: vecdot | 512 × 3, float64 | 4,761.1 | 879.2 | 5.42× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 2,511.5 | 463.5 | 5.42× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,417.0 | 446.0 | 5.42× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,684.0 | 495.0 | 5.42× faster |
| Arguments: sort descending | 512 × 3, float64 | 11,510.8 | 2,120.7 | 5.43× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 4,571.0 | 842.0 | 5.43× faster |
| zeros like: dtype=bool | 8 elements | 1,114.8 | 204.7 | 5.45× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,535.0 | 465.0 | 5.45× faster |
| around | 3 elements | 960.1 | 176.1 | 5.45× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,509.0 | 460.0 | 5.45× faster |
| sinh | 1,024 elements | 13,899.7 | 2,548.2 | 5.45× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,376.5 | 435.0 | 5.46× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,456.0 | 449.5 | 5.46× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,485.0 | 454.5 | 5.47× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,590.0 | 471.5 | 5.49× faster |
| sum function: out | 8 × 4 × 3, float64 | 2,736.0 | 497.5 | 5.50× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,629.5 | 477.5 | 5.51× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,691.0 | 487.0 | 5.53× faster |
| argsort | 3 elements, non-monotonic | 1,130.3 | 204.4 | 5.53× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,544.5 | 459.5 | 5.54× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,467.0 | 444.0 | 5.56× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 6,823.5 | 1,222.5 | 5.58× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,465.0 | 441.0 | 5.59× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 4,091.2 | 731.4 | 5.59× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 8,788.0 | 1,563.5 | 5.62× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 4,746.5 | 842.0 | 5.64× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,414.5 | 428.0 | 5.64× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 1,392.1 | 246.1 | 5.66× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,372.0 | 948.0 | 5.67× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,474.0 | 436.5 | 5.67× faster |
| Arguments: prod dtype | 512 × 3, float64 | 9,514.7 | 1,675.8 | 5.68× faster |
| operator.matmul | 3 elements | 749.1 | 131.7 | 5.69× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,709.5 | 475.0 | 5.70× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,466.0 | 432.0 | 5.71× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 6,794.0 | 1,189.0 | 5.71× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 8,101.5 | 1,415.5 | 5.72× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 4,953.5 | 865.0 | 5.73× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,449.5 | 426.5 | 5.74× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,608.5 | 454.0 | 5.75× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 4,726.0 | 816.5 | 5.79× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 8,100.0 | 1,393.5 | 5.81× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,397.5 | 411.0 | 5.83× faster |
| argmax | 3 elements | 912.4 | 155.9 | 5.85× faster |
| interp.periodic | 3 elements | 8,876.3 | 1,510.4 | 5.88× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,324.5 | 904.5 | 5.89× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 3,270.5 | 554.9 | 5.89× faster |
| zeros like: dtype=bool | 512 elements | 1,188.8 | 201.4 | 5.90× faster |
| zeros like: dtype=int | 8 elements | 1,116.8 | 188.8 | 5.92× faster |
| zeros like: dtype=float | 8 elements | 1,121.3 | 189.4 | 5.92× faster |
| Output reuse: round | 8 × 3, float64 | 960.3 | 161.8 | 5.94× faster |
| Output reuse: argmax | 512 × 3, float64 | 4,934.3 | 828.9 | 5.95× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 8,034.5 | 1,349.5 | 5.95× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 4,321.0 | 725.5 | 5.96× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 4,936.0 | 827.5 | 5.96× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,234.0 | 876.5 | 5.97× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,558.5 | 427.0 | 5.99× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,926.0 | 488.0 | 6.00× faster |
| argmin | 3 elements | 912.7 | 151.6 | 6.02× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 8,378.0 | 1,387.5 | 6.04× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,481.0 | 410.0 | 6.05× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 3,851.5 | 633.5 | 6.08× faster |
| isclose | 1,024 elements | 17,133.7 | 2,813.6 | 6.09× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 8,095.5 | 1,329.0 | 6.09× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 8,121.0 | 1,332.0 | 6.10× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 4,055.5 | 663.5 | 6.11× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 2,318.5 | 378.0 | 6.13× faster |
| inner | 3 elements | 741.4 | 120.7 | 6.14× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 8,479.5 | 1,380.0 | 6.14× faster |
| zeros like: dtype=int | 512 elements | 1,358.6 | 220.8 | 6.15× faster |
| zeros like: dtype=float | 512 elements | 1,359.2 | 220.2 | 6.17× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 2,972.3 | 480.1 | 6.19× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,994.0 | 482.5 | 6.21× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,400.5 | 386.5 | 6.21× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 8,115.0 | 1,306.5 | 6.21× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 6,508.5 | 1,047.0 | 6.22× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,204.0 | 835.5 | 6.23× faster |
| tile | 1,024 elements | 2,815.7 | 447.7 | 6.29× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 2,726.5 | 432.1 | 6.31× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 6,569.5 | 1,040.5 | 6.31× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 6,052.9 | 955.4 | 6.34× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,452.5 | 387.0 | 6.34× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 2,626.0 | 413.5 | 6.35× faster |
| Array method: mean | 3 elements | 1,917.1 | 300.3 | 6.38× faster |
| hstack | 3 elements | 1,230.0 | 192.5 | 6.39× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 2,735.3 | 427.0 | 6.41× faster |
| 2D vector cross product | pre-existing rows | 450.9 | 69.9 | 6.45× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 27,017.7 | 4,188.3 | 6.45× faster |
| remainder | 1,024 elements | 8,097.7 | 1,254.8 | 6.45× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 3,839.5 | 594.5 | 6.46× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 9,943.5 | 1,536.4 | 6.47× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,585.0 | 398.5 | 6.49× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 67,312.6 | 10,306.2 | 6.53× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 67,988.0 | 10,387.0 | 6.55× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 11,324.5 | 1,725.5 | 6.56× faster |
| in-place right shift | 3 elements | 948.5 | 144.0 | 6.59× faster |
| sum | 1,024 elements | 1,590.0 | 240.3 | 6.62× faster |
| in-place mod | 3 elements | 943.5 | 142.0 | 6.64× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 3,868.0 | 581.5 | 6.65× faster |
| in-place bitwise xor | 3 elements | 943.0 | 141.5 | 6.66× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,691.5 | 403.0 | 6.68× faster |
| ones like | 3 elements | 1,084.8 | 162.2 | 6.69× faster |
| in-place bitwise and | 3 elements | 945.0 | 141.0 | 6.70× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 9,175.2 | 1,366.5 | 6.71× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 4,184.1 | 623.1 | 6.71× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,800.2 | 268.0 | 6.72× faster |
| Output reuse: all | 512 × 3, float64 | 8,428.9 | 1,254.5 | 6.72× faster |
| Output reuse: nansum | 512 × 3, float64 | 13,078.8 | 1,945.6 | 6.72× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,299.5 | 342.0 | 6.72× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 5,232.4 | 777.0 | 6.73× faster |
| ptp | 3 elements | 2,040.1 | 302.4 | 6.75× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,454.0 | 363.0 | 6.76× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,297.0 | 339.0 | 6.78× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 7,138.0 | 1,049.0 | 6.80× faster |
| in-place left shift | 3 elements | 972.0 | 142.5 | 6.82× faster |
| in-place bitwise or | 3 elements | 971.0 | 142.0 | 6.84× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 7,114.0 | 1,035.5 | 6.87× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 7,775.5 | 1,130.0 | 6.88× faster |
| ravel multi index | 1,024 elements | 5,825.6 | 846.4 | 6.88× faster |
| Arguments: clip aliases | 8 × 3, float64 | 2,401.8 | 348.7 | 6.89× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,463.5 | 357.0 | 6.90× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,903.9 | 275.7 | 6.91× faster |
| Output reuse: ptp | 512 × 3, float64 | 36,907.9 | 5,337.4 | 6.91× faster |
| mod | 1,024 elements | 8,086.8 | 1,168.6 | 6.92× faster |
| nansum | 1,024 elements, finite/NaN | 6,907.6 | 995.4 | 6.94× faster |
| cumsum | 3 elements | 1,271.6 | 182.5 | 6.97× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 7,773.0 | 1,115.5 | 6.97× faster |
| Output reuse: sum | 8 × 3, float64 | 1,936.0 | 277.8 | 6.97× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,265.5 | 324.5 | 6.98× faster |
| round | 3 elements | 937.2 | 134.0 | 6.99× faster |
| zeros like | 1,024 elements | 1,292.6 | 183.7 | 7.04× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,269.5 | 321.0 | 7.07× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 8,132.0 | 1,147.5 | 7.09× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,425.5 | 341.5 | 7.10× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 17,716.0 | 2,489.0 | 7.12× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,478.0 | 347.5 | 7.13× faster |
| indices | 2 × 2 | 2,214.8 | 309.8 | 7.15× faster |
| unique: return index, return counts, return inverse | 512 elements | 31,825.8 | 4,404.1 | 7.23× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 61,627.0 | 8,514.8 | 7.24× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,543.0 | 349.0 | 7.29× faster |
| Arguments: unique options | 512 elements | 31,892.7 | 4,376.6 | 7.29× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,027.5 | 415.0 | 7.30× faster |
| mean method: out | 8 × 4 × 3, float64 | 4,313.8 | 587.4 | 7.34× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,664.5 | 361.0 | 7.38× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,517.9 | 204.8 | 7.41× faster |
| ones | 3 elements | 816.7 | 110.1 | 7.42× faster |
| random.uniform | 3 elements | 1,627.6 | 219.4 | 7.42× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 62,810.8 | 8,433.6 | 7.45× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,541.5 | 341.0 | 7.45× faster |
| Output reuse: all | 8 × 3, float64 | 1,933.4 | 258.0 | 7.49× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 3,108.5 | 414.5 | 7.50× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 4,505.5 | 598.4 | 7.53× faster |
| Arguments: argsort descending | 512 × 3, float64 | 12,459.4 | 1,650.6 | 7.55× faster |
| Output reuse: nanmax | 512 × 3, float64 | 20,068.1 | 2,656.9 | 7.55× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 4,278.2 | 564.2 | 7.58× faster |
| diagflat | 32 elements | 4,251.2 | 560.6 | 7.58× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,953.0 | 386.0 | 7.65× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,608.0 | 340.5 | 7.66× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,348.0 | 304.5 | 7.71× faster |
| var | 1,024 elements | 10,380.3 | 1,341.1 | 7.74× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,570.0 | 331.0 | 7.76× faster |
| Output reuse: logical and | 512 × 3, float64 | 3,693.2 | 473.7 | 7.80× faster |
| Output reuse: nanmin | 512 × 3, float64 | 20,163.8 | 2,581.9 | 7.81× faster |
| Output reuse: prod | 8 × 3, float64 | 1,893.4 | 240.9 | 7.86× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 21,702.5 | 2,747.0 | 7.90× faster |
| Output reuse: logical xor | 8 × 3, float64 | 1,734.2 | 218.3 | 7.94× faster |
| 3D vector dot product | pre-existing rows | 560.1 | 70.3 | 7.97× faster |
| std | 1,024 elements | 11,012.4 | 1,380.8 | 7.98× faster |
| isneginf | 3 elements | 1,231.2 | 154.2 | 7.98× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,425.0 | 303.0 | 8.00× faster |
| Output reuse: logical and | 8 × 3, float64 | 1,761.0 | 219.7 | 8.02× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 4,701.1 | 584.0 | 8.05× faster |
| dot | 3 elements | 557.6 | 68.7 | 8.12× faster |
| Output reuse: amin | 8 × 3, float64 | 2,236.6 | 275.5 | 8.12× faster |
| Output reuse: take | 8 × 3, float64 | 1,672.5 | 205.1 | 8.15× faster |
| unique: return index | 8 elements | 4,773.9 | 585.1 | 8.16× faster |
| mean | 1,024 elements | 2,543.1 | 311.6 | 8.16× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,986.6 | 243.0 | 8.18× faster |
| 2D vector dot product | pre-existing rows | 563.8 | 68.9 | 8.18× faster |
| clip | 3 elements | 1,862.1 | 225.4 | 8.26× faster |
| Output reuse: any | 8 × 3, float64 | 1,951.0 | 235.0 | 8.30× faster |
| Output reuse: amax | 8 × 3, float64 | 2,209.9 | 265.7 | 8.32× faster |
| operator.divmod | 1,024 elements | 10,132.5 | 1,216.5 | 8.33× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,527.5 | 303.0 | 8.34× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 15,702.5 | 1,882.0 | 8.34× faster |
| Array method: sum | 3 elements | 871.7 | 104.3 | 8.36× faster |
| zeros like | 3 elements | 998.2 | 117.1 | 8.52× faster |
| sort | 1,024 elements, non-monotonic, repeated | 20,189.8 | 2,363.4 | 8.54× faster |
| Output reuse: amin | 512 × 3, float64 | 18,963.6 | 2,208.6 | 8.59× faster |
| integer divmod | 1,024 elements, int64 | 10,168.1 | 1,182.7 | 8.60× faster |
| diagflat | 3 elements | 3,710.8 | 431.6 | 8.60× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,517.9 | 176.2 | 8.61× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 4,872.0 | 562.0 | 8.67× faster |
| unique with inverse indices | 512 elements, int64, reversed | 30,243.0 | 3,482.0 | 8.69× faster |
| mean function: out | 8 × 4 × 3, float64 | 4,740.1 | 545.5 | 8.69× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 15,257.0 | 1,743.0 | 8.75× faster |
| prod | 3 elements | 1,329.3 | 151.0 | 8.80× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 25,670.4 | 2,894.5 | 8.87× faster |
| any | 3 elements | 1,846.4 | 207.8 | 8.89× faster |
| linspace: dtype=int64 | 8 samples | 5,800.7 | 652.6 | 8.89× faster |
| determinant | 3 × 3 | 2,354.4 | 263.3 | 8.94× faster |
| Arguments: index memoryview | 8 × 3, float64 | 1,651.7 | 184.7 | 8.94× faster |
| Output reuse: logical or | 8 × 3, float64 | 1,753.3 | 195.1 | 8.99× faster |
| linalg.det | 3 × 3 | 2,381.5 | 263.6 | 9.03× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 20,365.9 | 2,253.7 | 9.04× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 19,748.7 | 2,178.0 | 9.07× faster |
| Output reuse: amax | 512 × 3, float64 | 18,980.5 | 2,081.1 | 9.12× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 19,624.4 | 2,151.5 | 9.12× faster |
| Output reuse: isneginf | 8 × 3, float64 | 1,342.3 | 146.4 | 9.17× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 4,850.9 | 523.4 | 9.27× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 5,582.1 | 601.7 | 9.28× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 28,258.5 | 3,011.5 | 9.38× faster |
| squared length | 3 elements | 602.8 | 63.8 | 9.45× faster |
| 3D vector squared length | pre-existing rows | 608.9 | 63.9 | 9.53× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,872.7 | 196.3 | 9.54× faster |
| 2D vector squared length | pre-existing rows | 603.0 | 63.2 | 9.54× faster |
| linspace: dtype=float64 | 8 samples | 5,013.8 | 524.9 | 9.55× faster |
| cumprod | 3 elements | 1,320.4 | 138.2 | 9.55× faster |
| amax | 3 elements | 1,263.0 | 131.9 | 9.58× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 28,025.0 | 2,894.5 | 9.68× faster |
| Output reuse: prod | 512 × 3, float64 | 8,701.2 | 892.3 | 9.75× faster |
| linspace: dtype=bool | 8 samples | 5,423.4 | 554.3 | 9.78× faster |
| isposinf | 3 elements | 1,564.7 | 158.7 | 9.86× faster |
| Arguments: sort descending | 8 × 3, float64 | 2,648.0 | 267.1 | 9.91× faster |
| allclose | 1,024 elements | 19,001.7 | 1,863.1 | 10.20× faster |
| linspace: endpoint=False | 8 samples | 4,044.0 | 395.3 | 10.23× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 12,365.5 | 1,173.0 | 10.54× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 12,573.0 | 1,184.5 | 10.61× faster |
| any | 1,024 elements | 2,211.7 | 206.9 | 10.69× faster |
| linspace: retstep=True | 8 samples | 4,538.6 | 424.2 | 10.70× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 2,101.4 | 193.3 | 10.87× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 12,333.0 | 1,125.5 | 10.96× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 6,167.1 | 562.2 | 10.97× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 12,620.0 | 1,139.0 | 11.08× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,959.2 | 176.4 | 11.11× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 2,887.4 | 258.8 | 11.16× faster |
| vector norm: ord=3, axis=0 | 8 elements | 3,929.4 | 349.5 | 11.24× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 3,887.2 | 345.0 | 11.27× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 13,342.5 | 1,182.0 | 11.29× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 15,296.0 | 1,352.5 | 11.31× faster |
| Output reuse: nanmin | 8 × 3, float64 | 3,073.9 | 270.7 | 11.36× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 13,609.5 | 1,185.0 | 11.48× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 15,344.0 | 1,335.5 | 11.49× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,745.3 | 150.8 | 11.57× faster |
| amin | 3 elements | 1,280.7 | 108.6 | 11.79× faster |
| sum | 3 elements | 1,326.4 | 112.3 | 11.81× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 17,701.4 | 1,496.5 | 11.83× faster |
| Output reuse: nanmax | 8 × 3, float64 | 3,219.4 | 269.5 | 11.95× faster |
| nansum | 3 elements, finite/NaN | 3,456.2 | 289.0 | 11.96× faster |
| mean | 3 elements | 2,183.3 | 182.0 | 12.00× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 13,557.5 | 1,118.5 | 12.12× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 13,547.0 | 1,109.5 | 12.21× faster |
| tile | 3 elements | 2,358.9 | 192.2 | 12.27× faster |
| integer remainder | 1,024 elements, int64 | 8,396.4 | 669.1 | 12.55× faster |
| roll | 1,024 elements | 6,435.1 | 507.4 | 12.68× faster |
| integer operator.remainder | 1,024 elements, int64 | 8,405.3 | 660.4 | 12.73× faster |
| integer mod | 1,024 elements, int64 | 8,496.9 | 663.2 | 12.81× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 60,372.3 | 4,700.5 | 12.84× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 60,506.6 | 4,706.5 | 12.86× faster |
| argwhere | 3 elements | 1,866.0 | 145.0 | 12.87× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 62,980.6 | 4,892.8 | 12.87× faster |
| 3D vector length (norm) | pre-existing rows | 1,060.4 | 81.3 | 13.04× faster |
| integer floor divide | 1,024 elements, int64 | 8,352.0 | 636.4 | 13.12× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 61,399.0 | 4,660.5 | 13.17× faster |
| linalg.norm | 3 elements | 1,078.9 | 81.2 | 13.29× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 63,317.0 | 4,741.5 | 13.35× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 64,146.1 | 4,800.6 | 13.36× faster |
| Output reuse: any | 512 × 3, float64 | 7,573.7 | 566.0 | 13.38× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 63,503.8 | 4,734.6 | 13.41× faster |
| all | 3 elements | 1,678.3 | 125.0 | 13.43× faster |
| unique: axis=0, return counts | 512 × 2 | 196,339.7 | 14,605.5 | 13.44× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 15,901.0 | 1,177.4 | 13.51× faster |
| 2D vector length (norm) | pre-existing rows | 1,086.7 | 80.3 | 13.53× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 12,378.6 | 913.5 | 13.55× faster |
| operator.floordiv | 1,024 elements | 8,363.1 | 615.7 | 13.58× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 63,946.5 | 4,701.9 | 13.60× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 63,793.3 | 4,687.2 | 13.61× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 4,907.0 | 357.0 | 13.75× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 11,807.5 | 857.5 | 13.77× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 68,291.8 | 4,946.6 | 13.81× faster |
| Output reuse: mean | 8 × 3, float64 | 3,884.4 | 281.0 | 13.82× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 11,959.0 | 864.5 | 13.83× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 14,993.5 | 1,073.5 | 13.97× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 4,677.0 | 334.0 | 14.00× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 11,739.0 | 833.0 | 14.09× faster |
| random.seed | seed value | 1,373.5 | 97.3 | 14.12× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 272,911.7 | 19,314.8 | 14.13× faster |
| distance | 3 elements | 1,586.1 | 112.0 | 14.16× faster |
| unique: axis=0, return index | 512 × 2 | 205,705.0 | 14,494.0 | 14.19× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 15,346.0 | 1,075.0 | 14.28× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,768.5 | 401.5 | 14.37× faster |
| Output reuse: var | 8 × 3, float64 | 9,738.4 | 677.3 | 14.38× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 11,953.5 | 828.5 | 14.43× faster |
| random.randint | 3 elements | 4,002.6 | 276.9 | 14.46× faster |
| 3D vector distance | pre-existing rows | 1,628.0 | 112.1 | 14.52× faster |
| linspace: array endpoints, axis=1 | 512 samples | 23,177.7 | 1,589.1 | 14.59× faster |
| unravel index | 1,024 elements | 15,348.3 | 1,046.4 | 14.67× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,724.0 | 386.0 | 14.83× faster |
| unique with inverse indices | 512 elements, float64, reversed | 31,600.0 | 2,126.5 | 14.86× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 69,585.7 | 4,682.5 | 14.86× faster |
| 2D vector distance | pre-existing rows | 1,647.6 | 110.4 | 14.92× faster |
| Output reuse: logical or | 512 × 3, float64 | 2,989.9 | 200.1 | 14.94× faster |
| squared distance | 3 elements | 1,076.0 | 72.0 | 14.94× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 29,497.0 | 1,967.5 | 14.99× faster |
| normalize | 3 elements | 1,818.4 | 121.2 | 15.00× faster |
| 3D vector squared distance | pre-existing rows | 1,081.4 | 71.6 | 15.10× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 12,788.5 | 846.5 | 15.11× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 12,907.5 | 853.0 | 15.13× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 228,433.1 | 15,062.3 | 15.17× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 12,724.5 | 836.5 | 15.21× faster |
| 2D vector squared distance | pre-existing rows | 1,077.5 | 70.8 | 15.22× faster |
| roll | 3 elements | 5,608.5 | 368.5 | 15.22× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 28,846.0 | 1,848.0 | 15.61× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 73,502.1 | 4,659.5 | 15.77× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 12,697.0 | 804.5 | 15.78× faster |
| vector norm: ord=0, axis=0 | 8 elements | 2,637.8 | 167.1 | 15.79× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 28,871.0 | 1,825.0 | 15.82× faster |
| 3D vector normalization | pre-existing rows | 1,931.3 | 120.0 | 16.09× faster |
| 2D vector normalization | pre-existing rows | 1,911.7 | 116.7 | 16.38× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 4,015.5 | 243.0 | 16.52× faster |
| Output reuse: std | 8 × 3, float64 | 10,373.0 | 627.2 | 16.54× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 3,821.0 | 231.0 | 16.54× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 3,177.1 | 191.7 | 16.57× faster |
| linspace | 3 elements | 4,206.2 | 251.3 | 16.74× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 4,268.5 | 254.0 | 16.81× faster |
| unique | 1,024 elements | 10,239.0 | 599.5 | 17.08× faster |
| mean method: out | 512 × 4 × 3, float64 | 61,342.8 | 3,546.6 | 17.30× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 61,815.7 | 3,528.3 | 17.52× faster |
| mean function: out | 512 × 4 × 3, float64 | 61,450.6 | 3,488.0 | 17.62× faster |
| nanmax | 3 elements, finite/NaN | 2,390.6 | 134.5 | 17.77× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 61,731.2 | 3,469.1 | 17.79× faster |
| nanmin | 3 elements, finite/NaN | 2,413.0 | 135.1 | 17.86× faster |
| unique: return counts | 8 elements | 9,159.1 | 497.4 | 18.41× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 10,962.0 | 590.5 | 18.56× faster |
| Output reuse: nansum | 8 × 3, float64 | 4,899.3 | 263.4 | 18.60× faster |
| Arguments: unique equal nan | 8 elements | 8,723.8 | 467.3 | 18.67× faster |
| Arguments: var ddof | 8 × 3, float64 | 10,137.8 | 535.1 | 18.95× faster |
| linspace: array endpoints, axis=1 | 8 samples | 14,850.1 | 779.7 | 19.05× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 10,982.0 | 553.5 | 19.84× faster |
| Arguments: var correction | 8 × 3, float64 | 9,803.2 | 493.1 | 19.88× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 24,376.0 | 1,181.0 | 20.64× faster |
| sum function: out | 512 × 4 × 3, float64 | 58,401.9 | 2,825.0 | 20.67× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 11,464.5 | 550.0 | 20.84× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 24,993.0 | 1,184.0 | 21.11× faster |
| unique: return index, return counts, return inverse | 8 elements | 18,013.9 | 820.4 | 21.96× faster |
| Arguments: std ddof | 8 × 3, float64 | 10,561.0 | 474.2 | 22.27× faster |
| in-place mod | 1,024 elements | 9,098.5 | 407.5 | 22.33× faster |
| Array protocol: contains | 3 int64 elements | 1,550.7 | 67.3 | 23.04× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 12,509.0 | 533.5 | 23.45× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 11,405.5 | 486.0 | 23.47× faster |
| Arguments: unique options | 8 elements | 18,395.8 | 781.4 | 23.54× faster |
| Arguments: var dtype | 8 × 3, float64 | 10,101.7 | 428.9 | 23.55× faster |
| Arguments: std correction | 8 × 3, float64 | 10,576.2 | 437.0 | 24.20× faster |
| Arguments: std dtype | 8 × 3, float64 | 10,393.8 | 426.2 | 24.39× faster |
| unique | 3 elements | 7,038.0 | 274.2 | 25.67× faster |
| unique with inverse indices | 8 elements, float64, reversed | 14,073.0 | 542.5 | 25.94× faster |
| isclose | 3 elements | 13,272.0 | 511.6 | 25.94× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 14,061.5 | 521.0 | 26.99× faster |
| sum method: out | 512 × 4 × 3, float64 | 57,490.6 | 1,983.4 | 28.99× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 57,638.6 | 1,968.5 | 29.28× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 59,038.3 | 1,936.7 | 30.48× faster |
| allclose | 3 elements | 15,322.9 | 351.8 | 43.56× faster |
| std | 3 elements | 9,166.5 | 207.5 | 44.18× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 42,171.4 | 885.2 | 47.64× faster |
| unique: axis=0, return index | 8 × 2 | 32,325.3 | 646.7 | 49.99× faster |
| var | 3 elements | 8,626.6 | 160.1 | 53.88× faster |
| unique with inverse indices | 8 elements, int64, reversed | 29,313.5 | 539.5 | 54.33× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 51,052.8 | 884.7 | 57.71× faster |
| unique: axis=0, return counts | 8 × 2 | 38,644.6 | 661.1 | 58.45× faster |
| 3D vector cross product | pre-existing rows | 14,809.3 | 126.5 | 117.07× faster |
| cross | 3 elements | 14,835.0 | 125.1 | 118.59× faster |
| Array protocol: repr | 3 int64 elements | 19,794.8 | 103.7 | 190.89× faster |
| coplanar | 4 points | 19,900.8 | 69.9 | 284.70× faster |
| coplanar | 1,024 points | 1,150,136.6 | 1,707.2 | 673.70× faster |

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
