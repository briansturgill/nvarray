# nvarray common-path full benchmark (x86_64, linux)

**Run started** 2026-12-16 17:36 MST on **george2**

**4250 benchmark measurements** · **2125 NumPy comparisons**

nvarray faster than NumPy: **1983/2125**
Median nvarray vs NumPy: **2.61× faster** · Average nvarray vs NumPy: **4.54× faster**

This build selects portable kernels and leaves compiler auto-vectorization enabled.

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| Order queries: argmax **NumPy wins** | 256 × 128 float64, axis 1 | 11,977.3 | 68,368.7 | 5.71× slower |
| Strided predicates: isnan **NumPy wins** | 128 × 256, float64, transposed, column-major output | 9,447.3 | 39,220.8 | 4.15× slower |
| Strided predicates: isfinite **NumPy wins** | 128 × 256, float64, transposed, column-major output | 10,027.7 | 39,608.1 | 3.95× slower |
| Strided predicates: isinf **NumPy wins** | 128 × 256, float64, transposed, column-major output | 9,922.4 | 38,557.9 | 3.89× slower |
| Column-major output: floor **NumPy wins** | 128 × 256, float64, transposed | 11,228.6 | 42,910.2 | 3.82× slower |
| ceil **NumPy wins** | 1,024 elements | 579.9 | 1,900.5 | 3.28× slower |
| floor **NumPy wins** | 1,024 elements | 598.6 | 1,917.5 | 3.20× slower |
| rint **NumPy wins** | 1,024 elements | 664.7 | 1,951.0 | 2.94× slower |
| Order queries: argmin **NumPy wins** | 256 × 128 float64, reversed | 22,287.9 | 64,855.8 | 2.91× slower |
| trunc **NumPy wins** | 1,024 elements | 676.6 | 1,961.3 | 2.90× slower |
| Strided predicates: signbit **NumPy wins** | 128 × 256, float64, transposed, column-major output | 9,505.5 | 25,159.1 | 2.65× slower |
| Strided predicates: signbit **NumPy wins** | 256 × 128, float64, fully reversed | 9,506.3 | 25,139.2 | 2.64× slower |
| Column-major output: logical xor **NumPy wins** | 128 × 256, float64, transposed | 37,438.3 | 97,606.8 | 2.61× slower |
| Column-major output: not equal **NumPy wins** | 128 × 256, float64, transposed | 9,447.7 | 21,146.5 | 2.24× slower |
| Column-major output: equal **NumPy wins** | 128 × 256, float64, transposed | 9,451.8 | 20,981.9 | 2.22× slower |
| Column-major output: divide **NumPy wins** | 128 × 256, float64, transposed | 19,552.6 | 41,233.5 | 2.11× slower |
| logical xor **NumPy wins** | 1,024 elements | 1,588.8 | 3,192.2 | 2.01× slower |
| Arguments: fmin zero out **NumPy wins** | 512 × 3, float64 | 1,376.7 | 2,760.3 | 2.01× slower |
| Column-major output: less **NumPy wins** | 128 × 256, float64, transposed | 9,511.4 | 18,950.6 | 1.99× slower |
| Column-major output: greater **NumPy wins** | 128 × 256, float64, transposed | 9,442.9 | 18,794.0 | 1.99× slower |
| Arguments: fmax zero out **NumPy wins** | 512 × 3, float64 | 1,379.0 | 2,728.2 | 1.98× slower |
| Column-major output: divide **NumPy wins** | 16 × 8, float64, transposed | 526.6 | 1,029.7 | 1.96× slower |
| Order queries: searchsorted **NumPy wins** | 4,096 int64 values, 32 × 32 queries, strided | 15,131.9 | 29,382.7 | 1.94× slower |
| Column-major output: greater equal **NumPy wins** | 128 × 256, float64, transposed | 9,434.8 | 17,671.0 | 1.87× slower |
| Column-major output: less equal **NumPy wins** | 128 × 256, float64, transposed | 9,479.7 | 17,695.3 | 1.87× slower |
| Output reuse: rint **NumPy wins** | 512 × 3, float64 | 737.1 | 1,342.8 | 1.82× slower |
| Column-major output: logical xor **NumPy wins** | 16 × 8, float64, transposed | 614.8 | 1,065.8 | 1.73× slower |
| divide **NumPy wins** | 1,024 elements | 934.7 | 1,576.8 | 1.69× slower |
| true divide **NumPy wins** | 1,024 elements | 937.3 | 1,575.0 | 1.68× slower |
| Output reuse: logical xor **NumPy wins** | 512 × 3, float64 | 1,959.4 | 3,245.5 | 1.66× slower |
| Output reuse: not equal **NumPy wins** | 512 × 3, float64 | 818.9 | 1,348.5 | 1.65× slower |
| Strided predicates: isposinf **NumPy wins** | 128 × 256, float64, transposed, column-major output | 23,337.3 | 38,331.4 | 1.64× slower |
| Strided predicates: isneginf **NumPy wins** | 128 × 256, float64, transposed, column-major output | 21,707.7 | 34,780.5 | 1.60× slower |
| right shift **NumPy wins** | 1,024 elements | 747.3 | 1,164.9 | 1.56× slower |
| Arguments: round decimals **NumPy wins** | 512 × 3, float64 | 3,824.3 | 5,954.3 | 1.56× slower |
| Column-major output: logical and **NumPy wins** | 128 × 256, float64, transposed | 37,403.4 | 57,916.0 | 1.55× slower |
| Column-major output: logical or **NumPy wins** | 128 × 256, float64, transposed | 37,448.0 | 57,371.0 | 1.53× slower |
| Output reuse: trunc **NumPy wins** | 512 × 3, float64 | 764.2 | 1,144.7 | 1.50× slower |
| Column-major output: floor **NumPy wins** | 16 × 8, float64, transposed | 476.1 | 693.8 | 1.46× slower |
| in-place left shift **NumPy wins** | 1,024 elements | 1,155.5 | 1,676.5 | 1.45× slower |
| 2D amin reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,211.0 | 6,082.5 | 1.44× slower |
| Column-major output: logical or **NumPy wins** | 16 × 8, float64, transposed | 626.5 | 893.7 | 1.43× slower |
| Output reuse: equal **NumPy wins** | 512 × 3, float64 | 811.0 | 1,156.6 | 1.43× slower |
| Column-major output: logical not **NumPy wins** | 128 × 256, float64, transposed | 22,772.2 | 32,119.0 | 1.41× slower |
| 2D amax reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,332.0 | 6,071.5 | 1.40× slower |
| operator.right shift **NumPy wins** | 1,024 elements | 825.2 | 1,156.5 | 1.40× slower |
| 2D amin reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,378.5 | 6,110.5 | 1.40× slower |
| 2D amax reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,414.5 | 6,134.0 | 1.39× slower |
| Column-major output: logical and **NumPy wins** | 16 × 8, float64, transposed | 626.3 | 864.9 | 1.38× slower |
| Output reuse: floor **NumPy wins** | 512 × 3, float64 | 761.7 | 1,049.4 | 1.38× slower |
| not equal **NumPy wins** | 1,024 elements | 534.3 | 733.7 | 1.37× slower |
| Column-major output: square **NumPy wins** | 16 × 8, float64, transposed | 468.5 | 622.6 | 1.33× slower |
| round **NumPy wins** | 1,024 elements | 1,251.9 | 1,661.6 | 1.33× slower |
| Output reuse: ceil **NumPy wins** | 512 × 3, float64 | 765.1 | 1,014.2 | 1.33× slower |
| equal **NumPy wins** | 1,024 elements | 556.9 | 731.7 | 1.31× slower |
| isnan **NumPy wins** | 1,024 elements | 574.8 | 751.4 | 1.31× slower |
| around **NumPy wins** | 1,024 elements | 1,308.9 | 1,697.6 | 1.30× slower |
| around.decimals **NumPy wins** | 1,024 elements | 3,533.5 | 4,526.7 | 1.28× slower |
| Output reuse: clip **NumPy wins** | 512 × 3, float64 | 2,526.8 | 3,222.5 | 1.28× slower |
| greater **NumPy wins** | 1,024 elements | 538.3 | 679.2 | 1.26× slower |
| 2D amin reduction **NumPy wins** | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,871.0 | 6,144.5 | 1.26× slower |
| Output reuse: divmod **NumPy wins** | 512 × 3, float64 | 14,821.0 | 18,675.4 | 1.26× slower |
| less **NumPy wins** | 1,024 elements | 538.2 | 677.3 | 1.26× slower |
| 2D amax reduction **NumPy wins** | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,895.5 | 6,120.0 | 1.25× slower |
| fmin **NumPy wins** | 1,024 elements | 748.8 | 933.7 | 1.25× slower |
| 2D amin reduction **NumPy wins** | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,004.5 | 6,214.5 | 1.24× slower |
| round.decimals **NumPy wins** | 1,024 elements | 3,622.5 | 4,496.0 | 1.24× slower |
| less equal **NumPy wins** | 1,024 elements | 535.9 | 655.8 | 1.22× slower |
| logical or **NumPy wins** | 1,024 elements | 1,588.7 | 1,937.9 | 1.22× slower |
| 2D reflected right shift **NumPy wins** | 48 × 64 int64, contiguous, scalar 17 | 2,294.5 | 2,793.5 | 1.22× slower |
| argmax **NumPy wins** | 1,024 elements | 1,157.7 | 1,406.3 | 1.21× slower |
| Output reuse: remainder **NumPy wins** | 512 × 3, float64 | 12,115.6 | 14,680.6 | 1.21× slower |
| Strided predicates: isnan **NumPy wins** | 4 × 32 × 32, float64, reversed batches, stepped last axis | 3,234.3 | 3,901.2 | 1.21× slower |
| logical and **NumPy wins** | 1,024 elements | 1,585.7 | 1,909.0 | 1.20× slower |
| Output reuse: floor divide **NumPy wins** | 512 × 3, float64 | 13,625.0 | 16,353.6 | 1.20× slower |
| 2D amax reduction **NumPy wins** | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,143.5 | 6,142.0 | 1.19× slower |
| Output reuse: sign **NumPy wins** | 512 × 3, float64 | 1,621.5 | 1,924.3 | 1.19× slower |
| greater equal **NumPy wins** | 1,024 elements | 551.8 | 654.6 | 1.19× slower |
| isfinite **NumPy wins** | 1,024 elements | 612.4 | 726.1 | 1.19× slower |
| Column-major output: sqrt **NumPy wins** | 128 × 256, float64, transposed | 25,264.2 | 29,739.0 | 1.18× slower |
| fmin.different **NumPy wins** | 1,024 elements | 763.7 | 892.0 | 1.17× slower |
| Output reuse: right shift **NumPy wins** | 512 × 3, int64 | 1,208.1 | 1,406.9 | 1.16× slower |
| Column-major output: invert **NumPy wins** | 16 × 8, int64, transposed | 458.1 | 533.0 | 1.16× slower |
| isinf **NumPy wins** | 1,024 elements | 599.1 | 697.0 | 1.16× slower |
| Output reuse: greater **NumPy wins** | 512 × 3, float64 | 812.1 | 944.5 | 1.16× slower |
| Output reuse: less **NumPy wins** | 512 × 3, float64 | 821.2 | 942.0 | 1.15× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 18,403.5 | 21,106.0 | 1.15× slower |
| 2D mod with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 16,696.0 | 19,123.0 | 1.15× slower |
| Column-major output: negative **NumPy wins** | 16 × 8, float64, transposed | 469.2 | 536.4 | 1.14× slower |
| left shift **NumPy wins** | 1,024 elements | 699.7 | 795.8 | 1.14× slower |
| operator.left shift **NumPy wins** | 1,024 elements | 698.3 | 793.9 | 1.14× slower |
| integer equal **NumPy wins** | 1,024 elements, int64 | 578.3 | 654.5 | 1.13× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 19,002.5 | 21,485.0 | 1.13× slower |
| Output reuse: greater equal **NumPy wins** | 512 × 3, float64 | 815.6 | 916.9 | 1.12× slower |
| 2D remainder with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 16,916.5 | 18,997.5 | 1.12× slower |
| 2D remainder with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 16,921.0 | 18,925.0 | 1.12× slower |
| 2D mod with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 16,897.0 | 18,894.5 | 1.12× slower |
| Column-major output: absolute **NumPy wins** | 16 × 8, float64, transposed | 474.3 | 529.2 | 1.12× slower |
| Column-major output: invert **NumPy wins** | 128 × 256, int64, transposed | 9,775.4 | 10,868.8 | 1.11× slower |
| fmax **NumPy wins** | 1,024 elements | 831.6 | 923.6 | 1.11× slower |
| Output reuse: logical not **NumPy wins** | 512 × 3, float64 | 1,501.9 | 1,660.9 | 1.11× slower |
| 2D power with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 25,821.5 | 28,423.0 | 1.10× slower |
| unique **NumPy wins** | 1,024 elements | 10,104.1 | 11,080.6 | 1.10× slower |
| integer not equal **NumPy wins** | 1,024 elements, int64 | 603.3 | 655.0 | 1.09× slower |
| 2D power with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 26,038.0 | 28,166.0 | 1.08× slower |
| sign **NumPy wins** | 1,024 elements | 1,190.2 | 1,278.8 | 1.07× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 19,581.5 | 20,959.5 | 1.07× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 82.9 | 88.4 | 1.07× slower |
| 2D power with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 26,928.0 | 28,710.5 | 1.07× slower |
| sum method: dtype=bool **NumPy wins** | 512 × 4 × 3, float64 | 64,132.1 | 67,873.9 | 1.06× slower |
| sum function: dtype=bool **NumPy wins** | 512 × 4 × 3, float64 | 64,212.7 | 67,769.7 | 1.06× slower |
| asarray **NumPy wins** | 3 elements | 83.0 | 87.4 | 1.05× slower |
| integer operator.equal **NumPy wins** | 1,024 elements, int64 | 699.5 | 735.4 | 1.05× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 83.0 | 87.2 | 1.05× slower |
| asarray **NumPy wins** | 1,024 elements | 82.9 | 87.0 | 1.05× slower |
| Output reuse: nanmax along axis 0 **NumPy wins** | 512 × 64, float64, finite/NaN | 32,370.0 | 33,924.9 | 1.05× slower |
| Column-major output: sqrt **NumPy wins** | 16 × 8, float64, transposed | 521.1 | 544.4 | 1.04× slower |
| 2D mod with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 17,736.0 | 18,454.0 | 1.04× slower |
| 2D power with broadcast output **NumPy wins** | 512 × 3, int64/float64, reversed inputs, strided output | 27,369.0 | 28,382.5 | 1.04× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, int64/float64, reversed inputs, strided output | 19,653.5 | 20,357.0 | 1.04× slower |
| 2D sqrt finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 2,704.8 | 2,799.4 | 1.03× slower |
| Column-major output: add **NumPy wins** | 128 × 256, int64, transposed | 13,816.2 | 14,289.6 | 1.03× slower |
| 2D reflected left shift **NumPy wins** | 48 × 64 int64, contiguous, scalar 17 | 2,048.0 | 2,115.0 | 1.03× slower |
| remainder **NumPy wins** | 1,024 elements | 8,045.5 | 8,307.5 | 1.03× slower |
| 2D remainder with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 17,803.0 | 18,380.5 | 1.03× slower |
| Column-major output: bitwise and **NumPy wins** | 128 × 256, int64, transposed | 13,805.8 | 14,248.0 | 1.03× slower |
| Column-major output: bitwise or **NumPy wins** | 128 × 256, int64, transposed | 13,746.5 | 14,152.6 | 1.03× slower |
| maximum **NumPy wins** | 1,024 elements | 652.3 | 669.4 | 1.03× slower |
| integer operator.not equal **NumPy wins** | 1,024 elements, int64 | 632.0 | 647.9 | 1.03× slower |
| logical not **NumPy wins** | 1,024 elements | 1,080.5 | 1,103.0 | 1.02× slower |
| Column-major output: negative **NumPy wins** | 128 × 256, float64, transposed | 10,711.9 | 10,931.7 | 1.02× slower |
| integer absolute **NumPy wins** | 1,024 elements, int64 | 619.2 | 631.8 | 1.02× slower |
| Column-major output: bitwise xor **NumPy wins** | 128 × 256, int64, transposed | 13,870.0 | 14,079.9 | 1.02× slower |
| Column-major output: absolute **NumPy wins** | 128 × 256, float64, transposed | 10,660.4 | 10,766.8 | 1.01× slower |
| integer operator.absolute **NumPy wins** | 1,024 elements, int64 | 616.1 | 621.6 | 1.01× slower |
| integer abs **NumPy wins** | 1,024 elements, int64 | 627.2 | 632.3 | 1.01× slower |
| integer less **NumPy wins** | 1,024 elements, int64 | 651.1 | 654.7 | 1.01× slower |
| integer greater **NumPy wins** | 1,024 elements, int64 | 652.2 | 655.1 | 1.00× slower |
| tan **NumPy wins** | 1,024 elements | 8,120.5 | 8,133.8 | 1.00× slower |
| minimum **NumPy wins** | 1,024 elements | 659.8 | 660.5 | 1.00× slower |
| integer less equal **NumPy wins** | 1,024 elements, int64 | 654.7 | 655.3 | 1.00× slower |
| 2D sin finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 19,616.5 | 19,619.0 | 1.00× slower |
| integer greater equal | 1,024 elements, int64 | 655.5 | 654.2 | 1.00× faster |
| Array protocol: len | 1,024 int64 elements | 47.6 | 47.5 | 1.00× faster |
| Array protocol: len | 3 int64 elements | 47.0 | 46.9 | 1.00× faster |
| Output reuse: arctan | 512 × 3, float64 | 8,897.4 | 8,875.3 | 1.00× faster |
| Column-major output: square | 128 × 256, float64, transposed | 10,710.3 | 10,676.1 | 1.00× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 18,259.5 | 18,167.0 | 1.01× faster |
| Output reuse: sinh | 512 × 3, float64 | 21,066.9 | 20,912.7 | 1.01× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 40,777.0 | 40,461.0 | 1.01× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 26,496.0 | 26,214.3 | 1.01× faster |
| mod | 1,024 elements | 8,379.4 | 8,289.7 | 1.01× faster |
| vecdot | 1,024 elements | 813.2 | 803.8 | 1.01× faster |
| Output reuse: sin | 512 × 3, float64 | 10,357.0 | 10,236.7 | 1.01× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 18,241.0 | 18,022.5 | 1.01× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 17,172.5 | 16,930.0 | 1.01× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 41,211.0 | 40,456.0 | 1.02× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 50,071.0 | 49,123.5 | 1.02× faster |
| sinh | 1,024 elements | 13,946.7 | 13,672.9 | 1.02× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 17,673.5 | 17,316.0 | 1.02× faster |
| arcsinh | 1,024 elements | 17,049.1 | 16,697.8 | 1.02× faster |
| Output reuse: log1p | 512 × 3, float64 | 12,809.4 | 12,529.6 | 1.02× faster |
| sin | 1,024 elements | 6,788.3 | 6,637.6 | 1.02× faster |
| Output reuse: expm1 | 512 × 3, float64 | 11,575.1 | 11,304.5 | 1.02× faster |
| Output reuse: log | 512 × 3, float64 | 8,862.5 | 8,640.7 | 1.03× faster |
| pow | 1,024 elements | 16,710.9 | 16,281.8 | 1.03× faster |
| divmod | 1,024 elements | 10,181.8 | 9,916.9 | 1.03× faster |
| power | 1,024 elements | 16,705.3 | 16,262.1 | 1.03× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 50,445.0 | 49,063.5 | 1.03× faster |
| Output reuse: left shift | 512 × 3, int64 | 1,116.5 | 1,085.8 | 1.03× faster |
| Output reuse: round | 512 × 3, float64 | 1,394.0 | 1,352.4 | 1.03× faster |
| Output reuse: arccos | 512 × 3, float64 | 9,565.9 | 9,276.6 | 1.03× faster |
| Output reuse: power | 512 × 3, float64 | 25,077.5 | 24,306.2 | 1.03× faster |
| Output reuse: tan | 512 × 3, float64 | 11,089.8 | 10,725.6 | 1.03× faster |
| arctan | 1,024 elements | 6,248.1 | 6,035.2 | 1.04× faster |
| expm1 | 1,024 elements | 7,491.4 | 7,236.0 | 1.04× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 21,565.5 | 20,825.0 | 1.04× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 70,374.3 | 67,893.4 | 1.04× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 21,557.0 | 20,793.0 | 1.04× faster |
| Strided predicates: isfinite | 128 × 256, float64, transposed, row-major output | 41,611.3 | 40,126.7 | 1.04× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 17,614.0 | 16,972.0 | 1.04× faster |
| log | 1,024 elements | 6,106.1 | 5,883.3 | 1.04× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 25,262.0 | 24,333.0 | 1.04× faster |
| floor divide | 1,024 elements | 8,988.3 | 8,656.9 | 1.04× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 21,855.0 | 21,033.0 | 1.04× faster |
| Output reuse: nanmin along axis 0 | 512 × 64, float64, finite/NaN | 31,774.6 | 30,536.3 | 1.04× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 1,803.5 | 1,733.0 | 1.04× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 63,431.3 | 60,937.4 | 1.04× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 17,962.5 | 17,227.0 | 1.04× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 19,846.0 | 19,019.0 | 1.04× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 25,039.5 | 23,989.5 | 1.04× faster |
| integer operator.less | 1,024 elements, int64 | 677.4 | 646.8 | 1.05× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 71,113.5 | 67,897.5 | 1.05× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 21,952.0 | 20,954.0 | 1.05× faster |
| log1p | 1,024 elements | 8,407.6 | 8,020.7 | 1.05× faster |
| Output reuse: sqrt | 512 × 3, float64 | 1,588.1 | 1,514.3 | 1.05× faster |
| integer operator.greater | 1,024 elements, int64 | 677.3 | 645.7 | 1.05× faster |
| Arguments: clip bounds | 512 × 3, float64 | 2,636.8 | 2,510.0 | 1.05× faster |
| arctan2 | 1,024 elements | 16,800.9 | 15,971.9 | 1.05× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 945.5 | 896.0 | 1.06× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 21,066.0 | 19,947.0 | 1.06× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,588.5 | 1,504.0 | 1.06× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 3,072.6 | 2,908.4 | 1.06× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,377.5 | 5,083.5 | 1.06× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 22,657.1 | 21,365.1 | 1.06× faster |
| integer operator.greater equal | 1,024 elements, int64 | 684.6 | 645.4 | 1.06× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 18,930.0 | 17,822.5 | 1.06× faster |
| Output reuse: log2 | 512 × 3, float64 | 10,816.5 | 10,172.0 | 1.06× faster |
| arccos | 1,024 elements | 6,330.9 | 5,951.8 | 1.06× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 18,521.0 | 17,402.0 | 1.06× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,465.0 | 5,134.5 | 1.06× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 27,777.0 | 26,044.5 | 1.07× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 18,662.0 | 17,462.0 | 1.07× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 1,078.5 | 1,009.0 | 1.07× faster |
| Output reuse: less equal | 512 × 3, float64 | 809.8 | 757.6 | 1.07× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 895.0 | 834.5 | 1.07× faster |
| Output reuse: log10 | 512 × 3, float64 | 13,675.7 | 12,750.7 | 1.07× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,362.5 | 4,999.5 | 1.07× faster |
| normalize | 1,024 elements | 2,657.2 | 2,476.4 | 1.07× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 18,936.5 | 17,633.5 | 1.07× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 21,488.5 | 19,991.5 | 1.07× faster |
| Output reuse: arcsin | 512 × 3, float64 | 9,235.1 | 8,569.9 | 1.08× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1,202.0 | 1,112.0 | 1.08× faster |
| log2 | 1,024 elements | 7,455.2 | 6,893.9 | 1.08× faster |
| Strided predicates: contains | 4 × 32 × 32, float64, absent value, reversed batches, stepped last axis | 4,978.0 | 4,586.0 | 1.09× faster |
| log10 | 1,024 elements | 9,385.8 | 8,644.6 | 1.09× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 856.0 | 786.5 | 1.09× faster |
| in-place mod | 1,024 elements | 9,007.5 | 8,265.5 | 1.09× faster |
| Array method: tobytes | 1,024 elements | 221.2 | 202.9 | 1.09× faster |
| integer remainder | 1,024 elements, int64 | 8,342.7 | 7,643.3 | 1.09× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 70,327.6 | 64,430.1 | 1.09× faster |
| Output reuse: logical and | 512 × 3, float64 | 3,567.3 | 3,265.0 | 1.09× faster |
| integer mod | 1,024 elements, int64 | 8,341.0 | 7,634.1 | 1.09× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 3,826.0 | 3,501.5 | 1.09× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 20,971.5 | 19,168.0 | 1.09× faster |
| sin out | 512 elements | 4,010.1 | 3,664.9 | 1.09× faster |
| arcsin | 1,024 elements | 6,214.7 | 5,677.3 | 1.09× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,494.0 | 5,015.5 | 1.10× faster |
| Array method: tolist | 1,024 elements | 13,917.0 | 12,696.2 | 1.10× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 17,649.5 | 16,054.3 | 1.10× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 28,527.5 | 25,917.0 | 1.10× faster |
| integer operator.less equal | 1,024 elements, int64 | 937.4 | 851.5 | 1.10× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 980.5 | 890.5 | 1.10× faster |
| in-place right shift | 1,024 elements | 1,296.5 | 1,176.0 | 1.10× faster |
| remainder | 3 elements | 388.8 | 351.3 | 1.11× faster |
| Output reuse: cos | 512 × 3, float64 | 10,684.6 | 9,649.5 | 1.11× faster |
| Column-major output: multiply | 16 × 8, float64, transposed | 501.8 | 453.1 | 1.11× faster |
| linalg.norm | 1,024 elements | 1,144.8 | 1,033.5 | 1.11× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 782.1 | 705.9 | 1.11× faster |
| Arguments: asarray copy | 8 × 3, float64 | 136.5 | 123.2 | 1.11× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 898.5 | 810.0 | 1.11× faster |
| integer operator.remainder | 1,024 elements, int64 | 8,470.1 | 7,634.1 | 1.11× faster |
| power | 3 elements | 410.7 | 370.1 | 1.11× faster |
| cos | 1,024 elements | 7,574.0 | 6,821.1 | 1.11× faster |
| Array method: tolist | 3 elements | 125.2 | 112.7 | 1.11× faster |
| Column-major output: subtract | 16 × 8, float64, transposed | 500.7 | 450.7 | 1.11× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 21,433.0 | 19,254.0 | 1.11× faster |
| pow | 3 elements | 410.4 | 368.6 | 1.11× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 3,587.5 | 3,222.0 | 1.11× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 3,892.5 | 3,493.5 | 1.11× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 139.8 | 125.0 | 1.12× faster |
| Arguments: asarray copy | 512 × 3, float64 | 136.6 | 122.0 | 1.12× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 847.5 | 755.0 | 1.12× faster |
| Arguments: array copy | 8 × 3, float64 | 139.0 | 123.3 | 1.13× faster |
| Array method: transpose | 3 elements | 234.1 | 206.4 | 1.13× faster |
| Typed indices: repeat | 1,024 indices, int64 vector, strided int64 counts | 3,639.7 | 3,200.8 | 1.14× faster |
| mod | 3 elements | 388.8 | 341.5 | 1.14× faster |
| Array protocol: reversed | 3 int64 elements | 283.7 | 248.0 | 1.14× faster |
| Arguments: array copy | 512 × 3, float64 | 139.5 | 121.9 | 1.14× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 16,951.5 | 14,801.5 | 1.15× faster |
| Output reuse: exp | 512 × 3, float64 | 8,640.4 | 7,540.7 | 1.15× faster |
| Column-major output: add | 16 × 8, float64, transposed | 505.4 | 440.5 | 1.15× faster |
| sqrt | 1,024 elements | 1,144.7 | 997.7 | 1.15× faster |
| Arguments: clip aliases | 512 × 3, float64 | 3,058.3 | 2,657.2 | 1.15× faster |
| sqrt out | 512 elements | 787.7 | 681.6 | 1.16× faster |
| Output reuse: sinh | 8 × 3, float64 | 719.8 | 620.3 | 1.16× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 4,033.0 | 3,475.5 | 1.16× faster |
| Array method: transpose | 1,024 elements | 236.7 | 203.5 | 1.16× faster |
| trunc | 3 elements | 372.8 | 320.5 | 1.16× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,705.0 | 3,169.5 | 1.17× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 6,012.0 | 5,130.0 | 1.17× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 17,434.0 | 14,852.5 | 1.17× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,784.0 | 3,222.5 | 1.17× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,733.0 | 1,475.0 | 1.17× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 4,116.0 | 3,501.5 | 1.18× faster |
| Array method: reshape | 1,024 elements | 206.2 | 175.1 | 1.18× faster |
| Output reuse: arctan | 8 × 3, float64 | 510.4 | 433.4 | 1.18× faster |
| Output reuse: signbit | 512 × 3, float64 | 595.2 | 502.6 | 1.18× faster |
| exp | 1,024 elements | 6,074.7 | 5,127.3 | 1.18× faster |
| Array method: astype | 1,024 elements | 766.4 | 645.9 | 1.19× faster |
| Output reuse: expm1 | 8 × 3, float64 | 553.1 | 465.0 | 1.19× faster |
| Output reuse: log1p | 8 × 3, float64 | 572.2 | 480.4 | 1.19× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 4,347.0 | 3,643.0 | 1.19× faster |
| Output reuse: log10 | 8 × 3, float64 | 593.1 | 497.0 | 1.19× faster |
| bincount | 1,024 elements | 1,290.1 | 1,079.8 | 1.19× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 3,705.0 | 3,098.5 | 1.20× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 4,197.0 | 3,503.0 | 1.20× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 4,157.0 | 3,466.0 | 1.20× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 6,008.0 | 5,008.0 | 1.20× faster |
| Array method: tolist.rows | 3 × 3 float64 | 183.8 | 153.2 | 1.20× faster |
| operator.divmod | 1,024 elements | 10,143.0 | 8,423.2 | 1.20× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,957.0 | 3,286.0 | 1.20× faster |
| Array method: tobytes | 3 elements | 107.5 | 88.8 | 1.21× faster |
| integer divmod | 1,024 elements, int64 | 10,206.5 | 8,401.0 | 1.21× faster |
| Output reuse: arcsin | 8 × 3, float64 | 530.6 | 435.0 | 1.22× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 8,246.0 | 6,755.0 | 1.22× faster |
| integer minimum | 1,024 elements, int64 | 699.8 | 572.8 | 1.22× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 2,166.0 | 1,767.0 | 1.23× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,860.5 | 3,143.0 | 1.23× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 929.5 | 753.5 | 1.23× faster |
| in-place power | 1,024 elements | 817.0 | 659.5 | 1.24× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 972.5 | 782.5 | 1.24× faster |
| Output reuse: trunc | 8 × 3, float64 | 392.7 | 315.8 | 1.24× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 1,392.3 | 1,119.3 | 1.24× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 3,931.0 | 3,159.0 | 1.24× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,352.0 | 5,103.5 | 1.24× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 8,272.5 | 6,644.0 | 1.25× faster |
| bitwise and | 1,024 elements | 677.1 | 542.8 | 1.25× faster |
| floor divide | 3 elements | 390.9 | 313.3 | 1.25× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 65,834.2 | 52,690.9 | 1.25× faster |
| integer maximum | 1,024 elements, int64 | 738.3 | 590.2 | 1.25× faster |
| Output reuse: log2 | 8 × 3, float64 | 552.0 | 439.2 | 1.26× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,518.0 | 5,177.5 | 1.26× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 2,205.9 | 1,748.8 | 1.26× faster |
| Output reuse: log | 8 × 3, float64 | 533.2 | 420.8 | 1.27× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,363.0 | 5,021.0 | 1.27× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,957.0 | 1,544.0 | 1.27× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,704.0 | 4,479.5 | 1.27× faster |
| Arguments: astype dtype | 512 × 3, float64 | 1,062.0 | 833.5 | 1.27× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 12,600.7 | 9,873.3 | 1.28× faster |
| Column-major output: multiply | 128 × 256, float64, transposed | 19,774.1 | 15,476.7 | 1.28× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,996.0 | 3,126.0 | 1.28× faster |
| square | 3 elements | 370.5 | 289.8 | 1.28× faster |
| Column-major output: subtract | 128 × 256, float64, transposed | 19,757.7 | 15,434.1 | 1.28× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,951.0 | 3,084.5 | 1.28× faster |
| count nonzero | 1,024 elements | 781.4 | 610.0 | 1.28× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 58,879.8 | 45,888.2 | 1.28× faster |
| vector norm: ord=3, axis=0 | 512 elements | 12,552.9 | 9,748.2 | 1.29× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 684.8 | 531.4 | 1.29× faster |
| Output reuse: exp | 8 × 3, float64 | 521.3 | 404.2 | 1.29× faster |
| integer multiply | 1,024 elements, int64 | 714.0 | 552.5 | 1.29× faster |
| Output reuse: square | 8 × 3, float64 | 383.8 | 295.5 | 1.30× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,889.0 | 2,222.0 | 1.30× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 911.0 | 697.5 | 1.31× faster |
| signbit | 1,024 elements | 544.6 | 416.7 | 1.31× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 4,124.0 | 3,148.5 | 1.31× faster |
| Arguments: astype copy | 8 × 3, float64 | 157.0 | 119.6 | 1.31× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,645.5 | 5,048.5 | 1.32× faster |
| Column-major output: add | 128 × 256, float64, transposed | 20,396.3 | 15,467.7 | 1.32× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 1,059.5 | 802.5 | 1.32× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 1,251.2 | 946.8 | 1.32× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,851.5 | 2,152.5 | 1.32× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,648.5 | 3,508.5 | 1.32× faster |
| clip | 1,024 elements | 2,298.0 | 1,730.8 | 1.33× faster |
| Array method: reshape | 3 elements | 206.3 | 154.3 | 1.34× faster |
| Arguments: astype copy | 512 × 3, float64 | 157.8 | 118.0 | 1.34× faster |
| Column-major output: not equal | 16 × 8, float64, transposed | 489.2 | 365.7 | 1.34× faster |
| Strided predicates: isnan | 4 × 8 × 4, float64, reversed batches, stepped last axis | 814.0 | 608.1 | 1.34× faster |
| Arguments: bincount weights | 512 elements | 1,007.3 | 752.3 | 1.34× faster |
| Output reuse: fmax | 512 × 3, float64 | 1,391.1 | 1,034.9 | 1.34× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 8,202.0 | 6,064.0 | 1.35× faster |
| Output reuse: nanmin across rows | 512 × 64, float64 | 63,002.1 | 46,536.4 | 1.35× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 8,676.0 | 6,360.0 | 1.36× faster |
| negative | 1,024 elements | 534.3 | 390.9 | 1.37× faster |
| Output reuse: maximum | 512 × 3, float64 | 1,387.7 | 1,014.9 | 1.37× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,881.5 | 4,300.5 | 1.37× faster |
| Output reuse: divide | 512 × 3, float64 | 1,444.8 | 1,055.1 | 1.37× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 8,280.0 | 6,045.0 | 1.37× faster |
| multiply | 1,024 elements | 686.8 | 500.3 | 1.37× faster |
| Truth queries: any | 8 × 32 × 32, float64, stepped last axis, all zeros | 8,378.5 | 6,087.2 | 1.38× faster |
| Column-major output: logical not | 16 × 8, float64, transposed | 528.0 | 383.5 | 1.38× faster |
| Array method: ravel | 3 elements | 138.6 | 100.2 | 1.38× faster |
| Output reuse: fmin | 512 × 3, float64 | 1,389.6 | 1,004.6 | 1.38× faster |
| Array method: ravel | 1,024 elements | 138.5 | 100.0 | 1.39× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 8,899.0 | 6,423.5 | 1.39× faster |
| Column-major output: greater equal | 16 × 8, float64, transposed | 491.8 | 354.5 | 1.39× faster |
| Column-major output: less equal | 16 × 8, float64, transposed | 489.7 | 352.8 | 1.39× faster |
| Array method: prod | 1,024 elements | 1,742.3 | 1,254.0 | 1.39× faster |
| Output reuse: hypot | 512 × 3, float64 | 12,522.9 | 9,005.6 | 1.39× faster |
| Output reuse: minimum | 512 × 3, float64 | 1,387.7 | 997.6 | 1.39× faster |
| Column-major output: less | 16 × 8, float64, transposed | 492.5 | 353.5 | 1.39× faster |
| Column-major output: equal | 16 × 8, float64, transposed | 509.9 | 365.7 | 1.39× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,289.0 | 922.5 | 1.40× faster |
| Output reuse: square | 512 × 3, float64 | 789.6 | 563.9 | 1.40× faster |
| Output reuse: isnan | 512 × 3, float64 | 634.6 | 453.2 | 1.40× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 3,857.5 | 2,747.0 | 1.40× faster |
| integer subtract | 1,024 elements, int64 | 606.9 | 430.8 | 1.41× faster |
| Column-major output: greater | 16 × 8, float64, transposed | 499.2 | 354.2 | 1.41× faster |
| hypot | 1,024 elements | 9,111.1 | 6,461.6 | 1.41× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,483.5 | 1,050.5 | 1.41× faster |
| Output reuse: nanmax across rows | 512 × 64, float64 | 63,123.5 | 44,687.4 | 1.41× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 4,999.0 | 3,538.0 | 1.41× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,967.5 | 2,807.0 | 1.41× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,193.0 | 843.5 | 1.41× faster |
| Typed indices: unravel index | 1,024 indices, strided int64 matrix, C order | 27,588.9 | 19,479.6 | 1.42× faster |
| integer operator.multiply | 1,024 elements, int64 | 771.1 | 543.2 | 1.42× faster |
| Output reuse: divmod | 8 × 3, float64 | 1,314.6 | 924.0 | 1.42× faster |
| Order queries: searchsorted | 4,096 float64 values, 32 × 32 queries, strided | 57,190.9 | 40,193.9 | 1.42× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,601.5 | 1,121.5 | 1.43× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 21,186.0 | 14,834.0 | 1.43× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 20,343.5 | 14,205.5 | 1.43× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 21,731.5 | 15,172.5 | 1.43× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 1,075.2 | 748.5 | 1.44× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 22,004.0 | 15,311.0 | 1.44× faster |
| Array method: min | 1,024 elements | 746.0 | 518.9 | 1.44× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 3,603.5 | 2,495.5 | 1.44× faster |
| add | 1,024 elements | 682.2 | 471.4 | 1.45× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,091.0 | 3,509.5 | 1.45× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,596.5 | 3,167.0 | 1.45× faster |
| float64 | scalar 1,024 | 132.1 | 90.9 | 1.45× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 21,550.5 | 14,823.0 | 1.45× faster |
| Output reuse: isinf | 512 × 3, float64 | 660.3 | 453.1 | 1.46× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,880.5 | 1,973.0 | 1.46× faster |
| float64 | scalar 3 | 132.3 | 90.6 | 1.46× faster |
| Output reuse: abs | 512 × 3, float64 | 779.6 | 533.4 | 1.46× faster |
| Array method: max | 1,024 elements | 766.2 | 524.1 | 1.46× faster |
| Strided predicates: signbit | 4 × 32 × 32, int64, reversed batches, stepped last axis | 3,528.4 | 2,410.8 | 1.46× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,748.0 | 3,231.0 | 1.47× faster |
| Output reuse: floor divide | 8 × 3, float64 | 840.1 | 570.1 | 1.47× faster |
| subtract | 1,024 elements | 705.6 | 478.8 | 1.47× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,105.5 | 2,101.5 | 1.48× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,092.0 | 2,756.0 | 1.48× faster |
| Output reuse: multiply | 512 × 3, float64 | 996.4 | 670.9 | 1.49× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 22,050.5 | 14,816.0 | 1.49× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 21,932.0 | 14,689.0 | 1.49× faster |
| Output reuse: cumprod | 512 × 32, float64, packed, axis 0 | 57,332.5 | 38,289.9 | 1.50× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,374.0 | 917.5 | 1.50× faster |
| iterable | 3 elements | 127.8 | 85.3 | 1.50× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 17,581.0 | 11,730.0 | 1.50× faster |
| iterable | 1,024 elements | 127.1 | 84.8 | 1.50× faster |
| Typed indices: unravel index | 32 indices, strided int64 matrix, C order | 1,734.5 | 1,155.0 | 1.50× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 674.7 | 448.6 | 1.50× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 17,694.5 | 11,754.0 | 1.51× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,702.0 | 3,120.5 | 1.51× faster |
| 2D repeat, axis 0 | 48 × 64, count 2 | 2,245.2 | 1,489.5 | 1.51× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 21,427.5 | 14,210.5 | 1.51× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 18,595.0 | 12,311.5 | 1.51× faster |
| take | 1,024 elements | 2,278.7 | 1,507.4 | 1.51× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,281.5 | 847.5 | 1.51× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,758.0 | 3,140.5 | 1.52× faster |
| in-place floor divide | 1,024 elements | 1,920.5 | 1,266.0 | 1.52× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 26,296.0 | 17,279.5 | 1.52× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,278.5 | 839.5 | 1.52× faster |
| Column-major output: bitwise and | 16 × 8, int64, transposed | 502.4 | 328.8 | 1.53× faster |
| square | 1,024 elements | 684.4 | 447.5 | 1.53× faster |
| integer true divide | 1,024 elements, int64 | 2,377.0 | 1,550.2 | 1.53× faster |
| Output reuse: isfinite | 512 × 3, float64 | 694.8 | 452.4 | 1.54× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 818.4 | 532.7 | 1.54× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,904.0 | 2,538.5 | 1.54× faster |
| Output reuse: power | 8 × 3, float64 | 1,033.3 | 671.0 | 1.54× faster |
| Array protocol: unpickle | 1,024 int64 elements | 3,316.5 | 2,151.0 | 1.54× faster |
| Column-major output: add | 16 × 8, int64, transposed | 496.5 | 322.0 | 1.54× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,187.0 | 2,063.5 | 1.54× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 378.1 | 244.8 | 1.54× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 18,837.0 | 12,191.5 | 1.55× faster |
| argmin | 1,024 elements | 1,157.0 | 747.1 | 1.55× faster |
| Output reuse: remainder | 8 × 3, float64 | 810.2 | 523.1 | 1.55× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 2,472.1 | 1,595.7 | 1.55× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 18,700.5 | 12,052.0 | 1.55× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 4,692.5 | 3,023.5 | 1.55× faster |
| Arguments: stack axis | 512 × 3, float64 | 5,367.1 | 3,455.7 | 1.55× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 19,293.0 | 12,409.5 | 1.55× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,990.0 | 1,921.5 | 1.56× faster |
| integer divide | 1,024 elements, int64 | 2,415.3 | 1,548.9 | 1.56× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,910.0 | 2,505.0 | 1.56× faster |
| Output reuse: invert | 512 × 3, int64 | 655.5 | 419.6 | 1.56× faster |
| abs | 1,024 elements | 590.4 | 377.9 | 1.56× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 19,482.0 | 12,439.5 | 1.57× faster |
| integer floor divide | 1,024 elements, int64 | 8,342.4 | 5,291.1 | 1.58× faster |
| Arguments: empty like shape | 8 × 3, float64 | 388.7 | 245.6 | 1.58× faster |
| nvarray | 3 elements | 169.1 | 106.4 | 1.59× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 8,254.5 | 5,184.0 | 1.59× faster |
| Typed indices: take | 1,024 indices, reversed float64 vector, stepped int64 indices | 7,641.5 | 4,796.0 | 1.59× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 18,867.0 | 11,834.0 | 1.59× faster |
| Output reuse: vecdot | 512 × 3, float64 | 4,749.7 | 2,971.1 | 1.60× faster |
| operator.floordiv | 1,024 elements | 8,474.0 | 5,288.9 | 1.60× faster |
| Column-major output: bitwise xor | 16 × 8, int64, transposed | 493.5 | 307.9 | 1.60× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,234.0 | 769.0 | 1.60× faster |
| Column-major output: bitwise or | 16 × 8, int64, transposed | 497.4 | 309.9 | 1.61× faster |
| integer operator.true divide | 1,024 elements, int64 | 2,469.2 | 1,537.1 | 1.61× faster |
| interp.periodic | 1,024 elements | 38,359.3 | 23,705.2 | 1.62× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 4,785.5 | 2,955.5 | 1.62× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 1,061.1 | 652.0 | 1.63× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 8,481.0 | 5,198.5 | 1.63× faster |
| Output reuse: negative | 512 × 3, float64 | 783.8 | 479.5 | 1.63× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 2,194.8 | 1,335.6 | 1.64× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 1,085.6 | 658.8 | 1.65× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,278.0 | 775.0 | 1.65× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 23,822.5 | 14,433.5 | 1.65× faster |
| Output reuse: tan | 8 × 3, float64 | 548.5 | 332.3 | 1.65× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 24,876.5 | 15,067.0 | 1.65× faster |
| empty | 3 elements | 167.2 | 101.2 | 1.65× faster |
| zeros | 3 elements | 168.9 | 102.2 | 1.65× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,379.0 | 832.0 | 1.66× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 7,812.0 | 4,701.5 | 1.66× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 8,001.0 | 4,805.5 | 1.66× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 5,181.8 | 3,111.9 | 1.67× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,321.5 | 793.5 | 1.67× faster |
| Arguments: round decimals | 8 × 3, float64 | 2,135.7 | 1,280.4 | 1.67× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 1,538.0 | 920.0 | 1.67× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 24,333.0 | 14,534.0 | 1.67× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 6,126.5 | 3,654.0 | 1.68× faster |
| integer operator.subtract | 1,024 elements, int64 | 705.1 | 420.3 | 1.68× faster |
| integer add | 1,024 elements, int64 | 633.2 | 376.6 | 1.68× faster |
| integer operator.add | 1,024 elements, int64 | 731.2 | 433.9 | 1.69× faster |
| array equal | 1,024 elements | 1,649.5 | 977.0 | 1.69× faster |
| Output reuse: add | 512 × 3, float64 | 987.7 | 582.2 | 1.70× faster |
| Output reuse: cumsum | 512 × 32, float64, transposed, axis 0 | 62,699.5 | 36,943.5 | 1.70× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 25,599.5 | 15,060.5 | 1.70× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,628.0 | 2,722.0 | 1.70× faster |
| empty | 1,024 elements | 198.5 | 116.7 | 1.70× faster |
| ndim | 3 elements | 180.2 | 105.9 | 1.70× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,401.5 | 821.0 | 1.71× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,332.5 | 780.5 | 1.71× faster |
| ndim | 1,024 elements | 179.7 | 105.1 | 1.71× faster |
| nvarray | 1,024 elements | 286.6 | 167.4 | 1.71× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,757.5 | 2,778.5 | 1.71× faster |
| integer negative | 1,024 elements, int64 | 572.1 | 333.8 | 1.71× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 18,840.0 | 10,938.5 | 1.72× faster |
| Output reuse: subtract | 512 × 3, float64 | 993.2 | 575.8 | 1.72× faster |
| bitwise or | 1,024 elements | 678.5 | 393.1 | 1.73× faster |
| Array protocol: unpickle | 3 int64 elements | 2,775.4 | 1,605.2 | 1.73× faster |
| array | 3 elements | 318.7 | 184.2 | 1.73× faster |
| Output reuse: sin | 8 × 3, float64 | 543.9 | 314.3 | 1.73× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,604.0 | 925.0 | 1.73× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 23,144.5 | 13,338.0 | 1.74× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,422.5 | 816.5 | 1.74× faster |
| Arguments: tobytes order | 512 × 3, float64 | 899.4 | 515.9 | 1.74× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 22,438.0 | 12,868.0 | 1.74× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 6,423.0 | 3,683.5 | 1.74× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 22,297.0 | 12,785.0 | 1.74× faster |
| frombuffer.writable | 3 elements | 236.3 | 135.3 | 1.75× faster |
| Array method: all | 1,024 elements | 1,218.5 | 697.3 | 1.75× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 1,624.5 | 929.5 | 1.75× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,540.5 | 3,168.5 | 1.75× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,579.5 | 2,046.0 | 1.75× faster |
| random.rand | 1,024 elements | 6,242.0 | 3,560.0 | 1.75× faster |
| Output reuse: cos | 8 × 3, float64 | 524.7 | 298.7 | 1.76× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 984.2 | 558.7 | 1.76× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 18,248.0 | 10,352.0 | 1.76× faster |
| array equiv | 1,024 elements | 1,925.5 | 1,092.3 | 1.76× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 3,630.5 | 2,057.5 | 1.76× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,582.5 | 3,163.0 | 1.76× faster |
| zeros | 1,024 elements | 321.1 | 181.9 | 1.77× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,639.0 | 928.0 | 1.77× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 1,507.8 | 853.2 | 1.77× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 18,161.5 | 10,271.5 | 1.77× faster |
| Output reuse: arccos | 8 × 3, float64 | 531.2 | 300.4 | 1.77× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 5,129.5 | 2,900.0 | 1.77× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,369.5 | 774.0 | 1.77× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,851.0 | 2,739.0 | 1.77× faster |
| bitwise invert | 1,024 elements | 547.4 | 308.6 | 1.77× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 19,153.0 | 10,773.5 | 1.78× faster |
| Arguments: stack dtype | 512 × 3, float64 | 3,746.8 | 2,103.6 | 1.78× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,448.0 | 3,616.0 | 1.78× faster |
| subtract | 3 elements | 368.0 | 206.2 | 1.78× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,358.0 | 760.5 | 1.79× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 4,640.0 | 2,596.5 | 1.79× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 24,101.0 | 13,471.5 | 1.79× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,674.0 | 2,607.0 | 1.79× faster |
| add | 3 elements | 369.2 | 205.6 | 1.80× faster |
| arctan2 | 3 elements | 400.2 | 222.7 | 1.80× faster |
| invert | 1,024 elements | 554.1 | 308.2 | 1.80× faster |
| integer operator.negative | 1,024 elements, int64 | 575.7 | 320.1 | 1.80× faster |
| empty like | 3 elements | 278.7 | 154.8 | 1.80× faster |
| fabs | 3 elements | 361.8 | 200.7 | 1.80× faster |
| multiply | 3 elements | 369.0 | 204.6 | 1.80× faster |
| bitwise not | 1,024 elements | 557.2 | 308.1 | 1.81× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,751.5 | 2,073.5 | 1.81× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,511.0 | 3,598.0 | 1.81× faster |
| Arguments: empty like shape | 512 × 3, float64 | 442.8 | 244.6 | 1.81× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,901.0 | 1,048.5 | 1.81× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,286.5 | 709.0 | 1.81× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 8,917.5 | 4,912.5 | 1.82× faster |
| frombuffer.writable | 1,024 elements | 245.8 | 135.3 | 1.82× faster |
| Output reuse: degrees | 8 × 3, float64 | 397.5 | 218.8 | 1.82× faster |
| fmin | 3 elements | 426.8 | 234.6 | 1.82× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,388.5 | 762.0 | 1.82× faster |
| size | 3 elements | 219.4 | 120.4 | 1.82× faster |
| fromiter | 3 elements | 530.1 | 290.9 | 1.82× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,914.0 | 1,050.0 | 1.82× faster |
| size | 1,024 elements | 219.9 | 120.5 | 1.82× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,153.5 | 1,726.5 | 1.83× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 5,365.5 | 2,935.5 | 1.83× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 8,409.0 | 4,593.5 | 1.83× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 8,391.5 | 4,573.0 | 1.84× faster |
| arcsinh | 3 elements | 402.7 | 219.4 | 1.84× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 9,102.5 | 4,952.0 | 1.84× faster |
| bitwise xor | 1,024 elements | 676.6 | 366.8 | 1.84× faster |
| sinh | 3 elements | 396.5 | 214.9 | 1.85× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,639.0 | 2,508.5 | 1.85× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,419.0 | 766.5 | 1.85× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 2,253.0 | 1,217.0 | 1.85× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 4,354.5 | 2,349.5 | 1.85× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 671.0 | 361.5 | 1.86× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,244.5 | 2,280.5 | 1.86× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,753.0 | 939.0 | 1.87× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 4,419.0 | 2,361.5 | 1.87× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,732.5 | 2,527.5 | 1.87× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,414.0 | 754.5 | 1.87× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,483.0 | 791.0 | 1.87× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 21,714.5 | 11,582.0 | 1.87× faster |
| signbit | 3 elements | 363.1 | 193.5 | 1.88× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,200.0 | 1,704.5 | 1.88× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,488.5 | 791.5 | 1.88× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,239.0 | 658.5 | 1.88× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,960.0 | 2,635.0 | 1.88× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,316.0 | 697.0 | 1.89× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 4,148.0 | 2,195.5 | 1.89× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 4,419.0 | 2,335.0 | 1.89× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 3,964.6 | 2,094.3 | 1.89× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 4,439.5 | 2,344.0 | 1.89× faster |
| integer operator.invert | 1,024 elements, int64 | 560.5 | 295.9 | 1.89× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 3,832.0 | 2,020.0 | 1.90× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,264.5 | 1,717.5 | 1.90× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 5,903.5 | 3,104.5 | 1.90× faster |
| fmax | 3 elements | 448.6 | 235.9 | 1.90× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 20,944.0 | 10,998.5 | 1.90× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 3,786.0 | 1,986.0 | 1.91× faster |
| sin | 3 elements | 341.3 | 179.0 | 1.91× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 576.5 | 1.91× faster |
| logical xor | 3 elements | 369.8 | 193.8 | 1.91× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,030.5 | 540.0 | 1.91× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,440.0 | 754.0 | 1.91× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 673.5 | 352.5 | 1.91× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,278.5 | 2,238.0 | 1.91× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 3,882.0 | 2,030.0 | 1.91× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,946.0 | 3,101.5 | 1.92× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 6,769.5 | 3,526.5 | 1.92× faster |
| Arguments: fromiter count | 8 Python integers | 703.3 | 365.6 | 1.92× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 3,823.5 | 1,986.0 | 1.93× faster |
| Array protocol: pickle | 1,024 int64 elements | 4,682.6 | 2,429.8 | 1.93× faster |
| log10 | 3 elements | 383.7 | 198.8 | 1.93× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 6,803.0 | 3,520.0 | 1.93× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,088.5 | 3,149.0 | 1.93× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,216.5 | 629.0 | 1.93× faster |
| log1p | 3 elements | 381.3 | 197.1 | 1.93× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,083.5 | 3,144.5 | 1.93× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,028.0 | 2,596.0 | 1.94× faster |
| absolute | 1,024 elements | 594.8 | 307.1 | 1.94× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,456.5 | 752.0 | 1.94× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 3,318.6 | 1,708.0 | 1.94× faster |
| squeeze | 1 × 16 × 64 | 283.8 | 146.0 | 1.94× faster |
| operator.xor | 1,024 elements | 687.7 | 353.1 | 1.95× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 5,456.5 | 2,801.5 | 1.95× faster |
| sin out | 8 elements | 428.3 | 219.8 | 1.95× faster |
| log | 3 elements | 384.7 | 196.8 | 1.95× faster |
| column stack | 1,024 elements | 2,657.8 | 1,359.2 | 1.96× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 491.9 | 251.1 | 1.96× faster |
| log2 | 3 elements | 378.0 | 192.8 | 1.96× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 26,242.8 | 13,384.1 | 1.96× faster |
| expm1 | 3 elements | 377.3 | 192.4 | 1.96× faster |
| Array method: copy | 3 elements | 241.5 | 123.1 | 1.96× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 21,650.0 | 11,034.5 | 1.96× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,056.0 | 537.5 | 1.96× faster |
| logical or | 3 elements | 373.7 | 190.0 | 1.97× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,065.5 | 1,558.0 | 1.97× faster |
| Arguments: interp period | 512 elements | 16,261.7 | 8,264.5 | 1.97× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,800.0 | 2,945.5 | 1.97× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,544.0 | 784.0 | 1.97× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 4,316.0 | 2,191.0 | 1.97× faster |
| fmin.different | 3 elements | 388.4 | 196.8 | 1.97× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,740.5 | 2,908.0 | 1.97× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 26,703.5 | 13,519.0 | 1.98× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,287.0 | 2,672.0 | 1.98× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 2,251.0 | 1,137.5 | 1.98× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,194.0 | 2,624.5 | 1.98× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,222.5 | 2,638.5 | 1.98× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 7,361.0 | 3,715.5 | 1.98× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 680.0 | 343.0 | 1.98× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 22,833.5 | 11,502.0 | 1.99× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 7,246.5 | 3,646.0 | 1.99× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,907.5 | 1,462.5 | 1.99× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 27,104.0 | 13,621.8 | 1.99× faster |
| true divide | 3 elements | 356.5 | 179.0 | 1.99× faster |
| divide | 3 elements | 356.9 | 179.2 | 1.99× faster |
| cumprod | 1,024 elements | 5,164.4 | 2,590.4 | 1.99× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 3,215.0 | 1,612.0 | 1.99× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,128.0 | 1,566.5 | 2.00× faster |
| Array method: flatten | 3 elements | 246.6 | 123.3 | 2.00× faster |
| prod | 1,024 elements | 2,385.1 | 1,191.9 | 2.00× faster |
| radians | 3 elements | 325.9 | 162.8 | 2.00× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 4,655.5 | 2,325.0 | 2.00× faster |
| deg2rad | 3 elements | 326.3 | 162.9 | 2.00× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 441.7 | 220.4 | 2.00× faster |
| Output reuse: radians | 8 × 3, float64 | 403.9 | 201.1 | 2.01× faster |
| Output reuse: concatenate | 8 × 3, float64 | 764.6 | 380.3 | 2.01× faster |
| arcsin | 3 elements | 374.9 | 186.4 | 2.01× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,027.5 | 2,002.0 | 2.01× faster |
| isnan | 3 elements | 381.0 | 189.3 | 2.01× faster |
| isfinite | 3 elements | 381.1 | 189.2 | 2.01× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 6,891.0 | 3,419.0 | 2.02× faster |
| Truth queries: count nonzero | 8 × 32 × 32, float64, stepped last axis, axis 0 | 14,431.8 | 7,158.8 | 2.02× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 417.5 | 207.0 | 2.02× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,051.0 | 2,008.5 | 2.02× faster |
| 2D tile | 48 × 64, reps (2, 3) | 8,916.3 | 4,420.0 | 2.02× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,194.0 | 1,583.0 | 2.02× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 21,084.5 | 10,448.0 | 2.02× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 522.6 | 258.9 | 2.02× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 743.1 | 367.9 | 2.02× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 4,633.0 | 2,292.0 | 2.02× faster |
| Truth queries: count nonzero | 512 × 64, float64, packed, axis 0 | 35,335.8 | 17,473.9 | 2.02× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 740.2 | 365.1 | 2.03× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 4,999.5 | 2,465.5 | 2.03× faster |
| exp | 3 elements | 374.6 | 184.4 | 2.03× faster |
| 2D vector subtraction | pre-existing rows | 395.6 | 194.4 | 2.03× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,572.0 | 772.0 | 2.04× faster |
| arctan | 3 elements | 375.1 | 184.1 | 2.04× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,149.0 | 563.0 | 2.04× faster |
| Output reuse: argmin | 512 × 3, float64 | 4,019.0 | 1,968.0 | 2.04× faster |
| 3D vector subtraction | pre-existing rows | 395.8 | 193.8 | 2.04× faster |
| Output reuse: floor | 8 × 3, float64 | 386.0 | 188.9 | 2.04× faster |
| concatenate | 1,024 elements | 1,117.1 | 546.6 | 2.04× faster |
| 2D vector addition | pre-existing rows | 398.6 | 195.0 | 2.04× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,785.0 | 872.0 | 2.05× faster |
| Output reuse: divide | 8 × 3, float64 | 626.0 | 305.5 | 2.05× faster |
| 3D vector addition | pre-existing rows | 399.2 | 194.8 | 2.05× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 754.4 | 368.1 | 2.05× faster |
| 2D vector component-wise multiplication | pre-existing rows | 398.6 | 194.4 | 2.05× faster |
| 3D vector component-wise multiplication | pre-existing rows | 399.2 | 194.3 | 2.05× faster |
| Strided predicates: isfinite | 16 × 8, float64, transposed, row-major output | 826.9 | 402.0 | 2.06× faster |
| Truth queries: nonzero | 3 × 6 × 4, float64, reversed batches, stepped last axis | 1,296.1 | 629.7 | 2.06× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 5,500.0 | 2,671.5 | 2.06× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 22,748.5 | 11,030.0 | 2.06× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,062.5 | 1,482.5 | 2.07× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,181.0 | 1,539.0 | 2.07× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,094.5 | 529.5 | 2.07× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,039.0 | 1,470.0 | 2.07× faster |
| cos | 3 elements | 341.7 | 165.1 | 2.07× faster |
| empty like | 1,024 elements | 318.8 | 153.6 | 2.08× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 22,636.5 | 10,903.5 | 2.08× faster |
| diff | 1,024 elements | 2,237.5 | 1,072.4 | 2.09× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 3,603.0 | 1,726.0 | 2.09× faster |
| Typed indices: take | 1,024 indices, transposed int64 matrix, wrap mode | 101,259.6 | 48,501.8 | 2.09× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,203.0 | 575.5 | 2.09× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 3,953.5 | 1,891.0 | 2.09× faster |
| operator.divmod | 3 elements | 972.6 | 465.1 | 2.09× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,092.5 | 521.5 | 2.09× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,168.0 | 557.5 | 2.10× faster |
| integer subtract | 3 elements, int64 | 362.6 | 172.9 | 2.10× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 418.5 | 199.5 | 2.10× faster |
| Output reuse: rint | 8 × 3, float64 | 379.6 | 180.8 | 2.10× faster |
| integer multiply | 3 elements, int64 | 363.1 | 172.9 | 2.10× faster |
| integer add | 3 elements, int64 | 363.0 | 172.5 | 2.10× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,120.5 | 1,482.0 | 2.11× faster |
| integer divmod | 3 elements, int64 | 936.3 | 444.2 | 2.11× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 450.5 | 213.2 | 2.11× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 3,445.5 | 1,630.0 | 2.11× faster |
| degrees | 3 elements | 326.6 | 154.5 | 2.11× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 22,187.5 | 10,491.5 | 2.11× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 1,995.0 | 943.0 | 2.12× faster |
| rad2deg | 3 elements | 326.1 | 154.1 | 2.12× faster |
| where(condition): 1d | 8 elements | 369.1 | 174.4 | 2.12× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,061.5 | 501.5 | 2.12× faster |
| Output reuse: ceil | 8 × 3, float64 | 395.4 | 186.5 | 2.12× faster |
| Array method: astype | 3 elements | 308.8 | 145.5 | 2.12× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 622.0 | 293.0 | 2.12× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,524.5 | 2,130.5 | 2.12× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 398.0 | 187.0 | 2.13× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 3,097.0 | 1,453.5 | 2.13× faster |
| isinf | 3 elements | 408.0 | 191.4 | 2.13× faster |
| Arguments: bincount weights | 8 elements | 500.5 | 234.7 | 2.13× faster |
| Output reuse: add | 8 × 3, float64 | 644.1 | 302.0 | 2.13× faster |
| random.uniform | 1,024 elements | 7,817.2 | 3,665.1 | 2.13× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,240.0 | 1,517.0 | 2.14× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,197.5 | 560.0 | 2.14× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 5,016.0 | 2,345.5 | 2.14× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,180.5 | 552.0 | 2.14× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,193.0 | 557.5 | 2.14× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,168.5 | 1,479.5 | 2.14× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,171.0 | 546.5 | 2.14× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,657.0 | 2,170.5 | 2.15× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,230.5 | 573.5 | 2.15× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,609.0 | 2,146.0 | 2.15× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,145.0 | 533.0 | 2.15× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,169.0 | 544.0 | 2.15× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,333.5 | 620.5 | 2.15× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 427.0 | 198.5 | 2.15× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,196.5 | 556.0 | 2.15× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 637.0 | 296.0 | 2.15× faster |
| Array protocol: contains | 1,024 int64 elements | 1,762.2 | 818.3 | 2.15× faster |
| Arguments: transpose axes | 8 × 3, float64 | 466.5 | 216.3 | 2.16× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,223.0 | 567.0 | 2.16× faster |
| Arguments: transpose axes | 512 × 3, float64 | 467.9 | 216.9 | 2.16× faster |
| Output reuse: subtract | 8 × 3, float64 | 640.1 | 296.2 | 2.16× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,206.5 | 558.0 | 2.16× faster |
| frombuffer | 1,024 elements | 248.9 | 114.9 | 2.17× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,248.0 | 576.0 | 2.17× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 786.8 | 363.0 | 2.17× faster |
| Arguments: argsort descending | 512 × 3, float64 | 12,456.5 | 5,741.4 | 2.17× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,254.5 | 577.0 | 2.17× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 1,051.5 | 482.5 | 2.18× faster |
| frombuffer | 3 elements | 249.4 | 114.4 | 2.18× faster |
| searchsorted | 1,024 elements | 13,653.5 | 6,260.3 | 2.18× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,931.0 | 885.0 | 2.18× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,279.0 | 1,502.5 | 2.18× faster |
| Arguments: astype dtype | 8 × 3, float64 | 347.3 | 158.9 | 2.19× faster |
| Array method: copy | 1,024 elements | 405.7 | 185.5 | 2.19× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 5,204.5 | 2,375.5 | 2.19× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 1,064.5 | 485.0 | 2.19× faster |
| Output reuse: multiply | 8 × 3, float64 | 645.4 | 293.9 | 2.20× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,924.5 | 876.0 | 2.20× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,820.0 | 2,193.0 | 2.20× faster |
| concatenate | 3 elements | 580.0 | 263.6 | 2.20× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 17,277.0 | 7,847.0 | 2.20× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,217.5 | 552.5 | 2.20× faster |
| Output reuse: sqrt | 8 × 3, float64 | 376.2 | 170.7 | 2.20× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 3,836.5 | 1,740.0 | 2.20× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 4,403.5 | 1,997.0 | 2.21× faster |
| integer floor divide | 3 elements, int64 | 385.9 | 174.9 | 2.21× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,217.5 | 551.0 | 2.21× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 1,082.5 | 489.5 | 2.21× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,846.5 | 2,189.5 | 2.21× faster |
| bitwise and | 3 elements | 362.6 | 163.8 | 2.21× faster |
| integer mod | 3 elements, int64 | 384.8 | 173.8 | 2.21× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 5,303.0 | 2,395.0 | 2.21× faster |
| floor | 3 elements | 338.5 | 152.7 | 2.22× faster |
| integer remainder | 3 elements, int64 | 385.3 | 173.8 | 2.22× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 640.5 | 288.5 | 2.22× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,887.0 | 2,200.0 | 2.22× faster |
| Arguments: sort descending | 512 × 3, float64 | 11,631.7 | 5,233.3 | 2.22× faster |
| reshape | 1,024 elements | 629.8 | 283.1 | 2.22× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 404.0 | 181.5 | 2.23× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 4,475.5 | 2,010.5 | 2.23× faster |
| copy | 3 elements | 425.8 | 191.2 | 2.23× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 1,082.5 | 486.0 | 2.23× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,185.5 | 532.0 | 2.23× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,077.5 | 483.0 | 2.23× faster |
| bitwise or | 3 elements | 363.6 | 162.8 | 2.23× faster |
| rint | 3 elements | 358.4 | 160.4 | 2.23× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,862.5 | 1,728.5 | 2.23× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,942.5 | 1,761.0 | 2.24× faster |
| ceil | 3 elements | 338.4 | 151.1 | 2.24× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,197.0 | 1,427.0 | 2.24× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,994.5 | 2,229.0 | 2.24× faster |
| Output reuse: sign | 8 × 3, float64 | 404.9 | 180.5 | 2.24× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,207.5 | 535.5 | 2.25× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,187.5 | 526.5 | 2.26× faster |
| hypot | 3 elements | 375.4 | 166.4 | 2.26× faster |
| bitwise xor | 3 elements | 367.4 | 162.7 | 2.26× faster |
| ptp | 1,024 elements | 2,434.2 | 1,077.8 | 2.26× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 556.8 | 246.4 | 2.26× faster |
| Output reuse: maximum | 8 × 3, float64 | 660.3 | 292.2 | 2.26× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,344.0 | 594.5 | 2.26× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,262.0 | 558.0 | 2.26× faster |
| sqrt out | 8 elements | 378.2 | 167.1 | 2.26× faster |
| Output reuse: minimum | 8 × 3, float64 | 661.5 | 292.2 | 2.26× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,248.0 | 551.0 | 2.26× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 425.0 | 187.5 | 2.27× faster |
| Arguments: take clip | 512 × 3, float64 | 2,389.1 | 1,053.1 | 2.27× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,296.5 | 571.0 | 2.27× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,092.0 | 2,242.5 | 2.27× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,222.0 | 536.0 | 2.28× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 24,815.0 | 10,876.0 | 2.28× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 19,182.0 | 8,393.5 | 2.29× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 19,120.5 | 8,359.5 | 2.29× faster |
| right shift | 3 elements | 365.7 | 159.8 | 2.29× faster |
| vector norm: ord=2, axis=0 | 512 elements | 2,387.3 | 1,040.1 | 2.30× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 18,267.0 | 7,950.5 | 2.30× faster |
| Output reuse: logical not | 8 × 3, float64 | 408.7 | 177.7 | 2.30× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 5,504.0 | 2,393.0 | 2.30× faster |
| Typed indices: repeat | 32 indices, int64 vector, strided int64 counts | 983.8 | 427.7 | 2.30× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,199.0 | 520.5 | 2.30× faster |
| Output reuse: argmax | 512 × 3, float64 | 4,911.6 | 2,125.4 | 2.31× faster |
| 2D repeat, axis 0 | 8 × 12, count 2 | 934.0 | 402.7 | 2.32× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 834.5 | 359.5 | 2.32× faster |
| Output reuse: right shift | 8 × 3, int64 | 748.6 | 322.3 | 2.32× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 1,215.0 | 523.0 | 2.32× faster |
| copysign | 1,024 elements | 1,294.8 | 557.1 | 2.32× faster |
| tan | 3 elements | 341.0 | 146.6 | 2.33× faster |
| integer power | 3 elements, int64 | 366.7 | 157.3 | 2.33× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 1,229.0 | 526.5 | 2.33× faster |
| integer pow | 3 elements, int64 | 367.1 | 157.1 | 2.34× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 5,719.0 | 2,444.0 | 2.34× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 1,812.5 | 774.0 | 2.34× faster |
| Output reuse: left shift | 8 × 3, int64 | 754.3 | 322.1 | 2.34× faster |
| Array protocol: pickle | 3 int64 elements | 4,229.7 | 1,805.4 | 2.34× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,317.5 | 562.0 | 2.34× faster |
| left shift | 3 elements | 372.4 | 158.8 | 2.35× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,752.5 | 2,025.5 | 2.35× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,233.0 | 525.5 | 2.35× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 3,255.7 | 1,387.4 | 2.35× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 2,969.9 | 1,265.3 | 2.35× faster |
| Output reuse: concatenate | 512 × 3, float64 | 5,810.3 | 2,473.6 | 2.35× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,028.9 | 437.8 | 2.35× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,233.5 | 524.0 | 2.35× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 26,197.0 | 11,123.0 | 2.36× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 1,710.0 | 726.0 | 2.36× faster |
| 3D vector component-wise division | pre-existing rows | 385.7 | 163.5 | 2.36× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 859.0 | 364.0 | 2.36× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,777.5 | 2,021.5 | 2.36× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 695.0 | 293.5 | 2.37× faster |
| logical and | 3 elements | 373.0 | 157.5 | 2.37× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 900.1 | 379.9 | 2.37× faster |
| 2D vector component-wise division | pre-existing rows | 385.1 | 162.5 | 2.37× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 802.5 | 338.5 | 2.37× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,831.0 | 1,194.0 | 2.37× faster |
| integer equal | 3 elements, int64 | 366.1 | 154.4 | 2.37× faster |
| integer pow | 1,024 elements, int64 | 2,371.0 | 999.8 | 2.37× faster |
| integer power | 1,024 elements, int64 | 2,369.7 | 999.1 | 2.37× faster |
| divmod | 3 elements | 915.1 | 385.3 | 2.38× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 1,146.0 | 482.1 | 2.38× faster |
| copysign | 3 elements | 396.3 | 166.5 | 2.38× faster |
| integer greater equal | 3 elements, int64 | 367.9 | 154.3 | 2.38× faster |
| integer not equal | 3 elements, int64 | 364.9 | 153.0 | 2.38× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,227.0 | 514.0 | 2.39× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 4,354.5 | 1,823.5 | 2.39× faster |
| transpose | 16 × 64 | 362.2 | 151.6 | 2.39× faster |
| integer operator.power | 1,024 elements, int64 | 2,377.6 | 994.9 | 2.39× faster |
| integer less | 3 elements, int64 | 367.2 | 153.6 | 2.39× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 837.0 | 350.0 | 2.39× faster |
| integer less equal | 3 elements, int64 | 366.2 | 152.9 | 2.40× faster |
| invert | 3 elements | 333.5 | 139.2 | 2.40× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,851.5 | 2,024.0 | 2.40× faster |
| bitwise not | 3 elements | 333.2 | 139.0 | 2.40× faster |
| integer negative | 3 elements, int64 | 337.6 | 140.8 | 2.40× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 876.5 | 365.5 | 2.40× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 7,928.5 | 3,305.5 | 2.40× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 890.0 | 371.0 | 2.40× faster |
| bitwise invert | 3 elements | 333.1 | 138.8 | 2.40× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,284.0 | 535.0 | 2.40× faster |
| arccos | 3 elements | 336.5 | 140.2 | 2.40× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 711.5 | 296.0 | 2.40× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 3,753.0 | 1,561.0 | 2.40× faster |
| Typed indices: take | 1,024 indices, reversed float64 vector, Boolean indices | 7,068.7 | 2,939.3 | 2.40× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 815.5 | 339.0 | 2.41× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,446.0 | 601.0 | 2.41× faster |
| atleast 1d | 1,024 elements | 244.0 | 101.4 | 2.41× faster |
| outer | 1,024 elements | 11,420.1 | 4,738.1 | 2.41× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,273.0 | 528.0 | 2.41× faster |
| Output reuse: isnan | 8 × 3, float64 | 393.0 | 162.9 | 2.41× faster |
| integer greater | 3 elements, int64 | 367.6 | 152.3 | 2.41× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,232.5 | 510.5 | 2.41× faster |
| atleast 1d | 3 elements | 243.7 | 100.9 | 2.42× faster |
| where(condition): 2d | 8 × 2 | 639.6 | 264.8 | 2.42× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 4,840.5 | 2,002.5 | 2.42× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 709.0 | 293.0 | 2.42× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 25,768.5 | 10,646.0 | 2.42× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,246.0 | 1,340.5 | 2.42× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,373.0 | 567.0 | 2.42× faster |
| nanmax | 1,024 elements, finite/NaN | 2,963.4 | 1,222.9 | 2.42× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,304.3 | 538.0 | 2.42× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,982.5 | 1,229.5 | 2.43× faster |
| transpose | 1 × 3 | 359.6 | 148.0 | 2.43× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 4,402.0 | 1,811.5 | 2.43× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,228.0 | 1,328.0 | 2.43× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 890.0 | 365.0 | 2.44× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 685.0 | 280.8 | 2.44× faster |
| integer operator.multiply | 3 elements, int64 | 393.0 | 161.1 | 2.44× faster |
| not equal | 3 elements | 376.3 | 154.2 | 2.44× faster |
| Output reuse: isinf | 8 × 3, float64 | 395.6 | 162.1 | 2.44× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,184.5 | 485.0 | 2.44× faster |
| equal | 3 elements | 378.5 | 154.9 | 2.44× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,245.0 | 509.5 | 2.44× faster |
| shape | 3 elements | 203.8 | 83.4 | 2.44× faster |
| shape | 1,024 elements | 203.1 | 83.1 | 2.44× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 646.5 | 264.5 | 2.44× faster |
| where(condition): 2d | 512 × 2 | 5,495.8 | 2,247.3 | 2.45× faster |
| integer operator.subtract | 3 elements, int64 | 393.1 | 160.7 | 2.45× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,253.5 | 511.5 | 2.45× faster |
| atleast 2d | 1,024 elements | 464.7 | 189.6 | 2.45× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,213.5 | 495.0 | 2.45× faster |
| operator.floordiv | 3 elements | 412.5 | 168.2 | 2.45× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,989.5 | 1,626.5 | 2.45× faster |
| greater equal | 3 elements | 378.0 | 154.1 | 2.45× faster |
| Arguments: stack dtype | 8 × 3, float64 | 2,055.8 | 837.7 | 2.45× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 668.0 | 271.5 | 2.46× faster |
| atleast 2d | 3 elements | 466.6 | 189.6 | 2.46× faster |
| less | 3 elements | 378.5 | 153.8 | 2.46× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 4,889.5 | 1,986.5 | 2.46× faster |
| Output reuse: isfinite | 8 × 3, float64 | 397.6 | 161.5 | 2.46× faster |
| less equal | 3 elements | 376.7 | 152.9 | 2.46× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,036.0 | 420.0 | 2.47× faster |
| Output reuse: signbit | 8 × 3, float64 | 387.8 | 157.2 | 2.47× faster |
| Arguments: tobytes order | 8 × 3, float64 | 381.2 | 154.3 | 2.47× faster |
| reshape | 3 elements | 644.8 | 260.9 | 2.47× faster |
| integer operator.remainder | 3 elements, int64 | 406.4 | 164.3 | 2.47× faster |
| integer operator.add | 3 elements, int64 | 396.6 | 160.3 | 2.47× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,070.5 | 432.5 | 2.48× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,017.5 | 410.0 | 2.48× faster |
| matmul | 1,024 elements | 819.4 | 329.7 | 2.49× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,313.5 | 528.5 | 2.49× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,944.0 | 1,184.5 | 2.49× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 691.0 | 278.0 | 2.49× faster |
| greater | 3 elements | 378.7 | 152.3 | 2.49× faster |
| bincount | 3 elements | 365.2 | 146.8 | 2.49× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,021.0 | 1,615.5 | 2.49× faster |
| unravel index | 3 elements | 773.8 | 310.5 | 2.49× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 758.5 | 303.5 | 2.50× faster |
| isscalar | 3 elements | 675.8 | 270.2 | 2.50× faster |
| nonzero | 3 elements | 503.5 | 201.1 | 2.50× faster |
| vstack | 1,024 elements | 2,392.6 | 955.4 | 2.50× faster |
| logical not | 3 elements | 339.4 | 135.5 | 2.50× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,268.5 | 505.5 | 2.51× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 22,955.0 | 9,146.5 | 2.51× faster |
| Output reuse: negative | 8 × 3, float64 | 388.7 | 154.7 | 2.51× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 8,203.5 | 3,263.5 | 2.51× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 4,305.0 | 1,708.5 | 2.52× faster |
| integer abs | 3 elements, int64 | 330.6 | 131.2 | 2.52× faster |
| isscalar | 1,024 elements | 679.5 | 269.6 | 2.52× faster |
| integer maximum | 3 elements, int64 | 371.6 | 147.3 | 2.52× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,391.5 | 551.5 | 2.52× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,280.0 | 507.0 | 2.52× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,317.5 | 1,708.5 | 2.53× faster |
| sign | 3 elements | 341.5 | 135.1 | 2.53× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,362.5 | 539.0 | 2.53× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 3,880.0 | 1,534.5 | 2.53× faster |
| Output reuse: abs | 8 × 3, float64 | 388.8 | 153.7 | 2.53× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,062.5 | 420.0 | 2.53× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,374.0 | 542.5 | 2.53× faster |
| integer absolute | 3 elements, int64 | 332.3 | 131.2 | 2.53× faster |
| integer minimum | 3 elements, int64 | 372.9 | 147.2 | 2.53× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,245.0 | 491.0 | 2.54× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 24,377.5 | 9,605.0 | 2.54× faster |
| frombuffer.offset | 3 elements | 473.2 | 186.4 | 2.54× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,245.5 | 490.5 | 2.54× faster |
| diagonal | 1 × 3 | 605.9 | 238.6 | 2.54× faster |
| frombuffer.offset | 1,024 elements | 476.3 | 187.4 | 2.54× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 4,370.0 | 1,718.0 | 2.54× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 869.0 | 341.5 | 2.54× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,042.5 | 409.5 | 2.55× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 907.0 | 356.0 | 2.55× faster |
| where | 1,024 elements | 1,687.8 | 662.4 | 2.55× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,052.5 | 412.0 | 2.55× faster |
| squared distance | 1,024 elements | 1,665.8 | 651.6 | 2.56× faster |
| interp.unordered | 3 elements | 788.5 | 308.2 | 2.56× faster |
| result type | 3 elements | 183.5 | 71.7 | 2.56× faster |
| integer operator.power | 3 elements, int64 | 385.7 | 150.7 | 2.56× faster |
| maximum | 3 elements | 380.6 | 148.4 | 2.56× faster |
| result type | 1,024 elements | 183.7 | 71.6 | 2.57× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,012.5 | 394.0 | 2.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,275.0 | 495.0 | 2.58× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 24,550.0 | 9,529.5 | 2.58× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,227.0 | 476.0 | 2.58× faster |
| integer operator.bitwise and | 3 elements, int64 | 394.8 | 153.1 | 2.58× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 23,405.5 | 9,075.0 | 2.58× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 851.5 | 330.0 | 2.58× faster |
| Output reuse: positive | 8 × 3, float64 | 387.1 | 150.0 | 2.58× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,916.5 | 742.1 | 2.58× faster |
| operator.right shift | 3 elements | 395.4 | 153.1 | 2.58× faster |
| diagonal | 32 × 32 | 615.7 | 238.4 | 2.58× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,288.5 | 498.5 | 2.58× faster |
| where(condition): 1d | 512 elements | 1,487.8 | 575.6 | 2.58× faster |
| integer operator.bitwise or | 3 elements, int64 | 393.8 | 152.3 | 2.59× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,047.5 | 405.0 | 2.59× faster |
| column stack | 3 elements | 1,560.9 | 602.8 | 2.59× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 2,555.1 | 986.6 | 2.59× faster |
| Arguments: diff order axis | 512 × 3, float64 | 9,519.3 | 3,675.0 | 2.59× faster |
| Output reuse: invert | 8 × 3, int64 | 387.0 | 149.4 | 2.59× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 1,039.0 | 401.0 | 2.59× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,252.0 | 482.5 | 2.59× faster |
| minimum | 3 elements | 380.5 | 146.6 | 2.60× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,015.5 | 1,545.0 | 2.60× faster |
| isneginf | 1,024 elements | 1,775.6 | 682.6 | 2.60× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 7,098.5 | 2,726.5 | 2.60× faster |
| operator.xor | 3 elements | 397.9 | 152.8 | 2.60× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,144.0 | 1,206.5 | 2.61× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 7,103.0 | 2,723.9 | 2.61× faster |
| flip | 1,024 elements | 412.5 | 157.9 | 2.61× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 5,032.5 | 1,926.0 | 2.61× faster |
| Array method: flatten | 1,024 elements | 489.2 | 187.2 | 2.61× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 7,727.0 | 2,956.0 | 2.61× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,348.0 | 515.5 | 2.61× faster |
| flip | 3 elements | 412.6 | 157.7 | 2.62× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,149.5 | 1,203.5 | 2.62× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,060.0 | 405.0 | 2.62× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,233.0 | 471.0 | 2.62× faster |
| sqrt | 3 elements | 326.8 | 124.7 | 2.62× faster |
| copy | 1,024 elements | 712.1 | 271.5 | 2.62× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 7,736.5 | 2,946.5 | 2.63× faster |
| count nonzero | 3 elements | 268.9 | 102.4 | 2.63× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,344.5 | 511.0 | 2.63× faster |
| squeeze | 1 × 3 | 277.5 | 105.4 | 2.63× faster |
| 2D tile | 2 × 3, reps (2, 2) | 2,691.3 | 1,021.5 | 2.63× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,410.0 | 535.0 | 2.64× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 3,976.0 | 1,508.0 | 2.64× faster |
| integer positive | 3 elements, int64 | 332.1 | 125.7 | 2.64× faster |
| operator.left shift | 3 elements | 401.1 | 151.8 | 2.64× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,343.0 | 1,263.0 | 2.65× faster |
| linspace: dtype=int64 | 512 samples | 6,809.9 | 2,572.0 | 2.65× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,326.0 | 2,011.5 | 2.65× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 870.0 | 328.5 | 2.65× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 7,041.5 | 2,658.0 | 2.65× faster |
| integer operator.less | 3 elements, int64 | 395.0 | 149.1 | 2.65× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,316.0 | 2,003.5 | 2.65× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,322.0 | 498.0 | 2.65× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,284.0 | 483.5 | 2.66× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 4,997.0 | 1,881.5 | 2.66× faster |
| interp | 3 elements | 802.7 | 302.2 | 2.66× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 1,046.0 | 393.5 | 2.66× faster |
| positive | 3 elements | 334.6 | 125.8 | 2.66× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 4,465.5 | 1,678.0 | 2.66× faster |
| unique: return counts | 512 elements | 12,329.1 | 4,630.9 | 2.66× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,382.5 | 519.0 | 2.66× faster |
| random.randint | 1,024 elements | 11,724.9 | 4,401.6 | 2.66× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,244.0 | 1,216.0 | 2.67× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,334.5 | 500.0 | 2.67× faster |
| Strided predicates: isnan | 16 × 8, float64, transposed, column-major output | 699.6 | 262.1 | 2.67× faster |
| Output reuse: hypot | 8 × 3, float64 | 812.4 | 304.3 | 2.67× faster |
| 3D vector absolute value | pre-existing rows | 343.4 | 128.6 | 2.67× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,398.0 | 523.5 | 2.67× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 1,031.0 | 386.0 | 2.67× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 3,229.0 | 1,208.5 | 2.67× faster |
| Strided predicates: signbit | 4 × 8 × 4, int64, reversed batches, stepped last axis | 937.5 | 350.6 | 2.67× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,060.5 | 1,518.0 | 2.67× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,042.5 | 389.0 | 2.68× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 1,032.0 | 385.0 | 2.68× faster |
| Output reuse: fabs | 8 × 3, float64 | 403.3 | 150.4 | 2.68× faster |
| 2D vector absolute value | pre-existing rows | 343.4 | 128.0 | 2.68× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,372.0 | 510.0 | 2.69× faster |
| sort | 3 elements, non-monotonic | 767.5 | 285.1 | 2.69× faster |
| integer operator.less equal | 3 elements, int64 | 396.8 | 147.3 | 2.69× faster |
| Strided predicates: isfinite | 16 × 8, float64, transposed, column-major output | 711.0 | 263.7 | 2.70× faster |
| negative | 3 elements | 343.4 | 127.3 | 2.70× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,970.0 | 1,471.0 | 2.70× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 1,318.5 | 488.5 | 2.70× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,154.5 | 427.0 | 2.70× faster |
| Order queries: searchsorted | 64 float64 values, 4 × 4 queries, strided | 1,264.7 | 467.2 | 2.71× faster |
| integer operator.greater | 3 elements, int64 | 394.1 | 145.5 | 2.71× faster |
| Strided predicates: isinf | 16 × 8, float64, transposed, column-major output | 710.4 | 261.8 | 2.71× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,357.0 | 499.5 | 2.72× faster |
| Output reuse: vecdot | 8 × 3, float64 | 995.3 | 366.2 | 2.72× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,477.5 | 543.5 | 2.72× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 688.5 | 253.0 | 2.72× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,072.0 | 393.5 | 2.72× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,191.0 | 437.0 | 2.73× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 3,282.0 | 1,202.0 | 2.73× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 412.3 | 150.8 | 2.73× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,107.5 | 405.0 | 2.73× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,409.0 | 1,246.0 | 2.74× faster |
| integer true divide | 3 elements, int64 | 807.1 | 294.4 | 2.74× faster |
| integer divide | 3 elements, int64 | 807.9 | 294.6 | 2.74× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,324.5 | 1,212.0 | 2.74× faster |
| absolute | 3 elements | 342.7 | 124.7 | 2.75× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,147.5 | 417.5 | 2.75× faster |
| in-place mod | 3 elements | 859.5 | 312.5 | 2.75× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 677.5 | 246.0 | 2.75× faster |
| abs | 3 elements | 343.6 | 124.7 | 2.76× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,544.5 | 1,648.0 | 2.76× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 5,439.5 | 1,970.0 | 2.76× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,481.0 | 1,259.0 | 2.76× faster |
| Output reuse: clip | 8 × 3, float64 | 1,875.4 | 677.5 | 2.77× faster |
| integer operator.invert | 3 elements, int64 | 353.4 | 127.6 | 2.77× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,252.0 | 451.5 | 2.77× faster |
| Output reuse: cumsum | 512 × 32, float64, reversed, flattened | 45,623.2 | 16,447.6 | 2.77× faster |
| around.decimals | 3 elements | 2,284.5 | 820.6 | 2.78× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,533.0 | 1,626.5 | 2.79× faster |
| dot | 1,024 elements | 641.8 | 230.2 | 2.79× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,178.5 | 422.5 | 2.79× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,070.5 | 383.5 | 2.79× faster |
| ones | 1,024 elements | 1,049.8 | 375.9 | 2.79× faster |
| round.decimals | 3 elements | 2,274.2 | 814.3 | 2.79× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 1,060.5 | 379.5 | 2.79× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,255.0 | 448.5 | 2.80× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 693.5 | 247.5 | 2.80× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,954.0 | 1,410.5 | 2.80× faster |
| nanmin | 1,024 elements, finite/NaN | 2,877.8 | 1,025.1 | 2.81× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,425.0 | 1,219.5 | 2.81× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,208.5 | 430.0 | 2.81× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,501.5 | 1,600.5 | 2.81× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,201.5 | 427.0 | 2.81× faster |
| integer operator.not equal | 3 elements, int64 | 403.5 | 143.3 | 2.82× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,249.0 | 443.5 | 2.82× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 5,547.0 | 1,966.0 | 2.82× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,955.5 | 1,401.5 | 2.82× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,375.5 | 1,195.5 | 2.82× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,237.0 | 438.0 | 2.82× faster |
| arange | 3 elements | 365.5 | 129.4 | 2.82× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,856.0 | 1,363.0 | 2.83× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,158.5 | 408.5 | 2.84× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,208.5 | 426.0 | 2.84× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,209.5 | 426.0 | 2.84× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,293.0 | 455.0 | 2.84× faster |
| fliplr | 3 elements | 343.7 | 120.9 | 2.84× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,180.5 | 415.0 | 2.84× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,579.0 | 1,258.0 | 2.84× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 5,597.5 | 1,966.0 | 2.85× faster |
| integer operator.negative | 3 elements, int64 | 368.6 | 129.1 | 2.86× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 1,206.0 | 422.1 | 2.86× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,681.5 | 1,287.0 | 2.86× faster |
| nonzero | 1,024 elements | 2,963.2 | 1,034.6 | 2.86× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,449.5 | 2,247.0 | 2.87× faster |
| 2D repeat, axis 1 | 8 × 12, count 2 | 1,065.8 | 371.1 | 2.87× faster |
| integer operator.greater equal | 3 elements, int64 | 414.4 | 144.2 | 2.87× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,600.0 | 1,252.5 | 2.87× faster |
| Strided predicates: signbit | 16 × 8, float64, transposed, column-major output | 687.1 | 238.9 | 2.88× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 4,301.5 | 1,495.0 | 2.88× faster |
| Arguments: take wrap | 512 × 3, float64 | 3,040.2 | 1,056.0 | 2.88× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,268.5 | 440.0 | 2.88× faster |
| squared length | 1,024 elements | 655.9 | 227.5 | 2.88× faster |
| Arguments: stack axis | 8 × 3, float64 | 2,134.3 | 738.1 | 2.89× faster |
| diag | 3 elements | 1,004.0 | 347.2 | 2.89× faster |
| in-place power | 3 elements | 456.0 | 157.5 | 2.90× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 5,649.0 | 1,951.0 | 2.90× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,627.5 | 1,252.5 | 2.90× faster |
| fliplr | 1,024 elements | 344.1 | 118.8 | 2.90× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 12,676.5 | 4,373.0 | 2.90× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,268.5 | 437.5 | 2.90× faster |
| Arguments: reshape copy | 8 × 3, float64 | 1,065.4 | 365.6 | 2.91× faster |
| arange | 1,024 elements | 676.5 | 232.0 | 2.92× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,317.5 | 451.5 | 2.92× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 3,652.5 | 1,250.5 | 2.92× faster |
| 2D vector unary plus | pre-existing rows | 353.6 | 121.0 | 2.92× faster |
| cumsum | 1,024 elements | 3,837.2 | 1,312.2 | 2.92× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,235.5 | 422.5 | 2.92× faster |
| Arguments: index range | 512 × 3, float64 | 26,961.4 | 9,218.2 | 2.92× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,405.0 | 1,163.0 | 2.93× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 3,646.5 | 1,242.0 | 2.94× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,850.1 | 630.0 | 2.94× faster |
| integer operator.absolute | 3 elements, int64 | 351.0 | 119.5 | 2.94× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,419.5 | 2,179.0 | 2.95× faster |
| vstack | 3 elements | 1,759.9 | 597.3 | 2.95× faster |
| Strided predicates: signbit | 8 × 16, float64, fully reversed | 654.6 | 222.1 | 2.95× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,221.5 | 413.5 | 2.95× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,306.5 | 442.0 | 2.96× faster |
| Arguments: unique equal nan | 512 elements | 10,747.2 | 3,632.9 | 2.96× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,199.5 | 405.0 | 2.96× faster |
| Order queries: argmax | 8 × 16 float64, axis 1 | 980.1 | 330.5 | 2.97× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,297.5 | 437.5 | 2.97× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,209.5 | 407.5 | 2.97× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,292.0 | 435.0 | 2.97× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,322.5 | 445.0 | 2.97× faster |
| 3D vector unary plus | pre-existing rows | 354.2 | 119.0 | 2.98× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,361.0 | 457.0 | 2.98× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,745.0 | 1,257.5 | 2.98× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,401.5 | 470.0 | 2.98× faster |
| integer operator.true divide | 3 elements, int64 | 826.1 | 276.9 | 2.98× faster |
| inner | 1,024 elements | 842.5 | 282.2 | 2.99× faster |
| integer operator.positive | 3 elements, int64 | 352.0 | 117.7 | 2.99× faster |
| flatnonzero | 1,024 elements | 3,403.3 | 1,137.3 | 2.99× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,531.9 | 511.6 | 2.99× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,304.0 | 434.0 | 3.00× faster |
| flatnonzero | 3 elements | 875.8 | 291.2 | 3.01× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,280.5 | 425.5 | 3.01× faster |
| Array method: prod | 3 elements | 637.4 | 211.8 | 3.01× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 746.0 | 247.5 | 3.01× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 12,731.0 | 4,211.0 | 3.02× faster |
| broadcast arrays | 3 elements | 1,063.6 | 351.8 | 3.02× faster |
| broadcast arrays | 1,024 elements | 1,066.4 | 351.4 | 3.03× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 3,690.0 | 1,215.5 | 3.04× faster |
| sum method: out | 8 × 4 × 3, float64 | 1,802.0 | 590.9 | 3.05× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,672.0 | 1,530.5 | 3.05× faster |
| bool | scalar 1,024 | 255.3 | 83.5 | 3.06× faster |
| Output reuse: sum Boolean rows | 512 × 64, bool | 23,293.7 | 7,618.5 | 3.06× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 657.0 | 214.5 | 3.06× faster |
| random.rand | 3 elements | 532.5 | 173.8 | 3.06× faster |
| Array protocol: reversed | 1,024 int64 elements | 26,326.0 | 8,589.8 | 3.06× faster |
| in-place floor divide | 3 elements | 930.0 | 303.0 | 3.07× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,145.0 | 373.0 | 3.07× faster |
| Output reuse: fmax | 8 × 3, float64 | 653.2 | 212.6 | 3.07× faster |
| operator.matmul | 1,024 elements | 896.7 | 291.6 | 3.08× faster |
| integer positive | 1,024 elements, int64 | 594.0 | 193.1 | 3.08× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,308.5 | 425.0 | 3.08× faster |
| variable-count repeat | 512 elements, float64, contiguous | 14,730.5 | 4,783.0 | 3.08× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,170.0 | 1,352.0 | 3.08× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,786.0 | 1,550.5 | 3.09× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 657.5 | 212.8 | 3.09× faster |
| 2D vector negation | pre-existing rows | 362.8 | 117.4 | 3.09× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,409.5 | 456.0 | 3.09× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,266.0 | 409.5 | 3.09× faster |
| stack | 1,024 elements | 2,529.4 | 817.6 | 3.09× faster |
| array equiv | 3 elements | 1,506.4 | 486.3 | 3.10× faster |
| bool | scalar 3 | 255.6 | 82.5 | 3.10× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 8,050.0 | 2,596.5 | 3.10× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,898.6 | 610.7 | 3.11× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,266.0 | 407.0 | 3.11× faster |
| variable-count repeat | 512 elements, int64, reversed | 15,556.5 | 4,995.5 | 3.11× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,280.0 | 1,052.0 | 3.12× faster |
| integer operator.equal | 3 elements, int64 | 448.3 | 143.5 | 3.12× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,328.5 | 424.0 | 3.13× faster |
| variable-count repeat | 512 elements, int64, contiguous | 15,054.0 | 4,802.0 | 3.13× faster |
| Output reuse: fmin | 8 × 3, float64 | 661.6 | 210.8 | 3.14× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 2,185.8 | 695.3 | 3.14× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 367.7 | 116.8 | 3.15× faster |
| diag | 32 elements | 1,382.3 | 439.0 | 3.15× faster |
| variable-count repeat | 512 elements, float64, reversed | 15,655.5 | 4,967.5 | 3.15× faster |
| Arguments: searchsorted right | 512 elements | 945.6 | 300.0 | 3.15× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,372.0 | 435.0 | 3.15× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 2,244.5 | 711.6 | 3.15× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,724.0 | 1,497.5 | 3.15× faster |
| diff | 3 elements | 1,719.6 | 544.8 | 3.16× faster |
| eye | 2 × 2 | 1,024.1 | 324.4 | 3.16× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,226.5 | 1,655.5 | 3.16× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 3,770.0 | 1,194.0 | 3.16× faster |
| ix  | 1,024 elements | 1,873.8 | 593.4 | 3.16× faster |
| array equal | 3 elements | 1,230.8 | 389.6 | 3.16× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,953.5 | 1,251.0 | 3.16× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,295.5 | 409.5 | 3.16× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,331.5 | 420.0 | 3.17× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,367.0 | 430.0 | 3.18× faster |
| trace | 32 × 32 | 989.5 | 310.8 | 3.18× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,313.0 | 412.0 | 3.19× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,045.5 | 1,268.5 | 3.19× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 4,342.0 | 1,355.5 | 3.20× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,047.5 | 1,258.0 | 3.22× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,475.9 | 458.6 | 3.22× faster |
| amax | 1,024 elements | 1,522.6 | 473.0 | 3.22× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,471.9 | 456.9 | 3.22× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,162.5 | 1,601.0 | 3.22× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,473.6 | 456.9 | 3.23× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,260.5 | 390.5 | 3.23× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 5,654.3 | 1,749.9 | 3.23× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,718.5 | 1,460.0 | 3.23× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 3,770.0 | 1,166.0 | 3.23× faster |
| 3D vector negation | pre-existing rows | 376.2 | 116.3 | 3.23× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,975.0 | 1,228.0 | 3.24× faster |
| Arguments: fromiter count | 512 Python integers | 10,211.2 | 3,149.7 | 3.24× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,368.0 | 421.5 | 3.25× faster |
| integer operator.positive | 1,024 elements, int64 | 592.2 | 182.4 | 3.25× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 11,802.5 | 3,622.0 | 3.26× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 12,628.5 | 3,873.5 | 3.26× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,314.5 | 1,322.0 | 3.26× faster |
| Output reuse: copysign | 512 × 3, float64 | 1,865.5 | 571.5 | 3.26× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,102.0 | 1,251.0 | 3.28× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 12,549.0 | 3,827.0 | 3.28× faster |
| ones like | 1,024 elements | 1,364.8 | 415.7 | 3.28× faster |
| Arguments: take clip | 8 × 3, float64 | 965.4 | 293.8 | 3.29× faster |
| Arguments: index range | 8 × 3, float64 | 2,084.4 | 634.1 | 3.29× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,205.0 | 366.5 | 3.29× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 760.0 | 231.0 | 3.29× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 12,054.0 | 3,662.5 | 3.29× faster |
| amin | 1,024 elements | 1,541.4 | 468.0 | 3.29× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,900.1 | 576.8 | 3.29× faster |
| full | 1,024 elements | 992.4 | 300.7 | 3.30× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,327.0 | 1,309.5 | 3.30× faster |
| ix  | 3 elements | 1,904.3 | 576.1 | 3.31× faster |
| in-place bitwise and | 1,024 elements | 1,160.0 | 349.5 | 3.32× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,359.0 | 1,309.0 | 3.33× faster |
| distance | 1,024 elements | 2,326.6 | 697.7 | 3.33× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 4,836.5 | 1,449.5 | 3.34× faster |
| Array protocol: iter | 1,024 int64 elements | 28,445.6 | 8,522.9 | 3.34× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,913.0 | 1,472.0 | 3.34× faster |
| Output reuse: argmin | 8 × 3, float64 | 894.5 | 268.0 | 3.34× faster |
| moveaxis | 1 × 3 | 2,094.4 | 626.9 | 3.34× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 11,882.0 | 3,555.5 | 3.34× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 4,850.0 | 1,450.0 | 3.34× faster |
| Output reuse: copysign | 8 × 3, float64 | 637.4 | 190.3 | 3.35× faster |
| all | 1,024 elements | 2,126.3 | 634.2 | 3.35× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,362.0 | 406.0 | 3.35× faster |
| stack | 3 elements | 1,742.6 | 518.8 | 3.36× faster |
| full like | 1,024 elements | 1,157.9 | 344.7 | 3.36× faster |
| Output reuse: stack | 8 × 3, float64 | 2,182.6 | 649.4 | 3.36× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,851.5 | 1,442.0 | 3.36× faster |
| Arguments: take wrap | 8 × 3, float64 | 1,000.6 | 297.4 | 3.36× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 2,409.5 | 715.2 | 3.37× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 12,839.0 | 3,809.0 | 3.37× faster |
| Output reuse: argmax | 8 × 3, float64 | 897.6 | 266.2 | 3.37× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 11,857.5 | 3,514.5 | 3.37× faster |
| moveaxis | 16 × 64 | 2,111.2 | 625.0 | 3.38× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,793.5 | 1,419.0 | 3.38× faster |
| fromiter | 1,024 elements | 19,970.0 | 5,910.8 | 3.38× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,387.5 | 409.5 | 3.39× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 13,058.5 | 3,847.5 | 3.39× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 11,732.0 | 3,444.5 | 3.41× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,764.0 | 1,397.5 | 3.41× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,493.3 | 437.5 | 3.41× faster |
| Output reuse: sum | 512 × 3, float64 | 8,917.2 | 2,609.7 | 3.42× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 2,939.1 | 859.5 | 3.42× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 4,199.5 | 1,227.0 | 3.42× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 1,914.7 | 558.9 | 3.43× faster |
| eye | 32 × 32 | 1,445.8 | 421.0 | 3.43× faster |
| trace | 1 × 3 | 989.2 | 288.0 | 3.43× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 3,713.5 | 1,076.0 | 3.45× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 2,961.2 | 857.7 | 3.45× faster |
| in-place bitwise or | 1,024 elements | 1,158.0 | 335.0 | 3.46× faster |
| 2D vector subtraction | existing row, tuple as left operand | 693.2 | 200.3 | 3.46× faster |
| hstack | 1,024 elements | 1,874.2 | 541.2 | 3.46× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 12,132.0 | 3,502.0 | 3.46× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,333.0 | 383.5 | 3.48× faster |
| Array method: sum | 1,024 elements | 799.2 | 229.9 | 3.48× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 11,337.0 | 3,258.5 | 3.48× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 12,193.5 | 3,489.5 | 3.49× faster |
| Array method: max | 3 elements | 578.0 | 165.2 | 3.50× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 11,796.0 | 3,369.5 | 3.50× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 11,268.5 | 3,216.5 | 3.50× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 11,973.0 | 3,416.0 | 3.50× faster |
| Truth queries: nonzero | 8 × 32 × 32, float64, reversed batches, stepped last axis | 44,589.0 | 12,709.1 | 3.51× faster |
| Array method: any | 3 elements | 1,109.7 | 316.1 | 3.51× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 1,182.5 | 336.5 | 3.51× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 11,125.0 | 3,163.5 | 3.52× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 12,125.0 | 3,447.0 | 3.52× faster |
| rollaxis | 1 × 3 | 607.5 | 172.6 | 3.52× faster |
| vector norm: ord=0, axis=0 | 512 elements | 3,195.0 | 907.7 | 3.52× faster |
| in-place bitwise xor | 1,024 elements | 1,165.5 | 331.0 | 3.52× faster |
| rollaxis | 16 × 64 | 609.4 | 172.8 | 3.53× faster |
| linspace: dtype=float64 | 512 samples | 5,473.1 | 1,545.7 | 3.54× faster |
| int64 | scalar 1,024 | 290.3 | 81.9 | 3.54× faster |
| intp | scalar 1,024 | 290.7 | 82.0 | 3.55× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,537.0 | 1,279.5 | 3.55× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,191.0 | 335.5 | 3.55× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 6,434.0 | 1,810.5 | 3.55× faster |
| int64 | scalar 3 | 289.8 | 81.3 | 3.56× faster |
| intp | scalar 3 | 290.0 | 81.2 | 3.57× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 13,709.5 | 3,836.5 | 3.57× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,344.5 | 375.5 | 3.58× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,343.0 | 375.0 | 3.58× faster |
| ravel multi index | 3 elements | 939.9 | 262.1 | 3.59× faster |
| cross | 1,024 × 3 | 22,944.9 | 6,385.0 | 3.59× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 11,609.5 | 3,229.5 | 3.59× faster |
| Output reuse: positive | 512 × 3, float64 | 1,016.6 | 282.5 | 3.60× faster |
| Order queries: argmin | 8 × 16 float64, reversed | 1,414.8 | 391.8 | 3.61× faster |
| Output reuse: not equal | 8 × 3, float64 | 641.7 | 177.6 | 3.61× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 13,840.0 | 3,830.0 | 3.61× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 13,939.0 | 3,856.5 | 3.61× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,585.5 | 1,266.5 | 3.62× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,507.5 | 1,244.0 | 3.62× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 791.2 | 217.6 | 3.64× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 3,653.8 | 1,004.5 | 3.64× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 1,048.5 | 288.0 | 3.64× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 13,730.5 | 3,771.0 | 3.64× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 3,841.5 | 1,054.0 | 3.64× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,288.0 | 1,173.5 | 3.65× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,524.0 | 1,236.0 | 3.66× faster |
| Output reuse: greater | 8 × 3, float64 | 640.3 | 174.6 | 3.67× faster |
| 3D vector subtraction | existing row, tuple as left operand | 701.3 | 191.0 | 3.67× faster |
| Array method: min | 3 elements | 603.2 | 164.2 | 3.67× faster |
| Arguments: index tuple | 512 × 3, float64 | 1,595.7 | 434.0 | 3.68× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,318.0 | 1,174.0 | 3.68× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 1,177.3 | 320.0 | 3.68× faster |
| Output reuse: equal | 8 × 3, float64 | 640.3 | 174.0 | 3.68× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 6,542.0 | 1,776.5 | 3.68× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,592.0 | 1,246.5 | 3.68× faster |
| argwhere | 1,024 elements | 5,051.1 | 1,364.1 | 3.70× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,558.5 | 1,231.0 | 3.70× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 6,338.5 | 1,711.0 | 3.70× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,005.5 | 1,081.0 | 3.71× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,558.0 | 1,229.5 | 3.71× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 4,365.5 | 1,177.5 | 3.71× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 3,782.0 | 1,018.7 | 3.71× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 11,105.5 | 2,974.5 | 3.73× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 13,104.0 | 3,508.0 | 3.74× faster |
| Output reuse: less equal | 8 × 3, float64 | 642.4 | 171.8 | 3.74× faster |
| Output reuse: less | 8 × 3, float64 | 640.3 | 171.1 | 3.74× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,047.5 | 1,080.5 | 3.75× faster |
| Order queries: searchsorted | 64 int64 values, 4 × 4 queries, strided | 1,255.1 | 334.3 | 3.75× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,386.5 | 369.0 | 3.76× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,817.0 | 1,280.5 | 3.76× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 801.3 | 212.9 | 3.76× faster |
| Output reuse: degrees | 512 × 3, float64 | 2,401.7 | 637.5 | 3.77× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 4,732.5 | 1,255.0 | 3.77× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 3,724.7 | 986.7 | 3.77× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 13,229.0 | 3,503.5 | 3.78× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 12,322.0 | 3,254.5 | 3.79× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 3,328.1 | 879.0 | 3.79× faster |
| Output reuse: greater equal | 8 × 3, float64 | 642.7 | 169.6 | 3.79× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 11,284.5 | 2,971.5 | 3.80× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 5,216.0 | 1,373.0 | 3.80× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 5,061.5 | 1,331.5 | 3.80× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 12,967.0 | 3,402.5 | 3.81× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 810.8 | 212.7 | 3.81× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 1,476.0 | 384.0 | 3.84× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 603.8 | 156.9 | 3.85× faster |
| Arguments: searchsorted right | 8 elements | 927.2 | 240.8 | 3.85× faster |
| 2D vector addition | indexed row, tuple as left operand | 830.3 | 215.2 | 3.86× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,373.0 | 355.5 | 3.86× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 13,207.0 | 3,419.0 | 3.86× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,849.5 | 1,513.5 | 3.86× faster |
| Truth queries: argwhere | 8 × 32 × 32, float64, reversed batches, stepped last axis | 48,480.1 | 12,519.0 | 3.87× faster |
| expand dims | 3 elements | 1,246.6 | 321.5 | 3.88× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 838.3 | 215.6 | 3.89× faster |
| linspace: dtype=bool | 512 samples | 6,237.4 | 1,603.4 | 3.89× faster |
| expand dims | 1,024 elements | 1,254.8 | 322.2 | 3.89× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 6,667.0 | 1,709.0 | 3.90× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 3,751.6 | 960.1 | 3.91× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 841.7 | 214.9 | 3.92× faster |
| rad2deg | 1,024 elements | 1,722.7 | 439.5 | 3.92× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 1,133.5 | 289.0 | 3.92× faster |
| isposinf | 1,024 elements | 2,207.6 | 562.5 | 3.92× faster |
| Arguments: index tuple | 8 × 3, float64 | 1,617.5 | 412.0 | 3.93× faster |
| degrees | 1,024 elements | 1,722.8 | 438.2 | 3.93× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,727.0 | 1,453.0 | 3.94× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,166.0 | 1,054.5 | 3.95× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,967.0 | 1,510.0 | 3.95× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,315.5 | 1,091.0 | 3.96× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 890.0 | 225.0 | 3.96× faster |
| Output reuse: std | 512 × 3, float64 | 29,572.7 | 7,474.6 | 3.96× faster |
| Arguments: ones like shape | 8 × 3, float64 | 1,154.8 | 291.2 | 3.97× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 1,025.0 | 258.0 | 3.97× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 843.0 | 212.0 | 3.98× faster |
| 3D vector addition | indexed row, tuple as left operand | 862.4 | 216.7 | 3.98× faster |
| meshgrid | two 32-element vectors | 11,221.1 | 2,809.2 | 3.99× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,876.0 | 1,471.0 | 3.99× faster |
| Arguments: full like shape | 8 × 3, float64 | 1,172.2 | 293.3 | 4.00× faster |
| full like | 3 elements | 848.5 | 212.1 | 4.00× faster |
| identity | 2 × 2 | 1,406.2 | 351.3 | 4.00× faster |
| 2D vector addition | indexed row, tuple as right operand | 850.3 | 212.0 | 4.01× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 847.7 | 211.1 | 4.02× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 675.6 | 167.9 | 4.02× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 881.1 | 218.9 | 4.03× faster |
| full | 3 elements | 673.5 | 167.1 | 4.03× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 886.2 | 219.8 | 4.03× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,597.0 | 644.0 | 4.03× faster |
| Typed indices: take | 32 indices, transposed int64 matrix, wrap mode | 7,915.3 | 1,961.2 | 4.04× faster |
| Output reuse: nanmin along axis 0 | 8 × 33, float64, finite/NaN | 2,862.5 | 708.8 | 4.04× faster |
| Array protocol: iter | 3 int64 elements | 570.0 | 140.8 | 4.05× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,129.5 | 278.0 | 4.06× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,483.0 | 609.5 | 4.07× faster |
| Output reuse: var | 512 × 3, float64 | 28,408.9 | 6,966.7 | 4.08× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 881.2 | 215.9 | 4.08× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 851.2 | 208.1 | 4.09× faster |
| Strided predicates: isfinite | 4 × 8 × 4, int64, reversed batches, stepped last axis | 756.3 | 184.8 | 4.09× faster |
| vecdot | 3 elements | 686.0 | 167.6 | 4.09× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,410.5 | 1,077.0 | 4.10× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,616.0 | 1,369.5 | 4.10× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 881.9 | 214.9 | 4.10× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,526.0 | 1,345.5 | 4.11× faster |
| 3D vector addition | indexed row, tuple as right operand | 881.2 | 213.9 | 4.12× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,278.5 | 552.0 | 4.13× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,580.5 | 624.0 | 4.14× faster |
| 2D repeat, axis 1 | 48 × 64, count 2 | 6,830.3 | 1,651.5 | 4.14× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 879.5 | 211.5 | 4.16× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,249.0 | 540.0 | 4.16× faster |
| Arguments: std correction | 512 × 3, float64 | 29,625.2 | 7,105.0 | 4.17× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 877.7 | 210.2 | 4.18× faster |
| linalg.det | 32 × 32 | 9,633.1 | 2,304.3 | 4.18× faster |
| Arguments: std ddof | 512 × 3, float64 | 29,801.7 | 7,121.4 | 4.18× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 894.0 | 213.5 | 4.19× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 6,240.5 | 1,490.0 | 4.19× faster |
| positive | 1,024 elements | 802.9 | 191.2 | 4.20× faster |
| identity | 32 × 32 | 1,877.2 | 447.0 | 4.20× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,585.0 | 1,326.0 | 4.21× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,303.5 | 546.0 | 4.22× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,468.5 | 585.0 | 4.22× faster |
| determinant | 32 × 32 | 9,728.0 | 2,299.5 | 4.23× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,507.0 | 592.5 | 4.23× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,340.0 | 552.5 | 4.24× faster |
| Arguments: std dtype | 512 × 3, float64 | 29,939.8 | 7,066.2 | 4.24× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,339.0 | 316.0 | 4.24× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,428.5 | 572.5 | 4.24× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,213.0 | 521.0 | 4.25× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 2,357.0 | 554.0 | 4.25× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 668.9 | 157.1 | 4.26× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 9,595.3 | 2,253.1 | 4.26× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,423.5 | 569.0 | 4.26× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,530.5 | 594.0 | 4.26× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,516.0 | 590.5 | 4.26× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,536.0 | 594.0 | 4.27× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,456.0 | 574.5 | 4.28× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,391.0 | 559.0 | 4.28× faster |
| Arguments: var correction | 512 × 3, float64 | 28,581.6 | 6,679.0 | 4.28× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,414.5 | 561.0 | 4.30× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,421.5 | 561.5 | 4.31× faster |
| Arguments: var ddof | 512 × 3, float64 | 28,938.4 | 6,709.0 | 4.31× faster |
| broadcast shapes | 1,024 elements | 1,163.5 | 269.7 | 4.31× faster |
| repeat | 3 elements | 841.5 | 194.9 | 4.32× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,434.0 | 563.5 | 4.32× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 979.5 | 226.5 | 4.32× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,328.0 | 307.0 | 4.33× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,406.5 | 556.0 | 4.33× faster |
| broadcast shapes | 3 elements | 1,167.7 | 269.6 | 4.33× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,393.5 | 321.5 | 4.33× faster |
| Array method: any | 1,024 elements | 1,471.3 | 339.3 | 4.34× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,467.5 | 569.0 | 4.34× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,447.0 | 564.0 | 4.34× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,502.0 | 576.5 | 4.34× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,251.0 | 288.0 | 4.34× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,368.5 | 1,235.5 | 4.35× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 24,912.0 | 5,723.5 | 4.35× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 3,003.7 | 689.9 | 4.35× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,337.5 | 1,224.5 | 4.36× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,394.5 | 549.0 | 4.36× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 13,448.1 | 3,078.9 | 4.37× faster |
| Output reuse: isneginf | 512 × 3, float64 | 1,956.2 | 447.8 | 4.37× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,378.5 | 1,230.5 | 4.37× faster |
| Output reuse: mean | 512 × 3, float64 | 11,327.2 | 2,590.9 | 4.37× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,276.0 | 520.5 | 4.37× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,386.5 | 544.5 | 4.38× faster |
| Arguments: var dtype | 512 × 3, float64 | 28,996.8 | 6,610.0 | 4.39× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,350.5 | 535.5 | 4.39× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,436.0 | 554.0 | 4.40× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 5,997.0 | 1,363.0 | 4.40× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,508.0 | 568.5 | 4.41× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,304.5 | 521.5 | 4.42× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 707.9 | 160.0 | 4.42× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,612.0 | 590.0 | 4.43× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 2,340.5 | 528.5 | 4.43× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,396.0 | 539.5 | 4.44× faster |
| take | 3 elements | 891.9 | 200.4 | 4.45× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,515.5 | 565.0 | 4.45× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,485.0 | 558.0 | 4.45× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 991.0 | 222.5 | 4.45× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,541.5 | 570.5 | 4.45× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 5,443.0 | 1,221.0 | 4.46× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,390.0 | 536.0 | 4.46× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,368.5 | 531.0 | 4.46× faster |
| broadcast to | 1,024 elements | 2,046.5 | 458.8 | 4.46× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,571.5 | 575.0 | 4.47× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 5,522.0 | 1,231.0 | 4.49× faster |
| where | 3 elements | 776.4 | 172.8 | 4.49× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,496.5 | 555.5 | 4.49× faster |
| 2D vector addition | existing row, tuple as right operand | 669.9 | 148.8 | 4.50× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,580.5 | 573.0 | 4.50× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,507.0 | 556.5 | 4.50× faster |
| broadcast to | 3 elements | 2,065.8 | 458.1 | 4.51× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 2,835.7 | 628.6 | 4.51× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,466.0 | 546.5 | 4.51× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,758.8 | 389.2 | 4.52× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,433.0 | 538.0 | 4.52× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 5,293.5 | 1,170.5 | 4.52× faster |
| interp | 1,024 elements | 7,357.7 | 1,626.2 | 4.52× faster |
| Output reuse: nanmax along axis 0 | 8 × 33, float64, finite/NaN | 3,197.8 | 706.7 | 4.52× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 28,832.5 | 6,358.0 | 4.53× faster |
| matmul | 3 elements | 738.4 | 162.6 | 4.54× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 5,554.0 | 1,223.0 | 4.54× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,386.0 | 525.0 | 4.54× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,584.0 | 568.5 | 4.55× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,479.5 | 544.5 | 4.55× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 28,843.0 | 6,327.0 | 4.56× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,213.5 | 485.5 | 4.56× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,601.5 | 570.5 | 4.56× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,209.5 | 484.5 | 4.56× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 2,848.9 | 624.7 | 4.56× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,308.5 | 506.0 | 4.56× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 5,273.5 | 1,155.5 | 4.56× faster |
| Output reuse: fabs | 512 × 3, float64 | 2,399.6 | 525.2 | 4.57× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 5,316.0 | 1,162.5 | 4.57× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 5,587.5 | 1,221.5 | 4.57× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,467.0 | 539.0 | 4.58× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,631.0 | 574.5 | 4.58× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,447.5 | 534.0 | 4.58× faster |
| Output reuse: radians | 512 × 3, float64 | 2,405.5 | 524.4 | 4.59× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,312.5 | 286.0 | 4.59× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,640.5 | 575.0 | 4.59× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,409.5 | 523.0 | 4.61× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,414.5 | 523.5 | 4.61× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,355.0 | 510.5 | 4.61× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 3,416.4 | 739.9 | 4.62× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 2,446.5 | 529.0 | 4.62× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 5,421.0 | 1,170.5 | 4.63× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,336.0 | 504.0 | 4.63× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,372.0 | 510.5 | 4.65× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,489.0 | 535.0 | 4.65× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 5,481.0 | 1,177.5 | 4.65× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,565.5 | 550.5 | 4.66× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,317.5 | 496.0 | 4.67× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,164.0 | 249.0 | 4.67× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,432.5 | 519.5 | 4.68× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 6,496.5 | 1,385.5 | 4.69× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 5,474.0 | 1,167.0 | 4.69× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,569.0 | 547.5 | 4.69× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,354.0 | 500.5 | 4.70× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,585.0 | 549.5 | 4.70× faster |
| Arguments: diff order axis | 8 × 3, float64 | 3,813.3 | 809.7 | 4.71× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,508.0 | 532.5 | 4.71× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 3,569.4 | 755.8 | 4.72× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 5,270.0 | 1,115.5 | 4.72× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,434.5 | 515.0 | 4.73× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,644.5 | 1,193.5 | 4.73× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,175.0 | 248.0 | 4.74× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,343.0 | 494.0 | 4.74× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 25,947.6 | 5,464.3 | 4.75× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,154.0 | 243.0 | 4.75× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,496.5 | 524.5 | 4.76× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,569.5 | 539.5 | 4.76× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 670.3 | 140.7 | 4.76× faster |
| fabs | 1,024 elements | 1,823.9 | 381.6 | 4.78× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 5,499.0 | 1,148.5 | 4.79× faster |
| 2D vector addition | existing row, tuple as left operand | 695.4 | 145.1 | 4.79× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,495.0 | 520.0 | 4.80× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,331.0 | 277.0 | 4.81× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,263.5 | 471.0 | 4.81× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 1,140.0 | 237.0 | 4.81× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 3,425.1 | 711.9 | 4.81× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,603.0 | 541.0 | 4.81× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,150.0 | 239.0 | 4.81× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,599.5 | 540.0 | 4.81× faster |
| linspace: retstep=True | 512 samples | 5,074.9 | 1,054.0 | 4.81× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,358.5 | 488.5 | 4.83× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 4,576.0 | 946.0 | 4.84× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 2,628.0 | 543.0 | 4.84× faster |
| array split | 1,024 elements | 5,672.0 | 1,171.8 | 4.84× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,145.0 | 236.5 | 4.84× faster |
| 3D vector addition | existing row, tuple as left operand | 730.5 | 150.7 | 4.85× faster |
| interp.unordered | 1,024 elements | 60,956.9 | 12,575.2 | 4.85× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 1,185.0 | 244.0 | 4.86× faster |
| repeat | 1,024 elements | 2,876.2 | 591.7 | 4.86× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,352.0 | 278.0 | 4.86× faster |
| outer | 3 elements | 1,676.2 | 344.3 | 4.87× faster |
| meshgrid | two 3-element vectors | 10,083.2 | 2,070.1 | 4.87× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,517.5 | 516.5 | 4.87× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,638.5 | 541.0 | 4.88× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,378.0 | 487.5 | 4.88× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 729.5 | 149.5 | 4.88× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,393.5 | 490.5 | 4.88× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,440.5 | 500.0 | 4.88× faster |
| 2D vector subtraction | existing row, tuple as right operand | 687.6 | 140.5 | 4.89× faster |
| split | 1,024 elements | 6,195.2 | 1,265.1 | 4.90× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 5,349.5 | 1,090.5 | 4.91× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,527.0 | 515.0 | 4.91× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 5,607.0 | 1,142.5 | 4.91× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,472.0 | 503.5 | 4.91× faster |
| sum function: out | 8 × 4 × 3, float64 | 2,700.3 | 549.7 | 4.91× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,449.0 | 498.5 | 4.91× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,469.5 | 502.0 | 4.92× faster |
| Arguments: prod dtype | 512 × 3, float64 | 9,528.9 | 1,936.4 | 4.92× faster |
| unique: return index | 512 elements | 14,633.3 | 2,971.7 | 4.92× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,556.0 | 519.0 | 4.92× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 2,342.0 | 475.5 | 4.93× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,430.5 | 492.5 | 4.94× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 4,923.0 | 997.5 | 4.94× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,821.9 | 571.3 | 4.94× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,603.5 | 526.5 | 4.94× faster |
| 3D vector addition | existing row, tuple as right operand | 703.9 | 142.3 | 4.95× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,965.5 | 599.5 | 4.95× faster |
| Output reuse: sum Boolean rows | 8 × 64, bool | 2,441.3 | 493.0 | 4.95× faster |
| Arguments: array split axis | 8 × 3, float64 | 5,123.5 | 1,034.1 | 4.95× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 9,614.0 | 1,939.7 | 4.96× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 2,667.5 | 538.0 | 4.96× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,058.0 | 1,020.0 | 4.96× faster |
| Arguments: array split axis | 512 × 3, float64 | 5,149.4 | 1,037.8 | 4.96× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,474.5 | 498.0 | 4.97× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,654.5 | 533.5 | 4.98× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,337.0 | 268.5 | 4.98× faster |
| Output reuse: stack | 512 × 3, float64 | 7,297.6 | 1,458.5 | 5.00× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,466.0 | 1,092.0 | 5.01× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,143.5 | 628.0 | 5.01× faster |
| Output reuse: round | 8 × 3, float64 | 944.2 | 188.5 | 5.01× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,537.5 | 506.5 | 5.01× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,429.5 | 484.5 | 5.01× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 683.0 | 136.2 | 5.01× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 5,730.5 | 1,141.5 | 5.02× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,395.0 | 477.0 | 5.02× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 4,806.0 | 956.5 | 5.02× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 5,436.5 | 1,080.5 | 5.03× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,415.5 | 479.5 | 5.04× faster |
| Output reuse: nansum along axis 1 | 512 × 64, float64, finite/NaN | 43,544.9 | 8,642.9 | 5.04× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,401.5 | 475.0 | 5.06× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,253.0 | 247.5 | 5.06× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,524.5 | 498.5 | 5.06× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,528.5 | 499.0 | 5.07× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,522.0 | 1,085.5 | 5.09× faster |
| 3D vector subtraction | existing row, tuple as right operand | 722.7 | 142.0 | 5.09× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,426.5 | 475.5 | 5.10× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,088.5 | 605.0 | 5.10× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,022.0 | 591.5 | 5.11× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,270.0 | 248.5 | 5.11× faster |
| Array protocol: repr | 1,024 int64 elements | 29,907.9 | 5,847.6 | 5.11× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 726.9 | 142.0 | 5.12× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,924.5 | 571.0 | 5.12× faster |
| indices | 32 × 32 | 3,181.9 | 620.2 | 5.13× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,558.5 | 498.0 | 5.14× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 712.7 | 138.5 | 5.15× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 2,847.6 | 552.3 | 5.16× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,460.5 | 476.0 | 5.17× faster |
| in-place left shift | 3 elements | 824.5 | 159.5 | 5.17× faster |
| deg2rad | 1,024 elements | 1,721.9 | 333.0 | 5.17× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,248.5 | 627.5 | 5.18× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 3,583.0 | 691.2 | 5.18× faster |
| array split | 3 elements | 5,010.3 | 966.2 | 5.19× faster |
| radians | 1,024 elements | 1,723.5 | 331.8 | 5.19× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 2,437.0 | 469.0 | 5.20× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,165.5 | 224.0 | 5.20× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,484.5 | 477.5 | 5.20× faster |
| Output reuse: nanmin across rows | 8 × 33, float64 | 3,397.5 | 652.9 | 5.20× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,283.0 | 246.5 | 5.20× faster |
| in-place right shift | 3 elements | 851.0 | 163.5 | 5.20× faster |
| linspace: endpoint=False | 512 samples | 4,535.1 | 871.0 | 5.21× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,511.0 | 482.0 | 5.21× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,631.0 | 505.0 | 5.21× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,388.5 | 266.0 | 5.22× faster |
| Array method: mean | 1,024 elements | 2,388.8 | 457.6 | 5.22× faster |
| split | 3 elements | 5,560.2 | 1,063.0 | 5.23× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,166.0 | 222.5 | 5.24× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 19,194.0 | 3,650.9 | 5.26× faster |
| zeros like: dtype=bool | 8 elements | 1,043.7 | 198.3 | 5.26× faster |
| Arguments: prod dtype | 8 × 3, float64 | 2,308.0 | 438.3 | 5.27× faster |
| Arguments: index memoryview | 512 × 3, float64 | 7,389.9 | 1,399.8 | 5.28× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,675.0 | 504.0 | 5.31× faster |
| integer operator.matmul | 3 elements, int64 | 745.1 | 140.3 | 5.31× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 24,461.0 | 4,604.5 | 5.31× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,511.0 | 470.5 | 5.34× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,611.5 | 488.5 | 5.35× faster |
| Array method: sum | 3 elements | 560.7 | 104.2 | 5.38× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 4,950.5 | 917.5 | 5.40× faster |
| array | 1,024 elements | 30,482.2 | 5,648.3 | 5.40× faster |
| in-place bitwise and | 3 elements | 843.5 | 155.0 | 5.44× faster |
| Array method: all | 3 elements | 959.3 | 176.0 | 5.45× faster |
| Output reuse: isposinf | 512 × 3, float64 | 2,441.4 | 447.4 | 5.46× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,363.0 | 432.0 | 5.47× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 2,582.5 | 472.0 | 5.47× faster |
| zeros like: dtype=bool | 512 elements | 1,106.0 | 201.9 | 5.48× faster |
| Output reuse: nanmax across rows | 8 × 33, float64 | 3,466.1 | 631.4 | 5.49× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 4,866.0 | 875.5 | 5.56× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 1,315.7 | 236.6 | 5.56× faster |
| around | 3 elements | 954.0 | 171.5 | 5.56× faster |
| zeros like: dtype=float | 8 elements | 1,048.7 | 188.5 | 5.56× faster |
| searchsorted | 3 elements | 910.8 | 163.6 | 5.57× faster |
| zeros like: dtype=int | 8 elements | 1,052.2 | 188.8 | 5.57× faster |
| Arguments: interp period | 8 elements | 9,033.0 | 1,614.1 | 5.60× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,361.0 | 420.5 | 5.61× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,397.0 | 426.0 | 5.63× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,430.0 | 431.5 | 5.63× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 5,501.9 | 975.6 | 5.64× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,391.0 | 244.0 | 5.70× faster |
| argsort | 3 elements, non-monotonic | 1,177.1 | 206.4 | 5.70× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,334.5 | 409.0 | 5.71× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,353.0 | 237.0 | 5.71× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 2,976.0 | 520.3 | 5.72× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,332.5 | 406.0 | 5.75× faster |
| zeros like: dtype=float | 512 elements | 1,281.4 | 219.2 | 5.85× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,328.0 | 397.5 | 5.86× faster |
| interp.periodic | 3 elements | 8,858.4 | 1,506.9 | 5.88× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,527.5 | 429.0 | 5.89× faster |
| zeros like: dtype=int | 512 elements | 1,298.7 | 220.3 | 5.90× faster |
| ptp | 3 elements | 2,001.9 | 339.5 | 5.90× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,325.5 | 394.0 | 5.90× faster |
| argmin | 3 elements | 909.5 | 154.0 | 5.91× faster |
| 2D roll | 48 × 64, shifts (1, -1) | 9,366.1 | 1,579.6 | 5.93× faster |
| Arguments: clip aliases | 8 × 3, float64 | 2,256.4 | 378.1 | 5.97× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,593.5 | 434.0 | 5.98× faster |
| operator.matmul | 3 elements | 766.1 | 127.8 | 5.99× faster |
| argmax | 3 elements | 933.1 | 154.7 | 6.03× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 68,463.5 | 11,336.9 | 6.04× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,607.0 | 429.0 | 6.08× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 69,450.8 | 11,413.6 | 6.08× faster |
| Output reuse: take | 512 × 3, float64 | 3,572.5 | 586.5 | 6.09× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,604.5 | 425.0 | 6.13× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 2,663.7 | 433.3 | 6.15× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,548.5 | 413.5 | 6.16× faster |
| in-place bitwise xor | 3 elements | 857.0 | 139.0 | 6.17× faster |
| Array method: mean | 3 elements | 1,973.4 | 320.0 | 6.17× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,560.0 | 414.5 | 6.18× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,527.5 | 409.0 | 6.18× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 2,656.9 | 429.0 | 6.19× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 979.5 | 157.5 | 6.22× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,511.5 | 401.5 | 6.26× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,543.0 | 406.5 | 6.26× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,694.5 | 430.5 | 6.26× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,641.5 | 421.5 | 6.27× faster |
| hstack | 3 elements | 1,202.7 | 191.9 | 6.27× faster |
| in-place bitwise or | 3 elements | 868.5 | 138.0 | 6.29× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,657.0 | 421.0 | 6.31× faster |
| inner | 3 elements | 739.4 | 117.0 | 6.32× faster |
| 2D vector cross product | pre-existing rows | 444.7 | 70.2 | 6.33× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,477.0 | 390.0 | 6.35× faster |
| ones like | 3 elements | 1,026.6 | 161.6 | 6.35× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,758.9 | 276.5 | 6.36× faster |
| Arguments: sort descending | 8 × 3, float64 | 2,518.6 | 395.5 | 6.37× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,586.0 | 405.0 | 6.39× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 9,934.7 | 1,543.2 | 6.44× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,519.0 | 389.5 | 6.47× faster |
| cumsum | 3 elements | 1,265.7 | 195.4 | 6.48× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 9,030.0 | 1,390.9 | 6.49× faster |
| isclose | 1,024 elements | 17,060.7 | 2,610.2 | 6.54× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,480.5 | 378.0 | 6.56× faster |
| round | 3 elements | 852.2 | 129.8 | 6.57× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 3,724.5 | 564.0 | 6.60× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,479.0 | 375.0 | 6.61× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 6,210.8 | 936.3 | 6.63× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 3,859.0 | 581.0 | 6.64× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 62,757.2 | 9,408.2 | 6.67× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,824.7 | 272.1 | 6.71× faster |
| mean method: out | 8 × 4 × 3, float64 | 4,279.4 | 637.7 | 6.71× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 4,300.7 | 639.1 | 6.73× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,076.5 | 605.0 | 6.74× faster |
| Output reuse: nansum | 512 × 3, float64 | 13,030.0 | 1,929.2 | 6.75× faster |
| Output reuse: logical xor | 8 × 3, float64 | 1,629.0 | 241.1 | 6.76× faster |
| isneginf | 3 elements | 1,219.7 | 180.1 | 6.77× faster |
| Output reuse: cumprod | 512 × 3, float64 | 8,579.3 | 1,264.3 | 6.79× faster |
| sum | 1,024 elements | 1,634.7 | 239.8 | 6.82× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,513.0 | 368.0 | 6.83× faster |
| Output reuse: logical and | 8 × 3, float64 | 1,661.8 | 242.1 | 6.86× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 2,384.0 | 347.0 | 6.87× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 5,366.4 | 780.1 | 6.88× faster |
| linspace | 1,024 elements | 5,212.7 | 757.3 | 6.88× faster |
| Output reuse: sum | 8 × 3, float64 | 1,925.6 | 279.3 | 6.89× faster |
| tile | 1,024 elements | 2,905.9 | 420.2 | 6.92× faster |
| zeros like | 1,024 elements | 1,241.2 | 177.8 | 6.98× faster |
| indices | 2 × 2 | 2,171.5 | 310.9 | 6.98× faster |
| ravel multi index | 1,024 elements | 5,776.0 | 823.5 | 7.01× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 3,705.0 | 528.0 | 7.02× faster |
| Output reuse: amin | 512 × 3, float64 | 18,869.2 | 2,681.0 | 7.04× faster |
| Truth queries: any | 3 × 6 × 4, float64, stepped last axis, all zeros | 1,967.8 | 278.7 | 7.06× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,461.5 | 348.5 | 7.06× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 4,309.3 | 608.8 | 7.08× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,377.5 | 334.0 | 7.12× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 27,176.6 | 3,810.7 | 7.13× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,468.5 | 345.5 | 7.14× faster |
| nansum | 1,024 elements, finite/NaN | 7,165.5 | 1,001.4 | 7.16× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,155.5 | 580.5 | 7.16× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,124.0 | 574.0 | 7.18× faster |
| Strided predicates: contains | 4 × 8 × 4, float64, absent value, reversed batches, stepped last axis | 2,236.0 | 311.2 | 7.19× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 4,402.1 | 611.7 | 7.20× faster |
| Output reuse: nanmax | 512 × 3, float64 | 19,890.5 | 2,759.7 | 7.21× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,717.5 | 648.0 | 7.28× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,237.0 | 579.5 | 7.31× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 69,902.3 | 9,512.6 | 7.35× faster |
| Output reuse: nanmin | 512 × 3, float64 | 19,866.1 | 2,701.3 | 7.35× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,197.5 | 564.0 | 7.44× faster |
| ones | 3 elements | 783.8 | 105.2 | 7.45× faster |
| Output reuse: take | 8 × 3, float64 | 1,535.6 | 206.1 | 7.45× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 11,489.0 | 1,541.5 | 7.45× faster |
| Output reuse: prod | 8 × 3, float64 | 1,868.9 | 249.7 | 7.48× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,500.9 | 200.4 | 7.49× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,523.5 | 333.5 | 7.57× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,076.5 | 537.0 | 7.59× faster |
| Output reuse: amin | 8 × 3, float64 | 2,090.8 | 275.0 | 7.60× faster |
| Strided predicates: isneginf | 16 × 8, float64, transposed, column-major output | 1,866.1 | 245.1 | 7.61× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,850.0 | 242.7 | 7.62× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,381.5 | 312.0 | 7.63× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,999.0 | 523.5 | 7.64× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,587.0 | 600.0 | 7.65× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,847.7 | 241.5 | 7.65× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,162.0 | 543.0 | 7.66× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 2,477.0 | 323.0 | 7.67× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 26,029.5 | 3,375.5 | 7.71× faster |
| Output reuse: prod | 512 × 3, float64 | 8,669.6 | 1,120.7 | 7.74× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,289.0 | 293.5 | 7.80× faster |
| dot | 3 elements | 518.8 | 66.4 | 7.81× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 15,476.0 | 1,980.0 | 7.82× faster |
| Output reuse: amax | 8 × 3, float64 | 2,095.6 | 267.8 | 7.83× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 3,125.5 | 398.0 | 7.85× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,859.5 | 364.0 | 7.86× faster |
| 3D vector dot product | pre-existing rows | 519.9 | 66.1 | 7.87× faster |
| random.uniform | 3 elements | 1,653.7 | 210.2 | 7.87× faster |
| diagflat | 32 elements | 4,123.2 | 524.0 | 7.87× faster |
| zeros like | 3 elements | 934.0 | 117.5 | 7.95× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,798.5 | 602.5 | 7.96× faster |
| Output reuse: isneginf | 8 × 3, float64 | 1,218.8 | 153.0 | 7.97× faster |
| Output reuse: cumsum | 8 × 12, float64, transposed, axis 0 | 1,897.5 | 237.4 | 7.99× faster |
| unique: return index, return counts, return inverse | 512 elements | 31,617.2 | 3,954.8 | 7.99× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 15,151.0 | 1,883.5 | 8.04× faster |
| var | 1,024 elements | 10,645.8 | 1,314.4 | 8.10× faster |
| std | 1,024 elements | 11,076.6 | 1,364.3 | 8.12× faster |
| Output reuse: all | 8 × 3, float64 | 2,008.7 | 247.4 | 8.12× faster |
| Output reuse: logical or | 8 × 3, float64 | 1,595.6 | 196.5 | 8.12× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 4,847.3 | 596.3 | 8.13× faster |
| Output reuse: cumprod | 8 × 12, float64, packed, axis 0 | 1,921.7 | 236.1 | 8.14× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,944.0 | 361.5 | 8.14× faster |
| Arguments: unique options | 512 elements | 31,326.8 | 3,838.9 | 8.16× faster |
| mean function: out | 8 × 4 × 3, float64 | 4,879.5 | 594.4 | 8.21× faster |
| clip | 3 elements | 1,804.8 | 219.6 | 8.22× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,396.5 | 291.5 | 8.22× faster |
| sort | 1,024 elements, non-monotonic, repeated | 20,173.7 | 2,445.1 | 8.25× faster |
| cumprod | 3 elements | 1,213.0 | 145.6 | 8.33× faster |
| Output reuse: amax | 512 × 3, float64 | 18,877.8 | 2,263.8 | 8.34× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,342.5 | 280.0 | 8.37× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 4,886.2 | 584.0 | 8.37× faster |
| isposinf | 3 elements | 1,521.2 | 181.4 | 8.39× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,716.0 | 560.5 | 8.41× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,591.0 | 307.5 | 8.43× faster |
| unique: return index | 8 elements | 4,704.2 | 558.2 | 8.43× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 61,638.1 | 7,310.3 | 8.43× faster |
| Output reuse: any | 8 × 3, float64 | 1,998.3 | 236.9 | 8.44× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,870.5 | 575.0 | 8.47× faster |
| linspace: dtype=int64 | 8 samples | 5,732.9 | 675.4 | 8.49× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 8,683.4 | 1,022.8 | 8.49× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,481.6 | 173.9 | 8.52× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,755.5 | 556.5 | 8.55× faster |
| prod | 3 elements | 1,278.7 | 149.6 | 8.55× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 2,095.5 | 245.0 | 8.55× faster |
| 2D vector dot product | pre-existing rows | 562.8 | 65.8 | 8.55× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 4,882.2 | 568.5 | 8.59× faster |
| unique with inverse indices | 512 elements, int64, reversed | 28,260.5 | 3,279.0 | 8.62× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,969.0 | 576.5 | 8.62× faster |
| Output reuse: cumsum | 512 × 3, float64 | 8,480.6 | 982.4 | 8.63× faster |
| mean | 1,024 elements | 2,688.1 | 309.5 | 8.69× faster |
| Truth queries: argwhere | 3 × 6 × 4, float64, reversed batches, stepped last axis | 3,196.3 | 366.8 | 8.71× faster |
| Arguments: index memoryview | 8 × 3, float64 | 1,600.0 | 182.3 | 8.78× faster |
| squared length | 3 elements | 554.1 | 63.1 | 8.78× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 5,200.5 | 591.5 | 8.79× faster |
| diagflat | 3 elements | 3,759.9 | 427.4 | 8.80× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,832.5 | 548.5 | 8.81× faster |
| linalg.det | 3 × 3 | 2,348.4 | 266.4 | 8.82× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 2,588.5 | 293.5 | 8.82× faster |
| linspace: array endpoints, axis=1 | 8 samples | 14,920.0 | 1,675.3 | 8.91× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 5,321.0 | 597.0 | 8.91× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 64,002.9 | 7,161.8 | 8.94× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 2,491.5 | 278.5 | 8.95× faster |
| mean function: out | 512 × 4 × 3, float64 | 62,148.4 | 6,940.5 | 8.95× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,254.5 | 586.0 | 8.97× faster |
| any | 3 elements | 1,782.6 | 198.1 | 9.00× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,463.5 | 273.5 | 9.01× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 62,606.1 | 6,932.9 | 9.03× faster |
| 2D vector squared length | pre-existing rows | 580.3 | 64.2 | 9.04× faster |
| 3D vector squared length | pre-existing rows | 587.7 | 65.0 | 9.04× faster |
| determinant | 3 × 3 | 2,380.1 | 262.7 | 9.06× faster |
| mean method: out | 512 × 4 × 3, float64 | 63,957.4 | 6,939.3 | 9.22× faster |
| Strided predicates: isposinf | 16 × 8, float64, transposed, column-major output | 2,257.7 | 243.6 | 9.27× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,519.5 | 594.5 | 9.28× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 64,193.5 | 6,906.0 | 9.30× faster |
| Truth queries: count nonzero | 8 × 12, float64, packed, axis 0 | 2,662.2 | 282.3 | 9.43× faster |
| Truth queries: count nonzero | 3 × 6 × 4, float64, stepped last axis, axis 0 | 2,821.4 | 296.8 | 9.51× faster |
| linspace: dtype=float64 | 8 samples | 4,850.2 | 509.0 | 9.53× faster |
| Output reuse: all | 512 × 3, float64 | 8,540.5 | 891.5 | 9.58× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,206.0 | 542.5 | 9.60× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,912.5 | 199.2 | 9.60× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 20,593.2 | 2,135.3 | 9.64× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 20,837.8 | 2,129.0 | 9.79× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 21,759.8 | 2,219.5 | 9.80× faster |
| linspace: dtype=bool | 8 samples | 5,364.0 | 546.9 | 9.81× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,500.0 | 555.5 | 9.90× faster |
| Output reuse: cumsum | 8 × 12, float64, reversed, flattened | 2,202.5 | 214.8 | 10.25× faster |
| linspace: endpoint=False | 8 samples | 3,938.2 | 382.7 | 10.29× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,269.0 | 511.5 | 10.30× faster |
| allclose | 1,024 elements | 18,955.0 | 1,839.8 | 10.30× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,580.0 | 153.0 | 10.33× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 15,229.0 | 1,468.5 | 10.37× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 15,221.0 | 1,465.5 | 10.39× faster |
| Output reuse: nanmin | 8 × 3, float64 | 2,898.6 | 275.5 | 10.52× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 1,999.9 | 189.8 | 10.54× faster |
| Output reuse: nanmax | 8 × 3, float64 | 3,049.9 | 283.5 | 10.76× faster |
| linspace: retstep=True | 8 samples | 4,442.5 | 409.7 | 10.84× faster |
| sum method: out | 512 × 4 × 3, float64 | 59,907.3 | 5,500.8 | 10.89× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,908.2 | 173.6 | 10.99× faster |
| sum function: out | 512 × 4 × 3, float64 | 58,808.3 | 5,347.2 | 11.00× faster |
| any | 1,024 elements | 2,189.2 | 198.2 | 11.05× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 60,393.2 | 5,426.6 | 11.13× faster |
| Output reuse: ptp | 8 × 3, float64 | 3,075.7 | 276.3 | 11.13× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 59,439.2 | 5,322.5 | 11.17× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 3,811.5 | 341.2 | 11.17× faster |
| vector norm: ord=3, axis=0 | 8 elements | 3,836.4 | 342.5 | 11.20× faster |
| 2D roll | 8 × 12, shifts (1, -1) | 7,655.6 | 673.6 | 11.37× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 2,851.4 | 250.1 | 11.40× faster |
| amax | 3 elements | 1,304.6 | 112.2 | 11.63× faster |
| amin | 3 elements | 1,280.4 | 109.9 | 11.65× faster |
| sum | 3 elements | 1,346.8 | 114.3 | 11.78× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 62,507.1 | 5,266.3 | 11.87× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 61,722.7 | 5,197.6 | 11.88× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 62,559.9 | 5,257.6 | 11.90× faster |
| tile | 3 elements | 2,286.8 | 191.1 | 11.97× faster |
| argwhere | 3 elements | 1,825.2 | 151.7 | 12.03× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 12,643.5 | 1,048.0 | 12.06× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 12,452.5 | 1,031.0 | 12.08× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 12,949.5 | 1,070.5 | 12.10× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 12,818.5 | 1,058.5 | 12.11× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 63,931.7 | 5,275.9 | 12.12× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 272,008.7 | 22,398.3 | 12.14× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 27,388.5 | 2,249.0 | 12.18× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 65,389.8 | 5,331.5 | 12.26× faster |
| roll | 1,024 elements | 6,240.4 | 508.6 | 12.27× faster |
| Strided predicates: isfinite | 4 × 32 × 32, int64, reversed batches, stepped last axis | 2,671.0 | 216.0 | 12.37× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 65,638.5 | 5,297.0 | 12.39× faster |
| mean | 3 elements | 2,264.5 | 180.9 | 12.52× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 13,765.0 | 1,063.5 | 12.94× faster |
| linalg.norm | 3 elements | 1,045.8 | 80.4 | 13.01× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 16,172.3 | 1,237.3 | 13.07× faster |
| 3D vector length (norm) | pre-existing rows | 1,068.1 | 81.5 | 13.11× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 14,859.5 | 1,126.0 | 13.20× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 13,495.5 | 1,022.5 | 13.20× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 14,849.0 | 1,123.5 | 13.22× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 13,885.5 | 1,049.0 | 13.24× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 13,636.5 | 1,028.0 | 13.27× faster |
| 2D vector length (norm) | pre-existing rows | 1,074.9 | 80.0 | 13.44× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 4,937.5 | 366.5 | 13.47× faster |
| Output reuse: ptp | 512 × 3, float64 | 36,847.6 | 2,734.9 | 13.47× faster |
| Output reuse: any | 512 × 3, float64 | 7,617.8 | 565.2 | 13.48× faster |
| distance | 3 elements | 1,571.5 | 116.2 | 13.52× faster |
| unique with inverse indices | 512 elements, float64, reversed | 29,041.5 | 2,141.5 | 13.56× faster |
| unique: axis=0, return counts | 512 × 2 | 195,296.9 | 14,343.0 | 13.62× faster |
| squared distance | 3 elements | 1,002.3 | 73.1 | 13.71× faster |
| 2D vector distance | pre-existing rows | 1,579.6 | 114.6 | 13.78× faster |
| 3D vector squared distance | pre-existing rows | 1,014.3 | 73.4 | 13.82× faster |
| 3D vector distance | pre-existing rows | 1,621.1 | 115.8 | 14.00× faster |
| Output reuse: mean | 8 × 3, float64 | 3,940.6 | 279.7 | 14.09× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 12,394.1 | 878.2 | 14.11× faster |
| 2D vector squared distance | pre-existing rows | 1,014.7 | 71.7 | 14.15× faster |
| random.seed | seed value | 1,381.6 | 97.2 | 14.21× faster |
| unravel index | 1,024 elements | 15,416.8 | 1,081.2 | 14.26× faster |
| linspace: array endpoints, axis=1 | 512 samples | 22,752.9 | 1,586.4 | 14.34× faster |
| Output reuse: logical or | 512 × 3, float64 | 2,914.4 | 203.0 | 14.36× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 4,725.5 | 329.0 | 14.36× faster |
| all | 3 elements | 1,763.9 | 122.5 | 14.40× faster |
| unique: axis=0, return index | 512 × 2 | 205,142.0 | 14,197.0 | 14.45× faster |
| roll | 3 elements | 5,630.0 | 383.6 | 14.68× faster |
| vector norm: ord=0, axis=0 | 8 elements | 2,492.3 | 166.4 | 14.98× faster |
| normalize | 3 elements | 1,790.2 | 118.0 | 15.17× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 12,180.0 | 799.5 | 15.23× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 228,117.6 | 14,749.9 | 15.47× faster |
| 2D vector normalization | pre-existing rows | 1,856.3 | 120.0 | 15.47× faster |
| Typed indices: take | 32 indices, reversed float64 vector, stepped int64 indices | 4,975.1 | 321.3 | 15.48× faster |
| 3D vector normalization | pre-existing rows | 1,859.9 | 119.4 | 15.58× faster |
| Output reuse: var | 8 × 3, float64 | 10,039.8 | 642.8 | 15.62× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 11,925.5 | 760.0 | 15.69× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 12,165.5 | 768.5 | 15.83× faster |
| linspace | 3 elements | 4,060.8 | 255.8 | 15.87× faster |
| Typed indices: take | 32 indices, reversed float64 vector, Boolean indices | 5,035.6 | 313.7 | 16.05× faster |
| random.randint | 3 elements | 4,312.1 | 266.8 | 16.16× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 3,133.8 | 191.3 | 16.38× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 12,133.0 | 740.5 | 16.38× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 12,952.0 | 788.0 | 16.44× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 13,089.5 | 786.5 | 16.64× faster |
| Typed indices: take | 1,024 indices, 65,536-element reversed float64 vector | 34,623.6 | 1,981.9 | 17.47× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 13,046.5 | 746.0 | 17.49× faster |
| unique: return counts | 8 elements | 8,578.7 | 490.2 | 17.50× faster |
| Output reuse: std | 8 × 3, float64 | 10,496.0 | 599.2 | 17.52× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 13,375.5 | 759.5 | 17.61× faster |
| Arguments: unique equal nan | 8 elements | 8,425.3 | 475.5 | 17.72× faster |
| Output reuse: nansum | 8 × 3, float64 | 4,767.7 | 266.6 | 17.88× faster |
| nanmax | 3 elements, finite/NaN | 2,487.7 | 138.5 | 17.96× faster |
| nanmin | 3 elements, finite/NaN | 2,474.2 | 132.7 | 18.65× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 11,259.5 | 567.5 | 19.84× faster |
| Output reuse: nansum along axis 1 | 8 × 33, float64, finite/NaN | 5,160.6 | 259.6 | 19.88× faster |
| Arguments: var ddof | 8 × 3, float64 | 10,306.5 | 503.6 | 20.47× faster |
| Array protocol: contains | 3 int64 elements | 1,447.2 | 67.9 | 21.31× faster |
| Arguments: var correction | 8 × 3, float64 | 10,029.1 | 470.5 | 21.32× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 11,160.0 | 514.0 | 21.71× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 11,662.5 | 524.0 | 22.26× faster |
| unique: return index, return counts, return inverse | 8 elements | 17,846.4 | 790.4 | 22.58× faster |
| Arguments: std ddof | 8 × 3, float64 | 10,818.5 | 471.5 | 22.94× faster |
| Arguments: unique options | 8 elements | 17,757.2 | 766.7 | 23.16× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 11,473.5 | 483.0 | 23.75× faster |
| Arguments: std correction | 8 × 3, float64 | 10,620.9 | 439.5 | 24.17× faster |
| Arguments: var dtype | 8 × 3, float64 | 10,343.1 | 426.3 | 24.26× faster |
| isclose | 3 elements | 13,178.0 | 533.1 | 24.72× faster |
| Arguments: std dtype | 8 × 3, float64 | 10,669.9 | 428.6 | 24.89× faster |
| nansum | 3 elements, finite/NaN | 3,450.9 | 136.6 | 25.26× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 12,536.0 | 490.0 | 25.58× faster |
| unique with inverse indices | 8 elements, int64, reversed | 12,510.0 | 486.5 | 25.71× faster |
| unique | 3 elements | 7,170.0 | 267.7 | 26.78× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 13,972.5 | 521.0 | 26.82× faster |
| unique with inverse indices | 8 elements, float64, reversed | 14,123.0 | 506.5 | 27.88× faster |
| allclose | 3 elements | 15,124.0 | 342.7 | 44.13× faster |
| std | 3 elements | 9,349.0 | 198.9 | 47.00× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 42,193.9 | 864.7 | 48.80× faster |
| unique: axis=0, return index | 8 × 2 | 32,146.1 | 642.7 | 50.02× faster |
| var | 3 elements | 8,758.6 | 153.6 | 57.02× faster |
| unique: axis=0, return counts | 8 × 2 | 38,501.8 | 656.6 | 58.64× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 51,493.2 | 869.6 | 59.21× faster |
| Typed indices: take | 32 indices, 65,536-element reversed float64 vector | 31,271.7 | 266.0 | 117.56× faster |
| cross | 3 elements | 14,984.6 | 122.2 | 122.62× faster |
| 3D vector cross product | pre-existing rows | 15,044.2 | 122.3 | 123.01× faster |
| Array protocol: repr | 3 int64 elements | 19,930.6 | 100.4 | 198.51× faster |
| coplanar | 4 points | 20,018.0 | 67.6 | 296.12× faster |
| coplanar | 1,024 points | 1,091,752.5 | 2,076.9 | 525.66× faster |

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
