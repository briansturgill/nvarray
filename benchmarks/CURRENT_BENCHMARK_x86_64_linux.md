# nvarray full benchmark (x86_64, linux)

**2026-12-16 14:03 MST** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1993/1997**
Median nvarray vs NumPy: **3.32× faster** · Average nvarray vs NumPy: **5.34× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| asarray **NumPy wins** | 3 elements | 83.5 | 91.3 | 1.09× slower |
| asarray **NumPy wins** | 1,024 elements | 82.1 | 89.4 | 1.09× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 82.9 | 87.4 | 1.05× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 83.3 | 87.6 | 1.05× slower |
| Array protocol: len | 1,024 int64 elements | 47.2 | 46.7 | 1.01× faster |
| Output reuse: power | 512 × 3, float64 | 25,155.8 | 24,799.3 | 1.01× faster |
| divmod | 1,024 elements | 10,310.9 | 10,127.6 | 1.02× faster |
| Array protocol: len | 3 int64 elements | 47.5 | 46.6 | 1.02× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 71,573.4 | 67,973.1 | 1.05× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 22,787.4 | 21,564.1 | 1.06× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 64,433.4 | 60,207.5 | 1.07× faster |
| Array method: tolist | 1,024 elements | 13,764.9 | 12,782.5 | 1.08× faster |
| Array method: tobytes | 1,024 elements | 217.6 | 201.0 | 1.08× faster |
| Array method: transpose | 3 elements | 234.8 | 212.0 | 1.11× faster |
| Array method: tolist | 3 elements | 127.2 | 114.2 | 1.11× faster |
| Arguments: asarray copy | 512 × 3, float64 | 136.4 | 121.8 | 1.12× faster |
| Arguments: asarray copy | 8 × 3, float64 | 135.5 | 120.1 | 1.13× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 2,712.1 | 2,381.1 | 1.14× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 140.6 | 123.3 | 1.14× faster |
| Arguments: array copy | 512 × 3, float64 | 139.0 | 121.6 | 1.14× faster |
| Array protocol: reversed | 3 int64 elements | 287.5 | 248.9 | 1.16× faster |
| Array method: tolist.rows | 3 × 3 float64 | 176.6 | 151.6 | 1.16× faster |
| Arguments: array copy | 8 × 3, float64 | 139.1 | 118.9 | 1.17× faster |
| Array method: transpose | 1,024 elements | 235.1 | 197.2 | 1.19× faster |
| subtract | 1,024 elements | 659.9 | 548.2 | 1.20× faster |
| Array method: tobytes | 3 elements | 107.1 | 87.5 | 1.22× faster |
| Output reuse: sqrt | 512 × 3, float64 | 1,583.8 | 1,265.7 | 1.25× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 3,119.6 | 2,468.8 | 1.26× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 58,385.2 | 45,711.0 | 1.28× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 65,523.6 | 51,178.5 | 1.28× faster |
| Output reuse: floor | 512 × 3, float64 | 765.3 | 596.1 | 1.28× faster |
| square | 3 elements | 370.8 | 287.9 | 1.29× faster |
| Output reuse: ceil | 512 × 3, float64 | 770.0 | 597.8 | 1.29× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 12,608.3 | 9,590.1 | 1.31× faster |
| Arguments: astype copy | 512 × 3, float64 | 157.2 | 118.4 | 1.33× faster |
| vector norm: ord=3, axis=0 | 512 elements | 12,601.9 | 9,476.3 | 1.33× faster |
| Arguments: astype copy | 8 × 3, float64 | 156.4 | 116.3 | 1.34× faster |
| sqrt | 1,024 elements | 1,152.2 | 855.4 | 1.35× faster |
| Array method: reshape | 3 elements | 210.5 | 155.8 | 1.35× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,593.0 | 1,175.5 | 1.36× faster |
| Output reuse: trunc | 8 × 3, float64 | 393.9 | 287.2 | 1.37× faster |
| Arguments: bincount weights | 512 elements | 1,029.7 | 740.8 | 1.39× faster |
| Output reuse: square | 8 × 3, float64 | 405.8 | 290.6 | 1.40× faster |
| isfinite | 1,024 elements | 625.2 | 446.6 | 1.40× faster |
| Array method: reshape | 1,024 elements | 248.6 | 177.3 | 1.40× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,249.0 | 886.0 | 1.41× faster |
| negative | 1,024 elements | 542.4 | 382.8 | 1.42× faster |
| Array method: ravel | 3 elements | 139.5 | 98.1 | 1.42× faster |
| Array method: ravel | 1,024 elements | 139.8 | 98.3 | 1.42× faster |
| Output reuse: divide | 512 × 3, float64 | 1,487.4 | 1,044.8 | 1.42× faster |
| floor | 1,024 elements | 608.6 | 422.8 | 1.44× faster |
| ceil | 1,024 elements | 613.4 | 424.6 | 1.44× faster |
| Output reuse: sinh | 8 × 3, float64 | 724.7 | 499.0 | 1.45× faster |
| float64 | scalar 1,024 | 132.2 | 90.7 | 1.46× faster |
| float64 | scalar 3 | 132.0 | 90.3 | 1.46× faster |
| Arguments: stack dtype | 512 × 3, float64 | 3,687.5 | 2,511.8 | 1.47× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,395.0 | 947.0 | 1.47× faster |
| Output reuse: divmod | 8 × 3, float64 | 1,362.2 | 905.5 | 1.50× faster |
| sqrt out | 512 elements | 790.4 | 525.1 | 1.51× faster |
| Output reuse: cos | 8 × 3, float64 | 545.3 | 360.3 | 1.51× faster |
| iterable | 1,024 elements | 127.0 | 83.4 | 1.52× faster |
| Output reuse: add | 512 × 3, float64 | 1,036.0 | 676.9 | 1.53× faster |
| divide | 1,024 elements | 950.5 | 617.9 | 1.54× faster |
| Output reuse: arccos | 8 × 3, float64 | 564.5 | 366.0 | 1.54× faster |
| integer true divide | 1,024 elements, int64 | 2,413.5 | 1,563.2 | 1.54× faster |
| in-place floor divide | 1,024 elements | 2,041.5 | 1,320.5 | 1.55× faster |
| Output reuse: isinf | 512 × 3, float64 | 667.6 | 431.2 | 1.55× faster |
| integer divide | 1,024 elements, int64 | 2,424.2 | 1,565.0 | 1.55× faster |
| iterable | 3 elements | 128.9 | 83.0 | 1.55× faster |
| multiply | 3 elements | 378.1 | 243.3 | 1.55× faster |
| Output reuse: floor divide | 8 × 3, float64 | 870.8 | 559.8 | 1.56× faster |
| Output reuse: tan | 8 × 3, float64 | 558.2 | 357.0 | 1.56× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 1,823.0 | 1,165.0 | 1.56× faster |
| Array protocol: unpickle | 1,024 int64 elements | 3,315.1 | 2,116.9 | 1.57× faster |
| true divide | 1,024 elements | 966.1 | 616.1 | 1.57× faster |
| Output reuse: isfinite | 512 × 3, float64 | 684.2 | 436.2 | 1.57× faster |
| normalize | 1,024 elements | 2,722.4 | 1,731.0 | 1.57× faster |
| zeros | 1,024 elements | 292.8 | 186.0 | 1.57× faster |
| Output reuse: negative | 512 × 3, float64 | 732.6 | 465.3 | 1.57× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 887.5 | 563.1 | 1.58× faster |
| less equal | 1,024 elements | 542.1 | 342.3 | 1.58× faster |
| Arguments: empty like shape | 8 × 3, float64 | 396.7 | 247.1 | 1.61× faster |
| Output reuse: abs | 512 × 3, float64 | 765.7 | 474.0 | 1.62× faster |
| integer subtract | 1,024 elements, int64 | 626.6 | 387.4 | 1.62× faster |
| Output reuse: power | 8 × 3, float64 | 1,107.3 | 681.6 | 1.62× faster |
| integer operator.true divide | 1,024 elements, int64 | 2,506.9 | 1,535.0 | 1.63× faster |
| Output reuse: log | 8 × 3, float64 | 506.1 | 309.1 | 1.64× faster |
| Output reuse: remainder | 8 × 3, float64 | 818.0 | 498.8 | 1.64× faster |
| Output reuse: sin | 8 × 3, float64 | 579.7 | 351.7 | 1.65× faster |
| log | 1,024 elements | 6,056.2 | 3,670.0 | 1.65× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 877.0 | 528.5 | 1.66× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 1,289.0 | 769.7 | 1.67× faster |
| add | 3 elements | 379.0 | 226.2 | 1.68× faster |
| empty | 3 elements | 175.2 | 104.2 | 1.68× faster |
| nvarray | 3 elements | 177.6 | 105.4 | 1.69× faster |
| equal | 1,024 elements | 578.5 | 342.1 | 1.69× faster |
| Output reuse: log | 512 × 3, float64 | 8,858.7 | 5,238.5 | 1.69× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 1,587.5 | 938.5 | 1.69× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 17,170.0 | 10,143.0 | 1.69× faster |
| Output reuse: trunc | 512 × 3, float64 | 765.0 | 451.0 | 1.70× faster |
| trunc | 1,024 elements | 662.0 | 390.1 | 1.70× faster |
| ndim | 1,024 elements | 185.6 | 109.1 | 1.70× faster |
| integer negative | 1,024 elements, int64 | 553.9 | 325.5 | 1.70× faster |
| ndim | 3 elements | 186.1 | 109.3 | 1.70× faster |
| zeros | 3 elements | 182.9 | 107.1 | 1.71× faster |
| greater equal | 1,024 elements | 541.7 | 316.7 | 1.71× faster |
| Arguments: astype dtype | 512 × 3, float64 | 1,120.4 | 653.3 | 1.71× faster |
| integer add | 1,024 elements, int64 | 681.8 | 397.3 | 1.72× faster |
| isinf | 1,024 elements | 580.4 | 338.1 | 1.72× faster |
| Arguments: empty like shape | 512 × 3, float64 | 426.6 | 248.0 | 1.72× faster |
| not equal | 1,024 elements | 546.6 | 317.7 | 1.72× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,611.0 | 931.0 | 1.73× faster |
| Arguments: round decimals | 8 × 3, float64 | 2,204.7 | 1,266.5 | 1.74× faster |
| Output reuse: exp | 8 × 3, float64 | 526.2 | 300.9 | 1.75× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,253.0 | 716.5 | 1.75× faster |
| Output reuse: rint | 512 × 3, float64 | 745.6 | 426.1 | 1.75× faster |
| array | 3 elements | 329.5 | 187.6 | 1.76× faster |
| size | 1,024 elements | 218.0 | 123.5 | 1.77× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,402.0 | 794.0 | 1.77× faster |
| exp | 1,024 elements | 5,996.6 | 3,391.4 | 1.77× faster |
| Array method: astype | 1,024 elements | 836.0 | 472.2 | 1.77× faster |
| size | 3 elements | 218.3 | 123.0 | 1.77× faster |
| Array method: min | 1,024 elements | 739.9 | 416.5 | 1.78× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 978.5 | 550.5 | 1.78× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 892.5 | 502.0 | 1.78× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 16,950.0 | 9,522.0 | 1.78× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 1,620.0 | 908.0 | 1.78× faster |
| greater | 1,024 elements | 559.8 | 312.7 | 1.79× faster |
| Output reuse: exp | 512 × 3, float64 | 8,675.3 | 4,840.7 | 1.79× faster |
| Output reuse: multiply | 512 × 3, float64 | 1,037.6 | 578.6 | 1.79× faster |
| Array protocol: unpickle | 3 int64 elements | 2,797.3 | 1,559.4 | 1.79× faster |
| signbit | 1,024 elements | 534.5 | 297.6 | 1.80× faster |
| empty like | 3 elements | 281.6 | 156.6 | 1.80× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,375.0 | 1,874.5 | 1.80× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,653.5 | 917.5 | 1.80× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,459.5 | 808.5 | 1.81× faster |
| Output reuse: clip | 512 × 3, float64 | 2,536.8 | 1,404.1 | 1.81× faster |
| log10 | 3 elements | 383.4 | 211.3 | 1.81× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 2,313.0 | 1,272.0 | 1.82× faster |
| random.rand | 1,024 elements | 6,173.5 | 3,381.2 | 1.83× faster |
| Array method: max | 1,024 elements | 734.3 | 402.0 | 1.83× faster |
| fabs | 3 elements | 360.7 | 197.3 | 1.83× faster |
| Output reuse: signbit | 512 × 3, float64 | 607.7 | 331.6 | 1.83× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 8,588.0 | 4,684.5 | 1.83× faster |
| arcsinh | 3 elements | 402.8 | 219.5 | 1.84× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 1,407.1 | 766.0 | 1.84× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,405.5 | 764.0 | 1.84× faster |
| fromiter | 3 elements | 530.8 | 287.6 | 1.85× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 2,214.0 | 1,193.0 | 1.86× faster |
| frombuffer.writable | 1,024 elements | 234.4 | 126.3 | 1.86× faster |
| subtract | 3 elements | 377.0 | 203.0 | 1.86× faster |
| left shift | 3 elements | 408.0 | 219.5 | 1.86× faster |
| sinh | 3 elements | 396.2 | 213.0 | 1.86× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 3,827.5 | 2,056.0 | 1.86× faster |
| Output reuse: right shift | 512 × 3, int64 | 1,288.5 | 688.8 | 1.87× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,541.0 | 823.5 | 1.87× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 17,478.0 | 9,332.0 | 1.87× faster |
| empty | 1,024 elements | 224.8 | 120.0 | 1.87× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,394.5 | 743.5 | 1.88× faster |
| 2D vector addition | pre-existing rows | 406.6 | 216.3 | 1.88× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 25,294.6 | 13,442.8 | 1.88× faster |
| Output reuse: log2 | 8 × 3, float64 | 541.6 | 287.1 | 1.89× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,515.5 | 799.0 | 1.90× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 3,847.5 | 2,024.5 | 1.90× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 25,568.2 | 13,435.6 | 1.90× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 9,101.5 | 4,782.0 | 1.90× faster |
| integer maximum | 1,024 elements, int64 | 705.3 | 370.4 | 1.90× faster |
| Output reuse: greater equal | 512 × 3, float64 | 849.5 | 446.1 | 1.90× faster |
| squeeze | 1 × 16 × 64 | 283.6 | 148.9 | 1.90× faster |
| integer operator.negative | 1,024 elements, int64 | 609.9 | 320.1 | 1.91× faster |
| 3D vector addition | pre-existing rows | 407.6 | 213.7 | 1.91× faster |
| Output reuse: arctan | 8 × 3, float64 | 531.5 | 278.5 | 1.91× faster |
| isinf | 3 elements | 377.5 | 197.4 | 1.91× faster |
| column stack | 1,024 elements | 2,720.3 | 1,418.6 | 1.92× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,441.0 | 751.0 | 1.92× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,430.0 | 745.0 | 1.92× faster |
| sin out | 8 elements | 446.1 | 232.0 | 1.92× faster |
| Arguments: fromiter count | 8 Python integers | 699.3 | 363.5 | 1.92× faster |
| where | 1,024 elements | 1,770.9 | 920.1 | 1.92× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,440.0 | 747.0 | 1.93× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 26,145.6 | 13,547.6 | 1.93× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 781.0 | 404.4 | 1.93× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,387.5 | 718.0 | 1.93× faster |
| frombuffer.writable | 3 elements | 243.9 | 126.2 | 1.93× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,475.5 | 762.0 | 1.94× faster |
| Output reuse: log1p | 8 × 3, float64 | 578.4 | 298.7 | 1.94× faster |
| expm1 | 3 elements | 376.4 | 194.0 | 1.94× faster |
| Output reuse: arcsin | 8 × 3, float64 | 552.2 | 284.5 | 1.94× faster |
| log1p | 3 elements | 381.1 | 196.2 | 1.94× faster |
| interp.periodic | 1,024 elements | 38,019.7 | 19,568.0 | 1.94× faster |
| integer operator.subtract | 1,024 elements, int64 | 704.4 | 362.3 | 1.94× faster |
| Output reuse: expm1 | 8 × 3, float64 | 550.4 | 283.0 | 1.94× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 3,922.0 | 2,014.5 | 1.95× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 2,290.0 | 1,173.0 | 1.95× faster |
| less | 3 elements | 398.2 | 203.5 | 1.96× faster |
| Output reuse: subtract | 512 × 3, float64 | 1,072.6 | 547.5 | 1.96× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,372.5 | 700.5 | 1.96× faster |
| nvarray | 1,024 elements | 335.6 | 171.2 | 1.96× faster |
| arcsin | 3 elements | 374.3 | 190.7 | 1.96× faster |
| abs | 1,024 elements | 590.2 | 299.4 | 1.97× faster |
| Array method: all | 1,024 elements | 1,353.3 | 686.1 | 1.97× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 441.2 | 223.3 | 1.98× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,471.5 | 743.0 | 1.98× faster |
| Array protocol: pickle | 1,024 int64 elements | 4,546.5 | 2,288.6 | 1.99× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,254.0 | 630.5 | 1.99× faster |
| integer multiply | 1,024 elements, int64 | 738.9 | 371.2 | 1.99× faster |
| log | 3 elements | 378.0 | 189.7 | 1.99× faster |
| fmax | 1,024 elements | 717.4 | 359.9 | 1.99× faster |
| Output reuse: invert | 512 × 3, int64 | 643.7 | 322.9 | 1.99× faster |
| integer less | 1,024 elements, int64 | 661.7 | 331.9 | 1.99× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,108.5 | 2,057.5 | 2.00× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 1,036.5 | 519.0 | 2.00× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,505.5 | 753.5 | 2.00× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 2,287.9 | 1,143.6 | 2.00× faster |
| arctan2 | 3 elements | 416.8 | 208.3 | 2.00× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 1,016.9 | 507.6 | 2.00× faster |
| integer less equal | 1,024 elements, int64 | 666.9 | 332.7 | 2.00× faster |
| arctan | 3 elements | 375.8 | 187.3 | 2.01× faster |
| logical xor | 3 elements | 381.7 | 190.2 | 2.01× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 3,210.0 | 1,599.0 | 2.01× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,610.5 | 798.5 | 2.02× faster |
| empty like | 1,024 elements | 313.8 | 155.5 | 2.02× faster |
| log2 | 3 elements | 377.1 | 186.8 | 2.02× faster |
| integer add | 3 elements, int64 | 372.8 | 184.6 | 2.02× faster |
| integer greater equal | 1,024 elements, int64 | 668.1 | 330.7 | 2.02× faster |
| integer greater | 1,024 elements, int64 | 667.1 | 330.2 | 2.02× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,121.5 | 554.0 | 2.02× faster |
| 3D vector component-wise multiplication | pre-existing rows | 408.1 | 201.4 | 2.03× faster |
| fmin | 1,024 elements | 721.8 | 355.6 | 2.03× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,138.0 | 2,036.0 | 2.03× faster |
| Output reuse: degrees | 8 × 3, float64 | 411.7 | 202.4 | 2.03× faster |
| operator.divmod | 3 elements | 1,016.7 | 499.7 | 2.03× faster |
| 2D vector component-wise multiplication | pre-existing rows | 407.7 | 200.3 | 2.04× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,621.5 | 796.5 | 2.04× faster |
| logical or | 3 elements | 385.1 | 189.1 | 2.04× faster |
| concatenate | 1,024 elements | 1,092.5 | 534.5 | 2.04× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 955.0 | 466.0 | 2.05× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 658.0 | 320.5 | 2.05× faster |
| cumprod | 1,024 elements | 5,223.3 | 2,543.6 | 2.05× faster |
| integer multiply | 3 elements, int64 | 373.3 | 181.7 | 2.05× faster |
| absolute | 1,024 elements | 606.3 | 295.0 | 2.06× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 1,037.0 | 504.5 | 2.06× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,194.5 | 1,551.5 | 2.06× faster |
| deg2rad | 3 elements | 336.4 | 162.8 | 2.07× faster |
| less | 1,024 elements | 658.1 | 318.3 | 2.07× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 2,096.0 | 1,010.0 | 2.08× faster |
| 3D vector subtraction | pre-existing rows | 404.1 | 194.7 | 2.08× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,151.0 | 554.5 | 2.08× faster |
| exp | 3 elements | 378.6 | 181.8 | 2.08× faster |
| Output reuse: square | 512 × 3, float64 | 758.3 | 364.1 | 2.08× faster |
| 2D vector subtraction | pre-existing rows | 403.3 | 193.6 | 2.08× faster |
| Output reuse: concatenate | 512 × 3, float64 | 5,613.3 | 2,687.3 | 2.09× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,869.1 | 892.4 | 2.09× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 3,339.5 | 1,594.0 | 2.10× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,462.0 | 697.5 | 2.10× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 538.0 | 256.6 | 2.10× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,182.0 | 563.5 | 2.10× faster |
| radians | 3 elements | 336.3 | 160.3 | 2.10× faster |
| Output reuse: radians | 8 × 3, float64 | 407.4 | 194.0 | 2.10× faster |
| rint | 1,024 elements | 640.4 | 304.7 | 2.10× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 1,001.0 | 475.0 | 2.11× faster |
| Output reuse: log10 | 8 × 3, float64 | 602.4 | 285.4 | 2.11× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,616.0 | 765.5 | 2.11× faster |
| square | 1,024 elements | 619.9 | 293.3 | 2.11× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,215.0 | 574.5 | 2.11× faster |
| Array method: copy | 3 elements | 262.9 | 124.3 | 2.12× faster |
| Output reuse: add | 8 × 3, float64 | 638.1 | 301.5 | 2.12× faster |
| Arguments: interp period | 512 elements | 16,775.1 | 7,912.3 | 2.12× faster |
| Output reuse: greater | 512 × 3, float64 | 853.7 | 402.1 | 2.12× faster |
| Arguments: take clip | 512 × 3, float64 | 2,419.9 | 1,136.8 | 2.13× faster |
| Output reuse: divide | 8 × 3, float64 | 645.7 | 303.3 | 2.13× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 468.5 | 219.1 | 2.14× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,383.0 | 646.5 | 2.14× faster |
| frombuffer | 1,024 elements | 249.9 | 116.8 | 2.14× faster |
| where(condition): 1d | 8 elements | 384.3 | 179.5 | 2.14× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,183.0 | 552.5 | 2.14× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 988.0 | 461.0 | 2.14× faster |
| floor divide | 1,024 elements | 8,954.3 | 4,177.9 | 2.14× faster |
| power | 1,024 elements | 16,712.7 | 7,778.0 | 2.15× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 3,731.0 | 1,736.0 | 2.15× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 1,107.4 | 514.5 | 2.15× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 1,066.0 | 494.5 | 2.16× faster |
| integer operator.multiply | 1,024 elements, int64 | 779.5 | 361.2 | 2.16× faster |
| pow | 1,024 elements | 16,751.8 | 7,762.2 | 2.16× faster |
| rad2deg | 3 elements | 336.6 | 155.8 | 2.16× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 1,498.7 | 693.4 | 2.16× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,318.0 | 1,533.0 | 2.16× faster |
| Arguments: transpose axes | 512 × 3, float64 | 475.5 | 219.4 | 2.17× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,379.0 | 636.0 | 2.17× faster |
| degrees | 3 elements | 337.8 | 155.7 | 2.17× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,170.5 | 539.0 | 2.17× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 1,436.3 | 660.7 | 2.17× faster |
| integer equal | 1,024 elements, int64 | 595.3 | 273.6 | 2.18× faster |
| vector norm: ord=2, axis=0 | 512 elements | 2,283.4 | 1,049.0 | 2.18× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 3,126.9 | 1,436.4 | 2.18× faster |
| integer divmod | 3 elements, int64 | 973.3 | 447.1 | 2.18× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 564.4 | 259.2 | 2.18× faster |
| Arguments: tobytes order | 512 × 3, float64 | 996.4 | 457.2 | 2.18× faster |
| right shift | 3 elements | 371.1 | 170.2 | 2.18× faster |
| Array method: flatten | 3 elements | 268.0 | 122.8 | 2.18× faster |
| Output reuse: multiply | 8 × 3, float64 | 669.1 | 306.2 | 2.19× faster |
| frombuffer | 3 elements | 254.8 | 116.6 | 2.19× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 3,328.5 | 1,521.5 | 2.19× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,862.0 | 850.0 | 2.19× faster |
| Arguments: transpose axes | 8 × 3, float64 | 477.1 | 217.7 | 2.19× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,222.0 | 557.5 | 2.19× faster |
| integer mod | 3 elements, int64 | 403.4 | 184.0 | 2.19× faster |
| integer remainder | 3 elements, int64 | 404.1 | 184.2 | 2.19× faster |
| integer floor divide | 3 elements, int64 | 405.8 | 184.9 | 2.19× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 1,115.0 | 508.0 | 2.19× faster |
| signbit | 3 elements | 363.3 | 165.3 | 2.20× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 971.5 | 442.0 | 2.20× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,894.5 | 1,771.0 | 2.20× faster |
| arcsinh | 1,024 elements | 17,014.3 | 7,733.8 | 2.20× faster |
| copy | 3 elements | 427.1 | 194.1 | 2.20× faster |
| Output reuse: concatenate | 8 × 3, float64 | 845.3 | 383.7 | 2.20× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 963.0 | 437.0 | 2.20× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,766.0 | 1,708.5 | 2.20× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 3,337.5 | 1,511.5 | 2.21× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,196.5 | 541.0 | 2.21× faster |
| searchsorted | 1,024 elements | 13,619.7 | 6,153.7 | 2.21× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 50,097.0 | 22,632.5 | 2.21× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,191.5 | 538.0 | 2.21× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,255.5 | 1,469.5 | 2.22× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,371.0 | 1,521.5 | 2.22× faster |
| integer operator.less | 1,024 elements, int64 | 725.4 | 327.4 | 2.22× faster |
| integer operator.add | 1,024 elements, int64 | 688.6 | 310.3 | 2.22× faster |
| multiply | 1,024 elements | 692.0 | 311.3 | 2.22× faster |
| Array method: astype | 3 elements | 322.0 | 144.5 | 2.23× faster |
| where(condition): 1d | 512 elements | 1,464.3 | 656.7 | 2.23× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,216.0 | 545.0 | 2.23× faster |
| random.uniform | 1,024 elements | 7,827.0 | 3,499.9 | 2.24× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 865.5 | 387.0 | 2.24× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,372.5 | 613.0 | 2.24× faster |
| integer minimum | 1,024 elements, int64 | 790.7 | 353.1 | 2.24× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 50,490.0 | 22,545.0 | 2.24× faster |
| fmin.different | 1,024 elements | 667.9 | 297.3 | 2.25× faster |
| sin | 3 elements | 377.2 | 167.9 | 2.25× faster |
| integer operator.less equal | 1,024 elements, int64 | 735.9 | 327.4 | 2.25× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,240.0 | 551.0 | 2.25× faster |
| integer operator.greater equal | 1,024 elements, int64 | 736.3 | 327.1 | 2.25× faster |
| integer operator.greater | 1,024 elements, int64 | 735.5 | 325.9 | 2.26× faster |
| integer not equal | 1,024 elements, int64 | 618.8 | 273.9 | 2.26× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,254.0 | 1,882.5 | 2.26× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,233.0 | 1,429.5 | 2.26× faster |
| rint | 3 elements | 361.8 | 159.8 | 2.26× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 442.5 | 195.0 | 2.27× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,225.5 | 540.0 | 2.27× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,293.5 | 1,891.5 | 2.27× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 994.8 | 438.2 | 2.27× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 4,552.5 | 2,005.0 | 2.27× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 12,374.5 | 5,449.0 | 2.27× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,865.5 | 1,698.0 | 2.28× faster |
| integer power | 3 elements, int64 | 385.4 | 169.0 | 2.28× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,445.0 | 632.5 | 2.28× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,090.5 | 1,790.0 | 2.29× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,217.0 | 532.5 | 2.29× faster |
| integer pow | 3 elements, int64 | 384.5 | 168.2 | 2.29× faster |
| argmax | 1,024 elements | 1,173.2 | 512.6 | 2.29× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,284.5 | 561.0 | 2.29× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,263.0 | 551.5 | 2.29× faster |
| integer subtract | 3 elements, int64 | 385.1 | 168.1 | 2.29× faster |
| squared distance | 1,024 elements | 1,683.0 | 734.6 | 2.29× faster |
| bitwise xor | 1,024 elements | 674.3 | 293.7 | 2.30× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,231.0 | 536.0 | 2.30× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 4,569.0 | 1,987.5 | 2.30× faster |
| concatenate | 3 elements | 607.2 | 263.9 | 2.30× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 3,981.0 | 1,729.9 | 2.30× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,125.5 | 1,792.5 | 2.30× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,595.5 | 693.0 | 2.30× faster |
| copy | 1,024 elements | 645.2 | 280.2 | 2.30× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 18,791.5 | 8,160.0 | 2.30× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 386.5 | 167.8 | 2.30× faster |
| isnan | 1,024 elements | 562.6 | 244.2 | 2.30× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 933.5 | 405.0 | 2.30× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 19,169.5 | 8,314.5 | 2.31× faster |
| Array method: copy | 1,024 elements | 435.3 | 188.7 | 2.31× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 874.5 | 379.0 | 2.31× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,293.0 | 560.0 | 2.31× faster |
| ceil | 3 elements | 347.1 | 150.2 | 2.31× faster |
| Output reuse: equal | 512 × 3, float64 | 820.9 | 355.2 | 2.31× faster |
| Output reuse: subtract | 8 × 3, float64 | 670.6 | 289.8 | 2.31× faster |
| atleast 2d | 3 elements | 471.5 | 203.7 | 2.31× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,263.5 | 545.5 | 2.32× faster |
| Arguments: bincount weights | 8 elements | 527.0 | 227.5 | 2.32× faster |
| floor | 3 elements | 347.1 | 149.8 | 2.32× faster |
| bitwise xor | 3 elements | 373.9 | 161.3 | 2.32× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,380.0 | 1,885.5 | 2.32× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,293.0 | 1,845.5 | 2.33× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 3,664.0 | 1,574.5 | 2.33× faster |
| Output reuse: isnan | 512 × 3, float64 | 630.5 | 270.6 | 2.33× faster |
| transpose | 16 × 64 | 363.5 | 156.0 | 2.33× faster |
| Output reuse: logical not | 8 × 3, float64 | 405.3 | 173.9 | 2.33× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 2,417.6 | 1,037.2 | 2.33× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,940.5 | 1,261.5 | 2.33× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,310.0 | 1,418.5 | 2.33× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,845.0 | 790.0 | 2.34× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,232.0 | 527.5 | 2.34× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 18,362.0 | 7,858.0 | 2.34× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 17,395.0 | 7,441.5 | 2.34× faster |
| Array protocol: pickle | 3 int64 elements | 4,162.2 | 1,779.4 | 2.34× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 26,563.1 | 11,350.7 | 2.34× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 428.5 | 183.0 | 2.34× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,275.0 | 544.5 | 2.34× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,289.5 | 550.5 | 2.34× faster |
| hypot | 3 elements | 399.3 | 170.3 | 2.34× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,273.5 | 543.0 | 2.35× faster |
| bitwise and | 3 elements | 374.8 | 159.6 | 2.35× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,878.5 | 1,651.5 | 2.35× faster |
| Output reuse: less | 512 × 3, float64 | 845.0 | 359.6 | 2.35× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,181.0 | 1,777.5 | 2.35× faster |
| bitwise or | 3 elements | 377.6 | 159.8 | 2.36× faster |
| integer operator.add | 3 elements, int64 | 402.1 | 170.1 | 2.36× faster |
| sqrt out | 8 elements | 376.9 | 159.4 | 2.36× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 456.5 | 193.0 | 2.37× faster |
| isfinite | 3 elements | 378.5 | 159.9 | 2.37× faster |
| copysign | 3 elements | 402.2 | 169.6 | 2.37× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 18,207.5 | 7,675.0 | 2.37× faster |
| Array method: flatten | 1,024 elements | 446.1 | 188.0 | 2.37× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 12,952.5 | 5,454.0 | 2.37× faster |
| Output reuse: not equal | 512 × 3, float64 | 849.6 | 357.3 | 2.38× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 1,225.0 | 515.0 | 2.38× faster |
| atleast 2d | 1,024 elements | 467.7 | 196.4 | 2.38× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,286.0 | 540.0 | 2.38× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 430.0 | 180.5 | 2.38× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 18,555.5 | 7,787.5 | 2.38× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 17,667.5 | 7,414.0 | 2.38× faster |
| bincount | 3 elements | 353.2 | 148.2 | 2.38× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 26,245.0 | 11,007.5 | 2.38× faster |
| unique: return counts | 512 elements | 12,690.9 | 5,317.6 | 2.39× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,852.5 | 1,195.0 | 2.39× faster |
| integer absolute | 1,024 elements, int64 | 617.4 | 258.6 | 2.39× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,278.0 | 535.0 | 2.39× faster |
| bitwise or | 1,024 elements | 693.1 | 290.1 | 2.39× faster |
| trunc | 3 elements | 377.5 | 157.9 | 2.39× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 454.5 | 190.0 | 2.39× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 18,879.0 | 7,888.5 | 2.39× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 888.5 | 371.0 | 2.39× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,290.0 | 538.5 | 2.40× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 17,834.5 | 7,443.0 | 2.40× faster |
| add | 1,024 elements | 759.8 | 316.8 | 2.40× faster |
| integer operator.multiply | 3 elements, int64 | 402.5 | 167.8 | 2.40× faster |
| tan | 3 elements | 350.1 | 145.9 | 2.40× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 868.0 | 361.5 | 2.40× faster |
| atleast 1d | 3 elements | 245.4 | 102.2 | 2.40× faster |
| Output reuse: left shift | 512 × 3, int64 | 1,149.9 | 478.4 | 2.40× faster |
| shape | 1,024 elements | 205.1 | 85.3 | 2.40× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 26,343.0 | 10,952.0 | 2.41× faster |
| bitwise and | 1,024 elements | 678.8 | 282.2 | 2.41× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,106.0 | 459.5 | 2.41× faster |
| integer abs | 1,024 elements, int64 | 635.2 | 263.8 | 2.41× faster |
| transpose | 1 × 3 | 363.3 | 150.8 | 2.41× faster |
| 3D vector component-wise division | pre-existing rows | 393.2 | 163.2 | 2.41× faster |
| atleast 1d | 1,024 elements | 246.3 | 102.1 | 2.41× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,297.0 | 537.5 | 2.41× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,446.0 | 599.0 | 2.41× faster |
| Output reuse: vecdot | 8 × 3, float64 | 898.8 | 372.2 | 2.41× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 2,273.3 | 940.8 | 2.42× faster |
| cos | 3 elements | 350.2 | 144.9 | 2.42× faster |
| integer operator.remainder | 3 elements, int64 | 426.3 | 176.3 | 2.42× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,511.5 | 625.0 | 2.42× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 1,494.8 | 617.8 | 2.42× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 879.0 | 362.0 | 2.43× faster |
| Output reuse: less equal | 512 × 3, float64 | 863.9 | 355.7 | 2.43× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,267.0 | 521.5 | 2.43× faster |
| shape | 3 elements | 204.6 | 84.2 | 2.43× faster |
| logical and | 3 elements | 387.8 | 159.5 | 2.43× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 25,669.0 | 10,555.0 | 2.43× faster |
| arcsin | 1,024 elements | 6,195.7 | 2,545.6 | 2.43× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 25,571.0 | 10,495.5 | 2.44× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,905.5 | 2,012.5 | 2.44× faster |
| Output reuse: sign | 8 × 3, float64 | 412.0 | 169.0 | 2.44× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 25,427.0 | 10,424.0 | 2.44× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 1,715.5 | 702.5 | 2.44× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,930.5 | 2,017.5 | 2.44× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 1,255.0 | 513.5 | 2.44× faster |
| divmod | 3 elements | 956.6 | 391.3 | 2.44× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 1,113.5 | 454.5 | 2.45× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 2,000.0 | 816.0 | 2.45× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 17,061.0 | 6,954.5 | 2.45× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,400.0 | 570.5 | 2.45× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 950.0 | 387.0 | 2.45× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 452.0 | 184.0 | 2.46× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,268.5 | 516.0 | 2.46× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 18,147.5 | 7,377.5 | 2.46× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,420.0 | 577.0 | 2.46× faster |
| array equiv | 1,024 elements | 1,885.8 | 764.8 | 2.47× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 19,650.5 | 7,954.0 | 2.47× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 19,517.5 | 7,883.0 | 2.48× faster |
| integer operator.equal | 1,024 elements, int64 | 667.8 | 269.7 | 2.48× faster |
| integer equal | 3 elements, int64 | 372.6 | 150.4 | 2.48× faster |
| Arguments: stack dtype | 8 × 3, float64 | 2,149.0 | 866.1 | 2.48× faster |
| arctan | 1,024 elements | 6,200.6 | 2,498.9 | 2.48× faster |
| isscalar | 1,024 elements | 683.5 | 275.4 | 2.48× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,852.5 | 1,552.0 | 2.48× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 745.2 | 300.2 | 2.48× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,326.0 | 534.0 | 2.48× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,299.0 | 522.5 | 2.49× faster |
| Output reuse: rint | 8 × 3, float64 | 380.8 | 153.1 | 2.49× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,340.0 | 538.5 | 2.49× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 614.2 | 246.8 | 2.49× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,336.5 | 537.0 | 2.49× faster |
| integer operator.power | 3 elements, int64 | 393.5 | 158.1 | 2.49× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,283.0 | 1,319.0 | 2.49× faster |
| integer greater | 3 elements, int64 | 375.7 | 150.9 | 2.49× faster |
| integer less equal | 3 elements, int64 | 374.6 | 150.4 | 2.49× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 25,554.5 | 10,259.5 | 2.49× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,935.0 | 1,579.5 | 2.49× faster |
| isscalar | 3 elements | 686.5 | 275.4 | 2.49× faster |
| where(condition): 2d | 8 × 2 | 651.6 | 261.3 | 2.49× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 18,481.0 | 7,406.0 | 2.50× faster |
| isnan | 3 elements | 400.5 | 160.4 | 2.50× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 19,030.0 | 7,619.0 | 2.50× faster |
| integer not equal | 3 elements, int64 | 373.4 | 149.4 | 2.50× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 5,026.5 | 2,008.0 | 2.50× faster |
| log1p | 1,024 elements | 8,340.8 | 3,329.0 | 2.51× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,065.0 | 425.0 | 2.51× faster |
| arccos | 3 elements | 345.2 | 137.6 | 2.51× faster |
| integer greater equal | 3 elements, int64 | 376.2 | 149.8 | 2.51× faster |
| integer less | 3 elements, int64 | 374.8 | 149.2 | 2.51× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,993.5 | 793.5 | 2.51× faster |
| equal | 3 elements | 388.6 | 154.6 | 2.51× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,391.5 | 553.5 | 2.51× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,879.0 | 746.6 | 2.52× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 18,721.5 | 7,433.5 | 2.52× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,436.0 | 570.0 | 2.52× faster |
| unravel index | 3 elements | 789.0 | 312.9 | 2.52× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,263.5 | 501.0 | 2.52× faster |
| invert | 3 elements | 338.2 | 134.0 | 2.52× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 5,008.5 | 1,984.0 | 2.52× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,335.5 | 2,113.0 | 2.53× faster |
| fmax | 3 elements | 426.9 | 169.0 | 2.53× faster |
| diagonal | 1 × 3 | 607.2 | 240.3 | 2.53× faster |
| integer operator.not equal | 1,024 elements, int64 | 687.2 | 271.5 | 2.53× faster |
| bitwise invert | 3 elements | 338.3 | 133.6 | 2.53× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,345.0 | 2,110.5 | 2.53× faster |
| logical and | 1,024 elements | 1,632.4 | 644.4 | 2.53× faster |
| vstack | 1,024 elements | 2,478.8 | 977.8 | 2.54× faster |
| Output reuse: sqrt | 8 × 3, float64 | 382.5 | 150.8 | 2.54× faster |
| copysign | 1,024 elements | 1,254.8 | 494.4 | 2.54× faster |
| result type | 3 elements | 183.5 | 72.3 | 2.54× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 670.5 | 264.0 | 2.54× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 2,031.0 | 799.5 | 2.54× faster |
| frombuffer.offset | 3 elements | 474.2 | 186.6 | 2.54× faster |
| Arguments: astype dtype | 8 × 3, float64 | 399.5 | 157.2 | 2.54× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 17,288.5 | 6,801.5 | 2.54× faster |
| bitwise not | 3 elements | 338.1 | 132.9 | 2.54× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,316.0 | 517.0 | 2.55× faster |
| result type | 1,024 elements | 183.4 | 72.0 | 2.55× faster |
| minimum | 1,024 elements | 683.2 | 268.2 | 2.55× faster |
| reshape | 1,024 elements | 693.7 | 272.3 | 2.55× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,389.0 | 545.0 | 2.55× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 25,139.0 | 9,854.0 | 2.55× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 25,181.0 | 9,867.5 | 2.55× faster |
| integer operator.subtract | 3 elements, int64 | 412.0 | 161.4 | 2.55× faster |
| Output reuse: arctan | 512 × 3, float64 | 8,959.7 | 3,507.3 | 2.55× faster |
| Output reuse: floor | 8 × 3, float64 | 391.5 | 153.1 | 2.56× faster |
| greater equal | 3 elements | 391.8 | 153.1 | 2.56× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 3,824.0 | 1,492.5 | 2.56× faster |
| nonzero | 3 elements | 532.5 | 207.8 | 2.56× faster |
| frombuffer.offset | 1,024 elements | 476.3 | 185.7 | 2.56× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 5,039.5 | 1,964.5 | 2.57× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 937.5 | 365.0 | 2.57× faster |
| pow | 3 elements | 422.9 | 164.5 | 2.57× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 4,119.0 | 1,602.0 | 2.57× faster |
| power | 3 elements | 422.8 | 164.4 | 2.57× faster |
| less equal | 3 elements | 390.2 | 151.7 | 2.57× faster |
| array equal | 1,024 elements | 1,610.6 | 625.9 | 2.57× faster |
| interp.unordered | 3 elements | 795.3 | 309.0 | 2.57× faster |
| fmin | 3 elements | 428.4 | 166.4 | 2.57× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 18,104.5 | 7,031.5 | 2.57× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 930.0 | 361.0 | 2.58× faster |
| flip | 1,024 elements | 415.5 | 161.2 | 2.58× faster |
| operator.left shift | 3 elements | 407.5 | 158.0 | 2.58× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,311.5 | 508.5 | 2.58× faster |
| operator.floordiv | 3 elements | 438.7 | 170.0 | 2.58× faster |
| diagonal | 32 × 32 | 620.2 | 240.2 | 2.58× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,466.0 | 2,116.5 | 2.58× faster |
| Output reuse: ceil | 8 × 3, float64 | 406.1 | 157.2 | 2.58× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 944.5 | 365.5 | 2.58× faster |
| operator.right shift | 3 elements | 417.3 | 161.3 | 2.59× faster |
| not equal | 3 elements | 390.4 | 150.9 | 2.59× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,392.0 | 538.0 | 2.59× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,175.5 | 1,227.0 | 2.59× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,507.5 | 2,127.5 | 2.59× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 21,069.5 | 8,130.5 | 2.59× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 988.3 | 380.8 | 2.60× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,113.5 | 429.0 | 2.60× faster |
| greater | 3 elements | 400.1 | 154.1 | 2.60× faster |
| Output reuse: arcsin | 512 × 3, float64 | 9,238.4 | 3,553.2 | 2.60× faster |
| operator.xor | 1,024 elements | 774.2 | 297.7 | 2.60× faster |
| Output reuse: invert | 8 × 3, int64 | 379.3 | 145.7 | 2.60× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 25,270.5 | 9,695.0 | 2.61× faster |
| integer maximum | 3 elements, int64 | 381.4 | 146.3 | 2.61× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 16,990.0 | 6,512.0 | 2.61× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 19,136.5 | 7,325.5 | 2.61× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,109.0 | 424.5 | 2.61× faster |
| sign | 3 elements | 350.3 | 134.0 | 2.61× faster |
| interp | 3 elements | 790.1 | 302.2 | 2.61× faster |
| logical xor | 1,024 elements | 1,601.6 | 612.3 | 2.62× faster |
| diff | 1,024 elements | 2,219.6 | 847.8 | 2.62× faster |
| log2 | 1,024 elements | 7,415.9 | 2,831.0 | 2.62× faster |
| 2D vector component-wise division | pre-existing rows | 422.8 | 161.1 | 2.62× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,037.0 | 395.0 | 2.63× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,218.0 | 1,225.5 | 2.63× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,303.5 | 1,258.0 | 2.63× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 16,897.5 | 6,431.0 | 2.63× faster |
| round.decimals | 3 elements | 2,299.7 | 875.2 | 2.63× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 5,698.5 | 2,168.5 | 2.63× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,258.5 | 478.5 | 2.63× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 5,678.0 | 2,157.0 | 2.63× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,354.0 | 514.0 | 2.63× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,288.5 | 489.0 | 2.63× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,372.5 | 520.5 | 2.64× faster |
| integer negative | 3 elements, int64 | 355.6 | 134.8 | 2.64× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,297.5 | 1,248.5 | 2.64× faster |
| integer operator.bitwise and | 3 elements, int64 | 406.5 | 153.9 | 2.64× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,374.0 | 2,032.0 | 2.64× faster |
| Output reuse: isnan | 8 × 3, float64 | 393.3 | 148.6 | 2.65× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 1,032.5 | 390.0 | 2.65× faster |
| integer operator.bitwise or | 3 elements, int64 | 406.4 | 153.4 | 2.65× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,391.0 | 525.0 | 2.65× faster |
| maximum | 3 elements | 389.4 | 146.7 | 2.65× faster |
| around.decimals | 3 elements | 2,315.8 | 872.4 | 2.65× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,086.5 | 409.0 | 2.66× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,426.0 | 2,042.5 | 2.66× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,348.5 | 507.5 | 2.66× faster |
| maximum | 1,024 elements | 693.8 | 261.1 | 2.66× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 16,784.5 | 6,310.5 | 2.66× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 3,955.5 | 1,486.5 | 2.66× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1,236.5 | 464.5 | 2.66× faster |
| integer operator.absolute | 1,024 elements, int64 | 669.9 | 251.6 | 2.66× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,436.5 | 539.5 | 2.66× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,358.5 | 510.0 | 2.66× faster |
| minimum | 3 elements | 389.8 | 146.3 | 2.66× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 24,993.0 | 9,380.0 | 2.66× faster |
| squeeze | 1 × 3 | 278.8 | 104.6 | 2.67× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,057.0 | 396.5 | 2.67× faster |
| Output reuse: positive | 8 × 3, float64 | 392.7 | 147.3 | 2.67× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,338.0 | 501.5 | 2.67× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 662.0 | 248.0 | 2.67× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,301.5 | 487.0 | 2.67× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 1,097.5 | 410.5 | 2.67× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 24,429.5 | 9,135.5 | 2.67× faster |
| invert | 1,024 elements | 533.3 | 199.4 | 2.67× faster |
| dot | 1,024 elements | 622.1 | 232.4 | 2.68× faster |
| matmul | 1,024 elements | 890.8 | 332.7 | 2.68× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 12,908.0 | 4,817.0 | 2.68× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,116.5 | 416.5 | 2.68× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 933.5 | 348.0 | 2.68× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 18,900.0 | 7,043.0 | 2.68× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 5,063.0 | 1,886.0 | 2.68× faster |
| Output reuse: sign | 512 × 3, float64 | 1,728.5 | 643.8 | 2.68× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 1,090.5 | 405.5 | 2.69× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,505.5 | 1,674.0 | 2.69× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 727.5 | 270.0 | 2.69× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 4,369.5 | 1,621.5 | 2.69× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 883.1 | 327.6 | 2.70× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,499.5 | 2,410.0 | 2.70× faster |
| in-place right shift | 1,024 elements | 1,340.0 | 496.5 | 2.70× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,035.5 | 1,863.5 | 2.70× faster |
| Output reuse: log2 | 512 × 3, float64 | 10,816.8 | 4,002.6 | 2.70× faster |
| integer minimum | 3 elements, int64 | 401.6 | 148.6 | 2.70× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,227.5 | 454.0 | 2.70× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,323.5 | 489.5 | 2.70× faster |
| Output reuse: log1p | 512 × 3, float64 | 12,912.6 | 4,772.0 | 2.71× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,395.5 | 515.5 | 2.71× faster |
| flip | 3 elements | 418.1 | 154.4 | 2.71× faster |
| Arguments: round decimals | 512 × 3, float64 | 3,997.2 | 1,474.3 | 2.71× faster |
| integer true divide | 3 elements, int64 | 832.2 | 306.7 | 2.71× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 729.0 | 268.5 | 2.72× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,073.5 | 395.0 | 2.72× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,212.5 | 446.0 | 2.72× faster |
| integer abs | 3 elements, int64 | 351.1 | 129.0 | 2.72× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 17,121.0 | 6,284.0 | 2.72× faster |
| Output reuse: signbit | 8 × 3, float64 | 401.7 | 147.4 | 2.73× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,388.0 | 2,343.5 | 2.73× faster |
| integer absolute | 3 elements, int64 | 351.1 | 128.8 | 2.73× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 728.2 | 267.1 | 2.73× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 676.5 | 248.0 | 2.73× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,400.0 | 1,246.0 | 2.73× faster |
| positive | 3 elements | 342.9 | 125.6 | 2.73× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,212.5 | 444.0 | 2.73× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,358.0 | 2,328.0 | 2.73× faster |
| Output reuse: fabs | 8 × 3, float64 | 408.8 | 149.6 | 2.73× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,550.5 | 2,394.0 | 2.74× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 24,619.5 | 8,996.0 | 2.74× faster |
| bitwise not | 1,024 elements | 539.5 | 197.1 | 2.74× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 3,984.0 | 1,455.0 | 2.74× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,997.0 | 729.0 | 2.74× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 18,693.0 | 6,819.5 | 2.74× faster |
| Arguments: tobytes order | 8 × 3, float64 | 422.6 | 154.1 | 2.74× faster |
| Output reuse: isneginf | 512 × 3, float64 | 2,035.4 | 742.1 | 2.74× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 405.0 | 147.6 | 2.74× faster |
| Output reuse: abs | 8 × 3, float64 | 413.8 | 150.8 | 2.74× faster |
| reshape | 3 elements | 690.2 | 250.9 | 2.75× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,299.0 | 472.0 | 2.75× faster |
| right shift | 1,024 elements | 765.9 | 278.0 | 2.76× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 23,861.5 | 8,651.0 | 2.76× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 4,687.5 | 1,699.0 | 2.76× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 23,633.5 | 8,563.0 | 2.76× faster |
| Arguments: index range | 512 × 3, float64 | 27,050.3 | 9,776.5 | 2.77× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 3,854.5 | 1,393.0 | 2.77× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 4,228.5 | 1,527.5 | 2.77× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,470.0 | 2,336.0 | 2.77× faster |
| random.randint | 1,024 elements | 11,736.3 | 4,234.3 | 2.77× faster |
| integer positive | 3 elements, int64 | 348.5 | 125.7 | 2.77× faster |
| arange | 3 elements | 362.0 | 130.5 | 2.77× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 1,073.0 | 386.5 | 2.78× faster |
| count nonzero | 3 elements | 275.0 | 99.0 | 2.78× faster |
| array equiv | 3 elements | 1,474.6 | 530.0 | 2.78× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 3,847.5 | 1,382.5 | 2.78× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,369.5 | 1,210.0 | 2.78× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,368.0 | 491.0 | 2.79× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,541.5 | 1,629.5 | 2.79× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,518.0 | 1,262.0 | 2.79× faster |
| integer operator.equal | 3 elements, int64 | 404.5 | 145.1 | 2.79× faster |
| ptp | 1,024 elements | 2,304.0 | 826.2 | 2.79× faster |
| arccos | 1,024 elements | 6,403.8 | 2,295.8 | 2.79× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 1,412.0 | 506.0 | 2.79× faster |
| fliplr | 1,024 elements | 348.1 | 124.7 | 2.79× faster |
| integer operator.not equal | 3 elements, int64 | 404.1 | 144.6 | 2.79× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 4,437.5 | 1,587.5 | 2.80× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,126.5 | 403.0 | 2.80× faster |
| floor divide | 3 elements | 405.1 | 144.9 | 2.80× faster |
| integer operator.less | 3 elements, int64 | 403.5 | 144.3 | 2.80× faster |
| bitwise invert | 1,024 elements | 563.3 | 201.4 | 2.80× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,256.0 | 1,164.0 | 2.80× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,740.5 | 1,336.5 | 2.80× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,335.0 | 1,905.5 | 2.80× faster |
| integer operator.greater equal | 3 elements, int64 | 404.3 | 144.4 | 2.80× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 4,703.0 | 1,679.5 | 2.80× faster |
| operator.xor | 3 elements | 432.7 | 154.4 | 2.80× faster |
| divide | 3 elements | 369.3 | 131.7 | 2.80× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 3,561.5 | 1,270.0 | 2.80× faster |
| true divide | 3 elements | 368.6 | 131.4 | 2.81× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 7,854.5 | 2,799.0 | 2.81× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,381.0 | 491.5 | 2.81× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 683.0 | 243.0 | 2.81× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,092.0 | 388.5 | 2.81× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 741.0 | 263.5 | 2.81× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 19,088.0 | 6,781.0 | 2.81× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,381.5 | 1,556.5 | 2.81× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 24,016.5 | 8,524.0 | 2.82× faster |
| fliplr | 3 elements | 351.3 | 124.6 | 2.82× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 23,996.0 | 8,503.5 | 2.82× faster |
| integer divide | 3 elements, int64 | 858.6 | 304.2 | 2.82× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,129.5 | 1,462.5 | 2.82× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,241.0 | 439.5 | 2.82× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 3,874.0 | 1,371.5 | 2.82× faster |
| Output reuse: hypot | 8 × 3, float64 | 855.7 | 302.7 | 2.83× faster |
| integer operator.less equal | 3 elements, int64 | 409.8 | 144.8 | 2.83× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 3,948.0 | 1,394.5 | 2.83× faster |
| integer operator.greater | 3 elements, int64 | 410.4 | 144.9 | 2.83× faster |
| sqrt | 3 elements | 335.5 | 118.4 | 2.83× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,449.5 | 511.0 | 2.84× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,355.0 | 1,535.0 | 2.84× faster |
| integer operator.invert | 3 elements, int64 | 357.2 | 125.9 | 2.84× faster |
| sort | 3 elements, non-monotonic | 793.0 | 279.5 | 2.84× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 1,186.6 | 417.9 | 2.84× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,559.0 | 1,605.5 | 2.84× faster |
| arange | 1,024 elements | 668.1 | 235.1 | 2.84× faster |
| array equal | 3 elements | 1,222.9 | 430.2 | 2.84× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 802.0 | 282.0 | 2.84× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 8,273.5 | 2,909.0 | 2.84× faster |
| in-place floor divide | 3 elements | 941.5 | 331.0 | 2.84× faster |
| squared length | 1,024 elements | 651.0 | 228.7 | 2.85× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 754.5 | 265.0 | 2.85× faster |
| ones | 1,024 elements | 1,086.2 | 381.3 | 2.85× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 4,456.5 | 1,564.0 | 2.85× faster |
| around.decimals | 1,024 elements | 3,581.5 | 1,256.4 | 2.85× faster |
| Arguments: take wrap | 512 × 3, float64 | 3,155.5 | 1,106.1 | 2.85× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,334.0 | 1,517.5 | 2.86× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,284.0 | 449.0 | 2.86× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,979.0 | 1,041.0 | 2.86× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,348.5 | 1,519.0 | 2.86× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,085.0 | 379.0 | 2.86× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,226.0 | 427.5 | 2.87× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,074.0 | 374.0 | 2.87× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,464.5 | 1,206.0 | 2.87× faster |
| Output reuse: isfinite | 8 × 3, float64 | 420.9 | 146.4 | 2.87× faster |
| Output reuse: arccos | 512 × 3, float64 | 9,591.9 | 3,332.6 | 2.88× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 1,098.5 | 381.5 | 2.88× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 23,070.5 | 8,012.0 | 2.88× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,610.0 | 1,600.5 | 2.88× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,504.5 | 2,257.5 | 2.88× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 722.0 | 250.5 | 2.88× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,561.5 | 1,235.5 | 2.88× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,227.0 | 425.5 | 2.88× faster |
| Output reuse: isinf | 8 × 3, float64 | 410.7 | 142.3 | 2.89× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,707.0 | 1,281.5 | 2.89× faster |
| Output reuse: negative | 8 × 3, float64 | 426.4 | 147.3 | 2.89× faster |
| mod | 3 elements | 401.8 | 138.8 | 2.89× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 4,542.0 | 1,568.5 | 2.90× faster |
| distance | 1,024 elements | 2,201.4 | 760.2 | 2.90× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,411.0 | 1,519.0 | 2.90× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,291.0 | 444.0 | 2.91× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,968.5 | 1,708.0 | 2.91× faster |
| hypot | 1,024 elements | 9,148.5 | 3,144.1 | 2.91× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,379.0 | 473.5 | 2.91× faster |
| column stack | 3 elements | 1,652.4 | 566.9 | 2.91× faster |
| inner | 1,024 elements | 838.8 | 287.7 | 2.92× faster |
| round.decimals | 1,024 elements | 3,633.2 | 1,245.8 | 2.92× faster |
| diag | 3 elements | 1,034.0 | 354.5 | 2.92× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,225.0 | 419.5 | 2.92× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 23,026.5 | 7,884.5 | 2.92× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 4,424.0 | 1,514.5 | 2.92× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,857.5 | 1,320.5 | 2.92× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,669.5 | 1,255.5 | 2.92× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,555.0 | 1,215.5 | 2.92× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,089.5 | 1,055.0 | 2.93× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,445.5 | 1,517.0 | 2.93× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,251.5 | 427.0 | 2.93× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,287.0 | 439.0 | 2.93× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,556.5 | 1,895.0 | 2.93× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,442.0 | 1,513.0 | 2.94× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 728.5 | 248.0 | 2.94× faster |
| remainder | 3 elements | 401.9 | 136.6 | 2.94× faster |
| integer operator.negative | 3 elements, int64 | 374.1 | 127.1 | 2.94× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,281.0 | 435.0 | 2.94× faster |
| logical not | 3 elements | 344.3 | 116.9 | 2.95× faster |
| negative | 3 elements | 352.2 | 119.4 | 2.95× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,262.0 | 427.5 | 2.95× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 1,822.5 | 617.0 | 2.95× faster |
| absolute | 3 elements | 355.4 | 120.3 | 2.95× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,575.0 | 1,548.0 | 2.96× faster |
| 2D vector absolute value | pre-existing rows | 354.9 | 119.9 | 2.96× faster |
| 3D vector absolute value | pre-existing rows | 355.2 | 120.0 | 2.96× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,212.5 | 1,422.5 | 2.96× faster |
| abs | 3 elements | 355.6 | 119.8 | 2.97× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,723.0 | 1,252.0 | 2.97× faster |
| vecdot | 1,024 elements | 861.2 | 289.6 | 2.97× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 815.5 | 274.0 | 2.98× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,936.0 | 650.3 | 2.98× faster |
| vstack | 3 elements | 1,908.1 | 640.2 | 2.98× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,323.5 | 444.0 | 2.98× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 21,589.5 | 7,240.5 | 2.98× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 18,021.5 | 6,043.0 | 2.98× faster |
| flatnonzero | 3 elements | 889.9 | 298.4 | 2.98× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,185.5 | 1,068.0 | 2.98× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 17,880.0 | 5,992.5 | 2.98× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,216.0 | 407.5 | 2.98× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,779.5 | 1,265.0 | 2.99× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 3,779.5 | 1,265.0 | 2.99× faster |
| random.rand | 3 elements | 521.7 | 174.6 | 2.99× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,270.0 | 425.0 | 2.99× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 773.0 | 258.5 | 2.99× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,462.5 | 488.0 | 3.00× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 3,757.0 | 1,252.5 | 3.00× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,197.0 | 399.0 | 3.00× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,932.5 | 1,308.5 | 3.01× faster |
| Arguments: take clip | 8 × 3, float64 | 998.1 | 332.0 | 3.01× faster |
| sign | 1,024 elements | 1,207.3 | 401.5 | 3.01× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 4,189.0 | 1,393.0 | 3.01× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 710.0 | 236.0 | 3.01× faster |
| logical not | 1,024 elements | 1,072.8 | 356.4 | 3.01× faster |
| Arguments: reshape copy | 8 × 3, float64 | 1,104.7 | 366.9 | 3.01× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 4,611.5 | 1,531.0 | 3.01× faster |
| Arguments: stack axis | 8 × 3, float64 | 2,296.9 | 762.2 | 3.01× faster |
| Output reuse: isposinf | 512 × 3, float64 | 2,522.6 | 837.0 | 3.01× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,761.5 | 1,245.5 | 3.02× faster |
| Array method: prod | 3 elements | 616.7 | 204.2 | 3.02× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,560.7 | 516.6 | 3.02× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,884.5 | 1,285.5 | 3.02× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,452.0 | 480.5 | 3.02× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,152.5 | 381.0 | 3.02× faster |
| expm1 | 1,024 elements | 7,449.3 | 2,462.3 | 3.03× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,461.0 | 482.5 | 3.03× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,001.5 | 1,651.5 | 3.03× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 697.0 | 230.0 | 3.03× faster |
| variable-count repeat | 512 elements, int64, contiguous | 14,979.0 | 4,940.0 | 3.03× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,399.5 | 461.5 | 3.03× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,815.0 | 1,256.5 | 3.04× faster |
| variable-count repeat | 512 elements, int64, reversed | 15,570.0 | 5,123.5 | 3.04× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 4,596.5 | 1,511.0 | 3.04× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,272.0 | 1,075.5 | 3.04× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,445.5 | 1,789.0 | 3.04× faster |
| integer positive | 1,024 elements, int64 | 606.8 | 199.1 | 3.05× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 2,259.8 | 740.5 | 3.05× faster |
| linspace: dtype=float64 | 512 samples | 5,602.9 | 1,835.4 | 3.05× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,356.0 | 444.0 | 3.05× faster |
| broadcast arrays | 3 elements | 1,071.9 | 350.9 | 3.05× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,253.0 | 410.0 | 3.06× faster |
| bool | scalar 3 | 255.2 | 83.5 | 3.06× faster |
| argmin | 1,024 elements | 1,165.8 | 381.2 | 3.06× faster |
| ix  | 1,024 elements | 1,867.5 | 610.6 | 3.06× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 2,261.9 | 739.3 | 3.06× faster |
| operator.left shift | 1,024 elements | 746.6 | 243.9 | 3.06× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,136.0 | 371.0 | 3.06× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,840.0 | 1,254.0 | 3.06× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,995.0 | 978.0 | 3.06× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,939.0 | 1,286.0 | 3.06× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,366.5 | 1,424.0 | 3.07× faster |
| linspace: dtype=bool | 512 samples | 6,211.1 | 2,025.4 | 3.07× faster |
| integer operator.absolute | 3 elements, int64 | 371.3 | 121.0 | 3.07× faster |
| isneginf | 1,024 elements | 1,730.7 | 563.9 | 3.07× faster |
| variable-count repeat | 512 elements, float64, reversed | 15,616.0 | 5,085.0 | 3.07× faster |
| diff | 3 elements | 1,637.7 | 532.8 | 3.07× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,183.0 | 384.5 | 3.08× faster |
| stack | 1,024 elements | 2,594.7 | 843.1 | 3.08× faster |
| Output reuse: floor divide | 512 × 3, float64 | 13,741.0 | 4,461.5 | 3.08× faster |
| bool | scalar 1,024 | 255.7 | 83.0 | 3.08× faster |
| 2D vector unary plus | pre-existing rows | 362.0 | 117.5 | 3.08× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,269.5 | 412.0 | 3.08× faster |
| 3D vector unary plus | pre-existing rows | 362.1 | 117.5 | 3.08× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 706.0 | 229.0 | 3.08× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,304.5 | 423.0 | 3.08× faster |
| Output reuse: divmod | 512 × 3, float64 | 15,009.0 | 4,863.8 | 3.09× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,474.5 | 1,773.5 | 3.09× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,305.5 | 422.5 | 3.09× faster |
| trace | 32 × 32 | 1,029.1 | 332.8 | 3.09× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 4,704.0 | 1,521.0 | 3.09× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,941.0 | 1,274.0 | 3.09× faster |
| nanmax | 1,024 elements, finite/NaN | 2,757.1 | 890.7 | 3.10× faster |
| fmin.different | 3 elements | 388.4 | 125.3 | 3.10× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 3,699.5 | 1,192.5 | 3.10× faster |
| Arguments: unique equal nan | 512 elements | 11,418.0 | 3,674.6 | 3.11× faster |
| operator.right shift | 1,024 elements | 900.1 | 289.3 | 3.11× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 4,088.5 | 1,312.5 | 3.12× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,299.0 | 417.0 | 3.12× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,478.5 | 474.5 | 3.12× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 1,117.6 | 358.5 | 3.12× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,463.0 | 1,751.5 | 3.12× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,429.5 | 458.0 | 3.12× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,334.5 | 427.5 | 3.12× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,897.5 | 606.2 | 3.13× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,308.0 | 417.5 | 3.13× faster |
| broadcast arrays | 1,024 elements | 1,095.9 | 349.6 | 3.13× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,390.5 | 443.5 | 3.14× faster |
| Output reuse: clip | 8 × 3, float64 | 1,884.3 | 600.9 | 3.14× faster |
| diag | 32 elements | 1,411.6 | 449.4 | 3.14× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,371.5 | 436.5 | 3.14× faster |
| sin | 1,024 elements | 6,806.3 | 2,162.0 | 3.15× faster |
| variable-count repeat | 512 elements, float64, contiguous | 15,063.0 | 4,771.5 | 3.16× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,996.0 | 1,582.0 | 3.16× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 3,645.5 | 1,153.5 | 3.16× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,255.5 | 1,030.0 | 3.16× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 21,480.0 | 6,792.0 | 3.16× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,274.0 | 402.5 | 3.17× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,324.0 | 417.3 | 3.17× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,277.5 | 402.5 | 3.17× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 2,868.3 | 903.3 | 3.18× faster |
| Arguments: diff order axis | 512 × 3, float64 | 9,704.8 | 3,055.7 | 3.18× faster |
| Array protocol: contains | 1,024 int64 elements | 1,825.1 | 574.5 | 3.18× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 5,270.6 | 1,658.7 | 3.18× faster |
| operator.matmul | 1,024 elements | 942.9 | 296.7 | 3.18× faster |
| Array method: prod | 1,024 elements | 1,659.1 | 522.0 | 3.18× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 3,851.5 | 1,211.0 | 3.18× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 18,266.0 | 5,742.5 | 3.18× faster |
| Arguments: take wrap | 8 × 3, float64 | 1,019.4 | 320.1 | 3.18× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,013.0 | 1,259.5 | 3.19× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,858.5 | 1,521.5 | 3.19× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,962.5 | 1,240.5 | 3.19× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,994.0 | 1,248.5 | 3.20× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,168.0 | 1,302.5 | 3.20× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 6,859.9 | 2,141.7 | 3.20× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,923.0 | 1,224.5 | 3.20× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,050.5 | 1,263.5 | 3.21× faster |
| integer operator.invert | 1,024 elements, int64 | 598.9 | 186.7 | 3.21× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,252.5 | 1,325.0 | 3.21× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 3,772.5 | 1,174.5 | 3.21× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 18,372.5 | 5,713.5 | 3.22× faster |
| ix  | 3 elements | 1,895.2 | 588.1 | 3.22× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,380.5 | 428.0 | 3.23× faster |
| linspace: dtype=int64 | 512 samples | 7,103.4 | 2,199.7 | 3.23× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 369.6 | 114.4 | 3.23× faster |
| all | 1,024 elements | 2,052.8 | 634.7 | 3.23× faster |
| integer operator.true divide | 3 elements, int64 | 894.3 | 276.3 | 3.24× faster |
| Array method: sum | 1,024 elements | 780.7 | 241.1 | 3.24× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,422.0 | 438.5 | 3.24× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 683.8 | 210.6 | 3.25× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,956.0 | 1,216.5 | 3.25× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 671.7 | 206.5 | 3.25× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,363.0 | 419.0 | 3.25× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 12,537.0 | 3,853.0 | 3.25× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,410.0 | 433.0 | 3.26× faster |
| log10 | 1,024 elements | 9,338.8 | 2,866.9 | 3.26× faster |
| Output reuse: fmax | 8 × 3, float64 | 668.3 | 205.1 | 3.26× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,388.0 | 425.5 | 3.26× faster |
| moveaxis | 16 × 64 | 2,136.9 | 654.9 | 3.26× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,869.0 | 1,185.5 | 3.26× faster |
| full like | 1,024 elements | 1,123.2 | 343.6 | 3.27× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,822.0 | 1,168.5 | 3.27× faster |
| cumsum | 1,024 elements | 3,850.9 | 1,173.9 | 3.28× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 1,763.5 | 537.0 | 3.28× faster |
| cos | 1,024 elements | 7,561.2 | 2,301.9 | 3.28× faster |
| 3D vector negation | pre-existing rows | 371.8 | 113.1 | 3.29× faster |
| in-place power | 3 elements | 460.5 | 140.0 | 3.29× faster |
| Array method: max | 3 elements | 537.7 | 163.4 | 3.29× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,323.0 | 402.0 | 3.29× faster |
| Arguments: clip bounds | 512 × 3, float64 | 2,681.9 | 814.9 | 3.29× faster |
| eye | 2 × 2 | 1,092.2 | 331.7 | 3.29× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 2,890.1 | 877.7 | 3.29× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 1,109.1 | 336.8 | 3.29× faster |
| Arguments: searchsorted right | 512 elements | 1,002.4 | 304.3 | 3.29× faster |
| 2D vector negation | pre-existing rows | 371.0 | 112.5 | 3.30× faster |
| in-place power | 1,024 elements | 789.5 | 239.0 | 3.30× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,453.0 | 438.6 | 3.31× faster |
| Output reuse: minimum | 512 × 3, float64 | 1,437.5 | 433.1 | 3.32× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 4,606.5 | 1,387.5 | 3.32× faster |
| hstack | 1,024 elements | 1,873.6 | 563.8 | 3.32× faster |
| integer operator.positive | 3 elements, int64 | 390.4 | 117.4 | 3.33× faster |
| full | 1,024 elements | 998.1 | 300.1 | 3.33× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,565.5 | 1,372.5 | 3.33× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,203.0 | 361.0 | 3.33× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 3,855.0 | 1,154.0 | 3.34× faster |
| Arguments: clip aliases | 512 × 3, float64 | 3,056.8 | 914.3 | 3.34× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,938.4 | 579.1 | 3.35× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 2,423.8 | 722.0 | 3.36× faster |
| Arguments: index range | 8 × 3, float64 | 2,199.3 | 655.1 | 3.36× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,130.5 | 1,229.5 | 3.36× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,264.0 | 970.5 | 3.36× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,393.5 | 414.0 | 3.37× faster |
| isposinf | 1,024 elements | 2,160.7 | 640.8 | 3.37× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,369.0 | 406.0 | 3.37× faster |
| sum method: out | 8 × 4 × 3, float64 | 1,843.5 | 546.5 | 3.37× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,371.5 | 406.5 | 3.37× faster |
| Output reuse: fmin | 8 × 3, float64 | 710.0 | 210.4 | 3.37× faster |
| Array method: min | 3 elements | 544.1 | 161.2 | 3.38× faster |
| nanmin | 1,024 elements, finite/NaN | 2,735.3 | 810.2 | 3.38× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,563.9 | 462.6 | 3.38× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,400.5 | 413.5 | 3.39× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 11,936.0 | 3,522.5 | 3.39× faster |
| ones like | 1,024 elements | 1,407.4 | 415.3 | 3.39× faster |
| Output reuse: expm1 | 512 × 3, float64 | 11,590.8 | 3,419.8 | 3.39× faster |
| Output reuse: argmin | 8 × 3, float64 | 892.2 | 263.1 | 3.39× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 1,129.1 | 332.5 | 3.40× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,564.5 | 460.0 | 3.40× faster |
| moveaxis | 1 × 3 | 2,142.7 | 629.8 | 3.40× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,543.0 | 1,334.0 | 3.41× faster |
| Output reuse: maximum | 512 × 3, float64 | 1,473.0 | 432.3 | 3.41× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 11,757.0 | 3,449.0 | 3.41× faster |
| take | 3 elements | 875.5 | 256.8 | 3.41× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 12,966.5 | 3,800.0 | 3.41× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 11,876.5 | 3,480.0 | 3.41× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,016.0 | 1,469.5 | 3.41× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 3,538.1 | 1,036.4 | 3.41× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 18,639.5 | 5,457.0 | 3.42× faster |
| Output reuse: log10 | 512 × 3, float64 | 13,655.0 | 3,997.1 | 3.42× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,801.5 | 1,404.5 | 3.42× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 19,924.5 | 5,818.0 | 3.42× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 12,770.0 | 3,728.5 | 3.42× faster |
| Array protocol: reversed | 1,024 int64 elements | 26,447.4 | 7,711.9 | 3.43× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,566.0 | 456.2 | 3.43× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 12,235.0 | 3,557.5 | 3.44× faster |
| Output reuse: fmax | 512 × 3, float64 | 1,449.7 | 420.9 | 3.44× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 13,036.0 | 3,781.0 | 3.45× faster |
| Output reuse: copysign | 8 × 3, float64 | 651.7 | 188.4 | 3.46× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,780.5 | 1,380.5 | 3.46× faster |
| Array method: any | 3 elements | 1,135.4 | 327.8 | 3.46× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 4,881.5 | 1,408.5 | 3.47× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,539.0 | 1,308.0 | 3.47× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 6,460.0 | 1,861.0 | 3.47× faster |
| linspace: retstep=True | 512 samples | 5,205.1 | 1,498.4 | 3.47× faster |
| Output reuse: minimum | 8 × 3, float64 | 662.1 | 190.5 | 3.48× faster |
| Output reuse: argmax | 8 × 3, float64 | 909.5 | 261.4 | 3.48× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,715.5 | 1,641.0 | 3.48× faster |
| trace | 1 × 3 | 1,011.6 | 290.3 | 3.48× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 6,107.5 | 1,746.5 | 3.50× faster |
| Output reuse: fmin | 512 × 3, float64 | 1,469.3 | 418.9 | 3.51× faster |
| take | 1,024 elements | 2,278.6 | 649.3 | 3.51× faster |
| rollaxis | 1 × 3 | 618.5 | 175.9 | 3.52× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 6,169.0 | 1,754.0 | 3.52× faster |
| where(condition): 2d | 512 × 2 | 5,509.9 | 1,566.1 | 3.52× faster |
| Output reuse: round | 512 × 3, float64 | 1,393.7 | 396.1 | 3.52× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,748.5 | 1,348.5 | 3.52× faster |
| integer operator.positive | 1,024 elements, int64 | 667.5 | 189.3 | 3.53× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,591.0 | 1,301.5 | 3.53× faster |
| vector norm: ord=0, axis=0 | 512 elements | 3,252.4 | 920.3 | 3.53× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 733.3 | 207.4 | 3.54× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 4,970.5 | 1,404.0 | 3.54× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 21,111.0 | 5,963.0 | 3.54× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,787.0 | 1,351.0 | 3.54× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 11,756.0 | 3,316.5 | 3.54× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 4,970.5 | 1,402.0 | 3.55× faster |
| int64 | scalar 1,024 | 289.0 | 81.4 | 3.55× faster |
| Output reuse: maximum | 8 × 3, float64 | 689.5 | 193.9 | 3.56× faster |
| rollaxis | 16 × 64 | 619.3 | 174.1 | 3.56× faster |
| int64 | scalar 3 | 289.3 | 81.3 | 3.56× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,964.5 | 1,392.0 | 3.57× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,647.0 | 1,302.5 | 3.57× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 11,917.0 | 3,338.5 | 3.57× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 21,594.0 | 6,040.0 | 3.58× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,036.5 | 1,408.0 | 3.58× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 12,160.5 | 3,398.0 | 3.58× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 4,951.5 | 1,383.0 | 3.58× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 12,247.0 | 3,417.5 | 3.58× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 27,562.0 | 7,690.0 | 3.58× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,742.0 | 1,323.0 | 3.58× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,571.5 | 1,274.5 | 3.59× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,698.5 | 1,309.5 | 3.59× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 19,144.0 | 5,335.0 | 3.59× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 3,981.5 | 1,108.0 | 3.59× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,466.5 | 408.0 | 3.59× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 6,446.5 | 1,793.5 | 3.59× faster |
| intp | scalar 1,024 | 293.7 | 81.6 | 3.60× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 3,606.9 | 1,001.4 | 3.60× faster |
| left shift | 1,024 elements | 1,291.1 | 358.3 | 3.60× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 566.5 | 157.2 | 3.60× faster |
| logical or | 1,024 elements | 1,607.8 | 446.1 | 3.60× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,564.0 | 1,266.0 | 3.61× faster |
| intp | scalar 3 | 293.6 | 81.4 | 3.61× faster |
| in-place left shift | 1,024 elements | 1,230.5 | 341.0 | 3.61× faster |
| Arguments: fromiter count | 512 Python integers | 10,238.6 | 2,827.0 | 3.62× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 13,833.0 | 3,819.0 | 3.62× faster |
| Output reuse: cos | 512 × 3, float64 | 10,713.6 | 2,957.7 | 3.62× faster |
| Output reuse: stack | 8 × 3, float64 | 2,371.1 | 652.8 | 3.63× faster |
| cross | 1,024 × 3 | 23,316.4 | 6,411.5 | 3.64× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 11,550.5 | 3,165.5 | 3.65× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 3,727.5 | 1,021.3 | 3.65× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,834.5 | 1,324.5 | 3.65× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,579.5 | 1,253.0 | 3.65× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 1,101.5 | 301.0 | 3.66× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,052.5 | 1,380.5 | 3.66× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 13,582.5 | 3,711.0 | 3.66× faster |
| linspace: endpoint=False | 512 samples | 4,604.3 | 1,257.4 | 3.66× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,599.0 | 1,254.5 | 3.67× faster |
| eye | 32 × 32 | 1,549.6 | 422.5 | 3.67× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 11,396.0 | 3,107.0 | 3.67× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,605.0 | 1,255.5 | 3.67× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,840.5 | 1,316.0 | 3.68× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,589.0 | 1,247.0 | 3.68× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,683.0 | 1,543.0 | 3.68× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 13,828.0 | 3,750.0 | 3.69× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 13,737.5 | 3,724.5 | 3.69× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 11,334.0 | 3,067.5 | 3.69× faster |
| Output reuse: positive | 512 × 3, float64 | 1,036.3 | 280.4 | 3.70× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,603.5 | 1,244.0 | 3.70× faster |
| Output reuse: copysign | 512 × 3, float64 | 1,918.9 | 517.3 | 3.71× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,640.5 | 1,520.0 | 3.71× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 12,329.0 | 3,322.0 | 3.71× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 21,648.5 | 5,827.0 | 3.72× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,526.0 | 1,216.0 | 3.72× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,649.0 | 1,517.5 | 3.72× faster |
| ravel multi index | 3 elements | 971.3 | 260.7 | 3.73× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 1,964.6 | 525.4 | 3.74× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,254.5 | 1,672.5 | 3.74× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 1,195.3 | 319.5 | 3.74× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 11,408.0 | 3,048.0 | 3.74× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 3,344.8 | 893.3 | 3.74× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,675.0 | 1,515.0 | 3.75× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 12,281.0 | 3,273.5 | 3.75× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 2,230.8 | 594.2 | 3.75× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,758.5 | 1,266.0 | 3.76× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,015.0 | 1,066.0 | 3.77× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 2,255.5 | 598.5 | 3.77× faster |
| Array protocol: iter | 1,024 int64 elements | 29,043.8 | 7,703.5 | 3.77× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,900.0 | 1,033.0 | 3.78× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 11,209.5 | 2,966.0 | 3.78× faster |
| linalg.norm | 1,024 elements | 1,191.4 | 315.1 | 3.78× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 1,541.0 | 407.5 | 3.78× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,403.0 | 371.0 | 3.78× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 19,674.0 | 5,202.0 | 3.78× faster |
| stack | 3 elements | 1,866.7 | 493.1 | 3.79× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 5,173.0 | 1,366.0 | 3.79× faster |
| argwhere | 1,024 elements | 5,181.0 | 1,367.0 | 3.79× faster |
| Arguments: index tuple | 512 × 3, float64 | 1,658.4 | 437.4 | 3.79× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 1,209.0 | 318.3 | 3.80× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,541.0 | 1,715.5 | 3.81× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,905.0 | 1,022.5 | 3.82× faster |
| Arguments: index tuple | 8 × 3, float64 | 1,669.3 | 436.5 | 3.82× faster |
| Output reuse: degrees | 512 × 3, float64 | 2,402.6 | 628.2 | 3.82× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 3,773.9 | 985.7 | 3.83× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 4,992.5 | 1,302.5 | 3.83× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,008.0 | 1,305.5 | 3.84× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,078.0 | 1,061.0 | 3.84× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 1,090.5 | 283.5 | 3.85× faster |
| expand dims | 3 elements | 1,248.0 | 324.2 | 3.85× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,606.0 | 1,455.0 | 3.85× faster |
| 2D vector addition | indexed row, tuple as left operand | 856.1 | 222.0 | 3.86× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 23,506.0 | 6,095.0 | 3.86× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,452.0 | 634.5 | 3.86× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 11,135.5 | 2,881.5 | 3.86× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 5,057.5 | 1,308.0 | 3.87× faster |
| Output reuse: not equal | 8 × 3, float64 | 654.7 | 169.1 | 3.87× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,925.5 | 1,270.5 | 3.88× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,027.0 | 1,295.5 | 3.88× faster |
| fromiter | 1,024 elements | 19,954.8 | 5,133.0 | 3.89× faster |
| identity | 2 × 2 | 1,403.5 | 360.3 | 3.90× faster |
| outer | 1,024 elements | 12,110.5 | 3,108.3 | 3.90× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 2,360.2 | 605.6 | 3.90× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 2,868.2 | 735.2 | 3.90× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,043.5 | 1,291.0 | 3.91× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,378.5 | 352.0 | 3.92× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 2,298.5 | 586.5 | 3.92× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,382.5 | 352.5 | 3.92× faster |
| 2D vector addition | indexed row, tuple as right operand | 871.3 | 222.0 | 3.92× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 847.8 | 215.8 | 3.93× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,446.5 | 367.0 | 3.94× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 849.5 | 215.5 | 3.94× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 21,915.0 | 5,549.0 | 3.95× faster |
| sin out | 512 elements | 4,434.8 | 1,122.1 | 3.95× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,370.0 | 599.5 | 3.95× faster |
| Output reuse: tan | 512 × 3, float64 | 11,235.3 | 2,838.0 | 3.96× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 13,203.5 | 3,331.0 | 3.96× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 7,565.5 | 1,901.5 | 3.98× faster |
| 3D vector addition | indexed row, tuple as left operand | 882.7 | 221.7 | 3.98× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 13,386.5 | 3,358.5 | 3.99× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,361.5 | 592.0 | 3.99× faster |
| expand dims | 1,024 elements | 1,293.8 | 324.3 | 3.99× faster |
| rad2deg | 1,024 elements | 1,733.1 | 434.2 | 3.99× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,477.0 | 620.5 | 3.99× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 13,032.5 | 3,263.0 | 3.99× faster |
| Output reuse: logical not | 512 × 3, float64 | 1,489.4 | 372.9 | 3.99× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 845.8 | 211.6 | 4.00× faster |
| degrees | 1,024 elements | 1,744.2 | 436.2 | 4.00× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 21,166.0 | 5,286.0 | 4.00× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,464.5 | 615.0 | 4.01× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,376.0 | 343.0 | 4.01× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 22,488.5 | 5,605.0 | 4.01× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 869.4 | 216.5 | 4.02× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 856.2 | 213.2 | 4.02× faster |
| Output reuse: greater equal | 8 × 3, float64 | 666.7 | 166.0 | 4.02× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,622.0 | 1,398.0 | 4.02× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,232.0 | 1,301.0 | 4.02× faster |
| Output reuse: less | 8 × 3, float64 | 672.1 | 167.1 | 4.02× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 5,535.0 | 1,376.0 | 4.02× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,507.0 | 621.0 | 4.04× faster |
| 3D vector addition | indexed row, tuple as right operand | 904.8 | 223.9 | 4.04× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,944.5 | 1,223.0 | 4.04× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,037.5 | 1,242.5 | 4.05× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,342.0 | 577.5 | 4.06× faster |
| Output reuse: equal | 8 × 3, float64 | 680.2 | 167.6 | 4.06× faster |
| amin | 1,024 elements | 1,486.6 | 366.0 | 4.06× faster |
| Array protocol: iter | 3 int64 elements | 573.9 | 141.1 | 4.07× faster |
| Arguments: searchsorted right | 8 elements | 981.8 | 241.3 | 4.07× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,358.5 | 333.5 | 4.07× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,633.0 | 1,382.0 | 4.08× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 19,855.0 | 4,870.0 | 4.08× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,377.5 | 583.0 | 4.08× faster |
| Output reuse: sum | 512 × 3, float64 | 8,949.5 | 2,192.1 | 4.08× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,456.0 | 356.5 | 4.08× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 20,747.0 | 5,074.5 | 4.09× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,412.0 | 345.0 | 4.09× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 20,756.0 | 5,069.5 | 4.09× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 13,381.5 | 3,267.0 | 4.10× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 3,372.0 | 822.5 | 4.10× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,205.0 | 1,269.5 | 4.10× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 882.3 | 215.1 | 4.10× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 890.7 | 216.9 | 4.11× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 21,682.0 | 5,277.5 | 4.11× faster |
| Arguments: stack axis | 512 × 3, float64 | 5,456.6 | 1,326.0 | 4.12× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 784.0 | 190.5 | 4.12× faster |
| indices | 32 × 32 | 3,234.0 | 785.8 | 4.12× faster |
| Output reuse: less equal | 8 × 3, float64 | 679.8 | 165.0 | 4.12× faster |
| Output reuse: greater | 8 × 3, float64 | 696.1 | 168.7 | 4.13× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,344.0 | 568.0 | 4.13× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 5,593.0 | 1,354.0 | 4.13× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 900.2 | 217.8 | 4.13× faster |
| radians | 1,024 elements | 1,746.6 | 422.5 | 4.13× faster |
| full like | 3 elements | 875.3 | 211.7 | 4.13× faster |
| unique: return index | 512 elements | 14,465.0 | 3,498.5 | 4.13× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,322.5 | 561.0 | 4.14× faster |
| tan | 1,024 elements | 8,119.5 | 1,958.2 | 4.15× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 21,637.5 | 5,216.5 | 4.15× faster |
| Output reuse: cumprod | 512 × 3, float64 | 8,715.1 | 2,100.4 | 4.15× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 899.2 | 216.7 | 4.15× faster |
| Output reuse: radians | 512 × 3, float64 | 2,419.8 | 582.8 | 4.15× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 1,209.3 | 291.0 | 4.16× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,321.0 | 558.0 | 4.16× faster |
| identity | 32 × 32 | 1,885.6 | 452.7 | 4.17× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,692.5 | 1,366.0 | 4.17× faster |
| clip | 1,024 elements | 2,418.7 | 579.9 | 4.17× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 884.7 | 212.1 | 4.17× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 2,755.4 | 660.3 | 4.17× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,405.0 | 575.5 | 4.18× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,368.5 | 566.0 | 4.18× faster |
| deg2rad | 1,024 elements | 1,745.9 | 417.2 | 4.18× faster |
| Arguments: full like shape | 8 × 3, float64 | 1,238.3 | 295.8 | 4.19× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,388.0 | 331.0 | 4.19× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 21,545.5 | 5,138.0 | 4.19× faster |
| amax | 1,024 elements | 1,468.7 | 349.2 | 4.21× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,556.0 | 607.5 | 4.21× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 5,101.0 | 1,210.5 | 4.21× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 7,603.5 | 1,803.5 | 4.22× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 4,182.5 | 992.0 | 4.22× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 8,254.0 | 1,957.5 | 4.22× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 2,549.0 | 604.5 | 4.22× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 21,077.0 | 4,996.5 | 4.22× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 21,999.0 | 5,214.0 | 4.22× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 878.7 | 208.2 | 4.22× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 13,278.2 | 3,140.9 | 4.23× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,425.5 | 573.5 | 4.23× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 22,563.5 | 5,333.5 | 4.23× faster |
| broadcast shapes | 3 elements | 1,149.5 | 271.7 | 4.23× faster |
| Arguments: ones like shape | 8 × 3, float64 | 1,204.7 | 284.5 | 4.23× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,058.0 | 1,194.0 | 4.24× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,610.5 | 616.0 | 4.24× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 21,730.5 | 5,120.5 | 4.24× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,345.5 | 552.0 | 4.25× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 8,242.5 | 1,937.5 | 4.25× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,871.1 | 439.6 | 4.26× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,364.5 | 320.5 | 4.26× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,393.0 | 327.0 | 4.26× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 27,059.5 | 6,348.5 | 4.26× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,354.5 | 317.5 | 4.27× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 21,433.5 | 5,023.0 | 4.27× faster |
| Array method: any | 1,024 elements | 1,395.6 | 326.7 | 4.27× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 22,511.5 | 5,264.0 | 4.28× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,049.0 | 245.0 | 4.28× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 3,344.4 | 779.9 | 4.29× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,587.0 | 603.0 | 4.29× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 27,567.0 | 6,422.0 | 4.29× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 8,530.5 | 1,987.0 | 4.29× faster |
| broadcast shapes | 1,024 elements | 1,168.9 | 271.5 | 4.31× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 2,854.7 | 662.9 | 4.31× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 901.6 | 209.3 | 4.31× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 4,308.5 | 999.5 | 4.31× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,258.5 | 291.5 | 4.32× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,809.5 | 419.0 | 4.32× faster |
| Output reuse: cumsum | 512 × 3, float64 | 8,506.3 | 1,967.6 | 4.32× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 22,225.5 | 5,134.5 | 4.33× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,388.0 | 320.5 | 4.33× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,597.5 | 599.5 | 4.33× faster |
| around | 1,024 elements | 1,391.8 | 321.0 | 4.34× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 2,518.5 | 579.5 | 4.35× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,827.9 | 420.4 | 4.35× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,669.0 | 1,300.0 | 4.36× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,234.5 | 283.0 | 4.36× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 2,323.0 | 532.5 | 4.36× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 22,267.0 | 5,102.5 | 4.36× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 22,453.5 | 5,143.0 | 4.37× faster |
| positive | 1,024 elements | 812.4 | 185.7 | 4.37× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 6,762.5 | 1,545.5 | 4.38× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,933.0 | 897.5 | 4.38× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,575.0 | 586.0 | 4.39× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 3,493.5 | 794.6 | 4.40× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 8,855.0 | 2,013.5 | 4.40× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 5,462.0 | 1,240.5 | 4.40× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,576.0 | 585.0 | 4.40× faster |
| Output reuse: std | 512 × 3, float64 | 29,562.5 | 6,703.5 | 4.41× faster |
| vecdot | 3 elements | 730.1 | 165.5 | 4.41× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,571.0 | 582.5 | 4.41× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,658.5 | 1,055.0 | 4.42× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 5,490.0 | 1,242.5 | 4.42× faster |
| in-place bitwise or | 1,024 elements | 1,221.0 | 276.0 | 4.42× faster |
| Output reuse: sin | 512 × 3, float64 | 12,035.5 | 2,720.2 | 4.42× faster |
| interp | 1,024 elements | 7,254.0 | 1,639.3 | 4.43× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 5,521.5 | 1,246.0 | 4.43× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,376.0 | 536.0 | 4.43× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,078.5 | 243.0 | 4.44× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,321.5 | 522.5 | 4.44× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,385.0 | 311.5 | 4.45× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,145.0 | 257.5 | 4.45× faster |
| Output reuse: var | 512 × 3, float64 | 28,271.4 | 6,357.7 | 4.45× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,727.0 | 613.0 | 4.45× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 881.0 | 198.0 | 4.45× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 5,496.5 | 1,234.5 | 4.45× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 9,599.3 | 2,155.6 | 4.45× faster |
| integer power | 1,024 elements, int64 | 2,359.8 | 529.4 | 4.46× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 9,529.0 | 2,137.4 | 4.46× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 5,544.0 | 1,240.6 | 4.47× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,084.5 | 242.5 | 4.47× faster |
| linalg.det | 32 × 32 | 9,694.3 | 2,166.8 | 4.47× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,385.0 | 309.5 | 4.47× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 1,074.0 | 240.0 | 4.48× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,528.0 | 564.5 | 4.48× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,483.5 | 554.5 | 4.48× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,270.0 | 283.5 | 4.48× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,120.0 | 250.0 | 4.48× faster |
| Output reuse: right shift | 8 × 3, int64 | 751.7 | 167.7 | 4.48× faster |
| full | 3 elements | 748.8 | 167.0 | 4.48× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,610.0 | 1,027.0 | 4.49× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 1,070.0 | 237.5 | 4.51× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,873.5 | 859.0 | 4.51× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,444.5 | 541.5 | 4.51× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,178.5 | 261.0 | 4.52× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,287.0 | 285.0 | 4.52× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,455.0 | 543.0 | 4.52× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,188.0 | 262.5 | 4.53× faster |
| integer pow | 1,024 elements, int64 | 2,389.7 | 527.9 | 4.53× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,364.0 | 522.0 | 4.53× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 5,238.5 | 1,156.0 | 4.53× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 5,828.5 | 1,286.0 | 4.53× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 1,074.5 | 237.0 | 4.53× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 3,361.7 | 741.4 | 4.53× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,381.5 | 525.0 | 4.54× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,567.5 | 565.5 | 4.54× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,726.5 | 600.5 | 4.54× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 5,191.0 | 1,143.0 | 4.54× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 748.0 | 164.7 | 4.54× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 5,305.5 | 1,167.5 | 4.54× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,475.0 | 544.5 | 4.55× faster |
| Output reuse: remainder | 512 × 3, float64 | 12,199.0 | 2,683.1 | 4.55× faster |
| array | 1,024 elements | 30,841.1 | 6,776.7 | 4.55× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,162.0 | 255.0 | 4.56× faster |
| Array protocol: repr | 1,024 int64 elements | 30,007.7 | 6,578.8 | 4.56× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,437.0 | 534.0 | 4.56× faster |
| meshgrid | two 32-element vectors | 12,167.8 | 2,663.9 | 4.57× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 5,507.0 | 1,205.5 | 4.57× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,589.5 | 565.5 | 4.58× faster |
| in-place bitwise and | 1,024 elements | 1,220.5 | 266.5 | 4.58× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 5,478.5 | 1,196.0 | 4.58× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,472.5 | 539.5 | 4.58× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,526.5 | 551.0 | 4.59× faster |
| determinant | 32 × 32 | 9,702.8 | 2,113.8 | 4.59× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,916.5 | 852.5 | 4.59× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,138.0 | 247.5 | 4.60× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,594.0 | 564.0 | 4.60× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,606.0 | 566.0 | 4.60× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,466.5 | 535.5 | 4.61× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,478.5 | 538.0 | 4.61× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 747.3 | 162.1 | 4.61× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,637.0 | 572.0 | 4.61× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,815.0 | 827.5 | 4.61× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,612.5 | 566.5 | 4.61× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,620.0 | 567.5 | 4.62× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 1,173.0 | 254.0 | 4.62× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,363.5 | 295.0 | 4.62× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,440.0 | 527.5 | 4.63× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 8,273.5 | 1,788.5 | 4.63× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,169.0 | 900.5 | 4.63× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 754.0 | 162.7 | 4.63× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,345.5 | 505.5 | 4.64× faster |
| Arguments: std ddof | 512 × 3, float64 | 30,197.3 | 6,507.9 | 4.64× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 7,880.5 | 1,698.0 | 4.64× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,454.5 | 528.5 | 4.64× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,610.5 | 562.0 | 4.65× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,381.0 | 512.5 | 4.65× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 5,264.0 | 1,132.0 | 4.65× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,381.0 | 511.0 | 4.66× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,356.5 | 505.5 | 4.66× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 5,809.5 | 1,246.0 | 4.66× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,589.0 | 554.5 | 4.67× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,524.0 | 540.5 | 4.67× faster |
| fabs | 1,024 elements | 1,758.0 | 376.4 | 4.67× faster |
| Output reuse: left shift | 8 × 3, int64 | 759.3 | 162.5 | 4.67× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 3,798.5 | 812.5 | 4.68× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,377.5 | 508.5 | 4.68× faster |
| Arguments: diff order axis | 8 × 3, float64 | 3,961.1 | 846.2 | 4.68× faster |
| Arguments: std correction | 512 × 3, float64 | 30,008.8 | 6,397.1 | 4.69× faster |
| Arguments: std dtype | 512 × 3, float64 | 30,222.1 | 6,431.2 | 4.70× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,142.0 | 243.0 | 4.70× faster |
| bincount | 1,024 elements | 1,285.0 | 273.4 | 4.70× faster |
| where | 3 elements | 814.2 | 173.2 | 4.70× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,385.0 | 507.0 | 4.70× faster |
| broadcast to | 3 elements | 2,145.3 | 455.9 | 4.71× faster |
| broadcast to | 1,024 elements | 2,146.1 | 456.0 | 4.71× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,158.5 | 246.0 | 4.71× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 6,441.0 | 1,364.5 | 4.72× faster |
| repeat | 3 elements | 914.4 | 193.7 | 4.72× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,521.5 | 534.0 | 4.72× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,484.0 | 525.5 | 4.73× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 2,426.0 | 513.0 | 4.73× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,532.5 | 535.5 | 4.73× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 5,561.0 | 1,175.0 | 4.73× faster |
| Arguments: var dtype | 512 × 3, float64 | 28,878.3 | 6,100.5 | 4.73× faster |
| Arguments: var ddof | 512 × 3, float64 | 29,140.3 | 6,149.3 | 4.74× faster |
| Arguments: var correction | 512 × 3, float64 | 28,999.2 | 6,118.4 | 4.74× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 6,100.0 | 1,287.0 | 4.74× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,429.0 | 511.5 | 4.75× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,448.0 | 515.5 | 4.75× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 1,178.5 | 248.0 | 4.75× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 5,694.5 | 1,197.5 | 4.76× faster |
| 2D vector addition | existing row, tuple as right operand | 713.9 | 150.1 | 4.76× faster |
| integer operator.power | 1,024 elements, int64 | 2,427.4 | 509.9 | 4.76× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,411.0 | 506.0 | 4.76× faster |
| 3D vector addition | existing row, tuple as right operand | 726.6 | 152.4 | 4.77× faster |
| matmul | 3 elements | 777.1 | 162.9 | 4.77× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,625.0 | 549.5 | 4.78× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,539.5 | 531.5 | 4.78× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,581.5 | 540.0 | 4.78× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,548.5 | 533.0 | 4.78× faster |
| 2D vector addition | existing row, tuple as left operand | 688.8 | 143.8 | 4.79× faster |
| round | 1,024 elements | 1,327.5 | 277.0 | 4.79× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 892.0 | 186.0 | 4.80× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 4,175.5 | 870.0 | 4.80× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,539.5 | 528.5 | 4.81× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 958.0 | 199.0 | 4.81× faster |
| count nonzero | 1,024 elements | 788.0 | 163.6 | 4.82× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 5,227.0 | 1,085.0 | 4.82× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,520.0 | 522.5 | 4.82× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,466.0 | 510.5 | 4.83× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,687.0 | 556.0 | 4.83× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 5,304.0 | 1,095.5 | 4.84× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 701.2 | 144.8 | 4.84× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 5,583.0 | 1,151.5 | 4.85× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 990.5 | 204.0 | 4.86× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 3,553.6 | 731.4 | 4.86× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 721.7 | 148.5 | 4.86× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 4,530.5 | 931.5 | 4.86× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,461.0 | 505.5 | 4.87× faster |
| interp.unordered | 1,024 elements | 61,443.3 | 12,600.6 | 4.88× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,750.4 | 563.4 | 4.88× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,382.0 | 487.5 | 4.89× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 5,107.5 | 1,044.5 | 4.89× faster |
| Output reuse: argmin | 512 × 3, float64 | 4,021.0 | 821.4 | 4.90× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,449.5 | 296.0 | 4.90× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 713.2 | 145.5 | 4.90× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 918.5 | 187.0 | 4.91× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 695.9 | 141.4 | 4.92× faster |
| array split | 1,024 elements | 5,697.7 | 1,157.1 | 4.92× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,601.5 | 527.0 | 4.94× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,420.0 | 287.5 | 4.94× faster |
| 3D vector addition | existing row, tuple as left operand | 721.9 | 146.0 | 4.94× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,379.5 | 481.0 | 4.95× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,395.5 | 484.0 | 4.95× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,389.0 | 482.5 | 4.95× faster |
| 2D vector subtraction | existing row, tuple as left operand | 710.5 | 143.4 | 4.95× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 4,840.5 | 976.0 | 4.96× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,625.0 | 1,134.0 | 4.96× faster |
| split | 1,024 elements | 6,212.3 | 1,251.9 | 4.96× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,246.5 | 855.5 | 4.96× faster |
| in-place bitwise xor | 1,024 elements | 1,224.5 | 246.0 | 4.98× faster |
| outer | 3 elements | 1,732.3 | 347.5 | 4.99× faster |
| Arguments: index memoryview | 512 × 3, float64 | 7,453.8 | 1,494.7 | 4.99× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 5,441.5 | 1,088.5 | 5.00× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,767.5 | 952.5 | 5.01× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 5,106.5 | 1,020.0 | 5.01× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,919.5 | 1,181.5 | 5.01× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 737.0 | 146.9 | 5.02× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,330.5 | 464.5 | 5.02× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,630.5 | 524.0 | 5.02× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,064.5 | 212.0 | 5.02× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,374.5 | 472.5 | 5.03× faster |
| Output reuse: stack | 512 × 3, float64 | 7,327.5 | 1,457.2 | 5.03× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,464.0 | 490.0 | 5.03× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 936.0 | 186.0 | 5.03× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,388.0 | 474.0 | 5.04× faster |
| 2D vector subtraction | existing row, tuple as right operand | 707.9 | 140.4 | 5.04× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,373.5 | 470.5 | 5.04× faster |
| Output reuse: logical xor | 512 × 3, float64 | 2,075.6 | 411.3 | 5.05× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 6,610.0 | 1,308.0 | 5.05× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,469.5 | 488.5 | 5.06× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,357.5 | 465.5 | 5.06× faster |
| 3D vector subtraction | existing row, tuple as right operand | 717.3 | 141.6 | 5.07× faster |
| flatnonzero | 1,024 elements | 3,379.0 | 666.3 | 5.07× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 5,958.5 | 1,174.5 | 5.07× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,304.5 | 454.0 | 5.08× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 4,857.0 | 956.5 | 5.08× faster |
| Arguments: array split axis | 512 × 3, float64 | 5,355.1 | 1,052.3 | 5.09× faster |
| 3D vector subtraction | existing row, tuple as left operand | 737.8 | 144.8 | 5.10× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,701.5 | 922.5 | 5.10× faster |
| Arguments: array split axis | 8 × 3, float64 | 5,308.9 | 1,041.2 | 5.10× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 1,269.4 | 248.7 | 5.10× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,479.5 | 485.5 | 5.11× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,565.0 | 502.0 | 5.11× faster |
| array split | 3 elements | 4,889.3 | 955.8 | 5.12× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,261.5 | 442.0 | 5.12× faster |
| prod | 1,024 elements | 2,360.5 | 461.2 | 5.12× faster |
| nonzero | 1,024 elements | 2,922.0 | 570.9 | 5.12× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 9,068.5 | 1,771.5 | 5.12× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 731.3 | 142.8 | 5.12× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 2,255.5 | 439.5 | 5.13× faster |
| Arguments: prod dtype | 8 × 3, float64 | 2,267.8 | 441.8 | 5.13× faster |
| searchsorted | 3 elements | 861.3 | 167.4 | 5.15× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 8,841.0 | 1,717.5 | 5.15× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,252.0 | 437.0 | 5.15× faster |
| split | 3 elements | 5,504.4 | 1,068.1 | 5.15× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,447.0 | 279.5 | 5.18× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,935.0 | 1,145.5 | 5.18× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,379.0 | 458.5 | 5.19× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 4,979.0 | 957.5 | 5.20× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,449.5 | 471.0 | 5.20× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 713.1 | 137.1 | 5.20× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 6,906.5 | 1,325.5 | 5.21× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 4,926.5 | 944.5 | 5.22× faster |
| Output reuse: mean | 512 × 3, float64 | 11,480.7 | 2,200.9 | 5.22× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,524.0 | 482.0 | 5.24× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 4,208.0 | 802.0 | 5.25× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 734.2 | 139.0 | 5.28× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 2,228.0 | 421.5 | 5.29× faster |
| repeat | 1,024 elements | 2,993.4 | 565.2 | 5.30× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,410.5 | 454.5 | 5.30× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,486.5 | 468.5 | 5.31× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,588.5 | 487.5 | 5.31× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 5,932.0 | 1,116.0 | 5.32× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,791.5 | 901.0 | 5.32× faster |
| sum function: out | 8 × 4 × 3, float64 | 2,682.6 | 504.3 | 5.32× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 4,840.5 | 908.5 | 5.33× faster |
| arctan2 | 1,024 elements | 16,698.0 | 3,133.7 | 5.33× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,288.5 | 429.0 | 5.33× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 41,277.5 | 7,724.0 | 5.34× faster |
| sinh | 1,024 elements | 13,907.3 | 2,590.0 | 5.37× faster |
| Array method: mean | 1,024 elements | 2,381.8 | 443.1 | 5.38× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,451.5 | 455.5 | 5.38× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,370.0 | 439.5 | 5.39× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,881.0 | 905.0 | 5.39× faster |
| zeros like: dtype=bool | 8 elements | 1,086.8 | 201.2 | 5.40× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 4,383.5 | 811.0 | 5.41× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,269.5 | 419.5 | 5.41× faster |
| Array method: sum | 3 elements | 551.2 | 101.6 | 5.43× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,683.0 | 863.0 | 5.43× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 8,559.1 | 1,575.5 | 5.43× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 25,903.5 | 4,765.5 | 5.44× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 5,243.5 | 964.5 | 5.44× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,408.0 | 441.5 | 5.45× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,364.5 | 433.5 | 5.45× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 26,191.0 | 4,795.0 | 5.46× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 4,846.5 | 887.0 | 5.46× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,413.0 | 441.5 | 5.47× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 5,103.5 | 932.0 | 5.48× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 6,799.0 | 1,241.0 | 5.48× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,888.0 | 891.5 | 5.48× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 6,789.0 | 1,237.0 | 5.49× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,738.0 | 861.0 | 5.50× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,749.5 | 861.5 | 5.51× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 4,783.5 | 864.5 | 5.53× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 4,429.5 | 798.0 | 5.55× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 4,937.0 | 888.5 | 5.56× faster |
| Arguments: sort descending | 512 × 3, float64 | 11,821.9 | 2,127.4 | 5.56× faster |
| meshgrid | two 3-element vectors | 10,887.4 | 1,952.0 | 5.58× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 4,122.2 | 738.8 | 5.58× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 40,787.5 | 7,301.5 | 5.59× faster |
| integer operator.matmul | 3 elements, int64 | 783.9 | 140.2 | 5.59× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 5,782.7 | 1,032.5 | 5.60× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,453.5 | 259.0 | 5.61× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 6,226.0 | 1,106.5 | 5.63× faster |
| around | 3 elements | 985.2 | 174.8 | 5.64× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,356.5 | 417.5 | 5.64× faster |
| zeros like: dtype=int | 8 elements | 1,081.4 | 191.5 | 5.65× faster |
| zeros like: dtype=float | 8 elements | 1,083.5 | 191.1 | 5.67× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 5,278.0 | 928.5 | 5.68× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,365.0 | 416.0 | 5.69× faster |
| Output reuse: argmax | 512 × 3, float64 | 4,943.1 | 869.2 | 5.69× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,312.5 | 406.0 | 5.70× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 6,439.0 | 1,130.0 | 5.70× faster |
| Arguments: interp period | 8 elements | 9,295.5 | 1,625.1 | 5.72× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,387.0 | 241.5 | 5.74× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 3,195.7 | 556.0 | 5.75× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,348.0 | 406.5 | 5.78× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 927.9 | 160.5 | 5.78× faster |
| Arguments: prod dtype | 512 × 3, float64 | 9,410.9 | 1,625.3 | 5.79× faster |
| zeros like: dtype=bool | 512 elements | 1,181.1 | 203.9 | 5.79× faster |
| Output reuse: sinh | 512 × 3, float64 | 21,107.8 | 3,643.0 | 5.79× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,402.5 | 241.0 | 5.82× faster |
| argsort | 3 elements, non-monotonic | 1,172.3 | 201.3 | 5.82× faster |
| ptp | 3 elements | 1,930.3 | 330.1 | 5.85× faster |
| Output reuse: fabs | 512 × 3, float64 | 2,433.0 | 415.4 | 5.86× faster |
| interp.periodic | 3 elements | 8,832.7 | 1,505.9 | 5.87× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 2,862.1 | 485.8 | 5.89× faster |
| Output reuse: hypot | 512 × 3, float64 | 12,625.8 | 2,130.1 | 5.93× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 4,900.5 | 824.0 | 5.95× faster |
| zeros like: dtype=float | 512 elements | 1,341.0 | 223.6 | 6.00× faster |
| isclose | 1,024 elements | 16,890.5 | 2,813.1 | 6.00× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 6,852.0 | 1,139.5 | 6.01× faster |
| Output reuse: all | 512 × 3, float64 | 8,403.8 | 1,397.0 | 6.02× faster |
| Output reuse: round | 8 × 3, float64 | 966.2 | 160.4 | 6.02× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 3,659.5 | 606.5 | 6.03× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 4,352.5 | 720.0 | 6.05× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 3,623.5 | 599.0 | 6.05× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 3,678.0 | 607.5 | 6.05× faster |
| Array method: all | 3 elements | 1,069.4 | 176.6 | 6.06× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 8,399.5 | 1,383.5 | 6.07× faster |
| zeros like: dtype=int | 512 elements | 1,359.9 | 223.9 | 6.07× faster |
| argmax | 3 elements | 934.7 | 153.4 | 6.09× faster |
| inner | 3 elements | 727.3 | 118.8 | 6.12× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 6,858.0 | 1,106.0 | 6.20× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 8,310.0 | 1,338.5 | 6.21× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 18,216.4 | 2,932.7 | 6.21× faster |
| in-place bitwise or | 3 elements | 883.5 | 142.0 | 6.22× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 4,052.5 | 651.0 | 6.23× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 8,408.0 | 1,349.5 | 6.23× faster |
| Output reuse: vecdot | 512 × 3, float64 | 4,694.8 | 753.0 | 6.23× faster |
| argmin | 3 elements | 923.5 | 147.7 | 6.25× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,423.0 | 387.5 | 6.25× faster |
| 2D vector cross product | pre-existing rows | 444.8 | 71.1 | 6.26× faster |
| in-place left shift | 3 elements | 902.5 | 144.0 | 6.27× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 8,234.0 | 1,312.0 | 6.28× faster |
| in-place right shift | 3 elements | 898.0 | 143.0 | 6.28× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 2,683.5 | 426.3 | 6.29× faster |
| Output reuse: take | 512 × 3, float64 | 3,582.0 | 566.1 | 6.33× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 2,697.6 | 425.8 | 6.34× faster |
| in-place bitwise xor | 3 elements | 906.0 | 143.0 | 6.34× faster |
| operator.matmul | 3 elements | 820.5 | 128.9 | 6.37× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 6,262.4 | 983.2 | 6.37× faster |
| hstack | 3 elements | 1,216.7 | 189.9 | 6.41× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 2,259.5 | 352.0 | 6.42× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,778.2 | 276.8 | 6.42× faster |
| Array method: mean | 3 elements | 1,938.8 | 301.6 | 6.43× faster |
| Arguments: clip aliases | 8 × 3, float64 | 2,264.6 | 351.9 | 6.44× faster |
| mod | 1,024 elements | 8,066.1 | 1,252.5 | 6.44× faster |
| remainder | 1,024 elements | 8,077.1 | 1,252.4 | 6.45× faster |
| sum | 1,024 elements | 1,615.4 | 250.3 | 6.45× faster |
| in-place bitwise and | 3 elements | 916.5 | 142.0 | 6.45× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 68,085.7 | 10,432.5 | 6.53× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 68,602.2 | 10,494.2 | 6.54× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 7,774.0 | 1,176.0 | 6.61× faster |
| in-place mod | 3 elements | 942.0 | 142.0 | 6.63× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,192.5 | 329.5 | 6.65× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 10,109.8 | 1,518.0 | 6.66× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,313.0 | 347.0 | 6.67× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,803.7 | 269.6 | 6.69× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 11,599.5 | 1,728.0 | 6.71× faster |
| nansum | 1,024 elements, finite/NaN | 6,798.1 | 1,005.5 | 6.76× faster |
| round | 3 elements | 891.1 | 131.7 | 6.77× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 4,421.7 | 651.2 | 6.79× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,540.5 | 374.0 | 6.79× faster |
| ones like | 3 elements | 1,087.9 | 160.0 | 6.80× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 7,780.5 | 1,140.0 | 6.82× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,109.5 | 308.0 | 6.85× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,503.0 | 365.0 | 6.86× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 5,334.3 | 777.7 | 6.86× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,305.5 | 336.0 | 6.86× faster |
| ravel multi index | 1,024 elements | 5,765.4 | 840.1 | 6.86× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,329.0 | 338.0 | 6.89× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,268.0 | 328.5 | 6.90× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 2,898.0 | 419.0 | 6.92× faster |
| tile | 1,024 elements | 2,953.0 | 421.3 | 7.01× faster |
| Output reuse: sum | 8 × 3, float64 | 1,871.5 | 266.6 | 7.02× faster |
| Output reuse: nansum | 512 × 3, float64 | 13,300.4 | 1,894.4 | 7.02× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,847.0 | 405.5 | 7.02× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 2,488.5 | 353.0 | 7.05× faster |
| Output reuse: amin | 512 × 3, float64 | 18,829.4 | 2,668.4 | 7.06× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 26,999.1 | 3,814.0 | 7.08× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,320.0 | 326.5 | 7.11× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 17,639.0 | 2,482.0 | 7.11× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,439.4 | 202.5 | 7.11× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 61,487.3 | 8,649.9 | 7.11× faster |
| linspace | 1,024 elements | 5,379.9 | 755.2 | 7.12× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,245.5 | 314.5 | 7.14× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 4,594.9 | 639.6 | 7.18× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,195.5 | 305.0 | 7.20× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,141.5 | 296.5 | 7.22× faster |
| cumsum | 3 elements | 1,327.3 | 183.7 | 7.23× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 62,625.6 | 8,637.2 | 7.25× faster |
| Output reuse: logical and | 8 × 3, float64 | 1,588.5 | 218.4 | 7.27× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,925.0 | 402.0 | 7.28× faster |
| mean method: out | 8 × 4 × 3, float64 | 4,469.3 | 612.2 | 7.30× faster |
| Output reuse: prod | 8 × 3, float64 | 1,810.3 | 247.1 | 7.33× faster |
| indices | 2 × 2 | 2,322.9 | 315.3 | 7.37× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,263.5 | 307.0 | 7.37× faster |
| zeros like | 1,024 elements | 1,301.8 | 176.0 | 7.40× faster |
| ones | 3 elements | 814.7 | 109.8 | 7.42× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,029.0 | 407.5 | 7.43× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,292.0 | 308.0 | 7.44× faster |
| unique: return index, return counts, return inverse | 512 elements | 32,626.4 | 4,368.5 | 7.47× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,348.5 | 314.0 | 7.48× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,775.0 | 371.0 | 7.48× faster |
| Arguments: unique options | 512 elements | 32,037.0 | 4,273.2 | 7.50× faster |
| var | 1,024 elements | 10,236.8 | 1,362.8 | 7.51× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,939.0 | 391.0 | 7.52× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,842.2 | 244.5 | 7.53× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,332.0 | 309.5 | 7.53× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,451.5 | 325.0 | 7.54× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,391.5 | 316.5 | 7.56× faster |
| Arguments: argsort descending | 512 × 3, float64 | 12,448.4 | 1,645.8 | 7.56× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,237.0 | 295.0 | 7.58× faster |
| diagflat | 32 elements | 4,086.9 | 537.3 | 7.61× faster |
| std | 1,024 elements | 10,863.4 | 1,427.7 | 7.61× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,880.0 | 378.0 | 7.62× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,514.5 | 328.0 | 7.67× faster |
| isneginf | 3 elements | 1,236.2 | 160.4 | 7.71× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 2,479.0 | 321.5 | 7.71× faster |
| random.uniform | 3 elements | 1,683.7 | 218.0 | 7.72× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,957.0 | 382.5 | 7.73× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,575.5 | 332.0 | 7.76× faster |
| Output reuse: all | 8 × 3, float64 | 1,890.1 | 243.4 | 7.77× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,843.5 | 366.0 | 7.77× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,373.5 | 305.0 | 7.78× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 8,122.0 | 1,042.5 | 7.79× faster |
| 3D vector dot product | pre-existing rows | 533.7 | 68.5 | 7.79× faster |
| Output reuse: amin | 8 × 3, float64 | 2,057.3 | 263.9 | 7.80× faster |
| Output reuse: logical xor | 8 × 3, float64 | 1,682.3 | 215.7 | 7.80× faster |
| clip | 3 elements | 1,745.1 | 223.7 | 7.80× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,260.5 | 288.5 | 7.84× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 4,782.5 | 610.3 | 7.84× faster |
| Output reuse: take | 8 × 3, float64 | 1,577.7 | 201.3 | 7.84× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 4,493.0 | 572.5 | 7.85× faster |
| dot | 3 elements | 532.4 | 67.8 | 7.85× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,901.0 | 623.5 | 7.86× faster |
| Output reuse: logical and | 512 × 3, float64 | 3,590.1 | 456.4 | 7.87× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,928.5 | 371.5 | 7.88× faster |
| Output reuse: amax | 8 × 3, float64 | 2,080.6 | 263.9 | 7.88× faster |
| 2D vector dot product | pre-existing rows | 534.3 | 67.7 | 7.89× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 21,554.0 | 2,730.5 | 7.89× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,961.5 | 370.0 | 8.00× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,455.5 | 305.0 | 8.05× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,759.0 | 340.5 | 8.10× faster |
| Output reuse: any | 8 × 3, float64 | 1,903.7 | 234.9 | 8.10× faster |
| diagflat | 3 elements | 3,558.0 | 438.6 | 8.11× faster |
| Output reuse: amax | 512 × 3, float64 | 18,864.2 | 2,299.2 | 8.20× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,114.5 | 257.5 | 8.21× faster |
| Output reuse: nanmax | 512 × 3, float64 | 19,981.1 | 2,432.1 | 8.22× faster |
| Output reuse: nanmin | 512 × 3, float64 | 20,019.8 | 2,429.6 | 8.24× faster |
| mean | 1,024 elements | 2,644.1 | 320.2 | 8.26× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,459.6 | 176.7 | 8.26× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,426.0 | 293.5 | 8.27× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,885.5 | 347.0 | 8.32× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,207.0 | 385.5 | 8.32× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,507.0 | 300.0 | 8.36× faster |
| operator.divmod | 1,024 elements | 10,315.8 | 1,234.3 | 8.36× faster |
| unique: return index | 8 elements | 4,698.2 | 561.0 | 8.37× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,175.5 | 378.5 | 8.39× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,774.5 | 568.5 | 8.40× faster |
| integer divmod | 1,024 elements, int64 | 10,227.5 | 1,215.7 | 8.41× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 2,152.0 | 254.5 | 8.46× faster |
| sort | 1,024 elements, non-monotonic, repeated | 20,109.1 | 2,374.3 | 8.47× faster |
| Output reuse: logical or | 8 × 3, float64 | 1,649.5 | 194.7 | 8.47× faster |
| Output reuse: isneginf | 8 × 3, float64 | 1,254.5 | 147.7 | 8.49× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,879.5 | 339.0 | 8.49× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,036.0 | 356.5 | 8.52× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 15,667.0 | 1,836.5 | 8.53× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,198.0 | 256.5 | 8.57× faster |
| zeros like | 3 elements | 993.2 | 115.9 | 8.57× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,532.0 | 295.0 | 8.58× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,200.5 | 256.0 | 8.60× faster |
| prod | 3 elements | 1,294.8 | 150.3 | 8.61× faster |
| any | 3 elements | 1,815.5 | 210.5 | 8.62× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,553.5 | 296.0 | 8.63× faster |
| mean function: out | 8 × 4 × 3, float64 | 4,978.0 | 576.1 | 8.64× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 15,368.0 | 1,761.5 | 8.72× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,524.5 | 288.5 | 8.75× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,242.0 | 255.0 | 8.79× faster |
| Arguments: index memoryview | 8 × 3, float64 | 1,637.0 | 186.1 | 8.80× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,055.0 | 347.0 | 8.80× faster |
| linalg.det | 3 × 3 | 2,326.7 | 263.0 | 8.85× faster |
| unique with inverse indices | 512 elements, int64, reversed | 30,593.5 | 3,457.5 | 8.85× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,584.5 | 630.5 | 8.86× faster |
| determinant | 3 × 3 | 2,332.2 | 263.3 | 8.86× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 5,053.5 | 566.1 | 8.93× faster |
| linspace: dtype=int64 | 8 samples | 5,796.4 | 648.5 | 8.94× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 26,143.4 | 2,890.6 | 9.04× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 20,062.9 | 2,206.9 | 9.09× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,842.7 | 202.1 | 9.12× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,320.5 | 254.5 | 9.12× faster |
| 3D vector squared length | pre-existing rows | 573.8 | 62.8 | 9.14× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,043.5 | 333.0 | 9.14× faster |
| cumprod | 3 elements | 1,243.3 | 136.0 | 9.14× faster |
| isposinf | 3 elements | 1,599.2 | 174.0 | 9.19× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,337.5 | 253.5 | 9.22× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 20,849.8 | 2,259.3 | 9.23× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 28,281.5 | 3,033.5 | 9.32× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 20,452.7 | 2,191.8 | 9.33× faster |
| 2D vector squared length | pre-existing rows | 591.7 | 63.0 | 9.39× faster |
| squared length | 3 elements | 594.9 | 63.2 | 9.41× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,390.0 | 253.0 | 9.45× faster |
| Output reuse: prod | 512 × 3, float64 | 8,561.1 | 904.7 | 9.46× faster |
| Arguments: sort descending | 8 × 3, float64 | 2,574.4 | 271.8 | 9.47× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 2,602.0 | 274.0 | 9.50× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 5,001.8 | 526.4 | 9.50× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 5,781.5 | 605.4 | 9.55× faster |
| linspace: dtype=float64 | 8 samples | 4,941.5 | 516.2 | 9.57× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,419.0 | 252.0 | 9.60× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,425.0 | 563.0 | 9.64× faster |
| linspace: dtype=bool | 8 samples | 5,337.6 | 552.6 | 9.66× faster |
| linspace: endpoint=False | 8 samples | 3,845.9 | 385.8 | 9.97× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 28,342.5 | 2,830.5 | 10.01× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 1,974.4 | 193.6 | 10.20× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 9,054.5 | 887.7 | 10.20× faster |
| Output reuse: any | 512 × 3, float64 | 7,544.0 | 733.0 | 10.29× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,839.5 | 178.6 | 10.30× faster |
| allclose | 1,024 elements | 18,749.7 | 1,812.5 | 10.34× faster |
| any | 1,024 elements | 2,204.1 | 211.3 | 10.43× faster |
| linspace: retstep=True | 8 samples | 4,445.9 | 413.2 | 10.76× faster |
| Output reuse: ptp | 8 × 3, float64 | 2,983.3 | 275.6 | 10.82× faster |
| Output reuse: nanmin | 8 × 3, float64 | 2,916.7 | 267.9 | 10.89× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,620.5 | 148.8 | 10.89× faster |
| vector norm: ord=3, axis=0 | 8 elements | 3,804.0 | 349.2 | 10.89× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 3,798.1 | 342.4 | 11.09× faster |
| Output reuse: nanmax | 8 × 3, float64 | 2,970.8 | 266.9 | 11.13× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 12,538.0 | 1,117.0 | 11.22× faster |
| amax | 3 elements | 1,235.3 | 109.6 | 11.27× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 15,272.5 | 1,350.0 | 11.31× faster |
| amin | 3 elements | 1,261.4 | 111.2 | 11.34× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 2,992.6 | 261.8 | 11.43× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 17,648.6 | 1,543.5 | 11.43× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,622.5 | 403.0 | 11.47× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 60,752.6 | 5,267.6 | 11.53× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 60,533.8 | 5,243.4 | 11.54× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 15,239.5 | 1,320.0 | 11.55× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 6,458.5 | 558.8 | 11.56× faster |
| sum | 3 elements | 1,282.9 | 110.7 | 11.59× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 61,469.2 | 5,225.0 | 11.76× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 12,650.0 | 1,063.0 | 11.90× faster |
| nansum | 3 elements, finite/NaN | 3,465.1 | 290.4 | 11.93× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 12,840.0 | 1,070.0 | 12.00× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 63,834.6 | 5,308.1 | 12.03× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 64,107.5 | 5,322.4 | 12.04× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 12,603.5 | 1,037.0 | 12.15× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 64,094.9 | 5,267.3 | 12.17× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 63,962.4 | 5,233.9 | 12.22× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,803.0 | 392.0 | 12.25× faster |
| roll | 1,024 elements | 6,371.1 | 508.6 | 12.53× faster |
| integer mod | 1,024 elements, int64 | 8,377.8 | 665.8 | 12.58× faster |
| linalg.norm | 3 elements | 1,034.7 | 82.2 | 12.59× faster |
| mean | 3 elements | 2,278.3 | 180.3 | 12.64× faster |
| integer remainder | 1,024 elements, int64 | 8,381.0 | 661.6 | 12.67× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,526.0 | 354.0 | 12.79× faster |
| tile | 3 elements | 2,445.3 | 189.3 | 12.92× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 13,725.5 | 1,052.0 | 13.05× faster |
| integer operator.remainder | 1,024 elements, int64 | 8,516.0 | 652.5 | 13.05× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 13,908.0 | 1,064.0 | 13.07× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 13,506.0 | 1,022.0 | 13.22× faster |
| integer floor divide | 1,024 elements, int64 | 8,347.4 | 631.5 | 13.22× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 13,523.0 | 1,022.0 | 13.23× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,671.0 | 352.0 | 13.27× faster |
| argwhere | 3 elements | 1,914.0 | 144.1 | 13.28× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 15,954.0 | 1,198.2 | 13.31× faster |
| all | 3 elements | 1,710.1 | 127.5 | 13.41× faster |
| 3D vector length (norm) | pre-existing rows | 1,076.2 | 80.1 | 13.44× faster |
| random.seed | seed value | 1,375.7 | 102.1 | 13.47× faster |
| unique with inverse indices | 512 elements, float64, reversed | 30,124.0 | 2,230.5 | 13.51× faster |
| 2D vector length (norm) | pre-existing rows | 1,076.9 | 79.3 | 13.58× faster |
| operator.floordiv | 1,024 elements | 8,495.9 | 618.9 | 13.73× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 27,921.0 | 2,033.5 | 13.73× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 14,879.0 | 1,081.5 | 13.76× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 14,900.5 | 1,067.0 | 13.96× faster |
| distance | 3 elements | 1,570.5 | 111.9 | 14.03× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 63,287.1 | 4,509.1 | 14.04× faster |
| squared distance | 3 elements | 1,002.8 | 71.4 | 14.04× faster |
| linspace: array endpoints, axis=1 | 512 samples | 22,825.9 | 1,614.9 | 14.13× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 73,981.3 | 5,212.3 | 14.19× faster |
| 3D vector distance | pre-existing rows | 1,588.3 | 111.9 | 14.19× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 4,823.0 | 338.5 | 14.25× faster |
| 2D vector squared distance | pre-existing rows | 1,001.9 | 70.1 | 14.29× faster |
| 2D vector distance | pre-existing rows | 1,587.0 | 110.0 | 14.43× faster |
| 3D vector squared distance | pre-existing rows | 1,016.4 | 70.3 | 14.46× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 64,384.6 | 4,443.9 | 14.49× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 13,278.7 | 908.1 | 14.62× faster |
| Output reuse: mean | 8 × 3, float64 | 3,969.2 | 270.3 | 14.68× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 28,892.5 | 1,966.5 | 14.69× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 28,932.5 | 1,967.5 | 14.71× faster |
| unravel index | 1,024 elements | 15,411.1 | 1,045.8 | 14.74× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 12,045.5 | 809.0 | 14.89× faster |
| Output reuse: logical or | 512 × 3, float64 | 2,951.2 | 197.9 | 14.91× faster |
| normalize | 3 elements | 1,761.5 | 116.6 | 15.11× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 11,934.5 | 786.5 | 15.17× faster |
| vector norm: ord=0, axis=0 | 8 elements | 2,585.7 | 168.9 | 15.31× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 12,024.0 | 785.0 | 15.32× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 69,310.9 | 4,520.1 | 15.33× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 69,372.2 | 4,465.0 | 15.54× faster |
| unique: axis=0, return counts | 512 × 2 | 223,902.3 | 14,206.6 | 15.76× faster |
| 3D vector normalization | pre-existing rows | 1,840.9 | 116.6 | 15.79× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 12,356.5 | 780.0 | 15.84× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,853.0 | 366.5 | 15.97× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 309,318.2 | 19,345.4 | 15.99× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,957.0 | 371.0 | 16.06× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 4,756.0 | 295.0 | 16.12× faster |
| 2D vector normalization | pre-existing rows | 1,871.7 | 115.3 | 16.23× faster |
| roll | 3 elements | 5,892.4 | 362.9 | 16.24× faster |
| nanmin | 3 elements, finite/NaN | 2,265.0 | 137.9 | 16.42× faster |
| linspace | 3 elements | 4,125.1 | 250.4 | 16.47× faster |
| random.randint | 3 elements | 4,499.3 | 270.9 | 16.61× faster |
| Output reuse: var | 8 × 3, float64 | 9,848.5 | 589.5 | 16.71× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 3,172.7 | 189.9 | 16.71× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,891.5 | 348.5 | 16.91× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 13,098.0 | 774.5 | 16.91× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 3,829.5 | 226.0 | 16.94× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 3,970.0 | 234.0 | 16.97× faster |
| Output reuse: ptp | 512 × 3, float64 | 36,755.2 | 2,154.5 | 17.06× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,686.0 | 332.0 | 17.13× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 13,243.0 | 773.0 | 17.13× faster |
| unique: axis=0, return index | 512 × 2 | 242,479.8 | 14,062.9 | 17.24× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 12,986.5 | 742.5 | 17.49× faster |
| unique | 1,024 elements | 10,340.1 | 590.8 | 17.50× faster |
| unique: return counts | 8 elements | 9,143.6 | 521.6 | 17.53× faster |
| mean method: out | 512 × 4 × 3, float64 | 62,770.1 | 3,578.4 | 17.54× faster |
| nanmax | 3 elements, finite/NaN | 2,365.4 | 134.7 | 17.56× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 62,266.9 | 3,545.7 | 17.56× faster |
| mean function: out | 512 × 4 × 3, float64 | 62,465.3 | 3,510.9 | 17.79× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 13,067.0 | 727.5 | 17.96× faster |
| Output reuse: std | 8 × 3, float64 | 10,420.6 | 579.9 | 17.97× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 62,442.9 | 3,467.9 | 18.01× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 265,585.5 | 14,695.7 | 18.07× faster |
| Output reuse: nansum | 8 × 3, float64 | 4,784.9 | 263.1 | 18.19× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 4,162.0 | 227.5 | 18.29× faster |
| Arguments: unique equal nan | 8 elements | 8,632.7 | 462.5 | 18.67× faster |
| linspace: array endpoints, axis=1 | 8 samples | 14,737.5 | 784.8 | 18.78× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 11,078.5 | 560.0 | 19.78× faster |
| sum function: out | 512 × 4 × 3, float64 | 58,418.6 | 2,901.7 | 20.13× faster |
| Arguments: var ddof | 8 × 3, float64 | 10,157.4 | 497.5 | 20.42× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 24,297.5 | 1,180.0 | 20.59× faster |
| Arguments: var correction | 8 × 3, float64 | 9,886.9 | 463.0 | 21.35× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 25,064.0 | 1,172.0 | 21.39× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 11,089.0 | 518.0 | 21.41× faster |
| Array protocol: contains | 3 int64 elements | 1,467.9 | 65.9 | 22.27× faster |
| unique: return index, return counts, return inverse | 8 elements | 18,512.6 | 812.4 | 22.79× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 11,660.0 | 509.0 | 22.91× faster |
| Arguments: std ddof | 8 × 3, float64 | 10,744.9 | 461.0 | 23.31× faster |
| Arguments: var dtype | 8 × 3, float64 | 10,105.6 | 418.8 | 24.13× faster |
| Arguments: std correction | 8 × 3, float64 | 10,479.2 | 432.9 | 24.21× faster |
| Arguments: std dtype | 8 × 3, float64 | 10,482.1 | 425.4 | 24.64× faster |
| Arguments: unique options | 8 elements | 18,918.8 | 760.7 | 24.87× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 11,812.5 | 469.5 | 25.16× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 13,262.5 | 525.5 | 25.24× faster |
| unique with inverse indices | 8 elements, int64, reversed | 13,017.5 | 496.5 | 26.22× faster |
| unique | 3 elements | 7,564.0 | 284.6 | 26.58× faster |
| isclose | 3 elements | 13,381.7 | 500.1 | 26.76× faster |
| in-place mod | 1,024 elements | 9,114.5 | 338.0 | 26.97× faster |
| sum method: out | 512 × 4 × 3, float64 | 57,459.5 | 2,015.3 | 28.51× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 14,777.5 | 514.5 | 28.72× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 57,734.1 | 2,001.0 | 28.85× faster |
| unique with inverse indices | 8 elements, float64, reversed | 14,900.0 | 515.5 | 28.90× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 58,654.6 | 1,959.0 | 29.94× faster |
| std | 3 elements | 9,096.6 | 211.4 | 43.03× faster |
| allclose | 3 elements | 15,510.4 | 350.9 | 44.20× faster |
| unique: axis=0, return index | 8 × 2 | 32,437.6 | 684.4 | 47.40× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 42,302.1 | 877.3 | 48.22× faster |
| var | 3 elements | 8,449.5 | 153.5 | 55.05× faster |
| unique: axis=0, return counts | 8 × 2 | 39,076.1 | 704.1 | 55.50× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 51,815.5 | 922.4 | 56.17× faster |
| 3D vector cross product | pre-existing rows | 15,254.3 | 123.1 | 123.92× faster |
| cross | 3 elements | 15,265.0 | 123.0 | 124.11× faster |
| Array protocol: repr | 3 int64 elements | 19,687.1 | 102.1 | 192.82× faster |
| coplanar | 4 points | 20,003.1 | 67.9 | 294.60× faster |
| coplanar | 1,024 points | 1,089,648.5 | 2,326.0 | 468.46× faster |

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
