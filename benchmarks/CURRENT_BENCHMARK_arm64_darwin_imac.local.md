# nvarray full benchmark (arm64, darwin)

**Run started** 2026-12-21 14:05 MST on **imac.local**

Transcendental math: **scalar default**

**5641 benchmark measurements** · **2819 NumPy comparisons**

nvarray faster than NumPy: **2796/2819**
Output reuse at or above 2.0× NumPy: **645/810**
Median nvarray vs NumPy: **3.49× faster** · Average nvarray vs NumPy: **5.11× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Column-major output rows time allocation. Output reuse rows supply a preallocated `out` and time the whole public call, including any intermediate allocations.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.
**Below 2.0×** marks an output reuse row below its speed target.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| Output reuse: sin **Below 2.0×** | 512 × 3, float64 | 3,717.6 | 8,066.4 | 2.17× slower |
| Output reuse: 2D divide with matrix and column broadcast **Below 2.0×** | 35,937 × 1 by 35,937 × 9, float64/float64 | 151,178.9 | 183,384.8 | 1.21× slower |
| 2D divide with matrix and column broadcast **NumPy wins** | 35,937 × 1 by 35,937 × 9, float64/float64 | 151,609.9 | 180,660.0 | 1.19× slower |
| 2D floor divide with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 8,746.7 | 9,951.7 | 1.14× slower |
| 2D floor divide with broadcast row **NumPy wins** | 35,937 × 3, int64/int64 | 310,113.1 | 352,235.9 | 1.14× slower |
| Output reuse: 2D divide with matrix and column broadcast **Below 2.0×** | 512 × 1 by 512 × 9, float64/float64 | 2,510.2 | 2,827.7 | 1.13× slower |
| 2D power with broadcast row **NumPy wins** | 35,937 × 3, int64/int64 | 337,535.1 | 375,094.7 | 1.11× slower |
| 2D power with broadcast output **Below 2.0×** | 8 × 3, float64/float64, reversed inputs, strided output | 677.2 | 740.1 | 1.09× slower |
| 2D power with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 9,132.8 | 9,894.7 | 1.08× slower |
| 2D divide with matrix and column broadcast **NumPy wins** | 512 × 1 by 512 × 9, float64/float64 | 2,642.0 | 2,847.8 | 1.08× slower |
| 2D floor divide with broadcast output **Below 2.0×** | 8 × 3, float64/float64, reversed inputs, strided output | 666.7 | 697.8 | 1.05× slower |
| 2D power with broadcast output **Below 2.0×** | 8 × 3, float64/float64, contiguous | 688.5 | 719.1 | 1.04× slower |
| 2D floor divide with broadcast output **Below 2.0×** | 8 × 3, float64/float64, contiguous | 682.9 | 712.7 | 1.04× slower |
| 2D subtract with matrix and column broadcast **NumPy wins** | 35,937 × 1 by 35,937 × 9, float64/float64 | 151,155.1 | 155,974.8 | 1.03× slower |
| Output reuse: 2D subtract with matrix and column broadcast **Below 2.0×** | 35,937 × 1 by 35,937 × 9, float64/float64 | 152,078.3 | 156,171.7 | 1.03× slower |
| 2D power with broadcast row **NumPy wins** | 512 × 3, int64/int64 | 5,561.1 | 5,669.8 | 1.02× slower |
| pow **NumPy wins** | 1,024 elements | 7,677.3 | 7,785.9 | 1.01× slower |
| power **NumPy wins** | 1,024 elements | 7,677.8 | 7,785.9 | 1.01× slower |
| minimum **NumPy wins** | 512 × 1, float64 | 413.0 | 417.9 | 1.01× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 59.6 | 60.2 | 1.01× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 59.7 | 60.2 | 1.01× slower |
| Array protocol: len **NumPy wins** | 3 int64 elements | 38.0 | 38.0 | 1.00× slower |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 13,229.5 | 13,229.5 | same speed |
| Array protocol: len | 1,024 int64 elements | 38.0 | 38.0 | 1.00× faster |
| 2D remainder with broadcast output **Below 2.0×** | 8 × 3, float64/float64, reversed inputs, strided output | 671.2 | 670.4 | 1.00× faster |
| asarray | 3 elements | 59.8 | 59.7 | 1.00× faster |
| 2D mod with broadcast output **Below 2.0×** | 8 × 3, float64/float64, reversed inputs, strided output | 672.2 | 670.9 | 1.00× faster |
| asarray | 1,024 elements | 59.8 | 59.6 | 1.00× faster |
| 2D mod with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 9,010.7 | 8,931.3 | 1.01× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 11,812.5 | 11,708.0 | 1.01× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 22,042.0 | 21,833.0 | 1.01× faster |
| Output reuse: arctan2 **Below 2.0×** | 512 × 3, float64 | 9,983.2 | 9,886.7 | 1.01× faster |
| Output reuse: arcsin **Below 2.0×** | 512 × 3, float64 | 6,699.1 | 6,625.5 | 1.01× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 13,333.0 | 13,167.0 | 1.01× faster |
| Output reuse: Temporary arrays: add **Below 2.0×** | 35,937 × 3, float64, matrix/matrix | 27,805.0 | 27,445.8 | 1.01× faster |
| 2D remainder with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 9,013.0 | 8,891.4 | 1.01× faster |
| Output reuse: arcsinh **Below 2.0×** | 512 × 3, float64 | 10,614.4 | 10,463.6 | 1.01× faster |
| Temporary arrays: add | 35,937 × 3, float64, matrix/matrix | 27,910.2 | 27,482.1 | 1.02× faster |
| 2D floor divide with broadcast output **Below 2.0×** | 512 × 3, float64/float64, contiguous | 9,935.9 | 9,773.3 | 1.02× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 22,250.0 | 21,875.0 | 1.02× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 12,292.0 | 12,084.0 | 1.02× faster |
| Output reuse: power **Below 2.0×** | 512 × 3, float64 | 12,040.5 | 11,800.4 | 1.02× faster |
| arctan2 | 1,024 elements | 6,893.8 | 6,755.6 | 1.02× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 10,125.0 | 9,917.0 | 1.02× faster |
| Output reuse: log1p **Below 2.0×** | 512 × 3, float64 | 6,606.6 | 6,467.1 | 1.02× faster |
| 2D less with matrix and column broadcast | 35,937 × 1 by 35,937 × 9, float64/float64 | 197,814.6 | 193,431.8 | 1.02× faster |
| 2D less with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 197,936.5 | 193,416.2 | 1.02× faster |
| arcsinh | 1,024 elements | 7,274.6 | 7,098.6 | 1.02× faster |
| Output reuse: 2D less with matrix and column broadcast **Below 2.0×** | 35,937 × 1 by 35,937 × 9, float64/float64 | 197,769.4 | 192,774.2 | 1.03× faster |
| Output reuse: 2D less with matrix and column broadcast **Below 2.0×** | 35,937 × 9 by 35,937 × 1, float64/float64 | 197,780.8 | 192,728.2 | 1.03× faster |
| Output reuse: arccos **Below 2.0×** | 512 × 3, float64 | 6,167.0 | 5,998.5 | 1.03× faster |
| Output reuse: 2D add with matrix and column broadcast **Below 2.0×** | 512 × 9 by 512 × 1, float64/float64 | 2,381.9 | 2,316.5 | 1.03× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 12,125.0 | 11,791.5 | 1.03× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 13,562.5 | 13,187.5 | 1.03× faster |
| arcsin | 1,024 elements | 4,526.2 | 4,398.6 | 1.03× faster |
| minimum | 35,937 × 1, float64 | 9,742.6 | 9,466.1 | 1.03× faster |
| Array method: reshape | 1,024 elements | 143.1 | 139.0 | 1.03× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 13,458.0 | 13,062.5 | 1.03× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 12,708.0 | 12,333.0 | 1.03× faster |
| Output reuse: 2D multiply with matrix and column broadcast **Below 2.0×** | 512 × 9 by 512 × 1, float64/float64 | 2,381.6 | 2,310.1 | 1.03× faster |
| 2D remainder with broadcast output **Below 2.0×** | 8 × 3, float64/float64, contiguous | 687.0 | 665.7 | 1.03× faster |
| 2D mod with broadcast output **Below 2.0×** | 8 × 3, float64/float64, contiguous | 687.3 | 665.9 | 1.03× faster |
| 2D divide with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 151,117.8 | 146,014.9 | 1.03× faster |
| Output reuse: 2D multiply with matrix and column broadcast **Below 2.0×** | 35,937 × 9 by 35,937 × 1, float64/float64 | 150,865.1 | 145,710.2 | 1.04× faster |
| Output reuse: Temporary arrays: add **Below 2.0×** | 9,801 × 3, float64, matrix/matrix | 7,889.8 | 7,618.1 | 1.04× faster |
| 2D add with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 150,979.4 | 145,752.5 | 1.04× faster |
| Output reuse: 2D divide with matrix and column broadcast **Below 2.0×** | 35,937 × 9 by 35,937 × 1, float64/float64 | 151,125.7 | 145,727.0 | 1.04× faster |
| Output reuse: 2D add with matrix and column broadcast **Below 2.0×** | 35,937 × 9 by 35,937 × 1, float64/float64 | 150,993.7 | 145,569.2 | 1.04× faster |
| Array method: tobytes | 1,024 elements | 215.6 | 207.8 | 1.04× faster |
| Output reuse: sinh **Below 2.0×** | 512 × 3, float64 | 5,421.7 | 5,226.6 | 1.04× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 10,333.5 | 9,958.0 | 1.04× faster |
| log1p | 1,024 elements | 4,591.0 | 4,422.8 | 1.04× faster |
| Output reuse: 2D subtract with matrix and column broadcast **Below 2.0×** | 35,937 × 9 by 35,937 × 1, float64/float64 | 150,862.8 | 145,230.3 | 1.04× faster |
| 2D floor divide with broadcast row | 512 × 3, int64/int64 | 5,348.7 | 5,148.6 | 1.04× faster |
| 2D multiply with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 151,608.0 | 145,895.1 | 1.04× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 10,354.5 | 9,937.5 | 1.04× faster |
| Temporary arrays: multiply | 35,937 elements, float64, vector/vector | 9,660.8 | 9,257.3 | 1.04× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 9,625.0 | 9,208.0 | 1.05× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 9,375.0 | 8,958.0 | 1.05× faster |
| Output reuse: Temporary arrays: subtract **Below 2.0×** | 35,937 elements, float64, vector/scalar | 6,570.4 | 6,266.9 | 1.05× faster |
| arccos | 1,024 elements | 4,176.9 | 3,980.1 | 1.05× faster |
| Output reuse: 2D subtract with matrix and column broadcast **Below 2.0×** | 512 × 1 by 512 × 9, float64/float64 | 2,393.6 | 2,278.9 | 1.05× faster |
| Output reuse: arctan **Below 2.0×** | 512 × 3, float64 | 5,778.6 | 5,490.7 | 1.05× faster |
| Temporary arrays: add | 9,801 × 3, float64, matrix/matrix | 8,064.4 | 7,649.8 | 1.05× faster |
| tan | 1,024 elements | 3,561.7 | 3,377.5 | 1.05× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 7,625.0 | 7,209.0 | 1.06× faster |
| Output reuse: 2D subtract with matrix and column broadcast **Below 2.0×** | 512 × 9 by 512 × 1, float64/float64 | 2,379.6 | 2,249.1 | 1.06× faster |
| 2D power with broadcast output **Below 2.0×** | 512 × 3, float64/float64, contiguous | 10,300.6 | 9,714.8 | 1.06× faster |
| 2D less with matrix and column broadcast | 512 × 1 by 512 × 9, float64/float64 | 3,305.4 | 3,117.0 | 1.06× faster |
| 2D less with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 3,297.7 | 3,102.7 | 1.06× faster |
| 2D add with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 2,489.0 | 2,341.4 | 1.06× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 9,375.0 | 8,792.0 | 1.07× faster |
| sinh | 1,024 elements | 3,506.0 | 3,282.9 | 1.07× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 9,125.0 | 8,542.0 | 1.07× faster |
| 2D subtract with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 151,284.0 | 141,607.3 | 1.07× faster |
| arctan | 1,024 elements | 3,991.8 | 3,729.6 | 1.07× faster |
| Output reuse: exp **Below 2.0×** | 512 × 3, float64 | 3,915.7 | 3,649.2 | 1.07× faster |
| 2D multiply with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 2,499.5 | 2,323.5 | 1.08× faster |
| Array protocol: reversed | 3 int64 elements | 205.3 | 190.7 | 1.08× faster |
| Output reuse: log10 **Below 2.0×** | 512 × 3, float64 | 5,144.5 | 4,775.7 | 1.08× faster |
| Temporary arrays: subtract | 35,937 elements, float64, vector/scalar | 6,813.5 | 6,319.8 | 1.08× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 7,395.5 | 6,833.0 | 1.08× faster |
| Output reuse: log **Below 2.0×** | 512 × 3, float64 | 4,655.0 | 4,292.0 | 1.08× faster |
| Output reuse: log2 **Below 2.0×** | 512 × 3, float64 | 4,698.0 | 4,330.9 | 1.08× faster |
| Output reuse: 2D divide with matrix and column broadcast **Below 2.0×** | 512 × 9 by 512 × 1, float64/float64 | 2,503.7 | 2,302.6 | 1.09× faster |
| Array method: tobytes | 3 elements | 82.3 | 75.6 | 1.09× faster |
| 2D minimum with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 94,262.2 | 86,566.1 | 1.09× faster |
| 2D maximum with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 94,276.6 | 86,566.7 | 1.09× faster |
| Output reuse: expm1 **Below 2.0×** | 512 × 3, float64 | 4,650.7 | 4,265.7 | 1.09× faster |
| Output reuse: 2D maximum with matrix and column broadcast **Below 2.0×** | 35,937 × 3 by 35,937 × 1, float64/float64 | 94,136.7 | 86,333.3 | 1.09× faster |
| Output reuse: 2D minimum with matrix and column broadcast **Below 2.0×** | 35,937 × 3 by 35,937 × 1, float64/float64 | 94,154.0 | 86,337.8 | 1.09× faster |
| 2D subtract with matrix and column broadcast | 512 × 1 by 512 × 9, float64/float64 | 2,495.1 | 2,280.5 | 1.09× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 9,625.0 | 8,792.0 | 1.09× faster |
| log10 | 1,024 elements | 3,582.7 | 3,272.4 | 1.09× faster |
| exp | 1,024 elements | 2,759.4 | 2,519.2 | 1.10× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 917.0 | 833.0 | 1.10× faster |
| log2 | 1,024 elements | 3,311.0 | 3,004.3 | 1.10× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 9,334.0 | 8,458.0 | 1.10× faster |
| log | 1,024 elements | 3,256.7 | 2,946.9 | 1.11× faster |
| Output reuse: tan **Below 2.0×** | 512 × 3, float64 | 4,475.9 | 4,049.2 | 1.11× faster |
| Array method: tolist | 3 elements | 110.3 | 99.8 | 1.11× faster |
| Array method: tolist | 1,024 elements | 12,077.5 | 10,911.7 | 1.11× faster |
| 2D logical or with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 229,141.1 | 206,994.7 | 1.11× faster |
| Output reuse: Temporary arrays: multiply **Below 2.0×** | 9,801 elements, float64, vector/vector | 2,662.1 | 2,404.4 | 1.11× faster |
| Output reuse: Temporary arrays: subtract **Below 2.0×** | 9,801 elements, float64, vector/scalar | 1,389.2 | 1,254.4 | 1.11× faster |
| Output reuse: 2D less with matrix and column broadcast **Below 2.0×** | 512 × 1 by 512 × 9, float64/float64 | 3,293.3 | 2,973.1 | 1.11× faster |
| Output reuse: 2D logical or with matrix and column broadcast **Below 2.0×** | 35,937 × 9 by 35,937 × 1, float64/float64 | 229,272.1 | 206,847.6 | 1.11× faster |
| 2D subtract with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 2,510.3 | 2,263.2 | 1.11× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 1,967.8 | 1,770.3 | 1.11× faster |
| expm1 | 1,024 elements | 3,241.5 | 2,914.7 | 1.11× faster |
| Output reuse: 2D less with matrix and column broadcast **Below 2.0×** | 512 × 9 by 512 × 1, float64/float64 | 3,293.6 | 2,941.9 | 1.12× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 66,544.7 | 59,277.3 | 1.12× faster |
| Output reuse: cos **Below 2.0×** | 512 × 3, float64 | 3,715.9 | 3,306.8 | 1.12× faster |
| 2D divide with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 2,632.3 | 2,338.3 | 1.13× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 1,976.4 | 1,752.9 | 1.13× faster |
| vector norm: ord=3, axis=0 | 512 elements | 6,268.0 | 5,553.2 | 1.13× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 52,292.6 | 46,326.4 | 1.13× faster |
| Strided predicates: isnan | 128 × 256, float64, transposed, column-major output | 3,576.6 | 3,165.2 | 1.13× faster |
| 2D logical xor with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 283,697.0 | 250,569.2 | 1.13× faster |
| Output reuse: 2D logical xor with matrix and column broadcast **Below 2.0×** | 35,937 × 9 by 35,937 × 1, float64/float64 | 283,608.1 | 249,980.7 | 1.13× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 60,458.5 | 53,252.6 | 1.14× faster |
| Array method: transpose | 1,024 elements | 147.0 | 129.4 | 1.14× faster |
| Temporary arrays: multiply | 9,801 elements, float64, vector/vector | 2,835.0 | 2,475.8 | 1.15× faster |
| sin | 1,024 elements | 2,771.9 | 2,419.5 | 1.15× faster |
| Output reuse: sin **Below 2.0×** | 8 × 3, float64 | 263.2 | 228.4 | 1.15× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 625.0 | 542.0 | 1.15× faster |
| cos | 1,024 elements | 2,850.4 | 2,463.5 | 1.16× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 7,541.0 | 6,500.0 | 1.16× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 6,717.0 | 5,783.5 | 1.16× faster |
| sin out **Below 2.0×** | 512 elements | 1,766.7 | 1,520.9 | 1.16× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 583.5 | 500.0 | 1.17× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 44,630.2 | 38,224.5 | 1.17× faster |
| 2D remainder with broadcast output **Below 2.0×** | 512 × 3, float64/float64, contiguous | 10,193.2 | 8,698.6 | 1.17× faster |
| 2D mod with broadcast output **Below 2.0×** | 512 × 3, float64/float64, contiguous | 10,211.8 | 8,696.9 | 1.17× faster |
| Array method: transpose | 3 elements | 155.0 | 131.5 | 1.18× faster |
| Arguments: asarray copy | 512 × 3, float64 | 108.3 | 91.6 | 1.18× faster |
| Arguments: array copy | 512 × 3, float64 | 108.4 | 91.6 | 1.18× faster |
| 2D minimum with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 1,835.4 | 1,549.9 | 1.18× faster |
| 2D maximum with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 1,837.1 | 1,549.8 | 1.19× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 645.5 | 542.0 | 1.19× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 500.0 | 417.0 | 1.20× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 7,750.0 | 6,458.0 | 1.20× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 1,251.7 | 1,035.0 | 1.21× faster |
| Array method: reshape | 3 elements | 143.3 | 118.1 | 1.21× faster |
| dot | 32 × 4 × 128 and 16 vectors, int64, stepped inputs | 108,160.2 | 89,085.9 | 1.21× faster |
| linalg.norm | 32 × 64, float64, ord=2.5 | 19,085.2 | 15,697.2 | 1.22× faster |
| 2D remainder with broadcast row | 35,937 × 3, float64/float64 | 668,000.4 | 548,795.5 | 1.22× faster |
| Arguments: asarray copy | 8 × 3, float64 | 100.8 | 82.5 | 1.22× faster |
| 2D logical xor with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 4,660.0 | 3,804.6 | 1.22× faster |
| inner | 32 × 4 × 128 and 16 vectors, int64, stepped inputs | 108,680.8 | 88,721.6 | 1.22× faster |
| 2D logical or with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 3,912.9 | 3,191.8 | 1.23× faster |
| Arguments: array copy | 8 × 3, float64 | 102.3 | 82.7 | 1.24× faster |
| Strided predicates: isfinite | 128 × 256, float64, transposed, column-major output | 3,558.8 | 2,856.9 | 1.25× faster |
| dot | 4 × 4 × 128 and 16 vectors, int64, stepped inputs | 13,885.7 | 11,145.7 | 1.25× faster |
| Output reuse: 2D logical xor with matrix and column broadcast **Below 2.0×** | 512 × 9 by 512 × 1, float64/float64 | 4,652.6 | 3,728.4 | 1.25× faster |
| Output reuse: 2D logical or with matrix and column broadcast **Below 2.0×** | 512 × 9 by 512 × 1, float64/float64 | 3,913.7 | 3,117.3 | 1.26× faster |
| 2D remainder with broadcast row | 512 × 3, float64/float64 | 10,261.7 | 8,147.4 | 1.26× faster |
| Strided predicates: isinf | 128 × 256, float64, transposed, column-major output | 3,561.2 | 2,809.7 | 1.27× faster |
| inner | 4 × 4 × 128 and 16 vectors, int64, stepped inputs | 14,079.9 | 11,083.2 | 1.27× faster |
| 2D minimum with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 151,160.9 | 117,394.1 | 1.29× faster |
| Array method: tolist.rows | 3 × 3 float64 | 174.0 | 134.7 | 1.29× faster |
| Output reuse: 2D minimum with matrix and column broadcast **Below 2.0×** | 35,937 × 9 by 35,937 × 1, float64/float64 | 152,185.9 | 117,255.7 | 1.30× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 541.5 | 417.0 | 1.30× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 542.0 | 417.0 | 1.30× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 131.4 | 101.0 | 1.30× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 541.0 | 416.0 | 1.30× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 541.0 | 416.0 | 1.30× faster |
| 2D logical and with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 269,777.9 | 206,968.6 | 1.30× faster |
| Output reuse: 2D logical and with matrix and column broadcast **Below 2.0×** | 35,937 × 9 by 35,937 × 1, float64/float64 | 269,669.0 | 206,860.6 | 1.30× faster |
| Output reuse: 2D minimum with matrix and column broadcast **Below 2.0×** | 512 × 3 by 512 × 1, float64/float64 | 1,826.8 | 1,385.8 | 1.32× faster |
| Output reuse: 2D maximum with matrix and column broadcast **Below 2.0×** | 512 × 3 by 512 × 1, float64/float64 | 1,832.0 | 1,385.3 | 1.32× faster |
| Output reuse: arcsinh **Below 2.0×** | 8 × 3, float64 | 363.8 | 273.9 | 1.33× faster |
| Output reuse: sqrt **Below 2.0×** | 512 × 3, float64 | 709.7 | 532.7 | 1.33× faster |
| Arguments: astype copy | 512 × 3, float64 | 116.7 | 87.5 | 1.33× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 500.0 | 375.0 | 1.33× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 500.0 | 375.0 | 1.33× faster |
| Arguments: astype copy | 8 × 3, float64 | 109.2 | 81.5 | 1.34× faster |
| Output reuse: 2D maximum with matrix and column broadcast **Below 2.0×** | 35,937 × 9 by 35,937 × 1, float64/float64 | 150,985.1 | 112,483.2 | 1.34× faster |
| 2D maximum with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 151,747.3 | 112,728.8 | 1.35× faster |
| Output reuse: floor **Below 2.0×** | 128 × 256, float64, column-major input and output | 5,581.7 | 4,138.2 | 1.35× faster |
| Array method: ravel | 1,024 elements | 97.2 | 71.5 | 1.36× faster |
| Array method: ravel | 3 elements | 97.2 | 71.5 | 1.36× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 625.0 | 459.0 | 1.36× faster |
| Strided predicates: signbit | 128 × 256, float64, transposed, column-major output | 3,553.0 | 2,602.5 | 1.37× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 458.0 | 333.0 | 1.38× faster |
| zeros | 1,024 elements | 242.4 | 175.6 | 1.38× faster |
| Output reuse: invert **Below 2.0×** | 128 × 256, int64, column-major input and output | 5,826.5 | 4,215.6 | 1.38× faster |
| 2D minimum with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 2,629.1 | 1,897.1 | 1.39× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 1,481.5 | 1,062.9 | 1.39× faster |
| 2D maximum with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 2,649.4 | 1,897.6 | 1.40× faster |
| 2D logical and with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 4,452.8 | 3,188.7 | 1.40× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 1,166.0 | 833.0 | 1.40× faster |
| Output reuse: sqrt **Below 2.0×** | 128 × 256, float64, column-major input and output | 10,808.4 | 7,709.8 | 1.40× faster |
| float64 | scalar 3 | 86.8 | 61.9 | 1.40× faster |
| Output reuse: divide **Below 2.0×** | 128 × 256, float64, column-major input and output | 8,348.5 | 5,941.0 | 1.41× faster |
| Output reuse: bitwise xor **Below 2.0×** | 128 × 256, int64, column-major input and output | 8,342.3 | 5,918.7 | 1.41× faster |
| float64 | scalar 1,024 | 86.6 | 61.3 | 1.41× faster |
| Output reuse: 2D logical and with matrix and column broadcast **Below 2.0×** | 512 × 9 by 512 × 1, float64/float64 | 4,442.9 | 3,116.8 | 1.43× faster |
| Output reuse: square **Below 2.0×** | 128 × 256, float64, column-major input and output | 5,947.9 | 4,151.3 | 1.43× faster |
| Column-major output: sqrt | 128 × 256, float64, transposed | 10,970.6 | 7,641.3 | 1.44× faster |
| Output reuse: arcsin **Below 2.0×** | 8 × 3, float64 | 296.7 | 206.6 | 1.44× faster |
| Output reuse: absolute **Below 2.0×** | 128 × 256, float64, column-major input and output | 5,936.4 | 4,126.6 | 1.44× faster |
| Output reuse: add **Below 2.0×** | 128 × 256, int64, column-major input and output | 8,509.1 | 5,908.8 | 1.44× faster |
| Column-major output: absolute | 128 × 256, float64, transposed | 6,087.7 | 4,208.8 | 1.45× faster |
| Output reuse: multiply **Below 2.0×** | 128 × 256, float64, column-major input and output | 8,515.2 | 5,880.5 | 1.45× faster |
| Column-major output: floor | 128 × 256, float64, transposed | 6,085.0 | 4,176.9 | 1.46× faster |
| Output reuse: bitwise or **Below 2.0×** | 128 × 256, int64, column-major input and output | 8,620.5 | 5,915.5 | 1.46× faster |
| Output reuse: 2D minimum with matrix and column broadcast **Below 2.0×** | 512 × 9 by 512 × 1, float64/float64 | 2,512.6 | 1,721.8 | 1.46× faster |
| Output reuse: 2D maximum with matrix and column broadcast **Below 2.0×** | 512 × 9 by 512 × 1, float64/float64 | 2,515.4 | 1,715.5 | 1.47× faster |
| Column-major output: square | 128 × 256, float64, transposed | 6,089.2 | 4,151.4 | 1.47× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 458.5 | 312.5 | 1.47× faster |
| Output reuse: negative **Below 2.0×** | 128 × 256, float64, column-major input and output | 6,000.6 | 4,087.7 | 1.47× faster |
| Column-major output: invert | 128 × 256, int64, transposed | 6,087.8 | 4,128.2 | 1.47× faster |
| Output reuse: subtract **Below 2.0×** | 128 × 256, float64, column-major input and output | 8,674.3 | 5,880.9 | 1.47× faster |
| Output reuse: add **Below 2.0×** | 128 × 256, float64, column-major input and output | 8,676.6 | 5,877.6 | 1.48× faster |
| Output reuse: log1p **Below 2.0×** | 8 × 3, float64 | 297.6 | 201.4 | 1.48× faster |
| Output reuse: add **Below 2.0×** | 32,768 elements, packed float64 | 8,691.6 | 5,880.1 | 1.48× faster |
| Output reuse: bitwise and **Below 2.0×** | 128 × 256, int64, column-major input and output | 8,671.4 | 5,848.1 | 1.48× faster |
| Column-major output: bitwise xor | 128 × 256, int64, transposed | 8,759.7 | 5,898.1 | 1.49× faster |
| Column-major output: bitwise and | 128 × 256, int64, transposed | 8,773.8 | 5,896.5 | 1.49× faster |
| Column-major output: negative | 128 × 256, float64, transposed | 6,152.8 | 4,133.5 | 1.49× faster |
| nvarray | 1,024 elements | 237.0 | 158.8 | 1.49× faster |
| Column-major output: add | 128 × 256, int64, transposed | 8,783.4 | 5,884.2 | 1.49× faster |
| Column-major output: divide | 128 × 256, float64, transposed | 8,834.7 | 5,907.7 | 1.50× faster |
| Output reuse: sinh **Below 2.0×** | 8 × 3, float64 | 276.3 | 184.7 | 1.50× faster |
| Column-major output: bitwise or | 128 × 256, int64, transposed | 8,776.4 | 5,861.1 | 1.50× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 1,619.3 | 1,080.9 | 1.50× faster |
| Column-major output: add | 128 × 256, float64, transposed | 8,875.7 | 5,919.2 | 1.50× faster |
| Column-major output: multiply | 128 × 256, float64, transposed | 8,846.4 | 5,885.0 | 1.50× faster |
| Column-major output: subtract | 128 × 256, float64, transposed | 8,839.5 | 5,875.7 | 1.50× faster |
| sqrt | 1,024 elements | 597.0 | 393.6 | 1.52× faster |
| Output reuse: Temporary arrays: multiply **Below 2.0×** | 35,937 elements, float64, vector/vector | 9,487.7 | 6,174.4 | 1.54× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 1,641.6 | 1,063.5 | 1.54× faster |
| Output reuse: arctan **Below 2.0×** | 8 × 3, float64 | 283.9 | 183.7 | 1.54× faster |
| 2D logical xor with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 136,589.5 | 86,429.0 | 1.58× faster |
| Output reuse: 2D logical xor with matrix and column broadcast **Below 2.0×** | 35,937 × 3 by 35,937 × 1, float64/float64 | 136,448.6 | 86,326.0 | 1.58× faster |
| Temporary arrays: subtract | 9,801 elements, float64, vector/scalar | 1,530.6 | 967.9 | 1.58× faster |
| dot | 4 × 4 × 128 and 16 vectors, float64, stepped inputs | 12,588.1 | 7,894.6 | 1.59× faster |
| Output reuse: expm1 **Below 2.0×** | 8 × 3, float64 | 267.9 | 167.8 | 1.60× faster |
| iterable | 3 elements | 92.8 | 58.1 | 1.60× faster |
| iterable | 1,024 elements | 93.2 | 58.1 | 1.60× faster |
| Output reuse: log **Below 2.0×** | 8 × 3, float64 | 267.3 | 165.8 | 1.61× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 875.0 | 542.0 | 1.61× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 875.0 | 542.0 | 1.61× faster |
| Output reuse: 2D logical or with column and row broadcast **Below 2.0×** | 35,937 × 1 by 9, float64/float64 | 334,755.1 | 207,044.2 | 1.62× faster |
| 2D logical or with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 334,898.2 | 206,958.8 | 1.62× faster |
| sqrt out **Below 2.0×** | 512 elements | 425.0 | 262.5 | 1.62× faster |
| maximum | 1,024 elements | 497.5 | 306.6 | 1.62× faster |
| 2D add with column and row broadcast | 512 × 1 by 8, float64/float64 | 3,741.8 | 2,302.6 | 1.63× faster |
| empty | 1,024 elements | 145.1 | 89.0 | 1.63× faster |
| Output reuse: log10 **Below 2.0×** | 8 × 3, float64 | 275.6 | 168.9 | 1.63× faster |
| Output reuse: exp **Below 2.0×** | 8 × 3, float64 | 256.4 | 156.9 | 1.63× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 750.0 | 458.0 | 1.64× faster |
| 2D multiply with column and row broadcast | 512 × 1 by 8, float64/float64 | 3,745.4 | 2,285.3 | 1.64× faster |
| 2D subtract with column and row broadcast | 512 × 1 by 8, float64/float64 | 3,741.6 | 2,281.0 | 1.64× faster |
| Output reuse: 2D logical or with column and row broadcast **Below 2.0×** | 512 × 1 by 9, float64/float64 | 5,390.0 | 3,277.4 | 1.64× faster |
| Output reuse: log2 **Below 2.0×** | 8 × 3, float64 | 267.8 | 162.7 | 1.65× faster |
| minimum | 1,024 elements | 497.5 | 301.6 | 1.65× faster |
| 2D repeat, axis 0 | 48 × 64, count 2 | 1,383.5 | 832.9 | 1.66× faster |
| 2D subtract with column and row broadcast | 8 by 512 × 1, float64/float64 | 3,729.9 | 2,241.8 | 1.66× faster |
| Output reuse: sum Boolean rows **Below 2.0×** | 512 × 64, bool | 11,215.3 | 6,740.6 | 1.66× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 833.0 | 500.0 | 1.67× faster |
| 2D logical or with column and row broadcast | 512 × 1 by 9, float64/float64 | 5,389.5 | 3,232.0 | 1.67× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 834.0 | 500.0 | 1.67× faster |
| 2D add with column and row broadcast | 512 × 1 by 9, float64/float64 | 4,157.1 | 2,485.1 | 1.67× faster |
| 2D multiply with column and row broadcast | 512 × 1 by 9, float64/float64 | 4,159.1 | 2,467.4 | 1.69× faster |
| Output reuse: 2D logical or with column and row broadcast **Below 2.0×** | 35,937 × 1 by 8, float64/float64 | 310,449.8 | 184,111.8 | 1.69× faster |
| Output reuse: 2D logical or with column and row broadcast **Below 2.0×** | 512 × 1 by 8, float64/float64 | 4,986.6 | 2,953.6 | 1.69× faster |
| 2D logical or with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 310,727.5 | 184,022.8 | 1.69× faster |
| 2D subtract with column and row broadcast | 512 × 1 by 9, float64/float64 | 4,187.4 | 2,466.5 | 1.70× faster |
| Array method: flatten | 1,024 elements | 334.8 | 196.5 | 1.70× faster |
| 2D subtract with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 242,046.7 | 141,516.1 | 1.71× faster |
| vector norm: ord=2, axis=0 | 512 elements | 1,331.0 | 777.9 | 1.71× faster |
| Output reuse: 2D subtract with column and row broadcast **Below 2.0×** | 35,937 × 1 by 9, float64/float64 | 241,812.0 | 141,210.7 | 1.71× faster |
| 2D logical or with column and row broadcast | 512 × 1 by 8, float64/float64 | 4,978.4 | 2,906.2 | 1.71× faster |
| 2D divide with column and row broadcast | 9 by 35,937 × 1, float64/float64 | 249,665.3 | 145,657.8 | 1.71× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 750.0 | 437.5 | 1.71× faster |
| Output reuse: 2D divide with column and row broadcast **Below 2.0×** | 9 by 35,937 × 1, float64/float64 | 249,515.4 | 145,539.0 | 1.71× faster |
| Output reuse: 2D subtract with column and row broadcast **Below 2.0×** | 9 by 35,937 × 1, float64/float64 | 242,363.8 | 141,188.1 | 1.72× faster |
| 2D subtract with column and row broadcast | 9 by 35,937 × 1, float64/float64 | 242,880.4 | 141,459.4 | 1.72× faster |
| Output reuse: 2D add with column and row broadcast **Below 2.0×** | 512 × 1 by 9, float64/float64 | 4,057.6 | 2,363.1 | 1.72× faster |
| Output reuse: 2D add with column and row broadcast **Below 2.0×** | 512 × 1 by 8, float64/float64 | 3,737.1 | 2,176.4 | 1.72× faster |
| Output reuse: 2D subtract with column and row broadcast **Below 2.0×** | 8 by 512 × 1, float64/float64 | 3,730.9 | 2,166.9 | 1.72× faster |
| 2D logical or with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 119,322.2 | 69,213.0 | 1.72× faster |
| 2D tile | 48 × 64, reps (2, 3) | 5,429.9 | 3,148.1 | 1.72× faster |
| 2D subtract with column and row broadcast | 9 by 512 × 1, float64/float64 | 4,185.7 | 2,426.8 | 1.72× faster |
| Output reuse: 2D logical or with matrix and column broadcast **Below 2.0×** | 35,937 × 3 by 35,937 × 1, float64/float64 | 119,183.4 | 69,093.2 | 1.72× faster |
| Output reuse: 2D multiply with column and row broadcast **Below 2.0×** | 512 × 1 by 8, float64/float64 | 3,742.9 | 2,167.8 | 1.73× faster |
| Output reuse: 2D subtract with column and row broadcast **Below 2.0×** | 512 × 1 by 8, float64/float64 | 3,738.1 | 2,164.8 | 1.73× faster |
| Output reuse: 2D multiply with column and row broadcast **Below 2.0×** | 512 × 1 by 9, float64/float64 | 4,064.3 | 2,353.6 | 1.73× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 791.5 | 458.0 | 1.73× faster |
| Output reuse: 2D divide with column and row broadcast **Below 2.0×** | 8 by 512 × 1, float64/float64 | 3,862.9 | 2,234.2 | 1.73× faster |
| Strided predicates: isnan | 256 × 128, float64, fully reversed | 5,531.0 | 3,198.1 | 1.73× faster |
| Output reuse: 2D subtract with column and row broadcast **Below 2.0×** | 9 by 512 × 1, float64/float64 | 4,082.8 | 2,353.5 | 1.73× faster |
| 2D multiply with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 246,297.8 | 141,529.4 | 1.74× faster |
| 2D add with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 246,339.4 | 141,538.0 | 1.74× faster |
| Output reuse: 2D subtract with column and row broadcast **Below 2.0×** | 512 × 1 by 9, float64/float64 | 4,094.6 | 2,351.2 | 1.74× faster |
| Output reuse: 2D add with column and row broadcast **Below 2.0×** | 35,937 × 1 by 9, float64/float64 | 246,148.5 | 141,216.3 | 1.74× faster |
| Output reuse: 2D multiply with column and row broadcast **Below 2.0×** | 35,937 × 1 by 9, float64/float64 | 246,204.4 | 141,211.3 | 1.74× faster |
| Output reuse: sin **Below 2.0×** | 4 × 4 × 8, stepped int64 input and float64 output | 978.1 | 560.7 | 1.74× faster |
| Output reuse: 2D divide with column and row broadcast **Below 2.0×** | 9 by 512 × 1, float64/float64 | 4,223.5 | 2,418.6 | 1.75× faster |
| frombuffer.writable | 3 elements | 147.2 | 84.3 | 1.75× faster |
| Typed indices: repeat | 1,024 indices, int64 vector, strided int64 counts | 2,483.0 | 1,421.5 | 1.75× faster |
| 2D divide with column and row broadcast | 8 by 35,937 × 1, float64/float64 | 232,029.8 | 132,674.8 | 1.75× faster |
| 2D logical xor with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 2,562.7 | 1,465.2 | 1.75× faster |
| Output reuse: 2D divide with column and row broadcast **Below 2.0×** | 8 by 35,937 × 1, float64/float64 | 232,410.1 | 132,546.0 | 1.75× faster |
| Output reuse: 2D logical and with column and row broadcast **Below 2.0×** | 35,937 × 1 by 9, float64/float64 | 363,975.1 | 207,055.9 | 1.76× faster |
| Output reuse: 2D subtract with column and row broadcast **Below 2.0×** | 8 by 35,937 × 1, float64/float64 | 225,460.4 | 128,199.7 | 1.76× faster |
| 2D logical and with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 364,008.6 | 206,939.2 | 1.76× faster |
| Output reuse: 2D divide with column and row broadcast **Below 2.0×** | 35,937 × 1 by 9, float64/float64 | 248,493.4 | 141,252.2 | 1.76× faster |
| 2D subtract with column and row broadcast | 8 by 35,937 × 1, float64/float64 | 226,133.0 | 128,476.4 | 1.76× faster |
| 2D divide with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 248,877.1 | 141,392.7 | 1.76× faster |
| empty | 3 elements | 120.7 | 68.4 | 1.76× faster |
| 2D minimum with broadcast row | 512 × 2, float64/float64 | 2,772.5 | 1,569.5 | 1.77× faster |
| Array method: copy | 1,024 elements | 333.8 | 189.0 | 1.77× faster |
| Output reuse: arccos **Below 2.0×** | 8 × 3, float64 | 292.0 | 165.1 | 1.77× faster |
| frombuffer.writable | 1,024 elements | 150.6 | 85.1 | 1.77× faster |
| Output reuse: 2D subtract with column and row broadcast **Below 2.0×** | 35,937 × 1 by 8, float64/float64 | 228,445.0 | 128,237.4 | 1.78× faster |
| 2D multiply with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 229,124.5 | 128,536.5 | 1.78× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 1,042.0 | 584.0 | 1.78× faster |
| Output reuse: 2D multiply with column and row broadcast **Below 2.0×** | 35,937 × 1 by 8, float64/float64 | 228,897.0 | 128,215.0 | 1.79× faster |
| 2D subtract with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 229,525.1 | 128,543.6 | 1.79× faster |
| Output reuse: 2D divide with column and row broadcast **Below 2.0×** | 512 × 1 by 8, float64/float64 | 3,876.1 | 2,170.5 | 1.79× faster |
| 2D divide with column and row broadcast | 8 by 512 × 1, float64/float64 | 3,884.0 | 2,174.8 | 1.79× faster |
| Output reuse: 2D add with column and row broadcast **Below 2.0×** | 35,937 × 1 by 8, float64/float64 | 229,005.9 | 128,207.6 | 1.79× faster |
| 2D add with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 229,624.6 | 128,475.9 | 1.79× faster |
| Output reuse: power **Below 2.0×** | 8 × 3, float64 | 530.0 | 295.2 | 1.80× faster |
| Output reuse: 2D divide with column and row broadcast **Below 2.0×** | 512 × 1 by 9, float64/float64 | 4,235.1 | 2,355.7 | 1.80× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 750.0 | 417.0 | 1.80× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 750.0 | 417.0 | 1.80× faster |
| sin out **Below 2.0×** | 8 elements | 262.5 | 145.9 | 1.80× faster |
| Output reuse: 2D logical and with column and row broadcast **Below 2.0×** | 512 × 1 by 9, float64/float64 | 5,918.9 | 3,279.1 | 1.81× faster |
| concatenate | 1,024 elements | 704.4 | 388.0 | 1.82× faster |
| bitwise and | 1,024 elements | 450.1 | 247.6 | 1.82× faster |
| Output reuse: floor **Below 2.0×** | 512 × 3, float64 | 389.5 | 214.2 | 1.82× faster |
| bitwise or | 1,024 elements | 452.0 | 247.9 | 1.82× faster |
| bitwise xor | 1,024 elements | 452.0 | 247.9 | 1.82× faster |
| nvarray | 3 elements | 125.7 | 68.8 | 1.83× faster |
| inner | 4 × 4 × 128 and 16 vectors, float64, stepped inputs | 12,920.4 | 7,062.8 | 1.83× faster |
| Output reuse: 2D logical xor with matrix and column broadcast **Below 2.0×** | 512 × 3 by 512 × 1, float64/float64 | 2,570.1 | 1,403.2 | 1.83× faster |
| 2D divide with column and row broadcast | 9 by 512 × 1, float64/float64 | 4,323.4 | 2,358.8 | 1.83× faster |
| 2D divide with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 235,332.3 | 128,388.9 | 1.83× faster |
| Output reuse: 2D logical and with column and row broadcast **Below 2.0×** | 512 × 1 by 8, float64/float64 | 5,413.1 | 2,951.8 | 1.83× faster |
| zeros | 3 elements | 125.7 | 68.5 | 1.83× faster |
| Output reuse: 2D divide with column and row broadcast **Below 2.0×** | 35,937 × 1 by 8, float64/float64 | 235,442.7 | 128,236.9 | 1.84× faster |
| 2D logical and with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 338,875.8 | 183,984.7 | 1.84× faster |
| 2D logical and with column and row broadcast | 512 × 1 by 9, float64/float64 | 5,910.2 | 3,208.8 | 1.84× faster |
| 2D divide with column and row broadcast | 512 × 1 by 8, float64/float64 | 3,883.3 | 2,107.8 | 1.84× faster |
| Output reuse: 2D logical and with column and row broadcast **Below 2.0×** | 35,937 × 1 by 8, float64/float64 | 339,187.9 | 184,098.3 | 1.84× faster |
| Output reuse: add **Below 2.0×** | 16 × 8, int64, column-major input and output | 319.3 | 172.7 | 1.85× faster |
| 2D minimum with broadcast row | 512 × 3, float64/float64 | 3,580.7 | 1,930.9 | 1.85× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,166.5 | 1,167.0 | 1.86× faster |
| Array protocol: unpickle | 1,024 int64 elements | 2,057.0 | 1,107.8 | 1.86× faster |
| Output reuse: invert **Below 2.0×** | 512 × 3, int64 | 379.8 | 204.5 | 1.86× faster |
| Output reuse: add **Below 2.0×** | 16 × 8, float64, column-major input and output | 322.5 | 172.1 | 1.87× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,187.5 | 1,167.0 | 1.87× faster |
| arcsinh | 3 elements | 257.2 | 137.0 | 1.88× faster |
| 2D logical and with column and row broadcast | 512 × 1 by 8, float64/float64 | 5,411.1 | 2,881.5 | 1.88× faster |
| Output reuse: 2D logical xor with column and row broadcast **Below 2.0×** | 35,937 × 1 by 9, float64/float64 | 398,315.7 | 211,332.6 | 1.88× faster |
| 2D divide with column and row broadcast | 512 × 1 by 9, float64/float64 | 4,332.0 | 2,296.5 | 1.89× faster |
| 2D logical xor with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 398,493.5 | 211,244.6 | 1.89× faster |
| 2D logical and with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 131,002.3 | 69,208.2 | 1.89× faster |
| Strided predicates: signbit | 4 × 32 × 32, int64, reversed batches, stepped last axis | 2,348.3 | 1,240.5 | 1.89× faster |
| Output reuse: 2D logical and with matrix and column broadcast **Below 2.0×** | 35,937 × 3 by 35,937 × 1, float64/float64 | 130,883.8 | 69,095.2 | 1.89× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 750.0 | 395.5 | 1.90× faster |
| interp | 128 × 128, strided float64 queries, 2 samples | 61,005.4 | 32,158.9 | 1.90× faster |
| 2D logical or with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 2,313.2 | 1,218.6 | 1.90× faster |
| Output reuse: square **Below 2.0×** | 512 × 3, float64 | 388.2 | 204.1 | 1.90× faster |
| Arguments: fmin zero out **Below 2.0×** | 512 × 3, float64 | 825.0 | 433.4 | 1.90× faster |
| Output reuse: abs **Below 2.0×** | 512 × 3, float64 | 392.7 | 206.2 | 1.90× faster |
| dot | 32 × 4 × 128 and 16 vectors, float64, stepped inputs | 98,133.8 | 51,532.8 | 1.90× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 604.2 | 316.6 | 1.91× faster |
| Arguments: fmax zero out **Below 2.0×** | 512 × 3, float64 | 827.1 | 433.4 | 1.91× faster |
| 2D less with matrix and column broadcast | 512 × 1 by 512 × 3, float64/float64 | 2,107.7 | 1,103.9 | 1.91× faster |
| true divide | 1,024 elements | 484.1 | 253.5 | 1.91× faster |
| Output reuse: trunc **Below 2.0×** | 512 × 3, float64 | 390.3 | 204.3 | 1.91× faster |
| 2D divide with matrix and column broadcast | 512 × 1 by 512 × 3, float64/float64 | 1,822.1 | 953.4 | 1.91× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 463.8 | 242.6 | 1.91× faster |
| divide | 1,024 elements | 484.5 | 253.4 | 1.91× faster |
| add | 1,024 elements | 457.8 | 239.3 | 1.91× faster |
| operator.xor | 1,024 elements | 467.4 | 243.6 | 1.92× faster |
| Output reuse: 2D divide with matrix and column broadcast **Below 2.0×** | 512 × 1 by 512 × 3, float64/float64 | 1,818.9 | 946.3 | 1.92× faster |
| right shift | 1,024 elements | 490.7 | 255.1 | 1.92× faster |
| Output reuse: negative **Below 2.0×** | 512 × 3, float64 | 392.0 | 203.8 | 1.92× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 746.6 | 387.7 | 1.93× faster |
| 2D minimum with broadcast row | 512 × 4, float64/float64 | 4,223.8 | 2,191.7 | 1.93× faster |
| Output reuse: 2D logical xor with column and row broadcast **Below 2.0×** | 512 × 1 by 9, float64/float64 | 6,398.0 | 3,317.0 | 1.93× faster |
| Output reuse: subtract **Below 2.0×** | 16 × 8, float64, column-major input and output | 322.7 | 167.1 | 1.93× faster |
| Output reuse: multiply **Below 2.0×** | 16 × 8, float64, column-major input and output | 323.1 | 166.9 | 1.94× faster |
| Output reuse: square **Below 2.0×** | 16 × 8, float64, column-major input and output | 288.3 | 148.9 | 1.94× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 469.0 | 242.1 | 1.94× faster |
| 2D less with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 2,104.8 | 1,086.4 | 1.94× faster |
| Output reuse: sqrt **Below 2.0×** | 16 × 8, float64, column-major input and output | 290.0 | 149.4 | 1.94× faster |
| subtract | 1,024 elements | 455.0 | 233.8 | 1.95× faster |
| integer operator.matmul | 1,024 elements, int64 | 840.7 | 431.4 | 1.95× faster |
| 2D less with column and row broadcast | 512 × 1 by 9, float64/float64 | 5,004.6 | 2,567.6 | 1.95× faster |
| Output reuse: 2D logical xor with column and row broadcast **Below 2.0×** | 512 × 1 by 8, float64/float64 | 5,838.6 | 2,990.5 | 1.95× faster |
| Output reuse: ceil **Below 2.0×** | 512 × 3, float64 | 389.1 | 199.2 | 1.95× faster |
| 2D logical xor with column and row broadcast | 512 × 1 by 9, float64/float64 | 6,402.2 | 3,272.0 | 1.96× faster |
| Output reuse: Temporary arrays: stack **Below 2.0×** | 35,937 elements, float64, two vectors, strided third column | 51,510.6 | 26,324.2 | 1.96× faster |
| 2D logical xor with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 368,516.7 | 188,308.2 | 1.96× faster |
| Output reuse: add **Below 2.0×** | 1,024 elements, packed float64 | 407.6 | 208.2 | 1.96× faster |
| Output reuse: 2D logical xor with column and row broadcast **Below 2.0×** | 35,937 × 1 by 8, float64/float64 | 368,906.5 | 188,395.8 | 1.96× faster |
| 2D less with column and row broadcast | 512 × 1 by 8, float64/float64 | 4,630.5 | 2,364.2 | 1.96× faster |
| Output reuse: 2D minimum with broadcast row **Below 2.0×** | 512 × 3, float64/float64 | 3,309.8 | 1,688.4 | 1.96× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,125.0 | 1,084.0 | 1.96× faster |
| left shift | 1,024 elements | 461.1 | 235.1 | 1.96× faster |
| 2D divide with matrix and column broadcast | 35,937 × 1 by 35,937 × 3, float64/float64 | 94,339.7 | 47,986.6 | 1.97× faster |
| size | 3 elements | 145.0 | 73.7 | 1.97× faster |
| Output reuse: 2D divide with matrix and column broadcast **Below 2.0×** | 35,937 × 1 by 35,937 × 3, float64/float64 | 94,242.0 | 47,931.5 | 1.97× faster |
| size | 1,024 elements | 145.3 | 73.9 | 1.97× faster |
| 2D less with column and row broadcast | 9 by 512 × 1, float64/float64 | 5,002.8 | 2,540.7 | 1.97× faster |
| arcsin | 3 elements | 246.7 | 125.1 | 1.97× faster |
| Strided predicates: signbit | 256 × 128, float64, fully reversed | 5,522.7 | 2,800.6 | 1.97× faster |
| Temporary arrays: stack | 35,937 elements, float64, two vectors, strided third column | 51,723.5 | 26,169.0 | 1.98× faster |
| Output reuse: fmax **Below 2.0×** | 512 × 3, float64 | 770.2 | 389.5 | 1.98× faster |
| Output reuse: fmin **Below 2.0×** | 512 × 3, float64 | 770.3 | 389.3 | 1.98× faster |
| ndim | 1,024 elements | 119.9 | 60.5 | 1.98× faster |
| 2D less with column and row broadcast | 8 by 512 × 1, float64/float64 | 4,630.3 | 2,335.9 | 1.98× faster |
| 2D logical xor with column and row broadcast | 512 × 1 by 8, float64/float64 | 5,838.3 | 2,943.7 | 1.98× faster |
| 2D power with broadcast output **Below 2.0×** | 8 × 3, float64/int64, reversed inputs, strided output | 729.8 | 367.2 | 1.99× faster |
| ndim | 3 elements | 120.2 | 60.3 | 1.99× faster |
| operator.right shift | 1,024 elements | 504.9 | 253.1 | 1.99× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 917.0 | 459.0 | 2.00× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,167.0 | 1,084.0 | 2.00× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 750.0 | 375.0 | 2.00× faster |
| Output reuse: 2D less with column and row broadcast | 512 × 1 by 9, float64/float64 | 5,009.9 | 2,504.7 | 2.00× faster |
| Output reuse: cos | 8 × 3, float64 | 263.0 | 131.5 | 2.00× faster |
| Output reuse: rint | 512 × 3, float64 | 382.3 | 191.0 | 2.00× faster |
| Output reuse: 2D less with column and row broadcast | 9 by 35,937 × 1, float64/float64 | 308,254.2 | 153,995.4 | 2.00× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 667.0 | 333.0 | 2.00× faster |
| 2D less with column and row broadcast | 9 by 35,937 × 1, float64/float64 | 308,511.5 | 154,006.6 | 2.00× faster |
| Output reuse: 2D less with column and row broadcast | 9 by 512 × 1, float64/float64 | 5,024.0 | 2,507.6 | 2.00× faster |
| Output reuse: divide | 512 × 3, float64 | 632.4 | 315.6 | 2.00× faster |
| Output reuse: 2D logical or with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 2,321.7 | 1,158.2 | 2.00× faster |
| Arguments: empty like shape | 8 × 3, float64 | 270.6 | 135.0 | 2.00× faster |
| Output reuse: 2D less with column and row broadcast | 8 by 512 × 1, float64/float64 | 4,617.7 | 2,302.5 | 2.01× faster |
| Output reuse: 2D less with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 308,884.3 | 154,008.5 | 2.01× faster |
| 2D less with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 309,061.0 | 154,043.0 | 2.01× faster |
| Output reuse: 2D minimum with broadcast row | 512 × 2, float64/float64 | 2,720.4 | 1,354.8 | 2.01× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 845.7 | 420.4 | 2.01× faster |
| arange | 1,024 elements | 426.5 | 211.9 | 2.01× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 1,577.6 | 783.4 | 2.01× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 729.2 | 362.0 | 2.01× faster |
| Output reuse: 2D less with column and row broadcast | 512 × 1 by 8, float64/float64 | 4,633.7 | 2,300.3 | 2.01× faster |
| frombuffer | 3 elements | 165.1 | 81.9 | 2.02× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 9,000.0 | 4,458.0 | 2.02× faster |
| Output reuse: sign | 512 × 3, float64 | 985.8 | 487.9 | 2.02× faster |
| Array method: flatten | 3 elements | 173.0 | 85.6 | 2.02× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 8,937.5 | 4,417.0 | 2.02× faster |
| frombuffer | 1,024 elements | 164.6 | 81.3 | 2.03× faster |
| Output reuse: 2D less with column and row broadcast | 8 by 35,937 × 1, float64/float64 | 282,973.2 | 139,646.4 | 2.03× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 308.4 | 152.1 | 2.03× faster |
| Strided predicates: isfinite | 256 × 128, float64, fully reversed | 5,531.1 | 2,728.1 | 2.03× faster |
| 2D less with column and row broadcast | 8 by 35,937 × 1, float64/float64 | 283,615.7 | 139,654.3 | 2.03× faster |
| Strided predicates: isinf | 256 × 128, float64, fully reversed | 5,536.2 | 2,722.4 | 2.03× faster |
| Output reuse: tan | 8 × 3, float64 | 274.6 | 134.9 | 2.04× faster |
| Output reuse: divide | 16 × 8, float64, column-major input and output | 315.9 | 155.2 | 2.04× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 855.5 | 420.2 | 2.04× faster |
| Array protocol: pickle | 1,024 int64 elements | 3,002.3 | 1,473.5 | 2.04× faster |
| 2D less with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 284,799.4 | 139,686.0 | 2.04× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 8,625.0 | 4,229.5 | 2.04× faster |
| Output reuse: add | 512 × 3, float64 | 552.1 | 270.2 | 2.04× faster |
| Output reuse: 2D less with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 285,471.0 | 139,653.6 | 2.04× faster |
| operator.left shift | 1,024 elements | 476.1 | 232.9 | 2.04× faster |
| 2D logical and with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 2,486.9 | 1,215.7 | 2.05× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 756.7 | 369.3 | 2.05× faster |
| Strided predicates: isnan | 4 × 32 × 32, float64, reversed batches, stepped last axis | 2,337.4 | 1,138.9 | 2.05× faster |
| log1p | 3 elements | 246.8 | 120.2 | 2.05× faster |
| sqrt out | 8 elements | 239.6 | 116.6 | 2.05× faster |
| arctan | 3 elements | 246.2 | 119.8 | 2.06× faster |
| divmod | 1,024 elements | 5,253.7 | 2,555.7 | 2.06× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 885.6 | 430.3 | 2.06× faster |
| Order queries: searchsorted | 64 float64 values, 4 × 4 queries, strided | 854.3 | 414.6 | 2.06× faster |
| sinh | 3 elements | 245.7 | 118.9 | 2.07× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 294.8 | 142.5 | 2.07× faster |
| 2D less with matrix and column broadcast | 35,937 × 1 by 35,937 × 3, float64/float64 | 108,199.0 | 52,226.0 | 2.07× faster |
| 2D less with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 108,186.9 | 52,206.7 | 2.07× faster |
| exp | 3 elements | 243.3 | 117.3 | 2.07× faster |
| log2 | 3 elements | 244.3 | 117.7 | 2.08× faster |
| Output reuse: 2D less with matrix and column broadcast | 35,937 × 1 by 35,937 × 3, float64/float64 | 108,080.5 | 52,042.7 | 2.08× faster |
| Output reuse: Temporary arrays: stack | 9,801 elements, float64, two vectors, strided third column | 15,435.6 | 7,431.0 | 2.08× faster |
| Output reuse: 2D less with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 108,046.2 | 52,004.5 | 2.08× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 8,750.0 | 4,209.0 | 2.08× faster |
| Column-major output: subtract | 16 × 8, float64, transposed | 367.7 | 176.8 | 2.08× faster |
| expm1 | 3 elements | 244.5 | 117.5 | 2.08× faster |
| log | 3 elements | 245.7 | 118.0 | 2.08× faster |
| Output reuse: 2D minimum with broadcast row | 512 × 4, float64/float64 | 4,084.1 | 1,960.1 | 2.08× faster |
| sort | 256 × 64, int64, wide range, strided axis 0 | 320,504.7 | 153,728.2 | 2.08× faster |
| nanmax | 1,024 elements, finite/NaN | 1,644.8 | 788.7 | 2.09× faster |
| Output reuse: floor | 16 × 8, float64, column-major input and output | 289.7 | 138.9 | 2.09× faster |
| Array method: copy | 3 elements | 171.0 | 81.9 | 2.09× faster |
| nanmin | 1,024 elements, finite/NaN | 1,650.0 | 789.9 | 2.09× faster |
| reshape | 1,024 elements | 413.2 | 197.8 | 2.09× faster |
| log10 | 3 elements | 244.9 | 117.1 | 2.09× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 1,602.9 | 765.8 | 2.09× faster |
| where(condition): 2d | 512 × 2 | 4,435.4 | 2,118.8 | 2.09× faster |
| integer add | 1,024 elements, int64 | 447.7 | 213.8 | 2.09× faster |
| Output reuse: degrees | 8 × 3, float64 | 225.2 | 107.5 | 2.09× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 492.0 | 234.7 | 2.10× faster |
| Output reuse: negative | 16 × 8, float64, column-major input and output | 291.5 | 139.0 | 2.10× faster |
| Output reuse: invert | 16 × 8, int64, column-major input and output | 286.2 | 136.4 | 2.10× faster |
| Output reuse: absolute | 16 × 8, float64, column-major input and output | 292.0 | 139.1 | 2.10× faster |
| square | 1,024 elements | 414.6 | 197.4 | 2.10× faster |
| integer negative | 1,024 elements, int64 | 414.1 | 197.1 | 2.10× faster |
| Output reuse: bitwise xor | 16 × 8, int64, column-major input and output | 317.6 | 151.1 | 2.10× faster |
| integer absolute | 1,024 elements, int64 | 416.7 | 198.1 | 2.10× faster |
| multiply | 1,024 elements | 456.0 | 216.7 | 2.10× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 721.5 | 342.8 | 2.10× faster |
| Output reuse: bitwise or | 16 × 8, int64, column-major input and output | 318.1 | 150.9 | 2.11× faster |
| arctan2 | 3 elements | 264.8 | 125.3 | 2.11× faster |
| Output reuse: bitwise and | 16 × 8, int64, column-major input and output | 320.8 | 151.4 | 2.12× faster |
| integer abs | 1,024 elements, int64 | 409.5 | 193.0 | 2.12× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 708.0 | 333.5 | 2.12× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 780.1 | 366.5 | 2.13× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 721.4 | 338.5 | 2.13× faster |
| where(condition): 1d | 8 elements | 258.4 | 120.8 | 2.14× faster |
| isnan | 1,024 elements | 386.2 | 180.2 | 2.14× faster |
| Temporary arrays: stack | 9,801 elements, float64, two vectors, strided third column | 15,605.2 | 7,278.1 | 2.14× faster |
| Arguments: empty like shape | 512 × 3, float64 | 304.1 | 141.7 | 2.15× faster |
| integer subtract | 1,024 elements, int64 | 447.6 | 208.3 | 2.15× faster |
| bitwise invert | 1,024 elements | 413.8 | 192.4 | 2.15× faster |
| trunc | 1,024 elements | 414.6 | 192.7 | 2.15× faster |
| Output reuse: 2D logical and with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 2,491.4 | 1,158.0 | 2.15× faster |
| Column-major output: divide | 16 × 8, float64, transposed | 357.7 | 165.9 | 2.16× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,875.0 | 1,333.0 | 2.16× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,875.0 | 1,333.0 | 2.16× faster |
| Typed indices: unravel index | 1,024 indices, strided int64 matrix, C order | 3,567.8 | 1,653.6 | 2.16× faster |
| bitwise not | 1,024 elements | 411.1 | 190.5 | 2.16× faster |
| Array method: astype | 3 elements | 212.7 | 98.5 | 2.16× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 921.9 | 426.4 | 2.16× faster |
| Output reuse: radians | 8 × 3, float64 | 222.2 | 102.7 | 2.16× faster |
| Output reuse: sum | 512 × 3, float64 | 4,125.2 | 1,906.4 | 2.16× faster |
| integer multiply | 1,024 elements, int64 | 721.5 | 333.0 | 2.17× faster |
| Output reuse: logical not | 16 × 8, float64, column-major input and output | 330.5 | 152.3 | 2.17× faster |
| empty like | 3 elements | 184.5 | 85.0 | 2.17× faster |
| Output reuse: floor divide | 8 × 3, float64 | 477.5 | 219.5 | 2.18× faster |
| Output reuse: 2D less with matrix and column broadcast | 512 × 1 by 512 × 3, float64/float64 | 2,115.7 | 972.3 | 2.18× faster |
| Output reuse: isfinite | 512 × 3, float64 | 349.5 | 160.5 | 2.18× faster |
| negative | 1,024 elements | 422.8 | 194.0 | 2.18× faster |
| Output reuse: multiply | 512 × 3, float64 | 550.9 | 252.0 | 2.19× faster |
| isinf | 1,024 elements | 386.1 | 176.6 | 2.19× faster |
| 2D add with broadcast output | 8 × 3, float64/float64, contiguous | 588.2 | 268.9 | 2.19× faster |
| integer operator.power | 3 elements, int64 | 263.7 | 120.5 | 2.19× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 704.4 | 321.8 | 2.19× faster |
| Output reuse: subtract | 512 × 3, float64 | 552.6 | 252.4 | 2.19× faster |
| Arguments: transpose axes | 8 × 3, float64 | 315.8 | 144.2 | 2.19× faster |
| Column-major output: sqrt | 16 × 8, float64, transposed | 330.9 | 151.0 | 2.19× faster |
| where(condition): 2d | 8 × 2 | 429.2 | 195.8 | 2.19× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 793.9 | 361.8 | 2.19× faster |
| Arguments: transpose axes | 512 × 3, float64 | 329.2 | 150.0 | 2.19× faster |
| sum | 4 × 32 × 8 × 8, int64, strided axes (0, 2) | 14,072.0 | 6,409.2 | 2.20× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 962.1 | 437.5 | 2.20× faster |
| floor | 1,024 elements | 416.3 | 189.2 | 2.20× faster |
| inner | 32 × 4 × 128 and 16 vectors, float64, stepped inputs | 99,801.7 | 45,362.3 | 2.20× faster |
| abs | 1,024 elements | 422.4 | 192.0 | 2.20× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 724.6 | 329.3 | 2.20× faster |
| invert | 1,024 elements | 414.6 | 188.0 | 2.21× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 281.5 | 127.1 | 2.21× faster |
| fmax | 1,024 elements | 513.3 | 231.8 | 2.21× faster |
| absolute | 1,024 elements | 418.7 | 189.0 | 2.22× faster |
| atleast 1d | 1,024 elements | 162.3 | 73.2 | 2.22× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 9,791.0 | 4,417.0 | 2.22× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 9,395.5 | 4,229.5 | 2.22× faster |
| integer operator.negative | 1,024 elements, int64 | 420.4 | 189.2 | 2.22× faster |
| linalg.norm | 24 × 18, float64, ord='nuc' | 24,440.8 | 10,993.2 | 2.22× faster |
| squeeze | 1 × 16 × 64 | 206.7 | 92.9 | 2.22× faster |
| 2D multiply with broadcast output | 8 × 3, float64/float64, contiguous | 579.8 | 260.4 | 2.23× faster |
| Column-major output: add | 16 × 8, float64, transposed | 363.0 | 163.0 | 2.23× faster |
| 2D clip with broadcast row | 35,937 × 3, float64, row bounds | 441,832.3 | 198,153.4 | 2.23× faster |
| fmin | 1,024 elements | 513.3 | 230.0 | 2.23× faster |
| atleast 1d | 3 elements | 162.3 | 72.7 | 2.23× faster |
| Column-major output: add | 16 × 8, int64, transposed | 359.7 | 161.0 | 2.23× faster |
| Column-major output: bitwise and | 16 × 8, int64, transposed | 358.7 | 160.5 | 2.23× faster |
| concatenate | 3 elements | 397.3 | 177.6 | 2.24× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 9,791.5 | 4,375.0 | 2.24× faster |
| random.rand | 1,024 elements | 3,780.2 | 1,685.6 | 2.24× faster |
| Column-major output: logical not | 16 × 8, float64, transposed | 345.8 | 154.2 | 2.24× faster |
| integer less equal | 1,024 elements, int64 | 432.2 | 192.7 | 2.24× faster |
| integer less | 1,024 elements, int64 | 431.9 | 192.5 | 2.24× faster |
| integer operator.multiply | 1,024 elements, int64 | 737.7 | 328.8 | 2.24× faster |
| Column-major output: bitwise xor | 16 × 8, int64, transposed | 358.6 | 159.8 | 2.24× faster |
| integer equal | 1,024 elements, int64 | 432.8 | 192.7 | 2.25× faster |
| integer operator.add | 1,024 elements, int64 | 465.1 | 207.1 | 2.25× faster |
| Output reuse: 2D less with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 2,111.9 | 939.9 | 2.25× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 9,458.0 | 4,208.0 | 2.25× faster |
| Arguments: round decimals | 512 × 3, float64 | 2,145.8 | 954.2 | 2.25× faster |
| Array protocol: unpickle | 3 int64 elements | 1,917.5 | 852.2 | 2.25× faster |
| integer maximum | 1,024 elements, int64 | 510.0 | 226.5 | 2.25× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 734.1 | 325.8 | 2.25× faster |
| Output reuse: greater | 16 × 8, float64, column-major input and output | 358.3 | 159.1 | 2.25× faster |
| integer minimum | 1,024 elements, int64 | 510.6 | 226.6 | 2.25× faster |
| 2D divide with broadcast output | 8 × 3, float64/float64, contiguous | 572.6 | 254.1 | 2.25× faster |
| Column-major output: logical or | 16 × 8, float64, transposed | 375.2 | 166.5 | 2.25× faster |
| 2D divide with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 1,825.2 | 809.5 | 2.25× faster |
| Column-major output: bitwise or | 16 × 8, int64, transposed | 360.1 | 159.7 | 2.26× faster |
| Output reuse: less equal | 16 × 8, float64, column-major input and output | 357.1 | 158.3 | 2.26× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,916.0 | 1,292.0 | 2.26× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 510.0 | 225.8 | 2.26× faster |
| 2D true divide with broadcast output | 8 × 3, float64/float64, contiguous | 573.2 | 253.6 | 2.26× faster |
| integer greater | 1,024 elements, int64 | 435.3 | 192.5 | 2.26× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 1,992.4 | 881.2 | 2.26× faster |
| integer greater equal | 1,024 elements, int64 | 437.8 | 193.6 | 2.26× faster |
| Output reuse: equal | 16 × 8, float64, column-major input and output | 357.0 | 157.8 | 2.26× faster |
| Output reuse: less | 16 × 8, float64, column-major input and output | 357.3 | 157.9 | 2.26× faster |
| Output reuse: not equal | 16 × 8, float64, column-major input and output | 357.4 | 157.9 | 2.26× faster |
| Column-major output: multiply | 16 × 8, float64, transposed | 365.4 | 161.5 | 2.26× faster |
| shape | 1,024 elements | 134.8 | 59.4 | 2.27× faster |
| integer operator.subtract | 1,024 elements, int64 | 464.3 | 204.5 | 2.27× faster |
| integer not equal | 1,024 elements, int64 | 437.2 | 192.5 | 2.27× faster |
| rint | 1,024 elements | 413.5 | 182.0 | 2.27× faster |
| ceil | 1,024 elements | 415.8 | 182.6 | 2.28× faster |
| Output reuse: logical and | 16 × 8, float64, column-major input and output | 385.5 | 169.3 | 2.28× faster |
| sin | 3 elements | 235.7 | 103.3 | 2.28× faster |
| Output reuse: greater equal | 16 × 8, float64, column-major input and output | 357.8 | 156.8 | 2.28× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 934.4 | 409.2 | 2.28× faster |
| integer operator.absolute | 1,024 elements, int64 | 419.0 | 183.3 | 2.29× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 965.2 | 422.2 | 2.29× faster |
| shape | 3 elements | 135.3 | 59.2 | 2.29× faster |
| 2D subtract with broadcast output | 8 × 3, float64/float64, contiguous | 587.2 | 256.7 | 2.29× faster |
| Column-major output: less equal | 16 × 8, float64, transposed | 364.2 | 159.2 | 2.29× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 359.9 | 157.2 | 2.29× faster |
| integer operator.positive | 1,024 elements, int64 | 430.3 | 188.0 | 2.29× faster |
| Column-major output: less | 16 × 8, float64, transposed | 364.6 | 159.2 | 2.29× faster |
| Column-major output: not equal | 16 × 8, float64, transposed | 363.1 | 158.4 | 2.29× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 355.1 | 154.9 | 2.29× faster |
| tan | 3 elements | 237.2 | 103.2 | 2.30× faster |
| Arguments: reshape copy | 512 × 3, float64 | 910.4 | 395.8 | 2.30× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,875.0 | 1,250.0 | 2.30× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 358.7 | 155.9 | 2.30× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 1,993.8 | 866.2 | 2.30× faster |
| Output reuse: divmod | 8 × 3, float64 | 769.1 | 334.1 | 2.30× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 374.7 | 162.7 | 2.30× faster |
| Column-major output: greater equal | 16 × 8, float64, transposed | 365.4 | 158.5 | 2.30× faster |
| Column-major output: equal | 16 × 8, float64, transposed | 365.7 | 158.6 | 2.31× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 546.4 | 236.9 | 2.31× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 3,080.2 | 1,335.3 | 2.31× faster |
| dot | 4,096 values per vector, stepped bool vectors, no shared true value | 4,068.4 | 1,763.2 | 2.31× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 726.2 | 314.5 | 2.31× faster |
| cos | 3 elements | 237.7 | 102.9 | 2.31× faster |
| Output reuse: 2D divide with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 1,817.5 | 786.7 | 2.31× faster |
| Column-major output: square | 16 × 8, float64, transposed | 331.6 | 143.4 | 2.31× faster |
| arccos | 3 elements | 239.4 | 103.6 | 2.31× faster |
| Column-major output: invert | 16 × 8, int64, transposed | 328.3 | 142.0 | 2.31× faster |
| fmin.different | 1,024 elements | 493.9 | 213.5 | 2.31× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 786.0 | 339.8 | 2.31× faster |
| Column-major output: logical and | 16 × 8, float64, transposed | 393.2 | 170.0 | 2.31× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 727.4 | 314.5 | 2.31× faster |
| Output reuse: isinf | 512 × 3, float64 | 368.0 | 158.8 | 2.32× faster |
| Output reuse: signbit | 512 × 3, float64 | 324.4 | 139.9 | 2.32× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 693.0 | 298.8 | 2.32× faster |
| Output reuse: logical or | 16 × 8, float64, column-major input and output | 367.8 | 158.5 | 2.32× faster |
| integer floor divide | 1,024 elements, int64 | 1,606.6 | 691.3 | 2.32× faster |
| integer divmod | 1,024 elements, int64 | 2,225.7 | 957.5 | 2.32× faster |
| Output reuse: isnan | 512 × 3, float64 | 367.9 | 158.2 | 2.33× faster |
| Array method: min | 1,024 elements | 468.2 | 201.3 | 2.33× faster |
| isfinite | 1,024 elements | 372.9 | 160.1 | 2.33× faster |
| operator.divmod | 1,024 elements | 2,239.0 | 961.1 | 2.33× faster |
| Column-major output: greater | 16 × 8, float64, transposed | 368.7 | 158.1 | 2.33× faster |
| Arguments: bincount weights | 8 elements | 334.8 | 143.5 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 529.4 | 226.7 | 2.34× faster |
| integer operator.invert | 1,024 elements, int64 | 417.3 | 178.7 | 2.34× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 611.3 | 261.7 | 2.34× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 611.5 | 261.7 | 2.34× faster |
| 2D add with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 582.2 | 248.7 | 2.34× faster |
| integer remainder | 3 elements, int64 | 248.6 | 106.1 | 2.34× faster |
| Column-major output: negative | 16 × 8, float64, transposed | 333.6 | 142.3 | 2.34× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 774.7 | 330.1 | 2.35× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 323.2 | 137.7 | 2.35× faster |
| copysign | 3 elements | 262.8 | 111.9 | 2.35× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 728.5 | 310.1 | 2.35× faster |
| Arguments: interp period | 512 elements | 9,293.7 | 3,954.2 | 2.35× faster |
| Array method: max | 1,024 elements | 468.3 | 199.2 | 2.35× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 728.7 | 309.9 | 2.35× faster |
| Truth queries: nonzero | 3 × 6 × 4, float64, reversed batches, stepped last axis | 949.5 | 403.5 | 2.35× faster |
| Output reuse: greater | 128 × 256, float64, column-major input and output | 11,573.8 | 4,918.9 | 2.35× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 737.3 | 312.8 | 2.36× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 482.7 | 204.6 | 2.36× faster |
| Column-major output: equal | 128 × 256, float64, transposed | 11,628.4 | 4,927.4 | 2.36× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 717.8 | 304.0 | 2.36× faster |
| Column-major output: floor | 16 × 8, float64, transposed | 332.3 | 140.6 | 2.36× faster |
| Output reuse: less equal | 128 × 256, float64, column-major input and output | 11,565.6 | 4,894.5 | 2.36× faster |
| Arguments: fromiter count | 8 Python integers | 425.8 | 180.2 | 2.36× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 13,395.5 | 5,667.0 | 2.36× faster |
| Column-major output: absolute | 16 × 8, float64, transposed | 334.8 | 141.6 | 2.36× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 680.0 | 287.4 | 2.37× faster |
| Output reuse: less | 128 × 256, float64, column-major input and output | 11,554.9 | 4,884.2 | 2.37× faster |
| Output reuse: not equal | 128 × 256, float64, column-major input and output | 11,569.5 | 4,889.5 | 2.37× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 13,417.0 | 5,667.0 | 2.37× faster |
| count nonzero | 16,384 values, packed bool | 754.7 | 318.5 | 2.37× faster |
| Column-major output: greater equal | 128 × 256, float64, transposed | 11,623.1 | 4,903.3 | 2.37× faster |
| Output reuse: equal | 128 × 256, float64, column-major input and output | 11,563.9 | 4,877.9 | 2.37× faster |
| integer positive | 1,024 elements, int64 | 431.3 | 181.7 | 2.37× faster |
| integer operator.equal | 1,024 elements, int64 | 452.5 | 190.6 | 2.37× faster |
| sum | 4 × 32 × 8 × 8, float64, strided axes (0, 2) | 15,704.6 | 6,612.4 | 2.38× faster |
| Output reuse: greater equal | 128 × 256, float64, column-major input and output | 11,571.5 | 4,872.0 | 2.38× faster |
| Column-major output: less equal | 128 × 256, float64, transposed | 11,642.1 | 4,899.4 | 2.38× faster |
| integer operator.less | 1,024 elements, int64 | 452.5 | 190.4 | 2.38× faster |
| Column-major output: greater | 128 × 256, float64, transposed | 11,644.5 | 4,896.6 | 2.38× faster |
| Column-major output: not equal | 128 × 256, float64, transposed | 11,647.1 | 4,897.3 | 2.38× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 13,084.0 | 5,500.0 | 2.38× faster |
| integer operator.less equal | 1,024 elements, int64 | 453.3 | 190.5 | 2.38× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 630.2 | 264.6 | 2.38× faster |
| squared length | 16,384 values, packed bool | 755.1 | 316.9 | 2.38× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 725.6 | 304.4 | 2.38× faster |
| Column-major output: less | 128 × 256, float64, transposed | 11,653.1 | 4,885.8 | 2.39× faster |
| fromiter | 3 elements | 360.7 | 151.1 | 2.39× faster |
| interp.periodic | 1,024 elements | 22,081.7 | 9,247.2 | 2.39× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 594.7 | 249.0 | 2.39× faster |
| Output reuse: sqrt | 4 × 512 × 8, stepped int64 input and float64 output | 12,519.1 | 5,241.4 | 2.39× faster |
| isnan | 3 elements | 239.4 | 100.2 | 2.39× faster |
| integer operator.greater equal | 1,024 elements, int64 | 456.3 | 191.0 | 2.39× faster |
| 2D divide with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 94,185.5 | 39,411.0 | 2.39× faster |
| reshape | 3 elements | 423.2 | 177.1 | 2.39× faster |
| operator.floordiv | 1,024 elements | 1,625.5 | 679.9 | 2.39× faster |
| integer mod | 3 elements, int64 | 254.3 | 106.3 | 2.39× faster |
| isinf | 3 elements | 239.6 | 100.1 | 2.39× faster |
| 2D subtract with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 571.3 | 238.6 | 2.39× faster |
| Output reuse: 2D divide with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 94,063.3 | 39,257.1 | 2.40× faster |
| 2D multiply with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 572.6 | 238.9 | 2.40× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 13,083.0 | 5,459.0 | 2.40× faster |
| integer floor divide | 3 elements, int64 | 253.7 | 105.8 | 2.40× faster |
| integer operator.greater | 1,024 elements, int64 | 456.9 | 190.5 | 2.40× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 485.4 | 202.4 | 2.40× faster |
| signbit | 1,024 elements | 354.6 | 147.8 | 2.40× faster |
| pow | 3 elements | 271.8 | 113.3 | 2.40× faster |
| normalize | 1,024 elements | 1,465.5 | 610.2 | 2.40× faster |
| integer operator.not equal | 1,024 elements, int64 | 457.2 | 190.3 | 2.40× faster |
| array | 3 elements | 223.6 | 93.0 | 2.40× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 673.8 | 280.3 | 2.40× faster |
| operator.divmod | 3 elements | 606.3 | 251.7 | 2.41× faster |
| copy | 1,024 elements | 448.5 | 186.0 | 2.41× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 677.7 | 280.9 | 2.41× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 620.4 | 257.2 | 2.41× faster |
| 2D divide with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 566.4 | 234.7 | 2.41× faster |
| isfinite | 3 elements | 240.6 | 99.7 | 2.41× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,625.0 | 1,916.0 | 2.41× faster |
| 2D true divide with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 566.6 | 234.7 | 2.41× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 627.1 | 259.4 | 2.42× faster |
| isclose | 128 × 128, strided float64, broadcast column | 51,901.2 | 21,453.3 | 2.42× faster |
| signbit | 3 elements | 232.4 | 96.0 | 2.42× faster |
| power | 3 elements | 271.8 | 112.3 | 2.42× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 2,205.4 | 910.0 | 2.42× faster |
| Output reuse: remainder | 8 × 3, float64 | 477.7 | 196.8 | 2.43× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,667.0 | 1,917.0 | 2.43× faster |
| Output reuse: negative | 4 × 512 × 8, reversed float64 input and stepped output | 15,004.9 | 6,156.4 | 2.44× faster |
| Arguments: round decimals | 8 × 3, float64 | 1,386.0 | 568.3 | 2.44× faster |
| Column-major output: logical xor | 16 × 8, float64, transposed | 401.8 | 164.6 | 2.44× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 701.4 | 287.2 | 2.44× faster |
| allclose | 128 × 128, strided float64, broadcast column | 52,671.3 | 21,545.8 | 2.44× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 11,417.0 | 4,667.0 | 2.45× faster |
| Typed indices: unravel index | 32 indices, strided int64 matrix, C order | 708.0 | 289.0 | 2.45× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 667.0 | 272.1 | 2.45× faster |
| Arguments: tobytes order | 8 × 3, float64 | 245.2 | 100.0 | 2.45× faster |
| Output reuse: logical and | 128 × 256, float64, column-major input and output | 22,133.7 | 9,017.5 | 2.45× faster |
| empty like | 1,024 elements | 213.9 | 86.9 | 2.46× faster |
| Output reuse: logical or | 128 × 256, float64, column-major input and output | 16,053.0 | 6,507.3 | 2.47× faster |
| Column-major output: logical or | 128 × 256, float64, transposed | 16,111.8 | 6,520.1 | 2.47× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 666.7 | 269.7 | 2.47× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 514.2 | 207.9 | 2.47× faster |
| transpose | 1 × 3 | 243.3 | 98.3 | 2.47× faster |
| copysign | 1,024 elements | 709.4 | 286.5 | 2.48× faster |
| transpose | 16 × 64 | 244.2 | 98.5 | 2.48× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,012.5 | 408.4 | 2.48× faster |
| where(condition): 1d | 512 elements | 1,095.8 | 441.7 | 2.48× faster |
| integer negative | 3 elements, int64 | 222.5 | 89.7 | 2.48× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 610.0 | 245.4 | 2.49× faster |
| variable-count repeat | 512 elements, float64, contiguous | 9,584.0 | 3,854.0 | 2.49× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 738.9 | 296.9 | 2.49× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 686.7 | 275.7 | 2.49× faster |
| Strided predicates: isnan | 16 × 8, float64, transposed, column-major output | 251.9 | 101.0 | 2.49× faster |
| integer divmod | 3 elements, int64 | 598.6 | 240.1 | 2.49× faster |
| rad2deg | 3 elements | 229.9 | 92.1 | 2.50× faster |
| Output reuse: positive | 4 × 512 × 8, reversed float64 input and stepped output | 15,354.7 | 6,145.6 | 2.50× faster |
| 2D clip with broadcast row | 512 × 3, float64, row bounds | 7,455.9 | 2,981.6 | 2.50× faster |
| degrees | 3 elements | 230.4 | 92.0 | 2.50× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 696.9 | 278.3 | 2.50× faster |
| Array protocol: pickle | 3 int64 elements | 2,767.3 | 1,105.1 | 2.50× faster |
| variable-count repeat | 512 elements, float64, reversed | 9,916.0 | 3,958.5 | 2.50× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 778.0 | 310.1 | 2.51× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 338.7 | 135.0 | 2.51× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 789.2 | 314.5 | 2.51× faster |
| 2D less with broadcast output | 8 × 3, float64/float64, contiguous | 590.5 | 235.2 | 2.51× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 706.7 | 281.4 | 2.51× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 789.7 | 314.5 | 2.51× faster |
| column stack | 1,024 elements | 1,884.6 | 750.3 | 2.51× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 694.7 | 276.4 | 2.51× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 522.7 | 207.9 | 2.51× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 780.8 | 310.5 | 2.51× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 13,208.0 | 5,250.0 | 2.52× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 540.1 | 214.6 | 2.52× faster |
| radians | 3 elements | 230.1 | 91.4 | 2.52× faster |
| variable-count repeat | 512 elements, int64, reversed | 9,916.0 | 3,937.5 | 2.52× faster |
| unravel index | 3 elements | 470.9 | 187.0 | 2.52× faster |
| mean | 4 × 32 × 8 × 8, float64, strided axes (0, 2) | 16,781.8 | 6,658.6 | 2.52× faster |
| integer abs | 3 elements, int64 | 226.2 | 89.7 | 2.52× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 13,145.5 | 5,208.5 | 2.52× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 748.7 | 296.5 | 2.52× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 698.4 | 276.5 | 2.53× faster |
| deg2rad | 3 elements | 230.4 | 91.2 | 2.53× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 577.5 | 228.5 | 2.53× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 567.5 | 224.4 | 2.53× faster |
| Output reuse: logical xor | 16 × 8, float64, column-major input and output | 394.7 | 155.9 | 2.53× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 627.1 | 247.7 | 2.53× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 1,466.6 | 579.2 | 2.53× faster |
| Output reuse: absolute | 4 × 512 × 8, reversed int64 input and stepped output | 15,615.9 | 6,157.9 | 2.54× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 540.3 | 213.0 | 2.54× faster |
| squared distance | 1,024 elements | 969.7 | 382.0 | 2.54× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 673.0 | 265.1 | 2.54× faster |
| maximum | 3 elements | 259.3 | 102.2 | 2.54× faster |
| 2D vector component-wise division | pre-existing rows | 265.3 | 104.4 | 2.54× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 524.4 | 206.0 | 2.55× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 12,833.0 | 5,042.0 | 2.55× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 12,833.5 | 5,041.5 | 2.55× faster |
| argsort | 256 × 64, int64, wide range, strided axis 0 | 397,935.4 | 156,242.9 | 2.55× faster |
| logical and | 3 elements | 261.4 | 102.6 | 2.55× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 567.5 | 222.7 | 2.55× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 580.9 | 227.9 | 2.55× faster |
| round.decimals | 1,024 elements | 1,993.6 | 782.0 | 2.55× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 11,479.0 | 4,500.0 | 2.55× faster |
| Output reuse: nanmin across strided rows | 512 × 64, float64, step 2 | 17,001.4 | 6,664.6 | 2.55× faster |
| Output reuse: nanmax across strided rows | 512 × 64, float64, step 2 | 17,001.6 | 6,664.6 | 2.55× faster |
| minimum | 3 elements | 259.3 | 101.6 | 2.55× faster |
| around.decimals | 1,024 elements | 1,999.8 | 783.0 | 2.55× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 576.2 | 225.6 | 2.55× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 672.7 | 263.3 | 2.55× faster |
| variable-count repeat | 512 elements, int64, contiguous | 9,583.0 | 3,750.0 | 2.56× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 525.5 | 205.6 | 2.56× faster |
| bitwise invert | 3 elements | 231.8 | 90.7 | 2.56× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/float64, contiguous | 592.1 | 231.4 | 2.56× faster |
| count nonzero | 3 elements | 169.1 | 66.0 | 2.56× faster |
| Output reuse: 2D add with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 1,768.6 | 690.7 | 2.56× faster |
| sign | 3 elements | 232.7 | 90.8 | 2.56× faster |
| invert | 3 elements | 232.4 | 90.6 | 2.56× faster |
| bitwise not | 3 elements | 232.4 | 90.6 | 2.57× faster |
| square | 3 elements | 242.9 | 94.7 | 2.57× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 670.4 | 260.7 | 2.57× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 698.7 | 271.5 | 2.57× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 584.5 | 226.9 | 2.58× faster |
| integer absolute | 3 elements, int64 | 230.5 | 89.5 | 2.58× faster |
| 2D add with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 1,779.6 | 690.3 | 2.58× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 671.9 | 260.6 | 2.58× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 11,500.0 | 4,458.0 | 2.58× faster |
| 2D equal with broadcast output | 8 × 3, float64/float64, contiguous | 590.5 | 228.8 | 2.58× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 715.0 | 277.0 | 2.58× faster |
| Temporary arrays: Weave field evaluation | 35,937 × 3, float64, repeated bent rounded boxes | 97,102,333.3 | 37,604,819.5 | 2.58× faster |
| clip | 64 × 64, int64, broadcast array bounds | 7,550.1 | 2,923.9 | 2.58× faster |
| hypot | 3 elements | 259.3 | 100.4 | 2.58× faster |
| 2D less equal with broadcast output | 8 × 3, float64/float64, contiguous | 590.3 | 228.4 | 2.59× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 11,750.0 | 4,542.0 | 2.59× faster |
| result type | 3 elements | 134.6 | 51.9 | 2.59× faster |
| 2D not equal with broadcast output | 8 × 3, float64/float64, contiguous | 592.3 | 228.4 | 2.59× faster |
| result type | 1,024 elements | 134.8 | 51.9 | 2.60× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 572.3 | 220.1 | 2.60× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 629.9 | 242.2 | 2.60× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 725.4 | 278.6 | 2.60× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 577.6 | 221.8 | 2.60× faster |
| squared length | 128 values, packed bool | 153.9 | 59.1 | 2.60× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 576.2 | 221.0 | 2.61× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 575.8 | 220.7 | 2.61× faster |
| sum | 4 × 4 × 8 × 8, int64, strided axes (0, 2) | 2,826.0 | 1,083.1 | 2.61× faster |
| atleast 2d | 3 elements | 312.7 | 119.8 | 2.61× faster |
| sign | 1,024 elements | 980.1 | 375.4 | 2.61× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 15,316.7 | 5,866.7 | 2.61× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 701.3 | 268.6 | 2.61× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 704.1 | 269.5 | 2.61× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 581.1 | 222.3 | 2.61× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 1,609.5 | 615.6 | 2.61× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 712.6 | 272.5 | 2.62× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 15,345.8 | 5,866.7 | 2.62× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 572.3 | 218.8 | 2.62× faster |
| Output reuse: 2D multiply with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 1,774.3 | 677.8 | 2.62× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 1,270.8 | 485.4 | 2.62× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 875.0 | 334.0 | 2.62× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 572.8 | 218.6 | 2.62× faster |
| atleast 2d | 1,024 elements | 313.3 | 119.6 | 2.62× faster |
| isscalar | 1,024 elements | 468.9 | 178.8 | 2.62× faster |
| isscalar | 3 elements | 469.7 | 179.0 | 2.62× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 11,812.5 | 4,500.0 | 2.63× faster |
| 2D repeat, axis 1 | 8 × 12, count 2 | 654.1 | 249.1 | 2.63× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 15,562.5 | 5,925.0 | 2.63× faster |
| 2D repeat, axis 1 | 8 × 12, reversed bool, variable counts | 791.4 | 301.2 | 2.63× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 11,500.0 | 4,375.0 | 2.63× faster |
| bincount | 3 elements | 244.0 | 92.7 | 2.63× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 741.2 | 281.6 | 2.63× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 576.0 | 218.7 | 2.63× faster |
| ravel multi index | 16 × 16, broadcast, per-axis modes | 1,937.5 | 735.1 | 2.64× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 2,417.0 | 917.0 | 2.64× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 576.1 | 218.5 | 2.64× faster |
| Strided predicates: isinf | 16 × 8, float64, transposed, column-major output | 250.8 | 95.1 | 2.64× faster |
| unravel index | 1,024 elements | 1,883.4 | 714.0 | 2.64× faster |
| 2D multiply with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 1,776.9 | 673.1 | 2.64× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 698.2 | 264.5 | 2.64× faster |
| Temporary arrays: Weave field evaluation | 9,801 × 3, float64, repeated bent rounded boxes | 27,168,486.2 | 10,288,645.8 | 2.64× faster |
| linalg.norm | 1,024 elements | 819.0 | 310.2 | 2.64× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 576.2 | 218.1 | 2.64× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 579.1 | 219.1 | 2.64× faster |
| Strided predicates: isfinite | 16 × 8, float64, transposed, column-major output | 251.0 | 94.9 | 2.65× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 698.6 | 264.0 | 2.65× faster |
| rint | 3 elements | 237.4 | 89.7 | 2.65× faster |
| Order queries: searchsorted | 64 int64 values, 4 × 4 queries, strided | 806.2 | 304.6 | 2.65× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 746.7 | 282.1 | 2.65× faster |
| 2D repeat, axis 1 | 64 × 48, reversed bool, variable counts | 5,235.3 | 1,977.1 | 2.65× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 582.4 | 219.7 | 2.65× faster |
| integer minimum | 3 elements, int64 | 248.3 | 93.6 | 2.65× faster |
| Output reuse: invert | 4 × 512 × 8, reversed int64 input and stepped output | 16,287.6 | 6,138.9 | 2.65× faster |
| interp | 16 × 16, strided float64 queries, 2 samples | 1,655.5 | 623.4 | 2.66× faster |
| Strided predicates: signbit | 16 × 8, float64, transposed, column-major output | 241.4 | 90.8 | 2.66× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 392.5 | 147.7 | 2.66× faster |
| Slice assignment | 64 × 48 × 8, int64 to float64, reversed middle axis | 19,332.7 | 7,267.3 | 2.66× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 680.8 | 255.2 | 2.67× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 580.4 | 217.3 | 2.67× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 595.9 | 222.9 | 2.67× faster |
| integer operator.power | 1,024 elements, int64 | 1,826.4 | 683.1 | 2.67× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 579.9 | 216.8 | 2.68× faster |
| 2D greater with broadcast output | 8 × 3, float64/float64, contiguous | 591.5 | 221.0 | 2.68× faster |
| Output reuse: negative | 8 × 3, float64 | 208.9 | 78.0 | 2.68× faster |
| searchsorted | 1,024 elements | 8,124.0 | 3,034.3 | 2.68× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 685.2 | 255.9 | 2.68× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 627.0 | 234.0 | 2.68× faster |
| 2D logical and with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 3,042.6 | 1,135.7 | 2.68× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 582.1 | 216.9 | 2.68× faster |
| Output reuse: nanmin along axis 0 | 512 × 64, float64, finite/NaN | 11,857.6 | 4,416.8 | 2.68× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 627.1 | 233.6 | 2.69× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 231.4 | 86.2 | 2.69× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,125.0 | 791.0 | 2.69× faster |
| Output reuse: nanmax along axis 0 | 512 × 64, float64, finite/NaN | 11,862.4 | 4,415.8 | 2.69× faster |
| Output reuse: 2D multiply with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 94,018.1 | 34,971.0 | 2.69× faster |
| integer maximum | 3 elements, int64 | 253.3 | 94.2 | 2.69× faster |
| 3D vector absolute value | pre-existing rows | 229.4 | 85.3 | 2.69× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 627.3 | 233.1 | 2.69× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,054.2 | 391.6 | 2.69× faster |
| Output reuse: 2D add with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 94,050.7 | 34,932.3 | 2.69× faster |
| Output reuse: mean | 512 × 3, float64 | 5,137.4 | 1,907.5 | 2.69× faster |
| 2D add with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 94,147.9 | 34,933.1 | 2.70× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 11,792.0 | 4,375.0 | 2.70× faster |
| 2D multiply with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 94,131.8 | 34,911.4 | 2.70× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 634.1 | 235.0 | 2.70× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 625.3 | 231.8 | 2.70× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 11,916.0 | 4,416.5 | 2.70× faster |
| absolute | 3 elements | 231.3 | 85.7 | 2.70× faster |
| sqrt | 3 elements | 227.6 | 84.3 | 2.70× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 618.8 | 229.2 | 2.70× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 705.7 | 261.1 | 2.70× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 620.4 | 229.5 | 2.70× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 730.6 | 270.2 | 2.70× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 630.0 | 232.6 | 2.71× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,145.5 | 792.0 | 2.71× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 585.6 | 216.1 | 2.71× faster |
| vstack | 1,024 elements | 1,515.6 | 558.1 | 2.72× faster |
| Output reuse: floor | 8 × 3, float64 | 207.9 | 76.6 | 2.72× faster |
| sum | 4 × 4 × 8 × 8, float64, strided axes (0, 2) | 3,045.0 | 1,119.9 | 2.72× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 2,168.6 | 797.4 | 2.72× faster |
| integer remainder | 1,024 elements, int64 | 1,836.6 | 675.0 | 2.72× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 591.0 | 217.1 | 2.72× faster |
| Arguments: astype dtype | 8 × 3, float64 | 237.1 | 87.1 | 2.72× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 1,632.6 | 599.6 | 2.72× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 10,500.0 | 3,854.5 | 2.72× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 592.1 | 216.8 | 2.73× faster |
| integer mod | 1,024 elements, int64 | 1,836.7 | 672.4 | 2.73× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 393.3 | 144.0 | 2.73× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 1,537.5 | 562.5 | 2.73× faster |
| 2D vector absolute value | pre-existing rows | 233.8 | 85.5 | 2.74× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 599.4 | 219.1 | 2.74× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 512 × 1 by 512 × 3, float64/float64 | 1,773.3 | 647.4 | 2.74× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 601.1 | 219.4 | 2.74× faster |
| Strided predicates: isneginf | 128 × 256, float64, transposed, column-major output | 8,812.8 | 3,216.0 | 2.74× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 10,167.0 | 3,708.5 | 2.74× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 754.7 | 275.2 | 2.74× faster |
| Output reuse: nanmax | 512 × 3, float64 | 7,070.7 | 2,577.3 | 2.74× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 602.5 | 219.6 | 2.74× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 632.5 | 230.1 | 2.75× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 634.9 | 230.8 | 2.75× faster |
| negative | 3 elements | 230.7 | 83.7 | 2.76× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 635.4 | 230.5 | 2.76× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 634.6 | 230.0 | 2.76× faster |
| Overlapping slice assignment | 8 × 31, stepped int64 | 554.5 | 200.9 | 2.76× faster |
| abs | 3 elements | 235.8 | 85.3 | 2.76× faster |
| 2D minimum with broadcast row | 35,937 × 4, float64/float64 | 199,255.3 | 72,085.7 | 2.76× faster |
| integer operator.remainder | 1,024 elements, int64 | 1,843.4 | 666.8 | 2.76× faster |
| Arguments: reshape copy | 8 × 3, float64 | 680.8 | 245.7 | 2.77× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 10,854.0 | 3,917.0 | 2.77× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 632.7 | 228.2 | 2.77× faster |
| fabs | 3 elements | 241.5 | 87.1 | 2.77× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 10,187.5 | 3,667.0 | 2.78× faster |
| trunc | 3 elements | 243.1 | 87.5 | 2.78× faster |
| flip | 1,024 elements | 270.6 | 97.2 | 2.78× faster |
| in-place power | 3 elements | 291.0 | 104.5 | 2.78× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 724.6 | 260.1 | 2.79× faster |
| integer operator.remainder | 3 elements, int64 | 261.5 | 93.8 | 2.79× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 593.4 | 212.7 | 2.79× faster |
| fmax | 3 elements | 272.6 | 97.7 | 2.79× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 3,406.9 | 1,220.4 | 2.79× faster |
| Output reuse: 2D minimum with broadcast row | 35,937 × 4, float64/float64 | 199,802.0 | 71,562.2 | 2.79× faster |
| Order queries: argmax | 8 × 16 float64, axis 1 | 662.3 | 237.1 | 2.79× faster |
| diag | 32 elements | 915.8 | 327.7 | 2.79× faster |
| diagonal | 32 × 32 | 400.0 | 143.1 | 2.79× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 706.1 | 252.6 | 2.80× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 637.4 | 227.9 | 2.80× faster |
| operator.floordiv | 3 elements | 269.2 | 96.2 | 2.80× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 748.4 | 267.3 | 2.80× faster |
| vector norm: ord=0, axis=0 | 512 elements | 2,047.0 | 730.9 | 2.80× faster |
| Output reuse: concatenate | 8 × 3, float64 | 528.4 | 188.5 | 2.80× faster |
| diagonal | 1 × 3 | 400.1 | 142.7 | 2.80× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 583.5 | 208.0 | 2.81× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 1,961.4 | 698.7 | 2.81× faster |
| integer pow | 1,024 elements, int64 | 1,813.1 | 645.9 | 2.81× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,491.5 | 886.4 | 2.81× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 2,054.0 | 730.5 | 2.81× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,492.2 | 886.1 | 2.81× faster |
| 2D equal with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 579.7 | 206.1 | 2.81× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 2,492.5 | 885.7 | 2.81× faster |
| Output reuse: negative | 4 × 4 × 8, reversed float64 input and stepped output | 575.9 | 204.6 | 2.82× faster |
| flip | 3 elements | 272.8 | 96.9 | 2.82× faster |
| column stack | 3 elements | 1,093.5 | 388.2 | 2.82× faster |
| nonzero | 3 elements | 341.6 | 121.3 | 2.82× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,497.2 | 886.1 | 2.82× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 2,494.5 | 884.8 | 2.82× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 714.2 | 253.3 | 2.82× faster |
| Output reuse: nanmax across rows | 512 × 64, float64 | 10,014.8 | 3,549.1 | 2.82× faster |
| 2D subtract with matrix and column broadcast | 512 × 1 by 512 × 3, float64/float64 | 1,777.4 | 629.6 | 2.82× faster |
| Output reuse: nanmin across rows | 512 × 64, float64 | 10,023.4 | 3,548.9 | 2.82× faster |
| Arguments: tobytes order | 512 × 3, float64 | 883.3 | 312.5 | 2.83× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 600.3 | 212.3 | 2.83× faster |
| ix | 1,024 elements | 1,313.2 | 464.2 | 2.83× faster |
| arange | 3 elements | 259.8 | 91.8 | 2.83× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 3,396.8 | 1,199.5 | 2.83× faster |
| in-place power | 1,024 elements | 708.0 | 250.0 | 2.83× faster |
| integer positive | 3 elements, int64 | 229.1 | 80.8 | 2.83× faster |
| 2D not equal with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 578.8 | 204.1 | 2.84× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 709.0 | 250.0 | 2.84× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 709.0 | 250.0 | 2.84× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.8 | 247.1 | 2.84× faster |
| integer power | 1,024 elements, int64 | 1,812.3 | 638.8 | 2.84× faster |
| fmin | 3 elements | 272.8 | 96.0 | 2.84× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,250.0 | 792.0 | 2.84× faster |
| 3D vector component-wise division | pre-existing rows | 266.9 | 93.9 | 2.84× faster |
| 2D less with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 580.1 | 204.1 | 2.84× faster |
| Output reuse: left shift | 512 × 3, int64 | 597.2 | 210.1 | 2.84× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 428.1 | 150.6 | 2.84× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 701.7 | 246.8 | 2.84× faster |
| 2D greater with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 581.4 | 204.4 | 2.84× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 625.6 | 219.9 | 2.85× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 582.5 | 204.6 | 2.85× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,148.4 | 403.1 | 2.85× faster |
| 2D less equal with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 580.2 | 203.6 | 2.85× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 742.8 | 260.4 | 2.85× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 720.2 | 251.3 | 2.87× faster |
| Typed indices: take | 32 indices, int64 matrix, reversed 3D int64 indices | 876.3 | 305.6 | 2.87× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 625.7 | 218.1 | 2.87× faster |
| squeeze | 1 × 3 | 198.9 | 69.3 | 2.87× faster |
| Output reuse: right shift | 512 × 3, int64 | 610.7 | 212.5 | 2.87× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 1,772.8 | 616.8 | 2.87× faster |
| 2D logical or with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 2,723.6 | 947.4 | 2.87× faster |
| 2D maximum with column and row broadcast | 512 × 1 by 4, float64/float64 | 4,455.6 | 1,549.9 | 2.87× faster |
| integer operator.negative | 3 elements, int64 | 235.1 | 81.8 | 2.88× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 1,966.8 | 683.9 | 2.88× faster |
| logical not | 3 elements | 234.6 | 81.6 | 2.88× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 733.9 | 255.0 | 2.88× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 714.5 | 247.4 | 2.89× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 237.4 | 82.2 | 2.89× faster |
| round.decimals | 3 elements | 1,457.7 | 504.4 | 2.89× faster |
| positive | 3 elements | 233.6 | 80.8 | 2.89× faster |
| matmul | 1,024 elements | 651.7 | 225.3 | 2.89× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 614.9 | 212.4 | 2.90× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 677.4 | 233.9 | 2.90× faster |
| Array method: astype | 1,024 elements | 651.2 | 224.8 | 2.90× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 689.5 | 238.0 | 2.90× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 689.9 | 238.0 | 2.90× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 680.7 | 234.7 | 2.90× faster |
| around.decimals | 3 elements | 1,445.2 | 498.2 | 2.90× faster |
| 2D subtract with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 1,777.9 | 612.0 | 2.91× faster |
| Output reuse: vecdot | 8 × 3, float64 | 537.7 | 185.0 | 2.91× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 756.8 | 260.1 | 2.91× faster |
| Array method: sum | 1,024 elements | 573.8 | 196.9 | 2.91× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 3,378.7 | 1,158.9 | 2.92× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 721.5 | 247.4 | 2.92× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,312.5 | 792.0 | 2.92× faster |
| Row scatter | 64 × 48 × 8, int64 to float64, reversed row indices | 10,766.3 | 3,686.4 | 2.92× faster |
| integer operator.invert | 3 elements, int64 | 237.8 | 81.4 | 2.92× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 2,824.5 | 964.8 | 2.93× faster |
| bool | scalar 3 | 165.3 | 56.4 | 2.93× faster |
| fliplr | 1,024 elements | 234.2 | 79.8 | 2.93× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,300.8 | 783.4 | 2.94× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 691.7 | 235.5 | 2.94× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,596.4 | 883.8 | 2.94× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 3,459.3 | 1,177.5 | 2.94× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,593.1 | 882.7 | 2.94× faster |
| logical xor | 3 elements | 259.0 | 88.1 | 2.94× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,597.8 | 883.8 | 2.94× faster |
| fliplr | 3 elements | 234.6 | 79.8 | 2.94× faster |
| 2D minimum with column and row broadcast | 512 × 1 by 4, float64/float64 | 4,555.0 | 1,549.1 | 2.94× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,596.5 | 882.5 | 2.94× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,596.8 | 882.5 | 2.94× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 1,956.4 | 664.7 | 2.94× faster |
| 2D maximum with column and row broadcast | 512 × 1 by 3, float64/float64 | 4,068.6 | 1,382.2 | 2.94× faster |
| 2D minimum with column and row broadcast | 512 × 1 by 3, float64/float64 | 4,033.9 | 1,370.3 | 2.94× faster |
| bool | scalar 1,024 | 165.9 | 56.2 | 2.95× faster |
| Output reuse: divmod | 512 × 3, float64 | 8,047.2 | 2,724.4 | 2.95× faster |
| Output reuse: clip | 512 × 3, float64 | 2,170.5 | 734.0 | 2.96× faster |
| floor | 3 elements | 233.8 | 79.0 | 2.96× faster |
| ix | 3 elements | 1,313.6 | 443.7 | 2.96× faster |
| true divide | 3 elements | 249.1 | 84.0 | 2.96× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 677.7 | 228.5 | 2.97× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 3,384.4 | 1,141.1 | 2.97× faster |
| random.uniform | 1,024 elements | 5,112.9 | 1,723.9 | 2.97× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 459.3 | 154.6 | 2.97× faster |
| Output reuse: nanmax across strided rows | 512 × 64, float64, step -1 | 16,771.2 | 5,645.6 | 2.97× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 690.6 | 232.4 | 2.97× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,417.0 | 812.5 | 2.97× faster |
| Output reuse: nanmin across strided rows | 512 × 64, float64, step -1 | 16,788.1 | 5,639.7 | 2.98× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 680.7 | 228.5 | 2.98× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 679.5 | 227.9 | 2.98× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 689.1 | 231.0 | 2.98× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 459.8 | 154.0 | 2.99× faster |
| Output reuse: maximum | 512 × 3, float64 | 920.6 | 308.2 | 2.99× faster |
| Output reuse: minimum | 512 × 3, float64 | 920.4 | 308.1 | 2.99× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 689.6 | 230.8 | 2.99× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 688.1 | 230.1 | 2.99× faster |
| integer operator.absolute | 3 elements, int64 | 238.7 | 79.8 | 2.99× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,832.4 | 946.9 | 2.99× faster |
| dot | 1,024 elements | 507.1 | 169.5 | 2.99× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 730.6 | 244.0 | 2.99× faster |
| add | 3 elements | 256.6 | 85.6 | 3.00× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 875.0 | 292.0 | 3.00× faster |
| divide | 3 elements | 251.8 | 84.0 | 3.00× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 681.2 | 227.2 | 3.00× faster |
| Strided predicates: isposinf | 128 × 256, float64, transposed, column-major output | 9,647.6 | 3,218.1 | 3.00× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,375.0 | 792.0 | 3.00× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 5,500.0 | 1,833.5 | 3.00× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,250.0 | 750.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,299.6 | 766.3 | 3.00× faster |
| determinant | 32 × 32 | 4,781.8 | 1,593.2 | 3.00× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 719.0 | 239.4 | 3.00× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 2,066.9 | 688.1 | 3.00× faster |
| Output reuse: positive | 4 × 4 × 8, reversed float64 input and stepped output | 603.9 | 200.7 | 3.01× faster |
| linalg.det | 32 × 32 | 4,794.3 | 1,593.2 | 3.01× faster |
| logical or | 3 elements | 260.7 | 86.6 | 3.01× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 694.0 | 229.8 | 3.02× faster |
| Output reuse: invert | 4 × 4 × 8, reversed int64 input and stepped output | 609.5 | 201.7 | 3.02× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 2,212.4 | 731.8 | 3.02× faster |
| ceil | 3 elements | 231.7 | 76.4 | 3.03× faster |
| Output reuse: abs | 8 × 3, float64 | 209.8 | 69.2 | 3.03× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 2,804.0 | 922.2 | 3.04× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 2,804.5 | 922.2 | 3.04× faster |
| Strided predicates: contains | 4 × 32 × 32, float64, absent value, reversed batches, stepped last axis | 4,321.6 | 1,420.9 | 3.04× faster |
| broadcast arrays | 3 elements | 766.4 | 251.8 | 3.04× faster |
| subtract | 3 elements | 254.8 | 83.7 | 3.05× faster |
| Arguments: searchsorted right | 512 elements | 666.7 | 218.8 | 3.05× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,416.0 | 792.0 | 3.05× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,417.0 | 792.0 | 3.05× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,417.0 | 792.0 | 3.05× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 2,417.0 | 792.0 | 3.05× faster |
| broadcast arrays | 1,024 elements | 769.5 | 252.1 | 3.05× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,291.0 | 750.0 | 3.05× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 35,937 × 1 by 35,937 × 3, float64/float64 | 94,173.2 | 30,821.4 | 3.06× faster |
| 2D subtract with matrix and column broadcast | 35,937 × 1 by 35,937 × 3, float64/float64 | 94,280.3 | 30,856.1 | 3.06× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 94,014.9 | 30,768.8 | 3.06× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 9,041.5 | 2,958.0 | 3.06× faster |
| 2D subtract with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 94,150.3 | 30,791.4 | 3.06× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 748.2 | 244.0 | 3.07× faster |
| diff | 1,024 elements | 1,351.2 | 440.1 | 3.07× faster |
| sum | 4 × 32 × 8 × 8, bool, strided axes (0, 2) | 14,931.7 | 4,861.7 | 3.07× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,205.4 | 717.9 | 3.07× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,205.7 | 717.8 | 3.07× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 941.7 | 306.2 | 3.07× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,437.5 | 792.0 | 3.08× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 8,979.5 | 2,916.5 | 3.08× faster |
| Output reuse: sign | 8 × 3, float64 | 216.1 | 70.1 | 3.08× faster |
| multiply | 3 elements | 258.9 | 83.9 | 3.08× faster |
| Output reuse: logical not | 8 × 3, float64 | 216.8 | 70.2 | 3.09× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 727.7 | 235.0 | 3.10× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 718.8 | 232.1 | 3.10× faster |
| sort | 3 elements, non-monotonic | 525.3 | 169.6 | 3.10× faster |
| integer operator.positive | 3 elements, int64 | 236.8 | 76.5 | 3.10× faster |
| frombuffer.offset | 1,024 elements | 323.4 | 104.3 | 3.10× faster |
| in-place bitwise or | 1,024 elements | 645.5 | 208.0 | 3.10× faster |
| 2D equal with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 2,717.0 | 874.5 | 3.11× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 2,718.7 | 874.0 | 3.11× faster |
| integer power | 3 elements, int64 | 253.8 | 81.6 | 3.11× faster |
| 2D not equal with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 2,719.2 | 873.7 | 3.11× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,542.0 | 1,459.0 | 3.11× faster |
| 2D greater with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 2,717.4 | 872.7 | 3.11× faster |
| 2D less equal with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 2,716.1 | 872.2 | 3.11× faster |
| integer pow | 3 elements, int64 | 254.0 | 81.6 | 3.11× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,542.0 | 1,458.0 | 3.12× faster |
| 2D less with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 2,719.1 | 871.1 | 3.12× faster |
| Column-major output: logical and | 128 × 256, float64, transposed | 22,195.8 | 7,096.3 | 3.13× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 725.3 | 231.8 | 3.13× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 11,479.0 | 3,666.5 | 3.13× faster |
| inner | 1,024 elements | 614.6 | 196.0 | 3.13× faster |
| floor divide | 3 elements | 268.3 | 85.6 | 3.14× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 11,500.0 | 3,666.5 | 3.14× faster |
| Output reuse: 2D logical or with column and row broadcast | 512 × 1 by 4, float64/float64 | 5,164.1 | 1,644.8 | 3.14× faster |
| Output reuse: nanmin | 512 × 3, float64 | 7,071.0 | 2,251.6 | 3.14× faster |
| hstack | 1,024 elements | 1,149.3 | 365.6 | 3.14× faster |
| integer add | 3 elements, int64 | 252.3 | 80.2 | 3.15× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 2,536.0 | 805.2 | 3.15× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 8,666.0 | 2,750.0 | 3.15× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 8,667.0 | 2,750.0 | 3.15× faster |
| distance | 1,024 elements | 1,301.0 | 412.8 | 3.15× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 2,539.1 | 805.3 | 3.15× faster |
| Output reuse: invert | 8 × 3, int64 | 205.6 | 65.2 | 3.15× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 5,520.5 | 1,750.0 | 3.15× faster |
| Output reuse: amax | 512 × 3, float64 | 6,575.3 | 2,083.1 | 3.16× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 11,458.5 | 3,625.0 | 3.16× faster |
| 2D logical or with column and row broadcast | 512 × 1 by 4, float64/float64 | 5,054.5 | 1,598.5 | 3.16× faster |
| Arguments: full like shape | 512 × 3, float64 | 975.0 | 308.4 | 3.16× faster |
| integer less | 3 elements, int64 | 253.9 | 80.2 | 3.17× faster |
| 2D maximum with column and row broadcast | 512 × 1 by 9, float64/float64 | 4,341.7 | 1,370.6 | 3.17× faster |
| integer greater | 3 elements, int64 | 250.2 | 78.9 | 3.17× faster |
| hypot | 1,024 elements | 2,275.6 | 717.5 | 3.17× faster |
| diag | 3 elements | 668.4 | 210.7 | 3.17× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 2,492.7 | 785.8 | 3.17× faster |
| Arguments: unique equal nan | 512 elements | 7,416.6 | 2,335.4 | 3.18× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,678.9 | 843.3 | 3.18× faster |
| Output reuse: 2D logical and with column and row broadcast | 512 × 1 by 4, float64/float64 | 5,228.4 | 1,644.3 | 3.18× faster |
| 2D minimum with column and row broadcast | 512 × 1 by 9, float64/float64 | 4,293.5 | 1,349.6 | 3.18× faster |
| Arguments: ones like shape | 512 × 3, float64 | 962.5 | 302.0 | 3.19× faster |
| in-place left shift | 1,024 elements | 666.5 | 209.0 | 3.19× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 11,562.5 | 3,625.0 | 3.19× faster |
| 2D minimum with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 272,210.0 | 85,249.3 | 3.19× faster |
| 2D maximum with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 272,321.4 | 85,281.0 | 3.19× faster |
| in-place right shift | 1,024 elements | 666.0 | 208.5 | 3.19× faster |
| in-place bitwise and | 1,024 elements | 666.0 | 208.0 | 3.20× faster |
| in-place bitwise xor | 1,024 elements | 666.0 | 208.0 | 3.20× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 2,319.5 | 724.3 | 3.20× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 1,808.4 | 564.6 | 3.20× faster |
| 3D vector unary plus | pre-existing rows | 245.1 | 76.5 | 3.20× faster |
| 2D vector unary plus | pre-existing rows | 243.7 | 76.1 | 3.20× faster |
| integer less equal | 3 elements, int64 | 255.2 | 79.6 | 3.21× faster |
| Output reuse: 2D maximum with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 272,425.5 | 84,879.7 | 3.21× faster |
| Output reuse: fmax | 8 × 3, float64 | 358.7 | 111.8 | 3.21× faster |
| Output reuse: logical not | 128 × 256, float64, column-major input and output | 10,860.3 | 3,383.4 | 3.21× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 387.7 | 120.8 | 3.21× faster |
| integer greater equal | 3 elements, int64 | 254.4 | 79.2 | 3.21× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 732.6 | 228.2 | 3.21× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,005.9 | 2,804.2 | 3.21× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 388.0 | 120.8 | 3.21× faster |
| Output reuse: 2D minimum with column and row broadcast | 512 × 1 by 4, float64/float64 | 4,447.3 | 1,383.6 | 3.21× faster |
| Output reuse: nansum | 512 × 3, float64 | 6,196.7 | 1,927.6 | 3.21× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,676.6 | 832.2 | 3.22× faster |
| Output reuse: square | 8 × 3, float64 | 207.1 | 64.4 | 3.22× faster |
| integer not equal | 3 elements, int64 | 255.1 | 79.3 | 3.22× faster |
| integer equal | 3 elements, int64 | 255.2 | 79.2 | 3.22× faster |
| Output reuse: 2D logical xor with column and row broadcast | 512 × 1 by 4, float64/float64 | 5,428.2 | 1,683.5 | 3.22× faster |
| Output reuse: invert | 4 × 4 × 8, reversed bool input and stepped output | 595.7 | 184.7 | 3.23× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 9,052.2 | 2,805.0 | 3.23× faster |
| Column-major output: logical not | 128 × 256, float64, transposed | 10,928.2 | 3,383.6 | 3.23× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,958.5 | 916.0 | 3.23× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 11,791.0 | 3,646.0 | 3.23× faster |
| random.rand | 3 elements | 359.6 | 111.1 | 3.24× faster |
| eye | 32 × 32 | 1,007.3 | 311.2 | 3.24× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,678.4 | 827.1 | 3.24× faster |
| Output reuse: sqrt | 4 × 4 × 8, stepped int64 input and float64 output | 622.1 | 192.1 | 3.24× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,677.9 | 826.5 | 3.24× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,676.1 | 825.8 | 3.24× faster |
| 2D minimum with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 238,598.4 | 73,619.7 | 3.24× faster |
| bitwise xor | 3 elements | 256.4 | 79.1 | 3.24× faster |
| Output reuse: absolute | 4 × 4 × 8, reversed int64 input and stepped output | 608.4 | 187.7 | 3.24× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 11,896.0 | 3,666.5 | 3.24× faster |
| Output reuse: 2D minimum with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 238,297.6 | 73,413.2 | 3.25× faster |
| Output reuse: 2D minimum with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 275,512.2 | 84,869.0 | 3.25× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,683.3 | 826.5 | 3.25× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 3,450.0 | 1,062.5 | 3.25× faster |
| bitwise and | 3 elements | 255.9 | 78.8 | 3.25× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 13,542.0 | 4,167.0 | 3.25× faster |
| integer subtract | 3 elements, int64 | 248.1 | 76.3 | 3.25× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 962.5 | 295.9 | 3.25× faster |
| Output reuse: logical xor | 128 × 256, float64, column-major input and output | 21,333.1 | 6,556.1 | 3.25× faster |
| bitwise or | 3 elements | 256.7 | 78.8 | 3.26× faster |
| sum | 4 × 4 × 8 × 8, bool, strided axes (0, 2) | 2,961.7 | 909.4 | 3.26× faster |
| array | 1,024 elements | 20,071.0 | 6,161.8 | 3.26× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,142.1 | 656.9 | 3.26× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 13,458.5 | 4,125.0 | 3.26× faster |
| sum method: out | 8 × 4 × 3, float64 | 1,033.3 | 316.7 | 3.26× faster |
| integer multiply | 3 elements, int64 | 253.6 | 77.7 | 3.26× faster |
| Output reuse: sqrt | 8 × 3, float64 | 200.4 | 61.4 | 3.27× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 958.2 | 293.3 | 3.27× faster |
| cumprod | 1,024 elements | 4,475.3 | 1,368.8 | 3.27× faster |
| Column-major output: logical xor | 128 × 256, float64, transposed | 21,408.5 | 6,545.5 | 3.27× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,708.7 | 827.8 | 3.27× faster |
| 2D maximum with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 242,223.3 | 73,956.1 | 3.28× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 11,875.0 | 3,625.0 | 3.28× faster |
| logical and | 1,024 elements | 1,062.1 | 324.0 | 3.28× faster |
| Array protocol: repr | 1,024 int64 elements | 13,930.0 | 4,247.8 | 3.28× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/float64, contiguous | 588.2 | 179.4 | 3.28× faster |
| Output reuse: 2D maximum with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 240,879.1 | 73,431.3 | 3.28× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,387.5 | 422.9 | 3.28× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,713.4 | 826.5 | 3.28× faster |
| stack | 1,024 elements | 1,574.0 | 479.3 | 3.28× faster |
| less | 3 elements | 262.9 | 80.0 | 3.29× faster |
| 3D vector negation | pre-existing rows | 244.5 | 74.4 | 3.29× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 11,917.0 | 3,625.0 | 3.29× faster |
| squared length | 1,024 elements | 522.8 | 159.0 | 3.29× faster |
| Output reuse: 2D maximum with column and row broadcast | 512 × 1 by 4, float64/float64 | 4,557.8 | 1,384.9 | 3.29× faster |
| equal | 3 elements | 261.0 | 79.3 | 3.29× faster |
| fmin.different | 3 elements | 253.3 | 76.9 | 3.30× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 13,187.5 | 4,000.0 | 3.30× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 384.4 | 116.5 | 3.30× faster |
| copy | 3 elements | 283.5 | 85.9 | 3.30× faster |
| Output reuse: 2D minimum with column and row broadcast | 512 × 1 by 3, float64/float64 | 4,029.1 | 1,220.3 | 3.30× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,112.7 | 336.9 | 3.30× faster |
| 2D vector negation | pre-existing rows | 244.6 | 74.0 | 3.30× faster |
| frombuffer.offset | 3 elements | 344.7 | 104.2 | 3.31× faster |
| less equal | 3 elements | 263.0 | 79.3 | 3.32× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,041.0 | 917.0 | 3.32× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,042.0 | 917.0 | 3.32× faster |
| Output reuse: 2D maximum with column and row broadcast | 512 × 1 by 3, float64/float64 | 4,044.5 | 1,219.1 | 3.32× faster |
| greater equal | 3 elements | 263.4 | 79.3 | 3.32× faster |
| not equal | 3 elements | 263.5 | 79.4 | 3.32× faster |
| 2D maximum with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 248,423.2 | 74,809.4 | 3.32× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 13,167.0 | 3,958.5 | 3.33× faster |
| right shift | 3 elements | 252.2 | 75.8 | 3.33× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/float64, contiguous | 4,447.1 | 1,336.6 | 3.33× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,187.5 | 958.0 | 3.33× faster |
| Output reuse: fmin | 8 × 3, float64 | 358.4 | 107.7 | 3.33× faster |
| Array method: min | 3 elements | 373.8 | 112.3 | 3.33× faster |
| greater | 3 elements | 263.0 | 79.0 | 3.33× faster |
| positive | 1,024 elements | 634.4 | 190.5 | 3.33× faster |
| Output reuse: vecdot | 512 × 3, float64 | 3,241.1 | 972.3 | 3.33× faster |
| Order queries: argmin | 256 × 128 float64, reversed | 34,080.8 | 10,220.5 | 3.33× faster |
| count nonzero | 1,024 elements | 513.4 | 153.7 | 3.34× faster |
| Output reuse: 2D maximum with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 248,277.4 | 74,291.4 | 3.34× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,062.5 | 916.0 | 3.34× faster |
| left shift | 3 elements | 253.0 | 75.6 | 3.35× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 1,004.2 | 300.0 | 3.35× faster |
| Output reuse: fabs | 8 × 3, float64 | 225.1 | 67.1 | 3.36× faster |
| Output reuse: isnan | 8 × 3, float64 | 209.3 | 62.3 | 3.36× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,391.1 | 413.8 | 3.36× faster |
| vecdot | 1,024 elements | 619.1 | 183.3 | 3.38× faster |
| Output reuse: isinf | 8 × 3, float64 | 209.1 | 61.9 | 3.38× faster |
| Output reuse: 2D logical or with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 311,754.6 | 92,257.3 | 3.38× faster |
| 2D logical xor with column and row broadcast | 512 × 1 by 4, float64/float64 | 5,534.2 | 1,636.8 | 3.38× faster |
| 2D logical or with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 311,780.3 | 92,174.3 | 3.38× faster |
| 2D logical and with column and row broadcast | 512 × 1 by 4, float64/float64 | 5,334.3 | 1,574.7 | 3.39× faster |
| Strided predicates: isnan | 4 × 8 × 4, float64, reversed batches, stepped last axis | 564.5 | 166.5 | 3.39× faster |
| Array method: max | 3 elements | 373.0 | 109.9 | 3.39× faster |
| remainder | 3 elements | 269.2 | 79.2 | 3.40× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 8,855.6 | 2,601.9 | 3.40× faster |
| mod | 3 elements | 269.5 | 79.2 | 3.40× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 8,858.2 | 2,602.2 | 3.40× faster |
| 3D vector subtraction | pre-existing rows | 270.7 | 79.5 | 3.41× faster |
| 2D maximum with column and row broadcast | 512 × 1 by 8, float64/float64 | 3,896.6 | 1,144.0 | 3.41× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 1,704.2 | 500.0 | 3.41× faster |
| Output reuse: logical not | 512 × 3, float64 | 748.9 | 219.6 | 3.41× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 698.9 | 204.7 | 3.41× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 8,888.0 | 2,601.1 | 3.42× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 8,891.8 | 2,600.3 | 3.42× faster |
| 3D vector component-wise multiplication | pre-existing rows | 275.6 | 80.5 | 3.42× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 1,000.0 | 292.0 | 3.42× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 1,000.0 | 292.0 | 3.43× faster |
| Array method: prod | 3 elements | 443.4 | 129.4 | 3.43× faster |
| rollaxis | 16 × 64 | 396.4 | 115.6 | 3.43× faster |
| 2D minimum with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 252,657.2 | 73,622.4 | 3.43× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 1,716.7 | 500.0 | 3.43× faster |
| rollaxis | 1 × 3 | 395.8 | 115.2 | 3.44× faster |
| full | 1,024 elements | 646.7 | 187.8 | 3.44× faster |
| Output reuse: 2D minimum with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 252,323.9 | 73,205.7 | 3.45× faster |
| 2D vector subtraction | pre-existing rows | 269.6 | 78.1 | 3.45× faster |
| logical not | 1,024 elements | 640.6 | 185.6 | 3.45× faster |
| Output reuse: isfinite | 8 × 3, float64 | 210.7 | 61.0 | 3.45× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,042.0 | 1,750.0 | 3.45× faster |
| integer operator.less | 3 elements, int64 | 269.5 | 78.0 | 3.45× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,167.0 | 917.0 | 3.45× faster |
| Output reuse: 2D logical or with column and row broadcast | 512 × 1 by 3, float64/float64 | 4,559.8 | 1,318.5 | 3.46× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,125.0 | 1,771.0 | 3.46× faster |
| integer operator.less equal | 3 elements, int64 | 269.4 | 77.8 | 3.46× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,062.5 | 1,750.0 | 3.46× faster |
| Output reuse: concatenate | 512 × 3, float64 | 5,113.9 | 1,476.1 | 3.46× faster |
| 2D minimum with column and row broadcast | 512 × 1 by 8, float64/float64 | 3,894.1 | 1,123.3 | 3.47× faster |
| Output reuse: add | 8 × 3, float64 | 353.3 | 101.9 | 3.47× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,186.7 | 918.3 | 3.47× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,187.8 | 918.3 | 3.47× faster |
| operator.matmul | 1,024 elements | 667.1 | 192.1 | 3.47× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 1,968.6 | 566.4 | 3.48× faster |
| flatnonzero | 3 elements | 587.0 | 168.9 | 3.48× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,777.7 | 2,812.5 | 3.48× faster |
| integer operator.equal | 3 elements, int64 | 269.2 | 77.4 | 3.48× faster |
| 2D less with broadcast row | 35,937 × 4, float64/float64 | 222,028.3 | 63,819.0 | 3.48× faster |
| 2D vector component-wise multiplication | pre-existing rows | 274.0 | 78.7 | 3.48× faster |
| integer operator.greater equal | 3 elements, int64 | 269.7 | 77.4 | 3.48× faster |
| not equal | 1,024 elements | 672.7 | 192.9 | 3.49× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 580.1 | 166.3 | 3.49× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,104.5 | 1,750.0 | 3.49× faster |
| greater | 1,024 elements | 673.1 | 192.9 | 3.49× faster |
| greater equal | 1,024 elements | 674.1 | 193.2 | 3.49× faster |
| 3D vector addition | pre-existing rows | 275.8 | 79.0 | 3.49× faster |
| Output reuse: floor divide | 512 × 3, float64 | 8,693.1 | 2,491.4 | 3.49× faster |
| less | 1,024 elements | 672.6 | 192.5 | 3.49× faster |
| vstack | 3 elements | 1,166.4 | 333.6 | 3.50× faster |
| less equal | 1,024 elements | 675.3 | 193.0 | 3.50× faster |
| variable-count repeat | 8 elements, float64, reversed | 875.0 | 250.0 | 3.50× faster |
| variable-count repeat | 8 elements, int64, reversed | 875.0 | 250.0 | 3.50× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,687.5 | 1,625.0 | 3.50× faster |
| equal | 1,024 elements | 674.2 | 192.6 | 3.50× faster |
| 2D logical xor with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 337,731.7 | 96,467.2 | 3.50× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,208.0 | 916.0 | 3.50× faster |
| 2D logical and with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 322,711.5 | 92,144.1 | 3.50× faster |
| Overlapping slice assignment | 128 × 31, stepped int64 | 3,571.1 | 1,019.2 | 3.50× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 1,968.7 | 561.9 | 3.50× faster |
| Output reuse: 2D less with broadcast row | 35,937 × 4, float64/float64 | 222,860.0 | 63,563.8 | 3.51× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 1,717.4 | 489.6 | 3.51× faster |
| Output reuse: 2D logical and with column and row broadcast | 512 × 1 by 3, float64/float64 | 4,631.8 | 1,317.6 | 3.52× faster |
| Output reuse: 2D logical xor with column and row broadcast | 512 × 1 by 3, float64/float64 | 4,778.4 | 1,357.3 | 3.52× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 6,312.5 | 1,792.0 | 3.52× faster |
| integer operator.not equal | 3 elements, int64 | 273.0 | 77.5 | 3.52× faster |
| Arguments: astype dtype | 512 × 3, float64 | 881.2 | 250.0 | 3.52× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,729.0 | 1,625.0 | 3.53× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,729.0 | 1,625.0 | 3.53× faster |
| int64 | scalar 3 | 194.5 | 55.1 | 3.53× faster |
| Output reuse: signbit | 8 × 3, float64 | 202.8 | 57.4 | 3.53× faster |
| Output reuse: 2D maximum with column and row broadcast | 512 × 1 by 9, float64/float64 | 4,252.1 | 1,203.1 | 3.53× faster |
| Output reuse: 2D logical and with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 326,033.1 | 92,250.7 | 3.53× faster |
| Output reuse: 2D logical xor with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 341,256.4 | 96,546.5 | 3.53× faster |
| mean | 4 × 4 × 8 × 8, float64, strided axes (0, 2) | 4,017.3 | 1,136.4 | 3.54× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 1,917.0 | 542.0 | 3.54× faster |
| int64 | scalar 1,024 | 195.3 | 55.2 | 3.54× faster |
| intp | scalar 3 | 195.4 | 55.2 | 3.54× faster |
| intp | scalar 1,024 | 195.5 | 55.2 | 3.54× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,250.0 | 917.0 | 3.54× faster |
| clip | 16 × 16, int64, broadcast array bounds | 1,789.5 | 504.5 | 3.55× faster |
| Array method: prod | 1,024 elements | 1,758.1 | 495.4 | 3.55× faster |
| Output reuse: 2D minimum with column and row broadcast | 512 × 1 by 9, float64/float64 | 4,204.1 | 1,183.5 | 3.55× faster |
| 2D vector addition | pre-existing rows | 274.9 | 77.3 | 3.56× faster |
| diff | 3 elements | 1,149.1 | 322.8 | 3.56× faster |
| where | 1,024 elements | 1,048.8 | 294.4 | 3.56× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 13,208.0 | 3,708.0 | 3.56× faster |
| integer operator.greater | 3 elements, int64 | 274.9 | 77.1 | 3.57× faster |
| Output reuse: rint | 8 × 3, float64 | 201.4 | 56.5 | 3.57× faster |
| eye | 2 × 2 | 701.0 | 196.6 | 3.57× faster |
| Output reuse: positive | 8 × 3, float64 | 212.5 | 59.5 | 3.57× faster |
| 2D repeat, axis 1 | 48 × 64, count 2 | 3,029.0 | 847.8 | 3.57× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,493.7 | 697.3 | 3.58× faster |
| Output reuse: 2D minimum with broadcast row | 35,937 × 3, float64/float64 | 197,173.9 | 55,129.2 | 3.58× faster |
| 2D logical or with broadcast output | 8 × 3, float64/float64, contiguous | 590.5 | 165.0 | 3.58× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 13,270.5 | 3,708.0 | 3.58× faster |
| 2D logical and with broadcast output | 8 × 3, float64/float64, contiguous | 591.1 | 165.0 | 3.58× faster |
| integer operator.subtract | 3 elements, int64 | 269.7 | 75.3 | 3.58× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,792.0 | 500.0 | 3.58× faster |
| 2D minimum with broadcast row | 35,937 × 3, float64/float64 | 199,239.1 | 55,571.4 | 3.59× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 4,333.0 | 1,208.0 | 3.59× faster |
| variable-count repeat | 8 elements, float64, contiguous | 750.0 | 209.0 | 3.59× faster |
| operator.right shift | 3 elements | 267.3 | 74.4 | 3.59× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 1,977.2 | 550.1 | 3.59× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 2,568.7 | 714.5 | 3.59× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 2,571.5 | 714.7 | 3.60× faster |
| operator.xor | 3 elements | 271.2 | 75.2 | 3.60× faster |
| variable-count repeat | 8 elements, int64, contiguous | 750.0 | 208.0 | 3.61× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 2,161.8 | 599.6 | 3.61× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,792.0 | 1,604.5 | 3.61× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,580.6 | 714.5 | 3.61× faster |
| integer operator.multiply | 3 elements, int64 | 268.9 | 74.4 | 3.61× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,582.0 | 714.5 | 3.61× faster |
| 2D less with broadcast row | 512 × 4, float64/float64 | 4,611.4 | 1,275.3 | 3.62× faster |
| Output reuse: round | 512 × 3, float64 | 743.0 | 205.3 | 3.62× faster |
| integer operator.add | 3 elements, int64 | 268.3 | 74.1 | 3.62× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 5,729.5 | 1,583.0 | 3.62× faster |
| Array protocol: iter | 3 int64 elements | 423.7 | 117.0 | 3.62× faster |
| 2D logical or with column and row broadcast | 512 × 1 by 3, float64/float64 | 4,554.2 | 1,256.5 | 3.62× faster |
| trace | 32 × 32 | 697.5 | 192.4 | 3.63× faster |
| integer operator.bitwise or | 3 elements, int64 | 268.9 | 74.1 | 3.63× faster |
| integer operator.bitwise and | 3 elements, int64 | 268.7 | 74.0 | 3.63× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 5,750.0 | 1,583.5 | 3.63× faster |
| Truth queries: any | 8 × 32 × 32, float64, stepped last axis, all zeros | 4,854.6 | 1,336.1 | 3.63× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 12,875.0 | 3,542.0 | 3.63× faster |
| Arguments: index tuple | 512 × 3, float64 | 954.2 | 262.5 | 3.64× faster |
| Output reuse: ceil | 8 × 3, float64 | 207.9 | 57.2 | 3.64× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 3,432.9 | 944.2 | 3.64× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 3,440.6 | 944.7 | 3.64× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,375.0 | 1,750.0 | 3.64× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,125.0 | 583.0 | 3.65× faster |
| 2D maximum with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,672.8 | 1,007.1 | 3.65× faster |
| operator.left shift | 3 elements | 268.9 | 73.7 | 3.65× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,041.5 | 833.0 | 3.65× faster |
| 2D less with broadcast row | 512 × 3, float64/float64 | 3,845.4 | 1,053.1 | 3.65× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,042.0 | 833.0 | 3.65× faster |
| logical xor | 1,024 elements | 974.9 | 266.8 | 3.65× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,395.5 | 1,750.0 | 3.65× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 2,161.0 | 591.3 | 3.65× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,162.5 | 591.7 | 3.65× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 5,792.0 | 1,583.0 | 3.66× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 2,158.5 | 589.5 | 3.66× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,151.5 | 586.9 | 3.67× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,833.0 | 500.0 | 3.67× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,653.0 | 996.4 | 3.67× faster |
| Arguments: stack axis | 8 × 3, float64 | 1,457.6 | 397.5 | 3.67× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 1,131.2 | 308.4 | 3.67× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,241.7 | 610.4 | 3.67× faster |
| 2D logical and with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 581.1 | 158.0 | 3.68× faster |
| 2D less with broadcast row | 512 × 2, float64/float64 | 2,956.9 | 804.0 | 3.68× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 12,875.0 | 3,500.0 | 3.68× faster |
| 2D logical or with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 579.6 | 157.6 | 3.68× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,145.5 | 583.0 | 3.68× faster |
| 2D logical xor with column and row broadcast | 512 × 1 by 3, float64/float64 | 4,772.3 | 1,294.9 | 3.69× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 5,687.5 | 1,542.0 | 3.69× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 542.0 | 3.69× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,458.0 | 1,750.0 | 3.69× faster |
| Output reuse: positive | 512 × 3, float64 | 746.3 | 202.2 | 3.69× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 24,212.5 | 6,556.3 | 3.69× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 8,588.7 | 2,323.9 | 3.70× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 24,275.0 | 6,556.3 | 3.70× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,854.5 | 500.0 | 3.71× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 8,618.0 | 2,322.1 | 3.71× faster |
| Arguments: index tuple | 8 × 3, float64 | 937.2 | 252.4 | 3.71× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 4,374.9 | 1,178.1 | 3.71× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,166.0 | 583.0 | 3.72× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,417.0 | 1,458.0 | 3.72× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 820.9 | 220.8 | 3.72× faster |
| full like | 1,024 elements | 767.2 | 206.3 | 3.72× faster |
| Strided predicates: isnan | 8 × 16, float64, fully reversed | 440.7 | 118.4 | 3.72× faster |
| Output reuse: divide | 8 × 3, float64 | 348.2 | 93.5 | 3.72× faster |
| 2D minimum with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,676.8 | 986.2 | 3.73× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 2,958.0 | 792.0 | 3.73× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 2,958.0 | 792.0 | 3.73× faster |
| count nonzero | 128 values, packed bool | 154.4 | 41.3 | 3.74× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,536.6 | 945.0 | 3.74× faster |
| 2D logical and with column and row broadcast | 512 × 1 by 3, float64/float64 | 4,619.7 | 1,234.0 | 3.74× faster |
| 2D true divide with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 2,694.7 | 719.7 | 3.74× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 1,841.6 | 491.7 | 3.75× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,875.0 | 500.0 | 3.75× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,597.7 | 692.4 | 3.75× faster |
| 2D divide with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 2,701.2 | 719.6 | 3.75× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,479.5 | 1,458.0 | 3.76× faster |
| Array method: any | 3 elements | 734.8 | 195.4 | 3.76× faster |
| Output reuse: trunc | 8 × 3, float64 | 207.6 | 55.2 | 3.76× faster |
| 2D logical and with broadcast output | 512 × 3, float64/float64, contiguous | 4,338.7 | 1,153.0 | 3.76× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,437.5 | 1,709.0 | 3.77× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 789.3 | 209.4 | 3.77× faster |
| argsort | 256 × 64, finite float64, strided axis 0 | 560,978.4 | 148,575.6 | 3.78× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,666.0 | 1,500.0 | 3.78× faster |
| Output reuse: invert | 4 × 512 × 8, reversed bool input and stepped output | 14,958.5 | 3,955.9 | 3.78× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,208.0 | 583.0 | 3.79× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,208.0 | 583.0 | 3.79× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 792.0 | 209.0 | 3.79× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 792.0 | 209.0 | 3.79× faster |
| Output reuse: nansum along axis 1 | 512 × 64, float64, finite/NaN | 27,873.4 | 7,352.3 | 3.79× faster |
| Output reuse: copysign | 8 × 3, float64 | 351.1 | 92.6 | 3.79× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 648.6 | 170.9 | 3.80× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 5,510.4 | 1,450.0 | 3.80× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,354.8 | 882.5 | 3.80× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,351.7 | 881.5 | 3.80× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,353.2 | 881.8 | 3.80× faster |
| 2D less equal with broadcast output | 512 × 3, float64/float64, contiguous | 3,334.8 | 876.6 | 3.80× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 5,516.7 | 1,450.0 | 3.80× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,352.1 | 880.5 | 3.81× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 656.2 | 172.2 | 3.81× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 24,875.0 | 6,527.1 | 3.81× faster |
| 2D not equal with broadcast output | 512 × 3, float64/float64, contiguous | 3,344.1 | 877.3 | 3.81× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,361.8 | 881.2 | 3.82× faster |
| Strided predicates: isneginf | 256 × 128, float64, fully reversed | 12,812.3 | 3,356.6 | 3.82× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 2,179.2 | 570.9 | 3.82× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 4,743.7 | 1,241.7 | 3.82× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,765.0 | 723.3 | 3.82× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,833.0 | 479.5 | 3.82× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 685.2 | 179.0 | 3.83× faster |
| identity | 32 × 32 | 1,248.3 | 325.8 | 3.83× faster |
| array equiv | 3 elements | 955.2 | 249.3 | 3.83× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 24,962.5 | 6,506.2 | 3.84× faster |
| argsort | 16 × 64, int64, wide range, strided axis 0 | 5,990.0 | 1,558.9 | 3.84× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 1,281.2 | 333.4 | 3.84× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,083.5 | 1,583.0 | 3.84× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,632.5 | 945.0 | 3.84× faster |
| integer divide | 3 elements, int64 | 522.6 | 135.8 | 3.85× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,349.6 | 870.0 | 3.85× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,104.5 | 1,583.0 | 3.86× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,345.7 | 866.9 | 3.86× faster |
| logical or | 1,024 elements | 1,062.3 | 275.1 | 3.86× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,349.3 | 866.9 | 3.86× faster |
| Arguments: take clip | 8 × 3, float64 | 708.9 | 183.4 | 3.86× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,479.0 | 1,417.0 | 3.87× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,425.0 | 6,568.7 | 3.87× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 4,521.0 | 1,167.0 | 3.87× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 10,936.2 | 2,821.9 | 3.88× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 455.4 | 117.5 | 3.88× faster |
| Array method: all | 1,024 elements | 1,053.2 | 271.6 | 3.88× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,345.7 | 862.0 | 3.88× faster |
| integer true divide | 3 elements, int64 | 527.6 | 135.8 | 3.88× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 2,878.3 | 740.2 | 3.89× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,083.0 | 792.0 | 3.89× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,356.6 | 862.0 | 3.89× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 505.9 | 129.8 | 3.90× faster |
| Output reuse: multiply | 8 × 3, float64 | 354.8 | 90.9 | 3.90× faster |
| Output reuse: maximum | 8 × 3, float64 | 360.6 | 92.4 | 3.90× faster |
| array equiv | 1,024 elements | 1,414.7 | 362.4 | 3.90× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 25,639.6 | 6,566.6 | 3.90× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,542.0 | 1,417.0 | 3.91× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 668.5 | 170.9 | 3.91× faster |
| Output reuse: subtract | 8 × 3, float64 | 354.6 | 90.6 | 3.91× faster |
| isclose | 128 × 128, strided int64, broadcast column | 53,962.5 | 13,792.0 | 3.91× faster |
| ones | 1,024 elements | 706.6 | 180.6 | 3.91× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 1,958.0 | 500.0 | 3.92× faster |
| Output reuse: 2D logical or with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 271,628.1 | 69,313.8 | 3.92× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,658.9 | 2,464.4 | 3.92× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,661.8 | 2,464.2 | 3.92× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 515.5 | 131.5 | 3.92× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 2,872.2 | 732.3 | 3.92× faster |
| 2D logical or with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 271,687.2 | 69,218.8 | 3.93× faster |
| Output reuse: minimum | 8 × 3, float64 | 361.7 | 92.1 | 3.93× faster |
| Output reuse: 2D logical xor with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 289,671.4 | 73,603.6 | 3.94× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 579.1 | 147.1 | 3.94× faster |
| interp.unordered | 3 elements | 517.6 | 131.4 | 3.94× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,750.0 | 1,459.0 | 3.94× faster |
| 2D logical xor with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 289,758.9 | 73,506.3 | 3.94× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,679.4 | 679.2 | 3.94× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,125.0 | 792.0 | 3.95× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,125.0 | 792.0 | 3.95× faster |
| 2D vector addition | indexed row, tuple as left operand | 524.1 | 132.8 | 3.95× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,083.5 | 1,541.0 | 3.95× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 1,818.8 | 460.5 | 3.95× faster |
| array equal | 3 elements | 796.4 | 201.6 | 3.95× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,687.5 | 6,500.0 | 3.95× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,458.0 | 875.0 | 3.95× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 574.2 | 145.2 | 3.96× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 577.1 | 145.8 | 3.96× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,104.0 | 1,542.0 | 3.96× faster |
| Output reuse: nanmin along axis 0 | 8 × 33, float64, finite/NaN | 1,581.8 | 399.4 | 3.96× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 25,845.8 | 6,522.9 | 3.96× faster |
| Arguments: stack dtype | 8 × 3, float64 | 1,397.1 | 352.4 | 3.96× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 668.6 | 168.6 | 3.97× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 521.5 | 131.5 | 3.97× faster |
| Arguments: index range | 512 × 3, float64 | 16,825.0 | 4,235.5 | 3.97× faster |
| Strided predicates: isposinf | 256 × 128, float64, fully reversed | 13,644.8 | 3,431.8 | 3.98× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,479.5 | 875.0 | 3.98× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,479.5 | 875.0 | 3.98× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 576.2 | 144.7 | 3.98× faster |
| 2D repeat, axis 0 | 8 × 12, count 2 | 625.0 | 156.9 | 3.98× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 574.9 | 144.2 | 3.99× faster |
| Output reuse: prod | 512 × 3, float64 | 3,766.8 | 944.7 | 3.99× faster |
| Output reuse: 2D maximum with column and row broadcast | 512 × 1 by 8, float64/float64 | 3,898.0 | 977.6 | 3.99× faster |
| Output reuse: cumsum | 512 × 3, float64 | 4,681.0 | 1,173.3 | 3.99× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 4,093.3 | 1,025.1 | 3.99× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,833.0 | 459.0 | 3.99× faster |
| ravel multi index | 3 elements | 608.2 | 152.3 | 3.99× faster |
| Strided predicates: isfinite | 8 × 16, float64, fully reversed | 440.6 | 110.3 | 3.99× faster |
| Strided predicates: isinf | 8 × 16, float64, fully reversed | 441.9 | 110.6 | 3.99× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,166.0 | 792.0 | 4.00× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,500.0 | 875.0 | 4.00× faster |
| in-place mod | 1,024 elements | 2,000.0 | 500.0 | 4.00× faster |
| in-place bitwise and | 3 elements | 500.0 | 125.0 | 4.00× faster |
| in-place bitwise or | 3 elements | 500.0 | 125.0 | 4.00× faster |
| in-place left shift | 3 elements | 500.0 | 125.0 | 4.00× faster |
| repeat | 1,024 elements | 1,261.7 | 315.3 | 4.00× faster |
| array equal | 1,024 elements | 1,264.3 | 315.7 | 4.00× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 655.0 | 163.4 | 4.01× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 4,110.5 | 1,025.4 | 4.01× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 4,113.6 | 1,025.7 | 4.01× faster |
| Output reuse: 2D logical and with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 278,261.3 | 69,317.8 | 4.01× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 584.3 | 145.5 | 4.02× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,354.5 | 1,333.0 | 4.02× faster |
| 2D logical and with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 278,393.5 | 69,194.7 | 4.02× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 527.7 | 131.1 | 4.03× faster |
| Output reuse: cumprod | 512 × 3, float64 | 4,689.4 | 1,163.7 | 4.03× faster |
| round | 1,024 elements | 763.6 | 189.5 | 4.03× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 3,333.2 | 826.5 | 4.03× faster |
| Arguments: stack dtype | 512 × 3, float64 | 2,675.0 | 662.5 | 4.04× faster |
| trace | 1 × 3 | 701.1 | 173.6 | 4.04× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 539.9 | 133.6 | 4.04× faster |
| linalg.norm | 8 × 6, float64, ord='nuc' | 12,184.5 | 3,011.2 | 4.05× faster |
| 2D minimum with broadcast row | 35,937 × 2, float64/float64 | 152,241.6 | 37,602.5 | 4.05× faster |
| Output reuse: 2D logical xor with column and row broadcast | 512 × 1 by 2, float64/float64 | 4,168.3 | 1,028.1 | 4.05× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,562.5 | 1,125.0 | 4.06× faster |
| Strided predicates: signbit | 8 × 16, float64, fully reversed | 431.8 | 106.4 | 4.06× faster |
| Output reuse: 2D minimum with column and row broadcast | 512 × 1 by 8, float64/float64 | 3,884.9 | 956.7 | 4.06× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,208.0 | 542.0 | 4.07× faster |
| Output reuse: cumsum | 512 × 32, float64, reversed, flattened | 63,333.2 | 15,532.4 | 4.08× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,208.0 | 541.5 | 4.08× faster |
| 3D vector addition | indexed row, tuple as left operand | 546.1 | 133.8 | 4.08× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,209.0 | 541.0 | 4.08× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,875.0 | 459.0 | 4.08× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,875.0 | 459.0 | 4.08× faster |
| Output reuse: copysign | 512 × 3, float64 | 944.2 | 231.0 | 4.09× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 517.1 | 126.3 | 4.09× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 711.6 | 173.8 | 4.09× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,915.7 | 712.2 | 4.09× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 2,237.5 | 545.8 | 4.10× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 544.4 | 132.8 | 4.10× faster |
| Truth queries: count nonzero | 8 × 32 × 32, float64, stepped last axis, axis 0 | 10,145.4 | 2,468.3 | 4.11× faster |
| argsort | 16 × 64, int64, 13 distinct keys, strided axis 0 | 5,822.6 | 1,416.6 | 4.11× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 711.4 | 172.9 | 4.12× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,554.2 | 377.1 | 4.12× faster |
| Output reuse: 2D minimum with broadcast row | 35,937 × 2, float64/float64 | 152,136.4 | 36,901.7 | 4.12× faster |
| Strided predicates: signbit | 4 × 8 × 4, int64, reversed batches, stepped last axis | 615.5 | 149.0 | 4.13× faster |
| meshgrid | two 32-element vectors | 6,409.9 | 1,551.0 | 4.13× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 666.8 | 161.3 | 4.13× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 511.1 | 123.6 | 4.13× faster |
| Output reuse: 2D logical and with column and row broadcast | 512 × 1 by 2, float64/float64 | 4,109.4 | 992.1 | 4.14× faster |
| Arguments: take wrap | 8 × 3, float64 | 726.4 | 175.3 | 4.14× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,114.9 | 269.1 | 4.14× faster |
| 2D maximum with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 234,702.1 | 56,624.2 | 4.14× faster |
| Output reuse: 2D logical or with column and row broadcast | 512 × 1 by 2, float64/float64 | 4,113.0 | 991.8 | 4.15× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 521.9 | 125.7 | 4.15× faster |
| Output reuse: nanmax along axis 0 | 8 × 33, float64, finite/NaN | 1,582.0 | 380.8 | 4.15× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 671.7 | 161.5 | 4.16× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 680.0 | 163.4 | 4.16× faster |
| Output reuse: 2D less with broadcast row | 512 × 4, float64/float64 | 4,477.9 | 1,074.4 | 4.17× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 678.9 | 162.8 | 4.17× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 681.0 | 163.1 | 4.18× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 1,917.0 | 459.0 | 4.18× faster |
| sort | 64 × 64, int64, 13 distinct keys, strided axis 0 | 45,264.1 | 10,834.2 | 4.18× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 1,374.1 | 328.9 | 4.18× faster |
| Output reuse: 2D maximum with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 234,853.0 | 56,195.8 | 4.18× faster |
| 2D vector addition | indexed row, tuple as right operand | 524.2 | 125.3 | 4.18× faster |
| around | 1,024 elements | 801.0 | 191.3 | 4.19× faster |
| Array protocol: reversed | 1,024 int64 elements | 19,642.9 | 4,689.5 | 4.19× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,541.5 | 1,083.0 | 4.19× faster |
| cumsum | 1,024 elements | 4,477.8 | 1,067.1 | 4.20× faster |
| squared length | 128 values, stepped bool | 204.3 | 48.5 | 4.21× faster |
| inner | 4,096 values per vector, 8 × 8 Boolean inner products | 816.9 | 193.9 | 4.21× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 3,562.8 | 843.8 | 4.22× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,490.9 | 826.0 | 4.23× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 755.5 | 178.6 | 4.23× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 541.1 | 127.9 | 4.23× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 2,329.3 | 550.1 | 4.23× faster |
| bincount | 64 × 64, flattened, stepped float64 weights | 11,994.3 | 2,831.6 | 4.24× faster |
| 2D minimum with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 234,394.9 | 55,138.5 | 4.25× faster |
| argsort | 64 × 64, int64, 13 distinct keys, strided axis 0 | 49,592.1 | 11,643.4 | 4.26× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 202.5 | 47.5 | 4.26× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,708.0 | 1,104.5 | 4.26× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,625.0 | 1,084.0 | 4.27× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 535.5 | 125.5 | 4.27× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 186.2 | 43.6 | 4.27× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 688.5 | 161.3 | 4.27× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,530.6 | 826.5 | 4.27× faster |
| Array protocol: iter | 1,024 int64 elements | 19,882.5 | 4,641.5 | 4.28× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 206.4 | 48.2 | 4.28× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 545.8 | 127.2 | 4.29× faster |
| Output reuse: 2D maximum with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,672.7 | 855.6 | 4.29× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,544.8 | 825.5 | 4.29× faster |
| Output reuse: 2D minimum with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 235,175.6 | 54,766.0 | 4.29× faster |
| 3D vector addition | indexed row, tuple as right operand | 546.3 | 127.2 | 4.30× faster |
| Output reuse: 2D less with broadcast row | 35,937 × 3, float64/float64 | 204,453.2 | 47,587.9 | 4.30× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 207.0 | 48.2 | 4.30× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 6,270.5 | 1,458.0 | 4.30× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 695.0 | 161.3 | 4.31× faster |
| 2D logical xor with column and row broadcast | 512 × 1 by 2, float64/float64 | 4,167.2 | 967.1 | 4.31× faster |
| interp | 3 elements | 517.6 | 120.1 | 4.31× faster |
| 2D greater with broadcast output | 512 × 3, float64/float64, contiguous | 3,775.7 | 875.8 | 4.31× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 3,588.1 | 831.7 | 4.31× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 3,080.2 | 713.2 | 4.32× faster |
| Arguments: searchsorted right | 8 elements | 624.3 | 144.2 | 4.33× faster |
| 2D add with broadcast row | 512 × 3, float64/int64 | 3,545.5 | 818.0 | 4.33× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 206.1 | 47.5 | 4.34× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,584.8 | 825.5 | 4.34× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,588.5 | 595.7 | 4.35× faster |
| 2D less with broadcast output | 512 × 3, float64/float64, contiguous | 3,811.4 | 876.6 | 4.35× faster |
| argmax | 1,024 elements | 1,306.0 | 300.3 | 4.35× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 10,740.1 | 2,467.4 | 4.35× faster |
| Output reuse: argmax | 8 × 3, float64 | 573.4 | 131.7 | 4.36× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,541.0 | 583.0 | 4.36× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,541.5 | 583.0 | 4.36× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,541.5 | 583.0 | 4.36× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,542.0 | 583.0 | 4.36× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,458.0 | 1,250.0 | 4.37× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 10,780.3 | 2,467.8 | 4.37× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 3,368.2 | 770.2 | 4.37× faster |
| indices | 32 × 32 | 2,079.4 | 474.7 | 4.38× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 1,589.6 | 362.5 | 4.39× faster |
| Output reuse: argmin | 8 × 3, float64 | 574.9 | 131.0 | 4.39× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/float64, contiguous | 3,851.7 | 877.9 | 4.39× faster |
| 2D add with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 2,705.1 | 615.9 | 4.39× faster |
| Output reuse: not equal | 512 × 3, float64 | 915.3 | 208.3 | 4.39× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,402.3 | 2,137.0 | 4.40× faster |
| Output reuse: 2D minimum with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,673.0 | 834.8 | 4.40× faster |
| Arguments: ones like shape | 8 × 3, float64 | 780.7 | 177.3 | 4.40× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,586.9 | 587.2 | 4.41× faster |
| integer operator.true divide | 3 elements, int64 | 549.7 | 124.7 | 4.41× faster |
| Array method: mean | 1,024 elements | 1,375.7 | 311.0 | 4.42× faster |
| 2D logical or with column and row broadcast | 512 × 1 by 2, float64/float64 | 4,112.2 | 929.7 | 4.42× faster |
| Slice assignment | 4 × 4 × 8, int64 to float64, reversed middle axis | 321.7 | 72.7 | 4.42× faster |
| Output reuse: var | 512 × 3, float64 | 12,819.1 | 2,893.2 | 4.43× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 187.5 | 42.3 | 4.43× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 678.9 | 153.0 | 4.44× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 3,663.9 | 825.0 | 4.44× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,603.7 | 586.3 | 4.44× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,479.5 | 333.0 | 4.44× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 628.3 | 141.3 | 4.45× faster |
| Output reuse: hypot | 512 × 3, float64 | 3,327.9 | 748.2 | 4.45× faster |
| floor divide | 1,024 elements | 5,157.4 | 1,159.3 | 4.45× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 628.9 | 141.3 | 4.45× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 3,358.4 | 754.2 | 4.45× faster |
| 2D multiply with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 2,713.7 | 609.4 | 4.45× faster |
| divmod | 3 elements | 610.6 | 137.1 | 4.45× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 680.8 | 152.8 | 4.45× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,944.7 | 885.1 | 4.46× faster |
| 2D where with broadcast row | 512 × 3, Boolean row mask, float64 and scalar | 3,598.1 | 807.1 | 4.46× faster |
| Output reuse: 2D less with broadcast row | 512 × 3, float64/float64 | 3,782.6 | 848.2 | 4.46× faster |
| Output reuse: sum Boolean rows | 8 × 64, bool | 1,389.3 | 311.3 | 4.46× faster |
| 2D subtract with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 2,703.9 | 605.6 | 4.46× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,167.0 | 708.0 | 4.47× faster |
| Typed indices: take | 1,024 indices, int64 matrix, reversed 3D int64 indices | 3,796.3 | 848.5 | 4.47× faster |
| Truth queries: nonzero | 8 × 32 × 32, float64, reversed batches, stepped last axis | 39,495.2 | 8,819.5 | 4.48× faster |
| argsort | 16 × 64, finite float64, strided axis 0 | 7,497.0 | 1,673.5 | 4.48× faster |
| identity | 2 × 2 | 944.7 | 210.8 | 4.48× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 625.0 | 139.2 | 4.49× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 1,627.7 | 362.3 | 4.49× faster |
| 2D maximum with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 214,962.1 | 47,815.3 | 4.50× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 623.7 | 138.7 | 4.50× faster |
| Output reuse: std | 512 × 3, float64 | 13,301.1 | 2,956.6 | 4.50× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 2,629.1 | 584.3 | 4.50× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,250.0 | 500.0 | 4.50× faster |
| 2D less with column and row broadcast | 512 × 1 by 4, float64/float64 | 4,939.7 | 1,097.2 | 4.50× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 624.4 | 138.7 | 4.50× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 1,670.8 | 370.9 | 4.50× faster |
| sort | 16 × 64, int64, 13 distinct keys, strided axis 0 | 5,234.8 | 1,160.5 | 4.51× faster |
| 2D less with broadcast row | 35,937 × 3, float64/float64 | 216,081.4 | 47,863.8 | 4.51× faster |
| Arguments: index range | 8 × 3, float64 | 1,240.2 | 274.7 | 4.51× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 626.3 | 138.7 | 4.52× faster |
| Arguments: full like shape | 8 × 3, float64 | 790.4 | 175.0 | 4.52× faster |
| linalg.norm | 4 × 8, float64, ord=2.5 | 2,679.9 | 593.0 | 4.52× faster |
| inner | 64 values per vector, 8 × 8 Boolean inner products | 840.8 | 186.0 | 4.52× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 4,037.3 | 893.2 | 4.52× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 3,997.2 | 884.1 | 4.52× faster |
| Output reuse: 2D maximum with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 215,826.5 | 47,679.9 | 4.53× faster |
| 2D logical and with column and row broadcast | 512 × 1 by 2, float64/float64 | 4,107.0 | 906.7 | 4.53× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,645.5 | 583.0 | 4.54× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 2,083.0 | 459.0 | 4.54× faster |
| 2D divide with broadcast row | 512 × 3, float64/float64 | 3,550.7 | 782.3 | 4.54× faster |
| 2D equal with broadcast output | 512 × 3, float64/float64, contiguous | 3,996.1 | 878.3 | 4.55× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 2,660.2 | 583.2 | 4.56× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 619.5 | 135.1 | 4.59× faster |
| Arguments: prod dtype | 512 × 3, float64 | 4,970.8 | 1,083.4 | 4.59× faster |
| where | 3 elements | 518.7 | 113.0 | 4.59× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 735.4 | 160.2 | 4.59× faster |
| Output reuse: amin | 512 × 3, float64 | 6,580.7 | 1,431.8 | 4.60× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,437.5 | 312.5 | 4.60× faster |
| Strided predicates: isfinite | 128 × 256, float64, transposed, row-major output | 25,132.6 | 5,461.8 | 4.60× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,395.5 | 520.5 | 4.60× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 621.9 | 134.9 | 4.61× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,500.0 | 542.0 | 4.61× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 2,186.4 | 473.6 | 4.62× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,500.0 | 541.0 | 4.62× faster |
| sort | 16 × 64, int64, wide range, strided axis 0 | 5,364.0 | 1,160.2 | 4.62× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 2,702.2 | 583.7 | 4.63× faster |
| 2D minimum with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 215,081.0 | 46,382.0 | 4.64× faster |
| bincount | 1,024 elements | 1,554.8 | 335.2 | 4.64× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 622.1 | 134.1 | 4.64× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,229.5 | 479.5 | 4.65× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,520.5 | 542.0 | 4.65× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,520.5 | 542.0 | 4.65× faster |
| Arguments: prod dtype | 8 × 3, float64 | 1,293.6 | 277.8 | 4.66× faster |
| Output reuse: 2D minimum with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 215,041.0 | 46,166.6 | 4.66× faster |
| Output reuse: 2D less with broadcast row | 512 × 2, float64/float64 | 2,904.8 | 622.8 | 4.66× faster |
| Arguments: var ddof | 512 × 3, float64 | 13,195.8 | 2,829.1 | 4.66× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,458.0 | 312.5 | 4.67× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,208.0 | 687.5 | 4.67× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,333.5 | 500.0 | 4.67× faster |
| ptp | 1,024 elements | 1,548.8 | 331.6 | 4.67× faster |
| Arguments: var correction | 512 × 3, float64 | 13,141.7 | 2,812.5 | 4.67× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 4,084.0 | 872.4 | 4.68× faster |
| Output reuse: 2D less with column and row broadcast | 512 × 1 by 4, float64/float64 | 4,835.3 | 1,032.6 | 4.68× faster |
| vecdot | 3 elements | 474.2 | 101.3 | 4.68× faster |
| Arguments: var dtype | 512 × 3, float64 | 13,097.9 | 2,793.8 | 4.69× faster |
| Arguments: diff order axis | 512 × 3, float64 | 6,839.6 | 1,458.4 | 4.69× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,541.0 | 541.0 | 4.70× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,520.5 | 958.5 | 4.72× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 4,110.4 | 870.8 | 4.72× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 4,110.2 | 870.4 | 4.72× faster |
| 2D less with column and row broadcast | 512 × 1 by 3, float64/float64 | 4,320.9 | 914.7 | 4.72× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,375.0 | 291.0 | 4.73× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,375.0 | 291.0 | 4.73× faster |
| Arguments: clip aliases | 512 × 3, float64 | 2,579.2 | 545.8 | 4.73× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,562.5 | 542.0 | 4.73× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,416.7 | 721.0 | 4.74× faster |
| Arguments: std dtype | 512 × 3, float64 | 13,575.0 | 2,864.6 | 4.74× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 791.5 | 167.0 | 4.74× faster |
| Output reuse: less equal | 512 × 3, float64 | 914.9 | 193.0 | 4.74× faster |
| prod | 1,024 elements | 2,168.5 | 457.5 | 4.74× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,541.0 | 958.0 | 4.74× faster |
| Arguments: fromiter count | 512 Python integers | 6,108.3 | 1,287.5 | 4.74× faster |
| Arguments: std ddof | 512 × 3, float64 | 13,660.5 | 2,879.1 | 4.74× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,375.0 | 500.0 | 4.75× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,583.0 | 333.0 | 4.75× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 438.2 | 92.2 | 4.75× faster |
| Output reuse: 2D divide with broadcast row | 512 × 3, float64/float64 | 3,374.5 | 709.8 | 4.75× faster |
| Arguments: std correction | 512 × 3, float64 | 13,602.1 | 2,858.3 | 4.76× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,517.1 | 738.6 | 4.76× faster |
| full | 3 elements | 492.2 | 103.2 | 4.77× faster |
| sort | 16 × 64, bool, strided axis 0 | 14,128.1 | 2,957.4 | 4.78× faster |
| 2D add with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,976.5 | 832.3 | 4.78× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,395.5 | 292.0 | 4.78× faster |
| 2D vector subtraction | existing row, tuple as right operand | 446.5 | 93.4 | 4.78× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,583.0 | 958.5 | 4.78× faster |
| in-place bitwise xor | 3 elements | 500.0 | 104.5 | 4.78× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,791.0 | 583.0 | 4.79× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 2,408.4 | 502.9 | 4.79× faster |
| 2D vector addition | existing row, tuple as right operand | 452.0 | 94.4 | 4.79× faster |
| matmul | 3 elements | 513.3 | 107.2 | 4.79× faster |
| Arguments: clip bounds | 512 × 3, float64 | 2,275.0 | 475.0 | 4.79× faster |
| moveaxis | 1 × 3 | 1,565.9 | 326.9 | 4.79× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,395.5 | 291.0 | 4.80× faster |
| Output reuse: 2D divide with column and row broadcast | 512 × 1 by 3, float64/float64 | 4,028.9 | 839.6 | 4.80× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 733.2 | 152.7 | 4.80× faster |
| Truth queries: argwhere | 8 × 32 × 32, float64, reversed batches, stepped last axis | 41,616.7 | 8,634.0 | 4.82× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 450.1 | 93.3 | 4.82× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,916.0 | 604.5 | 4.82× faster |
| 2D vector addition | existing row, tuple as left operand | 453.9 | 94.1 | 4.82× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 737.0 | 152.7 | 4.83× faster |
| 2D vector subtraction | existing row, tuple as left operand | 448.5 | 92.9 | 4.83× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 452.6 | 93.7 | 4.83× faster |
| moveaxis | 16 × 64 | 1,560.6 | 322.9 | 4.83× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,416.5 | 500.0 | 4.83× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 4,179.5 | 864.3 | 4.84× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 441.1 | 91.2 | 4.84× faster |
| zeros like: dtype=int | 512 elements | 827.0 | 170.8 | 4.84× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,625.0 | 542.0 | 4.84× faster |
| bincount | 16 × 16, flattened, stepped float64 weights | 1,278.7 | 263.7 | 4.85× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 4,750.0 | 979.5 | 4.85× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,417.0 | 292.0 | 4.85× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,417.0 | 292.0 | 4.85× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,417.0 | 292.0 | 4.85× faster |
| Arguments: index memoryview | 512 × 3, float64 | 4,872.9 | 1,004.1 | 4.85× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,417.0 | 292.0 | 4.85× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,416.0 | 291.5 | 4.86× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,416.0 | 291.5 | 4.86× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,416.5 | 291.5 | 4.86× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,833.5 | 583.0 | 4.86× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,833.5 | 583.0 | 4.86× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,417.0 | 291.5 | 4.86× faster |
| 2D multiply with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,978.6 | 817.7 | 4.87× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,041.0 | 625.0 | 4.87× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,416.0 | 291.0 | 4.87× faster |
| Typed indices: take | 1,024 indices, reversed float64 vector, Boolean indices | 6,922.7 | 1,422.3 | 4.87× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 4,217.0 | 866.2 | 4.87× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,417.0 | 291.0 | 4.87× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,417.0 | 291.0 | 4.87× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,416.9 | 291.0 | 4.87× faster |
| Typed indices: repeat | 32 indices, int64 vector, strided int64 counts | 641.4 | 131.6 | 4.87× faster |
| ones like | 1,024 elements | 893.3 | 183.2 | 4.88× faster |
| 2D subtract with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,980.3 | 816.1 | 4.88× faster |
| Output reuse: greater | 512 × 3, float64 | 915.7 | 187.3 | 4.89× faster |
| Strided predicates: isfinite | 16 × 8, float64, transposed, row-major output | 576.0 | 117.8 | 4.89× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 8,167.0 | 1,667.0 | 4.90× faster |
| zeros like: dtype=float | 512 elements | 816.7 | 166.6 | 4.90× faster |
| Output reuse: greater equal | 512 × 3, float64 | 915.9 | 186.9 | 4.90× faster |
| Output reuse: less | 512 × 3, float64 | 915.3 | 186.6 | 4.91× faster |
| sort | 256 × 64, finite float64, strided axis 0 | 688,398.9 | 140,308.0 | 4.91× faster |
| Output reuse: equal | 512 × 3, float64 | 916.0 | 186.6 | 4.91× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 462.8 | 94.1 | 4.92× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,437.5 | 292.0 | 4.92× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,875.0 | 584.0 | 4.92× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,437.5 | 292.0 | 4.92× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,437.5 | 292.0 | 4.92× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 10,535.3 | 2,139.8 | 4.92× faster |
| 3D vector subtraction | existing row, tuple as right operand | 471.4 | 95.5 | 4.94× faster |
| 3D vector subtraction | existing row, tuple as left operand | 473.5 | 95.9 | 4.94× faster |
| Array method: sum | 3 elements | 378.3 | 76.6 | 4.94× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,378.4 | 885.7 | 4.94× faster |
| Arguments: bincount weights | 512 elements | 1,627.0 | 329.1 | 4.94× faster |
| full like | 3 elements | 601.1 | 121.5 | 4.95× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,553.1 | 717.8 | 4.95× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 474.0 | 95.7 | 4.95× faster |
| Output reuse: 2D logical xor with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 250,862.6 | 50,658.1 | 4.95× faster |
| Output reuse: hypot | 8 × 3, float64 | 396.2 | 80.0 | 4.95× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 4,750.0 | 958.0 | 4.96× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 3,593.4 | 724.3 | 4.96× faster |
| 2D logical xor with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 250,977.0 | 50,565.5 | 4.96× faster |
| 3D vector addition | existing row, tuple as left operand | 476.9 | 96.1 | 4.96× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,112.5 | 425.0 | 4.97× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,562.5 | 917.0 | 4.98× faster |
| fromiter | 1,024 elements | 11,798.2 | 2,370.3 | 4.98× faster |
| 3D vector addition | existing row, tuple as right operand | 474.7 | 95.3 | 4.98× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 476.3 | 95.7 | 4.98× faster |
| mod | 1,024 elements | 5,193.7 | 1,041.4 | 4.99× faster |
| broadcast shapes | 1,024 elements | 800.1 | 160.4 | 4.99× faster |
| Output reuse: 2D less with column and row broadcast | 512 × 1 by 3, float64/float64 | 4,324.6 | 866.8 | 4.99× faster |
| Output reuse: 2D divide with column and row broadcast | 3 by 512 × 1, float64/float64 | 4,499.8 | 901.4 | 4.99× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,458.5 | 292.0 | 5.00× faster |
| broadcast shapes | 3 elements | 799.4 | 160.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,459.0 | 292.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,459.0 | 292.0 | 5.00× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 465.5 | 93.1 | 5.00× faster |
| all | 1,024 elements | 1,478.2 | 295.7 | 5.00× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,500.0 | 500.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,458.0 | 291.5 | 5.00× faster |
| zeros like | 1,024 elements | 820.6 | 164.0 | 5.00× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,458.5 | 291.5 | 5.00× faster |
| 2D true divide with broadcast output | 512 × 3, float64/float64, contiguous | 3,618.3 | 723.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,459.0 | 291.5 | 5.01× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,458.0 | 291.0 | 5.01× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,458.0 | 291.0 | 5.01× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,458.0 | 291.0 | 5.01× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,458.5 | 291.0 | 5.01× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,459.0 | 291.0 | 5.01× faster |
| argsort | 64 × 64, bool, strided axis 0 | 30,366.7 | 6,036.2 | 5.03× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 9,854.5 | 1,958.0 | 5.03× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,937.5 | 583.0 | 5.04× faster |
| remainder | 1,024 elements | 5,249.8 | 1,041.7 | 5.04× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 8,417.0 | 1,667.0 | 5.05× faster |
| 2D divide with broadcast output | 512 × 3, float64/float64, contiguous | 3,647.5 | 722.3 | 5.05× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,479.5 | 292.0 | 5.07× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,479.5 | 292.0 | 5.07× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 675.1 | 133.1 | 5.07× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,750.0 | 542.0 | 5.07× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,958.0 | 583.0 | 5.07× faster |
| repeat | 3 elements | 571.5 | 112.6 | 5.07× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,479.5 | 291.5 | 5.08× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,495.9 | 884.8 | 5.08× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 675.1 | 132.8 | 5.08× faster |
| argsort | 16 × 64, bool, strided axis 0 | 15,186.0 | 2,985.3 | 5.09× faster |
| 2D less with column and row broadcast | 4 by 512 × 1, float64/float64 | 5,439.2 | 1,067.4 | 5.10× faster |
| 2D less with broadcast row | 35,937 × 2, float64/float64 | 163,688.0 | 32,057.0 | 5.11× faster |
| unique with inverse indices | 512 elements, int64, reversed | 9,938.0 | 1,937.5 | 5.13× faster |
| Order queries: argmax | 256 × 128 float64, axis 1 | 19,221.7 | 3,746.1 | 5.13× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,500.0 | 292.0 | 5.14× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D less with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,861.1 | 751.0 | 5.14× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,354.5 | 458.0 | 5.14× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,354.5 | 458.0 | 5.14× faster |
| Output reuse: 2D less with broadcast row | 35,937 × 2, float64/float64 | 163,563.0 | 31,801.3 | 5.14× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,000.0 | 583.0 | 5.15× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,500.0 | 291.5 | 5.15× faster |
| Output reuse: stack | 8 × 3, float64 | 1,461.4 | 284.0 | 5.15× faster |
| ravel multi index | 64 × 64, broadcast, per-axis modes | 19,656.6 | 3,818.1 | 5.15× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,914.2 | 759.9 | 5.15× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,792.0 | 542.0 | 5.15× faster |
| zeros like: dtype=bool | 8 elements | 708.3 | 137.5 | 5.15× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,500.0 | 291.0 | 5.15× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,500.0 | 291.0 | 5.16× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,500.0 | 291.0 | 5.16× faster |
| stack | 3 elements | 1,245.4 | 241.5 | 5.16× faster |
| Order queries: searchsorted | 4,096 int64 values, 32 × 32 queries, strided | 9,892.7 | 1,917.9 | 5.16× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,792.0 | 541.0 | 5.16× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,583.5 | 500.0 | 5.17× faster |
| Output reuse: nanmax across strided rows | 8 × 33, float64, step 2 | 1,582.0 | 306.1 | 5.17× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,292.0 | 250.0 | 5.17× faster |
| integer operator.matmul | 3 elements, int64 | 492.9 | 95.3 | 5.17× faster |
| Output reuse: nanmax across strided rows | 8 × 33, float64, step -1 | 1,582.9 | 306.1 | 5.17× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 319.6 | 61.8 | 5.17× faster |
| Output reuse: nanmin across strided rows | 8 × 33, float64, step 2 | 1,586.3 | 305.7 | 5.19× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 4,602.2 | 885.1 | 5.20× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,520.5 | 292.0 | 5.21× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,520.5 | 292.0 | 5.21× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,521.0 | 292.0 | 5.21× faster |
| Output reuse: nanmin across strided rows | 8 × 33, float64, step -1 | 1,589.3 | 304.8 | 5.21× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,500.0 | 479.5 | 5.21× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,041.0 | 583.0 | 5.22× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,520.5 | 291.5 | 5.22× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,416.0 | 270.5 | 5.23× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,417.0 | 270.5 | 5.24× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,417.0 | 270.5 | 5.24× faster |
| Output reuse: argmax | 512 × 3, float64 | 2,828.3 | 539.6 | 5.24× faster |
| Output reuse: argmin | 512 × 3, float64 | 2,830.9 | 539.3 | 5.25× faster |
| 2D vector cross product | pre-existing rows | 299.6 | 56.9 | 5.26× faster |
| 2D divide with column and row broadcast | 512 × 1 by 3, float64/float64 | 4,033.5 | 765.7 | 5.27× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 2,230.8 | 423.2 | 5.27× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,541.5 | 292.0 | 5.28× faster |
| Output reuse: 2D logical or with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 245,624.6 | 46,372.3 | 5.30× faster |
| sum | 1,024 elements | 1,054.9 | 199.0 | 5.30× faster |
| 2D logical or with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 245,730.2 | 46,286.5 | 5.31× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 30,108.3 | 5,670.8 | 5.31× faster |
| clip | 1,024 elements | 1,892.9 | 356.5 | 5.31× faster |
| interp | 16 × 16, strided float64 queries, 128 samples | 8,458.6 | 1,591.9 | 5.31× faster |
| 2D less with column and row broadcast | 2 by 512 × 1, float64/float64 | 3,860.0 | 725.7 | 5.32× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,104.0 | 583.0 | 5.32× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 3,371.3 | 632.2 | 5.33× faster |
| integer divide | 1,024 elements, int64 | 1,587.1 | 297.6 | 5.33× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,333.5 | 250.0 | 5.33× faster |
| integer true divide | 1,024 elements, int64 | 1,593.0 | 297.9 | 5.35× faster |
| Strided predicates: isfinite | 4 × 8 × 4, int64, reversed batches, stepped last axis | 552.5 | 103.3 | 5.35× faster |
| Output reuse: 2D logical and with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 247,975.7 | 46,374.4 | 5.35× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 658.2 | 123.0 | 5.35× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 9,604.5 | 1,792.0 | 5.36× faster |
| sum function: out | 8 × 4 × 3, float64 | 1,564.6 | 291.7 | 5.36× faster |
| 2D logical and with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 248,083.7 | 46,250.3 | 5.36× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,792.0 | 520.5 | 5.36× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 9,834.0 | 1,833.0 | 5.36× faster |
| flatnonzero | 1,024 elements | 2,641.3 | 492.2 | 5.37× faster |
| Output reuse: greater | 8 × 3, float64 | 364.8 | 67.9 | 5.37× faster |
| Output reuse: greater equal | 8 × 3, float64 | 363.7 | 67.7 | 5.37× faster |
| Output reuse: not equal | 8 × 3, float64 | 362.8 | 67.5 | 5.37× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,349.2 | 250.7 | 5.38× faster |
| Output reuse: less | 8 × 3, float64 | 363.2 | 67.5 | 5.38× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,458.0 | 270.5 | 5.39× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,458.0 | 270.5 | 5.39× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 2,917.0 | 541.0 | 5.39× faster |
| nonzero | 1,024 elements | 2,384.9 | 442.1 | 5.39× faster |
| Output reuse: less equal | 8 × 3, float64 | 363.2 | 67.3 | 5.40× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 1,228.7 | 226.9 | 5.42× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,708.0 | 500.0 | 5.42× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,583.0 | 292.0 | 5.42× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,584.0 | 292.0 | 5.43× faster |
| Output reuse: equal | 8 × 3, float64 | 363.4 | 66.9 | 5.43× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,583.0 | 291.0 | 5.44× faster |
| 2D divide with column and row broadcast | 3 by 512 × 1, float64/float64 | 4,511.7 | 828.6 | 5.44× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 1,484.8 | 272.7 | 5.44× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 30,693.7 | 5,631.2 | 5.45× faster |
| zeros like: dtype=bool | 512 elements | 750.0 | 137.5 | 5.45× faster |
| meshgrid | two 3-element vectors | 5,884.3 | 1,078.5 | 5.46× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,500.0 | 458.0 | 5.46× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,500.0 | 458.0 | 5.46× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,729.5 | 500.0 | 5.46× faster |
| Output reuse: 2D less with column and row broadcast | 2 by 512 × 1, float64/float64 | 3,855.9 | 705.6 | 5.46× faster |
| Output reuse: 2D add with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,979.1 | 728.1 | 5.46× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 459.0 | 84.0 | 5.47× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 2,958.0 | 541.0 | 5.47× faster |
| Output reuse: 2D less with column and row broadcast | 4 by 512 × 1, float64/float64 | 5,660.2 | 1,035.2 | 5.47× faster |
| amin | 1,024 elements | 913.9 | 167.1 | 5.47× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 1,490.0 | 272.0 | 5.48× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,219.6 | 770.2 | 5.48× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 3,385.3 | 617.5 | 5.48× faster |
| 2D multiply with broadcast row | 512 × 3, float64/float64 | 3,521.0 | 641.6 | 5.49× faster |
| 2D less with column and row broadcast | 3 by 512 × 1, float64/float64 | 4,892.4 | 890.3 | 5.50× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,375.0 | 250.0 | 5.50× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,375.0 | 250.0 | 5.50× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,375.0 | 250.0 | 5.50× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,375.0 | 250.0 | 5.50× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,750.0 | 500.0 | 5.50× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,375.0 | 250.0 | 5.50× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,375.0 | 250.0 | 5.50× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,375.0 | 250.0 | 5.50× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,375.0 | 250.0 | 5.50× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,227.4 | 768.6 | 5.50× faster |
| Output reuse: 2D less with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,863.2 | 702.3 | 5.50× faster |
| zeros like: dtype=float | 8 elements | 710.4 | 129.1 | 5.50× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,041.6 | 370.8 | 5.51× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 33,075.0 | 6,002.1 | 5.51× faster |
| zeros like: dtype=int | 8 elements | 712.5 | 129.2 | 5.51× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 5,405.8 | 979.2 | 5.52× faster |
| random.randint | 1,024 elements | 8,482.5 | 1,534.5 | 5.53× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 2,789.5 | 504.2 | 5.53× faster |
| Output reuse: 2D multiply with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,981.7 | 719.4 | 5.53× faster |
| Output reuse: 2D subtract with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,977.2 | 718.1 | 5.54× faster |
| ravel multi index | 1,024 elements | 3,619.5 | 652.9 | 5.54× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,250.0 | 584.0 | 5.57× faster |
| amax | 1,024 elements | 914.3 | 164.3 | 5.57× faster |
| interp.unordered | 1,024 elements | 52,927.2 | 9,499.6 | 5.57× faster |
| broadcast to | 3 elements | 1,403.1 | 251.8 | 5.57× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,127.1 | 381.2 | 5.58× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,395.5 | 250.0 | 5.58× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,791.5 | 500.0 | 5.58× faster |
| integer operator.true divide | 1,024 elements, int64 | 1,596.8 | 285.9 | 5.59× faster |
| linspace: dtype=float64 | 512 samples | 2,979.1 | 533.4 | 5.59× faster |
| argwhere | 1,024 elements | 3,755.6 | 671.5 | 5.59× faster |
| Output reuse: 2D multiply with broadcast row | 512 × 3, float64/float64 | 3,289.4 | 587.8 | 5.60× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 33,397.9 | 5,964.6 | 5.60× faster |
| Arguments: array split axis | 8 × 3, float64 | 3,146.7 | 560.7 | 5.61× faster |
| broadcast to | 1,024 elements | 1,411.9 | 251.6 | 5.61× faster |
| 2D subtract with column and row broadcast | 3 by 512 × 1, float64/float64 | 4,417.7 | 786.4 | 5.62× faster |
| Arguments: array split axis | 512 × 3, float64 | 3,175.0 | 562.5 | 5.64× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 2,258.3 | 400.0 | 5.65× faster |
| 2D add with broadcast row | 512 × 3, float64/float64 | 3,564.2 | 629.6 | 5.66× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,416.0 | 250.0 | 5.66× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,416.0 | 250.0 | 5.66× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,416.0 | 250.0 | 5.66× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,416.0 | 250.0 | 5.66× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,416.5 | 250.0 | 5.67× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,416.5 | 250.0 | 5.67× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,416.5 | 250.0 | 5.67× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,416.5 | 250.0 | 5.67× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,479.5 | 437.5 | 5.67× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,834.0 | 500.0 | 5.67× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,417.0 | 250.0 | 5.67× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,417.0 | 250.0 | 5.67× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,417.0 | 250.0 | 5.67× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,417.0 | 250.0 | 5.67× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,417.0 | 250.0 | 5.67× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,417.0 | 250.0 | 5.67× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,417.0 | 250.0 | 5.67× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,417.0 | 250.0 | 5.67× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,417.0 | 250.0 | 5.67× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 328.8 | 58.0 | 5.67× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 328.8 | 58.0 | 5.67× faster |
| Output reuse: 2D less with column and row broadcast | 3 by 512 × 1, float64/float64 | 4,939.7 | 870.5 | 5.67× faster |
| 2D add with broadcast output | 512 × 3, float64/float64, contiguous | 3,525.4 | 619.1 | 5.69× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,375.0 | 417.0 | 5.70× faster |
| 2D divide with broadcast row | 35,937 × 3, float64/float64 | 199,307.5 | 34,988.9 | 5.70× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,541.0 | 270.5 | 5.70× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,542.0 | 270.5 | 5.70× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,375.0 | 416.5 | 5.70× faster |
| Broadcast assignment | 4 × 8 × 32 × 2, stepped float64 | 4,690.6 | 822.2 | 5.71× faster |
| 2D roll | 48 × 64, shifts (1, -1) | 5,435.2 | 952.6 | 5.71× faster |
| Output reuse: 2D divide with broadcast row | 35,937 × 3, float64/float64 | 198,883.4 | 34,817.9 | 5.71× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,354.3 | 586.1 | 5.72× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,625.0 | 458.0 | 5.73× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,625.0 | 458.0 | 5.73× faster |
| Array method: any | 1,024 elements | 1,119.8 | 194.8 | 5.75× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,437.5 | 250.0 | 5.75× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,875.0 | 500.0 | 5.75× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,437.5 | 250.0 | 5.75× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 10,583.0 | 1,834.0 | 5.77× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,166.5 | 375.0 | 5.78× faster |
| Output reuse: 2D add with broadcast row | 512 × 3, float64/float64 | 3,444.9 | 595.7 | 5.78× faster |
| 2D add with broadcast row | 35,937 × 3, float64/int64 | 173,318.5 | 29,934.5 | 5.79× faster |
| Output reuse: 2D less with column and row broadcast | 4 by 35,937 × 1, float64/float64 | 294,244.7 | 50,707.0 | 5.80× faster |
| 2D less with column and row broadcast | 4 by 35,937 × 1, float64/float64 | 294,396.8 | 50,709.1 | 5.81× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,666.5 | 459.0 | 5.81× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,666.5 | 459.0 | 5.81× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 2,058.3 | 354.2 | 5.81× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 1,206.9 | 207.4 | 5.82× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,458.0 | 250.0 | 5.83× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,458.0 | 250.0 | 5.83× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,458.0 | 250.0 | 5.83× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,458.0 | 250.0 | 5.83× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,458.5 | 250.0 | 5.83× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,458.5 | 250.0 | 5.83× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 1,227.9 | 210.3 | 5.84× faster |
| Output reuse: 2D divide with column and row broadcast | 512 × 1 by 4, float64/float64 | 4,440.3 | 759.9 | 5.84× faster |
| 2D less with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 297,135.2 | 50,760.2 | 5.85× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,584.0 | 270.5 | 5.86× faster |
| 2D multiply with broadcast output | 512 × 3, float64/float64, contiguous | 3,568.0 | 609.2 | 5.86× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 1,662.5 | 283.4 | 5.87× faster |
| Output reuse: cumsum | 512 × 32, float64, transposed, axis 0 | 56,660.4 | 9,658.3 | 5.87× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 1,351.4 | 230.3 | 5.87× faster |
| split | 1,024 elements | 3,843.4 | 654.1 | 5.88× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 1,330.6 | 226.4 | 5.88× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,917.0 | 666.0 | 5.88× faster |
| array split | 1,024 elements | 3,535.4 | 600.5 | 5.89× faster |
| 2D subtract with broadcast output | 512 × 3, float64/float64, contiguous | 3,591.6 | 609.4 | 5.89× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,937.5 | 667.0 | 5.90× faster |
| tile | 1,024 elements | 1,895.6 | 320.5 | 5.91× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 997.2 | 168.5 | 5.92× faster |
| Output reuse: 2D less with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 300,318.7 | 50,720.0 | 5.92× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 4,013.8 | 677.7 | 5.92× faster |
| 2D divide with broadcast row | 512 × 2, float64/float64 | 2,764.2 | 465.9 | 5.93× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 998.5 | 168.3 | 5.93× faster |
| inner | 3 elements | 471.0 | 79.4 | 5.93× faster |
| Arguments: stack axis | 512 × 3, float64 | 3,735.4 | 629.2 | 5.94× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,229.0 | 375.0 | 5.94× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 437.5 | 73.6 | 5.95× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 437.5 | 73.6 | 5.95× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,354.0 | 395.5 | 5.95× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 500.0 | 84.0 | 5.95× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 500.0 | 84.0 | 5.95× faster |
| in-place floor divide | 3 elements | 500.0 | 84.0 | 5.95× faster |
| in-place mod | 3 elements | 500.0 | 84.0 | 5.95× faster |
| in-place right shift | 3 elements | 500.0 | 84.0 | 5.95× faster |
| 2D add with column and row broadcast | 512 × 1 by 4, float64/float64 | 4,372.9 | 732.6 | 5.97× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 1,816.7 | 304.2 | 5.97× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,250.0 | 209.0 | 5.98× faster |
| searchsorted | 3 elements | 582.1 | 97.3 | 5.98× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 1,229.5 | 205.4 | 5.99× faster |
| expand dims | 3 elements | 919.1 | 153.4 | 5.99× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 1,675.0 | 279.2 | 6.00× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 437.5 | 72.9 | 6.00× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,500.0 | 250.0 | 6.00× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,500.0 | 250.0 | 6.00× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,500.0 | 250.0 | 6.00× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,500.0 | 250.0 | 6.00× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,500.0 | 250.0 | 6.00× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,500.0 | 250.0 | 6.00× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,500.0 | 250.0 | 6.00× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,500.0 | 250.0 | 6.00× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,500.0 | 250.0 | 6.00× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,500.0 | 250.0 | 6.00× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,500.0 | 250.0 | 6.00× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 333.0 | 6.01× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,250.0 | 208.0 | 6.01× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 438.8 | 72.9 | 6.02× faster |
| isneginf | 1,024 elements | 1,152.5 | 191.4 | 6.02× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 420.5 | 69.8 | 6.03× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 1,658.3 | 275.0 | 6.03× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 1,312.0 | 217.4 | 6.03× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 7,102.1 | 1,175.0 | 6.04× faster |
| expand dims | 1,024 elements | 922.5 | 152.6 | 6.05× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 2,720.3 | 449.5 | 6.05× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 437.5 | 72.3 | 6.05× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 422.0 | 69.7 | 6.06× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,375.0 | 391.7 | 6.06× faster |
| Arguments: diff order axis | 8 × 3, float64 | 2,359.7 | 389.2 | 6.06× faster |
| rad2deg | 1,024 elements | 1,275.5 | 210.4 | 6.06× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 421.5 | 69.5 | 6.07× faster |
| Broadcast assignment | 4 × 128 × 32 × 2, stepped float64 | 72,488.4 | 11,949.1 | 6.07× faster |
| vecdot | 4,096 values per vector, stepped bool vectors, first pair true | 426.7 | 70.3 | 6.07× faster |
| vecdot | 64 values per vector, stepped bool vectors, first pair true | 426.8 | 70.2 | 6.08× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,041.5 | 500.0 | 6.08× faster |
| degrees | 1,024 elements | 1,274.7 | 209.4 | 6.09× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 436.5 | 71.6 | 6.10× faster |
| argsort | 3 elements, non-monotonic | 739.7 | 121.1 | 6.11× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,270.5 | 208.0 | 6.11× faster |
| hstack | 3 elements | 814.9 | 133.4 | 6.11× faster |
| 2D multiply with column and row broadcast | 512 × 1 by 4, float64/float64 | 4,377.6 | 716.7 | 6.11× faster |
| 2D divide with broadcast row | 512 × 4, float64/float64 | 4,190.1 | 685.8 | 6.11× faster |
| deg2rad | 1,024 elements | 1,274.9 | 208.7 | 6.11× faster |
| operator.matmul | 3 elements | 511.8 | 83.8 | 6.11× faster |
| radians | 1,024 elements | 1,275.1 | 208.5 | 6.12× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 1,710.4 | 279.1 | 6.13× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 1,916.5 | 312.5 | 6.13× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 945.9 | 154.2 | 6.13× faster |
| Output reuse: stack | 512 × 3, float64 | 6,057.2 | 986.6 | 6.14× faster |
| 2D subtract with column and row broadcast | 512 × 1 by 4, float64/float64 | 4,374.3 | 712.3 | 6.14× faster |
| unique: multidimensional input | 8 × 8 × 4, strided int64, all options | 13,807.3 | 2,246.7 | 6.15× faster |
| Row scatter | 4 × 4 × 8, int64 to float64, reversed row indices | 712.7 | 115.9 | 6.15× faster |
| take | 3 elements | 598.8 | 97.4 | 6.15× faster |
| Output reuse: 2D subtract with column and row broadcast | 3 by 512 × 1, float64/float64 | 4,429.2 | 720.1 | 6.15× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,541.0 | 250.0 | 6.16× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,541.0 | 250.0 | 6.16× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,312.0 | 375.0 | 6.16× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,541.5 | 250.0 | 6.17× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,542.0 | 250.0 | 6.17× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 896.2 | 145.2 | 6.17× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,417.0 | 229.5 | 6.17× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,292.0 | 209.0 | 6.18× faster |
| Array method: mean | 3 elements | 1,184.5 | 191.5 | 6.19× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 6,055.3 | 978.2 | 6.19× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 6,055.7 | 978.0 | 6.19× faster |
| 2D add with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,634.8 | 586.0 | 6.20× faster |
| Output reuse: logical xor | 512 × 3, float64 | 1,468.6 | 236.8 | 6.20× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,291.0 | 208.0 | 6.21× faster |
| dot | 64 values per vector, stepped bool vectors, no shared true value | 449.7 | 72.2 | 6.23× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,854.5 | 458.0 | 6.23× faster |
| array split | 3 elements | 3,048.9 | 488.5 | 6.24× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,562.5 | 250.0 | 6.25× faster |
| split | 3 elements | 3,392.7 | 542.8 | 6.25× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 1,253.6 | 200.5 | 6.25× faster |
| sort | 64 × 64, bool, strided axis 0 | 29,145.8 | 4,650.3 | 6.27× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,312.5 | 209.0 | 6.28× faster |
| linspace: dtype=int64 | 512 samples | 3,720.8 | 591.7 | 6.29× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 4,327.1 | 687.7 | 6.29× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,071.3 | 170.0 | 6.30× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,312.5 | 208.0 | 6.31× faster |
| argmax | 3 elements | 612.2 | 96.9 | 6.32× faster |
| Arguments: argsort descending | 512 × 3, float64 | 9,985.4 | 1,579.1 | 6.32× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,583.0 | 250.0 | 6.33× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,584.0 | 250.0 | 6.34× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 322.3 | 50.8 | 6.35× faster |
| Output reuse: 2D divide with column and row broadcast | 2 by 512 × 1, float64/float64 | 3,654.1 | 575.4 | 6.35× faster |
| around | 3 elements | 625.3 | 98.2 | 6.37× faster |
| Output reuse: right shift | 8 × 3, int64 | 420.5 | 66.0 | 6.37× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 850.1 | 133.3 | 6.38× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,333.0 | 209.0 | 6.38× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 3,083.3 | 483.3 | 6.38× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 849.6 | 133.1 | 6.38× faster |
| Output reuse: 2D divide with broadcast row | 512 × 2, float64/float64 | 2,708.3 | 424.3 | 6.38× faster |
| 2D multiply with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,634.9 | 569.3 | 6.39× faster |
| Output reuse: 2D add with broadcast row | 35,937 × 3, float64/float64 | 187,652.5 | 29,388.1 | 6.39× faster |
| Output reuse: 2D divide with broadcast row | 512 × 4, float64/float64 | 4,033.2 | 631.6 | 6.39× faster |
| Output reuse: 2D divide with column and row broadcast | 4 by 512 × 1, float64/float64 | 5,267.7 | 823.9 | 6.39× faster |
| argmin | 3 elements | 614.7 | 96.0 | 6.40× faster |
| Output reuse: left shift | 8 × 3, int64 | 420.9 | 65.7 | 6.40× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,333.0 | 208.0 | 6.41× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,333.0 | 208.0 | 6.41× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,333.5 | 208.0 | 6.41× faster |
| 2D subtract with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,634.1 | 565.9 | 6.42× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 2,958.0 | 459.0 | 6.44× faster |
| Output reuse: nanmax across rows | 8 × 33, float64 | 1,554.5 | 239.5 | 6.49× faster |
| 2D divide with column and row broadcast | 512 × 1 by 4, float64/float64 | 4,547.4 | 700.5 | 6.49× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,979.0 | 458.0 | 6.50× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 866.7 | 133.0 | 6.52× faster |
| 2D divide with column and row broadcast | 4 by 512 × 1, float64/float64 | 4,988.3 | 764.6 | 6.52× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,500.0 | 229.5 | 6.54× faster |
| Output reuse: 2D less with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 256,604.6 | 39,235.9 | 6.54× faster |
| 2D less with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 256,697.0 | 39,250.0 | 6.54× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 867.2 | 132.5 | 6.55× faster |
| mean method: out | 8 × 4 × 3, float64 | 2,183.3 | 333.3 | 6.55× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,375.0 | 209.0 | 6.58× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,375.0 | 208.5 | 6.59× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,375.0 | 208.5 | 6.59× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 7,783.3 | 1,179.2 | 6.60× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 2,118.7 | 320.8 | 6.60× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,375.0 | 208.0 | 6.61× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,375.0 | 208.0 | 6.61× faster |
| Output reuse: 2D less with column and row broadcast | 3 by 35,937 × 1, float64/float64 | 259,289.1 | 39,227.4 | 6.61× faster |
| 2D less with column and row broadcast | 3 by 35,937 × 1, float64/float64 | 259,434.9 | 39,227.0 | 6.61× faster |
| Output reuse: 2D divide with column and row broadcast | 3 by 35,937 × 1, float64/float64 | 261,169.2 | 39,278.5 | 6.65× faster |
| 3D vector dot product | pre-existing rows | 364.3 | 54.7 | 6.66× faster |
| 2D divide with column and row broadcast | 3 by 35,937 × 1, float64/float64 | 261,454.6 | 39,203.7 | 6.67× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 1,230.0 | 184.2 | 6.68× faster |
| Output reuse: 2D multiply with broadcast row | 35,937 × 3, float64/float64 | 197,197.8 | 29,531.6 | 6.68× faster |
| Output reuse: remainder | 512 × 3, float64 | 8,629.2 | 1,291.5 | 6.68× faster |
| dot | 3 elements | 365.5 | 54.6 | 6.69× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,395.5 | 208.5 | 6.69× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 2,150.0 | 320.9 | 6.70× faster |
| Output reuse: nanmin across rows | 8 × 33, float64 | 1,564.4 | 233.4 | 6.70× faster |
| 2D add with broadcast row | 35,937 × 3, float64/float64 | 198,858.3 | 29,654.9 | 6.71× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 3,475.6 | 517.6 | 6.71× faster |
| Output reuse: degrees | 512 × 3, float64 | 1,713.5 | 255.0 | 6.72× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 3,474.9 | 516.7 | 6.73× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 2,537.5 | 377.1 | 6.73× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,083.0 | 458.0 | 6.73× faster |
| diagflat | 32 elements | 2,517.7 | 374.0 | 6.73× faster |
| mean | 1,024 elements | 1,564.4 | 232.3 | 6.73× faster |
| 2D vector dot product | pre-existing rows | 364.0 | 54.0 | 6.74× faster |
| 2D multiply with broadcast row | 35,937 × 3, float64/float64 | 199,077.6 | 29,519.5 | 6.74× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 820.0 | 121.1 | 6.77× faster |
| 2D subtract with column and row broadcast | 2 by 512 × 1, float64/float64 | 3,629.8 | 535.1 | 6.78× faster |
| 2D divide with broadcast row | 35,937 × 4, float64/float64 | 198,765.0 | 29,263.9 | 6.79× faster |
| Output reuse: radians | 512 × 3, float64 | 1,712.5 | 251.7 | 6.80× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,417.0 | 208.0 | 6.81× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,542.0 | 666.5 | 6.81× faster |
| 2D add with broadcast row | 512 × 4, float64/float64 | 4,151.1 | 609.0 | 6.82× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,708.0 | 250.0 | 6.83× faster |
| ones | 3 elements | 538.3 | 78.7 | 6.84× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,562.5 | 666.5 | 6.85× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 6,000.0 | 875.0 | 6.86× faster |
| Output reuse: 2D divide with broadcast row | 35,937 × 4, float64/float64 | 199,484.2 | 28,976.7 | 6.88× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,583.0 | 375.0 | 6.89× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,096.8 | 159.2 | 6.89× faster |
| Output reuse: 2D divide with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 241,124.9 | 34,976.0 | 6.89× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 5,225.0 | 756.2 | 6.91× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,875.0 | 416.0 | 6.91× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 841.5 | 121.7 | 6.91× faster |
| 2D divide with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 241,191.5 | 34,884.0 | 6.91× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,459.0 | 500.0 | 6.92× faster |
| round | 3 elements | 591.7 | 85.1 | 6.96× faster |
| linspace: dtype=bool | 512 samples | 3,370.8 | 483.3 | 6.97× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,458.0 | 209.0 | 6.98× faster |
| 2D multiply with broadcast row | 512 × 4, float64/float64 | 4,154.2 | 594.0 | 6.99× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,625.0 | 375.0 | 7.00× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,536.6 | 647.8 | 7.00× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,458.5 | 208.0 | 7.01× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 3,398.0 | 484.1 | 7.02× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 5,223.1 | 738.9 | 7.07× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,541.0 | 500.0 | 7.08× faster |
| 2D where with broadcast row | 35,937 × 3, Boolean row mask, float64 and scalar | 197,720.3 | 27,913.1 | 7.08× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 2,062.5 | 291.0 | 7.09× faster |
| Arguments: unique options | 512 elements | 20,337.5 | 2,868.7 | 7.09× faster |
| unique: return index | 8 elements | 2,585.4 | 364.5 | 7.09× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,333.0 | 187.5 | 7.11× faster |
| Arguments: take clip | 512 × 3, float64 | 4,458.3 | 625.0 | 7.13× faster |
| Output reuse: sum | 8 × 3, float64 | 1,105.7 | 154.8 | 7.14× faster |
| Output reuse: 2D divide with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,660.3 | 512.4 | 7.14× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,791.5 | 250.0 | 7.17× faster |
| Output reuse: 2D add with column and row broadcast | 512 × 1 by 4, float64/float64 | 4,365.4 | 608.7 | 7.17× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,500.0 | 209.0 | 7.18× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,500.0 | 625.0 | 7.20× faster |
| 3D vector squared length | pre-existing rows | 381.7 | 53.0 | 7.20× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,500.0 | 208.0 | 7.21× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,500.0 | 208.0 | 7.21× faster |
| Output reuse: all | 512 × 3, float64 | 4,438.2 | 614.6 | 7.22× faster |
| squared length | 3 elements | 382.8 | 53.0 | 7.22× faster |
| Output reuse: 2D add with broadcast row | 512 × 4, float64/float64 | 4,050.2 | 559.7 | 7.24× faster |
| isclose | 1,024 elements | 9,713.9 | 1,342.3 | 7.24× faster |
| fabs | 1,024 elements | 1,293.5 | 178.3 | 7.25× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 5,420.1 | 745.6 | 7.27× faster |
| 2D divide with column and row broadcast | 2 by 512 × 1, float64/float64 | 3,660.6 | 503.4 | 7.27× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 3,445.0 | 473.6 | 7.27× faster |
| 2D vector squared length | pre-existing rows | 381.1 | 52.4 | 7.28× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,042.0 | 417.0 | 7.29× faster |
| Output reuse: 2D subtract with column and row broadcast | 512 × 1 by 4, float64/float64 | 4,370.4 | 598.9 | 7.30× faster |
| Output reuse: 2D multiply with broadcast row | 512 × 4, float64/float64 | 4,053.2 | 553.6 | 7.32× faster |
| ones like | 3 elements | 716.4 | 97.7 | 7.33× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,583.0 | 625.0 | 7.33× faster |
| linspace: dtype=float64 | 8 samples | 2,558.3 | 348.0 | 7.35× faster |
| linspace: dtype=int64 | 8 samples | 2,987.5 | 404.2 | 7.39× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 5,464.8 | 739.3 | 7.39× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 399.7 | 54.0 | 7.40× faster |
| Output reuse: 2D multiply with column and row broadcast | 512 × 1 by 4, float64/float64 | 4,477.9 | 601.8 | 7.44× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,709.0 | 229.5 | 7.45× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 399.4 | 53.4 | 7.48× faster |
| allclose | 1,024 elements | 10,669.2 | 1,425.7 | 7.48× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 3,446.8 | 458.7 | 7.51× faster |
| Typed indices: take | 1,024 indices, reversed float64 vector, stepped int64 indices | 6,862.1 | 912.5 | 7.52× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 2,041.0 | 270.5 | 7.55× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,834.0 | 375.0 | 7.56× faster |
| Output reuse: amax | 8 × 3, float64 | 1,166.6 | 154.1 | 7.57× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 5,045.5 | 665.8 | 7.58× faster |
| Output reuse: 2D add with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,631.9 | 479.3 | 7.58× faster |
| Output reuse: isneginf | 512 × 3, float64 | 1,147.0 | 151.4 | 7.58× faster |
| outer | 3 elements | 1,092.1 | 144.1 | 7.58× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 5,047.5 | 665.8 | 7.58× faster |
| vector norm: ord=1, axis=0 | 8 elements | 950.0 | 125.0 | 7.60× faster |
| unique: return index | 512 elements | 13,660.5 | 1,795.9 | 7.61× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 372.4 | 48.8 | 7.63× faster |
| Arguments: sort descending | 512 × 3, float64 | 12,047.9 | 1,579.2 | 7.63× faster |
| unique: multidimensional input | 128 × 8 × 4, strided int64, all options | 171,075.5 | 22,420.0 | 7.63× faster |
| argmin | 1,024 elements | 1,302.9 | 170.7 | 7.63× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,519.9 | 589.8 | 7.66× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 563.7 | 73.4 | 7.68× faster |
| 2D subtract with column and row broadcast | 4 by 512 × 1, float64/float64 | 5,203.6 | 676.4 | 7.69× faster |
| Arguments: interp period | 8 elements | 5,341.9 | 694.0 | 7.70× faster |
| Output reuse: 2D subtract with column and row broadcast | 2 by 512 × 1, float64/float64 | 3,626.5 | 470.5 | 7.71× faster |
| Truth queries: count nonzero | 512 × 64, float64, packed, axis 0 | 33,179.4 | 4,292.2 | 7.73× faster |
| isposinf | 1,024 elements | 1,489.8 | 192.7 | 7.73× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,292.0 | 167.0 | 7.74× faster |
| Output reuse: 2D multiply with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,633.3 | 469.5 | 7.74× faster |
| 2D add with broadcast row | 512 × 2, float64/float64 | 2,734.3 | 352.4 | 7.76× faster |
| Output reuse: 2D subtract with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,632.0 | 467.9 | 7.76× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,458.0 | 187.5 | 7.78× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,208.0 | 541.0 | 7.78× faster |
| cumsum | 3 elements | 856.9 | 110.1 | 7.78× faster |
| Array protocol: contains | 1,024 int64 elements | 1,169.0 | 149.7 | 7.81× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,958.0 | 250.0 | 7.83× faster |
| Order queries: searchsorted | 4,096 float64 values, 32 × 32 queries, strided | 34,440.2 | 4,387.7 | 7.85× faster |
| Output reuse: prod | 8 × 3, float64 | 1,081.0 | 137.6 | 7.86× faster |
| Arguments: clip aliases | 8 × 3, float64 | 1,483.4 | 187.4 | 7.92× faster |
| Truth queries: count nonzero | 3 × 6 × 4, float64, stepped last axis, axis 0 | 1,665.8 | 210.1 | 7.93× faster |
| mean function: out | 8 × 4 × 3, float64 | 2,450.0 | 308.3 | 7.95× faster |
| interp | 128 × 128, strided float64 queries, 128 samples | 570,560.7 | 71,502.4 | 7.98× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,333.0 | 167.0 | 7.98× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,333.0 | 167.0 | 7.98× faster |
| 2D multiply with broadcast row | 35,937 × 4, float64/float64 | 198,695.2 | 24,876.2 | 7.99× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,833.5 | 229.5 | 7.99× faster |
| 2D add with broadcast row | 35,937 × 4, float64/float64 | 198,923.4 | 24,875.0 | 8.00× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 2,000.0 | 250.0 | 8.00× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,000.0 | 250.0 | 8.00× faster |
| Output reuse: 2D add with broadcast row | 35,937 × 4, float64/float64 | 200,369.2 | 25,031.1 | 8.00× faster |
| Output reuse: 2D multiply with broadcast row | 35,937 × 4, float64/float64 | 200,700.2 | 25,072.3 | 8.00× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,667.0 | 333.0 | 8.01× faster |
| Output reuse: round | 8 × 3, float64 | 567.0 | 70.7 | 8.02× faster |
| 2D divide with column and row broadcast | 4 by 35,937 × 1, float64/float64 | 269,645.1 | 33,548.9 | 8.04× faster |
| Output reuse: 2D divide with column and row broadcast | 4 by 35,937 × 1, float64/float64 | 269,493.0 | 33,467.3 | 8.05× faster |
| unique with inverse indices | 512 elements, float64, reversed | 11,770.5 | 1,459.0 | 8.07× faster |
| 3D vector squared distance | pre-existing rows | 621.1 | 76.9 | 8.08× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,854.0 | 229.5 | 8.08× faster |
| unique: return index, return counts, return inverse | 512 elements | 21,004.2 | 2,595.8 | 8.09× faster |
| 2D less with column and row broadcast | 2 by 35,937 × 1, float64/float64 | 224,658.8 | 27,761.8 | 8.09× faster |
| Output reuse: 2D less with column and row broadcast | 2 by 35,937 × 1, float64/float64 | 224,628.6 | 27,746.6 | 8.10× faster |
| random.uniform | 3 elements | 1,085.2 | 134.0 | 8.10× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 3,747.4 | 462.6 | 8.10× faster |
| Output reuse: amin | 8 × 3, float64 | 1,165.5 | 143.9 | 8.10× faster |
| take | 1,024 elements | 2,908.9 | 358.1 | 8.12× faster |
| linspace: dtype=bool | 8 samples | 2,743.7 | 337.5 | 8.13× faster |
| squared distance | 3 elements | 626.4 | 77.0 | 8.14× faster |
| 2D multiply with broadcast row | 512 × 2, float64/float64 | 2,734.9 | 335.9 | 8.14× faster |
| Output reuse: logical and | 512 × 3, float64 | 2,119.4 | 259.9 | 8.15× faster |
| linspace: retstep=True | 512 samples | 2,827.1 | 345.8 | 8.18× faster |
| linspace: endpoint=False | 512 samples | 2,629.2 | 320.9 | 8.19× faster |
| var | 1,024 elements | 5,157.7 | 628.0 | 8.21× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,708.5 | 208.0 | 8.21× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 2,464.6 | 300.0 | 8.22× faster |
| std | 1,024 elements | 5,428.5 | 657.9 | 8.25× faster |
| Output reuse: 2D subtract with column and row broadcast | 4 by 512 × 1, float64/float64 | 4,982.7 | 603.6 | 8.25× faster |
| 2D less with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 230,325.0 | 27,784.5 | 8.29× faster |
| Output reuse: 2D less with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 230,256.4 | 27,754.4 | 8.30× faster |
| outer | 1,024 elements | 8,633.0 | 1,039.6 | 8.30× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 1,212.5 | 145.9 | 8.31× faster |
| 2D vector squared distance | pre-existing rows | 619.8 | 74.5 | 8.32× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,125.0 | 375.0 | 8.33× faster |
| 2D divide with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,665.8 | 439.3 | 8.35× faster |
| isneginf | 3 elements | 795.6 | 95.3 | 8.35× faster |
| cumprod | 3 elements | 803.5 | 96.2 | 8.35× faster |
| Typed indices: take | 1,024 indices, transposed int64 matrix, wrap mode | 294,299.3 | 35,212.8 | 8.36× faster |
| indices | 2 × 2 | 1,520.8 | 181.7 | 8.37× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 2,827.1 | 337.5 | 8.38× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,791.0 | 333.0 | 8.38× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,500.0 | 417.0 | 8.39× faster |
| Output reuse: 2D add with broadcast row | 512 × 2, float64/float64 | 2,682.7 | 319.6 | 8.39× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,208.0 | 500.0 | 8.42× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 3,758.0 | 445.3 | 8.44× faster |
| Output reuse: fabs | 512 × 3, float64 | 1,716.1 | 202.4 | 8.48× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,417.0 | 167.0 | 8.49× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,417.0 | 167.0 | 8.49× faster |
| Arguments: index memoryview | 8 × 3, float64 | 961.1 | 112.9 | 8.51× faster |
| diagflat | 3 elements | 2,225.2 | 261.3 | 8.52× faster |
| cross | 1,024 × 3 | 15,096.0 | 1,771.7 | 8.52× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 5,508.4 | 645.8 | 8.53× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,562.5 | 417.0 | 8.54× faster |
| Output reuse: all | 8 × 3, float64 | 1,110.2 | 129.8 | 8.55× faster |
| linspace: retstep=True | 8 samples | 2,404.1 | 279.2 | 8.61× faster |
| Output reuse: 2D multiply with broadcast row | 512 × 2, float64/float64 | 2,680.9 | 311.2 | 8.61× faster |
| in-place floor divide | 1,024 elements | 1,792.0 | 208.0 | 8.61× faster |
| 2D add with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 237,214.8 | 27,375.1 | 8.67× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,250.0 | 375.0 | 8.67× faster |
| Output reuse: any | 8 × 3, float64 | 1,117.2 | 128.9 | 8.67× faster |
| linspace: endpoint=False | 8 samples | 2,206.2 | 254.2 | 8.68× faster |
| sort | 16 × 64, finite float64, strided axis 0 | 12,994.7 | 1,496.0 | 8.69× faster |
| 2D multiply with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 237,177.5 | 27,237.5 | 8.71× faster |
| Output reuse: 2D multiply with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 237,122.8 | 27,170.2 | 8.73× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,458.0 | 167.0 | 8.73× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,917.0 | 334.0 | 8.73× faster |
| Output reuse: 2D add with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 237,142.3 | 27,071.4 | 8.76× faster |
| 2D subtract with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 239,914.6 | 27,379.6 | 8.76× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,095.9 | 125.0 | 8.77× faster |
| dot | 4,096 values per vector, stepped bool vectors, first pair true | 405.0 | 46.1 | 8.78× faster |
| zeros like | 3 elements | 641.8 | 73.0 | 8.79× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 11,729.5 | 1,334.0 | 8.79× faster |
| Output reuse: 2D subtract with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 239,822.5 | 27,274.8 | 8.79× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,312.5 | 375.0 | 8.83× faster |
| 2D multiply with broadcast row | 35,937 × 2, float64/float64 | 152,207.1 | 17,205.4 | 8.85× faster |
| dot | 64 values per vector, stepped bool vectors, first pair true | 404.8 | 45.6 | 8.87× faster |
| Strided predicates: isneginf | 16 × 8, float64, transposed, column-major output | 804.8 | 90.6 | 8.88× faster |
| Truth queries: argwhere | 3 × 6 × 4, float64, reversed batches, stepped last axis | 2,119.8 | 237.5 | 8.93× faster |
| Order queries: argmin | 8 × 16 float64, reversed | 1,024.3 | 114.6 | 8.94× faster |
| interp.periodic | 3 elements | 5,293.0 | 591.1 | 8.95× faster |
| Output reuse: any | 512 × 3, float64 | 4,118.7 | 458.3 | 8.99× faster |
| Arguments: take wrap | 512 × 3, float64 | 5,602.1 | 620.9 | 9.02× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 5,856.6 | 648.8 | 9.03× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 20,104.2 | 2,210.5 | 9.10× faster |
| ptp | 3 elements | 1,354.0 | 148.3 | 9.13× faster |
| distance | 3 elements | 952.3 | 103.3 | 9.22× faster |
| 3D vector distance | pre-existing rows | 958.1 | 103.4 | 9.27× faster |
| Output reuse: logical and | 8 × 3, float64 | 882.8 | 94.9 | 9.30× faster |
| 2D divide with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 272,264.6 | 29,229.0 | 9.31× faster |
| Output reuse: nanmax | 8 × 3, float64 | 1,543.0 | 165.5 | 9.32× faster |
| Output reuse: cumprod | 8 × 12, float64, packed, axis 0 | 1,288.4 | 137.9 | 9.34× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 2,896.2 | 307.6 | 9.41× faster |
| prod | 3 elements | 855.7 | 90.7 | 9.43× faster |
| Output reuse: 2D divide with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 275,508.0 | 29,163.2 | 9.45× faster |
| Output reuse: logical xor | 8 × 3, float64 | 876.8 | 92.7 | 9.46× faster |
| Output reuse: cumsum | 8 × 12, float64, transposed, axis 0 | 1,299.3 | 136.6 | 9.51× faster |
| 2D vector distance | pre-existing rows | 953.5 | 100.2 | 9.52× faster |
| linspace | 1,024 elements | 2,962.5 | 311.0 | 9.53× faster |
| Output reuse: 2D subtract with column and row broadcast | 3 by 35,937 × 1, float64/float64 | 259,829.6 | 27,231.9 | 9.54× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,107.3 | 116.0 | 9.54× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 2,187.5 | 229.2 | 9.54× faster |
| Output reuse: isposinf | 512 × 3, float64 | 1,444.3 | 151.0 | 9.56× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 5,979.5 | 625.0 | 9.57× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,187.5 | 437.5 | 9.57× faster |
| 2D subtract with column and row broadcast | 3 by 35,937 × 1, float64/float64 | 259,971.5 | 27,141.1 | 9.58× faster |
| any | 3 elements | 1,108.3 | 115.4 | 9.60× faster |
| nansum | 1,024 elements, finite/NaN | 4,176.5 | 434.5 | 9.61× faster |
| Output reuse: nanmin | 8 × 3, float64 | 1,544.6 | 160.6 | 9.62× faster |
| Output reuse: sin | 4 × 512 × 8, stepped int64 input and float64 output | 130,880.8 | 13,602.0 | 9.62× faster |
| Output reuse: cumsum | 8 × 12, float64, reversed, flattened | 1,534.2 | 158.8 | 9.66× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,042.0 | 625.0 | 9.67× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,122.2 | 116.0 | 9.67× faster |
| vector norm: ord=3, axis=0 | 8 elements | 2,181.3 | 225.0 | 9.69× faster |
| Array method: all | 3 elements | 645.0 | 66.5 | 9.70× faster |
| Truth queries: any | 3 × 6 × 4, float64, stepped last axis, all zeros | 1,193.2 | 123.0 | 9.70× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,084.0 | 625.0 | 9.73× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,083.5 | 625.0 | 9.73× faster |
| unique: multidimensional rows | 128 × 8 × 4, strided int64, all options | 99,002.3 | 10,073.5 | 9.83× faster |
| Typed indices: take | 32 indices, transposed int64 matrix, wrap mode | 11,598.5 | 1,179.6 | 9.83× faster |
| Output reuse: take | 512 × 3, float64 | 3,837.3 | 387.6 | 9.90× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,171.7 | 117.9 | 9.94× faster |
| clip | 3 elements | 1,154.5 | 115.6 | 9.99× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,167.0 | 417.0 | 9.99× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 3,102.1 | 308.3 | 10.06× faster |
| Output reuse: take | 8 × 3, float64 | 970.6 | 96.5 | 10.06× faster |
| Arguments: sort descending | 8 × 3, float64 | 1,612.3 | 160.0 | 10.08× faster |
| Output reuse: logical or | 8 × 3, float64 | 885.0 | 87.8 | 10.08× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 1,687.5 | 167.0 | 10.10× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,333.5 | 625.0 | 10.13× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 12,537.5 | 1,225.0 | 10.23× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,416.5 | 625.0 | 10.27× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,416.5 | 625.0 | 10.27× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,437.5 | 625.0 | 10.30× faster |
| 2D divide with broadcast row | 35,937 × 2, float64/float64 | 152,237.6 | 14,699.5 | 10.36× faster |
| Output reuse: 2D divide with broadcast row | 35,937 × 2, float64/float64 | 152,127.3 | 14,614.9 | 10.41× faster |
| Truth queries: count nonzero | 8 × 12, float64, packed, axis 0 | 1,599.3 | 153.4 | 10.42× faster |
| isposinf | 3 elements | 1,039.1 | 99.5 | 10.44× faster |
| amin | 3 elements | 820.0 | 77.8 | 10.54× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 12,337.5 | 1,168.8 | 10.56× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 12,335.4 | 1,162.5 | 10.61× faster |
| amax | 3 elements | 819.7 | 75.7 | 10.83× faster |
| roll | 1,024 elements | 3,520.6 | 324.3 | 10.86× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 1,673.0 | 154.0 | 10.87× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 1,676.6 | 154.0 | 10.89× faster |
| sum | 3 elements | 856.0 | 78.5 | 10.91× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 1,642.4 | 150.0 | 10.95× faster |
| linalg.norm | 3 elements | 676.8 | 61.7 | 10.97× faster |
| 3D vector length (norm) | pre-existing rows | 677.2 | 61.7 | 10.98× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 7,197.9 | 650.0 | 11.07× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,333.5 | 209.0 | 11.17× faster |
| 2D vector length (norm) | pre-existing rows | 678.3 | 60.7 | 11.17× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,333.0 | 208.0 | 11.22× faster |
| squared length | 16,384 values, stepped bool | 5,447.9 | 485.6 | 11.22× faster |
| Strided predicates: isposinf | 16 × 8, float64, transposed, column-major output | 1,019.7 | 90.6 | 11.25× faster |
| Strided predicates: isneginf | 8 × 16, float64, fully reversed | 1,230.5 | 107.9 | 11.40× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 1,584.8 | 138.7 | 11.43× faster |
| 2D roll | 8 × 12, shifts (1, -1) | 4,760.5 | 415.3 | 11.46× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 5,854.5 | 500.0 | 11.71× faster |
| all | 3 elements | 1,058.5 | 90.1 | 11.74× faster |
| vector norm: ord=0, axis=0 | 8 elements | 1,479.1 | 125.0 | 11.83× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,022.0 | 85.8 | 11.91× faster |
| random.randint | 3 elements | 2,265.8 | 189.1 | 11.98× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 14,845.8 | 1,237.5 | 12.00× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,000.0 | 250.0 | 12.00× faster |
| interp | 1,024 elements | 4,955.3 | 408.6 | 12.13× faster |
| 2D add with broadcast row | 35,937 × 2, float64/float64 | 152,184.0 | 12,546.9 | 12.13× faster |
| Output reuse: 2D add with broadcast row | 35,937 × 2, float64/float64 | 152,062.8 | 12,489.9 | 12.17× faster |
| Output reuse: 2D multiply with broadcast row | 35,937 × 2, float64/float64 | 152,079.4 | 12,462.4 | 12.20× faster |
| mean | 3 elements | 1,377.8 | 112.3 | 12.27× faster |
| 2D tile | 2 × 3, reps (2, 2) | 1,933.1 | 154.8 | 12.49× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 5,729.0 | 458.0 | 12.51× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 5,750.0 | 458.0 | 12.55× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 5,833.0 | 458.0 | 12.74× faster |
| linalg.det | 3 × 3 | 1,399.0 | 109.8 | 12.75× faster |
| Output reuse: mean | 8 × 3, float64 | 1,986.9 | 155.8 | 12.75× faster |
| any | 1,024 elements | 1,487.5 | 116.4 | 12.78× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,209.0 | 250.0 | 12.84× faster |
| determinant | 3 × 3 | 1,411.7 | 109.7 | 12.86× faster |
| Output reuse: 2D divide with column and row broadcast | 2 by 35,937 × 1, float64/float64 | 212,684.8 | 16,276.0 | 13.07× faster |
| 2D divide with column and row broadcast | 2 by 35,937 × 1, float64/float64 | 212,715.1 | 16,220.0 | 13.11× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,213.7 | 168.3 | 13.15× faster |
| Output reuse: isneginf | 8 × 3, float64 | 750.2 | 56.9 | 13.19× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,084.0 | 458.0 | 13.28× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,240.7 | 168.3 | 13.31× faster |
| Output reuse: clip | 8 × 3, float64 | 1,157.9 | 86.9 | 13.33× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,333.0 | 250.0 | 13.33× faster |
| Output reuse: ptp | 8 × 3, float64 | 1,745.5 | 130.7 | 13.35× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,125.0 | 458.0 | 13.37× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,125.0 | 458.0 | 13.37× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,145.5 | 458.5 | 13.40× faster |
| sum | 128 values, packed bool | 1,219.8 | 90.6 | 13.46× faster |
| sum | 16,384 values, packed bool | 4,711.0 | 348.4 | 13.52× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 30,979.2 | 2,285.4 | 13.55× faster |
| Strided predicates: isposinf | 8 × 16, float64, fully reversed | 1,464.4 | 108.0 | 13.56× faster |
| unique: return counts | 8 elements | 4,366.7 | 320.8 | 13.61× faster |
| argwhere | 3 elements | 1,264.5 | 92.0 | 13.75× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 31,541.6 | 2,260.5 | 13.95× faster |
| tile | 3 elements | 1,628.5 | 116.6 | 13.97× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 1,862.5 | 133.3 | 13.97× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,500.0 | 250.0 | 14.00× faster |
| unique: return index, return counts, return inverse | 8 elements | 7,537.5 | 535.4 | 14.08× faster |
| Output reuse: nansum along axis 1 | 8 × 33, float64, finite/NaN | 2,664.2 | 188.3 | 14.15× faster |
| linspace | 3 elements | 2,266.1 | 160.1 | 14.16× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 5,312.5 | 375.0 | 14.17× faster |
| Output reuse: cumprod | 512 × 32, float64, packed, axis 0 | 59,371.6 | 4,183.2 | 14.19× faster |
| 2D subtract with column and row broadcast | 4 by 35,937 × 1, float64/float64 | 267,630.4 | 18,724.1 | 14.29× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,000.0 | 208.0 | 14.42× faster |
| Strided predicates: isfinite | 4 × 32 × 32, int64, reversed batches, stepped last axis | 2,026.4 | 140.4 | 14.43× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 2,114.3 | 146.5 | 14.43× faster |
| normalize | 3 elements | 1,082.7 | 74.9 | 14.45× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,458.5 | 375.0 | 14.56× faster |
| 2D multiply with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 270,355.1 | 18,472.6 | 14.64× faster |
| Output reuse: 2D subtract with column and row broadcast | 4 by 35,937 × 1, float64/float64 | 270,696.8 | 18,494.8 | 14.64× faster |
| 3D vector normalization | pre-existing rows | 1,102.3 | 74.9 | 14.71× faster |
| 2D add with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 273,654.7 | 18,589.7 | 14.72× faster |
| 2D subtract with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 273,640.7 | 18,570.1 | 14.74× faster |
| Output reuse: 2D subtract with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 270,267.6 | 18,320.9 | 14.75× faster |
| Output reuse: 2D add with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 270,438.9 | 18,328.6 | 14.75× faster |
| roll | 3 elements | 3,295.5 | 222.8 | 14.79× faster |
| Output reuse: 2D multiply with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 270,278.5 | 18,244.3 | 14.81× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 33,948.0 | 2,289.5 | 14.83× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 27,281.2 | 1,833.4 | 14.88× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,125.0 | 209.0 | 14.95× faster |
| 2D vector normalization | pre-existing rows | 1,103.5 | 73.1 | 15.10× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 34,289.6 | 2,262.5 | 15.16× faster |
| mean method: out | 512 × 4 × 3, float64 | 27,947.9 | 1,837.5 | 15.21× faster |
| Strided predicates: contains | 4 × 8 × 4, float64, absent value, reversed batches, stepped last axis | 1,408.9 | 91.1 | 15.46× faster |
| Output reuse: nansum | 8 × 3, float64 | 2,475.0 | 158.9 | 15.58× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,250.0 | 208.0 | 15.62× faster |
| mean function: out | 512 × 4 × 3, float64 | 28,414.6 | 1,808.3 | 15.71× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 28,491.7 | 1,808.3 | 15.76× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 2,318.7 | 146.8 | 15.79× faster |
| linspace: array endpoints, axis=1 | 8 samples | 6,725.0 | 425.0 | 15.82× faster |
| Output reuse: var | 8 × 3, float64 | 4,927.4 | 306.8 | 16.06× faster |
| Arguments: unique equal nan | 8 elements | 4,259.6 | 264.3 | 16.12× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 6,764.6 | 419.6 | 16.12× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,416.5 | 334.0 | 16.22× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,417.0 | 209.0 | 16.35× faster |
| Arguments: unique options | 8 elements | 7,363.4 | 448.0 | 16.44× faster |
| Output reuse: ptp | 512 × 3, float64 | 12,701.6 | 769.8 | 16.50× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 27,793.4 | 1,668.5 | 16.66× faster |
| unique with inverse indices | 8 elements, int64, reversed | 4,875.0 | 292.0 | 16.69× faster |
| random.seed | seed value | 1,520.1 | 90.6 | 16.77× faster |
| nanmin | 3 elements, finite/NaN | 1,537.2 | 91.2 | 16.85× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,645.5 | 333.5 | 16.93× faster |
| sum method: out | 512 × 4 × 3, float64 | 26,666.7 | 1,570.9 | 16.98× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,666.5 | 333.5 | 16.99× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 26,737.5 | 1,562.5 | 17.11× faster |
| 2D add with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 213,966.4 | 12,501.7 | 17.12× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 5,000.0 | 292.0 | 17.12× faster |
| nanmax | 3 elements, finite/NaN | 1,540.3 | 89.2 | 17.27× faster |
| Output reuse: std | 8 × 3, float64 | 5,204.8 | 300.5 | 17.32× faster |
| sum function: out | 512 × 4 × 3, float64 | 26,952.1 | 1,548.0 | 17.41× faster |
| Output reuse: isposinf | 8 × 3, float64 | 988.1 | 56.6 | 17.47× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 27,527.1 | 1,537.5 | 17.90× faster |
| Output reuse: 2D divide with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 214,975.6 | 11,972.2 | 17.96× faster |
| 2D divide with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 215,000.9 | 11,916.1 | 18.04× faster |
| Arguments: var ddof | 8 × 3, float64 | 5,102.1 | 281.7 | 18.11× faster |
| allclose | 16 × 16, strided float64, broadcast column | 11,290.7 | 618.9 | 18.24× faster |
| unique with inverse indices | 8 elements, float64, reversed | 5,458.5 | 292.0 | 18.69× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 5,521.0 | 292.0 | 18.91× faster |
| Arguments: var correction | 8 × 3, float64 | 5,057.8 | 266.0 | 19.01× faster |
| Array protocol: contains | 3 int64 elements | 974.9 | 50.8 | 19.21× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 2,879.2 | 147.1 | 19.57× faster |
| linspace: array endpoints, axis=1 | 512 samples | 13,685.4 | 675.0 | 20.27× faster |
| isclose | 16 × 16, strided float64, broadcast column | 10,300.1 | 505.4 | 20.38× faster |
| Arguments: var dtype | 8 × 3, float64 | 4,980.4 | 239.2 | 20.82× faster |
| unique: return counts | 512 elements | 7,483.3 | 354.2 | 21.13× faster |
| Arguments: std ddof | 8 × 3, float64 | 5,437.5 | 255.8 | 21.25× faster |
| 2D multiply with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 213,998.2 | 9,985.6 | 21.43× faster |
| 2D subtract with column and row broadcast | 2 by 35,937 × 1, float64/float64 | 212,097.4 | 9,869.3 | 21.49× faster |
| 2D subtract with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 213,991.1 | 9,937.2 | 21.53× faster |
| Output reuse: 2D subtract with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 213,910.9 | 9,917.9 | 21.57× faster |
| Output reuse: 2D add with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 213,955.2 | 9,889.6 | 21.63× faster |
| Output reuse: 2D multiply with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 213,977.2 | 9,875.6 | 21.67× faster |
| Output reuse: 2D subtract with column and row broadcast | 2 by 35,937 × 1, float64/float64 | 212,078.4 | 9,787.7 | 21.67× faster |
| Arguments: std correction | 8 × 3, float64 | 5,343.4 | 241.9 | 22.09× faster |
| Arguments: std dtype | 8 × 3, float64 | 5,315.3 | 239.1 | 22.23× faster |
| Output reuse: logical or | 512 × 3, float64 | 2,285.6 | 102.4 | 22.32× faster |
| unique | 3 elements | 3,625.0 | 158.4 | 22.88× faster |
| nansum | 3 elements, finite/NaN | 2,151.5 | 93.1 | 23.10× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 3,510.7 | 146.2 | 24.02× faster |
| 2D logical or with broadcast output | 512 × 3, float64/float64, contiguous | 4,056.2 | 161.9 | 25.05× faster |
| Typed indices: take | 32 indices, reversed float64 vector, stepped int64 indices | 4,164.8 | 157.1 | 26.51× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 171,987.5 | 6,302.1 | 27.29× faster |
| unique | 1,024 elements | 13,578.8 | 492.0 | 27.60× faster |
| Typed indices: take | 32 indices, reversed float64 vector, Boolean indices | 4,160.8 | 146.4 | 28.43× faster |
| sort | 1,024 elements, non-monotonic, repeated | 37,960.1 | 1,324.5 | 28.66× faster |
| isclose | 16 × 16, strided int64, broadcast column | 10,483.4 | 362.2 | 28.94× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 17,835.5 | 591.7 | 30.14× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 15,567.0 | 507.5 | 30.67× faster |
| unique: axis=0, return index | 8 × 2 | 12,791.7 | 416.7 | 30.70× faster |
| unique: axis=0, return counts | 512 × 2 | 126,262.5 | 3,908.3 | 32.31× faster |
| unique: axis=0, return counts | 8 × 2 | 14,525.0 | 431.2 | 33.68× faster |
| Typed indices: take | 1,024 indices, 65,536-element reversed float64 vector | 28,084.1 | 830.5 | 33.82× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 141,331.3 | 4,093.8 | 34.52× faster |
| std | 3 elements | 4,698.6 | 127.0 | 37.00× faster |
| isclose | 3 elements | 7,455.0 | 193.9 | 38.46× faster |
| unique: axis=0, return index | 512 × 2 | 133,658.3 | 3,393.8 | 39.38× faster |
| unique: multidimensional rows | 8 × 8 × 4, strided int64, all options | 59,837.7 | 1,391.1 | 43.01× faster |
| var | 3 elements | 4,395.8 | 94.9 | 46.32× faster |
| allclose | 3 elements | 8,380.9 | 124.1 | 67.55× faster |
| 3D vector cross product | pre-existing rows | 9,449.1 | 79.2 | 119.30× faster |
| cross | 3 elements | 9,494.5 | 79.5 | 119.49× faster |
| Array protocol: repr | 3 int64 elements | 9,981.9 | 80.8 | 123.47× faster |
| Typed indices: take | 32 indices, 65,536-element reversed float64 vector | 25,390.9 | 134.2 | 189.25× faster |
| coplanar | 4 points | 11,832.6 | 49.8 | 237.64× faster |
| coplanar | 1,024 points | 700,453.6 | 1,082.0 | 647.38× faster |
| get vector math | Python setting | — | 42.8 | — |
| set vector math | Python setting | — | 41.6 | — |
| vector math | Python setting | — | 749.5 | — |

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
