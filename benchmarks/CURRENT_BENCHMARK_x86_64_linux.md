# nvarray full benchmark (x86_64, linux)

**2026-12-16 07:42 MST** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1992/1997**
Median nvarray vs NumPy: **3.21× faster** · Average nvarray vs NumPy: **5.11× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| asarray **NumPy wins** | 3 elements | 82.4 | 87.6 | 1.06× slower |
| asarray **NumPy wins** | 1,024 elements | 83.1 | 87.3 | 1.05× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 83.2 | 87.1 | 1.05× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 83.1 | 86.7 | 1.04× slower |
| Array protocol: len **NumPy wins** | 1,024 int64 elements | 46.7 | 46.9 | 1.00× slower |
| Output reuse: power | 512 × 3, float64 | 25,118.3 | 24,840.7 | 1.01× faster |
| Array method: tobytes | 1,024 elements | 212.2 | 200.7 | 1.06× faster |
| Array protocol: len | 3 int64 elements | 49.6 | 46.8 | 1.06× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 22,670.1 | 21,355.0 | 1.06× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 65,444.9 | 61,512.8 | 1.06× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 2,710.5 | 2,485.7 | 1.09× faster |
| divmod | 1,024 elements | 10,175.2 | 9,294.1 | 1.09× faster |
| Array method: tolist | 1,024 elements | 13,801.9 | 12,560.1 | 1.10× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 72,602.6 | 65,920.5 | 1.10× faster |
| Array method: tolist | 3 elements | 125.0 | 113.4 | 1.10× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 141.2 | 127.2 | 1.11× faster |
| Arguments: asarray copy | 8 × 3, float64 | 136.3 | 120.7 | 1.13× faster |
| Arguments: asarray copy | 512 × 3, float64 | 136.7 | 120.9 | 1.13× faster |
| floor divide | 1,024 elements | 9,018.3 | 7,874.6 | 1.15× faster |
| Arguments: array copy | 8 × 3, float64 | 139.4 | 121.2 | 1.15× faster |
| Array method: transpose | 3 elements | 235.6 | 204.2 | 1.15× faster |
| Arguments: array copy | 512 × 3, float64 | 139.8 | 121.0 | 1.16× faster |
| Array method: reshape | 1,024 elements | 206.9 | 178.4 | 1.16× faster |
| Array protocol: reversed | 3 int64 elements | 288.1 | 248.2 | 1.16× faster |
| Array method: transpose | 1,024 elements | 238.8 | 202.3 | 1.18× faster |
| Array method: tolist.rows | 3 × 3 float64 | 179.3 | 149.6 | 1.20× faster |
| integer maximum | 1,024 elements, int64 | 693.4 | 578.3 | 1.20× faster |
| trunc | 3 elements | 377.7 | 314.7 | 1.20× faster |
| Array method: tobytes | 3 elements | 107.1 | 88.0 | 1.22× faster |
| integer minimum | 1,024 elements, int64 | 705.7 | 577.7 | 1.22× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 3,101.7 | 2,486.1 | 1.25× faster |
| Output reuse: sqrt | 512 × 3, float64 | 1,582.1 | 1,262.6 | 1.25× faster |
| floor divide | 3 elements | 391.6 | 311.6 | 1.26× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 65,287.3 | 51,893.8 | 1.26× faster |
| vector norm: ord=3, axis=0 | 512 elements | 12,479.5 | 9,759.2 | 1.28× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 58,421.5 | 45,569.9 | 1.28× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 12,462.5 | 9,571.4 | 1.30× faster |
| Array method: reshape | 3 elements | 206.7 | 158.6 | 1.30× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 919.0 | 691.0 | 1.33× faster |
| square | 3 elements | 377.1 | 283.3 | 1.33× faster |
| Output reuse: degrees | 8 × 3, float64 | 419.9 | 315.1 | 1.33× faster |
| Output reuse: square | 8 × 3, float64 | 389.7 | 291.0 | 1.34× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 929.0 | 693.5 | 1.34× faster |
| sqrt | 1,024 elements | 1,152.3 | 858.2 | 1.34× faster |
| Output reuse: floor | 512 × 3, float64 | 755.7 | 561.6 | 1.35× faster |
| Output reuse: trunc | 8 × 3, float64 | 388.1 | 287.6 | 1.35× faster |
| Arguments: bincount weights | 512 elements | 1,074.7 | 796.3 | 1.35× faster |
| Arguments: astype copy | 8 × 3, float64 | 157.6 | 116.6 | 1.35× faster |
| Output reuse: ceil | 512 × 3, float64 | 760.7 | 562.4 | 1.35× faster |
| isfinite | 1,024 elements | 601.2 | 443.0 | 1.36× faster |
| Arguments: astype copy | 512 × 3, float64 | 158.0 | 116.0 | 1.36× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,578.5 | 1,156.5 | 1.36× faster |
| Array method: all | 1,024 elements | 1,263.9 | 925.7 | 1.37× faster |
| hypot | 1,024 elements | 9,100.5 | 6,656.1 | 1.37× faster |
| Array method: ravel | 3 elements | 138.1 | 100.8 | 1.37× faster |
| Output reuse: hypot | 512 × 3, float64 | 12,554.8 | 9,113.2 | 1.38× faster |
| Array method: ravel | 1,024 elements | 139.4 | 101.1 | 1.38× faster |
| Output reuse: divide | 512 × 3, float64 | 1,444.4 | 1,047.1 | 1.38× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 1,088.0 | 770.5 | 1.41× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,357.0 | 957.0 | 1.42× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 819.3 | 575.3 | 1.42× faster |
| Arguments: stack dtype | 512 × 3, float64 | 3,612.8 | 2,533.5 | 1.43× faster |
| Output reuse: add | 512 × 3, float64 | 973.3 | 679.3 | 1.43× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 970.0 | 676.0 | 1.43× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 4,597.0 | 3,198.0 | 1.44× faster |
| Output reuse: sinh | 8 × 3, float64 | 720.1 | 500.2 | 1.44× faster |
| Output reuse: divmod | 8 × 3, float64 | 1,313.0 | 911.3 | 1.44× faster |
| Arguments: stack axis | 512 × 3, float64 | 5,173.3 | 3,567.8 | 1.45× faster |
| float64 | scalar 3 | 132.3 | 90.9 | 1.46× faster |
| float64 | scalar 1,024 | 132.3 | 90.7 | 1.46× faster |
| Output reuse: cos | 8 × 3, float64 | 526.9 | 361.1 | 1.46× faster |
| Output reuse: arccos | 8 × 3, float64 | 539.3 | 367.9 | 1.47× faster |
| ceil | 1,024 elements | 623.6 | 424.6 | 1.47× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,243.0 | 845.5 | 1.47× faster |
| integer operator.negative | 1,024 elements, int64 | 550.5 | 369.2 | 1.49× faster |
| iterable | 1,024 elements | 125.6 | 84.0 | 1.50× faster |
| iterable | 3 elements | 126.3 | 84.3 | 1.50× faster |
| Output reuse: tan | 8 × 3, float64 | 546.3 | 364.2 | 1.50× faster |
| sqrt out | 512 elements | 787.2 | 523.8 | 1.50× faster |
| integer negative | 1,024 elements, int64 | 551.9 | 367.2 | 1.50× faster |
| floor | 1,024 elements | 631.0 | 419.7 | 1.50× faster |
| normalize | 1,024 elements | 2,586.4 | 1,719.8 | 1.50× faster |
| integer true divide | 1,024 elements, int64 | 2,356.4 | 1,559.9 | 1.51× faster |
| abs | 1,024 elements | 574.5 | 379.8 | 1.51× faster |
| subtract | 1,024 elements | 714.1 | 470.3 | 1.52× faster |
| integer divide | 1,024 elements, int64 | 2,392.5 | 1,564.0 | 1.53× faster |
| Output reuse: power | 8 × 3, float64 | 1,046.7 | 683.0 | 1.53× faster |
| less equal | 1,024 elements | 530.2 | 345.3 | 1.54× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 1,810.5 | 1,177.0 | 1.54× faster |
| in-place floor divide | 1,024 elements | 1,986.0 | 1,290.0 | 1.54× faster |
| Array protocol: unpickle | 1,024 int64 elements | 3,332.9 | 2,161.7 | 1.54× faster |
| Output reuse: isinf | 512 × 3, float64 | 669.2 | 431.2 | 1.55× faster |
| Output reuse: sin | 8 × 3, float64 | 548.2 | 352.5 | 1.56× faster |
| Output reuse: floor divide | 8 × 3, float64 | 852.7 | 547.3 | 1.56× faster |
| zeros | 1,024 elements | 292.3 | 187.6 | 1.56× faster |
| true divide | 1,024 elements | 976.1 | 619.4 | 1.58× faster |
| indices | 32 × 32 | 3,191.9 | 2,022.8 | 1.58× faster |
| divide | 1,024 elements | 978.0 | 619.5 | 1.58× faster |
| integer operator.true divide | 1,024 elements, int64 | 2,419.8 | 1,532.6 | 1.58× faster |
| Arguments: astype dtype | 512 × 3, float64 | 1,023.4 | 644.8 | 1.59× faster |
| empty | 3 elements | 167.6 | 105.5 | 1.59× faster |
| Output reuse: invert | 512 × 3, int64 | 657.6 | 413.4 | 1.59× faster |
| Arguments: empty like shape | 8 × 3, float64 | 386.8 | 241.6 | 1.60× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 1,227.5 | 766.5 | 1.60× faster |
| integer operator.subtract | 1,024 elements, int64 | 719.6 | 447.9 | 1.61× faster |
| equal | 1,024 elements | 556.3 | 345.4 | 1.61× faster |
| zeros | 3 elements | 169.6 | 105.3 | 1.61× faster |
| Output reuse: isfinite | 512 × 3, float64 | 698.5 | 432.6 | 1.61× faster |
| Output reuse: trunc | 512 × 3, float64 | 761.2 | 471.1 | 1.62× faster |
| nvarray | 3 elements | 171.6 | 105.0 | 1.63× faster |
| integer subtract | 1,024 elements, int64 | 699.2 | 427.6 | 1.64× faster |
| log | 1,024 elements | 6,036.0 | 3,680.5 | 1.64× faster |
| absolute | 1,024 elements | 625.7 | 379.8 | 1.65× faster |
| Output reuse: abs | 512 × 3, float64 | 770.3 | 465.5 | 1.65× faster |
| Output reuse: log | 512 × 3, float64 | 8,824.7 | 5,327.6 | 1.66× faster |
| Array method: astype | 1,024 elements | 782.7 | 471.6 | 1.66× faster |
| add | 3 elements | 369.7 | 222.3 | 1.66× faster |
| Output reuse: log | 8 × 3, float64 | 523.7 | 314.8 | 1.66× faster |
| Output reuse: remainder | 8 × 3, float64 | 830.5 | 498.7 | 1.67× faster |
| not equal | 1,024 elements | 534.8 | 320.7 | 1.67× faster |
| integer operator.add | 1,024 elements, int64 | 659.2 | 394.3 | 1.67× faster |
| trunc | 1,024 elements | 646.7 | 385.5 | 1.68× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 876.0 | 522.0 | 1.68× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 17,155.5 | 10,142.5 | 1.69× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 939.5 | 555.0 | 1.69× faster |
| Arguments: round decimals | 8 × 3, float64 | 2,149.4 | 1,269.0 | 1.69× faster |
| less | 1,024 elements | 538.2 | 317.3 | 1.70× faster |
| ndim | 1,024 elements | 183.2 | 107.7 | 1.70× faster |
| greater equal | 1,024 elements | 538.4 | 316.3 | 1.70× faster |
| array | 3 elements | 319.4 | 187.4 | 1.70× faster |
| ndim | 3 elements | 183.8 | 107.6 | 1.71× faster |
| Output reuse: right shift | 512 × 3, int64 | 1,255.1 | 733.9 | 1.71× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 901.0 | 526.0 | 1.71× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,157.5 | 1,837.5 | 1.72× faster |
| Output reuse: subtract | 512 × 3, float64 | 956.0 | 553.8 | 1.73× faster |
| Array protocol: unpickle | 3 int64 elements | 2,867.5 | 1,659.0 | 1.73× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 1,076.0 | 621.7 | 1.73× faster |
| greater | 1,024 elements | 559.3 | 322.8 | 1.73× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,251.5 | 1,875.5 | 1.73× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,168.0 | 1,823.5 | 1.74× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 4,546.0 | 2,610.0 | 1.74× faster |
| Output reuse: exp | 8 × 3, float64 | 531.5 | 304.0 | 1.75× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 1,602.5 | 916.5 | 1.75× faster |
| exp | 1,024 elements | 6,007.9 | 3,430.1 | 1.75× faster |
| Output reuse: exp | 512 × 3, float64 | 8,699.0 | 4,959.0 | 1.75× faster |
| multiply | 3 elements | 369.4 | 209.7 | 1.76× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,825.5 | 2,738.5 | 1.76× faster |
| Array method: min | 1,024 elements | 733.2 | 415.7 | 1.76× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 3,960.0 | 2,239.0 | 1.77× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 16,872.5 | 9,538.5 | 1.77× faster |
| Array method: max | 1,024 elements | 705.8 | 398.8 | 1.77× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,649.0 | 931.0 | 1.77× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 5,161.0 | 2,912.5 | 1.77× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 2,155.0 | 1,216.0 | 1.77× faster |
| Output reuse: multiply | 512 × 3, float64 | 985.0 | 554.8 | 1.78× faster |
| sinh | 3 elements | 399.6 | 224.7 | 1.78× faster |
| Arguments: empty like shape | 512 × 3, float64 | 435.1 | 244.6 | 1.78× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,232.5 | 691.5 | 1.78× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,452.5 | 813.5 | 1.79× faster |
| Output reuse: clip | 512 × 3, float64 | 2,490.4 | 1,392.7 | 1.79× faster |
| empty like | 3 elements | 280.7 | 156.8 | 1.79× faster |
| size | 1,024 elements | 219.5 | 122.1 | 1.80× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 5,229.5 | 2,905.0 | 1.80× faster |
| size | 3 elements | 219.8 | 122.0 | 1.80× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 8,780.5 | 4,873.0 | 1.80× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,684.0 | 2,597.0 | 1.80× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,455.0 | 806.0 | 1.81× faster |
| subtract | 3 elements | 368.2 | 203.9 | 1.81× faster |
| Output reuse: signbit | 512 × 3, float64 | 609.3 | 337.1 | 1.81× faster |
| isinf | 1,024 elements | 587.2 | 324.5 | 1.81× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 8,888.0 | 4,911.5 | 1.81× faster |
| arcsinh | 3 elements | 404.0 | 223.1 | 1.81× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 5,048.0 | 2,787.0 | 1.81× faster |
| Arguments: fromiter count | 8 Python integers | 692.7 | 381.9 | 1.81× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,227.5 | 676.5 | 1.81× faster |
| fromiter | 3 elements | 530.3 | 291.9 | 1.82× faster |
| empty | 1,024 elements | 219.1 | 120.5 | 1.82× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 2,223.0 | 1,221.5 | 1.82× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,428.0 | 782.5 | 1.82× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 377.5 | 206.8 | 1.83× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 1,383.9 | 758.1 | 1.83× faster |
| bincount | 3 elements | 351.7 | 192.5 | 1.83× faster |
| random.rand | 1,024 elements | 6,192.8 | 3,386.1 | 1.83× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,677.5 | 917.0 | 1.83× faster |
| concatenate | 1,024 elements | 995.0 | 543.3 | 1.83× faster |
| arctan | 3 elements | 375.7 | 205.1 | 1.83× faster |
| log2 | 3 elements | 377.2 | 205.9 | 1.83× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,422.0 | 776.0 | 1.83× faster |
| Output reuse: concatenate | 8 × 3, float64 | 764.4 | 416.8 | 1.83× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 2,215.5 | 1,206.0 | 1.84× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,025.0 | 557.5 | 1.84× faster |
| negative | 1,024 elements | 559.0 | 303.8 | 1.84× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,283.5 | 697.0 | 1.84× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,127.0 | 611.5 | 1.84× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 1,041.5 | 563.5 | 1.85× faster |
| Array method: copy | 3 elements | 242.1 | 130.7 | 1.85× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,424.5 | 768.5 | 1.85× faster |
| Output reuse: arcsin | 8 × 3, float64 | 525.0 | 283.0 | 1.86× faster |
| fabs | 3 elements | 366.8 | 197.7 | 1.86× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 1,705.0 | 918.5 | 1.86× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 17,383.0 | 9,357.0 | 1.86× faster |
| Output reuse: arctan | 8 × 3, float64 | 521.6 | 280.7 | 1.86× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 503.0 | 270.4 | 1.86× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 2,215.7 | 1,190.0 | 1.86× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 943.5 | 506.5 | 1.86× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,308.0 | 701.0 | 1.87× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 3,839.5 | 2,051.5 | 1.87× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 477.7 | 255.2 | 1.87× faster |
| Arguments: bincount weights | 8 elements | 524.3 | 279.9 | 1.87× faster |
| Output reuse: negative | 512 × 3, float64 | 779.6 | 415.5 | 1.88× faster |
| Array method: flatten | 3 elements | 247.4 | 131.8 | 1.88× faster |
| column stack | 1,024 elements | 2,658.7 | 1,412.7 | 1.88× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 25,291.7 | 13,424.1 | 1.88× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 980.5 | 519.5 | 1.89× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,454.5 | 770.5 | 1.89× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,913.5 | 2,601.0 | 1.89× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 25,228.1 | 13,349.8 | 1.89× faster |
| signbit | 1,024 elements | 535.9 | 283.5 | 1.89× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 3,762.0 | 1,990.0 | 1.89× faster |
| 3D vector addition | pre-existing rows | 399.7 | 211.2 | 1.89× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,546.5 | 817.0 | 1.89× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 5,512.0 | 2,906.5 | 1.90× faster |
| expm1 | 3 elements | 378.5 | 199.4 | 1.90× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 25,785.0 | 13,543.6 | 1.90× faster |
| 2D vector addition | pre-existing rows | 399.4 | 209.6 | 1.91× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 8,665.0 | 4,547.0 | 1.91× faster |
| Output reuse: log1p | 8 × 3, float64 | 571.3 | 299.7 | 1.91× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,478.5 | 774.0 | 1.91× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 4,255.5 | 2,225.5 | 1.91× faster |
| nvarray | 1,024 elements | 327.6 | 171.3 | 1.91× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 780.9 | 406.9 | 1.92× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 8,661.5 | 4,508.5 | 1.92× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,583.5 | 824.0 | 1.92× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,327.5 | 690.0 | 1.92× faster |
| Arguments: tobytes order | 512 × 3, float64 | 905.2 | 469.6 | 1.93× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,841.5 | 1,474.0 | 1.93× faster |
| Array protocol: pickle | 1,024 int64 elements | 4,712.9 | 2,438.5 | 1.93× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,363.5 | 704.5 | 1.94× faster |
| integer less | 1,024 elements, int64 | 647.7 | 334.3 | 1.94× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,479.5 | 763.5 | 1.94× faster |
| Output reuse: log2 | 8 × 3, float64 | 562.5 | 290.1 | 1.94× faster |
| frombuffer.writable | 3 elements | 244.8 | 125.8 | 1.95× faster |
| searchsorted | 1,024 elements | 13,567.9 | 6,971.3 | 1.95× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,756.6 | 902.3 | 1.95× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,594.0 | 817.5 | 1.95× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,565.5 | 802.5 | 1.95× faster |
| squeeze | 1 × 16 × 64 | 285.1 | 146.1 | 1.95× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,514.5 | 774.5 | 1.96× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 998.5 | 510.5 | 1.96× faster |
| integer greater | 1,024 elements, int64 | 651.8 | 333.2 | 1.96× faster |
| sin out | 8 elements | 432.8 | 221.0 | 1.96× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,156.5 | 590.0 | 1.96× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,738.0 | 886.0 | 1.96× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,419.0 | 2,762.5 | 1.96× faster |
| Output reuse: expm1 | 8 × 3, float64 | 553.8 | 281.7 | 1.97× faster |
| integer less equal | 1,024 elements, int64 | 651.7 | 331.3 | 1.97× faster |
| Output reuse: rint | 512 × 3, float64 | 764.2 | 387.9 | 1.97× faster |
| integer add | 3 elements, int64 | 363.9 | 184.6 | 1.97× faster |
| rint | 3 elements | 364.4 | 184.5 | 1.98× faster |
| integer greater equal | 1,024 elements, int64 | 656.0 | 332.1 | 1.98× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,506.5 | 761.5 | 1.98× faster |
| log10 | 3 elements | 383.3 | 193.7 | 1.98× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,064.0 | 2,051.5 | 1.98× faster |
| frombuffer.writable | 1,024 elements | 250.0 | 126.0 | 1.98× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 3,950.0 | 1,988.0 | 1.99× faster |
| 3D vector component-wise multiplication | pre-existing rows | 399.5 | 201.0 | 1.99× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 3,121.0 | 1,570.0 | 1.99× faster |
| empty like | 1,024 elements | 311.9 | 156.8 | 1.99× faster |
| integer divmod | 3 elements, int64 | 937.7 | 471.4 | 1.99× faster |
| logical xor | 3 elements | 378.4 | 189.9 | 1.99× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,105.0 | 554.5 | 1.99× faster |
| arctan2 | 3 elements | 403.2 | 201.9 | 2.00× faster |
| fmin | 1,024 elements | 739.2 | 369.8 | 2.00× faster |
| invert | 1,024 elements | 583.9 | 291.8 | 2.00× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 2,020.5 | 1,009.0 | 2.00× faster |
| 2D vector component-wise multiplication | pre-existing rows | 399.6 | 199.5 | 2.00× faster |
| bitwise invert | 1,024 elements | 586.2 | 292.6 | 2.00× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 1,001.1 | 499.4 | 2.00× faster |
| rint | 1,024 elements | 664.0 | 330.9 | 2.01× faster |
| Array method: copy | 1,024 elements | 406.5 | 202.3 | 2.01× faster |
| bitwise not | 1,024 elements | 587.7 | 292.3 | 2.01× faster |
| log1p | 3 elements | 382.1 | 190.0 | 2.01× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,590.5 | 790.5 | 2.01× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,325.0 | 658.5 | 2.01× faster |
| fmax | 1,024 elements | 741.3 | 368.2 | 2.01× faster |
| interp.periodic | 1,024 elements | 38,149.0 | 18,915.0 | 2.02× faster |
| logical or | 3 elements | 381.5 | 189.1 | 2.02× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 3,289.5 | 1,630.5 | 2.02× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 1,401.4 | 693.6 | 2.02× faster |
| log | 3 elements | 373.6 | 184.6 | 2.02× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,911.0 | 1,434.5 | 2.03× faster |
| Output reuse: greater | 512 × 3, float64 | 816.2 | 401.1 | 2.03× faster |
| arcsin | 3 elements | 374.2 | 183.7 | 2.04× faster |
| radians | 3 elements | 327.0 | 160.4 | 2.04× faster |
| cumprod | 1,024 elements | 5,166.6 | 2,532.5 | 2.04× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,709.5 | 2,797.5 | 2.04× faster |
| integer remainder | 3 elements, int64 | 384.9 | 188.3 | 2.04× faster |
| integer mod | 3 elements, int64 | 385.0 | 188.3 | 2.04× faster |
| 3D vector subtraction | pre-existing rows | 397.3 | 193.7 | 2.05× faster |
| Output reuse: greater equal | 512 × 3, float64 | 820.4 | 398.7 | 2.06× faster |
| 2D vector subtraction | pre-existing rows | 396.3 | 192.4 | 2.06× faster |
| deg2rad | 3 elements | 328.8 | 159.5 | 2.06× faster |
| Arguments: interp period | 512 elements | 16,392.3 | 7,951.5 | 2.06× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 451.2 | 218.8 | 2.06× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,574.0 | 763.0 | 2.06× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,909.0 | 1,408.0 | 2.07× faster |
| integer multiply | 3 elements, int64 | 367.9 | 177.9 | 2.07× faster |
| operator.divmod | 3 elements | 1,020.2 | 490.8 | 2.08× faster |
| Output reuse: radians | 8 × 3, float64 | 406.7 | 195.2 | 2.08× faster |
| integer equal | 1,024 elements, int64 | 575.8 | 276.3 | 2.08× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,020.0 | 1,448.5 | 2.08× faster |
| exp | 3 elements | 377.4 | 180.8 | 2.09× faster |
| Array method: astype | 3 elements | 309.1 | 148.0 | 2.09× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 449.6 | 215.2 | 2.09× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,332.5 | 636.5 | 2.09× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,196.0 | 571.0 | 2.09× faster |
| Output reuse: square | 512 × 3, float64 | 763.0 | 364.0 | 2.10× faster |
| Array method: flatten | 1,024 elements | 415.3 | 197.9 | 2.10× faster |
| fmin.different | 1,024 elements | 690.9 | 328.1 | 2.11× faster |
| Output reuse: divide | 8 × 3, float64 | 639.4 | 303.0 | 2.11× faster |
| Arguments: astype dtype | 8 × 3, float64 | 349.3 | 165.4 | 2.11× faster |
| vector norm: ord=2, axis=0 | 512 elements | 2,239.5 | 1,059.7 | 2.11× faster |
| integer operator.less | 1,024 elements, int64 | 700.6 | 331.1 | 2.12× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,221.0 | 576.5 | 2.12× faster |
| frombuffer | 1,024 elements | 250.8 | 118.3 | 2.12× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,255.5 | 1,535.5 | 2.12× faster |
| integer multiply | 1,024 elements, int64 | 794.2 | 374.3 | 2.12× faster |
| right shift | 3 elements | 363.2 | 171.0 | 2.12× faster |
| frombuffer | 3 elements | 251.7 | 118.1 | 2.13× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 1,402.7 | 656.9 | 2.14× faster |
| Arguments: transpose axes | 512 × 3, float64 | 466.3 | 218.0 | 2.14× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 661.0 | 309.0 | 2.14× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 3,271.0 | 1,529.0 | 2.14× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,389.0 | 2,051.0 | 2.14× faster |
| integer subtract | 3 elements, int64 | 363.4 | 169.7 | 2.14× faster |
| integer operator.invert | 1,024 elements, int64 | 609.6 | 284.6 | 2.14× faster |
| Arguments: sort descending | 512 × 3, float64 | 11,625.9 | 5,420.4 | 2.14× faster |
| square | 1,024 elements | 634.6 | 295.7 | 2.15× faster |
| integer operator.greater | 1,024 elements, int64 | 701.3 | 326.6 | 2.15× faster |
| integer operator.less equal | 1,024 elements, int64 | 702.2 | 327.0 | 2.15× faster |
| integer power | 3 elements, int64 | 365.4 | 169.7 | 2.15× faster |
| Arguments: take clip | 512 × 3, float64 | 2,413.8 | 1,120.6 | 2.15× faster |
| integer operator.greater equal | 1,024 elements, int64 | 707.4 | 328.3 | 2.15× faster |
| take | 1,024 elements | 2,342.4 | 1,086.8 | 2.16× faster |
| rad2deg | 3 elements | 327.4 | 151.9 | 2.16× faster |
| argmax | 1,024 elements | 1,104.0 | 512.2 | 2.16× faster |
| where(condition): 1d | 8 elements | 374.0 | 173.5 | 2.16× faster |
| power | 1,024 elements | 16,732.5 | 7,757.3 | 2.16× faster |
| pow | 1,024 elements | 16,718.6 | 7,744.5 | 2.16× faster |
| Arguments: transpose axes | 8 × 3, float64 | 465.6 | 215.4 | 2.16× faster |
| integer pow | 3 elements, int64 | 365.2 | 168.9 | 2.16× faster |
| degrees | 3 elements | 329.1 | 152.1 | 2.16× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,094.5 | 1,430.0 | 2.16× faster |
| Output reuse: add | 8 × 3, float64 | 657.0 | 303.5 | 2.16× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,218.0 | 562.5 | 2.17× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 3,288.5 | 1,518.5 | 2.17× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,256.0 | 1,501.5 | 2.17× faster |
| Output reuse: log10 | 8 × 3, float64 | 627.4 | 289.3 | 2.17× faster |
| Arguments: argsort descending | 512 × 3, float64 | 12,272.0 | 5,657.0 | 2.17× faster |
| integer floor divide | 3 elements, int64 | 386.7 | 178.1 | 2.17× faster |
| copy | 3 elements | 435.8 | 200.7 | 2.17× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 400.0 | 184.0 | 2.17× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 50,019.0 | 23,004.5 | 2.17× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 3,623.0 | 1,665.5 | 2.18× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,344.5 | 1,534.5 | 2.18× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,815.5 | 832.0 | 2.18× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,765.5 | 1,266.5 | 2.18× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,269.5 | 1,497.0 | 2.18× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 3,525.0 | 1,613.0 | 2.19× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,998.5 | 1,371.0 | 2.19× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 3,099.9 | 1,416.2 | 2.19× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,228.0 | 561.0 | 2.19× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,181.5 | 1,451.5 | 2.19× faster |
| arcsinh | 1,024 elements | 16,984.8 | 7,742.8 | 2.19× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 661.5 | 301.5 | 2.19× faster |
| left shift | 3 elements | 368.7 | 168.0 | 2.19× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,215.0 | 553.5 | 2.20× faster |
| integer not equal | 1,024 elements, int64 | 603.7 | 275.0 | 2.20× faster |
| Output reuse: concatenate | 512 × 3, float64 | 5,477.8 | 2,486.1 | 2.20× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 3,950.0 | 1,791.5 | 2.20× faster |
| Array protocol: pickle | 3 int64 elements | 4,057.2 | 1,834.8 | 2.21× faster |
| hypot | 3 elements | 376.0 | 169.6 | 2.22× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,222.5 | 550.5 | 2.22× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,353.0 | 608.5 | 2.22× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 868.5 | 390.0 | 2.23× faster |
| integer add | 1,024 elements, int64 | 710.8 | 318.6 | 2.23× faster |
| concatenate | 3 elements | 581.9 | 260.8 | 2.23× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,313.5 | 1,484.0 | 2.23× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,273.0 | 570.0 | 2.23× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,073.7 | 480.3 | 2.24× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,383.0 | 618.5 | 2.24× faster |
| where(condition): 1d | 512 elements | 1,479.0 | 661.3 | 2.24× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,238.5 | 553.5 | 2.24× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 18,146.0 | 8,108.0 | 2.24× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 50,482.0 | 22,511.5 | 2.24× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,227.5 | 1,884.0 | 2.24× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 822.5 | 366.5 | 2.24× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 563.6 | 251.0 | 2.25× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,792.0 | 1,686.5 | 2.25× faster |
| integer operator.multiply | 1,024 elements, int64 | 821.9 | 365.4 | 2.25× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,148.5 | 1,399.0 | 2.25× faster |
| random.uniform | 1,024 elements | 7,866.1 | 3,490.7 | 2.25× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,300.0 | 576.5 | 2.25× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,590.0 | 705.0 | 2.26× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 855.5 | 379.0 | 2.26× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 2,299.2 | 1,017.4 | 2.26× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,266.5 | 560.0 | 2.26× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,329.0 | 1,471.5 | 2.26× faster |
| Output reuse: subtract | 8 × 3, float64 | 661.3 | 292.3 | 2.26× faster |
| floor | 3 elements | 339.0 | 149.8 | 2.26× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 412.0 | 182.0 | 2.26× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 891.0 | 393.5 | 2.26× faster |
| ceil | 3 elements | 338.9 | 149.6 | 2.27× faster |
| integer operator.remainder | 3 elements, int64 | 407.0 | 179.6 | 2.27× faster |
| bitwise xor | 3 elements | 364.5 | 160.6 | 2.27× faster |
| unique: return counts | 512 elements | 11,963.4 | 5,266.5 | 2.27× faster |
| Output reuse: equal | 512 × 3, float64 | 820.5 | 361.1 | 2.27× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 18,510.0 | 8,143.5 | 2.27× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,305.5 | 573.0 | 2.28× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,180.0 | 517.0 | 2.28× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 434.0 | 190.0 | 2.28× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,361.0 | 595.5 | 2.29× faster |
| integer abs | 1,024 elements, int64 | 596.4 | 260.9 | 2.29× faster |
| Output reuse: multiply | 8 × 3, float64 | 664.2 | 290.4 | 2.29× faster |
| bitwise or | 3 elements | 367.6 | 160.7 | 2.29× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 4,518.5 | 1,975.0 | 2.29× faster |
| integer absolute | 1,024 elements, int64 | 597.2 | 260.8 | 2.29× faster |
| bitwise and | 3 elements | 367.3 | 160.1 | 2.29× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,913.0 | 1,705.5 | 2.29× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,279.5 | 557.5 | 2.30× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,308.5 | 570.0 | 2.30× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,325.5 | 576.5 | 2.30× faster |
| Output reuse: not equal | 512 × 3, float64 | 831.1 | 361.4 | 2.30× faster |
| divmod | 3 elements | 914.9 | 397.8 | 2.30× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 16,940.5 | 7,362.0 | 2.30× faster |
| Output reuse: less | 512 × 3, float64 | 828.8 | 360.1 | 2.30× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,135.0 | 493.0 | 2.30× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 12,177.0 | 5,285.0 | 2.30× faster |
| integer operator.add | 3 elements, int64 | 396.7 | 172.0 | 2.31× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,169.5 | 507.0 | 2.31× faster |
| all | 1,024 elements | 2,016.9 | 874.3 | 2.31× faster |
| Output reuse: less equal | 512 × 3, float64 | 825.5 | 357.8 | 2.31× faster |
| tan | 3 elements | 341.2 | 147.7 | 2.31× faster |
| Output reuse: isnan | 512 × 3, float64 | 627.5 | 271.6 | 2.31× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,302.0 | 563.5 | 2.31× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 18,693.0 | 8,081.5 | 2.31× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,286.0 | 555.5 | 2.32× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 17,758.5 | 7,655.0 | 2.32× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,319.0 | 568.5 | 2.32× faster |
| signbit | 3 elements | 364.8 | 157.2 | 2.32× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 442.5 | 190.5 | 2.32× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 1,689.0 | 726.5 | 2.32× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 18,750.5 | 8,059.5 | 2.33× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,289.0 | 554.0 | 2.33× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,258.5 | 540.5 | 2.33× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,290.5 | 1,842.0 | 2.33× faster |
| cos | 3 elements | 342.6 | 147.0 | 2.33× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 24,918.0 | 10,688.5 | 2.33× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 18,553.5 | 7,949.5 | 2.33× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,745.5 | 2,029.5 | 2.34× faster |
| Arguments: stack dtype | 8 × 3, float64 | 2,030.0 | 867.9 | 2.34× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,882.0 | 804.5 | 2.34× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 413.0 | 176.5 | 2.34× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 26,505.5 | 11,324.9 | 2.34× faster |
| Output reuse: logical not | 8 × 3, float64 | 409.4 | 174.9 | 2.34× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 18,613.0 | 7,948.5 | 2.34× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 17,976.5 | 7,675.0 | 2.34× faster |
| copysign | 3 elements | 395.7 | 168.7 | 2.35× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 682.0 | 290.5 | 2.35× faster |
| integer operator.multiply | 3 elements, int64 | 398.6 | 169.7 | 2.35× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 4,251.5 | 1,806.5 | 2.35× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,323.0 | 562.0 | 2.35× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,850.5 | 1,210.5 | 2.35× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,424.0 | 1,877.0 | 2.36× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,293.5 | 548.5 | 2.36× faster |
| sin | 3 elements | 341.8 | 144.8 | 2.36× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,209.5 | 512.0 | 2.36× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 800.0 | 338.5 | 2.36× faster |
| sqrt out | 8 elements | 381.2 | 161.1 | 2.37× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 16,432.5 | 6,942.0 | 2.37× faster |
| transpose | 1 × 3 | 358.2 | 151.3 | 2.37× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 17,872.0 | 7,548.5 | 2.37× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 18,167.0 | 7,672.5 | 2.37× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 431.0 | 182.0 | 2.37× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,438.5 | 1,873.5 | 2.37× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,814.0 | 1,187.5 | 2.37× faster |
| integer operator.equal | 1,024 elements, int64 | 634.9 | 267.8 | 2.37× faster |
| nonzero | 3 elements | 506.0 | 213.3 | 2.37× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 828.0 | 349.0 | 2.37× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,362.0 | 574.0 | 2.37× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 853.5 | 359.5 | 2.37× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,051.0 | 1,703.0 | 2.38× faster |
| atleast 1d | 3 elements | 244.6 | 102.8 | 2.38× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 17,881.0 | 7,502.5 | 2.38× faster |
| operator.xor | 1,024 elements | 666.4 | 279.6 | 2.38× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 790.0 | 331.2 | 2.39× faster |
| 3D vector component-wise division | pre-existing rows | 386.5 | 162.0 | 2.39× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,771.6 | 742.4 | 2.39× faster |
| atleast 1d | 1,024 elements | 244.3 | 102.3 | 2.39× faster |
| unravel index | 3 elements | 749.2 | 313.7 | 2.39× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 18,108.5 | 7,577.0 | 2.39× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,197.5 | 501.0 | 2.39× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 1,281.5 | 536.0 | 2.39× faster |
| isnan | 1,024 elements | 565.5 | 236.5 | 2.39× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,898.5 | 1,211.5 | 2.39× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,854.0 | 2,027.5 | 2.39× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,183.0 | 493.5 | 2.40× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 852.5 | 355.0 | 2.40× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 1,506.7 | 627.4 | 2.40× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 25,595.5 | 10,657.5 | 2.40× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 925.4 | 384.5 | 2.41× faster |
| isinf | 3 elements | 378.9 | 157.4 | 2.41× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 17,717.0 | 7,356.0 | 2.41× faster |
| transpose | 16 × 64 | 365.3 | 151.6 | 2.41× faster |
| in-place right shift | 1,024 elements | 1,294.5 | 537.0 | 2.41× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,144.0 | 1,718.0 | 2.41× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,340.0 | 555.5 | 2.41× faster |
| shape | 1,024 elements | 203.0 | 84.1 | 2.41× faster |
| integer equal | 3 elements, int64 | 367.2 | 152.1 | 2.41× faster |
| arccos | 3 elements | 337.4 | 139.7 | 2.42× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 2,205.6 | 912.8 | 2.42× faster |
| integer not equal | 3 elements, int64 | 366.1 | 151.4 | 2.42× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 845.5 | 349.5 | 2.42× faster |
| integer less | 3 elements, int64 | 367.4 | 151.7 | 2.42× faster |
| integer operator.subtract | 3 elements, int64 | 394.3 | 162.7 | 2.42× faster |
| isnan | 3 elements | 380.5 | 157.0 | 2.42× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 25,149.5 | 10,377.0 | 2.42× faster |
| greater equal | 3 elements | 378.6 | 156.1 | 2.43× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 7,889.5 | 3,251.5 | 2.43× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,331.0 | 548.5 | 2.43× faster |
| integer greater | 3 elements, int64 | 367.9 | 151.5 | 2.43× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 25,129.5 | 10,347.0 | 2.43× faster |
| shape | 3 elements | 203.4 | 83.7 | 2.43× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 3,783.0 | 1,555.5 | 2.43× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,892.0 | 1,189.0 | 2.43× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 17,929.5 | 7,365.0 | 2.43× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 883.5 | 362.5 | 2.44× faster |
| logical and | 3 elements | 382.1 | 156.6 | 2.44× faster |
| integer less equal | 3 elements, int64 | 369.1 | 151.1 | 2.44× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 1,315.5 | 538.5 | 2.44× faster |
| power | 3 elements | 411.1 | 168.2 | 2.44× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,297.5 | 530.5 | 2.45× faster |
| pow | 3 elements | 410.9 | 168.0 | 2.45× faster |
| integer greater equal | 3 elements, int64 | 368.1 | 150.3 | 2.45× faster |
| integer operator.not equal | 1,024 elements, int64 | 658.9 | 269.0 | 2.45× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,167.5 | 1,700.0 | 2.45× faster |
| bitwise invert | 3 elements | 334.3 | 136.3 | 2.45× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 655.0 | 267.0 | 2.45× faster |
| bitwise not | 3 elements | 334.1 | 136.1 | 2.45× faster |
| bitwise and | 1,024 elements | 713.3 | 290.5 | 2.46× faster |
| invert | 3 elements | 334.4 | 136.1 | 2.46× faster |
| integer positive | 3 elements, int64 | 332.9 | 135.4 | 2.46× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,383.0 | 562.5 | 2.46× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,281.0 | 521.0 | 2.46× faster |
| integer negative | 3 elements, int64 | 338.1 | 137.5 | 2.46× faster |
| Output reuse: vecdot | 8 × 3, float64 | 928.0 | 377.3 | 2.46× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,258.5 | 511.5 | 2.46× faster |
| 2D vector component-wise division | pre-existing rows | 392.6 | 159.4 | 2.46× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,031.0 | 1,230.5 | 2.46× faster |
| integer operator.power | 3 elements, int64 | 386.4 | 156.8 | 2.46× faster |
| isscalar | 1,024 elements | 673.7 | 273.2 | 2.47× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,384.5 | 561.0 | 2.47× faster |
| vstack | 1,024 elements | 2,359.8 | 954.7 | 2.47× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,872.5 | 1,566.5 | 2.47× faster |
| copy | 1,024 elements | 672.6 | 272.0 | 2.47× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 8,206.0 | 3,318.0 | 2.47× faster |
| not equal | 3 elements | 377.0 | 152.4 | 2.47× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 4,985.5 | 2,014.5 | 2.47× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,246.0 | 1,311.5 | 2.48× faster |
| Output reuse: sqrt | 8 × 3, float64 | 376.6 | 152.1 | 2.48× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,288.5 | 520.0 | 2.48× faster |
| integer minimum | 3 elements, int64 | 373.1 | 150.4 | 2.48× faster |
| bitwise xor | 1,024 elements | 710.8 | 286.5 | 2.48× faster |
| integer maximum | 3 elements, int64 | 372.5 | 150.1 | 2.48× faster |
| isscalar | 3 elements | 672.5 | 270.8 | 2.48× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 682.6 | 274.8 | 2.48× faster |
| equal | 3 elements | 379.7 | 152.8 | 2.48× faster |
| Output reuse: left shift | 512 × 3, int64 | 1,134.2 | 456.2 | 2.49× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 24,821.5 | 9,983.5 | 2.49× faster |
| bitwise or | 1,024 elements | 709.8 | 285.4 | 2.49× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,338.5 | 538.0 | 2.49× faster |
| logical and | 1,024 elements | 1,599.0 | 642.7 | 2.49× faster |
| arctan | 1,024 elements | 6,183.7 | 2,484.9 | 2.49× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,111.5 | 1,250.0 | 2.49× faster |
| atleast 2d | 3 elements | 480.6 | 193.0 | 2.49× faster |
| less | 3 elements | 379.8 | 152.5 | 2.49× faster |
| atleast 2d | 1,024 elements | 480.7 | 192.8 | 2.49× faster |
| Output reuse: sign | 8 × 3, float64 | 412.7 | 165.5 | 2.49× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 25,145.0 | 10,075.5 | 2.50× faster |
| greater | 3 elements | 379.9 | 152.2 | 2.50× faster |
| interp.unordered | 3 elements | 772.3 | 308.7 | 2.50× faster |
| where(condition): 2d | 8 × 2 | 662.0 | 264.6 | 2.50× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,183.5 | 472.5 | 2.50× faster |
| arcsin | 1,024 elements | 6,179.5 | 2,461.4 | 2.51× faster |
| Output reuse: floor | 8 × 3, float64 | 392.7 | 156.4 | 2.51× faster |
| around.decimals | 3 elements | 2,280.7 | 908.2 | 2.51× faster |
| where | 1,024 elements | 1,695.3 | 675.0 | 2.51× faster |
| add | 1,024 elements | 801.5 | 319.1 | 2.51× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,991.0 | 1,190.0 | 2.51× faster |
| isfinite | 3 elements | 393.0 | 156.3 | 2.51× faster |
| less equal | 3 elements | 378.0 | 150.3 | 2.51× faster |
| Output reuse: ceil | 8 × 3, float64 | 401.0 | 159.4 | 2.52× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,996.0 | 1,588.0 | 2.52× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,335.0 | 530.5 | 2.52× faster |
| positive | 3 elements | 335.1 | 133.1 | 2.52× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,271.5 | 505.0 | 2.52× faster |
| fmax | 3 elements | 426.0 | 169.1 | 2.52× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 17,593.5 | 6,970.0 | 2.52× faster |
| log1p | 1,024 elements | 8,352.5 | 3,299.5 | 2.53× faster |
| copysign | 1,024 elements | 1,248.4 | 493.1 | 2.53× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,679.0 | 2,242.5 | 2.53× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,200.5 | 474.0 | 2.53× faster |
| right shift | 1,024 elements | 788.5 | 311.1 | 2.53× faster |
| integer abs | 3 elements, int64 | 331.3 | 130.7 | 2.53× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,976.5 | 1,173.5 | 2.54× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 2,043.0 | 805.0 | 2.54× faster |
| integer absolute | 3 elements, int64 | 332.2 | 130.8 | 2.54× faster |
| Arguments: tobytes order | 8 × 3, float64 | 385.4 | 151.7 | 2.54× faster |
| operator.floordiv | 3 elements | 437.4 | 172.1 | 2.54× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 1,149.5 | 452.0 | 2.54× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 24,645.5 | 9,690.5 | 2.54× faster |
| matmul | 1,024 elements | 846.5 | 332.8 | 2.54× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 5,080.0 | 1,997.0 | 2.54× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 24,593.0 | 9,667.0 | 2.54× faster |
| diagonal | 32 × 32 | 618.2 | 242.6 | 2.55× faster |
| diagonal | 1 × 3 | 616.0 | 241.6 | 2.55× faster |
| sign | 3 elements | 341.9 | 134.0 | 2.55× faster |
| Output reuse: signbit | 8 × 3, float64 | 380.0 | 148.9 | 2.55× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,987.0 | 778.0 | 2.55× faster |
| integer operator.absolute | 1,024 elements, int64 | 645.3 | 252.5 | 2.56× faster |
| Output reuse: arctan | 512 × 3, float64 | 8,909.5 | 3,484.8 | 2.56× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,303.0 | 509.5 | 2.56× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,028.0 | 1,184.0 | 2.56× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 4,330.0 | 1,691.5 | 2.56× faster |
| operator.xor | 3 elements | 395.5 | 154.5 | 2.56× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 21,204.5 | 8,278.5 | 2.56× faster |
| flip | 1,024 elements | 416.3 | 162.4 | 2.56× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 3,988.0 | 1,555.5 | 2.56× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 703.4 | 274.3 | 2.56× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 874.0 | 340.5 | 2.57× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 4,957.5 | 1,930.5 | 2.57× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,770.5 | 2,247.0 | 2.57× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,226.0 | 477.0 | 2.57× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,449.5 | 2,119.5 | 2.57× faster |
| operator.right shift | 3 elements | 417.5 | 162.3 | 2.57× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1,230.5 | 478.0 | 2.57× faster |
| log2 | 1,024 elements | 7,394.4 | 2,868.7 | 2.58× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,003.0 | 1,551.5 | 2.58× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,373.0 | 532.0 | 2.58× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 3,624.0 | 1,403.5 | 2.58× faster |
| result type | 3 elements | 185.4 | 71.8 | 2.58× faster |
| integer operator.bitwise or | 3 elements, int64 | 398.3 | 154.2 | 2.58× faster |
| integer operator.bitwise and | 3 elements, int64 | 398.0 | 154.0 | 2.58× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,341.5 | 519.0 | 2.58× faster |
| maximum | 3 elements | 386.1 | 149.3 | 2.59× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 4,374.5 | 1,691.0 | 2.59× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,907.0 | 1,509.5 | 2.59× faster |
| minimum | 3 elements | 382.5 | 147.6 | 2.59× faster |
| squared distance | 1,024 elements | 1,709.1 | 659.1 | 2.59× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 880.5 | 339.5 | 2.59× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,348.0 | 519.5 | 2.59× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 675.0 | 260.0 | 2.60× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 667.5 | 257.0 | 2.60× faster |
| result type | 1,024 elements | 186.0 | 71.6 | 2.60× faster |
| Arguments: round decimals | 512 × 3, float64 | 3,850.2 | 1,482.1 | 2.60× faster |
| squeeze | 1 × 3 | 278.3 | 106.8 | 2.61× faster |
| diff | 1,024 elements | 2,068.7 | 792.3 | 2.61× faster |
| fmin | 3 elements | 438.2 | 167.6 | 2.61× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,336.0 | 2,040.5 | 2.62× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,118.0 | 427.5 | 2.62× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 16,969.0 | 6,488.0 | 2.62× faster |
| logical xor | 1,024 elements | 1,595.7 | 609.5 | 2.62× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 3,861.0 | 1,473.0 | 2.62× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 23,985.5 | 9,148.0 | 2.62× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 18,057.0 | 6,885.0 | 2.62× faster |
| array equal | 1,024 elements | 1,530.4 | 583.2 | 2.62× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,370.0 | 2,046.0 | 2.62× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 4,957.5 | 1,887.0 | 2.63× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 17,058.5 | 6,491.5 | 2.63× faster |
| round.decimals | 3 elements | 2,251.8 | 856.7 | 2.63× faster |
| reshape | 1,024 elements | 717.2 | 272.8 | 2.63× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 23,044.0 | 8,741.0 | 2.64× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 24,015.5 | 9,107.0 | 2.64× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 23,080.0 | 8,749.5 | 2.64× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,366.0 | 1,273.5 | 2.64× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,263.5 | 1,234.0 | 2.64× faster |
| operator.left shift | 3 elements | 420.8 | 159.1 | 2.64× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 25,286.0 | 9,557.0 | 2.65× faster |
| Output reuse: arcsin | 512 × 3, float64 | 9,257.0 | 3,498.0 | 2.65× faster |
| Output reuse: rint | 8 × 3, float64 | 405.6 | 153.2 | 2.65× faster |
| Output reuse: hypot | 8 × 3, float64 | 863.8 | 326.1 | 2.65× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,329.0 | 501.5 | 2.65× faster |
| frombuffer.offset | 1,024 elements | 486.6 | 183.6 | 2.65× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,429.0 | 2,048.0 | 2.65× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,354.5 | 510.5 | 2.65× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 7,689.5 | 2,897.5 | 2.65× faster |
| vecdot | 1,024 elements | 741.8 | 279.4 | 2.65× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,300.5 | 489.5 | 2.66× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,122.5 | 422.5 | 2.66× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,624.5 | 2,116.5 | 2.66× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,332.5 | 501.0 | 2.66× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 3,971.5 | 1,492.0 | 2.66× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 679.0 | 255.0 | 2.66× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 719.5 | 270.0 | 2.66× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 18,628.5 | 6,981.0 | 2.67× faster |
| frombuffer.offset | 3 elements | 489.7 | 183.5 | 2.67× faster |
| interp | 3 elements | 809.3 | 303.2 | 2.67× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,493.5 | 2,058.0 | 2.67× faster |
| Output reuse: log2 | 512 × 3, float64 | 10,848.1 | 4,061.4 | 2.67× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 1,118.0 | 418.5 | 2.67× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 1,086.0 | 406.5 | 2.67× faster |
| multiply | 1,024 elements | 790.5 | 295.6 | 2.67× faster |
| remainder | 3 elements | 389.3 | 145.4 | 2.68× faster |
| minimum | 1,024 elements | 717.6 | 268.0 | 2.68× faster |
| Output reuse: invert | 8 × 3, int64 | 387.4 | 144.6 | 2.68× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,137.5 | 424.5 | 2.68× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,144.5 | 427.0 | 2.68× faster |
| Output reuse: positive | 8 × 3, float64 | 393.5 | 146.8 | 2.68× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,162.0 | 1,179.5 | 2.68× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,138.0 | 424.5 | 2.68× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 24,918.5 | 9,291.5 | 2.68× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 17,046.0 | 6,355.5 | 2.68× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,110.5 | 414.0 | 2.68× faster |
| array equiv | 1,024 elements | 1,868.5 | 696.4 | 2.68× faster |
| Output reuse: abs | 8 × 3, float64 | 395.7 | 147.2 | 2.69× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 4,536.5 | 1,687.5 | 2.69× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 7,956.0 | 2,959.0 | 2.69× faster |
| true divide | 3 elements | 357.5 | 132.8 | 2.69× faster |
| maximum | 1,024 elements | 724.2 | 268.7 | 2.70× faster |
| arange | 3 elements | 354.3 | 131.4 | 2.70× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 4,594.5 | 1,703.0 | 2.70× faster |
| flip | 3 elements | 418.6 | 155.1 | 2.70× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,085.5 | 402.0 | 2.70× faster |
| Output reuse: isfinite | 8 × 3, float64 | 403.2 | 149.3 | 2.70× faster |
| mod | 3 elements | 388.9 | 144.0 | 2.70× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,286.0 | 476.0 | 2.70× faster |
| Arguments: stack axis | 8 × 3, float64 | 2,085.5 | 771.7 | 2.70× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,261.0 | 466.5 | 2.70× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 17,019.0 | 6,295.0 | 2.70× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,124.0 | 415.5 | 2.71× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 400.9 | 148.1 | 2.71× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 12,961.0 | 4,784.0 | 2.71× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,168.5 | 1,907.5 | 2.71× faster |
| Output reuse: log1p | 512 × 3, float64 | 12,858.9 | 4,728.8 | 2.72× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,205.0 | 443.0 | 2.72× faster |
| Output reuse: isnan | 8 × 3, float64 | 405.3 | 149.0 | 2.72× faster |
| arccos | 1,024 elements | 6,379.8 | 2,345.0 | 2.72× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,115.5 | 410.0 | 2.72× faster |
| count nonzero | 3 elements | 269.8 | 99.0 | 2.73× faster |
| divide | 3 elements | 357.7 | 131.2 | 2.73× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 684.5 | 251.0 | 2.73× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 23,146.5 | 8,487.5 | 2.73× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,071.5 | 1,859.0 | 2.73× faster |
| operator.right shift | 1,024 elements | 819.0 | 300.2 | 2.73× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 23,418.5 | 8,577.0 | 2.73× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 18,814.0 | 6,888.0 | 2.73× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 19,009.5 | 6,951.5 | 2.73× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,307.5 | 476.5 | 2.74× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,652.5 | 2,058.5 | 2.75× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,291.5 | 1,198.5 | 2.75× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 1,061.5 | 386.5 | 2.75× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,393.5 | 1,235.0 | 2.75× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 3,826.0 | 1,391.5 | 2.75× faster |
| sqrt | 3 elements | 327.0 | 118.8 | 2.75× faster |
| Output reuse: isneginf | 512 × 3, float64 | 2,042.6 | 741.8 | 2.75× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,180.5 | 428.0 | 2.76× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 5,580.0 | 2,022.0 | 2.76× faster |
| Arguments: unique equal nan | 512 elements | 10,481.5 | 3,796.1 | 2.76× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,384.0 | 1,225.0 | 2.76× faster |
| Output reuse: fabs | 8 × 3, float64 | 406.2 | 147.0 | 2.76× faster |
| integer true divide | 3 elements, int64 | 836.0 | 302.4 | 2.76× faster |
| variable-count repeat | 512 elements, float64, contiguous | 14,781.0 | 5,341.0 | 2.77× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,936.0 | 698.5 | 2.77× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 4,385.0 | 1,579.0 | 2.78× faster |
| integer operator.invert | 3 elements, int64 | 352.6 | 126.9 | 2.78× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 3,796.3 | 1,366.0 | 2.78× faster |
| Output reuse: isinf | 8 × 3, float64 | 401.4 | 144.4 | 2.78× faster |
| operator.matmul | 1,024 elements | 820.3 | 295.0 | 2.78× faster |
| Output reuse: negative | 8 × 3, float64 | 416.4 | 149.6 | 2.78× faster |
| Arguments: take wrap | 512 × 3, float64 | 3,152.3 | 1,132.4 | 2.78× faster |
| integer operator.negative | 3 elements, int64 | 357.0 | 128.2 | 2.78× faster |
| vstack | 3 elements | 1,762.6 | 632.8 | 2.79× faster |
| integer divide | 3 elements, int64 | 841.0 | 301.4 | 2.79× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 3,908.5 | 1,398.5 | 2.79× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,328.0 | 475.0 | 2.80× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 5,646.0 | 2,018.0 | 2.80× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 707.0 | 252.5 | 2.80× faster |
| variable-count repeat | 512 elements, float64, reversed | 15,495.5 | 5,529.0 | 2.80× faster |
| 2D vector absolute value | pre-existing rows | 343.1 | 122.4 | 2.80× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,149.0 | 2,192.5 | 2.80× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,416.5 | 2,287.0 | 2.81× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,229.5 | 1,506.5 | 2.81× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,568.5 | 2,339.5 | 2.81× faster |
| integer operator.positive | 3 elements, int64 | 351.4 | 125.1 | 2.81× faster |
| around.decimals | 1,024 elements | 3,655.6 | 1,301.2 | 2.81× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,330.5 | 1,539.0 | 2.81× faster |
| random.rand | 3 elements | 497.8 | 176.9 | 2.81× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 1,408.5 | 500.5 | 2.81× faster |
| Output reuse: arccos | 512 × 3, float64 | 9,572.8 | 3,401.6 | 2.81× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 3,942.0 | 1,400.0 | 2.82× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 1,175.4 | 417.2 | 2.82× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,150.0 | 408.0 | 2.82× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,333.5 | 473.0 | 2.82× faster |
| column stack | 3 elements | 1,601.2 | 567.7 | 2.82× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,501.0 | 2,304.0 | 2.82× faster |
| round.decimals | 1,024 elements | 3,601.1 | 1,276.2 | 2.82× faster |
| arange | 1,024 elements | 672.6 | 238.3 | 2.82× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,562.5 | 2,323.5 | 2.82× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,451.2 | 513.5 | 2.83× faster |
| ones | 1,024 elements | 1,074.7 | 380.2 | 2.83× faster |
| 3D vector unary plus | pre-existing rows | 354.2 | 125.2 | 2.83× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,297.0 | 1,518.0 | 2.83× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 1,091.5 | 385.5 | 2.83× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 22,983.5 | 8,111.5 | 2.83× faster |
| abs | 3 elements | 343.1 | 121.0 | 2.84× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 19,074.5 | 6,724.5 | 2.84× faster |
| 2D vector unary plus | pre-existing rows | 353.9 | 124.7 | 2.84× faster |
| absolute | 3 elements | 343.7 | 121.1 | 2.84× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,243.5 | 438.0 | 2.84× faster |
| Arguments: reshape copy | 8 × 3, float64 | 1,037.8 | 365.5 | 2.84× faster |
| Arguments: take wrap | 8 × 3, float64 | 998.4 | 351.4 | 2.84× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,253.0 | 441.0 | 2.84× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 4,374.0 | 1,538.5 | 2.84× faster |
| fliplr | 3 elements | 347.3 | 122.1 | 2.84× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 4,509.5 | 1,585.0 | 2.85× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,296.0 | 455.5 | 2.85× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 5,086.2 | 1,786.2 | 2.85× faster |
| fliplr | 1,024 elements | 348.1 | 122.2 | 2.85× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,368.0 | 1,182.0 | 2.85× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 23,007.5 | 8,074.0 | 2.85× faster |
| integer operator.not equal | 3 elements, int64 | 413.1 | 144.9 | 2.85× faster |
| 3D vector absolute value | pre-existing rows | 343.6 | 120.5 | 2.85× faster |
| argmin | 1,024 elements | 1,088.2 | 381.5 | 2.85× faster |
| variable-count repeat | 512 elements, int64, reversed | 15,554.5 | 5,449.0 | 2.85× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,325.5 | 1,515.0 | 2.86× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,392.0 | 2,234.5 | 2.86× faster |
| sort | 3 elements, non-monotonic | 814.5 | 284.7 | 2.86× faster |
| inner | 1,024 elements | 818.0 | 285.8 | 2.86× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,239.5 | 433.0 | 2.86× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,305.5 | 456.0 | 2.86× faster |
| linspace: dtype=bool | 512 samples | 5,992.9 | 2,093.1 | 2.86× faster |
| variable-count repeat | 512 elements, int64, contiguous | 14,979.0 | 5,231.0 | 2.86× faster |
| diag | 3 elements | 1,012.9 | 353.7 | 2.86× faster |
| Output reuse: sign | 512 × 3, float64 | 1,614.1 | 563.0 | 2.87× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,260.0 | 1,484.5 | 2.87× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,543.0 | 1,582.5 | 2.87× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,507.5 | 1,570.0 | 2.87× faster |
| dot | 1,024 elements | 664.0 | 231.2 | 2.87× faster |
| integer operator.absolute | 3 elements, int64 | 350.6 | 121.9 | 2.88× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,499.0 | 1,563.5 | 2.88× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,596.0 | 1,248.0 | 2.88× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 7,089.5 | 2,459.8 | 2.88× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,399.5 | 1,526.0 | 2.88× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,841.8 | 638.4 | 2.89× faster |
| linspace: dtype=float64 | 512 samples | 5,463.7 | 1,892.6 | 2.89× faster |
| logical not | 3 elements | 340.1 | 117.7 | 2.89× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,457.5 | 1,196.5 | 2.89× faster |
| Arguments: take clip | 8 × 3, float64 | 993.0 | 343.4 | 2.89× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 4,417.5 | 1,527.5 | 2.89× faster |
| random.randint | 1,024 elements | 11,613.9 | 4,014.3 | 2.89× faster |
| integer operator.less equal | 3 elements, int64 | 422.5 | 145.8 | 2.90× faster |
| integer operator.less | 3 elements, int64 | 421.7 | 145.5 | 2.90× faster |
| Arguments: index range | 512 × 3, float64 | 26,637.6 | 9,187.8 | 2.90× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,152.5 | 1,086.0 | 2.90× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,243.5 | 428.0 | 2.91× faster |
| left shift | 1,024 elements | 663.0 | 228.0 | 2.91× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,528.5 | 1,213.0 | 2.91× faster |
| stack | 1,024 elements | 2,500.1 | 859.1 | 2.91× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 1,690.0 | 579.5 | 2.92× faster |
| integer operator.equal | 3 elements, int64 | 424.2 | 145.4 | 2.92× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 726.5 | 249.0 | 2.92× faster |
| integer operator.greater | 3 elements, int64 | 423.1 | 145.0 | 2.92× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,136.5 | 389.0 | 2.92× faster |
| squared length | 1,024 elements | 659.6 | 225.7 | 2.92× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,563.5 | 1,903.5 | 2.92× faster |
| integer operator.greater equal | 3 elements, int64 | 422.9 | 144.6 | 2.92× faster |
| reshape | 3 elements | 735.5 | 251.3 | 2.93× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,301.0 | 444.5 | 2.93× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 737.0 | 251.5 | 2.93× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 4,464.0 | 1,523.0 | 2.93× faster |
| in-place floor divide | 3 elements | 958.5 | 327.0 | 2.93× faster |
| sign | 1,024 elements | 1,189.6 | 405.0 | 2.94× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 1,129.5 | 384.5 | 2.94× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,452.0 | 1,515.0 | 2.94× faster |
| flatnonzero | 3 elements | 894.3 | 303.8 | 2.94× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 17,928.0 | 6,088.0 | 2.94× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 769.0 | 261.0 | 2.95× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,267.0 | 430.0 | 2.95× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 4,463.5 | 1,514.0 | 2.95× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,164.5 | 394.5 | 2.95× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,621.5 | 1,225.5 | 2.96× faster |
| integer positive | 1,024 elements, int64 | 573.4 | 194.0 | 2.96× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,075.0 | 1,040.0 | 2.96× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 3,512.0 | 1,187.5 | 2.96× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,444.5 | 1,502.5 | 2.96× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,286.0 | 434.5 | 2.96× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,276.0 | 431.0 | 2.96× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 593.9 | 200.4 | 2.96× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,521.5 | 1,524.5 | 2.97× faster |
| negative | 3 elements | 359.8 | 121.3 | 2.97× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 747.5 | 252.0 | 2.97× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,258.5 | 424.0 | 2.97× faster |
| Arguments: diff order axis | 512 × 3, float64 | 8,889.1 | 2,991.2 | 2.97× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 18,010.0 | 6,054.0 | 2.97× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,972.0 | 1,332.0 | 2.98× faster |
| ptp | 1,024 elements | 2,368.3 | 793.9 | 2.98× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,138.5 | 381.5 | 2.98× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,267.0 | 424.5 | 2.98× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,306.5 | 437.0 | 2.99× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,716.0 | 1,241.5 | 2.99× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,744.5 | 1,250.0 | 3.00× faster |
| logical not | 1,024 elements | 1,064.2 | 354.8 | 3.00× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,878.5 | 1,293.0 | 3.00× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,315.5 | 438.5 | 3.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,387.5 | 462.5 | 3.00× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,233.5 | 1,077.0 | 3.00× faster |
| fmin.different | 3 elements | 387.3 | 128.6 | 3.01× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,623.0 | 1,532.0 | 3.02× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,447.9 | 479.6 | 3.02× faster |
| Arguments: searchsorted right | 512 elements | 955.4 | 316.2 | 3.02× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,620.5 | 1,528.5 | 3.02× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,350.0 | 446.5 | 3.02× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,415.5 | 468.0 | 3.02× faster |
| expm1 | 1,024 elements | 7,434.2 | 2,456.8 | 3.03× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 738.0 | 243.5 | 3.03× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,312.5 | 433.0 | 3.03× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,225.5 | 1,064.0 | 3.03× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 3,698.0 | 1,219.5 | 3.03× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,298.0 | 428.0 | 3.03× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,753.5 | 1,236.5 | 3.04× faster |
| diag | 32 elements | 1,346.3 | 442.5 | 3.04× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,725.0 | 1,224.0 | 3.04× faster |
| Output reuse: divmod | 512 × 3, float64 | 14,921.1 | 4,896.9 | 3.05× faster |
| array equiv | 3 elements | 1,487.2 | 487.8 | 3.05× faster |
| Output reuse: isposinf | 512 × 3, float64 | 2,570.2 | 842.1 | 3.05× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 3,817.5 | 1,250.0 | 3.05× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,339.5 | 1,740.5 | 3.07× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 21,563.0 | 7,028.5 | 3.07× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 12,866.0 | 4,191.5 | 3.07× faster |
| linspace: dtype=int64 | 512 samples | 6,939.1 | 2,259.1 | 3.07× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 3,583.5 | 1,166.5 | 3.07× faster |
| broadcast arrays | 3 elements | 1,080.1 | 350.9 | 3.08× faster |
| Output reuse: floor divide | 512 × 3, float64 | 13,655.2 | 4,430.5 | 3.08× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 770.0 | 249.5 | 3.09× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,248.5 | 404.5 | 3.09× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,321.5 | 428.0 | 3.09× faster |
| bool | scalar 3 | 255.7 | 82.8 | 3.09× faster |
| ix  | 1,024 elements | 1,857.6 | 601.5 | 3.09× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,344.5 | 435.0 | 3.09× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,299.7 | 420.5 | 3.09× faster |
| eye | 2 × 2 | 1,028.0 | 332.5 | 3.09× faster |
| distance | 1,024 elements | 2,176.2 | 702.6 | 3.10× faster |
| isneginf | 1,024 elements | 1,708.1 | 551.3 | 3.10× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,303.0 | 420.5 | 3.10× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,339.0 | 432.0 | 3.10× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 3,709.0 | 1,195.0 | 3.10× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,334.5 | 429.5 | 3.11× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,108.0 | 1,321.5 | 3.11× faster |
| integer operator.true divide | 3 elements, int64 | 861.1 | 277.0 | 3.11× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,325.0 | 426.0 | 3.11× faster |
| broadcast arrays | 1,024 elements | 1,092.3 | 350.9 | 3.11× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,046.0 | 1,299.5 | 3.11× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,046.0 | 1,299.0 | 3.11× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 2,169.1 | 696.1 | 3.12× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,838.0 | 1,552.5 | 3.12× faster |
| Output reuse: clip | 8 × 3, float64 | 1,844.1 | 591.6 | 3.12× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,300.5 | 417.0 | 3.12× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,254.0 | 401.5 | 3.12× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,998.0 | 1,278.5 | 3.13× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 2,176.0 | 695.8 | 3.13× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,347.5 | 430.5 | 3.13× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 664.8 | 212.2 | 3.13× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,039.5 | 1,287.0 | 3.14× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,973.0 | 1,265.5 | 3.14× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,333.0 | 424.5 | 3.14× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,344.5 | 428.0 | 3.14× faster |
| Arguments: clip bounds | 512 × 3, float64 | 2,559.1 | 814.1 | 3.14× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,333.5 | 424.0 | 3.15× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 21,517.5 | 6,838.5 | 3.15× faster |
| array equal | 3 elements | 1,222.7 | 387.3 | 3.16× faster |
| operator.left shift | 1,024 elements | 696.6 | 220.3 | 3.16× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 2,807.2 | 887.3 | 3.16× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,444.0 | 1,720.5 | 3.16× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,291.5 | 408.0 | 3.17× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,292.0 | 408.0 | 3.17× faster |
| Arguments: clip aliases | 512 × 3, float64 | 2,961.5 | 932.9 | 3.17× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,370.0 | 431.5 | 3.17× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 18,239.0 | 5,744.5 | 3.18× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 1,022.0 | 321.5 | 3.18× faster |
| full | 1,024 elements | 966.5 | 303.7 | 3.18× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,399.0 | 1,696.0 | 3.18× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 18,362.0 | 5,768.0 | 3.18× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,001.5 | 1,256.5 | 3.18× faster |
| Array method: prod | 3 elements | 641.4 | 201.4 | 3.18× faster |
| Output reuse: fmin | 8 × 3, float64 | 672.2 | 210.5 | 3.19× faster |
| Array protocol: contains | 1,024 int64 elements | 1,752.9 | 548.6 | 3.20× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,120.0 | 1,602.0 | 3.20× faster |
| ix  | 3 elements | 1,847.7 | 577.8 | 3.20× faster |
| Arguments: index range | 8 × 3, float64 | 2,061.8 | 643.2 | 3.21× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,937.7 | 604.2 | 3.21× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,133.5 | 1,288.5 | 3.21× faster |
| trace | 32 × 32 | 988.0 | 307.6 | 3.21× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,995.5 | 1,553.5 | 3.22× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 365.1 | 113.5 | 3.22× faster |
| Output reuse: fmax | 8 × 3, float64 | 662.0 | 205.7 | 3.22× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,963.5 | 1,230.5 | 3.22× faster |
| Output reuse: fmax | 512 × 3, float64 | 1,374.2 | 425.9 | 3.23× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 665.9 | 206.2 | 3.23× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 21,734.0 | 6,718.0 | 3.24× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 22,050.0 | 6,815.5 | 3.24× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 2,846.9 | 878.6 | 3.24× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,737.0 | 1,461.5 | 3.24× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,974.5 | 1,534.0 | 3.24× faster |
| in-place power | 3 elements | 454.0 | 140.0 | 3.24× faster |
| 3D vector negation | pre-existing rows | 363.4 | 112.0 | 3.24× faster |
| nanmin | 1,024 elements, finite/NaN | 2,877.9 | 886.9 | 3.24× faster |
| diff | 3 elements | 1,679.0 | 517.1 | 3.25× faster |
| Array protocol: reversed | 1,024 int64 elements | 26,252.0 | 8,071.0 | 3.25× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 3,833.5 | 1,178.5 | 3.25× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,223.5 | 376.0 | 3.25× faster |
| Output reuse: minimum | 512 × 3, float64 | 1,400.0 | 430.2 | 3.25× faster |
| degrees | 1,024 elements | 1,757.3 | 538.7 | 3.26× faster |
| bool | scalar 1,024 | 273.4 | 83.8 | 3.26× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,345.0 | 412.0 | 3.26× faster |
| 2D vector negation | pre-existing rows | 362.8 | 111.1 | 3.27× faster |
| stack | 3 elements | 1,710.1 | 523.5 | 3.27× faster |
| rad2deg | 1,024 elements | 1,749.5 | 535.5 | 3.27× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,679.0 | 1,430.0 | 3.27× faster |
| linspace: retstep=True | 512 samples | 5,036.0 | 1,538.8 | 3.27× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 1,061.5 | 324.3 | 3.27× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,988.5 | 1,218.5 | 3.27× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,390.0 | 424.5 | 3.27× faster |
| log10 | 1,024 elements | 9,332.1 | 2,846.1 | 3.28× faster |
| ones like | 1,024 elements | 1,371.8 | 418.3 | 3.28× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 806.5 | 245.5 | 3.29× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,485.9 | 451.7 | 3.29× faster |
| cumsum | 1,024 elements | 3,840.5 | 1,167.4 | 3.29× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,144.0 | 1,561.5 | 3.29× faster |
| Output reuse: stack | 8 × 3, float64 | 2,178.8 | 661.2 | 3.30× faster |
| Output reuse: ptp | 8 × 3, float64 | 3,169.4 | 961.7 | 3.30× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 1,121.0 | 339.9 | 3.30× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,149.0 | 1,258.0 | 3.30× faster |
| Output reuse: fmin | 512 × 3, float64 | 1,397.1 | 423.6 | 3.30× faster |
| Output reuse: maximum | 512 × 3, float64 | 1,408.5 | 426.7 | 3.30× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 6,189.5 | 1,873.5 | 3.30× faster |
| Array method: prod | 1,024 elements | 1,697.8 | 513.6 | 3.31× faster |
| moveaxis | 1 × 3 | 2,072.6 | 626.7 | 3.31× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,472.1 | 444.1 | 3.31× faster |
| moveaxis | 16 × 64 | 2,076.5 | 626.1 | 3.32× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,388.5 | 418.5 | 3.32× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,114.5 | 335.5 | 3.32× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,471.9 | 443.0 | 3.32× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 703.6 | 211.7 | 3.32× faster |
| Array method: min | 3 elements | 535.5 | 161.1 | 3.32× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,346.5 | 405.0 | 3.32× faster |
| Output reuse: argmax | 8 × 3, float64 | 888.4 | 267.2 | 3.32× faster |
| Output reuse: expm1 | 512 × 3, float64 | 11,570.1 | 3,479.2 | 3.33× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,122.0 | 1,239.0 | 3.33× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,933.0 | 1,482.5 | 3.33× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,340.5 | 402.0 | 3.33× faster |
| Output reuse: argmin | 8 × 3, float64 | 888.3 | 266.3 | 3.34× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 3,660.5 | 1,097.0 | 3.34× faster |
| integer operator.positive | 1,024 elements, int64 | 629.5 | 188.5 | 3.34× faster |
| hstack | 1,024 elements | 1,850.3 | 553.8 | 3.34× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,942.6 | 581.1 | 3.34× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,360.0 | 406.0 | 3.35× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,107.5 | 330.0 | 3.36× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 2,407.6 | 717.2 | 3.36× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,359.0 | 403.5 | 3.37× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 12,134.0 | 3,601.5 | 3.37× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,984.5 | 1,181.0 | 3.37× faster |
| Array method: sum | 1,024 elements | 766.1 | 227.0 | 3.37× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 11,416.5 | 3,379.0 | 3.38× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,345.0 | 398.0 | 3.38× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 1,006.0 | 297.5 | 3.38× faster |
| in-place left shift | 1,024 elements | 1,179.5 | 348.5 | 3.38× faster |
| Output reuse: log10 | 512 × 3, float64 | 13,662.0 | 4,036.5 | 3.38× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,632.5 | 1,368.5 | 3.39× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,279.0 | 376.5 | 3.40× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 18,489.5 | 5,426.5 | 3.41× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 12,259.0 | 3,597.5 | 3.41× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 11,381.0 | 3,339.0 | 3.41× faster |
| trace | 1 × 3 | 975.6 | 285.8 | 3.41× faster |
| vector norm: ord=0, axis=0 | 512 elements | 3,134.0 | 917.8 | 3.41× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 6,063.5 | 1,768.0 | 3.43× faster |
| eye | 32 × 32 | 1,448.7 | 422.2 | 3.43× faster |
| in-place power | 1,024 elements | 810.5 | 236.0 | 3.43× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 2,124.5 | 618.5 | 3.43× faster |
| Array method: any | 3 elements | 1,142.7 | 332.3 | 3.44× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,824.5 | 1,402.0 | 3.44× faster |
| full like | 1,024 elements | 1,194.8 | 347.1 | 3.44× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,922.5 | 1,138.0 | 3.45× faster |
| Output reuse: degrees | 512 × 3, float64 | 2,430.2 | 705.0 | 3.45× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 6,122.5 | 1,773.0 | 3.45× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,806.5 | 1,390.0 | 3.46× faster |
| sum method: out | 8 × 4 × 3, float64 | 1,858.8 | 536.7 | 3.46× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 12,181.0 | 3,504.0 | 3.48× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 4,906.0 | 1,410.5 | 3.48× faster |
| rollaxis | 1 × 3 | 611.4 | 175.7 | 3.48× faster |
| where(condition): 2d | 512 × 2 | 5,463.0 | 1,568.6 | 3.48× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,292.0 | 945.0 | 3.48× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 4,973.0 | 1,427.5 | 3.48× faster |
| isposinf | 1,024 elements | 2,151.8 | 617.1 | 3.49× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 11,281.5 | 3,228.5 | 3.49× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 21,010.5 | 6,008.0 | 3.50× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 4,929.5 | 1,409.0 | 3.50× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,488.5 | 425.0 | 3.50× faster |
| take | 3 elements | 890.3 | 254.2 | 3.50× faster |
| Arguments: index tuple | 512 × 3, float64 | 1,542.7 | 440.2 | 3.50× faster |
| Output reuse: round | 512 × 3, float64 | 1,401.4 | 399.6 | 3.51× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 12,402.5 | 3,531.0 | 3.51× faster |
| cross | 1,024 × 3 | 22,362.2 | 6,363.8 | 3.51× faster |
| Array method: max | 3 elements | 561.3 | 159.5 | 3.52× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 3,562.9 | 1,012.0 | 3.52× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 19,594.5 | 5,562.5 | 3.52× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,700.5 | 1,334.0 | 3.52× faster |
| rollaxis | 16 × 64 | 616.6 | 174.9 | 3.53× faster |
| ravel multi index | 3 elements | 924.1 | 261.7 | 3.53× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,815.0 | 1,363.0 | 3.53× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 1,146.7 | 324.3 | 3.54× faster |
| Output reuse: minimum | 8 × 3, float64 | 667.9 | 188.8 | 3.54× faster |
| intp | scalar 3 | 289.3 | 81.7 | 3.54× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,717.5 | 1,331.5 | 3.54× faster |
| nanmax | 1,024 elements, finite/NaN | 2,860.9 | 807.1 | 3.54× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,699.0 | 1,325.0 | 3.55× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,666.5 | 1,033.5 | 3.55× faster |
| logical or | 1,024 elements | 1,598.9 | 450.4 | 3.55× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 19,917.0 | 5,608.0 | 3.55× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,602.5 | 1,295.5 | 3.55× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,674.5 | 1,315.5 | 3.55× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,496.0 | 420.5 | 3.56× faster |
| Output reuse: copysign | 8 × 3, float64 | 658.5 | 185.0 | 3.56× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,587.0 | 1,288.5 | 3.56× faster |
| sin out | 512 elements | 4,003.7 | 1,123.0 | 3.57× faster |
| linspace: endpoint=False | 512 samples | 4,519.7 | 1,267.1 | 3.57× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 21,466.5 | 6,012.5 | 3.57× faster |
| Output reuse: cos | 512 × 3, float64 | 10,682.9 | 2,991.8 | 3.57× faster |
| int64 | scalar 3 | 291.8 | 81.7 | 3.57× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 1,786.5 | 500.0 | 3.57× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 19,121.0 | 5,348.0 | 3.58× faster |
| int64 | scalar 1,024 | 291.8 | 81.5 | 3.58× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,554.5 | 1,272.0 | 3.58× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 11,614.0 | 3,243.0 | 3.58× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,574.0 | 1,277.0 | 3.58× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 6,318.5 | 1,762.5 | 3.58× faster |
| intp | scalar 1,024 | 289.7 | 80.7 | 3.59× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 3,674.4 | 1,020.5 | 3.60× faster |
| Output reuse: maximum | 8 × 3, float64 | 676.2 | 187.6 | 3.60× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 11,391.5 | 3,160.0 | 3.60× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 1,194.9 | 331.4 | 3.61× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,629.0 | 1,004.0 | 3.61× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,571.0 | 1,538.5 | 3.62× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 1,203.9 | 332.2 | 3.62× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 27,689.0 | 7,633.0 | 3.63× faster |
| Arguments: fromiter count | 512 Python integers | 10,353.5 | 2,851.2 | 3.63× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 10,856.0 | 2,986.5 | 3.64× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,944.0 | 1,359.0 | 3.64× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 11,740.5 | 3,223.5 | 3.64× faster |
| sin | 1,024 elements | 6,844.4 | 1,878.7 | 3.64× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,598.5 | 1,536.5 | 3.64× faster |
| Arguments: searchsorted right | 8 elements | 928.0 | 254.5 | 3.65× faster |
| Array protocol: iter | 1,024 int64 elements | 29,010.2 | 7,954.2 | 3.65× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,689.5 | 1,285.5 | 3.65× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,591.5 | 1,255.5 | 3.66× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 10,620.0 | 2,899.0 | 3.66× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 11,665.5 | 3,182.5 | 3.67× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,591.0 | 1,252.0 | 3.67× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 11,346.0 | 3,086.0 | 3.68× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,620.5 | 1,527.0 | 3.68× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,573.5 | 1,240.5 | 3.69× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 3,695.2 | 1,002.1 | 3.69× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,677.0 | 1,538.0 | 3.69× faster |
| Output reuse: sin | 512 × 3, float64 | 10,230.1 | 2,766.6 | 3.70× faster |
| argwhere | 1,024 elements | 5,085.4 | 1,373.4 | 3.70× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,573.0 | 1,235.0 | 3.70× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,690.5 | 1,536.5 | 3.70× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 2,217.9 | 598.1 | 3.71× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,083.5 | 1,369.5 | 3.71× faster |
| Arguments: index memoryview | 512 × 3, float64 | 7,390.6 | 1,988.5 | 3.72× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 13,267.0 | 3,569.5 | 3.72× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,616.5 | 1,242.0 | 3.72× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 3,601.5 | 967.5 | 3.72× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,600.0 | 1,235.0 | 3.72× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 13,311.0 | 3,572.5 | 3.73× faster |
| Arguments: index tuple | 8 × 3, float64 | 1,571.0 | 420.3 | 3.74× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 10,962.5 | 2,930.0 | 3.74× faster |
| Array protocol: iter | 3 int64 elements | 572.8 | 152.9 | 3.75× faster |
| linalg.norm | 1,024 elements | 1,171.5 | 312.3 | 3.75× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,074.0 | 1,352.5 | 3.75× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 3,248.8 | 864.9 | 3.76× faster |
| Output reuse: positive | 512 × 3, float64 | 1,019.2 | 270.9 | 3.76× faster |
| cos | 1,024 elements | 7,613.0 | 2,021.8 | 3.77× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 3,730.1 | 989.4 | 3.77× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 10,977.5 | 2,911.0 | 3.77× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 11,755.5 | 3,111.5 | 3.78× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,781.0 | 1,263.0 | 3.79× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,035.0 | 1,325.5 | 3.80× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,841.5 | 1,274.5 | 3.80× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,643.0 | 1,221.0 | 3.80× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 1,528.5 | 401.0 | 3.81× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 19,806.0 | 5,190.0 | 3.82× faster |
| Output reuse: equal | 8 × 3, float64 | 643.3 | 168.5 | 3.82× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 11,891.0 | 3,114.5 | 3.82× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 2,588.5 | 677.5 | 3.82× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,766.5 | 1,246.0 | 3.83× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 13,422.0 | 3,498.0 | 3.84× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,180.0 | 307.5 | 3.84× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 20,483.5 | 5,337.0 | 3.84× faster |
| fromiter | 1,024 elements | 19,892.6 | 5,182.8 | 3.84× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 4,936.5 | 1,286.0 | 3.84× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 3,194.0 | 832.0 | 3.84× faster |
| Output reuse: less | 8 × 3, float64 | 650.6 | 169.2 | 3.85× faster |
| clip | 1,024 elements | 2,232.7 | 580.1 | 3.85× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,161.0 | 1,080.5 | 3.85× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 5,151.5 | 1,335.0 | 3.86× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,747.5 | 1,488.5 | 3.86× faster |
| Output reuse: tan | 512 × 3, float64 | 11,169.7 | 2,891.8 | 3.86× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,018.0 | 1,040.0 | 3.86× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,226.5 | 1,609.5 | 3.87× faster |
| Output reuse: not equal | 8 × 3, float64 | 647.7 | 166.9 | 3.88× faster |
| Output reuse: less equal | 8 × 3, float64 | 646.4 | 166.5 | 3.88× faster |
| fabs | 1,024 elements | 1,769.9 | 455.3 | 3.89× faster |
| Output reuse: greater | 8 × 3, float64 | 643.0 | 165.4 | 3.89× faster |
| 2D vector addition | indexed row, tuple as left operand | 840.2 | 216.0 | 3.89× faster |
| 2D vector addition | indexed row, tuple as right operand | 854.4 | 219.5 | 3.89× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 7,287.5 | 1,871.5 | 3.89× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 13,399.5 | 3,439.0 | 3.90× faster |
| expand dims | 1,024 elements | 1,267.1 | 325.2 | 3.90× faster |
| outer | 1,024 elements | 12,136.5 | 3,114.2 | 3.90× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,232.0 | 1,082.0 | 3.91× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 2,021.6 | 516.8 | 3.91× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 10,927.0 | 2,790.5 | 3.92× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,708.5 | 1,456.0 | 3.92× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 2,368.4 | 602.8 | 3.93× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 7,021.0 | 1,786.0 | 3.93× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 839.5 | 213.2 | 3.94× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,393.0 | 353.5 | 3.94× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 5,043.0 | 1,279.0 | 3.94× faster |
| amin | 1,024 elements | 1,429.5 | 362.0 | 3.95× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 4,092.5 | 1,035.5 | 3.95× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 5,475.0 | 1,384.5 | 3.95× faster |
| identity | 2 × 2 | 1,406.6 | 355.3 | 3.96× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,491.0 | 1,638.5 | 3.96× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 858.5 | 216.5 | 3.97× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 9,515.5 | 2,398.2 | 3.97× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 4,971.5 | 1,251.0 | 3.97× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 853.0 | 214.6 | 3.97× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,050.5 | 1,520.0 | 3.98× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 20,902.5 | 5,240.0 | 3.99× faster |
| Output reuse: logical not | 512 × 3, float64 | 1,502.8 | 375.8 | 4.00× faster |
| Output reuse: copysign | 512 × 3, float64 | 1,886.1 | 471.5 | 4.00× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 1,126.8 | 281.6 | 4.00× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,408.5 | 352.0 | 4.00× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 874.8 | 218.3 | 4.01× faster |
| expand dims | 3 elements | 1,306.0 | 325.7 | 4.01× faster |
| Output reuse: greater equal | 8 × 3, float64 | 650.6 | 162.1 | 4.01× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,310.5 | 575.5 | 4.01× faster |
| 3D vector addition | indexed row, tuple as left operand | 878.6 | 218.7 | 4.02× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 10,848.0 | 2,696.5 | 4.02× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,303.0 | 572.0 | 4.03× faster |
| broadcast shapes | 3 elements | 1,103.5 | 273.8 | 4.03× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 12,801.0 | 3,173.5 | 4.03× faster |
| Output reuse: argmin | 512 × 3, float64 | 4,008.7 | 993.6 | 4.03× faster |
| Arguments: full like shape | 8 × 3, float64 | 1,146.1 | 283.7 | 4.04× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 867.6 | 214.6 | 4.04× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 871.5 | 215.5 | 4.04× faster |
| 3D vector addition | indexed row, tuple as right operand | 899.4 | 221.5 | 4.06× faster |
| bincount | 1,024 elements | 1,283.6 | 315.6 | 4.07× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 5,538.5 | 1,361.0 | 4.07× faster |
| unique: return index | 512 elements | 14,290.2 | 3,510.9 | 4.07× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 21,426.0 | 5,264.0 | 4.07× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 21,974.0 | 5,396.0 | 4.07× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 19,785.5 | 4,856.5 | 4.07× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,003.0 | 1,467.5 | 4.09× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 12,914.5 | 3,157.0 | 4.09× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,183.5 | 1,267.0 | 4.09× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 858.2 | 209.6 | 4.09× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,393.0 | 340.0 | 4.10× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 886.8 | 216.4 | 4.10× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 6,696.0 | 1,633.5 | 4.10× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,820.5 | 931.5 | 4.10× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 12,833.5 | 3,126.5 | 4.10× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,291.0 | 314.5 | 4.10× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 12,654.5 | 3,080.5 | 4.11× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,717.0 | 903.0 | 4.12× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 2,905.3 | 704.8 | 4.12× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 5,182.5 | 1,257.0 | 4.12× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 22,169.5 | 5,377.0 | 4.12× faster |
| amax | 1,024 elements | 1,430.0 | 346.5 | 4.13× faster |
| Arguments: ones like shape | 8 × 3, float64 | 1,150.6 | 278.3 | 4.13× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,330.0 | 563.0 | 4.14× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,379.5 | 574.0 | 4.15× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 856.1 | 206.4 | 4.15× faster |
| around | 1,024 elements | 1,333.1 | 321.4 | 4.15× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,244.0 | 1,263.0 | 4.15× faster |
| tan | 1,024 elements | 8,137.2 | 1,955.6 | 4.16× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,334.0 | 320.5 | 4.16× faster |
| broadcast shapes | 1,024 elements | 1,140.4 | 273.8 | 4.17× faster |
| full | 3 elements | 704.2 | 168.8 | 4.17× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 903.1 | 216.2 | 4.18× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,262.0 | 541.5 | 4.18× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,388.5 | 332.0 | 4.18× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,209.5 | 1,245.0 | 4.18× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,471.0 | 590.5 | 4.18× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 2,714.4 | 647.8 | 4.19× faster |
| identity | 32 × 32 | 1,878.7 | 447.9 | 4.19× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 4,207.5 | 1,001.5 | 4.20× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 21,855.0 | 5,200.5 | 4.20× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,570.5 | 611.0 | 4.21× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,187.5 | 1,232.5 | 4.21× faster |
| positive | 1,024 elements | 835.0 | 198.3 | 4.21× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 883.9 | 209.9 | 4.21× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 1,086.5 | 258.0 | 4.21× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,386.5 | 329.0 | 4.21× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 895.3 | 212.4 | 4.22× faster |
| full like | 3 elements | 886.2 | 210.2 | 4.22× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,382.5 | 1,039.0 | 4.22× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,517.5 | 359.0 | 4.23× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,295.0 | 542.5 | 4.23× faster |
| in-place bitwise or | 1,024 elements | 1,151.5 | 272.0 | 4.23× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,687.5 | 633.0 | 4.25× faster |
| meshgrid | two 32-element vectors | 11,379.6 | 2,679.2 | 4.25× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,292.5 | 304.0 | 4.25× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,366.0 | 556.0 | 4.26× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,263.0 | 1,001.5 | 4.26× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,496.0 | 585.5 | 4.26× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,671.3 | 392.0 | 4.26× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,632.0 | 617.0 | 4.27× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,468.0 | 578.5 | 4.27× faster |
| Output reuse: sum | 512 × 3, float64 | 8,904.4 | 2,084.7 | 4.27× faster |
| Output reuse: std | 512 × 3, float64 | 28,650.1 | 6,704.4 | 4.27× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 5,473.0 | 1,280.0 | 4.28× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,279.0 | 1,234.0 | 4.28× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 21,548.5 | 5,034.5 | 4.28× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 4,183.0 | 976.5 | 4.28× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 21,310.5 | 4,965.5 | 4.29× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,395.0 | 325.0 | 4.29× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,471.0 | 575.5 | 4.29× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,354.5 | 1,246.5 | 4.30× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,614.5 | 608.5 | 4.30× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,389.5 | 556.0 | 4.30× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,417.0 | 329.5 | 4.30× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,468.5 | 573.5 | 4.30× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 2,367.0 | 549.0 | 4.31× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,639.5 | 611.5 | 4.32× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,099.0 | 254.5 | 4.32× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 12,793.9 | 2,959.9 | 4.32× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,297.0 | 531.0 | 4.33× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 6,004.5 | 1,387.5 | 4.33× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 1,091.5 | 252.0 | 4.33× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 2,764.7 | 637.8 | 4.33× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,477.0 | 340.0 | 4.34× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,622.0 | 603.0 | 4.35× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 5,447.4 | 1,252.2 | 4.35× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 3,459.7 | 795.0 | 4.35× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,498.5 | 574.0 | 4.35× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,618.5 | 601.5 | 4.35× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,413.0 | 554.0 | 4.36× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,420.0 | 326.0 | 4.36× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 4,091.0 | 937.0 | 4.37× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,371.0 | 541.5 | 4.38× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 3,379.8 | 771.8 | 4.38× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,419.5 | 552.0 | 4.38× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 5,369.0 | 1,224.0 | 4.39× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 4,218.0 | 959.5 | 4.40× faster |
| Output reuse: right shift | 8 × 3, int64 | 748.7 | 170.3 | 4.40× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,707.0 | 387.5 | 4.41× faster |
| Array method: any | 1,024 elements | 1,458.8 | 330.6 | 4.41× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,546.0 | 576.5 | 4.42× faster |
| in-place bitwise xor | 1,024 elements | 1,117.5 | 253.0 | 4.42× faster |
| repeat | 3 elements | 858.1 | 194.0 | 4.42× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,502.0 | 565.5 | 4.42× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,828.1 | 412.9 | 4.43× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,176.0 | 491.0 | 4.43× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,567.0 | 579.0 | 4.43× faster |
| Output reuse: var | 512 × 3, float64 | 27,688.0 | 6,241.5 | 4.44× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 5,243.5 | 1,182.0 | 4.44× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,366.0 | 307.5 | 4.44× faster |
| integer power | 1,024 elements, int64 | 2,356.7 | 530.4 | 4.44× faster |
| in-place bitwise and | 1,024 elements | 1,160.0 | 261.0 | 4.44× faster |
| integer pow | 1,024 elements, int64 | 2,358.8 | 529.7 | 4.45× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,292.5 | 514.0 | 4.46× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,311.0 | 517.5 | 4.47× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,119.0 | 250.0 | 4.48× faster |
| broadcast to | 3 elements | 2,044.4 | 456.7 | 4.48× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,118.0 | 249.0 | 4.49× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,573.5 | 573.0 | 4.49× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,659.0 | 592.0 | 4.49× faster |
| interp | 1,024 elements | 7,295.0 | 1,624.1 | 4.49× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,558.5 | 569.5 | 4.49× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,615.0 | 1,027.0 | 4.49× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 1,115.0 | 248.0 | 4.50× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,731.0 | 1,051.0 | 4.50× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 5,163.0 | 1,146.5 | 4.50× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,862.9 | 413.6 | 4.50× faster |
| Output reuse: remainder | 512 × 3, float64 | 12,126.7 | 2,690.5 | 4.51× faster |
| vecdot | 3 elements | 689.9 | 152.8 | 4.52× faster |
| round | 1,024 elements | 1,260.2 | 278.9 | 4.52× faster |
| broadcast to | 1,024 elements | 2,073.7 | 458.8 | 4.52× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 751.2 | 166.1 | 4.52× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,119.5 | 247.5 | 4.52× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 5,102.5 | 1,127.0 | 4.53× faster |
| Arguments: std dtype | 512 × 3, float64 | 29,078.8 | 6,417.6 | 4.53× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,810.5 | 1,061.5 | 4.53× faster |
| Arguments: std ddof | 512 × 3, float64 | 28,999.9 | 6,399.2 | 4.53× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,347.5 | 518.0 | 4.53× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,520.0 | 556.0 | 4.53× faster |
| determinant | 32 × 32 | 9,566.2 | 2,108.5 | 4.54× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,618.5 | 576.5 | 4.54× faster |
| linalg.det | 32 × 32 | 9,628.4 | 2,119.2 | 4.54× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 5,421.0 | 1,191.5 | 4.55× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 746.3 | 164.0 | 4.55× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 750.0 | 164.8 | 4.55× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,440.0 | 316.0 | 4.56× faster |
| matmul | 3 elements | 731.4 | 160.5 | 4.56× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,451.5 | 318.5 | 4.56× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 2,521.0 | 552.0 | 4.57× faster |
| integer operator.power | 1,024 elements, int64 | 2,374.5 | 519.6 | 4.57× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,709.5 | 591.5 | 4.58× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,789.5 | 1,263.0 | 4.58× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,233.5 | 269.0 | 4.59× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 5,726.0 | 1,246.5 | 4.59× faster |
| Output reuse: left shift | 8 × 3, int64 | 748.5 | 162.9 | 4.59× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 5,166.0 | 1,123.5 | 4.60× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 20,920.0 | 4,542.5 | 4.61× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,298.5 | 499.0 | 4.61× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,027.0 | 1,307.5 | 4.61× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,111.0 | 241.0 | 4.61× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 5,370.0 | 1,164.5 | 4.61× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 5,313.5 | 1,152.0 | 4.61× faster |
| array | 1,024 elements | 30,372.4 | 6,578.0 | 4.62× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,592.0 | 561.0 | 4.62× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,261.0 | 489.0 | 4.62× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 5,774.5 | 1,246.5 | 4.63× faster |
| Arguments: diff order axis | 8 × 3, float64 | 3,770.9 | 813.5 | 4.64× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 807.5 | 174.0 | 4.64× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,900.5 | 840.0 | 4.64× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,576.5 | 554.5 | 4.65× faster |
| Arguments: std correction | 512 × 3, float64 | 29,190.7 | 6,281.5 | 4.65× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,296.0 | 494.0 | 4.65× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,580.5 | 555.0 | 4.65× faster |
| Arguments: var dtype | 512 × 3, float64 | 27,998.7 | 6,018.7 | 4.65× faster |
| Arguments: var ddof | 512 × 3, float64 | 28,416.2 | 6,100.8 | 4.66× faster |
| 2D vector addition | existing row, tuple as right operand | 690.6 | 148.2 | 4.66× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 6,475.5 | 1,389.5 | 4.66× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,639.0 | 566.0 | 4.66× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 20,539.0 | 4,400.0 | 4.67× faster |
| Arguments: var correction | 512 × 3, float64 | 28,318.5 | 6,065.4 | 4.67× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,555.0 | 547.0 | 4.67× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,466.0 | 527.5 | 4.67× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 20,540.5 | 4,391.5 | 4.68× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 20,778.5 | 4,442.0 | 4.68× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 954.5 | 204.0 | 4.68× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,284.5 | 274.5 | 4.68× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 21,646.5 | 4,625.0 | 4.68× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 10,244.7 | 2,188.8 | 4.68× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 20,836.0 | 4,451.0 | 4.68× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,259.5 | 269.0 | 4.68× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 21,585.5 | 4,607.5 | 4.68× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 21,037.0 | 4,490.0 | 4.69× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 1,092.0 | 233.0 | 4.69× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,659.0 | 567.0 | 4.69× faster |
| where | 3 elements | 816.7 | 174.0 | 4.69× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,119.5 | 238.5 | 4.69× faster |
| ravel multi index | 1,024 elements | 5,946.3 | 1,266.7 | 4.69× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,383.0 | 507.5 | 4.70× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,668.0 | 568.0 | 4.70× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 670.9 | 142.8 | 4.70× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 5,324.5 | 1,131.0 | 4.71× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 5,405.5 | 1,147.0 | 4.71× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,553.5 | 541.0 | 4.72× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 5,988.0 | 1,268.5 | 4.72× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 878.5 | 186.0 | 4.72× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 953.3 | 201.8 | 4.72× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 5,532.5 | 1,170.5 | 4.73× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 5,307.0 | 1,122.5 | 4.73× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,084.5 | 229.0 | 4.74× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,118.0 | 236.0 | 4.74× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 26,240.0 | 5,537.5 | 4.74× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,721.0 | 574.0 | 4.74× faster |
| nonzero | 1,024 elements | 2,909.0 | 613.6 | 4.74× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,732.0 | 575.5 | 4.75× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 889.5 | 187.0 | 4.76× faster |
| count nonzero | 1,024 elements | 780.8 | 163.9 | 4.76× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 886.5 | 186.0 | 4.77× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 1,166.0 | 244.5 | 4.77× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,409.0 | 505.0 | 4.77× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,567.5 | 538.0 | 4.77× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,580.0 | 540.0 | 4.78× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,633.0 | 551.0 | 4.78× faster |
| Output reuse: radians | 512 × 3, float64 | 2,414.0 | 505.1 | 4.78× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,042.5 | 844.5 | 4.79× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,804.5 | 585.7 | 4.79× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 26,419.5 | 5,515.0 | 4.79× faster |
| 2D vector addition | existing row, tuple as left operand | 695.2 | 145.1 | 4.79× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 3,460.4 | 721.5 | 4.80× faster |
| flatnonzero | 1,024 elements | 3,398.6 | 708.1 | 4.80× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,556.0 | 532.5 | 4.80× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 2,448.0 | 510.0 | 4.80× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,502.5 | 521.0 | 4.80× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 694.3 | 144.5 | 4.80× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 4,143.0 | 861.0 | 4.81× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,529.5 | 525.0 | 4.82× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,377.0 | 285.5 | 4.82× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,929.0 | 813.5 | 4.83× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,186.0 | 245.5 | 4.83× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 693.8 | 143.5 | 4.83× faster |
| 3D vector addition | existing row, tuple as right operand | 724.6 | 149.6 | 4.84× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 5,120.5 | 1,055.5 | 4.85× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,629.5 | 542.0 | 4.85× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,649.0 | 546.0 | 4.85× faster |
| 2D vector subtraction | existing row, tuple as left operand | 694.9 | 143.2 | 4.85× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 908.0 | 187.0 | 4.86× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,540.0 | 523.0 | 4.86× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 4,359.0 | 897.5 | 4.86× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,580.5 | 531.0 | 4.86× faster |
| outer | 3 elements | 1,689.5 | 347.6 | 4.86× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 5,288.0 | 1,087.5 | 4.86× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,548.5 | 522.5 | 4.88× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,531.5 | 519.0 | 4.88× faster |
| Output reuse: stack | 512 × 3, float64 | 7,048.5 | 1,444.8 | 4.88× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,133.5 | 1,255.0 | 4.89× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 2,341.5 | 479.0 | 4.89× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,738.5 | 968.5 | 4.89× faster |
| 2D vector subtraction | existing row, tuple as right operand | 686.7 | 140.3 | 4.89× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,990.5 | 1,019.5 | 4.90× faster |
| interp.unordered | 1,024 elements | 61,551.0 | 12,573.8 | 4.90× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,558.5 | 522.5 | 4.90× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 706.6 | 144.3 | 4.90× faster |
| zeros like: dtype=bool | 8 elements | 1,023.1 | 208.9 | 4.90× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,542.5 | 519.0 | 4.90× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,151.5 | 235.0 | 4.90× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,385.0 | 282.5 | 4.90× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,549.5 | 519.5 | 4.91× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,204.5 | 245.0 | 4.92× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,880.5 | 1,196.0 | 4.92× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 3,507.4 | 713.0 | 4.92× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,693.5 | 547.5 | 4.92× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 5,126.5 | 1,042.0 | 4.92× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,492.5 | 506.0 | 4.93× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,562.0 | 520.0 | 4.93× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,659.5 | 539.5 | 4.93× faster |
| Arguments: array split axis | 8 × 3, float64 | 5,094.2 | 1,032.8 | 4.93× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,548.5 | 516.5 | 4.93× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,466.0 | 499.5 | 4.94× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,558.5 | 518.0 | 4.94× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,551.5 | 515.0 | 4.95× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 679.8 | 137.2 | 4.95× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,486.5 | 501.5 | 4.96× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 5,264.5 | 1,061.5 | 4.96× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 5,145.5 | 1,037.5 | 4.96× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,539.5 | 512.0 | 4.96× faster |
| 3D vector addition | existing row, tuple as left operand | 728.8 | 146.9 | 4.96× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 2,436.5 | 489.0 | 4.98× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 728.2 | 146.0 | 4.99× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 18,169.6 | 3,632.8 | 5.00× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,519.0 | 503.0 | 5.01× faster |
| Arguments: array split axis | 512 × 3, float64 | 5,160.6 | 1,030.3 | 5.01× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 5,254.5 | 1,049.0 | 5.01× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 725.2 | 144.7 | 5.01× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,277.0 | 852.5 | 5.02× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,684.0 | 534.5 | 5.02× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,461.5 | 490.0 | 5.02× faster |
| Output reuse: logical xor | 512 × 3, float64 | 2,078.3 | 413.1 | 5.03× faster |
| 3D vector subtraction | existing row, tuple as left operand | 728.1 | 144.7 | 5.03× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 27,299.0 | 5,401.0 | 5.05× faster |
| repeat | 1,024 elements | 2,844.1 | 562.6 | 5.06× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 6,507.0 | 1,286.5 | 5.06× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,733.0 | 539.5 | 5.07× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,637.0 | 520.5 | 5.07× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,167.0 | 230.0 | 5.07× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 2,622.0 | 515.5 | 5.09× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,642.0 | 912.0 | 5.09× faster |
| Output reuse: cumprod | 512 × 3, float64 | 8,637.1 | 1,695.9 | 5.09× faster |
| 3D vector subtraction | existing row, tuple as right operand | 722.2 | 141.5 | 5.10× faster |
| integer operator.matmul | 3 elements, int64 | 721.4 | 141.2 | 5.11× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 27,610.0 | 5,403.5 | 5.11× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 2,568.5 | 502.5 | 5.11× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,546.0 | 498.0 | 5.11× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 709.8 | 138.8 | 5.11× faster |
| Array method: sum | 3 elements | 527.5 | 103.1 | 5.12× faster |
| linspace | 1,024 elements | 5,121.4 | 1,000.4 | 5.12× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,560.0 | 498.5 | 5.14× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,623.0 | 510.5 | 5.14× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,610.0 | 507.5 | 5.14× faster |
| prod | 1,024 elements | 2,400.7 | 466.1 | 5.15× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 9,405.5 | 1,817.7 | 5.17× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,582.5 | 498.5 | 5.18× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 4,334.5 | 834.0 | 5.20× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,593.0 | 498.0 | 5.21× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 968.5 | 185.5 | 5.22× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,599.0 | 497.0 | 5.23× faster |
| deg2rad | 1,024 elements | 1,728.5 | 329.7 | 5.24× faster |
| meshgrid | two 3-element vectors | 10,443.6 | 1,987.6 | 5.25× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,602.0 | 495.0 | 5.26× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,456.5 | 1,038.0 | 5.26× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,505.0 | 475.5 | 5.27× faster |
| array split | 1,024 elements | 6,054.2 | 1,147.9 | 5.27× faster |
| Arguments: prod dtype | 8 × 3, float64 | 2,268.9 | 429.9 | 5.28× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,122.5 | 1,159.5 | 5.28× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 4,757.0 | 899.0 | 5.29× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,588.5 | 488.5 | 5.30× faster |
| arctan2 | 1,024 elements | 16,704.2 | 3,152.0 | 5.30× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,740.0 | 517.0 | 5.30× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 4,791.0 | 903.0 | 5.31× faster |
| Output reuse: mean | 512 × 3, float64 | 11,187.8 | 2,108.6 | 5.31× faster |
| radians | 1,024 elements | 1,748.4 | 328.5 | 5.32× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 1,305.1 | 244.6 | 5.34× faster |
| searchsorted | 3 elements | 888.6 | 166.5 | 5.34× faster |
| Array protocol: repr | 1,024 int64 elements | 29,175.2 | 5,456.4 | 5.35× faster |
| zeros like: dtype=bool | 512 elements | 1,086.7 | 202.9 | 5.36× faster |
| zeros like: dtype=int | 8 elements | 1,021.2 | 189.8 | 5.38× faster |
| sinh | 1,024 elements | 13,898.9 | 2,582.3 | 5.38× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 4,703.5 | 872.5 | 5.39× faster |
| Array method: mean | 1,024 elements | 2,325.5 | 431.3 | 5.39× faster |
| array split | 3 elements | 5,167.1 | 958.3 | 5.39× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,648.5 | 491.0 | 5.39× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,626.0 | 486.5 | 5.40× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 41,181.0 | 7,626.0 | 5.40× faster |
| argmin | 3 elements | 884.2 | 163.7 | 5.40× faster |
| Arguments: interp period | 8 elements | 8,846.9 | 1,636.1 | 5.41× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 5,999.0 | 1,108.0 | 5.41× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 4,321.5 | 798.0 | 5.42× faster |
| zeros like: dtype=float | 8 elements | 1,033.3 | 189.0 | 5.47× faster |
| hstack | 3 elements | 1,179.2 | 215.5 | 5.47× faster |
| argsort | 3 elements, non-monotonic | 1,143.5 | 208.9 | 5.47× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,569.0 | 469.0 | 5.48× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,537.5 | 462.5 | 5.49× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,526.0 | 460.0 | 5.49× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 4,046.0 | 736.7 | 5.49× faster |
| split | 1,024 elements | 6,650.3 | 1,208.7 | 5.50× faster |
| sum function: out | 8 × 4 × 3, float64 | 2,730.8 | 496.0 | 5.51× faster |
| around | 3 elements | 957.3 | 173.8 | 5.51× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,571.5 | 466.5 | 5.51× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 5,461.2 | 987.0 | 5.53× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 4,601.0 | 831.5 | 5.53× faster |
| Array method: all | 3 elements | 969.0 | 174.8 | 5.54× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,475.5 | 445.5 | 5.56× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,960.0 | 892.5 | 5.56× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 4,817.0 | 860.5 | 5.60× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 6,737.0 | 1,202.5 | 5.60× faster |
| in-place right shift | 3 elements | 861.0 | 153.5 | 5.61× faster |
| Output reuse: argmax | 512 × 3, float64 | 4,906.9 | 872.7 | 5.62× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 2,322.0 | 412.5 | 5.63× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,403.5 | 425.5 | 5.65× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,601.0 | 459.5 | 5.66× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 6,758.0 | 1,192.5 | 5.67× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,535.0 | 446.5 | 5.68× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,420.0 | 426.0 | 5.68× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,994.5 | 877.5 | 5.69× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,505.0 | 439.0 | 5.71× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 40,777.5 | 7,137.5 | 5.71× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,626.0 | 459.0 | 5.72× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,684.5 | 468.5 | 5.73× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,504.5 | 436.5 | 5.74× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,944.0 | 861.5 | 5.74× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 4,695.0 | 818.0 | 5.74× faster |
| operator.matmul | 3 elements | 748.5 | 130.4 | 5.74× faster |
| argmax | 3 elements | 880.8 | 152.5 | 5.78× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 6,857.0 | 1,186.5 | 5.78× faster |
| in-place bitwise xor | 3 elements | 827.0 | 143.0 | 5.78× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,570.5 | 444.0 | 5.79× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,487.0 | 429.5 | 5.79× faster |
| split | 3 elements | 5,896.1 | 1,017.0 | 5.80× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,804.0 | 828.5 | 5.80× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,564.5 | 442.0 | 5.80× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,444.0 | 420.5 | 5.81× faster |
| interp.periodic | 3 elements | 8,854.2 | 1,522.5 | 5.82× faster |
| Output reuse: round | 8 × 3, float64 | 937.7 | 161.1 | 5.82× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,532.0 | 435.0 | 5.82× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,598.0 | 446.0 | 5.83× faster |
| Output reuse: sinh | 512 × 3, float64 | 21,128.1 | 3,625.0 | 5.83× faster |
| zeros like: dtype=float | 512 elements | 1,282.4 | 219.9 | 5.83× faster |
| zeros like: dtype=int | 512 elements | 1,276.5 | 218.4 | 5.84× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,600.0 | 444.5 | 5.85× faster |
| Output reuse: fabs | 512 × 3, float64 | 2,398.0 | 409.8 | 5.85× faster |
| Arguments: prod dtype | 512 × 3, float64 | 9,425.6 | 1,609.2 | 5.86× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 3,270.9 | 556.8 | 5.87× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,327.5 | 396.0 | 5.88× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,694.0 | 458.0 | 5.88× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,471.5 | 418.0 | 5.91× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 3,993.0 | 674.0 | 5.92× faster |
| inner | 3 elements | 725.3 | 122.2 | 5.94× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 3,675.5 | 618.0 | 5.95× faster |
| Output reuse: nansum | 512 × 3, float64 | 12,824.3 | 2,155.7 | 5.95× faster |
| isclose | 1,024 elements | 16,720.1 | 2,805.7 | 5.96× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,560.0 | 429.5 | 5.96× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,516.0 | 420.5 | 5.98× faster |
| in-place bitwise and | 3 elements | 862.0 | 144.0 | 5.99× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,501.5 | 417.5 | 5.99× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 4,765.0 | 793.5 | 6.01× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,406.0 | 400.5 | 6.01× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,407.0 | 399.0 | 6.03× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,429.0 | 402.5 | 6.03× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 2,633.2 | 436.3 | 6.04× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,402.0 | 397.0 | 6.05× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,423.0 | 400.0 | 6.06× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 2,616.5 | 431.2 | 6.07× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 4,713.0 | 775.0 | 6.08× faster |
| Output reuse: take | 512 × 3, float64 | 3,558.9 | 584.4 | 6.09× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 6,635.5 | 1,089.5 | 6.09× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,644.0 | 433.5 | 6.10× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 6,538.5 | 1,070.5 | 6.11× faster |
| Output reuse: cumsum | 512 × 3, float64 | 8,583.1 | 1,405.0 | 6.11× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,416.0 | 395.0 | 6.12× faster |
| in-place bitwise or | 3 elements | 876.5 | 143.0 | 6.13× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 2,914.7 | 474.8 | 6.14× faster |
| in-place left shift | 3 elements | 886.5 | 144.0 | 6.16× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 3,623.5 | 587.0 | 6.17× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 3,670.5 | 594.0 | 6.18× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 4,321.5 | 697.0 | 6.20× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 8,201.0 | 1,318.5 | 6.22× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 8,433.5 | 1,355.0 | 6.22× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 7,998.0 | 1,284.5 | 6.23× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 8,221.0 | 1,319.0 | 6.23× faster |
| in-place mod | 3 elements | 889.0 | 142.0 | 6.26× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 8,424.5 | 1,342.5 | 6.28× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 6,092.7 | 965.3 | 6.31× faster |
| Arguments: sort descending | 8 × 3, float64 | 2,509.0 | 397.3 | 6.32× faster |
| Arguments: clip aliases | 8 × 3, float64 | 2,208.4 | 349.5 | 6.32× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 8,407.5 | 1,318.0 | 6.38× faster |
| Array method: mean | 3 elements | 1,911.5 | 299.5 | 6.38× faster |
| 2D vector cross product | pre-existing rows | 451.9 | 70.5 | 6.41× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 4,961.3 | 773.6 | 6.41× faster |
| ones like | 3 elements | 1,048.4 | 162.7 | 6.44× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 3,647.0 | 565.5 | 6.45× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 67,322.3 | 10,411.9 | 6.47× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 7,145.0 | 1,102.5 | 6.48× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 4,116.7 | 628.5 | 6.55× faster |
| sum | 1,024 elements | 1,536.6 | 233.8 | 6.57× faster |
| Output reuse: vecdot | 512 × 3, float64 | 4,829.3 | 734.4 | 6.58× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 68,236.4 | 10,287.8 | 6.63× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 2,465.0 | 369.5 | 6.67× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,809.4 | 270.4 | 6.69× faster |
| round | 3 elements | 883.6 | 131.8 | 6.70× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 7,130.5 | 1,054.0 | 6.77× faster |
| Output reuse: ptp | 512 × 3, float64 | 36,965.8 | 5,447.7 | 6.79× faster |
| ptp | 3 elements | 2,059.3 | 302.0 | 6.82× faster |
| zeros like | 1,024 elements | 1,248.9 | 183.1 | 6.82× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 26,064.1 | 3,800.0 | 6.86× faster |
| remainder | 1,024 elements | 8,100.3 | 1,180.6 | 6.86× faster |
| mod | 1,024 elements | 8,107.0 | 1,175.6 | 6.90× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,404.7 | 202.0 | 6.95× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 7,713.0 | 1,104.0 | 6.99× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 9,138.0 | 1,295.0 | 7.06× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 8,053.0 | 1,136.0 | 7.09× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 2,325.5 | 327.5 | 7.10× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,839.5 | 399.5 | 7.11× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 4,308.0 | 605.8 | 7.11× faster |
| Output reuse: sum | 8 × 3, float64 | 1,919.3 | 269.8 | 7.11× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 17,657.5 | 2,482.0 | 7.11× faster |
| ones | 3 elements | 789.4 | 110.8 | 7.12× faster |
| cumsum | 3 elements | 1,296.6 | 181.7 | 7.14× faster |
| Arguments: unique options | 512 elements | 30,608.2 | 4,284.6 | 7.14× faster |
| unique: return index, return counts, return inverse | 512 elements | 31,407.9 | 4,390.7 | 7.15× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 7,729.0 | 1,079.5 | 7.16× faster |
| Output reuse: logical and | 8 × 3, float64 | 1,606.3 | 223.7 | 7.18× faster |
| mean method: out | 8 × 4 × 3, float64 | 4,185.1 | 581.8 | 7.19× faster |
| tile | 1,024 elements | 2,897.9 | 401.8 | 7.21× faster |
| nansum | 1,024 elements, finite/NaN | 7,143.9 | 989.5 | 7.22× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 9,159.0 | 1,268.0 | 7.22× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 2,833.0 | 391.5 | 7.24× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 11,522.0 | 1,581.5 | 7.29× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 62,089.1 | 8,491.2 | 7.31× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,670.5 | 363.5 | 7.35× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,801.7 | 245.2 | 7.35× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,628.5 | 354.5 | 7.41× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 62,707.5 | 8,453.6 | 7.42× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,470.5 | 331.5 | 7.45× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,466.0 | 330.5 | 7.46× faster |
| indices | 2 × 2 | 2,342.6 | 312.5 | 7.50× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,919.5 | 389.0 | 7.51× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,494.0 | 331.5 | 7.52× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,536.5 | 337.0 | 7.53× faster |
| var | 1,024 elements | 10,340.3 | 1,371.8 | 7.54× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 21,722.0 | 2,873.0 | 7.56× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 4,228.9 | 559.0 | 7.57× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 2,470.5 | 326.5 | 7.57× faster |
| std | 1,024 elements | 10,796.1 | 1,424.6 | 7.58× faster |
| Output reuse: logical xor | 8 × 3, float64 | 1,617.7 | 213.3 | 7.58× faster |
| clip | 3 elements | 1,729.2 | 223.3 | 7.74× faster |
| random.uniform | 3 elements | 1,693.3 | 218.1 | 7.76× faster |
| diagflat | 32 elements | 4,086.3 | 526.3 | 7.76× faster |
| Output reuse: logical and | 512 × 3, float64 | 3,608.7 | 463.9 | 7.78× faster |
| zeros like | 3 elements | 917.1 | 117.7 | 7.79× faster |
| Output reuse: prod | 8 × 3, float64 | 1,873.8 | 239.6 | 7.82× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 4,643.7 | 589.5 | 7.88× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,365.0 | 299.5 | 7.90× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,551.0 | 322.5 | 7.91× faster |
| Output reuse: all | 8 × 3, float64 | 1,917.7 | 242.3 | 7.91× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 15,633.0 | 1,972.5 | 7.93× faster |
| Output reuse: amin | 8 × 3, float64 | 2,113.7 | 266.4 | 7.93× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,382.4 | 174.2 | 7.94× faster |
| Output reuse: amin | 512 × 3, float64 | 18,954.7 | 2,384.0 | 7.95× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,573.5 | 323.5 | 7.96× faster |
| Output reuse: take | 8 × 3, float64 | 1,586.2 | 198.9 | 7.97× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,384.0 | 298.5 | 7.99× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,553.5 | 319.5 | 7.99× faster |
| isneginf | 3 elements | 1,225.2 | 152.8 | 8.02× faster |
| unique: return index | 8 elements | 4,553.3 | 565.3 | 8.05× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,432.5 | 300.5 | 8.09× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,402.0 | 296.5 | 8.10× faster |
| dot | 3 elements | 546.2 | 67.4 | 8.10× faster |
| Output reuse: amax | 8 × 3, float64 | 2,139.4 | 263.9 | 8.11× faster |
| Output reuse: isneginf | 8 × 3, float64 | 1,207.1 | 148.0 | 8.16× faster |
| 2D vector dot product | pre-existing rows | 545.0 | 66.8 | 8.16× faster |
| 3D vector dot product | pre-existing rows | 551.4 | 67.3 | 8.19× faster |
| operator.divmod | 1,024 elements | 10,122.0 | 1,232.3 | 8.21× faster |
| Arguments: index memoryview | 8 × 3, float64 | 1,611.0 | 196.1 | 8.22× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 15,298.5 | 1,862.0 | 8.22× faster |
| integer divmod | 1,024 elements, int64 | 10,072.5 | 1,220.0 | 8.26× faster |
| sort | 1,024 elements, non-monotonic, repeated | 20,284.1 | 2,442.9 | 8.30× faster |
| unique with inverse indices | 512 elements, int64, reversed | 28,875.5 | 3,468.0 | 8.33× faster |
| linspace: dtype=int64 | 8 samples | 5,462.9 | 655.6 | 8.33× faster |
| Output reuse: any | 8 × 3, float64 | 1,954.5 | 233.9 | 8.36× faster |
| prod | 3 elements | 1,329.8 | 158.7 | 8.38× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 8,713.9 | 1,038.8 | 8.39× faster |
| Output reuse: logical or | 8 × 3, float64 | 1,614.3 | 191.5 | 8.43× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 4,803.3 | 569.0 | 8.44× faster |
| Output reuse: amax | 512 × 3, float64 | 18,980.1 | 2,241.0 | 8.47× faster |
| any | 3 elements | 1,813.8 | 214.1 | 8.47× faster |
| determinant | 3 × 3 | 2,277.0 | 267.4 | 8.52× faster |
| linalg.det | 3 × 3 | 2,292.9 | 267.5 | 8.57× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,490.0 | 290.0 | 8.59× faster |
| mean | 1,024 elements | 2,627.0 | 305.6 | 8.60× faster |
| linspace: dtype=float64 | 8 samples | 4,651.9 | 537.4 | 8.66× faster |
| diagflat | 3 elements | 3,751.3 | 431.6 | 8.69× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 25,774.5 | 2,946.0 | 8.75× faster |
| mean function: out | 8 × 4 × 3, float64 | 4,764.3 | 544.0 | 8.76× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 20,198.4 | 2,259.8 | 8.94× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 19,536.7 | 2,172.3 | 8.99× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 4,789.8 | 527.5 | 9.08× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 26,263.0 | 2,892.0 | 9.08× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 19,890.1 | 2,187.1 | 9.09× faster |
| cumprod | 3 elements | 1,260.3 | 137.2 | 9.19× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 5,560.2 | 603.3 | 9.22× faster |
| linspace: dtype=bool | 8 samples | 5,150.4 | 553.6 | 9.30× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 28,221.5 | 3,028.5 | 9.32× faster |
| squared length | 3 elements | 592.8 | 63.1 | 9.39× faster |
| Output reuse: all | 512 × 3, float64 | 8,428.1 | 890.8 | 9.46× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,822.6 | 192.6 | 9.46× faster |
| linspace: endpoint=False | 8 samples | 3,764.4 | 395.3 | 9.52× faster |
| 3D vector squared length | pre-existing rows | 601.8 | 62.7 | 9.60× faster |
| Output reuse: nanmin | 512 × 3, float64 | 19,940.7 | 2,075.1 | 9.61× faster |
| 2D vector squared length | pre-existing rows | 602.5 | 62.3 | 9.67× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 8,995.1 | 917.6 | 9.80× faster |
| Output reuse: prod | 512 × 3, float64 | 8,630.9 | 879.2 | 9.82× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,798.9 | 178.9 | 10.06× faster |
| any | 1,024 elements | 2,165.7 | 214.1 | 10.12× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 1,971.0 | 192.7 | 10.23× faster |
| isposinf | 3 elements | 1,572.5 | 153.0 | 10.28× faster |
| Output reuse: nanmax | 512 × 3, float64 | 20,000.5 | 1,932.4 | 10.35× faster |
| linspace: retstep=True | 8 samples | 4,357.5 | 420.9 | 10.35× faster |
| allclose | 1,024 elements | 18,993.8 | 1,821.2 | 10.43× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,570.8 | 150.4 | 10.44× faster |
| vector norm: ord=3, axis=0 | 8 elements | 3,656.4 | 347.8 | 10.51× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 3,672.2 | 345.8 | 10.62× faster |
| Output reuse: nanmin | 8 × 3, float64 | 2,927.3 | 267.6 | 10.94× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 18,043.4 | 1,648.5 | 10.95× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 12,360.5 | 1,126.5 | 10.97× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 12,058.0 | 1,097.0 | 10.99× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 6,165.7 | 560.7 | 11.00× faster |
| Output reuse: nanmax | 8 × 3, float64 | 2,980.0 | 270.6 | 11.01× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 2,876.3 | 258.0 | 11.15× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 15,311.5 | 1,358.5 | 11.27× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 60,926.1 | 5,398.6 | 11.29× faster |
| sum | 3 elements | 1,267.7 | 111.9 | 11.33× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 60,898.1 | 5,374.3 | 11.33× faster |
| unravel index | 1,024 elements | 15,388.2 | 1,355.0 | 11.36× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 15,334.5 | 1,349.0 | 11.37× faster |
| amax | 3 elements | 1,238.9 | 108.8 | 11.39× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 61,354.4 | 5,366.3 | 11.43× faster |
| amin | 3 elements | 1,244.5 | 108.5 | 11.47× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 12,289.0 | 1,069.0 | 11.50× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 12,267.0 | 1,063.5 | 11.53× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 63,177.7 | 5,447.4 | 11.60× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 63,422.4 | 5,426.9 | 11.69× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 12,903.0 | 1,096.5 | 11.77× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 64,139.2 | 5,403.2 | 11.87× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 63,891.0 | 5,373.1 | 11.89× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 13,150.0 | 1,085.0 | 12.12× faster |
| mean | 3 elements | 2,209.4 | 181.1 | 12.20× faster |
| nansum | 3 elements, finite/NaN | 3,627.7 | 292.0 | 12.42× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 13,065.0 | 1,051.0 | 12.43× faster |
| tile | 3 elements | 2,406.5 | 193.4 | 12.44× faster |
| roll | 1,024 elements | 6,257.9 | 502.6 | 12.45× faster |
| integer mod | 1,024 elements, int64 | 8,450.3 | 677.2 | 12.48× faster |
| integer remainder | 1,024 elements, int64 | 8,451.6 | 674.7 | 12.53× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 13,172.0 | 1,051.5 | 12.53× faster |
| random.seed | seed value | 1,382.9 | 109.1 | 12.68× faster |
| argwhere | 3 elements | 1,847.0 | 145.6 | 12.69× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 15,506.0 | 1,213.9 | 12.77× faster |
| 3D vector length (norm) | pre-existing rows | 1,073.6 | 83.7 | 12.83× faster |
| integer operator.remainder | 1,024 elements, int64 | 8,424.7 | 654.3 | 12.88× faster |
| linalg.norm | 3 elements | 1,064.0 | 81.7 | 13.02× faster |
| 2D vector length (norm) | pre-existing rows | 1,065.0 | 80.5 | 13.23× faster |
| unique with inverse indices | 512 elements, float64, reversed | 28,208.0 | 2,132.0 | 13.23× faster |
| integer floor divide | 1,024 elements, int64 | 8,331.9 | 629.5 | 13.24× faster |
| unique: axis=0, return counts | 512 × 2 | 194,407.1 | 14,612.0 | 13.30× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 26,136.5 | 1,945.5 | 13.43× faster |
| Output reuse: any | 512 × 3, float64 | 7,630.5 | 566.0 | 13.48× faster |
| operator.floordiv | 1,024 elements | 8,342.3 | 612.4 | 13.62× faster |
| Output reuse: mean | 8 × 3, float64 | 3,738.2 | 273.9 | 13.65× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 64,225.5 | 4,705.4 | 13.65× faster |
| all | 3 elements | 1,694.4 | 124.1 | 13.65× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 63,695.1 | 4,657.9 | 13.67× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 73,528.9 | 5,358.1 | 13.72× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 4,498.5 | 324.5 | 13.86× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 4,689.5 | 338.0 | 13.87× faster |
| distance | 3 elements | 1,580.7 | 113.1 | 13.98× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 12,446.5 | 889.4 | 13.99× faster |
| squared distance | 3 elements | 1,019.5 | 72.6 | 14.04× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 271,541.1 | 19,281.0 | 14.08× faster |
| unique: axis=0, return index | 512 × 2 | 204,754.9 | 14,531.1 | 14.09× faster |
| 3D vector distance | pre-existing rows | 1,597.2 | 112.9 | 14.15× faster |
| 3D vector squared distance | pre-existing rows | 1,029.9 | 72.5 | 14.21× faster |
| 2D vector squared distance | pre-existing rows | 1,022.2 | 71.3 | 14.34× faster |
| 2D vector distance | pre-existing rows | 1,608.8 | 112.0 | 14.36× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 28,750.5 | 1,973.0 | 14.57× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 15,067.0 | 1,033.0 | 14.59× faster |
| linspace: array endpoints, axis=1 | 512 samples | 22,933.3 | 1,571.8 | 14.59× faster |
| vector norm: ord=0, axis=0 | 8 elements | 2,433.8 | 166.7 | 14.60× faster |
| Output reuse: logical or | 512 × 3, float64 | 2,899.3 | 198.1 | 14.64× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 11,543.5 | 788.0 | 14.65× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 15,276.5 | 1,041.5 | 14.67× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 28,730.5 | 1,946.0 | 14.76× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 68,953.9 | 4,661.7 | 14.79× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 11,806.0 | 798.0 | 14.79× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 3,842.5 | 259.0 | 14.84× faster |
| normalize | 3 elements | 1,728.0 | 116.2 | 14.87× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 68,122.5 | 4,541.8 | 15.00× faster |
| random.randint | 3 elements | 4,047.9 | 269.3 | 15.03× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 227,368.2 | 15,039.0 | 15.12× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 11,816.0 | 762.5 | 15.50× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 11,660.5 | 749.0 | 15.57× faster |
| 3D vector normalization | pre-existing rows | 1,819.5 | 116.3 | 15.64× faster |
| 2D vector normalization | pre-existing rows | 1,801.8 | 115.0 | 15.67× faster |
| Output reuse: var | 8 × 3, float64 | 9,405.8 | 597.1 | 15.75× faster |
| roll | 3 elements | 5,776.1 | 363.2 | 15.90× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 3,013.7 | 188.7 | 15.97× faster |
| linspace | 3 elements | 4,036.2 | 252.6 | 15.98× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 12,560.5 | 777.0 | 16.17× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 3,978.5 | 241.5 | 16.47× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 12,808.0 | 768.0 | 16.68× faster |
| unique | 1,024 elements | 9,999.0 | 598.6 | 16.70× faster |
| Output reuse: std | 8 × 3, float64 | 9,963.6 | 594.1 | 16.77× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 4,226.5 | 247.5 | 17.08× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 12,576.0 | 733.5 | 17.15× faster |
| unique: return counts | 8 elements | 8,592.0 | 497.5 | 17.27× faster |
| Output reuse: nansum | 8 × 3, float64 | 4,588.4 | 264.9 | 17.32× faster |
| mean method: out | 512 × 4 × 3, float64 | 61,818.9 | 3,549.1 | 17.42× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 61,763.3 | 3,540.1 | 17.45× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 61,759.0 | 3,534.1 | 17.48× faster |
| Arguments: unique equal nan | 8 elements | 8,171.0 | 464.8 | 17.58× faster |
| mean function: out | 512 × 4 × 3, float64 | 61,560.3 | 3,492.4 | 17.63× faster |
| linspace: array endpoints, axis=1 | 8 samples | 14,691.2 | 813.1 | 18.07× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 13,023.5 | 717.0 | 18.16× faster |
| nanmax | 3 elements, finite/NaN | 2,435.8 | 133.0 | 18.31× faster |
| nanmin | 3 elements, finite/NaN | 2,484.8 | 133.7 | 18.58× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 10,754.5 | 577.5 | 18.62× faster |
| Arguments: var ddof | 8 × 3, float64 | 9,945.9 | 502.7 | 19.78× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 10,585.5 | 526.5 | 20.11× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 24,851.5 | 1,214.0 | 20.47× faster |
| sum function: out | 512 × 4 × 3, float64 | 58,630.3 | 2,861.3 | 20.49× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 24,295.0 | 1,184.5 | 20.51× faster |
| Arguments: var correction | 8 × 3, float64 | 9,763.0 | 467.2 | 20.90× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 11,118.5 | 523.0 | 21.26× faster |
| Arguments: unique options | 8 elements | 17,102.8 | 793.4 | 21.56× faster |
| unique: return index, return counts, return inverse | 8 elements | 17,394.9 | 799.3 | 21.76× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 11,209.0 | 513.5 | 21.83× faster |
| Arguments: std ddof | 8 × 3, float64 | 10,671.4 | 480.6 | 22.20× faster |
| Array protocol: contains | 3 int64 elements | 1,470.3 | 65.2 | 22.55× faster |
| Arguments: std correction | 8 × 3, float64 | 10,053.6 | 440.3 | 22.83× faster |
| Arguments: var dtype | 8 × 3, float64 | 9,695.6 | 424.1 | 22.86× faster |
| unique with inverse indices | 8 elements, int64, reversed | 12,085.0 | 516.5 | 23.40× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 12,061.0 | 510.5 | 23.63× faster |
| Arguments: std dtype | 8 × 3, float64 | 10,325.3 | 430.8 | 23.97× faster |
| unique with inverse indices | 8 elements, float64, reversed | 13,783.0 | 538.0 | 25.62× faster |
| unique | 3 elements | 7,234.0 | 280.4 | 25.80× faster |
| isclose | 3 elements | 13,423.2 | 507.5 | 26.45× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 13,837.5 | 518.0 | 26.71× faster |
| in-place mod | 1,024 elements | 9,013.0 | 333.0 | 27.07× faster |
| sum method: out | 512 × 4 × 3, float64 | 58,428.1 | 2,027.2 | 28.82× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 58,641.1 | 2,025.3 | 28.95× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 58,742.3 | 2,004.0 | 29.31× faster |
| allclose | 3 elements | 14,882.5 | 349.8 | 42.55× faster |
| std | 3 elements | 9,227.1 | 207.5 | 44.47× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 41,282.5 | 858.8 | 48.07× faster |
| unique: axis=0, return index | 8 × 2 | 32,127.6 | 654.3 | 49.10× faster |
| var | 3 elements | 8,630.1 | 158.0 | 54.62× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 50,984.1 | 897.2 | 56.83× faster |
| unique: axis=0, return counts | 8 × 2 | 38,422.9 | 670.2 | 57.33× faster |
| cross | 3 elements | 14,239.3 | 124.6 | 114.28× faster |
| 3D vector cross product | pre-existing rows | 14,645.0 | 124.0 | 118.10× faster |
| Array protocol: repr | 3 int64 elements | 19,067.1 | 103.1 | 184.94× faster |
| coplanar | 4 points | 20,254.9 | 68.2 | 296.99× faster |
| coplanar | 1,024 points | 1,159,771.4 | 2,327.5 | 498.29× faster |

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
