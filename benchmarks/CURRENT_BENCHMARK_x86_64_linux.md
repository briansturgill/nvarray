# nvarray full benchmark (x86_64, linux)

**2026-12-16 00:11 MST** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1939/1997**
Median nvarray vs NumPy: **2.56× faster** · Average nvarray vs NumPy: **4.47× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| right shift **NumPy wins** | 1,024 elements | 734.1 | 1,727.1 | 2.35× slower |
| operator.right shift **NumPy wins** | 1,024 elements | 842.3 | 1,712.2 | 2.03× slower |
| 2D reflected left shift **NumPy wins** | 48 × 64 int64, contiguous, scalar 17 | 1,801.0 | 3,336.5 | 1.85× slower |
| Output reuse: not equal **NumPy wins** | 512 × 3, float64 | 825.2 | 1,351.5 | 1.64× slower |
| Output reuse: logical xor **NumPy wins** | 512 × 3, float64 | 2,058.8 | 3,260.2 | 1.58× slower |
| Output reuse: equal **NumPy wins** | 512 × 3, float64 | 834.2 | 1,178.5 | 1.41× slower |
| 2D reflected right shift **NumPy wins** | 48 × 64 int64, contiguous, scalar 17 | 2,116.5 | 2,794.5 | 1.32× slower |
| Output reuse: divmod **NumPy wins** | 512 × 3, float64 | 14,906.2 | 18,967.4 | 1.27× slower |
| left shift **NumPy wins** | 1,024 elements | 667.6 | 800.8 | 1.20× slower |
| Output reuse: floor divide **NumPy wins** | 512 × 3, float64 | 13,651.1 | 15,925.8 | 1.17× slower |
| Output reuse: logical not **NumPy wins** | 512 × 3, float64 | 1,492.8 | 1,737.3 | 1.16× slower |
| integer equal **NumPy wins** | 1,024 elements, int64 | 576.9 | 665.4 | 1.15× slower |
| Output reuse: less **NumPy wins** | 512 × 3, float64 | 831.2 | 957.5 | 1.15× slower |
| isfinite **NumPy wins** | 1,024 elements | 611.7 | 702.5 | 1.15× slower |
| vecdot **NumPy wins** | 1,024 elements | 830.4 | 940.6 | 1.13× slower |
| Output reuse: greater **NumPy wins** | 512 × 3, float64 | 844.1 | 956.1 | 1.13× slower |
| 2D power with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 25,835.0 | 28,906.0 | 1.12× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 18,392.0 | 20,539.5 | 1.12× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 18,471.0 | 20,602.5 | 1.12× slower |
| sum method: dtype=bool **NumPy wins** | 512 × 4 × 3, float64 | 63,594.1 | 70,158.5 | 1.10× slower |
| 2D power with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 26,082.5 | 28,657.0 | 1.10× slower |
| 2D remainder with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 16,796.0 | 18,451.5 | 1.10× slower |
| Output reuse: maximum **NumPy wins** | 512 × 3, float64 | 1,418.0 | 1,549.3 | 1.09× slower |
| sum function: dtype=bool **NumPy wins** | 512 × 4 × 3, float64 | 64,049.7 | 69,944.0 | 1.09× slower |
| integer not equal **NumPy wins** | 1,024 elements, int64 | 609.5 | 663.4 | 1.09× slower |
| 2D power with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 27,130.0 | 29,261.5 | 1.08× slower |
| 2D mod with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 17,102.0 | 18,424.5 | 1.08× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, int64/float64, reversed inputs, strided output | 19,798.5 | 21,316.0 | 1.08× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 19,620.0 | 20,995.5 | 1.07× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 82.1 | 87.3 | 1.06× slower |
| 2D mod with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 16,995.5 | 18,036.0 | 1.06× slower |
| 2D remainder with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 16,993.0 | 17,989.0 | 1.06× slower |
| Output reuse: remainder **NumPy wins** | 512 × 3, float64 | 12,130.0 | 12,828.6 | 1.06× slower |
| asarray **NumPy wins** | 1,024 elements | 81.9 | 86.5 | 1.06× slower |
| 2D mod with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 17,942.0 | 18,940.5 | 1.06× slower |
| 2D remainder with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 17,914.0 | 18,890.5 | 1.05× slower |
| 2D power with broadcast output **NumPy wins** | 512 × 3, int64/float64, reversed inputs, strided output | 27,442.0 | 28,888.0 | 1.05× slower |
| asarray **NumPy wins** | 3 elements | 82.5 | 86.6 | 1.05× slower |
| Output reuse: log **NumPy wins** | 8 × 3, float64 | 528.8 | 553.4 | 1.05× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 82.9 | 86.7 | 1.05× slower |
| Output reuse: exp **NumPy wins** | 8 × 3, float64 | 518.3 | 541.8 | 1.05× slower |
| 2D log finite-domain **NumPy wins** | 48 × 64, float64, reversed | 17,664.5 | 18,458.5 | 1.04× slower |
| unique **NumPy wins** | 1,024 elements | 10,153.5 | 10,597.0 | 1.04× slower |
| operator.left shift **NumPy wins** | 1,024 elements | 757.5 | 788.7 | 1.04× slower |
| integer operator.equal **NumPy wins** | 1,024 elements, int64 | 634.5 | 656.4 | 1.03× slower |
| divmod **NumPy wins** | 1,024 elements | 10,222.1 | 10,522.5 | 1.03× slower |
| logical not **NumPy wins** | 1,024 elements | 1,066.4 | 1,097.6 | 1.03× slower |
| Output reuse: arctan **NumPy wins** | 8 × 3, float64 | 522.1 | 534.0 | 1.02× slower |
| mean method: dtype=bool **NumPy wins** | 512 × 4 × 3, float64 | 68,286.2 | 69,723.7 | 1.02× slower |
| integer less **NumPy wins** | 1,024 elements, int64 | 651.9 | 663.7 | 1.02× slower |
| integer abs **NumPy wins** | 1,024 elements, int64 | 616.8 | 627.6 | 1.02× slower |
| integer absolute **NumPy wins** | 1,024 elements, int64 | 616.8 | 627.4 | 1.02× slower |
| 2D mod with broadcast output **NumPy wins** | 512 × 3, int64/float64, reversed inputs, strided output | 18,351.0 | 18,602.0 | 1.01× slower |
| integer less equal **NumPy wins** | 1,024 elements, int64 | 656.4 | 662.7 | 1.01× slower |
| 2D remainder with broadcast output **NumPy wins** | 512 × 3, int64/float64, reversed inputs, strided output | 18,345.0 | 18,475.0 | 1.01× slower |
| Array protocol: len **NumPy wins** | 1,024 int64 elements | 46.8 | 47.1 | 1.01× slower |
| Output reuse: isinf **NumPy wins** | 512 × 3, float64 | 661.1 | 664.3 | 1.00× slower |
| Array protocol: len | 3 int64 elements | 47.1 | 47.1 | same speed |
| Output reuse: arcsin | 8 × 3, float64 | 524.7 | 523.3 | 1.00× faster |
| Output reuse: minimum | 512 × 3, float64 | 1,413.7 | 1,407.8 | 1.00× faster |
| integer greater | 1,024 elements, int64 | 667.0 | 663.8 | 1.00× faster |
| integer operator.not equal | 1,024 elements, int64 | 660.9 | 655.2 | 1.01× faster |
| power | 1,024 elements | 16,702.6 | 16,443.1 | 1.02× faster |
| pow | 1,024 elements | 16,684.0 | 16,404.2 | 1.02× faster |
| Arguments: round decimals | 512 × 3, float64 | 3,890.3 | 3,820.6 | 1.02× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 22,615.3 | 22,118.3 | 1.02× faster |
| Output reuse: power | 512 × 3, float64 | 25,122.7 | 24,535.3 | 1.02× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 28,316.0 | 27,420.0 | 1.03× faster |
| Array method: tobytes | 1,024 elements | 213.7 | 206.4 | 1.04× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 70,825.7 | 68,264.8 | 1.04× faster |
| Output reuse: log2 | 8 × 3, float64 | 550.6 | 529.3 | 1.04× faster |
| Output reuse: log1p | 8 × 3, float64 | 563.5 | 541.2 | 1.04× faster |
| integer operator.greater equal | 1,024 elements, int64 | 708.6 | 680.2 | 1.04× faster |
| Output reuse: expm1 | 8 × 3, float64 | 553.2 | 528.7 | 1.05× faster |
| floor divide | 1,024 elements | 9,026.0 | 8,622.9 | 1.05× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 63,400.7 | 60,388.9 | 1.05× faster |
| add | 1,024 elements | 730.9 | 694.9 | 1.05× faster |
| integer greater equal | 1,024 elements, int64 | 862.7 | 816.1 | 1.06× faster |
| Output reuse: trunc | 512 × 3, float64 | 768.3 | 726.4 | 1.06× faster |
| normalize | 1,024 elements | 2,566.3 | 2,419.8 | 1.06× faster |
| Array method: tolist | 1,024 elements | 13,892.9 | 12,974.5 | 1.07× faster |
| integer operator.greater | 1,024 elements, int64 | 702.4 | 655.6 | 1.07× faster |
| integer operator.less | 1,024 elements, int64 | 705.5 | 655.9 | 1.08× faster |
| power | 3 elements | 417.5 | 387.7 | 1.08× faster |
| bincount | 1,024 elements | 1,297.4 | 1,203.2 | 1.08× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 21,560.0 | 19,986.5 | 1.08× faster |
| integer operator.less equal | 1,024 elements, int64 | 710.0 | 657.3 | 1.08× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 3,783.0 | 3,502.0 | 1.08× faster |
| integer operator.absolute | 1,024 elements, int64 | 671.5 | 619.8 | 1.08× faster |
| linalg.norm | 1,024 elements | 1,135.2 | 1,047.0 | 1.08× faster |
| Output reuse: greater equal | 512 × 3, float64 | 831.9 | 766.1 | 1.09× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 8,356.0 | 7,695.0 | 1.09× faster |
| Output reuse: less equal | 512 × 3, float64 | 836.0 | 768.9 | 1.09× faster |
| integer remainder | 1,024 elements, int64 | 8,355.9 | 7,662.3 | 1.09× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 3,604.0 | 3,304.0 | 1.09× faster |
| in-place mod | 1,024 elements | 9,031.5 | 8,274.0 | 1.09× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 18,117.0 | 16,588.4 | 1.09× faster |
| trunc | 1,024 elements | 642.2 | 586.8 | 1.09× faster |
| integer operator.remainder | 1,024 elements, int64 | 8,400.9 | 7,644.1 | 1.10× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 2,731.9 | 2,484.1 | 1.10× faster |
| Output reuse: isnan | 512 × 3, float64 | 641.1 | 582.9 | 1.10× faster |
| pow | 3 elements | 418.8 | 380.2 | 1.10× faster |
| Arguments: asarray copy | 8 × 3, float64 | 136.3 | 123.7 | 1.10× faster |
| integer mod | 1,024 elements, int64 | 8,456.2 | 7,661.8 | 1.10× faster |
| Array protocol: reversed | 3 int64 elements | 287.4 | 260.4 | 1.10× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,564.5 | 3,216.5 | 1.11× faster |
| bitwise invert | 1,024 elements | 560.8 | 505.4 | 1.11× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 8,312.5 | 7,469.0 | 1.11× faster |
| Array method: tolist | 3 elements | 126.8 | 113.8 | 1.11× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,608.5 | 3,232.5 | 1.12× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 138.2 | 123.4 | 1.12× faster |
| vector norm: ord=2, axis=0 | 512 elements | 2,342.4 | 2,090.4 | 1.12× faster |
| mod | 1,024 elements | 8,116.3 | 7,223.2 | 1.12× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 2,444.4 | 2,173.8 | 1.12× faster |
| remainder | 1,024 elements | 8,107.9 | 7,207.9 | 1.12× faster |
| Arguments: asarray copy | 512 × 3, float64 | 136.4 | 121.2 | 1.13× faster |
| 2D vector unary plus | pre-existing rows | 377.4 | 334.5 | 1.13× faster |
| Arguments: array copy | 512 × 3, float64 | 139.0 | 122.8 | 1.13× faster |
| Arguments: array copy | 8 × 3, float64 | 138.7 | 122.5 | 1.13× faster |
| fmin.different | 1,024 elements | 687.2 | 606.1 | 1.13× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 873.0 | 769.0 | 1.14× faster |
| Output reuse: signbit | 512 × 3, float64 | 594.9 | 522.1 | 1.14× faster |
| invert | 1,024 elements | 577.0 | 505.5 | 1.14× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,689.0 | 1,478.5 | 1.14× faster |
| Array method: transpose | 1,024 elements | 236.5 | 207.0 | 1.14× faster |
| fmin | 1,024 elements | 750.8 | 656.7 | 1.14× faster |
| Output reuse: degrees | 8 × 3, float64 | 397.0 | 346.2 | 1.15× faster |
| Array method: tolist.rows | 3 × 3 float64 | 174.3 | 151.7 | 1.15× faster |
| logical and | 1,024 elements | 1,593.1 | 1,385.9 | 1.15× faster |
| integer operator.multiply | 1,024 elements, int64 | 836.5 | 727.5 | 1.15× faster |
| Array method: transpose | 3 elements | 236.7 | 205.7 | 1.15× faster |
| Output reuse: log10 | 8 × 3, float64 | 616.7 | 534.2 | 1.15× faster |
| 3D vector unary plus | pre-existing rows | 376.6 | 325.3 | 1.16× faster |
| mod | 3 elements | 401.4 | 345.6 | 1.16× faster |
| around.decimals | 1,024 elements | 3,637.2 | 3,131.1 | 1.16× faster |
| remainder | 3 elements | 401.8 | 345.6 | 1.16× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,566.0 | 3,065.5 | 1.16× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 3,463.0 | 2,970.5 | 1.17× faster |
| Output reuse: sqrt | 512 × 3, float64 | 1,576.9 | 1,349.0 | 1.17× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,675.0 | 3,140.5 | 1.17× faster |
| minimum | 1,024 elements | 678.9 | 577.9 | 1.17× faster |
| round.decimals | 1,024 elements | 3,658.9 | 3,114.5 | 1.17× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 6,120.5 | 5,204.0 | 1.18× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 880.0 | 747.0 | 1.18× faster |
| isinf | 1,024 elements | 591.3 | 501.2 | 1.18× faster |
| maximum | 1,024 elements | 680.7 | 574.3 | 1.19× faster |
| bitwise not | 1,024 elements | 599.8 | 505.4 | 1.19× faster |
| bitwise and | 1,024 elements | 640.0 | 538.8 | 1.19× faster |
| not equal | 1,024 elements | 535.2 | 450.5 | 1.19× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 4,367.0 | 3,663.5 | 1.19× faster |
| floor divide | 3 elements | 399.9 | 334.9 | 1.19× faster |
| in-place power | 1,024 elements | 772.0 | 644.5 | 1.20× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 783.3 | 653.7 | 1.20× faster |
| interp | 1,024 elements | 7,286.1 | 6,072.8 | 1.20× faster |
| trunc | 3 elements | 373.4 | 310.6 | 1.20× faster |
| greater equal | 1,024 elements | 541.0 | 449.8 | 1.20× faster |
| less equal | 1,024 elements | 537.4 | 446.4 | 1.20× faster |
| operator.divmod | 1,024 elements | 10,132.7 | 8,373.5 | 1.21× faster |
| integer divmod | 1,024 elements, int64 | 10,139.3 | 8,330.4 | 1.22× faster |
| logical xor | 1,024 elements | 1,593.2 | 1,308.0 | 1.22× faster |
| less | 1,024 elements | 555.9 | 456.2 | 1.22× faster |
| square | 3 elements | 370.6 | 303.9 | 1.22× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,606.0 | 2,945.5 | 1.22× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 6,221.5 | 5,074.0 | 1.23× faster |
| Array method: tobytes | 3 elements | 106.8 | 86.6 | 1.23× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 3,307.5 | 2,678.0 | 1.24× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 501.8 | 405.5 | 1.24× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 2,265.0 | 1,826.3 | 1.24× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 2,206.2 | 1,774.4 | 1.24× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,560.0 | 2,860.5 | 1.24× faster |
| integer maximum | 1,024 elements, int64 | 632.5 | 507.2 | 1.25× faster |
| equal | 1,024 elements | 566.8 | 453.1 | 1.25× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 8,393.0 | 6,683.0 | 1.26× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,511.0 | 2,790.0 | 1.26× faster |
| fmax | 1,024 elements | 785.4 | 623.4 | 1.26× faster |
| Array method: astype | 1,024 elements | 808.4 | 641.6 | 1.26× faster |
| integer operator.invert | 1,024 elements, int64 | 633.5 | 502.7 | 1.26× faster |
| take | 1,024 elements | 2,269.0 | 1,798.4 | 1.26× faster |
| Arguments: astype dtype | 512 × 3, float64 | 1,056.8 | 833.9 | 1.27× faster |
| Output reuse: trunc | 8 × 3, float64 | 389.0 | 306.9 | 1.27× faster |
| Output reuse: square | 8 × 3, float64 | 389.8 | 307.5 | 1.27× faster |
| subtract | 1,024 elements | 667.6 | 526.5 | 1.27× faster |
| Output reuse: sign | 512 × 3, float64 | 1,625.4 | 1,278.4 | 1.27× faster |
| greater | 1,024 elements | 574.6 | 451.3 | 1.27× faster |
| count nonzero | 1,024 elements | 775.3 | 608.3 | 1.27× faster |
| Arguments: bincount weights | 512 elements | 1,040.1 | 815.8 | 1.27× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 64,912.0 | 50,903.6 | 1.28× faster |
| multiply | 1,024 elements | 726.1 | 569.4 | 1.28× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,799.0 | 2,977.5 | 1.28× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 3,170.5 | 2,483.6 | 1.28× faster |
| Output reuse: hypot | 512 × 3, float64 | 12,542.8 | 9,816.9 | 1.28× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 1,374.5 | 1,070.6 | 1.28× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 8,306.0 | 6,452.5 | 1.29× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 58,212.3 | 45,221.9 | 1.29× faster |
| isnan | 1,024 elements | 565.1 | 438.3 | 1.29× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,537.5 | 3,517.0 | 1.29× faster |
| Output reuse: ceil | 512 × 3, float64 | 764.7 | 590.8 | 1.29× faster |
| vector norm: ord=3, axis=0 | 512 elements | 12,768.7 | 9,842.0 | 1.30× faster |
| integer add | 1,024 elements, int64 | 691.8 | 529.5 | 1.31× faster |
| true divide | 1,024 elements | 940.4 | 719.3 | 1.31× faster |
| Output reuse: divmod | 8 × 3, float64 | 1,341.0 | 1,025.7 | 1.31× faster |
| Output reuse: floor | 512 × 3, float64 | 770.3 | 587.9 | 1.31× faster |
| Output reuse: rint | 512 × 3, float64 | 769.5 | 586.4 | 1.31× faster |
| result type | 3 elements | 192.0 | 146.0 | 1.32× faster |
| square | 1,024 elements | 634.2 | 482.0 | 1.32× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 902.5 | 685.5 | 1.32× faster |
| Output reuse: square | 512 × 3, float64 | 769.2 | 583.5 | 1.32× faster |
| signbit | 1,024 elements | 532.0 | 402.2 | 1.32× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 1,247.7 | 943.1 | 1.32× faster |
| Arguments: take clip | 512 × 3, float64 | 2,415.3 | 1,824.7 | 1.32× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 12,687.8 | 9,582.0 | 1.32× faster |
| Output reuse: round | 512 × 3, float64 | 1,400.3 | 1,055.8 | 1.33× faster |
| integer multiply | 1,024 elements, int64 | 705.3 | 528.5 | 1.33× faster |
| Array method: reshape | 1,024 elements | 208.2 | 155.6 | 1.34× faster |
| Arguments: astype copy | 8 × 3, float64 | 156.3 | 116.6 | 1.34× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,754.0 | 2,796.5 | 1.34× faster |
| Arguments: astype copy | 512 × 3, float64 | 156.5 | 116.1 | 1.35× faster |
| sqrt | 1,024 elements | 1,150.7 | 853.2 | 1.35× faster |
| Arguments: astype dtype | 8 × 3, float64 | 368.8 | 273.3 | 1.35× faster |
| integer true divide | 1,024 elements, int64 | 2,420.4 | 1,790.7 | 1.35× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 8,371.5 | 6,186.5 | 1.35× faster |
| Output reuse: arccos | 8 × 3, float64 | 530.2 | 391.6 | 1.35× faster |
| integer divide | 1,024 elements, int64 | 2,437.0 | 1,795.6 | 1.36× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 3,984.0 | 2,931.5 | 1.36× faster |
| rint | 1,024 elements | 628.3 | 461.3 | 1.36× faster |
| squeeze | 1 × 3 | 279.2 | 204.5 | 1.37× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 3,761.5 | 2,752.0 | 1.37× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 727.7 | 532.1 | 1.37× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,876.5 | 2,833.5 | 1.37× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 8,413.5 | 6,136.5 | 1.37× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 1,526.0 | 1,107.5 | 1.38× faster |
| Output reuse: divide | 512 × 3, float64 | 1,477.3 | 1,070.7 | 1.38× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,869.9 | 1,353.6 | 1.38× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 21,946.0 | 15,882.0 | 1.38× faster |
| repeat | 1,024 elements | 2,810.2 | 2,029.3 | 1.38× faster |
| Output reuse: sinh | 8 × 3, float64 | 728.5 | 525.7 | 1.39× faster |
| integer floor divide | 1,024 elements, int64 | 8,304.3 | 5,992.2 | 1.39× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 928.0 | 669.0 | 1.39× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,599.5 | 1,151.5 | 1.39× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 21,745.0 | 15,647.5 | 1.39× faster |
| hypot | 1,024 elements | 9,151.5 | 6,577.3 | 1.39× faster |
| integer operator.true divide | 1,024 elements, int64 | 2,478.8 | 1,781.1 | 1.39× faster |
| Output reuse: cos | 8 × 3, float64 | 529.1 | 380.1 | 1.39× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 21,270.5 | 15,278.0 | 1.39× faster |
| operator.floordiv | 1,024 elements | 8,338.2 | 5,977.8 | 1.39× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 8,937.0 | 6,402.0 | 1.40× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 1,192.3 | 853.4 | 1.40× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,555.0 | 1,112.5 | 1.40× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,406.0 | 3,149.0 | 1.40× faster |
| Output reuse: abs | 512 × 3, float64 | 765.5 | 546.9 | 1.40× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,407.0 | 1,004.5 | 1.40× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 523.5 | 373.0 | 1.40× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 8,811.5 | 6,269.0 | 1.41× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,530.0 | 3,206.0 | 1.41× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 1,196.4 | 844.9 | 1.42× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 5,151.9 | 3,636.0 | 1.42× faster |
| Output reuse: tan | 8 × 3, float64 | 549.8 | 387.9 | 1.42× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 21,322.0 | 15,040.5 | 1.42× faster |
| floor | 1,024 elements | 598.4 | 422.0 | 1.42× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 1,005.0 | 708.0 | 1.42× faster |
| Array method: prod | 1,024 elements | 1,710.3 | 1,204.8 | 1.42× faster |
| integer operator.add | 1,024 elements, int64 | 739.6 | 520.1 | 1.42× faster |
| sign | 1,024 elements | 1,205.4 | 846.5 | 1.42× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 1,481.1 | 1,038.2 | 1.43× faster |
| Output reuse: vecdot | 512 × 3, float64 | 4,684.1 | 3,282.0 | 1.43× faster |
| ceil | 1,024 elements | 601.6 | 421.0 | 1.43× faster |
| Array method: ravel | 3 elements | 140.4 | 97.7 | 1.44× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 4,184.5 | 2,911.0 | 1.44× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 21,019.0 | 14,615.0 | 1.44× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 4,141.5 | 2,877.0 | 1.44× faster |
| Array method: ravel | 1,024 elements | 140.1 | 97.2 | 1.44× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 25,015.6 | 17,336.6 | 1.44× faster |
| Arguments: take clip | 8 × 3, float64 | 986.0 | 683.0 | 1.44× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 844.3 | 584.1 | 1.45× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 1,084.0 | 749.0 | 1.45× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,241.0 | 855.0 | 1.45× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 3,605.5 | 2,482.0 | 1.45× faster |
| atleast 1d | 3 elements | 244.3 | 167.9 | 1.46× faster |
| negative | 1,024 elements | 556.4 | 382.2 | 1.46× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 966.5 | 663.5 | 1.46× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,619.5 | 2,483.5 | 1.46× faster |
| Output reuse: right shift | 512 × 3, int64 | 1,238.7 | 847.6 | 1.46× faster |
| atleast 1d | 1,024 elements | 244.2 | 167.0 | 1.46× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,422.5 | 972.5 | 1.46× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,369.0 | 935.5 | 1.46× faster |
| float64 | scalar 3 | 132.7 | 90.6 | 1.46× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 25,342.9 | 17,290.4 | 1.47× faster |
| Output reuse: sin | 8 × 3, float64 | 551.8 | 376.4 | 1.47× faster |
| Output reuse: floor divide | 8 × 3, float64 | 854.0 | 582.4 | 1.47× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,387.0 | 945.5 | 1.47× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 4,168.0 | 2,838.0 | 1.47× faster |
| integer minimum | 1,024 elements, int64 | 1,165.3 | 792.8 | 1.47× faster |
| sqrt out | 512 elements | 774.3 | 526.6 | 1.47× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 4,740.5 | 3,219.5 | 1.47× faster |
| float64 | scalar 1,024 | 132.6 | 89.7 | 1.48× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 25,957.5 | 17,523.8 | 1.48× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,637.0 | 1,105.0 | 1.48× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 20,804.5 | 14,026.5 | 1.48× faster |
| fromiter | 1,024 elements | 19,899.8 | 13,409.0 | 1.48× faster |
| flip | 3 elements | 410.0 | 276.1 | 1.48× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,363.5 | 913.5 | 1.49× faster |
| Output reuse: subtract | 512 × 3, float64 | 1,034.8 | 693.1 | 1.49× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,819.0 | 2,557.0 | 1.49× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,465.5 | 980.0 | 1.50× faster |
| integer negative | 1,024 elements, int64 | 508.5 | 340.0 | 1.50× faster |
| frombuffer.writable | 3 elements | 248.0 | 165.3 | 1.50× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,170.0 | 2,112.5 | 1.50× faster |
| Output reuse: power | 8 × 3, float64 | 1,049.0 | 698.8 | 1.50× faster |
| frombuffer.writable | 1,024 elements | 248.0 | 165.2 | 1.50× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 21,182.0 | 14,109.0 | 1.50× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,478.5 | 983.5 | 1.50× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,839.5 | 2,550.0 | 1.51× faster |
| Array method: reshape | 3 elements | 207.7 | 137.9 | 1.51× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 22,094.0 | 14,636.0 | 1.51× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 1,656.5 | 1,095.5 | 1.51× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 1,142.6 | 754.9 | 1.51× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,093.0 | 2,039.0 | 1.52× faster |
| Arguments: fromiter count | 512 Python integers | 10,280.0 | 6,766.3 | 1.52× faster |
| abs | 1,024 elements | 576.0 | 378.5 | 1.52× faster |
| frombuffer | 1,024 elements | 248.4 | 163.1 | 1.52× faster |
| Arguments: take wrap | 8 × 3, float64 | 993.2 | 651.3 | 1.52× faster |
| iterable | 3 elements | 127.3 | 83.3 | 1.53× faster |
| concatenate | 1,024 elements | 1,026.9 | 671.4 | 1.53× faster |
| Output reuse: logical and | 512 × 3, float64 | 3,596.5 | 2,342.7 | 1.54× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,402.5 | 913.0 | 1.54× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,445.0 | 940.0 | 1.54× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 3,965.0 | 2,572.0 | 1.54× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,848.0 | 3,133.0 | 1.55× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,761.0 | 3,075.0 | 1.55× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,160.5 | 749.0 | 1.55× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,393.0 | 2,827.0 | 1.55× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,510.0 | 2,899.0 | 1.56× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 4,923.5 | 3,164.5 | 1.56× faster |
| iterable | 1,024 elements | 129.2 | 83.0 | 1.56× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,422.0 | 913.0 | 1.56× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,034.0 | 2,585.5 | 1.56× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,442.0 | 922.5 | 1.56× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 1,819.5 | 1,164.0 | 1.56× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,143.5 | 731.5 | 1.56× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,441.0 | 921.5 | 1.56× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,032.5 | 2,571.5 | 1.57× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,433.0 | 913.0 | 1.57× faster |
| divide | 1,024 elements | 1,301.3 | 827.8 | 1.57× faster |
| zeros | 1,024 elements | 284.7 | 181.1 | 1.57× faster |
| absolute | 1,024 elements | 595.7 | 378.4 | 1.57× faster |
| Arguments: stack axis | 512 × 3, float64 | 5,393.7 | 3,426.1 | 1.57× faster |
| Output reuse: isfinite | 512 × 3, float64 | 684.9 | 434.8 | 1.58× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,154.0 | 732.5 | 1.58× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 18,265.0 | 11,576.0 | 1.58× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 17,674.0 | 11,192.5 | 1.58× faster |
| concatenate | 3 elements | 606.9 | 383.8 | 1.58× faster |
| flip | 1,024 elements | 408.4 | 258.2 | 1.58× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,498.0 | 2,843.5 | 1.58× faster |
| Output reuse: negative | 512 × 3, float64 | 707.1 | 446.9 | 1.58× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,251.5 | 2,053.0 | 1.58× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 18,715.5 | 11,802.5 | 1.59× faster |
| Output reuse: logical not | 8 × 3, float64 | 404.0 | 254.6 | 1.59× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,180.5 | 2,628.5 | 1.59× faster |
| Output reuse: remainder | 8 × 3, float64 | 825.1 | 517.7 | 1.59× faster |
| divide | 3 elements | 358.1 | 224.2 | 1.60× faster |
| Arguments: transpose axes | 8 × 3, float64 | 477.7 | 299.0 | 1.60× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 17,679.0 | 11,065.5 | 1.60× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,184.0 | 740.0 | 1.60× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,158.0 | 723.0 | 1.60× faster |
| Output reuse: invert | 512 × 3, int64 | 704.6 | 437.8 | 1.61× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 19,346.0 | 12,011.0 | 1.61× faster |
| nvarray | 3 elements | 170.1 | 105.2 | 1.62× faster |
| Arguments: empty like shape | 8 × 3, float64 | 390.5 | 241.4 | 1.62× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,583.0 | 2,829.0 | 1.62× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,039.0 | 640.5 | 1.62× faster |
| Arguments: transpose axes | 512 × 3, float64 | 485.1 | 299.0 | 1.62× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,195.5 | 736.5 | 1.62× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,179.0 | 725.5 | 1.63× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 7,976.0 | 4,903.5 | 1.63× faster |
| empty | 3 elements | 167.3 | 102.7 | 1.63× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 19,982.0 | 12,258.5 | 1.63× faster |
| log | 1,024 elements | 6,070.7 | 3,713.4 | 1.63× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,218.5 | 744.0 | 1.64× faster |
| frombuffer | 3 elements | 267.3 | 163.2 | 1.64× faster |
| Array protocol: unpickle | 1,024 int64 elements | 3,282.4 | 2,002.4 | 1.64× faster |
| interp.periodic | 1,024 elements | 38,078.8 | 23,178.8 | 1.64× faster |
| diagonal | 1 × 3 | 604.6 | 366.8 | 1.65× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 19,467.0 | 11,806.0 | 1.65× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 1,109.9 | 671.9 | 1.65× faster |
| zeros | 3 elements | 170.7 | 103.3 | 1.65× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 7,758.0 | 4,691.0 | 1.65× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 19,201.0 | 11,606.0 | 1.65× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 6,778.5 | 4,089.0 | 1.66× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,171.0 | 706.0 | 1.66× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 8,467.5 | 5,101.5 | 1.66× faster |
| Arguments: fromiter count | 8 Python integers | 714.4 | 430.3 | 1.66× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,238.0 | 745.0 | 1.66× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,202.5 | 723.5 | 1.66× faster |
| Output reuse: log | 512 × 3, float64 | 8,808.0 | 5,294.5 | 1.66× faster |
| ndim | 1,024 elements | 178.8 | 107.3 | 1.67× faster |
| logical or | 1,024 elements | 1,594.7 | 956.3 | 1.67× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 6,826.5 | 4,092.0 | 1.67× faster |
| 3D vector subtraction | pre-existing rows | 415.3 | 248.8 | 1.67× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 8,397.0 | 5,030.0 | 1.67× faster |
| ndim | 3 elements | 179.5 | 107.3 | 1.67× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,267.0 | 756.0 | 1.68× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 3,381.0 | 2,017.0 | 1.68× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,205.0 | 717.5 | 1.68× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 17,175.5 | 10,225.5 | 1.68× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,397.0 | 2,020.0 | 1.68× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 4,321.5 | 2,565.5 | 1.68× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 5,525.5 | 3,278.0 | 1.69× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,269.0 | 752.0 | 1.69× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 931.5 | 549.5 | 1.70× faster |
| where(condition): 1d | 8 elements | 375.0 | 220.8 | 1.70× faster |
| copysign | 1,024 elements | 1,249.4 | 734.7 | 1.70× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 6,332.5 | 3,722.5 | 1.70× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,657.0 | 973.5 | 1.70× faster |
| Arguments: round decimals | 8 × 3, float64 | 2,218.4 | 1,300.0 | 1.71× faster |
| Arguments: stack dtype | 512 × 3, float64 | 3,662.0 | 2,145.2 | 1.71× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,547.5 | 2,072.5 | 1.71× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 155,211.0 | 90,452.0 | 1.72× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 1,052.0 | 612.0 | 1.72× faster |
| array | 3 elements | 319.2 | 185.6 | 1.72× faster |
| Output reuse: multiply | 512 × 3, float64 | 1,031.2 | 599.3 | 1.72× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,834.0 | 1,646.5 | 1.72× faster |
| Output reuse: add | 512 × 3, float64 | 1,046.4 | 607.9 | 1.72× faster |
| copysign | 3 elements | 396.0 | 230.0 | 1.72× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,882.5 | 2,831.0 | 1.72× faster |
| Output reuse: take | 8 × 3, float64 | 1,474.7 | 854.8 | 1.73× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 5,547.5 | 3,215.5 | 1.73× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 25,216.5 | 14,599.0 | 1.73× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 1,095.5 | 633.9 | 1.73× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,957.5 | 2,868.0 | 1.73× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,280.5 | 740.5 | 1.73× faster |
| random.rand | 1,024 elements | 6,161.2 | 3,558.1 | 1.73× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,214.5 | 701.0 | 1.73× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,778.0 | 2,754.0 | 1.73× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 1,151.5 | 663.2 | 1.74× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,274.0 | 733.5 | 1.74× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,225.0 | 705.0 | 1.74× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,244.0 | 715.5 | 1.74× faster |
| diagonal | 32 × 32 | 634.1 | 364.6 | 1.74× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,250.0 | 717.5 | 1.74× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 3,835.0 | 2,198.5 | 1.74× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 22,331.5 | 12,790.5 | 1.75× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,042.5 | 597.0 | 1.75× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,134.0 | 2,937.0 | 1.75× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,253.5 | 716.5 | 1.75× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,266.5 | 723.0 | 1.75× faster |
| Arguments: take wrap | 512 × 3, float64 | 3,160.1 | 1,803.3 | 1.75× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 22,539.0 | 12,855.0 | 1.75× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,535.0 | 2,584.0 | 1.76× faster |
| exp | 1,024 elements | 6,016.8 | 3,423.4 | 1.76× faster |
| in-place floor divide | 1,024 elements | 2,056.5 | 1,170.0 | 1.76× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,438.0 | 2,520.0 | 1.76× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,586.0 | 2,603.5 | 1.76× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 3,818.5 | 2,167.5 | 1.76× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,226.5 | 695.5 | 1.76× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,195.5 | 2,944.5 | 1.76× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 1,014.0 | 574.5 | 1.77× faster |
| Array method: min | 1,024 elements | 717.0 | 406.1 | 1.77× faster |
| add | 3 elements | 370.2 | 209.6 | 1.77× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 24,593.5 | 13,900.0 | 1.77× faster |
| rint | 3 elements | 360.8 | 203.7 | 1.77× faster |
| Output reuse: exp | 512 × 3, float64 | 8,652.4 | 4,884.1 | 1.77× faster |
| indices | 32 × 32 | 3,263.5 | 1,841.3 | 1.77× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,052.0 | 593.5 | 1.77× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 16,913.5 | 9,529.5 | 1.77× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 1,020.0 | 574.5 | 1.78× faster |
| subtract | 3 elements | 368.5 | 207.5 | 1.78× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 5,006.5 | 2,818.5 | 1.78× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,893.5 | 1,623.5 | 1.78× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,248.0 | 700.0 | 1.78× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,062.5 | 2,276.5 | 1.78× faster |
| fromiter | 3 elements | 566.5 | 317.4 | 1.78× faster |
| Output reuse: clip | 512 × 3, float64 | 2,510.5 | 1,406.2 | 1.79× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 6,407.5 | 3,588.5 | 1.79× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 25,532.0 | 14,299.0 | 1.79× faster |
| Array method: max | 1,024 elements | 723.9 | 405.1 | 1.79× faster |
| Output reuse: concatenate | 8 × 3, float64 | 796.1 | 445.5 | 1.79× faster |
| empty like | 3 elements | 280.7 | 157.0 | 1.79× faster |
| var | 1,024 elements | 10,663.7 | 5,964.1 | 1.79× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 5,017.5 | 2,801.0 | 1.79× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1,226.0 | 684.0 | 1.79× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 22,012.0 | 12,267.5 | 1.79× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 22,261.0 | 12,363.0 | 1.80× faster |
| Output reuse: stack | 512 × 3, float64 | 7,197.6 | 3,996.8 | 1.80× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,222.0 | 1,789.0 | 1.80× faster |
| multiply | 3 elements | 373.2 | 207.2 | 1.80× faster |
| Arguments: bincount weights | 8 elements | 514.6 | 285.1 | 1.80× faster |
| Array protocol: unpickle | 3 int64 elements | 2,850.3 | 1,579.1 | 1.81× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 8,823.0 | 4,884.0 | 1.81× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 25,290.5 | 13,992.5 | 1.81× faster |
| integer operator.subtract | 1,024 elements, int64 | 755.4 | 417.7 | 1.81× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,747.5 | 1,518.0 | 1.81× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,723.5 | 2,608.5 | 1.81× faster |
| fabs | 3 elements | 359.9 | 198.5 | 1.81× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,940.5 | 1,619.5 | 1.82× faster |
| size | 3 elements | 219.7 | 121.0 | 1.82× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,312.0 | 3,475.5 | 1.82× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 3,894.0 | 2,144.0 | 1.82× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 1,220.0 | 671.5 | 1.82× faster |
| fmin | 3 elements | 429.0 | 236.0 | 1.82× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,154.0 | 2,284.5 | 1.82× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 3,851.0 | 2,117.5 | 1.82× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 446.9 | 245.7 | 1.82× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,247.0 | 685.5 | 1.82× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 23,331.5 | 12,810.5 | 1.82× faster |
| Arguments: tobytes order | 512 × 3, float64 | 944.7 | 518.5 | 1.82× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 1,230.0 | 675.0 | 1.82× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 3,766.5 | 2,066.0 | 1.82× faster |
| size | 1,024 elements | 220.0 | 120.6 | 1.82× faster |
| fmax | 3 elements | 428.2 | 234.7 | 1.82× faster |
| Arguments: empty like shape | 512 × 3, float64 | 434.8 | 238.2 | 1.83× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,754.0 | 2,600.5 | 1.83× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 2,242.0 | 1,225.5 | 1.83× faster |
| bincount | 3 elements | 371.4 | 202.8 | 1.83× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,053.0 | 574.5 | 1.83× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 19,030.5 | 10,373.5 | 1.83× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 455.8 | 248.1 | 1.84× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 1,051.5 | 571.5 | 1.84× faster |
| Output reuse: radians | 8 × 3, float64 | 403.5 | 219.2 | 1.84× faster |
| atleast 2d | 1,024 elements | 466.1 | 253.0 | 1.84× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,282.0 | 695.0 | 1.84× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,054.5 | 571.5 | 1.85× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 8,897.0 | 4,820.5 | 1.85× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 18,155.5 | 9,835.5 | 1.85× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,270.5 | 688.0 | 1.85× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 18,959.5 | 10,263.5 | 1.85× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 988.5 | 535.0 | 1.85× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,667.5 | 2,523.5 | 1.85× faster |
| sinh | 3 elements | 396.2 | 214.2 | 1.85× faster |
| integer operator.negative | 1,024 elements, int64 | 584.7 | 316.1 | 1.85× faster |
| atleast 2d | 3 elements | 470.1 | 254.0 | 1.85× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,777.0 | 2,576.5 | 1.85× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,949.5 | 2,667.5 | 1.86× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 378.9 | 203.3 | 1.86× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,049.0 | 562.5 | 1.86× faster |
| arcsinh | 3 elements | 403.8 | 216.5 | 1.87× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 2,190.0 | 1,174.0 | 1.87× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 1,424.5 | 763.6 | 1.87× faster |
| empty | 1,024 elements | 218.6 | 117.1 | 1.87× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 17,435.0 | 9,339.0 | 1.87× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,634.0 | 2,482.0 | 1.87× faster |
| arcsin | 3 elements | 374.4 | 200.5 | 1.87× faster |
| log1p | 3 elements | 381.4 | 204.0 | 1.87× faster |
| Array protocol: pickle | 1,024 int64 elements | 4,687.5 | 2,506.3 | 1.87× faster |
| bitwise xor | 1,024 elements | 675.2 | 361.0 | 1.87× faster |
| Output reuse: fmin | 512 × 3, float64 | 1,428.6 | 763.5 | 1.87× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 23,223.5 | 12,410.0 | 1.87× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,053.0 | 562.5 | 1.87× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,284.5 | 1,754.5 | 1.87× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,064.5 | 567.0 | 1.88× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 24,283.5 | 12,933.0 | 1.88× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,292.0 | 688.0 | 1.88× faster |
| var | 3 elements | 8,978.7 | 4,772.0 | 1.88× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 999.7 | 531.1 | 1.88× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,892.5 | 2,599.0 | 1.88× faster |
| Output reuse: left shift | 512 × 3, int64 | 1,163.4 | 617.1 | 1.89× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,001.5 | 2,649.5 | 1.89× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,136.5 | 602.0 | 1.89× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,757.5 | 2,516.0 | 1.89× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 18,392.0 | 9,720.0 | 1.89× faster |
| bitwise or | 3 elements | 377.7 | 199.2 | 1.90× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 5,921.0 | 3,120.0 | 1.90× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 23,802.0 | 12,538.0 | 1.90× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,064.0 | 560.0 | 1.90× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 3,221.8 | 1,694.7 | 1.90× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,702.0 | 1,421.0 | 1.90× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,217.0 | 1,690.0 | 1.90× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 4,456.0 | 2,339.5 | 1.90× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,292.0 | 677.5 | 1.91× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,593.0 | 3,446.0 | 1.91× faster |
| squeeze | 1 × 16 × 64 | 284.5 | 148.7 | 1.91× faster |
| Array method: copy | 3 elements | 243.5 | 127.2 | 1.91× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 436.5 | 227.5 | 1.92× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,483.0 | 2,857.0 | 1.92× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 5,871.5 | 3,057.5 | 1.92× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 436.0 | 227.0 | 1.92× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,681.0 | 2,955.0 | 1.92× faster |
| sin out | 8 elements | 430.7 | 224.0 | 1.92× faster |
| column stack | 1,024 elements | 2,552.1 | 1,327.2 | 1.92× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,272.5 | 1,701.5 | 1.92× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 3,848.5 | 2,000.5 | 1.92× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 4,100.0 | 2,130.5 | 1.92× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 437.0 | 227.0 | 1.93× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 4,217.0 | 2,189.5 | 1.93× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 22,512.5 | 11,676.0 | 1.93× faster |
| Array method: flatten | 3 elements | 248.2 | 128.1 | 1.94× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,073.5 | 554.0 | 1.94× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,875.5 | 1,483.5 | 1.94× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 21,954.5 | 11,325.0 | 1.94× faster |
| Array method: all | 1,024 elements | 1,324.7 | 683.3 | 1.94× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 4,386.0 | 2,260.0 | 1.94× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 984.0 | 507.0 | 1.94× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,048.0 | 539.5 | 1.94× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 3,263.5 | 1,679.5 | 1.94× faster |
| integer subtract | 1,024 elements, int64 | 694.1 | 356.5 | 1.95× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 22,586.0 | 11,598.5 | 1.95× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 3,226.5 | 1,654.0 | 1.95× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 443.0 | 227.0 | 1.95× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,060.0 | 542.5 | 1.95× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 22,062.0 | 11,289.5 | 1.95× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,730.5 | 2,930.0 | 1.96× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,903.0 | 973.0 | 1.96× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,552.0 | 793.5 | 1.96× faster |
| 2D vector subtraction | pre-existing rows | 398.5 | 203.7 | 1.96× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,338.0 | 683.5 | 1.96× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 4,586.0 | 2,341.0 | 1.96× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 1,036.0 | 528.5 | 1.96× faster |
| logical xor | 3 elements | 374.5 | 191.0 | 1.96× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 4,558.5 | 2,324.5 | 1.96× faster |
| arctan2 | 3 elements | 404.6 | 206.3 | 1.96× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,476.0 | 752.5 | 1.96× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 3,257.5 | 1,660.0 | 1.96× faster |
| fmin.different | 3 elements | 389.3 | 198.0 | 1.97× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,940.0 | 986.0 | 1.97× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 1,031.0 | 522.5 | 1.97× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,329.5 | 673.0 | 1.98× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 4,455.0 | 2,251.5 | 1.98× faster |
| nvarray | 1,024 elements | 327.5 | 165.5 | 1.98× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,320.0 | 666.5 | 1.98× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,065.0 | 537.0 | 1.98× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,066.0 | 537.0 | 1.99× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 448.0 | 225.5 | 1.99× faster |
| operator.xor | 1,024 elements | 707.2 | 355.6 | 1.99× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 3,514.0 | 1,765.5 | 1.99× faster |
| expm1 | 3 elements | 377.1 | 189.4 | 1.99× faster |
| Output reuse: concatenate | 512 × 3, float64 | 5,518.2 | 2,768.3 | 1.99× faster |
| rad2deg | 3 elements | 328.8 | 164.9 | 1.99× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 4,201.0 | 2,105.5 | 2.00× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,529.5 | 766.0 | 2.00× faster |
| log10 | 3 elements | 383.4 | 192.0 | 2.00× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,056.0 | 528.5 | 2.00× faster |
| degrees | 3 elements | 329.6 | 164.9 | 2.00× faster |
| logical or | 3 elements | 378.2 | 189.2 | 2.00× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,183.0 | 2,592.0 | 2.00× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 1,044.0 | 522.0 | 2.00× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,310.0 | 655.0 | 2.00× faster |
| 3D vector addition | pre-existing rows | 418.7 | 209.1 | 2.00× faster |
| Output reuse: divide | 8 × 3, float64 | 650.4 | 324.7 | 2.00× faster |
| empty like | 1,024 elements | 313.9 | 156.7 | 2.00× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,188.0 | 593.0 | 2.00× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 4,696.5 | 2,337.0 | 2.01× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,216.0 | 1,597.5 | 2.01× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,102.5 | 547.0 | 2.02× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 719.2 | 356.8 | 2.02× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 2,226.0 | 1,103.5 | 2.02× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,037.0 | 2,493.0 | 2.02× faster |
| radians | 3 elements | 327.5 | 162.0 | 2.02× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,829.5 | 2,882.0 | 2.02× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 1,015.0 | 501.5 | 2.02× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,287.0 | 635.0 | 2.03× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,839.5 | 2,880.0 | 2.03× faster |
| 2D vector addition | pre-existing rows | 415.4 | 204.7 | 2.03× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 723.5 | 356.5 | 2.03× faster |
| true divide | 3 elements | 359.4 | 177.0 | 2.03× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,186.5 | 2,061.0 | 2.03× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,322.1 | 650.5 | 2.03× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,190.0 | 585.5 | 2.03× faster |
| deg2rad | 3 elements | 329.1 | 161.9 | 2.03× faster |
| log | 3 elements | 372.7 | 183.3 | 2.03× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 728.0 | 358.0 | 2.03× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 746.1 | 366.7 | 2.03× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,040.5 | 1,493.0 | 2.04× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,994.5 | 2,448.5 | 2.04× faster |
| arctan | 3 elements | 375.0 | 183.7 | 2.04× faster |
| where(condition): 1d | 512 elements | 1,482.9 | 726.4 | 2.04× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,079.0 | 528.0 | 2.04× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 746.9 | 365.4 | 2.04× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,799.0 | 2,835.5 | 2.05× faster |
| cumprod | 1,024 elements | 5,189.2 | 2,537.2 | 2.05× faster |
| Output reuse: add | 8 × 3, float64 | 655.1 | 319.7 | 2.05× faster |
| log2 | 3 elements | 379.2 | 185.0 | 2.05× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 470.5 | 229.5 | 2.05× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,072.0 | 1,498.0 | 2.05× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 746.4 | 363.8 | 2.05× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 4,499.0 | 2,188.0 | 2.06× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 6,887.0 | 3,347.0 | 2.06× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 3,544.5 | 1,718.5 | 2.06× faster |
| exp | 3 elements | 375.3 | 181.9 | 2.06× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,164.0 | 1,533.5 | 2.06× faster |
| integer floor divide | 3 elements, int64 | 384.3 | 186.2 | 2.06× faster |
| 3D vector component-wise multiplication | pre-existing rows | 411.3 | 199.0 | 2.07× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,120.5 | 1,509.0 | 2.07× faster |
| arange | 1,024 elements | 679.0 | 328.1 | 2.07× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,184.5 | 572.0 | 2.07× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,002.0 | 1,447.5 | 2.07× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,318.5 | 635.5 | 2.07× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 7,681.0 | 3,697.0 | 2.08× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 3,312.5 | 1,594.0 | 2.08× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 4,460.5 | 2,146.0 | 2.08× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 1,057.5 | 508.5 | 2.08× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,165.0 | 560.0 | 2.08× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 4,108.5 | 1,971.8 | 2.08× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,807.0 | 1,346.0 | 2.09× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 3,725.0 | 1,785.0 | 2.09× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 1,693.5 | 810.5 | 2.09× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,150.0 | 550.0 | 2.09× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,181.0 | 564.0 | 2.09× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 5,619.9 | 2,680.9 | 2.10× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,199.5 | 1,526.0 | 2.10× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,459.5 | 1,650.0 | 2.10× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 4,995.0 | 2,382.0 | 2.10× faster |
| Output reuse: multiply | 8 × 3, float64 | 661.6 | 315.4 | 2.10× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,458.0 | 2,600.5 | 2.10× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,478.5 | 2,131.0 | 2.10× faster |
| Array method: flatten | 1,024 elements | 414.7 | 197.3 | 2.10× faster |
| Output reuse: subtract | 8 × 3, float64 | 663.8 | 315.7 | 2.10× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 7,581.5 | 3,602.0 | 2.10× faster |
| signbit | 3 elements | 363.5 | 172.7 | 2.10× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,095.0 | 1,945.0 | 2.11× faster |
| Output reuse: fmax | 512 × 3, float64 | 1,424.0 | 676.3 | 2.11× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 737.0 | 350.0 | 2.11× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,497.5 | 1,660.5 | 2.11× faster |
| prod | 1,024 elements | 2,409.7 | 1,143.5 | 2.11× faster |
| 2D vector component-wise multiplication | pre-existing rows | 417.1 | 197.7 | 2.11× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,318.5 | 624.5 | 2.11× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,510.5 | 2,135.0 | 2.11× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 27,190.0 | 12,858.9 | 2.11× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 1,042.5 | 493.0 | 2.11× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,024.0 | 484.0 | 2.12× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,111.0 | 1,942.5 | 2.12× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,954.5 | 1,396.0 | 2.12× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,196.5 | 565.0 | 2.12× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 5,016.0 | 2,368.5 | 2.12× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,076.0 | 1,451.0 | 2.12× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,202.0 | 567.0 | 2.12× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 1,087.0 | 512.0 | 2.12× faster |
| where(condition): 2d | 8 × 2 | 675.6 | 318.2 | 2.12× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 1,108.0 | 521.5 | 2.12× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,550.0 | 2,141.0 | 2.13× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,800.5 | 2,258.0 | 2.13× faster |
| isnan | 3 elements | 378.2 | 177.8 | 2.13× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,175.5 | 552.5 | 2.13× faster |
| Output reuse: argmax | 512 × 3, float64 | 4,921.7 | 2,310.1 | 2.13× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,216.0 | 570.5 | 2.13× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 4,328.5 | 2,029.5 | 2.13× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 5,084.0 | 2,382.5 | 2.13× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 4,337.0 | 2,030.5 | 2.14× faster |
| random.uniform | 1,024 elements | 7,854.2 | 3,672.6 | 2.14× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,196.0 | 559.0 | 2.14× faster |
| integer divmod | 3 elements, int64 | 956.9 | 447.1 | 2.14× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,285.0 | 599.5 | 2.14× faster |
| bitwise or | 1,024 elements | 879.3 | 409.9 | 2.15× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,239.5 | 1,510.0 | 2.15× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,636.5 | 2,161.0 | 2.15× faster |
| integer remainder | 3 elements, int64 | 383.5 | 178.7 | 2.15× faster |
| Arguments: argsort descending | 512 × 3, float64 | 12,450.8 | 5,799.0 | 2.15× faster |
| 2D vector component-wise division | pre-existing rows | 404.5 | 188.2 | 2.15× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,396.0 | 2,043.5 | 2.15× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,183.5 | 550.0 | 2.15× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,840.0 | 2,248.0 | 2.15× faster |
| copy | 3 elements | 425.8 | 197.5 | 2.16× faster |
| Output reuse: sign | 8 × 3, float64 | 409.0 | 189.7 | 2.16× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,214.0 | 563.0 | 2.16× faster |
| Array method: copy | 1,024 elements | 426.4 | 197.5 | 2.16× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,296.5 | 600.0 | 2.16× faster |
| Arguments: interp period | 512 elements | 16,200.0 | 7,496.8 | 2.16× faster |
| integer mod | 3 elements, int64 | 386.7 | 178.9 | 2.16× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,176.0 | 544.0 | 2.16× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,163.5 | 538.0 | 2.16× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,740.0 | 1,729.0 | 2.16× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,131.5 | 1,908.5 | 2.16× faster |
| Output reuse: sqrt | 8 × 3, float64 | 376.4 | 173.7 | 2.17× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,684.0 | 1,697.5 | 2.17× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 18,853.0 | 8,685.5 | 2.17× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,284.5 | 591.5 | 2.17× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 50,064.0 | 23,001.0 | 2.18× faster |
| Array method: astype | 3 elements | 308.9 | 141.9 | 2.18× faster |
| operator.divmod | 3 elements | 1,019.3 | 468.2 | 2.18× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 5,170.0 | 2,373.5 | 2.18× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,158.5 | 1,909.0 | 2.18× faster |
| integer greater equal | 3 elements, int64 | 366.9 | 168.4 | 2.18× faster |
| isinf | 3 elements | 379.8 | 174.0 | 2.18× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 672.5 | 308.0 | 2.18× faster |
| Output reuse: signbit | 8 × 3, float64 | 379.1 | 173.6 | 2.18× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 3,113.9 | 1,423.1 | 2.19× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,182.5 | 539.0 | 2.19× faster |
| Output reuse: floor | 8 × 3, float64 | 394.8 | 179.8 | 2.20× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,237.0 | 1,928.5 | 2.20× faster |
| arcsinh | 1,024 elements | 17,019.5 | 7,746.4 | 2.20× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 18,011.0 | 8,197.5 | 2.20× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,157.0 | 526.5 | 2.20× faster |
| argmax | 1,024 elements | 1,141.2 | 518.6 | 2.20× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,188.0 | 1,448.0 | 2.20× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,824.0 | 2,187.5 | 2.21× faster |
| bitwise and | 3 elements | 369.6 | 167.5 | 2.21× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,102.5 | 1,858.5 | 2.21× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 3,687.0 | 1,669.5 | 2.21× faster |
| integer pow | 3 elements, int64 | 363.3 | 164.5 | 2.21× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,219.0 | 551.0 | 2.21× faster |
| Output reuse: ceil | 8 × 3, float64 | 394.8 | 178.3 | 2.21× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 5,058.5 | 2,284.0 | 2.21× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,706.0 | 1,221.0 | 2.22× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 19,245.0 | 8,676.0 | 2.22× faster |
| integer power | 3 elements, int64 | 364.9 | 164.5 | 2.22× faster |
| Output reuse: isfinite | 8 × 3, float64 | 403.8 | 182.0 | 2.22× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,241.0 | 1,459.0 | 2.22× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,276.5 | 574.5 | 2.22× faster |
| integer equal | 3 elements, int64 | 365.1 | 164.3 | 2.22× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,764.5 | 2,144.0 | 2.22× faster |
| Arguments: sort descending | 512 × 3, float64 | 11,941.8 | 5,367.6 | 2.22× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 25,641.5 | 11,512.0 | 2.23× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,163.0 | 522.0 | 2.23× faster |
| searchsorted | 1,024 elements | 13,680.7 | 6,138.5 | 2.23× faster |
| Array protocol: reversed | 1,024 int64 elements | 26,579.4 | 11,925.0 | 2.23× faster |
| arange | 3 elements | 370.7 | 166.2 | 2.23× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 50,437.5 | 22,604.5 | 2.23× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,079.4 | 482.9 | 2.24× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,624.0 | 1,173.5 | 2.24× faster |
| ceil | 3 elements | 338.6 | 151.4 | 2.24× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 1,696.5 | 758.5 | 2.24× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,252.0 | 559.5 | 2.24× faster |
| isfinite | 3 elements | 384.5 | 171.7 | 2.24× faster |
| floor | 3 elements | 338.8 | 151.2 | 2.24× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 1,425.8 | 635.3 | 2.24× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 662.0 | 294.5 | 2.25× faster |
| hypot | 3 elements | 377.0 | 167.7 | 2.25× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,730.5 | 1,214.5 | 2.25× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 812.3 | 361.0 | 2.25× faster |
| Array protocol: pickle | 3 int64 elements | 4,142.3 | 1,840.9 | 2.25× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 3,786.0 | 1,681.0 | 2.25× faster |
| integer not equal | 3 elements, int64 | 368.4 | 163.2 | 2.26× faster |
| integer less | 3 elements, int64 | 366.9 | 162.5 | 2.26× faster |
| Output reuse: isnan | 8 × 3, float64 | 398.2 | 176.3 | 2.26× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 807.5 | 357.5 | 2.26× faster |
| right shift | 3 elements | 370.9 | 164.2 | 2.26× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,308.0 | 579.0 | 2.26× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 5,007.0 | 2,216.0 | 2.26× faster |
| Output reuse: rint | 8 × 3, float64 | 396.4 | 175.4 | 2.26× faster |
| Output reuse: isinf | 8 × 3, float64 | 400.5 | 177.1 | 2.26× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,905.5 | 2,169.0 | 2.26× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,392.5 | 615.0 | 2.26× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 18,415.5 | 8,132.5 | 2.26× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,383.5 | 610.5 | 2.27× faster |
| integer less equal | 3 elements, int64 | 368.4 | 162.0 | 2.27× faster |
| Output reuse: abs | 8 × 3, float64 | 388.1 | 170.5 | 2.28× faster |
| integer greater | 3 elements, int64 | 371.4 | 162.7 | 2.28× faster |
| Output reuse: positive | 8 × 3, float64 | 387.2 | 169.6 | 2.28× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,296.5 | 567.0 | 2.29× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,639.0 | 1,590.0 | 2.29× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,961.0 | 2,166.5 | 2.29× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,277.0 | 557.5 | 2.29× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,677.0 | 1,168.5 | 2.29× faster |
| sqrt out | 8 elements | 374.4 | 163.4 | 2.29× faster |
| Output reuse: invert | 8 × 3, int64 | 385.8 | 168.2 | 2.29× faster |
| equal | 3 elements | 383.4 | 167.1 | 2.29× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,775.0 | 1,208.5 | 2.30× faster |
| Output reuse: argmin | 512 × 3, float64 | 3,988.8 | 1,735.3 | 2.30× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,222.0 | 1,836.5 | 2.30× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 26,137.0 | 11,367.0 | 2.30× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 662.5 | 288.0 | 2.30× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 4,967.0 | 2,159.0 | 2.30× faster |
| not equal | 3 elements | 381.5 | 165.8 | 2.30× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 884.5 | 383.5 | 2.31× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 2,054.0 | 890.5 | 2.31× faster |
| less equal | 3 elements | 378.3 | 163.8 | 2.31× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 4,391.5 | 1,901.0 | 2.31× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,240.0 | 536.5 | 2.31× faster |
| bitwise xor | 3 elements | 377.2 | 163.1 | 2.31× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 695.0 | 300.5 | 2.31× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,339.0 | 578.5 | 2.31× faster |
| left shift | 3 elements | 376.6 | 162.6 | 2.32× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 4,944.5 | 2,133.0 | 2.32× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,293.5 | 558.0 | 2.32× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,293.5 | 558.0 | 2.32× faster |
| greater equal | 3 elements | 382.5 | 164.9 | 2.32× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,390.0 | 598.5 | 2.32× faster |
| array equiv | 1,024 elements | 1,934.1 | 832.3 | 2.32× faster |
| less | 3 elements | 383.9 | 165.1 | 2.33× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 12,534.0 | 5,390.0 | 2.33× faster |
| tan | 3 elements | 341.6 | 146.8 | 2.33× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 26,480.8 | 11,371.8 | 2.33× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 4,435.0 | 1,902.0 | 2.33× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,753.5 | 2,038.5 | 2.33× faster |
| array equal | 1,024 elements | 1,650.3 | 707.5 | 2.33× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,985.5 | 2,133.0 | 2.34× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 693.5 | 296.0 | 2.34× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 25,646.5 | 10,928.5 | 2.35× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,607.5 | 684.5 | 2.35× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,199.5 | 509.0 | 2.36× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 3,809.0 | 1,616.0 | 2.36× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,895.5 | 1,226.5 | 2.36× faster |
| sin | 3 elements | 341.9 | 144.8 | 2.36× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 26,047.0 | 11,028.0 | 2.36× faster |
| Output reuse: fabs | 8 × 3, float64 | 397.5 | 168.2 | 2.36× faster |
| integer add | 3 elements, int64 | 367.9 | 155.6 | 2.36× faster |
| cos | 3 elements | 342.2 | 144.6 | 2.37× faster |
| Output reuse: vecdot | 8 × 3, float64 | 890.9 | 376.2 | 2.37× faster |
| Output reuse: right shift | 8 × 3, int64 | 768.3 | 324.3 | 2.37× faster |
| transpose | 16 × 64 | 361.0 | 152.3 | 2.37× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 759.0 | 320.0 | 2.37× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,787.5 | 753.0 | 2.37× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 3,866.0 | 1,627.5 | 2.38× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,867.0 | 1,205.5 | 2.38× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 818.5 | 344.0 | 2.38× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,293.5 | 543.5 | 2.38× faster |
| Array protocol: iter | 1,024 int64 elements | 28,146.3 | 11,816.5 | 2.38× faster |
| transpose | 1 × 3 | 360.2 | 151.1 | 2.38× faster |
| 3D vector component-wise division | pre-existing rows | 405.2 | 169.9 | 2.38× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 2,210.7 | 926.7 | 2.39× faster |
| integer subtract | 3 elements, int64 | 366.5 | 153.6 | 2.39× faster |
| Output reuse: left shift | 8 × 3, int64 | 755.1 | 315.8 | 2.39× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,392.5 | 2,253.5 | 2.39× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,853.0 | 1,605.0 | 2.40× faster |
| Output reuse: take | 512 × 3, float64 | 3,454.5 | 1,438.8 | 2.40× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,243.0 | 517.5 | 2.40× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,401.0 | 2,247.5 | 2.40× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 819.5 | 341.0 | 2.40× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 883.5 | 367.5 | 2.40× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,295.0 | 538.5 | 2.40× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 748.0 | 311.0 | 2.41× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 17,779.5 | 7,384.5 | 2.41× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,851.5 | 1,182.0 | 2.41× faster |
| integer operator.remainder | 3 elements, int64 | 407.0 | 168.6 | 2.41× faster |
| greater | 3 elements | 396.8 | 164.3 | 2.42× faster |
| Output reuse: negative | 8 × 3, float64 | 413.9 | 171.3 | 2.42× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 8,040.0 | 3,327.0 | 2.42× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 806.0 | 333.5 | 2.42× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 877.5 | 363.0 | 2.42× faster |
| integer multiply | 3 elements, int64 | 367.5 | 151.9 | 2.42× faster |
| integer power | 1,024 elements, int64 | 2,349.2 | 969.9 | 2.42× faster |
| integer pow | 1,024 elements, int64 | 2,350.4 | 970.2 | 2.42× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 7,946.0 | 3,279.5 | 2.42× faster |
| logical and | 3 elements | 377.6 | 155.4 | 2.43× faster |
| squared distance | 1,024 elements | 1,712.4 | 704.3 | 2.43× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 24,148.0 | 9,911.0 | 2.44× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 854.0 | 350.0 | 2.44× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 4,063.5 | 1,664.5 | 2.44× faster |
| shape | 1,024 elements | 203.2 | 83.2 | 2.44× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 982.0 | 401.5 | 2.45× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,339.5 | 547.5 | 2.45× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 690.0 | 282.0 | 2.45× faster |
| arccos | 3 elements | 337.2 | 137.7 | 2.45× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 771.5 | 315.0 | 2.45× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,335.0 | 545.0 | 2.45× faster |
| shape | 3 elements | 203.6 | 83.0 | 2.45× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 850.0 | 346.5 | 2.45× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,293.0 | 2,157.0 | 2.45× faster |
| operator.floordiv | 3 elements | 435.2 | 177.1 | 2.46× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 23,206.0 | 9,433.5 | 2.46× faster |
| integer operator.power | 3 elements, int64 | 386.0 | 156.6 | 2.46× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 881.5 | 357.5 | 2.47× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,742.0 | 1,516.5 | 2.47× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,486.0 | 1,818.0 | 2.47× faster |
| Output reuse: isneginf | 512 × 3, float64 | 1,959.5 | 794.1 | 2.47× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,403.0 | 568.5 | 2.47× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 2,422.8 | 979.7 | 2.47× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,848.0 | 1,556.0 | 2.47× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,519.5 | 1,827.5 | 2.47× faster |
| maximum | 3 elements | 393.6 | 159.1 | 2.47× faster |
| arctan | 1,024 elements | 6,208.0 | 2,507.0 | 2.48× faster |
| Arguments: stack dtype | 8 × 3, float64 | 2,139.0 | 863.7 | 2.48× faster |
| log1p | 1,024 elements | 8,360.9 | 3,371.2 | 2.48× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 4,366.0 | 1,759.0 | 2.48× faster |
| isscalar | 3 elements | 673.1 | 270.9 | 2.48× faster |
| vstack | 1,024 elements | 2,264.2 | 910.9 | 2.49× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 769.5 | 309.5 | 2.49× faster |
| isscalar | 1,024 elements | 674.3 | 271.1 | 2.49× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 24,506.0 | 9,851.0 | 2.49× faster |
| arcsin | 1,024 elements | 6,201.6 | 2,489.9 | 2.49× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 23,597.5 | 9,474.0 | 2.49× faster |
| integer operator.greater equal | 3 elements, int64 | 395.4 | 158.7 | 2.49× faster |
| nonzero | 3 elements | 527.1 | 211.5 | 2.49× faster |
| diag | 3 elements | 993.3 | 397.7 | 2.50× faster |
| Output reuse: arctan | 512 × 3, float64 | 8,892.4 | 3,550.3 | 2.50× faster |
| integer operator.power | 1,024 elements, int64 | 2,413.6 | 962.0 | 2.51× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 6,783.5 | 2,699.0 | 2.51× faster |
| integer minimum | 3 elements, int64 | 377.1 | 149.8 | 2.52× faster |
| integer operator.greater | 3 elements, int64 | 395.0 | 156.7 | 2.52× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 918.5 | 364.0 | 2.52× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 820.5 | 325.0 | 2.52× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,305.5 | 517.0 | 2.53× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,556.5 | 1,804.0 | 2.53× faster |
| integer operator.equal | 3 elements, int64 | 395.3 | 156.5 | 2.53× faster |
| integer operator.less | 3 elements, int64 | 393.8 | 155.9 | 2.53× faster |
| Output reuse: round | 8 × 3, float64 | 929.4 | 366.9 | 2.53× faster |
| minimum | 3 elements | 406.5 | 160.4 | 2.53× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,389.0 | 2,126.0 | 2.53× faster |
| interp.unordered | 3 elements | 794.8 | 313.5 | 2.54× faster |
| Output reuse: hypot | 8 × 3, float64 | 835.8 | 329.6 | 2.54× faster |
| integer positive | 3 elements, int64 | 332.5 | 131.1 | 2.54× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,034.5 | 1,195.5 | 2.54× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,359.5 | 2,111.0 | 2.54× faster |
| integer operator.less equal | 3 elements, int64 | 397.8 | 156.5 | 2.54× faster |
| copy | 1,024 elements | 681.2 | 267.8 | 2.54× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,556.0 | 2,183.5 | 2.54× faster |
| in-place right shift | 1,024 elements | 1,301.0 | 511.0 | 2.55× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,208.5 | 474.0 | 2.55× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,344.0 | 2,096.0 | 2.55× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 8,094.0 | 3,174.0 | 2.55× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,399.5 | 548.5 | 2.55× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,249.0 | 489.5 | 2.55× faster |
| round.decimals | 3 elements | 2,269.4 | 889.3 | 2.55× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,281.5 | 502.0 | 2.55× faster |
| unravel index | 3 elements | 792.9 | 310.6 | 2.55× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,353.0 | 1,705.0 | 2.55× faster |
| positive | 3 elements | 334.9 | 131.1 | 2.55× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,362.0 | 533.0 | 2.56× faster |
| bitwise invert | 3 elements | 333.6 | 130.2 | 2.56× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 25,301.0 | 9,872.5 | 2.56× faster |
| bitwise not | 3 elements | 333.6 | 130.1 | 2.56× faster |
| integer operator.not equal | 3 elements, int64 | 398.0 | 155.2 | 2.56× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,144.5 | 1,226.0 | 2.56× faster |
| invert | 3 elements | 333.7 | 130.1 | 2.56× faster |
| integer negative | 3 elements, int64 | 338.1 | 131.7 | 2.57× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,194.0 | 1,243.5 | 2.57× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 18,019.5 | 7,007.5 | 2.57× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 588.2 | 228.5 | 2.57× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 21,132.5 | 8,195.0 | 2.58× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 852.5 | 330.5 | 2.58× faster |
| log2 | 1,024 elements | 7,439.6 | 2,877.0 | 2.59× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 3,657.5 | 1,414.0 | 2.59× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,379.5 | 1,692.5 | 2.59× faster |
| where | 1,024 elements | 1,728.0 | 667.7 | 2.59× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,338.0 | 516.5 | 2.59× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,385.0 | 534.5 | 2.59× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,240.5 | 478.5 | 2.59× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,410.0 | 1,700.0 | 2.59× faster |
| interp | 3 elements | 793.6 | 305.9 | 2.59× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 6,858.0 | 2,642.5 | 2.60× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,111.5 | 1,198.0 | 2.60× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 24,937.5 | 9,590.0 | 2.60× faster |
| logical not | 3 elements | 340.4 | 130.9 | 2.60× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,300.5 | 500.0 | 2.60× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,287.5 | 495.0 | 2.60× faster |
| integer absolute | 3 elements, int64 | 330.5 | 127.0 | 2.60× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,330.0 | 511.0 | 2.60× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,929.6 | 741.1 | 2.60× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,873.5 | 719.0 | 2.61× faster |
| integer abs | 3 elements, int64 | 331.1 | 127.0 | 2.61× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 704.5 | 270.0 | 2.61× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,376.5 | 527.5 | 2.61× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,296.0 | 496.0 | 2.61× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 5,581.5 | 2,134.0 | 2.62× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,648.5 | 1,394.0 | 2.62× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,323.5 | 505.5 | 2.62× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,346.0 | 1,656.5 | 2.62× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,380.5 | 526.0 | 2.62× faster |
| divmod | 3 elements | 1,023.5 | 389.9 | 2.63× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,387.0 | 528.0 | 2.63× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,366.5 | 1,662.0 | 2.63× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 715.0 | 272.0 | 2.63× faster |
| reshape | 1,024 elements | 647.4 | 246.1 | 2.63× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,187.0 | 1,590.5 | 2.63× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 722.0 | 274.0 | 2.64× faster |
| sign | 3 elements | 353.2 | 133.9 | 2.64× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,703.5 | 1,403.5 | 2.64× faster |
| unique: return counts | 512 elements | 12,471.1 | 4,725.2 | 2.64× faster |
| count nonzero | 3 elements | 269.8 | 102.2 | 2.64× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 3,657.5 | 1,385.0 | 2.64× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,681.5 | 1,393.5 | 2.64× faster |
| matmul | 1,024 elements | 894.1 | 338.4 | 2.64× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,359.5 | 514.5 | 2.64× faster |
| Arguments: tobytes order | 8 × 3, float64 | 402.5 | 152.2 | 2.64× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,330.5 | 503.0 | 2.65× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,354.5 | 511.5 | 2.65× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 5,585.0 | 2,104.0 | 2.65× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,359.5 | 512.0 | 2.66× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,698.5 | 2,143.5 | 2.66× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,433.0 | 539.0 | 2.66× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,412.5 | 1,659.0 | 2.66× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,721.5 | 1,398.0 | 2.66× faster |
| integer maximum | 3 elements, int64 | 377.7 | 141.6 | 2.67× faster |
| Output reuse: arcsin | 512 × 3, float64 | 9,213.8 | 3,442.3 | 2.68× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 4,482.0 | 1,673.0 | 2.68× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,315.5 | 491.0 | 2.68× faster |
| operator.xor | 3 elements | 420.9 | 157.0 | 2.68× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,330.0 | 2,361.0 | 2.68× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 4,434.5 | 1,653.5 | 2.68× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 18,708.0 | 6,967.5 | 2.69× faster |
| operator.right shift | 3 elements | 420.8 | 156.7 | 2.69× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,347.0 | 501.5 | 2.69× faster |
| Output reuse: log1p | 512 × 3, float64 | 12,834.0 | 4,777.9 | 2.69× faster |
| Output reuse: log2 | 512 × 3, float64 | 10,821.3 | 4,027.4 | 2.69× faster |
| integer operator.bitwise or | 3 elements, int64 | 418.0 | 155.4 | 2.69× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,447.5 | 536.5 | 2.70× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 3,996.0 | 1,480.5 | 2.70× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,515.0 | 2,042.0 | 2.70× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,359.5 | 503.0 | 2.70× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,280.5 | 473.5 | 2.70× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 401.4 | 148.4 | 2.70× faster |
| diag | 32 elements | 1,296.7 | 479.0 | 2.71× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 18,546.0 | 6,845.5 | 2.71× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,296.5 | 478.0 | 2.71× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,371.5 | 505.5 | 2.71× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,250.5 | 460.5 | 2.72× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 3,736.0 | 1,375.0 | 2.72× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 19,051.0 | 7,003.0 | 2.72× faster |
| frombuffer.offset | 3 elements | 480.0 | 176.4 | 2.72× faster |
| operator.left shift | 3 elements | 426.6 | 156.6 | 2.72× faster |
| frombuffer.offset | 1,024 elements | 479.9 | 176.1 | 2.73× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,255.0 | 1,194.0 | 2.73× faster |
| around.decimals | 3 elements | 2,341.5 | 858.4 | 2.73× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 3,816.0 | 1,398.5 | 2.73× faster |
| diff | 1,024 elements | 2,313.3 | 846.1 | 2.73× faster |
| vector norm: ord=0, axis=0 | 512 elements | 3,161.0 | 1,154.4 | 2.74× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 5,769.0 | 2,103.5 | 2.74× faster |
| integer operator.bitwise and | 3 elements, int64 | 430.9 | 157.0 | 2.74× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,381.0 | 1,231.5 | 2.75× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 5,803.5 | 2,111.5 | 2.75× faster |
| dot | 1,024 elements | 637.7 | 232.0 | 2.75× faster |
| fliplr | 1,024 elements | 343.6 | 125.0 | 2.75× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 12,687.1 | 4,610.5 | 2.75× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,451.0 | 2,343.0 | 2.75× faster |
| nonzero | 1,024 elements | 2,951.2 | 1,070.9 | 2.76× faster |
| arccos | 1,024 elements | 6,353.8 | 2,299.9 | 2.76× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,354.0 | 490.0 | 2.76× faster |
| Output reuse: isposinf | 512 × 3, float64 | 2,465.5 | 891.5 | 2.77× faster |
| 3D vector absolute value | pre-existing rows | 343.0 | 123.6 | 2.78× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,445.0 | 1,960.5 | 2.78× faster |
| sqrt | 3 elements | 327.4 | 117.7 | 2.78× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 3,809.5 | 1,368.5 | 2.78× faster |
| in-place mod | 3 elements | 916.0 | 329.0 | 2.78× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 18,978.5 | 6,814.0 | 2.79× faster |
| fliplr | 3 elements | 344.1 | 123.4 | 2.79× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,425.5 | 2,303.5 | 2.79× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,311.5 | 1,186.5 | 2.79× faster |
| vstack | 3 elements | 1,744.6 | 624.8 | 2.79× faster |
| column stack | 3 elements | 1,583.5 | 566.4 | 2.80× faster |
| negative | 3 elements | 343.8 | 122.9 | 2.80× faster |
| absolute | 3 elements | 343.2 | 122.4 | 2.80× faster |
| integer operator.subtract | 3 elements, int64 | 411.1 | 146.6 | 2.80× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,398.0 | 1,568.0 | 2.80× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,972.0 | 702.0 | 2.81× faster |
| abs | 3 elements | 343.9 | 122.4 | 2.81× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 1,384.5 | 492.0 | 2.81× faster |
| linspace: dtype=float64 | 512 samples | 5,532.6 | 1,965.4 | 2.81× faster |
| integer operator.multiply | 3 elements, int64 | 407.3 | 144.6 | 2.82× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,400.0 | 497.0 | 2.82× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,426.5 | 1,215.5 | 2.82× faster |
| 2D vector absolute value | pre-existing rows | 343.7 | 121.9 | 2.82× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,282.0 | 2,225.0 | 2.82× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,518.0 | 2,305.0 | 2.83× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 7,072.0 | 2,500.4 | 2.83× faster |
| integer divide | 3 elements, int64 | 835.6 | 295.3 | 2.83× faster |
| linspace: dtype=bool | 512 samples | 6,223.3 | 2,194.9 | 2.84× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 1,185.5 | 417.9 | 2.84× faster |
| all | 1,024 elements | 2,043.3 | 719.2 | 2.84× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,296.5 | 455.0 | 2.85× faster |
| integer operator.add | 3 elements, int64 | 415.8 | 145.6 | 2.86× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,452.0 | 1,907.5 | 2.86× faster |
| in-place bitwise or | 1,024 elements | 1,133.5 | 396.5 | 2.86× faster |
| Output reuse: arccos | 512 × 3, float64 | 9,569.2 | 3,341.9 | 2.86× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,393.5 | 486.0 | 2.87× faster |
| reshape | 3 elements | 657.2 | 229.2 | 2.87× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,289.0 | 449.0 | 2.87× faster |
| integer true divide | 3 elements, int64 | 846.6 | 294.2 | 2.88× faster |
| squared length | 1,024 elements | 656.4 | 228.0 | 2.88× faster |
| variable-count repeat | 512 elements, int64, reversed | 15,295.5 | 5,311.0 | 2.88× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 7,731.5 | 2,668.0 | 2.90× faster |
| array equiv | 3 elements | 1,440.7 | 495.9 | 2.91× faster |
| sort | 3 elements, non-monotonic | 844.1 | 290.5 | 2.91× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,477.5 | 2,224.0 | 2.91× faster |
| random.rand | 3 elements | 507.8 | 174.0 | 2.92× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,336.5 | 457.0 | 2.92× faster |
| random.randint | 1,024 elements | 11,591.9 | 3,960.0 | 2.93× faster |
| Arguments: diff order axis | 512 × 3, float64 | 9,385.1 | 3,201.2 | 2.93× faster |
| around | 1,024 elements | 1,320.6 | 450.4 | 2.93× faster |
| flatnonzero | 1,024 elements | 3,397.1 | 1,158.6 | 2.93× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,347.0 | 459.0 | 2.93× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,598.5 | 1,566.0 | 2.94× faster |
| trace | 32 × 32 | 1,002.0 | 341.2 | 2.94× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 7,723.5 | 2,628.0 | 2.94× faster |
| variable-count repeat | 512 elements, int64, contiguous | 14,870.0 | 5,043.0 | 2.95× faster |
| broadcast arrays | 3 elements | 1,043.6 | 353.7 | 2.95× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,372.5 | 465.0 | 2.95× faster |
| linspace: dtype=int64 | 512 samples | 7,142.8 | 2,419.2 | 2.95× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,888.1 | 639.3 | 2.95× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 4,751.5 | 1,608.5 | 2.95× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,408.0 | 1,488.0 | 2.96× faster |
| cos | 1,024 elements | 7,585.4 | 2,557.4 | 2.97× faster |
| Array method: any | 3 elements | 1,163.0 | 391.0 | 2.97× faster |
| integer operator.true divide | 3 elements, int64 | 839.7 | 282.1 | 2.98× faster |
| distance | 1,024 elements | 2,255.3 | 757.4 | 2.98× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,761.5 | 1,262.0 | 2.98× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 4,860.0 | 1,628.0 | 2.99× faster |
| Arguments: stack axis | 8 × 3, float64 | 2,267.8 | 759.1 | 2.99× faster |
| inner | 1,024 elements | 868.3 | 290.6 | 2.99× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,416.5 | 474.0 | 2.99× faster |
| integer operator.positive | 3 elements, int64 | 371.2 | 124.0 | 2.99× faster |
| broadcast arrays | 1,024 elements | 1,061.0 | 354.1 | 3.00× faster |
| integer operator.invert | 3 elements, int64 | 375.1 | 125.0 | 3.00× faster |
| variable-count repeat | 512 elements, float64, reversed | 15,114.0 | 5,035.5 | 3.00× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,139.5 | 379.5 | 3.00× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 12,965.0 | 4,312.0 | 3.01× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,395.5 | 464.0 | 3.01× faster |
| in-place floor divide | 3 elements | 937.5 | 311.0 | 3.01× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,360.0 | 450.5 | 3.02× faster |
| integer operator.negative | 3 elements, int64 | 376.8 | 124.8 | 3.02× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,282.0 | 424.5 | 3.02× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,110.0 | 367.0 | 3.02× faster |
| operator.matmul | 1,024 elements | 902.0 | 298.0 | 3.03× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 21,642.5 | 7,147.0 | 3.03× faster |
| Arguments: index range | 512 × 3, float64 | 26,963.4 | 8,886.4 | 3.03× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,697.0 | 1,218.0 | 3.04× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 13,130.5 | 4,324.5 | 3.04× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,886.5 | 1,279.0 | 3.04× faster |
| bool | scalar 3 | 255.7 | 84.1 | 3.04× faster |
| integer positive | 1,024 elements, int64 | 576.3 | 189.5 | 3.04× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 5,005.0 | 1,644.0 | 3.04× faster |
| isneginf | 1,024 elements | 1,771.4 | 581.8 | 3.04× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 609.5 | 200.0 | 3.05× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,428.5 | 468.5 | 3.05× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,480.2 | 484.5 | 3.06× faster |
| Output reuse: maximum | 8 × 3, float64 | 673.3 | 220.2 | 3.06× faster |
| Output reuse: minimum | 8 × 3, float64 | 672.4 | 219.9 | 3.06× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,881.5 | 1,266.5 | 3.06× faster |
| stack | 1,024 elements | 2,620.1 | 853.6 | 3.07× faster |
| expm1 | 1,024 elements | 7,461.2 | 2,430.4 | 3.07× faster |
| variable-count repeat | 512 elements, float64, contiguous | 14,748.0 | 4,796.5 | 3.07× faster |
| argmin | 1,024 elements | 1,144.4 | 372.1 | 3.08× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 21,456.5 | 6,972.5 | 3.08× faster |
| Arguments: reshape copy | 8 × 3, float64 | 1,062.6 | 344.9 | 3.08× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,854.0 | 1,574.0 | 3.08× faster |
| bool | scalar 1,024 | 256.0 | 83.0 | 3.08× faster |
| Arguments: unique equal nan | 512 elements | 10,854.2 | 3,517.9 | 3.09× faster |
| linspace: retstep=True | 512 samples | 5,212.5 | 1,688.0 | 3.09× faster |
| integer operator.absolute | 3 elements, int64 | 372.5 | 120.6 | 3.09× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,005.0 | 1,618.5 | 3.09× faster |
| array equal | 3 elements | 1,234.0 | 398.1 | 3.10× faster |
| eye | 2 × 2 | 1,035.5 | 333.0 | 3.11× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 363.7 | 116.9 | 3.11× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,192.5 | 383.0 | 3.11× faster |
| 3D vector negation | pre-existing rows | 384.4 | 123.4 | 3.12× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,933.4 | 620.4 | 3.12× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,157.0 | 371.0 | 3.12× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,443.5 | 462.5 | 3.12× faster |
| Output reuse: clip | 8 × 3, float64 | 1,848.1 | 591.5 | 3.12× faster |
| Output reuse: stack | 8 × 3, float64 | 2,236.7 | 715.1 | 3.13× faster |
| Array method: min | 3 elements | 519.3 | 165.9 | 3.13× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,850.5 | 1,228.5 | 3.13× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,880.0 | 1,235.5 | 3.14× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,327.0 | 421.5 | 3.15× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 5,567.7 | 1,767.6 | 3.15× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,339.5 | 425.0 | 3.15× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,823.0 | 1,212.5 | 3.15× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 6,131.0 | 1,943.5 | 3.15× faster |
| Array protocol: contains | 1,024 int64 elements | 1,799.0 | 570.2 | 3.16× faster |
| flatnonzero | 3 elements | 935.9 | 296.5 | 3.16× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,935.0 | 1,243.5 | 3.16× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,380.5 | 436.0 | 3.17× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,334.0 | 420.5 | 3.17× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 2,214.2 | 697.2 | 3.18× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,599.5 | 1,446.0 | 3.18× faster |
| ptp | 1,024 elements | 2,509.8 | 789.0 | 3.18× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 2,222.8 | 697.6 | 3.19× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 678.8 | 212.8 | 3.19× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,777.5 | 1,497.5 | 3.19× faster |
| Arguments: clip bounds | 512 × 3, float64 | 2,618.3 | 819.0 | 3.20× faster |
| nanmin | 1,024 elements, finite/NaN | 2,874.5 | 897.4 | 3.20× faster |
| round | 1,024 elements | 1,279.6 | 399.1 | 3.21× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 11,521.5 | 3,593.0 | 3.21× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,519.0 | 1,405.5 | 3.22× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 11,434.5 | 3,553.5 | 3.22× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,468.4 | 456.3 | 3.22× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 818.5 | 254.0 | 3.22× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,545.0 | 1,409.5 | 3.22× faster |
| Output reuse: ptp | 8 × 3, float64 | 3,070.1 | 951.8 | 3.23× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,337.5 | 1,342.0 | 3.23× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,485.0 | 1,387.0 | 3.23× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,540.5 | 1,404.0 | 3.23× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 12,430.5 | 3,840.5 | 3.24× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,549.5 | 1,405.0 | 3.24× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,316.0 | 406.0 | 3.24× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,528.0 | 1,396.0 | 3.24× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 12,269.0 | 3,782.5 | 3.24× faster |
| in-place power | 3 elements | 449.5 | 138.5 | 3.25× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,521.0 | 1,393.0 | 3.25× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 676.6 | 208.4 | 3.25× faster |
| Output reuse: fmin | 8 × 3, float64 | 684.8 | 210.4 | 3.25× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 12,451.5 | 3,825.5 | 3.25× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,337.0 | 410.5 | 3.26× faster |
| moveaxis | 1 × 3 | 2,054.3 | 629.9 | 3.26× faster |
| Output reuse: fmax | 8 × 3, float64 | 672.3 | 206.0 | 3.26× faster |
| Array method: prod | 3 elements | 673.1 | 206.2 | 3.26× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,344.0 | 411.5 | 3.27× faster |
| log10 | 1,024 elements | 9,359.8 | 2,865.3 | 3.27× faster |
| moveaxis | 16 × 64 | 2,057.5 | 629.3 | 3.27× faster |
| isposinf | 1,024 elements | 2,130.9 | 649.9 | 3.28× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 11,423.5 | 3,482.0 | 3.28× faster |
| Arguments: searchsorted right | 512 elements | 983.3 | 299.6 | 3.28× faster |
| cumsum | 1,024 elements | 3,850.4 | 1,171.2 | 3.29× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 2,861.1 | 868.5 | 3.29× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 1,194.8 | 362.2 | 3.30× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 11,526.5 | 3,482.0 | 3.31× faster |
| Output reuse: copysign | 512 × 3, float64 | 1,910.1 | 575.9 | 3.32× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 2,883.0 | 868.8 | 3.32× faster |
| diff | 3 elements | 1,728.4 | 519.8 | 3.33× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 3,544.9 | 1,065.9 | 3.33× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,920.9 | 577.2 | 3.33× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,492.5 | 448.2 | 3.33× faster |
| full like | 1,024 elements | 1,141.3 | 342.4 | 3.33× faster |
| 2D vector negation | pre-existing rows | 384.0 | 115.0 | 3.34× faster |
| Array method: sum | 1,024 elements | 775.6 | 232.2 | 3.34× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,395.0 | 417.5 | 3.34× faster |
| full | 1,024 elements | 1,003.7 | 299.5 | 3.35× faster |
| Array method: max | 3 elements | 550.8 | 164.2 | 3.35× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,502.1 | 447.0 | 3.36× faster |
| Output reuse: argmax | 8 × 3, float64 | 896.7 | 266.8 | 3.36× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 12,694.0 | 3,774.0 | 3.36× faster |
| in-place left shift | 1,024 elements | 1,147.0 | 340.5 | 3.37× faster |
| Output reuse: expm1 | 512 × 3, float64 | 11,571.0 | 3,433.7 | 3.37× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,626.0 | 1,668.5 | 3.37× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 11,084.5 | 3,286.0 | 3.37× faster |
| Output reuse: argmin | 8 × 3, float64 | 884.6 | 262.0 | 3.38× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 3,658.4 | 1,083.3 | 3.38× faster |
| Output reuse: log10 | 512 × 3, float64 | 13,677.3 | 4,048.5 | 3.38× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 10,843.0 | 3,204.5 | 3.38× faster |
| trace | 1 × 3 | 989.8 | 292.2 | 3.39× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,626.0 | 1,660.5 | 3.39× faster |
| sum method: out | 8 × 4 × 3, float64 | 1,824.6 | 538.4 | 3.39× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 13,204.5 | 3,894.0 | 3.39× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,609.0 | 1,653.5 | 3.39× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 11,763.5 | 3,462.0 | 3.40× faster |
| Output reuse: not equal | 8 × 3, float64 | 657.1 | 192.6 | 3.41× faster |
| rollaxis | 16 × 64 | 608.3 | 178.0 | 3.42× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,772.0 | 1,683.0 | 3.43× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 717.5 | 208.8 | 3.44× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,318.5 | 383.0 | 3.44× faster |
| Output reuse: equal | 8 × 3, float64 | 654.0 | 189.7 | 3.45× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 2,481.9 | 719.0 | 3.45× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 11,859.5 | 3,425.0 | 3.46× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 12,031.0 | 3,474.5 | 3.46× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,721.5 | 497.1 | 3.46× faster |
| Output reuse: degrees | 512 × 3, float64 | 2,419.4 | 697.5 | 3.47× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 6,369.0 | 1,836.0 | 3.47× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 11,933.0 | 3,437.5 | 3.47× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 13,188.5 | 3,794.5 | 3.48× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 20,994.5 | 6,038.0 | 3.48× faster |
| in-place bitwise and | 1,024 elements | 1,154.5 | 331.5 | 3.48× faster |
| Output reuse: positive | 512 × 3, float64 | 1,004.3 | 288.3 | 3.48× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 13,529.0 | 3,879.5 | 3.49× faster |
| take | 3 elements | 871.1 | 249.7 | 3.49× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 21,520.5 | 6,165.0 | 3.49× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 11,555.5 | 3,307.0 | 3.49× faster |
| eye | 32 × 32 | 1,487.7 | 425.7 | 3.49× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 19,645.5 | 5,614.5 | 3.50× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 10,821.5 | 3,091.5 | 3.50× faster |
| Output reuse: copysign | 8 × 3, float64 | 658.0 | 187.9 | 3.50× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 11,169.0 | 3,183.0 | 3.51× faster |
| cross | 1,024 × 3 | 22,729.2 | 6,474.9 | 3.51× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 6,241.5 | 1,778.0 | 3.51× faster |
| ix  | 1,024 elements | 1,889.3 | 538.1 | 3.51× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,609.0 | 1,311.5 | 3.51× faster |
| Arguments: index range | 8 × 3, float64 | 2,165.8 | 614.9 | 3.52× faster |
| Output reuse: cos | 512 × 3, float64 | 10,662.1 | 3,022.1 | 3.53× faster |
| where(condition): 2d | 512 × 2 | 5,496.6 | 1,557.9 | 3.53× faster |
| ravel multi index | 3 elements | 918.5 | 260.3 | 3.53× faster |
| Output reuse: greater equal | 8 × 3, float64 | 656.4 | 185.9 | 3.53× faster |
| Output reuse: less | 8 × 3, float64 | 661.2 | 187.2 | 3.53× faster |
| in-place bitwise xor | 1,024 elements | 1,156.5 | 327.0 | 3.54× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,189.0 | 336.0 | 3.54× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 19,956.5 | 5,637.5 | 3.54× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 11,170.5 | 3,155.0 | 3.54× faster |
| sin out | 512 elements | 4,005.6 | 1,131.1 | 3.54× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 873.5 | 246.5 | 3.54× faster |
| Output reuse: greater | 8 × 3, float64 | 669.0 | 188.7 | 3.55× faster |
| hstack | 1,024 elements | 1,876.0 | 529.0 | 3.55× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 3,578.4 | 1,006.8 | 3.55× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,499.0 | 1,265.5 | 3.56× faster |
| rollaxis | 1 × 3 | 632.5 | 177.9 | 3.56× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,755.0 | 1,055.0 | 3.56× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 872.5 | 245.0 | 3.56× faster |
| Output reuse: less equal | 8 × 3, float64 | 658.6 | 184.8 | 3.56× faster |
| int64 | scalar 3 | 290.5 | 81.2 | 3.58× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,561.0 | 1,554.0 | 3.58× faster |
| int64 | scalar 1,024 | 290.3 | 81.1 | 3.58× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,542.5 | 1,269.0 | 3.58× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,862.0 | 1,078.0 | 3.58× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 867.5 | 242.0 | 3.58× faster |
| nanmax | 1,024 elements, finite/NaN | 2,921.6 | 812.9 | 3.59× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 21,924.0 | 6,095.5 | 3.60× faster |
| degrees | 1,024 elements | 1,733.3 | 481.8 | 3.60× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 13,433.0 | 3,733.5 | 3.60× faster |
| sin | 1,024 elements | 6,795.6 | 1,886.7 | 3.60× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,846.0 | 1,066.0 | 3.61× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 6,292.9 | 1,742.9 | 3.61× faster |
| ix  | 3 elements | 1,877.9 | 519.9 | 3.61× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 27,761.5 | 7,674.0 | 3.62× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 899.5 | 248.5 | 3.62× faster |
| integer operator.positive | 1,024 elements, int64 | 649.0 | 179.2 | 3.62× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,495.0 | 1,239.5 | 3.63× faster |
| Output reuse: sum | 512 × 3, float64 | 8,893.6 | 2,444.0 | 3.64× faster |
| rad2deg | 1,024 elements | 1,756.6 | 482.5 | 3.64× faster |
| Arguments: clip aliases | 512 × 3, float64 | 3,364.4 | 921.9 | 3.65× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,024.0 | 1,100.5 | 3.66× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 12,923.0 | 3,529.0 | 3.66× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 21,644.5 | 5,903.5 | 3.67× faster |
| Arguments: index tuple | 8 × 3, float64 | 1,636.1 | 446.2 | 3.67× faster |
| linspace: endpoint=False | 512 samples | 4,639.8 | 1,265.2 | 3.67× faster |
| Output reuse: sin | 512 × 3, float64 | 10,364.1 | 2,819.1 | 3.68× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 3,213.0 | 871.7 | 3.69× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 12,914.5 | 3,502.5 | 3.69× faster |
| Arguments: index tuple | 512 × 3, float64 | 1,624.5 | 440.5 | 3.69× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,156.0 | 583.5 | 3.69× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,353.0 | 366.0 | 3.70× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 12,761.5 | 3,447.5 | 3.70× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,235.0 | 602.5 | 3.71× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 10,810.5 | 2,912.0 | 3.71× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 3,678.4 | 988.9 | 3.72× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 871.8 | 234.2 | 3.72× faster |
| stack | 3 elements | 1,881.0 | 505.1 | 3.72× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 2,010.0 | 539.3 | 3.73× faster |
| intp | scalar 1,024 | 305.0 | 81.8 | 3.73× faster |
| Array protocol: iter | 3 int64 elements | 572.1 | 153.1 | 3.74× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 12,813.0 | 3,421.0 | 3.75× faster |
| 2D vector addition | indexed row, tuple as left operand | 830.4 | 221.2 | 3.75× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,258.0 | 601.0 | 3.76× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 10,753.5 | 2,861.0 | 3.76× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,397.5 | 637.5 | 3.76× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 820.0 | 217.8 | 3.76× faster |
| argwhere | 1,024 elements | 5,160.0 | 1,370.5 | 3.77× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 5,070.5 | 1,345.0 | 3.77× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 938.0 | 248.5 | 3.77× faster |
| intp | scalar 3 | 309.2 | 81.8 | 3.78× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,271.0 | 599.5 | 3.79× faster |
| expand dims | 1,024 elements | 1,236.3 | 325.8 | 3.79× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,351.0 | 619.5 | 3.79× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,204.5 | 579.0 | 3.81× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,395.5 | 629.0 | 3.81× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 4,964.0 | 1,301.5 | 3.81× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 2,054.0 | 537.5 | 3.82× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 960.5 | 250.0 | 3.84× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 6,717.5 | 1,745.0 | 3.85× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,369.0 | 615.0 | 3.85× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,676.0 | 1,472.5 | 3.85× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 853.3 | 220.9 | 3.86× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,813.0 | 1,504.5 | 3.86× faster |
| expand dims | 3 elements | 1,261.3 | 326.4 | 3.86× faster |
| fabs | 1,024 elements | 1,757.3 | 454.2 | 3.87× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,342.0 | 604.5 | 3.87× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 2,171.5 | 560.0 | 3.88× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 858.1 | 221.2 | 3.88× faster |
| Output reuse: radians | 512 × 3, float64 | 2,387.2 | 614.0 | 3.89× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,576.5 | 1,432.5 | 3.89× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,021.5 | 519.0 | 3.89× faster |
| Array method: any | 1,024 elements | 1,440.4 | 369.2 | 3.90× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,321.5 | 595.0 | 3.90× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 848.7 | 217.3 | 3.91× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,305.0 | 590.0 | 3.91× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 1,530.0 | 391.5 | 3.91× faster |
| outer | 1,024 elements | 12,181.1 | 3,114.3 | 3.91× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,710.5 | 1,459.0 | 3.91× faster |
| 2D vector addition | indexed row, tuple as right operand | 852.9 | 217.8 | 3.92× faster |
| Output reuse: tan | 512 × 3, float64 | 11,275.0 | 2,873.5 | 3.92× faster |
| Arguments: searchsorted right | 8 elements | 947.8 | 241.1 | 3.93× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,335.5 | 594.0 | 3.93× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,242.0 | 570.0 | 3.93× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,333.5 | 592.5 | 3.94× faster |
| identity | 2 × 2 | 1,412.4 | 358.4 | 3.94× faster |
| ones | 1,024 elements | 1,054.6 | 267.2 | 3.95× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 2,170.5 | 549.0 | 3.95× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,219.5 | 560.5 | 3.96× faster |
| 3D vector addition | indexed row, tuple as left operand | 881.7 | 222.5 | 3.96× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 860.1 | 217.0 | 3.96× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,315.0 | 583.5 | 3.97× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,136.0 | 538.0 | 3.97× faster |
| repeat | 3 elements | 848.8 | 213.7 | 3.97× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,153.0 | 541.0 | 3.98× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,519.0 | 632.5 | 3.98× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,342.5 | 588.0 | 3.98× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,197.0 | 550.5 | 3.99× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 2,156.0 | 540.0 | 3.99× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 886.9 | 222.1 | 3.99× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 888.7 | 222.4 | 4.00× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,284.0 | 571.5 | 4.00× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,954.5 | 1,239.5 | 4.00× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,170.5 | 543.0 | 4.00× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,300.0 | 574.5 | 4.00× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,333.5 | 582.5 | 4.01× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,095.5 | 1,271.0 | 4.01× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 1,119.0 | 278.8 | 4.01× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 855.0 | 212.9 | 4.02× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,197.0 | 547.0 | 4.02× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 882.0 | 219.1 | 4.03× faster |
| Arguments: full like shape | 8 × 3, float64 | 1,168.8 | 290.1 | 4.03× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,355.5 | 584.5 | 4.03× faster |
| broadcast shapes | 3 elements | 1,107.6 | 274.6 | 4.03× faster |
| Arguments: prod dtype | 8 × 3, float64 | 2,150.2 | 531.5 | 4.05× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 9,473.7 | 2,337.1 | 4.05× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,102.0 | 518.5 | 4.05× faster |
| unique: return index | 512 elements | 14,579.9 | 3,596.3 | 4.05× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,210.5 | 298.5 | 4.06× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 869.6 | 214.3 | 4.06× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,364.5 | 581.5 | 4.07× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,085.5 | 512.5 | 4.07× faster |
| amin | 1,024 elements | 1,441.8 | 354.2 | 4.07× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,123.0 | 521.5 | 4.07× faster |
| broadcast shapes | 1,024 elements | 1,118.6 | 274.3 | 4.08× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,263.0 | 554.5 | 4.08× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,507.5 | 613.5 | 4.09× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,270.0 | 555.0 | 4.09× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 893.6 | 218.4 | 4.09× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,361.5 | 577.0 | 4.09× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 9,563.8 | 2,335.3 | 4.10× faster |
| amax | 1,024 elements | 1,456.3 | 354.7 | 4.11× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,182.0 | 531.0 | 4.11× faster |
| full | 3 elements | 701.6 | 170.7 | 4.11× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,247.0 | 546.0 | 4.12× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,311.5 | 318.5 | 4.12× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,461.5 | 597.5 | 4.12× faster |
| 3D vector addition | indexed row, tuple as right operand | 902.2 | 218.8 | 4.12× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,321.0 | 562.5 | 4.13× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,415.5 | 585.0 | 4.13× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,315.0 | 560.5 | 4.13× faster |
| tan | 1,024 elements | 8,100.8 | 1,961.0 | 4.13× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,185.5 | 529.0 | 4.13× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,263.0 | 547.5 | 4.13× faster |
| full like | 3 elements | 880.7 | 212.9 | 4.14× faster |
| identity | 32 × 32 | 1,867.3 | 451.0 | 4.14× faster |
| deg2rad | 1,024 elements | 1,724.5 | 416.4 | 4.14× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 2,496.0 | 600.0 | 4.16× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 2,388.0 | 574.0 | 4.16× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,508.0 | 602.5 | 4.16× faster |
| broadcast to | 3 elements | 2,075.6 | 498.3 | 4.17× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,477.5 | 594.5 | 4.17× faster |
| Arguments: ones like shape | 8 × 3, float64 | 1,155.7 | 277.0 | 4.17× faster |
| clip | 1,024 elements | 2,331.9 | 558.4 | 4.18× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 5,432.5 | 1,300.5 | 4.18× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,421.0 | 579.5 | 4.18× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 12,998.5 | 3,106.2 | 4.18× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,110.5 | 504.0 | 4.19× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 2,400.0 | 573.0 | 4.19× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,304.0 | 550.0 | 4.19× faster |
| radians | 1,024 elements | 1,744.8 | 416.3 | 4.19× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,519.0 | 600.5 | 4.19× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,324.0 | 553.5 | 4.20× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,227.5 | 530.5 | 4.20× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,312.5 | 550.5 | 4.20× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 5,418.0 | 1,289.5 | 4.20× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 5,507.5 | 1,309.5 | 4.21× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,284.5 | 543.0 | 4.21× faster |
| Output reuse: cumprod | 512 × 3, float64 | 8,540.8 | 2,028.0 | 4.21× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,472.5 | 1,061.5 | 4.21× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,412.5 | 572.5 | 4.21× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,306.5 | 546.5 | 4.22× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,174.5 | 515.0 | 4.22× faster |
| broadcast to | 1,024 elements | 2,081.4 | 492.5 | 4.23× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,508.0 | 591.5 | 4.24× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 2,942.9 | 693.6 | 4.24× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 5,267.0 | 1,240.0 | 4.25× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,541.5 | 596.0 | 4.26× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,425.5 | 1,037.5 | 4.27× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,318.5 | 309.0 | 4.27× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,361.5 | 553.0 | 4.27× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,224.5 | 520.5 | 4.27× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 5,148.0 | 1,204.0 | 4.28× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,361.0 | 552.0 | 4.28× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 5,236.0 | 1,224.0 | 4.28× faster |
| Output reuse: std | 512 × 3, float64 | 29,432.6 | 6,872.6 | 4.28× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 5,482.5 | 1,279.5 | 4.28× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,300.5 | 536.0 | 4.29× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,373.0 | 551.0 | 4.31× faster |
| Output reuse: cumsum | 512 × 3, float64 | 8,411.3 | 1,952.2 | 4.31× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,485.5 | 576.0 | 4.32× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,349.0 | 543.5 | 4.32× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 5,245.5 | 1,213.5 | 4.32× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,117.5 | 258.5 | 4.32× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,335.0 | 540.0 | 4.32× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,286.5 | 297.5 | 4.32× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,815.9 | 419.7 | 4.33× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,225.0 | 513.5 | 4.33× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 2,154.5 | 496.5 | 4.34× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,350.5 | 541.0 | 4.34× faster |
| positive | 1,024 elements | 825.0 | 189.8 | 4.35× faster |
| Output reuse: var | 512 × 3, float64 | 28,200.3 | 6,484.9 | 4.35× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,411.0 | 553.5 | 4.36× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,155.0 | 494.5 | 4.36× faster |
| Output reuse: fabs | 512 × 3, float64 | 2,392.2 | 548.7 | 4.36× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,715.8 | 392.9 | 4.37× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,218.5 | 508.0 | 4.37× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 2,332.5 | 534.0 | 4.37× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,339.5 | 535.0 | 4.37× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,300.0 | 525.5 | 4.38× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,112.0 | 253.5 | 4.39× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,078.0 | 473.0 | 4.39× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,421.5 | 550.5 | 4.40× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,498.5 | 566.0 | 4.41× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,296.5 | 520.0 | 4.42× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,416.0 | 547.0 | 4.42× faster |
| Output reuse: mean | 512 × 3, float64 | 11,387.0 | 2,576.9 | 4.42× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 6,065.0 | 1,371.5 | 4.42× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,277.5 | 514.5 | 4.43× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,250.0 | 508.0 | 4.43× faster |
| meshgrid | two 32-element vectors | 11,397.8 | 2,572.4 | 4.43× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 3,288.5 | 742.1 | 4.43× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 2,465.0 | 556.0 | 4.43× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 2,761.5 | 622.8 | 4.43× faster |
| Arguments: std dtype | 512 × 3, float64 | 29,515.5 | 6,644.4 | 4.44× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 2,812.7 | 631.4 | 4.45× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 6,407.5 | 1,435.0 | 4.47× faster |
| Arguments: std correction | 512 × 3, float64 | 29,540.2 | 6,614.0 | 4.47× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,867.5 | 418.1 | 4.47× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,435.5 | 545.0 | 4.47× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,223.5 | 497.5 | 4.47× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,250.5 | 503.0 | 4.47× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,380.0 | 531.0 | 4.48× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,322.5 | 518.0 | 4.48× faster |
| Arguments: index memoryview | 512 × 3, float64 | 7,511.2 | 1,674.3 | 4.49× faster |
| Arguments: std ddof | 512 × 3, float64 | 29,622.0 | 6,601.7 | 4.49× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,399.0 | 533.0 | 4.50× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,452.0 | 544.0 | 4.51× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,398.5 | 532.0 | 4.51× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 5,169.5 | 1,146.0 | 4.51× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,337.0 | 518.0 | 4.51× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,479.0 | 549.0 | 4.52× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 3,455.5 | 764.5 | 4.52× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 5,312.0 | 1,175.0 | 4.52× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,111.0 | 245.5 | 4.53× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 4,885.0 | 1,077.5 | 4.53× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 5,192.0 | 1,145.0 | 4.53× faster |
| Arguments: var ddof | 512 × 3, float64 | 28,667.8 | 6,316.2 | 4.54× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,415.0 | 532.0 | 4.54× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,231.5 | 491.5 | 4.54× faster |
| determinant | 32 × 32 | 9,701.9 | 2,135.6 | 4.54× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,418.5 | 531.5 | 4.55× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,149.5 | 252.5 | 4.55× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,142.5 | 470.5 | 4.55× faster |
| Arguments: var correction | 512 × 3, float64 | 28,653.1 | 6,281.9 | 4.56× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,307.0 | 505.5 | 4.56× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 28,727.0 | 6,292.5 | 4.57× faster |
| Arguments: var dtype | 512 × 3, float64 | 28,714.3 | 6,288.5 | 4.57× faster |
| linalg.det | 32 × 32 | 9,723.2 | 2,128.1 | 4.57× faster |
| ones like | 1,024 elements | 1,343.5 | 293.9 | 4.57× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 5,305.5 | 1,160.5 | 4.57× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 1,127.0 | 246.5 | 4.57× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,391.5 | 522.5 | 4.58× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,845.5 | 621.5 | 4.58× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 5,157.5 | 1,126.0 | 4.58× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 672.1 | 146.6 | 4.58× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,448.5 | 534.0 | 4.59× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,534.5 | 552.5 | 4.59× faster |
| 2D vector addition | existing row, tuple as left operand | 690.9 | 150.1 | 4.60× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,486.0 | 540.0 | 4.60× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 4,906.0 | 1,064.5 | 4.61× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,436.5 | 528.5 | 4.61× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,352.0 | 510.0 | 4.61× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,284.0 | 495.0 | 4.61× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 4,840.5 | 1,049.0 | 4.61× faster |
| vecdot | 3 elements | 711.7 | 154.1 | 4.62× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,208.0 | 261.5 | 4.62× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 5,394.0 | 1,166.5 | 4.62× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,110.0 | 240.0 | 4.62× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 5,484.0 | 1,185.5 | 4.63× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,500.0 | 540.0 | 4.63× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,471.0 | 533.5 | 4.63× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 1,108.0 | 239.0 | 4.64× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 28,836.0 | 6,217.0 | 4.64× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,277.0 | 490.0 | 4.65× faster |
| 2D vector subtraction | existing row, tuple as left operand | 691.2 | 148.6 | 4.65× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 4,896.5 | 1,052.0 | 4.65× faster |
| matmul | 3 elements | 779.3 | 167.4 | 4.66× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 694.6 | 149.2 | 4.66× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,413.0 | 517.5 | 4.66× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,440.0 | 523.0 | 4.67× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 2,337.5 | 501.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,426.0 | 519.5 | 4.67× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,401.5 | 514.0 | 4.67× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,314.0 | 494.0 | 4.68× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,298.5 | 490.0 | 4.69× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,209.0 | 470.5 | 4.70× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,386.5 | 506.0 | 4.72× faster |
| 2D vector addition | existing row, tuple as right operand | 690.3 | 146.3 | 4.72× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,442.5 | 517.0 | 4.72× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 2,280.5 | 482.5 | 4.73× faster |
| 2D vector subtraction | existing row, tuple as right operand | 685.5 | 144.7 | 4.74× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 3,380.2 | 713.5 | 4.74× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 702.7 | 148.2 | 4.74× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 5,336.5 | 1,122.0 | 4.76× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 691.7 | 145.4 | 4.76× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 24,895.5 | 5,227.5 | 4.76× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 954.3 | 200.3 | 4.76× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,940.5 | 617.0 | 4.77× faster |
| Arguments: array split axis | 512 × 3, float64 | 5,255.0 | 1,101.7 | 4.77× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 676.6 | 141.7 | 4.77× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,177.5 | 246.5 | 4.78× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,115.5 | 233.5 | 4.78× faster |
| 3D vector addition | existing row, tuple as left operand | 725.8 | 151.6 | 4.79× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,421.0 | 505.0 | 4.79× faster |
| 3D vector subtraction | existing row, tuple as left operand | 721.7 | 149.7 | 4.82× faster |
| Arguments: array split axis | 8 × 3, float64 | 5,282.4 | 1,094.3 | 4.83× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,473.0 | 511.5 | 4.83× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,130.0 | 233.5 | 4.84× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 727.6 | 150.3 | 4.84× faster |
| where | 3 elements | 817.5 | 168.4 | 4.85× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 4,727.5 | 968.5 | 4.88× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 4,689.0 | 960.0 | 4.88× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,395.0 | 490.0 | 4.89× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 2,629.8 | 537.4 | 4.89× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,392.0 | 488.5 | 4.90× faster |
| 3D vector subtraction | existing row, tuple as right operand | 718.2 | 146.1 | 4.92× faster |
| Arguments: diff order axis | 8 × 3, float64 | 3,889.8 | 790.9 | 4.92× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 6,697.0 | 1,360.5 | 4.92× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 25,091.5 | 5,096.7 | 4.92× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,383.0 | 484.0 | 4.92× faster |
| 3D vector addition | existing row, tuple as right operand | 726.0 | 147.4 | 4.93× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 2,642.8 | 534.7 | 4.94× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,772.7 | 560.8 | 4.94× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 727.0 | 146.5 | 4.96× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 3,456.0 | 696.0 | 4.97× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 709.1 | 142.8 | 4.97× faster |
| zeros like: dtype=bool | 8 elements | 1,025.8 | 206.4 | 4.97× faster |
| Arguments: prod dtype | 512 × 3, float64 | 9,622.6 | 1,925.9 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,264.5 | 452.5 | 5.00× faster |
| array split | 1,024 elements | 5,814.4 | 1,161.5 | 5.01× faster |
| interp.unordered | 1,024 elements | 61,614.8 | 12,285.6 | 5.02× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 4,722.5 | 941.0 | 5.02× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,290.5 | 454.0 | 5.05× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,414.5 | 476.0 | 5.07× faster |
| outer | 3 elements | 1,759.2 | 346.7 | 5.07× faster |
| Array protocol: repr | 1,024 int64 elements | 29,952.9 | 5,871.7 | 5.10× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 4,602.5 | 902.0 | 5.10× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,454.0 | 479.0 | 5.12× faster |
| Array method: sum | 3 elements | 547.5 | 106.2 | 5.16× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 41,307.0 | 8,008.0 | 5.16× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 1,363.8 | 263.7 | 5.17× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,444.0 | 471.0 | 5.19× faster |
| searchsorted | 3 elements | 881.3 | 169.6 | 5.20× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,390.0 | 459.5 | 5.20× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 24,266.0 | 4,647.5 | 5.22× faster |
| Array method: mean | 1,024 elements | 2,277.2 | 435.7 | 5.23× faster |
| split | 1,024 elements | 6,441.3 | 1,223.3 | 5.27× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 9,954.3 | 1,888.0 | 5.27× faster |
| arctan2 | 1,024 elements | 16,671.7 | 3,154.7 | 5.28× faster |
| sum function: out | 8 × 4 × 3, float64 | 2,636.4 | 495.2 | 5.32× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 4,009.2 | 752.9 | 5.33× faster |
| sinh | 1,024 elements | 13,895.4 | 2,607.6 | 5.33× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,352.0 | 439.0 | 5.36× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,290.0 | 426.5 | 5.37× faster |
| around | 3 elements | 944.4 | 175.7 | 5.38× faster |
| meshgrid | two 3-element vectors | 10,305.8 | 1,898.8 | 5.43× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 8,604.6 | 1,579.2 | 5.45× faster |
| zeros like: dtype=int | 8 elements | 1,027.3 | 188.0 | 5.46× faster |
| zeros like: dtype=bool | 512 elements | 1,104.1 | 202.0 | 5.47× faster |
| array split | 3 elements | 5,084.1 | 927.8 | 5.48× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 40,849.0 | 7,391.5 | 5.53× faster |
| argsort | 3 elements, non-monotonic | 1,134.5 | 204.5 | 5.55× faster |
| zeros like: dtype=float | 8 elements | 1,035.3 | 186.4 | 5.55× faster |
| split | 3 elements | 5,712.2 | 1,027.9 | 5.56× faster |
| integer operator.matmul | 3 elements, int64 | 792.9 | 139.8 | 5.67× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 5,533.3 | 975.0 | 5.68× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 5,050.3 | 885.9 | 5.70× faster |
| Output reuse: sinh | 512 × 3, float64 | 21,106.9 | 3,691.8 | 5.72× faster |
| Array method: all | 3 elements | 1,030.8 | 178.7 | 5.77× faster |
| Arguments: interp period | 8 elements | 9,387.1 | 1,625.7 | 5.77× faster |
| zeros like: dtype=int | 512 elements | 1,275.0 | 220.4 | 5.78× faster |
| inner | 3 elements | 723.1 | 124.4 | 5.81× faster |
| linspace: array endpoints, axis=1 | 512 samples | 22,769.1 | 3,910.6 | 5.82× faster |
| in-place left shift | 3 elements | 872.0 | 148.5 | 5.87× faster |
| argmin | 3 elements | 911.9 | 154.5 | 5.90× faster |
| interp.periodic | 3 elements | 8,950.6 | 1,515.2 | 5.91× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 18,092.2 | 3,055.7 | 5.92× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 2,824.4 | 474.5 | 5.95× faster |
| zeros like: dtype=float | 512 elements | 1,310.7 | 219.1 | 5.98× faster |
| argmax | 3 elements | 914.4 | 152.8 | 5.98× faster |
| array | 1,024 elements | 30,220.7 | 5,039.6 | 6.00× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 67,734.5 | 11,252.0 | 6.02× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 61,683.0 | 10,130.6 | 6.09× faster |
| isclose | 1,024 elements | 17,102.2 | 2,807.2 | 6.09× faster |
| 2D vector cross product | pre-existing rows | 444.6 | 72.5 | 6.13× faster |
| Array method: mean | 3 elements | 1,895.1 | 307.9 | 6.15× faster |
| operator.matmul | 3 elements | 796.3 | 128.8 | 6.18× faster |
| tile | 1,024 elements | 2,727.7 | 440.0 | 6.20× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 2,138.5 | 344.5 | 6.21× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 3,651.5 | 587.5 | 6.22× faster |
| sum | 1,024 elements | 1,519.3 | 243.6 | 6.24× faster |
| in-place right shift | 3 elements | 889.0 | 142.5 | 6.24× faster |
| sort | 1,024 elements, non-monotonic, repeated | 20,445.0 | 3,255.8 | 6.28× faster |
| in-place bitwise xor | 3 elements | 886.0 | 140.0 | 6.33× faster |
| Arguments: clip aliases | 8 × 3, float64 | 2,196.3 | 346.3 | 6.34× faster |
| in-place bitwise and | 3 elements | 886.0 | 139.5 | 6.35× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,775.2 | 279.0 | 6.36× faster |
| in-place bitwise or | 3 elements | 890.5 | 138.5 | 6.43× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,332.0 | 362.5 | 6.43× faster |
| Output reuse: nansum | 512 × 3, float64 | 13,051.2 | 2,028.7 | 6.43× faster |
| Arguments: sort descending | 8 × 3, float64 | 2,576.8 | 399.4 | 6.45× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,501.0 | 386.0 | 6.48× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 76,798.2 | 11,750.3 | 6.54× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 3,707.0 | 565.5 | 6.56× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 3,634.5 | 553.5 | 6.57× faster |
| Output reuse: ptp | 512 × 3, float64 | 36,658.7 | 5,579.9 | 6.57× faster |
| ones like | 3 elements | 1,070.5 | 162.6 | 6.58× faster |
| hstack | 3 elements | 1,257.8 | 190.8 | 6.59× faster |
| Output reuse: logical xor | 8 × 3, float64 | 1,684.2 | 254.7 | 6.61× faster |
| round | 3 elements | 864.8 | 130.6 | 6.62× faster |
| Output reuse: all | 512 × 3, float64 | 8,263.7 | 1,247.3 | 6.63× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,458.0 | 370.5 | 6.63× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,232.5 | 336.5 | 6.63× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,323.0 | 350.0 | 6.64× faster |
| result type | 1,024 elements | 484.5 | 72.9 | 6.65× faster |
| ptp | 3 elements | 2,048.7 | 306.1 | 6.69× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 4,214.8 | 629.1 | 6.70× faster |
| std | 1,024 elements | 11,179.1 | 1,658.0 | 6.74× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,337.5 | 346.5 | 6.75× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,250.0 | 333.5 | 6.75× faster |
| Output reuse: sum | 8 × 3, float64 | 1,838.9 | 272.0 | 6.76× faster |
| Output reuse: nanmax | 512 × 3, float64 | 19,998.6 | 2,946.2 | 6.79× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 62,970.6 | 9,276.0 | 6.79× faster |
| Output reuse: logical and | 8 × 3, float64 | 1,648.5 | 241.8 | 6.82× faster |
| linspace | 1,024 elements | 5,147.8 | 754.3 | 6.82× faster |
| zeros like | 1,024 elements | 1,213.6 | 177.6 | 6.83× faster |
| cumsum | 3 elements | 1,274.3 | 185.4 | 6.87× faster |
| ravel multi index | 1,024 elements | 5,787.6 | 841.5 | 6.88× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,296.5 | 332.0 | 6.92× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 2,845.5 | 407.5 | 6.98× faster |
| Output reuse: isneginf | 8 × 3, float64 | 1,228.7 | 175.8 | 6.99× faster |
| isneginf | 3 elements | 1,199.1 | 170.5 | 7.03× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,123.0 | 298.0 | 7.12× faster |
| ones | 3 elements | 764.4 | 106.9 | 7.15× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,239.0 | 311.0 | 7.20× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,169.0 | 301.0 | 7.21× faster |
| indices | 2 × 2 | 2,260.8 | 313.4 | 7.21× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,484.3 | 205.2 | 7.23× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,359.5 | 326.0 | 7.24× faster |
| unique: return index, return counts, return inverse | 512 elements | 32,126.0 | 4,417.0 | 7.27× faster |
| mean method: out | 8 × 4 × 3, float64 | 4,267.8 | 586.7 | 7.27× faster |
| Output reuse: nanmin | 512 × 3, float64 | 20,027.6 | 2,752.4 | 7.28× faster |
| linspace: dtype=int64 | 8 samples | 5,581.6 | 763.9 | 7.31× faster |
| Output reuse: amin | 512 × 3, float64 | 18,796.4 | 2,571.7 | 7.31× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,794.4 | 245.0 | 7.32× faster |
| Arguments: unique options | 512 elements | 31,486.0 | 4,279.7 | 7.36× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 14,490.0 | 1,963.3 | 7.38× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 4,480.1 | 606.6 | 7.39× faster |
| Output reuse: prod | 8 × 3, float64 | 1,801.5 | 243.8 | 7.39× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,467.0 | 333.5 | 7.40× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,266.0 | 303.5 | 7.47× faster |
| diagflat | 32 elements | 4,215.6 | 563.3 | 7.48× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 11,717.0 | 1,555.0 | 7.54× faster |
| Output reuse: all | 8 × 3, float64 | 1,868.6 | 246.2 | 7.59× faster |
| random.uniform | 3 elements | 1,654.8 | 218.0 | 7.59× faster |
| Output reuse: amax | 8 × 3, float64 | 2,037.2 | 268.1 | 7.60× faster |
| clip | 3 elements | 1,721.0 | 224.4 | 7.67× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 4,294.9 | 559.7 | 7.67× faster |
| Output reuse: amin | 8 × 3, float64 | 2,065.5 | 269.0 | 7.68× faster |
| Output reuse: any | 8 × 3, float64 | 1,855.9 | 240.1 | 7.73× faster |
| zeros like | 3 elements | 917.2 | 117.1 | 7.83× faster |
| Output reuse: logical or | 8 × 3, float64 | 1,662.4 | 211.7 | 7.85× faster |
| nansum | 1,024 elements, finite/NaN | 7,002.9 | 889.0 | 7.88× faster |
| 2D vector dot product | pre-existing rows | 543.4 | 68.6 | 7.92× faster |
| diagflat | 3 elements | 3,698.1 | 466.4 | 7.93× faster |
| 3D vector dot product | pre-existing rows | 546.1 | 68.8 | 7.94× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 4,762.2 | 596.9 | 7.98× faster |
| dot | 3 elements | 543.1 | 67.4 | 8.06× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 15,552.0 | 1,922.0 | 8.09× faster |
| any | 3 elements | 1,801.0 | 221.7 | 8.12× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 15,327.0 | 1,866.5 | 8.21× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 14,947.5 | 1,813.0 | 8.24× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 15,277.5 | 1,849.0 | 8.26× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,472.7 | 177.6 | 8.29× faster |
| Output reuse: amax | 512 × 3, float64 | 18,835.0 | 2,263.5 | 8.32× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 15,259.0 | 1,827.0 | 8.35× faster |
| mean | 1,024 elements | 2,616.7 | 311.4 | 8.40× faster |
| prod | 3 elements | 1,301.7 | 153.4 | 8.49× faster |
| unique: return index | 8 elements | 4,722.5 | 552.1 | 8.55× faster |
| unique with inverse indices | 512 elements, int64, reversed | 29,708.0 | 3,426.5 | 8.67× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 5,045.0 | 580.5 | 8.69× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 4,887.7 | 560.9 | 8.71× faster |
| cumprod | 3 elements | 1,228.0 | 140.2 | 8.76× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,563.2 | 178.3 | 8.77× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 20,219.0 | 2,278.5 | 8.87× faster |
| mean function: out | 8 × 4 × 3, float64 | 4,918.0 | 550.1 | 8.94× faster |
| squared length | 3 elements | 584.6 | 65.3 | 8.95× faster |
| isposinf | 3 elements | 1,515.8 | 169.1 | 8.96× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 19,823.5 | 2,206.7 | 8.98× faster |
| linalg.det | 3 × 3 | 2,411.1 | 266.6 | 9.04× faster |
| Arguments: index memoryview | 8 × 3, float64 | 1,693.7 | 186.7 | 9.07× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 19,856.8 | 2,187.7 | 9.08× faster |
| determinant | 3 × 3 | 2,416.7 | 265.9 | 9.09× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 15,151.5 | 1,652.0 | 9.17× faster |
| 3D vector squared length | pre-existing rows | 593.8 | 64.5 | 9.21× faster |
| 2D vector squared length | pre-existing rows | 592.6 | 64.0 | 9.26× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 8,998.3 | 965.5 | 9.32× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 4,918.5 | 525.3 | 9.36× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,816.7 | 193.3 | 9.40× faster |
| linspace: dtype=float64 | 8 samples | 4,895.6 | 519.4 | 9.43× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 27,141.5 | 2,878.0 | 9.43× faster |
| linspace: dtype=bool | 8 samples | 5,248.8 | 555.7 | 9.45× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,830.4 | 190.8 | 9.59× faster |
| any | 1,024 elements | 2,140.8 | 221.3 | 9.67× faster |
| linspace: endpoint=False | 8 samples | 3,902.4 | 394.8 | 9.88× faster |
| Output reuse: prod | 512 × 3, float64 | 8,666.9 | 872.9 | 9.93× faster |
| Output reuse: any | 512 × 3, float64 | 7,472.3 | 739.8 | 10.10× faster |
| allclose | 1,024 elements | 18,873.8 | 1,866.5 | 10.11× faster |
| linspace: retstep=True | 8 samples | 4,326.9 | 419.3 | 10.32× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 2,007.0 | 193.2 | 10.39× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 111,877.0 | 10,580.4 | 10.57× faster |
| Output reuse: nanmax | 8 × 3, float64 | 2,961.9 | 277.6 | 10.67× faster |
| sum | 3 elements | 1,244.1 | 116.1 | 10.72× faster |
| Output reuse: nanmin | 8 × 3, float64 | 2,928.3 | 272.2 | 10.76× faster |
| amax | 3 elements | 1,221.1 | 113.3 | 10.78× faster |
| amin | 3 elements | 1,231.0 | 113.8 | 10.82× faster |
| vector norm: ord=3, axis=0 | 8 elements | 3,809.6 | 350.5 | 10.87× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 3,771.1 | 346.5 | 10.88× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 2,832.1 | 254.4 | 11.13× faster |
| tile | 3 elements | 2,229.1 | 198.6 | 11.22× faster |
| unravel index | 1,024 elements | 15,373.5 | 1,349.9 | 11.39× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 12,269.5 | 1,067.0 | 11.50× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 12,018.0 | 1,040.0 | 11.56× faster |
| unique with inverse indices | 512 elements, float64, reversed | 28,531.0 | 2,359.5 | 12.09× faster |
| mean | 3 elements | 2,252.9 | 184.8 | 12.19× faster |
| nansum | 3 elements, finite/NaN | 3,626.8 | 296.0 | 12.25× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 12,421.5 | 1,013.5 | 12.26× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 12,264.5 | 985.5 | 12.44× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 16,126.2 | 1,293.9 | 12.46× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 4,657.0 | 366.0 | 12.72× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 13,313.0 | 1,032.5 | 12.89× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 60,538.4 | 4,694.4 | 12.90× faster |
| all | 3 elements | 1,673.9 | 129.6 | 12.92× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 13,332.5 | 1,026.5 | 12.99× faster |
| roll | 1,024 elements | 6,278.1 | 482.9 | 13.00× faster |
| distance | 3 elements | 1,556.2 | 119.5 | 13.02× faster |
| 3D vector squared distance | pre-existing rows | 984.9 | 75.2 | 13.10× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 13,042.5 | 994.0 | 13.12× faster |
| 3D vector distance | pre-existing rows | 1,569.3 | 119.3 | 13.15× faster |
| linalg.norm | 3 elements | 1,027.2 | 78.0 | 13.17× faster |
| squared distance | 3 elements | 1,155.4 | 87.5 | 13.20× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 27,141.5 | 2,040.5 | 13.30× faster |
| 2D vector squared distance | pre-existing rows | 993.9 | 74.6 | 13.32× faster |
| argwhere | 3 elements | 1,940.8 | 145.3 | 13.36× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 63,061.8 | 4,698.6 | 13.42× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 13,195.5 | 981.0 | 13.45× faster |
| 2D vector distance | pre-existing rows | 1,585.0 | 117.7 | 13.47× faster |
| random.seed | seed value | 1,369.3 | 101.4 | 13.50× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 63,431.6 | 4,685.5 | 13.54× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 62,870.0 | 4,635.2 | 13.56× faster |
| 2D vector length (norm) | pre-existing rows | 1,070.4 | 78.8 | 13.58× faster |
| Output reuse: logical or | 512 × 3, float64 | 2,977.4 | 216.5 | 13.75× faster |
| 3D vector length (norm) | pre-existing rows | 1,074.4 | 77.8 | 13.81× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 4,526.0 | 325.5 | 13.90× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 65,247.6 | 4,662.1 | 14.00× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 65,369.7 | 4,639.6 | 14.09× faster |
| Output reuse: mean | 8 × 3, float64 | 3,858.3 | 273.6 | 14.10× faster |
| unique: axis=0, return counts | 512 × 2 | 198,694.2 | 14,012.2 | 14.18× faster |
| vector norm: ord=0, axis=0 | 8 elements | 2,540.0 | 171.4 | 14.82× faster |
| normalize | 3 elements | 1,759.2 | 117.6 | 14.96× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 282,466.5 | 18,818.9 | 15.01× faster |
| unique: axis=0, return index | 512 × 2 | 206,449.8 | 13,747.8 | 15.02× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 12,030.0 | 788.5 | 15.26× faster |
| roll | 3 elements | 5,704.2 | 367.9 | 15.50× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 11,931.5 | 768.5 | 15.53× faster |
| random.randint | 3 elements | 4,304.3 | 272.5 | 15.80× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 11,946.0 | 752.0 | 15.89× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 11,654.0 | 727.5 | 16.02× faster |
| 3D vector normalization | pre-existing rows | 1,882.7 | 117.4 | 16.04× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 231,289.9 | 14,388.8 | 16.07× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 74,190.0 | 4,612.8 | 16.08× faster |
| linspace | 3 elements | 4,099.1 | 252.5 | 16.23× faster |
| 2D vector normalization | pre-existing rows | 1,881.6 | 115.5 | 16.29× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 3,155.6 | 192.8 | 16.37× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 12,618.0 | 760.0 | 16.60× faster |
| Output reuse: var | 8 × 3, float64 | 9,680.8 | 577.4 | 16.77× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 12,823.0 | 759.0 | 16.89× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 12,544.5 | 722.5 | 17.36× faster |
| mean method: out | 512 × 4 × 3, float64 | 60,926.9 | 3,499.1 | 17.41× faster |
| Output reuse: nansum | 8 × 3, float64 | 4,639.5 | 265.6 | 17.47× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 61,244.8 | 3,499.8 | 17.50× faster |
| nanmin | 3 elements, finite/NaN | 2,442.1 | 139.3 | 17.53× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 12,568.5 | 709.5 | 17.71× faster |
| Output reuse: std | 8 × 3, float64 | 10,144.1 | 571.8 | 17.74× faster |
| linspace: array endpoints, axis=1 | 8 samples | 14,719.2 | 819.5 | 17.96× faster |
| unique: return counts | 8 elements | 8,950.9 | 496.5 | 18.03× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 63,479.7 | 3,514.6 | 18.06× faster |
| mean function: out | 512 × 4 × 3, float64 | 63,186.4 | 3,494.2 | 18.08× faster |
| nanmax | 3 elements, finite/NaN | 2,518.0 | 138.7 | 18.15× faster |
| Arguments: unique equal nan | 8 elements | 8,536.6 | 456.1 | 18.72× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 10,708.5 | 529.5 | 20.22× faster |
| Arguments: var ddof | 8 × 3, float64 | 10,030.9 | 487.5 | 20.58× faster |
| sum function: out | 512 × 4 × 3, float64 | 58,706.0 | 2,851.3 | 20.59× faster |
| Array protocol: contains | 3 int64 elements | 1,402.6 | 67.4 | 20.81× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 10,853.5 | 511.5 | 21.22× faster |
| Arguments: var correction | 8 × 3, float64 | 9,845.8 | 456.6 | 21.56× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 11,353.5 | 525.0 | 21.63× faster |
| Arguments: std ddof | 8 × 3, float64 | 10,393.7 | 463.7 | 22.41× faster |
| Arguments: std correction | 8 × 3, float64 | 10,188.8 | 449.7 | 22.66× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 11,323.5 | 496.0 | 22.83× faster |
| Arguments: var dtype | 8 × 3, float64 | 9,955.1 | 435.1 | 22.88× faster |
| unique: return index, return counts, return inverse | 8 elements | 18,524.6 | 798.0 | 23.21× faster |
| Arguments: std dtype | 8 × 3, float64 | 10,380.6 | 427.0 | 24.31× faster |
| Arguments: unique options | 8 elements | 18,729.4 | 746.4 | 25.09× faster |
| isclose | 3 elements | 13,170.3 | 512.1 | 25.72× faster |
| unique with inverse indices | 8 elements, int64, reversed | 12,971.0 | 502.0 | 25.84× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 12,717.5 | 491.0 | 25.90× faster |
| unique | 3 elements | 7,358.0 | 269.9 | 27.26× faster |
| unique with inverse indices | 8 elements, float64, reversed | 14,253.5 | 495.5 | 28.77× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 14,467.0 | 502.5 | 28.79× faster |
| sum method: out | 512 × 4 × 3, float64 | 57,642.6 | 1,985.6 | 29.03× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 57,806.9 | 1,983.7 | 29.14× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 59,034.0 | 1,913.6 | 30.85× faster |
| std | 3 elements | 9,533.2 | 284.3 | 33.53× faster |
| allclose | 3 elements | 15,080.9 | 349.7 | 43.13× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 42,146.6 | 872.3 | 48.32× faster |
| unique: axis=0, return index | 8 × 2 | 32,669.5 | 635.3 | 51.42× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 51,711.0 | 865.8 | 59.73× faster |
| unique: axis=0, return counts | 8 × 2 | 39,207.2 | 656.0 | 59.77× faster |
| cross | 3 elements | 14,847.9 | 126.9 | 117.00× faster |
| 3D vector cross product | pre-existing rows | 14,873.9 | 126.6 | 117.49× faster |
| Array protocol: repr | 3 int64 elements | 19,527.6 | 98.4 | 198.45× faster |
| coplanar | 4 points | 20,108.9 | 69.3 | 290.17× faster |
| coplanar | 1,024 points | 1,085,378.9 | 1,702.0 | 637.71× faster |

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
