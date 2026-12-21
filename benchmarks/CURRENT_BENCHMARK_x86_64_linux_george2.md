# nvarray full benchmark (x86_64, linux)

**Run started** 2026-12-21 14:07 MST on **george2**

Transcendental math: **scalar default**

**5641 benchmark measurements** · **2819 NumPy comparisons**

nvarray faster than NumPy: **2774/2819**
Output reuse at or above 2.0× NumPy: **627/810**
Median nvarray vs NumPy: **3.24× faster** · Average nvarray vs NumPy: **5.10× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Column-major output rows time allocation. Output reuse rows supply a preallocated `out` and time the whole public call, including any intermediate allocations.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.
**Below 2.0×** marks an output reuse row below its speed target.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| Output reuse: Temporary arrays: multiply **Below 2.0×** | 9,801 elements, float64, vector/vector | 4,853.8 | 10,544.2 | 2.17× slower |
| Output reuse: Temporary arrays: add **Below 2.0×** | 9,801 × 3, float64, matrix/matrix | 20,218.9 | 32,907.7 | 1.63× slower |
| 2D power with broadcast row **NumPy wins** | 35,937 × 3, int64/int64 | 370,738.4 | 525,689.2 | 1.42× slower |
| Output reuse: 2D divide with matrix and column broadcast **Below 2.0×** | 35,937 × 1 by 35,937 × 9, float64/float64 | 388,513.3 | 524,169.9 | 1.35× slower |
| 2D divide with matrix and column broadcast **NumPy wins** | 35,937 × 1 by 35,937 × 9, float64/float64 | 387,777.2 | 516,233.8 | 1.33× slower |
| 2D power with broadcast row **NumPy wins** | 512 × 3, int64/int64 | 6,581.4 | 8,496.3 | 1.29× slower |
| 2D floor divide with broadcast output **Below 2.0×** | 8 × 3, float64/float64, reversed inputs, strided output | 1,147.1 | 1,418.6 | 1.24× slower |
| 2D power with broadcast output **Below 2.0×** | 8 × 3, float64/float64, reversed inputs, strided output | 1,279.7 | 1,580.7 | 1.24× slower |
| 2D divide with matrix and column broadcast **NumPy wins** | 512 × 1 by 512 × 9, float64/float64 | 6,386.4 | 7,823.1 | 1.22× slower |
| 2D mod with broadcast output **Below 2.0×** | 8 × 3, float64/float64, reversed inputs, strided output | 1,120.1 | 1,364.2 | 1.22× slower |
| 2D remainder with broadcast output **Below 2.0×** | 8 × 3, float64/float64, reversed inputs, strided output | 1,125.1 | 1,363.2 | 1.21× slower |
| 2D less with matrix and column broadcast **NumPy wins** | 35,937 × 9 by 35,937 × 1, float64/float64 | 272,395.6 | 329,606.8 | 1.21× slower |
| Output reuse: 2D less with matrix and column broadcast **Below 2.0×** | 35,937 × 1 by 35,937 × 9, float64/float64 | 271,156.6 | 328,078.7 | 1.21× slower |
| 2D floor divide with broadcast output **Below 2.0×** | 8 × 3, float64/float64, contiguous | 1,144.0 | 1,380.1 | 1.21× slower |
| Output reuse: 2D divide with matrix and column broadcast **Below 2.0×** | 512 × 1 by 512 × 9, float64/float64 | 6,364.3 | 7,653.8 | 1.20× slower |
| 2D less with matrix and column broadcast **NumPy wins** | 35,937 × 1 by 35,937 × 9, float64/float64 | 271,960.5 | 324,689.0 | 1.19× slower |
| Output reuse: 2D less with matrix and column broadcast **Below 2.0×** | 35,937 × 9 by 35,937 × 1, float64/float64 | 275,451.6 | 328,195.4 | 1.19× slower |
| 2D power with broadcast output **Below 2.0×** | 8 × 3, float64/float64, contiguous | 1,267.2 | 1,509.2 | 1.19× slower |
| 2D floor divide with broadcast row **NumPy wins** | 35,937 × 3, int64/int64 | 977,933.2 | 1,156,649.9 | 1.18× slower |
| 2D clip with broadcast row **NumPy wins** | 35,937 × 3, float64, row bounds | 405,563.7 | 475,379.1 | 1.17× slower |
| 2D floor divide with broadcast row **NumPy wins** | 512 × 3, int64/int64 | 15,211.3 | 17,334.0 | 1.14× slower |
| 2D remainder with broadcast output **Below 2.0×** | 8 × 3, float64/float64, contiguous | 1,120.3 | 1,248.5 | 1.11× slower |
| 2D mod with broadcast output **Below 2.0×** | 8 × 3, float64/float64, contiguous | 1,123.7 | 1,247.8 | 1.11× slower |
| 2D power with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 26,310.6 | 29,186.7 | 1.11× slower |
| 2D floor divide with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 18,760.8 | 20,417.3 | 1.09× slower |
| Strided predicates: isinf **NumPy wins** | 256 × 128, float64, fully reversed | 9,783.7 | 10,630.9 | 1.09× slower |
| 2D log finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 17,178.0 | 18,438.0 | 1.07× slower |
| Output reuse: log **Below 2.0×** | 512 × 3, float64 | 8,770.9 | 9,370.4 | 1.07× slower |
| Output reuse: Temporary arrays: add **Below 2.0×** | 35,937 × 3, float64, matrix/matrix | 72,238.6 | 76,583.7 | 1.06× slower |
| Temporary arrays: subtract **NumPy wins** | 35,937 elements, float64, vector/scalar | 15,861.9 | 16,799.8 | 1.06× slower |
| 2D less with matrix and column broadcast **NumPy wins** | 512 × 1 by 512 × 9, float64/float64 | 5,004.2 | 5,288.8 | 1.06× slower |
| Array method: tobytes **NumPy wins** | 1,024 elements | 223.9 | 235.0 | 1.05× slower |
| asarray **NumPy wins** | 1,024 elements | 82.4 | 86.4 | 1.05× slower |
| asarray **NumPy wins** | 3 elements | 82.6 | 86.5 | 1.05× slower |
| 2D less with matrix and column broadcast **NumPy wins** | 512 × 9 by 512 × 1, float64/float64 | 5,028.1 | 5,260.5 | 1.05× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 83.5 | 86.9 | 1.04× slower |
| log **NumPy wins** | 1,024 elements | 6,154.0 | 6,389.2 | 1.04× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 83.4 | 86.5 | 1.04× slower |
| 2D power with broadcast output **Below 2.0×** | 512 × 3, float64/float64, contiguous | 26,321.6 | 26,934.6 | 1.02× slower |
| 2D log finite-domain **NumPy wins** | 8 × 12, float64, contiguous | 872.0 | 883.5 | 1.01× slower |
| Output reuse: subtract **Below 2.0×** | 128 × 256, float64, column-major input and output | 12,870.9 | 13,040.7 | 1.01× slower |
| Array protocol: len **NumPy wins** | 1,024 int64 elements | 47.0 | 47.3 | 1.01× slower |
| Array protocol: len **NumPy wins** | 3 int64 elements | 47.0 | 47.2 | 1.00× slower |
| 2D remainder with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 17,210.6 | 17,240.9 | 1.00× slower |
| 2D mod with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 17,278.8 | 17,297.2 | 1.00× slower |
| Output reuse: arctan **Below 2.0×** | 512 × 3, float64 | 8,859.8 | 8,841.3 | 1.00× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 27,633.1 | 27,508.0 | 1.00× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 40,713.1 | 40,472.0 | 1.01× faster |
| Output reuse: sinh **Below 2.0×** | 512 × 3, float64 | 20,995.6 | 20,852.0 | 1.01× faster |
| Output reuse: arcsinh **Below 2.0×** | 512 × 3, float64 | 26,425.0 | 26,173.7 | 1.01× faster |
| divmod | 1,024 elements | 9,971.8 | 9,874.7 | 1.01× faster |
| Output reuse: log10 **Below 2.0×** | 512 × 3, float64 | 13,567.8 | 13,408.9 | 1.01× faster |
| Output reuse: 2D less with matrix and column broadcast **Below 2.0×** | 512 × 1 by 512 × 9, float64/float64 | 4,993.8 | 4,932.7 | 1.01× faster |
| Output reuse: log1p **Below 2.0×** | 512 × 3, float64 | 12,740.0 | 12,578.9 | 1.01× faster |
| pow | 1,024 elements | 16,703.0 | 16,457.3 | 1.01× faster |
| power | 1,024 elements | 16,725.1 | 16,448.0 | 1.02× faster |
| Output reuse: 2D less with matrix and column broadcast **Below 2.0×** | 512 × 9 by 512 × 1, float64/float64 | 4,959.6 | 4,866.0 | 1.02× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 41,305.0 | 40,504.0 | 1.02× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 50,130.0 | 49,141.1 | 1.02× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 962.5 | 943.0 | 1.02× faster |
| 2D floor divide with broadcast output **Below 2.0×** | 512 × 3, float64/float64, contiguous | 18,714.3 | 18,299.9 | 1.02× faster |
| Output reuse: expm1 **Below 2.0×** | 512 × 3, float64 | 11,541.8 | 11,266.4 | 1.02× faster |
| Temporary arrays: subtract | 9,801 elements, float64, vector/scalar | 4,490.7 | 4,383.4 | 1.02× faster |
| Output reuse: power **Below 2.0×** | 512 × 3, float64 | 24,206.1 | 23,627.2 | 1.02× faster |
| Output reuse: arcsin **Below 2.0×** | 512 × 3, float64 | 9,170.0 | 8,946.3 | 1.02× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,587.0 | 1,547.5 | 1.03× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 910.9 | 887.0 | 1.03× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 50,455.0 | 49,073.9 | 1.03× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 24,932.5 | 24,246.5 | 1.03× faster |
| Output reuse: arccos **Below 2.0×** | 512 × 3, float64 | 9,458.7 | 9,197.5 | 1.03× faster |
| Output reuse: sin **Below 2.0×** | 512 × 3, float64 | 10,476.1 | 10,183.7 | 1.03× faster |
| log1p | 1,024 elements | 8,425.0 | 8,175.3 | 1.03× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 17,838.5 | 17,297.5 | 1.03× faster |
| Temporary arrays: multiply | 35,937 elements, float64, vector/vector | 23,608.0 | 22,861.0 | 1.03× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 18,801.5 | 18,201.5 | 1.03× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 25,314.0 | 24,488.0 | 1.03× faster |
| log10 | 1,024 elements | 9,446.6 | 9,138.1 | 1.03× faster |
| Order queries: argmin | 256 × 128 float64, reversed | 23,346.9 | 22,575.4 | 1.03× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 21,631.0 | 20,897.5 | 1.04× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 16,924.0 | 16,329.1 | 1.04× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 18,627.0 | 17,963.5 | 1.04× faster |
| minimum | 35,937 × 1, float64 | 14,626.3 | 14,103.5 | 1.04× faster |
| sinh | 1,024 elements | 14,238.1 | 13,724.1 | 1.04× faster |
| Output reuse: exp **Below 2.0×** | 512 × 3, float64 | 8,587.2 | 8,274.3 | 1.04× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 19,607.0 | 18,890.5 | 1.04× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 21,904.0 | 21,071.5 | 1.04× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 17,971.5 | 17,283.0 | 1.04× faster |
| expm1 | 1,024 elements | 7,564.5 | 7,273.4 | 1.04× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 21,725.5 | 20,845.0 | 1.04× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 1,849.0 | 1,773.5 | 1.04× faster |
| arctan2 | 1,024 elements | 16,707.7 | 15,999.8 | 1.04× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 19,068.5 | 18,255.5 | 1.04× faster |
| Output reuse: tan **Below 2.0×** | 512 × 3, float64 | 11,201.5 | 10,709.0 | 1.05× faster |
| tan | 1,024 elements | 8,068.4 | 7,706.1 | 1.05× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1,243.0 | 1,186.6 | 1.05× faster |
| sin | 1,024 elements | 6,803.8 | 6,475.2 | 1.05× faster |
| arcsin | 1,024 elements | 6,306.7 | 5,998.5 | 1.05× faster |
| Output reuse: arctan2 **Below 2.0×** | 512 × 3, float64 | 22,607.0 | 21,473.9 | 1.05× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 21,781.0 | 20,682.0 | 1.05× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 1,150.9 | 1,090.5 | 1.06× faster |
| Temporary arrays: add | 9,801 × 3, float64, matrix/matrix | 21,389.1 | 20,261.4 | 1.06× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 21,236.9 | 20,082.5 | 1.06× faster |
| Output reuse: 2D subtract with matrix and column broadcast **Below 2.0×** | 35,937 × 9 by 35,937 × 1, float64/float64 | 386,775.1 | 364,275.5 | 1.06× faster |
| arccos | 1,024 elements | 6,335.5 | 5,951.4 | 1.06× faster |
| Output reuse: arcsinh **Below 2.0×** | 8 × 3, float64 | 723.7 | 679.6 | 1.06× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 938.0 | 880.5 | 1.07× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 17,444.0 | 16,368.0 | 1.07× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 19,964.0 | 18,714.0 | 1.07× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 62,457.6 | 58,506.7 | 1.07× faster |
| 2D subtract with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 387,776.7 | 363,080.1 | 1.07× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 18,991.0 | 17,776.0 | 1.07× faster |
| arcsinh | 1,024 elements | 17,958.9 | 16,756.2 | 1.07× faster |
| Array method: tolist | 1,024 elements | 13,814.2 | 12,825.8 | 1.08× faster |
| 2D divide with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 384,865.3 | 356,685.1 | 1.08× faster |
| Temporary arrays: add | 35,937 × 3, float64, matrix/matrix | 71,811.3 | 66,537.0 | 1.08× faster |
| Output reuse: 2D divide with matrix and column broadcast **Below 2.0×** | 35,937 × 9 by 35,937 × 1, float64/float64 | 384,058.7 | 355,354.0 | 1.08× faster |
| log2 | 1,024 elements | 7,516.3 | 6,925.7 | 1.09× faster |
| exp | 1,024 elements | 6,156.2 | 5,672.5 | 1.09× faster |
| Output reuse: log2 **Below 2.0×** | 512 × 3, float64 | 10,789.2 | 9,906.3 | 1.09× faster |
| Output reuse: sinh **Below 2.0×** | 8 × 3, float64 | 647.6 | 593.2 | 1.09× faster |
| linalg.norm | 32 × 64, float64, ord=2.5 | 39,717.1 | 36,309.9 | 1.09× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 21,029.0 | 19,192.0 | 1.10× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 1,040.5 | 949.5 | 1.10× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 69,597.7 | 63,006.9 | 1.10× faster |
| sin out **Below 2.0×** | 512 elements | 4,070.9 | 3,678.5 | 1.11× faster |
| Output reuse: cos **Below 2.0×** | 512 × 3, float64 | 10,620.8 | 9,592.9 | 1.11× faster |
| Output reuse: log1p **Below 2.0×** | 8 × 3, float64 | 508.1 | 457.7 | 1.11× faster |
| Arguments: asarray copy | 512 × 3, float64 | 136.5 | 122.8 | 1.11× faster |
| Output reuse: divide **Below 2.0×** | 128 × 256, float64, column-major input and output | 17,120.6 | 15,349.2 | 1.12× faster |
| cos | 1,024 elements | 7,617.7 | 6,821.6 | 1.12× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 912.5 | 817.1 | 1.12× faster |
| Output reuse: log **Below 2.0×** | 8 × 3, float64 | 444.8 | 398.2 | 1.12× faster |
| Array method: tolist | 3 elements | 125.4 | 112.2 | 1.12× faster |
| Arguments: asarray copy | 8 × 3, float64 | 124.2 | 111.0 | 1.12× faster |
| Output reuse: expm1 **Below 2.0×** | 8 × 3, float64 | 492.1 | 439.5 | 1.12× faster |
| Output reuse: log10 **Below 2.0×** | 8 × 3, float64 | 535.7 | 477.9 | 1.12× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 21,553.5 | 19,227.0 | 1.12× faster |
| Temporary arrays: multiply | 9,801 elements, float64, vector/vector | 7,165.8 | 6,359.6 | 1.13× faster |
| Output reuse: arctan **Below 2.0×** | 8 × 3, float64 | 450.8 | 399.6 | 1.13× faster |
| 2D remainder with broadcast output **Below 2.0×** | 512 × 3, float64/float64, contiguous | 17,129.5 | 15,171.3 | 1.13× faster |
| 2D mod with broadcast output **Below 2.0×** | 512 × 3, float64/float64, contiguous | 17,173.4 | 15,177.2 | 1.13× faster |
| Strided predicates: isnan | 128 × 256, float64, transposed, column-major output | 6,246.6 | 5,500.4 | 1.14× faster |
| Output reuse: arcsin **Below 2.0×** | 8 × 3, float64 | 464.1 | 408.4 | 1.14× faster |
| Output reuse: 2D subtract with matrix and column broadcast **Below 2.0×** | 512 × 9 by 512 × 1, float64/float64 | 6,255.3 | 5,467.7 | 1.14× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 139.0 | 121.3 | 1.15× faster |
| 2D subtract with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 6,368.7 | 5,545.1 | 1.15× faster |
| Output reuse: Temporary arrays: subtract **Below 2.0×** | 9,801 elements, float64, vector/scalar | 4,781.0 | 4,155.1 | 1.15× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 2,729.0 | 2,370.8 | 1.15× faster |
| Output reuse: exp **Below 2.0×** | 8 × 3, float64 | 442.1 | 382.7 | 1.16× faster |
| Array method: transpose | 3 elements | 253.9 | 219.1 | 1.16× faster |
| 2D remainder with broadcast row | 35,937 × 3, float64/float64 | 1,104,335.2 | 953,203.3 | 1.16× faster |
| 2D clip with broadcast row | 512 × 3, float64, row bounds | 8,443.6 | 7,261.1 | 1.16× faster |
| Array protocol: reversed | 3 int64 elements | 286.2 | 246.0 | 1.16× faster |
| sort | 16 × 64, bool, strided axis 0 | 12,776.4 | 10,954.5 | 1.17× faster |
| Arguments: array copy | 512 × 3, float64 | 139.8 | 119.8 | 1.17× faster |
| 2D remainder with broadcast row | 512 × 3, float64/float64 | 17,084.3 | 14,591.8 | 1.17× faster |
| Output reuse: log2 **Below 2.0×** | 8 × 3, float64 | 476.6 | 407.0 | 1.17× faster |
| 2D divide with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 6,416.9 | 5,471.9 | 1.17× faster |
| Array method: transpose | 1,024 elements | 241.5 | 205.8 | 1.17× faster |
| Array method: reshape | 1,024 elements | 208.3 | 177.0 | 1.18× faster |
| Arguments: array copy | 8 × 3, float64 | 127.5 | 108.3 | 1.18× faster |
| Strided predicates: isnan | 4 × 32 × 32, float64, reversed batches, stepped last axis | 3,373.4 | 2,857.4 | 1.18× faster |
| Output reuse: 2D divide with matrix and column broadcast **Below 2.0×** | 512 × 9 by 512 × 1, float64/float64 | 6,387.1 | 5,348.7 | 1.19× faster |
| Array method: tobytes | 3 elements | 107.3 | 89.0 | 1.21× faster |
| Strided predicates: signbit | 256 × 128, float64, fully reversed | 9,426.5 | 7,798.6 | 1.21× faster |
| Array method: tolist.rows | 3 × 3 float64 | 175.0 | 144.7 | 1.21× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 2,168.3 | 1,788.9 | 1.21× faster |
| dot | 4 × 4 × 128 and 16 vectors, float64, stepped inputs | 13,937.4 | 11,360.5 | 1.23× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 2,242.5 | 1,824.5 | 1.23× faster |
| 2D divide with matrix and column broadcast | 35,937 × 1 by 35,937 × 3, float64/float64 | 207,607.9 | 168,248.9 | 1.23× faster |
| Output reuse: 2D divide with matrix and column broadcast **Below 2.0×** | 35,937 × 1 by 35,937 × 3, float64/float64 | 207,442.1 | 166,892.3 | 1.24× faster |
| inner | 4 × 4 × 128 and 16 vectors, float64, stepped inputs | 14,136.7 | 11,330.9 | 1.25× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 1,002.0 | 800.0 | 1.25× faster |
| Output reuse: subtract **Below 2.0×** | 16 × 8, float64, column-major input and output | 545.8 | 432.8 | 1.26× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 2,012.1 | 1,585.5 | 1.27× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 1,049.0 | 824.0 | 1.27× faster |
| Output reuse: sqrt **Below 2.0×** | 512 × 3, float64 | 1,543.8 | 1,212.5 | 1.27× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 964.0 | 755.0 | 1.28× faster |
| Strided predicates: isfinite | 256 × 128, float64, fully reversed | 9,743.0 | 7,604.9 | 1.28× faster |
| Column-major output: multiply | 16 × 8, float64, transposed | 661.9 | 516.4 | 1.28× faster |
| subtract | 1,024 elements | 716.6 | 559.0 | 1.28× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 957.6 | 746.0 | 1.28× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 58,323.8 | 45,321.3 | 1.29× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 64,967.2 | 50,442.8 | 1.29× faster |
| argsort | 16 × 64, bool, strided axis 0 | 13,776.6 | 10,659.0 | 1.29× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 3,189.8 | 2,453.8 | 1.30× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 12,428.8 | 9,560.4 | 1.30× faster |
| Output reuse: negative **Below 2.0×** | 512 × 3, float64 | 619.4 | 474.9 | 1.30× faster |
| Output reuse: floor **Below 2.0×** | 512 × 3, float64 | 708.2 | 538.2 | 1.32× faster |
| vector norm: ord=3, axis=0 | 512 elements | 12,463.2 | 9,457.4 | 1.32× faster |
| sqrt | 1,024 elements | 1,132.4 | 857.2 | 1.32× faster |
| Output reuse: ceil **Below 2.0×** | 512 × 3, float64 | 708.5 | 534.1 | 1.33× faster |
| Array method: reshape | 3 elements | 208.8 | 156.4 | 1.33× faster |
| Arguments: astype copy | 512 × 3, float64 | 157.6 | 118.1 | 1.33× faster |
| Strided predicates: isfinite | 128 × 256, float64, transposed, column-major output | 7,231.3 | 5,364.5 | 1.35× faster |
| square | 3 elements | 381.1 | 282.5 | 1.35× faster |
| Output reuse: sin **Below 2.0×** | 4 × 4 × 8, stepped int64 input and float64 output | 2,171.5 | 1,608.3 | 1.35× faster |
| Column-major output: subtract | 16 × 8, float64, transposed | 618.0 | 456.3 | 1.35× faster |
| Column-major output: add | 16 × 8, float64, transposed | 537.2 | 394.3 | 1.36× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,518.5 | 1,109.0 | 1.37× faster |
| 2D divide with matrix and column broadcast | 512 × 1 by 512 × 3, float64/float64 | 4,095.5 | 2,990.6 | 1.37× faster |
| Arguments: astype copy | 8 × 3, float64 | 146.1 | 106.2 | 1.38× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,664.5 | 1,203.0 | 1.38× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,282.0 | 918.0 | 1.40× faster |
| Array method: ravel | 1,024 elements | 140.2 | 100.4 | 1.40× faster |
| Output reuse: 2D divide with matrix and column broadcast **Below 2.0×** | 512 × 1 by 512 × 3, float64/float64 | 4,045.9 | 2,888.8 | 1.40× faster |
| Output reuse: divide **Below 2.0×** | 512 × 3, float64 | 1,385.4 | 988.0 | 1.40× faster |
| sort | 256 × 64, finite float64, strided axis 0 | 463,279.3 | 329,671.0 | 1.41× faster |
| Array method: ravel | 3 elements | 140.4 | 99.9 | 1.41× faster |
| ceil | 1,024 elements | 594.8 | 423.2 | 1.41× faster |
| Output reuse: 2D subtract with column and row broadcast **Below 2.0×** | 512 × 1 by 8, float64/float64 | 7,266.9 | 5,161.0 | 1.41× faster |
| Output reuse: square **Below 2.0×** | 8 × 3, float64 | 328.0 | 232.8 | 1.41× faster |
| Output reuse: trunc **Below 2.0×** | 8 × 3, float64 | 330.2 | 234.3 | 1.41× faster |
| floor | 1,024 elements | 607.7 | 424.9 | 1.43× faster |
| Column-major output: less | 128 × 256, float64, transposed | 8,439.7 | 5,883.4 | 1.43× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,395.5 | 970.0 | 1.44× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,436.0 | 994.5 | 1.44× faster |
| float64 | scalar 3 | 132.1 | 90.9 | 1.45× faster |
| Column-major output: divide | 128 × 256, float64, transposed | 22,181.7 | 15,250.5 | 1.45× faster |
| float64 | scalar 1,024 | 132.2 | 90.9 | 1.45× faster |
| Output reuse: less equal **Below 2.0×** | 128 × 256, float64, column-major input and output | 8,492.2 | 5,826.3 | 1.46× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,326.0 | 906.1 | 1.46× faster |
| Output reuse: less **Below 2.0×** | 128 × 256, float64, column-major input and output | 8,558.8 | 5,832.9 | 1.47× faster |
| 2D less with broadcast row | 512 × 4, float64/float64 | 3,469.2 | 2,359.9 | 1.47× faster |
| Column-major output: not equal | 128 × 256, float64, transposed | 8,402.1 | 5,703.3 | 1.47× faster |
| Output reuse: not equal **Below 2.0×** | 128 × 256, float64, column-major input and output | 8,404.4 | 5,685.9 | 1.48× faster |
| 2D minimum with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 357,529.3 | 240,806.3 | 1.48× faster |
| 2D logical xor with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 557,685.5 | 374,749.8 | 1.49× faster |
| Output reuse: 2D logical xor with matrix and column broadcast **Below 2.0×** | 35,937 × 9 by 35,937 × 1, float64/float64 | 559,036.1 | 375,473.0 | 1.49× faster |
| Column-major output: greater equal | 128 × 256, float64, transposed | 8,586.1 | 5,764.5 | 1.49× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,290.0 | 863.5 | 1.49× faster |
| 2D less with broadcast row | 35,937 × 4, float64/float64 | 166,840.5 | 111,405.3 | 1.50× faster |
| Output reuse: greater **Below 2.0×** | 128 × 256, float64, column-major input and output | 8,620.2 | 5,737.4 | 1.50× faster |
| Output reuse: greater equal **Below 2.0×** | 128 × 256, float64, column-major input and output | 8,646.4 | 5,744.2 | 1.51× faster |
| integer divide | 1,024 elements, int64 | 2,354.7 | 1,564.1 | 1.51× faster |
| Output reuse: equal **Below 2.0×** | 128 × 256, float64, column-major input and output | 8,687.6 | 5,767.1 | 1.51× faster |
| interp | 16 × 16, strided float64 queries, 128 samples | 4,498.7 | 2,983.1 | 1.51× faster |
| 2D subtract with column and row broadcast | 512 × 1 by 8, float64/float64 | 8,180.9 | 5,423.7 | 1.51× faster |
| Output reuse: 2D less with broadcast row **Below 2.0×** | 35,937 × 4, float64/float64 | 166,845.1 | 110,533.2 | 1.51× faster |
| integer true divide | 1,024 elements, int64 | 2,365.5 | 1,565.4 | 1.51× faster |
| divide | 1,024 elements | 936.4 | 619.6 | 1.51× faster |
| argsort | 256 × 64, finite float64, strided axis 0 | 511,813.7 | 337,989.9 | 1.51× faster |
| Column-major output: equal | 128 × 256, float64, transposed | 8,775.1 | 5,794.5 | 1.51× faster |
| Output reuse: Temporary arrays: subtract **Below 2.0×** | 35,937 elements, float64, vector/scalar | 16,628.9 | 10,952.7 | 1.52× faster |
| Output reuse: Temporary arrays: stack **Below 2.0×** | 35,937 elements, float64, two vectors, strided third column | 97,196.5 | 63,990.4 | 1.52× faster |
| true divide | 1,024 elements | 938.6 | 617.9 | 1.52× faster |
| normalize | 1,024 elements | 2,648.5 | 1,742.3 | 1.52× faster |
| Output reuse: power **Below 2.0×** | 8 × 3, float64 | 965.3 | 634.8 | 1.52× faster |
| 2D subtract with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 524,233.8 | 344,575.4 | 1.52× faster |
| 2D subtract with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 471,329.4 | 309,577.5 | 1.52× faster |
| iterable | 3 elements | 128.1 | 84.0 | 1.53× faster |
| Column-major output: greater | 128 × 256, float64, transposed | 8,817.1 | 5,766.4 | 1.53× faster |
| Output reuse: 2D minimum with matrix and column broadcast **Below 2.0×** | 35,937 × 9 by 35,937 × 1, float64/float64 | 363,876.4 | 237,972.8 | 1.53× faster |
| isfinite | 1,024 elements | 640.3 | 418.0 | 1.53× faster |
| sqrt out **Below 2.0×** | 512 elements | 786.9 | 513.7 | 1.53× faster |
| 2D minimum with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 5,398.2 | 3,518.2 | 1.53× faster |
| 2D subtract with column and row broadcast | 512 × 1 by 9, float64/float64 | 9,085.9 | 5,921.4 | 1.53× faster |
| Array method: all | 1,024 elements | 1,301.5 | 847.8 | 1.54× faster |
| Output reuse: 2D subtract with column and row broadcast **Below 2.0×** | 35,937 × 1 by 9, float64/float64 | 529,156.2 | 344,657.1 | 1.54× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,394.5 | 907.5 | 1.54× faster |
| Column-major output: less equal | 128 × 256, float64, transposed | 9,002.9 | 5,818.5 | 1.55× faster |
| Strided predicates: signbit | 4 × 32 × 32, int64, reversed batches, stepped last axis | 3,632.2 | 2,345.6 | 1.55× faster |
| 2D power with broadcast output **Below 2.0×** | 8 × 3, float64/int64, contiguous | 1,372.3 | 882.9 | 1.55× faster |
| Strided predicates: isinf | 128 × 256, float64, transposed, column-major output | 7,136.0 | 4,585.5 | 1.56× faster |
| 2D power with broadcast output **Below 2.0×** | 8 × 3, float64/int64, reversed inputs, strided output | 1,390.6 | 891.5 | 1.56× faster |
| integer subtract | 1,024 elements, int64 | 619.8 | 396.5 | 1.56× faster |
| integer add | 1,024 elements, int64 | 618.3 | 393.9 | 1.57× faster |
| integer operator.true divide | 1,024 elements, int64 | 2,410.6 | 1,535.3 | 1.57× faster |
| Output reuse: 2D subtract with column and row broadcast **Below 2.0×** | 512 × 1 by 9, float64/float64 | 8,914.6 | 5,664.9 | 1.57× faster |
| Output reuse: divmod **Below 2.0×** | 8 × 3, float64 | 1,348.3 | 855.3 | 1.58× faster |
| 2D divide with column and row broadcast | 8 by 35,937 × 1, float64/float64 | 477,645.3 | 302,795.2 | 1.58× faster |
| Output reuse: 2D divide with column and row broadcast **Below 2.0×** | 8 by 35,937 × 1, float64/float64 | 478,737.4 | 303,135.6 | 1.58× faster |
| iterable | 1,024 elements | 131.0 | 82.5 | 1.59× faster |
| Output reuse: 2D subtract with column and row broadcast **Below 2.0×** | 35,937 × 1 by 8, float64/float64 | 491,750.5 | 309,456.6 | 1.59× faster |
| Output reuse: 2D maximum with matrix and column broadcast **Below 2.0×** | 35,937 × 9 by 35,937 × 1, float64/float64 | 365,757.9 | 229,461.7 | 1.59× faster |
| 2D maximum with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 360,737.1 | 226,303.9 | 1.59× faster |
| 2D logical xor with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 9,163.2 | 5,730.4 | 1.60× faster |
| 2D divide with column and row broadcast | 9 by 35,937 × 1, float64/float64 | 540,596.5 | 337,928.1 | 1.60× faster |
| Output reuse: 2D divide with column and row broadcast **Below 2.0×** | 9 by 35,937 × 1, float64/float64 | 541,371.9 | 338,344.4 | 1.60× faster |
| 2D power with broadcast output **Below 2.0×** | 8 × 3, int64/float64, reversed inputs, strided output | 1,440.0 | 899.9 | 1.60× faster |
| 2D power with broadcast output **Below 2.0×** | 8 × 3, int64/float64, contiguous | 1,436.7 | 897.0 | 1.60× faster |
| Output reuse: floor **Below 2.0×** | 128 × 256, float64, column-major input and output | 10,499.9 | 6,553.0 | 1.60× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,955.4 | 1,844.0 | 1.60× faster |
| integer negative | 1,024 elements, int64 | 531.8 | 331.2 | 1.61× faster |
| 2D repeat, axis 0 | 48 × 64, count 2 | 2,195.6 | 1,361.0 | 1.61× faster |
| Output reuse: 2D divide with column and row broadcast **Below 2.0×** | 8 by 512 × 1, float64/float64 | 8,204.5 | 5,078.0 | 1.62× faster |
| arctan | 1,024 elements | 9,793.7 | 6,055.0 | 1.62× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,448.0 | 894.0 | 1.62× faster |
| Output reuse: 2D divide with column and row broadcast **Below 2.0×** | 9 by 512 × 1, float64/float64 | 9,050.2 | 5,563.0 | 1.63× faster |
| Arguments: astype dtype | 512 × 3, float64 | 1,060.0 | 651.3 | 1.63× faster |
| Output reuse: floor divide **Below 2.0×** | 8 × 3, float64 | 801.3 | 491.9 | 1.63× faster |
| Column-major output: floor | 128 × 256, float64, transposed | 10,489.3 | 6,432.0 | 1.63× faster |
| 2D floor divide with broadcast output **Below 2.0×** | 8 × 3, float64/int64, contiguous | 1,236.1 | 758.0 | 1.63× faster |
| 2D divide with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 207,810.9 | 126,883.6 | 1.64× faster |
| 2D divide with column and row broadcast | 9 by 512 × 1, float64/float64 | 9,064.0 | 5,533.0 | 1.64× faster |
| 2D floor divide with broadcast output **Below 2.0×** | 8 × 3, float64/int64, reversed inputs, strided output | 1,245.9 | 759.8 | 1.64× faster |
| 2D divide with column and row broadcast | 8 by 512 × 1, float64/float64 | 8,201.8 | 5,001.2 | 1.64× faster |
| Output reuse: add **Below 2.0×** | 16 × 8, int64, column-major input and output | 539.5 | 328.9 | 1.64× faster |
| Output reuse: multiply **Below 2.0×** | 128 × 256, float64, column-major input and output | 12,908.6 | 7,869.9 | 1.64× faster |
| minimum | 512 × 1, float64 | 645.0 | 393.1 | 1.64× faster |
| random.rand | 1,024 elements | 6,273.0 | 3,821.1 | 1.64× faster |
| Output reuse: 2D divide with matrix and column broadcast **Below 2.0×** | 35,937 × 3 by 35,937 × 1, float64/float64 | 207,685.4 | 126,496.3 | 1.64× faster |
| Column-major output: logical and | 128 × 256, float64, transposed | 37,226.6 | 22,617.9 | 1.65× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 1,230.4 | 746.9 | 1.65× faster |
| Output reuse: 2D logical xor with matrix and column broadcast **Below 2.0×** | 512 × 9 by 512 × 1, float64/float64 | 9,125.7 | 5,534.3 | 1.65× faster |
| Temporary arrays: stack | 35,937 elements, float64, two vectors, strided third column | 94,909.0 | 57,379.5 | 1.65× faster |
| arctan2 | 3 elements | 400.8 | 240.9 | 1.66× faster |
| 2D less with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 391,252.2 | 234,881.9 | 1.67× faster |
| Output reuse: tan **Below 2.0×** | 8 × 3, float64 | 489.0 | 293.5 | 1.67× faster |
| 2D add with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 383,851.5 | 230,384.1 | 1.67× faster |
| 2D less with column and row broadcast | 8 by 35,937 × 1, float64/float64 | 384,610.7 | 230,742.5 | 1.67× faster |
| Output reuse: 2D multiply with matrix and column broadcast **Below 2.0×** | 35,937 × 9 by 35,937 × 1, float64/float64 | 385,444.3 | 231,015.4 | 1.67× faster |
| Output reuse: 2D less with column and row broadcast **Below 2.0×** | 8 by 35,937 × 1, float64/float64 | 384,715.0 | 230,542.3 | 1.67× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 813.2 | 486.4 | 1.67× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,984.8 | 1,782.3 | 1.67× faster |
| Column-major output: subtract | 128 × 256, float64, transposed | 21,944.9 | 13,104.2 | 1.67× faster |
| Strided predicates: signbit | 128 × 256, float64, transposed, column-major output | 6,064.5 | 3,620.7 | 1.67× faster |
| Output reuse: 2D less with column and row broadcast **Below 2.0×** | 35,937 × 1 by 8, float64/float64 | 391,558.2 | 233,290.4 | 1.68× faster |
| 2D maximum with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 5,400.8 | 3,215.2 | 1.68× faster |
| Strided predicates: contains | 4 × 32 × 32, float64, absent value, reversed batches, stepped last axis | 5,420.8 | 3,219.2 | 1.68× faster |
| dot | 32 × 4 × 128 and 16 vectors, float64, stepped inputs | 105,686.8 | 62,655.9 | 1.69× faster |
| 2D multiply with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 383,421.7 | 227,301.3 | 1.69× faster |
| Arguments: round decimals | 8 × 3, float64 | 2,111.9 | 1,251.6 | 1.69× faster |
| Output reuse: add **Below 2.0×** | 128 × 256, float64, column-major input and output | 13,199.4 | 7,820.3 | 1.69× faster |
| Output reuse: sqrt **Below 2.0×** | 4 × 512 × 8, stepped int64 input and float64 output | 21,153.4 | 12,521.7 | 1.69× faster |
| add | 3 elements | 370.0 | 219.0 | 1.69× faster |
| Arguments: empty like shape | 8 × 3, float64 | 377.5 | 223.4 | 1.69× faster |
| Output reuse: 2D less with column and row broadcast **Below 2.0×** | 512 × 1 by 8, float64/float64 | 6,977.9 | 4,121.7 | 1.69× faster |
| Array method: astype | 1,024 elements | 790.2 | 465.5 | 1.70× faster |
| Output reuse: sqrt **Below 2.0×** | 16 × 8, float64, column-major input and output | 535.0 | 315.0 | 1.70× faster |
| in-place floor divide | 1,024 elements | 1,961.5 | 1,154.0 | 1.70× faster |
| 2D less with column and row broadcast | 9 by 35,937 × 1, float64/float64 | 434,904.6 | 255,632.7 | 1.70× faster |
| Output reuse: 2D divide with column and row broadcast **Below 2.0×** | 35,937 × 1 by 9, float64/float64 | 542,131.4 | 318,653.4 | 1.70× faster |
| 2D divide with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 4,088.8 | 2,402.3 | 1.70× faster |
| 2D divide with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 541,147.4 | 317,911.2 | 1.70× faster |
| Output reuse: 2D less with column and row broadcast **Below 2.0×** | 9 by 35,937 × 1, float64/float64 | 435,063.8 | 255,398.5 | 1.70× faster |
| 2D floor divide with broadcast output **Below 2.0×** | 8 × 3, int64/float64, reversed inputs, strided output | 1,311.4 | 769.3 | 1.70× faster |
| Output reuse: remainder **Below 2.0×** | 8 × 3, float64 | 771.6 | 452.4 | 1.71× faster |
| Output reuse: arccos **Below 2.0×** | 8 × 3, float64 | 468.7 | 274.7 | 1.71× faster |
| 2D less with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 436,593.3 | 255,842.2 | 1.71× faster |
| Output reuse: 2D less with column and row broadcast **Below 2.0×** | 35,937 × 1 by 9, float64/float64 | 436,601.1 | 255,801.6 | 1.71× faster |
| inner | 32 × 4 × 128 and 16 vectors, float64, stepped inputs | 106,113.6 | 62,140.0 | 1.71× faster |
| 2D floor divide with broadcast output **Below 2.0×** | 8 × 3, int64/float64, contiguous | 1,305.7 | 763.1 | 1.71× faster |
| Output reuse: 2D minimum with matrix and column broadcast **Below 2.0×** | 512 × 9 by 512 × 1, float64/float64 | 5,418.2 | 3,166.7 | 1.71× faster |
| 2D divide with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 484,076.1 | 282,730.7 | 1.71× faster |
| 2D less with column and row broadcast | 512 × 1 by 8, float64/float64 | 6,984.6 | 4,077.8 | 1.71× faster |
| 2D mod with broadcast output **Below 2.0×** | 8 × 3, float64/int64, reversed inputs, strided output | 1,212.1 | 706.6 | 1.72× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,346.6 | 785.0 | 1.72× faster |
| Output reuse: 2D divide with column and row broadcast **Below 2.0×** | 512 × 1 by 8, float64/float64 | 8,184.2 | 4,768.4 | 1.72× faster |
| 2D remainder with broadcast output **Below 2.0×** | 8 × 3, float64/int64, contiguous | 1,217.8 | 709.4 | 1.72× faster |
| 2D mod with broadcast output **Below 2.0×** | 8 × 3, float64/int64, contiguous | 1,219.0 | 709.4 | 1.72× faster |
| Output reuse: 2D divide with column and row broadcast **Below 2.0×** | 35,937 × 1 by 8, float64/float64 | 486,342.9 | 282,957.2 | 1.72× faster |
| Output reuse: 2D divide with column and row broadcast **Below 2.0×** | 512 × 1 by 9, float64/float64 | 9,096.1 | 5,284.6 | 1.72× faster |
| 2D remainder with broadcast output **Below 2.0×** | 8 × 3, float64/int64, reversed inputs, strided output | 1,218.2 | 706.9 | 1.72× faster |
| 2D subtract with matrix and column broadcast | 35,937 × 1 by 35,937 × 9, float64/float64 | 383,945.4 | 222,468.9 | 1.73× faster |
| 2D less with column and row broadcast | 512 × 1 by 9, float64/float64 | 7,620.2 | 4,397.2 | 1.73× faster |
| Output reuse: abs **Below 2.0×** | 512 × 3, float64 | 715.3 | 412.6 | 1.73× faster |
| ravel multi index | 16 × 16, broadcast, per-axis modes | 3,270.8 | 1,884.9 | 1.74× faster |
| Output reuse: 2D add with matrix and column broadcast **Below 2.0×** | 35,937 × 9 by 35,937 × 1, float64/float64 | 390,317.8 | 224,808.2 | 1.74× faster |
| empty | 3 elements | 167.6 | 96.4 | 1.74× faster |
| 2D minimum with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 3,686.8 | 2,119.7 | 1.74× faster |
| 2D divide with column and row broadcast | 512 × 1 by 9, float64/float64 | 9,095.4 | 5,224.1 | 1.74× faster |
| Output reuse: sin **Below 2.0×** | 8 × 3, float64 | 484.0 | 277.9 | 1.74× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,405.0 | 805.5 | 1.74× faster |
| 2D divide with column and row broadcast | 512 × 1 by 8, float64/float64 | 8,208.3 | 4,701.7 | 1.75× faster |
| 2D less with column and row broadcast | 8 by 512 × 1, float64/float64 | 6,945.5 | 3,974.8 | 1.75× faster |
| dot | 32 × 4 × 128 and 16 vectors, int64, stepped inputs | 155,978.8 | 89,177.1 | 1.75× faster |
| dot | 4 × 4 × 128 and 16 vectors, int64, stepped inputs | 20,213.3 | 11,542.2 | 1.75× faster |
| Column-major output: invert | 128 × 256, int64, transposed | 10,074.3 | 5,752.0 | 1.75× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,429.5 | 816.0 | 1.75× faster |
| Output reuse: cos **Below 2.0×** | 8 × 3, float64 | 466.9 | 266.0 | 1.76× faster |
| sort | 256 × 64, int64, wide range, strided axis 0 | 428,156.1 | 243,810.1 | 1.76× faster |
| inner | 32 × 4 × 128 and 16 vectors, int64, stepped inputs | 155,538.7 | 88,565.0 | 1.76× faster |
| Output reuse: multiply **Below 2.0×** | 16 × 8, float64, column-major input and output | 564.4 | 321.0 | 1.76× faster |
| 2D minimum with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 191,174.9 | 108,621.8 | 1.76× faster |
| subtract | 3 elements | 368.6 | 209.2 | 1.76× faster |
| arcsinh | 3 elements | 411.9 | 233.7 | 1.76× faster |
| Output reuse: multiply **Below 2.0×** | 512 × 3, float64 | 917.9 | 520.7 | 1.76× faster |
| 2D less with column and row broadcast | 9 by 512 × 1, float64/float64 | 7,710.2 | 4,371.2 | 1.76× faster |
| Arguments: empty like shape | 512 × 3, float64 | 417.0 | 235.7 | 1.77× faster |
| Arguments: tobytes order | 512 × 3, float64 | 925.5 | 523.0 | 1.77× faster |
| Order queries: argmax | 256 × 128 float64, axis 1 | 11,870.7 | 6,706.9 | 1.77× faster |
| Output reuse: 2D minimum with matrix and column broadcast **Below 2.0×** | 35,937 × 3 by 35,937 × 1, float64/float64 | 191,348.2 | 108,052.2 | 1.77× faster |
| Typed indices: repeat | 1,024 indices, int64 vector, strided int64 counts | 3,754.3 | 2,116.9 | 1.77× faster |
| Output reuse: rint **Below 2.0×** | 512 × 3, float64 | 694.4 | 391.5 | 1.77× faster |
| zeros | 1,024 elements | 321.1 | 181.0 | 1.77× faster |
| Output reuse: 2D divide with matrix and column broadcast **Below 2.0×** | 512 × 3 by 512 × 1, float64/float64 | 4,052.0 | 2,281.6 | 1.78× faster |
| Output reuse: add **Below 2.0×** | 512 × 3, float64 | 919.6 | 517.2 | 1.78× faster |
| Output reuse: add **Below 2.0×** | 16 × 8, float64, column-major input and output | 617.4 | 346.1 | 1.78× faster |
| sinh | 3 elements | 405.8 | 227.1 | 1.79× faster |
| Output reuse: right shift **Below 2.0×** | 512 × 3, int64 | 1,123.9 | 628.4 | 1.79× faster |
| bincount | 64 × 64, flattened, stepped float64 weights | 9,010.6 | 5,035.6 | 1.79× faster |
| 2D mod with broadcast output **Below 2.0×** | 8 × 3, int64/float64, reversed inputs, strided output | 1,278.3 | 713.6 | 1.79× faster |
| Output reuse: subtract **Below 2.0×** | 512 × 3, float64 | 909.4 | 507.5 | 1.79× faster |
| isinf | 1,024 elements | 631.4 | 351.9 | 1.79× faster |
| 2D remainder with broadcast output **Below 2.0×** | 8 × 3, int64/float64, reversed inputs, strided output | 1,283.1 | 713.7 | 1.80× faster |
| interp | 128 × 128, strided float64 queries, 2 samples | 90,102.5 | 50,081.4 | 1.80× faster |
| Column-major output: add | 16 × 8, int64, transposed | 648.0 | 359.4 | 1.80× faster |
| Output reuse: invert **Below 2.0×** | 128 × 256, int64, column-major input and output | 9,910.7 | 5,489.6 | 1.81× faster |
| 2D mod with broadcast output **Below 2.0×** | 8 × 3, int64/float64, contiguous | 1,291.3 | 714.6 | 1.81× faster |
| 2D remainder with broadcast output **Below 2.0×** | 8 × 3, int64/float64, contiguous | 1,293.4 | 715.4 | 1.81× faster |
| Output reuse: 2D subtract with matrix and column broadcast **Below 2.0×** | 35,937 × 1 by 35,937 × 9, float64/float64 | 393,112.8 | 217,245.6 | 1.81× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 2,745.9 | 1,517.0 | 1.81× faster |
| Output reuse: 2D less with column and row broadcast **Below 2.0×** | 512 × 1 by 9, float64/float64 | 7,554.4 | 4,171.6 | 1.81× faster |
| Output reuse: Temporary arrays: stack **Below 2.0×** | 9,801 elements, float64, two vectors, strided third column | 35,031.6 | 19,338.1 | 1.81× faster |
| Column-major output: bitwise and | 128 × 256, int64, transposed | 13,375.7 | 7,381.7 | 1.81× faster |
| Array method: min | 1,024 elements | 733.3 | 404.1 | 1.81× faster |
| 2D divide with broadcast output **Below 2.0×** | 8 × 3, float64/float64, contiguous | 914.9 | 503.4 | 1.82× faster |
| Column-major output: bitwise xor | 128 × 256, int64, transposed | 13,743.0 | 7,547.8 | 1.82× faster |
| Column-major output: add | 128 × 256, int64, transposed | 13,538.3 | 7,427.4 | 1.82× faster |
| inner | 4 × 4 × 128 and 16 vectors, int64, stepped inputs | 20,719.7 | 11,344.1 | 1.83× faster |
| Output reuse: trunc **Below 2.0×** | 512 × 3, float64 | 703.3 | 384.4 | 1.83× faster |
| Output reuse: 2D less with column and row broadcast **Below 2.0×** | 8 by 512 × 1, float64/float64 | 6,996.0 | 3,820.5 | 1.83× faster |
| size | 1,024 elements | 219.8 | 120.0 | 1.83× faster |
| expm1 | 3 elements | 385.8 | 210.5 | 1.83× faster |
| Output reuse: 2D less with column and row broadcast **Below 2.0×** | 9 by 512 × 1, float64/float64 | 7,661.2 | 4,180.0 | 1.83× faster |
| Typed indices: take | 1,024 indices, transposed int64 matrix, wrap mode | 101,236.1 | 55,233.9 | 1.83× faster |
| size | 3 elements | 220.9 | 120.5 | 1.83× faster |
| 2D true divide with broadcast output **Below 2.0×** | 8 × 3, float64/float64, contiguous | 924.2 | 503.8 | 1.83× faster |
| greater equal | 1,024 elements | 528.2 | 287.9 | 1.83× faster |
| Output reuse: 2D less with broadcast row **Below 2.0×** | 512 × 4, float64/float64 | 3,302.8 | 1,799.7 | 1.84× faster |
| negative | 1,024 elements | 561.6 | 306.0 | 1.84× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 17,910.0 | 9,754.5 | 1.84× faster |
| frombuffer.writable | 3 elements | 240.8 | 131.1 | 1.84× faster |
| Column-major output: bitwise or | 128 × 256, int64, transposed | 13,582.5 | 7,395.1 | 1.84× faster |
| greater | 1,024 elements | 534.1 | 290.3 | 1.84× faster |
| 2D maximum with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 3,679.3 | 1,998.6 | 1.84× faster |
| integer operator.negative | 1,024 elements, int64 | 588.6 | 319.4 | 1.84× faster |
| Truth queries: count nonzero | 512 × 64, float64, packed, axis 0 | 35,340.6 | 19,172.7 | 1.84× faster |
| Array method: max | 1,024 elements | 719.9 | 390.5 | 1.84× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 2,241.1 | 1,215.0 | 1.84× faster |
| Output reuse: negative **Below 2.0×** | 128 × 256, float64, column-major input and output | 9,731.7 | 5,275.5 | 1.84× faster |
| Output reuse: logical xor **Below 2.0×** | 128 × 256, float64, column-major input and output | 36,891.4 | 19,984.3 | 1.85× faster |
| Output reuse: 2D logical and with matrix and column broadcast **Below 2.0×** | 35,937 × 9 by 35,937 × 1, float64/float64 | 557,382.3 | 301,691.2 | 1.85× faster |
| Output reuse: absolute **Below 2.0×** | 128 × 256, float64, column-major input and output | 9,825.1 | 5,313.0 | 1.85× faster |
| frombuffer.writable | 1,024 elements | 242.1 | 130.8 | 1.85× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 18,039.0 | 9,743.5 | 1.85× faster |
| 2D logical and with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 557,852.0 | 300,914.1 | 1.85× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,170.2 | 630.0 | 1.86× faster |
| multiply | 3 elements | 393.7 | 211.4 | 1.86× faster |
| Column-major output: logical xor | 128 × 256, float64, transposed | 37,131.3 | 19,934.4 | 1.86× faster |
| argsort | 256 × 64, int64, wide range, strided axis 0 | 466,806.4 | 250,557.1 | 1.86× faster |
| 2D multiply with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 6,424.6 | 3,440.5 | 1.87× faster |
| Output reuse: 2D add with matrix and column broadcast **Below 2.0×** | 512 × 9 by 512 × 1, float64/float64 | 6,219.6 | 3,325.9 | 1.87× faster |
| log1p | 3 elements | 389.1 | 208.0 | 1.87× faster |
| Array protocol: unpickle | 1,024 int64 elements | 3,300.1 | 1,763.9 | 1.87× faster |
| nvarray | 3 elements | 181.6 | 97.0 | 1.87× faster |
| Output reuse: square **Below 2.0×** | 128 × 256, float64, column-major input and output | 9,951.4 | 5,312.7 | 1.87× faster |
| less equal | 1,024 elements | 534.6 | 285.3 | 1.87× faster |
| not equal | 1,024 elements | 537.8 | 286.7 | 1.88× faster |
| log10 | 3 elements | 392.7 | 209.0 | 1.88× faster |
| Output reuse: add **Below 2.0×** | 128 × 256, int64, column-major input and output | 13,167.7 | 6,999.6 | 1.88× faster |
| integer operator.subtract | 1,024 elements, int64 | 681.0 | 361.9 | 1.88× faster |
| isclose | 128 × 128, strided float64, broadcast column | 71,678.6 | 38,091.4 | 1.88× faster |
| 2D add with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 6,373.6 | 3,382.7 | 1.88× faster |
| Output reuse: 2D multiply with matrix and column broadcast **Below 2.0×** | 512 × 9 by 512 × 1, float64/float64 | 6,249.5 | 3,316.1 | 1.88× faster |
| Output reuse: signbit **Below 2.0×** | 512 × 3, float64 | 544.6 | 288.4 | 1.89× faster |
| Arguments: stack dtype | 512 × 3, float64 | 3,560.6 | 1,884.8 | 1.89× faster |
| less | 1,024 elements | 542.0 | 286.9 | 1.89× faster |
| 2D subtract with broadcast output **Below 2.0×** | 8 × 3, float64/float64, contiguous | 931.4 | 493.0 | 1.89× faster |
| Output reuse: divide **Below 2.0×** | 16 × 8, float64, column-major input and output | 624.7 | 330.5 | 1.89× faster |
| Column-major output: sqrt | 16 × 8, float64, transposed | 644.7 | 340.9 | 1.89× faster |
| Strided predicates: isposinf | 256 × 128, float64, fully reversed | 23,349.9 | 12,334.0 | 1.89× faster |
| empty | 1,024 elements | 221.4 | 116.8 | 1.90× faster |
| zeros | 3 elements | 180.5 | 95.2 | 1.90× faster |
| Output reuse: bitwise and **Below 2.0×** | 128 × 256, int64, column-major input and output | 13,180.2 | 6,947.4 | 1.90× faster |
| log | 3 elements | 381.2 | 200.8 | 1.90× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 1,350.0 | 710.8 | 1.90× faster |
| Output reuse: bitwise or **Below 2.0×** | 128 × 256, int64, column-major input and output | 13,279.2 | 6,983.1 | 1.90× faster |
| Output reuse: 2D subtract with matrix and column broadcast **Below 2.0×** | 512 × 1 by 512 × 9, float64/float64 | 6,225.0 | 3,268.8 | 1.90× faster |
| Output reuse: 2D maximum with matrix and column broadcast **Below 2.0×** | 512 × 9 by 512 × 1, float64/float64 | 5,424.3 | 2,846.6 | 1.91× faster |
| 2D not equal with broadcast output **Below 2.0×** | 512 × 3, float64/int64, contiguous | 2,994.6 | 1,567.8 | 1.91× faster |
| Output reuse: bitwise xor **Below 2.0×** | 128 × 256, int64, column-major input and output | 13,496.4 | 7,062.3 | 1.91× faster |
| arcsin | 3 elements | 382.3 | 200.0 | 1.91× faster |
| 2D maximum with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 190,989.5 | 99,773.1 | 1.91× faster |
| allclose | 128 × 128, strided float64, broadcast column | 73,509.3 | 38,389.0 | 1.91× faster |
| Row scatter | 64 × 48 × 8, int64 to float64, reversed row indices | 11,615.9 | 6,061.6 | 1.92× faster |
| exp | 3 elements | 383.5 | 199.9 | 1.92× faster |
| Output reuse: floor **Below 2.0×** | 16 × 8, float64, column-major input and output | 490.5 | 255.6 | 1.92× faster |
| Output reuse: 2D maximum with matrix and column broadcast **Below 2.0×** | 35,937 × 3 by 35,937 × 1, float64/float64 | 190,803.0 | 99,345.9 | 1.92× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 17,938.0 | 9,333.0 | 1.92× faster |
| 2D less with matrix and column broadcast | 512 × 1 by 512 × 3, float64/float64 | 3,549.3 | 1,843.5 | 1.93× faster |
| Column-major output: absolute | 128 × 256, float64, transposed | 10,102.5 | 5,242.5 | 1.93× faster |
| 2D divide with broadcast output **Below 2.0×** | 512 × 3, float64/int64, reversed inputs, strided output | 3,836.7 | 1,990.1 | 1.93× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,140.9 | 591.6 | 1.93× faster |
| equal | 1,024 elements | 554.4 | 287.4 | 1.93× faster |
| 2D subtract with matrix and column broadcast | 512 × 1 by 512 × 9, float64/float64 | 6,414.7 | 3,320.8 | 1.93× faster |
| Output reuse: add **Below 2.0×** | 1,024 elements, packed float64 | 638.3 | 330.3 | 1.93× faster |
| arctan | 3 elements | 386.0 | 199.7 | 1.93× faster |
| 2D logical and with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 9,172.7 | 4,743.4 | 1.93× faster |
| sin out **Below 2.0×** | 8 elements | 438.4 | 226.6 | 1.93× faster |
| 2D less with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 3,518.4 | 1,816.1 | 1.94× faster |
| Strided predicates: isneginf | 256 × 128, float64, fully reversed | 21,617.1 | 11,156.7 | 1.94× faster |
| 3D vector addition | pre-existing rows | 399.0 | 205.3 | 1.94× faster |
| Column-major output: equal | 16 × 8, float64, transposed | 597.6 | 307.3 | 1.94× faster |
| signbit | 1,024 elements | 575.1 | 295.2 | 1.95× faster |
| 2D vector addition | pre-existing rows | 398.3 | 204.3 | 1.95× faster |
| Column-major output: sqrt | 128 × 256, float64, transposed | 25,203.5 | 12,920.5 | 1.95× faster |
| log2 | 3 elements | 389.3 | 199.5 | 1.95× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,183.0 | 605.3 | 1.95× faster |
| squeeze | 1 × 16 × 64 | 293.8 | 150.2 | 1.96× faster |
| 2D true divide with broadcast output **Below 2.0×** | 512 × 3, float64/int64, reversed inputs, strided output | 3,890.8 | 1,988.7 | 1.96× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 3,037.6 | 1,551.4 | 1.96× faster |
| Column-major output: negative | 128 × 256, float64, transposed | 10,194.4 | 5,205.4 | 1.96× faster |
| Output reuse: isinf **Below 2.0×** | 512 × 3, float64 | 608.5 | 310.2 | 1.96× faster |
| argsort | 64 × 64, bool, strided axis 0 | 27,883.1 | 14,194.3 | 1.96× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 3,793.1 | 1,930.0 | 1.97× faster |
| Output reuse: arctan2 **Below 2.0×** | 8 × 3, float64 | 929.5 | 472.5 | 1.97× faster |
| integer operator.add | 1,024 elements, int64 | 718.1 | 364.6 | 1.97× faster |
| 2D minimum with broadcast row | 512 × 4, float64/float64 | 3,778.8 | 1,913.3 | 1.98× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,148.4 | 581.2 | 1.98× faster |
| 2D add with broadcast output **Below 2.0×** | 8 × 3, float64/float64, contiguous | 939.7 | 475.2 | 1.98× faster |
| Column-major output: greater equal | 16 × 8, float64, transposed | 551.0 | 278.2 | 1.98× faster |
| Strided predicates: isnan | 256 × 128, float64, fully reversed | 9,463.3 | 4,776.0 | 1.98× faster |
| cumprod | 1,024 elements | 5,144.5 | 2,593.8 | 1.98× faster |
| integer remainder | 3 elements, int64 | 383.6 | 193.3 | 1.98× faster |
| integer mod | 3 elements, int64 | 384.0 | 193.5 | 1.99× faster |
| Column-major output: divide | 16 × 8, float64, transposed | 737.6 | 370.8 | 1.99× faster |
| 2D multiply with broadcast output **Below 2.0×** | 8 × 3, float64/float64, contiguous | 941.1 | 472.6 | 1.99× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 18,734.0 | 9,396.5 | 1.99× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 2,264.5 | 1,135.6 | 1.99× faster |
| column stack | 1,024 elements | 2,660.9 | 1,332.8 | 2.00× faster |
| Column-major output: less equal | 16 × 8, float64, transposed | 637.3 | 319.0 | 2.00× faster |
| Output reuse: sqrt **Below 2.0×** | 128 × 256, float64, column-major input and output | 25,014.3 | 12,508.4 | 2.00× faster |
| Output reuse: 2D logical and with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 9,139.6 | 4,567.6 | 2.00× faster |
| isclose | 128 × 128, strided int64, broadcast column | 73,848.8 | 36,788.6 | 2.01× faster |
| random.uniform | 1,024 elements | 7,896.4 | 3,930.4 | 2.01× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,051.9 | 1,518.4 | 2.01× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 443.8 | 220.8 | 2.01× faster |
| 2D add with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 940.1 | 467.6 | 2.01× faster |
| abs | 1,024 elements | 600.3 | 298.2 | 2.01× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,146.9 | 568.7 | 2.02× faster |
| Output reuse: isfinite | 512 × 3, float64 | 630.2 | 312.3 | 2.02× faster |
| absolute | 1,024 elements | 601.0 | 297.8 | 2.02× faster |
| interp.periodic | 1,024 elements | 38,333.0 | 18,990.1 | 2.02× faster |
| 2D multiply with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 932.5 | 461.9 | 2.02× faster |
| Column-major output: not equal | 16 × 8, float64, transposed | 582.7 | 288.6 | 2.02× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 3,077.4 | 1,522.0 | 2.02× faster |
| searchsorted | 1,024 elements | 13,634.0 | 6,738.7 | 2.02× faster |
| 2D minimum with broadcast row | 512 × 3, float64/float64 | 3,750.3 | 1,853.4 | 2.02× faster |
| rint | 1,024 elements | 705.9 | 348.8 | 2.02× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,009.3 | 498.2 | 2.03× faster |
| 2D true divide with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 931.7 | 459.7 | 2.03× faster |
| 2D divide with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 931.5 | 459.3 | 2.03× faster |
| 2D less with broadcast row | 512 × 3, float64/float64 | 3,590.6 | 1,769.4 | 2.03× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 4,118.9 | 2,028.8 | 2.03× faster |
| 3D vector subtraction | pre-existing rows | 397.1 | 195.6 | 2.03× faster |
| Column-major output: greater | 16 × 8, float64, transposed | 632.3 | 311.1 | 2.03× faster |
| frombuffer | 1,024 elements | 255.4 | 125.6 | 2.03× faster |
| 2D vector subtraction | pre-existing rows | 396.0 | 194.7 | 2.03× faster |
| Truth queries: nonzero | 3 × 6 × 4, float64, reversed batches, stepped last axis | 1,320.7 | 649.2 | 2.03× faster |
| 2D subtract with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 928.6 | 456.3 | 2.04× faster |
| 3D vector component-wise multiplication | pre-existing rows | 399.3 | 196.2 | 2.04× faster |
| nvarray | 1,024 elements | 333.9 | 163.8 | 2.04× faster |
| frombuffer | 3 elements | 254.4 | 124.7 | 2.04× faster |
| empty like | 3 elements | 282.3 | 138.3 | 2.04× faster |
| 2D vector component-wise multiplication | pre-existing rows | 398.8 | 195.0 | 2.05× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,006.8 | 492.1 | 2.05× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 4,142.5 | 2,022.0 | 2.05× faster |
| ndim | 1,024 elements | 179.3 | 87.5 | 2.05× faster |
| where(condition): 2d | 8 × 2 | 640.4 | 312.2 | 2.05× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 3,105.0 | 1,513.7 | 2.05× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,591.8 | 776.0 | 2.05× faster |
| Output reuse: 2D minimum with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 3,704.5 | 1,801.7 | 2.06× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 26,190.5 | 12,735.4 | 2.06× faster |
| trunc | 1,024 elements | 710.0 | 345.1 | 2.06× faster |
| ndim | 3 elements | 179.1 | 87.0 | 2.06× faster |
| 2D minimum with broadcast row | 512 × 2, float64/float64 | 3,502.6 | 1,700.5 | 2.06× faster |
| ravel multi index | 64 × 64, broadcast, per-axis modes | 30,801.8 | 14,945.1 | 2.06× faster |
| Output reuse: negative | 16 × 8, float64, column-major input and output | 534.9 | 259.4 | 2.06× faster |
| tan | 3 elements | 341.7 | 165.7 | 2.06× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 1,453.8 | 704.6 | 2.06× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,558.5 | 755.3 | 2.06× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 2,014.0 | 976.0 | 2.06× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 19,027.0 | 9,204.5 | 2.07× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 4,203.8 | 2,032.5 | 2.07× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,198.7 | 578.9 | 2.07× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 1,390.5 | 669.5 | 2.08× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,081.5 | 520.4 | 2.08× faster |
| Array method: flatten | 3 elements | 248.4 | 119.3 | 2.08× faster |
| Strided predicates: isfinite | 16 × 8, float64, transposed, column-major output | 465.0 | 223.2 | 2.08× faster |
| Column-major output: square | 128 × 256, float64, transposed | 10,179.4 | 4,880.9 | 2.09× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,349.9 | 646.5 | 2.09× faster |
| Strided predicates: isposinf | 128 × 256, float64, transposed, column-major output | 17,260.6 | 8,251.4 | 2.09× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 18,387.5 | 8,784.9 | 2.09× faster |
| 2D less with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 176,231.6 | 84,147.6 | 2.09× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,095.4 | 523.0 | 2.09× faster |
| 2D less with matrix and column broadcast | 35,937 × 1 by 35,937 × 3, float64/float64 | 176,182.7 | 84,039.3 | 2.10× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,096.3 | 522.8 | 2.10× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,012.7 | 482.0 | 2.10× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,018.4 | 484.5 | 2.10× faster |
| integer floor divide | 3 elements, int64 | 384.4 | 182.6 | 2.11× faster |
| sin | 3 elements | 342.8 | 162.7 | 2.11× faster |
| cos | 3 elements | 344.4 | 163.5 | 2.11× faster |
| Arguments: interp period | 512 elements | 16,506.0 | 7,835.1 | 2.11× faster |
| integer operator.power | 3 elements, int64 | 386.3 | 183.3 | 2.11× faster |
| Column-major output: bitwise or | 16 × 8, int64, transposed | 581.6 | 275.6 | 2.11× faster |
| Output reuse: 2D less with matrix and column broadcast | 35,937 × 1 by 35,937 × 3, float64/float64 | 176,375.3 | 83,565.3 | 2.11× faster |
| Output reuse: 2D less with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 176,351.2 | 83,542.5 | 2.11× faster |
| Output reuse: greater | 512 × 3, float64 | 739.6 | 349.7 | 2.11× faster |
| Output reuse: greater equal | 512 × 3, float64 | 739.7 | 349.0 | 2.12× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,024.6 | 483.3 | 2.12× faster |
| Output reuse: sqrt | 4 × 4 × 8, stepped int64 input and float64 output | 978.1 | 461.2 | 2.12× faster |
| arccos | 3 elements | 337.2 | 159.0 | 2.12× faster |
| Output reuse: absolute | 16 × 8, float64, column-major input and output | 443.9 | 209.2 | 2.12× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,658.5 | 1,723.9 | 2.12× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,712.0 | 1,745.9 | 2.13× faster |
| Typed indices: take | 32 indices, int64 matrix, reversed 3D int64 indices | 1,219.0 | 572.9 | 2.13× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,107.3 | 520.3 | 2.13× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 19,177.0 | 9,010.0 | 2.13× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 19,399.5 | 9,114.0 | 2.13× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 4,211.8 | 1,978.4 | 2.13× faster |
| 2D true divide with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 4,272.3 | 2,006.6 | 2.13× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 810.3 | 380.3 | 2.13× faster |
| 2D multiply with broadcast row | 512 × 4, float64/float64 | 3,562.6 | 1,671.5 | 2.13× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 4,205.1 | 1,971.3 | 2.13× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,358.3 | 636.4 | 2.13× faster |
| Output reuse: left shift | 512 × 3, int64 | 1,035.8 | 484.9 | 2.14× faster |
| Output reuse: logical not | 16 × 8, float64, column-major input and output | 611.5 | 286.3 | 2.14× faster |
| 2D add with column and row broadcast | 512 × 1 by 8, float64/float64 | 7,276.3 | 3,403.4 | 2.14× faster |
| 2D divide with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 4,291.5 | 2,003.3 | 2.14× faster |
| pow | 3 elements | 413.9 | 193.1 | 2.14× faster |
| power | 3 elements | 414.0 | 193.1 | 2.14× faster |
| integer less | 1,024 elements, int64 | 647.8 | 302.0 | 2.15× faster |
| Array method: copy | 3 elements | 243.3 | 113.3 | 2.15× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 579.2 | 269.1 | 2.15× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,080.8 | 501.1 | 2.16× faster |
| Output reuse: bitwise or | 16 × 8, int64, column-major input and output | 555.9 | 257.5 | 2.16× faster |
| Output reuse: square | 16 × 8, float64, column-major input and output | 498.0 | 230.6 | 2.16× faster |
| Column-major output: logical not | 16 × 8, float64, transposed | 693.5 | 321.1 | 2.16× faster |
| Column-major output: bitwise and | 16 × 8, int64, transposed | 521.7 | 241.5 | 2.16× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,104.0 | 510.6 | 2.16× faster |
| bincount | 16 × 16, flattened, stepped float64 weights | 1,389.3 | 642.3 | 2.16× faster |
| concatenate | 1,024 elements | 1,143.9 | 528.9 | 2.16× faster |
| 2D add with broadcast row | 512 × 4, float64/float64 | 3,537.6 | 1,635.1 | 2.16× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,084.6 | 500.5 | 2.17× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 19,303.0 | 8,904.5 | 2.17× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,084.7 | 1,422.1 | 2.17× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 3,358.6 | 1,547.6 | 2.17× faster |
| Output reuse: negative | 4 × 512 × 8, reversed float64 input and stepped output | 20,478.2 | 9,433.2 | 2.17× faster |
| Output reuse: absolute | 4 × 512 × 8, reversed int64 input and stepped output | 22,599.5 | 10,409.1 | 2.17× faster |
| where(condition): 1d | 8 elements | 369.6 | 170.1 | 2.17× faster |
| floor divide | 1,024 elements | 8,993.2 | 4,137.6 | 2.17× faster |
| Output reuse: invert | 16 × 8, int64, column-major input and output | 514.7 | 236.6 | 2.18× faster |
| Output reuse: bitwise xor | 16 × 8, int64, column-major input and output | 608.8 | 279.7 | 2.18× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 25,937.5 | 11,915.0 | 2.18× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 18,433.5 | 8,450.5 | 2.18× faster |
| Column-major output: logical and | 16 × 8, float64, transposed | 704.0 | 322.6 | 2.18× faster |
| integer less equal | 1,024 elements, int64 | 650.6 | 297.9 | 2.18× faster |
| Typed indices: take | 1,024 indices, reversed float64 vector, Boolean indices | 6,915.4 | 3,164.7 | 2.19× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 563.0 | 257.6 | 2.19× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 18,712.0 | 8,558.5 | 2.19× faster |
| operator.divmod | 3 elements | 978.8 | 447.7 | 2.19× faster |
| Output reuse: positive | 4 × 512 × 8, reversed float64 input and stepped output | 20,487.9 | 9,370.0 | 2.19× faster |
| 2D less with broadcast row | 35,937 × 3, float64/float64 | 167,539.6 | 76,620.1 | 2.19× faster |
| Strided predicates: isinf | 16 × 8, float64, transposed, column-major output | 517.1 | 236.4 | 2.19× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 590.4 | 269.8 | 2.19× faster |
| Output reuse: bitwise and | 16 × 8, int64, column-major input and output | 471.5 | 215.5 | 2.19× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 25,889.0 | 11,830.0 | 2.19× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 25,165.6 | 11,489.5 | 2.19× faster |
| integer greater equal | 1,024 elements, int64 | 656.2 | 299.6 | 2.19× faster |
| Output reuse: nanmin along axis 0 | 512 × 64, float64, finite/NaN | 33,466.9 | 15,261.4 | 2.19× faster |
| Strided predicates: isneginf | 128 × 256, float64, transposed, column-major output | 15,501.2 | 7,068.3 | 2.19× faster |
| integer greater | 1,024 elements, int64 | 658.1 | 300.0 | 2.19× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 23,935.5 | 10,906.0 | 2.19× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 3,412.7 | 1,554.7 | 2.20× faster |
| Arguments: transpose axes | 512 × 3, float64 | 483.1 | 219.8 | 2.20× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 586.1 | 266.7 | 2.20× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 24,104.0 | 10,944.0 | 2.20× faster |
| Column-major output: floor | 16 × 8, float64, transposed | 566.5 | 257.2 | 2.20× faster |
| Output reuse: logical not | 128 × 256, float64, column-major input and output | 22,477.3 | 10,201.2 | 2.20× faster |
| Column-major output: square | 16 × 8, float64, transposed | 631.0 | 286.3 | 2.20× faster |
| Array method: astype | 3 elements | 313.5 | 142.2 | 2.20× faster |
| Column-major output: absolute | 16 × 8, float64, transposed | 497.9 | 225.8 | 2.21× faster |
| Arguments: fromiter count | 8 Python integers | 697.2 | 316.2 | 2.21× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,135.7 | 1,421.0 | 2.21× faster |
| Output reuse: nanmax along axis 0 | 512 × 64, float64, finite/NaN | 33,517.0 | 15,181.4 | 2.21× faster |
| Column-major output: bitwise xor | 16 × 8, int64, transposed | 687.4 | 311.3 | 2.21× faster |
| Arguments: transpose axes | 8 × 3, float64 | 466.1 | 210.4 | 2.22× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,096.1 | 494.4 | 2.22× faster |
| Output reuse: 2D maximum with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 3,726.6 | 1,679.5 | 2.22× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,077.7 | 485.5 | 2.22× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 23,236.6 | 10,466.1 | 2.22× faster |
| Column-major output: less | 16 × 8, float64, transposed | 563.5 | 253.7 | 2.22× faster |
| Output reuse: 2D less with broadcast row | 35,937 × 3, float64/float64 | 167,222.6 | 75,257.8 | 2.22× faster |
| Array protocol: pickle | 1,024 int64 elements | 4,736.3 | 2,131.2 | 2.22× faster |
| integer divmod | 3 elements, int64 | 931.7 | 419.2 | 2.22× faster |
| vector norm: ord=2, axis=0 | 512 elements | 2,314.3 | 1,039.9 | 2.23× faster |
| Column-major output: logical xor | 16 × 8, float64, transposed | 623.6 | 280.2 | 2.23× faster |
| fromiter | 3 elements | 540.6 | 242.9 | 2.23× faster |
| integer maximum | 1,024 elements, int64 | 791.0 | 354.8 | 2.23× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 379.2 | 170.0 | 2.23× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,178.4 | 528.1 | 2.23× faster |
| Column-major output: logical not | 128 × 256, float64, transposed | 22,705.9 | 10,166.1 | 2.23× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,137.3 | 508.9 | 2.23× faster |
| argmax | 1,024 elements | 1,132.8 | 506.9 | 2.23× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 453.0 | 202.4 | 2.24× faster |
| concatenate | 3 elements | 583.8 | 260.8 | 2.24× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,168.1 | 520.5 | 2.24× faster |
| integer multiply | 1,024 elements, int64 | 759.9 | 337.7 | 2.25× faster |
| floor | 3 elements | 338.8 | 150.6 | 2.25× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 16,798.1 | 7,462.9 | 2.25× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 16,775.7 | 7,444.1 | 2.25× faster |
| Output reuse: 2D less with matrix and column broadcast | 512 × 1 by 512 × 3, float64/float64 | 3,481.1 | 1,542.2 | 2.26× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,070.5 | 473.5 | 2.26× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,814.0 | 1,684.0 | 2.26× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,749.0 | 1,654.5 | 2.27× faster |
| reshape | 1,024 elements | 635.7 | 280.4 | 2.27× faster |
| transpose | 16 × 64 | 373.6 | 164.6 | 2.27× faster |
| Column-major output: negative | 16 × 8, float64, transposed | 622.1 | 274.0 | 2.27× faster |
| Output reuse: greater equal | 16 × 8, float64, column-major input and output | 611.0 | 268.8 | 2.27× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,165.7 | 512.4 | 2.28× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 25,824.5 | 11,350.5 | 2.28× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,252.0 | 1,867.5 | 2.28× faster |
| Output reuse: 2D subtract with column and row broadcast | 8 by 512 × 1, float64/float64 | 7,233.5 | 3,176.2 | 2.28× faster |
| Typed indices: take | 1,024 indices, int64 matrix, reversed 3D int64 indices | 4,287.3 | 1,881.7 | 2.28× faster |
| Output reuse: 2D multiply with column and row broadcast | 512 × 1 by 8, float64/float64 | 7,240.1 | 3,177.4 | 2.28× faster |
| Output reuse: not equal | 16 × 8, float64, column-major input and output | 570.9 | 250.3 | 2.28× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,016.9 | 445.8 | 2.28× faster |
| Output reuse: concatenate | 512 × 3, float64 | 5,267.4 | 2,308.5 | 2.28× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 2,297.9 | 1,006.8 | 2.28× faster |
| integer abs | 1,024 elements, int64 | 599.0 | 262.3 | 2.28× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 498.2 | 218.1 | 2.28× faster |
| integer absolute | 1,024 elements, int64 | 598.8 | 262.0 | 2.29× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 775.9 | 339.3 | 2.29× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 8,544.0 | 3,736.0 | 2.29× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 487.1 | 213.0 | 2.29× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 639.0 | 279.0 | 2.29× faster |
| Arguments: astype dtype | 8 × 3, float64 | 339.4 | 148.1 | 2.29× faster |
| Array method: flatten | 1,024 elements | 415.2 | 181.2 | 2.29× faster |
| Temporary arrays: stack | 9,801 elements, float64, two vectors, strided third column | 41,961.1 | 18,311.0 | 2.29× faster |
| degrees | 3 elements | 326.6 | 142.5 | 2.29× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,595.5 | 2,005.3 | 2.29× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 772.5 | 337.1 | 2.29× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 640.1 | 279.2 | 2.29× faster |
| multiply | 1,024 elements | 716.7 | 312.4 | 2.29× faster |
| Output reuse: invert | 4 × 512 × 8, reversed int64 input and stepped output | 21,602.5 | 9,410.1 | 2.30× faster |
| 2D equal with broadcast output | 512 × 3, float64/float64, contiguous | 3,333.5 | 1,451.6 | 2.30× faster |
| deg2rad | 3 elements | 326.3 | 142.1 | 2.30× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 27,567.5 | 11,998.5 | 2.30× faster |
| Array method: copy | 1,024 elements | 421.5 | 183.3 | 2.30× faster |
| rad2deg | 3 elements | 328.7 | 142.9 | 2.30× faster |
| interp | 16 × 16, strided float64 queries, 2 samples | 2,605.5 | 1,132.0 | 2.30× faster |
| ceil | 3 elements | 338.8 | 147.1 | 2.30× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 911.4 | 395.5 | 2.30× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 4,595.7 | 1,994.5 | 2.30× faster |
| Output reuse: less equal | 16 × 8, float64, column-major input and output | 573.6 | 248.9 | 2.30× faster |
| Output reuse: equal | 16 × 8, float64, column-major input and output | 609.9 | 264.5 | 2.31× faster |
| Output reuse: divide | 8 × 3, float64 | 568.6 | 246.5 | 2.31× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,028.2 | 445.6 | 2.31× faster |
| Column-major output: invert | 16 × 8, int64, transposed | 578.0 | 250.4 | 2.31× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,097.9 | 475.6 | 2.31× faster |
| integer operator.remainder | 3 elements, int64 | 406.8 | 176.1 | 2.31× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,628.3 | 2,003.2 | 2.31× faster |
| 2D logical xor with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 271,887.8 | 117,642.5 | 2.31× faster |
| Output reuse: 2D logical xor with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 271,837.5 | 117,415.0 | 2.32× faster |
| radians | 3 elements | 328.6 | 141.9 | 2.32× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 3,985.5 | 1,718.1 | 2.32× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 16,817.8 | 7,248.9 | 2.32× faster |
| hypot | 3 elements | 375.9 | 162.0 | 2.32× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 16,843.4 | 7,254.7 | 2.32× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 1,394.4 | 599.1 | 2.33× faster |
| Slice assignment | 64 × 48 × 8, int64 to float64, reversed middle axis | 22,223.9 | 9,547.0 | 2.33× faster |
| 2D logical or with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 557,400.9 | 239,271.3 | 2.33× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 953.6 | 408.8 | 2.33× faster |
| Output reuse: 2D logical or with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 557,644.1 | 239,037.5 | 2.33× faster |
| Output reuse: 2D less with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 3,489.8 | 1,494.9 | 2.33× faster |
| Arguments: bincount weights | 8 elements | 488.0 | 208.9 | 2.34× faster |
| minimum | 1,024 elements | 660.8 | 282.7 | 2.34× faster |
| 2D tile | 48 × 64, reps (2, 3) | 8,871.2 | 3,793.0 | 2.34× faster |
| maximum | 1,024 elements | 659.3 | 281.1 | 2.35× faster |
| signbit | 3 elements | 371.3 | 158.3 | 2.35× faster |
| atleast 1d | 3 elements | 243.6 | 103.8 | 2.35× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,111.4 | 473.3 | 2.35× faster |
| Output reuse: 2D minimum with broadcast row | 512 × 4, float64/float64 | 3,534.6 | 1,504.4 | 2.35× faster |
| add | 1,024 elements | 742.5 | 315.9 | 2.35× faster |
| Output reuse: less | 16 × 8, float64, column-major input and output | 578.9 | 246.3 | 2.35× faster |
| Output reuse: degrees | 8 × 3, float64 | 340.7 | 144.9 | 2.35× faster |
| array | 3 elements | 319.2 | 135.6 | 2.35× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,267.6 | 1,811.5 | 2.36× faster |
| all | 1,024 elements | 2,035.1 | 862.6 | 2.36× faster |
| where(condition): 1d | 512 elements | 1,427.9 | 605.2 | 2.36× faster |
| integer equal | 1,024 elements, int64 | 575.7 | 244.0 | 2.36× faster |
| Output reuse: greater | 16 × 8, float64, column-major input and output | 597.1 | 252.9 | 2.36× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 835.6 | 353.6 | 2.36× faster |
| 2D logical or with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 9,209.1 | 3,896.7 | 2.36× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,892.5 | 800.5 | 2.36× faster |
| 2D logical xor with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 5,007.5 | 2,116.7 | 2.37× faster |
| Arguments: diff order axis | 512 × 3, float64 | 9,414.6 | 3,976.6 | 2.37× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,107.5 | 467.6 | 2.37× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,099.9 | 464.0 | 2.37× faster |
| atleast 1d | 1,024 elements | 244.0 | 102.9 | 2.37× faster |
| Output reuse: 2D add with broadcast row | 512 × 4, float64/float64 | 3,423.9 | 1,442.8 | 2.37× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 8,836.0 | 3,723.0 | 2.37× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,105.4 | 465.7 | 2.37× faster |
| squared distance | 1,024 elements | 1,693.9 | 713.5 | 2.37× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 4,747.4 | 1,999.1 | 2.37× faster |
| Strided predicates: signbit | 16 × 8, float64, transposed, column-major output | 466.5 | 195.9 | 2.38× faster |
| Array protocol: unpickle | 3 int64 elements | 2,772.0 | 1,164.0 | 2.38× faster |
| isfinite | 3 elements | 385.8 | 161.9 | 2.38× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 953.0 | 399.9 | 2.38× faster |
| integer operator.greater | 1,024 elements, int64 | 697.2 | 292.3 | 2.39× faster |
| Output reuse: add | 8 × 3, float64 | 578.8 | 242.3 | 2.39× faster |
| rint | 3 elements | 365.9 | 153.1 | 2.39× faster |
| Output reuse: negative | 4 × 4 × 8, reversed float64 input and stepped output | 883.7 | 369.3 | 2.39× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,110.2 | 464.0 | 2.39× faster |
| integer operator.less | 1,024 elements, int64 | 700.7 | 292.7 | 2.39× faster |
| Output reuse: logical xor | 16 × 8, float64, column-major input and output | 617.1 | 257.7 | 2.40× faster |
| 2D logical xor with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 655,990.5 | 273,884.0 | 2.40× faster |
| integer operator.less equal | 1,024 elements, int64 | 703.2 | 293.5 | 2.40× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,134.2 | 473.3 | 2.40× faster |
| 2D less with broadcast row | 512 × 2, float64/float64 | 3,401.6 | 1,418.8 | 2.40× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,528.5 | 1,054.4 | 2.40× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,589.6 | 1,079.5 | 2.40× faster |
| Output reuse: 2D logical xor with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 656,951.4 | 273,733.7 | 2.40× faster |
| logical and | 3 elements | 377.4 | 157.2 | 2.40× faster |
| empty like | 1,024 elements | 342.5 | 142.6 | 2.40× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,033.4 | 429.6 | 2.41× faster |
| nanmax | 1,024 elements, finite/NaN | 2,847.7 | 1,183.6 | 2.41× faster |
| diff | 1,024 elements | 2,343.3 | 973.8 | 2.41× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 765.7 | 317.8 | 2.41× faster |
| 2D subtract with column and row broadcast | 8 by 512 × 1, float64/float64 | 8,093.9 | 3,357.7 | 2.41× faster |
| Output reuse: 2D logical xor with column and row broadcast | 512 × 1 by 8, float64/float64 | 10,763.5 | 4,463.1 | 2.41× faster |
| 2D not equal with broadcast output | 512 × 3, float64/float64, contiguous | 3,513.0 | 1,456.5 | 2.41× faster |
| 2D multiply with column and row broadcast | 512 × 1 by 8, float64/float64 | 8,301.5 | 3,439.8 | 2.41× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,144.9 | 473.7 | 2.42× faster |
| Output reuse: logical and | 128 × 256, float64, column-major input and output | 36,982.2 | 15,297.3 | 2.42× faster |
| 2D logical xor with column and row broadcast | 512 × 1 by 8, float64/float64 | 10,745.5 | 4,441.3 | 2.42× faster |
| integer operator.greater equal | 1,024 elements, int64 | 707.8 | 292.5 | 2.42× faster |
| 2D add with column and row broadcast | 512 × 1 by 9, float64/float64 | 8,864.2 | 3,658.7 | 2.42× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 774.4 | 319.5 | 2.42× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 4,760.8 | 1,963.9 | 2.42× faster |
| 2D less with broadcast output | 512 × 3, float64/float64, contiguous | 3,364.8 | 1,387.5 | 2.42× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 835.9 | 344.6 | 2.43× faster |
| 2D logical xor with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 734,842.3 | 302,758.8 | 2.43× faster |
| integer operator.multiply | 1,024 elements, int64 | 797.7 | 328.2 | 2.43× faster |
| Output reuse: 2D logical xor with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 736,040.0 | 302,752.7 | 2.43× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 917.3 | 377.2 | 2.43× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 837.4 | 344.2 | 2.43× faster |
| isnan | 3 elements | 391.7 | 160.9 | 2.43× faster |
| 2D repeat, axis 1 | 8 × 12, count 2 | 1,058.7 | 434.7 | 2.44× faster |
| Output reuse: not equal | 512 × 3, float64 | 742.6 | 304.8 | 2.44× faster |
| 3D vector component-wise division | pre-existing rows | 386.0 | 158.4 | 2.44× faster |
| Output reuse: 2D logical and with column and row broadcast | 512 × 1 by 8, float64/float64 | 10,746.6 | 4,405.6 | 2.44× faster |
| atleast 2d | 3 elements | 471.1 | 193.0 | 2.44× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,804.0 | 1,558.5 | 2.44× faster |
| Output reuse: 2D logical and with column and row broadcast | 512 × 1 by 9, float64/float64 | 11,777.1 | 4,825.0 | 2.44× faster |
| Output reuse: less | 512 × 3, float64 | 740.6 | 303.0 | 2.44× faster |
| 2D divide with broadcast row | 512 × 4, float64/float64 | 4,133.9 | 1,690.1 | 2.45× faster |
| atleast 2d | 1,024 elements | 473.2 | 193.2 | 2.45× faster |
| 2D multiply with column and row broadcast | 512 × 1 by 9, float64/float64 | 9,047.8 | 3,694.0 | 2.45× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,029.6 | 420.3 | 2.45× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,030.5 | 420.5 | 2.45× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 1,106.7 | 451.5 | 2.45× faster |
| transpose | 1 × 3 | 375.6 | 153.1 | 2.45× faster |
| Output reuse: multiply | 8 × 3, float64 | 598.8 | 244.0 | 2.45× faster |
| 2D logical xor with column and row broadcast | 512 × 1 by 9, float64/float64 | 11,842.7 | 4,825.5 | 2.45× faster |
| where(condition): 2d | 512 × 2 | 5,475.3 | 2,229.7 | 2.46× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 912.7 | 371.7 | 2.46× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 924.0 | 376.2 | 2.46× faster |
| fmax | 1,024 elements | 850.0 | 345.8 | 2.46× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,130.2 | 459.5 | 2.46× faster |
| trunc | 3 elements | 382.9 | 155.7 | 2.46× faster |
| bitwise invert | 3 elements | 330.2 | 134.2 | 2.46× faster |
| Column-major output: logical or | 16 × 8, float64, transposed | 637.1 | 258.8 | 2.46× faster |
| Output reuse: 2D logical xor with column and row broadcast | 512 × 1 by 9, float64/float64 | 11,996.5 | 4,872.2 | 2.46× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 1,112.3 | 451.7 | 2.46× faster |
| shape | 3 elements | 205.3 | 83.3 | 2.46× faster |
| Output reuse: 2D logical and with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 657,829.1 | 266,992.5 | 2.46× faster |
| 2D logical and with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 657,730.9 | 266,920.2 | 2.46× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,002.8 | 1,218.2 | 2.47× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,126.9 | 457.2 | 2.47× faster |
| invert | 3 elements | 329.9 | 133.8 | 2.47× faster |
| bitwise not | 3 elements | 330.2 | 133.9 | 2.47× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 4,990.5 | 2,022.8 | 2.47× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 3,722.6 | 1,508.8 | 2.47× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,143.1 | 463.0 | 2.47× faster |
| 2D vector component-wise division | pre-existing rows | 385.1 | 156.0 | 2.47× faster |
| Arguments: tobytes order | 8 × 3, float64 | 359.1 | 145.4 | 2.47× faster |
| isnan | 1,024 elements | 607.7 | 246.0 | 2.47× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,175.9 | 475.9 | 2.47× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,157.9 | 468.4 | 2.47× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 923.4 | 373.3 | 2.47× faster |
| logical and | 1,024 elements | 1,593.8 | 644.1 | 2.47× faster |
| integer minimum | 1,024 elements, int64 | 824.7 | 333.0 | 2.48× faster |
| operator.floordiv | 3 elements | 415.1 | 167.6 | 2.48× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 767.0 | 309.1 | 2.48× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,148.7 | 462.8 | 2.48× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 986.2 | 397.1 | 2.48× faster |
| Output reuse: 2D logical and with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 735,932.5 | 296,306.7 | 2.48× faster |
| 2D subtract with column and row broadcast | 9 by 512 × 1, float64/float64 | 9,009.8 | 3,626.2 | 2.48× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 919.1 | 369.8 | 2.48× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 2,229.3 | 897.1 | 2.49× faster |
| 2D logical and with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 736,874.9 | 296,345.4 | 2.49× faster |
| copysign | 3 elements | 404.4 | 162.5 | 2.49× faster |
| isinf | 3 elements | 394.8 | 158.7 | 2.49× faster |
| Output reuse: subtract | 8 × 3, float64 | 586.1 | 235.4 | 2.49× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 4,812.9 | 1,932.5 | 2.49× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,156.3 | 464.2 | 2.49× faster |
| 2D logical and with column and row broadcast | 512 × 1 by 9, float64/float64 | 11,824.8 | 4,747.2 | 2.49× faster |
| Output reuse: 2D logical or with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 9,153.3 | 3,673.2 | 2.49× faster |
| integer negative | 3 elements, int64 | 338.1 | 135.6 | 2.49× faster |
| in-place right shift | 1,024 elements | 1,276.0 | 512.0 | 2.49× faster |
| Strided predicates: isnan | 4 × 8 × 4, float64, reversed batches, stepped last axis | 826.5 | 331.6 | 2.49× faster |
| Output reuse: less equal | 512 × 3, float64 | 759.2 | 304.3 | 2.50× faster |
| Output reuse: equal | 512 × 3, float64 | 757.5 | 303.5 | 2.50× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,982.5 | 1,194.2 | 2.50× faster |
| 2D logical and with column and row broadcast | 512 × 1 by 8, float64/float64 | 10,812.7 | 4,326.7 | 2.50× faster |
| Overlapping slice assignment | 8 × 31, stepped int64 | 693.1 | 277.3 | 2.50× faster |
| clip | 64 × 64, int64, broadcast array bounds | 11,096.4 | 4,437.2 | 2.50× faster |
| shape | 1,024 elements | 206.1 | 82.3 | 2.51× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,813.0 | 1,521.5 | 2.51× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,162.1 | 2,059.3 | 2.51× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,136.3 | 452.9 | 2.51× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,115.4 | 444.6 | 2.51× faster |
| 2D greater with broadcast output | 512 × 3, float64/float64, contiguous | 3,487.2 | 1,389.4 | 2.51× faster |
| result type | 1,024 elements | 183.5 | 73.1 | 2.51× faster |
| where | 1,024 elements | 1,699.9 | 676.7 | 2.51× faster |
| 2D repeat, axis 1 | 8 × 12, reversed bool, variable counts | 1,247.7 | 496.1 | 2.51× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,159.2 | 2,051.4 | 2.51× faster |
| isscalar | 1,024 elements | 682.4 | 271.2 | 2.52× faster |
| isscalar | 3 elements | 682.5 | 271.1 | 2.52× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,152.8 | 2,047.0 | 2.52× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 911.7 | 362.0 | 2.52× faster |
| diagonal | 32 × 32 | 609.2 | 241.9 | 2.52× faster |
| integer not equal | 1,024 elements, int64 | 612.1 | 243.0 | 2.52× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,769.2 | 702.2 | 2.52× faster |
| frombuffer.offset | 1,024 elements | 482.4 | 191.4 | 2.52× faster |
| result type | 3 elements | 183.5 | 72.8 | 2.52× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,150.3 | 455.8 | 2.52× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 831.4 | 329.4 | 2.52× faster |
| count nonzero | 3 elements | 271.4 | 107.4 | 2.53× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 3,550.0 | 1,404.5 | 2.53× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,871.7 | 740.2 | 2.53× faster |
| Output reuse: 2D add with column and row broadcast | 512 × 1 by 8, float64/float64 | 8,037.3 | 3,178.1 | 2.53× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 5,479.0 | 2,166.5 | 2.53× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 1,051.3 | 415.4 | 2.53× faster |
| sqrt out | 8 elements | 378.9 | 149.5 | 2.53× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,239.5 | 489.0 | 2.53× faster |
| Output reuse: 2D minimum with broadcast row | 512 × 3, float64/float64 | 3,563.7 | 1,404.2 | 2.54× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,153.4 | 2,030.3 | 2.54× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 767.1 | 302.0 | 2.54× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,063.5 | 1,205.0 | 2.54× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,123.6 | 441.7 | 2.54× faster |
| fmin | 1,024 elements | 870.7 | 342.1 | 2.55× faster |
| diagonal | 1 × 3 | 610.8 | 239.4 | 2.55× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 1,222.2 | 479.1 | 2.55× faster |
| Output reuse: 2D add with column and row broadcast | 512 × 1 by 9, float64/float64 | 8,729.9 | 3,421.8 | 2.55× faster |
| Strided predicates: isnan | 16 × 8, float64, transposed, column-major output | 409.3 | 160.4 | 2.55× faster |
| count nonzero | 16,384 values, packed bool | 1,024.8 | 401.6 | 2.55× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/float64, contiguous | 3,440.9 | 1,347.5 | 2.55× faster |
| bitwise invert | 1,024 elements | 525.7 | 205.8 | 2.55× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,077.4 | 1,204.5 | 2.55× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,107.1 | 432.6 | 2.56× faster |
| Output reuse: isnan | 512 × 3, float64 | 578.2 | 225.8 | 2.56× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,230.9 | 2,042.5 | 2.56× faster |
| frombuffer.offset | 3 elements | 488.8 | 190.8 | 2.56× faster |
| interp.unordered | 3 elements | 827.3 | 322.6 | 2.56× faster |
| Output reuse: 2D logical xor with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 5,050.3 | 1,967.5 | 2.57× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 5,513.1 | 2,147.5 | 2.57× faster |
| Truth queries: count nonzero | 8 × 32 × 32, float64, stepped last axis, axis 0 | 14,414.3 | 5,613.3 | 2.57× faster |
| bincount | 3 elements | 376.5 | 146.4 | 2.57× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 848.7 | 329.3 | 2.58× faster |
| reshape | 3 elements | 663.1 | 257.0 | 2.58× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 3,573.2 | 1,383.5 | 2.58× faster |
| squared length | 16,384 values, packed bool | 1,023.6 | 396.2 | 2.58× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,259.6 | 2,030.7 | 2.59× faster |
| Output reuse: 2D subtract with column and row broadcast | 9 by 512 × 1, float64/float64 | 8,879.1 | 3,427.9 | 2.59× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,784.2 | 688.0 | 2.59× faster |
| Output reuse: logical and | 16 × 8, float64, column-major input and output | 794.3 | 306.1 | 2.59× faster |
| Output reuse: logical or | 128 × 256, float64, column-major input and output | 36,983.3 | 14,252.5 | 2.59× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,099.8 | 1,579.2 | 2.60× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,313.0 | 2,046.5 | 2.60× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,225.5 | 2,011.5 | 2.60× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/float64, contiguous | 4,841.0 | 1,861.7 | 2.60× faster |
| round.decimals | 3 elements | 2,415.9 | 928.6 | 2.60× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 17,403.0 | 6,688.0 | 2.60× faster |
| Output reuse: 2D multiply with column and row broadcast | 512 × 1 by 9, float64/float64 | 8,925.7 | 3,429.0 | 2.60× faster |
| around.decimals | 3 elements | 2,380.6 | 914.4 | 2.60× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 1,127.3 | 432.8 | 2.60× faster |
| integer absolute | 3 elements, int64 | 333.8 | 128.0 | 2.61× faster |
| 2D equal with broadcast output | 8 × 3, float64/float64, contiguous | 936.0 | 358.5 | 2.61× faster |
| bitwise not | 1,024 elements | 528.3 | 202.4 | 2.61× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,220.7 | 467.4 | 2.61× faster |
| Output reuse: 2D less with broadcast row | 512 × 3, float64/float64 | 3,411.6 | 1,305.7 | 2.61× faster |
| integer abs | 3 elements, int64 | 334.2 | 127.8 | 2.61× faster |
| Output reuse: concatenate | 8 × 3, float64 | 706.6 | 270.3 | 2.61× faster |
| Output reuse: square | 512 × 3, float64 | 699.6 | 267.5 | 2.62× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,534.5 | 586.6 | 2.62× faster |
| unravel index | 3 elements | 798.3 | 305.1 | 2.62× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 12,814.0 | 4,895.0 | 2.62× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 3,853.2 | 1,471.9 | 2.62× faster |
| Column-major output: logical or | 128 × 256, float64, transposed | 37,239.3 | 14,212.9 | 2.62× faster |
| square | 1,024 elements | 702.3 | 268.0 | 2.62× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 3,579.5 | 1,365.6 | 2.62× faster |
| Output reuse: logical or | 16 × 8, float64, column-major input and output | 626.0 | 238.5 | 2.62× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 836.0 | 318.5 | 2.62× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,134.7 | 432.2 | 2.63× faster |
| nonzero | 3 elements | 507.0 | 193.1 | 2.63× faster |
| Output reuse: 2D minimum with broadcast row | 512 × 2, float64/float64 | 3,436.1 | 1,308.0 | 2.63× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,175.5 | 1,208.0 | 2.63× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,156.1 | 1,200.5 | 2.63× faster |
| dot | 1,024 elements | 615.6 | 234.0 | 2.63× faster |
| Column-major output: add | 128 × 256, float64, transposed | 18,956.4 | 7,203.7 | 2.63× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 4,350.7 | 1,651.3 | 2.63× faster |
| Output reuse: radians | 8 × 3, float64 | 341.1 | 129.4 | 2.63× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,945.5 | 1,876.5 | 2.64× faster |
| integer divide | 3 elements, int64 | 803.1 | 304.6 | 2.64× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 4,428.0 | 1,679.0 | 2.64× faster |
| bitwise xor | 1,024 elements | 678.6 | 257.2 | 2.64× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 684.9 | 259.5 | 2.64× faster |
| sign | 3 elements | 341.7 | 129.5 | 2.64× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,141.8 | 431.9 | 2.64× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 930.9 | 351.6 | 2.65× faster |
| fabs | 3 elements | 370.8 | 139.9 | 2.65× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,414.0 | 2,040.0 | 2.65× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 932.3 | 351.3 | 2.65× faster |
| integer operator.absolute | 1,024 elements, int64 | 670.2 | 252.4 | 2.66× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,142.3 | 1,559.3 | 2.66× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,153.7 | 434.2 | 2.66× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,225.6 | 461.1 | 2.66× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,329.7 | 1,627.7 | 2.66× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 929.0 | 348.9 | 2.66× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,343.9 | 1,631.1 | 2.66× faster |
| Order queries: searchsorted | 64 float64 values, 4 × 4 queries, strided | 1,285.5 | 482.6 | 2.66× faster |
| squeeze | 1 × 3 | 285.3 | 107.1 | 2.66× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 3,023.0 | 1,134.4 | 2.66× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 932.2 | 349.6 | 2.67× faster |
| flip | 1,024 elements | 412.5 | 154.7 | 2.67× faster |
| invert | 1,024 elements | 547.9 | 205.3 | 2.67× faster |
| Arguments: round decimals | 512 × 3, float64 | 3,929.7 | 1,472.4 | 2.67× faster |
| maximum | 3 elements | 381.0 | 142.7 | 2.67× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 695.2 | 260.1 | 2.67× faster |
| flip | 3 elements | 411.3 | 153.9 | 2.67× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 929.3 | 347.6 | 2.67× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,901.0 | 1,833.1 | 2.67× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 934.5 | 348.8 | 2.68× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 3,636.7 | 1,356.9 | 2.68× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,134.1 | 423.1 | 2.68× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,144.1 | 426.4 | 2.68× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,145.0 | 426.5 | 2.68× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 18,093.4 | 6,737.2 | 2.69× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,139.8 | 424.2 | 2.69× faster |
| interp | 3 elements | 850.0 | 316.3 | 2.69× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,151.3 | 428.3 | 2.69× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,302.3 | 1,598.6 | 2.69× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 18,155.7 | 6,744.1 | 2.69× faster |
| copysign | 1,024 elements | 1,342.3 | 498.1 | 2.69× faster |
| minimum | 3 elements | 381.9 | 141.6 | 2.70× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,296.5 | 1,222.0 | 2.70× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,414.0 | 1,264.0 | 2.70× faster |
| fmin.different | 1,024 elements | 815.2 | 301.8 | 2.70× faster |
| fliplr | 1,024 elements | 353.6 | 130.9 | 2.70× faster |
| Output reuse: isneginf | 512 × 3, float64 | 2,047.8 | 757.6 | 2.70× faster |
| integer operator.equal | 1,024 elements, int64 | 629.3 | 232.7 | 2.70× faster |
| 2D subtract with column and row broadcast | 8 by 35,937 × 1, float64/float64 | 466,193.4 | 172,263.1 | 2.71× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,358.1 | 1,239.0 | 2.71× faster |
| matmul | 1,024 elements | 886.4 | 326.3 | 2.72× faster |
| divide | 3 elements | 357.4 | 131.6 | 2.72× faster |
| integer true divide | 3 elements, int64 | 824.9 | 303.6 | 2.72× faster |
| Output reuse: positive | 4 × 4 × 8, reversed float64 input and stepped output | 893.6 | 328.8 | 2.72× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,161.3 | 1,529.2 | 2.72× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,212.4 | 445.5 | 2.72× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 403.5 | 148.2 | 2.72× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,141.0 | 419.0 | 2.72× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,570.5 | 1,311.0 | 2.72× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 641.7 | 235.6 | 2.72× faster |
| Array protocol: pickle | 3 int64 elements | 4,142.3 | 1,520.2 | 2.72× faster |
| 2D repeat, axis 1 | 64 × 48, reversed bool, variable counts | 7,934.2 | 2,911.7 | 2.72× faster |
| true divide | 3 elements | 357.4 | 131.1 | 2.73× faster |
| right shift | 1,024 elements | 756.3 | 277.5 | 2.73× faster |
| Output reuse: 2D divide with broadcast row | 35,937 × 4, float64/float64 | 207,319.2 | 76,029.2 | 2.73× faster |
| 2D less equal with broadcast output | 512 × 3, float64/float64, contiguous | 3,403.6 | 1,247.5 | 2.73× faster |
| 2D less equal with broadcast output | 8 × 3, float64/float64, contiguous | 934.3 | 342.4 | 2.73× faster |
| column stack | 3 elements | 1,605.8 | 588.3 | 2.73× faster |
| 2D not equal with broadcast output | 8 × 3, float64/float64, contiguous | 942.6 | 345.0 | 2.73× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 12,792.0 | 4,682.0 | 2.73× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,625.5 | 1,327.0 | 2.73× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 4,150.4 | 1,518.9 | 2.73× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 3,832.1 | 1,400.7 | 2.74× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,833.5 | 1,400.5 | 2.74× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 917.2 | 334.6 | 2.74× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 4,165.1 | 1,518.9 | 2.74× faster |
| 2D greater with broadcast output | 8 × 3, float64/float64, contiguous | 939.6 | 342.4 | 2.74× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 17,663.1 | 6,434.9 | 2.74× faster |
| Output reuse: 2D multiply with broadcast row | 512 × 4, float64/float64 | 3,957.1 | 1,441.5 | 2.75× faster |
| 2D less with broadcast output | 8 × 3, float64/float64, contiguous | 951.2 | 345.6 | 2.75× faster |
| fmax | 3 elements | 437.0 | 158.6 | 2.76× faster |
| sqrt | 3 elements | 327.7 | 118.9 | 2.76× faster |
| Output reuse: invert | 4 × 4 × 8, reversed int64 input and stepped output | 895.0 | 324.8 | 2.76× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/float64, contiguous | 935.2 | 339.2 | 2.76× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,195.4 | 1,521.1 | 2.76× faster |
| Output reuse: 2D divide with broadcast row | 512 × 4, float64/float64 | 3,998.6 | 1,448.1 | 2.76× faster |
| 2D add with broadcast row | 512 × 3, float64/int64 | 4,631.8 | 1,677.0 | 2.76× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,208.3 | 1,521.4 | 2.77× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,193.0 | 1,154.1 | 2.77× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 17,627.7 | 6,364.2 | 2.77× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,520.0 | 1,270.5 | 2.77× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,202.8 | 434.1 | 2.77× faster |
| Output reuse: add | 32,768 elements, packed float64 | 16,789.5 | 6,057.7 | 2.77× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,060.3 | 382.6 | 2.77× faster |
| 2D divide with broadcast row | 35,937 × 4, float64/float64 | 211,647.1 | 76,362.1 | 2.77× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 18,257.5 | 6,571.0 | 2.78× faster |
| arange | 3 elements | 354.2 | 127.4 | 2.78× faster |
| arange | 1,024 elements | 660.2 | 237.4 | 2.78× faster |
| 2D add with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 469,359.8 | 168,788.6 | 2.78× faster |
| integer positive | 3 elements, int64 | 332.7 | 119.5 | 2.78× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,140.7 | 409.8 | 2.78× faster |
| 2D multiply with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 469,970.0 | 168,805.1 | 2.78× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,263.5 | 2,249.5 | 2.78× faster |
| Arguments: take clip | 512 × 3, float64 | 2,406.7 | 864.3 | 2.78× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,052.8 | 377.9 | 2.79× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,354.0 | 2,280.5 | 2.79× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,067.8 | 383.2 | 2.79× faster |
| fliplr | 3 elements | 354.2 | 127.1 | 2.79× faster |
| Output reuse: cumsum | 512 × 32, float64, reversed, flattened | 45,613.2 | 16,362.3 | 2.79× faster |
| 2D add with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 520,413.4 | 186,676.0 | 2.79× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,053.5 | 377.9 | 2.79× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,058.0 | 379.4 | 2.79× faster |
| 2D subtract with column and row broadcast | 9 by 35,937 × 1, float64/float64 | 520,554.5 | 186,635.5 | 2.79× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 917.6 | 328.9 | 2.79× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 5,214.3 | 1,868.3 | 2.79× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 919.1 | 329.2 | 2.79× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,784.0 | 1,355.0 | 2.79× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,048.5 | 375.0 | 2.80× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,069.4 | 382.4 | 2.80× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 17,109.5 | 6,106.5 | 2.80× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,370.0 | 1,202.5 | 2.80× faster |
| left shift | 1,024 elements | 684.5 | 244.0 | 2.81× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,185.9 | 422.4 | 2.81× faster |
| positive | 3 elements | 334.7 | 119.2 | 2.81× faster |
| integer maximum | 3 elements, int64 | 372.7 | 132.7 | 2.81× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 7,861.5 | 2,798.0 | 2.81× faster |
| in-place left shift | 1,024 elements | 1,121.0 | 399.0 | 2.81× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,799.1 | 996.2 | 2.81× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 4,255.0 | 1,513.9 | 2.81× faster |
| Output reuse: 2D add with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 526,166.4 | 187,049.3 | 2.81× faster |
| 2D multiply with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 525,373.0 | 186,727.9 | 2.81× faster |
| Output reuse: absolute | 4 × 4 × 8, reversed int64 input and stepped output | 905.0 | 321.6 | 2.81× faster |
| floor divide | 3 elements | 392.0 | 139.2 | 2.82× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,454.0 | 2,291.1 | 2.82× faster |
| sort | 64 × 64, bool, strided axis 0 | 20,230.4 | 7,176.2 | 2.82× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,412.0 | 2,274.5 | 2.82× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,363.1 | 1,192.6 | 2.82× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 922.5 | 326.9 | 2.82× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,228.2 | 434.9 | 2.82× faster |
| Output reuse: logical not | 8 × 3, float64 | 349.5 | 123.7 | 2.82× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 929.9 | 329.1 | 2.83× faster |
| Output reuse: 2D multiply with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 528,590.3 | 186,927.0 | 2.83× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 688.0 | 243.2 | 2.83× faster |
| Output reuse: 2D subtract with column and row broadcast | 9 by 35,937 × 1, float64/float64 | 528,272.4 | 186,735.9 | 2.83× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,731.8 | 965.2 | 2.83× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,054.9 | 372.6 | 2.83× faster |
| integer operator.not equal | 1,024 elements, int64 | 659.2 | 232.3 | 2.84× faster |
| Output reuse: isposinf | 512 × 3, float64 | 2,683.0 | 945.3 | 2.84× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,331.1 | 1,525.5 | 2.84× faster |
| Output reuse: 2D add with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 480,553.0 | 169,188.4 | 2.84× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,242.5 | 2,197.0 | 2.84× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,674.5 | 1,293.0 | 2.84× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,465.9 | 514.5 | 2.85× faster |
| integer operator.invert | 3 elements, int64 | 351.7 | 123.4 | 2.85× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,237.5 | 1,484.5 | 2.85× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,357.5 | 1,524.5 | 2.86× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,042.3 | 364.2 | 2.86× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,077.2 | 1,424.7 | 2.86× faster |
| logical xor | 3 elements | 371.7 | 129.8 | 2.86× faster |
| negative | 3 elements | 344.2 | 120.1 | 2.87× faster |
| Output reuse: 2D subtract with column and row broadcast | 8 by 35,937 × 1, float64/float64 | 485,606.6 | 169,280.9 | 2.87× faster |
| Output reuse: sign | 512 × 3, float64 | 1,663.4 | 579.7 | 2.87× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 927.7 | 323.3 | 2.87× faster |
| logical xor | 1,024 elements | 1,590.4 | 553.6 | 2.87× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,139.1 | 396.4 | 2.87× faster |
| integer operator.negative | 3 elements, int64 | 357.1 | 124.2 | 2.87× faster |
| Arguments: bincount weights | 512 elements | 1,020.3 | 354.8 | 2.88× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,035.6 | 360.0 | 2.88× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 25,245.9 | 8,776.0 | 2.88× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,180.9 | 410.5 | 2.88× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 17,873.6 | 6,212.4 | 2.88× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,129.1 | 392.4 | 2.88× faster |
| Row scatter | 4 × 4 × 8, int64 to float64, reversed row indices | 1,126.0 | 391.3 | 2.88× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,037.9 | 360.6 | 2.88× faster |
| logical not | 3 elements | 336.1 | 116.7 | 2.88× faster |
| operator.xor | 1,024 elements | 709.8 | 246.2 | 2.88× faster |
| Output reuse: 2D add with broadcast row | 35,937 × 4, float64/float64 | 214,019.2 | 74,212.7 | 2.88× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 1,652.0 | 572.5 | 2.89× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,041.7 | 360.6 | 2.89× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,111.7 | 384.6 | 2.89× faster |
| 2D minimum with column and row broadcast | 512 × 1 by 8, float64/float64 | 7,335.2 | 2,536.4 | 2.89× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,134.2 | 1,428.7 | 2.89× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 1,487.1 | 513.5 | 2.90× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 8,150.5 | 2,813.5 | 2.90× faster |
| 2D divide with broadcast row | 512 × 3, float64/float64 | 4,109.0 | 1,415.9 | 2.90× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,039.6 | 358.2 | 2.90× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,256.1 | 1,121.7 | 2.90× faster |
| Output reuse: vecdot | 8 × 3, float64 | 841.4 | 289.8 | 2.90× faster |
| 2D multiply with broadcast row | 35,937 × 4, float64/float64 | 214,805.6 | 73,967.7 | 2.90× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,159.6 | 399.2 | 2.90× faster |
| 2D not equal with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 958.8 | 329.6 | 2.91× faster |
| Output reuse: 2D multiply with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 491,952.7 | 169,107.3 | 2.91× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,822.4 | 1,657.5 | 2.91× faster |
| integer minimum | 3 elements, int64 | 388.2 | 133.4 | 2.91× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 4,286.0 | 1,471.6 | 2.91× faster |
| hypot | 1,024 elements | 9,177.6 | 3,150.0 | 2.91× faster |
| broadcast arrays | 1,024 elements | 1,082.0 | 371.3 | 2.91× faster |
| squared length | 1,024 elements | 664.6 | 227.9 | 2.92× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,925.5 | 1,689.1 | 2.92× faster |
| 3D vector absolute value | pre-existing rows | 350.6 | 120.2 | 2.92× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,741.4 | 939.3 | 2.92× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,514.0 | 1,546.6 | 2.92× faster |
| 2D vector absolute value | pre-existing rows | 350.4 | 120.0 | 2.92× faster |
| bitwise and | 1,024 elements | 681.0 | 233.1 | 2.92× faster |
| 2D add with broadcast row | 35,937 × 4, float64/float64 | 216,396.1 | 74,014.9 | 2.92× faster |
| 2D less with broadcast row | 35,937 × 2, float64/float64 | 159,510.7 | 54,543.0 | 2.92× faster |
| 2D equal with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 959.2 | 328.0 | 2.92× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,161.5 | 397.0 | 2.93× faster |
| diag | 3 elements | 1,002.8 | 342.4 | 2.93× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,109.5 | 378.8 | 2.93× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,044.1 | 356.3 | 2.93× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,412.1 | 1,163.9 | 2.93× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,967.0 | 1,010.4 | 2.94× faster |
| Output reuse: invert | 512 × 3, int64 | 670.4 | 228.3 | 2.94× faster |
| Order queries: argmax | 8 × 16 float64, axis 1 | 969.0 | 329.9 | 2.94× faster |
| Typed indices: unravel index | 32 indices, strided int64 matrix, C order | 1,784.6 | 607.4 | 2.94× faster |
| Output reuse: 2D multiply with broadcast row | 35,937 × 4, float64/float64 | 215,645.7 | 73,371.6 | 2.94× faster |
| vecdot | 1,024 elements | 804.8 | 273.8 | 2.94× faster |
| Arguments: reshape copy | 8 × 3, float64 | 1,036.7 | 352.7 | 2.94× faster |
| absolute | 3 elements | 351.1 | 119.4 | 2.94× faster |
| Temporary arrays: Weave field evaluation | 35,937 × 3, float64, repeated bent rounded boxes | 252,700,841.8 | 85,921,000.2 | 2.94× faster |
| abs | 3 elements | 351.3 | 119.4 | 2.94× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 25,278.5 | 8,591.0 | 2.94× faster |
| Output reuse: 2D logical or with column and row broadcast | 512 × 1 by 8, float64/float64 | 10,743.6 | 3,650.5 | 2.94× faster |
| bitwise or | 1,024 elements | 676.1 | 229.7 | 2.94× faster |
| 2D less with column and row broadcast | 4 by 512 × 1, float64/float64 | 5,953.6 | 2,020.9 | 2.95× faster |
| 2D less with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 944.2 | 320.4 | 2.95× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,193.1 | 1,422.7 | 2.95× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,107.3 | 375.3 | 2.95× faster |
| Output reuse: 2D logical or with column and row broadcast | 512 × 1 by 9, float64/float64 | 11,813.8 | 3,995.8 | 2.96× faster |
| 2D greater with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 954.6 | 322.5 | 2.96× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,118.7 | 377.7 | 2.96× faster |
| broadcast arrays | 3 elements | 1,078.3 | 364.0 | 2.96× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,099.3 | 371.1 | 2.96× faster |
| 2D less with column and row broadcast | 512 × 1 by 4, float64/float64 | 6,038.7 | 2,037.7 | 2.96× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,461.5 | 1,503.0 | 2.97× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,511.5 | 2,192.4 | 2.97× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 950.3 | 320.0 | 2.97× faster |
| Output reuse: 2D less with broadcast row | 35,937 × 2, float64/float64 | 159,502.0 | 53,702.6 | 2.97× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,747.0 | 1,261.5 | 2.97× faster |
| sign | 1,024 elements | 1,189.9 | 400.5 | 2.97× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,472.0 | 1,168.3 | 2.97× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,121.7 | 377.3 | 2.97× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,124.5 | 378.2 | 2.97× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,208.7 | 405.7 | 2.98× faster |
| argmin | 1,024 elements | 1,130.9 | 379.6 | 2.98× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,628.0 | 1,216.5 | 2.98× faster |
| integer operator.positive | 1,024 elements, int64 | 635.2 | 212.9 | 2.98× faster |
| around.decimals | 1,024 elements | 3,745.7 | 1,253.2 | 2.99× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 3,527.7 | 1,179.4 | 2.99× faster |
| logical not | 1,024 elements | 1,064.4 | 355.5 | 2.99× faster |
| 2D less equal with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 957.0 | 319.5 | 3.00× faster |
| integer power | 3 elements, int64 | 363.3 | 121.3 | 3.00× faster |
| logical or | 3 elements | 374.7 | 125.1 | 3.00× faster |
| integer pow | 3 elements, int64 | 363.8 | 121.4 | 3.00× faster |
| Strided predicates: isinf | 8 × 16, float64, fully reversed | 728.8 | 242.9 | 3.00× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 23,541.9 | 7,841.5 | 3.00× faster |
| fmin | 3 elements | 476.6 | 158.6 | 3.00× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,105.4 | 367.8 | 3.01× faster |
| Output reuse: clip | 512 × 3, float64 | 2,444.0 | 813.1 | 3.01× faster |
| Column-major output: multiply | 128 × 256, float64, transposed | 22,054.7 | 7,337.1 | 3.01× faster |
| 2D logical or with column and row broadcast | 512 × 1 by 8, float64/float64 | 10,838.9 | 3,602.4 | 3.01× faster |
| 2D logical or with column and row broadcast | 512 × 1 by 9, float64/float64 | 11,848.8 | 3,936.8 | 3.01× faster |
| sort | 3 elements, non-monotonic | 825.7 | 274.3 | 3.01× faster |
| Output reuse: sign | 8 × 3, float64 | 347.7 | 115.5 | 3.01× faster |
| Arguments: stack dtype | 8 × 3, float64 | 1,992.5 | 660.8 | 3.02× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 4,260.9 | 1,412.9 | 3.02× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 23,345.9 | 7,741.0 | 3.02× faster |
| in-place floor divide | 3 elements | 924.5 | 306.5 | 3.02× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 1,482.8 | 491.6 | 3.02× faster |
| isneginf | 1,024 elements | 1,825.6 | 605.0 | 3.02× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,306.5 | 1,425.5 | 3.02× faster |
| integer operator.absolute | 3 elements, int64 | 355.7 | 117.7 | 3.02× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 24,973.5 | 8,265.5 | 3.02× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 24,774.5 | 8,197.0 | 3.02× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 363.0 | 120.1 | 3.02× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 7,185.8 | 2,376.8 | 3.02× faster |
| variable-count repeat | 512 elements, int64, contiguous | 14,831.0 | 4,900.0 | 3.03× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,922.5 | 1,295.5 | 3.03× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,520.5 | 1,162.4 | 3.03× faster |
| 2D vector unary plus | pre-existing rows | 354.0 | 116.8 | 3.03× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 3,547.5 | 1,168.5 | 3.04× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 4,253.5 | 1,401.0 | 3.04× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,092.6 | 1,017.0 | 3.04× faster |
| Output reuse: hypot | 8 × 3, float64 | 761.6 | 249.9 | 3.05× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 24,881.5 | 8,156.9 | 3.05× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 3,615.4 | 1,184.6 | 3.05× faster |
| random.rand | 3 elements | 550.1 | 180.1 | 3.05× faster |
| operator.right shift | 1,024 elements | 829.4 | 271.5 | 3.06× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,804.0 | 1,244.0 | 3.06× faster |
| Strided predicates: signbit | 8 × 16, float64, fully reversed | 714.4 | 233.6 | 3.06× faster |
| Overlapping slice assignment | 128 × 31, stepped int64 | 4,785.6 | 1,564.9 | 3.06× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 3,566.7 | 1,164.2 | 3.06× faster |
| Output reuse: 2D less with column and row broadcast | 4 by 512 × 1, float64/float64 | 5,922.4 | 1,933.1 | 3.06× faster |
| Temporary arrays: Weave field evaluation | 9,801 × 3, float64, repeated bent rounded boxes | 63,883,644.2 | 20,824,207.2 | 3.07× faster |
| 2D multiply with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 3,971.8 | 1,294.1 | 3.07× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,114.9 | 363.2 | 3.07× faster |
| vstack | 1,024 elements | 2,489.4 | 810.6 | 3.07× faster |
| 3D vector unary plus | pre-existing rows | 354.5 | 115.4 | 3.07× faster |
| variable-count repeat | 512 elements, int64, reversed | 15,606.5 | 5,075.5 | 3.07× faster |
| Output reuse: signbit | 8 × 3, float64 | 321.4 | 104.5 | 3.08× faster |
| Output reuse: floor | 8 × 3, float64 | 329.7 | 107.1 | 3.08× faster |
| Typed indices: take | 1,024 indices, reversed float64 vector, stepped int64 indices | 7,481.3 | 2,430.2 | 3.08× faster |
| integer positive | 1,024 elements, int64 | 574.2 | 186.2 | 3.08× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 25,696.9 | 8,324.9 | 3.09× faster |
| copy | 3 elements | 432.0 | 139.9 | 3.09× faster |
| operator.matmul | 1,024 elements | 908.2 | 293.8 | 3.09× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,105.9 | 357.7 | 3.09× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,614.0 | 1,168.3 | 3.09× faster |
| Output reuse: invert | 4 × 4 × 8, reversed bool input and stepped output | 908.4 | 293.5 | 3.09× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 3,586.0 | 1,158.5 | 3.10× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,176.1 | 379.8 | 3.10× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 3,423.3 | 1,105.3 | 3.10× faster |
| inner | 1,024 elements | 873.7 | 282.1 | 3.10× faster |
| 2D equal with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 4,560.9 | 1,472.2 | 3.10× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 25,317.5 | 8,162.6 | 3.10× faster |
| squared length | 128 values, packed bool | 245.7 | 79.2 | 3.10× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 637.7 | 205.5 | 3.10× faster |
| integer equal | 3 elements, int64 | 365.6 | 117.6 | 3.11× faster |
| Output reuse: divmod | 512 × 3, float64 | 14,831.1 | 4,772.4 | 3.11× faster |
| Array protocol: reversed | 1,024 int64 elements | 26,414.6 | 8,493.3 | 3.11× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,114.2 | 358.2 | 3.11× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,114.1 | 358.0 | 3.11× faster |
| 2D not equal with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 4,583.3 | 1,472.5 | 3.11× faster |
| Output reuse: floor divide | 512 × 3, float64 | 13,653.1 | 4,383.6 | 3.11× faster |
| ptp | 1,024 elements | 2,507.2 | 804.6 | 3.12× faster |
| Output reuse: sqrt | 8 × 3, float64 | 315.9 | 101.3 | 3.12× faster |
| integer less equal | 3 elements, int64 | 364.9 | 116.9 | 3.12× faster |
| round.decimals | 1,024 elements | 3,828.4 | 1,224.9 | 3.13× faster |
| operator.left shift | 1,024 elements | 741.2 | 237.2 | 3.13× faster |
| integer less | 3 elements, int64 | 365.0 | 116.6 | 3.13× faster |
| bool | scalar 3 | 259.4 | 82.8 | 3.13× faster |
| sum | 4 × 32 × 8 × 8, bool, strided axes (0, 2) | 27,797.5 | 8,873.7 | 3.13× faster |
| bitwise xor | 3 elements | 364.4 | 116.3 | 3.13× faster |
| 2D logical or with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 657,248.0 | 209,684.9 | 3.13× faster |
| Arguments: clip aliases | 512 × 3, float64 | 2,877.0 | 917.8 | 3.13× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 4,160.6 | 1,326.8 | 3.14× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 22,897.6 | 7,301.0 | 3.14× faster |
| integer operator.true divide | 3 elements, int64 | 856.0 | 272.9 | 3.14× faster |
| Output reuse: 2D logical or with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 659,557.5 | 209,998.0 | 3.14× faster |
| linalg.norm | 24 × 18, float64, ord='nuc' | 39,703.7 | 12,637.6 | 3.14× faster |
| Output reuse: ceil | 8 × 3, float64 | 329.0 | 104.7 | 3.14× faster |
| less equal | 3 elements | 377.7 | 120.2 | 3.14× faster |
| bool | scalar 1,024 | 259.6 | 82.6 | 3.14× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 3,113.7 | 990.0 | 3.15× faster |
| greater | 3 elements | 378.3 | 120.3 | 3.15× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,205.4 | 382.9 | 3.15× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 3,680.2 | 1,168.8 | 3.15× faster |
| not equal | 3 elements | 386.0 | 122.6 | 3.15× faster |
| equal | 3 elements | 379.6 | 120.4 | 3.15× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,073.3 | 974.5 | 3.15× faster |
| Arguments: take wrap | 8 × 3, float64 | 969.1 | 307.1 | 3.16× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,786.5 | 1,516.5 | 3.16× faster |
| Output reuse: isnan | 8 × 3, float64 | 335.3 | 106.2 | 3.16× faster |
| bitwise or | 3 elements | 363.8 | 115.2 | 3.16× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 23,187.4 | 7,341.0 | 3.16× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/float64, contiguous | 949.3 | 300.5 | 3.16× faster |
| integer greater equal | 3 elements, int64 | 365.9 | 115.8 | 3.16× faster |
| 2D minimum with column and row broadcast | 512 × 1 by 4, float64/float64 | 6,188.3 | 1,958.3 | 3.16× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,021.6 | 956.2 | 3.16× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 629.6 | 199.1 | 3.16× faster |
| ix | 1,024 elements | 1,929.9 | 610.4 | 3.16× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,306.0 | 412.7 | 3.16× faster |
| Output reuse: 2D logical or with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 737,233.9 | 232,773.8 | 3.17× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 3,138.9 | 990.9 | 3.17× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,893.5 | 1,229.1 | 3.17× faster |
| remainder | 3 elements | 389.0 | 122.8 | 3.17× faster |
| Output reuse: rint | 8 × 3, float64 | 316.9 | 100.0 | 3.17× faster |
| 2D logical or with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 736,910.0 | 232,338.2 | 3.17× faster |
| nanmin | 1,024 elements, finite/NaN | 2,831.8 | 892.4 | 3.17× faster |
| integer not equal | 3 elements, int64 | 364.7 | 114.9 | 3.17× faster |
| bitwise and | 3 elements | 363.9 | 114.7 | 3.17× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 3,129.0 | 984.8 | 3.18× faster |
| isposinf | 1,024 elements | 2,307.0 | 726.0 | 3.18× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 4,211.6 | 1,324.7 | 3.18× faster |
| eye | 2 × 2 | 1,043.6 | 328.1 | 3.18× faster |
| integer greater | 3 elements, int64 | 366.4 | 115.1 | 3.18× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,688.0 | 1,154.0 | 3.20× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,183.9 | 370.2 | 3.20× faster |
| mod | 3 elements | 390.2 | 121.9 | 3.20× faster |
| variable-count repeat | 512 elements, float64, reversed | 15,615.0 | 4,872.4 | 3.20× faster |
| greater equal | 3 elements | 378.5 | 118.0 | 3.21× faster |
| 2D true divide with broadcast output | 512 × 3, float64/float64, contiguous | 3,830.1 | 1,193.0 | 3.21× faster |
| distance | 1,024 elements | 2,432.8 | 757.3 | 3.21× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,103.5 | 1,277.0 | 3.21× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,303.5 | 405.5 | 3.21× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,779.0 | 1,173.6 | 3.22× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 3,653.7 | 1,133.9 | 3.22× faster |
| flatnonzero | 3 elements | 886.8 | 275.1 | 3.22× faster |
| Arguments: searchsorted right | 512 elements | 986.1 | 305.8 | 3.22× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 3,581.6 | 1,110.5 | 3.23× faster |
| Output reuse: 2D less with broadcast row | 512 × 2, float64/float64 | 3,257.7 | 1,010.0 | 3.23× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,063.9 | 1,259.5 | 3.23× faster |
| integer subtract | 3 elements, int64 | 362.5 | 112.3 | 3.23× faster |
| ix | 3 elements | 1,905.9 | 589.9 | 3.23× faster |
| diag | 32 elements | 1,409.4 | 436.1 | 3.23× faster |
| integer multiply | 3 elements, int64 | 363.1 | 112.3 | 3.23× faster |
| Arguments: clip bounds | 512 × 3, float64 | 2,550.3 | 788.7 | 3.23× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,936.5 | 1,526.0 | 3.24× faster |
| sum | 4 × 4 × 8 × 8, bool, strided axes (0, 2) | 5,437.7 | 1,679.1 | 3.24× faster |
| in-place power | 3 elements | 465.0 | 143.5 | 3.24× faster |
| Arguments: take clip | 8 × 3, float64 | 966.9 | 298.4 | 3.24× faster |
| Output reuse: sum Boolean rows | 512 × 64, bool | 24,689.7 | 7,611.7 | 3.24× faster |
| Output reuse: negative | 8 × 3, float64 | 332.3 | 102.4 | 3.25× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,053.4 | 940.8 | 3.25× faster |
| Output reuse: invert | 8 × 3, int64 | 319.7 | 98.5 | 3.25× faster |
| Strided predicates: signbit | 4 × 8 × 4, int64, reversed batches, stepped last axis | 948.5 | 291.2 | 3.26× faster |
| integer operator.invert | 1,024 elements, int64 | 606.5 | 186.1 | 3.26× faster |
| less | 3 elements | 380.1 | 116.6 | 3.26× faster |
| integer add | 3 elements, int64 | 363.8 | 111.4 | 3.27× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,605.9 | 1,409.8 | 3.27× faster |
| 3D vector negation | pre-existing rows | 363.6 | 111.0 | 3.28× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,398.2 | 1,648.1 | 3.28× faster |
| Output reuse: 2D divide with broadcast row | 512 × 3, float64/float64 | 3,874.4 | 1,181.0 | 3.28× faster |
| 2D greater with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 4,621.4 | 1,407.6 | 3.28× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,487.8 | 452.6 | 3.29× faster |
| 2D multiply with broadcast row | 512 × 3, float64/float64 | 3,975.2 | 1,208.5 | 3.29× faster |
| 2D less with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 4,614.7 | 1,402.3 | 3.29× faster |
| diff | 3 elements | 1,697.8 | 515.3 | 3.29× faster |
| cumsum | 1,024 elements | 3,929.4 | 1,191.2 | 3.30× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,508.3 | 457.2 | 3.30× faster |
| Output reuse: isfinite | 8 × 3, float64 | 336.5 | 102.0 | 3.30× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,599.0 | 1,392.5 | 3.30× faster |
| linspace: dtype=bool | 512 samples | 6,401.7 | 1,937.7 | 3.30× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 1,964.0 | 594.5 | 3.30× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 3,349.9 | 1,013.4 | 3.31× faster |
| variable-count repeat | 512 elements, float64, contiguous | 15,136.5 | 4,578.6 | 3.31× faster |
| 2D vector negation | pre-existing rows | 363.6 | 109.8 | 3.31× faster |
| Output reuse: 2D minimum with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 431,506.7 | 130,333.2 | 3.31× faster |
| 2D divide with broadcast output | 512 × 3, float64/float64, contiguous | 3,967.2 | 1,196.7 | 3.32× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 494.7 | 149.1 | 3.32× faster |
| 2D minimum with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 430,184.2 | 129,620.6 | 3.32× faster |
| array equal | 1,024 elements | 1,713.4 | 515.9 | 3.32× faster |
| Order queries: searchsorted | 64 int64 values, 4 × 4 queries, strided | 1,232.9 | 371.1 | 3.32× faster |
| Output reuse: abs | 8 × 3, float64 | 331.8 | 99.7 | 3.33× faster |
| integer operator.positive | 3 elements, int64 | 373.5 | 112.1 | 3.33× faster |
| right shift | 3 elements | 363.1 | 108.9 | 3.33× faster |
| Output reuse: 2D divide with column and row broadcast | 4 by 512 × 1, float64/float64 | 6,719.0 | 2,014.5 | 3.34× faster |
| 2D add with broadcast output | 512 × 3, float64/float64, contiguous | 3,428.3 | 1,026.7 | 3.34× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,515.0 | 453.7 | 3.34× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 12,501.6 | 3,737.5 | 3.34× faster |
| Order queries: searchsorted | 4,096 int64 values, 32 × 32 queries, strided | 14,975.4 | 4,476.8 | 3.35× faster |
| 2D maximum with column and row broadcast | 512 × 1 by 2, float64/float64 | 5,611.5 | 1,677.1 | 3.35× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,218.1 | 364.0 | 3.35× faster |
| Arguments: unique equal nan | 512 elements | 11,095.0 | 3,315.5 | 3.35× faster |
| Output reuse: isinf | 8 × 3, float64 | 336.9 | 100.5 | 3.35× faster |
| 2D subtract with broadcast output | 512 × 3, float64/float64, contiguous | 3,411.8 | 1,017.0 | 3.35× faster |
| Output reuse: 2D minimum with column and row broadcast | 512 × 1 by 8, float64/float64 | 7,343.5 | 2,188.0 | 3.36× faster |
| Output reuse: Temporary arrays: multiply | 35,937 elements, float64, vector/vector | 25,244.3 | 7,518.2 | 3.36× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 4,487.1 | 1,335.5 | 3.36× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,485.0 | 1,334.4 | 3.36× faster |
| left shift | 3 elements | 368.0 | 109.3 | 3.37× faster |
| copy | 1,024 elements | 706.6 | 209.7 | 3.37× faster |
| rollaxis | 16 × 64 | 621.7 | 184.5 | 3.37× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,433.0 | 1,311.5 | 3.38× faster |
| 2D add with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 3,891.3 | 1,150.6 | 3.38× faster |
| Output reuse: 2D multiply with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 4,022.8 | 1,189.2 | 3.38× faster |
| 2D logical and with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 5,057.3 | 1,494.8 | 3.38× faster |
| Output reuse: cumsum | 512 × 32, float64, transposed, axis 0 | 60,057.1 | 17,710.6 | 3.39× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,913.9 | 564.3 | 3.39× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,574.4 | 1,348.6 | 3.39× faster |
| full | 1,024 elements | 1,038.1 | 305.2 | 3.40× faster |
| 2D multiply with broadcast output | 512 × 3, float64/float64, contiguous | 3,495.9 | 1,025.1 | 3.41× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 12,591.0 | 3,691.5 | 3.41× faster |
| Output reuse: positive | 8 × 3, float64 | 329.5 | 96.6 | 3.41× faster |
| Output reuse: 2D less with column and row broadcast | 4 by 35,937 × 1, float64/float64 | 331,471.1 | 96,896.4 | 3.42× faster |
| integer operator.greater | 3 elements, int64 | 394.7 | 115.2 | 3.42× faster |
| Output reuse: 2D less with column and row broadcast | 512 × 1 by 4, float64/float64 | 6,108.3 | 1,782.4 | 3.43× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 18,296.2 | 5,335.4 | 3.43× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,439.0 | 1,293.5 | 3.43× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,567.5 | 1,331.0 | 3.43× faster |
| linspace: dtype=float64 | 512 samples | 5,716.5 | 1,665.1 | 3.43× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 11,886.5 | 3,457.0 | 3.44× faster |
| linspace: dtype=int64 | 512 samples | 7,230.5 | 2,101.9 | 3.44× faster |
| 2D maximum with column and row broadcast | 512 × 1 by 3, float64/float64 | 5,853.9 | 1,701.6 | 3.44× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,559.0 | 1,325.0 | 3.44× faster |
| 2D less with column and row broadcast | 4 by 35,937 × 1, float64/float64 | 333,955.0 | 97,035.6 | 3.44× faster |
| Array method: prod | 1,024 elements | 1,741.2 | 505.9 | 3.44× faster |
| Array protocol: iter | 1,024 int64 elements | 29,004.5 | 8,424.1 | 3.44× faster |
| 2D divide with column and row broadcast | 4 by 512 × 1, float64/float64 | 6,684.7 | 1,939.9 | 3.45× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 2,444.5 | 709.1 | 3.45× faster |
| cross | 1,024 × 3 | 22,970.7 | 6,661.6 | 3.45× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 723.4 | 209.7 | 3.45× faster |
| 2D logical or with broadcast output | 8 × 3, float64/float64, contiguous | 959.8 | 278.2 | 3.45× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,191.5 | 345.1 | 3.45× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,376.0 | 398.5 | 3.45× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,413.7 | 1,563.5 | 3.46× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 302.7 | 87.4 | 3.46× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 11,739.5 | 3,382.5 | 3.47× faster |
| vector norm: ord=0, axis=0 | 512 elements | 3,121.1 | 899.1 | 3.47× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 3,729.6 | 1,073.5 | 3.47× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 11,606.5 | 3,336.5 | 3.48× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 735.4 | 211.3 | 3.48× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,410.5 | 405.0 | 3.48× faster |
| full like | 1,024 elements | 1,203.6 | 345.5 | 3.48× faster |
| 2D divide with broadcast row | 512 × 2, float64/float64 | 3,762.5 | 1,078.4 | 3.49× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 476.9 | 136.7 | 3.49× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,758.0 | 1,363.5 | 3.49× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,421.5 | 1,265.0 | 3.50× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 4,872.5 | 1,393.5 | 3.50× faster |
| Array method: prod | 3 elements | 681.6 | 194.3 | 3.51× faster |
| Output reuse: round | 512 × 3, float64 | 1,368.2 | 390.1 | 3.51× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 303.7 | 86.6 | 3.51× faster |
| hstack | 1,024 elements | 1,912.0 | 544.8 | 3.51× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,854.3 | 1,095.2 | 3.52× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 6,309.0 | 1,791.6 | 3.52× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 308.5 | 87.5 | 3.52× faster |
| Output reuse: nanmax across strided rows | 512 × 64, float64, step 2 | 76,950.6 | 21,828.6 | 3.53× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,869.9 | 1,096.7 | 3.53× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 476.2 | 134.9 | 3.53× faster |
| eye | 32 × 32 | 1,516.2 | 429.4 | 3.53× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,412.5 | 1,532.5 | 3.53× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,919.8 | 543.1 | 3.53× faster |
| sum | 4 × 32 × 8 × 8, int64, strided axes (0, 2) | 29,580.0 | 8,367.3 | 3.54× faster |
| sum | 4 × 4 × 8 × 8, float64, strided axes (0, 2) | 6,418.9 | 1,815.3 | 3.54× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,511.0 | 1,275.5 | 3.54× faster |
| Array method: min | 3 elements | 526.6 | 148.9 | 3.54× faster |
| 2D subtract with matrix and column broadcast | 512 × 1 by 512 × 3, float64/float64 | 3,882.7 | 1,097.1 | 3.54× faster |
| Output reuse: nanmin across strided rows | 512 × 64, float64, step 2 | 77,549.6 | 21,909.4 | 3.54× faster |
| 2D less equal with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 4,556.4 | 1,287.2 | 3.54× faster |
| in-place power | 1,024 elements | 830.4 | 234.5 | 3.54× faster |
| fmin.different | 3 elements | 440.1 | 124.3 | 3.54× faster |
| sum | 4 × 32 × 8 × 8, float64, strided axes (0, 2) | 31,113.8 | 8,782.4 | 3.54× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 12,912.5 | 3,644.6 | 3.54× faster |
| Arguments: take wrap | 512 × 3, float64 | 3,089.4 | 871.8 | 3.54× faster |
| 2D maximum with column and row broadcast | 512 × 1 by 9, float64/float64 | 8,048.0 | 2,268.2 | 3.55× faster |
| 2D maximum with column and row broadcast | 512 × 1 by 8, float64/float64 | 7,300.9 | 2,056.3 | 3.55× faster |
| Output reuse: 2D divide with broadcast row | 35,937 × 3, float64/float64 | 198,284.4 | 55,766.1 | 3.56× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 306.3 | 86.1 | 3.56× faster |
| rollaxis | 1 × 3 | 622.0 | 174.7 | 3.56× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 747.4 | 209.9 | 3.56× faster |
| 2D add with broadcast row | 512 × 3, float64/float64 | 3,980.0 | 1,117.0 | 3.56× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 298.6 | 83.8 | 3.56× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,441.5 | 1,523.1 | 3.57× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 11,945.0 | 3,343.4 | 3.57× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 312.0 | 87.3 | 3.57× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,848.2 | 1,076.4 | 3.57× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,750.0 | 1,328.5 | 3.58× faster |
| trace | 32 × 32 | 1,044.4 | 291.9 | 3.58× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 4,920.5 | 1,375.0 | 3.58× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 951.1 | 265.7 | 3.58× faster |
| 2D add with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 203,602.4 | 56,873.9 | 3.58× faster |
| Output reuse: 2D divide with column and row broadcast | 3 by 512 × 1, float64/float64 | 6,243.5 | 1,743.6 | 3.58× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,821.0 | 1,344.9 | 3.58× faster |
| Output reuse: 2D multiply with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 203,556.9 | 56,720.0 | 3.59× faster |
| Output reuse: fabs | 8 × 3, float64 | 345.3 | 96.2 | 3.59× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 12,817.5 | 3,569.0 | 3.59× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,198.9 | 333.8 | 3.59× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,190.9 | 331.4 | 3.59× faster |
| Output reuse: 2D add with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 203,551.6 | 56,633.3 | 3.59× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 11,968.0 | 3,328.0 | 3.60× faster |
| inner | 4,096 values per vector, 8 × 8 Boolean inner products | 1,218.4 | 338.8 | 3.60× faster |
| 2D maximum with column and row broadcast | 512 × 1 by 4, float64/float64 | 6,242.3 | 1,735.4 | 3.60× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 11,818.0 | 3,284.5 | 3.60× faster |
| Output reuse: 2D add with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 3,988.1 | 1,107.7 | 3.60× faster |
| Truth queries: nonzero | 8 × 32 × 32, float64, reversed batches, stepped last axis | 45,555.6 | 12,639.7 | 3.60× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 6,248.0 | 1,733.5 | 3.60× faster |
| Array method: max | 3 elements | 547.2 | 151.8 | 3.60× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,943.5 | 538.8 | 3.61× faster |
| 2D logical and with broadcast output | 8 × 3, float64/float64, contiguous | 971.1 | 269.1 | 3.61× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 11,058.0 | 3,062.5 | 3.61× faster |
| Typed indices: take | 32 indices, transposed int64 matrix, wrap mode | 7,565.5 | 2,092.7 | 3.62× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 11,699.6 | 3,234.0 | 3.62× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,508.9 | 1,521.5 | 3.62× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,387.1 | 382.8 | 3.62× faster |
| intp | scalar 1,024 | 293.9 | 81.0 | 3.63× faster |
| 2D less with column and row broadcast | 512 × 1 by 3, float64/float64 | 5,667.2 | 1,558.2 | 3.64× faster |
| sum method: out | 8 × 4 × 3, float64 | 1,832.4 | 503.6 | 3.64× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 18,307.5 | 5,031.1 | 3.64× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 13,332.5 | 3,657.5 | 3.65× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 11,253.0 | 3,086.5 | 3.65× faster |
| 2D multiply with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 203,432.6 | 55,768.5 | 3.65× faster |
| integer operator.less | 3 elements, int64 | 394.6 | 108.1 | 3.65× faster |
| vstack | 3 elements | 1,772.4 | 485.6 | 3.65× faster |
| integer operator.greater equal | 3 elements, int64 | 395.8 | 108.4 | 3.65× faster |
| Array method: sum | 1,024 elements | 768.3 | 210.4 | 3.65× faster |
| integer operator.equal | 3 elements, int64 | 394.6 | 108.0 | 3.65× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,574.0 | 1,252.5 | 3.65× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,381.9 | 1,199.5 | 3.65× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,410.5 | 385.6 | 3.66× faster |
| 2D repeat, axis 0 | 8 × 12, count 2 | 938.7 | 256.5 | 3.66× faster |
| integer operator.not equal | 3 elements, int64 | 394.5 | 107.7 | 3.66× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,478.6 | 1,221.0 | 3.67× faster |
| Output reuse: maximum | 512 × 3, float64 | 1,343.4 | 366.2 | 3.67× faster |
| linalg.norm | 1,024 elements | 1,141.4 | 310.3 | 3.68× faster |
| integer operator.less equal | 3 elements, int64 | 394.4 | 107.2 | 3.68× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 12,236.5 | 3,325.5 | 3.68× faster |
| 2D divide with broadcast row | 35,937 × 3, float64/float64 | 200,674.3 | 54,518.6 | 3.68× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,699.0 | 1,274.0 | 3.69× faster |
| 2D subtract with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 3,963.8 | 1,072.5 | 3.70× faster |
| count nonzero | 128 values, packed bool | 245.0 | 66.3 | 3.70× faster |
| stack | 1,024 elements | 2,742.1 | 741.0 | 3.70× faster |
| Array method: any | 3 elements | 1,140.2 | 308.0 | 3.70× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 12,190.0 | 3,287.0 | 3.71× faster |
| sum | 4 × 4 × 8 × 8, int64, strided axes (0, 2) | 5,609.1 | 1,512.2 | 3.71× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 19,602.0 | 5,270.7 | 3.72× faster |
| 2D logical and with broadcast output | 512 × 3, float64/float64, contiguous | 4,896.1 | 1,315.5 | 3.72× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 12,238.6 | 3,285.5 | 3.73× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 1,213.7 | 325.7 | 3.73× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,046.5 | 1,352.0 | 3.73× faster |
| array equal | 3 elements | 1,257.3 | 336.8 | 3.73× faster |
| 2D divide with column and row broadcast | 3 by 512 × 1, float64/float64 | 6,237.3 | 1,670.5 | 3.73× faster |
| ravel multi index | 3 elements | 960.3 | 257.2 | 3.73× faster |
| Output reuse: nanmax across rows | 512 × 64, float64 | 61,889.6 | 16,564.6 | 3.74× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 6,188.5 | 1,656.0 | 3.74× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 1,182.0 | 316.0 | 3.74× faster |
| trace | 1 × 3 | 1,023.3 | 273.3 | 3.74× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,390.6 | 1,172.2 | 3.75× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 11,421.5 | 3,048.0 | 3.75× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,414.6 | 1,177.6 | 3.75× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,398.6 | 1,172.8 | 3.75× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,408.3 | 1,174.9 | 3.75× faster |
| int64 | scalar 1,024 | 305.8 | 81.3 | 3.76× faster |
| linspace: endpoint=False | 512 samples | 4,700.5 | 1,249.5 | 3.76× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,426.3 | 1,176.5 | 3.76× faster |
| Output reuse: 2D logical xor with column and row broadcast | 512 × 1 by 3, float64/float64 | 7,118.0 | 1,889.8 | 3.77× faster |
| int64 | scalar 3 | 306.7 | 81.4 | 3.77× faster |
| intp | scalar 3 | 307.2 | 81.5 | 3.77× faster |
| Output reuse: 2D minimum with column and row broadcast | 512 × 1 by 4, float64/float64 | 6,198.3 | 1,643.4 | 3.77× faster |
| Output reuse: nanmin across rows | 512 × 64, float64 | 62,748.9 | 16,634.6 | 3.77× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,422.2 | 1,171.6 | 3.77× faster |
| clip | 16 × 16, int64, broadcast array bounds | 3,214.4 | 851.5 | 3.78× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,400.5 | 1,430.5 | 3.78× faster |
| 2D minimum with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 356,772.9 | 94,496.3 | 3.78× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 6,180.5 | 1,636.5 | 3.78× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,390.6 | 1,427.2 | 3.78× faster |
| mean | 4 × 32 × 8 × 8, float64, strided axes (0, 2) | 34,018.0 | 9,005.1 | 3.78× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 11,124.9 | 2,944.5 | 3.78× faster |
| Strided predicates: isfinite | 8 × 16, float64, fully reversed | 823.8 | 218.0 | 3.78× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,403.4 | 1,429.1 | 3.78× faster |
| Output reuse: fmax | 512 × 3, float64 | 1,329.6 | 350.9 | 3.79× faster |
| inner | 64 values per vector, 8 × 8 Boolean inner products | 1,257.7 | 331.8 | 3.79× faster |
| 2D logical and with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 271,869.6 | 71,660.5 | 3.79× faster |
| Output reuse: 2D minimum with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 356,999.4 | 94,085.7 | 3.79× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 1,501.5 | 395.5 | 3.80× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 11,075.5 | 2,917.5 | 3.80× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 512 × 1 by 512 × 3, float64/float64 | 4,049.3 | 1,065.9 | 3.80× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,533.5 | 929.5 | 3.80× faster |
| Output reuse: 2D logical and with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 5,088.8 | 1,338.3 | 3.80× faster |
| 2D less with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 338,076.5 | 88,768.8 | 3.81× faster |
| array equiv | 1,024 elements | 2,266.2 | 594.8 | 3.81× faster |
| 2D less with column and row broadcast | 3 by 512 × 1, float64/float64 | 5,699.6 | 1,495.9 | 3.81× faster |
| 2D multiply with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 4,332.4 | 1,135.5 | 3.82× faster |
| Arguments: stack axis | 8 × 3, float64 | 2,198.7 | 576.2 | 3.82× faster |
| Output reuse: 2D logical and with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 271,912.8 | 71,254.2 | 3.82× faster |
| 2D add with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 4,305.1 | 1,127.7 | 3.82× faster |
| Output reuse: 2D less with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 338,163.9 | 88,469.6 | 3.82× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 801.6 | 209.7 | 3.82× faster |
| Output reuse: 2D add with broadcast row | 512 × 3, float64/float64 | 3,798.8 | 993.5 | 3.82× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 12,272.0 | 3,205.5 | 3.83× faster |
| 2D minimum with column and row broadcast | 512 × 1 by 9, float64/float64 | 8,094.5 | 2,114.0 | 3.83× faster |
| Output reuse: invert | 4 × 512 × 8, reversed bool input and stepped output | 19,862.5 | 5,178.9 | 3.84× faster |
| argwhere | 1,024 elements | 5,286.5 | 1,378.4 | 3.84× faster |
| around | 1,024 elements | 1,393.7 | 363.4 | 3.84× faster |
| integer operator.add | 3 elements, int64 | 393.5 | 102.6 | 3.84× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 3,080.3 | 802.8 | 3.84× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 13,769.5 | 3,587.0 | 3.84× faster |
| 2D subtract with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 4,342.2 | 1,131.0 | 3.84× faster |
| outer | 1,024 elements | 11,617.5 | 3,024.1 | 3.84× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 2,222.1 | 577.5 | 3.85× faster |
| integer operator.bitwise and | 3 elements, int64 | 394.4 | 102.3 | 3.85× faster |
| operator.right shift | 3 elements | 394.0 | 102.1 | 3.86× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,590.9 | 930.0 | 3.86× faster |
| Strided predicates: isfinite | 128 × 256, float64, transposed, row-major output | 41,453.5 | 10,729.4 | 3.86× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,363.1 | 1,387.7 | 3.86× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 13,859.5 | 3,578.0 | 3.87× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,028.8 | 265.4 | 3.88× faster |
| Output reuse: fmin | 8 × 3, float64 | 610.7 | 157.5 | 3.88× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 13,716.0 | 3,530.5 | 3.89× faster |
| integer operator.subtract | 3 elements, int64 | 390.5 | 100.3 | 3.89× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,912.0 | 1,262.0 | 3.89× faster |
| integer operator.multiply | 3 elements, int64 | 393.4 | 101.0 | 3.89× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,481.5 | 1,664.0 | 3.90× faster |
| Output reuse: 2D divide with broadcast row | 512 × 2, float64/float64 | 3,609.2 | 926.2 | 3.90× faster |
| Output reuse: minimum | 512 × 3, float64 | 1,344.1 | 344.9 | 3.90× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 1,965.3 | 504.1 | 3.90× faster |
| 2D logical and with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 967.3 | 248.0 | 3.90× faster |
| Output reuse: fmax | 8 × 3, float64 | 591.1 | 151.5 | 3.90× faster |
| Output reuse: 2D multiply with broadcast row | 512 × 3, float64/float64 | 3,897.9 | 998.5 | 3.90× faster |
| 2D logical xor with column and row broadcast | 512 × 1 by 3, float64/float64 | 7,184.6 | 1,838.7 | 3.91× faster |
| Slice assignment | 4 × 4 × 8, int64 to float64, reversed middle axis | 495.4 | 126.6 | 3.91× faster |
| operator.left shift | 3 elements | 400.0 | 102.2 | 3.91× faster |
| Output reuse: fmin | 512 × 3, float64 | 1,365.7 | 348.6 | 3.92× faster |
| Output reuse: 2D divide with column and row broadcast | 512 × 1 by 4, float64/float64 | 6,726.0 | 1,716.7 | 3.92× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 1,903.3 | 485.4 | 3.92× faster |
| integer operator.bitwise or | 3 elements, int64 | 400.7 | 102.1 | 3.92× faster |
| 2D vector addition | indexed row, tuple as right operand | 847.9 | 215.9 | 3.93× faster |
| Output reuse: 2D logical and with column and row broadcast | 512 × 1 by 4, float64/float64 | 8,081.7 | 2,055.7 | 3.93× faster |
| 2D vector addition | indexed row, tuple as left operand | 840.1 | 213.6 | 3.93× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 12,832.0 | 3,259.5 | 3.94× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 3,347.0 | 849.6 | 3.94× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 7,061.5 | 1,790.0 | 3.94× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 832.0 | 210.8 | 3.95× faster |
| Strided predicates: isnan | 8 × 16, float64, fully reversed | 765.2 | 193.8 | 3.95× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 1,924.7 | 486.9 | 3.95× faster |
| round | 1,024 elements | 1,276.3 | 322.3 | 3.96× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 849.6 | 214.5 | 3.96× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 13,005.5 | 3,274.9 | 3.97× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 4,031.8 | 1,013.8 | 3.98× faster |
| 2D logical or with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 964.9 | 242.5 | 3.98× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 525.1 | 132.0 | 3.98× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 544.7 | 136.8 | 3.98× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 1,018.4 | 255.8 | 3.98× faster |
| operator.xor | 3 elements | 413.8 | 103.7 | 3.99× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,297.5 | 575.5 | 3.99× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.9 | 300.6 | 3.99× faster |
| Output reuse: argmax | 8 × 3, float64 | 844.7 | 211.4 | 4.00× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 853.4 | 213.5 | 4.00× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,944.0 | 1,236.5 | 4.00× faster |
| 2D minimum with column and row broadcast | 512 × 1 by 3, float64/float64 | 5,862.9 | 1,466.2 | 4.00× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,243.0 | 560.5 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,049.8 | 262.0 | 4.01× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 851.4 | 212.5 | 4.01× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 3,850.0 | 960.1 | 4.01× faster |
| identity | 2 × 2 | 1,413.6 | 352.5 | 4.01× faster |
| Truth queries: argwhere | 8 × 32 × 32, float64, reversed batches, stepped last axis | 49,128.5 | 12,239.2 | 4.01× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 524.9 | 130.7 | 4.02× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,430.6 | 605.0 | 4.02× faster |
| Output reuse: argmin | 8 × 3, float64 | 838.9 | 208.8 | 4.02× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 12,430.5 | 3,092.5 | 4.02× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,067.4 | 265.3 | 4.02× faster |
| Output reuse: 2D maximum with column and row broadcast | 512 × 1 by 2, float64/float64 | 5,640.5 | 1,401.9 | 4.02× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 1,029.2 | 255.8 | 4.02× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 7,411.5 | 1,840.5 | 4.03× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,247.2 | 309.7 | 4.03× faster |
| linspace: retstep=True | 512 samples | 5,460.0 | 1,355.0 | 4.03× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,311.0 | 573.5 | 4.03× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 21,598.5 | 5,351.0 | 4.04× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 5,071.5 | 1,254.0 | 4.04× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,469.1 | 610.5 | 4.04× faster |
| Arguments: stack axis | 512 × 3, float64 | 5,352.8 | 1,323.0 | 4.05× faster |
| Arguments: searchsorted right | 8 elements | 937.2 | 231.6 | 4.05× faster |
| 2D repeat, axis 1 | 48 × 64, count 2 | 6,731.8 | 1,662.6 | 4.05× faster |
| Output reuse: 2D logical xor with column and row broadcast | 512 × 1 by 4, float64/float64 | 8,066.0 | 1,990.4 | 4.05× faster |
| 3D vector addition | indexed row, tuple as left operand | 865.7 | 213.6 | 4.05× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,444.5 | 1,589.5 | 4.05× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,360.5 | 582.0 | 4.06× faster |
| full | 3 elements | 734.5 | 181.1 | 4.06× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 938.0 | 231.2 | 4.06× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,171.7 | 288.5 | 4.06× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 35,937 × 1 by 35,937 × 3, float64/float64 | 203,812.2 | 50,141.7 | 4.06× faster |
| 2D maximum with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 319,086.8 | 78,482.7 | 4.07× faster |
| 2D multiply with broadcast row | 512 × 2, float64/float64 | 3,412.0 | 839.2 | 4.07× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 939.4 | 231.0 | 4.07× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,211.0 | 297.5 | 4.07× faster |
| Arguments: fromiter count | 512 Python integers | 10,218.5 | 2,509.4 | 4.07× faster |
| squared length | 128 values, stepped bool | 278.9 | 68.4 | 4.08× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,184.8 | 290.5 | 4.08× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,375.0 | 582.0 | 4.08× faster |
| 3D vector addition | indexed row, tuple as right operand | 882.7 | 216.3 | 4.08× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 1,023.6 | 250.7 | 4.08× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,118.0 | 1,253.6 | 4.08× faster |
| 2D add with column and row broadcast | 512 × 1 by 4, float64/float64 | 6,081.9 | 1,489.3 | 4.08× faster |
| rad2deg | 1,024 elements | 1,737.8 | 425.5 | 4.08× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 872.4 | 213.4 | 4.09× faster |
| Output reuse: 2D divide with column and row broadcast | 2 by 512 × 1, float64/float64 | 5,944.0 | 1,454.3 | 4.09× faster |
| 2D divide with column and row broadcast | 512 × 1 by 4, float64/float64 | 6,740.5 | 1,648.2 | 4.09× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 204,065.8 | 49,883.2 | 4.09× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 862.8 | 210.9 | 4.09× faster |
| 2D divide with column and row broadcast | 4 by 35,937 × 1, float64/float64 | 376,702.5 | 92,069.7 | 4.09× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 861.6 | 210.5 | 4.09× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 13,376.1 | 3,268.0 | 4.09× faster |
| Output reuse: 2D maximum with column and row broadcast | 512 × 1 by 3, float64/float64 | 5,792.4 | 1,414.5 | 4.10× faster |
| amin | 1,024 elements | 1,430.8 | 349.3 | 4.10× faster |
| Arguments: index tuple | 512 × 3, float64 | 1,633.8 | 398.5 | 4.10× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 21,391.5 | 5,214.9 | 4.10× faster |
| 2D less with column and row broadcast | 512 × 1 by 2, float64/float64 | 5,523.8 | 1,345.2 | 4.11× faster |
| degrees | 1,024 elements | 1,730.1 | 420.9 | 4.11× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,075.2 | 260.8 | 4.12× faster |
| Output reuse: 2D maximum with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 479,083.4 | 116,129.3 | 4.13× faster |
| Output reuse: 2D divide with column and row broadcast | 4 by 35,937 × 1, float64/float64 | 380,562.4 | 92,176.8 | 4.13× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 19,449.1 | 4,709.9 | 4.13× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,343.0 | 567.1 | 4.13× faster |
| Arguments: index tuple | 8 × 3, float64 | 1,600.2 | 386.2 | 4.14× faster |
| 2D logical and with column and row broadcast | 512 × 1 by 4, float64/float64 | 8,086.9 | 1,951.5 | 4.14× faster |
| ones | 1,024 elements | 1,071.4 | 258.2 | 4.15× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 13,396.0 | 3,228.5 | 4.15× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 5,022.5 | 1,210.0 | 4.15× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 21,498.0 | 5,178.0 | 4.15× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,077.0 | 1,222.0 | 4.15× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,408.0 | 579.6 | 4.15× faster |
| 2D logical and with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 5,197.0 | 1,250.8 | 4.15× faster |
| 2D subtract with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 203,815.5 | 49,049.8 | 4.16× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 848.5 | 204.2 | 4.16× faster |
| 2D subtract with matrix and column broadcast | 35,937 × 1 by 35,937 × 3, float64/float64 | 203,671.8 | 48,992.6 | 4.16× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,392.5 | 575.5 | 4.16× faster |
| Output reuse: 2D maximum with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 318,145.7 | 76,521.9 | 4.16× faster |
| Output reuse: 2D maximum with column and row broadcast | 512 × 1 by 9, float64/float64 | 8,085.2 | 1,943.5 | 4.16× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 890.1 | 213.9 | 4.16× faster |
| clip | 1,024 elements | 2,329.0 | 559.7 | 4.16× faster |
| 2D minimum with broadcast row | 35,937 × 4, float64/float64 | 186,748.3 | 44,873.4 | 4.16× faster |
| logical or | 1,024 elements | 1,595.3 | 383.0 | 4.16× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 22,333.6 | 5,354.5 | 4.17× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 1,139.1 | 272.8 | 4.18× faster |
| 2D divide with column and row broadcast | 2 by 512 × 1, float64/float64 | 5,942.8 | 1,423.3 | 4.18× faster |
| Output reuse: 2D less with column and row broadcast | 3 by 512 × 1, float64/float64 | 5,666.7 | 1,355.3 | 4.18× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,216.8 | 291.0 | 4.18× faster |
| Output reuse: sum | 512 × 3, float64 | 8,827.1 | 2,109.9 | 4.18× faster |
| Array protocol: iter | 3 int64 elements | 575.6 | 137.5 | 4.19× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 21,627.1 | 5,163.0 | 4.19× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,241.0 | 534.9 | 4.19× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,181.6 | 282.0 | 4.19× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 894.7 | 213.5 | 4.19× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,441.0 | 582.5 | 4.19× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 3,518.4 | 837.9 | 4.20× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 923.3 | 219.9 | 4.20× faster |
| 2D maximum with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 330,082.1 | 78,596.1 | 4.20× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,439.9 | 580.5 | 4.20× faster |
| 2D maximum with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 483,319.3 | 114,962.3 | 4.20× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,207.6 | 287.1 | 4.21× faster |
| integer operator.power | 1,024 elements, int64 | 2,431.9 | 577.9 | 4.21× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 6,594.6 | 1,566.2 | 4.21× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 1,067.6 | 253.5 | 4.21× faster |
| Output reuse: copysign | 8 × 3, float64 | 571.7 | 135.7 | 4.21× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,186.3 | 281.6 | 4.21× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 22,089.5 | 5,242.0 | 4.21× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,209.7 | 286.9 | 4.22× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,565.7 | 371.0 | 4.22× faster |
| Output reuse: nanmax across strided rows | 512 × 64, float64, step -1 | 76,390.1 | 18,100.9 | 4.22× faster |
| Output reuse: 2D maximum with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 329,775.5 | 78,122.3 | 4.22× faster |
| 2D minimum with column and row broadcast | 512 × 1 by 2, float64/float64 | 5,616.6 | 1,330.4 | 4.22× faster |
| 2D logical xor with column and row broadcast | 512 × 1 by 4, float64/float64 | 8,238.7 | 1,949.3 | 4.23× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,057.8 | 250.2 | 4.23× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,562.5 | 606.1 | 4.23× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,251.0 | 295.7 | 4.23× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 21,965.5 | 5,190.4 | 4.23× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,190.8 | 281.3 | 4.23× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 3,605.5 | 851.7 | 4.23× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,422.0 | 572.0 | 4.23× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 933.3 | 220.2 | 4.24× faster |
| Output reuse: degrees | 512 × 3, float64 | 2,381.7 | 561.5 | 4.24× faster |
| in-place bitwise xor | 1,024 elements | 1,130.5 | 266.5 | 4.24× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,063.7 | 250.7 | 4.24× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,251.5 | 530.6 | 4.24× faster |
| amax | 1,024 elements | 1,430.2 | 336.9 | 4.24× faster |
| full like | 3 elements | 883.7 | 208.0 | 4.25× faster |
| Arguments: ones like shape | 8 × 3, float64 | 1,152.5 | 271.3 | 4.25× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,187.2 | 279.4 | 4.25× faster |
| argsort | 16 × 64, finite float64, strided axis 0 | 7,119.6 | 1,675.3 | 4.25× faster |
| Output reuse: 2D maximum with column and row broadcast | 512 × 1 by 8, float64/float64 | 7,310.7 | 1,718.8 | 4.25× faster |
| Arguments: full like shape | 8 × 3, float64 | 1,167.1 | 274.2 | 4.26× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 3,647.2 | 856.6 | 4.26× faster |
| Output reuse: nanmax along axis 0 | 8 × 33, float64, finite/NaN | 3,063.3 | 719.1 | 4.26× faster |
| take | 1,024 elements | 2,278.9 | 534.7 | 4.26× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 938.6 | 220.1 | 4.26× faster |
| Output reuse: 2D less with column and row broadcast | 512 × 1 by 3, float64/float64 | 5,673.8 | 1,330.6 | 4.26× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 3,216.5 | 754.0 | 4.27× faster |
| 2D add with broadcast row | 512 × 2, float64/float64 | 3,430.4 | 803.9 | 4.27× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,537.0 | 594.5 | 4.27× faster |
| identity | 32 × 32 | 1,928.8 | 451.7 | 4.27× faster |
| divmod | 3 elements | 943.8 | 220.7 | 4.28× faster |
| array equiv | 3 elements | 1,750.5 | 409.2 | 4.28× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,198.6 | 279.9 | 4.28× faster |
| Output reuse: 2D maximum with column and row broadcast | 512 × 1 by 4, float64/float64 | 6,114.9 | 1,427.2 | 4.28× faster |
| Output reuse: 2D logical xor with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 412,366.2 | 96,200.2 | 4.29× faster |
| linalg.det | 32 × 32 | 9,588.8 | 2,236.5 | 4.29× faster |
| 2D logical or with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 5,013.4 | 1,169.0 | 4.29× faster |
| fromiter | 1,024 elements | 19,976.3 | 4,654.3 | 4.29× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,382.5 | 555.0 | 4.29× faster |
| Output reuse: 2D minimum with broadcast row | 35,937 × 4, float64/float64 | 184,359.7 | 42,877.0 | 4.30× faster |
| 2D less with column and row broadcast | 2 by 512 × 1, float64/float64 | 5,587.9 | 1,298.5 | 4.30× faster |
| 2D logical xor with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 413,173.1 | 95,998.8 | 4.30× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,181.3 | 274.5 | 4.30× faster |
| 2D vector subtraction | existing row, tuple as left operand | 693.0 | 160.8 | 4.31× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,423.0 | 562.0 | 4.31× faster |
| in-place bitwise and | 1,024 elements | 1,121.0 | 260.0 | 4.31× faster |
| positive | 1,024 elements | 804.4 | 186.5 | 4.31× faster |
| determinant | 32 × 32 | 9,700.3 | 2,243.0 | 4.32× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 872.8 | 201.7 | 4.33× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 2,370.9 | 547.8 | 4.33× faster |
| 2D where with broadcast row | 512 × 3, Boolean row mask, float64 and scalar | 5,138.2 | 1,187.2 | 4.33× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,189.2 | 274.7 | 4.33× faster |
| Output reuse: nanmin across strided rows | 512 × 64, float64, step -1 | 77,044.4 | 17,787.2 | 4.33× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 2,896.5 | 668.6 | 4.33× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,507.0 | 578.5 | 4.33× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 21,092.5 | 4,856.5 | 4.34× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,150.3 | 264.7 | 4.35× faster |
| Strided predicates: isfinite | 16 × 8, float64, transposed, row-major output | 871.6 | 200.5 | 4.35× faster |
| 2D maximum with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 429,645.8 | 98,818.7 | 4.35× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 2,846.0 | 654.5 | 4.35× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 21,064.0 | 4,841.0 | 4.35× faster |
| Output reuse: maximum | 8 × 3, float64 | 593.6 | 136.4 | 4.35× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 29,028.0 | 6,663.0 | 4.36× faster |
| interp | 1,024 elements | 7,387.6 | 1,693.7 | 4.36× faster |
| Output reuse: nanmin along axis 0 | 8 × 33, float64, finite/NaN | 3,116.0 | 714.0 | 4.36× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 26,233.4 | 5,999.0 | 4.37× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,321.0 | 530.0 | 4.38× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 5,321.1 | 1,212.7 | 4.39× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,156.6 | 263.5 | 4.39× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,719.0 | 847.0 | 4.39× faster |
| moveaxis | 16 × 64 | 2,073.8 | 471.9 | 4.39× faster |
| interp | 128 × 128, strided float64 queries, 128 samples | 631,180.2 | 143,504.1 | 4.40× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 4,289.2 | 974.4 | 4.40× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 930.0 | 211.2 | 4.40× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 929.7 | 211.1 | 4.40× faster |
| Output reuse: 2D maximum with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 430,576.0 | 97,651.3 | 4.41× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,575.5 | 584.0 | 4.41× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,386.5 | 539.5 | 4.42× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 5,366.0 | 1,213.1 | 4.42× faster |
| 2D multiply with column and row broadcast | 512 × 1 by 4, float64/float64 | 6,704.7 | 1,514.4 | 4.43× faster |
| Output reuse: 2D divide with column and row broadcast | 512 × 1 by 3, float64/float64 | 6,239.8 | 1,407.7 | 4.43× faster |
| meshgrid | two 32-element vectors | 11,489.3 | 2,591.0 | 4.43× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,843.5 | 864.4 | 4.45× faster |
| Output reuse: copysign | 512 × 3, float64 | 1,817.7 | 408.5 | 4.45× faster |
| Output reuse: 2D add with broadcast row | 35,937 × 3, float64/float64 | 194,216.1 | 43,631.0 | 4.45× faster |
| Output reuse: 2D logical or with column and row broadcast | 512 × 1 by 4, float64/float64 | 8,039.5 | 1,802.6 | 4.46× faster |
| Output reuse: nanmax across strided rows | 8 × 33, float64, step -1 | 3,282.6 | 735.7 | 4.46× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 21,186.5 | 4,739.6 | 4.47× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 6,728.4 | 1,504.0 | 4.47× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 21,265.5 | 4,752.9 | 4.47× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 4,728.0 | 1,056.3 | 4.48× faster |
| Output reuse: minimum | 8 × 3, float64 | 611.7 | 136.4 | 4.49× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 21,060.5 | 4,695.0 | 4.49× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 21,133.0 | 4,706.0 | 4.49× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 2,232.4 | 496.8 | 4.49× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 6,732.8 | 1,498.3 | 4.49× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 947.8 | 210.9 | 4.49× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 27,221.6 | 6,054.3 | 4.50× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,544.6 | 1,233.0 | 4.50× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 1,965.8 | 436.9 | 4.50× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,741.5 | 831.6 | 4.50× faster |
| 2D add with broadcast row | 35,937 × 3, float64/int64 | 197,404.1 | 43,855.6 | 4.50× faster |
| Truth queries: any | 8 × 32 × 32, float64, stepped last axis, all zeros | 8,334.0 | 1,849.9 | 4.51× faster |
| 2D subtract with column and row broadcast | 512 × 1 by 4, float64/float64 | 6,688.8 | 1,484.4 | 4.51× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 2,173.0 | 482.0 | 4.51× faster |
| vecdot | 3 elements | 726.6 | 161.0 | 4.51× faster |
| 2D maximum with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 356,317.1 | 78,908.7 | 4.52× faster |
| Output reuse: logical not | 512 × 3, float64 | 1,432.7 | 317.2 | 4.52× faster |
| Output reuse: 2D minimum with column and row broadcast | 512 × 1 by 9, float64/float64 | 8,103.1 | 1,793.9 | 4.52× faster |
| 2D add with broadcast row | 35,937 × 3, float64/float64 | 195,330.6 | 43,223.1 | 4.52× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 5,638.3 | 1,247.6 | 4.52× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 4,781.4 | 1,057.1 | 4.52× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,351.0 | 519.5 | 4.53× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,381.0 | 526.0 | 4.53× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,943.5 | 870.0 | 4.53× faster |
| Output reuse: nanmin across strided rows | 8 × 33, float64, step 2 | 3,345.3 | 737.5 | 4.54× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,304.5 | 507.5 | 4.54× faster |
| Output reuse: positive | 512 × 3, float64 | 952.0 | 209.5 | 4.54× faster |
| Output reuse: 2D logical xor with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 470,208.7 | 103,421.6 | 4.55× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,363.9 | 959.7 | 4.55× faster |
| Output reuse: 2D minimum with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 480,240.1 | 105,595.4 | 4.55× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,472.0 | 543.5 | 4.55× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,463.5 | 541.5 | 4.55× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 3,675.7 | 806.9 | 4.56× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 8,180.5 | 1,795.0 | 4.56× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,513.9 | 988.5 | 4.57× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 21,953.0 | 4,805.0 | 4.57× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 1,068.9 | 233.7 | 4.57× faster |
| 2D minimum with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 483,412.3 | 105,667.0 | 4.57× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 5,252.5 | 1,148.0 | 4.58× faster |
| 2D logical xor with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 473,172.5 | 103,389.3 | 4.58× faster |
| Output reuse: 2D logical and with column and row broadcast | 512 × 1 by 3, float64/float64 | 7,165.1 | 1,561.3 | 4.59× faster |
| count nonzero | 1,024 elements | 785.1 | 171.1 | 4.59× faster |
| Output reuse: 2D maximum with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 359,271.9 | 78,238.6 | 4.59× faster |
| Output reuse: 2D multiply with broadcast row | 35,937 × 3, float64/float64 | 194,081.7 | 42,262.6 | 4.59× faster |
| repeat | 3 elements | 881.5 | 191.8 | 4.60× faster |
| Arguments: index range | 512 × 3, float64 | 26,922.9 | 5,849.0 | 4.60× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,464.5 | 534.5 | 4.61× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,294.5 | 497.6 | 4.61× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,080.7 | 234.2 | 4.61× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,485.5 | 538.5 | 4.62× faster |
| 2D multiply with broadcast row | 35,937 × 3, float64/float64 | 197,081.8 | 42,687.4 | 4.62× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 2,243.7 | 485.8 | 4.62× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 7,823.0 | 1,693.0 | 4.62× faster |
| 2D divide with column and row broadcast | 512 × 1 by 3, float64/float64 | 6,352.1 | 1,374.2 | 4.62× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 22,130.0 | 4,784.6 | 4.63× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 6,228.7 | 1,345.6 | 4.63× faster |
| Broadcast assignment | 4 × 8 × 32 × 2, stepped float64 | 5,218.4 | 1,127.3 | 4.63× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,328.5 | 502.6 | 4.63× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 937.0 | 202.2 | 4.63× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,303.5 | 280.5 | 4.65× faster |
| Output reuse: nanmin across strided rows | 8 × 33, float64, step -1 | 3,342.2 | 718.7 | 4.65× faster |
| moveaxis | 1 × 3 | 2,084.4 | 448.2 | 4.65× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 9,493.7 | 2,040.6 | 4.65× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,416.5 | 519.1 | 4.66× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 5,414.0 | 1,162.5 | 4.66× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,460.5 | 957.6 | 4.66× faster |
| 2D logical or with column and row broadcast | 512 × 1 by 4, float64/float64 | 8,106.9 | 1,739.9 | 4.66× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,437.5 | 522.5 | 4.66× faster |
| fabs | 1,024 elements | 1,864.8 | 399.5 | 4.67× faster |
| Typed indices: repeat | 32 indices, int64 vector, strided int64 counts | 990.0 | 212.0 | 4.67× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,892.0 | 832.4 | 4.68× faster |
| Strided predicates: isfinite | 4 × 8 × 4, int64, reversed batches, stepped last axis | 843.8 | 180.4 | 4.68× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,360.0 | 504.5 | 4.68× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 9,939.1 | 2,123.9 | 4.68× faster |
| Array method: any | 1,024 elements | 1,449.4 | 309.7 | 4.68× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,922.0 | 836.4 | 4.69× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,463.0 | 950.9 | 4.69× faster |
| where | 3 elements | 803.1 | 171.0 | 4.70× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,442.5 | 520.0 | 4.70× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,297.5 | 488.1 | 4.71× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,384.0 | 506.0 | 4.71× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 5,326.5 | 1,129.5 | 4.72× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 2,370.6 | 502.2 | 4.72× faster |
| Output reuse: 2D logical and with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 470,869.7 | 99,713.6 | 4.72× faster |
| broadcast shapes | 3 elements | 1,167.7 | 247.3 | 4.72× faster |
| in-place bitwise or | 1,024 elements | 1,165.0 | 246.0 | 4.74× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,334.5 | 493.0 | 4.74× faster |
| Output reuse: nanmax across strided rows | 8 × 33, float64, step 2 | 3,397.6 | 717.5 | 4.74× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,573.0 | 1,175.5 | 4.74× faster |
| Output reuse: 2D divide with column and row broadcast | 3 by 35,937 × 1, float64/float64 | 351,970.4 | 74,231.1 | 4.74× faster |
| 2D vector addition | existing row, tuple as right operand | 694.8 | 146.5 | 4.74× faster |
| Output reuse: 2D multiply with broadcast row | 512 × 2, float64/float64 | 3,373.2 | 710.8 | 4.75× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,385.1 | 502.5 | 4.75× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 13,099.7 | 2,758.6 | 4.75× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,522.0 | 531.0 | 4.75× faster |
| 2D divide with column and row broadcast | 3 by 35,937 × 1, float64/float64 | 352,065.9 | 74,128.9 | 4.75× faster |
| Output reuse: stack | 8 × 3, float64 | 2,092.2 | 440.4 | 4.75× faster |
| Arguments: index range | 8 × 3, float64 | 2,141.9 | 450.6 | 4.75× faster |
| 2D logical and with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 473,308.1 | 99,517.3 | 4.76× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 5,567.7 | 1,169.5 | 4.76× faster |
| repeat | 1,024 elements | 2,826.3 | 593.4 | 4.76× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,284.0 | 479.5 | 4.76× faster |
| Typed indices: unravel index | 1,024 indices, strided int64 matrix, C order | 27,586.7 | 5,790.4 | 4.76× faster |
| 2D add with column and row broadcast | 512 × 1 by 3, float64/float64 | 5,771.2 | 1,211.4 | 4.76× faster |
| interp.unordered | 1,024 elements | 61,328.3 | 12,870.7 | 4.76× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,505.5 | 525.5 | 4.77× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,376.0 | 498.0 | 4.77× faster |
| 3D vector addition | existing row, tuple as right operand | 704.8 | 147.7 | 4.77× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 5,894.0 | 1,234.8 | 4.77× faster |
| bincount | 1,024 elements | 1,297.2 | 271.6 | 4.78× faster |
| Output reuse: not equal | 8 × 3, float64 | 571.2 | 119.5 | 4.78× faster |
| Output reuse: remainder | 512 × 3, float64 | 12,073.5 | 2,526.3 | 4.78× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,331.0 | 487.5 | 4.78× faster |
| 2D vector subtraction | existing row, tuple as right operand | 667.0 | 139.4 | 4.79× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,428.5 | 507.0 | 4.79× faster |
| broadcast shapes | 1,024 elements | 1,184.6 | 247.2 | 4.79× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,704.0 | 981.5 | 4.79× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,484.9 | 518.0 | 4.80× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,365.5 | 492.6 | 4.80× faster |
| 2D vector addition | existing row, tuple as left operand | 690.1 | 143.7 | 4.80× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 4,216.9 | 875.6 | 4.82× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 681.2 | 141.4 | 4.82× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 674.0 | 139.8 | 4.82× faster |
| sort | 16 × 64, int64, 13 distinct keys, strided axis 0 | 6,933.4 | 1,438.4 | 4.82× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,507.0 | 520.0 | 4.82× faster |
| ones like | 1,024 elements | 1,428.0 | 296.0 | 4.82× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,311.0 | 479.0 | 4.82× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,451.0 | 508.0 | 4.83× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 4,206.1 | 871.0 | 4.83× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 732.0 | 151.6 | 4.83× faster |
| matmul | 3 elements | 765.9 | 158.3 | 4.84× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 9,351.3 | 1,931.7 | 4.84× faster |
| Output reuse: 2D add with broadcast row | 512 × 2, float64/float64 | 3,291.0 | 679.8 | 4.84× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,126.3 | 232.6 | 4.84× faster |
| Output reuse: equal | 8 × 3, float64 | 566.9 | 117.0 | 4.85× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 5,654.0 | 1,166.5 | 4.85× faster |
| Arguments: diff order axis | 8 × 3, float64 | 3,897.8 | 804.0 | 4.85× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,434.0 | 502.0 | 4.85× faster |
| 2D subtract with column and row broadcast | 4 by 512 × 1, float64/float64 | 6,644.7 | 1,370.0 | 4.85× faster |
| 2D logical and with column and row broadcast | 512 × 1 by 3, float64/float64 | 7,191.3 | 1,480.8 | 4.86× faster |
| random.randint | 1,024 elements | 11,693.7 | 2,400.8 | 4.87× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 5,308.0 | 1,089.5 | 4.87× faster |
| argsort | 64 × 64, int64, 13 distinct keys, strided axis 0 | 65,311.6 | 13,404.4 | 4.87× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 5,502.5 | 1,129.0 | 4.87× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 5,639.0 | 1,156.6 | 4.88× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 5,105.0 | 1,046.5 | 4.88× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 5,240.4 | 1,073.5 | 4.88× faster |
| 2D multiply with column and row broadcast | 512 × 1 by 3, float64/float64 | 6,243.8 | 1,277.5 | 4.89× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,512.5 | 514.0 | 4.89× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 5,286.0 | 1,080.0 | 4.89× faster |
| 3D vector addition | existing row, tuple as left operand | 705.2 | 143.8 | 4.90× faster |
| indices | 32 × 32 | 3,182.5 | 648.9 | 4.90× faster |
| Arguments: index memoryview | 512 × 3, float64 | 7,358.6 | 1,499.6 | 4.91× faster |
| nonzero | 1,024 elements | 2,944.5 | 599.3 | 4.91× faster |
| Output reuse: nansum along axis 1 | 512 × 64, float64, finite/NaN | 42,934.6 | 8,738.9 | 4.91× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 4,646.3 | 945.2 | 4.92× faster |
| Output reuse: less | 8 × 3, float64 | 586.3 | 119.2 | 4.92× faster |
| Output reuse: greater | 8 × 3, float64 | 589.2 | 119.8 | 4.92× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 5,484.5 | 1,112.0 | 4.93× faster |
| 2D divide with broadcast row | 35,937 × 2, float64/float64 | 179,740.9 | 36,428.6 | 4.93× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,311.0 | 467.1 | 4.95× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,326.0 | 470.0 | 4.95× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 704.2 | 142.1 | 4.96× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 5,479.6 | 1,105.0 | 4.96× faster |
| Output reuse: less equal | 8 × 3, float64 | 564.7 | 113.7 | 4.97× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,416.0 | 486.6 | 4.97× faster |
| 3D vector subtraction | existing row, tuple as right operand | 701.1 | 141.0 | 4.97× faster |
| 2D multiply with column and row broadcast | 512 × 1 by 2, float64/float64 | 5,580.7 | 1,122.0 | 4.97× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 4,753.4 | 955.1 | 4.98× faster |
| Output reuse: 2D less with column and row broadcast | 2 by 512 × 1, float64/float64 | 5,605.5 | 1,125.1 | 4.98× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 5,566.0 | 1,117.1 | 4.98× faster |
| integer power | 1,024 elements, int64 | 2,379.3 | 477.4 | 4.98× faster |
| integer pow | 1,024 elements, int64 | 2,377.5 | 477.0 | 4.98× faster |
| Output reuse: 2D divide with broadcast row | 35,937 × 2, float64/float64 | 179,584.3 | 36,026.7 | 4.98× faster |
| dot | 4,096 values per vector, stepped bool vectors, no shared true value | 11,646.0 | 2,334.5 | 4.99× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 707.2 | 141.6 | 4.99× faster |
| argsort | 16 × 64, int64, 13 distinct keys, strided axis 0 | 7,355.0 | 1,472.3 | 5.00× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,441.4 | 1,087.6 | 5.00× faster |
| Output reuse: 2D logical or with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 5,043.5 | 1,004.9 | 5.02× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,797.2 | 955.3 | 5.02× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 18,354.5 | 3,654.3 | 5.02× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 5,659.5 | 1,126.0 | 5.03× faster |
| argsort | 16 × 64, int64, wide range, strided axis 0 | 7,771.0 | 1,545.4 | 5.03× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 9,031.0 | 1,795.0 | 5.03× faster |
| sort | 16 × 64, int64, wide range, strided axis 0 | 7,243.0 | 1,439.4 | 5.03× faster |
| linalg.norm | 8 × 6, float64, ord='nuc' | 21,620.3 | 4,290.7 | 5.04× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 677.5 | 134.3 | 5.04× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 713.9 | 141.5 | 5.04× faster |
| array | 1,024 elements | 30,237.1 | 5,994.5 | 5.04× faster |
| Output reuse: 2D less with column and row broadcast | 512 × 1 by 2, float64/float64 | 5,652.1 | 1,120.5 | 5.04× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 2,199.8 | 435.8 | 5.05× faster |
| 2D logical or with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 271,820.4 | 53,846.4 | 5.05× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 5,914.0 | 1,168.1 | 5.06× faster |
| Output reuse: greater equal | 8 × 3, float64 | 573.4 | 113.2 | 5.07× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 7,939.6 | 1,565.8 | 5.07× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 5,310.6 | 1,046.5 | 5.07× faster |
| linalg.norm | 4 × 8, float64, ord=2.5 | 5,824.6 | 1,147.7 | 5.08× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,172.8 | 230.9 | 5.08× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 5,971.5 | 1,175.0 | 5.08× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 713.6 | 140.3 | 5.08× faster |
| Output reuse: 2D logical or with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 271,747.3 | 53,411.5 | 5.09× faster |
| broadcast to | 3 elements | 2,062.2 | 405.2 | 5.09× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 5,495.0 | 1,079.0 | 5.09× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,523.0 | 494.5 | 5.10× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,168.3 | 228.8 | 5.11× faster |
| 3D vector subtraction | existing row, tuple as left operand | 728.2 | 142.5 | 5.11× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,182.7 | 231.1 | 5.12× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 5,280.9 | 1,031.5 | 5.12× faster |
| 2D add with column and row broadcast | 512 × 1 by 2, float64/float64 | 5,611.7 | 1,093.4 | 5.13× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 3,980.9 | 775.0 | 5.14× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,661.0 | 518.0 | 5.14× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,833.5 | 1,135.0 | 5.14× faster |
| sort | 64 × 64, int64, 13 distinct keys, strided axis 0 | 63,249.3 | 12,288.3 | 5.15× faster |
| Output reuse: 2D minimum with column and row broadcast | 512 × 1 by 3, float64/float64 | 5,803.1 | 1,126.5 | 5.15× faster |
| Broadcast assignment | 4 × 128 × 32 × 2, stepped float64 | 73,864.5 | 14,330.0 | 5.15× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 4,609.0 | 893.5 | 5.16× faster |
| Output reuse: mean | 512 × 3, float64 | 11,255.6 | 2,181.5 | 5.16× faster |
| 2D subtract with column and row broadcast | 512 × 1 by 3, float64/float64 | 6,150.3 | 1,191.7 | 5.16× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,182.7 | 228.8 | 5.17× faster |
| broadcast to | 1,024 elements | 2,092.8 | 404.8 | 5.17× faster |
| flatnonzero | 1,024 elements | 3,395.6 | 656.4 | 5.17× faster |
| 2D minimum with broadcast row | 35,937 × 3, float64/float64 | 185,164.9 | 35,758.0 | 5.18× faster |
| Output reuse: 2D divide with column and row broadcast | 512 × 1 by 2, float64/float64 | 5,979.3 | 1,152.4 | 5.19× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 8,811.0 | 1,692.0 | 5.21× faster |
| Output reuse: 2D logical xor with column and row broadcast | 512 × 1 by 2, float64/float64 | 6,563.1 | 1,260.0 | 5.21× faster |
| Arguments: prod dtype | 8 × 3, float64 | 2,281.4 | 437.5 | 5.22× faster |
| mean | 4 × 4 × 8 × 8, float64, strided axes (0, 2) | 8,126.7 | 1,557.6 | 5.22× faster |
| 2D less with column and row broadcast | 3 by 35,937 × 1, float64/float64 | 314,885.9 | 60,256.4 | 5.23× faster |
| take | 3 elements | 892.8 | 170.8 | 5.23× faster |
| 2D less with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 315,835.2 | 60,293.2 | 5.24× faster |
| Output reuse: 2D less with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 315,101.8 | 60,119.4 | 5.24× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 6,952.5 | 1,323.0 | 5.25× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,399.0 | 456.5 | 5.26× faster |
| Output reuse: argmin | 512 × 3, float64 | 3,980.8 | 755.4 | 5.27× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 715.2 | 135.5 | 5.28× faster |
| Output reuse: 2D less with column and row broadcast | 3 by 35,937 × 1, float64/float64 | 317,184.6 | 60,070.9 | 5.28× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,711.5 | 889.5 | 5.30× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,870.0 | 730.5 | 5.30× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,584.5 | 865.0 | 5.30× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 6,428.3 | 1,212.3 | 5.30× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,783.5 | 1,089.5 | 5.31× faster |
| 2D where with broadcast row | 35,937 × 3, Boolean row mask, float64 and scalar | 259,757.3 | 48,918.7 | 5.31× faster |
| sort | 16 × 64, finite float64, strided axis 0 | 8,095.0 | 1,522.4 | 5.32× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 5,172.0 | 972.5 | 5.32× faster |
| Output reuse: 2D minimum with broadcast row | 35,937 × 3, float64/float64 | 182,016.2 | 34,213.3 | 5.32× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 4,396.4 | 826.2 | 5.32× faster |
| searchsorted | 3 elements | 882.8 | 165.9 | 5.32× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,280.1 | 427.5 | 5.33× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 3,508.1 | 656.5 | 5.34× faster |
| Output reuse: 2D divide with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 384,339.9 | 71,915.6 | 5.34× faster |
| 2D subtract with column and row broadcast | 3 by 512 × 1, float64/float64 | 6,127.0 | 1,146.4 | 5.34× faster |
| 2D minimum with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 330,665.6 | 61,774.2 | 5.35× faster |
| Array protocol: repr | 1,024 int64 elements | 29,581.6 | 5,520.9 | 5.36× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,306.0 | 430.0 | 5.36× faster |
| 2D subtract with column and row broadcast | 512 × 1 by 2, float64/float64 | 5,738.4 | 1,069.8 | 5.36× faster |
| Output reuse: cumprod | 512 × 3, float64 | 8,708.1 | 1,621.6 | 5.37× faster |
| 2D divide with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 386,707.8 | 71,903.3 | 5.38× faster |
| integer operator.matmul | 3 elements, int64 | 752.8 | 140.0 | 5.38× faster |
| Output reuse: 2D minimum with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 330,501.7 | 61,421.6 | 5.38× faster |
| 2D logical or with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 5,172.8 | 959.7 | 5.39× faster |
| 2D logical xor with column and row broadcast | 512 × 1 by 2, float64/float64 | 6,506.4 | 1,205.4 | 5.40× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 4,873.0 | 902.0 | 5.40× faster |
| Array method: mean | 1,024 elements | 2,328.1 | 430.4 | 5.41× faster |
| outer | 3 elements | 1,831.9 | 338.7 | 5.41× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,451.0 | 453.0 | 5.41× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,671.5 | 863.0 | 5.41× faster |
| zeros like: dtype=bool | 8 elements | 1,059.5 | 195.7 | 5.41× faster |
| Output reuse: 2D logical and with column and row broadcast | 512 × 1 by 2, float64/float64 | 6,554.2 | 1,210.1 | 5.42× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,443.0 | 450.5 | 5.42× faster |
| stack | 3 elements | 1,965.6 | 362.3 | 5.43× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,391.0 | 440.6 | 5.43× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,271.0 | 418.0 | 5.43× faster |
| Output reuse: 2D logical or with column and row broadcast | 512 × 1 by 3, float64/float64 | 7,154.8 | 1,316.4 | 5.44× faster |
| Output reuse: logical xor | 512 × 3, float64 | 1,959.1 | 360.4 | 5.44× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,340.5 | 430.5 | 5.44× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,831.9 | 520.8 | 5.44× faster |
| Output reuse: sum Boolean rows | 8 × 64, bool | 2,544.4 | 467.7 | 5.44× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,232.0 | 410.0 | 5.44× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,985.0 | 732.0 | 5.44× faster |
| Arguments: sort descending | 512 × 3, float64 | 11,734.1 | 2,152.5 | 5.45× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,259.6 | 414.5 | 5.45× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,462.0 | 451.5 | 5.45× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,467.5 | 452.5 | 5.45× faster |
| prod | 1,024 elements | 2,465.2 | 452.1 | 5.45× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,381.5 | 436.5 | 5.46× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 5,134.5 | 941.0 | 5.46× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,261.0 | 414.0 | 5.46× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,538.0 | 464.4 | 5.46× faster |
| Output reuse: hypot | 512 × 3, float64 | 12,463.5 | 2,278.8 | 5.47× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 649.9 | 118.8 | 5.47× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,346.0 | 428.1 | 5.48× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 649.4 | 118.1 | 5.50× faster |
| Output reuse: 2D add with column and row broadcast | 512 × 1 by 4, float64/float64 | 6,453.7 | 1,172.7 | 5.50× faster |
| expand dims | 3 elements | 1,276.3 | 231.8 | 5.51× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,302.5 | 418.0 | 5.51× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 4,810.1 | 873.3 | 5.51× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,269.5 | 412.1 | 5.51× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 648.2 | 117.7 | 5.51× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,447.9 | 444.0 | 5.51× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,517.9 | 456.5 | 5.52× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,361.5 | 428.1 | 5.52× faster |
| 2D divide with column and row broadcast | 512 × 1 by 2, float64/float64 | 5,931.1 | 1,074.4 | 5.52× faster |
| expand dims | 1,024 elements | 1,279.4 | 231.6 | 5.52× faster |
| 2D subtract with column and row broadcast | 2 by 512 × 1, float64/float64 | 5,675.7 | 1,027.1 | 5.53× faster |
| radians | 1,024 elements | 1,725.8 | 311.5 | 5.54× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,322.5 | 418.5 | 5.55× faster |
| zeros like: dtype=int | 8 elements | 1,068.6 | 192.6 | 5.55× faster |
| Output reuse: argmax | 512 × 3, float64 | 4,880.5 | 875.8 | 5.57× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 1,238.9 | 222.3 | 5.57× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 4,885.5 | 873.5 | 5.59× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,795.0 | 855.9 | 5.60× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 576.5 | 102.9 | 5.60× faster |
| Output reuse: 2D multiply with column and row broadcast | 512 × 1 by 4, float64/float64 | 6,607.8 | 1,179.3 | 5.60× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,414.0 | 430.5 | 5.61× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,454.5 | 436.5 | 5.62× faster |
| zeros like: dtype=float | 8 elements | 1,077.3 | 191.4 | 5.63× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,353.0 | 418.0 | 5.63× faster |
| deg2rad | 1,024 elements | 1,737.1 | 308.6 | 5.63× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,457.5 | 435.0 | 5.65× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 4,319.2 | 764.3 | 5.65× faster |
| Output reuse: radians | 512 × 3, float64 | 2,370.3 | 418.9 | 5.66× faster |
| Output reuse: 2D minimum with column and row broadcast | 512 × 1 by 2, float64/float64 | 5,641.7 | 996.6 | 5.66× faster |
| zeros like: dtype=bool | 512 elements | 1,165.7 | 205.8 | 5.66× faster |
| around | 3 elements | 954.2 | 167.8 | 5.69× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,434.0 | 427.5 | 5.69× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,303.0 | 404.4 | 5.69× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 4,324.5 | 758.8 | 5.70× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,464.0 | 432.0 | 5.70× faster |
| Order queries: searchsorted | 4,096 float64 values, 32 × 32 queries, strided | 57,512.2 | 10,065.0 | 5.71× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,397.5 | 419.5 | 5.72× faster |
| Output reuse: right shift | 8 × 3, int64 | 651.7 | 114.0 | 5.72× faster |
| Output reuse: 2D subtract with column and row broadcast | 4 by 512 × 1, float64/float64 | 6,651.6 | 1,162.5 | 5.72× faster |
| Arguments: interp period | 8 elements | 9,209.1 | 1,609.2 | 5.72× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,533.5 | 441.5 | 5.74× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,288.0 | 398.5 | 5.74× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 1,995.8 | 347.4 | 5.75× faster |
| vecdot | 4,096 values per vector, stepped bool vectors, first pair true | 653.9 | 113.5 | 5.76× faster |
| Output reuse: 2D subtract with column and row broadcast | 512 × 1 by 4, float64/float64 | 6,698.6 | 1,161.6 | 5.77× faster |
| vecdot | 64 values per vector, stepped bool vectors, first pair true | 655.8 | 113.7 | 5.77× faster |
| split | 1,024 elements | 6,097.6 | 1,057.2 | 5.77× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,515.4 | 436.0 | 5.77× faster |
| 2D logical or with column and row broadcast | 512 × 1 by 3, float64/float64 | 7,146.4 | 1,236.8 | 5.78× faster |
| Arguments: prod dtype | 512 × 3, float64 | 9,242.7 | 1,597.4 | 5.79× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,426.0 | 419.0 | 5.79× faster |
| Output reuse: 2D logical or with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 470,936.6 | 81,329.5 | 5.79× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 1,973.8 | 340.5 | 5.80× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,445.0 | 421.0 | 5.81× faster |
| Output reuse: fabs | 512 × 3, float64 | 2,375.6 | 408.9 | 5.81× faster |
| 2D logical and with column and row broadcast | 512 × 1 by 2, float64/float64 | 6,554.9 | 1,126.7 | 5.82× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,334.0 | 401.0 | 5.82× faster |
| argsort | 3 elements, non-monotonic | 1,177.2 | 202.0 | 5.83× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,370.5 | 406.5 | 5.83× faster |
| 2D roll | 48 × 64, shifts (1, -1) | 9,189.8 | 1,574.0 | 5.84× faster |
| zeros like: dtype=float | 512 elements | 1,295.0 | 221.7 | 5.84× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,262.0 | 386.9 | 5.85× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,183.9 | 202.4 | 5.85× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 2,494.7 | 426.5 | 5.85× faster |
| zeros like: dtype=int | 512 elements | 1,310.2 | 223.9 | 5.85× faster |
| in-place bitwise xor | 3 elements | 831.4 | 142.0 | 5.85× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,234.0 | 381.5 | 5.86× faster |
| 2D logical or with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 473,688.8 | 80,888.6 | 5.86× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,178.3 | 201.2 | 5.86× faster |
| array split | 1,024 elements | 5,651.9 | 964.8 | 5.86× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,666.2 | 284.3 | 5.86× faster |
| Output reuse: 2D divide with column and row broadcast | 2 by 35,937 × 1, float64/float64 | 332,132.0 | 56,631.7 | 5.86× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 2,499.1 | 426.1 | 5.87× faster |
| Output reuse: left shift | 8 × 3, int64 | 650.6 | 110.7 | 5.88× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,371.0 | 403.0 | 5.88× faster |
| Output reuse: stack | 512 × 3, float64 | 6,894.5 | 1,171.1 | 5.89× faster |
| 2D divide with column and row broadcast | 2 by 35,937 × 1, float64/float64 | 332,258.0 | 56,425.6 | 5.89× faster |
| Output reuse: 2D logical and with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 412,893.6 | 69,898.5 | 5.91× faster |
| 2D logical and with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 413,511.2 | 69,916.1 | 5.91× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 8,386.0 | 1,416.5 | 5.92× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 8,166.0 | 1,378.5 | 5.92× faster |
| in-place bitwise and | 3 elements | 836.0 | 141.0 | 5.93× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,311.0 | 389.5 | 5.93× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 6,190.5 | 1,042.4 | 5.94× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 4,812.5 | 809.5 | 5.95× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 756.0 | 127.0 | 5.95× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 3,306.7 | 554.8 | 5.96× faster |
| unique: return index | 512 elements | 14,488.6 | 2,428.2 | 5.97× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 766.5 | 128.1 | 5.99× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 6,289.5 | 1,049.1 | 6.00× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 3,444.9 | 573.3 | 6.01× faster |
| unique: multidimensional input | 128 × 8 × 4, strided int64, all options | 164,055.3 | 27,245.3 | 6.02× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,394.5 | 397.0 | 6.03× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 3,624.5 | 600.5 | 6.04× faster |
| in-place right shift | 3 elements | 864.5 | 143.1 | 6.04× faster |
| interp.periodic | 3 elements | 8,778.2 | 1,452.1 | 6.05× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 5,724.3 | 946.2 | 6.05× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,514.0 | 415.5 | 6.05× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 8,143.5 | 1,345.5 | 6.05× faster |
| argmin | 3 elements | 895.5 | 148.0 | 6.05× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,495.5 | 412.0 | 6.06× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 4,773.0 | 787.5 | 6.06× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 3,646.2 | 601.4 | 6.06× faster |
| in-place bitwise or | 3 elements | 855.5 | 141.0 | 6.07× faster |
| split | 3 elements | 5,424.3 | 893.8 | 6.07× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 4,967.5 | 818.5 | 6.07× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 25,861.7 | 4,256.8 | 6.08× faster |
| Array method: sum | 3 elements | 540.8 | 89.0 | 6.08× faster |
| Output reuse: 2D logical or with column and row broadcast | 512 × 1 by 2, float64/float64 | 6,589.7 | 1,084.1 | 6.08× faster |
| 2D minimum with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 319,237.6 | 52,493.8 | 6.08× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 2,987.8 | 490.6 | 6.09× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 8,135.5 | 1,335.5 | 6.09× faster |
| sum function: out | 8 × 4 × 3, float64 | 2,805.4 | 459.0 | 6.11× faster |
| Output reuse: 2D minimum with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 318,821.3 | 52,109.4 | 6.12× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 25,981.2 | 4,222.7 | 6.15× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,197.5 | 356.5 | 6.16× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 8,534.5 | 1,382.5 | 6.17× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 4,313.2 | 698.5 | 6.17× faster |
| operator.matmul | 3 elements | 781.0 | 126.4 | 6.18× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 8,470.6 | 1,371.0 | 6.18× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 8,345.5 | 1,350.5 | 6.18× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,414.0 | 390.0 | 6.19× faster |
| in-place left shift | 3 elements | 873.5 | 141.1 | 6.19× faster |
| meshgrid | two 3-element vectors | 10,108.8 | 1,629.1 | 6.21× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 8,194.0 | 1,318.5 | 6.21× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,466.4 | 396.0 | 6.23× faster |
| argmax | 3 elements | 897.7 | 143.6 | 6.25× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,835.0 | 613.0 | 6.26× faster |
| Output reuse: nanmin across rows | 8 × 33, float64 | 3,500.0 | 559.1 | 6.26× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,385.5 | 381.0 | 6.26× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 3,667.5 | 585.5 | 6.26× faster |
| Arguments: argsort descending | 512 × 3, float64 | 12,320.9 | 1,966.4 | 6.27× faster |
| in-place mod | 3 elements | 875.5 | 139.0 | 6.30× faster |
| inner | 3 elements | 743.8 | 118.0 | 6.30× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 3,338.2 | 528.9 | 6.31× faster |
| Arguments: array split axis | 8 × 3, float64 | 5,091.0 | 805.8 | 6.32× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 2,893.0 | 457.8 | 6.32× faster |
| Arguments: clip aliases | 8 × 3, float64 | 2,144.9 | 338.4 | 6.34× faster |
| Output reuse: 2D subtract with column and row broadcast | 3 by 512 × 1, float64/float64 | 6,130.8 | 965.3 | 6.35× faster |
| Output reuse: 2D add with column and row broadcast | 512 × 1 by 3, float64/float64 | 6,064.4 | 952.1 | 6.37× faster |
| array split | 3 elements | 4,948.1 | 775.2 | 6.38× faster |
| Arguments: array split axis | 512 × 3, float64 | 5,247.5 | 822.1 | 6.38× faster |
| Output reuse: 2D subtract with column and row broadcast | 512 × 1 by 3, float64/float64 | 6,050.8 | 946.4 | 6.39× faster |
| remainder | 1,024 elements | 8,053.9 | 1,256.2 | 6.41× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 3,270.9 | 509.9 | 6.42× faster |
| Output reuse: 2D multiply with column and row broadcast | 512 × 1 by 3, float64/float64 | 6,146.8 | 956.2 | 6.43× faster |
| Strided predicates: isneginf | 16 × 8, float64, transposed, column-major output | 1,298.1 | 201.6 | 6.44× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,807.5 | 590.5 | 6.45× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 1,990.9 | 308.1 | 6.46× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 6,876.5 | 1,061.5 | 6.48× faster |
| mod | 1,024 elements | 8,069.6 | 1,242.3 | 6.50× faster |
| Output reuse: 2D divide with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 351,738.8 | 54,081.3 | 6.50× faster |
| 2D divide with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 351,750.5 | 54,045.5 | 6.51× faster |
| 2D less with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 306,523.4 | 46,857.5 | 6.54× faster |
| 2D less with column and row broadcast | 2 by 35,937 × 1, float64/float64 | 306,526.2 | 46,787.3 | 6.55× faster |
| 2D logical or with column and row broadcast | 512 × 1 by 2, float64/float64 | 6,557.2 | 1,000.6 | 6.55× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 6,802.6 | 1,033.5 | 6.58× faster |
| Output reuse: 2D multiply with column and row broadcast | 512 × 1 by 2, float64/float64 | 5,578.7 | 846.3 | 6.59× faster |
| Array method: mean | 3 elements | 1,884.5 | 285.4 | 6.60× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 11,266.5 | 1,703.5 | 6.61× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 3,018.9 | 456.1 | 6.62× faster |
| dot | 64 values per vector, stepped bool vectors, no shared true value | 717.8 | 108.4 | 6.62× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 2,818.5 | 425.4 | 6.63× faster |
| Output reuse: 2D subtract with column and row broadcast | 2 by 512 × 1, float64/float64 | 5,611.9 | 846.3 | 6.63× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 2,808.8 | 422.6 | 6.65× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,955.5 | 594.0 | 6.66× faster |
| Output reuse: 2D add with column and row broadcast | 512 × 1 by 2, float64/float64 | 5,565.9 | 835.5 | 6.66× faster |
| Output reuse: 2D less with column and row broadcast | 2 by 35,937 × 1, float64/float64 | 308,956.9 | 46,357.2 | 6.66× faster |
| Output reuse: 2D less with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 309,736.9 | 46,398.5 | 6.68× faster |
| Output reuse: 2D subtract with column and row broadcast | 512 × 1 by 2, float64/float64 | 5,555.2 | 829.9 | 6.69× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 67,498.2 | 10,065.8 | 6.71× faster |
| Order queries: argmin | 8 × 16 float64, reversed | 1,410.3 | 210.0 | 6.71× faster |
| ptp | 3 elements | 2,084.2 | 309.6 | 6.73× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,782.5 | 264.2 | 6.75× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,377.5 | 352.0 | 6.75× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 3,434.5 | 507.9 | 6.76× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 5,199.5 | 768.6 | 6.76× faster |
| 2D logical xor with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 372,686.6 | 54,876.7 | 6.79× faster |
| isclose | 1,024 elements | 17,856.7 | 2,622.2 | 6.81× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,019.5 | 736.5 | 6.82× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 2,887.0 | 423.5 | 6.82× faster |
| Output reuse: 2D logical xor with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 374,716.8 | 54,874.6 | 6.83× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 4,915.0 | 719.5 | 6.83× faster |
| sum | 1,024 elements | 1,538.4 | 224.9 | 6.84× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 6,182.0 | 903.2 | 6.84× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,191.5 | 319.5 | 6.86× faster |
| 2D vector cross product | pre-existing rows | 480.3 | 69.8 | 6.88× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,083.0 | 738.0 | 6.89× faster |
| Output reuse: nanmax | 512 × 3, float64 | 19,937.0 | 2,888.1 | 6.90× faster |
| Output reuse: vecdot | 512 × 3, float64 | 4,610.6 | 667.7 | 6.91× faster |
| hstack | 3 elements | 1,264.3 | 182.7 | 6.92× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,249.5 | 324.5 | 6.93× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,875.6 | 414.4 | 6.94× faster |
| tile | 1,024 elements | 2,911.2 | 418.5 | 6.96× faster |
| ones like | 3 elements | 1,082.8 | 155.6 | 6.96× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,423.6 | 204.1 | 6.98× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,278.5 | 326.5 | 6.98× faster |
| indices | 2 × 2 | 2,222.3 | 317.9 | 6.99× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,207.0 | 315.5 | 7.00× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,223.0 | 317.0 | 7.01× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 70,284.9 | 10,010.8 | 7.02× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 17,665.6 | 2,508.0 | 7.04× faster |
| Output reuse: cumsum | 8 × 12, float64, transposed, axis 0 | 1,899.4 | 268.7 | 7.07× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,378.5 | 335.5 | 7.09× faster |
| round | 3 elements | 897.4 | 126.5 | 7.09× faster |
| linspace | 1,024 elements | 5,317.1 | 748.6 | 7.10× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,882.0 | 404.1 | 7.13× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 7,709.8 | 1,079.1 | 7.14× faster |
| 2D minimum with broadcast row | 35,937 × 2, float64/float64 | 169,469.4 | 23,709.3 | 7.15× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,855.5 | 536.5 | 7.19× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 7,772.3 | 1,077.2 | 7.22× faster |
| Output reuse: nanmax across rows | 8 × 33, float64 | 3,603.0 | 499.1 | 7.22× faster |
| Output reuse: nanmin | 512 × 3, float64 | 20,054.9 | 2,777.1 | 7.22× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 61,596.2 | 8,526.5 | 7.22× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,476.0 | 342.5 | 7.23× faster |
| cumsum | 3 elements | 1,343.8 | 185.8 | 7.23× faster |
| Output reuse: take | 512 × 3, float64 | 3,604.9 | 498.2 | 7.24× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 3,741.5 | 517.0 | 7.24× faster |
| zeros like | 1,024 elements | 1,274.4 | 176.0 | 7.24× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 27,207.0 | 3,757.3 | 7.24× faster |
| Output reuse: prod | 512 × 3, float64 | 8,644.1 | 1,191.6 | 7.25× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 4,244.6 | 584.9 | 7.26× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,257.0 | 310.5 | 7.27× faster |
| Output reuse: 2D minimum with broadcast row | 35,937 × 2, float64/float64 | 169,707.2 | 23,306.4 | 7.28× faster |
| 2D multiply with broadcast row | 35,937 × 2, float64/float64 | 179,296.5 | 24,560.6 | 7.30× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,723.0 | 373.0 | 7.30× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,299.0 | 314.4 | 7.31× faster |
| 2D add with broadcast row | 35,937 × 2, float64/float64 | 179,534.2 | 24,517.6 | 7.32× faster |
| ravel multi index | 1,024 elements | 6,015.7 | 820.5 | 7.33× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 5,007.0 | 681.5 | 7.35× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,119.0 | 287.5 | 7.37× faster |
| Output reuse: 2D multiply with broadcast row | 35,937 × 2, float64/float64 | 179,486.4 | 24,331.7 | 7.38× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,983.5 | 404.0 | 7.39× faster |
| Array protocol: contains | 1,024 int64 elements | 4,307.0 | 582.5 | 7.39× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,889.5 | 390.6 | 7.40× faster |
| Output reuse: 2D add with broadcast row | 35,937 × 2, float64/float64 | 179,520.5 | 24,231.5 | 7.41× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,740.2 | 233.4 | 7.45× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,712.5 | 363.0 | 7.47× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,799.5 | 374.4 | 7.48× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 8,977.0 | 1,200.7 | 7.48× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,845.0 | 380.5 | 7.48× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,187.0 | 292.4 | 7.48× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,162.5 | 288.0 | 7.51× faster |
| 2D vector dot product | pre-existing rows | 517.7 | 68.9 | 7.51× faster |
| 3D vector dot product | pre-existing rows | 518.3 | 68.7 | 7.54× faster |
| dot | 3 elements | 522.6 | 69.2 | 7.55× faster |
| Strided predicates: isposinf | 16 × 8, float64, transposed, column-major output | 1,793.3 | 237.2 | 7.56× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 5,019.0 | 663.0 | 7.57× faster |
| Output reuse: cumprod | 8 × 12, float64, packed, axis 0 | 1,946.9 | 256.8 | 7.58× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 63,746.7 | 8,400.7 | 7.59× faster |
| Truth queries: count nonzero | 3 × 6 × 4, float64, stepped last axis, axis 0 | 2,827.5 | 370.4 | 7.63× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,566.5 | 335.6 | 7.65× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 713.8 | 93.2 | 7.66× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 717.1 | 93.6 | 7.66× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,876.4 | 375.5 | 7.66× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,600.5 | 600.0 | 7.67× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,202.5 | 286.6 | 7.69× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 712.7 | 92.6 | 7.70× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,194.0 | 284.0 | 7.73× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,260.0 | 292.0 | 7.74× faster |
| clip | 3 elements | 1,711.9 | 221.0 | 7.75× faster |
| 2D logical and with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 372,883.1 | 48,088.1 | 7.75× faster |
| random.uniform | 3 elements | 1,715.7 | 221.0 | 7.76× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,191.5 | 282.0 | 7.77× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 714.3 | 91.8 | 7.78× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 719.6 | 92.4 | 7.79× faster |
| Output reuse: 2D logical and with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 374,756.6 | 48,083.8 | 7.79× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 721.5 | 92.5 | 7.80× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,377.0 | 304.5 | 7.81× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,214.5 | 282.5 | 7.84× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,367.0 | 301.5 | 7.85× faster |
| var | 1,024 elements | 10,305.6 | 1,311.8 | 7.86× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,199.5 | 407.0 | 7.86× faster |
| isneginf | 3 elements | 1,252.5 | 159.2 | 7.87× faster |
| ones | 3 elements | 802.5 | 101.7 | 7.89× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,557.5 | 574.5 | 7.93× faster |
| squared length | 16,384 values, stepped bool | 5,893.2 | 742.5 | 7.94× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,787.0 | 351.0 | 7.94× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,527.5 | 318.0 | 7.95× faster |
| Output reuse: round | 8 × 3, float64 | 864.5 | 108.7 | 7.95× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 15,474.1 | 1,945.3 | 7.95× faster |
| Output reuse: 2D logical or with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 412,731.0 | 51,677.3 | 7.99× faster |
| 2D logical or with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 413,756.8 | 51,789.3 | 7.99× faster |
| Output reuse: std | 512 × 3, float64 | 29,356.6 | 3,671.2 | 8.00× faster |
| Truth queries: argwhere | 3 × 6 × 4, float64, reversed batches, stepped last axis | 3,271.4 | 408.9 | 8.00× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,784.6 | 597.6 | 8.01× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 21,638.0 | 2,698.6 | 8.02× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,894.5 | 359.5 | 8.05× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 4,489.6 | 557.1 | 8.06× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,974.5 | 368.5 | 8.07× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,271.0 | 280.0 | 8.11× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,417.5 | 298.0 | 8.11× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,258.0 | 277.5 | 8.14× faster |
| std | 1,024 elements | 11,126.1 | 1,364.7 | 8.15× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,612.0 | 561.5 | 8.21× faster |
| unique: multidimensional input | 8 × 8 × 4, strided int64, all options | 25,718.9 | 3,122.7 | 8.24× faster |
| mean method: out | 8 × 4 × 3, float64 | 4,363.3 | 529.5 | 8.24× faster |
| Output reuse: cumprod | 512 × 32, float64, packed, axis 0 | 49,527.2 | 6,009.5 | 8.24× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,777.5 | 336.0 | 8.27× faster |
| Output reuse: nansum | 512 × 3, float64 | 13,101.1 | 1,578.8 | 8.30× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,399.0 | 289.0 | 8.30× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,065.4 | 368.0 | 8.33× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,549.5 | 545.5 | 8.34× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 15,093.6 | 1,809.5 | 8.34× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,406.5 | 288.4 | 8.34× faster |
| Output reuse: sum | 8 × 3, float64 | 1,834.9 | 219.5 | 8.36× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,653.9 | 555.0 | 8.39× faster |
| Arguments: std ddof | 512 × 3, float64 | 29,619.1 | 3,529.0 | 8.39× faster |
| sort | 1,024 elements, non-monotonic, repeated | 20,408.3 | 2,422.7 | 8.42× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,464.5 | 173.7 | 8.43× faster |
| Output reuse: logical and | 512 × 3, float64 | 3,500.2 | 415.0 | 8.43× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,395.5 | 283.5 | 8.45× faster |
| diagflat | 32 elements | 4,396.8 | 519.7 | 8.46× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,297.5 | 270.5 | 8.49× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 893.8 | 105.2 | 8.49× faster |
| linspace: dtype=int64 | 8 samples | 5,866.2 | 689.0 | 8.51× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 8,570.6 | 1,006.5 | 8.52× faster |
| operator.divmod | 1,024 elements | 10,197.7 | 1,197.1 | 8.52× faster |
| Output reuse: amin | 512 × 3, float64 | 18,777.9 | 2,204.2 | 8.52× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,260.0 | 264.6 | 8.54× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 4,333.5 | 506.1 | 8.56× faster |
| Arguments: std correction | 512 × 3, float64 | 29,666.4 | 3,463.8 | 8.56× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 1,910.2 | 221.7 | 8.62× faster |
| cumprod | 3 elements | 1,203.6 | 139.5 | 8.63× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,197.0 | 254.5 | 8.63× faster |
| zeros like | 3 elements | 958.8 | 110.7 | 8.66× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,299.5 | 609.5 | 8.69× faster |
| integer divmod | 1,024 elements, int64 | 10,135.6 | 1,164.0 | 8.71× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,503.5 | 287.5 | 8.71× faster |
| Arguments: index memoryview | 8 × 3, float64 | 1,559.1 | 178.5 | 8.73× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,120.0 | 242.0 | 8.76× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,119.0 | 241.5 | 8.77× faster |
| Truth queries: any | 3 × 6 × 4, float64, stepped last axis, all zeros | 2,038.2 | 231.6 | 8.80× faster |
| Arguments: std dtype | 512 × 3, float64 | 29,641.0 | 3,368.7 | 8.80× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 2,245.9 | 255.0 | 8.81× faster |
| 2D vector squared length | pre-existing rows | 591.8 | 67.2 | 8.81× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 2,254.3 | 255.3 | 8.83× faster |
| Output reuse: cumsum | 512 × 3, float64 | 8,501.9 | 957.4 | 8.88× faster |
| 3D vector squared length | pre-existing rows | 596.9 | 67.2 | 8.89× faster |
| mean | 1,024 elements | 2,624.9 | 295.2 | 8.89× faster |
| allclose | 1,024 elements | 20,007.0 | 2,245.4 | 8.91× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 25,908.1 | 2,906.3 | 8.91× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 4,871.3 | 546.4 | 8.91× faster |
| Strided predicates: isneginf | 8 × 16, float64, fully reversed | 2,236.3 | 250.2 | 8.94× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,352.0 | 598.5 | 8.94× faster |
| Arguments: sort descending | 8 × 3, float64 | 2,544.2 | 284.4 | 8.95× faster |
| Output reuse: logical xor | 8 × 3, float64 | 1,474.4 | 164.6 | 8.96× faster |
| unique: return index | 8 elements | 4,602.1 | 513.8 | 8.96× faster |
| diagflat | 3 elements | 3,808.8 | 424.7 | 8.97× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,742.0 | 194.1 | 8.97× faster |
| linalg.det | 3 × 3 | 2,358.4 | 262.5 | 8.98× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,145.5 | 349.5 | 9.00× faster |
| squared length | 3 elements | 588.0 | 65.2 | 9.02× faster |
| Output reuse: logical and | 8 × 3, float64 | 1,535.9 | 170.2 | 9.02× faster |
| Output reuse: amax | 512 × 3, float64 | 18,962.3 | 2,094.1 | 9.06× faster |
| determinant | 3 × 3 | 2,385.0 | 262.7 | 9.08× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,245.5 | 246.6 | 9.11× faster |
| Output reuse: 2D divide with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 332,562.3 | 36,484.6 | 9.12× faster |
| Output reuse: var | 512 × 3, float64 | 28,431.4 | 3,117.2 | 9.12× faster |
| 2D divide with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 332,350.7 | 36,370.7 | 9.14× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,429.6 | 265.5 | 9.15× faster |
| linspace: dtype=float64 | 8 samples | 4,861.1 | 529.9 | 9.17× faster |
| Output reuse: sin | 4 × 512 × 8, stepped int64 input and float64 output | 292,889.6 | 31,840.8 | 9.20× faster |
| unique with inverse indices | 512 elements, int64, reversed | 29,393.0 | 3,188.4 | 9.22× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,319.0 | 246.5 | 9.41× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 28,321.0 | 3,009.5 | 9.41× faster |
| Arguments: var ddof | 512 × 3, float64 | 28,634.3 | 3,042.5 | 9.41× faster |
| Truth queries: count nonzero | 8 × 12, float64, packed, axis 0 | 2,784.1 | 295.5 | 9.42× faster |
| Output reuse: amin | 8 × 3, float64 | 2,025.7 | 214.2 | 9.46× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,776.2 | 187.7 | 9.46× faster |
| Arguments: var correction | 512 × 3, float64 | 28,587.5 | 3,018.4 | 9.47× faster |
| Output reuse: prod | 8 × 3, float64 | 1,836.1 | 192.8 | 9.53× faster |
| Arguments: var dtype | 512 × 3, float64 | 28,348.8 | 2,964.3 | 9.56× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,651.3 | 276.7 | 9.58× faster |
| prod | 3 elements | 1,358.1 | 141.6 | 9.59× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,653.4 | 275.3 | 9.64× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 27,472.0 | 2,848.5 | 9.64× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 2,251.8 | 232.6 | 9.68× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,346.0 | 241.5 | 9.71× faster |
| any | 3 elements | 1,841.0 | 188.7 | 9.76× faster |
| Output reuse: amax | 8 × 3, float64 | 2,055.7 | 210.5 | 9.77× faster |
| linspace: dtype=bool | 8 samples | 5,439.5 | 556.6 | 9.77× faster |
| 2D add with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 373,029.2 | 38,102.0 | 9.79× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 5,064.2 | 516.9 | 9.80× faster |
| 2D subtract with column and row broadcast | 4 by 35,937 × 1, float64/float64 | 374,467.5 | 37,965.0 | 9.86× faster |
| 2D subtract with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 378,054.1 | 37,963.2 | 9.96× faster |
| 2D multiply with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 380,571.9 | 38,094.6 | 9.99× faster |
| mean function: out | 8 × 4 × 3, float64 | 4,880.5 | 488.4 | 9.99× faster |
| Output reuse: 2D subtract with column and row broadcast | 4 by 35,937 × 1, float64/float64 | 380,836.8 | 38,066.3 | 10.00× faster |
| Output reuse: 2D add with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 379,518.0 | 37,793.6 | 10.04× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 4,913.7 | 489.2 | 10.04× faster |
| Output reuse: all | 8 × 3, float64 | 1,906.1 | 189.7 | 10.05× faster |
| Output reuse: cumsum | 8 × 12, float64, reversed, flattened | 2,179.9 | 215.5 | 10.11× faster |
| Output reuse: take | 8 × 3, float64 | 1,487.6 | 146.9 | 10.13× faster |
| isposinf | 3 elements | 1,631.3 | 160.9 | 10.14× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,809.3 | 178.1 | 10.16× faster |
| Output reuse: all | 512 × 3, float64 | 8,481.7 | 832.6 | 10.19× faster |
| Output reuse: 2D subtract with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 387,555.7 | 38,030.9 | 10.19× faster |
| linspace: endpoint=False | 8 samples | 4,066.7 | 398.9 | 10.19× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 5,711.4 | 559.7 | 10.20× faster |
| Output reuse: 2D multiply with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 387,191.3 | 37,703.7 | 10.27× faster |
| 2D logical or with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 375,137.7 | 36,375.1 | 10.31× faster |
| unique: return index, return counts, return inverse | 512 elements | 31,564.1 | 3,059.4 | 10.32× faster |
| dot | 4,096 values per vector, stepped bool vectors, first pair true | 675.7 | 65.2 | 10.36× faster |
| Output reuse: logical or | 8 × 3, float64 | 1,505.5 | 145.0 | 10.38× faster |
| Arguments: unique options | 512 elements | 31,193.5 | 3,001.1 | 10.39× faster |
| Output reuse: 2D logical or with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 375,534.8 | 36,041.9 | 10.42× faster |
| Strided predicates: isposinf | 8 × 16, float64, fully reversed | 2,603.4 | 249.5 | 10.44× faster |
| Output reuse: clip | 8 × 3, float64 | 1,784.6 | 169.4 | 10.54× faster |
| dot | 64 values per vector, stepped bool vectors, first pair true | 691.2 | 65.1 | 10.61× faster |
| Output reuse: any | 8 × 3, float64 | 1,910.5 | 180.0 | 10.62× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 2,057.0 | 192.9 | 10.66× faster |
| Strided predicates: contains | 4 × 8 × 4, float64, absent value, reversed batches, stepped last axis | 2,523.9 | 236.1 | 10.69× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 3,689.3 | 344.7 | 10.70× faster |
| Array method: all | 3 elements | 998.0 | 93.1 | 10.72× faster |
| vector norm: ord=3, axis=0 | 8 elements | 3,738.0 | 347.8 | 10.75× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,452.0 | 403.5 | 11.03× faster |
| linspace: retstep=True | 8 samples | 4,510.2 | 406.5 | 11.10× faster |
| unravel index | 1,024 elements | 15,429.3 | 1,385.1 | 11.14× faster |
| Output reuse: isneginf | 8 × 3, float64 | 1,172.7 | 104.2 | 11.25× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 15,121.6 | 1,341.2 | 11.27× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 60,663.4 | 5,348.8 | 11.34× faster |
| any | 1,024 elements | 2,193.6 | 192.9 | 11.37× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 60,754.2 | 5,319.7 | 11.42× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 2,822.9 | 247.1 | 11.43× faster |
| 3D vector squared distance | pre-existing rows | 1,018.3 | 88.3 | 11.53× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 12,495.0 | 1,060.5 | 11.78× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 63,283.6 | 5,359.4 | 11.81× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,733.5 | 400.0 | 11.83× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 15,123.6 | 1,277.9 | 11.83× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 12,600.5 | 1,061.0 | 11.88× faster |
| 2D roll | 8 × 12, shifts (1, -1) | 7,483.2 | 629.8 | 11.88× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 63,514.7 | 5,331.3 | 11.91× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 63,086.0 | 5,287.7 | 11.93× faster |
| integer remainder | 1,024 elements, int64 | 8,399.0 | 703.9 | 11.93× faster |
| 2D tile | 2 × 3, reps (2, 2) | 2,759.7 | 231.2 | 11.94× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 63,155.1 | 5,261.5 | 12.00× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,465.0 | 369.5 | 12.08× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 20,120.1 | 1,663.2 | 12.10× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 19,249.3 | 1,583.9 | 12.15× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 6,314.7 | 518.3 | 12.18× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 19,556.7 | 1,598.0 | 12.24× faster |
| tile | 3 elements | 2,309.4 | 188.7 | 12.24× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 17,614.6 | 1,438.1 | 12.25× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,577.5 | 368.0 | 12.44× faster |
| 2D subtract with column and row broadcast | 3 by 35,937 × 1, float64/float64 | 345,059.7 | 27,595.2 | 12.50× faster |
| amax | 3 elements | 1,214.6 | 97.1 | 12.51× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 12,554.0 | 1,002.5 | 12.52× faster |
| integer mod | 1,024 elements, int64 | 8,490.9 | 677.2 | 12.54× faster |
| 2D add with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 345,097.9 | 27,503.8 | 12.55× faster |
| Output reuse: 2D subtract with column and row broadcast | 3 by 35,937 × 1, float64/float64 | 345,720.2 | 27,544.1 | 12.55× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,676.8 | 133.6 | 12.55× faster |
| Output reuse: 2D subtract with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 345,189.1 | 27,487.6 | 12.56× faster |
| integer operator.remainder | 1,024 elements, int64 | 8,499.0 | 676.3 | 12.57× faster |
| 2D subtract with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 344,994.9 | 27,452.8 | 12.57× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 67,035.4 | 5,328.5 | 12.58× faster |
| 2D multiply with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 345,812.7 | 27,451.8 | 12.60× faster |
| Output reuse: 2D add with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 345,859.1 | 27,403.1 | 12.62× faster |
| Output reuse: 2D multiply with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 345,530.3 | 27,361.1 | 12.63× faster |
| Output reuse: nanmax | 8 × 3, float64 | 2,857.9 | 226.1 | 12.64× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 67,077.2 | 5,277.2 | 12.71× faster |
| linalg.norm | 3 elements | 1,023.4 | 79.7 | 12.85× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 12,994.0 | 1,010.5 | 12.86× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 13,494.0 | 1,039.9 | 12.98× faster |
| amin | 3 elements | 1,222.4 | 94.1 | 12.99× faster |
| mean | 3 elements | 2,228.4 | 171.4 | 13.00× faster |
| unique with inverse indices | 512 elements, float64, reversed | 28,533.0 | 2,193.0 | 13.01× faster |
| Output reuse: nanmin | 8 × 3, float64 | 2,912.8 | 223.6 | 13.03× faster |
| random.seed | seed value | 1,379.2 | 105.4 | 13.09× faster |
| argwhere | 3 elements | 1,948.3 | 147.9 | 13.17× faster |
| 3D vector length (norm) | pre-existing rows | 1,068.9 | 81.0 | 13.20× faster |
| sum | 3 elements | 1,292.1 | 97.7 | 13.23× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 26,682.0 | 2,011.0 | 13.27× faster |
| unique: axis=0, return counts | 512 × 2 | 195,443.0 | 14,729.7 | 13.27× faster |
| integer floor divide | 1,024 elements, int64 | 8,370.2 | 630.7 | 13.27× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 272,146.7 | 20,489.1 | 13.28× faster |
| Strided predicates: isfinite | 4 × 32 × 32, int64, reversed batches, stepped last axis | 2,803.1 | 210.5 | 13.32× faster |
| 2D vector length (norm) | pre-existing rows | 1,071.1 | 80.2 | 13.36× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 15,846.6 | 1,181.1 | 13.42× faster |
| nansum | 1,024 elements, finite/NaN | 7,538.2 | 561.1 | 13.43× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 13,535.0 | 999.1 | 13.55× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 14,024.0 | 1,032.0 | 13.59× faster |
| roll | 1,024 elements | 6,254.2 | 457.3 | 13.68× faster |
| Output reuse: ptp | 512 × 3, float64 | 37,155.5 | 2,706.1 | 13.73× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 12,635.9 | 915.3 | 13.81× faster |
| operator.floordiv | 1,024 elements | 8,394.1 | 608.0 | 13.81× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 13,788.5 | 983.0 | 14.03× faster |
| unique: axis=0, return index | 512 × 2 | 206,188.8 | 14,625.7 | 14.10× faster |
| distance | 3 elements | 1,577.6 | 111.6 | 14.13× faster |
| 2D vector distance | pre-existing rows | 1,588.3 | 111.7 | 14.22× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 63,113.6 | 4,409.5 | 14.31× faster |
| 3D vector distance | pre-existing rows | 1,614.0 | 112.5 | 14.35× faster |
| squared distance | 3 elements | 1,027.8 | 71.5 | 14.38× faster |
| unique: multidimensional rows | 128 × 8 × 4, strided int64, all options | 175,268.8 | 12,124.9 | 14.46× faster |
| Output reuse: ptp | 8 × 3, float64 | 3,176.9 | 218.0 | 14.58× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 4,924.5 | 336.5 | 14.63× faster |
| 2D vector squared distance | pre-existing rows | 1,036.6 | 70.7 | 14.65× faster |
| linspace: array endpoints, axis=1 | 512 samples | 23,222.8 | 1,553.9 | 14.94× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,577.8 | 105.5 | 14.95× faster |
| vector norm: ord=0, axis=0 | 8 elements | 2,514.1 | 168.0 | 14.97× faster |
| Output reuse: any | 512 × 3, float64 | 7,679.9 | 509.5 | 15.07× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 229,034.2 | 14,902.6 | 15.37× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 66,342.0 | 4,315.1 | 15.37× faster |
| random.randint | 3 elements | 4,251.3 | 274.9 | 15.46× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,903.0 | 381.0 | 15.49× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 68,629.2 | 4,401.7 | 15.59× faster |
| normalize | 3 elements | 1,774.3 | 113.8 | 15.59× faster |
| 2D subtract with column and row broadcast | 2 by 35,937 × 1, float64/float64 | 318,636.6 | 20,413.1 | 15.61× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 4,650.5 | 297.5 | 15.63× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 16,844.0 | 1,077.0 | 15.64× faster |
| 2D subtract with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 318,654.1 | 20,367.9 | 15.64× faster |
| 2D add with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 318,493.3 | 20,305.7 | 15.68× faster |
| 2D multiply with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 318,445.8 | 20,282.2 | 15.70× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,783.0 | 366.9 | 15.76× faster |
| all | 3 elements | 1,738.9 | 110.0 | 15.81× faster |
| 3D vector normalization | pre-existing rows | 1,818.7 | 114.4 | 15.90× faster |
| 2D vector normalization | pre-existing rows | 1,815.0 | 113.1 | 16.04× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 12,175.5 | 758.0 | 16.06× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 3,036.5 | 188.7 | 16.09× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 14,736.7 | 914.7 | 16.11× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 11,939.0 | 739.5 | 16.15× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 28,787.0 | 1,782.5 | 16.15× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 28,681.5 | 1,768.5 | 16.22× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 12,251.0 | 749.5 | 16.35× faster |
| Output reuse: 2D add with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 329,657.1 | 20,110.3 | 16.39× faster |
| Output reuse: 2D multiply with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 328,370.4 | 20,023.6 | 16.40× faster |
| sum | 128 values, packed bool | 2,026.4 | 123.5 | 16.41× faster |
| Output reuse: 2D subtract with column and row broadcast | 2 by 35,937 × 1, float64/float64 | 329,475.6 | 20,009.8 | 16.47× faster |
| Output reuse: 2D subtract with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 329,469.4 | 19,897.6 | 16.56× faster |
| roll | 3 elements | 5,557.0 | 335.0 | 16.59× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 71,646.3 | 4,308.6 | 16.63× faster |
| Typed indices: take | 32 indices, reversed float64 vector, Boolean indices | 4,938.4 | 295.5 | 16.71× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 15,166.7 | 907.2 | 16.72× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,644.0 | 333.5 | 16.92× faster |
| Output reuse: mean | 8 × 3, float64 | 3,760.7 | 221.7 | 16.97× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,850.5 | 344.0 | 17.01× faster |
| linspace | 3 elements | 4,145.8 | 243.8 | 17.01× faster |
| Typed indices: take | 32 indices, reversed float64 vector, stepped int64 indices | 4,900.6 | 287.0 | 17.08× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 13,201.5 | 771.0 | 17.12× faster |
| allclose | 16 × 16, strided float64, broadcast column | 22,124.4 | 1,280.3 | 17.28× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 16,354.5 | 944.0 | 17.32× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 16,567.0 | 955.5 | 17.34× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 12,899.5 | 728.0 | 17.72× faster |
| unique | 1,024 elements | 10,037.6 | 565.7 | 17.74× faster |
| nanmax | 3 elements, finite/NaN | 2,390.8 | 134.7 | 17.75× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 13,072.5 | 731.0 | 17.88× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 3,511.3 | 195.7 | 17.94× faster |
| nanmin | 3 elements, finite/NaN | 2,474.0 | 135.0 | 18.33× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 3,639.4 | 195.7 | 18.59× faster |
| linspace: array endpoints, axis=1 | 8 samples | 14,622.8 | 785.9 | 18.61× faster |
| isclose | 16 × 16, strided float64, broadcast column | 19,905.8 | 1,066.1 | 18.67× faster |
| unique: return counts | 8 elements | 8,802.3 | 463.9 | 18.97× faster |
| Output reuse: var | 8 × 3, float64 | 9,452.6 | 491.5 | 19.23× faster |
| Output reuse: logical or | 512 × 3, float64 | 2,881.9 | 149.7 | 19.25× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 3,836.5 | 197.8 | 19.40× faster |
| Output reuse: nansum along axis 1 | 8 × 33, float64, finite/NaN | 5,262.6 | 268.4 | 19.61× faster |
| Output reuse: std | 8 × 3, float64 | 9,961.7 | 484.5 | 20.56× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 11,511.5 | 548.0 | 21.01× faster |
| Arguments: unique equal nan | 8 elements | 8,451.3 | 399.0 | 21.18× faster |
| isclose | 16 × 16, strided int64, broadcast column | 20,810.3 | 976.2 | 21.32× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 24,213.5 | 1,134.1 | 21.35× faster |
| Arguments: var ddof | 8 × 3, float64 | 9,872.3 | 460.0 | 21.46× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 24,830.0 | 1,143.0 | 21.72× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 61,409.4 | 2,818.4 | 21.79× faster |
| Array protocol: contains | 3 int64 elements | 1,453.2 | 66.3 | 21.93× faster |
| in-place mod | 1,024 elements | 9,059.0 | 412.9 | 21.94× faster |
| sum | 16,384 values, packed bool | 9,704.4 | 442.0 | 21.96× faster |
| 2D logical or with broadcast output | 512 × 3, float64/float64, contiguous | 4,856.0 | 219.6 | 22.11× faster |
| Typed indices: take | 1,024 indices, 65,536-element reversed float64 vector | 33,032.3 | 1,493.5 | 22.12× faster |
| mean method: out | 512 × 4 × 3, float64 | 61,208.6 | 2,765.8 | 22.13× faster |
| Output reuse: nansum | 8 × 3, float64 | 4,662.3 | 208.9 | 22.32× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 10,984.0 | 492.0 | 22.32× faster |
| Arguments: var correction | 8 × 3, float64 | 9,746.1 | 422.6 | 23.06× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 11,724.5 | 495.0 | 23.69× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 65,788.0 | 2,735.4 | 24.05× faster |
| mean function: out | 512 × 4 × 3, float64 | 65,511.0 | 2,722.1 | 24.07× faster |
| unique: return index, return counts, return inverse | 8 elements | 18,566.0 | 763.7 | 24.31× faster |
| Arguments: std ddof | 8 × 3, float64 | 10,432.3 | 423.5 | 24.63× faster |
| unique with inverse indices | 8 elements, int64, reversed | 12,558.0 | 496.5 | 25.30× faster |
| nansum | 3 elements, finite/NaN | 3,556.3 | 140.4 | 25.33× faster |
| Arguments: unique options | 8 elements | 17,631.1 | 673.5 | 26.18× faster |
| Arguments: std correction | 8 × 3, float64 | 10,296.3 | 392.2 | 26.25× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 12,878.5 | 488.0 | 26.39× faster |
| Arguments: var dtype | 8 × 3, float64 | 9,990.3 | 376.7 | 26.52× faster |
| Arguments: std dtype | 8 × 3, float64 | 10,410.0 | 382.4 | 27.22× faster |
| isclose | 3 elements | 13,477.2 | 475.9 | 28.32× faster |
| sum method: out | 512 × 4 × 3, float64 | 57,815.6 | 2,010.1 | 28.76× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 58,160.2 | 2,012.8 | 28.89× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 14,359.0 | 491.0 | 29.24× faster |
| unique with inverse indices | 8 elements, float64, reversed | 14,582.5 | 487.0 | 29.95× faster |
| unique | 3 elements | 6,976.1 | 224.7 | 31.05× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 61,166.7 | 1,967.1 | 31.10× faster |
| sum function: out | 512 × 4 × 3, float64 | 60,859.3 | 1,938.8 | 31.39× faster |
| unique: return counts | 512 elements | 12,596.5 | 398.4 | 31.62× faster |
| allclose | 3 elements | 15,347.1 | 347.3 | 44.19× faster |
| std | 3 elements | 9,310.6 | 202.1 | 46.07× faster |
| unique: multidimensional rows | 8 × 8 × 4, strided int64, all options | 119,210.9 | 2,410.0 | 49.47× faster |
| unique: axis=0, return index | 8 × 2 | 32,740.2 | 657.2 | 49.82× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 41,799.5 | 787.2 | 53.10× faster |
| var | 3 elements | 8,800.7 | 155.6 | 56.56× faster |
| unique: axis=0, return counts | 8 × 2 | 39,382.0 | 673.8 | 58.45× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 52,242.3 | 883.9 | 59.10× faster |
| Typed indices: take | 32 indices, 65,536-element reversed float64 vector | 30,591.9 | 251.1 | 121.85× faster |
| 3D vector cross product | pre-existing rows | 14,949.6 | 119.3 | 125.35× faster |
| cross | 3 elements | 15,116.0 | 117.6 | 128.50× faster |
| Array protocol: repr | 3 int64 elements | 19,299.7 | 101.9 | 189.48× faster |
| coplanar | 4 points | 20,941.1 | 69.9 | 299.55× faster |
| coplanar | 1,024 points | 1,182,518.8 | 2,078.4 | 568.97× faster |
| get vector math | Python setting | — | 57.1 | — |
| set vector math | Python setting | — | 54.5 | — |
| vector math | Python setting | — | 1,141.0 | — |

**Inputs:** `rows` uses pre-existing vectors. `existing` uses a pre-existing
array row with a tuple; `indexed` includes retrieving that row during the
operation. Tuple left/right identifies its operand position.

Small-array cases use three elements; larger cases use 1,024 elements
(or the listed matrix or point dimensions). The 2D NumPy cross product
uses its scalar formula. NumPy distance, squared distance, squared length,
and normalization use equivalent expressions, not built-in functions.
Supplemental and public output-reuse timings use six alternating 200-call batches per backend.
Shape cases reorder or remove axes; sorts use non-monotonic input.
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
