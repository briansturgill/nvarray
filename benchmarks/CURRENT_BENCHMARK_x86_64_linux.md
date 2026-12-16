# nvarray full benchmark (x86_64, linux)

**2026-12-15 18:20 MST** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1931/1997**
Median nvarray vs NumPy: **2.65× faster** · Average nvarray vs NumPy: **4.70× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| random.rand **NumPy wins** | 1,024 elements | 6,239.0 | 12,548.0 | 2.01× slower |
| right shift **NumPy wins** | 1,024 elements | 777.8 | 1,233.2 | 1.59× slower |
| random.uniform **NumPy wins** | 1,024 elements | 8,022.6 | 12,687.8 | 1.58× slower |
| operator.right shift **NumPy wins** | 1,024 elements | 808.7 | 1,226.5 | 1.52× slower |
| Output reuse: not equal **NumPy wins** | 512 × 3, float64 | 898.2 | 1,354.9 | 1.51× slower |
| Output reuse: equal **NumPy wins** | 512 × 3, float64 | 871.9 | 1,170.5 | 1.34× slower |
| bincount **NumPy wins** | 1,024 elements | 1,311.9 | 1,702.7 | 1.30× slower |
| integer add **NumPy wins** | 1,024 elements, int64 | 807.0 | 1,037.3 | 1.29× slower |
| 2D reflected right shift **NumPy wins** | 48 × 64 int64, contiguous, scalar 17 | 2,227.0 | 2,824.0 | 1.27× slower |
| Output reuse: divmod **NumPy wins** | 512 × 3, float64 | 14,881.2 | 18,759.4 | 1.26× slower |
| 2D reflected matrix multiplication **NumPy wins** | 48 × 64 int64, reversed, 3 × 48 left operand | 6,172.5 | 7,528.5 | 1.22× slower |
| 2D reflected matrix multiplication **NumPy wins** | 48 × 64 int64, contiguous, 3 × 48 left operand | 6,236.5 | 7,523.0 | 1.21× slower |
| left shift **NumPy wins** | 1,024 elements | 682.4 | 800.8 | 1.17× slower |
| 2D reflected left shift **NumPy wins** | 48 × 64 int64, contiguous, scalar 17 | 1,919.0 | 2,226.5 | 1.16× slower |
| Output reuse: logical not **NumPy wins** | 512 × 3, float64 | 1,501.1 | 1,738.3 | 1.16× slower |
| isfinite **NumPy wins** | 1,024 elements | 636.3 | 725.6 | 1.14× slower |
| Output reuse: minimum **NumPy wins** | 512 × 3, float64 | 1,446.5 | 1,618.8 | 1.12× slower |
| Output reuse: greater **NumPy wins** | 512 × 3, float64 | 865.4 | 962.4 | 1.11× slower |
| Output reuse: less **NumPy wins** | 512 × 3, float64 | 864.2 | 959.1 | 1.11× slower |
| sum method: dtype=bool **NumPy wins** | 512 × 4 × 3, float64 | 62,807.1 | 69,601.6 | 1.11× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 18,538.0 | 20,532.5 | 1.11× slower |
| 2D power with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 26,259.0 | 28,988.0 | 1.10× slower |
| 2D power with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 26,178.0 | 28,826.0 | 1.10× slower |
| Arguments: bincount weights **NumPy wins** | 512 elements | 1,060.2 | 1,164.1 | 1.10× slower |
| integer equal **NumPy wins** | 1,024 elements, int64 | 608.3 | 667.1 | 1.10× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 18,541.5 | 20,330.5 | 1.10× slower |
| 2D remainder with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 17,221.0 | 18,645.0 | 1.08× slower |
| 2D mod with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 17,211.0 | 18,607.0 | 1.08× slower |
| sum function: dtype=bool **NumPy wins** | 512 × 4 × 3, float64 | 64,080.0 | 69,265.4 | 1.08× slower |
| integer not equal **NumPy wins** | 1,024 elements, int64 | 618.3 | 668.0 | 1.08× slower |
| Output reuse: log **NumPy wins** | 8 × 3, float64 | 508.1 | 548.8 | 1.08× slower |
| 2D power with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 27,063.0 | 29,182.0 | 1.08× slower |
| Output reuse: exp **NumPy wins** | 8 × 3, float64 | 506.1 | 544.4 | 1.08× slower |
| Output reuse: greater equal **NumPy wins** | 512 × 3, float64 | 870.8 | 935.7 | 1.07× slower |
| Output reuse: maximum **NumPy wins** | 512 × 3, float64 | 1,466.5 | 1,575.1 | 1.07× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, int64/float64, reversed inputs, strided output | 19,816.5 | 21,084.5 | 1.06× slower |
| integer operator.equal **NumPy wins** | 1,024 elements, int64 | 622.0 | 661.4 | 1.06× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 19,667.5 | 20,885.5 | 1.06× slower |
| Output reuse: floor divide **NumPy wins** | 512 × 3, float64 | 13,708.2 | 14,540.3 | 1.06× slower |
| 2D remainder with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 16,949.5 | 17,954.5 | 1.06× slower |
| operator.left shift **NumPy wins** | 1,024 elements | 748.9 | 792.5 | 1.06× slower |
| 2D remainder with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 17,858.0 | 18,869.0 | 1.06× slower |
| Output reuse: logical xor **NumPy wins** | 512 × 3, float64 | 2,181.3 | 2,304.5 | 1.06× slower |
| 2D mod with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 17,038.0 | 17,958.5 | 1.05× slower |
| vecdot **NumPy wins** | 1,024 elements | 875.5 | 922.2 | 1.05× slower |
| Output reuse: remainder **NumPy wins** | 512 × 3, float64 | 12,165.5 | 12,780.0 | 1.05× slower |
| 2D power with broadcast output **NumPy wins** | 512 × 3, int64/float64, reversed inputs, strided output | 27,498.5 | 28,875.0 | 1.05× slower |
| 2D mod with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 17,985.0 | 18,860.5 | 1.05× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 83.2 | 87.1 | 1.05× slower |
| asarray **NumPy wins** | 1,024 elements | 81.5 | 85.2 | 1.05× slower |
| 2D log finite-domain **NumPy wins** | 48 × 64, float64, reversed | 17,683.0 | 18,366.5 | 1.04× slower |
| Output reuse: isinf **NumPy wins** | 512 × 3, float64 | 674.4 | 697.9 | 1.03× slower |
| asarray **NumPy wins** | 3 elements | 82.9 | 85.7 | 1.03× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 84.5 | 87.2 | 1.03× slower |
| mean method: dtype=bool **NumPy wins** | 512 × 4 × 3, float64 | 68,238.8 | 69,384.5 | 1.02× slower |
| logical not **NumPy wins** | 1,024 elements | 1,080.2 | 1,095.5 | 1.01× slower |
| divmod **NumPy wins** | 1,024 elements | 10,235.5 | 10,360.5 | 1.01× slower |
| Output reuse: isnan **NumPy wins** | 512 × 3, float64 | 637.1 | 644.7 | 1.01× slower |
| Output reuse: arctan **NumPy wins** | 8 × 3, float64 | 519.8 | 524.1 | 1.01× slower |
| integer operator.not equal **NumPy wins** | 1,024 elements, int64 | 655.1 | 659.2 | 1.01× slower |
| mean function: dtype=bool **NumPy wins** | 512 × 4 × 3, float64 | 68,941.6 | 69,320.6 | 1.01× slower |
| 2D remainder with broadcast output **NumPy wins** | 512 × 3, int64/float64, reversed inputs, strided output | 18,345.5 | 18,395.5 | 1.00× slower |
| 2D mod with broadcast output **NumPy wins** | 512 × 3, int64/float64, reversed inputs, strided output | 18,400.0 | 18,443.0 | 1.00× slower |
| integer abs **NumPy wins** | 1,024 elements, int64 | 627.3 | 628.0 | 1.00× slower |
| integer less **NumPy wins** | 1,024 elements, int64 | 665.1 | 665.2 | 1.00× slower |
| Array protocol: len | 3 int64 elements | 47.1 | 47.1 | same speed |
| integer greater equal | 1,024 elements, int64 | 670.1 | 668.4 | 1.00× faster |
| integer greater | 1,024 elements, int64 | 668.0 | 665.4 | 1.00× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 2,564.9 | 2,553.5 | 1.00× faster |
| integer less equal | 1,024 elements, int64 | 674.6 | 667.8 | 1.01× faster |
| Output reuse: arcsin | 8 × 3, float64 | 527.8 | 521.8 | 1.01× faster |
| minimum | 1,024 elements | 729.1 | 717.4 | 1.02× faster |
| integer absolute | 1,024 elements, int64 | 638.4 | 627.7 | 1.02× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 8,134.0 | 7,954.5 | 1.02× faster |
| integer abs | 3 elements, int64 | 339.9 | 332.3 | 1.02× faster |
| Output reuse: log2 | 8 × 3, float64 | 540.4 | 528.0 | 1.02× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 28,241.5 | 27,578.0 | 1.02× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 22,711.3 | 22,139.9 | 1.03× faster |
| power | 1,024 elements | 16,733.7 | 16,249.1 | 1.03× faster |
| pow | 1,024 elements | 16,744.9 | 16,229.1 | 1.03× faster |
| Output reuse: power | 512 × 3, float64 | 25,150.3 | 24,370.1 | 1.03× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 8,314.5 | 8,050.0 | 1.03× faster |
| Array protocol: len | 1,024 int64 elements | 48.9 | 47.1 | 1.04× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 69,822.4 | 66,658.1 | 1.05× faster |
| integer operator.absolute | 1,024 elements, int64 | 654.6 | 621.3 | 1.05× faster |
| Output reuse: expm1 | 8 × 3, float64 | 552.1 | 523.3 | 1.06× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 63,062.2 | 59,688.6 | 1.06× faster |
| integer operator.greater | 1,024 elements, int64 | 698.5 | 660.1 | 1.06× faster |
| Output reuse: log1p | 8 × 3, float64 | 571.0 | 539.2 | 1.06× faster |
| integer operator.less equal | 1,024 elements, int64 | 700.6 | 659.9 | 1.06× faster |
| integer operator.greater equal | 1,024 elements, int64 | 701.7 | 660.2 | 1.06× faster |
| integer operator.less | 1,024 elements, int64 | 701.6 | 660.0 | 1.06× faster |
| add | 1,024 elements | 737.3 | 692.6 | 1.06× faster |
| Output reuse: trunc | 512 × 3, float64 | 765.7 | 715.1 | 1.07× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 21,530.5 | 20,058.0 | 1.07× faster |
| Arguments: round decimals | 512 × 3, float64 | 3,989.6 | 3,707.0 | 1.08× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 138.8 | 128.5 | 1.08× faster |
| Array method: tolist | 1,024 elements | 13,918.2 | 12,857.4 | 1.08× faster |
| Array method: tobytes | 1,024 elements | 220.4 | 202.5 | 1.09× faster |
| Output reuse: signbit | 512 × 3, float64 | 604.5 | 555.1 | 1.09× faster |
| arange | 1,024 elements | 710.8 | 652.6 | 1.09× faster |
| integer mod | 1,024 elements, int64 | 8,358.7 | 7,664.3 | 1.09× faster |
| integer remainder | 1,024 elements, int64 | 8,364.6 | 7,664.3 | 1.09× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 2,717.5 | 2,482.5 | 1.09× faster |
| in-place mod | 1,024 elements | 9,107.0 | 8,290.0 | 1.10× faster |
| Array method: tolist | 3 elements | 124.9 | 113.2 | 1.10× faster |
| pow | 3 elements | 413.0 | 374.3 | 1.10× faster |
| Array protocol: reversed | 3 int64 elements | 286.5 | 259.2 | 1.11× faster |
| power | 3 elements | 414.2 | 374.4 | 1.11× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 17,623.4 | 15,917.5 | 1.11× faster |
| integer operator.remainder | 1,024 elements, int64 | 8,505.5 | 7,650.3 | 1.11× faster |
| normalize | 1,024 elements | 2,679.5 | 2,406.2 | 1.11× faster |
| subtract | 1,024 elements | 673.0 | 595.5 | 1.13× faster |
| Output reuse: log10 | 8 × 3, float64 | 601.5 | 529.6 | 1.14× faster |
| Arguments: array copy | 8 × 3, float64 | 138.4 | 121.7 | 1.14× faster |
| Arguments: array copy | 512 × 3, float64 | 138.9 | 121.6 | 1.14× faster |
| remainder | 1,024 elements | 8,082.6 | 7,053.3 | 1.15× faster |
| mod | 1,024 elements | 8,082.4 | 7,047.5 | 1.15× faster |
| Output reuse: degrees | 8 × 3, float64 | 398.2 | 347.0 | 1.15× faster |
| Arguments: asarray copy | 8 × 3, float64 | 136.8 | 119.2 | 1.15× faster |
| Output reuse: less equal | 512 × 3, float64 | 882.3 | 768.3 | 1.15× faster |
| mod | 3 elements | 389.3 | 338.0 | 1.15× faster |
| trunc | 1,024 elements | 672.4 | 583.5 | 1.15× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 3,795.0 | 3,292.0 | 1.15× faster |
| remainder | 3 elements | 389.5 | 337.7 | 1.15× faster |
| Arguments: asarray copy | 512 × 3, float64 | 137.5 | 118.8 | 1.16× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 887.0 | 764.0 | 1.16× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,693.0 | 3,174.0 | 1.16× faster |
| unique | 1,024 elements | 10,765.1 | 9,252.2 | 1.16× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 892.5 | 765.0 | 1.17× faster |
| Array method: tolist.rows | 3 × 3 float64 | 175.9 | 150.6 | 1.17× faster |
| floor divide | 1,024 elements | 9,006.7 | 7,681.5 | 1.17× faster |
| logical and | 1,024 elements | 1,634.2 | 1,390.4 | 1.18× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,748.0 | 1,487.0 | 1.18× faster |
| Output reuse: sqrt | 512 × 3, float64 | 1,591.5 | 1,347.1 | 1.18× faster |
| Output reuse: invert | 512 × 3, int64 | 643.9 | 544.8 | 1.18× faster |
| isinf | 1,024 elements | 620.4 | 519.9 | 1.19× faster |
| integer divmod | 1,024 elements, int64 | 10,125.6 | 8,374.2 | 1.21× faster |
| operator.divmod | 1,024 elements | 10,168.3 | 8,401.2 | 1.21× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,950.0 | 3,256.5 | 1.21× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 782.4 | 643.8 | 1.22× faster |
| fmin | 1,024 elements | 772.7 | 635.7 | 1.22× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 4,501.0 | 3,695.0 | 1.22× faster |
| fmin.different | 1,024 elements | 714.5 | 584.8 | 1.22× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 1,408.6 | 1,151.8 | 1.22× faster |
| greater | 1,024 elements | 547.0 | 446.9 | 1.22× faster |
| less equal | 1,024 elements | 549.6 | 448.3 | 1.23× faster |
| equal | 1,024 elements | 551.5 | 449.3 | 1.23× faster |
| Array method: tobytes | 3 elements | 107.7 | 87.7 | 1.23× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 2,239.1 | 1,820.9 | 1.23× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,904.0 | 3,171.0 | 1.23× faster |
| floor divide | 3 elements | 391.2 | 317.7 | 1.23× faster |
| logical xor | 1,024 elements | 1,610.7 | 1,307.9 | 1.23× faster |
| Array method: astype | 1,024 elements | 790.3 | 641.2 | 1.23× faster |
| Output reuse: square | 512 × 3, float64 | 756.5 | 613.1 | 1.23× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 2,172.1 | 1,758.5 | 1.24× faster |
| isnan | 1,024 elements | 604.2 | 488.3 | 1.24× faster |
| Output reuse: square | 8 × 3, float64 | 384.4 | 310.5 | 1.24× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 3,078.2 | 2,482.0 | 1.24× faster |
| Arguments: astype dtype | 512 × 3, float64 | 1,062.0 | 854.1 | 1.24× faster |
| maximum | 1,024 elements | 715.0 | 573.5 | 1.25× faster |
| round.decimals | 1,024 elements | 3,816.2 | 3,059.5 | 1.25× faster |
| less | 1,024 elements | 559.4 | 447.3 | 1.25× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,994.5 | 3,188.5 | 1.25× faster |
| greater equal | 1,024 elements | 565.9 | 450.3 | 1.26× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 3,342.5 | 2,659.5 | 1.26× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 3,689.5 | 2,932.5 | 1.26× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 21,858.0 | 17,368.5 | 1.26× faster |
| around.decimals | 1,024 elements | 3,861.5 | 3,055.6 | 1.26× faster |
| linalg.norm | 1,024 elements | 1,310.3 | 1,032.7 | 1.27× faster |
| fmax | 1,024 elements | 795.0 | 623.1 | 1.28× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 65,009.2 | 50,917.4 | 1.28× faster |
| count nonzero | 1,024 elements | 782.3 | 612.6 | 1.28× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 58,153.7 | 45,505.0 | 1.28× faster |
| trunc | 3 elements | 396.6 | 310.1 | 1.28× faster |
| Output reuse: floor | 512 × 3, float64 | 756.5 | 590.5 | 1.28× faster |
| Output reuse: trunc | 8 × 3, float64 | 389.7 | 304.1 | 1.28× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 8,355.5 | 6,517.5 | 1.28× faster |
| Output reuse: sign | 512 × 3, float64 | 1,628.4 | 1,268.7 | 1.28× faster |
| Output reuse: rint | 512 × 3, float64 | 749.4 | 583.6 | 1.28× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,810.0 | 2,966.0 | 1.28× faster |
| Output reuse: hypot | 512 × 3, float64 | 12,636.0 | 9,828.6 | 1.29× faster |
| not equal | 1,024 elements | 579.8 | 450.0 | 1.29× faster |
| square | 3 elements | 396.2 | 305.7 | 1.30× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 12,789.5 | 9,858.1 | 1.30× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 524.0 | 403.6 | 1.30× faster |
| integer true divide | 1,024 elements, int64 | 2,335.2 | 1,795.0 | 1.30× faster |
| integer divide | 1,024 elements, int64 | 2,341.3 | 1,799.2 | 1.30× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 1,253.2 | 961.4 | 1.30× faster |
| Arguments: astype dtype | 8 × 3, float64 | 351.1 | 268.8 | 1.31× faster |
| Output reuse: ceil | 512 × 3, float64 | 766.8 | 586.9 | 1.31× faster |
| vector norm: ord=3, axis=0 | 512 elements | 12,810.6 | 9,763.7 | 1.31× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 8,156.5 | 6,213.0 | 1.31× faster |
| Output reuse: round | 512 × 3, float64 | 1,418.7 | 1,080.4 | 1.31× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,981.5 | 3,010.5 | 1.32× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 952.5 | 720.0 | 1.32× faster |
| divide | 1,024 elements | 956.4 | 720.7 | 1.33× faster |
| floor | 1,024 elements | 784.4 | 590.6 | 1.33× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,809.0 | 2,866.5 | 1.33× faster |
| in-place power | 1,024 elements | 869.5 | 650.0 | 1.34× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 8,808.0 | 6,575.0 | 1.34× faster |
| Output reuse: sinh | 8 × 3, float64 | 703.5 | 525.1 | 1.34× faster |
| true divide | 1,024 elements | 966.0 | 720.3 | 1.34× faster |
| square | 1,024 elements | 654.0 | 487.2 | 1.34× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,938.0 | 2,931.0 | 1.34× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 21,615.0 | 16,076.5 | 1.34× faster |
| Arguments: astype copy | 8 × 3, float64 | 156.8 | 116.6 | 1.34× faster |
| Output reuse: negative | 512 × 3, float64 | 739.6 | 548.6 | 1.35× faster |
| multiply | 1,024 elements | 768.6 | 568.4 | 1.35× faster |
| Output reuse: divmod | 8 × 3, float64 | 1,374.3 | 1,014.8 | 1.35× faster |
| Array method: transpose | 1,024 elements | 280.7 | 207.1 | 1.36× faster |
| Array method: reshape | 1,024 elements | 211.2 | 155.7 | 1.36× faster |
| Array method: transpose | 3 elements | 281.7 | 207.2 | 1.36× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 21,614.0 | 15,896.5 | 1.36× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 8,534.0 | 6,271.0 | 1.36× faster |
| signbit | 1,024 elements | 576.0 | 423.1 | 1.36× faster |
| sqrt | 1,024 elements | 1,166.9 | 856.2 | 1.36× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 8,801.0 | 6,449.0 | 1.36× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 9,038.5 | 6,611.0 | 1.37× faster |
| integer operator.true divide | 1,024 elements, int64 | 2,438.2 | 1,782.8 | 1.37× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 4,034.0 | 2,942.5 | 1.37× faster |
| Output reuse: arccos | 8 × 3, float64 | 534.6 | 388.7 | 1.38× faster |
| integer positive | 3 elements, int64 | 337.0 | 245.0 | 1.38× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,155.0 | 3,018.0 | 1.38× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 3,523.5 | 2,558.5 | 1.38× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 932.0 | 676.0 | 1.38× faster |
| hypot | 1,024 elements | 9,121.2 | 6,603.4 | 1.38× faster |
| Array method: all | 1,024 elements | 1,278.4 | 923.7 | 1.38× faster |
| random.seed | seed value | 1,388.4 | 1,003.0 | 1.38× faster |
| Output reuse: cos | 8 × 3, float64 | 531.7 | 383.7 | 1.39× faster |
| integer floor divide | 1,024 elements, int64 | 8,300.9 | 5,985.6 | 1.39× faster |
| Output reuse: isfinite | 512 × 3, float64 | 716.4 | 512.4 | 1.40× faster |
| Array method: ravel | 1,024 elements | 139.5 | 99.4 | 1.40× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,623.0 | 2,581.0 | 1.40× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 17,940.0 | 12,763.0 | 1.41× faster |
| operator.floordiv | 1,024 elements | 8,368.3 | 5,949.7 | 1.41× faster |
| Array method: ravel | 3 elements | 139.4 | 98.9 | 1.41× faster |
| rint | 1,024 elements | 641.2 | 454.8 | 1.41× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 5,076.5 | 3,595.5 | 1.41× faster |
| integer multiply | 1,024 elements, int64 | 756.3 | 533.1 | 1.42× faster |
| Output reuse: divide | 512 × 3, float64 | 1,523.3 | 1,073.2 | 1.42× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 1,028.0 | 722.5 | 1.42× faster |
| sign | 1,024 elements | 1,213.7 | 850.8 | 1.43× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,670.5 | 1,170.5 | 1.43× faster |
| Output reuse: tan | 8 × 3, float64 | 547.6 | 383.4 | 1.43× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,321.5 | 3,007.0 | 1.44× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,782.5 | 2,619.0 | 1.44× faster |
| random.randint | 1,024 elements | 12,098.6 | 8,374.6 | 1.44× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 975.5 | 674.5 | 1.45× faster |
| Output reuse: sin | 8 × 3, float64 | 550.7 | 380.3 | 1.45× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 4,221.0 | 2,908.0 | 1.45× faster |
| Output reuse: vecdot | 512 × 3, float64 | 4,794.9 | 3,295.9 | 1.45× faster |
| integer operator.add | 1,024 elements, int64 | 761.3 | 522.6 | 1.46× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 4,259.5 | 2,923.5 | 1.46× faster |
| integer minimum | 1,024 elements, int64 | 774.6 | 531.6 | 1.46× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 1,226.6 | 838.5 | 1.46× faster |
| integer operator.multiply | 1,024 elements, int64 | 768.9 | 525.5 | 1.46× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 22,710.0 | 15,486.5 | 1.47× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 1,111.5 | 757.5 | 1.47× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 547.8 | 372.9 | 1.47× faster |
| Output reuse: right shift | 512 × 3, int64 | 1,258.0 | 851.6 | 1.48× faster |
| integer maximum | 1,024 elements, int64 | 775.4 | 524.8 | 1.48× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 25,688.9 | 17,381.7 | 1.48× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 1,241.6 | 839.6 | 1.48× faster |
| sqrt out | 512 elements | 782.5 | 527.4 | 1.48× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 20,372.0 | 13,722.5 | 1.48× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 3,780.0 | 2,546.0 | 1.48× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 25,526.3 | 17,165.1 | 1.49× faster |
| interp | 1,024 elements | 7,349.2 | 4,933.5 | 1.49× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,753.5 | 3,183.5 | 1.49× faster |
| ceil | 1,024 elements | 628.8 | 421.1 | 1.49× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,298.0 | 869.0 | 1.49× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,661.0 | 3,119.5 | 1.49× faster |
| fromiter | 1,024 elements | 19,808.9 | 13,234.9 | 1.50× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,015.5 | 2,680.5 | 1.50× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 1,550.1 | 1,034.5 | 1.50× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,703.0 | 3,137.5 | 1.50× faster |
| Array method: reshape | 3 elements | 210.0 | 140.0 | 1.50× faster |
| Array method: prod | 1,024 elements | 1,800.5 | 1,200.1 | 1.50× faster |
| negative | 1,024 elements | 557.3 | 371.0 | 1.50× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 25,961.4 | 17,255.1 | 1.50× faster |
| Arguments: fromiter count | 512 Python integers | 10,283.7 | 6,807.6 | 1.51× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 1,123.5 | 740.9 | 1.52× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 4,324.5 | 2,845.5 | 1.52× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 21,783.0 | 14,310.0 | 1.52× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,024.5 | 2,643.0 | 1.52× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,933.5 | 2,582.0 | 1.52× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 17,898.5 | 11,742.0 | 1.52× faster |
| nonzero | 1,024 elements | 3,106.4 | 2,036.8 | 1.53× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,627.5 | 3,023.0 | 1.53× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,450.5 | 946.0 | 1.53× faster |
| Output reuse: power | 8 × 3, float64 | 1,069.7 | 697.0 | 1.53× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 21,328.5 | 13,895.0 | 1.53× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 4,900.5 | 3,192.0 | 1.54× faster |
| iterable | 3 elements | 129.2 | 84.0 | 1.54× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 21,740.5 | 14,114.0 | 1.54× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,209.0 | 2,082.0 | 1.54× faster |
| Output reuse: floor divide | 8 × 3, float64 | 889.3 | 576.8 | 1.54× faster |
| iterable | 1,024 elements | 129.0 | 83.6 | 1.54× faster |
| Arguments: transpose axes | 8 × 3, float64 | 478.7 | 309.5 | 1.55× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 19,734.5 | 12,738.0 | 1.55× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 1,118.4 | 719.9 | 1.55× faster |
| Arguments: transpose axes | 512 × 3, float64 | 482.7 | 310.4 | 1.56× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 1,090.5 | 701.0 | 1.56× faster |
| Arguments: take clip | 8 × 3, float64 | 1,037.8 | 664.8 | 1.56× faster |
| squeeze | 1 × 3 | 316.8 | 202.9 | 1.56× faster |
| Array protocol: unpickle | 1,024 int64 elements | 3,303.1 | 2,113.0 | 1.56× faster |
| concatenate | 1,024 elements | 1,038.2 | 663.9 | 1.56× faster |
| Output reuse: subtract | 512 × 3, float64 | 1,092.1 | 697.8 | 1.57× faster |
| Output reuse: logical and | 512 × 3, float64 | 3,689.2 | 2,351.3 | 1.57× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 1,662.0 | 1,059.0 | 1.57× faster |
| nvarray | 3 elements | 169.6 | 107.9 | 1.57× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 18,399.5 | 11,682.5 | 1.57× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 4,975.0 | 3,158.5 | 1.58× faster |
| zeros | 1,024 elements | 286.5 | 181.6 | 1.58× faster |
| Output reuse: abs | 512 × 3, float64 | 778.6 | 493.4 | 1.58× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,715.0 | 1,086.5 | 1.58× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,657.0 | 1,045.0 | 1.59× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,210.5 | 2,654.5 | 1.59× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,755.5 | 2,993.5 | 1.59× faster |
| Output reuse: logical not | 8 × 3, float64 | 404.5 | 254.4 | 1.59× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 1,852.0 | 1,163.0 | 1.59× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 836.7 | 523.7 | 1.60× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,237.0 | 2,022.5 | 1.60× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,038.5 | 3,147.5 | 1.60× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 19,189.0 | 11,974.5 | 1.60× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,157.5 | 2,592.0 | 1.60× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 18,898.0 | 11,762.0 | 1.61× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,516.5 | 943.0 | 1.61× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,508.0 | 937.5 | 1.61× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 4,106.0 | 2,550.0 | 1.61× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,766.0 | 2,956.5 | 1.61× faster |
| integer negative | 1,024 elements, int64 | 565.0 | 349.9 | 1.61× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 1,721.5 | 1,065.5 | 1.62× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 23,040.0 | 14,243.0 | 1.62× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 19,338.0 | 11,950.0 | 1.62× faster |
| Arguments: take wrap | 8 × 3, float64 | 1,045.1 | 645.8 | 1.62× faster |
| zeros | 3 elements | 169.8 | 104.9 | 1.62× faster |
| Arguments: stack axis | 512 × 3, float64 | 5,493.4 | 3,393.4 | 1.62× faster |
| Arguments: empty like shape | 8 × 3, float64 | 389.7 | 240.4 | 1.62× faster |
| float64 | scalar 1,024 | 147.4 | 90.8 | 1.62× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,293.0 | 2,641.5 | 1.63× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 18,831.0 | 11,580.5 | 1.63× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,458.0 | 896.0 | 1.63× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,484.5 | 910.0 | 1.63× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,463.0 | 895.0 | 1.63× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 7,893.5 | 4,826.5 | 1.64× faster |
| float64 | scalar 3 | 147.7 | 90.2 | 1.64× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,571.0 | 958.5 | 1.64× faster |
| empty | 3 elements | 167.4 | 102.0 | 1.64× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 964.0 | 586.5 | 1.64× faster |
| log | 1,024 elements | 6,108.0 | 3,712.2 | 1.65× faster |
| Output reuse: remainder | 8 × 3, float64 | 852.9 | 518.0 | 1.65× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,570.5 | 947.5 | 1.66× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,747.5 | 2,858.0 | 1.66× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 738.7 | 442.6 | 1.67× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,374.0 | 2,019.5 | 1.67× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 21,563.5 | 12,897.5 | 1.67× faster |
| atleast 1d | 1,024 elements | 272.2 | 162.6 | 1.67× faster |
| Output reuse: log | 512 × 3, float64 | 8,838.8 | 5,266.9 | 1.68× faster |
| frombuffer | 1,024 elements | 276.0 | 164.4 | 1.68× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 24,578.0 | 14,625.0 | 1.68× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 741.7 | 441.1 | 1.68× faster |
| ndim | 1,024 elements | 181.5 | 107.9 | 1.68× faster |
| atleast 1d | 3 elements | 274.4 | 163.1 | 1.68× faster |
| frombuffer | 3 elements | 277.1 | 164.6 | 1.68× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 17,176.0 | 10,201.0 | 1.68× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 6,150.5 | 3,642.5 | 1.69× faster |
| frombuffer.writable | 3 elements | 281.8 | 166.2 | 1.70× faster |
| ndim | 3 elements | 182.2 | 107.3 | 1.70× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 8,320.0 | 4,895.5 | 1.70× faster |
| flip | 3 elements | 436.8 | 257.0 | 1.70× faster |
| flatnonzero | 1,024 elements | 3,610.3 | 2,124.1 | 1.70× faster |
| flip | 1,024 elements | 436.7 | 256.7 | 1.70× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,509.0 | 884.5 | 1.71× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,534.0 | 898.5 | 1.71× faster |
| logical or | 1,024 elements | 1,628.2 | 949.7 | 1.71× faster |
| multiply | 3 elements | 369.6 | 215.5 | 1.72× faster |
| subtract | 3 elements | 368.6 | 214.9 | 1.72× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 24,016.0 | 13,962.5 | 1.72× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,716.0 | 997.0 | 1.72× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 22,138.5 | 12,851.5 | 1.72× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,567.0 | 909.0 | 1.72× faster |
| Array method: min | 1,024 elements | 728.1 | 421.8 | 1.73× faster |
| concatenate | 3 elements | 639.1 | 370.1 | 1.73× faster |
| fabs | 3 elements | 385.1 | 223.0 | 1.73× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 5,120.5 | 2,961.5 | 1.73× faster |
| exp | 1,024 elements | 6,013.6 | 3,477.9 | 1.73× faster |
| frombuffer.writable | 1,024 elements | 288.7 | 166.9 | 1.73× faster |
| Arguments: fromiter count | 8 Python integers | 742.8 | 429.3 | 1.73× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,533.0 | 885.0 | 1.73× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,841.6 | 1,058.1 | 1.74× faster |
| add | 3 elements | 370.6 | 212.9 | 1.74× faster |
| Arguments: round decimals | 8 × 3, float64 | 2,240.9 | 1,285.4 | 1.74× faster |
| integer operator.negative | 1,024 elements, int64 | 594.4 | 340.8 | 1.74× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,252.5 | 716.5 | 1.75× faster |
| copysign | 1,024 elements | 1,284.4 | 734.5 | 1.75× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 1,096.1 | 625.7 | 1.75× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,549.5 | 883.0 | 1.75× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 21,855.5 | 12,451.0 | 1.76× faster |
| Arguments: take clip | 512 × 3, float64 | 2,540.7 | 1,446.5 | 1.76× faster |
| Output reuse: exp | 512 × 3, float64 | 8,659.8 | 4,930.2 | 1.76× faster |
| Output reuse: argmin | 512 × 3, float64 | 4,043.7 | 2,299.1 | 1.76× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,264.0 | 718.0 | 1.76× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 3,914.5 | 2,219.5 | 1.76× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,992.0 | 1,694.5 | 1.77× faster |
| in-place floor divide | 1,024 elements | 2,061.5 | 1,164.5 | 1.77× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 16,916.5 | 9,555.0 | 1.77× faster |
| Array protocol: unpickle | 3 int64 elements | 2,827.5 | 1,596.6 | 1.77× faster |
| diagonal | 1 × 3 | 636.5 | 359.1 | 1.77× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 8,871.0 | 4,998.5 | 1.77× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,240.5 | 698.5 | 1.78× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 8,315.5 | 4,680.5 | 1.78× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 6,699.0 | 3,764.5 | 1.78× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 21,979.5 | 12,340.5 | 1.78× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,259.0 | 706.5 | 1.78× faster |
| take | 1,024 elements | 2,358.1 | 1,323.2 | 1.78× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 25,812.0 | 14,483.0 | 1.78× faster |
| fromiter | 3 elements | 594.4 | 333.5 | 1.78× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 9,105.0 | 5,106.0 | 1.78× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,266.5 | 709.5 | 1.79× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,276.5 | 715.0 | 1.79× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,315.0 | 735.5 | 1.79× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 953.0 | 532.5 | 1.79× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,317.0 | 735.5 | 1.79× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 8,587.0 | 4,778.0 | 1.80× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 3,935.5 | 2,187.5 | 1.80× faster |
| Output reuse: add | 512 × 3, float64 | 1,089.8 | 604.7 | 1.80× faster |
| where(condition): 1d | 8 elements | 391.7 | 217.3 | 1.80× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,278.5 | 707.5 | 1.81× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 25,988.5 | 14,381.5 | 1.81× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,285.0 | 711.0 | 1.81× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,939.5 | 2,179.0 | 1.81× faster |
| size | 1,024 elements | 219.6 | 121.2 | 1.81× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,349.5 | 744.5 | 1.81× faster |
| size | 3 elements | 219.9 | 121.3 | 1.81× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 23,335.0 | 12,870.0 | 1.81× faster |
| array | 3 elements | 336.9 | 185.5 | 1.82× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,829.0 | 2,658.0 | 1.82× faster |
| interp.periodic | 1,024 elements | 39,482.1 | 21,727.8 | 1.82× faster |
| diagonal | 32 × 32 | 652.3 | 358.5 | 1.82× faster |
| Arguments: empty like shape | 512 × 3, float64 | 439.8 | 241.7 | 1.82× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,064.5 | 2,233.0 | 1.82× faster |
| Arguments: stack dtype | 512 × 3, float64 | 3,905.8 | 2,143.7 | 1.82× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,936.5 | 2,705.5 | 1.82× faster |
| Output reuse: left shift | 512 × 3, int64 | 1,171.1 | 641.0 | 1.83× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,836.5 | 2,647.0 | 1.83× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,882.5 | 2,670.5 | 1.83× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,869.0 | 1,569.0 | 1.83× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1,257.5 | 687.5 | 1.83× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 460.2 | 251.6 | 1.83× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 3,995.5 | 2,184.0 | 1.83× faster |
| copysign | 3 elements | 421.6 | 230.2 | 1.83× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 18,536.0 | 10,117.0 | 1.83× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 5,126.5 | 2,792.0 | 1.84× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,329.5 | 723.5 | 1.84× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,268.0 | 689.5 | 1.84× faster |
| Output reuse: stack | 512 × 3, float64 | 7,363.1 | 3,996.5 | 1.84× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 5,521.0 | 2,996.5 | 1.84× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,799.0 | 2,604.5 | 1.84× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,286.0 | 697.5 | 1.84× faster |
| Output reuse: radians | 8 × 3, float64 | 404.5 | 219.3 | 1.84× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 1,002.5 | 543.5 | 1.84× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,288.0 | 698.0 | 1.85× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 451.8 | 244.4 | 1.85× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,345.0 | 727.5 | 1.85× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,311.0 | 708.5 | 1.85× faster |
| Output reuse: clip | 512 × 3, float64 | 2,647.4 | 1,429.0 | 1.85× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 22,977.5 | 12,396.0 | 1.85× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 17,403.0 | 9,388.0 | 1.85× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,351.5 | 1,807.0 | 1.85× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 3,193.8 | 1,719.8 | 1.86× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 377.7 | 203.2 | 1.86× faster |
| Array method: max | 1,024 elements | 737.3 | 396.6 | 1.86× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 4,093.5 | 2,195.5 | 1.86× faster |
| var | 1,024 elements | 11,243.9 | 6,023.9 | 1.87× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 18,962.0 | 10,149.0 | 1.87× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,314.0 | 702.5 | 1.87× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,294.0 | 691.5 | 1.87× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,370.5 | 3,402.0 | 1.87× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 24,186.5 | 12,907.0 | 1.87× faster |
| Output reuse: multiply | 512 × 3, float64 | 1,118.7 | 596.9 | 1.87× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,953.5 | 2,640.0 | 1.88× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,180.5 | 629.0 | 1.88× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 3,820.0 | 2,033.5 | 1.88× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 5,103.0 | 2,716.0 | 1.88× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,359.0 | 723.0 | 1.88× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 3,054.5 | 1,624.0 | 1.88× faster |
| Array protocol: pickle | 1,024 int64 elements | 4,669.1 | 2,481.9 | 1.88× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,947.0 | 2,623.0 | 1.89× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,295.0 | 686.5 | 1.89× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 21,106.0 | 11,183.5 | 1.89× faster |
| bitwise and | 1,024 elements | 694.4 | 367.9 | 1.89× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,331.0 | 703.0 | 1.89× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,314.0 | 694.0 | 1.89× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 5,270.5 | 2,783.5 | 1.89× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 1,062.5 | 559.5 | 1.90× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,206.5 | 2,740.0 | 1.90× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 12,333.5 | 6,489.0 | 1.90× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 5,139.5 | 2,704.0 | 1.90× faster |
| sin out | 8 elements | 428.0 | 225.1 | 1.90× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 1,326.0 | 697.0 | 1.90× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 1,172.0 | 615.5 | 1.90× faster |
| searchsorted | 1,024 elements | 13,745.5 | 7,218.2 | 1.90× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 503.0 | 264.0 | 1.91× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 26,970.2 | 14,144.9 | 1.91× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 2,356.5 | 1,235.0 | 1.91× faster |
| empty | 1,024 elements | 219.1 | 114.8 | 1.91× faster |
| bitwise xor | 1,024 elements | 701.7 | 367.5 | 1.91× faster |
| Array method: copy | 3 elements | 243.3 | 127.4 | 1.91× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,093.0 | 572.0 | 1.91× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 18,410.0 | 9,632.5 | 1.91× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,359.0 | 711.0 | 1.91× faster |
| bitwise or | 1,024 elements | 700.1 | 366.2 | 1.91× faster |
| nvarray | 1,024 elements | 323.5 | 169.1 | 1.91× faster |
| logical xor | 3 elements | 370.1 | 193.4 | 1.91× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 5,389.0 | 2,813.5 | 1.92× faster |
| Arguments: tobytes order | 512 × 3, float64 | 1,000.3 | 521.8 | 1.92× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,726.0 | 3,508.0 | 1.92× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 4,388.0 | 2,285.0 | 1.92× faster |
| Arguments: bincount weights | 8 elements | 538.8 | 280.2 | 1.92× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,977.5 | 2,587.5 | 1.92× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,649.5 | 2,936.0 | 1.92× faster |
| Array method: flatten | 3 elements | 248.0 | 128.8 | 1.93× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 1,026.3 | 533.0 | 1.93× faster |
| 2D vector subtraction | pre-existing rows | 395.4 | 205.3 | 1.93× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,268.5 | 2,213.0 | 1.93× faster |
| fmax | 3 elements | 452.7 | 234.7 | 1.93× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 1,307.5 | 676.0 | 1.93× faster |
| 2D vector addition | pre-existing rows | 398.3 | 205.8 | 1.94× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 4,160.0 | 2,149.0 | 1.94× faster |
| fmin | 3 elements | 455.2 | 235.0 | 1.94× faster |
| 2D vector component-wise multiplication | pre-existing rows | 398.7 | 205.8 | 1.94× faster |
| indices | 32 × 32 | 3,659.5 | 1,888.6 | 1.94× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 2,288.0 | 1,180.0 | 1.94× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,393.0 | 2,779.5 | 1.94× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 4,004.0 | 2,063.5 | 1.94× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 4,133.0 | 2,129.0 | 1.94× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,388.0 | 1,744.0 | 1.94× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,141.5 | 2,646.5 | 1.94× faster |
| 3D vector subtraction | pre-existing rows | 396.2 | 203.3 | 1.95× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 467.0 | 239.5 | 1.95× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 3,349.5 | 1,715.5 | 1.95× faster |
| rad2deg | 3 elements | 327.1 | 167.5 | 1.95× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 482.5 | 247.0 | 1.95× faster |
| 3D vector addition | pre-existing rows | 399.1 | 204.1 | 1.96× faster |
| logical or | 3 elements | 374.0 | 191.2 | 1.96× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 3,951.5 | 2,019.0 | 1.96× faster |
| empty like | 3 elements | 316.2 | 161.5 | 1.96× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 4,622.5 | 2,360.5 | 1.96× faster |
| bincount | 3 elements | 379.8 | 193.9 | 1.96× faster |
| 3D vector component-wise multiplication | pre-existing rows | 399.2 | 203.4 | 1.96× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,829.5 | 2,962.0 | 1.97× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 473.5 | 240.5 | 1.97× faster |
| bitwise not | 1,024 elements | 585.4 | 296.8 | 1.97× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,163.5 | 2,617.5 | 1.97× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 3,286.0 | 1,665.5 | 1.97× faster |
| sinh | 3 elements | 421.0 | 213.0 | 1.98× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,380.5 | 698.0 | 1.98× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 5,615.0 | 2,837.0 | 1.98× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 7,191.5 | 3,631.5 | 1.98× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,073.5 | 541.0 | 1.98× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,351.5 | 681.0 | 1.98× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,974.5 | 1,495.0 | 1.99× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 3,311.0 | 1,663.0 | 1.99× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 4,630.5 | 2,323.5 | 1.99× faster |
| arcsinh | 3 elements | 429.7 | 215.6 | 1.99× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,427.0 | 715.5 | 1.99× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 4,707.5 | 2,359.0 | 2.00× faster |
| radians | 3 elements | 328.7 | 164.7 | 2.00× faster |
| operator.xor | 1,024 elements | 729.8 | 365.5 | 2.00× faster |
| Output reuse: take | 8 × 3, float64 | 1,656.3 | 829.1 | 2.00× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,023.0 | 3,013.0 | 2.00× faster |
| divide | 3 elements | 357.2 | 178.5 | 2.00× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,200.0 | 599.5 | 2.00× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,980.0 | 1,487.5 | 2.00× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,108.0 | 552.5 | 2.01× faster |
| true divide | 3 elements | 356.9 | 177.8 | 2.01× faster |
| deg2rad | 3 elements | 328.9 | 163.8 | 2.01× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,020.5 | 2,997.5 | 2.01× faster |
| Output reuse: concatenate | 8 × 3, float64 | 802.1 | 399.2 | 2.01× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 5,068.0 | 2,521.5 | 2.01× faster |
| abs | 1,024 elements | 591.5 | 294.2 | 2.01× faster |
| arctan2 | 3 elements | 403.4 | 200.6 | 2.01× faster |
| bitwise invert | 1,024 elements | 600.0 | 298.3 | 2.01× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,866.5 | 1,425.0 | 2.01× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,096.0 | 2,035.5 | 2.01× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 21,218.5 | 10,531.5 | 2.01× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,330.5 | 1,652.5 | 2.02× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 544.0 | 2.02× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 7,543.0 | 3,729.0 | 2.02× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 22,594.0 | 11,154.5 | 2.03× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 787.5 | 388.2 | 2.03× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,178.5 | 3,043.0 | 2.03× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 4,676.5 | 2,300.0 | 2.03× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,956.0 | 2,927.5 | 2.03× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,350.5 | 1,646.5 | 2.03× faster |
| expm1 | 3 elements | 400.3 | 196.6 | 2.04× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,997.5 | 1,471.5 | 2.04× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 783.3 | 384.2 | 2.04× faster |
| rint | 3 elements | 384.9 | 188.4 | 2.04× faster |
| cumprod | 1,024 elements | 5,198.5 | 2,543.6 | 2.04× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,498.5 | 2,688.0 | 2.05× faster |
| degrees | 3 elements | 344.8 | 168.5 | 2.05× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,092.5 | 533.5 | 2.05× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,129.5 | 2,015.5 | 2.05× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,995.0 | 1,460.5 | 2.05× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 1,144.0 | 557.0 | 2.05× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 1,104.5 | 537.5 | 2.05× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 12,342.5 | 6,006.0 | 2.06× faster |
| vector norm: ord=2, axis=0 | 512 elements | 2,318.2 | 1,127.7 | 2.06× faster |
| var | 3 elements | 9,586.4 | 4,662.1 | 2.06× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 3,722.5 | 1,809.5 | 2.06× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 22,601.0 | 10,980.5 | 2.06× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 501.5 | 243.5 | 2.06× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 1,130.0 | 548.5 | 2.06× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,284.5 | 623.0 | 2.06× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,354.0 | 655.5 | 2.07× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,161.5 | 2,498.0 | 2.07× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,569.0 | 759.0 | 2.07× faster |
| Output reuse: divide | 8 × 3, float64 | 681.3 | 329.3 | 2.07× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,627.0 | 2,707.5 | 2.08× faster |
| 3D vector component-wise division | pre-existing rows | 386.0 | 185.7 | 2.08× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 6,077.0 | 2,923.5 | 2.08× faster |
| integer operator.invert | 1,024 elements, int64 | 607.9 | 292.2 | 2.08× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,322.5 | 635.5 | 2.08× faster |
| integer operator.subtract | 1,024 elements, int64 | 731.5 | 351.4 | 2.08× faster |
| integer floor divide | 3 elements, int64 | 383.9 | 184.4 | 2.08× faster |
| absolute | 1,024 elements | 612.6 | 294.1 | 2.08× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 2,363.5 | 1,134.5 | 2.08× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,255.0 | 2,042.0 | 2.08× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 3,851.5 | 1,846.5 | 2.09× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,095.0 | 2,922.0 | 2.09× faster |
| where(condition): 2d | 8 × 2 | 708.4 | 339.6 | 2.09× faster |
| fmin.different | 3 elements | 413.2 | 197.8 | 2.09× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 4,517.0 | 2,162.0 | 2.09× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 4,865.5 | 2,328.0 | 2.09× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 4,523.5 | 2,163.5 | 2.09× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 4,746.5 | 2,268.0 | 2.09× faster |
| atleast 2d | 3 elements | 529.2 | 252.2 | 2.10× faster |
| Array method: copy | 1,024 elements | 400.0 | 190.6 | 2.10× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,363.5 | 648.5 | 2.10× faster |
| atleast 2d | 1,024 elements | 531.6 | 252.5 | 2.11× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,321.0 | 2,525.5 | 2.11× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,124.0 | 533.0 | 2.11× faster |
| log10 | 3 elements | 412.5 | 195.6 | 2.11× faster |
| log1p | 3 elements | 404.7 | 191.7 | 2.11× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,402.0 | 664.0 | 2.11× faster |
| prod | 1,024 elements | 2,408.3 | 1,140.4 | 2.11× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,112.5 | 1,947.0 | 2.11× faster |
| ceil | 3 elements | 338.7 | 160.3 | 2.11× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,311.0 | 1,566.5 | 2.11× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 6,821.5 | 3,226.5 | 2.11× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 6,799.0 | 3,214.5 | 2.12× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 513.0 | 242.5 | 2.12× faster |
| Output reuse: ceil | 8 × 3, float64 | 385.7 | 182.2 | 2.12× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 4,562.5 | 2,154.5 | 2.12× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 31,736.0 | 14,983.0 | 2.12× faster |
| invert | 3 elements | 337.3 | 159.2 | 2.12× faster |
| operator.divmod | 3 elements | 995.9 | 469.9 | 2.12× faster |
| integer divmod | 3 elements, int64 | 959.1 | 452.2 | 2.12× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 5,685.0 | 2,675.0 | 2.13× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,202.0 | 1,504.5 | 2.13× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 1,085.5 | 509.5 | 2.13× faster |
| arcsin | 3 elements | 399.1 | 187.3 | 2.13× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,998.5 | 1,406.5 | 2.13× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,816.0 | 2,259.0 | 2.13× faster |
| integer mod | 3 elements, int64 | 383.1 | 179.6 | 2.13× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,418.5 | 665.0 | 2.13× faster |
| column stack | 1,024 elements | 2,792.0 | 1,308.6 | 2.13× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,409.0 | 660.0 | 2.13× faster |
| integer remainder | 3 elements, int64 | 383.1 | 179.4 | 2.14× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,942.5 | 908.0 | 2.14× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 24,960.5 | 11,665.0 | 2.14× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,346.0 | 1,563.5 | 2.14× faster |
| Array method: astype | 3 elements | 309.3 | 144.4 | 2.14× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,616.0 | 754.0 | 2.14× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,112.5 | 519.0 | 2.14× faster |
| Output reuse: add | 8 × 3, float64 | 686.4 | 319.9 | 2.15× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,500.0 | 2,093.0 | 2.15× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 3,638.5 | 1,692.0 | 2.15× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 12,289.0 | 5,714.5 | 2.15× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,236.0 | 574.0 | 2.15× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,554.5 | 2,114.5 | 2.15× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,799.0 | 2,226.5 | 2.16× faster |
| Output reuse: concatenate | 512 × 3, float64 | 5,355.9 | 2,482.1 | 2.16× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 786.7 | 364.1 | 2.16× faster |
| Arguments: sort descending | 512 × 3, float64 | 12,839.9 | 5,942.2 | 2.16× faster |
| Output reuse: fmax | 512 × 3, float64 | 1,459.7 | 675.4 | 2.16× faster |
| log2 | 3 elements | 401.5 | 185.7 | 2.16× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 5,135.0 | 2,375.0 | 2.16× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,628.5 | 753.0 | 2.16× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,693.5 | 2,167.0 | 2.17× faster |
| exp | 3 elements | 399.7 | 184.5 | 2.17× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,293.0 | 1,520.0 | 2.17× faster |
| squeeze | 1 × 16 × 64 | 322.0 | 148.6 | 2.17× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,533.5 | 1,629.5 | 2.17× faster |
| Array method: flatten | 1,024 elements | 414.8 | 191.2 | 2.17× faster |
| arctan | 3 elements | 400.0 | 184.2 | 2.17× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,317.5 | 1,527.0 | 2.17× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,426.0 | 656.0 | 2.17× faster |
| log | 3 elements | 399.0 | 183.5 | 2.17× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,157.0 | 532.0 | 2.17× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,118.0 | 513.5 | 2.18× faster |
| Output reuse: subtract | 8 × 3, float64 | 687.0 | 315.5 | 2.18× faster |
| Output reuse: rint | 8 × 3, float64 | 375.1 | 172.2 | 2.18× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 50,128.0 | 22,974.5 | 2.18× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 1,475.4 | 673.9 | 2.19× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,364.5 | 1,536.5 | 2.19× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,153.0 | 526.5 | 2.19× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,821.5 | 2,201.0 | 2.19× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,348.0 | 1,983.5 | 2.19× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 6,926.0 | 3,153.0 | 2.20× faster |
| Output reuse: isfinite | 8 × 3, float64 | 398.8 | 181.4 | 2.20× faster |
| bitwise and | 3 elements | 363.5 | 165.3 | 2.20× faster |
| arcsinh | 1,024 elements | 17,044.4 | 7,750.1 | 2.20× faster |
| Output reuse: fmin | 512 × 3, float64 | 1,477.9 | 671.8 | 2.20× faster |
| Output reuse: floor | 8 × 3, float64 | 393.1 | 178.6 | 2.20× faster |
| empty like | 1,024 elements | 357.9 | 162.1 | 2.21× faster |
| right shift | 3 elements | 366.2 | 165.8 | 2.21× faster |
| Array protocol: reversed | 1,024 int64 elements | 26,438.9 | 11,969.1 | 2.21× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,787.0 | 2,167.0 | 2.21× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,060.6 | 480.1 | 2.21× faster |
| integer equal | 3 elements, int64 | 364.5 | 164.9 | 2.21× faster |
| Arguments: argsort descending | 512 × 3, float64 | 13,401.5 | 6,057.5 | 2.21× faster |
| bitwise or | 3 elements | 364.4 | 164.7 | 2.21× faster |
| integer not equal | 3 elements, int64 | 364.8 | 164.8 | 2.21× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,151.5 | 520.0 | 2.21× faster |
| integer less equal | 3 elements, int64 | 364.7 | 164.6 | 2.22× faster |
| Output reuse: signbit | 8 × 3, float64 | 386.2 | 174.1 | 2.22× faster |
| Output reuse: sqrt | 8 × 3, float64 | 383.5 | 172.8 | 2.22× faster |
| Output reuse: sign | 8 × 3, float64 | 410.8 | 185.1 | 2.22× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,992.0 | 1,347.5 | 2.22× faster |
| floor | 3 elements | 338.7 | 152.5 | 2.22× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 5,430.4 | 2,444.9 | 2.22× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,134.5 | 510.5 | 2.22× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,619.5 | 1,628.0 | 2.22× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,454.0 | 653.5 | 2.22× faster |
| integer less | 3 elements, int64 | 365.1 | 164.0 | 2.23× faster |
| integer greater equal | 3 elements, int64 | 367.5 | 165.0 | 2.23× faster |
| integer power | 3 elements, int64 | 363.5 | 163.1 | 2.23× faster |
| bitwise xor | 3 elements | 368.9 | 165.3 | 2.23× faster |
| hypot | 3 elements | 375.9 | 168.4 | 2.23× faster |
| integer pow | 3 elements, int64 | 363.9 | 163.0 | 2.23× faster |
| integer greater | 3 elements, int64 | 366.4 | 164.0 | 2.23× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,128.0 | 503.5 | 2.24× faster |
| Output reuse: multiply | 8 × 3, float64 | 707.3 | 315.7 | 2.24× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 50,522.5 | 22,536.5 | 2.24× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,174.0 | 523.0 | 2.24× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 1,130.5 | 503.5 | 2.25× faster |
| Output reuse: invert | 8 × 3, int64 | 376.1 | 167.5 | 2.25× faster |
| equal | 3 elements | 379.1 | 168.7 | 2.25× faster |
| greater equal | 3 elements | 378.7 | 168.5 | 2.25× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,977.0 | 879.5 | 2.25× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 3,925.5 | 1,746.0 | 2.25× faster |
| Arguments: take wrap | 512 × 3, float64 | 3,186.4 | 1,416.7 | 2.25× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,760.0 | 2,115.0 | 2.25× faster |
| Output reuse: isnan | 8 × 3, float64 | 398.6 | 177.0 | 2.25× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,361.5 | 1,936.5 | 2.25× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 3,127.2 | 1,385.7 | 2.26× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,530.5 | 2,007.5 | 2.26× faster |
| Output reuse: isinf | 8 × 3, float64 | 399.0 | 176.7 | 2.26× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,901.0 | 2,170.0 | 2.26× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,121.0 | 496.0 | 2.26× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,898.5 | 2,164.0 | 2.26× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,008.5 | 1,770.0 | 2.26× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 25,363.5 | 11,199.0 | 2.26× faster |
| not equal | 3 elements | 377.5 | 166.6 | 2.27× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,729.5 | 1,203.0 | 2.27× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,834.0 | 1,688.0 | 2.27× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,150.5 | 506.5 | 2.27× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 1,819.5 | 801.0 | 2.27× faster |
| Array protocol: pickle | 3 int64 elements | 4,196.2 | 1,847.1 | 2.27× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 18,858.0 | 8,287.0 | 2.28× faster |
| less equal | 3 elements | 377.3 | 165.8 | 2.28× faster |
| Arguments: interp period | 512 elements | 16,725.2 | 7,347.2 | 2.28× faster |
| left shift | 3 elements | 372.3 | 163.5 | 2.28× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,599.0 | 702.0 | 2.28× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,100.0 | 2,238.0 | 2.28× faster |
| where(condition): 1d | 512 elements | 1,481.8 | 650.2 | 2.28× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,249.5 | 548.0 | 2.28× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 18,881.0 | 8,278.0 | 2.28× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 3,802.0 | 1,665.5 | 2.28× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 1,138.0 | 498.0 | 2.29× faster |
| greater | 3 elements | 379.4 | 166.0 | 2.29× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 5,001.5 | 2,184.0 | 2.29× faster |
| less | 3 elements | 379.2 | 165.5 | 2.29× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,659.5 | 2,032.5 | 2.29× faster |
| all | 1,024 elements | 2,008.0 | 875.8 | 2.29× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,436.5 | 1,498.5 | 2.29× faster |
| signbit | 3 elements | 393.1 | 171.3 | 2.29× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,418.0 | 617.5 | 2.30× faster |
| 2D vector component-wise division | pre-existing rows | 385.3 | 167.7 | 2.30× faster |
| sqrt out | 8 elements | 374.6 | 162.9 | 2.30× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,381.5 | 1,463.0 | 2.31× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,351.0 | 1,449.0 | 2.31× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 832.2 | 359.5 | 2.31× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 3,822.0 | 1,650.0 | 2.32× faster |
| array split | 1,024 elements | 6,631.5 | 2,862.1 | 2.32× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,006.0 | 2,159.0 | 2.32× faster |
| amin | 1,024 elements | 1,619.6 | 698.3 | 2.32× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,320.5 | 569.0 | 2.32× faster |
| Output reuse: abs | 8 × 3, float64 | 397.1 | 171.1 | 2.32× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 25,987.5 | 11,195.5 | 2.32× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 1,142.5 | 492.0 | 2.32× faster |
| Output reuse: negative | 8 × 3, float64 | 397.0 | 170.9 | 2.32× faster |
| Output reuse: positive | 8 × 3, float64 | 392.9 | 169.0 | 2.32× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 18,330.5 | 7,884.5 | 2.32× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 18,330.0 | 7,874.0 | 2.33× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,258.0 | 538.5 | 2.34× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 26,480.1 | 11,320.6 | 2.34× faster |
| sin | 3 elements | 341.7 | 146.0 | 2.34× faster |
| isnan | 3 elements | 405.2 | 173.1 | 2.34× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 5,055.5 | 2,159.0 | 2.34× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 759.5 | 323.5 | 2.35× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,292.5 | 550.5 | 2.35× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 2,129.5 | 906.5 | 2.35× faster |
| operator.floordiv | 3 elements | 416.7 | 177.1 | 2.35× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 4,057.0 | 1,722.8 | 2.35× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 3,358.5 | 1,426.0 | 2.36× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 1,147.5 | 487.0 | 2.36× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 1,482.3 | 628.1 | 2.36× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 1,164.5 | 493.0 | 2.36× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,184.0 | 501.0 | 2.36× faster |
| minimum | 3 elements | 381.5 | 161.4 | 2.36× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,902.5 | 1,227.0 | 2.37× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 17,849.0 | 7,543.5 | 2.37× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,300.0 | 548.5 | 2.37× faster |
| squared distance | 1,024 elements | 1,663.5 | 701.3 | 2.37× faster |
| maximum | 3 elements | 381.0 | 160.6 | 2.37× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 758.0 | 319.5 | 2.37× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,285.5 | 541.5 | 2.37× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,159.0 | 488.0 | 2.38× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 25,809.5 | 10,852.0 | 2.38× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 7,898.5 | 3,320.0 | 2.38× faster |
| logical and | 3 elements | 373.3 | 156.8 | 2.38× faster |
| integer multiply | 3 elements, int64 | 367.4 | 154.3 | 2.38× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,282.5 | 538.5 | 2.38× faster |
| integer operator.remainder | 3 elements, int64 | 407.3 | 171.0 | 2.38× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,346.5 | 1,823.5 | 2.38× faster |
| where | 1,024 elements | 1,721.4 | 722.0 | 2.38× faster |
| array equiv | 1,024 elements | 2,072.3 | 869.0 | 2.38× faster |
| Output reuse: isneginf | 512 × 3, float64 | 1,985.6 | 832.3 | 2.39× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,391.5 | 583.0 | 2.39× faster |
| Output reuse: fabs | 8 × 3, float64 | 404.3 | 169.3 | 2.39× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,063.0 | 2,120.0 | 2.39× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,300.5 | 544.0 | 2.39× faster |
| array equal | 1,024 elements | 1,703.2 | 711.5 | 2.39× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,282.5 | 535.5 | 2.39× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,904.5 | 2,046.5 | 2.40× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 3,980.0 | 1,660.5 | 2.40× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,839.0 | 766.5 | 2.40× faster |
| isfinite | 3 elements | 409.4 | 170.5 | 2.40× faster |
| isinf | 3 elements | 409.7 | 170.5 | 2.40× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 2,200.7 | 915.5 | 2.40× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,244.5 | 516.5 | 2.41× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,496.5 | 621.0 | 2.41× faster |
| arccos | 3 elements | 337.3 | 139.8 | 2.41× faster |
| split | 1,024 elements | 7,146.9 | 2,959.2 | 2.42× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,258.0 | 520.5 | 2.42× faster |
| result type | 3 elements | 183.7 | 76.0 | 2.42× faster |
| argmax | 1,024 elements | 1,246.3 | 515.1 | 2.42× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 3,854.0 | 1,592.5 | 2.42× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,287.0 | 531.0 | 2.42× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,799.4 | 742.4 | 2.42× faster |
| shape | 3 elements | 203.6 | 84.0 | 2.42× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,294.3 | 532.0 | 2.43× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,511.0 | 1,853.5 | 2.43× faster |
| Output reuse: left shift | 8 × 3, int64 | 774.3 | 318.1 | 2.43× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,285.0 | 527.5 | 2.44× faster |
| integer add | 3 elements, int64 | 378.4 | 155.2 | 2.44× faster |
| cos | 3 elements | 358.5 | 146.9 | 2.44× faster |
| integer pow | 1,024 elements, int64 | 2,393.0 | 980.1 | 2.44× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 757.0 | 310.0 | 2.44× faster |
| Arguments: astype copy | 512 × 3, float64 | 282.8 | 115.8 | 2.44× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,387.5 | 568.0 | 2.44× faster |
| integer power | 1,024 elements, int64 | 2,392.3 | 979.3 | 2.44× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,269.5 | 519.5 | 2.44× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,523.5 | 1,851.0 | 2.44× faster |
| Output reuse: right shift | 8 × 3, int64 | 783.0 | 320.0 | 2.45× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 2,427.9 | 992.1 | 2.45× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,422.5 | 2,215.5 | 2.45× faster |
| shape | 1,024 elements | 204.3 | 83.2 | 2.46× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,861.0 | 1,162.5 | 2.46× faster |
| divmod | 3 elements | 951.8 | 386.3 | 2.46× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,441.5 | 585.0 | 2.46× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 3,951.0 | 1,602.5 | 2.47× faster |
| result type | 1,024 elements | 183.8 | 74.5 | 2.47× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,343.5 | 544.5 | 2.47× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,428.0 | 578.5 | 2.47× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 8,445.0 | 3,415.5 | 2.47× faster |
| integer operator.power | 3 elements, int64 | 385.5 | 155.8 | 2.47× faster |
| Array protocol: iter | 1,024 int64 elements | 29,435.5 | 11,889.7 | 2.48× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,473.0 | 2,210.0 | 2.48× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,020.5 | 1,218.5 | 2.48× faster |
| integer operator.power | 1,024 elements, int64 | 2,413.6 | 973.6 | 2.48× faster |
| copy | 3 elements | 485.8 | 195.8 | 2.48× faster |
| integer operator.not equal | 3 elements, int64 | 393.8 | 158.6 | 2.48× faster |
| integer operator.less equal | 3 elements, int64 | 394.3 | 158.8 | 2.48× faster |
| Output reuse: round | 8 × 3, float64 | 952.0 | 383.3 | 2.48× faster |
| integer operator.equal | 3 elements, int64 | 394.6 | 158.8 | 2.48× faster |
| integer operator.less | 3 elements, int64 | 394.2 | 158.4 | 2.49× faster |
| integer operator.greater equal | 3 elements, int64 | 395.0 | 158.7 | 2.49× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,895.5 | 1,163.0 | 2.49× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 7,940.5 | 3,189.0 | 2.49× faster |
| isscalar | 3 elements | 671.7 | 269.6 | 2.49× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,301.5 | 522.0 | 2.49× faster |
| integer operator.greater | 3 elements, int64 | 394.0 | 158.0 | 2.49× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,515.5 | 1,809.5 | 2.50× faster |
| arcsin | 1,024 elements | 6,250.7 | 2,504.3 | 2.50× faster |
| arctan | 1,024 elements | 6,248.5 | 2,502.9 | 2.50× faster |
| isscalar | 1,024 elements | 673.5 | 269.7 | 2.50× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 21,175.0 | 8,478.0 | 2.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 937.0 | 375.0 | 2.50× faster |
| integer operator.bitwise and | 3 elements, int64 | 394.7 | 157.7 | 2.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 946.5 | 378.0 | 2.50× faster |
| Output reuse: vecdot | 8 × 3, float64 | 946.4 | 377.3 | 2.51× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,337.0 | 532.5 | 2.51× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 944.5 | 376.0 | 2.51× faster |
| integer operator.bitwise or | 3 elements, int64 | 393.4 | 156.6 | 2.51× faster |
| log1p | 1,024 elements | 8,388.2 | 3,337.9 | 2.51× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,395.0 | 554.5 | 2.52× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 24,233.5 | 9,631.0 | 2.52× faster |
| bitwise not | 3 elements | 331.0 | 131.5 | 2.52× faster |
| tan | 3 elements | 371.3 | 147.5 | 2.52× faster |
| bitwise invert | 3 elements | 331.1 | 131.5 | 2.52× faster |
| positive | 3 elements | 334.7 | 132.9 | 2.52× faster |
| Arguments: tobytes order | 8 × 3, float64 | 382.0 | 151.6 | 2.52× faster |
| Output reuse: arctan | 512 × 3, float64 | 8,879.3 | 3,521.2 | 2.52× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,325.5 | 525.5 | 2.52× faster |
| integer subtract | 3 elements, int64 | 418.2 | 165.6 | 2.53× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 24,167.5 | 9,569.5 | 2.53× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,862.0 | 1,529.0 | 2.53× faster |
| operator.xor | 3 elements | 399.9 | 158.3 | 2.53× faster |
| operator.right shift | 3 elements | 400.9 | 158.4 | 2.53× faster |
| matmul | 1,024 elements | 842.4 | 332.5 | 2.53× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,347.5 | 530.5 | 2.54× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,048.5 | 1,593.5 | 2.54× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 1,855.5 | 729.5 | 2.54× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,386.5 | 545.0 | 2.54× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,974.0 | 1,561.5 | 2.54× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,294.0 | 2,079.5 | 2.55× faster |
| sign | 3 elements | 341.7 | 134.2 | 2.55× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 23,368.5 | 9,176.5 | 2.55× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,337.5 | 525.0 | 2.55× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 940.5 | 369.0 | 2.55× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,318.0 | 517.0 | 2.55× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,423.0 | 557.5 | 2.55× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,378.5 | 540.0 | 2.55× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,313.5 | 514.5 | 2.55× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 712.5 | 279.0 | 2.55× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,097.5 | 1,212.5 | 2.55× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,909.0 | 1,530.0 | 2.55× faster |
| in-place right shift | 1,024 elements | 1,356.0 | 530.5 | 2.56× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,433.5 | 560.5 | 2.56× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,982.0 | 1,165.5 | 2.56× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 17,959.5 | 7,015.0 | 2.56× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,572.5 | 1,786.0 | 2.56× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 696.5 | 272.0 | 2.56× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,506.5 | 587.0 | 2.57× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,371.5 | 534.0 | 2.57× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,483.0 | 577.0 | 2.57× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 23,736.5 | 9,226.5 | 2.57× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 13,450.0 | 5,218.5 | 2.58× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 923.0 | 358.0 | 2.58× faster |
| integer negative | 3 elements, int64 | 343.2 | 133.1 | 2.58× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,332.0 | 516.5 | 2.58× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,310.0 | 1,670.5 | 2.58× faster |
| array split | 3 elements | 5,850.3 | 2,265.7 | 2.58× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,407.5 | 545.0 | 2.58× faster |
| log2 | 1,024 elements | 7,407.3 | 2,867.7 | 2.58× faster |
| integer maximum | 3 elements, int64 | 371.7 | 143.9 | 2.58× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,113.5 | 1,204.5 | 2.58× faster |
| integer minimum | 3 elements, int64 | 371.0 | 143.5 | 2.59× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,539.0 | 2,139.5 | 2.59× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 789.0 | 304.5 | 2.59× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,266.0 | 488.5 | 2.59× faster |
| logical not | 3 elements | 343.2 | 132.4 | 2.59× faster |
| Output reuse: hypot | 8 × 3, float64 | 853.3 | 328.5 | 2.60× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,394.0 | 536.5 | 2.60× faster |
| integer absolute | 3 elements, int64 | 333.6 | 128.2 | 2.60× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 592.6 | 227.5 | 2.60× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,826.0 | 1,851.0 | 2.61× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,330.0 | 510.0 | 2.61× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,643.5 | 2,164.0 | 2.61× faster |
| Output reuse: take | 512 × 3, float64 | 3,692.7 | 1,413.9 | 2.61× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,345.5 | 1,277.0 | 2.62× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 871.5 | 332.0 | 2.62× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,346.0 | 2,036.5 | 2.63× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 900.5 | 343.0 | 2.63× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,431.0 | 2,066.5 | 2.63× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 7,170.5 | 2,728.0 | 2.63× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,317.5 | 1,262.0 | 2.63× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 7,037.5 | 2,675.0 | 2.63× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 910.5 | 346.0 | 2.63× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 24,921.0 | 9,453.5 | 2.64× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,302.0 | 1,252.0 | 2.64× faster |
| copy | 1,024 elements | 725.0 | 274.0 | 2.65× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 25,330.0 | 9,572.5 | 2.65× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,399.0 | 1,662.0 | 2.65× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,445.5 | 545.5 | 2.65× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 4,418.0 | 1,665.5 | 2.65× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,591.5 | 2,106.0 | 2.66× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,258.5 | 474.0 | 2.66× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 687.0 | 258.5 | 2.66× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,461.5 | 1,676.0 | 2.66× faster |
| integer operator.subtract | 3 elements, int64 | 391.3 | 146.9 | 2.66× faster |
| Output reuse: arcsin | 512 × 3, float64 | 9,225.7 | 3,460.5 | 2.67× faster |
| Output reuse: argmax | 512 × 3, float64 | 4,934.8 | 1,850.9 | 2.67× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 683.0 | 256.0 | 2.67× faster |
| operator.left shift | 3 elements | 417.9 | 156.5 | 2.67× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 710.5 | 266.0 | 2.67× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,723.5 | 1,393.5 | 2.67× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,476.5 | 552.5 | 2.67× faster |
| Arguments: stack dtype | 8 × 3, float64 | 2,276.8 | 849.9 | 2.68× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,419.0 | 1,649.5 | 2.68× faster |
| Output reuse: log2 | 512 × 3, float64 | 10,798.1 | 4,030.3 | 2.68× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,434.5 | 535.0 | 2.68× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,424.5 | 1,650.0 | 2.68× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 777.5 | 289.5 | 2.69× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,943.0 | 722.0 | 2.69× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 891.0 | 331.0 | 2.69× faster |
| transpose | 1 × 3 | 400.3 | 148.7 | 2.69× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,454.5 | 1,649.5 | 2.70× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,912.5 | 2,189.0 | 2.70× faster |
| integer operator.multiply | 3 elements, int64 | 393.7 | 145.5 | 2.71× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 18,852.5 | 6,964.0 | 2.71× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,426.5 | 2,004.0 | 2.71× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,467.5 | 541.5 | 2.71× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,496.0 | 552.0 | 2.71× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,429.5 | 527.0 | 2.71× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,720.0 | 1,371.0 | 2.71× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,385.5 | 510.5 | 2.71× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 4,385.0 | 1,615.5 | 2.71× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,398.0 | 515.0 | 2.71× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 4,506.5 | 1,659.0 | 2.72× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 18,575.0 | 6,838.0 | 2.72× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,467.0 | 540.0 | 2.72× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,741.5 | 1,377.0 | 2.72× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,734.0 | 1,374.0 | 2.72× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 19,067.5 | 7,010.0 | 2.72× faster |
| transpose | 16 × 64 | 422.2 | 155.2 | 2.72× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 403.6 | 148.3 | 2.72× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 3,751.5 | 1,378.0 | 2.72× faster |
| interp.unordered | 3 elements | 854.5 | 313.8 | 2.72× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,522.5 | 558.5 | 2.73× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,370.5 | 502.5 | 2.73× faster |
| sqrt | 3 elements | 327.3 | 119.9 | 2.73× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 4,379.0 | 1,603.5 | 2.73× faster |
| count nonzero | 3 elements | 270.1 | 98.9 | 2.73× faster |
| random.rand | 3 elements | 557.0 | 203.9 | 2.73× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 4,492.5 | 1,643.5 | 2.73× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,473.5 | 538.5 | 2.74× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,307.0 | 1,571.5 | 2.74× faster |
| Output reuse: log1p | 512 × 3, float64 | 12,914.4 | 4,711.2 | 2.74× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 4,557.0 | 1,660.0 | 2.75× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,510.5 | 2,370.5 | 2.75× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,391.0 | 505.0 | 2.75× faster |
| integer true divide | 3 elements, int64 | 807.9 | 293.3 | 2.75× faster |
| split | 3 elements | 6,477.0 | 2,348.7 | 2.76× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,508.0 | 546.5 | 2.76× faster |
| integer divide | 3 elements, int64 | 809.6 | 293.3 | 2.76× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 860.0 | 311.5 | 2.76× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,373.0 | 2,307.5 | 2.76× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 3,768.5 | 1,364.0 | 2.76× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,185.5 | 429.0 | 2.76× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,443.5 | 522.0 | 2.77× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 802.0 | 290.0 | 2.77× faster |
| 2D vector absolute value | pre-existing rows | 342.4 | 123.8 | 2.77× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,400.0 | 506.0 | 2.77× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 12,785.8 | 4,621.1 | 2.77× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,374.5 | 1,219.5 | 2.77× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,474.0 | 532.0 | 2.77× faster |
| in-place mod | 3 elements | 950.5 | 343.0 | 2.77× faster |
| arccos | 1,024 elements | 6,337.3 | 2,285.8 | 2.77× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,514.0 | 546.0 | 2.77× faster |
| integer operator.add | 3 elements, int64 | 408.6 | 147.2 | 2.78× faster |
| repeat | 1,024 elements | 3,003.2 | 1,081.9 | 2.78× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 750.0 | 270.0 | 2.78× faster |
| vstack | 1,024 elements | 2,573.7 | 923.7 | 2.79× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,638.5 | 2,022.0 | 2.79× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,486.7 | 532.5 | 2.79× faster |
| argwhere | 1,024 elements | 5,226.5 | 1,871.0 | 2.79× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 12,711.5 | 4,549.5 | 2.79× faster |
| integer operator.invert | 3 elements, int64 | 349.7 | 125.1 | 2.80× faster |
| unravel index | 3 elements | 870.8 | 311.1 | 2.80× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,381.5 | 2,278.5 | 2.80× faster |
| 3D vector absolute value | pre-existing rows | 342.8 | 122.3 | 2.80× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 763.0 | 272.0 | 2.81× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,540.5 | 1,261.5 | 2.81× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 740.0 | 263.5 | 2.81× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,482.0 | 1,950.0 | 2.81× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 925.0 | 329.0 | 2.81× faster |
| linspace: dtype=bool | 512 samples | 6,169.2 | 2,192.8 | 2.81× faster |
| absolute | 3 elements | 342.9 | 121.8 | 2.82× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 940.5 | 334.0 | 2.82× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,390.5 | 493.5 | 2.82× faster |
| abs | 3 elements | 343.1 | 121.7 | 2.82× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 19,098.0 | 6,771.5 | 2.82× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,427.0 | 1,215.0 | 2.82× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 4,225.5 | 1,497.5 | 2.82× faster |
| unique: return counts | 512 elements | 13,416.9 | 4,753.0 | 2.82× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 929.5 | 329.0 | 2.83× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 931.0 | 329.5 | 2.83× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,527.0 | 540.0 | 2.83× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,624.5 | 2,341.0 | 2.83× faster |
| interp | 3 elements | 861.6 | 304.4 | 2.83× faster |
| round.decimals | 3 elements | 2,475.9 | 874.0 | 2.83× faster |
| integer operator.negative | 3 elements, int64 | 353.7 | 124.7 | 2.84× faster |
| negative | 3 elements | 344.2 | 121.3 | 2.84× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 3,935.0 | 1,385.0 | 2.84× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,308.0 | 1,515.5 | 2.84× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 5,616.5 | 1,973.0 | 2.85× faster |
| linspace: dtype=int64 | 512 samples | 6,901.1 | 2,424.2 | 2.85× faster |
| frombuffer.offset | 1,024 elements | 507.6 | 178.3 | 2.85× faster |
| nonzero | 3 elements | 604.5 | 212.3 | 2.85× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,428.0 | 1,554.0 | 2.85× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,519.5 | 533.0 | 2.85× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 3,820.0 | 1,337.5 | 2.86× faster |
| Output reuse: isposinf | 512 × 3, float64 | 2,547.8 | 891.9 | 2.86× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,751.0 | 1,659.5 | 2.86× faster |
| Output reuse: arccos | 512 × 3, float64 | 9,561.7 | 3,338.9 | 2.86× faster |
| linspace: dtype=float64 | 512 samples | 5,650.4 | 1,972.4 | 2.86× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,345.5 | 469.5 | 2.87× faster |
| Arguments: diff order axis | 512 × 3, float64 | 9,321.7 | 3,248.8 | 2.87× faster |
| dot | 1,024 elements | 670.4 | 233.4 | 2.87× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,489.5 | 518.5 | 2.87× faster |
| Arguments: index range | 512 × 3, float64 | 28,014.0 | 9,743.5 | 2.88× faster |
| variable-count repeat | 512 elements, float64, reversed | 15,533.5 | 5,384.0 | 2.89× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 4,406.0 | 1,527.0 | 2.89× faster |
| frombuffer.offset | 3 elements | 513.4 | 177.8 | 2.89× faster |
| around.decimals | 3 elements | 2,508.4 | 868.7 | 2.89× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 5,669.0 | 1,963.0 | 2.89× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 5,690.0 | 1,969.0 | 2.89× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 736.0 | 254.5 | 2.89× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,484.0 | 513.0 | 2.89× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 3,891.5 | 1,345.0 | 2.89× faster |
| variable-count repeat | 512 elements, float64, contiguous | 14,926.0 | 5,145.5 | 2.90× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,549.2 | 533.6 | 2.90× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,544.2 | 531.7 | 2.90× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 1,484.0 | 510.5 | 2.91× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,493.5 | 513.5 | 2.91× faster |
| integer operator.positive | 3 elements, int64 | 364.9 | 125.2 | 2.91× faster |
| integer operator.absolute | 3 elements, int64 | 350.7 | 120.3 | 2.92× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,598.0 | 1,234.0 | 2.92× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,374.0 | 2,185.0 | 2.92× faster |
| reshape | 1,024 elements | 723.2 | 247.8 | 2.92× faster |
| 2D vector unary plus | pre-existing rows | 370.1 | 126.8 | 2.92× faster |
| variable-count repeat | 512 elements, int64, contiguous | 14,916.5 | 5,110.5 | 2.92× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 5,701.0 | 1,952.0 | 2.92× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,611.0 | 2,263.0 | 2.92× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 7,824.0 | 2,675.5 | 2.92× faster |
| squared length | 1,024 elements | 667.2 | 228.0 | 2.93× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 7,806.5 | 2,664.5 | 2.93× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 5,963.5 | 2,034.5 | 2.93× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 2,192.6 | 748.0 | 2.93× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 2,022.0 | 687.5 | 2.94× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 7,365.3 | 2,500.1 | 2.95× faster |
| integer operator.true divide | 3 elements, int64 | 832.8 | 282.3 | 2.95× faster |
| 3D vector unary plus | pre-existing rows | 369.8 | 125.2 | 2.95× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,403.0 | 473.0 | 2.97× faster |
| diff | 1,024 elements | 2,523.4 | 850.1 | 2.97× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,386.5 | 466.5 | 2.97× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,423.0 | 478.0 | 2.98× faster |
| isneginf | 1,024 elements | 1,819.0 | 608.8 | 2.99× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,586.5 | 1,531.0 | 3.00× faster |
| broadcast arrays | 3 elements | 1,068.8 | 356.7 | 3.00× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 2,172.4 | 724.7 | 3.00× faster |
| broadcast arrays | 1,024 elements | 1,072.6 | 357.6 | 3.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,399.5 | 466.0 | 3.00× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,445.4 | 481.1 | 3.00× faster |
| expm1 | 1,024 elements | 7,486.8 | 2,491.8 | 3.00× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 1,262.8 | 419.8 | 3.01× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 12,889.0 | 4,257.5 | 3.03× faster |
| variable-count repeat | 512 elements, int64, reversed | 15,572.0 | 5,109.0 | 3.05× faster |
| column stack | 3 elements | 1,718.1 | 563.3 | 3.05× faster |
| fliplr | 1,024 elements | 382.7 | 125.1 | 3.06× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 365.5 | 119.3 | 3.06× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 4,937.0 | 1,611.0 | 3.06× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 4,859.5 | 1,585.5 | 3.06× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,522.0 | 496.5 | 3.07× faster |
| in-place floor divide | 3 elements | 976.0 | 318.0 | 3.07× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 5,497.4 | 1,788.1 | 3.07× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,302.0 | 1,071.5 | 3.08× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,860.5 | 603.0 | 3.09× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 21,585.0 | 6,994.5 | 3.09× faster |
| sort | 3 elements, non-monotonic | 863.1 | 279.0 | 3.09× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,985.0 | 1,288.0 | 3.09× faster |
| Arguments: reshape copy | 8 × 3, float64 | 1,066.3 | 344.6 | 3.09× faster |
| fliplr | 3 elements | 377.9 | 122.0 | 3.10× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 4,891.5 | 1,578.0 | 3.10× faster |
| linspace: retstep=True | 512 samples | 5,261.8 | 1,694.5 | 3.11× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,996.0 | 1,283.0 | 3.11× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,520.5 | 487.0 | 3.12× faster |
| in-place left shift | 1,024 elements | 1,234.0 | 395.0 | 3.12× faster |
| in-place bitwise and | 1,024 elements | 1,264.5 | 404.0 | 3.13× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,721.5 | 1,507.5 | 3.13× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 21,717.0 | 6,928.5 | 3.13× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,060.5 | 1,294.0 | 3.14× faster |
| 2D vector negation | pre-existing rows | 365.8 | 116.1 | 3.15× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,492.0 | 473.5 | 3.15× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 630.1 | 199.5 | 3.16× faster |
| operator.matmul | 1,024 elements | 941.9 | 297.8 | 3.16× faster |
| distance | 1,024 elements | 2,401.8 | 758.6 | 3.17× faster |
| round | 1,024 elements | 1,276.8 | 402.9 | 3.17× faster |
| Output reuse: minimum | 8 × 3, float64 | 700.3 | 220.9 | 3.17× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,489.0 | 469.5 | 3.17× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,221.5 | 1,330.0 | 3.17× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,148.5 | 1,618.5 | 3.18× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,039.5 | 1,269.5 | 3.18× faster |
| Output reuse: maximum | 8 × 3, float64 | 701.3 | 220.2 | 3.18× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 2,056.4 | 645.1 | 3.19× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,951.0 | 1,238.0 | 3.19× faster |
| array equiv | 3 elements | 1,639.1 | 513.5 | 3.19× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,482.5 | 463.5 | 3.20× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,033.5 | 1,259.0 | 3.20× faster |
| Arguments: stack axis | 8 × 3, float64 | 2,338.0 | 728.4 | 3.21× faster |
| Arguments: clip bounds | 512 × 3, float64 | 2,637.5 | 820.9 | 3.21× faster |
| stack | 1,024 elements | 2,704.3 | 841.6 | 3.21× faster |
| where(condition): 2d | 512 × 2 | 5,902.3 | 1,835.8 | 3.22× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,413.5 | 439.5 | 3.22× faster |
| 3D vector negation | pre-existing rows | 365.4 | 113.6 | 3.22× faster |
| inner | 1,024 elements | 923.0 | 286.9 | 3.22× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,486.5 | 462.0 | 3.22× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 12,492.5 | 3,881.5 | 3.22× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,687.0 | 1,454.0 | 3.22× faster |
| reshape | 3 elements | 741.5 | 230.0 | 3.22× faster |
| Output reuse: clip | 8 × 3, float64 | 1,914.5 | 592.4 | 3.23× faster |
| ptp | 1,024 elements | 2,588.1 | 798.9 | 3.24× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,067.5 | 1,251.5 | 3.25× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,463.0 | 450.0 | 3.25× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 12,565.5 | 3,863.0 | 3.25× faster |
| argmin | 1,024 elements | 1,253.3 | 385.1 | 3.25× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 2,830.9 | 869.7 | 3.26× faster |
| log10 | 1,024 elements | 9,377.0 | 2,877.1 | 3.26× faster |
| vstack | 3 elements | 2,002.7 | 613.0 | 3.27× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 11,626.0 | 3,557.5 | 3.27× faster |
| Arguments: clip aliases | 512 × 3, float64 | 3,055.3 | 931.8 | 3.28× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 2,855.9 | 870.3 | 3.28× faster |
| Output reuse: ptp | 8 × 3, float64 | 3,261.4 | 992.8 | 3.29× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,466.5 | 445.5 | 3.29× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,098.0 | 1,547.0 | 3.30× faster |
| Arguments: searchsorted right | 512 elements | 1,002.8 | 304.0 | 3.30× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,536.0 | 465.5 | 3.30× faster |
| Output reuse: stack | 8 × 3, float64 | 2,404.4 | 726.1 | 3.31× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,907.7 | 576.1 | 3.31× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,430.0 | 431.5 | 3.31× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 12,697.0 | 3,828.0 | 3.32× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 11,828.0 | 3,566.0 | 3.32× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,451.0 | 1,341.0 | 3.32× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 710.7 | 213.8 | 3.32× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,624.0 | 1,388.5 | 3.33× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,676.0 | 1,403.5 | 3.33× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 11,641.0 | 3,493.5 | 3.33× faster |
| moveaxis | 16 × 64 | 2,207.7 | 661.4 | 3.34× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 11,617.5 | 3,479.5 | 3.34× faster |
| Arguments: unique equal nan | 512 elements | 11,796.6 | 3,530.1 | 3.34× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 11,649.5 | 3,486.0 | 3.34× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,458.0 | 436.0 | 3.34× faster |
| Output reuse: fmin | 8 × 3, float64 | 703.2 | 210.2 | 3.35× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,606.0 | 1,376.0 | 3.35× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,599.0 | 1,373.5 | 3.35× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,647.5 | 1,387.5 | 3.35× faster |
| sum method: out | 8 × 4 × 3, float64 | 1,795.1 | 535.5 | 3.35× faster |
| Output reuse: expm1 | 512 × 3, float64 | 11,557.2 | 3,447.2 | 3.35× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 2,415.2 | 719.4 | 3.36× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,623.5 | 1,375.0 | 3.36× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 12,655.0 | 3,763.0 | 3.36× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 11,936.0 | 3,542.5 | 3.37× faster |
| Array method: min | 3 elements | 568.4 | 168.5 | 3.37× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 698.4 | 206.9 | 3.38× faster |
| full like | 1,024 elements | 1,284.8 | 380.5 | 3.38× faster |
| cumsum | 1,024 elements | 3,967.2 | 1,174.7 | 3.38× faster |
| Output reuse: fmax | 8 × 3, float64 | 690.8 | 204.5 | 3.38× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,647.0 | 1,669.5 | 3.38× faster |
| integer operator.positive | 1,024 elements, int64 | 625.8 | 184.9 | 3.38× faster |
| Output reuse: log10 | 512 × 3, float64 | 13,656.0 | 4,032.3 | 3.39× faster |
| nanmin | 1,024 elements, finite/NaN | 3,039.5 | 896.9 | 3.39× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,641.5 | 1,369.5 | 3.39× faster |
| ix  | 1,024 elements | 1,879.0 | 554.2 | 3.39× faster |
| Output reuse: positive | 512 × 3, float64 | 1,012.5 | 298.6 | 3.39× faster |
| around | 1,024 elements | 1,499.6 | 442.0 | 3.39× faster |
| Output reuse: argmin | 8 × 3, float64 | 897.4 | 264.5 | 3.39× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,671.0 | 1,667.0 | 3.40× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,447.5 | 425.0 | 3.41× faster |
| Output reuse: not equal | 8 × 3, float64 | 690.2 | 202.0 | 3.42× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,684.5 | 1,663.5 | 3.42× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,668.5 | 1,652.0 | 3.43× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,474.0 | 429.5 | 3.43× faster |
| nanmax | 1,024 elements, finite/NaN | 3,120.8 | 907.5 | 3.44× faster |
| bool | scalar 3 | 286.6 | 83.3 | 3.44× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,512.5 | 439.0 | 3.45× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 13,354.5 | 3,868.5 | 3.45× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 21,022.0 | 6,087.0 | 3.45× faster |
| bool | scalar 1,024 | 286.7 | 83.0 | 3.45× faster |
| diag | 32 elements | 1,539.7 | 444.6 | 3.46× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 11,837.0 | 3,417.0 | 3.46× faster |
| Output reuse: degrees | 512 × 3, float64 | 2,388.1 | 688.1 | 3.47× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 12,712.0 | 3,656.0 | 3.48× faster |
| Output reuse: argmax | 8 × 3, float64 | 912.2 | 260.7 | 3.50× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 19,602.0 | 5,598.5 | 3.50× faster |
| Array method: prod | 3 elements | 728.2 | 207.7 | 3.51× faster |
| arange | 3 elements | 611.5 | 173.7 | 3.52× faster |
| Array method: sum | 1,024 elements | 797.6 | 226.3 | 3.52× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,553.0 | 440.0 | 3.53× faster |
| moveaxis | 1 × 3 | 2,227.3 | 631.0 | 3.53× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 6,100.9 | 1,725.9 | 3.53× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 11,998.5 | 3,388.5 | 3.54× faster |
| Output reuse: less | 8 × 3, float64 | 688.1 | 194.3 | 3.54× faster |
| diag | 3 elements | 1,238.0 | 349.5 | 3.54× faster |
| Output reuse: greater equal | 8 × 3, float64 | 684.6 | 193.1 | 3.55× faster |
| in-place bitwise or | 1,024 elements | 1,199.5 | 338.0 | 3.55× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 862.5 | 243.0 | 3.55× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 735.4 | 206.9 | 3.55× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 21,489.0 | 6,039.5 | 3.56× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 13,515.0 | 3,796.0 | 3.56× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 27,753.5 | 7,790.0 | 3.56× faster |
| rad2deg | 1,024 elements | 1,742.9 | 489.1 | 3.56× faster |
| Array method: max | 3 elements | 567.2 | 159.1 | 3.57× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 13,594.5 | 3,811.5 | 3.57× faster |
| array equal | 3 elements | 1,410.6 | 394.6 | 3.57× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 3,572.5 | 998.4 | 3.58× faster |
| Output reuse: equal | 8 × 3, float64 | 682.4 | 190.6 | 3.58× faster |
| in-place bitwise xor | 1,024 elements | 1,196.0 | 334.0 | 3.58× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 3,530.5 | 983.5 | 3.59× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 6,661.0 | 1,855.5 | 3.59× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 3,698.4 | 1,029.6 | 3.59× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,648.0 | 1,571.0 | 3.60× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,615.5 | 1,282.5 | 3.60× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 20,105.5 | 5,585.5 | 3.60× faster |
| Output reuse: greater | 8 × 3, float64 | 676.5 | 187.9 | 3.60× faster |
| Arguments: index range | 8 × 3, float64 | 2,188.5 | 607.0 | 3.61× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 11,200.0 | 3,105.5 | 3.61× faster |
| Output reuse: cos | 512 × 3, float64 | 10,699.3 | 2,964.2 | 3.61× faster |
| Output reuse: copysign | 512 × 3, float64 | 1,942.3 | 538.1 | 3.61× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,789.0 | 1,325.5 | 3.61× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 6,569.0 | 1,817.5 | 3.61× faster |
| cross | 1,024 × 3 | 23,264.7 | 6,429.5 | 3.62× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 21,992.0 | 6,076.5 | 3.62× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 3,170.5 | 875.8 | 3.62× faster |
| sin | 1,024 elements | 6,816.5 | 1,879.9 | 3.63× faster |
| diff | 3 elements | 1,907.1 | 524.8 | 3.63× faster |
| Array protocol: contains | 1,024 int64 elements | 1,988.6 | 546.6 | 3.64× faster |
| Output reuse: copysign | 8 × 3, float64 | 676.7 | 185.9 | 3.64× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 1,339.2 | 367.4 | 3.65× faster |
| isposinf | 1,024 elements | 2,371.5 | 650.6 | 3.65× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,237.0 | 339.0 | 3.65× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 13,737.5 | 3,757.5 | 3.66× faster |
| Output reuse: less equal | 8 × 3, float64 | 683.4 | 186.9 | 3.66× faster |
| Output reuse: sum | 512 × 3, float64 | 8,925.0 | 2,439.9 | 3.66× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 11,738.0 | 3,201.0 | 3.67× faster |
| full | 1,024 elements | 1,088.4 | 296.8 | 3.67× faster |
| ix  | 3 elements | 1,905.9 | 519.3 | 3.67× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,294.0 | 352.0 | 3.68× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,491.5 | 405.5 | 3.68× faster |
| in-place power | 3 elements | 505.5 | 137.0 | 3.69× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 11,631.5 | 3,151.0 | 3.69× faster |
| eye | 2 × 2 | 1,231.4 | 333.2 | 3.70× faster |
| hstack | 1,024 elements | 2,031.8 | 549.0 | 3.70× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,499.5 | 404.0 | 3.71× faster |
| degrees | 1,024 elements | 1,835.9 | 492.7 | 3.73× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,504.0 | 403.5 | 3.73× faster |
| 2D vector addition | indexed row, tuple as left operand | 834.7 | 223.5 | 3.73× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,952.5 | 1,056.0 | 3.74× faster |
| Array protocol: iter | 3 int64 elements | 570.9 | 152.3 | 3.75× faster |
| cos | 1,024 elements | 7,600.9 | 2,021.3 | 3.76× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,485.5 | 394.5 | 3.77× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 12,669.5 | 3,362.5 | 3.77× faster |
| flatnonzero | 3 elements | 1,110.4 | 294.6 | 3.77× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 1,926.7 | 511.1 | 3.77× faster |
| trace | 32 × 32 | 1,179.2 | 312.7 | 3.77× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 1,543.5 | 409.0 | 3.77× faster |
| eye | 32 × 32 | 1,606.7 | 425.7 | 3.77× faster |
| linspace: endpoint=False | 512 samples | 4,731.1 | 1,250.8 | 3.78× faster |
| Output reuse: sin | 512 × 3, float64 | 10,371.8 | 2,742.0 | 3.78× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 850.2 | 224.7 | 3.78× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 6,763.0 | 1,785.0 | 3.79× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,610.5 | 425.0 | 3.79× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 22,116.0 | 5,832.5 | 3.79× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 4,020.5 | 1,059.0 | 3.80× faster |
| Array method: any | 3 elements | 1,255.7 | 330.5 | 3.80× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,611.5 | 1,213.0 | 3.80× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 836.6 | 220.0 | 3.80× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 13,769.0 | 3,611.5 | 3.81× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 12,990.5 | 3,393.5 | 3.83× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,813.5 | 1,255.0 | 3.84× faster |
| ravel multi index | 3 elements | 1,002.0 | 261.0 | 3.84× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,669.0 | 1,216.0 | 3.84× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 5,201.0 | 1,350.5 | 3.85× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 854.4 | 221.8 | 3.85× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,616.5 | 419.0 | 3.86× faster |
| vector norm: ord=0, axis=0 | 512 elements | 3,526.0 | 913.0 | 3.86× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 867.0 | 223.6 | 3.88× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,505.5 | 387.5 | 3.89× faster |
| Output reuse: radians | 512 × 3, float64 | 2,398.9 | 617.1 | 3.89× faster |
| 2D vector addition | indexed row, tuple as right operand | 859.0 | 220.8 | 3.89× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,345.0 | 345.5 | 3.89× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 877.2 | 225.3 | 3.89× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 3,772.7 | 968.6 | 3.90× faster |
| Output reuse: tan | 512 × 3, float64 | 11,239.5 | 2,884.4 | 3.90× faster |
| sin out | 512 elements | 4,427.2 | 1,133.5 | 3.91× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,600.0 | 664.5 | 3.91× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 884.1 | 225.7 | 3.92× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,686.5 | 1,451.5 | 3.92× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 865.2 | 220.3 | 3.93× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 872.3 | 221.5 | 3.94× faster |
| integer subtract | 1,024 elements, int64 | 1,422.2 | 360.6 | 3.94× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 5,054.0 | 1,280.0 | 3.95× faster |
| int64 | scalar 1,024 | 321.5 | 81.3 | 3.95× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 872.8 | 220.7 | 3.95× faster |
| 3D vector addition | indexed row, tuple as left operand | 889.2 | 224.8 | 3.96× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,298.0 | 579.5 | 3.97× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,471.0 | 623.0 | 3.97× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,016.5 | 1,516.5 | 3.97× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,557.0 | 644.0 | 3.97× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 11,214.0 | 2,822.5 | 3.97× faster |
| meshgrid | two 32-element vectors | 11,989.6 | 3,015.9 | 3.98× faster |
| stack | 3 elements | 1,935.0 | 486.7 | 3.98× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,877.5 | 1,477.0 | 3.98× faster |
| Arguments: searchsorted right | 8 elements | 976.0 | 245.0 | 3.98× faster |
| outer | 1,024 elements | 12,537.6 | 3,146.8 | 3.98× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,458.5 | 617.0 | 3.98× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 855.4 | 214.2 | 3.99× faster |
| take | 3 elements | 980.4 | 245.5 | 3.99× faster |
| Arguments: index tuple | 8 × 3, float64 | 1,643.2 | 408.7 | 4.02× faster |
| integer positive | 1,024 elements, int64 | 821.8 | 203.9 | 4.03× faster |
| 3D vector addition | indexed row, tuple as right operand | 894.0 | 221.8 | 4.03× faster |
| intp | scalar 1,024 | 329.6 | 81.7 | 4.03× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,985.4 | 491.7 | 4.04× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,460.5 | 608.5 | 4.04× faster |
| tan | 1,024 elements | 8,155.3 | 2,015.1 | 4.05× faster |
| trace | 1 × 3 | 1,189.0 | 292.9 | 4.06× faster |
| intp | scalar 3 | 329.6 | 81.0 | 4.07× faster |
| int64 | scalar 3 | 329.1 | 80.8 | 4.07× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,491.0 | 611.0 | 4.08× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,382.5 | 584.0 | 4.08× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 9,016.5 | 2,210.0 | 4.08× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,448.0 | 600.0 | 4.08× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,403.0 | 343.5 | 4.08× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 14,555.5 | 3,562.5 | 4.09× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,488.5 | 608.0 | 4.09× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 909.3 | 222.1 | 4.09× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 886.1 | 215.9 | 4.10× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,336.5 | 569.0 | 4.11× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,720.5 | 661.5 | 4.11× faster |
| rollaxis | 1 × 3 | 725.7 | 176.3 | 4.12× faster |
| radians | 1,024 elements | 1,744.7 | 423.6 | 4.12× faster |
| Arguments: prod dtype | 8 × 3, float64 | 2,222.8 | 539.5 | 4.12× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,468.0 | 599.0 | 4.12× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,169.5 | 1,497.0 | 4.12× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 1,150.3 | 278.8 | 4.13× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,486.5 | 602.0 | 4.13× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,590.0 | 626.5 | 4.13× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 5,292.5 | 1,279.0 | 4.14× faster |
| deg2rad | 1,024 elements | 1,753.1 | 423.1 | 4.14× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,266.5 | 305.0 | 4.15× faster |
| Arguments: index tuple | 512 × 3, float64 | 1,693.7 | 407.4 | 4.16× faster |
| rollaxis | 16 × 64 | 735.3 | 176.8 | 4.16× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,500.5 | 601.0 | 4.16× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,564.5 | 616.0 | 4.16× faster |
| ones | 1,024 elements | 1,073.2 | 257.0 | 4.18× faster |
| linalg.det | 32 × 32 | 9,666.1 | 2,312.8 | 4.18× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 5,469.0 | 1,308.0 | 4.18× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 5,642.0 | 1,349.0 | 4.18× faster |
| Output reuse: var | 512 × 3, float64 | 28,391.4 | 6,785.2 | 4.18× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 2,687.5 | 640.5 | 4.20× faster |
| expand dims | 1,024 elements | 1,367.6 | 325.8 | 4.20× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,411.0 | 574.0 | 4.20× faster |
| fabs | 1,024 elements | 1,797.4 | 427.8 | 4.20× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,671.5 | 635.5 | 4.20× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,520.0 | 599.0 | 4.21× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,336.5 | 555.0 | 4.21× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 2,900.0 | 688.2 | 4.21× faster |
| expand dims | 3 elements | 1,374.0 | 325.5 | 4.22× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,621.0 | 620.0 | 4.23× faster |
| Arguments: std correction | 512 × 3, float64 | 29,202.7 | 6,898.6 | 4.23× faster |
| Arguments: full like shape | 8 × 3, float64 | 1,196.6 | 282.4 | 4.24× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,509.5 | 592.0 | 4.24× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,302.5 | 1,249.5 | 4.24× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,177.5 | 1,220.0 | 4.24× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,597.5 | 611.5 | 4.25× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,490.0 | 586.0 | 4.25× faster |
| broadcast shapes | 1,024 elements | 1,173.4 | 275.9 | 4.25× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,499.0 | 587.5 | 4.25× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,367.0 | 556.0 | 4.26× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,472.5 | 580.5 | 4.26× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,357.0 | 552.5 | 4.27× faster |
| broadcast to | 3 elements | 2,101.8 | 492.0 | 4.27× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 2,325.5 | 544.0 | 4.27× faster |
| broadcast shapes | 3 elements | 1,176.5 | 275.2 | 4.28× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,226.0 | 520.5 | 4.28× faster |
| Arguments: var ddof | 512 × 3, float64 | 28,298.0 | 6,614.0 | 4.28× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 5,277.5 | 1,232.0 | 4.28× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,386.5 | 557.0 | 4.28× faster |
| Arguments: std ddof | 512 × 3, float64 | 29,688.7 | 6,928.6 | 4.28× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 5,174.5 | 1,207.0 | 4.29× faster |
| positive | 1,024 elements | 837.3 | 195.2 | 4.29× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,241.5 | 522.5 | 4.29× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,201.5 | 513.0 | 4.29× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 5,264.5 | 1,226.5 | 4.29× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,373.5 | 552.5 | 4.30× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 5,595.5 | 1,301.5 | 4.30× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 5,279.0 | 1,227.5 | 4.30× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,422.5 | 563.0 | 4.30× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,514.0 | 583.5 | 4.31× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,384.5 | 553.0 | 4.31× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,379.0 | 551.0 | 4.32× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,414.0 | 559.0 | 4.32× faster |
| clip | 1,024 elements | 2,411.6 | 558.1 | 4.32× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 14,241.7 | 3,295.2 | 4.32× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,263.0 | 523.0 | 4.33× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 2,284.5 | 527.5 | 4.33× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 2,374.5 | 548.0 | 4.33× faster |
| Arguments: var correction | 512 × 3, float64 | 28,639.2 | 6,597.4 | 4.34× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,240.5 | 516.0 | 4.34× faster |
| Arguments: ones like shape | 8 × 3, float64 | 1,202.0 | 276.7 | 4.34× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 5,372.5 | 1,236.0 | 4.35× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,352.0 | 541.0 | 4.35× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 5,630.5 | 1,294.5 | 4.35× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,526.0 | 580.0 | 4.36× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,822.1 | 416.2 | 4.38× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,397.0 | 547.5 | 4.38× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 2,629.5 | 600.5 | 4.38× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,481.0 | 566.5 | 4.38× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,818.0 | 414.7 | 4.38× faster |
| amax | 1,024 elements | 1,531.9 | 349.2 | 4.39× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,540.0 | 578.5 | 4.39× faster |
| Arguments: index memoryview | 512 × 3, float64 | 7,504.7 | 1,709.1 | 4.39× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 2,762.4 | 628.0 | 4.40× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,383.5 | 314.5 | 4.40× faster |
| determinant | 32 × 32 | 10,091.7 | 2,294.0 | 4.40× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,760.5 | 400.1 | 4.40× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 10,489.4 | 2,379.7 | 4.41× faster |
| Output reuse: cumsum | 512 × 3, float64 | 8,596.6 | 1,947.9 | 4.41× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,563.5 | 580.5 | 4.42× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 2,770.0 | 626.7 | 4.42× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,664.5 | 1,053.0 | 4.43× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,714.5 | 612.5 | 4.43× faster |
| broadcast to | 1,024 elements | 2,177.8 | 491.0 | 4.44× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 5,301.0 | 1,195.0 | 4.44× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,427.0 | 547.0 | 4.44× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,427.0 | 546.0 | 4.45× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 5,526.0 | 1,243.0 | 4.45× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,376.5 | 534.5 | 4.45× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 6,008.0 | 1,351.0 | 4.45× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 10,629.9 | 2,390.0 | 4.45× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,482.5 | 558.0 | 4.45× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,619.0 | 588.5 | 4.45× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,475.5 | 555.5 | 4.46× faster |
| Output reuse: cumprod | 512 × 3, float64 | 8,745.7 | 1,961.0 | 4.46× faster |
| identity | 2 × 2 | 1,616.8 | 362.2 | 4.46× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,629.5 | 589.0 | 4.46× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,227.5 | 498.5 | 4.47× faster |
| vecdot | 3 elements | 728.2 | 162.8 | 4.47× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,619.0 | 584.5 | 4.48× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,278.5 | 508.0 | 4.49× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,459.5 | 547.5 | 4.49× faster |
| identity | 32 × 32 | 2,061.1 | 458.8 | 4.49× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,597.0 | 578.0 | 4.49× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,438.0 | 542.0 | 4.50× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 6,343.0 | 1,409.5 | 4.50× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,564.0 | 567.5 | 4.52× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,655.0 | 587.0 | 4.52× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,503.5 | 553.5 | 4.52× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 2,357.0 | 521.0 | 4.52× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 3,324.4 | 733.5 | 4.53× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,429.5 | 536.0 | 4.53× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,554.5 | 563.5 | 4.53× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,573.0 | 567.5 | 4.53× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,385.0 | 525.5 | 4.54× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,440.5 | 537.5 | 4.54× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,467.5 | 543.0 | 4.54× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 5,263.5 | 1,157.0 | 4.55× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,764.5 | 607.0 | 4.55× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,494.0 | 547.5 | 4.56× faster |
| Arguments: array split axis | 8 × 3, float64 | 5,302.4 | 1,163.3 | 4.56× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,418.5 | 529.5 | 4.57× faster |
| full like | 3 elements | 1,027.6 | 224.8 | 4.57× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,568.5 | 561.5 | 4.57× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,423.5 | 311.0 | 4.58× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,190.5 | 478.5 | 4.58× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 5,538.0 | 1,206.0 | 4.59× faster |
| Arguments: array split axis | 512 × 3, float64 | 5,380.4 | 1,171.5 | 4.59× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,456.0 | 534.5 | 4.59× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,530.5 | 550.5 | 4.60× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 5,502.0 | 1,195.5 | 4.60× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 5,311.0 | 1,153.5 | 4.60× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,216.5 | 481.0 | 4.61× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,506.0 | 543.5 | 4.61× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,408.5 | 521.0 | 4.62× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,568.5 | 555.5 | 4.62× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 5,502.5 | 1,187.5 | 4.63× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,298.5 | 496.0 | 4.63× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 3,304.7 | 712.9 | 4.64× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,228.0 | 479.0 | 4.65× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,609.5 | 560.0 | 4.66× faster |
| Output reuse: mean | 512 × 3, float64 | 11,409.5 | 2,441.3 | 4.67× faster |
| where | 3 elements | 803.0 | 171.7 | 4.68× faster |
| invert | 1,024 elements | 1,376.5 | 294.3 | 4.68× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,587.5 | 553.0 | 4.68× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 938.6 | 200.5 | 4.68× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 3,526.0 | 752.7 | 4.68× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 2,299.5 | 490.5 | 4.69× faster |
| Array method: any | 1,024 elements | 1,544.9 | 329.2 | 4.69× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,518.5 | 536.5 | 4.69× faster |
| Output reuse: std | 512 × 3, float64 | 33,286.7 | 7,086.5 | 4.70× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,485.5 | 528.0 | 4.71× faster |
| interp.unordered | 1,024 elements | 61,858.6 | 13,132.5 | 4.71× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,426.0 | 514.5 | 4.72× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,189.0 | 464.0 | 4.72× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,599.0 | 550.0 | 4.73× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 28,924.5 | 6,112.5 | 4.73× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,670.5 | 564.0 | 4.73× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,629.5 | 555.0 | 4.74× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 2,490.5 | 525.5 | 4.74× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,467.0 | 520.0 | 4.74× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,377.5 | 500.0 | 4.75× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 6,510.5 | 1,367.0 | 4.76× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 28,904.0 | 6,062.5 | 4.77× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,390.5 | 499.0 | 4.79× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,346.5 | 489.5 | 4.79× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 2,668.5 | 555.5 | 4.80× faster |
| Array protocol: repr | 1,024 int64 elements | 30,255.0 | 6,294.6 | 4.81× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,620.5 | 545.0 | 4.81× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,015.5 | 1,042.5 | 4.81× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,487.5 | 517.0 | 4.81× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,310.5 | 480.0 | 4.81× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,499.5 | 519.0 | 4.82× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,442.0 | 507.0 | 4.82× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,709.1 | 562.0 | 4.82× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,439.5 | 506.0 | 4.82× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,555.5 | 527.0 | 4.85× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 960.5 | 198.0 | 4.85× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,560.0 | 526.0 | 4.87× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,526.5 | 518.0 | 4.88× faster |
| 2D vector subtraction | existing row, tuple as left operand | 743.2 | 152.1 | 4.89× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 18,398.8 | 3,762.5 | 4.89× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 735.6 | 150.4 | 4.89× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 2,554.5 | 522.0 | 4.89× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,656.0 | 542.5 | 4.90× faster |
| full | 3 elements | 820.4 | 167.1 | 4.91× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,469.5 | 502.0 | 4.92× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 750.3 | 152.5 | 4.92× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,566.0 | 521.5 | 4.92× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,513.0 | 510.5 | 4.92× faster |
| Arguments: std dtype | 512 × 3, float64 | 33,924.7 | 6,881.4 | 4.93× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,699.0 | 546.5 | 4.94× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,556.0 | 517.5 | 4.94× faster |
| 2D vector addition | existing row, tuple as left operand | 756.4 | 153.0 | 4.94× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 4,695.0 | 949.0 | 4.95× faster |
| Arguments: diff order axis | 8 × 3, float64 | 3,917.2 | 790.8 | 4.95× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 5,052.5 | 1,018.0 | 4.96× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,096.5 | 1,026.0 | 4.97× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,754.5 | 554.5 | 4.97× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,388.5 | 480.5 | 4.97× faster |
| unique: return index | 512 elements | 14,745.8 | 2,965.3 | 4.97× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,531.0 | 508.0 | 4.98× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,552.5 | 511.0 | 5.00× faster |
| Arguments: var dtype | 512 × 3, float64 | 32,844.1 | 6,573.7 | 5.00× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,383.5 | 276.5 | 5.00× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 4,757.5 | 950.5 | 5.01× faster |
| 2D vector addition | existing row, tuple as right operand | 740.5 | 147.2 | 5.03× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 5,408.5 | 1,074.5 | 5.03× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 3,090.5 | 612.0 | 5.05× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,268.5 | 251.0 | 5.05× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 744.7 | 147.2 | 5.06× faster |
| 3D vector addition | existing row, tuple as left operand | 781.0 | 153.9 | 5.07× faster |
| 3D vector subtraction | existing row, tuple as left operand | 777.6 | 152.8 | 5.09× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 1,365.0 | 267.6 | 5.10× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 2,400.0 | 470.5 | 5.10× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 732.6 | 143.6 | 5.10× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,437.5 | 477.5 | 5.10× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 3,525.2 | 690.4 | 5.11× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 771.4 | 150.6 | 5.12× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 5,688.0 | 1,107.5 | 5.14× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 26,062.2 | 5,071.7 | 5.14× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 782.6 | 152.2 | 5.14× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,442.5 | 475.0 | 5.14× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,280.5 | 248.5 | 5.15× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,376.0 | 266.5 | 5.16× faster |
| 2D vector subtraction | existing row, tuple as right operand | 759.1 | 147.0 | 5.16× faster |
| repeat | 3 elements | 1,011.5 | 195.2 | 5.18× faster |
| integer operator.matmul | 3 elements, int64 | 748.1 | 144.0 | 5.20× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,608.0 | 502.0 | 5.20× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 25,081.5 | 4,806.0 | 5.22× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 5,265.9 | 1,008.6 | 5.22× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 24,375.0 | 4,663.0 | 5.23× faster |
| ones like | 1,024 elements | 1,542.4 | 294.6 | 5.24× faster |
| 3D vector addition | existing row, tuple as right operand | 775.5 | 147.9 | 5.24× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 778.7 | 148.1 | 5.26× faster |
| Array method: sum | 3 elements | 550.9 | 104.7 | 5.26× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 3,128.0 | 593.0 | 5.27× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 1,229.5 | 233.0 | 5.28× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,402.5 | 455.0 | 5.28× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 15,361.0 | 2,908.0 | 5.28× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,682.5 | 507.5 | 5.29× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 1,051.0 | 198.0 | 5.31× faster |
| arctan2 | 1,024 elements | 16,638.4 | 3,128.3 | 5.32× faster |
| zeros like: dtype=bool | 8 elements | 1,059.5 | 198.9 | 5.33× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,148.5 | 966.5 | 5.33× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,253.5 | 235.0 | 5.33× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,610.0 | 489.0 | 5.34× faster |
| 3D vector subtraction | existing row, tuple as right operand | 793.8 | 147.9 | 5.37× faster |
| sum function: out | 8 × 4 × 3, float64 | 2,665.8 | 496.6 | 5.37× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 41,286.0 | 7,686.0 | 5.37× faster |
| sinh | 1,024 elements | 13,950.2 | 2,596.4 | 5.37× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 962.0 | 179.0 | 5.37× faster |
| Output reuse: fabs | 512 × 3, float64 | 2,414.3 | 449.1 | 5.38× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 2,898.1 | 538.2 | 5.38× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 1,069.5 | 198.0 | 5.40× faster |
| array | 1,024 elements | 30,239.8 | 5,591.7 | 5.41× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 4,807.0 | 885.0 | 5.43× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,428.0 | 446.5 | 5.44× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 979.0 | 180.0 | 5.44× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,224.5 | 225.0 | 5.44× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 2,557.0 | 469.5 | 5.45× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 780.9 | 142.7 | 5.47× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 4,004.2 | 729.7 | 5.49× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 8,579.5 | 1,563.2 | 5.49× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 2,929.4 | 532.7 | 5.50× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,278.0 | 232.0 | 5.51× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,276.0 | 231.0 | 5.52× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,603.5 | 469.5 | 5.55× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 1,277.5 | 230.0 | 5.55× faster |
| Array method: all | 3 elements | 976.2 | 174.2 | 5.60× faster |
| meshgrid | two 3-element vectors | 10,822.4 | 1,926.3 | 5.62× faster |
| searchsorted | 3 elements | 948.6 | 168.4 | 5.63× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 40,752.5 | 7,205.5 | 5.66× faster |
| zeros like: dtype=bool | 512 elements | 1,127.3 | 198.8 | 5.67× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,473.5 | 436.0 | 5.67× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 1,064.0 | 187.5 | 5.67× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,393.5 | 419.0 | 5.71× faster |
| Arguments: prod dtype | 512 × 3, float64 | 10,502.8 | 1,836.9 | 5.72× faster |
| zeros like: dtype=float | 8 elements | 1,056.5 | 184.1 | 5.74× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,354.5 | 236.0 | 5.74× faster |
| zeros like: dtype=int | 8 elements | 1,064.7 | 184.6 | 5.77× faster |
| outer | 3 elements | 2,035.1 | 350.4 | 5.81× faster |
| Arguments: interp period | 8 elements | 9,626.7 | 1,646.1 | 5.85× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,384.0 | 236.5 | 5.85× faster |
| zeros like: dtype=float | 512 elements | 1,284.2 | 219.0 | 5.86× faster |
| Output reuse: sinh | 512 × 3, float64 | 21,097.1 | 3,592.2 | 5.87× faster |
| in-place bitwise xor | 3 elements | 911.5 | 155.0 | 5.88× faster |
| Array method: mean | 1,024 elements | 2,534.0 | 430.8 | 5.88× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 67,341.5 | 11,371.3 | 5.92× faster |
| operator.matmul | 3 elements | 793.8 | 133.4 | 5.95× faster |
| zeros like: dtype=int | 512 elements | 1,295.0 | 217.4 | 5.96× faster |
| 2D vector cross product | pre-existing rows | 444.2 | 74.1 | 5.99× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 68,110.3 | 11,189.3 | 6.09× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 2,874.4 | 470.7 | 6.11× faster |
| linspace: array endpoints, axis=1 | 512 samples | 23,700.8 | 3,876.8 | 6.11× faster |
| linspace | 1,024 elements | 5,210.1 | 851.6 | 6.12× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 10,173.0 | 1,651.1 | 6.16× faster |
| argsort | 3 elements, non-monotonic | 1,252.2 | 201.7 | 6.21× faster |
| around | 3 elements | 1,083.9 | 173.6 | 6.24× faster |
| std | 1,024 elements | 11,695.3 | 1,865.9 | 6.27× faster |
| round | 3 elements | 911.6 | 144.2 | 6.32× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 5,880.7 | 926.7 | 6.35× faster |
| Output reuse: nansum | 512 × 3, float64 | 13,040.8 | 2,044.7 | 6.38× faster |
| sort | 1,024 elements, non-monotonic, repeated | 20,378.9 | 3,193.2 | 6.38× faster |
| inner | 3 elements | 778.8 | 121.9 | 6.39× faster |
| sum | 1,024 elements | 1,552.8 | 240.3 | 6.46× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 61,563.8 | 9,513.7 | 6.47× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 4,176.7 | 645.3 | 6.47× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 3,718.5 | 569.5 | 6.53× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 5,644.8 | 863.4 | 6.54× faster |
| in-place bitwise or | 3 elements | 917.0 | 139.0 | 6.60× faster |
| argmax | 3 elements | 1,024.0 | 155.1 | 6.60× faster |
| argmin | 3 elements | 1,023.0 | 153.9 | 6.65× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 62,750.8 | 9,419.5 | 6.66× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,823.6 | 272.8 | 6.68× faster |
| Arguments: sort descending | 8 × 3, float64 | 2,781.4 | 415.9 | 6.69× faster |
| isclose | 1,024 elements | 19,073.4 | 2,834.0 | 6.73× faster |
| in-place right shift | 3 elements | 968.0 | 143.5 | 6.75× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 9,152.1 | 1,353.7 | 6.76× faster |
| Output reuse: all | 512 × 3, float64 | 8,351.9 | 1,232.9 | 6.77× faster |
| in-place left shift | 3 elements | 956.5 | 141.0 | 6.78× faster |
| Output reuse: logical and | 8 × 3, float64 | 1,705.1 | 251.2 | 6.79× faster |
| interp.periodic | 3 elements | 10,267.9 | 1,507.9 | 6.81× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 3,876.5 | 567.5 | 6.83× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 2,297.0 | 335.5 | 6.85× faster |
| hstack | 3 elements | 1,298.3 | 189.1 | 6.87× faster |
| Output reuse: ptp | 512 × 3, float64 | 37,022.2 | 5,390.4 | 6.87× faster |
| Arguments: clip aliases | 8 × 3, float64 | 2,366.8 | 344.3 | 6.87× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 3,847.5 | 559.0 | 6.88× faster |
| Output reuse: isneginf | 8 × 3, float64 | 1,223.8 | 176.8 | 6.92× faster |
| Output reuse: sum | 8 × 3, float64 | 1,853.0 | 267.3 | 6.93× faster |
| Array method: mean | 3 elements | 2,093.2 | 301.4 | 6.94× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,408.5 | 344.0 | 7.00× faster |
| ravel multi index | 1,024 elements | 5,867.8 | 835.7 | 7.02× faster |
| in-place bitwise and | 3 elements | 976.0 | 139.0 | 7.02× faster |
| zeros like | 1,024 elements | 1,238.4 | 175.8 | 7.04× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,427.4 | 202.2 | 7.06× faster |
| ptp | 3 elements | 2,171.3 | 307.2 | 7.07× faster |
| Output reuse: logical xor | 8 × 3, float64 | 1,730.6 | 244.7 | 7.07× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,601.0 | 363.0 | 7.17× faster |
| ones | 3 elements | 785.7 | 108.9 | 7.21× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,468.0 | 336.5 | 7.33× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 4,387.0 | 594.9 | 7.37× faster |
| mean method: out | 8 × 4 × 3, float64 | 4,329.8 | 582.9 | 7.43× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 4,456.4 | 598.6 | 7.44× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 11,399.5 | 1,529.5 | 7.45× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,692.0 | 360.0 | 7.48× faster |
| tile | 1,024 elements | 3,225.3 | 431.2 | 7.48× faster |
| Output reuse: prod | 8 × 3, float64 | 1,802.8 | 239.4 | 7.53× faster |
| matmul | 3 elements | 1,262.4 | 167.6 | 7.53× faster |
| linspace: dtype=int64 | 8 samples | 5,726.7 | 758.5 | 7.55× faster |
| ones like | 3 elements | 1,500.3 | 197.3 | 7.60× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,603.0 | 341.5 | 7.62× faster |
| Output reuse: all | 8 × 3, float64 | 1,863.0 | 243.7 | 7.64× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,377.0 | 310.5 | 7.66× faster |
| nansum | 1,024 elements, finite/NaN | 7,705.9 | 1,003.0 | 7.68× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,372.0 | 308.0 | 7.70× faster |
| random.uniform | 3 elements | 1,864.4 | 241.1 | 7.73× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,883.9 | 242.6 | 7.77× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,514.0 | 323.5 | 7.77× faster |
| cumsum | 3 elements | 1,450.3 | 186.1 | 7.79× faster |
| Output reuse: amin | 8 × 3, float64 | 2,088.9 | 267.5 | 7.81× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,550.5 | 325.0 | 7.85× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,486.5 | 316.5 | 7.86× faster |
| isneginf | 3 elements | 1,315.3 | 167.0 | 7.88× faster |
| Output reuse: amax | 8 × 3, float64 | 2,088.8 | 262.7 | 7.95× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 3,047.5 | 382.5 | 7.97× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 4,778.1 | 596.5 | 8.01× faster |
| dot | 3 elements | 562.8 | 70.2 | 8.02× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,363.5 | 293.0 | 8.07× faster |
| zeros like | 3 elements | 931.8 | 115.5 | 8.07× faster |
| Output reuse: any | 8 × 3, float64 | 1,884.3 | 233.4 | 8.07× faster |
| Output reuse: nanmax | 512 × 3, float64 | 19,858.0 | 2,459.4 | 8.07× faster |
| 3D vector dot product | pre-existing rows | 569.0 | 70.3 | 8.09× faster |
| 2D vector dot product | pre-existing rows | 567.4 | 70.1 | 8.09× faster |
| Output reuse: logical or | 8 × 3, float64 | 1,720.7 | 212.0 | 8.12× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,413.5 | 173.7 | 8.14× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,587.0 | 317.5 | 8.15× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 15,605.5 | 1,909.0 | 8.17× faster |
| clip | 3 elements | 1,823.7 | 222.7 | 8.19× faster |
| Output reuse: amax | 512 × 3, float64 | 18,856.0 | 2,301.4 | 8.19× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,395.0 | 289.5 | 8.27× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,358.5 | 285.0 | 8.28× faster |
| Arguments: unique options | 512 elements | 31,837.8 | 3,840.9 | 8.29× faster |
| unique: return index, return counts, return inverse | 512 elements | 33,038.9 | 3,949.6 | 8.37× faster |
| indices | 2 × 2 | 2,653.2 | 314.1 | 8.45× faster |
| Output reuse: amin | 512 × 3, float64 | 18,883.7 | 2,212.1 | 8.54× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 28,466.5 | 3,300.5 | 8.62× faster |
| determinant | 3 × 3 | 2,304.5 | 266.0 | 8.66× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,551.2 | 178.4 | 8.70× faster |
| Output reuse: prod | 512 × 3, float64 | 8,593.1 | 985.4 | 8.72× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 15,323.0 | 1,755.5 | 8.73× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 15,384.5 | 1,760.5 | 8.74× faster |
| diagflat | 32 elements | 4,624.4 | 528.8 | 8.75× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 4,897.8 | 559.8 | 8.75× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 15,341.5 | 1,750.5 | 8.76× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 15,258.5 | 1,733.5 | 8.80× faster |
| mean function: out | 8 × 4 × 3, float64 | 4,791.3 | 543.5 | 8.82× faster |
| prod | 3 elements | 1,351.4 | 152.3 | 8.87× faster |
| unique: return index | 8 elements | 4,892.9 | 550.3 | 8.89× faster |
| any | 3 elements | 1,913.4 | 213.7 | 8.95× faster |
| 2D vector squared length | pre-existing rows | 590.0 | 65.6 | 8.99× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 20,642.6 | 2,289.7 | 9.02× faster |
| squared length | 3 elements | 593.9 | 65.8 | 9.03× faster |
| linalg.det | 3 × 3 | 2,350.7 | 260.3 | 9.03× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 19,942.2 | 2,190.5 | 9.10× faster |
| 3D vector squared length | pre-existing rows | 599.4 | 65.7 | 9.12× faster |
| unique with inverse indices | 512 elements, int64, reversed | 30,365.5 | 3,319.0 | 9.15× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 20,398.4 | 2,203.6 | 9.26× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 15,308.0 | 1,639.5 | 9.34× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 4,898.9 | 523.5 | 9.36× faster |
| mean | 1,024 elements | 2,900.6 | 307.9 | 9.42× faster |
| Output reuse: nanmin | 512 × 3, float64 | 19,955.1 | 2,116.6 | 9.43× faster |
| cumprod | 3 elements | 1,301.4 | 135.7 | 9.59× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,900.4 | 195.7 | 9.71× faster |
| linspace: dtype=float64 | 8 samples | 4,992.8 | 512.7 | 9.74× faster |
| linspace: dtype=bool | 8 samples | 5,393.2 | 546.7 | 9.87× faster |
| diagflat | 3 elements | 4,232.3 | 428.6 | 9.87× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,760.8 | 177.7 | 9.91× faster |
| Arguments: index memoryview | 8 × 3, float64 | 1,674.0 | 168.8 | 9.92× faster |
| isposinf | 3 elements | 1,692.4 | 166.6 | 10.16× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 11,754.0 | 1,153.0 | 10.19× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 1,983.9 | 193.8 | 10.24× faster |
| linspace: endpoint=False | 8 samples | 3,977.8 | 388.1 | 10.25× faster |
| any | 1,024 elements | 2,234.7 | 213.8 | 10.45× faster |
| allclose | 1,024 elements | 20,639.2 | 1,899.3 | 10.87× faster |
| Output reuse: nanmin | 8 × 3, float64 | 2,922.7 | 265.9 | 10.99× faster |
| linspace: retstep=True | 8 samples | 4,633.7 | 410.4 | 11.29× faster |
| Output reuse: nanmax | 8 × 3, float64 | 3,033.7 | 267.5 | 11.34× faster |
| sum | 3 elements | 1,307.8 | 115.2 | 11.35× faster |
| vector norm: ord=3, axis=0 | 8 elements | 3,963.6 | 345.2 | 11.48× faster |
| amin | 3 elements | 1,290.5 | 112.2 | 11.50× faster |
| unravel index | 1,024 elements | 15,546.8 | 1,351.5 | 11.50× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 3,959.4 | 342.9 | 11.55× faster |
| amax | 3 elements | 1,309.2 | 111.3 | 11.76× faster |
| unique with inverse indices | 512 elements, float64, reversed | 29,224.0 | 2,442.5 | 11.96× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 12,362.5 | 1,009.0 | 12.25× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 12,656.5 | 1,032.0 | 12.26× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 2,879.5 | 234.5 | 12.28× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 27,403.5 | 2,179.0 | 12.58× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 16,453.5 | 1,307.6 | 12.58× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 12,561.5 | 979.5 | 12.82× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 3,178.4 | 246.9 | 12.87× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 12,312.0 | 955.0 | 12.89× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 60,368.9 | 4,677.9 | 12.91× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 60,455.6 | 4,644.9 | 13.02× faster |
| unique: axis=0, return counts | 512 × 2 | 196,236.1 | 14,888.1 | 13.18× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 61,298.0 | 4,633.4 | 13.23× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 13,603.5 | 1,019.0 | 13.35× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 63,123.7 | 4,727.2 | 13.35× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 63,364.9 | 4,715.6 | 13.44× faster |
| Output reuse: any | 512 × 3, float64 | 7,534.2 | 560.4 | 13.44× faster |
| mean | 3 elements | 2,489.8 | 184.3 | 13.51× faster |
| tile | 3 elements | 2,613.7 | 191.3 | 13.66× faster |
| all | 3 elements | 1,694.4 | 124.0 | 13.66× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 63,642.9 | 4,656.7 | 13.67× faster |
| nansum | 3 elements, finite/NaN | 4,119.7 | 299.0 | 13.78× faster |
| 3D vector distance | pre-existing rows | 1,614.0 | 117.1 | 13.78× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 64,086.9 | 4,636.7 | 13.82× faster |
| squared distance | 3 elements | 1,063.5 | 76.6 | 13.88× faster |
| distance | 3 elements | 1,616.2 | 116.4 | 13.88× faster |
| 3D vector squared distance | pre-existing rows | 1,056.8 | 75.7 | 13.96× faster |
| 2D vector squared distance | pre-existing rows | 1,048.5 | 74.8 | 14.02× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,011.0 | 357.0 | 14.04× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 13,700.5 | 976.0 | 14.04× faster |
| unique: axis=0, return index | 512 × 2 | 207,676.6 | 14,773.2 | 14.06× faster |
| Output reuse: logical or | 512 × 3, float64 | 3,050.5 | 216.8 | 14.07× faster |
| 2D vector distance | pre-existing rows | 1,635.7 | 116.2 | 14.08× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 13,457.5 | 940.5 | 14.31× faster |
| argwhere | 3 elements | 2,048.4 | 142.7 | 14.35× faster |
| 3D vector length (norm) | pre-existing rows | 1,153.6 | 80.2 | 14.38× faster |
| Output reuse: mean | 8 × 3, float64 | 3,879.5 | 269.5 | 14.40× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 13,709.0 | 951.0 | 14.42× faster |
| linalg.norm | 3 elements | 1,159.8 | 80.0 | 14.50× faster |
| 2D vector length (norm) | pre-existing rows | 1,146.1 | 79.0 | 14.51× faster |
| roll | 1,024 elements | 7,132.7 | 481.8 | 14.80× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 229,393.7 | 15,191.1 | 15.10× faster |
| normalize | 3 elements | 1,808.5 | 117.4 | 15.40× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 4,809.5 | 310.0 | 15.51× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 72,187.3 | 4,610.0 | 15.66× faster |
| 2D vector normalization | pre-existing rows | 1,884.4 | 120.0 | 15.70× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 11,838.0 | 750.0 | 15.78× faster |
| 3D vector normalization | pre-existing rows | 1,892.1 | 116.9 | 16.19× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 11,798.5 | 717.5 | 16.44× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 11,824.5 | 714.5 | 16.55× faster |
| random.randint | 3 elements | 4,740.6 | 286.1 | 16.57× faster |
| linspace | 3 elements | 4,183.3 | 249.2 | 16.79× faster |
| Output reuse: var | 8 × 3, float64 | 9,697.4 | 576.3 | 16.83× faster |
| vector norm: ord=0, axis=0 | 8 elements | 2,835.8 | 167.4 | 16.94× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 61,283.8 | 3,575.9 | 17.14× faster |
| mean method: out | 512 × 4 × 3, float64 | 61,020.7 | 3,557.4 | 17.15× faster |
| Output reuse: std | 8 × 3, float64 | 10,268.0 | 589.2 | 17.43× faster |
| roll | 3 elements | 6,407.9 | 366.7 | 17.47× faster |
| mean function: out | 512 × 4 × 3, float64 | 61,495.7 | 3,517.4 | 17.48× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 3,268.6 | 186.4 | 17.54× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 12,487.5 | 704.5 | 17.73× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 12,777.0 | 719.5 | 17.76× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 61,725.6 | 3,453.1 | 17.88× faster |
| Output reuse: nansum | 8 × 3, float64 | 4,719.4 | 264.0 | 17.88× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 12,948.5 | 717.0 | 18.06× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 378,134.8 | 20,800.9 | 18.18× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 12,695.0 | 693.5 | 18.31× faster |
| linspace: array endpoints, axis=1 | 8 samples | 15,273.8 | 827.8 | 18.45× faster |
| unique: return counts | 8 elements | 9,432.0 | 489.5 | 19.27× faster |
| nanmin | 3 elements, finite/NaN | 2,756.4 | 142.3 | 19.37× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 14,287.0 | 720.0 | 19.84× faster |
| Arguments: unique equal nan | 8 elements | 9,069.5 | 454.2 | 19.97× faster |
| sum function: out | 512 × 4 × 3, float64 | 58,295.2 | 2,869.0 | 20.32× faster |
| nanmax | 3 elements, finite/NaN | 2,818.8 | 137.6 | 20.49× faster |
| Arguments: var ddof | 8 × 3, float64 | 10,097.9 | 482.0 | 20.95× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 11,079.0 | 526.5 | 21.04× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 11,525.0 | 522.5 | 22.06× faster |
| Arguments: var correction | 8 × 3, float64 | 10,028.2 | 449.0 | 22.33× faster |
| Arguments: std ddof | 8 × 3, float64 | 10,594.2 | 466.1 | 22.73× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 11,132.5 | 476.5 | 23.36× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 11,627.0 | 495.5 | 23.47× faster |
| Arguments: var dtype | 8 × 3, float64 | 10,019.7 | 424.6 | 23.60× faster |
| Arguments: std correction | 8 × 3, float64 | 10,554.8 | 437.5 | 24.13× faster |
| Arguments: std dtype | 8 × 3, float64 | 10,499.3 | 433.3 | 24.23× faster |
| unique: return index, return counts, return inverse | 8 elements | 19,237.3 | 782.0 | 24.60× faster |
| Arguments: unique options | 8 elements | 19,112.0 | 740.5 | 25.81× faster |
| Array protocol: contains | 3 int64 elements | 1,656.4 | 64.1 | 25.84× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 12,746.0 | 480.0 | 26.55× faster |
| unique with inverse indices | 8 elements, int64, reversed | 13,045.0 | 484.5 | 26.92× faster |
| unique | 3 elements | 7,408.0 | 268.0 | 27.64× faster |
| sum method: out | 512 × 4 × 3, float64 | 57,354.9 | 2,005.1 | 28.60× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 14,584.5 | 504.0 | 28.94× faster |
| unique with inverse indices | 8 elements, float64, reversed | 14,691.0 | 507.0 | 28.98× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 57,549.2 | 1,976.2 | 29.12× faster |
| isclose | 3 elements | 14,773.8 | 507.0 | 29.14× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 58,775.1 | 1,941.1 | 30.28× faster |
| std | 3 elements | 10,290.5 | 279.5 | 36.82× faster |
| allclose | 3 elements | 16,941.0 | 358.5 | 47.26× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 42,386.6 | 852.0 | 49.75× faster |
| unique: axis=0, return index | 8 × 2 | 33,236.4 | 643.5 | 51.65× faster |
| unique: axis=0, return counts | 8 × 2 | 39,448.8 | 660.3 | 59.74× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 52,699.3 | 873.8 | 60.31× faster |
| 3D vector cross product | pre-existing rows | 15,027.7 | 127.1 | 118.24× faster |
| cross | 3 elements | 15,150.9 | 126.4 | 119.86× faster |
| Array protocol: repr | 3 int64 elements | 19,514.1 | 100.9 | 193.40× faster |
| coplanar | 4 points | 21,433.8 | 69.9 | 306.64× faster |
| coplanar | 1,024 points | 1,295,258.6 | 1,697.9 | 762.86× faster |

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
