# nvarray full benchmark (x86_64, linux)

Measured on December 15, 2026 on George2 with GCC 11.4. The source is the shared transcendental checkout with the two-lane atan2 loop and scalar power reuse (_probe_transcendental.c 18961406eed7, _bounded_transcendental.inc 28381067b750).

**2026-12-15 13:38 MST** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1927/1997**
Median nvarray vs NumPy: **2.65× faster** · Average nvarray vs NumPy: **4.64× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| Output reuse: rint **NumPy wins** | 512 × 3, float64 | 834.4 | 2,891.5 | 3.47× slower |
| rint **NumPy wins** | 1,024 elements | 632.1 | 1,970.9 | 3.12× slower |
| Output reuse: floor **NumPy wins** | 512 × 3, float64 | 838.0 | 2,235.1 | 2.67× slower |
| Output reuse: ceil **NumPy wins** | 512 × 3, float64 | 837.9 | 2,221.2 | 2.65× slower |
| floor **NumPy wins** | 1,024 elements | 647.1 | 1,646.5 | 2.54× slower |
| ceil **NumPy wins** | 1,024 elements | 647.1 | 1,643.1 | 2.54× slower |
| Output reuse: trunc **NumPy wins** | 512 × 3, float64 | 817.9 | 2,039.3 | 2.49× slower |
| trunc **NumPy wins** | 1,024 elements | 665.7 | 1,449.7 | 2.18× slower |
| Output reuse: round **NumPy wins** | 512 × 3, float64 | 1,577.5 | 3,313.0 | 2.10× slower |
| right shift **NumPy wins** | 1,024 elements | 843.6 | 1,720.5 | 2.04× slower |
| random.rand **NumPy wins** | 1,024 elements | 6,184.5 | 12,435.4 | 2.01× slower |
| operator.right shift **NumPy wins** | 1,024 elements | 896.9 | 1,716.9 | 1.91× slower |
| random.uniform **NumPy wins** | 1,024 elements | 7,757.6 | 12,553.1 | 1.62× slower |
| divide **NumPy wins** | 1,024 elements | 985.2 | 1,442.9 | 1.46× slower |
| true divide **NumPy wins** | 1,024 elements | 1,006.1 | 1,444.4 | 1.44× slower |
| Arguments: round decimals **NumPy wins** | 512 × 3, float64 | 4,244.7 | 6,004.8 | 1.41× slower |
| count nonzero **NumPy wins** | 1,024 elements | 782.8 | 1,105.7 | 1.41× slower |
| around **NumPy wins** | 1,024 elements | 1,405.2 | 1,951.5 | 1.39× slower |
| round **NumPy wins** | 1,024 elements | 1,410.8 | 1,895.3 | 1.34× slower |
| around.decimals **NumPy wins** | 1,024 elements | 3,527.0 | 4,563.2 | 1.29× slower |
| Output reuse: not equal **NumPy wins** | 512 × 3, float64 | 907.1 | 1,169.6 | 1.29× slower |
| round.decimals **NumPy wins** | 1,024 elements | 3,589.1 | 4,533.7 | 1.26× slower |
| Output reuse: equal **NumPy wins** | 512 × 3, float64 | 922.6 | 1,164.2 | 1.26× slower |
| 2D reflected right shift **NumPy wins** | 48 × 64 int64, contiguous, scalar 17 | 2,254.5 | 2,774.5 | 1.23× slower |
| Output reuse: remainder **NumPy wins** | 512 × 3, float64 | 12,194.5 | 14,911.3 | 1.22× slower |
| 2D reflected matrix multiplication **NumPy wins** | 48 × 64 int64, reversed, 3 × 48 left operand | 6,303.0 | 7,515.5 | 1.19× slower |
| isfinite **NumPy wins** | 1,024 elements | 607.6 | 721.7 | 1.19× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 18,790.5 | 21,943.0 | 1.17× slower |
| Output reuse: floor divide **NumPy wins** | 512 × 3, float64 | 13,752.2 | 15,950.8 | 1.16× slower |
| 2D reflected matrix multiplication **NumPy wins** | 48 × 64 int64, contiguous, 3 × 48 left operand | 6,579.5 | 7,495.0 | 1.14× slower |
| Output reuse: logical not **NumPy wins** | 512 × 3, float64 | 1,569.3 | 1,786.0 | 1.14× slower |
| Output reuse: arctan2 **NumPy wins** | 512 × 3, float64 | 22,686.6 | 25,685.8 | 1.13× slower |
| 2D remainder with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 17,261.0 | 19,542.5 | 1.13× slower |
| arcsin **NumPy wins** | 1,024 elements | 6,203.0 | 7,019.4 | 1.13× slower |
| sort **NumPy wins** | 1,024 elements, non-monotonic, repeated | 20,063.5 | 22,656.6 | 1.13× slower |
| 2D mod with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 17,309.5 | 19,478.5 | 1.13× slower |
| left shift **NumPy wins** | 1,024 elements | 714.3 | 801.4 | 1.12× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 19,371.0 | 21,655.5 | 1.12× slower |
| 2D reflected left shift **NumPy wins** | 48 × 64 int64, contiguous, scalar 17 | 1,985.5 | 2,207.0 | 1.11× slower |
| Output reuse: arcsin **NumPy wins** | 512 × 3, float64 | 9,255.1 | 10,284.2 | 1.11× slower |
| 2D remainder with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 17,187.0 | 19,014.5 | 1.11× slower |
| 2D mod with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 17,192.0 | 19,018.0 | 1.11× slower |
| sum method: dtype=bool **NumPy wins** | 512 × 4 × 3, float64 | 63,034.6 | 68,725.0 | 1.09× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 19,913.0 | 21,555.5 | 1.08× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 83.3 | 89.9 | 1.08× slower |
| Output reuse: maximum **NumPy wins** | 512 × 3, float64 | 1,496.5 | 1,614.9 | 1.08× slower |
| 2D mod with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 18,129.0 | 19,532.5 | 1.08× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, int64/float64, reversed inputs, strided output | 19,975.5 | 21,507.0 | 1.08× slower |
| 2D remainder with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 18,171.5 | 19,553.0 | 1.08× slower |
| sum function: dtype=bool **NumPy wins** | 512 × 4 × 3, float64 | 63,928.0 | 68,669.1 | 1.07× slower |
| Output reuse: greater **NumPy wins** | 512 × 3, float64 | 899.8 | 960.6 | 1.07× slower |
| Output reuse: less **NumPy wins** | 512 × 3, float64 | 902.0 | 960.2 | 1.06× slower |
| asarray **NumPy wins** | 1,024 elements | 82.2 | 87.3 | 1.06× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 83.6 | 87.5 | 1.05× slower |
| Output reuse: isinf **NumPy wins** | 512 × 3, float64 | 708.4 | 738.8 | 1.04× slower |
| vecdot **NumPy wins** | 1,024 elements | 891.2 | 928.6 | 1.04× slower |
| 2D mod with broadcast output **NumPy wins** | 512 × 3, int64/float64, reversed inputs, strided output | 18,431.5 | 19,202.0 | 1.04× slower |
| unique **NumPy wins** | 1,024 elements | 10,654.1 | 11,076.8 | 1.04× slower |
| asarray **NumPy wins** | 3 elements | 83.0 | 86.1 | 1.04× slower |
| integer equal **NumPy wins** | 1,024 elements, int64 | 642.3 | 664.5 | 1.03× slower |
| Output reuse: divmod **NumPy wins** | 512 × 3, float64 | 15,062.5 | 15,545.2 | 1.03× slower |
| Output reuse: less equal **NumPy wins** | 512 × 3, float64 | 908.7 | 934.6 | 1.03× slower |
| remainder **NumPy wins** | 1,024 elements | 8,110.5 | 8,339.4 | 1.03× slower |
| mod **NumPy wins** | 1,024 elements | 8,112.7 | 8,329.4 | 1.03× slower |
| Output reuse: logical xor **NumPy wins** | 512 × 3, float64 | 2,316.6 | 2,376.0 | 1.03× slower |
| logical not **NumPy wins** | 1,024 elements | 1,101.1 | 1,128.8 | 1.03× slower |
| integer abs **NumPy wins** | 1,024 elements, int64 | 619.4 | 627.0 | 1.01× slower |
| 2D remainder with broadcast output **NumPy wins** | 512 × 3, int64/float64, reversed inputs, strided output | 18,633.5 | 18,839.5 | 1.01× slower |
| arctan **NumPy wins** | 1,024 elements | 6,223.2 | 6,291.4 | 1.01× slower |
| integer not equal **NumPy wins** | 1,024 elements, int64 | 664.2 | 665.4 | 1.00× slower |
| operator.left shift | 1,024 elements | 788.7 | 788.5 | 1.00× faster |
| integer absolute | 1,024 elements, int64 | 628.6 | 626.9 | 1.00× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 69,045.9 | 68,704.1 | 1.00× faster |
| Array protocol: len | 1,024 int64 elements | 47.6 | 47.2 | 1.01× faster |
| Array protocol: len | 3 int64 elements | 47.6 | 47.1 | 1.01× faster |
| Output reuse: power | 512 × 3, float64 | 25,123.6 | 24,827.9 | 1.01× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 69,581.0 | 68,603.1 | 1.01× faster |
| Output reuse: minimum | 512 × 3, float64 | 1,507.2 | 1,478.1 | 1.02× faster |
| Output reuse: arctan | 512 × 3, float64 | 8,957.9 | 8,746.7 | 1.02× faster |
| Output reuse: arccos | 512 × 3, float64 | 9,617.6 | 9,380.4 | 1.03× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 62,304.1 | 60,080.6 | 1.04× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,949.5 | 4,758.5 | 1.04× faster |
| floor divide | 1,024 elements | 9,019.1 | 8,566.3 | 1.05× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 2,684.1 | 2,548.7 | 1.05× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 70,036.7 | 66,389.4 | 1.05× faster |
| Output reuse: log | 512 × 3, float64 | 8,867.4 | 8,402.7 | 1.06× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 2,240.2 | 2,117.8 | 1.06× faster |
| isinf | 1,024 elements | 585.7 | 553.2 | 1.06× faster |
| log | 1,024 elements | 6,095.6 | 5,735.2 | 1.06× faster |
| integer operator.equal | 1,024 elements, int64 | 702.0 | 659.1 | 1.07× faster |
| integer less | 1,024 elements, int64 | 709.1 | 665.0 | 1.07× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 5,098.0 | 4,773.0 | 1.07× faster |
| integer greater | 1,024 elements, int64 | 709.6 | 664.3 | 1.07× faster |
| Array method: tobytes | 1,024 elements | 217.1 | 202.2 | 1.07× faster |
| integer operator.absolute | 1,024 elements, int64 | 667.0 | 621.2 | 1.07× faster |
| integer greater equal | 1,024 elements, int64 | 713.9 | 664.4 | 1.07× faster |
| Array method: tolist | 1,024 elements | 13,923.1 | 12,949.6 | 1.08× faster |
| integer less equal | 1,024 elements, int64 | 717.3 | 666.5 | 1.08× faster |
| pow | 1,024 elements | 16,796.4 | 15,457.6 | 1.09× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 2,713.8 | 2,490.4 | 1.09× faster |
| power | 1,024 elements | 16,808.5 | 15,378.0 | 1.09× faster |
| Array method: tolist | 3 elements | 124.5 | 113.7 | 1.09× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 141.0 | 128.4 | 1.10× faster |
| integer operator.not equal | 1,024 elements, int64 | 725.9 | 658.2 | 1.10× faster |
| square | 1,024 elements | 616.2 | 557.8 | 1.10× faster |
| integer remainder | 1,024 elements, int64 | 8,435.7 | 7,634.9 | 1.10× faster |
| integer mod | 1,024 elements, int64 | 8,433.9 | 7,632.3 | 1.11× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 18,414.4 | 16,508.9 | 1.12× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,689.5 | 1,513.0 | 1.12× faster |
| Output reuse: signbit | 512 × 3, float64 | 667.3 | 595.8 | 1.12× faster |
| integer operator.remainder | 1,024 elements, int64 | 8,544.7 | 7,627.1 | 1.12× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,606.5 | 3,203.5 | 1.13× faster |
| in-place mod | 1,024 elements | 9,318.5 | 8,266.0 | 1.13× faster |
| log1p | 1,024 elements | 8,375.0 | 7,405.3 | 1.13× faster |
| Array protocol: reversed | 3 int64 elements | 296.8 | 259.6 | 1.14× faster |
| Arguments: array copy | 512 × 3, float64 | 138.4 | 121.0 | 1.14× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,563.5 | 3,115.0 | 1.14× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 4,028.0 | 3,517.5 | 1.15× faster |
| bincount | 1,024 elements | 1,296.7 | 1,131.3 | 1.15× faster |
| Array method: transpose | 1,024 elements | 239.8 | 209.2 | 1.15× faster |
| Arguments: asarray copy | 8 × 3, float64 | 137.0 | 119.3 | 1.15× faster |
| Arguments: asarray copy | 512 × 3, float64 | 136.6 | 118.8 | 1.15× faster |
| Arguments: array copy | 8 × 3, float64 | 139.2 | 120.7 | 1.15× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 1,012.5 | 873.0 | 1.16× faster |
| linalg.norm | 1,024 elements | 1,215.5 | 1,047.1 | 1.16× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,655.0 | 3,145.5 | 1.16× faster |
| Output reuse: isnan | 512 × 3, float64 | 704.3 | 605.8 | 1.16× faster |
| signbit | 1,024 elements | 534.2 | 458.1 | 1.17× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 3,320.5 | 2,842.0 | 1.17× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,628.5 | 3,100.0 | 1.17× faster |
| Array method: tolist.rows | 3 × 3 float64 | 176.6 | 150.4 | 1.17× faster |
| exp | 1,024 elements | 6,007.5 | 5,115.2 | 1.17× faster |
| normalize | 1,024 elements | 2,852.5 | 2,428.3 | 1.17× faster |
| integer operator.less equal | 1,024 elements, int64 | 774.8 | 659.5 | 1.17× faster |
| integer operator.greater | 1,024 elements, int64 | 775.2 | 659.5 | 1.18× faster |
| trunc | 3 elements | 373.3 | 317.5 | 1.18× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,600.0 | 4,761.5 | 1.18× faster |
| logical and | 1,024 elements | 1,638.3 | 1,391.7 | 1.18× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,640.0 | 4,779.0 | 1.18× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 3,451.5 | 2,923.0 | 1.18× faster |
| integer operator.less | 1,024 elements, int64 | 780.3 | 660.2 | 1.18× faster |
| integer operator.greater equal | 1,024 elements, int64 | 778.1 | 658.2 | 1.18× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 3,871.5 | 3,262.5 | 1.19× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 1,019.5 | 854.5 | 1.19× faster |
| integer maximum | 1,024 elements, int64 | 801.5 | 671.5 | 1.19× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 4,367.0 | 3,654.5 | 1.19× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 1,223.0 | 1,023.0 | 1.20× faster |
| Output reuse: greater equal | 512 × 3, float64 | 915.7 | 765.8 | 1.20× faster |
| interp | 1,024 elements | 7,275.0 | 6,073.1 | 1.20× faster |
| divmod | 1,024 elements | 10,294.3 | 8,548.8 | 1.20× faster |
| Output reuse: log1p | 512 × 3, float64 | 12,896.5 | 10,686.6 | 1.21× faster |
| square | 3 elements | 370.0 | 306.2 | 1.21× faster |
| power | 3 elements | 459.8 | 379.7 | 1.21× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 1,400.7 | 1,152.4 | 1.22× faster |
| Output reuse: square | 512 × 3, float64 | 842.3 | 689.0 | 1.22× faster |
| integer minimum | 1,024 elements, int64 | 822.4 | 672.5 | 1.22× faster |
| Array method: tobytes | 3 elements | 106.9 | 87.4 | 1.22× faster |
| pow | 3 elements | 461.2 | 377.0 | 1.22× faster |
| operator.divmod | 1,024 elements | 10,287.3 | 8,406.1 | 1.22× faster |
| remainder | 3 elements | 414.0 | 338.2 | 1.22× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 1,057.5 | 862.5 | 1.23× faster |
| mod | 3 elements | 414.3 | 337.7 | 1.23× faster |
| integer divmod | 1,024 elements, int64 | 10,290.6 | 8,374.6 | 1.23× faster |
| Output reuse: sqrt | 512 × 3, float64 | 1,658.1 | 1,348.1 | 1.23× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 494.5 | 401.7 | 1.23× faster |
| take | 1,024 elements | 2,228.0 | 1,808.1 | 1.23× faster |
| Array method: transpose | 3 elements | 256.0 | 207.6 | 1.23× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,658.0 | 2,960.5 | 1.24× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,442.0 | 2,780.0 | 1.24× faster |
| isnan | 1,024 elements | 575.3 | 464.3 | 1.24× faster |
| fmin.different | 1,024 elements | 711.0 | 573.3 | 1.24× faster |
| logical xor | 1,024 elements | 1,625.1 | 1,306.7 | 1.24× faster |
| log2 | 1,024 elements | 7,445.2 | 5,958.5 | 1.25× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 1,015.5 | 810.5 | 1.25× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,685.0 | 2,932.5 | 1.26× faster |
| fmax | 1,024 elements | 792.4 | 630.5 | 1.26× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 989.5 | 787.0 | 1.26× faster |
| fmin | 1,024 elements | 786.3 | 624.0 | 1.26× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 58,245.7 | 46,112.6 | 1.26× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,544.0 | 2,799.0 | 1.27× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 3,170.4 | 2,503.5 | 1.27× faster |
| Output reuse: exp | 512 × 3, float64 | 8,716.7 | 6,839.5 | 1.27× faster |
| greater equal | 1,024 elements | 571.9 | 448.5 | 1.28× faster |
| Output reuse: log | 8 × 3, float64 | 570.4 | 447.3 | 1.28× faster |
| equal | 1,024 elements | 576.0 | 450.9 | 1.28× faster |
| Output reuse: degrees | 8 × 3, float64 | 437.0 | 342.0 | 1.28× faster |
| Array method: astype | 1,024 elements | 821.2 | 642.6 | 1.28× faster |
| Arguments: bincount weights | 512 elements | 1,033.9 | 808.7 | 1.28× faster |
| Arguments: astype dtype | 512 × 3, float64 | 1,091.6 | 853.4 | 1.28× faster |
| Output reuse: hypot | 512 × 3, float64 | 12,655.6 | 9,872.1 | 1.28× faster |
| Output reuse: log2 | 512 × 3, float64 | 10,882.5 | 8,482.1 | 1.28× faster |
| Output reuse: arctan | 8 × 3, float64 | 570.0 | 443.4 | 1.29× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 65,103.3 | 50,595.2 | 1.29× faster |
| minimum | 1,024 elements | 737.9 | 573.0 | 1.29× faster |
| less equal | 1,024 elements | 572.1 | 444.0 | 1.29× faster |
| Arguments: astype dtype | 8 × 3, float64 | 346.7 | 268.7 | 1.29× faster |
| less | 1,024 elements | 577.1 | 445.4 | 1.30× faster |
| maximum | 1,024 elements | 752.2 | 580.4 | 1.30× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 3,517.5 | 2,711.0 | 1.30× faster |
| Output reuse: log1p | 8 × 3, float64 | 622.6 | 479.7 | 1.30× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 1,243.9 | 957.3 | 1.30× faster |
| random.randint | 1,024 elements | 11,315.8 | 8,699.3 | 1.30× faster |
| not equal | 1,024 elements | 583.9 | 448.4 | 1.30× faster |
| greater | 1,024 elements | 588.1 | 451.4 | 1.30× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,753.5 | 2,867.5 | 1.31× faster |
| Array method: reshape | 1,024 elements | 206.1 | 156.9 | 1.31× faster |
| floor divide | 3 elements | 416.6 | 316.8 | 1.32× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 3,963.5 | 3,012.0 | 1.32× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 8,712.5 | 6,602.0 | 1.32× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,710.5 | 2,807.0 | 1.32× faster |
| Array method: ravel | 1,024 elements | 138.1 | 103.4 | 1.34× faster |
| Output reuse: arcsin | 8 × 3, float64 | 589.4 | 441.0 | 1.34× faster |
| vector norm: ord=2, axis=0 | 512 elements | 2,797.7 | 2,086.8 | 1.34× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 1,071.5 | 797.5 | 1.34× faster |
| bitwise and | 1,024 elements | 728.2 | 540.6 | 1.35× faster |
| Output reuse: log2 | 8 × 3, float64 | 587.0 | 435.6 | 1.35× faster |
| Arguments: astype copy | 512 × 3, float64 | 156.5 | 116.1 | 1.35× faster |
| Array method: ravel | 3 elements | 137.9 | 102.1 | 1.35× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 8,561.5 | 6,335.0 | 1.35× faster |
| vector norm: ord=3, axis=0 | 512 elements | 13,365.5 | 9,859.0 | 1.36× faster |
| Output reuse: exp | 8 × 3, float64 | 564.9 | 416.3 | 1.36× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 2,379.0 | 1,749.1 | 1.36× faster |
| Arguments: astype copy | 8 × 3, float64 | 157.1 | 115.3 | 1.36× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 1,148.0 | 840.5 | 1.37× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 18,157.1 | 13,265.1 | 1.37× faster |
| squeeze | 1 × 3 | 278.8 | 203.6 | 1.37× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,800.5 | 3,500.5 | 1.37× faster |
| integer divide | 1,024 elements, int64 | 2,464.3 | 1,793.4 | 1.37× faster |
| sqrt | 1,024 elements | 1,177.9 | 856.0 | 1.38× faster |
| integer true divide | 1,024 elements, int64 | 2,471.2 | 1,794.0 | 1.38× faster |
| Output reuse: trunc | 8 × 3, float64 | 449.5 | 324.4 | 1.39× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 506.7 | 364.1 | 1.39× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 13,353.2 | 9,593.6 | 1.39× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,404.5 | 3,162.0 | 1.39× faster |
| Output reuse: divmod | 8 × 3, float64 | 1,473.7 | 1,052.6 | 1.40× faster |
| repeat | 1,024 elements | 2,824.2 | 2,007.1 | 1.41× faster |
| random.seed | seed value | 1,370.5 | 973.8 | 1.41× faster |
| Output reuse: log10 | 8 × 3, float64 | 658.4 | 467.7 | 1.41× faster |
| Output reuse: sign | 512 × 3, float64 | 1,808.7 | 1,278.3 | 1.41× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 8,731.0 | 6,167.5 | 1.42× faster |
| hypot | 1,024 elements | 9,151.0 | 6,459.6 | 1.42× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,493.5 | 3,168.5 | 1.42× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 758.9 | 534.3 | 1.42× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 6,761.5 | 4,755.0 | 1.42× faster |
| Array method: prod | 1,024 elements | 1,710.9 | 1,203.1 | 1.42× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 8,625.0 | 6,063.5 | 1.42× faster |
| expm1 | 1,024 elements | 7,496.9 | 5,269.8 | 1.42× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 6,913.0 | 4,848.0 | 1.43× faster |
| Arguments: take clip | 8 × 3, float64 | 979.5 | 685.9 | 1.43× faster |
| sign | 1,024 elements | 1,216.8 | 852.0 | 1.43× faster |
| flip | 3 elements | 408.4 | 285.4 | 1.43× faster |
| Output reuse: square | 8 × 3, float64 | 443.7 | 309.9 | 1.43× faster |
| Output reuse: divide | 512 × 3, float64 | 1,544.8 | 1,074.9 | 1.44× faster |
| integer multiply | 1,024 elements, int64 | 763.5 | 529.6 | 1.44× faster |
| frombuffer.writable | 1,024 elements | 240.9 | 167.0 | 1.44× faster |
| operator.floordiv | 1,024 elements | 8,401.1 | 5,813.0 | 1.45× faster |
| nonzero | 1,024 elements | 2,925.2 | 2,023.6 | 1.45× faster |
| Arguments: take wrap | 8 × 3, float64 | 985.6 | 680.6 | 1.45× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,618.5 | 2,498.0 | 1.45× faster |
| integer floor divide | 1,024 elements, int64 | 8,435.2 | 5,820.0 | 1.45× faster |
| integer operator.true divide | 1,024 elements, int64 | 2,583.3 | 1,780.9 | 1.45× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1,337.5 | 922.0 | 1.45× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,573.5 | 2,462.5 | 1.45× faster |
| Output reuse: right shift | 512 × 3, int64 | 1,275.9 | 875.6 | 1.46× faster |
| Array method: reshape | 3 elements | 206.2 | 141.5 | 1.46× faster |
| Output reuse: expm1 | 8 × 3, float64 | 610.4 | 418.8 | 1.46× faster |
| float64 | scalar 1,024 | 132.2 | 90.7 | 1.46× faster |
| Output reuse: vecdot | 512 × 3, float64 | 4,811.2 | 3,297.6 | 1.46× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 4,253.5 | 2,914.5 | 1.46× faster |
| float64 | scalar 3 | 132.3 | 90.6 | 1.46× faster |
| fromiter | 1,024 elements | 19,907.5 | 13,596.0 | 1.46× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 21,246.5 | 14,491.5 | 1.47× faster |
| Output reuse: isfinite | 512 × 3, float64 | 747.8 | 509.8 | 1.47× faster |
| add | 1,024 elements | 835.8 | 569.4 | 1.47× faster |
| atleast 1d | 1,024 elements | 244.2 | 166.3 | 1.47× faster |
| Arguments: fromiter count | 512 Python integers | 10,232.4 | 6,946.2 | 1.47× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,574.0 | 3,099.5 | 1.48× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,554.5 | 3,085.5 | 1.48× faster |
| atleast 1d | 3 elements | 243.5 | 164.8 | 1.48× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 9,309.5 | 6,299.0 | 1.48× faster |
| Output reuse: expm1 | 512 × 3, float64 | 11,634.1 | 7,869.7 | 1.48× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 1,197.9 | 809.1 | 1.48× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 5,261.6 | 3,550.5 | 1.48× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 4,036.0 | 2,722.5 | 1.48× faster |
| frombuffer.writable | 3 elements | 247.2 | 166.4 | 1.49× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,802.5 | 2,559.5 | 1.49× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 9,130.0 | 6,120.0 | 1.49× faster |
| log10 | 1,024 elements | 9,381.0 | 6,241.3 | 1.50× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 1,213.0 | 807.0 | 1.50× faster |
| interp.periodic | 1,024 elements | 38,297.1 | 25,455.4 | 1.50× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,822.5 | 2,536.0 | 1.51× faster |
| Arguments: stack dtype | 512 × 3, float64 | 3,747.1 | 2,483.5 | 1.51× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 22,129.0 | 14,619.0 | 1.51× faster |
| iterable | 1,024 elements | 128.8 | 85.0 | 1.52× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 22,774.5 | 15,021.5 | 1.52× faster |
| iterable | 3 elements | 127.2 | 83.8 | 1.52× faster |
| Output reuse: subtract | 512 × 3, float64 | 1,057.9 | 696.8 | 1.52× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 1,129.2 | 743.3 | 1.52× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 19,236.0 | 12,640.5 | 1.52× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 19,267.0 | 12,649.5 | 1.52× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 23,003.0 | 15,080.0 | 1.53× faster |
| frombuffer | 3 elements | 251.2 | 164.3 | 1.53× faster |
| frombuffer | 1,024 elements | 250.6 | 163.8 | 1.53× faster |
| concatenate | 3 elements | 581.3 | 379.9 | 1.53× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 21,514.5 | 14,047.5 | 1.53× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 5,019.5 | 3,265.0 | 1.54× faster |
| arctan2 | 1,024 elements | 16,726.0 | 10,840.5 | 1.54× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 4,459.5 | 2,885.0 | 1.55× faster |
| sqrt out | 512 elements | 823.5 | 532.6 | 1.55× faster |
| multiply | 1,024 elements | 872.2 | 563.8 | 1.55× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 17,916.0 | 11,558.0 | 1.55× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,415.0 | 2,846.0 | 1.55× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 22,805.0 | 14,681.5 | 1.55× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,828.5 | 2,461.5 | 1.56× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 26,442.0 | 16,985.5 | 1.56× faster |
| Array protocol: unpickle | 1,024 int64 elements | 3,272.1 | 2,100.9 | 1.56× faster |
| concatenate | 1,024 elements | 1,053.7 | 675.8 | 1.56× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 27,258.0 | 17,442.5 | 1.56× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,943.0 | 2,520.5 | 1.56× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 26,130.7 | 16,692.1 | 1.57× faster |
| Output reuse: log10 | 512 × 3, float64 | 13,727.8 | 8,746.0 | 1.57× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 23,345.5 | 14,847.5 | 1.57× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 827.4 | 525.6 | 1.57× faster |
| flip | 1,024 elements | 408.4 | 259.3 | 1.58× faster |
| Arguments: stack axis | 512 × 3, float64 | 5,456.8 | 3,460.4 | 1.58× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 18,540.5 | 11,730.5 | 1.58× faster |
| Output reuse: floor divide | 8 × 3, float64 | 923.2 | 583.8 | 1.58× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 26,409.1 | 16,699.2 | 1.58× faster |
| Arguments: transpose axes | 8 × 3, float64 | 473.5 | 298.8 | 1.58× faster |
| zeros | 3 elements | 169.2 | 106.7 | 1.59× faster |
| Arguments: transpose axes | 512 × 3, float64 | 474.0 | 298.8 | 1.59× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 19,324.0 | 12,172.0 | 1.59× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,331.0 | 2,094.0 | 1.59× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,512.0 | 2,833.0 | 1.59× faster |
| flatnonzero | 1,024 elements | 3,376.8 | 2,110.6 | 1.60× faster |
| empty | 3 elements | 166.9 | 104.1 | 1.60× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 19,227.5 | 11,992.5 | 1.60× faster |
| Output reuse: logical and | 512 × 3, float64 | 3,749.0 | 2,331.6 | 1.61× faster |
| vector norm: ord=1, axis=0 | 512 elements | 2,173.5 | 1,350.5 | 1.61× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 5,114.0 | 3,173.0 | 1.61× faster |
| indices | 32 × 32 | 3,064.1 | 1,900.0 | 1.61× faster |
| Arguments: fromiter count | 8 Python integers | 690.5 | 427.7 | 1.61× faster |
| Arguments: empty like shape | 8 × 3, float64 | 387.5 | 239.8 | 1.62× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 27,143.9 | 16,745.5 | 1.62× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 23,024.0 | 14,201.5 | 1.62× faster |
| nvarray | 3 elements | 169.2 | 104.2 | 1.62× faster |
| Output reuse: power | 8 × 3, float64 | 1,152.9 | 708.5 | 1.63× faster |
| subtract | 1,024 elements | 835.2 | 512.6 | 1.63× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 1,627.7 | 996.9 | 1.63× faster |
| arange | 1,024 elements | 671.5 | 406.2 | 1.65× faster |
| Arguments: take clip | 512 × 3, float64 | 2,454.5 | 1,483.7 | 1.65× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,691.0 | 1,021.0 | 1.66× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,433.0 | 2,071.5 | 1.66× faster |
| ndim | 1,024 elements | 179.5 | 107.9 | 1.66× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,483.0 | 890.0 | 1.67× faster |
| copysign | 1,024 elements | 1,241.6 | 744.2 | 1.67× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 19,965.0 | 11,921.5 | 1.67× faster |
| var | 1,024 elements | 10,244.3 | 6,097.7 | 1.68× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 26,287.0 | 15,635.5 | 1.68× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 20,592.5 | 12,243.0 | 1.68× faster |
| ndim | 3 elements | 179.4 | 106.5 | 1.68× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 19,869.5 | 11,724.5 | 1.69× faster |
| Output reuse: remainder | 8 × 3, float64 | 924.9 | 544.5 | 1.70× faster |
| Output reuse: left shift | 512 × 3, int64 | 1,169.1 | 687.4 | 1.70× faster |
| diagonal | 1 × 3 | 649.8 | 381.2 | 1.70× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,476.5 | 865.0 | 1.71× faster |
| integer negative | 1,024 elements, int64 | 552.2 | 323.5 | 1.71× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 27,648.0 | 16,196.5 | 1.71× faster |
| Output reuse: sinh | 8 × 3, float64 | 757.3 | 443.4 | 1.71× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 20,871.5 | 12,195.0 | 1.71× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,745.0 | 2,769.0 | 1.71× faster |
| diagonal | 32 × 32 | 650.8 | 379.6 | 1.71× faster |
| logical or | 1,024 elements | 1,631.6 | 951.5 | 1.71× faster |
| Output reuse: add | 512 × 3, float64 | 1,042.0 | 606.0 | 1.72× faster |
| copysign | 3 elements | 399.0 | 231.3 | 1.73× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 1,084.4 | 628.3 | 1.73× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,712.0 | 990.5 | 1.73× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 8,670.5 | 5,013.5 | 1.73× faster |
| where(condition): 1d | 8 elements | 373.3 | 215.6 | 1.73× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 417.0 | 240.5 | 1.73× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 8,404.0 | 4,825.0 | 1.74× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 1,146.8 | 658.3 | 1.74× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,941.5 | 2,831.0 | 1.75× faster |
| Output reuse: abs | 512 × 3, float64 | 853.1 | 488.5 | 1.75× faster |
| array | 3 elements | 322.4 | 184.5 | 1.75× faster |
| zeros | 1,024 elements | 320.7 | 183.2 | 1.75× faster |
| integer operator.multiply | 1,024 elements, int64 | 919.6 | 525.3 | 1.75× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,436.5 | 820.5 | 1.75× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 401.0 | 229.0 | 1.75× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,672.5 | 954.0 | 1.75× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,556.0 | 886.0 | 1.76× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,591.5 | 2,614.0 | 1.76× faster |
| Output reuse: take | 8 × 3, float64 | 1,482.3 | 843.0 | 1.76× faster |
| Output reuse: invert | 512 × 3, int64 | 762.6 | 433.6 | 1.76× faster |
| integer add | 1,024 elements, int64 | 717.2 | 407.7 | 1.76× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 8,785.0 | 4,988.5 | 1.76× faster |
| integer subtract | 1,024 elements, int64 | 717.7 | 407.3 | 1.76× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 423.0 | 240.0 | 1.76× faster |
| Arguments: empty like shape | 512 × 3, float64 | 420.3 | 238.3 | 1.76× faster |
| bincount | 3 elements | 349.0 | 197.8 | 1.76× faster |
| nvarray | 1,024 elements | 290.8 | 164.8 | 1.76× faster |
| empty like | 3 elements | 279.8 | 158.5 | 1.77× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,712.5 | 970.0 | 1.77× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,649.5 | 933.5 | 1.77× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 3,884.5 | 2,195.5 | 1.77× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 4,510.5 | 2,548.5 | 1.77× faster |
| var | 3 elements | 8,679.5 | 4,898.6 | 1.77× faster |
| Array protocol: unpickle | 3 int64 elements | 2,797.7 | 1,577.1 | 1.77× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 8,265.0 | 4,653.5 | 1.78× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,580.0 | 2,573.5 | 1.78× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,054.5 | 2,276.0 | 1.78× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,932.0 | 2,764.5 | 1.78× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,767.5 | 990.5 | 1.78× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 406.0 | 226.5 | 1.79× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 6,748.5 | 3,764.0 | 1.79× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,685.0 | 938.5 | 1.80× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,976.0 | 2,213.0 | 1.80× faster |
| fmin | 3 elements | 429.6 | 239.1 | 1.80× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,741.5 | 968.5 | 1.80× faster |
| Arguments: tobytes order | 512 × 3, float64 | 926.9 | 514.5 | 1.80× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,563.0 | 2,532.5 | 1.80× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,790.0 | 993.0 | 1.80× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 4,026.5 | 2,233.5 | 1.80× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 441.3 | 244.7 | 1.80× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,482.0 | 2,484.0 | 1.80× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 5,194.0 | 2,878.5 | 1.80× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 438.5 | 243.0 | 1.80× faster |
| Arguments: bincount weights | 8 elements | 498.6 | 276.0 | 1.81× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 405.0 | 224.0 | 1.81× faster |
| fabs | 3 elements | 359.9 | 199.0 | 1.81× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,432.0 | 791.0 | 1.81× faster |
| column stack | 1,024 elements | 2,580.7 | 1,424.6 | 1.81× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,893.5 | 2,700.5 | 1.81× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 17,107.0 | 9,424.0 | 1.82× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 438.2 | 241.1 | 1.82× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 26,779.5 | 14,714.5 | 1.82× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 25,946.0 | 14,238.0 | 1.82× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,123.0 | 2,261.0 | 1.82× faster |
| Output reuse: negative | 512 × 3, float64 | 811.6 | 444.6 | 1.83× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,197.5 | 2,296.0 | 1.83× faster |
| size | 1,024 elements | 224.1 | 122.5 | 1.83× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,698.0 | 928.0 | 1.83× faster |
| integer operator.negative | 1,024 elements, int64 | 580.9 | 317.2 | 1.83× faster |
| Output reuse: stack | 512 × 3, float64 | 7,100.4 | 3,876.1 | 1.83× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,453.5 | 791.5 | 1.84× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 26,800.5 | 14,587.0 | 1.84× faster |
| size | 3 elements | 223.6 | 121.7 | 1.84× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,086.5 | 2,223.0 | 1.84× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 4,322.5 | 2,351.0 | 1.84× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 5,039.5 | 2,738.5 | 1.84× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,713.5 | 930.5 | 1.84× faster |
| Output reuse: multiply | 512 × 3, float64 | 1,061.5 | 576.2 | 1.84× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,695.0 | 920.0 | 1.84× faster |
| atleast 2d | 3 elements | 466.1 | 252.7 | 1.84× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,996.0 | 1,622.0 | 1.85× faster |
| atleast 2d | 1,024 elements | 467.8 | 253.1 | 1.85× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 22,119.5 | 11,965.5 | 1.85× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,548.0 | 2,459.0 | 1.85× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 4,124.5 | 2,230.0 | 1.85× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 26,135.0 | 14,124.0 | 1.85× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,218.5 | 2,277.0 | 1.85× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,500.0 | 809.0 | 1.85× faster |
| arctan | 3 elements | 375.8 | 202.3 | 1.86× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,562.5 | 841.0 | 1.86× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 3,835.5 | 2,061.5 | 1.86× faster |
| expm1 | 3 elements | 376.1 | 202.0 | 1.86× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 6,730.5 | 3,613.5 | 1.86× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,657.0 | 2,496.0 | 1.87× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 1,008.5 | 540.5 | 1.87× faster |
| log | 3 elements | 373.0 | 199.9 | 1.87× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 17,689.5 | 9,455.0 | 1.87× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,755.0 | 937.0 | 1.87× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,540.5 | 822.0 | 1.87× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 24,055.5 | 12,832.5 | 1.87× faster |
| Array method: max | 1,024 elements | 764.6 | 407.4 | 1.88× faster |
| Array method: copy | 3 elements | 241.4 | 128.6 | 1.88× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,647.5 | 2,475.5 | 1.88× faster |
| fmax | 3 elements | 447.9 | 238.4 | 1.88× faster |
| integer operator.subtract | 1,024 elements, int64 | 807.0 | 429.0 | 1.88× faster |
| fromiter | 3 elements | 591.7 | 314.3 | 1.88× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 991.0 | 526.0 | 1.88× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 5,472.5 | 2,903.0 | 1.89× faster |
| Array method: flatten | 3 elements | 246.5 | 130.6 | 1.89× faster |
| add | 3 elements | 395.4 | 209.4 | 1.89× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 25,190.5 | 13,335.5 | 1.89× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,748.0 | 925.0 | 1.89× faster |
| Output reuse: logical not | 8 × 3, float64 | 478.8 | 253.3 | 1.89× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,717.5 | 908.5 | 1.89× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 25,147.5 | 13,294.5 | 1.89× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 3,228.4 | 1,706.2 | 1.89× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 836.6 | 442.1 | 1.89× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 8,696.0 | 4,594.0 | 1.89× faster |
| empty | 1,024 elements | 218.3 | 115.3 | 1.89× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,852.0 | 2,562.0 | 1.89× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 1,232.4 | 648.9 | 1.90× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,005.5 | 2,635.0 | 1.90× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,119.5 | 2,694.5 | 1.90× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,799.0 | 2,523.5 | 1.90× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 4,184.0 | 2,199.5 | 1.90× faster |
| integer operator.add | 1,024 elements, int64 | 811.8 | 426.7 | 1.90× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,363.5 | 2,293.5 | 1.90× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,485.5 | 1,831.0 | 1.90× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,782.0 | 1,457.5 | 1.91× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 20,361.0 | 10,664.0 | 1.91× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,169.0 | 612.0 | 1.91× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,875.0 | 2,552.0 | 1.91× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,352.5 | 2,801.5 | 1.91× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 5,825.0 | 3,046.5 | 1.91× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 5,324.5 | 2,784.5 | 1.91× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,438.5 | 752.0 | 1.91× faster |
| multiply | 3 elements | 396.7 | 207.3 | 1.91× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 21,732.5 | 11,356.5 | 1.91× faster |
| Arguments: round decimals | 8 × 3, float64 | 2,502.7 | 1,307.0 | 1.91× faster |
| arcsin | 3 elements | 374.6 | 195.5 | 1.92× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,938.5 | 2,576.5 | 1.92× faster |
| log2 | 3 elements | 377.2 | 196.7 | 1.92× faster |
| squeeze | 1 × 16 × 64 | 290.3 | 151.2 | 1.92× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 24,589.5 | 12,805.0 | 1.92× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,331.0 | 2,254.5 | 1.92× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,835.5 | 2,516.5 | 1.92× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 4,235.5 | 2,202.5 | 1.92× faster |
| subtract | 3 elements | 395.7 | 205.7 | 1.92× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,331.5 | 2,770.0 | 1.92× faster |
| Array protocol: pickle | 1,024 int64 elements | 4,621.4 | 2,398.5 | 1.93× faster |
| log1p | 3 elements | 384.9 | 199.7 | 1.93× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 393.1 | 203.6 | 1.93× faster |
| Array method: min | 1,024 elements | 774.7 | 401.0 | 1.93× faster |
| array split | 1,024 elements | 5,650.1 | 2,924.0 | 1.93× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,709.5 | 1,402.0 | 1.93× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,391.5 | 2,272.0 | 1.93× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 4,213.0 | 2,179.0 | 1.93× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 9,090.0 | 4,688.0 | 1.94× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,422.0 | 732.5 | 1.94× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,440.5 | 741.5 | 1.94× faster |
| fmin.different | 3 elements | 389.3 | 200.2 | 1.94× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,410.0 | 2,265.5 | 1.95× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 5,897.0 | 3,025.0 | 1.95× faster |
| bitwise invert | 1,024 elements | 581.7 | 298.0 | 1.95× faster |
| log10 | 3 elements | 383.0 | 196.0 | 1.95× faster |
| rint | 3 elements | 358.9 | 183.6 | 1.95× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 19,337.5 | 9,881.5 | 1.96× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 19,609.5 | 9,982.0 | 1.96× faster |
| in-place floor divide | 1,024 elements | 2,306.5 | 1,173.5 | 1.97× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,759.5 | 895.0 | 1.97× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 20,328.5 | 10,335.0 | 1.97× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,564.5 | 1,810.5 | 1.97× faster |
| Output reuse: clip | 512 × 3, float64 | 2,850.3 | 1,447.2 | 1.97× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,441.0 | 731.0 | 1.97× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,489.0 | 755.0 | 1.97× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,475.5 | 748.0 | 1.97× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,479.5 | 750.0 | 1.97× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 1,235.2 | 626.0 | 1.97× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 1,803.0 | 912.5 | 1.98× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 3,432.5 | 1,737.0 | 1.98× faster |
| empty like | 1,024 elements | 312.9 | 158.2 | 1.98× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 9,441.5 | 4,773.5 | 1.98× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 21,633.5 | 10,937.0 | 1.98× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,026.3 | 518.4 | 1.98× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 4,499.0 | 2,269.5 | 1.98× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,520.0 | 766.5 | 1.98× faster |
| Output reuse: arccos | 8 × 3, float64 | 598.4 | 301.7 | 1.98× faster |
| Output reuse: fmin | 512 × 3, float64 | 1,511.8 | 761.7 | 1.98× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 9,322.0 | 4,690.0 | 1.99× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,490.0 | 749.0 | 1.99× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 4,005.5 | 2,013.5 | 1.99× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,456.5 | 732.0 | 1.99× faster |
| bitwise not | 1,024 elements | 593.5 | 297.8 | 1.99× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 4,209.0 | 2,110.0 | 1.99× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,513.0 | 2,259.5 | 2.00× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,433.5 | 717.0 | 2.00× faster |
| Arguments: sort descending | 512 × 3, float64 | 11,589.0 | 5,793.6 | 2.00× faster |
| abs | 1,024 elements | 599.2 | 299.5 | 2.00× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 21,829.0 | 10,910.5 | 2.00× faster |
| invert | 1,024 elements | 595.6 | 297.6 | 2.00× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 28,003.6 | 13,986.8 | 2.00× faster |
| bitwise or | 1,024 elements | 727.6 | 363.4 | 2.00× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,908.5 | 3,449.5 | 2.00× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 4,767.5 | 2,379.5 | 2.00× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 1,520.0 | 758.4 | 2.00× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,443.5 | 720.0 | 2.00× faster |
| where(condition): 2d | 8 × 2 | 639.4 | 318.6 | 2.01× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 5,083.5 | 2,531.0 | 2.01× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 5,210.5 | 2,593.5 | 2.01× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 7,012.5 | 3,483.5 | 2.01× faster |
| Output reuse: concatenate | 512 × 3, float64 | 5,429.8 | 2,696.7 | 2.01× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 4,247.0 | 2,108.5 | 2.01× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,851.0 | 918.0 | 2.02× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 1,430.0 | 709.0 | 2.02× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,884.5 | 1,427.5 | 2.02× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 5,143.5 | 2,543.5 | 2.02× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 1,159.5 | 573.0 | 2.02× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,304.5 | 644.5 | 2.02× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,962.5 | 1,462.5 | 2.03× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,944.5 | 2,934.0 | 2.03× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,477.0 | 728.0 | 2.03× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 22,357.5 | 11,008.0 | 2.03× faster |
| operator.xor | 1,024 elements | 717.2 | 353.1 | 2.03× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 4,956.0 | 2,435.5 | 2.03× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,488.0 | 730.5 | 2.04× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,527.0 | 749.5 | 2.04× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,456.0 | 714.0 | 2.04× faster |
| sinh | 3 elements | 415.0 | 203.5 | 2.04× faster |
| exp | 3 elements | 390.6 | 191.5 | 2.04× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 4,857.5 | 2,378.0 | 2.04× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,973.0 | 2,919.0 | 2.05× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 1,302.5 | 636.0 | 2.05× faster |
| Array method: all | 1,024 elements | 1,397.4 | 682.3 | 2.05× faster |
| Output reuse: argmin | 512 × 3, float64 | 4,002.8 | 1,951.7 | 2.05× faster |
| where(condition): 1d | 512 elements | 1,473.2 | 718.3 | 2.05× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,502.5 | 732.0 | 2.05× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 4,773.0 | 2,322.5 | 2.06× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,515.0 | 736.0 | 2.06× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,469.5 | 712.0 | 2.06× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 4,727.5 | 2,290.0 | 2.06× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 22,783.0 | 11,029.5 | 2.07× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 7,794.0 | 3,766.0 | 2.07× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 2,433.5 | 1,175.5 | 2.07× faster |
| logical xor | 3 elements | 395.1 | 190.8 | 2.07× faster |
| arange | 3 elements | 353.9 | 170.9 | 2.07× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 3,211.0 | 1,549.5 | 2.07× faster |
| Output reuse: concatenate | 8 × 3, float64 | 790.7 | 381.5 | 2.07× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 5,521.0 | 2,662.5 | 2.07× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,191.5 | 573.5 | 2.08× faster |
| prod | 1,024 elements | 2,377.6 | 1,143.4 | 2.08× faster |
| arcsinh | 3 elements | 403.7 | 193.9 | 2.08× faster |
| in-place power | 1,024 elements | 972.5 | 467.0 | 2.08× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,978.0 | 1,425.0 | 2.09× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 7,599.5 | 3,636.0 | 2.09× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 1,454.0 | 695.5 | 2.09× faster |
| signbit | 3 elements | 364.0 | 174.1 | 2.09× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,012.0 | 484.0 | 2.09× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,526.5 | 730.0 | 2.09× faster |
| absolute | 1,024 elements | 619.0 | 295.9 | 2.09× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,502.5 | 1,674.0 | 2.09× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,490.0 | 1,667.5 | 2.09× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,811.5 | 2,776.5 | 2.09× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 3,562.0 | 1,701.5 | 2.09× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,369.5 | 2,087.0 | 2.09× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,903.0 | 2,819.0 | 2.09× faster |
| bitwise xor | 1,024 elements | 755.2 | 360.5 | 2.09× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 4,422.5 | 2,111.0 | 2.09× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,212.5 | 578.5 | 2.10× faster |
| degrees | 3 elements | 347.5 | 165.6 | 2.10× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,541.0 | 733.5 | 2.10× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,221.5 | 581.0 | 2.10× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,496.5 | 711.0 | 2.10× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 4,468.5 | 2,122.5 | 2.11× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 5,645.8 | 2,681.2 | 2.11× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 4,961.0 | 2,354.0 | 2.11× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 23,593.0 | 11,192.0 | 2.11× faster |
| split | 1,024 elements | 6,257.9 | 2,968.6 | 2.11× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 3,507.5 | 1,663.5 | 2.11× faster |
| rad2deg | 3 elements | 349.6 | 165.8 | 2.11× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 4,779.5 | 2,265.0 | 2.11× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 3,545.5 | 1,679.0 | 2.11× faster |
| negative | 1,024 elements | 627.5 | 297.1 | 2.11× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,996.5 | 1,417.5 | 2.11× faster |
| 3D vector addition | pre-existing rows | 429.0 | 202.8 | 2.12× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,680.5 | 1,737.5 | 2.12× faster |
| 3D vector component-wise multiplication | pre-existing rows | 428.5 | 202.2 | 2.12× faster |
| 2D vector component-wise multiplication | pre-existing rows | 426.8 | 201.1 | 2.12× faster |
| deg2rad | 3 elements | 347.1 | 163.5 | 2.12× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,337.5 | 630.0 | 2.12× faster |
| 2D vector subtraction | pre-existing rows | 426.5 | 200.7 | 2.13× faster |
| 3D vector subtraction | pre-existing rows | 426.2 | 200.3 | 2.13× faster |
| Arguments: take wrap | 512 × 3, float64 | 3,140.8 | 1,476.0 | 2.13× faster |
| Array method: flatten | 1,024 elements | 425.8 | 200.1 | 2.13× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 24,117.5 | 11,324.0 | 2.13× faster |
| Output reuse: radians | 8 × 3, float64 | 462.6 | 217.2 | 2.13× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 4,989.5 | 2,339.5 | 2.13× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 3,587.5 | 1,681.5 | 2.13× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,173.0 | 549.5 | 2.13× faster |
| integer operator.invert | 1,024 elements, int64 | 622.7 | 291.5 | 2.14× faster |
| logical or | 3 elements | 402.7 | 188.5 | 2.14× faster |
| Output reuse: rint | 8 × 3, float64 | 435.5 | 203.8 | 2.14× faster |
| divide | 3 elements | 383.5 | 179.4 | 2.14× faster |
| 2D vector addition | pre-existing rows | 431.6 | 201.9 | 2.14× faster |
| cumprod | 1,024 elements | 5,433.8 | 2,541.3 | 2.14× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,453.0 | 2,081.5 | 2.14× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,443.5 | 1,609.5 | 2.14× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 3,735.5 | 1,745.5 | 2.14× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,537.5 | 2,118.5 | 2.14× faster |
| true divide | 3 elements | 385.2 | 179.7 | 2.14× faster |
| Arguments: argsort descending | 512 × 3, float64 | 12,762.9 | 5,951.4 | 2.14× faster |
| radians | 3 elements | 350.3 | 163.2 | 2.15× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 806.0 | 375.5 | 2.15× faster |
| Array method: astype | 3 elements | 308.8 | 143.6 | 2.15× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,534.5 | 713.5 | 2.15× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,923.0 | 893.5 | 2.15× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 1,951.0 | 906.5 | 2.15× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 1,899.0 | 882.0 | 2.15× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,896.0 | 879.5 | 2.16× faster |
| copy | 3 elements | 424.0 | 196.3 | 2.16× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 1,259.5 | 583.0 | 2.16× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 23,662.0 | 10,947.0 | 2.16× faster |
| Output reuse: isneginf | 512 × 3, float64 | 2,295.4 | 1,061.3 | 2.16× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,949.0 | 901.0 | 2.16× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,563.0 | 720.5 | 2.17× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 6,811.5 | 3,134.5 | 2.17× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 4,721.0 | 2,170.0 | 2.18× faster |
| Array method: copy | 1,024 elements | 406.2 | 186.7 | 2.18× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 22,860.0 | 10,498.0 | 2.18× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,312.0 | 602.0 | 2.18× faster |
| Arguments: interp period | 512 elements | 17,287.5 | 7,928.1 | 2.18× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 852.5 | 390.5 | 2.18× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 712.0 | 326.0 | 2.18× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 24,064.0 | 11,017.0 | 2.18× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 807.7 | 369.6 | 2.19× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 6,849.0 | 3,131.5 | 2.19× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,273.0 | 582.0 | 2.19× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,757.0 | 1,717.5 | 2.19× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 780.1 | 356.6 | 2.19× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 3,085.5 | 1,410.0 | 2.19× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,747.0 | 2,169.0 | 2.19× faster |
| isnan | 3 elements | 377.4 | 172.3 | 2.19× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 2,469.0 | 1,124.5 | 2.20× faster |
| squared distance | 1,024 elements | 1,544.8 | 703.5 | 2.20× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 859.0 | 391.0 | 2.20× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 802.0 | 365.0 | 2.20× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,679.5 | 1,673.5 | 2.20× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,299.0 | 588.5 | 2.21× faster |
| searchsorted | 1,024 elements | 13,599.9 | 6,152.0 | 2.21× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 23,260.0 | 10,517.0 | 2.21× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,700.0 | 2,124.5 | 2.21× faster |
| isinf | 3 elements | 378.8 | 171.1 | 2.21× faster |
| argmax | 1,024 elements | 1,157.0 | 522.6 | 2.21× faster |
| array split | 3 elements | 5,029.6 | 2,271.5 | 2.21× faster |
| Output reuse: fmax | 512 × 3, float64 | 1,480.9 | 668.1 | 2.22× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,500.5 | 1,579.0 | 2.22× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,349.5 | 608.5 | 2.22× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,716.5 | 2,126.0 | 2.22× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,559.0 | 702.5 | 2.22× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,381.0 | 1,519.5 | 2.23× faster |
| arctan2 | 3 elements | 428.9 | 192.7 | 2.23× faster |
| isneginf | 1,024 elements | 1,715.3 | 770.6 | 2.23× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,554.5 | 1,596.5 | 2.23× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 4,952.5 | 2,224.0 | 2.23× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 6,925.5 | 3,105.5 | 2.23× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 821.0 | 368.0 | 2.23× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 25,123.0 | 11,257.5 | 2.23× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,829.5 | 2,162.0 | 2.23× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 728.5 | 326.0 | 2.23× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 722.0 | 323.0 | 2.24× faster |
| isfinite | 3 elements | 380.5 | 170.2 | 2.24× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 816.1 | 365.0 | 2.24× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,266.0 | 566.0 | 2.24× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 857.5 | 383.0 | 2.24× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,013.0 | 1,345.0 | 2.24× faster |
| Output reuse: divide | 8 × 3, float64 | 728.4 | 324.5 | 2.24× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,336.0 | 1,931.5 | 2.24× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 1,264.0 | 563.0 | 2.25× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,507.5 | 1,560.5 | 2.25× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 4,887.5 | 2,172.5 | 2.25× faster |
| Array protocol: pickle | 3 int64 elements | 4,146.7 | 1,843.2 | 2.25× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,207.0 | 536.5 | 2.25× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,265.5 | 562.5 | 2.25× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 865.5 | 384.5 | 2.25× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,580.0 | 700.5 | 2.26× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,528.0 | 677.0 | 2.26× faster |
| Output reuse: argmax | 512 × 3, float64 | 4,929.8 | 2,182.1 | 2.26× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,191.0 | 526.0 | 2.26× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,636.5 | 1,164.0 | 2.27× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 818.6 | 360.3 | 2.27× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 1,268.0 | 558.0 | 2.27× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,956.0 | 859.0 | 2.28× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 828.9 | 363.7 | 2.28× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,489.0 | 1,530.5 | 2.28× faster |
| array equal | 1,024 elements | 1,631.1 | 715.4 | 2.28× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,248.0 | 547.0 | 2.28× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 12,888.0 | 5,646.5 | 2.28× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 768.5 | 336.5 | 2.28× faster |
| sinh | 1,024 elements | 13,922.8 | 6,086.9 | 2.29× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 19,001.0 | 8,305.0 | 2.29× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,270.0 | 555.0 | 2.29× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,737.0 | 1,629.5 | 2.29× faster |
| split | 3 elements | 5,474.4 | 2,373.1 | 2.31× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 5,103.0 | 2,209.5 | 2.31× faster |
| Output reuse: add | 8 × 3, float64 | 734.5 | 317.9 | 2.31× faster |
| Output reuse: floor | 8 × 3, float64 | 452.0 | 195.6 | 2.31× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 25,495.0 | 11,032.5 | 2.31× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,136.0 | 1,355.5 | 2.31× faster |
| tan | 3 elements | 365.8 | 158.1 | 2.31× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 1,913.5 | 826.0 | 2.32× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,281.5 | 552.0 | 2.32× faster |
| arccos | 3 elements | 357.6 | 153.6 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 858.0 | 368.5 | 2.33× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,600.0 | 1,116.5 | 2.33× faster |
| Output reuse: ceil | 8 × 3, float64 | 453.4 | 194.7 | 2.33× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 18,418.0 | 7,898.0 | 2.33× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 5,167.0 | 2,215.5 | 2.33× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,586.5 | 679.5 | 2.33× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,230.5 | 526.5 | 2.34× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 3,905.0 | 1,669.0 | 2.34× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 5,237.0 | 2,235.5 | 2.34× faster |
| where | 1,024 elements | 1,690.9 | 721.4 | 2.34× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,271.0 | 541.5 | 2.35× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,770.5 | 1,179.5 | 2.35× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 2,161.5 | 920.0 | 2.35× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,287.5 | 547.5 | 2.35× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 5,224.0 | 2,221.0 | 2.35× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 4,638.0 | 1,968.2 | 2.36× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 1,259.5 | 534.0 | 2.36× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 2,201.0 | 932.0 | 2.36× faster |
| array equiv | 1,024 elements | 2,000.1 | 846.5 | 2.36× faster |
| integer pow | 1,024 elements, int64 | 2,424.0 | 1,025.7 | 2.36× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 5,234.5 | 2,214.0 | 2.36× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,296.0 | 548.0 | 2.36× faster |
| integer divmod | 3 elements, int64 | 1,052.1 | 444.8 | 2.37× faster |
| hypot | 3 elements | 400.5 | 169.3 | 2.37× faster |
| cos | 3 elements | 362.9 | 153.4 | 2.37× faster |
| integer power | 1,024 elements, int64 | 2,426.0 | 1,025.0 | 2.37× faster |
| integer floor divide | 3 elements, int64 | 426.8 | 180.3 | 2.37× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 3,177.5 | 1,341.5 | 2.37× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,938.0 | 1,240.0 | 2.37× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 829.0 | 349.5 | 2.37× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,589.5 | 669.5 | 2.37× faster |
| right shift | 3 elements | 394.8 | 166.1 | 2.38× faster |
| Output reuse: multiply | 8 × 3, float64 | 753.3 | 316.8 | 2.38× faster |
| unique: return counts | 512 elements | 13,094.5 | 5,499.2 | 2.38× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 4,267.0 | 1,790.0 | 2.38× faster |
| sin | 3 elements | 364.0 | 152.6 | 2.39× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 5,258.5 | 2,204.0 | 2.39× faster |
| operator.divmod | 3 elements | 1,122.7 | 469.2 | 2.39× faster |
| shape | 1,024 elements | 202.7 | 84.7 | 2.39× faster |
| bitwise or | 3 elements | 392.9 | 164.0 | 2.40× faster |
| bitwise and | 3 elements | 392.7 | 163.6 | 2.40× faster |
| integer mod | 3 elements, int64 | 426.6 | 177.6 | 2.40× faster |
| integer remainder | 3 elements, int64 | 427.9 | 177.9 | 2.41× faster |
| bitwise xor | 3 elements | 397.2 | 165.1 | 2.41× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,324.5 | 550.0 | 2.41× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 1,493.7 | 620.0 | 2.41× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 17,257.0 | 7,144.5 | 2.42× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,548.5 | 640.5 | 2.42× faster |
| Output reuse: subtract | 8 × 3, float64 | 760.2 | 314.4 | 2.42× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 687.0 | 284.0 | 2.42× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 1,277.5 | 528.0 | 2.42× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 751.5 | 310.5 | 2.42× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,571.5 | 649.0 | 2.42× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 20,188.5 | 8,333.0 | 2.42× faster |
| ceil | 3 elements | 359.2 | 148.2 | 2.42× faster |
| result type | 3 elements | 184.0 | 75.9 | 2.42× faster |
| left shift | 3 elements | 399.8 | 164.8 | 2.43× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,788.5 | 1,149.0 | 2.43× faster |
| shape | 3 elements | 203.2 | 83.7 | 2.43× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 18,052.0 | 7,425.0 | 2.43× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,908.0 | 1,195.0 | 2.43× faster |
| less equal | 3 elements | 403.4 | 165.7 | 2.43× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,722.0 | 1,117.0 | 2.44× faster |
| transpose | 16 × 64 | 371.8 | 152.5 | 2.44× faster |
| Output reuse: tan | 8 × 3, float64 | 603.2 | 247.4 | 2.44× faster |
| less | 3 elements | 403.5 | 165.4 | 2.44× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 681.5 | 279.0 | 2.44× faster |
| transpose | 1 × 3 | 371.1 | 151.9 | 2.44× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 19,276.5 | 7,888.5 | 2.44× faster |
| not equal | 3 elements | 406.5 | 166.3 | 2.44× faster |
| floor | 3 elements | 362.5 | 148.1 | 2.45× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,492.0 | 1,425.0 | 2.45× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,894.5 | 1,180.5 | 2.45× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 27,180.5 | 11,080.5 | 2.45× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 915.0 | 373.0 | 2.45× faster |
| integer power | 3 elements, int64 | 406.7 | 165.7 | 2.45× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,282.0 | 522.0 | 2.46× faster |
| integer pow | 3 elements, int64 | 407.1 | 165.7 | 2.46× faster |
| greater equal | 3 elements | 403.9 | 164.3 | 2.46× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 27,261.5 | 11,073.5 | 2.46× faster |
| greater | 3 elements | 404.0 | 164.0 | 2.46× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 665.5 | 270.0 | 2.46× faster |
| equal | 3 elements | 407.2 | 165.2 | 2.46× faster |
| isscalar | 3 elements | 682.6 | 276.3 | 2.47× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,677.0 | 2,295.0 | 2.47× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 5,013.0 | 2,026.5 | 2.47× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,377.0 | 2,172.5 | 2.48× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,678.0 | 2,293.0 | 2.48× faster |
| Output reuse: tan | 512 × 3, float64 | 11,365.3 | 4,588.4 | 2.48× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 3,660.5 | 1,477.5 | 2.48× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 4,133.0 | 1,667.5 | 2.48× faster |
| nonzero | 3 elements | 517.8 | 208.9 | 2.48× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,275.0 | 514.0 | 2.48× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 681.0 | 274.5 | 2.48× faster |
| integer operator.power | 1,024 elements, int64 | 2,454.5 | 989.2 | 2.48× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,350.0 | 543.5 | 2.48× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,474.5 | 593.5 | 2.48× faster |
| Arguments: tobytes order | 8 × 3, float64 | 371.2 | 149.3 | 2.49× faster |
| integer equal | 3 elements, int64 | 410.1 | 164.9 | 2.49× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,866.0 | 1,554.5 | 2.49× faster |
| Output reuse: take | 512 × 3, float64 | 3,516.7 | 1,412.3 | 2.49× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,607.5 | 1,447.5 | 2.49× faster |
| Output reuse: sign | 8 × 3, float64 | 463.8 | 186.0 | 2.49× faster |
| Output reuse: sinh | 512 × 3, float64 | 21,102.3 | 8,461.3 | 2.49× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,274.5 | 511.0 | 2.49× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 18,967.0 | 7,603.0 | 2.49× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,116.0 | 447.0 | 2.50× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 18,994.0 | 7,593.0 | 2.50× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,188.0 | 474.5 | 2.50× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,813.0 | 1,522.5 | 2.50× faster |
| result type | 1,024 elements | 190.1 | 75.9 | 2.50× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,479.5 | 590.5 | 2.51× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,354.5 | 2,137.0 | 2.51× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,277.0 | 509.5 | 2.51× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 2,310.3 | 921.6 | 2.51× faster |
| copy | 1,024 elements | 658.1 | 262.3 | 2.51× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 914.8 | 364.6 | 2.51× faster |
| Output reuse: invert | 8 × 3, int64 | 419.8 | 167.3 | 2.51× faster |
| vstack | 1,024 elements | 2,441.8 | 973.1 | 2.51× faster |
| integer greater equal | 3 elements, int64 | 409.8 | 163.2 | 2.51× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 26,867.0 | 10,695.5 | 2.51× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 657.0 | 261.5 | 2.51× faster |
| integer less equal | 3 elements, int64 | 413.7 | 164.6 | 2.51× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 3,550.2 | 1,412.5 | 2.51× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,657.0 | 2,250.5 | 2.51× faster |
| Output reuse: cos | 8 × 3, float64 | 563.2 | 224.0 | 2.51× faster |
| integer greater | 3 elements, int64 | 409.5 | 162.8 | 2.52× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,779.0 | 1,501.5 | 2.52× faster |
| sin out | 8 elements | 485.8 | 193.0 | 2.52× faster |
| integer less | 3 elements, int64 | 412.6 | 163.9 | 2.52× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 17,867.0 | 7,091.5 | 2.52× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 706.0 | 280.0 | 2.52× faster |
| maximum | 3 elements | 405.6 | 160.8 | 2.52× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 18,165.0 | 7,196.5 | 2.52× faster |
| unravel index | 3 elements | 786.7 | 311.3 | 2.53× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 743.0 | 294.0 | 2.53× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,826.5 | 1,514.0 | 2.53× faster |
| reshape | 1,024 elements | 632.2 | 250.1 | 2.53× faster |
| Output reuse: signbit | 8 × 3, float64 | 439.1 | 173.7 | 2.53× faster |
| isscalar | 1,024 elements | 683.8 | 270.2 | 2.53× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,425.0 | 563.0 | 2.53× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 685.0 | 270.5 | 2.53× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,124.0 | 1,232.5 | 2.53× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 26,780.0 | 10,553.5 | 2.54× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 655.0 | 258.0 | 2.54× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,659.0 | 2,228.0 | 2.54× faster |
| logical and | 3 elements | 402.9 | 158.6 | 2.54× faster |
| operator.floordiv | 3 elements | 443.4 | 174.4 | 2.54× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 8,214.0 | 3,228.5 | 2.54× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,187.0 | 2,038.5 | 2.54× faster |
| minimum | 3 elements | 408.1 | 160.3 | 2.55× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,464.0 | 575.0 | 2.55× faster |
| Arguments: stack dtype | 8 × 3, float64 | 2,140.6 | 839.9 | 2.55× faster |
| integer add | 3 elements, int64 | 389.6 | 152.7 | 2.55× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 903.5 | 354.0 | 2.55× faster |
| interp.unordered | 3 elements | 798.7 | 312.9 | 2.55× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,007.0 | 1,177.0 | 2.55× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 751.5 | 294.0 | 2.56× faster |
| integer multiply | 3 elements, int64 | 388.6 | 152.0 | 2.56× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 2,546.7 | 995.6 | 2.56× faster |
| integer operator.remainder | 3 elements, int64 | 435.5 | 170.2 | 2.56× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 581.2 | 227.1 | 2.56× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 8,559.0 | 3,342.0 | 2.56× faster |
| Output reuse: right shift | 8 × 3, int64 | 822.8 | 321.2 | 2.56× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,450.0 | 566.0 | 2.56× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,792.5 | 2,255.5 | 2.57× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,553.0 | 604.0 | 2.57× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,312.0 | 510.0 | 2.57× faster |
| integer subtract | 3 elements, int64 | 388.2 | 150.9 | 2.57× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,285.5 | 499.5 | 2.57× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,289.5 | 501.0 | 2.57× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,027.0 | 1,176.0 | 2.57× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,486.5 | 577.5 | 2.57× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 1,282.5 | 497.5 | 2.58× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,347.5 | 522.5 | 2.58× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,491.0 | 578.0 | 2.58× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,312.5 | 2,056.5 | 2.58× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,312.5 | 507.5 | 2.59× faster |
| interp | 3 elements | 795.3 | 307.3 | 2.59× faster |
| Output reuse: left shift | 8 × 3, int64 | 816.3 | 315.4 | 2.59× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 25,063.0 | 9,677.5 | 2.59× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,561.5 | 602.0 | 2.59× faster |
| Output reuse: isnan | 8 × 3, float64 | 456.6 | 175.9 | 2.60× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,741.5 | 1,826.5 | 2.60× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,468.5 | 565.0 | 2.60× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,234.0 | 2,009.5 | 2.60× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,526.5 | 586.0 | 2.60× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,499.0 | 575.0 | 2.61× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,530.5 | 587.0 | 2.61× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,144.5 | 1,206.0 | 2.61× faster |
| Array protocol: reversed | 1,024 int64 elements | 26,465.2 | 10,133.5 | 2.61× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 5,535.0 | 2,119.0 | 2.61× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,243.0 | 475.5 | 2.61× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,514.0 | 579.0 | 2.61× faster |
| Output reuse: isinf | 8 × 3, float64 | 460.5 | 176.1 | 2.61× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,364.0 | 2,050.5 | 2.62× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,623.0 | 620.0 | 2.62× faster |
| sin out | 512 elements | 4,077.2 | 1,557.3 | 2.62× faster |
| Output reuse: sqrt | 8 × 3, float64 | 448.5 | 171.2 | 2.62× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 20,130.5 | 7,681.5 | 2.62× faster |
| Output reuse: negative | 8 × 3, float64 | 452.9 | 172.7 | 2.62× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,495.5 | 570.0 | 2.62× faster |
| Output reuse: isfinite | 8 × 3, float64 | 476.2 | 181.5 | 2.62× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,622.5 | 617.5 | 2.63× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 2,363.5 | 897.5 | 2.63× faster |
| integer not equal | 3 elements, int64 | 432.7 | 164.2 | 2.64× faster |
| Output reuse: abs | 8 × 3, float64 | 455.6 | 172.8 | 2.64× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 5,526.5 | 2,095.5 | 2.64× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,482.5 | 561.5 | 2.64× faster |
| sqrt out | 8 elements | 436.7 | 165.3 | 2.64× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,523.5 | 1,711.5 | 2.64× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 1,085.0 | 410.5 | 2.64× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,360.0 | 514.5 | 2.64× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 4,141.5 | 1,565.5 | 2.65× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 1,284.5 | 485.0 | 2.65× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,583.0 | 597.5 | 2.65× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 731.5 | 276.0 | 2.65× faster |
| integer operator.power | 3 elements, int64 | 416.4 | 157.1 | 2.65× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,480.5 | 557.5 | 2.66× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,468.5 | 552.5 | 2.66× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,510.0 | 568.0 | 2.66× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,714.0 | 1,772.5 | 2.66× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,732.5 | 1,778.5 | 2.66× faster |
| integer positive | 3 elements, int64 | 351.1 | 131.8 | 2.66× faster |
| unique with inverse indices | 512 elements, float64, reversed | 30,453.5 | 11,420.5 | 2.67× faster |
| Output reuse: vecdot | 8 × 3, float64 | 1,009.3 | 377.9 | 2.67× faster |
| invert | 3 elements | 352.9 | 132.1 | 2.67× faster |
| count nonzero | 3 elements | 268.8 | 100.6 | 2.67× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,534.5 | 574.0 | 2.67× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,420.3 | 531.2 | 2.67× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 25,288.5 | 9,453.5 | 2.68× faster |
| random.rand | 3 elements | 535.4 | 199.9 | 2.68× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 1,296.5 | 484.0 | 2.68× faster |
| Output reuse: positive | 8 × 3, float64 | 455.7 | 170.1 | 2.68× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 4,340.5 | 1,619.5 | 2.68× faster |
| positive | 3 elements | 355.4 | 132.3 | 2.69× faster |
| Output reuse: sin | 8 × 3, float64 | 605.2 | 225.2 | 2.69× faster |
| bitwise invert | 3 elements | 352.9 | 131.3 | 2.69× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 5,672.5 | 2,109.0 | 2.69× faster |
| bitwise not | 3 elements | 352.9 | 131.2 | 2.69× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 24,766.0 | 9,207.0 | 2.69× faster |
| arcsinh | 1,024 elements | 17,012.6 | 6,323.7 | 2.69× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,534.5 | 1,685.0 | 2.69× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,383.5 | 514.0 | 2.69× faster |
| divmod | 3 elements | 1,032.3 | 383.4 | 2.69× faster |
| sign | 3 elements | 364.9 | 135.4 | 2.69× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 24,640.0 | 9,141.0 | 2.70× faster |
| integer negative | 3 elements, int64 | 357.4 | 132.5 | 2.70× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,546.5 | 1,685.0 | 2.70× faster |
| Output reuse: fabs | 8 × 3, float64 | 456.1 | 169.0 | 2.70× faster |
| operator.right shift | 3 elements | 427.5 | 158.4 | 2.70× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,554.5 | 575.5 | 2.70× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 2,102.0 | 778.0 | 2.70× faster |
| dot | 1,024 elements | 644.2 | 237.9 | 2.71× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,369.0 | 1,244.0 | 2.71× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 3,834.0 | 1,415.0 | 2.71× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 5,729.0 | 2,111.5 | 2.71× faster |
| round.decimals | 3 elements | 2,289.4 | 842.9 | 2.72× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,547.5 | 569.5 | 2.72× faster |
| fliplr | 1,024 elements | 345.5 | 127.1 | 2.72× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 4,439.5 | 1,633.0 | 2.72× faster |
| integer operator.bitwise or | 3 elements, int64 | 428.2 | 157.5 | 2.72× faster |
| integer operator.bitwise and | 3 elements, int64 | 428.8 | 157.7 | 2.72× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,217.0 | 1,182.0 | 2.72× faster |
| around.decimals | 3 elements | 2,278.1 | 836.9 | 2.72× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,595.0 | 1,688.0 | 2.72× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,328.5 | 1,222.5 | 2.72× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 4,433.0 | 1,627.0 | 2.72× faster |
| integer operator.equal | 3 elements, int64 | 433.8 | 158.7 | 2.73× faster |
| Output reuse: hypot | 8 × 3, float64 | 903.4 | 330.3 | 2.74× faster |
| integer abs | 3 elements, int64 | 350.4 | 128.1 | 2.74× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 1,109.5 | 405.5 | 2.74× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,222.0 | 2,272.0 | 2.74× faster |
| Output reuse: isposinf | 512 × 3, float64 | 2,912.4 | 1,063.1 | 2.74× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,218.0 | 1,173.5 | 2.74× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,557.0 | 567.5 | 2.74× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,523.0 | 555.0 | 2.74× faster |
| Output reuse: round | 8 × 3, float64 | 1,080.9 | 393.8 | 2.74× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,424.5 | 2,340.5 | 2.74× faster |
| 3D vector component-wise division | pre-existing rows | 456.9 | 166.3 | 2.75× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,814.5 | 1,388.0 | 2.75× faster |
| integer operator.less | 3 elements, int64 | 436.9 | 158.8 | 2.75× faster |
| integer operator.greater equal | 3 elements, int64 | 435.4 | 158.2 | 2.75× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,915.0 | 2,147.5 | 2.75× faster |
| 2D vector component-wise division | pre-existing rows | 454.3 | 164.7 | 2.76× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,621.5 | 1,674.5 | 2.76× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,633.0 | 1,678.0 | 2.76× faster |
| integer operator.greater | 3 elements, int64 | 438.1 | 158.5 | 2.76× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,309.5 | 2,276.5 | 2.77× faster |
| tan | 1,024 elements | 8,098.8 | 2,920.5 | 2.77× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 415.5 | 149.7 | 2.78× faster |
| integer maximum | 3 elements, int64 | 399.9 | 144.0 | 2.78× faster |
| diff | 1,024 elements | 2,316.1 | 834.0 | 2.78× faster |
| operator.left shift | 3 elements | 436.9 | 157.3 | 2.78× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 28,310.5 | 10,176.5 | 2.78× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,433.0 | 1,593.0 | 2.78× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,908.0 | 1,403.5 | 2.78× faster |
| integer operator.less equal | 3 elements, int64 | 444.2 | 159.4 | 2.79× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 4,653.0 | 1,669.0 | 2.79× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 2,024.0 | 725.5 | 2.79× faster |
| logical not | 3 elements | 369.2 | 132.3 | 2.79× faster |
| frombuffer.offset | 3 elements | 495.8 | 177.4 | 2.79× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 4,463.5 | 1,597.0 | 2.79× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,422.0 | 2,297.5 | 2.80× faster |
| fliplr | 3 elements | 344.0 | 123.0 | 2.80× faster |
| reshape | 3 elements | 646.1 | 230.9 | 2.80× faster |
| sort | 3 elements, non-monotonic | 785.0 | 280.5 | 2.80× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,487.5 | 531.5 | 2.80× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,898.5 | 1,391.0 | 2.80× faster |
| frombuffer.offset | 1,024 elements | 500.6 | 178.5 | 2.80× faster |
| integer absolute | 3 elements, int64 | 360.7 | 128.5 | 2.81× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,898.5 | 1,387.5 | 2.81× faster |
| broadcast arrays | 1,024 elements | 1,095.4 | 389.5 | 2.81× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 4,732.0 | 1,678.5 | 2.82× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 19,779.0 | 7,013.0 | 2.82× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 4,341.0 | 1,539.0 | 2.82× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,980.5 | 2,117.0 | 2.82× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,448.5 | 1,571.0 | 2.83× faster |
| linspace: dtype=int64 | 512 samples | 7,954.3 | 2,807.4 | 2.83× faster |
| broadcast arrays | 3 elements | 1,102.5 | 388.2 | 2.84× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,534.5 | 540.0 | 2.84× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 3,939.0 | 1,385.5 | 2.84× faster |
| sqrt | 3 elements | 348.9 | 122.6 | 2.85× faster |
| column stack | 3 elements | 1,613.8 | 567.0 | 2.85× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,563.0 | 548.5 | 2.85× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 3,889.0 | 1,364.5 | 2.85× faster |
| integer operator.not equal | 3 elements, int64 | 454.5 | 159.1 | 2.86× faster |
| isposinf | 1,024 elements | 2,187.5 | 765.6 | 2.86× faster |
| matmul | 1,024 elements | 973.2 | 340.4 | 2.86× faster |
| Arguments: index range | 512 × 3, float64 | 27,000.6 | 9,430.5 | 2.86× faster |
| array equiv | 3 elements | 1,474.8 | 515.1 | 2.86× faster |
| integer operator.multiply | 3 elements, int64 | 422.0 | 147.1 | 2.87× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,290.5 | 1,495.0 | 2.87× faster |
| vstack | 3 elements | 1,765.0 | 614.6 | 2.87× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 21,179.5 | 7,363.5 | 2.88× faster |
| absolute | 3 elements | 362.8 | 126.1 | 2.88× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 565.6 | 196.0 | 2.89× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 26,535.7 | 9,188.2 | 2.89× faster |
| Array protocol: iter | 1,024 int64 elements | 28,559.6 | 9,880.1 | 2.89× faster |
| integer minimum | 3 elements, int64 | 414.0 | 143.1 | 2.89× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,547.0 | 1,571.5 | 2.89× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 7,789.0 | 2,690.5 | 2.90× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,593.5 | 550.0 | 2.90× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 21,744.5 | 7,499.5 | 2.90× faster |
| abs | 3 elements | 362.1 | 124.6 | 2.91× faster |
| 3D vector absolute value | pre-existing rows | 362.1 | 123.8 | 2.92× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,587.0 | 1,568.0 | 2.93× faster |
| Output reuse: sin | 512 × 3, float64 | 10,453.1 | 3,570.0 | 2.93× faster |
| arccos | 1,024 elements | 6,416.9 | 2,190.3 | 2.93× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 7,828.5 | 2,664.5 | 2.94× faster |
| 2D vector absolute value | pre-existing rows | 362.1 | 123.1 | 2.94× faster |
| diag | 3 elements | 1,041.2 | 353.9 | 2.94× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 4,007.0 | 1,356.0 | 2.96× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 21,161.5 | 7,150.0 | 2.96× faster |
| variable-count repeat | 512 elements, int64, reversed | 15,688.5 | 5,299.5 | 2.96× faster |
| squared length | 1,024 elements | 681.1 | 229.7 | 2.97× faster |
| Output reuse: cos | 512 × 3, float64 | 10,731.7 | 3,615.8 | 2.97× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 916.5 | 308.5 | 2.97× faster |
| variable-count repeat | 512 elements, int64, contiguous | 15,110.5 | 5,082.0 | 2.97× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 13,807.5 | 4,643.0 | 2.97× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,514.5 | 508.0 | 2.98× faster |
| integer operator.subtract | 3 elements, int64 | 438.3 | 146.8 | 2.99× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,635.5 | 547.0 | 2.99× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 21,795.0 | 7,283.5 | 2.99× faster |
| integer divide | 3 elements, int64 | 878.3 | 293.4 | 2.99× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,584.0 | 529.0 | 2.99× faster |
| argmin | 1,024 elements | 1,103.0 | 367.3 | 3.00× faster |
| operator.xor | 3 elements | 473.6 | 157.7 | 3.00× faster |
| integer operator.positive | 3 elements, int64 | 375.9 | 125.1 | 3.00× faster |
| negative | 3 elements | 369.1 | 122.8 | 3.01× faster |
| diag | 32 elements | 1,378.3 | 458.5 | 3.01× faster |
| ptp | 1,024 elements | 2,377.1 | 789.9 | 3.01× faster |
| 2D vector unary plus | pre-existing rows | 378.9 | 125.7 | 3.01× faster |
| 3D vector unary plus | pre-existing rows | 377.6 | 125.2 | 3.02× faster |
| Arguments: stack axis | 8 × 3, float64 | 2,202.1 | 729.6 | 3.02× faster |
| inner | 1,024 elements | 890.8 | 294.6 | 3.02× faster |
| integer operator.invert | 3 elements, int64 | 377.0 | 124.6 | 3.03× faster |
| Arguments: reshape copy | 8 × 3, float64 | 1,041.5 | 344.2 | 3.03× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,578.9 | 520.2 | 3.04× faster |
| integer operator.negative | 3 elements, int64 | 380.9 | 124.9 | 3.05× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,445.9 | 474.0 | 3.05× faster |
| integer operator.add | 3 elements, int64 | 441.6 | 144.7 | 3.05× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,682.5 | 550.0 | 3.06× faster |
| variable-count repeat | 512 elements, float64, reversed | 15,533.0 | 5,077.5 | 3.06× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,504.4 | 491.3 | 3.06× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,514.0 | 1,473.5 | 3.06× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 8,139.0 | 2,655.5 | 3.06× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,493.0 | 487.0 | 3.07× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 2,125.7 | 693.2 | 3.07× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,572.0 | 512.5 | 3.07× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,768.0 | 1,227.5 | 3.07× faster |
| integer true divide | 3 elements, int64 | 901.3 | 293.5 | 3.07× faster |
| integer positive | 1,024 elements, int64 | 597.6 | 194.4 | 3.07× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,769.0 | 2,201.0 | 3.08× faster |
| integer operator.absolute | 3 elements, int64 | 374.0 | 121.6 | 3.08× faster |
| bool | scalar 1,024 | 256.1 | 83.2 | 3.08× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,539.5 | 500.0 | 3.08× faster |
| bool | scalar 3 | 256.4 | 83.0 | 3.09× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 2,287.0 | 740.3 | 3.09× faster |
| eye | 2 × 2 | 1,031.4 | 333.4 | 3.09× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,511.5 | 488.5 | 3.09× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,525.5 | 493.0 | 3.09× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,546.5 | 499.5 | 3.10× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,692.5 | 1,191.5 | 3.10× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,858.5 | 1,245.0 | 3.10× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 4,319.5 | 1,393.0 | 3.10× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 2,154.3 | 694.7 | 3.10× faster |
| Arguments: diff order axis | 512 × 3, float64 | 9,901.4 | 3,189.0 | 3.10× faster |
| stack | 1,024 elements | 2,497.6 | 803.3 | 3.11× faster |
| flatnonzero | 3 elements | 926.6 | 297.7 | 3.11× faster |
| sin | 1,024 elements | 6,835.2 | 2,191.0 | 3.12× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,814.5 | 1,542.5 | 3.12× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 13,440.5 | 4,302.5 | 3.12× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,629.5 | 521.5 | 3.12× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,989.5 | 2,235.0 | 3.13× faster |
| variable-count repeat | 512 elements, float64, contiguous | 15,073.5 | 4,819.5 | 3.13× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,698.0 | 542.0 | 3.13× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,943.5 | 1,258.5 | 3.13× faster |
| Array method: prod | 3 elements | 654.9 | 209.0 | 3.13× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,632.5 | 519.5 | 3.14× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,681.5 | 533.5 | 3.15× faster |
| operator.matmul | 1,024 elements | 954.4 | 302.7 | 3.15× faster |
| array equal | 3 elements | 1,274.9 | 403.0 | 3.16× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,912.0 | 1,550.0 | 3.17× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 14,036.5 | 4,428.0 | 3.17× faster |
| Output reuse: ptp | 8 × 3, float64 | 3,249.0 | 1,021.0 | 3.18× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,647.5 | 517.5 | 3.18× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,650.5 | 517.5 | 3.19× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,033.5 | 1,264.5 | 3.19× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,063.5 | 1,270.5 | 3.20× faster |
| Output reuse: stack | 8 × 3, float64 | 2,229.8 | 696.5 | 3.20× faster |
| in-place right shift | 1,024 elements | 1,599.5 | 499.5 | 3.20× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,573.5 | 1,427.0 | 3.20× faster |
| trace | 32 × 32 | 1,002.9 | 312.9 | 3.21× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,642.5 | 511.5 | 3.21× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,931.0 | 600.9 | 3.21× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,934.0 | 1,223.5 | 3.22× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,663.5 | 516.5 | 3.22× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,639.5 | 509.0 | 3.22× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 1,340.9 | 415.9 | 3.22× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,464.9 | 453.9 | 3.23× faster |
| integer operator.true divide | 3 elements, int64 | 917.6 | 284.1 | 3.23× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,514.5 | 1,396.0 | 3.23× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,542.0 | 475.0 | 3.25× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,638.5 | 504.5 | 3.25× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,532.5 | 471.0 | 3.25× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,688.0 | 518.0 | 3.26× faster |
| distance | 1,024 elements | 2,455.1 | 752.1 | 3.26× faster |
| nanmax | 1,024 elements, finite/NaN | 2,839.8 | 869.6 | 3.27× faster |
| Arguments: searchsorted right | 512 elements | 981.8 | 300.6 | 3.27× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 962.5 | 294.0 | 3.27× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,576.5 | 480.0 | 3.28× faster |
| vector norm: ord=0, axis=0 | 512 elements | 3,787.5 | 1,152.1 | 3.29× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,713.5 | 521.0 | 3.29× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,629.5 | 494.5 | 3.30× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,858.5 | 1,166.0 | 3.31× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,594.0 | 1,386.0 | 3.31× faster |
| all | 1,024 elements | 2,093.1 | 630.6 | 3.32× faster |
| cumsum | 1,024 elements | 3,884.5 | 1,168.5 | 3.32× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,634.0 | 491.0 | 3.33× faster |
| full | 1,024 elements | 987.3 | 296.5 | 3.33× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 378.5 | 113.5 | 3.33× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,508.2 | 451.9 | 3.34× faster |
| 2D vector negation | pre-existing rows | 389.2 | 116.0 | 3.36× faster |
| diff | 3 elements | 1,739.0 | 516.6 | 3.37× faster |
| Array method: any | 3 elements | 1,104.0 | 327.9 | 3.37× faster |
| trace | 1 × 3 | 988.8 | 293.6 | 3.37× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 2,136.3 | 634.0 | 3.37× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,722.0 | 1,400.5 | 3.37× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,952.4 | 579.0 | 3.37× faster |
| full like | 1,024 elements | 1,148.7 | 340.6 | 3.37× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 1,644.5 | 487.0 | 3.38× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,516.0 | 447.5 | 3.39× faster |
| Array method: sum | 1,024 elements | 839.5 | 246.8 | 3.40× faster |
| Array protocol: contains | 1,024 int64 elements | 1,941.5 | 570.1 | 3.41× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,532.0 | 1,330.5 | 3.41× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,635.5 | 480.0 | 3.41× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,759.0 | 1,395.5 | 3.41× faster |
| moveaxis | 1 × 3 | 2,152.0 | 630.5 | 3.41× faster |
| moveaxis | 16 × 64 | 2,155.3 | 631.4 | 3.41× faster |
| sum method: out | 8 × 4 × 3, float64 | 1,846.9 | 539.9 | 3.42× faster |
| nanmin | 1,024 elements, finite/NaN | 2,739.6 | 799.6 | 3.43× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,768.0 | 1,391.0 | 3.43× faster |
| integer operator.positive | 1,024 elements, int64 | 648.1 | 189.0 | 3.43× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,790.0 | 1,394.5 | 3.43× faster |
| 3D vector negation | pre-existing rows | 396.0 | 115.2 | 3.44× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,213.5 | 353.0 | 3.44× faster |
| linspace: endpoint=False | 512 samples | 5,291.1 | 1,538.7 | 3.44× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,759.0 | 1,380.5 | 3.45× faster |
| Output reuse: argmin | 8 × 3, float64 | 907.5 | 263.0 | 3.45× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,779.5 | 1,383.0 | 3.46× faster |
| rollaxis | 1 × 3 | 612.4 | 177.1 | 3.46× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 6,264.0 | 1,810.0 | 3.46× faster |
| cos | 1,024 elements | 7,604.6 | 2,193.6 | 3.47× faster |
| eye | 32 × 32 | 1,470.8 | 424.2 | 3.47× faster |
| Output reuse: argmax | 8 × 3, float64 | 899.8 | 259.4 | 3.47× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,414.5 | 407.5 | 3.47× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,587.0 | 457.0 | 3.47× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 6,215.5 | 1,789.0 | 3.47× faster |
| rollaxis | 16 × 64 | 614.9 | 176.8 | 3.48× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,484.0 | 426.5 | 3.48× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,854.0 | 1,682.0 | 3.48× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,864.0 | 1,682.0 | 3.49× faster |
| Output reuse: maximum | 8 × 3, float64 | 763.5 | 218.8 | 3.49× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,631.0 | 467.0 | 3.49× faster |
| where(condition): 2d | 512 × 2 | 5,507.1 | 1,575.7 | 3.50× faster |
| ix  | 1,024 elements | 1,880.3 | 537.9 | 3.50× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 7,420.4 | 2,119.2 | 3.50× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 755.5 | 215.7 | 3.50× faster |
| Output reuse: fmin | 8 × 3, float64 | 756.1 | 215.8 | 3.50× faster |
| Output reuse: minimum | 8 × 3, float64 | 766.8 | 218.8 | 3.50× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 6,151.0 | 1,754.9 | 3.51× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 3,763.0 | 1,073.3 | 3.51× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,921.0 | 1,688.0 | 3.51× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,554.0 | 443.0 | 3.51× faster |
| take | 3 elements | 878.9 | 250.1 | 3.51× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,505.5 | 427.5 | 3.52× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,923.0 | 1,681.5 | 3.52× faster |
| in-place bitwise or | 1,024 elements | 1,411.5 | 400.0 | 3.53× faster |
| Arguments: unique equal nan | 512 elements | 11,715.2 | 3,319.5 | 3.53× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,466.5 | 415.5 | 3.53× faster |
| Arguments: clip aliases | 512 × 3, float64 | 3,235.2 | 916.0 | 3.53× faster |
| Arguments: clip bounds | 512 × 3, float64 | 2,854.3 | 807.8 | 3.53× faster |
| linspace: dtype=bool | 512 samples | 7,070.1 | 1,989.7 | 3.55× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 927.5 | 261.0 | 3.55× faster |
| Output reuse: copysign | 512 × 3, float64 | 1,972.8 | 554.5 | 3.56× faster |
| int64 | scalar 1,024 | 290.8 | 81.6 | 3.56× faster |
| hstack | 1,024 elements | 1,860.9 | 522.1 | 3.56× faster |
| intp | scalar 3 | 291.0 | 81.6 | 3.57× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 13,711.0 | 3,844.0 | 3.57× faster |
| int64 | scalar 3 | 291.3 | 81.6 | 3.57× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 13,133.5 | 3,676.0 | 3.57× faster |
| Array method: min | 3 elements | 587.9 | 164.5 | 3.57× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 12,862.5 | 3,597.5 | 3.58× faster |
| in-place floor divide | 3 elements | 1,200.5 | 335.5 | 3.58× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,756.0 | 1,606.0 | 3.58× faster |
| Array method: max | 3 elements | 586.2 | 163.3 | 3.59× faster |
| intp | scalar 1,024 | 291.1 | 81.0 | 3.59× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 3,254.4 | 903.9 | 3.60× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 13,944.0 | 3,872.0 | 3.60× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 3,863.7 | 1,072.6 | 3.60× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,581.5 | 439.0 | 3.60× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 13,629.0 | 3,782.0 | 3.60× faster |
| in-place bitwise xor | 1,024 elements | 1,450.5 | 401.5 | 3.61× faster |
| Output reuse: clip | 8 × 3, float64 | 2,123.3 | 587.4 | 3.61× faster |
| ix  | 3 elements | 1,886.3 | 520.7 | 3.62× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,551.0 | 427.0 | 3.63× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,514.0 | 1,242.5 | 3.63× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 13,907.5 | 3,819.5 | 3.64× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 12,873.5 | 3,532.5 | 3.64× faster |
| Output reuse: fmax | 8 × 3, float64 | 745.1 | 203.8 | 3.66× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,190.5 | 325.5 | 3.66× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,807.0 | 1,587.5 | 3.66× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 3,244.7 | 886.3 | 3.66× faster |
| linspace: dtype=float64 | 512 samples | 6,328.0 | 1,718.8 | 3.68× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,547.0 | 420.0 | 3.68× faster |
| Output reuse: positive | 512 × 3, float64 | 1,086.9 | 294.8 | 3.69× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,233.5 | 334.5 | 3.69× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 750.6 | 203.3 | 3.69× faster |
| cross | 1,024 × 3 | 23,842.2 | 6,441.7 | 3.70× faster |
| Output reuse: degrees | 512 × 3, float64 | 2,484.9 | 670.8 | 3.70× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 13,100.5 | 3,536.0 | 3.70× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,748.0 | 1,280.0 | 3.71× faster |
| in-place mod | 3 elements | 1,218.5 | 328.0 | 3.71× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 3,259.2 | 874.9 | 3.73× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,300.5 | 349.0 | 3.73× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 13,048.0 | 3,490.5 | 3.74× faster |
| ravel multi index | 3 elements | 973.4 | 260.2 | 3.74× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,575.0 | 421.0 | 3.74× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 12,208.0 | 3,255.0 | 3.75× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 776.6 | 207.0 | 3.75× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,029.0 | 1,073.5 | 3.75× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 13,216.5 | 3,518.5 | 3.76× faster |
| argwhere | 1,024 elements | 5,115.2 | 1,361.7 | 3.76× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 12,184.5 | 3,237.5 | 3.76× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 4,851.0 | 1,288.5 | 3.76× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,560.5 | 1,208.0 | 3.78× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 2,138.0 | 566.0 | 3.78× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 12,400.0 | 3,282.0 | 3.78× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 12,968.5 | 3,425.5 | 3.79× faster |
| identity | 2 × 2 | 1,433.5 | 377.9 | 3.79× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 13,385.0 | 3,526.5 | 3.80× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,648.5 | 434.0 | 3.80× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 14,744.5 | 3,872.0 | 3.81× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 12,343.5 | 3,240.0 | 3.81× faster |
| stack | 3 elements | 1,843.1 | 482.8 | 3.82× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,895.5 | 1,020.0 | 3.82× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 14,893.0 | 3,898.0 | 3.82× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,395.0 | 624.5 | 3.84× faster |
| Array protocol: iter | 3 int64 elements | 570.4 | 148.7 | 3.84× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 12,837.5 | 3,345.0 | 3.84× faster |
| Arguments: index range | 8 × 3, float64 | 2,303.5 | 599.9 | 3.84× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 4,015.5 | 1,045.5 | 3.84× faster |
| Output reuse: copysign | 8 × 3, float64 | 722.6 | 187.9 | 3.85× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,153.0 | 559.5 | 3.85× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,185.0 | 1,087.0 | 3.85× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,326.0 | 604.0 | 3.85× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 14,583.0 | 3,786.5 | 3.85× faster |
| Output reuse: sum | 512 × 3, float64 | 8,929.5 | 2,316.1 | 3.86× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 12,566.5 | 3,257.0 | 3.86× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,574.5 | 1,444.5 | 3.86× faster |
| outer | 1,024 elements | 11,970.3 | 3,099.6 | 3.86× faster |
| Output reuse: not equal | 8 × 3, float64 | 741.8 | 192.0 | 3.86× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 3,943.0 | 1,019.7 | 3.87× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,659.5 | 1,204.0 | 3.87× faster |
| Output reuse: equal | 8 × 3, float64 | 734.0 | 189.5 | 3.87× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,194.5 | 308.0 | 3.88× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 2,007.3 | 517.3 | 3.88× faster |
| meshgrid | two 32-element vectors | 11,519.6 | 2,964.5 | 3.89× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 5,079.5 | 1,305.5 | 3.89× faster |
| Output reuse: less | 8 × 3, float64 | 727.2 | 186.8 | 3.89× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,008.0 | 515.5 | 3.90× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 27,852.0 | 7,143.5 | 3.90× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 14,813.5 | 3,797.0 | 3.90× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,272.0 | 580.5 | 3.91× faster |
| Output reuse: greater | 8 × 3, float64 | 734.6 | 187.6 | 3.92× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,645.5 | 418.5 | 3.93× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,599.5 | 406.5 | 3.93× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,365.5 | 600.5 | 3.94× faster |
| expand dims | 3 elements | 1,280.3 | 324.9 | 3.94× faster |
| Output reuse: greater equal | 8 × 3, float64 | 727.2 | 184.3 | 3.95× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 2,820.0 | 714.5 | 3.95× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,150.0 | 544.5 | 3.95× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,349.5 | 595.0 | 3.95× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 6,779.4 | 1,715.4 | 3.95× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,747.0 | 1,449.5 | 3.96× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,296.0 | 578.0 | 3.97× faster |
| Arguments: searchsorted right | 8 elements | 952.8 | 239.8 | 3.97× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 6,993.0 | 1,757.5 | 3.98× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,445.5 | 614.0 | 3.98× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,633.5 | 1,411.5 | 3.99× faster |
| expand dims | 1,024 elements | 1,296.1 | 324.6 | 3.99× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,288.0 | 572.5 | 4.00× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 28,452.0 | 7,102.5 | 4.01× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,265.5 | 565.5 | 4.01× faster |
| in-place left shift | 1,024 elements | 1,379.5 | 344.0 | 4.01× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,314.5 | 577.0 | 4.01× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,114.5 | 1,273.5 | 4.02× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,298.0 | 572.0 | 4.02× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 14,104.0 | 3,510.0 | 4.02× faster |
| Output reuse: less equal | 8 × 3, float64 | 759.0 | 188.6 | 4.02× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,276.0 | 565.0 | 4.03× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,208.0 | 547.0 | 4.04× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 13,990.0 | 3,465.0 | 4.04× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 4,049.1 | 1,002.8 | 4.04× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,681.5 | 1,406.5 | 4.04× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 2,185.5 | 540.5 | 4.04× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,549.5 | 383.0 | 4.05× faster |
| 2D vector addition | indexed row, tuple as left operand | 969.8 | 239.4 | 4.05× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 14,069.0 | 3,472.0 | 4.05× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,358.0 | 581.0 | 4.06× faster |
| broadcast shapes | 3 elements | 1,114.2 | 274.5 | 4.06× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,357.5 | 580.5 | 4.06× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 14,164.5 | 3,483.5 | 4.07× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,287.0 | 561.0 | 4.08× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,363.5 | 579.5 | 4.08× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,096.5 | 513.5 | 4.08× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,336.0 | 572.0 | 4.08× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 2,211.5 | 541.5 | 4.08× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,253.0 | 551.0 | 4.09× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,249.0 | 549.5 | 4.09× faster |
| rad2deg | 1,024 elements | 1,792.0 | 437.0 | 4.10× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 2,460.0 | 599.5 | 4.10× faster |
| degrees | 1,024 elements | 1,786.2 | 435.2 | 4.10× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,321.0 | 565.5 | 4.10× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,321.0 | 565.5 | 4.10× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,369.5 | 577.0 | 4.11× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 12,167.0 | 2,961.5 | 4.11× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,278.5 | 554.0 | 4.11× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 28,671.7 | 6,965.7 | 4.12× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,170.0 | 526.5 | 4.12× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,264.5 | 549.0 | 4.12× faster |
| broadcast shapes | 1,024 elements | 1,127.3 | 273.1 | 4.13× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,319.5 | 560.5 | 4.14× faster |
| linspace: retstep=True | 512 samples | 5,921.7 | 1,429.8 | 4.14× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,322.0 | 559.0 | 4.15× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 953.1 | 229.1 | 4.16× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 9,830.4 | 2,362.3 | 4.16× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 1,149.4 | 276.2 | 4.16× faster |
| Arguments: ones like shape | 8 × 3, float64 | 1,154.9 | 277.5 | 4.16× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 9,906.4 | 2,376.7 | 4.17× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,275.0 | 545.5 | 4.17× faster |
| 3D vector addition | indexed row, tuple as left operand | 994.5 | 238.4 | 4.17× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,113.0 | 1,225.5 | 4.17× faster |
| full like | 3 elements | 891.2 | 213.4 | 4.18× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 6,590.5 | 1,578.0 | 4.18× faster |
| Arguments: full like shape | 8 × 3, float64 | 1,168.0 | 279.6 | 4.18× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 2,542.0 | 607.5 | 4.18× faster |
| full | 3 elements | 702.0 | 167.7 | 4.19× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,286.5 | 545.5 | 4.19× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,353.0 | 561.0 | 4.19× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,393.5 | 570.0 | 4.20× faster |
| broadcast to | 3 elements | 2,102.2 | 500.5 | 4.20× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,286.0 | 544.0 | 4.20× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 12,085.0 | 2,875.5 | 4.20× faster |
| broadcast to | 1,024 elements | 2,117.0 | 503.3 | 4.21× faster |
| ones | 1,024 elements | 1,068.2 | 253.4 | 4.22× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,309.0 | 310.5 | 4.22× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,299.5 | 545.0 | 4.22× faster |
| Arguments: index tuple | 512 × 3, float64 | 1,711.4 | 405.1 | 4.22× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 965.3 | 228.0 | 4.23× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 937.3 | 221.3 | 4.24× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,210.5 | 521.5 | 4.24× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,251.0 | 531.0 | 4.24× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,283.0 | 538.5 | 4.24× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,302.5 | 307.0 | 4.24× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,993.5 | 468.5 | 4.26× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,457.5 | 577.5 | 4.26× faster |
| Arguments: prod dtype | 8 × 3, float64 | 2,247.5 | 528.0 | 4.26× faster |
| identity | 32 × 32 | 1,909.2 | 447.8 | 4.26× faster |
| Output reuse: cumprod | 512 × 3, float64 | 8,967.2 | 2,098.3 | 4.27× faster |
| 2D vector addition | indexed row, tuple as right operand | 948.1 | 221.7 | 4.28× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,359.5 | 551.5 | 4.28× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 13,535.5 | 3,162.4 | 4.28× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,269.5 | 530.0 | 4.28× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,375.0 | 554.5 | 4.28× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,225.5 | 519.5 | 4.28× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 983.8 | 228.7 | 4.30× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,132.5 | 495.5 | 4.30× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,451.0 | 569.5 | 4.30× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,271.0 | 527.5 | 4.31× faster |
| repeat | 3 elements | 852.1 | 197.6 | 4.31× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,270.5 | 526.0 | 4.32× faster |
| Arguments: index tuple | 8 × 3, float64 | 1,757.9 | 406.4 | 4.33× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,235.5 | 516.0 | 4.33× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 958.2 | 221.0 | 4.34× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 5,995.5 | 1,382.5 | 4.34× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,478.5 | 571.5 | 4.34× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,278.5 | 524.0 | 4.35× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 954.8 | 219.5 | 4.35× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,242.0 | 515.0 | 4.35× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,276.0 | 522.5 | 4.36× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 972.8 | 223.3 | 4.36× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,296.5 | 527.0 | 4.36× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,439.0 | 559.5 | 4.36× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,480.5 | 569.0 | 4.36× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,544.5 | 1,041.0 | 4.37× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 2,215.5 | 507.5 | 4.37× faster |
| positive | 1,024 elements | 829.5 | 189.9 | 4.37× faster |
| Array method: any | 1,024 elements | 1,434.0 | 327.9 | 4.37× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,184.5 | 499.0 | 4.38× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,129.0 | 486.0 | 4.38× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 945.0 | 215.7 | 4.38× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,307.5 | 526.5 | 4.38× faster |
| Arguments: index memoryview | 512 × 3, float64 | 7,513.8 | 1,711.2 | 4.39× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,763.0 | 1,084.0 | 4.39× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,452.0 | 558.0 | 4.39× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 40,991.0 | 9,317.0 | 4.40× faster |
| amax | 1,024 elements | 1,561.6 | 354.9 | 4.40× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,556.0 | 580.5 | 4.40× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 5,821.5 | 1,322.0 | 4.40× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,300.0 | 520.5 | 4.42× faster |
| 3D vector addition | indexed row, tuple as right operand | 986.2 | 222.6 | 4.43× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,202.0 | 497.0 | 4.43× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,567.0 | 579.0 | 4.43× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 1,704.0 | 383.5 | 4.44× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 41,546.5 | 9,343.5 | 4.45× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,807.5 | 631.0 | 4.45× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,396.5 | 538.5 | 4.45× faster |
| in-place bitwise and | 1,024 elements | 1,449.5 | 325.5 | 4.45× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,262.5 | 508.0 | 4.45× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 5,883.0 | 1,320.5 | 4.46× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 1,027.1 | 230.3 | 4.46× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 2,182.5 | 489.0 | 4.46× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,282.0 | 511.0 | 4.47× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,290.5 | 512.0 | 4.47× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,037.0 | 455.0 | 4.48× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 5,898.0 | 1,316.5 | 4.48× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,324.0 | 518.5 | 4.48× faster |
| clip | 1,024 elements | 2,496.1 | 556.4 | 4.49× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,587.5 | 353.0 | 4.50× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,415.0 | 537.0 | 4.50× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,319.5 | 515.5 | 4.50× faster |
| amin | 1,024 elements | 1,568.0 | 348.2 | 4.50× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 992.2 | 220.1 | 4.51× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,251.0 | 277.5 | 4.51× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,266.5 | 501.5 | 4.52× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 985.4 | 217.9 | 4.52× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,250.0 | 497.5 | 4.52× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,188.0 | 483.5 | 4.53× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,385.0 | 526.5 | 4.53× faster |
| Output reuse: cumsum | 512 × 3, float64 | 8,752.7 | 1,931.3 | 4.53× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 1,012.7 | 223.2 | 4.54× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,404.0 | 529.0 | 4.54× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,207.0 | 485.5 | 4.55× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,022.5 | 1,322.5 | 4.55× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 879.0 | 193.0 | 4.55× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,341.0 | 513.0 | 4.56× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 5,708.0 | 1,250.5 | 4.56× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,327.5 | 509.5 | 4.57× faster |
| linalg.det | 32 × 32 | 9,770.8 | 2,135.5 | 4.58× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,240.5 | 489.5 | 4.58× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 2,426.0 | 530.0 | 4.58× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,241.0 | 489.5 | 4.58× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,425.5 | 529.5 | 4.58× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,480.5 | 540.5 | 4.59× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,289.0 | 498.5 | 4.59× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,362.5 | 514.5 | 4.59× faster |
| ones like | 1,024 elements | 1,374.8 | 299.2 | 4.59× faster |
| where | 3 elements | 782.0 | 169.9 | 4.60× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 2,577.0 | 559.5 | 4.61× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,888.0 | 626.5 | 4.61× faster |
| determinant | 32 × 32 | 9,810.6 | 2,126.2 | 4.61× faster |
| fabs | 1,024 elements | 1,753.7 | 379.8 | 4.62× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,332.0 | 504.5 | 4.62× faster |
| Output reuse: radians | 512 × 3, float64 | 2,477.3 | 535.9 | 4.62× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,465.0 | 531.5 | 4.64× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 3,252.0 | 700.8 | 4.64× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 5,730.0 | 1,234.5 | 4.64× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,252.0 | 485.0 | 4.64× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,556.5 | 550.0 | 4.65× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,420.5 | 520.5 | 4.65× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,350.0 | 504.5 | 4.66× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,351.5 | 503.5 | 4.67× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 5,744.0 | 1,227.5 | 4.68× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 903.5 | 193.0 | 4.68× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,436.0 | 520.0 | 4.68× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,498.5 | 533.0 | 4.69× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 6,485.5 | 1,383.0 | 4.69× faster |
| Arguments: array split axis | 512 × 3, float64 | 5,348.0 | 1,139.2 | 4.69× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 29,088.0 | 6,186.5 | 4.70× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 3,581.5 | 761.2 | 4.71× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,228.0 | 472.5 | 4.72× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 911.0 | 193.0 | 4.72× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 945.5 | 200.0 | 4.73× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 29,109.0 | 6,157.0 | 4.73× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,370.0 | 501.0 | 4.73× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 10,164.8 | 2,148.4 | 4.73× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,306.5 | 487.0 | 4.74× faster |
| Arguments: array split axis | 8 × 3, float64 | 5,323.2 | 1,123.1 | 4.74× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,347.5 | 495.0 | 4.74× faster |
| ravel multi index | 1,024 elements | 6,009.8 | 1,266.8 | 4.74× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 5,779.5 | 1,216.0 | 4.75× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 3,692.5 | 776.5 | 4.76× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 5,823.0 | 1,224.0 | 4.76× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,603.5 | 547.0 | 4.76× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 5,795.0 | 1,217.5 | 4.76× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 3,665.5 | 769.4 | 4.76× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,274.5 | 267.0 | 4.77× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 5,595.5 | 1,171.5 | 4.78× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 2,447.0 | 512.0 | 4.78× faster |
| in-place power | 3 elements | 655.0 | 137.0 | 4.78× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,261.5 | 473.0 | 4.78× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 5,235.0 | 1,091.0 | 4.80× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,590.5 | 539.5 | 4.80× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 951.0 | 198.0 | 4.80× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,172.0 | 244.0 | 4.80× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,249.0 | 468.0 | 4.81× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,449.0 | 508.5 | 4.82× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 5,007.5 | 1,039.0 | 4.82× faster |
| Array method: mean | 1,024 elements | 2,229.3 | 462.1 | 4.82× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 5,664.0 | 1,172.5 | 4.83× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,492.5 | 514.5 | 4.84× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 25,119.5 | 5,182.0 | 4.85× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,259.5 | 465.5 | 4.85× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,387.0 | 491.5 | 4.86× faster |
| Output reuse: std | 512 × 3, float64 | 30,679.8 | 6,302.2 | 4.87× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 5,817.0 | 1,194.5 | 4.87× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 5,845.5 | 1,198.0 | 4.88× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,420.5 | 495.0 | 4.89× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,152.0 | 235.5 | 4.89× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 5,732.0 | 1,169.5 | 4.90× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 2,240.0 | 457.0 | 4.90× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,280.0 | 464.0 | 4.91× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 2,397.0 | 487.5 | 4.92× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 1,166.0 | 237.0 | 4.92× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 1,149.0 | 233.0 | 4.93× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,599.5 | 527.0 | 4.93× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,476.5 | 501.5 | 4.94× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,508.5 | 507.5 | 4.94× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,154.0 | 233.0 | 4.95× faster |
| vecdot | 3 elements | 765.8 | 154.4 | 4.96× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,480.5 | 500.0 | 4.96× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,488.0 | 501.0 | 4.97× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,416.0 | 1,087.0 | 4.98× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,287.0 | 458.0 | 4.99× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,652.0 | 531.0 | 4.99× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 5,746.5 | 1,150.5 | 4.99× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 3,207.1 | 641.8 | 5.00× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 753.3 | 150.7 | 5.00× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,449.5 | 490.0 | 5.00× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 3,190.3 | 637.7 | 5.00× faster |
| Output reuse: cumsum | 8 × 3, float64 | 2,162.8 | 432.2 | 5.00× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,820.5 | 562.5 | 5.01× faster |
| outer | 3 elements | 1,733.3 | 345.3 | 5.02× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,585.5 | 515.0 | 5.02× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,175.5 | 234.0 | 5.02× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,435.5 | 1,080.0 | 5.03× faster |
| Arguments: prod dtype | 512 × 3, float64 | 9,304.2 | 1,845.3 | 5.04× faster |
| unique: return index | 512 elements | 14,978.5 | 2,969.9 | 5.04× faster |
| Output reuse: mean | 512 × 3, float64 | 11,882.0 | 2,355.0 | 5.05× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,168.0 | 1,022.0 | 5.06× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,189.0 | 235.0 | 5.06× faster |
| 2D vector subtraction | existing row, tuple as left operand | 764.0 | 151.0 | 5.06× faster |
| 2D vector addition | existing row, tuple as left operand | 765.4 | 151.2 | 5.06× faster |
| 3D vector addition | existing row, tuple as left operand | 769.7 | 151.4 | 5.08× faster |
| 2D vector subtraction | existing row, tuple as right operand | 739.4 | 145.4 | 5.09× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 1,012.0 | 199.0 | 5.09× faster |
| matmul | 3 elements | 868.2 | 170.6 | 5.09× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,272.5 | 250.0 | 5.09× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,262.5 | 248.0 | 5.09× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,195.0 | 234.5 | 5.10× faster |
| interp.unordered | 1,024 elements | 61,306.0 | 11,992.0 | 5.11× faster |
| Arguments: std ddof | 512 × 3, float64 | 31,156.7 | 6,086.3 | 5.12× faster |
| Array protocol: repr | 1,024 int64 elements | 29,905.4 | 5,838.4 | 5.12× faster |
| Arguments: std dtype | 512 × 3, float64 | 31,055.2 | 6,044.3 | 5.14× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 751.4 | 146.1 | 5.14× faster |
| Arguments: std correction | 512 × 3, float64 | 31,040.4 | 6,024.3 | 5.15× faster |
| 2D vector addition | existing row, tuple as right operand | 755.7 | 146.5 | 5.16× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,221.5 | 236.5 | 5.16× faster |
| Output reuse: var | 512 × 3, float64 | 29,673.6 | 5,728.7 | 5.18× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,603.5 | 500.5 | 5.20× faster |
| 3D vector addition | existing row, tuple as right operand | 766.0 | 147.1 | 5.21× faster |
| searchsorted | 3 elements | 883.4 | 169.5 | 5.21× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 3,745.2 | 713.2 | 5.25× faster |
| Output reuse: cumprod | 8 × 3, float64 | 2,160.9 | 410.2 | 5.27× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 778.4 | 147.4 | 5.28× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 749.3 | 141.5 | 5.30× faster |
| 3D vector subtraction | existing row, tuple as left operand | 798.8 | 150.8 | 5.30× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,452.5 | 462.5 | 5.30× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,383.0 | 447.5 | 5.33× faster |
| zeros like: dtype=bool | 8 elements | 1,060.8 | 199.0 | 5.33× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 1,053.2 | 197.3 | 5.34× faster |
| Arguments: argsort descending | 8 × 3, float64 | 2,096.6 | 391.9 | 5.35× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,475.0 | 462.0 | 5.36× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 782.4 | 145.7 | 5.37× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,632.5 | 489.0 | 5.38× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 810.1 | 150.4 | 5.39× faster |
| sum function: out | 8 × 4 × 3, float64 | 2,705.8 | 502.1 | 5.39× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 2,852.6 | 528.4 | 5.40× faster |
| 3D vector subtraction | existing row, tuple as right operand | 789.8 | 146.1 | 5.41× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,511.5 | 464.0 | 5.41× faster |
| meshgrid | two 3-element vectors | 10,402.7 | 1,921.3 | 5.41× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 24,465.0 | 4,515.5 | 5.42× faster |
| radians | 1,024 elements | 1,777.0 | 327.4 | 5.43× faster |
| Arguments: var correction | 512 × 3, float64 | 29,971.9 | 5,515.1 | 5.43× faster |
| Arguments: diff order axis | 8 × 3, float64 | 4,257.3 | 783.2 | 5.44× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 2,893.7 | 531.1 | 5.45× faster |
| Arguments: var ddof | 512 × 3, float64 | 30,227.9 | 5,545.4 | 5.45× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,322.0 | 975.5 | 5.46× faster |
| Arguments: var dtype | 512 × 3, float64 | 29,989.6 | 5,487.4 | 5.47× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,289.5 | 418.0 | 5.48× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,397.5 | 437.0 | 5.49× faster |
| deg2rad | 1,024 elements | 1,802.9 | 327.6 | 5.50× faster |
| Array method: sum | 3 elements | 579.6 | 105.1 | 5.51× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,192.0 | 941.0 | 5.52× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 4,065.8 | 736.1 | 5.52× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 810.1 | 146.5 | 5.53× faster |
| around | 3 elements | 965.5 | 173.8 | 5.56× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,308.0 | 415.0 | 5.56× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 1,450.2 | 259.6 | 5.59× faster |
| Output reuse: fabs | 512 × 3, float64 | 2,473.9 | 442.7 | 5.59× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,463.0 | 976.5 | 5.59× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 8,786.2 | 1,569.9 | 5.60× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 790.9 | 141.3 | 5.60× faster |
| zeros like: dtype=float | 8 elements | 1,046.5 | 186.4 | 5.61× faster |
| array | 1,024 elements | 29,925.9 | 5,322.4 | 5.62× faster |
| zeros like: dtype=int | 8 elements | 1,046.3 | 185.5 | 5.64× faster |
| zeros like: dtype=bool | 512 elements | 1,135.9 | 199.7 | 5.69× faster |
| argmin | 3 elements | 878.6 | 154.0 | 5.71× faster |
| argsort | 3 elements, non-monotonic | 2,799.8 | 481.7 | 5.81× faster |
| argmax | 3 elements | 895.6 | 153.3 | 5.84× faster |
| interp.periodic | 3 elements | 8,802.7 | 1,502.9 | 5.86× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 50,288.5 | 8,522.0 | 5.90× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 68,423.3 | 11,566.6 | 5.92× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 50,587.0 | 8,508.5 | 5.95× faster |
| linspace | 1,024 elements | 5,943.6 | 996.5 | 5.96× faster |
| isclose | 1,024 elements | 16,815.8 | 2,812.8 | 5.98× faster |
| integer operator.matmul | 3 elements, int64 | 871.4 | 145.6 | 5.98× faster |
| inner | 3 elements | 726.9 | 121.2 | 6.00× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 2,859.6 | 476.2 | 6.01× faster |
| Array method: mean | 3 elements | 1,914.0 | 318.1 | 6.02× faster |
| zeros like: dtype=int | 512 elements | 1,314.5 | 217.6 | 6.04× faster |
| 2D vector cross product | pre-existing rows | 444.2 | 73.0 | 6.08× faster |
| std | 1,024 elements | 10,791.9 | 1,766.2 | 6.11× faster |
| operator.matmul | 3 elements | 832.5 | 136.1 | 6.12× faster |
| zeros like: dtype=float | 512 elements | 1,335.3 | 216.6 | 6.16× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 6,069.7 | 980.6 | 6.19× faster |
| Arguments: interp period | 8 elements | 10,082.7 | 1,620.3 | 6.22× faster |
| Array method: all | 3 elements | 1,098.7 | 175.6 | 6.26× faster |
| Arguments: sort descending | 8 × 3, float64 | 2,509.9 | 397.2 | 6.32× faster |
| sum | 1,024 elements | 1,640.4 | 256.5 | 6.40× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 61,851.8 | 9,644.7 | 6.41× faster |
| hstack | 3 elements | 1,229.6 | 191.4 | 6.42× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 5,515.5 | 854.8 | 6.45× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 74,400.7 | 11,409.3 | 6.52× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 62,964.4 | 9,617.2 | 6.55× faster |
| ones like | 3 elements | 1,069.9 | 163.2 | 6.56× faster |
| ptp | 3 elements | 2,009.7 | 305.9 | 6.57× faster |
| Output reuse: nansum | 512 × 3, float64 | 13,309.8 | 1,997.7 | 6.66× faster |
| random.uniform | 3 elements | 1,667.2 | 243.4 | 6.85× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 2,204.0 | 318.5 | 6.92× faster |
| Output reuse: sum | 8 × 3, float64 | 1,853.2 | 265.8 | 6.97× faster |
| indices | 2 × 2 | 2,165.4 | 309.5 | 7.00× faster |
| Arguments: clip aliases | 8 × 3, float64 | 2,420.6 | 345.8 | 7.00× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 6,582.4 | 937.5 | 7.02× faster |
| Output reuse: ptp | 512 × 3, float64 | 37,006.7 | 5,270.4 | 7.02× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,404.0 | 342.0 | 7.03× faster |
| zeros like | 1,024 elements | 1,277.6 | 181.6 | 7.04× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,411.0 | 342.5 | 7.04× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,253.0 | 318.5 | 7.07× faster |
| nansum | 1,024 elements, finite/NaN | 7,148.0 | 1,008.9 | 7.08× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,320.5 | 327.0 | 7.10× faster |
| isneginf | 3 elements | 1,192.2 | 168.0 | 7.10× faster |
| tile | 1,024 elements | 2,839.4 | 397.0 | 7.15× faster |
| Output reuse: all | 512 × 3, float64 | 8,832.9 | 1,233.0 | 7.16× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,224.0 | 310.0 | 7.17× faster |
| allclose | 1,024 elements | 18,848.7 | 2,619.6 | 7.20× faster |
| linspace: array endpoints, axis=1 | 512 samples | 25,561.2 | 3,532.6 | 7.24× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,970.8 | 269.7 | 7.31× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 4,469.0 | 611.5 | 7.31× faster |
| ones | 3 elements | 795.1 | 108.7 | 7.31× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,307.5 | 314.5 | 7.34× faster |
| Output reuse: logical and | 8 × 3, float64 | 1,815.8 | 245.5 | 7.40× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,323.5 | 313.5 | 7.41× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 4,652.1 | 627.4 | 7.41× faster |
| Output reuse: logical xor | 8 × 3, float64 | 1,842.3 | 248.2 | 7.42× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,377.0 | 320.0 | 7.43× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,222.5 | 297.5 | 7.47× faster |
| Output reuse: nanmax | 512 × 3, float64 | 20,245.6 | 2,705.4 | 7.48× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 4,537.0 | 602.0 | 7.54× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 4,281.5 | 567.5 | 7.54× faster |
| Output reuse: prod | 8 × 3, float64 | 1,817.7 | 239.7 | 7.58× faster |
| 2D vector dot product | pre-existing rows | 517.2 | 67.7 | 7.64× faster |
| cumsum | 3 elements | 1,378.9 | 179.9 | 7.66× faster |
| dot | 3 elements | 517.7 | 67.5 | 7.67× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 15,750.5 | 2,051.5 | 7.68× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,274.0 | 296.0 | 7.68× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,202.0 | 286.5 | 7.69× faster |
| round | 3 elements | 988.7 | 128.6 | 7.69× faster |
| 3D vector dot product | pre-existing rows | 518.2 | 67.3 | 7.70× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,289.0 | 297.0 | 7.71× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 12,091.0 | 1,567.0 | 7.72× faster |
| unique with inverse indices | 512 elements, int64, reversed | 30,874.0 | 3,964.0 | 7.79× faster |
| Output reuse: amin | 8 × 3, float64 | 2,084.3 | 266.3 | 7.83× faster |
| Output reuse: all | 8 × 3, float64 | 1,886.7 | 240.3 | 7.85× faster |
| zeros like | 3 elements | 938.4 | 119.3 | 7.87× faster |
| Output reuse: amax | 8 × 3, float64 | 2,074.4 | 263.6 | 7.87× faster |
| in-place left shift | 3 elements | 1,171.0 | 148.5 | 7.89× faster |
| any | 3 elements | 1,695.6 | 214.4 | 7.91× faster |
| mean | 1,024 elements | 2,592.5 | 327.6 | 7.91× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 15,445.0 | 1,918.0 | 8.05× faster |
| Output reuse: amin | 512 × 3, float64 | 18,813.5 | 2,323.3 | 8.10× faster |
| in-place right shift | 3 elements | 1,211.0 | 148.0 | 8.18× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 4,913.2 | 600.2 | 8.19× faster |
| in-place bitwise and | 3 elements | 1,140.0 | 139.0 | 8.20× faster |
| diagflat | 32 elements | 4,349.6 | 529.3 | 8.22× faster |
| mean method: out | 8 × 4 × 3, float64 | 4,859.5 | 589.3 | 8.25× faster |
| Output reuse: isneginf | 8 × 3, float64 | 1,465.7 | 176.4 | 8.31× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,611.0 | 313.5 | 8.33× faster |
| in-place bitwise or | 3 elements | 1,159.5 | 139.0 | 8.34× faster |
| 3D vector squared length | pre-existing rows | 560.4 | 66.8 | 8.39× faster |
| prod | 3 elements | 1,298.1 | 154.4 | 8.41× faster |
| squared length | 3 elements | 557.5 | 66.3 | 8.41× faster |
| Arguments: clip bounds | 8 × 3, float64 | 2,048.2 | 242.3 | 8.45× faster |
| in-place bitwise xor | 3 elements | 1,167.0 | 138.0 | 8.46× faster |
| unique: return index, return counts, return inverse | 512 elements | 34,043.0 | 4,022.1 | 8.46× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 3,514.5 | 413.5 | 8.50× faster |
| 2D vector squared length | pre-existing rows | 560.6 | 65.8 | 8.52× faster |
| Output reuse: logical or | 8 × 3, float64 | 1,802.0 | 210.6 | 8.56× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 28,542.5 | 3,316.0 | 8.61× faster |
| Output reuse: nanmin | 512 × 3, float64 | 20,285.9 | 2,356.3 | 8.61× faster |
| clip | 3 elements | 1,936.8 | 224.5 | 8.63× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 4,926.7 | 568.7 | 8.66× faster |
| Output reuse: amax | 512 × 3, float64 | 18,822.9 | 2,170.1 | 8.67× faster |
| Arguments: unique options | 512 elements | 33,529.8 | 3,853.0 | 8.70× faster |
| linspace: dtype=int64 | 8 samples | 6,747.1 | 767.2 | 8.79× faster |
| Output reuse: any | 8 × 3, float64 | 2,042.8 | 232.0 | 8.81× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,786.2 | 201.8 | 8.85× faster |
| diagflat | 3 elements | 3,831.5 | 430.9 | 8.89× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 5,287.1 | 588.8 | 8.98× faster |
| isposinf | 3 elements | 1,535.7 | 167.6 | 9.16× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 20,800.1 | 2,247.4 | 9.26× faster |
| unique: return index | 8 elements | 5,129.8 | 554.2 | 9.26× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 21,238.1 | 2,287.7 | 9.28× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,531.0 | 272.0 | 9.31× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 20,715.6 | 2,209.8 | 9.37× faster |
| any | 1,024 elements | 2,040.5 | 215.8 | 9.46× faster |
| linalg.det | 3 × 3 | 2,500.8 | 263.6 | 9.49× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,857.6 | 195.6 | 9.50× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 5,419.8 | 564.3 | 9.60× faster |
| determinant | 3 × 3 | 2,537.9 | 263.7 | 9.62× faster |
| Output reuse: prod | 512 × 3, float64 | 8,621.9 | 887.2 | 9.72× faster |
| mean function: out | 8 × 4 × 3, float64 | 5,453.3 | 552.3 | 9.87× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 15,468.0 | 1,560.0 | 9.92× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 9,052.1 | 902.9 | 10.03× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 15,542.0 | 1,549.5 | 10.03× faster |
| Arguments: index memoryview | 8 × 3, float64 | 1,721.6 | 171.1 | 10.06× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,756.0 | 173.7 | 10.11× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 5,462.2 | 528.7 | 10.33× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,842.3 | 177.8 | 10.36× faster |
| Output reuse: any | 512 × 3, float64 | 7,641.4 | 734.8 | 10.40× faster |
| cumprod | 3 elements | 1,428.8 | 136.3 | 10.48× faster |
| linspace: dtype=float64 | 8 samples | 5,488.2 | 512.3 | 10.71× faster |
| amax | 3 elements | 1,299.2 | 115.0 | 11.30× faster |
| linspace: dtype=bool | 8 samples | 6,145.6 | 541.3 | 11.35× faster |
| sum | 3 elements | 1,314.7 | 115.5 | 11.38× faster |
| amin | 3 elements | 1,317.3 | 114.9 | 11.46× faster |
| unravel index | 1,024 elements | 15,521.7 | 1,345.6 | 11.54× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 60,720.9 | 5,239.8 | 11.59× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 60,768.7 | 5,237.1 | 11.60× faster |
| nansum | 3 elements, finite/NaN | 3,409.9 | 293.2 | 11.63× faster |
| linspace: endpoint=False | 8 samples | 4,508.6 | 383.3 | 11.76× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 61,619.8 | 5,210.9 | 11.83× faster |
| mean | 3 elements | 2,188.2 | 184.5 | 11.86× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 15,230.5 | 1,281.5 | 11.88× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 3,009.6 | 252.2 | 11.93× faster |
| tile | 3 elements | 2,316.5 | 194.0 | 11.94× faster |
| vector norm: ord=2, axis=0 | 8 elements | 2,215.9 | 185.5 | 11.95× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 2,285.0 | 190.6 | 11.99× faster |
| Output reuse: nanmax | 8 × 3, float64 | 3,236.9 | 268.5 | 12.06× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 63,707.8 | 5,282.6 | 12.06× faster |
| roll | 1,024 elements | 6,146.1 | 506.7 | 12.13× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 63,958.9 | 5,258.0 | 12.16× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 15,632.0 | 1,279.5 | 12.22× faster |
| Output reuse: nanmin | 8 × 3, float64 | 3,260.2 | 266.8 | 12.22× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 64,316.5 | 5,238.3 | 12.28× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 64,308.3 | 5,213.8 | 12.33× faster |
| argwhere | 3 elements | 1,869.0 | 148.2 | 12.61× faster |
| linspace: retstep=True | 8 samples | 5,208.6 | 410.4 | 12.69× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 4,465.2 | 340.3 | 13.12× faster |
| vector norm: ord=3, axis=0 | 8 elements | 4,561.2 | 345.7 | 13.19× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 13,631.0 | 1,027.0 | 13.27× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 62,025.7 | 4,626.1 | 13.41× faster |
| mean method: out | 512 × 4 × 3, float64 | 62,023.7 | 4,612.4 | 13.45× faster |
| unique: axis=0, return counts | 512 × 2 | 196,369.5 | 14,483.6 | 13.56× faster |
| mean function: out | 512 × 4 × 3, float64 | 62,275.7 | 4,589.7 | 13.57× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 18,156.9 | 1,321.6 | 13.74× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 62,455.0 | 4,540.5 | 13.76× faster |
| linalg.norm | 3 elements | 1,082.3 | 77.8 | 13.91× faster |
| all | 3 elements | 1,747.2 | 124.8 | 14.00× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 13,802.0 | 981.0 | 14.07× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 73,260.9 | 5,203.2 | 14.08× faster |
| 3D vector length (norm) | pre-existing rows | 1,099.6 | 77.3 | 14.23× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 272,374.4 | 19,110.8 | 14.25× faster |
| random.randint | 3 elements | 4,132.0 | 286.8 | 14.41× faster |
| Output reuse: logical or | 512 × 3, float64 | 3,130.0 | 216.6 | 14.45× faster |
| unique: axis=0, return index | 512 × 2 | 207,215.0 | 14,321.1 | 14.47× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 13,645.5 | 942.5 | 14.48× faster |
| squared distance | 3 elements | 1,097.3 | 75.7 | 14.50× faster |
| 3D vector squared distance | pre-existing rows | 1,104.1 | 75.9 | 14.55× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 13,644.0 | 935.5 | 14.58× faster |
| 2D vector length (norm) | pre-existing rows | 1,119.0 | 76.4 | 14.65× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 14,874.0 | 1,007.5 | 14.76× faster |
| 2D vector squared distance | pre-existing rows | 1,111.9 | 74.3 | 14.97× faster |
| sum function: out | 512 × 4 × 3, float64 | 58,860.1 | 3,910.5 | 15.05× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 14,816.5 | 980.5 | 15.11× faster |
| 3D vector distance | pre-existing rows | 1,832.1 | 120.9 | 15.15× faster |
| 2D vector distance | pre-existing rows | 1,821.8 | 119.9 | 15.19× faster |
| distance | 3 elements | 1,840.1 | 121.1 | 15.19× faster |
| roll | 3 elements | 5,615.9 | 364.7 | 15.40× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,313.0 | 342.5 | 15.51× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 230,799.7 | 14,759.3 | 15.64× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 14,472.0 | 912.5 | 15.86× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 14,648.5 | 921.5 | 15.90× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,097.5 | 304.5 | 16.74× faster |
| normalize | 3 elements | 1,993.3 | 118.8 | 16.78× faster |
| Output reuse: mean | 8 × 3, float64 | 4,509.7 | 266.0 | 16.95× faster |
| nanmin | 3 elements, finite/NaN | 2,431.1 | 139.3 | 17.45× faster |
| nanmax | 3 elements, finite/NaN | 2,491.3 | 140.4 | 17.74× faster |
| 3D vector normalization | pre-existing rows | 2,117.6 | 119.0 | 17.79× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 13,058.5 | 725.5 | 18.00× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 13,078.0 | 726.0 | 18.01× faster |
| 2D vector normalization | pre-existing rows | 2,136.4 | 118.1 | 18.09× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 12,809.0 | 699.5 | 18.31× faster |
| vector norm: ord=0, axis=0 | 8 elements | 3,081.5 | 165.7 | 18.60× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 12,941.5 | 687.0 | 18.84× faster |
| linspace | 3 elements | 4,731.9 | 250.5 | 18.89× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 13,780.0 | 721.5 | 19.10× faster |
| unique: return counts | 8 elements | 9,490.3 | 492.4 | 19.27× faster |
| Output reuse: nansum | 8 × 3, float64 | 5,034.7 | 261.0 | 19.29× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 14,087.0 | 716.5 | 19.66× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 14,146.5 | 719.5 | 19.66× faster |
| Output reuse: var | 8 × 3, float64 | 10,972.3 | 555.0 | 19.77× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 3,723.1 | 187.1 | 19.90× faster |
| Output reuse: std | 8 × 3, float64 | 11,682.2 | 581.0 | 20.11× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 13,930.5 | 678.5 | 20.53× faster |
| linspace: array endpoints, axis=1 | 8 samples | 16,830.4 | 810.4 | 20.77× faster |
| Arguments: unique equal nan | 8 elements | 9,311.3 | 448.0 | 20.78× faster |
| sum method: out | 512 × 4 × 3, float64 | 57,936.1 | 2,728.2 | 21.24× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 58,303.4 | 2,702.3 | 21.58× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 59,363.6 | 2,659.6 | 22.32× faster |
| Array protocol: contains | 3 int64 elements | 1,574.1 | 67.6 | 23.29× faster |
| Arguments: var ddof | 8 × 3, float64 | 11,258.3 | 473.3 | 23.79× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 12,108.0 | 503.5 | 24.05× faster |
| unique: return index, return counts, return inverse | 8 elements | 19,996.4 | 784.9 | 25.48× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 11,926.5 | 466.0 | 25.59× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 12,983.0 | 506.0 | 25.66× faster |
| isclose | 3 elements | 12,984.0 | 505.7 | 25.68× faster |
| Arguments: var correction | 8 × 3, float64 | 11,108.7 | 431.6 | 25.74× faster |
| Arguments: std ddof | 8 × 3, float64 | 11,908.4 | 462.5 | 25.75× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 12,672.0 | 476.0 | 26.62× faster |
| Arguments: unique options | 8 elements | 19,790.9 | 739.1 | 26.78× faster |
| Arguments: var dtype | 8 × 3, float64 | 11,076.9 | 407.8 | 27.16× faster |
| unique with inverse indices | 8 elements, int64, reversed | 14,303.5 | 520.0 | 27.51× faster |
| unique | 3 elements | 7,393.0 | 268.2 | 27.57× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 14,022.5 | 506.0 | 27.71× faster |
| Arguments: std correction | 8 × 3, float64 | 11,824.1 | 421.4 | 28.06× faster |
| Arguments: std dtype | 8 × 3, float64 | 11,677.9 | 414.3 | 28.19× faster |
| unique with inverse indices | 8 elements, float64, reversed | 15,907.0 | 526.5 | 30.21× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 15,361.0 | 504.5 | 30.45× faster |
| std | 3 elements | 9,096.5 | 280.8 | 32.39× faster |
| allclose | 3 elements | 14,888.6 | 360.7 | 41.28× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 42,633.3 | 846.0 | 50.39× faster |
| unique: axis=0, return index | 8 × 2 | 33,333.6 | 648.0 | 51.44× faster |
| unique: axis=0, return counts | 8 × 2 | 40,037.3 | 662.1 | 60.47× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 53,780.8 | 879.9 | 61.12× faster |
| cross | 3 elements | 16,099.4 | 126.0 | 127.77× faster |
| 3D vector cross product | pre-existing rows | 16,393.4 | 128.2 | 127.87× faster |
| Array protocol: repr | 3 int64 elements | 20,038.1 | 104.6 | 191.57× faster |
| coplanar | 4 points | 20,017.8 | 68.4 | 292.66× faster |
| coplanar | 1,024 points | 1,088,479.1 | 1,696.8 | 641.49× faster |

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
