# nvarray full benchmark (x86_64, linux)

**2026-12-16 15:56 MST** · **4046 benchmark measurements** · **2023 NumPy comparisons**

nvarray faster than NumPy: **2018/2023**
Median nvarray vs NumPy: **3.42× faster** · Average nvarray vs NumPy: **5.55× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| asarray **NumPy wins** | 3 elements | 82.4 | 87.2 | 1.06× slower |
| asarray **NumPy wins** | 1,024 elements | 82.4 | 87.0 | 1.06× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 82.8 | 87.4 | 1.06× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 83.0 | 87.3 | 1.05× slower |
| Array protocol: len **NumPy wins** | 1,024 int64 elements | 47.1 | 47.9 | 1.02× slower |
| Output reuse: power | 512 × 3, float64 | 25,233.0 | 24,937.7 | 1.01× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 62,945.9 | 60,328.8 | 1.04× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 22,764.3 | 21,510.4 | 1.06× faster |
| Array protocol: len | 3 int64 elements | 49.7 | 46.8 | 1.06× faster |
| divmod | 1,024 elements | 10,276.2 | 9,421.8 | 1.09× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 71,058.0 | 64,688.0 | 1.10× faster |
| Array method: tolist | 1,024 elements | 13,771.7 | 12,513.5 | 1.10× faster |
| Array method: tolist | 3 elements | 125.1 | 112.5 | 1.11× faster |
| Array method: tobytes | 1,024 elements | 220.3 | 198.0 | 1.11× faster |
| Arguments: asarray copy | 8 × 3, float64 | 136.4 | 121.8 | 1.12× faster |
| Array method: transpose | 1,024 elements | 233.9 | 208.4 | 1.12× faster |
| Array method: transpose | 3 elements | 233.7 | 207.7 | 1.13× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 138.8 | 122.8 | 1.13× faster |
| Arguments: asarray copy | 512 × 3, float64 | 136.0 | 119.9 | 1.13× faster |
| Arguments: array copy | 8 × 3, float64 | 140.8 | 122.0 | 1.15× faster |
| Arguments: array copy | 512 × 3, float64 | 139.1 | 119.8 | 1.16× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 2,778.3 | 2,382.1 | 1.17× faster |
| Array protocol: reversed | 3 int64 elements | 289.2 | 247.9 | 1.17× faster |
| Array method: reshape | 1,024 elements | 209.4 | 177.9 | 1.18× faster |
| Array method: tolist.rows | 3 × 3 float64 | 176.9 | 148.7 | 1.19× faster |
| Array method: tobytes | 3 elements | 109.7 | 89.2 | 1.23× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 3,088.2 | 2,468.1 | 1.25× faster |
| square | 3 elements | 370.4 | 293.0 | 1.26× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 64,840.6 | 51,113.3 | 1.27× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 58,219.0 | 45,191.6 | 1.29× faster |
| Output reuse: sqrt | 512 × 3, float64 | 1,664.6 | 1,278.3 | 1.30× faster |
| vector norm: ord=3, axis=0 | 512 elements | 12,738.5 | 9,719.9 | 1.31× faster |
| Array method: reshape | 3 elements | 208.0 | 157.1 | 1.32× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 12,756.9 | 9,581.0 | 1.33× faster |
| Arguments: astype copy | 8 × 3, float64 | 156.5 | 116.6 | 1.34× faster |
| Arguments: astype copy | 512 × 3, float64 | 157.6 | 117.1 | 1.35× faster |
| Arguments: bincount weights | 512 elements | 1,011.5 | 745.0 | 1.36× faster |
| subtract | 1,024 elements | 731.5 | 523.5 | 1.40× faster |
| sqrt | 1,024 elements | 1,210.5 | 857.4 | 1.41× faster |
| Array method: ravel | 1,024 elements | 139.5 | 98.8 | 1.41× faster |
| Array method: ravel | 3 elements | 139.7 | 98.9 | 1.41× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,640.5 | 1,133.0 | 1.45× faster |
| float64 | scalar 3 | 132.2 | 90.9 | 1.45× faster |
| Output reuse: floor | 512 × 3, float64 | 829.6 | 567.4 | 1.46× faster |
| float64 | scalar 1,024 | 132.3 | 90.4 | 1.46× faster |
| Output reuse: negative | 512 × 3, float64 | 771.1 | 526.4 | 1.46× faster |
| isfinite | 1,024 elements | 605.0 | 412.7 | 1.47× faster |
| Output reuse: ceil | 512 × 3, float64 | 834.2 | 567.4 | 1.47× faster |
| iterable | 3 elements | 126.5 | 84.9 | 1.49× faster |
| iterable | 1,024 elements | 126.8 | 84.7 | 1.50× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,276.0 | 846.0 | 1.51× faster |
| Output reuse: divide | 512 × 3, float64 | 1,592.1 | 1,053.0 | 1.51× faster |
| Output reuse: sinh | 8 × 3, float64 | 763.7 | 504.4 | 1.51× faster |
| Arguments: stack dtype | 512 × 3, float64 | 3,825.8 | 2,512.8 | 1.52× faster |
| Output reuse: square | 8 × 3, float64 | 452.2 | 295.9 | 1.53× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 837.7 | 547.1 | 1.53× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,445.0 | 942.0 | 1.53× faster |
| ceil | 1,024 elements | 657.9 | 424.9 | 1.55× faster |
| negative | 1,024 elements | 595.4 | 382.9 | 1.55× faster |
| Output reuse: trunc | 8 × 3, float64 | 448.0 | 285.8 | 1.57× faster |
| floor | 1,024 elements | 664.9 | 423.8 | 1.57× faster |
| integer divide | 1,024 elements, int64 | 2,464.7 | 1,569.7 | 1.57× faster |
| Arguments: empty like shape | 8 × 3, float64 | 390.2 | 247.4 | 1.58× faster |
| Output reuse: divmod | 8 × 3, float64 | 1,407.4 | 892.0 | 1.58× faster |
| trunc | 1,024 elements | 647.7 | 405.5 | 1.60× faster |
| integer true divide | 1,024 elements, int64 | 2,520.9 | 1,569.4 | 1.61× faster |
| Output reuse: arccos | 8 × 3, float64 | 614.0 | 381.7 | 1.61× faster |
| zeros | 3 elements | 169.0 | 105.0 | 1.61× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 1,883.0 | 1,169.0 | 1.61× faster |
| empty | 3 elements | 169.2 | 104.9 | 1.61× faster |
| sqrt out | 512 elements | 849.8 | 523.1 | 1.62× faster |
| Output reuse: floor divide | 8 × 3, float64 | 917.4 | 564.6 | 1.62× faster |
| Output reuse: power | 8 × 3, float64 | 1,115.7 | 683.8 | 1.63× faster |
| Output reuse: cos | 8 × 3, float64 | 584.1 | 357.3 | 1.63× faster |
| Array protocol: unpickle | 1,024 int64 elements | 3,405.8 | 2,082.6 | 1.64× faster |
| nvarray | 3 elements | 169.1 | 103.3 | 1.64× faster |
| empty | 1,024 elements | 197.8 | 120.8 | 1.64× faster |
| normalize | 1,024 elements | 2,840.9 | 1,733.8 | 1.64× faster |
| integer operator.true divide | 1,024 elements, int64 | 2,532.2 | 1,544.2 | 1.64× faster |
| log | 1,024 elements | 6,099.0 | 3,685.7 | 1.65× faster |
| divide | 1,024 elements | 1,040.3 | 619.4 | 1.68× faster |
| true divide | 1,024 elements | 1,041.0 | 618.8 | 1.68× faster |
| 2D repeat, axis 0 | 48 × 64, count 2 | 2,381.6 | 1,410.0 | 1.69× faster |
| Output reuse: log | 512 × 3, float64 | 8,876.5 | 5,247.0 | 1.69× faster |
| random.rand | 1,024 elements | 6,179.4 | 3,648.1 | 1.69× faster |
| ndim | 3 elements | 182.2 | 107.3 | 1.70× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 1,569.5 | 923.5 | 1.70× faster |
| array | 3 elements | 319.1 | 187.7 | 1.70× faster |
| ndim | 1,024 elements | 182.7 | 107.2 | 1.70× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 17,233.0 | 10,108.0 | 1.70× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,452.0 | 849.0 | 1.71× faster |
| Output reuse: sin | 8 × 3, float64 | 601.6 | 351.4 | 1.71× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,599.5 | 926.5 | 1.73× faster |
| Array method: astype | 1,024 elements | 806.2 | 464.6 | 1.74× faster |
| zeros | 1,024 elements | 320.7 | 184.7 | 1.74× faster |
| Output reuse: tan | 8 × 3, float64 | 617.3 | 355.5 | 1.74× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,452.0 | 833.5 | 1.74× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 1,004.0 | 574.0 | 1.75× faster |
| Array method: all | 1,024 elements | 1,234.1 | 705.5 | 1.75× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,292.5 | 738.0 | 1.75× faster |
| vector norm: ord=2, axis=0 | 512 elements | 2,370.5 | 1,348.4 | 1.76× faster |
| nvarray | 1,024 elements | 291.6 | 165.7 | 1.76× faster |
| integer negative | 1,024 elements, int64 | 578.6 | 328.7 | 1.76× faster |
| Output reuse: trunc | 512 × 3, float64 | 838.0 | 474.8 | 1.76× faster |
| exp | 1,024 elements | 6,013.0 | 3,403.1 | 1.77× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,662.5 | 937.0 | 1.77× faster |
| Output reuse: abs | 512 × 3, float64 | 835.7 | 468.8 | 1.78× faster |
| Array protocol: unpickle | 3 int64 elements | 2,816.1 | 1,576.9 | 1.79× faster |
| concatenate | 1,024 elements | 1,051.4 | 588.7 | 1.79× faster |
| Output reuse: log | 8 × 3, float64 | 554.5 | 310.4 | 1.79× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 1,665.0 | 930.5 | 1.79× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,384.0 | 772.5 | 1.79× faster |
| Array method: max | 1,024 elements | 724.3 | 404.2 | 1.79× faster |
| size | 1,024 elements | 218.4 | 121.7 | 1.79× faster |
| Array method: min | 1,024 elements | 718.7 | 400.1 | 1.80× faster |
| Arguments: empty like shape | 512 × 3, float64 | 437.7 | 243.5 | 1.80× faster |
| Output reuse: exp | 512 × 3, float64 | 8,746.2 | 4,860.6 | 1.80× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,507.5 | 837.5 | 1.80× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 1,266.6 | 703.5 | 1.80× faster |
| empty like | 3 elements | 282.4 | 156.8 | 1.80× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 16,982.0 | 9,420.0 | 1.80× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,529.5 | 848.0 | 1.80× faster |
| size | 3 elements | 220.7 | 122.0 | 1.81× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,389.5 | 766.5 | 1.81× faster |
| column stack | 1,024 elements | 2,669.0 | 1,470.5 | 1.82× faster |
| Arguments: astype dtype | 512 × 3, float64 | 1,076.5 | 592.6 | 1.82× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 5,167.0 | 2,840.5 | 1.82× faster |
| Output reuse: remainder | 8 × 3, float64 | 902.2 | 494.1 | 1.83× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,429.5 | 780.5 | 1.83× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 960.5 | 524.0 | 1.83× faster |
| fromiter | 3 elements | 532.7 | 289.9 | 1.84× faster |
| in-place floor divide | 1,024 elements | 2,163.5 | 1,177.0 | 1.84× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,414.0 | 768.0 | 1.84× faster |
| fabs | 3 elements | 363.7 | 197.3 | 1.84× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 5,168.5 | 2,797.5 | 1.85× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 1,409.7 | 762.7 | 1.85× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 2,204.0 | 1,192.0 | 1.85× faster |
| not equal | 1,024 elements | 639.5 | 344.2 | 1.86× faster |
| isinf | 1,024 elements | 600.7 | 322.5 | 1.86× faster |
| arcsinh | 3 elements | 407.9 | 218.3 | 1.87× faster |
| Arguments: fromiter count | 8 Python integers | 687.8 | 367.3 | 1.87× faster |
| frombuffer.writable | 3 elements | 237.2 | 126.1 | 1.88× faster |
| Output reuse: exp | 8 × 3, float64 | 567.2 | 301.5 | 1.88× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 17,442.5 | 9,252.5 | 1.89× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,475.0 | 781.0 | 1.89× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,472.5 | 778.5 | 1.89× faster |
| fmin | 1,024 elements | 726.1 | 382.1 | 1.90× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 947.0 | 498.0 | 1.90× faster |
| Array protocol: pickle | 1,024 int64 elements | 4,625.2 | 2,431.7 | 1.90× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,414.5 | 742.0 | 1.91× faster |
| signbit | 1,024 elements | 550.7 | 288.3 | 1.91× faster |
| interp.periodic | 1,024 elements | 37,884.9 | 19,781.2 | 1.92× faster |
| frombuffer.writable | 1,024 elements | 240.7 | 125.1 | 1.92× faster |
| Arguments: round decimals | 8 × 3, float64 | 2,405.9 | 1,250.1 | 1.92× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 1,051.0 | 544.5 | 1.93× faster |
| integer operator.negative | 1,024 elements, int64 | 615.4 | 318.8 | 1.93× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,392.0 | 721.0 | 1.93× faster |
| Output reuse: clip | 512 × 3, float64 | 2,801.0 | 1,448.4 | 1.93× faster |
| integer operator.subtract | 1,024 elements, int64 | 857.8 | 441.5 | 1.94× faster |
| fmax | 1,024 elements | 732.4 | 376.1 | 1.95× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 1,048.5 | 537.5 | 1.95× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,523.0 | 780.0 | 1.95× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 26,338.6 | 13,483.2 | 1.95× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 3,967.5 | 2,030.0 | 1.95× faster |
| integer subtract | 1,024 elements, int64 | 756.3 | 386.9 | 1.95× faster |
| log1p | 3 elements | 381.6 | 195.0 | 1.96× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 3,915.0 | 2,000.5 | 1.96× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 1,081.5 | 552.0 | 1.96× faster |
| add | 3 elements | 441.5 | 225.2 | 1.96× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 2,334.9 | 1,189.9 | 1.96× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 3,936.0 | 2,005.5 | 1.96× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 26,443.1 | 13,449.8 | 1.97× faster |
| squeeze | 1 × 16 × 64 | 286.7 | 145.4 | 1.97× faster |
| less equal | 1,024 elements | 623.9 | 316.1 | 1.97× faster |
| Output reuse: right shift | 512 × 3, int64 | 1,358.5 | 686.5 | 1.98× faster |
| expm1 | 3 elements | 377.7 | 190.7 | 1.98× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 27,094.6 | 13,664.7 | 1.98× faster |
| integer add | 1,024 elements, int64 | 738.3 | 372.1 | 1.98× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 4,056.0 | 2,043.5 | 1.98× faster |
| Arguments: tobytes order | 512 × 3, float64 | 983.9 | 495.7 | 1.98× faster |
| greater equal | 1,024 elements | 627.5 | 316.1 | 1.99× faster |
| where | 1,024 elements | 1,706.2 | 856.6 | 1.99× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 511.8 | 256.8 | 1.99× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 9,496.5 | 4,755.5 | 2.00× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 9,691.5 | 4,844.0 | 2.00× faster |
| sinh | 3 elements | 425.1 | 212.4 | 2.00× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,551.5 | 774.5 | 2.00× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,224.5 | 610.5 | 2.01× faster |
| log | 3 elements | 374.2 | 186.3 | 2.01× faster |
| Output reuse: signbit | 512 × 3, float64 | 684.3 | 340.4 | 2.01× faster |
| less | 1,024 elements | 636.2 | 316.0 | 2.01× faster |
| fmin.different | 1,024 elements | 652.8 | 324.1 | 2.01× faster |
| log10 | 3 elements | 396.3 | 196.7 | 2.01× faster |
| rint | 1,024 elements | 632.1 | 313.6 | 2.02× faster |
| where(condition): 1d | 512 elements | 1,472.3 | 729.7 | 2.02× faster |
| arcsin | 3 elements | 377.2 | 186.2 | 2.03× faster |
| cumprod | 1,024 elements | 5,275.1 | 2,600.9 | 2.03× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,269.5 | 2,104.5 | 2.03× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 447.5 | 220.5 | 2.03× faster |
| Output reuse: add | 512 × 3, float64 | 1,167.0 | 574.3 | 2.03× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,221.0 | 2,076.5 | 2.03× faster |
| equal | 1,024 elements | 640.7 | 314.9 | 2.03× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 3,336.0 | 1,638.5 | 2.04× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,524.0 | 748.5 | 2.04× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 534.4 | 261.7 | 2.04× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,269.5 | 2,089.5 | 2.04× faster |
| Array method: copy | 3 elements | 242.8 | 118.8 | 2.04× faster |
| log2 | 3 elements | 382.9 | 187.2 | 2.05× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 3,575.5 | 1,747.5 | 2.05× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 439.0 | 214.4 | 2.05× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,195.0 | 583.0 | 2.05× faster |
| arctan | 3 elements | 379.1 | 184.9 | 2.05× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,232.5 | 2,064.0 | 2.05× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 653.0 | 317.0 | 2.06× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,369.5 | 664.5 | 2.06× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,604.5 | 778.5 | 2.06× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 2,398.0 | 1,163.0 | 2.06× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,624.5 | 787.0 | 2.06× faster |
| Array method: flatten | 3 elements | 249.2 | 120.6 | 2.07× faster |
| Output reuse: concatenate | 512 × 3, float64 | 5,577.3 | 2,695.3 | 2.07× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 2,371.0 | 1,145.0 | 2.07× faster |
| Output reuse: arcsin | 8 × 3, float64 | 587.5 | 283.7 | 2.07× faster |
| multiply | 3 elements | 438.4 | 211.6 | 2.07× faster |
| exp | 3 elements | 380.2 | 183.5 | 2.07× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,306.0 | 630.0 | 2.07× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 1,075.0 | 518.5 | 2.07× faster |
| greater | 1,024 elements | 656.0 | 316.4 | 2.07× faster |
| Output reuse: arctan | 8 × 3, float64 | 576.7 | 278.0 | 2.07× faster |
| Output reuse: nanmax across rows | 512 × 64, float64 | 62,570.9 | 30,148.0 | 2.08× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 1,181.5 | 569.0 | 2.08× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,197.0 | 2,018.5 | 2.08× faster |
| operator.divmod | 3 elements | 990.3 | 476.2 | 2.08× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,351.0 | 649.0 | 2.08× faster |
| Output reuse: log2 | 8 × 3, float64 | 594.2 | 285.1 | 2.08× faster |
| random.uniform | 1,024 elements | 7,807.7 | 3,742.3 | 2.09× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 840.7 | 402.9 | 2.09× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 989.5 | 472.5 | 2.09× faster |
| Output reuse: nanmin across rows | 512 × 64, float64 | 62,957.3 | 30,027.6 | 2.10× faster |
| Output reuse: rint | 512 × 3, float64 | 821.6 | 391.3 | 2.10× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,204.5 | 572.5 | 2.10× faster |
| Output reuse: concatenate | 8 × 3, float64 | 805.6 | 382.8 | 2.10× faster |
| Output reuse: log1p | 8 × 3, float64 | 629.7 | 299.2 | 2.10× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 1,015.5 | 482.5 | 2.10× faster |
| Output reuse: isinf | 512 × 3, float64 | 760.4 | 361.2 | 2.11× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,191.0 | 564.5 | 2.11× faster |
| Output reuse: multiply | 512 × 3, float64 | 1,179.6 | 558.3 | 2.11× faster |
| 2D tile | 48 × 64, reps (2, 3) | 8,985.0 | 4,244.9 | 2.12× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,373.0 | 648.0 | 2.12× faster |
| frombuffer | 3 elements | 249.0 | 117.5 | 2.12× faster |
| frombuffer | 1,024 elements | 250.0 | 117.8 | 2.12× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,213.5 | 571.5 | 2.12× faster |
| Output reuse: subtract | 512 × 3, float64 | 1,177.9 | 554.2 | 2.13× faster |
| Array method: astype | 3 elements | 309.3 | 145.4 | 2.13× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 1,037.0 | 485.5 | 2.14× faster |
| integer maximum | 1,024 elements, int64 | 779.4 | 364.7 | 2.14× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,381.5 | 646.0 | 2.14× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,395.5 | 1,587.5 | 2.14× faster |
| Arguments: transpose axes | 512 × 3, float64 | 468.1 | 218.8 | 2.14× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,227.0 | 573.5 | 2.14× faster |
| Output reuse: isfinite | 512 × 3, float64 | 768.5 | 359.1 | 2.14× faster |
| where(condition): 1d | 8 elements | 372.3 | 173.9 | 2.14× faster |
| Arguments: bincount weights | 8 elements | 504.4 | 234.8 | 2.15× faster |
| power | 1,024 elements | 16,808.2 | 7,820.8 | 2.15× faster |
| pow | 1,024 elements | 16,822.4 | 7,824.0 | 2.15× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,446.5 | 2,060.5 | 2.16× faster |
| abs | 1,024 elements | 642.3 | 297.6 | 2.16× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 1,090.4 | 504.8 | 2.16× faster |
| Arguments: interp period | 512 elements | 17,135.4 | 7,931.8 | 2.16× faster |
| floor divide | 1,024 elements | 9,046.7 | 4,187.0 | 2.16× faster |
| Output reuse: expm1 | 8 × 3, float64 | 607.9 | 281.3 | 2.16× faster |
| Output reuse: arccos | 512 × 3, float64 | 9,620.7 | 4,434.3 | 2.17× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,204.0 | 553.5 | 2.18× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,408.5 | 1,564.0 | 2.18× faster |
| Arguments: transpose axes | 8 × 3, float64 | 470.2 | 215.6 | 2.18× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 866.0 | 397.0 | 2.18× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,384.5 | 1,551.0 | 2.18× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,309.5 | 599.5 | 2.18× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,227.0 | 561.5 | 2.19× faster |
| Output reuse: degrees | 8 × 3, float64 | 466.7 | 213.3 | 2.19× faster |
| integer operator.add | 1,024 elements, int64 | 842.6 | 385.0 | 2.19× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,248.5 | 570.0 | 2.19× faster |
| arcsinh | 1,024 elements | 17,034.8 | 7,770.2 | 2.19× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,872.5 | 853.5 | 2.19× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 3,380.0 | 1,538.5 | 2.20× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,771.0 | 1,715.5 | 2.20× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,369.0 | 1,531.0 | 2.20× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 423.0 | 192.0 | 2.20× faster |
| subtract | 3 elements | 447.7 | 203.0 | 2.21× faster |
| squared distance | 1,024 elements | 1,575.7 | 712.9 | 2.21× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 50,132.0 | 22,656.0 | 2.21× faster |
| empty like | 1,024 elements | 350.1 | 158.2 | 2.21× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,287.0 | 581.5 | 2.21× faster |
| integer less | 1,024 elements, int64 | 734.9 | 332.0 | 2.21× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 2,180.5 | 983.5 | 2.22× faster |
| searchsorted | 1,024 elements | 13,646.3 | 6,155.0 | 2.22× faster |
| rint | 3 elements | 361.2 | 162.8 | 2.22× faster |
| copy | 3 elements | 428.2 | 192.8 | 2.22× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,977.9 | 889.6 | 2.22× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 50,556.0 | 22,732.5 | 2.22× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,263.5 | 567.5 | 2.23× faster |
| argmax | 1,024 elements | 1,141.8 | 511.3 | 2.23× faster |
| integer divmod | 3 elements, int64 | 1,002.7 | 448.8 | 2.23× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 1,555.5 | 695.9 | 2.24× faster |
| integer greater equal | 1,024 elements, int64 | 741.7 | 331.7 | 2.24× faster |
| sin out | 8 elements | 488.4 | 218.4 | 2.24× faster |
| absolute | 1,024 elements | 668.0 | 297.7 | 2.24× faster |
| deg2rad | 3 elements | 366.2 | 163.2 | 2.24× faster |
| integer less equal | 1,024 elements, int64 | 747.0 | 332.1 | 2.25× faster |
| integer greater | 1,024 elements, int64 | 742.9 | 330.2 | 2.25× faster |
| Output reuse: radians | 8 × 3, float64 | 458.9 | 203.9 | 2.25× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,281.0 | 567.0 | 2.26× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,289.0 | 570.5 | 2.26× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,281.5 | 566.5 | 2.26× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 865.0 | 382.0 | 2.26× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,312.5 | 579.5 | 2.26× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 410.0 | 181.0 | 2.27× faster |
| Output reuse: log10 | 8 × 3, float64 | 652.9 | 288.1 | 2.27× faster |
| square | 1,024 elements | 661.4 | 291.8 | 2.27× faster |
| Output reuse: nanmax along axis 0 | 512 × 64, float64, finite/NaN | 31,532.5 | 13,909.2 | 2.27× faster |
| Output reuse: square | 512 × 3, float64 | 840.3 | 369.6 | 2.27× faster |
| Output reuse: nanmin along axis 0 | 512 × 64, float64, finite/NaN | 31,672.6 | 13,921.7 | 2.28× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 421.0 | 185.0 | 2.28× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 3,695.5 | 1,622.5 | 2.28× faster |
| signbit | 3 elements | 363.9 | 159.7 | 2.28× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,594.5 | 1,574.5 | 2.28× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,312.0 | 574.5 | 2.28× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 3,503.0 | 1,533.5 | 2.28× faster |
| integer minimum | 1,024 elements, int64 | 779.7 | 340.9 | 2.29× faster |
| reshape | 1,024 elements | 625.7 | 273.5 | 2.29× faster |
| radians | 3 elements | 373.5 | 163.2 | 2.29× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,008.5 | 1,751.0 | 2.29× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,474.5 | 644.0 | 2.29× faster |
| Array protocol: pickle | 3 int64 elements | 4,171.2 | 1,821.7 | 2.29× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,418.5 | 619.0 | 2.29× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,304.0 | 569.0 | 2.29× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 420.5 | 183.0 | 2.30× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,242.0 | 539.5 | 2.30× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,663.0 | 721.5 | 2.30× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 3,253.2 | 1,409.3 | 2.31× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 807.0 | 349.0 | 2.31× faster |
| copysign | 3 elements | 399.9 | 172.8 | 2.31× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,129.5 | 487.5 | 2.32× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,467.5 | 632.5 | 2.32× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,271.5 | 548.0 | 2.32× faster |
| integer operator.greater equal | 1,024 elements, int64 | 767.3 | 329.9 | 2.33× faster |
| integer operator.less equal | 1,024 elements, int64 | 768.4 | 330.2 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 817.0 | 351.0 | 2.33× faster |
| concatenate | 3 elements | 612.6 | 263.0 | 2.33× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 26,592.2 | 11,398.7 | 2.33× faster |
| integer operator.less | 1,024 elements, int64 | 772.0 | 330.8 | 2.33× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 4,618.5 | 1,977.5 | 2.34× faster |
| rad2deg | 3 elements | 366.0 | 156.4 | 2.34× faster |
| integer operator.greater | 1,024 elements, int64 | 769.6 | 328.4 | 2.34× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,784.5 | 2,468.0 | 2.34× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,379.0 | 588.0 | 2.35× faster |
| atleast 1d | 1,024 elements | 243.4 | 103.7 | 2.35× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 3,582.0 | 1,525.5 | 2.35× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,363.0 | 1,430.5 | 2.35× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 587.7 | 249.9 | 2.35× faster |
| isscalar | 3 elements | 686.8 | 291.3 | 2.36× faster |
| Array method: copy | 1,024 elements | 420.5 | 178.3 | 2.36× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,330.0 | 563.5 | 2.36× faster |
| isnan | 1,024 elements | 562.4 | 237.7 | 2.37× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 19,446.0 | 8,217.5 | 2.37× faster |
| vstack | 1,024 elements | 2,389.2 | 1,009.2 | 2.37× faster |
| logical xor | 3 elements | 454.8 | 191.9 | 2.37× faster |
| isscalar | 1,024 elements | 689.7 | 291.0 | 2.37× faster |
| atleast 1d | 3 elements | 244.5 | 103.1 | 2.37× faster |
| nonzero | 3 elements | 503.4 | 212.2 | 2.37× faster |
| 2D repeat, axis 0 | 8 × 12, count 2 | 968.4 | 408.2 | 2.37× faster |
| arctan2 | 3 elements | 478.0 | 201.2 | 2.38× faster |
| Output reuse: greater equal | 512 × 3, float64 | 957.0 | 402.6 | 2.38× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,288.5 | 542.0 | 2.38× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 1,564.9 | 657.8 | 2.38× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 19,392.0 | 8,150.5 | 2.38× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 434.5 | 182.0 | 2.39× faster |
| degrees | 3 elements | 373.4 | 156.3 | 2.39× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,279.5 | 535.5 | 2.39× faster |
| logical or | 3 elements | 454.0 | 190.0 | 2.39× faster |
| Arguments: take clip | 512 × 3, float64 | 2,574.6 | 1,077.0 | 2.39× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 813.5 | 340.0 | 2.39× faster |
| transpose | 16 × 64 | 360.2 | 150.5 | 2.39× faster |
| 3D vector subtraction | pre-existing rows | 468.7 | 195.7 | 2.39× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 827.5 | 345.5 | 2.40× faster |
| Output reuse: greater | 512 × 3, float64 | 957.8 | 399.5 | 2.40× faster |
| Arguments: astype dtype | 8 × 3, float64 | 376.4 | 156.9 | 2.40× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,696.0 | 1,540.0 | 2.40× faster |
| right shift | 3 elements | 438.1 | 182.5 | 2.40× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,451.0 | 1,437.5 | 2.40× faster |
| isinf | 3 elements | 380.8 | 158.5 | 2.40× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,336.0 | 556.0 | 2.40× faster |
| transpose | 1 × 3 | 359.8 | 149.7 | 2.40× faster |
| Array method: flatten | 1,024 elements | 424.3 | 176.5 | 2.40× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 1,163.3 | 483.4 | 2.41× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 438.0 | 182.0 | 2.41× faster |
| isnan | 3 elements | 382.0 | 158.6 | 2.41× faster |
| 2D vector component-wise multiplication | pre-existing rows | 486.0 | 201.7 | 2.41× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,305.5 | 541.5 | 2.41× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 19,469.0 | 8,065.5 | 2.41× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 25,340.0 | 10,489.5 | 2.42× faster |
| atleast 2d | 3 elements | 463.6 | 191.6 | 2.42× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,269.5 | 524.5 | 2.42× faster |
| atleast 2d | 1,024 elements | 465.4 | 192.2 | 2.42× faster |
| trunc | 3 elements | 375.1 | 154.9 | 2.42× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 827.0 | 341.5 | 2.42× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,027.5 | 1,663.0 | 2.42× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 3,045.5 | 1,257.5 | 2.42× faster |
| isfinite | 3 elements | 386.0 | 159.2 | 2.42× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,301.0 | 536.0 | 2.43× faster |
| where(condition): 2d | 8 × 2 | 641.1 | 264.0 | 2.43× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 4,935.0 | 2,031.5 | 2.43× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,292.5 | 532.0 | 2.43× faster |
| bincount | 3 elements | 364.5 | 150.0 | 2.43× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,938.0 | 2,031.5 | 2.43× faster |
| integer add | 3 elements, int64 | 448.9 | 184.6 | 2.43× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 17,960.5 | 7,385.5 | 2.43× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,960.5 | 2,038.0 | 2.43× faster |
| integer equal | 1,024 elements, int64 | 663.8 | 272.4 | 2.44× faster |
| Output reuse: divide | 8 × 3, float64 | 739.2 | 303.3 | 2.44× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,389.0 | 569.5 | 2.44× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 943.9 | 386.4 | 2.44× faster |
| 2D vector subtraction | pre-existing rows | 477.5 | 195.4 | 2.44× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 902.0 | 369.0 | 2.44× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 1,162.5 | 475.5 | 2.44× faster |
| Arguments: tobytes order | 8 × 3, float64 | 375.3 | 153.5 | 2.44× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,421.0 | 581.0 | 2.45× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,948.0 | 2,023.0 | 2.45× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,343.5 | 548.5 | 2.45× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,405.0 | 573.5 | 2.45× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,063.8 | 433.9 | 2.45× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 19,243.0 | 7,833.0 | 2.46× faster |
| shape | 1,024 elements | 205.4 | 83.5 | 2.46× faster |
| integer floor divide | 3 elements, int64 | 456.0 | 185.2 | 2.46× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 26,698.0 | 10,840.0 | 2.46× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 19,260.5 | 7,815.5 | 2.46× faster |
| shape | 3 elements | 205.1 | 83.2 | 2.47× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,157.5 | 2,089.0 | 2.47× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,419.5 | 1,384.0 | 2.47× faster |
| copysign | 1,024 elements | 1,258.8 | 508.3 | 2.48× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,289.5 | 520.5 | 2.48× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,972.0 | 795.5 | 2.48× faster |
| Output reuse: invert | 512 × 3, int64 | 801.2 | 323.0 | 2.48× faster |
| Output reuse: add | 8 × 3, float64 | 751.1 | 302.7 | 2.48× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,015.0 | 1,617.5 | 2.48× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 18,804.5 | 7,563.0 | 2.49× faster |
| copy | 1,024 elements | 659.3 | 265.1 | 2.49× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 5,073.5 | 2,039.5 | 2.49× faster |
| arctan | 1,024 elements | 6,237.1 | 2,507.0 | 2.49× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 947.0 | 380.5 | 2.49× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 424.6 | 170.4 | 2.49× faster |
| integer mod | 3 elements, int64 | 463.1 | 185.8 | 2.49× faster |
| log1p | 1,024 elements | 8,365.1 | 3,355.7 | 2.49× faster |
| integer remainder | 3 elements, int64 | 463.1 | 185.7 | 2.49× faster |
| ceil | 3 elements | 381.5 | 152.7 | 2.50× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,267.0 | 507.0 | 2.50× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,366.0 | 1,346.5 | 2.50× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,871.0 | 1,548.5 | 2.50× faster |
| diagonal | 1 × 3 | 607.7 | 243.0 | 2.50× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,259.5 | 1,700.0 | 2.51× faster |
| fmin | 3 elements | 435.7 | 173.7 | 2.51× faster |
| nanmax | 1,024 elements, finite/NaN | 2,775.6 | 1,106.3 | 2.51× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,106.5 | 1,237.0 | 2.51× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,408.0 | 560.5 | 2.51× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 5,015.0 | 1,994.5 | 2.51× faster |
| integer not equal | 1,024 elements, int64 | 692.4 | 274.9 | 2.52× faster |
| Arguments: stack dtype | 8 × 3, float64 | 2,209.1 | 876.9 | 2.52× faster |
| diagonal | 32 × 32 | 612.9 | 243.1 | 2.52× faster |
| integer absolute | 1,024 elements, int64 | 681.5 | 270.2 | 2.52× faster |
| result type | 3 elements | 183.6 | 72.7 | 2.53× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 2,477.9 | 980.4 | 2.53× faster |
| integer abs | 1,024 elements, int64 | 680.7 | 269.0 | 2.53× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 640.5 | 253.0 | 2.53× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,408.0 | 556.0 | 2.53× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 5,151.0 | 2,034.0 | 2.53× faster |
| unravel index | 3 elements | 792.5 | 312.9 | 2.53× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,346.5 | 531.5 | 2.53× faster |
| arcsin | 1,024 elements | 6,211.8 | 2,451.3 | 2.53× faster |
| integer multiply | 3 elements, int64 | 449.8 | 177.4 | 2.54× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 25,068.5 | 9,882.0 | 2.54× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 2,011.5 | 792.5 | 2.54× faster |
| diff | 1,024 elements | 2,204.3 | 868.1 | 2.54× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 19,896.5 | 7,831.0 | 2.54× faster |
| result type | 1,024 elements | 183.5 | 72.2 | 2.54× faster |
| nanmin | 1,024 elements, finite/NaN | 2,716.3 | 1,067.4 | 2.54× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,985.0 | 779.5 | 2.55× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1,279.5 | 502.0 | 2.55× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 878.0 | 344.0 | 2.55× faster |
| Output reuse: subtract | 8 × 3, float64 | 740.4 | 289.8 | 2.55× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 26,548.5 | 10,388.5 | 2.56× faster |
| interp.unordered | 3 elements | 794.3 | 310.7 | 2.56× faster |
| floor | 3 elements | 388.1 | 151.6 | 2.56× faster |
| Output reuse: arctan | 512 × 3, float64 | 8,991.8 | 3,511.4 | 2.56× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 26,749.0 | 10,433.0 | 2.56× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 839.4 | 327.2 | 2.57× faster |
| unique: return counts | 512 elements | 12,621.4 | 4,916.4 | 2.57× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,312.0 | 511.0 | 2.57× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,410.5 | 2,106.0 | 2.57× faster |
| divmod | 3 elements | 986.9 | 384.1 | 2.57× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,079.0 | 1,585.5 | 2.57× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 3,038.5 | 1,181.0 | 2.57× faster |
| integer subtract | 3 elements, int64 | 435.9 | 169.4 | 2.57× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 5,140.5 | 1,997.5 | 2.57× faster |
| integer multiply | 1,024 elements, int64 | 842.9 | 327.4 | 2.57× faster |
| array equiv | 1,024 elements | 1,878.3 | 729.5 | 2.57× faster |
| reshape | 3 elements | 648.1 | 251.7 | 2.57× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 1,330.0 | 516.5 | 2.58× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 28,528.0 | 11,070.0 | 2.58× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,339.5 | 2,071.5 | 2.58× faster |
| tan | 3 elements | 384.6 | 149.2 | 2.58× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 4,194.5 | 1,627.0 | 2.58× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,401.5 | 1,318.0 | 2.58× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 19,984.5 | 7,743.0 | 2.58× faster |
| Output reuse: vecdot | 8 × 3, float64 | 949.0 | 367.5 | 2.58× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 1,554.1 | 601.8 | 2.58× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,172.0 | 1,227.5 | 2.58× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 1,338.5 | 516.5 | 2.59× faster |
| squeeze | 1 × 3 | 277.4 | 107.0 | 2.59× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 2,357.4 | 909.3 | 2.59× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 18,798.5 | 7,250.0 | 2.59× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,441.5 | 2,098.5 | 2.59× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,885.5 | 727.0 | 2.59× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,490.5 | 2,115.5 | 2.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 896.0 | 345.0 | 2.60× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 18,125.0 | 6,977.0 | 2.60× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,285.5 | 494.5 | 2.60× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 25,399.0 | 9,764.5 | 2.60× faster |
| cos | 3 elements | 387.5 | 148.9 | 2.60× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 13,081.0 | 5,025.5 | 2.60× faster |
| bitwise or | 1,024 elements | 758.8 | 291.5 | 2.60× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,940.4 | 745.4 | 2.60× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 779.4 | 299.4 | 2.60× faster |
| Output reuse: multiply | 8 × 3, float64 | 758.2 | 291.2 | 2.60× faster |
| Output reuse: isnan | 512 × 3, float64 | 706.3 | 271.2 | 2.60× faster |
| log2 | 1,024 elements | 7,388.9 | 2,835.3 | 2.61× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,310.5 | 502.5 | 2.61× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,448.0 | 1,320.5 | 2.61× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,306.0 | 500.0 | 2.61× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 658.0 | 251.5 | 2.62× faster |
| integer power | 3 elements, int64 | 436.5 | 166.6 | 2.62× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,155.5 | 441.0 | 2.62× faster |
| logical and | 1,024 elements | 1,679.2 | 640.3 | 2.62× faster |
| fmax | 3 elements | 443.2 | 168.9 | 2.62× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 5,619.5 | 2,140.5 | 2.63× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 4,075.5 | 1,552.0 | 2.63× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 13,135.0 | 4,996.0 | 2.63× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 19,091.5 | 7,260.5 | 2.63× faster |
| dot | 1,024 elements | 643.6 | 244.6 | 2.63× faster |
| integer operator.equal | 1,024 elements, int64 | 714.1 | 271.2 | 2.63× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 402.8 | 152.9 | 2.63× faster |
| 2D tile | 2 × 3, reps (2, 2) | 2,704.6 | 1,026.4 | 2.64× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 26,881.5 | 10,192.0 | 2.64× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,073.5 | 407.0 | 2.64× faster |
| flip | 1,024 elements | 410.4 | 155.5 | 2.64× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,079.5 | 408.5 | 2.64× faster |
| left shift | 3 elements | 442.0 | 167.2 | 2.64× faster |
| Output reuse: less | 512 × 3, float64 | 948.0 | 358.3 | 2.65× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 21,192.5 | 8,008.0 | 2.65× faster |
| Output reuse: not equal | 512 × 3, float64 | 955.0 | 360.7 | 2.65× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 5,648.0 | 2,132.5 | 2.65× faster |
| Output reuse: logical not | 8 × 3, float64 | 462.1 | 174.3 | 2.65× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 25,012.5 | 9,434.0 | 2.65× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 17,049.5 | 6,429.0 | 2.65× faster |
| multiply | 1,024 elements | 933.1 | 351.6 | 2.65× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,341.5 | 505.0 | 2.66× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 18,930.0 | 7,124.0 | 2.66× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,376.5 | 518.0 | 2.66× faster |
| maximum | 1,024 elements | 748.9 | 281.8 | 2.66× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,292.5 | 1,238.5 | 2.66× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,336.0 | 1,254.0 | 2.66× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 17,124.0 | 6,427.0 | 2.66× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,575.0 | 2,090.0 | 2.67× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,560.0 | 2,083.5 | 2.67× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,103.5 | 413.5 | 2.67× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 19,534.0 | 7,316.5 | 2.67× faster |
| in-place right shift | 1,024 elements | 1,378.0 | 516.0 | 2.67× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 18,740.0 | 7,015.0 | 2.67× faster |
| sin | 3 elements | 390.3 | 146.1 | 2.67× faster |
| integer pow | 3 elements, int64 | 445.4 | 166.6 | 2.67× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,073.5 | 401.5 | 2.67× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 25,899.0 | 9,685.5 | 2.67× faster |
| Output reuse: less equal | 512 × 3, float64 | 954.9 | 357.1 | 2.67× faster |
| flip | 3 elements | 415.3 | 155.3 | 2.67× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,063.5 | 397.5 | 2.68× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,366.0 | 510.5 | 2.68× faster |
| diag | 3 elements | 973.5 | 363.7 | 2.68× faster |
| count nonzero | 3 elements | 275.1 | 102.7 | 2.68× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 2,012.0 | 751.0 | 2.68× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 19,345.0 | 7,220.0 | 2.68× faster |
| integer operator.absolute | 1,024 elements, int64 | 679.0 | 253.4 | 2.68× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,377.5 | 514.0 | 2.68× faster |
| integer negative | 3 elements, int64 | 368.5 | 137.4 | 2.68× faster |
| round.decimals | 3 elements | 2,343.2 | 873.1 | 2.68× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 16,845.5 | 6,276.0 | 2.68× faster |
| interp | 3 elements | 819.1 | 304.9 | 2.69× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,330.5 | 495.0 | 2.69× faster |
| Output reuse: equal | 512 × 3, float64 | 961.2 | 357.6 | 2.69× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,362.5 | 506.5 | 2.69× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,536.0 | 2,057.5 | 2.69× faster |
| integer operator.not equal | 1,024 elements, int64 | 730.6 | 271.4 | 2.69× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,320.0 | 1,233.0 | 2.69× faster |
| hypot | 3 elements | 458.9 | 170.2 | 2.70× faster |
| frombuffer.offset | 3 elements | 498.3 | 184.7 | 2.70× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,355.0 | 502.0 | 2.70× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,107.5 | 410.0 | 2.70× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 3,974.0 | 1,471.0 | 2.70× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 4,030.5 | 1,491.0 | 2.70× faster |
| Output reuse: log1p | 512 × 3, float64 | 12,922.4 | 4,776.1 | 2.71× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,564.5 | 2,056.0 | 2.71× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 716.0 | 264.5 | 2.71× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,090.0 | 402.5 | 2.71× faster |
| Output reuse: log2 | 512 × 3, float64 | 10,876.8 | 4,010.2 | 2.71× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 910.5 | 335.5 | 2.71× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,564.0 | 2,049.0 | 2.72× faster |
| column stack | 3 elements | 1,565.6 | 576.5 | 2.72× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 17,887.0 | 6,584.0 | 2.72× faster |
| arccos | 1,024 elements | 6,404.6 | 2,356.1 | 2.72× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 19,103.0 | 7,026.5 | 2.72× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,362.0 | 500.0 | 2.72× faster |
| Output reuse: arcsin | 512 × 3, float64 | 9,333.2 | 3,424.4 | 2.73× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,182.5 | 433.5 | 2.73× faster |
| random.randint | 1,024 elements | 11,556.9 | 4,233.9 | 2.73× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 19,482.0 | 7,136.5 | 2.73× faster |
| 3D vector component-wise multiplication | pre-existing rows | 553.5 | 202.7 | 2.73× faster |
| sqrt out | 8 elements | 442.3 | 161.9 | 2.73× faster |
| Arguments: stack axis | 8 × 3, float64 | 2,268.9 | 830.3 | 2.73× faster |
| arccos | 3 elements | 387.2 | 141.6 | 2.73× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,110.5 | 405.0 | 2.74× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,361.5 | 2,319.5 | 2.74× faster |
| bitwise xor | 3 elements | 442.4 | 161.2 | 2.74× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 17,289.5 | 6,296.0 | 2.75× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 18,646.5 | 6,788.5 | 2.75× faster |
| around.decimals | 3 elements | 2,327.3 | 847.0 | 2.75× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,317.5 | 2,297.0 | 2.75× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,335.5 | 1,212.5 | 2.75× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 711.5 | 258.5 | 2.75× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,142.0 | 414.5 | 2.76× faster |
| frombuffer.offset | 1,024 elements | 506.6 | 183.8 | 2.76× faster |
| logical xor | 1,024 elements | 1,679.6 | 609.0 | 2.76× faster |
| integer operator.remainder | 3 elements, int64 | 488.9 | 177.2 | 2.76× faster |
| bitwise and | 3 elements | 447.9 | 162.2 | 2.76× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 701.5 | 254.0 | 2.76× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,351.5 | 1,212.0 | 2.77× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 4,731.0 | 1,710.0 | 2.77× faster |
| arange | 3 elements | 354.0 | 127.9 | 2.77× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 5,562.5 | 2,008.0 | 2.77× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,365.5 | 492.5 | 2.77× faster |
| array equal | 1,024 elements | 1,672.9 | 603.3 | 2.77× faster |
| bitwise or | 3 elements | 445.8 | 160.6 | 2.78× faster |
| Output reuse: cumsum | 512 × 32, float64, reversed, flattened | 45,633.7 | 16,414.9 | 2.78× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,231.5 | 442.5 | 2.78× faster |
| bitwise xor | 1,024 elements | 776.3 | 278.9 | 2.78× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,362.5 | 489.0 | 2.79× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,543.0 | 1,271.5 | 2.79× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,471.5 | 2,322.0 | 2.79× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,237.5 | 444.0 | 2.79× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,252.0 | 449.0 | 2.79× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 25,080.0 | 8,992.0 | 2.79× faster |
| integer abs | 3 elements, int64 | 373.8 | 134.0 | 2.79× faster |
| sign | 3 elements | 382.2 | 137.0 | 2.79× faster |
| Arguments: reshape copy | 8 × 3, float64 | 1,076.2 | 385.7 | 2.79× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 3,926.0 | 1,406.5 | 2.79× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 1,096.5 | 392.0 | 2.80× faster |
| vstack | 3 elements | 1,733.3 | 619.3 | 2.80× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 4,711.0 | 1,683.0 | 2.80× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,320.0 | 471.0 | 2.80× faster |
| sort | 3 elements, non-monotonic | 791.9 | 282.5 | 2.80× faster |
| bitwise and | 1,024 elements | 786.1 | 280.1 | 2.81× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 18,212.0 | 6,484.0 | 2.81× faster |
| integer operator.multiply | 3 elements, int64 | 473.9 | 168.6 | 2.81× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 4,557.0 | 1,621.0 | 2.81× faster |
| ptp | 1,024 elements | 2,369.5 | 841.3 | 2.82× faster |
| Output reuse: left shift | 512 × 3, int64 | 1,286.2 | 456.6 | 2.82× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 4,030.5 | 1,430.5 | 2.82× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,369.5 | 486.0 | 2.82× faster |
| bitwise not | 3 elements | 376.9 | 133.7 | 2.82× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,184.5 | 1,484.0 | 2.82× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,249.5 | 443.0 | 2.82× faster |
| invert | 3 elements | 377.2 | 133.7 | 2.82× faster |
| fliplr | 1,024 elements | 343.1 | 121.6 | 2.82× faster |
| bitwise invert | 3 elements | 377.4 | 133.7 | 2.82× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,212.5 | 429.0 | 2.83× faster |
| argwhere | 1,024 elements | 5,304.4 | 1,876.3 | 2.83× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,239.0 | 438.0 | 2.83× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 1,138.5 | 402.0 | 2.83× faster |
| minimum | 1,024 elements | 801.5 | 283.0 | 2.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,413.5 | 499.0 | 2.83× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 842.2 | 297.3 | 2.83× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 19,118.5 | 6,729.5 | 2.84× faster |
| 3D vector component-wise division | pre-existing rows | 467.4 | 164.5 | 2.84× faster |
| array equiv | 3 elements | 1,548.3 | 544.7 | 2.84× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,549.2 | 543.9 | 2.85× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,563.0 | 1,250.5 | 2.85× faster |
| integer absolute | 3 elements, int64 | 381.6 | 133.9 | 2.85× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,221.5 | 428.5 | 2.85× faster |
| 2D vector component-wise division | pre-existing rows | 459.0 | 161.0 | 2.85× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,279.0 | 448.5 | 2.85× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 741.5 | 260.0 | 2.85× faster |
| integer operator.multiply | 1,024 elements, int64 | 861.0 | 301.8 | 2.85× faster |
| Output reuse: ceil | 8 × 3, float64 | 442.9 | 155.2 | 2.85× faster |
| fliplr | 3 elements | 348.4 | 122.0 | 2.86× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,430.0 | 1,550.5 | 2.86× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,236.0 | 432.5 | 2.86× faster |
| matmul | 1,024 elements | 952.6 | 333.2 | 2.86× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,312.5 | 459.0 | 2.86× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,431.0 | 1,549.0 | 2.86× faster |
| Output reuse: isneginf | 512 × 3, float64 | 2,145.6 | 749.9 | 2.86× faster |
| integer operator.add | 3 elements, int64 | 488.6 | 170.7 | 2.86× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,220.0 | 426.0 | 2.86× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 24,122.0 | 8,421.5 | 2.86× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 4,621.0 | 1,612.5 | 2.87× faster |
| Arguments: index range | 512 × 3, float64 | 26,992.3 | 9,414.0 | 2.87× faster |
| arange | 1,024 elements | 668.1 | 233.0 | 2.87× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 4,660.5 | 1,625.0 | 2.87× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 26,621.5 | 9,279.0 | 2.87× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,653.0 | 2,316.5 | 2.87× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,857.5 | 1,343.0 | 2.87× faster |
| where(condition): 2d | 512 × 2 | 5,499.0 | 1,914.3 | 2.87× faster |
| eye | 2 × 2 | 994.8 | 345.9 | 2.88× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,467.0 | 510.0 | 2.88× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,269.5 | 441.0 | 2.88× faster |
| diag | 32 elements | 1,318.8 | 458.1 | 2.88× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,746.0 | 1,300.5 | 2.88× faster |
| integer operator.subtract | 3 elements, int64 | 466.3 | 161.6 | 2.89× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,478.5 | 1,551.5 | 2.89× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,438.0 | 1,536.5 | 2.89× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,548.1 | 535.6 | 2.89× faster |
| in-place floor divide | 3 elements | 1,003.5 | 347.0 | 2.89× faster |
| inner | 1,024 elements | 827.8 | 286.2 | 2.89× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,538.5 | 1,569.0 | 2.89× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,339.5 | 463.0 | 2.89× faster |
| Arguments: round decimals | 512 × 3, float64 | 4,274.7 | 1,476.7 | 2.89× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 4,007.0 | 1,384.0 | 2.90× faster |
| round.decimals | 1,024 elements | 3,613.0 | 1,247.4 | 2.90× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 1,453.5 | 501.0 | 2.90× faster |
| Output reuse: sign | 8 × 3, float64 | 478.4 | 164.7 | 2.90× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,465.5 | 504.0 | 2.91× faster |
| variable-count repeat | 512 elements, int64, contiguous | 14,996.0 | 5,156.5 | 2.91× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,304.5 | 448.5 | 2.91× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 726.0 | 249.5 | 2.91× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,276.0 | 438.0 | 2.91× faster |
| Output reuse: rint | 8 × 3, float64 | 444.2 | 152.4 | 2.91× faster |
| Output reuse: sqrt | 8 × 3, float64 | 436.7 | 149.6 | 2.92× faster |
| integer true divide | 3 elements, int64 | 886.0 | 303.5 | 2.92× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 2,173.1 | 743.8 | 2.92× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 691.0 | 236.5 | 2.92× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,329.5 | 454.5 | 2.93× faster |
| operator.right shift | 3 elements | 472.7 | 161.5 | 2.93× faster |
| random.rand | 3 elements | 506.5 | 172.9 | 2.93× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,289.5 | 440.0 | 2.93× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,514.0 | 1,540.0 | 2.93× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 4,069.3 | 1,388.2 | 2.93× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 665.5 | 227.0 | 2.93× faster |
| around.decimals | 1,024 elements | 3,653.1 | 1,245.7 | 2.93× faster |
| vecdot | 1,024 elements | 800.8 | 272.9 | 2.93× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 2,172.5 | 740.2 | 2.94× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 24,765.5 | 8,437.5 | 2.94× faster |
| integer equal | 3 elements, int64 | 438.1 | 149.2 | 2.94× faster |
| Output reuse: floor | 8 × 3, float64 | 457.5 | 155.8 | 2.94× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 675.5 | 230.0 | 2.94× faster |
| operator.xor | 1,024 elements | 793.9 | 270.2 | 2.94× faster |
| squared length | 1,024 elements | 677.9 | 230.7 | 2.94× faster |
| integer divide | 3 elements, int64 | 891.3 | 303.3 | 2.94× faster |
| operator.floordiv | 3 elements | 501.0 | 170.4 | 2.94× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,574.8 | 535.4 | 2.94× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 3,047.0 | 1,035.0 | 2.94× faster |
| integer not equal | 3 elements, int64 | 441.5 | 149.9 | 2.95× faster |
| bitwise not | 1,024 elements | 578.0 | 196.2 | 2.95× faster |
| integer greater equal | 3 elements, int64 | 439.2 | 149.0 | 2.95× faster |
| broadcast arrays | 3 elements | 1,042.8 | 353.7 | 2.95× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 1,103.0 | 374.0 | 2.95× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 2,272.5 | 770.0 | 2.95× faster |
| integer positive | 3 elements, int64 | 371.5 | 125.8 | 2.95× faster |
| power | 3 elements | 488.3 | 165.3 | 2.95× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,329.5 | 450.0 | 2.95× faster |
| integer less equal | 3 elements, int64 | 446.5 | 151.1 | 2.95× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 1,126.0 | 381.0 | 2.96× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,303.5 | 441.0 | 2.96× faster |
| integer greater | 3 elements, int64 | 440.8 | 149.1 | 2.96× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,265.5 | 428.0 | 2.96× faster |
| Arguments: take wrap | 512 × 3, float64 | 3,214.5 | 1,086.7 | 2.96× faster |
| operator.matmul | 1,024 elements | 882.5 | 298.3 | 2.96× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,288.5 | 1,449.5 | 2.96× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 1,112.5 | 376.0 | 2.96× faster |
| variable-count repeat | 512 elements, int64, reversed | 15,886.0 | 5,369.0 | 2.96× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,521.5 | 1,528.0 | 2.96× faster |
| pow | 3 elements | 487.8 | 164.8 | 2.96× faster |
| integer less | 3 elements, int64 | 445.2 | 150.4 | 2.96× faster |
| broadcast arrays | 1,024 elements | 1,045.7 | 353.1 | 2.96× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,839.5 | 1,295.5 | 2.96× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,744.0 | 1,600.0 | 2.96× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,091.5 | 368.0 | 2.97× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 703.0 | 237.0 | 2.97× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,959.0 | 1,333.5 | 2.97× faster |
| 2D repeat, axis 1 | 8 × 12, count 2 | 1,089.7 | 367.0 | 2.97× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,105.0 | 372.0 | 2.97× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 4,531.5 | 1,525.5 | 2.97× faster |
| logical and | 3 elements | 466.1 | 156.9 | 2.97× faster |
| vector norm: ord=0, axis=0 | 512 elements | 3,446.3 | 1,158.5 | 2.97× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 1,995.5 | 670.5 | 2.98× faster |
| less | 3 elements | 449.7 | 151.1 | 2.98× faster |
| variable-count repeat | 512 elements, float64, contiguous | 15,002.5 | 5,039.5 | 2.98× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,571.0 | 1,535.0 | 2.98× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 17,935.5 | 6,018.5 | 2.98× faster |
| Output reuse: signbit | 8 × 3, float64 | 447.7 | 150.2 | 2.98× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,312.5 | 1,446.0 | 2.98× faster |
| integer operator.power | 3 elements, int64 | 465.0 | 155.8 | 2.98× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,514.0 | 506.9 | 2.99× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 18,031.5 | 6,035.0 | 2.99× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 707.0 | 236.5 | 2.99× faster |
| operator.xor | 3 elements | 461.5 | 154.3 | 2.99× faster |
| positive | 3 elements | 376.3 | 125.7 | 2.99× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,320.5 | 441.0 | 2.99× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,713.0 | 1,571.0 | 3.00× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 1,260.3 | 419.9 | 3.00× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 8,551.5 | 2,849.0 | 3.00× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 24,742.5 | 8,233.0 | 3.01× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 5,262.3 | 1,749.6 | 3.01× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,310.5 | 435.0 | 3.01× faster |
| Output reuse: negative | 8 × 3, float64 | 451.4 | 149.8 | 3.01× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,288.5 | 427.5 | 3.01× faster |
| equal | 3 elements | 456.6 | 151.3 | 3.02× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 751.5 | 249.0 | 3.02× faster |
| Output reuse: sign | 512 × 3, float64 | 1,704.9 | 564.8 | 3.02× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,858.7 | 615.7 | 3.02× faster |
| array equal | 3 elements | 1,296.7 | 429.5 | 3.02× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,131.5 | 374.5 | 3.02× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,487.5 | 492.0 | 3.02× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 4,632.0 | 1,531.0 | 3.03× faster |
| operator.left shift | 3 elements | 478.0 | 157.8 | 3.03× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 24,718.0 | 8,159.5 | 3.03× faster |
| not equal | 3 elements | 458.1 | 151.0 | 3.03× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,815.0 | 1,257.0 | 3.04× faster |
| right shift | 1,024 elements | 843.2 | 277.8 | 3.04× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,443.0 | 1,462.5 | 3.04× faster |
| hypot | 1,024 elements | 9,628.1 | 3,168.8 | 3.04× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,686.0 | 1,540.5 | 3.04× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,736.0 | 1,227.5 | 3.04× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 3,598.0 | 1,182.0 | 3.04× faster |
| Arguments: unique equal nan | 512 elements | 11,384.6 | 3,735.5 | 3.05× faster |
| expm1 | 1,024 elements | 7,487.2 | 2,456.6 | 3.05× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 1,794.0 | 588.5 | 3.05× faster |
| Output reuse: hypot | 8 × 3, float64 | 914.4 | 299.9 | 3.05× faster |
| greater equal | 3 elements | 458.1 | 150.2 | 3.05× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 4,345.0 | 1,424.5 | 3.05× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 698.5 | 229.0 | 3.05× faster |
| fmin.different | 3 elements | 393.0 | 128.8 | 3.05× faster |
| integer minimum | 3 elements, int64 | 446.1 | 146.2 | 3.05× faster |
| greater | 3 elements | 458.4 | 150.2 | 3.05× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 23,532.5 | 7,707.5 | 3.05× faster |
| less equal | 3 elements | 461.2 | 151.0 | 3.05× faster |
| Output reuse: abs | 8 × 3, float64 | 451.0 | 147.6 | 3.06× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 23,656.5 | 7,741.5 | 3.06× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,532.0 | 2,137.5 | 3.06× faster |
| bool | scalar 3 | 256.8 | 84.0 | 3.06× faster |
| flatnonzero | 3 elements | 907.5 | 296.3 | 3.06× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,828.5 | 2,228.0 | 3.06× faster |
| bool | scalar 1,024 | 257.2 | 83.9 | 3.07× faster |
| Output reuse: sum Boolean rows | 512 × 64, bool | 23,422.0 | 7,631.5 | 3.07× faster |
| Output reuse: isnan | 8 × 3, float64 | 457.4 | 149.0 | 3.07× faster |
| ix  | 3 elements | 1,955.6 | 636.3 | 3.07× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,842.5 | 1,574.0 | 3.08× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 4,742.0 | 1,540.5 | 3.08× faster |
| Output reuse: invert | 8 × 3, int64 | 443.0 | 143.9 | 3.08× faster |
| variable-count repeat | 512 elements, float64, reversed | 15,725.0 | 5,107.0 | 3.08× faster |
| sign | 1,024 elements | 1,255.9 | 407.7 | 3.08× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,454.5 | 472.0 | 3.08× faster |
| Output reuse: divmod | 512 × 3, float64 | 15,097.1 | 4,899.1 | 3.08× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 21,593.5 | 7,006.0 | 3.08× faster |
| distance | 1,024 elements | 2,346.8 | 760.0 | 3.09× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 3,843.0 | 1,242.5 | 3.09× faster |
| integer operator.bitwise and | 3 elements, int64 | 475.7 | 153.7 | 3.09× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,150.0 | 371.5 | 3.10× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,329.0 | 429.0 | 3.10× faster |
| minimum | 3 elements | 455.4 | 147.0 | 3.10× faster |
| 2D vector absolute value | pre-existing rows | 382.8 | 123.5 | 3.10× faster |
| Output reuse: floor divide | 512 × 3, float64 | 13,832.6 | 4,458.9 | 3.10× faster |
| abs | 3 elements | 385.3 | 124.2 | 3.10× faster |
| absolute | 3 elements | 386.0 | 124.4 | 3.10× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,847.5 | 1,239.5 | 3.10× faster |
| integer operator.bitwise or | 3 elements, int64 | 473.9 | 152.5 | 3.11× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,303.0 | 1,061.5 | 3.11× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,825.0 | 1,228.5 | 3.11× faster |
| argmin | 1,024 elements | 1,138.2 | 365.5 | 3.11× faster |
| Output reuse: isfinite | 8 × 3, float64 | 458.5 | 147.1 | 3.12× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,101.5 | 1,315.5 | 3.12× faster |
| maximum | 3 elements | 456.1 | 146.1 | 3.12× faster |
| 3D vector addition | pre-existing rows | 662.9 | 212.3 | 3.12× faster |
| integer maximum | 3 elements, int64 | 455.7 | 145.9 | 3.12× faster |
| all | 1,024 elements | 2,040.5 | 652.7 | 3.13× faster |
| integer operator.less equal | 3 elements, int64 | 464.0 | 148.4 | 3.13× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,488.5 | 1,434.0 | 3.13× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,840.0 | 1,226.5 | 3.13× faster |
| Output reuse: positive | 8 × 3, float64 | 457.7 | 146.1 | 3.13× faster |
| sqrt | 3 elements | 378.5 | 120.6 | 3.14× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,887.5 | 1,238.5 | 3.14× faster |
| Output reuse: isposinf | 512 × 3, float64 | 2,637.4 | 839.0 | 3.14× faster |
| Array method: prod | 3 elements | 656.1 | 208.7 | 3.14× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 8,452.5 | 2,686.5 | 3.15× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 365.1 | 116.0 | 3.15× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,234.0 | 1,662.0 | 3.15× faster |
| logical not | 1,024 elements | 1,122.0 | 356.1 | 3.15× faster |
| trace | 32 × 32 | 994.1 | 315.2 | 3.15× faster |
| Output reuse: radians | 512 × 3, float64 | 2,489.9 | 788.6 | 3.16× faster |
| Output reuse: fabs | 8 × 3, float64 | 463.6 | 146.8 | 3.16× faster |
| integer operator.negative | 3 elements, int64 | 401.2 | 126.9 | 3.16× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,307.5 | 413.5 | 3.16× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 21,488.0 | 6,794.0 | 3.16× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,097.5 | 1,611.5 | 3.16× faster |
| bitwise invert | 1,024 elements | 601.9 | 190.1 | 3.17× faster |
| isneginf | 1,024 elements | 1,765.5 | 557.0 | 3.17× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,933.0 | 1,239.0 | 3.17× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,473.0 | 464.0 | 3.17× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,087.0 | 1,287.0 | 3.18× faster |
| integer operator.greater equal | 3 elements, int64 | 466.9 | 147.0 | 3.18× faster |
| integer operator.less | 3 elements, int64 | 468.2 | 147.4 | 3.18× faster |
| diff | 3 elements | 1,680.8 | 528.8 | 3.18× faster |
| logical not | 3 elements | 373.8 | 117.5 | 3.18× faster |
| ix  | 1,024 elements | 2,563.9 | 805.4 | 3.18× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,394.5 | 438.0 | 3.18× faster |
| Output reuse: isinf | 8 × 3, float64 | 461.8 | 145.0 | 3.18× faster |
| full | 1,024 elements | 970.1 | 304.5 | 3.19× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,335.9 | 418.9 | 3.19× faster |
| Arguments: searchsorted right | 512 elements | 958.8 | 300.6 | 3.19× faster |
| Array method: prod | 1,024 elements | 1,723.2 | 539.9 | 3.19× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 3,103.0 | 972.0 | 3.19× faster |
| integer operator.invert | 3 elements, int64 | 405.7 | 126.9 | 3.20× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 3,325.5 | 1,040.0 | 3.20× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 18,411.0 | 5,755.5 | 3.20× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,975.0 | 1,242.5 | 3.20× faster |
| invert | 1,024 elements | 611.1 | 190.9 | 3.20× faster |
| eye | 32 × 32 | 1,410.9 | 440.5 | 3.20× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,037.5 | 1,572.5 | 3.20× faster |
| cumsum | 1,024 elements | 3,838.7 | 1,198.1 | 3.20× faster |
| integer operator.not equal | 3 elements, int64 | 473.3 | 147.6 | 3.21× faster |
| integer operator.greater | 3 elements, int64 | 472.7 | 147.3 | 3.21× faster |
| negative | 3 elements | 389.1 | 121.2 | 3.21× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,323.0 | 1,034.5 | 3.21× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 18,522.5 | 5,761.0 | 3.22× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,469.5 | 457.0 | 3.22× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,074.5 | 1,266.5 | 3.22× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 4,829.5 | 1,500.5 | 3.22× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,816.0 | 1,184.5 | 3.22× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,522.5 | 472.5 | 3.22× faster |
| stack | 1,024 elements | 2,832.6 | 877.8 | 3.23× faster |
| integer operator.equal | 3 elements, int64 | 475.8 | 147.4 | 3.23× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 3,937.0 | 1,219.5 | 3.23× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 2,050.1 | 634.6 | 3.23× faster |
| Arguments: diff order axis | 512 × 3, float64 | 9,730.2 | 3,009.8 | 3.23× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,486.5 | 1,077.0 | 3.24× faster |
| Array method: min | 3 elements | 520.1 | 160.6 | 3.24× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,909.0 | 589.4 | 3.24× faster |
| integer operator.absolute | 3 elements, int64 | 401.0 | 123.8 | 3.24× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,999.0 | 1,232.5 | 3.24× faster |
| floor divide | 3 elements | 463.4 | 142.7 | 3.25× faster |
| Arguments: take wrap | 8 × 3, float64 | 1,000.7 | 307.8 | 3.25× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 4,805.0 | 1,477.5 | 3.25× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 2,937.2 | 902.8 | 3.25× faster |
| Array protocol: reversed | 1,024 int64 elements | 26,425.3 | 8,109.4 | 3.26× faster |
| add | 1,024 elements | 844.5 | 258.9 | 3.26× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,161.5 | 1,275.5 | 3.26× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,183.5 | 1,280.0 | 3.27× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,462.5 | 446.5 | 3.28× faster |
| moveaxis | 16 × 64 | 2,065.1 | 629.5 | 3.28× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,454.0 | 1,052.0 | 3.28× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,953.0 | 1,507.5 | 3.29× faster |
| divide | 3 elements | 437.0 | 132.8 | 3.29× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 698.8 | 212.3 | 3.29× faster |
| log10 | 1,024 elements | 9,400.1 | 2,855.8 | 3.29× faster |
| operator.right shift | 1,024 elements | 902.0 | 273.6 | 3.30× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,465.5 | 444.5 | 3.30× faster |
| moveaxis | 1 × 3 | 2,075.0 | 628.9 | 3.30× faster |
| linspace: dtype=bool | 512 samples | 6,360.6 | 1,926.6 | 3.30× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,417.5 | 429.0 | 3.30× faster |
| left shift | 1,024 elements | 753.4 | 228.0 | 3.30× faster |
| Output reuse: cumsum | 512 × 32, float64, transposed, axis 0 | 59,369.5 | 17,965.4 | 3.30× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,221.5 | 369.5 | 3.31× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,997.5 | 1,208.0 | 3.31× faster |
| true divide | 3 elements | 438.1 | 132.3 | 3.31× faster |
| sum method: out | 8 × 4 × 3, float64 | 1,846.3 | 556.4 | 3.32× faster |
| deg2rad | 1,024 elements | 1,796.3 | 541.2 | 3.32× faster |
| full like | 1,024 elements | 1,150.8 | 346.3 | 3.32× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 1,220.7 | 366.8 | 3.33× faster |
| Array protocol: contains | 1,024 int64 elements | 1,905.3 | 572.0 | 3.33× faster |
| Arguments: take clip | 8 × 3, float64 | 1,004.6 | 300.9 | 3.34× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,434.0 | 429.5 | 3.34× faster |
| radians | 1,024 elements | 1,806.4 | 540.1 | 3.34× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,595.0 | 1,372.5 | 3.35× faster |
| Output reuse: clip | 8 × 3, float64 | 2,078.9 | 620.5 | 3.35× faster |
| take | 3 elements | 856.8 | 255.7 | 3.35× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,240.5 | 369.0 | 3.36× faster |
| Output reuse: argmin | 8 × 3, float64 | 890.3 | 264.5 | 3.37× faster |
| degrees | 1,024 elements | 1,805.0 | 535.9 | 3.37× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 7,591.6 | 2,252.2 | 3.37× faster |
| Array method: sum | 1,024 elements | 767.9 | 227.3 | 3.38× faster |
| Array method: max | 3 elements | 548.5 | 162.3 | 3.38× faster |
| rad2deg | 1,024 elements | 1,811.5 | 536.0 | 3.38× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,533.0 | 453.0 | 3.38× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,703.5 | 1,093.5 | 3.39× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 3,956.5 | 1,168.0 | 3.39× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,886.0 | 1,442.0 | 3.39× faster |
| Output reuse: expm1 | 512 × 3, float64 | 11,660.0 | 3,436.0 | 3.39× faster |
| integer operator.true divide | 3 elements, int64 | 941.8 | 277.4 | 3.40× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 3,897.5 | 1,147.5 | 3.40× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 3,006.6 | 882.8 | 3.41× faster |
| Output reuse: fmin | 8 × 3, float64 | 751.7 | 220.7 | 3.41× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 3,976.0 | 1,166.5 | 3.41× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 18,608.5 | 5,456.5 | 3.41× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 4,011.5 | 1,175.0 | 3.41× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 3,675.9 | 1,075.9 | 3.42× faster |
| integer positive | 1,024 elements, int64 | 662.5 | 193.9 | 3.42× faster |
| mod | 3 elements | 459.5 | 134.4 | 3.42× faster |
| in-place power | 3 elements | 493.0 | 144.0 | 3.42× faster |
| trace | 1 × 3 | 991.0 | 289.1 | 3.43× faster |
| integer operator.invert | 1,024 elements, int64 | 638.0 | 186.1 | 3.43× faster |
| Output reuse: log10 | 512 × 3, float64 | 13,714.0 | 3,998.6 | 3.43× faster |
| Output reuse: argmax | 8 × 3, float64 | 897.6 | 261.7 | 3.43× faster |
| remainder | 3 elements | 461.8 | 134.5 | 3.43× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,572.0 | 1,329.0 | 3.44× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,460.5 | 424.5 | 3.44× faster |
| linspace: dtype=int64 | 512 samples | 7,276.2 | 2,112.4 | 3.44× faster |
| Output reuse: degrees | 512 × 3, float64 | 2,504.3 | 725.5 | 3.45× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 3,828.6 | 1,107.2 | 3.46× faster |
| integer operator.positive | 3 elements, int64 | 405.3 | 117.0 | 3.46× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,395.0 | 402.0 | 3.47× faster |
| 2D vector addition | pre-existing rows | 734.6 | 211.2 | 3.48× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,908.0 | 1,410.5 | 3.48× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,748.5 | 1,364.5 | 3.48× faster |
| linspace: dtype=float64 | 512 samples | 5,850.2 | 1,678.2 | 3.49× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,842.0 | 1,388.5 | 3.49× faster |
| take | 1,024 elements | 2,267.9 | 650.3 | 3.49× faster |
| outer | 1,024 elements | 12,145.9 | 3,473.5 | 3.50× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,697.5 | 1,340.0 | 3.51× faster |
| Output reuse: stack | 8 × 3, float64 | 2,295.9 | 654.9 | 3.51× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,523.0 | 434.0 | 3.51× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,463.5 | 417.0 | 3.51× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,548.5 | 1,293.5 | 3.52× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,480.0 | 420.0 | 3.52× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 1,870.5 | 530.0 | 3.53× faster |
| Arguments: clip aliases | 512 × 3, float64 | 3,278.9 | 928.9 | 3.53× faster |
| 2D vector unary plus | pre-existing rows | 414.6 | 117.4 | 3.53× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,768.0 | 1,349.5 | 3.53× faster |
| Arguments: clip bounds | 512 × 3, float64 | 2,863.3 | 809.8 | 3.54× faster |
| rollaxis | 1 × 3 | 608.8 | 171.9 | 3.54× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,645.0 | 1,311.0 | 3.54× faster |
| 3D vector unary plus | pre-existing rows | 415.4 | 117.2 | 3.54× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 3,871.0 | 1,091.0 | 3.55× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 19,677.0 | 5,533.5 | 3.56× faster |
| Array method: any | 3 elements | 1,158.3 | 325.5 | 3.56× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 21,105.5 | 5,922.0 | 3.56× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,750.5 | 1,331.5 | 3.57× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 6,305.0 | 1,766.5 | 3.57× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,548.0 | 1,274.0 | 3.57× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 950.0 | 266.0 | 3.57× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 21,891.5 | 6,115.5 | 3.58× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 4,110.0 | 1,147.0 | 3.58× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 19,978.5 | 5,571.5 | 3.59× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 21,554.5 | 6,009.5 | 3.59× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,673.0 | 1,302.5 | 3.59× faster |
| rollaxis | 16 × 64 | 616.4 | 171.7 | 3.59× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,563.4 | 434.2 | 3.60× faster |
| isposinf | 1,024 elements | 2,239.3 | 621.9 | 3.60× faster |
| 3D vector absolute value | pre-existing rows | 447.1 | 124.1 | 3.60× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 2,609.5 | 722.1 | 3.61× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 12,127.0 | 3,345.5 | 3.62× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 2,175.5 | 600.0 | 3.63× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,267.5 | 349.5 | 3.63× faster |
| cross | 1,024 × 3 | 23,245.4 | 6,409.3 | 3.63× faster |
| in-place power | 1,024 elements | 839.5 | 231.0 | 3.63× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 12,532.0 | 3,448.0 | 3.63× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,805.0 | 1,322.0 | 3.63× faster |
| sin | 1,024 elements | 6,850.3 | 1,882.0 | 3.64× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 6,272.5 | 1,723.0 | 3.64× faster |
| sin out | 512 elements | 4,126.9 | 1,133.4 | 3.64× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 12,194.0 | 3,348.0 | 3.64× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,453.5 | 399.0 | 3.64× faster |
| hstack | 1,024 elements | 3,472.4 | 951.4 | 3.65× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 772.9 | 211.4 | 3.66× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 754.7 | 206.4 | 3.66× faster |
| Output reuse: cos | 512 × 3, float64 | 10,760.9 | 2,942.9 | 3.66× faster |
| Array protocol: iter | 1,024 int64 elements | 29,188.8 | 7,981.9 | 3.66× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,951.5 | 1,353.5 | 3.66× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,873.0 | 1,058.5 | 3.66× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 1,065.0 | 291.0 | 3.66× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 19,231.0 | 5,254.5 | 3.66× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 27,803.0 | 7,596.5 | 3.66× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 12,207.5 | 3,334.5 | 3.66× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,835.5 | 1,047.5 | 3.66× faster |
| cos | 1,024 elements | 7,654.6 | 2,090.3 | 3.66× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 4,992.5 | 1,361.5 | 3.67× faster |
| stack | 3 elements | 1,886.9 | 514.0 | 3.67× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 13,137.5 | 3,576.0 | 3.67× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 1,189.5 | 323.0 | 3.68× faster |
| Arguments: index range | 8 × 3, float64 | 2,266.8 | 614.9 | 3.69× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 6,694.5 | 1,814.5 | 3.69× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 12,510.0 | 3,390.5 | 3.69× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,701.0 | 1,543.5 | 3.69× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 12,169.0 | 3,286.0 | 3.70× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 580.7 | 156.8 | 3.70× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,784.0 | 1,287.5 | 3.72× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 3,679.8 | 989.8 | 3.72× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 1,265.2 | 339.8 | 3.72× faster |
| Arguments: fromiter count | 512 Python integers | 10,345.9 | 2,777.9 | 3.72× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,493.5 | 1,206.5 | 3.72× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 13,341.0 | 3,579.0 | 3.73× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 21,643.5 | 5,804.5 | 3.73× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 13,514.0 | 3,623.0 | 3.73× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,656.5 | 1,247.5 | 3.73× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 1,198.4 | 321.0 | 3.73× faster |
| Output reuse: fmax | 8 × 3, float64 | 765.8 | 205.0 | 3.74× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,661.0 | 1,247.5 | 3.74× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 13,551.0 | 3,623.5 | 3.74× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,769.0 | 1,542.5 | 3.74× faster |
| integer operator.positive | 1,024 elements, int64 | 666.5 | 177.8 | 3.75× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,049.5 | 1,346.0 | 3.75× faster |
| operator.left shift | 1,024 elements | 832.6 | 221.7 | 3.76× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 956.0 | 254.5 | 3.76× faster |
| logical or | 1,024 elements | 1,690.9 | 449.6 | 3.76× faster |
| in-place left shift | 1,024 elements | 1,310.0 | 348.0 | 3.76× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,828.5 | 1,547.5 | 3.77× faster |
| linspace: endpoint=False | 512 samples | 4,771.7 | 1,266.3 | 3.77× faster |
| expand dims | 3 elements | 1,234.9 | 327.7 | 3.77× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 2,389.5 | 634.0 | 3.77× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 2,171.5 | 576.0 | 3.77× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 5,210.5 | 1,380.5 | 3.77× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,686.0 | 1,241.5 | 3.77× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,731.0 | 1,251.0 | 3.78× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,697.5 | 1,242.0 | 3.78× faster |
| linspace: retstep=True | 512 samples | 5,408.6 | 1,430.0 | 3.78× faster |
| expand dims | 1,024 elements | 1,239.8 | 327.6 | 3.78× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 1,239.9 | 327.2 | 3.79× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,499.5 | 395.5 | 3.79× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,739.5 | 1,249.0 | 3.79× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 12,460.5 | 3,280.5 | 3.80× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,801.5 | 1,527.0 | 3.80× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,686.0 | 1,232.5 | 3.80× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,146.5 | 1,090.0 | 3.80× faster |
| Arguments: searchsorted right | 8 elements | 930.0 | 244.3 | 3.81× faster |
| int64 | scalar 1,024 | 310.3 | 81.5 | 3.81× faster |
| Output reuse: positive | 512 × 3, float64 | 1,089.3 | 285.5 | 3.82× faster |
| int64 | scalar 3 | 311.6 | 81.6 | 3.82× faster |
| intp | scalar 1,024 | 310.5 | 81.3 | 3.82× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 12,554.0 | 3,285.5 | 3.82× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 3,345.4 | 872.3 | 3.84× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,741.5 | 1,235.0 | 3.84× faster |
| intp | scalar 3 | 311.8 | 81.2 | 3.84× faster |
| ravel multi index | 3 elements | 1,007.9 | 262.0 | 3.85× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 1,989.8 | 516.2 | 3.85× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,561.5 | 1,442.5 | 3.86× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 6,632.5 | 1,715.0 | 3.87× faster |
| Output reuse: fmax | 512 × 3, float64 | 1,534.7 | 396.8 | 3.87× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 3,776.8 | 975.6 | 3.87× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,188.5 | 1,081.5 | 3.87× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,080.0 | 1,053.0 | 3.87× faster |
| fromiter | 1,024 elements | 19,900.3 | 5,133.8 | 3.88× faster |
| 3D vector negation | pre-existing rows | 430.9 | 111.0 | 3.88× faster |
| linalg.norm | 1,024 elements | 1,216.4 | 312.8 | 3.89× faster |
| Output reuse: copysign | 512 × 3, float64 | 2,033.1 | 522.7 | 3.89× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 20,246.5 | 5,195.0 | 3.90× faster |
| Output reuse: copysign | 8 × 3, float64 | 719.3 | 184.5 | 3.90× faster |
| full like | 3 elements | 835.1 | 214.2 | 3.90× faster |
| Arguments: index tuple | 512 × 3, float64 | 1,726.0 | 442.7 | 3.90× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 12,562.5 | 3,222.0 | 3.90× faster |
| Output reuse: sin | 512 × 3, float64 | 10,566.1 | 2,709.4 | 3.90× faster |
| Arguments: index tuple | 8 × 3, float64 | 1,729.1 | 443.3 | 3.90× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,922.0 | 1,005.0 | 3.90× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 5,064.5 | 1,296.5 | 3.91× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 11,857.0 | 3,032.5 | 3.91× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 11,582.5 | 2,959.5 | 3.91× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 14,177.5 | 3,615.0 | 3.92× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 3,975.5 | 1,012.5 | 3.93× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,272.0 | 1,088.0 | 3.93× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 2,348.0 | 597.7 | 3.93× faster |
| Output reuse: fmin | 512 × 3, float64 | 1,576.1 | 400.8 | 3.93× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,657.5 | 1,437.5 | 3.94× faster |
| identity | 2 × 2 | 1,406.1 | 356.9 | 3.94× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 11,986.0 | 3,039.5 | 3.94× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 13,070.0 | 3,307.5 | 3.95× faster |
| Output reuse: tan | 512 × 3, float64 | 11,231.9 | 2,834.0 | 3.96× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 14,227.0 | 3,575.0 | 3.98× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 5,078.0 | 1,275.0 | 3.98× faster |
| Output reuse: minimum | 512 × 3, float64 | 1,548.6 | 388.4 | 3.99× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 11,851.0 | 2,965.5 | 4.00× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 5,563.5 | 1,390.0 | 4.00× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 2,426.0 | 605.0 | 4.01× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 5,679.0 | 1,415.0 | 4.01× faster |
| Arguments: full like shape | 8 × 3, float64 | 1,164.9 | 290.2 | 4.01× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,939.0 | 1,230.0 | 4.02× faster |
| Output reuse: sum | 512 × 3, float64 | 9,288.4 | 2,312.7 | 4.02× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,454.0 | 362.0 | 4.02× faster |
| Output reuse: maximum | 512 × 3, float64 | 1,558.7 | 387.8 | 4.02× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,708.0 | 922.0 | 4.02× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,754.0 | 1,429.5 | 4.03× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 14,405.0 | 3,570.5 | 4.03× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,408.5 | 349.0 | 4.04× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,200.5 | 1,288.5 | 4.04× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,027.5 | 1,244.5 | 4.04× faster |
| 2D vector addition | indexed row, tuple as left operand | 897.1 | 221.7 | 4.05× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 5,254.5 | 1,297.0 | 4.05× faster |
| Output reuse: nanmax along axis 0 | 8 × 33, float64, finite/NaN | 2,971.3 | 733.3 | 4.05× faster |
| Arguments: stack axis | 512 × 3, float64 | 5,436.0 | 1,340.5 | 4.06× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,374.5 | 585.5 | 4.06× faster |
| Output reuse: maximum | 8 × 3, float64 | 757.8 | 186.7 | 4.06× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 11,587.0 | 2,854.0 | 4.06× faster |
| Array protocol: iter | 3 int64 elements | 572.5 | 141.0 | 4.06× faster |
| Output reuse: nanmin along axis 0 | 8 × 33, float64, finite/NaN | 2,947.2 | 725.6 | 4.06× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 1,106.0 | 272.0 | 4.07× faster |
| Arguments: ones like shape | 8 × 3, float64 | 1,187.1 | 291.6 | 4.07× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 1,146.5 | 281.6 | 4.07× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 12,586.0 | 3,088.5 | 4.08× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,518.0 | 372.5 | 4.08× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 5,114.5 | 1,255.0 | 4.08× faster |
| amax | 1,024 elements | 1,425.3 | 349.7 | 4.08× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,086.5 | 266.5 | 4.08× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 2,245.0 | 550.5 | 4.08× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,514.0 | 1,597.0 | 4.08× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,305.5 | 565.0 | 4.08× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,162.0 | 1,264.5 | 4.08× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 877.5 | 214.7 | 4.09× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 1,576.5 | 385.5 | 4.09× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,754.5 | 1,407.0 | 4.09× faster |
| Output reuse: minimum | 8 × 3, float64 | 759.9 | 185.6 | 4.09× faster |
| broadcast shapes | 3 elements | 1,126.0 | 275.0 | 4.09× faster |
| broadcast shapes | 1,024 elements | 1,126.7 | 275.1 | 4.10× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,351.5 | 574.0 | 4.10× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 11,954.0 | 2,916.0 | 4.10× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 14,463.5 | 3,528.0 | 4.10× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 869.5 | 211.8 | 4.11× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 19,991.5 | 4,863.0 | 4.11× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,100.0 | 1,238.5 | 4.12× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,507.5 | 608.0 | 4.12× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,296.5 | 1,284.0 | 4.12× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,602.0 | 630.5 | 4.13× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,321.5 | 562.0 | 4.13× faster |
| identity | 32 × 32 | 1,871.4 | 452.9 | 4.13× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 13,522.0 | 3,269.0 | 4.14× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,424.0 | 344.0 | 4.14× faster |
| broadcast to | 3 elements | 2,023.4 | 488.7 | 4.14× faster |
| broadcast to | 1,024 elements | 2,026.5 | 489.2 | 4.14× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,520.5 | 367.0 | 4.14× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 888.6 | 214.2 | 4.15× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 944.0 | 227.4 | 4.15× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,377.0 | 572.5 | 4.15× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 22,363.0 | 5,377.0 | 4.16× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,427.0 | 582.5 | 4.17× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 7,862.0 | 1,886.5 | 4.17× faster |
| ones | 1,024 elements | 1,082.3 | 259.4 | 4.17× faster |
| tan | 1,024 elements | 8,167.5 | 1,956.4 | 4.17× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 876.7 | 210.0 | 4.17× faster |
| full | 3 elements | 703.5 | 168.3 | 4.18× faster |
| meshgrid | two 32-element vectors | 11,657.6 | 2,787.0 | 4.18× faster |
| amin | 1,024 elements | 1,451.8 | 346.9 | 4.19× faster |
| 3D vector addition | indexed row, tuple as left operand | 946.2 | 226.0 | 4.19× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 2,929.5 | 699.7 | 4.19× faster |
| Output reuse: round | 512 × 3, float64 | 1,656.0 | 395.5 | 4.19× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,912.5 | 1,650.5 | 4.19× faster |
| Output reuse: logical not | 512 × 3, float64 | 1,578.5 | 375.7 | 4.20× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,377.0 | 327.5 | 4.20× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 13,562.0 | 3,225.0 | 4.21× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 910.7 | 216.3 | 4.21× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 4,276.5 | 1,015.0 | 4.21× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 902.6 | 214.0 | 4.22× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 914.5 | 216.5 | 4.22× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,405.0 | 332.5 | 4.23× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 13,693.0 | 3,237.0 | 4.23× faster |
| 2D vector addition | indexed row, tuple as right operand | 925.5 | 218.7 | 4.23× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 1,111.0 | 262.0 | 4.24× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 13,605.5 | 3,200.5 | 4.25× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 27,576.5 | 6,480.0 | 4.26× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,635.5 | 618.0 | 4.26× faster |
| indices | 32 × 32 | 3,174.0 | 743.8 | 4.27× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,479.5 | 346.5 | 4.27× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 27,179.5 | 6,363.0 | 4.27× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,548.0 | 596.5 | 4.27× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,664.0 | 623.5 | 4.27× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,444.0 | 572.0 | 4.27× faster |
| unique: return index | 512 elements | 14,900.8 | 3,484.6 | 4.28× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 922.3 | 215.5 | 4.28× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,530.5 | 591.0 | 4.28× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,585.0 | 603.5 | 4.28× faster |
| 3D vector addition | indexed row, tuple as right operand | 944.4 | 220.1 | 4.29× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,478.0 | 577.5 | 4.29× faster |
| determinant | 32 × 32 | 9,805.5 | 2,283.9 | 4.29× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,639.0 | 614.5 | 4.29× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,119.5 | 260.5 | 4.30× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,111.5 | 258.5 | 4.30× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,479.0 | 576.0 | 4.30× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 22,334.0 | 5,186.0 | 4.31× faster |
| Output reuse: take | 512 × 3, float64 | 3,592.9 | 834.2 | 4.31× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,403.5 | 325.5 | 4.31× faster |
| 2D repeat, axis 1 | 48 × 64, count 2 | 6,839.0 | 1,584.5 | 4.32× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 930.0 | 215.3 | 4.32× faster |
| around | 1,024 elements | 1,417.6 | 328.1 | 4.32× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 1,107.0 | 256.0 | 4.32× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,521.0 | 582.5 | 4.33× faster |
| linalg.det | 32 × 32 | 9,919.8 | 2,291.1 | 4.33× faster |
| Output reuse: greater | 8 × 3, float64 | 718.9 | 166.0 | 4.33× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,449.0 | 334.5 | 4.33× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 7,531.0 | 1,738.0 | 4.33× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,619.0 | 603.5 | 4.34× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,640.0 | 607.0 | 4.35× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,669.5 | 613.5 | 4.35× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,495.0 | 343.5 | 4.35× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 22,593.0 | 5,184.0 | 4.36× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,253.5 | 287.5 | 4.36× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 923.8 | 211.8 | 4.36× faster |
| Output reuse: not equal | 8 × 3, float64 | 733.3 | 167.6 | 4.38× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,535.0 | 577.0 | 4.39× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 923.3 | 209.9 | 4.40× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 23,269.0 | 5,287.5 | 4.40× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 2,388.5 | 542.5 | 4.40× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,416.5 | 321.5 | 4.41× faster |
| where | 3 elements | 755.2 | 171.1 | 4.41× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,481.0 | 334.5 | 4.43× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 6,877.0 | 1,553.0 | 4.43× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,500.5 | 564.5 | 4.43× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,530.0 | 571.0 | 4.43× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,592.5 | 1,035.0 | 4.44× faster |
| repeat | 3 elements | 870.0 | 195.8 | 4.44× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 5,486.1 | 1,234.1 | 4.45× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 3,459.9 | 778.1 | 4.45× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 2,828.1 | 635.0 | 4.45× faster |
| vecdot | 3 elements | 702.5 | 157.7 | 4.45× faster |
| array | 1,024 elements | 30,360.4 | 6,813.7 | 4.46× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,717.0 | 834.0 | 4.46× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 22,812.5 | 5,118.5 | 4.46× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,533.5 | 344.0 | 4.46× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,479.0 | 331.5 | 4.46× faster |
| interp | 1,024 elements | 7,297.0 | 1,634.5 | 4.46× faster |
| 2D vector negation | pre-existing rows | 493.4 | 110.5 | 4.47× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 2,514.6 | 563.1 | 4.47× faster |
| Output reuse: std | 512 × 3, float64 | 30,777.6 | 6,891.0 | 4.47× faster |
| Output reuse: less equal | 8 × 3, float64 | 731.6 | 163.8 | 4.47× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 22,916.5 | 5,128.5 | 4.47× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 23,084.0 | 5,163.0 | 4.47× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,614.0 | 1,255.0 | 4.47× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,833.0 | 1,078.0 | 4.48× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 4,478.5 | 998.5 | 4.49× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,592.0 | 577.5 | 4.49× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 3,789.5 | 844.0 | 4.49× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 3,427.5 | 763.3 | 4.49× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,380.5 | 529.5 | 4.50× faster |
| Output reuse: greater equal | 8 × 3, float64 | 746.4 | 165.4 | 4.51× faster |
| Output reuse: less | 8 × 3, float64 | 751.3 | 166.4 | 4.52× faster |
| Array method: any | 1,024 elements | 1,480.7 | 327.7 | 4.52× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 2,184.0 | 483.0 | 4.52× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,423.5 | 534.0 | 4.54× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,891.5 | 1,297.5 | 4.54× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,721.0 | 379.0 | 4.54× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,114.5 | 1,125.5 | 4.54× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 1,146.0 | 252.0 | 4.55× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,410.0 | 529.5 | 4.55× faster |
| clip | 1,024 elements | 2,542.1 | 558.3 | 4.55× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 21,799.5 | 4,787.0 | 4.55× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,808.0 | 616.5 | 4.55× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,483.5 | 325.5 | 4.56× faster |
| Output reuse: remainder | 512 × 3, float64 | 12,262.4 | 2,686.4 | 4.56× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,655.0 | 581.5 | 4.57× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 3,547.0 | 775.5 | 4.57× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,688.0 | 587.5 | 4.58× faster |
| Output reuse: equal | 8 × 3, float64 | 757.6 | 165.5 | 4.58× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 5,705.0 | 1,245.0 | 4.58× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 21,826.0 | 4,761.0 | 4.58× faster |
| Output reuse: argmin | 512 × 3, float64 | 4,012.9 | 874.6 | 4.59× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,530.5 | 550.5 | 4.60× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 2,940.9 | 638.4 | 4.61× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,773.0 | 601.5 | 4.61× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 22,381.0 | 4,848.5 | 4.62× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,463.5 | 533.5 | 4.62× faster |
| ones like | 1,024 elements | 1,383.1 | 299.4 | 4.62× faster |
| positive | 1,024 elements | 858.9 | 185.9 | 4.62× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,120.0 | 890.5 | 4.63× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,437.0 | 526.5 | 4.63× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,582.0 | 557.0 | 4.64× faster |
| in-place bitwise or | 1,024 elements | 1,297.0 | 279.5 | 4.64× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,679.5 | 1,006.5 | 4.65× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,540.5 | 545.5 | 4.66× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 5,742.5 | 1,232.5 | 4.66× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,284.5 | 275.5 | 4.66× faster |
| Arguments: std dtype | 512 × 3, float64 | 30,928.6 | 6,629.7 | 4.67× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,053.5 | 867.0 | 4.68× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,848.5 | 822.5 | 4.68× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 22,018.5 | 4,705.0 | 4.68× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,613.5 | 558.0 | 4.68× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,353.5 | 502.0 | 4.69× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,639.0 | 562.5 | 4.69× faster |
| integer pow | 1,024 elements, int64 | 2,478.7 | 528.3 | 4.69× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,389.5 | 509.0 | 4.69× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 24,408.0 | 5,196.5 | 4.70× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,786.0 | 592.5 | 4.70× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,410.0 | 512.5 | 4.70× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 5,986.5 | 1,272.0 | 4.71× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 3,423.9 | 726.9 | 4.71× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 4,425.5 | 939.5 | 4.71× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 22,656.5 | 4,808.5 | 4.71× faster |
| fabs | 1,024 elements | 1,778.3 | 377.3 | 4.71× faster |
| count nonzero | 1,024 elements | 787.7 | 167.0 | 4.72× faster |
| integer power | 1,024 elements, int64 | 2,467.0 | 522.9 | 4.72× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 22,097.0 | 4,682.5 | 4.72× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,698.0 | 571.0 | 4.73× faster |
| Output reuse: var | 512 × 3, float64 | 29,709.9 | 6,278.7 | 4.73× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 22,937.5 | 4,846.5 | 4.73× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 4,946.5 | 1,045.0 | 4.73× faster |
| prod | 1,024 elements | 2,323.6 | 490.0 | 4.74× faster |
| bincount | 1,024 elements | 1,288.7 | 271.6 | 4.74× faster |
| Arguments: std correction | 512 × 3, float64 | 30,704.1 | 6,466.9 | 4.75× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,566.5 | 540.5 | 4.75× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,479.5 | 522.0 | 4.75× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,491.0 | 523.5 | 4.76× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 4,220.0 | 886.0 | 4.76× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,648.5 | 555.5 | 4.77× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,405.5 | 504.5 | 4.77× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 22,830.0 | 4,786.5 | 4.77× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,805.0 | 587.5 | 4.77× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,589.0 | 540.5 | 4.79× faster |
| Output reuse: sum Boolean rows | 8 × 64, bool | 2,355.2 | 490.6 | 4.80× faster |
| Arguments: std ddof | 512 × 3, float64 | 31,411.7 | 6,542.3 | 4.80× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 5,260.0 | 1,095.0 | 4.80× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,517.5 | 524.0 | 4.80× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,513.0 | 522.5 | 4.81× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,176.5 | 244.5 | 4.81× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,602.0 | 540.0 | 4.82× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,732.5 | 566.5 | 4.82× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,617.0 | 542.5 | 4.82× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 941.5 | 195.0 | 4.83× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,686.5 | 970.5 | 4.83× faster |
| Output reuse: stack | 512 × 3, float64 | 7,067.8 | 1,459.9 | 4.84× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,530.5 | 934.5 | 4.85× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,429.0 | 501.0 | 4.85× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 4,463.0 | 920.0 | 4.85× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,659.5 | 547.5 | 4.86× faster |
| interp.unordered | 1,024 elements | 61,543.7 | 12,659.3 | 4.86× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 5,920.0 | 1,217.0 | 4.86× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,726.5 | 560.0 | 4.87× faster |
| integer operator.power | 1,024 elements, int64 | 2,481.1 | 509.3 | 4.87× faster |
| array split | 1,024 elements | 5,491.8 | 1,126.7 | 4.87× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,404.0 | 493.0 | 4.88× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 9,837.1 | 2,016.5 | 4.88× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,396.0 | 491.0 | 4.88× faster |
| Output reuse: nansum along axis 1 | 512 × 64, float64, finite/NaN | 42,141.7 | 8,634.5 | 4.88× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 5,562.5 | 1,139.5 | 4.88× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,556.0 | 523.5 | 4.88× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 5,502.5 | 1,125.5 | 4.89× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,412.5 | 288.5 | 4.90× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,676.5 | 546.0 | 4.90× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,598.0 | 529.5 | 4.91× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,809.7 | 571.5 | 4.92× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,188.0 | 241.5 | 4.92× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,641.0 | 536.5 | 4.92× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 5,927.0 | 1,204.0 | 4.92× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 10,377.8 | 2,107.6 | 4.92× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 2,224.0 | 450.0 | 4.94× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,711.0 | 548.0 | 4.95× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,679.5 | 541.5 | 4.95× faster |
| flatnonzero | 1,024 elements | 3,342.3 | 675.0 | 4.95× faster |
| Arguments: var correction | 512 × 3, float64 | 29,708.8 | 5,992.8 | 4.96× faster |
| round | 1,024 elements | 1,394.9 | 281.1 | 4.96× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 5,928.5 | 1,194.5 | 4.96× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,470.0 | 497.0 | 4.97× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 13,350.6 | 2,685.3 | 4.97× faster |
| outer | 3 elements | 1,733.4 | 348.6 | 4.97× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,624.5 | 930.0 | 4.97× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,349.5 | 271.0 | 4.98× faster |
| Arguments: var ddof | 512 × 3, float64 | 30,042.7 | 6,006.7 | 5.00× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 821.1 | 163.8 | 5.01× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 5,951.0 | 1,186.5 | 5.02× faster |
| Arguments: var dtype | 512 × 3, float64 | 29,944.3 | 5,967.1 | 5.02× faster |
| Array method: sum | 3 elements | 515.4 | 102.6 | 5.02× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 3,562.7 | 709.2 | 5.02× faster |
| nonzero | 1,024 elements | 2,898.6 | 576.7 | 5.03× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,488.0 | 494.5 | 5.03× faster |
| Arguments: diff order axis | 8 × 3, float64 | 4,105.6 | 815.8 | 5.03× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 8,612.5 | 1,709.5 | 5.04× faster |
| Arguments: index memoryview | 512 × 3, float64 | 7,614.3 | 1,511.1 | 5.04× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,266.5 | 448.5 | 5.05× faster |
| split | 1,024 elements | 6,183.4 | 1,222.1 | 5.06× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,580.5 | 509.5 | 5.06× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 6,522.5 | 1,286.0 | 5.07× faster |
| 2D vector addition | existing row, tuple as right operand | 755.3 | 148.8 | 5.08× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,097.0 | 216.0 | 5.08× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,817.0 | 1,144.5 | 5.08× faster |
| Output reuse: right shift | 8 × 3, int64 | 840.3 | 165.3 | 5.08× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 6,770.0 | 1,331.5 | 5.08× faster |
| repeat | 1,024 elements | 2,896.3 | 568.4 | 5.10× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 835.6 | 163.8 | 5.10× faster |
| in-place bitwise xor | 1,024 elements | 1,273.0 | 249.0 | 5.11× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 5,954.0 | 1,164.5 | 5.11× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,241.0 | 242.5 | 5.12× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 955.0 | 186.0 | 5.13× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,455.0 | 478.0 | 5.14× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,945.0 | 962.5 | 5.14× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,228.5 | 239.0 | 5.14× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,221.0 | 237.5 | 5.14× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 1,077.5 | 209.5 | 5.14× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 843.1 | 163.9 | 5.14× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,317.0 | 256.0 | 5.14× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 1,250.5 | 243.0 | 5.15× faster |
| in-place bitwise and | 1,024 elements | 1,272.0 | 247.0 | 5.15× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 5,752.5 | 1,115.0 | 5.16× faster |
| zeros like: dtype=bool | 8 elements | 1,034.8 | 200.3 | 5.17× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 6,805.0 | 1,316.0 | 5.17× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,628.0 | 508.0 | 5.17× faster |
| matmul | 3 elements | 843.2 | 162.9 | 5.18× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 8,564.0 | 1,654.0 | 5.18× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 5,745.5 | 1,109.0 | 5.18× faster |
| meshgrid | two 3-element vectors | 10,804.6 | 2,083.2 | 5.19× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,678.5 | 516.0 | 5.19× faster |
| Arguments: prod dtype | 8 × 3, float64 | 2,178.2 | 419.2 | 5.20× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,232.0 | 237.0 | 5.20× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,503.5 | 481.5 | 5.20× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,379.5 | 457.5 | 5.20× faster |
| searchsorted | 3 elements | 870.8 | 167.4 | 5.20× faster |
| split | 3 elements | 5,366.5 | 1,030.6 | 5.21× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 4,353.0 | 835.0 | 5.21× faster |
| sum function: out | 8 × 4 × 3, float64 | 2,700.1 | 517.6 | 5.22× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 5,726.5 | 1,096.5 | 5.22× faster |
| array split | 3 elements | 4,867.1 | 930.7 | 5.23× faster |
| Output reuse: left shift | 8 × 3, int64 | 841.2 | 160.6 | 5.24× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,359.5 | 259.5 | 5.24× faster |
| 2D vector addition | existing row, tuple as left operand | 763.4 | 145.7 | 5.24× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 5,722.5 | 1,091.5 | 5.24× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 4,041.9 | 770.6 | 5.25× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,101.0 | 1,162.5 | 5.25× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,671.5 | 508.5 | 5.25× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,268.0 | 431.5 | 5.26× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,707.0 | 515.0 | 5.26× faster |
| Arguments: array split axis | 8 × 3, float64 | 5,376.8 | 1,022.8 | 5.26× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 4,901.5 | 932.0 | 5.26× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,172.5 | 1,173.5 | 5.26× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,569.0 | 486.0 | 5.29× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 5,735.0 | 1,083.5 | 5.29× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 6,579.0 | 1,242.5 | 5.29× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 1,097.0 | 207.0 | 5.30× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 5,861.0 | 1,105.5 | 5.30× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,143.0 | 969.5 | 5.30× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,355.5 | 255.5 | 5.31× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,004.0 | 1,129.5 | 5.32× faster |
| Arguments: array split axis | 512 × 3, float64 | 5,407.6 | 1,015.9 | 5.32× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,653.5 | 498.0 | 5.33× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 1,258.5 | 236.0 | 5.33× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,648.5 | 496.5 | 5.33× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,892.0 | 1,104.5 | 5.33× faster |
| sinh | 1,024 elements | 13,896.2 | 2,604.5 | 5.34× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,590.5 | 485.5 | 5.34× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,287.0 | 428.0 | 5.34× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,229.0 | 230.0 | 5.34× faster |
| arctan2 | 1,024 elements | 16,754.4 | 3,130.5 | 5.35× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,426.5 | 452.5 | 5.36× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 936.0 | 174.5 | 5.36× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 1,027.5 | 191.5 | 5.37× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,421.5 | 451.0 | 5.37× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 993.5 | 185.0 | 5.37× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 5,691.5 | 1,059.5 | 5.37× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,978.0 | 926.5 | 5.37× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 766.8 | 142.7 | 5.37× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 4,370.5 | 812.5 | 5.38× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 773.9 | 143.8 | 5.38× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 41,281.0 | 7,670.0 | 5.38× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,390.5 | 444.0 | 5.38× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,439.5 | 452.5 | 5.39× faster |
| Output reuse: logical xor | 512 × 3, float64 | 2,245.2 | 416.0 | 5.40× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,504.5 | 464.0 | 5.40× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 5,928.5 | 1,098.0 | 5.40× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,277.0 | 421.5 | 5.40× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 4,349.0 | 803.5 | 5.41× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 9,914.1 | 1,831.4 | 5.41× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,510.5 | 463.5 | 5.42× faster |
| Array method: mean | 1,024 elements | 2,378.0 | 439.0 | 5.42× faster |
| 3D vector addition | existing row, tuple as left operand | 799.8 | 147.6 | 5.42× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 26,083.5 | 4,810.0 | 5.42× faster |
| 3D vector addition | existing row, tuple as right operand | 813.3 | 149.9 | 5.43× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,569.0 | 472.0 | 5.44× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,055.5 | 1,112.0 | 5.45× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,672.5 | 857.5 | 5.45× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 26,316.5 | 4,829.5 | 5.45× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 790.3 | 144.9 | 5.45× faster |
| Output reuse: mean | 512 × 3, float64 | 12,036.0 | 2,205.1 | 5.46× faster |
| argsort | 3 elements, non-monotonic | 1,129.0 | 206.8 | 5.46× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,485.5 | 272.0 | 5.46× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 5,049.5 | 924.5 | 5.46× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,259.5 | 412.5 | 5.48× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,322.0 | 423.5 | 5.48× faster |
| integer operator.matmul | 3 elements, int64 | 790.0 | 144.0 | 5.49× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,752.0 | 865.0 | 5.49× faster |
| 2D vector subtraction | existing row, tuple as left operand | 792.7 | 144.2 | 5.50× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,368.5 | 430.5 | 5.50× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,451.0 | 444.5 | 5.51× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,543.0 | 461.0 | 5.52× faster |
| zeros like: dtype=int | 8 elements | 1,043.0 | 188.9 | 5.52× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 800.6 | 144.8 | 5.53× faster |
| 2D vector subtraction | existing row, tuple as right operand | 776.2 | 140.3 | 5.53× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,338.0 | 422.0 | 5.54× faster |
| Array protocol: repr | 1,024 int64 elements | 30,195.1 | 5,444.2 | 5.55× faster |
| Arguments: sort descending | 512 × 3, float64 | 11,788.1 | 2,122.0 | 5.56× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,720.5 | 489.5 | 5.56× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 9,341.5 | 1,674.5 | 5.58× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 1,331.7 | 238.7 | 5.58× faster |
| Array method: all | 3 elements | 981.7 | 175.6 | 5.59× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 40,889.5 | 7,296.5 | 5.60× faster |
| linspace | 1,024 elements | 5,612.0 | 1,000.7 | 5.61× faster |
| zeros like: dtype=float | 8 elements | 1,054.8 | 188.0 | 5.61× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,926.5 | 877.5 | 5.61× faster |
| zeros like: dtype=bool | 512 elements | 1,124.3 | 200.1 | 5.62× faster |
| 3D vector subtraction | existing row, tuple as left operand | 815.5 | 145.0 | 5.62× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,682.0 | 474.5 | 5.65× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 9,712.0 | 1,716.0 | 5.66× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,411.5 | 248.5 | 5.68× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 774.2 | 136.2 | 5.68× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,547.0 | 448.0 | 5.69× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 5,506.5 | 967.5 | 5.69× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,677.0 | 470.0 | 5.70× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,259.5 | 923.0 | 5.70× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 834.2 | 146.3 | 5.70× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 6,256.0 | 1,095.0 | 5.71× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,411.5 | 247.0 | 5.71× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,549.0 | 446.0 | 5.72× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,677.5 | 468.0 | 5.72× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 4,992.0 | 871.0 | 5.73× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,355.5 | 236.5 | 5.73× faster |
| 3D vector subtraction | existing row, tuple as right operand | 811.2 | 141.5 | 5.73× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 829.0 | 144.6 | 5.73× faster |
| in-place bitwise and | 3 elements | 924.0 | 161.0 | 5.74× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 5,286.5 | 919.0 | 5.75× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,483.0 | 431.0 | 5.76× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,379.0 | 239.0 | 5.77× faster |
| 2D roll | 48 × 64, shifts (1, -1) | 9,034.4 | 1,564.7 | 5.77× faster |
| in-place bitwise xor | 3 elements | 939.0 | 162.5 | 5.78× faster |
| around | 3 elements | 1,025.9 | 177.0 | 5.80× faster |
| Output reuse: sinh | 512 × 3, float64 | 21,154.4 | 3,645.0 | 5.80× faster |
| Output reuse: vecdot | 512 × 3, float64 | 4,818.5 | 827.6 | 5.82× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 806.9 | 138.3 | 5.83× faster |
| in-place mod | 3 elements | 963.0 | 165.0 | 5.84× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,592.0 | 444.0 | 5.84× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,322.0 | 911.5 | 5.84× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 5,826.3 | 992.6 | 5.87× faster |
| interp.periodic | 3 elements | 8,737.6 | 1,485.9 | 5.88× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 6,583.5 | 1,115.5 | 5.90× faster |
| operator.matmul | 3 elements | 774.7 | 131.1 | 5.91× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 2,645.9 | 447.0 | 5.92× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 3,303.0 | 557.0 | 5.93× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 2,635.5 | 441.6 | 5.97× faster |
| Output reuse: hypot | 512 × 3, float64 | 12,701.0 | 2,124.3 | 5.98× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 6,918.5 | 1,154.5 | 5.99× faster |
| isclose | 1,024 elements | 17,151.0 | 2,845.7 | 6.03× faster |
| Arguments: interp period | 8 elements | 9,997.4 | 1,650.6 | 6.06× faster |
| ptp | 3 elements | 1,996.5 | 329.3 | 6.06× faster |
| Arguments: prod dtype | 512 × 3, float64 | 9,772.1 | 1,610.3 | 6.07× faster |
| Output reuse: fabs | 512 × 3, float64 | 2,517.4 | 414.8 | 6.07× faster |
| Output reuse: argmax | 512 × 3, float64 | 4,931.9 | 811.8 | 6.08× faster |
| zeros like: dtype=int | 512 elements | 1,317.7 | 216.8 | 6.08× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,258.5 | 865.0 | 6.08× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 4,135.0 | 677.5 | 6.10× faster |
| zeros like: dtype=float | 512 elements | 1,332.6 | 218.3 | 6.10× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 2,256.0 | 366.5 | 6.16× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 2,906.1 | 471.7 | 6.16× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,115.0 | 828.5 | 6.17× faster |
| inner | 3 elements | 728.2 | 117.9 | 6.18× faster |
| argmax | 3 elements | 929.1 | 149.8 | 6.20× faster |
| hstack | 3 elements | 1,200.8 | 193.6 | 6.20× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 18,258.3 | 2,938.3 | 6.21× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,137.0 | 824.5 | 6.23× faster |
| argmin | 3 elements | 923.0 | 147.8 | 6.24× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 67,681.3 | 10,794.3 | 6.27× faster |
| tile | 1,024 elements | 2,798.5 | 445.8 | 6.28× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 4,326.0 | 688.0 | 6.29× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 1,012.5 | 158.2 | 6.40× faster |
| 2D vector cross product | pre-existing rows | 453.6 | 70.8 | 6.41× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 7,129.5 | 1,108.0 | 6.43× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 4,240.9 | 655.3 | 6.47× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 8,787.9 | 1,356.0 | 6.48× faster |
| ones like | 3 elements | 1,071.1 | 165.2 | 6.48× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,086.5 | 781.5 | 6.51× faster |
| sum | 1,024 elements | 1,551.3 | 237.4 | 6.53× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 68,527.8 | 10,458.4 | 6.55× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 6,981.0 | 1,061.5 | 6.58× faster |
| allclose | 1,024 elements | 19,042.5 | 2,886.5 | 6.60× faster |
| in-place bitwise or | 3 elements | 941.0 | 142.0 | 6.63× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 8,965.0 | 1,352.5 | 6.63× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,896.7 | 286.0 | 6.63× faster |
| in-place left shift | 3 elements | 948.5 | 143.0 | 6.63× faster |
| in-place right shift | 3 elements | 950.0 | 143.0 | 6.64× faster |
| Output reuse: sum | 8 × 3, float64 | 1,844.1 | 277.4 | 6.65× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 9,105.0 | 1,367.0 | 6.66× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 3,905.0 | 586.0 | 6.66× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,291.5 | 342.5 | 6.69× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 9,031.0 | 1,349.5 | 6.69× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 9,138.5 | 1,364.0 | 6.70× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 8,818.5 | 1,311.5 | 6.72× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 8,701.0 | 1,288.5 | 6.75× faster |
| Array method: mean | 3 elements | 2,022.4 | 299.1 | 6.76× faster |
| cumsum | 3 elements | 1,309.5 | 193.4 | 6.77× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 3,959.5 | 583.0 | 6.79× faster |
| mod | 1,024 elements | 8,551.3 | 1,255.5 | 6.81× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 5,406.9 | 791.8 | 6.83× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,510.5 | 367.0 | 6.84× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 8,730.0 | 1,275.0 | 6.85× faster |
| Output reuse: cumsum | 512 × 3, float64 | 8,802.4 | 1,284.9 | 6.85× faster |
| Arguments: clip aliases | 8 × 3, float64 | 2,403.6 | 350.7 | 6.85× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 6,574.3 | 954.1 | 6.89× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,207.0 | 320.0 | 6.90× faster |
| zeros like | 1,024 elements | 1,225.5 | 177.6 | 6.90× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,886.0 | 418.0 | 6.90× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 8,809.0 | 1,268.5 | 6.94× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 4,378.0 | 629.7 | 6.95× faster |
| Output reuse: cumprod | 512 × 3, float64 | 8,887.7 | 1,278.2 | 6.95× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 11,917.0 | 1,713.5 | 6.95× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 7,775.5 | 1,117.0 | 6.96× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 7,775.0 | 1,116.5 | 6.96× faster |
| remainder | 1,024 elements | 8,149.3 | 1,167.9 | 6.98× faster |
| Output reuse: round | 8 × 3, float64 | 1,114.4 | 159.6 | 6.98× faster |
| indices | 2 × 2 | 2,222.6 | 318.2 | 6.98× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,344.5 | 334.0 | 7.02× faster |
| ravel multi index | 1,024 elements | 5,952.4 | 844.9 | 7.05× faster |
| Output reuse: cumsum | 8 × 12, float64, transposed, axis 0 | 1,878.8 | 266.5 | 7.05× faster |
| Output reuse: nanmin across rows | 8 × 33, float64 | 3,428.4 | 484.7 | 7.07× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 61,642.9 | 8,677.3 | 7.10× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,011.5 | 423.5 | 7.11× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,352.0 | 330.5 | 7.12× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 2,449.5 | 343.0 | 7.14× faster |
| Output reuse: amin | 512 × 3, float64 | 19,271.9 | 2,695.4 | 7.15× faster |
| ones | 3 elements | 771.3 | 107.6 | 7.17× faster |
| mean method: out | 8 × 4 × 3, float64 | 4,504.8 | 626.3 | 7.19× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,371.5 | 329.5 | 7.20× faster |
| Output reuse: take | 8 × 3, float64 | 1,531.0 | 212.5 | 7.20× faster |
| Output reuse: nanmax across rows | 8 × 33, float64 | 3,507.2 | 484.5 | 7.24× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,117.5 | 292.5 | 7.24× faster |
| Output reuse: prod | 8 × 3, float64 | 1,774.1 | 242.7 | 7.31× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 17,725.0 | 2,417.5 | 7.33× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,848.5 | 387.5 | 7.35× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,787.5 | 378.5 | 7.36× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 64,256.7 | 8,700.4 | 7.39× faster |
| random.uniform | 3 elements | 1,629.2 | 219.1 | 7.44× faster |
| var | 1,024 elements | 10,072.3 | 1,351.7 | 7.45× faster |
| dot | 3 elements | 519.4 | 69.6 | 7.46× faster |
| round | 3 elements | 1,007.7 | 134.9 | 7.47× faster |
| Arguments: argsort descending | 8 × 3, float64 | 2,007.2 | 268.7 | 7.47× faster |
| unique: return index, return counts, return inverse | 512 elements | 32,826.5 | 4,391.4 | 7.48× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,156.0 | 288.0 | 7.49× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,549.5 | 340.5 | 7.49× faster |
| Output reuse: all | 8 × 3, float64 | 1,804.6 | 240.4 | 7.51× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,678.0 | 356.5 | 7.51× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 3,812.0 | 507.0 | 7.52× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,180.5 | 290.0 | 7.52× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,094.0 | 411.0 | 7.53× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,539.0 | 204.0 | 7.54× faster |
| diagflat | 32 elements | 4,096.2 | 542.5 | 7.55× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,457.5 | 325.0 | 7.56× faster |
| Arguments: argsort descending | 512 × 3, float64 | 12,568.6 | 1,654.8 | 7.60× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,799.0 | 368.5 | 7.60× faster |
| Arguments: unique options | 512 elements | 32,606.8 | 4,288.1 | 7.60× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,670.0 | 350.5 | 7.62× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,681.0 | 351.0 | 7.64× faster |
| Output reuse: cumprod | 8 × 12, float64, packed, axis 0 | 1,943.2 | 253.5 | 7.67× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,298.0 | 299.5 | 7.67× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,491.5 | 324.5 | 7.68× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 28,223.6 | 3,668.7 | 7.69× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 3,174.0 | 412.5 | 7.69× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 4,617.4 | 598.4 | 7.72× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,818.5 | 365.0 | 7.72× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,490.5 | 322.0 | 7.73× faster |
| 3D vector dot product | pre-existing rows | 546.3 | 70.6 | 7.74× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,906.0 | 246.1 | 7.74× faster |
| 2D vector dot product | pre-existing rows | 546.1 | 70.5 | 7.75× faster |
| std | 1,024 elements | 10,711.1 | 1,380.9 | 7.76× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,185.5 | 281.0 | 7.78× faster |
| Output reuse: any | 8 × 3, float64 | 1,851.1 | 237.7 | 7.79× faster |
| Output reuse: amin | 8 × 3, float64 | 2,106.2 | 267.7 | 7.87× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,288.5 | 289.5 | 7.91× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,947.7 | 246.2 | 7.91× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,249.0 | 284.0 | 7.92× faster |
| Output reuse: amax | 8 × 3, float64 | 2,105.8 | 263.5 | 7.99× faster |
| diagflat | 3 elements | 3,561.0 | 445.5 | 7.99× faster |
| Output reuse: logical and | 8 × 3, float64 | 1,755.4 | 218.6 | 8.03× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 21,606.0 | 2,686.5 | 8.04× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,627.0 | 326.5 | 8.05× faster |
| zeros like | 3 elements | 928.5 | 115.2 | 8.06× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,958.0 | 365.5 | 8.09× faster |
| any | 3 elements | 1,796.4 | 221.8 | 8.10× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,549.0 | 313.5 | 8.13× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,397.0 | 294.0 | 8.15× faster |
| Output reuse: nanmax | 512 × 3, float64 | 20,095.8 | 2,462.3 | 8.16× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 8,054.0 | 986.0 | 8.17× faster |
| Output reuse: logical and | 512 × 3, float64 | 3,760.5 | 460.1 | 8.17× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,995.2 | 244.1 | 8.17× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 2,487.5 | 304.0 | 8.18× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,065.0 | 374.5 | 8.18× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,793.0 | 340.5 | 8.20× faster |
| Output reuse: logical xor | 8 × 3, float64 | 1,768.2 | 215.2 | 8.22× faster |
| isneginf | 3 elements | 1,278.9 | 154.6 | 8.27× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 3,018.0 | 364.5 | 8.28× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,190.5 | 385.0 | 8.29× faster |
| mean | 1,024 elements | 2,564.6 | 308.7 | 8.31× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 5,067.5 | 609.0 | 8.32× faster |
| prod | 3 elements | 1,259.5 | 150.8 | 8.35× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 4,985.8 | 596.3 | 8.36× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,335.0 | 279.0 | 8.37× faster |
| clip | 3 elements | 1,866.4 | 222.7 | 8.38× faster |
| Output reuse: amax | 512 × 3, float64 | 19,255.5 | 2,290.6 | 8.41× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,111.5 | 369.0 | 8.43× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,730.5 | 560.5 | 8.44× faster |
| sort | 1,024 elements, non-monotonic, repeated | 20,114.4 | 2,381.3 | 8.45× faster |
| operator.divmod | 1,024 elements | 10,199.3 | 1,207.2 | 8.45× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,368.5 | 280.0 | 8.46× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,740.5 | 322.0 | 8.51× faster |
| Output reuse: nansum | 512 × 3, float64 | 13,336.5 | 1,559.1 | 8.55× faster |
| integer divmod | 1,024 elements, int64 | 10,194.5 | 1,187.4 | 8.59× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,495.3 | 172.7 | 8.66× faster |
| unique with inverse indices | 512 elements, int64, reversed | 29,888.5 | 3,441.5 | 8.68× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,444.0 | 281.0 | 8.70× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,130.0 | 244.5 | 8.71× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,433.5 | 277.5 | 8.77× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,598.5 | 295.5 | 8.79× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,368.5 | 607.0 | 8.84× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,593.0 | 632.0 | 8.85× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,307.0 | 373.5 | 8.85× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 5,069.5 | 571.7 | 8.87× faster |
| unique: return index | 8 elements | 4,913.7 | 554.1 | 8.87× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,594.0 | 292.5 | 8.87× faster |
| Output reuse: isneginf | 8 × 3, float64 | 1,342.4 | 151.0 | 8.89× faster |
| cumprod | 3 elements | 1,299.5 | 145.4 | 8.94× faster |
| Output reuse: cumprod | 512 × 32, float64, packed, axis 0 | 48,420.7 | 5,388.2 | 8.99× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 25,879.0 | 2,877.0 | 9.00× faster |
| mean function: out | 8 × 4 × 3, float64 | 5,139.1 | 570.4 | 9.01× faster |
| Output reuse: logical or | 8 × 3, float64 | 1,727.4 | 191.3 | 9.03× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 2,159.0 | 239.0 | 9.03× faster |
| linalg.det | 3 × 3 | 2,393.3 | 263.5 | 9.08× faster |
| determinant | 3 × 3 | 2,392.0 | 261.6 | 9.14× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,231.0 | 243.5 | 9.16× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,226.5 | 243.0 | 9.16× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,227.0 | 243.0 | 9.16× faster |
| squared length | 3 elements | 589.0 | 64.2 | 9.17× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,635.0 | 287.0 | 9.18× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,100.5 | 337.5 | 9.19× faster |
| 2D vector squared length | pre-existing rows | 588.4 | 63.7 | 9.24× faster |
| 3D vector squared length | pre-existing rows | 592.0 | 64.0 | 9.25× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,621.5 | 280.5 | 9.35× faster |
| linspace: dtype=int64 | 8 samples | 6,074.7 | 647.7 | 9.38× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,059.5 | 326.0 | 9.38× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 2,595.0 | 276.5 | 9.39× faster |
| any | 1,024 elements | 2,090.6 | 222.0 | 9.42× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 15,800.0 | 1,671.5 | 9.45× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 27,449.0 | 2,883.0 | 9.52× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 28,331.0 | 2,971.5 | 9.53× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 15,075.5 | 1,580.0 | 9.54× faster |
| Arguments: index memoryview | 8 × 3, float64 | 1,771.1 | 185.3 | 9.56× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 9,252.8 | 965.6 | 9.58× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 21,552.6 | 2,243.0 | 9.61× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 20,811.0 | 2,161.9 | 9.63× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 15,130.5 | 1,566.0 | 9.66× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 20,944.4 | 2,156.1 | 9.71× faster |
| Output reuse: nanmin | 512 × 3, float64 | 20,121.0 | 2,068.4 | 9.73× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 15,402.0 | 1,582.5 | 9.73× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 5,063.3 | 520.1 | 9.74× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 15,387.0 | 1,576.5 | 9.76× faster |
| Arguments: sort descending | 8 × 3, float64 | 2,637.6 | 268.7 | 9.82× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,411.5 | 245.0 | 9.84× faster |
| Output reuse: cumsum | 8 × 12, float64, reversed, flattened | 2,146.8 | 217.9 | 9.85× faster |
| Output reuse: all | 512 × 3, float64 | 8,801.7 | 885.9 | 9.94× faster |
| linspace: dtype=bool | 8 samples | 5,488.6 | 549.3 | 9.99× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,424.0 | 241.5 | 10.04× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,429.0 | 241.5 | 10.06× faster |
| linspace: dtype=float64 | 8 samples | 5,182.2 | 512.9 | 10.10× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 6,199.6 | 602.0 | 10.30× faster |
| 2D roll | 8 × 12, shifts (1, -1) | 7,460.3 | 723.1 | 10.32× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,477.0 | 239.0 | 10.36× faster |
| isposinf | 3 elements | 1,618.7 | 156.0 | 10.38× faster |
| Output reuse: prod | 512 × 3, float64 | 9,200.7 | 884.8 | 10.40× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 2,000.2 | 191.8 | 10.43× faster |
| linspace: endpoint=False | 8 samples | 4,083.1 | 391.2 | 10.44× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,871.2 | 175.9 | 10.64× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 2,114.6 | 195.7 | 10.81× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 16,254.5 | 1,482.0 | 10.97× faster |
| sum | 3 elements | 1,249.4 | 113.9 | 10.97× faster |
| vector norm: ord=3, axis=0 | 8 elements | 3,862.9 | 349.0 | 11.07× faster |
| amax | 3 elements | 1,240.2 | 111.4 | 11.13× faster |
| Output reuse: nanmax | 8 × 3, float64 | 3,113.6 | 278.2 | 11.19× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 3,903.6 | 345.3 | 11.30× faster |
| amin | 3 elements | 1,252.8 | 110.8 | 11.31× faster |
| Output reuse: nanmin | 8 × 3, float64 | 3,083.7 | 270.5 | 11.40× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,692.9 | 147.9 | 11.45× faster |
| linspace: retstep=True | 8 samples | 4,836.4 | 420.7 | 11.50× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 17,878.4 | 1,537.5 | 11.63× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 6,635.9 | 564.6 | 11.75× faster |
| roll | 1,024 elements | 6,263.7 | 524.8 | 11.94× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 60,829.9 | 5,078.2 | 11.98× faster |
| unique: axis=0, return index | 512 × 2 | 212,666.5 | 17,682.9 | 12.03× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 13,368.5 | 1,106.5 | 12.08× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 3,134.6 | 258.9 | 12.11× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 61,456.2 | 5,036.5 | 12.20× faster |
| Output reuse: ptp | 8 × 3, float64 | 3,335.5 | 273.2 | 12.21× faster |
| mean | 3 elements | 2,228.2 | 181.5 | 12.28× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 61,846.6 | 5,031.6 | 12.29× faster |
| tile | 3 elements | 2,325.7 | 188.9 | 12.31× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,647.0 | 377.0 | 12.33× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 13,224.0 | 1,072.0 | 12.34× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 13,364.5 | 1,072.5 | 12.46× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 63,462.0 | 5,085.4 | 12.48× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 12,962.0 | 1,036.0 | 12.51× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 63,760.1 | 5,072.7 | 12.57× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 64,184.6 | 5,060.1 | 12.68× faster |
| nansum | 1,024 elements, finite/NaN | 6,963.5 | 548.6 | 12.69× faster |
| integer mod | 1,024 elements, int64 | 8,476.4 | 664.8 | 12.75× faster |
| integer remainder | 1,024 elements, int64 | 8,473.2 | 663.2 | 12.78× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 64,499.0 | 5,031.7 | 12.82× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 13,844.5 | 1,075.5 | 12.87× faster |
| 3D vector length (norm) | pre-existing rows | 1,075.4 | 82.8 | 12.99× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,433.0 | 338.5 | 13.10× faster |
| 2D vector length (norm) | pre-existing rows | 1,069.7 | 81.2 | 13.17× faster |
| all | 3 elements | 1,682.7 | 127.7 | 13.18× faster |
| integer floor divide | 1,024 elements, int64 | 8,401.7 | 632.4 | 13.29× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,876.5 | 367.0 | 13.29× faster |
| integer operator.remainder | 1,024 elements, int64 | 8,645.6 | 643.7 | 13.43× faster |
| argwhere | 3 elements | 1,961.9 | 145.8 | 13.46× faster |
| linalg.norm | 3 elements | 1,116.4 | 82.5 | 13.53× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 69,353.5 | 5,111.3 | 13.57× faster |
| Output reuse: ptp | 512 × 3, float64 | 37,073.7 | 2,728.8 | 13.59× faster |
| unique with inverse indices | 512 elements, float64, reversed | 29,613.5 | 2,167.5 | 13.66× faster |
| distance | 3 elements | 1,584.2 | 115.7 | 13.69× faster |
| operator.floordiv | 1,024 elements | 8,390.5 | 609.9 | 13.76× faster |
| unique: axis=0, return counts | 512 × 2 | 202,974.4 | 14,751.2 | 13.76× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 63,333.3 | 4,591.6 | 13.79× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,669.5 | 338.5 | 13.79× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 16,118.9 | 1,166.3 | 13.82× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 14,111.5 | 1,020.5 | 13.83× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 27,839.0 | 2,009.5 | 13.85× faster |
| 2D vector distance | pre-existing rows | 1,594.1 | 115.0 | 13.86× faster |
| 3D vector distance | pre-existing rows | 1,612.8 | 116.3 | 13.87× faster |
| Output reuse: any | 512 × 3, float64 | 7,872.2 | 567.5 | 13.87× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 14,127.0 | 1,017.5 | 13.88× faster |
| 3D vector squared distance | pre-existing rows | 1,018.9 | 72.8 | 14.00× faster |
| squared distance | 3 elements | 1,021.6 | 72.8 | 14.03× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 273,246.7 | 19,392.0 | 14.09× faster |
| random.seed | seed value | 1,376.6 | 97.6 | 14.10× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 64,561.9 | 4,533.8 | 14.24× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 14,315.0 | 1,004.0 | 14.26× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,182.0 | 355.0 | 14.60× faster |
| 2D vector squared distance | pre-existing rows | 1,053.7 | 71.6 | 14.72× faster |
| linspace: array endpoints, axis=1 | 512 samples | 23,158.8 | 1,569.2 | 14.76× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 13,138.6 | 886.7 | 14.82× faster |
| unravel index | 1,024 elements | 15,480.9 | 1,032.7 | 14.99× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 75,059.6 | 5,006.6 | 14.99× faster |
| roll | 3 elements | 5,569.1 | 371.3 | 15.00× faster |
| Output reuse: mean | 8 × 3, float64 | 4,151.3 | 275.7 | 15.06× faster |
| random.randint | 3 elements | 4,176.1 | 275.0 | 15.19× faster |
| normalize | 3 elements | 1,798.2 | 118.0 | 15.24× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 29,110.5 | 1,897.0 | 15.35× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 69,639.2 | 4,520.3 | 15.41× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 29,133.0 | 1,882.0 | 15.48× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 12,709.5 | 815.5 | 15.58× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 12,421.5 | 793.0 | 15.66× faster |
| 3D vector normalization | pre-existing rows | 1,852.9 | 118.1 | 15.69× faster |
| 2D vector normalization | pre-existing rows | 1,830.8 | 116.6 | 15.70× faster |
| Output reuse: logical or | 512 × 3, float64 | 3,157.0 | 197.2 | 16.01× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 3,903.5 | 243.0 | 16.06× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 4,932.5 | 307.0 | 16.07× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,719.0 | 354.0 | 16.16× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 12,637.5 | 774.5 | 16.32× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 12,200.0 | 746.5 | 16.34× faster |
| vector norm: ord=0, axis=0 | 8 elements | 2,750.1 | 168.0 | 16.37× faster |
| Output reuse: var | 8 × 3, float64 | 10,101.8 | 613.0 | 16.48× faster |
| mean method: out | 512 × 4 × 3, float64 | 62,120.9 | 3,725.3 | 16.68× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,996.5 | 357.5 | 16.77× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 4,037.5 | 240.0 | 16.82× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 62,376.2 | 3,683.4 | 16.93× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 13,560.5 | 796.0 | 17.04× faster |
| mean function: out | 512 × 4 × 3, float64 | 62,588.6 | 3,661.4 | 17.09× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,639.5 | 329.5 | 17.12× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 62,473.5 | 3,633.5 | 17.19× faster |
| nanmin | 3 elements, finite/NaN | 2,313.9 | 134.4 | 17.22× faster |
| unique | 1,024 elements | 10,436.3 | 602.1 | 17.33× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 13,699.0 | 786.0 | 17.43× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 3,234.8 | 185.6 | 17.43× faster |
| nanmax | 3 elements, finite/NaN | 2,379.7 | 136.1 | 17.48× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 4,260.0 | 243.0 | 17.53× faster |
| Output reuse: std | 8 × 3, float64 | 10,696.1 | 609.1 | 17.56× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 13,255.0 | 749.5 | 17.69× faster |
| linspace | 3 elements | 4,399.9 | 248.7 | 17.69× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 267,357.1 | 15,103.5 | 17.70× faster |
| linspace: array endpoints, axis=1 | 8 samples | 14,160.4 | 777.2 | 18.22× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,829.0 | 318.0 | 18.33× faster |
| unique: return counts | 8 elements | 9,052.8 | 493.4 | 18.35× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 13,907.5 | 742.0 | 18.74× faster |
| Output reuse: nansum along axis 1 | 8 × 33, float64, finite/NaN | 4,849.7 | 257.4 | 18.84× faster |
| Output reuse: nansum | 8 × 3, float64 | 4,969.5 | 261.7 | 18.99× faster |
| sum function: out | 512 × 4 × 3, float64 | 59,678.7 | 3,104.2 | 19.23× faster |
| Arguments: unique equal nan | 8 elements | 9,135.9 | 459.7 | 19.87× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 11,459.0 | 557.0 | 20.57× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 24,639.0 | 1,179.0 | 20.90× faster |
| Arguments: var ddof | 8 × 3, float64 | 10,755.7 | 514.0 | 20.93× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 11,267.5 | 532.5 | 21.16× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 25,258.5 | 1,174.5 | 21.51× faster |
| Arguments: var correction | 8 × 3, float64 | 10,265.9 | 471.3 | 21.78× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 12,193.0 | 548.5 | 22.23× faster |
| in-place mod | 1,024 elements | 9,179.5 | 400.5 | 22.92× faster |
| Arguments: std ddof | 8 × 3, float64 | 11,317.5 | 479.2 | 23.62× faster |
| unique: return index, return counts, return inverse | 8 elements | 18,935.7 | 795.3 | 23.81× faster |
| Arguments: std correction | 8 × 3, float64 | 10,718.1 | 445.0 | 24.09× faster |
| Array protocol: contains | 3 int64 elements | 1,608.0 | 66.7 | 24.11× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 11,982.5 | 493.5 | 24.28× faster |
| Arguments: var dtype | 8 × 3, float64 | 10,483.3 | 427.0 | 24.55× faster |
| nansum | 3 elements, finite/NaN | 3,407.0 | 138.3 | 24.63× faster |
| Arguments: std dtype | 8 × 3, float64 | 10,896.6 | 435.0 | 25.05× faster |
| Arguments: unique options | 8 elements | 19,121.4 | 754.4 | 25.35× faster |
| unique with inverse indices | 8 elements, int64, reversed | 13,598.5 | 522.5 | 26.03× faster |
| isclose | 3 elements | 13,322.1 | 507.1 | 26.27× faster |
| sum method: out | 512 × 4 × 3, float64 | 58,473.6 | 2,188.7 | 26.72× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 13,338.5 | 499.0 | 26.73× faster |
| unique | 3 elements | 7,536.0 | 278.3 | 27.08× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 58,727.8 | 2,136.4 | 27.49× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 59,983.0 | 2,098.7 | 28.58× faster |
| unique with inverse indices | 8 elements, float64, reversed | 15,166.0 | 514.5 | 29.48× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 15,335.5 | 505.5 | 30.34× faster |
| allclose | 3 elements | 15,089.2 | 350.8 | 43.01× faster |
| std | 3 elements | 8,964.9 | 202.7 | 44.23× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 42,848.1 | 894.1 | 47.92× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 52,995.0 | 1,074.1 | 49.34× faster |
| unique: axis=0, return index | 8 × 2 | 33,127.2 | 648.7 | 51.07× faster |
| var | 3 elements | 8,326.3 | 155.3 | 53.61× faster |
| unique: axis=0, return counts | 8 × 2 | 56,347.4 | 826.9 | 68.14× faster |
| cross | 3 elements | 15,132.1 | 123.8 | 122.23× faster |
| 3D vector cross product | pre-existing rows | 15,177.2 | 123.9 | 122.50× faster |
| Array protocol: repr | 3 int64 elements | 19,747.6 | 103.7 | 190.43× faster |
| coplanar | 4 points | 19,538.7 | 67.2 | 290.75× faster |
| coplanar | 1,024 points | 1,097,186.8 | 1,690.0 | 649.22× faster |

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
