# nvarray full benchmark (x86_64, linux)

**2026-12-15 18:55 MST** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1930/1997**
Median nvarray vs NumPy: **2.63× faster** · Average nvarray vs NumPy: **4.65× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| Output reuse: remainder **NumPy wins** | 512 × 3, float64 | 12,188.8 | 34,309.2 | 2.81× slower |
| Output reuse: divmod **NumPy wins** | 512 × 3, float64 | 15,386.3 | 37,785.1 | 2.46× slower |
| random.rand **NumPy wins** | 1,024 elements | 6,196.9 | 12,455.1 | 2.01× slower |
| Output reuse: not equal **NumPy wins** | 512 × 3, float64 | 873.4 | 1,668.5 | 1.91× slower |
| random.uniform **NumPy wins** | 1,024 elements | 7,850.4 | 12,566.9 | 1.60× slower |
| right shift **NumPy wins** | 1,024 elements | 742.2 | 1,169.3 | 1.58× slower |
| Output reuse: floor divide **NumPy wins** | 512 × 3, float64 | 13,696.7 | 21,458.6 | 1.57× slower |
| Output reuse: equal **NumPy wins** | 512 × 3, float64 | 840.3 | 1,243.0 | 1.48× slower |
| 2D reflected right shift **NumPy wins** | 48 × 64 int64, contiguous, scalar 17 | 1,969.0 | 2,799.0 | 1.42× slower |
| count nonzero **NumPy wins** | 1,024 elements | 784.0 | 1,104.0 | 1.41× slower |
| operator.right shift **NumPy wins** | 1,024 elements | 838.1 | 1,161.1 | 1.39× slower |
| bincount **NumPy wins** | 1,024 elements | 1,297.5 | 1,757.0 | 1.35× slower |
| Output reuse: arctan2 **NumPy wins** | 512 × 3, float64 | 22,647.5 | 29,689.1 | 1.31× slower |
| Output reuse: greater **NumPy wins** | 512 × 3, float64 | 853.4 | 1,092.3 | 1.28× slower |
| Output reuse: maximum **NumPy wins** | 512 × 3, float64 | 1,428.5 | 1,819.5 | 1.27× slower |
| 2D reflected left shift **NumPy wins** | 48 × 64 int64, contiguous, scalar 17 | 1,743.0 | 2,212.0 | 1.27× slower |
| Output reuse: minimum **NumPy wins** | 512 × 3, float64 | 1,460.3 | 1,839.8 | 1.26× slower |
| Output reuse: power **NumPy wins** | 512 × 3, float64 | 25,071.9 | 31,305.8 | 1.25× slower |
| Output reuse: less **NumPy wins** | 512 × 3, float64 | 861.4 | 1,061.0 | 1.23× slower |
| vecdot **NumPy wins** | 1,024 elements | 787.3 | 954.7 | 1.21× slower |
| Output reuse: logical not **NumPy wins** | 512 × 3, float64 | 1,499.0 | 1,793.3 | 1.20× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 18,735.5 | 22,032.0 | 1.18× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 18,720.0 | 21,735.0 | 1.16× slower |
| Arguments: bincount weights **NumPy wins** | 512 elements | 1,027.4 | 1,189.3 | 1.16× slower |
| 2D remainder with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 16,917.5 | 19,431.5 | 1.15× slower |
| isfinite **NumPy wins** | 1,024 elements | 614.7 | 705.4 | 1.15× slower |
| left shift **NumPy wins** | 1,024 elements | 700.1 | 797.9 | 1.14× slower |
| 2D mod with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 17,233.0 | 19,398.5 | 1.13× slower |
| Output reuse: greater equal **NumPy wins** | 512 × 3, float64 | 859.4 | 960.6 | 1.12× slower |
| integer abs **NumPy wins** | 1,024 elements, int64 | 595.4 | 662.9 | 1.11× slower |
| Output reuse: logical xor **NumPy wins** | 512 × 3, float64 | 2,116.7 | 2,356.6 | 1.11× slower |
| sum method: dtype=bool **NumPy wins** | 512 × 4 × 3, float64 | 62,948.6 | 69,927.0 | 1.11× slower |
| 2D mod with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 17,191.0 | 19,090.0 | 1.11× slower |
| 2D remainder with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 17,216.5 | 19,089.5 | 1.11× slower |
| integer not equal **NumPy wins** | 1,024 elements, int64 | 602.9 | 665.4 | 1.10× slower |
| 2D power with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 26,379.5 | 28,896.0 | 1.10× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 19,884.0 | 21,721.5 | 1.09× slower |
| sum function: dtype=bool **NumPy wins** | 512 × 4 × 3, float64 | 64,324.1 | 69,840.4 | 1.09× slower |
| 2D power with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 26,405.0 | 28,496.5 | 1.08× slower |
| operator.left shift **NumPy wins** | 1,024 elements | 732.8 | 790.4 | 1.08× slower |
| 2D power with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 27,151.0 | 29,253.5 | 1.08× slower |
| logical not **NumPy wins** | 1,024 elements | 1,059.4 | 1,131.2 | 1.07× slower |
| Output reuse: exp **NumPy wins** | 8 × 3, float64 | 516.1 | 549.7 | 1.07× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, int64/float64, reversed inputs, strided output | 20,034.0 | 21,215.0 | 1.06× slower |
| 2D mod with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 18,002.0 | 19,045.5 | 1.06× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 82.5 | 86.9 | 1.05× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 83.5 | 87.9 | 1.05× slower |
| 2D remainder with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 18,082.0 | 19,031.0 | 1.05× slower |
| minimum **NumPy wins** | 1,024 elements | 684.2 | 718.4 | 1.05× slower |
| mod **NumPy wins** | 1,024 elements | 8,060.9 | 8,459.1 | 1.05× slower |
| asarray **NumPy wins** | 3 elements | 82.3 | 86.2 | 1.05× slower |
| Output reuse: log **NumPy wins** | 8 × 3, float64 | 536.8 | 559.2 | 1.04× slower |
| 2D power with broadcast output **NumPy wins** | 512 × 3, int64/float64, reversed inputs, strided output | 27,667.5 | 28,796.5 | 1.04× slower |
| asarray **NumPy wins** | 1,024 elements | 83.1 | 86.4 | 1.04× slower |
| integer equal **NumPy wins** | 1,024 elements, int64 | 644.5 | 667.7 | 1.04× slower |
| divmod **NumPy wins** | 1,024 elements | 10,239.8 | 10,518.8 | 1.03× slower |
| integer greater **NumPy wins** | 1,024 elements, int64 | 649.9 | 667.3 | 1.03× slower |
| integer less **NumPy wins** | 1,024 elements, int64 | 649.9 | 667.1 | 1.03× slower |
| integer greater equal **NumPy wins** | 1,024 elements, int64 | 654.4 | 667.0 | 1.02× slower |
| integer less equal **NumPy wins** | 1,024 elements, int64 | 656.9 | 666.9 | 1.02× slower |
| mean method: dtype=bool **NumPy wins** | 512 × 4 × 3, float64 | 68,960.9 | 69,968.7 | 1.01× slower |
| Output reuse: arctan **NumPy wins** | 8 × 3, float64 | 524.6 | 528.4 | 1.01× slower |
| integer operator.equal **NumPy wins** | 1,024 elements, int64 | 658.3 | 662.1 | 1.01× slower |
| 2D log finite-domain **NumPy wins** | 48 × 64, float64, reversed | 18,269.5 | 18,333.0 | 1.00× slower |
| Array protocol: len **NumPy wins** | 3 int64 elements | 47.0 | 47.1 | 1.00× slower |
| remainder **NumPy wins** | 1,024 elements | 8,407.4 | 8,421.9 | 1.00× slower |
| 2D remainder with broadcast output **NumPy wins** | 512 × 3, int64/float64, reversed inputs, strided output | 18,544.0 | 18,545.5 | 1.00× slower |
| unique | 1,024 elements | 10,410.0 | 10,409.7 | 1.00× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 18,520.0 | 18,507.5 | 1.00× faster |
| integer absolute | 3 elements, int64 | 331.1 | 328.7 | 1.01× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 70,301.9 | 69,730.1 | 1.01× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 8,858.0 | 8,750.0 | 1.01× faster |
| Output reuse: isinf | 512 × 3, float64 | 678.0 | 668.6 | 1.01× faster |
| Array protocol: len | 1,024 int64 elements | 47.5 | 46.8 | 1.01× faster |
| fmin | 1,024 elements | 736.3 | 724.2 | 1.02× faster |
| Output reuse: log2 | 8 × 3, float64 | 541.8 | 532.2 | 1.02× faster |
| Output reuse: less equal | 512 × 3, float64 | 846.2 | 828.5 | 1.02× faster |
| integer operator.not equal | 1,024 elements, int64 | 674.6 | 659.8 | 1.02× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 28,354.5 | 27,551.0 | 1.03× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 8,883.5 | 8,605.5 | 1.03× faster |
| Array method: astype | 1,024 elements | 785.3 | 758.6 | 1.04× faster |
| Arguments: round decimals | 512 × 3, float64 | 3,972.3 | 3,826.4 | 1.04× faster |
| floor divide | 1,024 elements | 9,015.9 | 8,677.9 | 1.04× faster |
| power | 1,024 elements | 16,993.3 | 16,343.0 | 1.04× faster |
| integer operator.less equal | 1,024 elements, int64 | 687.5 | 660.1 | 1.04× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 62,621.1 | 60,090.7 | 1.04× faster |
| pow | 1,024 elements | 17,042.9 | 16,347.5 | 1.04× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 2,698.1 | 2,586.0 | 1.04× faster |
| fmin.different | 1,024 elements | 704.7 | 673.8 | 1.05× faster |
| Output reuse: arcsin | 8 × 3, float64 | 554.1 | 527.5 | 1.05× faster |
| Output reuse: expm1 | 8 × 3, float64 | 556.2 | 526.9 | 1.06× faster |
| Output reuse: hypot | 512 × 3, float64 | 12,592.8 | 11,925.9 | 1.06× faster |
| integer operator.greater | 1,024 elements, int64 | 697.3 | 659.3 | 1.06× faster |
| Output reuse: log1p | 8 × 3, float64 | 574.1 | 542.4 | 1.06× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 2,261.0 | 2,133.8 | 1.06× faster |
| Output reuse: trunc | 512 × 3, float64 | 770.6 | 724.8 | 1.06× faster |
| integer operator.absolute | 1,024 elements, int64 | 665.8 | 625.0 | 1.07× faster |
| normalize | 1,024 elements | 2,695.4 | 2,526.7 | 1.07× faster |
| Arguments: astype dtype | 512 × 3, float64 | 1,088.4 | 1,019.7 | 1.07× faster |
| integer operator.greater equal | 1,024 elements, int64 | 706.2 | 660.7 | 1.07× faster |
| integer operator.less | 1,024 elements, int64 | 709.2 | 660.0 | 1.07× faster |
| Array method: tobytes | 1,024 elements | 215.7 | 200.1 | 1.08× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 21,740.0 | 20,012.0 | 1.09× faster |
| trunc | 1,024 elements | 637.7 | 586.5 | 1.09× faster |
| pow | 3 elements | 411.7 | 377.9 | 1.09× faster |
| power | 3 elements | 411.6 | 377.6 | 1.09× faster |
| in-place mod | 1,024 elements | 9,035.0 | 8,287.5 | 1.09× faster |
| Output reuse: isnan | 512 × 3, float64 | 635.7 | 582.5 | 1.09× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 18,109.7 | 16,562.9 | 1.09× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 69,979.6 | 63,961.9 | 1.09× faster |
| Array method: tolist | 1,024 elements | 13,831.9 | 12,637.1 | 1.09× faster |
| Output reuse: square | 512 × 3, float64 | 762.4 | 695.9 | 1.10× faster |
| integer remainder | 1,024 elements, int64 | 8,405.0 | 7,656.8 | 1.10× faster |
| Array protocol: reversed | 3 int64 elements | 286.2 | 260.7 | 1.10× faster |
| add | 1,024 elements | 762.7 | 691.2 | 1.10× faster |
| integer mod | 1,024 elements, int64 | 8,462.6 | 7,653.5 | 1.11× faster |
| operator.divmod | 1,024 elements | 10,180.1 | 9,182.0 | 1.11× faster |
| integer operator.remainder | 1,024 elements, int64 | 8,499.4 | 7,642.2 | 1.11× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 139.6 | 125.4 | 1.11× faster |
| Array method: tolist | 3 elements | 125.1 | 112.0 | 1.12× faster |
| Arguments: asarray copy | 8 × 3, float64 | 137.1 | 122.6 | 1.12× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 889.5 | 794.5 | 1.12× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 3,744.5 | 3,343.5 | 1.12× faster |
| Array method: transpose | 3 elements | 237.9 | 212.4 | 1.12× faster |
| integer operator.multiply | 1,024 elements, int64 | 826.7 | 736.6 | 1.12× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 2,464.3 | 2,186.7 | 1.13× faster |
| fmax | 1,024 elements | 718.7 | 637.2 | 1.13× faster |
| Array method: transpose | 1,024 elements | 238.1 | 210.1 | 1.13× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 1,270.2 | 1,120.5 | 1.13× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 3,474.5 | 3,061.5 | 1.13× faster |
| Arguments: asarray copy | 512 × 3, float64 | 138.2 | 121.1 | 1.14× faster |
| Arguments: array copy | 8 × 3, float64 | 141.8 | 124.1 | 1.14× faster |
| square | 3 elements | 372.4 | 325.9 | 1.14× faster |
| Arguments: array copy | 512 × 3, float64 | 140.8 | 122.9 | 1.15× faster |
| logical and | 1,024 elements | 1,595.6 | 1,389.1 | 1.15× faster |
| less equal | 1,024 elements | 527.7 | 459.3 | 1.15× faster |
| remainder | 3 elements | 393.2 | 341.7 | 1.15× faster |
| mod | 3 elements | 392.2 | 340.5 | 1.15× faster |
| around.decimals | 1,024 elements | 3,595.3 | 3,111.1 | 1.16× faster |
| Output reuse: log10 | 8 × 3, float64 | 616.4 | 531.4 | 1.16× faster |
| round.decimals | 1,024 elements | 3,634.7 | 3,133.0 | 1.16× faster |
| equal | 1,024 elements | 532.3 | 456.5 | 1.17× faster |
| Output reuse: signbit | 512 × 3, float64 | 611.6 | 524.3 | 1.17× faster |
| isinf | 1,024 elements | 586.0 | 499.8 | 1.17× faster |
| greater | 1,024 elements | 534.1 | 455.3 | 1.17× faster |
| less | 1,024 elements | 531.6 | 452.7 | 1.17× faster |
| not equal | 1,024 elements | 531.1 | 451.4 | 1.18× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 919.0 | 779.5 | 1.18× faster |
| Output reuse: sqrt | 512 × 3, float64 | 1,594.6 | 1,347.6 | 1.18× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 1,382.7 | 1,167.0 | 1.18× faster |
| Array method: tolist.rows | 3 × 3 float64 | 175.1 | 147.7 | 1.19× faster |
| greater equal | 1,024 elements | 536.4 | 450.1 | 1.19× faster |
| trunc | 3 elements | 377.3 | 316.0 | 1.19× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,796.5 | 3,174.0 | 1.20× faster |
| maximum | 1,024 elements | 689.8 | 575.8 | 1.20× faster |
| Output reuse: degrees | 8 × 3, float64 | 416.5 | 347.3 | 1.20× faster |
| logical xor | 1,024 elements | 1,608.7 | 1,339.8 | 1.20× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 6,375.5 | 5,305.5 | 1.20× faster |
| integer divmod | 1,024 elements, int64 | 10,167.0 | 8,392.9 | 1.21× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 6,248.0 | 5,155.0 | 1.21× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 788.6 | 649.8 | 1.21× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 4,558.0 | 3,730.5 | 1.22× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,886.5 | 3,178.5 | 1.22× faster |
| Array method: tobytes | 3 elements | 107.3 | 87.4 | 1.23× faster |
| Output reuse: rint | 512 × 3, float64 | 782.6 | 636.5 | 1.23× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 8,812.5 | 7,147.5 | 1.23× faster |
| floor divide | 3 elements | 390.7 | 316.6 | 1.23× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 2,248.9 | 1,809.6 | 1.24× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 65,761.2 | 52,877.0 | 1.24× faster |
| Output reuse: right shift | 512 × 3, int64 | 1,258.5 | 1,005.9 | 1.25× faster |
| integer add | 1,024 elements, int64 | 668.5 | 533.4 | 1.25× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 504.8 | 402.6 | 1.25× faster |
| square | 1,024 elements | 628.6 | 501.0 | 1.25× faster |
| divide | 1,024 elements | 938.7 | 746.4 | 1.26× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,583.5 | 1,258.0 | 1.26× faster |
| isnan | 1,024 elements | 568.6 | 449.8 | 1.26× faster |
| true divide | 1,024 elements | 942.1 | 743.7 | 1.27× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 9,165.0 | 7,209.0 | 1.27× faster |
| Output reuse: square | 8 × 3, float64 | 402.1 | 316.1 | 1.27× faster |
| sqrt | 1,024 elements | 1,147.6 | 899.5 | 1.28× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 12,609.4 | 9,871.8 | 1.28× faster |
| subtract | 1,024 elements | 652.5 | 509.3 | 1.28× faster |
| integer true divide | 1,024 elements, int64 | 2,329.6 | 1,818.0 | 1.28× faster |
| Output reuse: trunc | 8 × 3, float64 | 400.1 | 310.7 | 1.29× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 58,727.9 | 45,551.2 | 1.29× faster |
| vector norm: ord=3, axis=0 | 512 elements | 12,591.1 | 9,759.9 | 1.29× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 915.0 | 709.0 | 1.29× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,030.5 | 3,090.0 | 1.30× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 1,080.2 | 824.8 | 1.31× faster |
| Arguments: astype dtype | 8 × 3, float64 | 355.1 | 270.8 | 1.31× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,149.0 | 3,157.5 | 1.31× faster |
| multiply | 1,024 elements | 779.9 | 593.5 | 1.31× faster |
| Output reuse: ceil | 512 × 3, float64 | 782.4 | 595.0 | 1.31× faster |
| integer divide | 1,024 elements, int64 | 2,369.7 | 1,799.1 | 1.32× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 3,879.5 | 2,944.0 | 1.32× faster |
| Output reuse: floor | 512 × 3, float64 | 782.3 | 592.0 | 1.32× faster |
| Output reuse: round | 512 × 3, float64 | 1,460.8 | 1,105.2 | 1.32× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 1,157.8 | 869.1 | 1.33× faster |
| rint | 1,024 elements | 620.4 | 464.9 | 1.33× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 954.5 | 712.5 | 1.34× faster |
| signbit | 1,024 elements | 539.1 | 401.9 | 1.34× faster |
| Arguments: astype copy | 8 × 3, float64 | 157.6 | 117.4 | 1.34× faster |
| sign | 1,024 elements | 1,188.0 | 884.9 | 1.34× faster |
| Output reuse: sign | 512 × 3, float64 | 1,728.7 | 1,287.5 | 1.34× faster |
| random.randint | 1,024 elements | 11,555.2 | 8,597.7 | 1.34× faster |
| ceil | 1,024 elements | 603.5 | 447.7 | 1.35× faster |
| Array method: reshape | 1,024 elements | 208.3 | 154.3 | 1.35× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 1,096.8 | 811.0 | 1.35× faster |
| Arguments: astype copy | 512 × 3, float64 | 159.6 | 117.7 | 1.36× faster |
| Output reuse: sinh | 8 × 3, float64 | 714.6 | 524.6 | 1.36× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 22,769.5 | 16,701.5 | 1.36× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 4,046.0 | 2,961.0 | 1.37× faster |
| Output reuse: divmod | 8 × 3, float64 | 1,441.9 | 1,053.6 | 1.37× faster |
| integer negative | 1,024 elements, int64 | 536.1 | 391.3 | 1.37× faster |
| Output reuse: left shift | 512 × 3, int64 | 1,147.1 | 837.1 | 1.37× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 23,048.0 | 16,812.5 | 1.37× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 4,333.0 | 3,159.5 | 1.37× faster |
| hypot | 1,024 elements | 9,133.7 | 6,657.4 | 1.37× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 3,490.0 | 2,542.0 | 1.37× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 1,012.5 | 736.0 | 1.38× faster |
| integer operator.true divide | 1,024 elements, int64 | 2,464.6 | 1,788.2 | 1.38× faster |
| negative | 1,024 elements | 533.2 | 386.8 | 1.38× faster |
| Output reuse: cos | 8 × 3, float64 | 535.0 | 387.3 | 1.38× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 22,709.0 | 16,439.5 | 1.38× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 22,509.5 | 16,293.5 | 1.38× faster |
| integer multiply | 1,024 elements, int64 | 738.0 | 530.4 | 1.39× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 8,889.5 | 6,388.5 | 1.39× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 9,092.5 | 6,525.0 | 1.39× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 4,132.5 | 2,963.0 | 1.39× faster |
| Output reuse: divide | 512 × 3, float64 | 1,506.3 | 1,078.7 | 1.40× faster |
| squeeze | 1 × 3 | 282.3 | 201.6 | 1.40× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 4,147.5 | 2,960.5 | 1.40× faster |
| frombuffer.writable | 1,024 elements | 236.1 | 168.3 | 1.40× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 1,519.8 | 1,081.3 | 1.41× faster |
| Output reuse: arccos | 8 × 3, float64 | 552.1 | 392.6 | 1.41× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 969.5 | 687.5 | 1.41× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,041.0 | 2,865.5 | 1.41× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 1,217.4 | 862.4 | 1.41× faster |
| Output reuse: floor divide | 8 × 3, float64 | 835.0 | 589.3 | 1.42× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,050.0 | 2,855.0 | 1.42× faster |
| frombuffer.writable | 3 elements | 242.6 | 170.5 | 1.42× faster |
| operator.floordiv | 1,024 elements | 8,297.0 | 5,815.1 | 1.43× faster |
| integer minimum | 1,024 elements, int64 | 778.7 | 545.1 | 1.43× faster |
| integer floor divide | 1,024 elements, int64 | 8,327.9 | 5,826.2 | 1.43× faster |
| Output reuse: tan | 8 × 3, float64 | 552.8 | 386.3 | 1.43× faster |
| Array method: ravel | 1,024 elements | 139.4 | 97.3 | 1.43× faster |
| Array method: prod | 1,024 elements | 1,714.0 | 1,194.1 | 1.44× faster |
| integer operator.add | 1,024 elements, int64 | 751.8 | 523.4 | 1.44× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 1,220.5 | 849.4 | 1.44× faster |
| integer maximum | 1,024 elements, int64 | 767.0 | 533.3 | 1.44× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 1,117.5 | 776.0 | 1.44× faster |
| Arguments: take clip | 8 × 3, float64 | 994.1 | 690.2 | 1.44× faster |
| Array method: ravel | 3 elements | 139.6 | 96.9 | 1.44× faster |
| Output reuse: sin | 8 × 3, float64 | 555.1 | 384.3 | 1.44× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 4,455.5 | 3,075.5 | 1.45× faster |
| Output reuse: logical and | 512 × 3, float64 | 3,696.1 | 2,542.4 | 1.45× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 535.8 | 368.1 | 1.46× faster |
| Arguments: stack dtype | 512 × 3, float64 | 3,645.0 | 2,503.9 | 1.46× faster |
| float64 | scalar 1,024 | 131.9 | 90.6 | 1.46× faster |
| Output reuse: invert | 512 × 3, int64 | 701.0 | 481.5 | 1.46× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,037.5 | 2,765.5 | 1.46× faster |
| fromiter | 1,024 elements | 19,931.5 | 13,626.3 | 1.46× faster |
| float64 | scalar 3 | 132.1 | 90.1 | 1.47× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 4,335.0 | 2,956.0 | 1.47× faster |
| floor | 1,024 elements | 614.9 | 418.2 | 1.47× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,069.5 | 2,756.5 | 1.48× faster |
| Arguments: transpose axes | 512 × 3, float64 | 485.0 | 328.5 | 1.48× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 9,371.5 | 6,333.5 | 1.48× faster |
| interp | 1,024 elements | 7,343.9 | 4,959.6 | 1.48× faster |
| Output reuse: power | 8 × 3, float64 | 1,067.6 | 720.5 | 1.48× faster |
| random.seed | seed value | 1,445.9 | 974.8 | 1.48× faster |
| frombuffer | 1,024 elements | 249.0 | 167.7 | 1.48× faster |
| Arguments: transpose axes | 8 × 3, float64 | 483.0 | 324.0 | 1.49× faster |
| Output reuse: remainder | 8 × 3, float64 | 838.7 | 561.5 | 1.49× faster |
| sqrt out | 512 elements | 792.4 | 530.3 | 1.49× faster |
| concatenate | 1,024 elements | 1,014.6 | 678.3 | 1.50× faster |
| integer absolute | 1,024 elements, int64 | 1,014.2 | 676.7 | 1.50× faster |
| Output reuse: add | 512 × 3, float64 | 1,063.9 | 709.6 | 1.50× faster |
| Output reuse: negative | 512 × 3, float64 | 660.9 | 439.3 | 1.50× faster |
| frombuffer | 3 elements | 249.5 | 165.8 | 1.50× faster |
| Arguments: fromiter count | 512 Python integers | 10,286.5 | 6,835.5 | 1.50× faster |
| Arguments: stack axis | 512 × 3, float64 | 5,212.4 | 3,462.9 | 1.51× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,768.5 | 1,173.0 | 1.51× faster |
| Arguments: take wrap | 8 × 3, float64 | 1,003.1 | 664.6 | 1.51× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 834.6 | 551.6 | 1.51× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 3,794.0 | 2,502.5 | 1.52× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,813.0 | 3,169.5 | 1.52× faster |
| Array method: reshape | 3 elements | 209.2 | 137.5 | 1.52× faster |
| interp.periodic | 1,024 elements | 38,071.1 | 24,969.8 | 1.52× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 9,537.0 | 6,244.5 | 1.53× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 4,971.0 | 3,253.5 | 1.53× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,836.5 | 3,160.0 | 1.53× faster |
| where(condition): 1d | 8 elements | 373.3 | 243.4 | 1.53× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 1,817.5 | 1,178.0 | 1.54× faster |
| Output reuse: abs | 512 × 3, float64 | 761.4 | 493.1 | 1.54× faster |
| in-place floor divide | 1,024 elements | 2,003.5 | 1,297.0 | 1.54× faster |
| integer subtract | 1,024 elements, int64 | 670.3 | 432.9 | 1.55× faster |
| indices | 32 × 32 | 3,089.7 | 1,988.2 | 1.55× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,279.0 | 2,110.0 | 1.55× faster |
| abs | 1,024 elements | 574.6 | 369.6 | 1.55× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 1,748.5 | 1,123.5 | 1.56× faster |
| atleast 1d | 3 elements | 252.8 | 161.8 | 1.56× faster |
| Array protocol: unpickle | 1,024 int64 elements | 3,326.9 | 2,128.8 | 1.56× faster |
| Arguments: fromiter count | 8 Python integers | 717.2 | 458.9 | 1.56× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,343.5 | 2,130.0 | 1.57× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,585.5 | 1,006.0 | 1.58× faster |
| atleast 1d | 1,024 elements | 255.3 | 161.9 | 1.58× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,772.5 | 1,123.5 | 1.58× faster |
| Output reuse: isfinite | 512 × 3, float64 | 689.9 | 436.2 | 1.58× faster |
| Output reuse: logical not | 8 × 3, float64 | 412.5 | 259.4 | 1.59× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,071.5 | 3,180.5 | 1.59× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 5,091.0 | 3,189.5 | 1.60× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 23,310.5 | 14,588.5 | 1.60× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 22,576.5 | 14,127.0 | 1.60× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 27,024.2 | 16,904.9 | 1.60× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 27,133.7 | 16,936.3 | 1.60× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 1,814.0 | 1,129.5 | 1.61× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,989.5 | 3,105.5 | 1.61× faster |
| nvarray | 3 elements | 169.2 | 105.3 | 1.61× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 23,200.0 | 14,437.5 | 1.61× faster |
| iterable | 1,024 elements | 134.1 | 83.2 | 1.61× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,069.0 | 2,524.0 | 1.61× faster |
| integer operator.negative | 1,024 elements, int64 | 617.3 | 382.7 | 1.61× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,106.0 | 2,545.5 | 1.61× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,628.0 | 1,008.0 | 1.62× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 27,904.6 | 17,214.3 | 1.62× faster |
| logical or | 1,024 elements | 1,595.4 | 981.5 | 1.63× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 19,622.5 | 12,043.5 | 1.63× faster |
| Arguments: empty like shape | 8 × 3, float64 | 395.0 | 242.4 | 1.63× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 22,855.0 | 14,011.5 | 1.63× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,637.0 | 1,002.5 | 1.63× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,073.0 | 2,490.0 | 1.64× faster |
| iterable | 3 elements | 136.3 | 83.1 | 1.64× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 20,368.5 | 12,418.0 | 1.64× faster |
| Arguments: take clip | 512 × 3, float64 | 2,444.7 | 1,490.0 | 1.64× faster |
| Arguments: round decimals | 8 × 3, float64 | 2,209.9 | 1,346.1 | 1.64× faster |
| concatenate | 3 elements | 604.7 | 367.2 | 1.65× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,824.0 | 1,106.0 | 1.65× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 20,702.0 | 12,525.5 | 1.65× faster |
| Output reuse: stack | 512 × 3, float64 | 7,153.8 | 4,326.8 | 1.65× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,544.5 | 933.5 | 1.65× faster |
| flip | 1,024 elements | 428.8 | 259.1 | 1.65× faster |
| log | 1,024 elements | 6,081.7 | 3,670.4 | 1.66× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 17,184.5 | 10,370.0 | 1.66× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 18,327.0 | 11,056.5 | 1.66× faster |
| zeros | 3 elements | 170.3 | 102.7 | 1.66× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,630.0 | 982.0 | 1.66× faster |
| flip | 3 elements | 430.9 | 259.3 | 1.66× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 19,452.5 | 11,681.0 | 1.67× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,476.0 | 884.5 | 1.67× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 410.5 | 245.5 | 1.67× faster |
| Output reuse: log | 512 × 3, float64 | 8,830.7 | 5,268.0 | 1.68× faster |
| take | 1,024 elements | 2,227.0 | 1,326.2 | 1.68× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 22,353.5 | 13,307.0 | 1.68× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 19,167.0 | 11,404.0 | 1.68× faster |
| ndim | 1,024 elements | 180.6 | 107.4 | 1.68× faster |
| fromiter | 3 elements | 530.2 | 315.2 | 1.68× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,631.5 | 969.5 | 1.68× faster |
| empty | 3 elements | 167.6 | 99.5 | 1.68× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 978.5 | 580.5 | 1.69× faster |
| ndim | 3 elements | 181.6 | 107.5 | 1.69× faster |
| in-place power | 1,024 elements | 806.5 | 474.5 | 1.70× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,307.0 | 2,532.5 | 1.70× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 20,480.5 | 12,036.0 | 1.70× faster |
| var | 1,024 elements | 10,320.9 | 6,060.3 | 1.70× faster |
| Output reuse: take | 8 × 3, float64 | 1,492.6 | 876.1 | 1.70× faster |
| copysign | 3 elements | 397.8 | 233.3 | 1.71× faster |
| diagonal | 32 × 32 | 610.5 | 357.3 | 1.71× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 5,203.7 | 3,042.1 | 1.71× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 4,320.0 | 2,525.0 | 1.71× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,788.0 | 2,797.0 | 1.71× faster |
| diagonal | 1 × 3 | 612.4 | 357.4 | 1.71× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,781.0 | 2,788.5 | 1.71× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,653.5 | 963.5 | 1.72× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,517.0 | 2,626.0 | 1.72× faster |
| array | 3 elements | 319.2 | 185.5 | 1.72× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 19,210.5 | 11,137.5 | 1.72× faster |
| Output reuse: vecdot | 512 × 3, float64 | 4,795.8 | 2,775.4 | 1.73× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,947.0 | 2,860.0 | 1.73× faster |
| Arguments: tobytes order | 512 × 3, float64 | 926.5 | 535.5 | 1.73× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,656.5 | 957.0 | 1.73× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,669.5 | 964.5 | 1.73× faster |
| Array method: min | 1,024 elements | 721.3 | 416.4 | 1.73× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,726.5 | 996.5 | 1.73× faster |
| Output reuse: multiply | 512 × 3, float64 | 1,048.9 | 604.9 | 1.73× faster |
| Output reuse: subtract | 512 × 3, float64 | 1,049.6 | 605.2 | 1.73× faster |
| zeros | 1,024 elements | 321.2 | 185.0 | 1.74× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,680.5 | 967.5 | 1.74× faster |
| Arguments: bincount weights | 8 elements | 524.3 | 301.7 | 1.74× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,711.5 | 982.5 | 1.74× faster |
| exp | 1,024 elements | 6,041.5 | 3,465.0 | 1.74× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,584.0 | 2,628.0 | 1.74× faster |
| Output reuse: exp | 512 × 3, float64 | 8,720.3 | 4,989.7 | 1.75× faster |
| Array protocol: unpickle | 3 int64 elements | 2,863.5 | 1,634.6 | 1.75× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,674.0 | 955.5 | 1.75× faster |
| nvarray | 1,024 elements | 293.4 | 167.4 | 1.75× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 405.0 | 231.0 | 1.75× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 733.8 | 418.1 | 1.76× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 16,884.5 | 9,606.0 | 1.76× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 410.5 | 233.0 | 1.76× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 8,556.5 | 4,854.5 | 1.76× faster |
| bitwise xor | 1,024 elements | 671.0 | 380.4 | 1.76× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 3,974.0 | 2,251.5 | 1.77× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 23,507.0 | 13,307.5 | 1.77× faster |
| Output reuse: clip | 512 × 3, float64 | 2,547.5 | 1,440.6 | 1.77× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 422.5 | 238.5 | 1.77× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 8,309.0 | 4,687.5 | 1.77× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,090.0 | 2,871.0 | 1.77× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 22,904.5 | 12,905.5 | 1.77× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 22,953.5 | 12,921.0 | 1.78× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 3,030.5 | 1,703.0 | 1.78× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 8,777.5 | 4,932.5 | 1.78× faster |
| Arguments: empty like shape | 512 × 3, float64 | 428.6 | 240.8 | 1.78× faster |
| var | 3 elements | 8,666.4 | 4,866.1 | 1.78× faster |
| bincount | 3 elements | 349.7 | 196.3 | 1.78× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1,253.5 | 703.5 | 1.78× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 25,558.5 | 14,343.0 | 1.78× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 4,046.0 | 2,270.5 | 1.78× faster |
| empty like | 3 elements | 281.9 | 158.1 | 1.78× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,877.5 | 1,051.7 | 1.79× faster |
| Array method: max | 1,024 elements | 717.2 | 401.7 | 1.79× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 4,017.5 | 2,246.5 | 1.79× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 950.0 | 530.5 | 1.79× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 6,823.0 | 3,807.5 | 1.79× faster |
| subtract | 3 elements | 368.6 | 205.4 | 1.79× faster |
| multiply | 3 elements | 369.5 | 205.8 | 1.80× faster |
| fmax | 3 elements | 427.5 | 238.1 | 1.80× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 1,015.6 | 565.4 | 1.80× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 747.3 | 415.7 | 1.80× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,383.5 | 767.5 | 1.80× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 406.0 | 224.5 | 1.81× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 452.3 | 250.1 | 1.81× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,717.5 | 949.5 | 1.81× faster |
| empty | 1,024 elements | 215.0 | 118.8 | 1.81× faster |
| integer operator.subtract | 1,024 elements, int64 | 743.6 | 410.7 | 1.81× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,054.0 | 581.5 | 1.81× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 5,195.5 | 2,858.5 | 1.82× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,953.5 | 1,624.0 | 1.82× faster |
| absolute | 1,024 elements | 599.5 | 329.3 | 1.82× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 1,141.7 | 627.0 | 1.82× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 4,070.5 | 2,232.5 | 1.82× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 5,079.5 | 2,785.0 | 1.82× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 757.4 | 414.1 | 1.83× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 6,649.5 | 3,633.5 | 1.83× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 1,020.5 | 557.0 | 1.83× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,237.0 | 2,309.5 | 1.83× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 9,145.5 | 4,984.5 | 1.83× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 455.9 | 248.4 | 1.84× faster |
| invert | 1,024 elements | 551.3 | 300.3 | 1.84× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,373.0 | 1,837.0 | 1.84× faster |
| fabs | 3 elements | 364.3 | 198.4 | 1.84× faster |
| Output reuse: divide | 8 × 3, float64 | 662.1 | 359.1 | 1.84× faster |
| Output reuse: radians | 8 × 3, float64 | 407.2 | 220.4 | 1.85× faster |
| bitwise or | 1,024 elements | 671.5 | 362.6 | 1.85× faster |
| size | 3 elements | 225.4 | 121.7 | 1.85× faster |
| bitwise and | 1,024 elements | 678.1 | 365.7 | 1.85× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 26,438.5 | 14,253.0 | 1.85× faster |
| fmin | 3 elements | 439.1 | 236.7 | 1.86× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,414.0 | 761.0 | 1.86× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,408.0 | 757.5 | 1.86× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,411.0 | 758.0 | 1.86× faster |
| arcsinh | 3 elements | 402.1 | 216.0 | 1.86× faster |
| sinh | 3 elements | 397.5 | 213.3 | 1.86× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 23,995.0 | 12,866.5 | 1.86× faster |
| size | 1,024 elements | 224.6 | 120.4 | 1.87× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,193.5 | 638.5 | 1.87× faster |
| arange | 3 elements | 354.1 | 189.2 | 1.87× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,397.0 | 746.0 | 1.87× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 5,401.5 | 2,877.5 | 1.88× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 5,301.5 | 2,823.0 | 1.88× faster |
| Array method: copy | 3 elements | 242.7 | 129.2 | 1.88× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 1,058.0 | 563.0 | 1.88× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,885.5 | 2,067.0 | 1.88× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 26,188.5 | 13,907.0 | 1.88× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 3,108.5 | 1,650.5 | 1.88× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,454.5 | 771.0 | 1.89× faster |
| atleast 2d | 3 elements | 475.7 | 251.9 | 1.89× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,293.5 | 2,273.5 | 1.89× faster |
| log1p | 3 elements | 378.9 | 200.4 | 1.89× faster |
| Output reuse: fmax | 512 × 3, float64 | 1,448.3 | 766.0 | 1.89× faster |
| squeeze | 1 × 16 × 64 | 284.4 | 150.4 | 1.89× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 679.3 | 359.0 | 1.89× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 3,820.5 | 2,018.5 | 1.89× faster |
| Array method: all | 1,024 elements | 1,312.3 | 692.9 | 1.89× faster |
| bitwise invert | 1,024 elements | 567.8 | 299.8 | 1.89× faster |
| bitwise not | 1,024 elements | 568.2 | 299.7 | 1.90× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 26,454.0 | 13,951.5 | 1.90× faster |
| true divide | 3 elements | 357.5 | 188.4 | 1.90× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,513.0 | 797.0 | 1.90× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 17,533.5 | 9,233.5 | 1.90× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,988.5 | 1,573.0 | 1.90× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,933.0 | 2,069.5 | 1.90× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 395.5 | 208.1 | 1.90× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,434.5 | 754.5 | 1.90× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,456.0 | 765.0 | 1.90× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 426.5 | 224.0 | 1.90× faster |
| Output reuse: fmin | 512 × 3, float64 | 1,447.4 | 759.9 | 1.90× faster |
| atleast 2d | 1,024 elements | 480.1 | 251.9 | 1.91× faster |
| where(condition): 1d | 512 elements | 1,458.4 | 764.4 | 1.91× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,350.0 | 2,279.0 | 1.91× faster |
| Array method: flatten | 3 elements | 247.8 | 129.6 | 1.91× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 695.6 | 363.7 | 1.91× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 1,019.0 | 532.5 | 1.91× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,431.0 | 747.5 | 1.91× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 4,143.0 | 2,164.0 | 1.91× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,977.5 | 2,595.0 | 1.92× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,407.0 | 732.5 | 1.92× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 20,055.5 | 10,439.5 | 1.92× faster |
| sin out | 8 elements | 434.2 | 225.9 | 1.92× faster |
| expm1 | 3 elements | 375.6 | 195.4 | 1.92× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 9,316.5 | 4,846.0 | 1.92× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 4,853.0 | 2,520.0 | 1.93× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,451.0 | 1,790.0 | 1.93× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 24,738.0 | 12,819.0 | 1.93× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 3,985.0 | 2,063.0 | 1.93× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,357.5 | 2,255.5 | 1.93× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,467.5 | 759.5 | 1.93× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 4,027.5 | 2,079.0 | 1.94× faster |
| rint | 3 elements | 361.3 | 186.5 | 1.94× faster |
| Array protocol: pickle | 1,024 int64 elements | 4,789.7 | 2,471.2 | 1.94× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 4,080.0 | 2,105.0 | 1.94× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 1,339.0 | 690.5 | 1.94× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,129.0 | 2,641.0 | 1.94× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,453.5 | 747.5 | 1.94× faster |
| logical xor | 3 elements | 370.1 | 190.2 | 1.95× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,430.0 | 734.5 | 1.95× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 19,359.5 | 9,917.0 | 1.95× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,068.0 | 2,595.5 | 1.95× faster |
| column stack | 1,024 elements | 2,627.8 | 1,345.7 | 1.95× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 20,183.0 | 10,324.0 | 1.95× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 24,318.5 | 12,413.0 | 1.96× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,466.0 | 748.0 | 1.96× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 1,069.5 | 545.5 | 1.96× faster |
| fmin.different | 3 elements | 389.6 | 198.7 | 1.96× faster |
| searchsorted | 1,024 elements | 13,667.2 | 6,961.5 | 1.96× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,021.5 | 2,557.5 | 1.96× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 2,450.0 | 1,246.0 | 1.97× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 4,560.0 | 2,317.5 | 1.97× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 5,082.0 | 2,582.0 | 1.97× faster |
| integer operator.invert | 1,024 elements, int64 | 583.0 | 296.2 | 1.97× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 9,507.5 | 4,828.5 | 1.97× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,304.0 | 661.0 | 1.97× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 19,685.0 | 9,971.5 | 1.97× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,008.5 | 2,534.0 | 1.98× faster |
| Output reuse: add | 8 × 3, float64 | 647.1 | 327.3 | 1.98× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 4,254.0 | 2,150.0 | 1.98× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 5,000.0 | 2,522.5 | 1.98× faster |
| Output reuse: right shift | 8 × 3, int64 | 744.4 | 375.2 | 1.98× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,873.0 | 2,960.0 | 1.98× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,261.0 | 2,651.5 | 1.98× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,848.5 | 2,946.0 | 1.99× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,201.5 | 2,616.5 | 1.99× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 5,218.5 | 2,623.5 | 1.99× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,888.0 | 3,459.5 | 1.99× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,038.5 | 521.0 | 1.99× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,487.0 | 746.0 | 1.99× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 5,298.0 | 2,657.5 | 1.99× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,455.0 | 729.5 | 1.99× faster |
| divide | 3 elements | 357.0 | 178.8 | 2.00× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 4,737.5 | 2,372.5 | 2.00× faster |
| logical or | 3 elements | 376.9 | 188.6 | 2.00× faster |
| log2 | 3 elements | 375.3 | 187.7 | 2.00× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,302.0 | 651.0 | 2.00× faster |
| arctan | 3 elements | 374.6 | 187.2 | 2.00× faster |
| empty like | 1,024 elements | 313.6 | 156.7 | 2.00× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,449.5 | 724.0 | 2.00× faster |
| arctan2 | 3 elements | 401.6 | 200.5 | 2.00× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,461.5 | 729.5 | 2.00× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 2,380.5 | 1,188.0 | 2.00× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,581.5 | 789.0 | 2.00× faster |
| 3D vector subtraction | pre-existing rows | 397.4 | 197.9 | 2.01× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,969.0 | 2,473.5 | 2.01× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 24,749.5 | 12,312.0 | 2.01× faster |
| Output reuse: concatenate | 512 × 3, float64 | 5,463.9 | 2,717.4 | 2.01× faster |
| log10 | 3 elements | 387.5 | 192.5 | 2.01× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 3,546.5 | 1,760.8 | 2.01× faster |
| 3D vector component-wise multiplication | pre-existing rows | 399.4 | 198.2 | 2.02× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 4,843.5 | 2,403.5 | 2.02× faster |
| 2D vector subtraction | pre-existing rows | 396.6 | 196.8 | 2.02× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,489.5 | 739.0 | 2.02× faster |
| 3D vector addition | pre-existing rows | 399.3 | 198.1 | 2.02× faster |
| 2D vector addition | pre-existing rows | 399.0 | 197.6 | 2.02× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,346.0 | 2,645.5 | 2.02× faster |
| 2D vector component-wise multiplication | pre-existing rows | 399.1 | 197.4 | 2.02× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,499.5 | 1,729.5 | 2.02× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 4,698.5 | 2,322.0 | 2.02× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,488.5 | 735.5 | 2.02× faster |
| arcsin | 3 elements | 372.9 | 184.2 | 2.02× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,478.0 | 730.0 | 2.02× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,256.5 | 3,088.5 | 2.03× faster |
| rad2deg | 3 elements | 328.8 | 162.3 | 2.03× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,476.5 | 728.5 | 2.03× faster |
| arange | 1,024 elements | 675.5 | 333.0 | 2.03× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,977.0 | 2,453.0 | 2.03× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 4,381.5 | 2,157.5 | 2.03× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,191.0 | 3,048.0 | 2.03× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 28,828.9 | 14,177.3 | 2.03× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,440.5 | 708.0 | 2.03× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,460.5 | 717.0 | 2.04× faster |
| radians | 3 elements | 329.0 | 161.4 | 2.04× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 4,415.0 | 2,165.0 | 2.04× faster |
| degrees | 3 elements | 329.3 | 161.4 | 2.04× faster |
| log | 3 elements | 377.2 | 184.8 | 2.04× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,326.0 | 649.5 | 2.04× faster |
| Output reuse: argmin | 512 × 3, float64 | 4,025.4 | 1,970.7 | 2.04× faster |
| nonzero | 1,024 elements | 2,895.4 | 1,417.1 | 2.04× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,484.5 | 726.0 | 2.04× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,496.0 | 731.0 | 2.05× faster |
| exp | 3 elements | 376.6 | 184.0 | 2.05× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 7,119.0 | 3,475.0 | 2.05× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 1,491.5 | 728.0 | 2.05× faster |
| Output reuse: multiply | 8 × 3, float64 | 654.7 | 319.5 | 2.05× faster |
| array split | 1,024 elements | 5,865.8 | 2,862.0 | 2.05× faster |
| deg2rad | 3 elements | 328.6 | 160.3 | 2.05× faster |
| cumprod | 1,024 elements | 5,214.0 | 2,542.4 | 2.05× faster |
| operator.xor | 1,024 elements | 727.3 | 354.0 | 2.05× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 5,837.0 | 2,840.5 | 2.05× faster |
| Output reuse: concatenate | 8 × 3, float64 | 778.7 | 378.8 | 2.06× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 5,797.5 | 2,818.5 | 2.06× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 4,783.0 | 2,323.0 | 2.06× faster |
| vector norm: ord=2, axis=0 | 512 elements | 2,327.7 | 1,128.7 | 2.06× faster |
| Output reuse: left shift | 8 × 3, int64 | 747.3 | 361.7 | 2.07× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 3,497.5 | 1,690.0 | 2.07× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 4,709.5 | 2,270.0 | 2.07× faster |
| Array method: copy | 1,024 elements | 412.0 | 198.2 | 2.08× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 2,408.0 | 1,156.0 | 2.08× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,990.0 | 2,875.0 | 2.08× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,514.5 | 1,686.0 | 2.08× faster |
| Arguments: argsort descending | 512 × 3, float64 | 12,391.6 | 5,944.0 | 2.08× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 806.5 | 386.5 | 2.09× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,516.5 | 2,643.0 | 2.09× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,681.0 | 1,763.5 | 2.09× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 4,856.5 | 2,321.5 | 2.09× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 7,862.5 | 3,756.5 | 2.09× faster |
| Arguments: interp period | 512 elements | 16,561.6 | 7,911.0 | 2.09× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,947.0 | 2,840.5 | 2.09× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,000.5 | 1,433.0 | 2.09× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 1,488.5 | 710.5 | 2.10× faster |
| prod | 1,024 elements | 2,402.6 | 1,145.6 | 2.10× faster |
| signbit | 3 elements | 363.8 | 173.3 | 2.10× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,272.5 | 2,507.0 | 2.10× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,288.5 | 612.5 | 2.10× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,504.0 | 714.0 | 2.11× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 3,561.5 | 1,686.5 | 2.11× faster |
| Output reuse: subtract | 8 × 3, float64 | 673.9 | 318.8 | 2.11× faster |
| split | 1,024 elements | 6,328.0 | 2,989.7 | 2.12× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,579.5 | 1,687.5 | 2.12× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 4,691.5 | 2,211.0 | 2.12× faster |
| integer floor divide | 3 elements, int64 | 385.0 | 181.3 | 2.12× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,902.5 | 895.5 | 2.12× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 4,034.5 | 1,898.5 | 2.13× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,221.5 | 2,455.0 | 2.13× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,115.5 | 1,463.5 | 2.13× faster |
| Arguments: take wrap | 512 × 3, float64 | 3,103.9 | 1,457.7 | 2.13× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,364.5 | 1,578.0 | 2.13× faster |
| operator.divmod | 3 elements | 1,037.8 | 486.3 | 2.13× faster |
| Output reuse: isneginf | 512 × 3, float64 | 2,059.7 | 964.6 | 2.14× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,418.5 | 1,597.5 | 2.14× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 23,500.5 | 10,976.0 | 2.14× faster |
| integer pow | 3 elements, int64 | 364.5 | 170.1 | 2.14× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 7,749.0 | 3,615.0 | 2.14× faster |
| Array method: flatten | 1,024 elements | 419.8 | 195.8 | 2.14× faster |
| isnan | 3 elements | 376.8 | 175.7 | 2.14× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 22,928.0 | 10,688.0 | 2.15× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,346.5 | 626.5 | 2.15× faster |
| Output reuse: isfinite | 8 × 3, float64 | 401.2 | 186.6 | 2.15× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 4,737.5 | 2,200.0 | 2.15× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 23,814.5 | 11,056.0 | 2.15× faster |
| squared distance | 1,024 elements | 1,514.4 | 702.5 | 2.16× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,674.0 | 776.5 | 2.16× faster |
| where(condition): 2d | 8 × 2 | 766.4 | 355.3 | 2.16× faster |
| copy | 3 elements | 429.5 | 198.9 | 2.16× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 1,242.0 | 574.5 | 2.16× faster |
| integer divmod | 3 elements, int64 | 974.5 | 450.7 | 2.16× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 1,476.5 | 682.2 | 2.16× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,274.5 | 588.0 | 2.17× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,442.0 | 1,587.0 | 2.17× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,264.0 | 582.5 | 2.17× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,279.0 | 1,509.5 | 2.17× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,515.0 | 697.0 | 2.17× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 23,048.0 | 10,590.5 | 2.18× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,124.0 | 2,813.5 | 2.18× faster |
| integer mod | 3 elements, int64 | 387.6 | 178.0 | 2.18× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 7,050.5 | 3,236.5 | 2.18× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,531.5 | 703.0 | 2.18× faster |
| Arguments: sort descending | 512 × 3, float64 | 11,901.0 | 5,459.4 | 2.18× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,487.0 | 1,599.5 | 2.18× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,294.5 | 593.5 | 2.18× faster |
| Output reuse: signbit | 8 × 3, float64 | 386.6 | 177.0 | 2.18× faster |
| integer remainder | 3 elements, int64 | 388.8 | 177.9 | 2.19× faster |
| argmax | 1,024 elements | 1,124.7 | 514.4 | 2.19× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,254.0 | 1,488.0 | 2.19× faster |
| array equal | 1,024 elements | 1,603.4 | 732.9 | 2.19× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 3,292.0 | 1,502.0 | 2.19× faster |
| arcsinh | 1,024 elements | 17,011.5 | 7,757.7 | 2.19× faster |
| isinf | 3 elements | 379.6 | 173.1 | 2.19× faster |
| Output reuse: sign | 8 × 3, float64 | 416.7 | 190.0 | 2.19× faster |
| isfinite | 3 elements | 377.5 | 172.0 | 2.19× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,889.0 | 860.5 | 2.20× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 6,978.5 | 3,175.0 | 2.20× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,545.5 | 703.0 | 2.20× faster |
| Output reuse: sqrt | 8 × 3, float64 | 387.0 | 176.0 | 2.20× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,197.0 | 2,813.5 | 2.20× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 826.5 | 375.0 | 2.20× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,534.0 | 696.0 | 2.20× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,364.0 | 1,526.0 | 2.20× faster |
| flatnonzero | 1,024 elements | 3,354.4 | 1,521.5 | 2.20× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,787.0 | 2,166.5 | 2.21× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,511.5 | 683.5 | 2.21× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 12,769.5 | 5,772.5 | 2.21× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,735.0 | 2,589.5 | 2.21× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,825.5 | 2,628.0 | 2.22× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 792.5 | 357.5 | 2.22× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 6,986.5 | 3,151.5 | 2.22× faster |
| right shift | 3 elements | 363.1 | 163.6 | 2.22× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,431.0 | 1,545.5 | 2.22× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 50,242.5 | 22,622.0 | 2.22× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,276.5 | 1,475.0 | 2.22× faster |
| integer less | 3 elements, int64 | 369.1 | 166.0 | 2.22× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 5,415.8 | 2,435.0 | 2.22× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 3,557.0 | 1,599.0 | 2.22× faster |
| Array protocol: reversed | 1,024 int64 elements | 26,455.2 | 11,889.8 | 2.23× faster |
| Array method: astype | 3 elements | 313.1 | 140.7 | 2.23× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,917.5 | 2,209.5 | 2.23× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 820.5 | 368.5 | 2.23× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 50,452.0 | 22,655.0 | 2.23× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,297.0 | 1,479.5 | 2.23× faster |
| integer greater | 3 elements, int64 | 366.6 | 164.5 | 2.23× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,364.0 | 1,951.5 | 2.24× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,535.5 | 686.5 | 2.24× faster |
| hypot | 3 elements | 376.0 | 168.1 | 2.24× faster |
| integer greater equal | 3 elements, int64 | 366.5 | 163.8 | 2.24× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,289.0 | 575.5 | 2.24× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 5,095.0 | 2,274.0 | 2.24× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 5,027.5 | 2,241.5 | 2.24× faster |
| integer power | 3 elements, int64 | 364.8 | 162.5 | 2.24× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,775.0 | 2,127.0 | 2.24× faster |
| integer less equal | 3 elements, int64 | 369.1 | 164.3 | 2.25× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,598.5 | 711.5 | 2.25× faster |
| bitwise xor | 3 elements | 364.2 | 162.1 | 2.25× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 5,033.5 | 2,240.0 | 2.25× faster |
| floor | 3 elements | 338.3 | 150.4 | 2.25× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 5,100.0 | 2,266.5 | 2.25× faster |
| ceil | 3 elements | 338.3 | 150.3 | 2.25× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,047.0 | 1,352.0 | 2.25× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 5,022.5 | 2,227.0 | 2.26× faster |
| linalg.norm | 1,024 elements | 2,483.6 | 1,101.1 | 2.26× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,744.5 | 2,103.0 | 2.26× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 795.5 | 352.5 | 2.26× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 1,285.5 | 569.5 | 2.26× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,404.0 | 1,508.0 | 2.26× faster |
| copysign | 1,024 elements | 1,251.9 | 553.9 | 2.26× faster |
| bitwise and | 3 elements | 363.9 | 161.0 | 2.26× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 810.5 | 358.5 | 2.26× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 1,902.5 | 841.5 | 2.26× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,276.0 | 563.5 | 2.26× faster |
| bitwise or | 3 elements | 365.1 | 161.2 | 2.26× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,393.0 | 614.5 | 2.27× faster |
| left shift | 3 elements | 368.4 | 162.5 | 2.27× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,503.0 | 662.5 | 2.27× faster |
| equal | 3 elements | 379.1 | 167.1 | 2.27× faster |
| greater | 3 elements | 385.1 | 169.6 | 2.27× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 886.5 | 390.0 | 2.27× faster |
| Output reuse: isposinf | 512 × 3, float64 | 2,674.8 | 1,175.1 | 2.28× faster |
| less | 3 elements | 377.9 | 165.7 | 2.28× faster |
| not equal | 3 elements | 377.1 | 165.2 | 2.28× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 1,277.5 | 559.0 | 2.29× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 5,090.5 | 2,227.0 | 2.29× faster |
| Output reuse: isnan | 8 × 3, float64 | 405.6 | 177.4 | 2.29× faster |
| array split | 3 elements | 5,123.7 | 2,238.7 | 2.29× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 879.0 | 384.0 | 2.29× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,294.5 | 565.5 | 2.29× faster |
| less equal | 3 elements | 376.9 | 164.6 | 2.29× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 5,475.0 | 2,390.5 | 2.29× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 3,915.0 | 1,709.0 | 2.29× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,404.5 | 612.5 | 2.29× faster |
| Output reuse: isinf | 8 × 3, float64 | 410.8 | 179.1 | 2.29× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 3,958.0 | 1,725.5 | 2.29× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,415.0 | 616.5 | 2.30× faster |
| Output reuse: take | 512 × 3, float64 | 3,421.9 | 1,490.7 | 2.30× faster |
| Output reuse: invert | 8 × 3, int64 | 387.4 | 168.7 | 2.30× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 871.5 | 379.5 | 2.30× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,076.0 | 2,210.0 | 2.30× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 2,247.5 | 977.9 | 2.30× faster |
| greater equal | 3 elements | 378.1 | 164.4 | 2.30× faster |
| Array protocol: pickle | 3 int64 elements | 4,227.1 | 1,837.0 | 2.30× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 806.0 | 350.0 | 2.30× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 5,461.5 | 2,371.0 | 2.30× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 2,243.0 | 973.5 | 2.30× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 816.0 | 354.0 | 2.31× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,320.5 | 572.0 | 2.31× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,291.0 | 559.0 | 2.31× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,295.5 | 560.0 | 2.31× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,941.0 | 839.0 | 2.31× faster |
| Output reuse: abs | 8 × 3, float64 | 396.7 | 171.4 | 2.31× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 1,463.0 | 631.6 | 2.32× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,294.0 | 558.5 | 2.32× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,278.0 | 551.5 | 2.32× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,987.0 | 2,150.5 | 2.32× faster |
| Output reuse: positive | 8 × 3, float64 | 398.4 | 171.7 | 2.32× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 3,841.5 | 1,655.5 | 2.32× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,322.0 | 569.0 | 2.32× faster |
| vstack | 1,024 elements | 2,235.2 | 961.7 | 2.32× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 3,940.0 | 1,693.0 | 2.33× faster |
| Output reuse: ceil | 8 × 3, float64 | 424.5 | 182.4 | 2.33× faster |
| Output reuse: floor | 8 × 3, float64 | 421.4 | 181.0 | 2.33× faster |
| array equiv | 1,024 elements | 1,943.9 | 834.4 | 2.33× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,023.0 | 2,156.0 | 2.33× faster |
| sqrt out | 8 elements | 384.7 | 165.1 | 2.33× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,451.5 | 1,479.5 | 2.33× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,414.0 | 606.0 | 2.33× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,828.0 | 2,069.0 | 2.33× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 26,512.4 | 11,359.6 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 903.0 | 386.5 | 2.34× faster |
| Output reuse: round | 8 × 3, float64 | 942.2 | 403.2 | 2.34× faster |
| Output reuse: negative | 8 × 3, float64 | 406.4 | 173.4 | 2.34× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 4,039.7 | 1,722.7 | 2.34× faster |
| Output reuse: rint | 8 × 3, float64 | 418.6 | 178.2 | 2.35× faster |
| copy | 1,024 elements | 648.4 | 276.0 | 2.35× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,066.0 | 453.5 | 2.35× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,422.5 | 604.0 | 2.36× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 2,472.1 | 1,048.5 | 2.36× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 1,289.0 | 546.5 | 2.36× faster |
| integer add | 3 elements, int64 | 364.4 | 154.3 | 2.36× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,325.0 | 561.0 | 2.36× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 5,253.5 | 2,224.0 | 2.36× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,106.0 | 2,161.0 | 2.36× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,314.0 | 1,400.5 | 2.37× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 899.5 | 380.0 | 2.37× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,311.5 | 553.5 | 2.37× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 4,141.5 | 1,747.5 | 2.37× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,415.0 | 596.5 | 2.37× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 13,238.5 | 5,570.5 | 2.38× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,557.0 | 1,917.0 | 2.38× faster |
| split | 3 elements | 5,610.0 | 2,358.3 | 2.38× faster |
| transpose | 1 × 3 | 359.5 | 151.1 | 2.38× faster |
| cos | 3 elements | 341.7 | 143.6 | 2.38× faster |
| diff | 1,024 elements | 2,134.0 | 896.2 | 2.38× faster |
| integer subtract | 3 elements, int64 | 366.8 | 153.8 | 2.38× faster |
| Output reuse: fabs | 8 × 3, float64 | 408.3 | 171.2 | 2.38× faster |
| integer multiply | 3 elements, int64 | 364.7 | 152.9 | 2.39× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,330.0 | 557.5 | 2.39× faster |
| maximum | 3 elements | 380.1 | 159.3 | 2.39× faster |
| minimum | 3 elements | 381.2 | 159.7 | 2.39× faster |
| transpose | 16 × 64 | 360.9 | 151.0 | 2.39× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 5,619.0 | 2,350.0 | 2.39× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 805.5 | 336.5 | 2.39× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,515.5 | 1,886.0 | 2.39× faster |
| Output reuse: vecdot | 8 × 3, float64 | 955.9 | 399.1 | 2.40× faster |
| operator.floordiv | 3 elements | 418.3 | 174.5 | 2.40× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,954.0 | 2,065.0 | 2.40× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 4,084.5 | 1,701.0 | 2.40× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 17,879.5 | 7,445.5 | 2.40× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,284.0 | 534.5 | 2.40× faster |
| unique: return counts | 512 elements | 12,997.4 | 5,403.3 | 2.41× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 5,741.5 | 2,383.5 | 2.41× faster |
| integer pow | 1,024 elements, int64 | 2,409.1 | 999.5 | 2.41× faster |
| unravel index | 3 elements | 747.4 | 309.9 | 2.41× faster |
| nonzero | 3 elements | 505.1 | 209.4 | 2.41× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,151.5 | 1,719.5 | 2.41× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,289.5 | 534.0 | 2.41× faster |
| logical and | 3 elements | 376.9 | 156.0 | 2.42× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,444.0 | 597.5 | 2.42× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,243.0 | 2,169.0 | 2.42× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,544.0 | 1,879.5 | 2.42× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,549.0 | 2,294.0 | 2.42× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,554.5 | 2,292.0 | 2.42× faster |
| Array protocol: iter | 1,024 int64 elements | 28,635.1 | 11,795.8 | 2.43× faster |
| Output reuse: hypot | 8 × 3, float64 | 832.1 | 342.6 | 2.43× faster |
| sin | 3 elements | 353.3 | 145.4 | 2.43× faster |
| integer operator.remainder | 3 elements, int64 | 411.5 | 169.3 | 2.43× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,427.0 | 587.0 | 2.43× faster |
| arccos | 3 elements | 336.7 | 138.5 | 2.43× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,446.0 | 594.0 | 2.43× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,557.0 | 639.5 | 2.43× faster |
| shape | 1,024 elements | 204.3 | 83.9 | 2.44× faster |
| shape | 3 elements | 204.1 | 83.8 | 2.44× faster |
| repeat | 1,024 elements | 2,832.1 | 1,162.8 | 2.44× faster |
| integer operator.greater | 3 elements, int64 | 395.7 | 162.2 | 2.44× faster |
| integer power | 1,024 elements, int64 | 2,367.4 | 970.0 | 2.44× faster |
| add | 3 elements | 743.0 | 304.4 | 2.44× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 19,936.5 | 8,167.0 | 2.44× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 1,284.5 | 526.0 | 2.44× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,327.5 | 543.6 | 2.44× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,452.0 | 594.0 | 2.44× faster |
| isscalar | 3 elements | 681.9 | 278.8 | 2.45× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 1,305.0 | 533.0 | 2.45× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 26,711.5 | 10,906.0 | 2.45× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,552.0 | 2,263.0 | 2.45× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 905.5 | 369.0 | 2.45× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,340.5 | 2,176.0 | 2.45× faster |
| Arguments: stack dtype | 8 × 3, float64 | 2,135.2 | 869.0 | 2.46× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 3,542.8 | 1,441.2 | 2.46× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,449.5 | 589.5 | 2.46× faster |
| isscalar | 1,024 elements | 683.7 | 277.9 | 2.46× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,446.0 | 587.5 | 2.46× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,995.0 | 1,216.5 | 2.46× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,570.0 | 637.5 | 2.46× faster |
| integer not equal | 3 elements, int64 | 487.5 | 197.8 | 2.46× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,333.5 | 540.5 | 2.47× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,558.5 | 2,250.0 | 2.47× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,579.5 | 2,256.0 | 2.47× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,638.5 | 1,872.5 | 2.48× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,317.5 | 531.5 | 2.48× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,466.0 | 591.0 | 2.48× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,501.5 | 604.5 | 2.48× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 19,812.0 | 7,974.5 | 2.48× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,420.0 | 571.5 | 2.48× faster |
| interp.unordered | 3 elements | 783.1 | 315.1 | 2.49× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,455.0 | 584.5 | 2.49× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 5,468.0 | 2,196.0 | 2.49× faster |
| integer operator.power | 3 elements, int64 | 386.4 | 154.8 | 2.50× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 19,320.0 | 7,738.0 | 2.50× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,423.5 | 570.0 | 2.50× faster |
| integer operator.equal | 3 elements, int64 | 394.9 | 158.1 | 2.50× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,513.0 | 605.5 | 2.50× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,447.0 | 579.0 | 2.50× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 917.6 | 367.0 | 2.50× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 27,009.0 | 10,801.5 | 2.50× faster |
| integer operator.power | 1,024 elements, int64 | 2,403.6 | 961.1 | 2.50× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,467.5 | 586.0 | 2.50× faster |
| integer positive | 3 elements, int64 | 328.6 | 131.2 | 2.50× faster |
| integer operator.not equal | 3 elements, int64 | 395.3 | 157.8 | 2.51× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 26,216.0 | 10,464.0 | 2.51× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 4,071.0 | 1,623.5 | 2.51× faster |
| arctan | 1,024 elements | 6,240.1 | 2,485.1 | 2.51× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,480.5 | 589.5 | 2.51× faster |
| log1p | 1,024 elements | 8,350.5 | 3,321.8 | 2.51× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 19,665.0 | 7,814.0 | 2.52× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,472.5 | 585.0 | 2.52× faster |
| integer operator.less equal | 3 elements, int64 | 398.0 | 158.1 | 2.52× faster |
| divmod | 3 elements | 1,013.0 | 402.3 | 2.52× faster |
| integer operator.less | 3 elements, int64 | 397.4 | 157.8 | 2.52× faster |
| where(condition): 2d | 512 × 2 | 5,649.7 | 2,242.3 | 2.52× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,482.0 | 587.0 | 2.52× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,060.0 | 1,209.0 | 2.53× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 581.9 | 229.8 | 2.53× faster |
| Output reuse: arctan | 512 × 3, float64 | 8,912.2 | 3,518.7 | 2.53× faster |
| invert | 3 elements | 329.8 | 130.1 | 2.53× faster |
| in-place mod | 3 elements | 897.5 | 354.0 | 2.54× faster |
| bitwise not | 3 elements | 329.6 | 130.0 | 2.54× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,004.5 | 1,185.0 | 2.54× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,337.5 | 527.5 | 2.54× faster |
| interp | 3 elements | 778.0 | 306.8 | 2.54× faster |
| integer operator.bitwise and | 3 elements, int64 | 394.6 | 155.6 | 2.54× faster |
| bitwise invert | 3 elements | 329.6 | 129.9 | 2.54× faster |
| arcsin | 1,024 elements | 6,208.3 | 2,446.0 | 2.54× faster |
| integer operator.greater equal | 3 elements, int64 | 401.5 | 158.1 | 2.54× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,991.0 | 1,177.0 | 2.54× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 26,951.5 | 10,602.0 | 2.54× faster |
| positive | 3 elements | 334.3 | 131.5 | 2.54× faster |
| operator.right shift | 3 elements | 396.9 | 156.1 | 2.54× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 5,538.5 | 2,175.0 | 2.55× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,980.0 | 777.0 | 2.55× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 1,307.0 | 512.5 | 2.55× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,659.5 | 1,824.5 | 2.55× faster |
| operator.xor | 3 elements | 397.3 | 155.3 | 2.56× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,689.5 | 1,830.0 | 2.56× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,901.0 | 741.0 | 2.57× faster |
| sign | 3 elements | 341.9 | 133.2 | 2.57× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 584.0 | 2.57× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,026.5 | 1,566.5 | 2.57× faster |
| 2D vector component-wise division | pre-existing rows | 420.1 | 163.2 | 2.57× faster |
| operator.left shift | 3 elements | 399.1 | 155.0 | 2.57× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,488.5 | 577.5 | 2.58× faster |
| integer operator.bitwise or | 3 elements, int64 | 398.6 | 154.5 | 2.58× faster |
| logical not | 3 elements | 336.0 | 130.2 | 2.58× faster |
| Arguments: tobytes order | 8 × 3, float64 | 396.4 | 153.6 | 2.58× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 21,047.5 | 8,154.5 | 2.58× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 18,021.0 | 6,978.0 | 2.58× faster |
| integer positive | 1,024 elements, int64 | 573.1 | 221.9 | 2.58× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 19,159.0 | 7,416.5 | 2.58× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,464.0 | 1,728.0 | 2.58× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 5,587.0 | 2,162.0 | 2.58× faster |
| random.rand | 3 elements | 516.2 | 199.7 | 2.58× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 8,244.0 | 3,185.5 | 2.59× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 8,507.5 | 3,286.5 | 2.59× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 2,015.5 | 776.0 | 2.60× faster |
| in-place bitwise and | 1,024 elements | 1,146.0 | 441.0 | 2.60× faster |
| reshape | 1,024 elements | 650.7 | 250.3 | 2.60× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 5,674.5 | 2,182.5 | 2.60× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,170.5 | 1,604.0 | 2.60× faster |
| log2 | 1,024 elements | 7,410.5 | 2,849.5 | 2.60× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,549.0 | 595.0 | 2.60× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,499.0 | 575.5 | 2.60× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,493.5 | 1,721.0 | 2.61× faster |
| matmul | 1,024 elements | 882.4 | 337.7 | 2.61× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,546.5 | 591.5 | 2.61× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 8,559.0 | 3,273.0 | 2.62× faster |
| integer maximum | 3 elements, int64 | 373.0 | 142.5 | 2.62× faster |
| in-place right shift | 1,024 elements | 1,328.5 | 507.5 | 2.62× faster |
| integer minimum | 3 elements, int64 | 371.4 | 141.8 | 2.62× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,641.0 | 2,152.0 | 2.62× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,467.0 | 559.0 | 2.62× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,977.5 | 1,896.0 | 2.63× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 770.0 | 293.0 | 2.63× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,462.5 | 556.0 | 2.63× faster |
| frombuffer.offset | 3 elements | 478.6 | 181.7 | 2.63× faster |
| Output reuse: argmax | 512 × 3, float64 | 4,941.8 | 1,876.0 | 2.63× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,525.5 | 579.0 | 2.63× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 25,412.0 | 9,640.0 | 2.64× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,503.0 | 570.0 | 2.64× faster |
| frombuffer.offset | 1,024 elements | 476.9 | 180.8 | 2.64× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,152.0 | 1,194.5 | 2.64× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 1,404.5 | 531.0 | 2.65× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,700.0 | 2,154.0 | 2.65× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 889.5 | 336.0 | 2.65× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,567.0 | 1,724.0 | 2.65× faster |
| integer negative | 3 elements, int64 | 350.7 | 132.3 | 2.65× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 25,154.5 | 9,487.0 | 2.65× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,457.5 | 549.5 | 2.65× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,080.0 | 1,535.5 | 2.66× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 24,933.0 | 9,377.0 | 2.66× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,439.0 | 540.5 | 2.66× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,521.5 | 1,697.5 | 2.66× faster |
| round.decimals | 3 elements | 2,360.7 | 885.6 | 2.67× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 7,149.0 | 2,679.0 | 2.67× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 7,932.5 | 2,972.5 | 2.67× faster |
| integer abs | 3 elements, int64 | 331.0 | 124.0 | 2.67× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,389.5 | 520.5 | 2.67× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,561.6 | 584.7 | 2.67× faster |
| dot | 1,024 elements | 621.9 | 232.6 | 2.67× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 18,926.0 | 7,078.0 | 2.67× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,118.0 | 1,166.0 | 2.67× faster |
| integer equal | 3 elements, int64 | 714.7 | 267.1 | 2.68× faster |
| Output reuse: arcsin | 512 × 3, float64 | 9,227.0 | 3,444.8 | 2.68× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,715.5 | 1,759.5 | 2.68× faster |
| Output reuse: log2 | 512 × 3, float64 | 10,833.6 | 4,042.3 | 2.68× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 18,567.0 | 6,899.0 | 2.69× faster |
| integer operator.invert | 3 elements, int64 | 349.7 | 129.8 | 2.69× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,604.0 | 1,708.5 | 2.69× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 25,080.0 | 9,306.5 | 2.69× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 7,916.5 | 2,934.0 | 2.70× faster |
| where | 1,024 elements | 1,947.9 | 721.7 | 2.70× faster |
| in-place floor divide | 3 elements | 927.0 | 343.0 | 2.70× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 7,222.0 | 2,672.0 | 2.70× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 24,340.5 | 9,004.5 | 2.70× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,055.0 | 1,499.0 | 2.71× faster |
| integer operator.add | 3 elements, int64 | 394.3 | 145.7 | 2.71× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 888.0 | 328.0 | 2.71× faster |
| count nonzero | 3 elements | 273.2 | 100.9 | 2.71× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 414.1 | 152.9 | 2.71× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,620.5 | 2,075.0 | 2.71× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,534.5 | 566.5 | 2.71× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,553.5 | 573.5 | 2.71× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,121.5 | 1,152.0 | 2.71× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,616.5 | 2,071.5 | 2.71× faster |
| Output reuse: log1p | 512 × 3, float64 | 12,870.5 | 4,746.4 | 2.71× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 4,617.5 | 1,700.0 | 2.72× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,390.0 | 511.5 | 2.72× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,861.5 | 2,156.5 | 2.72× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,870.5 | 2,159.0 | 2.72× faster |
| integer operator.multiply | 3 elements, int64 | 392.9 | 144.3 | 2.72× faster |
| integer operator.subtract | 3 elements, int64 | 395.2 | 145.1 | 2.72× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 3,919.0 | 1,438.0 | 2.73× faster |
| diag | 3 elements | 971.1 | 355.5 | 2.73× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 24,944.5 | 9,128.0 | 2.73× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 4,641.0 | 1,697.0 | 2.73× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 19,125.0 | 6,988.0 | 2.74× faster |
| arccos | 1,024 elements | 6,304.6 | 2,296.0 | 2.75× faster |
| around.decimals | 3 elements | 2,389.7 | 869.8 | 2.75× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,379.0 | 1,593.5 | 2.75× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,621.0 | 588.5 | 2.75× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,531.8 | 555.9 | 2.76× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,571.5 | 570.0 | 2.76× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 4,525.0 | 1,639.5 | 2.76× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,673.5 | 606.0 | 2.76× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,388.0 | 1,588.0 | 2.76× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,961.0 | 1,433.0 | 2.76× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,703.5 | 1,701.5 | 2.76× faster |
| vstack | 3 elements | 1,742.0 | 629.8 | 2.77× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 3,889.5 | 1,404.5 | 2.77× faster |
| Arguments: reshape copy | 8 × 3, float64 | 1,049.0 | 378.4 | 2.77× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 4,523.0 | 1,629.5 | 2.78× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,462.0 | 526.6 | 2.78× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,897.5 | 1,403.5 | 2.78× faster |
| sqrt | 3 elements | 327.0 | 117.5 | 2.78× faster |
| sort | 3 elements, non-monotonic | 776.1 | 278.8 | 2.78× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 4,621.5 | 1,659.5 | 2.78× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,493.0 | 536.0 | 2.79× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,474.0 | 528.5 | 2.79× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 4,513.0 | 1,618.0 | 2.79× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,509.1 | 540.7 | 2.79× faster |
| linspace: dtype=float64 | 512 samples | 5,550.0 | 1,986.7 | 2.79× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 13,369.5 | 4,782.5 | 2.80× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,426.0 | 1,225.0 | 2.80× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 585.1 | 209.2 | 2.80× faster |
| fliplr | 3 elements | 350.7 | 125.3 | 2.80× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,360.0 | 1,199.5 | 2.80× faster |
| fliplr | 1,024 elements | 352.4 | 125.8 | 2.80× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,729.0 | 2,399.0 | 2.80× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,414.5 | 504.0 | 2.81× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,579.5 | 562.5 | 2.81× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,353.0 | 1,193.0 | 2.81× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,626.5 | 578.5 | 2.81× faster |
| negative | 3 elements | 343.6 | 122.2 | 2.81× faster |
| linspace: dtype=int64 | 512 samples | 7,027.2 | 2,499.1 | 2.81× faster |
| Arguments: stack axis | 8 × 3, float64 | 2,214.7 | 786.5 | 2.82× faster |
| operator.matmul | 1,024 elements | 841.3 | 298.7 | 2.82× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,512.0 | 535.5 | 2.82× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,587.0 | 562.0 | 2.82× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 3,960.5 | 1,402.5 | 2.82× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,679.0 | 2,357.0 | 2.83× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,587.0 | 560.0 | 2.83× faster |
| stack | 1,024 elements | 2,534.7 | 894.4 | 2.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,496.5 | 528.0 | 2.83× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,352.0 | 1,182.5 | 2.83× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,957.5 | 1,396.0 | 2.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,493.0 | 526.0 | 2.84× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,479.0 | 1,225.5 | 2.84× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 4,730.5 | 1,665.0 | 2.84× faster |
| column stack | 3 elements | 1,631.3 | 574.0 | 2.84× faster |
| Output reuse: arccos | 512 × 3, float64 | 9,611.5 | 3,376.6 | 2.85× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 3,975.5 | 1,396.5 | 2.85× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,972.5 | 1,395.0 | 2.85× faster |
| reshape | 3 elements | 655.8 | 230.2 | 2.85× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,608.5 | 2,319.5 | 2.85× faster |
| integer true divide | 3 elements, int64 | 834.5 | 292.7 | 2.85× faster |
| distance | 1,024 elements | 2,392.1 | 838.7 | 2.85× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,522.0 | 533.0 | 2.86× faster |
| linspace: dtype=bool | 512 samples | 6,258.6 | 2,191.2 | 2.86× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 880.0 | 308.0 | 2.86× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 894.5 | 313.0 | 2.86× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,586.0 | 554.5 | 2.86× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,660.5 | 580.5 | 2.86× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,555.0 | 543.0 | 2.86× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,602.5 | 2,305.5 | 2.86× faster |
| absolute | 3 elements | 342.8 | 119.6 | 2.87× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,531.5 | 534.2 | 2.87× faster |
| abs | 3 elements | 342.6 | 119.5 | 2.87× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,719.0 | 1,643.5 | 2.87× faster |
| 3D vector absolute value | pre-existing rows | 343.3 | 119.5 | 2.87× faster |
| integer divide | 3 elements, int64 | 841.2 | 292.7 | 2.87× faster |
| Output reuse: maximum | 8 × 3, float64 | 657.4 | 228.6 | 2.88× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,564.5 | 1,239.0 | 2.88× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 4,128.5 | 1,434.5 | 2.88× faster |
| inner | 1,024 elements | 832.0 | 289.0 | 2.88× faster |
| 2D vector absolute value | pre-existing rows | 343.8 | 119.3 | 2.88× faster |
| diff | 3 elements | 1,728.8 | 599.1 | 2.89× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 1,282.1 | 443.4 | 2.89× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,600.5 | 553.5 | 2.89× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,575.0 | 544.0 | 2.90× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,485.5 | 513.0 | 2.90× faster |
| integer operator.positive | 1,024 elements, int64 | 635.2 | 219.3 | 2.90× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,620.0 | 1,592.5 | 2.90× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,584.0 | 546.0 | 2.90× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,489.0 | 512.5 | 2.91× faster |
| argmin | 1,024 elements | 1,123.4 | 386.6 | 2.91× faster |
| flatnonzero | 3 elements | 888.7 | 305.8 | 2.91× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,606.0 | 550.5 | 2.92× faster |
| ones | 1,024 elements | 1,107.0 | 379.3 | 2.92× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 2,244.3 | 767.9 | 2.92× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,517.0 | 519.0 | 2.92× faster |
| broadcast arrays | 3 elements | 1,052.1 | 359.4 | 2.93× faster |
| integer operator.absolute | 3 elements, int64 | 350.9 | 119.8 | 2.93× faster |
| diag | 32 elements | 1,343.3 | 458.5 | 2.93× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 933.0 | 318.0 | 2.93× faster |
| broadcast arrays | 1,024 elements | 1,058.3 | 360.5 | 2.94× faster |
| Arguments: index range | 512 × 3, float64 | 27,578.6 | 9,391.7 | 2.94× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,652.5 | 562.5 | 2.94× faster |
| 2D vector unary plus | pre-existing rows | 360.8 | 122.2 | 2.95× faster |
| eye | 2 × 2 | 1,001.9 | 338.5 | 2.96× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 901.0 | 303.0 | 2.97× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,912.2 | 642.8 | 2.97× faster |
| Output reuse: clip | 8 × 3, float64 | 1,848.9 | 621.4 | 2.98× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,510.5 | 507.0 | 2.98× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 2,297.4 | 770.6 | 2.98× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,561.5 | 1,192.0 | 2.99× faster |
| ptp | 1,024 elements | 2,428.3 | 812.0 | 2.99× faster |
| array equal | 3 elements | 1,211.6 | 404.4 | 3.00× faster |
| squared length | 1,024 elements | 688.0 | 229.0 | 3.00× faster |
| integer operator.negative | 3 elements, int64 | 376.0 | 124.8 | 3.01× faster |
| Output reuse: minimum | 8 × 3, float64 | 691.4 | 229.4 | 3.01× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 4,482.0 | 1,482.5 | 3.02× faster |
| 3D vector unary plus | pre-existing rows | 369.8 | 122.3 | 3.02× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,621.5 | 1,197.5 | 3.02× faster |
| around | 1,024 elements | 1,346.7 | 444.8 | 3.03× faster |
| Output reuse: copysign | 512 × 3, float64 | 1,895.4 | 625.0 | 3.03× faster |
| expm1 | 1,024 elements | 7,465.9 | 2,459.2 | 3.04× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 903.0 | 297.0 | 3.04× faster |
| variable-count repeat | 512 elements, int64, reversed | 15,581.0 | 5,113.0 | 3.05× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,464.5 | 480.0 | 3.05× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 2,137.5 | 700.0 | 3.05× faster |
| integer operator.positive | 3 elements, int64 | 373.5 | 122.3 | 3.05× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 864.5 | 283.0 | 3.05× faster |
| Arguments: searchsorted right | 512 elements | 996.1 | 326.0 | 3.06× faster |
| Arguments: diff order axis | 512 × 3, float64 | 9,826.0 | 3,212.3 | 3.06× faster |
| Output reuse: stack | 8 × 3, float64 | 2,222.4 | 726.4 | 3.06× faster |
| bool | scalar 3 | 256.1 | 83.7 | 3.06× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 869.0 | 284.0 | 3.06× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 1,554.0 | 507.0 | 3.07× faster |
| array equiv | 3 elements | 1,527.1 | 498.0 | 3.07× faster |
| isneginf | 1,024 elements | 1,796.7 | 585.0 | 3.07× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,596.0 | 519.5 | 3.07× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,190.5 | 387.5 | 3.07× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,549.0 | 504.0 | 3.07× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,730.0 | 1,210.0 | 3.08× faster |
| tan | 3 elements | 673.6 | 218.4 | 3.08× faster |
| linspace: retstep=True | 512 samples | 5,277.0 | 1,708.7 | 3.09× faster |
| Arguments: clip aliases | 512 × 3, float64 | 2,955.7 | 955.8 | 3.09× faster |
| bool | scalar 1,024 | 255.5 | 82.6 | 3.09× faster |
| integer operator.true divide | 3 elements, int64 | 872.1 | 281.7 | 3.10× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,958.0 | 2,243.5 | 3.10× faster |
| variable-count repeat | 512 elements, int64, contiguous | 15,082.5 | 4,855.5 | 3.11× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,519.5 | 489.0 | 3.11× faster |
| Arguments: clip bounds | 512 × 3, float64 | 2,583.1 | 831.2 | 3.11× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,688.0 | 2,149.5 | 3.11× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,526.5 | 489.5 | 3.12× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 21,749.5 | 6,961.0 | 3.12× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,572.0 | 503.0 | 3.13× faster |
| variable-count repeat | 512 elements, float64, reversed | 15,839.5 | 5,067.0 | 3.13× faster |
| variable-count repeat | 512 elements, float64, contiguous | 15,027.5 | 4,804.0 | 3.13× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,510.5 | 481.5 | 3.14× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 923.0 | 294.0 | 3.14× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,414.5 | 450.5 | 3.14× faster |
| isposinf | 1,024 elements | 2,206.7 | 702.4 | 3.14× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 21,435.5 | 6,812.0 | 3.15× faster |
| sum method: out | 8 × 4 × 3, float64 | 1,871.7 | 593.1 | 3.16× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 360.4 | 114.0 | 3.16× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,786.0 | 1,510.5 | 3.17× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,554.5 | 490.0 | 3.17× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,904.0 | 1,545.5 | 3.17× faster |
| Array protocol: contains | 1,024 int64 elements | 1,808.4 | 569.6 | 3.17× faster |
| result type | 3 elements | 233.2 | 73.4 | 3.18× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 673.8 | 211.5 | 3.19× faster |
| Output reuse: fmax | 8 × 3, float64 | 678.0 | 212.5 | 3.19× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 681.6 | 213.5 | 3.19× faster |
| 2D vector negation | pre-existing rows | 365.5 | 114.4 | 3.19× faster |
| Output reuse: ptp | 8 × 3, float64 | 3,140.1 | 982.0 | 3.20× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 7,193.0 | 2,239.1 | 3.21× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 2,149.1 | 668.0 | 3.22× faster |
| cumsum | 1,024 elements | 3,761.7 | 1,168.5 | 3.22× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,971.7 | 611.9 | 3.22× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 839.5 | 258.5 | 3.25× faster |
| nanmax | 1,024 elements, finite/NaN | 2,893.7 | 890.9 | 3.25× faster |
| Arguments: unique equal nan | 512 elements | 11,764.8 | 3,609.5 | 3.26× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 14,762.4 | 4,524.0 | 3.26× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,222.0 | 1,293.0 | 3.27× faster |
| moveaxis | 16 × 64 | 2,122.8 | 649.9 | 3.27× faster |
| hstack | 1,024 elements | 1,854.3 | 567.6 | 3.27× faster |
| in-place bitwise xor | 1,024 elements | 1,227.0 | 375.5 | 3.27× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 839.0 | 256.5 | 3.27× faster |
| result type | 1,024 elements | 241.8 | 73.9 | 3.27× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,520.0 | 464.5 | 3.27× faster |
| full | 1,024 elements | 977.3 | 298.4 | 3.28× faster |
| in-place bitwise or | 1,024 elements | 1,171.0 | 357.5 | 3.28× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 934.0 | 285.0 | 3.28× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,572.0 | 479.5 | 3.28× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,905.0 | 1,496.0 | 3.28× faster |
| ones like | 1,024 elements | 1,362.0 | 415.4 | 3.28× faster |
| Output reuse: fmin | 8 × 3, float64 | 688.9 | 210.1 | 3.28× faster |
| Array method: max | 3 elements | 532.0 | 161.9 | 3.29× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,233.0 | 1,592.0 | 3.29× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,188.5 | 1,578.0 | 3.29× faster |
| log10 | 1,024 elements | 9,339.9 | 2,833.0 | 3.30× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,199.0 | 1,273.0 | 3.30× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,513.0 | 458.5 | 3.30× faster |
| 3D vector negation | pre-existing rows | 379.1 | 114.8 | 3.30× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,707.0 | 1,425.0 | 3.30× faster |
| Output reuse: equal | 8 × 3, float64 | 639.1 | 193.4 | 3.30× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,454.5 | 440.0 | 3.31× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,837.5 | 1,461.5 | 3.31× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,229.5 | 1,274.5 | 3.32× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,710.5 | 1,417.5 | 3.32× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,131.0 | 1,243.0 | 3.32× faster |
| Array method: prod | 3 elements | 687.4 | 206.6 | 3.33× faster |
| moveaxis | 1 × 3 | 2,113.6 | 634.8 | 3.33× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,225.5 | 368.0 | 3.33× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 850.5 | 255.0 | 3.34× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,150.0 | 1,243.0 | 3.34× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,717.0 | 1,411.0 | 3.34× faster |
| Output reuse: expm1 | 512 × 3, float64 | 11,595.2 | 3,468.3 | 3.34× faster |
| Output reuse: less | 8 × 3, float64 | 650.7 | 194.0 | 3.35× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,751.0 | 1,714.5 | 3.35× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,617.0 | 482.0 | 3.35× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,744.5 | 1,413.5 | 3.36× faster |
| Array method: any | 3 elements | 1,104.0 | 328.9 | 3.36× faster |
| Output reuse: log10 | 512 × 3, float64 | 13,678.4 | 4,073.3 | 3.36× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,749.0 | 1,414.0 | 3.36× faster |
| round | 1,024 elements | 1,353.4 | 402.7 | 3.36× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,542.0 | 458.5 | 3.36× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 6,094.7 | 1,812.2 | 3.36× faster |
| Output reuse: positive | 512 × 3, float64 | 1,012.6 | 300.5 | 3.37× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,538.0 | 455.5 | 3.38× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,574.0 | 465.5 | 3.38× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,738.0 | 1,401.0 | 3.38× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,818.0 | 1,719.0 | 3.38× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,824.5 | 1,720.5 | 3.39× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,238.5 | 1,248.0 | 3.40× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,501.5 | 441.5 | 3.40× faster |
| eye | 32 × 32 | 1,456.2 | 428.0 | 3.40× faster |
| ix  | 1,024 elements | 1,934.2 | 568.4 | 3.40× faster |
| full like | 1,024 elements | 1,173.7 | 344.7 | 3.40× faster |
| trace | 32 × 32 | 1,069.6 | 313.8 | 3.41× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,533.5 | 448.5 | 3.42× faster |
| Output reuse: argmin | 8 × 3, float64 | 916.4 | 267.5 | 3.43× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,802.0 | 1,401.5 | 3.43× faster |
| Output reuse: not equal | 8 × 3, float64 | 682.9 | 199.3 | 3.43× faster |
| Array method: min | 3 elements | 561.7 | 163.4 | 3.44× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,813.5 | 1,687.5 | 3.45× faster |
| sin out | 512 elements | 4,025.6 | 1,167.5 | 3.45× faster |
| take | 3 elements | 847.4 | 245.4 | 3.45× faster |
| all | 1,024 elements | 2,208.8 | 639.6 | 3.45× faster |
| Output reuse: argmax | 8 × 3, float64 | 915.0 | 264.9 | 3.45× faster |
| Output reuse: copysign | 8 × 3, float64 | 662.9 | 191.3 | 3.47× faster |
| sin | 1,024 elements | 6,818.6 | 1,965.3 | 3.47× faster |
| outer | 1,024 elements | 12,074.5 | 3,479.9 | 3.47× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 13,725.0 | 3,955.5 | 3.47× faster |
| Array method: sum | 1,024 elements | 787.5 | 226.8 | 3.47× faster |
| in-place left shift | 1,024 elements | 1,200.0 | 345.5 | 3.47× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,470.5 | 423.0 | 3.48× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,743.0 | 1,363.5 | 3.48× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 1,987.5 | 571.2 | 3.48× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 20,998.5 | 6,034.0 | 3.48× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 4,128.5 | 1,185.0 | 3.48× faster |
| Output reuse: greater | 8 × 3, float64 | 663.1 | 190.3 | 3.48× faster |
| rollaxis | 1 × 3 | 617.5 | 177.1 | 3.49× faster |
| rollaxis | 16 × 64 | 621.1 | 178.1 | 3.49× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 19,623.0 | 5,620.5 | 3.49× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 12,701.0 | 3,637.5 | 3.49× faster |
| nanmin | 1,024 elements, finite/NaN | 2,840.6 | 812.5 | 3.50× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 1,541.5 | 439.5 | 3.51× faster |
| ravel multi index | 3 elements | 910.8 | 259.3 | 3.51× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 13,341.5 | 3,794.0 | 3.52× faster |
| Arguments: index range | 8 × 3, float64 | 2,238.5 | 635.4 | 3.52× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,581.0 | 448.5 | 3.53× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 13,759.0 | 3,896.5 | 3.53× faster |
| Output reuse: degrees | 512 × 3, float64 | 2,418.9 | 683.3 | 3.54× faster |
| Output reuse: greater equal | 8 × 3, float64 | 676.3 | 191.0 | 3.54× faster |
| trace | 1 × 3 | 1,047.9 | 295.7 | 3.54× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 12,947.0 | 3,644.0 | 3.55× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 907.0 | 255.0 | 3.56× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,586.5 | 446.0 | 3.56× faster |
| Output reuse: less equal | 8 × 3, float64 | 670.2 | 188.4 | 3.56× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,221.5 | 1,181.5 | 3.57× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 27,543.0 | 7,699.5 | 3.58× faster |
| Output reuse: cos | 512 × 3, float64 | 10,692.4 | 2,987.3 | 3.58× faster |
| vector norm: ord=0, axis=0 | 512 elements | 3,266.1 | 910.4 | 3.59× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 21,637.0 | 6,029.5 | 3.59× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 11,839.0 | 3,298.5 | 3.59× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 13,742.5 | 3,826.0 | 3.59× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,763.0 | 1,603.5 | 3.59× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,705.0 | 1,587.0 | 3.59× faster |
| positive | 1,024 elements | 804.9 | 223.8 | 3.60× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 20,027.5 | 5,565.0 | 3.60× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 12,772.5 | 3,544.0 | 3.60× faster |
| cross | 1,024 × 3 | 23,135.2 | 6,415.3 | 3.61× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 12,085.5 | 3,346.0 | 3.61× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 22,083.5 | 6,108.5 | 3.62× faster |
| 3D vector component-wise division | pre-existing rows | 600.4 | 166.0 | 3.62× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 12,681.0 | 3,497.0 | 3.63× faster |
| ix  | 3 elements | 1,976.6 | 544.9 | 3.63× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 6,561.0 | 1,805.0 | 3.63× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 2,073.5 | 569.5 | 3.64× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 12,960.0 | 3,542.0 | 3.66× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 6,684.0 | 1,822.0 | 3.67× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 13,114.5 | 3,572.5 | 3.67× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 3,206.8 | 871.5 | 3.68× faster |
| in-place power | 3 elements | 510.5 | 138.5 | 3.69× faster |
| Arguments: searchsorted right | 8 elements | 974.4 | 264.3 | 3.69× faster |
| stack | 3 elements | 1,864.5 | 505.1 | 3.69× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 21,651.0 | 5,861.0 | 3.69× faster |
| Output reuse: sin | 512 × 3, float64 | 10,479.7 | 2,827.9 | 3.71× faster |
| argwhere | 1,024 elements | 5,245.5 | 1,414.8 | 3.71× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 13,244.5 | 3,569.5 | 3.71× faster |
| cos | 1,024 elements | 7,580.5 | 2,039.9 | 3.72× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 13,103.0 | 3,523.0 | 3.72× faster |
| linspace: endpoint=False | 512 samples | 4,739.5 | 1,272.0 | 3.73× faster |
| Array protocol: iter | 3 int64 elements | 571.6 | 153.3 | 3.73× faster |
| Output reuse: sum | 512 × 3, float64 | 9,321.4 | 2,497.9 | 3.73× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 12,074.5 | 3,233.0 | 3.73× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 2,687.5 | 716.4 | 3.75× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 3,320.1 | 880.2 | 3.77× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 14,547.5 | 3,856.5 | 3.77× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 821.6 | 217.8 | 3.77× faster |
| int64 | scalar 1,024 | 306.4 | 81.0 | 3.78× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,746.0 | 1,253.0 | 3.79× faster |
| Output reuse: tan | 512 × 3, float64 | 11,157.8 | 2,937.2 | 3.80× faster |
| meshgrid | two 32-element vectors | 11,277.6 | 2,966.7 | 3.80× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 12,579.0 | 3,308.0 | 3.80× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,850.5 | 1,275.5 | 3.80× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 3,964.6 | 1,042.5 | 3.80× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 14,553.5 | 3,816.5 | 3.81× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 14,866.5 | 3,897.0 | 3.81× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 6,889.5 | 1,803.5 | 3.82× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,040.0 | 1,057.5 | 3.82× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 14,837.0 | 3,882.0 | 3.82× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 1,163.8 | 304.5 | 3.82× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 12,286.5 | 3,210.0 | 3.83× faster |
| identity | 2 × 2 | 1,385.2 | 361.3 | 3.83× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 12,563.5 | 3,274.5 | 3.84× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 4,083.5 | 1,063.0 | 3.84× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 9,684.5 | 2,514.6 | 3.85× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,539.5 | 399.5 | 3.85× faster |
| expand dims | 1,024 elements | 1,261.4 | 327.1 | 3.86× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 3,551.1 | 920.8 | 3.86× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,792.0 | 1,241.5 | 3.86× faster |
| 2D vector addition | indexed row, tuple as left operand | 854.8 | 221.2 | 3.86× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 6,834.1 | 1,766.1 | 3.87× faster |
| int64 | scalar 3 | 316.3 | 81.7 | 3.87× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,934.0 | 1,274.0 | 3.87× faster |
| intp | scalar 3 | 316.1 | 81.3 | 3.89× faster |
| rad2deg | 1,024 elements | 1,731.5 | 445.2 | 3.89× faster |
| intp | scalar 1,024 | 316.0 | 81.2 | 3.89× faster |
| degrees | 1,024 elements | 1,738.7 | 446.3 | 3.90× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 859.2 | 220.5 | 3.90× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 9,796.0 | 2,508.3 | 3.91× faster |
| expand dims | 3 elements | 1,272.7 | 325.6 | 3.91× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,267.0 | 1,091.5 | 3.91× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 5,257.0 | 1,341.0 | 3.92× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 2,498.5 | 637.0 | 3.92× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 850.8 | 216.0 | 3.94× faster |
| 2D vector addition | indexed row, tuple as right operand | 855.6 | 217.2 | 3.94× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 838.6 | 212.6 | 3.94× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 13,954.5 | 3,536.5 | 3.95× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 4,172.0 | 1,056.5 | 3.95× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 11,900.0 | 3,009.5 | 3.95× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 870.0 | 219.9 | 3.96× faster |
| amin | 1,024 elements | 1,449.8 | 365.9 | 3.96× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 2,448.0 | 617.5 | 3.96× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 867.2 | 218.2 | 3.97× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,366.5 | 1,098.5 | 3.97× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 5,181.0 | 1,303.0 | 3.98× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 871.2 | 219.1 | 3.98× faster |
| broadcast shapes | 1,024 elements | 1,103.5 | 276.8 | 3.99× faster |
| unique: return index | 512 elements | 14,894.7 | 3,731.5 | 3.99× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 866.3 | 217.0 | 3.99× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 13,974.5 | 3,492.0 | 4.00× faster |
| 3D vector addition | indexed row, tuple as left operand | 890.9 | 222.5 | 4.00× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 890.5 | 221.7 | 4.02× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 890.8 | 221.0 | 4.03× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 3,989.1 | 984.9 | 4.05× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 14,203.0 | 3,501.5 | 4.06× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 13,996.5 | 3,444.5 | 4.06× faster |
| identity | 32 × 32 | 1,854.0 | 456.2 | 4.06× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 13,704.3 | 3,371.4 | 4.06× faster |
| broadcast shapes | 3 elements | 1,125.3 | 276.7 | 4.07× faster |
| Arguments: index tuple | 8 × 3, float64 | 1,721.3 | 423.0 | 4.07× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,900.0 | 1,446.5 | 4.08× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,386.5 | 585.0 | 4.08× faster |
| Arguments: index tuple | 512 × 3, float64 | 1,688.7 | 413.1 | 4.09× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,338.5 | 572.0 | 4.09× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,995.5 | 1,463.0 | 4.10× faster |
| 3D vector addition | indexed row, tuple as right operand | 895.4 | 218.4 | 4.10× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 889.5 | 216.9 | 4.10× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,136.5 | 1,494.5 | 4.11× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 12,106.0 | 2,937.0 | 4.12× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,772.7 | 429.7 | 4.13× faster |
| clip | 1,024 elements | 2,299.5 | 557.2 | 4.13× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 886.1 | 214.0 | 4.14× faster |
| amax | 1,024 elements | 1,454.3 | 351.0 | 4.14× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 6,573.5 | 1,579.0 | 4.16× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,081.0 | 1,457.0 | 4.17× faster |
| Array method: any | 1,024 elements | 1,383.7 | 330.3 | 4.19× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,362.0 | 1,279.0 | 4.19× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,301.0 | 1,263.0 | 4.20× faster |
| Arguments: ones like shape | 8 × 3, float64 | 1,193.4 | 284.0 | 4.20× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 4,095.9 | 973.1 | 4.21× faster |
| full like | 3 elements | 893.2 | 212.0 | 4.21× faster |
| fabs | 1,024 elements | 1,770.4 | 418.1 | 4.23× faster |
| Arguments: full like shape | 8 × 3, float64 | 1,214.8 | 286.3 | 4.24× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 2,454.5 | 577.5 | 4.25× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,694.0 | 627.0 | 4.30× faster |
| Arguments: prod dtype | 8 × 3, float64 | 2,412.2 | 560.9 | 4.30× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,687.5 | 624.5 | 4.30× faster |
| repeat | 3 elements | 841.9 | 195.6 | 4.30× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,477.5 | 574.0 | 4.32× faster |
| Output reuse: cumprod | 512 × 3, float64 | 8,949.9 | 2,073.1 | 4.32× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,489.0 | 575.0 | 4.33× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,750.5 | 634.5 | 4.33× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,523.5 | 581.0 | 4.34× faster |
| Output reuse: std | 512 × 3, float64 | 30,461.9 | 7,006.0 | 4.35× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,405.0 | 323.0 | 4.35× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,602.0 | 595.5 | 4.37× faster |
| Output reuse: cumsum | 512 × 3, float64 | 8,673.1 | 1,980.3 | 4.38× faster |
| Output reuse: var | 512 × 3, float64 | 29,495.3 | 6,715.0 | 4.39× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,549.5 | 579.0 | 4.40× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,692.0 | 610.0 | 4.41× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,558.0 | 579.5 | 4.41× faster |
| full | 3 elements | 726.4 | 164.5 | 4.42× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,598.0 | 588.0 | 4.42× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,681.0 | 606.0 | 4.42× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,701.0 | 610.0 | 4.43× faster |
| broadcast to | 1,024 elements | 2,108.1 | 474.5 | 4.44× faster |
| Arguments: std correction | 512 × 3, float64 | 30,413.0 | 6,836.2 | 4.45× faster |
| Arguments: std ddof | 512 × 3, float64 | 30,770.1 | 6,885.9 | 4.47× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,666.0 | 596.5 | 4.47× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,626.5 | 587.0 | 4.47× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,697.0 | 602.5 | 4.48× faster |
| broadcast to | 3 elements | 2,123.4 | 474.1 | 4.48× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 5,953.0 | 1,328.0 | 4.48× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,424.0 | 540.5 | 4.48× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,710.0 | 603.5 | 4.49× faster |
| Arguments: var ddof | 512 × 3, float64 | 29,722.6 | 6,618.6 | 4.49× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,464.5 | 326.0 | 4.49× faster |
| tan | 1,024 elements | 9,260.0 | 2,060.0 | 4.50× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,726.0 | 605.5 | 4.50× faster |
| Output reuse: radians | 512 × 3, float64 | 2,425.8 | 538.2 | 4.51× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,526.0 | 559.5 | 4.51× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,830.0 | 626.5 | 4.52× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 2,552.5 | 565.0 | 4.52× faster |
| Arguments: prod dtype | 512 × 3, float64 | 9,503.7 | 2,103.1 | 4.52× faster |
| linalg.det | 32 × 32 | 9,898.1 | 2,188.4 | 4.52× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,669.5 | 590.0 | 4.52× faster |
| Arguments: std dtype | 512 × 3, float64 | 30,866.5 | 6,821.1 | 4.53× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,537.5 | 560.5 | 4.53× faster |
| Arguments: var dtype | 512 × 3, float64 | 29,633.4 | 6,543.6 | 4.53× faster |
| Arguments: var correction | 512 × 3, float64 | 29,552.0 | 6,524.4 | 4.53× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,642.5 | 582.5 | 4.54× faster |
| Arguments: array split axis | 8 × 3, float64 | 5,149.6 | 1,133.0 | 4.55× faster |
| vecdot | 3 elements | 710.4 | 156.2 | 4.55× faster |
| Output reuse: cumsum | 8 × 3, float64 | 2,041.4 | 448.5 | 4.55× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,582.5 | 567.0 | 4.55× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,909.0 | 1,077.5 | 4.56× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,647.0 | 581.0 | 4.56× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,761.0 | 606.0 | 4.56× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 5,894.5 | 1,292.5 | 4.56× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,433.0 | 533.0 | 4.56× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,707.0 | 593.0 | 4.56× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,777.0 | 608.0 | 4.57× faster |
| Arguments: array split axis | 512 × 3, float64 | 5,174.7 | 1,131.1 | 4.57× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,633.0 | 575.0 | 4.58× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,402.5 | 524.5 | 4.58× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,606.0 | 568.5 | 4.58× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 3,277.2 | 714.6 | 4.59× faster |
| Output reuse: cumprod | 8 × 3, float64 | 2,057.9 | 448.3 | 4.59× faster |
| 2D vector addition | existing row, tuple as left operand | 687.9 | 149.5 | 4.60× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,465.5 | 535.5 | 4.60× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,856.0 | 1,054.0 | 4.61× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,455.5 | 532.5 | 4.61× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,476.5 | 537.0 | 4.61× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,779.5 | 601.5 | 4.62× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,915.5 | 630.5 | 4.62× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 686.8 | 148.5 | 4.62× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,757.0 | 595.5 | 4.63× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,676.0 | 577.5 | 4.63× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,005.0 | 1,287.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,431.5 | 520.5 | 4.67× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 2,490.0 | 532.5 | 4.68× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,559.0 | 547.0 | 4.68× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,620.0 | 560.0 | 4.68× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,619.5 | 559.5 | 4.68× faster |
| 2D vector subtraction | existing row, tuple as right operand | 678.0 | 144.7 | 4.69× faster |
| determinant | 32 × 32 | 9,931.2 | 2,115.3 | 4.69× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,653.5 | 564.5 | 4.70× faster |
| 2D vector addition | existing row, tuple as right operand | 684.2 | 145.3 | 4.71× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 684.0 | 145.2 | 4.71× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,385.5 | 506.0 | 4.71× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,681.5 | 568.5 | 4.72× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,623.0 | 555.5 | 4.72× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 2,576.5 | 545.5 | 4.72× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 28,915.5 | 6,120.0 | 4.72× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,622.5 | 555.0 | 4.73× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,718.0 | 575.0 | 4.73× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 5,791.5 | 1,225.0 | 4.73× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,038.0 | 1,277.0 | 4.73× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,687.0 | 568.0 | 4.73× faster |
| outer | 3 elements | 1,677.7 | 354.2 | 4.74× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,371.5 | 500.5 | 4.74× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,738.0 | 577.5 | 4.74× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,435.0 | 302.5 | 4.74× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,692.5 | 567.5 | 4.74× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 5,825.0 | 1,227.5 | 4.75× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,676.5 | 563.5 | 4.75× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 10,245.8 | 2,155.9 | 4.75× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 696.7 | 146.5 | 4.76× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,369.0 | 498.0 | 4.76× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,542.0 | 324.0 | 4.76× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,628.5 | 552.0 | 4.76× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,622.5 | 550.5 | 4.76× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,781.5 | 583.5 | 4.77× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,555.5 | 536.0 | 4.77× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 988.0 | 207.2 | 4.77× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,802.0 | 586.5 | 4.78× faster |
| 3D vector addition | existing row, tuple as right operand | 716.4 | 149.9 | 4.78× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 28,973.5 | 6,054.5 | 4.79× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,604.5 | 542.5 | 4.80× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 719.2 | 149.8 | 4.80× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,567.5 | 534.5 | 4.80× faster |
| Output reuse: mean | 512 × 3, float64 | 11,751.1 | 2,445.5 | 4.81× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 2,770.5 | 576.5 | 4.81× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,674.5 | 556.0 | 4.81× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 3,737.9 | 776.9 | 4.81× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,173.0 | 1,278.5 | 4.83× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 3,147.1 | 651.7 | 4.83× faster |
| 2D vector subtraction | existing row, tuple as left operand | 721.0 | 149.2 | 4.83× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,860.0 | 591.0 | 4.84× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,633.0 | 543.5 | 4.84× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,695.5 | 555.5 | 4.85× faster |
| matmul | 3 elements | 805.3 | 165.9 | 4.85× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 723.7 | 148.9 | 4.86× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,500.0 | 514.0 | 4.86× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 5,802.5 | 1,190.0 | 4.88× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,770.0 | 568.0 | 4.88× faster |
| 3D vector subtraction | existing row, tuple as right operand | 711.9 | 145.8 | 4.88× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 716.3 | 146.6 | 4.89× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 692.4 | 141.4 | 4.90× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,489.5 | 508.0 | 4.90× faster |
| Output reuse: fabs | 512 × 3, float64 | 2,434.4 | 495.2 | 4.92× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,805.5 | 570.5 | 4.92× faster |
| 3D vector addition | existing row, tuple as left operand | 743.1 | 151.0 | 4.92× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,530.0 | 514.0 | 4.92× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,720.0 | 552.5 | 4.92× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,252.0 | 1,065.5 | 4.93× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,756.0 | 559.0 | 4.93× faster |
| interp.unordered | 1,024 elements | 61,376.4 | 12,444.5 | 4.93× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 6,361.5 | 1,289.5 | 4.93× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,743.5 | 556.0 | 4.93× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,736.5 | 554.0 | 4.94× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,959.5 | 598.0 | 4.95× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,727.0 | 550.5 | 4.95× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,578.0 | 520.0 | 4.96× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,542.0 | 311.0 | 4.96× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,695.5 | 543.5 | 4.96× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 5,976.0 | 1,203.5 | 4.97× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 3,825.9 | 770.1 | 4.97× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 5,371.5 | 1,080.5 | 4.97× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,413.5 | 1,086.0 | 4.98× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,981.0 | 597.5 | 4.99× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,675.0 | 536.0 | 4.99× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 1,000.0 | 200.0 | 5.00× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 5,240.5 | 1,047.5 | 5.00× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,886.0 | 576.5 | 5.01× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,751.5 | 549.5 | 5.01× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,660.5 | 530.5 | 5.02× faster |
| Array method: sum | 3 elements | 526.3 | 104.9 | 5.02× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 5,946.5 | 1,184.5 | 5.02× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,737.5 | 544.5 | 5.03× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 26,605.0 | 5,288.4 | 5.03× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 5,974.5 | 1,187.0 | 5.03× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 5,697.5 | 1,131.5 | 5.04× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 724.6 | 143.9 | 5.04× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,724.5 | 541.0 | 5.04× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 3,219.0 | 638.0 | 5.05× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,623.5 | 519.5 | 5.05× faster |
| 3D vector subtraction | existing row, tuple as left operand | 761.3 | 150.7 | 5.05× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,705.5 | 535.5 | 5.05× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,728.0 | 539.5 | 5.06× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,665.5 | 525.0 | 5.08× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,894.5 | 569.0 | 5.09× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,678.5 | 525.5 | 5.10× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,638.5 | 517.5 | 5.10× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 5,793.5 | 1,136.0 | 5.10× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,723.5 | 534.0 | 5.10× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 5,966.0 | 1,169.0 | 5.10× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 3,841.0 | 750.2 | 5.12× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 5,849.0 | 1,142.0 | 5.12× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,676.5 | 522.5 | 5.12× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,621.0 | 511.0 | 5.13× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,627.0 | 512.0 | 5.13× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,479.5 | 482.5 | 5.14× faster |
| searchsorted | 3 elements | 877.3 | 170.7 | 5.14× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 25,097.0 | 4,881.5 | 5.14× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,640.5 | 513.0 | 5.15× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,589.5 | 502.5 | 5.15× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,752.0 | 534.0 | 5.15× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,751.5 | 533.5 | 5.16× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 5,991.5 | 1,160.5 | 5.16× faster |
| zeros like: dtype=bool | 8 elements | 1,082.2 | 209.6 | 5.16× faster |
| zeros like: dtype=int | 8 elements | 1,075.4 | 208.2 | 5.17× faster |
| zeros like: dtype=float | 8 elements | 1,072.6 | 207.4 | 5.17× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,749.0 | 531.5 | 5.17× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,647.5 | 511.5 | 5.18× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,617.5 | 505.0 | 5.18× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 3,066.2 | 590.5 | 5.19× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 2,821.1 | 543.1 | 5.19× faster |
| Arguments: diff order axis | 8 × 3, float64 | 4,272.9 | 821.6 | 5.20× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 1,389.4 | 266.9 | 5.21× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,679.0 | 514.0 | 5.21× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,614.0 | 501.0 | 5.22× faster |
| Array method: mean | 1,024 elements | 2,324.5 | 444.7 | 5.23× faster |
| deg2rad | 1,024 elements | 1,731.6 | 330.9 | 5.23× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,799.0 | 534.5 | 5.24× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 24,175.5 | 4,609.5 | 5.24× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 5,850.0 | 1,112.5 | 5.26× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,701.0 | 513.0 | 5.27× faster |
| in-place bitwise xor | 3 elements | 921.5 | 175.0 | 5.27× faster |
| arctan2 | 1,024 elements | 16,683.1 | 3,167.5 | 5.27× faster |
| zeros like: dtype=bool | 512 elements | 1,167.6 | 221.2 | 5.28× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 2,851.5 | 540.0 | 5.28× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 2,539.0 | 480.5 | 5.28× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,656.5 | 502.5 | 5.29× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,600.0 | 491.5 | 5.29× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,751.5 | 520.0 | 5.29× faster |
| radians | 1,024 elements | 1,735.7 | 327.5 | 5.30× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 2,867.0 | 540.7 | 5.30× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,281.5 | 992.0 | 5.32× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,486.0 | 279.0 | 5.33× faster |
| meshgrid | two 3-element vectors | 10,134.7 | 1,902.1 | 5.33× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 41,392.0 | 7,763.0 | 5.33× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,740.5 | 513.5 | 5.34× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,599.0 | 486.0 | 5.35× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,229.5 | 977.5 | 5.35× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 3,876.4 | 722.0 | 5.37× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,725.0 | 507.5 | 5.37× faster |
| Array protocol: repr | 1,024 int64 elements | 29,641.2 | 5,503.7 | 5.39× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,714.0 | 503.5 | 5.39× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,746.0 | 509.0 | 5.39× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 2,633.5 | 487.0 | 5.41× faster |
| sinh | 1,024 elements | 13,914.3 | 2,563.9 | 5.43× faster |
| integer operator.matmul | 3 elements, int64 | 773.5 | 142.5 | 5.43× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,938.5 | 541.0 | 5.43× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,498.0 | 275.0 | 5.45× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,813.5 | 515.0 | 5.46× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,841.0 | 519.5 | 5.47× faster |
| zeros like: dtype=float | 512 elements | 1,320.7 | 239.5 | 5.51× faster |
| Arguments: interp period | 8 elements | 9,240.1 | 1,673.2 | 5.52× faster |
| sum function: out | 8 × 4 × 3, float64 | 3,026.8 | 548.0 | 5.52× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,930.5 | 529.5 | 5.53× faster |
| around | 3 elements | 959.8 | 173.2 | 5.54× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 8,784.9 | 1,583.5 | 5.55× faster |
| in-place bitwise or | 3 elements | 933.0 | 168.0 | 5.55× faster |
| zeros like: dtype=int | 512 elements | 1,339.6 | 240.9 | 5.56× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,840.5 | 510.0 | 5.57× faster |
| array | 1,024 elements | 30,292.8 | 5,423.8 | 5.59× faster |
| argsort | 3 elements, non-monotonic | 1,140.2 | 203.9 | 5.59× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,671.0 | 477.0 | 5.60× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 40,763.0 | 7,263.0 | 5.61× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 2,804.0 | 499.0 | 5.62× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 1,083.5 | 191.5 | 5.66× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,676.5 | 471.0 | 5.68× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,672.0 | 470.0 | 5.69× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,717.5 | 478.0 | 5.69× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,217.0 | 917.5 | 5.69× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,404.0 | 947.5 | 5.70× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 1,140.5 | 199.0 | 5.73× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 67,865.5 | 11,836.5 | 5.73× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 1,037.5 | 179.0 | 5.80× faster |
| where | 3 elements | 970.6 | 167.3 | 5.80× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 1,044.5 | 180.0 | 5.80× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 5,949.3 | 1,024.4 | 5.81× faster |
| Array method: all | 3 elements | 1,026.7 | 176.7 | 5.81× faster |
| Arguments: index memoryview | 512 × 3, float64 | 7,989.5 | 1,374.6 | 5.81× faster |
| Output reuse: sinh | 512 × 3, float64 | 21,062.0 | 3,618.8 | 5.82× faster |
| argmin | 3 elements | 915.7 | 156.8 | 5.84× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,422.5 | 243.5 | 5.84× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,922.0 | 499.5 | 5.85× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 4,513.1 | 771.1 | 5.85× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 5,506.8 | 940.6 | 5.85× faster |
| Arguments: clip aliases | 8 × 3, float64 | 2,176.2 | 369.6 | 5.89× faster |
| operator.matmul | 3 elements | 773.1 | 130.4 | 5.93× faster |
| inner | 3 elements | 728.1 | 122.7 | 5.93× faster |
| zeros like | 1,024 elements | 1,252.9 | 211.1 | 5.94× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 1,164.5 | 196.0 | 5.94× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,367.0 | 229.5 | 5.96× faster |
| interp.periodic | 3 elements | 9,024.6 | 1,514.1 | 5.96× faster |
| argmax | 3 elements | 918.8 | 154.1 | 5.96× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,626.5 | 438.5 | 5.99× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 1,391.0 | 232.0 | 6.00× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,498.5 | 248.5 | 6.03× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,391.0 | 230.5 | 6.03× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,405.0 | 232.0 | 6.06× faster |
| isclose | 1,024 elements | 17,147.5 | 2,822.3 | 6.08× faster |
| Arguments: sort descending | 8 × 3, float64 | 2,658.9 | 436.9 | 6.09× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,423.5 | 233.0 | 6.11× faster |
| linspace: array endpoints, axis=1 | 512 samples | 24,143.6 | 3,936.4 | 6.13× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 61,631.4 | 10,020.6 | 6.15× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,370.5 | 221.5 | 6.19× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,417.0 | 229.0 | 6.19× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 1,419.0 | 227.0 | 6.25× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,684.0 | 429.0 | 6.26× faster |
| Output reuse: ptp | 512 × 3, float64 | 36,953.7 | 5,895.4 | 6.27× faster |
| Array method: mean | 3 elements | 1,954.0 | 311.5 | 6.27× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 18,292.2 | 2,901.7 | 6.30× faster |
| Output reuse: nansum | 512 × 3, float64 | 13,234.1 | 2,097.4 | 6.31× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,517.5 | 240.5 | 6.31× faster |
| hstack | 3 elements | 1,196.9 | 188.5 | 6.35× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 63,340.9 | 9,959.5 | 6.36× faster |
| in-place right shift | 3 elements | 912.5 | 143.0 | 6.38× faster |
| sum | 1,024 elements | 1,547.2 | 242.3 | 6.39× faster |
| tile | 1,024 elements | 2,769.1 | 433.2 | 6.39× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 74,936.4 | 11,718.3 | 6.39× faster |
| in-place left shift | 3 elements | 915.5 | 143.0 | 6.40× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 3,238.7 | 505.6 | 6.41× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 9,254.3 | 1,438.6 | 6.43× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 3,912.5 | 599.5 | 6.53× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 4,016.5 | 611.5 | 6.57× faster |
| random.uniform | 3 elements | 1,660.1 | 252.6 | 6.57× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 4,419.8 | 672.2 | 6.58× faster |
| allclose | 1,024 elements | 19,121.8 | 2,905.5 | 6.58× faster |
| Output reuse: amin | 512 × 3, float64 | 19,188.3 | 2,892.6 | 6.63× faster |
| ptp | 3 elements | 2,050.4 | 308.8 | 6.64× faster |
| in-place bitwise and | 3 elements | 925.5 | 139.0 | 6.66× faster |
| std | 1,024 elements | 11,052.2 | 1,648.4 | 6.70× faster |
| ones like | 3 elements | 1,086.5 | 161.8 | 6.72× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,797.3 | 265.0 | 6.78× faster |
| Output reuse: logical and | 8 × 3, float64 | 1,725.6 | 252.5 | 6.83× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 11,862.5 | 1,734.5 | 6.84× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 6,743.4 | 985.5 | 6.84× faster |
| linspace | 1,024 elements | 6,054.6 | 871.2 | 6.95× faster |
| cumsum | 3 elements | 1,277.0 | 183.3 | 6.97× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 4,081.0 | 583.5 | 6.99× faster |
| Output reuse: isneginf | 8 × 3, float64 | 1,268.1 | 180.3 | 7.03× faster |
| round | 3 elements | 911.6 | 129.6 | 7.03× faster |
| Output reuse: all | 512 × 3, float64 | 8,792.3 | 1,242.3 | 7.08× faster |
| indices | 2 × 2 | 2,212.7 | 311.6 | 7.10× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,965.3 | 275.3 | 7.14× faster |
| Output reuse: logical xor | 8 × 3, float64 | 1,727.2 | 241.1 | 7.16× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 15,811.5 | 2,206.0 | 7.17× faster |
| isneginf | 3 elements | 1,216.7 | 169.4 | 7.18× faster |
| unique: return index, return counts, return inverse | 512 elements | 33,203.6 | 4,622.0 | 7.18× faster |
| linspace: dtype=int64 | 8 samples | 5,675.1 | 789.6 | 7.19× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,484.6 | 206.1 | 7.20× faster |
| Arguments: unique options | 512 elements | 33,231.1 | 4,598.2 | 7.23× faster |
| ravel multi index | 1,024 elements | 6,141.9 | 847.4 | 7.25× faster |
| ones | 3 elements | 773.6 | 106.0 | 7.30× faster |
| mean method: out | 8 × 4 × 3, float64 | 4,630.5 | 627.9 | 7.37× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 3,274.0 | 440.0 | 7.44× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 15,477.0 | 2,071.0 | 7.47× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 4,851.9 | 648.6 | 7.48× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,545.5 | 338.0 | 7.53× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 1,667.7 | 218.8 | 7.62× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,744.0 | 359.0 | 7.64× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,764.0 | 360.0 | 7.68× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 2,603.5 | 338.5 | 7.69× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,680.0 | 348.0 | 7.70× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,572.5 | 334.0 | 7.70× faster |
| dot | 3 elements | 523.0 | 67.7 | 7.73× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 4,677.6 | 601.3 | 7.78× faster |
| diagflat | 32 elements | 4,200.2 | 537.6 | 7.81× faster |
| clip | 3 elements | 1,754.5 | 224.2 | 7.83× faster |
| Output reuse: nanmax | 512 × 3, float64 | 20,052.0 | 2,553.4 | 7.85× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,726.5 | 346.0 | 7.88× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,590.0 | 327.0 | 7.92× faster |
| Output reuse: sum | 8 × 3, float64 | 2,195.6 | 276.7 | 7.93× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,730.5 | 342.0 | 7.98× faster |
| Output reuse: logical or | 8 × 3, float64 | 1,703.9 | 213.3 | 7.99× faster |
| any | 3 elements | 1,719.0 | 215.1 | 7.99× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 5,006.2 | 626.1 | 8.00× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,534.5 | 309.5 | 8.19× faster |
| nansum | 1,024 elements, finite/NaN | 7,216.5 | 880.3 | 8.20× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,694.0 | 328.0 | 8.21× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,668.0 | 324.0 | 8.23× faster |
| zeros like | 3 elements | 964.9 | 116.6 | 8.28× faster |
| mean | 1,024 elements | 2,586.4 | 312.1 | 8.29× faster |
| Output reuse: amax | 512 × 3, float64 | 19,148.3 | 2,306.2 | 8.30× faster |
| unique: return index | 8 elements | 4,907.7 | 588.5 | 8.34× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,472.4 | 175.2 | 8.40× faster |
| sort | 1,024 elements, non-monotonic, repeated | 20,050.8 | 2,380.7 | 8.42× faster |
| prod | 3 elements | 1,342.1 | 158.7 | 8.46× faster |
| Output reuse: prod | 8 × 3, float64 | 2,058.7 | 243.2 | 8.47× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,556.0 | 301.5 | 8.48× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,712.5 | 314.0 | 8.64× faster |
| Output reuse: all | 8 × 3, float64 | 2,118.9 | 244.7 | 8.66× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 27,790.0 | 3,206.5 | 8.67× faster |
| 2D vector squared length | pre-existing rows | 567.1 | 65.4 | 8.67× faster |
| Output reuse: amin | 8 × 3, float64 | 2,362.4 | 271.7 | 8.69× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,663.0 | 305.5 | 8.72× faster |
| Output reuse: amax | 8 × 3, float64 | 2,315.8 | 265.4 | 8.73× faster |
| squared length | 3 elements | 567.7 | 64.9 | 8.75× faster |
| mean function: out | 8 × 4 × 3, float64 | 5,179.1 | 590.6 | 8.77× faster |
| 3D vector squared length | pre-existing rows | 568.4 | 64.7 | 8.79× faster |
| diagflat | 3 elements | 3,884.1 | 436.3 | 8.90× faster |
| linspace: dtype=float64 | 8 samples | 4,734.4 | 530.7 | 8.92× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,610.7 | 180.5 | 8.92× faster |
| 3D vector dot product | pre-existing rows | 606.9 | 68.0 | 8.92× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 5,391.3 | 596.1 | 9.04× faster |
| linspace: dtype=bool | 8 samples | 5,123.5 | 565.2 | 9.06× faster |
| unique with inverse indices | 512 elements, int64, reversed | 30,339.0 | 3,333.0 | 9.10× faster |
| isposinf | 3 elements | 1,546.0 | 169.2 | 9.14× faster |
| Output reuse: any | 8 × 3, float64 | 2,180.4 | 236.8 | 9.21× faster |
| linalg.norm | 3 elements | 1,069.2 | 116.1 | 9.21× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 5,203.1 | 564.0 | 9.23× faster |
| 2D vector dot product | pre-existing rows | 632.3 | 67.7 | 9.34× faster |
| cumprod | 3 elements | 1,265.5 | 134.7 | 9.39× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 21,361.7 | 2,229.2 | 9.58× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 22,213.9 | 2,312.7 | 9.61× faster |
| any | 1,024 elements | 2,064.2 | 214.2 | 9.64× faster |
| linalg.det | 3 × 3 | 2,621.7 | 268.2 | 9.78× faster |
| linspace: endpoint=False | 8 samples | 3,942.4 | 401.9 | 9.81× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,774.8 | 180.9 | 9.81× faster |
| determinant | 3 × 3 | 2,631.3 | 268.1 | 9.81× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,947.3 | 198.4 | 9.82× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 22,020.1 | 2,236.0 | 9.85× faster |
| linspace: retstep=True | 8 samples | 4,404.6 | 445.5 | 9.89× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 15,491.0 | 1,539.5 | 10.06× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 15,497.0 | 1,539.5 | 10.07× faster |
| Output reuse: nanmin | 512 × 3, float64 | 20,102.5 | 1,959.6 | 10.26× faster |
| Output reuse: prod | 512 × 3, float64 | 9,293.8 | 898.7 | 10.34× faster |
| Arguments: index memoryview | 8 × 3, float64 | 1,776.4 | 169.5 | 10.48× faster |
| vector norm: ord=3, axis=0 | 8 elements | 3,704.2 | 348.8 | 10.62× faster |
| sum | 3 elements | 1,255.1 | 117.4 | 10.69× faster |
| amin | 3 elements | 1,246.2 | 113.9 | 10.94× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 3,782.1 | 345.1 | 10.96× faster |
| amax | 3 elements | 1,224.9 | 111.3 | 11.01× faster |
| Output reuse: nanmax | 8 × 3, float64 | 3,017.3 | 272.8 | 11.06× faster |
| Output reuse: nanmin | 8 × 3, float64 | 3,010.7 | 272.2 | 11.06× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 2,213.6 | 193.8 | 11.42× faster |
| argwhere | 3 elements | 1,927.3 | 167.4 | 11.51× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 3,016.4 | 258.8 | 11.66× faster |
| mean | 3 elements | 2,190.1 | 184.6 | 11.86× faster |
| nansum | 3 elements, finite/NaN | 3,505.3 | 294.0 | 11.92× faster |
| tile | 3 elements | 2,265.6 | 189.8 | 11.94× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 15,172.5 | 1,252.0 | 12.12× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 15,489.5 | 1,255.0 | 12.34× faster |
| roll | 1,024 elements | 6,200.4 | 500.9 | 12.38× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 16,985.1 | 1,348.2 | 12.60× faster |
| unique with inverse indices | 512 elements, float64, reversed | 29,862.5 | 2,343.5 | 12.74× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 13,492.0 | 1,050.0 | 12.85× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 13,304.5 | 1,034.0 | 12.87× faster |
| squared distance | 3 elements | 985.6 | 75.1 | 13.12× faster |
| Output reuse: logical or | 512 × 3, float64 | 2,991.8 | 224.9 | 13.30× faster |
| 2D vector distance | pre-existing rows | 1,576.4 | 118.5 | 13.30× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 27,582.5 | 2,054.0 | 13.43× faster |
| distance | 3 elements | 1,621.5 | 120.4 | 13.47× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 13,224.5 | 981.5 | 13.47× faster |
| 3D vector squared distance | pre-existing rows | 1,015.4 | 75.1 | 13.52× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 13,481.5 | 997.0 | 13.52× faster |
| 3D vector length (norm) | pre-existing rows | 1,074.2 | 78.7 | 13.65× faster |
| 2D vector squared distance | pre-existing rows | 1,006.9 | 73.7 | 13.66× faster |
| unique: axis=0, return counts | 512 × 2 | 196,271.5 | 14,194.5 | 13.83× faster |
| Output reuse: any | 512 × 3, float64 | 7,977.1 | 569.9 | 14.00× faster |
| 2D vector length (norm) | pre-existing rows | 1,088.8 | 77.5 | 14.05× faster |
| 3D vector distance | pre-existing rows | 1,689.1 | 120.2 | 14.05× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 14,502.5 | 1,017.5 | 14.25× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 14,496.5 | 1,014.5 | 14.29× faster |
| linspace | 3 elements | 4,186.2 | 291.6 | 14.36× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 14,283.5 | 992.0 | 14.40× faster |
| unravel index | 1,024 elements | 15,371.2 | 1,067.2 | 14.40× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 273,463.4 | 18,750.7 | 14.58× faster |
| random.randint | 3 elements | 4,212.5 | 288.1 | 14.62× faster |
| unique: axis=0, return index | 512 × 2 | 206,544.6 | 14,016.5 | 14.74× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 60,670.4 | 4,082.1 | 14.86× faster |
| all | 3 elements | 1,874.8 | 126.0 | 14.88× faster |
| roll | 3 elements | 5,550.3 | 370.8 | 14.97× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 60,772.8 | 4,052.5 | 15.00× faster |
| normalize | 3 elements | 1,815.0 | 120.6 | 15.05× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 14,667.5 | 971.0 | 15.11× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,218.5 | 342.0 | 15.26× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 61,906.4 | 4,050.9 | 15.28× faster |
| vector norm: ord=0, axis=0 | 8 elements | 2,544.5 | 166.1 | 15.32× faster |
| 3D vector normalization | pre-existing rows | 1,845.8 | 120.3 | 15.34× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 63,423.1 | 4,118.9 | 15.40× faster |
| 2D vector normalization | pre-existing rows | 1,851.0 | 119.3 | 15.52× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 63,824.4 | 4,084.7 | 15.63× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 231,158.4 | 14,714.4 | 15.71× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 64,043.3 | 4,066.4 | 15.75× faster |
| Output reuse: mean | 8 × 3, float64 | 4,343.0 | 272.6 | 15.93× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 64,571.7 | 4,032.6 | 16.01× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,139.0 | 313.5 | 16.39× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 3,089.5 | 188.1 | 16.42× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 13,137.0 | 788.5 | 16.66× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 12,751.0 | 764.5 | 16.68× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 12,767.0 | 755.5 | 16.90× faster |
| nanmax | 3 elements, finite/NaN | 2,338.4 | 138.3 | 16.91× faster |
| mean method: out | 512 × 4 × 3, float64 | 61,769.3 | 3,617.1 | 17.08× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 61,885.6 | 3,576.7 | 17.30× faster |
| nanmin | 3 elements, finite/NaN | 2,423.2 | 139.1 | 17.42× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 12,682.0 | 722.5 | 17.55× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 62,897.3 | 3,568.7 | 17.62× faster |
| mean function: out | 512 × 4 × 3, float64 | 62,760.3 | 3,555.6 | 17.65× faster |
| Output reuse: var | 8 × 3, float64 | 10,492.6 | 591.3 | 17.74× faster |
| 2D vector cross product | pre-existing rows | 1,318.2 | 72.9 | 18.08× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 13,781.0 | 751.0 | 18.35× faster |
| Output reuse: nansum | 8 × 3, float64 | 4,988.6 | 269.9 | 18.48× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 74,024.5 | 4,001.6 | 18.50× faster |
| unique: return counts | 8 elements | 9,733.1 | 522.1 | 18.64× faster |
| Arguments: unique equal nan | 8 elements | 9,109.1 | 488.2 | 18.66× faster |
| linspace: array endpoints, axis=1 | 8 samples | 15,911.1 | 850.1 | 18.72× faster |
| Output reuse: std | 8 × 3, float64 | 11,120.9 | 587.4 | 18.93× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 13,979.5 | 734.0 | 19.05× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 14,055.0 | 730.5 | 19.24× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 14,068.0 | 721.0 | 19.51× faster |
| sum function: out | 512 × 4 × 3, float64 | 59,232.2 | 2,886.6 | 20.52× faster |
| Arguments: var ddof | 8 × 3, float64 | 10,914.3 | 516.7 | 21.12× faster |
| Array protocol: contains | 3 int64 elements | 1,481.2 | 66.9 | 22.14× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 12,004.5 | 536.0 | 22.40× faster |
| Arguments: var correction | 8 × 3, float64 | 10,647.3 | 470.4 | 22.63× faster |
| Arguments: std ddof | 8 × 3, float64 | 11,441.8 | 500.3 | 22.87× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 11,740.5 | 501.5 | 23.41× faster |
| Arguments: var dtype | 8 × 3, float64 | 10,554.5 | 449.1 | 23.50× faster |
| unique: return index, return counts, return inverse | 8 elements | 19,936.8 | 823.9 | 24.20× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 12,425.5 | 511.5 | 24.29× faster |
| Arguments: unique options | 8 elements | 19,349.3 | 789.2 | 24.52× faster |
| unique with inverse indices | 8 elements, int64, reversed | 13,575.5 | 545.5 | 24.89× faster |
| Arguments: std correction | 8 × 3, float64 | 11,230.3 | 449.6 | 24.98× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 13,238.5 | 529.0 | 25.03× faster |
| Arguments: std dtype | 8 × 3, float64 | 11,232.2 | 443.0 | 25.35× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 12,588.0 | 484.5 | 25.98× faster |
| unique with inverse indices | 8 elements, float64, reversed | 14,943.0 | 556.5 | 26.85× faster |
| isclose | 3 elements | 13,642.8 | 505.6 | 26.98× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 14,896.5 | 550.0 | 27.08× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 58,469.6 | 2,108.3 | 27.73× faster |
| sum method: out | 512 × 4 × 3, float64 | 58,181.2 | 2,093.6 | 27.79× faster |
| unique | 3 elements | 7,591.0 | 261.0 | 29.08× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 60,024.5 | 2,001.5 | 29.99× faster |
| std | 3 elements | 9,403.3 | 282.0 | 33.35× faster |
| allclose | 3 elements | 15,411.7 | 351.5 | 43.85× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 43,723.9 | 900.0 | 48.58× faster |
| unique: axis=0, return index | 8 × 2 | 34,285.1 | 669.7 | 51.19× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 52,943.1 | 898.7 | 58.91× faster |
| unique: axis=0, return counts | 8 × 2 | 40,880.7 | 687.2 | 59.49× faster |
| cross | 3 elements | 15,803.7 | 125.3 | 126.13× faster |
| Array protocol: repr | 3 int64 elements | 19,609.6 | 101.8 | 192.63× faster |
| 3D vector cross product | pre-existing rows | 34,749.2 | 127.0 | 273.62× faster |
| coplanar | 4 points | 20,071.6 | 69.9 | 287.15× faster |
| coplanar | 1,024 points | 1,181,665.5 | 2,327.6 | 507.68× faster |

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
