# nvarray full benchmark (x86_64, linux)

**2026-12-16 08:13 MST** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1992/1997**
Median nvarray vs NumPy: **3.19× faster** · Average nvarray vs NumPy: **5.23× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| ascontiguousarray **NumPy wins** | 1,024 elements | 83.3 | 88.4 | 1.06× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 83.4 | 87.1 | 1.04× slower |
| asarray **NumPy wins** | 1,024 elements | 83.0 | 86.6 | 1.04× slower |
| asarray **NumPy wins** | 3 elements | 83.2 | 86.3 | 1.04× slower |
| Array protocol: len **NumPy wins** | 1,024 int64 elements | 46.9 | 47.0 | 1.00× slower |
| Array protocol: len | 3 int64 elements | 47.2 | 47.0 | 1.00× faster |
| divmod | 1,024 elements | 10,334.4 | 10,053.6 | 1.03× faster |
| Output reuse: hypot | 512 × 3, float64 | 12,589.9 | 12,204.8 | 1.03× faster |
| Output reuse: power | 512 × 3, float64 | 25,124.9 | 24,014.9 | 1.05× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 63,787.8 | 60,780.6 | 1.05× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 22,694.6 | 21,395.5 | 1.06× faster |
| Array method: tobytes | 1,024 elements | 212.8 | 199.3 | 1.07× faster |
| Arguments: asarray copy | 8 × 3, float64 | 135.4 | 125.0 | 1.08× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 71,083.7 | 65,480.4 | 1.09× faster |
| Array method: tolist | 3 elements | 125.6 | 114.6 | 1.10× faster |
| Array method: tolist | 1,024 elements | 13,714.2 | 12,457.2 | 1.10× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 2,748.6 | 2,496.6 | 1.10× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 139.4 | 126.1 | 1.11× faster |
| Arguments: array copy | 8 × 3, float64 | 138.0 | 122.5 | 1.13× faster |
| Array method: transpose | 1,024 elements | 239.5 | 211.6 | 1.13× faster |
| Array method: transpose | 3 elements | 238.4 | 210.5 | 1.13× faster |
| Arguments: asarray copy | 512 × 3, float64 | 135.1 | 119.0 | 1.14× faster |
| Arguments: array copy | 512 × 3, float64 | 139.0 | 121.6 | 1.14× faster |
| Array protocol: reversed | 3 int64 elements | 283.7 | 246.4 | 1.15× faster |
| Array method: reshape | 1,024 elements | 206.4 | 179.0 | 1.15× faster |
| Array method: tolist.rows | 3 × 3 float64 | 175.2 | 149.4 | 1.17× faster |
| Array method: tobytes | 3 elements | 106.9 | 88.5 | 1.21× faster |
| Output reuse: sqrt | 512 × 3, float64 | 1,629.5 | 1,347.5 | 1.21× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 65,079.2 | 51,719.3 | 1.26× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 58,148.6 | 45,527.5 | 1.28× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 3,187.1 | 2,493.5 | 1.28× faster |
| trunc | 3 elements | 408.4 | 317.8 | 1.29× faster |
| Arguments: bincount weights | 512 elements | 1,033.3 | 803.4 | 1.29× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 939.5 | 726.0 | 1.29× faster |
| vector norm: ord=3, axis=0 | 512 elements | 12,651.7 | 9,771.9 | 1.29× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 12,672.3 | 9,537.6 | 1.33× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 969.0 | 721.5 | 1.34× faster |
| Arguments: astype copy | 512 × 3, float64 | 157.4 | 116.8 | 1.35× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 973.0 | 717.0 | 1.36× faster |
| Arguments: astype copy | 8 × 3, float64 | 157.4 | 115.5 | 1.36× faster |
| Output reuse: divide | 512 × 3, float64 | 1,468.8 | 1,064.4 | 1.38× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 1,097.0 | 793.0 | 1.38× faster |
| square | 3 elements | 398.6 | 287.6 | 1.39× faster |
| sqrt | 1,024 elements | 1,201.5 | 865.7 | 1.39× faster |
| Array method: ravel | 3 elements | 137.6 | 98.7 | 1.39× faster |
| Array method: ravel | 1,024 elements | 137.6 | 98.5 | 1.40× faster |
| Array method: all | 1,024 elements | 1,297.8 | 928.5 | 1.40× faster |
| isfinite | 1,024 elements | 619.1 | 442.8 | 1.40× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,600.0 | 1,142.0 | 1.40× faster |
| hypot | 1,024 elements | 9,171.0 | 6,521.4 | 1.41× faster |
| integer negative | 1,024 elements, int64 | 546.4 | 386.5 | 1.41× faster |
| Output reuse: floor | 512 × 3, float64 | 804.3 | 566.8 | 1.42× faster |
| Output reuse: ceil | 512 × 3, float64 | 805.7 | 563.9 | 1.43× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,268.5 | 867.5 | 1.46× faster |
| float64 | scalar 1,024 | 134.0 | 91.1 | 1.47× faster |
| Output reuse: sinh | 8 × 3, float64 | 738.1 | 500.6 | 1.47× faster |
| Output reuse: square | 8 × 3, float64 | 423.5 | 287.1 | 1.48× faster |
| float64 | scalar 3 | 134.2 | 90.1 | 1.49× faster |
| floor | 1,024 elements | 634.5 | 425.9 | 1.49× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 1,825.0 | 1,225.0 | 1.49× faster |
| iterable | 3 elements | 124.5 | 83.5 | 1.49× faster |
| Array method: reshape | 3 elements | 236.8 | 158.8 | 1.49× faster |
| Output reuse: cos | 8 × 3, float64 | 550.7 | 368.7 | 1.49× faster |
| Output reuse: divmod | 8 × 3, float64 | 1,374.9 | 919.3 | 1.50× faster |
| integer true divide | 1,024 elements, int64 | 2,347.7 | 1,568.1 | 1.50× faster |
| integer divide | 1,024 elements, int64 | 2,347.4 | 1,566.5 | 1.50× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,424.5 | 949.0 | 1.50× faster |
| Arguments: stack axis | 512 × 3, float64 | 5,228.7 | 3,478.6 | 1.50× faster |
| iterable | 1,024 elements | 124.8 | 82.9 | 1.51× faster |
| integer subtract | 1,024 elements, int64 | 684.5 | 454.5 | 1.51× faster |
| Output reuse: trunc | 8 × 3, float64 | 430.6 | 285.0 | 1.51× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 816.7 | 539.1 | 1.51× faster |
| ceil | 1,024 elements | 633.3 | 417.5 | 1.52× faster |
| Output reuse: abs | 512 × 3, float64 | 805.3 | 529.9 | 1.52× faster |
| sqrt out | 512 elements | 822.0 | 540.7 | 1.52× faster |
| normalize | 1,024 elements | 2,606.0 | 1,711.7 | 1.52× faster |
| zeros | 3 elements | 169.2 | 110.6 | 1.53× faster |
| Output reuse: arccos | 8 × 3, float64 | 561.7 | 364.0 | 1.54× faster |
| true divide | 1,024 elements | 985.5 | 625.5 | 1.58× faster |
| Output reuse: power | 8 × 3, float64 | 1,075.2 | 682.3 | 1.58× faster |
| divide | 1,024 elements | 991.5 | 625.7 | 1.58× faster |
| Output reuse: floor divide | 8 × 3, float64 | 881.8 | 556.0 | 1.59× faster |
| Output reuse: add | 512 × 3, float64 | 1,076.0 | 677.6 | 1.59× faster |
| nvarray | 3 elements | 168.9 | 106.3 | 1.59× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 1,226.7 | 770.6 | 1.59× faster |
| Output reuse: right shift | 512 × 3, int64 | 1,203.6 | 753.0 | 1.60× faster |
| Output reuse: isinf | 512 × 3, float64 | 694.8 | 432.8 | 1.61× faster |
| Arguments: astype dtype | 512 × 3, float64 | 1,050.0 | 653.0 | 1.61× faster |
| Array protocol: unpickle | 1,024 int64 elements | 3,310.0 | 2,053.9 | 1.61× faster |
| Arguments: empty like shape | 8 × 3, float64 | 388.7 | 241.1 | 1.61× faster |
| abs | 1,024 elements | 612.9 | 379.9 | 1.61× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 884.5 | 547.5 | 1.62× faster |
| Output reuse: degrees | 8 × 3, float64 | 514.9 | 318.3 | 1.62× faster |
| empty | 3 elements | 166.8 | 102.9 | 1.62× faster |
| Output reuse: clip | 512 × 3, float64 | 2,425.8 | 1,493.5 | 1.62× faster |
| Output reuse: sin | 8 × 3, float64 | 577.3 | 354.5 | 1.63× faster |
| integer operator.true divide | 1,024 elements, int64 | 2,520.6 | 1,542.5 | 1.63× faster |
| Array method: min | 1,024 elements | 727.7 | 445.0 | 1.64× faster |
| indices | 32 × 32 | 3,350.5 | 2,033.2 | 1.65× faster |
| Output reuse: tan | 8 × 3, float64 | 591.0 | 357.8 | 1.65× faster |
| log | 1,024 elements | 6,061.6 | 3,666.0 | 1.65× faster |
| absolute | 1,024 elements | 629.6 | 379.9 | 1.66× faster |
| Output reuse: isfinite | 512 × 3, float64 | 726.9 | 435.4 | 1.67× faster |
| zeros | 1,024 elements | 321.1 | 192.3 | 1.67× faster |
| Output reuse: log | 512 × 3, float64 | 8,869.2 | 5,300.7 | 1.67× faster |
| greater | 1,024 elements | 578.4 | 344.6 | 1.68× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 883.5 | 526.0 | 1.68× faster |
| Arguments: stack dtype | 512 × 3, float64 | 3,677.0 | 2,185.0 | 1.68× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,796.0 | 2,848.5 | 1.68× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 17,196.5 | 10,179.0 | 1.69× faster |
| trunc | 1,024 elements | 667.7 | 395.0 | 1.69× faster |
| subtract | 1,024 elements | 893.0 | 528.1 | 1.69× faster |
| Output reuse: trunc | 512 × 3, float64 | 796.6 | 471.0 | 1.69× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,217.0 | 719.5 | 1.69× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,812.0 | 2,836.0 | 1.70× faster |
| ndim | 3 elements | 180.2 | 106.2 | 1.70× faster |
| ndim | 1,024 elements | 180.8 | 106.5 | 1.70× faster |
| equal | 1,024 elements | 541.8 | 319.1 | 1.70× faster |
| Arguments: round decimals | 8 × 3, float64 | 2,197.7 | 1,289.1 | 1.70× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 5,074.5 | 2,973.0 | 1.71× faster |
| less | 1,024 elements | 590.3 | 345.4 | 1.71× faster |
| integer operator.negative | 1,024 elements, int64 | 650.6 | 379.6 | 1.71× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 949.5 | 553.0 | 1.72× faster |
| Output reuse: negative | 512 × 3, float64 | 712.0 | 414.1 | 1.72× faster |
| greater equal | 1,024 elements | 594.8 | 345.6 | 1.72× faster |
| integer add | 1,024 elements, int64 | 691.0 | 398.4 | 1.73× faster |
| random.rand | 1,024 elements | 6,187.4 | 3,564.1 | 1.74× faster |
| Output reuse: remainder | 8 × 3, float64 | 855.7 | 491.9 | 1.74× faster |
| Array method: astype | 1,024 elements | 813.5 | 467.4 | 1.74× faster |
| Output reuse: log | 8 × 3, float64 | 545.0 | 313.1 | 1.74× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 4,586.5 | 2,631.0 | 1.74× faster |
| concatenate | 1,024 elements | 1,040.9 | 595.5 | 1.75× faster |
| Output reuse: exp | 8 × 3, float64 | 528.9 | 301.5 | 1.75× faster |
| Array protocol: unpickle | 3 int64 elements | 2,805.1 | 1,595.9 | 1.76× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,653.0 | 2,645.5 | 1.76× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,660.5 | 942.0 | 1.76× faster |
| empty like | 3 elements | 279.6 | 158.0 | 1.77× faster |
| not equal | 1,024 elements | 565.6 | 319.5 | 1.77× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 5,207.0 | 2,938.5 | 1.77× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 8,759.0 | 4,934.5 | 1.78× faster |
| Output reuse: exp | 512 × 3, float64 | 8,675.6 | 4,883.8 | 1.78× faster |
| exp | 1,024 elements | 6,044.7 | 3,401.6 | 1.78× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 5,026.0 | 2,826.5 | 1.78× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 1,648.0 | 925.0 | 1.78× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 4,972.0 | 2,782.0 | 1.79× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,650.0 | 2,601.0 | 1.79× faster |
| less equal | 1,024 elements | 568.2 | 317.7 | 1.79× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 3,982.5 | 2,226.0 | 1.79× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 16,982.0 | 9,478.0 | 1.79× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,501.0 | 837.5 | 1.79× faster |
| add | 3 elements | 409.8 | 228.6 | 1.79× faster |
| in-place floor divide | 1,024 elements | 2,088.5 | 1,165.0 | 1.79× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,399.0 | 1,892.0 | 1.80× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 2,258.5 | 1,256.5 | 1.80× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 8,957.0 | 4,981.5 | 1.80× faster |
| Array method: max | 1,024 elements | 724.6 | 401.9 | 1.80× faster |
| fromiter | 3 elements | 532.6 | 295.2 | 1.80× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 5,354.0 | 2,965.0 | 1.81× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,253.5 | 692.5 | 1.81× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,316.0 | 726.0 | 1.81× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 385.3 | 212.1 | 1.82× faster |
| array | 3 elements | 338.7 | 186.3 | 1.82× faster |
| multiply | 3 elements | 390.5 | 214.6 | 1.82× faster |
| bincount | 3 elements | 355.0 | 194.9 | 1.82× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 1,400.5 | 766.3 | 1.83× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 1,020.0 | 558.0 | 1.83× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,052.0 | 575.0 | 1.83× faster |
| empty | 1,024 elements | 217.0 | 118.6 | 1.83× faster |
| column stack | 1,024 elements | 2,634.9 | 1,438.8 | 1.83× faster |
| subtract | 3 elements | 378.0 | 206.4 | 1.83× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 1,729.5 | 944.0 | 1.83× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 3,820.5 | 2,085.0 | 1.83× faster |
| size | 3 elements | 222.9 | 121.6 | 1.83× faster |
| size | 1,024 elements | 223.1 | 121.7 | 1.83× faster |
| Output reuse: invert | 512 × 3, int64 | 758.2 | 412.6 | 1.84× faster |
| nvarray | 1,024 elements | 307.5 | 167.1 | 1.84× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,529.5 | 829.0 | 1.84× faster |
| Output reuse: signbit | 512 × 3, float64 | 623.2 | 336.3 | 1.85× faster |
| Array method: flatten | 3 elements | 247.4 | 133.5 | 1.85× faster |
| integer operator.subtract | 1,024 elements, int64 | 796.3 | 429.5 | 1.85× faster |
| Arguments: empty like shape | 512 × 3, float64 | 445.8 | 240.2 | 1.86× faster |
| frombuffer.writable | 1,024 elements | 239.8 | 129.1 | 1.86× faster |
| Output reuse: subtract | 512 × 3, float64 | 1,072.9 | 577.3 | 1.86× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 2,239.5 | 1,205.0 | 1.86× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 960.0 | 516.5 | 1.86× faster |
| Array method: copy | 3 elements | 241.9 | 130.1 | 1.86× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,341.5 | 2,872.0 | 1.86× faster |
| Arguments: bincount weights | 8 elements | 522.1 | 280.5 | 1.86× faster |
| isinf | 1,024 elements | 604.7 | 323.8 | 1.87× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,745.5 | 932.0 | 1.87× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 845.5 | 450.5 | 1.88× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,148.0 | 610.0 | 1.88× faster |
| Output reuse: multiply | 512 × 3, float64 | 1,075.4 | 570.7 | 1.88× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,333.5 | 2,828.0 | 1.89× faster |
| 3D vector addition | pre-existing rows | 408.8 | 216.4 | 1.89× faster |
| searchsorted | 1,024 elements | 13,658.1 | 7,221.3 | 1.89× faster |
| Output reuse: rint | 512 × 3, float64 | 800.1 | 422.0 | 1.90× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 17,516.5 | 9,236.0 | 1.90× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,341.5 | 707.0 | 1.90× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,468.5 | 773.0 | 1.90× faster |
| Output reuse: arctan | 8 × 3, float64 | 543.2 | 285.9 | 1.90× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 2,230.9 | 1,171.8 | 1.90× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,357.5 | 713.0 | 1.90× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,497.0 | 781.0 | 1.92× faster |
| arcsinh | 3 elements | 416.3 | 216.9 | 1.92× faster |
| Array protocol: pickle | 1,024 int64 elements | 4,579.8 | 2,385.6 | 1.92× faster |
| Output reuse: concatenate | 8 × 3, float64 | 764.0 | 397.8 | 1.92× faster |
| fabs | 3 elements | 376.6 | 195.8 | 1.92× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,160.0 | 602.5 | 1.93× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 4,279.5 | 2,222.0 | 1.93× faster |
| rint | 1,024 elements | 645.9 | 334.6 | 1.93× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 25,902.6 | 13,411.0 | 1.93× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,548.5 | 801.5 | 1.93× faster |
| Arguments: fromiter count | 8 Python integers | 708.3 | 366.5 | 1.93× faster |
| frombuffer.writable | 3 elements | 247.8 | 128.1 | 1.93× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,551.5 | 799.5 | 1.94× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,942.0 | 1,515.0 | 1.94× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 1,035.5 | 533.0 | 1.94× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 3,321.5 | 1,704.0 | 1.95× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 502.0 | 257.4 | 1.95× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,143.0 | 586.0 | 1.95× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 26,552.9 | 13,595.6 | 1.95× faster |
| Arguments: tobytes order | 512 × 3, float64 | 934.0 | 477.8 | 1.95× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 8,560.5 | 4,377.5 | 1.96× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 2,278.0 | 1,164.5 | 1.96× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,506.0 | 769.5 | 1.96× faster |
| logical xor | 3 elements | 383.0 | 195.5 | 1.96× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,496.0 | 763.5 | 1.96× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 26,403.4 | 13,466.8 | 1.96× faster |
| Output reuse: arcsin | 8 × 3, float64 | 554.3 | 282.4 | 1.96× faster |
| signbit | 1,024 elements | 554.1 | 281.9 | 1.97× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,637.5 | 831.0 | 1.97× faster |
| empty like | 1,024 elements | 311.9 | 158.2 | 1.97× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,494.0 | 757.5 | 1.97× faster |
| 3D vector component-wise multiplication | pre-existing rows | 407.6 | 206.6 | 1.97× faster |
| 2D vector addition | pre-existing rows | 425.2 | 215.5 | 1.97× faster |
| squeeze | 1 × 16 × 64 | 290.2 | 146.9 | 1.98× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 533.9 | 269.9 | 1.98× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 8,888.0 | 4,488.5 | 1.98× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 1,005.5 | 507.0 | 1.98× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 3,994.0 | 2,012.0 | 1.99× faster |
| 2D vector component-wise multiplication | pre-existing rows | 407.4 | 205.0 | 1.99× faster |
| rint | 3 elements | 374.3 | 188.1 | 1.99× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,626.0 | 816.0 | 1.99× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 815.6 | 409.1 | 1.99× faster |
| integer greater | 1,024 elements, int64 | 661.0 | 331.3 | 2.00× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,115.5 | 2,062.5 | 2.00× faster |
| Output reuse: greater equal | 512 × 3, float64 | 842.8 | 422.0 | 2.00× faster |
| sinh | 3 elements | 424.4 | 212.5 | 2.00× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 4,016.5 | 2,009.0 | 2.00× faster |
| negative | 1,024 elements | 599.0 | 299.0 | 2.00× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 3,224.5 | 1,607.5 | 2.01× faster |
| Output reuse: log1p | 8 × 3, float64 | 603.3 | 300.5 | 2.01× faster |
| Output reuse: log2 | 8 × 3, float64 | 577.4 | 287.3 | 2.01× faster |
| integer less equal | 1,024 elements, int64 | 665.6 | 331.1 | 2.01× faster |
| log10 | 3 elements | 396.9 | 197.3 | 2.01× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,419.5 | 705.0 | 2.01× faster |
| sin out | 8 elements | 458.8 | 226.9 | 2.02× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 1,418.9 | 701.6 | 2.02× faster |
| integer greater equal | 1,024 elements, int64 | 676.8 | 333.7 | 2.03× faster |
| Output reuse: expm1 | 8 × 3, float64 | 573.8 | 282.9 | 2.03× faster |
| squared distance | 1,024 elements | 1,451.2 | 715.2 | 2.03× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,572.0 | 773.5 | 2.03× faster |
| log1p | 3 elements | 395.2 | 194.3 | 2.03× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 1,017.4 | 500.2 | 2.03× faster |
| 2D vector subtraction | pre-existing rows | 405.0 | 199.1 | 2.03× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,566.5 | 768.5 | 2.04× faster |
| Output reuse: concatenate | 512 × 3, float64 | 5,518.9 | 2,702.7 | 2.04× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,810.5 | 1,373.5 | 2.05× faster |
| expm1 | 3 elements | 391.7 | 191.2 | 2.05× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,560.5 | 761.5 | 2.05× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,220.0 | 1,569.5 | 2.05× faster |
| interp.periodic | 1,024 elements | 38,064.1 | 18,510.0 | 2.06× faster |
| Arguments: interp period | 512 elements | 16,601.1 | 8,063.2 | 2.06× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 872.0 | 423.5 | 2.06× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,575.5 | 765.0 | 2.06× faster |
| fmax | 1,024 elements | 774.7 | 375.6 | 2.06× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,015.0 | 1,461.5 | 2.06× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,225.5 | 2,046.0 | 2.07× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 442.8 | 213.4 | 2.07× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 2,046.0 | 984.0 | 2.08× faster |
| take | 1,024 elements | 2,237.8 | 1,074.7 | 2.08× faster |
| logical or | 3 elements | 405.6 | 194.7 | 2.08× faster |
| arcsin | 3 elements | 389.2 | 186.6 | 2.09× faster |
| integer mod | 3 elements, int64 | 396.6 | 190.0 | 2.09× faster |
| cumprod | 1,024 elements | 5,294.7 | 2,535.5 | 2.09× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,214.0 | 1,537.0 | 2.09× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 446.4 | 213.3 | 2.09× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 878.0 | 419.5 | 2.09× faster |
| integer add | 3 elements, int64 | 391.7 | 187.1 | 2.09× faster |
| integer less | 1,024 elements, int64 | 691.6 | 330.0 | 2.10× faster |
| log | 3 elements | 387.1 | 184.4 | 2.10× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,422.0 | 675.0 | 2.11× faster |
| arctan | 3 elements | 389.6 | 184.9 | 2.11× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,618.0 | 767.5 | 2.11× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,257.5 | 1,544.5 | 2.11× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 3,742.0 | 1,772.0 | 2.11× faster |
| 3D vector subtraction | pre-existing rows | 421.9 | 199.3 | 2.12× faster |
| operator.divmod | 3 elements | 1,002.8 | 473.7 | 2.12× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,892.8 | 893.7 | 2.12× faster |
| integer multiply | 1,024 elements, int64 | 788.9 | 372.4 | 2.12× faster |
| Array method: copy | 1,024 elements | 419.5 | 197.9 | 2.12× faster |
| exp | 3 elements | 388.6 | 183.1 | 2.12× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,196.0 | 563.5 | 2.12× faster |
| fmin | 1,024 elements | 763.3 | 359.6 | 2.12× faster |
| add | 1,024 elements | 680.2 | 320.1 | 2.12× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 3,619.5 | 1,700.5 | 2.13× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,619.0 | 1,700.0 | 2.13× faster |
| frombuffer | 3 elements | 251.9 | 118.1 | 2.13× faster |
| integer divmod | 3 elements, int64 | 971.7 | 455.4 | 2.13× faster |
| Output reuse: greater | 512 × 3, float64 | 853.0 | 399.0 | 2.14× faster |
| random.uniform | 1,024 elements | 7,877.4 | 3,683.5 | 2.14× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,385.0 | 647.5 | 2.14× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 1,422.2 | 664.1 | 2.14× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,859.5 | 868.0 | 2.14× faster |
| copy | 3 elements | 427.4 | 199.5 | 2.14× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,259.0 | 586.5 | 2.15× faster |
| integer maximum | 1,024 elements, int64 | 804.9 | 374.4 | 2.15× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,231.0 | 1,502.5 | 2.15× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,322.0 | 1,544.5 | 2.15× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,292.5 | 600.5 | 2.15× faster |
| frombuffer | 1,024 elements | 254.0 | 118.0 | 2.15× faster |
| integer equal | 1,024 elements, int64 | 589.4 | 273.7 | 2.15× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,352.0 | 1,555.5 | 2.15× faster |
| integer operator.add | 1,024 elements, int64 | 796.6 | 369.5 | 2.16× faster |
| deg2rad | 3 elements | 345.4 | 160.2 | 2.16× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 841.0 | 390.0 | 2.16× faster |
| integer subtract | 3 elements, int64 | 375.7 | 174.1 | 2.16× faster |
| pow | 1,024 elements | 16,776.4 | 7,758.2 | 2.16× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,750.0 | 1,734.0 | 2.16× faster |
| integer multiply | 3 elements, int64 | 394.9 | 182.4 | 2.17× faster |
| floor divide | 1,024 elements | 9,058.0 | 4,178.5 | 2.17× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,240.5 | 571.5 | 2.17× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 18,595.5 | 8,562.0 | 2.17× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 426.0 | 196.0 | 2.17× faster |
| power | 1,024 elements | 16,807.3 | 7,730.2 | 2.17× faster |
| degrees | 3 elements | 339.9 | 156.2 | 2.18× faster |
| Array method: flatten | 1,024 elements | 443.6 | 203.7 | 2.18× faster |
| Arguments: transpose axes | 512 × 3, float64 | 475.8 | 218.3 | 2.18× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,303.0 | 597.0 | 2.18× faster |
| where(condition): 1d | 8 elements | 374.9 | 171.7 | 2.18× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 820.5 | 375.0 | 2.19× faster |
| Arguments: transpose axes | 8 × 3, float64 | 475.5 | 217.1 | 2.19× faster |
| integer remainder | 3 elements, int64 | 414.9 | 189.4 | 2.19× faster |
| log2 | 3 elements | 410.9 | 187.3 | 2.19× faster |
| arcsinh | 1,024 elements | 17,019.3 | 7,756.5 | 2.19× faster |
| radians | 3 elements | 352.6 | 160.6 | 2.20× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 3,404.5 | 1,547.5 | 2.20× faster |
| integer pow | 3 elements, int64 | 377.4 | 171.2 | 2.20× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,616.0 | 733.0 | 2.20× faster |
| Output reuse: log10 | 8 × 3, float64 | 628.7 | 285.1 | 2.21× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,064.7 | 482.7 | 2.21× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,270.5 | 576.0 | 2.21× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 855.5 | 387.5 | 2.21× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 50,459.5 | 22,850.5 | 2.21× faster |
| cos | 3 elements | 349.5 | 158.0 | 2.21× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 3,420.5 | 1,545.0 | 2.21× faster |
| left shift | 3 elements | 380.4 | 171.8 | 2.21× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,232.5 | 556.5 | 2.21× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 50,133.5 | 22,635.5 | 2.21× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,162.5 | 1,426.0 | 2.22× faster |
| integer floor divide | 3 elements, int64 | 417.4 | 188.2 | 2.22× faster |
| arctan2 | 3 elements | 453.6 | 204.5 | 2.22× faster |
| argmax | 1,024 elements | 1,137.4 | 512.5 | 2.22× faster |
| integer operator.greater | 1,024 elements, int64 | 748.6 | 337.2 | 2.22× faster |
| where(condition): 1d | 512 elements | 1,468.2 | 661.2 | 2.22× faster |
| Arguments: take clip | 512 × 3, float64 | 2,463.2 | 1,108.9 | 2.22× faster |
| Output reuse: divide | 8 × 3, float64 | 673.3 | 303.0 | 2.22× faster |
| right shift | 3 elements | 390.1 | 175.4 | 2.22× faster |
| concatenate | 3 elements | 586.2 | 263.3 | 2.23× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 18,798.5 | 8,431.0 | 2.23× faster |
| integer not equal | 1,024 elements, int64 | 613.6 | 274.6 | 2.23× faster |
| Output reuse: less equal | 512 × 3, float64 | 838.8 | 375.3 | 2.24× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 3,619.0 | 1,618.5 | 2.24× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,876.0 | 1,285.0 | 2.24× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,477.0 | 1,551.5 | 2.24× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 4,154.5 | 1,850.5 | 2.25× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 855.5 | 381.0 | 2.25× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,433.0 | 1,528.5 | 2.25× faster |
| bitwise not | 1,024 elements | 589.0 | 261.9 | 2.25× faster |
| hypot | 3 elements | 385.7 | 171.4 | 2.25× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,733.0 | 1,214.5 | 2.25× faster |
| Output reuse: radians | 8 × 3, float64 | 445.9 | 198.1 | 2.25× faster |
| bitwise invert | 1,024 elements | 589.0 | 261.6 | 2.25× faster |
| invert | 1,024 elements | 590.8 | 261.8 | 2.26× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,423.0 | 630.5 | 2.26× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,820.5 | 1,247.5 | 2.26× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,283.5 | 567.5 | 2.26× faster |
| bitwise xor | 3 elements | 373.2 | 164.9 | 2.26× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 669.0 | 295.5 | 2.26× faster |
| Array protocol: pickle | 3 int64 elements | 4,136.1 | 1,824.9 | 2.27× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 436.5 | 192.5 | 2.27× faster |
| copy | 1,024 elements | 668.5 | 294.1 | 2.27× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 834.5 | 367.0 | 2.27× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,318.0 | 1,898.5 | 2.27× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 426.5 | 187.5 | 2.27× faster |
| Array method: astype | 3 elements | 331.6 | 145.6 | 2.28× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,276.0 | 560.0 | 2.28× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 18,124.5 | 7,951.0 | 2.28× faster |
| sqrt out | 8 elements | 409.9 | 179.7 | 2.28× faster |
| integer power | 3 elements, int64 | 395.6 | 173.4 | 2.28× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,812.5 | 1,232.5 | 2.28× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 418.0 | 183.0 | 2.28× faster |
| bitwise or | 3 elements | 374.2 | 163.8 | 2.28× faster |
| integer operator.greater equal | 1,024 elements, int64 | 747.4 | 326.8 | 2.29× faster |
| integer operator.less | 1,024 elements, int64 | 747.8 | 326.8 | 2.29× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 916.5 | 400.5 | 2.29× faster |
| ceil | 3 elements | 346.5 | 151.4 | 2.29× faster |
| vector norm: ord=2, axis=0 | 512 elements | 2,407.9 | 1,051.7 | 2.29× faster |
| reshape | 1,024 elements | 624.3 | 272.6 | 2.29× faster |
| integer operator.less equal | 1,024 elements, int64 | 749.3 | 327.0 | 2.29× faster |
| sqrt | 3 elements | 364.4 | 159.0 | 2.29× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 663.5 | 289.5 | 2.29× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,272.0 | 555.0 | 2.29× faster |
| Output reuse: less | 512 × 3, float64 | 838.7 | 365.8 | 2.29× faster |
| all | 1,024 elements | 2,016.5 | 878.6 | 2.30× faster |
| floor | 3 elements | 350.3 | 152.6 | 2.30× faster |
| Output reuse: add | 8 × 3, float64 | 689.3 | 300.1 | 2.30× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 1,114.3 | 485.0 | 2.30× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,219.0 | 1,400.0 | 2.30× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 7,664.5 | 3,331.5 | 2.30× faster |
| square | 1,024 elements | 659.7 | 286.6 | 2.30× faster |
| Arguments: astype dtype | 8 × 3, float64 | 374.3 | 162.6 | 2.30× faster |
| integer operator.add | 3 elements, int64 | 403.6 | 175.0 | 2.31× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,364.5 | 591.5 | 2.31× faster |
| rad2deg | 3 elements | 359.7 | 155.9 | 2.31× faster |
| integer operator.remainder | 3 elements, int64 | 417.4 | 180.9 | 2.31× faster |
| Output reuse: subtract | 8 × 3, float64 | 672.2 | 290.9 | 2.31× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,757.0 | 1,192.5 | 2.31× faster |
| fmin.different | 1,024 elements | 714.7 | 309.0 | 2.31× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 19,189.5 | 8,283.0 | 2.32× faster |
| Output reuse: equal | 512 × 3, float64 | 828.6 | 357.3 | 2.32× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,200.5 | 517.5 | 2.32× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,291.0 | 556.5 | 2.32× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,727.5 | 1,175.5 | 2.32× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,187.0 | 511.0 | 2.32× faster |
| Output reuse: multiply | 8 × 3, float64 | 673.2 | 289.7 | 2.32× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 17,925.0 | 7,710.5 | 2.32× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,197.5 | 514.5 | 2.33× faster |
| bitwise and | 3 elements | 390.5 | 167.7 | 2.33× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 3,268.5 | 1,402.5 | 2.33× faster |
| 3D vector component-wise division | pre-existing rows | 393.8 | 168.9 | 2.33× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 426.0 | 182.5 | 2.33× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 26,675.5 | 11,426.6 | 2.33× faster |
| unravel index | 3 elements | 743.0 | 318.2 | 2.34× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 19,016.0 | 8,138.0 | 2.34× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 422.0 | 180.5 | 2.34× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,275.5 | 545.5 | 2.34× faster |
| bitwise xor | 1,024 elements | 726.0 | 310.4 | 2.34× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 683.5 | 292.0 | 2.34× faster |
| Output reuse: not equal | 512 × 3, float64 | 839.3 | 358.5 | 2.34× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,844.0 | 1,214.5 | 2.34× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,858.0 | 792.0 | 2.35× faster |
| sin | 3 elements | 349.6 | 149.0 | 2.35× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 4,706.5 | 2,004.5 | 2.35× faster |
| transpose | 16 × 64 | 361.6 | 153.8 | 2.35× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 4,651.5 | 1,978.0 | 2.35× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,824.0 | 1,626.0 | 2.35× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,931.5 | 816.0 | 2.37× faster |
| bitwise and | 1,024 elements | 716.3 | 302.6 | 2.37× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 7,962.5 | 3,361.0 | 2.37× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,873.5 | 1,634.5 | 2.37× faster |
| bitwise or | 1,024 elements | 711.0 | 299.6 | 2.37× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,907.0 | 1,224.5 | 2.37× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 18,951.0 | 7,980.5 | 2.37× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,073.0 | 1,714.5 | 2.38× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,396.5 | 1,429.5 | 2.38× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,810.0 | 1,182.5 | 2.38× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,373.5 | 577.5 | 2.38× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 865.5 | 363.5 | 2.38× faster |
| copysign | 3 elements | 402.7 | 169.1 | 2.38× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,361.0 | 571.5 | 2.38× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 19,087.0 | 8,013.0 | 2.38× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,374.5 | 576.5 | 2.38× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,347.5 | 565.0 | 2.38× faster |
| atleast 1d | 1,024 elements | 245.6 | 102.9 | 2.39× faster |
| in-place right shift | 1,024 elements | 1,309.5 | 548.5 | 2.39× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,310.0 | 548.5 | 2.39× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 23,816.5 | 9,962.0 | 2.39× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,209.0 | 1,760.0 | 2.39× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 3,672.5 | 1,535.0 | 2.39× faster |
| Output reuse: square | 512 × 3, float64 | 795.3 | 332.3 | 2.39× faster |
| vstack | 1,024 elements | 2,274.7 | 949.8 | 2.39× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,346.0 | 562.0 | 2.40× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,384.5 | 578.0 | 2.40× faster |
| Output reuse: sqrt | 8 × 3, float64 | 409.3 | 170.8 | 2.40× faster |
| signbit | 3 elements | 379.4 | 158.3 | 2.40× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,262.0 | 526.5 | 2.40× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 25,703.0 | 10,720.0 | 2.40× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,434.5 | 597.5 | 2.40× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 862.0 | 359.0 | 2.40× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,369.0 | 570.0 | 2.40× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,160.0 | 1,732.0 | 2.40× faster |
| atleast 1d | 3 elements | 245.8 | 102.3 | 2.40× faster |
| logical and | 1,024 elements | 1,611.7 | 670.6 | 2.40× faster |
| arccos | 3 elements | 345.2 | 143.6 | 2.40× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,351.5 | 562.0 | 2.40× faster |
| Output reuse: left shift | 512 × 3, int64 | 1,124.9 | 467.6 | 2.41× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,551.5 | 1,890.0 | 2.41× faster |
| divmod | 3 elements | 931.8 | 386.8 | 2.41× faster |
| nonzero | 3 elements | 510.4 | 211.2 | 2.42× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,402.0 | 580.0 | 2.42× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,922.0 | 2,036.0 | 2.42× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,348.0 | 557.0 | 2.42× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 2,271.5 | 938.5 | 2.42× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 18,282.0 | 7,552.5 | 2.42× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 1,506.1 | 621.9 | 2.42× faster |
| Output reuse: vecdot | 8 × 3, float64 | 901.1 | 371.6 | 2.42× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 18,436.0 | 7,597.0 | 2.43× faster |
| operator.floordiv | 3 elements | 426.9 | 175.9 | 2.43× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,392.0 | 573.0 | 2.43× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,385.0 | 570.0 | 2.43× faster |
| shape | 1,024 elements | 203.3 | 83.6 | 2.43× faster |
| Output reuse: isnan | 512 × 3, float64 | 661.3 | 271.9 | 2.43× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,425.5 | 586.0 | 2.43× faster |
| Output reuse: hypot | 8 × 3, float64 | 847.4 | 348.3 | 2.43× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 899.0 | 369.5 | 2.43× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 18,029.0 | 7,408.0 | 2.43× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 26,012.0 | 10,679.5 | 2.44× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 12,398.0 | 5,085.0 | 2.44× faster |
| shape | 3 elements | 203.6 | 83.5 | 2.44× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,275.0 | 1,342.5 | 2.44× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,343.5 | 550.5 | 2.44× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,912.5 | 783.5 | 2.44× faster |
| Arguments: tobytes order | 8 × 3, float64 | 373.2 | 152.8 | 2.44× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 18,790.5 | 7,676.0 | 2.45× faster |
| integer not equal | 3 elements, int64 | 372.7 | 152.2 | 2.45× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1,233.5 | 503.5 | 2.45× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 23,424.0 | 9,548.5 | 2.45× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 24,715.5 | 10,074.5 | 2.45× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,961.0 | 2,021.5 | 2.45× faster |
| Output reuse: logical not | 8 × 3, float64 | 426.8 | 173.9 | 2.45× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,883.5 | 1,582.0 | 2.45× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 18,142.5 | 7,390.0 | 2.46× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,363.5 | 555.0 | 2.46× faster |
| integer operator.multiply | 1,024 elements, int64 | 892.4 | 363.2 | 2.46× faster |
| invert | 3 elements | 338.1 | 137.6 | 2.46× faster |
| integer minimum | 1,024 elements, int64 | 852.5 | 346.7 | 2.46× faster |
| integer operator.multiply | 3 elements, int64 | 423.6 | 172.1 | 2.46× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 814.3 | 330.4 | 2.46× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,365.5 | 554.0 | 2.46× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,179.0 | 1,695.0 | 2.47× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 18,343.5 | 7,439.0 | 2.47× faster |
| integer abs | 1,024 elements, int64 | 646.4 | 262.1 | 2.47× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,254.0 | 1,318.5 | 2.47× faster |
| right shift | 1,024 elements | 781.5 | 316.5 | 2.47× faster |
| integer absolute | 1,024 elements, int64 | 646.7 | 261.9 | 2.47× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,892.0 | 1,171.0 | 2.47× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 18,215.0 | 7,368.5 | 2.47× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 2,536.7 | 1,025.8 | 2.47× faster |
| isscalar | 3 elements | 683.0 | 276.1 | 2.47× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,198.5 | 2,099.5 | 2.48× faster |
| isnan | 1,024 elements | 580.9 | 234.5 | 2.48× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,178.0 | 1,282.5 | 2.48× faster |
| integer less | 3 elements, int64 | 377.2 | 152.2 | 2.48× faster |
| transpose | 1 × 3 | 369.2 | 148.9 | 2.48× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,369.5 | 2,163.5 | 2.48× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,332.5 | 536.5 | 2.48× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,400.0 | 563.5 | 2.48× faster |
| less equal | 3 elements | 387.1 | 155.8 | 2.48× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 1,353.0 | 544.5 | 2.48× faster |
| integer operator.not equal | 1,024 elements, int64 | 698.1 | 280.9 | 2.49× faster |
| arctan | 1,024 elements | 6,223.4 | 2,502.9 | 2.49× faster |
| isnan | 3 elements | 389.7 | 156.7 | 2.49× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 1,337.5 | 537.5 | 2.49× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 4,341.5 | 1,744.0 | 2.49× faster |
| Arguments: stack dtype | 8 × 3, float64 | 2,093.1 | 840.7 | 2.49× faster |
| atleast 2d | 3 elements | 481.3 | 193.3 | 2.49× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,391.5 | 1,763.5 | 2.49× faster |
| atleast 2d | 1,024 elements | 479.4 | 192.5 | 2.49× faster |
| isinf | 3 elements | 393.0 | 157.7 | 2.49× faster |
| logical and | 3 elements | 400.4 | 160.6 | 2.49× faster |
| integer operator.equal | 1,024 elements, int64 | 680.0 | 272.7 | 2.49× faster |
| isscalar | 1,024 elements | 682.8 | 273.8 | 2.49× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,073.5 | 1,230.5 | 2.50× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,218.0 | 487.5 | 2.50× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 23,571.0 | 9,434.0 | 2.50× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 3,692.0 | 1,476.0 | 2.50× faster |
| integer greater | 3 elements, int64 | 378.9 | 151.2 | 2.51× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,048.0 | 1,215.0 | 2.51× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,169.0 | 465.5 | 2.51× faster |
| interp.unordered | 3 elements | 776.1 | 308.8 | 2.51× faster |
| integer minimum | 3 elements, int64 | 384.6 | 153.0 | 2.51× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,202.0 | 2,068.5 | 2.51× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,286.0 | 1,306.5 | 2.52× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 1,782.5 | 708.5 | 2.52× faster |
| copysign | 1,024 elements | 1,248.6 | 496.2 | 2.52× faster |
| where | 1,024 elements | 1,695.6 | 673.7 | 2.52× faster |
| equal | 3 elements | 388.2 | 154.2 | 2.52× faster |
| integer maximum | 3 elements, int64 | 385.2 | 153.0 | 2.52× faster |
| operator.left shift | 3 elements | 406.1 | 161.3 | 2.52× faster |
| log1p | 1,024 elements | 8,390.5 | 3,332.6 | 2.52× faster |
| not equal | 3 elements | 390.1 | 154.9 | 2.52× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,157.5 | 459.0 | 2.52× faster |
| integer greater equal | 3 elements, int64 | 384.4 | 152.3 | 2.52× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 5,075.0 | 2,010.5 | 2.52× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 25,504.0 | 10,103.0 | 2.52× faster |
| arcsin | 1,024 elements | 6,210.4 | 2,459.8 | 2.52× faster |
| diagonal | 32 × 32 | 611.8 | 242.3 | 2.52× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,302.0 | 514.5 | 2.53× faster |
| interp | 3 elements | 776.8 | 306.5 | 2.53× faster |
| Output reuse: arctan | 512 × 3, float64 | 8,940.8 | 3,527.6 | 2.53× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 17,062.0 | 6,731.5 | 2.53× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 5,097.0 | 2,010.0 | 2.54× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 17,106.5 | 6,741.5 | 2.54× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 3,717.5 | 1,464.5 | 2.54× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 660.0 | 260.0 | 2.54× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 25,615.0 | 10,086.0 | 2.54× faster |
| greater | 3 elements | 391.4 | 154.1 | 2.54× faster |
| result type | 3 elements | 183.5 | 72.2 | 2.54× faster |
| result type | 1,024 elements | 183.5 | 72.2 | 2.54× faster |
| where(condition): 2d | 8 × 2 | 672.7 | 264.6 | 2.54× faster |
| integer operator.power | 3 elements, int64 | 398.0 | 156.5 | 2.54× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 953.7 | 374.9 | 2.54× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 631.0 | 248.0 | 2.54× faster |
| pow | 3 elements | 442.1 | 173.6 | 2.55× faster |
| integer negative | 3 elements, int64 | 343.3 | 134.8 | 2.55× faster |
| tan | 3 elements | 386.3 | 151.6 | 2.55× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,380.0 | 541.0 | 2.55× faster |
| 2D vector component-wise division | pre-existing rows | 422.1 | 165.4 | 2.55× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,897.9 | 743.4 | 2.55× faster |
| integer less equal | 3 elements, int64 | 395.7 | 154.8 | 2.56× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 18,026.5 | 7,036.0 | 2.56× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 4,407.5 | 1,719.0 | 2.56× faster |
| operator.xor | 3 elements | 407.2 | 158.8 | 2.56× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,218.5 | 1,253.5 | 2.57× faster |
| sign | 3 elements | 350.5 | 136.5 | 2.57× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,697.0 | 2,217.0 | 2.57× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 1,211.5 | 471.0 | 2.57× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 17,957.5 | 6,981.0 | 2.57× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,190.5 | 1,628.5 | 2.57× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,360.0 | 528.5 | 2.57× faster |
| isfinite | 3 elements | 395.8 | 153.8 | 2.57× faster |
| reshape | 3 elements | 649.2 | 252.2 | 2.57× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 721.9 | 280.3 | 2.58× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 5,568.0 | 2,161.0 | 2.58× faster |
| greater equal | 3 elements | 394.5 | 153.1 | 2.58× faster |
| frombuffer.offset | 1,024 elements | 478.0 | 185.4 | 2.58× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,419.0 | 2,098.5 | 2.58× faster |
| minimum | 3 elements | 391.0 | 151.3 | 2.58× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,264.5 | 1,263.0 | 2.58× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,439.5 | 556.5 | 2.59× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 17,775.0 | 6,867.0 | 2.59× faster |
| diff | 1,024 elements | 2,271.8 | 877.1 | 2.59× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,747.5 | 2,218.0 | 2.59× faster |
| integer equal | 3 elements, int64 | 395.7 | 152.6 | 2.59× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 5,601.0 | 2,160.0 | 2.59× faster |
| log2 | 1,024 elements | 7,431.1 | 2,865.1 | 2.59× faster |
| less | 3 elements | 401.0 | 154.5 | 2.60× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,376.0 | 530.0 | 2.60× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 25,344.5 | 9,758.0 | 2.60× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 23,785.5 | 9,154.5 | 2.60× faster |
| operator.right shift | 3 elements | 429.4 | 165.2 | 2.60× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,328.5 | 511.0 | 2.60× faster |
| integer positive | 3 elements, int64 | 339.8 | 130.7 | 2.60× faster |
| integer operator.subtract | 3 elements, int64 | 429.8 | 165.3 | 2.60× faster |
| maximum | 3 elements | 390.8 | 150.3 | 2.60× faster |
| Output reuse: sign | 8 × 3, float64 | 431.8 | 166.0 | 2.60× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,158.0 | 444.5 | 2.61× faster |
| Arguments: round decimals | 512 × 3, float64 | 3,848.6 | 1,475.3 | 2.61× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,123.0 | 1,579.0 | 2.61× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 21,217.5 | 8,125.0 | 2.61× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,270.0 | 486.0 | 2.61× faster |
| positive | 3 elements | 342.4 | 131.0 | 2.61× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 633.0 | 242.0 | 2.62× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,407.5 | 536.0 | 2.63× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 729.0 | 277.6 | 2.63× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 24,958.0 | 9,503.5 | 2.63× faster |
| diagonal | 1 × 3 | 637.7 | 242.4 | 2.63× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 400.5 | 152.2 | 2.63× faster |
| integer abs | 3 elements, int64 | 340.0 | 129.2 | 2.63× faster |
| bitwise invert | 3 elements | 356.9 | 135.6 | 2.63× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,239.5 | 1,230.5 | 2.63× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,147.5 | 435.5 | 2.63× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 17,205.5 | 6,528.5 | 2.64× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 666.0 | 252.5 | 2.64× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 23,974.0 | 9,089.0 | 2.64× faster |
| flip | 1,024 elements | 410.2 | 155.5 | 2.64× faster |
| frombuffer.offset | 3 elements | 487.9 | 184.9 | 2.64× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 741.5 | 281.0 | 2.64× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,424.5 | 539.5 | 2.64× faster |
| bitwise not | 3 elements | 358.1 | 135.6 | 2.64× faster |
| arange | 1,024 elements | 673.2 | 254.9 | 2.64× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 17,229.5 | 6,521.0 | 2.64× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,335.0 | 1,262.0 | 2.64× faster |
| unique: return counts | 512 elements | 12,657.1 | 4,781.5 | 2.65× faster |
| integer operator.bitwise and | 3 elements, int64 | 415.6 | 157.0 | 2.65× faster |
| integer operator.invert | 1,024 elements, int64 | 674.3 | 254.5 | 2.65× faster |
| Output reuse: log1p | 512 × 3, float64 | 12,850.3 | 4,843.3 | 2.65× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,333.5 | 502.5 | 2.65× faster |
| Output reuse: floor | 8 × 3, float64 | 423.1 | 159.3 | 2.66× faster |
| logical xor | 1,024 elements | 1,616.1 | 608.2 | 2.66× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,275.0 | 1,231.5 | 2.66× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 22,672.5 | 8,520.5 | 2.66× faster |
| flip | 3 elements | 411.6 | 154.5 | 2.66× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,416.0 | 2,407.0 | 2.67× faster |
| matmul | 1,024 elements | 883.2 | 331.3 | 2.67× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 713.0 | 267.0 | 2.67× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 2,084.0 | 780.0 | 2.67× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 12,776.5 | 4,781.0 | 2.67× faster |
| Output reuse: arcsin | 512 × 3, float64 | 9,276.4 | 3,470.1 | 2.67× faster |
| fmax | 3 elements | 449.7 | 168.0 | 2.68× faster |
| fmin | 3 elements | 448.4 | 167.3 | 2.68× faster |
| integer operator.bitwise or | 3 elements, int64 | 419.6 | 156.4 | 2.68× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,239.0 | 2,324.5 | 2.68× faster |
| Output reuse: log2 | 512 × 3, float64 | 10,837.1 | 4,036.0 | 2.69× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,483.5 | 2,041.5 | 2.69× faster |
| around.decimals | 3 elements | 2,377.2 | 883.5 | 2.69× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 3,735.5 | 1,386.5 | 2.69× faster |
| argmin | 1,024 elements | 1,106.4 | 410.4 | 2.70× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,829.5 | 1,791.0 | 2.70× faster |
| Output reuse: sign | 512 × 3, float64 | 1,755.3 | 650.6 | 2.70× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 23,115.0 | 8,567.0 | 2.70× faster |
| power | 3 elements | 465.1 | 172.2 | 2.70× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 4,085.5 | 1,512.5 | 2.70× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,520.0 | 2,043.5 | 2.70× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 18,828.0 | 6,962.5 | 2.70× faster |
| dot | 1,024 elements | 632.5 | 233.8 | 2.71× faster |
| true divide | 3 elements | 366.7 | 135.4 | 2.71× faster |
| divide | 3 elements | 367.1 | 135.4 | 2.71× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 22,969.5 | 8,467.5 | 2.71× faster |
| integer operator.not equal | 3 elements, int64 | 430.8 | 158.8 | 2.71× faster |
| mod | 3 elements | 401.9 | 148.0 | 2.72× faster |
| arange | 3 elements | 354.1 | 130.3 | 2.72× faster |
| squeeze | 1 × 3 | 287.3 | 105.7 | 2.72× faster |
| remainder | 3 elements | 401.8 | 147.8 | 2.72× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,282.0 | 2,308.5 | 2.72× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 18,544.0 | 6,812.0 | 2.72× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,978.0 | 725.5 | 2.73× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 3,891.5 | 1,425.0 | 2.73× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,380.5 | 505.5 | 2.73× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 19,151.5 | 7,011.0 | 2.73× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 1,192.5 | 436.5 | 2.73× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,429.0 | 2,350.0 | 2.74× faster |
| integer operator.greater | 3 elements, int64 | 434.2 | 158.7 | 2.74× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,415.0 | 517.0 | 2.74× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 21,533.5 | 7,866.0 | 2.74× faster |
| operator.xor | 1,024 elements | 760.7 | 277.6 | 2.74× faster |
| Output reuse: isneginf | 512 × 3, float64 | 2,047.3 | 744.7 | 2.75× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,429.5 | 519.5 | 2.75× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,786.0 | 1,738.5 | 2.75× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 7,717.5 | 2,801.5 | 2.75× faster |
| arccos | 1,024 elements | 6,397.2 | 2,321.9 | 2.76× faster |
| round.decimals | 3 elements | 2,445.5 | 886.6 | 2.76× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,694.0 | 2,063.5 | 2.76× faster |
| random.randint | 1,024 elements | 11,378.0 | 4,122.8 | 2.76× faster |
| integer divide | 3 elements, int64 | 847.6 | 307.1 | 2.76× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,407.0 | 509.5 | 2.76× faster |
| floor divide | 3 elements | 405.2 | 146.7 | 2.76× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,170.5 | 423.5 | 2.76× faster |
| integer operator.absolute | 1,024 elements, int64 | 695.3 | 251.3 | 2.77× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 719.5 | 260.0 | 2.77× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 23,813.5 | 8,603.0 | 2.77× faster |
| minimum | 1,024 elements | 751.3 | 271.0 | 2.77× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 21,818.5 | 7,869.0 | 2.77× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,198.0 | 432.0 | 2.77× faster |
| integer true divide | 3 elements, int64 | 847.3 | 305.4 | 2.77× faster |
| Output reuse: invert | 8 × 3, int64 | 404.3 | 145.6 | 2.78× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,456.5 | 524.5 | 2.78× faster |
| integer absolute | 3 elements, int64 | 358.9 | 129.0 | 2.78× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 4,737.5 | 1,700.0 | 2.79× faster |
| Output reuse: abs | 8 × 3, float64 | 426.9 | 153.1 | 2.79× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 4,643.5 | 1,663.5 | 2.79× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,394.0 | 499.0 | 2.79× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,531.5 | 1,622.0 | 2.79× faster |
| Output reuse: ceil | 8 × 3, float64 | 435.6 | 155.9 | 2.79× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,225.5 | 1,510.5 | 2.80× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,179.5 | 421.5 | 2.80× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 8,022.5 | 2,866.5 | 2.80× faster |
| maximum | 1,024 elements | 744.1 | 265.6 | 2.80× faster |
| Output reuse: isposinf | 512 × 3, float64 | 2,509.0 | 895.0 | 2.80× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 3,868.0 | 1,379.5 | 2.80× faster |
| count nonzero | 3 elements | 274.1 | 97.6 | 2.81× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,372.0 | 1,555.5 | 2.81× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,661.5 | 1,302.0 | 2.81× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,557.5 | 1,620.5 | 2.81× faster |
| integer operator.invert | 3 elements, int64 | 357.4 | 127.0 | 2.81× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,557.9 | 553.2 | 2.82× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 4,445.5 | 1,578.5 | 2.82× faster |
| 2D vector absolute value | pre-existing rows | 351.2 | 124.7 | 2.82× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,186.0 | 421.0 | 2.82× faster |
| Arguments: take wrap | 512 × 3, float64 | 3,172.4 | 1,125.7 | 2.82× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,533.1 | 544.0 | 2.82× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,303.0 | 1,171.5 | 2.82× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 1,185.0 | 420.0 | 2.82× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 1,122.5 | 397.5 | 2.82× faster |
| array equal | 1,024 elements | 1,590.4 | 563.1 | 2.82× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,641.0 | 1,287.5 | 2.83× faster |
| Output reuse: signbit | 8 × 3, float64 | 419.1 | 148.1 | 2.83× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 567.3 | 200.4 | 2.83× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 4,479.0 | 1,582.0 | 2.83× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,448.0 | 1,570.0 | 2.83× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,188.5 | 419.5 | 2.83× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,290.5 | 455.5 | 2.83× faster |
| Arguments: reshape copy | 8 × 3, float64 | 1,029.9 | 363.2 | 2.84× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,386.5 | 1,546.5 | 2.84× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,374.5 | 484.0 | 2.84× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,594.5 | 1,617.5 | 2.84× faster |
| operator.right shift | 1,024 elements | 856.9 | 301.6 | 2.84× faster |
| ones | 1,024 elements | 1,081.7 | 380.6 | 2.84× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 3,612.5 | 1,271.0 | 2.84× faster |
| Output reuse: arccos | 512 × 3, float64 | 9,621.4 | 3,378.0 | 2.85× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,454.5 | 1,562.0 | 2.85× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,539.7 | 539.7 | 2.85× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 19,377.0 | 6,792.0 | 2.85× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,399.0 | 489.5 | 2.86× faster |
| diag | 3 elements | 1,004.7 | 351.5 | 2.86× faster |
| column stack | 3 elements | 1,624.0 | 567.7 | 2.86× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 771.0 | 269.5 | 2.86× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 7,105.4 | 2,483.6 | 2.86× faster |
| fliplr | 1,024 elements | 347.9 | 121.6 | 2.86× faster |
| integer operator.equal | 3 elements, int64 | 435.9 | 152.3 | 2.86× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 1,391.5 | 486.0 | 2.86× faster |
| sort | 3 elements, non-monotonic | 825.0 | 288.1 | 2.86× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,420.5 | 1,541.5 | 2.87× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,568.0 | 1,243.5 | 2.87× faster |
| random.rand | 3 elements | 501.6 | 174.6 | 2.87× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 3,992.5 | 1,389.0 | 2.87× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,137.5 | 395.5 | 2.88× faster |
| array equiv | 3 elements | 1,461.5 | 508.1 | 2.88× faster |
| vecdot | 1,024 elements | 785.0 | 272.6 | 2.88× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 4,444.0 | 1,542.5 | 2.88× faster |
| absolute | 3 elements | 350.9 | 121.6 | 2.89× faster |
| inner | 1,024 elements | 810.6 | 280.9 | 2.89× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 3,954.0 | 1,367.2 | 2.89× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,419.5 | 2,219.0 | 2.89× faster |
| diag | 32 elements | 1,311.7 | 453.4 | 2.89× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,960.0 | 1,023.0 | 2.89× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,459.0 | 1,540.5 | 2.89× faster |
| Output reuse: isnan | 8 × 3, float64 | 431.5 | 149.0 | 2.90× faster |
| Output reuse: negative | 8 × 3, float64 | 424.6 | 146.6 | 2.90× faster |
| Arguments: stack axis | 8 × 3, float64 | 2,179.3 | 751.8 | 2.90× faster |
| Output reuse: isfinite | 8 × 3, float64 | 425.3 | 146.7 | 2.90× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 1,165.5 | 402.0 | 2.90× faster |
| Output reuse: fabs | 8 × 3, float64 | 436.2 | 150.3 | 2.90× faster |
| around.decimals | 1,024 elements | 3,625.9 | 1,248.9 | 2.90× faster |
| array equiv | 1,024 elements | 1,938.2 | 667.2 | 2.90× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,303.0 | 448.5 | 2.91× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,589.0 | 1,579.5 | 2.91× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,450.5 | 1,531.5 | 2.91× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 753.5 | 259.0 | 2.91× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,178.5 | 405.0 | 2.91× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,269.0 | 436.0 | 2.91× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,682.0 | 1,264.5 | 2.91× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,278.5 | 439.0 | 2.91× faster |
| fliplr | 3 elements | 352.7 | 121.1 | 2.91× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,182.0 | 405.5 | 2.91× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,597.0 | 1,918.0 | 2.92× faster |
| Output reuse: positive | 8 × 3, float64 | 424.4 | 145.4 | 2.92× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 698.0 | 238.5 | 2.93× faster |
| Output reuse: divmod | 512 × 3, float64 | 15,011.6 | 5,126.0 | 2.93× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,170.5 | 399.0 | 2.93× faster |
| vstack | 3 elements | 1,775.8 | 604.7 | 2.94× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,643.0 | 1,240.5 | 2.94× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 693.5 | 236.0 | 2.94× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,979.0 | 1,353.5 | 2.94× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 739.5 | 251.5 | 2.94× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,268.0 | 431.0 | 2.94× faster |
| round.decimals | 1,024 elements | 3,703.9 | 1,258.4 | 2.94× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,934.0 | 1,333.5 | 2.95× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,368.5 | 2,158.0 | 2.95× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,882.5 | 1,315.0 | 2.95× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,101.5 | 1,049.5 | 2.96× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 4,524.5 | 1,529.0 | 2.96× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,151.0 | 1,064.0 | 2.96× faster |
| Arguments: take wrap | 8 × 3, float64 | 989.4 | 334.0 | 2.96× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,446.0 | 488.0 | 2.96× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 1,078.0 | 363.8 | 2.96× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 17,969.0 | 6,062.5 | 2.96× faster |
| Output reuse: isinf | 8 × 3, float64 | 432.3 | 145.7 | 2.97× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 17,999.0 | 6,063.5 | 2.97× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 2,205.4 | 741.7 | 2.97× faster |
| stack | 1,024 elements | 2,418.6 | 813.4 | 2.97× faster |
| 3D vector absolute value | pre-existing rows | 368.2 | 123.8 | 2.97× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,340.0 | 1,458.5 | 2.98× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,497.0 | 503.0 | 2.98× faster |
| flatnonzero | 3 elements | 891.6 | 299.5 | 2.98× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,098.5 | 369.0 | 2.98× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,314.0 | 441.0 | 2.98× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,806.5 | 1,277.0 | 2.98× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,323.5 | 444.0 | 2.98× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,978.5 | 663.2 | 2.98× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,753.0 | 1,258.0 | 2.98× faster |
| ptp | 1,024 elements | 2,467.5 | 827.0 | 2.98× faster |
| broadcast arrays | 3 elements | 1,055.4 | 353.6 | 2.98× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 696.5 | 233.0 | 2.99× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,311.0 | 438.5 | 2.99× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,841.5 | 1,284.0 | 2.99× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 1,786.5 | 597.0 | 2.99× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 3,812.5 | 1,274.0 | 2.99× faster |
| broadcast arrays | 1,024 elements | 1,056.4 | 352.9 | 2.99× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 1,242.9 | 415.2 | 2.99× faster |
| integer operator.less | 3 elements, int64 | 433.3 | 144.7 | 2.99× faster |
| sign | 1,024 elements | 1,212.4 | 404.8 | 3.00× faster |
| linspace: dtype=float64 | 512 samples | 5,648.2 | 1,885.4 | 3.00× faster |
| integer operator.greater equal | 3 elements, int64 | 432.4 | 144.3 | 3.00× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,604.0 | 1,535.5 | 3.00× faster |
| integer operator.less equal | 3 elements, int64 | 434.2 | 144.8 | 3.00× faster |
| left shift | 1,024 elements | 697.4 | 232.4 | 3.00× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,283.0 | 427.5 | 3.00× faster |
| Arguments: index range | 512 × 3, float64 | 27,627.1 | 9,205.4 | 3.00× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,888.4 | 629.1 | 3.00× faster |
| Arguments: take clip | 8 × 3, float64 | 988.8 | 329.3 | 3.00× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,490.3 | 496.2 | 3.00× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 4,567.5 | 1,520.5 | 3.00× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,762.5 | 1,252.5 | 3.00× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,171.0 | 389.5 | 3.01× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,395.0 | 464.0 | 3.01× faster |
| Output reuse: rint | 8 × 3, float64 | 459.6 | 152.8 | 3.01× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 772.5 | 256.5 | 3.01× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,880.5 | 1,620.5 | 3.01× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,948.5 | 979.0 | 3.01× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,263.5 | 1,083.0 | 3.01× faster |
| 3D vector unary plus | pre-existing rows | 383.5 | 127.2 | 3.01× faster |
| 2D vector unary plus | pre-existing rows | 382.0 | 126.6 | 3.02× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 3,802.5 | 1,259.5 | 3.02× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,811.0 | 1,261.5 | 3.02× faster |
| logical not | 3 elements | 355.5 | 117.4 | 3.03× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,526.9 | 503.7 | 3.03× faster |
| negative | 3 elements | 372.3 | 122.8 | 3.03× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 749.0 | 247.0 | 3.03× faster |
| operator.matmul | 1,024 elements | 890.4 | 293.6 | 3.03× faster |
| abs | 3 elements | 368.5 | 121.5 | 3.03× faster |
| multiply | 1,024 elements | 901.8 | 297.3 | 3.03× faster |
| bool | scalar 3 | 255.7 | 84.0 | 3.04× faster |
| logical not | 1,024 elements | 1,070.6 | 351.6 | 3.04× faster |
| Output reuse: clip | 8 × 3, float64 | 1,811.8 | 595.0 | 3.05× faster |
| Arguments: clip bounds | 512 × 3, float64 | 2,487.5 | 816.9 | 3.05× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,372.0 | 450.5 | 3.05× faster |
| bool | scalar 1,024 | 255.6 | 83.8 | 3.05× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,973.5 | 1,302.5 | 3.05× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,275.5 | 418.0 | 3.05× faster |
| linspace: dtype=bool | 512 samples | 6,400.2 | 2,096.3 | 3.05× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,446.5 | 473.5 | 3.05× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,216.0 | 398.0 | 3.06× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,946.0 | 1,291.5 | 3.06× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 4,589.5 | 1,502.0 | 3.06× faster |
| expm1 | 1,024 elements | 7,464.5 | 2,440.3 | 3.06× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,900.5 | 1,275.0 | 3.06× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 1,036.0 | 338.5 | 3.06× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,358.5 | 443.5 | 3.06× faster |
| integer positive | 1,024 elements, int64 | 624.7 | 203.9 | 3.06× faster |
| integer operator.negative | 3 elements, int64 | 392.2 | 127.9 | 3.07× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 21,684.0 | 7,069.5 | 3.07× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 2,207.2 | 719.3 | 3.07× faster |
| eye | 2 × 2 | 1,017.3 | 330.7 | 3.08× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,815.5 | 1,240.0 | 3.08× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 1,180.5 | 383.5 | 3.08× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 3,411.5 | 1,108.0 | 3.08× faster |
| squared length | 1,024 elements | 702.2 | 227.2 | 3.09× faster |
| moveaxis | 1 × 3 | 2,081.2 | 673.3 | 3.09× faster |
| Array method: prod | 3 elements | 651.6 | 210.8 | 3.09× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 21,419.5 | 6,924.5 | 3.09× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,338.0 | 432.5 | 3.09× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,140.5 | 368.5 | 3.09× faster |
| integer operator.positive | 3 elements, int64 | 385.1 | 124.2 | 3.10× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,553.5 | 1,791.0 | 3.10× faster |
| variable-count repeat | 512 elements, float64, reversed | 15,435.0 | 4,976.5 | 3.10× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,332.5 | 429.5 | 3.10× faster |
| Array protocol: contains | 1,024 int64 elements | 1,767.5 | 569.7 | 3.10× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,464.5 | 472.0 | 3.10× faster |
| integer operator.true divide | 3 elements, int64 | 867.1 | 279.3 | 3.10× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,403.5 | 452.0 | 3.11× faster |
| linspace: dtype=int64 | 512 samples | 6,996.2 | 2,253.0 | 3.11× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,422.5 | 458.0 | 3.11× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,308.0 | 421.0 | 3.11× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 5,133.2 | 1,650.8 | 3.11× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,569.5 | 1,468.5 | 3.11× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 12,867.5 | 4,130.5 | 3.12× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,371.5 | 439.5 | 3.12× faster |
| moveaxis | 16 × 64 | 2,094.5 | 670.9 | 3.12× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,502.0 | 1,761.5 | 3.12× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,992.5 | 1,597.0 | 3.13× faster |
| in-place power | 3 elements | 444.0 | 142.0 | 3.13× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,486.5 | 1,753.0 | 3.13× faster |
| Arguments: clip aliases | 512 × 3, float64 | 2,969.0 | 948.6 | 3.13× faster |
| Arguments: diff order axis | 512 × 3, float64 | 9,629.3 | 3,076.5 | 3.13× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,491.5 | 1,433.5 | 3.13× faster |
| variable-count repeat | 512 elements, float64, contiguous | 14,705.5 | 4,693.0 | 3.13× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,405.5 | 448.0 | 3.14× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,987.5 | 1,270.0 | 3.14× faster |
| Output reuse: radians | 512 × 3, float64 | 2,448.2 | 779.6 | 3.14× faster |
| ix  | 1,024 elements | 1,896.3 | 603.7 | 3.14× faster |
| integer operator.absolute | 3 elements, int64 | 388.7 | 123.5 | 3.15× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 3,715.5 | 1,180.5 | 3.15× faster |
| in-place floor divide | 3 elements | 941.5 | 299.0 | 3.15× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,868.0 | 1,545.5 | 3.15× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,377.5 | 436.5 | 3.16× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 3,836.5 | 1,213.5 | 3.16× faster |
| Output reuse: floor divide | 512 × 3, float64 | 13,686.3 | 4,323.2 | 3.17× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 1,161.7 | 366.7 | 3.17× faster |
| 2D vector negation | pre-existing rows | 372.0 | 117.4 | 3.17× faster |
| Arguments: unique equal nan | 512 elements | 11,252.8 | 3,550.5 | 3.17× faster |
| 3D vector negation | pre-existing rows | 375.4 | 118.3 | 3.17× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,361.0 | 428.5 | 3.18× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,343.5 | 1,365.0 | 3.18× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,477.5 | 464.0 | 3.18× faster |
| Output reuse: fmax | 512 × 3, float64 | 1,403.6 | 440.6 | 3.19× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,737.0 | 1,173.0 | 3.19× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,539.0 | 1,424.0 | 3.19× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 18,389.0 | 5,769.0 | 3.19× faster |
| Output reuse: round | 512 × 3, float64 | 1,362.9 | 427.4 | 3.19× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,346.0 | 421.5 | 3.19× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,372.0 | 429.0 | 3.20× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,388.0 | 434.0 | 3.20× faster |
| nanmin | 1,024 elements, finite/NaN | 2,854.4 | 892.2 | 3.20× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,411.5 | 441.0 | 3.20× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 18,385.0 | 5,744.0 | 3.20× faster |
| Output reuse: fmin | 8 × 3, float64 | 701.2 | 218.8 | 3.20× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,380.5 | 430.5 | 3.21× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,433.5 | 447.0 | 3.21× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,420.0 | 442.5 | 3.21× faster |
| array equal | 3 elements | 1,223.7 | 381.2 | 3.21× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 706.8 | 220.0 | 3.21× faster |
| full | 1,024 elements | 969.7 | 301.7 | 3.21× faster |
| cross | 1,024 × 3 | 23,364.6 | 7,258.2 | 3.22× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 2,095.5 | 650.5 | 3.22× faster |
| fmin.different | 3 elements | 417.5 | 129.0 | 3.24× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,353.0 | 417.6 | 3.24× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,380.5 | 426.0 | 3.24× faster |
| Arguments: searchsorted right | 512 elements | 981.0 | 302.3 | 3.25× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 373.5 | 115.0 | 3.25× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,453.0 | 1,369.0 | 3.25× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 12,497.5 | 3,838.5 | 3.26× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,271.0 | 1,615.5 | 3.26× faster |
| ix  | 3 elements | 1,911.2 | 585.5 | 3.26× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 11,790.5 | 3,611.5 | 3.26× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,380.0 | 421.5 | 3.27× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,684.0 | 1,124.5 | 3.28× faster |
| radians | 1,024 elements | 1,777.9 | 542.5 | 3.28× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 1,040.5 | 316.5 | 3.29× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 12,701.5 | 3,863.0 | 3.29× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,407.5 | 428.0 | 3.29× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,388.5 | 422.0 | 3.29× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 702.6 | 213.5 | 3.29× faster |
| deg2rad | 1,024 elements | 1,774.4 | 539.0 | 3.29× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,155.5 | 351.0 | 3.29× faster |
| isneginf | 1,024 elements | 1,817.4 | 552.0 | 3.29× faster |
| Output reuse: fmax | 8 × 3, float64 | 704.1 | 213.5 | 3.30× faster |
| trace | 32 × 32 | 1,030.4 | 312.4 | 3.30× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,473.0 | 446.5 | 3.30× faster |
| ones like | 1,024 elements | 1,374.1 | 416.5 | 3.30× faster |
| Array method: prod | 1,024 elements | 1,716.7 | 520.1 | 3.30× faster |
| rad2deg | 1,024 elements | 1,774.8 | 537.3 | 3.30× faster |
| distance | 1,024 elements | 2,514.2 | 761.0 | 3.30× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,443.0 | 436.5 | 3.31× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 12,462.0 | 3,768.0 | 3.31× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,397.5 | 422.5 | 3.31× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 3,870.5 | 1,168.5 | 3.31× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 11,722.5 | 3,539.0 | 3.31× faster |
| variable-count repeat | 512 elements, int64, reversed | 15,375.5 | 4,641.5 | 3.31× faster |
| Output reuse: stack | 8 × 3, float64 | 2,167.3 | 653.0 | 3.32× faster |
| log10 | 1,024 elements | 9,368.4 | 2,821.4 | 3.32× faster |
| Output reuse: ptp | 8 × 3, float64 | 3,166.6 | 952.9 | 3.32× faster |
| Output reuse: fmin | 512 × 3, float64 | 1,412.3 | 424.5 | 3.33× faster |
| full like | 1,024 elements | 1,140.2 | 342.6 | 3.33× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,362.0 | 409.0 | 3.33× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,448.5 | 1,034.5 | 3.33× faster |
| degrees | 1,024 elements | 1,792.8 | 537.4 | 3.34× faster |
| Output reuse: argmin | 8 × 3, float64 | 884.2 | 264.6 | 3.34× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,436.5 | 1,326.5 | 3.34× faster |
| Output reuse: expm1 | 512 × 3, float64 | 11,609.3 | 3,467.6 | 3.35× faster |
| cumsum | 1,024 elements | 3,915.0 | 1,169.3 | 3.35× faster |
| Arguments: index range | 8 × 3, float64 | 2,144.3 | 639.9 | 3.35× faster |
| take | 3 elements | 847.8 | 252.9 | 3.35× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 11,762.0 | 3,508.0 | 3.35× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 18,691.5 | 5,573.0 | 3.35× faster |
| in-place power | 1,024 elements | 786.0 | 234.0 | 3.36× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,399.5 | 416.5 | 3.36× faster |
| diff | 3 elements | 1,751.8 | 521.3 | 3.36× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 11,769.0 | 3,500.5 | 3.36× faster |
| sum method: out | 8 × 4 × 3, float64 | 1,814.5 | 539.6 | 3.36× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,517.5 | 1,045.5 | 3.36× faster |
| Array method: min | 3 elements | 551.5 | 163.8 | 3.37× faster |
| Array method: max | 3 elements | 549.9 | 163.3 | 3.37× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,944.1 | 577.0 | 3.37× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,582.5 | 1,359.0 | 3.37× faster |
| Output reuse: argmax | 8 × 3, float64 | 896.0 | 265.2 | 3.38× faster |
| variable-count repeat | 512 elements, int64, contiguous | 14,859.5 | 4,396.0 | 3.38× faster |
| hstack | 1,024 elements | 1,804.1 | 533.7 | 3.38× faster |
| Array protocol: reversed | 1,024 int64 elements | 26,479.6 | 7,815.4 | 3.39× faster |
| Output reuse: log10 | 512 × 3, float64 | 13,718.2 | 4,048.2 | 3.39× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 11,620.5 | 3,428.5 | 3.39× faster |
| eye | 32 × 32 | 1,451.9 | 428.1 | 3.39× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 12,672.0 | 3,729.5 | 3.40× faster |
| Array method: sum | 1,024 elements | 776.5 | 228.5 | 3.40× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 2,980.2 | 876.3 | 3.40× faster |
| nanmax | 1,024 elements, finite/NaN | 2,891.2 | 849.0 | 3.41× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 11,481.5 | 3,357.5 | 3.42× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,139.5 | 333.0 | 3.42× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,483.0 | 1,309.5 | 3.42× faster |
| linspace: retstep=True | 512 samples | 5,269.7 | 1,538.9 | 3.42× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,355.5 | 395.0 | 3.43× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,417.5 | 412.5 | 3.44× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 6,174.5 | 1,796.0 | 3.44× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 21,029.5 | 6,109.0 | 3.44× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 745.7 | 216.6 | 3.44× faster |
| Output reuse: degrees | 512 × 3, float64 | 2,441.9 | 709.0 | 3.44× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 1,124.6 | 326.4 | 3.45× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,605.0 | 1,336.5 | 3.45× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,461.0 | 1,294.5 | 3.45× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,882.5 | 1,415.0 | 3.45× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,601.5 | 1,330.5 | 3.46× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 6,174.0 | 1,782.5 | 3.46× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 3,415.5 | 985.5 | 3.47× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 5,021.0 | 1,448.0 | 3.47× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 2,516.0 | 725.5 | 3.47× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,894.0 | 1,409.0 | 3.47× faster |
| where(condition): 2d | 512 × 2 | 5,501.6 | 1,583.8 | 3.47× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,587.5 | 1,319.5 | 3.48× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,739.0 | 1,363.0 | 3.48× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,419.0 | 408.0 | 3.48× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,716.5 | 1,355.5 | 3.48× faster |
| trace | 1 × 3 | 1,000.7 | 287.4 | 3.48× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 3,037.2 | 871.5 | 3.49× faster |
| vector norm: ord=0, axis=0 | 512 elements | 3,197.6 | 916.7 | 3.49× faster |
| Output reuse: copysign | 8 × 3, float64 | 674.3 | 193.3 | 3.49× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 2,516.3 | 720.5 | 3.49× faster |
| in-place left shift | 1,024 elements | 1,211.0 | 346.5 | 3.49× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,225.0 | 350.5 | 3.50× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,484.0 | 1,282.5 | 3.50× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,870.0 | 1,392.0 | 3.50× faster |
| ravel multi index | 3 elements | 920.6 | 262.5 | 3.51× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 1,777.0 | 506.5 | 3.51× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,557.5 | 1,296.0 | 3.52× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,437.5 | 408.0 | 3.52× faster |
| Output reuse: minimum | 512 × 3, float64 | 1,418.0 | 402.4 | 3.52× faster |
| rollaxis | 16 × 64 | 613.8 | 174.1 | 3.53× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 19,675.5 | 5,580.0 | 3.53× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,919.5 | 1,393.0 | 3.53× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 11,808.0 | 3,343.5 | 3.53× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 4,953.5 | 1,400.0 | 3.54× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 13,181.0 | 3,725.0 | 3.54× faster |
| operator.left shift | 1,024 elements | 782.5 | 221.1 | 3.54× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 13,446.5 | 3,793.0 | 3.55× faster |
| rollaxis | 1 × 3 | 619.0 | 174.4 | 3.55× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,568.5 | 1,286.0 | 3.55× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 19,273.0 | 5,424.0 | 3.55× faster |
| Output reuse: cos | 512 × 3, float64 | 10,643.5 | 2,994.4 | 3.55× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,404.5 | 1,238.0 | 3.56× faster |
| Output reuse: maximum | 512 × 3, float64 | 1,428.0 | 401.1 | 3.56× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 4,977.5 | 1,398.0 | 3.56× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 10,905.0 | 3,059.5 | 3.56× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 3,722.1 | 1,044.2 | 3.56× faster |
| Array method: any | 3 elements | 1,166.1 | 327.0 | 3.57× faster |
| int64 | scalar 3 | 292.9 | 82.1 | 3.57× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,409.5 | 1,234.5 | 3.57× faster |
| intp | scalar 3 | 293.1 | 81.7 | 3.59× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 20,114.0 | 5,603.5 | 3.59× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 11,193.5 | 3,118.0 | 3.59× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 11,774.0 | 3,277.0 | 3.59× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 21,679.5 | 6,031.0 | 3.59× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 27,755.5 | 7,720.5 | 3.60× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,694.5 | 1,305.0 | 3.60× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 19,925.0 | 5,538.5 | 3.60× faster |
| int64 | scalar 1,024 | 293.2 | 81.5 | 3.60× faster |
| linalg.norm | 1,024 elements | 1,138.9 | 316.5 | 3.60× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 13,689.0 | 3,797.0 | 3.61× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 3,682.6 | 1,018.0 | 3.62× faster |
| sin out | 512 elements | 4,083.4 | 1,128.7 | 3.62× faster |
| amin | 1,024 elements | 1,449.4 | 400.3 | 3.62× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 3,707.0 | 1,022.7 | 3.62× faster |
| logical or | 1,024 elements | 1,630.7 | 449.8 | 3.63× faster |
| sin | 1,024 elements | 6,843.2 | 1,885.8 | 3.63× faster |
| intp | scalar 1,024 | 293.1 | 80.7 | 3.63× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 11,929.0 | 3,283.0 | 3.63× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 13,468.5 | 3,704.0 | 3.64× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,885.0 | 1,068.0 | 3.64× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 6,252.0 | 1,718.5 | 3.64× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,781.5 | 1,039.0 | 3.64× faster |
| Output reuse: take | 512 × 3, float64 | 3,423.5 | 938.5 | 3.65× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 6,447.0 | 1,765.5 | 3.65× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,673.0 | 1,553.5 | 3.65× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 12,220.0 | 3,345.0 | 3.65× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,600.0 | 1,256.5 | 3.66× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 22,211.5 | 6,062.5 | 3.66× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 3,772.2 | 1,029.1 | 3.67× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,652.0 | 1,268.0 | 3.67× faster |
| linspace: endpoint=False | 512 samples | 4,646.0 | 1,266.2 | 3.67× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 2,254.8 | 614.1 | 3.67× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,666.0 | 1,270.0 | 3.67× faster |
| outer | 1,024 elements | 11,418.0 | 3,102.2 | 3.68× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 1,998.3 | 542.8 | 3.68× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,655.5 | 1,536.0 | 3.68× faster |
| Arguments: fromiter count | 512 Python integers | 10,254.8 | 2,779.0 | 3.69× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,641.0 | 1,256.5 | 3.69× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,721.5 | 1,549.0 | 3.69× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,617.5 | 1,249.0 | 3.70× faster |
| integer operator.positive | 1,024 elements, int64 | 676.2 | 182.9 | 3.70× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 10,878.0 | 2,937.0 | 3.70× faster |
| Output reuse: minimum | 8 × 3, float64 | 702.2 | 189.4 | 3.71× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,032.5 | 1,086.5 | 3.71× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,662.5 | 1,256.0 | 3.71× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,777.0 | 1,555.0 | 3.72× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,714.0 | 1,536.5 | 3.72× faster |
| stack | 3 elements | 1,813.5 | 487.6 | 3.72× faster |
| cos | 1,024 elements | 7,596.8 | 2,042.4 | 3.72× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 746.5 | 200.0 | 3.73× faster |
| Output reuse: sin | 512 × 3, float64 | 10,316.0 | 2,763.7 | 3.73× faster |
| isposinf | 1,024 elements | 2,318.9 | 621.2 | 3.73× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 11,185.5 | 2,986.5 | 3.75× faster |
| 2D vector addition | indexed row, tuple as right operand | 840.8 | 224.4 | 3.75× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,594.0 | 958.5 | 3.75× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 21,714.5 | 5,784.0 | 3.75× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 1,135.1 | 300.8 | 3.77× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 3,309.2 | 876.9 | 3.77× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 10,987.5 | 2,906.0 | 3.78× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 1,211.4 | 320.2 | 3.78× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,055.0 | 1,071.5 | 3.78× faster |
| argwhere | 1,024 elements | 5,198.3 | 1,373.6 | 3.78× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 821.8 | 216.9 | 3.79× faster |
| Output reuse: std | 512 × 3, float64 | 29,398.0 | 7,757.6 | 3.79× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,665.0 | 1,494.5 | 3.79× faster |
| Array protocol: iter | 1,024 int64 elements | 29,035.5 | 7,655.1 | 3.79× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 1,210.5 | 318.7 | 3.80× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,443.0 | 643.0 | 3.80× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,197.0 | 577.0 | 3.81× faster |
| 2D vector addition | indexed row, tuple as left operand | 839.2 | 219.9 | 3.82× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 19,884.0 | 5,207.5 | 3.82× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 5,140.5 | 1,344.0 | 3.82× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,390.5 | 1,670.0 | 3.83× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,299.0 | 599.5 | 3.83× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 840.0 | 219.0 | 3.84× faster |
| Output reuse: maximum | 8 × 3, float64 | 718.1 | 187.2 | 3.84× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,343.5 | 610.5 | 3.84× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 12,703.5 | 3,300.5 | 3.85× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,033.5 | 1,047.0 | 3.85× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,428.0 | 630.0 | 3.85× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,867.0 | 1,261.5 | 3.86× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,489.5 | 645.0 | 3.86× faster |
| Output reuse: copysign | 512 × 3, float64 | 1,899.0 | 491.3 | 3.87× faster |
| 3D vector addition | indexed row, tuple as right operand | 874.2 | 226.0 | 3.87× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 4,988.5 | 1,289.0 | 3.87× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 12,623.0 | 3,261.5 | 3.87× faster |
| Arguments: index tuple | 512 × 3, float64 | 1,621.3 | 418.8 | 3.87× faster |
| expand dims | 3 elements | 1,250.6 | 323.0 | 3.87× faster |
| expand dims | 1,024 elements | 1,260.0 | 325.1 | 3.88× faster |
| Output reuse: tan | 512 × 3, float64 | 11,235.0 | 2,898.2 | 3.88× faster |
| fromiter | 1,024 elements | 19,883.6 | 5,120.6 | 3.88× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 844.6 | 217.4 | 3.89× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 851.0 | 219.0 | 3.89× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,341.5 | 602.5 | 3.89× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 12,758.0 | 3,280.0 | 3.89× faster |
| fabs | 1,024 elements | 1,781.3 | 457.8 | 3.89× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,382.5 | 610.0 | 3.91× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,652.0 | 1,445.0 | 3.91× faster |
| Arguments: index tuple | 8 × 3, float64 | 1,631.0 | 416.6 | 3.92× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,285.0 | 583.5 | 3.92× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 5,071.5 | 1,294.0 | 3.92× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,311.5 | 589.5 | 3.92× faster |
| Output reuse: positive | 512 × 3, float64 | 1,045.2 | 266.4 | 3.92× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,436.5 | 621.0 | 3.92× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,225.0 | 1,586.0 | 3.92× faster |
| Arguments: searchsorted right | 8 elements | 954.6 | 242.7 | 3.93× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,400.5 | 610.0 | 3.94× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,164.5 | 550.0 | 3.94× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 5,120.5 | 1,301.0 | 3.94× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 11,292.5 | 2,866.5 | 3.94× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,322.5 | 589.5 | 3.94× faster |
| bincount | 1,024 elements | 1,275.0 | 323.2 | 3.94× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 870.1 | 220.3 | 3.95× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 871.8 | 220.6 | 3.95× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,259.0 | 571.5 | 3.95× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 6,923.0 | 1,750.0 | 3.96× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 12,937.0 | 3,270.0 | 3.96× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,416.5 | 610.5 | 3.96× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 875.3 | 221.1 | 3.96× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,014.5 | 1,266.5 | 3.96× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 5,018.5 | 1,267.5 | 3.96× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 863.2 | 218.0 | 3.96× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,466.0 | 622.5 | 3.96× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,159.0 | 1,049.5 | 3.96× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,370.0 | 597.5 | 3.97× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,325.5 | 586.0 | 3.97× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 5,458.5 | 1,374.5 | 3.97× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,981.0 | 1,254.0 | 3.97× faster |
| broadcast shapes | 3 elements | 1,092.1 | 274.9 | 3.97× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 834.0 | 209.9 | 3.97× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,501.5 | 629.5 | 3.97× faster |
| identity | 2 × 2 | 1,410.8 | 354.8 | 3.98× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 883.3 | 222.1 | 3.98× faster |
| clip | 1,024 elements | 2,250.9 | 565.4 | 3.98× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 5,504.5 | 1,382.5 | 3.98× faster |
| 3D vector addition | indexed row, tuple as left operand | 883.5 | 221.8 | 3.98× faster |
| Arguments: full like shape | 8 × 3, float64 | 1,164.8 | 292.4 | 3.98× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 881.4 | 221.0 | 3.99× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,221.5 | 1,309.0 | 3.99× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 21,360.5 | 5,352.5 | 3.99× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,311.5 | 328.5 | 3.99× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,426.0 | 607.5 | 3.99× faster |
| broadcast shapes | 1,024 elements | 1,100.2 | 275.4 | 3.99× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,288.5 | 322.5 | 4.00× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,344.5 | 586.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,380.0 | 593.5 | 4.01× faster |
| Output reuse: not equal | 8 × 3, float64 | 667.7 | 166.5 | 4.01× faster |
| Output reuse: var | 512 × 3, float64 | 28,320.4 | 7,041.9 | 4.02× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 1,546.0 | 384.0 | 4.03× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,395.0 | 594.5 | 4.03× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,108.5 | 1,266.0 | 4.04× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,734.0 | 429.5 | 4.04× faster |
| Output reuse: argmin | 512 × 3, float64 | 4,003.1 | 991.4 | 4.04× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,197.5 | 1,286.0 | 4.04× faster |
| full like | 3 elements | 854.4 | 211.1 | 4.05× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,348.0 | 580.0 | 4.05× faster |
| Output reuse: equal | 8 × 3, float64 | 672.9 | 166.1 | 4.05× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,435.0 | 354.0 | 4.05× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,200.0 | 542.0 | 4.06× faster |
| Output reuse: less | 8 × 3, float64 | 674.2 | 166.0 | 4.06× faster |
| Array protocol: iter | 3 int64 elements | 570.2 | 140.3 | 4.06× faster |
| Arguments: ones like shape | 8 × 3, float64 | 1,163.2 | 286.2 | 4.06× faster |
| Output reuse: less equal | 8 × 3, float64 | 686.1 | 168.6 | 4.07× faster |
| identity | 32 × 32 | 1,842.8 | 452.8 | 4.07× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 5,040.5 | 1,236.0 | 4.08× faster |
| amax | 1,024 elements | 1,437.7 | 352.5 | 4.08× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 3,940.0 | 966.0 | 4.08× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 7,229.5 | 1,772.0 | 4.08× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,083.0 | 510.0 | 4.08× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,193.5 | 535.5 | 4.10× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 2,255.0 | 550.0 | 4.10× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 2,203.0 | 536.5 | 4.11× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 21,010.5 | 5,111.0 | 4.11× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,713.0 | 901.5 | 4.12× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 21,236.0 | 5,149.5 | 4.12× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,395.5 | 580.5 | 4.13× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,165.5 | 524.5 | 4.13× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 21,149.0 | 5,121.0 | 4.13× faster |
| Output reuse: logical not | 512 × 3, float64 | 1,518.2 | 367.4 | 4.13× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,301.0 | 556.5 | 4.13× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 9,773.8 | 2,358.9 | 4.14× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,717.5 | 1,379.5 | 4.14× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 21,548.5 | 5,194.5 | 4.15× faster |
| Output reuse: greater | 8 × 3, float64 | 688.6 | 165.9 | 4.15× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 21,509.5 | 5,177.5 | 4.15× faster |
| tan | 1,024 elements | 8,187.4 | 1,970.3 | 4.16× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,216.0 | 292.5 | 4.16× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 3,276.5 | 788.0 | 4.16× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,314.0 | 556.5 | 4.16× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 20,942.5 | 5,029.0 | 4.16× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,340.5 | 561.5 | 4.17× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 21,462.5 | 5,147.0 | 4.17× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,377.0 | 330.0 | 4.17× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 4,202.0 | 1,004.5 | 4.18× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,234.5 | 295.0 | 4.18× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 1,088.5 | 260.0 | 4.19× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 21,309.0 | 5,089.5 | 4.19× faster |
| full | 3 elements | 704.0 | 167.8 | 4.20× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,538.0 | 366.5 | 4.20× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,274.0 | 541.5 | 4.20× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 21,631.0 | 5,148.0 | 4.20× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,450.5 | 345.0 | 4.20× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 22,349.5 | 5,303.0 | 4.21× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 21,212.0 | 5,033.0 | 4.21× faster |
| repeat | 3 elements | 820.5 | 194.4 | 4.22× faster |
| Output reuse: greater equal | 8 × 3, float64 | 703.4 | 166.5 | 4.22× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 21,922.5 | 5,186.0 | 4.23× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 21,856.0 | 5,168.0 | 4.23× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,428.5 | 337.5 | 4.23× faster |
| positive | 1,024 elements | 841.3 | 198.7 | 4.23× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,253.5 | 532.0 | 4.24× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 4,274.0 | 1,008.5 | 4.24× faster |
| Array method: any | 1,024 elements | 1,409.5 | 332.4 | 4.24× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,570.5 | 606.0 | 4.24× faster |
| Output reuse: sum | 512 × 3, float64 | 8,904.0 | 2,098.3 | 4.24× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 897.6 | 211.3 | 4.25× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,484.5 | 349.0 | 4.25× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 5,416.5 | 1,272.0 | 4.26× faster |
| meshgrid | two 32-element vectors | 11,557.7 | 2,709.9 | 4.26× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 2,429.0 | 568.5 | 4.27× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 22,311.0 | 5,217.5 | 4.28× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,111.0 | 259.5 | 4.28× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 4,991.5 | 1,165.0 | 4.28× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,635.0 | 614.5 | 4.29× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,459.5 | 1,272.5 | 4.29× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,235.5 | 521.0 | 4.29× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,519.5 | 585.5 | 4.30× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,528.5 | 1,052.0 | 4.30× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,133.5 | 495.5 | 4.31× faster |
| broadcast to | 3 elements | 2,047.4 | 475.0 | 4.31× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,469.5 | 572.5 | 4.31× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 5,462.3 | 1,266.2 | 4.31× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 5,232.0 | 1,212.5 | 4.32× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,557.0 | 592.5 | 4.32× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 6,811.0 | 1,578.0 | 4.32× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 22,336.0 | 5,166.5 | 4.32× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 5,003.5 | 1,155.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,131.5 | 261.0 | 4.34× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,177.5 | 271.5 | 4.34× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,532.5 | 583.0 | 4.34× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,099.0 | 942.5 | 4.35× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 5,101.5 | 1,171.5 | 4.35× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,369.0 | 543.5 | 4.36× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 3,077.9 | 705.7 | 4.36× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 5,144.5 | 1,178.5 | 4.37× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,480.5 | 568.0 | 4.37× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,527.5 | 578.5 | 4.37× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 5,330.0 | 1,218.0 | 4.38× faster |
| broadcast to | 1,024 elements | 2,070.2 | 472.4 | 4.38× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,439.5 | 328.0 | 4.39× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,435.0 | 554.5 | 4.39× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,491.5 | 339.5 | 4.39× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,379.0 | 541.5 | 4.39× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,293.5 | 521.5 | 4.40× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 895.0 | 203.5 | 4.40× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,127.5 | 255.5 | 4.41× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,474.5 | 333.5 | 4.42× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,387.0 | 539.0 | 4.43× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,760.5 | 1,298.5 | 4.44× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,596.5 | 584.5 | 4.44× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,738.0 | 1,066.5 | 4.44× faster |
| array | 1,024 elements | 29,480.9 | 6,632.3 | 4.45× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 1,167.0 | 262.5 | 4.45× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,527.5 | 568.5 | 4.45× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,593.5 | 583.0 | 4.45× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,403.5 | 540.0 | 4.45× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,297.0 | 516.0 | 4.45× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,398.0 | 314.0 | 4.45× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,527.5 | 567.0 | 4.46× faster |
| integer pow | 1,024 elements, int64 | 2,367.6 | 531.1 | 4.46× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,467.5 | 329.0 | 4.46× faster |
| Output reuse: right shift | 8 × 3, int64 | 766.2 | 171.7 | 4.46× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 5,601.5 | 1,254.0 | 4.47× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,279.0 | 510.0 | 4.47× faster |
| determinant | 32 × 32 | 9,640.6 | 2,155.4 | 4.47× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,445.0 | 546.5 | 4.47× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,280.5 | 509.5 | 4.48× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,482.5 | 331.0 | 4.48× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,180.5 | 486.0 | 4.49× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,419.0 | 539.0 | 4.49× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 5,670.0 | 1,262.5 | 4.49× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,435.0 | 542.0 | 4.49× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 5,459.5 | 1,214.5 | 4.50× faster |
| interp | 1,024 elements | 7,286.2 | 1,620.2 | 4.50× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,116.5 | 248.0 | 4.50× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,433.0 | 540.0 | 4.51× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,435.5 | 540.5 | 4.51× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 2,936.2 | 649.9 | 4.52× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,267.0 | 501.5 | 4.52× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,421.0 | 535.5 | 4.52× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,516.5 | 556.5 | 4.52× faster |
| around | 1,024 elements | 1,454.8 | 321.7 | 4.52× faster |
| integer power | 1,024 elements, int64 | 2,397.3 | 529.8 | 4.52× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 857.0 | 189.0 | 4.53× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,399.0 | 308.5 | 4.53× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,462.5 | 322.0 | 4.54× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,173.0 | 478.0 | 4.55× faster |
| linalg.det | 32 × 32 | 9,678.9 | 2,128.4 | 4.55× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 2,512.0 | 552.3 | 4.55× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 1,164.5 | 256.0 | 4.55× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 3,417.8 | 750.8 | 4.55× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 860.5 | 189.0 | 4.55× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 2,921.7 | 641.7 | 4.55× faster |
| in-place bitwise xor | 1,024 elements | 1,157.5 | 254.0 | 4.56× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,112.0 | 901.0 | 4.56× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,432.0 | 532.5 | 4.57× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 1,135.0 | 248.5 | 4.57× faster |
| Output reuse: remainder | 512 × 3, float64 | 12,115.9 | 2,650.9 | 4.57× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,885.7 | 412.5 | 4.57× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,918.5 | 857.0 | 4.57× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,575.0 | 563.0 | 4.57× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,321.5 | 507.5 | 4.57× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 5,324.0 | 1,161.5 | 4.58× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,447.0 | 533.5 | 4.59× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 5,406.0 | 1,178.5 | 4.59× faster |
| vecdot | 3 elements | 711.6 | 155.1 | 4.59× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,615.5 | 570.0 | 4.59× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,571.5 | 560.0 | 4.59× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 975.0 | 212.0 | 4.60× faster |
| Arguments: std dtype | 512 × 3, float64 | 29,549.2 | 6,424.1 | 4.60× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 2,218.5 | 481.5 | 4.61× faster |
| in-place bitwise and | 1,024 elements | 1,195.0 | 259.0 | 4.61× faster |
| 2D vector addition | existing row, tuple as right operand | 701.4 | 152.0 | 4.61× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 6,361.5 | 1,378.0 | 4.62× faster |
| round | 1,024 elements | 1,282.3 | 277.7 | 4.62× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,937.0 | 852.5 | 4.62× faster |
| nonzero | 1,024 elements | 2,922.9 | 632.6 | 4.62× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 5,067.0 | 1,096.5 | 4.62× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 27,143.0 | 5,860.0 | 4.63× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,202.0 | 259.5 | 4.63× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,906.0 | 411.4 | 4.63× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 3,574.5 | 770.3 | 4.64× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 5,065.5 | 1,091.0 | 4.64× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 2,192.0 | 472.0 | 4.64× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,453.0 | 528.0 | 4.65× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,099.0 | 236.5 | 4.65× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 4,300.0 | 925.0 | 4.65× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,407.0 | 517.5 | 4.65× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,340.0 | 503.0 | 4.65× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,330.0 | 500.5 | 4.66× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 2,517.0 | 540.0 | 4.66× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 5,382.5 | 1,154.5 | 4.66× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 5,401.5 | 1,158.5 | 4.66× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 5,245.0 | 1,124.0 | 4.67× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 4,173.5 | 894.0 | 4.67× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 6,003.5 | 1,286.0 | 4.67× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 763.9 | 163.5 | 4.67× faster |
| Arguments: std ddof | 512 × 3, float64 | 29,952.4 | 6,402.0 | 4.68× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 764.3 | 163.3 | 4.68× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 4,332.0 | 925.5 | 4.68× faster |
| Output reuse: fabs | 512 × 3, float64 | 2,448.8 | 523.1 | 4.68× faster |
| where | 3 elements | 814.1 | 173.8 | 4.68× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,443.5 | 521.5 | 4.69× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 884.0 | 188.5 | 4.69× faster |
| integer operator.power | 1,024 elements, int64 | 2,454.7 | 523.4 | 4.69× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 766.0 | 163.3 | 4.69× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,394.5 | 297.0 | 4.70× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 1,089.5 | 232.0 | 4.70× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,214.0 | 258.5 | 4.70× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 27,590.0 | 5,872.5 | 4.70× faster |
| Arguments: std correction | 512 × 3, float64 | 29,658.6 | 6,311.5 | 4.70× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,115.5 | 237.0 | 4.71× faster |
| Output reuse: left shift | 8 × 3, int64 | 767.7 | 163.1 | 4.71× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 5,177.0 | 1,098.5 | 4.71× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,367.0 | 290.0 | 4.71× faster |
| Arguments: var correction | 512 × 3, float64 | 28,869.5 | 6,120.5 | 4.72× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,462.5 | 521.5 | 4.72× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,664.5 | 987.5 | 4.72× faster |
| flatnonzero | 1,024 elements | 3,438.3 | 726.9 | 4.73× faster |
| Arguments: var dtype | 512 × 3, float64 | 28,673.6 | 6,061.2 | 4.73× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,333.0 | 493.0 | 4.73× faster |
| Arguments: var ddof | 512 × 3, float64 | 28,971.4 | 6,119.5 | 4.73× faster |
| 3D vector addition | existing row, tuple as right operand | 736.4 | 155.3 | 4.74× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,513.5 | 530.0 | 4.74× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,468.0 | 941.0 | 4.75× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 26,221.5 | 5,515.5 | 4.75× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,566.5 | 960.0 | 4.76× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 967.0 | 203.0 | 4.76× faster |
| matmul | 3 elements | 777.5 | 162.9 | 4.77× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 10,038.4 | 2,101.9 | 4.78× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,163.5 | 243.5 | 4.78× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,650.0 | 554.5 | 4.78× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,613.5 | 546.5 | 4.78× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 704.2 | 147.2 | 4.78× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 26,307.0 | 5,491.5 | 4.79× faster |
| in-place bitwise or | 1,024 elements | 1,209.0 | 251.5 | 4.81× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,393.0 | 497.5 | 4.81× faster |
| count nonzero | 1,024 elements | 785.4 | 163.2 | 4.81× faster |
| Output reuse: logical xor | 512 × 3, float64 | 2,038.4 | 423.3 | 4.82× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 5,170.0 | 1,073.0 | 4.82× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 688.6 | 142.9 | 4.82× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 5,133.0 | 1,064.5 | 4.82× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,400.0 | 497.5 | 4.82× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,119.5 | 232.0 | 4.83× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 3,460.5 | 717.0 | 4.83× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 700.2 | 145.0 | 4.83× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,268.5 | 469.5 | 4.83× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,344.0 | 278.0 | 4.83× faster |
| Arguments: diff order axis | 8 × 3, float64 | 4,033.8 | 834.2 | 4.84× faster |
| 2D vector addition | existing row, tuple as left operand | 700.8 | 144.9 | 4.84× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,534.0 | 523.5 | 4.84× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,384.5 | 492.0 | 4.85× faster |
| interp.unordered | 1,024 elements | 61,236.7 | 12,582.7 | 4.87× faster |
| unique: return index | 512 elements | 14,748.8 | 3,009.0 | 4.90× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,214.5 | 247.0 | 4.92× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,470.5 | 500.5 | 4.94× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,368.5 | 479.5 | 4.94× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 722.6 | 146.1 | 4.95× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 742.6 | 150.0 | 4.95× faster |
| repeat | 1,024 elements | 2,808.2 | 567.0 | 4.95× faster |
| 2D vector subtraction | existing row, tuple as right operand | 699.4 | 141.2 | 4.95× faster |
| 2D vector subtraction | existing row, tuple as left operand | 710.2 | 143.3 | 4.96× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,482.0 | 500.5 | 4.96× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 993.5 | 200.2 | 4.96× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,238.5 | 450.5 | 4.97× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 6,462.5 | 1,300.0 | 4.97× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,342.5 | 471.0 | 4.97× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 683.9 | 137.3 | 4.98× faster |
| Array protocol: repr | 1,024 int64 elements | 29,719.3 | 5,966.4 | 4.98× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 739.4 | 148.4 | 4.98× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,519.5 | 505.5 | 4.98× faster |
| 3D vector addition | existing row, tuple as left operand | 738.2 | 148.0 | 4.99× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 13,468.3 | 2,696.6 | 4.99× faster |
| outer | 3 elements | 1,751.3 | 349.9 | 5.01× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 18,252.1 | 3,639.4 | 5.02× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,490.5 | 496.0 | 5.02× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,301.0 | 458.0 | 5.02× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 3,589.4 | 714.4 | 5.02× faster |
| Output reuse: stack | 512 × 3, float64 | 7,142.4 | 1,418.9 | 5.03× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,540.5 | 504.0 | 5.04× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 4,774.0 | 946.0 | 5.05× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 5,878.0 | 1,163.0 | 5.05× faster |
| Arguments: array split axis | 512 × 3, float64 | 5,262.7 | 1,041.0 | 5.06× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,427.0 | 480.0 | 5.06× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,735.5 | 935.5 | 5.06× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,491.0 | 492.0 | 5.06× faster |
| meshgrid | two 3-element vectors | 10,217.1 | 2,016.6 | 5.07× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,314.5 | 456.0 | 5.08× faster |
| 3D vector subtraction | existing row, tuple as right operand | 739.9 | 145.7 | 5.08× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,833.2 | 557.7 | 5.08× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 2,414.0 | 475.0 | 5.08× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,391.5 | 470.5 | 5.08× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,707.0 | 925.5 | 5.09× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 5,824.5 | 1,143.0 | 5.10× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,291.5 | 449.5 | 5.10× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,551.0 | 500.0 | 5.10× faster |
| Arguments: array split axis | 8 × 3, float64 | 5,304.3 | 1,038.1 | 5.11× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,301.0 | 450.0 | 5.11× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,407.5 | 470.5 | 5.12× faster |
| Output reuse: cumprod | 512 × 3, float64 | 8,751.5 | 1,707.6 | 5.13× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 722.6 | 140.9 | 5.13× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,299.5 | 448.0 | 5.13× faster |
| Arguments: index memoryview | 512 × 3, float64 | 8,038.1 | 1,565.3 | 5.14× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,825.0 | 1,134.0 | 5.14× faster |
| Array method: mean | 1,024 elements | 2,252.0 | 437.9 | 5.14× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,350.5 | 456.0 | 5.15× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 2,186.0 | 424.0 | 5.16× faster |
| split | 1,024 elements | 6,379.2 | 1,235.4 | 5.16× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,289.5 | 442.5 | 5.17× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,447.0 | 472.0 | 5.18× faster |
| array split | 1,024 elements | 5,886.3 | 1,133.8 | 5.19× faster |
| 3D vector subtraction | existing row, tuple as left operand | 765.4 | 147.4 | 5.19× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,591.5 | 498.0 | 5.20× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,218.0 | 426.0 | 5.21× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,069.5 | 973.0 | 5.21× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,598.5 | 881.5 | 5.22× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,295.5 | 439.5 | 5.22× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,515.0 | 481.5 | 5.22× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,079.0 | 971.5 | 5.23× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 4,945.0 | 945.5 | 5.23× faster |
| prod | 1,024 elements | 2,411.9 | 460.9 | 5.23× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,410.0 | 459.5 | 5.24× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,832.5 | 1,111.0 | 5.25× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,312.5 | 439.5 | 5.26× faster |
| Arguments: prod dtype | 8 × 3, float64 | 2,292.6 | 435.5 | 5.26× faster |
| searchsorted | 3 elements | 883.2 | 167.6 | 5.27× faster |
| zeros like: dtype=bool | 8 elements | 1,055.8 | 200.1 | 5.28× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,667.0 | 884.5 | 5.28× faster |
| Output reuse: mean | 512 × 3, float64 | 11,247.1 | 2,129.0 | 5.28× faster |
| linspace | 1,024 elements | 5,291.8 | 999.5 | 5.29× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,230.0 | 421.0 | 5.30× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,619.5 | 494.5 | 5.30× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,607.5 | 492.0 | 5.30× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,321.5 | 437.5 | 5.31× faster |
| arctan2 | 1,024 elements | 16,697.5 | 3,145.2 | 5.31× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 41,348.0 | 7,758.5 | 5.33× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,426.0 | 454.5 | 5.34× faster |
| integer operator.matmul | 3 elements, int64 | 757.7 | 141.9 | 5.34× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,393.5 | 448.0 | 5.34× faster |
| Array method: sum | 3 elements | 547.1 | 102.3 | 5.35× faster |
| array split | 3 elements | 5,036.5 | 940.0 | 5.36× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,543.0 | 474.5 | 5.36× faster |
| sinh | 1,024 elements | 13,929.9 | 2,588.6 | 5.38× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,314.5 | 429.5 | 5.39× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 9,638.7 | 1,786.0 | 5.40× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 4,391.5 | 813.0 | 5.40× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 4,669.5 | 863.5 | 5.41× faster |
| zeros like: dtype=int | 8 elements | 1,028.2 | 189.8 | 5.42× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,231.5 | 411.5 | 5.42× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 1,316.1 | 242.6 | 5.42× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 4,632.0 | 853.5 | 5.43× faster |
| split | 3 elements | 5,627.2 | 1,035.9 | 5.43× faster |
| sum function: out | 8 × 4 × 3, float64 | 2,700.9 | 495.4 | 5.45× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 4,403.5 | 805.5 | 5.47× faster |
| zeros like: dtype=float | 8 elements | 1,030.2 | 188.0 | 5.48× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 4,836.0 | 882.0 | 5.48× faster |
| Arguments: interp period | 8 elements | 9,246.9 | 1,679.3 | 5.51× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 6,943.5 | 1,260.0 | 5.51× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 40,777.5 | 7,325.0 | 5.57× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 4,106.2 | 733.0 | 5.60× faster |
| argsort | 3 elements, non-monotonic | 1,140.7 | 203.6 | 5.60× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 5,692.1 | 1,014.1 | 5.61× faster |
| Output reuse: argmax | 512 × 3, float64 | 4,926.9 | 877.3 | 5.62× faster |
| Array method: all | 3 elements | 994.5 | 176.6 | 5.63× faster |
| in-place left shift | 3 elements | 909.0 | 161.0 | 5.65× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 4,912.0 | 869.0 | 5.65× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,326.0 | 410.5 | 5.67× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 4,731.0 | 831.5 | 5.69× faster |
| Output reuse: sinh | 512 × 3, float64 | 21,090.8 | 3,689.8 | 5.72× faster |
| around | 3 elements | 1,019.6 | 177.7 | 5.74× faster |
| zeros like: dtype=bool | 512 elements | 1,148.3 | 200.0 | 5.74× faster |
| in-place bitwise and | 3 elements | 850.5 | 147.0 | 5.79× faster |
| Arguments: argsort descending | 512 × 3, float64 | 12,483.9 | 2,145.6 | 5.82× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 6,369.0 | 1,093.5 | 5.82× faster |
| Arguments: prod dtype | 512 × 3, float64 | 9,655.0 | 1,657.3 | 5.83× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 3,981.0 | 681.5 | 5.84× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 6,790.0 | 1,161.5 | 5.85× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 3,242.6 | 553.7 | 5.86× faster |
| Arguments: sort descending | 512 × 3, float64 | 11,762.4 | 2,006.0 | 5.86× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 6,815.5 | 1,161.0 | 5.87× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 6,281.5 | 1,068.0 | 5.88× faster |
| Output reuse: round | 8 × 3, float64 | 945.5 | 160.2 | 5.90× faster |
| interp.periodic | 3 elements | 8,851.5 | 1,493.4 | 5.93× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 4,974.5 | 832.5 | 5.98× faster |
| Output reuse: nansum | 512 × 3, float64 | 12,926.5 | 2,158.5 | 5.99× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 2,898.2 | 482.5 | 6.01× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 8,002.0 | 1,327.0 | 6.03× faster |
| Arguments: clip aliases | 8 × 3, float64 | 2,180.7 | 361.5 | 6.03× faster |
| argmin | 3 elements | 900.2 | 149.0 | 6.04× faster |
| zeros like: dtype=int | 512 elements | 1,331.3 | 220.2 | 6.05× faster |
| argmax | 3 elements | 926.0 | 151.9 | 6.10× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 8,181.0 | 1,341.0 | 6.10× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 3,762.0 | 615.5 | 6.11× faster |
| isclose | 1,024 elements | 17,251.5 | 2,815.3 | 6.13× faster |
| in-place bitwise xor | 3 elements | 884.0 | 144.0 | 6.14× faster |
| Output reuse: vecdot | 512 × 3, float64 | 4,779.6 | 778.1 | 6.14× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 4,334.5 | 705.0 | 6.15× faster |
| in-place right shift | 3 elements | 895.0 | 145.0 | 6.17× faster |
| in-place bitwise or | 3 elements | 883.5 | 143.0 | 6.18× faster |
| Output reuse: cumsum | 512 × 3, float64 | 8,615.4 | 1,393.2 | 6.18× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 2,690.4 | 434.5 | 6.19× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 7,982.5 | 1,287.0 | 6.20× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 3,646.5 | 587.5 | 6.21× faster |
| zeros like: dtype=float | 512 elements | 1,360.2 | 219.0 | 6.21× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 8,120.0 | 1,304.0 | 6.23× faster |
| hstack | 3 elements | 1,225.7 | 196.8 | 6.23× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 2,710.8 | 435.2 | 6.23× faster |
| Array method: mean | 3 elements | 1,912.6 | 306.7 | 6.24× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 8,505.5 | 1,363.0 | 6.24× faster |
| 2D vector cross product | pre-existing rows | 444.0 | 70.8 | 6.27× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 9,056.6 | 1,443.7 | 6.27× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 8,565.0 | 1,365.0 | 6.27× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 3,693.0 | 588.5 | 6.28× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 2,225.5 | 353.0 | 6.30× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 6,936.0 | 1,100.0 | 6.31× faster |
| operator.matmul | 3 elements | 799.3 | 126.6 | 6.31× faster |
| inner | 3 elements | 744.2 | 117.8 | 6.32× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 6,777.5 | 1,066.0 | 6.36× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 8,325.5 | 1,309.0 | 6.36× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 2,443.5 | 384.0 | 6.36× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 8,404.5 | 1,316.5 | 6.38× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 67,617.2 | 10,577.1 | 6.39× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 6,205.1 | 964.6 | 6.43× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 68,016.7 | 10,552.8 | 6.45× faster |
| Output reuse: ptp | 512 × 3, float64 | 36,908.5 | 5,719.7 | 6.45× faster |
| sum | 1,024 elements | 1,525.0 | 236.2 | 6.46× faster |
| in-place mod | 3 elements | 916.5 | 141.5 | 6.48× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,752.7 | 270.2 | 6.49× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 26,999.0 | 4,141.7 | 6.52× faster |
| ones like | 3 elements | 1,065.3 | 162.9 | 6.54× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 5,183.5 | 780.8 | 6.64× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,798.0 | 418.0 | 6.69× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,587.5 | 386.0 | 6.70× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 4,257.1 | 629.0 | 6.77× faster |
| ravel multi index | 1,024 elements | 5,750.9 | 848.1 | 6.78× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 2,469.5 | 363.0 | 6.80× faster |
| round | 3 elements | 912.5 | 133.9 | 6.81× faster |
| ptp | 3 elements | 2,063.4 | 301.7 | 6.84× faster |
| tile | 1,024 elements | 2,987.9 | 436.4 | 6.85× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,336.0 | 340.5 | 6.86× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,851.9 | 269.6 | 6.87× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,434.0 | 354.0 | 6.88× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,533.5 | 367.5 | 6.89× faster |
| remainder | 1,024 elements | 8,133.6 | 1,176.4 | 6.91× faster |
| Output reuse: sum | 8 × 3, float64 | 1,868.2 | 269.0 | 6.94× faster |
| zeros like | 1,024 elements | 1,272.6 | 183.2 | 6.95× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,313.5 | 332.5 | 6.96× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,353.5 | 336.5 | 6.99× faster |
| ones | 3 elements | 782.8 | 111.9 | 7.00× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 61,544.5 | 8,731.2 | 7.05× faster |
| mean method: out | 8 × 4 × 3, float64 | 4,293.9 | 609.0 | 7.05× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,365.5 | 334.5 | 7.07× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 7,798.5 | 1,099.0 | 7.10× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 17,795.5 | 2,507.5 | 7.10× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 8,075.0 | 1,135.5 | 7.11× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 2,930.0 | 411.0 | 7.13× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,777.3 | 248.8 | 7.14× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 7,739.0 | 1,076.5 | 7.19× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,895.0 | 402.0 | 7.20× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,281.5 | 316.5 | 7.21× faster |
| mod | 1,024 elements | 8,483.6 | 1,164.9 | 7.28× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,477.2 | 202.4 | 7.30× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 62,616.6 | 8,564.7 | 7.31× faster |
| Output reuse: take | 8 × 3, float64 | 1,480.7 | 201.7 | 7.34× faster |
| indices | 2 × 2 | 2,286.0 | 311.0 | 7.35× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 4,454.1 | 605.6 | 7.35× faster |
| cumsum | 3 elements | 1,341.2 | 182.0 | 7.37× faster |
| clip | 3 elements | 1,706.1 | 231.3 | 7.38× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,172.5 | 294.0 | 7.39× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,392.0 | 323.0 | 7.41× faster |
| zeros like | 3 elements | 908.8 | 122.3 | 7.43× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,348.5 | 315.0 | 7.46× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 4,426.0 | 588.8 | 7.52× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 11,600.5 | 1,541.0 | 7.53× faster |
| Output reuse: prod | 8 × 3, float64 | 1,832.7 | 242.4 | 7.56× faster |
| random.uniform | 3 elements | 1,716.1 | 226.8 | 7.57× faster |
| Output reuse: logical and | 512 × 3, float64 | 3,552.7 | 467.7 | 7.60× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,275.0 | 299.0 | 7.61× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,265.0 | 297.0 | 7.63× faster |
| Output reuse: logical and | 8 × 3, float64 | 1,679.8 | 219.6 | 7.65× faster |
| Output reuse: amin | 8 × 3, float64 | 2,100.0 | 273.9 | 7.67× faster |
| Arguments: unique options | 512 elements | 32,151.9 | 4,177.3 | 7.70× faster |
| 2D vector dot product | pre-existing rows | 538.9 | 70.0 | 7.70× faster |
| dot | 3 elements | 538.7 | 69.5 | 7.75× faster |
| diagflat | 32 elements | 4,151.8 | 534.8 | 7.76× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,906.5 | 374.0 | 7.77× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,491.5 | 318.5 | 7.82× faster |
| Output reuse: logical xor | 8 × 3, float64 | 1,665.8 | 211.6 | 7.87× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 4,849.4 | 615.7 | 7.88× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 21,729.0 | 2,757.0 | 7.88× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,273.0 | 288.0 | 7.89× faster |
| var | 1,024 elements | 10,445.1 | 1,323.4 | 7.89× faster |
| Output reuse: amax | 8 × 3, float64 | 2,097.7 | 265.0 | 7.92× faster |
| Output reuse: amax | 512 × 3, float64 | 18,838.4 | 2,370.9 | 7.95× faster |
| 3D vector dot product | pre-existing rows | 543.7 | 68.3 | 7.96× faster |
| Output reuse: all | 8 × 3, float64 | 1,918.4 | 240.6 | 7.97× faster |
| Output reuse: amin | 512 × 3, float64 | 18,784.6 | 2,344.6 | 8.01× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,401.0 | 298.5 | 8.04× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 26,682.5 | 3,314.5 | 8.05× faster |
| unique: return index, return counts, return inverse | 512 elements | 32,645.1 | 4,033.7 | 8.09× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,149.0 | 264.5 | 8.12× faster |
| std | 1,024 elements | 11,237.0 | 1,371.9 | 8.19× faster |
| mean function: out | 8 × 4 × 3, float64 | 4,718.3 | 575.6 | 8.20× faster |
| isneginf | 3 elements | 1,277.1 | 154.6 | 8.26× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,444.5 | 174.7 | 8.27× faster |
| mean | 1,024 elements | 2,601.3 | 312.1 | 8.33× faster |
| operator.divmod | 1,024 elements | 10,243.7 | 1,228.6 | 8.34× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,163.0 | 259.0 | 8.35× faster |
| nansum | 1,024 elements, finite/NaN | 7,391.1 | 877.0 | 8.43× faster |
| any | 3 elements | 1,818.2 | 215.7 | 8.43× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 15,654.5 | 1,853.0 | 8.45× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,827.5 | 334.0 | 8.47× faster |
| Output reuse: any | 8 × 3, float64 | 1,998.0 | 236.0 | 8.47× faster |
| integer divmod | 1,024 elements, int64 | 10,239.6 | 1,208.9 | 8.47× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 8,805.3 | 1,038.5 | 8.48× faster |
| diagflat | 3 elements | 3,704.0 | 435.7 | 8.50× faster |
| sort | 1,024 elements, non-monotonic, repeated | 20,326.6 | 2,380.8 | 8.54× faster |
| Output reuse: logical or | 8 × 3, float64 | 1,629.8 | 190.0 | 8.58× faster |
| Output reuse: isneginf | 8 × 3, float64 | 1,256.6 | 146.2 | 8.60× faster |
| linspace: dtype=int64 | 8 samples | 5,705.5 | 660.1 | 8.64× faster |
| unique with inverse indices | 512 elements, int64, reversed | 29,021.0 | 3,336.0 | 8.70× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 25,740.2 | 2,957.6 | 8.70× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 4,964.6 | 569.7 | 8.71× faster |
| unique: return index | 8 elements | 4,904.7 | 562.1 | 8.73× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 15,384.5 | 1,750.5 | 8.79× faster |
| Arguments: index memoryview | 8 × 3, float64 | 1,646.9 | 186.9 | 8.81× faster |
| cumprod | 3 elements | 1,238.3 | 139.8 | 8.86× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 4,937.1 | 551.3 | 8.96× faster |
| 3D vector squared length | pre-existing rows | 590.2 | 65.8 | 8.97× faster |
| prod | 3 elements | 1,359.9 | 151.1 | 9.00× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 20,584.0 | 2,276.2 | 9.04× faster |
| determinant | 3 × 3 | 2,389.3 | 263.7 | 9.06× faster |
| squared length | 3 elements | 580.2 | 63.9 | 9.08× faster |
| linalg.det | 3 × 3 | 2,400.8 | 262.7 | 9.14× faster |
| 2D vector squared length | pre-existing rows | 586.4 | 63.9 | 9.18× faster |
| Output reuse: prod | 512 × 3, float64 | 8,610.3 | 937.8 | 9.18× faster |
| linspace: dtype=float64 | 8 samples | 4,853.0 | 523.1 | 9.28× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 20,141.9 | 2,169.9 | 9.28× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 28,364.5 | 3,034.0 | 9.35× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,894.1 | 202.2 | 9.37× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 20,472.8 | 2,184.3 | 9.37× faster |
| Arguments: sort descending | 8 × 3, float64 | 2,545.2 | 270.8 | 9.40× faster |
| Output reuse: all | 512 × 3, float64 | 8,436.5 | 892.9 | 9.45× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 5,719.7 | 600.3 | 9.53× faster |
| linspace: dtype=bool | 8 samples | 5,331.0 | 556.5 | 9.58× faster |
| Output reuse: nanmin | 512 × 3, float64 | 19,998.5 | 2,087.5 | 9.58× faster |
| Output reuse: nanmax | 512 × 3, float64 | 19,864.3 | 2,060.8 | 9.64× faster |
| linspace: endpoint=False | 8 samples | 3,888.9 | 391.4 | 9.94× faster |
| any | 1,024 elements | 2,155.2 | 215.4 | 10.01× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 12,470.0 | 1,218.0 | 10.24× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 12,373.0 | 1,200.0 | 10.31× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,810.4 | 175.3 | 10.33× faster |
| allclose | 1,024 elements | 19,431.5 | 1,875.2 | 10.36× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 12,298.5 | 1,175.5 | 10.46× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 13,182.5 | 1,256.5 | 10.49× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 2,056.5 | 193.8 | 10.61× faster |
| vector norm: ord=3, axis=0 | 8 elements | 3,686.8 | 346.6 | 10.64× faster |
| linspace: retstep=True | 8 samples | 4,519.9 | 422.3 | 10.70× faster |
| amin | 3 elements | 1,212.7 | 113.0 | 10.73× faster |
| isposinf | 3 elements | 1,657.4 | 154.2 | 10.75× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 3,710.7 | 344.1 | 10.78× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 12,424.5 | 1,147.5 | 10.83× faster |
| sum | 3 elements | 1,242.3 | 114.6 | 10.84× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,613.7 | 148.7 | 10.85× faster |
| Output reuse: nanmax | 8 × 3, float64 | 2,945.8 | 271.1 | 10.87× faster |
| amax | 3 elements | 1,221.8 | 112.3 | 10.88× faster |
| Output reuse: nanmin | 8 × 3, float64 | 2,915.7 | 267.6 | 10.90× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 13,314.5 | 1,206.0 | 11.04× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 15,350.5 | 1,378.5 | 11.14× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 15,388.0 | 1,377.0 | 11.18× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 13,008.0 | 1,140.0 | 11.41× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 6,444.4 | 564.0 | 11.43× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 2,928.7 | 256.2 | 11.43× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 13,185.5 | 1,143.0 | 11.54× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 17,693.4 | 1,523.5 | 11.61× faster |
| mean | 3 elements | 2,191.4 | 185.3 | 11.83× faster |
| nansum | 3 elements, finite/NaN | 3,522.8 | 294.4 | 11.97× faster |
| tile | 3 elements | 2,384.5 | 191.3 | 12.46× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 27,469.0 | 2,196.5 | 12.51× faster |
| integer remainder | 1,024 elements, int64 | 8,415.5 | 664.5 | 12.66× faster |
| unique with inverse indices | 512 elements, float64, reversed | 29,352.5 | 2,303.5 | 12.74× faster |
| integer mod | 1,024 elements, int64 | 8,507.1 | 661.7 | 12.86× faster |
| roll | 1,024 elements | 6,426.8 | 498.3 | 12.90× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 60,719.0 | 4,706.9 | 12.90× faster |
| linalg.norm | 3 elements | 1,042.6 | 80.8 | 12.90× faster |
| integer operator.remainder | 1,024 elements, int64 | 8,491.2 | 655.9 | 12.95× faster |
| integer floor divide | 1,024 elements, int64 | 8,317.3 | 641.4 | 12.97× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 60,749.6 | 4,656.7 | 13.05× faster |
| Output reuse: any | 512 × 3, float64 | 7,713.3 | 589.1 | 13.09× faster |
| 3D vector length (norm) | pre-existing rows | 1,063.5 | 80.9 | 13.15× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 61,747.4 | 4,670.2 | 13.22× faster |
| squared distance | 3 elements | 1,022.3 | 77.3 | 13.23× faster |
| random.seed | seed value | 1,374.6 | 103.6 | 13.27× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 4,822.0 | 361.5 | 13.34× faster |
| 2D vector length (norm) | pre-existing rows | 1,061.4 | 79.5 | 13.35× faster |
| 3D vector squared distance | pre-existing rows | 1,021.9 | 76.4 | 13.38× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 16,191.0 | 1,209.4 | 13.39× faster |
| distance | 3 elements | 1,539.3 | 114.9 | 13.40× faster |
| all | 3 elements | 1,696.7 | 126.3 | 13.43× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 63,276.8 | 4,708.3 | 13.44× faster |
| unique: axis=0, return counts | 512 × 2 | 195,041.6 | 14,486.0 | 13.46× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 63,614.0 | 4,720.5 | 13.48× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 63,367.7 | 4,684.9 | 13.53× faster |
| 3D vector distance | pre-existing rows | 1,575.5 | 116.3 | 13.55× faster |
| operator.floordiv | 1,024 elements | 8,381.3 | 618.4 | 13.55× faster |
| argwhere | 3 elements | 1,996.4 | 146.3 | 13.65× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 14,985.0 | 1,097.0 | 13.66× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 62,924.9 | 4,563.1 | 13.79× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 64,099.0 | 4,646.0 | 13.80× faster |
| 2D vector squared distance | pre-existing rows | 1,012.4 | 72.5 | 13.96× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 15,396.0 | 1,097.0 | 14.03× faster |
| 2D vector distance | pre-existing rows | 1,566.3 | 111.6 | 14.03× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 11,935.5 | 841.0 | 14.19× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 64,057.8 | 4,478.3 | 14.30× faster |
| unique: axis=0, return index | 512 × 2 | 206,157.9 | 14,395.9 | 14.32× faster |
| Output reuse: mean | 8 × 3, float64 | 3,955.3 | 275.6 | 14.35× faster |
| unravel index | 1,024 elements | 15,429.6 | 1,074.8 | 14.36× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 4,619.5 | 321.0 | 14.39× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 13,054.7 | 901.1 | 14.49× faster |
| Output reuse: logical or | 512 × 3, float64 | 2,896.6 | 199.9 | 14.49× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 272,734.2 | 18,781.9 | 14.52× faster |
| linspace: array endpoints, axis=1 | 512 samples | 23,205.5 | 1,596.4 | 14.54× faster |
| normalize | 3 elements | 1,738.0 | 119.0 | 14.61× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,685.5 | 385.0 | 14.77× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 11,915.5 | 797.0 | 14.95× faster |
| 3D vector normalization | pre-existing rows | 1,830.7 | 122.4 | 14.96× faster |
| vector norm: ord=0, axis=0 | 8 elements | 2,534.6 | 169.4 | 14.96× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 11,825.0 | 789.5 | 14.98× faster |
| random.randint | 3 elements | 4,080.7 | 271.1 | 15.05× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 68,729.5 | 4,555.1 | 15.09× faster |
| roll | 3 elements | 5,731.6 | 379.6 | 15.10× faster |
| 2D vector normalization | pre-existing rows | 1,826.1 | 120.7 | 15.13× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 28,708.0 | 1,887.0 | 15.21× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 69,090.8 | 4,537.5 | 15.23× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 28,715.5 | 1,874.0 | 15.32× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 228,651.6 | 14,868.7 | 15.38× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 11,784.0 | 757.0 | 15.57× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 3,872.5 | 246.0 | 15.74× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 72,442.8 | 4,601.1 | 15.74× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 12,531.5 | 795.5 | 15.75× faster |
| Output reuse: var | 8 × 3, float64 | 9,903.4 | 620.3 | 15.97× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 12,711.0 | 794.0 | 16.01× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 12,724.0 | 793.5 | 16.04× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 61,527.3 | 3,781.1 | 16.27× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 3,068.8 | 188.0 | 16.32× faster |
| linspace | 3 elements | 4,107.9 | 250.8 | 16.38× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,582.5 | 340.5 | 16.40× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 4,032.5 | 245.0 | 16.46× faster |
| mean method: out | 512 × 4 × 3, float64 | 61,126.0 | 3,713.7 | 16.46× faster |
| Output reuse: std | 8 × 3, float64 | 10,393.7 | 622.5 | 16.70× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 12,775.0 | 764.5 | 16.71× faster |
| mean function: out | 512 × 4 × 3, float64 | 62,450.0 | 3,729.3 | 16.75× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 62,603.2 | 3,681.6 | 17.00× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 4,262.5 | 245.5 | 17.36× faster |
| Output reuse: nansum | 8 × 3, float64 | 4,603.7 | 265.0 | 17.37× faster |
| unique | 1,024 elements | 10,281.0 | 590.1 | 17.42× faster |
| nanmin | 3 elements, finite/NaN | 2,435.1 | 135.2 | 18.01× faster |
| nanmax | 3 elements, finite/NaN | 2,445.6 | 135.4 | 18.06× faster |
| unique: return counts | 8 elements | 9,134.9 | 500.6 | 18.25× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 10,870.5 | 578.5 | 18.79× faster |
| Arguments: unique equal nan | 8 elements | 8,916.8 | 464.9 | 19.18× faster |
| sum function: out | 512 × 4 × 3, float64 | 59,172.7 | 3,053.5 | 19.38× faster |
| linspace: array endpoints, axis=1 | 8 samples | 14,937.2 | 769.7 | 19.41× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 11,253.0 | 567.0 | 19.85× faster |
| Arguments: var ddof | 8 × 3, float64 | 10,098.2 | 505.3 | 19.98× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 11,005.5 | 545.5 | 20.18× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 24,264.5 | 1,183.0 | 20.51× faster |
| Arguments: var correction | 8 × 3, float64 | 10,019.8 | 475.7 | 21.06× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 24,982.5 | 1,181.0 | 21.15× faster |
| Array protocol: contains | 3 int64 elements | 1,447.1 | 67.9 | 21.31× faster |
| Arguments: std ddof | 8 × 3, float64 | 10,472.5 | 489.5 | 21.39× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 11,362.5 | 512.0 | 22.19× faster |
| unique: return index, return counts, return inverse | 8 elements | 18,512.3 | 799.8 | 23.15× faster |
| Arguments: std correction | 8 × 3, float64 | 10,421.8 | 449.2 | 23.20× faster |
| Arguments: var dtype | 8 × 3, float64 | 10,163.4 | 430.7 | 23.60× faster |
| Arguments: unique options | 8 elements | 18,284.4 | 756.3 | 24.18× faster |
| Arguments: std dtype | 8 × 3, float64 | 10,669.8 | 439.1 | 24.30× faster |
| unique with inverse indices | 8 elements, int64, reversed | 12,937.5 | 527.5 | 24.53× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 13,111.5 | 518.0 | 25.31× faster |
| unique with inverse indices | 8 elements, float64, reversed | 14,265.0 | 541.0 | 26.37× faster |
| sum method: out | 512 × 4 × 3, float64 | 57,922.9 | 2,195.9 | 26.38× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 58,205.2 | 2,199.4 | 26.46× faster |
| unique | 3 elements | 7,317.0 | 275.9 | 26.52× faster |
| in-place mod | 1,024 elements | 9,071.5 | 332.0 | 27.32× faster |
| isclose | 3 elements | 13,690.4 | 498.1 | 27.49× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 14,519.5 | 521.5 | 27.84× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 59,350.4 | 2,131.4 | 27.85× faster |
| allclose | 3 elements | 15,579.6 | 351.5 | 44.32× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 41,543.6 | 887.5 | 46.81× faster |
| std | 3 elements | 9,696.5 | 204.2 | 47.49× faster |
| unique: axis=0, return index | 8 × 2 | 32,870.1 | 652.0 | 50.41× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 51,835.4 | 897.8 | 57.74× faster |
| var | 3 elements | 8,956.8 | 154.5 | 57.97× faster |
| unique: axis=0, return counts | 8 × 2 | 38,878.9 | 670.6 | 57.98× faster |
| cross | 3 elements | 14,963.2 | 128.6 | 116.35× faster |
| 3D vector cross product | pre-existing rows | 15,103.1 | 128.2 | 117.81× faster |
| Array protocol: repr | 3 int64 elements | 19,611.8 | 101.0 | 194.18× faster |
| coplanar | 4 points | 20,623.1 | 68.0 | 303.28× faster |
| coplanar | 1,024 points | 1,177,839.3 | 1,691.9 | 696.16× faster |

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
