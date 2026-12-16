# nvarray full benchmark (x86_64, linux)

**2026-12-15 17:51 MST** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1928/1997**
Median nvarray vs NumPy: **2.61× faster** · Average nvarray vs NumPy: **4.61× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| random.rand **NumPy wins** | 1,024 elements | 6,159.3 | 12,218.7 | 1.98× slower |
| power **NumPy wins** | 3 elements | 454.7 | 739.4 | 1.63× slower |
| random.uniform **NumPy wins** | 1,024 elements | 7,865.3 | 12,312.6 | 1.57× slower |
| operator.right shift **NumPy wins** | 1,024 elements | 789.5 | 1,227.8 | 1.56× slower |
| right shift **NumPy wins** | 1,024 elements | 872.4 | 1,286.3 | 1.47× slower |
| count nonzero **NumPy wins** | 1,024 elements | 782.8 | 1,105.8 | 1.41× slower |
| Output reuse: equal **NumPy wins** | 512 × 3, float64 | 832.4 | 1,160.3 | 1.39× slower |
| Output reuse: not equal **NumPy wins** | 512 × 3, float64 | 839.4 | 1,169.5 | 1.39× slower |
| divide **NumPy wins** | 1,024 elements | 963.8 | 1,318.9 | 1.37× slower |
| true divide **NumPy wins** | 1,024 elements | 1,031.4 | 1,400.7 | 1.36× slower |
| 2D reflected right shift **NumPy wins** | 48 × 64 int64, contiguous, scalar 17 | 2,089.5 | 2,814.5 | 1.35× slower |
| not equal **NumPy wins** | 1,024 elements | 581.2 | 779.8 | 1.34× slower |
| multiply **NumPy wins** | 3 elements | 402.4 | 537.8 | 1.34× slower |
| bincount **NumPy wins** | 1,024 elements | 1,299.3 | 1,675.2 | 1.29× slower |
| 2D reflected left shift **NumPy wins** | 48 × 64 int64, contiguous, scalar 17 | 1,739.0 | 2,239.0 | 1.29× slower |
| Output reuse: divmod **NumPy wins** | 512 × 3, float64 | 14,914.4 | 19,061.6 | 1.28× slower |
| 2D vector addition **NumPy wins** | pre-existing rows | 409.9 | 508.6 | 1.24× slower |
| sum method: dtype=bool **NumPy wins** | 512 × 4 × 3, float64 | 63,589.7 | 78,249.7 | 1.23× slower |
| isfinite **NumPy wins** | 1,024 elements | 602.9 | 729.1 | 1.21× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 18,482.5 | 21,702.5 | 1.17× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 18,468.5 | 21,574.0 | 1.17× slower |
| Output reuse: greater **NumPy wins** | 512 × 3, float64 | 824.6 | 956.3 | 1.16× slower |
| vecdot **NumPy wins** | 1,024 elements | 784.9 | 908.4 | 1.16× slower |
| 2D remainder with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 16,722.5 | 19,307.0 | 1.15× slower |
| Output reuse: less **NumPy wins** | 512 × 3, float64 | 832.1 | 955.0 | 1.15× slower |
| 2D mod with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 16,785.5 | 19,258.5 | 1.15× slower |
| Arguments: ascontiguousarray dtype **NumPy wins** | 512 × 3, float64 | 1,364.9 | 1,564.9 | 1.15× slower |
| Output reuse: logical not **NumPy wins** | 512 × 3, float64 | 1,513.7 | 1,734.7 | 1.15× slower |
| Output reuse: less equal **NumPy wins** | 512 × 3, float64 | 822.2 | 933.7 | 1.14× slower |
| Output reuse: minimum **NumPy wins** | 512 × 3, float64 | 1,426.7 | 1,610.4 | 1.13× slower |
| 2D remainder with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 16,967.0 | 18,644.5 | 1.10× slower |
| 2D mod with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 16,933.5 | 18,589.0 | 1.10× slower |
| operator.left shift **NumPy wins** | 1,024 elements | 721.8 | 791.4 | 1.10× slower |
| 2D power with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 26,292.0 | 28,814.0 | 1.10× slower |
| Output reuse: logical xor **NumPy wins** | 512 × 3, float64 | 2,103.8 | 2,299.8 | 1.09× slower |
| Arguments: bincount weights **NumPy wins** | 512 elements | 1,064.0 | 1,158.8 | 1.09× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 19,682.0 | 21,422.5 | 1.09× slower |
| integer equal **NumPy wins** | 1,024 elements, int64 | 612.3 | 664.7 | 1.09× slower |
| Output reuse: floor divide **NumPy wins** | 512 × 3, float64 | 13,672.8 | 14,813.0 | 1.08× slower |
| integer less **NumPy wins** | 1,024 elements, int64 | 666.8 | 720.3 | 1.08× slower |
| 2D power with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 26,454.0 | 28,538.0 | 1.08× slower |
| integer not equal **NumPy wins** | 1,024 elements, int64 | 619.0 | 666.6 | 1.08× slower |
| 2D mod with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 17,850.0 | 19,028.0 | 1.07× slower |
| 2D power with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 27,441.5 | 29,151.5 | 1.06× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, int64/float64, reversed inputs, strided output | 19,951.5 | 21,174.5 | 1.06× slower |
| Output reuse: remainder **NumPy wins** | 512 × 3, float64 | 12,114.4 | 12,843.6 | 1.06× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 83.4 | 88.1 | 1.06× slower |
| 2D remainder with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 17,992.5 | 19,000.5 | 1.06× slower |
| asarray **NumPy wins** | 3 elements | 81.7 | 85.7 | 1.05× slower |
| integer operator.equal **NumPy wins** | 1,024 elements, int64 | 628.4 | 659.1 | 1.05× slower |
| 2D log finite-domain **NumPy wins** | 48 × 64, float64, reversed | 17,652.0 | 18,421.0 | 1.04× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 84.1 | 87.7 | 1.04× slower |
| 2D power with broadcast output **NumPy wins** | 512 × 3, int64/float64, reversed inputs, strided output | 27,752.5 | 28,760.5 | 1.04× slower |
| asarray **NumPy wins** | 1,024 elements | 82.3 | 85.1 | 1.03× slower |
| Output reuse: isinf **NumPy wins** | 512 × 3, float64 | 672.8 | 694.7 | 1.03× slower |
| Output reuse: log **NumPy wins** | 8 × 3, float64 | 533.4 | 549.9 | 1.03× slower |
| sum function: dtype=bool **NumPy wins** | 512 × 4 × 3, float64 | 66,531.6 | 68,495.6 | 1.03× slower |
| left shift **NumPy wins** | 1,024 elements | 776.1 | 798.6 | 1.03× slower |
| divmod **NumPy wins** | 1,024 elements | 10,199.1 | 10,488.3 | 1.03× slower |
| integer multiply **NumPy wins** | 1,024 elements, int64 | 727.9 | 747.1 | 1.03× slower |
| Output reuse: exp **NumPy wins** | 8 × 3, float64 | 533.8 | 544.5 | 1.02× slower |
| Output reuse: arcsin **NumPy wins** | 8 × 3, float64 | 533.3 | 543.7 | 1.02× slower |
| logical not **NumPy wins** | 1,024 elements | 1,080.6 | 1,097.2 | 1.02× slower |
| integer operator.not equal **NumPy wins** | 1,024 elements, int64 | 648.9 | 658.5 | 1.01× slower |
| Output reuse: isnan **NumPy wins** | 512 × 3, float64 | 635.5 | 644.6 | 1.01× slower |
| 2D mod with broadcast output **NumPy wins** | 512 × 3, int64/float64, reversed inputs, strided output | 18,303.0 | 18,484.0 | 1.01× slower |
| integer abs **NumPy wins** | 1,024 elements, int64 | 622.5 | 627.1 | 1.01× slower |
| 2D remainder with broadcast output **NumPy wins** | 512 × 3, int64/float64, reversed inputs, strided output | 18,342.5 | 18,469.0 | 1.01× slower |
| integer absolute **NumPy wins** | 1,024 elements, int64 | 623.6 | 627.5 | 1.01× slower |
| integer greater | 1,024 elements, int64 | 668.8 | 665.6 | 1.00× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 69,068.7 | 68,683.6 | 1.01× faster |
| integer less equal | 1,024 elements, int64 | 670.4 | 665.5 | 1.01× faster |
| Array protocol: len | 1,024 int64 elements | 47.2 | 46.8 | 1.01× faster |
| Array protocol: len | 3 int64 elements | 47.1 | 46.7 | 1.01× faster |
| integer operator.absolute | 1,024 elements, int64 | 627.4 | 621.1 | 1.01× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 69,477.3 | 68,735.7 | 1.01× faster |
| integer greater equal | 1,024 elements, int64 | 672.6 | 664.5 | 1.01× faster |
| Arguments: astype dtype | 512 × 3, float64 | 1,028.0 | 1,011.6 | 1.02× faster |
| normalize | 1,024 elements | 2,902.2 | 2,850.4 | 1.02× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 22,589.6 | 22,175.0 | 1.02× faster |
| pow | 1,024 elements | 16,710.5 | 16,315.5 | 1.02× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 28,194.5 | 27,527.0 | 1.02× faster |
| Output reuse: arctan | 8 × 3, float64 | 534.7 | 521.0 | 1.03× faster |
| Output reuse: power | 512 × 3, float64 | 25,131.3 | 24,326.6 | 1.03× faster |
| fmin.different | 1,024 elements | 704.4 | 675.7 | 1.04× faster |
| Output reuse: maximum | 512 × 3, float64 | 1,407.3 | 1,348.1 | 1.04× faster |
| fmin | 1,024 elements | 750.6 | 716.2 | 1.05× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 62,626.8 | 59,549.2 | 1.05× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 70,206.9 | 66,747.9 | 1.05× faster |
| integer operator.greater | 1,024 elements, int64 | 695.5 | 658.8 | 1.06× faster |
| integer operator.less | 1,024 elements, int64 | 696.2 | 658.9 | 1.06× faster |
| integer remainder | 1,024 elements, int64 | 8,411.3 | 7,939.5 | 1.06× faster |
| Output reuse: log1p | 8 × 3, float64 | 574.2 | 541.9 | 1.06× faster |
| integer operator.greater equal | 1,024 elements, int64 | 699.4 | 659.4 | 1.06× faster |
| Output reuse: log2 | 8 × 3, float64 | 562.7 | 530.0 | 1.06× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 2,366.2 | 2,226.1 | 1.06× faster |
| Output reuse: expm1 | 8 × 3, float64 | 558.4 | 523.0 | 1.07× faster |
| Output reuse: trunc | 512 × 3, float64 | 764.7 | 715.9 | 1.07× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 1,200.4 | 1,114.8 | 1.08× faster |
| Array method: astype | 1,024 elements | 824.3 | 765.5 | 1.08× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 21,605.0 | 20,032.5 | 1.08× faster |
| trunc | 1,024 elements | 636.3 | 589.7 | 1.08× faster |
| Output reuse: greater equal | 512 × 3, float64 | 829.3 | 767.1 | 1.08× faster |
| integer operator.remainder | 1,024 elements, int64 | 8,555.4 | 7,907.3 | 1.08× faster |
| Array protocol: reversed | 3 int64 elements | 284.0 | 262.3 | 1.08× faster |
| Array method: tolist | 1,024 elements | 13,990.3 | 12,909.0 | 1.08× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 3,569.5 | 3,292.5 | 1.08× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 2,709.3 | 2,489.2 | 1.09× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 18,087.0 | 16,613.4 | 1.09× faster |
| Arguments: round decimals | 512 × 3, float64 | 4,129.9 | 3,791.7 | 1.09× faster |
| Output reuse: signbit | 512 × 3, float64 | 605.1 | 554.4 | 1.09× faster |
| integer maximum | 1,024 elements, int64 | 732.4 | 669.8 | 1.09× faster |
| floor divide | 1,024 elements | 9,071.2 | 8,285.6 | 1.09× faster |
| integer mod | 1,024 elements, int64 | 8,422.8 | 7,664.3 | 1.10× faster |
| unique | 1,024 elements | 10,577.7 | 9,582.5 | 1.10× faster |
| fmax | 1,024 elements | 713.0 | 644.9 | 1.11× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 5,258.5 | 4,753.0 | 1.11× faster |
| Array method: tolist | 3 elements | 125.7 | 113.3 | 1.11× faster |
| integer operator.less equal | 1,024 elements, int64 | 733.3 | 660.1 | 1.11× faster |
| 3D vector absolute value | pre-existing rows | 348.3 | 312.7 | 1.11× faster |
| mod | 1,024 elements | 8,071.1 | 7,224.5 | 1.12× faster |
| in-place mod | 1,024 elements | 9,207.0 | 8,235.5 | 1.12× faster |
| remainder | 1,024 elements | 8,510.6 | 7,602.2 | 1.12× faster |
| Array method: tobytes | 1,024 elements | 219.0 | 195.5 | 1.12× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 139.9 | 124.8 | 1.12× faster |
| integer minimum | 1,024 elements, int64 | 755.8 | 673.4 | 1.12× faster |
| isinf | 1,024 elements | 585.0 | 520.9 | 1.12× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 5,406.0 | 4,769.0 | 1.13× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 3,967.5 | 3,498.0 | 1.13× faster |
| Array method: transpose | 1,024 elements | 234.7 | 206.8 | 1.13× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 2,489.1 | 2,188.1 | 1.14× faster |
| Arguments: asarray copy | 512 × 3, float64 | 135.4 | 118.8 | 1.14× faster |
| Arguments: asarray copy | 8 × 3, float64 | 136.3 | 119.3 | 1.14× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 876.5 | 767.0 | 1.14× faster |
| Arguments: array copy | 512 × 3, float64 | 139.3 | 121.8 | 1.14× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,709.5 | 1,493.5 | 1.14× faster |
| Array method: transpose | 3 elements | 234.3 | 204.4 | 1.15× faster |
| power | 1,024 elements | 18,715.3 | 16,279.5 | 1.15× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 3,142.0 | 2,733.0 | 1.15× faster |
| Arguments: array copy | 8 × 3, float64 | 139.3 | 121.0 | 1.15× faster |
| logical and | 1,024 elements | 1,599.5 | 1,389.0 | 1.15× faster |
| Array method: tolist.rows | 3 × 3 float64 | 176.5 | 153.0 | 1.15× faster |
| isnan | 1,024 elements | 566.6 | 490.2 | 1.16× faster |
| maximum | 1,024 elements | 691.6 | 596.6 | 1.16× faster |
| trunc | 3 elements | 374.1 | 321.0 | 1.17× faster |
| linalg.norm | 1,024 elements | 1,206.6 | 1,033.9 | 1.17× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 6,103.0 | 5,218.5 | 1.17× faster |
| less | 1,024 elements | 574.2 | 490.5 | 1.17× faster |
| Output reuse: log10 | 8 × 3, float64 | 621.8 | 530.6 | 1.17× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 475.3 | 404.5 | 1.18× faster |
| Output reuse: sqrt | 512 × 3, float64 | 1,589.6 | 1,347.0 | 1.18× faster |
| around.decimals | 1,024 elements | 3,602.5 | 3,051.3 | 1.18× faster |
| round.decimals | 1,024 elements | 3,644.9 | 3,080.9 | 1.18× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 875.5 | 740.0 | 1.18× faster |
| interp | 1,024 elements | 7,273.4 | 6,123.8 | 1.19× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 6,057.5 | 5,090.5 | 1.19× faster |
| minimum | 1,024 elements | 686.4 | 574.0 | 1.20× faster |
| Output reuse: degrees | 8 × 3, float64 | 410.8 | 341.9 | 1.20× faster |
| remainder | 3 elements | 426.7 | 351.4 | 1.21× faster |
| less equal | 1,024 elements | 545.6 | 448.6 | 1.22× faster |
| mod | 3 elements | 411.8 | 337.5 | 1.22× faster |
| integer divmod | 1,024 elements, int64 | 10,173.4 | 8,336.4 | 1.22× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,767.5 | 3,087.0 | 1.22× faster |
| operator.divmod | 1,024 elements | 10,223.3 | 8,367.3 | 1.22× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 793.0 | 648.9 | 1.22× faster |
| Array method: tobytes | 3 elements | 108.1 | 88.2 | 1.23× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,826.5 | 3,114.5 | 1.23× faster |
| square | 3 elements | 371.8 | 302.3 | 1.23× faster |
| logical xor | 1,024 elements | 1,607.5 | 1,301.5 | 1.24× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 4,539.5 | 3,653.5 | 1.24× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,908.0 | 4,737.0 | 1.25× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,996.0 | 4,800.0 | 1.25× faster |
| add | 1,024 elements | 711.2 | 569.3 | 1.25× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,950.5 | 3,161.5 | 1.25× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,624.0 | 2,892.5 | 1.25× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,840.5 | 3,065.0 | 1.25× faster |
| greater equal | 1,024 elements | 567.1 | 450.3 | 1.26× faster |
| greater | 1,024 elements | 571.1 | 453.3 | 1.26× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 3,132.1 | 2,484.4 | 1.26× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,701.0 | 2,934.5 | 1.26× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,708.5 | 2,939.0 | 1.26× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 64,958.7 | 51,297.7 | 1.27× faster |
| signbit | 1,024 elements | 537.8 | 424.5 | 1.27× faster |
| Output reuse: sign | 512 × 3, float64 | 1,623.7 | 1,279.9 | 1.27× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 2,254.1 | 1,776.3 | 1.27× faster |
| Output reuse: square | 8 × 3, float64 | 395.3 | 310.9 | 1.27× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 2,298.9 | 1,807.7 | 1.27× faster |
| equal | 1,024 elements | 568.5 | 447.0 | 1.27× faster |
| square | 1,024 elements | 622.4 | 488.6 | 1.27× faster |
| Output reuse: ceil | 512 × 3, float64 | 757.8 | 592.4 | 1.28× faster |
| Output reuse: hypot | 512 × 3, float64 | 12,544.6 | 9,804.4 | 1.28× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 3,727.0 | 2,909.5 | 1.28× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 58,071.3 | 45,317.2 | 1.28× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 8,876.0 | 6,909.0 | 1.28× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 8,770.0 | 6,775.0 | 1.29× faster |
| Output reuse: square | 512 × 3, float64 | 777.3 | 599.7 | 1.30× faster |
| subtract | 1,024 elements | 785.1 | 605.3 | 1.30× faster |
| vector norm: ord=3, axis=0 | 512 elements | 12,649.5 | 9,749.4 | 1.30× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 12,795.7 | 9,856.1 | 1.30× faster |
| Output reuse: invert | 512 × 3, int64 | 710.6 | 546.3 | 1.30× faster |
| Output reuse: trunc | 8 × 3, float64 | 397.4 | 305.5 | 1.30× faster |
| Output reuse: divmod | 8 × 3, float64 | 1,338.8 | 1,027.5 | 1.30× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,803.0 | 2,917.0 | 1.30× faster |
| Arguments: astype dtype | 8 × 3, float64 | 346.7 | 265.1 | 1.31× faster |
| Output reuse: floor | 512 × 3, float64 | 775.5 | 590.1 | 1.31× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 3,984.0 | 3,026.0 | 1.32× faster |
| Output reuse: rint | 512 × 3, float64 | 770.6 | 584.3 | 1.32× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,667.0 | 3,520.0 | 1.33× faster |
| integer true divide | 1,024 elements, int64 | 2,394.5 | 1,801.9 | 1.33× faster |
| integer divide | 1,024 elements, int64 | 2,395.1 | 1,801.2 | 1.33× faster |
| floor divide | 3 elements | 421.2 | 314.9 | 1.34× faster |
| rint | 1,024 elements | 616.7 | 459.9 | 1.34× faster |
| Output reuse: round | 512 × 3, float64 | 1,381.8 | 1,025.5 | 1.35× faster |
| Array method: reshape | 1,024 elements | 208.9 | 154.7 | 1.35× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 8,668.0 | 6,407.0 | 1.35× faster |
| Arguments: astype copy | 8 × 3, float64 | 156.2 | 115.2 | 1.36× faster |
| Arguments: astype copy | 512 × 3, float64 | 156.1 | 115.1 | 1.36× faster |
| in-place power | 1,024 elements | 874.0 | 643.0 | 1.36× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 933.0 | 686.0 | 1.36× faster |
| sqrt | 1,024 elements | 1,164.9 | 855.5 | 1.36× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 9,007.5 | 6,603.0 | 1.36× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 504.5 | 369.4 | 1.37× faster |
| Output reuse: multiply | 512 × 3, float64 | 943.6 | 690.7 | 1.37× faster |
| Output reuse: divide | 512 × 3, float64 | 1,467.0 | 1,073.2 | 1.37× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 918.0 | 667.5 | 1.38× faster |
| Output reuse: isfinite | 512 × 3, float64 | 703.3 | 510.0 | 1.38× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,592.5 | 1,154.0 | 1.38× faster |
| hypot | 1,024 elements | 9,105.3 | 6,595.1 | 1.38× faster |
| integer operator.true divide | 1,024 elements, int64 | 2,477.1 | 1,788.4 | 1.39× faster |
| sign | 1,024 elements | 1,183.8 | 854.0 | 1.39× faster |
| Output reuse: arccos | 8 × 3, float64 | 538.0 | 385.6 | 1.40× faster |
| squeeze | 1 × 3 | 282.2 | 202.2 | 1.40× faster |
| Array method: all | 1,024 elements | 1,297.0 | 928.9 | 1.40× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 3,822.5 | 2,736.5 | 1.40× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 1,492.1 | 1,065.9 | 1.40× faster |
| Output reuse: sinh | 8 × 3, float64 | 732.3 | 522.8 | 1.40× faster |
| Output reuse: cos | 8 × 3, float64 | 534.4 | 380.9 | 1.40× faster |
| random.seed | seed value | 1,377.3 | 976.5 | 1.41× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 1,088.0 | 767.0 | 1.42× faster |
| operator.floordiv | 1,024 elements | 8,345.2 | 5,862.0 | 1.42× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 985.0 | 689.5 | 1.43× faster |
| integer floor divide | 1,024 elements, int64 | 8,402.7 | 5,863.3 | 1.43× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,017.0 | 2,798.0 | 1.44× faster |
| repeat | 1,024 elements | 2,902.6 | 2,016.4 | 1.44× faster |
| take | 1,024 elements | 2,244.5 | 1,559.1 | 1.44× faster |
| Array method: ravel | 3 elements | 139.9 | 97.1 | 1.44× faster |
| Array method: prod | 1,024 elements | 1,728.4 | 1,199.0 | 1.44× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 1,220.3 | 845.9 | 1.44× faster |
| bitwise and | 1,024 elements | 650.8 | 449.9 | 1.45× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 1,234.6 | 852.6 | 1.45× faster |
| Output reuse: right shift | 512 × 3, int64 | 1,226.1 | 845.6 | 1.45× faster |
| Array method: ravel | 1,024 elements | 141.6 | 97.6 | 1.45× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 3,666.0 | 2,522.5 | 1.45× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 4,212.0 | 2,895.5 | 1.45× faster |
| ceil | 1,024 elements | 606.5 | 416.7 | 1.46× faster |
| random.randint | 1,024 elements | 11,813.8 | 8,097.8 | 1.46× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,586.5 | 1,087.0 | 1.46× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,253.0 | 855.5 | 1.46× faster |
| frombuffer.writable | 1,024 elements | 243.7 | 166.2 | 1.47× faster |
| Output reuse: tan | 8 × 3, float64 | 560.1 | 381.8 | 1.47× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 21,711.5 | 14,794.5 | 1.47× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 1,598.0 | 1,087.0 | 1.47× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 4,259.5 | 2,896.0 | 1.47× faster |
| floor | 1,024 elements | 621.8 | 422.3 | 1.47× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 1,032.5 | 701.0 | 1.47× faster |
| Output reuse: sin | 8 × 3, float64 | 555.3 | 376.6 | 1.47× faster |
| Output reuse: floor divide | 8 × 3, float64 | 840.0 | 569.0 | 1.48× faster |
| float64 | scalar 1,024 | 134.5 | 91.1 | 1.48× faster |
| frombuffer.writable | 3 elements | 247.5 | 167.6 | 1.48× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,405.0 | 948.0 | 1.48× faster |
| float64 | scalar 3 | 134.1 | 90.4 | 1.48× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,222.0 | 2,169.0 | 1.49× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 25,850.5 | 17,395.7 | 1.49× faster |
| sqrt out | 512 elements | 785.3 | 527.8 | 1.49× faster |
| bitwise or | 1,024 elements | 630.1 | 421.7 | 1.49× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 7,127.0 | 4,768.5 | 1.49× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 7,188.5 | 4,800.5 | 1.50× faster |
| concatenate | 1,024 elements | 1,017.4 | 679.1 | 1.50× faster |
| atleast 1d | 3 elements | 244.7 | 163.2 | 1.50× faster |
| atleast 1d | 1,024 elements | 244.6 | 163.1 | 1.50× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 4,856.0 | 3,236.0 | 1.50× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,595.0 | 3,058.0 | 1.50× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,395.5 | 928.5 | 1.50× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,112.5 | 2,734.5 | 1.50× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,637.5 | 3,082.0 | 1.50× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,404.0 | 932.5 | 1.51× faster |
| Output reuse: logical and | 512 × 3, float64 | 3,554.4 | 2,360.7 | 1.51× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,274.5 | 2,173.0 | 1.51× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,750.5 | 3,152.0 | 1.51× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,461.0 | 968.5 | 1.51× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 22,239.0 | 14,736.0 | 1.51× faster |
| Array method: reshape | 3 elements | 208.3 | 137.9 | 1.51× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 21,751.5 | 14,391.0 | 1.51× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,404.0 | 928.0 | 1.51× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 21,937.5 | 14,469.0 | 1.52× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,404.5 | 926.0 | 1.52× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 21,390.0 | 14,099.0 | 1.52× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 1,620.0 | 1,067.5 | 1.52× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 6,866.0 | 4,514.0 | 1.52× faster |
| Output reuse: power | 8 × 3, float64 | 1,057.4 | 693.4 | 1.52× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,650.0 | 1,082.0 | 1.52× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,722.5 | 3,096.5 | 1.53× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 6,889.0 | 4,504.5 | 1.53× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 26,224.8 | 17,145.3 | 1.53× faster |
| Arguments: fromiter count | 512 Python integers | 10,285.1 | 6,716.2 | 1.53× faster |
| fromiter | 1,024 elements | 19,947.2 | 13,021.8 | 1.53× faster |
| frombuffer | 3 elements | 251.3 | 163.8 | 1.53× faster |
| frombuffer | 1,024 elements | 252.9 | 164.8 | 1.53× faster |
| iterable | 3 elements | 129.5 | 84.3 | 1.54× faster |
| iterable | 1,024 elements | 130.1 | 84.5 | 1.54× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,480.0 | 961.0 | 1.54× faster |
| zeros | 1,024 elements | 288.6 | 186.9 | 1.54× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 4,402.0 | 2,847.0 | 1.55× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 17,684.0 | 11,432.5 | 1.55× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 21,633.5 | 13,975.0 | 1.55× faster |
| bitwise xor | 1,024 elements | 647.8 | 417.7 | 1.55× faster |
| integer subtract | 1,024 elements, int64 | 649.6 | 418.7 | 1.55× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 21,989.5 | 14,173.0 | 1.55× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 4,054.5 | 2,613.0 | 1.55× faster |
| concatenate | 3 elements | 580.4 | 373.9 | 1.55× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 9,590.5 | 6,169.0 | 1.55× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 27,191.1 | 17,442.8 | 1.56× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 22,278.5 | 14,271.0 | 1.56× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,851.5 | 2,465.5 | 1.56× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 5,000.5 | 3,201.0 | 1.56× faster |
| Output reuse: remainder | 8 × 3, float64 | 819.9 | 524.2 | 1.56× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 7,003.5 | 4,477.0 | 1.56× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,571.0 | 2,917.5 | 1.57× faster |
| Arguments: transpose axes | 8 × 3, float64 | 466.2 | 296.8 | 1.57× faster |
| Output reuse: negative | 512 × 3, float64 | 705.0 | 448.0 | 1.57× faster |
| matmul | 1,024 elements | 880.4 | 559.0 | 1.57× faster |
| flip | 1,024 elements | 408.4 | 258.9 | 1.58× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 1,839.5 | 1,164.5 | 1.58× faster |
| Arguments: transpose axes | 512 × 3, float64 | 471.7 | 298.6 | 1.58× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,484.5 | 939.5 | 1.58× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,668.0 | 2,953.5 | 1.58× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 9,445.5 | 5,976.0 | 1.58× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,172.0 | 741.5 | 1.58× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,157.0 | 730.5 | 1.58× faster |
| abs | 1,024 elements | 600.6 | 379.2 | 1.58× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 698.1 | 440.6 | 1.58× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,132.5 | 2,606.0 | 1.59× faster |
| Output reuse: add | 512 × 3, float64 | 951.1 | 599.2 | 1.59× faster |
| absolute | 1,024 elements | 601.4 | 378.8 | 1.59× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,210.0 | 2,646.5 | 1.59× faster |
| Output reuse: abs | 512 × 3, float64 | 781.3 | 490.8 | 1.59× faster |
| flip | 3 elements | 411.6 | 258.4 | 1.59× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,497.0 | 939.0 | 1.59× faster |
| zeros | 3 elements | 169.3 | 105.8 | 1.60× faster |
| Output reuse: subtract | 512 × 3, float64 | 945.2 | 590.5 | 1.60× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,491.0 | 928.0 | 1.61× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,497.0 | 929.0 | 1.61× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,554.5 | 964.5 | 1.61× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 709.7 | 440.3 | 1.61× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,006.0 | 2,485.0 | 1.61× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 8,714.0 | 5,396.5 | 1.61× faster |
| empty | 3 elements | 167.1 | 103.4 | 1.62× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,178.0 | 728.0 | 1.62× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 19,748.0 | 12,184.5 | 1.62× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,207.0 | 744.5 | 1.62× faster |
| interp.periodic | 1,024 elements | 37,621.7 | 23,144.9 | 1.63× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,557.0 | 956.5 | 1.63× faster |
| nvarray | 3 elements | 169.1 | 103.8 | 1.63× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,037.5 | 2,476.0 | 1.63× faster |
| integer negative | 1,024 elements, int64 | 561.8 | 344.5 | 1.63× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 17,819.0 | 10,925.5 | 1.63× faster |
| indices | 32 × 32 | 3,083.7 | 1,889.4 | 1.63× faster |
| Arguments: take clip | 8 × 3, float64 | 1,117.7 | 684.0 | 1.63× faster |
| Output reuse: logical not | 8 × 3, float64 | 412.0 | 252.1 | 1.63× faster |
| Arguments: stack axis | 512 × 3, float64 | 5,538.2 | 3,374.3 | 1.64× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 19,138.5 | 11,656.0 | 1.64× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,194.0 | 727.0 | 1.64× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,578.5 | 961.0 | 1.64× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 18,950.0 | 11,536.5 | 1.64× faster |
| integer operator.multiply | 1,024 elements, int64 | 864.6 | 525.9 | 1.64× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,199.5 | 729.0 | 1.65× faster |
| log | 1,024 elements | 6,060.9 | 3,666.7 | 1.65× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,111.5 | 2,485.0 | 1.65× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,677.5 | 2,824.5 | 1.66× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 18,326.0 | 11,048.0 | 1.66× faster |
| negative | 1,024 elements | 573.5 | 345.3 | 1.66× faster |
| Output reuse: log | 512 × 3, float64 | 8,865.8 | 5,334.4 | 1.66× faster |
| where(condition): 1d | 8 elements | 372.7 | 223.0 | 1.67× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 3,717.0 | 2,223.0 | 1.67× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 19,788.5 | 11,834.5 | 1.67× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 1,141.1 | 682.3 | 1.67× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 874.4 | 522.5 | 1.67× faster |
| diagonal | 1 × 3 | 600.6 | 358.8 | 1.67× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 19,530.5 | 11,655.5 | 1.68× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,224.0 | 730.0 | 1.68× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 8,967.0 | 5,345.5 | 1.68× faster |
| diagonal | 32 × 32 | 601.4 | 357.5 | 1.68× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,199.0 | 712.5 | 1.68× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,614.5 | 2,742.0 | 1.68× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,192.0 | 708.0 | 1.68× faster |
| 3D vector component-wise multiplication | pre-existing rows | 412.6 | 245.0 | 1.68× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 3,790.0 | 2,247.5 | 1.69× faster |
| var | 1,024 elements | 9,971.4 | 5,910.5 | 1.69× faster |
| Output reuse: left shift | 512 × 3, int64 | 1,169.4 | 692.6 | 1.69× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,503.0 | 2,074.0 | 1.69× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 17,226.0 | 10,180.5 | 1.69× faster |
| Arguments: take clip | 512 × 3, float64 | 2,552.5 | 1,506.2 | 1.69× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,246.5 | 734.5 | 1.70× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,254.5 | 737.0 | 1.70× faster |
| copysign | 3 elements | 397.9 | 233.6 | 1.70× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,237.0 | 726.0 | 1.70× faster |
| Arguments: fromiter count | 8 Python integers | 722.5 | 424.0 | 1.70× faster |
| ndim | 3 elements | 181.1 | 106.1 | 1.71× faster |
| ndim | 1,024 elements | 182.5 | 106.9 | 1.71× faster |
| Arguments: take wrap | 8 × 3, float64 | 1,127.9 | 659.5 | 1.71× faster |
| logical or | 1,024 elements | 1,609.4 | 940.6 | 1.71× faster |
| fromiter | 3 elements | 535.9 | 312.2 | 1.72× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,284.0 | 748.0 | 1.72× faster |
| Arguments: empty like shape | 8 × 3, float64 | 416.0 | 242.3 | 1.72× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,251.5 | 727.5 | 1.72× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 1,136.9 | 660.4 | 1.72× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 3,469.0 | 2,015.0 | 1.72× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,599.5 | 2,087.5 | 1.72× faster |
| array | 3 elements | 319.1 | 184.1 | 1.73× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 5,609.5 | 3,231.0 | 1.74× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 948.5 | 546.0 | 1.74× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 3,825.5 | 2,202.0 | 1.74× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 3,843.5 | 2,212.0 | 1.74× faster |
| in-place floor divide | 1,024 elements | 2,184.0 | 1,256.5 | 1.74× faster |
| Array protocol: unpickle | 1,024 int64 elements | 3,710.5 | 2,130.6 | 1.74× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,292.5 | 740.0 | 1.75× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,241.0 | 707.5 | 1.75× faster |
| exp | 1,024 elements | 5,974.1 | 3,399.8 | 1.76× faster |
| Output reuse: exp | 512 × 3, float64 | 8,683.4 | 4,936.1 | 1.76× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,817.0 | 2,732.0 | 1.76× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 1,145.6 | 649.6 | 1.76× faster |
| Arguments: round decimals | 8 × 3, float64 | 2,291.7 | 1,298.9 | 1.76× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,228.5 | 695.5 | 1.77× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 436.9 | 247.3 | 1.77× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,283.5 | 726.0 | 1.77× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,306.0 | 738.5 | 1.77× faster |
| nvarray | 1,024 elements | 293.5 | 165.9 | 1.77× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,255.5 | 707.0 | 1.78× faster |
| operator.xor | 1,024 elements | 734.8 | 413.2 | 1.78× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 1,261.5 | 708.0 | 1.78× faster |
| empty like | 3 elements | 282.6 | 158.6 | 1.78× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 8,547.0 | 4,793.0 | 1.78× faster |
| var | 3 elements | 8,442.4 | 4,727.9 | 1.79× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 8,931.5 | 4,999.0 | 1.79× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 8,842.5 | 4,948.5 | 1.79× faster |
| fmin | 3 elements | 427.8 | 239.3 | 1.79× faster |
| fmax | 3 elements | 428.2 | 239.5 | 1.79× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 8,440.5 | 4,714.0 | 1.79× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,080.0 | 2,273.0 | 1.79× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 5,747.0 | 3,201.0 | 1.80× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1,228.5 | 683.5 | 1.80× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,319.0 | 733.5 | 1.80× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 4,581.5 | 2,543.5 | 1.80× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 16,936.0 | 9,400.5 | 1.80× faster |
| Array method: max | 1,024 elements | 727.4 | 402.6 | 1.81× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 5,141.5 | 2,841.0 | 1.81× faster |
| Array protocol: unpickle | 3 int64 elements | 2,982.6 | 1,647.4 | 1.81× faster |
| fabs | 3 elements | 361.8 | 199.3 | 1.82× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,343.5 | 1,841.5 | 1.82× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,330.5 | 731.0 | 1.82× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 2,206.5 | 1,211.5 | 1.82× faster |
| Array method: min | 1,024 elements | 734.3 | 403.1 | 1.82× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 24,531.0 | 13,461.5 | 1.82× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 5,236.5 | 2,873.5 | 1.82× faster |
| Arguments: stack dtype | 512 × 3, float64 | 3,918.6 | 2,147.1 | 1.83× faster |
| Output reuse: stack | 512 × 3, float64 | 7,232.5 | 3,955.4 | 1.83× faster |
| size | 1,024 elements | 218.5 | 119.4 | 1.83× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,924.1 | 1,050.7 | 1.83× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,131.5 | 2,255.0 | 1.83× faster |
| empty | 1,024 elements | 217.7 | 118.7 | 1.83× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,119.5 | 2,243.5 | 1.84× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 24,964.5 | 13,588.0 | 1.84× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,131.5 | 2,246.0 | 1.84× faster |
| size | 3 elements | 220.0 | 119.5 | 1.84× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 983.3 | 532.8 | 1.85× faster |
| bincount | 3 elements | 353.1 | 191.3 | 1.85× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,157.0 | 626.5 | 1.85× faster |
| bitwise not | 1,024 elements | 547.6 | 296.3 | 1.85× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 6,872.0 | 3,715.0 | 1.85× faster |
| arange | 1,024 elements | 671.3 | 362.6 | 1.85× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,372.5 | 1,815.0 | 1.86× faster |
| bitwise invert | 1,024 elements | 551.1 | 296.2 | 1.86× faster |
| arcsinh | 3 elements | 401.3 | 215.1 | 1.87× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,846.0 | 2,596.5 | 1.87× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 22,913.0 | 12,276.5 | 1.87× faster |
| subtract | 3 elements | 409.5 | 219.4 | 1.87× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 3,102.0 | 1,660.5 | 1.87× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 26,206.0 | 14,026.0 | 1.87× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,314.5 | 702.5 | 1.87× faster |
| Output reuse: radians | 8 × 3, float64 | 408.5 | 218.3 | 1.87× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,305.0 | 697.0 | 1.87× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 6,669.0 | 3,561.5 | 1.87× faster |
| atleast 2d | 1,024 elements | 470.6 | 251.2 | 1.87× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 3,991.5 | 2,130.5 | 1.87× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 4,010.0 | 2,138.5 | 1.88× faster |
| integer operator.invert | 1,024 elements, int64 | 554.0 | 295.0 | 1.88× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 3,062.5 | 1,629.0 | 1.88× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,770.0 | 2,536.0 | 1.88× faster |
| atleast 2d | 3 elements | 471.0 | 250.4 | 1.88× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 1,306.5 | 694.5 | 1.88× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 1,148.5 | 610.5 | 1.88× faster |
| sinh | 3 elements | 401.5 | 213.4 | 1.88× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 387.3 | 205.7 | 1.88× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,286.0 | 680.5 | 1.89× faster |
| rint | 3 elements | 360.1 | 190.5 | 1.89× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 2,200.0 | 1,163.5 | 1.89× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 17,408.0 | 9,206.0 | 1.89× faster |
| Output reuse: fmin | 512 × 3, float64 | 1,434.7 | 758.1 | 1.89× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 443.0 | 234.0 | 1.89× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 3,894.5 | 2,056.5 | 1.89× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 1,435.1 | 757.1 | 1.90× faster |
| Output reuse: clip | 512 × 3, float64 | 2,681.7 | 1,414.4 | 1.90× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 972.0 | 512.5 | 1.90× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,092.5 | 576.0 | 1.90× faster |
| Arguments: tobytes order | 512 × 3, float64 | 975.9 | 514.5 | 1.90× faster |
| searchsorted | 1,024 elements | 13,713.1 | 7,226.8 | 1.90× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 19,180.5 | 10,108.0 | 1.90× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 468.6 | 246.8 | 1.90× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,953.5 | 1,555.5 | 1.90× faster |
| squeeze | 1 × 16 × 64 | 285.9 | 150.5 | 1.90× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 5,182.4 | 2,726.4 | 1.90× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,867.5 | 2,560.0 | 1.90× faster |
| integer operator.negative | 1,024 elements, int64 | 610.0 | 320.8 | 1.90× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 3,007.5 | 1,581.0 | 1.90× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 444.0 | 232.5 | 1.91× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 3,841.5 | 2,011.5 | 1.91× faster |
| integer add | 1,024 elements, int64 | 680.4 | 356.1 | 1.91× faster |
| add | 3 elements | 396.7 | 207.6 | 1.91× faster |
| 2D vector component-wise multiplication | pre-existing rows | 411.1 | 215.0 | 1.91× faster |
| integer less | 3 elements, int64 | 593.1 | 309.8 | 1.91× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,343.5 | 701.0 | 1.92× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 26,706.0 | 13,920.0 | 1.92× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,780.5 | 2,487.5 | 1.92× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 432.5 | 225.0 | 1.92× faster |
| column stack | 1,024 elements | 2,556.6 | 1,329.8 | 1.92× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 436.5 | 227.0 | 1.92× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,292.5 | 672.0 | 1.92× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 24,397.5 | 12,676.0 | 1.92× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,835.0 | 2,511.5 | 1.93× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 18,623.5 | 9,671.0 | 1.93× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 18,703.0 | 9,709.5 | 1.93× faster |
| Array protocol: pickle | 1,024 int64 elements | 4,581.9 | 2,378.0 | 1.93× faster |
| Array method: copy | 3 elements | 243.4 | 126.1 | 1.93× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 456.5 | 236.5 | 1.93× faster |
| invert | 1,024 elements | 571.4 | 295.7 | 1.93× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,995.5 | 2,582.5 | 1.93× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,992.0 | 2,577.5 | 1.94× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,008.5 | 2,584.0 | 1.94× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 438.0 | 225.5 | 1.94× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 23,964.5 | 12,330.5 | 1.94× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,500.0 | 771.5 | 1.94× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 3,263.5 | 1,678.5 | 1.94× faster |
| Output reuse: divide | 8 × 3, float64 | 633.8 | 325.7 | 1.95× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 4,370.0 | 2,244.5 | 1.95× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 19,459.5 | 9,994.0 | 1.95× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 1,051.5 | 540.0 | 1.95× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,109.0 | 569.5 | 1.95× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,691.0 | 2,922.0 | 1.95× faster |
| fmin.different | 3 elements | 389.8 | 200.1 | 1.95× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 5,004.0 | 2,568.5 | 1.95× faster |
| Array method: flatten | 3 elements | 248.5 | 127.5 | 1.95× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,104.0 | 566.0 | 1.95× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 24,613.5 | 12,606.5 | 1.95× faster |
| sin out | 8 elements | 442.2 | 226.4 | 1.95× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,943.0 | 2,526.0 | 1.96× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,757.0 | 2,937.5 | 1.96× faster |
| Output reuse: vecdot | 512 × 3, float64 | 4,751.7 | 2,420.7 | 1.96× faster |
| Arguments: bincount weights | 8 elements | 545.0 | 277.6 | 1.96× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 3,392.8 | 1,727.2 | 1.96× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,306.5 | 665.0 | 1.96× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,274.5 | 1,666.0 | 1.97× faster |
| expm1 | 3 elements | 375.0 | 190.6 | 1.97× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 21,533.0 | 10,932.5 | 1.97× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 1,015.0 | 515.0 | 1.97× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 22,651.0 | 11,490.5 | 1.97× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,717.0 | 3,405.0 | 1.97× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 1,091.0 | 553.0 | 1.97× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,827.0 | 2,446.5 | 1.97× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 4,632.0 | 2,344.5 | 1.98× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,921.0 | 2,488.0 | 1.98× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 4,363.0 | 2,205.5 | 1.98× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,302.0 | 658.0 | 1.98× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,124.0 | 568.0 | 1.98× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 4,180.0 | 2,110.5 | 1.98× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 3,299.5 | 1,665.5 | 1.98× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 2,203.0 | 1,112.0 | 1.98× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 4,230.5 | 2,134.0 | 1.98× faster |
| log10 | 3 elements | 383.2 | 193.0 | 1.99× faster |
| Arguments: empty like shape | 512 × 3, float64 | 472.6 | 238.0 | 1.99× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,356.5 | 683.0 | 1.99× faster |
| log1p | 3 elements | 379.6 | 190.8 | 1.99× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,313.5 | 1,664.0 | 1.99× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 4,437.0 | 2,228.0 | 1.99× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 3,174.3 | 1,592.0 | 1.99× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,601.0 | 802.5 | 2.00× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,889.5 | 3,453.0 | 2.00× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 1,184.2 | 593.5 | 2.00× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,345.0 | 673.5 | 2.00× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 4,448.0 | 2,226.0 | 2.00× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,191.0 | 2,594.5 | 2.00× faster |
| squared distance | 1,024 elements | 1,521.1 | 759.9 | 2.00× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 4,694.0 | 2,343.5 | 2.00× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,288.0 | 2,639.5 | 2.00× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,010.0 | 2,999.0 | 2.00× faster |
| empty like | 1,024 elements | 314.9 | 157.1 | 2.00× faster |
| 3D vector subtraction | pre-existing rows | 414.2 | 206.4 | 2.01× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 22,193.5 | 11,050.5 | 2.01× faster |
| log | 3 elements | 372.2 | 185.3 | 2.01× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,920.0 | 2,947.0 | 2.01× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,037.0 | 3,002.5 | 2.01× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 22,206.0 | 11,030.0 | 2.01× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,053.0 | 2,998.5 | 2.02× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 1,116.5 | 553.0 | 2.02× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,567.5 | 776.0 | 2.02× faster |
| Output reuse: add | 8 × 3, float64 | 644.5 | 318.4 | 2.02× faster |
| where(condition): 2d | 8 × 2 | 664.8 | 328.2 | 2.03× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 1,080.0 | 531.5 | 2.03× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 9,289.5 | 4,566.0 | 2.03× faster |
| arcsin | 3 elements | 373.0 | 183.2 | 2.04× faster |
| array split | 1,024 elements | 5,532.7 | 2,716.2 | 2.04× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 23,194.0 | 11,379.5 | 2.04× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,374.0 | 674.0 | 2.04× faster |
| Output reuse: take | 8 × 3, float64 | 1,729.3 | 847.9 | 2.04× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,105.5 | 2,503.0 | 2.04× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,424.0 | 697.5 | 2.04× faster |
| arctan2 | 3 elements | 416.0 | 203.6 | 2.04× faster |
| logical xor | 3 elements | 386.6 | 189.2 | 2.04× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,167.0 | 571.0 | 2.04× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,131.5 | 553.5 | 2.04× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,835.5 | 1,386.0 | 2.05× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 23,021.0 | 11,249.5 | 2.05× faster |
| prod | 1,024 elements | 2,354.0 | 1,148.8 | 2.05× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 4,901.0 | 2,385.5 | 2.05× faster |
| 3D vector addition | pre-existing rows | 412.1 | 200.4 | 2.06× faster |
| Output reuse: multiply | 8 × 3, float64 | 648.2 | 314.9 | 2.06× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 747.3 | 362.8 | 2.06× faster |
| arctan | 3 elements | 386.9 | 187.4 | 2.06× faster |
| divide | 3 elements | 367.8 | 178.1 | 2.07× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,096.0 | 530.5 | 2.07× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 4,731.5 | 2,289.0 | 2.07× faster |
| Output reuse: argmin | 512 × 3, float64 | 4,058.2 | 1,961.7 | 2.07× faster |
| nonzero | 1,024 elements | 2,903.2 | 1,403.3 | 2.07× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 4,686.0 | 2,263.0 | 2.07× faster |
| Output reuse: subtract | 8 × 3, float64 | 646.7 | 312.0 | 2.07× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,202.0 | 2,509.0 | 2.07× faster |
| logical or | 3 elements | 390.4 | 188.2 | 2.07× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 5,269.0 | 2,536.5 | 2.08× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.0 | 529.0 | 2.08× faster |
| split | 1,024 elements | 6,116.8 | 2,941.1 | 2.08× faster |
| true divide | 3 elements | 398.4 | 191.5 | 2.08× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,374.5 | 2,102.5 | 2.08× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,638.5 | 1,748.5 | 2.08× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 4,722.5 | 2,268.0 | 2.08× faster |
| 2D vector subtraction | pre-existing rows | 414.2 | 198.9 | 2.08× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 711.0 | 341.0 | 2.09× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,126.0 | 540.0 | 2.09× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,091.2 | 523.3 | 2.09× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 7,759.0 | 3,719.0 | 2.09× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 9,625.0 | 4,608.5 | 2.09× faster |
| exp | 3 elements | 403.4 | 193.1 | 2.09× faster |
| cumprod | 1,024 elements | 5,294.6 | 2,531.7 | 2.09× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 22,220.0 | 10,624.0 | 2.09× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,516.0 | 1,680.5 | 2.09× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,979.5 | 1,423.5 | 2.09× faster |
| Output reuse: concatenate | 8 × 3, float64 | 799.2 | 381.7 | 2.09× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,112.0 | 530.5 | 2.10× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 764.2 | 363.9 | 2.10× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,427.5 | 679.5 | 2.10× faster |
| degrees | 3 elements | 338.9 | 161.3 | 2.10× faster |
| Output reuse: fmax | 512 × 3, float64 | 1,407.1 | 668.7 | 2.10× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,326.5 | 630.0 | 2.11× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,305.0 | 1,569.0 | 2.11× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 7,556.0 | 3,585.5 | 2.11× faster |
| integer divmod | 3 elements, int64 | 964.3 | 457.2 | 2.11× faster |
| rad2deg | 3 elements | 341.1 | 161.6 | 2.11× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,310.5 | 1,568.0 | 2.11× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 22,459.0 | 10,620.0 | 2.11× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 3,382.5 | 1,599.0 | 2.12× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 1,164.0 | 549.5 | 2.12× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,290.0 | 2,025.0 | 2.12× faster |
| radians | 3 elements | 337.6 | 159.3 | 2.12× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,013.0 | 1,421.0 | 2.12× faster |
| Array method: flatten | 1,024 elements | 415.6 | 195.9 | 2.12× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 3,609.0 | 1,700.0 | 2.12× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 725.0 | 341.5 | 2.12× faster |
| vector norm: ord=2, axis=0 | 512 elements | 2,388.1 | 1,124.4 | 2.12× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 1,417.1 | 666.8 | 2.13× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,919.0 | 902.5 | 2.13× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 1,990.5 | 935.5 | 2.13× faster |
| arange | 3 elements | 354.5 | 166.6 | 2.13× faster |
| signbit | 3 elements | 364.6 | 171.3 | 2.13× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,123.5 | 1,937.0 | 2.13× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 729.5 | 342.0 | 2.13× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 4,616.5 | 2,163.5 | 2.13× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,132.5 | 529.5 | 2.14× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,506.0 | 2,572.5 | 2.14× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 776.4 | 362.6 | 2.14× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 4,581.5 | 2,139.0 | 2.14× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 12,447.0 | 5,805.5 | 2.14× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,325.5 | 1,548.5 | 2.15× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,115.5 | 518.0 | 2.15× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,376.0 | 1,566.0 | 2.16× faster |
| Array method: copy | 1,024 elements | 404.5 | 187.5 | 2.16× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,149.5 | 1,459.5 | 2.16× faster |
| array equiv | 1,024 elements | 1,845.2 | 854.9 | 2.16× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,373.5 | 636.0 | 2.16× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,101.5 | 509.5 | 2.16× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,085.0 | 1,426.5 | 2.16× faster |
| operator.divmod | 3 elements | 1,034.0 | 477.3 | 2.17× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,159.0 | 535.0 | 2.17× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,455.5 | 1,594.5 | 2.17× faster |
| deg2rad | 3 elements | 345.5 | 159.4 | 2.17× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,649.5 | 2,602.5 | 2.17× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,268.0 | 584.0 | 2.17× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,896.0 | 873.0 | 2.17× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,050.0 | 1,404.0 | 2.17× faster |
| log2 | 3 elements | 405.7 | 186.5 | 2.18× faster |
| Array method: astype | 3 elements | 309.3 | 142.1 | 2.18× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,213.5 | 556.5 | 2.18× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,219.0 | 559.0 | 2.18× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,136.5 | 520.0 | 2.19× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,435.5 | 655.0 | 2.19× faster |
| Array protocol: reversed | 1,024 int64 elements | 26,331.8 | 12,014.8 | 2.19× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,243.5 | 567.0 | 2.19× faster |
| integer operator.subtract | 1,024 elements, int64 | 758.6 | 345.5 | 2.20× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,233.0 | 561.5 | 2.20× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,866.0 | 2,212.0 | 2.20× faster |
| isfinite | 3 elements | 379.3 | 172.4 | 2.20× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,676.0 | 2,125.0 | 2.20× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,238.0 | 562.5 | 2.20× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,666.0 | 2,120.0 | 2.20× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,252.5 | 569.0 | 2.20× faster |
| isnan | 3 elements | 379.4 | 172.2 | 2.20× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,658.5 | 2,113.0 | 2.20× faster |
| flatnonzero | 1,024 elements | 3,318.3 | 1,504.3 | 2.21× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,107.5 | 502.0 | 2.21× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,257.0 | 1,476.0 | 2.21× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,905.0 | 2,221.5 | 2.21× faster |
| Arguments: sort descending | 512 × 3, float64 | 12,058.2 | 5,459.5 | 2.21× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,114.0 | 504.0 | 2.21× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,557.5 | 2,061.0 | 2.21× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 1,139.0 | 515.0 | 2.21× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,275.5 | 576.5 | 2.21× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 4,905.5 | 2,216.5 | 2.21× faster |
| Output reuse: sign | 8 × 3, float64 | 414.8 | 187.4 | 2.21× faster |
| isinf | 3 elements | 379.4 | 171.3 | 2.21× faster |
| where(condition): 1d | 512 elements | 1,447.6 | 653.4 | 2.22× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 1,161.0 | 524.0 | 2.22× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 50,105.5 | 22,588.5 | 2.22× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 4,963.0 | 2,236.5 | 2.22× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 4,999.5 | 2,251.0 | 2.22× faster |
| Arguments: take wrap | 512 × 3, float64 | 3,279.4 | 1,476.1 | 2.22× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 680.5 | 306.0 | 2.22× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,241.0 | 557.5 | 2.23× faster |
| arcsinh | 1,024 elements | 17,024.2 | 7,647.8 | 2.23× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 5,211.5 | 2,340.5 | 2.23× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,257.0 | 564.0 | 2.23× faster |
| copysign | 1,024 elements | 1,249.9 | 560.0 | 2.23× faster |
| array split | 3 elements | 4,809.6 | 2,154.4 | 2.23× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,243.0 | 556.0 | 2.24× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 50,486.5 | 22,582.0 | 2.24× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,295.0 | 579.0 | 2.24× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,229.5 | 548.5 | 2.24× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 677.5 | 302.0 | 2.24× faster |
| integer operator.add | 1,024 elements, int64 | 772.6 | 344.1 | 2.25× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,127.5 | 502.0 | 2.25× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,269.0 | 565.0 | 2.25× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,038.5 | 1,351.5 | 2.25× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 3,824.5 | 1,700.0 | 2.25× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,353.5 | 1,489.0 | 2.25× faster |
| array equal | 1,024 elements | 1,603.0 | 711.4 | 2.25× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,867.5 | 1,713.0 | 2.26× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 28,377.8 | 12,566.6 | 2.26× faster |
| Output reuse: signbit | 8 × 3, float64 | 389.6 | 172.5 | 2.26× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,297.0 | 1,901.5 | 2.26× faster |
| Output reuse: invert | 8 × 3, int64 | 385.6 | 170.6 | 2.26× faster |
| Output reuse: sqrt | 8 × 3, float64 | 386.0 | 170.6 | 2.26× faster |
| Output reuse: floor | 8 × 3, float64 | 399.7 | 176.6 | 2.26× faster |
| Arguments: argsort descending | 512 × 3, float64 | 12,635.2 | 5,582.2 | 2.26× faster |
| Output reuse: ceil | 8 × 3, float64 | 399.2 | 176.3 | 2.26× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,347.5 | 1,477.0 | 2.27× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 3,903.0 | 1,722.0 | 2.27× faster |
| Output reuse: isfinite | 8 × 3, float64 | 414.5 | 182.5 | 2.27× faster |
| right shift | 3 elements | 399.3 | 175.8 | 2.27× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,314.0 | 1,459.0 | 2.27× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,267.5 | 557.5 | 2.27× faster |
| argmax | 1,024 elements | 1,171.0 | 514.4 | 2.28× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 1,116.0 | 490.0 | 2.28× faster |
| Output reuse: argmax | 512 × 3, float64 | 4,987.5 | 2,189.7 | 2.28× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,832.5 | 1,680.5 | 2.28× faster |
| transpose | 16 × 64 | 359.1 | 157.4 | 2.28× faster |
| Output reuse: concatenate | 512 × 3, float64 | 5,638.2 | 2,470.0 | 2.28× faster |
| floor | 3 elements | 348.7 | 152.6 | 2.29× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,258.5 | 549.5 | 2.29× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 5,485.0 | 2,392.5 | 2.29× faster |
| hypot | 3 elements | 388.5 | 169.4 | 2.29× faster |
| bitwise xor | 3 elements | 374.1 | 163.1 | 2.29× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 5,036.0 | 2,195.5 | 2.29× faster |
| Array protocol: pickle | 3 int64 elements | 4,202.0 | 1,831.6 | 2.29× faster |
| ceil | 3 elements | 348.6 | 151.8 | 2.30× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 5,311.5 | 2,312.0 | 2.30× faster |
| Arguments: interp period | 512 elements | 17,137.2 | 7,453.2 | 2.30× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 1,117.5 | 486.0 | 2.30× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,191.5 | 518.0 | 2.30× faster |
| Output reuse: isinf | 8 × 3, float64 | 405.8 | 176.4 | 2.30× faster |
| integer remainder | 3 elements, int64 | 410.5 | 178.4 | 2.30× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 3,457.5 | 1,502.5 | 2.30× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,871.5 | 813.0 | 2.30× faster |
| vstack | 1,024 elements | 2,263.5 | 981.4 | 2.31× faster |
| Output reuse: isnan | 8 × 3, float64 | 403.4 | 174.9 | 2.31× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,467.5 | 636.0 | 2.31× faster |
| Output reuse: rint | 8 × 3, float64 | 401.4 | 173.6 | 2.31× faster |
| integer equal | 3 elements, int64 | 379.2 | 163.9 | 2.31× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 834.4 | 360.4 | 2.32× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,304.5 | 563.0 | 2.32× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,470.0 | 1,928.0 | 2.32× faster |
| integer less equal | 3 elements, int64 | 434.2 | 187.2 | 2.32× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 5,447.0 | 2,348.0 | 2.32× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 5,667.9 | 2,440.9 | 2.32× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,977.5 | 2,143.5 | 2.32× faster |
| integer greater | 3 elements, int64 | 382.2 | 164.5 | 2.32× faster |
| diff | 1,024 elements | 2,101.7 | 904.2 | 2.32× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,924.5 | 2,118.5 | 2.32× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 1,881.0 | 808.0 | 2.33× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,334.0 | 573.0 | 2.33× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 26,512.4 | 11,386.7 | 2.33× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 1,198.5 | 514.5 | 2.33× faster |
| sqrt out | 8 elements | 381.0 | 163.5 | 2.33× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,339.0 | 574.5 | 2.33× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,284.5 | 551.0 | 2.33× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,015.0 | 2,149.5 | 2.33× faster |
| integer greater equal | 3 elements, int64 | 382.5 | 163.8 | 2.34× faster |
| integer floor divide | 3 elements, int64 | 420.0 | 179.8 | 2.34× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 688.0 | 294.5 | 2.34× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,303.0 | 556.5 | 2.34× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,443.0 | 616.0 | 2.34× faster |
| Output reuse: abs | 8 × 3, float64 | 399.3 | 170.3 | 2.34× faster |
| integer mod | 3 elements, int64 | 419.7 | 179.0 | 2.34× faster |
| copy | 3 elements | 457.0 | 194.8 | 2.35× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 3,859.5 | 1,645.0 | 2.35× faster |
| Output reuse: positive | 8 × 3, float64 | 398.1 | 169.4 | 2.35× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,855.0 | 1,214.0 | 2.35× faster |
| copy | 1,024 elements | 639.2 | 271.4 | 2.36× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 5,123.0 | 2,174.5 | 2.36× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,238.0 | 524.5 | 2.36× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,470.5 | 623.0 | 2.36× faster |
| not equal | 3 elements | 406.4 | 172.1 | 2.36× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,367.5 | 579.0 | 2.36× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,268.5 | 536.0 | 2.37× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,331.0 | 562.0 | 2.37× faster |
| less equal | 3 elements | 394.7 | 166.3 | 2.37× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,318.5 | 555.5 | 2.37× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,114.5 | 2,153.0 | 2.38× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,404.0 | 2,274.0 | 2.38× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,343.5 | 564.5 | 2.38× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,615.0 | 678.5 | 2.38× faster |
| less | 3 elements | 399.7 | 167.7 | 2.38× faster |
| tan | 3 elements | 353.5 | 148.3 | 2.38× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 919.0 | 385.5 | 2.38× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 19,075.5 | 8,001.0 | 2.38× faster |
| transpose | 1 × 3 | 362.6 | 152.0 | 2.39× faster |
| 3D vector component-wise division | pre-existing rows | 397.1 | 166.4 | 2.39× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,415.0 | 2,267.5 | 2.39× faster |
| greater | 3 elements | 394.8 | 165.3 | 2.39× faster |
| equal | 3 elements | 395.6 | 165.5 | 2.39× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,822.5 | 2,017.0 | 2.39× faster |
| split | 3 elements | 5,325.7 | 2,227.4 | 2.39× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,333.0 | 557.5 | 2.39× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,014.5 | 2,091.5 | 2.40× faster |
| shape | 3 elements | 203.4 | 84.8 | 2.40× faster |
| integer not equal | 3 elements, int64 | 393.8 | 164.1 | 2.40× faster |
| left shift | 3 elements | 392.2 | 163.4 | 2.40× faster |
| integer add | 3 elements, int64 | 374.3 | 155.9 | 2.40× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 4,548.5 | 1,892.0 | 2.40× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,879.0 | 781.5 | 2.40× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 1,147.0 | 477.0 | 2.40× faster |
| shape | 1,024 elements | 203.0 | 84.4 | 2.41× faster |
| 2D vector component-wise division | pre-existing rows | 395.2 | 164.3 | 2.41× faster |
| greater equal | 3 elements | 394.5 | 164.0 | 2.41× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,386.5 | 2,237.0 | 2.41× faster |
| sin | 3 elements | 352.6 | 146.4 | 2.41× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 4,547.0 | 1,887.5 | 2.41× faster |
| Output reuse: fabs | 8 × 3, float64 | 407.5 | 168.9 | 2.41× faster |
| integer power | 1,024 elements, int64 | 2,418.3 | 1,002.3 | 2.41× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,491.5 | 2,276.0 | 2.41× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,330.0 | 551.0 | 2.41× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,429.0 | 592.0 | 2.41× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 25,017.5 | 10,363.5 | 2.41× faster |
| Output reuse: right shift | 8 × 3, int64 | 767.8 | 317.9 | 2.42× faster |
| integer multiply | 3 elements, int64 | 374.7 | 155.1 | 2.42× faster |
| integer pow | 1,024 elements, int64 | 2,423.2 | 1,002.7 | 2.42× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,380.0 | 571.0 | 2.42× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 921.0 | 381.0 | 2.42× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 19,184.5 | 7,928.5 | 2.42× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 17,827.5 | 7,355.5 | 2.42× faster |
| cos | 3 elements | 351.5 | 145.0 | 2.42× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,441.0 | 2,240.5 | 2.43× faster |
| Output reuse: isneginf | 512 × 3, float64 | 2,018.6 | 830.6 | 2.43× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,223.0 | 2,149.0 | 2.43× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 4,186.4 | 1,721.8 | 2.43× faster |
| integer power | 3 elements, int64 | 399.7 | 163.8 | 2.44× faster |
| unique: return counts | 512 elements | 12,667.4 | 5,182.5 | 2.44× faster |
| integer pow | 3 elements, int64 | 400.9 | 163.9 | 2.45× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,297.1 | 530.2 | 2.45× faster |
| Output reuse: left shift | 8 × 3, int64 | 765.4 | 312.8 | 2.45× faster |
| Array protocol: iter | 1,024 int64 elements | 29,197.8 | 11,921.4 | 2.45× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,854.0 | 1,163.5 | 2.45× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 1,906.5 | 777.0 | 2.45× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 856.5 | 349.0 | 2.45× faster |
| Output reuse: hypot | 8 × 3, float64 | 814.8 | 332.0 | 2.45× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,337.0 | 544.5 | 2.46× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 4,215.5 | 1,716.0 | 2.46× faster |
| isscalar | 3 elements | 676.1 | 275.1 | 2.46× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 4,217.5 | 1,715.0 | 2.46× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 18,699.0 | 7,599.5 | 2.46× faster |
| result type | 1,024 elements | 184.1 | 74.8 | 2.46× faster |
| integer operator.power | 1,024 elements, int64 | 2,426.4 | 985.2 | 2.46× faster |
| result type | 3 elements | 184.0 | 74.6 | 2.47× faster |
| arccos | 3 elements | 347.8 | 141.0 | 2.47× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 685.0 | 277.5 | 2.47× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 727.0 | 294.5 | 2.47× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,853.0 | 1,154.5 | 2.47× faster |
| minimum | 3 elements | 395.2 | 159.9 | 2.47× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,294.0 | 523.0 | 2.47× faster |
| isscalar | 1,024 elements | 681.6 | 275.2 | 2.48× faster |
| logical and | 3 elements | 388.8 | 156.8 | 2.48× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 3,416.4 | 1,377.6 | 2.48× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 929.0 | 374.0 | 2.48× faster |
| Output reuse: vecdot | 8 × 3, float64 | 939.6 | 378.2 | 2.48× faster |
| arcsin | 1,024 elements | 6,193.6 | 2,491.9 | 2.49× faster |
| maximum | 3 elements | 398.5 | 160.2 | 2.49× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 2,486.4 | 998.6 | 2.49× faster |
| all | 1,024 elements | 2,189.6 | 879.3 | 2.49× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 934.0 | 375.0 | 2.49× faster |
| log1p | 1,024 elements | 8,356.9 | 3,354.2 | 2.49× faster |
| nonzero | 3 elements | 524.5 | 210.3 | 2.49× faster |
| Output reuse: negative | 8 × 3, float64 | 422.3 | 169.2 | 2.50× faster |
| reshape | 1,024 elements | 621.1 | 248.7 | 2.50× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,325.5 | 530.5 | 2.50× faster |
| divmod | 3 elements | 970.0 | 388.0 | 2.50× faster |
| unravel index | 3 elements | 790.9 | 316.0 | 2.50× faster |
| pow | 3 elements | 953.6 | 380.9 | 2.50× faster |
| where | 1,024 elements | 1,698.9 | 678.4 | 2.50× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,440.0 | 575.0 | 2.50× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 19,025.5 | 7,591.0 | 2.51× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,981.0 | 1,189.0 | 2.51× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 26,530.5 | 10,569.0 | 2.51× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,022.0 | 1,600.0 | 2.51× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 26,669.5 | 10,608.0 | 2.51× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 665.0 | 264.0 | 2.52× faster |
| arctan | 1,024 elements | 6,202.9 | 2,462.0 | 2.52× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,402.5 | 556.5 | 2.52× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 930.0 | 368.5 | 2.52× faster |
| Output reuse: arctan | 512 × 3, float64 | 8,926.9 | 3,529.6 | 2.53× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 936.5 | 370.0 | 2.53× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,274.0 | 1,686.0 | 2.53× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 26,040.0 | 10,261.5 | 2.54× faster |
| interp.unordered | 3 elements | 791.9 | 312.0 | 2.54× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,937.5 | 1,155.0 | 2.54× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,375.5 | 539.5 | 2.55× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 579.7 | 227.3 | 2.55× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,423.0 | 557.0 | 2.55× faster |
| bitwise invert | 3 elements | 337.9 | 131.9 | 2.56× faster |
| operator.right shift | 3 elements | 406.2 | 158.5 | 2.56× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,998.0 | 1,169.0 | 2.56× faster |
| integer operator.less equal | 3 elements, int64 | 408.4 | 159.2 | 2.57× faster |
| integer subtract | 3 elements, int64 | 399.3 | 155.4 | 2.57× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,019.0 | 1,174.5 | 2.57× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,396.5 | 543.0 | 2.57× faster |
| integer operator.bitwise and | 3 elements, int64 | 405.4 | 157.2 | 2.58× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 13,191.5 | 5,112.5 | 2.58× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 890.5 | 345.0 | 2.58× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 4,380.5 | 1,697.0 | 2.58× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 18,032.0 | 6,981.5 | 2.58× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 759.5 | 294.0 | 2.58× faster |
| integer operator.less | 3 elements, int64 | 409.8 | 158.6 | 2.58× faster |
| around.decimals | 3 elements | 2,283.8 | 883.7 | 2.58× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,317.0 | 1,670.0 | 2.59× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 894.5 | 346.0 | 2.59× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,326.5 | 1,670.0 | 2.59× faster |
| integer operator.greater | 3 elements, int64 | 410.8 | 158.4 | 2.59× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 804.0 | 310.0 | 2.59× faster |
| integer operator.equal | 3 elements, int64 | 410.5 | 158.2 | 2.59× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 933.8 | 359.8 | 2.60× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,451.0 | 559.0 | 2.60× faster |
| bitwise not | 3 elements | 339.1 | 130.6 | 2.60× faster |
| operator.floordiv | 3 elements | 453.5 | 174.6 | 2.60× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 769.5 | 296.0 | 2.60× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,369.0 | 1,679.0 | 2.60× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 8,577.5 | 3,295.0 | 2.60× faster |
| integer operator.bitwise or | 3 elements, int64 | 407.0 | 156.3 | 2.60× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 21,129.0 | 8,112.5 | 2.60× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,596.0 | 1,764.5 | 2.60× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 25,315.5 | 9,715.0 | 2.61× faster |
| Arguments: tobytes order | 8 × 3, float64 | 390.5 | 149.8 | 2.61× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 8,452.0 | 3,237.0 | 2.61× faster |
| Output reuse: arcsin | 512 × 3, float64 | 9,283.0 | 3,553.1 | 2.61× faster |
| interp | 3 elements | 792.7 | 303.4 | 2.61× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,596.0 | 1,759.0 | 2.61× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 895.0 | 342.5 | 2.61× faster |
| Arguments: stack dtype | 8 × 3, float64 | 2,186.7 | 836.7 | 2.61× faster |
| log2 | 1,024 elements | 7,400.9 | 2,831.3 | 2.61× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,291.5 | 494.0 | 2.61× faster |
| invert | 3 elements | 339.7 | 129.9 | 2.62× faster |
| random.rand | 3 elements | 524.4 | 200.5 | 2.62× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,423.0 | 1,688.5 | 2.62× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 24,667.5 | 9,404.0 | 2.62× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,123.0 | 1,190.0 | 2.62× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 720.5 | 274.5 | 2.62× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,488.5 | 567.0 | 2.63× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,216.0 | 1,605.5 | 2.63× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,464.5 | 1,698.5 | 2.63× faster |
| operator.xor | 3 elements | 414.3 | 157.6 | 2.63× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,357.0 | 2,037.0 | 2.63× faster |
| positive | 3 elements | 343.5 | 130.6 | 2.63× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 19,038.0 | 7,237.0 | 2.63× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 699.0 | 265.5 | 2.63× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,218.0 | 1,221.5 | 2.63× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 4,402.0 | 1,669.5 | 2.64× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,612.0 | 1,749.0 | 2.64× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,958.4 | 741.6 | 2.64× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,655.0 | 2,138.5 | 2.64× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,440.0 | 2,056.0 | 2.65× faster |
| Output reuse: log2 | 512 × 3, float64 | 10,808.0 | 4,082.9 | 2.65× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,275.5 | 1,237.0 | 2.65× faster |
| sign | 3 elements | 351.2 | 132.6 | 2.65× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 24,940.5 | 9,409.5 | 2.65× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,031.5 | 1,520.0 | 2.65× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,343.5 | 2,013.5 | 2.65× faster |
| Output reuse: log1p | 512 × 3, float64 | 12,858.9 | 4,843.6 | 2.65× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 24,814.0 | 9,342.5 | 2.66× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,464.0 | 2,056.5 | 2.66× faster |
| Output reuse: round | 8 × 3, float64 | 966.6 | 363.5 | 2.66× faster |
| Output reuse: take | 512 × 3, float64 | 3,723.8 | 1,400.2 | 2.66× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,653.0 | 1,373.5 | 2.66× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,390.0 | 522.0 | 2.66× faster |
| dot | 1,024 elements | 620.2 | 232.8 | 2.66× faster |
| integer maximum | 3 elements, int64 | 382.2 | 143.3 | 2.67× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,386.0 | 519.5 | 2.67× faster |
| frombuffer.offset | 1,024 elements | 478.0 | 179.1 | 2.67× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 885.5 | 331.5 | 2.67× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,702.5 | 2,132.5 | 2.67× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,386.5 | 518.0 | 2.68× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,338.5 | 499.5 | 2.68× faster |
| frombuffer.offset | 3 elements | 481.6 | 179.6 | 2.68× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 406.3 | 151.5 | 2.68× faster |
| round.decimals | 3 elements | 2,303.0 | 858.7 | 2.68× faster |
| logical not | 3 elements | 350.6 | 130.7 | 2.68× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,436.5 | 534.5 | 2.69× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,300.5 | 1,600.0 | 2.69× faster |
| arccos | 1,024 elements | 6,331.3 | 2,355.3 | 2.69× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,410.0 | 524.5 | 2.69× faster |
| integer operator.not equal | 3 elements, int64 | 424.4 | 157.8 | 2.69× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,680.0 | 1,367.5 | 2.69× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,402.5 | 521.0 | 2.69× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,404.0 | 521.5 | 2.69× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 24,142.0 | 8,967.0 | 2.69× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,107.0 | 1,524.5 | 2.69× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,374.0 | 510.0 | 2.69× faster |
| integer operator.remainder | 3 elements, int64 | 461.2 | 171.1 | 2.70× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 798.0 | 296.0 | 2.70× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 18,850.5 | 6,985.5 | 2.70× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,176.5 | 1,176.0 | 2.70× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,380.5 | 510.5 | 2.70× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 787.5 | 291.0 | 2.71× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 24,278.5 | 8,964.0 | 2.71× faster |
| integer operator.power | 3 elements, int64 | 424.7 | 156.8 | 2.71× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,431.5 | 528.0 | 2.71× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,520.5 | 560.0 | 2.72× faster |
| integer absolute | 3 elements, int64 | 340.1 | 125.2 | 2.72× faster |
| integer abs | 3 elements, int64 | 339.9 | 125.0 | 2.72× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,410.0 | 518.5 | 2.72× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,300.0 | 1,213.5 | 2.72× faster |
| integer positive | 3 elements, int64 | 355.3 | 130.5 | 2.72× faster |
| integer minimum | 3 elements, int64 | 388.0 | 142.5 | 2.72× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 3,730.5 | 1,370.0 | 2.72× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,259.0 | 1,196.5 | 2.72× faster |
| integer operator.multiply | 3 elements, int64 | 402.1 | 147.6 | 2.72× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,382.0 | 506.0 | 2.73× faster |
| operator.left shift | 3 elements | 429.9 | 157.2 | 2.73× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,764.0 | 1,375.5 | 2.74× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,033.5 | 1,473.5 | 2.74× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,440.5 | 526.0 | 2.74× faster |
| count nonzero | 3 elements | 273.6 | 99.9 | 2.74× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 3,736.0 | 1,363.0 | 2.74× faster |
| integer operator.add | 3 elements, int64 | 405.4 | 147.8 | 2.74× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 18,847.0 | 6,865.0 | 2.75× faster |
| diag | 3 elements | 971.5 | 353.8 | 2.75× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,718.5 | 1,352.0 | 2.75× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 900.0 | 327.0 | 2.75× faster |
| reshape | 3 elements | 634.5 | 230.3 | 2.76× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 7,990.5 | 2,899.0 | 2.76× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,486.0 | 538.5 | 2.76× faster |
| fliplr | 3 elements | 346.1 | 125.4 | 2.76× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 3,764.5 | 1,361.0 | 2.77× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,404.0 | 1,589.0 | 2.77× faster |
| fliplr | 1,024 elements | 347.5 | 125.3 | 2.77× faster |
| bitwise and | 3 elements | 568.3 | 204.8 | 2.77× faster |
| integer operator.greater equal | 3 elements, int64 | 440.8 | 158.8 | 2.78× faster |
| 2D vector absolute value | pre-existing rows | 348.7 | 125.4 | 2.78× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,387.5 | 1,576.0 | 2.78× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,135.0 | 407.0 | 2.79× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 5,625.5 | 2,017.0 | 2.79× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,492.5 | 535.0 | 2.79× faster |
| sort | 3 elements, non-monotonic | 792.1 | 283.3 | 2.80× faster |
| Output reuse: arccos | 512 × 3, float64 | 9,574.7 | 3,415.6 | 2.80× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 3,894.5 | 1,388.0 | 2.81× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,366.5 | 1,196.5 | 2.81× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,579.0 | 2,333.5 | 2.82× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,517.0 | 2,304.0 | 2.83× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 4,159.0 | 1,468.5 | 2.83× faster |
| isneginf | 1,024 elements | 1,723.5 | 608.4 | 2.83× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 5,611.5 | 1,980.5 | 2.83× faster |
| distance | 1,024 elements | 2,310.5 | 815.1 | 2.83× faster |
| inner | 1,024 elements | 826.4 | 291.4 | 2.84× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,366.0 | 481.5 | 2.84× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 19,187.0 | 6,749.5 | 2.84× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 13,363.0 | 4,689.5 | 2.85× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,484.9 | 520.7 | 2.85× faster |
| vstack | 3 elements | 1,783.1 | 625.0 | 2.85× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,438.0 | 504.0 | 2.85× faster |
| sqrt | 3 elements | 337.7 | 118.3 | 2.85× faster |
| column stack | 3 elements | 1,604.3 | 561.6 | 2.86× faster |
| integer negative | 3 elements, int64 | 376.4 | 131.7 | 2.86× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,503.5 | 526.0 | 2.86× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,252.0 | 437.5 | 2.86× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,462.0 | 2,256.5 | 2.86× faster |
| variable-count repeat | 512 elements, int64, reversed | 15,714.0 | 5,485.5 | 2.86× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,506.0 | 2,270.5 | 2.87× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,439.5 | 501.5 | 2.87× faster |
| abs | 3 elements | 347.5 | 120.7 | 2.88× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,377.5 | 1,172.5 | 2.88× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,403.5 | 486.5 | 2.88× faster |
| Arguments: index range | 512 × 3, float64 | 26,901.4 | 9,323.0 | 2.89× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,471.5 | 1,200.5 | 2.89× faster |
| 3D vector unary plus | pre-existing rows | 359.0 | 123.9 | 2.90× faster |
| multiply | 1,024 elements | 1,692.1 | 583.8 | 2.90× faster |
| negative | 3 elements | 353.5 | 121.9 | 2.90× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,377.5 | 475.0 | 2.90× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 1,451.0 | 500.0 | 2.90× faster |
| broadcast arrays | 3 elements | 1,044.2 | 359.8 | 2.90× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,838.4 | 632.7 | 2.91× faster |
| integer operator.subtract | 3 elements, int64 | 428.5 | 147.3 | 2.91× faster |
| array equiv | 3 elements | 1,499.6 | 515.2 | 2.91× faster |
| 2D vector unary plus | pre-existing rows | 360.8 | 123.8 | 2.91× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 5,761.5 | 1,976.5 | 2.92× faster |
| variable-count repeat | 512 elements, int64, contiguous | 15,096.0 | 5,175.0 | 2.92× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 7,835.0 | 2,685.5 | 2.92× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 1,216.8 | 416.9 | 2.92× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,978.5 | 677.5 | 2.92× faster |
| Output reuse: isposinf | 512 × 3, float64 | 2,591.3 | 886.8 | 2.92× faster |
| absolute | 3 elements | 352.8 | 120.7 | 2.92× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 5,787.5 | 1,980.0 | 2.92× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 7,822.5 | 2,672.0 | 2.93× faster |
| diag | 32 elements | 1,309.3 | 446.7 | 2.93× faster |
| broadcast arrays | 1,024 elements | 1,053.2 | 359.2 | 2.93× faster |
| 2D vector negation | pre-existing rows | 376.7 | 128.4 | 2.93× faster |
| in-place right shift | 1,024 elements | 1,477.0 | 503.0 | 2.94× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 4,047.5 | 1,377.0 | 2.94× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 735.0 | 249.5 | 2.95× faster |
| integer operator.invert | 3 elements, int64 | 365.4 | 124.0 | 2.95× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,489.5 | 503.5 | 2.96× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,525.5 | 514.5 | 2.97× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 2,176.9 | 734.1 | 2.97× faster |
| nanmin | 1,024 elements, finite/NaN | 2,690.6 | 906.1 | 2.97× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,405.0 | 473.0 | 2.97× faster |
| integer true divide | 3 elements, int64 | 870.6 | 293.0 | 2.97× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,473.0 | 495.5 | 2.97× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,502.0 | 505.0 | 2.97× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 21,594.0 | 7,209.5 | 3.00× faster |
| operator.matmul | 1,024 elements | 887.2 | 296.1 | 3.00× faster |
| integer divide | 3 elements, int64 | 878.2 | 292.9 | 3.00× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 2,176.0 | 725.5 | 3.00× faster |
| where(condition): 2d | 512 × 2 | 5,452.0 | 1,817.3 | 3.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,445.0 | 481.5 | 3.00× faster |
| linspace: endpoint=False | 512 samples | 4,647.9 | 1,545.7 | 3.01× faster |
| eye | 2 × 2 | 990.0 | 328.6 | 3.01× faster |
| integer operator.absolute | 3 elements, int64 | 358.3 | 118.7 | 3.02× faster |
| Arguments: unique equal nan | 512 elements | 11,743.2 | 3,879.8 | 3.03× faster |
| flatnonzero | 3 elements | 912.7 | 300.6 | 3.04× faster |
| Output reuse: radians | 512 × 3, float64 | 2,408.0 | 793.0 | 3.04× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,969.7 | 648.0 | 3.04× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,412.0 | 464.5 | 3.04× faster |
| Arguments: diff order axis | 512 × 3, float64 | 9,660.1 | 3,177.0 | 3.04× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,445.0 | 475.0 | 3.04× faster |
| expm1 | 1,024 elements | 7,444.6 | 2,442.1 | 3.05× faster |
| argmin | 1,024 elements | 1,129.6 | 369.9 | 3.05× faster |
| integer operator.positive | 3 elements, int64 | 376.4 | 123.2 | 3.06× faster |
| Output reuse: maximum | 8 × 3, float64 | 660.1 | 216.0 | 3.06× faster |
| linspace: dtype=bool | 512 samples | 6,211.7 | 2,031.5 | 3.06× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 362.2 | 118.3 | 3.06× faster |
| linspace: dtype=int64 | 512 samples | 6,917.7 | 2,258.0 | 3.06× faster |
| ptp | 1,024 elements | 2,418.3 | 789.2 | 3.06× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,755.5 | 2,204.5 | 3.06× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,568.0 | 2,140.5 | 3.07× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,399.5 | 456.0 | 3.07× faster |
| in-place mod | 3 elements | 1,039.0 | 338.5 | 3.07× faster |
| bool | scalar 3 | 257.3 | 83.7 | 3.07× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 13,209.2 | 4,282.6 | 3.08× faster |
| Arguments: stack axis | 8 × 3, float64 | 2,261.0 | 732.8 | 3.09× faster |
| integer positive | 1,024 elements, int64 | 599.0 | 193.9 | 3.09× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,491.5 | 482.0 | 3.09× faster |
| Output reuse: minimum | 8 × 3, float64 | 676.8 | 218.4 | 3.10× faster |
| around | 1,024 elements | 1,375.3 | 443.6 | 3.10× faster |
| bool | scalar 1,024 | 257.6 | 83.0 | 3.10× faster |
| variable-count repeat | 512 elements, float64, reversed | 15,634.5 | 5,017.5 | 3.12× faster |
| in-place left shift | 1,024 elements | 1,267.0 | 406.0 | 3.12× faster |
| sum method: out | 8 × 4 × 3, float64 | 1,797.8 | 575.7 | 3.12× faster |
| in-place floor divide | 3 elements | 1,044.5 | 333.0 | 3.14× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,428.5 | 454.5 | 3.14× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 667.2 | 212.1 | 3.15× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,571.0 | 1,448.5 | 3.16× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 21,456.5 | 6,799.0 | 3.16× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,623.5 | 1,465.0 | 3.16× faster |
| integer operator.true divide | 3 elements, int64 | 889.7 | 281.3 | 3.16× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,815.5 | 1,521.0 | 3.17× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,665.0 | 1,472.5 | 3.17× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,461.0 | 460.5 | 3.17× faster |
| moveaxis | 1 × 3 | 2,088.8 | 657.6 | 3.18× faster |
| Output reuse: fmin | 8 × 3, float64 | 665.9 | 209.5 | 3.18× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,517.0 | 1,420.5 | 3.18× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,431.0 | 450.0 | 3.18× faster |
| diff | 3 elements | 1,657.6 | 520.4 | 3.19× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 21,654.0 | 6,786.0 | 3.19× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 22,000.0 | 6,894.0 | 3.19× faster |
| squared length | 1,024 elements | 735.9 | 230.5 | 3.19× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 638.2 | 199.6 | 3.20× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 779.0 | 243.5 | 3.20× faster |
| variable-count repeat | 512 elements, float64, contiguous | 15,052.5 | 4,704.5 | 3.20× faster |
| stack | 1,024 elements | 2,707.5 | 845.3 | 3.20× faster |
| ones like | 1,024 elements | 1,336.9 | 416.8 | 3.21× faster |
| trace | 32 × 32 | 1,002.4 | 312.3 | 3.21× faster |
| ones | 1,024 elements | 1,229.6 | 382.3 | 3.22× faster |
| Output reuse: fmax | 8 × 3, float64 | 661.2 | 205.1 | 3.22× faster |
| integer operator.negative | 3 elements, int64 | 402.2 | 124.4 | 3.23× faster |
| bitwise or | 3 elements | 854.3 | 264.1 | 3.23× faster |
| cumsum | 1,024 elements | 3,786.3 | 1,170.1 | 3.24× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,147.0 | 1,281.0 | 3.24× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,380.0 | 426.0 | 3.24× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 668.5 | 206.3 | 3.24× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,468.5 | 453.0 | 3.24× faster |
| 3D vector negation | pre-existing rows | 376.1 | 115.9 | 3.25× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,028.5 | 1,240.5 | 3.25× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,094.5 | 1,259.0 | 3.25× faster |
| Arguments: reshape copy | 8 × 3, float64 | 1,121.4 | 344.4 | 3.26× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,070.0 | 1,249.0 | 3.26× faster |
| full like | 1,024 elements | 1,120.9 | 343.9 | 3.26× faster |
| eye | 32 × 32 | 1,387.4 | 425.3 | 3.26× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,096.5 | 1,255.5 | 3.26× faster |
| Array method: sum | 1,024 elements | 775.1 | 237.5 | 3.26× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,608.1 | 492.7 | 3.26× faster |
| moveaxis | 16 × 64 | 2,051.3 | 628.2 | 3.27× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 5,779.1 | 1,768.6 | 3.27× faster |
| radians | 1,024 elements | 1,746.8 | 534.5 | 3.27× faster |
| Output reuse: stack | 8 × 3, float64 | 2,305.7 | 705.4 | 3.27× faster |
| array equal | 3 elements | 1,295.9 | 396.0 | 3.27× faster |
| Output reuse: sum | 512 × 3, float64 | 8,860.3 | 2,707.5 | 3.27× faster |
| deg2rad | 1,024 elements | 1,753.2 | 535.1 | 3.28× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,229.5 | 1,596.0 | 3.28× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,537.5 | 1,384.0 | 3.28× faster |
| integer operator.positive | 1,024 elements, int64 | 624.1 | 190.2 | 3.28× faster |
| linspace: dtype=float64 | 512 samples | 5,597.4 | 1,704.3 | 3.28× faster |
| Array method: prod | 3 elements | 675.3 | 205.5 | 3.29× faster |
| nanmax | 1,024 elements, finite/NaN | 2,673.1 | 811.9 | 3.29× faster |
| Output reuse: expm1 | 512 × 3, float64 | 11,569.7 | 3,506.9 | 3.30× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,430.0 | 433.0 | 3.30× faster |
| log10 | 1,024 elements | 9,359.6 | 2,833.8 | 3.30× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,411.0 | 426.5 | 3.31× faster |
| full | 1,024 elements | 989.4 | 299.0 | 3.31× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,588.5 | 1,386.5 | 3.31× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,622.5 | 1,395.5 | 3.31× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,602.0 | 1,388.0 | 3.32× faster |
| Output reuse: ptp | 8 × 3, float64 | 3,241.2 | 975.6 | 3.32× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 696.0 | 209.2 | 3.33× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 7,381.7 | 2,217.1 | 3.33× faster |
| Output reuse: log10 | 512 × 3, float64 | 13,687.7 | 4,106.5 | 3.33× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,581.0 | 1,371.5 | 3.34× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,146.5 | 1,236.0 | 3.35× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,687.5 | 1,695.0 | 3.36× faster |
| isposinf | 1,024 elements | 2,179.7 | 649.3 | 3.36× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 2,990.7 | 889.9 | 3.36× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,535.5 | 1,346.5 | 3.37× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,652.5 | 1,677.5 | 3.37× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,668.5 | 1,676.5 | 3.38× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,666.0 | 1,378.5 | 3.38× faster |
| Output reuse: clip | 8 × 3, float64 | 2,053.1 | 606.5 | 3.39× faster |
| trace | 1 × 3 | 994.4 | 293.7 | 3.39× faster |
| Output reuse: copysign | 512 × 3, float64 | 1,926.8 | 568.4 | 3.39× faster |
| Array method: max | 3 elements | 556.5 | 163.8 | 3.40× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,707.0 | 1,679.5 | 3.40× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,170.0 | 1,520.5 | 3.40× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,427.0 | 419.5 | 3.40× faster |
| Array protocol: contains | 1,024 int64 elements | 1,865.3 | 548.0 | 3.40× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,305.5 | 383.5 | 3.40× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 4,132.5 | 1,213.0 | 3.41× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,178.0 | 1,225.5 | 3.41× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,528.7 | 447.1 | 3.42× faster |
| Output reuse: positive | 512 × 3, float64 | 1,017.8 | 297.6 | 3.42× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 12,034.5 | 3,514.5 | 3.42× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,453.0 | 424.0 | 3.43× faster |
| rollaxis | 1 × 3 | 614.5 | 179.3 | 3.43× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,451.5 | 422.5 | 3.44× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 13,220.5 | 3,836.5 | 3.45× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 3,072.6 | 891.0 | 3.45× faster |
| Arguments: index range | 8 × 3, float64 | 2,112.7 | 611.7 | 3.45× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 11,981.5 | 3,468.5 | 3.45× faster |
| Output reuse: greater | 8 × 3, float64 | 657.1 | 190.0 | 3.46× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 2,510.1 | 722.3 | 3.48× faster |
| sin | 1,024 elements | 6,814.3 | 1,956.1 | 3.48× faster |
| rollaxis | 16 × 64 | 628.1 | 180.3 | 3.48× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,247.5 | 358.0 | 3.48× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 21,023.0 | 6,027.5 | 3.49× faster |
| Arguments: clip bounds | 512 × 3, float64 | 2,834.1 | 812.5 | 3.49× faster |
| outer | 1,024 elements | 12,081.4 | 3,461.1 | 3.49× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,541.5 | 1,587.0 | 3.49× faster |
| Output reuse: less equal | 8 × 3, float64 | 660.6 | 189.1 | 3.49× faster |
| ix  | 1,024 elements | 1,870.7 | 535.2 | 3.50× faster |
| Output reuse: greater equal | 8 × 3, float64 | 660.3 | 188.7 | 3.50× faster |
| Output reuse: less | 8 × 3, float64 | 659.4 | 188.4 | 3.50× faster |
| Array method: min | 3 elements | 566.9 | 161.9 | 3.50× faster |
| Output reuse: argmax | 8 × 3, float64 | 910.6 | 260.0 | 3.50× faster |
| round | 1,024 elements | 1,413.9 | 403.6 | 3.50× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 12,401.0 | 3,539.5 | 3.50× faster |
| take | 3 elements | 862.1 | 245.9 | 3.51× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 19,633.5 | 5,598.5 | 3.51× faster |
| Output reuse: equal | 8 × 3, float64 | 667.6 | 190.1 | 3.51× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,584.5 | 1,589.0 | 3.51× faster |
| Output reuse: copysign | 8 × 3, float64 | 658.1 | 187.2 | 3.52× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 12,029.0 | 3,421.0 | 3.52× faster |
| Output reuse: cos | 512 × 3, float64 | 10,669.8 | 3,033.2 | 3.52× faster |
| Output reuse: argmin | 8 × 3, float64 | 911.8 | 259.2 | 3.52× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 13,143.5 | 3,734.5 | 3.52× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 2,035.7 | 577.6 | 3.52× faster |
| Output reuse: not equal | 8 × 3, float64 | 674.0 | 190.7 | 3.53× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 13,220.0 | 3,735.0 | 3.54× faster |
| sin out | 512 elements | 4,006.6 | 1,131.0 | 3.54× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,613.7 | 455.1 | 3.55× faster |
| Array method: any | 3 elements | 1,151.1 | 324.4 | 3.55× faster |
| hstack | 1,024 elements | 1,957.4 | 551.1 | 3.55× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 19,957.0 | 5,618.0 | 3.55× faster |
| Output reuse: degrees | 512 × 3, float64 | 2,413.4 | 679.2 | 3.55× faster |
| Arguments: searchsorted right | 512 elements | 1,078.0 | 303.1 | 3.56× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,588.7 | 446.1 | 3.56× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 3,659.5 | 1,027.1 | 3.56× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 13,157.5 | 3,691.0 | 3.56× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 21,519.5 | 6,031.0 | 3.57× faster |
| cross | 1,024 × 3 | 22,883.7 | 6,394.7 | 3.58× faster |
| cos | 1,024 elements | 7,593.8 | 2,110.5 | 3.60× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 1,962.6 | 541.6 | 3.62× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 11,549.0 | 3,181.5 | 3.63× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 3,812.6 | 1,050.0 | 3.63× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 27,741.5 | 7,630.5 | 3.64× faster |
| linspace: retstep=True | 512 samples | 5,259.5 | 1,445.8 | 3.64× faster |
| stack | 3 elements | 1,860.8 | 510.9 | 3.64× faster |
| rad2deg | 1,024 elements | 1,756.9 | 480.5 | 3.66× faster |
| degrees | 1,024 elements | 1,739.8 | 475.8 | 3.66× faster |
| ix  | 3 elements | 1,898.5 | 519.2 | 3.66× faster |
| in-place power | 3 elements | 506.5 | 138.5 | 3.66× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 3,362.9 | 917.7 | 3.66× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 12,488.5 | 3,401.5 | 3.67× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,204.5 | 327.5 | 3.68× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 3,703.2 | 1,005.7 | 3.68× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,198.0 | 325.0 | 3.69× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 11,864.0 | 3,218.5 | 3.69× faster |
| Output reuse: sin | 512 × 3, float64 | 10,348.6 | 2,806.4 | 3.69× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 11,751.0 | 3,185.5 | 3.69× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 12,674.5 | 3,435.0 | 3.69× faster |
| ravel multi index | 3 elements | 970.1 | 262.9 | 3.69× faster |
| in-place bitwise or | 1,024 elements | 1,243.5 | 336.5 | 3.70× faster |
| Array protocol: iter | 3 int64 elements | 569.0 | 153.9 | 3.70× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 6,542.5 | 1,769.5 | 3.70× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 12,694.5 | 3,425.5 | 3.71× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 6,654.5 | 1,795.5 | 3.71× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 9,895.9 | 2,663.6 | 3.72× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,329.5 | 356.5 | 3.73× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 12,577.0 | 3,368.5 | 3.73× faster |
| vector norm: ord=0, axis=0 | 512 elements | 3,395.0 | 908.8 | 3.74× faster |
| Output reuse: tan | 512 × 3, float64 | 11,212.7 | 2,998.3 | 3.74× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,698.0 | 1,255.5 | 3.74× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 14,142.0 | 3,765.0 | 3.76× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 14,436.5 | 3,841.0 | 3.76× faster |
| Arguments: clip aliases | 512 × 3, float64 | 3,488.3 | 927.7 | 3.76× faster |
| argwhere | 1,024 elements | 5,184.1 | 1,371.9 | 3.78× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 14,399.0 | 3,798.0 | 3.79× faster |
| expand dims | 3 elements | 1,240.3 | 326.8 | 3.80× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 6,539.7 | 1,722.4 | 3.80× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,830.5 | 1,271.0 | 3.80× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,843.5 | 1,272.0 | 3.81× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,650.5 | 1,220.5 | 3.81× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 11,772.0 | 3,088.5 | 3.81× faster |
| int64 | scalar 3 | 310.8 | 81.5 | 3.81× faster |
| fabs | 1,024 elements | 1,762.2 | 461.8 | 3.82× faster |
| int64 | scalar 1,024 | 311.5 | 81.2 | 3.84× faster |
| expand dims | 1,024 elements | 1,252.7 | 326.5 | 3.84× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 14,158.5 | 3,684.5 | 3.84× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,329.0 | 345.5 | 3.85× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,552.5 | 403.5 | 3.85× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,546.5 | 401.5 | 3.85× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 11,706.5 | 3,030.5 | 3.86× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 12,044.0 | 3,113.5 | 3.87× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,180.5 | 1,079.0 | 3.87× faster |
| intp | scalar 3 | 311.4 | 80.1 | 3.89× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 13,598.0 | 3,484.5 | 3.90× faster |
| Arguments: index tuple | 512 × 3, float64 | 1,654.3 | 423.4 | 3.91× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 4,088.5 | 1,044.0 | 3.92× faster |
| intp | scalar 1,024 | 322.2 | 82.0 | 3.93× faster |
| in-place bitwise xor | 1,024 elements | 1,313.0 | 332.5 | 3.95× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 6,762.5 | 1,710.0 | 3.95× faster |
| in-place bitwise and | 1,024 elements | 1,305.0 | 329.0 | 3.97× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 3,887.0 | 978.8 | 3.97× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 867.0 | 217.9 | 3.98× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 1,524.5 | 383.0 | 3.98× faster |
| tan | 1,024 elements | 8,123.3 | 2,040.6 | 3.98× faster |
| Arguments: index tuple | 8 × 3, float64 | 1,681.1 | 421.8 | 3.99× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,207.5 | 1,054.5 | 3.99× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 5,177.0 | 1,294.5 | 4.00× faster |
| identity | 2 × 2 | 1,411.0 | 352.8 | 4.00× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,106.5 | 1,024.0 | 4.01× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 11,644.0 | 2,902.5 | 4.01× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,903.5 | 1,470.0 | 4.02× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 13,518.0 | 3,363.0 | 4.02× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 13,791.0 | 3,416.0 | 4.04× faster |
| full like | 3 elements | 860.2 | 213.0 | 4.04× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 893.2 | 220.5 | 4.05× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 899.7 | 222.1 | 4.05× faster |
| meshgrid | two 32-element vectors | 11,298.0 | 2,788.9 | 4.05× faster |
| broadcast to | 1,024 elements | 2,031.6 | 500.5 | 4.06× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,441.0 | 601.0 | 4.06× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,785.0 | 1,424.0 | 4.06× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,255.0 | 308.5 | 4.07× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 13,691.5 | 3,362.0 | 4.07× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,475.0 | 606.5 | 4.08× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,428.5 | 595.0 | 4.08× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,803.5 | 1,421.0 | 4.08× faster |
| identity | 32 × 32 | 1,839.7 | 450.4 | 4.08× faster |
| 2D vector addition | indexed row, tuple as left operand | 906.4 | 221.3 | 4.10× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,320.5 | 566.5 | 4.10× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 2,323.0 | 566.5 | 4.10× faster |
| positive | 1,024 elements | 819.6 | 199.7 | 4.10× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,610.0 | 635.5 | 4.11× faster |
| 3D vector addition | indexed row, tuple as left operand | 926.3 | 224.8 | 4.12× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,198.0 | 531.5 | 4.14× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 11,565.5 | 2,794.5 | 4.14× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,486.0 | 600.0 | 4.14× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 926.5 | 223.6 | 4.14× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,405.5 | 579.5 | 4.15× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 895.7 | 215.7 | 4.15× faster |
| full | 3 elements | 692.8 | 166.6 | 4.16× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 5,162.0 | 1,239.0 | 4.17× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 1,160.9 | 278.5 | 4.17× faster |
| broadcast shapes | 3 elements | 1,133.9 | 271.9 | 4.17× faster |
| broadcast to | 3 elements | 2,046.7 | 490.6 | 4.17× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,472.5 | 592.5 | 4.17× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,818.5 | 1,392.0 | 4.18× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 2,655.5 | 634.5 | 4.19× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 914.2 | 218.2 | 4.19× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,295.5 | 1,263.5 | 4.19× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,579.5 | 614.5 | 4.20× faster |
| Array method: any | 1,024 elements | 1,399.7 | 333.4 | 4.20× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 924.8 | 220.0 | 4.20× faster |
| broadcast shapes | 1,024 elements | 1,146.4 | 272.3 | 4.21× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 13,468.6 | 3,197.7 | 4.21× faster |
| unique: return index | 512 elements | 14,703.4 | 3,490.7 | 4.21× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 2,256.0 | 535.5 | 4.21× faster |
| 2D vector addition | indexed row, tuple as right operand | 923.8 | 219.0 | 4.22× faster |
| 3D vector addition | indexed row, tuple as right operand | 931.2 | 220.2 | 4.23× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,467.0 | 582.5 | 4.24× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,518.0 | 594.0 | 4.24× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 926.6 | 218.3 | 4.24× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,372.0 | 558.0 | 4.25× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 953.6 | 223.5 | 4.27× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,193.5 | 1,217.0 | 4.27× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 910.9 | 213.4 | 4.27× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 959.9 | 224.8 | 4.27× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,373.0 | 554.5 | 4.28× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,533.0 | 589.5 | 4.30× faster |
| clip | 1,024 elements | 2,489.8 | 579.0 | 4.30× faster |
| repeat | 3 elements | 853.5 | 198.3 | 4.30× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,515.5 | 583.5 | 4.31× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,486.0 | 576.0 | 4.32× faster |
| amin | 1,024 elements | 1,516.9 | 351.2 | 4.32× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,377.5 | 550.0 | 4.32× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,393.5 | 553.5 | 4.32× faster |
| Arguments: full like shape | 8 × 3, float64 | 1,251.0 | 287.7 | 4.35× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 5,992.0 | 1,377.5 | 4.35× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,311.0 | 531.0 | 4.35× faster |
| Arguments: index memoryview | 512 × 3, float64 | 7,443.8 | 1,709.4 | 4.35× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,643.0 | 606.5 | 4.36× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 959.7 | 219.9 | 4.36× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,621.0 | 599.5 | 4.37× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,436.0 | 557.0 | 4.37× faster |
| Arguments: prod dtype | 8 × 3, float64 | 2,334.5 | 533.0 | 4.38× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,556.0 | 583.5 | 4.38× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,321.5 | 529.5 | 4.38× faster |
| Arguments: array split axis | 8 × 3, float64 | 5,250.2 | 1,197.0 | 4.39× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,502.5 | 570.0 | 4.39× faster |
| Output reuse: std | 512 × 3, float64 | 29,822.5 | 6,788.3 | 4.39× faster |
| Arguments: array split axis | 512 × 3, float64 | 5,284.4 | 1,200.5 | 4.40× faster |
| Arguments: searchsorted right | 8 elements | 1,056.7 | 239.8 | 4.41× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 2,378.0 | 537.0 | 4.43× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,492.0 | 561.5 | 4.44× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,521.0 | 568.0 | 4.44× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,416.0 | 543.5 | 4.45× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,374.0 | 533.5 | 4.45× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,345.5 | 527.0 | 4.45× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,354.5 | 528.0 | 4.46× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,820.5 | 408.2 | 4.46× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,344.0 | 525.5 | 4.46× faster |
| Output reuse: mean | 512 × 3, float64 | 11,515.4 | 2,579.6 | 4.46× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,335.0 | 522.0 | 4.47× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,370.0 | 529.5 | 4.48× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,403.5 | 536.5 | 4.48× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,693.5 | 601.0 | 4.48× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,514.0 | 560.5 | 4.49× faster |
| Arguments: ones like shape | 8 × 3, float64 | 1,243.5 | 277.2 | 4.49× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 2,368.0 | 526.0 | 4.50× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,593.0 | 575.5 | 4.51× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 9,679.9 | 2,147.7 | 4.51× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 3,114.3 | 690.2 | 4.51× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,616.5 | 579.5 | 4.52× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,303.5 | 510.0 | 4.52× faster |
| linalg.det | 32 × 32 | 9,601.2 | 2,122.9 | 4.52× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,298.0 | 507.5 | 4.53× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,419.0 | 534.0 | 4.53× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,438.0 | 537.5 | 4.54× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 2,715.5 | 597.0 | 4.55× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,379.5 | 523.0 | 4.55× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,390.0 | 305.5 | 4.55× faster |
| Output reuse: var | 512 × 3, float64 | 28,548.3 | 6,272.2 | 4.55× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 3,425.9 | 752.4 | 4.55× faster |
| determinant | 32 × 32 | 9,646.0 | 2,118.1 | 4.55× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,292.0 | 503.0 | 4.56× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,482.0 | 544.5 | 4.56× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 6,409.5 | 1,405.5 | 4.56× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,858.7 | 407.4 | 4.56× faster |
| where | 3 elements | 795.9 | 174.3 | 4.57× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,645.5 | 578.0 | 4.58× faster |
| Arguments: std dtype | 512 × 3, float64 | 29,992.6 | 6,552.6 | 4.58× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 3,549.0 | 774.5 | 4.58× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,393.0 | 522.0 | 4.58× faster |
| Arguments: std correction | 512 × 3, float64 | 29,849.8 | 6,507.2 | 4.59× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,485.0 | 541.5 | 4.59× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,708.0 | 1,025.0 | 4.59× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,641.0 | 574.0 | 4.60× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,464.5 | 535.5 | 4.60× faster |
| vecdot | 3 elements | 711.2 | 154.3 | 4.61× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,840.0 | 1,050.0 | 4.61× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,667.5 | 578.5 | 4.61× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,360.5 | 295.0 | 4.61× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,565.5 | 556.0 | 4.61× faster |
| Arguments: std ddof | 512 × 3, float64 | 30,772.2 | 6,668.0 | 4.61× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,427.5 | 524.5 | 4.63× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,559.5 | 553.0 | 4.63× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,258.0 | 486.0 | 4.65× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 6,496.5 | 1,392.0 | 4.67× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,748.0 | 588.5 | 4.67× faster |
| Array protocol: repr | 1,024 int64 elements | 29,806.9 | 6,367.9 | 4.68× faster |
| matmul | 3 elements | 784.1 | 167.4 | 4.68× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,646.5 | 565.0 | 4.68× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,872.5 | 612.5 | 4.69× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,738.0 | 583.0 | 4.70× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 5,879.0 | 1,251.5 | 4.70× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 2,988.5 | 635.9 | 4.70× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 28,703.5 | 6,105.5 | 4.70× faster |
| 2D vector addition | existing row, tuple as left operand | 705.6 | 149.7 | 4.71× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,599.5 | 551.5 | 4.71× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 2,691.0 | 570.5 | 4.72× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 2,988.4 | 633.5 | 4.72× faster |
| Arguments: prod dtype | 512 × 3, float64 | 9,522.8 | 2,016.4 | 4.72× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 685.3 | 145.1 | 4.72× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,461.0 | 521.0 | 4.72× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,621.5 | 554.5 | 4.73× faster |
| 2D vector subtraction | existing row, tuple as left operand | 705.8 | 149.1 | 4.73× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 28,725.5 | 6,067.5 | 4.73× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,408.5 | 508.0 | 4.74× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,515.5 | 530.5 | 4.74× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,568.0 | 541.0 | 4.75× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,433.5 | 512.5 | 4.75× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 10,232.9 | 2,154.4 | 4.75× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 5,981.5 | 1,258.5 | 4.75× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,660.0 | 559.5 | 4.75× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,721.0 | 571.5 | 4.76× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,407.5 | 505.5 | 4.76× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 5,907.5 | 1,238.0 | 4.77× faster |
| 2D vector addition | existing row, tuple as right operand | 696.7 | 146.0 | 4.77× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 3,065.5 | 642.0 | 4.77× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 957.1 | 200.4 | 4.78× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 695.6 | 145.6 | 4.78× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 5,572.0 | 1,166.0 | 4.78× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 3,458.3 | 722.5 | 4.79× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,506.5 | 523.5 | 4.79× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,316.0 | 483.5 | 4.79× faster |
| Arguments: var correction | 512 × 3, float64 | 28,780.1 | 5,999.5 | 4.80× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,591.0 | 540.0 | 4.80× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,335.0 | 486.0 | 4.80× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 714.1 | 148.6 | 4.81× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,473.0 | 514.5 | 4.81× faster |
| 2D vector subtraction | existing row, tuple as right operand | 696.7 | 144.9 | 4.81× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 960.5 | 199.5 | 4.81× faster |
| Arguments: var ddof | 512 × 3, float64 | 29,210.5 | 6,066.8 | 4.81× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,664.0 | 552.5 | 4.82× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 926.0 | 192.0 | 4.82× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 2,629.0 | 545.0 | 4.82× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 5,644.0 | 1,166.5 | 4.84× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,624.0 | 541.5 | 4.85× faster |
| 3D vector addition | existing row, tuple as left operand | 738.7 | 152.3 | 4.85× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 682.2 | 140.6 | 4.85× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,045.0 | 1,245.5 | 4.85× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,916.3 | 394.6 | 4.86× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,637.5 | 543.0 | 4.86× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 2,374.5 | 488.5 | 4.86× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 5,771.5 | 1,187.0 | 4.86× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,638.5 | 542.5 | 4.86× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,640.0 | 542.5 | 4.87× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,692.0 | 553.0 | 4.87× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,382.5 | 489.0 | 4.87× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 3,095.5 | 635.0 | 4.87× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 5,764.0 | 1,179.5 | 4.89× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 5,324.0 | 1,089.0 | 4.89× faster |
| Arguments: var dtype | 512 × 3, float64 | 29,069.0 | 5,942.8 | 4.89× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 2,318.0 | 472.5 | 4.91× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 5,165.5 | 1,052.5 | 4.91× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,744.5 | 558.0 | 4.92× faster |
| 3D vector subtraction | existing row, tuple as left operand | 739.7 | 150.2 | 4.92× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,542.0 | 516.0 | 4.93× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,480.5 | 503.0 | 4.93× faster |
| 3D vector addition | existing row, tuple as right operand | 731.6 | 148.1 | 4.94× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 5,772.5 | 1,168.0 | 4.94× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,409.5 | 487.0 | 4.95× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,557.5 | 516.5 | 4.95× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 750.5 | 151.5 | 4.95× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,226.5 | 247.0 | 4.97× faster |
| 3D vector subtraction | existing row, tuple as right operand | 730.0 | 147.0 | 4.97× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 1,321.5 | 265.8 | 4.97× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,398.5 | 482.0 | 4.98× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,556.0 | 513.5 | 4.98× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 733.3 | 147.3 | 4.98× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,551.5 | 512.5 | 4.98× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 715.8 | 143.7 | 4.98× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,659.0 | 533.5 | 4.98× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,557.0 | 513.0 | 4.98× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,731.5 | 548.0 | 4.98× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,633.5 | 528.0 | 4.99× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,433.0 | 487.5 | 4.99× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,440.5 | 489.0 | 4.99× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,367.5 | 474.0 | 4.99× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 18,337.0 | 3,669.9 | 5.00× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,352.5 | 270.5 | 5.00× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 2,632.5 | 526.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,688.0 | 537.0 | 5.01× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,763.5 | 551.5 | 5.01× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,338.0 | 267.0 | 5.01× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 5,623.0 | 1,119.5 | 5.02× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,733.5 | 544.0 | 5.02× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,648.5 | 527.0 | 5.03× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,443.0 | 485.5 | 5.03× faster |
| std | 1,024 elements | 10,585.0 | 2,101.1 | 5.04× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 1,021.0 | 202.5 | 5.04× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,738.0 | 542.5 | 5.05× faster |
| outer | 3 elements | 1,765.8 | 349.7 | 5.05× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 1,196.0 | 236.5 | 5.06× faster |
| amax | 1,024 elements | 1,799.0 | 355.5 | 5.06× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 26,505.9 | 5,237.8 | 5.06× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 748.8 | 147.9 | 5.06× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 5,864.0 | 1,157.5 | 5.07× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 3,593.0 | 708.5 | 5.07× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,538.0 | 498.0 | 5.10× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 2,732.6 | 534.7 | 5.11× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 2,738.0 | 535.0 | 5.12× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,564.0 | 500.5 | 5.12× faster |
| Arguments: diff order axis | 8 × 3, float64 | 4,036.8 | 787.9 | 5.12× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,567.0 | 501.0 | 5.12× faster |
| interp.unordered | 1,024 elements | 61,667.7 | 12,031.0 | 5.13× faster |
| meshgrid | two 3-element vectors | 10,263.2 | 1,999.9 | 5.13× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,644.5 | 514.5 | 5.14× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 2,496.5 | 485.0 | 5.15× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 5,485.0 | 1,065.5 | 5.15× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,582.0 | 501.5 | 5.15× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,192.0 | 231.5 | 5.15× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,605.5 | 506.0 | 5.15× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,157.5 | 1,001.0 | 5.15× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,544.0 | 493.0 | 5.16× faster |
| searchsorted | 3 elements | 874.0 | 169.3 | 5.16× faster |
| Array method: mean | 1,024 elements | 2,257.1 | 437.1 | 5.16× faster |
| arctan2 | 1,024 elements | 16,694.7 | 3,230.4 | 5.17× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,622.0 | 507.0 | 5.17× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 5,802.5 | 1,119.5 | 5.18× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 24,865.5 | 4,794.5 | 5.19× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 5,618.0 | 1,082.5 | 5.19× faster |
| Output reuse: cumprod | 512 × 3, float64 | 8,776.0 | 1,689.4 | 5.19× faster |
| integer operator.matmul | 3 elements, int64 | 748.8 | 144.0 | 5.20× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,210.0 | 232.5 | 5.20× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 5,746.0 | 1,104.0 | 5.20× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 937.0 | 180.0 | 5.21× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 930.5 | 178.5 | 5.21× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 24,294.0 | 4,649.0 | 5.23× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,629.0 | 503.0 | 5.23× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,192.0 | 228.0 | 5.23× faster |
| Array method: sum | 3 elements | 547.6 | 104.4 | 5.25× faster |
| linspace | 1,024 elements | 5,241.3 | 998.1 | 5.25× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,736.5 | 521.0 | 5.25× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,693.5 | 510.5 | 5.28× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,585.5 | 490.0 | 5.28× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,583.5 | 489.5 | 5.28× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,687.0 | 508.0 | 5.29× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 5,929.5 | 1,117.5 | 5.31× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,352.0 | 1,008.5 | 5.31× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,217.5 | 228.5 | 5.33× faster |
| sinh | 1,024 elements | 13,880.4 | 2,603.2 | 5.33× faster |
| sum function: out | 8 × 4 × 3, float64 | 2,694.0 | 504.7 | 5.34× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,755.5 | 515.0 | 5.35× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,668.5 | 498.5 | 5.35× faster |
| Output reuse: fabs | 512 × 3, float64 | 2,402.9 | 448.7 | 5.36× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,646.5 | 494.0 | 5.36× faster |
| array | 1,024 elements | 29,536.3 | 5,512.8 | 5.36× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,008.5 | 934.5 | 5.36× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 41,272.5 | 7,668.0 | 5.38× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,609.5 | 484.5 | 5.39× faster |
| zeros like: dtype=bool | 8 elements | 1,107.9 | 205.3 | 5.40× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,259.0 | 233.0 | 5.40× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,251.5 | 231.5 | 5.41× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 1,017.5 | 188.0 | 5.41× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,796.0 | 516.5 | 5.41× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,617.5 | 482.0 | 5.43× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,114.5 | 941.0 | 5.44× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,096.5 | 935.0 | 5.45× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,308.5 | 240.0 | 5.45× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,578.0 | 471.5 | 5.47× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 1,240.5 | 224.0 | 5.54× faster |
| argsort | 3 elements, non-monotonic | 1,141.4 | 206.0 | 5.54× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,598.0 | 468.0 | 5.55× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 40,842.0 | 7,277.0 | 5.61× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 4,125.1 | 734.9 | 5.61× faster |
| Array method: all | 3 elements | 995.5 | 177.0 | 5.62× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 5,661.2 | 1,004.4 | 5.64× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,633.0 | 467.0 | 5.64× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,803.0 | 497.0 | 5.64× faster |
| around | 3 elements | 981.8 | 173.9 | 5.65× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 68,805.9 | 12,141.8 | 5.67× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,426.0 | 425.5 | 5.70× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,360.0 | 237.5 | 5.73× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 68,596.0 | 11,942.6 | 5.74× faster |
| Output reuse: sinh | 512 × 3, float64 | 21,109.9 | 3,665.4 | 5.76× faster |
| zeros like: dtype=bool | 512 elements | 1,148.4 | 199.3 | 5.76× faster |
| zeros like: dtype=float | 8 elements | 1,104.8 | 189.4 | 5.83× faster |
| interp.periodic | 3 elements | 8,750.7 | 1,499.4 | 5.84× faster |
| inner | 3 elements | 729.4 | 124.3 | 5.87× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,442.0 | 413.5 | 5.91× faster |
| argmin | 3 elements | 922.5 | 155.1 | 5.95× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,221.5 | 876.5 | 5.96× faster |
| isclose | 1,024 elements | 16,950.3 | 2,823.9 | 6.00× faster |
| zeros like: dtype=int | 512 elements | 1,318.0 | 219.2 | 6.01× faster |
| zeros like: dtype=int | 8 elements | 1,120.5 | 186.1 | 6.02× faster |
| zeros like: dtype=float | 512 elements | 1,307.6 | 217.0 | 6.03× faster |
| operator.matmul | 3 elements | 800.0 | 132.7 | 6.03× faster |
| 2D vector cross product | pre-existing rows | 444.9 | 73.4 | 6.06× faster |
| Arguments: interp period | 8 elements | 9,775.4 | 1,609.4 | 6.07× faster |
| Output reuse: cumsum | 512 × 3, float64 | 8,564.1 | 1,397.5 | 6.13× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 5,412.9 | 882.6 | 6.13× faster |
| argmax | 3 elements | 942.0 | 153.4 | 6.14× faster |
| sort | 1,024 elements, non-monotonic, repeated | 20,127.4 | 3,259.4 | 6.18× faster |
| tile | 1,024 elements | 2,752.0 | 442.1 | 6.22× faster |
| hstack | 3 elements | 1,272.8 | 203.0 | 6.27× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 3,017.8 | 481.2 | 6.27× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 64,560.9 | 10,285.8 | 6.28× faster |
| sum | 1,024 elements | 1,561.6 | 245.0 | 6.37× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 4,207.6 | 659.5 | 6.38× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 3,883.0 | 608.0 | 6.39× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 3,872.0 | 604.0 | 6.41× faster |
| Array method: mean | 3 elements | 1,943.9 | 302.5 | 6.43× faster |
| ptp | 3 elements | 2,005.0 | 310.5 | 6.46× faster |
| ones like | 3 elements | 1,059.1 | 162.5 | 6.52× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 3,835.0 | 583.0 | 6.58× faster |
| Output reuse: nansum | 512 × 3, float64 | 13,189.2 | 1,996.4 | 6.61× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 9,118.5 | 1,369.9 | 6.66× faster |
| linspace: array endpoints, axis=1 | 512 samples | 23,522.0 | 3,511.7 | 6.70× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 11,369.5 | 1,692.0 | 6.72× faster |
| random.uniform | 3 elements | 1,650.8 | 244.5 | 6.75× faster |
| Output reuse: logical xor | 8 × 3, float64 | 1,650.7 | 243.1 | 6.79× faster |
| Output reuse: ptp | 512 × 3, float64 | 36,881.8 | 5,415.9 | 6.81× faster |
| Output reuse: all | 512 × 3, float64 | 8,397.7 | 1,232.6 | 6.81× faster |
| ravel multi index | 1,024 elements | 5,771.8 | 846.7 | 6.82× faster |
| in-place left shift | 3 elements | 976.0 | 142.0 | 6.87× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,837.1 | 267.1 | 6.88× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 6,531.1 | 946.5 | 6.90× faster |
| Output reuse: logical and | 8 × 3, float64 | 1,685.9 | 244.0 | 6.91× faster |
| Arguments: sort descending | 8 × 3, float64 | 2,814.2 | 402.6 | 6.99× faster |
| in-place bitwise or | 3 elements | 976.0 | 139.0 | 7.02× faster |
| Output reuse: sum | 8 × 3, float64 | 1,897.8 | 269.2 | 7.05× faster |
| in-place bitwise xor | 3 elements | 991.0 | 140.5 | 7.05× faster |
| 2D vector dot product | pre-existing rows | 526.1 | 74.0 | 7.11× faster |
| indices | 2 × 2 | 2,218.6 | 310.1 | 7.15× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 73,838.9 | 10,287.5 | 7.18× faster |
| zeros like | 1,024 elements | 1,297.5 | 179.4 | 7.23× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 2,377.0 | 327.5 | 7.26× faster |
| Output reuse: nanmax | 512 × 3, float64 | 19,887.9 | 2,710.7 | 7.34× faster |
| Output reuse: isneginf | 8 × 3, float64 | 1,307.6 | 178.0 | 7.35× faster |
| mean method: out | 8 × 4 × 3, float64 | 4,495.7 | 611.0 | 7.36× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 4,379.8 | 591.4 | 7.41× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 4,481.6 | 603.8 | 7.42× faster |
| Arguments: clip aliases | 8 × 3, float64 | 2,578.2 | 346.8 | 7.43× faster |
| round | 3 elements | 977.9 | 131.1 | 7.46× faster |
| 3D vector dot product | pre-existing rows | 522.4 | 70.0 | 7.46× faster |
| unique: return index, return counts, return inverse | 512 elements | 32,681.7 | 4,362.5 | 7.49× faster |
| cumsum | 3 elements | 1,365.0 | 181.9 | 7.50× faster |
| linspace: dtype=int64 | 8 samples | 5,737.1 | 762.9 | 7.52× faster |
| in-place bitwise and | 3 elements | 1,041.0 | 138.0 | 7.54× faster |
| isneginf | 3 elements | 1,273.8 | 167.8 | 7.59× faster |
| Output reuse: logical or | 8 × 3, float64 | 1,629.5 | 214.0 | 7.61× faster |
| in-place right shift | 3 elements | 1,074.0 | 141.0 | 7.62× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,634.5 | 345.5 | 7.63× faster |
| Output reuse: prod | 8 × 3, float64 | 1,826.3 | 239.1 | 7.64× faster |
| mean | 1,024 elements | 2,433.9 | 318.0 | 7.65× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,500.5 | 326.5 | 7.66× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,407.5 | 314.0 | 7.67× faster |
| Arguments: unique options | 512 elements | 32,354.4 | 4,217.8 | 7.67× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 3,143.5 | 408.5 | 7.70× faster |
| dot | 3 elements | 540.9 | 70.2 | 7.71× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,610.5 | 338.5 | 7.71× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,565.6 | 201.8 | 7.76× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,389.0 | 307.0 | 7.78× faster |
| diagflat | 32 elements | 4,157.5 | 527.0 | 7.89× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,459.5 | 311.5 | 7.90× faster |
| Output reuse: all | 8 × 3, float64 | 1,896.9 | 239.7 | 7.91× faster |
| any | 3 elements | 1,741.2 | 219.8 | 7.92× faster |
| nansum | 1,024 elements, finite/NaN | 6,997.0 | 883.1 | 7.92× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,637.0 | 331.0 | 7.97× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,557.0 | 319.0 | 8.02× faster |
| Output reuse: amin | 512 × 3, float64 | 18,882.7 | 2,344.6 | 8.05× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 72,958.2 | 9,054.6 | 8.06× faster |
| Output reuse: amax | 8 × 3, float64 | 2,104.4 | 260.9 | 8.07× faster |
| prod | 3 elements | 1,276.1 | 157.7 | 8.09× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,515.0 | 309.5 | 8.13× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 4,835.7 | 591.2 | 8.18× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 15,654.0 | 1,913.5 | 8.18× faster |
| unique: return index | 8 elements | 4,615.6 | 558.2 | 8.27× faster |
| Arguments: clip bounds | 8 × 3, float64 | 2,017.2 | 243.1 | 8.30× faster |
| diagflat | 3 elements | 3,571.0 | 427.7 | 8.35× faster |
| zeros like | 3 elements | 981.5 | 117.3 | 8.37× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 8,617.7 | 1,029.8 | 8.37× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,402.5 | 285.5 | 8.42× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,393.5 | 283.5 | 8.44× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,534.0 | 300.0 | 8.45× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 14,993.0 | 1,767.5 | 8.48× faster |
| Output reuse: nanmin | 512 × 3, float64 | 19,891.3 | 2,344.5 | 8.48× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,694.5 | 317.5 | 8.49× faster |
| Output reuse: any | 8 × 3, float64 | 1,974.9 | 232.7 | 8.49× faster |
| Output reuse: amin | 8 × 3, float64 | 2,278.9 | 264.2 | 8.63× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,492.5 | 172.5 | 8.65× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 15,335.0 | 1,761.5 | 8.71× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 15,312.0 | 1,756.5 | 8.72× faster |
| Output reuse: amax | 512 × 3, float64 | 18,841.3 | 2,151.2 | 8.76× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 15,200.5 | 1,735.0 | 8.76× faster |
| clip | 3 elements | 1,955.9 | 222.7 | 8.78× faster |
| mean function: out | 8 × 4 × 3, float64 | 5,118.8 | 579.7 | 8.83× faster |
| unique with inverse indices | 512 elements, int64, reversed | 30,326.0 | 3,422.0 | 8.86× faster |
| determinant | 3 × 3 | 2,411.5 | 270.5 | 8.91× faster |
| linalg.det | 3 × 3 | 2,420.1 | 270.5 | 8.95× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,590.5 | 286.5 | 9.04× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 5,145.1 | 561.0 | 9.17× faster |
| squared length | 3 elements | 600.5 | 65.4 | 9.18× faster |
| amax | 3 elements | 1,364.5 | 148.4 | 9.19× faster |
| linspace: dtype=float64 | 8 samples | 4,752.4 | 516.8 | 9.20× faster |
| 3D vector squared length | pre-existing rows | 599.7 | 65.1 | 9.21× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,637.9 | 177.6 | 9.22× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 15,276.0 | 1,656.0 | 9.22× faster |
| 2D vector squared length | pre-existing rows | 606.3 | 65.7 | 9.23× faster |
| any | 1,024 elements | 2,042.7 | 220.0 | 9.29× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 20,586.7 | 2,216.5 | 9.29× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 21,293.0 | 2,287.2 | 9.31× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 20,595.7 | 2,206.7 | 9.33× faster |
| linspace: dtype=bool | 8 samples | 5,253.6 | 556.9 | 9.43× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 5,036.4 | 533.6 | 9.44× faster |
| isposinf | 3 elements | 1,596.4 | 168.4 | 9.48× faster |
| Arguments: index memoryview | 8 × 3, float64 | 1,658.6 | 170.3 | 9.74× faster |
| Output reuse: prod | 512 × 3, float64 | 8,597.3 | 874.8 | 9.83× faster |
| cumprod | 3 elements | 1,346.6 | 135.8 | 9.92× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 27,526.5 | 2,762.0 | 9.97× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,965.6 | 196.0 | 10.03× faster |
| ones | 3 elements | 1,084.7 | 107.4 | 10.10× faster |
| linspace: endpoint=False | 8 samples | 4,004.4 | 393.8 | 10.17× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,861.1 | 180.5 | 10.31× faster |
| Output reuse: any | 512 × 3, float64 | 7,599.5 | 731.3 | 10.39× faster |
| allclose | 1,024 elements | 19,023.3 | 1,808.0 | 10.52× faster |
| linspace: retstep=True | 8 samples | 4,449.2 | 420.5 | 10.58× faster |
| Output reuse: nanmin | 8 × 3, float64 | 2,908.6 | 269.2 | 10.80× faster |
| Output reuse: nanmax | 8 × 3, float64 | 2,950.0 | 268.1 | 11.00× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 2,142.2 | 194.6 | 11.01× faster |
| sum | 3 elements | 1,289.8 | 114.7 | 11.24× faster |
| vector norm: ord=3, axis=0 | 8 elements | 3,890.5 | 345.1 | 11.27× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 60,457.4 | 5,290.7 | 11.43× faster |
| mean | 3 elements | 2,136.8 | 185.5 | 11.52× faster |
| nansum | 3 elements, finite/NaN | 3,418.4 | 296.2 | 11.54× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 60,505.2 | 5,235.4 | 11.56× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 3,955.3 | 342.1 | 11.56× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 2,983.1 | 252.5 | 11.81× faster |
| amin | 3 elements | 1,331.2 | 112.0 | 11.89× faster |
| tile | 3 elements | 2,261.0 | 189.8 | 11.91× faster |
| roll | 1,024 elements | 6,049.2 | 507.4 | 11.92× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 64,100.5 | 5,326.0 | 12.04× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 63,632.1 | 5,280.7 | 12.05× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 63,778.3 | 5,273.4 | 12.09× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 64,166.6 | 5,211.4 | 12.31× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 277,771.0 | 21,863.9 | 12.70× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 16,481.5 | 1,272.8 | 12.95× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 13,132.0 | 1,003.5 | 13.09× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 13,115.0 | 998.0 | 13.14× faster |
| 3D vector distance | pre-existing rows | 1,649.2 | 124.4 | 13.26× faster |
| mean method: out | 512 × 4 × 3, float64 | 61,936.3 | 4,660.7 | 13.29× faster |
| argwhere | 3 elements | 1,959.8 | 146.8 | 13.35× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 62,063.0 | 4,625.4 | 13.42× faster |
| Output reuse: logical or | 512 × 3, float64 | 2,938.3 | 217.7 | 13.50× faster |
| distance | 3 elements | 1,673.1 | 123.9 | 13.50× faster |
| 2D vector distance | pre-existing rows | 1,656.3 | 122.5 | 13.52× faster |
| mean function: out | 512 × 4 × 3, float64 | 62,269.4 | 4,602.5 | 13.53× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 13,068.5 | 959.0 | 13.63× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 12,916.5 | 944.5 | 13.68× faster |
| 3D vector length (norm) | pre-existing rows | 1,098.6 | 80.3 | 13.68× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 62,582.8 | 4,571.7 | 13.69× faster |
| linalg.norm | 3 elements | 1,099.7 | 80.1 | 13.73× faster |
| unique: axis=0, return counts | 512 × 2 | 200,684.2 | 14,553.0 | 13.79× faster |
| 2D vector length (norm) | pre-existing rows | 1,098.8 | 78.6 | 13.98× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 14,068.5 | 1,005.5 | 13.99× faster |
| all | 3 elements | 1,834.3 | 130.4 | 14.07× faster |
| squared distance | 3 elements | 1,046.7 | 74.1 | 14.13× faster |
| 3D vector squared distance | pre-existing rows | 1,060.7 | 75.0 | 14.14× faster |
| unique with inverse indices | 512 elements, float64, reversed | 29,529.5 | 2,084.5 | 14.17× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 13,900.0 | 974.0 | 14.27× faster |
| unique: axis=0, return index | 512 × 2 | 206,230.2 | 14,441.6 | 14.28× faster |
| unravel index | 1,024 elements | 15,456.7 | 1,071.6 | 14.42× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 27,499.5 | 1,903.5 | 14.45× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 4,966.0 | 338.0 | 14.69× faster |
| 2D vector squared distance | pre-existing rows | 1,077.8 | 72.7 | 14.83× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 14,007.0 | 940.0 | 14.90× faster |
| roll | 3 elements | 5,447.4 | 364.8 | 14.93× faster |
| sum function: out | 512 × 4 × 3, float64 | 58,497.7 | 3,910.7 | 14.96× faster |
| Output reuse: mean | 8 × 3, float64 | 4,134.9 | 270.1 | 15.31× faster |
| nanmin | 3 elements, finite/NaN | 2,291.1 | 148.0 | 15.48× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 233,917.5 | 15,110.0 | 15.48× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 4,854.0 | 310.0 | 15.66× faster |
| random.randint | 3 elements | 4,506.8 | 287.0 | 15.70× faster |
| vector norm: ord=0, axis=0 | 8 elements | 2,710.9 | 167.8 | 16.16× faster |
| linspace | 3 elements | 4,094.0 | 252.5 | 16.21× faster |
| 3D vector normalization | pre-existing rows | 1,949.7 | 118.3 | 16.48× faster |
| nanmax | 3 elements, finite/NaN | 2,322.0 | 138.3 | 16.79× faster |
| 2D vector normalization | pre-existing rows | 1,985.3 | 118.0 | 16.82× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 12,390.0 | 714.0 | 17.35× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 16,377.5 | 938.5 | 17.45× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 3,279.6 | 185.6 | 17.67× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 12,496.5 | 704.5 | 17.74× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 12,610.5 | 689.0 | 18.30× faster |
| Output reuse: var | 8 × 3, float64 | 10,235.4 | 557.9 | 18.35× faster |
| linspace: array endpoints, axis=1 | 8 samples | 15,017.8 | 814.6 | 18.44× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 12,539.0 | 666.0 | 18.83× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 13,421.5 | 709.0 | 18.93× faster |
| unique: return counts | 8 elements | 9,322.4 | 482.9 | 19.31× faster |
| Output reuse: std | 8 × 3, float64 | 10,938.0 | 564.0 | 19.39× faster |
| Arguments: unique equal nan | 8 elements | 8,835.2 | 452.1 | 19.54× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 13,552.0 | 692.5 | 19.57× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 13,383.5 | 665.0 | 20.13× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 13,659.5 | 663.5 | 20.59× faster |
| Output reuse: nansum | 8 × 3, float64 | 5,414.9 | 260.6 | 20.78× faster |
| sum method: out | 512 × 4 × 3, float64 | 75,720.7 | 3,638.1 | 20.81× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 57,775.5 | 2,744.8 | 21.05× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 58,992.4 | 2,688.0 | 21.95× faster |
| Arguments: var ddof | 8 × 3, float64 | 10,625.6 | 471.0 | 22.56× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 11,217.5 | 493.5 | 22.73× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 127,415.1 | 5,499.1 | 23.17× faster |
| Arguments: var correction | 8 × 3, float64 | 10,352.9 | 437.6 | 23.66× faster |
| unique: return index, return counts, return inverse | 8 elements | 18,873.3 | 797.7 | 23.66× faster |
| Arguments: std ddof | 8 × 3, float64 | 11,209.0 | 472.2 | 23.74× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 11,876.0 | 495.5 | 23.97× faster |
| Array protocol: contains | 3 int64 elements | 1,618.6 | 66.5 | 24.34× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 11,453.0 | 462.5 | 24.76× faster |
| Arguments: var dtype | 8 × 3, float64 | 10,297.5 | 412.7 | 24.95× faster |
| Arguments: std correction | 8 × 3, float64 | 10,747.4 | 428.5 | 25.08× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 11,920.0 | 468.5 | 25.44× faster |
| Arguments: unique options | 8 elements | 19,035.3 | 745.3 | 25.54× faster |
| Arguments: std dtype | 8 × 3, float64 | 10,830.4 | 422.6 | 25.63× faster |
| isclose | 3 elements | 13,362.7 | 503.7 | 26.53× faster |
| unique with inverse indices | 8 elements, int64, reversed | 13,420.5 | 500.0 | 26.84× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 13,299.5 | 489.5 | 27.17× faster |
| unique with inverse indices | 8 elements, float64, reversed | 14,677.5 | 508.0 | 28.89× faster |
| unique | 3 elements | 7,659.0 | 263.1 | 29.11× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 15,011.5 | 499.0 | 30.08× faster |
| std | 3 elements | 8,962.0 | 282.5 | 31.72× faster |
| normalize | 3 elements | 4,742.8 | 118.6 | 39.99× faster |
| allclose | 3 elements | 15,136.5 | 350.5 | 43.19× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 43,607.8 | 862.7 | 50.55× faster |
| unique: axis=0, return index | 8 × 2 | 33,631.3 | 639.9 | 52.56× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 52,180.6 | 864.4 | 60.37× faster |
| unique: axis=0, return counts | 8 × 2 | 40,562.4 | 651.9 | 62.22× faster |
| 3D vector cross product | pre-existing rows | 14,812.6 | 125.3 | 118.22× faster |
| cross | 3 elements | 14,943.3 | 125.0 | 119.55× faster |
| Array protocol: repr | 3 int64 elements | 19,337.0 | 101.7 | 190.14× faster |
| coplanar | 4 points | 19,886.3 | 68.0 | 292.45× faster |
| coplanar | 1,024 points | 1,116,797.6 | 1,694.3 | 659.15× faster |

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
