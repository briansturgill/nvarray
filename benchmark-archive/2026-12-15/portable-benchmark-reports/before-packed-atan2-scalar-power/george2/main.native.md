# nvarray full benchmark (x86_64, linux)

**2026-12-15 13:18 MST** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1922/1997**
Median nvarray vs NumPy: **2.60× faster** · Average nvarray vs NumPy: **4.52× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| Output reuse: rint **NumPy wins** | 512 × 3, float64 | 745.4 | 2,885.3 | 3.87× slower |
| Output reuse: floor **NumPy wins** | 512 × 3, float64 | 778.8 | 2,253.1 | 2.89× slower |
| Output reuse: ceil **NumPy wins** | 512 × 3, float64 | 778.9 | 2,221.8 | 2.85× slower |
| rint **NumPy wins** | 1,024 elements | 640.5 | 1,709.3 | 2.67× slower |
| Output reuse: trunc **NumPy wins** | 512 × 3, float64 | 780.4 | 2,042.2 | 2.62× slower |
| floor **NumPy wins** | 1,024 elements | 645.0 | 1,660.0 | 2.57× slower |
| ceil **NumPy wins** | 1,024 elements | 642.7 | 1,470.0 | 2.29× slower |
| trunc **NumPy wins** | 1,024 elements | 648.3 | 1,443.0 | 2.23× slower |
| Output reuse: round **NumPy wins** | 512 × 3, float64 | 1,384.8 | 2,931.9 | 2.12× slower |
| random.rand **NumPy wins** | 1,024 elements | 6,229.4 | 12,617.6 | 2.03× slower |
| random.uniform **NumPy wins** | 1,024 elements | 7,837.0 | 12,620.2 | 1.61× slower |
| Output reuse: not equal **NumPy wins** | 512 × 3, float64 | 920.2 | 1,355.4 | 1.47× slower |
| right shift **NumPy wins** | 1,024 elements | 849.3 | 1,236.9 | 1.46× slower |
| operator.right shift **NumPy wins** | 1,024 elements | 844.7 | 1,230.1 | 1.46× slower |
| count nonzero **NumPy wins** | 1,024 elements | 781.9 | 1,108.5 | 1.42× slower |
| Arguments: round decimals **NumPy wins** | 512 × 3, float64 | 4,045.9 | 5,718.0 | 1.41× slower |
| 2D reflected right shift **NumPy wins** | 48 × 64 int64, contiguous, scalar 17 | 2,094.5 | 2,819.5 | 1.35× slower |
| Output reuse: equal **NumPy wins** | 512 × 3, float64 | 914.0 | 1,178.7 | 1.29× slower |
| true divide **NumPy wins** | 1,024 elements | 971.4 | 1,249.8 | 1.29× slower |
| Output reuse: divmod **NumPy wins** | 512 × 3, float64 | 14,999.2 | 19,142.8 | 1.28× slower |
| 2D reflected left shift **NumPy wins** | 48 × 64 int64, contiguous, scalar 17 | 1,803.5 | 2,294.5 | 1.27× slower |
| divide **NumPy wins** | 1,024 elements | 988.6 | 1,246.8 | 1.26× slower |
| round **NumPy wins** | 1,024 elements | 1,304.3 | 1,638.6 | 1.26× slower |
| isfinite **NumPy wins** | 1,024 elements | 595.6 | 730.6 | 1.23× slower |
| Output reuse: remainder **NumPy wins** | 512 × 3, float64 | 12,199.8 | 14,952.9 | 1.23× slower |
| around **NumPy wins** | 1,024 elements | 1,390.7 | 1,695.5 | 1.22× slower |
| round.decimals **NumPy wins** | 1,024 elements | 3,603.6 | 4,381.2 | 1.22× slower |
| around.decimals **NumPy wins** | 1,024 elements | 3,622.3 | 4,399.4 | 1.21× slower |
| 2D reflected matrix multiplication **NumPy wins** | 48 × 64 int64, reversed, 3 × 48 left operand | 6,235.5 | 7,557.0 | 1.21× slower |
| 2D reflected matrix multiplication **NumPy wins** | 48 × 64 int64, contiguous, 3 × 48 left operand | 6,215.0 | 7,499.0 | 1.21× slower |
| Output reuse: logical not **NumPy wins** | 512 × 3, float64 | 1,496.3 | 1,787.1 | 1.19× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 18,465.5 | 21,074.5 | 1.14× slower |
| Output reuse: maximum **NumPy wins** | 512 × 3, float64 | 1,476.0 | 1,646.3 | 1.12× slower |
| 2D power with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 26,196.5 | 29,083.5 | 1.11× slower |
| integer equal **NumPy wins** | 1,024 elements, int64 | 602.1 | 667.5 | 1.11× slower |
| Output reuse: floor divide **NumPy wins** | 512 × 3, float64 | 13,436.9 | 14,878.4 | 1.11× slower |
| 2D remainder with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 16,987.5 | 18,805.0 | 1.11× slower |
| 2D mod with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 17,087.0 | 18,787.0 | 1.10× slower |
| 2D power with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 26,250.0 | 28,797.0 | 1.10× slower |
| 2D power with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 26,931.0 | 29,477.0 | 1.09× slower |
| Output reuse: log **NumPy wins** | 8 × 3, float64 | 504.6 | 550.0 | 1.09× slower |
| unique **NumPy wins** | 1,024 elements | 10,291.6 | 11,207.4 | 1.09× slower |
| sum method: dtype=bool **NumPy wins** | 512 × 4 × 3, float64 | 63,064.6 | 68,578.7 | 1.09× slower |
| Output reuse: isinf **NumPy wins** | 512 × 3, float64 | 660.3 | 716.4 | 1.08× slower |
| Output reuse: exp **NumPy wins** | 8 × 3, float64 | 501.4 | 543.8 | 1.08× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 19,175.0 | 20,753.0 | 1.08× slower |
| 2D remainder with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 16,956.5 | 18,327.5 | 1.08× slower |
| 2D mod with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 17,016.0 | 18,376.5 | 1.08× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, int64/float64, reversed inputs, strided output | 19,738.0 | 21,256.5 | 1.08× slower |
| left shift **NumPy wins** | 1,024 elements | 741.7 | 798.7 | 1.08× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 19,716.0 | 21,083.0 | 1.07× slower |
| Output reuse: arctan **NumPy wins** | 8 × 3, float64 | 512.7 | 542.3 | 1.06× slower |
| Output reuse: less **NumPy wins** | 512 × 3, float64 | 925.7 | 978.9 | 1.06× slower |
| 2D mod with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 17,865.5 | 18,870.0 | 1.06× slower |
| 2D remainder with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 17,912.0 | 18,874.5 | 1.05× slower |
| 2D power with broadcast output **NumPy wins** | 512 × 3, int64/float64, reversed inputs, strided output | 27,509.5 | 28,987.5 | 1.05× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 83.0 | 87.3 | 1.05× slower |
| Output reuse: greater **NumPy wins** | 512 × 3, float64 | 935.7 | 979.3 | 1.05× slower |
| sum function: dtype=bool **NumPy wins** | 512 × 4 × 3, float64 | 64,160.2 | 67,147.3 | 1.05× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 83.1 | 86.7 | 1.04× slower |
| Output reuse: logical xor **NumPy wins** | 512 × 3, float64 | 2,203.5 | 2,298.4 | 1.04× slower |
| asarray **NumPy wins** | 1,024 elements | 83.0 | 86.2 | 1.04× slower |
| asarray **NumPy wins** | 3 elements | 82.4 | 85.4 | 1.04× slower |
| divmod **NumPy wins** | 1,024 elements | 10,396.4 | 10,724.6 | 1.03× slower |
| mod **NumPy wins** | 1,024 elements | 8,125.4 | 8,381.5 | 1.03× slower |
| Output reuse: isnan **NumPy wins** | 512 × 3, float64 | 627.3 | 646.7 | 1.03× slower |
| remainder **NumPy wins** | 1,024 elements | 8,113.4 | 8,356.4 | 1.03× slower |
| integer not equal **NumPy wins** | 1,024 elements, int64 | 654.5 | 670.7 | 1.02× slower |
| vecdot **NumPy wins** | 1,024 elements | 828.1 | 847.6 | 1.02× slower |
| logical not **NumPy wins** | 1,024 elements | 1,110.4 | 1,132.8 | 1.02× slower |
| integer operator.equal **NumPy wins** | 1,024 elements, int64 | 651.9 | 662.3 | 1.02× slower |
| 2D remainder with broadcast output **NumPy wins** | 512 × 3, int64/float64, reversed inputs, strided output | 18,300.0 | 18,422.0 | 1.01× slower |
| 2D mod with broadcast output **NumPy wins** | 512 × 3, int64/float64, reversed inputs, strided output | 18,331.0 | 18,412.5 | 1.00× slower |
| operator.left shift **NumPy wins** | 1,024 elements | 789.1 | 792.1 | 1.00× slower |
| Output reuse: power **NumPy wins** | 512 × 3, float64 | 24,281.7 | 24,351.1 | 1.00× slower |
| Output reuse: arcsin | 8 × 3, float64 | 524.7 | 524.4 | 1.00× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 68,748.1 | 68,686.9 | 1.00× faster |
| Array protocol: len | 3 int64 elements | 46.9 | 46.8 | 1.00× faster |
| Output reuse: minimum | 512 × 3, float64 | 1,480.5 | 1,474.1 | 1.00× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 68,948.5 | 68,473.1 | 1.01× faster |
| Array protocol: len | 1,024 int64 elements | 47.4 | 46.9 | 1.01× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 2,586.0 | 2,557.4 | 1.01× faster |
| Output reuse: log2 | 8 × 3, float64 | 538.2 | 529.6 | 1.02× faster |
| integer greater equal | 1,024 elements, int64 | 682.9 | 669.8 | 1.02× faster |
| pow | 1,024 elements | 16,712.9 | 16,367.7 | 1.02× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 22,660.9 | 22,140.1 | 1.02× faster |
| power | 1,024 elements | 16,774.8 | 16,364.4 | 1.03× faster |
| integer less equal | 1,024 elements, int64 | 699.0 | 679.9 | 1.03× faster |
| integer less | 1,024 elements, int64 | 692.7 | 669.0 | 1.04× faster |
| integer remainder | 1,024 elements, int64 | 8,428.1 | 8,113.0 | 1.04× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 17,671.0 | 16,976.5 | 1.04× faster |
| Output reuse: expm1 | 8 × 3, float64 | 549.4 | 527.7 | 1.04× faster |
| integer greater | 1,024 elements, int64 | 696.9 | 667.5 | 1.04× faster |
| Output reuse: log1p | 8 × 3, float64 | 565.6 | 540.9 | 1.05× faster |
| integer mod | 1,024 elements, int64 | 8,514.1 | 8,121.2 | 1.05× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 63,965.8 | 60,778.3 | 1.05× faster |
| Output reuse: sign | 512 × 3, float64 | 1,618.5 | 1,533.8 | 1.06× faster |
| integer operator.remainder | 1,024 elements, int64 | 8,558.0 | 8,109.8 | 1.06× faster |
| integer operator.less equal | 1,024 elements, int64 | 716.6 | 677.6 | 1.06× faster |
| integer operator.not equal | 1,024 elements, int64 | 704.3 | 661.8 | 1.06× faster |
| Output reuse: signbit | 512 × 3, float64 | 594.8 | 556.5 | 1.07× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 5,106.5 | 4,776.0 | 1.07× faster |
| integer operator.greater | 1,024 elements, int64 | 709.8 | 662.1 | 1.07× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 70,742.2 | 65,685.5 | 1.08× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 21,662.0 | 20,014.5 | 1.08× faster |
| Array method: tobytes | 1,024 elements | 218.7 | 202.0 | 1.08× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 18,366.6 | 16,869.0 | 1.09× faster |
| in-place mod | 1,024 elements | 9,167.5 | 8,415.0 | 1.09× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 28,306.0 | 25,947.5 | 1.09× faster |
| integer operator.less | 1,024 elements, int64 | 726.0 | 662.8 | 1.10× faster |
| Array method: tolist | 1,024 elements | 13,936.3 | 12,691.5 | 1.10× faster |
| Output reuse: log10 | 8 × 3, float64 | 597.0 | 543.5 | 1.10× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 18,233.6 | 16,506.9 | 1.10× faster |
| Output reuse: square | 512 × 3, float64 | 760.1 | 688.1 | 1.10× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 145.5 | 131.6 | 1.11× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 2,749.3 | 2,486.3 | 1.11× faster |
| integer operator.greater equal | 1,024 elements, int64 | 736.8 | 663.9 | 1.11× faster |
| Output reuse: degrees | 8 × 3, float64 | 401.8 | 360.4 | 1.11× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 5,379.0 | 4,808.0 | 1.12× faster |
| isinf | 1,024 elements | 585.5 | 521.9 | 1.12× faster |
| fmax | 1,024 elements | 733.1 | 650.9 | 1.13× faster |
| bincount | 1,024 elements | 1,274.8 | 1,131.8 | 1.13× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 3,660.5 | 3,249.0 | 1.13× faster |
| Array method: tolist | 3 elements | 124.5 | 110.5 | 1.13× faster |
| Array method: tolist.rows | 3 × 3 float64 | 187.6 | 166.5 | 1.13× faster |
| normalize | 1,024 elements | 2,846.1 | 2,525.4 | 1.13× faster |
| Array method: transpose | 3 elements | 242.4 | 215.0 | 1.13× faster |
| linalg.norm | 1,024 elements | 1,209.6 | 1,071.4 | 1.13× faster |
| Array method: transpose | 1,024 elements | 242.9 | 214.1 | 1.13× faster |
| Arguments: asarray copy | 8 × 3, float64 | 136.8 | 120.4 | 1.14× faster |
| Array protocol: reversed | 3 int64 elements | 295.9 | 259.2 | 1.14× faster |
| isnan | 1,024 elements | 560.1 | 488.2 | 1.15× faster |
| Arguments: asarray copy | 512 × 3, float64 | 137.5 | 119.5 | 1.15× faster |
| Arguments: array copy | 8 × 3, float64 | 139.8 | 121.3 | 1.15× faster |
| Arguments: array copy | 512 × 3, float64 | 138.6 | 120.2 | 1.15× faster |
| sort | 1,024 elements, non-monotonic, repeated | 20,277.4 | 17,575.6 | 1.15× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 67,176.7 | 58,127.1 | 1.16× faster |
| Output reuse: greater equal | 512 × 3, float64 | 911.7 | 785.5 | 1.16× faster |
| square | 1,024 elements | 647.9 | 557.5 | 1.16× faster |
| pow | 3 elements | 437.1 | 373.8 | 1.17× faster |
| Output reuse: sqrt | 512 × 3, float64 | 1,577.8 | 1,348.4 | 1.17× faster |
| fmin.different | 1,024 elements | 685.9 | 585.3 | 1.17× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,632.5 | 3,099.5 | 1.17× faster |
| power | 3 elements | 439.2 | 374.7 | 1.17× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,638.5 | 4,792.5 | 1.18× faster |
| fmin | 1,024 elements | 739.0 | 628.0 | 1.18× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 924.0 | 784.5 | 1.18× faster |
| vector norm: ord=2, axis=0 | 512 elements | 2,469.7 | 2,087.1 | 1.18× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,702.0 | 3,121.5 | 1.19× faster |
| logical and | 1,024 elements | 1,650.1 | 1,391.2 | 1.19× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 921.5 | 775.0 | 1.19× faster |
| minimum | 1,024 elements | 685.8 | 575.7 | 1.19× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,773.0 | 1,486.5 | 1.19× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,747.5 | 3,132.5 | 1.20× faster |
| floor divide | 1,024 elements | 9,148.9 | 7,640.1 | 1.20× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 782.2 | 648.5 | 1.21× faster |
| Array method: tobytes | 3 elements | 106.9 | 88.5 | 1.21× faster |
| maximum | 1,024 elements | 693.0 | 571.4 | 1.21× faster |
| operator.divmod | 1,024 elements | 10,176.3 | 8,374.7 | 1.22× faster |
| trunc | 3 elements | 376.1 | 309.3 | 1.22× faster |
| Output reuse: less equal | 512 × 3, float64 | 937.6 | 768.4 | 1.22× faster |
| sign | 1,024 elements | 1,231.7 | 1,009.4 | 1.22× faster |
| square | 3 elements | 372.7 | 305.4 | 1.22× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,932.0 | 4,846.5 | 1.22× faster |
| mod | 3 elements | 419.6 | 341.5 | 1.23× faster |
| integer divmod | 1,024 elements, int64 | 10,237.0 | 8,324.8 | 1.23× faster |
| remainder | 3 elements | 419.3 | 340.9 | 1.23× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,533.0 | 2,871.0 | 1.23× faster |
| not equal | 1,024 elements | 556.2 | 451.0 | 1.23× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 60,532.1 | 49,051.6 | 1.23× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 1,421.3 | 1,151.2 | 1.23× faster |
| Output reuse: trunc | 8 × 3, float64 | 403.8 | 326.7 | 1.24× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 2,242.1 | 1,805.9 | 1.24× faster |
| Output reuse: square | 8 × 3, float64 | 386.0 | 310.5 | 1.24× faster |
| logical xor | 1,024 elements | 1,619.3 | 1,302.5 | 1.24× faster |
| signbit | 1,024 elements | 531.5 | 427.4 | 1.24× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,905.5 | 3,139.0 | 1.24× faster |
| Array method: astype | 1,024 elements | 793.4 | 637.5 | 1.24× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,660.0 | 2,931.5 | 1.25× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 2,278.8 | 1,820.5 | 1.25× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 3,687.5 | 2,936.0 | 1.26× faster |
| Arguments: astype dtype | 512 × 3, float64 | 1,060.6 | 840.9 | 1.26× faster |
| greater equal | 1,024 elements | 577.4 | 457.1 | 1.26× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 3,315.0 | 2,621.0 | 1.26× faster |
| less equal | 1,024 elements | 595.3 | 469.9 | 1.27× faster |
| multiply | 1,024 elements | 657.6 | 515.9 | 1.27× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 3,175.3 | 2,487.6 | 1.28× faster |
| Output reuse: isfinite | 512 × 3, float64 | 676.8 | 529.8 | 1.28× faster |
| Output reuse: arccos | 8 × 3, float64 | 528.7 | 413.6 | 1.28× faster |
| Arguments: bincount weights | 512 elements | 1,036.9 | 808.5 | 1.28× faster |
| Output reuse: hypot | 512 × 3, float64 | 12,622.6 | 9,834.4 | 1.28× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 8,337.5 | 6,484.5 | 1.29× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 8,191.5 | 6,315.5 | 1.30× faster |
| floor divide | 3 elements | 418.4 | 322.4 | 1.30× faster |
| vector norm: ord=3, axis=0 | 512 elements | 13,007.6 | 9,994.2 | 1.30× faster |
| Output reuse: sinh | 8 × 3, float64 | 706.2 | 542.3 | 1.30× faster |
| Output reuse: cos | 8 × 3, float64 | 524.0 | 401.8 | 1.30× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,862.5 | 2,958.0 | 1.31× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 529.1 | 403.7 | 1.31× faster |
| Arguments: astype dtype | 8 × 3, float64 | 350.6 | 267.2 | 1.31× faster |
| equal | 1,024 elements | 602.4 | 457.5 | 1.32× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 12,857.1 | 9,759.0 | 1.32× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 3,872.5 | 2,933.0 | 1.32× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,855.0 | 2,916.0 | 1.32× faster |
| Array method: reshape | 1,024 elements | 206.4 | 155.8 | 1.32× faster |
| less | 1,024 elements | 606.9 | 456.7 | 1.33× faster |
| Output reuse: sin | 8 × 3, float64 | 544.4 | 408.7 | 1.33× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 8,124.5 | 6,093.0 | 1.33× faster |
| integer true divide | 1,024 elements, int64 | 2,402.8 | 1,794.9 | 1.34× faster |
| greater | 1,024 elements | 614.9 | 456.8 | 1.35× faster |
| Arguments: astype copy | 8 × 3, float64 | 157.8 | 117.0 | 1.35× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 967.5 | 717.0 | 1.35× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 8,403.0 | 6,226.0 | 1.35× faster |
| integer divide | 1,024 elements, int64 | 2,423.4 | 1,794.8 | 1.35× faster |
| bitwise and | 1,024 elements | 738.0 | 546.0 | 1.35× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 957.5 | 703.0 | 1.36× faster |
| in-place power | 1,024 elements | 881.0 | 646.0 | 1.36× faster |
| integer minimum | 1,024 elements, int64 | 766.0 | 558.7 | 1.37× faster |
| Arguments: astype copy | 512 × 3, float64 | 158.0 | 114.9 | 1.38× faster |
| repeat | 1,024 elements | 2,781.1 | 2,010.2 | 1.38× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 1,311.4 | 947.2 | 1.38× faster |
| Array method: ravel | 3 elements | 137.6 | 98.9 | 1.39× faster |
| Array method: ravel | 1,024 elements | 137.6 | 98.9 | 1.39× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,893.5 | 2,796.0 | 1.39× faster |
| squeeze | 1 × 3 | 281.8 | 202.3 | 1.39× faster |
| Output reuse: invert | 512 × 3, int64 | 658.5 | 472.3 | 1.39× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 5,110.6 | 3,665.0 | 1.39× faster |
| Arguments: take clip | 512 × 3, float64 | 2,536.8 | 1,814.3 | 1.40× faster |
| random.randint | 1,024 elements | 11,493.7 | 8,208.5 | 1.40× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 1,180.2 | 842.1 | 1.40× faster |
| sqrt | 1,024 elements | 1,203.0 | 858.2 | 1.40× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 750.0 | 534.7 | 1.40× faster |
| integer operator.true divide | 1,024 elements, int64 | 2,506.0 | 1,785.9 | 1.40× faster |
| integer floor divide | 1,024 elements, int64 | 8,347.6 | 5,940.3 | 1.41× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,002.5 | 2,845.5 | 1.41× faster |
| Output reuse: tan | 8 × 3, float64 | 546.2 | 388.3 | 1.41× faster |
| random.seed | seed value | 1,378.9 | 979.7 | 1.41× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 8,665.0 | 6,150.0 | 1.41× faster |
| operator.floordiv | 1,024 elements | 8,381.4 | 5,940.4 | 1.41× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 1,054.0 | 746.0 | 1.41× faster |
| Output reuse: divmod | 8 × 3, float64 | 1,448.5 | 1,021.2 | 1.42× faster |
| sqrt out | 512 elements | 775.2 | 546.3 | 1.42× faster |
| Output reuse: divide | 512 × 3, float64 | 1,527.3 | 1,075.8 | 1.42× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,635.5 | 1,150.5 | 1.42× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 4,189.5 | 2,938.5 | 1.43× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,929.9 | 1,353.0 | 1.43× faster |
| take | 1,024 elements | 2,232.1 | 1,563.9 | 1.43× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 525.6 | 367.1 | 1.43× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 1,198.6 | 836.3 | 1.43× faster |
| Arguments: fromiter count | 512 Python integers | 10,315.2 | 7,160.3 | 1.44× faster |
| hypot | 1,024 elements | 9,176.4 | 6,365.1 | 1.44× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 1,572.0 | 1,089.5 | 1.44× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 9,030.0 | 6,255.0 | 1.44× faster |
| Output reuse: vecdot | 512 × 3, float64 | 4,761.5 | 3,297.7 | 1.44× faster |
| Array method: prod | 1,024 elements | 1,727.1 | 1,194.9 | 1.45× faster |
| nonzero | 1,024 elements | 2,940.6 | 2,024.8 | 1.45× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 1,010.5 | 695.0 | 1.45× faster |
| frombuffer.writable | 3 elements | 243.8 | 167.2 | 1.46× faster |
| float64 | scalar 1,024 | 132.5 | 90.6 | 1.46× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 21,025.5 | 14,347.0 | 1.47× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 1,137.5 | 776.0 | 1.47× faster |
| atleast 1d | 1,024 elements | 243.4 | 165.4 | 1.47× faster |
| integer multiply | 1,024 elements, int64 | 783.8 | 532.3 | 1.47× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 7,116.5 | 4,828.5 | 1.47× faster |
| float64 | scalar 3 | 132.6 | 89.9 | 1.47× faster |
| Array method: reshape | 3 elements | 205.9 | 139.3 | 1.48× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 7,081.0 | 4,786.0 | 1.48× faster |
| Output reuse: add | 512 × 3, float64 | 1,040.8 | 703.4 | 1.48× faster |
| atleast 1d | 3 elements | 244.8 | 165.4 | 1.48× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,597.5 | 3,102.5 | 1.48× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,595.0 | 1,074.5 | 1.48× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 25,512.1 | 17,135.3 | 1.49× faster |
| frombuffer.writable | 1,024 elements | 247.2 | 165.9 | 1.49× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,104.5 | 2,080.0 | 1.49× faster |
| integer abs | 1,024 elements, int64 | 665.5 | 445.1 | 1.50× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 4,801.0 | 3,209.5 | 1.50× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 21,578.0 | 14,417.5 | 1.50× faster |
| integer absolute | 1,024 elements, int64 | 667.4 | 445.5 | 1.50× faster |
| iterable | 1,024 elements | 127.8 | 85.3 | 1.50× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 3,743.0 | 2,490.5 | 1.50× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 20,523.5 | 13,652.0 | 1.50× faster |
| integer maximum | 1,024 elements, int64 | 785.1 | 521.7 | 1.50× faster |
| Arguments: transpose axes | 8 × 3, float64 | 486.1 | 322.9 | 1.51× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 25,844.9 | 17,136.2 | 1.51× faster |
| concatenate | 1,024 elements | 1,011.8 | 669.0 | 1.51× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,407.5 | 927.0 | 1.52× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 21,938.5 | 14,414.5 | 1.52× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 26,453.9 | 17,371.4 | 1.52× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 21,418.5 | 14,053.5 | 1.52× faster |
| interp.periodic | 1,024 elements | 37,920.4 | 24,871.3 | 1.52× faster |
| frombuffer | 3 elements | 252.7 | 165.6 | 1.53× faster |
| subtract | 1,024 elements | 901.4 | 590.6 | 1.53× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 21,444.5 | 14,028.0 | 1.53× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,311.5 | 857.5 | 1.53× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,769.0 | 3,118.0 | 1.53× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,403.5 | 916.5 | 1.53× faster |
| concatenate | 3 elements | 579.7 | 377.2 | 1.54× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,432.5 | 932.0 | 1.54× faster |
| iterable | 3 elements | 129.9 | 84.4 | 1.54× faster |
| add | 1,024 elements | 812.9 | 527.8 | 1.54× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 1,681.5 | 1,091.5 | 1.54× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,419.0 | 921.0 | 1.54× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 18,108.0 | 11,747.5 | 1.54× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 4,872.5 | 3,153.5 | 1.55× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,860.0 | 2,497.5 | 1.55× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 1,852.5 | 1,198.0 | 1.55× faster |
| Arguments: transpose axes | 512 × 3, float64 | 466.4 | 301.6 | 1.55× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,514.5 | 978.5 | 1.55× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,096.0 | 2,646.0 | 1.55× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 21,817.0 | 14,091.0 | 1.55× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,642.5 | 1,058.5 | 1.55× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 21,266.5 | 13,689.5 | 1.55× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 4,068.5 | 2,616.0 | 1.56× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,187.5 | 2,049.0 | 1.56× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 1,194.9 | 767.8 | 1.56× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 17,217.5 | 11,041.5 | 1.56× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,828.5 | 3,094.5 | 1.56× faster |
| interp | 1,024 elements | 7,736.5 | 4,956.5 | 1.56× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,946.5 | 2,527.0 | 1.56× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,510.5 | 965.0 | 1.57× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 19,242.0 | 12,257.0 | 1.57× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,702.0 | 1,083.0 | 1.57× faster |
| frombuffer | 1,024 elements | 258.9 | 164.7 | 1.57× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,516.0 | 964.0 | 1.57× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 1,632.2 | 1,037.0 | 1.57× faster |
| Output reuse: abs | 512 × 3, float64 | 776.2 | 492.3 | 1.58× faster |
| Output reuse: logical not | 8 × 3, float64 | 401.6 | 254.6 | 1.58× faster |
| flip | 1,024 elements | 407.8 | 257.9 | 1.58× faster |
| integer operator.absolute | 1,024 elements, int64 | 695.1 | 439.4 | 1.58× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 17,643.0 | 11,149.0 | 1.58× faster |
| Output reuse: right shift | 512 × 3, int64 | 1,348.6 | 851.8 | 1.58× faster |
| flip | 3 elements | 408.0 | 257.6 | 1.58× faster |
| Arguments: take clip | 8 × 3, float64 | 1,066.1 | 673.0 | 1.58× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 17,952.5 | 11,321.5 | 1.59× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,986.5 | 3,139.5 | 1.59× faster |
| Arguments: stack axis | 512 × 3, float64 | 5,527.4 | 3,477.7 | 1.59× faster |
| nvarray | 3 elements | 168.9 | 106.1 | 1.59× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,631.5 | 2,908.5 | 1.59× faster |
| Output reuse: logical and | 512 × 3, float64 | 3,747.3 | 2,351.8 | 1.59× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 6,754.5 | 4,236.5 | 1.59× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 19,139.5 | 12,002.5 | 1.59× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,024.5 | 2,523.5 | 1.59× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,973.5 | 2,489.0 | 1.60× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 18,790.0 | 11,762.5 | 1.60× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 837.2 | 522.9 | 1.60× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 6,786.5 | 4,237.5 | 1.60× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,547.5 | 965.5 | 1.60× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 18,826.0 | 11,742.5 | 1.60× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,481.0 | 921.0 | 1.61× faster |
| flatnonzero | 1,024 elements | 3,408.3 | 2,117.5 | 1.61× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,474.0 | 913.5 | 1.61× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,733.5 | 2,929.0 | 1.62× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,300.5 | 2,649.5 | 1.62× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,495.0 | 921.0 | 1.62× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,205.5 | 742.0 | 1.62× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,313.5 | 2,034.0 | 1.63× faster |
| Arguments: empty like shape | 8 × 3, float64 | 390.3 | 239.2 | 1.63× faster |
| fromiter | 1,024 elements | 23,385.8 | 14,302.0 | 1.64× faster |
| Arguments: fromiter count | 8 Python integers | 708.2 | 433.0 | 1.64× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,504.5 | 918.5 | 1.64× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,511.5 | 922.5 | 1.64× faster |
| Output reuse: remainder | 8 × 3, float64 | 897.6 | 547.3 | 1.64× faster |
| Output reuse: power | 8 × 3, float64 | 1,143.2 | 696.9 | 1.64× faster |
| Output reuse: floor divide | 8 × 3, float64 | 929.3 | 566.4 | 1.64× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,208.5 | 735.0 | 1.64× faster |
| zeros | 3 elements | 168.9 | 102.4 | 1.65× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,615.5 | 2,798.0 | 1.65× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,212.0 | 734.5 | 1.65× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,203.0 | 728.0 | 1.65× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 7,777.5 | 4,701.5 | 1.65× faster |
| log | 1,024 elements | 6,103.7 | 3,689.0 | 1.65× faster |
| Array protocol: unpickle | 1,024 int64 elements | 3,457.6 | 2,089.4 | 1.65× faster |
| empty | 3 elements | 166.8 | 100.7 | 1.66× faster |
| integer subtract | 1,024 elements, int64 | 723.6 | 436.5 | 1.66× faster |
| Arguments: take wrap | 8 × 3, float64 | 1,080.0 | 651.3 | 1.66× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 5,539.0 | 3,338.0 | 1.66× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,429.0 | 2,066.0 | 1.66× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,231.0 | 740.5 | 1.66× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.5 | 718.5 | 1.67× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,732.5 | 2,831.5 | 1.67× faster |
| copysign | 1,024 elements | 1,249.0 | 746.5 | 1.67× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,210.5 | 722.5 | 1.68× faster |
| integer operator.multiply | 1,024 elements, int64 | 885.6 | 527.6 | 1.68× faster |
| ndim | 3 elements | 179.7 | 107.0 | 1.68× faster |
| Output reuse: log | 512 × 3, float64 | 8,829.5 | 5,257.2 | 1.68× faster |
| ndim | 1,024 elements | 180.3 | 107.2 | 1.68× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 17,240.5 | 10,222.5 | 1.69× faster |
| var | 1,024 elements | 9,965.5 | 5,892.9 | 1.69× faster |
| diagonal | 1 × 3 | 610.0 | 360.7 | 1.69× faster |
| integer negative | 1,024 elements, int64 | 558.9 | 330.4 | 1.69× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,223.5 | 723.0 | 1.69× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 8,451.0 | 4,988.5 | 1.69× faster |
| Output reuse: negative | 512 × 3, float64 | 751.0 | 442.9 | 1.70× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,219.5 | 717.5 | 1.70× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,581.5 | 2,106.0 | 1.70× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 1,218.5 | 716.2 | 1.70× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 8,105.0 | 4,760.0 | 1.70× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,299.5 | 763.0 | 1.70× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,249.0 | 733.0 | 1.70× faster |
| sin out | 8 elements | 429.9 | 249.8 | 1.72× faster |
| Arguments: stack dtype | 512 × 3, float64 | 3,787.9 | 2,198.8 | 1.72× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 8,615.0 | 4,999.0 | 1.72× faster |
| logical or | 1,024 elements | 1,652.4 | 958.5 | 1.72× faster |
| copysign | 3 elements | 397.2 | 229.8 | 1.73× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,281.5 | 741.0 | 1.73× faster |
| diagonal | 32 × 32 | 622.3 | 359.8 | 1.73× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,272.5 | 735.0 | 1.73× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 6,440.5 | 3,716.5 | 1.73× faster |
| Output reuse: exp | 512 × 3, float64 | 8,632.9 | 4,972.1 | 1.74× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,274.5 | 734.0 | 1.74× faster |
| exp | 1,024 elements | 6,004.8 | 3,449.7 | 1.74× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 3,845.5 | 2,208.0 | 1.74× faster |
| Output reuse: subtract | 512 × 3, float64 | 1,042.1 | 597.6 | 1.74× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,286.0 | 737.0 | 1.74× faster |
| nvarray | 1,024 elements | 290.4 | 166.3 | 1.75× faster |
| Output reuse: left shift | 512 × 3, int64 | 1,217.1 | 696.5 | 1.75× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 24,169.0 | 13,819.0 | 1.75× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 1,209.1 | 691.0 | 1.75× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 3,562.5 | 2,032.5 | 1.75× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 24,096.0 | 13,740.5 | 1.75× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 5,068.0 | 2,888.5 | 1.75× faster |
| Array protocol: unpickle | 3 int64 elements | 2,890.0 | 1,646.9 | 1.75× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,296.5 | 738.5 | 1.76× faster |
| fabs | 3 elements | 361.7 | 206.0 | 1.76× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 6,291.0 | 3,573.5 | 1.76× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,846.5 | 1,614.5 | 1.76× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 3,896.0 | 2,208.5 | 1.76× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 16,976.0 | 9,622.5 | 1.76× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,315.0 | 744.5 | 1.77× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 4,341.5 | 2,457.5 | 1.77× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 420.0 | 237.0 | 1.77× faster |
| Output reuse: multiply | 512 × 3, float64 | 1,058.9 | 596.9 | 1.77× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 987.5 | 556.5 | 1.77× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 4,525.0 | 2,549.5 | 1.77× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 25,087.0 | 14,123.0 | 1.78× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1,264.5 | 710.5 | 1.78× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,343.5 | 753.5 | 1.78× faster |
| where(condition): 1d | 8 elements | 393.5 | 220.6 | 1.78× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 4,212.5 | 2,361.5 | 1.78× faster |
| empty like | 3 elements | 279.0 | 156.2 | 1.79× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,562.0 | 2,552.0 | 1.79× faster |
| size | 1,024 elements | 218.9 | 122.4 | 1.79× faster |
| Output reuse: stack | 512 × 3, float64 | 7,203.7 | 4,026.2 | 1.79× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,084.0 | 604.6 | 1.79× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 8,282.5 | 4,618.5 | 1.79× faster |
| Arguments: take wrap | 512 × 3, float64 | 3,214.3 | 1,792.1 | 1.79× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 1,299.5 | 723.5 | 1.80× faster |
| size | 3 elements | 219.7 | 122.3 | 1.80× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 5,061.5 | 2,817.0 | 1.80× faster |
| indices | 32 × 32 | 3,324.5 | 1,848.7 | 1.80× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 1,140.0 | 633.5 | 1.80× faster |
| zeros | 1,024 elements | 321.9 | 178.8 | 1.80× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 797.7 | 442.8 | 1.80× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,301.0 | 722.0 | 1.80× faster |
| Arguments: round decimals | 8 × 3, float64 | 2,387.6 | 1,324.6 | 1.80× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,273.5 | 706.5 | 1.80× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,143.0 | 634.0 | 1.80× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,286.5 | 712.5 | 1.81× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 22,335.5 | 12,347.5 | 1.81× faster |
| fmin | 3 elements | 426.1 | 235.4 | 1.81× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 27,131.7 | 14,949.0 | 1.81× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,068.0 | 2,240.0 | 1.82× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 1,292.5 | 711.5 | 1.82× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 4,681.5 | 2,576.5 | 1.82× faster |
| fromiter | 3 elements | 629.2 | 346.1 | 1.82× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 25,535.5 | 14,042.5 | 1.82× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,275.5 | 701.0 | 1.82× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,283.0 | 704.5 | 1.82× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 1,177.6 | 645.7 | 1.82× faster |
| Arguments: tobytes order | 512 × 3, float64 | 946.2 | 518.8 | 1.82× faster |
| Output reuse: radians | 8 × 3, float64 | 402.2 | 220.4 | 1.82× faster |
| Output reuse: rint | 8 × 3, float64 | 375.6 | 205.5 | 1.83× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 455.3 | 249.1 | 1.83× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 440.5 | 241.0 | 1.83× faster |
| atleast 2d | 3 elements | 463.8 | 253.6 | 1.83× faster |
| atleast 2d | 1,024 elements | 462.7 | 252.9 | 1.83× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,314.5 | 717.5 | 1.83× faster |
| var | 3 elements | 8,421.2 | 4,595.0 | 1.83× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 4,221.0 | 2,302.5 | 1.83× faster |
| Output reuse: clip | 512 × 3, float64 | 2,598.1 | 1,416.7 | 1.83× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 4,909.5 | 2,676.5 | 1.83× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 18,160.0 | 9,896.5 | 1.83× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,300.0 | 1,798.0 | 1.84× faster |
| bincount | 3 elements | 353.4 | 192.5 | 1.84× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 18,918.5 | 10,295.5 | 1.84× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 1,081.5 | 588.5 | 1.84× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 4,677.0 | 2,544.5 | 1.84× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,150.5 | 2,255.5 | 1.84× faster |
| Arguments: bincount weights | 8 elements | 512.6 | 278.3 | 1.84× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,314.5 | 713.5 | 1.84× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 18,360.0 | 9,964.5 | 1.84× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 3,982.0 | 2,161.0 | 1.84× faster |
| Arguments: empty like shape | 512 × 3, float64 | 443.9 | 240.7 | 1.84× faster |
| add | 3 elements | 392.7 | 212.5 | 1.85× faster |
| subtract | 3 elements | 391.9 | 211.8 | 1.85× faster |
| Array method: all | 1,024 elements | 1,305.0 | 704.8 | 1.85× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 450.0 | 243.0 | 1.85× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 453.0 | 244.5 | 1.85× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 3,970.5 | 2,140.5 | 1.85× faster |
| array | 3 elements | 344.3 | 185.6 | 1.86× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 19,300.5 | 10,400.0 | 1.86× faster |
| in-place floor divide | 1,024 elements | 2,189.0 | 1,179.5 | 1.86× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,303.5 | 1,778.0 | 1.86× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,851.5 | 2,608.5 | 1.86× faster |
| column stack | 1,024 elements | 2,640.2 | 1,419.4 | 1.86× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 451.4 | 242.3 | 1.86× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,805.5 | 2,578.5 | 1.86× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 8,770.5 | 4,702.5 | 1.87× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 24,047.0 | 12,887.0 | 1.87× faster |
| multiply | 3 elements | 392.2 | 209.5 | 1.87× faster |
| Output reuse: ceil | 8 × 3, float64 | 405.9 | 216.7 | 1.87× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,083.0 | 578.0 | 1.87× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 421.0 | 224.0 | 1.88× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 1,025.5 | 545.5 | 1.88× faster |
| fmax | 3 elements | 441.0 | 234.5 | 1.88× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,083.5 | 576.0 | 1.88× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 2,241.0 | 1,189.5 | 1.88× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 17,421.0 | 9,245.5 | 1.88× faster |
| bitwise or | 1,024 elements | 705.5 | 374.3 | 1.88× faster |
| arcsinh | 3 elements | 404.8 | 214.6 | 1.89× faster |
| sinh | 3 elements | 397.0 | 210.1 | 1.89× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 3,934.0 | 2,078.0 | 1.89× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 3,266.0 | 1,724.6 | 1.89× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 3,913.5 | 2,064.0 | 1.90× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,113.5 | 586.5 | 1.90× faster |
| integer operator.subtract | 1,024 elements, int64 | 791.0 | 416.6 | 1.90× faster |
| Array protocol: pickle | 1,024 int64 elements | 4,737.9 | 2,491.9 | 1.90× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 24,039.5 | 12,638.0 | 1.90× faster |
| integer operator.negative | 1,024 elements, int64 | 599.8 | 315.3 | 1.90× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,953.5 | 2,602.0 | 1.90× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,324.0 | 695.0 | 1.91× faster |
| Array method: copy | 3 elements | 242.6 | 127.3 | 1.91× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 388.4 | 203.7 | 1.91× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 4,451.0 | 2,332.5 | 1.91× faster |
| empty | 1,024 elements | 218.2 | 114.3 | 1.91× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 23,487.0 | 12,301.0 | 1.91× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,356.0 | 709.5 | 1.91× faster |
| Array method: flatten | 3 elements | 246.4 | 128.9 | 1.91× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,978.5 | 2,603.0 | 1.91× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 1,094.5 | 571.0 | 1.92× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,639.0 | 2,934.0 | 1.92× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 9,104.5 | 4,730.5 | 1.92× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,684.5 | 2,952.5 | 1.93× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 4,154.5 | 2,157.0 | 1.93× faster |
| squeeze | 1 × 16 × 64 | 288.0 | 148.9 | 1.93× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,087.0 | 2,629.5 | 1.93× faster |
| Array method: min | 1,024 elements | 782.0 | 403.7 | 1.94× faster |
| bitwise xor | 1,024 elements | 731.4 | 377.5 | 1.94× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,846.5 | 2,500.0 | 1.94× faster |
| integer operator.add | 1,024 elements, int64 | 809.9 | 417.7 | 1.94× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 1,060.0 | 545.5 | 1.94× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 9,070.5 | 4,665.5 | 1.94× faster |
| Array method: max | 1,024 elements | 783.2 | 402.8 | 1.94× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,692.5 | 3,441.5 | 1.94× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 4,176.0 | 2,146.5 | 1.95× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,141.0 | 2,641.5 | 1.95× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,358.0 | 696.0 | 1.95× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 4,488.0 | 2,299.0 | 1.95× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 1,014.0 | 519.0 | 1.95× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 2,417.0 | 1,237.0 | 1.95× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,144.5 | 2,631.0 | 1.96× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 1,130.5 | 578.0 | 1.96× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,115.0 | 570.0 | 1.96× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,992.5 | 2,552.0 | 1.96× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 20,647.5 | 10,552.5 | 1.96× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,871.5 | 2,489.5 | 1.96× faster |
| Output reuse: fmin | 512 × 3, float64 | 1,492.9 | 761.3 | 1.96× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 6,928.0 | 3,531.5 | 1.96× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 1,520.7 | 774.2 | 1.96× faster |
| log1p | 3 elements | 381.3 | 194.0 | 1.97× faster |
| rint | 3 elements | 359.7 | 182.9 | 1.97× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 437.0 | 222.0 | 1.97× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,978.0 | 2,524.0 | 1.97× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 5,599.5 | 2,838.5 | 1.97× faster |
| fmin.different | 3 elements | 392.1 | 198.7 | 1.97× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,335.5 | 676.0 | 1.98× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 3,307.0 | 1,673.0 | 1.98× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,107.0 | 560.0 | 1.98× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,313.0 | 1,675.5 | 1.98× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,654.0 | 3,362.0 | 1.98× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,312.0 | 1,672.5 | 1.98× faster |
| empty like | 1,024 elements | 310.8 | 156.8 | 1.98× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,350.0 | 679.0 | 1.99× faster |
| expm1 | 3 elements | 376.8 | 189.5 | 1.99× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 5,025.5 | 2,524.5 | 1.99× faster |
| log10 | 3 elements | 383.2 | 192.4 | 1.99× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,325.5 | 665.5 | 1.99× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 1,072.5 | 537.0 | 2.00× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,112.5 | 556.5 | 2.00× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,101.5 | 550.0 | 2.00× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,552.5 | 774.5 | 2.00× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,269.5 | 2,627.0 | 2.01× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 3,364.0 | 1,677.0 | 2.01× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 1,079.9 | 537.6 | 2.01× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,254.5 | 1,620.0 | 2.01× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,553.5 | 772.5 | 2.01× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,462.5 | 1,721.5 | 2.01× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,937.0 | 1,460.0 | 2.01× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,121.0 | 557.0 | 2.01× faster |
| Output reuse: isinf | 8 × 3, float64 | 395.0 | 196.0 | 2.02× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,124.5 | 557.5 | 2.02× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,385.5 | 2,669.0 | 2.02× faster |
| array split | 1,024 elements | 5,595.4 | 2,770.2 | 2.02× faster |
| where(condition): 1d | 512 elements | 1,466.4 | 725.9 | 2.02× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 4,475.0 | 2,213.5 | 2.02× faster |
| Output reuse: take | 8 × 3, float64 | 1,691.0 | 835.8 | 2.02× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 22,220.0 | 10,981.5 | 2.02× faster |
| abs | 1,024 elements | 605.8 | 299.2 | 2.02× faster |
| Output reuse: floor | 8 × 3, float64 | 403.9 | 198.8 | 2.03× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,143.0 | 1,543.5 | 2.04× faster |
| Output reuse: argmin | 512 × 3, float64 | 4,030.3 | 1,979.2 | 2.04× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,228.0 | 1,584.5 | 2.04× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 7,571.0 | 3,716.0 | 2.04× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,097.5 | 538.5 | 2.04× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 21,912.0 | 10,747.5 | 2.04× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,097.0 | 2,986.0 | 2.04× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,777.0 | 870.0 | 2.04× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,099.0 | 538.0 | 2.04× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,107.5 | 542.0 | 2.04× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 824.2 | 403.3 | 2.04× faster |
| Output reuse: abs | 8 × 3, float64 | 389.6 | 190.6 | 2.04× faster |
| arcsin | 3 elements | 374.5 | 183.1 | 2.05× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,381.5 | 675.0 | 2.05× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,425.0 | 696.0 | 2.05× faster |
| arange | 1,024 elements | 673.4 | 328.8 | 2.05× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,090.0 | 2,482.0 | 2.05× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 4,570.5 | 2,227.0 | 2.05× faster |
| exp | 3 elements | 373.8 | 182.0 | 2.05× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 22,449.5 | 10,923.0 | 2.06× faster |
| integer add | 1,024 elements, int64 | 727.8 | 354.0 | 2.06× faster |
| bitwise invert | 1,024 elements | 611.3 | 297.3 | 2.06× faster |
| 2D vector addition | pre-existing rows | 421.3 | 204.6 | 2.06× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 3,094.5 | 1,502.0 | 2.06× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,059.5 | 2,941.0 | 2.06× faster |
| log2 | 3 elements | 380.8 | 184.7 | 2.06× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,245.5 | 603.0 | 2.07× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,430.5 | 692.5 | 2.07× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,322.0 | 2,576.0 | 2.07× faster |
| cumprod | 1,024 elements | 5,263.6 | 2,547.3 | 2.07× faster |
| 3D vector addition | pre-existing rows | 422.8 | 204.6 | 2.07× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 3,796.5 | 1,837.0 | 2.07× faster |
| negative | 1,024 elements | 618.5 | 299.1 | 2.07× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 3,230.5 | 1,560.5 | 2.07× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 4,332.5 | 2,092.5 | 2.07× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 4,369.5 | 2,110.0 | 2.07× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 7,427.5 | 3,585.5 | 2.07× faster |
| log | 3 elements | 379.1 | 182.9 | 2.07× faster |
| arctan2 | 3 elements | 422.9 | 203.9 | 2.07× faster |
| logical xor | 3 elements | 396.1 | 190.9 | 2.07× faster |
| prod | 1,024 elements | 2,371.9 | 1,143.1 | 2.07× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,431.0 | 1,653.0 | 2.08× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,224.0 | 589.5 | 2.08× faster |
| 2D vector subtraction | pre-existing rows | 418.2 | 201.2 | 2.08× faster |
| arctan | 3 elements | 379.2 | 182.4 | 2.08× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 705.0 | 339.0 | 2.08× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,942.0 | 1,414.5 | 2.08× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 1,119.5 | 538.0 | 2.08× faster |
| 3D vector subtraction | pre-existing rows | 419.1 | 201.4 | 2.08× faster |
| signbit | 3 elements | 364.0 | 174.9 | 2.08× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,193.0 | 2,494.0 | 2.08× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,260.5 | 2,045.0 | 2.08× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 12,288.0 | 5,898.0 | 2.08× faster |
| 2D vector component-wise multiplication | pre-existing rows | 422.2 | 202.0 | 2.09× faster |
| 3D vector component-wise multiplication | pre-existing rows | 423.1 | 202.3 | 2.09× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 1,098.5 | 525.0 | 2.09× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,127.5 | 538.5 | 2.09× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 711.0 | 339.5 | 2.09× faster |
| bitwise not | 1,024 elements | 621.9 | 296.9 | 2.09× faster |
| degrees | 3 elements | 347.2 | 165.7 | 2.10× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,139.5 | 543.5 | 2.10× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 4,577.0 | 2,182.5 | 2.10× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 4,573.0 | 2,180.5 | 2.10× faster |
| argmax | 1,024 elements | 1,116.7 | 532.4 | 2.10× faster |
| Output reuse: concatenate | 8 × 3, float64 | 829.9 | 395.5 | 2.10× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,563.5 | 745.0 | 2.10× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 21,690.5 | 10,334.5 | 2.10× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 720.0 | 342.5 | 2.10× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 22,429.5 | 10,668.5 | 2.10× faster |
| invert | 1,024 elements | 626.1 | 297.8 | 2.10× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,141.0 | 541.5 | 2.11× faster |
| true divide | 3 elements | 379.3 | 179.8 | 2.11× faster |
| integer operator.invert | 1,024 elements, int64 | 616.8 | 292.0 | 2.11× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,237.0 | 1,531.0 | 2.11× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 2,377.0 | 1,124.0 | 2.11× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,535.0 | 2,613.5 | 2.12× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 3,206.5 | 1,514.0 | 2.12× faster |
| divide | 3 elements | 379.7 | 179.2 | 2.12× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 21,728.0 | 10,245.5 | 2.12× faster |
| Output reuse: signbit | 8 × 3, float64 | 378.9 | 178.5 | 2.12× faster |
| Output reuse: sign | 8 × 3, float64 | 406.3 | 191.4 | 2.12× faster |
| Arguments: interp period | 512 elements | 16,592.2 | 7,812.3 | 2.12× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 1,146.5 | 539.5 | 2.13× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 22,476.5 | 10,576.5 | 2.13× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,347.5 | 1,573.5 | 2.13× faster |
| Array method: astype | 3 elements | 308.3 | 144.9 | 2.13× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,347.5 | 633.0 | 2.13× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,950.5 | 2,794.5 | 2.13× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 1,093.0 | 512.0 | 2.13× faster |
| split | 1,024 elements | 6,139.3 | 2,875.4 | 2.14× faster |
| radians | 3 elements | 346.7 | 162.3 | 2.14× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,067.5 | 1,435.5 | 2.14× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,953.5 | 1,379.5 | 2.14× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,064.5 | 1,894.5 | 2.15× faster |
| where(condition): 2d | 8 × 2 | 688.8 | 321.0 | 2.15× faster |
| logical or | 3 elements | 404.6 | 188.4 | 2.15× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 825.1 | 384.0 | 2.15× faster |
| rad2deg | 3 elements | 355.8 | 165.5 | 2.15× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 4,959.5 | 2,306.0 | 2.15× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,185.0 | 1,480.0 | 2.15× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,119.5 | 520.0 | 2.15× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 4,241.5 | 1,969.5 | 2.15× faster |
| absolute | 1,024 elements | 644.9 | 299.3 | 2.15× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,080.5 | 1,429.5 | 2.15× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 833.2 | 385.8 | 2.16× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 1,081.5 | 500.0 | 2.16× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 5,121.0 | 2,367.5 | 2.16× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,113.0 | 1,901.0 | 2.16× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,842.5 | 2,238.0 | 2.16× faster |
| Array method: flatten | 1,024 elements | 417.4 | 192.7 | 2.17× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,567.0 | 2,104.0 | 2.17× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,359.0 | 626.0 | 2.17× faster |
| arange | 3 elements | 365.6 | 168.2 | 2.17× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,562.0 | 2,097.5 | 2.17× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,089.0 | 2,797.0 | 2.18× faster |
| operator.xor | 1,024 elements | 814.8 | 374.2 | 2.18× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,841.0 | 2,223.0 | 2.18× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 1,143.5 | 525.0 | 2.18× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,217.0 | 1,475.5 | 2.18× faster |
| copy | 3 elements | 427.9 | 196.0 | 2.18× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 3,665.5 | 1,678.5 | 2.18× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,450.5 | 2,037.5 | 2.18× faster |
| deg2rad | 3 elements | 354.3 | 162.2 | 2.18× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,371.5 | 1,998.0 | 2.19× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,032.5 | 1,384.0 | 2.19× faster |
| isinf | 3 elements | 377.2 | 172.1 | 2.19× faster |
| Output reuse: fmax | 512 × 3, float64 | 1,470.8 | 671.0 | 2.19× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,232.5 | 562.0 | 2.19× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,253.0 | 1,939.0 | 2.19× faster |
| arcsinh | 1,024 elements | 17,031.5 | 7,759.6 | 2.19× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,226.0 | 558.5 | 2.20× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 2,090.5 | 952.0 | 2.20× faster |
| Output reuse: sqrt | 8 × 3, float64 | 377.8 | 172.0 | 2.20× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,497.0 | 2,046.5 | 2.20× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,200.0 | 1,910.0 | 2.20× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,252.0 | 569.0 | 2.20× faster |
| Output reuse: isfinite | 8 × 3, float64 | 401.5 | 182.4 | 2.20× faster |
| isnan | 3 elements | 377.2 | 171.1 | 2.20× faster |
| Output reuse: divide | 8 × 3, float64 | 722.1 | 327.5 | 2.20× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,411.0 | 639.5 | 2.21× faster |
| array split | 3 elements | 4,861.3 | 2,202.6 | 2.21× faster |
| isfinite | 3 elements | 378.4 | 171.4 | 2.21× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,211.0 | 548.5 | 2.21× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,462.5 | 661.5 | 2.21× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,309.0 | 1,947.5 | 2.21× faster |
| random.rand | 3 elements | 523.6 | 236.6 | 2.21× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 3,885.0 | 1,755.0 | 2.21× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,241.5 | 560.5 | 2.21× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,159.5 | 1,425.5 | 2.22× faster |
| operator.divmod | 3 elements | 1,030.9 | 465.1 | 2.22× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,752.0 | 1,692.0 | 2.22× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 50,115.5 | 22,589.0 | 2.22× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,978.5 | 891.5 | 2.22× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 5,165.5 | 2,327.0 | 2.22× faster |
| sqrt out | 8 elements | 370.1 | 166.6 | 2.22× faster |
| Array method: copy | 1,024 elements | 417.9 | 188.1 | 2.22× faster |
| searchsorted | 1,024 elements | 13,641.4 | 6,138.6 | 2.22× faster |
| Output reuse: invert | 8 × 3, int64 | 379.4 | 170.7 | 2.22× faster |
| Output reuse: positive | 8 × 3, float64 | 388.8 | 174.9 | 2.22× faster |
| Output reuse: isnan | 8 × 3, float64 | 394.2 | 177.3 | 2.22× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,186.5 | 533.5 | 2.22× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,248.0 | 560.5 | 2.23× faster |
| integer floor divide | 3 elements, int64 | 412.9 | 185.4 | 2.23× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 50,504.0 | 22,634.5 | 2.23× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,577.0 | 2,050.0 | 2.23× faster |
| integer divmod | 3 elements, int64 | 995.7 | 445.8 | 2.23× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,984.0 | 887.5 | 2.24× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 3,840.0 | 1,717.5 | 2.24× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,317.5 | 589.0 | 2.24× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,208.0 | 539.5 | 2.24× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,266.5 | 565.0 | 2.24× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,776.0 | 2,130.5 | 2.24× faster |
| array equal | 1,024 elements | 1,613.1 | 718.6 | 2.24× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 3,907.5 | 1,740.0 | 2.25× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,834.0 | 2,152.5 | 2.25× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 3,747.5 | 1,667.0 | 2.25× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,331.0 | 590.0 | 2.26× faster |
| Arguments: sort descending | 512 × 3, float64 | 11,958.9 | 5,299.0 | 2.26× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,423.0 | 630.5 | 2.26× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 3,027.0 | 1,340.5 | 2.26× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,285.0 | 569.0 | 2.26× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,315.5 | 582.5 | 2.26× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,808.0 | 2,128.5 | 2.26× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 3,822.0 | 1,691.5 | 2.26× faster |
| Array protocol: pickle | 3 int64 elements | 4,068.8 | 1,800.7 | 2.26× faster |
| integer less equal | 3 elements, int64 | 394.0 | 174.2 | 2.26× faster |
| Output reuse: add | 8 × 3, float64 | 730.6 | 323.0 | 2.26× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 5,427.5 | 2,397.0 | 2.26× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,831.0 | 2,131.5 | 2.27× faster |
| Arguments: argsort descending | 512 × 3, float64 | 12,462.4 | 5,488.6 | 2.27× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,332.0 | 586.0 | 2.27× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,404.0 | 615.5 | 2.28× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,255.0 | 550.0 | 2.28× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,230.0 | 539.0 | 2.28× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 3,830.5 | 1,678.5 | 2.28× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,332.0 | 583.5 | 2.28× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,294.5 | 567.0 | 2.28× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 5,031.0 | 2,203.0 | 2.28× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,395.0 | 1,486.0 | 2.28× faster |
| array equiv | 1,024 elements | 1,914.9 | 837.7 | 2.29× faster |
| integer mod | 3 elements, int64 | 415.2 | 181.6 | 2.29× faster |
| integer remainder | 3 elements, int64 | 415.6 | 181.7 | 2.29× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,295.5 | 566.0 | 2.29× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,102.5 | 1,354.5 | 2.29× faster |
| Output reuse: concatenate | 512 × 3, float64 | 5,615.0 | 2,448.5 | 2.29× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 1,801.0 | 785.0 | 2.29× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,286.5 | 560.5 | 2.30× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,012.5 | 2,180.0 | 2.30× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 5,666.4 | 2,463.3 | 2.30× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,947.5 | 1,715.5 | 2.30× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,165.5 | 506.5 | 2.30× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 5,042.5 | 2,190.5 | 2.30× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,631.0 | 707.5 | 2.31× faster |
| bitwise and | 3 elements | 385.4 | 167.1 | 2.31× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,789.5 | 2,075.5 | 2.31× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 2,207.7 | 955.9 | 2.31× faster |
| right shift | 3 elements | 389.2 | 168.4 | 2.31× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,247.0 | 539.5 | 2.31× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 3,848.5 | 1,664.0 | 2.31× faster |
| bitwise xor | 3 elements | 389.1 | 168.1 | 2.31× faster |
| Output reuse: multiply | 8 × 3, float64 | 728.2 | 314.4 | 2.32× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,064.0 | 2,184.0 | 2.32× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,974.5 | 2,144.5 | 2.32× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 851.0 | 366.5 | 2.32× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 26,457.5 | 11,391.2 | 2.32× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 3,246.3 | 1,395.8 | 2.33× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 3,790.0 | 1,629.0 | 2.33× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,287.0 | 553.0 | 2.33× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 18,007.0 | 7,730.5 | 2.33× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 19,035.0 | 8,162.0 | 2.33× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 18,793.5 | 8,051.0 | 2.33× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 849.4 | 362.8 | 2.34× faster |
| split | 3 elements | 5,379.7 | 2,297.1 | 2.34× faster |
| transpose | 16 × 64 | 364.3 | 155.5 | 2.34× faster |
| not equal | 3 elements | 399.7 | 170.4 | 2.35× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,008.5 | 2,134.5 | 2.35× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,322.0 | 563.0 | 2.35× faster |
| integer equal | 3 elements, int64 | 393.5 | 167.5 | 2.35× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,335.0 | 568.0 | 2.35× faster |
| bitwise or | 3 elements | 386.6 | 164.3 | 2.35× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,474.0 | 625.0 | 2.36× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,334.0 | 565.5 | 2.36× faster |
| reshape | 1,024 elements | 624.9 | 264.9 | 2.36× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 24,581.0 | 10,417.0 | 2.36× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,222.5 | 518.0 | 2.36× faster |
| hypot | 3 elements | 399.2 | 168.9 | 2.36× faster |
| left shift | 3 elements | 394.5 | 166.8 | 2.37× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,839.5 | 1,199.5 | 2.37× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,346.0 | 568.0 | 2.37× faster |
| integer less | 3 elements, int64 | 394.3 | 166.3 | 2.37× faster |
| transpose | 1 × 3 | 363.5 | 153.3 | 2.37× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,312.5 | 553.5 | 2.37× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,783.0 | 1,173.5 | 2.37× faster |
| integer greater equal | 3 elements, int64 | 394.6 | 166.2 | 2.37× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 1,504.4 | 633.2 | 2.38× faster |
| nonzero | 3 elements | 501.5 | 211.0 | 2.38× faster |
| copy | 1,024 elements | 655.6 | 275.7 | 2.38× faster |
| Output reuse: negative | 8 × 3, float64 | 412.9 | 173.5 | 2.38× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,341.0 | 563.0 | 2.38× faster |
| integer pow | 3 elements, int64 | 393.0 | 164.7 | 2.39× faster |
| equal | 3 elements | 401.4 | 168.2 | 2.39× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,377.0 | 2,253.0 | 2.39× faster |
| integer power | 3 elements, int64 | 392.6 | 164.4 | 2.39× faster |
| Output reuse: subtract | 8 × 3, float64 | 754.6 | 315.4 | 2.39× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 684.5 | 286.0 | 2.39× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,398.5 | 2,254.0 | 2.40× faster |
| integer greater | 3 elements, int64 | 395.6 | 165.1 | 2.40× faster |
| less equal | 3 elements | 422.1 | 176.1 | 2.40× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,926.0 | 1,214.5 | 2.41× faster |
| Output reuse: round | 8 × 3, float64 | 943.3 | 391.4 | 2.41× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 25,656.5 | 10,642.0 | 2.41× faster |
| Output reuse: fabs | 8 × 3, float64 | 409.1 | 169.6 | 2.41× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,859.0 | 1,182.5 | 2.42× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 742.5 | 307.0 | 2.42× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 17,950.0 | 7,418.0 | 2.42× faster |
| unique with inverse indices | 512 elements, float64, reversed | 29,141.5 | 12,032.5 | 2.42× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 18,384.5 | 7,581.5 | 2.42× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 26,283.0 | 10,838.5 | 2.42× faster |
| Output reuse: vecdot | 8 × 3, float64 | 938.3 | 386.8 | 2.43× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 651.5 | 268.0 | 2.43× faster |
| isscalar | 1,024 elements | 678.9 | 278.9 | 2.43× faster |
| integer pow | 1,024 elements, int64 | 2,415.5 | 991.5 | 2.44× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 872.5 | 358.0 | 2.44× faster |
| squared distance | 1,024 elements | 1,722.4 | 706.7 | 2.44× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 697.5 | 286.0 | 2.44× faster |
| less | 3 elements | 409.6 | 167.9 | 2.44× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 849.0 | 347.5 | 2.44× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 656.5 | 268.5 | 2.45× faster |
| greater | 3 elements | 410.1 | 167.7 | 2.45× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 4,346.0 | 1,776.5 | 2.45× faster |
| shape | 3 elements | 205.6 | 84.0 | 2.45× faster |
| isscalar | 3 elements | 681.8 | 278.4 | 2.45× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,951.5 | 796.5 | 2.45× faster |
| 3D vector component-wise division | pre-existing rows | 409.7 | 167.0 | 2.45× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 654.5 | 266.5 | 2.46× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 3,903.0 | 1,588.5 | 2.46× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,483.2 | 603.6 | 2.46× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,361.0 | 553.0 | 2.46× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,273.5 | 517.0 | 2.46× faster |
| integer not equal | 3 elements, int64 | 412.4 | 167.4 | 2.46× faster |
| cos | 3 elements | 363.9 | 147.7 | 2.46× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,275.5 | 517.5 | 2.46× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,907.0 | 1,179.0 | 2.47× faster |
| integer power | 1,024 elements, int64 | 2,447.5 | 992.1 | 2.47× faster |
| shape | 1,024 elements | 205.1 | 83.1 | 2.47× faster |
| result type | 1,024 elements | 183.4 | 74.3 | 2.47× faster |
| result type | 3 elements | 183.2 | 74.2 | 2.47× faster |
| Output reuse: isneginf | 512 × 3, float64 | 2,060.0 | 833.7 | 2.47× faster |
| where | 1,024 elements | 1,774.4 | 718.1 | 2.47× faster |
| 2D vector component-wise division | pre-existing rows | 409.2 | 165.6 | 2.47× faster |
| integer operator.power | 1,024 elements, int64 | 2,438.8 | 986.3 | 2.47× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 755.5 | 305.5 | 2.47× faster |
| tan | 3 elements | 369.8 | 149.5 | 2.47× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 25,644.0 | 10,358.0 | 2.48× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 848.0 | 342.5 | 2.48× faster |
| vstack | 1,024 elements | 2,307.3 | 931.4 | 2.48× faster |
| linspace: dtype=int64 | 512 samples | 7,066.0 | 2,845.3 | 2.48× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 925.0 | 372.0 | 2.49× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 2,567.8 | 1,031.0 | 2.49× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 859.5 | 345.0 | 2.49× faster |
| arctan | 1,024 elements | 6,219.5 | 2,496.2 | 2.49× faster |
| sin | 3 elements | 366.8 | 147.1 | 2.49× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,424.0 | 571.0 | 2.49× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 4,454.5 | 1,785.5 | 2.49× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,441.5 | 577.0 | 2.50× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,952.0 | 1,181.5 | 2.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 922.5 | 368.5 | 2.50× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 736.5 | 293.5 | 2.51× faster |
| arcsin | 1,024 elements | 6,182.8 | 2,463.2 | 2.51× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,407.5 | 560.5 | 2.51× faster |
| greater equal | 3 elements | 423.8 | 168.6 | 2.51× faster |
| Output reuse: arctan | 512 × 3, float64 | 8,905.3 | 3,539.7 | 2.52× faster |
| divmod | 3 elements | 977.2 | 388.4 | 2.52× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 1,835.5 | 729.5 | 2.52× faster |
| unravel index | 3 elements | 793.1 | 315.2 | 2.52× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,440.5 | 572.0 | 2.52× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,370.0 | 544.0 | 2.52× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 23,724.0 | 9,419.0 | 2.52× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 21,154.0 | 8,387.5 | 2.52× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,398.0 | 554.0 | 2.52× faster |
| integer operator.remainder | 3 elements, int64 | 436.6 | 173.0 | 2.52× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,960.0 | 1,569.0 | 2.52× faster |
| log1p | 1,024 elements | 8,368.5 | 3,313.6 | 2.53× faster |
| Output reuse: right shift | 8 × 3, int64 | 820.9 | 324.8 | 2.53× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 8,190.5 | 3,238.0 | 2.53× faster |
| integer add | 3 elements, int64 | 391.6 | 154.7 | 2.53× faster |
| integer subtract | 3 elements, int64 | 392.5 | 155.0 | 2.53× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 924.5 | 365.0 | 2.53× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 18,662.5 | 7,365.0 | 2.53× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,516.5 | 1,781.0 | 2.54× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,039.0 | 1,196.0 | 2.54× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 858.5 | 337.5 | 2.54× faster |
| minimum | 3 elements | 407.6 | 160.2 | 2.54× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 22,747.0 | 8,938.0 | 2.54× faster |
| Arguments: stack dtype | 8 × 3, float64 | 2,152.4 | 845.2 | 2.55× faster |
| arccos | 3 elements | 359.3 | 141.0 | 2.55× faster |
| interp.unordered | 3 elements | 799.7 | 313.8 | 2.55× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,361.3 | 533.4 | 2.55× faster |
| integer multiply | 3 elements, int64 | 393.8 | 154.3 | 2.55× faster |
| operator.floordiv | 3 elements | 467.9 | 183.3 | 2.55× faster |
| maximum | 3 elements | 406.9 | 159.1 | 2.56× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,079.0 | 1,202.5 | 2.56× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,394.0 | 544.0 | 2.56× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,998.5 | 1,559.5 | 2.56× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,230.5 | 479.5 | 2.57× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 8,202.5 | 3,196.0 | 2.57× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 931.7 | 362.8 | 2.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,423.0 | 553.5 | 2.57× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,371.0 | 1,700.0 | 2.57× faster |
| logical and | 3 elements | 404.6 | 157.2 | 2.57× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,367.5 | 1,694.0 | 2.58× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 929.0 | 360.0 | 2.58× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,319.5 | 511.0 | 2.58× faster |
| integer operator.power | 3 elements, int64 | 414.0 | 160.3 | 2.58× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,360.5 | 1,688.0 | 2.58× faster |
| Output reuse: argmax | 512 × 3, float64 | 4,918.6 | 1,903.4 | 2.58× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,785.5 | 1,851.5 | 2.58× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,411.5 | 546.0 | 2.59× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 25,058.5 | 9,688.5 | 2.59× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,652.5 | 1,412.0 | 2.59× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,412.5 | 546.0 | 2.59× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 18,819.5 | 7,274.5 | 2.59× faster |
| Array protocol: reversed | 1,024 int64 elements | 26,508.4 | 10,239.4 | 2.59× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,886.5 | 1,499.0 | 2.59× faster |
| integer operator.greater equal | 3 elements, int64 | 418.8 | 161.5 | 2.59× faster |
| ceil | 3 elements | 384.4 | 148.2 | 2.59× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,364.5 | 1,682.0 | 2.59× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,402.0 | 540.0 | 2.60× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 18,088.0 | 6,960.5 | 2.60× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 4,438.5 | 1,705.5 | 2.60× faster |
| log2 | 1,024 elements | 7,384.4 | 2,836.4 | 2.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 947.0 | 363.5 | 2.61× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,635.5 | 2,162.0 | 2.61× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,108.0 | 1,575.5 | 2.61× faster |
| interp | 3 elements | 799.0 | 306.4 | 2.61× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,929.2 | 739.8 | 2.61× faster |
| Output reuse: left shift | 8 × 3, int64 | 828.2 | 317.5 | 2.61× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,326.5 | 508.5 | 2.61× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 23,942.5 | 9,158.0 | 2.61× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 703.5 | 269.0 | 2.62× faster |
| in-place right shift | 1,024 elements | 1,355.5 | 518.0 | 2.62× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,342.0 | 512.5 | 2.62× faster |
| reshape | 3 elements | 649.9 | 248.0 | 2.62× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 7,732.0 | 2,949.5 | 2.62× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 607.6 | 231.5 | 2.62× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,407.0 | 536.0 | 2.62× faster |
| floor | 3 elements | 387.2 | 147.4 | 2.63× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 25,325.0 | 9,639.0 | 2.63× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,442.5 | 2,070.5 | 2.63× faster |
| unique: return counts | 512 elements | 12,367.6 | 4,702.9 | 2.63× faster |
| integer operator.less | 3 elements, int64 | 421.6 | 160.3 | 2.63× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 7,744.5 | 2,943.5 | 2.63× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,457.5 | 1,693.5 | 2.63× faster |
| Arguments: tobytes order | 8 × 3, float64 | 395.5 | 150.2 | 2.63× faster |
| integer operator.equal | 3 elements, int64 | 421.3 | 159.9 | 2.63× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 745.0 | 282.5 | 2.64× faster |
| count nonzero | 3 elements | 272.5 | 103.2 | 2.64× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,425.5 | 1,675.5 | 2.64× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,213.5 | 1,594.5 | 2.64× faster |
| Output reuse: take | 512 × 3, float64 | 3,729.9 | 1,411.1 | 2.64× faster |
| integer operator.less equal | 3 elements, int64 | 423.5 | 160.2 | 2.64× faster |
| integer operator.greater | 3 elements, int64 | 422.6 | 159.7 | 2.65× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,429.5 | 2,049.0 | 2.65× faster |
| Output reuse: log2 | 512 × 3, float64 | 10,805.0 | 4,075.5 | 2.65× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,582.5 | 2,105.0 | 2.65× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 3,745.0 | 1,409.5 | 2.66× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 4,481.5 | 1,686.0 | 2.66× faster |
| operator.xor | 3 elements | 430.3 | 161.7 | 2.66× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 4,464.5 | 1,677.5 | 2.66× faster |
| Output reuse: arcsin | 512 × 3, float64 | 9,226.1 | 3,466.4 | 2.66× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,428.0 | 536.5 | 2.66× faster |
| round.decimals | 3 elements | 2,276.3 | 855.0 | 2.66× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 23,836.5 | 8,953.0 | 2.66× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,398.0 | 524.5 | 2.67× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,284.0 | 481.5 | 2.67× faster |
| operator.right shift | 3 elements | 425.0 | 159.2 | 2.67× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,559.0 | 2,081.0 | 2.67× faster |
| sign | 3 elements | 361.0 | 134.9 | 2.68× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,741.5 | 1,397.5 | 2.68× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,739.0 | 2,143.0 | 2.68× faster |
| Output reuse: log1p | 512 × 3, float64 | 12,834.3 | 4,792.4 | 2.68× faster |
| integer operator.bitwise or | 3 elements, int64 | 421.3 | 157.3 | 2.68× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 27,037.5 | 10,088.5 | 2.68× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 406.3 | 151.6 | 2.68× faster |
| around.decimals | 3 elements | 2,299.1 | 857.8 | 2.68× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,651.5 | 1,734.5 | 2.68× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,721.5 | 1,386.5 | 2.68× faster |
| invert | 3 elements | 350.9 | 130.7 | 2.68× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 946.5 | 352.5 | 2.69× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 19,098.5 | 7,109.0 | 2.69× faster |
| positive | 3 elements | 354.1 | 131.8 | 2.69× faster |
| bitwise invert | 3 elements | 351.5 | 130.7 | 2.69× faster |
| frombuffer.offset | 3 elements | 488.4 | 181.5 | 2.69× faster |
| bitwise not | 3 elements | 351.5 | 130.6 | 2.69× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,367.5 | 507.5 | 2.69× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,198.0 | 1,186.5 | 2.70× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,480.5 | 549.0 | 2.70× faster |
| integer operator.bitwise and | 3 elements, int64 | 425.2 | 157.6 | 2.70× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,407.5 | 521.5 | 2.70× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,206.0 | 1,185.5 | 2.70× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,292.5 | 1,217.0 | 2.71× faster |
| frombuffer.offset | 1,024 elements | 488.8 | 180.5 | 2.71× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,302.5 | 480.0 | 2.71× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,764.5 | 1,386.0 | 2.72× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,635.5 | 1,706.0 | 2.72× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 3,770.5 | 1,385.0 | 2.72× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,600.5 | 2,056.0 | 2.72× faster |
| diff | 1,024 elements | 2,328.6 | 853.3 | 2.73× faster |
| integer positive | 3 elements, int64 | 361.6 | 132.5 | 2.73× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,455.5 | 533.0 | 2.73× faster |
| Output reuse: hypot | 8 × 3, float64 | 905.2 | 331.3 | 2.73× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,475.5 | 536.0 | 2.75× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,470.0 | 534.0 | 2.75× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 3,836.0 | 1,393.0 | 2.75× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 882.5 | 320.0 | 2.76× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,379.5 | 1,224.0 | 2.76× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,437.5 | 520.5 | 2.76× faster |
| isneginf | 1,024 elements | 1,692.6 | 612.4 | 2.76× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,336.5 | 1,206.0 | 2.77× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,314.5 | 475.0 | 2.77× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 13,002.5 | 4,690.5 | 2.77× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,466.5 | 528.5 | 2.77× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 3,835.0 | 1,379.5 | 2.78× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 609.9 | 219.3 | 2.78× faster |
| diag | 3 elements | 972.7 | 349.5 | 2.78× faster |
| logical not | 3 elements | 363.5 | 130.6 | 2.78× faster |
| matmul | 1,024 elements | 937.7 | 336.6 | 2.79× faster |
| arccos | 1,024 elements | 6,407.4 | 2,297.6 | 2.79× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 19,102.5 | 6,847.0 | 2.79× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,414.5 | 2,295.5 | 2.79× faster |
| integer absolute | 3 elements, int64 | 353.3 | 126.3 | 2.80× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,154.5 | 412.5 | 2.80× faster |
| integer minimum | 3 elements, int64 | 400.3 | 142.9 | 2.80× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,354.5 | 483.5 | 2.80× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,359.5 | 485.0 | 2.80× faster |
| Arguments: index range | 512 × 3, float64 | 26,834.7 | 9,546.5 | 2.81× faster |
| Arguments: diff order axis | 512 × 3, float64 | 9,041.1 | 3,214.4 | 2.81× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 728.5 | 259.0 | 2.81× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 758.5 | 269.5 | 2.81× faster |
| column stack | 3 elements | 1,603.1 | 569.4 | 2.82× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 2,023.0 | 718.5 | 2.82× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,505.5 | 534.5 | 2.82× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 5,613.5 | 1,987.5 | 2.82× faster |
| integer maximum | 3 elements, int64 | 399.3 | 141.0 | 2.83× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,447.0 | 2,276.0 | 2.83× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 5,696.0 | 2,007.0 | 2.84× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 5,668.0 | 1,997.0 | 2.84× faster |
| Array protocol: iter | 1,024 int64 elements | 28,716.6 | 10,117.0 | 2.84× faster |
| integer abs | 3 elements, int64 | 357.6 | 125.9 | 2.84× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 4,197.5 | 1,477.0 | 2.84× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,522.5 | 1,591.0 | 2.84× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,386.0 | 487.5 | 2.84× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,613.0 | 2,326.0 | 2.84× faster |
| integer operator.not equal | 3 elements, int64 | 454.1 | 159.7 | 2.84× faster |
| Output reuse: arccos | 512 × 3, float64 | 9,539.2 | 3,344.9 | 2.85× faster |
| sort | 3 elements, non-monotonic | 798.0 | 279.6 | 2.85× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,497.5 | 1,223.0 | 2.86× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 5,675.5 | 1,981.5 | 2.86× faster |
| integer operator.add | 3 elements, int64 | 424.9 | 148.0 | 2.87× faster |
| fliplr | 1,024 elements | 359.3 | 124.9 | 2.88× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,653.0 | 2,310.0 | 2.88× faster |
| integer negative | 3 elements, int64 | 381.3 | 132.3 | 2.88× faster |
| integer operator.multiply | 3 elements, int64 | 424.4 | 147.2 | 2.88× faster |
| integer operator.subtract | 3 elements, int64 | 423.7 | 146.9 | 2.88× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,485.5 | 1,901.0 | 2.89× faster |
| dot | 1,024 elements | 673.1 | 233.2 | 2.89× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,544.5 | 533.1 | 2.90× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,559.0 | 1,227.0 | 2.90× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,435.0 | 1,870.5 | 2.91× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,577.2 | 542.2 | 2.91× faster |
| variable-count repeat | 512 elements, int64, contiguous | 14,996.0 | 5,150.0 | 2.91× faster |
| Arguments: unique equal nan | 512 elements | 10,991.7 | 3,774.8 | 2.91× faster |
| in-place bitwise xor | 1,024 elements | 1,239.0 | 425.0 | 2.92× faster |
| variable-count repeat | 512 elements, int64, reversed | 15,744.0 | 5,394.5 | 2.92× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 13,141.0 | 4,501.0 | 2.92× faster |
| integer divide | 3 elements, int64 | 858.1 | 293.9 | 2.92× faster |
| sqrt | 3 elements | 351.7 | 120.4 | 2.92× faster |
| Output reuse: isposinf | 512 × 3, float64 | 2,619.9 | 896.7 | 2.92× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,475.0 | 1,189.0 | 2.92× faster |
| fliplr | 3 elements | 361.8 | 123.7 | 2.92× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,504.0 | 1,880.0 | 2.93× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 2,154.8 | 734.6 | 2.93× faster |
| integer true divide | 3 elements, int64 | 857.6 | 292.2 | 2.93× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 870.5 | 296.5 | 2.94× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,574.3 | 535.9 | 2.94× faster |
| Arguments: stack axis | 8 × 3, float64 | 2,218.3 | 751.6 | 2.95× faster |
| in-place left shift | 1,024 elements | 1,257.5 | 426.0 | 2.95× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,521.5 | 514.0 | 2.96× faster |
| flatnonzero | 3 elements | 880.3 | 297.1 | 2.96× faster |
| vector norm: ord=0, axis=0 | 512 elements | 3,420.5 | 1,153.3 | 2.97× faster |
| operator.left shift | 3 elements | 468.3 | 157.7 | 2.97× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,379.5 | 464.5 | 2.97× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 1,398.5 | 470.5 | 2.97× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,451.0 | 488.0 | 2.97× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,450.0 | 487.5 | 2.97× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 12,898.3 | 4,333.5 | 2.98× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,531.5 | 514.5 | 2.98× faster |
| in-place mod | 3 elements | 955.5 | 320.5 | 2.98× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,381.5 | 462.5 | 2.99× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 5,486.8 | 1,836.7 | 2.99× faster |
| broadcast arrays | 3 elements | 1,092.7 | 363.9 | 3.00× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,542.0 | 2,178.5 | 3.00× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 2,207.6 | 734.8 | 3.00× faster |
| 2D vector absolute value | pre-existing rows | 358.2 | 119.2 | 3.01× faster |
| array equiv | 3 elements | 1,499.0 | 497.6 | 3.01× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,612.0 | 2,190.5 | 3.02× faster |
| ones | 1,024 elements | 1,141.3 | 378.0 | 3.02× faster |
| broadcast arrays | 1,024 elements | 1,090.4 | 361.0 | 3.02× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 5,001.5 | 1,655.0 | 3.02× faster |
| diag | 32 elements | 1,334.8 | 441.6 | 3.02× faster |
| distance | 1,024 elements | 2,408.9 | 796.9 | 3.02× faster |
| inner | 1,024 elements | 870.0 | 287.7 | 3.02× faster |
| vstack | 3 elements | 1,827.6 | 604.3 | 3.02× faster |
| argmin | 1,024 elements | 1,128.6 | 372.8 | 3.03× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 8,091.5 | 2,672.5 | 3.03× faster |
| abs | 3 elements | 363.9 | 119.9 | 3.04× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,885.0 | 621.0 | 3.04× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,928.3 | 635.2 | 3.04× faster |
| absolute | 3 elements | 364.4 | 119.9 | 3.04× faster |
| expm1 | 1,024 elements | 7,441.6 | 2,447.1 | 3.04× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 5,018.0 | 1,650.0 | 3.04× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,395.0 | 458.5 | 3.04× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,426.0 | 468.0 | 3.05× faster |
| 3D vector absolute value | pre-existing rows | 364.3 | 119.5 | 3.05× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,670.5 | 1,531.0 | 3.05× faster |
| ptp | 1,024 elements | 2,418.3 | 791.6 | 3.05× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 21,603.5 | 7,066.0 | 3.06× faster |
| bool | scalar 1,024 | 256.3 | 83.4 | 3.07× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,777.0 | 1,553.5 | 3.07× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 4,974.0 | 1,614.5 | 3.08× faster |
| sum method: out | 8 × 4 × 3, float64 | 1,825.1 | 592.0 | 3.08× faster |
| operator.matmul | 1,024 elements | 910.1 | 295.1 | 3.08× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 21,482.0 | 6,963.5 | 3.08× faster |
| linspace: endpoint=False | 512 samples | 4,763.8 | 1,542.5 | 3.09× faster |
| variable-count repeat | 512 elements, float64, reversed | 15,779.5 | 5,100.0 | 3.09× faster |
| bool | scalar 3 | 256.3 | 82.8 | 3.10× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,885.0 | 1,247.0 | 3.12× faster |
| variable-count repeat | 512 elements, float64, contiguous | 15,098.5 | 4,844.5 | 3.12× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,459.5 | 468.0 | 3.12× faster |
| diff | 3 elements | 1,655.9 | 530.7 | 3.12× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,984.0 | 1,271.0 | 3.13× faster |
| linspace: dtype=bool | 512 samples | 6,274.0 | 2,001.4 | 3.13× faster |
| eye | 2 × 2 | 1,042.6 | 332.5 | 3.14× faster |
| Output reuse: stack | 8 × 3, float64 | 2,280.8 | 727.1 | 3.14× faster |
| Output reuse: ptp | 8 × 3, float64 | 3,191.6 | 1,015.7 | 3.14× faster |
| stack | 1,024 elements | 2,667.3 | 848.6 | 3.14× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,056.5 | 1,288.5 | 3.15× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 1,322.2 | 419.7 | 3.15× faster |
| array equal | 3 elements | 1,267.3 | 401.7 | 3.15× faster |
| integer operator.invert | 3 elements, int64 | 391.4 | 123.8 | 3.16× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,453.5 | 459.5 | 3.16× faster |
| negative | 3 elements | 387.2 | 122.4 | 3.16× faster |
| all | 1,024 elements | 2,037.6 | 644.0 | 3.16× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,364.0 | 429.0 | 3.18× faster |
| integer operator.positive | 3 elements, int64 | 394.9 | 124.2 | 3.18× faster |
| Array method: prod | 3 elements | 672.8 | 211.6 | 3.18× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,451.5 | 456.5 | 3.18× faster |
| Output reuse: argmin | 8 × 3, float64 | 913.9 | 287.4 | 3.18× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,553.1 | 487.2 | 3.19× faster |
| integer operator.negative | 3 elements, int64 | 399.6 | 125.3 | 3.19× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,969.5 | 1,240.0 | 3.20× faster |
| 3D vector unary plus | pre-existing rows | 400.0 | 124.8 | 3.21× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,367.0 | 426.5 | 3.21× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,147.0 | 1,293.5 | 3.21× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,043.5 | 1,570.0 | 3.21× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 365.2 | 113.6 | 3.21× faster |
| ones like | 1,024 elements | 1,342.3 | 417.4 | 3.22× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,404.0 | 436.5 | 3.22× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,773.5 | 1,483.5 | 3.22× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,205.0 | 1,617.0 | 3.22× faster |
| integer operator.true divide | 3 elements, int64 | 905.0 | 281.1 | 3.22× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,596.5 | 1,422.0 | 3.23× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 11,748.0 | 3,627.5 | 3.24× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,586.5 | 1,415.0 | 3.24× faster |
| in-place floor divide | 3 elements | 1,034.5 | 319.0 | 3.24× faster |
| full | 1,024 elements | 968.6 | 298.5 | 3.24× faster |
| Output reuse: argmax | 8 × 3, float64 | 921.6 | 283.6 | 3.25× faster |
| moveaxis | 1 × 3 | 2,077.1 | 638.3 | 3.25× faster |
| cumsum | 1,024 elements | 3,803.6 | 1,167.6 | 3.26× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 11,669.0 | 3,581.0 | 3.26× faster |
| isposinf | 1,024 elements | 2,138.4 | 655.0 | 3.26× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 6,996.6 | 2,142.9 | 3.27× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,360.5 | 416.0 | 3.27× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,574.5 | 1,397.0 | 3.27× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 12,715.5 | 3,882.5 | 3.28× faster |
| Arguments: clip bounds | 512 × 3, float64 | 2,683.6 | 818.2 | 3.28× faster |
| linspace: dtype=float64 | 512 samples | 5,678.3 | 1,730.5 | 3.28× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,978.9 | 602.7 | 3.28× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 2,974.7 | 905.9 | 3.28× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,621.5 | 1,407.0 | 3.28× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,607.5 | 1,402.0 | 3.29× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 871.0 | 265.0 | 3.29× faster |
| Output reuse: clip | 8 × 3, float64 | 1,933.3 | 587.3 | 3.29× faster |
| Arguments: reshape copy | 8 × 3, float64 | 1,130.7 | 343.2 | 3.29× faster |
| squared length | 1,024 elements | 759.2 | 230.2 | 3.30× faster |
| log10 | 1,024 elements | 9,339.1 | 2,825.6 | 3.31× faster |
| trace | 32 × 32 | 1,023.6 | 309.2 | 3.31× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 12,667.5 | 3,824.5 | 3.31× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,651.5 | 1,704.0 | 3.32× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,924.0 | 1,181.5 | 3.32× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,068.5 | 1,224.5 | 3.32× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,628.5 | 1,393.0 | 3.32× faster |
| moveaxis | 16 × 64 | 2,113.2 | 635.2 | 3.33× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,574.0 | 1,674.5 | 3.33× faster |
| integer operator.absolute | 3 elements, int64 | 399.3 | 119.9 | 3.33× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,645.5 | 1,694.5 | 3.33× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 3,039.0 | 912.0 | 3.33× faster |
| 2D vector unary plus | pre-existing rows | 415.9 | 124.8 | 3.33× faster |
| integer positive | 1,024 elements, int64 | 636.5 | 190.7 | 3.34× faster |
| sin out | 512 elements | 4,015.9 | 1,202.6 | 3.34× faster |
| full like | 1,024 elements | 1,136.0 | 339.7 | 3.34× faster |
| Output reuse: log10 | 512 × 3, float64 | 13,622.9 | 4,071.3 | 3.35× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,654.0 | 1,389.5 | 3.35× faster |
| ix  | 1,024 elements | 1,870.3 | 558.1 | 3.35× faster |
| Output reuse: expm1 | 512 × 3, float64 | 11,584.9 | 3,454.6 | 3.35× faster |
| nanmin | 1,024 elements, finite/NaN | 2,728.7 | 812.7 | 3.36× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 12,599.0 | 3,749.0 | 3.36× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 12,058.0 | 3,582.0 | 3.37× faster |
| Output reuse: positive | 512 × 3, float64 | 1,009.0 | 299.7 | 3.37× faster |
| in-place bitwise or | 1,024 elements | 1,231.0 | 365.5 | 3.37× faster |
| nanmax | 1,024 elements, finite/NaN | 2,742.2 | 813.8 | 3.37× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,723.5 | 1,697.0 | 3.37× faster |
| Array protocol: contains | 1,024 int64 elements | 1,928.8 | 570.6 | 3.38× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,664.0 | 1,379.5 | 3.38× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,139.5 | 1,222.5 | 3.39× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 11,865.0 | 3,500.5 | 3.39× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,588.5 | 1,351.0 | 3.40× faster |
| take | 3 elements | 842.2 | 247.7 | 3.40× faster |
| Output reuse: maximum | 8 × 3, float64 | 751.7 | 220.9 | 3.40× faster |
| Output reuse: degrees | 512 × 3, float64 | 2,407.4 | 707.4 | 3.40× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 21,082.0 | 6,185.5 | 3.41× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 11,732.5 | 3,440.0 | 3.41× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 11,774.5 | 3,452.0 | 3.41× faster |
| eye | 32 × 32 | 1,499.9 | 439.4 | 3.41× faster |
| Output reuse: minimum | 8 × 3, float64 | 752.1 | 220.1 | 3.42× faster |
| Output reuse: not equal | 8 × 3, float64 | 732.3 | 213.9 | 3.42× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 12,741.0 | 3,719.5 | 3.43× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 12,018.0 | 3,508.0 | 3.43× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,768.5 | 1,681.0 | 3.43× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 11,088.0 | 3,230.5 | 3.43× faster |
| Arguments: searchsorted right | 512 elements | 1,031.8 | 300.5 | 3.43× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 27,668.0 | 8,055.0 | 3.43× faster |
| trace | 1 × 3 | 997.6 | 290.4 | 3.44× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 11,806.5 | 3,418.0 | 3.45× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 3,749.4 | 1,085.2 | 3.46× faster |
| Arguments: clip aliases | 512 × 3, float64 | 3,188.3 | 922.7 | 3.46× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,411.0 | 408.0 | 3.46× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 19,971.5 | 5,770.0 | 3.46× faster |
| Array method: sum | 1,024 elements | 843.5 | 243.3 | 3.47× faster |
| rollaxis | 1 × 3 | 611.6 | 176.3 | 3.47× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 3,683.4 | 1,060.6 | 3.47× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,439.0 | 414.0 | 3.48× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 19,700.0 | 5,662.5 | 3.48× faster |
| rollaxis | 16 × 64 | 615.1 | 176.6 | 3.48× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 22,041.5 | 6,321.5 | 3.49× faster |
| Output reuse: less | 8 × 3, float64 | 724.6 | 207.7 | 3.49× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 11,171.0 | 3,198.5 | 3.49× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 21,538.0 | 6,163.5 | 3.49× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,397.0 | 399.0 | 3.50× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 3,241.9 | 924.2 | 3.51× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,495.0 | 426.0 | 3.51× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 747.2 | 212.9 | 3.51× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 10,988.0 | 3,130.0 | 3.51× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 11,108.5 | 3,162.5 | 3.51× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 13,725.0 | 3,904.5 | 3.52× faster |
| in-place bitwise and | 1,024 elements | 1,266.5 | 360.0 | 3.52× faster |
| sin | 1,024 elements | 6,855.3 | 1,945.9 | 3.52× faster |
| cross | 1,024 × 3 | 22,818.0 | 6,445.2 | 3.54× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 6,217.4 | 1,755.9 | 3.54× faster |
| where(condition): 2d | 512 × 2 | 5,533.4 | 1,562.4 | 3.54× faster |
| intp | scalar 3 | 290.7 | 82.0 | 3.55× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,314.5 | 370.5 | 3.55× faster |
| Arguments: index range | 8 × 3, float64 | 2,154.5 | 606.9 | 3.55× faster |
| Output reuse: fmax | 8 × 3, float64 | 750.5 | 211.2 | 3.55× faster |
| hstack | 1,024 elements | 1,929.8 | 543.0 | 3.55× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 2,541.8 | 714.4 | 3.56× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 757.1 | 212.7 | 3.56× faster |
| Output reuse: greater equal | 8 × 3, float64 | 740.2 | 207.7 | 3.56× faster |
| Output reuse: cos | 512 × 3, float64 | 10,661.4 | 2,989.0 | 3.57× faster |
| ix  | 3 elements | 1,850.6 | 517.6 | 3.58× faster |
| intp | scalar 1,024 | 291.4 | 81.5 | 3.58× faster |
| Output reuse: fmin | 8 × 3, float64 | 750.6 | 209.8 | 3.58× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 6,480.0 | 1,811.0 | 3.58× faster |
| int64 | scalar 1,024 | 290.3 | 81.1 | 3.58× faster |
| integer operator.positive | 1,024 elements, int64 | 669.3 | 186.8 | 3.58× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 6,454.5 | 1,800.5 | 3.58× faster |
| Output reuse: sin | 512 × 3, float64 | 10,375.4 | 2,884.5 | 3.60× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 1,972.9 | 547.1 | 3.61× faster |
| int64 | scalar 3 | 290.3 | 80.4 | 3.61× faster |
| Array method: any | 3 elements | 1,168.5 | 323.4 | 3.61× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 14,032.0 | 3,882.5 | 3.61× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,394.0 | 385.5 | 3.62× faster |
| Array method: min | 3 elements | 590.2 | 163.2 | 3.62× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 11,590.5 | 3,196.5 | 3.63× faster |
| Output reuse: tan | 512 × 3, float64 | 11,166.8 | 3,071.7 | 3.64× faster |
| Output reuse: greater | 8 × 3, float64 | 756.2 | 207.5 | 3.64× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 761.3 | 208.4 | 3.65× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,446.0 | 395.5 | 3.66× faster |
| linspace: retstep=True | 512 samples | 5,265.8 | 1,439.8 | 3.66× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,196.5 | 327.0 | 3.66× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 13,853.0 | 3,784.0 | 3.66× faster |
| Output reuse: copysign | 512 × 3, float64 | 1,980.6 | 539.3 | 3.67× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 11,709.0 | 3,180.0 | 3.68× faster |
| outer | 1,024 elements | 11,444.7 | 3,099.7 | 3.69× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 21,899.5 | 5,911.5 | 3.70× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,723.0 | 1,273.5 | 3.71× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 13,050.5 | 3,516.5 | 3.71× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 13,718.5 | 3,695.0 | 3.71× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,654.5 | 1,252.0 | 3.72× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,199.0 | 322.0 | 3.72× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 13,092.0 | 3,514.0 | 3.73× faster |
| 3D vector negation | pre-existing rows | 427.9 | 114.5 | 3.74× faster |
| cos | 1,024 elements | 7,648.2 | 2,040.3 | 3.75× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 10,999.0 | 2,931.0 | 3.75× faster |
| ravel multi index | 3 elements | 982.9 | 261.9 | 3.75× faster |
| Output reuse: equal | 8 × 3, float64 | 729.2 | 194.0 | 3.76× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 26,305.3 | 6,988.8 | 3.76× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 3,787.5 | 1,004.7 | 3.77× faster |
| 2D vector negation | pre-existing rows | 432.1 | 114.4 | 3.78× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,640.5 | 1,228.0 | 3.78× faster |
| in-place power | 3 elements | 522.5 | 138.0 | 3.79× faster |
| Array protocol: iter | 3 int64 elements | 571.3 | 150.8 | 3.79× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,930.5 | 1,033.5 | 3.80× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 13,059.5 | 3,425.0 | 3.81× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 3,767.2 | 987.1 | 3.82× faster |
| stack | 3 elements | 1,866.1 | 487.0 | 3.83× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 4,974.5 | 1,297.5 | 3.83× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,295.0 | 598.5 | 3.83× faster |
| expand dims | 3 elements | 1,260.1 | 328.5 | 3.84× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 13,217.5 | 3,443.0 | 3.84× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,420.5 | 370.0 | 3.84× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,665.5 | 431.5 | 3.86× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,747.5 | 1,229.5 | 3.86× faster |
| Output reuse: copysign | 8 × 3, float64 | 729.6 | 188.4 | 3.87× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 4,036.0 | 1,041.0 | 3.88× faster |
| Array method: max | 3 elements | 622.7 | 160.3 | 3.88× faster |
| expand dims | 1,024 elements | 1,275.7 | 327.3 | 3.90× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 11,124.5 | 2,841.0 | 3.92× faster |
| degrees | 1,024 elements | 1,764.3 | 449.9 | 3.92× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,186.5 | 1,066.5 | 3.93× faster |
| argwhere | 1,024 elements | 5,392.1 | 1,372.5 | 3.93× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 5,145.0 | 1,309.5 | 3.93× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 9,820.0 | 2,495.2 | 3.94× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,251.0 | 1,078.5 | 3.94× faster |
| Arguments: prod dtype | 8 × 3, float64 | 2,206.9 | 558.4 | 3.95× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 6,803.0 | 1,715.0 | 3.97× faster |
| Output reuse: less equal | 8 × 3, float64 | 739.5 | 186.2 | 3.97× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,194.0 | 552.0 | 3.97× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 1,616.5 | 406.5 | 3.98× faster |
| tan | 1,024 elements | 8,189.7 | 2,057.1 | 3.98× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,321.0 | 581.0 | 3.99× faster |
| identity | 2 × 2 | 1,422.6 | 355.2 | 4.01× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,878.0 | 1,467.0 | 4.01× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,730.5 | 431.5 | 4.01× faster |
| rad2deg | 1,024 elements | 1,792.2 | 445.0 | 4.03× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,887.5 | 1,456.5 | 4.04× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,496.0 | 370.0 | 4.04× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 2,270.0 | 561.0 | 4.05× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,743.5 | 1,416.5 | 4.05× faster |
| unique: return index | 512 elements | 14,353.6 | 3,517.2 | 4.08× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,486.5 | 608.5 | 4.09× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,509.0 | 614.0 | 4.09× faster |
| Arguments: index tuple | 512 × 3, float64 | 1,663.2 | 406.9 | 4.09× faster |
| full like | 3 elements | 868.9 | 212.4 | 4.09× faster |
| Output reuse: sum | 512 × 3, float64 | 8,967.3 | 2,191.0 | 4.09× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,081.5 | 1,485.5 | 4.09× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 900.5 | 219.9 | 4.10× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,535.0 | 618.5 | 4.10× faster |
| identity | 32 × 32 | 1,891.8 | 461.3 | 4.10× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,287.0 | 1,289.0 | 4.10× faster |
| 2D vector addition | indexed row, tuple as left operand | 914.5 | 222.9 | 4.10× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,442.5 | 592.5 | 4.12× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,257.0 | 304.5 | 4.13× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,505.0 | 606.5 | 4.13× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,710.0 | 655.5 | 4.13× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,410.5 | 581.5 | 4.15× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 13,180.8 | 3,174.9 | 4.15× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 928.4 | 223.4 | 4.16× faster |
| repeat | 3 elements | 828.8 | 199.2 | 4.16× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 1,175.5 | 282.5 | 4.16× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 2,287.0 | 549.5 | 4.16× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 939.7 | 225.7 | 4.16× faster |
| Arguments: searchsorted right | 8 elements | 996.9 | 239.1 | 4.17× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,176.5 | 1,241.0 | 4.17× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,575.0 | 617.0 | 4.17× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,474.0 | 592.0 | 4.18× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,544.0 | 608.5 | 4.18× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,575.5 | 615.0 | 4.19× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,461.5 | 587.5 | 4.19× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 2,986.5 | 712.8 | 4.19× faster |
| broadcast shapes | 1,024 elements | 1,146.4 | 273.5 | 4.19× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,369.5 | 565.0 | 4.19× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,217.0 | 528.5 | 4.19× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,410.0 | 574.0 | 4.20× faster |
| Output reuse: radians | 512 × 3, float64 | 2,401.1 | 571.8 | 4.20× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,719.5 | 647.5 | 4.20× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,450.0 | 583.0 | 4.20× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,401.0 | 571.0 | 4.20× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,463.5 | 585.5 | 4.21× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,279.5 | 541.5 | 4.21× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 5,490.5 | 1,304.0 | 4.21× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,348.0 | 557.0 | 4.22× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 938.5 | 222.6 | 4.22× faster |
| Arguments: index tuple | 8 × 3, float64 | 1,721.5 | 408.1 | 4.22× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,526.5 | 597.5 | 4.23× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,516.0 | 594.0 | 4.24× faster |
| broadcast shapes | 3 elements | 1,160.4 | 273.9 | 4.24× faster |
| 2D vector addition | indexed row, tuple as right operand | 936.4 | 220.8 | 4.24× faster |
| 3D vector addition | indexed row, tuple as left operand | 957.3 | 225.5 | 4.25× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,552.0 | 600.5 | 4.25× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,464.0 | 579.5 | 4.25× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 945.4 | 221.7 | 4.26× faster |
| full | 3 elements | 704.6 | 165.0 | 4.27× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 5,532.0 | 1,295.0 | 4.27× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,284.5 | 534.5 | 4.27× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,333.0 | 311.5 | 4.28× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,450.0 | 572.5 | 4.28× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,394.0 | 559.0 | 4.28× faster |
| clip | 1,024 elements | 2,481.7 | 578.6 | 4.29× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,383.0 | 555.5 | 4.29× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 940.5 | 219.0 | 4.29× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,343.0 | 545.5 | 4.30× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,465.5 | 573.5 | 4.30× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,426.0 | 564.0 | 4.30× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 5,173.5 | 1,202.0 | 4.30× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 5,470.0 | 1,270.0 | 4.31× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,508.5 | 581.5 | 4.31× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 2,304.0 | 534.0 | 4.31× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,280.5 | 528.5 | 4.32× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 950.9 | 220.1 | 4.32× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,574.0 | 595.0 | 4.33× faster |
| Arguments: full like shape | 8 × 3, float64 | 1,257.4 | 290.4 | 4.33× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,572.0 | 593.5 | 4.33× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,486.5 | 573.0 | 4.34× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,365.0 | 314.5 | 4.34× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,632.0 | 606.0 | 4.34× faster |
| amax | 1,024 elements | 1,524.1 | 350.7 | 4.35× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 981.4 | 225.6 | 4.35× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,643.5 | 607.5 | 4.35× faster |
| meshgrid | two 32-element vectors | 11,702.0 | 2,688.7 | 4.35× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 935.5 | 214.6 | 4.36× faster |
| amin | 1,024 elements | 1,526.7 | 349.9 | 4.36× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 2,642.0 | 605.5 | 4.36× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,493.0 | 571.0 | 4.37× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,503.5 | 573.0 | 4.37× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,365.0 | 541.0 | 4.37× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,546.5 | 582.5 | 4.37× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 25,113.0 | 5,743.5 | 4.37× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,228.5 | 509.5 | 4.37× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,398.0 | 547.5 | 4.38× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,671.5 | 609.5 | 4.38× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 6,347.5 | 1,447.5 | 4.39× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,579.5 | 587.5 | 4.39× faster |
| Array method: any | 1,024 elements | 1,424.0 | 324.3 | 4.39× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,411.5 | 549.0 | 4.39× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,368.0 | 539.0 | 4.39× faster |
| 3D vector addition | indexed row, tuple as right operand | 979.3 | 222.8 | 4.40× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,434.0 | 553.0 | 4.40× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,241.5 | 508.5 | 4.41× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 968.1 | 219.4 | 4.41× faster |
| Arguments: index memoryview | 512 × 3, float64 | 7,558.9 | 1,711.7 | 4.42× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 978.3 | 221.5 | 4.42× faster |
| positive | 1,024 elements | 852.8 | 192.9 | 4.42× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 5,331.0 | 1,205.5 | 4.42× faster |
| broadcast to | 3 elements | 2,065.6 | 466.7 | 4.43× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,823.0 | 1,089.0 | 4.43× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 985.3 | 222.0 | 4.44× faster |
| broadcast to | 1,024 elements | 2,072.2 | 466.3 | 4.44× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,462.0 | 554.0 | 4.44× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,836.3 | 413.1 | 4.45× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 963.0 | 216.6 | 4.45× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 6,056.0 | 1,361.0 | 4.45× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 2,714.5 | 609.5 | 4.45× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,443.5 | 547.0 | 4.47× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,845.9 | 412.9 | 4.47× faster |
| linalg.det | 32 × 32 | 9,750.2 | 2,180.8 | 4.47× faster |
| vecdot | 3 elements | 703.7 | 157.1 | 4.48× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,643.0 | 590.0 | 4.48× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,548.0 | 568.5 | 4.48× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 5,251.0 | 1,169.0 | 4.49× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 2,395.0 | 531.5 | 4.51× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,698.0 | 1,041.5 | 4.51× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 28,932.5 | 6,408.0 | 4.52× faster |
| Arguments: ones like shape | 8 × 3, float64 | 1,279.4 | 283.1 | 4.52× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,526.5 | 558.0 | 4.53× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 5,617.0 | 1,239.0 | 4.53× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 28,904.5 | 6,353.0 | 4.55× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,411.5 | 530.0 | 4.55× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,496.0 | 548.5 | 4.55× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,456.5 | 539.0 | 4.56× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,392.0 | 524.5 | 4.56× faster |
| interp.unordered | 1,024 elements | 61,283.7 | 13,431.2 | 4.56× faster |
| determinant | 32 × 32 | 9,690.6 | 2,123.7 | 4.56× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,385.5 | 522.5 | 4.57× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 2,956.3 | 647.2 | 4.57× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,663.5 | 582.0 | 4.58× faster |
| ravel multi index | 1,024 elements | 5,785.6 | 1,264.0 | 4.58× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 977.5 | 213.5 | 4.58× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,710.5 | 591.0 | 4.59× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,568.5 | 560.0 | 4.59× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,470.0 | 538.5 | 4.59× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 2,911.7 | 634.6 | 4.59× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 3,530.6 | 768.9 | 4.59× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,468.5 | 537.5 | 4.59× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 5,287.0 | 1,150.5 | 4.60× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,291.0 | 498.0 | 4.60× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 2,655.5 | 577.0 | 4.60× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,356.5 | 512.0 | 4.60× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 3,448.0 | 749.1 | 4.60× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 5,352.0 | 1,160.5 | 4.61× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,494.0 | 540.0 | 4.62× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,544.5 | 550.5 | 4.62× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 2,517.0 | 544.5 | 4.62× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,529.5 | 546.5 | 4.63× faster |
| fabs | 1,024 elements | 1,769.8 | 381.9 | 4.63× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,584.5 | 557.5 | 4.64× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,565.0 | 553.0 | 4.64× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,795.7 | 386.6 | 4.64× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 9,994.5 | 2,150.9 | 4.65× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,579.0 | 555.0 | 4.65× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,539.0 | 546.0 | 4.65× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,575.0 | 553.5 | 4.65× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,788.1 | 599.0 | 4.65× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 3,063.5 | 657.0 | 4.66× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,593.5 | 556.0 | 4.66× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,584.5 | 554.0 | 4.67× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 9,585.1 | 2,054.0 | 4.67× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 5,214.5 | 1,117.0 | 4.67× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,370.0 | 507.5 | 4.67× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 930.0 | 199.0 | 4.67× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,390.5 | 511.5 | 4.67× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,507.5 | 536.0 | 4.68× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,655.0 | 567.5 | 4.68× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,513.0 | 536.5 | 4.68× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,498.0 | 533.0 | 4.69× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,452.5 | 523.0 | 4.69× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,404.0 | 512.0 | 4.70× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,705.0 | 576.0 | 4.70× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,432.5 | 517.0 | 4.71× faster |
| outer | 3 elements | 1,690.9 | 359.2 | 4.71× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,528.5 | 537.0 | 4.71× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 5,653.5 | 1,200.0 | 4.71× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,565.0 | 544.0 | 4.72× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,496.5 | 529.0 | 4.72× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,530.5 | 534.5 | 4.73× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 6,478.0 | 1,368.0 | 4.74× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,412.0 | 509.0 | 4.74× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 5,305.5 | 1,119.5 | 4.74× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 5,545.5 | 1,169.0 | 4.74× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 3,069.5 | 646.0 | 4.75× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,366.0 | 497.0 | 4.76× faster |
| Output reuse: std | 512 × 3, float64 | 30,100.8 | 6,313.7 | 4.77× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 5,172.0 | 1,084.0 | 4.77× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 2,514.5 | 526.5 | 4.78× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,507.5 | 524.5 | 4.78× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,413.0 | 504.5 | 4.78× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 5,540.5 | 1,158.0 | 4.78× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,444.5 | 510.5 | 4.79× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,551.0 | 532.5 | 4.79× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,454.5 | 512.0 | 4.79× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 5,653.0 | 1,177.0 | 4.80× faster |
| Output reuse: var | 512 × 3, float64 | 29,022.5 | 6,039.4 | 4.81× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,405.5 | 500.5 | 4.81× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,622.5 | 545.5 | 4.81× faster |
| Arguments: array split axis | 512 × 3, float64 | 5,421.4 | 1,127.1 | 4.81× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,428.0 | 503.5 | 4.82× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,368.5 | 491.0 | 4.82× faster |
| Arguments: array split axis | 8 × 3, float64 | 5,374.8 | 1,112.8 | 4.83× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,513.0 | 519.0 | 4.84× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,418.5 | 498.5 | 4.85× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,344.0 | 277.0 | 4.85× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,423.5 | 499.0 | 4.86× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,023.5 | 1,032.5 | 4.87× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 5,082.5 | 1,044.5 | 4.87× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,620.0 | 537.5 | 4.87× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 4,983.0 | 1,021.0 | 4.88× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 5,472.0 | 1,120.5 | 4.88× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,642.5 | 540.5 | 4.89× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,327.0 | 474.5 | 4.90× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 939.5 | 191.5 | 4.91× faster |
| Arguments: diff order axis | 8 × 3, float64 | 3,996.2 | 814.2 | 4.91× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,201.5 | 244.0 | 4.92× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 2,366.5 | 480.5 | 4.93× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,350.5 | 273.5 | 4.94× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,612.0 | 528.0 | 4.95× faster |
| matmul | 3 elements | 835.8 | 168.5 | 4.96× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 2,488.5 | 501.0 | 4.97× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,454.5 | 494.0 | 4.97× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 3,580.0 | 719.5 | 4.98× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,575.5 | 517.5 | 4.98× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,690.0 | 540.5 | 4.98× faster |
| Arguments: std dtype | 512 × 3, float64 | 30,273.0 | 6,078.4 | 4.98× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,214.5 | 243.5 | 4.99× faster |
| Arguments: prod dtype | 512 × 3, float64 | 9,296.1 | 1,863.3 | 4.99× faster |
| Arguments: std ddof | 512 × 3, float64 | 30,339.3 | 6,074.0 | 4.99× faster |
| Arguments: std correction | 512 × 3, float64 | 30,243.6 | 6,034.5 | 5.01× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 960.0 | 191.0 | 5.03× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 2,701.1 | 537.0 | 5.03× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,210.0 | 240.5 | 5.03× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 3,541.9 | 703.1 | 5.04× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,171.0 | 232.0 | 5.05× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 1,159.0 | 229.5 | 5.05× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 2,449.5 | 484.0 | 5.06× faster |
| Arguments: var dtype | 512 × 3, float64 | 29,114.0 | 5,751.7 | 5.06× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,604.0 | 513.5 | 5.07× faster |
| Arguments: var correction | 512 × 3, float64 | 29,451.1 | 5,807.3 | 5.07× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,510.5 | 494.0 | 5.08× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,557.0 | 503.0 | 5.08× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,730.0 | 536.0 | 5.09× faster |
| sum function: out | 8 × 4 × 3, float64 | 2,672.8 | 522.8 | 5.11× faster |
| Arguments: var ddof | 512 × 3, float64 | 29,643.7 | 5,797.6 | 5.11× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,619.0 | 511.5 | 5.12× faster |
| Output reuse: cumprod | 512 × 3, float64 | 8,631.2 | 1,681.6 | 5.13× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,191.0 | 232.0 | 5.13× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,598.0 | 506.0 | 5.13× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 4,816.5 | 938.0 | 5.13× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,590.0 | 503.0 | 5.15× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 1,184.0 | 229.5 | 5.16× faster |
| Array method: mean | 1,024 elements | 2,340.3 | 452.6 | 5.17× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 1,024.0 | 198.0 | 5.17× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,596.5 | 500.5 | 5.19× faster |
| searchsorted | 3 elements | 862.4 | 166.0 | 5.20× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 4,934.5 | 948.5 | 5.20× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,486.0 | 477.0 | 5.21× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,308.5 | 251.0 | 5.21× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,205.5 | 231.0 | 5.22× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 2,770.6 | 529.9 | 5.23× faster |
| 2D vector addition | existing row, tuple as left operand | 792.3 | 151.4 | 5.23× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 5,328.5 | 1,017.4 | 5.24× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 24,424.5 | 4,645.5 | 5.26× faster |
| Output reuse: fabs | 512 × 3, float64 | 2,386.7 | 453.4 | 5.26× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,307.0 | 248.0 | 5.27× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,204.0 | 228.0 | 5.28× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,550.5 | 481.5 | 5.30× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 4,087.6 | 771.2 | 5.30× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,633.5 | 495.5 | 5.31× faster |
| Output reuse: mean | 512 × 3, float64 | 11,702.9 | 2,199.6 | 5.32× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 41,255.0 | 7,752.0 | 5.32× faster |
| 2D vector subtraction | existing row, tuple as left operand | 796.2 | 149.3 | 5.33× faster |
| array | 1,024 elements | 29,953.6 | 5,611.4 | 5.34× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 4,828.0 | 903.5 | 5.34× faster |
| arctan2 | 1,024 elements | 16,676.8 | 3,114.2 | 5.36× faster |
| where | 3 elements | 902.2 | 168.3 | 5.36× faster |
| 2D vector addition | existing row, tuple as right operand | 800.1 | 149.1 | 5.37× faster |
| radians | 1,024 elements | 1,768.5 | 329.1 | 5.37× faster |
| deg2rad | 1,024 elements | 1,786.9 | 331.3 | 5.39× faster |
| linspace | 1,024 elements | 5,365.0 | 994.4 | 5.40× faster |
| 3D vector addition | existing row, tuple as left operand | 827.6 | 152.9 | 5.41× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 794.9 | 146.6 | 5.42× faster |
| zeros like: dtype=bool | 8 elements | 1,087.4 | 200.1 | 5.43× faster |
| sinh | 1,024 elements | 13,924.1 | 2,557.9 | 5.44× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,028.0 | 923.5 | 5.44× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 815.6 | 149.8 | 5.44× faster |
| 2D vector subtraction | existing row, tuple as right operand | 793.5 | 145.1 | 5.47× faster |
| 3D vector addition | existing row, tuple as right operand | 822.6 | 150.2 | 5.48× faster |
| meshgrid | two 3-element vectors | 10,519.3 | 1,914.1 | 5.50× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 817.3 | 148.4 | 5.51× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 843.4 | 152.6 | 5.53× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 781.1 | 141.3 | 5.53× faster |
| 3D vector subtraction | existing row, tuple as left operand | 830.7 | 150.0 | 5.54× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 804.2 | 145.2 | 5.54× faster |
| argsort | 3 elements, non-monotonic | 1,119.6 | 201.9 | 5.55× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 1,086.0 | 195.0 | 5.57× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,655.0 | 474.5 | 5.60× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 1,465.4 | 260.7 | 5.62× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 40,832.5 | 7,215.5 | 5.66× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,498.0 | 440.5 | 5.67× faster |
| integer operator.matmul | 3 elements, int64 | 819.3 | 143.9 | 5.69× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 811.5 | 142.1 | 5.71× faster |
| around | 3 elements | 977.1 | 170.4 | 5.73× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 2,917.7 | 508.6 | 5.74× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 842.3 | 146.6 | 5.75× faster |
| 3D vector subtraction | existing row, tuple as right operand | 837.3 | 145.5 | 5.75× faster |
| Array method: all | 3 elements | 1,020.7 | 177.0 | 5.77× faster |
| zeros like: dtype=bool | 512 elements | 1,156.3 | 200.5 | 5.77× faster |
| argmin | 3 elements | 893.3 | 154.8 | 5.77× faster |
| Output reuse: sinh | 512 × 3, float64 | 21,057.2 | 3,642.3 | 5.78× faster |
| isclose | 1,024 elements | 16,298.5 | 2,817.4 | 5.78× faster |
| interp.periodic | 3 elements | 8,755.9 | 1,512.0 | 5.79× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 67,549.0 | 11,650.1 | 5.80× faster |
| argmax | 3 elements | 900.8 | 155.3 | 5.80× faster |
| zeros like: dtype=int | 8 elements | 1,089.3 | 187.2 | 5.82× faster |
| zeros like: dtype=float | 8 elements | 1,086.1 | 186.2 | 5.83× faster |
| Array method: sum | 3 elements | 607.7 | 104.0 | 5.84× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,526.5 | 432.0 | 5.85× faster |
| std | 1,024 elements | 10,406.5 | 1,768.7 | 5.88× faster |
| Arguments: interp period | 8 elements | 9,545.5 | 1,618.2 | 5.90× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 68,252.5 | 11,512.5 | 5.93× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 5,337.6 | 893.3 | 5.98× faster |
| inner | 3 elements | 739.2 | 123.0 | 6.01× faster |
| operator.matmul | 3 elements | 790.4 | 131.3 | 6.02× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 4,204.0 | 697.6 | 6.03× faster |
| zeros like: dtype=int | 512 elements | 1,322.0 | 218.6 | 6.05× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 6,015.1 | 978.4 | 6.15× faster |
| zeros like: dtype=float | 512 elements | 1,327.5 | 215.7 | 6.15× faster |
| Output reuse: nansum | 512 × 3, float64 | 12,944.1 | 2,100.3 | 6.16× faster |
| Output reuse: ptp | 512 × 3, float64 | 36,828.9 | 5,937.1 | 6.20× faster |
| ones like | 3 elements | 1,025.3 | 163.4 | 6.27× faster |
| Array method: mean | 3 elements | 1,930.9 | 307.1 | 6.29× faster |
| Array protocol: repr | 1,024 int64 elements | 29,979.5 | 4,763.8 | 6.29× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 61,994.4 | 9,839.4 | 6.30× faster |
| Output reuse: cumsum | 512 × 3, float64 | 8,426.1 | 1,333.7 | 6.32× faster |
| 2D vector cross product | pre-existing rows | 467.2 | 73.9 | 6.32× faster |
| in-place bitwise xor | 3 elements | 949.5 | 150.0 | 6.33× faster |
| sum | 1,024 elements | 1,604.9 | 252.1 | 6.37× faster |
| in-place left shift | 3 elements | 985.0 | 154.0 | 6.40× faster |
| mean method: out | 8 × 4 × 3, float64 | 4,301.5 | 669.6 | 6.42× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 3,806.5 | 590.0 | 6.45× faster |
| ptp | 3 elements | 1,992.0 | 308.4 | 6.46× faster |
| Output reuse: sum | 8 × 3, float64 | 1,876.9 | 289.7 | 6.48× faster |
| in-place right shift | 3 elements | 1,014.0 | 156.0 | 6.50× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 3,787.0 | 582.0 | 6.51× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 62,857.0 | 9,630.9 | 6.53× faster |
| in-place bitwise or | 3 elements | 981.5 | 150.0 | 6.54× faster |
| hstack | 3 elements | 1,264.9 | 192.6 | 6.57× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 4,387.2 | 663.5 | 6.61× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 11,222.0 | 1,696.5 | 6.61× faster |
| in-place bitwise and | 3 elements | 1,022.0 | 154.5 | 6.61× faster |
| Output reuse: all | 512 × 3, float64 | 8,381.6 | 1,260.3 | 6.65× faster |
| linspace: array endpoints, axis=1 | 512 samples | 23,796.9 | 3,543.0 | 6.72× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 3,826.0 | 568.0 | 6.74× faster |
| Arguments: sort descending | 8 × 3, float64 | 2,684.1 | 397.2 | 6.76× faster |
| Output reuse: amin | 512 × 3, float64 | 19,018.5 | 2,809.1 | 6.77× faster |
| Output reuse: isneginf | 8 × 3, float64 | 1,318.9 | 194.2 | 6.79× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,518.5 | 370.5 | 6.80× faster |
| random.uniform | 3 elements | 1,684.4 | 247.6 | 6.80× faster |
| Output reuse: prod | 8 × 3, float64 | 1,827.6 | 267.1 | 6.84× faster |
| Arguments: clip aliases | 8 × 3, float64 | 2,391.8 | 347.2 | 6.89× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,865.7 | 268.5 | 6.95× faster |
| cumsum | 3 elements | 1,291.0 | 185.5 | 6.96× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,650.5 | 380.5 | 6.97× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,539.5 | 364.5 | 6.97× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 2,357.5 | 337.5 | 6.99× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,424.5 | 346.0 | 7.01× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,447.5 | 347.0 | 7.05× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,627.0 | 371.0 | 7.08× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,442.0 | 344.5 | 7.09× faster |
| Output reuse: all | 8 × 3, float64 | 1,892.5 | 264.6 | 7.15× faster |
| tile | 1,024 elements | 2,975.0 | 415.0 | 7.17× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,389.0 | 333.0 | 7.17× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,540.5 | 354.0 | 7.18× faster |
| Output reuse: logical and | 8 × 3, float64 | 1,805.4 | 251.5 | 7.18× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 4,275.4 | 595.2 | 7.18× faster |
| round | 3 elements | 928.1 | 128.5 | 7.22× faster |
| isneginf | 3 elements | 1,194.6 | 165.0 | 7.24× faster |
| Arguments: unique options | 512 elements | 31,342.6 | 4,312.0 | 7.27× faster |
| indices | 2 × 2 | 2,287.6 | 314.7 | 7.27× faster |
| unique: return index, return counts, return inverse | 512 elements | 32,113.8 | 4,415.3 | 7.27× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 3,005.0 | 412.0 | 7.29× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,480.6 | 202.9 | 7.30× faster |
| zeros like | 1,024 elements | 1,287.9 | 175.9 | 7.32× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,555.5 | 349.0 | 7.32× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 4,787.3 | 649.5 | 7.37× faster |
| Output reuse: amin | 8 × 3, float64 | 2,130.0 | 288.3 | 7.39× faster |
| Output reuse: logical xor | 8 × 3, float64 | 1,784.1 | 241.3 | 7.39× faster |
| Output reuse: amax | 8 × 3, float64 | 2,142.8 | 289.2 | 7.41× faster |
| nansum | 1,024 elements, finite/NaN | 7,476.7 | 1,008.7 | 7.41× faster |
| linspace: dtype=int64 | 8 samples | 5,793.7 | 776.9 | 7.46× faster |
| Output reuse: any | 8 × 3, float64 | 1,901.0 | 253.2 | 7.51× faster |
| mean | 1,024 elements | 2,496.1 | 331.4 | 7.53× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,554.5 | 338.5 | 7.55× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,373.5 | 313.5 | 7.57× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,521.0 | 328.5 | 7.67× faster |
| diagflat | 32 elements | 4,060.7 | 526.7 | 7.71× faster |
| Output reuse: nanmax | 512 × 3, float64 | 20,036.8 | 2,565.6 | 7.81× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,366.5 | 300.5 | 7.88× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,916.6 | 243.0 | 7.89× faster |
| Output reuse: amax | 512 × 3, float64 | 19,023.6 | 2,404.0 | 7.91× faster |
| mean function: out | 8 × 4 × 3, float64 | 4,854.2 | 605.8 | 8.01× faster |
| ones | 3 elements | 861.8 | 107.3 | 8.03× faster |
| any | 3 elements | 1,720.0 | 213.3 | 8.06× faster |
| 3D vector dot product | pre-existing rows | 573.4 | 69.9 | 8.20× faster |
| prod | 3 elements | 1,263.9 | 153.9 | 8.21× faster |
| dot | 3 elements | 576.9 | 70.1 | 8.23× faster |
| 2D vector dot product | pre-existing rows | 579.2 | 69.7 | 8.31× faster |
| unique: return index | 8 elements | 4,630.7 | 554.4 | 8.35× faster |
| diagflat | 3 elements | 3,609.7 | 432.0 | 8.36× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 15,596.5 | 1,861.5 | 8.38× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 4,973.9 | 591.5 | 8.41× faster |
| Output reuse: logical or | 8 × 3, float64 | 1,784.1 | 212.0 | 8.42× faster |
| zeros like | 3 elements | 971.6 | 114.9 | 8.46× faster |
| clip | 3 elements | 1,879.0 | 222.2 | 8.46× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 4,751.0 | 558.5 | 8.51× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 15,269.5 | 1,770.0 | 8.63× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 15,251.5 | 1,764.5 | 8.64× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 15,315.5 | 1,764.0 | 8.68× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 27,012.0 | 3,107.5 | 8.69× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 15,312.0 | 1,754.5 | 8.73× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 8,625.1 | 977.6 | 8.82× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,553.9 | 174.3 | 8.92× faster |
| unique with inverse indices | 512 elements, int64, reversed | 29,475.5 | 3,294.5 | 8.95× faster |
| isposinf | 3 elements | 1,529.9 | 168.3 | 9.09× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 21,074.1 | 2,316.8 | 9.10× faster |
| determinant | 3 × 3 | 2,424.2 | 265.6 | 9.13× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 20,307.0 | 2,214.3 | 9.17× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 20,372.6 | 2,200.1 | 9.26× faster |
| linalg.det | 3 × 3 | 2,466.1 | 265.8 | 9.28× faster |
| squared length | 3 elements | 626.2 | 67.2 | 9.32× faster |
| 3D vector squared length | pre-existing rows | 631.9 | 67.7 | 9.33× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 15,308.0 | 1,634.0 | 9.37× faster |
| 2D vector squared length | pre-existing rows | 630.5 | 67.3 | 9.37× faster |
| cumprod | 3 elements | 1,287.5 | 137.3 | 9.38× faster |
| Output reuse: prod | 512 × 3, float64 | 8,751.4 | 927.8 | 9.43× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,697.4 | 178.1 | 9.53× faster |
| linspace: dtype=float64 | 8 samples | 4,988.1 | 511.9 | 9.74× faster |
| linspace: dtype=bool | 8 samples | 5,328.9 | 545.6 | 9.77× faster |
| any | 1,024 elements | 2,103.6 | 212.6 | 9.89× faster |
| Arguments: index memoryview | 8 × 3, float64 | 1,741.5 | 173.3 | 10.05× faster |
| Output reuse: nanmin | 512 × 3, float64 | 20,030.9 | 1,991.0 | 10.06× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,891.7 | 187.3 | 10.10× faster |
| allclose | 1,024 elements | 18,349.1 | 1,813.9 | 10.12× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 9,324.3 | 912.9 | 10.21× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,981.3 | 192.4 | 10.30× faster |
| linspace: endpoint=False | 8 samples | 4,023.2 | 384.0 | 10.48× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 2,095.7 | 193.3 | 10.84× faster |
| Output reuse: nanmax | 8 × 3, float64 | 3,004.4 | 274.2 | 10.96× faster |
| Output reuse: nanmin | 8 × 3, float64 | 2,984.6 | 270.6 | 11.03× faster |
| unravel index | 1,024 elements | 15,386.6 | 1,371.2 | 11.22× faster |
| mean | 3 elements | 2,152.3 | 191.3 | 11.25× faster |
| linspace: retstep=True | 8 samples | 4,649.8 | 411.5 | 11.30× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 2,914.1 | 254.8 | 11.44× faster |
| nansum | 3 elements, finite/NaN | 3,404.6 | 295.8 | 11.51× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 61,013.7 | 5,289.1 | 11.54× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 61,148.8 | 5,287.9 | 11.56× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 61,397.6 | 5,280.8 | 11.63× faster |
| vector norm: ord=3, axis=0 | 8 elements | 4,064.6 | 344.5 | 11.80× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 63,066.0 | 5,331.8 | 11.83× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 63,423.0 | 5,345.4 | 11.86× faster |
| amax | 3 elements | 1,317.8 | 110.9 | 11.88× faster |
| tile | 3 elements | 2,307.3 | 193.2 | 11.94× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 4,064.8 | 340.0 | 11.96× faster |
| sum | 3 elements | 1,339.7 | 112.0 | 11.96× faster |
| amin | 3 elements | 1,326.8 | 110.5 | 12.01× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 64,102.4 | 5,263.3 | 12.18× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 64,618.7 | 5,298.0 | 12.20× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 12,553.0 | 1,027.0 | 12.22× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 12,890.0 | 1,042.0 | 12.37× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 16,616.9 | 1,338.7 | 12.41× faster |
| roll | 1,024 elements | 6,337.9 | 506.1 | 12.52× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 12,696.5 | 1,005.5 | 12.63× faster |
| Output reuse: any | 512 × 3, float64 | 7,557.3 | 592.2 | 12.76× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 12,548.0 | 976.0 | 12.86× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 272,689.2 | 21,138.7 | 12.90× faster |
| mean method: out | 512 × 4 × 3, float64 | 60,895.7 | 4,703.9 | 12.95× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 61,204.4 | 4,641.6 | 13.19× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 13,743.0 | 1,037.0 | 13.25× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 13,727.5 | 1,033.0 | 13.29× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 4,938.5 | 370.5 | 13.33× faster |
| mean function: out | 512 × 4 × 3, float64 | 61,863.3 | 4,615.9 | 13.40× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 61,925.6 | 4,606.1 | 13.44× faster |
| linalg.norm | 3 elements | 1,075.8 | 79.4 | 13.55× faster |
| all | 3 elements | 1,706.2 | 124.8 | 13.67× faster |
| 2D vector length (norm) | pre-existing rows | 1,082.4 | 78.7 | 13.75× faster |
| 3D vector length (norm) | pre-existing rows | 1,092.7 | 79.3 | 13.78× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 72,769.1 | 5,237.3 | 13.89× faster |
| unique: axis=0, return counts | 512 × 2 | 195,885.6 | 14,075.5 | 13.92× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 4,664.0 | 333.5 | 13.99× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 13,503.0 | 959.5 | 14.07× faster |
| 3D vector distance | pre-existing rows | 1,705.6 | 119.1 | 14.32× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 14,021.5 | 976.5 | 14.36× faster |
| Output reuse: logical or | 512 × 3, float64 | 3,118.9 | 217.2 | 14.36× faster |
| argwhere | 3 elements | 2,058.2 | 143.3 | 14.36× faster |
| Output reuse: mean | 8 × 3, float64 | 3,901.3 | 269.7 | 14.47× faster |
| distance | 3 elements | 1,724.4 | 119.2 | 14.47× faster |
| random.randint | 3 elements | 4,230.1 | 289.4 | 14.62× faster |
| 2D vector distance | pre-existing rows | 1,721.8 | 117.7 | 14.63× faster |
| unique: axis=0, return index | 512 × 2 | 209,214.7 | 13,906.0 | 15.04× faster |
| sum function: out | 512 × 4 × 3, float64 | 58,322.0 | 3,816.9 | 15.28× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 11,888.5 | 777.5 | 15.29× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 12,102.5 | 785.0 | 15.42× faster |
| squared distance | 3 elements | 1,181.1 | 76.2 | 15.50× faster |
| 3D vector squared distance | pre-existing rows | 1,178.3 | 75.9 | 15.52× faster |
| vector norm: ord=0, axis=0 | 8 elements | 2,620.0 | 168.5 | 15.55× faster |
| roll | 3 elements | 5,731.3 | 366.9 | 15.62× faster |
| 2D vector squared distance | pre-existing rows | 1,160.7 | 74.2 | 15.64× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 229,789.1 | 14,545.4 | 15.80× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 11,758.0 | 733.5 | 16.03× faster |
| normalize | 3 elements | 1,886.4 | 116.6 | 16.18× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 12,180.5 | 744.0 | 16.37× faster |
| Output reuse: var | 8 × 3, float64 | 9,641.9 | 586.7 | 16.43× faster |
| 3D vector normalization | pre-existing rows | 1,960.8 | 117.6 | 16.67× faster |
| nanmax | 3 elements, finite/NaN | 2,356.5 | 140.9 | 16.72× faster |
| nanmin | 3 elements, finite/NaN | 2,334.6 | 139.0 | 16.80× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 13,066.0 | 772.0 | 16.92× faster |
| linspace | 3 elements | 4,224.7 | 248.8 | 16.98× faster |
| 2D vector normalization | pre-existing rows | 1,973.8 | 115.8 | 17.04× faster |
| Output reuse: std | 8 × 3, float64 | 10,217.6 | 592.1 | 17.26× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 3,322.7 | 189.0 | 17.58× faster |
| Output reuse: nansum | 8 × 3, float64 | 4,781.7 | 267.9 | 17.85× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 12,854.0 | 717.0 | 17.93× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 13,410.0 | 743.5 | 18.04× faster |
| unique: return counts | 8 elements | 9,000.9 | 493.1 | 18.25× faster |
| linspace: array endpoints, axis=1 | 8 samples | 15,174.8 | 825.1 | 18.39× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 12,943.0 | 703.5 | 18.40× faster |
| Arguments: unique equal nan | 8 elements | 8,449.9 | 453.3 | 18.64× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 10,999.0 | 545.5 | 20.16× faster |
| Arguments: var ddof | 8 × 3, float64 | 10,100.1 | 488.3 | 20.68× faster |
| sum method: out | 512 × 4 × 3, float64 | 58,088.0 | 2,759.4 | 21.05× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 58,507.5 | 2,750.5 | 21.27× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 11,613.5 | 539.0 | 21.55× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 58,797.2 | 2,718.9 | 21.63× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 10,840.0 | 499.0 | 21.72× faster |
| Arguments: var correction | 8 × 3, float64 | 10,015.5 | 460.9 | 21.73× faster |
| Arguments: std ddof | 8 × 3, float64 | 10,704.6 | 489.9 | 21.85× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 11,634.0 | 510.0 | 22.81× faster |
| Arguments: var dtype | 8 × 3, float64 | 10,071.8 | 438.5 | 22.97× faster |
| unique: return index, return counts, return inverse | 8 elements | 18,193.8 | 786.2 | 23.14× faster |
| Arguments: std correction | 8 × 3, float64 | 10,534.5 | 454.6 | 23.17× faster |
| Arguments: unique options | 8 elements | 18,135.1 | 773.2 | 23.45× faster |
| Arguments: std dtype | 8 × 3, float64 | 10,689.1 | 447.3 | 23.90× faster |
| Array protocol: contains | 3 int64 elements | 1,648.6 | 68.1 | 24.21× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 12,571.0 | 501.5 | 25.07× faster |
| unique with inverse indices | 8 elements, int64, reversed | 12,748.0 | 502.5 | 25.37× faster |
| isclose | 3 elements | 12,946.5 | 504.0 | 25.69× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 14,159.5 | 503.0 | 28.15× faster |
| unique | 3 elements | 7,662.0 | 270.5 | 28.33× faster |
| unique with inverse indices | 8 elements, float64, reversed | 14,727.0 | 508.0 | 28.99× faster |
| std | 3 elements | 9,001.9 | 280.5 | 32.09× faster |
| allclose | 3 elements | 14,756.1 | 350.6 | 42.09× faster |
| unique: axis=0, return index | 8 × 2 | 33,719.4 | 679.7 | 49.61× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 44,083.6 | 863.1 | 51.08× faster |
| unique: axis=0, return counts | 8 × 2 | 40,330.9 | 684.9 | 58.89× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 53,385.2 | 900.9 | 59.26× faster |
| cross | 3 elements | 15,050.1 | 126.2 | 119.26× faster |
| 3D vector cross product | pre-existing rows | 15,030.4 | 125.9 | 119.38× faster |
| Array protocol: repr | 3 int64 elements | 19,449.6 | 104.6 | 185.94× faster |
| coplanar | 4 points | 19,955.1 | 69.1 | 288.79× faster |
| coplanar | 1,024 points | 1,111,474.2 | 1,687.1 | 658.81× faster |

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
